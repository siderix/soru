#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""The running datastore configures the O-RU; files describe its capabilities."""
import argparse
import copy
import faulthandler
from contextlib import ExitStack
from dataclasses import dataclass
from datetime import datetime, timezone
import hashlib
import json
import os
import platform
import queue
import signal
import subprocess
import sys
import tempfile
import threading
import time
import xml.etree.ElementTree as ET
from pathlib import Path

from cffi import FFI
import libyang
import sysrepo
from sysrepo.subscription import Subscription
from _sysrepo import ffi as srffi, lib as srlib

sys.path.insert(0, str(Path(__file__).resolve().parent))
from client import to_xml
from performance import ReceiveWindows, ROOT as PM, MODULE as PM_MODULE
from fault_management import AlarmList, MODULE as FM_MODULE
from file_management import Files, RPCS as FILE_RPCS
from software_management import SoftwareManager, MODULE as SWM_MODULE, ROOT as SWM_ROOT, RPCS as SWM_RPCS
from access_control import Accounts, GROUPS, USERS, check_carrier_sro_ownership, groups as access_groups, ssh_users
_SW = Path(__file__).resolve().parent.parent
_RU = _SW / "ru" if (_SW / "ru").is_dir() else _SW
sys.path[:0] = [str(p) for p in (_SW / "du", _SW / "deploy", _SW / "deploy/host_radio", _RU, _SW) if p.is_dir()]
from oru_hardware import load_board, connectors as connector_names
from oru_board import Platform
from oran_config import bandwidth_profiles, operating_arfcn, operating_spectrum, require_rf_channel, ru_delay_profile
import oru_network
from oru_sync import PTP_FIFO_PRIORITY, ACCEPTED_CLOCK_CLASSES, LOCAL_PORT_NUMBER, SyncAuthority, accepted_classes, tai_utc_offset, validate_config as validate_sync

YANG = Path(__file__).resolve().parent / "yang"
PRIVATE_YANG = YANG.parent / "private-yang"
PREFIX = Path(sys.prefix).parent
MANUFACTURER, PRODUCT_CODE, CHASSIS = "Siderix", "siderix-nr-oru", "oru"
MULTI_OPERATOR = "SHARED-ORU-MULTI-OPERATOR"
FEATURES = {"o-ran-delay-management": ["ADAPTIVE-RU-PROFILE"],
            "o-ran-wg4-features": ["SUPERVISION-WITH-SESSION-ID"]}


def configured_features(multi_operator=False):
    module = "o-ran-wg4-features"
    return {**FEATURES, module: FEATURES[module] + [MULTI_OPERATOR]} if multi_operator else FEATURES
# MP v22 4.3 / Annex E Table E-2: the stack supplies these schemas (never our
# vendor directory) at no older revision than the table requires.
STACK_MODULES = json.loads((Path(__file__).resolve().parent / "stack.json").read_text())["schemas"]
OPER_STATUS = {"lowerlayerdown": "lower-layer-down", "notpresent": "not-present"}
TRANSPORT_DELAY = ("t12-min", "t12-max", "t34-min", "t34-max")
RUNTIME_MODULES = ("ietf-hardware", "ietf-interfaces", "o-ran-processing-element", "o-ran-uplane-conf", "o-ran-delay-management",
                   "o-ran-usermgmt", "ietf-netconf-acm", "o-ran-sync", PM_MODULE)
H = "ietf-hardware:hardware"
U = "o-ran-uplane-conf:user-plane-configuration"
P = "o-ran-processing-element:processing-elements"
I = "ietf-interfaces:interfaces"
D = "o-ran-delay-management:delay-management"
S = "o-ran-sync:sync"


def load(path, fmt):
    content = json.loads(Path(path).read_text())
    assert content["format"] == fmt, f"{path} is not {fmt}"
    return content


@dataclass(frozen=True)
class RadioProfile:
    config_path: Path
    deployment_path: Path
    config: dict
    deployment: dict
    limits: dict

    @property
    def bandwidth(self):
        return self.config["carrier"]["channel_bandwidth_mhz"] * 1_000_000

    def center(self, data):
        c = self.config["carrier"]
        centers = {int(row["center-of-channel-bandwidth"]) for row in carriers(data).values()}
        if len(centers) > 1:
            raise ValueError("TX and RX carriers must use the same center-of-channel-bandwidth")
        center = next(iter(centers), c["center_freq_hz"])
        operating_arfcn(c, center, self.limits.get("rf_passband_hz"))
        return center


def radio_profiles(default, release, capabilities):
    declared = default.limits.get("bandwidth_profiles")
    if declared is None:
        return {default.bandwidth: default}
    expected = bandwidth_profiles(default.config)
    assert isinstance(declared, list) and len(declared) == len(expected) > 1
    release = release.resolve()
    catalog = default.config_path.resolve().parent

    def declared_file(root, name):
        path = (root / name).resolve()
        assert not Path(name).is_absolute() and path.is_relative_to(root) and path.is_file(), name
        return path

    profiles = {}
    platform_settings = ("board", "datapath", "network_interface", "port_mac", "fronthaul_fec")
    for entry in declared:
        assert set(entry) == {"config", "deployment"}
        config_path = declared_file(catalog, entry["config"])
        deployment_path = declared_file(release, entry["deployment"])
        config = load(config_path, "siderix-nr-carrier-v1")
        deployment = load(deployment_path, "siderix-nr-ru-deployment-v5")
        assert config == expected[config["carrier"]["channel_bandwidth_mhz"]]
        assert all(deployment[k] == default.deployment[k] for k in platform_settings)
        if entry["deployment"] == "ru_deployment.json":
            # A common deployment follows the service's explicit choice after
            # checking the declared file for the same physical platform.
            deployment_path, deployment = default.deployment_path, default.deployment
        limits = capabilities(config_path, deployment_path)
        assert limits["bandwidth_profiles"] == declared
        assert limits.get("rf_passband_hz") == default.limits.get("rf_passband_hz")
        profile = RadioProfile(config_path, deployment_path, config, deployment, limits)
        assert profile.bandwidth not in profiles
        profiles[profile.bandwidth] = profile
    selected = profiles[default.bandwidth]
    assert all(selected.deployment[k] == default.deployment[k] for k in ("windows_us", "endpoints"))
    return dict(sorted(profiles.items()))


def describe_radio(config_path, deployment_path, daemon, release):
    config_path, deployment_path = config_path.resolve(), deployment_path.resolve()
    config = load(config_path, "siderix-nr-carrier-v1")
    deployment = load(deployment_path, "siderix-nr-ru-deployment-v5")
    if config_path.parent != release:
        physical = load(release / "carrier.json", "siderix-nr-carrier-v1")
        carrier = config["carrier"]
        expected = dict(physical, carrier=dict(physical["carrier"], band=carrier["band"]))
        assert config == expected, "Operating carrier catalog differs from the physical image"
        if carrier["band"] != physical["carrier"]["band"]:
            for variant in (physical["carrier"], carrier):
                require_rf_channel(variant["band"], variant["dl_arfcn"], variant["scs_khz"],
                                   variant["channel_bandwidth_mhz"], require_known=True)
    hardware = (["--hardware", str(release / "oru_hardware.json")]
                if deployment["datapath"] == "hardware" else [])

    def capabilities(config_path, deployment_path):
        return json.loads(subprocess.check_output([str(daemon), "--config", str(config_path),
            "--deployment", str(deployment_path), "--capabilities", *hardware], text=True))

    default = RadioProfile(config_path, deployment_path, config, deployment, capabilities(config_path, deployment_path))
    return default, radio_profiles(default, release, capabilities)


def _device_tree(name):
    path = Path("/proc/device-tree") / name
    return path.read_bytes().rstrip(b"\0").decode() if path.exists() else None


def kernel_port(interface):
    # Rtnetlink observes the app's network namespace; host-mounted sysfs does not.
    result = subprocess.run(["ip", "-j", "link", "show", "dev", interface], capture_output=True, text=True)
    return json.loads(result.stdout)[0] if result.returncode == 0 else None


def hardware(deployment, config, configuration=False, software_rev=None):
    """`ietf-hardware` with the `o-ran-hardware` augment, from the platform.

    A board states its model and serial in its device tree; a development host
    has none, and then the OS's machine type is what the platform knows. The
    fronthaul port is a component of its own so the interface can reference it.
    """
    board=load_board(deployment["board"])
    port = deployment["network_interface"]
    chassis = {"hw:name": CHASSIS, "hw:class": "o-ran-hw:O-RAN-RADIO",
               "o-ran-hw:o-ran-name": CHASSIS}
    components = [
        chassis,
        {"hw:name": port, "hw:class": "ianahw:port", "hw:parent": CHASSIS,
         "o-ran-hw:o-ran-name": port}]
    for names in connector_names(config,board).values():
        components.extend({"hw:name": name, "hw:class": "o-ran-hw:O-RU-ANTENNA-CONNECTOR",
                           "hw:parent": CHASSIS} for name in names)
    if configuration:
        return {"hw:hardware": {"hw:component": components}}
    chassis = {"hw:name": CHASSIS, "hw:mfg-name": MANUFACTURER,
               "hw:model-name": _device_tree("model") or platform.machine(),
               "hw:is-fru": False, "o-ran-hw:product-code": PRODUCT_CODE}
    if software_rev:
        chassis["hw:software-rev"] = software_rev
    serial = _device_tree("serial-number")
    if serial:
        chassis["hw:serial-num"] = serial
    # MP v22 14.6.2.2: physical labels are operational, identities stay stable.
    connectors = [{"hw:name": name, "o-ran-hw:connector-label": board["rfdc_ports"][name]["label"]}
                  for names in connector_names(config,board).values() for name in names]
    return {"hw:hardware": {"hw:component": [chassis, *connectors]}}



