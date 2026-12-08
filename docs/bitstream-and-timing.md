# Bitstream Generation and Timing Optimization Guide

This guide explains how to build timing-closed bitstreams (`oru.bit` and
`oru.hwh`) for **ZCU208**, **ZCU216**, and **RFSoC 4x2** from this repository
using AMD/Xilinx Vivado, and documents the exact constraints, directives, and
signoff procedures required to close timing at `245.76 MHz` (radio core) and
`390.625 MHz` (25GbE fronthaul).

---

## 1. Prerequisites and Licensing

- **Vivado Version:** Tested and verified on **AMD/Xilinx Vivado 2025.2** (Linux
  64-bit).
- **Board Definition Files:**
  - `zcu208` and `zcu216`: Built into Vivado (`xilinx.com:zcu208:part0:2.0`,
    `xilinx.com:zcu216:part0:2.0`).
  - `rfsoc4x2`: Install RealDigital's RFSoC 4x2 board files
    (`realdigital.org:rfsoc4x2:part0:1.0`) into your Vivado `board_files` search
    path so Zynq UltraScale+ PS presets apply cleanly.
- **Vivado IP Licensing for Bitstream Generation:**
  - **10G/25G Ethernet Subsystem (`xxv_ethernet:5.0`, standalone `BASE-R` PCS/PMA)**:
    Configured with `CORE = Ethernet PCS/PMA 64-bit`, `BASE_R_KR = BASE-R`,
    `INCLUDE_AUTO_NEG_LT_LOGIC = None`, `INCLUDE_FEC_LOGIC = 0`, and
    `INCLUDE_RSFEC_LOGIC = 0` (SORU uses its own open-source `radio_eth_mac25` MAC).
    Per AMD/Xilinx PG210 and Vivado 2025.2 IP metadata, standalone `BASE-R` PCS/PMA
    is included at **no charge without any additional IP license key** (separate from
    the `cmac_usplus` 100G no-charge license). During IP generation, Vivado may still
    print benign `IP_Flow 19-650` `Design_Linking` notices for the unused
    `xxv_eth_mac_pcs` and `xxv_eth_basekr` feature keys; those do not block
    `write_bitstream` unless you enable the Xilinx Ethernet MAC or `BASE-KR` options
    (which require a separate paid or hardware-evaluation license).
  - **RFSoC RF Data Converter (`usp_rf_data_converter:2.6`)**, **Fast Fourier
    Transform (`xfft:9.1`)**, **FIR Compiler (`fir_compiler:7.2`)**, and
    **GTY Transceiver Wizard (`gtwizard_ultrascale:1.7`)**: Included with
    standard Vivado Enterprise/ML device support for UltraScale+ RFSoC (point
    `XILINXD_LICENSE_FILE` to your standard Vivado license server/file if needed).
- **Host Resources:** Recommended `>= 64 GB` RAM and `>= 16` CPU cores. A full
  cold build (IP packaging + OOC synthesis + placement + routing + signoff)
  typically takes 1.5–3 hours; reusing a persistent Vivado IP cache cuts
  subsequent builds substantially.

---

## 2. Step-by-Step Bitstream Build Commands

All paths in `scripts/` are self-relocating relative to the script directory —
no editing of absolute paths is required.

### Option A: Using the Shell Wrapper (`scripts/run_build.sh`)

```bash
# Ensure Vivado is on PATH (or export VIVADO_BIN=/path/to/vivado)
export XILINXD_LICENSE_FILE="/path/to/licenses.lic:2100@license-server"

# 1. Fast block-design validation only (no synthesis/route; ~5 minutes)
./scripts/run_build.sh zcu208   build/zcu208   validate
./scripts/run_build.sh zcu216   build/zcu216   validate
./scripts/run_build.sh rfsoc4x2 build/rfsoc4x2 validate

# 2. Full timing-closed bitstream generation (default production profile)
./scripts/run_build.sh zcu208   build/zcu208   bitstream default /var/tmp/soru-ip-cache
./scripts/run_build.sh zcu216   build/zcu216   bitstream default /var/tmp/soru-ip-cache
./scripts/run_build.sh rfsoc4x2 build/rfsoc4x2 bitstream default /var/tmp/soru-ip-cache
```

### Option B: Direct Vivado Batch Invocation

