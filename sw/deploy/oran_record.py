# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# O-RAN RX metadata envelope ABI (matches rtl/transport/oran_rx_metadata.v and sw/kernel/oran_record.h).
RX_RECORD_BYTES = 16
RX_RECORD_ALIGNMENT = 1
RX_LENGTH_WORD = 0
RX_TIMESTAMP_WORD = 1
RX_TIMESTAMP_VALID = 65536
L2_HEADER_BYTES = 18
RADIO_HEADER_OFFSET = 26
VLAN_TAG_BYTES = 4
ETH_MIN_FRAME_BYTES = 60
ETH_WIRE_OVERHEAD_BYTES = 24
L2_MTU_UL_OVERHEAD_BYTES = 22
DU_DL_PRB_OVERHEAD_BYTES = 36
SYMBOLS_PER_SLOT = 14
PARSER_FRAME_STEPS = 5
PAYLOAD_FRAME_STEPS = 4
PRB_WORD_BYTES = 8
PAYLOAD_FRAME_RECORDS = 3
PAYLOAD_PRB_RECORDS = 1
PRB_GROUPS = 3
# Placement latency, indexed by store II, in the range of the Rust u32.
DL_EDGE_LATENCY_BY_STORE_II = range(56, 4294967296, 4)

def rx_payload(record, maximum):
    """Read one completed full-radio DMA record; never trim or infer padding."""
    assert len(record) >= RX_RECORD_BYTES, 'truncated RX header'
    octets = int.from_bytes(record[RX_LENGTH_WORD*4:RX_LENGTH_WORD*4+2], 'little')
    assert octets <= maximum, 'RX payload exceeds capacity'
    assert len(record) == RX_RECORD_BYTES + octets, 'RX record has truncated or extra bytes'
    return record[RX_RECORD_BYTES:]

