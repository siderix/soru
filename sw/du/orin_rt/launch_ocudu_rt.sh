#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Software-switchable Orin OCUDU gNB launcher for Siderix O-RU (ZCU216/ZCU208/RFSoC 4x2).
#
# Provides runtime switches for:
#   --bw 20|40|100          Channel bandwidth (MHz)
#   --band auto|n48|n78     Band selection (`auto`: n48 for 20/40 MHz, n78 for 100 MHz
#                           at 3625.14 MHz / dl_arfcn 641676 within the n48 BPF)
#   --antennas 2t2r|1t1r|4t4r Antenna mode (default 2t2r)
#   --transport af-packet|af-packet-batch|dpdk-vf
#                           Software switch for 100 MHz MTU-1500 packet I/O:
#                             af-packet       : stock OCUDU AF_PACKET (OCUDU_AF_PACKET_BATCH=0)
#                             af-packet-batch : parallel per-eAxC sendmmsg + dedicated RX thread + PACKET_QDISC_BYPASS
#                             dpdk-vf         : native OCUDU DPDK on an E810 SR-IOV VF (PF stays on ice for ptp4l)
#   --tx-workers auto|<W>   Parallel AF_PACKET TX lanes (1..8; auto=2 for 100 MHz 2T2R, 4 for 4T4R, 1 otherwise)
#   --tx-spin-us <us>       Hybrid RT worker spin window before futex sleep (default 200)
#   --rt-layout auto|off    Auto-partition isolated RT CPUs + expert_execution in gnb.yml (default auto)
#   --apply-nic-rt          Run setup_orin_rt.sh on host (multi-queue XPS/IRQ/sysctls) before launching gNB
#   --iq-scaling <float>    Optional ru_ofh.iq_scaling override (e.g. raise DL headroom while clipped==0)
#   --rtprio on|off         Docker --ulimit rtprio=99 --ulimit memlock=-1 (default on)
#   --cgroup-rt auto|on|off cgroup v1 CONFIG_RT_GROUP_SCHED budget (--cgroup-parent + --cpu-rt-runtime=950000;
#                           default auto enables on L4T / cgroup v1 RT-group hosts)
#   --e810-freq-ppb <ppb>   Optional free-running E810 GM frequency trim (e.g. 8587 when GPSDO absent)
#   --vf-pci <bdf>          VF PCI BDF for --transport dpdk-vf (e.g. 0005:01:01.0)
#   --cpus <N>              Optional CPU topology override forwarded to setup_orin_rt.sh
#   --isolated-cpus <spec>  Optional isolated-CPU override forwarded to setup_orin_rt.sh
#   --image <docker-image>  OCUDU Docker image (default: oru-managed-du:latest)
#   --gnb-cfg <path>        Base gnb.yml path (auto-selected from operating-profile if omitted)
#   --dry-run               Print resolved config & docker command without running
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PKG_ROOT="$(cd "${HERE}/.." && pwd)"

BW="100"
BAND="auto"
ANTENNAS="2t2r"
TRANSPORT="auto"
TX_WORKERS="auto"
TX_SPIN_US="200"
RT_LAYOUT="auto"
APPLY_NIC_RT=0
IQ_SCALING=""
RTPRIO="on"
CGROUP_RT="auto"
PF="eth1"
VF_PCI=""
E810_FREQ_PPB=""
CPUS_OVERRIDE=""
ISOLATED_OVERRIDE=""
IMAGE="oru-managed-du:latest"
CONTAINER_NAME="oru-managed-du"
GNB_CFG=""
OUT_DIR="/var/tmp/orin-du-runtime"
DRY_RUN=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --bw) BW="$2"; shift 2 ;;
    --band) BAND="$2"; shift 2 ;;
    --antennas) ANTENNAS="$2"; shift 2 ;;
    --transport) TRANSPORT="$2"; shift 2 ;;
    --tx-workers) TX_WORKERS="$2"; shift 2 ;;
    --tx-spin-us) TX_SPIN_US="$2"; shift 2 ;;
    --rt-layout) RT_LAYOUT="$2"; shift 2 ;;
    --apply-nic-rt) APPLY_NIC_RT=1; shift ;;
    --iq-scaling) IQ_SCALING="$2"; shift 2 ;;
    --rtprio) RTPRIO="$2"; shift 2 ;;
    --cgroup-rt) CGROUP_RT="$2"; shift 2 ;;
    --pf) PF="$2"; shift 2 ;;
    --vf-pci) VF_PCI="$2"; shift 2 ;;
    --e810-freq-ppb) E810_FREQ_PPB="$2"; shift 2 ;;
    --cpus) CPUS_OVERRIDE="$2"; shift 2 ;;
    --isolated-cpus) ISOLATED_OVERRIDE="$2"; shift 2 ;;
    --image) IMAGE="$2"; shift 2 ;;
    --name) CONTAINER_NAME="$2"; shift 2 ;;
    --gnb-cfg) GNB_CFG="$2"; shift 2 ;;
    --out-dir) OUT_DIR="$2"; shift 2 ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help) sed -n '2,28p' "$0"; exit 0 ;;
    *) echo "Unknown arg: $1" >&2; exit 2 ;;
  esac