```bash
vivado -mode batch -nojournal -log build/zcu208/vivado_build.log \
  -source scripts/build_bitstream.tcl \
  -tclargs zcu208 build/zcu208 bitstream default /var/tmp/soru-ip-cache
```

### Build Stages & Outputs

| Stage Argument | What Runs | Primary Outputs (`<output_dir>/artifacts/`) |
| :--- | :--- | :--- |
| `validate` | Packages `nr_oru`, `radio_eth_mac25`, `radio_eth_phc`; builds project, GTY IP, and full BD; runs `validate_bd_design` | Validated Vivado project (`vivado_project/oru/oru.xpr`) |
| `synth` | Runs `validate` + parallel OOC IP synthesis + top-level `synth_1` | Synthesized checkpoints (`oru.runs/synth_1/`) |
| `route` | Runs `synth` + `opt_design` (with post-opt CDC gate) + `place_design` + `phys_opt_design` + `route_design` + conditional post-route `phys_opt_design` + signoff gates | `placed.dcp`, `routed.dcp`, `timing.rpt`, `utilization.rpt`, `clock_interaction.rpt`, `cdc.rpt`, `clocks.rpt`, `drc.rpt`, `io.rpt`, `route-status.rpt` |
| `bitstream` | Runs `route` + `write_bitstream` (only if `WNS >= 0`, `WHS >= 0`, `0` unsafe CDCs, `0` routing errors) | All `route` reports + **`oru.bit`** and **`oru.hwh`** |

---

## 3. Timing Optimization Playbook

Closing timing across a `~203k` LUT / `~267k` FF / `500.5` BRAM / `36` URAM
design operating at **`245.76 MHz`** (`4.069 ns`, `946,502` timed endpoints)
and **`390.625 MHz`** (`2.560 ns`, `51,929` timed endpoints) depends on six
disciplined constraints and physical-implementation practices that are built
into `constraints/` and `scripts/impl_flow.tcl`.

### 3.1 Exact Clock Constraints and Processing Order

Every constraint file serves a strict role and must be loaded in the correct
order (configured automatically by `scripts/common_project.tcl`):

1. **Out-of-Context Core Clock (`kernel_ooc.xdc`, generated by `scripts/package_ips.tcl`):**
   ```tcl
   create_clock -name clk -period 4.069010417 [get_ports clk]
   ```
   Constrains the unified `nr_oru` OOC synthesis run accurately to `245.76 MHz`
   so Vivado synthesizes carry chains, BRAM/URAM read-output registers, and
   DSP48E2 pipelines for the real target period rather than defaulting to
   unconstrained area-only mapping.
2. **MTS Radio Input Clock & SYSREF Window (`constraints/common/radio_mts.xdc`):**
   ```tcl
   create_clock -period 8.138020833333334 -name radio_mts_pl_clock [get_ports {radio_ref_clk_p}]
   set_input_delay -clock [get_clocks radio_mts_pl_clock] -min -add_delay 0.813802 [get_ports {radio_sysref_clk_p}]
   set_input_delay -clock [get_clocks radio_mts_pl_clock] -max -add_delay 0.844802 [get_ports {radio_sysref_clk_p}]
   ```
   Vivado auto-derives `clk_out1_oru_radio_mts_clock_0` (`4.069 ns`) from the
   MMCM doubling `radio_mts_pl_clock`.
3. **25GbE GTY Reference Clock & Reset CDC (`constraints/common/phy.xdc`):**
   - `create_clock -name qsfp_refclk -period 6.400 [get_ports qsfp_refclk_clk_p]`
     (`156.25 MHz`), from which Vivado derives `rxoutclk_out[0]` (`2.560 ns`)
     and `txoutclk_out[0]` (`2.560 ns`).
   - Targeted `set_false_path` exceptions **strictly** on the first synchronizer
     flop `D` and async `PRE`/`CLR` pins of `gtwizard_ultrascale`'s external
     reset synchronizers (`*/reset_control/*/i_in_meta_reg/D`,
     `*/reset_control/*/rst_in_meta_reg/D`). Subsequent synchronizer stages
     remain fully timed.
