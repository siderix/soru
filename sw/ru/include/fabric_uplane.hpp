// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// The single nr_oru IP bound to the session through its generated record ABI.
// Real-time C-plane termination, window/sequence accounting, and D1 DL grant
// pacing run autonomously in FPGA PL; PS owns carrier/LUT/endpoint control plane
// and periodic hardware counter readback.
#pragma once
#include <algorithm>
#include <cmath>
#include <cstdio>
#include <iterator>
#include <string_view>
#include <map>
#include <utility>
#include <vector>

#include "fabric_memory.hpp"
#include "record_fifo.hpp"
#include "phy/lower/modulation/phase_compensation_lut.h"
#include "ru_session.hpp"
#include "ocudu/ran/prach/prach_constants.h"
#include "ocudu/ran/resource_block.h"

namespace nrru {

enum class RadioRole { downlink, uplink, prach };

// Reference frequency of the O-RU record ABI (245.76 MHz radio clock; see docs/architecture.md).
constexpr unsigned kFabricClockHz = oran::kIpClockHz;

// O-RAN carries whole PRBs around the short preamble, as nr_prach returns them.
constexpr unsigned kPrachSubcarriers =
    (ocudu::prach_constants::SHORT_SEQUENCE_LENGTH + ocudu::NOF_SUBCARRIERS_PER_RB - 1) /
    ocudu::NOF_SUBCARRIERS_PER_RB * ocudu::NOF_SUBCARRIERS_PER_RB;

class FabricUplaneDatapath final : public SymbolDatapath {
 public:
  std::vector<IqFormat> supportedFormats(const Json& cfg) const override { return iqFormats(cfg, true); }
  unsigned maxSectionsPerSymbol() const override { return kMaxSectionsPerSymbol; }
  unsigned minL2Mtu(const Json&) const override { return min_l2_mtu_; }
  static unsigned ratedL2Mtu(const Json& hardware) {
    const auto& mtu = hardware["rated_l2_mtu"];
    if (mtu.type != Json::Type::number || std::trunc(mtu.as_num()) != mtu.as_num() ||
        mtu.as_num() <= 0 || mtu.as_num() > UINT16_MAX)
      throw std::runtime_error("invalid rated_l2_mtu");
    return mtu.as_int();
  }
  // One eAxC of the bitstream, in the engine's own endpoint order.
  struct Endpoint {
    RadioRole role;
    uint16_t eaxc;
    std::string name;
    bool active;
    // Authored/calibrated physical path: antenna clock -> quota trigger clock.
    int64_t trigger_offset_clocks;
    // A downlink symbol must be complete this long before its trigger; an
    // uplink or PRACH message leaves this long after it (the O-RU's Ta3).
    int64_t service_clocks;
    IqFormat format;
  };

  static constexpr unsigned kMaxSectionsPerSymbol = oran::kIpMaxSectionsPerSymbol;
  static constexpr unsigned kMaxControlSectionsPerDataSection = oran::kIpMaxControlSectionsPerDataSection;
  static constexpr unsigned kEndpoints = 6;

