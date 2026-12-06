#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Selected O-RAN.WG4.TS.CONF.0-R005 v17 cases through the shipped server.

One JSON verdict per case; any failed requirement (including known data gaps)
keeps its case failed and the process nonzero. No schema/data is patched here.
"""
import argparse
import hashlib
import json
import os
import re
import socket
import signal
import tempfile
import time
import xml.etree.ElementTree as ET
from pathlib import Path
from urllib.parse import parse_qs, urlsplit

import libyang
from lxml import etree
from ncclient.transport.errors import AuthenticationError
import client
import ru_mplane
import subprocess
import sys
from ncclient.operations.rpc import RPCError
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "du"))
import oran_config as oc
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "deploy"))
sys.path.insert(0, str(Path(__file__).resolve().parent.parent / "deploy/host_radio"))
from test_oru_sync import grandmaster

RU = Path(__file__).resolve().parent.parent / "ru"
YANG = RU / "mplane/yang"
YL = "urn:ietf:params:xml:ns:yang:ietf-yang-library"


def library(peer):
    reply = peer.get(filter=("xpath", ({"yl": YL}, "/yl:yang-library")))
    entries = reply.data_ele.findall(f"{{{YL}}}yang-library/{{{YL}}}module-set/*")
    return {(entry.findtext(f"{{{YL}}}name"), entry.findtext(f"{{{YL}}}revision")): entry for entry in entries
            if etree.QName(entry).localname in ("module", "import-only-module")}


def startup(peer):
    caps = list(peer.server_capabilities)
    assert peer.session_id and int(peer.session_id) > 0, "hello lacks a session-id"
    for capability in ("urn:ietf:params:netconf:base:1.0", "urn:ietf:params:netconf:base:1.1",
                       "urn:ietf:params:netconf:capability:xpath:1.0",
                       "urn:ietf:params:netconf:capability:notification:1.0"):
        assert capability in caps, "hello lacks " + capability
    assert any("capability:yang-library:" in cap for cap in caps), "hello lacks yang-library"
    entries = library(peer)
    for path in sorted(YANG.glob("*.yang")):
        name, revision = path.stem.split("@")
        assert (name, revision) in entries, "yang-library lacks " + path.stem
    for (name, revision), entry in entries.items():
        schema = peer.get_schema(name, version=revision).data
        if re.search(r"yang-version\s+1\.1", schema):
            assert not any(parse_qs(urlsplit(cap).query).get("module") == [name]
                           for cap in caps), "YANG 1.1 module in hello: " + name
    path = next(YANG.glob("o-ran-delay-management@*.yang"))
    name, revision = path.stem.split("@")
    delay = entries[name, revision]
    assert [node.text for node in delay.findall(f"{{{YL}}}feature")] == ru_mplane.FEATURES[name]
    schema = peer.get_schema(name, version=revision).data
    assert schema.encode() == path.read_bytes(), "get-schema differs from vendored text"
    return {"session-id": peer.session_id, "capabilities": caps,
            "vendored_modules": len(list(YANG.glob('*.yang'))),
            "beyond_CONF": "Schema discovery and byte-identical get-schema checks; static transport replaces the DHCP prerequisite.",
            "get-schema-sha256": hashlib.sha256(schema.encode()).hexdigest()}


def negative(deployment, daemon):
    with socket.socket() as unanswered, tempfile.TemporaryDirectory() as directory:
        unanswered.bind(("127.0.0.1", 0))
        unanswered.listen()
        deployment = json.loads(Path(deployment).read_text())
        deployment["mplane"]["call_home"] = [{"address": "127.0.0.1", "port": unanswered.getsockname()[1]}]
        path = Path(directory) / "deployment.json"
        path.write_text(json.dumps(deployment))
        with client.local_session(path, RU / "ru_config.json", daemon) as peer:
            try:
                with client.session("127.0.0.1", peer.ssh_port, "oranuser", password="wrong-password"):
                    raise AssertionError("wrong password authenticated")
            except AuthenticationError:
                pass
            unanswered.settimeout(30)
            first, _ = unanswered.accept()
            # Refuse to answer the SSH exchange, then drop the TCP connection.
            # Retry is measured from the failed attempt, as reconnect-strategy defines.
            first.close()
            start = time.monotonic()
            interval = deployment["mplane"]["retry_interval"]
            unanswered.settimeout(interval + 2)
            second, _ = unanswered.accept()
            elapsed = time.monotonic() - start
            second.close()
            assert elapsed <= interval + 2, "no second call home within retry interval"
            return {"verdict": "O-RU falls into Call Home procedure loop",
                    "wrong_password": "refused", "second_connection_seconds": elapsed,
                    "retry_interval_seconds": interval, "scheduling_tolerance_seconds": 2}


def event_stream(peer, stream="NETCONF"):
    reply = peer.create_subscription(stream_name=stream)
    assert reply.ok
    return {"subscribed": stream}


def supervision_positive(peer, subscribed=False, cycles=30):
    namespace = "urn:o-ran:supervision:1.0"
    if not subscribed:
        event_stream(peer, "o-ran-supervision")
    for _ in range(cycles):
        request = etree.Element("{" + namespace + "}supervision-watchdog-reset")
        for leaf, value in (("supervision-notification-interval", 1), ("guard-timer-overhead", 2)):
            etree.SubElement(request, "{" + namespace + "}" + leaf).text = str(value)
        reply = peer.dispatch(request)
        assert etree.fromstring(reply.xml.encode()).find("{" + namespace + "}next-update-at") is not None
        until = time.monotonic() + 3
        while time.monotonic() < until:
            notice = peer.take_notification(timeout=1)
            event = notice.notification_ele.find("{" + namespace + "}supervision-notification") if notice else None
            if event is not None:
                assert event.findtext("{" + namespace + "}session-id") == peer.session_id
                break
        else:
            raise AssertionError("supervision notification timer did not expire")
    return {"notification_cycles": cycles, "interval_seconds": 1}


def supervision_negative(peer):
    supervision_positive(peer, cycles=1)
    until = time.monotonic() + 5
    while peer.connected and time.monotonic() < until:
        time.sleep(.05)
    assert not peer.connected, "expired supervision session remains connected"
    return {"expired_session_closed": True, "radio_stop_and_reset": "separately proven by supervision_netconf_loopback"}


def strict_get(peer):
    started = time.monotonic()
    data = peer.get().data_ele
    entries = library(peer)
    data_seconds = time.monotonic() - started
    schema_seconds, schema_bytes, schema_rpcs = 0, 0, 0
    with tempfile.TemporaryDirectory() as directory:
        submodules = 0
        def retrieve(name, revision):
            nonlocal schema_seconds, schema_bytes, schema_rpcs
            before = time.monotonic()
            text = peer.get_schema(name, version=revision).data
            schema_seconds += time.monotonic() - before
            schema_bytes += len(text.encode())
            schema_rpcs += 1
            (Path(directory) / (name + ("@" + revision if revision else "") + ".yang")).write_text(text)
        for (name, revision), entry in entries.items():
            retrieve(name, revision)
            for submodule in entry.findall(f"{{{YL}}}submodule"):
                subname = submodule.findtext(f"{{{YL}}}name")
                subrev = submodule.findtext(f"{{{YL}}}revision")
                retrieve(subname, subrev)
                submodules += 1
        validation_started, validation_cpu = time.monotonic(), time.process_time()
        def timing():
            return {"total_seconds": time.monotonic()-started, "data_library_seconds": data_seconds,
                    "schema_rpc_seconds": schema_seconds, "schema_bytes": schema_bytes,
                    "schema_rpcs": schema_rpcs, "validation_seconds": time.monotonic()-validation_started,
                    "validation_cpu_seconds": time.process_time()-validation_cpu}
        with libyang.Context(directory) as ctx:
            for (name, revision), entry in entries.items():
                if etree.QName(entry).localname == "module":
                    ctx.load_module(name, revision=revision,
                                    enabled_features=[leaf.text for leaf in entry.findall(f"{{{YL}}}feature")])
            xml = b"".join(etree.tostring(node) for node in data)
            try:
                tree = ctx.parse_data_mem(xml, "xml", strict=True, validate_present=True,
                                          validate_multi_error=True)
            except libyang.LibyangError as error:
                # libyang's aggregate error contains every validation diagnostic.
                return {"validation_errors": [{"message": item.msg, "data_path": item.data_path,
                                        "schema_path": item.schema_path} for item in error.errors], "valid": False,
                        "beyond_CONF": "Strict validation against all retrieved schemas.", "timing": timing()}
            tree.free()
            return {"valid": True, "validation_errors": [], "fetched_modules": len(entries), "fetched_submodules": submodules,
                    "timing": timing()}


def filters(peer):
    # CONF v17 3.1.4.2's example, on populated running endpoints.
    provision(peer)
    u = "o-ran-uplane-conf:"
    example = f'<user-plane-configuration xmlns="{client.NS["o-ran-uplane-conf"]}"><low-level-rx-endpoints/></user-plane-configuration>'
    expected_rx = client.document(peer)[u + "user-plane-configuration"][u + "low-level-rx-endpoints"]
    selected = client.document(peer, ("subtree", example))
    assert set(selected) == {u + "user-plane-configuration"}, selected
    assert selected[u + "user-plane-configuration"] == {u + "low-level-rx-endpoints": expected_rx}, selected
    ns = client.NS["o-ran-delay"]
    subtree = f'<delay-management xmlns="{ns}"><bandwidth-scs-delay-state/></delay-management>'
    xpath = "/d:delay-management/d:bandwidth-scs-delay-state"
    expected = client.document(peer)["o-ran-delay:delay-management"]["o-ran-delay:bandwidth-scs-delay-state"]
    for selected_filter in (("subtree", subtree), ("xpath", ({"d": ns}, xpath))):
        selected = client.document(peer, selected_filter)
        assert set(selected) == {"o-ran-delay:delay-management"}, selected
        delay = selected["o-ran-delay:delay-management"]
        assert set(delay) == {"o-ran-delay:bandwidth-scs-delay-state"}, delay
        assert delay["o-ran-delay:bandwidth-scs-delay-state"] == expected
    leaf = client.document(peer, ("xpath", ({"d": ns}, xpath + "/d:ru-delay-profile/d:t2a-min-up")))
    state, = client.each(leaf["o-ran-delay:delay-management"], "o-ran-delay:bandwidth-scs-delay-state")
    assert set(state["o-ran-delay:ru-delay-profile"]) == {"o-ran-delay:t2a-min-up"}
    return {"CONF_subtree": example, "rx_endpoints": expected_rx,
            "beyond_CONF": "Additional delay subtree, XPath and leaf-selection checks.",
            "subtree": subtree, "xpath": xpath, "selected": expected}


def emulator(directory):
    """Real interfaces for the shipped AF_PACKET software daemon, in unshare -rnm."""
    subprocess.run(["mount", "-t", "tmpfs", "tmpfs", "/var/run"], check=True)
    deployment = json.loads((RU / "ru_deployment.json").read_text())
    deployment["datapath"] = "software"
    interface = deployment["network_interface"]
    subprocess.run(["ip", "link", "add", interface, "type", "veth", "peer", "name", "ofh-du"], check=True)
    for name, mac in ((interface, deployment["port_mac"]), ("ofh-du", "02:00:00:00:00:02")):
        subprocess.run(["ip", "link", "set", name, "address", mac, "mtu", "9000", "up"], check=True)
    subprocess.run(["ip", "link", "set", "lo", "up"], check=True)
    path = Path(directory) / "deployment.json"
    path.write_text(json.dumps(deployment))
    return path


def tester_config(peer):
    """Only <get> facts choose the tester's carrier and endpoint geometry."""
    data = client.document(peer)
    u, m = "o-ran-uplane-conf:", "o-ran-module-cap:"
    cap = data[m + "module-capability"]
    band, = client.each(cap, m + "band-capabilities")
    plane = data[u + "user-plane-configuration"]
    types = {int(e[u + "id"]): e for e in client.each(plane, u + "endpoint-types")}
    structure = int(client.each(types[0], u + "supported-frame-structures")[0])
    # CONF v17 3.2.1.1.1: static uncompressed 16-bit is the UC default.
    iq = next(f for f in client.each(cap[m + "ru-capabilities"][m + "format-of-iq-sample"],
                                   m + "compression-method-supported")
              if f[m + "compression-method"] == "NO_COMPRESSION" and
                 f[m + "iq-bitwidth"] == "16" and f[m + "compression-type"] == "STATIC")
    scs = 15 << (structure & 15)
    # Global raster inversion solely to express the advertised center as the
    # gNB client's input. No local file is consulted for any running fact.
    center = int(band[m + "min-supported-frequency-dl"])
    arfcn = 600000 + (center - 3_000_000_000) // 15000
    tx = client.each(plane, u + "static-low-level-tx-endpoints")
    rx = client.each(plane, u + "static-low-level-rx-endpoints")
    ul = [e for e in rx if u + "prach-group" not in e]
    prach = [e for e in rx if u + "prach-group" in e]
    return {"cell_cfg": {"band": int(band[m + "band-number"]), "dl_arfcn": arfcn,
        "common_scs": scs, "channel_bandwidth_MHz": int(band[m + "min-carrier-bandwidth-dl"]) // 1_000_000,
        "nof_antennas_dl": len(tx), "nof_antennas_ul": len(ul), "prach": {}},
        "ru_ofh": {"enable_dl_static_compr_hdr": True, "enable_ul_static_compr_hdr": True,
            **{f"compr_method_{kind}": "none" for kind in ("dl", "ul", "prach")},
            **{f"compr_bitwidth_{kind}": int(iq[m + "iq-bitwidth"]) for kind in ("dl", "ul", "prach")},
            "cells": [{"du_mac_addr": client.mac_of("ofh-du"), "vlan_tag_cp": 5, "vlan_tag_up": 5,
                "mtu": 9000, "dl_port_id": list(range(len(tx))), "ul_port_id": list(range(len(ul))),
                "prach_port_id": list(range(len(ul), len(ul) + len(prach))),
                "cplane_prach_fft_len": 1 << (int(client.each(types[1], u + "supported-frame-structures")[0]) >> 4)}]}}


