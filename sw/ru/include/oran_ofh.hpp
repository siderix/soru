// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// O-RAN split-7.2 fronthaul wire format (RU side).
//
// eCPRI uses the pinned OCUDU builder/decoder. Local radio-application layouts
// cite the reference serdes (paths relative to references/ocudu).
//
// The Ethernet / VLAN L2 is handled by the transport layer; everything here
// starts at the eCPRI common header, so the same codec serves the DU-tagged
// send path and the NIC-stripped receive path.
#pragma once
#include <array>
#include <cstdint>
#include <cstring>
#include <optional>
#include <vector>
#include "ocudu/ofh/compression/compression_properties.h"
#include "ocudu/ofh/ecpri/ecpri_factories.h"
#include "ocudu/ofh/serdes/ofh_message_properties.h"
#include "ocudu/ocudulog/ocudulog.h"

namespace nrru {

// ---- constants (lib/ofh/ethernet, lib/ofh/ecpri, lib/ofh/serdes) ----------
constexpr uint16_t kEcpriEthertype = 0xaefe;      // ethernet_constants.h:31
constexpr uint16_t kVlanTpid       = 0x8100;      // ethernet_constants.h:32

using Direction = ocudu::ofh::data_direction;
enum class SectionType : uint8_t { type0 = 0, type1 = 1, type3 = 3 };

constexpr unsigned kSamplesPerPrb = 2 * ocudu::NOF_SUBCARRIERS_PER_RB;

// Per-PRB compressed byte count: one exponent byte + 24 samples * width bits.
// BFP-9 -> 1 + ceil(24*9/8) = 1 + 27 = 28 (compression_properties.h:40).
inline unsigned compressedPrbBytes(uint8_t width) {
  return ocudu::ofh::get_compressed_prb_size(
      {ocudu::ofh::compression_type::BFP, width}).value();
}

// ---- big-endian cursor ----------------------------------------------------
struct Writer {
  std::vector<uint8_t>& buf;
  void u8(uint8_t v) { buf.push_back(v); }
  void u16(uint16_t v) { buf.push_back(v >> 8); buf.push_back(v & 0xff); }
  void bytes(const uint8_t* p, size_t n) { buf.insert(buf.end(), p, p + n); }
};
struct Reader {
  const uint8_t* p;
  size_t n;
  size_t off = 0;
  bool ok = true;
  uint8_t u8() { if (off + 1 > n) { ok = false; return 0; } return p[off++]; }
  uint16_t u16() { uint16_t h = u8(); return static_cast<uint16_t>(h << 8 | u8()); }
  uint32_t u24() { uint32_t h = u8(); uint32_t m = u8(); return h << 16 | m << 8 | u8(); }
  const uint8_t* here() const { return p + off; }
  size_t remaining() const { return off <= n ? n - off : 0; }
  void skip(size_t k) { off += k; if (off > n) ok = false; }
};

// ---- slot/symbol coordinate (the OFH radio-application header body) --------
struct SlotSymbol {
  uint16_t sfn = 0;              // system frame number (10 ms), 0..1023
  uint8_t  subframe = 0;         // 0..9
  uint8_t  slot_in_subframe = 0; // 0..(slots_per_subframe-1)
  uint8_t  symbol = 0;           // 0..13
};

// ---- pinned eCPRI codec; local code only adapts buffer ownership ----------
inline ocudu::ecpri::packet_builder& ecpriBuilder() {
  static auto builder = ocudu::ecpri::create_ecpri_packet_builder();
  return *builder;
}
inline std::optional<ocudu::ecpri::packet_parameters> readEcpri(Reader& r) {
  if (!r.ok) return std::nullopt;
  static auto decoder = ocudu::ecpri::create_ecpri_packet_decoder_using_payload_size(
      ocudulog::fetch_basic_logger("RU-eCPRI"), 0);
  ocudu::ecpri::packet_parameters params;
  auto payload = decoder->decode({r.here(), r.remaining()}, params);
  if (payload.empty()) return std::nullopt;
  // CUS 5.5: application fragments are complete messages (E=1, subseq=0).
  // This endpoint does not implement optional radio-transport reassembly.
  if (std::visit([](const auto& p) { return (p.seq_id & 0xff) != 0x80; },
                 params.type_params)) return std::nullopt;
  r = Reader{payload.data(), payload.size()};  // Exclude Ethernet padding.
  return params;
}

// ---- RU C-plane radio-application header (4 bytes) ------------------------
// ofh_cplane_message_builder_impl.cpp:39-67
struct RadioAppHeader { Direction dir; uint8_t filter_index; SlotSymbol slot; };
inline RadioAppHeader readRadioAppHeader(Reader& r) {
  RadioAppHeader h;
  uint8_t b0 = r.u8();
  if ((b0 & 0x70) != 0x10) r.ok = false;  // payloadVersion = 1
  h.dir = static_cast<Direction>(b0 >> 7);
  h.filter_index = b0 & 0x0f;
  h.slot.sfn = r.u8();
  uint8_t b2 = r.u8(), b3 = r.u8();
  h.slot.subframe = b2 >> 4;
  h.slot.slot_in_subframe = static_cast<uint8_t>(((b2 & 0x0f) << 2) | (b3 >> 6));
  h.slot.symbol = b3 & 0x3f;
  return h;
}

}  // namespace nrru
