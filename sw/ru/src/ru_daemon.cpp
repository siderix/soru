// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// The M-plane starts this daemon with build, deployment and activation facts.
#include <csignal>
#include <cstdarg>
#include <cstdlib>
#include <cstdio>
#include <filesystem>
#include <fstream>
#include <iomanip>
#include <sstream>
#include <string>

#include "fabric_radio.hpp"
#include "raw_socket.hpp"
#include "rt_budget.hpp"
#include "cooperative_yield.hpp"
#include "stall_trace.hpp"
#include "service_memory.hpp"

using namespace nrru;

static volatile std::sig_atomic_t stop_requested = 0;
static volatile std::sig_atomic_t reload_requested = 0;

static Json loadJson(const std::string& path, const std::string& format) {
  std::ifstream f(path);
  if (!f) throw std::runtime_error("cannot open " + path);
  std::stringstream ss;
  ss << f.rdbuf();
  Json json = JsonParser::parse(ss.str());
  if (json["format"].as_str() != format) throw std::runtime_error(path + " is not a " + format + " file");
  return json;
}

static Json loadHardware(const std::string& path) {
  auto hardware = loadJson(path.empty() ? "oru_hardware.json" : path, "siderix-nr-oru-hardware-v3");
  (void)hardware["trigger_offset_clocks"];
  (void)hardware["rated_l2_mtu"];
  return hardware;
}

static bool integralHz(const Json& value) {
  return value.type == Json::Type::number && value.num > 0 && value.num < 1e10 && std::floor(value.num) == value.num;
}

static const Json* rfPassband(const Json& hardware) {
  if (!hardware.has("rf_passband_hz")) return nullptr;
  const auto& range = hardware["rf_passband_hz"];
  const auto& physical = hardware["center_freq_hz"];
  if (!hardware.has("bandwidth_profiles") || range.type != Json::Type::array || range.arr.size() != 2 ||
      !integralHz(range.arr[0]) || !integralHz(range.arr[1]) || !integralHz(physical) ||
      !(range.arr[0].num < physical.num && physical.num < range.arr[1].num))
    throw std::runtime_error("invalid RF passband on the selectable image");
  return &range;
}

static void requireRfReadback(const Json& hardware, const Json& carrier, const Json& activation,
                              const std::filesystem::path& activation_path, const std::filesystem::path& hardware_path) {
  const auto receipt = loadJson((activation_path.parent_path() / "rf-center.json").string(), "siderix-oru-rf-center-v1");
  const auto release = loadJson((hardware_path.parent_path() / "release.json").string(), "siderix-nr-oru-release-v2");
  const auto& generation = activation["rf_center_generation"].as_str();
  const auto& image = receipt["image"];
  const auto& range = image["rf_passband_hz"].arr;
  const auto& passband = rfPassband(hardware)->arr;
  const double center = activation["center_freq_hz"].num;
  if (generation.size() != 32 || generation != receipt["generation"].as_str() || receipt["status"].as_str() != "PASS" ||
      receipt["center_freq_hz"].num != center || image["physical_center_hz"].num != hardware["center_freq_hz"].num ||
      range.size() != 2 || range[0].num != passband[0].num || range[1].num != passband[1].num)
    throw std::runtime_error("RF center readback does not match this activation and image");
  for (const char* name : {"nr_oru.bit", "nr_oru.hwh", "oru_hardware.json"}) {
    const auto& signed_digest = release["sha256"][name].as_str();
    if (signed_digest.size() != 64 || signed_digest != image["sha256"][name].as_str())
      throw std::runtime_error("RF center readback is for a different release image");
  }
  unsigned adc = 0, dac = 0;
  for (const auto& entry : receipt["ports"].obj) {
    const auto& port = entry.second;
    const auto& read = port["center_readback_hz"];
    const auto& kind = port["port"]["kind"].as_str();
    if (read.type != Json::Type::number || !(std::abs(read.num - center) <= 1) || (kind != "adc" && kind != "dac"))
      throw std::runtime_error("invalid RF center readback from " + entry.first);
    if (kind == "adc") ++adc;
    else ++dac;
  }
  if (adc != carrier["nof_antennas_ul"].as_int() || dac != carrier["nof_antennas_dl"].as_int())
    throw std::runtime_error("RF center readback must cover every radio port");
}

