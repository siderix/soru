#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""ZCU208 O-RU physical clock/MTS binding; the app owns PTP and epoch arm."""
import json
import math
import os
from pathlib import Path
import sys

from radio_time import RadioTimebase
from timing_monitor import lmk_status
from clock_startup import wait_lmk,wait_ready
from startup_trace import step


def radio_reference_locked(overlay,clock_hz,sources,read_lmk):
    from siderix_rfdc import verify_mts_clock
    try:
        verify_mts_clock(overlay.radio_mts_clock)
        status=lmk_status(read_lmk)
        return (status['pll1_locked'] and status['pll2_locked'] and not status['holdover']
                and all(tile.PLLLockStatus==2 for kind in ('dac','adc')
                        for index,tile in enumerate(getattr(overlay.rfdc,kind+'_tiles'))
                        if (sources[kind+'_tiles'] & (1<<index) if sources.get('reference')
                            else index==sources[kind+'_source']))
                and bool(RadioTimebase.from_overlay(overlay,clock_hz).snapshot()[2]&1))
    except (OSError,RuntimeError):return False


def load_radio(bitstream,clock_profile,board,radio,*,trace=None,clock_receipt=None,dac_receipt=None,
               sync_mode=None,clockmatrix_bus=None,clockmatrix_address=None,clockmatrix_profile=None,
               runtime_dir=None,hardware=None):
    """Use the SAME clock gates; report admission before radio MMIO, then MTS."""
    trace_step=lambda name,**details: step(trace,name,**details)
    with trace_step('radio.import_pynq'):
        from pynq import Overlay,MMIO
    with trace_step('radio.rfdc_capability'):
        from rfdc_binding import require_mts
        try:capability=require_mts()
        except BaseException as error:
            if trace is not None:
                from startup_trace import write_json
                write_json(trace.path.parent/'rfdc-capability.json',dict(status='REFUSED',error_type=type(error).__name__,error=str(error)))
            raise
        if trace is not None:
            from startup_trace import write_json
            write_json(trace.path.parent/'rfdc-capability.json',capability)
    with trace_step('radio.import_spidev'):
        import spidev
    with trace_step('radio.import_rfdc_helpers'):
        from siderix_rfdc import initialize_tile_sync,synchronize_tiles,start_converter,initialize_reference_tiles
    sys.path.insert(0,str(Path(bitstream).parent))  # Packaged board namespace.
    with trace_step('radio.input_check'):
        board_name = board['name']
        assert board_name in ('zcu208', 'zcu216', 'rfsoc4x2') and Path(bitstream).with_suffix('.hwh').is_file()
    with trace_step('radio.clock_profile_read'):
        full=json.loads(Path(clock_profile).read_text());spi_config=full['clock_spi']
    pl_i2c_started=False
    if board_name in ('zcu208', 'zcu216'):
        import importlib
        with trace_step('radio.import_clockmatrix'):
            try:
                cm_mod = importlib.import_module(f'foundry.boards.{board_name}.clockmatrix')
            except ImportError:
                import board_clocks.clockmatrix as cm_mod
            Device, configure, load_config = cm_mod.Device, cm_mod.configure, cm_mod.load_config
        with trace_step('radio.import_clock_writer'):
            try:
                cc_mod = importlib.import_module(f'foundry.boards.{board_name}.clock_control')
            except ImportError:
                import board_clocks.clk104 as cc_mod
            program_lmk, program_lmx = cc_mod.program_lmk, cc_mod.program_lmx
        with trace_step('radio.clock_profile_load'):
            config=load_config(clock_profile)
        os.environ['BOARD']=board_name.upper()
        vadj_report=None
        if board_name == 'zcu216' and hasattr(cc_mod, 'ensure_vadj_fmc'):
            vadj_report=cc_mod.ensure_vadj_fmc(trace=trace)
        with trace_step('radio.clockmatrix_open'):
            device=Device(config['bus'],config['address'])
        try:
            with trace_step('radio.clockmatrix_configure'):
                report={'clockmatrix':configure(device,config,apply=True),'clock_admission':'PENDING'}
                if vadj_report is not None:
                    report['vadj_fmc']=vadj_report
        finally:
            with trace_step('radio.clockmatrix_close'):
                device.close()
        lmk_bus, lmk_cs = spi_config['lmk_bus'], spi_config['lmk_chip_select']
    else:
        with trace_step('radio.import_clock_writer'):
            try:
                from board_clocks.rfsoc4x2 import program_lmk, program_lmx
            except ImportError:
                from foundry.boards.rfsoc4x2.clock_control import program_lmk, program_lmx
        os.environ['BOARD']='RFSoC4x2'
        effective_mode=sync_mode or full.get('sync_mode','gpsdo_gm')
        assert effective_mode in ('gpsdo_gm','clockmatrix'), f'Unsupported RFSoC 4x2 sync_mode: {effective_mode}'
        report={'sync_mode':effective_mode,
                'clockmatrix':{'status':'NOT_APPLICABLE','reason':'rfsoc4x2_gpsdo_10mhz_clkin0'},
                'clock_admission':'PENDING'}
        lmk_bus=int(os.environ.get('LMK_BUS', spi_config['lmk_bus']))
        lmk_cs=int(os.environ.get('LMK_CS', spi_config['lmk_chip_select']))
    with trace_step('radio.overlay_parse_download'):
        overlay=Overlay(str(bitstream))
    spi=None
    try:
        if board_name == 'rfsoc4x2' and report['sync_mode'] == 'clockmatrix':
            with trace_step('radio.import_clockmatrix_evk'):
                try:
                    from board_clocks.clockmatrix import Device, configure_evk
                except ImportError:
                    from foundry.boards.zcu208.clockmatrix import Device, configure_evk
            cm_cfg=dict(full['clockmatrix_evk'])
            if clockmatrix_bus is not None:
                cm_cfg['bus']=clockmatrix_bus
            if clockmatrix_address is not None:
                cm_cfg['address']=int(clockmatrix_address,0) if isinstance(clockmatrix_address,str) else int(clockmatrix_address)
            if clockmatrix_profile is not None:
                cm_cfg['profile']=str(clockmatrix_profile)
            bus_spec=cm_cfg.get('bus','auto')
            if bus_spec in ('auto','pl_iic',None):
                import oru_network
                assert runtime_dir is not None and hardware is not None and 'clockmatrix_i2c' in hardware, \
                    'RFSoC 4x2 auto ClockMatrix I2C requires clockmatrix_i2c in oru_hardware.json'
                with trace_step('radio.clockmatrix_i2c_overlay'):
                    resolved_bus,_,_=oru_network.start_clockmatrix_i2c(
                        overlay,runtime_dir,hardware,address=cm_cfg['address'])
                    pl_i2c_started=True
            else:
                resolved_bus=int(bus_spec)
            with trace_step('radio.clockmatrix_open',bus=resolved_bus,address=cm_cfg['address']):
                device=Device(resolved_bus,cm_cfg['address'])
            try:
                with trace_step('radio.clockmatrix_configure'):
                    cm_report=configure_evk(device,cm_cfg,apply=True)
                    cm_report['resolved_bus']=resolved_bus
                    cm_report['address']=cm_cfg['address']
                    cm_report['bus_source']='pl_axi_iic' if pl_i2c_started else 'explicit_bus'
                    report['clockmatrix']=cm_report
            finally:
                with trace_step('radio.clockmatrix_close'):
                    device.close()
        with trace_step('radio.lmk_program'):
            report['lmk']=(program_lmk(overlay,lmk_bus,lmk_cs,trace=trace) if board_name in ('zcu208', 'zcu216')
                           else program_lmk(lmk_bus,lmk_cs,trace=trace))
        with trace_step('radio.lmx_program'):
            report['lmx']=program_lmx(trace=trace)
        with trace_step('radio.lmk_readback_open'):
            spi=spidev.SpiDev();spi.open(lmk_bus,lmk_cs)
        with trace_step('radio.lmk_readback_setup'):
            spi.mode,spi.max_speed_hz=0,1000000
        with trace_step('radio.lmk_lock'):
            report['lmk_ready']=wait_lmk(lambda address:spi.xfer2([0x80|(address>>8),address&255,0])[2])
        with trace_step('radio.monitor_descriptor'):
            block=overlay.ip_dict['timing_monitor']
        with trace_step('radio.monitor_map'):
            monitor=MMIO(block['phys_addr'],block['addr_range'])
        with trace_step('radio.monitor_identity'):
            assert (monitor.read(0),monitor.read(4))==(0x54494d31,1)
        with trace_step('radio.ps_clock_alive_gate'):
            report['clock_ready']=wait_ready(overlay.radio_mts_clock,monitor)
            ps_ch=(report['clock_ready'] or {}).get('channels',{}).get('ps')
            if board_name in ('zcu208','zcu216') and ps_ch and ps_ch.get('hz',0)>0 and ps_ch.get('last',0)>0:
                ps_ppb=(ps_ch['last']-ps_ch['hz'])*1e9/ps_ch['hz']
                if 20000.0 < abs(ps_ppb) <= 200000.0:
                    # Board XO exceeds half the +/-50 ppm VCXO pull range; auto-trim FOD1
                    # through the exact configure() path before driver bind / DCO-GATE.
                    trimmed_fod=round(int(config['dco']['fod_hz'])*(1.0+ps_ppb/1e9))
                    trimmed_cfg=dict(config,dco=dict(config['dco'],fod_hz=trimmed_fod))
                    with trace_step('radio.clockmatrix_fod1_trim',before_ps_ppb=round(ps_ppb,1),trimmed_fod_hz=trimmed_fod):
                        trim_dev=Device(trimmed_cfg['bus'],trimmed_cfg['address'])
                        try:
                            report['clockmatrix']=configure(trim_dev,trimmed_cfg,apply=True)
                        finally:
                            trim_dev.close()
                        report['lmk_ready']=wait_lmk(lambda address:spi.xfer2([0x80|(address>>8),address&255,0])[2])
                        report['clock_ready']=wait_ready(overlay.radio_mts_clock,monitor)
                        after_ps=(report['clock_ready'] or {}).get('channels',{}).get('ps') or {}
                        after_ppb=((after_ps['last']-after_ps['hz'])*1e9/after_ps['hz']) if after_ps.get('hz',0)>0 else None
                        report['clockmatrix_fod1_trim']=dict(
                            before_ps_ppb=ps_ppb,before_fod_hz=config['dco']['fod_hz'],
                            trimmed_fod_hz=trimmed_fod,after_ps_ppb=after_ppb)
                        if after_ppb is not None:
                            assert abs(after_ppb)<=25000.0, f'ClockMatrix FOD1 auto-trim residual {after_ppb:.1f} ppb exceeds +/-25000 ppb'
            report['clock_admission']='PASS'
            if clock_receipt is not None:clock_receipt(report)
        with trace_step('radio.arm_clear'):
            overlay.radio_arm.write(0,0)  # Only after the PS clock gate.
        mts=board['radio_mts']
        arguments={key:mts[key] for key in ('dac_tiles','adc_tiles','dac_reference_tile','adc_reference_tile')}
        if mts.get('reference'):
            with trace_step('radio.rfdc_reference_tiles'):
                report['rfdc_reference_tiles']=initialize_reference_tiles(
                    overlay.rfdc,overlay.ip_dict['rfdc']['parameters'],mts)
                if trace is not None:
                    from startup_trace import write_json
                    write_json(trace.path.parent/'rfdc-reference-tiles.json',report['rfdc_reference_tiles'])
        # No Clock Wizard0xA write: that legacy optional sequence is not used
        # by the PS-gated image with C_USE_DYN_RECONFIG=0.
        with trace_step('radio.mts_initialize'):
            initialize_tile_sync(overlay.rfdc,clock_wizard=None,**arguments)
        for port in board['rfdc_ports'].values():
            with trace_step('radio.converter_start',port=port):
                start_converter(overlay.rfdc,port,frequency_mhz=radio['mixer_mhz']*(1 if port['kind']=='dac' else -1),
                                pll_tile=None if mts.get('reference') else mts[port['kind']+'_source'])
        with trace_step('radio.mts_synchronize'):
            synchronize_tiles(overlay.rfdc,**arguments)
        if dac_receipt is not None:
            with trace_step('radio.dac_levels'):
                configure_dac_levels(overlay.rfdc,board['rfdc_ports'],radio,dac_receipt)
        return overlay,spi,monitor,report
    except BaseException as error:
        try:
            if report['clock_admission']!='PASS':
                report.update(clock_admission='REFUSED',error_type=type(error).__name__,error=str(error))
                if clock_receipt is not None:clock_receipt(report)
        finally:
            if spi:
                with trace_step('radio.failure_spi_close'):
                    spi.close()
            if pl_i2c_started:
                with trace_step('radio.failure_clockmatrix_i2c_stop'):
                    import oru_network
                    oru_network.stop_clockmatrix_i2c()
            with trace_step('radio.failure_overlay_free'):
                overlay.free()
        raise


