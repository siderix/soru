#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Standalone S-plane checks against pinned linuxptp 3.1.1.

LINUXPTP must name its prebuilt ptp4l/pmc directory. --unit runs the off-board
cases alone; the default also runs the tester/client in unshare -rnm.
"""
import argparse
import copy
import json
from contextlib import ExitStack, contextmanager
import os
from pathlib import Path
import signal
import subprocess
import sys
from tempfile import TemporaryDirectory
import time
from threading import Timer
import unittest
from unittest.mock import MagicMock, patch

from oru_sync import (ACCEPTED_CLOCK_CLASSES, PTP_DOMAIN, PtpMonitor, SyncState, SyncAuthority,
                      ptp4l_config, ptp_latency, ptp_latency_plan)

# Captured from real pmc 3.1.1 in the veth test (class-6 primary time source).
PMC_CAPTURE = """
sending: GET PORT_DATA_SET
sending: GET TIME_STATUS_NP
	020000.fffe.000002-1 seq 0 RESPONSE MANAGEMENT PORT_DATA_SET
		portIdentity            020000.fffe.000002-1
		portState               SLAVE
		logMinDelayReqInterval  -4
		peerMeanPathDelay       0
		logAnnounceInterval     -3
		announceReceiptTimeout  3
		logSyncInterval         -4
		delayMechanism          1
		logMinPdelayReqInterval 0
		versionNumber           2
sending: GET PARENT_DATA_SET
	020000.fffe.000002-0 seq 1 RESPONSE MANAGEMENT TIME_STATUS_NP
		master_offset              455
		ingress_time               1791571173533032520
		cumulativeScaledRateOffset +0.000000000
		scaledLastGmPhaseChange    0
		gmTimeBaseIndicator        0
		lastGmPhaseChange          0x0000'0000000000000000.0000
		gmPresent                  true
		gmIdentity                 020000.fffe.000001
sending: GET TIME_PROPERTIES_DATA_SET
	020000.fffe.000002-0 seq 2 RESPONSE MANAGEMENT PARENT_DATA_SET
		parentPortIdentity                    020000.fffe.000001-1
		parentStats                           0
		observedParentOffsetScaledLogVariance 0xffff
		observedParentClockPhaseChangeRate    0x7fffffff
		grandmasterPriority1                  128
		gm.ClockClass                         6
		gm.ClockAccuracy                      0x21
		gm.OffsetScaledLogVariance            0x4e5d
		grandmasterPriority2                  128
		grandmasterIdentity                   020000.fffe.000001
sending: GET CURRENT_DATA_SET
	020000.fffe.000002-0 seq 3 RESPONSE MANAGEMENT TIME_PROPERTIES_DATA_SET
		currentUtcOffset      0
		leap61                0
		leap59                0
		currentUtcOffsetValid 1
		ptpTimescale          1
		timeTraceable         1
		frequencyTraceable    1
		timeSource            0x20
sending: GET DEFAULT_DATA_SET
	020000.fffe.000002-0 seq 4 RESPONSE MANAGEMENT CURRENT_DATA_SET
		stepsRemoved     1
		offsetFromMaster 455.0
		meanPathDelay    1642.0
	020000.fffe.000002-0 seq 5 RESPONSE MANAGEMENT DEFAULT_DATA_SET
		twoStepFlag             1
		slaveOnly               1
		numberPorts             1
		priority1               128
		clockClass              255
		clockAccuracy           0xfe
		offsetScaledLogVariance 0xffff
		priority2               128
		clockIdentity           020000.fffe.000002
		domainNumber            24

