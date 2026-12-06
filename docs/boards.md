# Supported RFSoC Boards (ZCU208, ZCU216, RFSoC 4x2)

All three supported Zynq UltraScale+ RFSoC Gen-3 boards instantiate the **exact
same modular unified shared-PRACH O-RU core (`rtl/core/`, 108 `.v` files via
`oru_core.f`, top `107_siderix_kernel.v`, 44 ports)** and share the
same transport/RFDC boundary RTL (`rtl/transport/`), FIR coefficients
(`constraints/common/fir/`), and single-bitstream 20 / 40 / 100 MHz operating
profiles.

### Why One Core Serves All Three Boards
- **Identical PL Fabric Die:** `XCZU48DR` (ZCU208 and RFSoC 4x2) and `XCZU49DR`
  (ZCU216) share the identical Gen-3 RFSoC programmable logic (PL) fabric
  (`425,280` LUTs, `850,560` FFs, `1,080` BRAM36, `80` URAM288, `4,272` DSP48E2,
  `-2-e` speed grade).
- **Identical Baseband & Timing Contract:** All three boards run the exact same
  `245.76 MHz` fabric clock, runtime-configurable `20 / 40 / 100 MHz` 2T2R
  baseband grid, O-RAN fronthaul timing windows (`t2a_min_up = 100 us`), and
  44-port `siderix_kernel` boundary.
- **Clean Board-Layer Isolation:** All board-specific differences — RFDC
  tile/ADC decimation and Nyquist zone, 25GBASE-R GTY lanes, clocking
  (ClockMatrix `8A34001` + CLK104 on ZCU208/ZCU216 vs GPSDO-locked PTP
  primary time source or optional external ClockMatrix on RFSoC 4x2), and XM655/PMOD
  TDD GPIO pins — are isolated cleanly inside `rtl/boards/{zcu208,zcu216,rfsoc4x2}/`,
  `constraints/`, `scripts/`, and `deploy/`.

---

## 1. Side-by-Side Hardware Comparison

