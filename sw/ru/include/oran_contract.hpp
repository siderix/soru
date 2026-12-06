// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// O-RAN 8-word control/telemetry FIFO ABI contract (matches rtl/core/ grants/status interface).
//
// The O-RAN fronthaul constants the daemon shares with the fabric
// U-plane engine: eCPRI and U-plane wire fields, compressed-PRB
// geometry, the grant record the daemon writes, and the engine's
// register map. The daemon keeps using the pinned OCUDU codecs for
// serialization; these constants are the fabric contract.
#pragma once
#include <cstddef>
#include <cstdint>
#include <cassert>

namespace nrru::oran {

constexpr uint16_t kEcpriEthertype = 0xaefe;
constexpr uint16_t kVlanTpid = 0x8100;
constexpr uint8_t kEcpriRevision = 1;
constexpr uint8_t kEcpriIqData = 0x00;
constexpr uint8_t kEcpriRtControl = 0x02;
constexpr uint8_t kEcpriLastFragment = 0x80;
constexpr uint8_t kPayloadVersion = 1;
constexpr uint8_t kCompressionBfp = 1;
constexpr uint8_t kDirectionDownlink = 1;
constexpr uint8_t kDirectionUplink = 0;
constexpr unsigned kPrbSamples = 24;
// The fabric's clock expression, emitted unchanged from ip.rs.
constexpr uint64_t timeClocks(uint64_t nanoseconds, uint64_t fraction = 0) {
  constexpr uint64_t numerator = 3, denominator = 800000, fractional_unit = 65536;
  assert(nanoseconds < 1000000000 && fraction < fractional_unit);
  return ((nanoseconds * fractional_unit + fraction) * numerator + denominator / 2) /
denominator;
}
inline int64_t timeOffsetClocks(int64_t ns) {
  int64_t seconds = ns / 1000000000, remainder = ns % 1000000000;
  if (remainder < 0) { --seconds; remainder += 1000000000; }
  return seconds * 245760000 + int64_t(timeClocks(remainder));
}
constexpr unsigned kL2HeaderBytes = 18;
constexpr unsigned kL2MtuUlOverheadBytes = 22;
constexpr unsigned kDuDlPrbOverheadBytes = 36;
constexpr unsigned kUlPacketBytes = 9216;
constexpr unsigned kHeaderBytes = 36;
constexpr unsigned kRxRecordWords = 4;
constexpr uint32_t kRxLengthMask = 0x0000ffff;
constexpr uint32_t kRxTimestampValid = 0x00010000;
constexpr uint32_t kRxCplane = 0x00020000;
// The PHC counts TAI; GPS time is TAI less this many seconds.
constexpr uint32_t kGpsTaiOffsetSeconds = 315964819u;
constexpr unsigned kPayloadBitsDynamic = 288;
constexpr unsigned kPayloadBitsStatic = 272;

constexpr unsigned compressedPrbBytes(unsigned width) { return 1 + (kPrbSamples * width + 7) / 8; }
constexpr unsigned compressedPrbWords(unsigned width) { return (compressedPrbBytes(width) + 3) / 4; }

// One wire field: a bit offset from the first octet and a width.
struct Field { unsigned offset, width; };
constexpr Field kFieldEthDst = {0, 48};
constexpr Field kFieldEthSrc = {48, 48};
constexpr Field kFieldVlanTpid = {96, 16};
constexpr Field kFieldVlanPcp = {112, 3};
constexpr Field kFieldVlanDei = {115, 1};
constexpr Field kFieldVlanVid = {116, 12};
constexpr Field kFieldEthertype = {128, 16};
constexpr Field kFieldEcpriRevision = {144, 4};
constexpr Field kFieldEcpriReserved = {148, 3};
constexpr Field kFieldEcpriConcatenation = {151, 1};
constexpr Field kFieldEcpriMessageType = {152, 8};
constexpr Field kFieldEcpriPayloadSize = {160, 16};
constexpr Field kFieldEcpriPcId = {176, 16};
constexpr Field kFieldEcpriSeqId = {192, 8};
constexpr Field kFieldEcpriEBit = {200, 1};
constexpr Field kFieldEcpriSubSeqId = {201, 7};
constexpr Field kFieldDataDirection = {208, 1};
constexpr Field kFieldPayloadVersion = {209, 3};
constexpr Field kFieldFilterIndex = {212, 4};
constexpr Field kFieldFrameId = {216, 8};
constexpr Field kFieldSubframeId = {224, 4};
constexpr Field kFieldSlotId = {228, 6};
constexpr Field kFieldSymbolId = {234, 6};
constexpr Field kFieldSectionId = {240, 12};
constexpr Field kFieldRb = {252, 1};
constexpr Field kFieldSymInc = {253, 1};
constexpr Field kFieldStartPrb = {254, 10};
constexpr Field kFieldNumPrb = {264, 8};
constexpr Field kFieldUdIqWidth = {272, 4};
constexpr Field kFieldUdCompMeth = {276, 4};
constexpr Field kFieldUdReserved = {280, 8};

// Grant record: 8 words per record.
constexpr unsigned kGrantWords = 8;
// One packed grant subfield: record word, least significant bit, width.
struct Slice { unsigned word, lsb, width; };
constexpr uint32_t pack(Slice s, uint32_t value) {
  return (value & ((s.width >= 32) ? ~0u : ((1u << s.width) - 1))) << s.lsb;
}
constexpr Slice kGrantValid = {0, 0, 1};
constexpr Slice kGrantFire = {0, 1, 1};
constexpr Slice kGrantFilterIndex = {0, 4, 4};
constexpr Slice kGrantSymbolId = {0, 8, 6};
constexpr Slice kGrantSlotId = {0, 14, 6};
constexpr Slice kGrantSubframeId = {0, 20, 4};
constexpr Slice kGrantFrameId = {0, 24, 8};
constexpr Slice kGrantNumPrb = {1, 0, 10};
constexpr Slice kGrantStartPrb = {1, 10, 10};
constexpr Slice kGrantSectionId = {1, 20, 12};
constexpr Slice kGrantTriggerSeconds = {2, 0, 32};
constexpr Slice kGrantTriggerCycles = {3, 0, 32};
constexpr Slice kGrantControl = {4, 0, 32};
constexpr Slice kGrantPhase = {5, 0, 32};
constexpr Slice kGrantPlacement = {6, 0, 32};
constexpr Slice kGrantServiceCycles = {6, 0, 17};
constexpr Slice kGrantExpectedPrb = {6, 17, 10};
constexpr Slice kGrantBufferSlot = {6, 27, 5};

constexpr size_t grantOffset(unsigned endpoint, unsigned index, unsigned depth) {
  return size_t(endpoint * depth + index) * kGrantWords * 4;
}

// AXI4-Lite register map.
constexpr size_t kControlBase = 0x8000;
constexpr size_t kRegEnable = 0x8000;
constexpr size_t kRegRuMacLow = 0x8008;
constexpr size_t kRegRuMacHigh = 0x800c;
constexpr size_t kRegDuMacLow = 0x8010;
constexpr size_t kRegDuMacHigh = 0x8014;
constexpr size_t kRegVlan = 0x8018;
constexpr size_t kRegWindowMinCycles = 0x801c;
constexpr size_t kRegWindowMaxCycles = 0x8020;
constexpr size_t kRegEndpointEaxc = 0x8040;
constexpr size_t kRegStatus = 0x8004;
constexpr size_t kRegUplaneDl = 0x8080;
constexpr size_t kRegUlUplaneSent = 0x8084;
constexpr size_t kRegDroppedInvalid = 0x8088;
constexpr size_t kRegDroppedEaxc = 0x808c;
constexpr size_t kRegDroppedSection = 0x8090;
constexpr size_t kRegDroppedSymbol = 0x8094;
constexpr size_t kRegDroppedCapacity = 0x8098;
constexpr size_t kRegSeqGaps = 0x809c;
constexpr size_t kRegRxEarly = 0x80a0;
constexpr size_t kRegRxOnTime = 0x80a4;
constexpr size_t kRegRxLate = 0x80a8;

// The engine's counters, in register order, under the `RuStats` names.
constexpr const char* kCounterNames[] = {
    "uplane_dl",
    "ul_uplane_sent",
    "dropped_invalid",
    "dropped_eaxc",
    "dropped_section",
    "dropped_symbol",
    "dropped_capacity",
    "seq_gaps",
    "rx_early",
    "rx_on_time",
    "rx_late",
};
constexpr const char* kIpCounterNames[] = {
    "uplane_dl",
    "ul_uplane_sent",
    "dropped_invalid",
    "dropped_eaxc",
    "dropped_section",
    "dropped_symbol",
    "dropped_capacity",
    "seq_gaps",
    "rx_early",
    "rx_on_time",
    "rx_late",
    "rx_total",
    "tx_total",
    "dropped_faults",
    "rx_early_c",
    "rx_on_time_c",
    "rx_late_c",
    "seq_gaps_c",
    "cplane_dl",
    "cplane_ul",
    "cplane_prach",
    "cplane_idle",
};

// nr_oru IP: fixed-stride grants/status records; configuration applies in stream order.
constexpr uint32_t kIpRecordWords = 8u;
constexpr uint32_t kIpClockHz = 245760000u;
constexpr uint32_t kIpGlobalEndpoint = 15u;
constexpr uint32_t kIpUnassociatedEaxc = 65535u;
constexpr uint32_t kIpUplaneHeaderBytes = 36u;
constexpr uint32_t kIpUplaneSectionHeaderBytes = 6u;
constexpr uint32_t kIpMaxPrbBytes = 48u;
constexpr uint32_t kIpCommandDl = 1u;
constexpr uint32_t kIpCommandUl = 2u;
constexpr uint32_t kIpCommandPrach = 3u;
constexpr uint32_t kIpCommandAddresses = 4u;
constexpr uint32_t kIpCommandEndpoint = 5u;
constexpr uint32_t kIpCommandWindows = 6u;
constexpr uint32_t kIpCommandControl = 7u;
constexpr uint32_t kIpCommandCarrier = 9u;
constexpr uint32_t kIpCommandCplaneWindows = 10u;
constexpr uint32_t kIpCommandPhaseLut = 11u;
constexpr uint32_t kIpStatusCounter = 1u;
constexpr uint32_t kIpStatusDacUnderflow = 2u;
constexpr uint32_t kIpStatusAdcOverrun = 3u;
constexpr uint32_t kIpStatusLateDlSymbol = 4u;
constexpr uint32_t kIpStatusTimeInvalid = 5u;
constexpr uint32_t kIpStatusDisarmedPending = 6u;
constexpr uint32_t kIpStatusConfigAck = 7u;
constexpr uint32_t kIpStatusLateUlSymbol = 8u;
constexpr uint32_t kIpCounterUplaneDl = 0u;
constexpr uint32_t kIpCounterUlUplaneSent = 1u;
constexpr uint32_t kIpCounterDroppedInvalid = 2u;
constexpr uint32_t kIpCounterDroppedEaxc = 3u;
constexpr uint32_t kIpCounterDroppedSection = 4u;
constexpr uint32_t kIpCounterDroppedSymbol = 5u;
constexpr uint32_t kIpCounterDroppedCapacity = 6u;
constexpr uint32_t kIpCounterSeqGaps = 7u;
constexpr uint32_t kIpCounterRxEarly = 8u;
constexpr uint32_t kIpCounterRxOnTime = 9u;
constexpr uint32_t kIpCounterRxLate = 10u;
constexpr uint32_t kIpCounterRxTotal = 11u;
constexpr uint32_t kIpCounterTxTotal = 12u;
constexpr uint32_t kIpCounterDroppedFaults = 13u;
constexpr uint32_t kIpCounterRxEarlyC = 14u;
constexpr uint32_t kIpCounterRxOnTimeC = 15u;
constexpr uint32_t kIpCounterRxLateC = 16u;
constexpr uint32_t kIpCounterSeqGapsC = 17u;
constexpr uint32_t kIpCounterCplaneDl = 18u;
constexpr uint32_t kIpCounterCplaneUl = 19u;
constexpr uint32_t kIpCounterCplanePrach = 20u;
constexpr uint32_t kIpCounterCplaneIdle = 21u;
// dynamic format bit from the shared codec table
constexpr uint32_t kIpCompressionFormat016 = 1u;
// dynamic format bit from the shared codec table
constexpr uint32_t kIpCompressionFormat19 = 2u;
// dynamic format bit from the shared codec table
constexpr uint32_t kIpCompressionFormat114 = 4u;
// CONF v17.00 3.2.3.3.1.2: three disjoint compression-test sections
constexpr uint32_t kIpMaxSectionsPerSymbol = 3u;
// per-endpoint grant storage: max_sections_per_symbol x normal-CP symbols
constexpr uint32_t kIpMaxSectionsPerSlot = 42u;
// !HEURISTIC!: two RE masks per section id bound the daemon's expansion
constexpr uint32_t kIpMaxControlSectionsPerDataSection = 2u;
// !HEURISTIC!: declared codec capability; bit positions are IQ widths
constexpr uint32_t kIpSupportedNoneWidths = 65536u;
// !HEURISTIC!: declared codec capability; bit positions are IQ widths
constexpr uint32_t kIpSupportedBfpWidths = 16896u;
// bit positions are O-RAN method ids: none and BFP
constexpr uint32_t kIpSupportedCompressionMethods = 3u;
// bit 0 dynamic, bit 1 static udCompHdr
constexpr uint32_t kIpSupportedCompressionModes = 3u;
// type 0 ignored; types 1 and 3 terminated and expanded in PL
constexpr uint32_t kIpSupportedSectionTypes = 11u;
// no section extensions
constexpr uint32_t kIpSupportedSectionExtensions = 0u;
// DL supports every-other-PRB placement
constexpr uint32_t kIpSupportedRb = 1u;
// DL honors the C-plane resource element mask
constexpr uint32_t kIpSupportedReMask = 1u;
// bit positions index PRACH_FORMATS
constexpr uint32_t kIpSupportedPrachFormats = 511u;
constexpr uint32_t kIpPrachFormatA1 = 0u;
constexpr uint32_t kIpPrachFormatA2 = 1u;
constexpr uint32_t kIpPrachFormatA3 = 2u;
constexpr uint32_t kIpPrachFormatB1 = 3u;
constexpr uint32_t kIpPrachFormatB2 = 4u;
constexpr uint32_t kIpPrachFormatB3 = 5u;
constexpr uint32_t kIpPrachFormatB4 = 6u;
constexpr uint32_t kIpPrachFormatC0 = 7u;
constexpr uint32_t kIpPrachFormatC2 = 8u;
// W0 bits 3:0: command or status kind; 0 is invalid
constexpr Slice kIpRecordKind = {0, 0, 4};
// tx0=0, tx1=1, rx0=2, rx1=3, prach0=4, prach1=5
constexpr Slice kIpGrantEndpoint = {0, 4, 4};
// O-RAN filter index
constexpr Slice kIpGrantFilterIndex = {0, 8, 4};
// symbol within slot
constexpr Slice kIpGrantSymbolId = {0, 12, 6};
// slot within subframe
constexpr Slice kIpGrantSlotId = {0, 18, 6};
// subframe within frame
constexpr Slice kIpGrantSubframeId = {0, 24, 4};
// 0 contiguous PRBs, 1 every other PRB
constexpr Slice kIpGrantRb = {0, 28, 1};
// 1 uses configured endpoint compression; 0 uses grant compression
constexpr Slice kIpGrantStaticFormat = {0, 30, 1};
// O-RAN frame id modulo 256
constexpr Slice kIpGrantFrameId = {1, 0, 8};
// O-RAN section id
constexpr Slice kIpGrantSectionId = {1, 8, 12};
// resource element mask within PRB
constexpr Slice kIpGrantReMask = {1, 20, 12};
// first PRB index
constexpr Slice kIpGrantStartPrb = {2, 0, 10};
// number of PRBs
constexpr Slice kIpGrantNumPrb = {2, 10, 10};
// IQ bits per component; 0 means 16
constexpr Slice kIpGrantUdIqWidth = {2, 20, 4};
// O-RAN compression method; none=0, BFP=1
constexpr Slice kIpGrantUdCompMeth = {2, 24, 4};
// GPS seconds at air time
constexpr Slice kIpGrantTriggerSeconds = {3, 0, 32};
// clock cycles within GPS second; less than 245760000
constexpr Slice kIpGrantTriggerCycles = {4, 0, 32};
// cyclic prefix length in baseband samples
constexpr Slice kIpGrantCpLength = {5, 0, 16};
// first transform bin for one PRACH repetition
constexpr Slice kIpGrantPrachFirstBin = {5, 16, 16};
// signed Q14 real phase; 0 for PRACH
constexpr Slice kIpGrantPhaseRe = {6, 0, 16};
// signed Q14 imaginary phase; 0 for PRACH
constexpr Slice kIpGrantPhaseIm = {6, 16, 16};
// low 32 bits of 48-bit RU MAC; first octet is MAC bits 47:40
constexpr Slice kIpAddressesRuMacLow = {1, 0, 32};
// high 16 bits of RU MAC
constexpr Slice kIpAddressesRuMacHigh = {2, 0, 16};
// low 32 bits of 48-bit DU MAC; first octet is MAC bits 47:40
constexpr Slice kIpAddressesDuMacLow = {3, 0, 32};
// high 16 bits of DU MAC
constexpr Slice kIpAddressesDuMacHigh = {4, 0, 16};
// U-plane VLAN id
constexpr Slice kIpAddressesVlanId = {5, 0, 12};
// U-plane VLAN priority code point
constexpr Slice kIpAddressesVlanPcp = {5, 12, 3};
// endpoint number 0 through 5
constexpr Slice kIpEndpointEndpoint = {1, 0, 4};
// eAxC id
constexpr Slice kIpEndpointEaxcId = {1, 4, 16};
// static IQ bits per component; 0 means 16
constexpr Slice kIpEndpointUdIqWidth = {1, 20, 4};
// static compression method; none=0, BFP=1
constexpr Slice kIpEndpointUdCompMeth = {1, 24, 4};
// 1 uses configured endpoint compression; 0 uses dynamic udCompHdr
constexpr Slice kIpEndpointStaticFormat = {1, 28, 1};
// 0 active endpoint; 1 configured inactive endpoint (PM counted, no grants)
constexpr Slice kIpEndpointDisabled = {1, 29, 1};
// maximum UL/PRACH radio-application message bytes: M-plane l2-mtu minus the untagged Ethernet and full eCPRI IQ-data headers
constexpr Slice kIpEndpointUlMaxPayloadBytes = {2, 0, 32};
// CC from air time to RX observation slot; defaults to 0
constexpr Slice kIpEndpointRxBoundaryDelay = {3, 0, 32};
// CC from TX observation slot to air time; defaults to 0
constexpr Slice kIpEndpointTxBoundaryAdvance = {4, 0, 32};
// dynamic codec-table mask; 0 means all advertised formats (YANG empty list)
constexpr Slice kIpEndpointDynamicFormats = {5, 0, 3};
// active carrier PRBs; 0 selects the built grid capacity
constexpr Slice kIpEndpointCarrierPrbs = {6, 0, 9};
// endpoint number 0 through 5
constexpr Slice kIpWindowsEndpoint = {1, 0, 4};
// 245.76 MHz cycles before DL air time; windows_us.t2a_min_up
constexpr Slice kIpWindowsT2aMinUp = {2, 0, 32};
// 245.76 MHz cycles before DL air time; windows_us.t2a_max_up
constexpr Slice kIpWindowsT2aMaxUp = {3, 0, 32};
// 245.76 MHz cycles after UL/PRACH air time; windows_us.ta3_min
constexpr Slice kIpWindowsTa3Min = {4, 0, 32};
// 245.76 MHz cycles after UL/PRACH air time; windows_us.ta3_max
constexpr Slice kIpWindowsTa3Max = {5, 0, 32};
// 245.76 MHz cycles before DL air time at completion deadline; deployment endpoint preparation_us
constexpr Slice kIpWindowsDlPreparationLead = {6, 0, 32};
// enable; effective immediately at this input record
constexpr Slice kIpControlEnable = {1, 0, 1};
// carrier activation; work is armed only when enable and carrier_active are 1
constexpr Slice kIpControlCarrierActive = {1, 1, 1};
// 1 emits every counter record, then this record's acknowledgment
constexpr Slice kIpControlSnapshot = {1, 2, 1};
// runtime carrier PRB count (e.g. 51/106/273 for 20/40/100 MHz)
constexpr Slice kIpCarrierNumRb = {1, 0, 10};
// runtime log2(fft_size): 10=1024, 11=2048, 12=4096
constexpr Slice kIpCarrierFftLog2 = {1, 10, 4};
// runtime 3GPP numerology mu: 0=15kHz, 1=30kHz, 2=60kHz
constexpr Slice kIpCarrierNumerology = {1, 14, 3};
// CUS Table 7.5.2.13-3 PRACH SCS code matching carrier sample rate
constexpr Slice kIpCarrierPrachScsCode = {1, 17, 4};
// maximum PRBs per PRACH section (12 for short formats)
constexpr Slice kIpCarrierPrachMaxPrbs = {1, 21, 8};
// 0 strict CUS v22 UL rb=0; 1 opt-in UL rb=1 compatibility
constexpr Slice kIpCarrierAllowUlRb1 = {1, 29, 1};
// long cyclic prefix length in baseband samples (sym 0 and 7<<mu)
constexpr Slice kIpCarrierCpLongSamples = {2, 0, 16};
// normal cyclic prefix length in baseband samples
constexpr Slice kIpCarrierCpNormalSamples = {2, 16, 16};
// normal-CP symbol duration in 245.76 MHz clocks
constexpr Slice kIpCarrierSymbolClocks = {3, 0, 16};
// long-CP extra clocks at half-subframe boundaries (128 for normal CP)
constexpr Slice kIpCarrierExtraCpClocks = {3, 16, 16};
// N_TA,offset uplink timing advance in 245.76 MHz clocks
constexpr Slice kIpCarrierUlAdvanceClocks = {4, 0, 32};
// PRACH useful repetition duration in 245.76 MHz clocks
constexpr Slice kIpCarrierPrachRepClocks = {5, 0, 32};
// 245.76 MHz cycles before DL air time; windows_us.t2a_min_cp_dl
constexpr Slice kIpCplaneWindowsT2aMinCpDl = {1, 0, 32};
// 245.76 MHz cycles before DL air time; windows_us.t2a_max_cp_dl
constexpr Slice kIpCplaneWindowsT2aMaxCpDl = {2, 0, 32};
// 245.76 MHz cycles before UL air time; windows_us.t2a_min_cp_ul
constexpr Slice kIpCplaneWindowsT2aMinCpUl = {3, 0, 32};
// 245.76 MHz cycles before UL air time; windows_us.t2a_max_cp_ul
constexpr Slice kIpCplaneWindowsT2aMaxCpUl = {4, 0, 32};
// bounded late C-plane service margin in 245.76 MHz cycles
constexpr Slice kIpCplaneWindowsCpLateMargin = {5, 0, 32};
// D1 DL grant lookahead pacing lead in 245.76 MHz cycles; 0 disables hold
constexpr Slice kIpCplaneWindowsD1PacingLead = {6, 0, 32};
// DL preparation deadline before air in 245.76 MHz cycles for D1 expiration
constexpr Slice kIpCplaneWindowsDlPreparationLead = {7, 0, 32};
// 0=TX downlink phase LUT, 1=RX uplink phase LUT
constexpr Slice kIpPhaseLutDirection = {0, 4, 1};
// first symbol-in-subframe index (0..27 for 30 kHz)
constexpr Slice kIpPhaseLutBaseIndex = {0, 5, 6};
// valid packed Q1.14 entries in words 1..7 (1..7)
constexpr Slice kIpPhaseLutCount = {0, 11, 3};
// packed Q1.14 (re[15:0] | im[31:16]) for base_index + 0
constexpr Slice kIpPhaseLutEntry0 = {1, 0, 32};
// packed Q1.14 (re[15:0] | im[31:16]) for base_index + 1
constexpr Slice kIpPhaseLutEntry1 = {2, 0, 32};
// packed Q1.14 (re[15:0] | im[31:16]) for base_index + 2
constexpr Slice kIpPhaseLutEntry2 = {3, 0, 32};
// packed Q1.14 (re[15:0] | im[31:16]) for base_index + 3
constexpr Slice kIpPhaseLutEntry3 = {4, 0, 32};
// packed Q1.14 (re[15:0] | im[31:16]) for base_index + 4
constexpr Slice kIpPhaseLutEntry4 = {5, 0, 32};
// packed Q1.14 (re[15:0] | im[31:16]) for base_index + 5
constexpr Slice kIpPhaseLutEntry5 = {6, 0, 32};
// packed Q1.14 (re[15:0] | im[31:16]) for base_index + 6
constexpr Slice kIpPhaseLutEntry6 = {7, 0, 32};
// endpoint 0 through 5, or 15 for global/unassociated counter
constexpr Slice kIpCounterEndpoint = {1, 0, 4};
// eAxC id, or 65535 when unassociated
constexpr Slice kIpCounterEaxcId = {1, 4, 16};
// RuStats counter id
constexpr Slice kIpCounterCounterId = {1, 20, 8};
// low 32 bits of cumulative unsigned 64-bit snapshot since reset
constexpr Slice kIpCounterValueLow = {2, 0, 32};
// high 32 bits of counter snapshot
constexpr Slice kIpCounterValueHigh = {3, 0, 32};
// endpoint 0 through 5, or 15 for global event
constexpr Slice kIpFaultEndpoint = {1, 0, 4};
// eAxC id, or 65535 when unassociated
constexpr Slice kIpFaultEaxcId = {1, 4, 16};
// GPS seconds at fault; 0 when time is invalid
constexpr Slice kIpFaultSeconds = {2, 0, 32};
// 245.76 MHz cycles within second at fault; 0 when time is invalid
constexpr Slice kIpFaultCycles = {3, 0, 32};
// late DL symbol id; 0 for faults without symbol identity
constexpr Slice kIpFaultSymbolId = {4, 0, 6};
// late DL slot id; 0 for faults without symbol identity
constexpr Slice kIpFaultSlotId = {4, 6, 6};
// late DL subframe id; 0 for faults without symbol identity
constexpr Slice kIpFaultSubframeId = {4, 12, 4};
// late DL frame id; 0 for faults without symbol identity
constexpr Slice kIpFaultFrameId = {4, 16, 8};
// applied configuration command kind, 4 through 7
constexpr Slice kIpConfigAckConfigKind = {1, 0, 4};
// configured endpoint for endpoint/windows; 15 for global configuration
constexpr Slice kIpConfigAckEndpoint = {1, 4, 4};
// low 32 bits of zero-based input record ordinal since reset, including grants
constexpr Slice kIpConfigAckOrdinalLow = {2, 0, 32};
// high 32 bits of input record ordinal; acknowledgment means applied
constexpr Slice kIpConfigAckOrdinalHigh = {3, 0, 32};
struct CompressionFormat { uint32_t method, width, mask; };
constexpr CompressionFormat kIpCompressionFormats[] = {
  {0, 16, 1},
  {1, 9, 2},
  {1, 14, 4},
};
constexpr uint32_t unpack(const uint32_t* words, Slice s) {
  return (words[s.word] >> s.lsb) & ((s.width >= 32) ? ~0u : ((1u << s.width) - 1));
}

}  // namespace nrru::oran
