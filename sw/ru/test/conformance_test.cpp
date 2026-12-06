// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// BFP checks use the untouched pinned OCUDU codec as an independent oracle.
// eCPRI adapters exchange packets with the public reference codec APIs.
// U-plane APIs preserve integer IQ; reference DU builders independently test the RU C-plane parser.
#include <algorithm>
#include <cassert>
#include <cstdio>
#include <cstdlib>

#include "check.hpp"
#include "oran_planes.hpp"
#include "reference_packets.hpp"
#include "ocudu/ocudulog/ocudulog.h"
#define decode_bfp_exponent pinned_decode_bfp_exponent
#define iq_compression_bfp_impl pinned_iq_compression_bfp_impl
#include "reference-original/iq_compression_bfp_impl.h"
#undef iq_compression_bfp_impl
#undef decode_bfp_exponent
#define iq_compression_none_impl pinned_iq_compression_none_impl
#include "reference-original/iq_compression_none_impl.h"
#undef iq_compression_none_impl
#include "ofh/compression/quantizer.h"

using namespace nrru;

struct PinnedBfp : ocudu::ofh::pinned_iq_compression_bfp_impl {
  using pinned_iq_compression_bfp_impl::pinned_iq_compression_bfp_impl;
  using pinned_iq_compression_bfp_impl::compress_prb_generic;
};

static void test_none_integer_adapter() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  auto& logger = ocudulog::fetch_basic_logger("test");
  pinned_iq_compression_none_impl original(logger);
  iq_compression_none_impl extended(logger);
  const ru_compression_params format{compression_type::none, 16};
  for (float scale : {0.0f, 0.125f, 1.0f}) {
    std::array<cbf16_t, 12> samples;
    for (unsigned i = 0; i != samples.size(); ++i)
      samples[i] = {scale * (float(i) / 6 - 1), scale * (1 - float(i) / 6)};
    PrbSamples quantized;
    quantizer(16).to_fixed_point(quantized, {reinterpret_cast<const bf16_t*>(samples.data()), 24}, 1.0f);
    std::array<uint8_t, 48> expected, actual, integer;
    original.compress(expected, samples, format);
    extended.compress(actual, samples, format);
    compressPrb(integer, quantized, format);
    check(expected == actual && expected == integer, "NONE integer and BF16 adapters preserve pinned codec bytes");
    Reader r{integer.data(), integer.size()};
    check(decompressPrb(r, format) == quantized, "NONE-16 integer round trip is lossless");
    std::array<cbf16_t, 12> reference_iq, patched_iq;
    original.decompress(reference_iq, expected, format);
    extended.decompress(patched_iq, expected, format);
    check(reference_iq == patched_iq, "NONE adapter preserves pinned BF16 decompression");
  }
}

static void test_ecpri_and_uplane_layout() {
  UplaneMessage m;
  m.dir = Direction::downlink;
  m.slot = {123, 4, 1, 9};   // sfn=123, subframe=4, slot_in_subframe=1, symbol=9
  m.start_prb = 0;
  m.compr_width = 9;
  m.prbs.resize(273);        // 100 MHz / 30 kHz
  std::vector<uint8_t> f;
  buildUplane(f, /*eaxc=*/0xab01, /*seq=*/0x2a, m);

  auto decoder = ocudu::ecpri::create_ecpri_packet_decoder_using_payload_size(
      ocudulog::fetch_basic_logger("test"), 0);
  ocudu::ecpri::packet_parameters params;
  auto payload = decoder->decode(f, params);
  check(!payload.empty() && params.header.msg_type == ocudu::ecpri::message_type::iq_data,
        "reference accepts local IQ packet");
  const auto& iq = std::get<ocudu::ecpri::iq_data_parameters>(params.type_params);
  check(iq.pc_id == 0xab01 && iq.seq_id == 0x2a80, "reference reads full PC_ID and sequence");
  check(payload.size() == 10u + 273u * 28u, "reference reads actual IQ payload length");
  // U-plane radio-app header at eCPRI offset 8
  check(f[8] == (0x80 | 0x10 | 0x00), "U dir=DL ver=1 filter=0");
  check(f[9] == 123, "U frameId=sfn");
  check(f[10] == ((4 << 4) | (1 >> 2)), "U subframe<<4 | slot4msb");
  check(f[11] == (((1 & 3) << 6) | 9), "U slot2lsb<<6 | symbol");
  // section-1 header
  check(f[12] == 0, "U sectionId high");
  check(f[13] == 0, "U rb/symInc/startPrb msb");
  check(f[14] == 0, "U startPrb lsb");
  check(f[15] == 0, "U numPrbu 0 (>255 => all)");
  // dynamic compression header
  check(f[16] == 0x91, "U udCompHdr BFP-9");
  check(f[17] == 0, "U reserved");
  check(f.size() == 8u + 10u + 273u * 28u, "U-plane total length");
}

