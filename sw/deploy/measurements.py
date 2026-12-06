# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""DMA framing and grid-domain measurements; samples-to-grid stays on FPGA."""
import numpy as np


def decode_batch(words, active, symbols, grid_subcarriers, transmit=False):
    words = np.asarray(words, dtype="<u4")
    end, records = len(words), []
    for ordinal in reversed(range(active * symbols)):
        assert end >= 6
        status = words[end - 6:end].view("<i4")
        assert status[0] == ordinal % active and status[1] >= 0
        count = grid_subcarriers if not transmit and status[1] else 0
        start = end - 6 - count
        assert start >= 0
        lanes = words[start:end - 6].view("<i2").reshape(-1, 2)
        grid = lanes[:, 0].astype(float) + 1j * lanes[:, 1]
        records.append((status, grid))
        end = start
    assert end == 0, "DMA batch has unaccounted words"
    return reversed(records)


def grid_evm(received, references):
    """Fit each transmitter's common gain and delay on its assigned PRBs."""
    error, power = 0.0, 0.0
    for reference in references:
        assert len(reference) == len(received)
        occupied = abs(reference) > 0
        adjacent = occupied[1:] & occupied[:-1]
        channel = received * reference.conj()
        slope = np.angle(np.sum((channel[1:] * channel[:-1].conj())[adjacent]))
        bins = np.flatnonzero(occupied)
        residual = np.unwrap(np.angle(channel[occupied] * np.exp(-1j * slope * bins)))
        centered = bins - bins.mean()
        slope += np.dot(centered, residual - residual.mean()) / np.dot(centered, centered)
        expected = reference[occupied] * np.exp(1j * slope * bins)
        samples = received[occupied]
        gain = np.vdot(expected, samples) / np.vdot(expected, expected)
        error += float(np.vdot(samples - gain * expected, samples - gain * expected).real)
        power += float(np.vdot(samples, samples).real)
    return np.sqrt(error / power) if power else None