done

case "$BW" in 20|40|100) ;; *) echo "Unsupported --bw: $BW (use 20, 40, or 100)" >&2; exit 2 ;; esac
case "$ANTENNAS" in 1t1r|2t2r|4t4r) ;; *) echo "Unsupported --antennas: $ANTENNAS (use 1t1r, 2t2r, or 4t4r)" >&2; exit 2 ;; esac
if [[ "$BAND" == "auto" ]]; then
  if [[ "$BW" == "100" ]]; then BAND="n78"; else BAND="n48"; fi
fi
case "$BAND" in n48|n78) ;; *) echo "Unsupported --band: $BAND (use auto, n48, or n78)" >&2; exit 2 ;; esac
if [[ "$TRANSPORT" == "auto" ]]; then
  if [[ "$BW" == "100" ]]; then TRANSPORT="af-packet-batch"; else TRANSPORT="af-packet"; fi
fi
case "$TRANSPORT" in af-packet|af-packet-batch|dpdk-vf) ;; *) echo "Unsupported --transport: $TRANSPORT" >&2; exit 2 ;; esac
case "$RT_LAYOUT" in auto|off) ;; *) echo "Unsupported --rt-layout: $RT_LAYOUT (use auto or off)" >&2; exit 2 ;; esac
case "$CGROUP_RT" in auto|on|off) ;; *) echo "Unsupported --cgroup-rt: $CGROUP_RT (use auto, on, or off)" >&2; exit 2 ;; esac
if [[ "$TRANSPORT" == "dpdk-vf" && -z "$VF_PCI" ]]; then
  echo "--transport dpdk-vf requires --vf-pci <BDF> (run setup_e810_sriov_dpdk.sh first)" >&2
  exit 2
fi

if [[ "$TX_WORKERS" == "auto" ]]; then
  if [[ "$TRANSPORT" != "af-packet-batch" || "$ANTENNAS" == "1t1r" ]]; then
    TX_WORKERS="1"
  elif [[ "$ANTENNAS" == "4t4r" ]]; then
    TX_WORKERS="4"
  elif [[ "$BW" == "100" ]]; then
    TX_WORKERS="2"
  else
    TX_WORKERS="1"
  fi
fi

# Compute deterministic CPU/queue layout from single-source setup_orin_rt.sh when RT layout is active.
USE_RT_LAYOUT=0
if [[ "$RT_LAYOUT" == "auto" && "$RTPRIO" == "on" && "$TRANSPORT" == "af-packet-batch" && -x "${HERE}/setup_orin_rt.sh" ]]; then
  USE_RT_LAYOUT=1
  RT_PLAN_ARGS=(--pf "$PF" --tx-workers "$TX_WORKERS" --print-env)
  [[ -n "$CPUS_OVERRIDE" ]] && RT_PLAN_ARGS+=(--cpus "$CPUS_OVERRIDE")
  [[ -n "$ISOLATED_OVERRIDE" ]] && RT_PLAN_ARGS+=(--isolated-cpus "$ISOLATED_OVERRIDE")
  eval "$(bash "${HERE}/setup_orin_rt.sh" "${RT_PLAN_ARGS[@]}")"
  TX_WORKERS="$ORIN_TX_WORKERS"
fi

if [[ -z "$GNB_CFG" ]]; then
  GNB_CFG="${PKG_ROOT}/operating-profile/${BAND}/peer/${BW}MHz/nominal/gnb.yml"
fi
[[ -f "$GNB_CFG" ]] || { echo "Missing base gnb.yml: $GNB_CFG" >&2; exit 1; }

mkdir -p "$OUT_DIR"
RESOLVED_CFG="${OUT_DIR}/gnb-${BAND}-${BW}MHz-${ANTENNAS}-${TRANSPORT}.yml"
cp "$GNB_CFG" "$RESOLVED_CFG"