def running(peer):
    return client.from_xml(peer.get_config("running").data_ele)[1]


def provision(peer):
    data = oc.running_config(client.document(peer), tester_config(peer), oc.DEFAULT_TRANSPORT)
    oc.edit(peer, data)
    return data


def wait_state(peer, state, active=None, availability=None):
    u = "o-ran-uplane-conf:"
    deadline = time.monotonic() + 20
    while time.monotonic() < deadline:
        plane = client.document(peer)[u + "user-plane-configuration"]
        entries = [c for direction in ("tx", "rx") for c in client.each(plane, u + direction + "-array-carriers")]
        assert all((c[u + "active"], c[u + "state"]) != ("ACTIVE", "DISABLED") for c in entries), entries
        if len(entries) == 2 and all(c[u + "state"] == state and
                (active is None or c[u + "active"] == active) and
                (availability is None or client.each(c, u + "availability-status") == availability) for c in entries):
            return entries
        time.sleep(0.05)
    raise AssertionError("carriers did not become " + state)


def wait_sync(peer, expected, timeout=120):
    deadline = time.monotonic() + timeout
    while time.monotonic() < deadline:
        sync = client.document(peer)["o-ran-sync:sync"]
        if sync["o-ran-sync:sync-status"]["o-ran-sync:sync-state"] == expected:
            return sync
        time.sleep(0.1)
    raise AssertionError(f"sync did not become {expected}: {sync}")


