# Third-Party Notices & Component Licensing

**SORU** (*Siderix O-RU*) is released primarily under the **GNU General Public
License, version 3 or later (`GPL-3.0-or-later`)** — see [LICENSE](LICENSE) for
the full license text.

This repository also includes an out-of-tree `GPL-2.0-only` Linux kernel module
(required for Linux kernel compatibility), bundles GPL-3.0-compatible permissive
third-party open-source files under their original licenses, and references
external upstream software and AMD/Xilinx Vivado IP cores fetched or generated
locally at build time.

## License Matrix

| Path / Component | License (SPDX) | Copyright / Origin |
| :--- | :--- | :--- |
| `rtl/core/`, `rtl/transport/` (excl. `vendor/`), `rtl/boards/`, `sim/` | `GPL-3.0-or-later` | Copyright (c) 2026 SORU Contributors @ UCSD |
| `scripts/`, `constraints/` (excl. `ptp_clock_cdc.tcl`), `deploy/profiles/`, `deploy/du/` | `GPL-3.0-or-later` | Copyright (c) 2026 SORU Contributors @ UCSD |
| `sw/ru/`, `sw/mplane/` (excl. `yang/`), `sw/deploy/` (excl. `xrfdc_mts.patch`), `sw/du/` | `GPL-3.0-or-later` | Copyright (c) 2026 SORU Contributors @ UCSD |
| `sw/kernel/siderix_oru_net.c`, `sw/kernel/oru_dco.h` | `GPL-2.0-only` | Copyright (c) 2026 SORU Contributors @ UCSD |
| `sw/kernel/oran_record.h`, `sw/kernel/record_test.c` | `GPL-2.0-or-later` | Copyright (c) 2026 SORU Contributors @ UCSD |
| `rtl/transport/eth25g/vendor/`, `constraints/common/ptp_clock_cdc.tcl` | `MIT` | Alex Forencich (`verilog-ethernet`) |
| `deploy/clocks/*/LMK04828_*.txt`, `LMX2594_*.txt` | `MIT` | Xilinx, Inc. (`embeddedsw` RFClk) |
| `sw/deploy/host_radio/xrfdc_mts.patch` | `MIT` (`BSD-3-Clause` / `MIT` targets) | Advanced Micro Devices, Inc. (`Xilinx/RFSoC-MTS`) |
| `sw/mplane/yang/o-ran-*.yang`, `submodules/o-ran-pm-*.yang` (32 files) | `BSD-3-Clause` | O-RAN Alliance (`MP-YANGs-R005-v22.00`) |
| `sw/mplane/yang/{iana,ietf}-*.yang`, `submodules/ietf-inet-types@2013-07-15.yang` (5 files) | `BSD-2-Clause` (IETF Simplified BSD) | IETF Trust |

---

## 1. Linux Kernel Driver (`sw/kernel/`)

- **Files:** `sw/kernel/siderix_oru_net.c`, `sw/kernel/oru_dco.h`
- **License:** `GPL-2.0-only` (`SPDX-License-Identifier: GPL-2.0-only`, `MODULE_LICENSE("GPL")`); full text in [LICENSES/GPL-2.0-only.txt](LICENSES/GPL-2.0-only.txt).
- **Shared ABI header & test:** `sw/kernel/oran_record.h` and `sw/kernel/record_test.c` are licensed under `GPL-2.0-or-later` so they remain compatible with both the `GPL-2.0-only` Linux kernel module and `GPL-3.0-or-later` userspace tooling.
- The kernel module is an independent out-of-tree Linux driver exposing the 25GbE `ofh-ru` network device, IEEE 1588v2 PHC, 1PPS `EXTTS`, and ClockMatrix I2C DCO actuator over standard Linux kernel interfaces.

---

## 2. `verilog-ethernet` (MAC, XGMII, and IEEE 1588 PTP Clock RTL)

