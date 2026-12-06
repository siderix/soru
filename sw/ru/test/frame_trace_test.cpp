// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Ring-host trace: production FIFO writes, an independently costed clock,
// and whole-message admission. D120's original tests remain untouched.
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
  check(bool(file), "fixture file");
  std::stringstream text;
  text << file.rdbuf();
  return JsonParser::parse(text.str());
}
struct Clock final : RadioClock {
  uint64_t ns = 0;
  unsigned reads = 0;
  uint64_t gps_ns() override { ++reads; return ns; }
};
struct TimedRecords final : RecordFifo {
  Clock& clock;
  RecordingRecords storage;
  bool consume = false;
  explicit TimedRecords(Clock& c) : clock(c) {}
  uint32_t read(unsigned offset) override { return storage.read(offset); }
  void write(unsigned offset, uint32_t value) override {
    storage.write(offset, value);
    if (offset != 0x14) return;
    const auto kind = recordField(storage.sent.back(), oran::kIpRecordKind);
    if (kind != oran::kIpCommandDl && kind != oran::kIpCommandUl && kind != oran::kIpCommandPrach) return;
    clock.ns += 1000;  // Independent 1 us grant-write cost, not a board estimate.
    if (consume) storage.vacancy -= oran::kIpRecordWords;
  }
};
struct Fixture {
  Clock clock;
  TimedRecords records{clock};
  LoopbackTransport wire{L2Config{}};
  FabricUplaneDatapath datapath;
  RuSession ru;
  Fixture(const Json& cfg, const Json& activation, const Json& deployment, const Json& hardware, bool interleave = false)
      : datapath(cfg, activation, deployment, hardware, records, clock),
        ru(cfg, activation, wire, datapath, {{-500'000, 0}, {-500'000, 0}, {-500'000, 0}, {0, 500'000}},
           256, interleave) {
    datapath.arm(activation, deployment);
    clock.reads = 0;
  }
  void process(const std::vector<uint8_t>& packet, uint64_t rx, uint64_t dequeue) {
    clock.ns = dequeue;
    ru.process(packet, rx, dequeue);
  }
  std::vector<RuSession::FrameTrace> frames() const {
    std::vector<RuSession::FrameTrace> result;
    ru.frameTraces([&](const auto& frame) { result.push_back(frame); });
    return result;
  }
};
static std::vector<uint8_t> packet(Direction direction, uint16_t eaxc, unsigned count = 2, uint8_t seq = 37) {
  ocudu::ofh::cplane_section_type1_parameters cp{};
  cp.radio_hdr = {direction, ocudu::ofh::filter_index_type::standard_channel_filter, 0,
                 ocudu::slot_point(1, 0, 1, 0)};
  cp.section_fields.common_fields = {0, 0, 1, 0xfff, uint8_t(count)};
  cp.compr_params = {ocudu::ofh::compression_type::BFP, 9};
  return referenceCplane(cp, eaxc, seq);
}
int main(int argc, char** argv) {
  check(argc == 5, "configuration arguments");
  const auto cfg = load(argv[1]), deployment = load(argv[2]), activation = load(argv[3]), hardware = load(argv[4]);
  Fixture f(cfg, activation, deployment, hardware);
  const auto start = f.records.storage.sent.size();
  const uint64_t rx = 550'000, dequeue = 551'000;
  f.process(packet(Direction::downlink, 0), rx, dequeue);
  auto frames = f.frames();
  check(f.records.storage.sent.size() == start + 2 && f.clock.reads == 1,
        "the whole DL message commits now and takes exactly one post-message clock read");
  check(frames.size() == 1 && frames[0].eaxc == 0 && frames[0].sequence == 37 && frames[0].phc &&
        frames[0].rx_ns == rx && frames[0].dequeue_ns == dequeue && frames[0].written == 2 &&
        !frames[0].refused && !frames[0].remaining && frames[0].sampled &&
        frames[0].last_commit_by_ns == dequeue + 2000,
        "frame identity and last-write bound describe both immediately committed grants");
  unsigned grants = 0;
  f.ru.grantTraces([&](const auto& grant) {
    check(grant.outcome == RuSession::GrantTrace::Outcome::written &&
          grant.written_by_ns == frames[0].last_commit_by_ns,
          "both grant traces share the frame's post-message bound");
    ++grants;
  });
  check(grants == 2, "each written DL grant remains traced");
  const auto& latency = f.ru.frameLatency();
  check(latency.received == 1 && latency.committed == 1 && latency.max_queue_ns == 1000 &&
        latency.max_commit_ns == 3000 && latency.max_service_ns == 2000 &&
        latency.queue[0] == 1 && latency.commit[0] == 1 && latency.service[0] == 1,
        "independent FIFO timing populates exact maxima and histogram counts");
  f.process(packet(Direction::uplink, 0), rx + 10'000, dequeue + 10'000);
  frames = f.frames();
  check(f.clock.reads == 2 && frames[1].sampled && frames[1].written == 2 &&
        frames[1].last_commit_by_ns == dequeue + 12'000 && latency.committed == 2,
        "an immediate UL message also receives one post-message bound");
  f.clock.ns = 700'000;
  f.ru.advance(f.clock.ns);
  check(f.records.storage.sent.size() == start + 4 && f.clock.reads == 2 &&
        f.frames()[0].last_commit_by_ns == dequeue + 2000,
        "advance neither meters DL writes nor replaces their bound with a later loop clock");
  Fixture refused(cfg, activation, deployment, hardware);
  refused.records.storage.vacancy = oran::kIpRecordWords;
  refused.process(packet(Direction::downlink, 0), rx, dequeue);
  const auto rejected = refused.frames().front();
  check(refused.records.storage.sent.size() == start && refused.ru.stats().dropped_grant == 2 &&
        rejected.refused == 2 && !rejected.written && !rejected.last_commit_by_ns && rejected.sampled &&
        refused.clock.reads == 0, "whole-message refusal writes nothing and fabricates no commit timestamp");
  Fixture untimed(cfg, activation, deployment, hardware);
  untimed.clock.ns = dequeue;
  untimed.ru.process(packet(Direction::downlink, 0), rx, dequeue, false, false);
  check(untimed.ru.stats().dropped_untimed == 1 && !untimed.frames()[0].phc &&
        !untimed.frames()[0].written && !untimed.frames()[0].last_commit_by_ns,
        "diagnostic fallback time cannot authorize an unstamped frame");
  for (unsigned i = 0; i != 1024; ++i) f.process({0, 2}, 1'000'000, 1'001'000);
  frames = f.frames();
  check(frames.size() == 1024 && frames.front().id == 3 && frames.back().id == 1026 &&
        latency.received == 1026 && latency.committed == 2 && !latency.overwritten_pending,
        "1024-frame history wraps without losing per-run aggregates");
  Fixture partial_room(cfg, activation, deployment, hardware, true);
  partial_room.records.consume = true;
  partial_room.records.storage.vacancy = 20 * oran::kIpRecordWords;
  const Timing timing(30, uplinkAdvanceNs(activation));
  const auto first = timing.airTimeNs({0, 1, 0, 0}, Direction::uplink) - 477'000;
  partial_room.process(packet(Direction::uplink, 0, 14), first, first);
  partial_room.process(packet(Direction::uplink, 1, 14), first + 80'000, first + 80'000);
  frames = partial_room.frames();
  check(partial_room.records.storage.sent.size() == start + 14 && frames[0].written == 14 &&
        frames[1].refused == 14 && !frames[1].written && !frames[0].interleaved && !frames[1].interleaved &&
        partial_room.ru.stats().dropped_grant == 14 && partial_room.ru.ulInterleaveStats().bypasses == 1 &&
        !partial_room.ru.ulInterleaveStats().pairs,
        "limited pair capacity preserves individual whole-message admission without avoidable extra refusal");
  std::printf("PASS whole-message frame trace, shared clock, refusal, ring wrap and UL dispatch admission\n");
}
