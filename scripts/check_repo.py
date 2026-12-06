#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Repository hygiene, licensing, link, and syntax verification gate for SORU."""

from __future__ import annotations

import json
import os
from pathlib import Path
import py_compile
import re
import stat
import subprocess
import sys
import tempfile

ROOT = Path(__file__).resolve().parent.parent

VENDOR_RTL_PREFIX = "rtl/transport/eth25g/vendor/"
YANG_PREFIX = "sw/mplane/yang/"
CLOCKS_PREFIX = "deploy/clocks/"
SPDX_SKIP_EXACT = {
    "constraints/common/ptp_clock_cdc.tcl",
    "sw/deploy/host_radio/xrfdc_mts.patch",
}
KERNEL_SPDX = {
    "sw/kernel/siderix_oru_net.c": "GPL-2.0-only",
    "sw/kernel/oru_dco.h": "GPL-2.0-only",
    "sw/kernel/Makefile": "GPL-2.0-only",
    "sw/kernel/oran_record.h": "GPL-2.0-or-later",
    "sw/kernel/record_test.c": "GPL-2.0-or-later",
    "sw/kernel/kernel_prepare.mk": "GPL-3.0-or-later",
    "sw/kernel/build_driver.sh": "GPL-3.0-or-later",
}
EXPECTED_COPYRIGHT = "Copyright (c) 2026 SORU Contributors @ UCSD"
LINK_RE = re.compile(r"!?\[[^\]]*\]\(([^)]+)\)")
HTML_SRC_RE = re.compile(r"""(?:src|href)=["']([^"']+)["']""")
BAD_PATH_RE = re.compile(r"(/home/[a-zA-Z0-9_.-]+|/Users/[a-zA-Z0-9_.-]+|/eda/|siderix-dev|osoru-open-release|\bosoru\b)", re.I)
SECRET_RE = re.compile(r"(BEGIN (?:RSA |EC |OPENSSH )?PRIVATE KEY|INCREMENT\s+\w+\s+xilinxd)", re.I)
ALLOWED_ARR_FILES = {
    "THIRD-PARTY-NOTICES.md",
    "deploy/clocks/LICENSE",
    "sw/deploy/host_radio/rfdc_binding.py",
    "sw/deploy/host_radio/xrfdc_mts.NOTICE",
    "sw/ru/THIRD-PARTY-NOTICES.txt",
}


def iter_files() -> list[Path]:
    out: list[Path] = []
    for dp, dn, fn in os.walk(ROOT):
        if ".git" in dn:
            dn.remove(".git")
        for name in sorted(fn):
            out.append(Path(dp) / name)
    return out


