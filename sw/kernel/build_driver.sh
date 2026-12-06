#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
if [[ "${1:-}" == "--help" ]]; then
    printf "%s\n" "Build the siderix_oru_net.ko kernel module natively on ZCU208, ZCU216, or RFSoC 4x2."
    exit 0
fi
set -euo pipefail
cd -- "$(dirname -- "$0")"
test "$(uname -m)" = aarch64 || { echo 'Build this module natively on an aarch64 RFSoC PYNQ/Linux board (or cross-compile with KDIR/ARCH/CROSS_COMPILE).' >&2; exit 1; }
RUN=${1:-$PWD/driver-build}
[[ "$RUN" = /* && "$RUN" != /tmp && "$RUN" != /tmp/* && ! -e "$RUN" ]]
mkdir -p "$RUN/tmp"
export TMPDIR="$RUN/tmp"
ulimit -f 1000000
release=$(uname -r)
uname -a > "$RUN/kernel.txt"
if [[ -z "${KDIR:-}" ]]; then
    for source in "/lib/modules/$release/build" /usr/src/kernel; do
        if [[ -f "$source/Makefile" && -f "$source/Module.symvers" && -f "$source/include/config/kernel.release" ]] &&
           [[ "$(cat "$source/include/config/kernel.release")" = "$release" ]]; then KDIR="$source"; break; fi
    done
fi
KDIR=${KDIR:-/lib/modules/$release/build}
printf '%s\n' "$KDIR" > "$RUN/KDIR.source"
if [[ ! -f "$KDIR/Makefile" || ! -f "$KDIR/Module.symvers" ]]; then
    test -f kernel/kernel-devsrc.tar.gz && test -f kernel/RELEASE || {
        echo "Matching kernel build tree missing: $KDIR; package kernel payload absent. Set KDIR to the tester matching tree." >&2; exit 1;
    }
    test "$(cat kernel/RELEASE)" = "$release" || {
        echo "Bundled tree is for $(cat kernel/RELEASE), running $release; supply KDIR from this SD image build." >&2; exit 1;
    }
    (cd kernel && sha256sum -c SHA256SUMS)
    mkdir "$RUN/kernel"
    tar -xzf kernel/kernel-devsrc.tar.gz -C "$RUN/kernel"
    KDIR="$RUN/kernel/$release"
else
    # Build a private copy as the login user; the installed tree is root-owned.
    mkdir -p "$RUN/kernel/$release"
    cp -R --preserve=mode,timestamps "$KDIR/." "$RUN/kernel/$release/"
    KDIR="$RUN/kernel/$release"
fi
KDIR=$(realpath "$KDIR")
# PetaLinux kernel-devsrc omits root Kbuild. Prepare architecture headers
# and host modpost through the kernel rules, preserving its generated offsets.
# Preserve the image release explicitly: devsrc has no git history from which
# setlocalversion could reconstruct its SCM suffix. Never override a mismatch.
# The image's exact devsrc/config/Module.symvers are the authority. Generic
# Ubuntu headers and modules_prepare alone cannot reconstruct that ABI.
test -f "$KDIR/Module.symvers" && test -f "$KDIR/.config"
test "$(cat "$KDIR/include/config/kernel.release")" = "$release"
grep -Fx "#define UTS_RELEASE \"$release\"" "$KDIR/include/generated/utsrelease.h" >/dev/null
sha256sum "$KDIR/.config" "$KDIR/Module.symvers" > "$RUN/kernel-inputs.sha256"
printf '%s\n' "$KDIR" > "$RUN/KDIR"
if [[ -r /proc/config.gz ]]; then
    printf '%s\n' 'CHECKED_AGAINST_PROC_CONFIG' > "$RUN/kernel-config-check.txt"
    zcat /proc/config.gz > "$RUN/running.config"
    # Comments/compiler metadata can differ; compare all actual config values.
    diff -u <(grep '^CONFIG_' "$KDIR/.config" | sort) <(grep '^CONFIG_' "$RUN/running.config" | sort) > "$RUN/config.diff" || {
        echo "Running kernel config differs; inspect $RUN/config.diff and supply matching KDIR." >&2; exit 1;
    }
else
    printf '%s\n' 'PROC_CONFIG_UNAVAILABLE; matching image KDIR provenance and module loader remain required' > "$RUN/kernel-config-check.txt"
fi
timeout --kill-after=5 300 make KERNELRELEASE="$release" --no-print-directory -C "$KDIR" -f Makefile -f "$PWD/kernel_prepare.mk" -j4 ru_timing_prepare > "$RUN/prepare.log" 2>&1
timeout --kill-after=5 300 make KERNELRELEASE="$release" -C "$KDIR" M="$PWD" -j4 modules > "$RUN/build.log" 2>&1
modinfo -F vermagic siderix_oru_net.ko | tee "$RUN/vermagic.txt"
test "$(awk '{print $1}' "$RUN/vermagic.txt")" = "$release"
sha256sum siderix_oru_net.ko > "$RUN/module.sha256"
echo "Driver built for $release; receipts: $RUN. No module was loaded."
