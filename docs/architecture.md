# O-RU Hardware Architecture (O-RAN 7.2x Split Cat-A, Unified Shared-PRACH Core)

This document describes the hardware architecture of the single-bitstream,
runtime-configurable 20 / 40 / 100 MHz 5G NR O-RAN 7.2x Split Category-A Open
Radio Unit (O-RU) implemented in the modular 108-file core under `rtl/core/`
(manifest `rtl/core/oru_core.f`, top module `siderix_kernel` in
`107_siderix_kernel.v`) and its surrounding board transport and RF Data
Converter (RFDC) subsystem (`rtl/transport/`).

---

## 1. High-Level System Overview

```mermaid
flowchart LR
    subgraph FH["25GbE Fronthaul (390.625 MHz)"]
        GT["GTY 25GBASE-R<br/>(radio_eth_gt25 / eth_pcs)"]
        MAC["25GbE MAC + 1588v2<br/>(radio_eth_mac25)"]
        PHC["PTP Hardware Clock<br/>(radio_eth_phc)"]
        PACK["RX Packer & Framer<br/>(radio_eth_rx_pack / radio_eth_frame)"]
        GT <--> MAC
        PHC --> MAC
        MAC <--> PACK
    end

    subgraph CORE["Unified Shared-PRACH O-RU Core @ 245.76 MHz (rtl/core/)"]
        META["oran_rx_metadata<br/>+ 64B->32B width conv"]
        RX["uplane_rx Classifier<br/>(U-Plane / C-Plane / PTP)"]
        CP["PL C-Plane Engine<br/>(cplane_parse -> cplane_pacer<br/>-> pl_grant_router)"]
        DL["2T DL Pipeline<br/>(BFP9 Decomp -> RE Map<br/>-> 4096-pt IFFT + CP)"]
        UL["2R Unified UL+PRACH Backend<br/>(Shared 4096-pt FFT per ant<br/>-> BFP9 Comp -> Eth Framer)"]
        TXM["eth_tx_merge"]

        META --> RX
        RX -- "msg_type 0x02" --> CP
        RX -- "msg_type 0x00" --> DL
        CP -- "DL Grants" --> DL
        CP -- "UL & PRACH Grants" --> UL
        UL --> TXM
    end

    subgraph RF["RFDC & Sample Boundary @ 245.76 MHz"]
        FIR["Configurable 3-Set FIR Bank<br/>(100 / 20 / 40 MHz)"]
        BOUND["oru_boundary<br/>(Sample Grid, Aligners, TDD Mask)"]
        RFDC["RFSoC RFDC<br/>(2T2R DAC / ADC + MTS)"]
        TDD["radio_tdd_switch<br/>(T/R Switch GPIO)"]
        DL --> FIR --> BOUND --> RFDC
        RFDC --> BOUND --> FIR --> UL
        TDD --> BOUND
    end

    subgraph PS["Zynq UltraScale+ PS (100 MHz AXI)"]
        DMA["AXI DMA (ps_rx / ps_tx)"]
        FIFO["AXI Stream FIFO (grants / status)"]
        CSR["AXI-Lite CSRs (RFDC, PHC, TDD, Timing)"]
        RX -- "PTP / Non-ORAN" --> DMA
        DMA -- "PS TX" --> TXM
        FIFO <--> CP
    end

    PACK <--> META
    TXM --> PACK
```

### Key Architectural Capabilities

- **Single-Bitstream 20 / 40 / 100 MHz Runtime Configurability:** All three
  bandwidths operate at 30 kHz subcarrier spacing (`mu = 1`) on a common
  `122.88 MSPS` baseband grid (`4096`-point FFT/IFFT, `352`/`288` sample cyclic
  prefixes) with `51`, `106`, or `273` active PRBs and a 3-set selectable TX/RX
  channel FIR bank (`constraints/common/fir/{tx,rx}.coe`). Switching bandwidths
  requires only control-plane `ConfigReq` records on `grants` — no bitstream
  reload or FPGA reset.
- **Full FPGA PL C-Plane Termination (`eCPRI msg_type == 0x02`):** Real-time
  O-RAN Control-Plane parsing, window validation, future-symbol pacing, and
  grant dispatch execute entirely in programmable logic, eliminating Linux PS
  scheduling jitter on the C-Plane path.
- **Unified Per-Antenna Shared UL + PRACH Backend:** Rather than
  instantiating four separate 4096-point FFT engines (2 UL + 2 PRACH), the core
  shares **one** 4096-point FFT backend per receive antenna between PUSCH/PUCCH
  Uplink and short-format PRACH (`eAxC 4/5`), paired with a compact 288-sample
  PRACH capture ring (`prach_elements0/1`). This eliminates 20 internal
  processes and 38 channels while keeping **all 44 top-level ports unchanged**
  and imposing zero simultaneous RF capture window penalty.