| Feature | AMD/Xilinx ZCU208 | AMD/Xilinx ZCU216 | RealDigital RFSoC 4x2 |
| :--- | :--- | :--- | :--- |
| **FPGA Part** | `xczu48dr-fsvg1517-2-e` | `xczu49dr-ffvf1760-2-e` | `xczu48dr-ffvg1517-2-e` |
| **Vivado Board Part** | `xilinx.com:zcu208:part0:2.0` | `xilinx.com:zcu216:part0:2.0` | `realdigital.org:rfsoc4x2:part0:1.0` |
| **RFDC DAC Channels (2T)** | `DAC230_T2 CH0/CH2` (`vout20`/`vout22`, XM655 `JHC3`) @ `3932.16 MSPS`, 16x interp, Nyquist Zone 2 | `DAC230_T2 CH0/CH2` (`vout20`/`vout22`, XM655 `JHC3`) @ `3932.16 MSPS`, 16x interp, Nyquist Zone 2 | `DAC_A`: Tile 2 Ch0 (`vout20`), `DAC_B`: Tile 0 Ch0 (`vout00`) @ `3932.16 MSPS`, 16x interp, Zone 2 |
| **RFDC ADC Channels (2R)** | Dual-ADC `ADC226_T2 CH0/CH2` (`vin2_01`/`vin2_23`, XM655 `JHC7`) @ `3932.16 MSPS`, 16x dec, Zone 2 (split I/Q AXIS `m20/m21`, `m22/m23`) | Quad-ADC `ADC226_T2 CH0/CH2` (`vin20`/`vin22`, XM655 `JHC7`) @ **`1966.08 MSPS`, 8x dec, Nyquist Zone 4** (packed 32-bit `{Q,I}` `m20`, `m22`) | Dual-ADC `ADC_A`: Tile 2 Ch2 (`vin2_23`), `ADC_B`: Tile 2 Ch0 (`vin2_01`) @ `3932.16 MSPS`, 16x dec, Zone 2 |
| **MTS Clock Distribution** | CLK104 `491.52 MHz` LMX -> `DAC2` (`DAC2_Clock_Dist=1`) -> `DAC0..2`, `ADC0..3`; `PL_CLK` `B8/B7`, `PL_SYSREF` `B10/B9` (HD Bank 87 `LVDS_25`) | CLK104 `491.52 MHz` LMX -> `DAC2` -> `DAC0..2`, `ADC0..3`; `PL_CLK` `E10/E9`, `PL_SYSREF` `E11/D11` (HD Bank 89 `LVDS_25`) | Onboard `LMX2594` `491.52 MHz` -> `ADC2`/`DAC2` -> relay Tile 1 -> Tile 0; `PL_CLK` `AN11/AP11` (HP Bank 65), `PL_SYSREF` `AP18/AR18` (HP Bank 66) `LVDS` |
| **HDGC Post-Link Hook** | Required (`constraints/zcu208/hdgc.tcl`: `CLOCK_DEDICATED_ROUTE ANY_CMT_COLUMN`) | Required (`constraints/zcu216/hdgc.tcl`: `CLOCK_DEDICATED_ROUTE ANY_CMT_COLUMN`) | Not required (HP GC pins on Bank 65) |
| **25GbE Fronthaul Cage & GTY** | `SFP0`, Quad 128 Ch0 `X0Y4` (`TX Y35/Y36`, `RX AA38/AA39`), `REFCLK1` (`Y31/Y32` = `8A34001 Q11`), `sfp_tx_disable_b` `AT20` (`LVCMOS12`) | `SFP0`, Quad 128 Ch0 `X0Y4` (`TX V38/V39`, `RX AC41/AC42`), `REFCLK1` (`Y34/Y35` = `8A34001 Q11`), `sfp_tx_disable_b` `K16` (`LVCMOS18`) | `QSFP28` Lane 1, **split Quad 128** (`TX1 = X0Y4 Y35/Y36`, `RX1 = X0Y7 R38/R39`), `REFCLK0` (`AA33/AA34` = Si5395 `156.25 MHz`), sidebands `AL21/AN22/AK22` |
| **Synchronization & Clocking** | Onboard Renesas `8A34001` ClockMatrix (`0x5b`, DPLL1 `Q3=10 MHz` DCO) -> `H22/G22` -> `M20/L21` -> CLK104 `LMK04828 CLKin2`; G.8275.1 L2 PTP client | Onboard Renesas `8A34001` ClockMatrix (`0x5b`, DPLL1 `Q3=10 MHz` DCO) -> `H30/G30` -> `AY22/BA22` (`VADJ_FMC=1.8 V`) -> CLK104 `CLKin2`; G.8275.1 PTP client | Dual software-selectable modes on one bitstream:<br/>1. **`gpsdo_gm`:** `J14` `10 MHz` + `J7` `1PPS` (`AJ13` -> `eth_phc/pps_in`)<br/>2. **`clockmatrix`:** External `8A34001-EVK` via `PMOD1` AXI IIC (`AW13/AR13`, 3.3 V NVT2008) + optional SyncE `24.414 MHz` on `PMOD1_2` (`AU13`) |
| **TDD T/R Switch GPIO (`50 ns` max delay)** | XM655 `J44` pins 1 & 3: `DACIO_00` (`A9`), `DACIO_01` (`A10`), `1.8 V` `LVCMOS18` | **Simultaneous dual mirror + complementary:**<br/>- XM655 `J44` pins 1/3: `DACIO_00` (`F13`), `DACIO_01` (`F14`) @ `1.8 V`<br/>- **ZCU216 `PMOD0` `J46` (`3.3 V` via TI `TXS0108E`):**<br/>  Top row: `PMOD0_0` (`G15`, Ch 0 active-high, pulldown), `PMOD0_1` (`G16`, Ch 1 active-high, pulldown)<br/>  Bottom row: `PMOD0_4` (`G13`, Ch 0 active-low, pullup), `PMOD0_5` (`H13`, Ch 1 active-low, pullup) | **`PMOD0` 2x6 header (`LVCMOS18` -> `3.3 V` via NVT2008):**<br/>- Top row: `PMOD0_0` (pin 1, `AF16`, Ch 0 active-high, pulldown), `PMOD0_1` (pin 2, `AG17`, Ch 1 active-high, pulldown)<br/>- Bottom row: `PMOD0_4` (pin 7, `AF15`, Ch 0 active-low, pullup), `PMOD0_5` (pin 8, `AF17`, Ch 1 active-low, pullup) |
| **AXI Interrupts (`radio_irqs`)** | 6 IRQs zero-extended to 8 (`IN_BITS=6`) | 6 IRQs zero-extended to 8 (`IN_BITS=6`) | 7 IRQs zero-extended to 8 (`IN_BITS=7`, includes `clockmatrix_i2c/iic2intc_irpt` at `0xa00c0000`) |

