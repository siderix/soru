#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Convenience wrapper for running the Vivado O-RU bitstream build.
#
# Usage:
#   ./scripts/run_build.sh <zcu208|zcu216|rfsoc4x2> [output_dir] [stage] [timing_profile] [ip_cache_dir]
#
# Environment variables:
#   VIVADO_BIN          Path to vivado executable (default: 'vivado' on PATH)
#   VIVADO_THREADS      general.maxThreads (default: 8)
#   VIVADO_JOBS         Parallel OOC/run jobs (default: 16)
#   XILINXD_LICENSE_FILE Optional license server / file list for 25GbE / RFDC IPs
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "${SCRIPT_DIR}/.." && pwd)"

BOARD="${1:-}"
if [[ -z "${BOARD}" ]]; then
  echo "Usage: $0 <zcu208|zcu216|rfsoc4x2> [output_dir] [validate|synth|route|bitstream] [default|aggressive|congestion] [ip_cache_dir]" >&2
  exit 1
fi

OUT_DIR="${2:-${REPO_ROOT}/build/${BOARD}}"
STAGE="${3:-bitstream}"
TIMING_PROFILE="${4:-default}"
IP_CACHE="${5:-}"
VIVADO="${VIVADO_BIN:-vivado}"

if ! command -v "${VIVADO}" >/dev/null 2>&1; then
  echo "Error: Vivado binary '${VIVADO}' not found. Source settings64.sh or set VIVADO_BIN." >&2
  exit 1
fi

mkdir -p "${OUT_DIR}"
CMD=(
  "${VIVADO}" -mode batch -nojournal -log "${OUT_DIR}/vivado_build.log"
  -source "${SCRIPT_DIR}/build_bitstream.tcl"
  -tclargs "${BOARD}" "${OUT_DIR}" "${STAGE}" "${TIMING_PROFILE}"
)
if [[ -n "${IP_CACHE}" ]]; then
  CMD+=("${IP_CACHE}")
fi

echo "Running: ${CMD[*]}"
cd "${OUT_DIR}"
exec "${CMD[@]}"
