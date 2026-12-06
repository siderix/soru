#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Read clock counts per PHC second. This never adjusts a clock or fabricates lock."""
from fractions import Fraction


def read_channel(mmio, index):
    """Retry across snapshot changes; AXI has no read-side state or FIFO pop."""
    base = 64 * (index + 1)
    for _ in range(10):
        periods = mmio.read(base)
        words = [mmio.read(base + 4*i) for i in range(1, 12)]
        if periods == mmio.read(base):
            flags, *rest = words
            values = [rest[i] | rest[i+1] << 32 for i in range(0, 8, 2)]
            return dict(zip(("periods", "flags", "last", "minimum", "maximum", "total", "hz", "age"),
                            (periods, flags, *values, rest[8], rest[9])))
    raise RuntimeError("counter snapshot changes faster than software can read it")


def measurement(sample, ps_hz):
    assert ps_hz > 0
    if sample["hz"] == 0:
        return {"status": "NOT_PRESENT"}
    if not sample["flags"] & 1 or not sample["periods"]:
        return {"status": "WAITING_FOR_TWO_PHC_SECONDS"}
    if sample["flags"] & 2:
        return {"status": "SNAPSHOT_OVERRUN"}
    # Three nominal seconds is an observation threshold, not a clock lock test.
    # !HEURISTIC!: allow host polling and CDC latency before declaring stale.
    if sample["age"] >= 3 * ps_hz:
        return {"status": "STALE_CLOCK_OR_REFERENCE"}
    nominal = sample["hz"] * sample["periods"]
    return {"status": "MEASURED", "ppb": Fraction((sample["total"]-nominal)*10**9, nominal),
            "quantization_ppb": Fraction(10**9, nominal),
            "last_error_cycles": sample["last"]-sample["hz"],
            "min_error_cycles": sample["minimum"]-sample["hz"],
            "max_error_cycles": sample["maximum"]-sample["hz"],
            "jitter_pp_cycles": sample["maximum"]-sample["minimum"]}


def lmk_status(read):
    """TI SNAS605AS tables81/82/85. `read` must be a qualified SPI reader.

    PLL2 readback is valid only when an LD mux selects PLL2 DLD. Never turn
    an unwired MISO (all-zero or all-one) into a plausible unlocked status.
    """
    if (read(3), read(4)) != (6, 0xd0):
        raise RuntimeError("LMK04828 identity readback failed; SPI wiring/mux is unqualified")
    pll1, pll2, holdover = read(0x182), read(0x183), read(0x188)
    mux_valid = any((read(address) >> 3) & 31 == 2 for address in (0x15f, 0x16e))
    return {"pll1_locked": bool(pll1 & 2),
            "pll2_locked": bool(pll2 & 2) if mux_valid else None,
            "pll1_lock_lost": bool(pll1 & 4), "pll2_lock_lost": bool(pll2 & 4),
            "holdover": bool(holdover & 16)}
