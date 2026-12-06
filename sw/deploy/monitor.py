#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Observe an already loaded timing image, with explicit CLK104 setup if requested."""

# Package-author import roots for the published layout; -I ignores PYTHONPATH.
import sys as _package_sys
from pathlib import Path as _PackagePath
_package_root = _PackagePath(__file__).resolve().parents[3]
_package_sys.path[:0] = [str(_PackagePath(__file__).resolve().parent), str(_package_root / 'board/release'), str(_package_root)]
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import signal
import subprocess
import sys
import tempfile
import time

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path[:0] = [str(HERE), str(HERE / 'host_radio'), str(HERE.parent / 'du')]
from timing_monitor import read_channel, measurement, lmk_status
from radio_time import RadioTimebase
from oru_sync import PtpMonitor, ptp4l_config, HostClockFollower, tai_utc_offset
from oru_hardware import build as describe_hardware


def query(argv):
    with tempfile.TemporaryFile() as output:
        result = subprocess.run(['timeout', '--kill-after=1', '1', 'prlimit',
                                 '--fsize=65536', '--cpu=1', '--', *argv],
                                stdout=output, stderr=subprocess.STDOUT)
        output.seek(0)
        text = output.read(65536).decode(errors='replace')
    if result.returncode:
        raise RuntimeError(f'{argv[0]} rc={result.returncode}: {text.strip()}')
    return text


def servo_status(path, now):
    # ptp4l prefixes normal logs with CLOCK_MONOTONIC seconds. Port state SLAVE is
    # reported separately: it must not be substituted for servo state s2/s3.
    with path.open('rb') as log:
        log.seek(max(0, os.fstat(log.fileno()).st_size - 65536))
        text = log.read(65536).decode(errors='replace')
    rows = re.findall(r'ptp4l\[([\d.]+)\]:.*?\boffset\s+(-?\d+)\s+s([0-3])\s+freq\s+([+-]?\d+)', text)
    if not rows:
        return {'state': 'UNAVAILABLE'}
    stamp, offset, state, frequency = rows[-1]
    age = now - float(stamp)
    # !HEURISTIC!: ten seconds allows configured summary intervals while
    # making stopped or pre-reboot logs visibly stale, never a lock claim.
    return {'state': 'STALE' if not 0 <= age <= 10 else
            ('UNLOCKED', 'JUMP', 'LOCKED', 'LOCKED_STABLE')[int(state)],
            'age_s': age, 'offset_ns': int(offset), 'frequency_ppb': int(frequency)}