def states(peer, expected):
    u = client.NS["o-ran-uplane-conf"]
    seen = []
    deadline = time.monotonic() + 20
    while len(seen) < len(expected) and time.monotonic() < deadline:
        notification = peer.take_notification(timeout=1)
        if notification:
            root = etree.fromstring(notification.notification_xml.encode())
            for kind in ("tx", "rx"):
                for c in root.findall(f"{{{u}}}{kind}-array-carriers-state-change/{{{u}}}{kind}-array-carriers"):
                    entry = (kind, c.findtext(f"{{{u}}}state"))
                    if len(expected[0]) == 3:
                        entry += (c.findtext(f"{{{u}}}availability-status"),)
                    seen.append(entry)
    assert seen == expected, seen
    return seen


def daemon_pid(peer):
    children = Path(f"/proc/{peer.server_process.pid}/task/{peer.server_process.pid}/children").read_text().split()
    return next((int(pid) for pid in children if b"--activation" in Path(f"/proc/{pid}/cmdline").read_bytes().split(b"\0")), None)


def kill_datapath(peer):
    os.kill(daemon_pid(peer), signal.SIGTERM)
    wait_state(peer, "DISABLED", "INACTIVE", ["FAILED"])
    return states(peer, [("tx", "DISABLED", "FAILED"), ("rx", "DISABLED", "FAILED")])


