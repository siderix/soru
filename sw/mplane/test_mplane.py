#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Real NETCONF transactions, persistence and carrier lifecycle in a veth namespace."""
import copy
import json
import os
import subprocess
import sys
import tempfile
import time
import xml.etree.ElementTree as ET
from pathlib import Path
from unittest.mock import MagicMock, patch

from ncclient.operations.rpc import RPCError
from lxml import etree
import client as nc
import conformance as conf
from conformance import oc

RU = Path(__file__).resolve().parent.parent / "ru"
U = "o-ran-uplane-conf:"
P = "o-ran-elements:"
I = "if:"


def replace_startup_radio(peer, copied):
    # NETCONF cannot read credentials back, and edit-config cannot target startup.
    # Exercise the app's startup structural callbacks through a local sysrepo
    # fixture; full inline NETCONF copies now correctly encounter NACM first.
    env = dict(os.environ)
    try:
        os.environ.update(SYSREPO_REPOSITORY_PATH=str(peer.state / "sysrepo"),
            SYSREPO_SHM_PREFIX="oru_" + conf.ru_mplane.hashlib.sha256(str(peer.state).encode()).hexdigest()[:24])
        with conf.ru_mplane.sysrepo.SysrepoConnection() as connection, connection.start_session("startup") as startup:
            roots = [copy.deepcopy(root) for root in copied if etree.QName(root).namespace in
                     {nc.NS[p] for p in ("hw", "if", "o-ran-elements", "o-ran-uplane-conf", "o-ran-delay")}]
            for root in roots:
                root.set(f"{{{nc.BASE}}}operation", "replace")
            with startup.get_ly_ctx() as ctx:
                tree = ctx.parse_data_mem("".join(etree.tostring(root, encoding="unicode") for root in roots),
                                          "xml", strict=True, parse_only=True)
                try:
                    startup.edit_batch_ly(tree)
                    startup.apply_changes()
                finally:
                    tree.free()
    finally:
        os.environ.clear()
        os.environ.update(env)


def reject(peer, data, message, tag="invalid-value", delete=False, datastore="running"):
    before = conf.running(peer)
    try:
        if datastore == "startup":
            copied = peer.get_config("running").data_ele
            copied.tag = f"{{{nc.BASE}}}config"
            for root, value in data.items():
                for listing, entries in value.items():
                    for element in copied.xpath(root + "/" + listing, namespaces=nc.NS):
                        if any(all(element.findtext(k, namespaces=nc.NS) == v for k, v in entry.items()) for entry in entries):
                            element.getparent().remove(element)
            replace_startup_radio(peer, copied)
        else:
            root = nc.to_xml("nc:config", data)
            if delete:
                root[0][0].set(f"{{{nc.BASE}}}operation", "delete")
            peer.edit_config(target=datastore, config=ET.tostring(root, encoding="unicode"))
    except (RPCError, conf.ru_mplane.sysrepo.SysrepoError) as error:
        if isinstance(error, RPCError):
            assert all(e.tag == tag for e in getattr(error, "errors", [error])), error
        assert message in str(error), error
    else:
        raise AssertionError("invalid edit was accepted: " + message)
    assert conf.running(peer) == before


def condition_decisions(directory):
    """Persistent owners use the production controller API; no app test RPC."""
    app = MagicMock()
    app.platform = None
    app.deployment = {"network_interface": "ofh-ru"}
    def refuse(session, tag, message, path):
        raise ValueError(tag, message, path)
    app.refuse.side_effect = refuse
    controller = conf.ru_mplane.CarrierController(app, Path(directory), None, None, None)
    tx, rx = ("tx", "tx-array"), ("rx", "rx-array")
    config = {conf.ru_mplane.U: {f"{d}-array-carriers": [{"name": n, "active": "INACTIVE"}] for d, n in (tx, rx)}}
    active = copy.deepcopy(config)
    for c in conf.ru_mplane.carriers(active).values():
        c["active"] = "ACTIVE"
    # Isolate datastore I/O: only the persistent-condition decision is in scope
    # here; sync-2 exercises this same entry point through its FREERUN flow.
    with patch.object(controller, "deactivate") as deactivate:
        controller.set_condition("sync lost", "DEPENDENCY")
        controller.configure(config)
        controller.set_condition("amplifier", "FAILED", {tx})
        assert controller.availability(tx) == ["DEPENDENCY", "FAILED"]
        assert controller.availability(rx) == ["DEPENDENCY"]
        for expected in ("DEPENDENCY", "FAILED"):
            try:
                controller.validate(None, active)
            except ValueError as error:
                tag, message, path = error.args
                assert tag == "resource-denied" and expected in message
                assert path == "/o-ran-uplane-conf:user-plane-configuration/tx-array-carriers[name='tx-array']"
            else:
                raise AssertionError("a persistent condition permitted activation")
            controller.set_condition("sync lost")
        assert controller.availability(rx) == [None]
        controller.set_condition("amplifier")
        controller.validate(None, active)
        assert controller.availability(tx) == [None]
        assert all(c["active"] == "INACTIVE" for c in conf.ru_mplane.carriers(controller.config).values())
        assert deactivate.call_count == 2 and controller.child is None
    print("OK: persistent FAILED/DEPENDENCY, carrier error path, owner clearing, and no autonomous activation")


