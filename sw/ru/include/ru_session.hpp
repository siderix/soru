// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// The RU-side split-7.2 termination: receive the DU's C-plane and DL U-plane,
// submit symbols to the low-PHY datapath, and answer UL C-plane requests with
// completed UL U-plane. Modeled on OCUDU's ru_emulator (apps/examples/ofh/ru_emulator.cpp),
// which is the reference RU-side receiver + UL generator.
//
// The datapath boundary preserves the packet's existing carrier/grant identity.
// Hardware transport remains an injected adapter rather than guessed here.
#pragma once
#include <algorithm>
#include <array>
#include <cstdint>
#include <map>
#include <optional>
#include <set>
#include <tuple>
#include <vector>

#include "activation.hpp"
#include "oran_planes.hpp"
#include "timing.hpp"
#include "transport.hpp"
#include "ofh/ethernet/ethernet_constants.h"
#include "ofh/transmitter/ofh_uplane_fragment_size_calculator.h"

namespace nrru {

using SymbolKey = std::tuple<uint16_t, uint16_t, uint8_t, uint8_t, uint8_t>;
using GrantKey = std::tuple<SymbolKey, SectionType, Direction, uint16_t, uint16_t, uint16_t,
                            uint16_t, uint8_t, uint16_t, uint16_t,
                            ocudu::ofh::cplane_fft_size, ocudu::ofh::cplane_scs,
                            uint16_t, int32_t, bool, uint8_t, uint8_t>;
inline SymbolKey symbolKey(uint16_t eaxc, SlotSymbol s) {
  return {eaxc, s.sfn, s.subframe, s.slot_in_subframe, s.symbol};
}
inline GrantKey grantKey(uint16_t eaxc, const CplaneMessage& grant, SlotSymbol symbol) {
  return {symbolKey(eaxc, symbol), grant.section_type, grant.dir, grant.section_id,
          grant.beam_id, grant.start_prb, grant.nof_prb, grant.filter_index, grant.re_mask,
          grant.time_offset, grant.fft_size, grant.scs, grant.cp_length, grant.freq_offset,
          grant.rb, grant.ud_comp_hdr, grant.start_symbol};
}

// What a datapath did with one scheduled symbol. A datapath either needs the
// session to route that symbol's U-plane for it, or terminates the U-plane
// itself; the session retains both for section limits, routing only the first.
enum class Scheduled { refused, pending, owned, held, metered };

class SymbolDatapath {
 public:
  virtual ~SymbolDatapath() = default;
  virtual std::vector<IqFormat> supportedFormats(const Json& cfg) const = 0;
  virtual unsigned maxSectionsPerSymbol() const = 0;
  // The smallest l2-mtu this datapath serves, counted as the session counts a
  // frame (Ethernet and VLAN headers included). The M-plane refuses smaller.
  virtual unsigned minL2Mtu(const Json& cfg) const = 0;
  // Returns the symbols dropped at their deadline since the previous call.
  virtual unsigned advance(uint64_t antenna_time_ns) = 0;
  // True when the whole dispatch batch fits now. Ordinary messages commit
  // on arrival; bounded UL batches check immediately before emitting records.
  // The fabric's grant stores hold every
  // symbol its declared windows admit and refuse (and count) what they cannot.
  virtual bool room(unsigned) { return true; }
  // A fabric datapath's clock, read once after each message's writes for the
  // grant trace. Software has none.
  virtual std::optional<uint64_t> readClock() { return std::nullopt; }
  virtual Scheduled schedule(uint16_t eaxc, const CplaneMessage& grant,
                             SlotSymbol symbol, int64_t antenna_time_ns) = 0;
  // Only a datapath that answers `pending` routes U-plane through software.
  // False refuses IQ the datapath cannot serve for its symbol.
  virtual bool downlink(uint16_t, const CplaneMessage&, const UplaneMessage&, int64_t) {
    throw std::runtime_error("this datapath terminates the U-plane itself");
  }
  virtual std::optional<std::vector<PrbSamples>> uplink(
      uint16_t, const CplaneMessage&, SlotSymbol) {
    throw std::runtime_error("this datapath transmits the U-plane itself");
  }
  virtual void releaseUplink(uint16_t, const CplaneMessage&, SlotSymbol) {
    throw std::runtime_error("this datapath transmits the U-plane itself");
  }
};

// Software reference adapter. Tests or a radio source explicitly supply the
// samples for one grant identity; DL samples are never reused as UL input.
class SoftwareSymbolDatapath final : public SymbolDatapath {
 public:
  std::vector<IqFormat> supportedFormats(const Json& cfg) const override { return iqFormats(cfg, false); }
  unsigned maxSectionsPerSymbol() const override { return kMaxSectionsPerSymbol; }
  unsigned minL2Mtu(const Json& cfg) const override { return minL2MtuFor(cfg); }
  // Application fragmentation (CUS 5.5) needs room for one PRB of the widest
  // format behind the headers of a dynamic-format U-plane frame.
  static unsigned minL2MtuFor(const Json& cfg) {
    unsigned widest = 0;
    for (const auto& format : iqFormats(cfg, false))
      widest = std::max(widest, unsigned(ocudu::ofh::get_compressed_prb_size(format.compression).value()));
    const ocudu::ofh::ru_compression_params any{ocudu::ofh::compression_type::BFP, 9};
    const auto headers = ocudu::ether::ETH_HEADER_SIZE + ocudu::ether::ETH_VLAN_TAG_SIZE +
        ecpriBuilder().get_header_size(ocudu::ecpri::message_type::iq_data) +
        uplaneBuilder(false).get_header_size(any);
    return headers.value() + widest;
  }
  // What this datapath holds per symbol: the session's U-plane parser cap,
  // and any number of grants citing one sectionId (the YANG maximum, 12).
  static constexpr unsigned kMaxSectionsPerSymbol = ocudu::ofh::MAX_NOF_SUPPORTED_SECTIONS;
  static constexpr unsigned kMaxControlSectionsPerDataSection = 12;
  struct Downlink {
    CplaneMessage grant;
    UplaneMessage fragment;
    int64_t antenna_time_ns;
  };
  unsigned advance(uint64_t) override { return 0; }
  bool downlink(uint16_t eaxc, const CplaneMessage& grant,
                const UplaneMessage& symbol, int64_t antenna_time_ns) override {
    downlink_.emplace(symbolKey(eaxc, symbol.slot), Downlink{grant, symbol, antenna_time_ns});
    return true;
  }

  // Samples are packed in ascending granted PRB order (stride 1 + rb).
  // The session applies reMask before serializing UL; DL retains grant/fragment pairs.
  // Tests supply samples explicitly; no radio acquisition is synthesized here.
  Scheduled schedule(uint16_t, const CplaneMessage&, SlotSymbol, int64_t) override {
    return Scheduled::pending;
  }

  // A runner without a radio drops the terminated symbols nothing will transmit.
  void discardDownlink() { downlink_.clear(); }

  void releaseUplink(uint16_t eaxc, const CplaneMessage& grant, SlotSymbol symbol) override {
    uplink_.erase(grantKey(eaxc, grant, symbol));
  }

  void supplyUplink(uint16_t eaxc, const CplaneMessage& grant,
                    SlotSymbol symbol, std::vector<PrbSamples> samples) {
    uplink_[grantKey(eaxc, grant, symbol)] = std::move(samples);
  }

  std::optional<Downlink> takeDownlink(uint16_t eaxc, SlotSymbol symbol) {
    auto it = downlink_.find(symbolKey(eaxc, symbol));
    if (it == downlink_.end()) return std::nullopt;
    auto samples = std::move(it->second);
    downlink_.erase(it);
    return samples;
  }