def sleep_carriers(peer, names):
    # SLEEP keeps READY, so observe the shipped daemon's reload acknowledgement.
    log = peer.state / "daemon.log"
    before = log.read_text().count("ru_daemon: activation reloaded")
    pid = daemon_pid(peer)
    oc.set_active(peer, names, "SLEEP")
    deadline = time.monotonic() + 20
    while log.read_text().count("ru_daemon: activation reloaded") == before:
        assert time.monotonic() < deadline, "sleep admission was not applied"
        time.sleep(0.05)
    assert daemon_pid(peer) == pid, "SLEEP restarted the datapath"
    plane = client.document(peer)["o-ran-uplane-conf:user-plane-configuration"]
    for direction, selected in names.items():
        for c in client.each(plane, "o-ran-uplane-conf:" + direction + "-array-carriers"):
            if c["o-ran-uplane-conf:name"] in selected:
                assert (c["o-ran-uplane-conf:active"], c["o-ran-uplane-conf:state"]) == ("SLEEP", "READY")


def lifecycle(peer):
    wait_sync(peer, "LOCKED")
    u = "o-ran-uplane-conf:"
    before = running(peer)
    assert not client.each(before.get(u + "user-plane-configuration", {}), u + "low-level-tx-endpoints")
    peer.create_subscription()
    # CONF v17 3.1.10.1 step 3 / MP 9.4: check the notification when its
    # implementing module is advertised (YANG 1.0 hello capability).
    change_supported = any(parse_qs(urlsplit(cap).query).get("module") == ["ietf-netconf-notifications"]
                           for cap in peer.server_capabilities)
    provision(peer)
    changes = []
    if change_supported:
        ns = "urn:ietf:params:xml:ns:yang:ietf-netconf-notifications"
        deadline = time.monotonic() + 20
        while not changes and time.monotonic() < deadline:
            notification = peer.take_notification(timeout=1)
            if notification:
                change = etree.fromstring(notification.notification_xml.encode()).find(f"{{{ns}}}netconf-config-change")
                if change is not None and change.findtext(f"{{{ns}}}datastore") == "running":
                    assert change.findtext(f"{{{ns}}}changed-by/{{{ns}}}session-id") == str(peer.session_id)
                    assert change.findtext(f"{{{ns}}}changed-by/{{{ns}}}username") == "oranuser"
                    changes = [{"target": edit.findtext(f"{{{ns}}}target"),
                                "operation": edit.findtext(f"{{{ns}}}operation")}
                               for edit in change.findall(f"{{{ns}}}edit")
                               if "user-plane-configuration" in edit.findtext(f"{{{ns}}}target", "")]
        assert changes, "advertised datastore-change notifications omitted endpoint configuration"
    oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "ACTIVE")
    wait_state(peer, "READY")
    transitions = states(peer, [("tx", "BUSY"), ("rx", "BUSY"), ("tx", "READY"), ("rx", "READY")])
    activation = json.loads((peer.state / "activation.json").read_text())
    assert len(activation["endpoints"]) == 6
    assert activation["du_mac"] == client.mac_of("ofh-du") and activation["mtu"] == 9000
    assert activation["vlan"] == 5 and activation["n_ta_offset_tc"] == 25600
    # Inspect the real child of the app, not a mock/process-name search.
    children = Path(f"/proc/{peer.server_process.pid}/task/{peer.server_process.pid}/children").read_text().split()
    commands = [Path(f"/proc/{pid}/cmdline").read_bytes().split(b"\0") for pid in children]
    assert any(b"--activation" in command and str(peer.state / "activation.json").encode() in command for command in commands)
    pid = daemon_pid(peer)
    names = {"tx": ["tx-array"], "rx": ["rx-array"]}
    sleep_carriers(peer, names)
    assert not any(e["active"] for e in json.loads((peer.state / "activation.json").read_text())["endpoints"].values())
    oc.set_active(peer, names, "ACTIVE")
    wait_state(peer, "READY", "ACTIVE")
    transitions += states(peer, [("tx", "BUSY"), ("rx", "BUSY"), ("tx", "READY"), ("rx", "READY")])
    assert daemon_pid(peer) == pid, "SLEEP wakeup restarted the datapath"
    transitions += kill_datapath(peer)
    oc.set_active(peer, names, "ACTIVE")
    wait_state(peer, "READY", "ACTIVE", [""])
    transitions += states(peer, [("tx", "BUSY", ""), ("rx", "BUSY", ""), ("tx", "READY", None), ("rx", "READY", None)])
    sleep_carriers(peer, names)
    oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "INACTIVE")
    wait_state(peer, "DISABLED")
    transitions += states(peer, [("tx", "DISABLED"), ("rx", "DISABLED")])
    assert not (peer.state / "activation.json").exists()
    return {"datastore_change_supported": change_supported, "netconf_config_change": changes,
            "beyond_CONF": "Carrier activation, SLEEP without restart, datapath exit with INACTIVE/DISABLED/FAILED, retry and teardown.",
            "transitions": transitions, "activation": activation, "daemon_commands": [[arg.decode() for arg in c] for c in commands]}