  FabricUplaneDatapath(const Json& cfg, const Json& activation, const Json& deployment, const Json& hardware,
                       RecordFifo& records, RadioClock& clock, bool allow_ul_rb1 = false)
      : records_(records), clock_(clock), clock_hz_(hardware["clock_hz"].as_int()),
        min_l2_mtu_(ratedL2Mtu(hardware)),
        fft_(cfg["carrier"]["fft_size"].as_int()),
        prbs_(cfg["carrier"]["n_rb"].as_int()),
        sample_hz_(cfg["carrier"]["sample_rate_hz"].as_int()),
        formats_(iqFormats(cfg, true)),
        scs_(ocudu::to_subcarrier_spacing(std::to_string(cfg["carrier"]["scs_khz"].as_int()))),
        tx_phase_(scs_, {}, fft_, cfg["carrier"]["center_freq_hz"].as_int(), true),
        rx_phase_(scs_, {}, fft_, cfg["carrier"]["center_freq_hz"].as_int(), false),
        allow_ul_rb1_(allow_ul_rb1) {
    assert(clock_hz_ == oran::kIpClockHz && fft_ && !(fft_ & (fft_ - 1)) && prbs_ * 12 <= fft_);
    assert(sample_hz_ == fft_ * unsigned(cfg["carrier"]["scs_khz"].as_int()) * 1000);
    if (cfg["prach"]["fft_size"].as_int() != fft_)
      throw std::runtime_error("DU PRACH FFT declaration differs from the compiled carrier");
    assertEndpointFormats(supportedFormats(cfg), activation);

    const auto& offsets = hardware["trigger_offset_clocks"];
    if (hardware["phy_hz"].as_int() != sample_hz_)
      throw std::runtime_error("trigger_offset_clocks are for another carrier's sample rate");
    struct Role { RadioRole id; const char* prefix; const char* name; };
    for (const auto& [role, prefix, name] : {Role{RadioRole::downlink, "tx", "downlink"},
                                           Role{RadioRole::uplink, "rx", "uplink"},
                                           Role{RadioRole::prach, "prach", "prach"}}) {
      const auto& value = offsets[name];
      if (value.type != Json::Type::number || std::trunc(value.as_num()) != value.as_num() ||
          std::abs(value.as_num()) > UINT32_MAX)
        throw std::runtime_error(std::string("invalid trigger_offset_clocks for ") + name);
      const auto offset = value.as_int();
      const bool downlink = role == RadioRole::downlink;
      // A downlink symbol must be complete `preparation_us` before its
      // trigger; an uplink or PRACH message leaves at the O-RU's own Ta3
      // minimum, which is the same window the session classifies against.
      const int64_t service = (downlink ? deployment["endpoints"][name]["preparation_us"].as_int()
          : deployment["windows_us"]["ta3_min"].as_int()) * clock_hz_ / 1'000'000;
      if (downlink && service <= offset)
        throw std::runtime_error("DL preparation must precede air time");
      if ((downlink && offset > 0) || (!downlink && offset < 0))
        throw std::runtime_error("calibration offset cannot be represented by the O-RU boundary ABI");
      unsigned antenna = 0;
      for (auto eaxc : endpointEaxcs(activation, prefix)) {
        if (endpoints_.size() == kEndpoints)
          throw std::runtime_error("more configured eAxCs than the bitstream's endpoints");
        const std::string ep_name = std::string(prefix) + std::to_string(antenna++);
        const auto& ep_json = activation["endpoints"][ep_name];
        const bool is_active = !ep_json.has("active") || ep_json["active"].as_bool();
        mapping_[{role, uint16_t(eaxc)}] = endpoints_.size();
        endpoints_.push_back({role, uint16_t(eaxc), ep_name, is_active, offset, service,
                              iqFormat(endpointCompression(activation, ep_name))});
      }
    }
    if (endpoints_.size() != kEndpoints)
      throw std::runtime_error("the bitstream has six symbol endpoints");
    mtu_ = unsigned(activation["mtu"].as_int());
  }

  static uint32_t d1PacingLeadClocks(const Json& cfg, unsigned clock_hz = kFabricClockHz) {
    const unsigned fft = unsigned(cfg["carrier"]["fft_size"].as_int());
    const unsigned sample_hz = unsigned(cfg["carrier"]["sample_rate_hz"].as_int());
    const auto scs = ocudu::to_subcarrier_spacing(std::to_string(cfg["carrier"]["scs_khz"].as_int()));
    assert(fft && sample_hz && clock_hz % sample_hz == 0);
    const unsigned cp_normal = ocudu::cyclic_prefix{}.get_length(1, scs).to_samples(sample_hz);
    return 30u * (fft + cp_normal) * (clock_hz / sample_hz);
  }

  static void validateHardwareWindows(const Json& deployment, uint32_t d1_lead_clocks,
                                      unsigned clock_hz = kFabricClockHz) {
    const int64_t t2a_max_up_us = deployment["windows_us"]["t2a_max_up"].as_int();
    if (oran::timeClocks(t2a_max_up_us * 1000) >= int64_t(d1_lead_clocks)) {
      const uint64_t horizon_us = uint64_t(d1_lead_clocks) * 1'000'000 / clock_hz;
      throw std::runtime_error(
          "windows_us.t2a_max_up (" + std::to_string(t2a_max_up_us) +
          " us) must be < PL D1_PACER release horizon (" + std::to_string(horizon_us) +
          " us, 30 symbols); wider U-plane windows drop sections before C-plane grant release");
    }
  }

  static uint32_t prachScsCodeForHz(unsigned hz) {
    switch (hz) {
      case 15'000: return 0;
      case 30'000: return 1;
      case 60'000: return 2;
      case 120'000: return 3;
      case 1'250: return 12;
      case 5'000: return 13;
      default: throw std::runtime_error("unsupported PRACH subcarrier spacing Hz");
    }
  }

