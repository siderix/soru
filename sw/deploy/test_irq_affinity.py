# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Temporary IRQ affinity, including partial failure and runner death; fake /proc only."""
import json
import os
from pathlib import Path
import signal
import subprocess
import sys
import time

import pytest
from oru_network import IrqPlacement


def fixture(tmp_path):
    proc, sysfs = tmp_path / 'proc', tmp_path / 'sys'
    for irq, hwirq in ((7, 123), (8, 124)):
        kernel = sysfs / 'kernel/irq' / str(irq)
        kernel.mkdir(parents=True)
        (kernel / 'chip_name').write_text('GICv2\n')
        (kernel / 'hwirq').write_text(str(hwirq))
        path = proc / 'irq' / str(irq)
        path.mkdir(parents=True)
        (path / 'smp_affinity_list').write_text('0-3\n')
        (path / 'effective_affinity_list').write_text('2\n')
    rps = sysfs / 'class/net/ofh/queues/rx-0'
    rps.mkdir(parents=True)
    (rps / 'rps_cpus').write_text('00000000')
    (rps / 'rps_flow_cnt').write_text('0')
    return dict(receipt=tmp_path / 'irq-affinity.json', hwirqs=dict(dma_rx=123, phc=124),
                interface='ofh', daemon_cpu=3, irq_cpu=2, proc=proc, sysfs=sysfs)


def masks(args):
    return [(args['proc'] / 'irq' / str(irq) / 'smp_affinity_list').read_text().strip() for irq in (7, 8)]


def test_apply_restore_opt_out_and_thread_receipt(tmp_path):
    args = fixture(tmp_path)
    task = args['proc'] / str(os.getpid()) / 'task' / str(os.getpid())
    task.mkdir(parents=True)
    (task / 'comm').write_text('irq/7-dma\n')
    placement = IrqPlacement(**args)
    assert masks(args) == ['2', '2']
    receipt = json.loads(args['receipt'].read_text())
    assert receipt['irqs'][0]['threads'][0]['policy'] == os.sched_getscheduler(0)
    assert receipt['irqs'][0]['threads'][0]['priority'] == os.sched_getparam(0).sched_priority
    assert all(e['before'] == '0-3' and e['applied'] == e['effective'] == '2' for e in receipt['irqs'])
    placement.close()
    assert masks(args) == ['0-3', '0-3']
    assert json.loads(args['receipt'].read_text())['restoration'] == 'restored'
    IrqPlacement(**args, keep=True).close()
    assert masks(args) == ['0-3', '0-3']
    assert json.loads(args['receipt'].read_text())['opt_out']


def test_rejected_placement_restores_partial_writes(tmp_path):
    args = fixture(tmp_path)
    (args['proc'] / 'irq/8/effective_affinity_list').write_text('3')
    with pytest.raises(AssertionError, match='not obtained'):
        IrqPlacement(**args)
    assert masks(args) == ['0-3', '0-3']


def test_rps_and_same_cpu_refuse_before_writes(tmp_path):
    args = fixture(tmp_path)
    (args['sysfs'] / 'class/net/ofh/queues/rx-0/rps_cpus').write_text('00000008')
    with pytest.raises(AssertionError, match='RPS targets'):
        IrqPlacement(**args)
    assert masks(args) == ['0-3', '0-3']
    (args['sysfs'] / 'class/net/ofh/queues/rx-0/rps_cpus').write_text('00000000')
    (args['sysfs'] / 'class/net/ofh/queues/rx-0/rps_flow_cnt').write_text('128')
    with pytest.raises(AssertionError, match='RFS can target'):
        IrqPlacement(**args)
    assert masks(args) == ['0-3', '0-3']
    with pytest.raises(AssertionError, match='must differ'):
        IrqPlacement(**{**args, 'irq_cpu': 3})
    assert masks(args) == ['0-3', '0-3']


def test_watchdog_restores_when_runner_is_killed(tmp_path):
    args = fixture(tmp_path)
    source = Path(__file__).with_name('oru_network.py')
    ready = tmp_path / 'ready'
    code = '''import json,runpy,sys,time
from pathlib import Path
args=json.loads(sys.argv[2])
for key in ('receipt','proc','sysfs'): args[key]=Path(args[key])
placement=runpy.run_path(sys.argv[1])['IrqPlacement'](**args)
Path(sys.argv[3]).touch()
time.sleep(30)
'''
    child = subprocess.Popen([sys.executable, '-c', code, str(source),
                              json.dumps({k: str(v) if isinstance(v, Path) else v for k, v in args.items()}), str(ready)])
    try:
        for _ in range(500):
            if ready.exists():
                break
            assert child.poll() is None
            time.sleep(.01)
        assert ready.exists() and masks(args) == ['2', '2']
        child.send_signal(signal.SIGKILL)
        child.wait(timeout=5)
        # Mask writes precede atomic receipt publication; the receipt is the
        # completion event, not an intermediate observation of both masks.
        deadline = time.monotonic() + 5
        receipt = json.loads(args['receipt'].read_text())
        while receipt['restoration'] not in ('restored', 'failed') and time.monotonic() < deadline:
            time.sleep(.01)
            receipt = json.loads(args['receipt'].read_text())
        assert receipt['restoration'] == 'restored'
        assert masks(args) == ['0-3', '0-3']
    finally:
        if child.poll() is None:
            child.kill()
            child.wait()


def test_dead_watchdog_refuses_before_affinity_writes(tmp_path):
    from unittest.mock import Mock, patch
    args = fixture(tmp_path)
    with patch('oru_network.subprocess.Popen', return_value=Mock()), \
         patch('oru_network.select.select', return_value=([], [], [])):
        with pytest.raises(AssertionError, match='watchdog did not become ready'):
            IrqPlacement(**args)
    assert masks(args) == ['0-3', '0-3']
