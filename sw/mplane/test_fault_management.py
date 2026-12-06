#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
import unittest
from fault_management import AlarmList, ROOT


class FaultManagementTest(unittest.TestCase):
    def test_projection_holdover_freerun_datapath_and_clear(self):
        events=[]
        alarms=AlarmList(events.append,'oru')
        key=('rx','carrier')
        objects={key:'/o-ran-uplane-conf:rx-array-carriers[name="carrier"]'}
        sync={'ptp-status':{'lock-state':'LOCKED'},'sync-status':{'sync-state':'LOCKED'}}
        alarms.observe(sync,{},objects)
        self.assertEqual(events,[])
        sync['ptp-status']['lock-state']='UNLOCKED'
        sync['sync-status']['sync-state']='HOLDOVER'
        alarms.observe(sync,{},objects)
        self.assertEqual([e['fault-id'] for e in events],[17])
        alarms.observe(sync,{},objects)
        self.assertEqual(len(events),1)
        sync['sync-status']['sync-state']='FREERUN'
        alarms.observe(sync,{'datapath':('FAILED',{key})},objects)
        self.assertEqual([e['fault-id'] for e in events],[17,18,1000])
        self.assertTrue(all(not e['is-cleared'] for e in events))
        self.assertEqual(len(alarms.document()[ROOT]['o-ran-fm:active-alarms']),3)
        sync['ptp-status']['lock-state']='LOCKED'
        sync['sync-status']['sync-state']='LOCKED'
        alarms.observe(sync,{},objects)
        self.assertEqual([e['fault-id'] for e in events[3:]],[17,18,1000])
        self.assertTrue(all(e['is-cleared'] for e in events[3:]))
        self.assertEqual(alarms.document()[ROOT]['o-ran-fm:active-alarms'],[])

    def test_identity_severity_replacement_source_deletion_and_warning(self):
        events=[]
        alarms=AlarmList(events.append,'oru')
        old={'fault-id':1000,'fault-source':'source','fault-severity':'MINOR'}
        alarms.update([old])
        stamp=events[0]['event-time']
        alarms.update([old])
        self.assertEqual(len(events),1)
        self.assertEqual(next(iter(alarms.active.values()))['event-time'],stamp)
        snapshots=[]
        def notify(event):
            snapshots.append(alarms.document()[ROOT]['o-ran-fm:active-alarms'])
            events.append(event)
        alarms.notify=notify
        alarms.update([dict(old,**{'fault-severity':'MAJOR'})])
        self.assertEqual([(e['fault-severity'],e['is-cleared']) for e in events],
                         [('MINOR',False),('MINOR',True),('MAJOR',False)])
        self.assertTrue(all([row['o-ran-fm:fault-severity'] for row in snap]==['MAJOR'] for snap in snapshots))
        alarms.update([])  # Includes removal of a modeled fault source.
        self.assertTrue(events[-1]['is-cleared'])
        alarms.update([dict(old,**{'fault-severity':'WARNING'})])
        self.assertFalse(events[-1]['is-cleared'])
        self.assertEqual(alarms.document()[ROOT]['o-ran-fm:active-alarms'],[])


if __name__=='__main__':unittest.main()