  // Emit runtime Carrier, CplaneWindows, and TX/RX Q1.14 PhaseLut records so a
  // single bitstream serves 20/40/100 MHz and n48/n78 without hardcoded constants.
  void configureCarrier(const Json& activation, const Json& deployment) {
    const unsigned mu = ocudu::to_numerology_value(scs_);
    const unsigned fft_log2 = unsigned(__builtin_ctz(fft_));
    const unsigned clock_per_sample = clock_hz_ / sample_hz_;
    assert(clock_hz_ % sample_hz_ == 0);
    const unsigned cp_long = prefix({0, 0, 0, 0});
    const unsigned cp_normal = prefix({0, 0, 0, 1});
    const unsigned symbol_clocks = (fft_ + cp_normal) * clock_per_sample;
    const unsigned extra_cp_clocks = (cp_long - cp_normal) * clock_per_sample;
    const long tc = activation["n_ta_offset_tc"].as_int();
    if (tc < 0 || tc > 65535) throw std::runtime_error("carrier N_TA,offset exceeds 0..65535 Tc");
    // 1966.08 MHz / 245.76 MHz == 8 exact Tc per fabric clock.
    const uint32_t ul_advance_clocks = uint32_t((tc + 4) / 8);
    const unsigned prach_scs_hz = sample_hz_ / fft_;
    const uint32_t prach_scs_code = prachScsCodeForHz(prach_scs_hz);
    const uint32_t prach_rep_clocks = clock_hz_ / prach_scs_hz;
    const uint32_t prach_max_prbs = kPrachSubcarriers / ocudu::NOF_SUBCARRIERS_PER_RB;
    configure(oran::kIpCommandCarrier, {
        {oran::kIpCarrierNumRb, prbs_},
        {oran::kIpCarrierFftLog2, fft_log2},
        {oran::kIpCarrierNumerology, mu},
        {oran::kIpCarrierPrachScsCode, prach_scs_code},
        {oran::kIpCarrierPrachMaxPrbs, prach_max_prbs},
        {oran::kIpCarrierAllowUlRb1, allow_ul_rb1_ ? 1u : 0u},
        {oran::kIpCarrierCpLongSamples, cp_long},
        {oran::kIpCarrierCpNormalSamples, cp_normal},
        {oran::kIpCarrierSymbolClocks, symbol_clocks},
        {oran::kIpCarrierExtraCpClocks, extra_cp_clocks},
        {oran::kIpCarrierUlAdvanceClocks, ul_advance_clocks},
        {oran::kIpCarrierPrachRepClocks, prach_rep_clocks}});
    const auto clocks = [&](const char* key) {
      return uint32_t(oran::timeClocks(deployment["windows_us"][key].as_int() * 1000));
    };
    const uint32_t late_margin = deployment.has("control_window_late_margin_ns")
        ? uint32_t(oran::timeClocks(deployment["control_window_late_margin_ns"].as_int())) : 0;
    // D1 lookahead pacing: 30 symbols ahead of air time (1070.3125 us at 30 kHz,
    // matching nr_dl_lane's DL_GRID_SLOTS - 2 = 30 capacity) so every on-time DL
    // C-plane grant (t2a_max_cp_dl + 13-symbol slot span <= 999 us) reaches
    // nr_dl_lane immediately for O-RAN 3.2.5.4.3 early U-plane classification
    // while still protecting the 32-slot ring against mod-32 wrap if extended.
    const uint32_t d1_lead = 30u * symbol_clocks;
    validateHardwareWindows(deployment, d1_lead, clock_hz_);
    const uint32_t dl_prep_lead = uint32_t(endpoints_[0].service_clocks - endpoints_[0].trigger_offset_clocks);
    configure(oran::kIpCommandCplaneWindows, {
        {oran::kIpCplaneWindowsT2aMinCpDl, clocks("t2a_min_cp_dl")},
        {oran::kIpCplaneWindowsT2aMaxCpDl, clocks("t2a_max_cp_dl")},
        {oran::kIpCplaneWindowsT2aMinCpUl, clocks("t2a_min_cp_ul")},
        {oran::kIpCplaneWindowsT2aMaxCpUl, clocks("t2a_max_cp_ul")},
        {oran::kIpCplaneWindowsCpLateMargin, late_margin},
        {oran::kIpCplaneWindowsD1PacingLead, d1_lead},
        {oran::kIpCplaneWindowsDlPreparationLead, dl_prep_lead}});
    // Load full 1 ms subframe TX & RX Q1.14 phase LUTs (28 entries/dir at 30 kHz).
    const unsigned slots_per_sf = 1u << mu;
    const unsigned syms_per_sf = slots_per_sf * kSymbolsPerSlot;
    const oran::Slice entries[7] = {
        oran::kIpPhaseLutEntry0, oran::kIpPhaseLutEntry1, oran::kIpPhaseLutEntry2,
        oran::kIpPhaseLutEntry3, oran::kIpPhaseLutEntry4, oran::kIpPhaseLutEntry5,
        oran::kIpPhaseLutEntry6};
    for (unsigned dir = 0; dir != 2; ++dir) {
      const RadioRole role = dir == 0 ? RadioRole::downlink : RadioRole::uplink;
      for (unsigned base = 0; base < syms_per_sf; base += 7) {
        const unsigned count = std::min(7u, syms_per_sf - base);
        std::vector<std::pair<oran::Slice, uint32_t>> fields = {
            {oran::kIpPhaseLutDirection, dir},
            {oran::kIpPhaseLutBaseIndex, base},
            {oran::kIpPhaseLutCount, count}};
        for (unsigned k = 0; k != count; ++k) {
          const unsigned sym_idx = base + k;
          SlotSymbol s{0, 0, uint8_t(sym_idx / kSymbolsPerSlot), uint8_t(sym_idx % kSymbolsPerSlot)};
          fields.push_back({entries[k], phase(role, s)});
        }
        configureVec(oran::kIpCommandPhaseLut, fields);
      }
    }
  }

