# Jetson AGX Orin O-DU / O-CU & Open5GS Bring-Up Stack (`sw/du/`)

This directory provides the host-side O-DU / O-CU bring-up, 25GbE fronthaul link setup, IEEE 1588v2 G.8275.1 PTP configuration, pinned OCUDU `gnb` build recipe, and unified 5G-SA configuration generator (`oran_config.py`) targeting **NVIDIA Jetson AGX Orin** (or any Linux aarch64/x86_64 host with a 25GbE hardware-timestamping NIC such as Intel E810 or NVIDIA ConnectX).

It uses standard **Linux kernel network sockets** (retaining the PF netdev and hardware PHC for `linuxptp`) rather than binding the NIC to `vfio-pci` / DPDK.

## Contents

| File | Purpose |
| :--- | :--- |
| `oran_config.py` | Single-authority generator producing OCUDU `gnb.yml` / `gnb-sa.yml`, `activation.json`, `du_fronthaul.sh`, Open5GS 2.7.7 overlays/merged configs, `sim-provisioning.json`, and `ue-plan.json` from `sw/ru/ru_config*.json` + `sw/ru/ru_deployment*.json`, plus NETCONF M-plane activation |
| `run_orin.py` | End-to-end native Orin CU+DU preflight, OCUDU + `ru_daemon` build, strict emulator timing check, `ptp4l`/`phc2sys` startup, and managed O-RU counter verification |
| `orin_preflight.py` | Non-destructive NIC identity, firmware, 25G/FEC-off link, hardware timestamping, and optional DPLL inspection |
| `build_gnb.sh` | Reproducible native build of pinned OCUDU `gnb` and `ru_emulator` (`ocudu.pin`, `release_26_10` commit `e0db566`) |
| `ocudu.pin` | Pinned upstream OCUDU commit hash (`e0db566aac6e6376ddd60e83c84f58698fcc4d70`) |
| `ptp4l-orin-gm.cfg` | `linuxptp` G.8275.1 L2 two-step PTP server (primary time source) config (for ZCU208/ZCU216 or RFSoC 4x2 `clockmatrix` PTP client mode) |
| `ptp4l-orin-client.cfg` | `linuxptp` G.8275.1 L2 two-step PTP client config (for RFSoC 4x2 `gpsdo_gm` mode where the O-RU is the `clockClass 6` primary time source) |
| `du_fronthaul.sh` | Reference 25GbE fronthaul interface setup (`25000 Mb/s`, `autoneg off`, `FEC off`, `MTU 1500`) |
| `gnb_20mhz.yml` | Reference 20 MHz Band `n48` OCUDU `ru_ofh` configuration |
| `E2E-PLAN.md` | Ordered end-to-end 5G-SA + Open5GS 2.7.7 + COTS UE qualification checklist |
| `test_bringup.py` | Off-hardware Python unit tests for `run_orin.py` RT journaling, NIC discovery, and RU counter gates |

## Quick Start

### 1. Generate Unified gNB + Open5GS 2.7.7 + SIM/UE Configurations

```bash
python3 sw/du/oran_config.py generate \
  --config sw/ru/ru_config.json \
  --deployment sw/ru/ru_deployment.json \
  --gnb-out /var/tmp/soru-e2e/gnb-ofh.yml \
  --activation-out /var/tmp/soru-e2e/activation.json \
  --e2e-out /var/tmp/soru-e2e/overlays

# On the Open5GS 2.7.7 core host, merge directly against installed /etc/open5gs defaults:
python3 sw/du/oran_config.py generate \
  --config sw/ru/ru_config.json \
  --deployment sw/ru/ru_deployment.json \
  --gnb-out /var/tmp/soru-e2e/gnb-ofh.yml \
  --activation-out /var/tmp/soru-e2e/activation.json \
  --e2e-out /var/tmp/soru-e2e/full \
  --open5gs-base /etc/open5gs
```

### 2. Build Pinned OCUDU `gnb`

```bash
# Clone OCUDU release_26_10 (pinned commit in sw/du/ocudu.pin)
git clone --filter=blob:none https://gitlab.com/ocudu/ocudu.git /var/tmp/ocudu
git -C /var/tmp/ocudu fetch --depth 1 origin "$(cat sw/du/ocudu.pin)"

OCUDU_ROOT=/var/tmp/ocudu OCUDU_DEPS=/usr OCUDU_ENABLE_FFTW=ON JOBS=8 \
  ./sw/du/build_gnb.sh /var/tmp/ocudu-build
```

### 3. Native Jetson AGX Orin Preflight & Bring-Up

Before strict real-time operation, boot a JetPack/L4T `PREEMPT_RT` kernel with isolated DU cores (example for 12-core AGX Orin: `isolcpus=domain,managed_irq,4-11 nohz_full=4-11 rcu_nocbs=4-11 irqaffinity=0-3`).

```bash
# Non-destructive preflight only
python3 sw/du/run_orin.py /var/tmp/orin-preflight --preflight-only

# Full Orin bring-up & managed O-RU activation
sudo -E python3 sw/du/run_orin.py /var/tmp/orin-cu-du-1 --install-deps \
  --interface eth1 \
  --ru-host <RU_MGMT_IP> --ru-user oranuser --ru-key /path/to/key \
  --ru-ssh-user <RU_LINUX_USER>
```

See [docs/e2e-orin-5gc.md](../../docs/e2e-orin-5gc.md) and [E2E-PLAN.md](E2E-PLAN.md) for the complete end-to-end O-RU + Orin O-DU/O-CU + Open5GS 5GC + commercial UE deployment workflow.