- **2T2R BFP9 Dynamic Compression:** Both Downlink decompression and
  Uplink/PRACH compression implement O-RAN WG4 9-bit Block Floating Point
  (`udCompHdr = 0x91`, 28 bytes per PRB: 1-byte exponent + 27-byte packed IQ)
  over standard 1500-byte MTU Ethernet VLAN frames.

---

## 2. PL C-Plane Parser, Pacer, and Grant Scheduler

Incoming 25GbE frames pass through `oran_rx_metadata` (`rtl/transport/oran_rx_metadata.v`),
which prepends a 16-byte envelope carrying the hardware IEEE 1588v2 RX arrival
timestamp and exact wire byte length before narrowing from 512-bit to 256-bit
(`eth_rx`).

Inside `rtl/core/` (`108` human-readable, structurally compacted `.v` modules
totaling `163,640` lines: `16` primitives, `2` FFT IP wrappers, `9` named
regular regions, `3` function components, `77` operators/services, and the top
module `107_siderix_kernel.v`), the front-end pipeline operates as follows:

1. **`uplane_rx` Classifier (32 B/beat @ 245.76 MHz):** Inspects L2 MAC/VLAN,
   EtherType (`0xaefe`), and eCPRI message type:
   - `msg_type == 0x00` (IQ Data) -> Downlink antenna 0/1 U-Plane queues.
   - `msg_type == 0x02` (Real-Time Control) -> PL C-Plane parser (`cplane_parse`).
   - Non-O-RAN Ethernet frames (including IEEE 1588v2 PTP `0x88f7` and ARP) ->
     `ps_rx` AXI DMA stream to Linux.
2. **`cplane_parse`:** Parses O-RAN WG4 Section Types **ST0** (idle/guard),
   **ST1** (normal DL/UL IQ), and **ST3** (PRACH with frequency offset and FFT
   length), validates arrival timestamps against configured reception windows
   (`t2a_min_cp_dl` .. `t2a_max_cp_dl`, `t2a_min_cp_ul` .. `t2a_max_cp_ul`),
   tracks per-eAxC sequence continuity (`SeqGapsC`), and applies the symbol
   phase-compensation lookup table.
3. **`cplane_pacer` (Near-Term Bypass + D1 BRAM Park):**
   - Grants targeting symbols within `d1_pacing_lead` (`12` OFDM symbols =
     `105,216` clocks at `245.76 MHz`) take a deterministic zero-jitter bypass.
   - Far-future C-Plane grants (`> 12` symbols ahead) park in BRAM and release
     deterministically when the live air clock reaches the pacing horizon.
4. **`pl_grant_router` & Telemetry:** Dispatches structured grants to the DL
   and shared UL+PRACH engines and aggregates all **22 O-RAN WG4 performance
   counters** across 6 endpoints (`eAxC` DL 0/1, UL 0/1, PRACH 4/5) plus global
   totals, readable atomically on `status` via `SnapshotReq`.

---

## 3. Downlink and Unified UL + PRACH Datapaths

### Downlink (2T)
- Accepts dynamic BFP9 U-Plane packets (supporting multi-fragment and partial
  PRB sections within the `1500 B` MTU) into per-antenna resource-element
  buffers keyed by symbol/section.
- Decompresses 9-bit mantissas + 4-bit shift exponents into 18-bit fixed-point
  complex samples, maps active subcarriers around DC (centered for 51, 106, or
  273 PRBs), executes a Xilinx `xfft:9.1` 4096-point IFFT (`siderix_xfft_fe6888ffd3e64855`),
  prepends the 3GPP cyclic prefix (`352` samples on symbols `0`/`14`, `288`
  samples on all others), and streams `{Q[15:0], I[15:0]}` at `122.88 MSPS`
  (`SAMPLE_PERIOD_CLOCKS = 2` on `245.76 MHz`) to the TX FIR bank (`tx0_fir`,
  `tx1_fir`) and RFDC DACs.

### Shared Uplink + PRACH Backend (2R)
- Receive samples enter from the RFDC ADCs through the selectable 3-set RX FIR
  bank (`rx0_fir`, `rx1_fir`) and `oru_rx_sample` aligners (`24`-bit I/Q packed
  into 48-bit `rx{0,1}_tdata`, wired in parallel to `rx{0,1}_prach_tdata`).
- Dedicated lightweight capture windows strip CP / align PRACH boundaries at
  the exact air-clock trigger offset (`+204` clocks), then feed the **shared
  per-antenna 4096-point FFT backend** (2 FFT instances total across both RX
  antennas for UL + PRACH combined).
- Frequency-domain PRBs are extracted (using `startPrb`/`numPrb` for ST1 UL and
  `freqOffset` bin mapping for ST3 PRACH), BFP9-compressed (`udCompHdr = 0x91`),
  framed with VLAN/eCPRI/O-RAN headers (`eAxC 0/1` for UL, `eAxC 4/5` for
  PRACH), and multiplexed with PS TX frames (`ps_tx`) through `eth_tx_merge`
  onto `eth_tx`.

---

