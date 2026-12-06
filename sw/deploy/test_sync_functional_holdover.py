# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Comprehensive unit and fault-injection tests for S-plane sync & guarded holdover."""
import importlib.util
import json
import os
from pathlib import Path
from types import SimpleNamespace
import unittest

HERE = Path(__file__).resolve().parent
spec = importlib.util.spec_from_file_location('candidate_oru_sync', HERE / 'oru_sync.py')
oru_sync = importlib.util.module_from_spec(spec)
spec.loader.exec_module(oru_sync)


def make_pmc_output(*, port_state='SLAVE', gm_present='true', gm_class=6, ptp_timescale='1',
                    offset_ns=0.0, local_class=255, gm_id='10e8a7.fffe.ef936c'):
    return f"""sending: GET PORT_DATA_SET
\t020000.fffe.000001-1 seq 0 RESPONSE MANAGEMENT PORT_DATA_SET
\t\tportIdentity            020000.fffe.000001-1
\t\tportState               {port_state}
sending: GET TIME_STATUS_NP
\t020000.fffe.000001-0 seq 0 RESPONSE MANAGEMENT TIME_STATUS_NP
\t\tgmPresent               {gm_present}
sending: GET PARENT_DATA_SET
\t020000.fffe.000001-0 seq 0 RESPONSE MANAGEMENT PARENT_DATA_SET
\t\tparentPortIdentity                    {gm_id}-1
\t\tgrandmasterIdentity                   {gm_id}
\t\tgrandmasterPriority1                  128
\t\tgm.ClockClass                         {gm_class}
\t\tgm.ClockAccuracy                      0x21
\t\tgm.OffsetScaledLogVariance            0x4e5d
\t\tgrandmasterPriority2                  128
sending: GET TIME_PROPERTIES_DATA_SET
\t020000.fffe.000001-0 seq 0 RESPONSE MANAGEMENT TIME_PROPERTIES_DATA_SET
\t\tcurrentUtcOffset        37
\t\tleap61                  0
\t\tleap59                  0
\t\tcurrentUtcOffsetValid   1
\t\tptpTimescale            {ptp_timescale}
\t\ttimeTraceable           1
\t\tfrequencyTraceable      1
\t\ttimeSource              0xa0
sending: GET CURRENT_DATA_SET
\t020000.fffe.000001-0 seq 0 RESPONSE MANAGEMENT CURRENT_DATA_SET
\t\toffsetFromMaster        {offset_ns}
\t\tmeanPathDelay           110.0
sending: GET DEFAULT_DATA_SET
\t020000.fffe.000001-0 seq 0 RESPONSE MANAGEMENT DEFAULT_DATA_SET
\t\tclockIdentity           020000.fffe.000001
\t\tclockClass              {local_class}
"""


