#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Build a read-only NR carrier contract and configure an O-RU over NETCONF."""
import argparse
import json
import shlex
import sys
import time
from dataclasses import dataclass
from pathlib import Path

sys.path[:0] = [str(Path(__file__).resolve().parent / "mplane"),
                 str(Path(__file__).resolve().parent.parent / "mplane")]
import client  # noqa: E402
from client import each, mac_of  # noqa: E402  mac_of: the one reader of a port's kernel address.

RU = Path(__file__).resolve().parent.parent / "ru"
# Releases install this tool beside the same deployment authority; source
# checkouts keep it under tools/ and the authority under ru/.
if Path(__file__).resolve().with_name("ru_deployment.json").is_file():
    RU = Path(__file__).resolve().parent


def fronthaul_identity(du_interface=None, du_mac=None):
    """The DU reads its own interface; the RU's MAC comes from NETCONF."""
    identity = {}
    if du_interface:
        identity["network_interface"] = du_interface
    if du_mac or du_interface:
        identity["du_mac_addr"] = du_mac or mac_of(du_interface)
    return identity

# TS 38.101-1 Table 5.3.2-1: transmission bandwidth configuration N_RB for FR1,
# keyed [SCS kHz][channel bandwidth MHz]. Only the entries a deployable carrier
# uses are listed; an unlisted (SCS, BW) pair is rejected rather than guessed.
N_RB_FR1 = {
    15: {5: 25, 10: 52, 15: 79, 20: 106, 25: 133, 30: 160, 40: 216, 50: 270},
    30: {5: 11, 10: 24, 15: 38, 20: 51, 25: 65, 30: 78, 40: 106, 50: 133,
         60: 162, 70: 189, 80: 217, 90: 245, 100: 273},
    60: {10: 11, 15: 18, 20: 24, 25: 31, 30: 38, 40: 51, 50: 65, 60: 79,
         70: 93, 80: 107, 90: 121, 100: 135},
}


# TS 38.104 Tables 5.4.2.1-1, 5.4.2.3-1 and 5.2-1.
GLOBAL_RASTER = ((0, 599999, 0, 5_000), (600000, 2016666, 3_000_000_000, 15_000),
                 (2016667, 3279165, 24_250_080_000, 60_000))
RF_BANDS = {48: (636667, 646666, 3550, 3700), 78: (620000, 653333, 3300, 3800)}


def arfcn_to_hz(arfcn):
    for first, last, base, step in GLOBAL_RASTER:
        if first <= arfcn <= last:
            return base + step * (arfcn - first)
    raise ValueError(f"NR-ARFCN {arfcn} is outside the defined global raster")


def hz_to_arfcn(hz):
    for first, last, base, step in GLOBAL_RASTER:
        delta, remainder = divmod(hz - base, step)
        if not remainder and 0 <= delta <= last - first:
            return first + delta
    raise ValueError(f"center-of-channel-bandwidth {hz} Hz is off the NR raster")


def fft_size(n_rb):
    """Software policy: smallest power of two covering the occupied band."""
    occupied = n_rb * 12
    size = 1
    while size < occupied:
        size <<= 1
    return size


def require_rf_channel(band, arfcn, scs, bw, *, require_known=False):
    """Check the authored channel on the supported FR1 bands' raster and passband."""
    if band not in RF_BANDS:
        assert not require_known, f"No RF channel rule for n{band}"
        return
    first, last, low_mhz, high_mhz = RF_BANDS[band]
    center = arfcn_to_hz(arfcn)
    assert first <= arfcn <= last and (scs != 30 or arfcn % 2 == 0)
    assert low_mhz * 10**6 <= center - bw * 500_000
    assert center + bw * 500_000 <= high_mhz * 10**6


def operating_spectrum(carrier, passband):
    if passband is None:
        return (carrier["center_freq_hz"],) * 2
    _, _, low_mhz, high_mhz = RF_BANDS[carrier["band"]]
    low, high = passband
    assert type(low) is int and type(high) is int and 0 < low < high
    return max(low, low_mhz * 1_000_000), min(high, high_mhz * 1_000_000)


def operating_arfcn(carrier, center_hz, passband):
    if passband is None:
        if center_hz != carrier["center_freq_hz"]:
            raise ValueError(f"center-of-channel-bandwidth must equal {carrier['center_freq_hz']}")
        return carrier["dl_arfcn"]
    arfcn = hz_to_arfcn(center_hz)
    width = carrier["channel_bandwidth_mhz"]
    low, high = operating_spectrum(carrier, passband)
    if center_hz - width * 500_000 < low or center_hz + width * 500_000 > high:
        raise ValueError(f"the {width} MHz channel at {center_hz} Hz exceeds the supported RF passband")
    try:
        require_rf_channel(carrier["band"], arfcn, carrier["scs_khz"], width, require_known=True)
    except AssertionError as exc:
        raise ValueError(f"center-of-channel-bandwidth {center_hz} Hz is off the channel raster for n{carrier['band']}") from exc
    return arfcn