static void test_uplane_roundtrip() {
  UplaneMessage m;
  m.dir = Direction::uplink;
  m.slot = {7, 2, 0, 3};
  m.section_id = 0xabc;
  m.compr_width = 9;
  for (int p = 0; p < 51; ++p) {
    PrbSamples s{};
    for (unsigned i = 0; i < kSamplesPerPrb; ++i)
      s[i] = static_cast<int16_t>((p * 37 + i * 13 - 300) * ((i & 1) ? -1 : 1));
    m.prbs.push_back(s);
  }
  std::vector<uint8_t> f;
  buildUplane(f, 0, 5, m);
  Reader r{f.data(), f.size()};
  auto hdr = readEcpri(r);
  check(hdr && std::get<ocudu::ecpri::iq_data_parameters>(hdr->type_params).pc_id == 0,
        "ecpri parse");
  auto decoder = uplaneDecoder(ocudu::subcarrier_spacing::kHz30, 51, false, 9);
  auto got = parseUplane(r, *decoder, Direction::uplink);
  check(got.has_value(), "uplane parse");
  check(got->front().dir == Direction::uplink, "dir preserved");
  check(got->front().section_id == m.section_id, "12-bit section identifier preserved");
  check(got->front().slot.sfn == 7 && got->front().slot.subframe == 2 && got->front().slot.symbol == 3,
        "slot preserved");
  check(got->front().prbs.size() == 51, "prb count preserved");
  // BFP is lossy; every reconstructed sample within one exponent step.
  for (size_t p = 0; p < 51; ++p)
    for (unsigned i = 0; i < kSamplesPerPrb; ++i) {
      int diff = std::abs(got->front().prbs[p][i] - m.prbs[p][i]);
      check(diff <= (1 << 7), "BFP-9 reconstruction within quantization step");
    }
}

static void test_bfp_exact_small() {
  // Values that fit in 9-bit signed at exponent 0 must round-trip exactly.
  PrbSamples s{};
  for (unsigned i = 0; i < kSamplesPerPrb; ++i)
    s[i] = static_cast<int16_t>((int)i * 10 - 120);  // -120..110, |.|<=120<256
  std::vector<uint8_t> buf;
  bfpCompressPrb(s, 9, buf);
  check(buf[0] == 0, "small values need no exponent");
  check(buf.size() == 28, "BFP-9 PRB is 28 bytes");
  Reader r{buf.data(), buf.size()};
  PrbSamples back = bfpDecompressPrb(r, 9);
  for (unsigned i = 0; i < kSamplesPerPrb; ++i)
    check(back[i] == s[i], "exponent-0 BFP is lossless");
}

