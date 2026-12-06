// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// AF_PACKET raw-socket transport for the board. Sends VLAN-tagged eCPRI frames
// to the DU and receives the DU's frames on the fronthaul interface. Linux-only;
// the daemon binary includes this, the software tests use LoopbackTransport.
//
// Receive is a PACKET_MMAP ring, so a poll costs a load from mapped memory and a
// received frame costs no syscall and no copy out of the kernel. The DU and the
// RU share four cores in the deployed topology, and the daemon polls this
// transport in a tight loop, so both of those matter; see deploy/README.md for
// the measurements. Transmit stays one sendto per frame: the RU sends a fifth of
// what it receives, and a transmit ring would still need one kick per frame,
// because the session has no point at which a batch is complete.
#pragma once
#include <arpa/inet.h>
#include <linux/if_ether.h>
#include <linux/ethtool.h>
#include <linux/if_packet.h>
#include <linux/net_tstamp.h>
#include <linux/sockios.h>
#include <net/if.h>
#include <sys/ioctl.h>
#include <sys/mman.h>
#include <sys/socket.h>
#include <unistd.h>

#include <cerrno>
#include <cstring>
#include <stdexcept>
#include <string>
#include <vector>
#include "oran_contract.hpp"
#include "timing.hpp"

#include "transport.hpp"
#include "service_io.hpp"

namespace nrru {

// The octets the fronthaul interface delivered, before any decode: a length,
// the arrival time on the session's clock, then the frame. This is the one
// place a complete Ethernet frame exists in the daemon, so it is where a
// capture is taken. `ofh_vectors` turns a capture into the fabric engine's
// test vectors, with the software session as their oracle.
struct FrameRecorder {
  ServiceIo& io;
  std::FILE* file = nullptr;
  uint64_t remaining = 0;
  FrameRecorder(const std::string& path, uint64_t frames, ServiceIo& worker)
      : io(worker), remaining(frames) {
    if (path.empty()) return;
    file = std::fopen(path.c_str(), "wb");
    if (!file) throw std::runtime_error("cannot write the frame capture " + path);
    if (std::fwrite("SIDERIX-OFH1", 1, 12, file) != 12) { std::fclose(file); throw std::runtime_error("frame capture header refused"); }
  }
  ~FrameRecorder() { if (file) { io.flush(); std::fclose(file); } }
  bool enabled() const { return file && remaining; }
  void write(const uint8_t* frame, size_t bytes, uint64_t gps_ns) {
    if (!enabled()) return;
    --remaining;
    if (bytes + 12 > ServiceIo::kBytes) { ++io.capture_refused; return; }
    std::array<uint8_t, ServiceIo::kBytes> record;
    const uint32_t length = static_cast<uint32_t>(bytes);
    std::memcpy(record.data(), &length, 4);
    std::memcpy(record.data() + 4, &gps_ns, 8);
    std::memcpy(record.data() + 12, frame, bytes);
    io.write(file, record.data(), bytes + 12, true);
  }
};

// Where a received frame's arrival time comes from. CUS 4.4 judges reception
// windows at the O-RU port: the optical netdev stamps each frame there with
// the PL PHC (TAI), the clock the fabric radio time derives from; the veth
// bench has only the kernel's CLOCK_REALTIME stamp, its SystemRadioClock.
enum class RxStamp { kernel, phc };

class RawSocketTransport : public Transport {
 public:
  RawSocketTransport(const std::string& iface, L2Config cfg, RxStamp stamp,
                     FrameRecorder* recorder = nullptr)
      : stamp_(stamp), recorder_(recorder), cfg_(cfg) {
    fd_ = ::socket(AF_PACKET, SOCK_RAW, htons(ETH_P_ALL));
    if (fd_ < 0) throw std::runtime_error("socket(AF_PACKET) failed");
    // TPACKET_V2, not V3: V3 publishes a whole block at once, when it fills or
    // when tp_retire_blk_tov expires, and that timeout cannot go below 1 ms,
    // which is longer than every window in `windows_us`. V2 publishes each
    // frame on its own, so arrival order and arrival time survive the ring.
    int version = TPACKET_V2, enabled = 1;
    if (::setsockopt(fd_, SOL_PACKET, PACKET_VERSION, &version, sizeof version) < 0 ||
        ::setsockopt(fd_, SOL_PACKET, PACKET_IGNORE_OUTGOING, &enabled, sizeof enabled) < 0)
      fail("packet socket options failed");
    tpacket_req req{};
    req.tp_block_size = kBlockBytes;
    req.tp_frame_size = kFrameBytes;
    req.tp_block_nr = kBlocks;
    req.tp_frame_nr = kFrames;
    if (::setsockopt(fd_, SOL_PACKET, PACKET_RX_RING, &req, sizeof req) < 0)
      fail("PACKET_RX_RING failed");
    ring_ = static_cast<uint8_t*>(::mmap(nullptr, kRingBytes, PROT_READ | PROT_WRITE,
                                         MAP_SHARED, fd_, 0));
    if (ring_ == MAP_FAILED) fail("mapping the receive ring failed");
    ifreq ifr{};
    std::strncpy(ifr.ifr_name, iface.c_str(), IFNAMSIZ - 1);
    if (::ioctl(fd_, SIOCGIFINDEX, &ifr) < 0)
      fail("no interface " + iface);
    ifindex_ = ifr.ifr_ifindex;
    if (stamp_ == RxStamp::phc) {
      // Stamp every received frame, keeping the TX setting the S-plane owns.
      hwtstamp_config config{};
      ifr.ifr_data = reinterpret_cast<char*>(&config);
      if (::ioctl(fd_, SIOCGHWTSTAMP, &ifr) < 0) fail("reading " + iface + " timestamping failed");
      config.rx_filter = HWTSTAMP_FILTER_ALL;
      if (::ioctl(fd_, SIOCSHWTSTAMP, &ifr) < 0 || config.rx_filter != HWTSTAMP_FILTER_ALL)
        fail(iface + " does not stamp every received frame");
      int request = SOF_TIMESTAMPING_RAW_HARDWARE;
      if (::setsockopt(fd_, SOL_PACKET, PACKET_TIMESTAMP, &request, sizeof request) < 0)
        fail("PACKET_TIMESTAMP failed");
    }
    sockaddr_ll sll{};
    sll.sll_family = AF_PACKET;
    sll.sll_protocol = htons(ETH_P_ALL);
    sll.sll_ifindex = ifindex_;
    if (::bind(fd_, reinterpret_cast<sockaddr*>(&sll), sizeof sll) < 0)
      fail("bind to " + iface + " failed");
  }
  ~RawSocketTransport() override { release(); }

