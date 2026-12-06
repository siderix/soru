// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Software-only v14 workaround tests: pinned DU packets and the production
// FIFO writer, with an independent serial immediate-write oracle.
#include <fstream>
#include <sstream>
#include "check.hpp"
#include "fabric_uplane.hpp"
#include "recording_records.hpp"
#include "reference_packets.hpp"
#include "ru_session.hpp"
using namespace nrru;

static Json load(const char* path) {
  std::ifstream file(path);
  std::stringstream text;
  text << file.rdbuf();
  return JsonParser::parse(text.str());
}
struct Clock final : RadioClock {
  uint64_t ns = 0, floor = 0;
  uint64_t gps_ns() override { return ns = std::max(ns, floor); }
};
struct Fixture {
  Clock clock;
  RecordingRecords records;
  LoopbackTransport wire{L2Config{}};
  FabricUplaneDatapath datapath;
  RuSession ru;
  Fixture(const Json& cfg, const Json& activation, const Json& deployment, const Json& hardware, bool on)
      : datapath(cfg, activation, deployment, hardware, records, clock),
        ru(cfg, activation, wire, datapath, {{-500'000, 0}, {-500'000, 0}, {-500'000, 0}, {0, 500'000}}, 256, on) {
    datapath.arm(activation, deployment);
  }
  void process(const std::vector<uint8_t>& packet, uint64_t time) {
    clock.ns = time;
    ru.process(packet, time, time);
  }
  void advance(uint64_t time) { clock.ns = time; ru.advance(time); }
};
static std::vector<uint8_t> packet(bool prach, unsigned eaxc, unsigned symbols = 0) {
  using namespace ocudu;
  using namespace ocudu::ofh;
  if (prach) {
    cplane_section_type3_parameters cp{};
    cp.radio_hdr = {Direction::uplink, filter_index_type::ul_prach_preamble_short_30kHz, 0, slot_point(1, 0, 1, 0)};
    cp.section_fields.common_fields = {0, 0, 12, 0xfff, uint8_t(symbols ? symbols : 12)};
    cp.compr_params = {compression_type::BFP, 9};
    cp.scs = cplane_scs::kHz30;
    cp.fft_size = cplane_fft_size::fft_1024;
    return referenceCplane(cp, eaxc);
  }
  cplane_section_type1_parameters cp{};
  cp.radio_hdr = {Direction::uplink, filter_index_type::standard_channel_filter, 0, slot_point(1, 0, 1, 0)};
  cp.section_fields.common_fields = {0, 0, 12, 0xfff, uint8_t(symbols ? symbols : 14)};
  cp.compr_params = {compression_type::BFP, 9};
  return referenceCplane(cp, eaxc);
}
// The unmodified immediate path: message order, then section order, then each
// section's symbols. This oracle emits real OruRecord bytes through the writer.
static void serial(Fixture& f, const std::vector<uint8_t>& packet, const Timing& timing, uint64_t time) {
  Reader r{packet.data(), packet.size()};
  const auto hdr = readEcpri(r);
  const auto eaxc = std::get<ocudu::ecpri::realtime_control_parameters>(hdr->type_params).rtc_id;
  const auto sections = parseCplane(r);
  for (const auto& cp : *sections) {
    const auto epoch = timing.resolve(cp.slot, cp.dir, time) - timing.airTimeNs(cp.slot, cp.dir);
    for (unsigned k = 0; k != cp.nof_symbols; ++k) {
      auto symbol = cp.slot;
      symbol.symbol += k;
      check(f.datapath.schedule(eaxc, cp, symbol, epoch + timing.acquisitionTimeNs(cp, k)) == Scheduled::owned,
            "serial oracle grant accepted");
    }
  }
}
int main(int argc, char** argv) {
  check(argc == 5, "configuration arguments");
  const auto cfg = load(argv[1]), deployment = load(argv[2]), activation = load(argv[3]), hardware = load(argv[4]);
  const Timing timing(30, uplinkAdvanceNs(activation));
  const auto air = timing.airTimeNs({0, 1, 0, 0}, Direction::uplink);
  const uint64_t first = air - 477'000;
  for (bool prach : {false, true}) {
    const unsigned base = prach ? 4 : 0, count = prach ? 12 : 14, endpoint = prach ? 4 : 2;
    const auto a = packet(prach, base), b = packet(prach, base + 1);
    for (uint64_t gap : {27'000, 80'000}) {
      Fixture f(cfg, activation, deployment, hardware, true);
      const auto start = f.records.sent.size();
      f.process(a, first);
      check(f.records.sent.size() == start, "first antenna waits for partner");
      f.process(b, first + gap);
      check(f.records.sent.size() == start + 2 * count, "paired message writes every grant");
      for (unsigned k = 0; k != count; ++k)
        for (unsigned antenna = 0; antenna != 2; ++antenna) {
          const auto& record = f.records.sent[start + 2 * k + antenna];
          check(recordField(record, oran::kIpGrantEndpoint) == endpoint + antenna &&
                recordField(record, oran::kIpGrantSymbolId) == k, "record order alternates by symbol and antenna");
        }
      f.advance(first + gap + 1);
      check(f.ru.ulInterleaveStats().pairs == 1 && !f.ru.ulInterleaveStats().timeouts &&
            !f.ru.ulInterleaveStats().bypasses && !f.ru.stats().dropped_grant, "pair counter and no lost grants");
      unsigned traces = 0;
      f.ru.frameTraces([&](const auto& trace) {
        check(trace.interleaved && trace.written == count && !trace.remaining && trace.sampled,
              "both frame traces follow all interleaved commits");
        ++traces;
      });
      check(traces == 2, "two input frame identities retained");
    }
    Fixture reversed(cfg, activation, deployment, hardware, true);
    const auto reversed_start = reversed.records.sent.size();
    reversed.process(b, first);
    reversed.process(a, first + 27'000);
    check(recordField(reversed.records.sent[reversed_start], oran::kIpGrantEndpoint) == endpoint &&
          recordField(reversed.records.sent[reversed_start + 1], oran::kIpGrantEndpoint) == endpoint + 1,
          "reverse arrival still uses configured antenna order");
    Fixture refused(cfg, activation, deployment, hardware, true);
    refused.process(a, first);
    refused.records.vacancy = 0;
    refused.process(b, first + 27'000);
    check(refused.ru.stats().dropped_grant == 2 * count && refused.ru.ulInterleaveStats().pairs == 1,
          "each refused paired record is counted exactly once");
    refused.ru.frameTraces([&](const auto& trace) {
      check(trace.refused == count && !trace.written && !trace.remaining && trace.sampled,
            "refusals retire held ownership without fabricating writes");
    });
    Fixture lone(cfg, activation, deployment, hardware, true);
    const auto start = lone.records.sent.size();
    lone.process(a, first);
    lone.advance(first + RuSession::kUlHoldNs - 1);
    check(lone.records.sent.size() == start, "no lone emission before HOLD");
    lone.advance(first + RuSession::kUlHoldNs);
    check(lone.records.sent.size() == start + count && lone.ru.ulInterleaveStats().timeouts == 1,
          "lone message emits at HOLD");
    Fixture delayed(cfg, activation, deployment, hardware, true);
    delayed.clock.floor = first + 100'000;
    delayed.process(a, first);
    delayed.advance(first + RuSession::kUlHoldNs - 1);
    check(delayed.records.sent.size() == start, "parsing cost does not prematurely expire HOLD");
    delayed.advance(first + RuSession::kUlHoldNs);
    check(delayed.records.sent.size() == start + count && delayed.ru.ulInterleaveStats().timeouts == 1,
          "parsing cost cannot restart the dequeue-anchored HOLD budget");
    Fixture canceled(cfg, activation, deployment, hardware, true);
    canceled.process(a, first);
    auto inactive = activation;
    for (auto& endpoint : inactive.obj["endpoints"].obj) endpoint.second.obj["active"].b = false;
    canceled.ru.setActive(inactive);
    canceled.advance(first + RuSession::kUlHoldNs);
    check(canceled.records.sent.size() == start && canceled.ru.stats().dropped_grant == count,
          "canceling session-held grants counts them without releasing unissued datapath resources");
    Fixture bypass(cfg, activation, deployment, hardware, true);
    const auto lead = air - RuSession::kUlHoldNs - RuSession::kUlMinLeadNs + 1;
    bypass.process(a, lead);
    check(bypass.records.sent.size() == start + count && bypass.ru.ulInterleaveStats().bypasses == 1,
          "minimum-lead guard bypasses holding");
    Fixture off(cfg, activation, deployment, hardware, false), original(cfg, activation, deployment, hardware, false);
    off.process(a, first);
    check(off.records.sent.size() == start + count, "off switch emits the first message immediately");
    off.process(b, first + 80'000);
    serial(original, a, timing, first);
    serial(original, b, timing, first + 80'000);
    check(off.records.sent == original.records.sent && !off.ru.ulInterleaveStats().pairs &&
          !off.ru.ulInterleaveStats().timeouts && !off.ru.ulInterleaveStats().bypasses,
          "off switch is byte-identical to the original immediate record order");
  }
  // Different kinds cannot pair, even for the same physical slot.
  Fixture mixed(cfg, activation, deployment, hardware, true);
  mixed.process(packet(false, 0), first);
  mixed.process(packet(true, 4), first + 27'000);
  mixed.advance(first + 147'000);
  check(!mixed.ru.ulInterleaveStats().pairs && mixed.ru.ulInterleaveStats().timeouts == 2,
        "UL and PRACH are independent pairing kinds");
  std::printf("PASS bounded UL/PRACH interleave, lead guard, timeout, serial bytes and trace\n");
}
