# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""One muted reset clears startup sticky faults; all declared faults still gate."""
from types import SimpleNamespace
from unittest.mock import Mock, patch
import pytest
from oru_board import Platform


def platform(armed=0,after=0,fail_held=False):
    owner=Platform.__new__(Platform)
    owner.hardware=dict(faults=[dict(bit=0,width=2),dict(bit=8,width=3)])
    status=iter([armed,0x703,RuntimeError('status read failed') if fail_held else 0,after])
    def read(_):
        value=next(status)
        if isinstance(value,Exception):raise value
        return value
    owner.overlay=SimpleNamespace(radio_arm=Mock(read=Mock(side_effect=read)))
    owner.write_receipt=Mock()
    return owner


def test_one_disarmed_reset_retains_status_and_ignores_only_undeclared_fields():
    owner=platform(after=1<<27)
    with patch('oru_board.time.sleep'):
        owner.reset_rf_datapath()
    assert [c.args for c in owner.overlay.radio_arm.write.call_args_list]==[(0,2),(0,0)]
    owner.write_receipt.assert_called_once_with('rf-datapath-reset.json',dict(before=0x703,held=0,after=1<<27,fault_mask=0x703))


def test_armed_radio_is_refused_without_a_reset_write():
    owner=platform(armed=1)
    with pytest.raises(AssertionError,match='muted'):owner.reset_rf_datapath()
    owner.overlay.radio_arm.write.assert_not_called()


def test_every_declared_fault_refuses_after_release_and_keeps_receipt():
    for bit in (0,1,8,9,10):
        owner=platform(after=1<<bit)
        with patch('oru_board.time.sleep'),pytest.raises(AssertionError,match='faults remain'):
            owner.reset_rf_datapath()
        owner.overlay.radio_arm.write.assert_called_with(0,0)
        owner.write_receipt.assert_called_once()


def test_status_read_failure_always_releases_reset():
    owner=platform(fail_held=True)
    with patch('oru_board.time.sleep'),pytest.raises(RuntimeError,match='status read failed'):
        owner.reset_rf_datapath()
    assert [c.args for c in owner.overlay.radio_arm.write.call_args_list]==[(0,2),(0,0)]
