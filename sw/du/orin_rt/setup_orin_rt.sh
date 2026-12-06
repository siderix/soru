#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Scalable real-time CPU isolation and multi-queue NIC (E810 ice / ConnectX mlx5)
# setup for OCUDU AF_PACKET O-DU on Jetson AGX Orin or any N-core Linux host.
#
# Partitions online/isolated CPUs cleanly with zero core overlap:
#   - Housekeeping + NIC TX completion IRQs : Core 0 (non-isolated)
#   - OCUDU main_pool (LDPC/PHY/MAC/CU)     : non-isolated worker cores
#   - NIC RX queue 0 IRQ (NAPI softirq)     : dedicated non-isolated core
#   - Isolated RT OFH plane (isolcpus/nohz_full/rcu_nocbs):
#       * ru_timing                         : 1 dedicated core (SCHED_FIFO 99)
#       * TX lanes 0..W-1 (1 per eAxC)      : W dedicated cores -> XPS tx-1..tx-W
#       * ofh_eth_rx (dedicated poll/drain) : 1 dedicated core (SCHED_FIFO 98)
#
# Usage:
#   bash setup_orin_rt.sh --pf eth1 --tx-workers 2 --print-env
#   bash setup_orin_rt.sh --pf eth1 --tx-workers 2 --show-boot-args
#   sudo bash setup_orin_rt.sh --pf eth1 --tx-workers 2 [--mtu 1500] [--dry-run]
#   sudo bash setup_orin_rt.sh --tx-workers 2 --apply-extlinux [/boot/extlinux/extlinux.conf]
set -euo pipefail

PF="eth1"
TX_WORKERS="2"
MTU="1500"
CPUS_OVERRIDE=""
ISOLATED_OVERRIDE="__AUTO__"
RX_CPU_OVR=""
TX_CPUS_OVR=""
TIMING_CPU_OVR=""
RX_IRQ_CPU_OVR=""
TX_IRQ_CPU_OVR=""
MAIN_CPUS_OVR=""
NO_CLOCKS=0
PRINT_ENV=0
SHOW_BOOT_ARGS=0
APPLY_EXTLINUX=""
DRY_RUN=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --pf) PF="$2"; shift 2 ;;
    --tx-workers) TX_WORKERS="$2"; shift 2 ;;
    --mtu) MTU="$2"; shift 2 ;;
    --cpus) CPUS_OVERRIDE="$2"; shift 2 ;;
    --isolated-cpus) ISOLATED_OVERRIDE="$2"; shift 2 ;;
    --rx-cpu) RX_CPU_OVR="$2"; shift 2 ;;
    --tx-cpus) TX_CPUS_OVR="$2"; shift 2 ;;
    --timing-cpu) TIMING_CPU_OVR="$2"; shift 2 ;;
    --rx-irq-cpu) RX_IRQ_CPU_OVR="$2"; shift 2 ;;
    --tx-irq-cpu) TX_IRQ_CPU_OVR="$2"; shift 2 ;;
    --main-cpus) MAIN_CPUS_OVR="$2"; shift 2 ;;
    --no-clocks) NO_CLOCKS=1; shift ;;
    --print-env) PRINT_ENV=1; shift ;;
    --show-boot-args) SHOW_BOOT_ARGS=1; shift ;;
    --apply-extlinux)
      if [[ $# -ge 2 && "$2" != --* ]]; then
        APPLY_EXTLINUX="$2"; shift 2
      else
        APPLY_EXTLINUX="/boot/extlinux/extlinux.conf"; shift
      fi
      ;;
    --dry-run) DRY_RUN=1; shift ;;
    -h|--help) sed -n '2,20p' "$0"; exit 0 ;;
    *) echo "Unknown arg: $1" >&2; exit 2 ;;
  esac
done