static void test_pinned_bfp_boundaries() {
  auto& logger = ocudulog::fetch_basic_logger("BFP");
  PinnedBfp original(logger);
  ocudu::ofh::iq_compression_bfp_impl extended(logger);
  for (unsigned width : {9u, 12u, 14u, 16u}) {
    for (int value : {-32768, -32767, -512, -511, -257, -256, -255, -1,
                     0, 1, 255, 256, 257, 511, 512, 32767}) {
      PrbSamples samples{};
      samples[0] = static_cast<int16_t>(value);
      samples[23] = static_cast<int16_t>(value / 3);
      std::vector<uint8_t> expected(compressedPrbBytes(width)), encoded;
      PinnedBfp::compress_prb_generic(expected, samples, width);
      bfpCompressPrb(samples, width, encoded);
      check(encoded == expected, "full PRB bytes match untouched pinned compressor");
      Reader r{encoded.data(), encoded.size()};
      auto decoded = bfpDecompressPrb(r, width);
      check(r.ok && r.remaining() == 0, "integer decode consumes exactly one PRB");
      for (unsigned i = 0; i != samples.size(); ++i)
        check(decoded[i] == (samples[i] >> encoded[0]) * (1 << encoded[0]),
              "integer boundary retains exact expanded IQ");

      // Exercise wire exponents beyond those emitted by the compressor.
      // Existing BF16 decoding expands in int32, including signed scaler wrap.
      for (uint8_t exponent : {uint8_t(0), uint8_t(7), uint8_t(15), uint8_t(16), uint8_t(30)}) {
        encoded[0] = exponent;
        std::array<ocudu::cbf16_t, ocudu::NOF_SUBCARRIERS_PER_RB> before, after;
        const ocudu::ofh::ru_compression_params params{ocudu::ofh::compression_type::BFP, width};
        original.decompress(before, encoded, params);
        extended.decompress(after, encoded, params);
        check(std::memcmp(before.data(), after.data(), sizeof(before)) == 0,
              "BF16 decode remains bit-identical to untouched pinned reference");
      }
    }
  }
  PrbSamples negative{};
  negative[0] = -256;
  std::vector<uint8_t> encoded;
  bfpCompressPrb(negative, 9, encoded);
  std::vector<uint8_t> boundary(28, 0);
  boundary[1] = 0x80; // exponent0, signed9-bit -256, then23 zero samples.
  check(encoded == boundary, "negative signed endpoint needs no excess exponent");
  Reader truncated{encoded.data(), encoded.size() - 1};
  bfpDecompressPrb(truncated, 9);
  check(!truncated.ok, "truncated PRB is rejected before reference decoding");
}