def duplicate_eaxc(peer):
    provision(peer)
    before = running(peer)
    u = "o-ran-uplane-conf:"
    try:
        oc.edit(peer, {u + "user-plane-configuration": {u + "low-level-tx-endpoints": [
            {u + "name": "tx1", u + "e-axcid": {u + "eaxc-id": 0}}]}})
    except RPCError as error:
        assert error.tag == "invalid-value" and "duplicate eaxc-id 0 across low-level-tx-endpoints" in str(error), error
        evidence = {"error-tag": error.tag, "error-message": error.message}
    else:
        raise AssertionError("duplicate eAxC accepted")
    assert running(peer) == before, "rejected edit changed running"
    return {**evidence, "running_unchanged": True,
            "beyond_CONF": "Precise invalid-value tag and atomic rollback of running."}


def provision_accounts(peer, sudo="mplaneuser0", password="12345678"):
    names = {group: sudo if group == "sudo" else group.replace("-", "") + "user"
             for group in ru_mplane.GROUPS}
    u = "o-ran-usermgmt:"
    oc.edit(peer, {u + "users": {u + "user": [{u + "name": name, u + "account-type": "PASSWORD",
        u + "password": password, u + "enabled": True} for name in names.values()]}})
    oc.edit(peer, {"nacm:nacm": {"nacm:groups": {"nacm:group": [
        {"nacm:name": group, "nacm:user-name": [name]} for group, name in names.items()]}}})
    users = password_hidden(peer)
    assert set(names.values()) <= {user[u + "name"] for user in users}
    groups = client.document(peer, ("xpath", ({"a": client.NS["nacm"]}, "/a:nacm/a:groups")))
    memberships = {g["nacm:name"]: client.each(g, "nacm:user-name")
                   for g in client.each(groups["nacm:nacm"]["nacm:groups"], "nacm:group")}
    assert all(name in memberships[group] for group, name in names.items()) and "carrier" not in memberships
    return {"accounts": names, "groups": memberships, "users": users,
            "multi_operator": False, "carrier": "not applicable: SHARED-ORU-MULTI-OPERATOR is not enabled"}


def password_hidden(peer):
    u = "o-ran-usermgmt:"
    reply = peer.get(filter=("xpath", ({"u": client.NS["o-ran-usermgmt"]}, "/u:*//.")),
                     with_defaults="report-all")
    assert not reply.data_ele.findall(".//{" + client.NS["o-ran-usermgmt"] + "}password")
    data = client.from_xml(reply.data_ele)[1] or {}
    return client.each(data.get(u + "users", {}), u + "user")


def call_home(peer, name, password):
    return client.call_home("127.0.0.1", peer.call_home_port, name, password)


def hierarchical(peer):
    evidence = provision_accounts(peer, "oranuser2", "o-ran-password")
    peer.close_session()
    with call_home(peer, "oranuser2", "o-ran-password") as replacement:
        assert replacement.session_id and replacement.server_capabilities
        evidence["reconnected_user"] = "oranuser2"
        evidence["call_home_session_id"] = replacement.session_id
    return evidence


def active_alarms(peer):
    ns = client.NS["o-ran-fm"]
    reply = peer.get(filter=("subtree", '<active-alarm-list xmlns="'+ns+'"/>'))
    return [dict((etree.QName(child).localname, child.text) for child in row if not len(child))
            for row in reply.data_ele.findall('.//{'+ns+'}active-alarms')]


