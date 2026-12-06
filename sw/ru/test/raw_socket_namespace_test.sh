#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
set -euo pipefail
binary="$1"

ip link add ru0 type veth peer name du0
ip link set ru0 address 02:00:00:00:00:01
ip link set du0 address 02:00:00:00:00:02
ip link set ru0 up
ip link set du0 up
echo "inline VLAN on physical veth"
"$binary" ru0 du0

ip link add link ru0 name ru0.5 type vlan id 5
ip link set ru0.5 up
echo "VLAN subinterface without AUXDATA is rejected"
"$binary" ru0.5 du0 expect-rejection-without-auxdata