  std::optional<std::vector<PrbSamples>> uplink(
      uint16_t eaxc, const CplaneMessage& grant, SlotSymbol symbol) override {
    auto it = uplink_.find(grantKey(eaxc, grant, symbol));
    if (it == uplink_.end()) return std::nullopt;
    auto samples = std::move(it->second);
    uplink_.erase(it);
    return samples;
  }

 private:
  std::multimap<SymbolKey, Downlink> downlink_;
  std::map<GrantKey, std::vector<PrbSamples>> uplink_;
};

struct RuStats {
  struct RxPlane {
    uint64_t on_time = 0, early = 0, late = 0, sequence_errors = 0, received = 0;
  };
  struct Endpoint {
    RxPlane data, control;
    uint64_t corrupt = 0, transmitted = 0;
  };
  std::map<uint16_t, Endpoint> eaxc;
  RxPlane windows(bool control) const {
    RxPlane total;
    for (const auto& [id, endpoint] : eaxc) {
      const auto& plane = control ? endpoint.control : endpoint.data;
      total.on_time += plane.on_time;
      total.early += plane.early;
      total.late += plane.late;
      total.sequence_errors += plane.sequence_errors;
      total.received += plane.received;
    }
    return total;
  }
  uint64_t unattributed_corrupt = 0;
  // Frames dropped before decode because no valid PHC time stamped them.
  uint64_t dropped_untimed = 0;
  uint64_t cplane_dl = 0, cplane_ul = 0, cplane_prach = 0, cplane_idle = 0;
  uint64_t uplane_dl = 0, ul_uplane_sent = 0;
  uint64_t datapath_miss = 0;
  // Per-packet faults of a live DU are counted and survived, never fatal.
  // dropped_capacity includes refused expansions that would overflow the DL queue.
  uint64_t dropped_invalid = 0, dropped_eaxc = 0, dropped_section = 0, dropped_capacity = 0;
  // Datapath refusals: a grant or IQ it cannot serve, and a symbol that was late
  // or incomplete at its commit deadline. Each costs that symbol only.
  uint64_t dropped_grant = 0, dropped_iq = 0, dropped_symbol = 0;
  // What those three counters classified, per reception plane, so that one run
  // states the spread `windows_us` has to cover instead of only that it is
  // wrong. An empty interval means the plane carried nothing.
  struct Offsets { int64_t min = INT64_MAX, max = INT64_MIN; } cp_dl, cp_ul, up_dl;
};

// The hardware description owns engine sharing; legacy descriptions are shared.
inline bool prachPriorityEnabled(const Json& hardware, bool requested) {
  return requested && (!hardware.has("prach_shares_engine") || hardware["prach_shares_engine"].as_bool());
}

inline bool ulKeepaliveEnabled(const Json& hardware, bool requested) {
  return requested && (!hardware.has("uplink_ordering_idle_fixed") || !hardware["uplink_ordering_idle_fixed"].as_bool());
}

class RuSession {
 public:
  // LIMITATION: grid.rs SymbolGrants::admit_step compares new air counts as
  // signed wrapping u32, preserving last_air across idle. Half range is
  // 2^31/245760000 = 8.738 s; refresh at 2 s, leaving 6.738 s for stalls.
  static constexpr uint64_t kUlKeepaliveNs = 2'000'000'000;
  static constexpr uint64_t kUlHoldNs = 120'000;
  // !HEURISTIC!: measured minimum lead 369 us - HOLD 120 us = 249 us;
  // retain 200 us, leaving 49 us above the guard. Not an RTL latency proof.
  static constexpr uint64_t kUlMinLeadNs = 200'000;
  RuSession(const Json& cfg, const Json& activation, Transport& tx, SymbolDatapath& datapath,
            RuWindows windows, size_t pending_symbol_capacity, bool interleave_ul = false,
            uint64_t ul_hold_ns = kUlHoldNs, bool prach_priority = false, unsigned ul_store = 0,
            bool ul_keepalive = false, bool allow_ul_rb1 = false)
      : tx_(tx),
        datapath_(datapath),
        timing_(static_cast<unsigned>(cfg["carrier"]["scs_khz"].as_int()),
                uplinkAdvanceNs(activation)),
        windows_(windows), pending_capacity_(pending_symbol_capacity),
        interleave_ul_(interleave_ul), ul_hold_ns_(ul_hold_ns),
        prach_priority_(prach_priority), ul_store_(ul_store), ul_meter_enabled_(ul_store != 0),
        ul_keepalive_(ul_keepalive), allow_ul_rb1_(allow_ul_rb1),
        tdd_pattern_(ul_keepalive ? cfg["tdd"]["slot_pattern"].as_str() : "") {
    if (ul_keepalive_ && (tdd_pattern_.empty() || tdd_pattern_.find('D') == std::string::npos))
      throw std::runtime_error("ORU_UL_KEEPALIVE needs the generated TDD pattern with a fully downlink slot");
    assert(ul_hold_ns_ <= kUlHoldNs && (!ul_store_ || ul_store_ > 2));
    assert(pending_capacity_ && windows_.up_ul.begin_ns >= 0);
    // This plan has 2*14+4=32 UL symbols per antenna/5 ms; PRACH <=14.
    // A 42-position store exceeds either whole-period demand plus reserve=2.
    // Only disable pacing if the quiet gap also exceeds CP reach+Ta3Max.
    if (ul_store_) {
      const unsigned period_ul = cfg["tdd"]["nof_ul_slots"].as_int()*kSymbolsPerSlot + cfg["tdd"]["special_slot_ul_symbols"].as_int();
      const int64_t quiet_ns = (cfg["tdd"]["period_slots"].as_int()-cfg["tdd"]["nof_ul_slots"].as_int()-1)*1'000'000/timing_.slots_per_subframe();
      if (ul_store_ >= std::max(period_ul,14U)+2 && quiet_ns > windows_.up_ul.end_ns-windows_.cp_ul.begin_ns) ul_store_=0;
    }
    for (const auto window : {windows_.cp_dl, windows_.cp_ul, windows_.up_dl, windows_.up_ul})
      assert(window.begin_ns <= window.end_ns);
    setActive(activation);
    n_rb_ = static_cast<unsigned>(cfg["carrier"]["n_rb"].as_int());
    mtu_ = static_cast<unsigned>(activation["mtu"].as_int());
    assert(mtu_ >= datapath.minL2Mtu(cfg));
    formats_ = datapath.supportedFormats(cfg);
    assertEndpointFormats(formats_, activation);
    scs_ = ocudu::to_subcarrier_spacing(std::to_string(cfg["carrier"]["scs_khz"].as_int()));
    if (scs_ == ocudu::subcarrier_spacing::invalid)
      throw std::runtime_error("unsupported carrier subcarrier spacing");
    for (const auto& [name, endpoint] : activation["endpoints"].obj) {
      const auto format = iqFormat(endpoint["compression"]);
      const uint16_t eaxc = endpoint["eaxc"].as_int();
      stats_.eaxc.try_emplace(eaxc);
      if (name.rfind("tx", 0) == 0) {
        dl_endpoints_[eaxc] = {format, uplaneDecoder(scs_, n_rb_, format.static_header,
                                                  format.compression.data_width, format.compression.type)};
      } else ul_formats_[eaxc] = format;
    }
  }

  const RuStats& stats() const { return stats_; }

