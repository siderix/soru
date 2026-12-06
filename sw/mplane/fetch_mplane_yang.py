#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Compare the MP-YANGs v22 import closure; --write replaces vendored YANG."""
import argparse
import hashlib
import json
from pathlib import Path
import re
import urllib.request
import zipfile

ZIP_NAME = "O-RAN.WG4.TS.MP-YANGs-R005-v22.00.zip"
ZIP_SHA256 = "3f8218eeb1f0509da82ea51d25aeeea29f00cd82082590405910d8e1946b1b58"
SC = "https://raw.githubusercontent.com/o-ran-sc/scp-oam-modeling/bcbda9bc83169fd6dedec18ce25d08e14f319314/data-model/yang/published/ietf/"
LY = "https://raw.githubusercontent.com/CESNET/libyang/47351e59e2965e350f9d4098f15ecbe6b3850f6f/modules/"
LN = "https://raw.githubusercontent.com/CESNET/libnetconf2/2add91c6f2e5864463922aa27293f8956ee9cbbe/modules/"
# MP v22 Annex E Table E-2; URL and byte digest for every external schema
# used to compute the closure, including dependencies supplied by the stack.
EXTERNAL = {
    "ietf-netconf-monitoring@2010-10-04.yang": ("https://raw.githubusercontent.com/CESNET/netopeer2/v2.8.7/modules/", "27ff02cef84072022d6a7e27f607f1bef8cbfa2d561b926437d4477cce88c338"),
    "iana-hardware@2018-03-13.yang": (SC, "790ea3489e7c099c30a06efbef806dfa8483d61db1b8b41489f8cba355cdf897"),
    "iana-if-type@2017-01-19.yang": (SC, "32512ea1480f4c3f6b815c2b8354a206f70ad4dbdfd35658cb17c8f142c74fbb"),
    "ietf-hardware@2018-03-13.yang": (SC, "3c27f4f153ad5e0f5554fb2dc937cff2fa24f203b732bdfb8dba0c6995f7c37a"),
    "ietf-dhcpv6-common@2021-01-29.yang": (SC, "581f39c6b4f4997e93db1f7d3bc95ce322a94d07163be469f3395f7900f5cbe6"),
    "ietf-dhcpv6-types@2018-09-04.yang": (SC, "446894daec431accdaa0f100f4548d2c507f92eebbc6943acdc4b5956b3a274a"),
    "ietf-interfaces@2018-02-20.yang": (SC, "65e58e79b98dc76d82eea482bbe0de791e3fe97d96bb539fae0d9e466268966f"),
    "ietf-ip@2018-02-22.yang": (SC, "91546e6a54d0cce9dcc7fb3291bab5d13e2a587c6c100c63a5264602422eaaa5"),
    "ietf-netconf-acm@2018-02-14.yang": (SC, "81ad943ef9170b93a0dbbbe95ebf11307814a93101acebdc363f440b79eac98b"),
    "ietf-crypto-types@2024-10-10.yang": (LN, "0db2e047a4e67f4356e151bbb985c05013539a59813569f190c13415f07974f1"),
    "ietf-inet-types@2025-12-22.yang": (LY, "83f3de730760b65fe7c5d12ea29068ade63e11dddb3715b808769056cecd25af"),
    "ietf-yang-types@2025-12-22.yang": (LY, "20bdf0a602569448c0efb54ffc122bd0e1d7269c0bc51bfb45531822b47b40a0"),
}
ROOTS = ("o-ran-hardware", "o-ran-interfaces", "o-ran-processing-element",
         "o-ran-uplane-conf", "o-ran-delay-management", "o-ran-module-cap", "o-ran-sync", "o-ran-performance-management", "o-ran-supervision", "o-ran-operations", "o-ran-fm", "o-ran-file-management", "o-ran-troubleshooting", "o-ran-trace")
# ietf-dhcpv6-types@2018-09-04 (IETF draft without inline BSD block) is omitted from vendoring;
# fetch on demand from o-ran-sc/scp-oam-modeling if enabling o-ran-dhcp.
DHCP = ("ietf-dhcpv6-common",)
VENDORED = Path(__file__).resolve().parent / "yang"
# Stack schema replacements share the recipe's pinned URLs/digests. Fetch
# them for provenance checks, but only vendor modules reached by the roots.
for component in json.loads((VENDORED.parent / "stack.json").read_text())["c"]:
    for model in component.get("yang", []):
        url = model["url"]
        base, name = url.rsplit("/", 1)
        EXTERNAL[name] = (base + "/", model["sha256"])


def statements(data):
    # Strip comments, preserving quoted data (which may contain comment text).
    return re.sub(r'"(?:[^"\\]|\\.)*"|\'[^\']*\'|/\*.*?\*/|//[^\n]*',
                  lambda m: m[0] if m[0][0] in "\"'" else "", data.decode(), flags=re.S)


def revision(data):
    return re.search(r'(?m)^\s*revision\s+["\']?(\d{4}-\d{2}-\d{2})', statements(data))[1]


def dependencies(data):
    text = re.sub(r'"(?:[^"\\]|\\.)*"|\'[^\']*\'', '""', statements(data), flags=re.S)
    return re.findall(r'\b(?:import|include)\s+([\w-]+)\s*\{', text)


def closure(archive):
    assert hashlib.sha256(archive.read_bytes()).hexdigest() == ZIP_SHA256, "MP-YANGs archive digest differs"
    with zipfile.ZipFile(archive) as source:
        models = {Path(name).stem: source.read(name) for name in source.namelist() if name.endswith(".yang")}
    for name, (base, digest) in EXTERNAL.items():
        with urllib.request.urlopen(base + name, timeout=60) as source:
            data = source.read()
        assert hashlib.sha256(data).hexdigest() == digest, f"{name} source digest differs"
        assert name == f"{name.split('@')[0]}@{revision(data)}.yang"
        models[name.split("@")[0]] = data
    # Imports must resolve even behind disabled if-features. Our only enabled
    # O-RAN feature (ADAPTIVE-RU-PROFILE) does not add any import.
    stack = json.loads((VENDORED.parent / "stack.json").read_text())["schemas"]
    files, seen, queue = {}, set(), list(ROOTS + DHCP)
    while queue:
        module = queue.pop()
        if module in seen:
            continue
        seen.add(module)
        data = models[module]
        queue.extend(dependencies(data))
        if module in stack:
            assert revision(data) >= stack[module]
        else:
            files[("submodules/" if re.match(r"\s*submodule\b", data.decode()) else "") + f"{module}@{revision(data)}.yang"] = data
    return files


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("zip", type=Path, help=ZIP_NAME)
    parser.add_argument("--write", action="store_true")
    args = parser.parse_args(argv)
    files = closure(args.zip)
    existing = {str(path.relative_to(VENDORED)): path for path in VENDORED.rglob("*.yang")}
    drift = sorted(name for name in files.keys() | existing.keys()
                   if name not in files or name not in existing or files[name] != existing[name].read_bytes())
    if args.write:
        for name in existing.keys() - files.keys():
            existing[name].unlink()
        for name, data in files.items():
            (VENDORED / name).parent.mkdir(parents=True, exist_ok=True)
            (VENDORED / name).write_bytes(data)
    print(f"MP-YANGs v22: {len(files)} vendored modules ({len(ROOTS)} served roots, DHCPv6 types); "
          + ("rewritten" if args.write else "drift: " + ", ".join(drift) if drift else "no drift"))
    return int(bool(drift) and not args.write)


if __name__ == "__main__":
    raise SystemExit(main())
