# SORU O-RU Fronthaul Daemon (`sw/ru/`)

C++17 userspace O-RU control, configuration, telemetry, and reference software-datapath daemon (`ru_daemon`) plus offline Open Fronthaul trace/vector tools (`ofh_trace`, `ofh_vectors`) and unit/loopback test suites.

- **Hardware datapath (`datapath: hardware`):** Used on ZCU208, ZCU216, and RFSoC 4x2. Real-time U-plane (`msg_type 0x00`) and C-plane (`msg_type 0x02`, Section Types 0/1/3) terminate directly in FPGA PL (`rtl/core/`). `ru_daemon` writes 8-word `ConfigReq` records (carrier, endpoints, timing windows, phase compensation) to `oru_records` (`0xA00A_0000`), reads `ConfigAck` and 22-counter O-RAN WG4 `Snapshot` telemetry, tracks fabric time/fault status, and manages RF arming.
- **Software reference datapath (`datapath: software` / `--loopback`):** Reuses pinned upstream **OCUDU** (`release_26_10`, commit in `ocudu.pin`) eCPRI/U-plane/BFP codecs via five minimal build-time patches (`patches/`) to exercise protocol parsing, fragmentation, timing windows, and NETCONF activation without FPGA hardware.

## Directory Layout

| Path | Role |
| :--- | :--- |
| `CMakeLists.txt`, `build.sh` | Standalone CMake build (`C++17`); exports `ocudu.pin` into the build tree and applies `patches/` without modifying `OCUDU_ROOT` |
| `ocudu.pin` | Pinned upstream OCUDU commit (`e0db566aac6e6376ddd60e83c84f58698fcc4d70`, `BSD-3-Clause-Open-MPI`) |
| `patches/*.patch` | Five build-time codec patches adding integer PRB decode (`bfp`, `none`), zero-copy U-plane payload views, explicit partial-PRB fragment range, and multi-section RB handling |
| `src/ru_daemon.cpp` | Main daemon binary (hardware PL mode, software `AF_PACKET` mode, `--loopback`, `--check-config`) |
| `src/ofh_vectors.cpp`, `src/ofh_trace.cpp` | Capture-to-vector converter and offline OFH frame trace inspection tool |
| `include/oran_contract.hpp` | Generated 8-word (`32 B`) little-endian `grants` / `status` FIFO record ABI matching `rtl/core/` |
| `include/oran_ofh.hpp`, `include/oran_planes.hpp`, `include/bfp.hpp` | eCPRI, U-plane, C-plane ST1/ST3, and integer BFP/uncompressed adapters over pinned OCUDU codecs |
| `include/fabric_radio.hpp`, `include/fabric_uplane.hpp`, `include/record_fifo.hpp`, `include/fabric_memory.hpp` | Hardware register map, PG080 AXI-Stream FIFO record transport, `/dev/mem` MMIO wrapper, and D1 pacing |
| `include/ru_session.hpp`, `include/timing.hpp`, `include/transport.hpp`, `include/raw_socket.hpp` | Session loop, GPS/fabric symbol timing (`N_TA,offset = 25600 Tc`), loopback double, and `TPACKET_V2` raw socket |
| `include/json.hpp` | Minimal self-contained recursive-descent JSON reader (`namespace nrru`) |
| `ru_config*.json` | Carrier profiles (`20`, `40`, `100`, and unified `20/40/100 MHz` Band `n48`, `30 kHz` SCS, 2T2R) |
| `ru_deployment*.json`, `ru_calibration.json` | Board deployment descriptors (ZCU208/RFSoC 4x2 and ZCU216) and RF/PTP calibration metadata |
| `test/` | C++ unit/conformance/loopback/MTU/stress/PM tests and namespace interop scripts |
| `THIRD-PARTY-NOTICES.txt` | Upstream license texts for OCUDU (`BSD-3-Clause-Open-MPI`), bundled `{fmt}` (`MIT`), and `verilog-ethernet` (`MIT`) |

## Supported Wire Format

