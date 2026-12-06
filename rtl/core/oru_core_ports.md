# O-RU Core (`siderix_kernel`) Port Interface & Module Layout Reference

`rtl/core/` implements the unified shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU core (`module siderix_kernel`, top file `107_siderix_kernel.v`) supporting runtime-configurable 20, 40, and 100 MHz bandwidths (30 kHz SCS, 2T2R) on a single 245.76 MHz radio clock domain (`clk`).

All three supported FPGA boards (`zcu208`, `zcu216`, `rfsoc4x2`) instantiate this exact 44-port interface.

## Modular Multi-File RTL Organization (`rtl/core/oru_core.f`)

The core is organized into **108 human-readable, structurally compacted Verilog modules** (`163,640` lines total, listed in dependency order in `rtl/core/oru_core.f`):

| Category | Module Count | Representative Files | Role |
| :--- | :---: | :--- | :--- |
| **Primitives** | 16 | `000_..._siderix_fifo_ram.v`, `001_..._siderix_fifo.v`, `023_..._bram_tdp.v`, `071_..._uram_tdp.v`, `072_..._fifo_uram.v`, ALU/Mul/MAC/Regfile | Parameterized BRAM/URAM/register FIFOs, dual-port memories, arithmetic pipelines, and register files |
| **FFT IP Wrappers** | 2 | `054_..._xfft_..._16haaa_4096x32.v`, `075_..._xfft_..._16haab_4096x32.v` | Forward (UL/PRACH) and inverse (DL) 4096-point Xilinx `xfft:9.1` AXI-Stream wrappers |
| **Regular Regions** | 9 | `011/012_..._control_*`, `016/017/018_..._cplane_pacer_*`, `024_..._tx_packet_slot_*`, `031_..._tx_ul_control_*`, `034_..._tx_ps_control_*`, `038_..._tx_release_*` | Named datapath and control pipelines (C-Plane pacer, packet slot, TX/UL/PS release control) |
| **Function Components** | 3 | `059_..._tx_timed_*`, `064_..._rx_radio_*`, `084_..._admission_exceeds_budget_*` | Timed RF TX, RX radio capture, and admission-budget components |
| **Operators / Services** | 77 | `013_..._siderix_operator_*.v` .. `106_..._siderix_operator_*.v` | Per-process O-RAN U/C-Plane, BFP9 compression/decompression, RE mapping, and telemetry operators |
| **Top Module** | 1 | `107_siderix_kernel.v` | Top-level `siderix_kernel` interconnect and 44-port external boundary |

Both Vivado IP packaging (`scripts/package_ips.tcl`) and Vivado Xsim simulation (`sim/run_xsim.tcl`) read `rtl/core/oru_core.f` directly so all 108 files compile in exact dependency order.

## Clock, Reset, and Radio Timebase Inputs

| Port | Direction | Width | Description |
| :--- | :---: | :---: | :--- |
| `clk` | Input | 1 | Primary 245.76 MHz radio clock (`4.069 ns` period) |
| `rst_n` | Input | 1 | Active-low synchronous reset |
| `time_count_arg10` | Input | 32 | Radio timebase cycle counter (`radio_timebase/time_count`) |
| `time_valid_arg11` | Input | 1 | Radio timebase validity strobe (`radio_timebase/time_valid`) |
| `radio_armed_arg12` | Input | 1 | Phase-epoch armed strobe (`radio_phase_epoch/armed`) |

## AXI4-Stream Fronthaul and PS Control Interfaces

| Interface | Direction | Data Width | Sidebands | Description |
| :--- | :---: | :---: | :--- | :--- |
| `eth_rx` | Subordinate (Input) | 256-bit (`32 B`) | `tvalid`, `tready`, `tkeep[31:0]`, `tlast` | 25GbE RX Ethernet frames prepended with the 16-byte `oran_rx_metadata` hardware timestamp & length envelope |
| `eth_tx` | Manager (Output) | 256-bit (`32 B`) | `tvalid`, `tready`, `tkeep[31:0]`, `tlast` | 25GbE TX Ethernet frames (UL/PRACH BFP9 U-Plane + passthrough PS TX frames) |
| `ps_rx` | Manager (Output) | 256-bit (`32 B`) | `tvalid`, `tready`, `tkeep[31:0]`, `tlast` | Non-U/C-Plane frames (e.g., IEEE 1588v2 PTP, ARP/management) forwarded to PS DMA |
| `ps_tx` | Subordinate (Input) | 256-bit (`32 B`) | `tvalid`, `tready`, `tkeep[31:0]`, `tlast` | PS-originated TX Ethernet frames (e.g., PTP Delay_Req/Announce) merged onto `eth_tx` |
| `grants` | Subordinate (Input) | 32-bit | `tvalid`, `tready` | 8-word AXI-Stream control records from PS (`ConfigReq`, carrier/BW switch, phase-comp tables, arm/disarm, `SnapshotReq`) |
| `status` | Manager (Output) | 32-bit | `tvalid`, `tready`, `tlast` | 8-word AXI-Stream telemetry & acknowledgment records to PS (`ConfigAck`, 22-counter O-RAN WG4 `Snapshot` packets) |

## RF Data Converter Sample Interfaces (2T2R)

| Interface | Direction | Data Width | Description |
| :--- | :---: | :---: | :--- |
| `tx0_tdata`, `tx0_tvalid` | Output | 32-bit (`{Q[15:0], I[15:0]}`) | Downlink Antenna 0 baseband time-domain sample stream (`122.88 MSPS` cadence on `245.76 MHz` clock) |
| `tx1_tdata`, `tx1_tvalid` | Output | 32-bit (`{Q[15:0], I[15:0]}`) | Downlink Antenna 1 baseband time-domain sample stream |
| `rx0_tdata`, `rx0_tvalid` | Input | 48-bit (signed 24-bit I/Q) | Uplink Antenna 0 baseband time-domain sample stream from RX FIR bank |
| `rx1_tdata`, `rx1_tvalid` | Input | 48-bit (signed 24-bit I/Q) | Uplink Antenna 1 baseband time-domain sample stream from RX FIR bank |
| `rx0_prach_tdata`, `rx0_prach_tvalid` | Input | 48-bit (signed 24-bit I/Q) | PRACH Antenna 0 time-domain capture tap (wired in parallel with `rx0` on the board BD; feeds the unified per-antenna shared UL+PRACH FFT backend) |
| `rx1_prach_tdata`, `rx1_prach_tvalid` | Input | 48-bit (signed 24-bit I/Q) | PRACH Antenna 1 time-domain capture tap (wired in parallel with `rx1` on the board BD) |

## Required Vendor FFT Sub-Core

The two FFT wrapper modules (`054_siderix_kernel__siderix_xfft_fe6888ffd3e64855_core_16haaa_4096x32.v` and `075_siderix_kernel__siderix_xfft_fe6888ffd3e64855_core_16haab_4096x32.v`) instantiate the Xilinx Fast Fourier Transform IP (`xilinx.com:ip:xfft:9.1`) under the module name `siderix_xfft_fe6888ffd3e64855` (4096-point pipelined streaming I/O, 18-bit fixed-point input, 14-bit phase factor, natural-order output, convergent rounding, scaled). `scripts/vendor_xfft.tcl` generates this IP cleanly in Vivado for both synthesis and Xsim simulation.
