// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// How a host process reaches the fabric: AXI-Lite register blocks and the one
// physically contiguous DMA region. A datapath sees only this interface, so a
// udmabuf or XRT provider can replace /dev/mem without touching it.
#pragma once
#include <fcntl.h>
#include <sys/mman.h>
#include <unistd.h>

#include <cerrno>
#include <chrono>
#include <string>
#include <thread>
#include <utility>
#include <vector>

#include "axi_dma.hpp"

namespace siderix::radio {

struct FabricMemory {
  virtual ~FabricMemory() = default;
  virtual volatile uint32_t* registers(uint64_t address, size_t bytes) = 0;
  virtual DmaMemory dma() = 0;
  // About 100 us for the hardware to progress between two polls of a handshake
  // register. An emulation steps its device model instead.
  virtual void idle() = 0;
};

// /dev/mem opened O_SYNC. arm64 maps register ranges as device memory and, under
// O_SYNC, system RAM as uncached normal memory (phys_mem_access_prot), which is
// what DmaMemory::coherent promises. UNVERIFIED on the PYNQ image: mapping the
// reserved RAM needs a kernel without CONFIG_STRICT_DEVMEM for that range, and
// the reserving process must have cleaned its own cached view of it first.
class DevMemory final : public FabricMemory {
 public:
  DevMemory(uint64_t dma_address = 0, size_t dma_bytes = 0, const char* device = "/dev/mem")
      : fd_(open(device, O_RDWR | O_SYNC | O_CLOEXEC)), dma_address_(dma_address), dma_bytes_(dma_bytes) {
    if (fd_ < 0) throw std::runtime_error(std::string("cannot open ") + device);
  }
  DevMemory(const DevMemory&) = delete;
  DevMemory& operator=(const DevMemory&) = delete;
  ~DevMemory() override {
    for (const auto& mapping : mappings_) munmap(mapping.first, mapping.second);
    close(fd_);
  }

  volatile uint32_t* registers(uint64_t address, size_t bytes) override {
    return reinterpret_cast<volatile uint32_t*>(map(address, bytes));
  }
  DmaMemory dma() override { return {map(dma_address_, dma_bytes_), dma_address_, dma_bytes_, true}; }
  void idle() override { std::this_thread::sleep_for(std::chrono::microseconds(100)); }

 private:
  uint8_t* map(uint64_t address, size_t bytes) {
    assert(bytes);
    const uint64_t offset = address % sysconf(_SC_PAGESIZE);
    void* base = mmap(nullptr, offset + bytes, PROT_READ | PROT_WRITE, MAP_SHARED, fd_, off_t(address - offset));
    if (base == MAP_FAILED)
      throw std::runtime_error("cannot map physical range at " + std::to_string(address) +
                               ": errno " + std::to_string(errno));
    mappings_.emplace_back(base, offset + bytes);
    return static_cast<uint8_t*>(base) + offset;
  }

  int fd_;
  uint64_t dma_address_;
  size_t dma_bytes_;
  std::vector<std::pair<void*, size_t>> mappings_;
};

}  // namespace siderix::radio
