// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// AMD PG080 store-and-forward, 32-bit AXI-Lite data access. The same register
// transactions drive hardware and the record-FIFO model in host tests.
#pragma once
#include <array>
#include <cstdint>
#include <stdexcept>
#include "oran_contract.hpp"

namespace nrru {
using OruRecord = std::array<uint32_t, oran::kIpRecordWords>;
inline uint32_t recordField(const OruRecord& record, oran::Slice field) {
  return (record[field.word] >> field.lsb) & (UINT32_MAX >> (32 - field.width));
}
inline void recordField(OruRecord& record, oran::Slice field, uint32_t value) {
  const uint32_t mask = UINT32_MAX >> (32 - field.width);
  if (value & ~mask) throw std::runtime_error("O-RU record field overflow");
  record[field.word] = (record[field.word] & ~(mask << field.lsb)) | (value << field.lsb);
}
struct RecordFifo {
  virtual ~RecordFifo() = default;
  virtual uint32_t read(unsigned offset) = 0;
  virtual void write(unsigned offset, uint32_t value) = 0;
  // Words the transmit FIFO can take now (TDFV).
  unsigned vacancy() {
    check();
    return read(0x0c);
  }
  bool send(const OruRecord& record) {
    if (vacancy() < record.size()) return false;
    for (uint32_t word : record) write(0x10, word);
    write(0x14, sizeof(record));  // Commit only after every word is present.
    return true;
  }
  bool receive(OruRecord& record) {
    check();
    if (!read(0x1c)) return false;  // Occupancy must be read before length (PG080).
    if (read(0x24) != sizeof(record)) throw std::runtime_error("O-RU status record length");
    for (auto& word : record) word = read(0x20);
    return true;
  }
 private:
  void check() {
    if (read(0) & 0xf2000000u) throw std::runtime_error("O-RU record FIFO error");
  }
};
class MmioRecordFifo final : public RecordFifo {
 public:
  explicit MmioRecordFifo(volatile uint32_t* registers) : registers_(registers) {}
  uint32_t read(unsigned offset) override { return registers_[offset / 4]; }
  void write(unsigned offset, uint32_t value) override { registers_[offset / 4] = value; }
 private:
  volatile uint32_t* registers_;
};
}  // namespace nrru