def alarm_event(peer, number, cleared, timeout=10):
    ns = client.NS["o-ran-fm"]
    deadline = time.monotonic()+timeout
    while time.monotonic()<deadline:
        notice = peer.take_notification(timeout=.2)
        if notice is None: continue
        row = notice.notification_ele.find('{'+ns+'}alarm-notif')
        if row is not None and int(row.findtext('{'+ns+'}fault-id'))==number:
            assert row.findtext('{'+ns+'}is-cleared')==str(cleared).lower(), etree.tostring(row)
            assert row.findtext('{'+ns+'}event-time')
            return row
    raise AssertionError(('missing alarm', number, cleared))


def fault_splane(peer, gm):
    wait_sync(peer, "LOCKED")
    assert 17 not in {int(a['fault-id']) for a in active_alarms(peer)}
    peer.create_subscription()
    gm.send_signal(signal.SIGSTOP)  # Only this emulator's owned PTP server.
    try:
        alarm_event(peer, 17, False)
        raised = active_alarms(peer)
        assert any(int(a['fault-id'])==17 and a['is-cleared']=='false' for a in raised), raised
        validation = strict_get(peer)
        assert validation['valid'], validation
    finally:
        gm.send_signal(signal.SIGCONT)
    alarm_event(peer, 17, True)
    wait_sync(peer, "LOCKED")
    assert 17 not in {int(a['fault-id']) for a in active_alarms(peer)}
    return {'fault-id':17, 'raised-list':raised, 'valid':validation['valid'], 'cleared':True}


def fault_no_splane(peer):
    # CONF permits a maintenance/debug trigger. Terminate only this emulator's
    # owned radio child: the existing process-exit detector raises vendor 1000.
    wait_sync(peer, "LOCKED")
    provision(peer)
    peer.create_subscription()
    with client.session("127.0.0.1",peer.ssh_port,"oranuser",password="o-ran-password") as observer:
        observer.create_subscription()
        names = {'tx':['tx-array'],'rx':['rx-array']}
        oc.set_active(peer,names,'ACTIVE')
        wait_state(peer,'READY')
        assert 1000 not in {int(a['fault-id']) for a in active_alarms(peer)}
        kill_datapath(peer)
        alarm_event(observer,1000,False)
        alarm_event(observer,1000,False)
        raised=active_alarms(peer)
        assert len([a for a in raised if int(a['fault-id'])==1000])==2, raised
        oc.set_active(peer,names,'ACTIVE')
        wait_state(peer,'READY')
        alarm_event(observer,1000,True)
        alarm_event(observer,1000,True)
        assert 1000 not in {int(a['fault-id']) for a in active_alarms(peer)}
    return {'fault-id':1000, 'raised-list':raised, 'cleared':True}


def denied(function):
    try:
        function()
    except RPCError as error:
        assert all((e.tag, e.type, e.severity) == ("access-denied", "protocol", "error")
                   for e in getattr(error, "errors", [error])), error
        return {"error-tag": error.tag, "error-type": error.type, "error-severity": error.severity}
    raise AssertionError("unauthorized operation succeeded")


def no_read(peer):
    # Exercise an actually populated module even when CONF's FM is not served.
    assert not len(peer.get(filter=("xpath", ({"u": client.NS["o-ran-uplane-conf"]}, "/u:*"))).data_ele)
    if not any(name == "o-ran-fm" and etree.QName(entry).localname == "module"
               for (name, _), entry in library(peer).items()):
        return {"applicable": False, "reason": "o-ran-fm is not served",
                "beyond_CONF": "SWM read of populated o-ran-uplane-conf returns empty data without an error"}
    assert not len(peer.get(filter=("xpath", ({"f": "urn:o-ran:fm:1.0"}, "/f:*//.")), with_defaults="report-all").data_ele)
    return {"fm_read": "empty data, no error"}


def restricted_rpc(peer, module, operation, data):
    served = any(name == module and etree.QName(entry).localname == "module"
                 for (name, _), entry in library(peer).items())
    if not served:
        return {"applicable": False, "reason": module + " is not served; its RPC is not emulated"}
    namespace = next(entry.findtext("{" + YL + "}namespace") for (name, _), entry in library(peer).items() if name == module)
    rpc = etree.Element("{" + namespace + "}" + operation.split(":")[-1])
    for leaf, value in data.items():
        etree.SubElement(rpc, "{" + namespace + "}" + leaf).text = str(value)
    return denied(lambda: peer.dispatch(rpc))


def change_password(peer):
    results = {}
    peer.close_session()
    for group in ("nms", "fm-pm", "swm"):
        name = group.replace("-", "") + "user"
        with call_home(peer, name, "12345678") as user:
            rpc = etree.fromstring(ET.tostring(client.to_xml("o-ran-usermgmt:chg-password", {
                "o-ran-usermgmt:currentPassword": "12345678", "o-ran-usermgmt:newPassword": "23456789",
                "o-ran-usermgmt:newPasswordConfirm": "23456789"})))
            reply = user.dispatch(rpc)
            assert reply._root.findtext("{urn:o-ran:user-mgmt:1.0}status") == "Successful", reply.xml
        with call_home(peer, name, "23456789") as changed:
            assert changed.session_id and changed.server_capabilities
            results[group] = {"user": name, "status": "Successful", "call_home_session_id": changed.session_id}
    return {"changes": results, "carrier": "not applicable: no multi-operator feature"}