- **Framing:** eCPRI rev. 1, EtherType `0xAEFE`, VLAN TPID `0x8100`; `msg_type 0x00` (IQ data) and `0x02` (real-time control); full 16-bit `eAxC` IDs (`0, 1` DL/UL; `4, 5` PRACH).
- **C-Plane:** Section Type 0 (idle/guard), Type 1 (`16 B`, DL/UL data), and Type 3 (`24 B`, PRACH with `timeOffset`, `frameStructure`, `cpLength`, `freqOffset`).
- **IQ Compression:** Integer BFP (`9`/`12`/`14`/`16`-bit; default **BFP9** = `28 B/PRB` with 1-byte exponent + 24 × 9-bit MSB-first samples) and uncompressed IQ (`UNC16`), both dynamic and static compression headers (`udCompHdr = 0x91` for dynamic BFP9).
- **Application Fragmentation:** Follows O-RAN CUS Clause 5.5 across `1500 B` standard MTU (and `9000`/`9600 B` in software codec tests), advancing `SEQ_ID` per fragment with explicit consecutive PRB ranges.
- **Timing:** Uses explicit RU `T2a` reception and `Ta3` transmission windows relative to air time; applies `N_TA,offset` (`25600 Tc`, `3,200` clocks at `245.76 MHz`) to uplink and PRACH acquisition/windows.

## Build and Run Unit Tests

Requires CMake `>= 3.19`, Git, a `C++17` compiler, and a read-only clone of OCUDU containing the commit in `ocudu.pin`:

```bash
# Clone pinned OCUDU (once)
git clone --filter=blob:none https://gitlab.com/ocudu/ocudu.git /var/tmp/ocudu
git -C /var/tmp/ocudu fetch --depth 1 origin "$(cat sw/ru/ocudu.pin)"

# Build ru_daemon + tools + all C++ unit tests and execute ctest
OCUDU_ROOT=/var/tmp/ocudu ./sw/ru/build.sh /tmp/soru-ru-build
```

Cross-compile statically for AArch64 (Zynq UltraScale+ Cortex-A53):

```bash
cmake -S sw/ru -B /tmp/soru-ru-aarch64 \
  -DOCUDU_ROOT=/var/tmp/ocudu \
  -DCMAKE_SYSTEM_NAME=Linux -DCMAKE_SYSTEM_PROCESSOR=aarch64 \
  -DCMAKE_CXX_COMPILER=aarch64-linux-gnu-g++ \
  -DCMAKE_EXE_LINKER_FLAGS=-static
cmake --build /tmp/soru-ru-aarch64 -j
```

Optional isolated `AF_PACKET` VLAN admission test (requires user/net namespace support):

```bash
unshare --user --map-root-user --net \
  ./sw/ru/test/raw_socket_namespace_test.sh /tmp/soru-ru-build/raw_socket_test
```

Pass `-DBUILD_MPLANE_STACK=ON` during native host CMake configuration to additionally build the pinned CESNET `sysrepo`/`netopeer2` stack (`sw/mplane/`) and enable full NETCONF loopback conformance tests inside `ctest`.

## Runtime Invocation (Hardware Mode)

In normal deployments, `sw/mplane/ru_mplane.py` launches and supervises `ru_daemon` upon NETCONF carrier activation. Direct diagnostic invocation (requires `root` for `/dev/mem` and raw sockets):

```bash
./ru_daemon --config sw/ru/ru_config_100mhz.json \
  --deployment sw/ru/ru_deployment.json \
  --activation /var/lib/siderix-oru/activation.json \
  --hardware sw/ru/test/oru_hardware.json
```

Use `--check-config` to validate inputs without accessing hardware, or `--loopback` for an end-to-end in-process smoke test. When launched with `SCHED_FIFO`/`SCHED_RR`, `ru_daemon` temporarily sets `/proc/sys/kernel/sched_rt_runtime_us` to `-1` and restores it cleanly on exit/signal (pass `--keep-rt-budget` to leave the kernel setting untouched).

## Scope Notes

- eCPRI message concatenation and autonomous (non-ST3) PRACH occasions are unsupported.
- `sw/ru/ru_daemon` is licensed under `GPL-3.0-or-later`; upstream OCUDU (`BSD-3-Clause-Open-MPI`) and `{fmt}` (`MIT`) remain under their respective licenses (see [THIRD-PARTY-NOTICES.txt](THIRD-PARTY-NOTICES.txt) and [../../THIRD-PARTY-NOTICES.md](../../THIRD-PARTY-NOTICES.md)).
