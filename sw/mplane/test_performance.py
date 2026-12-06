# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Interval, activation, wrap and missing-source behavior without NETCONF mocks."""
import json
import unittest
from unittest.mock import patch
from performance import ReceiveWindows, MASK


def config(names=('RX_EARLY',), interval=1, notify=1, unit='RU', active=True):
    return {'rx-window-measurement-interval':interval, 'notification-interval':notify,
            'rx-window-measurement-objects':[{'measurement-object':n,'active':active,
                'object-unit':unit,'report-info':'COUNT'} for n in names]}


def sample(second, value, hardware=False):
    plane = dict(on_time=value, early=value, late=value, sequence_errors=value)
    return '{"type":"pm_rx_windows",'+json.dumps({'gps_ns':int((second-315964782)*1e9),
        'hardware':hardware,'eaxc':{'0':{'data':plane,'control':plane,'corrupt':value},
                                  '1':{'data':plane,'control':plane,'corrupt':value}},
        'unattributed_corrupt':0})[1:]


class PerformanceTest(unittest.TestCase):
    def owner(self, cfg=None, hardware=False):
        self.sent=[]
        owner=ReceiveWindows(hardware,37,self.sent.append)
        with patch('performance.time.time',return_value=86399):
            owner.configure(cfg or config(), owner=1)
        return owner

    def test_capabilities_and_refusal_never_substitute_rx_total(self):
        for hardware in (False,True):
            owner=self.owner(hardware=hardware)
            self.assertEqual(len(owner.objects),7 if hardware else 8)
            for name in ('RX_TOTAL','RX_DUPL','RX_CORRUPT','RX_ERR_DROP'):
                with self.assertRaisesRegex(ValueError,'unsupported receive-window'):
                    owner.validate(config((name,)),owner=1)
            if hardware:
                with self.assertRaises(ValueError):owner.validate(config(('RX_SEQID_ERR',)),owner=1)

    def test_interval_delta_and_aligned_reporting(self):
        owner=self.owner()
        owner.ingest(sample(86400,10));owner.ingest(sample(86401,14))
        owner.poll(86401)
        row=self.sent[0]['rx-window-stats'][0]
        self.assertEqual(row['count'],8)  # Two existing eAxC counters, four each.
        self.assertEqual(row['start-time'],'1970-01-02T00:00:00+00:00')
        self.assertEqual(row['end-time'],'1970-01-02T00:00:01+00:00')
        self.assertEqual(owner.results['RX_EARLY']['count'],8)

    def test_eaxc_and_multiple_measurements_per_notification(self):
        owner=self.owner(config(interval=1,notify=3,unit='EAXC_ID'))
        for n in range(4):owner.ingest(sample(86400+n,10+n))
        owner.poll(86403)
        row=self.sent[0]['rx-window-stats'][0]
        self.assertEqual(row['eaxc-measured-result'],[{'eaxc-id':0,'count':1},{'eaxc-id':1,'count':1}])
        self.assertEqual(len(row['multiple-rx-window-measurement-result']),3)
        owner.poll(86404);self.assertEqual(len(self.sent),1)

    def test_short_notification_does_not_repeat_or_invent_a_measurement(self):
        owner=self.owner(config(interval=3,notify=1))
        owner.ingest(sample(86400,0));owner.poll(86401)
        self.assertEqual(self.sent,[])
        owner.ingest(sample(86403,5));owner.poll(86403);owner.poll(86404)
        self.assertEqual(len(self.sent),1)

    def test_wrap_and_restart_are_distinct(self):
        owner=self.owner()
        owner.ingest(sample(86400,MASK));owner.ingest(sample(86401,0))
        owner.poll(86401);self.assertEqual(self.sent[0]['rx-window-stats'][0]['count'],2)
        owner.reset(now=86401.25);self.assertEqual(owner.results,{})
        owner.ingest(sample(86402,0));owner.poll(86402)
        self.assertEqual(len(self.sent),1)

    def test_missing_and_invalid_samples_are_counted_not_zero_reports(self):
        owner=self.owner()
        owner.ingest(sample(86400,1));owner.ingest(sample(86404,10));owner.poll(86404)
        self.assertEqual(self.sent,[]);self.assertEqual(owner.source_errors,1)
        owner.ingest('{"type":"pm_rx_windows","hardware":true}')
        self.assertEqual(owner.source_errors,2)
        owner.ingest(sample(86405,12));owner.poll(86405)
        self.assertEqual(self.sent[0]['rx-window-stats'][0]['count'],4)

    def test_observer_restart_and_loss_skip_partial_intervals(self):
        owner=self.owner(config(interval=4),hardware=True)
        owner.ingest(sample(86400,40,hardware=True))
        owner.reset(now=86401.25)
        owner.ingest(sample(86402,0,hardware=True))
        owner.ingest(sample(86404,0,hardware=True))
        owner.poll(86404);self.assertEqual(self.sent,[])
        owner.ingest(sample(86408,0,hardware=True))
        owner.poll(86408)
        self.assertEqual(self.sent[-1]['rx-window-stats'][0]['count'],0)
        lost=json.loads(sample(86409,0,hardware=True));lost['complete']=False
        owner.ingest(json.dumps(lost,separators=(',',':')))
        self.assertEqual(owner.results,{})
        self.assertEqual(owner.source_errors,1)
        owner.ingest(sample(86411,9,hardware=True))
        owner.ingest(sample(86412,9,hardware=True))
        owner.poll(86412);self.assertEqual(len(self.sent),1)
        owner.ingest(sample(86416,12,hardware=True))
        owner.poll(86416)
        row=self.sent[-1]['rx-window-stats'][0]
        self.assertEqual(row['count'],6)
        self.assertEqual(row['start-time'],'1970-01-02T00:00:12+00:00')

    def test_active_edits_owner_and_deactivation(self):
        owner=self.owner()
        with self.assertRaisesRegex(ValueError,'another NETCONF'):
            owner.validate(config(),owner=2)
        with self.assertRaisesRegex(ValueError,'another NETCONF'):
            owner.validate(config(active=False),owner=2)
        with self.assertRaisesRegex(ValueError,'deactivate'):
            owner.validate(config(unit='EAXC_ID',active=False),owner=1)
        with self.assertRaisesRegex(ValueError,'deactivate'):
            owner.validate(config(interval=2),owner=1)
        owner.validate(config(active=False),owner=1);owner.configure(config(active=False),owner=1)
        owner.validate(config(unit='EAXC_ID'),owner=2)
        owner.configure(config(unit='EAXC_ID'),owner=2)
        self.assertEqual(owner.owner,2)
        with self.assertRaisesRegex(ValueError,'must be configured'):
            owner.validate(config(interval=0),owner=2)

    def test_activation_skips_first_partial_interval(self):
        owner=self.owner()
        owner.configure(config(active=False),owner=1)
        with patch('performance.time.time',return_value=86400.5):
            owner.configure(config(),owner=1)
        owner.ingest(sample(86400.75,10));owner.ingest(sample(86401,12))
        owner.poll(86401);self.assertEqual(self.sent,[])
        owner.ingest(sample(86402,14));owner.poll(86402)
        row=self.sent[0]['rx-window-stats'][0]
        self.assertEqual(row['count'],4)
        self.assertEqual(row['start-time'],'1970-01-02T00:00:01+00:00')

    def test_session_close_releases_control_without_resetting_measurement(self):
        owner=self.owner()
        owner.ingest(sample(86400,10))
        owner.release_owner(2);self.assertEqual(owner.owner,1)
        owner.release_owner(1);self.assertIsNone(owner.owner)
        owner.validate(config(),owner=2);owner.configure(config(),owner=2)
        owner.ingest(sample(86401,12));owner.poll(86401)
        self.assertEqual(self.sent[0]['rx-window-stats'][0]['count'],4)
        owner.validate({'rx-window-measurement-objects':[{'measurement-object':'RX_LATE'}]},running=False)

    def test_unchanged_config_keeps_current_measurement(self):
        owner=self.owner()
        owner.ingest(sample(86400,10));owner.configure(config(),owner=1)
        owner.ingest(sample(86401,11));owner.poll(86401)
        self.assertEqual(self.sent[0]['rx-window-stats'][0]['count'],2)


if __name__=='__main__':unittest.main()
