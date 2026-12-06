// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Verifies PS control-plane runtime PL C-plane configuration across 20/40/100 MHz
// (n48 & n78), runtime endpoint activation reload, and PL control-window readback.
#include <fstream>
#include <sstream>

#include "check.hpp"
#include "fabric_uplane.hpp"
#include "recording_records.hpp"

using namespace nrru;

static Json load(const char* path, const char* format) {
  std::ifstream f(path);
  check(bool(f), "open config");
  std::stringstream s;
  s << f.rdbuf();
  auto j = JsonParser::parse(s.str());
  check(j["format"].as_str() == format, "format check");
  return j;
}

int main(int argc, char** argv) {
  check(argc == 7, "deployment activation hardware cfg20 cfg40 cfg100");
  const auto deployment = load(argv[1], "siderix-nr-ru-deployment-v5");
  auto activation = load(argv[2], "siderix-nr-ru-activation-v1");
  const auto hardware = load(argv[3], "siderix-nr-oru-hardware-v3");
  const auto cfg20 = load(argv[4], "siderix-nr-carrier-v1");
  const auto cfg40 = load(argv[5], "siderix-nr-carrier-v1");
  const auto cfg100_n48 = load(argv[6], "siderix-nr-carrier-v1");
  auto cfg100_n78 = cfg100_n48;
  cfg100_n78.obj.at("carrier").obj.at("band") = JsonParser::parse("78");
  cfg100_n78.obj.at("carrier").obj.at("center_freq_hz") = JsonParser::parse("3500010000");

  RecordingRecords records;
  SystemRadioClock clock;
  FabricUplaneDatapath datapath(cfg20, activation, deployment, hardware, records, clock);
  datapath.arm(activation, deployment);

  auto checkCarrier = [&](size_t start, unsigned exp_rb, unsigned exp_log2, unsigned exp_cpl, unsigned exp_cpn) {
    const auto& c = records.sent.at(start);
    check(recordField(c, oran::kIpRecordKind) == oran::kIpCommandCarrier, "Carrier record");
    check(recordField(c, oran::kIpCarrierNumRb) == exp_rb, "runtime num_rb");
    check(recordField(c, oran::kIpCarrierFftLog2) == exp_log2, "runtime fft_log2");
    check(recordField(c, oran::kIpCarrierNumerology) == 1, "runtime numerology");
    check(recordField(c, oran::kIpCarrierCpLongSamples) == exp_cpl, "runtime cp_long");
    check(recordField(c, oran::kIpCarrierCpNormalSamples) == exp_cpn, "runtime cp_normal");
    check(recordField(c, oran::kIpCarrierSymbolClocks) == 8768, "runtime symbol_clocks");
    check(recordField(c, oran::kIpCarrierExtraCpClocks) == 128, "runtime extra_cp_clocks");
    check(recordField(c, oran::kIpCarrierUlAdvanceClocks) == 3200, "runtime ul_advance_clocks");
    check(recordField(c, oran::kIpCarrierPrachScsCode) == 1, "runtime prach_scs_code");
    check(recordField(c, oran::kIpCarrierPrachRepClocks) == 8192, "runtime prach_rep_clocks");
    check(recordField(c, oran::kIpCarrierPrachMaxPrbs) == 12, "runtime prach_max_prbs");
    const auto& w = records.sent.at(start + 1);
    check(recordField(w, oran::kIpRecordKind) == oran::kIpCommandCplaneWindows, "CplaneWindows record");
    check(recordField(w, oran::kIpCplaneWindowsD1PacingLead) == 30u * 8768u, "D1 30-symbol lead");
    for (unsigned k = 0; k != 8; ++k) {
      const auto& p = records.sent.at(start + 2 + k);
      check(recordField(p, oran::kIpRecordKind) == oran::kIpCommandPhaseLut, "PhaseLut record");
      check(recordField(p, oran::kIpPhaseLutDirection) == (k < 4 ? 0u : 1u), "PhaseLut dir");
      check(recordField(p, oran::kIpPhaseLutBaseIndex) == (k % 4) * 7u, "PhaseLut base");
      check(recordField(p, oran::kIpPhaseLutCount) == 7u, "PhaseLut count");
    }
    return records.sent.at(start + 2)[oran::kIpPhaseLutEntry1.word];
  };

  // 1. Initial 20 MHz n48 armed config (index 0 is initial disarm(), then Addresses + 6*(Endpoint+Windows) -> Carrier at 14).
  check(recordField(records.sent.at(0), oran::kIpRecordKind) == oran::kIpCommandControl &&
        recordField(records.sent.at(0), oran::kIpControlEnable) == 0, "arm() disarms first for clean restart");
  check(recordField(records.sent.at(14), oran::kIpCarrierAllowUlRb1) == 0, "default strict CUS v22 UL rb=0");
  checkCarrier(14, 51, 10, 88, 72);

  // 1b. Opt-in ORU_ALLOW_UL_RB1 sets AllowUlRb1=1 in PL Carrier command.
  RecordingRecords rb1_records;
  auto hw100 = hardware;
  hw100.obj.at("phy_hz") = cfg100_n48["carrier"]["sample_rate_hz"];
  FabricUplaneDatapath rb1_dp(cfg100_n48, activation, deployment, hw100, rb1_records, clock, true);
  rb1_dp.arm(activation, deployment);
  check(recordField(rb1_records.sent.at(14), oran::kIpCarrierAllowUlRb1) == 1, "opt-in UL rb=1 forwarded to PL");

  // 2. Runtime switch to 40 MHz n48 on the same single bitstream.
  size_t pos40 = records.sent.size();
  datapath.reconfigureCarrier(cfg40, activation, deployment);
  checkCarrier(pos40, 106, 11, 176, 144);

  // 3. Runtime switch to 100 MHz n48.
  size_t pos100_n48 = records.sent.size();
  datapath.reconfigureCarrier(cfg100_n48, activation, deployment);
  const uint32_t phase_n48 = checkCarrier(pos100_n48, 273, 12, 352, 288);

  // 4. Runtime switch to 100 MHz n78 — same BW/FFT, distinct center-freq Q1.14 phase LUT!
  size_t pos100_n78 = records.sent.size();
  datapath.reconfigureCarrier(cfg100_n78, activation, deployment);
  const uint32_t phase_n78 = checkCarrier(pos100_n78, 273, 12, 352, 288);
  check(phase_n48 != phase_n78, "n48 vs n78 center frequency updates PL phase LUT");

  // 5. Runtime SIGHUP endpoint activation toggle -> updates PL kIpEndpointDisabled bit directly.
  activation.obj.at("endpoints").obj.at("tx1").obj["active"] = JsonParser::parse("false");
  size_t pos_act = records.sent.size();
  datapath.setActive(activation);
  check(records.sent.size() == pos_act + 6, "setActive updates all 6 PL endpoints");
  check(recordField(records.sent.at(pos_act + 0), oran::kIpEndpointDisabled) == 0, "tx0 stays active");
  check(recordField(records.sent.at(pos_act + 1), oran::kIpEndpointDisabled) == 1, "tx1 disabled in PL");

  std::printf("PASS PL C-plane 20/40/100 MHz (n48/n78) runtime config & endpoint activation\n");
}
