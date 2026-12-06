// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// O-RU timing relative to the antenna reference point. Symbol boundaries use
// the pinned OCUDU cyclic-prefix law; reception and transmission windows are
// supplied by the RU deployment, not inferred from the DU's T1a/Ta4 settings.
#pragma once
#include <algorithm>
#include <cassert>
#include <cstdint>
#include <ctime>
#include <vector>

#include "json.hpp"
#include "oran_planes.hpp"
#include "ocudu/ran/cyclic_prefix.h"

namespace nrru {

constexpr unsigned kSymbolsPerSlot = ocudu::get_nsymb_per_slot(ocudu::cyclic_prefix::NORMAL);
constexpr int64_t kFrameNs = 10'000'000;
constexpr int64_t kWireFramePeriodNs = 256 * kFrameNs;

// CUS frameStructure, Table 7.5.2.13-3. A zero result is a reserved encoding.
constexpr unsigned prachScsHz(ocudu::ofh::cplane_scs scs) {
  using ocudu::ofh::cplane_scs;
  switch (scs) {
    case cplane_scs::kHz15: return 15'000;
    case cplane_scs::kHz30: return 30'000;
    case cplane_scs::kHz60: return 60'000;
    case cplane_scs::kHz120: return 120'000;
    case cplane_scs::kHz1_25: return 1'250;
    case cplane_scs::kHz5: return 5'000;
    default: return 0;
  }
}

enum class WindowPosition { early, on_time, late };

// Chronological offsets from the start of the associated antenna symbol.
// T2a reception: [-T2a_max, -T2a_min]. Ta3 transmission: [Ta3_min, Ta3_max].
struct TimeWindow {
  int64_t begin_ns, end_ns;

  WindowPosition classify(int64_t offset_ns) const {
    assert(begin_ns <= end_ns);
    const auto count = oran::timeOffsetClocks(offset_ns);
    if (count < oran::timeOffsetClocks(begin_ns)) return WindowPosition::early;
    if (count > oran::timeOffsetClocks(end_ns)) return WindowPosition::late;
    return WindowPosition::on_time;
  }
};

struct RuWindows {
  TimeWindow cp_dl, cp_ul, up_dl, up_ul;
  // Optional service headroom; does not redefine the declared windows.
  int64_t cp_late_margin_ns = 0;
};

// The synchronized radio time base, in nanoseconds since the GPS epoch.
struct RadioClock {
  virtual ~RadioClock() = default;
  virtual uint64_t gps_ns() = 0;
};

// CLOCK_REALTIME, assumed PTP/GPS-disciplined UTC, on the DU's epoch arithmetic:
// references/ocudu/lib/ofh/timing/realtime_timing_worker.h gps_clock
// (Unix time of the GPS epoch, 315964800 s, minus the 18 leap seconds since).
struct SystemRadioClock final : RadioClock {
  static constexpr uint64_t kUnixToGpsSeconds = 315'964'800 - 18;
  static uint64_t fromUnixTime(uint64_t seconds, uint64_t nanoseconds) {
    return (seconds - kUnixToGpsSeconds) * 1'000'000'000 + nanoseconds;
  }
  uint64_t gps_ns() override {
    timespec now;
    clock_gettime(CLOCK_REALTIME, &now);
    return fromUnixTime(now.tv_sec, now.tv_nsec);
  }
};

// radio_timebase through its clock GPIO, the native read of radio-time.md: word 0
// is the GPS second latched from the PHC in hardware, word 2 is
// {cycle[27:0], arm_rejected, reserved, locked, valid}. Time is never returned
// without `valid`. `Word` is the register type; a test scripts its reads.
template <typename Word = volatile uint32_t>
class FabricRadioClock final : public RadioClock {
 public:
  FabricRadioClock(Word* gpio, unsigned clock_hz) : gpio_(gpio), clock_hz_(clock_hz) {
    assert(gpio && clock_hz && clock_hz <= 1u << 28);
  }

  uint64_t gps_ns() override {
    // A second may roll over between the reads; an equal pair brackets the cycle.
    for (unsigned attempt = 0; attempt != 4; ++attempt) {
      const uint32_t seconds = gpio_[0], word = gpio_[2];
      if (!(word & 1)) throw std::runtime_error("fabric radio time is not valid");
      if (word >> 4 >= clock_hz_) throw std::runtime_error("fabric cycle count exceeds the described clock rate");
      if (seconds == gpio_[0]) return seconds * 1'000'000'000ull + (word >> 4) * 1'000'000'000ull / clock_hz_;
    }
    throw std::runtime_error("fabric radio time changed during every read");
  }