def managed_payload_limit(limits):
    # O-RAN interfaces v22 restricts the advertised capability to 1500..9000.
    return min(int(limits["max_ethernet_payload"]), 9000)


def interfaces(deployment, limits, initialized, configured=()):
    name = deployment["network_interface"]
    port = {"if:name": name, "if:oper-status": "not-present",
            "if:phys-address": deployment["port_mac"],
            # MP v22 7.1: one managed bound for advertisement and l2-mtu edits.
            "o-ran-int:maximum-ethernet-payload-size": managed_payload_limit(limits),
            "if:statistics": {"if:discontinuity-time": initialized}}
    kernel = kernel_port(name)
    if kernel:
        operstate = kernel["operstate"].lower()
        port["if:oper-status"] = OPER_STATUS.get(operstate, operstate)
    # These are logical C/U flows on the same physical port, not Linux VLAN
    # devices. RFC 8343 requires operational state/statistics on each interface.
    children = [{"if:name": child["name"], "if:oper-status": port["if:oper-status"],
                 "if:statistics": {"if:discontinuity-time": initialized}}
                for child in configured if child.get("base-interface") == name]
    return {"if:interfaces": {"if:interface": [port, *children]}}


def delay_management(profiles):
    rows = []
    for profile in profiles:
        carrier, windows = profile.config["carrier"], profile.deployment["windows_us"]
        delays = {f"o-ran-delay:{leaf.replace('_', '-')}": value for leaf, value in ru_delay_profile(windows).items()}
        rows.append({"o-ran-delay:bandwidth": profile.bandwidth // 1000,
                     "o-ran-delay:subcarrier-spacing": carrier["scs_khz"] * 1000,
                     "o-ran-delay:ru-delay-profile": delays})
    return {"o-ran-delay:delay-management": {"o-ran-delay:bandwidth-scs-delay-state": rows}}


COMPRESSION_METHODS = {"none": "NO_COMPRESSION", "bfp": "BLOCK_FLOATING_POINT"}


def codec(compression):
    return {"iq-bitwidth": compression["bitwidth"],
            "compression-type": "STATIC" if compression["static"] else "DYNAMIC",
            "compression-method": COMPRESSION_METHODS[compression["method"]]}


def module_capability(config, limits, bandwidths):
    c = config["carrier"]
    m = "o-ran-module-cap:"
    band = {m + "band-number": c["band"], m + "max-num-carriers-dl": 1,
            m + "max-num-carriers-ul": 1,
            m + "supported-technology-dl": ["NR"], m + "supported-technology-ul": ["NR"]}
    # MP v22 15.1 / Annex D module-cap: cumulative DL+UL carriers.
    band[m + "max-num-component-carriers"] = sum(band[m + f"max-num-carriers-{d}"] for d in ("dl", "ul"))
    low, high = operating_spectrum(c, limits.get("rf_passband_hz"))
    for direction in ("dl", "ul"):
        for bound, frequency, bandwidth in (("min", low, min(bandwidths)), ("max", high, max(bandwidths))):
            band[m + f"{bound}-supported-frequency-{direction}"] = frequency
            band[m + f"{bound}-carrier-bandwidth-{direction}"] = bandwidth
    return {m + "module-capability": {m + "ru-capabilities": {
        m + "ru-supported-category": "CAT_A",
        m + "number-of-ru-ports-dl": c["nof_antennas_dl"],
        m + "number-of-ru-ports-ul": 2 * c["nof_antennas_ul"],
        # MP v22 15.1 / module-cap: accumulated DL+UL, excluding PRACH copies.
        m + "number-of-spatial-streams": c["nof_antennas_dl"] + c["nof_antennas_ul"],
        m + "number-of-spatial-streams-dl": c["nof_antennas_dl"],
        m + "number-of-spatial-streams-ul": c["nof_antennas_ul"],
        m + "max-num-bands": 1, m + "fronthaul-split-option": 7,
        m + "format-of-iq-sample": {m + "dynamic-compression-supported": any(not f["static"] for f in limits["compression"]),
            m + "realtime-variable-bit-width-supported": len([f for f in limits["compression"] if not f["static"]]) > 1,
            **({m + "variable-bit-width-per-channel-supported": True}
               if len([f for f in limits["compression"] if not f["static"]]) > 1 else {}),
            m + "syminc-supported": limits["syminc"],
            m + "compression-method-supported": [{m + key: value for key, value in codec(f).items()}
                                                   for f in limits["compression"]]},
        m + "energy-saving-by-transmission-blanks": False,
        m + "carrier-activation-error-path-supported": True,
        m + "dynamic-transport-delay-management-supported": False}, m + "band-capabilities": [band]}}


def frame_structure(fft_size, scs_khz):
    return (fft_size.bit_length() - 1) << 4 | {15: 0, 30: 1, 60: 2, 120: 3, 240: 4}[scs_khz]


def user_plane_capability(config, limits, calibration, board, max_prbs):
    c, u = config["carrier"], "o-ran-uplane-conf:"
    plane = {u + "endpoint-types": [{u + "id": index,
        u + "supported-frame-structures": [frame_structure(fft, c["scs_khz"])],
        u + "supported-section-types": [{u + "section-type": section} for section in sections],
        u + "max-sections-per-symbol": limits["max_sections_per_symbol"],
        u + "max-sections-per-slot": limits["max_sections_per_slot"],
        # MP v22 Annex D: replaces the deprecated max-remasks-per-section-id.
        u + "max-control-sections-per-data-section": limits["max_control_sections_per_data_section"],
        u + "multiple-numerology-supported": False, u + "max-prb-per-symbol": max_prbs}
        for index, (fft, sections) in enumerate(((c["fft_size"], limits["section_types"]["data"]),
                                                 (config["prach"]["fft_size"], limits["section_types"]["prach"])))]}
    plane[u + "supported-compression-method-sets"] = [{u + "id": 0,
        u + "compression-method-supported": [{u + k: v for k, v in codec(f).items() if k != "compression-type"}
                                               for f in limits["compression"] if not f["static"]]}]
    for direction, prefix in (("dl", "tx"), ("ul", "rx")):
        arrays, endpoints = [], []
        for index, connector in enumerate(connector_names(config,board)[direction]):
            name = f"{prefix}{index}"
            # One logical element at this connector's own origin. Row, column
            # and layer counts are one; no inter-element spacing exists.
            # MP v22 15.2.4 / Annex D array capability: release RF facts.
            facts = calibration["arrays"][name]
            arrays.append({u + "name": name, u + "number-of-rows": 1, u + "number-of-columns": 1,
                u + "number-of-array-layers": 1, u + "band-number": c["band"],
                u + "polarisations": [{u + "p": index, u + "polarisation": value}
                                      for index, value in enumerate(facts["polarisations"]["value"])],
                u + "leftmost-bottom-array-element-position": {u + axis: "0.0" for axis in "xyz"},
                u + "related-o-ru-connectors": [{u + "name": connector, u + "array-element-id": [0]}],
                **({u + "independent-power-budget": True, u + "max-gain": facts["max_gain_db"]["value"]} if prefix == "tx" else
                   {u + "gain-correction-range": {u + "min": "0.0", u + "max": "0.0"}})})
            endpoints.append({u + "name": name, u + "array": name, u + "endpoint-type": 0,
                              u + "compression": {u + "dynamic-compression-supported": any(not f["static"] for f in limits["compression"]),
                                  u + "realtime-variable-bit-width-supported": len([f for f in limits["compression"] if not f["static"]]) > 1, u + "supported-compression-set-id": 0}})
            if prefix == "rx":
                endpoints.append({u + "name": f"prach{index}", u + "array": name,
                                  u + "endpoint-type": 1, u + "prach-group": 0,
                                  u + "compression": {u + "dynamic-compression-supported": any(not f["static"] for f in limits["compression"]),
                                      u + "realtime-variable-bit-width-supported": len([f for f in limits["compression"] if not f["static"]]) > 1, u + "supported-compression-set-id": 0}})
        plane[u + f"{prefix}-arrays"] = arrays
        plane[u + f"static-low-level-{prefix}-endpoints"] = endpoints
    return {"o-ran-uplane-conf:user-plane-configuration": plane}


def snapshot(session):
    data = session.get_data("/*")
    return {root: data.get(root.split(":")[1], {}) for root in (H, U, P, I, D, S, PM)}


def carriers(config):
    return {(direction, c["name"]): c for direction in ("tx", "rx")
            for c in config.get(U, {}).get(f"{direction}-array-carriers", [])}


def active_carriers(config):
    return {key for key, carrier in carriers(config).items() if carrier.get("active") == "ACTIVE"}


def carrier_path(key):
    direction, name = key
    literal = f"'{name}'" if "'" not in name else f'"{name}"'
    if "'" in name and '"' in name:
        literal = "concat(" + ', "\'", '.join(f"'{part}'" for part in name.split("'")) + ")"
    return f"/{U}/{direction}-array-carriers[name={literal}]"


