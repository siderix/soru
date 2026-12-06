#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Software checks for the deploy layer: the TDD schedule and the board's
parameter/converter selection, with no PYNQ or hardware. Run standalone
(`python3 test_board.py`) or under pytest.
"""
import json
import sys
from pathlib import Path
from tempfile import TemporaryDirectory
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from tdd import TddSchedule  # noqa: E402
from board import NrLowPhyBoard  # noqa: E402

CONTRACT = HERE.parent / "ru/ru_config.json"


def test_tdd_schedule_pattern():
    sched = TddSchedule({
        "slot_pattern": "DDDDDDDSUU", "period_slots": 10,
        "special_slot_dl_symbols": 6, "special_slot_ul_symbols": 4,
    }, 30)
    assert sched.slots_per_subframe == 2
    assert sched.period_ms == 5.0  # 10 slots at 30 kHz = 5 ms
    # Full DL slot: DAC every symbol, ADC never.
    assert all(sched.dac_active(0, s) for s in range(14))
    assert not any(sched.adc_active(0, s) for s in range(14))
    # Full UL slot (index 8): ADC every symbol.
    assert all(sched.adc_active(8, s) for s in range(14))
    # Special slot (index 7): 6 DL, 4 guard, 4 UL.
    dirs = sched.symbol_directions(7)
    assert dirs == list("DDDDDD" + "GGGG" + "UUUU")
    assert dirs.count("G") == 4
    # Roles repeat with the period.
    assert sched.slot_role(10) == sched.slot_role(0) == "D"


def test_special_slot_symbol_overflow_rejected():
    sched = TddSchedule({
        "slot_pattern": "DS", "period_slots": 2,
        "special_slot_dl_symbols": 10, "special_slot_ul_symbols": 8,
    }, 30)
    try:
        sched.symbol_directions(1)
    except ValueError:
        pass
    else:
        raise AssertionError("DL+UL symbols exceeding one slot must fail")


def test_board_describe_and_gate():
    board = NrLowPhyBoard(CONTRACT)  # converters stubbed (siderix_rfdc absent)
    d = board.describe()
    assert abs(d["carrier_center_mhz"] - 3625.14) < 1e-6
    assert d["baseband_msps"] == 30.72
    assert d["board_plan_supplied"] is False
    assert d["converter_ports"] == []
    assert d["bitstream_ready"] is False
    # TDD gate matches the schedule.
    assert board.tdd_gate(0, 0) == (True, False)   # DL slot
    assert board.tdd_gate(8, 0) == (False, True)   # UL slot
    assert board.tdd_gate(7, 0) == (True, False)   # special: symbol 0 is DL
    assert board.tdd_gate(7, 13) == (False, True)  # special: symbol 13 is UL
    assert board.tdd_gate(7, 7) == (False, False)  # special: guard symbol
    assert len(board.tdd_symbol_map()) == 10


def test_start_blocks_without_plan():
    board = NrLowPhyBoard(CONTRACT)
    with patch("board.load_overlay") as load, patch("board.start_converter") as start:
        try:
            board.start()
        except RuntimeError as e:
            assert "board_plan" in str(e)
        else:
            raise AssertionError("start must refuse without an explicit physical plan")
        load.assert_not_called()
        start.assert_not_called()


def synthetic_plan(directory):
    # Argument plumbing only: these numbers do not certify a physical RF plan.
    plan = {"format": "siderix-nr-board-plan-v1", "board": "rfsoc4x2",
            "clocks": {"lmk_freq_mhz": 123.0, "lmx_freq_mhz": 456.0},
            "rfdc": {"dl_converter_ports": ["DAC_A", "DAC_B"],
                     "ul_converter_ports": ["ADC_A", "ADC_B"],
                     "dac_nco_hz": 2_450_000_000, "adc_nco_hz": 3_500_000_000}}
    path = Path(directory) / "plan.json"
    path.write_text(json.dumps(plan))
    return path


def test_antenna_mapping_cannot_truncate():
    with TemporaryDirectory() as directory:
        contract = json.loads(CONTRACT.read_text())
        contract["carrier"]["nof_antennas_dl"] = 4
        path = Path(directory) / "carrier.json"
        path.write_text(json.dumps(contract))
        with patch("board.load_overlay") as load, patch("board.start_converter") as start:
            try:
                NrLowPhyBoard(path, board_plan=synthetic_plan(directory))
            except AssertionError as e:
                assert "antenna mapping count" in str(e)
            else:
                raise AssertionError("four requested antennas cannot silently map to two DACs")
            load.assert_not_called()
            start.assert_not_called()


def test_start_preserves_clock_and_direction_arguments():
    with TemporaryDirectory() as directory:
        bitstream = Path(directory) / "test.bit"
        board = NrLowPhyBoard(CONTRACT, board_plan=synthetic_plan(directory), bitstream=bitstream)
        with patch("board.load_overlay") as load, patch("board.start_converter") as start:
            try:
                board.start()
            except RuntimeError as e:
                assert "bitstream" in str(e)
            else:
                raise AssertionError("start must refuse without a bitstream")
            load.assert_not_called()
            start.assert_not_called()
            bitstream.touch()
            board.start()
            load.assert_called_once_with(bitstream, lmk_freq=123.0, lmx_freq=456.0)
        frequencies = [(call.args[1]["kind"], call.kwargs["frequency_mhz"])
                       for call in start.call_args_list]
        assert frequencies == [
            ("dac", 2450.0), ("dac", 2450.0), ("adc", -3500.0), ("adc", -3500.0)
        ]


def main():
    tests = [v for k, v in sorted(globals().items()) if k.startswith("test_")]
    for t in tests:
        t()
        print(f"ok {t.__name__}")
    print(f"OK: {len(tests)} deploy checks")


if __name__ == "__main__":
    main()