  // One DL grant's way to the fabric, for the report at a fault and at a clean
  // stop: its C-plane's port stamp, the loop's clock read when that packet was
  // dequeued, and the one clock read after its message's writes.
  struct GrantTrace {
    enum class Outcome : uint8_t { refused, written, ul_suppressed, ul_meter_late, ul_keepalive_written, ul_keepalive_refused } outcome;
    uint16_t eaxc;
    SlotSymbol symbol;
    int64_t air_ns;
    uint64_t rx_ns, dequeue_ns, written_by_ns;
  };
  // Bounded memory and no allocation in the loop: the last 1024 outcomes.
  static constexpr size_t kGrantTraces = 1024;
  template <typename Visit> void grantTraces(Visit visit) const {
    for (uint64_t n = traced_ > kGrantTraces ? traced_ - kGrantTraces : 0; n != traced_; ++n)
      visit(traces_[n % kGrantTraces]);
  }

  struct UlInterleaveStats { uint64_t pairs = 0, timeouts = 0, bypasses = 0; };
  const UlInterleaveStats& ulInterleaveStats() const { return ul_interleave_stats_; }
  struct UlMitigationStats { uint64_t ul_suppressed_for_prach = 0, prach_after_uplink = 0, ul_meter_late = 0;
    uint64_t ul_keepalive_written = 0, ul_keepalive_refused = 0, ul_keepalive_deferred = 0; };
  const UlMitigationStats& ulMitigationStats() const { return ul_mitigation_stats_; }
  size_t pendingSymbols() const { return pending_.size(); }

  // GPS-epoch ns. For immediate messages, the single post-message clock
  // bounds the last successful record write. A paired UL batch shares one
  // post-batch read; no hardware admission/ACK time is inferred from it.
  struct FrameTrace {
    uint64_t id = 0, rx_ns = 0, dequeue_ns = 0, last_commit_by_ns = 0;
    uint16_t eaxc = UINT16_MAX;
    unsigned sequence = 0, written = 0, refused = 0, remaining = 0;
    bool phc = false, parsed = false, sampled = false, interleaved = false, commit_pending = false;
  };
  static constexpr size_t kFrameTraces = 1024;
  struct FrameLatency {
    uint64_t received = 0, committed = 0, no_grants = 0, overwritten_pending = 0, clock_errors = 0;
    uint64_t max_queue_ns = 0, max_commit_ns = 0, max_service_ns = 0;
    // Inclusive upper bounds in us; the final bucket is >1000 us.
    static constexpr std::array<uint64_t, 8> limits_us{10, 25, 50, 100, 250, 500, 750, 1000};
    std::array<uint64_t, 9> queue{}, commit{}, service{};
  };
  const FrameLatency& frameLatency() const { return frame_latency_; }
  template <typename Visit> void frameTraces(Visit visit) const {
    for (uint64_t id = frame_count_ > kFrameTraces ? frame_count_ - kFrameTraces + 1 : 1;
         id <= frame_count_; ++id) visit(frames_[(id - 1) % kFrameTraces]);
  }

  // Called between packets. All physical endpoints stay configured; only
  // ACTIVE carriers may issue grants (MP v22 15.3.2). Grants a datapath owns
  // finish at their scheduled deadlines; no new ones can follow them.
  void setActive(const Json& activation) {
    dl_eaxc_.clear();
    ul_eaxc_.clear();
    prach_eaxc_.clear();
    for (long p : endpointEaxcs(activation, "tx", true)) dl_eaxc_.insert(p);
    ul_antenna_.clear(); prach_antenna_.clear();
    unsigned antenna = 0;
    // Physical positions include inactive endpoints, exactly as the fabric map.
    for (long p : endpointEaxcs(activation, "rx")) ul_antenna_[p] = antenna++;
    for (long p : endpointEaxcs(activation, "rx", true)) ul_eaxc_.insert(p);
    antenna = 0;
    for (long p : endpointEaxcs(activation, "prach")) prach_antenna_[p] = antenna++;
    for (long p : endpointEaxcs(activation, "prach", true)) prach_eaxc_.insert(p);
    for (auto it = pending_.begin(); it != pending_.end();) {
      if (it->ownership == Scheduled::owned || ports(it->grant).count(it->eaxc)) { ++it; continue; }
      if (it->ownership == Scheduled::held || it->ownership == Scheduled::metered) ++stats_.dropped_grant;
      if (it->ownership == Scheduled::held || it->ownership == Scheduled::metered) frameRetired(it->frame, true);
      if (it->grant.dir == Direction::uplink && it->ownership != Scheduled::held && it->ownership != Scheduled::metered)
        datapath_.releaseUplink(it->eaxc, it->grant, it->symbol);
      it = pending_.erase(it);
    }
  }

  // Windows use the RX timestamp; deadlines and UL release use current time.
  void process(const std::vector<uint8_t>& ecpri, uint64_t ota_ns,
               std::optional<uint64_t> now_ns = std::nullopt, bool phc = true, bool timed = true) {
    const uint64_t current = now_ns.value_or(ota_ns);
    beginFrame(ecpri, ota_ns, current, phc);
    struct Finish { RuSession& ru; ~Finish() { ru.finishFrame(); } } finish{*this};
    if (!timed) { untimed(current); return; }
    advance(current);
    // Recover transport identity even when the reference rejects the payload:
    // RX_TOTAL includes errored messages (CUS Table 9.1-1). A shorter header
    // has no eAxC and is reported separately for the later RU PM aggregate.
    std::optional<uint16_t> eaxc;
    const bool control = ecpri.size() >= 2 && ecpri[1] == 2;
    if (ecpri.size() >= 6 && (control || ecpri[1] == 0)) {
      eaxc = uint16_t(ecpri[4]) << 8 | ecpri[5];
      ++rxPlane(*eaxc, control).received;
    }
    Reader r{ecpri.data(), ecpri.size()};
    auto hdr = readEcpri(r);
    if (invalid(!hdr, eaxc)) return;
    const auto seq = static_cast<uint8_t>(std::visit([](const auto& p) { return p.seq_id >> 8; }, hdr->type_params));
    if (auto* cp = std::get_if<ocudu::ecpri::realtime_control_parameters>(&hdr->type_params))
      onCplane(r, cp->rtc_id, seq, ota_ns, current);
    else {
      const auto& up = std::get<ocudu::ecpri::iq_data_parameters>(hdr->type_params);
      onUplane(r, up.pc_id, seq, ota_ns, current);
    }
    advance(current);
  }

  // A frame the transport could not stamp at the port.
  void untimed(uint64_t now_ns) {
    ++stats_.dropped_untimed;
    advance(now_ns);
  }

  // Called by the radio/timing event loop even when no Ethernet packet arrives.
  // A grant precedes acquisition; absence of samples is pending work until the
  // authored Ta3 window closes, not a reason to discard a future request.
  void advance(uint64_t ota_ns) {
    current_ns_ = ota_ns;
    stats_.dropped_symbol += datapath_.advance(ota_ns);
    if (!ul_held_.empty()) expireUl(observeClock(ota_ns));
    if (prach_priority_ || ul_meter_enabled_) pumpUl(observeClock(ota_ns));
    for (auto it = pending_.begin(); it != pending_.end();) {
      if (it->ownership == Scheduled::held || it->ownership == Scheduled::metered) { ++it; continue; }
      if (it->grant.dir == Direction::downlink || it->ownership == Scheduled::owned) {
        // Keep the grant for every application fragment, then retire it at
        // the antenna deadline. Wire frameId wrap cannot revive an old grant.
        if (static_cast<int64_t>(ota_ns) <= it->antenna_time_ns) { ++it; continue; }
        it = pending_.erase(it);
        continue;
      }
      const auto position = windows_.up_ul.classify(
          static_cast<int64_t>(ota_ns) - it->antenna_time_ns);
      if (position == WindowPosition::early) { ++it; continue; }
      if (position == WindowPosition::on_time) {
        auto samples = datapath_.uplink(it->eaxc, it->grant, it->symbol);
        if (!samples) { ++it; continue; }
        sendUplink(it->eaxc, it->grant, it->symbol, std::move(*samples));
      } else {
        ++stats_.datapath_miss;
      }
      datapath_.releaseUplink(it->eaxc, it->grant, it->symbol);
      it = pending_.erase(it);
    }
    if (ul_keepalive_) keepalive(ota_ns);
  }

