# RTL Simulation Guide (Vivado Xsim)

This repository includes a self-contained Vivado Xsim simulation suite under
`sim/` covering both the full **modular unified shared-PRACH O-RU core
(`rtl/core/`, 108 `.v` files via `oru_core.f`, top `107_siderix_kernel.v`)**
with real Xilinx `xfft:9.1` IP and all five hardware transport/timing
subsystems (`rtl/transport/` and `rtl/boards/`).

No external vector archives, compiler binaries, or Rust toolchains are required.

---

## 1. Running the Simulation Suite

Ensure AMD/Xilinx Vivado (tested on **Vivado 2025.2**) is on `PATH`, or set
`VIVADO_BIN` explicitly:

```bash
# Run all 5 fast transport/timing subsystem tests (~1 minute total)
./sim/run_xsim.sh unit

# Run the unified shared-PRACH full O-RU core integration testbench (~10 minutes incl. xfft:9.1 elaboration)
./sim/run_xsim.sh core

# Run all 6 self-checking tests sequentially (unit + core)
./sim/run_xsim.sh all

# Run a single testbench with waveform recording (.wdb) enabled
./sim/run_xsim.sh mac25 build/xsim --wave
```

### Direct Vivado Batch Invocation

```bash
vivado -mode batch -nojournal -nolog \
  -source sim/run_xsim.tcl \
  -tclargs <oru_core|oru_core_fft|oru_boundary|mac25|phc|timing_monitor|synce_clock_route> <work_dir> [wave:0|1]
```

> **Optional Deep DSP / Air-Time Mode (`core_fft`):**
> Passing `core_fft` (`./sim/run_xsim.sh core_fft`) invokes `tb_oru_core.sv`
> with `-testplusarg FULL_FFT`, stepping the live `245.76 MHz` air clock
> continuously through the 4096-point DL IFFT (`tx0`) and unified UL+PRACH
> 4096-point FFT (`eth_tx` BFP9 UL `eAxC=0` + PRACH `eAxC=4`). Because Xsim
> evaluates four 4096-point VHDL `xfft_v9_1` cores cycle-by-cycle, `core_fft`
> requires additional wall-clock simulation time (~20–30 minutes).

---

## 2. Testbench Architecture and Verification Scope

| Test Name | Testbench File | DUT Modules Exercised | What Is Verified |
| :--- | :--- | :--- | :--- |
| **`oru_core`** | `sim/tb_oru_core.sv` | `rtl/core/` (`108` `.v` files via `oru_core.f`, top `siderix_kernel`), `xilinx.com:ip:xfft:9.1`, `oran_rx_metadata.v`, `axis_dwidth_converter` (64B->32B) | - Power-on 8,192-entry DL grid URAM clearing (`grants_tready`)<br/>- Full 100 MHz n48 config (`273` RBs, `4096`-pt, `CP=352/288`, `6` endpoints, `t2a_min_up=100 us`) & monotonic `ConfigAck` ordinals (44/44)<br/>- Bit-exact IEEE 1588v2 PTP passthrough (`eth_rx -> ps_rx` with 16B envelope, and `ps_tx -> eth_tx`)<br/>- Real-time PL C-Plane ST0 idle, ST1 DL, ST1 UL, ST3 PRACH, and 4-PRB BFP9 DL U-Plane ingestion & window checks<br/>- Zero-reset live bandwidth switching (`100 -> 40 -> 20 MHz`)<br/>- 22-counter O-RAN WG4 `Snapshot` verification (`SeqGapsC == 0`) |
| **`oru_boundary`** | `sim/tb_oru_boundary.sv` | `rtl/transport/oru_boundary.v` | `oru_sample_grid`, TX/RX sample aligner cadence, IQ word order, zero-fill outside active windows, sticky fault flags, and deterministic reset behavior |
| **`mac25`** | `sim/tb_mac25.sv` | `radio_eth_mac25.v`, `radio_eth_phc.v`, `radio_eth_rx_pack.v`, `radio_eth_frame.v`, `eth25g/vendor/*.v` | 25GbE MAC payload & FCS integrity, L2/PTP timestamp metadata filtering (17 frames, 8 L2 events), PTP CDC lock, and sub-ns RX-TX timestamp stability (`<= 1/16 ns` variation) |
| **`phc`** | `sim/tb_phc.sv` | `radio_eth_phc.v`, `timebase.v`, `ptp_clock.v`, `ptp_clock_cdc.v` | AXI-Lite PHC registers, exact rate accumulation, `SET`/`PERIOD`/`ADJ` commands, second rollover, asynchronous 1PPS `EXTTS` (2-clock fixed latency), FIFOs, IRQs, and cross-domain tracking (`< 64 ns`) |
| **`timing_monitor`** | `sim/tb_timing_monitor.sv` | `rtl/transport/timing_monitor.v` | Asynchronous multi-clock frequency measurement (`+/- ppb` bounds), coherent counter latching, AXI stalls/ordering, clock/reference loss detection, PHC step reporting, and reset |
| **`synce_clock_route`** | `sim/tb_synce_clock_route.sv` | `rtl/boards/zcu208/synce_clock_route.v` | 25GbE recovered-clock division and ClockMatrix `cleaned_clock` LVDS forwarding to CLK104 `lmk_reference` |