python3 - "$RESOLVED_CFG" "$ANTENNAS" "$TRANSPORT" "$VF_PCI" "$IQ_SCALING" \
  "$USE_RT_LAYOUT" "${ORIN_MAIN_POOL_CPUS:-}" "${ORIN_MAIN_POOL_THREADS:-}" \
  "${ORIN_TIMING_CPU:-}" "${ORIN_TX_CPU0:-}" <<'PY'
import sys, re
from pathlib import Path

path, antennas, transport, vf_pci, iq_scaling = sys.argv[1:6]
use_rt, main_cpus, main_threads, timing_cpu, tx_cpu0 = sys.argv[6:11]
text = Path(path).read_text()

if antennas == "1t1r":
    text = re.sub(r"nof_antennas_dl:\s*\d+", "nof_antennas_dl: 1", text)
    text = re.sub(r"nof_antennas_ul:\s*\d+", "nof_antennas_ul: 1", text)
    text = re.sub(r"dl_port_id:\n(?:\s*-\s*\d+\n?)+", "dl_port_id:\n    - 0\n", text)
    text = re.sub(r"ul_port_id:\n(?:\s*-\s*\d+\n?)+", "ul_port_id:\n    - 0\n", text)
    text = re.sub(r"prach_port_id:\n(?:\s*-\s*\d+\n?)+", "prach_port_id:\n    - 4\n", text)
elif antennas == "4t4r":
    text = re.sub(r"nof_antennas_dl:\s*\d+", "nof_antennas_dl: 4", text)
    text = re.sub(r"nof_antennas_ul:\s*\d+", "nof_antennas_ul: 4", text)
    text = re.sub(r"dl_port_id:\n(?:\s*-\s*\d+\n?)+", "dl_port_id:\n    - 0\n    - 1\n    - 2\n    - 3\n", text)
    text = re.sub(r"ul_port_id:\n(?:\s*-\s*\d+\n?)+", "ul_port_id:\n    - 0\n    - 1\n    - 2\n    - 3\n", text)
    text = re.sub(r"prach_port_id:\n(?:\s*-\s*\d+\n?)+", "prach_port_id:\n    - 4\n    - 5\n    - 6\n    - 7\n", text)

if iq_scaling:
    if re.search(r"^\s*iq_scaling:\s*\S+", text, re.M):
        text = re.sub(r"^(\s*iq_scaling:\s*)\S+", rf"\g<1>{iq_scaling}", text, flags=re.M)
    else:
        text = re.sub(r"(^ru_ofh:\n)", rf"\g<1>  iq_scaling: {iq_scaling}\n", text, flags=re.M)

if transport == "dpdk-vf":
    text = re.sub(r"network_interface:\s*\S+", f'network_interface: "{vf_pci}"', text)
    if "\nhal:" not in text and not text.startswith("hal:"):
        text = f'hal:\n  eal_args: "--lcores (0-1)@(0-1) -n 4 --file-prefix ocudu_vf -a {vf_pci}"\n' + text

if use_rt == "1" and main_cpus and main_threads and timing_cpu and tx_cpu0:
    # Strip any existing top-level expert_execution block so regeneration is idempotent.
    text = re.sub(r"(?ms)^expert_execution:\n(?:[ \t]+.*\n|\n)*", "", text).rstrip() + "\n"
    text += (
        "expert_execution:\n"
        "  affinities:\n"
        f'    main_pool_cpus: "{main_cpus}"\n'
        "    ofh:\n"
        f'      timing_cpu: "{timing_cpu}"\n'
        "      txrx_cpus:\n"
        f'      - "{tx_cpu0}"\n'
        "  threads:\n"
        "    main_pool:\n"
        f"      nof_threads: {main_threads}\n"
        "    ofh:\n"
        "      enable_busy_waiting: true\n"
    )

Path(path).write_text(text)
PY

if [[ "$APPLY_NIC_RT" -eq 1 && "$USE_RT_LAYOUT" -eq 1 ]]; then
  SETUP_ARGS=(--pf "$PF" --tx-workers "$TX_WORKERS")
  [[ -n "$CPUS_OVERRIDE" ]] && SETUP_ARGS+=(--cpus "$CPUS_OVERRIDE")
  [[ -n "$ISOLATED_OVERRIDE" ]] && SETUP_ARGS+=(--isolated-cpus "$ISOLATED_OVERRIDE")
  [[ "$DRY_RUN" -eq 1 ]] && SETUP_ARGS+=(--dry-run)
  bash "${HERE}/setup_orin_rt.sh" "${SETUP_ARGS[@]}"