4. **Scoped PTP CDC (`constraints/common/ptp_clock_cdc.tcl`, `PROCESSING_ORDER LATE`):**
   - Sets `ASYNC_REG TRUE`, `set_max_delay -datapath_only`, and `set_bus_skew`
     scoped per `ptp_clock_cdc` instance so the `390.625 MHz <-> 245.76 MHz`
     and `100 MHz` timestamp crossings stay safe with bounded skew instead of
     blanket `set_clock_groups -asynchronous`.
5. **Asynchronous Cleaned Reference (`constraints/{zcu208,zcu216}/board_clocks.xdc`, `PROCESSING_ORDER LATE`):**
   - Isolates the `10 MHz` ClockMatrix `Q3` clock (`cleaned_reference`) as an
     independent clock group — **never** blanket-async the `245.76 MHz`,
     `390.625 MHz`, or `100 MHz` domains! All crossings among those three
     domains use explicit XPM CDCs / async FIFOs so `report_clock_interaction`
     can catch accidental unguarded crossings.
6. **HDGC Dedicated Clock Routing Hook (`constraints/{zcu208,zcu216}/hdgc.tcl`):**
   - On ZCU208 (Bank 87) and ZCU216 (Bank 89), the `122.88 MHz` CLK104 `PL_CLK`
     arrives on an HDGC pin with no adjacent CMT. Rather than using
     `CLOCK_DEDICATED_ROUTE FALSE` (which destroys clock skew), the post-link
     `INIT_DESIGN` hook applies `CLOCK_DEDICATED_ROUTE ANY_CMT_COLUMN`, keeping
     dedicated low-skew global clock spine routing to the MMCM.
7. **TDD Switch Clock-to-Pad Budget (`*tx_switch.xdc` / `rfsoc4x2_tdd_pmod.xdc`, `PROCESSING_ORDER LATE`):**
   - Constrains the launch registers driving the external TDD T/R switch pads to
     `set_max_delay -datapath_only 50.0` so I/O pads remain bounded without
     pulling core logic toward package edges.

### 3.2 Synthesis, Placement, `phys_opt`, and Routing Directives

`scripts/impl_flow.tcl` exposes three selectable profiles (`default`,
`aggressive`, `congestion`) plus a standalone post-route checkpoint closure
script (`scripts/timing_closure.tcl`):

| Profile | Key Directives Applied | When to Use |
| :--- | :--- | :--- |
| **`default`** *(production verified)* | - `FLATTEN_HIERARCHY none` on `nr_oru` OOC synthesis<br/>- `place_design -directive ExtraTimingOpt` (ZCU208 & RFSoC 4x2) or `AltSpreadLogic_low` (ZCU216)<br/>- `phys_opt_design -directive AggressiveExplore`<br/>- `route_design -directive AggressiveExplore`<br/>- Conditional post-route `phys_opt_design -directive AggressiveExplore` if `WNS < 0` | Standard first-pass build for all three boards on the unified shared-PRACH core. Closed ZCU208 (`WNS = 0.000 ns`), ZCU216 (`+0.002 ns`), and RFSoC 4x2 (`+0.002 ns`) with `0` DRC errors and `0` unsafe CDCs. |
| **`aggressive`** | - `opt_design -directive ExploreWithRemap`<br/>- `place_design -directive ExtraPostPlacementOpt`<br/>- `phys_opt_design -directive AggressiveExplore`<br/>- `route_design -directive AggressiveExplore`<br/>- Multi-pass post-route `AggressiveExplore` -> `AggressiveFanoutOpt` -> `route_design -tns_cleanup` -> `AlternateFlowWithRetiming` | When adding extra user logic or if a Vivado minor release / seed lands slightly negative (`-0.020` to `-0.150 ns` WNS). |
| **`congestion`** | - `opt_design -directive Explore`<br/>- `place_design -directive AltSpreadLogic_high`<br/>- `phys_opt_design -directive AggressiveExplore`<br/>- `route_design -directive AlternateCLBRouting`<br/>- Post-route `phys_opt_design -directive AggressiveExplore` | When high CLB packing (`> 85%` CLB utilization) or dense BRAM/URAM columns cause routing detours (level `>= 5` congestion). |

### 3.3 Why `FLATTEN_HIERARCHY none` on `nr_oru` Matters

