# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Board-helper preparation for one normalized NR carrier, not a Foundry BdGraph.

Carrier/TDD facts come from the same artifact as the Rust kernels and RU daemon.
An explicit board plan supplies clocks, NCOs and complete antenna mappings;
converter identities remain in the shared Foundry board descriptor. No physical
plan is generated or selected by this helper.
"""
import json
from pathlib import Path

from tdd import TddSchedule

try:  # the converter helpers live in the Foundry host template on the board
    from siderix_rfdc import load_overlay, start_converter
except ImportError:  # off-board (tests, config validation) they are stubbed
    load_overlay = start_converter = None


class NrLowPhyBoard:
    """Validates an explicit RFDC plan and describes one carrier's TDD schedule."""

    def __init__(self, contract_path, *, board_plan=None, bitstream=None):
        contract = json.loads(Path(contract_path).read_text())
        assert contract["format"] == "siderix-nr-carrier-v1"
        self.carrier = contract["carrier"]
        self.schedule = TddSchedule(contract["tdd"], self.carrier["scs_khz"])
        self.plan = json.loads(Path(board_plan).read_text()) if board_plan else None
        self.ports = []
        if self.plan is not None:
            assert self.plan["format"] == "siderix-nr-board-plan-v1"
            assert self.plan["board"] == "rfsoc4x2"
            self.rfdc, self.clocks = self.plan["rfdc"], self.plan["clocks"]
            # Complete the input checks before any overlay/clock/converter write.
            for key in ("lmk_freq_mhz", "lmx_freq_mhz"):
                assert self.clocks[key] > 0
            board = _board_descriptor()
            for direction, role in (("dl", "dac"), ("ul", "adc")):
                names = self.rfdc[f"{direction}_converter_ports"]
                assert len(names) == self.carrier[f"nof_antennas_{direction}"], "antenna mapping count"
                assert len(set(names)) == len(names), "duplicate antenna mapping"
                nco_mhz = self.rfdc[f"{role}_nco_hz"] / 1e6
                for name in names:
                    port = board["rfdc_ports"][name]
                    assert port["kind"] == role, "converter direction mismatch"
                    self.ports.append((name, port, nco_mhz if role == "dac" else -nco_mhz))
        self.bitstream = Path(bitstream) if bitstream else None
        self.overlay = None
        self.converters = {}

    # --- converter plane -------------------------------------------------

    @property
    def bitstream_ready(self):
        return self.bitstream is not None and self.bitstream.exists()

    def start(self):
        """Load the supplied bitstream and apply the explicit board plan."""
        if self.plan is None:
            raise RuntimeError("an explicit board_plan is required before hardware writes")
        if load_overlay is None:
            raise RuntimeError("siderix_rfdc is only available on the PYNQ image")
        if not self.bitstream_ready:
            raise RuntimeError("low-PHY bitstream is required before converter start")
        self.overlay = load_overlay(
            self.bitstream,
            lmk_freq=self.clocks["lmk_freq_mhz"],
            lmx_freq=self.clocks["lmx_freq_mhz"])
        for name, port, frequency in self.ports:
            self.converters[name] = start_converter(
                self.overlay.rfdc, port, frequency_mhz=frequency)
        return self.converters

    # --- TDD switching ---------------------------------------------------

    def tdd_gate(self, slot, symbol):
        """The (dac_enable, adc_enable) the fabric must apply this OFDM symbol.

        No current fabric connection consumes this value. A future adapter must
        apply it so DL symbols drive the DAC, UL symbols enable the ADC, and
        guard symbols drive neither.
        """
        return (self.schedule.dac_active(slot, symbol),
                self.schedule.adc_active(slot, symbol))

    def tdd_symbol_map(self):
        """The full period as a list of per-slot symbol-direction strings, the
        artifact the PS hands the fabric to run the switch autonomously."""
        return [self.schedule.symbol_directions(s)
                for s in range(self.schedule.period_slots)]

    def describe(self):
        return {
            "carrier_center_mhz": self.carrier["center_freq_hz"] / 1e6,
            "baseband_msps": self.carrier["sample_rate_hz"] / 1e6,
            "board_plan_supplied": self.plan is not None,
            "converter_ports": [name for name, _, _ in self.ports],
            "tdd": self.schedule.summary(),
            "bitstream_ready": self.bitstream_ready,
        }


def _board_descriptor():
    """The RFSoC 4x2 rfdc_ports map, read from the Foundry board descriptor so
    the converter tile/block indices are not duplicated here."""
    text = (Path(__file__).resolve().parent / "host_radio/rfsoc4x2.toml").read_text()
    try:
        import tomllib
        return tomllib.loads(text)
    except ModuleNotFoundError:
        import tomli
        return tomli.loads(text)
