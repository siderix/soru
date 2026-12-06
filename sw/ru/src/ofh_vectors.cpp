// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Turn a fronthaul capture into the fabric U-plane engine's test vectors.
//
// The capture comes from `ru_daemon --record`, so every octet is one a live
// OCUDU DU put on the wire. The oracle is the software session's own decode
// path (`parseUplane` with the session's decoder, over the pinned OCUDU BFP
// codec), which is exactly what the fabric engine now replaces. Nothing here
// re-implements a codec.
//
// Outputs, all derived from one capture:
//   golden/ofh_bfp.vectors     one compressed PRB and its resource elements,
//                              for the Siderix codec kernels' native check
//   golden/ofh_uplane.stimulus the frames the Xsim bench replays
//   golden/ofh_uplane.grants   the grant records the daemon would have written
//   golden/ofh_uplane.expected the symbol buffers the engine must assemble
//   golden/ofh_uplane.control  the control frames that must reach the PS queue
//   golden/ofh_uplane.ul_*     the reverse direction: an uplink grant, the
//                              symbol a demodulator hands the engine, and the
//                              frame the session's serializer builds from it
#include <cinttypes>
#include <cstdio>
#include <cstring>
#include <fstream>
#include <map>
#include <set>
#include <sstream>
#include <string>
#include <vector>

#include "fabric_uplane.hpp"
#include "../test/recording_records.hpp"
#include "../test/reference_packets.hpp"

using namespace nrru;