class CarrierController:
    """One owner of active, state, faults and daemon lifetime."""
    def __init__(self, app, state, daemon, release, arguments, performance=None):
        self.app, self.state, self.daemon, self.release = app, state, daemon, release
        self.arguments = arguments
        self.performance = performance  # Optional observer; the NETCONF app always supplies its PM owner.
        self.lock = threading.RLock()
        self.config, self.installed, self.states = {}, {}, {}
        # source -> (status, affected carriers or None for all, including future
        # carriers). Only "datapath" is transient; owners clear every other source.
        self.faults = {}
        self.pending = {}
        self.notifying = set()
        self.notification_retry_after = 0.0
        self.child = None
        self.rf_center_generation = None
        self.changed = threading.Event()
        self.activation = state / "activation.json"
        self.activation.unlink(missing_ok=True)
        self.log = None
        self.reader = None
        self.ready = threading.Event()

    def availability(self, key, persistent=False):
        return sorted({status for source, (status, keys) in self.faults.items()
                       if (not persistent or source != "datapath") and (keys is None or key in keys)}) or [None]

    def chain(self, config, key):
        direction, name = key
        plane, elements = config.get(U, {}), config.get(P, {})
        links = {link["name"]: link for link in plane.get(f"low-level-{direction}-links", [])
                 if link[f"{direction}-array-carrier"] == name}
        endpoints = {link[f"low-level-{direction}-endpoint"] for link in links.values()}
        peers = {link["processing-element"] for link in links.values()}
        pe = {e["name"]: e for e in elements.get("ru-elements", []) if e["name"] in peers}
        ports = {e["transport-flow"]["interface-name"] for e in pe.values()} | {self.app.deployment["network_interface"]}
        return ({k: v for k, v in carriers(config).get(key, {}).items() if k != "active"}, links,
                {e["name"]: e for e in plane.get(f"low-level-{direction}-endpoints", []) if e["name"] in endpoints},
                pe, {k: v for k, v in elements.items() if k != "ru-elements"},
                {p["name"]: p for p in config.get(I, {}).get("interface", []) if p["name"] in ports})

    def validate(self, session, config, selection=None):
        with self.lock:
            old, new = carriers(self.config), carriers(config)
            if selection is not None and (self.child or any(c.get("active") in ("ACTIVE", "SLEEP") for c in old.values())
                                         or any(state != "DISABLED" for state in self.states.values())):
                previous = self.app.profile(self.config)
                if selection != (previous.bandwidth, previous.center(self.config)):
                    field = "bandwidth" if selection[0] != previous.bandwidth else "center frequency"
                    self.app.refuse(session, "resource-denied",
                                    f"{field} change requires all carriers inactive and the radio stopped", "/" + U)
            for key in old.keys() - new.keys():
                if self.states.get(key, "DISABLED") != "DISABLED" or key in self.pending or key in self.notifying:
                    self.app.refuse(session, "resource-denied",
                        f"carrier {key} must finish its DISABLED notification before removal", carrier_path(key))
            for key, carrier in new.items():
                previous = old.get(key, {}).get("active", "INACTIVE")
                active = carrier.get("active", "INACTIVE")
                fail = lambda tag, message: self.app.refuse(session, tag, f"carrier {key}: {message}", carrier_path(key))
                if previous in ("ACTIVE", "SLEEP"):
                    before, after = self.chain(self.config, key), self.chain(config, key)
                    # YANG freezes the SLEEP carrier object. Its linked objects
                    # can change; waking such a chain requires a restart.
                    if (before != after if previous == "ACTIVE" else before[0] != after[0]):
                        fail("resource-denied", f"configuration is linked to {previous} carrier; only active may change")
                # MP v22 15.3.2 overrides the older YANG active description:
                # SLEEP -> INACTIVE is allowed, but sleeping requires prior READY activation.
                if active == "SLEEP" and (previous not in ("ACTIVE", "SLEEP") or self.states[key] != "READY"):
                    fail("invalid-value", "SLEEP requires an ACTIVE/READY carrier")
                if active == "ACTIVE" and self.availability(key, persistent=True) != [None]:
                    fail("resource-denied", "activation prevented by " + ", ".join(self.availability(key, persistent=True)))

    def state_changed(self, keys, state):
        for key in keys:
            if self.states.get(key, "DISABLED") != state:
                self.states[key] = state
                self.pending.setdefault(key, set()).add("state")

    def fault_changed(self, source, status=None, keys=None):
        before = {key: self.availability(key) for key in carriers(self.config)}
        if status is None:
            self.faults.pop(source, None)
        else:
            self.faults[source] = status, keys
        for key, previous in before.items():
            if self.availability(key) != previous:
                self.pending.setdefault(key, set()).add("availability-status")

    def configure(self, config, client=True):
        with self.lock:
            old, new = carriers(self.config), carriers(config)
            written = {key for key, c in new.items()
                       if c.get("active", "INACTIVE") != old.get(key, {}).get("active", "INACTIVE")}
            if client and "datapath" in self.faults:
                status, affected = self.faults["datapath"]
                affected = affected - written - (old.keys() - new.keys())
                self.fault_changed("datapath", status if affected else None, affected)
            self.config = config
            # The running commit is visible before <ok/>. Publish BUSY already
            # in done, so ACTIVE can never be observed with DISABLED while the
            # main loop has yet to implement the activation (MP 9.1.8).
            self.state_changed(written & active_carriers(config), "BUSY")
            for key in old.keys() - new.keys():
                self.states.pop(key, None)
                self.pending.pop(key, None)
            self.changed.set()

    def notify(self, keys=None):
        with self.lock:
            if time.monotonic() < self.notification_retry_after:
                return
            keys = set(self.pending) if keys is None else keys & self.pending.keys()
            if not keys:
                return
            updates = {key: self.pending.pop(key) for key in keys}
            self.notifying |= keys
        completed = set()
        try:
            with self.app.connection.start_session() as session:
                for direction in ("tx", "rx"):
                    for key, leaves in updates.items():
                        if key[0] != direction:
                            continue
                        with self.lock:
                            entry = {"name": key[1]}
                            if "state" in leaves:
                                entry["state"] = self.states[key]
                            statuses = self.availability(key) if "availability-status" in leaves else []
                        # The operational node is a leaf-list, the notification
                        # node a leaf. Empty is the YANG union's explicit clear.
                        for status in statuses or [None]:
                            if statuses:
                                entry["availability-status"] = status
                            session.notification_send(f"/o-ran-uplane-conf:{direction}-array-carriers-state-change",
                                                      {f"{direction}-array-carriers": [entry]}, strict=True)
                        completed.add(key)
            self.notification_retry_after = 0.0
        except sysrepo.SysrepoTimeOutError as error:
            # Notification leafref validation can time out in an operational
            # callback. Keep undelivered state changes pending; losing them and
            # terminating the entire management/radio service is not recovery.
            # Rebuild entries from current state on the next ordinary poll.
            with self.lock:
                for key, leaves in updates.items():
                    if key not in completed and key in self.states:
                        self.pending.setdefault(key, set()).update(leaves)
                self.notification_retry_after = time.monotonic() + 1.0
            print(json.dumps({"type": "carrier_notification_retry", "error": str(error),
                              "remaining": [list(key) for key in sorted(keys - completed)],
                              "retry_after_s": 1.0}), file=sys.stderr, flush=True)
            # Retain evidence if a callback is still blocked when timeout fires.
            faulthandler.dump_traceback(file=sys.stderr, all_threads=True)
        finally:
            with self.lock:
                self.notifying.difference_update(keys)

    def deactivate(self, keys, session=None):
        if session is None:
            if not keys:
                return
            with self.app.connection.start_session() as running:
                self.deactivate(keys, running)
            return
        assert srlib.sr_session_set_orig_name(session.cdata, b"carrier-controller") == 0
        edit = {}
        for key, carrier in carriers(snapshot(session)).items():
            if key in keys and carrier.get("active", "INACTIVE") != "INACTIVE":
                edit.setdefault(f"{key[0]}-array-carriers", []).append({"name": key[1], "active": "INACTIVE"})
        if edit:
            session.edit_batch({U: edit}, "o-ran-uplane-conf", strict=True)
            session.apply_changes()

    def boot(self, session):
        self.deactivate(carriers(snapshot(session)).keys(), session)
        self.configure(snapshot(session), client=False)

    def set_condition(self, source, status=None, keys=None):
        """Owner raises/clears a persistent condition, outside sysrepo callbacks.

        None keys means all carriers, including ones configured later. Clearing
        a condition never activates a carrier. Owners and poll run on the event loop.
        """
        assert source != "datapath" and status in (None, "FAILED", "DEPENDENCY")
        with self.lock:
            self.fault_changed(source, status, None if keys is None else set(keys))
            affected = set(carriers(self.config)) if keys is None else set(keys)
        if status:
            self.deactivate(affected)
        self.poll()

    def failed(self, keys):
        self.stop()
        with self.lock:
            affected = self.faults.get("datapath", (None, set()))[1] | keys
            self.fault_changed("datapath", "FAILED", affected)
        self.deactivate(keys)
        with self.lock:
            self.state_changed({key for key in keys if carriers(self.config).get(key, {}).get("active", "INACTIVE") == "INACTIVE"}, "DISABLED")
        self.notify()

    def kernel_snapshot(self, name):
        """Read-only receipt of which CPUs serve the interrupts and softirqs around a
        daemon run: the PS receive path (S2MM descriptor re-post) runs there."""
        if not self.app.platform:
            return
        irq = Path("/proc/irq")
        affinity = {entry.name: {kind: (entry / f"{kind}_list").read_text().strip()
                                 for kind in ("smp_affinity", "effective_affinity")
                                 if (entry / f"{kind}_list").exists()}
                    for entry in sorted(irq.iterdir()) if entry.is_dir()}
        self.app.platform.write_receipt(name, dict(interrupts=Path("/proc/interrupts").read_text(),
                                                   softirqs=Path("/proc/softirqs").read_text(),
                                                   affinity=affinity))

    def stop(self):
        try:
            if self.child:
                self.kernel_snapshot("kernel-stop.json")
                if self.child.poll() is None:
                    self.child.terminate()
                try:
                    self.child.wait(timeout=10)
                except subprocess.TimeoutExpired:
                    self.child.kill()
                    self.child.wait(timeout=5)
        finally:
            self.child = None
            self.rf_center_generation = None
            self.installed = {}
            if self.app.platform:
                self.app.platform.mute()
            if self.reader:
                self.reader.join(timeout=5)
                assert not self.reader.is_alive(), "daemon output did not close"
                self.reader = None
            if self.log:
                self.log.close()
                self.log = None
            self.activation.unlink(missing_ok=True)

    def write_activation(self, config):
        activation = self.app.activation(config)
        if self.app.platform:
            if "center_freq_hz" in activation:
                if self.child is None:
                    self.rf_center_generation = self.app.platform.tune_center(
                        activation["center_freq_hz"], activation["channel_bandwidth_mhz"])
                assert self.rf_center_generation, "missing verified RFDC center"
                activation["rf_center_generation"] = self.rf_center_generation
            self.app.platform.configure_switch(activation)
            activation["ptp_pcs_latency"] = self.app.platform.ptp_pcs_latency
        with tempfile.NamedTemporaryFile(mode="w", dir=self.state, delete=False) as pending:
            path = Path(pending.name)
            try:
                json.dump(activation, pending, indent=2)
                pending.write("\n")
                pending.flush()
                os.fsync(pending.fileno())
                os.replace(path, self.activation)
            finally:
                path.unlink(missing_ok=True)

    def start(self, config):
        fifo_priority = os.environ.get("ORU_DAEMON_FIFO_PRIORITY")
        cpu = os.environ.get("ORU_DAEMON_CPU")
        if fifo_priority is not None or cpu is not None:
            assert self.app.deployment["datapath"] == "hardware"
            assert fifo_priority is not None and cpu is not None, "set both daemon scheduling options"
            fifo_priority, cpu = int(fifo_priority), int(cpu)
            assert 0 < fifo_priority < PTP_FIFO_PRIORITY, "RU priority must remain below the PTP servo"
            assert cpu in os.sched_getaffinity(0), "RU CPU is unavailable"
            if self.app.platform.network_started:
                placement = self.app.platform.irq_placement
                assert placement is not None, "set daemon CPU before platform startup so IRQs can be placed before RX"
                receipt = json.loads(placement.receipt.read_text())
                assert receipt["daemon_cpu"] == cpu, "daemon CPU changed after IRQ placement"
                if not receipt["opt_out"]:
                    for entry in receipt["irqs"]:
                        effective = Path(entry["path"]).with_name("effective_affinity_list").read_text()
                        assert cpu not in oru_network.cpu_list(effective), "IRQ affinity now targets the daemon CPU"
                    for path in receipt["rps"]:
                        assert not (int(Path(path).read_text().strip().replace(",", ""), 16) & (1 << cpu)), "RPS now targets the daemon CPU"
                    for path in receipt["rps_flows"]:
                        assert int(Path(path).read_text()) == 0, "RFS now can target the daemon CPU"

        # The daemon owns the kernel RT budget while it runs (rt_budget.hpp).
        keep_rt_budget = os.environ.get("ORU_DAEMON_KEEP_RT_BUDGET", "0")
        assert keep_rt_budget in ("0", "1"), "ORU_DAEMON_KEEP_RT_BUDGET must be 0 or 1"
        profile = self.app.profile(config)
        command = [str(self.daemon), "--config", str(profile.config_path),
                   "--deployment", str(profile.deployment_path), "--activation", str(self.activation)]
        if self.app.deployment["datapath"] == "hardware":
            assert self.app.platform.epoch_armed and self.app.platform.locked(), "radio epoch is not ready"
            command += ["--hardware", str(self.release / "oru_hardware.json")]
        self.write_activation(config)
        if self.arguments.record:
            command += ["--record", str(self.arguments.record)]
        if keep_rt_budget == "1":
            command += ["--keep-rt-budget"]
        if fifo_priority is not None:
            command = ["taskset", "-c", str(cpu), "chrt", "--fifo", str(fifo_priority), *command]
        self.log = (self.state / "daemon.log").open("a", buffering=1)
        if self.performance:
            self.performance.reset()
        self.child = subprocess.Popen(command, stdout=subprocess.PIPE, stderr=self.log, text=True, bufsize=1)
        self.ready.clear()
        self.reader = threading.Thread(target=self.read_output, args=(self.child, self.log), daemon=True)
        self.reader.start()
        try:
            self.wait_ready()
            if fifo_priority is not None:
                assert os.sched_getscheduler(self.child.pid) == os.SCHED_FIFO
                assert os.sched_getparam(self.child.pid).sched_priority == fifo_priority
                assert os.sched_getaffinity(self.child.pid) == {cpu}
                self.app.platform.write_receipt('daemon-schedule.json', dict(
                    pid=self.child.pid, policy="SCHED_FIFO", priority=fifo_priority, cpu=cpu,
                    ptp_priority=PTP_FIFO_PRIORITY))
            self.kernel_snapshot("kernel-start.json")
        except BaseException:
            self.stop()
            raise

    def read_output(self, child, log):
        for line in child.stdout:
            if self.performance:
                self.performance.ingest(line)
            log.write(line)
            if line.startswith("ru_daemon:"):
                self.ready.set()
        child.stdout.close()

    def wait_ready(self):
        if not self.ready.wait(15) or self.child.poll() is not None:
            raise RuntimeError("ru_daemon failed to become ready; see daemon.log")

    def poll(self):
        if self.child and self.child.poll() is not None:
            with self.lock:
                affected = {key for config in (self.installed, self.config) for key, c in carriers(config).items()
                            if c.get("active") in ("ACTIVE", "SLEEP")}
            self.failed(affected)
        if self.changed.is_set():
            with self.lock:
                self.changed.clear()
                config = copy.deepcopy(self.config)
            requested = active_carriers(config)
            awake = {key for key, c in carriers(config).items() if c.get("active") in ("ACTIVE", "SLEEP")}
            restart = requested and (not self.child or any(
                self.chain(config, key) != self.chain(self.installed, key) for key in requested))
            if restart:
                # A newly activated chain differs from the installed one.
                # The shared datapath must restart; all ACTIVE peers are BUSY.
                with self.lock:
                    self.state_changed(requested, "BUSY")
            self.notify()
            try:
                if not awake or (self.app.platform and not requested):
                    self.stop()
                elif restart:
                    self.stop()
                    self.start(config)
                    self.installed = config
                elif self.child and requested != active_carriers(self.installed):
                    # Keep inactive chains at their installed values until they
                    # activate. A pure lifecycle edit changes only admission.
                    installed = copy.deepcopy(self.installed)
                    for key, c in carriers(installed).items():
                        c["active"] = carriers(config).get(key, {}).get("active", "INACTIVE")
                    self.write_activation(installed)
                    self.ready.clear()
                    self.child.send_signal(signal.SIGHUP)
                    self.wait_ready()
                    self.installed = installed
                if self.child:
                    for key, c in carriers(self.installed).items():
                        c["active"] = carriers(config).get(key, {}).get("active", "INACTIVE")
            except Exception as error:
                print(f"carrier activation failed: {error}", file=sys.stderr, flush=True)
                self.failed(awake)
                return
            with self.lock:
                for key, carrier in carriers(self.config).items():
                    active = carrier.get("active", "INACTIVE")
                    applied = carriers(self.installed).get(key, {}).get("active", "INACTIVE")
                    if active == "INACTIVE" and applied != "ACTIVE":
                        self.state_changed({key}, "DISABLED")
                    elif active == "ACTIVE" and applied == "ACTIVE" and self.chain(self.config, key) == self.chain(self.installed, key):
                        self.state_changed({key}, "READY")
        self.notify()

