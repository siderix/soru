// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// CUS 5.1: priority-tagged frames are always received; TX keeps its VLAN.
#include "check.hpp"
#include "transport.hpp"
using namespace nrru;
int main() {
  const L2Config cfg{parseMac("02:00:00:00:00:01"), parseMac("02:00:00:00:00:02"), 7, 5};
  const std::vector<uint8_t> body{1,2,3};
  for (unsigned pcp = 0; pcp != 8; ++pcp) {
    auto frame = buildL2(reversePeers(cfg), 0, body);
    frame[14] = pcp << 5;
    check(admitL2(cfg, frame.data(), frame.size()) == body, "all priority PCP values admitted inline");
    auto stripped = frame;
    stripped.erase(stripped.begin()+12, stripped.begin()+16);
    check(admitL2(cfg, stripped.data(), stripped.size(), VlanAux{uint16_t(pcp << 13),kVlanTpid}) == body,
          "all priority PCP values admitted from AUXDATA");
    check(!admitL2(cfg, frame.data(), frame.size(), VlanAux{0,kVlanTpid}), "stacked priority tags refused");
    check(!admitL2(cfg, stripped.data(), stripped.size()), "untagged input still refused");
    check(!admitL2(cfg, stripped.data(), stripped.size(), VlanAux{0,0x88a8}), "other TPID still refused");
    frame[0] ^= 1;
    check(!admitL2(cfg, frame.data(), frame.size()), "destination ownership still enforced");
    frame[0] ^= 1; frame[6] ^= 1;
    check(!admitL2(cfg, frame.data(), frame.size()), "source ownership still enforced");
  }
  for (unsigned vid : {5,7,9}) {
    auto frame = buildL2(reversePeers(cfg), vid, body);
    check(bool(admitL2(cfg, frame.data(), frame.size())) == (vid != 9), "configured VLANs only besides VID 0");
    frame.erase(frame.begin()+12, frame.begin()+16);
    check(bool(admitL2(cfg, frame.data(), frame.size(), VlanAux{uint16_t(vid),kVlanTpid})) == (vid != 9),
          "inline and AUXDATA enforce identical VLAN ownership");
  }
  LoopbackTransport loop(cfg);
  loop.inject(body,0); std::vector<uint8_t> read;
  check(loop.poll(read) && read == body, "ordinary receive path accepts priority tag");
  loop.send(read);
  const auto& reply = loop.outbox().front();
  check(reply[12] == 0x81 && reply[13] == 0 && reply[14] == 0 && reply[15] == cfg.vlan_up,
        "priority input never changes configured transmit VLAN");
}
