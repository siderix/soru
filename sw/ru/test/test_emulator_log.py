#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Console acceptance regressions, without running a DU or creating a namespace."""
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from check_emulator_log import check_emulator_log


GOOD = ["12:34:56", "0", "5", "3", "0", "0", "0/0", "1", "0", "0",
        "0/0", "1", "0", "0", "0/0", "0/0", "0", "0", "2"]


def row(cells):
    return "| " + " | ".join(cells) + " |\n"


class EmulatorLogTest(unittest.TestCase):
    def check(self, text):
        with TemporaryDirectory() as directory:
            path = Path(directory) / "ru.log"
            path.write_text(text)
            check_emulator_log(path)

    def test_plain_and_ansi_rows_and_header(self):
        header = row(["TIME", "ID"] + ["counter"] * 17)
        self.check("startup\n\x1b[1m" + header + "\x1b[0m" + row(GOOD))
        self.check(row(["\x1b[32m" + cell + "\x1b[0m" for cell in GOOD]))

    def test_ansi_failure_after_good_row_is_not_skipped(self):
        for column in (4, 5, 6, 8, 9, 10, 12, 13, 14, 15, 16, 17):
            with self.subTest(column=column):
                bad = GOOD.copy()
                bad[column] = "0/1" if "/" in bad[column] else "1"
                with self.assertRaisesRegex(AssertionError, "failure|sequence errors"):
                    self.check(row(GOOD) + "\x1b[31m" + row(bad) + "\x1b[0m")

    def test_malformed_row_after_good_row_is_not_skipped(self):
        bad_rows = [row(GOOD[:-1]), row(GOOD + ["0"]), row(GOOD)[1:], row(GOOD).rstrip()[:-1]]
        for column, value in ((0, "bad time"), (1, "bad id"), (2, "NaN"), (3, ""),
                              (6, "0//0"), (16, "-1"), (18, "bad total")):
            bad = GOOD.copy()
            bad[column] = value
            bad_rows.append(row(bad))
        for text in bad_rows:
            with self.subTest(row=text), self.assertRaisesRegex(AssertionError, "malformed emulator row"):
                self.check(row(GOOD) + text)

    def test_no_data_or_no_received_traffic_is_refused(self):
        empty = GOOD.copy()
        empty[2] = "0"
        for text in ("startup only\n", row(empty)):
            with self.subTest(text=text), self.assertRaisesRegex(AssertionError, "received no frames"):
                self.check(text)


if __name__ == "__main__":
    unittest.main(verbosity=2)
