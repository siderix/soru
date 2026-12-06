# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Controlled-clock quality is derived only from the full synchronization state."""
import json
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest import TestCase,main
from unittest.mock import MagicMock,patch
from oru_sync import PtpMonitor,SyncAuthority
from test_oru_sync import PMC_CAPTURE


class ControlledClock(TestCase):
    def test_four_conditions_and_raw_local_diagnostic(self):
        with TemporaryDirectory() as directory:
            authority=SyncAuthority('lo',directory,None,0,MagicMock(),MagicMock(),37)
            self.assertEqual(authority.document()['ptp-status']['clock-class'],255)
            monitor=PtpMonitor('/unused','/unused',24)
            for value,present,expected,state,source in [(255,False,255,'FREERUN','DISABLED'),
                    (6,True,6,'LOCKED','PARENT'),(7,True,7,'LOCKED','PARENT'),(140,True,255,'FREERUN','NOK')]:
                capture=PMC_CAPTURE.replace('gm.ClockClass                         6','gm.ClockClass                         '+str(value))
                if not present:capture=capture.replace('portState               SLAVE','portState               LISTENING').replace('gmPresent                  true','gmPresent                  false')
                authority.ptp=monitor.parse(capture)
                authority.sync.update(0,authority.ptp,True)
                doc=authority.document()
                self.assertEqual(doc['ptp-status']['clock-class'],expected)
                self.assertEqual(doc['sync-status']['sync-state'],state)
                self.assertEqual(doc['ptp-status']['sources'][0]['clock-class'],value)
                self.assertEqual(doc['ptp-status']['sources'][0]['state'],source)
                self.assertEqual(authority.ptp[0]['clock-class'],255)
            authority.sync.holdover_s=5
            authority.ptp=monitor.parse(PMC_CAPTURE)
            authority.sync.update(1,authority.ptp,True)
            authority.sync.update(2,monitor.parse(capture),True)
            self.assertEqual(authority.sync.state,'HOLDOVER')
            self.assertEqual(authority.document()['ptp-status']['clock-class'],255)

    def test_poll_keeps_diagnostic_outside_standard_leaf(self):
        with TemporaryDirectory() as directory:
            authority=SyncAuthority('lo',directory,None,0,MagicMock(),MagicMock(),37)
            authority.child=authority.writer=MagicMock(poll=MagicMock(return_value=None))
            authority.uds.touch();authority.monitor=MagicMock(status=MagicMock(return_value=PtpMonitor('/unused','/unused',24).parse(PMC_CAPTURE)))
            with patch.object(authority,'configure'):
                authority.poll({})
            self.assertEqual(authority.document()['ptp-status']['clock-class'],6)
            diagnostic=json.loads((Path(directory)/'ptp-clock-diagnostic.json').read_text())
            self.assertEqual(diagnostic,dict(local_default_clock_class=255,selected_source_class=6,reported_clock_class=6))


if __name__=='__main__':main()
