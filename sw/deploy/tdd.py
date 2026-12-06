# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""TDD slot/symbol schedule from the carrier contract. Pure logic, no board access,
so it is unit-tested without PYNQ.

The schedule supplies the board switch and low-PHY direction windows:
which of the `period_slots` slots transmit, which receive, and how the one
special slot splits its 14 OFDM symbols into DL, guard, and UL. It comes from
the shared carrier contract's `tdd` and `carrier.scs_khz`, normalized
from the OCUDU `tdd_ul_dl_cfg`.
"""

SYMBOLS_PER_SLOT = 14


class TddSchedule:
    def __init__(self, tdd_switching, scs_khz):
        self.pattern = tdd_switching["slot_pattern"]
        self.period_slots = int(tdd_switching["period_slots"])
        self.scs_khz = int(scs_khz)
        self.special_dl = int(tdd_switching["special_slot_dl_symbols"])
        self.special_ul = int(tdd_switching["special_slot_ul_symbols"])
        if len(self.pattern) != self.period_slots:
            raise ValueError("slot pattern length does not match the period")
        if self.scs_khz % 15 != 0:
            raise ValueError("SCS must be a multiple of 15 kHz")

    @property
    def slots_per_subframe(self):
        return self.scs_khz // 15

    @property
    def period_ms(self):
        return self.period_slots / self.slots_per_subframe

    def slot_role(self, slot):
        """'D', 'U', or 'S' for the slot at `slot % period_slots`."""
        return self.pattern[slot % self.period_slots]

    def symbol_directions(self, slot):
        """Per-symbol direction of one slot: a list of 14 of 'D'/'U'/'G'.

        A full DL or UL slot is uniform. The special slot leads with
        `special_dl` DL symbols, ends with `special_ul` UL symbols, and guards
        the gap so the RF path has time to turn around.
        """
        role = self.slot_role(slot)
        if role == "D":
            return ["D"] * SYMBOLS_PER_SLOT
        if role == "U":
            return ["U"] * SYMBOLS_PER_SLOT
        guard = SYMBOLS_PER_SLOT - self.special_dl - self.special_ul
        if guard < 0:
            raise ValueError("special slot DL+UL symbols exceed one slot")
        return (["D"] * self.special_dl + ["G"] * guard + ["U"] * self.special_ul)

    def clock_runs(self, geometry):
        """Contiguous direction windows, using Forge's exact NR symbol edges."""
        edges = geometry['symbol_starts_cc']
        per_subframe = self.slots_per_subframe * SYMBOLS_PER_SLOT
        assert len(edges) == per_subframe + 1 and edges[0] == 0
        assert edges[-1] * 1000 == geometry['clock_hz']
        def edge(symbol):
            subframe, index = divmod(symbol, per_subframe)
            return subframe * edges[-1] + edges[index]
        result = {role: [] for role in 'DUG'}
        for slot in range(self.period_slots):
            for symbol, role in enumerate(self.symbol_directions(slot)):
                index = slot * SYMBOLS_PER_SLOT + symbol
                begin, end = edge(index), edge(index + 1)
                if result[role] and result[role][-1][1] == begin:
                    result[role][-1][1] = end
                else:
                    result[role].append([begin, end])
        result['period'] = edge(self.period_slots * SYMBOLS_PER_SLOT)
        return result

    def dac_active(self, slot, symbol):
        """Whether the RF-DAC (downlink) drives on this slot/symbol."""
        return self.symbol_directions(slot)[symbol] == "D"

    def adc_active(self, slot, symbol):
        """Whether the RF-ADC (uplink) captures on this slot/symbol."""
        return self.symbol_directions(slot)[symbol] == "U"

    def summary(self):
        dl = self.pattern.count("D")
        ul = self.pattern.count("U")
        sp = self.pattern.count("S")
        return (f"{self.pattern} | period {self.period_slots} slots "
                f"({self.period_ms:g} ms at {self.scs_khz} kHz), "
                f"{dl} DL + {sp} special + {ul} UL, "
                f"special {self.special_dl}D/{self.special_ul}U")