class RuDatastore:
    def __init__(self, default, profiles, calibration, state, daemon, release, arguments, platform, swm=None, multi_operator=False):
        self.deployment_path, self.config_path = default.deployment_path, default.config_path
        self.deployment, self.config, self.calibration = default.deployment, default.config, calibration
        self.platform = platform  # Startup owns this lifetime, outside management restarts.
        self.swm = swm
        self.multi_operator = bool(multi_operator)
        self.lifecycle_requests = queue.SimpleQueue()
        self.state = state
        self.sync = None
        self.pm = ReceiveWindows(self.platform is not None, tai_utc_offset(self.calibration), self.pm_notification, CHASSIS)
        self.alarms = AlarmList(self.alarm_notification, CHASSIS)
        self.initialized = datetime.now(timezone.utc).isoformat()
        self.limits, self.bandwidth, self.profiles = default.limits, default.bandwidth, profiles
        self.controller = CarrierController(self, state, daemon, release, arguments, self.pm)
        self.persist = threading.Event()
        self.accounts = Accounts(self, self.deployment["mplane"]["default_account"], multi_operator=self.multi_operator)
        self.ffi = FFI()
        self.ffi.cdef("int sr_session_set_netconf_error(void *, const char *, const char *, "
                      "const char *, const char *, const char *, unsigned int, ...);")
        self.errors = self.ffi.dlopen(str(PREFIX / "lib/libsysrepo.so"))

    def profile(self, data):
        if len(self.profiles) == 1:
            return self.profiles[self.bandwidth]
        widths = {int(c["channel-bandwidth"]) for c in carriers(data).values()}
        if len(widths) > 1:
            raise ValueError("TX and RX carriers must use the same channel-bandwidth")
        bandwidth = next(iter(widths), self.bandwidth)
        if bandwidth not in self.profiles:
            raise ValueError(f"channel-bandwidth {bandwidth} is unavailable on this radio")
        return self.profiles[bandwidth]

    def system_created(self):
        return {**hardware(self.deployment, self.config, configuration=True),
                "if:interfaces": {"if:interface": [{"if:name": self.deployment["network_interface"],
                    "if:type": "ianaift:ethernetCsmacd", "o-ran-int:port-reference": {
                        "o-ran-int:port-name": self.deployment["network_interface"],
                        "o-ran-int:port-number": LOCAL_PORT_NUMBER}}]}}

    def refresh_system_created(self, session):
        # One atomic edit before subscriptions: only detected component identity
        # and the physical interface. Preserve the client's optional L2 MTU.
        document = self.system_created()
        port = document["if:interfaces"]["if:interface"][0]
        old = snapshot(session)[I].get("interface", [])
        for entry in old:
            if entry["name"] == port["if:name"] and "l2-mtu" in entry:
                port["o-ran-int:l2-mtu"] = entry["l2-mtu"]
        roots = [to_xml(name, value) for name, value in document.items()]
        operation = "{urn:ietf:params:xml:ns:netconf:base:1.0}operation"
        roots[0].set(operation, "replace")
        roots[1][0].set(operation, "replace")
        for entry in old:
            if entry["type"].endswith(":ethernetCsmacd") and entry["name"] != port["if:name"]:
                removed = to_xml("if:interface", {"if:name": entry["name"]})
                removed.set(operation, "remove")
                roots[1].append(removed)
        with session.get_ly_ctx() as ctx:
            tree = ctx.parse_data_mem("".join(ET.tostring(root, encoding="unicode") for root in roots),
                                      "xml", strict=True, parse_only=True)
            try:
                session.edit_batch_ly(tree)
                session.apply_changes()
            finally:
                tree.free()

    def validate_system_created(self, session, data):
        fail = lambda message: self.refuse(session, "operation-not-supported", message)
        with self.connection.get_ly_ctx() as ctx:
            tree = ctx.parse_data_mem("".join(ET.tostring(to_xml(name, value), encoding="unicode")
                for name, value in self.system_created().items()), "xml", strict=True, parse_only=True)
            try:
                expected = tree.print_dict(with_siblings=True)
            finally:
                tree.free()
        for root, listing in ((H, "component"), (I, "interface")):
            entries = {entry["name"]: entry for entry in data[root].get(listing, [])}
            identities = expected[root.split(":")[1]][listing]
            for identity in identities:
                name = identity["name"]
                if name not in entries:
                    fail(f"system-created {listing} {name} cannot be deleted or renamed")
                for leaf, value in identity.items():
                    if entries[name].get(leaf) != value:
                        fail(f"system-created {listing} {name}/{leaf} cannot be changed")
                for leaf in entries[name].keys() - identity.keys():
                    if root != I or leaf != "l2-mtu":
                        fail(f"system-created {listing} {name}/{leaf} is not implemented as writable")
            if root == H and entries.keys() != {entry["name"] for entry in identities}:
                fail("hardware components are system-created; clients cannot add components")

    def document(self):
        software_rev = self.swm.running_version() if self.swm is not None else None
        data = {**hardware(self.deployment, self.config, software_rev=software_rev), **interfaces(self.deployment, self.limits, self.initialized,
                self.controller.config.get(I, {}).get("interface", [])),
                **delay_management(self.profiles.values()), **module_capability(self.config, self.limits, self.profiles),
                **user_plane_capability(self.config, self.limits, self.calibration, load_board(self.deployment["board"]),
                    max(p.config["carrier"]["n_rb"] for p in self.profiles.values())),
                "o-ran-elements:processing-elements": {"o-ran-elements:maximum-number-of-transport-flows": 1}}
        if self.sync:
            def qualified(node):
                if isinstance(node, list):
                    return [qualified(item) for item in node]
                if isinstance(node, dict):
                    return {"o-ran-sync:" + key: qualified(value) for key, value in node.items()}
                return node
            data[S] = qualified(self.sync.document())
        with self.controller.lock:
            for (direction, name), carrier in carriers(self.controller.config).items():
                data["o-ran-uplane-conf:user-plane-configuration"].setdefault(
                    f"o-ran-uplane-conf:{direction}-array-carriers", []).append({
                        "o-ran-uplane-conf:name": name,
                        # Publish one controller snapshot even in the interval
                        # between sysrepo's commit and its done callback.
                        "o-ran-uplane-conf:active": carrier.get("active", "INACTIVE"),
                        "o-ran-uplane-conf:state": self.controller.states.get((direction, name), "DISABLED"),
                        "o-ran-uplane-conf:availability-status": self.controller.availability((direction, name))})
        data.update(self.pm.document())
        data.update(self.alarms.document())
        if self.swm is not None:
            data.update(self.swm.document())
        return data

    def operational(self, xpath, private_data):
        with self.connection.start_session() as session, session.get_ly_ctx() as ctx:
            xml = "".join(ET.tostring(to_xml(name, value), encoding="unicode")
                          for name, value in self.document().items())
            tree = ctx.parse_data_mem(xml, "xml", strict=True, parse_only=True)
            try:
                data = tree.print_dict(with_siblings=True)
                root = private_data.split(":")[1]
                return {private_data: data[root]} if root in data else None
            finally:
                tree.free()

    def refuse(self, session, tag, message, path=None):
        if session is None:
            raise ValueError(message)
        address = int(srffi.cast("uintptr_t", session.cdata))
        assert self.errors.sr_session_set_netconf_error(self.ffi.cast("void *", address),
            b"application", tag.encode(), self.ffi.NULL, path.encode() if path else self.ffi.NULL, message.encode(), 0) == 0
        raise sysrepo.SysrepoCallbackFailedError(message)

    def activation(self, data):
        plane, elements = data.get(U, {}), data.get(P, {}).get("ru-elements", [])
        result = {"format": "siderix-nr-ru-activation-v1", "endpoints": {}}
        profile = self.profile(data)
        if len(self.profiles) > 1:
            result["channel_bandwidth_mhz"] = profile.bandwidth // 1_000_000
        if "rf_passband_hz" in profile.limits:
            result["center_freq_hz"] = profile.center(data)
        flows, advances = set(), set()
        for direction in ("tx", "rx"):
            endpoints = {e["name"]: e for e in plane.get(f"low-level-{direction}-endpoints", [])}
            configured = {c["name"]: c for c in plane.get(f"{direction}-array-carriers", [])}
            for link in plane.get(f"low-level-{direction}-links", []):
                name = link[f"low-level-{direction}-endpoint"]
                if name in result["endpoints"]:
                    raise ValueError(f"endpoint {name} has more than one link")
                endpoint, carrier = endpoints[name], configured[link[f"{direction}-array-carrier"]]
                pe = next(e for e in elements if e["name"] == link["processing-element"])
                flow = pe["transport-flow"]["eth-flow"]
                flows.add((flow["o-du-mac-address"], int(flow["vlan-id"])))
                if direction == "rx":
                    advances.add(int(carrier.get("n-ta-offset", 0)))
                compression = endpoint["compression"]
                result["endpoints"][name] = {"eaxc": int(endpoint["e-axcid"]["eaxc-id"]),
                    "active": carrier.get("active") == "ACTIVE",
                    "compression": {"method": next(method for method, yang in COMPRESSION_METHODS.items()
                                                     if yang == compression["compression-method"]),
                                    "bitwidth": int(compression["iq-bitwidth"]),
                                    "static": compression["compression-type"] == "STATIC",
                                    **({"dynamic_formats": [{"method": next(method for method, yang in COMPRESSION_METHODS.items()
                                        if yang == row["compression-method"]), "bitwidth": int(row["iq-bitwidth"]), "static": False}
                                        for row in compression.get("dynamic-compression-configuration", [])]}
                                       if compression["compression-type"] == "DYNAMIC" else {})}}
        expected = {f"{prefix}{index}" for prefix, direction in (("tx", "dl"), ("rx", "ul"), ("prach", "ul"))
                    for index in range(profile.config["carrier"][f"nof_antennas_{direction}"])}
        if set(result["endpoints"]) != expected or len(flows) != 1 or len(advances) != 1:
            raise ValueError("activation requires all static endpoints linked once, one Ethernet flow and one N_TA offset")
        result["du_mac"], result["vlan"] = flows.pop()
        result["n_ta_offset_tc"] = advances.pop()
        port = next((entry for entry in data.get(I, {}).get("interface", [])
                     if entry["name"] == self.deployment["network_interface"]), {})
        # o-ran-interfaces defines 1500 when the optional L2 MTU is absent.
        result["mtu"] = int(port.get("l2-mtu", 1500))
        result["accepted_clock_classes"] = list(accepted_classes(data.get(S, {}).get("ptp-config", {})))
        return result

    def validate(self, session, data):
        fail = lambda message, tag="invalid-value": self.refuse(session, tag, message)
        self.validate_system_created(session, data)
        try:
            validate_sync(data.get(S, {}))
        except ValueError as error:
            self.refuse(session, "invalid-value", str(error), "/" + S)
        try:
            profile = self.profile(data)
            center = profile.center(data)
        except ValueError as error:
            self.refuse(session, "invalid-value", str(error), "/" + U)
        plane, c = data.get(U, {}), profile.config["carrier"]
        # Startup does not drive the radio. Its structural validation must not
        # compare a persisted/client snapshot against live carrier state.
        if session is not None and session.get_datastore() == "running":
            selection = (profile.bandwidth, center) if len(self.profiles) > 1 else None
            self.controller.validate(session, data, selection)
        def supported(node, leaves, path):
            for leaf in node.keys() - set(leaves.split()):
                fail(f"{path}/{leaf} is not implemented as writable", "operation-not-supported")
        supported(plane, " ".join(f"{prefix}{direction}{suffix}" for direction in ("tx", "rx")
            for prefix, suffix in (("low-level-", "-endpoints"), ("low-level-", "-links"), ("", "-array-carriers"))), U)
        supported(data.get(I, {}), "interface", I)
        interfaces = data.get(I, {}).get("interface", [])
        for port in interfaces:
            if port["name"] == self.deployment["network_interface"]:
                mtu = int(port.get("l2-mtu", 1500))
                # MP v22 7.1 Figure 7.1-0a: l2-mtu includes the 14-byte
                # Ethernet header, excludes FCS and matched child VLAN tags.
                if mtu - 14 > managed_payload_limit(self.limits):
                    fail("interface l2-mtu payload exceeds maximum-ethernet-payload-size")
                continue
            supported(port, "name type base-interface vlan-id mac-address", f"interface {port['name']}")
            if (port["type"].split(":")[-1] != "l2vlan" or
                port.get("base-interface") != self.deployment["network_interface"] or
                port.get("mac-address", "").lower() != self.deployment["port_mac"].lower()):
                fail(f"interface {port['name']} must be a VLAN of the physical fronthaul port with port_mac")
        elements = data.get(P, {})
        supported(elements, "transport-session-type ru-elements", P)
        if elements.get("transport-session-type", "ETH-INTERFACE") != "ETH-INTERFACE":
            fail("only ETH-INTERFACE transport is supported", "operation-not-supported")
        if len(elements.get("ru-elements", [])) > 1:
            fail("maximum-number-of-transport-flows is 1", "resource-denied")
        for element in elements.get("ru-elements", []):
            supported(element, "name transport-flow", f"processing element {element['name']}")
            flow = element.get("transport-flow", {})
            supported(flow, "interface-name eth-flow", f"processing element {element['name']}/transport-flow")
            if flow.get("eth-flow", {}).get("ru-mac-address", "").lower() != self.deployment["port_mac"].lower():
                fail(f"processing element {element['name']} ru-mac-address must equal port_mac {self.deployment['port_mac']}")
        formats = set()
        for direction, prefixes in (("tx", ("tx",)), ("rx", ("rx", "prach"))):
            allowed = {prefix + str(index) for prefix in prefixes for index in range(
                c[f"nof_antennas_{'dl' if direction == 'tx' else 'ul'}"])}
            seen = set()
            for endpoint in plane.get(f"low-level-{direction}-endpoints", []):
                name = endpoint["name"]
                if name not in allowed:
                    fail(f"{name} is not a static low-level-{direction}-endpoint")
                compression = endpoint.get("compression", {})
                supported(endpoint, "name compression frame-structure cp-type cp-length cp-length-other "
                          "offset-to-absolute-frequency-center number-of-prb-per-scs e-axcid", f"endpoint {name}")
                supported(compression, "compression-method compression-type iq-bitwidth dynamic-compression-configuration", f"endpoint {name}/compression")
                codecs = [codec(f) for f in profile.limits["compression"]]
                for row in compression.get("dynamic-compression-configuration", []):
                    supported(row, "id compression-method iq-bitwidth", f"endpoint {name}/dynamic-compression-configuration")
                    if {k: v for k, v in row.items() if k != "id"} not in [
                            {k: v for k, v in f.items() if k != "compression-type"} for f in codecs if f["compression-type"] == "DYNAMIC"]:
                        self.refuse(session, "invalid-value",
                            f"endpoint {name} dynamic format {row['compression-method']}/{row['iq-bitwidth']} is not advertised",
                            f"/{U}/low-level-{direction}-endpoints[name='{name}']/compression/dynamic-compression-configuration[id='{row['id']}']")
                if {k: v for k, v in compression.items() if k != "dynamic-compression-configuration"} not in codecs:
                    fail(f"endpoint {name} compression is not in the active datapath capability list")
                prach = name.startswith("prach")
                structure = frame_structure(profile.config["prach"]["fft_size"] if prach else c["fft_size"], c["scs_khz"])
                if int(endpoint.get("frame-structure", structure)) != structure:
                    fail(f"endpoint {name} frame-structure must equal {structure}")
                # Section Type 3 supplies its own cpLength/freqOffset. Type 1
                # uses the build's normal CP and centered resource grid.
                if not prach:
                    cp = 144 >> c["numerology"]
                    for leaf, value in (("cp-type", "NORMAL"), ("cp-length", cp + 16),
                                        ("cp-length-other", cp),
                                        ("offset-to-absolute-frequency-center", -c["n_rb"] * 12)):
                        if endpoint.get(leaf, value) != value:
                            fail(f"endpoint {name} {leaf} must equal {value}")
                prbs = list(endpoint.get("number-of-prb-per-scs", []))
                if len(prbs) != 1 or prbs[0]["scs"] != f"KHZ_{c['scs_khz']}" or int(prbs[0]["number-of-prb"]) != c["n_rb"]:
                    fail(f"endpoint {name} number-of-prb-per-scs must equal KHZ_{c['scs_khz']} / {c['n_rb']}")
                eaxc = int(endpoint.get("e-axcid", {}).get("eaxc-id", -1))
                if eaxc < 0:
                    fail(f"endpoint {name} requires e-axcid")
                # MP v22 15.2.2: one eAxC_ID format throughout the O-RU.
                formats.add(tuple(endpoint["e-axcid"][leaf] for leaf in
                                  ("o-du-port-bitmask", "band-sector-bitmask", "ccid-bitmask", "ru-port-bitmask")))
                if len(formats) > 1:
                    fail("all endpoints require a single eAxC_ID format (four identical bitmasks)")
                if eaxc in seen:
                    fail(f"duplicate eaxc-id {eaxc} across low-level-{direction}-endpoints")
                seen.add(eaxc)
            entries = plane.get(f"{direction}-array-carriers", [])
            sro_opt = " sro-id" if self.multi_operator else ""
            for link in plane.get(f"low-level-{direction}-links", []):
                supported(link, f"name processing-element {direction}-array-carrier low-level-{direction}-endpoint" + sro_opt,
                          f"link {link['name']}")
            if len(entries) > 1:
                fail(f"the build supports one {direction}-array-carrier", "resource-denied")
            for carrier in entries:
                name = carrier["name"]
                supported(carrier, "name center-of-channel-bandwidth channel-bandwidth type active "
                          "downlink-radio-frame-offset downlink-sfn-offset " +
                          ("gain" if direction == "tx" else "gain-correction n-ta-offset") + sro_opt, f"carrier {name}")
                if int(carrier["channel-bandwidth"]) != c["channel_bandwidth_mhz"] * 1_000_000:
                    fail(f"carrier {name} channel-bandwidth must equal {c['channel_bandwidth_mhz'] * 1_000_000}")
                if carrier.get("type", "NR") != "NR" or any(float(carrier.get(key, 0)) != 0 for key in
                    ("downlink-radio-frame-offset", "downlink-sfn-offset", "gain", "gain-correction")):
                    fail(f"carrier {name} requires NR, zero frame offsets and zero digital gain")
                # CUS v22 4.8.2 caps the YANG uint32 at 65535 Tc.
                if direction == "rx" and int(carrier["n-ta-offset"]) > 65535:
                    fail(f"carrier {name} n-ta-offset exceeds 65535 Tc")
        if self.multi_operator and session is not None and session.get_originator_name() == "netopeer2":
            username = session.get_user()
            if username:
                ownership_error = check_carrier_sro_ownership(
                    username,
                    self.accounts.user_groups(session, username),
                    self.accounts.user_sro_ids(session, username),
                    plane,
                )
                if ownership_error:
                    self.refuse(session, "access-denied", ownership_error, "/" + U)
        bounds = data.get(D, {}).get("adaptive-delay-configuration", {}).get("transport-delay", {})
        supported(data.get(D, {}), "adaptive-delay-configuration", D)
        supported(data.get(D, {}).get("adaptive-delay-configuration", {}), "transport-delay", "adaptive-delay-configuration")
        for direction in ("t12", "t34"):
            if int(bounds.get(direction + "-min", 0)) > int(bounds.get(direction + "-max", 0)):
                fail(direction + " minimum delay exceeds its maximum")
        if any(carrier.get("active") == "ACTIVE" for carrier in carriers(data).values()):
            try:
                activation = self.activation(data)
            except (ValueError, KeyError, StopIteration) as error:
                fail("inconsistent carrier/link/endpoint/processing-element chain: " + str(error))
            # The datapath reports the smallest l2-mtu it serves; YANG's default applies when unset.
            if activation["mtu"] < profile.limits["min_l2_mtu"]:
                fail(f"interface l2-mtu must be at least {profile.limits['min_l2_mtu']} for this datapath")

    def subscribe_changes(self, session, module, update=False):
        # sysrepo-python 2 lacks SR_SUBSCR_CHANGE_ALL_MODULES (0x0200).
        # Cross-module validation needs the whole transaction's pending diff,
        # including on copy-config to a previously unconfigured startup.
        # SR_SUBSCR_UPDATE (0x10) lets the account subscription rewrite the edit.
        subscription = Subscription(self.change, module, unsafe=True)
        pointer = srffi.new("sr_subscription_ctx_t **")
        assert srlib.sr_module_change_subscribe(session.cdata, module.encode(), srffi.NULL,
            srlib.srpy_module_change_cb, subscription.handle, 0, 0x0200 | (0x10 if update else 0), pointer) == 0
        subscription.init(pointer[0])
        session.subscriptions.append(subscription)

    def change(self, session, event, request, module):
        if module in ("o-ran-usermgmt", "ietf-netconf-acm"):
            self.accounts.change(session, event, request, module)
            return
        # Server configuration is app-owned, denied to NETCONF by NACM, and
        # updated atomically by the account subscription's SSH projection.
        if module == "ietf-netconf-server":
            if event == "done" and session.get_datastore() == "running":
                self.persist.set()
            return
        if module == PM_MODULE:
            config = session.get_data('/' + PM).get('performance-measurement-objects', {})
            owner = session.get_netconf_id() if session.get_originator_name() == 'netopeer2' else None
            if event == 'change':
                try:
                    with self.pm.lock:
                        self.pm.validate(config, owner, running=session.get_datastore() == 'running')
                except ValueError as error:
                    self.refuse(session, 'invalid-value', str(error), '/' + PM)
            elif event == 'done' and session.get_datastore() == 'running':
                self.pm.configure(config, owner)
                self.persist.set()
            return
        if event == "done" and session.get_datastore() == "running":
            self.controller.configure(snapshot(session), client=session.get_originator_name() != "carrier-controller")
            self.persist.set()
        elif event == "change":
            changes = list(session.get_changes("//."))
            if not changes:
                return
            if module not in RUNTIME_MODULES:
                self.refuse(session, "operation-not-supported", f"{module} is read-only on this O-RU")
            self.validate(session, snapshot(session))

    def lifecycle(self, xpath, kind, data, timestamp, private):
        if kind == "realtime":
            assert data["action"] in ("radio-stop", "reset")
            self.lifecycle_requests.put(data)

    def service_lifecycle(self, session, startup):
        reset = False
        while not self.lifecycle_requests.empty():
            request = self.lifecycle_requests.get_nowait()
            # The existing deactivation owner is the only writer of carrier active.
            self.controller.deactivate(carriers(snapshot(session)).keys(), session)
            self.controller.poll()
            startup.copy_config("running")
            self.persist.clear()
            reset |= request["action"] == "reset"
            with (self.state / "radio-lifecycle.jsonl").open("a") as receipt:
                receipt.write(json.dumps(dict(request, at=datetime.now(timezone.utc).isoformat())) + "\n")
        return reset

    def session_end(self, xpath, kind, data, timestamp, private):
        self.accounts.session_end(xpath, kind, data, timestamp, private)
        if kind == 'realtime':
            self.pm.release_owner(int(data['session-id']))

    def diagnostic_sample(self):
        # Structural allowlist: no raw log/configuration/address can enter a file.
        with self.controller.lock:
            active = sum(c.get("active") == "ACTIVE" for c in carriers(self.controller.config).values())
            faults = len(self.controller.faults)
        with self.pm.lock:
            counters = {name.lower(): sum(values.values())
                        for name, values in (self.pm.latest[1] if self.pm.latest else {}).items()}
        return dict(active_carriers=active, carrier_faults=faults, **counters)

    def file_notification(self, module, name, data):
        with self.connection.start_session() as session:
            session.notification_send('/' + module + ':' + name, data, strict=True)

    def pm_notification(self, data):
        with self.connection.start_session() as session:
            session.notification_send('/' + PM_MODULE + ':measurement-result-stats', data, strict=True)

    def poll_alarms(self):
        with self.controller.lock:
            faults = copy.deepcopy(self.controller.faults)
            objects = {key: carrier_path(key) for key in carriers(self.controller.config)}
        self.alarms.observe(self.sync.document(), faults, objects)

    def alarm_notification(self, data):
        with self.connection.start_session() as session:
            session.notification_send("/" + FM_MODULE + ":alarm-notif", data, strict=True)

    def sync_notification(self, name, data):
        with self.connection.start_session() as session:
            session.notification_send("/o-ran-sync:" + name, data, strict=True)


