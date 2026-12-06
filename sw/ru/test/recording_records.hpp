// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// PG080 register model for the production writer and DU vector capture.
#pragma once
#include <deque>
#include <vector>
#include "record_fifo.hpp"
#include "check.hpp"

namespace nrru {
struct RecordingRecords final : RecordFifo {
  std::vector<OruRecord> sent;
  std::deque<OruRecord> status;
  unsigned vacancy = 512, errors = 0, length = sizeof(OruRecord), word = 0;
  OruRecord staging{};
  bool occupied = false;
  uint64_t counter_value = 0;
  uint32_t read(unsigned offset) override {
    if (offset == 0) return errors;
    if (offset == 0x0c) return vacancy;
    if (offset == 0x1c) { occupied = !status.empty(); return status.size() * oran::kIpRecordWords; }
    if (offset == 0x24) { ::check(occupied && word == 0, "occupancy precedes receive length"); return length; }
    ::check(offset == 0x20 && occupied, "FIFO receive data transaction");
    const auto value = status.front()[word++];
    if (word == oran::kIpRecordWords) { word = 0; occupied = false; status.pop_front(); }
    return value;
  }
  void write(unsigned offset, uint32_t value) override {
    if (offset == 0x10) {
      ::check(tx_words < staging.size(), "no TX data beyond one record");
      staging[tx_words++] = value;
      return;
    }
    ::check(offset == 0x14 && value == sizeof(OruRecord) && tx_words == oran::kIpRecordWords,
          "length commits exactly eight words");
    tx_words = 0;
    sent.push_back(staging);
    const auto kind = recordField(staging, oran::kIpRecordKind);
    if (kind < oran::kIpCommandAddresses) return;
    if (kind == oran::kIpCommandControl && recordField(staging, oran::kIpControlSnapshot)) {
      for (unsigned row = 0; row != 7; ++row)
        for (unsigned id = 0; id != std::size(oran::kIpCounterNames); ++id) {
          OruRecord counter{};
          recordField(counter, oran::kIpRecordKind, oran::kIpStatusCounter);
          recordField(counter, oran::kIpCounterEndpoint, row == 6 ? oran::kIpGlobalEndpoint : row);
          recordField(counter, oran::kIpCounterCounterId, id);
          recordField(counter, oran::kIpCounterValueLow, uint32_t(counter_value));
          recordField(counter, oran::kIpCounterValueHigh, counter_value >> 32);
          status.push_back(counter);
        }
    }
    OruRecord ack{};
    recordField(ack, oran::kIpRecordKind, oran::kIpStatusConfigAck);
    recordField(ack, oran::kIpConfigAckConfigKind, kind);
    recordField(ack, oran::kIpConfigAckEndpoint, kind == oran::kIpCommandEndpoint ?
        recordField(staging, oran::kIpEndpointEndpoint) : kind == oran::kIpCommandWindows ?
        recordField(staging, oran::kIpWindowsEndpoint) : oran::kIpGlobalEndpoint);
    recordField(ack, oran::kIpConfigAckOrdinalLow, sent.size() - 1);
    status.push_back(ack);
  }
 private:
  unsigned tx_words = 0;
};
}  // namespace nrru
