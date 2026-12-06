# 5G Core (Open5GS 2.7.7) and UE End-to-End Qualification Plan

Use **Open5GS 2.7.7** on a dedicated Linux core host (or isolated housekeeping CPUs) paired with the pinned monolithic **OCUDU `gnb`** (`CU-CP`, `CU-UP`, and `DU`, commit in `sw/du/ocudu.pin`) on the Jetson AGX Orin.

The single configuration authority is `sw/ru/{ru_config.json,ru_deployment.json}` (or `ru_config_40mhz.json` / `ru_config_100mhz.json` / `ru_config_20_40_100mhz.json` and `ru_deployment_zcu216.json`). Its typed `e2e` section defines MCC/MNC, TAC, SST/SD, DNN, N2/N3 addresses, NRF URI, UE IP pool, and subscriber parameters. The default profile uses PLMN `00101`, TAC `7`, SST `1` (`sd: null`), DNN `internet`, and local-core loopback addresses. When running the 5G Core on a separate host, set reachable N2/N3 IPv4 addresses in `e2e` and keep N2/N3/management traffic separate from L2 VLAN-5 Open Fronthaul.

## 1. Generating Consistent gNB, Open5GS, and SIM/UE Configurations

Generate all configuration files without modifying `/etc/open5gs` or starting services:

```bash
mkdir -p /var/tmp/sa-plan
python3 sw/du/oran_config.py generate \
  --config sw/ru/ru_config.json \
  --deployment sw/ru/ru_deployment.json \
  --gnb-out /var/tmp/sa-plan/gnb-ofh.yml \
  --activation-out /var/tmp/sa-plan/activation.json \
  --e2e-out /var/tmp/sa-plan/overlays

# On the Open5GS 2.7.7 host, merge against installed defaults:
python3 sw/du/oran_config.py generate \
  --config sw/ru/ru_config.json \
  --deployment sw/ru/ru_deployment.json \
  --gnb-out /var/tmp/sa-plan/gnb-ofh-merged.yml \
  --activation-out /var/tmp/sa-plan/activation-merged.json \
  --e2e-out /var/tmp/sa-plan/full \
  --open5gs-base /etc/open5gs
```

Generated artifacts:
- `gnb-sa.yml`: Full OCUDU standalone gNB config preserving exact carrier/OFH timing windows plus N2 AMF and N3 UPF bindings.
- `amf`, `smf`, `upf`, `nrf`, `nssf` `.overlay.yaml` (or merged `.yaml` when `--open5gs-base` is provided): Map keys merge and lists replace while preserving installed SBI/SCP/security/logging defaults.
- `sim-provisioning.json` and `ue-plan.json`: Matching PLMN, TAC, slice, DNN, and subscriber records.

`subscriber.k` and `subscriber.opc` default to `null`. Provide your programmable test SIM's `IMSI`, `K`, `OPc`, and `AMF` in a private copy of `ru_deployment.json` (pass `--deployment`), and provision the matching subscriber via the Open5GS WebUI.

## 2. Commercial UE Requirements

Target a **5G-SA COTS UE** supporting Band `n48` (`3550–3700 MHz`) or `n78` (`3300–3800 MHz`), 30 kHz SCS (`mu = 1`), TDD (`DDDDDDDSUU`), and 20 / 40 / 100 MHz bandwidth with a programmable test USIM (matching MCC/MNC/IMSI/K/OPc and `internet` APN).

## 3. Ordered Qualification Gates

| Stage | Action | Pass Criteria |
| :--- | :--- | :--- |
| **0. Host & Timing** | Run `sw/du/run_orin.py` preflight & strict OFH emulator check; verify `PREEMPT_RT` kernel, isolated DU CPUs, 25GbE `FEC off`/`autoneg off`, and `ptp4l`/`phc2sys` lock | Zero early/late/drop/corrupt/sequence errors, complete simultaneous trace, and locked hardware PHC servo (`s2`/`s3`) |
| **1. O-RU RF Readiness** | Load timing-closed bitstream (`oru.bit`/`.hwh`), configure board clocks (`8A34001`+CLK104 or GPSDO), verify RFDC/MTS lock, TDD T/R switch windows, and calibrated power/attenuation | Verified bitstream/HWH hashes, RFDC/MTS lock, clean TX/RX switch timing, and `ru_daemon` + M-plane running |
| **2. Open5GS 2.7.7 Core** | Install Open5GS 2.7.7 + MongoDB + WebUI per upstream guide; review & install merged configs; provision test SIM | NRF/SCP/AMF/AUSF/UDM/UDR/PCF/NSSF/BSF/SMF/UPF healthy, SMF–UPF PFCP association up, PLMN/TAC/slice/DNN consistent |
| **3. N2 / N3 Link** | Launch `gnb -c gnb-sa.yml` pinned to isolated DU CPUs (`taskset` / `chrt`) | AMF logs NG Setup Request/Response on SCTP port `38412`; gNB reports AMF connected; N3 UDP `2152` reachable to UPF |
| **4. RF Registration** | Power on / toggle airplane mode on COTS 5G-SA UE | SSB/PBCH decode, PRACH/RAR, RRC Setup, NAS authentication/security, and Registration Accept with zero O-RU late/drop/sequence faults |
| **5. PDU Session & Data** | Establish PDU session on DNN `internet` (SST `1`); verify `ogstun` routing (`10.45.0.0/16`, gateway `10.45.0.1`) | UE receives IPv4 in pool, bidirectional ping to gateway succeeds, followed by sustained `iperf3` DL/UL throughput & BLER check |
| **6. Repeatability** | Repeat detach/attach, idle-to-active, and bandwidth switch (`20 / 40 / 100 MHz`) | Zero new timing/drop/sequence faults and repeatable RF/PHC synchronization across restarts |

## 4. Core Host Isolation and References

- Run Open5GS, MongoDB, and WebUI on a separate host or dedicated housekeeping CPUs — never share isolated DU timing CPUs with core services.
- Keep `ogstun` (`10.45.0.0/16` / `10.45.0.1`) consistent across SMF, UPF, and host routing/NAT rules, and ensure firewall access for SCTP `38412` (N2) and UDP `2152` (N3).
- Upstream references:
  - Open5GS Quickstart (`https://open5gs.org/open5gs/docs/guide/01-quickstart/`) and `v2.7.7` configs (`https://github.com/open5gs/open5gs/tree/v2.7.7/configs/open5gs`)
  - OCUDU Installation Manual (`https://docs.ocudu.org/user_manual/installation/`)