static void requireCarrier(const Json& hardware, const Json& cfg, const Json& activation,
                           const std::filesystem::path& activation_path = {}, const std::filesystem::path& hardware_path = {}) {
  if (hardware.has("bandwidth_profiles") != activation.has("channel_bandwidth_mhz"))
    throw std::runtime_error("activation and image disagree about bandwidth selection");
  const auto* passband = rfPassband(hardware);
  if (!passband && (activation.has("center_freq_hz") || activation.has("rf_center_generation")))
    throw std::runtime_error("activation requests RF center selection on a fixed-center image");
  if (!hardware.has("bandwidth_profiles")) return;
  const auto& c = cfg["carrier"];
  const auto width = activation["channel_bandwidth_mhz"].as_num();
  const auto rate = hardware["phy_hz"].as_num();
  if (width == c["channel_bandwidth_mhz"].as_num() && rate == c["sample_rate_hz"].as_num() &&
      c["scs_khz"].as_num() == hardware["scs_khz"].as_num() &&
      c["fft_size"].as_num() * c["scs_khz"].as_num() * 1000 == rate &&
      cfg["prach"]["fft_size"].as_num() == c["fft_size"].as_num() &&
      c["center_freq_hz"].as_num() == hardware["center_freq_hz"].as_num() &&
      std::any_of(hardware["bandwidth_profiles"].arr.begin(), hardware["bandwidth_profiles"].arr.end(),
                  [&](const auto& p) { return width == p["channel_bandwidth_mhz"].as_num() && c["n_rb"].as_num() == p["n_rb"].as_num(); })) {
    if (passband) {
      const auto& center = activation["center_freq_hz"];
      if (!integralHz(center) || center.num - width * 500'000 < passband->arr[0].num ||
          center.num + width * 500'000 > passband->arr[1].num)
        throw std::runtime_error("the complete requested channel must fit the verified RF passband");
      if (std::fmod(center.num - hardware["center_freq_hz"].num, c["scs_khz"].num * 1000) != 0)
        throw std::runtime_error("RF center is off the selectable image's channel raster");
      if (!activation_path.empty())
        requireRfReadback(hardware, c, activation, activation_path, hardware_path);
    }
    return;
  }
  throw std::runtime_error("carrier geometry does not match an operating profile of the image");
}

struct StatsText {
  std::array<char, ServiceIo::kBytes> bytes{};
  size_t size = 0;
  bool overflow = false;
  void append(const char* format, ...) {
    va_list args; va_start(args, format);
    const int n = std::vsnprintf(bytes.data() + size, bytes.size() - size, format, args);
    va_end(args);
    if (n < 0 || size_t(n) >= bytes.size() - size) overflow = true;
    else size += size_t(n);
  }
};
static void printStats(const RuStats& s, ServiceIo* io = nullptr, const StallTrace::UsageDelta* usage = nullptr) {
  StatsText text;
  const auto data = s.windows(false), control = s.windows(true);
  const std::pair<const char*, uint64_t> fields[] = {
      {"cplane_dl", s.cplane_dl}, {"cplane_ul", s.cplane_ul}, {"cplane_prach", s.cplane_prach},
      {"cplane_idle", s.cplane_idle},
      {"uplane_dl", s.uplane_dl}, {"ul_uplane_sent", s.ul_uplane_sent}, {"datapath_miss", s.datapath_miss},
      {"dropped_invalid", s.dropped_invalid}, {"dropped_eaxc", s.dropped_eaxc},
      {"dropped_section", s.dropped_section}, {"dropped_capacity", s.dropped_capacity},
      {"dropped_grant", s.dropped_grant}, {"dropped_iq", s.dropped_iq}, {"dropped_symbol", s.dropped_symbol},
      {"seq_gaps", data.sequence_errors}, {"rx_early", data.early}, {"rx_on_time", data.on_time}, {"rx_late", data.late},
      {"rx_early_c", control.early}, {"rx_on_time_c", control.on_time}, {"rx_late_c", control.late},
      {"unattributed_corrupt", s.unattributed_corrupt}, {"dropped_untimed", s.dropped_untimed}};
  // The offsets `rx_early`/`rx_on_time`/`rx_late` classified: `windows_us` is
  // set from this spread, not by widening a window until the counters go quiet.
  const std::pair<const char*, RuStats::Offsets> planes[] = {
      {"cp_dl", s.cp_dl}, {"cp_ul", s.cp_ul}, {"up_dl", s.up_dl}};
  text.append("{\"type\":\"ru_stats\"");
  for (const auto& field : fields) text.append(",\"%s\":%llu", field.first, (unsigned long long)field.second);
  for (const auto& plane : planes)
    text.append(",\"%s_min_ns\":%lld,\"%s_max_ns\":%lld", plane.first, (long long)plane.second.min,
                plane.first, (long long)plane.second.max);
  text.append(",\"eaxc\":{");
  bool first = true;
  for (const auto& [eaxc, endpoint] : s.eaxc) {
    text.append("%s\"%u\":{", first ? "" : ",", eaxc);
    first = false;
    for (const auto& [name, plane] : {std::make_pair("data", endpoint.data),
                                    std::make_pair("control", endpoint.control)})
      text.append("\"%s\":{\"on_time\":%llu,\"early\":%llu,\"late\":%llu,"
                  "\"sequence_errors\":%llu,\"received\":%llu},", name,
                  (unsigned long long)plane.on_time, (unsigned long long)plane.early,
                  (unsigned long long)plane.late, (unsigned long long)plane.sequence_errors,
                  (unsigned long long)plane.received);
    text.append("\"corrupt\":%llu,\"transmitted\":%llu}",
                (unsigned long long)endpoint.corrupt, (unsigned long long)endpoint.transmitted);
  }
  // A reader watching a live run has this line in a pipe or a log file, which
  // is block buffered; the counters are of no use a kilobyte late.
  text.append("}");
  if (usage) text.append(",\"thread_usage_valid\":%s,\"thread_nvcsw\":%llu,\"thread_nivcsw\":%llu,\"thread_minflt\":%llu,\"thread_majflt\":%llu",
                         usage->valid ? "true" : "false", (unsigned long long)usage->nvcsw,
                         (unsigned long long)usage->nivcsw, (unsigned long long)usage->minflt, (unsigned long long)usage->majflt);
  text.append("}\n");
  if (text.overflow) {
    if (io) ++io->log_refused;
    else throw std::runtime_error("ru_stats output exceeds bound");
  } else if (io) io->write(stdout, text.bytes.data(), text.size);
  else { std::fwrite(text.bytes.data(), 1, text.size, stdout); std::fflush(stdout); }
}

// Same counters as ru_stats, with the sole U-plane authority supplied by the
// acknowledged fabric snapshot in hardware mode. No reclassification here.
static void printPm(const RuStats& stats, ServiceIo& io, uint64_t now, const FabricUplaneDatapath* fabric = nullptr,
                    bool inactive = false, bool complete = true) {
  RuStats sample = stats;
  if (fabric) fabric->windowCounters(sample);
  StatsText text;
  text.append("{\"type\":\"pm_rx_windows\",\"gps_ns\":%llu,\"hardware\":%s,\"snapshot_refused\":%llu",
              (unsigned long long)now, fabric || inactive ? "true" : "false",
              (unsigned long long)(fabric ? fabric->snapshotRefused() : 0));
  if (inactive) text.append(",\"source\":\"inactive-netdev\",\"complete\":%s", complete ? "true" : "false");
  text.append(",\"eaxc\":{");
  bool first = true;
  for (const auto& [eaxc, endpoint] : sample.eaxc) {
    text.append("%s\"%u\":{", first ? "" : ",", eaxc); first = false;
    for (const auto& [name, plane] : {std::make_pair("data", endpoint.data), std::make_pair("control", endpoint.control)})
      text.append("\"%s\":{\"on_time\":%llu,\"early\":%llu,\"late\":%llu,\"sequence_errors\":%llu},", name,
          (unsigned long long)plane.on_time, (unsigned long long)plane.early, (unsigned long long)plane.late,
          (unsigned long long)plane.sequence_errors);
    text.append("\"corrupt\":%llu}", (unsigned long long)endpoint.corrupt);
  }
  text.append("},\"unattributed_corrupt\":%llu}\n", (unsigned long long)sample.unattributed_corrupt);
  if (text.overflow) ++io.log_refused;
  else io.write(stdout, text.bytes.data(), text.size);
}

class InactiveIngress {
 public:
  InactiveIngress(RawSocketTransport& wire, const std::string& interface)
      : wire_(wire), stats_("/sys/class/net/" + interface + "/statistics/") {}

  bool complete(const RuStats& stats) {
    const std::array<uint64_t, 6> current{
        wire_.driverCounter("fabric_rx_drops"), wire_.driverCounter("ps_rx_drops"),
        wire_.driverCounter("rx_completion_stalls"), read("rx_errors"), read("rx_dropped"), stats.dropped_untimed};
    const auto drops = wire_.statistics().tp_drops;
    const bool good = previous_ == current && !drops;
    if (!good && previous_)
      std::fprintf(stderr, "ru_daemon: inactive PM receive discontinuity: socket_drops=%u\n", drops);
    previous_ = current;
    return good;
  }

 private:
  uint64_t read(const char* name) const {
    uint64_t value;
    if (!(std::ifstream(stats_ + name) >> value))
      throw std::runtime_error("cannot read receive statistic " + stats_ + name);
    return value;
  }

  RawSocketTransport& wire_;
  std::string stats_;
  std::optional<std::array<uint64_t, 6>> previous_;
};

[[maybe_unused]] static void printFrameLatency(const RuSession& ru) {
  const auto& interleave = ru.ulInterleaveStats();
  std::printf(" ul_interleave_pairs=%llu ul_hold_timeouts=%llu ul_hold_bypasses=%llu",
              (unsigned long long)interleave.pairs, (unsigned long long)interleave.timeouts,
              (unsigned long long)interleave.bypasses);
  const auto& mitigation = ru.ulMitigationStats();
  std::printf(" ul_suppressed_for_prach=%llu prach_after_uplink=%llu ul_meter_late=%llu",
              (unsigned long long)mitigation.ul_suppressed_for_prach,
              (unsigned long long)mitigation.prach_after_uplink,
              (unsigned long long)mitigation.ul_meter_late);
  std::printf(" ul_keepalive_written=%llu ul_keepalive_refused=%llu ul_keepalive_deferred=%llu",
              (unsigned long long)mitigation.ul_keepalive_written,
              (unsigned long long)mitigation.ul_keepalive_refused,
              (unsigned long long)mitigation.ul_keepalive_deferred);
  const auto& s = ru.frameLatency();
  std::printf(" cp_frames=%llu cp_committed=%llu cp_no_grants=%llu cp_trace_overwritten_pending=%llu cp_clock_errors=%llu"
              " cp_queue_max_ns=%llu cp_commit_max_ns=%llu cp_service_max_ns=%llu",
              (unsigned long long)s.received, (unsigned long long)s.committed, (unsigned long long)s.no_grants,
              (unsigned long long)s.overwritten_pending, (unsigned long long)s.clock_errors,
              (unsigned long long)s.max_queue_ns, (unsigned long long)s.max_commit_ns, (unsigned long long)s.max_service_ns);
  for (const auto& entry : {std::make_pair("queue", s.queue), std::make_pair("commit", s.commit), std::make_pair("service", s.service)})
    for (size_t i = 0; i < entry.second.size(); ++i)
      std::printf(" cp_%s_%s%lluus=%llu", entry.first, i < s.limits_us.size() ? "le" : "gt",
                  (unsigned long long)(i < s.limits_us.size() ? s.limits_us[i] : s.limits_us.back()),
                  (unsigned long long)entry.second[i]);
}

// One event loop for software and inactive-observation datapaths. Busy-poll as the DU's OFH receiver does:
// deadlines are fractions of a symbol. `tick` runs first in each iteration, so a
// fabric fault is seen before that iteration touches a DMA register. The
// counters are printed on every way out, a fatal fabric fault included, and on
// `kStatsPeriodNs` of radio time. The loop's read paces counter reporting;
// each dispatched message/batch has a separate post-write clock bound.
static constexpr uint64_t kStatsPeriodNs = 1'000'000'000;

template <typename Tick>
static void serve(RuSession& ru, Transport& wire, RadioClock& clock, Tick tick, ServiceIo& io, StallTrace& stalls,
                  uint64_t yield_ns = 0, FabricUplaneDatapath* fabric = nullptr, InactiveIngress* inactive = nullptr) {
  CooperativeYield cooperative_yield(yield_ns);
  struct Report {
    const RuSession& ru;
    ServiceIo& io;
    const CooperativeYield& cooperative_yield;
    ~Report() {
      if (cooperative_yield.enabled()) {
        StatsText status;
        status.append("cooperative_yield: pauses=%llu max_observed_pause_ns=%llu\n",
                      (unsigned long long)cooperative_yield.count(), (unsigned long long)cooperative_yield.maxPauseNs());
        io.write(stdout, status.bytes.data(), status.size);
      }
      printStats(ru.stats(), &io);
    }
  } report{ru, io, cooperative_yield};
  if (yield_ns) {
    StatsText status;
    status.append("cooperative_yield: interval_ns=%llu requested_pause_ns=%llu\n",
                  (unsigned long long)CooperativeYield::kIntervalNs, (unsigned long long)yield_ns);
    io.write(stdout, status.bytes.data(), status.size);
  }
  std::vector<uint8_t> packet;
  uint64_t next_stats = 0, next_pm = 0, pm_stamp = 0;
  RuStats pm_control;
  while (!stop_requested) {
    if (reload_requested) {
      if (inactive) throw std::runtime_error("inactive receive observation cannot reload activation");
      if (io.requestReload()) reload_requested = 0;
    }
    bool reloaded = false;
    if (const auto* activation = io.activation()) {
      ru.setActive(*activation);
      io.consumedActivation();
      static constexpr char message[] = "ru_daemon: activation reloaded\n";
      io.write(stdout, message, sizeof message - 1);
      reloaded = true;
    }
    tick();
    const bool received = wire.poll(packet);
    const uint64_t now = clock.gps_ns();
    // A frame without an arrival stamp cannot be placed in a reception window.
    if (!received) ru.advance(now);
    else if (const auto arrival = wire.receiveTimeNs()) {
      stalls.observe(packet, arrival, now, reloaded);
      ru.process(packet, *arrival, now, wire.receiveStampIsPhc());
    } else {
      const auto trace_rx = wire.traceReceiveTimeNs().value_or(now);
      stalls.observe(packet, trace_rx, now, reloaded);
      ru.process(packet, trace_rx, now, false, false);
    }
    if (fabric && fabric->takeCounters()) printPm(pm_control, io, pm_stamp, fabric);
    const bool stats = now >= next_stats;
    if (stats) {
      next_stats = now + kStatsPeriodNs;
      const auto usage = stalls.snapshot();
      printStats(ru.stats(), &io, &usage);
    }
    if (now >= next_pm) {
      next_pm = (now / kStatsPeriodNs + 1) * kStatsPeriodNs;
      if (fabric) {
        if (fabric->requestCounters()) { pm_control = ru.stats(); pm_stamp = now; }
        else {
          StatsText refused;
          refused.append("{\"type\":\"pm_snapshot_refused\",\"count\":%llu}\n", (unsigned long long)fabric->snapshotRefused());
          io.write(stdout, refused.bytes.data(), refused.size);
        }
      } else printPm(ru.stats(), io, now, nullptr, inactive != nullptr, !inactive || inactive->complete(ru.stats()));
    }
    stalls.previous(now, received, stats);
    cooperative_yield.tick();
  }
}

// Hardware control/management loop: PL autonomously terminates real-time C-plane
// and U-plane; PS polls fabric health, handles SIGHUP activation reload, and
// reads periodic 1 s PL counter snapshots without an AF_PACKET real-time path.
static void serveHardware(FabricRadio& radio, ServiceIo& io, StallTrace& stalls, const Json& activation) {
  RuStats hw_stats;
  for (const auto& [name, endpoint] : activation["endpoints"].obj)
    hw_stats.eaxc.try_emplace(uint16_t(endpoint["eaxc"].as_int()));
  struct Report {
    const RuStats& stats;
    ServiceIo& io;
    ~Report() { printStats(stats, &io); }
  } report{hw_stats, io};
  uint64_t next_pm = 0, pm_stamp = 0;
  timespec sleep_ts{0, 100'000}; // 100 us management poll interval (no RT C-plane on PS)
  while (!stop_requested) {
    if (reload_requested && io.requestReload()) reload_requested = 0;
    if (const auto* reloaded = io.activation()) {
      radio.datapath().setActive(*reloaded);
      io.consumedActivation();
      static constexpr char message[] = "ru_daemon: PL endpoint activation reloaded\n";
      io.write(stdout, message, sizeof message - 1);
    }
    radio.poll();
    const uint64_t now = radio.clock().gps_ns();
    hw_stats.dropped_symbol += radio.datapath().advance(now);
    if (radio.datapath().takeCounters()) {
      radio.datapath().windowCounters(hw_stats);
      const auto usage = stalls.snapshot();
      printPm(hw_stats, io, pm_stamp, &radio.datapath());
      printStats(hw_stats, &io, &usage);
    }
    if (now >= next_pm) {
      next_pm = (now / kStatsPeriodNs + 1) * kStatsPeriodNs;
      if (radio.datapath().requestCounters()) {
        pm_stamp = now;
      } else {
        StatsText refused;
        refused.append("{\"type\":\"pm_snapshot_refused\",\"count\":%llu}\n",
                       (unsigned long long)radio.datapath().snapshotRefused());
        io.write(stdout, refused.bytes.data(), refused.size);
      }
    }
    nanosleep(&sleep_ts, nullptr);
  }
}

int main(int argc, char** argv) try {
  std::string config_path = "ru_config.json", deployment_path = "ru_deployment.json", activation_path;
  std::string hardware_path, record_path;
  const auto enabled = [](const char* name, bool default_on = true) {
    const char* value = std::getenv(name);
    if (value && std::string(value) != "0" && std::string(value) != "1")
      throw std::runtime_error(std::string(name) + " must be 0 or 1");
    return value ? std::string(value) == "1" : default_on;
  };
  const bool prach_priority = enabled("ORU_PRACH_PRIORITY"), ul_meter = enabled("ORU_UL_METER", false);
  const bool ul_keepalive = enabled("ORU_UL_KEEPALIVE");
  const bool allow_ul_rb1 = enabled("ORU_ALLOW_UL_RB1", false);
  const char* interleave_env = std::getenv("ORU_UL_INTERLEAVE");
  if (interleave_env && std::string(interleave_env) != "0" && std::string(interleave_env) != "1")
    throw std::runtime_error("ORU_UL_INTERLEAVE must be 0 or 1");
  bool interleave_ul = !interleave_env || std::string(interleave_env) == "1";
  uint64_t hold_us = RuSession::kUlHoldNs / 1000;
  uint64_t record_frames = 4096;
  bool loopback = false, check_config = false, capabilities = false, keep_rt_budget = false, observe_inactive = false;
  for (int i = 1; i < argc; ++i) {
    std::string a = argv[i];
    if (a == "--loopback") loopback = true;
    else if (a == "--capabilities") capabilities = true;
    else if (a == "--no-ul-interleave") interleave_ul = false;
    else if (a == "--ul-interleave-hold-us" && i + 1 < argc) hold_us = std::stoull(argv[++i]);
    else if (a == "--activation" && i + 1 < argc) activation_path = argv[++i];
    else if (a == "--check-config") check_config = true;
    else if (a == "--observe-inactive") observe_inactive = true;
    else if (a == "--keep-rt-budget") keep_rt_budget = true;
    else if (a == "--config" && i + 1 < argc) config_path = argv[++i];
    else if (a == "--deployment" && i + 1 < argc) deployment_path = argv[++i];
    else if (a == "--hardware" && i + 1 < argc) hardware_path = argv[++i];
    else if (a == "--record" && i + 1 < argc) record_path = argv[++i];
    else if (a == "--record-frames" && i + 1 < argc) record_frames = std::stoull(argv[++i]);
    else {
      std::printf("usage: ru_daemon [--config ru_config.json] [--deployment ru_deployment.json] --activation activation.json\n"
                  "  [--loopback | --check-config | --observe-inactive] [--hardware oru_hardware.json]\n"
                  "  (datapath comes from deployment; --capabilities reads --config, --deployment and,\n"
                  "   for the hardware datapath, --hardware)\n"
                  "  [--record frames.ofh [--record-frames 4096]]\n"
                  "  ORU_UL_KEEPALIVE=0 disables idle data-store keep-alives (default 1 for hardware)\n"
                  "  ORU_PRACH_PRIORITY=0 disables PRACH precedence (default 1 for hardware)\n"
                  "  ORU_UL_METER=1 enables optional UL/PRACH store metering (default 0)\n"
                  "  ORU_DAEMON_YIELD_NS=0..25000 requests a poll-loop pause (default 0)\n"
                  "  ORU_ALLOW_UL_RB1=1 enables opt-in UL rb=1 compatibility for CONF v11 3.2.5.1.3 (default 0: strict CUS v22 rb=0)\n"
                  "  [--no-ul-interleave] (ORU_UL_INTERLEAVE=0 restores serial UL/PRACH; default 1 for hardware)\n"
                  "  [--ul-interleave-hold-us 120] (0..120 us; minimum retained lead 200 us)\n"
                  "  trace build: cplane_frame (last 1024; PHC/NAPI, dequeue, last_commit_by_ns)\n"
                  "  [--keep-rt-budget]  (keep sched_rt_runtime_us; by default a real-time daemon\n"
                  "   sets it to -1 while it runs and restores it on exit)\n");
      return a == "-h" || a == "--help" ? 0 : 2;
    }
  }

  if (hold_us > RuSession::kUlHoldNs / 1000) throw std::runtime_error("UL hold must be 0..120 us");
  const uint64_t yield_ns = CooperativeYield::parse(std::getenv("ORU_DAEMON_YIELD_NS"));
  const Json cfg = loadJson(config_path, "siderix-nr-carrier-v1");
  const Json deployment = loadJson(deployment_path, "siderix-nr-ru-deployment-v5");
  if (capabilities) {
    // What the deployment's datapath holds, for the M-plane to advertise.
    const bool hardware_datapath = deployment["datapath"].as_str() == "hardware";
    const Json hardware = hardware_datapath ? loadHardware(hardware_path) : Json{};
    const unsigned citations = hardware_datapath ? FabricUplaneDatapath::kMaxControlSectionsPerDataSection
                                                 : SoftwareSymbolDatapath::kMaxControlSectionsPerDataSection;
    const unsigned min_l2_mtu = hardware_datapath ? FabricUplaneDatapath::ratedL2Mtu(hardware)
                                                  : SoftwareSymbolDatapath::minL2MtuFor(cfg);
    // The hardware port's bound is a fact of its bitstream's description.
    const unsigned max_payload = hardware_datapath
        ? unsigned(hardware["network"]["max_ethernet_payload"].as_int())
        : RawSocketTransport::kMaxEthernetPayload;
    auto types = [](const auto& list) {
      std::string out;
      for (auto type : list) out += (out.empty() ? "" : ",") + std::to_string(unsigned(type));
      return "[" + out + "]";
    };
    std::printf("{\"max_sections_per_symbol\":%u,\"max_sections_per_slot\":%u,"
                "\"max_control_sections_per_data_section\":%u,\"min_l2_mtu\":%u,\"max_ethernet_payload\":%u,\"syminc\":%s,"
                "\"section_types\":{\"data\":%s,\"prach\":%s},"
                "\"extensions\":[],\"compression\":[",
                oran::kIpMaxSectionsPerSymbol, oran::kIpMaxSectionsPerSlot,
                citations, min_l2_mtu, max_payload, kSymIncSupported ? "true" : "false",
                types(kDataSectionTypes).c_str(), types(kPrachSectionTypes).c_str());
    bool first = true;
    for (const auto& format : iqFormats(cfg, hardware_datapath)) {
      std::printf("%s{\"method\":\"%s\",\"bitwidth\":%u,\"static\":%s}", first ? "" : ",",
                  format.compression.type == ocudu::ofh::compression_type::none ? "none" : "bfp",
                  format.compression.data_width, format.static_header ? "true" : "false");
      first = false;
    }
    std::printf("]");
    if (hardware.has("bandwidth_profiles")) {
      std::ostringstream profiles;
      const char* separator = "";
      for (const auto& profile : hardware["bandwidth_profiles"].arr) {
        profiles << separator << "{\"config\":" << std::quoted(profile["config"].as_str())
                 << ",\"deployment\":" << std::quoted(profile["deployment"].as_str()) << "}";
        separator = ",";
      }
      std::printf(",\"bandwidth_profiles\":[%s]", profiles.str().c_str());
    }
    if (const auto* range = rfPassband(hardware))
      std::printf(",\"rf_passband_hz\":[%.0f,%.0f]", range->arr[0].num, range->arr[1].num);
    std::printf("}\n");
    return 0;
  }
  const Json activation = loadJson(activation_path, "siderix-nr-ru-activation-v1");
  assertEndpointFormats(iqFormats(cfg, deployment["datapath"].as_str() == "hardware"), activation);
  const auto datapath_kind = deployment["datapath"].as_str();
  if (observe_inactive && (loopback || datapath_kind != "hardware" ||
      std::any_of(activation["endpoints"].obj.begin(), activation["endpoints"].obj.end(),
                  [](const auto& item) { return item.second["active"].as_bool(); })))
    throw std::runtime_error("inactive observation requires hardware and all endpoint activations false");
  const bool inspect_image = datapath_kind == "hardware" &&
      ((!check_config && !loopback) || !hardware_path.empty() || activation.has("channel_bandwidth_mhz"));
  const Json hardware = inspect_image ? loadHardware(hardware_path) : Json{};
  if (inspect_image) requireCarrier(hardware, cfg, activation, !check_config && !loopback ? activation_path : "", hardware_path);
  L2Config l2{parseMac(deployment["port_mac"].as_str()), parseMac(activation["du_mac"].as_str()),
              static_cast<uint16_t>(activation["vlan"].as_int()),
              static_cast<uint16_t>(activation["vlan"].as_int())};
  const RuWindows windows = ruWindows(deployment);
  if (datapath_kind == "hardware")
    FabricUplaneDatapath::validateHardwareWindows(deployment, FabricUplaneDatapath::d1PacingLeadClocks(cfg));
  const long capacity = deployment["pending_symbol_capacity"].as_int();
  if (capacity <= 0) throw std::runtime_error("pending_symbol_capacity must be positive");

  if (check_config) return 0;  // Parse the same startup configuration without hardware.
  if (loopback) {
    SoftwareSymbolDatapath datapath;
    LoopbackTransport tx(l2);
    RuSession ru(cfg, activation, tx, datapath, windows, capacity);
    std::printf("ru_daemon: loopback smoke test (no interface or radio samples)\n");
    // Feed associated DL control/IQ and a reference-built UL C-plane grant.
    UplaneMessage dl;
    dl.dir = Direction::downlink;
    dl.slot = {0, 0, 0, 0};
    const auto dl_format = iqFormat(endpointCompression(activation, "tx0"));
    dl.compr_width = dl_format.compression.data_width;
    dl.compr_method = dl_format.compression.type;
    dl.static_compression = dl_format.static_header;
    dl.scs = ocudu::to_subcarrier_spacing(std::to_string(cfg["carrier"]["scs_khz"].as_int()));
    dl.prbs.assign(static_cast<size_t>(cfg["carrier"]["n_rb"].as_int()), PrbSamples{});
    const uint16_t dl_eaxc = endpointEaxcs(activation, "tx").at(0);
    const uint16_t ul_eaxc = endpointEaxcs(activation, "rx").at(0);
    auto injectControl = [&](const auto& cp, uint16_t eaxc, bool fixed) {
      auto builder = fixed ? ocudu::ofh::create_ofh_control_plane_static_compression_message_builder() :
                             ocudu::ofh::create_ofh_control_plane_dynamic_compression_message_builder();
      unsigned header = ecpriBuilder().get_header_size(ocudu::ecpri::message_type::rt_control_data).value();
      std::vector<uint8_t> frame(header + 256);
      unsigned size = builder->build_dl_ul_radio_channel_message({frame.data() + header, frame.size() - header}, cp);
      frame.resize(header + size);
      ecpriBuilder().build_control_packet(frame, {eaxc, 0x80});
      tx.inject(frame, l2.vlan_cp);
    };
    ocudu::ofh::cplane_section_type1_parameters cp{};
    cp.radio_hdr.direction = Direction::downlink;
    cp.radio_hdr.slot = ocudu::slot_point(ocudu::to_numerology_value(dl.scs), 0);
    cp.section_fields.common_fields.nof_prb = cfg["carrier"]["n_rb"].as_int();
    cp.section_fields.common_fields.re_mask = 0xfff;
    cp.section_fields.common_fields.nof_symbols = 1;
    cp.compr_params = dl_format.compression;
    injectControl(cp, dl_eaxc, dl.static_compression);
    std::vector<uint8_t> f;
    buildUplane(f, dl_eaxc, 0, dl);
    tx.inject(f, l2.vlan_up);
    cp.radio_hdr.direction = Direction::uplink;
    cp.radio_hdr.slot = ocudu::slot_point(ocudu::to_numerology_value(dl.scs), 0, 8, 0);
    const auto ul_format = iqFormat(endpointCompression(activation, "rx0"));
    cp.compr_params = ul_format.compression;
    injectControl(cp, ul_eaxc, ul_format.static_header);
    std::vector<uint8_t> in;
    while (tx.poll(in)) ru.process(in, 0);
    ru.advance(9'000'000);  // Expire the unsupplied symbol, without inventing IQ.
    printStats(ru.stats());
    return 0;
  }

  if (datapath_kind != "software" && datapath_kind != "hardware")
    throw std::runtime_error("deployment datapath must be software or hardware");
  const int policy = sched_getscheduler(0);
  const bool realtime = policy == SCHED_FIFO || policy == SCHED_RR;
  if (keep_rt_budget || !realtime)
    std::printf("rt_budget: %s; sched_rt_runtime_us unchanged\n", keep_rt_budget ? "--keep-rt-budget" : "not a real-time task");
  const RtBudget rt_budget(realtime && !keep_rt_budget);
  for (int number : {SIGINT, SIGTERM}) std::signal(number, [](int) { stop_requested = 1; });
  std::signal(SIGHUP, [](int) { reload_requested = 1; });
  // The watchdog fork has finished before locking: no post-mlock fork/COW.
  lockServiceMemory();
  ServiceIo io;
  io.loader([&] {
    auto next = loadJson(activation_path, "siderix-nr-ru-activation-v1");
    if (inspect_image) requireCarrier(hardware, cfg, next, activation_path, hardware_path);
    if (hardware.has("rf_passband_hz") &&
        (next["center_freq_hz"].num != activation["center_freq_hz"].num ||
         next["rf_center_generation"].as_str() != activation["rf_center_generation"].as_str()))
      throw std::runtime_error("RF center and readback generation cannot change while the daemon is active");
    return next;
  });
  StallTrace stalls;
  if (datapath_kind == "software") {
    // The reference datapath: the whole fronthaul on a host packet socket,
    // which is what `ofh_vectors` replays through the fabric engine.
    const std::string interface = deployment["network_interface"].as_str();
    FrameRecorder recorder(record_path, record_frames, io);
    RawSocketTransport wire(interface, l2, RxStamp::kernel, &recorder);
    SoftwareSymbolDatapath datapath;
    SystemRadioClock clock;
    RuSession ru(cfg, activation, wire, datapath, windows, capacity, false, RuSession::kUlHoldNs, false, 0, false, allow_ul_rb1);
    std::printf("ru_daemon: terminating the DU on %s without a radio (uplink requests expire)\n",
                interface.c_str());
    std::fflush(stdout);
    serve(ru, wire, clock, [&] { datapath.discardDownlink(); }, io, stalls, yield_ns);
    io.flush(); io.printStats(); stalls.print();
    return 0;
  }
  siderix::radio::DevMemory memory;  // Radio registers only; the kernel owns network DMA.
  SystemRadioClock reference;
  auto operating_cfg = cfg;
  if (hardware.has("rf_passband_hz"))
    operating_cfg.obj.at("carrier").obj.at("center_freq_hz") = activation["center_freq_hz"];
  FabricRadio radio(hardware, operating_cfg, activation, deployment, memory, reference,
      observe_inactive ? FabricRadio::Mode::receive_observation : FabricRadio::Mode::active, allow_ul_rb1);
  if (observe_inactive) {
    // Inactive PM mode releases fabric ingress so Linux receives timestamped frames via ps_rx.
    FrameRecorder recorder(record_path, record_frames, io);
    const std::string interface = deployment["network_interface"].as_str();
    RawSocketTransport wire(interface, l2, RxStamp::phc, &recorder);
    InactiveIngress ingress(wire, interface);
    SoftwareSymbolDatapath datapath;
    RuSession ru(operating_cfg, activation, wire, datapath, windows, capacity, false, RuSession::kUlHoldNs, false, 0, false, allow_ul_rb1);
    static constexpr char ready[] = "ru_daemon: receiving for PM with radio and fabric grants disabled\n";
    io.write(stdout, ready, sizeof ready - 1);
    serve(ru, wire, radio.clock(), [&] { radio.poll(); radio.datapath().advance(0); }, io, stalls, yield_ns, nullptr, &ingress);
    radio.datapath().claimIngress(activation, deployment);
    io.flush();
    return 0;
  }
  (void)prach_priority; (void)ul_meter; (void)ul_keepalive; (void)interleave_ul;
  static constexpr char armed[] = "ru_daemon: armed; FPGA PL terminating C-plane and U-plane autonomously\n";
  io.write(stdout, armed, sizeof armed - 1);
  // PL owns both U-plane and C-plane counters; print them on clean stop and fault.
  const auto engine_stats = [&](bool after_fault) {
    io.flush();
    io.printStats();
    radio.datapath().printLatePlayout();
    if (const auto& fault = radio.datapath().lastFault()) radio.datapath().printRecord("fault_record", *fault);
    std::fflush(stdout);
    const auto counters = radio.datapath().counters(after_fault);
    std::printf("engine_stats%s", after_fault ? " after_fault" : "");
    for (const auto& counter : counters)
      std::printf(" %s=%llu", counter.first, static_cast<unsigned long long>(counter.second));
    std::printf("\n");
    std::fflush(stdout);
  };
  try {
    serveHardware(radio, io, stalls, activation);
  } catch (const std::exception&) {
    // The fault still ends the service; RF is muted first, as on a clean stop.
    radio.withdraw();
    try {
      engine_stats(true);
    } catch (const std::exception& e) {
      std::fprintf(stderr, "ru_daemon: engine_stats unavailable after the fault: %s\n", e.what());
    }
    throw;
  }
  radio.stop();
  engine_stats(false);
  return 0;
} catch (const std::exception& e) {
  std::fprintf(stderr, "ru_daemon: %s\n", e.what());
  return 1;
}
