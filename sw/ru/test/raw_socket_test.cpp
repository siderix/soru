// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
#include <chrono>
#include <cstdio>
#include <thread>

#include "raw_socket.hpp"

using namespace nrru;

int main(int argc, char** argv) {
  if (argc != 3 && argc != 4) return 2;
  const bool expect_rejection = argc == 4;
  L2Config cfg{parseMac("02:00:00:00:00:01"),
               parseMac("02:00:00:00:00:02"), 5, 7};
  RawSocketTransport receiver(argv[1], cfg, RxStamp::kernel);
  auto wrong_cfg = reversePeers(cfg);
  wrong_cfg.vlan_up = 9;
  RawSocketTransport wrong_sender(argv[2], wrong_cfg, RxStamp::kernel);
  RawSocketTransport sender(argv[2], reversePeers(cfg), RxStamp::kernel);
  const std::vector<uint8_t> expected{1, 2, 3, 4};
  SystemRadioClock clock;
  const auto before = clock.gps_ns();
  wrong_sender.send({9});
  sender.send(expected);
  std::vector<uint8_t> received;
  for (unsigned retry = 0; retry != 100 && !receiver.poll(received); ++retry)
    std::this_thread::sleep_for(std::chrono::milliseconds(1));
  if (expect_rejection ? !received.empty() : received != expected) {
    std::fprintf(stderr, "FAIL: tagged raw-socket payload not admitted\n");
    return 1;
  }
  if (!expect_rejection && (!receiver.receiveTimeNs() || *receiver.receiveTimeNs() < before ||
                            *receiver.receiveTimeNs() > clock.gps_ns())) {
    std::fprintf(stderr, "FAIL: RX timestamp is outside the send/receive interval\n");
    return 1;
  }
  return 0;
}