namespace {

struct Capture {
  std::vector<uint8_t> bytes;
  size_t offset = 12;
  explicit Capture(const std::string& path) {
    std::ifstream file(path, std::ios::binary);
    if (!file) throw std::runtime_error("cannot read the capture " + path);
    bytes.assign(std::istreambuf_iterator<char>(file), std::istreambuf_iterator<char>());
    if (bytes.size() < 12 || std::memcmp(bytes.data(), "SIDERIX-OFH1", 12))
      throw std::runtime_error(path + " is not a ru_daemon frame capture");
  }
  // One recorded frame, or an empty span at the end of the capture.
  bool next(const uint8_t*& frame, uint32_t& length, uint64_t& gps_ns) {
    if (offset + 12 > bytes.size()) return false;
    std::memcpy(&length, bytes.data() + offset, 4);
    std::memcpy(&gps_ns, bytes.data() + offset + 4, 8);
    offset += 12;
    if (offset + length > bytes.size()) return false;
    frame = bytes.data() + offset;
    offset += length;
    return true;
  }
};

Json loadJson(const std::string& path, const std::string& format = {}) {
  std::ifstream f(path);
  if (!f) throw std::runtime_error("cannot open " + path);
  std::stringstream ss;
  ss << f.rdbuf();
  Json json = JsonParser::parse(ss.str());
  if (!format.empty() && json["format"].as_str() != format)
    throw std::runtime_error(path + " is not a " + format + " file");
  return json;
}

// The engine's stimulus and record files are 32-bit hex words, one per line,
// so a simulator reads them with $readmemh and a host tool with strtoul.
struct Words {
  std::FILE* file;
  explicit Words(const std::string& path) : file(std::fopen(path.c_str(), "w")) {
    if (!file) throw std::runtime_error("cannot write " + path);
  }
  ~Words() {
    std::fprintf(file, "ffffffff\n");
    std::fclose(file);
  }
  void operator()(uint32_t word) { std::fprintf(file, "%08x\n", word); }
  void frame(ocudu::span<const uint8_t> bytes) {
    (*this)(bytes.size());
    for (size_t i = 0; i < bytes.size(); i += 4) {
      uint32_t word = 0;
      for (size_t j = 0; j < std::min(size_t(4), bytes.size() - i); ++j)
        word |= uint32_t(bytes[i + j]) << (8 * j);
      (*this)(word);
    }
  }
};

// A sustained fabric-service scenario uses the same grant writer, symbol
// timing and pinned wire serializer as deployment. This models ready low-PHY
// results one complete OFDM symbol after antenna time; it does not certify
// RFDC or transform latency. Repeated TDD periods wrap both grant and data rings.
int serviceBurst(const Json& cfg, const Json& activation, const Json& deployment, FabricUplaneDatapath& datapath,
                 const RecordingRecords& records, const std::string& golden,
                 unsigned periods, bool downlink, unsigned dl_prb_budget) {
  assert(periods > 0 && periods <= 16);
  // The board-ABI gate needs the same DU control serializer, not a hand-built header.
  Words control(golden + "/ofh_uplane.control_frames");
  Words output(golden + (downlink ? "/ofh_uplane.downlink" : "/ofh_uplane.burst"));
  const unsigned hz = kFabricClockHz, n_rb = cfg["carrier"]["n_rb"].as_int();
  const unsigned scs = cfg["carrier"]["scs_khz"].as_int(), slots_per_ms = scs / 15;
  const auto pattern = cfg["tdd"]["slot_pattern"].as_str();
  const unsigned special = cfg["tdd"][downlink ? "special_slot_dl_symbols" : "special_slot_ul_symbols"].as_int();
  const Timing timing(scs, uplinkAdvanceNs(activation));
  const L2Config l2{parseMac((downlink ? activation["du_mac"] : deployment["port_mac"]).as_str()),
                    parseMac((downlink ? deployment["port_mac"] : activation["du_mac"]).as_str()),
                    uint16_t(activation["vlan"].as_int()),
                    uint16_t(activation["vlan"].as_int())};
  auto cc = [](int64_t ns) { return uint32_t(oran::timeOffsetClocks(ns)); };
  output(hz);
  output(cc(deployment["windows_us"]["ta3_min"].as_int() * 1000));
  output(cc(deployment["windows_us"]["ta3_max"].as_int() * 1000));
  output(cc(300'000));  // grant arrival within the configured C-plane window
  const auto ports = endpointEaxcs(activation, downlink ? "tx" : "rx");
  const auto prach = endpointEaxcs(activation, "prach");
  std::map<uint16_t, uint8_t> sequence;
  unsigned symbols = 0, frames = 0;
  auto emit = [&](SlotSymbol symbol, bool is_prach, uint16_t eaxc, int64_t duration_ns) {
    const auto direction = downlink ? Direction::downlink : Direction::uplink;
    const int64_t antenna_ns = timing.airTimeNs(symbol, direction);
    CplaneMessage grant;
    grant.dir = direction;
    grant.ud_comp_hdr = (cfg["compression"]["bitwidth"].as_int() % 16) << 4 | oran::kCompressionBfp;
    grant.slot = symbol;
    grant.nof_prb = is_prach ? kPrachSubcarriers / 12 : n_rb;
    if (is_prach) {
      grant.section_type = SectionType::type3;
      grant.filter_index = uint8_t(ocudu::ofh::to_underlying(
          ocudu::ofh::filter_index_type::ul_prach_preamble_short));
      const unsigned fft = cfg["prach"]["fft_size"].as_int();
      unsigned exponent = 0;
      while ((1u << exponent) != fft) ++exponent;
      grant.fft_size = static_cast<ocudu::ofh::cplane_fft_size>(exponent);
      for (auto candidate : {ocudu::ofh::cplane_scs::kHz15, ocudu::ofh::cplane_scs::kHz30,
                             ocudu::ofh::cplane_scs::kHz60, ocudu::ofh::cplane_scs::kHz120})
        if (prachScsHz(candidate) * fft == unsigned(cfg["carrier"]["sample_rate_hz"].as_int()))
          grant.scs = candidate;
    }
    if (downlink && symbol.symbol == 0) {
      ocudu::ofh::cplane_section_type1_parameters cp{};
      cp.radio_hdr.direction = direction;
      cp.radio_hdr.slot = ocudu::slot_point(cfg["carrier"]["numerology"].as_int(),
                                         symbol.sfn, symbol.subframe, symbol.slot_in_subframe);
      cp.section_fields.common_fields.nof_prb = n_rb;
      cp.section_fields.common_fields.re_mask = 0xfff;
      const auto slot = symbol.subframe * slots_per_ms + symbol.slot_in_subframe;
      cp.section_fields.common_fields.nof_symbols = pattern[slot % pattern.size()] == 'D' ? 14 : special;
      cp.compr_params = {ocudu::ofh::compression_type::BFP, unsigned(cfg["compression"]["bitwidth"].as_int())};
      auto wire = buildL2(l2, l2.vlan_cp, referenceCplane(cp, eaxc));
      wire.resize(std::max(size_t(60), wire.size()), 0); // Ethernet padding, no FCS.
      control.frame(wire);
    }
    const auto scheduled = datapath.schedule(eaxc, grant, symbol, antenna_ns);
    assert(scheduled == Scheduled::owned);
    (void)scheduled;
    const auto& record = records.sent.back();
    UplaneMessage message;
    message.dir = direction; message.slot = symbol;
    message.scs = ocudu::to_subcarrier_spacing(std::to_string(scs));
    message.compr_width = endpointCompression(activation, downlink ? "tx0" : is_prach ? "prach0" : "rx0")["bitwidth"].as_int();
    message.filter_index = grant.filter_index;
    message.prbs.resize(grant.nof_prb);
    for (unsigned prb = 0; prb != grant.nof_prb; ++prb) {
      auto& samples = message.prbs[prb];
      for (unsigned component = 0; component != oran::kPrbSamples; ++component)
        samples[component] = int16_t(int((symbols * 1237 + prb * 997 + component * 257) % 65536) - 32768);
    }
    ++symbols;
    const auto decoder = downlink ? uplaneDecoder(message.scs, n_rb, false, message.compr_width) : nullptr;
    auto emit_frame = [&](ocudu::span<const PrbSamples> prbs) {
      std::vector<uint8_t> ecpri;
      buildUplane(ecpri, eaxc, sequence[eaxc]++, message, prbs);
      const auto wire = buildL2(l2, l2.vlan_up, ecpri);
      std::vector<UplaneMessage> decoded;
      if (downlink) {
        // Judge the lossy BFP round trip against the pinned decoder.
        Reader body{ecpri.data(), ecpri.size()};
        const auto header = readEcpri(body);
        assert(header);
        (void)header;
        decoded = parseUplane(body, *decoder, direction).value();
        prbs = decoded.front().prbs;
      }
      // Epoch is exactly one second (SFN 100); frame coordinates stay native.
      output(cc(antenna_ns - 1'000'000'000));
      output(cc(antenna_ns + (downlink ? -200'000 : duration_ns) - 1'000'000'000));
      for (uint32_t word : record) output(word);
      output(prbs.size() * 12);
      for (const auto& samples : prbs)
        for (unsigned re = 0; re != 12; ++re)
          output(uint32_t(uint16_t(samples[2 * re])) | uint32_t(uint16_t(samples[2 * re + 1])) << 16);
      assert(downlink || wire.size() % 4 == 0);
      output.frame(wire);
      ++frames;
    };
    if (downlink) {
      const ocudu::ofh::ru_compression_params compression{message.compr_method, message.compr_width};
      ocudu::ofh::ofh_uplane_fragment_size_calculator fragments(0, grant.nof_prb, compression);
      bool last = false;
      while (!last) {
        unsigned start, count;
        last = fragments.calculate_fragment_size(start, count, dl_prb_budget);
        if (count == 0) throw std::runtime_error("deployment MTU cannot fit one downlink PRB");
        message.start_prb = start;
        emit_frame(ocudu::span<const PrbSamples>(message.prbs).subspan(start, count));
      }
    } else {
      emit_frame(message.prbs);
    }
  };
  for (unsigned period = 0; period != periods; ++period) {
    bool first = true;
    for (unsigned slot = 0; slot != pattern.size(); ++slot) {
      const unsigned count = pattern[slot] == (downlink ? 'D' : 'U') ? 14 : pattern[slot] == 'S' ? special : 0;
      // One initial period leaves time to arm and deliver the first DL symbol.
      const unsigned absolute = (period + unsigned(downlink)) * pattern.size() + slot;
      const unsigned first_symbol = downlink ? 0 : 14 - count;
      for (unsigned sym = first_symbol; sym != first_symbol + count; ++sym) {
        SlotSymbol symbol{uint16_t(100 + absolute / (10 * slots_per_ms)),
                          uint8_t(absolute / slots_per_ms % 10),
                          uint8_t(absolute % slots_per_ms), uint8_t(sym)};
        auto next = symbol;
        if (++next.symbol == 14) {
          next.symbol = 0;
          if (++next.slot_in_subframe == slots_per_ms) {
            next.slot_in_subframe = 0;
            if (++next.subframe == 10) { next.subframe = 0; ++next.sfn; }
          }
        }
        const auto duration = timing.symbolTimeNs(next) - timing.symbolTimeNs(symbol);
        for (auto eaxc : ports) emit(symbol, false, eaxc, duration);
        if (first && !downlink) for (auto eaxc : prach) emit(symbol, true, eaxc, duration);
        first = false;
      }
    }
  }
  std::printf("ofh_vectors: %u %s frames over %u TDD periods\n", frames,
              downlink ? "downlink" : "uplink/PRACH", periods);
  return 0;
}

}  // namespace

// Diagnose recorded arrival stamps with the daemon's own symbol/window owners.
// This is offline attribution, not a second admission path or timing policy.
int timingCapture(const std::string& source, const Json& cfg, const Json& deployment,
                  const Json& activation, const std::string& output) {
  Capture capture(source);
  Timing timing(cfg["carrier"]["scs_khz"].as_int(), uplinkAdvanceNs(activation));
  const auto windows = ruWindows(deployment);
  std::FILE* trace = std::fopen((output + "/ofh_timing.csv").c_str(), "w");
  assert(trace);
  std::fprintf(trace, "index,gps_ns,unix_ns,eaxc,plane,nominal_ns,nominal_symbol,lead_ns,position,min_lead_ns,max_lead_ns\n");
  const uint8_t* frame;
  uint32_t length;
  uint64_t arrival;
  unsigned index = 0;
  while (capture.next(frame, length, arrival)) {
    Reader body{frame, length};
    body.skip(oran::kL2HeaderBytes);
    const auto ecpri = readEcpri(body);
    assert(ecpri);
    SlotSymbol symbol;
    Direction direction = Direction::downlink;
    const TimeWindow* window = &windows.up_dl;
    const char* plane = "up_dl";
    std::optional<Timing> prach_timing;
    uint16_t eaxc;
    if (auto* control = std::get_if<ocudu::ecpri::realtime_control_parameters>(&ecpri->type_params)) {
      eaxc = control->rtc_id;
      std::optional<CplaneMessage> header;
      const auto sections = parseCplane(body, &header);
      assert(sections && header);
      symbol = header->slot;
      direction = header->dir;
      if (direction == Direction::uplink) { window = &windows.cp_ul; plane = "cp_ul"; }
      else { window = &windows.cp_dl; plane = "cp_dl"; }
      if (header->section_type == SectionType::type3)
        prach_timing = timing.atScs(std::max(15U, prachScsHz(header->scs) / 1000));
    } else {
      eaxc = std::get<ocudu::ecpri::iq_data_parameters>(ecpri->type_params).pc_id;
      const auto header = readRadioAppHeader(body);
      assert(body.ok && header.dir == Direction::downlink);
      symbol = header.slot;
    }
    const auto& reference = prach_timing ? *prach_timing : timing;
    assert(reference.valid(symbol));
    const int64_t air = reference.resolve(symbol, direction, arrival);
    const int64_t nominal = air + (direction == Direction::uplink ? uplinkAdvanceNs(activation) : 0);
    const auto position = window->classify(int64_t(arrival) - air);
    std::fprintf(trace, "%u,%llu,%llu,%u,%s,%lld,%lld,%lld,%s,%lld,%lld\n", index++, (unsigned long long)arrival,
        (unsigned long long)(arrival + SystemRadioClock::kUnixToGpsSeconds * 1'000'000'000),
        eaxc, plane, (long long)nominal, (long long)reference.symbolIndex(nominal), (long long)(air - int64_t(arrival)),
        position == WindowPosition::early ? "early" : position == WindowPosition::late ? "late" : "on_time",
        (long long)-window->end_ns, (long long)-window->begin_ns);
  }
  std::fclose(trace);
  std::printf("ofh_vectors: %u recorded frames classified with the deployment windows\n", index);
  return 0;
}

int main(int argc, char** argv) try {
  if (argc < 7 || argc > 8) {
    std::fprintf(stderr,
                 "usage: ofh_vectors <capture> <ru_config.json> <ru_deployment.json> <activation.json> <golden dir>"
                 " (--timing | <oru_hardware.json or radio_build.json> [symbols|periods])\n");
    return 2;
  }
  const std::string capture_path = argv[1], golden = argv[5];
  const Json cfg = loadJson(argv[2], "siderix-nr-carrier-v1");
  const Json deployment = loadJson(argv[3], "siderix-nr-ru-deployment-v5");
  const Json activation = loadJson(argv[4], "siderix-nr-ru-activation-v1");
  if (argc == 7 && std::string(argv[6]) == "--timing")
    return timingCapture(capture_path, cfg, deployment, activation, golden);
  const Json hardware = loadJson(argv[6]);
  const auto& format = hardware["format"].as_str();
  const bool build_record = format == "siderix-nr-oru-radio-build-v2";
  if (format != "siderix-nr-oru-hardware-v3" && !build_record)
    throw std::runtime_error("expected oru_hardware.json or radio_build.json");
  const unsigned wanted_symbols = argc == 8 ? unsigned(std::stoul(argv[7])) : 8;

  const unsigned n_rb = cfg["carrier"]["n_rb"].as_int();

  // The fabric engine's own grant writer, with its registers captured instead
  // of mapped: the records below are the octets the daemon writes.
  RecordingRecords records;
  SystemRadioClock unpaced;  // vector capture schedules directly; nothing reads it
  FabricUplaneDatapath datapath(cfg, activation, deployment, hardware, records, unpaced);
  datapath.arm(activation, deployment);
  {
    // Fixed-stride commands are exactly what the record FIFO committed.
    Words commands(golden + "/ofh_uplane.commands");
    for (const auto& record : records.sent)
      for (uint32_t word : record) commands(word);

  }

  // Export the production writer's normalized configuration without a capture.
  if (capture_path == "--configuration") return 0;

  if (capture_path == "--uplink-burst" || capture_path == "--downlink-burst") {
    const bool downlink = capture_path == "--downlink-burst";
    unsigned budget = 0;
    if (downlink) {
      if (!build_record)
        throw std::runtime_error("downlink bursts require the radio build's frame budget");
      const auto mtu = deployment["fronthaul"]["mtu"].as_int();
      const auto payload = hardware["dl_prb_payload_bytes"].as_int();
      if (hardware["rated_l2_mtu"].as_int() != mtu || payload <= 0
          || payload + oran::kDuDlPrbOverheadBytes != mtu)
        throw std::runtime_error("radio build's downlink frame budget differs from deployment");
      budget = unsigned(payload);
    }
    return serviceBurst(cfg, activation, deployment, datapath, records, golden,
                        argc == 8 ? wanted_symbols : 16, downlink, budget);
  }

  const unsigned width = endpointCompression(activation, "tx0")["bitwidth"].as_int();
  auto decoder = uplaneDecoder(
      ocudu::to_subcarrier_spacing(std::to_string(cfg["carrier"]["scs_khz"].as_int())), n_rb,
      endpointCompression(activation, "tx0")["static"].as_bool(), width);

  Capture capture(capture_path);
  Words stimulus(golden + "/ofh_uplane.stimulus");
  Words grants(golden + "/ofh_uplane.dl_records");
  Words expected(golden + "/ofh_uplane.expected");
  std::FILE* bfp = std::fopen((golden + "/ofh_bfp.vectors").c_str(), "w");
  if (!bfp) throw std::runtime_error("cannot write the BFP vectors");
  std::fprintf(bfp, "# One compressed PRB and its resource elements, from a live OCUDU DU.\n");
  std::fprintf(bfp, "# width %u, %u octets per PRB. Fields: octets, then %u components.\n",
               width, oran::compressedPrbBytes(width), oran::kPrbSamples);

  std::map<SymbolKey, CplaneMessage> dl_grants;
  Timing timing(cfg["carrier"]["scs_khz"].as_int(), uplinkAdvanceNs(activation));
  std::set<uint16_t> dl_ports;
  for (auto port : endpointEaxcs(activation, "tx")) dl_ports.insert(uint16_t(port));
  unsigned emitted = 0, blocks = 0, control_frames = 0;
  std::map<uint16_t, unsigned> taken;
  // The reverse direction replays these symbols: the same live resource
  // elements, offered to an uplink endpoint as a demodulator's result.
  struct Captured {
    UplaneMessage message;
    std::vector<PrbSamples> grid;
    int64_t antenna_ns;
  };
  std::vector<Captured> selected;
  const uint8_t* frame;
  uint32_t length;
  uint64_t gps_ns;
  // The frame the fabric MAC delivers: octet 4k in bits 7:0 of word k.
  auto replay = [&](const uint8_t* octets, uint32_t bytes) {
    stimulus(bytes);
    for (uint32_t offset = 0; offset < bytes; offset += 4) {
      uint32_t word = 0;
      for (unsigned octet = 0; octet < 4 && offset + octet < bytes; ++octet)
        word |= uint32_t(octets[offset + octet]) << (8 * octet);
      stimulus(word);
    }
  };
  Words control(golden + "/ofh_uplane.control");
  while (emitted < wanted_symbols && capture.next(frame, length, gps_ns)) {
    Reader l2{frame, length};
    l2.skip(oran::kL2HeaderBytes);
    Reader body{l2.here(), l2.remaining()};
    auto header = readEcpri(body);
    if (!header) continue;
    if (auto* rt = std::get_if<ocudu::ecpri::realtime_control_parameters>(&header->type_params)) {
      auto message = parseCplane(body);
      if (!message || message->empty()) continue;
      if (message->size() != 1) throw std::runtime_error("current fabric vectors require one C-plane section");
      for (unsigned k = 0; message->front().dir == Direction::downlink && k < message->front().nof_symbols; ++k) {
        SlotSymbol symbol = message->front().slot;
        symbol.symbol = static_cast<uint8_t>(symbol.symbol + k);
        dl_grants[symbolKey(rt->rtc_id, symbol)] = message->front();
      }
      // A control frame must reach the PS queue unchanged, so it is both
      // stimulus and its own expected output.
      if (control_frames < wanted_symbols) {
        replay(frame, length);
        control(length | oran::kRxCplane);
        for (unsigned word = 1; word < oran::kRxRecordWords; ++word) control(0);
        for (uint32_t offset = 0; offset < length; offset += 4)
          control(uint32_t(frame[offset]) | uint32_t(frame[offset + 1]) << 8 |
                  uint32_t(frame[offset + 2]) << 16 | uint32_t(frame[offset + 3]) << 24);
        ++control_frames;
      }
      continue;
    }
    const auto& iq = std::get<ocudu::ecpri::iq_data_parameters>(header->type_params);
    if (!dl_ports.count(iq.pc_id)) continue;
    auto message = parseUplane(body, *decoder, Direction::downlink);
    if (!message) continue;
    if (message->size() != 1) throw std::runtime_error("current fabric vectors require one U-plane section");
    const auto grant = dl_grants.find(symbolKey(iq.pc_id, message->front().slot));
    if (grant == dl_grants.end()) continue;
    // Prefer symbols the DU actually modulated: an idle slot's blocks are all
    // zero and would not exercise the codec at all.
    unsigned occupied = 0;
    for (const auto& prb : message->front().prbs)
      for (auto value : prb) occupied += value != 0;
    if (occupied * 4 < message->front().prbs.size() * oran::kPrbSamples) continue;
    // Spread the selection over the eAxCs, so every endpoint of the engine
    // and every decompression kernel behind it is exercised.
    if (++taken[iq.pc_id] > wanted_symbols / dl_ports.size()) continue;

    replay(frame, length);

    // The record the daemon writes for this symbol, from the engine's own
    // writer, and the symbol the engine must assemble from the frame.
    const auto antenna_time = timing.resolve(message->front().slot, Direction::downlink, gps_ns);
    if (datapath.schedule(iq.pc_id, grant->second, message->front().slot, antenna_time) != Scheduled::owned)
      throw std::runtime_error("the fabric datapath refused a captured grant");
    const auto& record = records.sent.back();
    const unsigned endpoint = recordField(record, oran::kIpGrantEndpoint);
    for (uint32_t word : record) grants(word);

    expected(endpoint);
    expected(n_rb * ocudu::NOF_SUBCARRIERS_PER_RB);
    std::vector<PrbSamples> grid(n_rb);
    for (unsigned prb = 0; prb != message->front().prbs.size(); ++prb)
      grid[message->front().start_prb + prb] = message->front().prbs[prb];
    for (const auto& prb : grid)
      for (unsigned re = 0; re != ocudu::NOF_SUBCARRIERS_PER_RB; ++re)
        expected(uint32_t(uint16_t(prb[2 * re])) |
                 uint32_t(uint16_t(prb[2 * re + 1])) << 16);
    selected.push_back({message->front(), std::move(grid), antenna_time});

    // The compressed octets of every block in this frame, beside the
    // components the pinned codec recovers from them.
    Reader payload{frame + oran::kPayloadBitsDynamic / 8,
                   length - oran::kPayloadBitsDynamic / 8};
    for (unsigned prb = 0; prb != message->front().prbs.size(); ++prb) {
      const uint8_t* octets = payload.here();
      auto samples = bfpDecompressPrb(payload, width);
      for (unsigned octet = 0; octet != oran::compressedPrbBytes(width); ++octet)
        std::fprintf(bfp, "%02x", octets[octet]);
      for (auto value : samples) std::fprintf(bfp, " %d", int(value));
      std::fprintf(bfp, "\n");
      ++blocks;
    }
    ++emitted;
  }
  if (emitted != wanted_symbols)
    throw std::runtime_error("the capture holds fewer granted downlink symbols than requested");
  std::fclose(bfp);

  // ---- the reverse direction ----------------------------------------------
  // An uplink grant, the symbol the demodulator writes into the engine's
  // capture buffer, and the frame the engine must put on the wire for it. The
  // oracle is the session's own serializer over the pinned compressor, so this
  // pins the framer's header, its sequence identifier and its payload order
  // against the same reference the DU decodes with.
  Words ul_grants(golden + "/ofh_uplane.ul_records");
  Words ul_elements(golden + "/ofh_uplane.ul_elements");
  Words ul_expected(golden + "/ofh_uplane.ul_expected");
  const L2Config l2{parseMac(deployment["port_mac"].as_str()),
                    parseMac(activation["du_mac"].as_str()),
                    uint16_t(activation["vlan"].as_int()),
                    uint16_t(activation["vlan"].as_int())};
  std::vector<uint16_t> ul_ports, prach_ports;
  for (auto port : endpointEaxcs(activation, "rx")) ul_ports.push_back(uint16_t(port));
  for (auto port : endpointEaxcs(activation, "prach")) prach_ports.push_back(uint16_t(port));
  std::map<uint16_t, uint8_t> tx_seq;
  unsigned uplink_frames = 0;
  // A PRACH section names the transform the RU ran, which for this carrier is
  // the carrier's own: the datapath refuses anything else.
  const unsigned fft = cfg["prach"]["fft_size"].as_int();
  unsigned exponent = 0;
  while ((1u << exponent) != fft) ++exponent;
  const auto prach_fft = static_cast<ocudu::ofh::cplane_fft_size>(exponent);
  auto prach_scs = ocudu::ofh::cplane_scs::kHz30;
  for (auto candidate : {ocudu::ofh::cplane_scs::kHz15, ocudu::ofh::cplane_scs::kHz30,
                         ocudu::ofh::cplane_scs::kHz60, ocudu::ofh::cplane_scs::kHz120})
    if (prachScsHz(candidate) * fft == unsigned(cfg["carrier"]["sample_rate_hz"].as_int()))
      prach_scs = candidate;
  // One symbol per endpoint, uplink first and then PRACH, so every transmit
  // endpoint of the engine frames at least one message.
  const unsigned lanes = ul_ports.size() + prach_ports.size();
  for (unsigned index = 0; index != selected.size(); ++index) {
    const auto& symbol = selected[index];
    const bool prach = index % lanes >= ul_ports.size();
    const uint16_t eaxc = prach ? prach_ports[index % lanes - ul_ports.size()]
                                : ul_ports[index % lanes];
    CplaneMessage grant;
    grant.dir = Direction::uplink;
    grant.ud_comp_hdr = (cfg["compression"]["bitwidth"].as_int() % 16) << 4 | oran::kCompressionBfp;
    grant.slot = symbol.message.slot;
    grant.section_id = symbol.message.section_id;
    grant.filter_index = symbol.message.filter_index;
    // OCUDU's own C-plane builder writes `prb_start = 0` for every section it
    // sends, so a PRACH section starts at the first PRB of its own window and
    // the engine's zero-based buffer read is that same PRB.
    grant.start_prb = symbol.message.start_prb;
    grant.nof_prb = uint16_t(symbol.message.prbs.size());
    if (prach) {
      grant.section_type = SectionType::type3;
      grant.filter_index = uint8_t(ocudu::ofh::to_underlying(
          ocudu::ofh::filter_index_type::ul_prach_preamble_short));
      grant.fft_size = prach_fft;
      grant.scs = prach_scs;
      grant.start_prb = 0;
      grant.nof_prb = uint16_t(kPrachSubcarriers / ocudu::NOF_SUBCARRIERS_PER_RB);
    }
    if (datapath.schedule(eaxc, grant, symbol.message.slot, symbol.antenna_ns) != Scheduled::owned)
      throw std::runtime_error("the fabric datapath refused an uplink grant");
    const auto& record = records.sent.back();
    const unsigned endpoint = recordField(record, oran::kIpGrantEndpoint);
    for (uint32_t word : record) ul_grants(word);

    // The demodulator writes the whole symbol and the PRACH kernel its own
    // window; the framer sends the granted section out of either.
    const unsigned elements = prach ? kPrachSubcarriers
                                    : n_rb * ocudu::NOF_SUBCARRIERS_PER_RB;
    ul_elements(endpoint);
    ul_elements(elements);
    for (unsigned element = 0; element != elements; ++element) {
      const auto& prb = symbol.grid[element / ocudu::NOF_SUBCARRIERS_PER_RB];
      const unsigned re = element % ocudu::NOF_SUBCARRIERS_PER_RB;
      ul_elements(uint32_t(uint16_t(prb[2 * re])) | uint32_t(uint16_t(prb[2 * re + 1])) << 16);
    }

    UplaneMessage out = symbol.message;
    out.dir = Direction::uplink;
    out.filter_index = grant.filter_index;
    out.compr_width = uint8_t(endpointCompression(activation, prach ? "prach0" : "rx0")["bitwidth"].as_int());
    out.static_compression = false;
    if (prach) {
      out.start_prb = 0;
      out.prbs.assign(symbol.grid.begin(), symbol.grid.begin() + grant.nof_prb);
    }
    std::vector<uint8_t> ecpri;
    buildUplane(ecpri, eaxc, tx_seq[eaxc]++, out);
    const auto wire = buildL2(l2, l2.vlan_up, ecpri);
    if (wire.size() % 4) throw std::runtime_error("an uplink frame is not a whole number of words");
    ul_expected(uint32_t(wire.size()));
    for (size_t offset = 0; offset != wire.size(); offset += 4)
      ul_expected(uint32_t(wire[offset]) | uint32_t(wire[offset + 1]) << 8 |
                  uint32_t(wire[offset + 2]) << 16 | uint32_t(wire[offset + 3]) << 24);
    ++uplink_frames;
  }

  std::printf("ofh_vectors: %u downlink symbols, %u compressed blocks, %u control frames,"
              " %u uplink frames from %s\n",
              emitted, blocks, control_frames, uplink_frames, capture_path.c_str());
  return 0;
} catch (const std::exception& error) {
  std::fprintf(stderr, "ofh_vectors: %s\n", error.what());
  return 1;
}
