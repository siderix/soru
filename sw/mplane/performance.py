# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""MP v22 10.2/10.3: interval deltas of the radio's existing receive counters.

RX_TOTAL is deliberately absent until the fabric provides a C/U-message total;
its present raw-Ethernet total is not that mandatory CUS Table 9.1-1 object.
"""
import copy
from datetime import datetime, timezone
import json
import threading
import time
import sys

MODULE = 'o-ran-performance-management'
ROOT = MODULE + ':performance-measurement-objects'
PREFIX = 'o-ran-pm:'
WINDOWS = {f'RX_{name.upper()}{suffix}': (plane, name)
           for plane, suffix in (('data', ''), ('control', '_C'))
           for name in ('on_time', 'early', 'late')}
# Hardware SeqGaps is not gated on on-time reception; software checkSequence is.
SOFTWARE = dict(RX_SEQID_ERR=('data', 'sequence_errors'))
COUNTERS = dict(WINDOWS, RX_SEQID_ERR_C=('control', 'sequence_errors'))
MASK = (1 << 64) - 1


def stamp(seconds):
    return datetime.fromtimestamp(seconds, timezone.utc).isoformat()


def period_start(now, interval):
    day = int(now) // 86400 * 86400
    return day + int(now - day) // interval * interval


def boundary(now, interval):
    # MP 10.2: seconds since UTC midnight modulo the configured interval.
    return min(period_start(now, interval) + interval, (int(now) // 86400 + 1) * 86400)


def qualified(value):
    if isinstance(value, list):
        return [qualified(v) for v in value]
    if isinstance(value, dict):
        return {PREFIX + k: qualified(v) for k, v in value.items()}
    return value


class ReceiveWindows:
    def __init__(self, hardware, tai_utc, notify, component='oru'):
        self.hardware, self.notify, self.component = hardware, notify, component
        self.gps_unix = 315964800 - (tai_utc - 19)
        self.objects = dict(COUNTERS, **({} if hardware else SOFTWARE))
        self.lock = threading.RLock()
        self.config, self.active, self.results, self.pending = {}, {}, {}, {}
        self.latest = None
        self.owner = None
        self.next_notification = None
        self.source_errors = 0
        self.reported_errors = 0

    def validate(self, config, owner=None, running=True):
        allowed = {'rx-window-measurement-interval', 'notification-interval', 'rx-window-measurement-objects'}
        for key, value in config.items():
            if key not in allowed and value not in (False, [], {}):
                raise ValueError('unsupported performance-management setting: ' + key)
        objects = {o['measurement-object']: o for o in config.get('rx-window-measurement-objects', [])}
        for name, obj in objects.items():
            if name not in self.objects:
                raise ValueError('unsupported receive-window object: ' + name)
            if (('object-unit' in obj or obj.get('active')) and obj.get('object-unit') not in ('RU', 'EAXC_ID')) or \
               (('report-info' in obj or obj.get('active')) and obj.get('report-info') != 'COUNT'):
                raise ValueError('receive-window measurement requires RU/EAXC_ID and COUNT')
        enabled = any(o.get('active', False) for o in objects.values())
        if running and self.active and self.owner is not None and owner != self.owner:
            raise ValueError('another NETCONF client owns active receive-window measurements')
        if enabled:
            for key in ('rx-window-measurement-interval', 'notification-interval'):
                if not 1 <= config.get(key, 0) <= 65535:
                    raise ValueError(key + ' must be configured in seconds (1..65535)')
        # IMMEDIATE-PM-CONFIGURATION is not advertised: deactivate first.
        for name, old in (self.active.items() if running else []):
            new = objects.get(name)
            if new is None or any(new.get(k) != old.get(k) for k in ('object-unit', 'report-info')):
                raise ValueError('deactivate receive-window object before changing/removing it')
            if any(config.get(k) != self.config.get(k) for k in ('rx-window-measurement-interval', 'notification-interval')):
                raise ValueError('deactivate measurements before changing their interval')
        return objects

    def configure(self, config, owner=None):
        with self.lock:
            objects = {o['measurement-object']: o for o in config.get('rx-window-measurement-objects', [])}
            previous = self.active
            self.active = {k: copy.deepcopy(v) for k, v in objects.items() if v.get('active', False)}
            self.config = copy.deepcopy(config)
            for name in previous.keys() - self.active.keys():
                self.results.pop(name, None)
                self.pending.pop(name, None)
            for name in self.active.keys() - previous.keys():
                self.results.pop(name, None)
                self.pending[name] = []
            if self.active and self.owner is None:
                self.owner = owner
            if not self.active:
                self.owner = None
                self.next_notification = None
            elif self.next_notification is None:
                self.next_notification = boundary(time.time(), config['notification-interval'])
            # Start/restart at the next aligned source snapshot, never include
            # traffic from before activation. The first partial interval is skipped.
            for name in self.active:
                if name not in previous:
                    self.active[name]['baseline'] = None
                    self.active[name]['ready_after'] = boundary(time.time(), config['rx-window-measurement-interval'])
                else:
                    self.active[name]['baseline'] = previous[name].get('baseline')
                    self.active[name]['ready_after'] = previous[name]['ready_after']

    def release_owner(self, session_id):
        with self.lock:
            if self.owner == session_id:
                self.owner = None  # Measurements persist; another client can now control them.

    def enabled(self):
        with self.lock:
            return bool(self.active)

    def reset(self, now=None):
        with self.lock:
            self.latest = None
            self.results.clear()
            now = time.time() if now is None else now
            for name, obj in self.active.items():
                obj['baseline'] = None
                obj['ready_after'] = boundary(now, self.config['rx-window-measurement-interval'])
                self.pending[name] = []

    def ingest(self, line):
        if not line.startswith('{"type":"pm_rx_windows"'):
            return
        try:
            sample = json.loads(line)
            assert sample['hardware'] == self.hardware
            assert sample['eaxc']
            at = sample['gps_ns'] / 1e9 + self.gps_unix
            if not sample.get('complete', True):
                with self.lock:
                    self.source_errors += 1
                    self.reset(at)
                return
            values = {}
            for name, (plane, field) in self.objects.items():
                values[name] = {int(eaxc): int(v[plane][field])
                                for eaxc, v in sample['eaxc'].items()}
                assert all(0 <= n <= MASK for n in values[name].values())
        except (ValueError, KeyError, AssertionError, TypeError):
            with self.lock:
                self.source_errors += 1
            return
        with self.lock:
            if self.latest and at <= self.latest[0]:
                self.source_errors += 1
                self.reset()
            self.latest = at, values
            interval = self.config.get('rx-window-measurement-interval')
            for name, obj in self.active.items():
                before = obj.get('baseline')
                if before is None:
                    if at < obj['ready_after']:
                        continue
                    obj['baseline'] = period_start(at, interval), values[name], boundary(at, interval)
                    continue
                start, initial, end = before
                if at < end:
                    continue
                if at >= boundary(end, interval):
                    # Missing source snapshots do not become fabricated zeros or
                    # multi-period totals labeled as one period. Rebaseline.
                    self.source_errors += 1
                    obj['baseline'] = period_start(at, interval), values[name], boundary(at, interval)
                    continue
                delta = {key: (value - initial.get(key, 0)) & MASK for key, value in values[name].items()}
                result = self.result(obj, delta)
                result.update({'start-time': stamp(start), 'end-time': stamp(end)})
                self.results[name] = result
                self.pending[name].append(result)
                obj['baseline'] = period_start(at, interval), values[name], boundary(at, interval)

    def result(self, obj, values):
        if obj['object-unit'] == 'RU':
            return {'name': self.component, 'count': sum(values.values()) & MASK}
        return {'eaxc-measured-result': [{'eaxc-id': key, 'count': value}
                                        for key, value in sorted(values.items(), key=lambda x: -1 if x[0] is None else x[0])
                                        if key is not None]}

    def document(self):
        with self.lock:
            body = {'measurement-capabilitites': {'rx-window-objects': [
                {'measurement-object': name, 'object-unit': ['RU', 'EAXC_ID']} for name in self.objects]}}
            if self.results:
                body['rx-window-measurement-objects'] = [dict({'measurement-object': name}, **{
                    k: v for k, v in result.items() if k not in ('start-time', 'end-time')})
                    for name, result in self.results.items()]
            return {PREFIX + 'performance-measurement-objects': qualified(body)}

    def poll(self, now=None):
        now = time.time() if now is None else now
        with self.lock:
            if self.source_errors != self.reported_errors:
                print('pm_source_errors=' + str(self.source_errors), file=sys.stderr, flush=True)
                self.reported_errors = self.source_errors
            if self.next_notification is None or now < self.next_notification:
                return
            rows = []
            for name, results in self.pending.items():
                if results:
                    rows.append(dict({'measurement-object': name, **results[-1]},
                                     **{'multiple-rx-window-measurement-result': results}))
                    self.pending[name] = []
            self.next_notification = boundary(now, self.config['notification-interval'])
        # libyang resolves notification leafrefs through operational callbacks;
        # never hold the provider lock across sysrepo/NETCONF work.
        if rows:
            self.notify({'rx-window-stats': rows})