---

## 2. Verified Post-Route Utilization and Timing Summary

- **Hardware qualification status:** All three boards (`zcu208`, `zcu216`, `rfsoc4x2`) have verified Vivado 2025.2 post-route timing-closed bitstreams (`0` DRC errors, `0` unsafe CDCs) on the identical 108-module `rtl/core/` and have been demonstrated **live over the air** serving a commercial 5G smartphone:
  - **ZCU208:** Full LitePoint IQFR1-RU M/UC/S-plane conformance (39/39 applicable non-FDD tests, 20/40/100 MHz, bare & RFE), full LOS/NLOS OTA throughput/latency sweeps (`670.7 Mb/s` TCP / `687.3 Mb/s` UDP DL), and 4K 60 fps streaming.
  - **ZCU216:** Live OTA two-way Zoom video call with commercial 5G smartphone (ClockMatrix PTP mode).
  - **RFSoC 4x2:** Live OTA commercial 5G smartphone service in both `clockmatrix` (`8A34001-EVK` on `PMOD1`, `96.1 / 83.5 Mb/s` Speedtest.net) and `gpsdo_gm` (Leo Bodnar `LBE-1421` 10 MHz + 1PPS) modes.

| Metric | ZCU208 (**Unified Shared-PRACH**, Post-Route) | ZCU216 (**Unified Shared-PRACH**, Post-Route) | RFSoC 4x2 (**Unified Shared-PRACH**, Post-Route) |
| :--- | :---: | :---: | :---: |
| **Part** | `xczu48dr-fsvg1517-2-e` | `xczu49dr-ffvf1760-2-e` | `xczu48dr-ffvg1517-2-e` |
| **Vivado Version** | `2025.2` (Physopt postRoute) | `2025.2` (Routed) | `2025.2` (Routed) |
| **CLB LUTs** | **`202,679` (`47.66%`)**<br/>(Logic `154,450`, Mem `48,229`) | **`207,475` (`48.79%`)**<br/>(Logic `155,086`, Mem `52,389`) | **`207,262` (`48.74%`)**<br/>(Logic `154,855`, Mem `52,407`) |
| **CLB Registers (FF)** | **`267,377` (`31.44%`)** | **`270,977` (`31.86%`)** | **`270,898` (`31.85%`)** |
| **CARRY8** | **`5,803` (`10.92%`)** | **`5,827` (`10.96%`)** | **`5,814` (`10.94%`)** |
| **Block RAM Tiles (36 Kb eq.)** | **`500.5` (`46.34%`)** | **`491.0` (`45.46%`)** | **`491.0` (`45.46%`)** |
| **UltraRAM (URAM)** | **`36` (`45.00%`)** | **`36` (`45.00%`)** | **`36` (`45.00%`)** |
| **DSP48E2 Slices** | **`705` (`16.50%`)** | **`710` (`16.62%`)** | **`710` (`16.62%`)** |
| **GTY / MMCM / Bonded IOB** | `1` / `1` / `13` | `1` / `1` / `17` | `2` / `1` / `15` |
| **WNS (Setup @ 245.76 / 390.625 MHz)** | **`0.000 ns`** (0 failing / 1,014,748) | **`+0.002 ns`** (0 failing / 1,049,724) | **`+0.002 ns`** (0 failing / 1,049,770) |
| **WHS (Hold)** | **`+0.004 ns`** (0 failing / 1,013,403) | **`+0.007 ns`** (0 failing / 1,048,375) | **`+0.006 ns`** (0 failing / 1,048,423) |
| **WPWS (Pulse Width)** | **`+0.069 ns`** (0 failing / 342,687) | **`+0.069 ns`** (0 failing / 350,430) | **`+0.069 ns`** (0 failing / 350,371) |
| **DRC Errors / Unsafe CDCs** | `0` / `0` | `0` / `0` | `0` / `0` |
| **Physical Hardware Lab Status** | LitePoint conformance + full OTA sweeps | Live OTA verified (Zoom video call) | Live OTA verified (ClockMatrix + GPSDO) |

