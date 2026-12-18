# SORU: An Open-Source 5G O-RU Compiled with Siderix

<p align="center">
  <a href="https://arxiv.org/abs/2612.09502"><img src="https://img.shields.io/badge/arXiv-2612.09502-B31B1B.svg" alt="arXiv:2612.09502"></a>
  <a href="https://siderix.github.io/soru/soru-paper.pdf"><img src="https://img.shields.io/badge/Paper-PDF-B31B1B.svg" alt="Paper PDF"></a>
  <a href="https://github.com/siderix/soru/releases/latest"><img src="https://img.shields.io/badge/Releases-Prebuilt_Board_Zips-2DA44E.svg" alt="Prebuilt Board Deployment Zips"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/License-GPLv3%2B-blue.svg" alt="License: GPL-3.0-or-later"></a>
  <a href="THIRD-PARTY-NOTICES.md"><img src="https://img.shields.io/badge/Kernel_Driver-GPLv2--only-informational.svg" alt="Kernel Driver: GPL-2.0-only"></a>
  <img src="https://img.shields.io/badge/O--RAN-Split_7.2x_Cat--A-0072B2.svg" alt="O-RAN Split 7.2x Cat-A">
  <img src="https://img.shields.io/badge/Carriers-20_%2F_40_%2F_100_MHz_TDD-009E73.svg" alt="20/40/100 MHz TDD">
  <img src="https://img.shields.io/badge/Boards-ZCU208_%7C_ZCU216_%7C_RFSoC_4x2-D55E00.svg" alt="Supported Boards">
  <img src="https://img.shields.io/badge/Vivado-2025.2-56B4E9.svg" alt="Vivado 2025.2">
  <a href="https://siderix.io"><img src="https://img.shields.io/badge/Compiled_with-Siderix-black.svg" alt="Compiled with Siderix"></a>
</p>

<p align="center">
  <img src="docs/assets/soru_demo.jpg" alt="SORU over-the-air 5G demonstration setup on AMD ZCU208 RFSoC serving a commercial 5G smartphone" width="90%">
  <br>
  <em>Over-the-air 5G standalone (SA) testbed: <strong>SORU</strong> on AMD ZCU208 RFSoC (CLK104 + XM655 + custom dual-chain sub-6 GHz RF frontends + n48 BPFs) connected over 25 GbE Open Fronthaul to an NVIDIA Jetson AGX Orin running unmodified OCUDU O-CU/O-DU and Open5GS, serving a commercial 5G smartphone.</em>
</p>