def account_identity(account, multi_operator=False):
    assert account["password_hash"].startswith("$6$") and account["name"] != "root"
    return {"o-ran-usermgmt:users": {"user": [{"name": account["name"], "account-type": "PASSWORD",
            "password": account["password_hash"].replace("/", "_"), "enabled": True}]},
            "ietf-netconf-acm:nacm": {"groups": {"group": [
                {"name": group, "user-name": [account["name"]] if group == "sudo" else []}
                for group in access_groups(multi_operator)]}}}


def install_modules(account, state, multi_operator=False):
    target_features = configured_features(multi_operator)
    env = dict(os.environ, NP2_MODULE_DIR=str(PREFIX / "share/yang/modules/netopeer2"),
               LN2_MODULE_DIR=str(PREFIX / "share/yang/modules/libnetconf2"), NP2_MODULE_PERMS="600",
               SYSREPOCTL_EXECUTABLE=str(PREFIX / "bin/sysrepoctl"))
    subprocess.run([str(PREFIX / "share/netopeer2/scripts/setup.sh")], env=env, check=True)
    # The vendored served set and closure are installed unchanged. Seed the
    # default account only when installing into a fresh repository.
    listing = subprocess.check_output([str(PREFIX / "bin/sysrepoctl"), "-l"], text=True)
    revisions, implemented_revisions = {}, {}
    for line in listing.splitlines():
        fields = [field.strip() for field in line.split("|")]
        if len(fields) < 3 or not fields[1][:4].isdigit():
            continue
        name, revision, flags = fields[:3]
        revisions[name] = max(revisions.get(name, ""), revision)
        if flags.startswith("I"):
            implemented_revisions[name] = max(implemented_revisions.get(name, ""), revision)
    for module, revision in STACK_MODULES.items():
        assert implemented_revisions.get(module, revisions.get(module, "")) >= revision, f"{module} requires revision >= {revision}"
    installed = {line.split("|")[0].strip() for line in listing.splitlines() if "| I" in line}
    command = [str(PREFIX / "bin/sysrepoctl"), "-s", str(YANG) + ":" + str(YANG / "submodules")]
    for path in sorted([*YANG.glob("*.yang"), *PRIVATE_YANG.glob("*.yang")]):
        # PM submodules are installed through their implementing parent.
        if path.name.startswith('o-ran-pm-'):
            continue
        module, revision = path.stem.split("@")
        assert module not in STACK_MODULES, f"stack-owned {module} must not be vendored"
        if module in revisions:
            assert revisions[module] == revision, f"{module} revision differs from {path.name}"
        if module not in installed:
            command += ["-i", str(path)]
            for feature in target_features.get(module, []):
                command += ["-e", feature]
    if "-i" in command:
        # o-ran-interfaces' user leafref implements its imported usermgmt;
        # its top-level must requires an enabled identity at installation.
        initial = state / "initial.json"
        initial.write_text(json.dumps(account_identity(account, multi_operator)))
        try:
            subprocess.run(command + (["-I", str(initial)] if "o-ran-usermgmt" not in installed else []), check=True)
        finally:
            initial.unlink()
    # Feature enabling is idempotent even when installed as an import earlier.
    listing_lines = subprocess.check_output([str(PREFIX / "bin/sysrepoctl"), "-l"], text=True).splitlines()
    def module_row(mod):
        return next(line for line in listing_lines if line.split("|", 1)[0].strip() == mod)
    for module, feat_list in target_features.items():
        row = module_row(module)
        for feature in feat_list:
            if feature not in row:
                subprocess.run([str(PREFIX / "bin/sysrepoctl"), "-c", module, "-e", feature], check=True)
    if not multi_operator and MULTI_OPERATOR in module_row("o-ran-wg4-features").rsplit("|", 1)[-1].split():
        subprocess.run([str(PREFIX / "bin/sysrepoctl"), "-c", "o-ran-wg4-features", "-d", MULTI_OPERATOR], check=True)