"""


def ptp(locked=True, clock_class=6):
    return ({"lock-state": "LOCKED" if locked else "UNLOCKED"},
            {"gm_clock_class": clock_class, "ptp_timescale": True})


class SyncTest(unittest.TestCase):
    def test_real_pmc_capture_and_source_states(self):
        monitor = PtpMonitor("/linuxptp/pmc", "/run/ru", 24)
        status, numbers = monitor.parse(PMC_CAPTURE)
        self.assertEqual({k: v for k, v in status.items() if k != "sources"},
                         {"lock-state": "LOCKED", "clock-class": 255, "clock-identity": "0x020000fffe000002"})
        self.assertEqual(numbers, {"port_state": "SLAVE", "master_offset_ns": 455.0,
                                   "mean_path_delay_ns": 1642.0, "gm_clock_class": 6, "ptp_timescale": True})
        source = status["sources"][0]
        self.assertEqual(source, {"local-port-number": 0, "state": "PARENT",
                                 "source-clock-identity": "0x020000fffe000001", "source-port-number": 1,
                                 "grandmaster-clock-identity": "0x020000fffe000001",
                                 "priority1": 128, "priority2": 128, "clock-class": 6,
                                 "clock-accuracy": 0x21, "offset-scaled-log-variance": 0x4e5d,
                                 "leap61": False, "leap59": False, "current-utc-offset-valid": True,
                                 "ptp-timescale": True, "time-traceable": True, "frequency-traceable": True,
                                 "current-utc-offset": 0, "time-source": 0x20})
        for output, lock, state in ((PMC_CAPTURE.replace("SLAVE", "UNCALIBRATED"), "UNLOCKED", "OK"),
                                    (PMC_CAPTURE.replace("SLAVE", "LISTENING"), "UNLOCKED", "DISABLED"),
                                    (PMC_CAPTURE.replace("gmPresent                  true", "gmPresent                  false"),
                                     "UNLOCKED", "DISABLED"),
                                    (PMC_CAPTURE.replace("gm.ClockClass                         6",
                                                         "gm.ClockClass                         248"), "LOCKED", "NOK")):
            parsed, _ = monitor.parse(output)
            self.assertEqual((parsed["lock-state"], parsed["sources"][0]["state"]), (lock, state))
        monitor.accepted_clock_classes = (248,)
        self.assertEqual(monitor.parse(PMC_CAPTURE)[0]["sources"][0]["state"], "NOK")
        with self.assertRaises(RuntimeError):
            monitor.parse("sending: GET PORT_DATA_SET\n")

    def test_config_defaults_and_profile_overrides(self):
        def settings(config, timestamping="software", latency=None):
            return dict(line.split(maxsplit=1) for line in
                        ptp4l_config(config, "ru0", timestamping, "/run/ru", latency).splitlines()
                        if not line.startswith("["))
        defaults = settings({})
        self.assertEqual(defaults, {
            "dataset_comparison": "G.8275.x", "G.8275.defaultDS.localPriority": "128",
            "G.8275.portDS.localPriority": "128", "maxStepsRemoved": "255",
            "logAnnounceInterval": "-3", "logSyncInterval": "-4", "logMinDelayReqInterval": "-4",
            "announceReceiptTimeout": "3", "network_transport": "L2", "delay_mechanism": "E2E",
            "slaveOnly": "1", "twoStepFlag": "1", "domainNumber": "24",
            "ptp_dst_mac": "01:1B:19:00:00:00", "delayAsymmetry": "0",
            "time_stamping": "software", "uds_address": "/run/ru",
            "first_step_threshold": "2e-05", "step_threshold": "0.0"})
        changed = settings({"domain-number": 30, "delay-asymmetry": -20,
                            "g-8275-1-config": {"multicast-mac-address": "NONFORWARDABLE"}},
                           "hardware", (120, 140))
        self.assertEqual((changed["domainNumber"], changed["delayAsymmetry"], changed["ptp_dst_mac"]),
                         ("30", "-20", "01:80:C2:00:00:0E"))
        self.assertEqual((changed["ingressLatency"], changed["egressLatency"]), ("120", "140"))
        self.assertEqual(changed["tx_timestamp_timeout"], "100")
        self.assertNotIn("tx_timestamp_timeout", defaults)
        armed = ptp4l_config({}, "ru0", "hardware", "/run/ru", (120, 140), epoch_armed=True)
        self.assertIn("first_step_threshold 0.0\nstep_threshold 0.0", armed)
        for config, mode, latency in (({"ptp-profile": "G_8275_2"}, "software", None),
                                      ({}, "hardware", None), ({}, "hardware", (None, 1)),
                                      ({}, "hardware", (1, None))):
            with self.assertRaises(ValueError):
                settings(config, mode, latency)

    def test_measured_latency_for_the_active_fec_mode(self):
        fact = lambda value: {"value": value, "source": "test measurement", "provisional": False}
        calibration = {"ptp": {"ingress_latency_ns": {"off": fact(2), "rs-fec": fact(None)},
                               "egress_latency_ns": {"off": fact(3), "rs-fec": fact(4)}}}
        self.assertEqual(ptp_latency(calibration, "off"), (2, 3))
        for direction in calibration['ptp'].values():
            for entry in direction.values():entry['basis']='measured'
        self.assertEqual(ptp_latency(calibration, 'off'), (2, 3))
        with self.assertRaises(ValueError):
            ptp_latency(calibration, "rs-fec")
        calibration["ptp"]["ingress_latency_ns"]["rs-fec"] = fact(5)
        self.assertEqual(ptp_latency(calibration, "rs-fec"), (5, 4))
        calibration["ptp"]["egress_latency_ns"]["rs-fec"]["provisional"] = True
        with self.assertRaises(ValueError):
            ptp_latency(calibration, "rs-fec")

    def test_owner_acceptance_is_explicit_recorded_and_not_a_measured_zero(self):
        calibration = json.loads(Path(__file__).parents[1].joinpath('ru/ru_calibration.json').read_text())
        report = ptp_latency_plan(calibration, 'off')
        self.assertEqual(ptp_latency(calibration, 'off'), (0, 0))
        self.assertEqual(report['message'], 'PTP PCS latency (off): owner-accepted, not separately calibrated; correction 0 ns')
        self.assertFalse(report['pcs_separately_calibrated']);self.assertFalse(report['commissioned'])
        for fact in report['directions'].values():
            self.assertEqual(fact['basis'], 'owner_accepted')
            self.assertEqual(fact['acceptance']['date'], '2026-11-12')
            self.assertEqual(fact['acceptance']['timezone'], 'America/Los_Angeles')
        rendered = ptp4l_config({}, 'ru0', 'hardware', '/run/ru', tuple(report['correction_ns']))
        self.assertIn('ingressLatency 0\n', rendered);self.assertIn('egressLatency 0\n', rendered)
        for direction in ('ingress_latency_ns', 'egress_latency_ns'):
            for key in ('statement', 'date', 'evidence_reference', 'timezone'):
                bad=copy.deepcopy(calibration);del bad['ptp'][direction]['off']['acceptance'][key]
                with self.subTest(direction=direction,missing=key), self.assertRaises(ValueError):ptp_latency(bad,'off')
                for value in (None, '', '   '):
                    bad=copy.deepcopy(calibration);bad['ptp'][direction]['off']['acceptance'][key]=value
                    with self.subTest(direction=direction,key=key,value=value), self.assertRaises(ValueError):ptp_latency(bad,'off')
            for key,value in [('value',None),('value',1),('value',False),('basis','guessed'),('acceptance',{})]:
                bad=copy.deepcopy(calibration);bad['ptp'][direction]['off'][key]=value
                with self.subTest(direction=direction,key=key,value=value), self.assertRaises(ValueError):ptp_latency(bad,'off')
            bad=copy.deepcopy(calibration);bad['ptp'][direction]['off']['acceptance']['date']='yesterday'
            with self.assertRaisesRegex(ValueError,'calendar date'):ptp_latency(bad,'off')
            bad=copy.deepcopy(calibration);bad['ptp'][direction]['off']['basis']='measured'
            with self.assertRaisesRegex(ValueError,'unmeasured'):ptp_latency(bad,'off')
            bad=copy.deepcopy(calibration);del bad['ptp'][direction]['off']['basis']
            with self.assertRaisesRegex(ValueError,'unmeasured'):ptp_latency(bad,'off')
        for direction in ('ingress_latency_ns','egress_latency_ns'):
            calibration['ptp'][direction]['rs-fec']=copy.deepcopy(calibration['ptp'][direction]['off'])
        with self.assertRaisesRegex(ValueError,'off mode'):ptp_latency(calibration,'rs-fec')

    def test_holdover_loss_recovery_expiry_and_listeners(self):
        sync = SyncState(ACCEPTED_CLOCK_CLASSES, 3)
        changes = []
        sync.listeners.append(changes.append)
        script = [(0, ptp(False), True, "FREERUN"), (1, ptp(), True, "LOCKED"),
                  (2, ptp(), True, "LOCKED"), (3, ptp(False), True, "HOLDOVER"),
                  (4, ptp(), True, "LOCKED"), (5, ptp(clock_class=248), True, "HOLDOVER"),
                  (7.99, ptp(False), True, "HOLDOVER"), (8, ptp(False), True, "FREERUN"),
                  (9, ptp(), True, "LOCKED"), (10, ptp(False), True, "HOLDOVER"),
                  (11, ptp(False), False, "FREERUN"), (12, ptp(), True, "LOCKED"),
                  (13, ptp(), False, "FREERUN")]
        for now, timing, radio, expected in script:
            self.assertEqual(sync.update(now, timing, radio), expected)
        self.assertEqual(changes, ["LOCKED", "HOLDOVER", "LOCKED", "HOLDOVER", "FREERUN",
                                   "LOCKED", "HOLDOVER", "FREERUN", "LOCKED", "FREERUN"])

    def test_without_holdover_ptp_loss_is_freerun(self):
        sync = SyncState(ACCEPTED_CLOCK_CLASSES, 0)
        self.assertEqual(sync.update(0, ptp(clock_class=248), True), "FREERUN")
        self.assertEqual(sync.update(1, ptp(), True), "LOCKED")
        self.assertEqual(sync.update(2, ptp(False), True), "FREERUN")
        self.assertEqual(sync.update(3, ptp(), True), "LOCKED")
        self.assertEqual(sync.update(4, ptp(clock_class=248), True), "FREERUN")

    def test_authority_arms_only_after_lock_and_never_steps_on_restart(self):
        with TemporaryDirectory() as directory, patch("oru_sync.subprocess.Popen") as spawn, \
                patch("oru_sync.PtpMonitor.status") as reading, patch("oru_sync.HostClockFollower", autospec=True), \
                patch("oru_sync.time.monotonic", return_value=0) as now, \
                patch("oru_sync.shutil.which", return_value="/bin/true"), \
                patch("oru_sync.subprocess.check_output", return_value="3.1.1\n"), \
                patch.object(SyncAuthority, "schedule", return_value=dict(policy="mocked", priority=50)):
            platform = MagicMock()
            platform.hardware = {"clock_hz": 245760000, "timebase": {"tolerance_cycles": 2}}
            platform.latency, platform.epoch_armed = (10, 20), False
            platform.ptp_pcs_latency = dict(message='PTP PCS latency (off): measured corrections [10, 20] ns')
            platform.locked.return_value = False
            def arm():
                platform.epoch_armed = True
                platform.locked.return_value = True
            platform.arm_epoch.side_effect = arm
            child = MagicMock()
            child.poll.return_value = None
            def start(*args, **kwargs):
                authority.uds.touch()
                return child
            spawn.side_effect = start
            notify, condition = MagicMock(), MagicMock()
            authority = SyncAuthority("ru0", directory, platform, 2, notify, condition, 37)
            reading.return_value = ptp(False)
            authority.poll({})
            platform.arm_epoch.assert_not_called()
            condition.assert_called_with("sync lost", "DEPENDENCY")
            self.assertIn("first_step_threshold 2e-05", (Path(directory) / "ptp4l.cfg").read_text())
            locked = (ptp()[0], {**ptp()[1], "master_offset_ns": 0})
            reading.return_value, now.return_value = locked, 1
            authority.poll({})
            platform.arm_epoch.assert_called_once()
            self.assertEqual(authority.sync.state, "LOCKED")
            platform.write_receipt.assert_called_with('sync-status.json', dict(sync_state='LOCKED', ptp_launch=authority.launch))
            self.assertIn(platform.ptp_pcs_latency['message'], (Path(directory)/'ptp4l.cfg').read_text())
            self.assertIn(platform.ptp_pcs_latency['message'], (Path(directory)/'ptp4l.log').read_text())
            condition.assert_called_with("sync lost", None)
            now.return_value = 2
            changed = {"ptp-config": {"domain-number": 25}}
            authority.poll(changed)
            self.assertEqual(spawn.call_count, 4)
            platform.arm_epoch.assert_called_once()
            self.assertIn("first_step_threshold 0.0\nstep_threshold 0.0", (Path(directory) / "ptp4l.cfg").read_text())
            # A still-locked client servo whose offset is beyond radio tolerance loses
            # sync through HOLDOVER; no phase adjustment/rearm is attempted.
            reading.return_value, now.return_value = (locked[0], {**locked[1], "master_offset_ns": 1000}), 3
            authority.poll(changed)
            self.assertEqual(authority.sync.state, "HOLDOVER")
            now.return_value = 5
            authority.poll(changed)
            self.assertEqual(authority.sync.state, "FREERUN")
            condition.assert_called_with("sync lost", "DEPENDENCY")
            reading.return_value, now.return_value = locked, 6
            authority.poll(changed)
            condition.assert_called_with("sync lost", None)
            platform.locked.return_value, now.return_value = False, 7
            authority.poll(changed)
            self.assertEqual(authority.sync.state, "FREERUN")
            platform.arm_epoch.assert_called_once()
            authority.stop()


def stop(child):
    if child.poll() is None:
        child.terminate()
        try:
            child.wait(timeout=3)
        except subprocess.TimeoutExpired:
            child.kill()
            child.wait(timeout=3)


def wait_socket(child, path):
    deadline = time.monotonic() + 5
    while not path.exists():
        assert child.poll() is None, "ptp4l exited before creating its UDS"
        assert time.monotonic() < deadline, "ptp4l did not create its UDS"
        time.sleep(0.05)


@contextmanager
def grandmaster(directory, interface="ofh-du", clock_class=6):
    """Shared real G.8275.1 tester for standalone and NETCONF conformance."""
    linuxptp, root = Path(os.environ["LINUXPTP"]), Path(directory)
    uds, config = root / "gm.sock", root / "gm.cfg"
    uds.unlink(missing_ok=True)
    config.write_text(ptp4l_config({}, interface, "software", uds)
        .replace("slaveOnly 1", "slaveOnly 0")
        .replace(f"[{interface}]", f"masterOnly 1\nclockClass {clock_class}\n[{interface}]"))
    with (root / f"gm-{clock_class}.log").open("w") as log:
        child = subprocess.Popen([str(linuxptp / "ptp4l"), "-f", str(config), "-m", "-q"],
                                 stdout=log, stderr=subprocess.STDOUT)
        try:
            wait_socket(child, uds)
            settings = (f"SET GRANDMASTER_SETTINGS_NP clockClass {clock_class} clockAccuracy 0x21 "
                        "offsetScaledLogVariance 0x4e5d currentUtcOffset 0 leap61 0 leap59 0 "
                        "currentUtcOffsetValid 1 ptpTimescale 1 timeTraceable 1 frequencyTraceable 1 timeSource 0x20")
            result = subprocess.run([str(linuxptp / "pmc"), "-u", "-b", "0", "-d", str(PTP_DOMAIN),
                                     "-s", str(uds), settings], check=True, capture_output=True, text=True, timeout=3)
            assert "RESPONSE MANAGEMENT GRANDMASTER_SETTINGS_NP" in result.stdout, result.stdout
            yield child
        finally:
            if child.poll() is None:
                child.send_signal(signal.SIGCONT)
            stop(child)


def network_test(linuxptp):
    # pmc 3.1.1 binds /var/run/pmc.PID; never touch the host's /var/run.
    subprocess.run(["mount", "-t", "tmpfs", "tmpfs", "/var/run"], check=True, timeout=5)
    subprocess.run(["ip", "link", "add", "gm0", "type", "veth", "peer", "name", "ru0"],
                   check=True, timeout=5)
    for interface, mac in (("gm0", "02:00:00:00:00:01"), ("ru0", "02:00:00:00:00:02")):
        subprocess.run(["ip", "link", "set", interface, "address", mac, "up"], check=True, timeout=5)
    subprocess.run(["ip", "link", "set", "lo", "up"], check=True, timeout=5)
    with TemporaryDirectory() as directory, ExitStack() as cleanup:
        root = Path(directory)
        ru_uds = Path("/var/run/ptp4l-ru")
        ru_file = root / "ru.cfg"
        # veth has no PHC. Only timestamping differs from the board's client
        # profile; the radio reference is a scripted input here.
        ru_file.write_text(ptp4l_config({}, "ru0", "software", ru_uds))
        monitor = PtpMonitor(linuxptp / "pmc", ru_uds, PTP_DOMAIN)
        def start(file, name):
            log = cleanup.enter_context((root / f"{name}.log").open("w"))
            child = subprocess.Popen([str(linuxptp / "ptp4l"), "-f", str(file), "-m", "-q"],
                                     stdout=log, stderr=subprocess.STDOUT)
            cleanup.callback(stop, child)
            return child
        def until(predicate, seconds):
            deadline = time.monotonic() + seconds
            while True:
                assert ru.poll() is None, "client ptp4l exited"
                reading = monitor.status()
                if predicate(*reading):
                    return reading
                assert time.monotonic() < deadline, reading
                time.sleep(0.05)
        try:
            gm = cleanup.enter_context(grandmaster(root, "gm0", 6))
            ru = start(ru_file, "ru")
            wait_socket(ru, ru_uds)
            reading = until(lambda status, numbers: status["lock-state"] == "LOCKED", 120)
            assert reading[0]["sources"][0]["state"] == "PARENT", reading
            assert reading[1]["gm_clock_class"] == 6, reading
            sync = SyncState(ACCEPTED_CLOCK_CLASSES, 0)
            assert sync.update(time.monotonic(), reading, True) == "LOCKED"
            print("ok real G.8275.1 class-6 lock", flush=True)
            # Capture unmodified real pmc output for the parser's offline fixture.
            capture = monitor.query()
            if os.environ.get("SYNC_TEST_CAPTURE"):
                Path(os.environ["SYNC_TEST_CAPTURE"]).write_text(capture)
            assert monitor.parse(capture)[0]["lock-state"] == "LOCKED"
            lost_at = time.monotonic()
            stop(gm)
            reading = until(lambda status, numbers: status["lock-state"] == "UNLOCKED", 2)
            assert time.monotonic() - lost_at <= 2, "primary time source loss took more than 2 seconds"
            assert sync.update(time.monotonic(), reading, True) == "FREERUN"
            print("ok real primary time source loss -> UNLOCKED/FREERUN within 2 s", flush=True)
            gm = cleanup.enter_context(grandmaster(root, "gm0", 248))
            reading = until(lambda status, numbers: numbers["gm_clock_class"] == 248 and
                            status["sources"][0]["state"] == "NOK", 10)
            assert sync.update(time.monotonic(), reading, True) != "LOCKED"
            print("ok real class-248 restart -> NOK, never LOCKED", flush=True)
            # Reproduce pmc 3.1.1's 100 ms batch-drain hazard: temporarily
            # pause the owned server, then require all responses in one call.
            # Pausing also affects the servo, so do this after the lock/loss
            # scenarios and require complete status without assuming lock.
            ru.send_signal(signal.SIGSTOP)
            resume = Timer(0.2, ru.send_signal, args=(signal.SIGCONT,))
            resume.start()
            try:
                monitor.status()  # Raises unless all six datasets arrive.
            finally:
                resume.join()
            print("ok pmc waits beyond the 100 ms batch drain for complete status", flush=True)
            # EPERM on client clock adjustment is expected in this user namespace;
            # it cannot steer the shared host CLOCK_REALTIME.
        except BaseException:
            for log in root.glob("*.log"):
                print(f"{log.name}:\n{log.read_text()}", file=sys.stderr)
            raise


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--unit", action="store_true")
    parser.add_argument("--network", action="store_true")
    args = parser.parse_args()
    linuxptp = Path(os.environ["LINUXPTP"]).resolve()  # Required; missing is a failure.
    for binary in ("ptp4l", "pmc"):
        version = subprocess.run([str(linuxptp / binary), "-v"], check=True,
                                 capture_output=True, text=True, timeout=3)
        assert version.stdout.strip() == "3.1.1", version.stdout
    if args.network:
        network_test(linuxptp)
        return
    result = unittest.TextTestRunner(verbosity=2).run(unittest.defaultTestLoader.loadTestsFromTestCase(SyncTest))
    assert result.wasSuccessful(), "S-plane unit checks failed"
    if not args.unit:
        subprocess.run(["unshare", "-rnm", sys.executable, str(Path(__file__).resolve()), "--network"],
                       check=True, timeout=160)


if __name__ == "__main__":
    main()
