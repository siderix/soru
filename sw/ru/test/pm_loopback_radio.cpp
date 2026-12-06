// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Unprivileged PM traffic fixture: production L2, reference packet builders,
// RuSession and software radio. Only the port timestamps/radio time are modeled.
#define main daemon_main_for_test
#include "../src/ru_daemon.cpp"
#undef main
#include <thread>
#include "reference_packets.hpp"
#include "check.hpp"
using namespace nrru;
int main(int argc, char** argv) {
  check(argc == 4 || argc == 6, "PM loopback config deployment activation [scenario mode]");
  const auto cfg = loadJson(argv[1], "siderix-nr-carrier-v1");
  const auto dep = loadJson(argv[2], "siderix-nr-ru-deployment-v5");
  const auto activation = loadJson(argv[3], "siderix-nr-ru-activation-v1");
  L2Config l2{parseMac("02:00:00:00:00:01"), parseMac("02:00:00:00:00:02"), 5, 5};
  LoopbackTransport wire(l2);
  SoftwareSymbolDatapath radio;
  RuSession ru(cfg, activation, wire, radio, ruWindows(dep), 256);
  ServiceIo io;
  SystemRadioClock wall;
  const Timing timing(30, uplinkAdvanceNs(activation));
  uint8_t cp_seq[2][2]{}, up_seq[2]{};
  unsigned batches = 0;
  const bool lifecycle = argc == 6, inactive = lifecycle && std::string(argv[5]) == "inactive";
  const auto receive = [&](const std::vector<uint8_t>& packet, uint64_t when) {
    wire.inject(packet, 5);
    std::vector<uint8_t> input;
    check(wire.poll(input), "real L2 loopback admits stimulus");
    ru.process(input, when);
  };
  for (int number : {SIGTERM, SIGINT}) std::signal(number, [](int) { stop_requested = 1; });
  if (lifecycle) {
    const unsigned active = endpointEaxcs(activation, "tx", true).size() + endpointEaxcs(activation, "rx", true).size();
    check(inactive == !active, "managed process flags match carrier activation");
    std::printf("ru_daemon: lifecycle fixture %s pid=%ld\n", argv[5], long(getpid()));
    std::fflush(stdout);
  } else printPm(ru.stats(), io, wall.gps_ns());
  while (!stop_requested) {
    std::this_thread::sleep_for(std::chrono::milliseconds(200));
    if (lifecycle) {
      std::string mode;
      std::ifstream(argv[4]) >> mode;
      if (mode == "failed") return 2;
      if (mode == "lost") {
        if (inactive) printPm(ru.stats(), io, wall.gps_ns(), nullptr, true, false);
        continue;
      }
      if (mode != "traffic") {
        if (inactive) printPm(ru.stats(), io, wall.gps_ns(), nullptr, true);
        continue;
      }
    }
    const SlotSymbol symbol{uint16_t(batches % 100), 1, 0, 0};
    const auto air = timing.airTimeNs(symbol, Direction::downlink);
    std::vector<std::pair<uint64_t, std::vector<uint8_t>>> incoming;
    for (unsigned ant = 0; ant != 2; ++ant) {
      for (unsigned direction = 0; direction != 2; ++direction) {
        ocudu::ofh::cplane_section_type1_parameters cp{};
        const auto dir = direction ? Direction::uplink : Direction::downlink;
        const auto cp_air = timing.airTimeNs(symbol, dir);
        cp.radio_hdr = {dir, ocudu::ofh::filter_index_type::standard_channel_filter, 0,
                       ocudu::slot_point(1, symbol.sfn, 1, 0)};
        cp.section_fields.common_fields = {0, 0, 1, 0xfff, 1};
        cp.compr_params = {ocudu::ofh::compression_type::BFP, 9};
        for (uint64_t lead : {600'000ULL, 400'000ULL, 399'000ULL, 100'000ULL}) {
          if (lead == 399'000) ++cp_seq[ant][direction];
          incoming.emplace_back(cp_air - lead, referenceCplane(cp, ant, cp_seq[ant][direction]++));
        }
      }
      UplaneMessage data;
      data.dir = Direction::downlink; data.slot = symbol; data.compr_width = 9;
      data.prbs.resize(1);
      for (uint64_t lead : {500'000ULL, 200'000ULL, 10'000ULL}) {
        std::vector<uint8_t> bytes;
        if (lead == 200'000) ++up_seq[ant];
        buildUplane(bytes, ant, up_seq[ant]++, data);
        incoming.emplace_back(air - lead, std::move(bytes));
      }
    }
    std::stable_sort(incoming.begin(), incoming.end(), [](const auto& a, const auto& b) { return a.first < b.first; });
    if (lifecycle) {
      wire.inject(incoming.front().second, 6);
      std::vector<uint8_t> rejected;
      check(!wire.poll(rejected), "foreign VLAN is not part of a measured flow");
    }
    for (const auto& event : incoming) receive(event.second, event.first);
    ++batches;
    check(ru.stats().windows(false).early == batches * 2 && ru.stats().windows(false).late == batches * 2 &&
          ru.stats().windows(true).early == batches * 4 && ru.stats().windows(true).late == batches * 4,
          "software path alone owns expected early/late counts");
    if (inactive) {
      check(ru.pendingSymbols() == 0 && wire.outbox().empty(),
            "inactive observation never issues grants, downlink IQ or transmitted packets");
    }
    if (!lifecycle || inactive) printPm(ru.stats(), io, wall.gps_ns(), nullptr, inactive);
    radio.discardDownlink();
  }
  io.flush();
}
