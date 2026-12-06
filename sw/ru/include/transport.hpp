// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Ethernet transport for the fronthaul: L2 (MAC + VLAN + eCPRI ethertype)
// framing on top of a byte transport. Two implementations share the framing:
// a real AF_PACKET raw socket for the board, and an in-memory loopback double
// for the software validation.
//
// TX carries the VLAN tag (RU -> DU). RX requires the configured tag either in
// the frame or in PACKET_AUXDATA when a NIC strips it.
#pragma once
#include <algorithm>
#include <array>
#include <cstdint>
#include <cstring>
#include <deque>
#include <optional>
#include <stdexcept>
#include <string>
#include <vector>

#include "oran_ofh.hpp"

namespace nrru {

using Mac = std::array<uint8_t, 6>;

inline Mac parseMac(const std::string& s) {
  Mac m{};
  unsigned v[6];
  if (std::sscanf(s.c_str(), "%x:%x:%x:%x:%x:%x", &v[0], &v[1], &v[2], &v[3],
                  &v[4], &v[5]) != 6)
    throw std::runtime_error("bad MAC: " + s);
  for (int i = 0; i < 6; ++i) m[i] = static_cast<uint8_t>(v[i]);
  return m;
}

struct L2Config {
  Mac ru_mac{};   // this RU (source on TX)
  Mac du_mac{};   // the DU (destination on TX)
  uint16_t vlan_up = 0;
  uint16_t vlan_cp = 0;
};

struct VlanAux {
  uint16_t tci;
  uint16_t tpid;
};

inline L2Config reversePeers(L2Config cfg) {
  std::swap(cfg.ru_mac, cfg.du_mac);
  return cfg;
}

// Build a VLAN-tagged Ethernet frame carrying `ecpri`.
inline std::vector<uint8_t> buildL2(const L2Config& cfg,
                                    uint16_t vlan,
                                    const std::vector<uint8_t>& ecpri) {
  std::vector<uint8_t> f;
  f.reserve(18 + ecpri.size());
  f.insert(f.end(), cfg.du_mac.begin(), cfg.du_mac.end());
  f.insert(f.end(), cfg.ru_mac.begin(), cfg.ru_mac.end());
  Writer w{f};
  w.u16(kVlanTpid);
  w.u16(vlan & 0x0fff);  // PCP/DEI 0
  w.u16(kEcpriEthertype);
  f.insert(f.end(), ecpri.begin(), ecpri.end());
  return f;
}

// Admit one DU -> RU frame and return its eCPRI payload. This is the only L2
// receive policy used by both the raw socket and the in-memory transport.
inline std::optional<std::vector<uint8_t>> admitL2(
    const L2Config& cfg, const uint8_t* f, size_t n,
    std::optional<VlanAux> aux = std::nullopt) {
  if (n < 14) return std::nullopt;
  if (!std::equal(cfg.ru_mac.begin(), cfg.ru_mac.end(), f) ||
      !std::equal(cfg.du_mac.begin(), cfg.du_mac.end(), f + 6))
    return std::nullopt;
  size_t off = 12;
  uint16_t et = static_cast<uint16_t>(f[off] << 8 | f[off + 1]);
  uint16_t tci;
  if (et == kVlanTpid) {
    // AUXDATA is a stripped outer tag; an inline tag alongside it is stacked.
    if (n < 18 || aux) return std::nullopt;
    tci = static_cast<uint16_t>(f[14] << 8 | f[15]);
    off = 16;
    et = static_cast<uint16_t>(f[off] << 8 | f[off + 1]);
  } else {
    if (!aux || aux->tpid != kVlanTpid) return std::nullopt;
    tci = aux->tci;
  }
  if (et != kEcpriEthertype) return std::nullopt;
  const uint16_t vid = tci & 0x0fff;
  // CUS 5.1: priority-tagged frames (VID 0) are always received.
  if (vid != 0 && vid != cfg.vlan_cp && vid != cfg.vlan_up) return std::nullopt;
  off += 2;
  return std::vector<uint8_t>(f + off, f + n);
}

// The byte transport the daemon uses: poll for received eCPRI payloads, send an
// eCPRI payload (framed with L2).
class Transport {
 public:
  virtual ~Transport() = default;
  virtual bool poll(std::vector<uint8_t>& ecpri_out) = 0;
  virtual std::optional<uint64_t> receiveTimeNs() const { return std::nullopt; }
  virtual std::optional<uint64_t> traceReceiveTimeNs() const { return receiveTimeNs(); }
  virtual bool receiveStampIsPhc() const { return false; }
  virtual void send(const std::vector<uint8_t>& ecpri) = 0;
};

// In-memory double. A test injects DU frames (as eCPRI payloads) and reads the
// RU's sent frames (full L2), so the whole stack including framing is exercised.
class LoopbackTransport : public Transport {
 public:
  explicit LoopbackTransport(L2Config cfg) : cfg_(cfg) {}

  // test -> daemon: inject a DU-originated eCPRI payload (as if received).
  void inject(const std::vector<uint8_t>& ecpri, uint16_t vlan) {
    inbox_.push_back(buildL2(reversePeers(cfg_), vlan, ecpri));
  }
  bool poll(std::vector<uint8_t>& ecpri_out) override {
    while (!inbox_.empty()) {
      auto stripped = admitL2(cfg_, inbox_.front().data(), inbox_.front().size());
      inbox_.pop_front();
      if (stripped) { ecpri_out = std::move(*stripped); return true; }
    }
    return false;
  }
  void send(const std::vector<uint8_t>& ecpri) override {
    outbox_.push_back(buildL2(cfg_, cfg_.vlan_up, ecpri));
  }
  // daemon -> test: the RU's sent frames (full L2).
  std::vector<std::vector<uint8_t>>& outbox() { return outbox_; }

 private:
  L2Config cfg_;
  std::deque<std::vector<uint8_t>> inbox_;
  std::vector<std::vector<uint8_t>> outbox_;
};

}  // namespace nrru
