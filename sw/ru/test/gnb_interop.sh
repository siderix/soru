#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# The real OCUDU gNB as DU against the software-deployment daemon over a veth
# pair: about 20 s, so it is not a CTest. RT/trace mode needs host privileges.
#   unshare --user --map-root-user --net ./test/gnb_interop.sh <peer> <gnb> [seconds] [capture] [netconf|static|emulator]
# static uses ru_daemon directly; emulator uses OCUDU's ru_emulator as peer.
# with <gnb> from ./test/build_gnb.sh, the unpatched pinned release. A fourth
# argument records the first frames the RU admits to that file, which
# `ofh_vectors` turns into the fabric U-plane engine's test vectors.
# The client configures and activates the O-RU over NETCONF before the DU
# starts. Veth identity comes from DU input and immutable RU deployment.
set -euo pipefail
daemon="$(realpath "$1")"
gnb="$(realpath "$2")"
seconds="${3:-15}"
capture="${4:-}"
mode="${5:-netconf}"
[[ "$mode" == netconf || "$mode" == static || "$mode" == emulator ]]
ru="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
config="${INTEROP_CONFIG:-$ru/ru_config.json}"
output="${INTEROP_OUTPUT:-${TMPDIR:?set TMPDIR or INTEROP_OUTPUT for run artifacts}}"
mkdir -p "$output"
work="$(realpath "$(mktemp -d "$output/gnb-interop.XXXXXXXX")")"
python="${ORU_PYTHON:-$(dirname "$daemon")/mplane-stack/venv/bin/python}"
[[ "$mode" == netconf ]] || python="${ORU_PYTHON:-python3}"
"$python" - "${INTEROP_DEPLOYMENT:-$ru/ru_deployment.json}" "$work/ru_deployment.json" <<'PY'
import json, sys
content=json.load(open(sys.argv[1]))
content['datapath']='software'
with open(sys.argv[2],'w') as output: json.dump(content,output)
PY
"$python" "$ru/../du/oran_config.py" generate --config "${INTEROP_CONFIG:-$ru/ru_config.json}" --deployment "$work/ru_deployment.json" \
  --gnb-out "$work/gnb-source.yml" --activation-out "$work/activation.json"
ru_if="$("$python" -c 'import json,sys; print(json.load(open(sys.argv[1]))["network_interface"])' "$work/ru_deployment.json")"
export daemon work ru ru_if seconds capture python mode config
if [[ "$mode" != netconf ]]; then
  "$python" - "$ru/../du" "$work" <<'PY'
import json, os, sys, yaml
from pathlib import Path
sys.path.insert(0, sys.argv[1])
import oran_config as oc
w = Path(sys.argv[2])
g = oc.load_gnb(w / 'gnb-source.yml')
test = oc.coreless_gnb(g, {'ru_ofh': g['ru_ofh']}, str(w / 'ocudu-ofh-test.log'))
if os.environ.get('DU_CPUS'):
    sys.path.insert(0, str(Path(os.environ['ru'])/'test'))
    from rt_qualify import affinity, cpus
    affinity(test, cpus(os.environ['DU_CPUS']), os.environ.get('DU_BUSY_WAIT') == '1')
(w / 'gnb.yml').write_text(yaml.safe_dump(test, sort_keys=False))
if os.environ['mode'] == 'emulator':
    d = json.loads((w / 'ru_deployment.json').read_text())
    r, c = g['ru_ofh'], g['ru_ofh']['cells'][0]
    peer = {'bandwidth': g['cell_cfg']['channel_bandwidth_MHz'],
        'network_interface': d['network_interface'], 'ru_mac_addr': c['ru_mac_addr'],
        'du_mac_addr': c['du_mac_addr'], 'vlan_tag': c['vlan_tag_up'],
        'compr_method_ul': r['compr_method_ul'], 'compr_bitwidth_ul': r['compr_bitwidth_ul'],
        'prach_format': 'short', **{k: c[k] for k in ('dl_port_id', 'ul_port_id', 'prach_port_id')},
        **{k: v for k, v in d['windows_us'].items() if k.startswith('t2a_')}}
    pending = w / 'emulator.yml.tmp'
    pending.write_text(yaml.safe_dump({'ru_emu': {'cells': [peer]},
        'log': {'filename': str(w / 'emulator.log'), 'level': 'warning'}}, sort_keys=False))
    pending.replace(w / 'emulator.yml')
PY
fi
# Publish the complete emulator config before the child signals readiness.
ip link set lo up
unshare --net bash -c '
  prefix=()
  [[ -z "${PEER_CPUS:-}" ]] || prefix+=(taskset -c "$PEER_CPUS")
  [[ "${PEER_SCHED_PRIORITY:-0}" == 0 ]] || prefix+=(chrt -f "$PEER_SCHED_PRIORITY")
  touch "$work/ready"
  ip link set lo up
  until ip link show "$ru_if" > /dev/null 2>&1; do sleep 0.05; done
  ip link set "$ru_if" up
  if [[ "$mode" == static ]]; then
    exec "${prefix[@]}" "$daemon" --config "$config" --deployment "$work/ru_deployment.json" \
      --activation "$work/activation.json" ${capture:+--record "$capture"} --record-frames "${RECORD_FRAMES:-4096}"
  elif [[ "$mode" == emulator ]]; then
    exec "${prefix[@]}" "$daemon" -c "$work/emulator.yml"
  fi
  exec "$python" "$ru/mplane/ru_mplane.py" serve --daemon "$daemon" --config "$config" \
    --deployment "$work/ru_deployment.json" --state "$work/state" ${capture:+--record "$capture"}' \
    > "$work/ru.log" 2>&1 &
