// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Integer PRB adapters to the pinned OCUDU IQ codecs. No BF16 conversion.
#pragma once
#include <algorithm>
#include <cassert>
#include "oran_ofh.hpp"
#include "ofh/compression/iq_compression_bfp_impl.h"
#include "ofh/compression/iq_compression_none_impl.h"

namespace nrru {

using PrbSamples = std::array<int16_t, kSamplesPerPrb>;

// CUS 8.1.3.2.1/3: every format uses the same int16 full-scale range. BFP's
// exponent restores that scale, so a dynamic UL width needs no gain table.
inline void compressPrb(ocudu::span<uint8_t> out, const PrbSamples& samples,
                        ocudu::ofh::ru_compression_params format) {
  if (format.type == ocudu::ofh::compression_type::none)
    ocudu::ofh::iq_compression_none_impl::compress_prb_generic(out, samples, format.data_width);
  else {
    assert(format.type == ocudu::ofh::compression_type::BFP);
    ocudu::ofh::iq_compression_bfp_impl::compress_prb_generic(out, samples, format.data_width);
  }
}

inline PrbSamples decompressPrb(Reader& r, ocudu::ofh::ru_compression_params format) {
  PrbSamples out{};
  const size_t bytes = ocudu::ofh::get_compressed_prb_size(format).value();
  if (!r.ok || r.remaining() < bytes) { r.ok = false; return out; }
  if (format.type == ocudu::ofh::compression_type::none)
    ocudu::ofh::iq_compression_none_impl::decompress_prb_generic(out, {r.here(), bytes}, format.data_width);
  else {
    assert(format.type == ocudu::ofh::compression_type::BFP);
    // CUS 8.3.3.15: BFP exponent is four bits; avoid an invalid shift.
    if (r.here()[0] > 15) { r.ok = false; return out; }
    std::array<int32_t, kSamplesPerPrb> expanded;
    ocudu::ofh::iq_compression_bfp_impl::decompress_prb_generic(
        expanded, {r.here(), bytes}, format.data_width);
    std::copy(expanded.begin(), expanded.end(), out.begin());
  }
  r.skip(bytes);
  return out;
}

inline void bfpCompressPrb(const PrbSamples& samples, uint8_t width,
                           std::vector<uint8_t>& out) {
  const size_t offset = out.size();
  out.resize(offset + compressedPrbBytes(width));
  compressPrb({out.data() + offset, out.size() - offset}, samples,
              {ocudu::ofh::compression_type::BFP, width});
}

inline PrbSamples bfpDecompressPrb(Reader& r, uint8_t width) {
  return decompressPrb(r, {ocudu::ofh::compression_type::BFP, width});
}

}  // namespace nrru