PLAN_ENV="$(python3 - "$TX_WORKERS" "$CPUS_OVERRIDE" "$ISOLATED_OVERRIDE" \
  "$RX_CPU_OVR" "$TX_CPUS_OVR" "$TIMING_CPU_OVR" "$RX_IRQ_CPU_OVR" "$TX_IRQ_CPU_OVR" "$MAIN_CPUS_OVR" <<'PY'
from __future__ import annotations
import sys
from pathlib import Path

req_w = int(sys.argv[1])
cpus_ovr, iso_ovr = sys.argv[2], sys.argv[3]
rx_ovr, tx_ovr, tim_ovr, rx_irq_ovr, tx_irq_ovr, main_ovr = sys.argv[4:10]
if req_w < 1 or req_w > 8:
    raise SystemExit(f"Unsupported --tx-workers {req_w} (expected 1..8)")

def parse_cpulist(spec: str) -> list[int]:
    spec = spec.strip()
    if not spec:
        return []
    out = set()
    for part in spec.split(","):
        part = part.strip()
        if not part:
            continue
        if "-" in part:
            lo, hi = part.split("-", 1)
            out.update(range(int(lo), int(hi) + 1))
        else:
            out.add(int(part))
    return sorted(out)

def fmt_cpulist(cpus: list[int]) -> str:
    if not cpus:
        return ""
    cpus = sorted(set(cpus))
    ranges = []
    start = prev = cpus[0]
    for c in cpus[1:]:
        if c == prev + 1:
            prev = c
        else:
            ranges.append(f"{start}-{prev}" if start != prev else f"{start}")
            start = prev = c
    ranges.append(f"{start}-{prev}" if start != prev else f"{start}")
    return ",".join(ranges)

