#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Summarize ptp4l servo estimates; Stage A lab gates are assumptions, not RF accuracy."""
import argparse
import hashlib
import json
import math
from pathlib import Path
import re

STAMP = re.compile(r'ptp4l\[\s*([\d.]+)\]:\s*(.*)')
SAMPLE = re.compile(r'\b(?:master )?offset\s+([+-]?\d+)\s+s([0-3])\s+freq\s+([+-]?[\d.]+)(?:\s+path delay\s+([+-]?\d+))?')
PORT = re.compile(r'\bport\s+(\d+)(?:\s+\([^()\s]+\))?:\s+\w+\s+to\s+(\w+)\b')


def summarize(text, role='slave', duration=600, settle=30, rms_limit=100, max_limit=1000):
    timeline = []; samples = []; errors = []; port = None; servo = None; locked_since = None
    last_stamp = None; master_seen = False
    for number, line in enumerate(text.splitlines(), 1):
        line = re.sub(r'\x1b\[[0-?]*[ -/]*[@-~]', '', line)
        m = STAMP.search(line)
        if not m: continue
        stamp = float(m[1]); body = m[2]
        if last_stamp is not None and stamp < last_stamp: errors.append(f'nonmonotonic log at line {number}')
        last_stamp = stamp
        p = PORT.search(body)
        if p and p[1] != '0':
            port = p[2]; master_seen |= port == 'MASTER'
            timeline.append({'time_s': stamp, 'port': int(p[1]), 'state': port})
            if port != 'SLAVE': locked_since = None; samples = []
        s = SAMPLE.search(body)
        if s:
            state = int(s[2])
            if state != servo:
                timeline.append({'time_s': stamp, 'servo': 's'+str(state)})
                servo = state
            if state in (2, 3) and port == 'SLAVE':
                if locked_since is None: locked_since = stamp
                if stamp >= locked_since + settle:
                    samples.append({'time_s': stamp, 'offset_ns': int(s[1]), 'frequency_ppb': float(s[3]),
                                    'path_delay_ns': int(s[4]) if s[4] is not None else None})
            else: locked_since = None; samples = []
        elif re.search(r'\boffset\s+[+-]?\d+\s+s', body):
            errors.append(f'malformed offset row at line {number}')
        if any(x in body.lower() for x in ('timed out', 'timestamping failed', 'failed to', 'fault_detected')):
            errors.append(f'line {number}: {body}')
    offsets = [s['offset_ns'] for s in samples]
    span = samples[-1]['time_s']-samples[0]['time_s'] if len(samples)>1 else 0
    gaps = [b['time_s']-a['time_s'] for a,b in zip(samples,samples[1:])]
    tail_gap = last_stamp-samples[-1]['time_s'] if samples else None
    frequencies=[s["frequency_ppb"] for s in samples]
    freq_mean=sum(frequencies)/len(frequencies) if frequencies else None
    rms = math.sqrt(sum(x*x for x in offsets)/len(offsets)) if offsets else None
    maximum = max(map(abs,offsets)) if offsets else None
    # !HEURISTIC!: lab-only thresholds and 2 s maximum sample gap. No absolute
    # accuracy claim: both PCS delays and the GM frequency remain uncalibrated.
    passed = (master_seen and port=='MASTER' if role=='master' else
              port=='SLAVE' and servo in (2,3) and span>=duration and
              bool(offsets) and rms<=rms_limit and maximum<=max_limit and max(gaps,default=0)<=2 and tail_gap<=2)
    return {'status': 'PASS_STAGE_A_LAB' if passed and not errors else 'FAIL_OR_INCOMPLETE',
            'role':role, 'timing_mode':'PTP_ONLY_STAGE_A', 'last_port_state':port,
            'last_servo_state':None if servo is None else 's'+str(servo), 'servo_state_timeline':timeline,
            'statistics':{'samples':len(samples),'span_s':span,'offset_rms_ns':rms,'max_abs_offset_ns':maximum,
                          'max_sample_gap_s':max(gaps,default=None),'last_sample_age_s':tail_gap,
                          'frequency_mean_ppb':freq_mean,
                          'frequency_min_ppb':min(frequencies,default=None),'frequency_max_ppb':max(frequencies,default=None),
                          'frequency_stddev_ppb':math.sqrt(sum((f-freq_mean)**2 for f in frequencies)/len(frequencies)) if frequencies else None,
                          'path_delay_min_ns':min((s['path_delay_ns'] for s in samples if s['path_delay_ns'] is not None),default=None),
                          'path_delay_max_ns':max((s['path_delay_ns'] for s in samples if s['path_delay_ns'] is not None),default=None)},
            'assumed_lab_gates':{'settle_s':settle,'continuous_measurement_s':duration,'rms_ns':rms_limit,'max_abs_ns':max_limit,'max_sample_gap_s':2},
            'errors':errors, 'scope':'servo-estimated relative PTP only; no SyncE, absolute RF accuracy or conformance claim'}


def main():
    ap=argparse.ArgumentParser(description=__doc__);ap.add_argument('log',type=Path);ap.add_argument('output',type=Path)
    ap.add_argument('--role',choices=('master','slave'),default='slave')
    ap.add_argument('--duration',type=float,default=600);ap.add_argument('--settle',type=float,default=30)
    ap.add_argument('--rms-ns',type=float,default=100);ap.add_argument('--max-ns',type=float,default=1000)
    a=ap.parse_args();assert a.duration>0 and a.settle>=0 and a.rms_ns>0 and a.max_ns>0
    assert a.log.stat().st_size<=1_024_000_000,'bounded logs only'
    data=a.log.read_bytes();result=summarize(data.decode(errors='replace'),a.role,a.duration,a.settle,a.rms_ns,a.max_ns)
    result.update(log=str(a.log),log_sha256=hashlib.sha256(data).hexdigest())
    a.output.write_text(json.dumps(result,indent=2)+'\n');print('PTP_RECEIPT='+json.dumps(result,separators=(',',':')))
    return 0 if result['status']=='PASS_STAGE_A_LAB' else 1


if __name__=='__main__':raise SystemExit(main())