def configure_server(session, deployment, state):
    key = state / "ssh_host_rsa_key"
    if not key.exists():
        subprocess.run(["ssh-keygen", "-q", "-t", "rsa", "-b", "2048", "-m", "PEM",
                        "-N", "", "-f", str(key)], check=True)
    private = "".join(line for line in key.read_text().splitlines() if not line.startswith("---"))
    public = key.with_suffix(".pub").read_text().split()[1]
    session.replace_config({"keystore": {"asymmetric-keys": {"asymmetric-key": [{
        "name": "oru", "public-key-format": "ietf-crypto-types:ssh-public-key-format",
        "public-key": public, "private-key-format": "ietf-crypto-types:rsa-private-key-format",
        "cleartext-private-key": private}]}}}, "ietf-keystore", strict=True)
    settings = deployment["mplane"]
    ssh = {"ssh-server-parameters": {
        "server-identity": {"host-key": [{"name": "oru", "public-key": {"central-keystore-reference": "oru"}}]},
        "client-authentication": {"users": {"user": ssh_users(session.get_data(USERS).get("users", {}).get("user", []))}}}}
    listen = {**copy.deepcopy(ssh), "tcp-server-parameters": {
        "local-bind": [{"local-address": "0.0.0.0", "local-port": settings["ssh_port"]}]}}
    call_ssh = copy.deepcopy(ssh)
    call_ssh["ssh-server-parameters"]["client-authentication"] = {
        "libnetconf2-netconf-server:endpoint-reference": "ssh"}
    operations = session.get_data("/o-ran-operations:operational-info").get("operational-info", {})
    clients = [{"name": str(index), "endpoints": {"endpoint": [{"name": "controller", "ssh": {
        **copy.deepcopy(call_ssh), "tcp-client-parameters": {"remote-address": target["address"],
                                                      "remote-port": target.get("port", 4334)}}}]},
        "connection-type": {"persistent": {}},
        "reconnect-strategy": {"max-wait": operations["re-call-home-no-ssh-timer"], "max-attempts": 1}}
        for index, target in enumerate(settings["call_home"])]
    server = {"listen": {"endpoints": {"endpoint": [{"name": "ssh", "ssh": listen}]}}}
    if clients:
        server["call-home"] = {"netconf-client": clients}
    session.replace_config({"netconf-server": server}, "ietf-netconf-server", strict=True)