app=$!
tracepids=()
du=
trap 'for pid in "${tracepids[@]}" "${du:-}" "$app"; do [[ -z "$pid" ]] || kill "$pid" 2>/dev/null || true; done; wait || true' EXIT
for ((i=0;i<200;i++)); do [[ ! -e "$work/ready" ]] || break; sleep 0.05; done
[[ -e "$work/ready" ]] || { echo "FAIL: peer readiness timeout"; exit 1; }
export ORU_PYTHON="$python"
"$ru/../deploy/fronthaul_link.sh" "$work/gnb-source.yml" "$work/ru_deployment.json" "$app"
if [[ "$mode" == netconf ]]; then
  "$python" "$ru/../du/oran_config.py" "$work/gnb-source.yml" --ofh-test-out "$work/gnb.yml" \
    --ru-host 192.0.2.1 --ru-user oranuser --ru-password o-ran-password
fi
if [[ -n "${OFH_TRACE_BIN:-}" ]]; then
  trace_prefix=()
  [[ -z "${TRACE_CPUS:-}" ]] || trace_prefix+=(taskset -c "$TRACE_CPUS")
  "$python" - "$work/gnb-source.yml" <<'PYTRACE' > "$work/du-interface"
import sys,yaml
print(yaml.safe_load(open(sys.argv[1]))['ru_ofh']['cells'][0]['network_interface'])
PYTRACE
  du_if="$(cat "$work/du-interface")"
  "${trace_prefix[@]}" "$OFH_TRACE_BIN" "$du_if" tx "$work/du-trace.ofh" "$work/du-trace.ready" "$((seconds+3))" 100000 > "$work/du-trace.log" 2>&1 &
  tracepids+=("$!")
  nsenter -t "$app" -n "${trace_prefix[@]}" "$OFH_TRACE_BIN" "$ru_if" rx "$work/ru-trace.ofh" "$work/ru-trace.ready" "$((seconds+3))" 100000 > "$work/ru-trace.log" 2>&1 &
  tracepids+=("$!")
  for ((i=0;i<200;i++)); do [[ ! -e "$work/du-trace.ready" || ! -e "$work/ru-trace.ready" ]] || break; sleep 0.05; done
  [[ -e "$work/du-trace.ready" && -e "$work/ru-trace.ready" ]] || { echo "FAIL: trace readiness timeout"; exit 1; }
fi
# A DU that exits early usually failed on the RU's own error: the RU takes the
# veth pair down with it, and the DU then only reports an unbindable interface.
du_prefix=()
[[ -z "${DU_CPUS:-}" ]] || du_prefix+=(taskset -c "$DU_CPUS")
[[ "${DU_SCHED_PRIORITY:-0}" == 0 ]] || du_prefix+=(chrt -f "$DU_SCHED_PRIORITY")
du_started="$("$python" -c 'import time; print(time.time_ns())')"
(cd "$work" && exec timeout --signal=INT --kill-after=5 "$seconds" "${du_prefix[@]}" "$gnb" -c gnb.yml > gnb.out 2>&1) &
du=$!
sleep 1
ps -L --ppid "$du" -o pid,tid,cls,rtprio,psr,comm > "$work/du-scheduling.txt" || true
wait "$du" || [[ $? == 124 ]] ||
    { du=; tail -3 "$work/gnb.out"; cat "$work/ru.log"; echo "FAIL: the DU exited early"; exit 1; }
du=
"$python" - "$du_started" <<'PYINTERVAL' > "$work/du-interval.json"
import json,sys,time
print(json.dumps({'started_unix_ns':int(sys.argv[1]),'finished_unix_ns':time.time_ns()}))
PYINTERVAL
kill "$app"
wait "$app"
trace_rc=0
for pid in "${tracepids[@]}"; do wait "$pid" || trace_rc=1; done
tracepids=()
trap - EXIT
(( !trace_rc )) || { echo "FAIL: timestamp trace failed/dropped packets"; exit 1; }
[[ "$mode" != netconf ]] || cat "$work/state/daemon.log" >> "$work/ru.log"
cat "$work/ru.log"
warnings="$(grep -c '\[OFH *\] \[W\]' "$work/ocudu-ofh-test.log" || true)"
echo "gNB OFH warnings: $warnings (logs in $work)"

fail() { echo "FAIL: $*"; exit 1; }
(( !warnings )) || fail "gNB OFH warnings; inspect the retained DU log"
if [[ "$mode" == emulator ]]; then
  "$python" "$ru/test/check_emulator_log.py" "$work/ru.log"
  exit
fi
"$python" "$ru/test/check_ru_stats.py" "$work/ru.log"