def checks(deployment, daemon, directory):
    persistent = Path(directory) / "persistent"
    with nc.local_session(deployment, RU / "ru_config.json", daemon, persistent) as peer:
        conf.wait_sync(peer, "LOCKED")
        data = nc.document(peer)
        hardware = data["hw:hardware"]
        names = {e["hw:name"]: e for e in nc.each(hardware, "hw:component")}
        for name in ("DAC_A", "DAC_B", "ADC_A", "ADC_B"):
            assert names[name]["hw:class"].endswith("O-RU-ANTENNA-CONNECTOR")
            assert names[name]["o-ran-hw:connector-label"] == name.replace("_", "")
        m = "o-ran-module-cap:"
        cap = data[m + "module-capability"]
        band, = nc.each(cap, m + "band-capabilities")
        assert int(band[m + "max-num-component-carriers"]) == int(band[m + "max-num-carriers-dl"]) + int(band[m + "max-num-carriers-ul"])
        streams = cap[m + "ru-capabilities"]
        assert streams[m + "carrier-activation-error-path-supported"] == "true"
        assert int(streams[m + "number-of-spatial-streams"]) == int(streams[m + "number-of-spatial-streams-dl"]) + int(streams[m + "number-of-spatial-streams-ul"])
        plane = data[U + "user-plane-configuration"]
        for direction, count in (("tx", 2), ("rx", 2)):
            arrays = nc.each(plane, U + direction + "-arrays")
            assert len(arrays) == count
            for array in arrays:
                assert array[U + "number-of-rows"] == array[U + "number-of-columns"] == array[U + "number-of-array-layers"] == "1"
                assert nc.each(array, U + "polarisations")
                if direction == "tx":
                    assert U + "max-gain" in array
        assert all(U + "max-remasks-per-section-id" not in entry for entry in nc.each(plane, U + "endpoint-types"))
        assert not nc.each(conf.running(peer).get(U + "user-plane-configuration", {}), U + "low-level-tx-endpoints")
        configured = conf.running(peer)
        physical, = nc.each(configured[I + "interfaces"], I + "interface")
        port = physical[I + "name"]
        maximum = int(nc.each(data[I + "interfaces"], I + "interface")[0]["o-ran-int:maximum-ethernet-payload-size"])
        assert maximum == min(9000, json.loads(subprocess.check_output([str(daemon), "--capabilities", "--config", str(RU / "ru_config.json"),
                                                             "--deployment", str(deployment)], text=True))["max_ethernet_payload"])
        assert set(physical) == {I + "name", I + "type", "o-ran-int:port-reference"}, physical
        assert physical["o-ran-int:port-reference"] == {"o-ran-int:port-name": port, "o-ran-int:port-number": "0"}
        assert not configured.get(P + "processing-elements", {}).get(P + "ru-elements")
        assert "o-ran-delay:adaptive-delay-configuration" not in configured.get("o-ran-delay:delay-management", {})
        for datastore in ("running", "startup"):
            for root, listing, name in (("hw:hardware", "hw:component", "DAC_A"),
                                        (I + "interfaces", I + "interface", port)):
                prefix = listing.split(":")[0] + ":"
                reject(peer, {root: {listing: [{prefix + "name": name}]}},
                       "system-created", "operation-not-supported", delete=True, datastore=datastore)
        for root, listing, name, leaf, value in (
                ("hw:hardware", "hw:component", "DAC_A", "hw:parent", "DAC_B"),
                ("hw:hardware", "hw:component", "DAC_A", "hw:class", "ianahw:module"),
                ("hw:hardware", "hw:component", "DAC_A", "hw:alias", "renamed"),
                (I + "interfaces", I + "interface", port, I + "type", "ianaift:softwareLoopback"),
                (I + "interfaces", I + "interface", port, I + "description", "operator text"),
                (I + "interfaces", I + "interface", port, I + "enabled", False)):
            prefix = listing.split(":")[0] + ":"
            reject(peer, {root: {listing: [{prefix + "name": name, leaf: value}]}},
                   leaf.split(":")[1], "operation-not-supported")
        original = oc.running_config(nc.document(peer), conf.tester_config(peer), oc.DEFAULT_TRANSPORT)
        asleep = copy.deepcopy(original)
        asleep[U + "user-plane-configuration"][U + "tx-array-carriers"][0][U + "active"] = "SLEEP"
        reject(peer, asleep, "SLEEP requires an ACTIVE/READY carrier")
        oc.edit(peer, original)
        reject(peer, {I + "interfaces": {I + "interface": [{I + "name": port,
               "o-ran-int:l2-mtu": maximum + 15}]}}, "payload exceeds maximum-ethernet-payload-size")
        for mtu in (maximum + 14, 64):
            oc.edit(peer, {I + "interfaces": {I + "interface": [{I + "name": port, "o-ran-int:l2-mtu": mtu}]}})
        # The datapath's reported minimum, not YANG's 64, bounds an activation.
        reject(peer, {U + "user-plane-configuration": {U + "tx-array-carriers": [{
            U + "name": "tx-array", U + "active": "ACTIVE"}]}}, "l2-mtu must be at least")
        oc.edit(peer, original)
        changed = copy.deepcopy(original)
        changed[U + "user-plane-configuration"][U + "low-level-rx-endpoints"][0][U + "e-axcid"].update({
            U + "o-du-port-bitmask": 0xf000, U + "band-sector-bitmask": 0x0f00})
        reject(peer, changed, "single eAxC_ID format")
        reject(peer, {U + "user-plane-configuration": {U + "rx-array-carriers": [{
            U + "name": "rx-array", U + "n-ta-offset": 65536}]}}, "n-ta-offset exceeds 65535 Tc")
        oc.edit(peer, {U + "user-plane-configuration": {U + "rx-array-carriers": [{
            U + "name": "rx-array", U + "n-ta-offset": 12345}]}})
        assert nc.each(conf.running(peer)[U + "user-plane-configuration"], U + "rx-array-carriers")[0][U + "n-ta-offset"] == "12345"
        oc.edit(peer, original)
        incomplete = nc.to_xml("nc:config", {U + "user-plane-configuration": {
            U + "low-level-rx-links": [{U + "name": "prach1"}]}})
        incomplete[0][0].set(f"{{{nc.BASE}}}operation", "delete")
        peer.edit_config(target="running", config=ET.tostring(incomplete, encoding="unicode"))
        reject(peer, {U + "user-plane-configuration": {U + "tx-array-carriers": [{
            U + "name": "tx-array", U + "active": "ACTIVE"}]}}, "activation requires all static endpoints")
        oc.edit(peer, original)
        reject(peer, {U + "user-plane-configuration": {U + "low-level-rx-endpoints": [{
            U + "name": "prach0", U + "e-axcid": {U + "eaxc-id": 0}}]}},
               "duplicate eaxc-id 0 across low-level-rx-endpoints")
        reject(peer, {"o-ran-delay:delay-management": {"o-ran-delay:adaptive-delay-configuration": {
            "o-ran-delay:transport-delay": {"o-ran-delay:t12-min": 21000}}}}, "t12 minimum delay exceeds its maximum")
        cases = [
            ("compression", "compression-method", "BLOCK_SCALING", "capability list"),
            ("compression", "iq-bitwidth", 10, "capability list"),
            ("compression", "compression-method", "BLOCK_FLOATING_POINT", "capability list"),
            (None, "frame-structure", 0, "frame-structure must equal"),
            (None, "cp-length", 90, "cp-length must equal"),
            (None, "offset-to-absolute-frequency-center", 1, "offset-to-absolute-frequency-center must equal"),
            (None, "name", "absent", "not a static low-level-tx-endpoint"),
            ("e-axcid", "eaxc-id", 1, "duplicate eaxc-id 1 across low-level-tx-endpoints")]
        for parent, leaf, value, message in cases:
            changed = copy.deepcopy(original)
            endpoint = changed[U + "user-plane-configuration"][U + "low-level-tx-endpoints"][0]
            target = endpoint[U + parent] if parent else endpoint
            target[U + leaf] = value
            reject(peer, changed, message)
        changed = copy.deepcopy(original)
        changed[U + "user-plane-configuration"][U + "low-level-tx-endpoints"][0][U + "number-of-prb-per-scs"][0][U + "number-of-prb"] = 50
        reject(peer, changed, "number-of-prb-per-scs must equal")
        for direction in ("tx", "rx"):
            for leaf, value, message, tag in (
                    ("center-of-channel-bandwidth", 1, "center-of-channel-bandwidth must equal", "invalid-value"),
                    ("channel-bandwidth", 1000000, "channel-bandwidth must equal", "invalid-value"),
                    ("active", "SLEEP", "SLEEP requires an ACTIVE/READY carrier", "invalid-value")):
                changed = copy.deepcopy(original)
                changed[U + "user-plane-configuration"][U + direction + "-array-carriers"][0][U + leaf] = value
                reject(peer, changed, message, tag)
        changed = copy.deepcopy(original)
        changed[P + "processing-elements"][P + "ru-elements"].append({
            **changed[P + "processing-elements"][P + "ru-elements"][0], P + "name": "second"})
        reject(peer, changed, "maximum-number-of-transport-flows is 1", "resource-denied")
        # Wrong RU MAC is rejected by the model's leafref or the app, atomically.
        changed = copy.deepcopy(original)
        changed[P + "processing-elements"][P + "ru-elements"][0][P + "transport-flow"][P + "eth-flow"][P + "ru-mac-address"] = "02:ff:ff:ff:ff:ff"
        before = conf.running(peer)
        try:
            oc.edit(peer, changed)
        except RPCError as error:
            assert "ru-mac-address" in error.path
        else:
            raise AssertionError("wrong RU MAC accepted")
        assert conf.running(peer) == before
        # A consistent YANG leafref to a wrong VLAN MAC must also be rejected
        # by the app's deployment boundary, not just by schema validation.
        changed[I + "interfaces"][I + "interface"][1]["o-ran-int:mac-address"] = "02:ff:ff:ff:ff:ff"
        reject(peer, changed, "port_mac")
        for prefix in ("tx", "rx"):
            endpoints = original[U + "user-plane-configuration"][U + f"low-level-{prefix}-endpoints"]
            for endpoint in endpoints:
                endpoint[U + "e-axcid"].update({
                    U + "o-du-port-bitmask": 0xf000, U + "band-sector-bitmask": 0x0f00,
                    U + "ccid-bitmask": 0x00f0, U + "ru-port-bitmask": 0x000f})
            endpoints[0][U + "e-axcid"][U + "eaxc-id"] = 0x1234
        original[U + "user-plane-configuration"][U + "rx-array-carriers"][0][U + "n-ta-offset"] = 65535
        oc.edit(peer, original)
        peer.create_subscription()
        # Freeze only the affected linked carrier: RX may be edited while
        # TX is ACTIVE, but a shared PE remains frozen by TX.
        oc.set_active(peer, {"tx": ["tx-array"]}, "ACTIVE")
        conf.states(peer, [("tx", "BUSY"), ("tx", "READY")])
        pid = conf.daemon_pid(peer)
        oc.edit(peer, {U + "user-plane-configuration": {U + "low-level-rx-endpoints": [{
            U + "name": "rx1", U + "e-axcid": {U + "eaxc-id": 33}}]}})
        assert json.loads((peer.state / "activation.json").read_text())["endpoints"]["rx1"]["eaxc"] == 1
        reject(peer, {U + "user-plane-configuration": {U + "low-level-tx-endpoints": [{
            U + "name": "tx1", U + "e-axcid": {U + "eaxc-id": 33}}]}}, "ACTIVE carrier", "resource-denied")
        oc.set_active(peer, {"rx": ["rx-array"]}, "ACTIVE")
        conf.states(peer, [("tx", "BUSY"), ("rx", "BUSY"), ("tx", "READY"), ("rx", "READY")])
        assert conf.daemon_pid(peer) != pid, "changed inactive RX chain did not restart the datapath"
        assert json.loads((peer.state / "activation.json").read_text())["endpoints"]["rx1"]["eaxc"] == 33
        oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "INACTIVE")
        conf.states(peer, [("tx", "DISABLED"), ("rx", "DISABLED")])
        oc.edit(peer, original)
        oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "ACTIVE")
        conf.wait_state(peer, "READY")
        conf.states(peer, [("tx", "BUSY"), ("rx", "BUSY"), ("tx", "READY"), ("rx", "READY")])
        activation = json.loads((peer.state / "activation.json").read_text())
        assert activation["n_ta_offset_tc"] == 65535
        assert activation["endpoints"]["tx0"]["eaxc"] == activation["endpoints"]["rx0"]["eaxc"] == 0x1234
        flow = copy.deepcopy(original[P + "processing-elements"][P + "ru-elements"][0][P + "transport-flow"])
        flow[P + "eth-flow"][P + "o-du-mac-address"] = "02:00:00:00:00:03"
        for root, subtree, leaf, value in (
                (U + "user-plane-configuration", U + "low-level-tx-endpoints", U + "cp-length", 90),
                (U + "user-plane-configuration", U + "tx-array-carriers", U + "gain", "1.0"),
                (P + "processing-elements", P + "ru-elements", P + "transport-flow", flow)):
            changed = copy.deepcopy(original)
            changed[root][subtree][0][leaf] = value
            reject(peer, changed, "ACTIVE carrier", "resource-denied")
        # Startup gets structural validation without live freezes/removal waits.
        copied = peer.get_config("running").data_ele
        copied.tag = f"{{{nc.BASE}}}config"
        copied.find(".//u:low-level-tx-endpoints[u:name='tx1']/u:e-axcid/u:eaxc-id",
                    {"u": nc.NS["o-ran-uplane-conf"]}).text = "34"
        replace_startup_radio(peer, copied)
        # Empty active carriers and their processing elements in startup, then
        # restore both atomically: validation must see both modules' pending changes.
        for name, root in (("o-ran-uplane-conf", "user-plane-configuration"), ("o-ran-elements", "processing-elements")):
            copied.find(f'{{{nc.NS[name]}}}{root}').clear()
        replace_startup_radio(peer, copied)
        peer.copy_config(source="running", target="startup")
        conf.wait_state(peer, "READY", "ACTIVE")

        pid = conf.daemon_pid(peer)
        conf.sleep_carriers(peer, {"tx": ["tx-array"]})
        endpoints = json.loads((peer.state / "activation.json").read_text())["endpoints"]
        assert all(e["active"] == (not name.startswith("tx")) for name, e in endpoints.items())
        reject(peer, {U + "user-plane-configuration": {U + "tx-array-carriers": [{
            U + "name": "tx-array", U + "gain": "1.0"}]}}, "SLEEP carrier", "resource-denied")
        oc.set_active(peer, {"tx": ["tx-array"]}, "ACTIVE")
        conf.states(peer, [("tx", "BUSY"), ("tx", "READY")])
        conf.sleep_carriers(peer, {"rx": ["rx-array"]})
        oc.set_active(peer, {"rx": ["rx-array"]}, "INACTIVE")
        conf.states(peer, [("rx", "DISABLED")])
        oc.set_active(peer, {"rx": ["rx-array"]}, "ACTIVE")
        conf.states(peer, [("rx", "BUSY"), ("rx", "READY")])
        assert conf.daemon_pid(peer) == pid, "pure carrier transitions restarted the datapath"
        conf.kill_datapath(peer)
        oc.edit(peer, {"o-ran-delay:delay-management": {"o-ran-delay:adaptive-delay-configuration": {
            "o-ran-delay:transport-delay": {"o-ran-delay:t12-max": 21000}}}})
        time.sleep(0.3)
        assert not (peer.state / "activation.json").exists(), "an unrelated edit restarted a failed carrier"
        for direction in ("tx", "rx"):
            carrier, = nc.each(conf.running(peer)[U + "user-plane-configuration"], U + direction + "-array-carriers")
            assert carrier[U + "active"] == "INACTIVE"
        oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "INACTIVE")
        conf.wait_state(peer, "DISABLED", "INACTIVE", ["FAILED"])  # sysrepo suppresses this no-op write
        peer.copy_config(source="running", target="startup")
        saved = conf.running(peer)
    # Simulate an older platform's system-created startup inventory offline.
    # The next app start must refresh it without losing the client's radio data.
    env = dict(os.environ)
    try:
        os.environ.update(SYSREPO_REPOSITORY_PATH=str(persistent / "sysrepo"),
            SYSREPO_SHM_PREFIX="oru_" + conf.ru_mplane.hashlib.sha256(str(persistent).encode()).hexdigest()[:24])
        with conf.ru_mplane.sysrepo.SysrepoConnection() as connection, connection.start_session("startup") as startup:
            startup.set_item("/ietf-hardware:hardware/component[name='DAC_A']/parent", "DAC_B")
            startup.set_item("/ietf-hardware:hardware/component[name='retired']/class", "o-ran-hardware:O-RU-ANTENNA-CONNECTOR")
            for direction, active in (("tx", "ACTIVE"), ("rx", "SLEEP")):
                startup.set_item(f"/o-ran-uplane-conf:user-plane-configuration/{direction}-array-carriers[name='{direction}-array']/active", active)
            startup.apply_changes()
    finally:
        os.environ.clear()
        os.environ.update(env)
    (persistent / "activation.json").write_text("stale activation from an interrupted app")
    with nc.local_session(deployment, RU / "ru_config.json", daemon, persistent) as peer:
        conf.wait_sync(peer, "LOCKED")
        assert conf.running(peer)[U + "user-plane-configuration"] == saved[U + "user-plane-configuration"]
        inventory = {e['hw:name']: e for e in nc.each(conf.running(peer)['hw:hardware'], 'hw:component')}
        assert "retired" not in inventory and inventory["DAC_A"]["hw:parent"] == "oru"
        assert not (peer.state / "activation.json").exists()
        conf.wait_state(peer, "DISABLED", "INACTIVE", [""])
        startup_plane = nc.from_xml(peer.get_config("startup").data_ele)[1][U + "user-plane-configuration"]
        assert all(c[U + "active"] == "INACTIVE" for d in ("tx", "rx") for c in nc.each(startup_plane, U + d + "-array-carriers"))
        # A real AF_PACKET startup failure must disable, clean up and leave
        # INACTIVE/FAILED; it must never report false readiness.
        peer.create_subscription()
        subprocess.run(["ip", "link", "set", port, "name", "absent-ru"], check=True)
        try:
            oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "ACTIVE")
            reject(peer, {U + "user-plane-configuration": {U + "tx-array-carriers": [{
                U + "name": "tx-array", U + "active": "SLEEP"}]}}, "SLEEP requires an ACTIVE/READY carrier")
            conf.wait_state(peer, "DISABLED", "INACTIVE", ["FAILED"])
            conf.states(peer, [("tx", "BUSY", None), ("rx", "BUSY", None),
                               ("tx", "DISABLED", "FAILED"), ("rx", "DISABLED", "FAILED")])
            assert not (peer.state / "activation.json").exists()
            oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "INACTIVE")
        finally:
            subprocess.run(["ip", "link", "set", "absent-ru", "name", port], check=True)
        oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "ACTIVE")
        conf.wait_state(peer, "READY", "ACTIVE", [""])
        conf.states(peer, [("tx", "BUSY", ""), ("rx", "BUSY", ""), ("tx", "READY", None), ("rx", "READY", None)])
        peer.copy_config(source="running", target="startup")
    with nc.local_session(deployment, RU / "ru_config.json", daemon, persistent) as peer:
        conf.wait_sync(peer, "LOCKED")
        conf.wait_state(peer, "DISABLED", "INACTIVE", [""])
        assert not (peer.state / "activation.json").exists()
        oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "ACTIVE")
        conf.wait_state(peer, "READY")
        activation = json.loads((peer.state / "activation.json").read_text())
        assert activation["endpoints"]["rx0"]["eaxc"] == 0x1234
        gnb = conf.tester_config(peer)
        gnb["ru_ofh"]["cells"][0]["dl_port_id"][0] = 42
        oc.configure(peer, gnb, oc.DEFAULT_TRANSPORT)
        assert json.loads((peer.state / "activation.json").read_text())["endpoints"]["tx0"]["eaxc"] == 42
        oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "INACTIVE")
        # Removal either follows teardown or is refused until the notification
        # leafrefs can safely disappear. The app must remain available.
        remove = f'<config xmlns="{nc.BASE}"><user-plane-configuration xmlns="{nc.NS["o-ran-uplane-conf"]}" xmlns:nc="{nc.BASE}" nc:operation="remove"/></config>'
        deadline = time.monotonic() + 20
        while True:
            try:
                peer.edit_config(target="running", config=remove)
                break
            except RPCError as error:
                assert error.tag == "resource-denied" and "DISABLED notification" in str(error), error
                assert time.monotonic() < deadline, "carrier teardown did not finish"
                time.sleep(0.05)
        assert U + "user-plane-configuration" not in conf.running(peer)
    print("OK: capabilities, validation, full eAxC layout, daemon exit, and reset-persistent startup")