def establish_epoch(overlay,clock_hz,timeout=120):
    return RadioTimebase.from_overlay(overlay,clock_hz).synchronize(timeout)


def _dac_output_current(block):
    # Private xrfdc/__init__.py:76,170 allocates int* for OutputCurr, but
    # xrfdc_functions.c:519 requires u32*. Remove when that property is fixed.
    import xrfdc
    value=xrfdc._ffi.new('u32 *')
    block._call_function_implicit('GetOutputCurr',value)  # Binding's error wrapper/library.
    return int(value[0])


def _dac_readback(block):
    def read(name):
        try:return _dac_output_current(block) if name=='OutputCurr' else getattr(block,name)
        except Exception as error:raise RuntimeError(f'{name} readback: {error}') from error
    mixer=dict(read('MixerSettings'))
    return dict(mixer=mixer,mixer_scale={0:'auto',1:1.0,2:0.7}[mixer['FineMixerScale']],
                nyquist_zone=read('NyquistZone'),decoder_mode=read('DecoderMode'),
                output_current_ua=read('OutputCurr'),qmc=dict(read('QMCSettings')))


def _mixer_field_matches(key, expected, actual, fine, api):
    if key in ('Freq', 'PhaseOffset'):
        return math.isclose(actual, expected, rel_tol=0, abs_tol=1e-6)
    if key == 'CoarseMixFreq' and fine:
        # AMD fine mode disables this path. GetMixerSettings can report OFF or BYPASS.
        disabled = (api.COARSE_MIX_OFF, api.COARSE_MIX_BYPASS)
        return expected in disabled and actual in disabled
    return actual == expected