class SyncFunctionalHoldoverTests(unittest.TestCase):
    def test_disabled_source_clears_stale_parent_and_reports_local_fallback_255(self):
        mon = oru_sync.PtpMonitor('/bin/pmc', '/tmp/s', 24, (7, 6))
        status, numbers = mon.parse(make_pmc_output(port_state='LISTENING', gm_present='false', gm_class=6))
        self.assertEqual(status['lock-state'], 'UNLOCKED')
        self.assertEqual(status['sources'], [{'local-port-number': 0, 'state': 'DISABLED', 'clock-class': 255}])
        # selected_parent must handle DISABLED sources without KeyError
        parent = oru_sync.SyncAuthority.selected_parent(status)
        self.assertEqual(parent, ((None, None, None),))

    def test_degraded_class_140_reports_nok_and_received_class_140(self):
        mon = oru_sync.PtpMonitor('/bin/pmc', '/tmp/s', 24, (7, 6))
        status, numbers = mon.parse(make_pmc_output(port_state='UNCALIBRATED', gm_present='true', gm_class=140))
        self.assertEqual(status['lock-state'], 'UNLOCKED')
        self.assertEqual(status['sources'][0]['state'], 'NOK')
        self.assertEqual(status['sources'][0]['clock-class'], 140)
        self.assertEqual(numbers['gm_clock_class'], 140)

    def test_full_332_sequence_with_guarded_holdover(self):
        mon = oru_sync.PtpMonitor('/bin/pmc', '/tmp/s', 24, (7, 6))
        sync = oru_sync.SyncState((7, 6), holdover_s=30, max_offset_ns=8.138, min_lock_s=20, source_guarded=True)
        # 1. Startup: PTP disabled -> FREERUN, source clock-class 255
        ptp_off = mon.parse(make_pmc_output(port_state='LISTENING', gm_present='false', gm_class=6))
        self.assertEqual(sync.update(0.0, ptp_off, radio_locked=True, same_reference=False), 'FREERUN')
        self.assertEqual(ptp_off[0]['sources'][0]['clock-class'], 255)
        # 2. Nominal: class 6, unconverged offset -> stays FREERUN until within epoch tolerance
        ptp_c6_wide = mon.parse(make_pmc_output(port_state='SLAVE', gm_present='true', gm_class=6, offset_ns=50.0))
        self.assertEqual(sync.update(5.0, ptp_c6_wide, radio_locked=True, same_reference=False), 'FREERUN')
        # Converged -> LOCKED
        ptp_c6 = mon.parse(make_pmc_output(port_state='SLAVE', gm_present='true', gm_class=6, offset_ns=2.0))
        self.assertEqual(sync.update(10.0, ptp_c6, radio_locked=True, same_reference=False), 'LOCKED')
        # 3. Degrade within range: class 7 -> stays LOCKED, source clock-class 7
        ptp_c7 = mon.parse(make_pmc_output(port_state='SLAVE', gm_present='true', gm_class=7, offset_ns=3.0))
        self.assertEqual(sync.update(25.0, ptp_c7, radio_locked=True, same_reference=True), 'LOCKED')
        self.assertEqual(ptp_c7[0]['sources'][0]['clock-class'], 7)
        # 4. Degrade outside range: class 140 after >=20s locked -> HOLDOVER (guarded UNCALIBRATED)
        ptp_c140 = mon.parse(make_pmc_output(port_state='UNCALIBRATED', gm_present='true', gm_class=140, offset_ns=15.0))
        self.assertEqual(sync.update(35.0, ptp_c140, radio_locked=True, same_reference=True), 'HOLDOVER')
        self.assertEqual(ptp_c140[0]['sources'][0]['clock-class'], 140)
        # Still in HOLDOVER at +20s
        self.assertEqual(sync.update(55.0, ptp_c140, radio_locked=True, same_reference=True), 'HOLDOVER')
        # Return to Nominal class 6 -> must pass strict epoch convergence to re-enter LOCKED
        self.assertEqual(sync.update(56.0, ptp_c6_wide, radio_locked=True, same_reference=True), 'HOLDOVER')
        self.assertEqual(sync.update(57.0, ptp_c6, radio_locked=True, same_reference=True), 'LOCKED')
        # Holdover expiry after 30s -> FREERUN
        self.assertEqual(sync.update(80.0, ptp_c140, radio_locked=True, same_reference=True), 'HOLDOVER')
        self.assertEqual(sync.update(110.0, ptp_c140, radio_locked=True, same_reference=True), 'FREERUN')

    def test_333_tracking_wander_preserves_locked_and_parent_change_enforces_epoch_gate(self):
        mon = oru_sync.PtpMonitor('/bin/pmc', '/tmp/s', 24, (7, 6))
        sync = oru_sync.SyncState((7, 6), holdover_s=30, max_offset_ns=8.138, min_lock_s=20, source_guarded=True)
        ptp_ok = mon.parse(make_pmc_output(port_state='SLAVE', gm_present='true', gm_class=6, offset_ns=2.0))
        self.assertEqual(sync.update(0.0, ptp_ok, radio_locked=True, same_reference=False), 'LOCKED')
        # 3.3.3 wander: offset 100 ns on SAME reference stays LOCKED (no false FREERUN)
        ptp_wander = mon.parse(make_pmc_output(port_state='SLAVE', gm_present='true', gm_class=6, offset_ns=100.0))
        self.assertEqual(sync.update(30.0, ptp_wander, radio_locked=True, same_reference=True), 'LOCKED')
        # Changed parent with 100 ns offset fails epoch admission -> leaves LOCKED
        self.assertEqual(sync.update(35.0, ptp_wander, radio_locked=True, same_reference=False), 'FREERUN')

    def test_unguarded_holdover_refused_on_hardware_and_slave_rejected_class_denied_without_guard(self):
        old_env = os.environ.pop('ORU_PTP_SOURCE_GUARD', None)
        try:
            platform = SimpleNamespace(hardware={'timebase': {'tolerance_cycles': 2}, 'clock_hz': 245760000})
            with self.assertRaisesRegex(RuntimeError, 'HOLDOVER_REQUIRES_SOURCE_QUALITY_ACTUATOR_GUARD'):
                oru_sync.SyncAuthority('ofh-ru', '/tmp', platform, 30, lambda *_: None, lambda *_: None, 37)
            cfg_plain = oru_sync.ptp4l_config({}, 'ofh-ru', 'software', '/tmp/s')
            self.assertNotIn('oru_accepted_clock_classes', cfg_plain)
            os.environ['ORU_PTP_SOURCE_GUARD'] = '1'
            cfg_guard = oru_sync.ptp4l_config({}, 'ofh-ru', 'software', '/tmp/s')
            self.assertIn('oru_accepted_clock_classes 7,6', cfg_guard)
        finally:
            if old_env is not None:
                os.environ['ORU_PTP_SOURCE_GUARD'] = old_env
            else:
                os.environ.pop('ORU_PTP_SOURCE_GUARD', None)

        # Without source_guarded, a locked client port with rejected class must NOT enter HOLDOVER
        mon = oru_sync.PtpMonitor('/bin/pmc', '/tmp/s', 24, (7, 6))
        sync = oru_sync.SyncState((7, 6), holdover_s=30, max_offset_ns=8.138, min_lock_s=20, source_guarded=False)
        ptp_ok = mon.parse(make_pmc_output(port_state='SLAVE', gm_present='true', gm_class=6, offset_ns=1.0))
        self.assertEqual(sync.update(0.0, ptp_ok, radio_locked=True, same_reference=False), 'LOCKED')
        ptp_slave_140 = mon.parse(make_pmc_output(port_state='SLAVE', gm_present='true', gm_class=140, offset_ns=1.0))
        self.assertEqual(sync.update(30.0, ptp_slave_140, radio_locked=True, same_reference=True), 'FREERUN')

    def test_untrained_lock_cannot_enter_holdover(self):
        mon = oru_sync.PtpMonitor('/bin/pmc', '/tmp/s', 24, (7, 6))
        sync = oru_sync.SyncState((7, 6), holdover_s=30, max_offset_ns=8.138, min_lock_s=20, source_guarded=True)
        ptp_ok = mon.parse(make_pmc_output(port_state='SLAVE', gm_present='true', gm_class=6, offset_ns=1.0))
        self.assertEqual(sync.update(0.0, ptp_ok, radio_locked=True, same_reference=False), 'LOCKED')
        ptp_c140 = mon.parse(make_pmc_output(port_state='UNCALIBRATED', gm_present='true', gm_class=140, offset_ns=5.0))
        # Only 10s locked (< 20s min_lock_s) -> FREERUN, not HOLDOVER
        self.assertEqual(sync.update(10.0, ptp_c140, radio_locked=True, same_reference=True), 'FREERUN')


if __name__ == '__main__':
    result = unittest.TextTestRunner(verbosity=2).run(
        unittest.defaultTestLoader.loadTestsFromTestCase(SyncFunctionalHoldoverTests))
    (HERE / 'regression.json').write_text(json.dumps({
        'status': 'PASS' if result.wasSuccessful() else 'FAIL',
        'tests_run': result.testsRun,
        'failures': len(result.failures),
        'errors': len(result.errors),
    }, indent=2))
    raise SystemExit(not result.wasSuccessful())