---

## 3. AXI-Lite Control Address Map (Shared Across All 3 Boards)

| Base Address | Range | Peripheral | Notes |
| :---: | :---: | :--- | :--- |
| `0xA000_0000` | `256 KB` | `rfdc` (`usp_rf_data_converter`) | RFDC API (`XRFdc`) & MTS control |
| `0xA004_0000` | `64 KB` | `radio_mts_clock` (`clk_wiz`) | `122.88 -> 245.76 MHz` MMCM status & DRP |
| `0xA005_0000` | `64 KB` | `radio_time_command` (`axi_gpio`) | Radio epoch sequence arming |
| `0xA006_0000` | `64 KB` | `radio_time_clock` (`axi_gpio`) | Live GPS/TAI seconds & radio cycle readback |
| `0xA007_0000` | `64 KB` | `radio_arm` (`axi_gpio`) | RF datapath reset release, FIR set selector, & status flags |
| `0xA008_0000` | `64 KB` | `eth_csr` (`radio_eth_csr`) | 25GbE link status, MAC filter, RX/TX counters |
| `0xA009_0000` | `64 KB` | `eth_phc` (`radio_eth_phc`) | IEEE 1588v2 PHC time/frequency & EXTTS control |
| `0xA00A_0000` | `64 KB` | `oru_records` (`axi_fifo_mm_s`) | `grants` (TX) & `status` (RX) 8-word control/telemetry stream |
| `0xA00B_0000` | `64 KB` | `oru_dma` (`axi_dma`) | Scatter-Gather DMA for `ps_rx` / `ps_tx` (PTP & management) |
| `0xA00C_0000` | `64 KB` | `clock_spi_mux` (ZCU208/ZCU216) **or** `clockmatrix_i2c` (RFSoC 4x2) | CLK104 SPI readback mux on ZCU208/216; PMOD1 `axi_iic` on RFSoC 4x2 |
| `0xA00D_0000` | `64 KB` | `timing_monitor` (`radio_timing_monitor`) | Cross-domain frequency counter (`245.76` / `390.625` / `100` / `10 MHz`) |
| `0xA00E_0000` | `64 KB` | `radio_tdd_switch` | Deterministic per-antenna TDD T/R switch windows |

---

## 4. Board-Specific Bring-Up & Bench Notes (PYNQ 4.0.0 / Linux 6.12)

### Linux 6.12 / PYNQ 4.0.0 Notes
- On **PYNQ 4.0.0** (`Linux 6.12.40-xilinx` / `aarch64`), out-of-tree Linux
  kernel drivers targeting the AXI DMA / PHC interface must account for kernel
  6.12 API changes (`<linux/unaligned.h>` replacing `<asm/unaligned.h>`, and
  `struct kernel_ethtool_ts_info` in `.get_ts_info`).
- Clock programming via `xrfclk` and `spidev` requires the board device tree to
  expose `ti,lmk04828` and `ti,lmx2594` (and `xlnx,xps-iic-2.00.a` at
  `0xa00c0000` for RFSoC 4x2 ClockMatrix mode).

### ZCU208 Specifics
- Confirm Bank 67 `VADJ_FMC = 1.8 V` before enabling `lmk_reference` (`M20/L21`
  LVDS -> CLK104 `CLKin2`).
