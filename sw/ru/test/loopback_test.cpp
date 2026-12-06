// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Software validation of the RU termination over the loopback transport: a
// stand-in DU injects DL U-plane and UL C-plane, while the software datapath
// supplies independently acquired UL samples for the exact grant identity.
// Exercises eCPRI + L2 framing + U/C-plane codec + timing window + datapath
// association, without hardware or a running DU.
#include <cassert>
#include <cstdio>
#include <cstdlib>
#include <string>

#include <fstream>
#include <sstream>

#include "check.hpp"
#include "fabric_uplane.hpp"
#include "json.hpp"
#include "recording_records.hpp"
#include "ru_session.hpp"
#include "reference_packets.hpp"

using namespace nrru;

// Stand-in RU capabilities; the gNB's DU windows cannot supply these values.
// Zero-air-time codec fixtures arrive at the closed window's t=0 edge.
// Window discipline tests below use their own strictly preceding windows.
constexpr RuWindows kTestWindows{{-500'000, 0}, {-500'000, 0},
                                 {-500'000, 0}, {0, 500'000}};

// A minimal in-memory config matching the reference n78 carrier, so the session
// test needs no file. (The real ru_config.json is parsed separately below.)
// N_TA,offset is zero here so uplink expectations stay on the symbol grid; the
// hardware datapath test covers the generated contract's advance.
static Json refConfig() {
  return JsonParser::parse(R"({
  "carrier": {
    "scs_khz": 30,
    "n_rb": 273
  },
  "activation": {
    "mtu": 9000,
    "n_ta_offset_tc": 0,
    "endpoints": {
      "tx0": {
        "active": true,
        "eaxc": 0,
        "compression": {
          "method": "bfp",
          "bitwidth": 9,
          "static": false
        }
      },
      "tx1": {
        "active": true,
        "eaxc": 1,
        "compression": {
          "method": "bfp",
          "bitwidth": 9,
          "static": false
        }
      },
      "tx2": {
        "active": true,
        "eaxc": 2,
        "compression": {
          "method": "bfp",
          "bitwidth": 9,
          "static": false
        }
      },
      "tx3": {
        "active": true,
        "eaxc": 3,
        "compression": {
          "method": "bfp",
          "bitwidth": 9,
          "static": false
        }
      },
      "rx0": {
        "active": true,
        "eaxc": 0,
        "compression": {
          "method": "bfp",
          "bitwidth": 9,
          "static": false
        }
      },
      "rx1": {
        "active": true,
        "eaxc": 1,
        "compression": {
          "method": "bfp",
          "bitwidth": 9,
          "static": false
        }
      },
      "prach0": {
        "active": true,
        "eaxc": 4,
        "compression": {
          "method": "bfp",
          "bitwidth": 9,
          "static": false
        }
      },
      "prach1": {
        "active": true,
        "eaxc": 5,
        "compression": {
          "method": "bfp",
          "bitwidth": 9,
          "static": false
        }
      }
    }
  }
})");
}

static std::vector<PrbSamples> makeGrid(unsigned nof_prb) {
  std::vector<PrbSamples> g(nof_prb);
  for (unsigned p = 0; p < nof_prb; ++p)
    for (unsigned i = 0; i < kSamplesPerPrb; ++i)
      g[p][i] = static_cast<int16_t>(((p * 31 + i * 17) % 400) - 200);
  return g;
}

static uint64_t nsFor(const SlotSymbol& s, const Timing& t) {
  return t.symbolTimeNs(s);
}

static std::vector<uint8_t> downlinkGrant(const UplaneMessage& message, uint16_t eaxc,
                                         uint8_t symbols = 1) {
  using namespace ocudu;
  ofh::cplane_section_type1_parameters grant{};
  grant.radio_hdr = {Direction::downlink, ofh::to_filter_index_type(message.filter_index),
                    message.slot.symbol, slot_point(to_numerology_value(message.scs),
                      message.slot.sfn, message.slot.subframe, message.slot.slot_in_subframe)};
  grant.section_fields.common_fields = {message.section_id, message.start_prb,
                                        uint16_t(message.prbs.size()), 0xfff, symbols};
  grant.compr_params = {ofh::compression_type::BFP, message.compr_width};
  return referenceCplane(grant, eaxc, 0, message.static_compression);
}

static void supplyForGrant(SoftwareSymbolDatapath& datapath, uint16_t eaxc,
                           const std::vector<uint8_t>& frame,
                           const std::vector<PrbSamples>& samples) {
  Reader r{frame.data(), frame.size()};
  check(readEcpri(r).has_value(), "grant eCPRI parsed for datapath input");
  auto grant = parseCplane(r);
  check(grant.has_value(), "grant parsed for datapath input");
  for (const auto& section : *grant)
    for (unsigned k = 0; k != section.nof_symbols; ++k) {
      SlotSymbol symbol = section.slot;
      symbol.symbol = static_cast<uint8_t>(symbol.symbol + k);
      datapath.supplyUplink(eaxc, section, symbol, samples);
    }
}

static void test_l2_admission() {
  L2Config cfg{parseMac("70:b3:d5:e1:5b:06"), parseMac("80:61:5f:0d:df:aa"), 7, 5};
  const std::vector<uint8_t> body{1, 2, 3};
  auto tagged = buildL2(reversePeers(cfg), cfg.vlan_cp, body);
  check(admitL2(cfg, tagged.data(), tagged.size()) == body,
        "inline CP VLAN and peer MACs admitted");
  check(!admitL2(cfg, tagged.data(), tagged.size(), VlanAux{5, kVlanTpid}),
        "stacked VLANs rejected even when the tags match");

  auto stripped = tagged;
  stripped.erase(stripped.begin() + 12, stripped.begin() + 16);
  check(admitL2(cfg, stripped.data(), stripped.size(), VlanAux{5, kVlanTpid}) == body,
        "AUXDATA CP VLAN admitted after header stripping");
  check(!admitL2(cfg, stripped.data(), stripped.size()),
        "untagged frame without AUXDATA rejected");
  check(!admitL2(cfg, stripped.data(), stripped.size(), VlanAux{9, kVlanTpid}),
        "unconfigured AUXDATA VLAN rejected");
  check(!admitL2(cfg, stripped.data(), stripped.size(), VlanAux{5, 0x88a8}),
        "unsupported AUXDATA TPID rejected");
  stripped[12] = 0x08;
  stripped[13] = 0x00;
  check(!admitL2(cfg, stripped.data(), stripped.size(), VlanAux{5, kVlanTpid}),
        "non-eCPRI payload rejected");
  tagged[0] ^= 1;
  check(!admitL2(cfg, tagged.data(), tagged.size()), "wrong destination MAC rejected");
}

static void test_prach_cp_required() {
  Json cfg = refConfig();
  LoopbackTransport tx(L2Config{});
  const auto formats = iqFormats(cfg, false);
  check(!supportsFormat(formats, {{ocudu::ofh::compression_type::none, 9}, false}) &&
        !supportsFormat(formats, {{ocudu::ofh::compression_type::BFP, 17}, false}),
        "unsupported endpoint formats fail the capability assertion predicate");
  cfg.obj["carrier"].obj["scs_khz"].num = 17;
  bool rejected = false;
  try {
    SoftwareSymbolDatapath datapath;
    RuSession ru(cfg, cfg["activation"], tx, datapath, kTestWindows, 64);
  } catch (const std::runtime_error&) { rejected = true; }
  check(rejected, "unsupported external radio configuration rejected");
}