 private:
  const std::set<uint16_t>& ports(const CplaneMessage& grant) const {
    return grant.section_type == SectionType::type3 ? prach_eaxc_ :
        grant.dir == Direction::downlink ? dl_eaxc_ : ul_eaxc_;
  }

  IqFormat uplinkFormat(uint16_t eaxc, const CplaneMessage& cp) const {
    const auto& configured = ul_formats_.at(eaxc);
    if (configured.static_header) return configured;
    return {{ocudu::ofh::to_compression_type(cp.ud_comp_hdr & 0xf),
             unsigned(cp.ud_comp_hdr >> 4 ? cp.ud_comp_hdr >> 4 : 16)}, false};
  }

  void onCplane(Reader& r, uint16_t eaxc, uint8_t seq, uint64_t ota_ns, uint64_t current) {
    std::optional<CplaneMessage> header;
    auto sections = parseCplane(r, &header, allow_ul_rb1_);
    if (!header) { invalid(true, eaxc); return; }
    const bool prach = header->section_type == SectionType::type3;
    const bool dl = header->dir == Direction::downlink;
    const unsigned spacing = prach ? prachScsHz(header->scs) : 0;
    // PRACH startSymbolId uses its own SCS, with 15 kHz for long formats.
    const auto prach_timing = prach && spacing ?
        std::optional<Timing>(timing_.atScs(std::max(15U, spacing / 1000))) : std::nullopt;
    const Timing& reference = prach_timing ? *prach_timing : timing_;
    const bool on_time = reference.valid(header->slot) && receiveWindow(
        eaxc, true, reference.resolve(header->slot, header->dir, ota_ns), ota_ns,
        dl ? windows_.cp_dl : windows_.cp_ul, dl ? stats_.cp_dl : stats_.cp_ul);
    checkSequence(eaxc, seq, true, header->dir, on_time);
    if (invalid(!sections || !reference.valid(header->slot) || (prach && (dl || !spacing)), eaxc)) return;
    if (sections->empty()) { invalid(true, eaxc); return; }
    // An eAxC this O-RU does not serve now (unknown, or its carrier not ACTIVE)
    // is an error drop, not corruption.
    if (!ports(*header).count(eaxc)) { ++stats_.dropped_eaxc; return; }
    for (const auto& cp : *sections) {
      if (invalid(!reference.valid(cp.slot) ||
                  (!prach && (cp.slot.symbol + cp.nof_symbols > kSymbolsPerSlot ||
                    cp.start_prb + ((cp.nof_prb ? cp.nof_prb : n_rb_) - 1) * (1 + cp.rb) >= n_rb_)) ||
                  // CUS v22 4.4.3: nonzero CP only for 839-length,
                  // single-symbol PRACH (1.25/5 kHz), never short formats.
                  (prach && (cp.time_offset >= 30'720 / reference.slots_per_subframe() ||
                    (cp.cp_length && ((spacing != 1250 && spacing != 5000) ||
                      cp.nof_symbols != 1 || cp.slot.symbol != cp.start_symbol)))) ||
                  (!dl && !cp.ignorable() && (!supportsFormat(formats_, uplinkFormat(eaxc, cp)) || !permitsFormat(ul_formats_.at(eaxc), uplinkFormat(eaxc, cp)))), eaxc)) return;
    }
    if (header->ignorable()) ++stats_.cplane_idle;
    else ++(prach ? stats_.cplane_prach : (dl ? stats_.cplane_dl : stats_.cplane_ul));
    if (!on_time || header->ignorable()) return;
    if (prach && prach_priority_) prioritizePrach(eaxc, *sections, reference, ota_ns);
    uint64_t observed = current;
    int64_t slot_time = 0, earliest = INT64_MAX;
    bool hold = false;
    if (!dl && interleave_ul_) {
      observed = observeClock(current);
      expireUl(observed);
      auto slot = header->slot;
      slot.symbol = 0;
      slot_time = reference.resolve(slot, header->dir, ota_ns);
      for (size_t i = 0; i < ul_held_.size();)
        if (ul_held_[i].kind == header->section_type &&
            (ul_held_[i].slot != slot_time || ul_held_[i].eaxc == eaxc)) {
          ++ul_interleave_stats_.bypasses;
          flushUl(i);
        } else ++i;
      for (const auto& cp : *sections) {
        const auto first = reference.resolve(cp.slot, cp.dir, ota_ns);
        earliest = std::min(earliest, first - reference.airTimeNs(cp.slot, cp.dir) + reference.acquisitionTimeNs(cp, 0));
      }
      const bool partner_ready = std::any_of(ul_held_.begin(), ul_held_.end(), [&](const auto& held) {
        return held.kind == header->section_type && held.slot == slot_time;
      });
      // Parsing and earlier status work consume the same dequeue-anchored
      // HOLD budget; a late observation must never restart its timer.
      hold = ports(*header).size() == 2 && ul_hold_ns_ && observed < current + ul_hold_ns_ &&
          int64_t((partner_ready ? observed : current + ul_hold_ns_) + kUlMinLeadNs) <= earliest;
      if (!hold) {
        ++ul_interleave_stats_.bypasses;
        for (size_t i = 0; i < ul_held_.size();)
          if (ul_held_[i].kind == header->section_type) flushUl(i);
          else ++i;
      }
    }
    unsigned records = 0;
    for (const auto& cp : *sections) records += cp.re_mask ? cp.nof_symbols : 0;
    // Immediate messages retain D120's whole-message room check. Held UL
    // records are checked at dispatch, when vacancy is actually authoritative.
    if (!hold && (dl || !(prach_priority_ || ul_meter_enabled_)) && !datapath_.room(records)) {
      stats_.dropped_grant += records;
      if (auto* frame = findFrame(current_frame_)) frame->refused += records;
      return;
    }
    const auto first_trace = traced_;
    holding_frame_ = hold ? current_frame_ : 0;
    for (const auto& cp : *sections)
      schedule(eaxc, cp, reference, reference.resolve(cp.slot, cp.dir, ota_ns), ota_ns, current);
    holding_frame_ = 0;
    if (hold && nextUl(current_frame_) != pending_.end()) {
      const auto partner = std::find_if(ul_held_.begin(), ul_held_.end(), [&](const auto& held) {
        return held.kind == header->section_type && held.slot == slot_time;
      });
      if (partner == ul_held_.end())
        ul_held_.push_back({current_frame_, eaxc, header->section_type, slot_time, current + ul_hold_ns_});
      else {
        const uint64_t first = eaxc < partner->eaxc ? current_frame_ : partner->frame;
        const uint64_t second = eaxc < partner->eaxc ? partner->frame : current_frame_;
        if (auto* frame = findFrame(first)) frame->interleaved = true;
        if (auto* frame = findFrame(second)) frame->interleaved = true;
        ++ul_interleave_stats_.pairs;
        ul_held_.erase(partner);
        commitUl(first, second);
      }
    }
    if (!hold) finishMessage(current_frame_, first_trace);
  }