static void test_reference_cplane() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  for (bool fixed : {false, true}) {
    for (auto dir : {Direction::downlink, Direction::uplink}) {
      cplane_section_type1_parameters params{};
      params.radio_hdr = {dir, filter_index_type::standard_channel_filter, 2, slot_point(1, 5, 1, 0)};
      params.section_fields.common_fields = {0xabc, 0, 273, 0xabc, 14};
      params.compr_params = {compression_type::BFP, 9};
      auto frame = referenceCplane(params, 0xcd00, 9, fixed);
      Reader r{frame.data(), frame.size()};
      auto header = readEcpri(r);
      check(header && std::get<ecpri::realtime_control_parameters>(header->type_params).rtc_id == 0xcd00,
            "reference control header preserves full RTC_ID");
      auto cp = parseCplane(r);
      check(cp && cp->size() == 1 && cp->front().section_type == SectionType::type1 && cp->front().dir == dir, "reference type1 direction parsed");
      check(cp->front().section_id == 0xabc, "reference type1 section identifier parsed");
      check(cp->front().slot.sfn == 5 && cp->front().slot.subframe == 1 && cp->front().slot.symbol == 2, "reference type1 coordinate parsed");
      check(cp->front().nof_prb == 0 && cp->front().re_mask == 0xabc && cp->front().nof_symbols == 14, "reference type1 section parsed");
      check(cp->front().ud_comp_hdr == ((fixed || dir == Direction::downlink) ? 0 : 0x91),
            "reference static/dynamic control compression semantics");
      frame[17] |= 0x08;
      frame[18] = 7;
      Reader all_prbs{frame.data(), frame.size()};
      check(readEcpri(all_prbs).has_value(), "all-PRB reference header parsed");
      cp = parseCplane(all_prbs);
      check(cp && cp->front().nof_prb == 0 && cp->front().start_prb == 0 && !cp->front().rb,
            "CUS v22 7.5.3.2: all-PRB DL and UL ignore received rb");
    }
    cplane_section_type3_parameters params{};
    params.radio_hdr = {Direction::uplink, filter_index_type::ul_prach_preamble_short, 0, slot_point(1, 5, 1, 0)};
    params.section_fields.common_fields = {0xfed, 7, 12, 0xfff, 1};
    params.section_fields.frequency_offset = -3600;
    params.time_offset = 25;
    params.fft_size = cplane_fft_size::fft_1024;
    params.scs = cplane_scs::kHz120;
    params.cpLength = 144;
    params.compr_params = {compression_type::BFP, 16};
    auto frame = referenceCplane(params, 0xab04, 1, fixed);
    Reader r{frame.data(), frame.size()};
    check(readEcpri(r).has_value(), "reference PRACH eCPRI parsed");
    const auto* body = r.here();
    const size_t body_size = r.remaining();
    auto cp = parseCplane(r);
    check(cp && cp->size() == 1 && cp->front().section_type == SectionType::type3 && cp->front().filter_index == 3, "reference PRACH type and filter parsed");
    check(cp->front().section_id == 0xfed, "reference type3 section identifier parsed");
    check(cp->front().time_offset == 25 && cp->front().cp_length == 144 && cp->front().freq_offset == -3600, "reference PRACH timing/frequency parsed");
    check(cp->front().fft_size == cplane_fft_size::fft_1024 && cp->front().scs == cplane_scs::kHz120, "FFT and SCS are preserved as reference enums");
    check(cp->front().start_prb == 7 && cp->front().nof_prb == 12 && cp->front().nof_symbols == 1, "reference PRACH section parsed");
    check(cp->front().ud_comp_hdr == (fixed ? 0 : 1), "reference BFP-16 control width encoding");
    for (size_t n = 0; n < body_size; ++n) {
      Reader truncated{body, n};
      check(!parseCplane(truncated), "truncated reference C-plane body rejected");
    }
    for (auto field : {std::pair<unsigned, uint8_t>{0, 0x20}, {18, 0x80},
                       {18, 0x01}, {19, 0x01}}) {
      std::vector<uint8_t> unsupported(body, body + body_size);
      unsupported[field.first] |= field.second;
      Reader input{unsupported.data(), unsupported.size()};
      check(!parseCplane(input),
            "unsupported version, extension, or nonzero beam is rejected");
    }
    std::vector<uint8_t> malformed(body, body + body_size);
    malformed[5] = 2;
    Reader unsupported{malformed.data(), malformed.size()};
    check(!parseCplane(unsupported), "unsupported section type is not mistaken for type3");
    malformed[5] = 3;
    malformed[4] = 2;
    Reader multiple{malformed.data(), malformed.size()};
    check(!parseCplane(multiple), "missing section description is rejected");
  }
}

