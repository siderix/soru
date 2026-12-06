# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""ncclient transports and XML/dict adapters shared by the O-DU and emulator."""
import contextlib
import fcntl
import json
import re
import socket
import struct
import subprocess
import sys
import tempfile
import time
import xml.etree.ElementTree as ET
from pathlib import Path

BASE = "urn:ietf:params:xml:ns:netconf:base:1.0"

# RFC 8343's base interface namespace is stack-owned, not vendored.
NS = {"nc": BASE, "if": "urn:ietf:params:xml:ns:yang:ietf-interfaces",
      "nacm": "urn:ietf:params:xml:ns:yang:ietf-netconf-acm"}
for path in (Path(__file__).resolve().parent / "yang").glob("*.yang"):
    text = path.read_text()
    prefix = re.search(r'^\s*prefix\s+"?([\w-]+)"?', text, re.M).group(1)
    NS[prefix] = re.search(r'^\s*namespace\s+"([^"]+)"', text, re.M).group(1)
URI = {uri: prefix for prefix, uri in NS.items()}
for _prefix, _uri in NS.items():
    ET.register_namespace(_prefix, _uri)


def to_xml(name, value):
    """`"prefix:tag"` plus a dict/list/scalar to one namespace-qualified element."""
    prefix, _, tag = name.rpartition(":")
    element = ET.Element(f"{{{NS[prefix]}}}{tag}" if prefix else tag)
    if isinstance(value, dict):
        for key, child in value.items():
            for item in child if isinstance(child, list) else [child]:
                element.append(to_xml(key, item))
    elif isinstance(value, bool):
        element.text = "true" if value else "false"
    elif value is not None:
        element.text = str(value)
        # Identityrefs and XPath values carry prefixes in their text. XML
        # resolves both only when those namespaces are declared on the element.
        for declared in set(re.findall(r"(?<![\w.-])([\w.-]+):", element.text)) & NS.keys():
            element.set(f"xmlns:{declared}", NS[declared])
    return element


def from_xml(element):
    """The inverse of `to_xml`: `{"prefix:tag": value}` with lists for repeats."""
    uri, _, tag = element.tag.rpartition("}")
    name = f"{URI.get(uri[1:], uri[1:])}:{tag}" if uri else tag
    if not len(element):
        return name, (element.text or "")
    value = {}
    for child in element:
        key, item = from_xml(child)
        if key in value:
            value[key] = value[key] + [item] if isinstance(value[key], list) else [value[key], item]
        else:
            value[key] = item
    return name, value


def each(node, key):
    """The entries of a YANG list, whatever its length: `from_xml` keeps no arity."""
    value = node.get(key, [])
    return value if isinstance(value, list) else [value]


SIOCGIFHWADDR = 0x8927


def mac_of(interface):
    """The interface's MAC address as the running kernel holds it.

    An ioctl on a socket, not `/sys/class/net`: sysfs shows the initial network
    namespace's devices unless it is remounted, and the DU end of a local
    fronthaul pair lives in whatever namespace the bring-up made for it. The
    O-DU side (`sw/du/oran_config.py`) reads its own port with this too.
    """
    with socket.socket(socket.AF_INET, socket.SOCK_DGRAM) as sock:
        reply = fcntl.ioctl(sock.fileno(), SIOCGIFHWADDR,
                            struct.pack("256s", interface.encode()[:15]))
    return ":".join(f"{byte:02x}" for byte in reply[18:24])


def session(host, port, user, password=None, key=None):
    from ncclient import manager
    deadline = time.monotonic() + 30
    while True:
        try:
            with socket.create_connection((host, port), timeout=1):
                break
        except OSError:
            if time.monotonic() >= deadline:
                raise
            time.sleep(0.1)
    return manager.connect(host=host, port=port, username=user, password=password,
                           key_filename=key, hostkey_verify=False, allow_agent=False,
                           look_for_keys=False, timeout=30)


def document(manager, filter=None):
    return from_xml(manager.get(filter=filter).data_ele)[1] or {}


def call_home(host, port, user, password, timeout=30):
    from ncclient import manager
    # ncclient 0.7.1's listener lacks SO_REUSEADDR, preventing immediate
    # reconnects on the same controller port while old sockets are in TIME_WAIT.
    with socket.socket() as listener:
        listener.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
        listener.bind((host, port))
        listener.settimeout(timeout)
        listener.listen()
        sock, _ = listener.accept()
    try:
        return manager.connect(host=host, port=port, sock=sock, username=user, password=password,
                               hostkey_verify=False, allow_agent=False, look_for_keys=False, timeout=timeout)
    except Exception:
        sock.close()
        raise


@contextlib.contextmanager
def local_session(deployment, config, daemon, state_dir=None, username=None, password="o-ran-password",
                  holdover_seconds=0):
    """Run the shipped app; accept its SSH call home in an isolated repository.

    The temporary deployment is exposed on the manager for callers inspecting
    persisted edits. Additional configured controllers remain call-home targets.
    Use the built stack's venv interpreter and the packaged default password.
    """
    prefix = Path(sys.prefix).parent
    assert Path(sys.prefix).name == "venv" and (prefix / ".stack-sha256").exists(), \
        "run with PREFIX/venv/bin/python after build_stack.sh"
    context = tempfile.TemporaryDirectory(prefix="oru-") if state_dir is None else contextlib.nullcontext(str(state_dir))
    with context as directory:
        state = Path(directory)
        state.mkdir(parents=True, exist_ok=True)
        content = json.loads(Path(deployment).read_text())
        with socket.socket() as listener, socket.socket() as ssh:
            listener.bind(("127.0.0.1", 0))
            ssh.bind(("127.0.0.1", 0))
            call_port, ssh_port = listener.getsockname()[1], ssh.getsockname()[1]
        content["mplane"]["call_home"].insert(0, {"address": "127.0.0.1", "port": call_port})
        content["mplane"]["ssh_port"] = ssh_port
        copy = state / "ru_deployment.json"
        copy.write_text(json.dumps(content, indent=2) + "\n")
        account = content["mplane"]["default_account"]
        log = (state / "server.log").open("w+")
        process = subprocess.Popen([sys.executable, str(Path(__file__).with_name("ru_mplane.py")),
            "serve", "--deployment", str(copy), "--config", str(config), "--state", str(state), "--daemon", str(daemon),
            "--holdover-seconds", str(holdover_seconds)],
            stdout=log, stderr=log)
        failed = False
        try:
            deadline = time.monotonic() + 30
            while True:
                assert process.poll() is None, "O-RU app exited before listening"
                try:
                    with socket.create_connection(("127.0.0.1", ssh_port), timeout=1):
                        break
                except OSError:
                    assert time.monotonic() < deadline, "O-RU app did not start listening"
                    time.sleep(0.1)
            peer = call_home("127.0.0.1", call_port, username or account["name"], password, timeout=60)
            peer.deployment = copy
            peer.ssh_port = ssh_port
            peer.call_home_port = call_port
            peer.state = state
            peer.server_process = process
            yield peer
            # On failure, server teardown closes the transport. A second RPC
            # to a disconnected server must not mask the original exception.
            if peer.connected:
                peer.close_session()
        except Exception:
            failed = True
            raise
        finally:
            if process.poll() is None:
                process.terminate()
            try:
                status = process.wait(timeout=20)
            except subprocess.TimeoutExpired:
                process.kill()
                process.wait()
                raise
            if failed:
                log.seek(0)
                print(log.read(), file=sys.stderr)
            log.close()
        assert status == 0, "O-RU app exited " + str(status)