def cpumask_hex(cpus: list[int], total_cpus: int) -> str:
    nwords = max(1, (total_cpus + 31) // 32)
    mask = 0
    for c in cpus:
        mask |= (1 << c)
    words = [f"{(mask >> (32 * i)) & 0xFFFFFFFF:08x}" for i in range(nwords - 1, -1, -1)]
    return ",".join(words)

if cpus_ovr:
    online = list(range(int(cpus_ovr))) if cpus_ovr.isdigit() else parse_cpulist(cpus_ovr)
else:
    online = parse_cpulist(Path("/sys/devices/system/cpu/online").read_text())

if iso_ovr == "__AUTO__":
    iso_path = Path("/sys/devices/system/cpu/isolated")
    isolated = [c for c in parse_cpulist(iso_path.read_text()) if c in online] if iso_path.exists() else []
else:
    isolated = [c for c in parse_cpulist(iso_ovr) if c in online]

n = len(online)
if n < 4:
    raise SystemExit(f"Need at least 4 online CPUs for RT layout (found {n})")

# Cap TX workers gracefully if host has fewer CPUs than housekeeping + main + rx_irq + timing + W + rx.
max_w = max(1, min(8, n - 4))
w = min(req_w, max_w)
if w != req_w:
    print(f"Warning: capped --tx-workers from {req_w} to {w} for {n}-CPU host", file=sys.stderr)

housekeeping = online[0]
non_hk = [c for c in online if c != housekeeping]
need_rt = 2 + w  # timing + W tx lanes + rx

# Prefer already-isolated CPUs (highest IDs first), then top up from highest non-housekeeping CPUs.
rt_pool = sorted(isolated)[-need_rt:] if isolated else []
if len(rt_pool) < need_rt:
    extra = [c for c in reversed(non_hk) if c not in rt_pool]
    rt_pool = sorted(rt_pool + extra[: need_rt - len(rt_pool)])

timing_cpu = int(tim_ovr) if tim_ovr else rt_pool[0]
tx_cpus = [int(x) for x in tx_ovr.split(",") if x.strip()] if tx_ovr else rt_pool[1 : 1 + w]
rx_cpu = int(rx_ovr) if rx_ovr else rt_pool[1 + w]
w = len(tx_cpus)

rt_assigned = sorted(set([timing_cpu, rx_cpu] + tx_cpus))
isolated_active = 1 if set(rt_assigned).issubset(set(isolated)) else 0

# Non-isolated pool for housekeeping, NIC IRQs, and main_pool (never place IRQs on isolated CPUs).
non_rt = [c for c in online if c not in rt_assigned and c not in isolated]
if len(non_rt) < 2:
    non_rt = [c for c in online if c not in rt_assigned]

tx_irq_cpu = int(tx_irq_ovr) if tx_irq_ovr else non_rt[0]
if rx_irq_ovr:
    rx_irq_cpu = int(rx_irq_ovr)
else:
    rx_irq_cpu = non_rt[-1] if len(non_rt) >= 3 else non_rt[0]

if main_ovr:
    main_cpus = parse_cpulist(main_ovr)
else:
    main_cpus = [c for c in non_rt if c not in (housekeeping, rx_irq_cpu)]
    if not main_cpus:
        main_cpus = [c for c in non_rt if c != housekeeping] or [housekeeping]

max_cpu_id = max(online) + 1
print(f"ORIN_ONLINE_COUNT={n}")
print(f"ORIN_ISOLATED_CURRENT={fmt_cpulist(isolated)}")
print(f"ORIN_ISOLATED_ACTIVE={isolated_active}")
print(f"ORIN_ISOLCPUS_RECOMMENDED={fmt_cpulist(rt_assigned)}")
print(f"ORIN_HOUSEKEEPING_CPU={housekeeping}")
print(f"ORIN_TIMING_CPU={timing_cpu}")
print(f"ORIN_TX_WORKERS={w}")
print(f"ORIN_TX_CPUS={','.join(str(c) for c in tx_cpus)}")
print(f"ORIN_TX_CPU0={tx_cpus[0]}")
print(f"ORIN_RX_CPU={rx_cpu}")
print(f"ORIN_RX_IRQ_CPU={rx_irq_cpu}")
print(f"ORIN_TX_IRQ_CPU={tx_irq_cpu}")
print(f"ORIN_MAIN_POOL_CPUS={fmt_cpulist(main_cpus)}")
print(f"ORIN_MAIN_POOL_THREADS={len(main_cpus)}")
print(f"ORIN_COMBINED_QUEUES={1 + w}")
print(f"ORIN_HK_XPS_HEX={cpumask_hex([housekeeping], max_cpu_id)}")
for idx, c in enumerate(tx_cpus):
    print(f"ORIN_TX_XPS_HEX_{idx}={cpumask_hex([c], max_cpu_id)}")
PY
)"

if [[ "$PRINT_ENV" -eq 1 ]]; then
  printf '%s\n' "$PLAN_ENV"
  exit 0
fi

eval "$PLAN_ENV"
BOOT_ARGS="isolcpus=${ORIN_ISOLCPUS_RECOMMENDED} nohz_full=${ORIN_ISOLCPUS_RECOMMENDED} rcu_nocbs=${ORIN_ISOLCPUS_RECOMMENDED}"

if [[ "$SHOW_BOOT_ARGS" -eq 1 ]]; then
  cat <<EOF
Recommended kernel RT isolation arguments (${ORIN_ONLINE_COUNT}-CPU host, ${ORIN_TX_WORKERS} TX lanes):
  ${BOOT_ARGS}

Jetson AGX Orin (/boot/extlinux/extlinux.conf):
  Append the above tokens to the primary APPEND line, or run:
    sudo bash $0 --tx-workers ${ORIN_TX_WORKERS} --apply-extlinux

Generic Linux (GRUB /etc/default/grub):
  Add to GRUB_CMDLINE_LINUX_DEFAULT, run sudo update-grub, and reboot.
EOF
  exit 0
fi