def observe(action):
    try:
        return action()
    except (OSError, RuntimeError, ValueError, KeyError, subprocess.SubprocessError) as error:
        return {'state': 'UNAVAILABLE', 'reason': str(error)}


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('bitstream', type=Path, help='matching .bit/.hwh for the image already loaded')
    ap.add_argument('interface', help='RU netdev associated with the shared MAC/PHC')
    ap.add_argument('--setup', type=Path, metavar='NETDEV_MODULE', help='load this image and bind the existing optical driver built for this kernel')
    ap.add_argument('--runtime-dir', type=Path, help='new scratch directory required with --setup')
    ap.add_argument('--carrier', type=Path, help='carrier contract required for a full radio image')
    ap.add_argument('--trigger-offsets', type=Path, help='build measurement required for a full radio image')
    ap.add_argument('--calibration', type=Path, required=True, help='ru_calibration.json with ptp.tai_utc_offset_s')
    ap.add_argument('--monitor-name', default='timing_monitor')
    ap.add_argument('--ptp-socket', default='/var/run/ptp4l')
    ap.add_argument('--ptp-log', type=Path)
    ap.add_argument('--lmk-spi', nargs=2, type=int, metavar=('BUS', 'CHIP_SELECT'))
    ap.add_argument('--program-lmk', action='store_true', help='program CLK104 PLL1+PLL2 from Q3/CLKin2 and select SPI readback')
    ap.add_argument('--arm-radio-time', action='store_true', help='arm the shared timebase after PTP port and servo lock')
    ap.add_argument('--seconds', type=int, default=600, help='bounded observation duration')
    ap.add_argument('--ptp-config', type=Path, help='write diagnostic client config with UNCALIBRATED zero PCS corrections')
    args = ap.parse_args()
    assert 0 < args.seconds <= 7200
    assert not args.program_lmk or args.lmk_spi, '--program-lmk requires the BSP LMK SPI device'
    assert (args.setup is None) == (args.runtime_dir is None)
    assert args.bitstream.with_suffix('.hwh').is_file(), 'matching HWH is required'
    assert 'TMPDIR' in os.environ, 'set TMPDIR to board scratch before running'
    configured = tai_utc_offset(json.loads(args.calibration.read_text()))  # Refused before any hardware access.
    if args.ptp_config:
        with args.ptp_config.open('x') as config:
            config.write('# DIAGNOSTIC: ingress/egress PCS corrections are UNCALIBRATED.\n')
            config.write(ptp4l_config({}, args.interface, 'hardware', args.ptp_socket, latency=(0, 0)))
    from pynq import Overlay, MMIO
    hardware = describe_hardware(args.bitstream.with_suffix('.hwh'),
        json.loads(args.carrier.read_text()) if args.carrier else None, args.trigger_offsets)
    assert (hardware['network']['line_rate_mbps'], hardware['network']['fec_modes']) == (25000, ['off'])
    if args.setup:
        import oru_network
        required = query(['modinfo', '-F', 'vermagic', str(args.setup)]).split()[0]
        oru_network.check_kernel({'network': {'kernel_release': required}})
        assert not args.runtime_dir.resolve().is_relative_to('/tmp'), 'runtime output belongs on scratch'
        args.runtime_dir.mkdir()
        (args.runtime_dir/'network').mkdir()
        shutil.copyfile(args.setup, args.runtime_dir/'network/siderix_oru_net.ko')
        oru_network.stop_for_reprogram()
    if args.setup:
        from clockmatrix import Device, configure, load_config
        config=load_config(Path(__file__).with_name('zcu208.json'))
        device=Device(config['bus'],config['address'])
        try:print(json.dumps({'clockmatrix_setup':configure(device,config,apply=True)}),flush=True)
        finally:device.close()
    overlay = Overlay(str(args.bitstream), download=bool(args.setup))
    if args.program_lmk:
        sys.path.insert(0, str(HERE / 'board_clocks'))
        from clock_control import program_lmk
        print(json.dumps({'clock_setup': program_lmk(overlay, *args.lmk_spi)}), flush=True)
    spi = None
    if args.lmk_spi:
        import spidev
        spi = spidev.SpiDev()
        spi.open(*args.lmk_spi)
        spi.mode, spi.max_speed_hz = 0, 1000000
        from startup import wait_lmk
        try:
            print(json.dumps({'lmk_ready':wait_lmk(lambda address:
                spi.xfer2([0x80 | (address >> 8), address & 255, 0])[2])}),flush=True)
        except BaseException:
            spi.close()
            raise
    # Never access a radio-domain CSR or bind DMA until this PS-only gate
    # proves MMCM lock and advancing PHC events. The PHC needs no driver init.
    block=overlay.ip_dict[args.monitor_name]
    mmio=MMIO(block['phys_addr'],block['addr_range'])
    assert (mmio.read(0),mmio.read(4))==(0x54494d31,1)
    from startup import wait_ready
    print(json.dumps({'clock_ready':wait_ready(overlay.radio_mts_clock,mmio)}),flush=True)
    if args.setup:
        deployment = json.loads((HERE.parent / 'ru/ru_deployment.json').read_text())
        deployment['network_interface'] = args.interface
        dco=config['dco']
        parameters=[f'clockmatrix_bus={config["bus"]}',f'clockmatrix_address={config["address"]}',
                    f'clockmatrix_dpll={dco["dpll"]}',f'clockmatrix_max_adj={dco["max_adj_ppb"]}']
        oru_network.start(args.runtime_dir, overlay, args.runtime_dir, hardware, deployment,
                          module_parameters=parameters)
        # Publish readiness only after the driver's sign/gain is measured.
        # The shell cannot start ptp4l while these owned adjfine steps run.
        from startup import dco_sign_gain, DcoGateError
        timestamps=query(['ethtool','-T',args.interface])
        match=re.search(r'PTP Hardware Clock:\s*(\d+)',timestamps)
        assert match, 'netdev must expose its own hardware PHC index'
        phc='/dev/ptp'+match[1]
        def adjust(ppb):
            return query(['phc_ctl',phc,'--','freq',str(ppb)])
        def interrupted(signum,frame):raise SystemExit(128+signum)
        previous_handler=signal.signal(signal.SIGTERM,interrupted)
        try:
            gate=dco_sign_gain(lambda:read_channel(mmio,2),adjust,args.runtime_dir/'DCO-GATE.json')
            print(json.dumps({'dco_sign_gain':gate}),flush=True)
        except DcoGateError as error:
            print(json.dumps({'dco_sign_gain':error.receipt}),flush=True)
            raise
        finally:
            signal.signal(signal.SIGTERM,previous_handler)
        print(json.dumps({'network_setup':args.interface,'clockmatrix':'VERIFIED_VOLATILE_DCO',
                          'module_parameters':parameters,'dco_gate':'PASS','phc':phc}),flush=True)
    network = hardware['network']
    block = overlay.ip_dict[network['transport']]
    csr = MMIO(block['phys_addr'], block['addr_range'])
    ps_hz = mmio.read(0xc0+40)
    radio_hz = mmio.read(0x40+40)
    timebase = RadioTimebase.from_overlay(overlay, radio_hz)
    ptp = PtpMonitor('pmc', args.ptp_socket, 24)
    host_clock=HostClockFollower(args.interface,args.ptp_log.parent if args.ptp_log else Path(os.environ["TMPDIR"]),configured)
    end = time.monotonic() + args.seconds
    try:
        while time.monotonic() < end:
            start = time.monotonic()
            host_clock.check()
            record = {'monotonic_s': start, 'pcs_latency_calibration': 'UNVERIFIED'}
            record['clocks'] = {name: measurement(read_channel(mmio, index), ps_hz)
                                for index, name in enumerate(('radio', 'recovered', 'ps'))}
            # The monitor is on the always-running PS clock. Do not issue an
            # AXI read into the radio domain before it has produced fresh data.
            radio_available = record['clocks']['radio']['status'] == 'MEASURED'
            if radio_available:
                pcs = csr.read(0x18)
                record['pcs'] = dict(configured_mbps=network['line_rate_mbps'],
                                     configured_fec=network['fec_modes'], link_up=bool(csr.read(0) & 1),
                                     block_lock=bool(pcs & 4), rx_status=bool(pcs & 2), high_ber=bool(pcs & 1),
                                     fec_capability=csr.read(0x1c), receive_drops=csr.read(8))
            else:
                record['pcs'] = {'state': 'WAITING_FOR_RADIO_CLOCK'}
            def radio_status():
                seconds, cycles, status = timebase.snapshot()
                return dict(seconds=seconds, cycles=cycles, status_raw=status,
                            valid=bool(status & 1), rate_locked=bool(status & 2))
            record['radio_time'] = observe(radio_status) if radio_available else {'state': 'WAITING_FOR_RADIO_CLOCK'}
            record['ptp'] = observe(ptp.status)
            record['servo'] = observe(lambda: servo_status(args.ptp_log, time.monotonic())) if args.ptp_log else {'state': 'UNAVAILABLE'}
            if (args.arm_radio_time and radio_available and isinstance(record['ptp'], tuple)
                    and record['ptp'][1]['port_state'] == 'SLAVE'
                    and record['servo']['state'] in ('LOCKED', 'LOCKED_STABLE')):
                record['host_clock']=host_clock.ensure(record['ptp'])
                record['radio_arm'] = observe(lambda: timebase.synchronize(timeout=1.5))
            record['lmk'] = observe(lambda: lmk_status(lambda address:
                spi.xfer2([0x80 | (address >> 8), address & 255, 0])[2])) if spi else {'state': 'UNAVAILABLE'}
            record['link'] = observe(lambda: query(['ethtool', args.interface]))
            record['fec'] = observe(lambda: query(['ethtool', '--show-fec', args.interface]))
            record['poll_seconds'] = time.monotonic() - start
            print(json.dumps(record, default=str), flush=True)
            time.sleep(max(0, min(end-time.monotonic(), 1-record['poll_seconds'])))
    finally:
        host_clock.stop()
        if spi: spi.close()


if __name__ == '__main__': main()
