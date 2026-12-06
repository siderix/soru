# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""MP v22 11.1/11.2/11.4: alarm lifecycle projected from existing fault owners."""
import copy
from datetime import datetime, timezone
import threading

MODULE = 'o-ran-fm'
ROOT = MODULE + ':active-alarm-list'


class AlarmList:
    def __init__(self, notify, component):
        self.notify = notify
        self.component = component
        self.active = {}
        self.lock = threading.Lock()

    def observe(self, sync, faults, objects):
        """No fault detection here: consume SyncAuthority and CarrierController."""
        rows = []
        source = f"/ietf-hardware:hardware/component[name='{self.component}']"
        def alarm(number, name, severity, text, origin, affected, kind):
            rows.append({'fault-id': number, 'fault-name': name, 'fault-source': origin,
                         'fault-severity': severity, 'fault-text': text, 'alarm-type': kind,
                         'affected-objects': [{'name': path, 'identifier': path} for path in affected]})
        # Annex A common alarms: PTP is the only supported external sync source.
        # HOLDOVER can lose that source while the radio remains synchronized.
        if sync['ptp-status']['lock-state'] != 'LOCKED':
            alarm(17, 'No external sync source', 'MAJOR', 'PTP has lost its external reference.',
                  source, objects.values(), 'EQUIPMENT-ALARM')
        if sync['sync-status']['sync-state'] == 'FREERUN':
            alarm(18, 'Synchronisation Error', 'CRITICAL', 'The radio synchronization owner reports FREERUN.',
                  source, objects.values(), 'EQUIPMENT-ALARM')
        # Vendor range starts at 1000 (MP 11.4); one existing failure per carrier.
        if 'datapath' in faults:
            status, keys = faults['datapath']
            assert status == 'FAILED'
            for key in sorted(keys & objects.keys()):
                alarm(1000, 'Radio datapath failure', 'MAJOR',
                      'The radio datapath stopped while this carrier was active.',
                      objects[key], [objects[key]], 'PROCESSING-ERROR-ALARM')
        self.update(rows)

    def update(self, rows):
        now = datetime.now(timezone.utc).isoformat()
        desired = {(r['fault-id'], r['fault-source'], r['fault-severity']): r for r in rows}
        assert len(desired) == len(rows)
        with self.lock:
            previous = self.active
            # Publish the whole snapshot before notifying: severity changes
            # clear the old identity and raise the new one atomically (MP 11.4).
            self.active = {key: dict(row, **{'is-cleared': False, 'event-time':
                previous[key]['event-time'] if key in previous else now})
                for key, row in desired.items() if row['fault-severity'] != 'WARNING'}
            cleared = [dict(row, **{'is-cleared': True, 'event-time': now})
                       for key, row in previous.items() if key not in self.active]
            raised = [dict(row, **{'is-cleared': False, 'event-time': now})
                      for key, row in desired.items() if key not in previous]
        # Never hold the provider lock across sysrepo notification work.
        for event in cleared + raised:
            self.notify(event)

    def document(self):
        def qualified(node):
            if isinstance(node, list): return [qualified(v) for v in node]
            if isinstance(node, dict): return {MODULE + ':' + k: qualified(v) for k, v in node.items()}
            return node
        with self.lock:
            return {ROOT: qualified({'active-alarms': copy.deepcopy(list(self.active.values()))})}