if [[ -n "$APPLY_EXTLINUX" ]]; then
  [[ -f "$APPLY_EXTLINUX" ]] || { echo "extlinux.conf not found: $APPLY_EXTLINUX" >&2; exit 1; }
  if [[ "$DRY_RUN" -eq 0 && ! -w "$APPLY_EXTLINUX" ]]; then
    echo "Modifying ${APPLY_EXTLINUX} requires write permission (use sudo or --dry-run)." >&2
    exit 1
  fi
  python3 - "$APPLY_EXTLINUX" "$BOOT_ARGS" "$DRY_RUN" <<'PY'
import re, shutil, sys
from pathlib import Path

path = Path(sys.argv[1])
boot_args = sys.argv[2]
dry = int(sys.argv[3])
lines = path.read_text().splitlines(keepends=True)
updated = False
out = []
for line in lines:
    if not updated and re.match(r"^\s*APPEND\s+", line):
        nl = "\n" if line.endswith("\n") else ""
        cleaned = re.sub(r"\s+(?:isolcpus|nohz_full|rcu_nocbs)=\S+", "", line.rstrip("\r\n"))
        out.append(f"{cleaned} {boot_args}{nl}")
        updated = True
    else:
        out.append(line)
if not updated:
    raise SystemExit(f"No APPEND line found in {path}")
if dry:
    print(f"[dry-run] Would backup {path} -> {path}.bak and set:")
    for line in out:
        if re.match(r"^\s*APPEND\s+", line):
            print(" ", line.rstrip())
else:
    backup = path.with_suffix(path.suffix + ".bak")
    if not backup.exists():
        shutil.copy2(path, backup)
    path.write_text("".join(out))
    print(f"Updated {path} (backup at {backup}). Reboot to activate: {boot_args}")
PY
  exit 0
fi

run_cmd() {
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '[dry-run]'
    printf ' %q' "$@"
    printf '\n'
  else
    "$@"
  fi
}

write_sysfs() {
  local val="$1" dst="$2"
  if [[ "$DRY_RUN" -eq 1 ]]; then
    printf '[dry-run] echo %q > %q\n' "$val" "$dst"
  elif [[ -w "$dst" ]]; then
    printf '%s\n' "$val" > "$dst"
  else
    echo "Warning: cannot write ${dst}" >&2
  fi
}

if [[ "$DRY_RUN" -eq 0 && "$(id -u)" -ne 0 ]]; then
  echo "Host NIC/RT configuration requires root (run with sudo, --dry-run, or --print-env)." >&2
  exit 1
fi

cat <<EOF
Orin / Linux O-DU Real-Time Layout (${ORIN_ONLINE_COUNT} CPUs, interface=${PF}, tx_workers=${ORIN_TX_WORKERS}):
  Housekeeping / TX IRQs : CPU ${ORIN_HOUSEKEEPING_CPU} (tx-0 + tx-1..tx-${ORIN_TX_WORKERS} IRQs)
  OCUDU main_pool        : CPUs ${ORIN_MAIN_POOL_CPUS} (${ORIN_MAIN_POOL_THREADS} threads)
  NIC RX queue 0 IRQ     : CPU ${ORIN_RX_IRQ_CPU}
  ru_timing (SCHED_FIFO) : CPU ${ORIN_TIMING_CPU}
  OFH TX lanes (XPS)     : CPUs ${ORIN_TX_CPUS} -> queues tx-1..tx-${ORIN_TX_WORKERS}
  ofh_eth_rx (SCHED_FIFO): CPU ${ORIN_RX_CPU}
  Kernel isolcpus active : ${ORIN_ISOLATED_ACTIVE} (current='${ORIN_ISOLATED_CURRENT}', recommended='${ORIN_ISOLCPUS_RECOMMENDED}')
EOF
if [[ "$ORIN_ISOLATED_ACTIVE" -eq 0 ]]; then
  echo "  TIP: For lowest tail jitter, boot with: ${BOOT_ARGS}"
fi

