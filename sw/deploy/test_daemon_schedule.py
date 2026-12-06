# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Optional hardware scheduling must be obtained, not merely requested."""
import io
import json
import os
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest.mock import Mock,patch
import pytest
from test_oru_board import stand_in_release,controller
from oru_sync import PTP_FIFO_PRIORITY


def test_launch_verifies_affinity_policy_priority_and_retains_receipt():
    for mismatch in (None,'policy','priority','affinity'):
        with TemporaryDirectory() as directory:
            owner=controller(stand_in_release(directory));owner.app.platform.epoch_armed=True
            owner.app.platform.locked=Mock(return_value=True)
            owner.write_activation=Mock()
            child=Mock(pid=101,stdout=io.StringIO('ru_daemon: armed\n'));child.poll.return_value=None
            def affinity(pid):return {2,4} if pid==0 else ({4} if mismatch=='affinity' else {2})
            with patch.dict(os.environ,ORU_DAEMON_CPU='2',ORU_DAEMON_FIFO_PRIORITY='20'), \
                 patch('ru_mplane.os.sched_getaffinity',side_effect=affinity), \
                 patch('ru_mplane.os.sched_getscheduler',return_value=os.SCHED_OTHER if mismatch=='policy' else os.SCHED_FIFO), \
                 patch('ru_mplane.os.sched_getparam',return_value=SimpleNamespace(sched_priority=21 if mismatch=='priority' else 20)), \
                 patch('ru_mplane.subprocess.Popen',return_value=child) as spawn:
                if mismatch:
                    with pytest.raises(AssertionError):owner.start({})
                    child.terminate.assert_called_once();child.wait.assert_called_once()
                    assert owner.child is None
                    owner.app.platform.tx_switch.disable.assert_called()
                else:
                    owner.start({})
                    assert spawn.call_args.args[0][:6]==['taskset','-c','2','chrt','--fifo','20']
                    assert '--keep-rt-budget' not in spawn.call_args.args[0]
                    receipt=json.loads((owner.state/'daemon-schedule.json').read_text())
                    assert {key:receipt[key] for key in ('policy','priority','cpu','ptp_priority')}==dict(policy='SCHED_FIFO',priority=20,cpu=2,ptp_priority=PTP_FIFO_PRIORITY)
                    owner.stop()


def test_invalid_scheduling_options_refuse_before_activation_or_launch():
    for settings in (dict(ORU_DAEMON_CPU='2'),dict(ORU_DAEMON_FIFO_PRIORITY='20'),dict(ORU_DAEMON_KEEP_RT_BUDGET='yes'),
                     dict(ORU_DAEMON_CPU='2',ORU_DAEMON_FIFO_PRIORITY=str(PTP_FIFO_PRIORITY)),
                     dict(ORU_DAEMON_CPU='2',ORU_DAEMON_FIFO_PRIORITY='0'),
                     dict(ORU_DAEMON_CPU='3',ORU_DAEMON_FIFO_PRIORITY='20')):
        with TemporaryDirectory() as directory:
            owner=controller(stand_in_release(directory));owner.write_activation=Mock()
            environment={key:value for key,value in os.environ.items() if not key.startswith('ORU_DAEMON_')}
            with patch.dict(os.environ,{**environment,**settings},clear=True), \
                 patch('ru_mplane.os.sched_getaffinity',return_value={2}),patch('ru_mplane.subprocess.Popen') as spawn:
                with pytest.raises(AssertionError):owner.start({})
                spawn.assert_not_called();owner.write_activation.assert_not_called()


def test_rt_budget_opt_out_reaches_the_daemon():
    with TemporaryDirectory() as directory:
        owner=controller(stand_in_release(directory));owner.app.platform.epoch_armed=True
        owner.app.platform.locked=Mock(return_value=True);owner.write_activation=Mock()
        child=Mock(pid=101,stdout=io.StringIO('ru_daemon: armed\n'));child.poll.return_value=None
        with patch.dict(os.environ,ORU_DAEMON_KEEP_RT_BUDGET='1'),patch('ru_mplane.subprocess.Popen',return_value=child) as spawn:
            owner.start({})
            assert spawn.call_args.args[0][-1]=='--keep-rt-budget'
            owner.stop()
