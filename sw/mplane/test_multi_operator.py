# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Focused unit tests for SHARED-ORU-MULTI-OPERATOR carrier NACM and sro-id isolation."""
import json
from pathlib import Path
import sys
import types
import unittest

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))

# Allow running offline on hosts without python-sysrepo installed.
if "sysrepo" not in sys.modules:
    sys.modules["sysrepo"] = types.SimpleNamespace(
        SysrepoError=type("SysrepoError", (Exception,), {}),
        ChangeCreated=type("ChangeCreated", (), {}),
        ChangeModified=type("ChangeModified", (), {}),
    )

import access_control as ac  # noqa: E402


class MultiOperatorAccessControlTests(unittest.TestCase):
    def test_single_operator_default_excludes_carrier(self):
        self.assertEqual(ac.groups(False), ac.GROUPS)
        self.assertNotIn("carrier", ac.groups(False))
        pol = ac.policy({"o-ran-usermgmt", "o-ran-file-management", "o-ran-uplane-conf"}, False)
        names = [rl["name"] for rl in pol["rule-list"]]
        self.assertNotIn("mp-carrier", names)

    def test_multi_operator_installs_carrier_table_6_5_1_policy(self):
        self.assertIn("carrier", ac.groups(True))
        mods = {
            "o-ran-usermgmt", "o-ran-file-management", "o-ran-uplane-conf",
            "o-ran-operations", "o-ran-supervision", "o-ran-software-management",
        }
        pol = ac.policy(mods, True)
        by_name = {rl["name"]: rl for rl in pol["rule-list"]}
        self.assertIn("mp-carrier", by_name)
        rules = {r["name"]: r for r in by_name["mp-carrier"]["rule"]}

        # 3.1.8.9: file-management must have NO grant for carrier (default deny).
        self.assertNotIn("o-ran-file-management-data", rules)
        self.assertNotIn("o-ran-file-management-rpc", rules)
        self.assertNotIn("o-ran-file-management-notifications", rules)

        # 3.1.8.10: usermgmt must permit ONLY chg-password RPC, never data reads/writes.
        self.assertNotIn("o-ran-usermgmt-data", rules)
        self.assertEqual(rules["o-ran-usermgmt-rpc"]["rpc-name"], "chg-password")
        self.assertEqual(rules["o-ran-usermgmt-rpc"]["access-operations"], "exec")

        # o-ran-uplane-conf is RWX for carrier.
        self.assertEqual(rules["o-ran-uplane-conf-data"]["access-operations"], "read create update delete exec")

        # o-ran-operations is R + NOTIFICATION_ONLY (no reset RPC!).
        self.assertNotIn("o-ran-operations-rpc", rules)
        self.assertEqual(rules["o-ran-operations-data"]["access-operations"], "read")
        self.assertIn("o-ran-operations-emergency-wake-up-complete", rules)
        self.assertIn("o-ran-operations-deep-hibernate-activated", rules)

        # o-ran-software-management is read-only for carrier (no download/install/activate RPC).
        self.assertEqual(rules["o-ran-software-management-data"]["access-operations"], "read")
        self.assertNotIn("o-ran-software-management-rpc", rules)

    def test_carrier_sro_id_ownership_isolation(self):
        plane = {
            "tx-array-carriers": [{"name": "tx-array", "sro-id": "mno-a"}],
            "rx-array-carriers": [{"name": "rx-array", "sro-id": "mno-a"}],
            "low-level-tx-links": [{"name": "tx0-link", "sro-id": "mno-a"}],
        }
        # Matching carrier operator allowed
        self.assertIsNone(ac.check_carrier_sro_ownership("CARRIER1", {"carrier"}, ["mno-a"], plane))
        # Different carrier operator denied
        err = ac.check_carrier_sro_ownership("CARRIER2", {"carrier"}, ["mno-b"], plane)
        self.assertIsNotNone(err)
        self.assertIn("mno-a", err)
        # Carrier with no sro-id denied when resource is owned by mno-a
        err2 = ac.check_carrier_sro_ownership("CARRIER3", {"carrier"}, [], plane)
        self.assertIsNotNone(err2)
        # Unowned resource (no sro-id leaf) allowed for carrier
        unowned = {"tx-array-carriers": [{"name": "tx-array"}]}
        self.assertIsNone(ac.check_carrier_sro_ownership("CARRIER3", {"carrier"}, [], unowned))
        # Host privileged roles (sudo, hybrid-odu, nms, smo) allowed regardless
        for role in ("sudo", "hybrid-odu", "nms", "smo"):
            self.assertIsNone(ac.check_carrier_sro_ownership("HOST1", {role, "carrier"}, [], plane))

    def test_own_password_rule_preserved_for_all_non_admin_groups(self):
        pol = ac.policy({"o-ran-usermgmt"}, True)
        by_name = {rl["name"]: rl for rl in pol["rule-list"]}
        for group in ("nms", "fm-pm", "swm", "carrier"):
            rules = {r["name"]: r for r in by_name["mp-" + group]["rule"]}
            self.assertEqual(rules["o-ran-usermgmt-rpc"]["rpc-name"], "chg-password", group)
            self.assertNotIn("o-ran-usermgmt-data", rules, group)

    def test_poll_retries_disable_default_on_transient_sysrepo_timeout(self):
        accounts = ac.Accounts(None, {"name": "orulab"}, multi_operator=True)
        calls = {"n": 0, "discarded": 0}
        def fake_disable(sess):
            calls["n"] += 1
            if calls["n"] == 1:
                raise KeyError(16)
        accounts.disable_default = fake_disable
        sess = types.SimpleNamespace(discard_changes=lambda: calls.__setitem__("discarded", calls["discarded"] + 1))
        accounts.pending.add(3)
        accounts.closed.add(3)
        accounts.poll(sess)
        self.assertEqual(calls["n"], 1)
        self.assertEqual(calls["discarded"], 1)
        self.assertIn(3, accounts.pending)
        accounts.retry_after = 0.0
        accounts.poll(sess)
        self.assertEqual(calls["n"], 2)
        self.assertNotIn(3, accounts.pending)


if __name__ == "__main__":
    suite = unittest.defaultTestLoader.loadTestsFromTestCase(MultiOperatorAccessControlTests)
    result = unittest.TextTestRunner(verbosity=2).run(suite)
    receipt = {
        "status": "PASS" if result.wasSuccessful() else "FAIL",
        "tests_run": result.testsRun,
        "failures": len(result.failures),
        "errors": len(result.errors),
    }
    (HERE / "regression.json").write_text(json.dumps(receipt, indent=2) + "\n")
    raise SystemExit(0 if result.wasSuccessful() else 1)