# 1. Unlimited RT runtime + socket buffer headroom for 16 MiB SO_SNDBUF/SO_RCVBUF.
run_cmd sysctl -q -w \
  kernel.sched_rt_runtime_us=-1 \
  net.core.rmem_max=33554432 \
  net.core.wmem_max=33554432 \
  net.core.rmem_default=16777216 \
  net.core.wmem_default=16777216 \
  net.core.netdev_max_backlog=16384

# 1b. Linux cgroup v1 CONFIG_RT_GROUP_SCHED (Tegra L4T Docker): pre-create parent
# cgroup with RT budget so container threads can enter SCHED_FIFO without EPERM.
CGROUP_RT_PARENT="/sys/fs/cgroup/cpu/oru-managed-du"
if [[ -e "/sys/fs/cgroup/cpu/cpu.rt_runtime_us" ]]; then
  run_cmd mkdir -p "$CGROUP_RT_PARENT"
  write_sysfs 950000 "${CGROUP_RT_PARENT}/cpu.rt_runtime_us"
elif [[ "$DRY_RUN" -eq 1 ]]; then
  echo "[dry-run] If cgroup v1 cpu.rt_runtime_us exists: mkdir -p ${CGROUP_RT_PARENT} && echo 950000 > ${CGROUP_RT_PARENT}/cpu.rt_runtime_us"
fi

