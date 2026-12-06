#!/usr/bin/env bash
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Native on x86_64 or aarch64; all version/hash/build options live in stack.json.
set -euo pipefail
HERE=$(cd -- "$(dirname -- "$0")" && pwd)
exec python3 - "$HERE/stack.json" "$@" <<'PY'
import hashlib
import json
import os
import shutil
import subprocess
import sys
import urllib.request
from pathlib import Path

manifest = Path(sys.argv[1])
assert len(sys.argv) in (3, 4), "usage: build_stack.sh PREFIX [CACHE]"
prefix = Path(sys.argv[2]).resolve()
cache = Path(sys.argv[3]).resolve() if len(sys.argv) == 4 else prefix / ".cache"
patches = sorted(manifest.parent.glob("*.patch"))
digest = hashlib.sha256(manifest.read_bytes() + b"".join(path.read_bytes() for path in patches)).hexdigest()
stamp = prefix / ".stack-sha256"
if stamp.exists() and stamp.read_text().strip() == digest:
    print("M-plane stack unchanged: " + str(prefix))
    sys.exit(0)
spec = json.loads(manifest.read_text())
# sysrepo's install registers modules through shared memory: keep it per prefix so
# builds on one host never meet another repository's SHM.
shm = "stack_" + hashlib.sha256(str(prefix).encode()).hexdigest()[:24]
# A rebuild starts from an empty prefix: no library, schema, repository or SHM
# of the previous inputs survives (sysrepo crashes on a stale SHM); the download
# cache stays.
for entry in prefix.iterdir() if prefix.exists() else ():
    if entry != cache:
        shutil.rmtree(entry) if entry.is_dir() and not entry.is_symlink() else entry.unlink()
for stale in Path("/dev/shm").glob(shm + "_*"):
    stale.unlink()
cache.mkdir(parents=True, exist_ok=True)
prefix.mkdir(parents=True, exist_ok=True)

def run(*args, **kwargs):
    subprocess.run(args, check=True, **kwargs)

def fetch(artifact):
    path = cache / artifact["url"].rsplit("/", 1)[1]
    # GitHub tag URLs have no archive filename.
    if not path.name.endswith((".whl", ".gz", ".xz", ".yang")):
        path = cache / (artifact["name"] + "-" + artifact["version"] + ".tar.gz")
    if not path.exists():
        pending = path.with_suffix(path.suffix + ".download")
        with urllib.request.urlopen(artifact["url"], timeout=120) as source, pending.open("wb") as dest:
            shutil.copyfileobj(source, dest)
        pending.replace(path)
    assert hashlib.sha256(path.read_bytes()).hexdigest() == artifact["sha256"], \
        "SHA256 mismatch: " + str(path)
    return path

env = dict(os.environ, PATH=str(prefix / "bin") + ":" + os.environ["PATH"],
           PKG_CONFIG_PATH=str(prefix / "lib/pkgconfig"), SYSREPO_SHM_PREFIX=shm)
# CMake can be supplied by the caller, including the qualified host toolchain.
cmake = os.environ.get("CMAKE", "cmake")
for component in spec["c"]:
    archive = fetch(component)
    source = cache / (component["name"] + "-src")
    shutil.rmtree(source, ignore_errors=True)
    source.mkdir()
    run("tar", "xf", str(archive), "--no-same-owner", "--strip-components=1", "-C", str(source))
    for patch in patches:
        if patch.name.startswith(component["name"] + "-"):
            run("patch", "-p1", "-i", str(patch), cwd=source)
    for model in component.get("yang", []):
        for path in (source / "modules").glob(model["name"] + "@*.yang"):
            path.unlink()
        shutil.copyfile(fetch(model), source / "modules" / model["url"].rsplit("/", 1)[1])
    build = source / "build"
    options = dict(CMAKE_BUILD_TYPE="Release", CMAKE_INSTALL_PREFIX=str(prefix),
                   CMAKE_INSTALL_LIBDIR="lib", CMAKE_PREFIX_PATH=str(prefix),
                   CMAKE_INSTALL_RPATH="$ORIGIN/../lib", CMAKE_BUILD_RPATH_USE_ORIGIN="ON",
                   CMAKE_INSTALL_RPATH_USE_LINK_PATH="OFF", CMAKE_DISABLE_FIND_PACKAGE_MbedTLS="ON",
                   CMAKE_DISABLE_FIND_PACKAGE_LibSystemd="ON", REPO_PATH=str(prefix / "repository"),
                   SYSTEMD_UNIT_DIR=str(prefix / "share/systemd"), **component["cmake"])
    run(cmake, "-S", str(source), "-B", str(build),
        *("-D" + key + "=" + value for key, value in options.items()), env=env)
    run(cmake, "--build", str(build), "-j", os.environ.get("JOBS", "4"), env=env)
    run(cmake, "--install", str(build), env=env)

run(sys.executable, "-m", "venv", str(prefix / "venv"))
python = str(prefix / "venv/bin/python")
tags = json.loads(subprocess.check_output([python, "-c",
    "import json; from pip._vendor.packaging.tags import sys_tags; print(json.dumps([str(t) for t in sys_tags()]))"], text=True))
requirements = {}
for package in spec["python"]:
    compatible = []
    for artifact in package["artifacts"]:
        name = artifact["url"].rsplit("/", 1)[1]
        if not name.endswith(".whl"):
            compatible.append((len(tags), artifact))
            continue
        py, abi, platform = name[:-4].rsplit("-", 3)[1:]
        ranks = [tags.index(f"{p}-{a}-{s}") for p in py.split(".") for a in abi.split(".")
                 for s in platform.split(".") if f"{p}-{a}-{s}" in tags]
        if ranks:
            compatible.append((min(ranks), artifact))
    assert compatible, "no pinned artifact for " + package["name"] + " on this Python/platform"
    artifact = min(compatible, key=lambda pair: pair[0])[1]
    path = fetch(artifact)
    requirements[package["name"]] = package["name"] + " @ " + path.as_uri() + \
        " --hash=sha256:" + artifact["sha256"]
req = cache / "requirements.txt"
req.write_text("\n".join(requirements.values()) + "\n")
env.update(LIBYANG_HEADERS=str(prefix / "include"), LIBYANG_LIBRARIES=str(prefix / "lib"),
           SYSREPO_HEADERS=str(prefix / "include"), SYSREPO_LIBRARIES=str(prefix / "lib"),
           # CFFI extensions sit in venv/lib/pythonX.Y/site-packages.
           LIBYANG_EXTRA_LDFLAGS="-Wl,-rpath,$ORIGIN/../../../../lib",
           SYSREPO_EXTRA_LDFLAGS="-Wl,-rpath,$ORIGIN/../../../../lib")
pip = (python, "-m", "pip", "install", "--no-index", "--find-links", str(cache),
       "--require-hashes", "--no-build-isolation", "--no-cache-dir")
bootstrap = cache / "build-requirements.txt"
bootstrap.write_text("\n".join(requirements[name] for name in
                    ("pip", "setuptools", "wheel", "cffi", "pycparser")) + "\n")
run(*pip, "-r", str(bootstrap), env=env)
run(*pip, "--no-binary", "libyang,sysrepo", "-r", str(req), env=env)
run(python, "-m", "pip", "check", env=env)
stamp.write_text(digest + "\n")
PY