def tune_mixer_center(rf, ports, *, previous_hz, center_hz, converter_hz, receipt, mts=None):
    """Stage the signed second-zone aliases, then update each converter tile."""
    import xrfdc
    modes = {'adc': xrfdc.MIXER_MODE_R2C, 'dac': xrfdc.MIXER_MODE_C2R}
    blocks, tiles, expected = {}, {}, {}
    for name, port in ports.items():
        kind, index = port['kind'], port['tile']
        tile = getattr(rf, kind + '_tiles')[index]
        # Under sample-clock MTS distribution (e.g. RFSoC 4x2 DAC0 fed from DAC2),
        # the destination tile's PLL is bypassed; verify lock/rate on the source tile.
        pll_tile = tile if (not mts or mts.get('reference')) else getattr(rf, kind + '_tiles')[mts[kind + '_source']]
        block = tile.blocks[port['driver_block']]
        effective_sign = 1 if kind == 'dac' else -1
        sample_hz = pll_tile.PLLConfig['SampleRate'] * 1e9
        assert (pll_tile.PLLLockStatus == 2 and math.isclose(sample_hz, converter_hz, rel_tol=0, abs_tol=1)
                and block.NyquistZone == 2), f'{name} clock or Nyquist zone changed'
        before = dict(block.MixerSettings)
        assert before['MixerType'] == xrfdc.MIXER_TYPE_FINE and before['MixerMode'] == modes[kind], f'{name} mixer geometry'
        assert _mixer_field_matches('Freq', effective_sign * (previous_hz - converter_hz) / 1e6,
                                    before['Freq'], True, xrfdc), f'{name} differs from the confirmed center'
        blocks[name] = block
        tiles.setdefault((kind, index), block)
        expected[name] = (dict(before, Freq=effective_sign * (center_hz - converter_hz) / 1e6,
                               EventSource=xrfdc.EVNT_SRC_TILE) if center_hz != previous_hz else before)
        receipt['ports'][name] = dict(port=port, pll_sample_hz=sample_hz, before=before)
    if center_hz != previous_hz:
        # Dual ADCs require TILE. One event updates the staged lanes within
        # each tile together (PG269 Update Event Use). No PLL or MTS reset.
        for name, block in blocks.items():
            block.MixerSettings = expected[name].copy()
        for (kind, tile), block in tiles.items():
            block.UpdateEvent(xrfdc.EVENT_MIXER)
            receipt['tile_updates'].append(dict(kind=kind, tile=tile, driver_ack=True))
    for name, block in blocks.items():
        info = receipt['ports'][name]
        after = dict(block.MixerSettings)
        info['after'] = after
        sign = 1 if info['port']['kind'] == 'dac' else -1
        info['center_readback_hz'] = converter_hz + sign * after['Freq'] * 1e6
        assert after.keys() == expected[name].keys() and all(
            _mixer_field_matches(key, value, after[key], True, xrfdc) for key, value in expected[name].items()
        ), f'{name} mixer readback mismatch'
        assert block.NyquistZone == 2, f'{name} Nyquist zone readback mismatch'