static void test_symbol_datapath_loopback() {
  Json cfg = refConfig();
  L2Config l2{parseMac("70:b3:d5:e1:5b:06"), parseMac("80:61:5f:0d:df:aa"), 5, 5};
  LoopbackTransport tx(l2);
  SoftwareSymbolDatapath datapath;
  RuSession ru(cfg, cfg["activation"], tx, datapath, kTestWindows, 64);
  Timing timing(30, 0);

  SlotSymbol dl_slot{100, 0, 0, 0};
  auto grid = makeGrid(273);
  auto ul_grid = makeGrid(273);
  ul_grid[0][0] = 1234;

  // DU -> RU: associated DL control and IQ on DL eAxC 0.
  UplaneMessage dl;
  dl.dir = Direction::downlink;
  dl.slot = dl_slot;
  dl.compr_width = 9;
  dl.prbs = grid;
  tx.inject(downlinkGrant(dl, 0), l2.vlan_cp);
  std::vector<uint8_t> dl_frame;
  buildUplane(dl_frame, /*eaxc=*/0, /*seq=*/0, dl);
  tx.inject(dl_frame, l2.vlan_up);

  // DU -> RU: UL C-plane grant on UL eAxC 0, one symbol.
  ocudu::ofh::cplane_section_type1_parameters cp{};
  cp.radio_hdr.direction = Direction::uplink;
  cp.radio_hdr.slot = ocudu::slot_point(1, 100, 1, 1);
  cp.section_fields.common_fields.nof_prb = 273;
  cp.section_fields.common_fields.re_mask = 0xfff;
  cp.section_fields.common_fields.nof_symbols = 1;
  cp.compr_params = {ocudu::ofh::compression_type::BFP, 9};
  auto cp_frame = referenceCplane(cp, 0);
  supplyForGrant(datapath, 0, cp_frame, ul_grid);
  // Run the RU over the injected DL control and data frames.
  std::vector<uint8_t> in;
  while (tx.poll(in)) ru.process(in, nsFor(dl_slot, timing));

  tx.inject(cp_frame, l2.vlan_cp);
  check(tx.poll(in), "UL control arrives in its own reception window");
  ru.process(in, nsFor(SlotSymbol{100, 1, 1, 0}, timing) - 100'000);
  check(tx.outbox().empty(), "future UL grant waits for the antenna symbol");
  ru.advance(nsFor(SlotSymbol{100, 1, 1, 0}, timing));
  check(ru.stats().uplane_dl == 1, "one DL U-plane terminated");
  auto accepted_dl = datapath.takeDownlink(0, dl_slot);
  check(accepted_dl && accepted_dl->fragment.prbs.size() == grid.size() &&
            accepted_dl->fragment.start_prb == dl.start_prb,
        "DL symbol retained under its exact eAxC and slot identity");
  check(ru.stats().cplane_ul == 1, "one UL C-plane grant seen");
  check(ru.stats().ul_uplane_sent == 1, "one UL U-plane generated");
  check(ru.stats().dropped_eaxc == 0, "no eAxC dropped");
  check(tx.outbox().size() == 1, "exactly one UL frame sent");

  // The UL U-plane must decompress to the independently supplied radio samples.
  auto stripped = admitL2(reversePeers(l2), tx.outbox()[0].data(), tx.outbox()[0].size());
  check(stripped.has_value(), "sent frame is eCPRI over VLAN");
  Reader r{stripped->data(), stripped->size()};
  auto eh = readEcpri(r);
  check(eh && std::get<ocudu::ecpri::iq_data_parameters>(eh->type_params).pc_id == 0,
        "UL iq on eAxC 0");
  auto up_decoder = uplaneDecoder(ocudu::subcarrier_spacing::kHz30, 273, false, 9);
  auto ul = parseUplane(r, *up_decoder, Direction::uplink);
  check(ul && ul->front().dir == Direction::uplink, "UL U-plane parsed");
  check(ul->front().prbs.size() == 273, "273 PRBs echoed");
  int max_err = 0;
  for (size_t p = 0; p < 273; ++p)
    for (unsigned i = 0; i < kSamplesPerPrb; ++i)
      max_err = std::max(max_err, std::abs(ul->front().prbs[p][i] - ul_grid[p][i]));
  check(max_err <= (1 << 7), "supplied UL IQ round-trips within BFP-9 quantization");
}

static void test_symbol_identity_is_fail_closed() {
  SoftwareSymbolDatapath datapath;
  SlotSymbol requested{7, 2, 1, 5};
  SlotSymbol wrong = requested;
  ++wrong.symbol;
  CplaneMessage grant;
  grant.dir = Direction::uplink;
  grant.start_prb = 4;
  grant.nof_prb = 1;
  grant.filter_index = 7;
  datapath.supplyUplink(3, grant, wrong, makeGrid(1));
  check(!datapath.uplink(3, grant, requested),
        "wrong symbol cannot satisfy an uplink grant");
  datapath.supplyUplink(3, grant, requested, makeGrid(1));
  CplaneMessage wrong_grant = grant;
  ++wrong_grant.start_prb;
  check(!datapath.uplink(3, wrong_grant, requested),
        "wrong PRB range cannot consume supplied samples");
  wrong_grant = grant;
  ++wrong_grant.section_id;
  check(!datapath.uplink(3, wrong_grant, requested),
        "wrong C-plane section cannot consume supplied samples");
  wrong_grant = grant;
  ++wrong_grant.filter_index;
  check(!datapath.uplink(3, wrong_grant, requested),
        "wrong filter cannot consume supplied samples");
  wrong_grant = grant;
  wrong_grant.re_mask = 0x7ff;
  check(!datapath.uplink(3, wrong_grant, requested),
        "wrong resource-element mask cannot consume supplied samples");
  wrong_grant = grant;
  wrong_grant.rb = true;
  check(!datapath.uplink(3, wrong_grant, requested), "wrong rb stride cannot consume supplied samples");
  wrong_grant = grant;
  wrong_grant.ud_comp_hdr = 0xc1;
  check(!datapath.uplink(3, wrong_grant, requested), "wrong dynamic IQ format cannot consume supplied samples");
  wrong_grant = grant;
  wrong_grant.dir = Direction::downlink;
  check(!datapath.uplink(3, wrong_grant, requested),
        "wrong grant direction cannot consume supplied samples");
  check(datapath.uplink(3, grant, requested).has_value(),
        "exact grant consumes its supplied samples");

  CplaneMessage prach = grant;
  prach.section_type = SectionType::type3;
  prach.time_offset = 17;
  prach.cp_length = 144;
  datapath.supplyUplink(3, prach, requested, makeGrid(1));
  CplaneMessage wrong_prach = prach;
  ++wrong_prach.time_offset;
  check(!datapath.uplink(3, wrong_prach, requested),
        "wrong PRACH acquisition geometry cannot consume supplied samples");
  check(datapath.uplink(3, prach, requested).has_value(),
        "exact PRACH acquisition geometry consumes supplied samples");
}

static void test_downlink_control_association() {
  LoopbackTransport tx(L2Config{});
  SoftwareSymbolDatapath datapath;
  RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, kTestWindows, 2);
  Timing timing(30, 0);
  UplaneMessage scheduled;
  scheduled.dir = Direction::downlink;
  scheduled.slot = {5, 0, 0, 2};
  scheduled.section_id = 0x123;
  scheduled.start_prb = 7;
  scheduled.prbs = makeGrid(4);
  const auto antenna_time = timing.symbolTimeNs(scheduled.slot);
  auto send = [&](const UplaneMessage& fragment, uint16_t eaxc, uint64_t now) {
    std::vector<uint8_t> frame;
    buildUplane(frame, eaxc, 0, fragment);
    ru.process(frame, now);
  };
  send(scheduled, 0, antenna_time - 100'000);
  check(!datapath.takeDownlink(0, scheduled.slot), "DL IQ without C-plane is not dispatched");
  ru.process(downlinkGrant(scheduled, 0, 2), antenna_time - 100'000);
  for (unsigned fault = 0; fault != 6; ++fault) {
    auto fragment = scheduled;
    if (fault == 0) ++fragment.section_id;
    if (fault == 1) fragment.slot.symbol += 2;
    if (fault == 2) ++fragment.filter_index;
    if (fault == 3) --fragment.start_prb;
    if (fault == 4) fragment.prbs.push_back(PrbSamples{});
    const uint16_t eaxc = fault == 5 ? 1 : 0;
    send(fragment, eaxc, antenna_time - 100'000);
    check(!datapath.takeDownlink(eaxc, fragment.slot), "unmatched DL section is not dispatched");
  }
  check(ru.stats().dropped_section == 7, "missing and mismatched DL grants are counted");
  for (unsigned symbol = 0; symbol != 2; ++symbol) {
    auto fragment = scheduled;
    fragment.slot.symbol += symbol;
    fragment.prbs.resize(2);
    for (unsigned part = 0; part != 2; ++part) {
      fragment.start_prb = scheduled.start_prb + part * 2;
      send(fragment, 0, antenna_time - 100'000);
      auto accepted = datapath.takeDownlink(0, fragment.slot);
      check(accepted && accepted->grant.section_id == scheduled.section_id &&
                accepted->grant.start_prb == scheduled.start_prb && accepted->grant.nof_prb == 4 &&
                accepted->fragment.start_prb == fragment.start_prb &&
                accepted->antenna_time_ns == timing.symbolTimeNs(fragment.slot),
            "every fragment receives its original grant and absolute antenna time");
    }
  }
  scheduled.slot.symbol += 2;
  const auto next_time = timing.symbolTimeNs(scheduled.slot);
  ru.process(downlinkGrant(scheduled, 0), next_time);
  send(scheduled, 0, next_time);
  check(datapath.takeDownlink(0, scheduled.slot).has_value(),
        "expired DL grants release the bounded session capacity");
  scheduled.slot.symbol -= 2;
  send(scheduled, 0, next_time);
  check(!datapath.takeDownlink(0, scheduled.slot) && ru.stats().windows(false).late == 1,
        "expired control cannot authorize a late IQ fragment");
}

static void test_unsupported_grants_do_not_consume_samples() {
  using namespace ocudu;
  Json cfg = refConfig();
  LoopbackTransport tx(L2Config{});
  SoftwareSymbolDatapath datapath;
  RuSession ru(cfg, cfg["activation"], tx, datapath, kTestWindows, 64);

  ofh::cplane_section_type1_parameters partial{};
  partial.radio_hdr = {Direction::uplink,
                       ofh::filter_index_type::standard_channel_filter, 0,
                       slot_point(1, 0)};
  partial.section_fields.common_fields = {0, 0, 1, 0xfff, 1};
  partial.compr_params = {ofh::compression_type::BFP, 9};
  auto frame = referenceCplane(partial, 0);
  frame[14] = 0x92;  // The endpoint supports BFP, not block scaling.
  supplyForGrant(datapath, 0, frame, makeGrid(1));
  ru.process(frame, 0);
  check(tx.outbox().empty(),
        "unsupported compression grant is rejected before transmission");
  Reader partial_reader{frame.data(), frame.size()};
  check(readEcpri(partial_reader).has_value(), "partial grant eCPRI parses");
  auto partial_grant = parseCplane(partial_reader);
  check(partial_grant &&
            datapath.uplink(0, partial_grant->front(), partial_grant->front().slot),
        "rejected compression grant leaves supplied samples available");

  ofh::cplane_section_type3_parameters dl_prach{};
  dl_prach.radio_hdr = {Direction::downlink,
                        ofh::filter_index_type::ul_prach_preamble_short_30kHz,
                        0, slot_point(1, 0)};
  dl_prach.section_fields.common_fields = {0, 0, 12, 0xfff, 1};
  dl_prach.compr_params = {ofh::compression_type::BFP, 9};
  dl_prach.scs = ofh::cplane_scs::kHz30;
  dl_prach.fft_size = ofh::cplane_fft_size::fft_1024;
  frame = referenceCplane(dl_prach, 4);
  supplyForGrant(datapath, 4, frame, makeGrid(12));
  ru.process(frame, 0);
  check(tx.outbox().empty(),
        "downlink type-3 grant is rejected before PRACH transmission");
  Reader direction_reader{frame.data(), frame.size()};
  check(readEcpri(direction_reader).has_value(), "type-3 grant eCPRI parses");
  auto direction_grant = parseCplane(direction_reader);
  check(direction_grant &&
            datapath.uplink(4, direction_grant->front(), direction_grant->front().slot),
        "rejected downlink type-3 grant leaves supplied samples available");
}

static void test_carrier_admission() {
  using namespace ocudu;
  Json cfg = refConfig();
  auto& activation = cfg.obj["activation"];
  LoopbackTransport tx(L2Config{});
  SoftwareSymbolDatapath datapath;
  RuSession ru(cfg, activation, tx, datapath, kTestWindows, 64);
  UplaneMessage dl;
  dl.dir = Direction::downlink;
  dl.slot = {1, 0, 0, 0};
  dl.prbs = makeGrid(1);
  const uint64_t ota = kFrameNs;
  ofh::cplane_section_type1_parameters ul{};
  ul.radio_hdr = {Direction::uplink, ofh::filter_index_type::standard_channel_filter, 0, slot_point(1, 1, 0, 0)};
  ul.section_fields.common_fields = {0, 0, 1, 0xfff, 1};
  ul.compr_params = {ofh::compression_type::BFP, 9};
  const auto uplink = referenceCplane(ul, 0);

  // Withdraw a pending UL grant and keep TX communicating, without rebuilding
  // the session or changing the physical endpoint set.
  ru.process(uplink, ota - 100'000);
  supplyForGrant(datapath, 0, uplink, dl.prbs);
  for (auto& [name, endpoint] : activation.obj["endpoints"].obj)
    endpoint.obj["active"].b = name.compare(0, 2, "tx") == 0;
  ru.setActive(activation);
  ru.advance(ota);
  check(tx.outbox().empty(), "sleep withdraws pending software UL work");
  ru.process(uplink, ota);
  ru.process(downlinkGrant(dl, 0), ota);
  ru.process(referenceUplaneSections({dl}, 0), ota);
  check(ru.stats().dropped_eaxc == 1 && datapath.takeDownlink(0, dl.slot).has_value(),
        "inactive RX grants are dropped while TX continues");

  // Independently resume RX and put TX to sleep. No IQ is delivered without
  // an accepted grant, and the inactive C-plane counts as an unknown eAxC.
  for (auto& [name, endpoint] : activation.obj["endpoints"].obj)
    endpoint.obj["active"].b = name.compare(0, 2, "rx") == 0;
  ru.setActive(activation);
  ru.process(downlinkGrant(dl, 0), ota);
  ru.process(referenceUplaneSections({dl}, 0), ota);
  supplyForGrant(datapath, 0, uplink, dl.prbs);
  ru.process(uplink, ota);
  check(ru.stats().dropped_eaxc == 3 && !datapath.takeDownlink(0, dl.slot) && tx.outbox().size() == 1,
        "sleeping TX has no DL IQ while resumed RX sends UL IQ");
}

static void test_declared_window_edges_share_fabric_clocks() {
  const int64_t clock_ns = (1'000'000'000 + oran::kIpClockHz / 2) / oran::kIpClockHz;
  for (const TimeWindow window : {TimeWindow{-535'000, -266'000}, {-522'000, -252'000},
                                  {-390'000, -60'000}, {50'000, 450'000}}) {
    for (const auto edge : {std::make_pair(window.begin_ns, true), std::make_pair(window.end_ns, false)}) {
      check(window.classify(edge.first) == WindowPosition::on_time, "declared edge is inclusive");
      check(window.classify(edge.first + (edge.second ? clock_ns : -clock_ns)) == WindowPosition::on_time,
            "one representable fabric clock inside the edge");
      check(window.classify(edge.first + (edge.second ? -clock_ns : clock_ns)) ==
                (edge.second ? WindowPosition::early : WindowPosition::late),
            "one representable fabric clock outside the edge");
    }
  }
}

static void test_rx_window_and_eaxc_drop() {
  Json cfg = refConfig();
  L2Config l2{parseMac("70:b3:d5:e1:5b:06"), parseMac("80:61:5f:0d:df:aa"), 5, 5};
  LoopbackTransport tx(l2);
  SoftwareSymbolDatapath datapath;
  RuSession ru(cfg, cfg["activation"], tx, datapath, kTestWindows, 64);
  Timing timing(30, 0);

  // A DL U-plane whose slot is far behind OTA is late.
  UplaneMessage dl;
  dl.dir = Direction::downlink;
  dl.slot = SlotSymbol{10, 0, 0, 0};
  dl.compr_width = 9;
  dl.prbs = makeGrid(51);
  std::vector<uint8_t> f;
  buildUplane(f, 1, 0, dl);
  tx.inject(f, l2.vlan_up);
  std::vector<uint8_t> in;
  tx.poll(in);
  ru.process(in, nsFor(SlotSymbol{20, 0, 0, 0}, timing));  // OTA well ahead
  check(ru.stats().windows(false).late == 1, "a far-behind DL packet is late");

  // A U-plane on an unconfigured DL eAxC (7) is dropped.
  buildUplane(f = {}, 7, 0, dl);
  tx.inject(f, l2.vlan_up);
  tx.poll(in);
  ru.process(in, nsFor(dl.slot, timing));
  check(ru.stats().dropped_eaxc == 1, "unconfigured eAxC dropped");
}

static void test_future_grant_and_ru_windows() {
  using namespace ocudu;
  Json cfg = refConfig();
  LoopbackTransport tx(L2Config{});
  SoftwareSymbolDatapath datapath;
  auto windows = kTestWindows;
  windows.up_ul = {100'000, 200'000};
  RuSession ru(cfg, cfg["activation"], tx, datapath, windows, 1);
  Timing timing(30, 0);
  // The first symbol after frameId wrap; the request arrives before it.
  uint64_t antenna_time = kWireFramePeriodNs;
  ofh::cplane_section_type1_parameters cp{};
  cp.radio_hdr = {Direction::uplink, ofh::filter_index_type::standard_channel_filter,
                  0, slot_point(1, 256, 0, 0)};
  cp.section_fields.common_fields = {0, 0, 1, 0xfff, 1};
  cp.compr_params = {ofh::compression_type::BFP, 9};
  auto frame = referenceCplane(cp, 0);
  ru.process(frame, antenna_time - 100'000);
  ru.advance(antenna_time + 100'000);
  check(tx.outbox().empty() && ru.stats().datapath_miss == 0,
        "future grant survives until its radio samples arrive");
  supplyForGrant(datapath, 0, frame, makeGrid(1));
  ru.advance(antenna_time + 100'001);
  check(tx.outbox().size() == 1 && ru.stats().datapath_miss == 0,
        "grant is answered asynchronously inside Ta3 after frameId wrap");

  // Already available data must still wait until the transmission window opens.
  antenna_time += kFrameNs;
  cp.radio_hdr.slot = slot_point(1, 257, 0, 0);
  frame = referenceCplane(cp, 0);
  ru.process(frame, antenna_time - 100'000);
  supplyForGrant(datapath, 0, frame, makeGrid(1));
  ru.advance(antenna_time + 99'996);
  check(tx.outbox().size() == 1, "no premature UL transmission");
  ru.advance(antenna_time + 100'000);
  check(tx.outbox().size() == 2, "Ta3 opening boundary is inclusive");
  antenna_time += kFrameNs;
  cp.radio_hdr.slot = slot_point(1, 258, 0, 0);
  frame = referenceCplane(cp, 0);
  ru.process(frame, antenna_time - 100'000);
  ru.advance(antenna_time + 200'004);
  check(tx.outbox().size() == 2 && ru.stats().datapath_miss == 1,
        "missing radio data expires once at the Ta3 deadline");

  // DL arrives before OTA. Ta4 describes reception at the DU, not at this RU.
  UplaneMessage dl;
  dl.dir = Direction::downlink;
  antenna_time += kFrameNs;
  dl.slot = {259, 0, 0, 0};
  dl.prbs = makeGrid(1);
  frame.clear();
  buildUplane(frame, 0, 0, dl);
  const auto on_time = ru.stats().windows(false).on_time;
  ru.process(frame, antenna_time - 100'000);
  check(ru.stats().windows(false).on_time == on_time + 1,
        "DL reception uses the RU's negative T2a offsets");
  check(timing.symbolTimeNs({0, 0, 0, 1}) == 36'198 &&
        timing.symbolTimeNs({0, 0, 1, 0}) == 500'000,
        "symbol time includes the long cyclic prefix from the reference law");
}

static void test_prach_repetition_timing() {
  using namespace ocudu;
  LoopbackTransport tx(L2Config{});
  SoftwareSymbolDatapath datapath;
  RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, kTestWindows, 4);
  ofh::cplane_section_type3_parameters cp{};
  cp.radio_hdr = {Direction::uplink, ofh::filter_index_type::ul_prach_preamble_short_30kHz,
                  2, slot_point(1, 256, 0, 1)};
  cp.section_fields.common_fields = {7, 0, 12, 0xfff, 4};
  cp.compr_params = {ofh::compression_type::BFP, 9};
  cp.scs = ofh::cplane_scs::kHz30;
  cp.fft_size = ofh::cplane_fft_size::fft_1024;
  cp.time_offset = 2392;
  const auto frame = referenceCplane(cp, 4);
  supplyForGrant(datapath, 4, frame, makeGrid(12));
  const uint64_t slot_start = kWireFramePeriodNs + 500'000;
  ru.process(frame, slot_start - 100'000);
  // (2392 + k * 1024) Ts, rounded once. startSymbolId labels the
  // repetitions but must not insert normal OFDM cyclic prefixes between them.
  const uint64_t offsets[] = {77'865, 111'198, 144'531, 177'865};
  for (unsigned k = 0; k != 4; ++k) {
    ru.advance(slot_start + offsets[k] - 4);
    check(tx.outbox().size() == k, "PRACH waits for its own Ta3 opening");
    ru.advance(slot_start + offsets[k]);
    check(tx.outbox().size() == k + 1, "PRACH repetition starts at timeOffset plus useful periods");
  }
  check(ru.stats().windows(true).on_time == 1 && !ru.stats().datapath_miss,
        "PRACH C-plane window and repetition times survive frameId wrap");

  // Long PRACH has a 15 kHz reference grid and an explicit CP; the U-plane
  // timing reference remains the first sample after that CP.
  cp.radio_hdr = {Direction::uplink, ofh::filter_index_type::ul_prach_preamble_1p25khz,
                  0, slot_point(0, 256, 1, 0)};
  cp.section_fields.common_fields.nof_symbols = 1;
  cp.scs = ofh::cplane_scs::kHz1_25;
  cp.time_offset = 0;
  cp.cpLength = 3168;
  const auto long_frame = referenceCplane(cp, 4);
  supplyForGrant(datapath, 4, long_frame, makeGrid(12));
  ru.process(long_frame, slot_start + 400'000);
  ru.advance(kWireFramePeriodNs + 1'103'121);
  check(tx.outbox().size() == 4, "PRACH cyclic prefix is excluded from its U-plane reference");
  ru.advance(kWireFramePeriodNs + 1'103'125);
  check(tx.outbox().size() == 5, "long PRACH begins after its explicit cyclic prefix");

  cp.radio_hdr = {Direction::uplink, ofh::filter_index_type::ul_prach_preamble_short_30kHz,
                  0, slot_point(1, 256, 2, 0)};
  cp.section_fields.common_fields.nof_symbols = 2;
  cp.scs = ofh::cplane_scs::kHz30;
  cp.cpLength = 0;
  auto second = cp;
  second.section_fields.common_fields.section_id = 8;
  second.section_fields.frequency_offset = 24;
  auto sections = referenceCplaneSections(std::vector{cp, second}, 4, {0, 4});
  supplyForGrant(datapath, 4, sections, makeGrid(12));
  const auto repeated_start = kWireFramePeriodNs + 2'000'000;
  ru.process(sections, repeated_start - 100'000);
  for (uint64_t offset : {0u, 33'333u, 66'667u, 100'000u}) {
    const auto sent = tx.outbox().size();
    ru.advance(repeated_start + offset - 4);
    check(tx.outbox().size() == sent, "later PRACH sections retain the header repetition origin");
    ru.advance(repeated_start + offset);
    check(tx.outbox().size() == sent + 1, "PRACH symInc schedules successive useful periods across sections");
  }
}

static void test_full_eaxc_session() {
  using namespace ocudu::ecpri;
  Json cfg = refConfig();
  cfg.obj["carrier"].obj["n_rb"].num = 1;
  auto& endpoints = cfg.obj["activation"].obj["endpoints"].obj;
  endpoints.erase("tx2");
  endpoints.erase("tx3");
  for (const char* name : {"tx0", "rx0"}) endpoints[name].obj["eaxc"].num = 52;
  for (const char* name : {"tx1", "rx1"}) endpoints[name].obj["eaxc"].num = 4660;
  LoopbackTransport tx(L2Config{});
  SoftwareSymbolDatapath datapath;
  RuSession ru(cfg, cfg["activation"], tx, datapath, kTestWindows, 64);
  auto builder = create_ecpri_packet_builder();
  auto decoder = create_ecpri_packet_decoder_using_payload_size(ocudulog::fetch_basic_logger("test"), 0);
  UplaneMessage dl;
  dl.dir = Direction::downlink;
  dl.prbs = makeGrid(1);
  ocudu::ofh::cplane_section_type1_parameters grant{};
  grant.radio_hdr.direction = Direction::uplink;
  grant.radio_hdr.slot = ocudu::slot_point(1, 0);
  grant.section_fields.common_fields.nof_prb = 1;
  grant.section_fields.common_fields.re_mask = 0xfff;
  grant.section_fields.common_fields.nof_symbols = 1;
  grant.compr_params = {ocudu::ofh::compression_type::BFP, 9};
  std::vector<uint8_t> data, control = referenceCplane(grant, 0);
  buildUplane(data, 0, 0, dl);
  for (uint16_t eaxc : {0x0034, 0x1234}) ru.process(downlinkGrant(dl, eaxc), 0);
  // Reuse reference OFH bodies; the opposite endpoint reference API authors
  // every incoming eCPRI header and decodes every outgoing one.
  for (unsigned round = 0; round < 2; ++round) {
    for (uint16_t eaxc : {0x0034, 0x1234}) {
      const uint8_t sequence = static_cast<uint8_t>(255 + round);
      builder->build_data_packet(data, {eaxc, static_cast<uint16_t>(sequence << 8 | 0x80)});
      ru.process(data, 0);
      builder->build_control_packet(control, {eaxc, static_cast<uint16_t>(sequence << 8 | 0x80)});
      supplyForGrant(datapath, eaxc, control, dl.prbs);
      ru.process(control, 0);
      const auto& sent = tx.outbox().back();
      auto packet = admitL2(reversePeers(L2Config{}), sent.data(), sent.size());
      check(packet.has_value(), "session output has valid L2 framing");
      packet_parameters params;
      auto body = decoder->decode(*packet, params);
      check(!body.empty() && params.header.msg_type == message_type::iq_data,
            "reference accepts session UL packet");
      const auto& iq = std::get<iq_data_parameters>(params.type_params);
      check(iq.pc_id == eaxc && iq.seq_id == (round << 8 | 0x80),
            "UL identifier and transmit sequence remain independent per full eAxC");
    }
  }
  builder->build_data_packet(data, {0x2234, 0x0180});
  ru.process(data, 0);
  builder->build_control_packet(control, {0x2234, 0x0080});
  ru.process(control, 0);
  check(ru.stats().uplane_dl == 4 && ru.stats().cplane_ul == 4 && tx.outbox().size() == 4,
        "both full eAxC IDs route data and grants");
  check(ru.stats().windows(false).sequence_errors == 0 && ru.stats().windows(true).sequence_errors == 0,
        "data/control and DL/UL sequence streams wrap independently per full eAxC");
  check(ru.stats().dropped_eaxc == 2, "unconfigured high-byte alias is rejected on both planes");
}

static void test_reference_compression_and_prach() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  for (bool fixed_dl : {false, true}) {
    Json cfg = refConfig();
    for (auto& [name, endpoint] : cfg.obj["activation"].obj["endpoints"].obj) {
      auto& compression = endpoint.obj["compression"];
      const bool dl = name.compare(0, 2, "tx") == 0;
      compression.obj["static"].b = dl ? fixed_dl : !fixed_dl;
      compression.obj["bitwidth"].num = dl ? (fixed_dl ? 14 : 9) : (name.compare(0, 5, "prach") == 0 ? 12 : 9);
    }
    cfg.obj["activation"].obj["endpoints"].obj["prach0"].obj["eaxc"].num = 0xab04;
    LoopbackTransport tx(L2Config{});
    SoftwareSymbolDatapath datapath;
    RuSession ru(cfg, cfg["activation"], tx, datapath, kTestWindows, 64);
    UplaneMessage dl;
    dl.dir = Direction::downlink;
    dl.static_compression = fixed_dl;
    dl.compr_width = 14;  // Dynamic wire width overrides the configured DL width.
    dl.prbs = makeGrid(273);
    dl.prbs[0][0] = 4095;
    ru.process(downlinkGrant(dl, 0), 0);
    std::vector<uint8_t> input;
    buildUplane(input, 0, 0, dl);
    ru.process(input, 0);
    check(ru.stats().uplane_dl == 1, "configured DL header mode accepts reference integer payload");

    cplane_section_type1_parameters ul{};
    ul.radio_hdr = {Direction::uplink, filter_index_type::standard_channel_filter, 0, slot_point(1, 0)};
    ul.section_fields.common_fields = {0x5cd, 0, 273, 0xfff, 1};
    ul.compr_params = {compression_type::BFP, 9};
    auto ul_frame = referenceCplane(ul, 0, 0, !fixed_dl);
    supplyForGrant(datapath, 0, ul_frame, dl.prbs);
    ru.process(ul_frame, 0);
    cplane_section_type3_parameters prach{};
    prach.radio_hdr = {Direction::uplink, filter_index_type::ul_prach_preamble_short_30kHz, 0, slot_point(1, 0)};
    prach.section_fields.common_fields = {0xa12, 0, 12, 0xfff, 1};
    prach.compr_params = {compression_type::BFP, 12};
    prach.scs = cplane_scs::kHz30;
    prach.fft_size = cplane_fft_size::fft_1024;
    auto prach_frame = referenceCplane(prach, 0xab04, 0, !fixed_dl);
    std::vector<PrbSamples> prach_samples(dl.prbs.begin(), dl.prbs.begin() + 12);
    supplyForGrant(datapath, 0xab04, prach_frame, prach_samples);
    ru.process(prach_frame, 0);
    check(tx.outbox().size() == 2 && ru.stats().cplane_prach == 1, "reference UL and high-ID PRACH grants routed");
    for (unsigned i = 0; i != 2; ++i) {
      auto frame = admitL2(reversePeers(L2Config{}), tx.outbox()[i].data(), tx.outbox()[i].size());
      check(frame.has_value(), "UL output L2 framing");
      Reader r{frame->data(), frame->size()};
      auto header = readEcpri(r);
      check(header && std::get<ecpri::iq_data_parameters>(header->type_params).pc_id == (i ? 0xab04 : 0),
            "full eAxC survives ordinary and PRACH output");
      const unsigned width = i ? 12 : 9;
      auto decoder = uplaneDecoder(subcarrier_spacing::kHz30, 273, !fixed_dl, width);
      auto message = parseUplane(r, *decoder, Direction::uplink);
      check(message && message->front().filter_index == (i ? 7 : 0) && message->front().compr_width == width &&
            message->front().prbs.size() == (i ? 12 : 273), "reference decodes independent UL/PRACH widths and grant filter");
      check(message->front().section_id == (i ? 0xa12 : 0x5cd),
            "UL and PRACH U-plane preserve their C-plane section identifiers");
      std::vector<uint8_t> expected;
      bfpCompressPrb(dl.prbs[0], width, expected);
      Reader expected_reader{expected.data(), expected.size()};
      check(message->front().prbs[0] == bfpDecompressPrb(expected_reader, width), "session preserves integer samples across header modes");
    }
  }
}

static void test_application_fragments() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  for (unsigned mtu : {1500u, 9000u, 9600u})
    for (unsigned width : {9u, 12u, 14u, 16u})
      for (bool fixed : {false, true})
        for (unsigned start : {0u, 7u}) {
          Json cfg = refConfig();
          cfg.obj["activation"].obj["mtu"].num = mtu;
          for (auto& [name, endpoint] : cfg.obj["activation"].obj["endpoints"].obj) {
            endpoint.obj["compression"].obj["bitwidth"].num = width;
            endpoint.obj["compression"].obj["method"].str = width == 16 ? "none" : "bfp";
            endpoint.obj["compression"].obj["static"].b = fixed;
          }
          LoopbackTransport tx(L2Config{});
          SoftwareSymbolDatapath datapath;
          RuSession ru(cfg, cfg["activation"], tx, datapath, kTestWindows, 64);
          const auto grid = makeGrid(start ? 213 : 273);
          cplane_section_type1_parameters grant{};
          grant.radio_hdr.direction = Direction::uplink;
          grant.radio_hdr.slot = slot_point(1, 0);
          grant.section_fields.common_fields = {0xabc, uint16_t(start), uint16_t(grid.size()), 0xfff, 1};
          grant.compr_params = {width == 16 ? compression_type::none : compression_type::BFP, width};
          auto request = referenceCplane(grant, 0, 0, fixed);
          supplyForGrant(datapath, 0, request, grid);
          ru.process(request, 0);
          grant.radio_hdr.direction = Direction::downlink;
          ru.process(referenceCplane(grant, 0, 0, fixed), 0);
          auto decoder = uplaneDecoder(subcarrier_spacing::kHz30, 273, fixed, width, grant.compr_params.type);
          std::vector<PrbSamples> received;
          uint8_t seq = 0;
          for (const auto& frame : tx.outbox()) {
            check(frame.size() <= mtu, "complete VLAN frame respects the DU frame budget");
            auto packet = admitL2(reversePeers(L2Config{}), frame.data(), frame.size());
            check(packet.has_value(), "fragment carries valid Ethernet framing");
            Reader r{packet->data(), packet->size()};
            auto ecpri = readEcpri(r);
            check(ecpri && std::get<ecpri::iq_data_parameters>(ecpri->type_params).seq_id ==
                              (unsigned(seq) << 8 | 0x80), "each application fragment advances the sequence");
            auto up = parseUplane(r, *decoder, Direction::uplink);
            check(up && up->front().section_id == 0xabc && up->front().start_prb == start + received.size() &&
                      !up->front().prbs.empty(), "fragments retain section identity and cover consecutive PRBs");
            received.insert(received.end(), up->front().prbs.begin(), up->front().prbs.end());

            // The same complete application packets are accepted independently
            // on DL; the datapath receives their exact PRB positions.
            up->front().dir = Direction::downlink;
            up->front().static_compression = fixed;
            std::vector<uint8_t> dl;
            buildUplane(dl, 0, seq++, up->front());
            ru.process(dl, 0);
            auto accepted = datapath.takeDownlink(0, up->front().slot);
            check(accepted && accepted->fragment.start_prb == up->front().start_prb && accepted->fragment.prbs == up->front().prbs,
                  "DL application fragments reach the datapath without losing their positions");
          }
          check(received == grid, "all requested IQ survives fragmentation without gaps or duplication");
          check(ru.stats().windows(false).sequence_errors == 0 && ru.stats().ul_uplane_sent == tx.outbox().size(),
                "session sequence accounting follows complete packets");
          const auto headers = ether::ETH_HEADER_SIZE + ether::ETH_VLAN_TAG_SIZE +
              ecpriBuilder().get_header_size(ecpri::message_type::iq_data) +
              uplaneBuilder(fixed).get_header_size(grant.compr_params);
          if (start == 0)
            check(ofh_uplane_fragment_size_calculator::calculate_nof_segments(
                      units::bytes(mtu), grid.size(), grant.compr_params, headers) == tx.outbox().size(),
                  "reference pool sizing and emitted fragmentation use one range construction");
        }
}

static void test_multisection_session() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  for (bool rb : {false, true})
    for (bool fixed : {false, true})
      for (auto direction : {Direction::downlink, Direction::uplink}) {
        Json cfg = refConfig();
        cfg.obj["activation"].obj["mtu"].num = 1500;
        for (auto& [name, endpoint] : cfg.obj["activation"].obj["endpoints"].obj)
          if (name.rfind("tx", 0) != 0) endpoint.obj["compression"].obj["static"].b = fixed;
        LoopbackTransport tx(L2Config{});
        SoftwareSymbolDatapath datapath;
        RuSession ru(cfg, cfg["activation"], tx, datapath, kTestWindows, 8);
        Timing timing(30, 0);
        cplane_section_type1_parameters a{};
        a.radio_hdr = {direction, filter_index_type::standard_channel_filter, 3, slot_point(1, 5, 0, 0)};
        a.section_fields.common_fields = {0xabc, 1, 60, 0xa55, 1};
        a.compr_params = {compression_type::BFP, 12};
        auto b = a;
        b.section_fields.common_fields = {0xdef, 130, 60, 0x5aa, 1};
        auto cp = referenceCplaneSections(std::vector{a, b}, 0, {uint8_t(rb ? 8 : 0), uint8_t(rb ? 8 : 0)});
        // CUS 7.5.2.10: static UL and all DL ignore this header.
        if (fixed || direction == Direction::downlink) cp[14] = 0x92;
        const SlotSymbol symbol{5, 0, 0, 3};
        const auto air = timing.symbolTimeNs(symbol);
        const auto grid = makeGrid(60);
        if (direction == Direction::uplink && rb) {
          ru.process(cp, air - 100'000);
          ru.advance(air);
          check(tx.outbox().empty() && ru.stats().dropped_invalid == 1,
                "CUS v22 UL rb=1 is refused without U-plane");
          continue;
        }
        supplyForGrant(datapath, 0, cp, grid);
        ru.process(cp, air - 100'000);
        if (direction == Direction::downlink) {
          for (unsigned part = 0; part != 3; ++part) {
            UplaneMessage u;
            u.dir = direction;
            u.slot = symbol;
            u.rb = rb;
            u.section_id = 0xabc;
            u.start_prb = 1 + part * 20 * (1 + rb);
            u.prbs.assign(grid.begin() + part * 20, grid.begin() + (part + 1) * 20);
            auto v = u;
            v.section_id = 0xdef;
            v.start_prb = 130 + part * 20 * (1 + rb);
            ru.process(referenceUplaneSections({u, v}, 0, part), air - 50'000);
            for (const auto& expected : {u, v}) {
              auto dl = datapath.takeDownlink(0, symbol);
              check(dl && dl->grant.section_id == expected.section_id && dl->grant.rb == rb &&
                    dl->grant.re_mask == (expected.section_id == 0xabc ? 0xa55 : 0x5aa) &&
                    dl->fragment.start_prb == expected.start_prb && dl->fragment.prbs == expected.prbs,
                    "multi-section DL fragments retain each matched grant and PRB stride");
            }
            check(!datapath.takeDownlink(0, symbol), "DL section is delivered once per matching grant");
          }
          if (rb) {
            UplaneMessage wrong;
            wrong.dir = Direction::downlink;
            wrong.slot = symbol;
            wrong.section_id = 0xabc;
            wrong.start_prb = 2;
            wrong.rb = true;
            wrong.prbs = makeGrid(1);
            ru.process(referenceUplaneSections({wrong}, 0, 3), air - 50'000);
            wrong.start_prb = 1;
            wrong.rb = false;
            ru.process(referenceUplaneSections({wrong}, 0, 4), air - 50'000);
            check(!datapath.takeDownlink(0, symbol) && ru.stats().dropped_section == 2,
                  "rb grants reject wrong PRB parity and a non-strided U-plane section");
          }
          check(ru.stats().cplane_dl == 1 && ru.stats().uplane_dl == (rb ? 5 : 3),
                "multi-section control and data counters count complete messages");
        } else {
          check(tx.outbox().empty(), "all sections are posted immediately but wait for UL air time");
          ru.advance(air);
          std::map<uint16_t, std::vector<PrbSamples>> received;
          auto decoder = uplaneDecoder(subcarrier_spacing::kHz30, 273, fixed, 9);
          unsigned seq = 0;
          for (const auto& frame : tx.outbox()) {
            check(frame.size() <= 1500, "strided UL fragments respect the full Ethernet MTU");
            auto packet = admitL2(reversePeers(L2Config{}), frame.data(), frame.size());
            check(packet.has_value(), "multi-section UL L2 framing");
            Reader r{packet->data(), packet->size()};
            auto ecpri = readEcpri(r);
            check(ecpri && std::get<ecpri::iq_data_parameters>(ecpri->type_params).seq_id ==
                  (seq++ << 8 | 0x80), "UL fragment sequence advances across sections");
            auto sections = parseUplane(r, *decoder, Direction::uplink);
            check(sections && sections->size() == 1, "each grant produces its own U-plane data section");
            const auto& up = sections->front();
            auto& iq = received[up.section_id];
            const unsigned start = up.section_id == 0xabc ? 1 : 130;
            check(up.rb == rb && up.start_prb == start + iq.size() * (1 + rb) &&
                  up.compr_width == (fixed ? 9 : 12), "UL grant stride and static/dynamic width survive fragmentation");
            iq.insert(iq.end(), up.prbs.begin(), up.prbs.end());
          }
          check(received.size() == 2 && ru.stats().cplane_ul == 1 && tx.outbox().size() == 4,
                "two UL sections in one message are both scheduled and independently fragmented");
          for (const auto& item : received) {
            auto expected = grid;
            const unsigned mask = item.first == 0xabc ? 0xa55 : 0x5aa;
            for (auto& prb : expected)
              for (unsigned re = 0; re != 12; ++re)
                if (!(mask & (1 << (11 - re)))) prb[2 * re] = prb[2 * re + 1] = 0;
            check(item.second == expected, "UL reMask zeros unreferenced I and Q with MSB naming lowest RE");
          }
        }
        check(!ru.stats().dropped_invalid && !ru.stats().dropped_grant && !ru.stats().windows(false).sequence_errors,
              "supported multi-section requests have no protocol or grant faults");
      }
}

static void test_control_fragments_masks_and_symbols() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  Timing timing(30, 0);
  for (bool fragmented : {false, true}) {
    LoopbackTransport tx(L2Config{});
    SoftwareSymbolDatapath datapath;
    RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, kTestWindows, 8);
    cplane_section_type1_parameters p{};
    p.radio_hdr = {Direction::downlink, filter_index_type::standard_channel_filter, 2, slot_point(1, 5, 0, 0)};
    p.section_fields.common_fields = {7, 1, 4, 0xfff, 1};
    auto q = p;
    q.section_fields.common_fields.prb_start = 5;
    const SlotSymbol symbol{5, 0, 0, 2};
    const auto now = timing.symbolTimeNs(symbol) - 100'000;
    if (fragmented) {
      // Application C-plane fragmentation: same sectionId, disjoint PRB sets.
      ru.process(referenceCplane(p, 0, 0), now);
      ru.process(referenceCplane(q, 0, 1), now);
    } else {
      // One U-plane section is cited twice with complementary RE masks.
      p.section_fields.common_fields.re_mask = 0xaaa;
      q.section_fields.common_fields = p.section_fields.common_fields;
      q.section_fields.common_fields.re_mask = 0x555;
      ru.process(referenceCplaneSections(std::vector{p, q}, 0), now);
    }
    for (unsigned part = 0; part != (fragmented ? 4 : 1); ++part) {
      UplaneMessage up;
      up.dir = Direction::downlink;
      up.slot = symbol;
      up.section_id = 7;
      up.start_prb = 1 + part * 2;
      up.prbs = makeGrid(fragmented ? 2 : 4);
      ru.process(referenceUplaneSections({up}, 0, part), now);
      for (unsigned copy = 0; copy != (fragmented ? 1 : 2); ++copy) {
        auto dl = datapath.takeDownlink(0, symbol);
        check(dl && dl->fragment.prbs == up.prbs && dl->fragment.start_prb == up.start_prb &&
              dl->grant.start_prb == (fragmented && part >= 2 ? 5 : 1) &&
              dl->grant.re_mask == (fragmented ? 0xfff : copy ? 0x555 : 0xaaa),
              "C-plane fragments and complementary masks retain every (grant, fragment) pair");
      }
      check(!datapath.takeDownlink(0, symbol), "no duplicate DL dispatch beyond matching descriptions");
    }
    check(!ru.stats().dropped_section && !ru.stats().dropped_invalid &&
          ru.stats().cplane_dl == (fragmented ? 2 : 1), "C-plane application fragments are independent complete messages");
  }
  for (auto direction : {Direction::downlink, Direction::uplink}) {
    LoopbackTransport tx(L2Config{});
    SoftwareSymbolDatapath datapath;
    RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, kTestWindows, 4);
    cplane_section_type1_parameters p{};
    p.radio_hdr = {direction, filter_index_type::standard_channel_filter, 2, slot_point(1, 5, 0, 0)};
    p.section_fields.common_fields = {7, 1, 1, 0xfff, 2};
    p.compr_params = {compression_type::BFP, 9};
    auto q = p;
    q.section_fields.common_fields = {8, 2, 1, 0xfff, 1};
    auto cp = referenceCplaneSections(std::vector{p, q}, 0, {0, 4});
    const auto now = timing.symbolTimeNs({5, 0, 0, 2}) - 100'000;
    supplyForGrant(datapath, 0, cp, makeGrid(1));
    ru.process(cp, now);
    for (uint8_t s = 2; s != 5; ++s) {
      UplaneMessage up;
      up.dir = direction;
      up.slot = {5, 0, 0, s};
      up.section_id = s == 4 ? 8 : 7;
      up.start_prb = s == 4 ? 2 : 1;
      up.prbs = makeGrid(1);
      if (direction == Direction::downlink) {
        ru.process(referenceUplaneSections({up}, 0, s - 2), now);
        auto dl = datapath.takeDownlink(0, up.slot);
        check(dl && dl->grant.slot.symbol == (s == 4 ? 4 : 2), "symInc posts every section-symbol before IQ arrives");
      } else {
        ru.advance(timing.symbolTimeNs(up.slot));
        check(tx.outbox().size() == unsigned(s - 1), "symInc UL schedules previous numSymbol then the next section");
      }
    }
    check(!ru.stats().dropped_invalid && !ru.stats().datapath_miss, "symInc session timing is valid in both directions");
  }
}

static void test_idle_and_rejected_control() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  LoopbackTransport tx(L2Config{});
  SoftwareSymbolDatapath datapath;
  RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, kTestWindows, 1);
  cplane_section_type0_parameters idle{};
  idle.radio_hdr = {Direction::downlink, filter_index_type::standard_channel_filter, 0, slot_point(1, 0)};
  idle.scs = subcarrier_spacing::kHz30;
  idle.cp = cyclic_prefix::NORMAL;
  idle.section_fields.common_fields = {7, 0, 1, 0xfff, 1};
  auto extended = referenceCplane(idle, 0);
  extended[26] |= 0x80;
  extended.insert(extended.end(), {0x89, 1, 0, 0, 7, 1, 0, 0});
  ecpriBuilder().build_control_packet(extended, {0, 0x80});
  ru.process(extended, 0);
  UplaneMessage up;
  up.dir = Direction::downlink;
  up.section_id = 7;
  up.prbs = makeGrid(1);
  ru.process(referenceUplaneSections({up}, 0), 0);
  check(ru.stats().cplane_idle == 1 && !ru.stats().cplane_dl && !ru.stats().dropped_invalid &&
        !datapath.takeDownlink(0, up.slot), "ST0 is received and counted without scheduling a grant");
  cplane_section_type1_parameters cp{};
  cp.radio_hdr = idle.radio_hdr;
  cp.section_fields.common_fields = idle.section_fields.common_fields;
  for (unsigned beam : {0x8000u, 1u, 0x100u}) {
    auto bad = referenceCplaneSections(std::vector{cp, cp}, 0);
    bad[30] = beam >> 8;
    bad[31] = beam;
    ru.process(bad, 0);
  }
  check(ru.stats().dropped_invalid == 3 && !ru.stats().cplane_dl && !ru.stats().dropped_capacity,
        "ef and beamId in later sections reject the whole message before any grant is posted");
  ru.process(referenceCplane(cp, 0), 0);
  ru.process(referenceUplaneSections({up}, 0, 1), 0);
  check(datapath.takeDownlink(0, up.slot).has_value() && !ru.stats().dropped_capacity,
        "ignored and invalid C-plane messages leave the grant capacity available");
}

static void test_short_prach_cp() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  for (unsigned cp_length : {0u, 144u}) {
    LoopbackTransport tx(L2Config{});
    SoftwareSymbolDatapath datapath;
    RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, kTestWindows, 64);
    cplane_section_type3_parameters cp{};
    cp.radio_hdr = {Direction::uplink, filter_index_type::ul_prach_preamble_short_30kHz, 0, slot_point(1, 5, 0, 0)};
    cp.section_fields.common_fields = {1, 0, 12, 0xfff, 1};
    cp.compr_params = {compression_type::BFP, 9};
    cp.scs = cplane_scs::kHz30;
    cp.fft_size = cplane_fft_size::fft_1024;
    cp.time_offset = 144;  // CP is included in timeOffset for short formats.
    cp.cpLength = cp_length;
    auto request = referenceCplane(cp, 4);
    supplyForGrant(datapath, 4, request, makeGrid(12));
    const auto air = Timing(30, 0).symbolTimeNs({5, 0, 0, 0});
    ru.process(request, air - 100'000);
    ru.advance(air + 10'000);
    check(ru.stats().dropped_invalid == unsigned(cp_length != 0) &&
          tx.outbox().size() == unsigned(cp_length == 0), "short PRACH accepts zero CP and refuses explicit CP");
  }
}

static void test_runtime_formats() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  for (const auto& format : iqFormats(refConfig(), false)) {
    Json cfg = refConfig();
    // All endpoints coexist with different formats. Only the exercised data
    // pair and PRACH endpoint use this iteration's configured format.
    for (const char* name : {"tx0", "rx0", "prach0"}) {
      auto& c = cfg.obj["activation"].obj["endpoints"].obj[name].obj["compression"].obj;
      c["method"].str = format.compression.type == compression_type::none ? "none" : "bfp";
      c["bitwidth"].num = format.compression.data_width;
      c["static"].b = format.static_header;
    }
    LoopbackTransport tx(L2Config{});
    SoftwareSymbolDatapath datapath;
    RuSession ru(cfg, cfg["activation"], tx, datapath, kTestWindows, 64);
    for (const auto& wire : iqFormats(cfg, false)) {
      if (wire.static_header != format.static_header ||
          (format.static_header && (wire.compression.type != format.compression.type ||
                                    wire.compression.data_width != format.compression.data_width))) continue;
      UplaneMessage dl;
      dl.dir = Direction::downlink;
      dl.slot = {7, 0, 0, 0};
      dl.static_compression = wire.static_header;
      dl.compr_method = wire.compression.type;
      dl.compr_width = wire.compression.data_width;
      dl.prbs = makeGrid(12);
      // Full-scale values exactly representable at every supported BFP width.
      dl.prbs[0].fill(-32768);
      dl.prbs[1].fill(32512);
      const auto air = Timing(30, 0).symbolTimeNs(dl.slot);
      auto control = downlinkGrant(dl, 0);
      control[14] = 0x92;  // DL udCompHdr must be ignored, even unsupported.
      ru.process(control, air - 100'000);
      ru.process(referenceUplaneSections({dl}, 0), air - 100'000);
      auto received = datapath.takeDownlink(0, dl.slot);
      check(received && received->fragment.prbs == dl.prbs, "every endpoint format decodes DL at identical full scale");
      // Expire this grant before trying the next dynamic format at its symbol.
      ru.advance(air + 1);
      for (bool prach : {false, true}) {
        cplane_section_type1_parameters ul{};
        ul.radio_hdr = {Direction::uplink, filter_index_type::standard_channel_filter, 0, slot_point(1, 8, 0, 0)};
        ul.section_fields.common_fields = {3, 0, 12, 0xfff, 1};
        ul.compr_params = wire.compression;
        std::vector<uint8_t> request;
        const uint16_t eaxc = prach ? 4 : 0;
        if (prach) {
          cplane_section_type3_parameters cp{};
          cp.radio_hdr = ul.radio_hdr;
          cp.radio_hdr.filter_index = filter_index_type::ul_prach_preamble_short_30kHz;
          cp.section_fields.common_fields = ul.section_fields.common_fields;
          cp.compr_params = wire.compression;
          cp.scs = cplane_scs::kHz30;
          cp.fft_size = cplane_fft_size::fft_1024;
          request = referenceCplane(cp, eaxc, 0, format.static_header);
        } else request = referenceCplane(ul, eaxc, 0, format.static_header);
        supplyForGrant(datapath, eaxc, request, dl.prbs);
        const auto ul_air = Timing(30, 0).symbolTimeNs({8, 0, 0, 0});
        const auto before = tx.outbox().size();
        ru.process(request, ul_air - 100'000);
        ru.advance(ul_air);
        check(tx.outbox().size() == before + 1, "each format encodes ordinary UL and PRACH");
        const auto& frame = tx.outbox().back();
        auto packet = admitL2(reversePeers(L2Config{}), frame.data(), frame.size());
        Reader r{packet->data(), packet->size()};
        check(readEcpri(r).has_value(), "format UL eCPRI parsed");
        auto decoder = uplaneDecoder(dl.scs, 273, wire.static_header, wire.compression.data_width, wire.compression.type);
        auto decoded = parseUplane(r, *decoder, Direction::uplink);
        check(decoded && decoded->front().compr_method == wire.compression.type &&
              decoded->front().compr_width == wire.compression.data_width && decoded->front().prbs == dl.prbs,
              "UL format follows static endpoint or dynamic C-plane and preserves full scale");
      }
    }
  }
}

static void test_bounded_control_late_margin() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  const SlotSymbol symbol{5, 0, 0, 2};
  const auto air = Timing(30, 0).symbolTimeNs(symbol);
  for (int64_t margin : {0, 1000})
    for (bool dl : {false, true})
      for (int64_t offset : {-200'004, -200'000, -50'000, -49'732, -49'000, -48'996}) {
        const RuWindows windows{{-200'000, -50'000}, {-200'000, -50'000},
                                {-100'000, -25'000}, {0, 100'000}, margin};
        LoopbackTransport tx(L2Config{});
        SoftwareSymbolDatapath datapath;
        RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, windows, 64);
        cplane_section_type1_parameters cp{};
        cp.radio_hdr = {dl ? Direction::downlink : Direction::uplink,
                       filter_index_type::standard_channel_filter, symbol.symbol, slot_point(1, 5, 0, 0)};
        cp.section_fields.common_fields = {3, 0, 1, 0xfff, 1};
        cp.compr_params = {compression_type::BFP, 9};
        auto request = referenceCplane(cp, 0);
        supplyForGrant(datapath, 0, request, makeGrid(1));
        ru.process(request, air + offset);
        const bool served = offset >= -200'000 && offset <= -50'000 + margin;
        if (dl) {
          UplaneMessage up;
          up.dir = Direction::downlink; up.slot = symbol; up.section_id = 3; up.prbs = makeGrid(1);
          ru.process(referenceUplaneSections({up}, 0), air - 30'000);
          check(datapath.takeDownlink(0, symbol).has_value() == served, "bounded late CP service authorizes DL");
        } else {
          ru.advance(air);
          check((!tx.outbox().empty()) == served, "bounded late CP service authorizes UL");
        }
        const auto& stats = ru.stats().eaxc.at(0).control;
        check(stats.on_time == unsigned(offset >= -200'000 && offset <= -50'000) &&
              stats.early == unsigned(offset < -200'000) && stats.late == unsigned(offset > -50'000),
              "declared window accounting is unchanged by service headroom");
      }
}

static void test_window_discipline_and_zero_mask() {
  using namespace ocudu;
  using namespace ocudu::ofh;
  const RuWindows windows{{-200'000, -50'000}, {-200'000, -50'000}, {-100'000, -25'000}, {0, 100'000}};
  const SlotSymbol symbol{5, 0, 0, 2};
  const auto air = Timing(30, 0).symbolTimeNs(symbol);
  for (bool dl : {false, true})
    // A fabric clock is about 4 ns; sub-clock outside stamps may map to the edge.
    for (int64_t offset : {-200'004, -200'000, -50'000, -49'996}) {
      LoopbackTransport tx(L2Config{});
      SoftwareSymbolDatapath datapath;
      RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, windows, 64);
      cplane_section_type1_parameters cp{};
      cp.radio_hdr = {dl ? Direction::downlink : Direction::uplink,
                     filter_index_type::standard_channel_filter, symbol.symbol, slot_point(1, 5, 0, 0)};
      cp.section_fields.common_fields = {3, 0, 1, 0xfff, 1};
      cp.compr_params = {compression_type::BFP, 9};
      auto request = referenceCplane(cp, 0);
      supplyForGrant(datapath, 0, request, makeGrid(1));
      ru.process(request, air + offset);
      const bool valid = offset >= -200'000 && offset <= -50'000;
      if (dl) {
        UplaneMessage up;
        up.dir = Direction::downlink;
        up.slot = symbol;
        up.section_id = 3;
        up.prbs = makeGrid(1);
        ru.process(referenceUplaneSections({up}, 0), air - 30'000);
        check(datapath.takeDownlink(0, symbol).has_value() == valid, "only in-window DL control authorizes IQ");
      } else {
        ru.advance(air);
        check((!tx.outbox().empty()) == valid, "out-of-window UL control never emits IQ");
      }
      const auto& port = ru.stats().eaxc.at(0);
      check(port.control.received == 1 && port.control.on_time == unsigned(valid) &&
            port.control.early == unsigned(offset < -200'000) && port.control.late == unsigned(offset > -50'000) &&
            port.data.on_time == unsigned(dl), "data and control window counters are independent per eAxC");
    }
  for (int64_t offset : {-100'004, -100'000, -25'000, -24'996}) {
    LoopbackTransport tx(L2Config{});
    SoftwareSymbolDatapath datapath;
    RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, windows, 64);
    UplaneMessage up;
    up.dir = Direction::downlink;
    up.slot = symbol;
    up.prbs = makeGrid(1);
    ru.process(downlinkGrant(up, 0), air - 150'000);
    ru.process(referenceUplaneSections({up}, 0), air + offset);
    check(datapath.takeDownlink(0, symbol).has_value() == (offset >= -100'000 && offset <= -25'000),
          "DL IQ outside either window edge is dropped");
  }
  for (auto direction : {Direction::downlink, Direction::uplink}) {
    LoopbackTransport tx(L2Config{});
    SoftwareSymbolDatapath datapath;
    RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, windows, 64);
    cplane_section_type1_parameters cp{};
    cp.radio_hdr = {direction, filter_index_type::standard_channel_filter, symbol.symbol, slot_point(1, 5, 0, 0)};
    cp.section_fields.common_fields = {3, 0, 1, 0, 1};
    cp.compr_params = {compression_type::BFP, 9};
    auto request = referenceCplane(cp, 0);
    supplyForGrant(datapath, 0, request, makeGrid(1));
    std::vector<cplane_section_type1_parameters> descriptions(SoftwareSymbolDatapath::kMaxSectionsPerSymbol + 1, cp);
    ru.process(referenceCplaneSections(descriptions, 0), air - 100'000);
    UplaneMessage up;
    up.dir = Direction::downlink;
    up.slot = symbol;
    up.section_id = 3;
    up.prbs = makeGrid(1);
    if (direction == Direction::downlink) {
      ru.process(referenceUplaneSections({up}, 0), air - 30'000);
      check(!datapath.takeDownlink(0, symbol), "zero reMask cannot authorize DL IQ");
    }
    ru.advance(air);
    check(tx.outbox().empty() && !ru.stats().dropped_invalid && !ru.stats().datapath_miss &&
          ru.stats().dropped_grant == 1 && ru.stats().eaxc.at(0).corrupt == unsigned(direction == Direction::downlink),
          "zero masks consume section capacity without IQ; unexpected DL IQ is a corrupt message");
  }
  // Malformed bodies retain their eAxC, plane, sequence and window accounting.
  LoopbackTransport tx(L2Config{});
  SoftwareSymbolDatapath datapath;
  RuSession ru(refConfig(), refConfig()["activation"], tx, datapath, windows, 64);
  UplaneMessage up;
  up.dir = Direction::downlink;
  up.slot = symbol;
  up.prbs = makeGrid(1);
  auto cp = downlinkGrant(up, 0);
  cp.back() = 1;  // unsupported beam ID
  ru.process(cp, air - 100'000);
  ecpriBuilder().build_control_packet(cp, {0, 0x0280});
  ru.process(cp, air - 100'000);
  auto iq = referenceUplaneSections({up}, 0, 0);
  iq.pop_back();
  ecpriBuilder().build_data_packet(iq, {0, 0x0080});
  ru.process(iq, air - 30'000);
  ecpriBuilder().build_data_packet(iq, {0, 0x0280});
  ru.process(iq, air - 30'000);
  const auto& counters = ru.stats().eaxc.at(0);
  check(counters.corrupt == 4 && counters.data.received == 2 && counters.control.received == 2 &&
        counters.data.on_time == 2 && counters.control.on_time == 2 &&
        counters.data.sequence_errors == 1 && counters.control.sequence_errors == 1,
        "corruption and sequence errors do not erase the message's plane or window counters");
  cplane_section_type1_parameters ul{};
  ul.radio_hdr = {Direction::uplink, filter_index_type::standard_channel_filter, symbol.symbol, slot_point(1, 5, 0, 0)};
  ul.section_fields.common_fields = {1, 0, 1, 0xfff, 1};
  ul.compr_params = {compression_type::BFP, 9};
  auto delayed = referenceCplane(ul, 1);
  supplyForGrant(datapath, 1, delayed, makeGrid(1));
  ru.process(delayed, air - 100'000, air + 100'004);
  check(ru.stats().eaxc.at(1).control.on_time == 1 && tx.outbox().empty() && ru.stats().datapath_miss == 1,
        "RX time classifies the control window; dequeue time cannot revive an expired UL release");
  ru.process(downlinkGrant(up, 0), air - 100'000);
  ru.process(referenceUplaneSections({up}, 0), air - 30'000, air + 1);
  check(!datapath.takeDownlink(0, symbol) && ru.stats().dropped_iq == 1 && !ru.stats().dropped_section &&
        ru.stats().eaxc.at(0).data.on_time == 3,
        "on-time RX dequeued after the DL deadline is refused IQ, preserving its RX window count");
}

static void test_real_config_parses(const char* path) {
  std::FILE* fp = std::fopen(path, "rb");
  if (!fp) { std::printf("(skip real-config parse: %s not found)\n", path); return; }
  std::string text;
  char buf[4096];
  size_t n;
  while ((n = std::fread(buf, 1, sizeof buf, fp)) > 0) text.append(buf, n);
  std::fclose(fp);
  Json cfg = JsonParser::parse(text);
  check(cfg["carrier"]["n_rb"].as_int() == 51, "real config n_rb");
  check(cfg["compression"]["bitwidth"].as_int() == 9, "build codec width");
  check(!cfg.has("eaxc") && !cfg.has("windows_us") && !cfg.has("fronthaul"), "build facts only");
  std::printf("ok real config %s\n", path);
}

// A fabric model: a record FIFO of `fifo` records drained at `drain_ns` per
// record, and the grid's admission rule (4f13180b80): a grant that reaches it
// at or after its deadline (air - 60,993 ns) is refused and counted there.
class FabricModel final : public SymbolDatapath {
 public:
  int64_t clock = 0, drain_ns = 3'000, write_ns = 0;
  unsigned fifo = 256, queued = 0, written = 0, refused_late = 0;
  int64_t drained_at = 0;
  std::vector<IqFormat> supportedFormats(const Json& cfg) const override { return iqFormats(cfg, false); }
  unsigned maxSectionsPerSymbol() const override { return oran::kIpMaxSectionsPerSymbol; }
  unsigned minL2Mtu(const Json& cfg) const override { return SoftwareSymbolDatapath::minL2MtuFor(cfg); }
  void settle() {
    const unsigned done = std::min<int64_t>(queued, (clock - drained_at) / drain_ns);
    queued -= done; drained_at = queued ? drained_at + done * drain_ns : clock;
  }
  unsigned advance(uint64_t time) override { clock = std::max(clock, int64_t(time)); settle(); return 0; }
  bool room(unsigned records) override { settle(); return queued + records <= fifo; }
  std::optional<uint64_t> readClock() override { return clock; }
  Scheduled schedule(uint16_t, const CplaneMessage& grant, SlotSymbol, int64_t air) override {
    if (grant.dir != Direction::downlink) return Scheduled::owned;
    clock += write_ns; settle();
    assert(queued < fifo);
    ++queued; ++written;
    // The grid admits it after the queue ahead of it drains.
    refused_late += clock + int64_t(queued) * drain_ns >= air - 60'993;
    return Scheduled::owned;
  }
};

static std::vector<uint8_t> dlMessage(unsigned sections, unsigned symbols, unsigned start, uint16_t antenna,
                                      ocudu::slot_point slot = ocudu::slot_point(1, 0, 1, 0)) {
  std::vector<ocudu::ofh::cplane_section_type1_parameters> grants;
  for (unsigned section = 0; section < sections; ++section) {
    ocudu::ofh::cplane_section_type1_parameters cp{};
    cp.radio_hdr = {Direction::downlink, ocudu::ofh::filter_index_type::standard_channel_filter, uint8_t(start), slot};
    cp.section_fields.common_fields = {uint16_t(section), uint16_t(section), 51, 0xfff, uint8_t(symbols)};
    cp.compr_params = {ocudu::ofh::compression_type::BFP, 9};
    grants.push_back(cp);
  }
  return referenceCplaneSections(grants, antenna);
}

// A C-plane message's grants are written when it arrives, whole or not at all;
// the session keeps no admission window or per-symbol budget of its own.
static void test_messages_written_on_arrival() {
  constexpr unsigned sections = oran::kIpMaxSectionsPerSymbol, slot_grants = sections * kSymbolsPerSlot;
  const auto cfg = refConfig();
  LoopbackTransport wire(L2Config{});
  Timing timing(30, 0);
  const int64_t air = timing.symbolStartNs(timing.symbolIndex(1'000'000));
  {
    FabricModel fabric;
    RuSession ru(cfg, cfg["activation"], wire, fabric, kTestWindows, 256);
    for (uint16_t antenna : {0, 1}) ru.process(dlMessage(sections, 14, 0, antenna), air - 500'000);
    check(fabric.written == 2 * slot_grants && ru.stats().dropped_grant == 0 && fabric.refused_late == 0,
          "both antennas' whole-slot messages are written on arrival");
    std::vector<RuSession::GrantTrace> traces;
    ru.grantTraces([&](const auto& t) { traces.push_back(t); });
    check(traces.size() == 2 * slot_grants && traces[0].rx_ns == uint64_t(air - 500'000) &&
          traces.back().written_by_ns == uint64_t(fabric.clock), "each grant is traced; one read stamps its message");
  }
  {
    FabricModel fabric;
    fabric.fifo = slot_grants - 1;
    RuSession ru(cfg, cfg["activation"], wire, fabric, kTestWindows, 256);
    ru.process(dlMessage(sections, 14, 0, 0), air - 500'000);
    check(fabric.written == 0 && ru.stats().dropped_grant == slot_grants,
          "a message the FIFO cannot take whole is refused whole and counted");
    ru.process(dlMessage(1, 14, 0, 1), air - 499'000);
    check(fabric.written == 14, "the next message that fits is written");
  }
  {
    FabricModel fabric;
    RuSession ru(cfg, cfg["activation"], wire, fabric, kTestWindows, 256);
    ru.process(dlMessage(sections + 1, 1, 0, 0), air - 100'000);
    check(fabric.written == sections && ru.stats().dropped_grant == 1, "an excess section is refused and counted");
  }
  std::printf("ok messages written on arrival\n");
}

// OCUDU-like 2T2R TDD (DDDDDDDSUU), C-plane 470 us before air (eAxC 1 10 us
// later), served one packet per 10 us loop iteration, with one stall. Board
// costs are assumed (not measured): 3.8 us per grant write, 3 us per record
// for the fabric to take it. A grant is lost only when its message reaches
// the fabric after that grant's deadline: the C-plane lead (470 us) less the
// preparation lead (61 us) and the backlog's writes (one 14-grant message
// ahead, 53 us) is how long the processor may stall: about 350 us here.
static void test_stall_loses_only_grants_past_their_deadline() {
  const auto cfg = refConfig();
  LoopbackTransport wire(L2Config{});
  Timing timing(30, 0);
  std::vector<std::pair<int64_t, std::vector<uint8_t>>> messages;
  unsigned offered = 0;
  for (unsigned n = 0; n != 30; ++n) {
    const unsigned slot = n % 20, sfn = 100 + n / 20, symbols = n % 10 < 7 ? 14 : n % 10 == 7 ? 6 : 0;
    const int64_t air0 = timing.symbolTimeNs({uint16_t(sfn), uint8_t(slot / 2), uint8_t(slot % 2), 0});
    for (uint16_t eaxc = 0; symbols && eaxc != 2; ++eaxc) {
      messages.push_back({air0 - 470'000 + 10'000 * eaxc,
                          dlMessage(1, symbols, 0, eaxc, ocudu::slot_point(1, sfn, slot / 2, slot % 2))});
      offered += symbols;
    }
  }
  std::sort(messages.begin(), messages.end(), [](const auto& a, const auto& b) { return a.first < b.first; });
  const RuWindows windows{{-535'000, -266'000}, {-522'000, -252'000}, {-390'000, -60'000}, {50'000, 450'000}};
  for (int64_t stall : {int64_t(0), int64_t(300'000), int64_t(1'000'000), int64_t(50'000'000)}) {
    FabricModel fabric;
    fabric.write_ns = 3'800;
    RuSession ru(cfg, cfg["activation"], wire, fabric, windows, 256);
    size_t next = 0;
    const int64_t begin = messages.front().first, stalled = begin + 6 * 500'000;
    for (int64_t t = begin; next < messages.size(); t += 10'000) {
      if (t >= stalled && t < stalled + 10'000) t += stall;
      fabric.clock = std::max(fabric.clock, t);
      if (messages[next].first <= t) { ru.process(messages[next].second, messages[next].first, fabric.clock); ++next; }
      else ru.advance(fabric.clock);
    }
    check(fabric.written == offered && ru.stats().dropped_grant == 0, "every grant is written; the daemon drops none");
    check(stall > 300'000 || fabric.refused_late == 0, "a stall shorter than the C-plane lead's margin loses no grant");
    check(stall < 1'000'000 || fabric.refused_late > 0, "a longer stall loses the grants past their deadline");
    std::printf("ok stall %lld us: %u written, %u past their deadline at the fabric\n", (long long)(stall / 1000),
                fabric.written, fabric.refused_late);
  }
}

// Ruling B (a): a late playout record (DacUnderflow) costs its symbol only;
// the session keeps serving, and every other fault record still ends it.
static void test_late_playout_costs_one_symbol(const char* config, const char* deployment_path, const char* activation_path, const char* hardware_path) {
  const auto load = [](const char* path) {
    std::ifstream file(path);
    check(bool(file), "configuration file");
    std::stringstream text;
    text << file.rdbuf();
    return JsonParser::parse(text.str());
  };
  const Json contract = load(config), deployment = load(deployment_path), activation = load(activation_path);
  struct : RadioClock { uint64_t ns = 0; uint64_t gps_ns() override { return ns; } } clock;
  RecordingRecords records;
  const auto hardware = load(hardware_path);
  FabricUplaneDatapath datapath(contract, activation, deployment, hardware, records, clock);
  datapath.arm(activation, deployment);
  LoopbackTransport wire(L2Config{});
  RuSession ru(contract, activation, wire, datapath, ruWindows(deployment), 256);
  Timing timing(30, 0);
  const int64_t first = timing.symbolIndex(1'000'000);
  auto air = [&](int64_t symbol) { return timing.symbolStartNs(first + symbol); };
  ocudu::ofh::cplane_section_type1_parameters cp{};
  cp.radio_hdr = {Direction::downlink, ocudu::ofh::filter_index_type::standard_channel_filter, 0, ocudu::slot_point(1, 0, 1, 0)};
  cp.section_fields.common_fields = {0, 0, 51, 0xfff, 2};
  cp.compr_params = {ocudu::ofh::compression_type::BFP, 9};
  const auto sent = records.sent.size();
  ru.process(referenceCplaneSections(std::vector{cp}, 0), air(0) - 500'000);
  const auto serve = [&](int64_t time) { clock.ns = time; ru.advance(time); };
  check(records.sent.size() == sent + 2, "the message's grants are written on arrival");
  OruRecord underflow{};
  recordField(underflow, oran::kIpRecordKind, oran::kIpStatusDacUnderflow);
  recordField(underflow, oran::kIpFaultEaxcId, 0);
  recordField(underflow, oran::kIpFaultSeconds, 0);
  recordField(underflow, oran::kIpFaultCycles, 245'760);
  records.status.push_back(underflow);
  serve(air(1) - 380'000);
  check(ru.stats().dropped_symbol == 1 && datapath.lastFault() == underflow,
        "a late playout record is a dropped symbol and the service continues");
  OruRecord overrun{};
  recordField(overrun, oran::kIpRecordKind, oran::kIpStatusAdcOverrun);
  records.status.push_back(overrun);
  bool ended = false;
  try { serve(air(1)); } catch (const std::runtime_error&) { ended = true; }
  check(ended && datapath.lastFault() == overrun, "any other fault record still ends the service");
  std::printf("ok late playout costs one symbol\n");
}

int main(int argc, char** argv) {
  test_messages_written_on_arrival();
  test_stall_loses_only_grants_past_their_deadline();
  if (argc > 4) test_late_playout_costs_one_symbol(argv[1], argv[2], argv[3], argv[4]);
  else std::printf("(skip late playout: needs config, deployment and activation paths)\n");
  test_l2_admission();
  test_prach_cp_required();
  test_full_eaxc_session();
  test_reference_compression_and_prach();
  test_runtime_formats();
  test_short_prach_cp();
  test_bounded_control_late_margin();
  test_window_discipline_and_zero_mask();
  test_application_fragments();
  test_multisection_session();
  test_control_fragments_masks_and_symbols();
  test_idle_and_rejected_control();
  test_symbol_identity_is_fail_closed();
  test_downlink_control_association();
  test_unsupported_grants_do_not_consume_samples();
  test_symbol_datapath_loopback();
  std::printf("ok grant-associated software datapath loopback\n");
  test_declared_window_edges_share_fabric_clocks();
  test_rx_window_and_eaxc_drop();
  test_carrier_admission();
  test_future_grant_and_ru_windows();
  test_prach_repetition_timing();
  std::printf("ok rx window + eAxC drop\n");
  test_real_config_parses(argc > 1 ? argv[1] : "ru_config.json");
  std::printf("OK: RU fronthaul termination over loopback\n");
  return 0;
}