  // Runtime carrier/band reconfiguration on the same single bitstream (e.g. 20/40/100 MHz, n48/n78).
  void reconfigureCarrier(const Json& cfg, const Json& activation, const Json& deployment) {
    fft_ = cfg["carrier"]["fft_size"].as_int();
    prbs_ = cfg["carrier"]["n_rb"].as_int();
    sample_hz_ = cfg["carrier"]["sample_rate_hz"].as_int();
    scs_ = ocudu::to_subcarrier_spacing(std::to_string(cfg["carrier"]["scs_khz"].as_int()));
    assert(fft_ && !(fft_ & (fft_ - 1)) && prbs_ * 12 <= fft_);
    assert(sample_hz_ == fft_ * unsigned(cfg["carrier"]["scs_khz"].as_int()) * 1000);
    tx_phase_ = ocudu::phase_compensation_lut(scs_, {}, fft_, cfg["carrier"]["center_freq_hz"].as_int(), true);
    rx_phase_ = ocudu::phase_compensation_lut(scs_, {}, fft_, cfg["carrier"]["center_freq_hz"].as_int(), false);
    configureCarrier(activation, deployment);
  }

  // Update PL endpoint active/disabled flags at runtime (M-plane SIGHUP activation reload).
  void setActive(const Json& activation) {
    mtu_ = unsigned(activation["mtu"].as_int());
    for (unsigned index = 0; index != endpoints_.size(); ++index) {
      auto& e = endpoints_[index];
      const auto& ep_json = activation["endpoints"][e.name];
      e.active = !ep_json.has("active") || ep_json["active"].as_bool();
      configureEndpoint(index, e);
    }
  }

  void claimIngress(const Json& activation, const Json& deployment) {
    const auto mac = [](const Mac& bytes) {
      uint64_t value = 0;
      for (uint8_t byte : bytes) value = (value << 8) | byte;
      return value;
    };
    const uint64_t ru = mac(parseMac(deployment["port_mac"].as_str()));
    const uint64_t du = mac(parseMac(activation["du_mac"].as_str()));
    configure(oran::kIpCommandAddresses, {
        {oran::kIpAddressesRuMacLow, uint32_t(ru)}, {oran::kIpAddressesRuMacHigh, uint32_t(ru >> 32)},
        {oran::kIpAddressesDuMacLow, uint32_t(du)}, {oran::kIpAddressesDuMacHigh, uint32_t(du >> 32)},
        {oran::kIpAddressesVlanId, uint32_t(activation["vlan"].as_int())}});
  }

  // A disarmed classifier still consumes its claimed Ethernet flow. Withdraw
  // that claim to use the existing timestamped PS receive path for idle PM.
  void releaseIngress() {
    disarm();
    configure(oran::kIpCommandAddresses, {});
  }