static void test_cplane_sections() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  auto parse = [](const std::vector<uint8_t>& frame) {
    Reader r{frame.data(), frame.size()};
    check(readEcpri(r).has_value(), "multi-section C-plane transport framing");
    return parseCplane(r);
  };
  cplane_section_type1_parameters p{};
  p.radio_hdr = {Direction::downlink, filter_index_type::standard_channel_filter, 2, slot_point(1, 5)};
  p.section_fields.common_fields = {0xabc, 1, 3, 0xaaa, 2};
  p.compr_params = {compression_type::BFP, 9};
  auto q = p;
  q.section_fields.common_fields = {0xabc, 7, 2, 0x555, 3};
  auto v = p;
  v.section_fields.common_fields = {0x123, 12, 1, 0xfff, 1};
  auto frame = referenceCplaneSections(std::vector{p, q, v}, 0, {8, 4, 0});
  auto got = parse(frame);
  check(got && got->size() == 3 && (*got)[0].rb && !(*got)[1].rb &&
        (*got)[0].re_mask == 0xaaa && (*got)[1].re_mask == 0x555 &&
        (*got)[0].slot.symbol == 2 && (*got)[1].slot.symbol == 4 && (*got)[2].slot.symbol == 4,
        "all descriptions retain rb, masks, and cumulative symInc symbol starts");
  frame = referenceCplaneSections(std::vector{p, q, v}, 0, {4, 4, 4});
  got = parse(frame);
  check(got && (*got)[0].slot.symbol == 3 && (*got)[1].slot.symbol == 5 && (*got)[2].slot.symbol == 8,
        "first symInc advances by one; subsequent symInc uses previous numSymbol");
  // CONF v17.00 3.2.3.1.6/.7: two sections each in adjacent symbols 5 and 6.
  for (auto direction : {Direction::downlink, Direction::uplink}) {
    for (unsigned width : {9u, 12u, 14u, 16u}) {
      std::vector<cplane_section_type1_parameters> sections(4, p);
      for (unsigned i = 0; i < sections.size(); ++i) {
        auto& section = sections[i];
        section.radio_hdr.direction = direction;
        section.radio_hdr.start_symbol = 5;
        section.compr_params = {width == 16 ? compression_type::none : compression_type::BFP, width};
        section.section_fields.common_fields = {uint16_t(i), uint16_t(i % 2 ? 26 : 0),
                                               uint16_t(i % 2 ? 25 : 26), 0xfff, 1};
      }
      auto expanded = parse(referenceCplaneSections(sections, 0, {0, 0, 4, 0}));
      check(expanded && expanded->size() == 4, "symInc expands all four descriptions");
      for (unsigned i = 0; i < sections.size(); ++i)
        check((*expanded)[i].slot.symbol == 5 + i / 2 && (*expanded)[i].section_id == i &&
              (*expanded)[i].nof_prb == (i % 2 ? 25 : 26), "symInc preserves two disjoint sections per symbol");
      // CONF 3.2.3.1.8/.9: alternating REs in PRB 1, all REs in PRBs 2-5.
      sections.resize(2);
      sections[0].section_fields.common_fields = {0, 1, 1, 0xaaa, 1};
      sections[1].section_fields.common_fields = {1, 2, 4, 0xfff, 1};
      expanded = parse(referenceCplaneSections(sections, 0));
      check(expanded && expanded->size() == 2 && (*expanded)[0].re_mask == 0xaaa &&
            (*expanded)[0].start_prb == 1 && (*expanded)[0].nof_prb == 1 &&
            (*expanded)[1].re_mask == 0xfff && (*expanded)[1].start_prb == 2 && (*expanded)[1].nof_prb == 4,
            "reMask retains the two disjoint conformance allocations");
    }
  }
  std::vector<cplane_section_type1_parameters> maximum(255, p);
  for (unsigned i = 0; i != maximum.size(); ++i)
    maximum[i].section_fields.common_fields = {uint16_t(i), uint16_t(i), 1, 0xfff, 1};
  got = parse(referenceCplaneSections(maximum, 0));
  check(got && got->size() == 255 && got->back().section_id == 254,
        "full eight-bit numberOfsections is parsed without a local cap");
  for (unsigned beam : {0x8000u, 1u, 0x100u}) {
    auto bad = referenceCplaneSections(std::vector{p, q}, 0);
    bad[30] = beam >> 8;
    bad[31] = beam;
    check(!parse(bad), "unsupported ef or beam in later section invalidates whole message");
  }
  cplane_section_type0_parameters idle{};
  idle.radio_hdr = p.radio_hdr;
  idle.section_fields.common_fields = p.section_fields.common_fields;
  idle.time_offset = 25;
  idle.scs = subcarrier_spacing::kHz30;
  idle.cp = cyclic_prefix::NORMAL;
  frame = referenceCplaneSections(std::vector{idle, idle}, 0, {0, 4});
  got = parse(frame);
  check(got && got->size() == 2 && got->front().ignorable() && got->back().slot.symbol == 4 &&
        got->front().time_offset == 25 && got->front().scs == cplane_scs::kHz30,
        "reference-built type 0 descriptions parse as ignorable with timing fields");
  for (size_t n = 8; n < frame.size(); ++n) {
    Reader r{frame.data() + 8, n - 8};
    check(!parseCplane(r), "type 0 framing validates every description");
  }
  frame[26] = 0x80;
  check(!parse(frame), "type 0 extension with no bounded TLV is refused");

  cplane_section_type3_parameters prach{};
  prach.radio_hdr = {Direction::uplink, filter_index_type::ul_prach_preamble_short, 0, slot_point(1, 5)};
  prach.section_fields.common_fields = {3, 1, 2, 0xfff, 1};
  prach.section_fields.frequency_offset = -3600;
  prach.time_offset = 25;
  prach.cpLength = 144;
  prach.scs = cplane_scs::kHz120;
  prach.fft_size = cplane_fft_size::fft_1024;
  prach.compr_params = {compression_type::BFP, 16};
  auto second = prach;
  second.section_fields.frequency_offset = 3600;
  frame = referenceCplaneSections(std::vector{prach, second}, 4, {8, 4});
  check(!parse(frame), "CUS v22 UL rb=1 is invalid");
  frame = referenceCplaneSections(std::vector{prach, second}, 4, {0, 4});
  got = parse(frame);
  check(got && got->size() == 2 && (*got)[0].freq_offset == -3600 && (*got)[1].freq_offset == 3600 &&
        !(*got)[0].rb && (*got)[1].slot.symbol == 1 && (*got)[1].cp_length == 144,
        "type 3 header and per-section signed frequency offsets survive multiple descriptions");
}