- **Location:** `rtl/transport/eth25g/vendor/` (`6` `.v` files + `COPYING`) and `constraints/common/ptp_clock_cdc.tcl`
- **Upstream:** <https://github.com/alexforencich/verilog-ethernet>
- **Commit:** `77320a9471d19c7dd383914bc049e02d9f4f1ffb`
- **License:** `MIT` (GPL-3.0 compatible)

```text
Copyright (c) 2014-2023 Alex Forencich

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.
```

---

## 3. AMD/Xilinx RFClk `LMK04828` / `LMX2594` Clock Register Profiles

- **Location:** `deploy/clocks/*/LMK04828_*.txt`, `deploy/clocks/*/LMX2594_*.txt` (with `deploy/clocks/LICENSE`)
- **Upstream:** Derived from `Xilinx/embeddedsw` `xrfclk_LMK_conf.h` / `xrfclk_LMX_conf.h`
- **License:** `MIT` (GPL-3.0 compatible)

```text
Copyright (C) 2021 Xilinx, Inc. All rights reserved.

Permission is hereby granted, free of charge, to any person obtaining a copy
of this software and associated documentation files (the "Software"), to deal
in the Software without restriction, including without limitation the rights
to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
copies of the Software, and to permit persons to whom the Software is
furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in
all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN
THE SOFTWARE.
```

---

## 4. AMD/Xilinx `RFSoC-MTS` Python/CFFI Patch

- **Location:** `sw/deploy/host_radio/xrfdc_mts.patch` and `sw/deploy/host_radio/xrfdc_mts.NOTICE`
- **Upstream:** <https://github.com/Xilinx/RFSoC-MTS> (`f8e93e7f89d0e80f0e4edf5a2ea4b45f0fcd6d3d`, `boards/patches/xrfdc_mts.patch`, Python/CFFI hunks only)
- **License:** `MIT` (`Copyright © 2023 Advanced Micro Devices, Inc.`; patched target notices preserved: `__init__.py` `BSD-3-Clause`, `xrfdc_functions.c` `MIT`; GPL-3.0 compatible). See [sw/deploy/host_radio/xrfdc_mts.NOTICE](sw/deploy/host_radio/xrfdc_mts.NOTICE) for full text.

---

## 5. O-RAN Alliance M-Plane YANG Models & IETF / IANA YANG Models

- **Location:** `sw/mplane/yang/` (full provenance and SHA-256 verification in [sw/mplane/yang/NOTICE](sw/mplane/yang/NOTICE) and `sw/mplane/fetch_mplane_yang.py`)
- **O-RAN Alliance YANG Models (`32` files: `19` top-level `o-ran-*.yang` modules + `13` `submodules/o-ran-pm-*.yang` submodules):**
  - Derived verbatim from `O-RAN.WG4.TS.MP-YANGs-R005-v22.00.zip` (SHA-256 `3f8218eeb1f0509da82ea51d25aeeea29f00cd82082590405910d8e1946b1b58`).
  - **License:** `BSD-3-Clause` (`Copyright 2026 the O-RAN Alliance`, GPL-3.0 compatible), reproduced verbatim inside every vendored `.yang` file's `description` statement.
- **IETF / IANA YANG Models (`5` files: `iana-hardware@2018-03-13.yang`, `iana-if-type@2017-01-19.yang`, `ietf-hardware@2018-03-13.yang`, `ietf-dhcpv6-common@2021-01-29.yang`, `submodules/ietf-inet-types@2013-07-15.yang`):**
  - **License:** **IETF Trust Simplified BSD License (`BSD-2-Clause`)**, Section 4.c of the IETF Trust's Legal Provisions Relating to IETF Documents (<https://trustee.ietf.org/license-info>, GPL-3.0 compatible), reproduced verbatim inside each file's `description` statement.
  - Note: `ietf-dhcpv6-types@2018-09-04.yang` (an unused draft dependency for future `o-ran-dhcp` lacking an inline BSD block) is intentionally omitted; fetch on demand from `o-ran-sc/scp-oam-modeling` via `sw/mplane/fetch_mplane_yang.py` if enabling `o-ran-dhcp`.
