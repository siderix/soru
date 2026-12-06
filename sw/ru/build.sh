#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Build the reference-backed RU codec, daemon, and C++ unit tests.
# Set OCUDU_ROOT=/path/to/ocudu (pinned release_26_10 commit in sw/ru/ocudu.pin).
# Pass BUILD_MPLANE_STACK=ON to also build the native sysrepo/netopeer2 M-plane stack.
set -euo pipefail
HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
build="${1:-$HERE/build}"
cmake -S "$HERE" -B "$build" \
  -DOCUDU_ROOT="${OCUDU_ROOT:-$HERE/../../references/ocudu}" \
  -DBUILD_MPLANE_STACK="${BUILD_MPLANE_STACK:-OFF}"
cmake --build "$build" -j "${JOBS:-4}"
ctest --test-dir "$build" --output-on-failure
echo "daemon: $build/ru_daemon"