  void onUplane(Reader& r, uint16_t eaxc, uint8_t seq, uint64_t ota_ns, uint64_t current) {
    Reader common = r;
    const auto header = readRadioAppHeader(common);
    if (invalid(!common.ok || !timing_.valid(header.slot), eaxc)) return;
    const auto antenna_time = timing_.resolve(header.slot, Direction::downlink, ota_ns);
    const bool on_time = receiveWindow(eaxc, false, antenna_time, ota_ns, windows_.up_dl, stats_.up_dl);
    checkSequence(eaxc, seq, false, header.dir, on_time);
    if (!dl_eaxc_.count(eaxc)) { ++stats_.dropped_eaxc; return; }
    auto sections = parseUplane(r, *dl_endpoints_.at(eaxc).decoder, Direction::downlink);
    if (invalid(!sections, eaxc)) return;
    for (const auto& up : *sections)
      if (invalid(!supportsFormat(formats_, {{up.compr_method, up.compr_width},
                      dl_endpoints_.at(eaxc).format.static_header}) ||
                  !permitsFormat(dl_endpoints_.at(eaxc).format, {{up.compr_method, up.compr_width}, false}), eaxc)) return;
    ++stats_.uplane_dl;
    if (!on_time) return;
    // An on-time RX can sit in the socket past the antenna deadline. Its
    // grant has expired: refuse late IQ rather than report a section mismatch.
    if (static_cast<int64_t>(current) > antenna_time) { ++stats_.dropped_iq; return; }
    bool corrupt = false;
    for (const auto& up : *sections) {
      bool matched = false;
      // CUS 7.8.1.2/8.3.3.11: route every section to every containing grant,
      // including repeated sectionId citations with complementary reMasks.
      for (const auto& item : pending_) {
        const auto& grant = item.grant;
        if (item.ownership != Scheduled::pending || grant.dir != Direction::downlink || item.eaxc != eaxc ||
            item.antenna_time_ns != antenna_time || grant.section_id != up.section_id ||
            grant.filter_index != up.filter_index || grant.start_prb > up.start_prb) continue;
        const unsigned stride = 1 + grant.rb, offset = up.start_prb - grant.start_prb;
        const unsigned count = grant.nof_prb ? grant.nof_prb : n_rb_;
        if (offset % stride || (grant.rb && !up.rb) ||
            offset + (up.prbs.size() - 1) * (1 + up.rb) >= count * stride) continue;
        matched = true;
        stats_.dropped_iq += !datapath_.downlink(eaxc, grant, up, antenna_time);
      }
      stats_.dropped_section += !matched;
      corrupt |= !matched;
    }
    // CUS Table 9.1-1: an unconfigured section is a protocol error;
    // corruption counts messages, even when several sections are unmatched.
    stats_.eaxc[eaxc].corrupt += corrupt;
  }

  RuStats::RxPlane& rxPlane(uint16_t eaxc, bool control) {
    auto& port = stats_.eaxc[eaxc];
    return control ? port.control : port.data;
  }

  bool invalid(bool fault, std::optional<uint16_t> eaxc = std::nullopt) {
    if (fault) {
      ++stats_.dropped_invalid;
      if (eaxc) ++stats_.eaxc[*eaxc].corrupt;
      else ++stats_.unattributed_corrupt;
    }
    return fault;
  }

  bool receiveWindow(uint16_t eaxc, bool control, int64_t antenna_time, uint64_t ota_ns,
                     TimeWindow window, RuStats::Offsets& seen) {
    const int64_t offset = static_cast<int64_t>(ota_ns) - antenna_time;
    seen.min = std::min(seen.min, offset);
    seen.max = std::max(seen.max, offset);
    auto& plane = rxPlane(eaxc, control);
    const auto position = window.classify(offset);
    switch (position) {
      case WindowPosition::early: ++plane.early; break;
      case WindowPosition::on_time: ++plane.on_time; break;
      case WindowPosition::late: ++plane.late; break;
    }
    // Account against the declared edge above. A configured, bounded margin
    // may still serve a late control frame; U-plane admission is unchanged.
    const bool served_late = control && position == WindowPosition::late &&
        windows_.cp_late_margin_ns > 0 &&
        TimeWindow{window.begin_ns, window.end_ns + windows_.cp_late_margin_ns}.classify(offset) ==
            WindowPosition::on_time;
    return position == WindowPosition::on_time || served_late;
  }

  void schedule(uint16_t eaxc, const CplaneMessage& grant, const Timing& reference,
                int64_t first_antenna_time, uint64_t rx_ns, uint64_t dequeue_ns) {
    if (grant.nof_symbols > pending_capacity_ - pending_.size()) {
      ++stats_.dropped_capacity;
      if (auto* frame = findFrame(current_frame_)) frame->refused += grant.nof_symbols;
      return;
    }
    const auto epoch = first_antenna_time - reference.airTimeNs(grant.slot, grant.dir);
    for (unsigned k = 0; k < grant.nof_symbols; ++k) {
      SlotSymbol symbol = grant.slot;
      symbol.symbol = static_cast<uint8_t>(symbol.symbol + k);
      const auto antenna_time = epoch + reference.acquisitionTimeNs(grant, k);
      // Zero-mask descriptions consume a section but authorize no IQ (CUS
      // 7.5.3.5). Retain their lifetime alongside grants, without firing radio.
      const auto count = std::count_if(pending_.begin(), pending_.end(), [&](const auto& item) {
        return item.eaxc == eaxc && item.grant.dir == grant.dir && item.antenna_time_ns == antenna_time;
      });
      if (count >= datapath_.maxSectionsPerSymbol()) {
        ++stats_.dropped_grant;
        if (auto* frame = findFrame(current_frame_)) ++frame->refused;
        continue;
      }
      const auto ownership = !grant.re_mask ? Scheduled::owned : holding_frame_ ? Scheduled::held :
          grant.dir == Direction::uplink && (prach_priority_ || ul_meter_enabled_) ? Scheduled::metered : writeGrant(eaxc, grant, symbol, antenna_time, dequeue_ns);
      if (grant.re_mask && grant.dir == Direction::downlink)
        traces_[traced_++ % kGrantTraces] = {ownership == Scheduled::refused ? GrantTrace::Outcome::refused :
            GrantTrace::Outcome::written, eaxc, symbol, antenna_time, rx_ns, dequeue_ns, 0};
      if (auto* frame = findFrame(current_frame_)) {
        frame->refused += ownership == Scheduled::refused;
        frame->remaining += ownership == Scheduled::held || ownership == Scheduled::metered;
      }
      if (ownership == Scheduled::owned && grant.re_mask) frameWritten(current_frame_);
      if (ownership == Scheduled::refused) ++stats_.dropped_grant;
      else pending_.insert(std::upper_bound(pending_.begin(), pending_.end(), antenna_time,
          [](int64_t time, const PendingSymbol& item) { return time < item.antenna_time_ns; }),
          {eaxc, grant, symbol, antenna_time, ownership, current_frame_, grant_order_++});
    }
  }

