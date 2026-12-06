#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""One zero-error policy for software loopback and remote hardware-RU receipts."""
import json
from pathlib import Path
import sys

ERRORS = ('dropped_invalid','dropped_eaxc','dropped_capacity','dropped_section',
          'dropped_grant','dropped_iq','dropped_symbol','dropped_untimed','seq_gaps',
          'rx_early','rx_late','rx_early_c','rx_late_c','unattributed_corrupt')
TRAFFIC = ('cplane_dl','uplane_dl','cplane_ul')


def last_stats(text):
    rows=[json.loads(line) for line in text.splitlines() if line.startswith('{"type":"ru_stats"')]
    assert rows, 'no RU counter snapshot'
    return rows[-1]


def check(after, before=None, require_uplink=False):
    keys=ERRORS+TRAFFIC+(('ul_uplane_sent','datapath_miss') if require_uplink else ())
    before=before if before is not None else dict.fromkeys(keys,0)
    delta={}
    for key in keys:
        assert type(after[key]) is int and type(before[key]) is int
        delta[key]=after[key]-before[key]
        assert delta[key]>=0, 'RU counters reset: '+key
    assert all(delta[k]>0 for k in TRAFFIC), 'a DU plane carried no traffic'
    assert all(delta[k]==0 for k in ERRORS), 'early/late/corrupt/dropped/sequence error: '+str(delta)
    if require_uplink:
        assert delta['ul_uplane_sent']>0 and delta['datapath_miss']==0, 'RU UL datapath is not functional'
    return delta


if __name__=='__main__':
    check(last_stats(Path(sys.argv[1]).read_text()))
    print('PASS: zero early, late, corrupt or dropped DU frames')
