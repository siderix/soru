---
description: "Connecting a Siderix SORU open-source RFSoC O-RAN radio unit to OCUDU over split 7.2x."
displayed_sidebar: userDocsSidebar
---

# Siderix SORU

## Overview

[Siderix SORU](https://github.com/siderix/soru) is an open-source 5G NR O-RAN Open Fronthaul Split 7.2x Category A radio unit targeting AMD Zynq UltraScale+ Gen-3 RFSoC boards.
A single timing-closed bitstream supports runtime-selectable 20, 40, and 100 MHz TDD carriers at 30 kHz subcarrier spacing (51, 106, and 273 PRBs) in 2T2R, with real-time C-plane (Section Types 0, 1, and 3), U-plane, IQ compression, OFDM, PRACH, and TDD switch control running in FPGA programmable logic (PL).
Linux on the embedded ARM processor handles the 25GbE network/PHC kernel driver, NETCONF/YANG M-plane server, telemetry, and IEEE 1588v2 PTP synchronization.

| Parameter | Specification |
| :--- | :--- |
| Supported boards | AMD ZCU208 (`XCZU48DR`), AMD ZCU216 (`XCZU49DR`), RealDigital RFSoC 4x2 (`XCZU48DR`) |
| Fronthaul interface | 25GBASE-R (`25 GbE`, FEC off, autoneg off, MTU 1500, VLAN 5) |
| Carrier bandwidths | 20, 40, 100 MHz (30 kHz SCS, TDD, runtime-selectable on one bitstream) |
| Antenna configuration | 2T2R (eAxC `0, 1` for DL/UL; eAxC `4, 5` for short-format PRACH) |
| IQ compression | Dynamic/static BFP9 (`udCompHdr = 0x91`), BFP14, and UNC16 |
| Synchronization | ITU-T G.8275.1 LLS-C1 PTP client (ClockMatrix on ZCU208/ZCU216, optional `8A34001-EVK` on RFSoC 4x2) or GPSDO-locked `clockClass 6` PTP server (default on RFSoC 4x2) |
| Conformance & OTA | Passed all applicable non-FDD O-RAN.WG4.CONF.0-R004-v11.00 tests across 20/40/100 MHz on a LitePoint IQFR1-RU (bare and with custom sub-6 GHz RFE); verified OTA with unmodified OCUDU and a commercial 5G smartphone |

## Configuration

### CU/DU

Configure the O-DU host 25GbE fronthaul port with auto-negotiation disabled, FEC disabled, and MTU 1500.
Keep SSH management on a separate network interface from the Layer-2 Open Fronthaul link.

```bash
sudo ethtool -s eth1 speed 25000 duplex full autoneg off
sudo ethtool --set-fec eth1 encoding off
sudo ip link set dev eth1 mtu 1500 up
```

Start IEEE 1588v2 PTP (`linuxptp`) on housekeeping CPUs according to the O-RU synchronization mode:

1. **ClockMatrix PTP client mode (ZCU208, ZCU216, or RFSoC 4x2 with external `8A34001-EVK`):** Run the O-DU host as the G.8275.1 PTP server (`ptp4l` with `sw/du/ptp4l-orin-gm.cfg`) and lock the host clock with `phc2sys`.
   ```bash
   sudo taskset -c 0-3 ptp4l -i eth1 -f sw/du/ptp4l-orin-gm.cfg -m
   sudo taskset -c 0-3 phc2sys -s eth1 -c CLOCK_REALTIME -O 37 -m
   ```
2. **GPSDO PTP server mode (default on RFSoC 4x2 with a 10 MHz and 1PPS GPSDO):** Run the O-DU host as a G.8275.1 PTP client locking its NIC PHC and system clock to SORU.
   ```bash
   sudo taskset -c 0-3 ptp4l -i eth1 -f sw/du/ptp4l-orin-client.cfg -m
   sudo taskset -c 0-3 phc2sys -s eth1 -c CLOCK_REALTIME -w -m
   ```

Add the following verified `cell_cfg` and `ru_ofh` blocks to your OCUDU `gnb` configuration (example shown for a 20 MHz Band n48 cell at 3625.14 MHz; change `channel_bandwidth_MHz` to `40` or `100` to match the active carrier profile):

```yaml
cell_cfg:
  dl_arfcn: 641676
  band: 48
  channel_bandwidth_MHz: 20
  common_scs: 30
  pci: 1
  nof_antennas_dl: 2
  nof_antennas_ul: 2
  prach:
    prach_config_index: 159
    prach_root_sequence_index: 1
    zero_correlation_zone: 0
  tdd_ul_dl_cfg:
    dl_ul_tx_period: 10
    nof_dl_slots: 7
    nof_ul_slots: 2
    nof_dl_symbols: 6
    nof_ul_symbols: 4
  pdcch:
    common:
      coreset0_index: 13
      ss0_index: 0

ru_ofh:
  is_prach_cp_enabled: true
  cplane_prach_fft_len: 1024
  compr_method_dl: bfp
  compr_bitwidth_dl: 9
  compr_method_ul: bfp
  compr_bitwidth_ul: 9
  compr_method_prach: bfp
  compr_bitwidth_prach: 9
  enable_ul_static_compr_hdr: false
  enable_dl_static_compr_hdr: false
  iq_scaling: 5.5
  t1a_max_cp_dl: 535
  t1a_min_cp_dl: 286
  t1a_max_cp_ul: 535
  t1a_min_cp_ul: 286
  t1a_max_up: 390
  t1a_min_up: 92
  ta4_max: 457
  ta4_min: 36
  cells:
    - network_interface: eth1
      du_mac_addr: 02:00:00:00:00:02
      ru_mac_addr: 02:00:00:00:00:01
      mtu: 1500
      vlan_tag_cp: 5
      vlan_tag_up: 5
      dl_port_id: [0, 1]
      ul_port_id: [0, 1]
      prach_port_id: [4, 5]
```

Generate matched OCUDU `gnb` and Open5GS configuration overlays automatically from the SORU repository if desired:

```bash
python3 sw/du/oran_config.py generate \
  --config sw/ru/ru_config_100mhz.json \
  --deployment sw/ru/ru_deployment.json \
  --gnb-out /var/tmp/soru-e2e/gnb-ofh.yml \
  --activation-out /var/tmp/soru-e2e/activation.json \
  --e2e-out /var/tmp/soru-e2e/overlays
```

### RU

Clone the [SORU repository](https://github.com/siderix/soru) and build the bitstream for your target RFSoC board (`zcu208`, `zcu216`, or `rfsoc4x2`) using Vivado 2025.2:

```bash
./scripts/run_build.sh zcu208 build/zcu208 bitstream default /var/tmp/soru-ip-cache
```

On the RFSoC board running PYNQ / Linux (5.15 through 6.12), build the kernel network/PHC driver, `ru_daemon`, and NETCONF/YANG M-plane stack:

```bash
./sw/kernel/build_driver.sh /var/tmp/oru-driver-build
OCUDU_ROOT=/path/to/ocudu ./sw/ru/build.sh /var/tmp/oru-ru-build
./sw/mplane/build_stack.sh /opt/siderix-nr/mplane-stack
```

Start the SORU M-plane server to load the bitstream, run RFDC multi-tile synchronization, configure clocks, bring up the `ofh-ru` 25GbE interface, and serve carrier activation over NETCONF/SSH (`:830`):

```bash
sudo /opt/siderix-nr/mplane-stack/venv/bin/python sw/mplane/ru_mplane.py serve \
  --deployment sw/ru/ru_deployment.json \
  --config sw/ru/ru_config_20_40_100mhz.json \
  --calibration sw/ru/ru_calibration.json \
  --daemon /var/tmp/oru-ru-build/ru_daemon \
  --state /var/lib/siderix-oru
```

Use `sw/ru/ru_deployment_zcu216.json` on ZCU216.
On RFSoC 4x2, pass `--sync-mode gpsdo_gm` (default, with 10 MHz on `J14` and 1PPS on `J7`) or `--sync-mode clockmatrix --clockmatrix-bus auto --clockmatrix-addr 0x5b` for an external Renesas `8A34001-EVK` on `PMOD1`.

## Troubleshooting

- **No 25GbE link on the fronthaul port:** Verify that both the O-DU NIC and SORU run 25GBASE-R with `autoneg off` and `FEC off`. Mismatched RS-FEC settings prevent link-up.
- **Late downlink or dropped uplink packets:** Confirm `ptp4l` reports locked status before starting `gnb`. Verify that `t1a_min_up` satisfies the advertised `T2a_min_up = 100 us` plus link delay `T12` (SORU's verified 100 MHz last-fragment floor is `73.5 us`, with mean UL `Ta3` of `112.9`–`123.8 us` and PRACH `Ta3` of `111.8 us`).
- **IQ scaling or compression mismatch:** Keep `enable_dl_static_compr_hdr: false` and `enable_ul_static_compr_hdr: false` when using dynamic BFP9 (`compr_bitwidth_*: 9`), and verify that `du_mac_addr`, `ru_mac_addr`, `vlan_tag_*`, and `*_port_id` match `sw/ru/ru_deployment.json`.
- **DMA decode errors on Linux 6.12 (PYNQ 4.0.0):** Ensure the device-tree overlay generated by `sw/deploy/oru_network.py` sets `xlnx,addrwidth = <33>` on `oru_dma` so high-memory Linux `sk_buff` allocations bounce cleanly into the lower 2 GiB DDR window.