fi

if [[ -n "$E810_FREQ_PPB" && "$DRY_RUN" -eq 0 ]]; then
  phc_ctl "$PF" -- freq "$E810_FREQ_PPB"
fi

DOCKER_ARGS=(
  docker run --rm --name "$CONTAINER_NAME" --network host --privileged
  -v "${OUT_DIR}:${OUT_DIR}"
)
if [[ "$RTPRIO" == "on" ]]; then
  DOCKER_ARGS+=(--ulimit rtprio=99 --ulimit memlock=-1)
  USE_CGROUP_RT=0
  if [[ "$CGROUP_RT" == "on" ]]; then
    USE_CGROUP_RT=1
  elif [[ "$CGROUP_RT" == "auto" && -e "/sys/fs/cgroup/cpu/cpu.rt_runtime_us" ]]; then
    USE_CGROUP_RT=1
  fi
  if [[ "$USE_CGROUP_RT" -eq 1 ]]; then
    if [[ "$DRY_RUN" -eq 0 && -e "/sys/fs/cgroup/cpu/cpu.rt_runtime_us" ]]; then
      mkdir -p /sys/fs/cgroup/cpu/oru-managed-du
      printf '950000\n' > /sys/fs/cgroup/cpu/oru-managed-du/cpu.rt_runtime_us || true
    fi
    DOCKER_ARGS+=(--cgroup-parent=/oru-managed-du --cpu-rt-runtime=950000)
  fi
fi
if [[ "$TRANSPORT" == "af-packet-batch" ]]; then
  DOCKER_ARGS+=(
    -e OCUDU_AF_PACKET_BATCH=1
    -e "OCUDU_AF_PACKET_TX_WORKERS=${TX_WORKERS}"
    -e "OCUDU_AF_PACKET_TX_SPIN_US=${TX_SPIN_US}"
    -e OCUDU_AF_PACKET_RX_THREAD=1
  )
  if [[ "$USE_RT_LAYOUT" -eq 1 ]]; then
    DOCKER_ARGS+=(
      -e "OCUDU_AF_PACKET_TX_CPUS=${ORIN_TX_CPUS}"
      -e "OCUDU_AF_PACKET_RX_CPU=${ORIN_RX_CPU}"
      -e OCUDU_AF_PACKET_RT_PRIO=98
    )
  fi
elif [[ "$TRANSPORT" == "af-packet" ]]; then
  DOCKER_ARGS+=(-e OCUDU_AF_PACKET_BATCH=0 -e OCUDU_AF_PACKET_RX_THREAD=0)
elif [[ "$TRANSPORT" == "dpdk-vf" ]]; then
  DOCKER_ARGS+=(-v /dev/hugepages:/dev/hugepages -v /dev/vfio:/dev/vfio)
fi

CMD=("${DOCKER_ARGS[@]}" "$IMAGE" gnb -c "$RESOLVED_CFG")
echo "Resolved gNB config: ${RESOLVED_CFG} (band=${BAND}, bw=${BW} MHz, antennas=${ANTENNAS}, transport=${TRANSPORT}, tx_workers=${TX_WORKERS}, rtprio=${RTPRIO})"
if [[ "$USE_RT_LAYOUT" -eq 1 ]]; then
  echo "RT core partition: main_pool=${ORIN_MAIN_POOL_CPUS} (${ORIN_MAIN_POOL_THREADS}T), timing=${ORIN_TIMING_CPU}, tx=${ORIN_TX_CPUS} (XPS tx-1..tx-${ORIN_TX_WORKERS}), rx=${ORIN_RX_CPU}, rx_irq=${ORIN_RX_IRQ_CPU}, isolcpus_active=${ORIN_ISOLATED_ACTIVE}"
  if [[ "$ORIN_ISOLATED_ACTIVE" -eq 0 ]]; then
    echo "Recommended boot isolation: isolcpus=${ORIN_ISOLCPUS_RECOMMENDED} nohz_full=${ORIN_ISOLCPUS_RECOMMENDED} rcu_nocbs=${ORIN_ISOLCPUS_RECOMMENDED}"
  fi
fi
if [[ -n "$E810_FREQ_PPB" ]]; then
  echo "E810 free-running crystal trim: phc_ctl ${PF} -- freq ${E810_FREQ_PPB}"
fi
printf 'Launch command:'
printf ' %q' "${CMD[@]}"
printf '\n'

if [[ "$DRY_RUN" -eq 0 ]]; then
  exec "${CMD[@]}"
fi