# nr_oru IP: fixed-stride grants/status records; configuration applies in stream order.
IP_RECORD_WORDS = 8
IP_CLOCK_HZ = 245760000
IP_GLOBAL_ENDPOINT = 15
IP_UNASSOCIATED_EAXC = 65535
IP_UPLANE_HEADER_BYTES = 36
IP_UPLANE_SECTION_HEADER_BYTES = 6
IP_MAX_PRB_BYTES = 48
IP_COMMAND_DL = 1
IP_COMMAND_UL = 2
IP_COMMAND_PRACH = 3
IP_COMMAND_ADDRESSES = 4
IP_COMMAND_ENDPOINT = 5
IP_COMMAND_WINDOWS = 6
IP_COMMAND_CONTROL = 7
IP_COMMAND_CARRIER = 9
IP_COMMAND_CPLANE_WINDOWS = 10
IP_COMMAND_PHASE_LUT = 11
IP_STATUS_COUNTER = 1
IP_STATUS_DAC_UNDERFLOW = 2
IP_STATUS_ADC_OVERRUN = 3
IP_STATUS_LATE_DL_SYMBOL = 4
IP_STATUS_TIME_INVALID = 5
IP_STATUS_DISARMED_PENDING = 6
IP_STATUS_CONFIG_ACK = 7
IP_STATUS_LATE_UL_SYMBOL = 8
IP_COUNTER_UPLANE_DL = 0
IP_COUNTER_UL_UPLANE_SENT = 1
IP_COUNTER_DROPPED_INVALID = 2
IP_COUNTER_DROPPED_EAXC = 3
IP_COUNTER_DROPPED_SECTION = 4
IP_COUNTER_DROPPED_SYMBOL = 5
IP_COUNTER_DROPPED_CAPACITY = 6
IP_COUNTER_SEQ_GAPS = 7
IP_COUNTER_RX_EARLY = 8
IP_COUNTER_RX_ON_TIME = 9
IP_COUNTER_RX_LATE = 10
IP_COUNTER_RX_TOTAL = 11
IP_COUNTER_TX_TOTAL = 12
IP_COUNTER_DROPPED_FAULTS = 13
IP_COUNTER_RX_EARLY_C = 14
IP_COUNTER_RX_ON_TIME_C = 15
IP_COUNTER_RX_LATE_C = 16
IP_COUNTER_SEQ_GAPS_C = 17
IP_COUNTER_CPLANE_DL = 18
IP_COUNTER_CPLANE_UL = 19
IP_COUNTER_CPLANE_PRACH = 20
IP_COUNTER_CPLANE_IDLE = 21
# dynamic format bit from the shared codec table
IP_COMPRESSION_FORMAT_0_16 = 1
# dynamic format bit from the shared codec table
IP_COMPRESSION_FORMAT_1_9 = 2
# dynamic format bit from the shared codec table
IP_COMPRESSION_FORMAT_1_14 = 4
# CONF v17.00 3.2.3.3.1.2: three disjoint compression-test sections
IP_MAX_SECTIONS_PER_SYMBOL = 3
# per-endpoint grant storage: max_sections_per_symbol x normal-CP symbols
IP_MAX_SECTIONS_PER_SLOT = 42
# !HEURISTIC!: two RE masks per section id bound the daemon's expansion
IP_MAX_CONTROL_SECTIONS_PER_DATA_SECTION = 2
# !HEURISTIC!: declared codec capability; bit positions are IQ widths
IP_SUPPORTED_NONE_WIDTHS = 65536
# !HEURISTIC!: declared codec capability; bit positions are IQ widths
IP_SUPPORTED_BFP_WIDTHS = 16896
# bit positions are O-RAN method ids: none and BFP
IP_SUPPORTED_COMPRESSION_METHODS = 3
# bit 0 dynamic, bit 1 static udCompHdr
IP_SUPPORTED_COMPRESSION_MODES = 3
# type 0 ignored; types 1 and 3 terminated and expanded in PL
IP_SUPPORTED_SECTION_TYPES = 11
# no section extensions
IP_SUPPORTED_SECTION_EXTENSIONS = 0
# DL supports every-other-PRB placement
IP_SUPPORTED_RB = 1
# DL honors the C-plane resource element mask
IP_SUPPORTED_RE_MASK = 1
# bit positions index PRACH_FORMATS
IP_SUPPORTED_PRACH_FORMATS = 511
IP_PRACH_FORMAT_A1 = 0
IP_PRACH_FORMAT_A2 = 1
IP_PRACH_FORMAT_A3 = 2
IP_PRACH_FORMAT_B1 = 3
IP_PRACH_FORMAT_B2 = 4
IP_PRACH_FORMAT_B3 = 5
IP_PRACH_FORMAT_B4 = 6
IP_PRACH_FORMAT_C0 = 7
IP_PRACH_FORMAT_C2 = 8
# W0 bits 3:0: command or status kind; 0 is invalid
IP_RECORD_KIND = (0, 0, 4)
# tx0=0, tx1=1, rx0=2, rx1=3, prach0=4, prach1=5
IP_GRANT_ENDPOINT = (0, 4, 4)
# O-RAN filter index
IP_GRANT_FILTER_INDEX = (0, 8, 4)
# symbol within slot
IP_GRANT_SYMBOL_ID = (0, 12, 6)
# slot within subframe
IP_GRANT_SLOT_ID = (0, 18, 6)
# subframe within frame
IP_GRANT_SUBFRAME_ID = (0, 24, 4)
# 0 contiguous PRBs, 1 every other PRB
IP_GRANT_RB = (0, 28, 1)
# 1 uses configured endpoint compression; 0 uses grant compression
IP_GRANT_STATIC_FORMAT = (0, 30, 1)
# O-RAN frame id modulo 256
IP_GRANT_FRAME_ID = (1, 0, 8)
# O-RAN section id
IP_GRANT_SECTION_ID = (1, 8, 12)
# resource element mask within PRB
IP_GRANT_RE_MASK = (1, 20, 12)
# first PRB index
IP_GRANT_START_PRB = (2, 0, 10)
# number of PRBs
IP_GRANT_NUM_PRB = (2, 10, 10)
# IQ bits per component; 0 means 16
IP_GRANT_UD_IQ_WIDTH = (2, 20, 4)
# O-RAN compression method; none=0, BFP=1
IP_GRANT_UD_COMP_METH = (2, 24, 4)
# GPS seconds at air time
IP_GRANT_TRIGGER_SECONDS = (3, 0, 32)
# clock cycles within GPS second; less than 245760000
IP_GRANT_TRIGGER_CYCLES = (4, 0, 32)
# cyclic prefix length in baseband samples
IP_GRANT_CP_LENGTH = (5, 0, 16)
# first transform bin for one PRACH repetition
IP_GRANT_PRACH_FIRST_BIN = (5, 16, 16)
# signed Q14 real phase; 0 for PRACH
IP_GRANT_PHASE_RE = (6, 0, 16)
# signed Q14 imaginary phase; 0 for PRACH
IP_GRANT_PHASE_IM = (6, 16, 16)
# low 32 bits of 48-bit RU MAC; first octet is MAC bits 47:40
IP_ADDRESSES_RU_MAC_LOW = (1, 0, 32)
# high 16 bits of RU MAC
IP_ADDRESSES_RU_MAC_HIGH = (2, 0, 16)
# low 32 bits of 48-bit DU MAC; first octet is MAC bits 47:40
IP_ADDRESSES_DU_MAC_LOW = (3, 0, 32)
# high 16 bits of DU MAC
IP_ADDRESSES_DU_MAC_HIGH = (4, 0, 16)
# U-plane VLAN id
IP_ADDRESSES_VLAN_ID = (5, 0, 12)
# U-plane VLAN priority code point
IP_ADDRESSES_VLAN_PCP = (5, 12, 3)
# endpoint number 0 through 5
IP_ENDPOINT_ENDPOINT = (1, 0, 4)
# eAxC id
IP_ENDPOINT_EAXC_ID = (1, 4, 16)
# static IQ bits per component; 0 means 16
IP_ENDPOINT_UD_IQ_WIDTH = (1, 20, 4)
# static compression method; none=0, BFP=1
IP_ENDPOINT_UD_COMP_METH = (1, 24, 4)
# 1 uses configured endpoint compression; 0 uses dynamic udCompHdr
IP_ENDPOINT_STATIC_FORMAT = (1, 28, 1)
# 0 active endpoint; 1 configured inactive endpoint (PM counted, no grants)
IP_ENDPOINT_DISABLED = (1, 29, 1)
# maximum UL/PRACH radio-application message bytes: M-plane l2-mtu minus the untagged Ethernet and full eCPRI IQ-data headers
IP_ENDPOINT_UL_MAX_PAYLOAD_BYTES = (2, 0, 32)
# CC from air time to RX observation slot; defaults to 0
IP_ENDPOINT_RX_BOUNDARY_DELAY = (3, 0, 32)
# CC from TX observation slot to air time; defaults to 0
IP_ENDPOINT_TX_BOUNDARY_ADVANCE = (4, 0, 32)
# dynamic codec-table mask; 0 means all advertised formats (YANG empty list)
IP_ENDPOINT_DYNAMIC_FORMATS = (5, 0, 3)
# active carrier PRBs; 0 selects the built grid capacity
IP_ENDPOINT_CARRIER_PRBS = (6, 0, 9)
# endpoint number 0 through 5
IP_WINDOWS_ENDPOINT = (1, 0, 4)
# 245.76 MHz cycles before DL air time; windows_us.t2a_min_up
IP_WINDOWS_T2A_MIN_UP = (2, 0, 32)
# 245.76 MHz cycles before DL air time; windows_us.t2a_max_up
IP_WINDOWS_T2A_MAX_UP = (3, 0, 32)
# 245.76 MHz cycles after UL/PRACH air time; windows_us.ta3_min
IP_WINDOWS_TA3_MIN = (4, 0, 32)
# 245.76 MHz cycles after UL/PRACH air time; windows_us.ta3_max
IP_WINDOWS_TA3_MAX = (5, 0, 32)
# 245.76 MHz cycles before DL air time at completion deadline; deployment endpoint preparation_us
IP_WINDOWS_DL_PREPARATION_LEAD = (6, 0, 32)
# enable; effective immediately at this input record
IP_CONTROL_ENABLE = (1, 0, 1)
# carrier activation; work is armed only when enable and carrier_active are 1
IP_CONTROL_CARRIER_ACTIVE = (1, 1, 1)
# 1 emits every counter record, then this record's acknowledgment
IP_CONTROL_SNAPSHOT = (1, 2, 1)
# runtime carrier PRB count (e.g. 51/106/273 for 20/40/100 MHz)
IP_CARRIER_NUM_RB = (1, 0, 10)
# runtime log2(fft_size): 10=1024, 11=2048, 12=4096
IP_CARRIER_FFT_LOG2 = (1, 10, 4)
# runtime 3GPP numerology mu: 0=15kHz, 1=30kHz, 2=60kHz
IP_CARRIER_NUMEROLOGY = (1, 14, 3)
# CUS Table 7.5.2.13-3 PRACH SCS code matching carrier sample rate
IP_CARRIER_PRACH_SCS_CODE = (1, 17, 4)
# maximum PRBs per PRACH section (12 for short formats)
IP_CARRIER_PRACH_MAX_PRBS = (1, 21, 8)
# 0 strict CUS v22 UL rb=0; 1 opt-in UL rb=1 compatibility
IP_CARRIER_ALLOW_UL_RB1 = (1, 29, 1)
# long cyclic prefix length in baseband samples (sym 0 and 7<<mu)
IP_CARRIER_CP_LONG_SAMPLES = (2, 0, 16)
# normal cyclic prefix length in baseband samples
IP_CARRIER_CP_NORMAL_SAMPLES = (2, 16, 16)
# normal-CP symbol duration in 245.76 MHz clocks
IP_CARRIER_SYMBOL_CLOCKS = (3, 0, 16)
# long-CP extra clocks at half-subframe boundaries (128 for normal CP)
IP_CARRIER_EXTRA_CP_CLOCKS = (3, 16, 16)
# N_TA,offset uplink timing advance in 245.76 MHz clocks
IP_CARRIER_UL_ADVANCE_CLOCKS = (4, 0, 32)
# PRACH useful repetition duration in 245.76 MHz clocks
IP_CARRIER_PRACH_REP_CLOCKS = (5, 0, 32)
# 245.76 MHz cycles before DL air time; windows_us.t2a_min_cp_dl
IP_CPLANE_WINDOWS_T2A_MIN_CP_DL = (1, 0, 32)
# 245.76 MHz cycles before DL air time; windows_us.t2a_max_cp_dl
IP_CPLANE_WINDOWS_T2A_MAX_CP_DL = (2, 0, 32)
# 245.76 MHz cycles before UL air time; windows_us.t2a_min_cp_ul
IP_CPLANE_WINDOWS_T2A_MIN_CP_UL = (3, 0, 32)
# 245.76 MHz cycles before UL air time; windows_us.t2a_max_cp_ul
IP_CPLANE_WINDOWS_T2A_MAX_CP_UL = (4, 0, 32)
# bounded late C-plane service margin in 245.76 MHz cycles
IP_CPLANE_WINDOWS_CP_LATE_MARGIN = (5, 0, 32)
# D1 DL grant lookahead pacing lead in 245.76 MHz cycles; 0 disables hold
IP_CPLANE_WINDOWS_D1_PACING_LEAD = (6, 0, 32)
# DL preparation deadline before air in 245.76 MHz cycles for D1 expiration
IP_CPLANE_WINDOWS_DL_PREPARATION_LEAD = (7, 0, 32)
# 0=TX downlink phase LUT, 1=RX uplink phase LUT
IP_PHASE_LUT_DIRECTION = (0, 4, 1)
# first symbol-in-subframe index (0..27 for 30 kHz)
IP_PHASE_LUT_BASE_INDEX = (0, 5, 6)
# valid packed Q1.14 entries in words 1..7 (1..7)
IP_PHASE_LUT_COUNT = (0, 11, 3)
# packed Q1.14 (re[15:0] | im[31:16]) for base_index + 0
IP_PHASE_LUT_ENTRY0 = (1, 0, 32)
# packed Q1.14 (re[15:0] | im[31:16]) for base_index + 1
IP_PHASE_LUT_ENTRY1 = (2, 0, 32)
# packed Q1.14 (re[15:0] | im[31:16]) for base_index + 2
IP_PHASE_LUT_ENTRY2 = (3, 0, 32)
# packed Q1.14 (re[15:0] | im[31:16]) for base_index + 3
IP_PHASE_LUT_ENTRY3 = (4, 0, 32)
# packed Q1.14 (re[15:0] | im[31:16]) for base_index + 4
IP_PHASE_LUT_ENTRY4 = (5, 0, 32)
# packed Q1.14 (re[15:0] | im[31:16]) for base_index + 5
IP_PHASE_LUT_ENTRY5 = (6, 0, 32)
# packed Q1.14 (re[15:0] | im[31:16]) for base_index + 6
IP_PHASE_LUT_ENTRY6 = (7, 0, 32)
# endpoint 0 through 5, or 15 for global/unassociated counter
IP_COUNTER_ENDPOINT = (1, 0, 4)
# eAxC id, or 65535 when unassociated
IP_COUNTER_EAXC_ID = (1, 4, 16)
# RuStats counter id
IP_COUNTER_COUNTER_ID = (1, 20, 8)
# low 32 bits of cumulative unsigned 64-bit snapshot since reset
IP_COUNTER_VALUE_LOW = (2, 0, 32)
# high 32 bits of counter snapshot
IP_COUNTER_VALUE_HIGH = (3, 0, 32)
# endpoint 0 through 5, or 15 for global event
IP_FAULT_ENDPOINT = (1, 0, 4)
# eAxC id, or 65535 when unassociated
IP_FAULT_EAXC_ID = (1, 4, 16)
# GPS seconds at fault; 0 when time is invalid
IP_FAULT_SECONDS = (2, 0, 32)
# 245.76 MHz cycles within second at fault; 0 when time is invalid
IP_FAULT_CYCLES = (3, 0, 32)
# late DL symbol id; 0 for faults without symbol identity
IP_FAULT_SYMBOL_ID = (4, 0, 6)
# late DL slot id; 0 for faults without symbol identity
IP_FAULT_SLOT_ID = (4, 6, 6)
# late DL subframe id; 0 for faults without symbol identity
IP_FAULT_SUBFRAME_ID = (4, 12, 4)
# late DL frame id; 0 for faults without symbol identity
IP_FAULT_FRAME_ID = (4, 16, 8)
# applied configuration command kind, 4 through 7
IP_CONFIG_ACK_CONFIG_KIND = (1, 0, 4)
# configured endpoint for endpoint/windows; 15 for global configuration
IP_CONFIG_ACK_ENDPOINT = (1, 4, 4)
# low 32 bits of zero-based input record ordinal since reset, including grants
IP_CONFIG_ACK_ORDINAL_LOW = (2, 0, 32)
# high 32 bits of input record ordinal; acknowledgment means applied
IP_CONFIG_ACK_ORDINAL_HIGH = (3, 0, 32)

def ip_get(words, field):
    word, lsb, width = field
    return (words[word] >> lsb) & ((1 << width) - 1)

def ip_set(words, field, value):
    word, lsb, width = field
    assert value >> width == 0
    words[word] |= value << lsb
