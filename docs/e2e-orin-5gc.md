# End-to-End Deployment Guide: RFSoC O-RU + Jetson AGX Orin O-DU/O-CU + Open5GS 5G Core

This guide walks through bringing up a complete standalone **5G NR SA cell**
connecting one of the three supported RFSoC Gen-3 O-RU boards (**ZCU208**,
**ZCU216**, or **RFSoC 4x2**) over 25GbE Open Fronthaul (`Split 7.2x Cat-A`)
to an **NVIDIA Jetson AGX Orin** running **OCUDU `gnb` (`CU-CP` + `CU-UP` +
`DU`)** and **Open5GS 2.7.7** with a commercial 5G-SA UE.

```mermaid
flowchart LR
    UE["Commercial 5G-SA UE<br/>(n48/n78, Prog. USIM)"]
    ORU["RFSoC Gen-3 O-RU<br/>ZCU208 / ZCU216 / RFSoC 4x2<br/>oru.bit + siderix_oru_net.ko<br/>ru_daemon + ru_mplane.py"]
    ORIN["Jetson AGX Orin (PREEMPT_RT)<br/>25GbE NIC (FEC off, PTP)<br/>OCUDU gnb (O-DU + O-CU)"]
    CORE["Open5GS 2.7.7 5GC<br/>AMF / SMF / UPF / WebUI<br/>ogstun (10.45.0.0/16)"]

    UE <== "RF (2T2R, 20/40/100 MHz TDD)" ==> ORU
    ORU <== "25GbE VLAN 5: eCPRI U/C-Plane + G.8275.1 PTP" ==> ORIN
    ORU <-- "NETCONF/SSH :830 (M-Plane)" --> ORIN
    ORIN <== "N2 (SCTP 38412) + N3 (GTP-U 2152)" ==> CORE
```

---

## Step 1: O-RU Board Bring-Up (ZCU208 / ZCU216 / RFSoC 4x2)

### 1.1 Build the Bitstream, Kernel Module, `ru_daemon`, and M-Plane Stack

1. **Generate `oru.bit` + `oru.hwh`** on your Vivado 2025.2 build host (see
   [bitstream-and-timing.md](bitstream-and-timing.md)):
   ```bash
   ./scripts/run_build.sh zcu208 build/zcu208 bitstream default /var/tmp/soru-ip-cache
   # (or zcu216 / rfsoc4x2)
   ```
2. **Build `sw/kernel/siderix_oru_net.ko` natively on the board** (PYNQ / Linux
   5.15, 6.1, 6.6, or 6.12 / PYNQ 4.0.0):
   ```bash
   cd sw/kernel
   ./build_driver.sh /var/tmp/oru-driver-build
   # Output: sw/kernel/siderix_oru_net.ko (vermagic matched to uname -r)
   ```
3. **Build `sw/ru/ru_daemon`** (natively on aarch64 or cross-compiled statically
   for aarch64; requires a read-only clone of OCUDU `release_26_10` matching
   `sw/ru/ocudu.pin`):
   ```bash
   OCUDU_ROOT=/path/to/ocudu ./sw/ru/build.sh /var/tmp/oru-ru-build
   ```
4. **Build the native M-plane NETCONF/YANG stack** (`libyang`, `sysrepo`,
   `libnetconf2`, `netopeer2`, Python bindings) on the board:
   ```bash
   ./sw/mplane/build_stack.sh /opt/siderix-nr/mplane-stack
   ```
   See `sw/mplane/INSTALL.md` for prerequisites and systemd unit installation
   (`sw/mplane/siderix-oru-mplane.service`).

### 1.2 Hardware Synchronization, Clocks, RFDC/MTS, and M-Plane Startup

- **ZCU208 & ZCU216 (`clockmatrix` PTP client mode):**
  - Confirm `VADJ_FMC = 1.8 V`, connect CLK104 `491.52 MHz` DAC LMX cable to
    `DAC2`, and set `LMK_BUS` / `LMK_CS` matching the board SPI device tree.
  - `sw/deploy/oru_board.py` programs Renesas `8A34001` ClockMatrix (`0x5b`) ->
    CLK104 `LMK04828`/`LMX2594`, downloads `oru.bit`, runs RFDC Multi-Tile
    Synchronization (MTS), configures `radio_tdd_switch` (XM655 `J44` pins 1/3,
    plus vertical complementary `PMOD0` `0/4` & `1/5` on ZCU216), loads
    `siderix_oru_net.ko`, and brings up `ofh-ru` + `ptp4l` (G.8275.1 PTP client).