static void test_uplane_sections() {
  UplaneMessage a;
  a.dir = Direction::downlink;
  a.slot = {5, 0, 0, 3};
  a.section_id = 1;
  a.start_prb = 1;
  a.rb = true;
  a.prbs.resize(3);
  a.prbs[0][0] = 123;
  auto b = a;
  b.section_id = 2;
  b.start_prb = 8;
  b.rb = false;
  b.compr_width = 16;
  auto decoder = uplaneDecoder(a.scs, 273, false, 9);
  auto packet = referenceUplaneSections({a, b}, 0);
  Reader body{packet.data(), packet.size()};
  check(readEcpri(body).has_value(), "multi-section U-plane transport framing");
  auto got = parseUplane(body, *decoder, Direction::downlink);
  check(got && got->size() == 2 && (*got)[0].rb && !(*got)[1].rb &&
        (*got)[0].prbs == a.prbs && (*got)[1].compr_width == 16 && (*got)[1].section_id == 2,
        "U-plane decodes every section with its own stride and dynamic width");
  const size_t first_end = 10 + a.prbs.size() * compressedPrbBytes(a.compr_width);
  for (size_t n = first_end + 1; n < packet.size() - 8; ++n) {
    Reader short_body{packet.data() + 8, n};
    check(!parseUplane(short_body, *decoder, Direction::downlink),
          "truncated later U-plane section invalidates the entire message");
  }
  for (unsigned count : {oran::kIpMaxSectionsPerSymbol, oran::kIpMaxSectionsPerSymbol + 1}) {
    std::vector<UplaneMessage> inputs(count, a);
    for (unsigned i = 0; i != count; ++i) {
      inputs[i].section_id = i;
      inputs[i].start_prb = 1 + 6 * i;
    }
    packet = referenceUplaneSections(inputs, 0);
    Reader r{packet.data() + 8, packet.size() - 8};
    auto sections = parseUplane(r, *decoder, Direction::downlink);
    check(count == oran::kIpMaxSectionsPerSymbol ? sections && sections->size() == count : !sections,
          "reference decoder accepts the Forge section capacity and rejects overflow");
  }
  a.rb = false;
  a.start_prb = 0;
  a.prbs.resize(273);
  packet.clear();
  buildUplane(packet, 0, 0, a);
  packet[13] |= 8;
  packet[14] = 7;
  Reader all{packet.data() + 8, packet.size() - 8};
  got = parseUplane(all, *decoder, Direction::downlink);
  check(got && got->front().start_prb == 0 && !got->front().rb && got->front().prbs.size() == 273,
        "all-PRB U-plane ignores received start and rb");
  packet[13] |= 4;
  Reader sym_inc{packet.data() + 8, packet.size() - 8};
  check(!parseUplane(sym_inc, *decoder, Direction::downlink), "U-plane symInc is prohibited");
}

