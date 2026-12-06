# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Unit tests for file_management.py pre-pinned SFTP host-key fallback."""
import base64
import importlib.util
import json
import os
from pathlib import Path
import tempfile
import unittest
from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.asymmetric import rsa

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('candidate_file_mgmt', HERE / 'file_management.py')
fm = importlib.util.module_from_spec(spec)
spec.loader.exec_module(fm)


class PinnedKeyTests(unittest.TestCase):
    def setUp(self):
        self.key = rsa.generate_private_key(public_exponent=65537, key_size=2048).public_key()
        self.der_b64 = base64.b64encode(
            self.key.public_bytes(serialization.Encoding.DER, serialization.PublicFormat.SubjectPublicKeyInfo)
        ).decode()
        self.ssh_b64 = self.key.public_bytes(
            serialization.Encoding.OpenSSH, serialization.PublicFormat.OpenSSH
        ).decode().split()[1]
        self.old_env = os.environ.pop('ORU_SFTP_PINNED_KEYS_FILE', None)

    def tearDown(self):
        if self.old_env is not None:
            os.environ['ORU_SFTP_PINNED_KEYS_FILE'] = self.old_env
        else:
            os.environ.pop('ORU_SFTP_PINNED_KEYS_FILE', None)

    def _params(self, with_rpc_key=False, host='192.168.185.10', port=22223):
        p = {
            'remote-file-path': f'sftp://uploader@{host}:{port}/logs/file.gz',
            'password': {'password': 'test-only-password'},
        }
        if with_rpc_key:
            p['server'] = {'keys': [{'algorithm': 'o-ran-file-management:rsa2048', 'public-key': self.der_b64}]}
        return p

    def test_no_rpc_key_and_no_store_still_refused(self):
        with self.assertRaisesRegex(fm.Refused, 'SERVER_KEY_REQUIRED'):
            fm.remote(self._params(with_rpc_key=False))

    def test_rpc_key_still_works_and_wins(self):
        job = fm.remote(self._params(with_rpc_key=True))
        self.assertEqual(job['keys'], [self.ssh_b64])

    def test_pinned_store_matches_exact_host_port_and_refuses_other_hosts(self):
        with tempfile.TemporaryDirectory() as td:
            store = Path(td) / 'pinned.json'
            store.write_text(json.dumps({'192.168.185.10:22223': [self.ssh_b64]}))
            os.chmod(store, 0o600)
            os.environ['ORU_SFTP_PINNED_KEYS_FILE'] = str(store)

            job = fm.remote(self._params(with_rpc_key=False))
            self.assertEqual(job['keys'], [self.ssh_b64])

            with self.assertRaisesRegex(fm.Refused, 'SERVER_KEY_REQUIRED'):
                fm.remote(self._params(with_rpc_key=False, host='192.168.185.99', port=22223))
            with self.assertRaisesRegex(fm.Refused, 'SERVER_KEY_REQUIRED'):
                fm.remote(self._params(with_rpc_key=False, host='192.168.185.10', port=22))

    def test_world_readable_pinned_store_refused(self):
        with tempfile.TemporaryDirectory() as td:
            store = Path(td) / 'pinned.json'
            store.write_text(json.dumps({'192.168.185.10:22223': [self.ssh_b64]}))
            os.chmod(store, 0o644)
            os.environ['ORU_SFTP_PINNED_KEYS_FILE'] = str(store)
            with self.assertRaisesRegex(fm.Refused, 'INVALID_PINNED_KEY_STORE'):
                fm.remote(self._params(with_rpc_key=False))


if __name__ == '__main__':
    result = unittest.TextTestRunner(verbosity=2).run(
        unittest.defaultTestLoader.loadTestsFromTestCase(PinnedKeyTests))
    (HERE / 'regression.json').write_text(json.dumps({
        'status': 'PASS' if result.wasSuccessful() else 'FAIL',
        'tests_run': result.testsRun,
        'failures': len(result.failures),
        'errors': len(result.errors),
    }, indent=2))
    raise SystemExit(not result.wasSuccessful())
