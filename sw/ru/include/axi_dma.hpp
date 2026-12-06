// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// AXI DMA PG021 scatter/gather queue. The caller owns the mappings and keeps
// them alive until the channel has stopped. One descriptor owns one packet;
// completion returns ownership before either its descriptor or buffer is reused.
#pragma once
#include <atomic>
#include <cassert>
#include <cstddef>
#include <cstdint>
#include <cstring>
#include <optional>
#include <stdexcept>

namespace siderix::radio {

namespace detail {
inline void dma_write_barrier() {
#if defined(__aarch64__)
  asm volatile("dmb oshst" ::: "memory");
#else
  std::atomic_thread_fence(std::memory_order_seq_cst);
#endif
}

inline void dma_read_barrier() {
#if defined(__aarch64__)
  asm volatile("dmb oshld" ::: "memory");
#else
  std::atomic_thread_fence(std::memory_order_seq_cst);
#endif
}
}  // namespace detail

struct DmaMemory {
  uint8_t* data;
  uint64_t address;
  size_t size;
  // Set only for a DMA-coherent or uncached mapping. Cached mappings must
  // supply their allocator's exact range clean/invalidate operation; a PYNQ
  // buffer is not assumed coherent from its Python-facing properties.
  bool coherent = false;
  void* context = nullptr;
  // `to_device` cleans CPU writes before DMA; false invalidates DMA writes
  // before CPU access. The operation must be complete when it returns.
  void (*sync)(void*, size_t offset, size_t bytes, bool to_device) = nullptr;

  void synchronize(size_t offset, size_t bytes, bool to_device) const {
    assert(offset <= size && bytes <= size - offset);
    if (sync) sync(context, offset, bytes, to_device);
    if (to_device) detail::dma_write_barrier();
    else detail::dma_read_barrier();
  }
};

// PG021 soft reset through either channel's DMACR: the whole engine completes
// or flushes its transfers and halts. `idle` lets the device progress between
// polls; false means the reset bit never cleared.
template <typename Idle>
bool reset_dma(volatile uint32_t* registers, Idle&& idle) {
  registers[0] = 4;
  for (unsigned poll = 0; registers[0] & 4; ++poll) {
    if (poll == 1000) return false;
    idle();
  }
  return true;
}

class DmaQueue {
 public:
  struct Packet { const uint8_t* data; size_t size; };

  // `registers` addresses one channel: MM2S +0x00 or S2MM +0x30.
  // The caller resets the DMA once with reset_dma, before constructing either channel.
  DmaQueue(volatile uint32_t* registers, DmaMemory descriptors,
           DmaMemory buffers, unsigned count, unsigned packet_bytes, bool transmit)
      : registers_(registers), descriptors_(descriptors), buffers_(buffers),
        count_(count), stride_(packet_bytes), transmit_(transmit) {
    assert(count >= 2 && packet_bytes && packet_bytes < (1u << 23));
    assert(registers && descriptors.data && buffers.data);
    assert((descriptors.address & 63) == 0 && (buffers.address & 63) == 0);
    assert((reinterpret_cast<uintptr_t>(descriptors.data) & 63) == 0);
    assert((reinterpret_cast<uintptr_t>(buffers.data) & 63) == 0);
    assert(packet_bytes % 64 == 0 && size_t(count) * 64 <= descriptors.size &&
           size_t(count) * packet_bytes <= buffers.size);
    if ((!descriptors.coherent && !descriptors.sync) ||
        (!buffers.coherent && !buffers.sync))
      throw std::invalid_argument(
          "AXI DMA memory must be coherent/uncached or provide cache synchronization");
    const auto status = read_register(1);
    if (!(status & 1) || !(status & 8))
      throw std::runtime_error("AXI DMA queue requires a halted scatter/gather channel");
    std::memset(descriptors.data, 0, count * 64);
    for (unsigned index = 0; index < count; ++index) {
      auto* descriptor = words(index);
      memory_address(descriptor, descriptors.address + ((index + 1) % count) * 64);
      memory_address(descriptor + 2, buffers.address + uint64_t(index) * packet_bytes);
    }
    descriptors_.synchronize(0, count * 64, true);
    register_address(2, descriptors.address);
  }

  DmaQueue(const DmaQueue&) = delete;
  DmaQueue& operator=(const DmaQueue&) = delete;

  bool full() const { return issued_ - consumed_ == count_; }
  bool empty() const { return issued_ == consumed_; }

  // A receive descriptor reserves capacity. A transmit descriptor publishes
  // exactly these bytes and sets both SOF and EOF in the standard DMA record.
  bool submit(const void* payload, size_t bytes) {
    if (!bytes || bytes > stride_ || bool(payload) != transmit_)
      throw std::invalid_argument("invalid AXI DMA packet submission");
    check();
    if (full()) return false;
    const unsigned index = issued_ % count_;
    if (transmit_) std::memcpy(buffers_.data + size_t(index) * stride_, payload, bytes);
    buffers_.synchronize(size_t(index) * stride_, bytes, true);
    auto* descriptor = words(index);
    descriptor[6] = uint32_t(bytes) | (transmit_ ? 0x0c000000u : 0);
    descriptor[7] = 0;
    descriptors_.synchronize(index * 64, 64, true);
    if (!issued_) write_register(0, 1);  // Run without per-packet interrupts.
    register_address(4, descriptors_.address + index * 64);
    ++issued_;
    return true;
  }

  std::optional<Packet> completion() const {
    if (empty()) return std::nullopt;  // Nothing in flight can fail: no register read.
    check();
    const unsigned index = consumed_ % count_;
    descriptors_.synchronize(index * 64, 64, false);
    const auto* descriptor = words(index);
    const uint32_t status = descriptor[7];
    if (status & 0x70000000u) throw std::runtime_error("AXI DMA descriptor failed");
    if (!(status & 0x80000000u)) return std::nullopt;
    const size_t bytes = status & 0x7fffffu;
    if (!bytes || bytes > (descriptor[6] & 0x7fffffu))
      throw std::runtime_error("AXI DMA packet exceeds its descriptor boundary");
    if (!transmit_ && (status & 0x0c000000u) != 0x0c000000u)
      throw std::runtime_error("AXI DMA received a partial packet");
    buffers_.synchronize(size_t(index) * stride_, bytes, false);
    return Packet{buffers_.data + size_t(index) * stride_, bytes};
  }

  void consume() {
    if (!completion())
      throw std::logic_error("AXI DMA buffer is still owned by the device");
    ++consumed_;
  }

  void check() const {
    if (read_register(1) & 0x770u)
      throw std::runtime_error("AXI DMA channel failed");
  }

 private:
  static void memory_address(volatile uint32_t* destination, uint64_t value) {
    destination[0] = uint32_t(value);
    destination[1] = uint32_t(value >> 32);
  }
  uint32_t read_register(unsigned index) const {
    const uint32_t value = registers_[index];
    detail::dma_read_barrier();
    return value;
  }
  void write_register(unsigned index, uint32_t value) {
    detail::dma_write_barrier();
    registers_[index] = value;
  }
  void register_address(unsigned index, uint64_t value) {
    detail::dma_write_barrier();
    registers_[index] = uint32_t(value);
    registers_[index + 1] = uint32_t(value >> 32);
  }
  volatile uint32_t* words(unsigned index) const {
    return reinterpret_cast<volatile uint32_t*>(descriptors_.data + index * 64);
  }
  volatile uint32_t* registers_;
  DmaMemory descriptors_, buffers_;
  unsigned count_, stride_;
  bool transmit_;
  uint64_t issued_ = 0, consumed_ = 0;
};

}  // namespace siderix::radio