static void test_reference_uplane_payloads() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  auto& logger = ocudulog::fetch_basic_logger("test");
  PinnedBfp original(logger);
  for (bool fixed : {false, true}) {
    for (unsigned width : {9u, 12u, 14u, 16u}) {
      for (auto direction : {Direction::downlink, Direction::uplink}) {
        UplaneMessage input;
        input.dir = direction;
        input.slot = {123, 7, 1, 9};
        input.start_prb = 3;
        input.filter_index = direction == Direction::uplink ? 3 : 0;
        input.static_compression = fixed;
        input.compr_width = width;
        input.prbs.resize(1);
        input.prbs[0][0] = -32768;
        input.prbs[0][1] = 32767;
        input.prbs[0][2] = -256;
        input.prbs[0][3] = 257;
        input.prbs[0][4] = 511;
        std::vector<uint8_t> packet{0xaa, 0xbb};  // Preserve an existing transport prefix.
        buildUplane(packet, 0x1234, 255, input);
        check(packet[0] == 0xaa && packet[1] == 0xbb, "reference preparation preserves output prefix");
        Reader wire{packet.data() + 2, packet.size() - 2};
        check(readEcpri(wire).has_value(), "reference U-plane packet has valid eCPRI");
        auto decoder = uplaneDecoder(input.scs, 273, fixed, width);
        uplane_message_view view;
        check(decoder->decode_sections(view, {wire.here(), wire.remaining()}, direction), "reference raw section decode");
        check(view.sections.size() == 1 && view.sections[0].start_prb == 3 && view.sections[0].nof_prbs == 1,
              "reference owns section counts and PRB positions");
        check(to_underlying(view.params.filter_index) == input.filter_index && view.params.symbol_id == 9 &&
              view.params.slot.sfn() == 123 && view.params.slot.subframe_index() == 7,
              "declared direction, filter, slot and symbol survive header writer");
        auto compressed = view.sections[0].compressed_iq;
        std::vector<uint8_t> expected(compressedPrbBytes(width));
        PinnedBfp::compress_prb_generic(expected, input.prbs[0], width);
        check(compressed.size() == expected.size() && std::equal(expected.begin(), expected.end(), compressed.begin()),
              "integer payload bytes equal untouched reference BFP without BF16 rounding");
        auto output = parseUplane(wire, *decoder, direction);
        Reader expected_reader{expected.data(), expected.size()};
        check(output && output->front().prbs[0] == bfpDecompressPrb(expected_reader, width), "raw integer receive boundary is exact");
        if (direction == Direction::uplink) {
          // The existing DU BF16 API must produce the untouched codec's values.
          uplane_message_decoder_results result;
          const auto body_size = uplaneBuilder(fixed).get_header_size({compression_type::BFP, width}).value() + expected.size();
          span<const uint8_t> body(packet.data() + packet.size() - body_size, body_size);
          check(decoder->decode(result, body), "existing DU BF16 decode delegates successfully");
          std::array<cbf16_t, 12> expected_iq;
          original.decompress(expected_iq, expected, {compression_type::BFP, width});
          check(std::memcmp(result.sections[0].iq_samples.data(), expected_iq.data(), sizeof(expected_iq)) == 0,
                "BF16 decoder delegation preserves pinned numerical semantics");
          std::vector<uint8_t> built(body_size);
          auto params = view.params;
          params.sect_type = section_type::type_1;
          params.start_prb = 3;
          params.nof_prb = 1;
          params.compression_params = {compression_type::BFP, width};
          auto& builder = uplaneBuilder(fixed);
          check(builder.build_message(built, expected_iq, params) == built.size(), "existing BF16 builder keeps exact length");
          original.compress(expected, expected_iq, params.compression_params);
          check(std::equal(expected.begin(), expected.end(), built.end() - expected.size()),
                "BF16 builder delegation preserves pinned quantization and bytes");
          for (size_t n = 0; n < body.size(); ++n)
            check(!decoder->decode_sections(view, body.first(n), direction), "truncated U-plane header or IQ rejected");
          check(!decoder->decode_sections(view, body, Direction::downlink), "decoder enforces requested endpoint direction");
        }
      }
    }
  }
}