def account_checks(deployment, daemon, directory):
    from ncclient.transport.errors import AuthenticationError
    state = Path(directory) / "accounts"
    u = "o-ran-usermgmt:"
    def account(name, **leaves):
        return {u + "users": {u + "user": [{u + "name": name, **{u + k: v for k, v in leaves.items()}}]}}
    def authentication_refused(peer, name, password):
        try:
            with nc.session("127.0.0.1", peer.ssh_port, name, password):
                raise AssertionError("disabled account or old credential authenticated")
        except AuthenticationError:
            pass
    def change(peer, current, new, confirm, status):
        reply = peer.dispatch(etree.fromstring(ET.tostring(nc.to_xml(u + "chg-password", {
            u + "currentPassword": current, u + "newPassword": new, u + "newPasswordConfirm": confirm}))))
        assert reply._root.findtext("{" + nc.NS["o-ran-usermgmt"] + "}status") == status, reply.xml
        assert reply._root.findtext("{" + nc.NS["o-ran-usermgmt"] + "}status-message")
    with nc.local_session(deployment, RU / "ru_config.json", daemon, state) as peer:
        provisioned = conf.provision_accounts(peer)
        # Only the session that commits a new enabled sudo member arms retirement.
        with nc.session("127.0.0.1", peer.ssh_port, "oranuser", "o-ran-password") as unrelated:
            oc.edit(unrelated, account("nmsuser", enabled=False))
            oc.edit(unrelated, account("nmsuser", enabled=True))
        time.sleep(0.2)
        assert next(e for e in conf.password_hidden(peer) if e[u + "name"] == "oranuser")[u + "enabled"] == "true"
        reject(peer, account("nopassword", enabled=True), "requires a password")
        reject(peer, account("root", password="12345678", enabled=True), "root is reserved")
        reject(peer, account("certuser", **{"account-type": "CERTIFICATE", "enabled": True}), "only PASSWORD", "operation-not-supported")
        for datastore in ("running", "candidate"):
            for content in ({"nacm:enable-nacm": False}, {"nacm:read-default": "permit"},
                            {"nacm:write-default": "permit"}, {"nacm:exec-default": "permit"},
                            {"nacm:enable-external-groups": True},
                            {"nacm:rule-list": [{"nacm:name": "client-policy", "nacm:group": ["sudo"]}]}):
                conf.denied(lambda: peer.edit_config(target=datastore,
                    config=ET.tostring(nc.to_xml("nc:config", {"nacm:nacm": content}), encoding="unicode")))
            delete = nc.to_xml("nc:config", {"nacm:nacm": {"nacm:rule-list": [{"nacm:name": "mp-protected"}]}})
            delete[0][0].set(f"{{{nc.BASE}}}operation", "delete")
            conf.denied(lambda: peer.edit_config(target=datastore, config=ET.tostring(delete, encoding="unicode")))
        conf.denied(lambda: oc.edit(peer, {"nacm:nacm": {"nacm:rule-list": [{"nacm:name": "mp-sudo",
            "nacm:rule": [{"nacm:name": "ietf-keystore-data", "nacm:action": "deny"}]}]}}))
        conf.denied(lambda: peer.edit_config(target="running", config=f'<config xmlns="{nc.BASE}"><nacm xmlns="{nc.NS["nacm"]}" xmlns:nc="{nc.BASE}" nc:operation="delete"/></config>'))
        for group, name in provisioned["accounts"].items():
            with nc.session("127.0.0.1", peer.ssh_port, name, "12345678") as user:
                conf.password_hidden(user)
                for datastore in ("running", "startup"):
                    xml = user.get_config(datastore, filter=("xpath", ({"u": nc.NS["o-ran-usermgmt"]}, "/u:users/u:user/u:password"))).data_ele
                    assert not len(xml)
        with nc.session("127.0.0.1", peer.ssh_port, "nmsuser", "12345678") as user:
            change(user, "wrongpwd", "23456789", "23456789", "Failed")
            change(user, "12345678", "23456789", "34567890", "Failed")
            change(user, "12345678", "23456789", "23456789", "Successful")
        authentication_refused(peer, "nmsuser", "12345678")
        oc.edit(peer, {"nacm:nacm": {"nacm:groups": {"nacm:group": [
            {"nacm:name": "fm-pm", "nacm:user-name": ["nmsuser"]}]}}})
        # MP 9.1.7: R on carrier data does not grant notification delivery.
        with nc.session("127.0.0.1", peer.ssh_port, "fmpmuser", "12345678") as fm, \
                nc.session("127.0.0.1", peer.ssh_port, "nmsuser", "23456789") as nms:
            notification = '<tx-array-carriers-state-change xmlns="' + nc.NS["o-ran-uplane-conf"] + '"/>'
            # ncclient's filtered helper uses the base NETCONF namespace;
            # the pinned notification schema requires its own namespace here.
            ns = "urn:ietf:params:xml:ns:netconf:notification:1.0"
            subscribe = etree.Element("{" + ns + "}create-subscription")
            etree.SubElement(subscribe, "{" + ns + "}filter", type="subtree").append(etree.fromstring(notification))
            fm.dispatch(subscribe)
            nms.dispatch(copy.deepcopy(subscribe))
            conf.provision(peer)
            conf.wait_sync(peer, "LOCKED")
            oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "ACTIVE")
            conf.wait_state(peer, "READY")
            assert nms.take_notification(timeout=5) is not None
            assert fm.take_notification(timeout=1) is None
            oc.set_active(peer, {"tx": ["tx-array"], "rx": ["rx-array"]}, "INACTIVE")
            conf.wait_state(peer, "DISABLED")
        oc.edit(peer, account("nmsuser", enabled=False))
        authentication_refused(peer, "nmsuser", "23456789")
        oc.edit(peer, account("nmsuser", enabled=True))
        with nc.session("127.0.0.1", peer.ssh_port, "mplaneuser0", "12345678") as admin:
            assert next(e for e in conf.password_hidden(admin) if e[u + "name"] == "oranuser")[u + "enabled"] == "true"
            peer.close_session()
            deadline = time.monotonic() + 10
            while next(e for e in conf.password_hidden(admin) if e[u + "name"] == "oranuser")[u + "enabled"] != "false":
                assert time.monotonic() < deadline, "default account was not disabled after close-session"
                time.sleep(0.05)
            authentication_refused(peer, "oranuser", "o-ran-password")
            reject(admin, account("oranuser", enabled=True), "re-enabled", "access-denied")
            saved = nc.from_xml(admin.get_config("running").data_ele)[1]
    with nc.local_session(deployment, RU / "ru_config.json", daemon, state,
                          username="mplaneuser0", password="12345678") as peer:
        restored = nc.from_xml(peer.get_config("running").data_ele)[1]
        for root in (u + "users", "nacm:nacm"):
            assert restored[root] == saved[root]
        authentication_refused(peer, "oranuser", "o-ran-password")
        authentication_refused(peer, "nmsuser", "12345678")
        with nc.session("127.0.0.1", peer.ssh_port, "nmsuser", "23456789") as user:
            conf.password_hidden(user)
            assert not len(user.get(filter=("xpath", ({"s": "urn:ietf:params:xml:ns:yang:ietf-netconf-server"}, "/s:*"))).data_ele)
    print("OK: account/NACM persistence, immutable rules, own-password changes, notification X, and default-account retirement")


