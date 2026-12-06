# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Converter driver calls and loader order; no hardware or native library runs."""
from contextlib import ExitStack
import json
import os
from pathlib import Path
import sys
from types import SimpleNamespace
from unittest.mock import MagicMock, patch

import pytest
import oru_board
import radio_time_bootstrap as bootstrap
from test_oru_board import stand_in_release, controller

API=SimpleNamespace(_ffi=SimpleNamespace(new=lambda typename:[0]),MIXER_SCALE_1P0=1,MIXER_SCALE_0P7=2,
    EVNT_SRC_IMMEDIATE=0,EVNT_SRC_SLICE=1,EVNT_SRC_TILE=2,EVENT_MIXER=1,
    MIXER_TYPE_FINE=2,COARSE_MIX_OFF=0,COARSE_MIX_BYPASS=16)


class Block:
    def __setattr__(self,name,value):
        if name=='MixerSettings' and hasattr(self,name):
            value=dict(value,Freq=value['Freq']+3932.16/(1<<48))  # One NCO word.
            if value['MixerType']==API.MIXER_TYPE_FINE:value['CoarseMixFreq']=API.COARSE_MIX_OFF
        super().__setattr__(name,value)
    def __init__(self,source=2):
        self.MixerSettings=dict(Freq=-307.02,MixerMode=3,MixerType=2,
            EventSource=source,PhaseOffset=0.,CoarseMixFreq=0,FineMixerScale=2)
        self.QMCSettings=dict(EnableGain=0,EnablePhase=0,GainCorrectionFactor=1.,
            PhaseCorrectionFactor=0.,OffsetCorrectionFactor=0,EventSource=2)
        self.NyquistZone=2;self.DecoderMode=1;self.OutputCurr=19993
        self.events=[];self.currents=[]
    def _call_function_implicit(self,name,value):
        assert name=='GetOutputCurr'
        value[0]=self.OutputCurr
    def UpdateEvent(self,event):self.events.append(event)
    def SetDACVOP(self,current):
        if not 2250<=current<=40500:raise RuntimeError('DAC current out of range')
        self.currents.append(current);self.OutputCurr=int(int((current-1400)/43.75)*43.75+1400)


@pytest.fixture
def converters():
    with patch.dict(os.environ,{},clear=True),patch.dict(sys.modules,xrfdc=API):
        blocks=[Block(),Block(0)]
        rf=SimpleNamespace(dac_tiles=[SimpleNamespace(blocks=[b]) for b in blocks])
        ports={f'DAC_{i}':dict(kind='dac',tile=i,driver_block=0) for i in range(2)}
        ports['ADC_A']=dict(kind='adc',tile=0,driver_block=0)
        yield rf,ports,blocks


def run(converters,radio=None):
    rf,ports,_=converters;receipts=[]
    result=bootstrap.configure_dac_levels(rf,ports,radio or {},receipts.append)
    assert receipts==[result]
    return result


def test_owner_defaults_and_unconditional_receipt(converters):
    doc=run(converters)
    assert doc['status']=='PASS' and doc['refusals']==0
    assert doc['output_current_readback']=='driver call'
    assert 'assume transmit filter loses 6 dB' in doc['gain_default_source']
    assert doc['requested']==dict(mixer_scale='1.0',current_ua='40500',gain=2.0)
    assert doc['gain_encoded']==16383/8192
    assert len(doc['transmit'])==2
    for entry in doc['transmit'].values():
        before,after=entry['before'],entry['after']
        assert before['mixer_scale']==0.7 and before['output_current_ua']==19993
        assert after['mixer_scale']==1.0 and after['output_current_ua']==40468
        assert after['qmc']['EnableGain']==1 and after['qmc']['GainCorrectionFactor']==16383/8192
        assert after['mixer']==dict(before['mixer'],FineMixerScale=1,
                                  Freq=before['mixer']['Freq']+3932.16/(1<<48))
        assert (after['nyquist_zone'],after['decoder_mode'])==(2,1)
    assert converters[2][0].events==[1] and converters[2][1].events==[]


def test_opt_outs_and_corrected_filter_plan(converters):
    with patch.dict(os.environ,ORU_DAC_MIXER_SCALE='0.7',ORU_DAC_CURRENT_UA='20000',ORU_DAC_GAIN='1.0'):
        doc=run(converters,dict(dac_gain=2.0))
    for block in converters[2]:
        assert block.MixerSettings['FineMixerScale']==2 and not block.currents and not block.events
        assert block.QMCSettings['GainCorrectionFactor']==1.0
    assert doc['gain_encoded']==1.0
    assert run(converters,dict(dac_gain=1.0))['gain_encoded']==1.0


