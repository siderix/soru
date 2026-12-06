#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Qualify sampled radio/PLL continuity; the PTP offset gates stay separate."""
import argparse
import hashlib
import json
from pathlib import Path


def summarize(text, duration=900, arm_timeout=120):
    rows=[json.loads(line) for line in text.splitlines() if line.startswith('{')]
    rows=[r for r in rows if 'monotonic_s' in r]
    first_servo=None; valid_since=None; previous=None; errors=[]
    for r in rows:
        now=r['monotonic_s']
        if previous is not None and not 0<now-previous<=5:
            errors.append('nonmonotonic/stale monitor interval')
        previous=now
        lmk=r.get('lmk',{})
        if not (lmk.get('pll1_locked') and lmk.get('pll2_locked') and not lmk.get('holdover',True)):
            errors.append('LMK lock lost or unavailable')
        locked=r.get('servo',{}).get('state') in ('LOCKED','LOCKED_STABLE')
        if locked and first_servo is None:first_servo=now
        valid=r.get('radio_time',{}).get('valid',False) and r.get('radio_time',{}).get('rate_locked',False)
        if valid and locked and valid_since is None:valid_since=now
        if valid_since is not None and (not valid or not locked):
            errors.append('radio valid or PTP servo lost after first valid')
    span=rows[-1]['monotonic_s']-valid_since if rows and valid_since is not None else 0
    arm_delay=valid_since-first_servo if first_servo is not None and valid_since is not None else None
    # !HEURISTIC!: one-second polling allows at most5s gaps; this is sampled
    # continuity, not a proof that analog lock never glitched between polls.
    passed=not errors and arm_delay is not None and 0<=arm_delay<=arm_timeout and span>=duration
    return dict(verdict='PASS_PTP_RADIO_LAB' if passed else 'FAIL',
                radio_valid_span_s=span,servo_to_radio_valid_s=arm_delay,errors=errors,
                required_span_s=duration,arm_timeout_s=arm_timeout,
                scope='sampled PLL/radio continuity; PTP-RESULT.json separately required; no absolute RF accuracy')


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('log',type=Path);ap.add_argument('output',type=Path)
    args=ap.parse_args();data=args.log.read_bytes()
    result=summarize(data.decode())
    result['log_sha256']=hashlib.sha256(data).hexdigest()
    with args.output.open('x') as output:json.dump(result,output,indent=2);output.write('\n')
    print('RADIO_RECEIPT '+json.dumps(result))
    raise SystemExit(0 if result['verdict']=='PASS_PTP_RADIO_LAB' else 1)


if __name__=='__main__':main()