static void test_reference_ecpri_payload_bounds() {
  using namespace ocudu::ecpri;
  auto builder = create_ecpri_packet_builder();
  const std::vector<uint8_t> body{0x90, 0x12, 0x34, 0x56, 0x78};
  for (auto type : {message_type::iq_data, message_type::rt_control_data}) {
    std::vector<uint8_t> frame(builder->get_header_size(type).value());
    frame.insert(frame.end(), body.begin(), body.end());
    if (type == message_type::iq_data) builder->build_data_packet(frame, {0xffff, 0xab80});
    else builder->build_control_packet(frame, {0xffff, 0xab80});
    frame.resize(64, 0xee);  // Ethernet padding is outside the declared payload.
    Reader r{frame.data(), frame.size()};
    auto params = readEcpri(r);
    check(params && params->header.msg_type == type, "adapter accepts reference packet type");
    if (type == message_type::iq_data)
      check(std::get<iq_data_parameters>(params->type_params).pc_id == 0xffff,
            "adapter preserves all PC_ID bits");
    else
      check(std::get<realtime_control_parameters>(params->type_params).rtc_id == 0xffff,
            "adapter preserves all RTC_ID bits");
    check(r.remaining() == body.size() && std::equal(body.begin(), body.end(), r.here()),
          "adapter exposes only the reference-declared payload");

    auto rejected = [](const std::vector<uint8_t>& bytes) {
      Reader input{bytes.data(), bytes.size()};
      return !readEcpri(input);
    };
    for (size_t n = 0; n < builder->get_header_size(type).value(); ++n) {
      auto short_frame = std::vector<uint8_t>(frame.begin(), frame.begin() + n);
      if (n >= 4) short_frame[3] = static_cast<uint8_t>(n - 4);
      check(rejected(short_frame), "short common/type header is rejected");
    }
    for (uint8_t size = 0; size < 4; ++size) {
      auto malformed = frame;
      malformed[3] = size;
      check(rejected(malformed), "undersized declared type fields cannot consume padding");
    }
    auto malformed = frame;
    for (uint8_t sequence_low : {0x00, 0x01, 0x81, 0xff}) {
      malformed[7] = sequence_low;
      check(rejected(malformed), "transport fragments cannot enter the application decoder");
    }
    malformed = frame;
    malformed[2] = 0xff;
    malformed[3] = 0xff;
    check(rejected(malformed), "declared payload exceeding received bytes is rejected");
    malformed = frame;
    malformed.resize(builder->get_header_size(type).value() + body.size() - 1);
    check(rejected(malformed), "truncated declared payload is rejected");
    malformed = frame;
    malformed[0] = 0x20;
    check(rejected(malformed), "unsupported revision is rejected");
    malformed[0] = 0x11;
    check(rejected(malformed), "concatenated packet is rejected");
    malformed[0] = 0x10;
    malformed[1] = 0xff;
    check(rejected(malformed), "unsupported message type is rejected");
  }
}

int main() {
  test_none_integer_adapter();
  test_reference_ecpri_payload_bounds();
  test_ecpri_and_uplane_layout();
  test_uplane_roundtrip();
  test_bfp_exact_small();
  test_pinned_bfp_boundaries();
  test_reference_cplane();
  test_cplane_sections();
  test_uplane_sections();
  test_reference_uplane_payloads();
  std::printf("OK: pinned OCUDU BFP/eCPRI/U-plane compatibility and reference-built C-plane inputs\n");
  return 0;
}