Setting `STEPS.SYNTH_DESIGN.ARGS.FLATTEN_HIERARCHY none` on the `nr_oru` OOC
synthesis run (packaged from all 108 files in `rtl/core/oru_core.f`) keeps the
clean module boundaries around the 4096-point `xfft:9.1` wrappers,
distributed-RAM/Block-RAM/URAM FIFOs, named regular regions, and per-antenna
DL/UL operators intact. This avoids cross-boundary LUT merging that bloats
fanout on high-speed `245.76 MHz` control enables and makes critical-path
debugging in `timing.rpt` immediately readable.

### 3.4 Standalone Incremental Timing Closure (`scripts/timing_closure.tcl`)

If a build completes routing with small negative slack (e.g., `WNS = -0.050 ns`),
you do **not** need to re-run synthesis or placement. Run iterative post-route
closure directly on `artifacts/routed.dcp`:

```bash
vivado -mode batch -nojournal -log build/closure/closure.log \
  -source scripts/timing_closure.tcl \
  -tclargs build/zcu208/artifacts/routed.dcp build/closure 1 3
```

This cycles `phys_opt_design` across `AggressiveExplore`,
`AggressiveFanoutOpt`, and `AlternateFlowWithRetiming` interleaved with
`route_design -tns_cleanup`, re-runs all signoff gates, and writes `oru.bit`
once `WNS >= 0.000 ns` and `WHS >= 0.000 ns`.

### 3.5 Floorplan, SLR, and Congestion Guidance

- All three target devices (`XCZU48DR` and `XCZU49DR`) are **monolithic
  single-SLR** UltraScale+ RFSoC dies — there are no SLR crossing penalties.
- **No manual Pblocks are required** on the unified shared-PRACH design (`47.66%` LUT,
  `46.34%` BRAM, `45.00%` URAM, `16.50%` DSP on XCZU48DR; `81.46%` CLB
  packing). Avoid over-constraining the core with tight Pblocks, as the RFDC
  tiles sit on the left column while GTY Quad 128 sits on the right column;
  letting `place_design -directive ExtraTimingOpt` (or `AltSpreadLogic_low` on
  XCZU49DR) naturally bridge between RFDC and GTY produces the cleanest routing
  and shortest high-fanout nets.
- If you extend the design and encounter localized routing congestion around
  BRAM/URAM columns, run `report_design_analysis -congestion -complexity` on
  `artifacts/placed.dcp` before adding soft Pblocks, and try the `congestion`
  profile first.

---

## 4. Reading Signoff Reports (`<output_dir>/artifacts/`)

Every completed `route` / `bitstream` run produces a full signoff suite:

| Report | Pass Criterion | What to Inspect |
| :--- | :--- | :--- |
| `timing.rpt` | `WNS >= 0.000 ns`, `WHS >= 0.000 ns`, `WPWS >= 0.000 ns`, `0` failing endpoints | Check the `Intra Clock Table` for `clk_out1_oru_radio_mts_clock_0` (`245.76 MHz`), `rxoutclk_out[0]` (`390.625 MHz`), `txoutclk_out[0]` (`390.625 MHz`), and `clk_pl_0` (`100 MHz`). Also verify `check_timing` reports `no_clock (0)` and `unconstrained_internal_endpoints (0)`. |
| `clock_interaction_opt.rpt` & `clock_interaction.rpt` | **Zero `(unsafe)` pairs** (automatically enforced as a hard build error!) | All inter-clock paths must show `Timed`, `Max Delay Datapath Only`, `False Path`, or `User Ignored`. Any `(unsafe)` entry indicates a missing CDC synchronizer or constraint. |
| `cdc.rpt` | No `Critical` unsynchronized crossings | Verify all multi-bit crossings use XPM FIFO / handshake / gray-coded CDC (`CDC-1`..`CDC-15`). |
| `route-status.rpt` | `fully routed nets == routable nets`, `routing errors == 0` | Confirms zero unrouted nets, antennas, or shorts. |
| `drc.rpt` | `0` DRC errors | Confirm clean I/O standards (`LVDS_25` on HD banks, `LVDS` on HP banks), clocking rules (`REQP`/`CKLD`), and RFDC connections. |
| `utilization.rpt` | Target device fit & healthy headroom | Compare against verified ZCU208 post-route utilization (`202,679` LUT / `267,377` FF / `500.5` BRAM / `36` URAM / `705` DSP). |
