// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// The kernel's real-time budget for the busy-polling SCHED_FIFO daemon. With
// the default 950000 of every 1000000 us, Linux stops a task that never sleeps
// for up to 50 ms each second, and every grant due in that window is lost
// (package o, six symbols: 0 of 12 on time -> 12 of 12 with only this changed).
// The budget is lifted to -1 for the daemon's lifetime. The destructor restores
// it on every return and exception; a watchdog process restores it if the
// daemon dies without doing so (an unhandled signal, SIGKILL, a crash).
#pragma once
#include <fcntl.h>
#include <sched.h>
#include <signal.h>
#include <sys/prctl.h>
#include <unistd.h>

#include <cerrno>
#include <cstdio>
#include <cstring>
#include <stdexcept>
#include <string>

namespace nrru {

class RtBudget {
 public:
  static constexpr const char* kPath = "/proc/sys/kernel/sched_rt_runtime_us";
  // `lift`: this process is a real-time task and the operator did not opt out.
  explicit RtBudget(bool lift, const char* path = kPath) : path_(path) {
    if (!lift) return;
    if (!load(previous_)) throw std::runtime_error(std::string("cannot read ") + path_);
    if (!std::strcmp(previous_, "-1")) {
      std::printf("rt_budget: sched_rt_runtime_us is already -1; unchanged\n");
      return;
    }
    // The watchdog exists before the budget changes, so no exit is uncovered.
    int alive[2];
    if (pipe2(alive, O_CLOEXEC)) throw std::runtime_error("rt_budget: pipe failed");
    int ready[2];
    if (pipe2(ready, O_CLOEXEC)) { close(alive[0]); close(alive[1]); throw std::runtime_error("rt_budget: readiness pipe failed"); }
    const pid_t watchdog = fork();
    if (watchdog < 0) {
      for (int fd : {alive[0], alive[1], ready[0], ready[1]}) close(fd);
      throw std::runtime_error("rt_budget: fork failed");
    }
    if (!watchdog) {
      close(alive[1]); close(ready[0]);
      watch(alive[0], ready[1]);
    }
    close(alive[0]); close(ready[1]);
    // A blocking acknowledgment BEFORE lifting the budget lets the child finish
    // demotion/affinity even when its parent is single-CPU FIFO. Never spin.
    int error = 0; ssize_t n;
    for (; (n = ::read(ready[0], &error, sizeof error)) < 0 && errno == EINTR;) {}
    close(ready[0]);
    if (n != sizeof error || error) {
      close(alive[1]);
      throw std::runtime_error("rt_budget: watchdog scheduling refused");
    }
    alive_ = alive[1];
    char now[32];
    if (!store("-1") || !load(now) || std::strcmp(now, "-1"))
      throw std::runtime_error(std::string("cannot set ") + path_ + " to -1; --keep-rt-budget runs with the kernel's budget");
    std::printf("rt_budget: sched_rt_runtime_us %s -> -1 for the daemon's lifetime (watchdog pid %d)\n",
                previous_, int(watchdog));
    std::fflush(stdout);
  }
  RtBudget(const RtBudget&) = delete;
  RtBudget& operator=(const RtBudget&) = delete;
  ~RtBudget() {
    if (alive_ < 0) return;
    char now[32];
    bool settled = load(now);
    if (!settled) std::printf("rt_budget: cannot read sched_rt_runtime_us; the watchdog restores it\n");
    else if (std::strcmp(now, "-1")) std::printf("rt_budget: sched_rt_runtime_us changed to %s meanwhile; not overwritten\n", now);
    else if ((settled = store(previous_))) std::printf("rt_budget: sched_rt_runtime_us restored to %s\n", previous_);
    else std::printf("rt_budget: restoring sched_rt_runtime_us failed; the watchdog retries\n");
    std::fflush(stdout);
    // One byte tells the watchdog the daemon settled it; a bare close (any
    // death) makes it restore a -1 it still finds.
    if (settled && ::write(alive_, "", 1) != 1) {}
    close(alive_);
  }

 private:
  // Only system calls after fork: the daemon may already have other threads.
  [[noreturn]] void watch(int alive, int ready) {
    for (int number : {SIGINT, SIGTERM, SIGHUP, SIGPIPE}) signal(number, SIG_IGN);
    // Off the daemon's real-time CPU, which a lifted budget never yields.
    const sched_param normal{};
    int error = sched_setscheduler(0, SCHED_OTHER, &normal) ? errno : 0;
    cpu_set_t any;
    CPU_ZERO(&any);
    for (int cpu = 0; cpu != CPU_SETSIZE; ++cpu) CPU_SET(cpu, &any);
    if (!error && sched_setaffinity(0, sizeof any, &any)) error = errno;
    const bool acknowledged = ::write(ready, &error, sizeof error) == sizeof error;
    close(ready);
    if (error || !acknowledged) _exit(1);
    prctl(PR_SET_NAME, "ru_rt_watchdog");
    close(STDOUT_FILENO);  // The daemon's output closes when the daemon exits.
    char byte, now[32];
    ssize_t n;
    for (; (n = ::read(alive, &byte, 1)) < 0 && errno == EINTR;) {}
    if (n == 0 && load(now) && !std::strcmp(now, "-1") && store(previous_)) {
      char line[96] = "rt_budget: watchdog restored sched_rt_runtime_us to ";
      std::strcat(std::strcat(line, previous_), " after the daemon died\n");
      if (::write(STDERR_FILENO, line, std::strlen(line)) < 0) {}
    }
    _exit(0);
  }
  bool load(char (&value)[32]) const {
    const int fd = open(path_, O_RDONLY | O_CLOEXEC);
    if (fd < 0) return false;
    const ssize_t n = ::read(fd, value, sizeof value - 1);
    close(fd);
    if (n <= 0) return false;
    value[n] = 0;
    value[std::strcspn(value, "\n")] = 0;
    return true;
  }
  bool store(const char* value) const {
    const int fd = open(path_, O_WRONLY | O_TRUNC | O_CLOEXEC);
    if (fd < 0) return false;
    const bool ok = ::write(fd, value, std::strlen(value)) == ssize_t(std::strlen(value));
    return close(fd) == 0 && ok;
  }

  const char* path_;
  char previous_[32] = "";
  int alive_ = -1;
};

}  // namespace nrru
