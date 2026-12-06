# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Only host CLOCK_REALTIME follows the PHC, with an explicitly known offset."""
import ctypes
import json
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest.mock import Mock, patch
import pytest
from oru_sync import host_clock_command, system_tai_offset, tai_utc_offset, HostClockFollower, SyncAuthority


CALIBRATION=str(Path(__file__).parents[1]/'ru/ru_calibration.json')


def ptp(offset=47,valid=True):
    return (dict(sources=[{'ptp-timescale':True,'current-utc-offset-valid':valid,'current-utc-offset':offset}],
                 **{'lock-state':'LOCKED'}),
            dict(ptp_timescale=True,gm_clock_class=6,master_offset_ns=0,port_state='SLAVE'))


def test_phc_is_source_and_known_offset_is_not_a_laboratory_constant():
    with patch('oru_sync.system_tai_offset',side_effect=AssertionError('PTP supplied offset')):
        for offset in (47,48):
            command,receipt=host_clock_command('test0',ptp(offset),37)
            assert command==['phc2sys','-s','test0','-c','CLOCK_REALTIME','-O',str(-offset),'-m']
            assert receipt['offset_source']=='ptp_time_properties'
    status,numbers=ptp();numbers['ptp_timescale']=False
    with pytest.raises(RuntimeError,match='PTP timescale'):host_clock_command('test0',(status,numbers),37)


def test_calibration_offset_replaces_the_kernel_offset_without_changing_it():
    # The bench after a reboot: kernel offset 0 and a GM advertising no valid
    # offset was HOST_CLOCK_UNKNOWN_TAI; the calibration fact now supplies it.
    for kernel in (0,49):
        with patch('oru_sync.system_tai_offset',return_value=kernel):
            command,receipt=host_clock_command('test0',ptp(valid=False),49)
        assert command[-2]=='-49' and receipt['offset_source']=='ru_calibration' and receipt['kernel_tai_offset']==kernel
        assert "laboratory's convention" in receipt['statement'] and 'CLOCK_TAI on this host is not changed' in receipt['statement']
    for kernel in (36,-1):
        with patch('oru_sync.system_tai_offset',return_value=kernel),pytest.raises(RuntimeError,match='HOST_CLOCK_TAI_MISMATCH'):
            host_clock_command('test0',ptp(valid=False),37)


def test_calibration_fact_is_required_and_has_no_code_default():
    shipped=json.loads((Path(__file__).parents[1]/'ru/ru_calibration.json').read_text())
    assert tai_utc_offset(shipped)==37 and shipped['ptp']['tai_utc_offset_s']['basis']=='laboratory_convention'
    fact=shipped['ptp']['tai_utc_offset_s']
    for broken in ({},{'ptp':{}},{'ptp':{'tai_utc_offset_s':37}},{'ptp':{'tai_utc_offset_s':{**fact,'value':0}}},
                   {'ptp':{'tai_utc_offset_s':{**fact,'basis':'measured'}}},{'ptp':{'tai_utc_offset_s':{**fact,'source':''}}}):
        with pytest.raises(RuntimeError,match=r'HOST_CLOCK_TAI_UNCONFIGURED: ru_calibration.json needs ptp\.tai_utc_offset_s'):
            tai_utc_offset(broken)


def test_system_offset_uses_read_only_linux_adjtimex_abi():
    def read(pointer):
        value=pointer._obj
        assert value.modes==0 and ctypes.sizeof(value)==208
        assert type(value).tai.offset==160
        value.tai=49
        return 5  # TIME_ERROR can still carry a known system TAI offset.
    with patch('ctypes.CDLL',return_value=SimpleNamespace(adjtimex=Mock(side_effect=read))):
        assert system_tai_offset()==49


def test_follower_reuses_child_and_restarts_only_for_changed_offset():
    with TemporaryDirectory() as directory,patch('oru_sync.shutil.which',return_value='/bin/phc2sys'), \
         patch('oru_sync.subprocess.Popen') as spawn:
        children=[Mock(),Mock()]
        for child in children:child.poll.return_value=None
        spawn.side_effect=children
        owner=HostClockFollower('test0',directory,37)
        first=owner.ensure(ptp());assert owner.ensure(ptp())==first
        assert spawn.call_count==1
        owner.ensure(ptp(48));assert spawn.call_count==2
        children[0].terminate.assert_called_once();children[0].wait.assert_called_once_with(timeout=5)
        assert json.loads((Path(directory)/'host-clock.json').read_text())['tai_utc_offset']==48
        with patch('oru_sync.system_tai_offset',return_value=36),pytest.raises(RuntimeError,match='TAI_MISMATCH'):
            owner.ensure(ptp(valid=False))
        children[1].terminate.assert_called_once()
        owner.child=children[1]  # Also exercise bounded cleanup of an owned child.
        owner.log=(Path(directory)/'cleanup.log').open('w')
        children[1].wait.side_effect=[subprocess.TimeoutExpired('owned',5),None]
        owner.stop();children[1].kill.assert_called_once()
        assert owner.log is owner.child is None


def test_disagreeing_offset_missing_binary_or_dead_child_cannot_be_accepted():
    with TemporaryDirectory() as directory,patch('oru_sync.subprocess.Popen') as spawn:
        owner=HostClockFollower('test0',directory,37)
        with patch('oru_sync.shutil.which',return_value='/bin/phc2sys'), \
             patch('oru_sync.system_tai_offset',return_value=36),pytest.raises(RuntimeError,match='TAI_MISMATCH'):
            owner.ensure(ptp(valid=False))
        spawn.assert_not_called()
        with patch('oru_sync.shutil.which',return_value=None),pytest.raises(RuntimeError,match='UNAVAILABLE'):
            owner.ensure(ptp())
        spawn.assert_not_called()
        owner.child=Mock();owner.child.poll.return_value=1
        with patch('oru_sync.shutil.which',return_value='/bin/phc2sys'),pytest.raises(RuntimeError,match='FAILED'):
            owner.ensure(ptp())
        spawn.assert_not_called();owner.stop()


