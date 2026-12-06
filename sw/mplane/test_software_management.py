# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Focused regression suite for o-ran-software-management A/B slots."""
import hashlib
import json
import os
from pathlib import Path
import sys
import tempfile
import threading
import unittest
import zipfile

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(HERE.parent / "file-management-pinned-keys"))

import software_management as swm  # noqa: E402


def wait_event(mgr: swm.SoftwareManager, timeout: float = 5.0):
    events = []
    orig = mgr.notify
    mgr.notify = lambda mod, name, data: events.append((mod, name, data))
    deadline = __import__("time").monotonic() + timeout
    try:
        while not events and __import__("time").monotonic() < deadline:
            mgr.poll()
            __import__("time").sleep(0.02)
    finally:
        mgr.notify = orig
    return events


class SoftwareManagementTests(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.root = Path(self.tmp.name)
        self.release = self.root / "release"
        (self.release / "mplane").mkdir(parents=True)
        (self.release / "oru_sync.py").write_text("# sync\n")
        (self.release / "nr_oru.bit").write_bytes(b"BITSTREAM")
        self.daemon = self.release / "ru_daemon"
        self.daemon.write_bytes(b"ELF")
        self.slots_root = self.root / "slots"

    def tearDown(self):
        self.tmp.cleanup()

    def test_bootstrap_two_valid_ab_slots(self):
        mgr = swm.SoftwareManager(self.slots_root, self.release, self.daemon)
        try:
            doc = mgr.document()["o-ran-swm:software-inventory"]["o-ran-swm:software-slot"]
            self.assertEqual([s["o-ran-swm:name"] for s in doc], ["SLOT0", "SLOT1"])
            s0, s1 = doc
            self.assertTrue(s0["o-ran-swm:active"] and s0["o-ran-swm:running"])
            self.assertEqual(s0["o-ran-swm:status"], "VALID")
            self.assertFalse(s1["o-ran-swm:active"] or s1["o-ran-swm:running"])
            self.assertEqual(s1["o-ran-swm:status"], "VALID")
            self.assertEqual(s1["o-ran-swm:access"], "READ_WRITE")
            self.assertEqual(mgr.running_version(), "25a2a6719a.1")
        finally:
            mgr.close()

    def test_install_valid_package_activate_and_reset_swap(self):
        mgr = swm.SoftwareManager(self.slots_root, self.release, self.daemon)
        try:
            pkg = mgr.downloads / "oru-sw-25a-r2.zip"
            swm.build_software_package(
                pkg,
                build_version="25a2a6719a.2",
                build_id="25a2a6719a-fix2-r2",
                payload_files={"oru-release-meta.json": '{"version": "25a2a6719a.2"}\n'},
            )
            # Refuses install onto active/running SLOT0
            refused = mgr.rpc("/o-ran-software-management:software-install",
                              {"slot-name": "SLOT0", "file-names": ["oru-sw-25a-r2.zip"]},
                              "rpc", None)
            self.assertEqual(refused["status"], "FAILED")

            # Installs cleanly onto standby SLOT1
            reply = mgr.rpc("/o-ran-software-management:software-install",
                            {"slot-name": "SLOT1", "file-names": ["oru-sw-25a-r2.zip"]},
                            "rpc", None)
            self.assertEqual(reply["status"], "STARTED")
            events = wait_event(mgr)
            self.assertEqual(events, [(swm.MODULE, "install-event", {"slot-name": "SLOT1", "status": "COMPLETED"})])

            doc = {s["o-ran-swm:name"]: s for s in mgr.document()["o-ran-swm:software-inventory"]["o-ran-swm:software-slot"]}
            self.assertEqual(doc["SLOT1"]["o-ran-swm:status"], "VALID")
            self.assertFalse(doc["SLOT1"]["o-ran-swm:active"])
            self.assertFalse(doc["SLOT1"]["o-ran-swm:running"])
            self.assertEqual(doc["SLOT1"]["o-ran-swm:build-version"], "25a2a6719a.2")

            # Activate SLOT1 (no reset yet -> SLOT1 active=True running=False, SLOT0 active=False running=True)
            act = mgr.rpc("/o-ran-software-management:software-activate", {"slot-name": "SLOT1"}, "rpc", None)
            self.assertEqual(act["status"], "STARTED")
            events = wait_event(mgr)
            self.assertEqual(events, [(swm.MODULE, "activation-event",
                                       {"slot-name": "SLOT1", "status": "COMPLETED", "return-code": 0})])
            doc = {s["o-ran-swm:name"]: s for s in mgr.document()["o-ran-swm:software-inventory"]["o-ran-swm:software-slot"]}
            self.assertTrue(doc["SLOT1"]["o-ran-swm:active"])
            self.assertFalse(doc["SLOT1"]["o-ran-swm:running"])
            self.assertFalse(doc["SLOT0"]["o-ran-swm:active"])
            self.assertTrue(doc["SLOT0"]["o-ran-swm:running"])

            # Apply reset -> SLOT1 becomes active=True running=True, SLOT0 becomes active=False running=False
            boot = mgr.apply_boot_activation()
            self.assertEqual(boot["running_slot"], "SLOT1")
            self.assertEqual(boot["build_version"], "25a2a6719a.2")
            self.assertFalse(boot["rolled_back"])
            self.assertEqual(mgr.running_version(), "25a2a6719a.2")

            doc = {s["o-ran-swm:name"]: s for s in mgr.document()["o-ran-swm:software-inventory"]["o-ran-swm:software-slot"]}
            self.assertTrue(doc["SLOT1"]["o-ran-swm:active"] and doc["SLOT1"]["o-ran-swm:running"])
            self.assertFalse(doc["SLOT0"]["o-ran-swm:active"] or doc["SLOT0"]["o-ran-swm:running"])
        finally:
            mgr.close()

    def test_corrupt_package_fails_with_integrity_error_and_marks_invalid(self):
        mgr = swm.SoftwareManager(self.slots_root, self.release, self.daemon)
        try:
            bad_pkg = mgr.downloads / "corrupt.zip"
            with zipfile.ZipFile(bad_pkg, "w") as zf:
                zf.writestr("oru-release-meta.json", "tampered")
                zf.writestr("manifest.json", json.dumps({
                    "format": swm.PACKAGE_FORMAT,
                    "product_code": swm.PRODUCT_CODE,
                    "vendor_code": swm.VENDOR_CODE,
                    "build_id": "bad",
                    "build_name": swm.BUILD_NAME,
                    "build_version": "bad.1",
                    "files": [{"name": "oru-release-meta.json", "version": "bad.1", "sha256": "0" * 64}],
                }))
            reply = mgr.rpc("/o-ran-software-management:software-install",
                            {"slot-name": "SLOT1", "file-names": ["corrupt.zip"]}, "rpc", None)
            self.assertEqual(reply["status"], "STARTED")
            events = wait_event(mgr)
            self.assertEqual(len(events), 1)
            self.assertEqual(events[0][1], "install-event")
            self.assertEqual(events[0][2]["status"], "INTEGRITY_ERROR")

            doc = {s["o-ran-swm:name"]: s for s in mgr.document()["o-ran-swm:software-inventory"]["o-ran-swm:software-slot"]}
            self.assertEqual(doc["SLOT1"]["o-ran-swm:status"], "INVALID")
            # Cannot activate INVALID slot
            act = mgr.rpc("/o-ran-software-management:software-activate", {"slot-name": "SLOT1"}, "rpc", None)
            self.assertEqual(act["status"], "FAILED")
        finally:
            mgr.close()

    def test_rollback_when_activated_slot_corrupted_before_reset(self):
        mgr = swm.SoftwareManager(self.slots_root, self.release, self.daemon)
        try:
            act = mgr.rpc("/o-ran-software-management:software-activate", {"slot-name": "SLOT1"}, "rpc", None)
            self.assertEqual(act["status"], "STARTED")
            wait_event(mgr)
            # Corrupt SLOT1 file on disk before reset
            p = Path(mgr.inventory["slots"]["SLOT1"]["files"][0]["local_path"])
            p.write_bytes(b"corrupted-on-disk")
            boot = mgr.apply_boot_activation()
            self.assertTrue(boot["rolled_back"])
            self.assertEqual(boot["running_slot"], "SLOT0")
            self.assertEqual(mgr.inventory["slots"]["SLOT1"]["status"], "INVALID")
        finally:
            mgr.close()

    def test_download_refuses_unpinned_host_with_protocol_error(self):
        mgr = swm.SoftwareManager(self.slots_root, self.release, self.daemon)
        old_env = os.environ.pop("ORU_SFTP_PINNED_KEYS_FILE", None)
        try:
            reply = mgr.rpc("/o-ran-software-management:software-download", {
                "remote-file-path": "sftp://user@127.0.0.1:22223/nonexistent.zip",
                "password": {"password": "secret"},
            }, "rpc", None)
            self.assertEqual(reply["status"], "STARTED")
            events = wait_event(mgr)
            self.assertEqual(events[0][1], "download-event")
            self.assertEqual(events[0][2]["file-name"], "sftp://user@127.0.0.1:22223/nonexistent.zip")
            self.assertEqual(events[0][2]["status"], "PROTOCOL_ERROR")
            self.assertIn("SERVER_KEY_REQUIRED", events[0][2]["error-message"])
        finally:
            if old_env is not None:
                os.environ["ORU_SFTP_PINNED_KEYS_FILE"] = old_env
            mgr.close()

    def test_download_missing_password_emits_authentication_error(self):
        mgr = swm.SoftwareManager(self.slots_root, self.release, self.daemon)
        try:
            reply = mgr.rpc("/o-ran-software-management:software-download", {
                "remote-file-path": "sftp://user@127.0.0.1:22223/test.zip",
            }, "rpc", None)
            self.assertEqual(reply["status"], "STARTED")
            events = wait_event(mgr)
            self.assertEqual(events[0][1], "download-event")
            self.assertEqual(events[0][2]["file-name"], "sftp://user@127.0.0.1:22223/test.zip")
            self.assertEqual(events[0][2]["status"], "AUTHENTICATION_ERROR")
        finally:
            mgr.close()


if __name__ == "__main__":
    suite = unittest.defaultTestLoader.loadTestsFromTestCase(SoftwareManagementTests)
    result = unittest.TextTestRunner(verbosity=2).run(suite)
    receipt = {
        "status": "PASS" if result.wasSuccessful() else "FAIL",
        "tests_run": result.testsRun,
        "failures": len(result.failures),
        "errors": len(result.errors),
    }
    (HERE / "regression.json").write_text(json.dumps(receipt, indent=2) + "\n")
    raise SystemExit(0 if result.wasSuccessful() else 1)
