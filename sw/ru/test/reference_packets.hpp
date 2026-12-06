// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Opposite-endpoint C-plane stimulus authored entirely by pinned reference builders.
#pragma once
#include "oran_planes.hpp"
#include <cassert>
#include <type_traits>

template <typename Params>
std::vector<uint8_t> referenceCplane(const Params& params, uint16_t eaxc, uint8_t seq = 0,
                                    bool static_header = false) {
  auto builder = static_header ? ocudu::ofh::create_ofh_control_plane_static_compression_message_builder() :
                                ocudu::ofh::create_ofh_control_plane_dynamic_compression_message_builder();
  auto ecpri = ocudu::ecpri::create_ecpri_packet_builder();
  const unsigned header = ecpri->get_header_size(ocudu::ecpri::message_type::rt_control_data).value();
  std::vector<uint8_t> packet(header + 256);
  ocudu::span<uint8_t> body(packet.data() + header, packet.size() - header);
  unsigned size;
  if constexpr (std::is_same_v<Params, ocudu::ofh::cplane_section_type1_parameters>)
    size = builder->build_dl_ul_radio_channel_message(body, params);
  else if constexpr (std::is_same_v<Params, ocudu::ofh::cplane_section_type0_parameters>)
    size = builder->build_idle_guard_period_message(body, params);
  else
    size = builder->build_prach_mixed_numerology_message(body, params);
  packet.resize(header + size);
  ecpri->build_control_packet(packet, {eaxc, static_cast<uint16_t>(seq << 8 | 0x80)});
  return packet;
}

// The pinned DU builder supports one description and hardcodes rb/symInc/ef/beamId.
// Keep its section bytes; join them and change only fields its API cannot express.
template <typename Params>
std::vector<uint8_t> referenceCplaneSections(const std::vector<Params>& sections, uint16_t eaxc,
                                            const std::vector<uint8_t>& rb_sym_inc = {}) {
  assert(!sections.empty() && sections.size() <= 255);
  auto packet = referenceCplane(sections.front(), eaxc);
  const unsigned start = 8 + (packet[13] == 1 ? 8 : 12);
  const unsigned size = packet.size() - start;
  for (unsigned i = 1; i != sections.size(); ++i) {
    auto section = referenceCplane(sections[i], eaxc);
    assert(section.size() == start + size);
    packet.insert(packet.end(), section.begin() + start, section.end());
  }
  packet[12] = sections.size();
  for (unsigned i = 0; i != rb_sym_inc.size(); ++i)
    packet[start + i * size + 1] |= rb_sym_inc[i];
  nrru::ecpriBuilder().build_control_packet(packet, {eaxc, 0x80});
  return packet;
}

inline std::vector<uint8_t> referenceUplaneSections(const std::vector<nrru::UplaneMessage>& sections,
                                                  uint16_t eaxc, uint8_t seq = 0) {
  assert(!sections.empty());
  std::vector<uint8_t> packet;
  nrru::buildUplane(packet, eaxc, seq, sections.front());
  for (unsigned i = 1; i != sections.size(); ++i) {
    std::vector<uint8_t> section;
    nrru::buildUplane(section, eaxc, seq, sections[i]);
    packet.insert(packet.end(), section.begin() + 12, section.end());
  }
  nrru::ecpriBuilder().build_data_packet(packet, {eaxc, static_cast<uint16_t>(seq << 8 | 0x80)});
  return packet;
}