# 2. Lock CPU/memory clocks (Jetson MAXN or generic performance governor).
if [[ "$NO_CLOCKS" -eq 0 ]]; then
  if command -v nvpmodel >/dev/null 2>&1; then
    run_cmd nvpmodel -m 0 || true
  fi
  if command -v jetson_clocks >/dev/null 2>&1; then
    run_cmd jetson_clocks || true
  elif [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[dry-run] Set /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor -> performance"
  else
    for gov in /sys/devices/system/cpu/cpu*/cpufreq/scaling_governor; do
      [[ -e "$gov" ]] && write_sysfs performance "$gov"
    done
  fi
fi

# 3. Stop irqbalance if active so it cannot migrate pinned NIC IRQs back onto RT cores.
if command -v systemctl >/dev/null 2>&1 && systemctl is-active --quiet irqbalance 2>/dev/null; then
  run_cmd systemctl stop irqbalance || true
fi

# 4. Configure multi-queue NIC channels idempotently (avoid unnecessary link/PTP flaps on mode switches).
if [[ "$DRY_RUN" -eq 1 || -d "/sys/class/net/${PF}" ]]; then
  CUR_COMBINED=""
  if [[ "$DRY_RUN" -eq 0 ]]; then
    CUR_COMBINED="$(ethtool -l "$PF" 2>/dev/null | awk '/Current hardware settings:/{f=1;next} f && /Combined:/{print $2; exit}' || true)"
  fi
  if [[ "$DRY_RUN" -eq 1 || -z "$CUR_COMBINED" || "$CUR_COMBINED" -lt "$ORIN_COMBINED_QUEUES" ]]; then
    run_cmd ethtool -L "$PF" combined "$ORIN_COMBINED_QUEUES" || true
  fi
  run_cmd ethtool -C "$PF" adaptive-rx off adaptive-tx off rx-usecs 0 tx-usecs 0 || true
  CUR_RX=""
  CUR_TX=""
  if [[ "$DRY_RUN" -eq 0 ]]; then
    CUR_RX="$(ethtool -g "$PF" 2>/dev/null | awk '/Current hardware settings:/{f=1;next} f && /^RX:/{print $2; exit}' || true)"
    CUR_TX="$(ethtool -g "$PF" 2>/dev/null | awk '/Current hardware settings:/{f=1;next} f && /^TX:/{print $2; exit}' || true)"
  fi
  if [[ "$DRY_RUN" -eq 1 || "$CUR_RX" != "4096" || "$CUR_TX" != "4096" ]]; then
    run_cmd ethtool -G "$PF" rx 4096 tx 4096 || true
  fi
  run_cmd ethtool -X "$PF" equal 1 || true
  CUR_MTU=""
  [[ -r "/sys/class/net/${PF}/mtu" ]] && CUR_MTU="$(cat "/sys/class/net/${PF}/mtu" 2>/dev/null || true)"
  if [[ "$DRY_RUN" -eq 1 || "$CUR_MTU" != "$MTU" ]]; then
    run_cmd ip link set "$PF" mtu "$MTU" up
  fi

  # 5. Disable RPS/RFS on all RX queues so NAPI stays strictly on ORIN_RX_IRQ_CPU.
  if [[ "$DRY_RUN" -eq 1 ]]; then
    echo "[dry-run] Disable rps_cpus/rps_flow_cnt on /sys/class/net/${PF}/queues/rx-*"
    echo "[dry-run] Set tx-0/xps_cpus=${ORIN_HK_XPS_HEX} (CPU ${ORIN_HOUSEKEEPING_CPU})"
    IFS=',' read -r -a _tx_arr <<< "$ORIN_TX_CPUS"
    for idx in "${!_tx_arr[@]}"; do
      q=$((idx + 1))
      hex_var="ORIN_TX_XPS_HEX_${idx}"
      echo "[dry-run] Set tx-${q}/xps_cpus=${!hex_var} (CPU ${_tx_arr[$idx]})"
    done
    echo "[dry-run] Pin ${PF} queue 0 IRQ -> CPU ${ORIN_RX_IRQ_CPU}, queues 1..${ORIN_TX_WORKERS} IRQs -> CPU ${ORIN_TX_IRQ_CPU}"
  else
    for rxq in /sys/class/net/"$PF"/queues/rx-*; do
      [[ -e "${rxq}/rps_cpus" ]] && write_sysfs 0 "${rxq}/rps_cpus"
      [[ -e "${rxq}/rps_flow_cnt" ]] && write_sysfs 0 "${rxq}/rps_flow_cnt"
    done

    # 6. Program XPS: queue 0 -> housekeeping; queues 1..W -> TX lanes 0..W-1.
    [[ -e "/sys/class/net/${PF}/queues/tx-0/xps_cpus" ]] && \
      write_sysfs "$ORIN_HK_XPS_HEX" "/sys/class/net/${PF}/queues/tx-0/xps_cpus"
    IFS=',' read -r -a _tx_arr <<< "$ORIN_TX_CPUS"
    for idx in "${!_tx_arr[@]}"; do
      q=$((idx + 1))
      hex_var="ORIN_TX_XPS_HEX_${idx}"
      xps_file="/sys/class/net/${PF}/queues/tx-${q}/xps_cpus"
      [[ -e "$xps_file" ]] && write_sysfs "${!hex_var}" "$xps_file"
    done

    # 7. Pin NIC MSI-X IRQs: queue 0 -> ORIN_RX_IRQ_CPU; queues 1..W & misc -> ORIN_TX_IRQ_CPU.
    MSI_DIR="/sys/class/net/${PF}/device/msi_irqs"
    if [[ -d "$MSI_DIR" ]]; then
      for irq_path in "${MSI_DIR}"/*; do
        irq="$(basename "$irq_path")"
        [[ -w "/proc/irq/${irq}/smp_affinity_list" ]] || continue
        line="$(awk -v id="${irq}:" '$1 == id {print; exit}' /proc/interrupts || true)"
        if [[ "$line" =~ (TxRx-0|rx-0|comp0@)($|[[:space:]]) ]]; then
          write_sysfs "$ORIN_RX_IRQ_CPU" "/proc/irq/${irq}/smp_affinity_list"
        else
          write_sysfs "$ORIN_TX_IRQ_CPU" "/proc/irq/${irq}/smp_affinity_list"
        fi
      done
    fi
  fi
else
  echo "Warning: interface ${PF} not found; skipped ethtool/XPS/IRQ setup." >&2
fi