---

## 3. Verified Xsim Pass Outputs (Vivado 2025.2)

All six testbenches were executed directly from this standalone repository in
Vivado Xsim 2025.2:

```text
# oru_boundary
PASS RF boundary: cadence, IQ order, zero fill, sticky faults, reset

# mac25
PASS MAC payload/FCS and PTP metadata: 17 frames, 8 L2 events, no general/non-PTP/eCPRI entries, join error=0; CDC lock=37311.023 ns; RX-TX=2.561554 ns, max variation=0.001816 ns (<=1/16 ns), line rate=25G

# phc
PASS PHC: registers, exact rate, snapshot, SET/PERIOD/ADJ, second rollover, asynchronous EXTTS (2-clock fixed latency), FIFOs, IRQ; CDC lock=37679.630 ns (<1 ms), tracking RX=59.669769 TX=59.669769 ns (<64 ns, including SET recovery)

# timing_monitor
PASS timing monitor: async clocks, +/-ppb bounds, coherent counters, AXI stalls/order, clock/reference loss, PHC step, reset

# synce_clock_route
PASS SyncE forwarding: recovered=39063 cleaned=1000

# oru_core (modular 108-file unified shared-PRACH rtl/core/ + Xilinx xfft:9.1)
INFO: [0/5] Hardware power-on URAM zeroing complete (grants_tready asserted at cycle=1)
INFO: [1/5] 100 MHz n48 configured & armed cleanly (25 ConfigAcks, cycle=16273)
INFO: [2/5] IEEE 1588v2 PTP eth_rx->ps_rx and ps_tx->eth_tx passthrough bit-exact PASS (cycle=16518)
INFO: [3/5] PL C-Plane (ST0/ST1-DL/ST1-UL/ST3-PRACH) + BFP9 DL U-Plane ingested cleanly (cycle=16933)
INFO: [4/5] Fast mode: skipping 40k-cycle air-time roll (run with +FULL_FFT to stream full 4096-pt IFFT/FFT)
INFO: [5/5] Runtime 100->40->20 MHz reconfig & 22-counter Snapshot PASS (RxTotal=6, UplaneDl=1, CplaneDl=1, Idle=1, Ul=1, Prach=1, SeqGapsC=0)
======================================================================
PASS tb_oru_core: Unified shared-PRACH 5G O-RU full-core Xsim verified (cycles=22994, acks=44)
======================================================================
```

---

## 4. Waveform Inspection

Passing `--wave` to `sim/run_xsim.sh` (or `1` as the third argument to
`sim/run_xsim.tcl`) sets `xsim.elaborate.debug_level typical` and logs all
signals into a Vivado Waveform Database (`.wdb`) located at:

```text
<work_dir>/<test_name>/sim_<test_name>.sim/sim_1/behav/xsim/<top>_behav.wdb
```

Open it interactively in the Vivado GUI:

```bash
vivado -mode gui -nolog -nojournal -source <(echo "open_wave_database <path/to/file.wdb>")
```

---

## 5. Verification Scope Notes

- The standalone `sim/` suite verifies the exact released RTL (`rtl/core/`
  via `oru_core.f` + `rtl/transport/` + `rtl/boards/`) directly in behavioral
  Vivado Xsim without requiring proprietary host harnesses or multi-gigabyte
  golden vector files.
- Extended release signoff additionally verified bit-exact and clock-exact
  multi-slot cosimulation across 356,528 cycles (20 MHz) and sustained
  2-period simultaneous UL+PRACH bursts (132/132 frames with 0 us and 100 us
  backpressure stalls, max UL latency 17,214 CC, max PRACH latency 13,284 CC,
  min Ta3 margin 93,378 CC), as well as 171/171-frame board RX ABI conformance.
- Analog RFDC converter behavior, external ClockMatrix/CLK104 analog PLL lock,
  and physical 25GBASE-R optical transceivers are not modeled in behavioral
  Xsim and must be validated on physical hardware (see [boards.md](boards.md)).