def test_disagreeing_offset_blocks_radio_epoch_and_sync_lock():
    with TemporaryDirectory() as directory:
        platform=Mock();platform.hardware=dict(clock_hz=245760000,timebase=dict(tolerance_cycles=2))
        platform.locked.return_value=False
        authority=SyncAuthority('test0',directory,platform,0,Mock(),Mock(),37)
        authority.configure=Mock();authority.child=Mock();authority.writer=Mock()
        authority.child.poll.return_value=authority.writer.poll.return_value=None
        authority.uds.touch();authority.monitor=SimpleNamespace(status=lambda:ptp(valid=False))
        with patch('oru_sync.shutil.which',return_value='/bin/phc2sys'), \
             patch('oru_sync.system_tai_offset',return_value=36),patch('oru_sync.subprocess.Popen') as spawn:
            authority.poll({})
            platform.arm_epoch.assert_not_called();spawn.assert_not_called()
            assert authority.sync.state=='FREERUN'
            authority.set_condition.assert_called_with('sync lost','DEPENDENCY')
        authority.stop()


def test_owned_ptp_exit_ends_standalone_follower_and_reaps_it():
    from oru_sync import follow_host_clock
    with TemporaryDirectory() as directory:
        root=Path(directory);socket=root/'ptp.sock';socket.touch()
        with (root/'pidfd-fixture').open('w+b') as fixture, \
             patch('oru_sync.os.pidfd_open',side_effect=lambda _:__import__('os').dup(fixture.fileno())), \
             patch('oru_sync.select.select',side_effect=[([],[],[]),([fixture],[],[])]), \
             patch('oru_sync.PtpMonitor') as monitor,patch('oru_sync.HostClockFollower') as owner:
            monitor.return_value.status.return_value=ptp()
            args=['test0',str(root),'--ptp-pid','100','--ptp-socket',str(socket),'--role','SLAVE','--calibration',CALIBRATION]
            assert follow_host_clock(args)==0
            assert owner.call_args.args==('test0',root,37)
            owner.return_value.ensure.assert_called_once_with(ptp())
            owner.return_value.stop.assert_called_once()
        with (root/'pidfd-fixture').open('w+b') as fixture, \
             patch('oru_sync.os.pidfd_open',side_effect=lambda _:__import__('os').dup(fixture.fileno())), \
             patch('oru_sync.select.select',return_value=([],[],[])), \
             patch('oru_sync.PtpMonitor') as monitor,patch('oru_sync.HostClockFollower') as owner:
            monitor.return_value.status.return_value=ptp()
            owner.return_value.ensure.side_effect=RuntimeError('UNKNOWN_TAI')
            with pytest.raises(RuntimeError,match='UNKNOWN_TAI'):follow_host_clock(args)
            owner.return_value.stop.assert_called_once()


def test_native_pidfd_observes_owned_ptp_process_exit_without_reaping_it():
    import sys
    from oru_sync import follow_host_clock
    with TemporaryDirectory() as directory:
        root=Path(directory);socket=root/'ptp.sock';socket.touch()
        child=subprocess.Popen([sys.executable,'-c','import sys; sys.stdin.buffer.read(1)'],stdin=subprocess.PIPE)
        try:
            with patch('oru_sync.PtpMonitor') as monitor,patch('oru_sync.HostClockFollower') as owner:
                monitor.return_value.status.return_value=ptp()
                def release(_):
                    child.stdin.write(b'x');child.stdin.close()
                owner.return_value.ensure.side_effect=release
                assert follow_host_clock(['test0',str(root),'--ptp-pid',str(child.pid),
                    '--ptp-socket',str(socket),'--role','SLAVE','--calibration',CALIBRATION])==0
                owner.return_value.ensure.assert_called_once_with(ptp())
                owner.return_value.stop.assert_called_once()
            assert child.wait(timeout=2)==0
        finally:
            if child.poll() is None:child.kill();child.wait(timeout=2)


def test_standalone_signal_always_reaps_follower_and_restores_handlers():
    import os,signal
    from oru_sync import follow_host_clock
    previous=signal.getsignal(signal.SIGTERM)
    with TemporaryDirectory() as directory:
        root=Path(directory);socket=root/'ptp.sock';socket.touch()
        with (root/'pidfd-fixture').open('w+b') as fixture, \
             patch('oru_sync.os.pidfd_open',side_effect=lambda _:os.dup(fixture.fileno())), \
             patch('oru_sync.select.select',return_value=([],[],[])), \
             patch('oru_sync.PtpMonitor') as monitor,patch('oru_sync.HostClockFollower') as owner:
            monitor.return_value.status.side_effect=lambda:os.kill(os.getpid(),signal.SIGTERM)
            with pytest.raises(SystemExit) as stopped:
                follow_host_clock(['test0',str(root),'--ptp-pid','100','--ptp-socket',str(socket),'--role','MASTER','--calibration',CALIBRATION])
            assert stopped.value.code==128+signal.SIGTERM
            owner.return_value.stop.assert_called_once()
        assert signal.getsignal(signal.SIGTERM)==previous
