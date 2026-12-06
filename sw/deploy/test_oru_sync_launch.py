# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Production launch parity with the passing runner, without starting linuxptp."""
from contextlib import contextmanager
import hashlib
import json
import os
from pathlib import Path
import subprocess
import shlex
import sys
from tempfile import TemporaryDirectory
from types import SimpleNamespace
import unittest
from unittest.mock import MagicMock, patch

sys.path.insert(0, str(Path(__file__).resolve().parent))
from oru_sync import SyncAuthority


@contextmanager
def fixture():
    with TemporaryDirectory() as directory:
        root = Path(directory)
        binary = root/'ptp4l';binary.write_bytes(b'host fixture, never executed')
        platform=MagicMock()
        platform.hardware=dict(clock_hz=245760000,timebase=dict(tolerance_cycles=2))
        platform.latency=(0,0);platform.epoch_armed=False
        platform.ptp_pcs_latency=dict(message='owner-accepted, not separately calibrated')
        children=[]
        def spawn(*args, **kwargs):
            child=MagicMock();child.pid=101+len(children);child.poll.return_value=None
            children.append(child);return child
        def which(name):
            return {'chrt':'/usr/bin/chrt','cat':'/usr/bin/cat',str(binary):str(binary)}.get(name)
        with patch.dict(os.environ, LINUXPTP=str(root)), \
             patch('oru_sync.shutil.which',side_effect=which) as lookup, \
             patch('oru_sync.subprocess.check_output',return_value='3.1.1\n'), \
             patch('oru_sync.subprocess.Popen',side_effect=spawn) as popen, \
             patch('oru_sync.os.sched_getscheduler',side_effect=lambda pid: os.SCHED_FIFO if pid%2 else os.SCHED_OTHER), \
             patch('oru_sync.os.sched_getparam',side_effect=lambda pid: SimpleNamespace(sched_priority=50 if pid%2 else 0)):
            authority=SyncAuthority('ru0',root,platform,0,MagicMock(),MagicMock(),37)
            try:yield authority,platform,popen,children,lookup
            finally:authority.stop()


class Launch(unittest.TestCase):
    def test_exact_passing_argv_and_readback_identity_receipts(self):
        with fixture() as (authority,platform,popen,children,lookup):
            authority.configure({})
            root=authority.directory
            # Same token order as package/run_pynq.sh:46-48. Path lookup resolves
            # its command names; the persistent owner replaces the finite timeout.
            self.assertEqual(popen.call_args_list[0].args[0],['/usr/bin/chrt','--fifo','50',str(root/'ptp4l'),
                '-q','-i','ru0','-f',str(root/'ptp4l.cfg'),'--summary_interval','-4','-m'])
            self.assertEqual(popen.call_args_list[1].args[0],['/usr/bin/chrt','--other','0','/usr/bin/cat'])
            # Exact SCHED_FIFO/50 ptp4l + SCHED_OTHER/0 cat writer argv verified above.
            self.assertEqual(popen.call_args_list[0].kwargs['stdout'],subprocess.PIPE)
            self.assertIs(popen.call_args_list[1].kwargs['stdin'],children[0].stdout)
            children[0].stdout.close.assert_called_once()
            receipt=json.loads((root/'ptp-launch.json').read_text())
            self.assertEqual(receipt['version'],'3.1.1')
            self.assertEqual(receipt['sha256'],hashlib.sha256((root/'ptp4l').read_bytes()).hexdigest())
            self.assertEqual(receipt['servo_schedule'],dict(policy='SCHED_FIFO',priority=50))
            self.assertEqual(receipt['writer_schedule'],dict(policy='SCHED_OTHER',priority=0))
            self.assertIn('"type": "ptp_launch"',(root/'ptp4l.log').read_text())
            authority.poll({})
            platform.write_receipt.assert_called_with('sync-status.json',dict(sync_state='FREERUN',ptp_launch=receipt))
            config=(root/'ptp4l.cfg').read_text()
            self.assertIn('tx_timestamp_timeout 100',config)
            self.assertIn('ingressLatency 0\negressLatency 0',config)

    def test_missing_chrt_refuses_without_starting_either_child(self):
        with fixture() as (authority,_,popen,_,lookup):
            lookup.side_effect=lambda name: None
            with self.assertRaisesRegex(RuntimeError,'PTP_REALTIME_UNAVAILABLE: chrt'):
                authority.configure({})
            popen.assert_not_called()
            self.assertIsNone(authority.log)

    def test_unavailable_fifo_refuses_and_cleans_both_children(self):
        with fixture() as (authority,_,popen,children,_), \
             patch('oru_sync.os.sched_getscheduler',return_value=os.SCHED_OTHER), \
             patch('oru_sync.time.monotonic',side_effect=[0,3]):
            with self.assertRaisesRegex(RuntimeError,'PTP_REALTIME_UNAVAILABLE'):
                authority.configure({})
            self.assertEqual(popen.call_count,2)
            for child in children:
                child.terminate.assert_called_once();child.wait.assert_called_once_with(timeout=5)
            self.assertIsNone(authority.child);self.assertIsNone(authority.writer)

    def test_stop_kills_only_both_owned_children_with_bounded_wait(self):
        with fixture() as (authority,_,_,children,_):
            authority.configure({})
            for child in children:
                child.wait.side_effect=[subprocess.TimeoutExpired('own child',5),None]
            authority.stop()
            for child in children:
                child.terminate.assert_called_once();child.kill.assert_called_once()
                self.assertEqual(child.wait.call_count,2)
            self.assertIsNone(authority.child);self.assertIsNone(authority.writer)

    def test_restart_after_arm_uses_zero_first_step_and_reaps_old_writer(self):
        with fixture() as (authority,platform,popen,children,_):
            authority.configure({})
            self.assertIn('first_step_threshold 2e-05',(authority.directory/'ptp4l.cfg').read_text())
            previous=list(children);platform.epoch_armed=True
            authority.configure({'ptp-config':{'domain-number':25}})
            self.assertEqual(popen.call_count,4)
            for child in previous:child.terminate.assert_called_once();child.wait.assert_called_once_with(timeout=5)
            self.assertIn('first_step_threshold 0.0\nstep_threshold 0.0',(authority.directory/'ptp4l.cfg').read_text())


if __name__=='__main__':unittest.main()
