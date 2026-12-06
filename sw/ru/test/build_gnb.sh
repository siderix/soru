#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Build the pinned OCUDU gNB that gnb_interop.sh uses as the DU, from an
# unpatched export of the pinned commit. Dependencies must be installed or
# provided in OCUDU_DEPS; this recipe never downloads packages.
#   ./test/build_gnb.sh [build-dir]    ->    <build-dir>/apps/gnb/gnb
set -euo pipefail
ulimit -v "${MAX_VMEM_KIB:-8388608}"
ulimit -f "${MAX_FILE_BLOCKS:-1855468}"
[[ "${JOBS:-16}" -ge 1 && "${JOBS:-16}" -le 16 ]]
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
OCUDU_ROOT="${OCUDU_ROOT:-$HERE/../../../references/ocudu}"
read -r PINNED < "$HERE/../ocudu.pin"
CMAKE="${CMAKE:-cmake}"
PATH="$(dirname "$CMAKE"):$PATH"
export PATH
build="${1:-$HERE/../../../build/ocudu-gnb}"
mkdir -p "$build"
build="$(cd "$build" && pwd)"

rm -rf "$build/source"
mkdir "$build/source"
git -C "$OCUDU_ROOT" archive "$PINNED" | tar -x -C "$build/source"

root="${OCUDU_DEPS:-$build/deps/root/usr}"
libraries="$root/lib/$(gcc -print-multiarch)"
"$CMAKE" -S "$build/source" -B "$build" -DCMAKE_BUILD_TYPE=Release -DBUILD_TESTING=OFF \
    -DENABLE_UHD=OFF -DENABLE_ZEROMQ=OFF -DENABLE_DPDK=OFF -DENABLE_FFTW="${OCUDU_ENABLE_FFTW:-OFF}" -DENABLE_MKL=OFF \
    -DENABLE_EXPORT=OFF -DENABLE_WERROR=OFF \
    -DENABLE_SIDEKIQ=OFF -DENABLE_DIFI=OFF -DENABLE_FFTZ=OFF -DENABLE_ARMPL=OFF \
    -DENABLE_BACKWARD=OFF -DENABLE_PLUGINS=OFF -DCMAKE_PREFIX_PATH="$root" \
    -DCMAKE_CXX_FLAGS="-I$root/include" -DCMAKE_BUILD_RPATH="$libraries"
timeout "${BUILD_TIMEOUT:-1800}" "$CMAKE" --build "$build" --target gnb ru_emulator -j "${JOBS:-16}"
echo "gnb: $build/apps/gnb/gnb ($PINNED)"
