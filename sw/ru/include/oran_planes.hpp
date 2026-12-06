// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Reference U-plane serdes buffer adapters and the RU-side C-plane receiver.
// The pinned reference supplies a DU C-plane builder, but no RU decoder.
#pragma once
#include <algorithm>
#include <iterator>
#include "bfp.hpp"
#include "oran_ofh.hpp"
#include "ocudu/ofh/serdes/ofh_serdes_factories.h"

namespace nrru {

// The section types the session parses, per M-plane endpoint type: data
// endpoints take Section Type 0 (ignored: no blanking) and 1, PRACH endpoints 3.
inline constexpr SectionType kDataSectionTypes[] = {SectionType::type0, SectionType::type1};
inline constexpr SectionType kPrachSectionTypes[] = {SectionType::type3};
// parseCplane resolves symInc (CUS 7.5.3.3) for every datapath.
inline constexpr bool kSymIncSupported = true;

// U-plane adapters preserve quantized integer PRBs; reference serdes owns bytes.
struct UplaneMessage {
  Direction dir;
  SlotSymbol slot;
  uint16_t section_id = 0;
  uint16_t start_prb = 0;
  bool rb = false;
  std::vector<PrbSamples> prbs;
  uint8_t compr_width = 9;
  ocudu::ofh::compression_type compr_method = ocudu::ofh::compression_type::BFP;
  uint8_t filter_index = 0;
  ocudu::subcarrier_spacing scs = ocudu::subcarrier_spacing::kHz30;
  bool static_compression = false;
};

inline ocudu::ofh::uplane_message_builder& uplaneBuilder(bool static_header) {
  // Only prepare_message/decode_sections are used: the injected BF16 codec
  // is unused. Integer IQ conversion in both directions belongs to bfp.hpp.
  static auto& logger = ocudulog::fetch_basic_logger("RU-OFH");
  static ocudu::ofh::iq_compression_bfp_impl compressor(logger);
  static auto dynamic = ocudu::ofh::create_dynamic_compr_method_ofh_user_plane_packet_builder(logger, compressor);
  static auto fixed = ocudu::ofh::create_static_compr_method_ofh_user_plane_packet_builder(logger, compressor);
  return static_header ? *fixed : *dynamic;
}

inline std::unique_ptr<ocudu::ofh::uplane_message_decoder>
uplaneDecoder(ocudu::subcarrier_spacing scs, unsigned nof_prbs, bool static_header, uint8_t width,
              ocudu::ofh::compression_type method = ocudu::ofh::compression_type::BFP) {
  auto& logger = ocudulog::fetch_basic_logger("RU-OFH");
  auto bfp = std::make_unique<ocudu::ofh::iq_compression_bfp_impl>(logger);
  return static_header ? ocudu::ofh::create_static_compr_method_ofh_user_plane_packet_decoder(
      logger, scs, ocudu::cyclic_prefix::NORMAL, nof_prbs, 0, std::move(bfp),
      {method, width}) :
      ocudu::ofh::create_dynamic_compr_method_ofh_user_plane_packet_decoder(
      logger, scs, ocudu::cyclic_prefix::NORMAL, nof_prbs, 0, std::move(bfp));
}

inline void buildUplane(std::vector<uint8_t>& out, uint16_t eaxc, uint8_t seq,
                        const UplaneMessage& m, ocudu::span<const PrbSamples> prbs) {
  using namespace ocudu;
  ofh::uplane_message_params params{};
  params.direction = m.dir;
  params.slot = slot_point(to_numerology_value(m.scs), m.slot.sfn, m.slot.subframe, m.slot.slot_in_subframe);
  params.symbol_id = m.slot.symbol;
  params.section_id = m.section_id;
  params.filter_index = ofh::to_filter_index_type(m.filter_index);
  params.start_prb = m.start_prb;
  params.nof_prb = prbs.size();
  params.rb = m.rb ? ofh::rb_id_type::every_other_rb_used : ofh::rb_id_type::every_rb_used;
  params.sect_type = ofh::section_type::type_1;
  params.compression_params = {m.compr_method, m.compr_width};
  auto& builder = uplaneBuilder(m.static_compression);
  const size_t begin = out.size();
  const size_t ecpri_size = ecpriBuilder().get_header_size(ecpri::message_type::iq_data).value();
  out.resize(begin + ecpri_size + builder.get_header_size(params.compression_params).value() +
             prbs.size() * ofh::get_compressed_prb_size(params.compression_params).value());
  auto iq = builder.prepare_message({out.data() + begin + ecpri_size, out.size() - begin - ecpri_size}, params);
  for (const auto& prb : prbs) {
    unsigned size = ofh::get_compressed_prb_size(params.compression_params).value();
    compressPrb(iq.first(size), prb, params.compression_params);
    iq = iq.subspan(size, iq.size() - size);
  }
  ecpriBuilder().build_data_packet({out.data() + begin, out.size() - begin},
                                  {eaxc, static_cast<uint16_t>(seq << 8 | 0x80)});
}

inline void buildUplane(std::vector<uint8_t>& out, uint16_t eaxc, uint8_t seq,
                        const UplaneMessage& m) {
  buildUplane(out, eaxc, seq, m, m.prbs);
}

inline std::optional<std::vector<UplaneMessage>> parseUplane(Reader& r, ocudu::ofh::uplane_message_decoder& decoder,
                                                Direction expected_direction) {
  ocudu::ofh::uplane_message_view view;
  if (!r.ok || !decoder.decode_sections(view, {r.here(), r.remaining()}, expected_direction)) return std::nullopt;
  std::vector<UplaneMessage> sections;
  for (const auto& section : view.sections) {
    if ((section.ud_comp_hdr.type != ocudu::ofh::compression_type::BFP &&
         section.ud_comp_hdr.type != ocudu::ofh::compression_type::none) ||
        !section.use_current_symbol_number) return std::nullopt;
    UplaneMessage m;
    m.dir = view.params.direction;
    m.slot = {static_cast<uint16_t>(view.params.slot.sfn()),
              static_cast<uint8_t>(view.params.slot.subframe_index()),
              static_cast<uint8_t>(view.params.slot.subframe_slot_index()),
              static_cast<uint8_t>(view.params.symbol_id)};
    m.scs = view.params.slot.scs();
    m.filter_index = ocudu::ofh::to_underlying(view.params.filter_index);
    m.start_prb = section.start_prb;
    m.rb = !section.is_every_rb_used;
    m.section_id = section.section_id;
    m.compr_width = section.ud_comp_hdr.data_width;
    m.compr_method = section.ud_comp_hdr.type;
    Reader iq{section.compressed_iq.data(), section.compressed_iq.size()};
    m.prbs.reserve(section.nof_prbs);
    for (unsigned i = 0; i != section.nof_prbs; ++i) m.prbs.push_back(decompressPrb(iq, section.ud_comp_hdr));
    if (!iq.ok) return std::nullopt;
    sections.push_back(std::move(m));
  }
  r.skip(r.remaining());
  return sections;
}

// ---- C-plane, section types 0, 1 and 3 ------------------------------------
struct CplaneMessage {
  SectionType section_type = SectionType::type1;
  Direction dir = Direction::downlink;
  SlotSymbol slot;              // slot.symbol is this section's first symbol
  uint8_t start_symbol = 0;     // header startSymbolId (PRACH repetition origin)
  uint16_t section_id = 0;
  uint16_t beam_id = 0;
  uint8_t filter_index = 0;
  uint16_t start_prb = 0;
  bool rb = false;
  uint16_t nof_prb = 0;         // 0 = all
  uint8_t nof_symbols = 1;
  uint16_t re_mask = 0xfff;
  uint8_t ud_comp_hdr = 0;
  // type 3 extras
  uint16_t time_offset = 0;
  ocudu::ofh::cplane_fft_size fft_size = ocudu::ofh::cplane_fft_size::fft_noop;
  ocudu::ofh::cplane_scs scs = ocudu::ofh::cplane_scs::reserved;
  uint16_t cp_length = 0;
  int32_t freq_offset = 0;      // 24-bit signed
  bool ignorable() const { return section_type == SectionType::type0; }
};

inline std::optional<std::vector<CplaneMessage>> parseCplane(
    Reader& r, std::optional<CplaneMessage>* header = nullptr, bool allow_ul_rb1 = false) {
  CplaneMessage m;
  RadioAppHeader h = readRadioAppHeader(r);
  m.dir = h.dir;
  m.filter_index = h.filter_index;
  m.slot = h.slot;
  m.start_symbol = h.slot.symbol;
  const unsigned count = r.u8();
  m.section_type = static_cast<SectionType>(r.u8());
  if (!r.ok) return std::nullopt;
  if (header) *header = m;
  if (std::find(std::begin(kDataSectionTypes), std::end(kDataSectionTypes), m.section_type) ==
          std::end(kDataSectionTypes) &&
      std::find(std::begin(kPrachSectionTypes), std::end(kPrachSectionTypes), m.section_type) ==
          std::end(kPrachSectionTypes)) return std::nullopt;
  if (m.section_type == SectionType::type1) {
    m.ud_comp_hdr = r.u8();
    r.u8();  // reserved
  } else {
    m.time_offset = r.u16();
    uint8_t fs = r.u8();
    m.fft_size = static_cast<ocudu::ofh::cplane_fft_size>(fs >> 4);
    m.scs = static_cast<ocudu::ofh::cplane_scs>(fs & 0xf);
    m.cp_length = r.u16();
    uint8_t compression = r.u8();  // reserved in type 0
    if (!m.ignorable()) m.ud_comp_hdr = compression;
  }
  if (r.ok && header) *header = m;
  std::vector<CplaneMessage> sections;
  sections.reserve(count);
  unsigned symbol = m.slot.symbol, previous_symbols = 1;
  for (unsigned s = 0; s != count; ++s) {
    uint16_t section_msb = r.u8();
    uint8_t b = r.u8();
    m.section_id = static_cast<uint16_t>(section_msb << 4 | b >> 4);
    m.start_prb = static_cast<uint16_t>((b & 0x3) << 8 | r.u8());
    m.nof_prb = r.u8();
    m.rb = b & 0x08;
    // CUS v22 7.5.3.2: a receiver ignores rb when numPrbc=0.
    m.rb = m.rb && m.nof_prb;
    // CUS v22 7.5.3.2 requires UL rb=0; allow_ul_rb1 enables explicit opt-in
    // compatibility for O-RAN WG4 CONF v11 3.2.5.1.3 UL interleaved testing.
    if (m.dir == Direction::uplink && m.rb && !allow_ul_rb1) return std::nullopt;
    // CUS 7.5.3.2/6: all PRBs ignores received startPrbc and rb.
    if (!m.nof_prb) m.start_prb = 0;
    // CUS 7.5.3.3: increment by the preceding description's numSymbol.
    if (b & 0x04) symbol += previous_symbols;
    if (symbol > UINT8_MAX) return std::nullopt;
    m.slot.symbol = static_cast<uint8_t>(symbol);
    uint8_t rm = r.u8();
    uint8_t last = r.u8();
    m.re_mask = static_cast<uint16_t>(rm << 4 | (last >> 4));
    m.nof_symbols = last & 0x0f;
    if ((!m.nof_symbols && !m.ignorable()) || m.nof_symbols > 14) return std::nullopt;
    previous_symbols = m.nof_symbols;
    const uint16_t beam = r.u16();  // ef + reserved in type 0
    if (!m.ignorable() && beam) return std::nullopt;
    if (m.section_type == SectionType::type3) {
      int32_t fo = static_cast<int32_t>(r.u24());
      if (fo & 0x800000) fo -= 0x1000000;               // sign-extend 24-bit
      m.freq_offset = fo;
      r.u8();                                           // reserved
    }
    // CUS Table 7.3.2-1: ST0 may carry extensions. It is ignored as a
    // whole, but each TLV must be bounded before finding the next section.
    for (bool more = beam & 0x8000; more;) {
      more = r.u8() & 0x80;
      const unsigned words = r.u8();
      if (!r.ok || !words) return std::nullopt;
      r.skip(4 * words - 2);
      if (!r.ok) return std::nullopt;
    }
    sections.push_back(m);
  }
  if (!r.ok || r.remaining()) return std::nullopt;
  return sections;
}

}  // namespace nrru
