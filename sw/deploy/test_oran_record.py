# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Full-radio RX records are byte exact, including unaligned payload lengths."""
import pytest
from oran_record import RX_RECORD_BYTES, RX_RECORD_ALIGNMENT, rx_payload


def record(payload):
    return len(payload).to_bytes(2,'little')+bytes(RX_RECORD_BYTES-2)+payload


def test_exact_header_and_payload_for_every_byte_alignment():
    assert (RX_RECORD_BYTES,RX_RECORD_ALIGNMENT)==(16,1)
    for length in (*range(1,65),78):
        payload=bytes(range(length));packet=record(payload)
        assert rx_payload(packet,1500)==payload
        for bad in (packet[:15],packet[:-1],packet+b'\0',packet+b'\0\0'):
            with pytest.raises(AssertionError):rx_payload(bad,1500)
        with pytest.raises(AssertionError,match='capacity'):rx_payload(packet,length-1)