- Connect CLK104 `491.52 MHz` LMX DAC output cable to `DAC2` (`J99/J100`); the
  board-to-board `ADC2`/`DAC0` nets only carry `245.76 MHz` and cannot feed the
  `491.52 MHz` DAC2 pre-PLL distribution.

### ZCU216 Specifics
- Confirm Bank 66 `VADJ_FMC = 1.8 V` for `lmk_reference` (`AY22/BA22` LVDS).
- **XM655 RF cabling compatibility:** ZCU216 uses the identical XM655 RF cables
  and CLK104 `J20/J21 -> J99/J100` (`491.52 MHz`) DAC2 clock cable as ZCU208
  (`DAC230_T2` Ch0/Ch2 on `JHC3`, `ADC226_T2` Ch0/Ch2 on `JHC7`; ZCU216's extra
  odd channels route to `JHC2/4/6/8`).
- **Nyquist Zone 4 RX filter:** ZCU216 uses the XCZU49DR Quad-ADC
  (`1966.08 MSPS`, 8x decimation, Nyquist Zone 4, even zone -> identical
  `+307.02 MHz` NCO sign for `3625.14 MHz` center frequency). Keep an external
  Band n48 bandpass filter on RX to reject images folded from lower Nyquist
  zones, and verify Zone-4 ADC calibration and IQ polarity on the bench.
- **TDD switch GPIO & `TXS0108E` drive caveat:** TDD switch outputs appear
  simultaneously on XM655 `J44` pins 1/3 (`DACIO_00/01`, `F13/F14`, `1.8 V`,
  `12 mA` HDIO; `ADCIO` on `J43` is unused) and ZCU216 `PMOD0` `J46` (`3.3 V`
  via onboard TI `TXS0108E`): active-high on top row pins 1/2 (`PMOD0_0`/`PMOD0_1`,
  `G15`/`G16`, `PULLDOWN`) and complementary active-low directly underneath on
  bottom row pins 7/8 (`PMOD0_4`/`PMOD0_5`, `G13`/`H13`, `PULLUP`) so each
  channel pairs vertically (`0/4` for Ch 0, `1/5` for Ch 1). Because `TXS0108E`
  relies on a weak `10 kOhm` internal pull-up in steady-state high (versus
  `1.15 kOhm` external pull-ups on RFSoC 4x2's `NVT2008`), driving an RFE input
  with a fail-safe pull-down `< 50 kOhm` directly from `J46` causes voltage
  droop regardless of FPGA `DRIVE` strength. Drive low-impedance/pull-down RFE
  select inputs through an active push-pull level shifter/buffer (e.g.,
  `SN74AXC2T45` or `SN74LVC8T245`) from XM655 `J44` pins 1/3 (or buffering
  `J46`).

### RFSoC 4x2 Specifics
- **QSFP28 Lane 1 Split Quad:** TX uses Quad 128 Ch0 (`X0Y4`, `Y35/Y36`) while
  RX uses Quad 128 Ch3 (`X0Y7`, `R38/R39`) per RealDigital V3I1 schematic p. 26.
  `scripts/boards/rfsoc4x2/create_project.tcl` configures this automatically.
- **Mode 1 (`gpsdo_gm`):** Supply `10 MHz` to `J14` (`CLK_IN`) and `1PPS` to
  `J7` (`PPS_IN` -> `AJ13`) from a GPSDO (e.g., Leo Bodnar `LBE-1421`). Verify
  `LMK04828` `STATUS_LD2` (`0x16E=0x3B`) SPI readback and PLL1/PLL2 lock on `J14`.
- **Mode 2 (`clockmatrix`):** Wire Renesas `8A34001-EVK` `J4` to `PMOD1` pins
  1/2/5 (`SCL` `AW13`, `SDA` `AR13`, `GND`) with **`VDD_GPIO = 3.3 V`**
  matching RFSoC 4x2's NVT2008-buffered `PMOD1` header, and feed `Q3/OUT3`
  (`10 MHz` SMA) into `J14`. Optionally wire `PMOD1` pin 3 (`AU13`,
  `24.4140625 MHz` = `390.625 MHz / 16`) to `8A34001-EVK CLK0` for L1 SyncE.