def access_cases(run, deployment, daemon):
    def connected(function):
        with client.local_session(deployment, RU / "ru_config.json", daemon) as peer:
            return function(peer)
    run("3.1.8.1", "Sudo on Hybrid M-plane Architecture (positive case)", lambda: connected(provision_accounts))
    run("3.1.8.6", "Sudo on Hierarchical M-plane architecture (positive case)", lambda: connected(hierarchical))
    with client.local_session(deployment, RU / "ru_config.json", daemon) as peer:
        provision_accounts(peer)
        def as_group(group, function):
            name = "mplaneuser0" if group == "sudo" else group.replace("-", "") + "user"
            with client.session("127.0.0.1", peer.ssh_port, name, "12345678") as user:
                return function(user)
        run("3.1.8.2", "Access Control Sudo (negative case)",
            lambda: as_group("sudo", lambda user: {"users": password_hidden(user)}))
        run("3.1.8.3", "Access Control NMS (negative case)", lambda: as_group("nms", lambda user: denied(lambda:
            oc.edit(user, {"o-ran-usermgmt:users": {"o-ran-usermgmt:user": [{"o-ran-usermgmt:name": "mplaneuser",
                "o-ran-usermgmt:password": "12345678", "o-ran-usermgmt:enabled": True}]}}))))
        data = oc.running_config(client.document(peer), tester_config(peer), oc.DEFAULT_TRANSPORT)
        run("3.1.8.4", "Access Control FM-PM (negative case)", lambda: as_group("fm-pm", lambda user: denied(lambda:
            oc.edit(user, {"o-ran-elements:processing-elements": data["o-ran-elements:processing-elements"]}))))
        run("3.1.8.5", "Access Control SWM (negative case)", lambda: as_group("swm", no_read))
        run("3.1.8.7", "Access Control SMO (negative case)", lambda: as_group("smo", lambda user: restricted_rpc(user,
            "o-ran-supervision", "sup:supervision-watchdog-reset", {"supervision-notification-interval": 60, "guard-timer-overhead": 10})))
        run("3.1.8.8", "Access Control Hybrid-ODU (negative case)", lambda: as_group("hybrid-odu", lambda user: restricted_rpc(user,
            "o-ran-file-management", "files:retrieve-file-list", {"logical-path": "O-RAN/log/"})))
        run("3.1.8.10", "Access Control change own password", lambda: change_password(peer))


