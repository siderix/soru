#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Package 4 through real NETCONF and private namespace SFTP.

Default: production application/callbacks, with only the external PTP/radio
boundary doubled as in the PM fixture. --real-daemon uses the existing real
PTP/veth harness and requires the unchanged FIFO-50 launch privilege.
"""
import argparse
import base64
from contextlib import nullcontext
import gzip
import json
import os
from pathlib import Path
import socket
import stat
import subprocess
import tempfile
import threading
import time
from unittest.mock import patch
import uuid

from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.asymmetric import rsa
from lxml import etree
import libyang
import paramiko
from ncclient.operations.rpc import RPCError
import client
import conformance as conf
import ru_mplane as ru
from file_management import FILE, TROUBLE, TRACE, RPCS, DOWNLOAD_BYTES
from test_pm_netconf import fixture_server
from test_supervision_netconf import Audit

RU = Path(__file__).resolve().parent.parent / "ru"


class FileAudit(Audit):
    def receive(self, xpath, kind, data, timestamp, private):
        if kind != 'realtime' or data['name'] not in {n for names in RPCS.values() for n in names}:
            return
        encoded = dict(data)
        if 'pre-execution' in encoded:
            assert encoded['pre-execution'] is None
            encoded['pre-execution'] = [None]
        with self.connection.get_ly_ctx() as context:
            tree = context.parse_op_mem('json', json.dumps({
                'netopeer-notifications:netconf-rpc-execution': encoded}),
                dtype=libyang.DataType.NOTIF_YANG, strict=True)
            try: tree.validate_op(libyang.DataType.NOTIF_YANG)
            finally: tree.free()
        with self.lock: self.events.append(dict(data, schema_valid=True))


class Endpoint:
    """Test-only SFTP peer; never installed or used by the application."""
    def __init__(self, root, password):
        self.root, self.password = root, password
        self.private = rsa.generate_private_key(public_exponent=65537, key_size=2048)
        self.key = paramiko.RSAKey(key=self.private)
        self.public = base64.b64encode(self.private.public_key().public_bytes(
            serialization.Encoding.DER, serialization.PublicFormat.PKCS1)).decode()
        self.stopped, self.connections, self.authentications = threading.Event(), [], 0
    def __enter__(self):
        owner = self
        class Auth(paramiko.ServerInterface):
            def check_auth_password(self, user, password):
                owner.authentications += 1
                return paramiko.AUTH_SUCCESSFUL if user == 'fixture' and password == owner.password else paramiko.AUTH_FAILED
            def get_allowed_auths(self, user): return 'password'
            def check_channel_request(self, kind, channel):
                return paramiko.OPEN_SUCCEEDED if kind == 'session' else paramiko.OPEN_FAILED_ADMINISTRATIVELY_PROHIBITED
        class Storage(paramiko.SFTPServerInterface):
            def local(self, name):
                target = (owner.root / name.lstrip('/')).resolve()
                assert target.is_relative_to(owner.root)
                return target
            def stat(self, name):
                try: return paramiko.SFTPAttributes.from_stat(self.local(name).stat())
                except OSError as e: return paramiko.SFTPServer.convert_errno(e.errno)
            lstat = stat
            def open(self, name, flags, attrs):
                try:
                    target = self.local(name)
                    descriptor = os.open(target, flags, 0o600)
                    handle = paramiko.SFTPHandle(flags)
                    handle.readfile = handle.writefile = os.fdopen(descriptor, 'r+b' if flags & os.O_RDWR else 'wb' if flags & os.O_WRONLY else 'rb')
                    return handle
                except OSError as e: return paramiko.SFTPServer.convert_errno(e.errno)
        self.listener = socket.socket()
        self.listener.bind(('127.0.0.1', 0)); self.listener.listen(); self.listener.settimeout(.1)
        self.port = self.listener.getsockname()[1]
        def serve():
            while not self.stopped.is_set():
                try: sock, _ = self.listener.accept()
                except socket.timeout: continue
                except OSError:
                    assert self.stopped.is_set(); break
                transport = paramiko.Transport(sock)
                self.connections.append(transport)
                transport.add_server_key(self.key)
                transport.set_subsystem_handler('sftp', paramiko.SFTPServer, Storage)
                transport.start_server(server=Auth())
        self.thread = threading.Thread(target=serve, daemon=True); self.thread.start()
        return self
    def __exit__(self, *_):
        self.stopped.set(); self.listener.close()
        for connection in self.connections: connection.close()
        self.thread.join(timeout=5); assert not self.thread.is_alive()


def rpc(peer, module, name, **parameters):
    namespace = 'urn:o-ran:' + module.removeprefix('o-ran-') + ':1.0'
    def fill(parent, values):
        for name, value in values.items():
            for item in value if isinstance(value, list) else [value]:
                element = etree.SubElement(parent, '{' + namespace + '}' + name)
                if isinstance(item, dict): fill(element, item)
                else: element.text = str(item)
    body = etree.Element('{' + namespace + '}' + name, nsmap={'f': namespace})
    fill(body, parameters)
    return etree.fromstring(peer.dispatch(body).xml.encode())


def fields(reply, module):
    namespace = 'urn:o-ran:' + module.removeprefix('o-ran-') + ':1.0'
    return {etree.QName(e).localname: e.text for e in reply if etree.QName(e).namespace == namespace}


def event(peer, module, name, timeout=20):
    namespace = 'urn:o-ran:' + module.removeprefix('o-ran-') + ':1.0'
    until = time.monotonic() + timeout
    while time.monotonic() < until:
        message = peer.take_notification(timeout=.2)
        if message is None: continue
        node = message.notification_ele.find('{' + namespace + '}' + name)
        if node is not None: return node
    raise AssertionError(('missing notification', module, name))


def exercise(peer, endpoint, root, password):
    peer.create_subscription()
    with FileAudit(peer.state) as audit:
        def invoke(module, name, **parameters):
            before = len(audit.events)
            reply = rpc(peer, module, name, **parameters)
            audit.pair(name, peer.session_id, since=before)
            return reply
        implemented = conf.library(peer)
        for module in RPCS:
            entry = next(e for (name, _), e in implemented.items() if name == module)
            assert etree.QName(entry).localname == 'module'
        schemas = conf.strict_get(peer); assert schemas['valid'], schemas
        time.sleep(1.1)  # Populate historical observations before the RPC.
        assert fields(invoke(TROUBLE, 'start-troubleshooting-logs'), TROUBLE)['status'] == 'SUCCESS'
        trouble = event(peer, TROUBLE, 'troubleshooting-log-generated')
        historical = trouble.findtext('{urn:o-ran:troubleshooting:1.0}log-file-name')
        assert historical.startswith('o-ran/log/troubleshooting-')
        assert fields(invoke(TROUBLE, 'stop-troubleshooting-logs'), TROUBLE)['status'] == 'SUCCESS'
        assert fields(invoke(TRACE, 'start-trace-logs'), TRACE)['status'] == 'SUCCESS'
        duplicate = fields(invoke(TRACE, 'start-trace-logs'), TRACE)
        assert duplicate == {'status': 'FAILURE', 'failure-reason': 'TRACE_ALREADY_ACTIVE'}, duplicate
        trace = event(peer, TRACE, 'trace-log-generated')
        assert trace.findtext('{urn:o-ran:trace:1.0}is-notification-last') == 'false'
        assert fields(invoke(TRACE, 'stop-trace-logs'), TRACE)['status'] == 'SUCCESS'
        last = event(peer, TRACE, 'trace-log-generated')
        assert last.findtext('{urn:o-ran:trace:1.0}is-notification-last') == 'true'
        listing = invoke(FILE, 'retrieve-file-list', **{'logical-path': 'o-ran/log/', 'file-name-filter': '*.gz'})
        names = [e.text for e in listing.findall('{urn:o-ran:file-management:1.0}file-list')]
        assert historical in names and len(names) >= 2
        alias = invoke(FILE, 'retrieve-file-list', **{'logical-path': 'O-RAN/log/', 'file-name-filter': '*.gz'})
        assert [e.text for e in alias.findall('{urn:o-ran:file-management:1.0}file-list')] == names
        for folder in ('o-ran/pm/', 'o-ran/transceiver/'):
            answer = invoke(FILE, 'retrieve-file-list', **{'logical-path': folder})
            assert fields(answer, FILE)['status'] == 'SUCCESS'
            assert answer.findall('{urn:o-ran:file-management:1.0}file-list') == []
        def parameters(local, remote='/upload.gz', key=None):
            return {'local-logical-file-path': local,
                'remote-file-path': f'sftp://fixture@127.0.0.1:{endpoint.port}' + remote,
                'password': {'password': password},
                'server': {'keys': [{'algorithm': 'f:rsa2048', 'public-key': key or endpoint.public}]}}
        assert fields(invoke(FILE, 'file-upload', **parameters(historical)), FILE)['status'] == 'SUCCESS'
        uploaded = event(peer, FILE, 'file-upload-notification')
        assert uploaded.findtext('{urn:o-ran:file-management:1.0}status') == 'SUCCESS', etree.tostring(uploaded)
        actual = (endpoint.root / 'upload.gz').read_bytes()
        local = peer.state / 'diagnostics/exports' / Path(historical).name
        assert actual == local.read_bytes()
        history = [json.loads(row) for row in gzip.decompress(actual).splitlines()]
        assert history and all(all(type(v) is int for v in row.values()) for row in history)
        for filename in names:
            rows = gzip.decompress((peer.state / 'diagnostics/exports' / Path(filename).name).read_bytes())
            assert password.encode() not in rows
        # Wrong key is rejected before any password authentication is attempted.
        other = rsa.generate_private_key(public_exponent=65537, key_size=2048)
        wrong = base64.b64encode(other.public_key().public_bytes(serialization.Encoding.DER, serialization.PublicFormat.PKCS1)).decode()
        before = endpoint.authentications
        assert fields(invoke(FILE, 'file-upload', **parameters(historical, key=wrong)), FILE)['status'] == 'SUCCESS'
        refused = event(peer, FILE, 'file-upload-notification')
        assert refused.findtext('{urn:o-ran:file-management:1.0}reject-reason') == 'SERVER_KEY_MISMATCH'
        assert endpoint.authentications == before
        wrong_password = uuid.uuid4().hex
        denied = parameters(historical); denied['password']['password'] = wrong_password
        assert fields(invoke(FILE, 'file-upload', **denied), FILE)['status'] == 'SUCCESS'
        unauthorized = event(peer, FILE, 'file-upload-notification')
        assert unauthorized.findtext('{urn:o-ran:file-management:1.0}reject-reason') == 'SFTP_AUTHENTICATION_FAILED'
        invalid = parameters(historical); invalid['remote-file-path'] = invalid['remote-file-path'].replace('sftp:', 'ftpes:')
        assert fields(invoke(FILE, 'file-upload', **invalid), FILE)['reject-reason'] == 'UNSUPPORTED_TRANSFER_URI'
        missing = parameters(historical); del missing['server']
        assert fields(invoke(FILE, 'file-upload', **missing), FILE)['reject-reason'] == 'SERVER_KEY_REQUIRED'
        traversal = invoke(FILE, 'retrieve-file-list', **{'logical-path': '../'})
        assert fields(traversal, FILE)['status'] == 'FAILURE'
        hidden = parameters('o-ran/log/daemon.log')
        assert fields(invoke(FILE, 'file-upload', **hidden), FILE)['reject-reason'] == 'FILE_NOT_EXPORTED'
        for path in ('o-ran/log/a', 'o-ran/pm/a', 'o-ran/transceiver/a', 'O-RAN/log/a'):
            assert fields(invoke(FILE, 'file-download', **parameters(path)), FILE)['reject-reason'] == 'PROTECTED_DOWNLOAD_FOLDER'
        # Oversize download is terminal failure; no local partial or consumed slot.
        (endpoint.root / 'oversize.bin').write_bytes(b'x' * (DOWNLOAD_BYTES + 1))
        assert fields(invoke(FILE, 'file-download', **parameters('siderix/incoming/oversize.bin', '/oversize.bin')), FILE)['status'] == 'SUCCESS'
        failed = event(peer, FILE, 'file-download-event')
        assert failed.findtext('{urn:o-ran:file-management:1.0}reject-reason') == 'DOWNLOAD_TOO_LARGE'
        assert not list((peer.state / 'diagnostics/incoming').iterdir())
        (endpoint.root / 'inert.bin').write_bytes(b'inert file; no application or execution')
        assert fields(invoke(FILE, 'file-download', **parameters('siderix/incoming/inert.bin', '/inert.bin')), FILE)['status'] == 'SUCCESS'
        done = event(peer, FILE, 'file-download-event')
        assert done.findtext('{urn:o-ran:file-management:1.0}status') == 'SUCCESS'
        assert (peer.state / 'diagnostics/incoming/inert.bin').read_bytes() == (endpoint.root / 'inert.bin').read_bytes()
        assert invoke(FILE, 'retrieve-file-list', **{'logical-path': 'siderix/incoming/'}).findall('{urn:o-ran:file-management:1.0}file-list') == []
        assert fields(invoke(FILE, 'file-upload', **parameters('siderix/incoming/inert.bin')), FILE)['reject-reason'] == 'FILE_NOT_EXPORTED'
        assert fields(invoke(FILE, 'file-download', **parameters('siderix/incoming/another.bin', '/inert.bin')), FILE)['reject-reason'] == 'INCOMING_STORAGE_FULL'
        # Check all produced persistent fixture/application files, not just exports.
        checked = 0
        for path in root.rglob('*'):
            if not path.is_file() or path.is_symlink(): continue
            assert all(value.encode() not in path.read_bytes() for value in (password, wrong_password)), ('transfer credential persisted', str(path.relative_to(root)))
            checked += 1
        print(json.dumps({'case': 'files/trace/troubleshooting real NETCONF + namespace SFTP',
            'pass': True, 'validated_rpc_names': sorted({e['name'] for e in audit.events}),
            'credential_scan_files': checked, 'strict_schema_validation': schemas}), flush=True)


def run(daemon, radio, real_daemon):
    links = json.loads(subprocess.check_output(['ip', '-j', 'link', 'show'], text=True))
    assert [link['ifname'] for link in links] == ['lo'], 'requires a fresh private network namespace'
    subprocess.run(['mount', '-t', 'tmpfs', 'tmpfs', '/dev/shm'], check=True)
    subprocess.run(['ip', 'link', 'set', 'lo', 'up'], check=True)
    with tempfile.TemporaryDirectory(prefix='psl9-files-netconf-') as directory:
        root = Path(directory)
        remote = root / 'sftp'; remote.mkdir()
        password = uuid.uuid4().hex  # Memory only, never a fixture/configuration file.
        if real_daemon:
            deployment = conf.emulator(root)
        else:
            dep = json.loads((RU / 'ru_deployment.json').read_text())
            dep.update(datapath='software', network_interface='lo')
            dep['mplane']['call_home'] = []
            deployment = root / 'deployment.json'; deployment.write_text(json.dumps(dep))
        popen = subprocess.Popen
        def launch(command, *args, **kwargs):
            if str(command[1]).endswith('/ru_mplane.py'):
                command = [command[0], str(Path(__file__).resolve()), *command[2:]]
                kwargs['env'] = dict(os.environ, PM_LOOPBACK_RADIO=str(radio))
            return popen(command, *args, **kwargs)
        with Endpoint(remote, password) as endpoint, \
                conf.grandmaster(root) if real_daemon else nullcontext():
            with nullcontext() if real_daemon else patch.object(client.subprocess, 'Popen', side_effect=launch):
                with client.local_session(deployment, RU / 'ru_config.json', daemon, state_dir=root / 'state') as peer:
                    if real_daemon:
                        conf.wait_sync(peer, 'LOCKED', 20)
                        with patch.object(client, 'mac_of', return_value='02:00:00:00:00:02'): conf.provision(peer)
                        conf.oc.set_active(peer, {'tx': ['tx-array'], 'rx': ['rx-array']}, 'ACTIVE')
                        conf.wait_state(peer, 'READY')
                    exercise(peer, endpoint, root, password)


def main():
    if 'PM_LOOPBACK_RADIO' in os.environ: return fixture_server()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--daemon', type=Path, required=True)
    parser.add_argument('--radio', type=Path, required=True)
    parser.add_argument('--real-daemon', action='store_true', help='requires the host FIFO-50 real-time privilege; no fallback')
    args = parser.parse_args()
    return run(args.daemon.resolve(), args.radio.resolve(), args.real_daemon)


if __name__ == '__main__': main()
