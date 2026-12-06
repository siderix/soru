// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Runtime facts come only from the M-plane activation snapshot.
#pragma once
#include <algorithm>
#include <cassert>
#include "json.hpp"
#include "oran_ofh.hpp"
#include "oran_contract.hpp"

namespace nrru {

inline std::vector<long> endpointEaxcs(const Json& activation, const std::string& prefix, bool active_only = false) {
  std::vector<long> ids;
  for (const auto& [name, endpoint] : activation["endpoints"].obj)
    if (name.compare(0, prefix.size(), prefix) == 0 && (!active_only || endpoint["active"].as_bool()))
      ids.push_back(endpoint["eaxc"].as_int());
  return ids;
}

inline const Json& endpointCompression(const Json& activation, const std::string& name) {
  return activation["endpoints"][name]["compression"];
}

struct IqFormat {
  ocudu::ofh::ru_compression_params compression;
  bool static_header;
  std::vector<ocudu::ofh::ru_compression_params> dynamic_formats{};
};
inline IqFormat iqFormat(const Json& compression) {
  const auto method = compression["method"].as_str();
  assert(method == "none" || method == "bfp");
  IqFormat result{{method == "none" ? ocudu::ofh::compression_type::none : ocudu::ofh::compression_type::BFP,
           static_cast<unsigned>(compression["bitwidth"].as_int())}, compression["static"].as_bool(), {}};
  if (compression.has("dynamic_formats")) {
    assert(!result.static_header);
    for (const auto& value : compression["dynamic_formats"].arr)
      result.dynamic_formats.push_back(iqFormat(value).compression);
  }
  return result;
}

// Hardware capabilities are generated from the nr_oru ABI. Software keeps
// its reference-codec capabilities independently of the compiled device.
inline std::vector<IqFormat> iqFormats(const Json&, bool hardware) {
  using ocudu::ofh::compression_type;
  std::vector<IqFormat> formats;
  if (hardware) {
    for (bool fixed : {true, false})
      for (const auto& f : oran::kIpCompressionFormats)
        formats.push_back({{ocudu::ofh::to_compression_type(f.method), f.width}, fixed, {}});
    return formats;
  }
  for (bool fixed : {true, false}) {
    for (auto method : {compression_type::none, compression_type::BFP}) {
      const unsigned widths = method == compression_type::none ? 1u << 16 : (1u << 9 | 1u << 12 | 1u << 14);
      for (unsigned width = 1; width <= 16; ++width)
        if (widths >> width & 1) formats.push_back({{method, width}, fixed});
    }
  }
  return formats;
}
inline bool supportsFormat(const std::vector<IqFormat>& formats, IqFormat requested) {
  return std::any_of(formats.begin(), formats.end(), [&](const auto& f) {
    return f.compression.type == requested.compression.type &&
           f.compression.data_width == requested.compression.data_width && f.static_header == requested.static_header;
  });
}
inline bool permitsFormat(const IqFormat& endpoint, IqFormat requested) {
  return endpoint.dynamic_formats.empty() || std::any_of(endpoint.dynamic_formats.begin(), endpoint.dynamic_formats.end(),
      [&](const auto& f) { return f.type == requested.compression.type && f.data_width == requested.compression.data_width; });
}
inline uint32_t dynamicFormatMask(const IqFormat& endpoint) {
  uint32_t mask = 0;
  for (const auto& selected : endpoint.dynamic_formats) {
    const auto found = std::find_if(std::begin(oran::kIpCompressionFormats), std::end(oran::kIpCompressionFormats),
        [&](const auto& f) { return f.method == uint32_t(selected.type) && f.width == selected.data_width; });
    assert(found != std::end(oran::kIpCompressionFormats));
    mask |= found->mask;
  }
  return mask;  // MP v22: an empty list allows all; the fabric encodes it as zero.
}
inline void assertEndpointFormats(const std::vector<IqFormat>& formats, const Json& activation) {
  for (const auto& [name, endpoint] : activation["endpoints"].obj) {
    const auto configured = iqFormat(endpoint["compression"]);
    assert(supportsFormat(formats, configured));
    for (const auto& selected : configured.dynamic_formats)
      assert(supportsFormat(formats, {selected, false, {}}));
  }
}
}  // namespace nrru