  // Configuration ACKs mean every consumer has applied the record. Drain
  // status while waiting, including the 154-record counter snapshot.
  void arm(const Json& activation, const Json& deployment) {
    // Disarm first so ru_daemon restart (o-ran-operations:reset) flushes any prior
    // PL C-plane/pacer/grid state cleanly without requiring an FPGA reload.
    disarm();
    claimIngress(activation, deployment);
    mtu_ = unsigned(activation["mtu"].as_int());
    selectable_carrier_ = activation.has("channel_bandwidth_mhz");
    const auto clocks = [&](const char* key) {
      return uint32_t(oran::timeClocks(deployment["windows_us"][key].as_int() * 1000));
    };
    for (unsigned index = 0; index != endpoints_.size(); ++index) {
      auto& e = endpoints_[index];
      const auto& ep_json = activation["endpoints"][e.name];
      e.active = !ep_json.has("active") || ep_json["active"].as_bool();
      configureEndpoint(index, e);
      configure(oran::kIpCommandWindows, {
          {oran::kIpWindowsEndpoint, index}, {oran::kIpWindowsT2aMinUp, clocks("t2a_min_up")},
          {oran::kIpWindowsT2aMaxUp, clocks("t2a_max_up")}, {oran::kIpWindowsTa3Min, clocks("ta3_min")},
          {oran::kIpWindowsTa3Max, clocks("ta3_max")},
          {oran::kIpWindowsDlPreparationLead, e.role == RadioRole::downlink ? uint32_t(e.service_clocks - e.trigger_offset_clocks) : 0}});
    }
    configureCarrier(activation, deployment);
    configure(oran::kIpCommandControl, {{oran::kIpControlEnable, 1}, {oran::kIpControlCarrierActive, 1}});
    enabled_ = true;
  }
  void disarm() {
    configure(oran::kIpCommandControl, {});
    enabled_ = false;
  }
  // `after_fault`: a fault has ended the service. The control path that owns the
  // counters still answers a snapshot (the faults are playout and capture
  // reports), so the read is the same; faults reported meanwhile are counted.
  std::vector<std::pair<const char*, uint64_t>> counters(bool after_fault = false) {
    later_faults_ = after_fault ? std::optional<uint64_t>(0) : std::nullopt;
    configure(oran::kIpCommandControl, {{oran::kIpControlEnable, enabled_},
        {oran::kIpControlCarrierActive, enabled_}, {oran::kIpControlSnapshot, 1}});
    std::vector<std::pair<const char*, uint64_t>> values;
    for (unsigned id = 0; id != std::size(oran::kIpCounterNames); ++id) {
      uint64_t total = 0;
      for (const auto& endpoint : counters_) total += endpoint[id];
      values.emplace_back(oran::kIpCounterNames[id], total);
    }
    if (later_faults_) values.emplace_back("faults_while_reading", *later_faults_);
    return values;
  }
  // Single nonblocking live snapshot. ACK is consumed by ordinary advance();
  // grants keep running and their ordinal is independent of the saved ACK.
  bool requestCounters() {
    if (snapshot_ordinal_) { ++snapshot_refused_; return false; }
    const auto command = make(oran::kIpCommandControl, {{oran::kIpControlEnable, enabled_},
        {oran::kIpControlCarrierActive, enabled_}, {oran::kIpControlSnapshot, 1}});
    if (!records_.send(command)) { ++snapshot_refused_; return false; }
    assert(ordinal_);
    snapshot_seen_ = {};
    snapshot_ordinal_ = (*ordinal_)++;
    return true;
  }
  bool takeCounters() { return std::exchange(snapshot_ready_, false); }
  void windowCounters(RuStats& sample) const {
    // Both U-plane and C-plane terminate in FPGA PL; replace all data & control
    // window/sequence/plane counts authoritatively from the acknowledged PL snapshot.
    for (auto& entry : sample.eaxc) { entry.second.data = {}; entry.second.control = {}; }
    sample.cplane_dl = sample.cplane_ul = sample.cplane_prach = sample.cplane_idle = 0;
    sample.uplane_dl = sample.ul_uplane_sent = 0;
    sample.dropped_invalid = sample.dropped_eaxc = sample.dropped_section = 0;
    sample.dropped_capacity = sample.dropped_symbol = 0;
    for (unsigned id = 0; id < std::size(oran::kIpCounterNames); ++id) {
      const std::string_view name = oran::kIpCounterNames[id];
      uint64_t total = 0;
      for (const auto& row : counters_) total += row[id];
      if (name == "cplane_dl") sample.cplane_dl = total;
      if (name == "cplane_ul") sample.cplane_ul = total;
      if (name == "cplane_prach") sample.cplane_prach = total;
      if (name == "cplane_idle") sample.cplane_idle = total;
      if (name == "uplane_dl") sample.uplane_dl = total;
      if (name == "ul_uplane_sent") sample.ul_uplane_sent = total;
      if (name == "dropped_invalid") sample.dropped_invalid = total;
      if (name == "dropped_eaxc") sample.dropped_eaxc = total;
      if (name == "dropped_section") sample.dropped_section = total;
      if (name == "dropped_capacity") sample.dropped_capacity = total;
      if (name == "dropped_symbol") sample.dropped_symbol = total;
    }
    for (const auto& [identity, index] : mapping_) {
      auto& ep = sample.eaxc[identity.second];
      for (unsigned id = 0; id < std::size(oran::kIpCounterNames); ++id) {
        const std::string_view name = oran::kIpCounterNames[id];
        if (identity.first == RadioRole::downlink) {
          if (name == "rx_early") ep.data.early = counters_[index][id];
          if (name == "rx_on_time") ep.data.on_time = counters_[index][id];
          if (name == "rx_late") ep.data.late = counters_[index][id];
          if (name == "seq_gaps") ep.data.sequence_errors = counters_[index][id];
        }
        if (name == "rx_early_c") ep.control.early += counters_[index][id];
        if (name == "rx_on_time_c") ep.control.on_time += counters_[index][id];
        if (name == "rx_late_c") ep.control.late += counters_[index][id];
        if (name == "seq_gaps_c") ep.control.sequence_errors += counters_[index][id];
        if (name == "dropped_invalid") ep.corrupt += counters_[index][id];
        if (name == "ul_uplane_sent") ep.transmitted += counters_[index][id];
      }
    }
  }
  unsigned advance(uint64_t) override {
    drain();
    return std::exchange(dropped_, 0);
  }
  std::optional<uint64_t> readClock() override { return clock_.gps_ns(); }
  bool room(unsigned records) override { return records_.vacancy() >= records * oran::kIpRecordWords; }
  // The last late-playout or fatal status record, for the fault report.
  const std::optional<OruRecord>& lastFault() const { return last_fault_; }
  // One JSON line naming a status record; `time_ns` is its seconds and
  // cycles, which a late-playout record states as the symbol's air time.
  void printRecord(const char* type, const OruRecord& r) const {
    std::printf("{\"type\":\"%s\",\"kind\":%u,\"endpoint\":%u,\"eaxc\":%u,\"seconds\":%u,\"cycles\":%u,"
                "\"time_ns\":%llu}\n", type, recordField(r, oran::kIpRecordKind), recordField(r, oran::kIpFaultEndpoint),
                recordField(r, oran::kIpFaultEaxcId), recordField(r, oran::kIpFaultSeconds), recordField(r, oran::kIpFaultCycles),
                (unsigned long long)(recordField(r, oran::kIpFaultSeconds) * 1'000'000'000ull +
                                     recordField(r, oran::kIpFaultCycles) * 1'000'000'000ull / clock_hz_));
  }
  // Bounded details, printed after the radio stops; accounting remains live.
  void printLatePlayout() const {
    const auto count = std::min(late_count_, uint64_t(late_.size()));
    for (uint64_t i = late_count_ - count; i < late_count_; ++i) printRecord("late_playout", late_[i % late_.size()]);
    std::printf("late_playout_trace overwritten=%llu\n", (unsigned long long)(late_count_ - count));
  }
  Scheduled schedule(uint16_t eaxc, const CplaneMessage& grant, SlotSymbol symbol,
                     int64_t antenna_time_ns) override {
    const auto role = grant.dir == Direction::downlink ? RadioRole::downlink :
        grant.section_type == SectionType::type3 ? RadioRole::prach : RadioRole::uplink;
    const auto endpoint = mapping_.find({role, eaxc});
    if (endpoint == mapping_.end()) return Scheduled::refused;
    const auto& physical = endpoints_[endpoint->second];
    // The grant names its section's format. UL/PRACH C-plane udCompHdr is the
    // DU's request; the DL C-plane byte is reserved (the pinned OCUDU always
    // writes 0), so a dynamic DL section expects the endpoint's configured format.
    IqFormat format{physical.format.compression, physical.format.static_header};
    if (!format.static_header && role != RadioRole::downlink) format.compression = {
        ocudu::ofh::to_compression_type(grant.ud_comp_hdr & 0xf),
        unsigned(grant.ud_comp_hdr >> 4 ? grant.ud_comp_hdr >> 4 : 16)};
    if (!supportsFormat(formats_, format) ||
        (role != RadioRole::downlink && !permitsFormat(physical.format, format))) return Scheduled::refused;

    const unsigned count = grant.nof_prb ? grant.nof_prb : prbs_;
    unsigned control = 0, first = grant.start_prb;
    if (role == RadioRole::prach) {
      // CUS 7.5.2.13: every defined FFT size uses the same bins at the engine's SCS.
      // Table 7.5.2.13-2 assigns codes 4..14, including the non-power-of-two sizes.
      const auto size_code = ocudu::ofh::to_underlying(grant.fft_size);
      if (size_code < 4 || size_code > 14 ||
          prachScsHz(grant.scs) * fft_ != sample_hz_ || grant.freq_offset % 2 ||
          !count || count * 12 > kPrachSubcarriers)
        return Scheduled::refused;
      const int64_t bin = int64_t(grant.freq_offset) / 2 + int64_t(first) * 12;
      control = uint32_t((bin % fft_ + fft_) % fft_) << 16;
      first = 0;  // The acquisition timestamp names the first useful sample.
    } else {
      control = prefix(symbol);
      if (!count || first + (count - 1) * (1 + unsigned(grant.rb)) >= prbs_) return Scheduled::refused;
    }

    // The new record names air time. Calibration is configured once on its
    // endpoint; D1's deadline remains calibrated trigger minus preparation.
    const __int128 air = triggerClocks(physical, antenna_time_ns) - physical.trigger_offset_clocks;
    if (air < 0 || air / clock_hz_ > UINT32_MAX) return Scheduled::refused;
    auto record = make(role == RadioRole::downlink ? oran::kIpCommandDl :
                       role == RadioRole::prach ? oran::kIpCommandPrach : oran::kIpCommandUl, {
        {oran::kIpGrantEndpoint, endpoint->second}, {oran::kIpGrantFilterIndex, grant.filter_index},
        {oran::kIpGrantFrameId, symbol.sfn & 0xffu}, {oran::kIpGrantSubframeId, symbol.subframe},
        {oran::kIpGrantSlotId, symbol.slot_in_subframe}, {oran::kIpGrantSymbolId, symbol.symbol},
        {oran::kIpGrantSectionId, grant.section_id}, {oran::kIpGrantReMask, grant.re_mask},
        {oran::kIpGrantRb, grant.rb}, {oran::kIpGrantStaticFormat, physical.format.static_header},
        {oran::kIpGrantStartPrb, first}, {oran::kIpGrantNumPrb, count},
        {oran::kIpGrantUdIqWidth, format.compression.data_width % 16},
        {oran::kIpGrantUdCompMeth, uint32_t(format.compression.type)},
        {oran::kIpGrantTriggerSeconds, uint32_t(air / clock_hz_)},
        {oran::kIpGrantTriggerCycles, uint32_t(air % clock_hz_)},
        {oran::kIpGrantCpLength, control & 0xffff}, {oran::kIpGrantPrachFirstBin, control >> 16}});
    record[oran::kIpGrantPhaseRe.word] = role == RadioRole::prach ? 0 : phase(role, symbol);
    drain();
    if (!records_.send(record)) return Scheduled::refused;
    assert(ordinal_);  // arm() acknowledged the configuration first.
    ++*ordinal_;
    return Scheduled::owned;
  }

 private:
  unsigned prefix(SlotSymbol symbol) const {
    return ocudu::cyclic_prefix{}.get_length(
        symbol.slot_in_subframe * kSymbolsPerSlot + symbol.symbol, scs_).to_samples(sample_hz_);
  }
  uint32_t phase(RadioRole role, SlotSymbol symbol) const {
    const auto value = (role == RadioRole::downlink ? tx_phase_ : rx_phase_)
        .get_coefficient(symbol.slot_in_subframe * kSymbolsPerSlot + symbol.symbol);
    return uint16_t(int16_t(std::lrint(value.real() * 16384))) |
           uint32_t(uint16_t(int16_t(std::lrint(value.imag() * 16384)))) << 16;
  }
  __int128 triggerClocks(const Endpoint& physical, int64_t antenna_time_ns) const {
    return (__int128(antenna_time_ns) * clock_hz_ + 500'000'000) / 1'000'000'000 +
           physical.trigger_offset_clocks;
  }
  void configureEndpoint(unsigned index, const Endpoint& e) {
    configure(oran::kIpCommandEndpoint, {
        {oran::kIpEndpointEndpoint, index}, {oran::kIpEndpointEaxcId, e.eaxc},
        {oran::kIpEndpointUdIqWidth, e.format.compression.data_width % 16},
        {oran::kIpEndpointUdCompMeth, uint32_t(e.format.compression.type)},
        {oran::kIpEndpointStaticFormat, e.format.static_header ? 1u : 0u},
        {oran::kIpEndpointDisabled, e.active ? 0u : 1u},
        {oran::kIpEndpointDynamicFormats, dynamicFormatMask(e.format)},
        {oran::kIpEndpointCarrierPrbs, selectable_carrier_ ? prbs_ : 0},
        {oran::kIpEndpointUlMaxPayloadBytes, uint32_t(mtu_ - oran::kL2MtuUlOverheadBytes)},
        {oran::kIpEndpointRxBoundaryDelay, e.role == RadioRole::downlink ? 0 : uint32_t(e.trigger_offset_clocks)},
        {oran::kIpEndpointTxBoundaryAdvance, e.role == RadioRole::downlink ? uint32_t(-e.trigger_offset_clocks) : 0}});
  }
  using Fields = std::initializer_list<std::pair<oran::Slice, uint32_t>>;
  static OruRecord make(uint32_t kind, Fields fields) {
    OruRecord record{};
    recordField(record, oran::kIpRecordKind, kind);
    for (auto [field, value] : fields) recordField(record, field, value);
    return record;
  }
  void configure(uint32_t kind, Fields fields) {
    configureRecord(kind, make(kind, fields));
  }
  void configureVec(uint32_t kind, const std::vector<std::pair<oran::Slice, uint32_t>>& fields) {
    OruRecord record{};
    recordField(record, oran::kIpRecordKind, kind);
    for (auto [field, value] : fields) recordField(record, field, value);
    configureRecord(kind, record);
  }
  void configureRecord(uint32_t kind, const OruRecord& record) {
    // Startup/exit only: finish an outstanding live telemetry exchange before
    // issuing a synchronous command. Live service never waits for its ACK.
    const auto settle = std::chrono::steady_clock::now() + std::chrono::seconds(2);
    while (snapshot_ordinal_) {
      drain();
      if (std::chrono::steady_clock::now() >= settle) throw std::runtime_error("O-RU live snapshot acknowledgment timeout");
    }
    const auto endpoint = kind == oran::kIpCommandEndpoint ? recordField(record, oran::kIpEndpointEndpoint) :
        kind == oran::kIpCommandWindows ? recordField(record, oran::kIpWindowsEndpoint) : oran::kIpGlobalEndpoint;
    // !HEURISTIC!: A two-second software timeout detects stopped hardware; it
    // is not a service-rate or radio-deadline allowance.
    const auto limit = std::chrono::steady_clock::now() + std::chrono::seconds(2);
    for (;;) {
      drain();
      if (records_.send(record)) break;
      if (std::chrono::steady_clock::now() >= limit) throw std::runtime_error("O-RU configuration FIFO timeout");
    }
    for (;;) {
      OruRecord status;
      if (records_.receive(status)) {
        if (recordField(status, oran::kIpRecordKind) == oran::kIpStatusConfigAck) {
          const uint64_t ordinal = recordField(status, oran::kIpConfigAckOrdinalLow) |
              uint64_t(recordField(status, oran::kIpConfigAckOrdinalHigh)) << 32;
          // The fabric's count survives a daemon restart: this process's first
          // acknowledgment sets its baseline, and every later one must follow it.
          if ((ordinal_ && ordinal != *ordinal_) || recordField(status, oran::kIpConfigAckConfigKind) != kind ||
              recordField(status, oran::kIpConfigAckEndpoint) != endpoint)
            throw std::runtime_error("O-RU configuration acknowledgment mismatch");
          ordinal_ = ordinal + 1;
          return;
        }
        account(status);
      }
      if (std::chrono::steady_clock::now() >= limit) throw std::runtime_error("O-RU configuration acknowledgment timeout");
    }
  }
  void drain() {
    OruRecord status;
    for (; records_.receive(status);) account(status);
  }
  void account(const OruRecord& status) {
    const auto kind = recordField(status, oran::kIpRecordKind);
    if (kind == oran::kIpStatusConfigAck && snapshot_ordinal_) {
      const uint64_t ordinal = recordField(status, oran::kIpConfigAckOrdinalLow) |
          uint64_t(recordField(status, oran::kIpConfigAckOrdinalHigh)) << 32;
      if (ordinal != *snapshot_ordinal_ || recordField(status, oran::kIpConfigAckConfigKind) != oran::kIpCommandControl ||
          recordField(status, oran::kIpConfigAckEndpoint) != oran::kIpGlobalEndpoint)
        throw std::runtime_error("O-RU live snapshot acknowledgment mismatch");
      for (const auto& row : snapshot_seen_)
        for (bool seen : row) if (!seen) throw std::runtime_error("O-RU incomplete live counter snapshot");
      snapshot_ordinal_.reset(); snapshot_ready_ = true;
      return;
    }
    if (kind == oran::kIpStatusCounter) {
      const auto endpoint = recordField(status, oran::kIpCounterEndpoint);
      const auto id = recordField(status, oran::kIpCounterCounterId);
      if ((endpoint >= kEndpoints && endpoint != oran::kIpGlobalEndpoint) || id >= std::size(oran::kIpCounterNames))
        throw std::runtime_error("O-RU counter identity");
      if (snapshot_ordinal_) snapshot_seen_[endpoint == oran::kIpGlobalEndpoint ? kEndpoints : endpoint][id] = true;
      counters_[endpoint == oran::kIpGlobalEndpoint ? kEndpoints : endpoint][id] =
          recordField(status, oran::kIpCounterValueLow) | uint64_t(recordField(status, oran::kIpCounterValueHigh)) << 32;
      return;
    }
    // Per-symbol records: the fabric has already settled that one symbol and
    // continues, so each is a `dropped_symbol`. LateDl: incomplete at its
    // deadline, released with zeros; LateUl: not sent in its window;
    // DisarmedPending: pending at disarm. DacUnderflow: the playout got the
    // symbol late (admitted at or after air, still loading at air, or not
    // played at air), discarded it and plays the next one (radio.rs; D117's
    // native whole-RU replay, ru4/repro/native-variants.txt v3/v4). An abort
    // (time invalid, epoch withdrawn) also raises DacUnderflow, but its cause
    // is in the status word, which FabricRadio::poll reads first in every
    // iteration and which stays fatal. Every other record kind is fatal.
    const bool late_playout = kind == oran::kIpStatusDacUnderflow;
    const bool per_symbol = late_playout || kind == oran::kIpStatusLateDlSymbol ||
                            kind == oran::kIpStatusLateUlSymbol || kind == oran::kIpStatusDisarmedPending;
    if (late_playout || !per_symbol) last_fault_ = status;
    if (per_symbol) {
      ++dropped_;
      if (late_playout) late_[late_count_++ % late_.size()] = status;
    } else if (later_faults_) ++*later_faults_;
    else throw std::runtime_error("O-RU status fault " + std::to_string(kind) + " endpoint " +
        std::to_string(recordField(status, oran::kIpFaultEndpoint)) + " eAxC " +
        std::to_string(recordField(status, oran::kIpFaultEaxcId)) + " at " +
        std::to_string(recordField(status, oran::kIpFaultSeconds)) + " s " +
        std::to_string(recordField(status, oran::kIpFaultCycles)) + " cycles");
  }
  std::array<OruRecord, 1024> late_{};
  uint64_t late_count_ = 0;
  RecordFifo& records_;
  RadioClock& clock_;
  unsigned clock_hz_, min_l2_mtu_, fft_, prbs_, sample_hz_, mtu_ = 0;
  std::vector<IqFormat> formats_;
  ocudu::subcarrier_spacing scs_;
  ocudu::phase_compensation_lut tx_phase_, rx_phase_;
  std::vector<Endpoint> endpoints_;
  std::map<std::pair<RadioRole, uint16_t>, unsigned> mapping_;
  std::array<std::array<uint64_t, std::size(oran::kIpCounterNames)>, kEndpoints + 1> counters_{};
  std::optional<uint64_t> ordinal_, later_faults_;
  std::optional<OruRecord> last_fault_;
  unsigned dropped_ = 0;
  std::array<std::array<bool, std::size(oran::kIpCounterNames)>, kEndpoints + 1> snapshot_seen_{};
  std::optional<uint64_t> snapshot_ordinal_;
  bool snapshot_ready_ = false;
  uint64_t snapshot_refused_ = 0;
 public:
  uint64_t snapshotRefused() const { return snapshot_refused_; }
 private:
  bool enabled_ = false, selectable_carrier_ = false, allow_ul_rb1_ = false;
};
}  // namespace nrru
