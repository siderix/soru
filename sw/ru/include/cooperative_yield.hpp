// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
#pragma once

#include <cerrno>
#include <cstdint>
#include <ctime>
#include <stdexcept>

namespace nrru {

// A SCHED_FIFO busy poller must periodically block on a CPU that also hosts
// ordinary kernel workers. sched_yield() alone only yields to other RT tasks.
// Opt in on the bench; the default retains the original loop behavior.
class CooperativeYield {
 public:
  static constexpr uint64_t kIntervalNs = 250000;

  static uint64_t parse(const char* value) {
    if (!value) return 0;
    if (!*value) throw std::runtime_error("ORU_DAEMON_YIELD_NS must be 0..25000");
    uint64_t result = 0;
    for (const char* p = value; *p; ++p) {
      if (*p < '0' || *p > '9' || result > 25000)
        throw std::runtime_error("ORU_DAEMON_YIELD_NS must be 0..25000");
      result = result * 10 + unsigned(*p - '0');
    }
    if (result > 25000) throw std::runtime_error("ORU_DAEMON_YIELD_NS must be 0..25000");
    return result;
  }

  explicit CooperativeYield(uint64_t pause_ns) : pause_ns_(pause_ns) {
    if (pause_ns_) next_ = now() + kIntervalNs;
  }

  bool enabled() const { return pause_ns_ != 0; }
  uint64_t count() const { return count_; }
  uint64_t maxPauseNs() const { return max_pause_ns_; }

  void tick() {
    if (!pause_ns_) return;
    const auto before = now();
    if (before < next_) return;
    const timespec requested{0, static_cast<long>(pause_ns_)};
    if (nanosleep(&requested, nullptr) != 0 && errno != EINTR)
      throw std::runtime_error("cooperative nanosleep failed");
    const auto after = now();
    ++count_;
    if (after - before > max_pause_ns_) max_pause_ns_ = after - before;
    next_ = after + kIntervalNs;
  }

 private:
  static uint64_t now() {
    timespec stamp{};
    if (clock_gettime(CLOCK_MONOTONIC, &stamp) != 0)
      throw std::runtime_error("cooperative monotonic clock failed");
    return uint64_t(stamp.tv_sec) * 1000000000ULL + uint64_t(stamp.tv_nsec);
  }
  uint64_t pause_ns_ = 0, next_ = 0, count_ = 0, max_pause_ns_ = 0;
};

}  // namespace nrru
