#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Run the shared manual-start radio service with the NR DMA adapter."""
from pathlib import Path
import sys
from ota_board import Board
import protocol

sys.path.insert(0, str(Path(__file__).resolve().parent / "host_radio"))
from radio_node import main

if __name__ == "__main__":
    main(Board, protocol, Path(__file__).resolve().parent)
