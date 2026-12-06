#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Standalone Vivado Xsim test runner for soru.
#
# Usage:
#   ./sim/run_xsim.sh [suite_or_test] [work_dir] [--wave]
#
# Suites / tests:
#   all               - Run all subsystem unit tests plus full unified O-RU core TB (default)
#   unit              - Run fast subsystem tests (oru_boundary, mac25, phc, timing_monitor, synce_clock_route)
#   core              - Run unified shared-PRACH full O-RU core TB (oru_core)
#   <individual_test> - oru_core | oru_boundary | mac25 | phc | timing_monitor | synce_clock_route
#
# Environment variables:
#   VIVADO_BIN        - Path to vivado executable (default: 'vivado' on PATH)
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

TARGET="${1:-all}"
WORK_DIR="${2:-${REPO_ROOT}/build/xsim}"
WAVE=0
for arg in "$@"; do
  if [[ "${arg}" == "--wave" ]]; then
    WAVE=1
  fi
done

VIVADO="${VIVADO_BIN:-vivado}"
if ! command -v "${VIVADO}" >/dev/null 2>&1; then
  echo "Error: Vivado binary '${VIVADO}' not found. Source settings64.sh or set VIVADO_BIN." >&2
  exit 1
fi

case "${TARGET}" in
  all)      TESTS=(oru_boundary mac25 phc timing_monitor synce_clock_route oru_core) ;;
  unit)     TESTS=(oru_boundary mac25 phc timing_monitor synce_clock_route) ;;
  core)     TESTS=(oru_core) ;;
  core_fft) TESTS=(oru_core_fft) ;;
  oru_core|oru_core_fft|oru_boundary|mac25|phc|timing_monitor|synce_clock_route) TESTS=("${TARGET}") ;;
  *)
    echo "Unknown target '${TARGET}'. Expected: all | unit | core | core_fft | oru_core | oru_core_fft | oru_boundary | mac25 | phc | timing_monitor | synce_clock_route" >&2
    exit 1
    ;;
esac

mkdir -p "${WORK_DIR}"
cd "${WORK_DIR}"
PASS_COUNT=0
for t in "${TESTS[@]}"; do
  echo "=== Running Xsim test: ${t} (wave=${WAVE}) ==="
  "${VIVADO}" -mode batch -nojournal -log "${WORK_DIR}/${t}_vivado.log" \
    -source "${SCRIPT_DIR}/run_xsim.tcl" \
    -tclargs "${t}" "${WORK_DIR}" "${WAVE}"
  PASS_COUNT=$((PASS_COUNT + 1))
done

echo "=== ALL ${PASS_COUNT}/${#TESTS[@]} XSIM TESTS PASSED ==="
