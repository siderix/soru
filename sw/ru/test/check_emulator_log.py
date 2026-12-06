#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Strict acceptance of the pinned OCUDU emulator's console counter table."""
import re
import sys
from pathlib import Path


def check_emulator_log(path):
    ansi = re.compile(r"\x1b\[[0-?]*[ -/]*[@-~]")
    sequence = (6, 10, 14, 15)
    received = 0
    for number, line in enumerate(Path(path).read_text().splitlines(), 1):
        line = ansi.sub("", line).strip()
        if "|" not in line:
            continue
        cells = [cell.strip() for cell in line.split("|")]
        error = f"malformed emulator row at line {number}: {line}"
        assert cells[0] == cells[-1] == "" and len(cells) == 21, error
        row = cells[1:-1]
        if row[:2] == ["TIME", "ID"]:
            continue
        assert re.fullmatch(r"[0-9]{2}:[0-9]{2}:[0-9]{2}", row[0]), error
        assert all(re.fullmatch(r"[0-9]+", row[i]) for i in range(1, 19) if i not in sequence), error
        assert all(re.fullmatch(r"[0-9]+(?:/[0-9]+)*", row[i]) for i in sequence), error
        for column in (4, 5, 8, 9, 12, 13, 16, 17):
            assert int(row[column]) == 0, "emulator timing/corruption/drop failure: " + line
        for column in sequence:
            assert all(int(count) == 0 for count in row[column].split("/")), "emulator sequence errors: " + line
        received += int(row[2])
    assert received, "emulator received no frames"


if __name__ == "__main__":
    check_emulator_log(sys.argv[1])
    print("PASS: zero early, late, corrupt or dropped frames at emulator")
