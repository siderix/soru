// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Single producer (C-plane), single consumer (ordinary Linux worker). Blocking
// stdio and activation-file parsing never run on the fronthaul thread.
#pragma once
#include <array>
#include <atomic>
#include <chrono>
#include <cstdio>
#include <csignal>
#include <cstring>
#include <exception>
#include <functional>
#include <fstream>
#include <sstream>
#include <optional>
#include <sched.h>
#include <thread>
#include <pthread.h>
#include "json.hpp"

namespace nrru {
struct WorkerAttributes {
  int policy = SCHED_OTHER, priority = 0;
  cpu_set_t cpus;
};
// Pure scheduling choice; the inherited taskset mask is not the online mask.
inline WorkerAttributes workerAttributes(int policy, int cpu, cpu_set_t online) {
  if (policy == SCHED_FIFO || policy == SCHED_RR) {
    if (cpu < 0 || cpu >= CPU_SETSIZE) throw std::runtime_error("service I/O worker: invalid daemon CPU");
    CPU_CLR(cpu, &online);
  }
  if (!CPU_COUNT(&online)) throw std::runtime_error("service I/O worker: no other online CPU");
  return {SCHED_OTHER, 0, online};
}
inline cpu_set_t onlineCpus() {
  std::ifstream file("/sys/devices/system/cpu/online");
  std::string list;
  if (!std::getline(file, list)) throw std::runtime_error("service I/O worker: cannot read online CPUs");
  cpu_set_t cpus; CPU_ZERO(&cpus);
  std::istringstream ranges(list);
  for (std::string range; std::getline(ranges, range, ',');) {
    const auto dash = range.find('-');
    const int first = std::stoi(range), last = dash == std::string::npos ? first : std::stoi(range.substr(dash + 1));
    if (first < 0 || last < first || last >= CPU_SETSIZE) throw std::runtime_error("service I/O worker: online CPU range unsupported");
    for (int cpu = first; cpu <= last; ++cpu) CPU_SET(cpu, &cpus);
  }
  return cpus;
}
class ServiceIo {
  static_assert(std::atomic<uint64_t>::is_always_lock_free, "C-plane queue must be lock-free");
 public:
  static constexpr size_t kBytes = 16384, kEntries = 128;
  ServiceIo() {
    const int policy = sched_getscheduler(0), cpu = sched_getcpu();
    if (policy < 0 || cpu < 0) throw std::runtime_error("service I/O worker: cannot read daemon scheduling");
    const auto choice = workerAttributes(policy, cpu, onlineCpus());
    avoided_cpu_ = policy == SCHED_FIFO || policy == SCHED_RR ? cpu : -1;
    const auto check = [](int error, const char* operation) {
      if (error) throw std::runtime_error(std::string("service I/O worker ") + operation + ": " + std::strerror(error));
    };
    pthread_attr_t attr;
    check(pthread_attr_init(&attr), "pthread_attr_init");
    int created;
    try {
      check(pthread_attr_setinheritsched(&attr, PTHREAD_EXPLICIT_SCHED), "explicit scheduling");
      check(pthread_attr_setschedpolicy(&attr, choice.policy), "SCHED_OTHER");
      const sched_param priority{choice.priority};
      check(pthread_attr_setschedparam(&attr, &priority), "priority 0");
      check(pthread_attr_setaffinity_np(&attr, sizeof choice.cpus, &choice.cpus), "CPU affinity");
      sigset_t signals;
      check(pthread_sigmask(SIG_SETMASK, nullptr, &signals), "reading signal mask");
      sigaddset(&signals, SIGPIPE);
      check(pthread_attr_setsigmask_np(&attr, &signals), "SIGPIPE mask");
      created = pthread_create(&worker_, &attr, [](void* self) -> void* {
        static_cast<ServiceIo*>(self)->run(); return nullptr;
      }, this);
    } catch (...) { pthread_attr_destroy(&attr); throw; }
    pthread_attr_destroy(&attr);
    check(created, "pthread_create");
    // Born with the requested policy/affinity: no wait or worker-side demotion.
  }
  ~ServiceIo() { stop_.store(true, std::memory_order_release); pthread_join(worker_, nullptr); }
  ServiceIo(const ServiceIo&) = delete;
  // No locks, allocation, system calls, waits or unbounded retries here. Full
  // queues refuse diagnostic output, counted explicitly; grants never use it.
  bool write(FILE* file, const void* bytes, size_t length, bool capture = false) {
    const auto head = head_.load(std::memory_order_relaxed);
    if (length > kBytes || head - tail_.load(std::memory_order_acquire) == kEntries) {
      ++(capture ? capture_refused : log_refused); return false;
    }
    auto& entry = entries_[head % kEntries];
    entry.file = file; entry.length = length;
    std::memcpy(entry.bytes.data(), bytes, length);
    head_.store(head + 1, std::memory_order_release);
    return true;
  }
  // Startup/exit only, after service stops (also the independent capture tool).
  // Sleeps instead of spinning: a FIFO caller cannot starve the normal worker.
  void flush() const {
    while (tail_.load(std::memory_order_acquire) != head_.load(std::memory_order_acquire))
      std::this_thread::sleep_for(std::chrono::milliseconds(1));
  }
  void loader(std::function<Json()> load) { load_ = std::move(load); }
  bool requestReload() {
    if (reload_.load(std::memory_order_acquire) != 0) return false;
    reload_.store(1, std::memory_order_release); return true;
  }
  const Json* activation() const {
    const auto state = reload_.load(std::memory_order_acquire);
    if (state == 3) std::rethrow_exception(reload_error_);
    return state == 2 ? &*activation_ : nullptr;
  }
  void consumedActivation() { reload_.store(4, std::memory_order_release); }
  void printStats() const {
    std::printf("service_io log_refused=%llu capture_refused=%llu write_errors=%llu worker_policy=SCHED_OTHER worker_priority=0 avoids_cpu=%d\n",
                (unsigned long long)log_refused, (unsigned long long)capture_refused,
                (unsigned long long)write_errors_.load(), avoided_cpu_);
  }
  uint64_t writeErrors() const { return write_errors_.load(); }
  uint64_t log_refused = 0, capture_refused = 0;
 private:
  struct Entry { FILE* file; size_t length; std::array<uint8_t, kBytes> bytes; };
  std::array<Entry, kEntries> entries_{};
  alignas(64) std::atomic<uint64_t> head_{0}, tail_{0};
  std::atomic<bool> stop_{false};
  std::atomic<unsigned> reload_{0};
  std::atomic<uint64_t> write_errors_{0};
  std::function<Json()> load_;
  std::optional<Json> activation_;
  std::exception_ptr reload_error_;
  int avoided_cpu_ = -1;
  pthread_t worker_{};
  void run() {
    for (;;) {
      if (reload_.load(std::memory_order_acquire) == 1) {
        try { activation_ = load_(); reload_.store(2, std::memory_order_release); }
        catch (...) { reload_error_ = std::current_exception(); reload_.store(3, std::memory_order_release); }
      } else if (reload_.load(std::memory_order_acquire) == 4) {
        activation_.reset(); reload_.store(0, std::memory_order_release);
      }
      const auto tail = tail_.load(std::memory_order_relaxed);
      if (tail != head_.load(std::memory_order_acquire)) {
        const auto& entry = entries_[tail % kEntries];
        if (std::fwrite(entry.bytes.data(), 1, entry.length, entry.file) != entry.length || std::fflush(entry.file)) ++write_errors_;
        tail_.store(tail + 1, std::memory_order_release);
      } else if (stop_.load(std::memory_order_acquire)) return;
      else std::this_thread::sleep_for(std::chrono::milliseconds(1));
    }
  }
};
}  // namespace nrru
