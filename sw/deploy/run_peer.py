#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Use generated peers and unchanged OC2 tools; no NIC driver operations."""

# Package-author import roots for the published layout; -I ignores PYTHONPATH.
import sys as _package_sys
from pathlib import Path as _PackagePath
_package_root = _PackagePath(__file__).resolve().parents[0]
_package_sys.path[:0] = [str(_PackagePath(__file__).resolve().parent), str(_package_root / 'board/release'), str(_package_root)]
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent))
from link_gate import require_fpga

ROOT = Path(__file__).resolve().parent


def arguments(peer):
    value = json.loads((ROOT/'peers'/peer/'inputs.json').read_text())
    return sum(([key, str(item)] for key, item in value.items()), []) + [
        '--activation', str(ROOT/'peers'/peer/'activation.json')]


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('stage', choices=('preflight', 'setup-link', 'trace', 'replay'))
    ap.add_argument('peer', choices=('plain', 'vlan5'))
    ap.add_argument('output', type=Path, help='new absolute trace file or receipt directory')
    ap.add_argument('--pcap', type=Path)
    ap.add_argument('--ptp-master-log', type=Path)
    ap.add_argument('--ptp-slave-log', type=Path)
    ap.add_argument('--phc2sys-log', type=Path)
    ap.add_argument('--board-status-log',type=Path,help='continuously mirrored live board counters.jsonl; required before replay')
    args = ap.parse_args()
    assert args.output.is_absolute() and not args.output.exists()
    args.output = args.output.resolve()
    assert all(args.output != path and path not in args.output.parents
               for path in map(Path, ('/tmp', '/dev/shm', '/run'))), 'Use persistent root-owned scratch, not a logout-cleaned path'
    temporary = args.output.with_name(args.output.name+'.tmp')
    temporary.mkdir()
    os.environ['TMPDIR'] = str(temporary)
    common = arguments(args.peer)
    if args.stage == 'trace':
        values = dict(zip(common[::2], common[1::2]))
        command = [sys.executable, '-IB', str(ROOT/'orin/make_trace.py'), str(args.output),
                   '--du-mac', values['--du-mac'], '--ru-mac', values['--ru-mac'],
                   '--vlan', values['--vlan'], '--count', '768000', '--duration', '60',
                   '--size', str(int(values['--mtu']) + (14 if args.peer == 'plain' else 18))]
    else:
        if args.stage == 'setup-link':
            values=dict(zip(common[::2],common[1::2]))
            interface=values['--interface']
            present=json.loads(subprocess.check_output(['ip','-j','link','show','dev',interface],text=True))[0]
            assert present['address'].lower()==values['--du-mac'].lower(), 'Wrong interface/MAC; no setup mutation'
            link_output=args.output.with_name(args.output.name+'.link')
            generic=(Path(__file__).resolve().parent.parent/'du/orin_preflight.py' if (Path(__file__).resolve().parent.parent/'du/orin_preflight.py').is_file() else ROOT/'common/examples/ru_timing/orin_preflight.py')
            setup=subprocess.run([sys.executable,'-B',str(generic),interface,str(link_output),'--setup-link'])
            proof=json.loads((link_output/'report.json').read_text())
            assert setup.returncode in (0,2) and proof['verdict']['configured_25g'], '25G configuration refused; retain link report'
            fec_refused=any(x['step']=='set_fec'for x in proof['setup_refusals'])
            assert not fec_refused or proof['verdict']['link_up_25g_fec_off'], 'FEC-off refused; retain exact refusal'
            print(json.dumps({'peer_setup':str(link_output),'carrier':'VERIFIED' if proof['verdict']['link_up_25g_fec_off'] else 'PENDING_FPGA_OVERLAY','PTP':'NOT_RUN'}))
        command = [sys.executable, '-IB', str(ROOT/'orin/a0.py'), args.stage,
                   *common, '--out', str(args.output)]
        if args.stage == 'replay':
            assert args.board_status_log is not None, 'Live FPGA PCS evidence is required before any replay'
            proof=require_fpga(args.board_status_log)
            print(json.dumps({'fpga_link_gate':proof}))
            assert args.pcap and args.pcap.is_file()
            command += ['--pcap', str(args.pcap)]
            for name in ('ptp_master_log', 'ptp_slave_log', 'phc2sys_log'):
                if value := getattr(args, name):
                    command += ['--'+name.replace('_', '-'), str(value)]
    return subprocess.run(command).returncode


if __name__ == '__main__':
    raise SystemExit(main())