- **RFSoC 4x2 (dual software-selectable modes on one bitstream):**
  - **Mode 1 — `gpsdo_gm` (default):** Connect a `10 MHz` + `1PPS` GPSDO (e.g.,
    Leo Bodnar `LBE-1421`) to `J14` (`CLK_IN`) and `J7` (`PPS_IN`). Start the
    M-plane daemon with `--sync-mode gpsdo_gm`; `siderix_oru_net.ko` loads with
    `sync_mode=gpsdo_gm`, disciplines the PHC to `J7` 1PPS via `EXTTS`, and runs
    `ptp4l` as a G.8275.1 `clockClass 6` primary time source.
  - **Mode 2 — `clockmatrix` (PTP client):** Wire external Renesas `8A34001-EVK`
    to `PMOD1` (`AW13`/`AR13` at `3.3 V`) and `Q3` `10 MHz` to `J14`, then pass
    `--sync-mode clockmatrix --clockmatrix-bus auto --clockmatrix-addr 0x5b`.
- **Start the M-plane server (`ru_mplane.py` + `ru_daemon`):**
  ```bash
  sudo /opt/siderix-nr/mplane-stack/venv/bin/python sw/mplane/ru_mplane.py serve \
    --deployment sw/ru/ru_deployment.json \
    --config sw/ru/ru_config_20_40_100mhz.json \
    --calibration sw/ru/ru_calibration.json \
    --daemon /var/tmp/oru-ru-build/ru_daemon \
    --state /var/lib/siderix-oru
  ```
  (Use `sw/ru/ru_deployment_zcu216.json` on ZCU216, or set `"board": "rfsoc4x2"`
  and optional `--sync-mode` on RFSoC 4x2.)

---

## Step 2: Jetson AGX Orin O-DU / O-CU Setup

### 2.1 Real-Time Kernel & CPU Isolation

Boot a JetPack/L4T `PREEMPT_RT` kernel with isolated CPUs dedicated to OCUDU DU
real-time threads (leaving housekeeping CPUs for Linux, `ptp4l`/`phc2sys`, and
management SSH):

```text
isolcpus=domain,managed_irq,4-11 nohz_full=4-11 rcu_nocbs=4-11 irqaffinity=0-3
```

### 2.2 25GbE Fronthaul Interface & G.8275.1 PTP

1. Configure the 25GbE fronthaul NIC (`25000 Mb/s`, `autoneg off`, `FEC off`,
   `MTU 1500`; keep SSH management on RJ45/USB separate from the L2 VLAN-5
   fronthaul port):
   ```bash
   # Edit interface and MAC in sw/du/du_fronthaul.sh or regenerate via oran_config.py
   sudo ./sw/du/du_fronthaul.sh
   ```
2. Start `linuxptp` on housekeeping CPUs:
   - **When ZCU208 / ZCU216 / RFSoC 4x2 (`clockmatrix`) is a PTP client:** run Orin
     as a G.8275.1 PTP server (primary time source) using `sw/du/ptp4l-orin-gm.cfg` + `phc2sys`:
     ```bash
     sudo taskset -c 0-3 ptp4l -i eth1 -f sw/du/ptp4l-orin-gm.cfg -m
     sudo taskset -c 0-3 phc2sys -s eth1 -c CLOCK_REALTIME -O 37 -m
     ```
   - **When RFSoC 4x2 (`gpsdo_gm`) is the `clockClass 6` primary time source:** lock Orin's
     NIC PHC to the O-RU using `sw/du/ptp4l-orin-client.cfg`:
     ```bash
     sudo taskset -c 0-3 ptp4l -i eth1 -f sw/du/ptp4l-orin-client.cfg -m
     sudo taskset -c 0-3 phc2sys -s eth1 -c CLOCK_REALTIME -w -m
     ```

### 2.3 Build Pinned OCUDU `gnb` and Run Orin Preflight

