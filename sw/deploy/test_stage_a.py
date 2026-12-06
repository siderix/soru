# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""The canonical Stage A owns the full-image contract and stops on any gate failure."""
import json
import os
import signal
import subprocess
import sys
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest.mock import Mock,patch
import pytest
import stage_a
from oru_sync import PTP_FIFO_PRIORITY
from timing_acceptance import require,check

CALIBRATION=json.dumps(dict(ptp=dict(tai_utc_offset_s=dict(value=37,basis='laboratory_convention',source='fixture'))))


class Child:
    def __init__(self,pid,result):self.pid,self.result,self.returncode=pid,result,None;self.waits=[]
    def poll(self):return self.returncode
    def wait(self,timeout=None):self.waits.append(timeout);self.returncode=self.result;return self.result


def test_stage_a_forwards_carrier_preserves_gates_and_reaps_owned_children():
    for failure in (None,'monitor','ptp','radio','startup'):
        with TemporaryDirectory() as directory:
            root=Path(directory);release=root/'release';release.mkdir();results=root/'results';results.mkdir()
            (release/'ru_deployment.json').write_text(json.dumps(dict(network_interface='test0')))
            (release/'ru_calibration.json').write_text(CALIBRATION)
            (root/'stage-a-switch-input.json').write_text(json.dumps(dict(authored='fixture')))
            platform=Mock(ptp_pcs_latency=dict(message='fixture PCS plan'),latency=(10,20))
            if failure=='startup':platform.start.side_effect=RuntimeError('startup gate failed')
            api=SimpleNamespace(Platform=Mock(return_value=platform));commands=[];children=[]
            def native(command,**kwargs):
                commands.append(command)
                if failure=='ptp' and Path(command[1]).name=='ptp_results.py':raise subprocess.CalledProcessError(1,command)
                if failure=='radio' and Path(command[1]).name=='radio_results.py':raise subprocess.CalledProcessError(1,command)
            def spawn(command,**kwargs):
                child=Child(100+len(children),1 if len(children)==1 and failure=='monitor' else 0)
                children.append((child,command,kwargs));return child
            with patch.object(stage_a,'__file__',str(root/'stage_a.py')),patch.dict('sys.modules',oru_board=api), \
                 patch.object(stage_a.subprocess,'run',side_effect=native),patch.object(stage_a.subprocess,'Popen',side_effect=spawn), \
                 patch.object(stage_a.os,'killpg') as kill,patch('oru_sync.system_tai_offset',return_value=0):
                if failure:
                    with pytest.raises((RuntimeError,AssertionError,subprocess.CalledProcessError)):
                        stage_a.run(release,results,dict(LMK_BUS='2',LMK_CS='4'))
                else:assert stage_a.run(release,results,dict(LMK_BUS='2',LMK_CS='4'))==0
            platform.stop.assert_called_once()
            if failure=='startup':assert not children;continue
            servo,monitor=children
            argv=monitor[1]
            assert argv[argv.index('--carrier')+1]==str(release/'carrier.json')
            assert argv[argv.index('--calibration')+1]==str(release/'ru_calibration.json')
            assert argv[argv.index('--seconds')+1]=='1050' and '--arm-radio-time'in argv
            assert servo[1][:5]==['timeout','--signal=INT','--kill-after=5',str(2*1050),'bash']
            assert f'chrt --fifo {PTP_FIFO_PRIORITY} ptp4l'in servo[1][6]
            assert 'chrt --other 0 cat'in servo[1][6]
            assert all(child.returncode is not None and child.waits for child,_,_ in children)
            assert monitor[2]['stdout'].closed
            assert (results/'monitor.jsonl').exists() and (results/'ptp4l.cfg').exists()
            assert 'ingressLatency 10\negressLatency 20'in (results/'ptp4l.cfg').read_text()
            assert kill.call_args_list[0].args==(servo[0].pid,signal.SIGTERM if failure=='monitor' else signal.SIGINT)
            platform.configure_switch.assert_called_once_with(dict(authored='fixture'))
            gates=[Path(command[1]).name for command in commands]
            assert gates==(['prepare_board.py']if failure=='monitor'else
                           ['prepare_board.py','ptp_results.py']if failure=='ptp'else
                           ['prepare_board.py','ptp_results.py','radio_results.py'])