  void sendUplink(uint16_t eaxc, const CplaneMessage& grant, SlotSymbol symbol,
                  std::vector<PrbSamples> samples) {
    const unsigned nof_prb = grant.nof_prb ? grant.nof_prb : n_rb_;
    if (samples.size() != nof_prb)
      throw std::runtime_error("datapath result disagrees with granted PRB count");
    UplaneMessage m;
    m.dir = Direction::uplink;
    m.slot = symbol;
    m.section_id = grant.section_id;
    m.start_prb = grant.start_prb;
    m.rb = grant.rb;
    // CUS 7.5.2.10: UL dynamic format comes from this section's C-plane.
    const auto format = uplinkFormat(eaxc, grant);
    m.compr_width = format.compression.data_width;
    m.compr_method = format.compression.type;
    m.filter_index = grant.filter_index;
    m.scs = scs_;
    m.static_compression = format.static_header;
    // CUS 7.5.3.5: bit 11 names the lowest-frequency RE; mask I and Q.
    for (auto& prb : samples)
      for (unsigned re = 0; re != 12; ++re)
        if (!(grant.re_mask & (1u << (11 - re)))) prb[2 * re] = prb[2 * re + 1] = 0;
    m.prbs = std::move(samples);
    const ocudu::ofh::ru_compression_params compression{
        m.compr_method, m.compr_width};
    // Match the DU frame-buffer budget, including VLAN, eCPRI and OFH headers.
    const auto headers = ocudu::ether::ETH_HEADER_SIZE + ocudu::ether::ETH_VLAN_TAG_SIZE +
        ecpriBuilder().get_header_size(ocudu::ecpri::message_type::iq_data) +
        uplaneBuilder(m.static_compression).get_header_size(compression);
    ocudu::ofh::ofh_uplane_fragment_size_calculator fragments(0, nof_prb, compression);
    bool last = false;
    while (!last) {
      unsigned start, count;
      last = fragments.calculate_fragment_size(start, count, mtu_ - headers.value());
      assert(count);
      m.start_prb = static_cast<uint16_t>(grant.start_prb + start * (1 + grant.rb));
      std::vector<uint8_t> f;
      buildUplane(f, eaxc, txSeq(eaxc), m,
                  ocudu::span<const PrbSamples>(m.prbs).subspan(start, count));
      tx_.send(f);
      ++stats_.ul_uplane_sent;
      ++stats_.eaxc[eaxc].transmitted;
    }
  }

  uint8_t txSeq(uint16_t eaxc) { return tx_seq_[eaxc]++; }
  void checkSequence(uint16_t eaxc, uint8_t seq, bool control, Direction direction, bool on_time) {
    // CUS 5.1.3.2.8: C-plane DL and UL have independent generators even
    // on the same eAxC. Table 9.1-1 counts sequence errors on on-time input.
    const auto key = std::make_tuple(eaxc, control, direction);
    auto it = rx_seq_.find(key);
    if (on_time && it != rx_seq_.end() && static_cast<uint8_t>(it->second + 1) != seq) {
      ++rxPlane(eaxc, control).sequence_errors;
    }
    rx_seq_[key] = seq;
  }

  Transport& tx_;
  SymbolDatapath& datapath_;
  Timing timing_;
  std::set<uint16_t> dl_eaxc_, ul_eaxc_, prach_eaxc_;
  std::map<uint16_t, uint8_t> tx_seq_;
  std::map<std::tuple<uint16_t, bool, Direction>, uint8_t> rx_seq_;
  unsigned n_rb_ = 0;
  unsigned mtu_ = 0;
  ocudu::subcarrier_spacing scs_;
  std::vector<IqFormat> formats_;
  struct DlEndpoint { IqFormat format; std::unique_ptr<ocudu::ofh::uplane_message_decoder> decoder; };
  std::map<uint16_t, DlEndpoint> dl_endpoints_;
  std::map<uint16_t, IqFormat> ul_formats_;
  RuWindows windows_;
  size_t pending_capacity_;
  struct PendingSymbol {
    uint16_t eaxc;
    CplaneMessage grant;
    SlotSymbol symbol;
    int64_t antenna_time_ns;
    Scheduled ownership;
    uint64_t frame, order;  // Frame identity and authored record order survive UL holding
  };
  std::vector<PendingSymbol> pending_;
  bool interleave_ul_;
  uint64_t ul_hold_ns_, holding_frame_ = 0, grant_order_ = 0;
  UlInterleaveStats ul_interleave_stats_;
  struct HeldUl { uint64_t frame; uint16_t eaxc; SectionType kind; int64_t slot; uint64_t expires; };
  std::vector<HeldUl> ul_held_;

