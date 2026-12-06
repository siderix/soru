// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Live telemetry consumes the existing ACK/counter protocol without waiting.
#include <fstream>
#include <sstream>
#include "check.hpp"
#include "fabric_uplane.hpp"
#include "recording_records.hpp"
using namespace nrru;
static Json load(const char* path) {
  std::ifstream f(path); check(bool(f), "PM fixture input"); std::stringstream s; s << f.rdbuf(); return JsonParser::parse(s.str());
}
struct Clock final : RadioClock { uint64_t gps_ns() override { return 0; } };
int main(int argc, char** argv) {
  check(argc == 5, "config deployment activation hardware");
  const auto cfg = load(argv[1]), dep = load(argv[2]), activation = load(argv[3]), hardware = load(argv[4]);
  Clock clock; RecordingRecords records;
  FabricUplaneDatapath radio(cfg, activation, dep, hardware, records, clock);
  radio.arm(activation, dep);
  records.counter_value = 123;
  const auto before = records.sent.size();
  check(radio.requestCounters() && records.sent.size() == before + 1 && !radio.takeCounters(),
        "one command posted with no wait or premature publication");
  check(!radio.requestCounters(), "one snapshot in flight");
  auto ack = records.status.back(); records.status.pop_back();
  radio.advance(0);
  check(!radio.takeCounters(), "counter words alone do not publish before ACK");
  records.status.push_back(ack);
  radio.advance(0);
  check(radio.takeCounters() && !radio.takeCounters(), "one coherent snapshot published once");
  RuStats sample;
  sample.eaxc[0].control.early = 7;
  sample.eaxc[123].data.early = 999;
  radio.windowCounters(sample);
  // Hardware PL owns both U-plane and C-plane windows: eAxC 0 maps to both tx0 and rx0 (2*123 = 246 control).
  check(sample.eaxc[0].data.early == 123 && sample.eaxc[1].data.late == 123 &&
        sample.eaxc[0].data.on_time == 123 && sample.eaxc[0].control.early == 246 &&
        sample.eaxc[0].control.on_time == 246 && sample.eaxc[0].control.late == 246 &&
        sample.eaxc[0].control.sequence_errors == 246 &&
        sample.cplane_dl == 7 * 123 && !sample.eaxc[123].data.early && !sample.eaxc[123].control.early,
        "hardware replaces both data and control windows from PL counters");
  records.vacancy = 0;
  check(!radio.requestCounters() && radio.snapshotRefused() == 2, "full FIFO snapshot refused and counted");
  records.vacancy = 512;
  check(radio.requestCounters(), "later snapshot can be posted");
  // No ACK yet. Ordinary grants still proceed with their own stream ordinals.
  ack = records.status.back(); records.status.pop_back();
  CplaneMessage grant;
  grant.dir = Direction::downlink; grant.section_type = SectionType::type1;
  grant.nof_symbols = 1; grant.nof_prb = 1; grant.re_mask = 0xfff;
  check(radio.schedule(0, grant, {0,1,0,0}, 1'000'000) == Scheduled::owned, "snapshot wait never holds grant writes");
  records.status.push_back(ack);radio.advance(0);
  check(radio.takeCounters(), "saved ACK ordinal remains valid after later grants");
  check(radio.requestCounters(), "incomplete snapshot fixture");
  records.status.pop_front();
  bool refused = false;
  try { radio.advance(0); } catch (const std::runtime_error& error) {
    refused = std::string(error.what()) == "O-RU incomplete live counter snapshot";
  }
  check(refused && !radio.takeCounters(), "incomplete report set refuses instead of publishing stale fields");
}