 private:
  Word* gpio_;
  unsigned clock_hz_;
};

// TS 38.211 4.3.1: uplink frame i starts N_TA,offset before downlink frame i at
// the antenna. The DU only broadcasts the band's value (asn1_sys_info_packer.cpp,
// band_helper::get_ta_offset); advancing reception is the O-RU's duty (M-plane
// n-ta-offset), so the activation snapshot carries it in Tc.
inline int64_t uplinkAdvanceNs(const Json& activation) {
  const long tc = activation["n_ta_offset_tc"].as_int();
  // CUS v22 4.8.2: configurable up to 65535 Tc, preserved from activation.
  if (tc < 0 || tc > 65535)
    throw std::runtime_error("carrier N_TA,offset exceeds 0..65535 Tc");
  return ocudu::phy_time_unit::from_units_of_Tc(tc).to_nearest_samples(1'000'000'000);
}

// The O-RU receives only its own delay profile. DU windows and transport
// delay belong to the O-DU and never enter the daemon.
inline RuWindows ruWindows(const Json& deployment) {
  const Json& ru = deployment["windows_us"];
  auto ns = [&](const std::string& key) { return ru[key].as_int() * 1000; };
  auto reception = [&](const std::string& plane) {
    return TimeWindow{-ns("t2a_max_" + plane), -ns("t2a_min_" + plane)};
  };
  const int64_t margin = deployment.has("control_window_late_margin_ns")
      ? deployment["control_window_late_margin_ns"].as_int() : 0;
  if (margin < 0 || margin > 10'000)
    throw std::runtime_error("control_window_late_margin_ns must be in 0..10000");
  return {reception("cp_dl"), reception("cp_ul"), reception("up"),
          {ns("ta3_min"), ns("ta3_max")}, margin};
}

class Timing {
 public:
  Timing(unsigned scs_khz, int64_t uplink_advance_ns) : uplink_advance_ns_(uplink_advance_ns) {
    const auto scs = ocudu::to_subcarrier_spacing(std::to_string(scs_khz));
    if (scs == ocudu::subcarrier_spacing::invalid)
      throw std::runtime_error("unsupported carrier subcarrier spacing");
    slots_per_subframe_ = scs_khz / 15;
    const auto useful = ocudu::phy_time_unit::from_seconds(1.0 / (scs_khz * 1000));
    ocudu::phy_time_unit elapsed;
    for (unsigned symbol = 0; symbol != slots_per_subframe_ * kSymbolsPerSlot; ++symbol) {
      symbol_starts_ns_.push_back(elapsed.to_nearest_samples(1'000'000'000));
      elapsed += useful + ocudu::cyclic_prefix{}.get_length(symbol, scs);
    }
    assert(elapsed.to_nearest_samples(1'000'000'000) == 1'000'000);
  }

  // The same frame law on another symbol grid (PRACH startSymbolId).
  Timing atScs(unsigned scs_khz) const { return Timing(scs_khz, uplink_advance_ns_); }

  unsigned slots_per_subframe() const { return slots_per_subframe_; }

  // Absolute symbol coordinates, including the long CP and subframe rollover.
  int64_t symbolIndex(int64_t ns) const {
    const int64_t subframe = ns / 1'000'000 - (ns % 1'000'000 < 0);
    return subframe * int64_t(symbol_starts_ns_.size()) +
        (std::upper_bound(symbol_starts_ns_.begin(), symbol_starts_ns_.end(),
                          ns - subframe * 1'000'000) - symbol_starts_ns_.begin()) - 1;
  }
  int64_t symbolStartNs(int64_t index) const {
    const int64_t count = symbol_starts_ns_.size();
    const int64_t subframe = index / count - (index % count < 0);
    return subframe * 1'000'000 + symbol_starts_ns_[index - subframe * count];
  }

  bool valid(SlotSymbol s) const {
    return s.sfn < 1024 && s.subframe < 10 &&
           s.slot_in_subframe < slots_per_subframe_ && s.symbol < kSymbolsPerSlot;
  }

  // Nanoseconds from SFN zero; wire frameId carries only the low eight bits.
  int64_t symbolTimeNs(SlotSymbol s) const {
    assert(valid(s));
    return symbolStartNs(((s.sfn * 10 + s.subframe) * slots_per_subframe_ +
                          s.slot_in_subframe) * kSymbolsPerSlot + s.symbol);
  }

  // When the symbol is on air at the antenna: the only N_TA,offset application.
  int64_t airTimeNs(SlotSymbol s, Direction dir) const {
    return symbolTimeNs(s) - (dir == Direction::uplink ? uplink_advance_ns_ : 0);
  }

  // Type 1 references the start of CP. For PRACH the U-plane reference is
  // the first useful sample, independently of the C-plane startSymbolId.
  // CUS 4.4.3 and 7.5.2.12: timeOffset is relative to the slot, in Ts units;
  // repetitions advance by the PRACH useful duration (cpLength is zero).
  int64_t acquisitionTimeNs(const CplaneMessage& grant, unsigned repetition) const {
    assert(repetition < grant.nof_symbols);
    auto symbol = grant.slot;
    if (grant.section_type == SectionType::type1) {
      symbol.symbol += repetition;
      return airTimeNs(symbol, grant.dir);
    }
    const unsigned spacing = prachScsHz(grant.scs);
    assert(spacing && (!grant.cp_length || grant.nof_symbols == 1) &&
           grant.slot.symbol >= grant.start_symbol);
    repetition += grant.slot.symbol - grant.start_symbol;
    symbol.symbol = 0;
    const auto offset = ocudu::phy_time_unit::from_units_of_kappa(
        grant.time_offset + grant.cp_length + repetition * (30'720'000 / spacing));
    return airTimeNs(symbol, grant.dir) + offset.to_nearest_samples(1'000'000'000);
  }

  // Resolve the wire coordinate once against the synchronized GPS epoch.
  // A queued request retains this absolute time across frameId wrap.
  int64_t resolve(SlotSymbol s, Direction dir, uint64_t gps_ns) const {
    int64_t now = static_cast<int64_t>(gps_ns);
    s.sfn %= 256;
    int64_t delta = airTimeNs(s, dir) - now % kWireFramePeriodNs;
    if (delta > kWireFramePeriodNs / 2) delta -= kWireFramePeriodNs;
    if (delta < -kWireFramePeriodNs / 2) delta += kWireFramePeriodNs;
    return now + delta;
  }

 private:
  int64_t uplink_advance_ns_;
  unsigned slots_per_subframe_;
  std::vector<int64_t> symbol_starts_ns_;
};

}  // namespace nrru