  bool poll(std::vector<uint8_t>& ecpri_out) override {
    for (;;) {
      auto* header = reinterpret_cast<tpacket2_hdr*>(
          ring_ + size_t(slot_ / kFramesPerBlock) * kBlockBytes +
          size_t(slot_ % kFramesPerBlock) * kFrameBytes);
      if (!(__atomic_load_n(&header->tp_status, __ATOMIC_ACQUIRE) & TP_STATUS_USER))
        return false;
      std::optional<VlanAux> vlan;
      if (header->tp_status & TP_STATUS_VLAN_VALID) {
        // The ring header carries what PACKET_AUXDATA used to: a tag a NIC
        // stripped, and its TPID when the kernel recorded one.
        vlan = VlanAux{header->tp_vlan_tci,
                       static_cast<uint16_t>((header->tp_status & TP_STATUS_VLAN_TPID_VALID)
                                                 ? header->tp_vlan_tpid : kVlanTpid)};
      }
      // PACKET_IGNORE_OUTGOING, whose failure is fatal above, is what keeps this
      // socket's own frames out of the ring; nothing re-checks the packet type.
      std::optional<std::vector<uint8_t>> stripped;
      const uint8_t* frame = reinterpret_cast<const uint8_t*>(header) + header->tp_mac;
      if (header->tp_snaplen == header->tp_len)
        stripped = admitL2(cfg_, frame, header->tp_snaplen, vlan);
      if (stripped) {
        rx_time_ns_ = arrival(*header);
        rx_phc_ = header->tp_status & TP_STATUS_TS_RAW_HARDWARE;
        trace_rx_ns_ = rx_phc_ ? rx_time_ns_ :
            std::optional<uint64_t>(SystemRadioClock::fromUnixTime(header->tp_sec, header->tp_nsec));
      }
      if (stripped && rx_time_ns_ && recorder_ && recorder_->enabled()) {
        // Record the frame the fabric engine sees: the NIC may have stripped
        // the VLAN tag that the fronthaul MAC keeps, so put it back.
        std::vector<uint8_t> octets(frame, frame + header->tp_snaplen);
        if (vlan) {
          const uint8_t tag[4] = {uint8_t(vlan->tpid >> 8), uint8_t(vlan->tpid),
                                  uint8_t(vlan->tci >> 8), uint8_t(vlan->tci)};
          octets.insert(octets.begin() + 12, tag, tag + 4);
        }
        recorder_->write(octets.data(), octets.size(), *rx_time_ns_);
      }
      __atomic_store_n(&header->tp_status, TP_STATUS_KERNEL, __ATOMIC_RELEASE);
      slot_ = slot_ + 1 == kFrames ? 0 : slot_ + 1;
      if (stripped) {
        ecpri_out = std::move(*stripped);
        return true;
      }
    }
  }

  // Absent for a PHC-stamped interface whose frame carries no valid PHC time.
  std::optional<uint64_t> receiveTimeNs() const override { return rx_time_ns_; }

  std::optional<uint64_t> traceReceiveTimeNs() const override { return trace_rx_ns_; }
  bool receiveStampIsPhc() const override { return rx_phc_; }

