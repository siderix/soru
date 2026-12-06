#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Emulator transport: DU facts come from its YAML; RU identity is deployment.
# fronthaul_link.sh <gnb-source.yml> <ru_deployment.json> <ru-pid> [oru_hardware.json]
set -euo pipefail
source="$1" deployment="$2" pid="$3"
read -r ru_if du_if ru_mac du_mac mtu < <("${ORU_PYTHON:-python3}" - "$source" "$deployment" "${4:-}" <<'PY'
import json, sys, yaml
from pathlib import Path
sys.path[:0] = [str(Path(__file__).resolve().parent), str(Path(sys.argv[2]).parent)]
# Hardware mode uses the packaged capture RAM bound; software peers use the
# one generated deployment MTU.
d = json.load(open(sys.argv[2]))
c = yaml.safe_load(open(sys.argv[1]))['ru_ofh']['cells'][0]
mtu = c['mtu']
if d['datapath'] == 'hardware':
    from oru_network import host_mtu
    mtu = host_mtu(json.load(open(sys.argv[3])))
print(d['network_interface'], c['network_interface'], d['port_mac'], c['du_mac_addr'], mtu)
PY
)
ip link add "$ru_if" type veth peer name "$du_if"
ip link set "$ru_if" address "$ru_mac" mtu "$mtu"
ip link set "$ru_if" netns "$pid"
nsenter -t "$pid" -n ip address add 192.0.2.1/30 dev "$ru_if"
ip link set "$du_if" address "$du_mac" mtu "$mtu" up
ip address add 192.0.2.2/30 dev "$du_if"
