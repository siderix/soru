// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Rare-path evidence, not a new timing decision. Reuses the event loop's clock
// samples: the work span includes scheduling/IRQ preemption and tick/poll, so it
// bounds that work; it must not be interpreted as its exclusive CPU time.
#pragma once
#include <array>
#include <cstdio>
#include <ctime>
#include <sys/resource.h>
#include <cerrno>
#include <cstring>
#include "oran_ofh.hpp"
namespace nrru {
class StallTrace {
 public:
  static constexpr size_t kEvents = 32;
  struct UsageDelta { uint64_t nvcsw = 0, nivcsw = 0, minflt = 0, majflt = 0; bool valid = false; };
  using UsageReader = rusage (*)();
  static rusage threadUsage() {
    rusage usage{};
    if (getrusage(RUSAGE_THREAD, &usage)) throw std::runtime_error(std::string("getrusage(RUSAGE_THREAD) refused: ") + std::strerror(errno));
    return usage;
  }
  explicit StallTrace(UsageReader read = threadUsage) : read_usage_(read) {}
  // Called ONLY for a retained late event and the once-per-second snapshot.
  UsageDelta snapshot() {
    const auto now = read_usage_();
    UsageDelta delta;
    if (usage_valid_) delta = {uint64_t(now.ru_nvcsw - usage_.ru_nvcsw), uint64_t(now.ru_nivcsw - usage_.ru_nivcsw),
                              uint64_t(now.ru_minflt - usage_.ru_minflt), uint64_t(now.ru_majflt - usage_.ru_majflt), true};
    usage_ = now; usage_valid_ = true;
    return delta;
  }
  struct Event {
    uint64_t monotonic_ns, queue_ns, work_span_ns;
    SlotSymbol slot;
    const char* kind;
    bool processed, stats, reload, span_valid;
    UsageDelta usage;
  };
  void previous(uint64_t now, bool processed, bool stats) {
    previous_ns_ = now; processed_ = processed; stats_ = stats;
  }
  void observe(const std::vector<uint8_t>& packet, std::optional<uint64_t> rx, uint64_t now, bool reloaded = false) {
    // No extra clock read, parsing, allocation or I/O on the normal path.
    if (count_ == events_.size() || !rx || now < *rx || now - *rx <= 1'000'000 || packet.size() < 14 || packet[1] != 2) return;
    timespec mono{};
    if (clock_gettime(CLOCK_MONOTONIC, &mono)) throw std::runtime_error("stall trace monotonic clock failed");
    const auto b0 = packet[8], b2 = packet[10], b3 = packet[11];
    const char* kind = packet[13] == unsigned(SectionType::type0) ? "idle" : (b0 >> 7) == unsigned(Direction::downlink) ? "dl" : (b0 & 15) ? "prach" : "ul";
    const SlotSymbol slot{packet[9], uint8_t(b2 >> 4), uint8_t(((b2 & 15) << 2) | (b3 >> 6)), uint8_t(b3 & 63)};
    const bool valid = previous_ns_ && now >= previous_ns_;
    events_[count_++] = {uint64_t(mono.tv_sec) * 1'000'000'000 + uint64_t(mono.tv_nsec), now - *rx,
                        valid ? now - previous_ns_ : 0, slot, kind, processed_, stats_, reloaded, valid, snapshot()};
  }
  size_t size() const { return count_; }
  const Event& operator[](size_t i) const { return events_.at(i); }
  void print() const {
    for (size_t i = 0; i < count_; ++i) {
      const auto& e = events_[i];
      std::printf("{\"type\":\"cplane_stall\",\"monotonic_ns\":%llu,\"queue_ns\":%llu,\"kind\":\"%s\","
                  "\"frame\":%u,\"subframe\":%u,\"slot\":%u,\"symbol\":%u,\"last_work\":\"%s%s%s+tick+poll\","
                  "\"work_span_ns\":%llu,\"work_span_valid\":%s,\"span_includes_preemption\":true,\"thread_usage_valid\":%s,"
                  "\"thread_nvcsw\":%llu,\"thread_nivcsw\":%llu,\"thread_minflt\":%llu,\"thread_majflt\":%llu}\n",
                  (unsigned long long)e.monotonic_ns, (unsigned long long)e.queue_ns, e.kind,
                  e.slot.sfn, e.slot.subframe, e.slot.slot_in_subframe, e.slot.symbol,
                  !e.span_valid ? "startup" : e.processed ? "process" : "advance", e.stats ? "+stats_enqueue" : "", e.reload ? "+activation_apply" : "",
                  (unsigned long long)e.work_span_ns, e.span_valid ? "true" : "false", e.usage.valid ? "true" : "false",
                  (unsigned long long)e.usage.nvcsw, (unsigned long long)e.usage.nivcsw,
                  (unsigned long long)e.usage.minflt, (unsigned long long)e.usage.majflt);
    }
  }
 private:
  std::array<Event, kEvents> events_{};
  UsageReader read_usage_;
  rusage usage_{};
  bool usage_valid_ = false;
  size_t count_ = 0;
  uint64_t previous_ns_ = 0;
  bool processed_ = false, stats_ = false;
};
}  // namespace nrru