def main() -> int:
    errors: list[str] = []
    files = iter_files()

    # 1. Required root files
    for req in ("LICENSE", "LICENSES/GPL-2.0-only.txt", "THIRD-PARTY-NOTICES.md",
                "README.md", "AGENTS.md", "CITATION.cff", "CONTRIBUTING.md", "SECURITY.md"):
        if not (ROOT / req).is_file():
            errors.append(f"Missing required root file: {req}")

    if not (ROOT / "LICENSE").read_text(encoding="utf-8").lstrip().startswith("GNU GENERAL PUBLIC LICENSE\n                       Version 3"):
        errors.append("LICENSE does not contain verbatim GNU GPL v3 header")

    # 2. Core RTL manifest check (rtl/core/oru_core.f)
    manifest = ROOT / "rtl/core/oru_core.f"
    manifest_entries = [
        line.strip()
        for line in manifest.read_text(encoding="utf-8").splitlines()
        if line.strip() and not line.strip().startswith(("#", "//"))
    ]
    actual_core = sorted(p.name for p in (ROOT / "rtl/core").glob("*.v"))
    if sorted(manifest_entries) != actual_core:
        errors.append(
            f"rtl/core/oru_core.f mismatch: {len(manifest_entries)} manifest vs {len(actual_core)} .v files"
        )

    py_files: list[Path] = []
    sh_files: list[Path] = []
    rtl_checked = 0
    vendor_rtl_checked = 0
    yang_checked = 0

    for p in files:
        rel = p.relative_to(ROOT).as_posix()

        # 3. Caches & permissions
        if "__pycache__" in p.parts or p.suffix in (".pyc", ".pyo"):
            errors.append(f"Tracked/present Python cache artifact: {rel}")
            continue
        mode = p.stat().st_mode
        if mode & stat.S_IWOTH:
            errors.append(f"World-writable file: {rel}")
        if p.suffix == ".sh" and not (mode & stat.S_IXUSR):
            errors.append(f"Shell script missing executable bit: {rel}")

        # Skip binary images for text checks
        if p.suffix.lower() in (".jpg", ".jpeg", ".png", ".pdf", ".coe"):
            continue

        txt = p.read_text(encoding="utf-8", errors="replace")
        head = "\n".join(txt.splitlines()[:6])

        # 4. RTL & sim copyright + SPDX verification
        if rel.startswith(("rtl/", "sim/")) and p.suffix in (".v", ".sv", ".vh"):
            if rel.startswith(VENDOR_RTL_PREFIX):
                vendor_rtl_checked += 1
                if "Alex Forencich" not in txt[:600]:
                    errors.append(f"Vendor RTL missing original Alex Forencich copyright: {rel}")
            else:
                rtl_checked += 1
                if "SPDX-License-Identifier: GPL-3.0-or-later" not in head:
                    errors.append(f"Missing GPL-3.0-or-later SPDX header: {rel}")
                if EXPECTED_COPYRIGHT not in head:
                    errors.append(f"Missing '{EXPECTED_COPYRIGHT}' header: {rel}")

        # 5. Kernel SPDX check
        if rel in KERNEL_SPDX:
            want = f"SPDX-License-Identifier: {KERNEL_SPDX[rel]}"
            if want not in head:
                errors.append(f"Expected '{want}' in {rel}")
            if EXPECTED_COPYRIGHT not in head:
                errors.append(f"Missing '{EXPECTED_COPYRIGHT}' in {rel}")

        # 6. Other SORU-authored source headers
        elif (
            rel not in SPDX_SKIP_EXACT
            and not rel.startswith((VENDOR_RTL_PREFIX, YANG_PREFIX, CLOCKS_PREFIX, "LICENSES/", "docs/", "rtl/"))
            and (p.suffix in (".cpp", ".hpp", ".py", ".sh", ".tcl", ".xdc") or p.name == "CMakeLists.txt")
        ):
            if "SPDX-License-Identifier: GPL-3.0-or-later" not in head:
                errors.append(f"Missing GPL-3.0-or-later SPDX header: {rel}")
            if EXPECTED_COPYRIGHT not in head:
                errors.append(f"Missing '{EXPECTED_COPYRIGHT}' header: {rel}")

        # 7. Vendored YANG inline BSD license check
        if rel.startswith(YANG_PREFIX) and p.suffix == ".yang":
            yang_checked += 1
            has_oran = "O-RAN Alliance" in txt and "Redistribution and use" in txt
            has_ietf = "IETF Trust" in txt and ("Simplified BSD" in txt or "Revised BSD" in txt)
            if not (has_oran or has_ietf):
                errors.append(f"Vendored YANG missing inline BSD license: {rel}")

        # 8. Unexpected 'All Rights Reserved' boilerplate
        if (
            rel not in ALLOWED_ARR_FILES
            and rel != "scripts/check_repo.py"
            and not rel.startswith(YANG_PREFIX)
            and "all rights reserved" in txt.lower()
        ):
            errors.append(f"Unexpected 'All Rights Reserved' notice without open-source allowlist: {rel}")

        # 9. Hardcoded local paths / stale osoru naming / secrets
        if not rel.startswith(("rtl/core/", YANG_PREFIX, "LICENSES/")) and rel != "scripts/check_repo.py":
            m = BAD_PATH_RE.search(txt)
            if m:
                errors.append(f"Disallowed path or legacy name {m.group(0)!r} in {rel}")
        if rel != "scripts/check_repo.py" and SECRET_RE.search(txt):
            errors.append(f"Potential secret/license payload in {rel}")

        # 10. Markdown relative link & image checks
        if p.suffix == ".md":
            for regex in (LINK_RE, HTML_SRC_RE):
                for m in regex.finditer(txt):
                    raw = m.group(1).strip()
                    target = raw.split("#", 1)[0].strip()
                    if not target or target.startswith(("http://", "https://", "mailto:")):
                        continue
                    resolved = (p.parent / target).resolve()
                    if not resolved.exists():
                        errors.append(f"Broken link in {rel}: {raw}")

        # 11. JSON syntax
        if p.suffix == ".json":
            try:
                json.loads(txt)
            except json.JSONDecodeError as exc:
                errors.append(f"Invalid JSON in {rel}: {exc}")

        if p.suffix == ".py":
            py_files.append(p)
        elif p.suffix == ".sh":
            sh_files.append(p)

    # 12. Python compile check (output bytecode to tempdir to keep repo clean)
    with tempfile.TemporaryDirectory() as tmp:
        for idx, p in enumerate(py_files):
            try:
                py_compile.compile(str(p), cfile=os.path.join(tmp, f"m{idx}.pyc"), doraise=True)
            except py_compile.PyCompileError as exc:
                errors.append(f"Python syntax error in {p.relative_to(ROOT)}: {exc}")

    # 13. Shell syntax check
    for p in sh_files:
        res = subprocess.run(["bash", "-n", str(p)], capture_output=True, text=True)
        if res.returncode != 0:
            errors.append(f"Shell syntax error in {p.relative_to(ROOT)}: {res.stderr.strip()}")

    if errors:
        print(f"FAIL: {len(errors)} issue(s) found:", file=sys.stderr)
        for e in errors:
            print(f"  - {e}", file=sys.stderr)
        return 1

    print(
        f"PASS check_repo: {len(files)} files checked | "
        f"{rtl_checked} SORU RTL/sim headers | {vendor_rtl_checked} vendor MIT RTL | "
        f"{yang_checked} BSD YANGs | {len(py_files)} Python | {len(sh_files)} shell | 0 errors"
    )
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
