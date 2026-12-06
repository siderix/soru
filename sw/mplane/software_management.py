# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""O-RAN M-plane Software Management (o-ran-software-management) with real A/B slots.

Manages two persistent on-disk software slots (SLOT0 and SLOT1), bounded SFTP
downloads using strict cryptographic host-key verification (reusing
file_management's pinned-key contract), SHA-256 manifest integrity checking,
safe atomic slot installation, activation, and verified slot switching with
automatic rollback on <reset>.
"""
from concurrent.futures import ThreadPoolExecutor
import hashlib
import json
import os
from pathlib import Path
import queue
import shutil
import stat
import subprocess
import sys
import tempfile
import threading
import time
from urllib.parse import unquote, urlsplit
import zipfile

from file_management import Refused, remote as parse_remote

MODULE = "o-ran-software-management"
ROOT = "software-inventory"
PREFIX = "o-ran-swm:"
RPCS = {MODULE: ("software-download", "software-install", "software-activate")}

PACKAGE_FORMAT = "siderix-oru-sw-package-v1"
PRODUCT_CODE = "siderix-nr-oru"
VENDOR_CODE = "SX"
BUILD_NAME = "siderix-zcu208-configurable-oru"
MAX_DOWNLOAD_BYTES = 32 * 1024 * 1024
DOWNLOAD_TIMEOUT_S = 25
INSTALL_TIMEOUT_S = 30
ACTIVATE_TIMEOUT_S = 30
MAX_SLOTS = ("SLOT0", "SLOT1")


def _sha256_file(path: Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as handle:
        while True:
            chunk = handle.read(65536)
            if not chunk:
                break
            h.update(chunk)
    return h.hexdigest()


def _atomic_write_json(path: Path, data: dict) -> None:
    tmp = path.with_suffix(path.suffix + f".tmp.{os.getpid()}")
    raw = (json.dumps(data, indent=2) + "\n").encode("utf-8")
    fd = os.open(tmp, os.O_WRONLY | os.O_CREAT | os.O_TRUNC, 0o600)
    try:
        with os.fdopen(fd, "wb") as handle:
            handle.write(raw)
            handle.flush()
            os.fsync(handle.fileno())
        os.replace(tmp, path)
    finally:
        if tmp.exists():
            try:
                tmp.unlink()
            except OSError:
                pass


def _safe_basename(name: str) -> str:
    if not isinstance(name, str) or not name or "/" in name or "\\" in name or "\x00" in name or name in (".", ".."):
        raise Refused("INVALID_FILE_NAME")
    return name


def _safe_relpath(member: str) -> Path:
    if not member or member.startswith("/") or "\\" in member or "\x00" in member:
        raise Refused("UNSAFE_ARCHIVE_MEMBER")
    parts = Path(member).parts
    if not parts or any(p in ("", ".", "..") for p in parts):
        raise Refused("UNSAFE_ARCHIVE_MEMBER")
    return Path(*parts)


def download_worker(job: dict) -> dict:
    """Isolated SFTP download worker returning structured O-RAN status."""
    import paramiko
    import socket
    import base64
    import errno

    tmp = Path(job["temporary"])
    try:
        with socket.create_connection((job["host"], job["port"]), timeout=6) as sock, \
                paramiko.Transport(sock) as connection:
            connection.banner_timeout = connection.auth_timeout = 6
            connection.start_client(timeout=6)
            actual = base64.b64encode(connection.get_remote_server_key().asbytes()).decode()
            if actual not in job["keys"]:
                return {"status": "PROTOCOL_ERROR", "error": "SERVER_KEY_MISMATCH"}
            try:
                connection.auth_password(job["username"], job["password"], fallback=False)
            except paramiko.AuthenticationException:
                return {"status": "AUTHENTICATION_ERROR", "error": "SFTP authentication failed"}
            with paramiko.SFTPClient.from_transport(connection) as sftp:
                sftp.get_channel().settimeout(10)
                try:
                    with sftp.open(job["remote"], "rb") as source, open(tmp, "wb") as target:
                        os.chmod(tmp, 0o600)
                        total = 0
                        while True:
                            chunk = source.read(65536)
                            if not chunk:
                                break
                            total += len(chunk)
                            if total > MAX_DOWNLOAD_BYTES:
                                return {"status": "APPLICATION_ERROR", "error": "DOWNLOAD_TOO_LARGE"}
                            target.write(chunk)
                        target.flush()
                        os.fsync(target.fileno())
                except FileNotFoundError:
                    return {"status": "FILE_NOT_FOUND", "error": f"Remote file not found: {job['remote']}"}
                except OSError as exc:
                    if exc.errno == errno.ENOENT:
                        return {"status": "FILE_NOT_FOUND", "error": f"Remote file not found: {job['remote']}"}
                    return {"status": "PROTOCOL_ERROR", "error": str(exc)}
        return {"status": "COMPLETED", "error": ""}
    except (TimeoutError, socket.timeout):
        return {"status": "TIMEOUT", "error": "SFTP download timed out"}
    except paramiko.SSHException as exc:
        return {"status": "PROTOCOL_ERROR", "error": f"SSH/SFTP error: {exc}"}
    except OSError as exc:
        return {"status": "PROTOCOL_ERROR", "error": f"Network/SFTP error: {exc}"}
    except Exception as exc:
        return {"status": "APPLICATION_ERROR", "error": f"Unexpected download error: {type(exc).__name__}"}


def build_software_package(output_zip: Path, *, build_version: str, build_id: str,
                           payload_files: dict, build_name: str = BUILD_NAME,
                           product_code: str = PRODUCT_CODE, vendor_code: str = VENDOR_CODE) -> dict:
    """Create a verifiable O-RAN bench software package zip with SHA-256 manifest."""
    entries = []
    output_zip.parent.mkdir(parents=True, exist_ok=True)
    with zipfile.ZipFile(output_zip, "w", compression=zipfile.ZIP_DEFLATED) as zf:
        for relname, content in sorted(payload_files.items()):
            _safe_relpath(relname)
            raw = content.encode("utf-8") if isinstance(content, str) else bytes(content)
            digest = hashlib.sha256(raw).hexdigest()
            entries.append({"name": relname, "version": build_version, "sha256": digest})
            zf.writestr(relname, raw)
        manifest = {
            "format": PACKAGE_FORMAT,
            "product_code": product_code,
            "vendor_code": vendor_code,
            "build_id": build_id,
            "build_name": build_name,
            "build_version": build_version,
            "files": entries,
        }
        zf.writestr("manifest.json", json.dumps(manifest, indent=2) + "\n")
    return manifest


class SoftwareManager:
    """Real A/B software slot owner for o-ran-software-management."""

    def __init__(self, root: Path, release_dir: Path, daemon_path: Path, notify=None,
                 initial_version: str = "25a2a6719a.1", standby_version: str = "25a2a6719a.0"):
        self.root = Path(root).resolve()
        self.release_dir = Path(release_dir).resolve()
        self.daemon_path = Path(daemon_path).resolve()
        self.notify = notify
        self.downloads = self.root / "downloads"
        self.inventory_path = self.root / "inventory.json"
        self.lock = threading.Lock()
        self.events = queue.SimpleQueue()
        self.executor = ThreadPoolExecutor(max_workers=1, thread_name_prefix="oru-swm")
        self._busy = False
        self._closed = False
        self._ensure_initialized(initial_version, standby_version)

    def _release_metadata_bytes(self, version: str, build_id: str) -> bytes:
        hashes = {}
        for rel in ("oru_sync.py", "mplane/ru_mplane.py", "mplane/file_management.py", "nr_oru.bit"):
            p = self.release_dir / rel
            if p.is_file():
                hashes[rel] = _sha256_file(p)
        if self.daemon_path.is_file():
            hashes["ru_daemon"] = _sha256_file(self.daemon_path)
        meta = {
            "format": "siderix-oru-release-meta-v1",
            "product_code": PRODUCT_CODE,
            "vendor_code": VENDOR_CODE,
            "build_name": BUILD_NAME,
            "build_id": build_id,
            "build_version": version,
            "component_sha256": hashes,
        }
        return (json.dumps(meta, indent=2) + "\n").encode("utf-8")

    def _seed_slot(self, slot_name: str, *, active: bool, running: bool,
                   version: str, build_id: str) -> dict:
        slot_dir = self.root / slot_name
        files_dir = slot_dir / "files"
        files_dir.mkdir(parents=True, exist_ok=True, mode=0o700)
        meta_path = files_dir / "oru-release-meta.json"
        raw = self._release_metadata_bytes(version, build_id)
        meta_path.write_bytes(raw)
        digest = hashlib.sha256(raw).hexdigest()
        file_rec = {
            "name": "oru-release-meta.json",
            "version": version,
            "local_path": str(meta_path),
            "sha256": digest,
            "integrity": "OK",
        }
        slot_record = {
            "name": slot_name,
            "status": "VALID",
            "active": active,
            "running": running,
            "access": "READ_WRITE",
            "product_code": PRODUCT_CODE,
            "vendor_code": VENDOR_CODE,
            "build_id": build_id,
            "build_name": BUILD_NAME,
            "build_version": version,
            "files": [file_rec],
        }
        _atomic_write_json(slot_dir / "slot-manifest.json", slot_record)
        return slot_record

    def _ensure_initialized(self, initial_version: str, standby_version: str) -> None:
        self.root.mkdir(parents=True, exist_ok=True, mode=0o700)
        self.downloads.mkdir(parents=True, exist_ok=True, mode=0o700)
        if self.inventory_path.exists():
            self.inventory = json.loads(self.inventory_path.read_text())
            return
        slot0 = self._seed_slot("SLOT0", active=True, running=True,
                                version=initial_version, build_id="25a2a6719a-fix2-slot0")
        slot1 = self._seed_slot("SLOT1", active=False, running=False,
                                version=standby_version, build_id="25a2a6719a-fix2-slot1")
        self.inventory = {
            "format": "siderix-oru-swm-inventory-v1",
            "slots": {"SLOT0": slot0, "SLOT1": slot1},
        }
        _atomic_write_json(self.inventory_path, self.inventory)

    def _verify_slot_on_disk(self, slot: dict) -> bool:
        if slot.get("status") != "VALID":
            return False
        files = slot.get("files", [])
        if not files:
            return False
        slot_root = (self.root / slot["name"]).resolve()
        for entry in files:
            p = Path(entry["local_path"]).resolve()
            if not p.is_relative_to(slot_root) or not p.is_file():
                return False
            if _sha256_file(p) != entry.get("sha256"):
                return False
        return True

    def apply_boot_activation(self) -> dict:
        """Promote the active slot to running on <reset>, with automatic rollback if corrupt."""
        with self.lock:
            slots = self.inventory["slots"]
            active_slot = next((s for s in slots.values() if s.get("active")), None)
            prev_running = next((s for s in slots.values() if s.get("running")), None)
            if active_slot is None:
                active_slot = prev_running or slots["SLOT0"]
            if self._verify_slot_on_disk(active_slot):
                chosen = active_slot["name"]
                rolled_back = False
            else:
                active_slot["status"] = "INVALID"
                active_slot["active"] = False
                active_slot["running"] = False
                for entry in active_slot.get("files", []):
                    entry["integrity"] = "NOK"
                fallback = prev_running if (prev_running and prev_running["name"] != active_slot["name"]
                                            and self._verify_slot_on_disk(prev_running)) else None
                if fallback is None:
                    raise RuntimeError("No valid software slot available for rollback")
                chosen = fallback["name"]
                rolled_back = True
            for name, slot in slots.items():
                if name == chosen:
                    slot["active"] = True
                    slot["running"] = True
                    slot["status"] = "VALID"
                else:
                    slot["active"] = False
                    slot["running"] = False
            _atomic_write_json(self.inventory_path, self.inventory)
            return {"running_slot": chosen, "build_version": slots[chosen]["build_version"],
                    "rolled_back": rolled_back}

    def running_slot(self) -> dict:
        with self.lock:
            for slot in self.inventory["slots"].values():
                if slot.get("running"):
                    return dict(slot)
            return dict(self.inventory["slots"]["SLOT0"])

    def running_version(self) -> str:
        return self.running_slot().get("build_version", "25a2a6719a.1")

    def document(self) -> dict:
        """Operational state tree for /o-ran-software-management:software-inventory."""
        with self.lock:
            rows = []
            for name in sorted(self.inventory["slots"]):
                slot = self.inventory["slots"][name]
                row = {
                    PREFIX + "name": slot["name"],
                    PREFIX + "status": slot["status"],
                    PREFIX + "access": slot.get("access", "READ_WRITE"),
                }
                # o-ran-software-management@2022-12-05.yang enforces `must "../status = 'VALID'"`
                # on active and running leaves. Emit them whenever status == VALID.
                if slot["status"] == "VALID":
                    row[PREFIX + "active"] = bool(slot.get("active", False))
                    row[PREFIX + "running"] = bool(slot.get("running", False))
                if slot.get("product_code"):
                    row[PREFIX + "product-code"] = slot["product_code"]
                if slot.get("vendor_code"):
                    row[PREFIX + "vendor-code"] = slot["vendor_code"]
                if slot.get("build_id"):
                    row[PREFIX + "build-id"] = slot["build_id"]
                if slot.get("build_name"):
                    row[PREFIX + "build-name"] = slot["build_name"]
                if slot.get("build_version"):
                    row[PREFIX + "build-version"] = slot["build_version"]
                if slot.get("files"):
                    row[PREFIX + "files"] = [
                        {
                            PREFIX + "name": f["name"],
                            PREFIX + "version": f["version"],
                            PREFIX + "local-path": f["local_path"],
                            PREFIX + "integrity": f.get("integrity", "OK"),
                        }
                        for f in slot["files"]
                    ]
                rows.append(row)
        return {PREFIX + ROOT: {PREFIX + "software-slot": rows}}

    def _emit(self, name: str, payload: dict) -> None:
        self.events.put((name, payload))

    def poll(self) -> None:
        while not self.events.empty():
            name, payload = self.events.get_nowait()
            if self.notify is not None:
                self.notify(MODULE, name, payload)

    def _run_download(self, parameters: dict, filename: str) -> None:
        event_file_name = parameters.get("remote-file-path") or filename
        tmp = self.downloads / (filename + f".part.{os.getpid()}.{time.monotonic_ns()}")
        dest = self.downloads / filename
        try:
            try:
                job = parse_remote(parameters)
            except Refused as exc:
                code = str(exc)
                if code == "SFTP_PASSWORD_REQUIRED":
                    status = "AUTHENTICATION_ERROR"
                elif code in ("SERVER_KEY_REQUIRED", "INVALID_SERVER_KEY", "UNSUPPORTED_SERVER_KEY",
                              "INVALID_PINNED_KEY_STORE", "UNSUPPORTED_TRANSFER_URI"):
                    status = "PROTOCOL_ERROR"
                else:
                    status = "APPLICATION_ERROR"
                self._emit("download-event", {
                    "file-name": event_file_name,
                    "status": status,
                    "error-message": code,
                })
                return
            job["temporary"] = str(tmp)
            env = dict(os.environ, PYTHONPATH=str(Path(__file__).resolve().parent) + os.pathsep + os.environ.get("PYTHONPATH", ""))
            try:
                proc = subprocess.run(
                    [sys.executable, "-c",
                     "import json, sys; from software_management import download_worker; "
                     "print(json.dumps(download_worker(json.loads(sys.stdin.read()))))"],
                    input=json.dumps(job),
                    capture_output=True,
                    text=True,
                    timeout=DOWNLOAD_TIMEOUT_S,
                    env=env,
                )
            except subprocess.TimeoutExpired:
                self._emit("download-event", {
                    "file-name": event_file_name,
                    "status": "TIMEOUT",
                    "error-message": "Download timed out",
                })
                return
            if proc.returncode != 0 or not proc.stdout.strip():
                self._emit("download-event", {
                    "file-name": event_file_name,
                    "status": "APPLICATION_ERROR",
                    "error-message": (proc.stderr or "Download worker failed")[:200],
                })
                return
            outcome = json.loads(proc.stdout.strip().splitlines()[-1])
            if outcome["status"] == "COMPLETED":
                os.replace(tmp, dest)
                self._emit("download-event", {"file-name": event_file_name, "status": "COMPLETED"})
            else:
                self._emit("download-event", {
                    "file-name": event_file_name,
                    "status": outcome["status"],
                    "error-message": outcome.get("error") or outcome["status"],
                })
        finally:
            if tmp.exists():
                try:
                    tmp.unlink()
                except OSError:
                    pass
            with self.lock:
                self._busy = False

    def _run_install(self, slot_name: str, file_names: list) -> None:
        staging = self.root / (slot_name + f".staging.{os.getpid()}.{time.monotonic_ns()}")
        try:
            if len(file_names) != 1:
                self._mark_invalid(slot_name, "Expected a single archive package in file-names")
                self._emit("install-event", {
                    "slot-name": slot_name,
                    "status": "FILE_ERROR",
                    "error-message": "Expected a single software package file",
                })
                return
            pkg_name = _safe_basename(file_names[0])
            pkg_path = self.downloads / pkg_name
            if not pkg_path.is_file():
                self._mark_invalid(slot_name, f"Downloaded package not found: {pkg_name}")
                self._emit("install-event", {
                    "slot-name": slot_name,
                    "status": "FILE_ERROR",
                    "error-message": f"Downloaded package not found: {pkg_name}",
                })
                return
            if not zipfile.is_zipfile(pkg_path):
                self._mark_invalid(slot_name, f"Package is not a valid zip archive: {pkg_name}")
                self._emit("install-event", {
                    "slot-name": slot_name,
                    "status": "INTEGRITY_ERROR",
                    "error-message": f"Corrupt or non-zip package: {pkg_name}",
                })
                return
            files_dir = staging / "files"
            files_dir.mkdir(parents=True, mode=0o700)
            try:
                with zipfile.ZipFile(pkg_path, "r") as zf:
                    bad = zf.testzip()
                    if bad is not None:
                        raise ValueError(f"CRC mismatch in archive member {bad}")
                    if "manifest.json" not in zf.namelist():
                        raise ValueError("Missing manifest.json in package")
                    manifest = json.loads(zf.read("manifest.json").decode("utf-8"))
                    if manifest.get("format") != PACKAGE_FORMAT:
                        raise ValueError("Unsupported package format")
                    if manifest.get("product_code") != PRODUCT_CODE:
                        raise ValueError("Incompatible product_code")
                    for field in ("vendor_code", "build_id", "build_name", "build_version"):
                        if not isinstance(manifest.get(field), str) or not manifest[field]:
                            raise ValueError(f"Missing manifest field {field}")
                    entries = manifest.get("files")
                    if not isinstance(entries, list) or not entries:
                        raise ValueError("Manifest contains no files")
                    installed_files = []
                    target_files_root = (self.root / slot_name / "files").resolve()
                    for item in entries:
                        rel = _safe_relpath(item["name"])
                        info = zf.getinfo(item["name"])
                        # Reject symlinks inside zip archives.
                        if stat.S_ISLNK(info.external_attr >> 16):
                            raise ValueError(f"Symlink prohibited in package: {item['name']}")
                        raw = zf.read(info)
                        actual_sha = hashlib.sha256(raw).hexdigest()
                        if actual_sha != item.get("sha256"):
                            raise ValueError(f"SHA-256 mismatch for {item['name']}")
                        out_path = files_dir / rel
                        out_path.parent.mkdir(parents=True, exist_ok=True, mode=0o700)
                        out_path.write_bytes(raw)
                        os.chmod(out_path, 0o600)
                        installed_files.append({
                            "name": item["name"],
                            "version": item.get("version", manifest["build_version"]),
                            "local_path": str(target_files_root / rel),
                            "sha256": actual_sha,
                            "integrity": "OK",
                        })
            except (zipfile.BadZipFile, KeyError, ValueError, UnicodeError, Refused) as exc:
                self._mark_invalid(slot_name, str(exc))
                self._emit("install-event", {
                    "slot-name": slot_name,
                    "status": "INTEGRITY_ERROR",
                    "error-message": str(exc),
                })
                return

            slot_record = {
                "name": slot_name,
                "status": "VALID",
                "active": False,
                "running": False,
                "access": "READ_WRITE",
                "product_code": manifest["product_code"],
                "vendor_code": manifest["vendor_code"],
                "build_id": manifest["build_id"],
                "build_name": manifest["build_name"],
                "build_version": manifest["build_version"],
                "files": installed_files,
            }
            _atomic_write_json(staging / "slot-manifest.json", slot_record)
            slot_dir = self.root / slot_name
            backup = self.root / (slot_name + f".old.{os.getpid()}.{time.monotonic_ns()}")
            with self.lock:
                if slot_dir.exists():
                    os.replace(slot_dir, backup)
                os.replace(staging, slot_dir)
                self.inventory["slots"][slot_name] = slot_record
                _atomic_write_json(self.inventory_path, self.inventory)
            if backup.exists():
                shutil.rmtree(backup, ignore_errors=True)
            self._emit("install-event", {"slot-name": slot_name, "status": "COMPLETED"})
        except Exception as exc:
            self._mark_invalid(slot_name, f"Install error: {exc}")
            self._emit("install-event", {
                "slot-name": slot_name,
                "status": "APPLICATION_ERROR",
                "error-message": f"Install error: {type(exc).__name__}",
            })
        finally:
            if staging.exists():
                shutil.rmtree(staging, ignore_errors=True)
            with self.lock:
                self._busy = False

    def _mark_invalid(self, slot_name: str, reason: str) -> None:
        with self.lock:
            slot = self.inventory["slots"].get(slot_name)
            if slot is not None:
                slot["status"] = "INVALID"
                slot["active"] = False
                slot["running"] = False
                for entry in slot.get("files", []):
                    entry["integrity"] = "NOK"
                _atomic_write_json(self.inventory_path, self.inventory)

    def _run_activate(self, slot_name: str) -> None:
        try:
            with self.lock:
                slot = self.inventory["slots"].get(slot_name)
                if slot is None or not self._verify_slot_on_disk(slot):
                    if slot is not None:
                        slot["status"] = "INVALID"
                        slot["active"] = False
                        _atomic_write_json(self.inventory_path, self.inventory)
                    self._emit("activation-event", {
                        "slot-name": slot_name,
                        "status": "APPLICATION_ERROR",
                        "return-code": 1,
                        "error-message": "Target slot failed on-disk integrity check",
                    })
                    return
                for name, entry in self.inventory["slots"].items():
                    entry["active"] = (name == slot_name)
                _atomic_write_json(self.inventory_path, self.inventory)
            self._emit("activation-event", {
                "slot-name": slot_name,
                "status": "COMPLETED",
                "return-code": 0,
            })
        except Exception as exc:
            self._emit("activation-event", {
                "slot-name": slot_name,
                "status": "APPLICATION_ERROR",
                "return-code": 1,
                "error-message": f"Activation error: {type(exc).__name__}",
            })
        finally:
            with self.lock:
                self._busy = False

    def rpc(self, xpath, data, event, private, **info):
        if event != "rpc":
            return
        name = xpath.split(":")[-1]
        with self.lock:
            if self._busy:
                return {"status": "FAILED", "error-message": "Another software management operation is in progress"}
            if name == "software-download":
                uri = data.get("remote-file-path", "")
                parsed = urlsplit(uri)
                try:
                    if parsed.scheme != "sftp" or not parsed.hostname or not parsed.path:
                        raise Refused("UNSUPPORTED_TRANSFER_URI")
                    filename = _safe_basename(Path(unquote(parsed.path)).name)
                except Refused as exc:
                    return {"status": "FAILED", "error-message": str(exc)}
                self._busy = True
                self.executor.submit(self._run_download, dict(data), filename)
                return {"status": "STARTED", "notification-timeout": DOWNLOAD_TIMEOUT_S + 5}

            if name == "software-install":
                slot_name = data.get("slot-name", "")
                raw_files = data.get("file-names", [])
                file_names = [raw_files] if isinstance(raw_files, str) else list(raw_files)
                slot = self.inventory["slots"].get(slot_name)
                if slot is None:
                    return {"status": "FAILED", "error-message": f"Unknown slot {slot_name}"}
                if slot.get("access") != "READ_WRITE":
                    return {"status": "FAILED", "error-message": f"Slot {slot_name} is READ_ONLY"}
                if slot.get("active") or slot.get("running"):
                    return {"status": "FAILED", "error-message": f"Slot {slot_name} is active or running"}
                if not file_names:
                    return {"status": "FAILED", "error-message": "file-names is required"}
                self._busy = True
                self.executor.submit(self._run_install, slot_name, file_names)
                return {"status": "STARTED", "sw-install-timeout": INSTALL_TIMEOUT_S}

            if name == "software-activate":
                slot_name = data.get("slot-name", "")
                slot = self.inventory["slots"].get(slot_name)
                if slot is None:
                    return {"status": "FAILED", "error-message": f"Unknown slot {slot_name}"}
                if slot.get("status") != "VALID":
                    return {"status": "FAILED", "error-message": f"Slot {slot_name} is not VALID"}
                self._busy = True
                self.executor.submit(self._run_activate, slot_name)
                return {"status": "STARTED", "notification-timeout": ACTIVATE_TIMEOUT_S}

            return {"status": "FAILED", "error-message": f"Unsupported RPC {name}"}

    def close(self) -> None:
        if not self._closed:
            self._closed = True
            self.executor.shutdown(wait=True)