def bandwidth_checks(deployment, daemon, directory):
    """Exercise the real NETCONF stack against an explicit selectable-radio backend."""
    release = Path(directory) / "selectable"
    release.mkdir()
    widths = {20: 51, 40: 106, 100: 273}
    main = json.loads((RU / "ru_config_100mhz.json").read_text())
    base = json.loads(Path(deployment).read_text())
    default = release / "carrier.json"
    default.write_text(json.dumps(dict(main, selectable_bandwidths_mhz=list(widths))))
    profile_table = []
    delays = {}
    for width, prbs in widths.items():
        config = copy.deepcopy(main)
        config["carrier"].update(channel_bandwidth_mhz=width, n_rb=prbs)
        contract = release / f"profile-{width}.json"
        contract.write_text(json.dumps(config))
        window = copy.deepcopy(base)
        window["windows_us"]["t2a_min_up"] += {20: 4, 40: 8, 100: 0}[width]
        delays[width] = window["windows_us"]["t2a_min_up"] * 1000
        settings = release / f"deployment-{width}.json"
        settings.write_text(json.dumps(window))
        (release / f"hardware-{settings.name}").write_text(json.dumps(dict(window, datapath="hardware")))
        profile_table.append({"config": contract.name, "deployment": settings.name,
                              "channel_bandwidth_mhz": width, "n_rb": prbs})

    limits = json.loads(subprocess.check_output([str(daemon), "--capabilities",
        "--config", str(RU / "ru_config.json"), "--deployment", str(deployment)], text=True))
    assert "bandwidth_profiles" not in limits, "legacy datapath advertised selectable hardware"
    hardware = json.loads((RU / "test/oru_hardware.json").read_text())
    carrier = main["carrier"]
    hardware.update(phy_hz=carrier["sample_rate_hz"], scs_khz=carrier["scs_khz"],
        center_freq_hz=carrier["center_freq_hz"], bandwidth_profiles=profile_table)
    (release / "oru_hardware.json").write_text(json.dumps(hardware))
    (release / "daemon.path").write_text(str(daemon))
    backend = release / "profile-backend"
    backend.write_text(f"#!{sys.executable}\n" + """import json
from pathlib import Path
import signal
import subprocess
import sys

def arg(name):
    return Path(sys.argv[sys.argv.index(name) + 1])

root = Path(__file__).parent
config = arg("--config")
width = json.loads(config.read_text())["carrier"]["channel_bandwidth_mhz"]
command = [(root / "daemon.path").read_text(), "--config", str(config),
    "--deployment", str(root / f"hardware-deployment-{width}.json"),
    "--hardware", str(root / "oru_hardware.json")]

if "--capabilities" in sys.argv:
    subprocess.run([*command, "--capabilities"], check=True)
    raise SystemExit(0)

# Keep RF hardware disconnected in the NETCONF test. The real daemon owns
# all read-only validation of the files emitted by the M-plane.
def commit(*_):
    activation = arg("--activation")
    assert arg("--deployment") == root / f"deployment-{width}.json"
    subprocess.run([*command, "--activation", str(activation), "--check-config"], check=True)
    with (root / "commits.txt").open("a") as log:
        print(width, file=log)
    if (root / f"fail-{width}").exists():
        raise SystemExit(1)
    print("ru_daemon: profile ready", flush=True)

commit()
signal.signal(signal.SIGHUP, commit)
while True:
    signal.pause()
""")
    backend.chmod(0o700)
    state = release / "state"
    assembly = U + "user-plane-configuration"
    names = {"tx": ["tx-array"], "rx": ["rx-array"]}
    activation = state / "activation.json"
    commits = release / "commits.txt"
    with nc.local_session(deployment, default, backend, state) as peer:
        conf.wait_sync(peer, "LOCKED")
        data = nc.document(peer)
        module = "o-ran-module-cap:"
        band, = nc.each(data[module + "module-capability"], module + "band-capabilities")
        for direction in ("dl", "ul"):
            assert int(band[module + f"min-carrier-bandwidth-{direction}"]) == 20_000_000
            assert int(band[module + f"max-carrier-bandwidth-{direction}"]) == 100_000_000
        delay = "o-ran-delay:"
        rows = nc.each(data[delay + "delay-management"], delay + "bandwidth-scs-delay-state")
        assert {int(row[delay + "bandwidth"]) // 1000:
                    (int(row[delay + "subcarrier-spacing"]),
                     int(row[delay + "ru-delay-profile"][delay + "t2a-min-up"])) for row in rows
                } == {width: (30_000, ns) for width, ns in delays.items()}
        endpoints = nc.each(data[assembly], U + "endpoint-types")
        assert all(nc.each(e, U + "supported-frame-structures") == ["193"]
                   and int(e[U + "max-prb-per-symbol"]) == 273 for e in endpoints)

        def edit_for(width):
            gnb = {"cell_cfg": {"band": carrier["band"], "dl_arfcn": carrier["dl_arfcn"],
                "common_scs": 30, "channel_bandwidth_MHz": width, "prach": {},
                "nof_antennas_dl": 2, "nof_antennas_ul": 2},
                "ru_ofh": {"enable_dl_static_compr_hdr": False, "enable_ul_static_compr_hdr": False,
                    **{f"compr_method_{kind}": "bfp" for kind in ("dl", "ul", "prach")},
                    **{f"compr_bitwidth_{kind}": 9 for kind in ("dl", "ul", "prach")},
                    "cells": [{"du_mac_addr": nc.mac_of("ofh-du"), "vlan_tag_cp": 5, "vlan_tag_up": 5,
                        "mtu": 1500, "dl_port_id": [0, 1], "ul_port_id": [0, 1], "prach_port_id": [2, 3],
                        "cplane_prach_fft_len": 4096}]}}
            assert oc.delay_profile(data, gnb["cell_cfg"])["t2a_min_up"] == delays[width]
            return oc.running_config(data, gnb, oc.DEFAULT_TRANSPORT)

        mixed = edit_for(40)
        mixed[assembly][U + "rx-array-carriers"][0][U + "channel-bandwidth"] = 20_000_000
        reject(peer, mixed, "TX and RX carriers must use the same channel-bandwidth")
        invalid = edit_for(40)
        for direction in names:
            invalid[assembly][U + f"{direction}-array-carriers"][0][U + "channel-bandwidth"] = 60_000_000
        reject(peer, invalid, "channel-bandwidth 60000000 is unavailable")
        wrong_prbs = edit_for(40)
        wrong_prbs[assembly][U + "low-level-tx-endpoints"][0][U + "number-of-prb-per-scs"][0][U + "number-of-prb"] = 51
        reject(peer, wrong_prbs, "number-of-prb-per-scs must equal KHZ_30 / 106")

        def start(width):
            oc.set_active(peer, names, "ACTIVE")
            conf.wait_state(peer, "READY", "ACTIVE")
            assert json.loads(activation.read_text())["channel_bandwidth_mhz"] == width

        def stop():
            oc.set_active(peer, names, "INACTIVE")
            conf.wait_state(peer, "DISABLED", "INACTIVE")
            assert not activation.exists()

        oc.edit(peer, edit_for(40))
        assert not activation.exists() and not commits.exists()
        start(40)
        reject(peer, edit_for(100), "bandwidth change requires all carriers inactive", "resource-denied")
        assert commits.read_text().split() == ["40"]
        stop()
        oc.edit(peer, edit_for(20))
        assert not activation.exists()
        start(20)
        stop()
        oc.edit(peer, edit_for(100))
        failed = release / "fail-100"
        failed.touch()
        oc.set_active(peer, names, "ACTIVE")
        conf.wait_state(peer, "DISABLED", "INACTIVE", ["FAILED"])
        assert not activation.exists()
        failed.unlink()
        start(100)
        stop()
        assert commits.read_text().split() == ["40", "20", "100", "100"]
    with nc.local_session(deployment, default, backend, state) as peer:
        conf.wait_state(peer, "DISABLED", "INACTIVE")
        for direction in names:
            carrier, = nc.each(conf.running(peer)[assembly], U + f"{direction}-array-carriers")
            assert int(carrier[U + "channel-bandwidth"]) == 100_000_000
        assert not activation.exists() and commits.read_text().split() == ["40", "20", "100", "100"]
    print("OK: selectable bandwidth capability, safe NETCONF transitions, failure cleanup and persistence")


