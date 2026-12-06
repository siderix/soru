// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// The kernel RT budget is lifted and restored on every exit path, on a file
// standing in for /proc/sys/kernel/sched_rt_runtime_us.
#include <sys/wait.h>

#include <chrono>
#include <cstdlib>
#include <fstream>
#include <string>
#include <thread>

#include "check.hpp"
#include "rt_budget.hpp"

using namespace nrru;

static std::string value(const std::string& path) {
  std::ifstream file(path);
  std::string text;
  file >> text;
  return text;
}
static void put(const std::string& path, const char* text) { std::ofstream(path) << text << "\n"; }

int main() {
  std::string directory = (std::getenv("TMPDIR") ? std::getenv("TMPDIR") : "/tmp") + std::string("/rt_budget_XXXXXX");
  check(mkdtemp(directory.data()) != nullptr, "scratch directory");
  const std::string path = directory + "/sched_rt_runtime_us";
  put(path, "950000");
  {
    RtBudget budget(true, path.c_str());
    check(value(path) == "-1", "lifted for the daemon's lifetime");
  }
  check(value(path) == "950000", "restored on a normal return");
  try {
    RtBudget budget(true, path.c_str());
    throw std::runtime_error("fabric fault");
  } catch (const std::runtime_error&) {}
  check(value(path) == "950000", "restored on a fault exit");
  {
    RtBudget budget(true, path.c_str());
    put(path, "800000");
  }
  check(value(path) == "800000", "a change made meanwhile is not overwritten");
  put(path, "950000");
  { RtBudget budget(false, path.c_str()); check(value(path) == "950000", "opt-out leaves the budget"); }
  // A daemon that dies without restoring (SIGKILL): its watchdog restores.
  const pid_t daemon = fork();
  if (!daemon) {
    RtBudget budget(true, path.c_str());
    kill(getpid(), SIGKILL);
  }
  int status = 0;
  check(waitpid(daemon, &status, 0) == daemon && WIFSIGNALED(status), "the stand-in daemon was killed");
  for (unsigned poll = 0; poll != 500 && value(path) != "950000"; ++poll)
    std::this_thread::sleep_for(std::chrono::milliseconds(10));
  check(value(path) == "950000", "the watchdog restores after the daemon dies");
  // A daemon that restored itself: its watchdog leaves the next daemon's -1.
  { RtBudget first(true, path.c_str()); }
  RtBudget second(true, path.c_str());
  std::this_thread::sleep_for(std::chrono::milliseconds(200));
  check(value(path) == "-1", "a settled watchdog never restores over a later daemon");
  std::printf("PASS RT budget lifetime and restoration\n");
}
