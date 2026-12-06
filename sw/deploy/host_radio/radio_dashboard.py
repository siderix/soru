#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Dashboard coordinator. No PHY processing or sample transport.

The protocol descriptor supplies the board identity and discovery subnet.
Node control uses its token; discovery only reads service identities.
"""
import argparse
from concurrent.futures import ThreadPoolExecutor
import http.client
from http.server import BaseHTTPRequestHandler, ThreadingHTTPServer
import ipaddress
import json
import os
from pathlib import Path
import threading

PACKET_TELEMETRY = dict(
    stats=[
        dict(label="RX payload goodput", role="rx", key="goodput_bps", scale=0.001, unit="kb/s",
             note=dict(label="TX queued", role="tx", key="tx_bps", scale=0.001, unit="kb/s")),
        dict(label="CRC error rate", role="rx", key="crc_error_rate", scale=100, unit="%",
             note=dict(label="CRC failures", role="rx", key="rx_crc_bad")),
        dict(label="Known-payload BER", role="rx", key="ber",
             note=dict(label="Bit errors", role="rx", key="bit_errors")),
        dict(label="CRC-valid packets", role="rx", key="rx_good",
             note=dict(label="Sequence gaps", role="rx", key="sequence_missing")),
    ],
    charts=[
        dict(id="throughput", title="Payload throughput", unit="kb/s",
             description="CRC-valid received payload and bytes queued for transmission",
             series=[dict(role="rx", key="goodput_bps", label="RX goodput", color="#50ddbd", scale=0.001),
                     dict(role="tx", key="tx_bps", label="TX queued", color="#80aaff", scale=0.001)]),
        dict(id="errors", title="Errors and sequence loss", unit="%",
             description="Cumulative ratios since node configuration",
             series=[dict(role="rx", key="crc_error_rate", label="CRC errors", color="#f7bd69", scale=100),
                     dict(role="rx", key="sequence_loss_rate", label="Sequence loss", color="#e49cde", scale=100),
                     dict(role="rx", key="ber", label="Payload BER", color="#80aaff", scale=100)]),
    ],
    nodes=dict(
        tx=[dict(label="TX packets queued", key="tx_packets"),
            dict(label="TX payload bytes", key="tx_bytes"),
            dict(label="DAC underflows", key="dac_underflows")],
        rx=[dict(label="CRC-valid packets", key="rx_good"), dict(label="CRC failures", key="rx_crc_bad"),
            dict(label="Sequence gaps", key="sequence_missing"), dict(label="Bits checked", key="bits_checked"),
            dict(label="ADC overflows", key="adc_overflows")]),
    counters=["rx_good", "rx_crc_bad", "rx_bytes", "tx_packets", "tx_bytes", "sequence_missing",
              "sequence_received", "bit_errors", "bits_checked"],
    notes="RX goodput counts CRC-valid payload bytes. TX throughput counts queued bytes, not confirmed delivery. "
          "CRC error rate excludes undetected packets. Sequence loss counts gaps in recognized test sequences. "
          "BER checks the known payload pattern after its header, not raw demodulator bits. "
          "Missing measurements appear as gaps. History is held in this browser for up to 15 minutes.",
)


def request(address, path, token="", config=None, timeout=3.0, *, port, subnet):
    address = ipaddress.ip_address(address)
    subnet = ipaddress.ip_network(subnet)
    if address not in subnet or address in (subnet.network_address, subnet.broadcast_address):
        raise ValueError(f"Node must be a host in {subnet}")
    connection = http.client.HTTPConnection(str(address), port, timeout=timeout)
    headers = {"Authorization": "Bearer " + token, "Content-Type": "application/json"}
    try:
        connection.request("GET" if config is None else "POST", path,
                           None if config is None else json.dumps(config), headers)
        response = connection.getresponse()
        body = response.read(65537)
        if len(body) > 65536 or response.status != 200:
            raise ValueError(f"Node HTTP status {response.status}")
        return json.loads(body)
    finally:
        connection.close()


class Coordinator:
    def __init__(self, token, protocol, request):
        self.token = token
        self.protocol = protocol
        self.subnet = ipaddress.ip_network(protocol.SUBNET)
        self.request = request
        self.nodes = {}
        self.configured = set()
        self.lock = threading.Lock()

    def scan(self):
        def identify(address):
            try:
                identity = self.request(address, "/api/identity", timeout=0.4)
                if identity.get("protocol") == self.protocol.PROTOCOL and identity.get("board") == self.protocol.BOARD:
                    return str(address), identity
            except (OSError, ValueError, http.client.HTTPException):
                pass
            return None
        with self.lock, ThreadPoolExecutor(max_workers=32) as pool:
            self.nodes = dict(result for result in pool.map(identify, self.subnet.hosts()) if result)
            return self.status_unlocked()

    def status_unlocked(self):
        def status(item):
            address, identity = item
            try:
                return dict(self.request(address, "/api/status", self.token), address=address, online=True)
            except (OSError, ValueError, http.client.HTTPException) as error:
                return dict(identity, address=address, online=False, error=str(error))
        with ThreadPoolExecutor(max_workers=8) as pool:
            states = list(pool.map(status, self.nodes.items()))
        # Authenticated active nodes survive a dashboard restart. Retain them if
        # they later go offline so a new configuration cannot abandon a transmitter.
        self.configured.update(node["address"] for node in states
                               if node["online"] and node.get("role") in ("tx", "rx"))
        return states

    def status(self):
        with self.lock:
            return self.status_unlocked()

    def configure(self, config):
        tx, rx = config["tx"], config["rx"]
        selected = [(role, address) for role, address in (("tx", tx), ("rx", rx)) if address]
        if tx and tx == rx:
            raise ValueError("Choose distinct TX/RX nodes")
        if type(config.get("armed")) is not bool:
            raise ValueError("Explicit transmit arming is required")
        rx_config, tx_config = self.protocol.node_configs(config)
        with self.lock:
            if not selected and not self.configured:
                raise ValueError("Select at least one node")
            for role, address in selected:
                if address not in self.nodes:
                    raise ValueError("Scan and select nodes first")
                if role not in self.nodes[address].get("available_roles", []):
                    raise ValueError(f"Selected node does not provide {role.upper()}")
            # Retain ownership until every old and new node has stopped, including
            # deselected nodes. An unreachable prior transmitter prevents a new one.
            targets = [address for _role, address in selected]
            targets += sorted(self.configured - set(targets))
            self.configured.update(targets)
            for address in targets:
                self.request(address, "/api/config", self.token, {"role": "off"}, timeout=15)
            if rx:
                self.request(rx, "/api/config", self.token, rx_config, timeout=30)
            if tx:
                self.request(tx, "/api/config", self.token, tx_config, timeout=30)
            self.configured = {address for _role, address in selected}
            return self.status_unlocked()


def serve(coordinator, port, bind):
    hosts = {bind}
    if bind == "127.0.0.1":
        hosts.add("localhost")
    class Handler(BaseHTTPRequestHandler):
        def setup(self):
            super().setup()
            self.connection.settimeout(5)

        def reply(self, status, data, kind="application/json"):
            body = json.dumps(data).encode() if kind == "application/json" else data
            self.send_response(status)
            self.send_header("Content-Type", kind)
            self.send_header("Content-Length", str(len(body)))
            self.send_header("Cache-Control", "no-store")
            self.send_header("X-Content-Type-Options", "nosniff")
            self.end_headers()
            self.wfile.write(body)

        def expected_host(self):
            # A tunnel may change the visible port. POST still checks the full Origin.
            host, separator, port = self.headers.get("Host", "").partition(":")
            return host.lower() in hosts and (not separator or (
                len(port) <= 5 and port.isascii() and port.isdecimal() and 0 < int(port) <= 65535))

        def do_GET(self):
            if not self.expected_host():
                return self.reply(403, {"error": "Unexpected Host"})
            if self.path == "/":
                return self.reply(200, Path(__file__).with_name("dashboard.html").read_bytes(), "text/html; charset=utf-8")
            if self.path == "/api/schema":
                spec = coordinator.protocol
                return self.reply(200, dict(name=spec.NAME, protocol=spec.PROTOCOL,
                                            board=spec.BOARD, subnet=str(coordinator.subnet),
                                            link_label=spec.LINK_LABEL, fields=spec.FIELDS,
                                            telemetry=getattr(spec, "TELEMETRY", PACKET_TELEMETRY)))
            if self.path == "/api/status":
                return self.reply(200, coordinator.status())
            self.reply(404, {"error": "Not found"})

        def do_POST(self):
            origin = "http://" + self.headers.get("Host", "")
            if not self.expected_host() or self.headers.get("Origin") != origin:
                return self.reply(403, {"error": "Same-origin access required"})
            try:
                length = int(self.headers.get("Content-Length", "0"))
                if not 0 <= length <= 4096 or self.headers.get_content_type() != "application/json":
                    raise ValueError("Expected a small JSON request")
                config = json.loads(self.rfile.read(length))
                if self.path == "/api/scan":
                    result = coordinator.scan()
                elif self.path == "/api/config":
                    result = coordinator.configure(config)
                else:
                    return self.reply(404, {"error": "Not found"})
                self.reply(200, result)
            except (OSError, ValueError, KeyError, TypeError, http.client.HTTPException) as error:
                self.reply(400, {"error": str(error)})

    with ThreadingHTTPServer((bind, port), Handler) as server:
        print(f"{coordinator.protocol.NAME} dashboard: http://{bind}:{port}", flush=True)
        server.serve_forever()


def main(coordinator_type, protocol):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--bind", type=ipaddress.IPv4Address, default="127.0.0.1",
                        help="Local IPv4 address to serve; use a board's address for trusted lab-LAN access")
    parser.add_argument("--port", type=int, default=protocol.DASHBOARD_PORT)
    args = parser.parse_args()
    token = os.environ.get(protocol.TOKEN_ENV, "")
    if len(token) < 24:
        parser.error(f"Set {protocol.TOKEN_ENV} to the same random token (at least 24 characters) on both nodes")
    coordinator = coordinator_type(token)
    coordinator.scan()
    serve(coordinator, args.port, str(args.bind))
