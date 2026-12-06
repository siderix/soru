// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Record-FIFO migration of the legacy grant/window tests, including D1 pacing.
#include <fstream>
#include <sstream>

#include "check.hpp"
#include "reference_packets.hpp"
#include "fabric_uplane.hpp"
#include "recording_records.hpp"

using namespace nrru;

namespace {

Json load(const std::string& path, const std::string& format) {
  std::ifstream file(path);
  check(bool(file), "bool(file)");
  std::stringstream text;
  text << file.rdbuf();
  Json json = JsonParser::parse(text.str());
  check(json["format"].as_str() == format, "json['format'].as_str() == format");
  return json;
}

// One downlink section over `symbols` symbols, as the pinned DU builds it.
CplaneMessage downlinkGrant(unsigned n_rb, uint8_t symbols) {
  CplaneMessage grant;
  grant.section_type = SectionType::type1;
  grant.dir = Direction::downlink;
  grant.slot = {0, 0, 0, 0};
  grant.section_id = 0;
  grant.nof_prb = n_rb;
  grant.nof_symbols = symbols;
  grant.re_mask = 0xfff;
  grant.ud_comp_hdr = 0x91;
  return grant;
}

}  // namespace

int main(int argc, char** argv) {
  check(argc == 5, "configuration arguments");
  const Json contract = load(argv[1], "siderix-nr-carrier-v1");
  const Json deployment = load(argv[2], "siderix-nr-ru-deployment-v5");
  const Json activation = load(argv[3], "siderix-nr-ru-activation-v1");
  const Json hardware = load(argv[4], "siderix-nr-oru-hardware-v3");
  const auto& offsets = hardware["trigger_offset_clocks"];
  const unsigned n_rb = contract["carrier"]["n_rb"].as_int(), hz = kFabricClockHz;
  RecordingRecords records;
  SystemRadioClock clock;
  auto incomplete = hardware;
  incomplete.obj.erase("trigger_offset_clocks");
  try {
    FabricUplaneDatapath invalid(contract, activation, deployment, incomplete, records, clock);
    check(false, "v3 hardware requires trigger offsets");
  } catch (const std::runtime_error& error) {
    check(std::string(error.what()).find("trigger_offset_clocks") != std::string::npos,
          "missing field is named");
  }
  FabricUplaneDatapath datapath(contract, activation, deployment, hardware, records, clock);
  datapath.arm(activation, deployment);
  // 1 initial disarm Control + 1 Addresses + 6*(Endpoint+Windows) + 1 Carrier + 1 CplaneWindows + 8 PhaseLut (4 TX + 4 RX) + 1 Control = 25
  check(records.sent.size() == 25 && records.status.empty(), "all configuration was acknowledged");
  check(recordField(records.sent[0], oran::kIpRecordKind) == oran::kIpCommandControl &&
        recordField(records.sent[0], oran::kIpControlEnable) == 0, "initial disarm precedes configuration");
  check(recordField(records.sent[14], oran::kIpRecordKind) == oran::kIpCommandCarrier &&
        recordField(records.sent[14], oran::kIpCarrierNumRb) == n_rb, "runtime Carrier config emitted");
  check(recordField(records.sent[15], oran::kIpRecordKind) == oran::kIpCommandCplaneWindows &&
        recordField(records.sent[15], oran::kIpCplaneWindowsD1PacingLead) == 30u * 8768u, "runtime CplaneWindows + D1 lead emitted");
  for (unsigned k = 0; k != 8; ++k)
    check(recordField(records.sent[16 + k], oran::kIpRecordKind) == oran::kIpCommandPhaseLut, "TX/RX PhaseLut chunks emitted");
  const auto& addresses = records.sent[1];
  const auto mac = [](const Mac& bytes) { uint64_t value = 0; for (auto b : bytes) value = value * 256 + b; return value; };
  check((recordField(addresses, oran::kIpAddressesRuMacLow) |
         uint64_t(recordField(addresses, oran::kIpAddressesRuMacHigh)) << 32) == mac(parseMac(deployment["port_mac"].as_str())),
        "RU MAC network octet order");
  check((recordField(addresses, oran::kIpAddressesDuMacLow) |
         uint64_t(recordField(addresses, oran::kIpAddressesDuMacHigh)) << 32) == mac(parseMac(activation["du_mac"].as_str())),
        "DU MAC network octet order");
  check(recordField(addresses, oran::kIpAddressesVlanId) == 5, "VLAN identity");
  check(recordField(records.sent.back(), oran::kIpControlEnable) == 1 &&
        recordField(records.sent.back(), oran::kIpControlCarrierActive) == 1, "enable is the final configuration");
  for (unsigned endpoint = 0; endpoint != 6; ++endpoint) {
    const auto& e = records.sent[2 + endpoint * 2];
    check(recordField(e, oran::kIpEndpointEndpoint) == endpoint, "endpoint order");
    check(recordField(e, oran::kIpEndpointEaxcId) == (endpoint < 4 ? endpoint % 2 : endpoint), "eAxC identity");
    check(recordField(e, oran::kIpEndpointUdIqWidth) == 9 &&
          recordField(e, oran::kIpEndpointUdCompMeth) == 1, "configured compression");
    check(recordField(e, oran::kIpEndpointUlMaxPayloadBytes) + oran::kL2MtuUlOverheadBytes ==
              unsigned(activation["mtu"].as_int()), "UL payload excludes Ethernet and eCPRI headers");
    check(recordField(e, endpoint < 2 ? oran::kIpEndpointTxBoundaryAdvance : oran::kIpEndpointRxBoundaryDelay) ==
          unsigned((endpoint < 2 ? -1 : 1) * offsets[endpoint < 2 ? "downlink" : endpoint < 4 ? "uplink" : "prach"].as_int()),
          "calibration is configured once on the endpoint");
  }
  auto grant = downlinkGrant(n_rb, 1);
  const int64_t air = 3'000'000'000;
  check(datapath.schedule(0, grant, grant.slot, air) == Scheduled::owned, "DL grant accepted");
  const auto record = records.sent.back();
  check(recordField(record, oran::kIpRecordKind) == oran::kIpCommandDl &&
        recordField(record, oran::kIpGrantEndpoint) == 0, "DL command and antenna");
  check(recordField(record, oran::kIpGrantSymbolId) == 0 && recordField(record, oran::kIpGrantFrameId) == 0, "symbol identity");
  check(recordField(record, oran::kIpGrantNumPrb) == n_rb && recordField(record, oran::kIpGrantStartPrb) == 0 &&
        recordField(record, oran::kIpGrantSectionId) == 0, "section range");
  check(recordField(record, oran::kIpGrantTriggerSeconds) == 3 && recordField(record, oran::kIpGrantTriggerCycles) == 0,
        "new ABI carries air time, with no second calibration offset");
  const auto& carrier = contract["carrier"];
  const auto spacing = ocudu::to_subcarrier_spacing(std::to_string(carrier["scs_khz"].as_int()));
  const auto long_cp = ocudu::cyclic_prefix{}.get_length(0, spacing).to_samples(carrier["sample_rate_hz"].as_int());
  check(recordField(record, oran::kIpGrantCpLength) == long_cp && record[oran::kIpGrantPhaseRe.word] != 0,
        "long CP and reference phase");
  check(record.back() == 0, "reserved word stays zero");
  const auto lead = recordField(records.sent[3], oran::kIpWindowsDlPreparationLead);
  check(lead == deployment["endpoints"]["downlink"]["preparation_us"].as_int() * hz / 1'000'000 -
                offsets["downlink"].as_int(), "D1 calibrated preparation lead");
  check(datapath.schedule(9, grant, grant.slot, air) == Scheduled::refused, "unknown eAxC refused");
  records.vacancy = 2 * oran::kIpRecordWords;
  check(datapath.room(2) && !datapath.room(3), "room counts whole records against the FIFO vacancy");
  records.vacancy = 7;
  const auto count = records.sent.size();
  check(datapath.schedule(1, grant, grant.slot, air) == Scheduled::refused && records.sent.size() == count,
        "FIFO pressure cannot publish a partial record");
  records.vacancy = 512;
  check(datapath.schedule(1, grant, grant.slot, air) == Scheduled::owned &&
        recordField(records.sent.back(), oran::kIpGrantEndpoint) == 1, "second antenna owns its grant");
  // Semantic change: nr_oru supports multiple sections, rb and reMask. The
  // removed register engine's one-section refusal is no longer its contract.
  grant.nof_prb = 2; grant.rb = true; grant.re_mask = 0x7ff;
  for (unsigned section = 0; section != oran::kIpMaxSectionsPerSymbol; ++section) {
    grant.section_id = section;
    check(datapath.schedule(0, grant, grant.slot, air) == Scheduled::owned, "each supported section is a FIFO record");
    check(recordField(records.sent.back(), oran::kIpGrantSectionId) == section &&
          recordField(records.sent.back(), oran::kIpGrantReMask) == 0x7ff && recordField(records.sent.back(), oran::kIpGrantRb) == 1,
          "section, reMask and rb preserved");
  }
  // User ruling 2026-10-22: default hardware supports raw-16 and BFP-9/14;
  // BFP-12 requires Cargo's bfp12 feature and its generated contract header.
  grant.dir = Direction::uplink; grant.ud_comp_hdr = 0xe1;
  check(datapath.schedule(0, grant, grant.slot, air) == Scheduled::owned &&
        recordField(records.sent.back(), oran::kIpGrantUdIqWidth) == 14, "supported dynamic UL compression");
  if constexpr (oran::kIpSupportedBfpWidths & (1u << 12)) {
    grant.ud_comp_hdr = 0xc1;
    check(datapath.schedule(0, grant, grant.slot, air) == Scheduled::owned &&
          recordField(records.sent.back(), oran::kIpGrantUdIqWidth) == 12, "optional BFP-12 dynamic UL compression");
  }
  grant.ud_comp_hdr = 0x92;
  check(datapath.schedule(0, grant, grant.slot, air) == Scheduled::refused, "unsupported compression still refused");
  // A peer's Type 3 FFT size can differ from this carrier's physical transform.
  CplaneMessage prach;
  prach.dir = Direction::uplink;
  prach.section_type = SectionType::type3;
  prach.slot = {0, 0, 0, 0};
  prach.scs = ocudu::ofh::cplane_scs::kHz30;
  prach.ud_comp_hdr = 0x91;
  prach.nof_prb = 12;
  prach.freq_offset = 48;
  std::optional<OruRecord> same_bins;
  for (unsigned code : {4u, 8u, 10u, 11u, 12u, 13u, 14u}) {
    prach.fft_size = static_cast<ocudu::ofh::cplane_fft_size>(code);
    check(datapath.schedule(4, prach, prach.slot, air) == Scheduled::owned, "defined PRACH FFT size");
    const auto& record = records.sent.back();
    check(recordField(record, oran::kIpGrantPrachFirstBin) == 24 &&
          (!same_bins || *same_bins == record), "equal PRACH spacing and offset select identical physical bins");
    same_bins = record;
  }
  const auto before_refusals = records.sent.size();
  for (unsigned code : {0u, 1u, 3u, 15u}) {
    prach.fft_size = static_cast<ocudu::ofh::cplane_fft_size>(code);
    check(datapath.schedule(4, prach, prach.slot, air) == Scheduled::refused, "reserved PRACH FFT size");
  }
  check(records.sent.size() == before_refusals, "refused PRACH grant writes no command");
  // The pinned OCUDU writes udCompHdr 0 (reserved) in every DL C-plane; its
  // dynamic DL U-plane sections carry the endpoint's configured format.
  ocudu::ofh::cplane_section_type1_parameters ocudu_dl{};
  ocudu_dl.radio_hdr = {Direction::downlink, ocudu::ofh::filter_index_type::standard_channel_filter, 0, ocudu::slot_point(1, 0, 0, 0)};
  ocudu_dl.section_fields.common_fields = {0, 0, uint16_t(n_rb), 0xfff, 1};
  ocudu_dl.compr_params = {ocudu::ofh::compression_type::BFP, 9};
  const auto cplane = referenceCplane(ocudu_dl, 0);
  Reader reader{cplane.data(), cplane.size()};
  check(readEcpri(reader).has_value(), "reference DL C-plane eCPRI header");
  const auto sections = parseCplane(reader);
  check(sections && sections->size() == 1 && sections->front().ud_comp_hdr == 0, "pinned DU reserves the DL udCompHdr");
  check(datapath.schedule(0, sections->front(), sections->front().slot, air) == Scheduled::owned, "pinned DU DL grant accepted");
  check(!recordField(records.sent.back(), oran::kIpGrantStaticFormat) &&
        recordField(records.sent.back(), oran::kIpGrantUdCompMeth) == 1 &&
        recordField(records.sent.back(), oran::kIpGrantUdIqWidth) == 9, "dynamic DL grant expects configured BFP-9 sections");
  records.counter_value = UINT64_C(0x1234567800000001);
  const auto counters = datapath.counters();
  check(counters.size() == std::size(oran::kIpCounterNames) && records.status.empty(), "snapshot drains all generated counter records before its ACK");
  for (const auto& value : counters) check(value.second == 7 * records.counter_value, "counter high word and endpoint aggregation");
  OruRecord late{};
  recordField(late, oran::kIpRecordKind, oran::kIpStatusLateDlSymbol);
  records.status.push_back(late);
  check(datapath.advance(0) == 1 && datapath.advance(0) == 0, "fault delta consumed once");
  datapath.disarm();
  check(recordField(records.sent.back(), oran::kIpControlEnable) == 0 && records.status.empty(), "shutdown is acknowledged");
  datapath.arm(activation, deployment);
  check(records.status.empty(), "rapid rearm preserves record ordinals");
  // A restarted daemon meets the fabric's acknowledgment count, which persists.
  FabricUplaneDatapath restarted(contract, activation, deployment, hardware, records, clock);
  restarted.arm(activation, deployment);
  check(records.status.empty() && restarted.schedule(0, sections->front(), sections->front().slot, air) == Scheduled::owned,
        "a fresh process adopts the persisting acknowledgment ordinal");
  restarted.disarm();
  for (unsigned fault = 0; fault != 2; ++fault) {
    records.status.push_back(late);
    records.length = fault ? sizeof(OruRecord) : 4;
    records.errors = fault ? 0x10000000u : 0;
    bool rejected = false;
    try { datapath.advance(0); } catch (const std::runtime_error&) { rejected = true; }
    check(rejected, "FIFO errors and malformed record lengths are fatal");
    records.status.clear();
  }
  // Ruling B (2026-11-14): a late playout record (DacUnderflow) costs its
  // symbol only. A fatal record (ADC overrun) ends the service; the same
  // snapshot is still read after it, and a fault reported during that read
  // is counted instead of ending it.
  records.length = sizeof(OruRecord);
  records.errors = 0;
  FabricUplaneDatapath faulted(contract, activation, deployment, hardware, records, clock);
  faulted.arm(activation, deployment);
  OruRecord underflow{};
  recordField(underflow, oran::kIpRecordKind, oran::kIpStatusDacUnderflow);
  records.status.push_back(underflow);
  check(faulted.advance(0) == 1 && faulted.lastFault() && *faulted.lastFault() == underflow,
        "a late playout record is a dropped symbol, kept for the fault report");
  OruRecord overrun{};
  recordField(overrun, oran::kIpRecordKind, oran::kIpStatusAdcOverrun);
  bool ended = false;
  records.status.push_back(overrun);
  try { faulted.advance(0); } catch (const std::runtime_error&) { ended = true; }
  check(ended, "an ADC overrun ends the service");
  records.status.push_back(overrun);
  const auto after = faulted.counters(true);
  check(after.size() == std::size(oran::kIpCounterNames) + 1 && std::string(after.back().first) == "faults_while_reading" && after.back().second == 1 &&
        records.status.empty(), "the snapshot after a fault is complete and names the fault it met");
  for (unsigned id = 0; id != std::size(oran::kIpCounterNames); ++id)
    check(std::string(after[id].first) == counters[id].first && after[id].second == counters[id].second,
          "the same counters and names as a clean read");
  records.status.push_back(overrun);
  ended = false;
  try { faulted.counters(); } catch (const std::runtime_error&) { ended = true; }
  check(ended, "a fault met by a clean read still ends it");
  // PL D1_PACER horizon guardrail: t2a_max_up >= 30 symbols (1070 us @ 30 kHz) must fail fast.
  {
    auto wide_dep = deployment;
    wide_dep.obj.at("windows_us").obj.at("t2a_max_up").num = 1100.0;
    bool rejected = false;
    try {
      FabricUplaneDatapath wide(contract, activation, wide_dep, hardware, records, clock);
      wide.arm(activation, wide_dep);
    } catch (const std::runtime_error& error) {
      rejected = std::string(error.what()).find("D1_PACER") != std::string::npos;
    }
    check(rejected, "t2a_max_up exceeding PL D1_PACER 30-symbol horizon is rejected");
  }
  std::printf("PASS fabric O-RU FIFO records and D1 deadline contract\n");
}