```bash
# 1. Clone pinned OCUDU release_26_10 commit (BSD-3-Clause-Open-MPI)
git clone --filter=blob:none https://gitlab.com/ocudu/ocudu.git /var/tmp/ocudu
git -C /var/tmp/ocudu fetch --depth 1 origin "$(cat sw/du/ocudu.pin)"

# 2. Build gnb + ru_emulator (Release + FFTW)
OCUDU_ROOT=/var/tmp/ocudu OCUDU_DEPS=/usr OCUDU_ENABLE_FFTW=ON JOBS=8 \
  ./sw/du/build_gnb.sh /var/tmp/ocudu-build

# 3. Optional all-in-one preflight + emulator check + managed O-RU activation
sudo -E python3 sw/du/run_orin.py /var/tmp/orin-run-1 \
  --ocudu-root /var/tmp/ocudu --interface eth1 \
  --ru-host <RU_MGMT_IP> --ru-user oranuser --ru-key /path/to/ssh_key
```

---

## Step 3: 5G Core (Open5GS 2.7.7) + Commercial UE Bring-Up

> Open5GS (`AGPL-3.0`) is not vendored in this repository. Install **Open5GS
> 2.7.7** (with MongoDB and WebUI) on a dedicated Linux host or isolated
> housekeeping cores following the official
> [Open5GS Quickstart](https://open5gs.org/open5gs/docs/guide/01-quickstart/).

### 3.1 Generate Matched `gnb-sa.yml`, Open5GS Configs, and SIM Parameters

Edit a working copy of `sw/ru/ru_deployment.json` to set your real N2/N3 IPv4
addresses (`e2e.gnb_addr`, `e2e.amf_addr`, `e2e.upf_addr`), PLMN (`mcc`/`mnc`),
`tac`, slice (`sst`/`sd`), `dnn`, and test USIM credentials (`subscriber.imsi`,
`subscriber.k`, `subscriber.opc`, `subscriber.amf`), then generate all aligned
configs from one command:

```bash
python3 sw/du/oran_config.py generate \
  --config sw/ru/ru_config_100mhz.json \
  --deployment /path/to/my_ru_deployment.json \
  --gnb-out /var/tmp/soru-e2e/gnb-ofh.yml \
  --activation-out /var/tmp/soru-e2e/activation.json \
  --e2e-out /var/tmp/soru-e2e/full \
  --open5gs-base /etc/open5gs
```

This produces:
- `gnb-sa.yml`: Complete OCUDU standalone gNB configuration (carrier, BFP9 OFH
  windows, N2 AMF SCTP `38412`, N3 UPF GTP-U `2152`).
- Merged `amf.yaml`, `smf.yaml`, `upf.yaml`, `nrf.yaml`, `nssf.yaml` (preserving
  installed Open5GS 2.7.7 SBI/SCP/logging defaults).
- `sim-provisioning.json` and `ue-plan.json` for programmable USIM / Open5GS
  WebUI provisioning.

### 3.2 Activate O-RU over NETCONF, Start 5GC & `gnb`, and Attach UE

1. Review and install the generated Open5GS YAML files into `/etc/open5gs/`,
   ensure `ogstun` (`10.45.0.0/16`, gateway `10.45.0.1`) and NAT/forwarding are
   configured, restart the Open5GS services, and provision the subscriber in the
   Open5GS WebUI matching `sim-provisioning.json`.
2. Activate the O-RU carrier over NETCONF/M-plane (automatically reads O-RU
   capabilities, validates timing windows, and activates DL/UL/PRACH arrays):
   ```bash
   python3 sw/du/oran_config.py /var/tmp/soru-e2e/full/gnb-sa.yml \
     --ru-host <RU_MGMT_IP> --ru-user oranuser --ru-key /path/to/ssh_key
   ```
3. Launch OCUDU `gnb` on the isolated DU cores:
   ```bash
   sudo taskset -c 4-11 chrt -f 40 /var/tmp/ocudu-build/apps/gnb/gnb \
     -c /var/tmp/soru-e2e/full/gnb-sa.yml
   ```
4. Verify NGAP Setup (`AMF connected` over SCTP `38412`), disable airplane mode
   on your commercial 5G-SA UE (Band `n48`/`n78`, APN `internet`), confirm
   Registration Accept + PDU Session Establishment (`10.45.0.x`), and validate
   bidirectional throughput with `ping` and `iperf3` while monitoring O-RU WG4
   counters (`early == 0`, `late == 0`, `corrupt == 0`, `SeqGapsC == 0`).

See [sw/du/E2E-PLAN.md](../sw/du/E2E-PLAN.md) for the complete 6-stage
qualification matrix and fault-isolation checklist.