def synchronization(peer, gm):
    """CONF 3.3.2 without SyncE, plus MP 15.3.3 notifications/carrier gating."""
    s = "o-ran-sync:"
    oc.edit(peer, {s + "sync": {s + "ptp-status": {s + "reporting-period": 0}}})
    for config in ({s + "ptp-profile": "G_8275_2"},
                   {s + "g-8275-1-config": {s + "delay-asymmetry": 1}}):
        before = running(peer)
        try:
            oc.edit(peer, {s + "sync": {s + "ptp-config": config}})
        except RPCError as error:
            assert error.tag == "invalid-value" and error.path, error
        else:
            raise AssertionError("unsupported PTP configuration accepted")
        assert running(peer) == before
    with client.session("127.0.0.1", peer.ssh_port, "oranuser", password="o-ran-password") as observer:
        for subscriber in (peer, observer):
            subscriber.create_subscription()
        locked = wait_sync(peer, "LOCKED")
        ptp = locked[s + "ptp-status"]
        assert ptp[s + "lock-state"] == "LOCKED"
        assert client.each(ptp, s + "sources")[0][s + "state"] == "PARENT"
        validation = strict_get(peer)
        assert validation["valid"], validation
        provision(peer)
        names = {"tx": ["tx-array"], "rx": ["rx-array"]}
        oc.set_active(peer, names, "ACTIVE")
        wait_state(peer, "READY", "ACTIVE")
        gm.send_signal(signal.SIGSTOP)  # Stop all GM traffic; only this owned child.
        try:
            wait_sync(peer, "HOLDOVER", 10)
            wait_state(peer, "READY", "ACTIVE")
            wait_sync(peer, "FREERUN", 10)
            wait_state(peer, "DISABLED", "INACTIVE", ["DEPENDENCY"])
            assert daemon_pid(peer) is None
            before = running(peer)
            try:
                oc.set_active(peer, names, "ACTIVE")
            except RPCError as error:
                assert error.tag == "resource-denied" and "array-carriers" in error.path, error
                refusal = {"error-tag": error.tag, "error-path": error.path}
            else:
                raise AssertionError("FREERUN permitted activation")
            assert running(peer) == before
            # Real running edits reach a restarted ptp4l, including the new
            # domain used by its pmc monitor. Restore while GM traffic is absent.
            for domain, delay, address in ((25, -20, "NONFORWARDABLE"), (24, 0, "FORWARDABLE")):
                oc.edit(peer, {s + "sync": {s + "ptp-config": {
                    s + "domain-number": domain, s + "delay-asymmetry": delay,
                    s + "g-8275-1-config": {s + "multicast-mac-address": address}}}})
                deadline = time.monotonic() + 10
                while f"domainNumber {domain}\n" not in (peer.state / "ptp4l.cfg").read_text():
                    assert time.monotonic() < deadline, "running PTP edit did not reach ptp4l"
                    time.sleep(0.1)
                rendered = (peer.state / "ptp4l.cfg").read_text()
                assert f"delayAsymmetry {delay}\n" in rendered
                assert ("01:80:C2:00:00:0E" if domain == 25 else "01:1B:19:00:00:00") in rendered
        finally:
            gm.send_signal(signal.SIGCONT)
        wait_sync(peer, "LOCKED")
        wait_state(peer, "DISABLED", "INACTIVE", [""])
        assert daemon_pid(peer) is None, "recovery autonomously activated carriers"
        evidence = []
        for subscriber in (peer, observer):
            events = []
            while True:
                notification = subscriber.take_notification(timeout=0.5)
                if notification is None:
                    break
                root = etree.fromstring(notification.notification_xml.encode())
                for name, leaf in (("synchronization-state-change", "sync-state"), ("ptp-state-change", "ptp-state")):
                    value = root.findtext(f"{{{client.NS['o-ran-sync']}}}{name}/{{{client.NS['o-ran-sync']}}}{leaf}")
                    if value is not None:
                        events.append((name, value))
                ns = client.NS["o-ran-uplane-conf"]
                for direction in ("tx", "rx"):
                    for c in root.findall(f"{{{ns}}}{direction}-array-carriers-state-change/{{{ns}}}{direction}-array-carriers"):
                        events.append((direction, c.findtext(f"{{{ns}}}state"), c.findtext(f"{{{ns}}}availability-status")))
            assert [value[1] for value in events if value[0] == "synchronization-state-change"] == [
                "LOCKED", "HOLDOVER", "FREERUN", "LOCKED"], events
            for event in (("ptp-state-change", "UNLOCKED"), ("ptp-state-change", "LOCKED")):
                assert event in events, events
            for direction in ("tx", "rx"):
                # State and availability may change in separate notifications.
                assert any(event[:2] == (direction, "DISABLED") for event in events), events
                assert any(event[0] == direction and event[2] == "DEPENDENCY" for event in events), events
            evidence.append(events)
        return {"transitions_for_both_subscribers": evidence, "activation_refusal": refusal,
                "recovery": "LOCKED; carriers stay INACTIVE/DISABLED", "holdover_seconds": 2,
                "scope": "Software timestamps and shared host time; functional state only. CONF 3.3.3 TAE requires RF measurement."}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--daemon", type=Path, required=True)
    args = parser.parse_args()
    verdicts = []
    def run(case, title, function):
        try:
            evidence = function()
            passed = evidence.get("valid", True)
        except Exception as error:
            passed, evidence = False, {"error": str(error)}
        verdict = dict(case=case, title=title, **{"pass": passed if evidence.get("applicable", True) else None}, evidence=evidence)
        verdicts.append(verdict)
        print(json.dumps(verdict), flush=True)
    with tempfile.TemporaryDirectory() as directory:
        deployment = emulator(directory)
        def connected(function, holdover=0):
            with client.local_session(deployment, RU / "ru_config.json", args.daemon, holdover_seconds=holdover) as peer:
                return function(peer)
        run("3.1.1.1", "Transport and Handshake in IPv4/SSH Environment (positive case)", lambda: connected(startup))
        run("3.1.1.2", "Transport and Handshake in IPv4/SSH Environment (negative case)", lambda: negative(deployment, args.daemon))
        run("3.1.2.1", "Subscription to NETCONF event stream", lambda: connected(event_stream))
        run("3.1.3.1", "M-plane supervision (positive case)", lambda: connected(supervision_positive))
        run("3.1.3.2", "M-plane supervision (negative case)", lambda: connected(supervision_negative))
        run("3.1.4.1", "Retrieval without Filter Applied", lambda: connected(strict_get))
        run("3.1.4.2", "Retrieval with filter applied", lambda: connected(filters))
        with grandmaster(directory) as gm:
            run("3.1.5.1S", "Alarm notification with S-plane", lambda: connected(lambda peer: fault_splane(peer, gm)))
            run("3.1.5.1NS", "Alarm notification via emulator maintenance trigger", lambda: connected(fault_no_splane))
            run("3.1.5.2", "Retrieval of active alarm list", lambda: connected(lambda peer: fault_splane(peer, gm)))
            run("3.1.10.1", "O-RU Configurability Test (positive case)", lambda: connected(lifecycle))
            run("3.3.2", "Functional test of O-RU using ITU-T G.8275.1 Profile", lambda: connected(lambda peer: synchronization(peer, gm), 2))
        run("3.1.10.2", "O-RU Configurability Test (negative case)", lambda: connected(duplicate_eaxc))
        access_cases(run, deployment, args.daemon)
    if args.output:
        args.output.write_text("".join(json.dumps(verdict) + "\n" for verdict in verdicts))
    return int(any(verdict["pass"] is False for verdict in verdicts))


if __name__ == "__main__":
    raise SystemExit(main())