def main():
    daemon = Path(sys.argv[1]).resolve()
    with tempfile.TemporaryDirectory() as directory:
        condition_decisions(directory)
        deployment = conf.emulator(directory)
        with conf.grandmaster(directory):
            checks(deployment, daemon, directory)
            account_checks(deployment, daemon, directory)
            bandwidth_checks(deployment, daemon, directory)
        config = json.loads((RU / "ru_config.json").read_text())
        config["compression"]["bitwidth"] = 12
        path = Path(directory) / "carrier.json"
        path.write_text(json.dumps(config))
        with nc.local_session(deployment, path, daemon) as peer:
            m = "o-ran-module-cap:"
            iq = nc.document(peer)[m + "module-capability"][m + "ru-capabilities"][m + "format-of-iq-sample"]
            formats = nc.each(iq, m + "compression-method-supported")
            assert {(f[m + "compression-method"], int(f[m + "iq-bitwidth"]), f[m + "compression-type"])
                    for f in formats} == {(method, width, mode)
                    for method, widths in (("NO_COMPRESSION", (16,)), ("BLOCK_FLOATING_POINT", (9, 12, 14)))
                    for width in widths for mode in ("STATIC", "DYNAMIC")}
        hardware = json.loads(Path(deployment).read_text())
        hardware["datapath"] = "hardware"
        Path(deployment).write_text(json.dumps(hardware))
        description = RU / "test/oru_hardware.json"
        limits = json.loads(subprocess.check_output([str(daemon), "--capabilities", "--config", str(RU / "ru_config.json"),
                                                    "--deployment", str(deployment), "--hardware", str(description)], text=True))
        assert limits["compression"] == [{"method": "bfp", "bitwidth": 9, "static": False}]
        # The hardware port's payload bound is its bitstream description's, not a deployment setting.
        assert limits["max_ethernet_payload"] == json.loads(description.read_text())["network"]["max_ethernet_payload"]
        print("OK: software and hardware capability authorities are independent")


if __name__ == "__main__":
    main()
