#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Setup an Intel E810 SR-IOV VF on Orin for OCUDU DPDK at MTU 1500 while keeping
# PF `eth1` bound to `ice` for LinuxPTP (`ptp4l`) hardware timestamping.
#
# Usage:
#   sudo bash setup_e810_sriov_dpdk.sh --pf eth1 --vlan 5 --vf-mac 02:00:00:00:00:02
#   sudo bash setup_e810_sriov_dpdk.sh --pf eth1 --disable
set -euo pipefail

PF="eth1"
VLAN="5"
VF_MAC=""
MTU="1500"
HUGEPAGES_2M="1024"
DISABLE=0

while [[ $# -gt 0 ]]; do
  case "$1" in
    --pf) PF="$2"; shift 2 ;;
    --vlan) VLAN="$2"; shift 2 ;;
    --vf-mac) VF_MAC="$2"; shift 2 ;;
    --mtu) MTU="$2"; shift 2 ;;
    --hugepages) HUGEPAGES_2M="$2"; shift 2 ;;
    --disable) DISABLE=1; shift ;;
    -h|--help)
      sed -n '2,8p' "$0"; exit 0 ;;
    *) echo "Unknown arg: $1" >&2; exit 2 ;;
  esac
done

SYS_DEV="/sys/class/net/${PF}/device"
[[ -d "$SYS_DEV" ]] || { echo "Interface not found: $PF" >&2; exit 1; }

if [[ "$DISABLE" -eq 1 ]]; then
  echo 0 > "${SYS_DEV}/sriov_numvfs"
  echo "Disabled SR-IOV VFs on ${PF}; PF remains on kernel driver."
  exit 0
fi

if [[ -z "$VF_MAC" ]]; then
  VF_MAC="$(cat "/sys/class/net/${PF}/address")"
fi

echo 1 > "${SYS_DEV}/sriov_numvfs"
sleep 0.5
VF_PCI="$(basename "$(readlink -f "${SYS_DEV}/virtfn0")")"

# Configure VF MAC/VLAN/spoofchk/trust on the PF (PF stays on `ice` for ptp4l).
ip link set "$PF" mtu "$MTU" up
ip link set "$PF" vf 0 mac "$VF_MAC" spoofchk off trust on
# Leave VLAN tagging to OCUDU (`vlan_tag_cp`/`vlan_tag_up` in gnb.yml) so hardware
# does not double-tag frames.

# Ensure 2 MiB hugepages for DPDK mbuf pools.
echo "$HUGEPAGES_2M" > /sys/kernel/mm/hugepages/hugepages-2048kB/nr_hugepages
mkdir -p /dev/hugepages
mountpoint -q /dev/hugepages || mount -t hugetlbfs nodev /dev/hugepages

# Bind ONLY the VF to vfio-pci (PF remains bound to `ice` for ptp4l).
modprobe vfio-pci
VF_SYS="/sys/bus/pci/devices/${VF_PCI}"
if [[ -e "${VF_SYS}/driver/unbind" ]]; then
  echo "$VF_PCI" > "${VF_SYS}/driver/unbind"
fi
echo vfio-pci > "${VF_SYS}/driver_override"
echo "$VF_PCI" > /sys/bus/pci/drivers/vfio-pci/bind

cat <<EOF
E810 SR-IOV VF ready for OCUDU DPDK (PF ${PF} remains on ice for ptp4l):
  VF PCI address : ${VF_PCI}
  VF MAC address : ${VF_MAC}
  MTU            : ${MTU}
  Hugepages (2M) : $(cat /sys/kernel/mm/hugepages/hugepages-2048kB/nr_hugepages)

Pass --transport dpdk-vf --vf-pci ${VF_PCI} to launch_ocudu_rt.sh, or set in gnb.yml:
  hal:
    eal_args: "--lcores (0-1)@(0-1) -n 4 --file-prefix ocudu_vf -a ${VF_PCI}"
  ru_ofh:
    cells:
      - network_interface: "${VF_PCI}"
        du_mac_addr: "${VF_MAC}"
        mtu: ${MTU}
        vlan_tag_cp: ${VLAN}
        vlan_tag_up: ${VLAN}
EOF
