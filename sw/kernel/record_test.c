// SPDX-License-Identifier: GPL-2.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// The actual generated DMA record decoder: no kernel, DMA or fake netdev.
#include <assert.h>
#include <stdio.h>
#include "oran_record.h"
int main(void)
{
    unsigned char record[ORAN_RX_RECORD_BYTES + 64] = {14, 0, 3, 0};
    assert(oran_record_octets(record, ORAN_RX_RECORD_BYTES + 14, 64) == 14);
    assert(!oran_record_octets(record, ORAN_RX_RECORD_BYTES - 1, 64));
    assert(!oran_record_octets(record, ORAN_RX_RECORD_BYTES + 13, 64));
    assert(!oran_record_octets(record, ORAN_RX_RECORD_BYTES + 15, 64));
    assert(!oran_record_octets(record, ORAN_RX_RECORD_BYTES + 16, 13));
    assert(!oran_record_octets(record, ORAN_RX_RECORD_BYTES + 16, 64));
    /* Actual captured PTP Announce: 78 octets, 94-byte completed DMA. */
    record[0] = 78;
    assert(oran_record_octets(record, 94, 1500) == 78);
    assert(!oran_record_octets(record, 93, 1500));
    assert(!oran_record_octets(record, 95, 1500));
    assert(!oran_record_octets(record, 96, 1500));
    record[0] = 64;
    assert(oran_record_octets(record, sizeof(record), 64) == 64);
    record[1] = 1;
    assert(!oran_record_octets(record, sizeof(record), 64));
    /* W1=0xcdef5678, W2=0x9abc89ab, W3=0x12345678: exercise all 96 bits. */
    const unsigned char timestamp[] = {0x78, 0x56, 0xef, 0xcd, 0xab, 0x89, 0xbc, 0x9a,
                                      0x78, 0x56, 0x34, 0x12};
    for (unsigned int i = 0; i < sizeof(timestamp); ++i)
        record[i + 4] = timestamp[i];
    unsigned long long sec48;
    unsigned int ns;
    unsigned short fns;
    oran_record_timestamp(record, &sec48, &ns, &fns);
    assert(sec48 == 0x123456789abcULL && ns == 0x89abcdefU && fns == 0x5678U);
    puts("PASS generated optical DMA record decoder");
    return 0;
}
