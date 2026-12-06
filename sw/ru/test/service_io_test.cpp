// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Refusal, ordering and lifetime checks against real blocked stdio; no board.
#include "raw_socket.hpp"
#include "check.hpp"
#include "service_memory.hpp"
#include <fcntl.h>
#include <fstream>
#include <iterator>
using namespace nrru;
int main() {
  {
    cpu_set_t online; CPU_ZERO(&online);
    for (int cpu = 0; cpu < 4; ++cpu) CPU_SET(cpu, &online);
    const auto board = workerAttributes(SCHED_FIFO, 3, online);
    check(board.policy == SCHED_OTHER && board.priority == 0 && CPU_COUNT(&board.cpus) == 3 &&
          CPU_ISSET(0, &board.cpus) && CPU_ISSET(1, &board.cpus) && CPU_ISSET(2, &board.cpus) && !CPU_ISSET(3, &board.cpus),
          "FIFO CPU3/4 worker born OTHER 0 on CPUs 0,1,2");
    const auto normal = workerAttributes(SCHED_OTHER, 3, online);
    check(CPU_EQUAL(&normal.cpus, &online), "normal parent retains online choices");
    CPU_ZERO(&online); CPU_SET(3, &online);
    bool refused = false;
    try { (void)workerAttributes(SCHED_FIFO, 3, online); } catch (const std::runtime_error&) { refused = true; }
    check(refused, "single available real-time CPU refuses startup");
    lockServiceMemory([](int flags) { check(flags == (MCL_CURRENT | MCL_FUTURE), "lock current and future memory"); return 0; });
    refused = false;
    try { lockServiceMemory([](int) { errno = EPERM; return -1; }); }
    catch (const std::runtime_error& e) { refused = std::string(e.what()).find("mlockall(MCL_CURRENT | MCL_FUTURE) refused") == 0; }
    check(refused, "memory-lock refusal is fatal and named");
  }
  {
    ServiceIo io;
    int pipefd[2]; check(pipe(pipefd) == 0, "owned pipe");
    check(fcntl(pipefd[1], F_SETFL, O_NONBLOCK) == 0, "fill without waiting");
    std::array<char, 4096> bytes{};
    size_t filled = 0; ssize_t n;
    while ((n = write(pipefd[1], bytes.data(), bytes.size())) > 0) filled += size_t(n);
    check(errno == EAGAIN, "pipe full");
    check(fcntl(pipefd[1], F_SETFL, 0) == 0, "blocking file sink");
    FILE* file = fdopen(pipefd[1], "w"); check(file != nullptr, "file stream");
    // No reader exists yet. A producer doing stdio here would deadlock.
    for (uint64_t i = 0; i < ServiceIo::kEntries; ++i) check(io.write(file, &i, sizeof i), "bounded queue accepts capacity");
    check(!io.write(file, "x", 1) && io.log_refused == 1, "full log queue refuses and counts");
    check(!io.write(file, "x", 1, true) && io.capture_refused == 1, "full capture queue refuses and counts");
    std::vector<uint8_t> collected;
    std::thread reader([&] {
      ssize_t count;
      while ((count = read(pipefd[0], bytes.data(), bytes.size())) > 0) collected.insert(collected.end(), bytes.data(), bytes.data() + count);
      close(pipefd[0]);
    });
    io.flush(); check(fclose(file) == 0, "worker finished before file close"); reader.join();
    check(collected.size() == filled + ServiceIo::kEntries * sizeof(uint64_t), "accepted output complete");
    for (uint64_t i = 0; i < ServiceIo::kEntries; ++i) {
      uint64_t value; std::memcpy(&value, collected.data() + filled + i * sizeof value, sizeof value);
      check(value == i, "worker preserves producer order");
    }
    std::atomic<bool> release{false}, entered{false};
    io.loader([&] {
      entered.store(true);
      while (!release.load()) std::this_thread::yield();
      check(sched_getscheduler(0) == SCHED_OTHER, "loader ordinary scheduling");
      return JsonParser::parse("{\"loaded\":true}");
    });
    check(io.requestReload(), "request asynchronous load");
    const auto limit = std::chrono::steady_clock::now() + std::chrono::seconds(2);
    while (!entered.load() && std::chrono::steady_clock::now() < limit) std::this_thread::yield();
    check(entered.load() && !io.activation() && !io.requestReload(), "blocked file load does not block producer or overwrite request");
    release.store(true);
    const Json* loaded = nullptr;
    while (!(loaded = io.activation()) && std::chrono::steady_clock::now() < limit) std::this_thread::yield();
    check(loaded && (*loaded)["loaded"].as_bool(), "worker publishes complete activation");
    io.consumedActivation();
    FILE* full = std::fopen("/dev/full", "wb"); check(full != nullptr, "Linux always-full test sink");
    check(io.write(full, "x", 1), "write-error test queued");
    io.flush(); check(io.writeErrors() == 1, "worker write refusal counted"); std::fclose(full);
    check(pipe(pipefd) == 0, "owned broken reader pipe"); close(pipefd[0]);
    FILE* broken = fdopen(pipefd[1], "w"); check(broken != nullptr, "broken pipe stream");
    check(io.write(broken, "x", 1), "broken-pipe test queued");
    io.flush(); check(io.writeErrors() == 2, "closed log reader counted without SIGPIPE killing service"); std::fclose(broken);
  }
  {
    ServiceIo io;
    const auto path = "/tmp/psl9-service-capture-" + std::to_string(getpid());
    const uint8_t frame[] = {0, 1, 2, 3};
    {
      FrameRecorder capture(path, 1, io);
      capture.write(frame, sizeof frame, 123);
      check(!capture.enabled(), "capture bound unchanged");
      capture.write(frame, sizeof frame, 456);
    }
    std::ifstream file(path, std::ios::binary);
    const std::vector<uint8_t> bytes{std::istreambuf_iterator<char>(file), std::istreambuf_iterator<char>()};
    check(bytes.size() == 12 + 12 + sizeof frame && !std::memcmp(bytes.data(), "SIDERIX-OFH1", 12), "capture format and bound unchanged");
    uint32_t length; uint64_t stamp;
    std::memcpy(&length, bytes.data() + 12, 4); std::memcpy(&stamp, bytes.data() + 16, 8);
    check(length == sizeof frame && stamp == 123 && !std::memcmp(bytes.data() + 24, frame, sizeof frame), "capture worker preserves octets and timestamp");
    check(!io.capture_refused && !io.log_refused, "capture accepted");
    check(unlink(path.c_str()) == 0, "remove own capture");
  }
}