  std::vector<PendingSymbol>::iterator nextUl(uint64_t frame) {
    auto result = pending_.end();
    for (auto it = pending_.begin(); it != pending_.end(); ++it)
      if (it->frame == frame && it->ownership == Scheduled::held &&
          (result == pending_.end() || it->order < result->order)) result = it;
    return result;
  }
  uint64_t observeClock(uint64_t now) {
    const auto observed = datapath_.readClock();
    assert(observed);  // Interleaving is enabled only for a clocked hardware datapath.
    return std::max(now, *observed);
  }
  void emitUl(uint64_t frame, bool admitted) {
    const auto it = nextUl(frame);
    if (it == pending_.end()) return;
    if (prach_priority_ || ul_meter_enabled_) { it->ownership = Scheduled::metered; return; }
    it->ownership = admitted ? writeGrant(it->eaxc, it->grant, it->symbol, it->antenna_time_ns, current_ns_) : Scheduled::refused;
    const bool refused = it->ownership == Scheduled::refused;
    if (it->ownership == Scheduled::owned) frameWritten(frame);
    frameRetired(frame, refused);
    if (refused) { ++stats_.dropped_grant; pending_.erase(it); }
  }
  void commitUl(uint64_t first, uint64_t second = 0) {
    const unsigned records = std::count_if(pending_.begin(), pending_.end(), [&](const auto& item) {
      return item.ownership == Scheduled::held && (item.frame == first || item.frame == second);
    });
    // Check at dispatch; never rely on an arrival-time vacancy after HOLD.
    const bool admitted = prach_priority_ || ul_meter_enabled_ || datapath_.room(records);
    if (second && !admitted) {
      const unsigned first_records = std::count_if(pending_.begin(), pending_.end(), [&](const auto& item) {
        return item.ownership == Scheduled::held && item.frame == first;
      });
      // Preserve D120's per-message admission when only one message fits;
      // combining two messages must not introduce an avoidable refusal.
      if (datapath_.room(first_records) || datapath_.room(records - first_records)) {
        --ul_interleave_stats_.pairs;
        ++ul_interleave_stats_.bypasses;
        if (auto* frame = findFrame(first)) frame->interleaved = false;
        if (auto* frame = findFrame(second)) frame->interleaved = false;
        commitUl(first);
        commitUl(second);
        return;
      }
    }
    while (nextUl(first) != pending_.end() || nextUl(second) != pending_.end()) {
      const auto a = nextUl(first), b = nextUl(second);
      const unsigned symbol = a == pending_.end() ? b->symbol.symbol :
          b == pending_.end() ? a->symbol.symbol : std::min(a->symbol.symbol, b->symbol.symbol);
      const bool take_a = a != pending_.end() && a->symbol.symbol == symbol;
      const bool take_b = b != pending_.end() && b->symbol.symbol == symbol;
      if (take_a) emitUl(first, admitted);
      if (take_b) emitUl(second, admitted);
    }
    const auto* a = findFrame(first);
    const auto* b = findFrame(second);
    if ((a && a->commit_pending) || (b && b->commit_pending)) {
      const auto written_by = datapath_.readClock();
      if (written_by) { stampFrame(first, *written_by); stampFrame(second, *written_by); }
    }
  }
  void flushUl(size_t index) {
    const auto frame = ul_held_[index].frame;
    ul_held_.erase(ul_held_.begin() + index);
    commitUl(frame);
  }
  void expireUl(uint64_t now) {
    for (size_t i = 0; i < ul_held_.size();)
      if (nextUl(ul_held_[i].frame) == pending_.end()) ul_held_.erase(ul_held_.begin() + i);
      else if (now >= ul_held_[i].expires) { ++ul_interleave_stats_.timeouts; flushUl(i); }
      else ++i;
  }
  bool prach_priority_;
  unsigned ul_store_;
  bool ul_meter_enabled_;
  UlMitigationStats ul_mitigation_stats_;
  std::map<uint16_t, unsigned> ul_antenna_, prach_antenna_;
  struct Occasion { unsigned antenna; int64_t begin, end; };
  struct WrittenUl { uint16_t eaxc; SectionType kind; int64_t air, expires; unsigned antenna; };
  std::vector<Occasion> prach_occasions_;
  std::vector<WrittenUl> written_ul_;
  unsigned antenna(const PendingSymbol& item) const {
    return (item.grant.section_type == SectionType::type3 ? prach_antenna_ : ul_antenna_).at(item.eaxc);
  }
  // A transform can occupy one normal-CP symbol on either side. The first
  // symbol has the maximum CP: at 30 kHz guard=35,938 ns (rounded upward).
  int64_t ulServiceNs() const { return timing_.symbolStartNs(1) - timing_.symbolStartNs(0) + 1; }
  bool overlap(int64_t air, const Occasion& occasion) const {
    return air < occasion.end && air + ulServiceNs() > occasion.begin;
  }
  bool suppress(const PendingSymbol& item) const {
    if (!prach_priority_ || item.grant.section_type != SectionType::type1) return false;
    return std::any_of(prach_occasions_.begin(), prach_occasions_.end(), [&](const auto& p) {
      return p.antenna == antenna(item) && overlap(item.antenna_time_ns, p);
    });
  }
  void prioritizePrach(uint16_t eaxc, const std::vector<CplaneMessage>& sections,
                       const Timing& reference, uint64_t rx) {
    Occasion p{prach_antenna_.at(eaxc), INT64_MAX, INT64_MIN};
    for (const auto& cp : sections) {
      const auto epoch = reference.resolve(cp.slot, cp.dir, rx) - reference.airTimeNs(cp.slot, cp.dir);
      p.begin = std::min(p.begin, epoch + reference.acquisitionTimeNs(cp, 0) -
          ocudu::phy_time_unit::from_units_of_kappa(cp.cp_length).to_nearest_samples(1'000'000'000) - ulServiceNs());
      // Last repetition's useful duration is 1/SCS; short PRACH has no CP.
      p.end = std::max(p.end, epoch + reference.acquisitionTimeNs(cp, cp.nof_symbols - 1) +
          (int64_t(1'000'000'000) + prachScsHz(cp.scs) - 1) / prachScsHz(cp.scs) + ulServiceNs());
    }
    prach_occasions_.push_back(p);
    if (std::any_of(written_ul_.begin(), written_ul_.end(), [&](const auto& w) {
          return w.kind == SectionType::type1 && w.antenna == p.antenna && overlap(w.air, p);
        })) ++ul_mitigation_stats_.prach_after_uplink;  // Written records cannot be withdrawn.
  }
  void pumpUl(uint64_t now) {
    written_ul_.erase(std::remove_if(written_ul_.begin(), written_ul_.end(),
        [&](const auto& w) { return int64_t(now) > w.expires; }), written_ul_.end());
    prach_occasions_.erase(std::remove_if(prach_occasions_.begin(), prach_occasions_.end(),
        [&](const auto& p) { return int64_t(now) >= p.end; }), prach_occasions_.end());
    for (;;) {
      auto chosen = pending_.end();
      for (auto it = pending_.begin(); it != pending_.end();) {
        if (it->ownership != Scheduled::metered && it->ownership != Scheduled::held) { ++it; continue; }
        const bool suppressed = suppress(*it);
        const bool late = ul_meter_enabled_ && int64_t(now + kUlMinLeadNs) > it->antenna_time_ns;
        if (suppressed || late) {
          if (suppressed) ++ul_mitigation_stats_.ul_suppressed_for_prach;
          else ++ul_mitigation_stats_.ul_meter_late;
          ++stats_.dropped_grant;
          const auto* frame = findFrame(it->frame);
          traces_[traced_++ % kGrantTraces] = {
              suppressed ? GrantTrace::Outcome::ul_suppressed : GrantTrace::Outcome::ul_meter_late,
              it->eaxc, it->symbol, it->antenna_time_ns, frame ? frame->rx_ns : 0,
              frame ? frame->dequeue_ns : 0, 0};
          frameRetired(it->frame, true);
          pending_.erase(it); it = pending_.begin(); chosen = pending_.end(); continue;
        }
        if (it->ownership == Scheduled::held) { ++it; continue; }
        // !HEURISTIC!: a 250 us opening gives the busy loop 50 us to commit
        // while retaining the required 200 us safe lead; not an RTL guarantee.
        if (ul_store_ && int64_t(now + 250'000) < it->antenna_time_ns) { ++it; continue; }
        const auto count = std::count_if(written_ul_.begin(), written_ul_.end(), [&](const auto& w) {
          return w.eaxc == it->eaxc && w.kind == it->grant.section_type;
        });
        if (ul_store_ && count >= ul_store_ - 2) { ++it; continue; }
        const auto rank = [&](const auto& p) {
          return std::make_tuple(prach_priority_ && p.grant.section_type == SectionType::type3 ? 0 : 1,
                                 p.antenna_time_ns, antenna(p), p.order);
        };
        if (chosen == pending_.end() || rank(*it) < rank(*chosen)) chosen = it;
        ++it;
      }
      if (chosen == pending_.end()) return;
      if (ul_meter_enabled_ && !datapath_.room(1)) return;
      const auto decided = observeClock(now);
      if (ul_meter_enabled_ && int64_t(decided + kUlMinLeadNs) > chosen->antenna_time_ns) { now = decided; continue; }
      chosen->ownership = writeGrant(chosen->eaxc, chosen->grant, chosen->symbol, chosen->antenna_time_ns, decided);
      const bool refused = chosen->ownership == Scheduled::refused;
      if (!refused) {
        frameWritten(chosen->frame);
        stampFrame(chosen->frame, observeClock(decided));
        // uplane.rs retires on completed packetization, otherwise only strictly
        // after air+Ta3Max. Without a completion ACK use that conservative bound.
        written_ul_.push_back({chosen->eaxc, chosen->grant.section_type, chosen->antenna_time_ns,
            chosen->antenna_time_ns + windows_.up_ul.end_ns, antenna(*chosen)});
      }
      frameRetired(chosen->frame, refused);
      if (refused) { ++stats_.dropped_grant; pending_.erase(chosen); }
      now = decided;
    }
  }
  uint64_t current_ns_ = 0;  // Current event-loop clock sample; no extra per-grant MMIO read.
  bool ul_keepalive_;
  bool allow_ul_rb1_ = false;
  std::string tdd_pattern_;
  struct UlActivity { std::optional<uint64_t> written; int64_t air = INT64_MIN; };
  std::map<uint16_t, UlActivity> ul_activity_;
  Scheduled writeGrant(uint16_t eaxc, const CplaneMessage& cp, SlotSymbol symbol, int64_t air, uint64_t now) {
    const auto result = datapath_.schedule(eaxc, cp, symbol, air);
    if (ul_keepalive_ && result == Scheduled::owned && cp.dir == Direction::uplink && cp.section_type == SectionType::type1) {
      auto& activity = ul_activity_[eaxc];
      // Extra sections of an existing symbol do not refresh the fabric's ordering record.
      if (air > activity.air) { activity.air = air; activity.written = now; }
    }
    return result;
  }
  void keepalive(uint64_t now) {
    const auto dl = [&](int64_t symbol) {
      const int64_t slot = symbol / kSymbolsPerSlot, period = tdd_pattern_.size();
      return tdd_pattern_[(slot % period + period) % period] == 'D';
    };
    const auto advance = -timing_.airTimeNs({}, Direction::uplink);
    const auto lead = std::max<int64_t>(kUlMinLeadNs, -windows_.cp_ul.end_ns);
    for (const auto eaxc : ul_eaxc_) {
      auto& activity = ul_activity_[eaxc];
      if (!activity.written) activity.written = now;
      if (now < *activity.written || now - *activity.written < kUlKeepaliveNs) continue;
      // A queued real request must keep its order; it will refresh this endpoint.
      if (std::any_of(pending_.begin(), pending_.end(), [&](const auto& item) {
            return item.grant.dir == Direction::uplink && antenna(item) == ul_antenna_.at(eaxc);
          })) continue;
      for (int64_t index = timing_.symbolIndex(now + lead + advance) + 1;
           timing_.symbolStartNs(index) - advance <= int64_t(now) - windows_.cp_ul.begin_ns; ++index) {
        const auto start = timing_.symbolStartNs(index), air = start - advance;
        if (air <= activity.air) continue;
        // No real UL/PRACH may occupy a fully-DL symbol. Leave Ta3Max plus
        // one maximum-CP symbol after previous UL work, and two symbols before
        // any non-DL symbol (one acquisition plus one engine-service guard).
        bool idle = true;
        for (auto j = index; timing_.symbolStartNs(j + 1) > start - windows_.up_ul.end_ns - ulServiceNs(); --j)
          idle &= dl(j);
        for (auto j = index; timing_.symbolStartNs(j) < start + 2 * ulServiceNs(); ++j) idle &= dl(j);
        if (!idle) continue;
        if (!datapath_.room(1)) { ++ul_mitigation_stats_.ul_keepalive_deferred; break; }
        const auto decided = observeClock(now);
        if (air < int64_t(decided) + lead) break;
        const auto absolute_slot = index / kSymbolsPerSlot;
        SlotSymbol symbol{uint16_t(absolute_slot / (10 * timing_.slots_per_subframe()) % 1024),
                          uint8_t(absolute_slot / timing_.slots_per_subframe() % 10),
                          uint8_t(absolute_slot % timing_.slots_per_subframe()), uint8_t(index % kSymbolsPerSlot)};
        CplaneMessage cp{};
        cp.dir = Direction::uplink; cp.section_type = SectionType::type1;
        cp.slot = symbol; cp.start_symbol = symbol.symbol; cp.nof_prb = 1;
        const auto& format = ul_formats_.at(eaxc).compression;
        cp.ud_comp_hdr = (format.data_width % 16) << 4 | unsigned(format.type);
        const auto written = writeGrant(eaxc, cp, symbol, air, decided) == Scheduled::owned;
        if (written) ++ul_mitigation_stats_.ul_keepalive_written;
        else ++ul_mitigation_stats_.ul_keepalive_refused;
        traces_[traced_++ % kGrantTraces] = {written ? GrantTrace::Outcome::ul_keepalive_written :
            GrantTrace::Outcome::ul_keepalive_refused, eaxc, symbol, air, 0, now, written ? observeClock(now) : 0};
        break;  // One synthetic symbol per idle interval and active data endpoint.
      }
    }
  }
  RuStats stats_;
  std::array<GrantTrace, kGrantTraces> traces_{};
  uint64_t traced_ = 0;

  std::array<FrameTrace, kFrameTraces> frames_{};
  FrameLatency frame_latency_;
  uint64_t frame_count_ = 0, current_frame_ = 0;

  FrameTrace* findFrame(uint64_t id) {
    if (!id || frame_count_ - id >= kFrameTraces) return nullptr;
    return &frames_[(id - 1) % kFrameTraces];
  }
  static void histogram(std::array<uint64_t, 9>& bins, uint64_t ns) {
    size_t bin = 0;
    for (; bin < FrameLatency::limits_us.size() && ns > FrameLatency::limits_us[bin] * 1000; ++bin) {}
    ++bins[bin];
  }
  void beginFrame(const std::vector<uint8_t>& packet, uint64_t rx, uint64_t dequeue, bool phc) {
    current_frame_ = 0;
    if (packet.size() < 2 || packet[1] != 2) return;
    const uint64_t id = ++frame_count_;
    auto& frame = frames_[(id - 1) % kFrameTraces];
    if (frame.id && !frame.sampled) ++frame_latency_.overwritten_pending;
    frame = {};
    frame.id = current_frame_ = id;
    frame.rx_ns = rx;
    frame.dequeue_ns = dequeue;
    frame.phc = phc;
    if (packet.size() >= 6) frame.eaxc = uint16_t(packet[4]) << 8 | packet[5];
    if (packet.size() >= 7) frame.sequence = packet[6];
    ++frame_latency_.received;
    if (dequeue < rx) ++frame_latency_.clock_errors;
    else {
      frame_latency_.max_queue_ns = std::max(frame_latency_.max_queue_ns, dequeue - rx);
      histogram(frame_latency_.queue, dequeue - rx);
    }
  }
  void sampleFrame(FrameTrace& frame) {
    if (!frame.parsed || frame.remaining || frame.sampled || frame.commit_pending) return;
    frame.sampled = true;
    if (!frame.written) { ++frame_latency_.no_grants; return; }
    ++frame_latency_.committed;
    if (frame.last_commit_by_ns < frame.dequeue_ns || frame.dequeue_ns < frame.rx_ns) {
      ++frame_latency_.clock_errors;
      return;
    }
    const auto total = frame.last_commit_by_ns - frame.rx_ns;
    const auto service = frame.last_commit_by_ns - frame.dequeue_ns;
    frame_latency_.max_commit_ns = std::max(frame_latency_.max_commit_ns, total);
    frame_latency_.max_service_ns = std::max(frame_latency_.max_service_ns, service);
    histogram(frame_latency_.commit, total);
    histogram(frame_latency_.service, service);
  }
  void finishFrame() {
    if (auto* frame = findFrame(current_frame_)) { frame->parsed = true; sampleFrame(*frame); }
    current_frame_ = 0;
  }
  void frameWritten(uint64_t id) {
    if (auto* frame = findFrame(id)) { ++frame->written; frame->commit_pending = true; }
  }
  void stampFrame(uint64_t id, uint64_t written_by) {
    if (auto* frame = findFrame(id)) {
      if (frame->commit_pending) { frame->last_commit_by_ns = written_by; frame->commit_pending = false; }
      sampleFrame(*frame);
    }
  }
  void finishMessage(uint64_t id, uint64_t first_trace) {
    const auto* frame = findFrame(id);
    if (traced_ == first_trace && !(frame && frame->commit_pending)) return;
    const auto written_by = datapath_.readClock();
    if (!written_by) return;  // Software datapaths do not publish a fabric clock.
    for (auto n = std::max(first_trace, traced_ > kGrantTraces ? traced_ - kGrantTraces : 0); n != traced_; ++n)
      traces_[n % kGrantTraces].written_by_ns = *written_by;
    stampFrame(id, *written_by);
  }
  void frameRetired(uint64_t id, bool refused) {
    if (auto* frame = findFrame(id)) {
      assert(frame->remaining);
      --frame->remaining;
      frame->refused += refused;
      sampleFrame(*frame);
    }
  }


};

}  // namespace nrru
