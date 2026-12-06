// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Simultaneous DU stack-egress / RU ingress trace. Recording and UTC/GPS
// conversion reuse the RU authorities; ofh_vectors owns window classification.
#include "raw_socket.hpp"
#include <poll.h>
#include <csignal>
#include <chrono>

namespace {
volatile std::sig_atomic_t stopped = 0;
void stop(int) { stopped = 1; }
}
int main(int argc, char** argv) try {
  if (argc != 7) throw std::runtime_error("usage: ofh_trace IFACE tx|rx CAPTURE READY SECONDS MAX_FRAMES");
  const bool tx = std::string(argv[2]) == "tx";
  if (!tx && std::string(argv[2]) != "rx") throw std::runtime_error("expected tx or rx");
  const unsigned seconds = std::stoul(argv[5]), limit = std::stoul(argv[6]);
  if (!seconds || seconds > 7200 || !limit || limit > 100000) throw std::runtime_error("trace bound exceeded");
  int fd = ::socket(AF_PACKET, SOCK_RAW, htons(ETH_P_ALL));
  if (fd < 0) throw std::runtime_error("AF_PACKET requires CAP_NET_RAW");
  const int one = 1, buffer = 16 * 1024 * 1024;
  if (::setsockopt(fd, SOL_SOCKET, SO_TIMESTAMPNS, &one, sizeof one) ||
      ::setsockopt(fd, SOL_PACKET, PACKET_AUXDATA, &one, sizeof one) ||
      ::setsockopt(fd, SOL_SOCKET, SO_RCVBUF, &buffer, sizeof buffer))
    throw std::runtime_error("trace socket options failed");
  sockaddr_ll address{};
  address.sll_family = AF_PACKET; address.sll_protocol = htons(ETH_P_ALL);
  address.sll_ifindex = if_nametoindex(argv[1]);
  if (!address.sll_ifindex || ::bind(fd, reinterpret_cast<sockaddr*>(&address), sizeof address))
    throw std::runtime_error("trace bind failed");
  nrru::ServiceIo io;
  nrru::FrameRecorder output(argv[3], limit, io);
  const auto unix_now = [] {
    return std::chrono::duration_cast<std::chrono::nanoseconds>(std::chrono::system_clock::now().time_since_epoch()).count();
  };
  const auto started = unix_now();
  std::FILE* ready = std::fopen(argv[4], "wx");
  if (!ready) throw std::runtime_error("trace ready path must be new");
  std::fclose(ready);
  std::signal(SIGTERM, stop); std::signal(SIGINT, stop);
  const auto until = std::chrono::steady_clock::now() + std::chrono::seconds(seconds);
  unsigned frames = 0;
  while (!stopped && frames < limit && std::chrono::steady_clock::now() < until) {
    pollfd event{fd, POLLIN, 0};
    if (::poll(&event, 1, 100) < 0) { if (errno == EINTR) continue; throw std::runtime_error("trace poll failed"); }
    if (!(event.revents & POLLIN)) continue;
    uint8_t bytes[16384]; alignas(cmsghdr) char control[512];
    sockaddr_ll peer{}; iovec payload{bytes, sizeof bytes}; msghdr message{};
    message.msg_name = &peer; message.msg_namelen = sizeof peer;
    message.msg_iov = &payload; message.msg_iovlen = 1;
    message.msg_control = control; message.msg_controllen = sizeof control;
    const auto size = ::recvmsg(fd, &message, 0);
    if (size < 0 && errno == EINTR) continue;
    if (size < 0 || (message.msg_flags & (MSG_TRUNC | MSG_CTRUNC))) throw std::runtime_error("trace receive truncated/failed");
    if ((peer.sll_pkttype == PACKET_OUTGOING) != tx || size < 14) continue;
    timespec stamp{}; const tpacket_auxdata* aux = nullptr;
    for (auto* c = CMSG_FIRSTHDR(&message); c; c = CMSG_NXTHDR(&message, c)) {
      if (c->cmsg_level == SOL_SOCKET && c->cmsg_type == SCM_TIMESTAMPNS) std::memcpy(&stamp, CMSG_DATA(c), sizeof stamp);
      if (c->cmsg_level == SOL_PACKET && c->cmsg_type == PACKET_AUXDATA) aux = reinterpret_cast<tpacket_auxdata*>(CMSG_DATA(c));
    }
    if (!stamp.tv_sec) throw std::runtime_error("missing kernel software timestamp");
    std::vector<uint8_t> frame(bytes, bytes + size);
    if (aux && (aux->tp_status & TP_STATUS_VLAN_VALID)) {
      const uint16_t tpid = (aux->tp_status & TP_STATUS_VLAN_TPID_VALID) ? aux->tp_vlan_tpid : ETH_P_8021Q;
      const uint8_t tag[] = {uint8_t(tpid >> 8), uint8_t(tpid), uint8_t(aux->tp_vlan_tci >> 8), uint8_t(aux->tp_vlan_tci)};
      frame.insert(frame.begin() + 12, tag, tag + 4);
    }
    const unsigned offset = frame[12] == 0x81 && frame[13] == 0 ? 16 : 12;
    if (frame.size() < offset + 2 || frame[offset] != 0xae || frame[offset+1] != 0xfe) continue;
    output.write(frame.data(), frame.size(), nrru::SystemRadioClock::fromUnixTime(stamp.tv_sec, stamp.tv_nsec));
    ++frames;
  }
  tpacket_stats stats{}; socklen_t length = sizeof stats;
  if (::getsockopt(fd, SOL_PACKET, PACKET_STATISTICS, &stats, &length)) throw std::runtime_error("trace statistics failed");
  ::close(fd);
  const bool complete = !stopped && frames < limit && std::chrono::steady_clock::now() >= until;
  std::printf("{\"frames\":%u,\"kernel_packets\":%u,\"kernel_drops\":%u,\"count_limit_reached\":%s,\"interval_complete\":%s,"
              "\"started_unix_ns\":%lld,\"finished_unix_ns\":%lld}\n",
              frames, stats.tp_packets, stats.tp_drops, frames == limit ? "true" : "false", complete ? "true" : "false",
              (long long)started, (long long)unix_now());
  output.io.flush();
  output.io.printStats();
  return stats.tp_drops || !complete || output.io.capture_refused || output.io.writeErrors() ? 1 : 0;
} catch (const std::exception& e) { std::fprintf(stderr, "ofh_trace: %s\n", e.what()); return 1; }