def management_generation(datastore, arguments, state, stop, runtime, cleanup):
    """Restart only management state/server; startup and synchronization are outside."""
    deployment = datastore.deployment
    restart = False
    with sysrepo.SysrepoConnection() as connection, connection.start_session() as session, \
            connection.start_session("startup") as startup, \
            Files(state, datastore.file_notification, datastore.diagnostic_sample) as files:
        datastore.connection = connection
        # sysrepo restores startup to running on repository initialization.
        session.copy_config("startup")
        datastore.accounts.initialize(session)
        operations = session.get_data("/o-ran-operations:operational-info").get("operational-info", {})
        if "max-call-home-attempts" not in operations:
            session.edit_batch({"operational-info": {
                "re-call-home-no-ssh-timer": deployment["mplane"]["retry_interval"],
                "max-call-home-attempts": deployment["mplane"]["max_call_home_attempts"]}}, "o-ran-operations", strict=True)
            session.apply_changes()
        configure_server(session, deployment, state)
        datastore.refresh_system_created(session)
        if not snapshot(session)[S].get("ptp-config", {}).get("accepted-clock-classes"):
            session.edit_batch({S: {"ptp-config": {"accepted-clock-classes": [
                {"clock-classes": value} for value in ACCEPTED_CLOCK_CLASSES]}}}, "o-ran-sync", strict=True)
            session.apply_changes()
        datastore.controller.boot(session)
        datastore.pm.configure(snapshot(session).get(PM, {}))
        if runtime["sync"] is None:
            sync_mode = deployment.get("sync_mode", "gpsdo_gm" if deployment.get("board") == "rfsoc4x2" else "ptp_slave")
            runtime["sync"] = SyncAuthority(deployment["network_interface"], state, datastore.platform,
                arguments.holdover_seconds, datastore.sync_notification, datastore.controller.set_condition,
                tai_utc_offset(datastore.calibration), sync_mode=sync_mode)
            cleanup.callback(runtime["sync"].stop)
        datastore.sync = runtime["sync"]
        datastore.sync.notify = datastore.sync_notification
        datastore.sync.set_condition = datastore.controller.set_condition
        datastore.sync.condition = object()  # Republish readiness to the new carrier owner.
        startup.copy_config("running")
        with session.get_ly_ctx() as ctx:
            modules = [module.name() for module in ctx if module.implemented() and any(
                not node.config_false() and node.nodetype() in (
                    libyang.SNode.CONTAINER, libyang.SNode.LIST, libyang.SNode.LEAF, libyang.SNode.LEAFLIST)
                for node in module)]
        for module in modules:
            if connection.get_module_ds_access(module, "running")[2] & 0o222:
                datastore.subscribe_changes(session, module, update=module == "o-ran-usermgmt")
                datastore.subscribe_changes(startup, module, update=module == "o-ran-usermgmt")
        for module, names in FILE_RPCS.items():
            for name in names:
                session.subscribe_rpc_call('/' + module + ':' + name, files.rpc, extra_info=True, strict=True)
        if datastore.swm is not None:
            for module, names in SWM_RPCS.items():
                for name in names:
                    session.subscribe_rpc_call('/' + module + ':' + name, datastore.swm.rpc, extra_info=True, strict=True)
        session.subscribe_rpc_call("/o-ran-usermgmt:chg-password", datastore.accounts.chg_password,
                                   extra_info=True, strict=True)
        session.subscribe_notification("ietf-netconf-notifications", "/ietf-netconf-notifications:netconf-session-end",
                                       datastore.session_end)
        session.subscribe_notification("siderix-radio-lifecycle", "/siderix-radio-lifecycle:radio-lifecycle",
                                       datastore.lifecycle)
        oper_roots = [
            ("ietf-hardware", "hardware"), ("ietf-interfaces", "interfaces"),
            ("o-ran-delay-management", "delay-management"),
            ("o-ran-module-cap", "module-capability"),
            ("o-ran-processing-element", "processing-elements"),
            (PM_MODULE, 'performance-measurement-objects'),
            (FM_MODULE, 'active-alarm-list'),
            ("o-ran-sync", "sync"),
            ("o-ran-uplane-conf", "user-plane-configuration"),
        ]
        if datastore.swm is not None:
            oper_roots.append((SWM_MODULE, SWM_ROOT))
        for module, root in oper_roots:
            session.subscribe_oper_data_request(module, f"/{module}:{root}", datastore.operational,
                                                oper_merge=True, strict=True, private_data=f"{module}:{root}")
        datastore.sync.poll(datastore.controller.config.get(S, {}))
        child = subprocess.Popen([str(PREFIX / "sbin/netopeer2-server"), "-d", "-v", "2",
            "-p", "netopeer2.pid"], cwd=state)
        try:
            while not stop.wait(0.1):
                if child.poll() is not None:
                    raise RuntimeError("netopeer2-server died: " + str(child.returncode))
                datastore.accounts.poll(session)
                if datastore.persist.is_set():
                    datastore.persist.clear()
                    startup.copy_config("running")
                datastore.sync.poll(datastore.controller.config.get(S, {}))
                datastore.controller.poll()
                datastore.pm.poll()
                files.poll()
                if datastore.swm is not None:
                    datastore.swm.poll()
                datastore.poll_alarms()
                if datastore.service_lifecycle(session, startup):
                    restart = True
                    break
        finally:
            try:
                datastore.controller.stop()
                if datastore.persist.is_set():
                    startup.copy_config("running")
            finally:
                if child.poll() is None:
                    child.terminate()
                try:
                    child.wait(timeout=15)
                except subprocess.TimeoutExpired:
                    child.kill()
                    child.wait(timeout=5)
        # The native owner sends lifecycle events synchronously. After its
        # workers exit, drain every concurrent reset request before unsubscribing.
        restart |= datastore.service_lifecycle(session, startup)
        assert child.returncode == 0, "netopeer2-server exited " + str(child.returncode)
    return restart