@pytest.mark.parametrize('variable,value',[
    ('ORU_DAC_MIXER_SCALE','0.8'),('ORU_DAC_CURRENT_UA','2249'),
    ('ORU_DAC_CURRENT_UA','40501'),('ORU_DAC_CURRENT_UA','nan'),
    ('ORU_DAC_GAIN','nan'),('ORU_DAC_GAIN','-0.1'),('ORU_DAC_GAIN','2.1')])
def test_invalid_settings_refuse_before_writes(converters,variable,value):
    receipts=[]
    with patch.dict(os.environ,{variable:value}),pytest.raises(RuntimeError,match=variable):
        bootstrap.configure_dac_levels(*converters[:2],{},receipts.append)
    assert receipts[0]['status']=='REFUSED' and receipts[0]['refusals']==1
    for block in converters[2]:
        assert not block.events and not block.currents
        assert block.QMCSettings['EnableGain']==0


@pytest.mark.parametrize('fault',['driver','current','frequency','mode','zone','scale','gain','external'])
def test_driver_or_readback_refusal_is_counted(converters,fault):
    block=converters[2][0];original=block.SetDACVOP
    def change(current):
        original(current)
        if fault=='driver':raise RuntimeError('coupling/supply mode refuses current')
        if fault=='current':block.OutputCurr=20000
        if fault=='frequency':block.MixerSettings['Freq']+=1
        if fault=='mode':block.MixerSettings['MixerMode']=0
        if fault=='zone':block.NyquistZone=1
        if fault=='scale':block.MixerSettings['FineMixerScale']=2
    block.SetDACVOP=change
    if fault=='gain':
        class RefusedGain(Block):
            def __setattr__(self,name,value):
                if name=='QMCSettings':value=dict(value,GainCorrectionFactor=1.)
                super().__setattr__(name,value)
        block.__class__=RefusedGain
    if fault=='external':block.MixerSettings['EventSource']=3
    receipts=[]
    with pytest.raises(RuntimeError,match='DAC_LEVEL_REFUSED'):
        bootstrap.configure_dac_levels(*converters[:2],{},receipts.append)
    assert receipts[0]['refusals']==1 and receipts[0]['status']=='REFUSED'
    assert receipts[0]['transmit']['DAC_0']['after'] is not None
    if fault in ('driver','current'):assert 'ORU_DAC_CURRENT_UA' in receipts[0]['error']


def test_loader_levels_after_sync_and_before_return(converters,tmp_path):
    from board_clocks import clockmatrix, clk104 as clock_control
    rf,ports,_=converters;events=[];monitor=MagicMock()
    monitor.read.side_effect={0:0x54494d31,4:1}.__getitem__
    overlay=SimpleNamespace(rfdc=rf,radio_mts_clock=MagicMock(),radio_arm=MagicMock(),
        ip_dict={'timing_monitor':dict(phys_addr=0,addr_range=4096)},free=MagicMock())
    profile=tmp_path/'clock.json';profile.write_text(json.dumps(dict(clock_spi=dict(lmk_bus=1,lmk_chip_select=1))))
    helpers=SimpleNamespace(initialize_tile_sync=lambda *a,**k:events.append('initialize'),
        synchronize_tiles=lambda *a,**k:events.append('sync'),
        start_converter=lambda *a,**k:events.append('start'),initialize_reference_tiles=MagicMock())
    def receipt(doc):
        assert events==['initialize','start','start','start','sync']
        assert doc['status']=='PASS';events.append('levels')
    with ExitStack() as stack:
        stack.enter_context(patch.dict(sys.modules,pynq=SimpleNamespace(Overlay=lambda _:overlay,MMIO=lambda *a:monitor),
            spidev=SimpleNamespace(SpiDev=MagicMock()),siderix_rfdc=helpers))
        stack.enter_context(patch('rfdc_binding.require_mts',return_value={}))
        stack.enter_context(patch.object(clockmatrix,'Device'))
        stack.enter_context(patch.object(clockmatrix,'configure',return_value={}))
        stack.enter_context(patch.object(clockmatrix,'load_config',return_value=dict(bus=1,address=1)))
        for name in ('program_lmk','program_lmx'):stack.enter_context(patch.object(clock_control,name,return_value={}))
        for name in ('wait_lmk','wait_ready'):stack.enter_context(patch.object(bootstrap,name,return_value={}))
        stack.enter_context(patch.object(Path,'is_file',return_value=True))
        board=dict(name='zcu208',rfdc_ports=ports,radio_mts=dict(dac_tiles=3,adc_tiles=1,
            dac_reference_tile=0,adc_reference_tile=0,dac_source=0,adc_source=0))
        assert bootstrap.load_radio(tmp_path/'test.bit',profile,board,dict(mixer_mhz=1),dac_receipt=receipt)[0] is overlay
    assert events[-1]=='levels'


