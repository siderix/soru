#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Reusable RFSoC node service; PHY and board control belong to its adapter."""
import ipaddress
import json
import fcntl
from http.server import BaseHTTPRequestHandler, HTTPServer
import os
import secrets
import signal
import subprocess


def local_identity(protocol):
    interfaces = json.loads(subprocess.check_output(["ip", "-j", "-4", "address", "show"], text=True))
    subnet = ipaddress.ip_network(protocol.SUBNET)
    matches = [(info["local"], interface.get("address", interface["ifname"]))
               for interface in interfaces for info in interface.get("addr_info", [])
               if ipaddress.ip_address(info["local"]) in subnet]
    if len(matches) != 1:
        raise RuntimeError(f"The board must have exactly one IPv4 address on {subnet}")
    address, identifier = matches[0]
    return address, dict(protocol=protocol.PROTOCOL, board=protocol.BOARD, node_id=identifier)


def main(board_type, protocol, root):
    with open("/run/lock/siderix-radio.lock", "a") as ownership:
        try:
            fcntl.flock(ownership, fcntl.LOCK_EX | fcntl.LOCK_NB)
        except BlockingIOError:
            raise RuntimeError("Another radio node service owns this FPGA; stop that service first") from None
        serve(board_type, protocol, root)


def serve(board_type, protocol, root):
    if os.environ.get("BOARD") != protocol.BOARD:
        raise RuntimeError(f"Run on the board image with BOARD={protocol.BOARD}")
    token = os.environ.get(protocol.TOKEN_ENV, "")
    if len(token) < 24:
        raise RuntimeError(f"Set the same random {protocol.TOKEN_ENV} (at least 24 characters) on both boards and the dashboard")
    address, identity = local_identity(protocol)
    board = board_type(root)
    identity["available_roles"] = board.available_roles

    class Handler(BaseHTTPRequestHandler):
        def setup(self):
            super().setup()
            self.connection.settimeout(5)

        def reply(self, code, value):
            data = json.dumps(value).encode()
            self.send_response(code)
            self.send_header("Content-Type", "application/json")
            self.send_header("Content-Length", str(len(data)))
            self.send_header("Cache-Control", "no-store")
            self.send_header("X-Content-Type-Options", "nosniff")
            self.end_headers()
            self.wfile.write(data)

        def authorized(self):
            return secrets.compare_digest(self.headers.get("Authorization", ""), "Bearer " + token)

        def do_GET(self):
            if self.path == "/api/identity":
                return self.reply(200, identity)
            if not self.authorized():
                return self.reply(401, {"error": "Node token required"})
            if self.path == "/api/status":
                return self.reply(200, dict(identity, **board.status()))
            self.reply(404, {"error": "Not found"})

        def do_POST(self):
            if not self.authorized():
                return self.reply(401, {"error": "Node token required"})
            if self.path != "/api/config":
                return self.reply(404, {"error": "Not found"})
            try:
                length = int(self.headers.get("Content-Length", "0"))
                if not 0 < length <= 4096 or self.headers.get_content_type() != "application/json":
                    raise ValueError("Expected a small JSON configuration")
                config = json.loads(self.rfile.read(length))
                if not isinstance(config, dict):
                    raise ValueError("Expected a JSON object")
                board.configure(config)
                self.reply(200, dict(identity, **board.status()))
            except Exception as error:
                board.error = str(error)
                try:
                    board.stop()
                except Exception as stop_error:
                    board.error += "; stop failed: " + str(stop_error)
                self.reply(400, {"error": board.error})

    def terminate(_signal, _frame):
        raise KeyboardInterrupt
    signal.signal(signal.SIGTERM, terminate)
    # PYNQ owns its event loop on this thread; control requests stay here.
    try:
        with HTTPServer((address, protocol.NODE_PORT), Handler) as server:
            print(f"{protocol.NAME} node listening on {address}:{protocol.NODE_PORT}; RF is disarmed", flush=True)
            server.serve_forever()
    finally:
        board.stop()