- **O-RAN Alliance Specification Documents (NOT Open Source):**
  - No O-RAN Alliance specification PDFs (such as `O-RAN.WG4.TS.MP.0` or `O-RAN.WG4.CONF.0`) or copied specification text are redistributed in this repository. Obtain specification documents directly from <https://specifications.o-ran.org/>.

---

## 6. External Open-Source Software (NOT Vendored — Fetched/Installed by User)

The following upstream projects are **not redistributed** in this repository; build scripts fetch pinned commits/releases or integrate with user-installed packages under their upstream licenses:

- **OCUDU (`release_26_10`, commit `e0db566aac6e6376ddd60e83c84f58698fcc4d70`):**
  - **License:** `BSD-3-Clause-Open-MPI` (with bundled `{fmt}` under `MIT`, both GPL-3.0 compatible; see [sw/ru/THIRD-PARTY-NOTICES.txt](sw/ru/THIRD-PARTY-NOTICES.txt) for full license texts).
  - Used at build time by `sw/ru/CMakeLists.txt` (with five small patches in `sw/ru/patches/`) and `sw/du/build_gnb.sh`.
- **CESNET NETCONF/YANG Stack (`libyang`, `sysrepo`, `libnetconf2`, `netopeer2`):**
  - **License:** `BSD-3-Clause` (GPL-3.0 compatible).
  - Fetched and compiled by `sw/mplane/build_stack.sh` from SHA-256-pinned upstream releases listed in `sw/mplane/stack.json`, applying patches in `sw/mplane/*.patch`.
- **Open5GS 2.7.7:**
  - **License:** `AGPL-3.0`.
  - Installed independently by the user on the 5G Core host per <https://open5gs.org/open5gs/docs/guide/01-quickstart/>; `sw/du/oran_config.py` only generates configuration overlays/merges (`--e2e-out` / `--open5gs-base`).

---

## 7. AMD/Xilinx Vivado IP Cores & ClockMatrix Base File (Not Redistributed)

No proprietary AMD/Xilinx IP netlists, generated IP wrappers, or BoardUI register exports are redistributed in this repository:

- Running the Vivado Tcl scripts under `scripts/` or `sim/` invokes your local Vivado installation (tested on Vivado 2025.2) to instantiate standard Vivado catalog IP cores under your AMD/Xilinx license agreement, including `xfft:9.1`, `fir_compiler:7.2`, `usp_rf_data_converter:2.6`, `xxv_ethernet:5.0` (configured strictly in standalone `BASE-R` `Ethernet PCS/PMA 64-bit` mode without Xilinx MAC/BASE-KR/FEC, which is included at no charge without a separate IP license key; optional Xilinx MAC or `BASE-KR` modes require separate fee-based/evaluation licenses), `gtwizard_ultrascale:1.7`, `zynq_ultra_ps_e:3.5`, `axi_dma:7.1`, `smartconnect:1.0`, `clk_wiz:6.0`, `axi_iic:2.1`, and Xilinx Parameterized Macros (`XPM_CDC`, `XPM_FIFO`, `XPM_MEMORY`).
- Top-level block-design wrappers (`oru_wrapper.v`) are generated locally by Vivado (`make_wrapper`) during `scripts/impl_flow.tcl`.
- For ZCU208/ZCU216, the base Renesas `8A34001` ClockMatrix register export (`8A34001_20191007_100MHz_CLK0_156MHz.txt`) is obtained separately from AMD's ZCU208 BoardUI package (`RDF0562` / `XTP600`); see [deploy/README.md](deploy/README.md) for the expected SHA-256 digest.
- Note on distributing compiled FPGA bitstreams: if you distribute precompiled bitstreams combining `GPL-3.0-or-later` SORU RTL with proprietary AMD/Xilinx Vivado IP cores, ensure compliance with both GPL-3.0 and your AMD/Xilinx tool/IP license terms.