## 4. Clock Domains and Cross-Domain Boundaries

All cross-clock transfers use declared Xilinx Parameterized Macros (`XPM_CDC`,
`XPM_FIFO`), Vivado SmartConnect bridges, or scoped `ptp_clock_cdc.tcl`
datapath constraints. Post-route signoff enforces **zero unsafe clock
interactions** (`report_clock_interaction`) and **zero unconstrained endpoints**.

| Clock Domain | Nominal Frequency | Period | Source | Subsystems |
| :--- | :---: | :---: | :--- | :--- |
| **Radio / Core (`clk_out1_oru_radio_mts_clock_0`)** | `245.76 MHz` | `4.069 ns` | MMCM doubling `122.88 MHz` LMK04828 `PL_CLK` (`radio_mts_pl_clock`) | Unified `oru` core, `oran_rx_metadata`, TX/RX FIR banks, `oru_boundary`, `radio_timebase`, `radio_tdd_switch`, RFDC AXIS, DMA datapath |
| **25GbE RX (`rxoutclk_out[0]`)** | `390.625 MHz` | `2.560 ns` | GTY Quad 128 RX recovered clock (`25.78125 Gbps / 66`) | `xxv_ethernet` PCS RX, `radio_eth_mac25` RX, `radio_eth_rx_pack`, `radio_eth_frame` RX FIFO write side |
| **25GbE TX (`txoutclk_out[0]`)** | `390.625 MHz` | `2.560 ns` | GTY Quad 128 TX clock from `156.25 MHz` QPLL0 | `xxv_ethernet` PCS TX, `radio_eth_mac25` TX, `eth_tx_fifo` read side |
| **PS / AXI Control (`clk_pl_0`)** | `100.000 MHz` | `10.000 ns` | Zynq UltraScale+ PS `PL_CLK0` | Primary AXI SmartConnect, `radio_mts_clock` DRP, `timing_monitor`, `clock_spi_mux` / `clockmatrix_i2c`, GTY DRP/freerun |
| **Cleaned Reference (`cleaned_reference`, ZCU208/ZCU216)** | `10.000 MHz` | `100.000 ns` | Renesas `8A34001` ClockMatrix `Q3` DCO | Asynchronous `clock_group`; forwarded via `synce_clock_route` to CLK104 `LMK04828 CLKin2` |

### Reset Architecture
- `ps_reset` releases the always-running `100 MHz` PS control island
  independently of the radio clock so Linux can configure the ClockMatrix,
  CLK104 `LMK04828`/`LMX2594`, and `radio_mts_clock` before radio logic starts.
- `radio_mts_clock/locked` crosses into the PS domain via `xpm_cdc_single`
  (`radio_ready`), releasing `radio_control_reset`; the resulting reset crosses
  into the `245.76 MHz` radio domain via `xpm_cdc_async_rst`
  (`radio_control_reset_sync`, asynchronous assert / synchronous release).
- RF sample flow releases deterministically on the next integer GPS second
  boundary via `radio_phase_epoch` + `oru_sample_grid`, keeping RFDC MTS phase
  repeatable across restarts.

---

## 5. TDD Framing and O-RAN Fronthaul Timing Budget

The reference operating profile (`deploy/profiles/carrier_20_40_100mhz.json`,
`deploy/profiles/ru_timing_profile.json`) targets 3GPP Band `n48` / `n78`
(`3550–3700 MHz`) with 30 kHz SCS (`500 us` slot, `14` symbols/slot) and a
`5 ms` `DDDDDDDSUU` TDD frame (`7` DL slots, `1` special slot `6D:4G:4U`,
`2` UL slots):

| Window / Parameter | Value | Hardware Notes |
| :--- | :---: | :--- |
| **`t2a_min_up`** | **`100 us`** (`24,576` CC) | Minimum DL U-Plane arrival lead before air time (`68 us` DL preparation budget + margin) |
| `t2a_max_up` | `390 us` (`95,846` CC) | Maximum DL U-Plane arrival lead (with `256`-symbol pending capacity) |
| `t2a_min_cp_dl` / `t2a_max_cp_dl` | `266 us` .. `556 us` | DL C-Plane reception window (`t1a_min_cp_dl = 286 us` at O-DU with `<= 20 us` T12) |
| `t2a_min_cp_ul` / `t2a_max_cp_ul` | `252 us` .. `522 us` | UL & PRACH C-Plane reception window |
| `ta3_min` / `ta3_max` | `50 us` .. `450 us` | UL & PRACH BFP9 U-Plane transmission window after air time |
| Hardware Trigger Offsets | DL `-276` CC, UL/PRACH `+204` CC | Measured FIR + RFDC boundary group delay compensation at `245.76 MHz` |
| TDD T/R Switch (`radio_tdd_switch`) | Deterministic per-antenna window | Controls external front-end PA/LNA switch pads (`50 ns` clock-to-pad `set_max_delay`) and mutes TX DAC samples outside active DL windows (`tx_window` / `playout_permit`) |
