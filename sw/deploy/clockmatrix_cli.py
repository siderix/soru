#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Entry point for the shared board's volatile Q11 bootstrap/read-only report."""

# Package-author import roots for the published layout; -I ignores PYTHONPATH.
import sys as _package_sys
from pathlib import Path as _PackagePath
_package_root = _PackagePath(__file__).resolve().parents[3]
_package_sys.path[:0] = [str(_PackagePath(__file__).resolve().parent), str(_package_root / 'board/release'), str(_package_root)]
import argparse
import json
from pathlib import Path
import sys

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(HERE))
from board_clocks.clockmatrix import Device, configure, configuration, load_config


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--config',type=Path,default=ROOT / 'deploy/clocks/zcu208/clock_profile.json')
    ap.add_argument('--apply',action='store_true',help='apply volatile config; default is read-only')
    args=ap.parse_args();config=load_config(args.config)
    device=Device(config['bus'],config['address'])
    try:print(json.dumps(configure(device,config,args.apply),indent=2))
    finally:device.close()


if __name__=='__main__':main()