def test_platform_writes_dac_receipt(tmp_path):
    release=stand_in_release(tmp_path);platform=controller(release).app.platform
    def loaded(*args,**kwargs):
        kwargs['dac_receipt'](dict(status='PASS',refusals=0,transmit={}))
        raise RuntimeError('stop after receipt')
    with patch('oru_board.verify',return_value=json.loads((release/'release.json').read_text())), \
         patch('oru_board.oru_network'),patch('oru_board.load_radio',side_effect=loaded), \
         pytest.raises(RuntimeError,match='stop after receipt'):
        platform.start()
    assert json.loads((platform.state/'dac-level.json').read_text())['status']=='PASS'




@pytest.mark.parametrize('requested,expected',[(40500,40468),(20000,19993)])
def test_current_driver_quantization_and_already_set(converters,requested,expected):
    with patch.dict(os.environ,ORU_DAC_CURRENT_UA=str(requested)):
        doc=run(converters)
        for entry in doc['transmit'].values():
            assert entry['current_ua']==dict(requested=requested,expected_quantized=expected,actual=expected)
            assert entry['after']['output_current_ua']==expected
        for block in converters[2]:block.currents.clear()
        run(converters)
    assert all(not b.currents for b in converters[2])


@pytest.mark.parametrize('getter',['DecoderMode','OutputCurr'])
def test_failed_readback_names_property_and_refuses(converters,getter):
    block=converters[2][0]
    class FailedReadback(Block):
        def __getattribute__(self,name):
            if name==getter:raise RuntimeError('native getter failed')
            return super().__getattribute__(name)
    block.__class__=FailedReadback;receipts=[]
    with pytest.raises(RuntimeError,match=getter):
        bootstrap.configure_dac_levels(*converters[:2],{},receipts.append)
    assert receipts[0]['status']=='REFUSED' and receipts[0]['refusals']==1
    assert getter in receipts[0]['error']
    assert getter in receipts[0]['transmit']['DAC_0']['readback_error']


@pytest.mark.parametrize('key,delta,accepted',[
    ('Freq',3932.16/(1<<48),True),('Freq',0.001,False),
    ('PhaseOffset',1e-12,True),('PhaseOffset',0.001,False)])
def test_mixer_float_round_trip_and_real_change(converters,key,delta,accepted):
    block=converters[2][0]
    class MixerRoundTrip(Block):
        def __setattr__(self,name,value):
            if name=='MixerSettings' and hasattr(self,name):
                value=dict(value);value[key]+=delta
            super().__setattr__(name,value)
    block.__class__=MixerRoundTrip
    if accepted:
        doc=run(converters)
        before,after=(doc['transmit']['DAC_0'][k]['mixer'][key] for k in ('before','after'))
        assert 0<abs(after-before)<1e-6
    else:
        with pytest.raises(RuntimeError,match=f'mixer {key} readback mismatch'):run(converters)


@pytest.mark.parametrize('before,after',[(16,0),(0,0),(16,16),(0,16)])
def test_fine_inactive_coarse_readbacks_keep_raw_values(converters,before,after):
    block=converters[2][0];block.MixerSettings['CoarseMixFreq']=before
    # Default fake setter follows AMD: initial BYPASS16 -> fine coarse OFF0.
    if after:
        original=block.SetDACVOP
        def bypass(current):
            original(current);block.MixerSettings['CoarseMixFreq']=after
        block.SetDACVOP=bypass
    doc=run(converters);entry=doc['transmit']['DAC_0']
    assert entry['before']['mixer']['CoarseMixFreq']==before
    assert entry['after']['mixer']['CoarseMixFreq']==after
    reason=entry['mixer_readback_normalization']
    assert (reason['field'],reason['before'],reason['after'])==('CoarseMixFreq',before,after)
    assert 'xrfdc_mixer.c:573-575' in reason['reason']


@pytest.mark.parametrize('before,after,kind',[(2,0,2),(0,4,2),(2,2,2),(16,0,1),(16,0,0)])
def test_other_coarse_values_and_nonfine_changes_still_refuse(converters,before,after,kind):
    block=converters[2][0];block.MixerSettings.update(CoarseMixFreq=before,MixerType=kind)
    original=block.SetDACVOP
    def changed(current):
        original(current);block.MixerSettings['CoarseMixFreq']=after
    block.SetDACVOP=changed
    with pytest.raises(RuntimeError,match='CoarseMixFreq readback mismatch'):run(converters)


@pytest.mark.parametrize('key,value',[('MixerType',1),('EventSource',1),('PhaseOffset',.001)])
def test_coarse_equivalence_never_hides_other_mixer_changes(converters,key,value):
    block=converters[2][0];block.MixerSettings['CoarseMixFreq']=16
    original=block.SetDACVOP
    def changed(current):
        original(current);block.MixerSettings[key]=value
    block.SetDACVOP=changed
    with pytest.raises(RuntimeError,match='readback mismatch'):run(converters)