def configure_dac_levels(rf,ports,radio,receipt):
    """Owner-selected levels, after MTS and before arm; only xrfdc driver calls.

    Level changes do not change clocks, FIFO rate/width or NCO phase reset.
    xrfdc_mixer.c:324-350 applies scale and immediate events; xrfdc_dp.c:310
    rejects externally sourced UpdateEvent. QMC immediate updates match ota_board.
    """
    import xrfdc
    document=dict(status='PENDING',refusals=0,transmit={},output_current_readback='driver call',
        gain_default_source='radio.dac_gain' if 'dac_gain' in radio else
                            'missing radio.dac_gain: assume transmit filter loses 6 dB',
        requested=dict(mixer_scale=os.environ.get('ORU_DAC_MIXER_SCALE','1.0'),
                       current_ua=os.environ.get('ORU_DAC_CURRENT_UA','40500'),
                       gain=os.environ.get('ORU_DAC_GAIN',radio.get('dac_gain',2.0))))
    blocks={name:rf.dac_tiles[p['tile']].blocks[p['driver_block']]
            for name,p in ports.items() if p['kind']=='dac'}
    setting='DAC readback'
    try:
        assert blocks,'No transmit converters in board description'
        for name,block in blocks.items():
            document['transmit'][name]=dict(port=dict(ports[name]),before=_dac_readback(block),after=None)
        requested=document['requested']
        setting='ORU_DAC_MIXER_SCALE'
        scale=float(requested['mixer_scale'])
        assert scale in (0.7,1.0),'must be 0.7 or 1.0'
        scale_code=xrfdc.MIXER_SCALE_1P0 if scale==1.0 else xrfdc.MIXER_SCALE_0P7
        setting='ORU_DAC_CURRENT_UA'
        current=int(requested['current_ua'])
        assert 2250<=current<=40500,'must be 2250..40500 uA; driver also enforces coupling/supply limits'
        # AMD rfdc_v12_0 xrfdc_ap.c:56 defines AC coupling as 0; the
        # handoff Link_Coupling=0 selects its 2250..40500 uA AC range.
        # :63-64,1143,2801 encode/decode current in 43.75 uA steps from 1400.
        expected_current=int(int((current-1400)/43.75)*43.75+1400)
        for entry in document['transmit'].values():
            entry['current_ua']=dict(requested=current,expected_quantized=expected_current,actual=None)
        setting='ORU_DAC_GAIN'
        gain=float(requested['gain'])
        assert math.isfinite(gain) and 0<=gain<=2.0,'must be finite and 0..2.0'
        # AMD rfdc_v12_0 xrfdc_ap.c:177-184 rejects >=2; :237-240 encodes
        # floor(gain*8192) in 14 bits. 2.0 means the strongest representable code.
        encoded=min(int(gain*8192),16383)/8192
        document['gain_encoded']=encoded
        for name,block in blocks.items():
            before=document['transmit'][name]['before']
            setting='ORU_DAC_MIXER_SCALE'
            mixer=before['mixer']
            if mixer['FineMixerScale']!=scale_code:
                source=mixer['EventSource']
                assert source in (xrfdc.EVNT_SRC_IMMEDIATE,xrfdc.EVNT_SRC_SLICE,xrfdc.EVNT_SRC_TILE), \
                    'mixer update requires external event; refusing to change its event source'
                block.MixerSettings=dict(mixer,FineMixerScale=scale_code)
                if source!=xrfdc.EVNT_SRC_IMMEDIATE:block.UpdateEvent(xrfdc.EVENT_MIXER)
            setting='ORU_DAC_CURRENT_UA'
            if before['output_current_ua']!=expected_current:block.SetDACVOP(current)
            setting='ORU_DAC_GAIN'
            qmc=before['qmc']
            if not qmc['EnableGain'] or qmc['GainCorrectionFactor']!=encoded:
                block.QMCSettings=dict(qmc,EnableGain=1,GainCorrectionFactor=encoded,
                                       EventSource=xrfdc.EVNT_SRC_IMMEDIATE)
            after=_dac_readback(block)
            document['transmit'][name]['after']=after
            document['transmit'][name]['current_ua']['actual']=after['output_current_ua']
            setting='ORU_DAC_MIXER_SCALE'
            expected_mixer=dict(mixer,FineMixerScale=scale_code)
            assert after['mixer'].keys()==expected_mixer.keys(),'mixer readback fields changed'
            for key,value in expected_mixer.items():
                actual=after['mixer'][key]
                if key=='CoarseMixFreq' and mixer['MixerType']==after['mixer']['MixerType']==xrfdc.MIXER_TYPE_FINE:
                    # AMD rfdc_v12_0 xrfdc_mixer.c:573-575 disables coarse;
                    # :841-847,911-913 reads BYPASS16 or OFF0. Keep both raw.
                    document['transmit'][name]['mixer_readback_normalization']=dict(
                        field=key,before=value,after=actual,
                        reason='FINE inactive coarse OFF/BYPASS; xrfdc_mixer.c:573-575,841-847,911-913')
                assert _mixer_field_matches(key,value,actual,mixer['MixerType']==after['mixer']['MixerType']==xrfdc.MIXER_TYPE_FINE,xrfdc),f'mixer {key} readback mismatch'
            assert after['nyquist_zone']==before['nyquist_zone'],'Nyquist zone readback mismatch'
            assert after['decoder_mode']==before['decoder_mode'],'decoder mode readback mismatch'
            setting='ORU_DAC_CURRENT_UA'
            assert after['output_current_ua']==expected_current,'output current readback mismatch'
            setting='ORU_DAC_GAIN'
            assert after['qmc']['EnableGain'] and after['qmc']['GainCorrectionFactor']==encoded,'QMC gain readback mismatch'
            for key in ('EnablePhase','PhaseCorrectionFactor','OffsetCorrectionFactor'):
                assert after['qmc'][key]==qmc[key],'QMC phase/offset readback mismatch'
        document['status']='PASS'
    except Exception as error:
        document.update(status='REFUSED',refusals=1,error=f'{setting}: {error}')
        for name,block in blocks.items():
            entry=document['transmit'].setdefault(name,dict(port=dict(ports[name]),before=None))
            try:
                entry['after']=_dac_readback(block)
                if 'current_ua' in entry:entry['current_ua']['actual']=entry['after']['output_current_ua']
            except Exception as read_error:entry.update(after=None,readback_error=str(read_error))
        print('DAC_LEVEL_REFUSED: '+document['error'],flush=True)
        raise RuntimeError('DAC_LEVEL_REFUSED: '+document['error']) from error
    finally:receipt(document)
    return document