def derive_carrier(cell, data_fft=None):
    scs = int(cell["common_scs"])
    bw = int(cell["channel_bandwidth_MHz"])
    if scs not in N_RB_FR1 or bw not in N_RB_FR1[scs]:
        raise ValueError(f"no FR1 N_RB for SCS={scs} kHz, BW={bw} MHz")
    n_rb = N_RB_FR1[scs][bw]
    nfft = fft_size(n_rb) if data_fft is None else data_fft
    assert nfft >= 12 * n_rb and nfft & (nfft - 1) == 0, "FFT must cover the active resource grid"
    band, arfcn = int(cell["band"]), int(cell["dl_arfcn"])
    require_rf_channel(band, arfcn, scs, bw)
    # Baseband sample rate is the transform size times the subcarrier spacing:
    # 4096 * 30 kHz = 122.88 Msps at 100 MHz / 30 kHz, 1024 * 30 kHz = 30.72 Msps
    # at 20 MHz. This is the baseband sample rate, not the compute clock or
    # physical converter rate.
    sample_rate = nfft * scs * 1000
    return {
        "band": band,
        "dl_arfcn": arfcn,
        "center_freq_hz": arfcn_to_hz(arfcn),
        "scs_khz": scs,
        "numerology": (scs // 15).bit_length() - 1,
        "channel_bandwidth_mhz": bw,
        "n_rb": n_rb,
        "fft_size": nfft,
        "cyclic_prefix": "normal",
        "sample_rate_hz": sample_rate,
        "nof_antennas_dl": int(cell["nof_antennas_dl"]),
        "nof_antennas_ul": int(cell["nof_antennas_ul"]),
        "pci": int(cell.get("pci", 0)),
        **{key: int(value) for key, value in cell.get("pdcch", {}).get("common", {}).items()
           if key in ("coreset0_index", "ss0_index")},
    }


def derive_tdd(cell):
    """The slot-level DL/special/UL pattern from `tdd_ul_dl_cfg`.

    OCUDU gives the pattern as `nof_dl_slots` fully-DL slots, one special slot
    carrying `nof_dl_symbols` DL then `nof_ul_symbols` UL (the rest guard), then
    `nof_ul_slots` fully-UL slots. The period in slots is their sum plus the
    special slot; `dl_ul_tx_period` states it independently and must agree.
    """
    tdd = cell["tdd_ul_dl_cfg"]
    dl_slots = int(tdd["nof_dl_slots"])
    ul_slots = int(tdd["nof_ul_slots"])
    dl_syms = int(tdd.get("nof_dl_symbols", 0))
    ul_syms = int(tdd.get("nof_ul_symbols", 0))
    has_special = (dl_syms + ul_syms) > 0
    period_slots = dl_slots + ul_slots + (1 if has_special else 0)
    declared = int(tdd["dl_ul_tx_period"])
    if declared != period_slots:
        raise ValueError(
            f"tdd dl_ul_tx_period={declared} disagrees with the slot counts "
            f"({dl_slots} DL + special + {ul_slots} UL = {period_slots})")
    slots = ["D"] * dl_slots
    if has_special:
        slots.append("S")
    slots += ["U"] * ul_slots
    return {
        "period_slots": period_slots,
        "nof_dl_slots": dl_slots,
        "nof_ul_slots": ul_slots,
        "special_slot_dl_symbols": dl_syms,
        "special_slot_ul_symbols": ul_syms,
        "slot_pattern": "".join(slots),
    }


def derive_eaxc(ru_cell, carrier, prach_ports):
    """Author the DU's active full eAxC IDs in logical antenna order."""
    active = {}
    for direction in ("dl", "ul", "prach"):
        ports = list(ru_cell[f"{direction}_port_id"])
        count = carrier[f"nof_antennas_{'ul' if direction == 'prach' else direction}"]
        assert count > 0, "antenna count must be positive"
        assert len(ports) == count if direction == "dl" else len(ports) >= count, \
            f"{direction} eAxC count disagrees with requested antennas"
        assert len(set(ports)) == len(ports) and all(0 <= p <= 0xffff for p in ports), \
            f"{direction} eAxC IDs must be distinct 16-bit values"
        if direction == "prach":
            assert len(ports) >= len(prach_ports), "insufficient configured PRACH eAxCs"
        # OCUDU ofh_factories.cpp::generate_receiver_config activates the first
        # nof_antennas_ul entries; extra configured receive flows are discarded.
        active[f"{direction}_ports"] = ports[:count]
    return active


def bandwidth_profiles(image):
    """Operating carriers on the image's fixed sampling and converter clocks."""
    if "selectable_bandwidths_mhz" not in image:
        return {}
    widths = image["selectable_bandwidths_mhz"]
    c = image["carrier"]
    assert isinstance(widths, list) and all(type(width) is int for width in widths)
    assert len(widths) >= 2 and widths == sorted(set(widths)) and set(widths) <= {20, 40, 100}
    assert widths[-1] == c["channel_bandwidth_mhz"] == 100 and c["scs_khz"] == 30
    assert c["n_rb"] == N_RB_FR1[30][100] and c["fft_size"] == image["prach"]["fft_size"] == 4096
    assert c["sample_rate_hz"] == c["fft_size"] * c["scs_khz"] * 1000
    base = {key: value for key, value in image.items() if key != "selectable_bandwidths_mhz"}
    return {width: {**base, "carrier": {**c, "channel_bandwidth_mhz": width, "n_rb": N_RB_FR1[c["scs_khz"]][width]}}
            for width in widths}


def delay_profile(capability, cell):
    """The O-RU's own delay capability, in nanoseconds, out of its `<get>`."""
    delay = capability["o-ran-delay:delay-management"]
    width, scs = int(cell["channel_bandwidth_MHz"]), int(cell["common_scs"])
    matches = [row for row in each(delay, "o-ran-delay:bandwidth-scs-delay-state")
               if int(row["o-ran-delay:bandwidth"]) == width * 1000
               and int(row["o-ran-delay:subcarrier-spacing"]) == scs * 1000]
    if len(matches) != 1:
        raise ValueError(f"expected one O-RU delay profile for {width} MHz at {scs} kHz SCS, found {len(matches)}")
    profile = matches[0]["o-ran-delay:ru-delay-profile"]
    return {key.rpartition(":")[2].replace("-", "_"): int(value) for key, value in profile.items()}


def uplink_advance_ns(n_ta_offset_tc):
    """TS 38.211 4.3.1 N_TA,offset in nanoseconds, as the O-RU rounds it.

    Matches `ocudu::phy_time_unit::to_nearest_samples`, which rounds a half
    away from zero, so the two sides agree on every defined N_TA,offset.
    """
    return int(n_ta_offset_tc * 10**9 / (15000 * 2048 * 64) + 0.5)


def tcp_advance_dl(windows):
    """CUS Annex B, Table B.1-2 uses the same time unit as the window bounds."""
    advance = windows["t2a_min_cp_dl"] - windows["t2a_min_up"]
    assert advance >= 0, "DL control must precede its user data"
    return advance


def ru_delay_profile(windows):
    """Project deployment microseconds to the o-ran-delay-management nanosecond leaves."""
    advance = tcp_advance_dl(windows)
    assert windows["t2a_max_cp_dl"] >= windows["t2a_max_up"] + advance, \
        "DL control window must admit Tcp_adv_dl over the entire user-plane window"
    bounds = ("t2a_min_up", "t2a_max_up", "t2a_min_cp_dl", "t2a_max_cp_dl",
              "ta3_min", "ta3_max", "t2a_min_cp_ul", "t2a_max_cp_ul")
    return {**{leaf: windows[leaf] * 1000 for leaf in bounds}, "tcp_adv_dl": advance * 1000}


def du_windows(profile, transport, n_ta_offset_tc):
    """The widest O-DU windows the O-RU's advertised capability admits, in us.

    The O-DU derives its windows; the O-RU sees only its own delay profile.
    a transmission that leaves inside [T1a_min, T1a_max] before the air time and
    takes between T12_min and T12_max must land inside the O-RU's [T2a_min,
    T2a_max], and the O-RU's Ta3 transmission must land inside the O-DU's Ta4.
    Uplink windows are referenced to the uplink air time, N_TA,offset earlier.
    """
    profile = {**profile, **transport}
    advance = uplink_advance_ns(n_ta_offset_tc)
    earliest = lambda bound: (bound + profile["t12_min"]) // 1000  # noqa: E731
    latest = lambda bound: -(-(bound + profile["t12_max"]) // 1000)  # noqa: E731
    windows = {
        "t1a_max_cp_dl": earliest(profile["t2a_max_cp_dl"]),
        "t1a_min_cp_dl": latest(profile["t2a_min_cp_dl"]),
        "t1a_max_cp_ul": earliest(profile["t2a_max_cp_ul"] + advance),
        "t1a_min_cp_ul": latest(profile["t2a_min_cp_ul"] + advance),
        "t1a_max_up": earliest(profile["t2a_max_up"]),
        "t1a_min_up": latest(profile["t2a_min_up"]),
        "ta4_max": -(-(profile["ta3_max"] - advance + profile["t34_max"]) // 1000),
        "ta4_min": (profile["ta3_min"] - advance + profile["t34_min"]) // 1000,
    }
    # OCUDU accepts 0..1960 us and requires a window longer than one symbol.
    for low, high in (("t1a_min_cp_dl", "t1a_max_cp_dl"), ("t1a_min_cp_ul", "t1a_max_cp_ul"),
                      ("t1a_min_up", "t1a_max_up"), ("ta4_min", "ta4_max")):
        assert 0 <= windows[low] < windows[high] <= 1960, \
            f"the O-RU's advertised capability admits no O-DU window for {low}/{high}"
    return windows


def n_ta_offset(band):
    # OCUDU band_helper::get_ta_offset, FR1 without LTE-NR coexistence.
    return 25600 if band <= 104 or band in (255, 256) else 13792


# Transport defaults have the same deployment authority as static generation.
DEFAULT_TRANSPORT = {key: value for key, value in
    json.loads((RU / "ru_deployment.json").read_text())["fronthaul"]["transport_ns"].items() if key != "status"}


@dataclass(frozen=True)
class Fronthaul:
    """Deployment inputs shared by the offline DU and RU projections."""
    du_interface: str
    du_mac: str
    du_adapter: str
    du_driver: str
    du_port_count: int
    line_rate_mbps: int
    autoneg: bool
    vlan: int
    mtu: int
    dl_ports: list[int]
    ul_ports: list[int]
    prach_ports: list[int]
    static_compr_hdr: bool
    iq_scaling: float
    transport_ns: dict[str, int | str]

    def __post_init__(self):
        assert isinstance(self.du_port_count, int) and self.du_port_count > 0
        assert isinstance(self.line_rate_mbps, int) and self.line_rate_mbps > 0
        assert isinstance(self.autoneg, bool)
        assert all(isinstance(v, str) and v and not any(c in v for c in "\r\n")
                   for v in (self.du_interface, self.du_adapter, self.du_driver))
        assert isinstance(self.vlan, int) and 0 <= self.vlan <= 4094
        assert isinstance(self.mtu, int) and 1500 <= self.mtu <= 9600
        assert isinstance(self.static_compr_hdr, bool)
        assert self.transport_ns["status"] in ("unmeasured", "measured")
        for direction in ("12", "34"):
            low, high = (self.transport_ns[f"t{direction}_{bound}"] for bound in ("min", "max"))
            assert isinstance(low, int) and isinstance(high, int) and 0 <= low <= high


def generate(config, deployment, bandwidth_mhz=None, *, dl_arfcn=None, rf_passband_hz=None):
    """One carrier/deployment authority -> DU YAML and daemon activation.

    Runtime NETCONF remains authoritative on a managed RU. This static path is
    for an unmanaged peer, including the x86 software bring-up.
    """
    assert deployment["format"] == "siderix-nr-ru-deployment-v5", "expected deployment v5"
    profiles = bandwidth_profiles(config)
    width = config["carrier"]["channel_bandwidth_mhz"] if bandwidth_mhz is None else bandwidth_mhz
    if profiles:
        if width not in profiles:
            raise ValueError(f"unsupported channel bandwidth {width} MHz")
        config = profiles[width]
    elif width != config["carrier"]["channel_bandwidth_mhz"]:
        raise ValueError(f"fixed carrier does not support {width} MHz")
    c = config["carrier"]
    if rf_passband_hz is not None and not profiles:
        raise ValueError("frequency selection requires a selectable radio image")
    center = c["center_freq_hz"] if dl_arfcn is None else arfcn_to_hz(dl_arfcn)
    arfcn = operating_arfcn(c, center, rf_passband_hz)
    config = dict(config, carrier=dict(c, dl_arfcn=arfcn, center_freq_hz=center))
    f = Fronthaul(**deployment["fronthaul"])
    c, t, p, codec = (config[key] for key in ("carrier", "tdd", "prach", "compression"))
    cell = {"dl_arfcn": c["dl_arfcn"], "band": c["band"],
        "channel_bandwidth_MHz": c["channel_bandwidth_mhz"], "common_scs": c["scs_khz"],
        "pci": c["pci"], "nof_antennas_dl": c["nof_antennas_dl"], "nof_antennas_ul": c["nof_antennas_ul"],
        "prach": {"prach_config_index": p["config_index"], "prach_root_sequence_index": p["root_sequence_index"],
                  "zero_correlation_zone": p["zero_correlation_zone"]},
        "tdd_ul_dl_cfg": {"dl_ul_tx_period": t["period_slots"], "nof_dl_slots": t["nof_dl_slots"],
            "nof_ul_slots": t["nof_ul_slots"], "nof_dl_symbols": t["special_slot_dl_symbols"],
            "nof_ul_symbols": t["special_slot_ul_symbols"]}}
    common = {key: c[key] for key in ("coreset0_index", "ss0_index") if key in c}
    if common:
        cell["pdcch"] = {"common": common}
    rc = {"network_interface": f.du_interface, "du_mac_addr": f.du_mac,
          "ru_mac_addr": deployment["port_mac"], "mtu": f.mtu,
          "vlan_tag_cp": f.vlan, "vlan_tag_up": f.vlan,
          **{f"{kind}_port_id": getattr(f, kind + "_ports") for kind in ("dl", "ul", "prach")}}
    advance = n_ta_offset(c["band"])
    transport = {key: f.transport_ns[key] for key in DEFAULT_TRANSPORT}
    profile = ru_delay_profile(deployment["windows_us"])
    radio = {"is_prach_cp_enabled": True, "cplane_prach_fft_len": p["fft_size"],
        **{f"compr_{field}_{kind}": codec[field] for kind in ("dl", "ul", "prach")
           for field in ("method", "bitwidth")},
        "enable_ul_static_compr_hdr": f.static_compr_hdr, "enable_dl_static_compr_hdr": f.static_compr_hdr,
        "iq_scaling": f.iq_scaling, **du_windows(profile, transport, advance), "cells": [rc]}
    gnb = {"cell_cfg": cell, "ru_ofh": radio}
    assert build(gnb, data_fft=c["fft_size"]) == config, "carrier build facts disagree with their standardized derivation"
    ports = derive_eaxc(rc, c, [])
    activation = {"format": "siderix-nr-ru-activation-v1", "du_mac": f.du_mac,
        "vlan": f.vlan, "mtu": f.mtu, "n_ta_offset_tc": advance,
        "endpoints": {f"{prefix}{index}": {"active": True, "eaxc": eaxc,
            "compression": {**codec, "static": f.static_compr_hdr}}
            for kind, prefix in (("dl", "tx"), ("ul", "rx"), ("prach", "prach"))
            for index, eaxc in enumerate(ports[kind + "_ports"])}}
    if profiles:
        activation["channel_bandwidth_mhz"] = width
    if rf_passband_hz is not None:
        activation["center_freq_hz"] = center
    return gnb, activation


def du_link_setup(deployment):
    """Kernel/socket link setup; hardware pin/DPLL programming stays a bench gate."""
    f = Fronthaul(**deployment["fronthaul"])
    fec = {"off": "off", "rs-fec": "rs"}[deployment["fronthaul_fec"]]
    return f'''#!/usr/bin/env bash
# Generated by sw/du/oran_config.py generate; edit sw/ru/ru_deployment.json.
# {f.du_adapter}; driver inventory: {f.du_driver}; selected interface at {f.line_rate_mbps / 1000:g}G; OCUDU sockets.
# Requests below are not a link/PTP qualification; verify state readback before testing.
set -euo pipefail
interface={shlex.quote(f.du_interface)}
ethtool -i "$interface" || true  # Inventory only; no driver-name gate.
ip link set dev "$interface" down
ip link set dev "$interface" address {shlex.quote(f.du_mac)} mtu {f.mtu}
ethtool -s "$interface" speed {f.line_rate_mbps} duplex full autoneg {"on" if f.autoneg else "off"}
ethtool --set-fec "$interface" encoding {fec}
ip link set dev "$interface" up
'''



@dataclass(frozen=True)
class EndToEnd:
    """Lab core/UE inputs live in the same deployment as the fronthaul."""
    open5gs_version: str
    mcc: str
    mnc: str
    tac: int
    sst: int
    sd: int | None
    dnn: str
    gnb_addr: str
    amf_addr: str
    upf_addr: str
    nrf_uri: str
    ue_subnet: str
    ue_gateway: str
    dns: str
    subscriber: dict

    def __post_init__(self):
        import ipaddress
        import re
        from urllib.parse import urlparse
        assert self.open5gs_version == '2.7.7', 'review the Open5GS schema before changing its pin'
        assert re.fullmatch(r'[0-9]{3}', self.mcc) and re.fullmatch(r'[0-9]{2,3}', self.mnc)
        assert type(self.tac) is int and 0 < self.tac < 0x1000000
        assert type(self.sst) is int and 0 <= self.sst <= 255
        assert self.sd is None or type(self.sd) is int and 0 <= self.sd <= 0xffffff
        assert re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9.-]{0,99}', self.dnn)
        network = ipaddress.ip_network(self.ue_subnet)
        assert network.version == 4 and ipaddress.ip_address(self.ue_gateway) in network
        for address in (self.gnb_addr, self.amf_addr, self.upf_addr, self.dns):
            assert ipaddress.ip_address(address).version == 4
        assert all(ipaddress.ip_address(address) not in network for address in (self.gnb_addr,self.amf_addr,self.upf_addr))
        uri = urlparse(self.nrf_uri)
        assert uri.scheme in ('http','https') and uri.hostname and uri.port
        sim = self.subscriber
        assert set(sim) == {'imsi','k','opc','amf'}
        assert re.fullmatch(r'[0-9]{15}', sim['imsi']) and sim['imsi'].startswith(self.mcc+self.mnc)
        assert re.fullmatch(r'[0-9A-Fa-f]{4}', sim['amf'])
        assert (sim['k'] is None) == (sim['opc'] is None)
        assert sim['k'] is None or all(re.fullmatch(r'[0-9A-Fa-f]{32}', sim[k]) for k in ('k','opc'))


def e2e_views(config, deployment):
    """Projection only: no core service, subscriber or network is installed."""
    import copy
    e = EndToEnd(**deployment['e2e'])
    gnb, _ = generate(config, deployment)
    plmn = {'mcc':e.mcc, 'mnc':e.mnc}
    slice_core = {'sst':e.sst, **({'sd':format(e.sd,'06x')} if e.sd is not None else {})}
    slice_gnb = {'sst':e.sst, **({'sd':e.sd} if e.sd is not None else {})}
    gnb['cell_cfg'].update(plmn=e.mcc+e.mnc, tac=e.tac)
    gnb['cu_cp'] = {'amf':{'addrs':e.amf_addr,'port':38412,'bind_addrs':e.gnb_addr,
        'supported_tracking_areas':[{'tac':e.tac,'plmn_list':[{'plmn':e.mcc+e.mnc,'tai_slice_support_list':[slice_gnb]}]}]}}
    gnb['cu_up'] = {'ngu':{'socket':[{'bind_addr':e.gnb_addr}]}}
    session = {'subnet':e.ue_subnet,'gateway':e.ue_gateway,'dnn':e.dnn}
    overlays = {
        'amf':{'ngap':{'server':[{'address':e.amf_addr}]},
               'guami':[{'plmn_id':plmn,'amf_id':{'region':2,'set':1}}],
               'tai':[{'plmn_id':plmn,'tac':e.tac}],
               'plmn_support':[{'plmn_id':plmn,'s_nssai':[slice_core]}]},
        'smf':{'pfcp':{'client':{'upf':[{'address':e.upf_addr}]}},
               'session':[session],'dns':[e.dns],
               'info':[{'s_nssai':[{**slice_core,'dnn':[e.dnn]}]}]},
        'upf':{'pfcp':{'server':[{'address':e.upf_addr}]},
               'gtpu':{'server':[{'address':e.upf_addr}]},'session':[session]},
        'nrf':{'serving':[{'plmn_id':plmn}]},
        'nssf':{'sbi':{'client':{'nsi':[{'uri':e.nrf_uri,'s_nssai':slice_core}]}}}}
    provisioning = {**copy.deepcopy(e.subscriber),'plmn':e.mcc+e.mnc,'dnn':e.dnn,
        's_nssai':slice_core,'pdu_type':'IPv4','5qi':9,
        'status':'INPUTS_SUPPLIED_NOT_PROVISIONED' if e.subscriber['k'] else 'BLOCKED_MISSING_SIM_KEYS'}
    ue = {'preferred':'COTS 5G-SA UE supporting this carrier and a programmable test SIM',
          'band':config['carrier']['band'],'scs_khz':config['carrier']['scs_khz'],
          'bandwidth_mhz':config['carrier']['channel_bandwidth_mhz'],'duplex':'TDD',
          'srsue_qualified':False,
          'srsue_reason':f"No qualified n{config['carrier']['band']}/30-kHz TDD profile; documented legacy SA srsUE uses 15-kHz FDD. Do not change the RU carrier to claim UE compatibility.",
          'core_schema':'Open5GS '+e.open5gs_version,'attach_test':'NOT RUN'}
    return gnb, overlays, provisioning, ue


def merge_core(base, overlay):
    """Map keys merge, lists replace: retain the installed SBI/security defaults."""
    import copy
    result=copy.deepcopy(base)
    for key,value in overlay.items():
        if isinstance(value,dict):
            assert key not in result or isinstance(result[key],dict), 'core config type differs: '+key
            result[key]=merge_core(result.get(key,{}),value)
        else: result[key]=copy.deepcopy(value)
    return result


def write_e2e(config, deployment, output, base_dir=None):
    import os
    import yaml
    gnb, overlays, sim, ue = e2e_views(config,deployment)
    output=Path(output);output.mkdir(mode=0o700)
    gnb['log']={'filename':str(output/'gnb-sa.log'),'all_level':'info'}
    gnb['pcap']={'ngap_enable':True,'ngap_filename':str(output/'ngap.pcap')}
    files={'gnb-sa.yml':gnb,'sim-provisioning.json':sim,'ue-plan.json':ue}
    for component,overlay in overlays.items():
        content={component:overlay}
        if base_dir:
            base=yaml.safe_load((Path(base_dir)/(component+'.yaml')).read_text())
            assert component in base and isinstance(base[component],dict)
            content=merge_core(base,content)
        files[component+('.yaml' if base_dir else '.overlay.yaml')]=content
    for name,content in files.items():
        # Remove shared Python identities: libyaml consumers need no YAML aliases.
        plain=json.loads(json.dumps(content))
        text=json.dumps(plain,indent=2)+'\n' if name.endswith('.json') else yaml.safe_dump(plain,sort_keys=False)
        with os.fdopen(os.open(output/name,os.O_WRONLY|os.O_CREAT|os.O_EXCL,0o600),'w') as f:f.write(text)
    return output


def generate_main(argv):
    import yaml
    ap = argparse.ArgumentParser(description="Generate both static peers from RU carrier/deployment JSON")
    ap.add_argument("--config", type=Path, default=RU / "ru_config.json")
    ap.add_argument("--bandwidth-mhz", type=int, help="operating channel width on the selected image")
    ap.add_argument("--dl-arfcn", type=int, help="operating NR-ARFCN for the TDD carrier")
    ap.add_argument("--hardware", type=Path, help="prepared oru_hardware.json describing the installed RF passband")
    ap.add_argument("--deployment", type=Path, default=RU / "ru_deployment.json")
    ap.add_argument("--gnb-out", type=Path, default=RU.parent / "configs/gnb_20mhz.yml")
    ap.add_argument("--activation-out", type=Path, default=RU / "test/activation.json")
    ap.add_argument("--link-out", type=Path, help="also emit kernel/socket DU link setup; never execute it")
    ap.add_argument("--e2e-out", type=Path, help="new directory for Open5GS/SA/COTS UE projection")
    ap.add_argument("--open5gs-base", type=Path, help="merge overlays into installed vendor defaults; never install them")
    args = ap.parse_args(argv)
    assert not args.open5gs_base or args.e2e_out
    deployment = json.loads(args.deployment.read_text())
    image = json.loads(args.config.read_text())
    hardware = json.loads(args.hardware.read_text()) if args.hardware else {}
    gnb, activation = generate(image, deployment, args.bandwidth_mhz, dl_arfcn=args.dl_arfcn,
                               rf_passband_hz=hardware.get("rf_passband_hz"))
    f = Fronthaul(**deployment["fronthaul"])
    args.gnb_out.parent.mkdir(parents=True, exist_ok=True)
    args.gnb_out.write_text("# Generated by sw/du/oran_config.py generate; edit sw/ru/ru_config.json / sw/ru/ru_deployment.json.\n" +
                            f"# DU: {f.du_adapter}, inventory driver {f.du_driver}, kernel sockets, {f.line_rate_mbps / 1000:g}G, " +
                            f"FEC {deployment['fronthaul_fec']}, autoneg {'on' if f.autoneg else 'off'}.\n" +
                            yaml.safe_dump(gnb, sort_keys=False))
    args.activation_out.parent.mkdir(parents=True, exist_ok=True)
    args.activation_out.write_text(json.dumps(activation, indent=2) + "\n")
    if args.e2e_out:
        config = build(gnb, data_fft=image["carrier"]["fft_size"])
        write_e2e(config,deployment,args.e2e_out,args.open5gs_base)
    if args.link_out:
        args.link_out.parent.mkdir(parents=True, exist_ok=True)
        args.link_out.write_text(du_link_setup(deployment))
        args.link_out.chmod(0o755)
    return 0


def build(gnb, *, data_fft=None):
    cell, ru = gnb["cell_cfg"], gnb["ru_ofh"]
    assert len(ru["cells"]) == 1, "one carrier contract requires one ru_ofh cell"
    assert not ru.get("gps_alpha") and not ru.get("gps_beta"), "GPS alpha/beta are unsupported"
    codec = {"method": ru["compr_method_dl"], "bitwidth": int(ru["compr_bitwidth_dl"])}
    assert codec["method"] == "bfp"
    for plane in ("ul", "prach"):
        assert ru[f"compr_method_{plane}"] == codec["method"] and int(ru[f"compr_bitwidth_{plane}"]) == codec["bitwidth"], \
            "one build codec serves all planes"
    return {"format": "siderix-nr-carrier-v1", "carrier": derive_carrier(cell, data_fft), "tdd": derive_tdd(cell),
        "compression": codec, "prach": {
            "fft_size": int(ru["cells"][0].get("cplane_prach_fft_len", ru.get("cplane_prach_fft_len", 4096))),
            "config_index": int(cell["prach"]["prach_config_index"]),
            "root_sequence_index": int(cell["prach"]["prach_root_sequence_index"]),
            "zero_correlation_zone": int(cell["prach"]["zero_correlation_zone"])}}


def edit(peer, data, replace=None):
    import xml.etree.ElementTree as ET
    root = client.to_xml("nc:config", data)
    if replace:
        root.find(replace, client.NS).set(f"{{{client.BASE}}}operation", "replace")
    peer.edit_config(target="running", config=ET.tostring(root, encoding="unicode"))


def set_active(peer, names, active):
    u = "o-ran-uplane-conf:"
    edit(peer, {u + "user-plane-configuration": {u + f"{direction}-array-carriers": [
        {u + "name": name, u + "active": active} for name in entries]
        for direction, entries in names.items()}})


def running_config(capability, gnb, transport):
    """Client edit; the O-RU change callback is the capability validator."""
    u, i, e, d = "o-ran-uplane-conf:", "if:", "o-ran-elements:", "o-ran-delay:"
    cell, ru = gnb["cell_cfg"], gnb["ru_ofh"]
    c = derive_carrier(cell)
    rc = ru["cells"][0]
    ports = derive_eaxc(rc, c, cell["prach"].get("ports", []))
    physical, = [entry for entry in each(capability[i + "interfaces"], i + "interface")
                 if entry[i + "type"].split(":")[-1] == "ethernetCsmacd"]
    port, mac = physical[i + "name"], physical[i + "phys-address"]
    assert rc["vlan_tag_cp"] == rc["vlan_tag_up"], "one transport flow carries C/U planes"
    vlan = int(rc["vlan_tag_up"])
    vlan_name = f"{port}.{vlan}"
    interface = {i + "name": port, "o-ran-int:l2-mtu": int(rc.get("mtu", 9000))}
    vlan_interface = {i + "name": vlan_name, i + "type": "ianaift:l2vlan",
        "o-ran-int:base-interface": port, "o-ran-int:vlan-id": vlan, "o-ran-int:mac-address": mac}
    plane, names = {}, {"tx": ["tx-array"], "rx": ["rx-array"]}
    methods = {"bfp": "BLOCK_FLOATING_POINT", "none": "NO_COMPRESSION", "bsc": "BLOCK_SCALING", "mu_law": "MU_LAW"}
    advertised = capability.get(u + "user-plane-configuration", {})
    structures = {int(entry[u + "id"]): each(entry, u + "supported-frame-structures")
                  for entry in each(advertised, u + "endpoint-types")}
    endpoint_types = {entry[u + "name"]: int(entry[u + "endpoint-type"])
                      for side in ("tx", "rx")
                      for entry in each(advertised, u + f"static-low-level-{side}-endpoints")}
    prach_fft = int(rc.get("cplane_prach_fft_len", ru.get("cplane_prach_fft_len", 4096)))
    for direction, kinds in (("tx", (("dl", "tx"),)), ("rx", (("ul", "rx"), ("prach", "prach")))):
        endpoints, links = [], []
        for kind, prefix in kinds:
            for index, eaxc in enumerate(ports[kind + "_ports"]):
                name = f"{prefix}{index}"
                cp = 144 >> c["numerology"]
                fft = prach_fft if kind == "prach" else c["fft_size"]
                frames = structures.get(endpoint_types.get(name), [])
                if frames:
                    valid = {1 << (int(frame) >> 4) for frame in frames
                             if int(frame) & 15 == c["numerology"]}
                    if fft not in valid:
                        allowed = [n for n in valid if n >= (1 if kind == "prach" else c["n_rb"] * 12)]
                        if not allowed:
                            raise ValueError(f"no supported frame structure for endpoint {name}")
                        fft = min(allowed)
                if kind == "prach":
                    rc["cplane_prach_fft_len"] = fft
                endpoints.append({u + "name": name, u + "compression": {
                    u + "iq-bitwidth": int(ru[f"compr_bitwidth_{kind}"]),
                    u + "compression-type": "STATIC" if ru[f"enable_{'dl' if kind == 'dl' else 'ul'}_static_compr_hdr"] else "DYNAMIC",
                    u + "compression-method": methods[ru[f"compr_method_{kind}"]],
                    **({u + "dynamic-compression-configuration": [{u + "id": 0,
                        u + "compression-method": methods[ru[f"compr_method_{kind}"]],
                        u + "iq-bitwidth": int(ru[f"compr_bitwidth_{kind}"])}]}
                       if not ru[f"enable_{'dl' if kind == 'dl' else 'ul'}_static_compr_hdr"] else {})},
                    u + "frame-structure": (fft.bit_length() - 1) << 4 | c["numerology"],
                    u + "cp-type": "NORMAL", u + "cp-length": cp + 16, u + "cp-length-other": cp,
                    # CUS freqOffset is in half-subcarrier units; RE#0 is
                    # n_rb*6 subcarriers below the carrier's DC bin.
                    u + "offset-to-absolute-frequency-center": -c["n_rb"] * 12,
                    u + "number-of-prb-per-scs": [{u + "scs": f"KHZ_{c['scs_khz']}", u + "number-of-prb": c["n_rb"]}],
                    u + "e-axcid": {u + "o-du-port-bitmask": 0, u + "band-sector-bitmask": 0,
                        u + "ccid-bitmask": 0, u + "ru-port-bitmask": 65535, u + "eaxc-id": eaxc}})
                links.append({u + "name": name, u + "processing-element": "du",
                    u + f"{direction}-array-carrier": names[direction][0], u + f"low-level-{direction}-endpoint": name})
        plane[u + f"low-level-{direction}-endpoints"] = endpoints
        plane[u + f"low-level-{direction}-links"] = links
        plane[u + f"{direction}-array-carriers"] = [{u + "name": names[direction][0],
            u + "center-of-channel-bandwidth": c["center_freq_hz"],
            u + "channel-bandwidth": c["channel_bandwidth_mhz"] * 1_000_000,
            u + "type": "NR", u + "active": "INACTIVE",
            u + "downlink-radio-frame-offset": 0, u + "downlink-sfn-offset": 0,
            **({u + "gain": "0.0"} if direction == "tx" else {
                u + "gain-correction": "0.0", u + "n-ta-offset": n_ta_offset(c["band"])})}]
    return {i + "interfaces": {i + "interface": [interface, vlan_interface]},
        e + "processing-elements": {e + "transport-session-type": "ETH-INTERFACE", e + "ru-elements": [{
            e + "name": "du", e + "transport-flow": {e + "interface-name": vlan_name, e + "eth-flow": {
                e + "ru-mac-address": mac, e + "vlan-id": vlan, e + "o-du-mac-address": rc["du_mac_addr"]}}}]},
        u + "user-plane-configuration": plane,
        d + "delay-management": {d + "adaptive-delay-configuration": {d + "transport-delay": {
            d + key.replace("_", "-"): value for key, value in transport.items()}}}}


def wait_carriers(peer, names, state):
    deadline = time.monotonic() + 180
    while True:
        plane = client.document(peer)["o-ran-uplane-conf:user-plane-configuration"]
        states = {(direction, entry["o-ran-uplane-conf:name"]): entry["o-ran-uplane-conf:state"]
                  for direction in names
                  for entry in each(plane, f"o-ran-uplane-conf:{direction}-array-carriers")}
        if all(states.get((direction, name)) == state for direction, entries in names.items() for name in entries):
            return
        if time.monotonic() >= deadline:
            raise RuntimeError("O-RU carriers did not become " + state)
        time.sleep(0.1)


def clock_class(value):
    value = int(value)
    if not 0 <= value <= 255:
        raise argparse.ArgumentTypeError("clock class must be a uint8 (0..255)")
    return value


def configure(peer, gnb, transport, accepted_clock_classes=None):
    """Configure running, derive DU windows from <get>, then activate carriers."""
    capability = client.document(peer)
    physical, = [entry for entry in each(capability["if:interfaces"], "if:interface")
                 if entry["if:type"].split(":")[-1] == "ethernetCsmacd"]
    gnb["ru_ofh"]["cells"][0]["ru_mac_addr"] = physical["if:phys-address"]
    cell = gnb["cell_cfg"]
    plane = capability["o-ran-uplane-conf:user-plane-configuration"]
    names = {direction: [entry["o-ran-uplane-conf:name"]
                        for entry in each(plane, f"o-ran-uplane-conf:{direction}-array-carriers")]
             for direction in ("tx", "rx")}
    profile = None
    if any(names.values()):
        profile = delay_profile(capability, cell)
        set_active(peer, names, "INACTIVE")
        wait_carriers(peer, names, "DISABLED")
    if accepted_clock_classes is not None:
        classes = sorted(set(clock_class(value) for value in accepted_clock_classes), reverse=True)
        assert classes, "accepted clock classes must not be empty"
        s = "o-ran-sync:"
        ptp = dict(capability.get(s + "sync", {}).get(s + "ptp-config", {}))
        ptp[s + "accepted-clock-classes"] = [{s + "clock-classes": value} for value in classes]
        # Replace the list's parent, preserving its other settings: merging keyed
        # entries would retain classes the DU did not request.
        edit(peer, {s + "sync": {s + "ptp-config": ptp}},
             replace="o-ran-sync:sync/o-ran-sync:ptp-config")
        print(f"accepted primary time source clock classes: {classes} (configured by the DU through M-plane)", flush=True)
        deadline = time.monotonic() + 180
        while client.document(peer)[s + "sync"][s + "sync-status"][s + "sync-state"] != "LOCKED":
            if time.monotonic() >= deadline:
                raise RuntimeError("O-RU sync did not become LOCKED after accepted-clock-classes edit")
            time.sleep(0.1)
    if profile is None:
        profile = delay_profile(capability, cell)
    windows = du_windows(profile, transport, n_ta_offset(int(cell["band"])))
    edit(peer, running_config(capability, gnb, transport))
    names = {"tx": ["tx-array"], "rx": ["rx-array"]}
    set_active(peer, names, "ACTIVE")
    wait_carriers(peer, names, "READY")
    peer.copy_config(source="running", target="startup")
    return windows


def coreless_gnb(gnb, radio, log):
    """A complete gNB whose test UE schedules DL/UL traffic on `radio` without a core."""
    return {
        "cell_cfg": gnb["cell_cfg"],
        "cu_cp": {"amf": {"no_core": True}},
        **radio,
        "test_mode": {"test_ue": {
            "rnti": 0x44, "ri": min(2, gnb["cell_cfg"]["nof_antennas_dl"]),
            "cqi": 15, "nof_ues": 1, "pusch_active": True, "pdsch_active": True,
        }},
        "log": {"filename": log, "all_level": "warning"},
    }


def load_gnb(path):
    import yaml
    return yaml.safe_load(Path(path).read_text())


def main(argv=None):
    argv = sys.argv[1:] if argv is None else argv
    if argv and argv[0] == "generate":
        return generate_main(argv[1:])
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("gnb_config", help="OCUDU gNB YAML with cell_cfg and ru_ofh")
    ap.add_argument("--ru-out", help="write build facts only")
    ap.add_argument("--selectable-bandwidths-mhz", nargs="+", type=int,
                    help="compile these channel widths into a common maximum-rate image")
    ap.add_argument("--print", action="store_true", help="also echo the contract to stdout")
    ap.add_argument("--cpu-test-out", help="also emit a real-time OCUDU CPU load test for this carrier, without RF")
    ap.add_argument("--ofh-test-out", help="also emit the same test gNB driving this contract's ru_ofh fronthaul")
    ap.add_argument("--du-interface", help="the DU's fronthaul interface; its MAC is read from this host")
    ap.add_argument("--du-mac", help="the DU's MAC when the DU is not on this host")
    ap.add_argument("--accepted-clock-class", type=clock_class, action="append",
                    help="repeat to replace the M-plane accepted class list before activation; requires --ofh-test-out")
    ap.add_argument("--ru-host", help="running O-RU NETCONF host")
    ap.add_argument("--ru-port", type=int, default=830)
    ap.add_argument("--ru-user")
    ap.add_argument("--ru-password", help="SSH password for the board")
    ap.add_argument("--ru-key", help="ssh private key for the board")
    for key, value in DEFAULT_TRANSPORT.items():
        ap.add_argument("--" + key.replace("_", "-"), type=int, default=value,
                        help="O-DU measured transport bound in ns (!HEURISTIC!: default is unmeasured)")
    args = ap.parse_args(argv)
    if args.accepted_clock_class is not None and not (args.ofh_test_out and args.ru_host):
        ap.error("--accepted-clock-class requires --ofh-test-out and --ru-host")
    gnb = load_gnb(args.gnb_config)
    gnb["ru_ofh"]["cells"][0].update(fronthaul_identity(
        args.du_interface, args.du_mac))
    ru_config = build(gnb) if args.ru_out or args.print else None
    if args.selectable_bandwidths_mhz is not None:
        if ru_config is None:
            ap.error("--selectable-bandwidths-mhz needs --ru-out or --print")
        ru_config["selectable_bandwidths_mhz"] = args.selectable_bandwidths_mhz
        bandwidth_profiles(ru_config)
    if args.ru_out:
        Path(args.ru_out).write_text(json.dumps(ru_config, indent=2) + "\n")
    windows = None
    if args.ofh_test_out:
        assert args.ru_host, "--ofh-test-out requires the running O-RU's --ru-host"
        transport = {key: getattr(args, key) for key in DEFAULT_TRANSPORT}
        with client.session(args.ru_host, args.ru_port, args.ru_user, password=args.ru_password, key=args.ru_key) as peer:
            windows = (configure(peer, gnb, transport) if args.accepted_clock_class is None else
                       configure(peer, gnb, transport, args.accepted_clock_class))
    # The reference RU double measures the upper PHY independently of the FPGA
    # adapter and cannot enable RF; ru_ofh is the input's own fronthaul section
    # with the O-DU windows the O-RU's advertised capability admits.
    for path, name, radio in ((args.cpu_test_out, "cpu", {"ru_dummy": {"time_scaling": 1, "dl_processing_delay": 1}}),
                              (args.ofh_test_out, "ofh",
                               {"ru_ofh": {**gnb["ru_ofh"], **(windows or {})}})):
        if path:
            import yaml
            test = coreless_gnb(gnb, radio, f"ocudu-{name}-test.log")
            Path(path).write_text(yaml.safe_dump(test, sort_keys=False))
    if args.print:
        json.dump(ru_config, sys.stdout, indent=2)
        sys.stdout.write("\n")
    if args.ru_out:
        print(f"wrote {args.ru_out}", file=sys.stderr)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
