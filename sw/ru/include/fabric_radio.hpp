// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// The RFSoC O-RU fabric bound to the RU session. Every address, the clock rate,
// the endpoint wiring and the status-word layout come from the hardware
// description generated from the bitstream's HWH (tools/oru_hardware.py); bit
// meanings inside a field are those of foundry/vivado/radio/oru_boundary.v.
// The normal session arms the radio. Inactive observation uses the disciplined
// clock and PS receive path while physical playout stays muted.
// Re-arming after a fault is out of scope: the process exits and is restarted.
#pragma once
#include <cstdio>

#include "fabric_memory.hpp"
#include "fabric_uplane.hpp"

namespace nrru {

class FabricRadio {
 public:
  enum class Mode { active, receive_observation };

  // `reference` is a disciplined clock on the DU's GPS epoch. It cannot time the
  // radio, but it tells a fabric second committed on another epoch apart.
  FabricRadio(const Json& hardware, const Json& contract, const Json& activation, const Json& deployment,
              siderix::radio::FabricMemory& memory, RadioClock& reference, Mode mode = Mode::active,
              bool allow_ul_rb1 = false)
      : FabricRadio(hardware, memory) {
    // The delegated constructor has completed: a failure below still destroys, and so disarms.
    // Every input is checked before the fabric is asked for anything.
    arm_requested_ = mode == Mode::active;
    for (const Json& item : hardware["endpoints"].arr) {
      const Json& timing = deployment["endpoints"][item["role"].as_str()];
      const long preparation = timing["preparation_us"].as_int();
      // A downlink symbol may wait for the last packet its reception window
      // admits, so the engine's own deadline must lie inside that window.
      const long latest = deployment["windows_us"]["t2a_min_up"].as_int();
      if (preparation <= 0 || (radioRole(item["role"].as_str()) == RadioRole::downlink &&
                               preparation > latest))
        throw std::runtime_error(item["role"].as_str() +
                                 " preparation_us must lie within its reception window");
    }

    datapath_.emplace(contract, activation, deployment, hardware, records_, clock_, allow_ul_rb1);
    // radio_phase_epoch arms only with valid time: the read refuses before asking.
    const int64_t skew = int64_t(clock_.gps_ns()) - int64_t(reference.gps_ns());
    if (skew < -500'000'000 || skew > 500'000'000)
      throw std::runtime_error("fabric radio time is " + std::to_string(skew / 1'000'000) +
                               " ms from the reference GPS time: check PHC synchronization and hardware epoch arm");
    if (mode == Mode::receive_observation) {
      healthy_ = 1u << valid_bit_;
      poll();
      datapath_->releaseIngress();
      return;
    }
    selectFirBank(hardware, activation);
    arm_[0] = 1;
    // 2 s: the epoch is the next whole second.
    for (unsigned poll = 0; !(arm_[2] >> armed_bit_ & 1); ++poll) {
      if (poll == 20'000) throw std::runtime_error("the fabric did not arm at a second boundary");
      memory_.idle();
    }
    datapath_->arm(activation, deployment);
  }

  FabricRadio(const FabricRadio&) = delete;
  FabricRadio& operator=(const FabricRadio&) = delete;

  ~FabricRadio() { if (arm_requested_) withdraw(); }

  // Withdraws the radio epoch, which mutes RF; the engine keeps its configuration.
  void withdraw() { arm_[0] = 0; }
  void stop() { withdraw(); datapath_->disarm(); }

  RadioClock& clock() { return clock_; }
  FabricUplaneDatapath& datapath() { return *datapath_; }

  // One register read per loop iteration. Fabric faults
  // are sticky until disarm, so any word but the healthy one ends the service.
  // A warning is reported once when it rises and never ends the service.
  void poll() {
    const uint32_t read = arm_[2], rising = read & warned_mask_ & ~warned_;
    warned_ = read & warned_mask_;
    for (const auto& warning : warnings_)
      if ((rising >> warning.bit) & ((1u << warning.width) - 1))
        std::fprintf(stderr, "ru_daemon: fabric warning: %s\n", warning.name.c_str());
    const uint32_t status = read & ~observations_ & ~warned_mask_;
    if (!arm_requested_ && (arm_[0] || (status >> armed_bit_ & 1)))
      throw std::runtime_error("inactive receive observation requires the radio to be muted");
    if (status == healthy_) return;
    char word[11];
    std::snprintf(word, sizeof word, "0x%08x", status);
    std::string report = std::string("fabric status ") + word;
    for (const auto& fault : described_)
      if ((status >> fault.bit) & ((1u << fault.width) - 1)) report += "; " + fault.name;
    if (!(status >> valid_bit_ & 1)) report += "; radio time is not valid";
    if (arm_requested_ && !(status >> armed_bit_ & 1)) report += "; the phase epoch is not armed";
    if (arm_requested_ && (status & fir_status_mask_) != (healthy_ & fir_status_mask_)) report += "; the FIR bank selection was lost";
    throw std::runtime_error(report);
  }

 private:
  struct Described { std::string name; unsigned bit, width; };

  // Maps and describes; changes no fabric state.
  FabricRadio(const Json& hardware, siderix::radio::FabricMemory& memory)
      : memory_(memory), clock_hz_(clockHz(hardware)), arm_(block(hardware, "radio_arm")),
        armed_bit_(statusBit(hardware["status"]["armed"], 1)), valid_bit_(statusBit(hardware["status"]["time_valid"], 1)),
        healthy_(1u << armed_bit_ | 1u << valid_bit_),
        clock_(block(hardware, hardware["timebase"]["clock"].as_str()), clock_hz_),
        records_(block(hardware, hardware["records"].as_str())) {
    for (const Json& item : hardware["faults"].arr) {
      const unsigned width = item["width"].as_int();
      described_.push_back({item["source"].as_str(), statusBit(item["bit"], width), width});
    }
    // RX alignment phases share the status word as measurements, not faults.
    if (hardware.has("alignment_phase"))
      for (const auto& [name, item] : hardware["alignment_phase"].obj) {
        const unsigned width = item["width"].as_int();
        observations_ |= ((1u << width) - 1) << statusBit(item["bit"], width);
      }
    if (hardware.has("warnings"))
      for (const Json& item : hardware["warnings"].arr) {
        const unsigned width = item["width"].as_int();
        warnings_.push_back({item["source"].as_str(), statusBit(item["bit"], width), width});
        warned_mask_ |= ((1u << width) - 1) << warnings_.back().bit;
      }
  }

  void selectFirBank(const Json& hardware, const Json& activation) {
    if (!hardware.has("bandwidth_profiles")) return;
    const Json& selection = hardware["fir_selection"];
    const long width = activation["channel_bandwidth_mhz"].as_int();
    long bank = -1;
    for (const Json& profile : hardware["bandwidth_profiles"].arr)
      if (profile["channel_bandwidth_mhz"].as_int() == width) bank = profile["fir_bank"].as_int();
    if (bank < 0 || bank > 3) throw std::runtime_error("activation bandwidth has no FIR bank");

    const unsigned status_bit = statusBit(selection["status_bit"], 3);
    const unsigned request_bit = statusBit(selection["request_bit"], 1);
    const unsigned bank_lsb = statusBit(selection["bank_lsb"], 2);
    if (bank_lsb < 2 || request_bit < bank_lsb + 2)
      throw std::runtime_error("invalid FIR selection command layout");
    const uint32_t selected = (4u | static_cast<uint32_t>(bank)) << status_bit;
    fir_status_mask_ = 7u << status_bit;
    healthy_ |= selected;
    if (arm_[0] != 0 || (arm_[2] >> armed_bit_ & 1))
      throw std::runtime_error("FIR bank selection requires a disarmed radio");
    if ((arm_[2] & fir_status_mask_) == selected) return;
    arm_[0] = (1u << request_bit) | (static_cast<uint32_t>(bank) << bank_lsb);
    for (unsigned poll = 0; (arm_[2] & fir_status_mask_) != selected; ++poll) {
      if (poll == 20'000) throw std::runtime_error("the four FIRs did not acknowledge the selected bank");
      memory_.idle();
    }
    arm_[0] = 0;
  }

  static RadioRole radioRole(const std::string& name) {
    if (name == "downlink") return RadioRole::downlink;
    if (name == "uplink") return RadioRole::uplink;
    if (name == "prach") return RadioRole::prach;
    throw std::runtime_error("unknown O-RU endpoint role: " + name);
  }
  static unsigned clockHz(const Json& hardware) {
    const long hz = hardware["clock_hz"].as_int();
    if (hz <= 0 || hz > 1 << 28) throw std::runtime_error("fabric clock_hz must fit the 28-bit cycle field");
    return hz;
  }
  static unsigned statusBit(const Json& bit, unsigned width) {
    if (bit.as_int() < 0 || bit.as_int() + width > 32) throw std::runtime_error("fabric status field outside the 32-bit word");
    return bit.as_int();
  }
  volatile uint32_t* block(const Json& hardware, const std::string& name) {
    const Json& range = hardware["blocks"][name];
    if (range["address"].as_int() <= 0 || range["address"].as_int() % 4 || range["size"].as_int() <= 0)
      throw std::runtime_error("invalid register block: " + name);
    return memory_.registers(range["address"].as_int(), range["size"].as_int());
  }

  siderix::radio::FabricMemory& memory_;
  unsigned clock_hz_;
  volatile uint32_t* arm_;  // AXI GPIO: word 0 requests the epoch, word 2 is the fabric status.
  unsigned armed_bit_, valid_bit_;
  uint32_t healthy_, observations_ = 0, warned_mask_ = 0, warned_ = 0, fir_status_mask_ = 0;
  bool arm_requested_ = false;
  FabricRadioClock<> clock_;
  std::vector<Described> described_, warnings_;
  MmioRecordFifo records_;
  std::optional<FabricUplaneDatapath> datapath_;
};

}  // namespace nrru
