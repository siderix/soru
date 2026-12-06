#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Bounded diagnostic ownership, chronology, paths and refusal semantics."""
import gzip
import json
from pathlib import Path
import tempfile
import unittest
from unittest.mock import patch
from file_management import Files, FILE, TROUBLE, TRACE, HISTORY, FILE_COUNT, FILE_BYTES


class Diagnostics(unittest.TestCase):
    def setUp(self):
        self.directory = tempfile.TemporaryDirectory()
        self.now, self.value, self.events = 0, 0, []
        self.owner = Files(Path(self.directory.name), lambda *args: self.events.append(args),
            lambda: {'observed': self.value}, lambda: self.now)
        self.owner.__enter__()
    def tearDown(self):
        self.owner.__exit__(); self.directory.cleanup()
    def rpc(self, name, **parameters):
        return self.owner.rpc('/module:' + name, parameters, 'rpc', None)
    def sample(self, value):
        self.value = value; self.now += 1; self.owner.poll()
    def rows(self, name):
        return [json.loads(line) for line in gzip.decompress((self.owner.exports / Path(name).name).read_bytes()).splitlines()]
    def test_history_and_trace_have_opposite_time_boundaries(self):
        self.sample(10)
        self.assertEqual(self.rpc('start-troubleshooting-logs'), {'status': 'SUCCESS'})
        self.sample(20)
        module, name, data = self.events[-1]
        self.assertEqual((module, name), (TROUBLE, 'troubleshooting-log-generated'))
        self.assertEqual([r['observed'] for r in self.rows(data['log-file-name'][0])], [10])
        self.assertEqual(self.rpc('start-trace-logs'), {'status': 'SUCCESS'})
        self.sample(30)
        self.assertEqual(self.events[-1][0], TRACE)
        self.assertEqual([r['observed'] for r in self.rows(self.events[-1][2]['log-file-name'][0])], [30])
        self.rpc('stop-trace-logs')
        self.assertTrue(self.events[-1][2]['is-notification-last'])
    def test_cancellation_and_refusals_are_counted(self):
        self.rpc('start-troubleshooting-logs'); self.rpc('stop-troubleshooting-logs'); self.owner.poll()
        self.assertEqual(self.events, [])
        self.rpc('start-trace-logs')
        self.assertEqual(self.rpc('start-trace-logs')['failure-reason'], 'TRACE_ALREADY_ACTIVE')
        self.rpc('stop-trace-logs')
        self.assertEqual(self.rpc('stop-trace-logs')['failure-reason'], 'TRACE_NOT_ACTIVE')
        self.assertEqual(self.owner.refused, 2)
    def test_history_and_catalog_bounds(self):
        for i in range(HISTORY + 3): self.sample(i)
        self.assertEqual(len(self.owner.history), HISTORY)
        for i in range(FILE_COUNT + 3): self.owner.publish('troubleshooting', list(self.owner.history))
        self.assertEqual(len(self.owner.catalog()), FILE_COUNT)
        self.assertEqual(self.owner.evicted, 3)
        self.assertTrue(all(p.stat().st_size <= FILE_BYTES for p in self.owner.catalog()))
    def test_no_periodic_notification_without_a_new_file(self):
        self.owner.trace = []
        self.owner.flush_trace(False)
        self.assertEqual(self.events, [])
        self.owner.flush_trace(True)
        self.assertTrue(self.events[-1][2]['is-notification-last'])

    def test_only_catalog_files_are_readable(self):
        self.owner.publish('troubleshooting', [{'observed': 1}])
        a = self.rpc('retrieve-file-list', **{'logical-path': 'o-ran/log/'})
        b = self.rpc('retrieve-file-list', **{'logical-path': 'O-RAN/log/'})
        self.assertEqual(a, b)
        self.assertEqual(self.rpc('retrieve-file-list', **{'logical-path': 'o-ran/pm/'})['file-list'], [])
        for path in ('/etc', '../', 'o-ran/log/../', 'o-ran//log', 'o-ran/security/'):
            self.assertEqual(self.rpc('retrieve-file-list', **{'logical-path': path})['status'], 'FAILURE')
        for path in ('o-ran/log/daemon.log', 'siderix/incoming/data.bin'):
            self.assertEqual(self.rpc('file-upload', **{'local-logical-file-path': path})['reject-reason'], 'FILE_NOT_EXPORTED')
        for path in ('o-ran/log/a', 'O-RAN/PM/a', 'o-ran/transceiver/a'):
            self.assertEqual(self.rpc('file-download', **{'local-logical-file-path': path})['reject-reason'], 'PROTECTED_DOWNLOAD_FOLDER')
        linked = self.owner.exports / ('trace-' + '0'*32 + '.jsonl.gz')
        linked.symlink_to('/etc/passwd')
        self.assertNotIn(linked, self.owner.catalog())
        self.assertEqual(self.rpc('file-upload', **{'local-logical-file-path': 'o-ran/log/' + linked.name})['status'], 'FAILURE')
    def test_transfer_timeout_is_terminal_and_counted(self):
        from file_management import execute
        import subprocess
        with patch('file_management.subprocess.run', side_effect=subprocess.TimeoutExpired('transfer', 15)):
            status, reason = execute({'upload': True})
        self.assertEqual((status, reason), ('FAILURE', 'TRANSFER_TIMEOUT'))
    def test_real_collector_excludes_free_form_and_endpoint_identity(self):
        from types import SimpleNamespace
        import threading
        from ru_mplane import RuDatastore, U
        owner = RuDatastore.__new__(RuDatastore)
        owner.controller = SimpleNamespace(lock=threading.RLock(),
            config={U: {'tx-array-carriers': [{'name': 'private-material-sentinel', 'active': 'ACTIVE'}]}},
            faults={'private-material-sentinel': ('FAILED', None)})
        owner.pm = SimpleNamespace(lock=threading.RLock(),
            latest=(1, {'RX_EARLY': {123: 2, 456: 3}}))
        self.assertEqual(owner.diagnostic_sample(),
            {'active_carriers': 1, 'carrier_faults': 1, 'rx_early': 5})

    def test_refuses_busy_transfer_before_opening_another_connection(self):
        from concurrent.futures import Future
        self.owner.job = (Future(), True, 'unused', 'unused')
        result = self.rpc('file-upload')
        self.assertEqual(result['reject-reason'], 'TRANSFER_BUSY')
        self.assertEqual(self.owner.refused, 1)
        self.owner.job = None

    def test_non_numeric_collector_input_is_an_assertion(self):
        self.owner.observe = lambda: {'unapproved': 'free-form input'}
        with self.assertRaises(AssertionError): self.owner.poll()


if __name__ == '__main__': unittest.main()