  // The kernel's counts for this socket since the previous call (a read clears
  // them): tp_packets is every frame offered to the receive ring, tp_drops
  // those it had no free slot for. Frames lost before Linux are not here.
  tpacket_stats statistics() const {
    tpacket_stats stats{};
    socklen_t length = sizeof stats;
    if (::getsockopt(fd_, SOL_PACKET, PACKET_STATISTICS, &stats, &length) < 0)
      throw std::runtime_error("PACKET_STATISTICS failed");
    return stats;
  }

  // Query by name, never duplicate the driver's ethtool statistic ordering.
  uint64_t driverCounter(const char* name) const {
    ifreq request{};
    request.ifr_ifindex = ifindex_;
    if (::ioctl(fd_, SIOCGIFNAME, &request) < 0) throw std::runtime_error("SIOCGIFNAME failed");
    const auto query = [&](void* data) {
      request.ifr_data = static_cast<char*>(data);
      if (::ioctl(fd_, SIOCETHTOOL, &request) < 0) throw std::runtime_error("SIOCETHTOOL failed");
    };
    ethtool_drvinfo info{};
    info.cmd = ETHTOOL_GDRVINFO;
    query(&info);
    if (!info.n_stats || info.n_stats > 4096) throw std::runtime_error("driver statistic count");
    std::vector<uint8_t> names(sizeof(ethtool_gstrings) + size_t(info.n_stats) * ETH_GSTRING_LEN);
    auto* strings = reinterpret_cast<ethtool_gstrings*>(names.data());
    strings->cmd = ETHTOOL_GSTRINGS;
    strings->string_set = ETH_SS_STATS;
    strings->len = info.n_stats;
    query(strings);
    std::vector<uint64_t> values((sizeof(ethtool_stats) + 7) / 8 + info.n_stats);
    auto* stats = reinterpret_cast<ethtool_stats*>(values.data());
    stats->cmd = ETHTOOL_GSTATS;
    stats->n_stats = info.n_stats;
    query(stats);
    for (unsigned i = 0; i < info.n_stats; ++i)
      if (!std::strncmp(reinterpret_cast<char*>(strings->data + size_t(i) * ETH_GSTRING_LEN), name, ETH_GSTRING_LEN))
        return stats->data[i];
    throw std::runtime_error(std::string("missing driver statistic ") + name);
  }

  void send(const std::vector<uint8_t>& ecpri) override {
    std::vector<uint8_t> frame = buildL2(cfg_, cfg_.vlan_up, ecpri);
    sockaddr_ll sll{};
    sll.sll_family = AF_PACKET;
    sll.sll_ifindex = ifindex_;
    sll.sll_halen = 6;
    std::memcpy(sll.sll_addr, cfg_.du_mac.data(), 6);
    ssize_t sent = ::sendto(fd_, frame.data(), frame.size(), 0,
                            reinterpret_cast<sockaddr*>(&sll), sizeof sll);
    if (sent != static_cast<ssize_t>(frame.size()))
      throw std::runtime_error("sendto(AF_PACKET) failed");
  }

 private:
  std::optional<uint64_t> arrival(const tpacket2_hdr& header) const {
    if (stamp_ == RxStamp::kernel) return SystemRadioClock::fromUnixTime(header.tp_sec, header.tp_nsec);
    if (!(header.tp_status & TP_STATUS_TS_RAW_HARDWARE)) return std::nullopt;
    return (uint64_t(header.tp_sec) - oran::kGpsTaiOffsetSeconds) * 1'000'000'000 + header.tp_nsec;
  }

  RxStamp stamp_;
  std::optional<uint64_t> rx_time_ns_, trace_rx_ns_;
  bool rx_phc_ = false;
  FrameRecorder* recorder_ = nullptr;
  static constexpr unsigned kFrameBytes = 1u << 14;

 public:
  // The software datapath's port bound: o-ran-interfaces' largest
  // maximum-ethernet-payload-size, which one ring slot holds with its headers.
  static constexpr unsigned kMaxEthernetPayload = 9000;
  static_assert(kFrameBytes >= TPACKET_ALIGN(TPACKET2_HDRLEN) + 18 + kMaxEthernetPayload);

 private:
  static constexpr unsigned kBlockBytes = 1u << 20;
  static constexpr unsigned kBlocks = 16;  // 16 MiB, 1024 frames: 22 ms at 46k packets/s.
  static constexpr unsigned kFramesPerBlock = kBlockBytes / kFrameBytes;
  static constexpr unsigned kFrames = kFramesPerBlock * kBlocks;
  static constexpr size_t kRingBytes = size_t(kBlockBytes) * kBlocks;

  void release() {
    if (ring_ != MAP_FAILED) ::munmap(ring_, kRingBytes);
    if (fd_ >= 0) ::close(fd_);
    ring_ = static_cast<uint8_t*>(MAP_FAILED);
    fd_ = -1;
  }
  [[noreturn]] void fail(const std::string& message) {
    release();
    throw std::runtime_error(message);
  }
  int fd_ = -1;
  int ifindex_ = 0;
  uint8_t* ring_ = static_cast<uint8_t*>(MAP_FAILED);
  unsigned slot_ = 0;
  L2Config cfg_;
};

}  // namespace nrru
