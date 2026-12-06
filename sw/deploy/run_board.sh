#!/bin/bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
if [[ "${1:-}" == "--help" ]]; then
    printf "%s\n" "run_board.sh: see STAGE-A.md and STAGE-B.md for usage; --help performs no action."
    exit 0
fi
# One runner; only the production platform programs clocks or the overlay.
set -euo pipefail
cd -- "$(dirname -- "$0")"
PYTHON=${PYTHON:-/usr/local/share/pynq-venv/bin/python3}
# Same installed XRT environment setup as the earlier complete board runner.
if [[ " $* " != *" --verify-only "* ]]; then
    XRT_SETUP=${XRT_SETUP:-/etc/profile.d/xrt_setup.sh}
    if [[ -r "$XRT_SETUP" ]]; then set +u; source "$XRT_SETUP"; set -u; fi
fi
exec "$PYTHON" -u run_first.py "$@"
