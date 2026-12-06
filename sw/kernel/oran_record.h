// SPDX-License-Identifier: GPL-2.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// O-RAN RX metadata envelope ABI (matches rtl/transport/oran_rx_metadata.v and sw/deploy/oran_record.py).
#ifndef SIDERIX_ORAN_RECORD_H
#define SIDERIX_ORAN_RECORD_H
#define ORAN_RX_RECORD_WORDS 4U
#define ORAN_RX_RECORD_BYTES 16U
#define ORAN_RX_RECORD_ALIGNMENT 1U
#define ORAN_RX_LENGTH_MASK 0xffffU
#define ORAN_RX_TIMESTAMP_VALID 0x10000U
#define ORAN_RX_CPLANE 0x20000U

/* Exact completed DMA bytes, never a length inferred from an old buffer. */
static inline unsigned int oran_record_octets(const unsigned char *record,
                                            unsigned int received,
                                            unsigned int maximum)
{
    unsigned int bytes;
    if (received < ORAN_RX_RECORD_BYTES)
        return 0;
    bytes = (record[0] | ((unsigned int)record[1] << 8)) & ORAN_RX_LENGTH_MASK;
    return bytes <= maximum && received == ((ORAN_RX_RECORD_BYTES + bytes +
        ORAN_RX_RECORD_ALIGNMENT - 1) & ~(ORAN_RX_RECORD_ALIGNMENT - 1)) ? bytes : 0;
}
#define ORAN_GPS_TAI_OFFSET_SECONDS 0x12d53d93U
#define ORAN_PHC_ID 0x50484331U
#define ORAN_PHC_REG_ID 0x00000000U
#define ORAN_PHC_REG_CLOCK_HZ 0x00000004U
#define ORAN_PHC_REG_CDC_LOCK 0x00000008U
#define ORAN_PHC_REG_TIME_FNS 0x00000010U
#define ORAN_PHC_REG_TIME_NS 0x00000014U
#define ORAN_PHC_REG_TIME_SEC_L 0x00000018U
#define ORAN_PHC_REG_TIME_SEC_H 0x0000001cU
#define ORAN_PHC_REG_SET_FNS 0x00000020U
#define ORAN_PHC_REG_SET_NS 0x00000024U
#define ORAN_PHC_REG_SET_SEC_L 0x00000028U
#define ORAN_PHC_REG_SET_SEC_H 0x0000002cU
#define ORAN_PHC_REG_PERIOD_FNS 0x00000030U
#define ORAN_PHC_REG_PERIOD_NS 0x00000034U
#define ORAN_PHC_REG_ADJ_FNS 0x00000040U
#define ORAN_PHC_REG_ADJ_NS 0x00000044U
#define ORAN_PHC_REG_ADJ_COUNT 0x00000048U
#define ORAN_PHC_REG_ADJ_ACTIVE 0x0000004cU
#define ORAN_PHC_REG_EXTTS_STATUS 0x00000050U
#define ORAN_PHC_REG_EXTTS_FNS 0x00000054U
#define ORAN_PHC_REG_EXTTS_NS 0x00000058U
#define ORAN_PHC_REG_EXTTS_SEC_L 0x0000005cU
#define ORAN_PHC_REG_EXTTS_SEC_H 0x00000060U
#define ORAN_PHC_REG_TXTS_STATUS 0x00000070U
#define ORAN_PHC_REG_TXTS_ID 0x00000074U
#define ORAN_PHC_REG_TXTS_FNS 0x00000078U
#define ORAN_PHC_REG_TXTS_NS 0x0000007cU
#define ORAN_PHC_REG_TXTS_SEC_L 0x00000080U
#define ORAN_PHC_REG_TXTS_SEC_H 0x00000084U
#define ORAN_PHC_REG_IRQ_STATUS 0x00000090U
#define ORAN_PHC_REG_IRQ_ENABLE 0x00000094U
#define ORAN_PHC_CDC_RX_LOCKED_LSB 0x00000000U
#define ORAN_PHC_CDC_RX_LOCKED_MASK 0x00000001U
#define ORAN_PHC_CDC_TX_LOCKED_LSB 0x00000001U
#define ORAN_PHC_CDC_TX_LOCKED_MASK 0x00000002U
#define ORAN_PHC_ADJ_ACTIVE_LSB 0x00000000U
#define ORAN_PHC_ADJ_ACTIVE_MASK 0x00000001U
#define ORAN_PHC_EXTTS_COUNT_LSB 0x00000000U
#define ORAN_PHC_EXTTS_COUNT_MASK 0x000000ffU
#define ORAN_PHC_EXTTS_OVERFLOW_LSB 0x0000001fU
#define ORAN_PHC_EXTTS_OVERFLOW_MASK 0x80000000U
#define ORAN_PHC_TXTS_COUNT_LSB 0x00000000U
#define ORAN_PHC_TXTS_COUNT_MASK 0x000000ffU
#define ORAN_PHC_TXTS_ERROR_LSB 0x0000001eU
#define ORAN_PHC_TXTS_ERROR_MASK 0x40000000U
#define ORAN_PHC_TXTS_OVERFLOW_LSB 0x0000001fU
#define ORAN_PHC_TXTS_OVERFLOW_MASK 0x80000000U
#define ORAN_PHC_TXTS_ID_MSGTYPE_LSB 0x00000018U
#define ORAN_PHC_TXTS_ID_MSGTYPE_MASK 0x0f000000U
#define ORAN_PHC_TXTS_ID_DOMAIN_LSB 0x00000010U
#define ORAN_PHC_TXTS_ID_DOMAIN_MASK 0x00ff0000U
#define ORAN_PHC_TXTS_ID_SEQID_LSB 0x00000000U
#define ORAN_PHC_TXTS_ID_SEQID_MASK 0x0000ffffU
#define ORAN_PHC_IRQ_TXTS_LSB 0x00000000U
#define ORAN_PHC_IRQ_TXTS_MASK 0x00000001U
#define ORAN_PHC_IRQ_EXTTS_LSB 0x00000001U
#define ORAN_PHC_IRQ_EXTTS_MASK 0x00000002U

/* oran_rx_metadata writes W1 = ToD[31:0] (FNS and low NS),
 * W2 = ToD[63:32] (high NS and low seconds), W3 = ToD[95:64] (high seconds).
 * DMA octets are little endian; access is safe for unaligned records. */
static inline void oran_record_timestamp(const unsigned char *record,
                                        unsigned long long *sec48,
                                        unsigned int *ns, unsigned short *fns)
{
    unsigned int words[3], i;
    for (i = 0; i < 3; ++i) {
        const unsigned char *p = record + 4 * (i + 1);
        words[i] = p[0] | ((unsigned int)p[1] << 8) |
                   ((unsigned int)p[2] << 16) | ((unsigned int)p[3] << 24);
    }
    *fns = words[0] & 0xffffU;
    *ns = (words[0] >> 16) | (words[1] << 16);
    *sec48 = (words[1] >> 16) | ((unsigned long long)words[2] << 16);
}
#endif
