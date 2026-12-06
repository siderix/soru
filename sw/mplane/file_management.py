# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""MP v22 12/14: one bounded, typed diagnostic catalog and SFTP job owner.

Only this owner creates exports. Raw logs/configuration/captures are never
inputs. Transfers cannot open arbitrary local paths or run on the radio thread.
"""
import base64
from collections import deque
from concurrent.futures import ThreadPoolExecutor
import fnmatch
import gzip
import io
import json
import os
from pathlib import Path
import re
import socket
import stat
import subprocess
import sys
import threading
import time
from urllib.parse import unquote, urlsplit
import uuid

FILE = 'o-ran-file-management'
TROUBLE = 'o-ran-troubleshooting'
TRACE = 'o-ran-trace'
RPCS = {FILE: ('file-upload', 'retrieve-file-list', 'file-download'),
        TROUBLE: ('start-troubleshooting-logs', 'stop-troubleshooting-logs'),
        TRACE: ('start-trace-logs', 'stop-trace-logs')}
# One observation/second: 1,024 seconds of history; 16 x 512 KiB <= 8 MiB
# exported storage. One incoming file <= 1 MiB, never executable or exported.
HISTORY, FILE_COUNT, FILE_BYTES, DOWNLOAD_BYTES = 1024, 16, 512 * 1024, 1024 * 1024
TRANSFER_SECONDS, TRACE_SECONDS = 15, 1
GENERATED = re.compile(r'(?:trace|troubleshooting)-[0-9a-f]{32}\.jsonl\.gz\Z')
ALIASES = {'O-RAN/log': 'o-ran/log', 'O-RAN/PM': 'o-ran/pm',
           'O-RAN/transceiver': 'o-ran/transceiver'}
FOLDERS = ('o-ran/log', 'o-ran/pm', 'o-ran/transceiver', 'siderix/incoming')


class Refused(ValueError):
    pass


def logical(value, folder=False):
    path = value.rstrip('/') if folder else value
    for old, new in ALIASES.items():
        if path == old or path.startswith(old + '/'):
            path = new + path[len(old):]
            break
    if any(part in ('', '.', '..') for part in path.split('/')) or '\\' in path or '\x00' in path:
        raise Refused('INVALID_LOGICAL_PATH')
    if folder:
        if path not in FOLDERS:
            raise Refused('UNKNOWN_LOGICAL_FOLDER')
    elif not any(path.startswith(p + '/') and '/' not in path[len(p) + 1:] for p in FOLDERS):
        raise Refused('UNKNOWN_LOGICAL_FOLDER')
    return path


def _pinned_keys_for(host, port):
    """Load exact administrator-provisioned SSH host keys for host:port.

    Used only when a schema-valid RPC omits optional <server><keys>, per
    o-ran-file-management.yang (keys may be pre-provisioned operationally).
    Never disables host-key verification: unknown hosts are still refused.
    """
    path = os.environ.get('ORU_SFTP_PINNED_KEYS_FILE', '').strip()
    if not path:
        return []
    try:
        fd = os.open(path, os.O_RDONLY | os.O_NOFOLLOW)
        with os.fdopen(fd, 'r') as handle:
            info = os.fstat(handle.fileno())
            if not stat.S_ISREG(info.st_mode) or (info.st_mode & 0o077) != 0 or info.st_uid != os.geteuid():
                raise Refused('INVALID_PINNED_KEY_STORE')
            data = json.load(handle)
    except Refused:
        raise
    except (OSError, ValueError):
        raise Refused('INVALID_PINNED_KEY_STORE') from None
    if not isinstance(data, dict):
        raise Refused('INVALID_PINNED_KEY_STORE')
    entries = data.get(f'{host}:{port}')
    if not entries:
        return []
    if not isinstance(entries, list) or not all(isinstance(k, str) and k for k in entries):
        raise Refused('INVALID_PINNED_KEY_STORE')
    return list(entries)


def remote(parameters):
    """Validate the explicit SFTP trust/authentication contract, without I/O."""
    from cryptography.hazmat.primitives import serialization
    from cryptography.hazmat.primitives.asymmetric import rsa
    url = urlsplit(parameters['remote-file-path'])
    if url.scheme != 'sftp' or not url.hostname or not url.username or url.password or url.query or url.fragment or not url.path.startswith('/'):
        raise Refused('UNSUPPORTED_TRANSFER_URI')
    if 'password' not in parameters or not parameters['password'].get('password'):
        raise Refused('SFTP_PASSWORD_REQUIRED')
    keys = []
    for entry in parameters.get('server', {}).get('keys', []):
        algorithm = entry['algorithm'].split(':')[-1]
        if not re.fullmatch(r'rsa(?:2048|3072|4096|7680|15360)', algorithm):
            raise Refused('UNSUPPORTED_SERVER_KEY')
        try:
            key = serialization.load_der_public_key(base64.b64decode(entry['public-key'], validate=True))
        except (ValueError, TypeError):
            raise Refused('INVALID_SERVER_KEY') from None
        if not isinstance(key, rsa.RSAPublicKey) or algorithm != 'rsa' + str(key.key_size):
            raise Refused('INVALID_SERVER_KEY')
        keys.append(key.public_bytes(serialization.Encoding.OpenSSH, serialization.PublicFormat.OpenSSH).decode().split()[1])
    port = url.port or 22
    if not keys:
        keys = _pinned_keys_for(url.hostname, port)
    if not keys:
        raise Refused('SERVER_KEY_REQUIRED')
    return dict(host=url.hostname, port=port, username=unquote(url.username),
                password=parameters['password']['password'], remote=unquote(url.path), keys=keys)


def read_export(path):
    with os.fdopen(os.open(path, os.O_RDONLY | os.O_NOFOLLOW), 'rb') as source:
        info = os.fstat(source.fileno())
        if not stat.S_ISREG(info.st_mode) or info.st_size > FILE_BYTES:
            raise Refused('INVALID_EXPORT')
        return source.read(FILE_BYTES + 1)


def transfer(job):
    """Child process: bounded I/O; parent enforces even DNS/SSH wall time."""
    import paramiko
    try:
        with socket.create_connection((job['host'], job['port']), timeout=5) as sock, paramiko.Transport(sock) as connection:
            connection.banner_timeout = connection.auth_timeout = 5
            connection.start_client(timeout=5)
            actual = base64.b64encode(connection.get_remote_server_key().asbytes()).decode()
            if actual not in job['keys']:
                raise Refused('SERVER_KEY_MISMATCH')
            connection.auth_password(job['username'], job['password'], fallback=False)
            with paramiko.SFTPClient.from_transport(connection) as sftp:
                sftp.get_channel().settimeout(5)
                if job['upload']:
                    content = read_export(job['local'])
                    sftp.putfo(io.BytesIO(content), job['remote'], file_size=len(content), confirm=True)
                else:
                    with sftp.open(job['remote'], 'rb') as source, open(job['temporary'], 'xb') as target:
                        os.chmod(job['temporary'], 0o600)
                        size = 0
                        while True:
                            block = source.read(min(32768, DOWNLOAD_BYTES + 1 - size))
                            if not block:
                                break
                            size += len(block)
                            if size > DOWNLOAD_BYTES:
                                raise Refused('DOWNLOAD_TOO_LARGE')
                            target.write(block)
                    # Never overwrite an existing incoming file, even on a race.
                    os.link(job['temporary'], job['local'])
        return 'SUCCESS', None
    except Refused as error:
        return 'FAILURE', str(error)
    except paramiko.AuthenticationException:
        return 'FAILURE', 'SFTP_AUTHENTICATION_FAILED'
    except (OSError, EOFError, ValueError, paramiko.SSHException):
        # Raw exceptions can contain addresses, credentials or server text.
        return 'FAILURE', 'SFTP_TRANSFER_FAILED'
    finally:
        if not job['upload']:
            Path(job['temporary']).unlink(missing_ok=True)


def execute(job):
    try:
        result = subprocess.run([sys.executable, str(Path(__file__).resolve()), '--transfer'],
            input=json.dumps(job), stdout=subprocess.PIPE, stderr=subprocess.DEVNULL,
            text=True, timeout=TRANSFER_SECONDS, check=True)
        return json.loads(result.stdout)
    except subprocess.TimeoutExpired:
        return 'FAILURE', 'TRANSFER_TIMEOUT'
    except (subprocess.CalledProcessError, ValueError, OSError):
        return 'FAILURE', 'TRANSFER_PROCESS_FAILED'
    finally:
        if not job['upload']:
            Path(job['temporary']).unlink(missing_ok=True)


class Files:
    def __init__(self, state, notify, observe, clock=time.monotonic):
        self.root = Path(state) / 'diagnostics'
        self.exports, self.incoming = self.root / 'exports', self.root / 'incoming'
        for directory in (self.root, self.exports, self.incoming):
            directory.mkdir(mode=0o700, parents=True, exist_ok=True)
            assert not directory.is_symlink()
            os.chmod(directory, 0o700)
        self.notify, self.observe, self.clock = notify, observe, clock
        self.lock = threading.RLock()
        self.history = deque(maxlen=HISTORY)
        self.trace, self.trouble, self.job = None, None, None
        self.closed = False
        self.next_sample = self.next_trace = 0
        self.refused = self.evicted = self.transfer_failures = 0
        self.worker = ThreadPoolExecutor(max_workers=1, thread_name_prefix='oru-file-transfer')
        self.trim()

    def __enter__(self):
        return self

    def __exit__(self, *_):
        # Management generation only; no radio servicing thread waits here.
        with self.lock:
            self.closed = True
        self.worker.shutdown(wait=True)  # Child process deadline bounds transfer.
        with self.lock:
            self.finish_transfer()

    def catalog(self):
        return sorted((p for p in self.exports.iterdir() if GENERATED.fullmatch(p.name) and
                       not p.is_symlink() and p.is_file()), key=lambda p: p.stat().st_mtime_ns)

    def trim(self):
        for path in self.catalog()[:-FILE_COUNT]:
            path.unlink()
            self.evicted += 1

    def publish(self, kind, rows):
        content = b''.join((json.dumps(row, separators=(',', ':'), sort_keys=True) + '\n').encode() for row in rows)
        data = gzip.compress(content, mtime=0)
        assert len(data) <= FILE_BYTES, 'typed observation budget exceeded'
        name = kind + '-' + uuid.uuid4().hex + '.jsonl.gz'
        temporary = self.root / (uuid.uuid4().hex + '.part')
        try:
            with temporary.open('xb') as target:
                os.chmod(target.name, 0o600)
                target.write(data)
            temporary.replace(self.exports / name)
        finally:
            temporary.unlink(missing_ok=True)
        self.trim()
        return 'o-ran/log/' + name

    def finish_transfer(self):
        if self.job is None or not self.job[0].done():
            return
        future, upload, local, destination = self.job
        self.job = None
        status, reason = future.result()
        self.transfer_failures += status != 'SUCCESS'
        data = {'local-logical-file-path': local, 'remote-file-path': destination, 'status': status}
        if reason:
            data['reject-reason'] = reason
        self.notify(FILE, 'file-upload-notification' if upload else 'file-download-event', data)

    def poll(self):
        with self.lock:
            now = self.clock()
            if now >= self.next_sample:
                # observe() constructs only fixed, typed fields from their owners.
                row = dict(monotonic_ns=int(now * 1e9), **self.observe(),
                           file_refused=self.refused, file_evicted=self.evicted,
                           file_transfer_failures=self.transfer_failures)
                assert all(type(value) is int and 0 <= value < 1 << 64 for value in row.values())
                self.history.append(row)
                if self.trace is not None:
                    self.trace.append(row)
                self.next_sample = now + 1
            if self.trouble is not None:
                name = self.publish('troubleshooting', self.trouble)
                self.trouble = None
                self.notify(TROUBLE, 'troubleshooting-log-generated', {'log-file-name': [name]})
            if self.trace is not None and now >= self.next_trace:
                self.flush_trace(False)
                self.next_trace = now + TRACE_SECONDS
            self.finish_transfer()

    def flush_trace(self, last):
        if not self.trace and not last:
            return
        names = [self.publish('trace', self.trace)] if self.trace else []
        self.trace = None if last else []
        self.notify(TRACE, 'trace-log-generated', {'log-file-name': names, 'is-notification-last': last})

    def rpc(self, xpath, parameters, event, private_data, **_):
        if event != 'rpc':
            return {}
        name = xpath.rsplit(':', 1)[1]
        with self.lock:
            try:
                return self.dispatch(name, parameters)
            except (Refused, OSError, ValueError) as error:
                self.refused += 1
                reason = str(error) if isinstance(error, Refused) else 'INVALID_REQUEST_OR_STORAGE'
                return {'status': 'FAILURE', 'reject-reason' if name in RPCS[FILE] else 'failure-reason': reason}

    def dispatch(self, name, parameters):
        if self.closed:
            raise Refused('SERVICE_STOPPING')
        if name == 'start-troubleshooting-logs':
            if self.trouble is not None:
                raise Refused('COLLECTION_BUSY')
            self.trouble = list(self.history)  # MP 14.2.1: BEFORE this RPC.
        elif name == 'stop-troubleshooting-logs':
            self.trouble = None
        elif name == 'start-trace-logs':
            if self.trace is not None:
                raise Refused('TRACE_ALREADY_ACTIVE')
            self.trace, self.next_trace = [], self.clock() + TRACE_SECONDS
        elif name == 'stop-trace-logs':
            if self.trace is None:
                raise Refused('TRACE_NOT_ACTIVE')
            self.flush_trace(True)
        elif name == 'retrieve-file-list':
            folder = logical(parameters['logical-path'], folder=True)
            pattern = parameters.get('file-name-filter', '*')
            if '/' in pattern or '\\' in pattern or '\x00' in pattern:
                raise Refused('INVALID_FILE_FILTER')
            return {'status': 'SUCCESS', 'file-list': [folder + '/' + path.name for path in self.catalog()
                if folder == 'o-ran/log' and fnmatch.fnmatchcase(path.name, pattern)]}
        else:
            assert name in ('file-upload', 'file-download')
            if self.job is not None:
                raise Refused('TRANSFER_BUSY')
            local = logical(parameters['local-logical-file-path'])
            upload = name == 'file-upload'
            filename = local.rsplit('/', 1)[1]
            if upload:
                if local != 'o-ran/log/' + filename or not GENERATED.fullmatch(filename):
                    raise Refused('FILE_NOT_EXPORTED')
                read_export(self.exports / filename)
            elif not local.startswith('siderix/incoming/'):
                raise Refused('PROTECTED_DOWNLOAD_FOLDER')
            elif not re.fullmatch(r'[A-Za-z0-9][A-Za-z0-9_.-]{0,79}', filename):
                raise Refused('INVALID_INCOMING_NAME')
            elif (self.incoming / filename).exists() or any(self.incoming.iterdir()):
                # Single inert file <= 1 MiB; no accumulating remote payloads.
                raise Refused('INCOMING_STORAGE_FULL')
            job = remote(parameters)
            job.update(upload=upload, local=str((self.exports if upload else self.incoming) / filename),
                       temporary=str(self.root / (uuid.uuid4().hex + '.part')))
            if len(json.dumps(job)) > 16384:
                raise Refused('TRANSFER_REQUEST_TOO_LARGE')
            self.job = (self.worker.submit(execute, job), upload, parameters['local-logical-file-path'], parameters['remote-file-path'])
        return {'status': 'SUCCESS'}


if __name__ == '__main__':
    assert sys.argv[1:] == ['--transfer']
    print(json.dumps(transfer(json.load(sys.stdin))))