def test_servo_outlives_a_delayed_monitor_on_a_scaled_native_clock():
    """Real processes; one test second stands for 500 s. The monitor stand-in ends a
    startup lag after its observation, as the real monitor does after its gates."""
    real,scale,lag,seen=subprocess.Popen,1/500,.5,{}
    def spawn(argv,**kwargs):
        argv=list(argv);monitor='--seconds' in argv
        if monitor:argv=[sys.executable,'-c',f'import time;time.sleep({lag+float(argv[argv.index("--seconds")+1])*scale})']
        else:  # The supervisor's own wrapper, its timer scaled, around a stand-in for ptp4l.
            if argv[0]=='timeout':argv[3]=str(float(argv[3])*scale)
            argv[argv.index('-c')+1]='exec sleep 60'
        child=real(argv,**kwargs)
        if not monitor:seen['servo']=child;return child
        wait=child.wait
        def ended(timeout=None):
            rc=wait(timeout);seen.setdefault('servo_running_at_monitor_end',seen['servo'].poll() is None);return rc
        child.wait=ended;return child
    with TemporaryDirectory() as directory:
        root=Path(directory);release=root/'release';release.mkdir();results=root/'results';results.mkdir()
        (release/'ru_deployment.json').write_text(json.dumps(dict(network_interface='test0')))
        (release/'ru_calibration.json').write_text(CALIBRATION);(root/'stage-a-switch-input.json').write_text('{}')
        platform=Mock(ptp_pcs_latency=dict(message='fixture PCS plan'),latency=(10,20))
        with patch.object(stage_a,'__file__',str(root/'stage_a.py')),patch.dict('sys.modules',oru_board=SimpleNamespace(Platform=Mock(return_value=platform))), \
             patch.object(stage_a.subprocess,'run'),patch.object(stage_a.subprocess,'Popen',side_effect=spawn), \
             patch('oru_sync.system_tai_offset',return_value=0):
            assert stage_a.run(release,results,dict(os.environ,LMK_BUS='2',LMK_CS='4'))==0
    assert seen['servo_running_at_monitor_end'],'the servo stopped before the monitor ended'
    assert seen['servo'].returncode not in (None,124)  # Reaped by the supervisor, not by its own timer.


def test_stage_a_states_the_host_timescale_and_refuses_it_before_hardware(capsys):
    for calibration,kernel,refusal in ((CALIBRATION,0,None),('{}',0,'HOST_CLOCK_TAI_UNCONFIGURED'),(CALIBRATION,36,'HOST_CLOCK_TAI_MISMATCH')):
        with TemporaryDirectory() as directory:
            root=Path(directory);release=root/'release';release.mkdir();results=root/'results';results.mkdir()
            (release/'ru_deployment.json').write_text(json.dumps(dict(network_interface='test0')))
            (release/'ru_calibration.json').write_text(calibration)
            api=SimpleNamespace(Platform=Mock(side_effect=RuntimeError('stopped after the line')))
            with patch.object(stage_a,'__file__',str(root/'stage_a.py')),patch.dict('sys.modules',oru_board=api), \
                 patch.object(stage_a.subprocess,'run') as native,patch('oru_sync.system_tai_offset',return_value=kernel), \
                 pytest.raises(RuntimeError,match=refusal or 'stopped after the line'):
                stage_a.run(release,results,dict(LMK_BUS='2',LMK_CS='4'))
            if refusal:native.assert_not_called();api.Platform.assert_not_called();continue
            line,=[line for line in capsys.readouterr().out.splitlines() if line.startswith('STAGE-A HOST-TIMESCALE: ')]
            assert "TAI-UTC 37 s from the calibration file" in line and "the laboratory's convention" in line
            assert 'CLOCK_TAI on this host is not changed (kernel TAI offset 0 s)' in line


def proof():
    return dict(hold_slack_ns=.1,pulse_width_slack_ns=.1,hold_failing_endpoints=0,pulse_failing_endpoints=0,
                clock_completeness=dict(status='PASS'),route_legal=True,unrouted_nets=0,switch_pads_within_bound=True,
                whole_strict_status='PASS',setup_slack_ns=-.1,setup_failing_endpoints=1)


def test_recovered_acceptance_policy_keeps_explicit_flags_and_nonwaivable_gates():
    original=proof()
    with pytest.raises(ValueError,match='accept-timing-not-met'):require(original)
    require(original,True)
    for key,value in dict(hold_slack_ns=-.1,pulse_width_slack_ns=-.1,hold_failing_endpoints=1,
                          pulse_failing_endpoints=1,route_legal=False,unrouted_nets=1,
                          switch_pads_within_bound=False,whole_strict_status='FAIL').items():
        with pytest.raises(AssertionError):require({**original,key:value},True,True)
    unfinished={**original,'whole_strict_status':'NOT_FINISHED','whole_strict_head':'fixture',
                'whole_strict_statement':'WHOLE-DESIGN STRICT NOT FINISHED: fixture',
                'per_type_gate':dict(head='fixture',coverage_count=15,changed_strict_passed=2,changed_strict_total=2,
                                     unchanged_RTL_identical=13,L3_equals_L4=True,
                                     rows=[dict(row=f"fixture-{index}") for index in range(15)])}
    with pytest.raises(ValueError,match='accept-whole-strict-not-finished'):require(unfinished,True)
    require(unfinished,True,True)
    with patch.dict('os.environ',{},clear=True),pytest.raises(AssertionError,match='acceptance receipt'):
        check(Path('/unused'),dict(verification=original))