def serve(arguments):
    state = arguments.state.resolve()
    state.mkdir(parents=True, exist_ok=True, mode=0o700)
    os.environ["SYSREPO_REPOSITORY_PATH"] = str(state / "sysrepo")
    os.environ["SYSREPO_SHM_PREFIX"] = "oru_" + hashlib.sha256(str(state).encode()).hexdigest()[:24]
    os.environ["SYSREPO_PLUGINS_DIR"] = str(PREFIX / "lib/sysrepo/plugins")
    calibration = load(arguments.calibration, "siderix-nr-ru-calibration-v1")
    tai_utc_offset(calibration)  # Refused before startup-only hardware work.
    release = arguments.release.resolve() if arguments.release is not None else arguments.config.resolve().parent
    daemon = arguments.daemon.resolve()
    profile, choices = describe_radio(arguments.config, arguments.deployment, daemon, release)
    deployment = profile.deployment
    sync_override = getattr(arguments, "sync_mode", None) or os.environ.get("ORU_SYNC_MODE")
    if sync_override is not None:
        deployment["sync_mode"] = sync_override
    bus_override = getattr(arguments, "clockmatrix_bus", None) or os.environ.get("ORU_CLOCKMATRIX_BUS")
    if bus_override is not None:
        deployment["clockmatrix_bus"] = bus_override
    addr_override = getattr(arguments, "clockmatrix_addr", None) or os.environ.get("ORU_CLOCKMATRIX_ADDR")
    if addr_override is not None:
        deployment["clockmatrix_address"] = int(addr_override, 0) if isinstance(addr_override, str) else int(addr_override)
    platform = (Platform(release, state, deployment, calibration, arguments.radio_timeout)
                if deployment["datapath"] == "hardware" else None)
    runtime = {"sync": None}
    stop = threading.Event()
    for signum in (signal.SIGTERM, signal.SIGINT):
        signal.signal(signum, lambda *_: stop.set())
    swm_root = Path(os.environ.get("ORU_SWM_ROOT", str(state / "software-slots")))
    multi_operator = bool(deployment["mplane"].get("multi_operator", False)) or os.environ.get("ORU_MULTI_OPERATOR", "0") == "1"
    with ExitStack() as cleanup:
        # ONLY cold startup can load the FPGA, program clocks or initialize RFDC.
        if platform:
            cleanup.callback(platform.stop)
            platform.start()
        swm = SoftwareManager(swm_root, release, daemon)
        cleanup.callback(swm.close)
        install_modules(deployment["mplane"]["default_account"], state, multi_operator=multi_operator)
        generation = 0
        while not stop.is_set():
            if generation > 0:
                swm.apply_boot_activation()
            generation += 1
            datastore = RuDatastore(profile, choices, calibration, state, daemon, release, arguments, platform,
                                    swm=swm, multi_operator=multi_operator)
            swm.notify = datastore.file_notification
            if not management_generation(datastore, arguments, state, stop, runtime, cleanup):
                break
    return 0


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    sub = parser.add_subparsers(dest="command", required=True)
    start = sub.add_parser("serve")
    start.add_argument("--deployment", type=Path, required=True)
    start.add_argument("--config", type=Path, required=True)
    start.add_argument("--release", type=Path, help="Prepared physical board release when the active carrier catalog is separate")
    start.add_argument("--calibration", type=Path, default=_RU / "ru_calibration.json")
    start.add_argument("--state", type=Path, required=True)
    start.add_argument("--daemon", type=Path, default=_RU / "ru_daemon")
    start.add_argument("--radio-timeout", type=float, default=120)
    start.add_argument("--holdover-seconds", type=float, default=0,
                       help="qualified holdover duration; 0 disables holdover (v22 has no YANG timer leaf)")
    start.add_argument("--sync-mode", choices=("gpsdo_gm", "clockmatrix"), default=None,
                       help="override RFSoC 4x2 sync mode (gpsdo_gm or clockmatrix)")
    start.add_argument("--clockmatrix-bus", default=None,
                       help="ClockMatrix I2C bus in clockmatrix mode (auto or integer)")
    start.add_argument("--clockmatrix-addr", default=None,
                       help="ClockMatrix 7-bit I2C address in clockmatrix mode (default 0x5b)")
    start.add_argument("--record", type=Path)
    return serve(parser.parse_args())


if __name__ == "__main__":
    raise SystemExit(main())
