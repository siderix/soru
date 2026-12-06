#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Runner-only Linux binding for the selected CLK104 LMK; no register access."""

# Package-author import roots for the published layout; -I ignores PYTHONPATH.
import sys as _package_sys
from pathlib import Path as _PackagePath
_package_root = _PackagePath(__file__).resolve().parents[3]
_package_sys.path[:0] = [str(_PackagePath(__file__).resolve().parent), str(_package_root / 'board/release'), str(_package_root)]
import argparse
from pathlib import Path
import stat
import subprocess
import time


def bind_lmk(bus, chip_select, devices=Path('/sys/bus/spi/devices'),
             drivers=Path('/sys/bus/spi/drivers'), nodes=Path('/dev'), run=subprocess.run):
    name = f'spi{bus}.{chip_select}'
    device = devices/name
    assert b'ti,lmk04828' in (device/'of_node/compatible').read_bytes().split(b'\0'), 'Selected SPI device is not the LMK'
    if (device/'driver').exists():
        assert (device/'driver').resolve() == (drivers/'spidev').resolve(), 'Refuse to replace an existing SPI driver'
    else:
        run(['modprobe', 'spidev'], check=True, timeout=10)
        (device/'driver_override').write_text('spidev')
        (drivers/'spidev/bind').write_text(name)
    node = nodes/f'spidev{bus}.{chip_select}'
    deadline = time.monotonic()+3
    while not node.exists() and time.monotonic() < deadline:
        time.sleep(.1)
    assert (device/'driver').resolve() == (drivers/'spidev').resolve()
    assert stat.S_ISCHR(node.stat().st_mode), 'LMK spidev character device did not appear'


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('--bus', type=int)
    ap.add_argument('--chip-select', type=int)
    ap.add_argument('--dry-run', action='store_true')
    args = ap.parse_args()
    if args.dry_run:
        print('DRY: no SPI binding, module load or register access')
        return
    assert args.bus is not None and args.chip_select is not None
    bind_lmk(args.bus, args.chip_select)


if __name__ == '__main__':
    main()
