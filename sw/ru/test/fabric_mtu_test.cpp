// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
#include <fstream>
#include <sstream>

#include "check.hpp"
#include "fabric_uplane.hpp"
#include "recording_records.hpp"

using namespace nrru;

static Json load(const char* path, const char* format) {
  std::ifstream file(path);
  check(bool(file), "configuration file exists");
  std::stringstream text;
  text << file.rdbuf();
  auto json = JsonParser::parse(text.str());
  check(json["format"].as_str() == format, "configuration file format");
  return json;
}

int main(int argc, char** argv) {
  check(argc == 7, "deployment, activation, hardware and three carrier contracts");
  const auto deployment = load(argv[1], "siderix-nr-ru-deployment-v5");
  const auto activation = load(argv[2], "siderix-nr-ru-activation-v1");
  auto hardware = load(argv[3], "siderix-nr-oru-hardware-v3");
  const unsigned mtu = activation["mtu"].as_int();
  constexpr unsigned vlan = (oran::kFieldEthertype.offset - oran::kFieldVlanTpid.offset) / 8;
  constexpr unsigned radio = oran::kFieldDataDirection.offset / 8;
  for (int i = 4; i < argc; ++i) {
    const auto cfg = load(argv[i], "siderix-nr-carrier-v1");
    // This test exercises MTU records with synthetic trigger offsets.
    hardware.obj.at("phy_hz") = cfg["carrier"]["sample_rate_hz"];
    RecordingRecords records;
    SystemRadioClock clock;
    FabricUplaneDatapath datapath(cfg, activation, deployment, hardware, records, clock);
    datapath.arm(activation, deployment);
    const auto& endpoint = records.sent.at(2 + 2 * cfg["carrier"]["nof_antennas_dl"].as_int());
    const unsigned payload = recordField(endpoint, oran::kIpEndpointUlMaxPayloadBytes);
    check(payload + radio - vlan == mtu, "endpoint budget starts at the radio header and excludes the VLAN");
    const auto fragmentPrbs = [](unsigned budget, unsigned header, unsigned prb_bytes) {
      const auto available = std::min(budget, oran::kUlPacketBytes - radio);
      const auto overhead = header - radio;
      return (available > overhead ? available - overhead : 0) / prb_bytes;
    };
    for (const auto& format : datapath.supportedFormats(cfg)) {
      const unsigned header = (format.static_header ? oran::kPayloadBitsStatic : oran::kPayloadBitsDynamic) / 8;
      const unsigned bytes = ocudu::ofh::get_compressed_prb_size(format.compression).value();
      const unsigned prbs = fragmentPrbs(payload, header, bytes);
      check(prbs > 0 && header + prbs * bytes - vlan <= mtu, "maximum UL fragment fits the configured L2 MTU");
    }
    if (i == 4) {
      const unsigned prbs = cfg["carrier"]["n_rb"].as_int();
      const unsigned header = oran::kPayloadBitsDynamic / 8;
      const unsigned bytes = oran::compressedPrbBytes(cfg["compression"]["bitwidth"].as_int());
      const unsigned old_payload = mtu - (radio - oran::kL2HeaderBytes);
      check(prbs <= std::min(fragmentPrbs(old_payload, header, bytes), fragmentPrbs(payload, header, bytes)),
            "20 MHz BFP symbol occupies the same single UL frame under both limits");
    }
  }
}