**SORU** (*Siderix O-RU*) is an open-source **5G Open RAN (O-RAN) Split 7.2x Radio Unit** implemented on a single RFSoC board (**ZCU208**, **ZCU216**, or **RealDigital RFSoC 4x2**). Built with [Siderix](https://siderix.io), an automated software-to-hardware compilation and verification framework, SORU compiles from standard Rust into the complete radio unit, including the real-time control, user, management, and synchronization planes alongside the low-PHY datapath, without hand-written RTL. It passes the applicable non-FDD O-RAN conformance suite across the M-, UC-, and S-planes on a LitePoint IQFR1-RU tester with a single bitstream configurable across **20, 40, and 100 MHz** carriers via the standard M-plane, and serves commercial 5G smartphones over the air with unmodified OCUDU at up to **670.7 Mb/s TCP** (**687.3 Mb/s UDP**) downlink with **14.8–20.3 ms** core RTT and zero-drop 4K 60 fps video streaming. See the **[SORU Paper](https://arxiv.org/abs/2612.09502)** ([hosted PDF](https://siderix.github.io/soru/soru-paper.pdf)) for full evaluation details, or download ready-to-deploy board archives from **[GitHub Releases](https://github.com/siderix/soru/releases/latest)**.

<p align="center">
  <a href="https://wqz.me/soru-video">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="docs/assets/soru_youtube_dark.png">
      <img src="docs/assets/soru_youtube_light.png" alt="Watch the SORU demo video on YouTube: Siderix compiles AI-written Rust into the O-RU on an RFSoC, which serves a commercial 5G phone over the air" width="100%">
    </picture>
  </a>
</p>

---

## Key Features

| Category | Specification |
| :--- | :--- |
| **O-RAN Split & Class** | Open Fronthaul Split 7.2x Category A (`eCPRI` rev. 1, EtherType `0xAEFE`) |
| **Carrier Bandwidths** | **20 / 40 / 100 MHz** TDD (`51` / `106` / `273` PRBs), `30 kHz` SCS (`μ = 1`), single bitstream |
| **Runtime Reconfiguration** | Zero-reset switching across 20, 40, and 100 MHz via standard **M-plane** (`NETCONF/YANG`) |
| **Antenna & Grid** | **2T2R** (`eAxC 0, 1` DL/UL; `eAxC 4, 5` PRACH), `122.88 MSPS`, unified `4096`-pt FFT/IFFT |
| **Shared UL + PRACH Backend** | 1 shared `4096`-pt FFT backend per RX antenna + 288-sample PRACH ring (no dedicated PRACH FFT) |
| **PL C-Plane Termination** | Full FPGA hardware termination (`msg_type 0x02`, **ST0 / ST1 / ST3**), window checks, BRAM pacer |
| **IQ Compression** | Dynamic & static **BFP9** (`udCompHdr = 0x91`), **BFP14**, and **UNC16** |
| **Fronthaul Link** | **25GBASE-R** (`25 GbE`, FEC off, autoneg off, MTU `1500 B`, VLAN `5`, multi-fragment PRB reassembly) |
| **Channel Filtering** | 3-set selectable TX/RX channel FIR bank (`100 / 20 / 40 MHz` `.coe` coefficients) |
| **TDD T/R Switch Control** | Deterministic per-antenna FPGA GPIO (`radio_tdd_switch`), active-high & complementary fail-safe RX reset |
| **S-Plane Synchronization** | **ITU-T G.8275.1** LLS-C1 PTP client (ClockMatrix `8A34001`) or GPSDO `clockClass 6` PTP server (`RFSoC 4x2`) |
| **M-Plane Stack** | `sysrepo` / `netopeer2` SSH (`:830`), Call Home, `o-ran-fm`, `o-ran-pm` (22 WG4 counters), A/B SWM, NACM |
| **Linux Host Software** | `GPL-2.0-only` `ofh-ru` netdev + PHC kernel driver (Linux `5.15`–`6.12`), C++ `ru_daemon`, Python deploy stack |
| **O-DU / 5GC Interop** | Verified with unmodified **OCUDU** (`release_26_10`) on Jetson AGX Orin + **Open5GS 2.7.7** |
| **Modular Core RTL** | **108** human-readable `.v` files (`163,640` lines, `-59.6%` vs flat RTL), identical across all 3 boards |
| **Verification Suite** | 6 standalone self-checking Vivado Xsim testbenches (`tb_oru_core.sv` + 5 transport/timing TBs) |

---

## Multi-Board Live Over-the-Air Setups

All three Gen-3 RFSoC platforms share the **exact same 108-module `rtl/core/`** (`oru_core.f`, top `107_siderix_kernel.v`, 44-port boundary) and have been demonstrated over the air serving a commercial 5G smartphone:

<table>
  <tr>
    <td align="center" width="33%">
      <img src="docs/assets/demo_zcu216.jpg" alt="SORU on AMD ZCU216" width="100%"><br>
      <strong>AMD ZCU216</strong> (<code>XCZU49DR</code>)<br>
      <sub>Two-way live Zoom video call (ClockMatrix PTP)</sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/assets/demo_rfsoc4x2_cm.jpg" alt="SORU on RFSoC 4x2 with ClockMatrix" width="100%"><br>
      <strong>RFSoC 4x2 + ClockMatrix</strong> (<code>XCZU48DR</code>)<br>
      <sub>External <code>8A34001-EVK</code> via PMOD1 (96.1 / 83.5 Mb/s*)</sub>
    </td>
    <td align="center" width="33%">
      <img src="docs/assets/demo_rfsoc4x2_gpsdo.jpg" alt="SORU on RFSoC 4x2 with GPSDO" width="100%"><br>
      <strong>RFSoC 4x2 + GPSDO</strong> (<code>XCZU48DR</code>)<br>
      <sub>10 MHz + 1PPS GPSDO PTP server (<code>clockClass 6</code>)</sub>
    </td>
  </tr>
</table>

<sub>*RFSoC 4x2 Speedtest.net run was limited by the laboratory host's upstream internet backhaul. See [docs/boards.md](docs/boards.md) for full hardware, pinout, and clocking differences.</sub>

---

## FPGA Utilization & Post-Route Timing (Vivado 2025.2)

All three devices share the identical Gen-3 RFSoC PL die (`425,280` LUTs, `850,560` FFs, `1,080` BRAM36, `80` URAM288, `4,272` DSP48E2, `-2-e`). Post-route signoff closes timing across the `245.76 MHz` radio, `390.625 MHz` 25GbE, and `100 MHz` PS clock domains with **zero failing endpoints, zero DRC errors, and zero unsafe CDCs**.

| Resource / Metric | O-RU Core (`rtl/core/`) | ZCU208 (Full) | ZCU216 (Full) | RFSoC 4x2 (Full) |
| :--- | :---: | :---: | :---: | :---: |
| **FPGA Part** | Shared (`XCZU48/49DR`) | `xczu48dr-fsvg1517-2-e` | `xczu49dr-ffvf1760-2-e` | `xczu48dr-ffvg1517-2-e` |
| **CLB LUTs** | **144,101** (`33.9%`) | **202,679** (`47.7%`) | **207,475** (`48.8%`) | **207,262** (`48.7%`) |
| **CLB Registers (FF)** | **179,832** (`21.1%`) | **267,377** (`31.4%`) | **270,977** (`31.9%`) | **270,898** (`31.9%`) |
| **CARRY8** | — | `5,803` (`10.9%`) | `5,827` (`11.0%`) | `5,814` (`10.9%`) |
| **BRAM (36 Kb eq.)** | **300.0** (`27.8%`) | **500.5** (`46.3%`) | **491.0** (`45.5%`) | **491.0** (`45.5%`) |
| **UltraRAM (URAM)** | **36** (`45.0%`) | **36** (`45.0%`) | **36** (`45.0%`) | **36** (`45.0%`) |
| **DSP48E2** | **184** (`4.3%`) | **705** (`16.5%`) | **710** (`16.6%`) | **710** (`16.6%`) |
| **WNS / WHS / WPWS** | — | `0.000` / `+0.004` / `+0.069 ns` | `+0.002` / `+0.007` / `+0.069 ns` | `+0.002` / `+0.006` / `+0.069 ns` |
| **DRC / Unsafe CDC** | — | `0` / `0` | `0` / `0` | `0` / `0` |
| **Lab Verification** | Xsim + LitePoint + OTA | LitePoint + Full OTA | Live OTA (Zoom call) | Live OTA (CM + GPSDO) |

---

## Conformance & Over-the-Air Highlights

Measured on AMD ZCU208 (Band `n48`/`n78`, `3550–3700 MHz`, `30 kHz` SCS, `7D1S2U` `5 ms` TDD):

| Benchmark | Result | Condition |
| :--- | :--- | :--- |
| **O-RAN WG4 Conformance** | **39 / 39** applicable non-FDD entries PASS | LitePoint IQFR1-RU, 20 / 40 / 100 MHz, bare & RFE (28/28 M-plane) |
| **DL 1024-QAM EVM (100 MHz)** | **`1.00%`** bare · **`1.07–1.13%`** RFE | Nominal `-12.2 dBFS` (3GPP limit `2.5%`) |
| **UL Sensitivity Gain (RFE)** | **`+13` to `+15 dB`** across 1024-QAM / 256-QAM / QPSK | Custom dual-chain sub-6 GHz RFE (`~9 dB` TX / `~12 dB` RX gain) |
| **DL `T2a_min_up` Floor** | **`73.5 μs`** verified (`100 μs` advertised) | 100 MHz, `1500 B` MTU multi-fragment reception |
| **UL / PRACH `Ta3` Mean** | **`112.9–123.8 μs`** UL · **`111.8 μs`** PRACH | Window `50–450 μs` (`> 324 μs` headroom) |
| **S-Plane PTP Lock** | **`1.66 ns` RMS** (`4 ns` peak) · **`30 s`** holdover | G.8275.1 LLS-C1, 42-min wander: `+0.13 ppb` (RFE) |
| **Peak OTA Downlink** | **`670.7 Mb/s` TCP** · **`687.3 Mb/s` UDP** | 100 MHz 2T2R LOS, commercial 5G smartphone |
| **Peak OTA Uplink** | **`106.2 Mb/s` TCP** · **`108.2 Mb/s` UDP** | 100 MHz 1-layer UE ceiling (`2.5×` NLOS gain w/ 2T2R MRC) |
| **Core ICMP RTT / 4K Video** | **`14.8–20.3 ms`** mean RTT · **0 dropped frames** | 4K `60 fps` streaming across `16,256` rendered frames |

---

## Architecture Overview

<p align="center">
  <img src="docs/assets/soru_architecture.png" alt="SORU hardware and software architecture overview" width="95%">
  <br>
  <em><strong>SORU architecture:</strong> real-time Open Fronthaul C/U-plane, grant pacing, BFP9/14/UNC16 codecs, 4096-pt OFDM/PRACH transforms, and timed RF playout/capture execute in the Siderix-compiled FPGA core (<code>rtl/core/</code>), while embedded Linux handles NETCONF/YANG M-plane, telemetry, and IEEE 1588v2 PTP synchronization. See <a href="docs/architecture.md">docs/architecture.md</a> for full details.</em>
</p>

---

## Sub-6 GHz RF Frontend PCB

For over-the-air operation, SORU pairs each RFSoC DAC/ADC channel with a custom single-antenna wideband (**0.05–6 GHz**) TDD RF frontend PCB driven directly by the FPGA `radio_tdd_switch` schedule. Fabricated on a 4-layer `RO4350B` substrate (`45 × 72.7 mm`, ~$100/unit in a 20-board batch), the module integrates a TX amplifier (`PHA-1H+`), RX LNA (`PSA2-6+`), `HMC536LP2E` SPDT T/R switch with single-line fail-safe-to-RX control logic, and low-noise `5 V` power regulation via USB-C or a 2-pin header. Swapping external bandpass filters and antennas adapts the same PCB across sub-6 GHz 5G NR bands (e.g., `n48`/`n78`).

This RF frontend PCB was developed as part of the Houdini SDR platform under the NSF PAWR initiative. Its open-source design files (Altium project, schematic, and fabrication and assembly outputs) are available at **[Houdini-sdr/pcb_sub6RFE_txrxboard](https://github.com/Houdini-sdr/pcb_sub6RFE_txrxboard)**.

<table>
  <tr>
    <td align="center" width="44%">
      <img src="docs/assets/sub6_rfe_pcb.jpg" alt="Custom sub-6 GHz TDD RF frontend PCB (Ver. B)" width="100%"><br>
      <em>Sub-6 GHz RF frontend PCB (Ver. B)</em>
    </td>
    <td width="56%">
      <table>
        <thead>
          <tr><th align="left">Parameter</th><th align="left">Specification</th></tr>
        </thead>
        <tbody>
          <tr><td><strong>Frequency Range</strong></td><td><code>0.05–6 GHz</code> (band set by external BPF)</td></tr>
          <tr><td><strong>TX Amplifier &amp; Gain</strong></td><td>Mini-Circuits <code>PHA-1H+</code> · <code>~9 dB</code> typ. @ <code>3.6 GHz</code></td></tr>
          <tr><td><strong>RX Amplifier &amp; Gain</strong></td><td>Mini-Circuits <code>PSA2-6+</code> · <code>~12 dB</code> typ. @ <code>3.6 GHz</code></td></tr>
          <tr><td><strong>T/R Switch</strong></td><td>Analog Devices <code>HMC536LP2E</code> SPDT</td></tr>
          <tr><td><strong>T/R Control &amp; Idle</strong></td><td>Single line, <code>2.5–5 V</code> logic · fail-safe <strong>receive</strong> idle</td></tr>
          <tr><td><strong>Power Supply</strong></td><td><code>5 V</code> USB-C or 2-pin header (<code>~0.21 A</code> per board)</td></tr>
          <tr><td><strong>PCB Stackup &amp; Size</strong></td><td>4-layer Rogers <code>RO4350B</code> · <code>45 × 72.7 mm</code></td></tr>
          <tr><td><strong>Open-Source Release</strong></td><td><a href="https://github.com/Houdini-sdr/pcb_sub6RFE_txrxboard">Houdini-sdr/pcb_sub6RFE_txrxboard</a></td></tr>
        </tbody>
      </table>
    </td>
  </tr>
</table>

---

## Quick Start

### Prebuilt Board Deployment Packages ([GitHub Releases](https://github.com/siderix/soru/releases/latest))

Ready-to-deploy `.zip` archives (prebuilt bitstream + HWH, static `aarch64` `ru_daemon`, Linux kernel driver sources, NETCONF/YANG M-plane stack, 20/40/100 MHz profiles, and Jetson Orin O-DU RT kit) are published on **[GitHub Releases](https://github.com/siderix/soru/releases/latest)**:

| Board | Part | Sync Modes | Deployment Zip |
| :--- | :--- | :--- | :--- |
| **AMD ZCU208** | `xczu48dr-fsvg1517-2-e` | ClockMatrix `8A34001` PTP | [soru-v1.0.0-zcu208.zip](https://github.com/siderix/soru/releases/latest/download/soru-v1.0.0-zcu208.zip) |
| **AMD ZCU216** | `xczu49dr-ffvf1760-2-e` | ClockMatrix `8A34001` PTP | [soru-v1.0.0-zcu216.zip](https://github.com/siderix/soru/releases/latest/download/soru-v1.0.0-zcu216.zip) |
| **RealDigital RFSoC 4x2** | `xczu48dr-ffvg1517-2-e` | GPSDO (`gpsdo_gm`) or external `8A34001-EVK` (`clockmatrix`) | [soru-v1.0.0-rfsoc4x2.zip](https://github.com/siderix/soru/releases/latest/download/soru-v1.0.0-rfsoc4x2.zip) |

Checksums: [SHA256SUMS.txt](https://github.com/siderix/soru/releases/latest/download/SHA256SUMS.txt). After unzipping on the board, verify package digests with `python3 run_first.py --verify-only /var/tmp/soru-verify` and follow the archive's `README.md` (ZCU208/ZCU216 require supplying AMD BoardUI's `8A34001_20191007_100MHz_CLK0_156MHz.txt` via `ORU_CLOCKMATRIX_PROFILE`).

### 1. Standalone RTL Simulation (Vivado Xsim 2025.2)

```bash
./sim/run_xsim.sh unit   # 5 fast transport/timing subsystem tests (~1 min)
./sim/run_xsim.sh core   # Full 108-file O-RU core + Xilinx xfft:9.1 testbench
./sim/run_xsim.sh all    # All 6 self-checking testbenches (pass --wave for .wdb)
```

### 2. Vivado Block-Design Validation & Bitstream Build

Requires Vivado 2025.2 with UltraScale+ RFSoC support (no separate 25GbE IP license key needed — see [docs/bitstream-and-timing.md](docs/bitstream-and-timing.md#1-prerequisites-and-licensing); RealDigital board files for `rfsoc4x2`):

```bash
export XILINXD_LICENSE_FILE="/path/to/license.lic"  # standard Vivado license (if needed)

# Validate block design only (zcu208 | zcu216 | rfsoc4x2)
./scripts/run_build.sh zcu208 build/zcu208 validate

# Full timing-closed bitstream + HWH generation (with optional IP cache)
./scripts/run_build.sh zcu208   build/zcu208   bitstream default /var/tmp/soru-ip-cache
./scripts/run_build.sh zcu216   build/zcu216   bitstream default /var/tmp/soru-ip-cache
./scripts/run_build.sh rfsoc4x2 build/rfsoc4x2 bitstream default /var/tmp/soru-ip-cache
```

### 3. Host Software, Repository Checks & End-to-End 5G Cell

```bash
# Repository hygiene, license/SPDX, link, and syntax checks
python3 scripts/check_repo.py

# Build C++ ru_daemon & run unit tests (requires OCUDU release_26_10 clone matching sw/ru/ocudu.pin)
OCUDU_ROOT=/path/to/ocudu ./sw/ru/build.sh /tmp/soru-ru-build

# On the RFSoC board (PYNQ / Linux 5.15–6.12): kernel driver & NETCONF/YANG M-plane stack
./sw/kernel/build_driver.sh /var/tmp/soru-driver-build
./sw/mplane/build_stack.sh /opt/siderix-nr/mplane-stack

# Generate aligned OCUDU gnb-sa.yml + Open5GS 2.7.7 configs + SIM/UE records
python3 sw/du/oran_config.py generate \
  --config sw/ru/ru_config_100mhz.json --deployment sw/ru/ru_deployment.json \
  --gnb-out /var/tmp/soru-e2e/gnb-ofh.yml --activation-out /var/tmp/soru-e2e/activation.json \
  --e2e-out /var/tmp/soru-e2e/overlays
```

> **RF & Security Note:** Band `n48`/`n78` (`3550–3700 MHz`) is regulated spectrum — use conducted cabling with appropriate attenuation or an authorized enclosure/license before transmitting. Change the default M-plane NETCONF password (`oranuser` / `o-ran-password`) before any networked deployment (see [SECURITY.md](SECURITY.md)).

---

## Repository Map

| Path | Description |
| :--- | :--- |
| `rtl/core/` | 108-module Siderix-compiled O-RU core (`163,640` lines, manifest `oru_core.f`, top `107_siderix_kernel.v`, [port reference](rtl/core/oru_core_ports.md)) |
| `rtl/transport/` | 25GbE PHY/MAC/PHC (`eth25g/`), O-RAN RX metadata envelope, RFDC boundary, 3-set FIR bank, TDD switch, timebase, timing monitor |
| `rtl/boards/` | Per-board helper RTL (`common`, `zcu208`, `zcu216`, `rfsoc4x2`: SyncE clock routing/dividers, IRQ extenders; `oru_wrapper.v` generated at build time) |
| `constraints/` | Shared XDC/Tcl (`phy.xdc`, `radio_mts.xdc`, `ptp_clock_cdc.tcl`), multi-BW FIR `.coe` filters, per-board pinouts, clocks, TDD, HDGC hooks |
| `scripts/` | Relocatable Vivado Tcl flows (`build_bitstream.tcl`, `package_ips.tcl`, `vendor_xfft.tcl`, `impl_flow.tcl`, `timing_closure.tcl`, `run_build.sh`, `check_repo.py`) |
| `sim/` | 6 standalone self-checking Vivado Xsim testbenches (`tb_oru_core.sv` + 5 subsystem TBs) and runners (`run_xsim.sh`, `run_xsim.tcl`) |
| `sw/kernel/` | `GPL-2.0-only` Linux `5.15`–`6.12` `ofh-ru` netdev + IEEE 1588v2 PHC + ClockMatrix/GPSDO driver (`siderix_oru_net.c`) |
| `sw/ru/` | C++17 `ru_daemon`, OFH trace/vector tools, OCUDU codec patches (`patches/`), configs, and unit/loopback tests ([README](sw/ru/README.md)) |
| `sw/mplane/` | O-RAN WG4 NETCONF/YANG M-plane server (`ru_mplane.py`), pinned CESNET build recipe, vendored BSD YANG models ([INSTALL](sw/mplane/INSTALL.md)) |
| `sw/deploy/` | Multi-board RFDC/MTS, ClockMatrix/CLK104/RFSoC 4x2 clock drivers, G.8275.1 PTP/GPSDO sync, TDD control, tests ([README](sw/deploy/README.md)) |
| `sw/du/` | Jetson AGX Orin O-DU/O-CU + Open5GS 2.7.7 bring-up & config generator ([README](sw/du/README.md), [E2E-PLAN](sw/du/E2E-PLAN.md)) |
| `deploy/` | Board clock register profiles (`clocks/`), reference 20/40/100 MHz profiles (`profiles/`), O-DU reference setup ([README](deploy/README.md)) |
| `docs/` | [architecture.md](docs/architecture.md) · [boards.md](docs/boards.md) · [simulation.md](docs/simulation.md) · [bitstream-and-timing.md](docs/bitstream-and-timing.md) · [e2e-orin-5gc.md](docs/e2e-orin-5gc.md) · [siderix_soru.md](docs/siderix_soru.md) |
| Metadata | [AGENTS.md](AGENTS.md) · [CONTRIBUTING.md](CONTRIBUTING.md) · [SECURITY.md](SECURITY.md) · [CITATION.cff](CITATION.cff) · [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) |

---

## Citation

If you use SORU in academic or industrial work, please cite the accompanying **[arXiv paper](https://arxiv.org/abs/2612.09502)** ([hosted PDF](https://siderix.github.io/soru/soru-paper.pdf); see [CITATION.cff](CITATION.cff)):

```bibtex
@article{zhao2026soru,
  title         = {{SORU}: An Open-Source {5G} {O-RU} Compiled with {Siderix}},
  author        = {Zhao, Wuqiong and Zhang, Xinyu},
  journal       = {arXiv preprint arXiv:2612.09502},
  year          = {2026},
  eprint        = {2612.09502},
  archivePrefix = {arXiv},
  doi           = {10.48550/arXiv.2612.09502},
  url           = {https://arxiv.org/abs/2612.09502}
}
```

---

## License

- **SORU RTL, build scripts, simulation suite, userspace software, and documentation:** Copyright (c) 2026 SORU Contributors @ UCSD. Licensed under the **GNU General Public License v3.0 or later (`GPL-3.0-or-later`)** — see [LICENSE](LICENSE).
- **Linux kernel driver (`sw/kernel/siderix_oru_net.c`, `oru_dco.h`):** Licensed under **`GPL-2.0-only`** for Linux kernel compatibility — see [LICENSES/GPL-2.0-only.txt](LICENSES/GPL-2.0-only.txt). Shared ABI header `sw/kernel/oran_record.h` and `record_test.c` are **`GPL-2.0-or-later`**.
- **Third-party components:** Retained under their original GPL-3.0-compatible permissive licenses (`verilog-ethernet` MIT, AMD/Xilinx RFClk & `RFSoC-MTS` MIT, O-RAN Alliance `BSD-3-Clause` YANGs, IETF Simplified BSD YANGs). Compiler frontend sources, O-RAN Alliance specification PDFs, external upstream packages (OCUDU, CESNET stack, Open5GS), and AMD/Xilinx Vivado IP cores are excluded. See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md) for the complete license matrix and attribution texts.
