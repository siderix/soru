#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Join simultaneous raw traces; ofh_vectors supplies all radio/window facts."""
import argparse
import collections
import csv
import hashlib
import json
from pathlib import Path
import struct


def records(path):
    with path.open('rb') as f:
        assert f.read(12) == b'SIDERIX-OFH1', 'bad capture header'
        while head := f.read(12):
            assert len(head) == 12, 'truncated capture record'
            length, stamp = struct.unpack('<IQ', head)
            assert 14 <= length <= 16384
            frame = f.read(length)
            assert len(frame) == length, 'truncated capture frame'
            yield stamp, hashlib.sha256(frame).hexdigest()


def correlate(tx_capture, rx_capture, tx_csv, rx_csv, gnb, collectors, du_interval):
    assert du_interval['started_unix_ns']<du_interval['finished_unix_ns'],'invalid DU run interval'
    def rows(capture, table):
        packets = list(records(capture))
        with table.open() as f: times = list(csv.DictReader(f))
        assert len(packets) == len(times), 'timing export and capture counts differ'
        for index, ((stamp, digest), row) in enumerate(zip(packets, times)):
            assert int(row['index']) == index and int(row['gps_ns']) == stamp
            yield digest, row
    sent = collections.defaultdict(collections.deque)
    for digest, row in rows(tx_capture, tx_csv): sent[digest].append(row)
    matched = missing = negative = 0
    delay = []
    attribution = collections.Counter()
    arrivals = collections.Counter()
    for digest, rx in rows(rx_capture, rx_csv):
        if not sent[digest]: missing += 1; continue
        tx = sent[digest].popleft(); matched += 1
        transport = int(rx['unix_ns']) - int(tx['unix_ns'])
        if transport < 0: negative += 1
        delay.append(transport)
        assert rx['position'] in ('on_time', 'early', 'late'), 'unknown arrival classification'
        arrivals[rx['position']] += 1
        if rx['position'] == 'late':
            # nominal_ns is the unadvanced DL reference for UL C-plane too;
            # the existing generator's T1a values use that same reference.
            prefix = {'up_dl': 'up', 'cp_dl': 'cp_dl', 'cp_ul': 'cp_ul'}[rx['plane']]
            lead = int(tx['nominal_ns']) - int(tx['gps_ns'])
            before = lead < gnb['ru_ofh']['t1a_min_'+prefix]*1000
            attribution['already_late_at_du_stack_egress' if before else 'late_after_du_stack_egress'] += 1
    delay.sort()
    return {'matched': matched, 'rx_without_tx': missing,
            'tx_without_rx': sum(len(q) for q in sent.values()), 'negative_delay': negative,
            'delay_ns': {'min': delay[0], 'max': delay[-1], 'p99': delay[(len(delay)-1)*99//100]} if delay else None,
            'late_attribution': dict(attribution),
            'arrival_windows': dict(arrivals),
            'zero_window_errors': bool(matched) and not arrivals['early'] and not arrivals['late'],
            'timestamp_boundary': 'AF_PACKET PACKET_OUTGOING stack egress versus RU kernel ingress; not NIC wire TX',
            'collectors': collectors,
            'du_interval': du_interval,
            'complete': bool(matched) and not missing and not negative and not any(sent.values()) and
                set(collectors)=={'du','ru'} and all(s.get('interval_complete') is True and
                    s.get('count_limit_reached') is False and s.get('kernel_drops')==0 and
                    s.get('started_unix_ns',float('inf'))<=du_interval['started_unix_ns'] and
                    s.get('finished_unix_ns',0)>=du_interval['finished_unix_ns'] for s in collectors.values())}


def main():
    import yaml
    ap = argparse.ArgumentParser(description=__doc__)
    for name in ('tx_capture','rx_capture','tx_csv','rx_csv','gnb','output'): ap.add_argument(name, type=Path)
    ap.add_argument('--tx-stats',required=True,type=Path);ap.add_argument('--rx-stats',required=True,type=Path)
    ap.add_argument('--du-interval',required=True,type=Path)
    a = ap.parse_args()
    result = correlate(a.tx_capture,a.rx_capture,a.tx_csv,a.rx_csv,yaml.safe_load(a.gnb.read_text()),
                       {'du':json.loads(a.tx_stats.read_text()),'ru':json.loads(a.rx_stats.read_text())},
                       json.loads(a.du_interval.read_text()))
    a.output.write_text(json.dumps(result,indent=2)+'\n')
    print(json.dumps(result,indent=2))
    return 0 if result['complete'] else 1

if __name__ == '__main__': raise SystemExit(main())
