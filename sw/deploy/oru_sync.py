# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""O-RU S-plane authority: a G.8275.1 T-TSC (linuxptp) and the O-RU sync state.

o-ran-sync@2026-07-02 defaults: domain 24, G_8275_1, delay asymmetry 0,
FORWARDABLE multicast. The accepted-class list has no YANG default; MP v22
13.4.1 specifies [7, 6], interpreted here as explicit membership.
"""
import os
import hashlib
import json
import shutil
import copy
import math
from pathlib import Path
import re
import select
import signal
import subprocess
import time

ACCEPTED_CLOCK_CLASSES = (7, 6)
PTP_DOMAIN = 24
PTP_FIFO_PRIORITY = 50
# One physical optical port, numbered from zero by o-ran-interfaces. IEEE
# PTP's portIdentity port number is a different namespace (usually one).
LOCAL_PORT_NUMBER = 0
# radio_eth_phc.v: J7 1PPS passes through a 2-stage XPM synchronizer before capture.
PPS_CAPTURE_LATENCY_CLOCKS = 2
PTP_EXTTS_REQUEST = 0x40103D02  # _IOW('=', 2, struct ptp_extts_request)
PTP_ENABLE_FEATURE = 1 << 0
PTP_RISING_EDGE = 1 << 1
ADJ_SETOFFSET = 0x0100
ADJ_NANO = 0x2000


def ptp_latency_plan(calibration, fec_mode):
    """One author of effective PCS corrections and their qualification receipt."""
    from datetime import date
    directions = {}
    for name in ('ingress_latency_ns', 'egress_latency_ns'):
        fact = calibration['ptp'][name][fec_mode]
        basis = fact.get('basis', 'measured')  # Existing measured records retain their meaning.
        if basis not in ('measured', 'owner_accepted'):
            raise ValueError(f'unsupported PTP PCS latency basis: {basis}')
        value = fact['value']
        if value is None or not fact['source'] or (basis == 'measured' and fact['provisional']):
            raise ValueError(f'unmeasured PTP PCS latency for {fec_mode}')
        if not isinstance(value, int):
            raise ValueError('PTP PCS latencies must be integer nanoseconds')
        if basis == 'owner_accepted':
            acceptance = fact.get('acceptance', {})
            if not isinstance(acceptance, dict):
                raise ValueError('owner acceptance must be an object')
            if fec_mode != 'off' or type(value) is not int or value != 0:
                raise ValueError('owner-accepted PCS correction requires off mode and explicit 0 ns')
            if any(not isinstance(acceptance.get(key), str) or not acceptance[key].strip()
                   for key in ('statement', 'date', 'evidence_reference')):
                raise ValueError('owner acceptance requires statement, date and evidence_reference')
            try:
                date.fromisoformat(acceptance['date'])
            except ValueError:
                raise ValueError('owner acceptance requires an ISO calendar date') from None
            if acceptance.get('timezone') != 'America/Los_Angeles':
                raise ValueError('owner acceptance date must identify America/Los_Angeles')
        directions[name] = dict(basis=basis, correction_ns=value, source=fact['source'])
        if basis == 'owner_accepted':
            directions[name]['acceptance'] = dict(acceptance)
    owner = any(fact['basis'] == 'owner_accepted' for fact in directions.values())
    corrections = [fact['correction_ns'] for fact in directions.values()]
    message = (f'PTP PCS latency ({fec_mode}): owner-accepted, not separately calibrated; correction 0 ns'
               if owner else f'PTP PCS latency ({fec_mode}): measured corrections {corrections} ns')
    if owner and any(corrections):
        message += f'; direction-specific corrections {corrections} ns'
    return dict(fec_mode=fec_mode, correction_ns=corrections, directions=directions,
                pcs_separately_calibrated=not owner, commissioned=False, message=message)


def ptp_latency(calibration, fec_mode):
    """Effective ingress/egress corrections; acceptance is never inferred from zero."""
    return tuple(ptp_latency_plan(calibration, fec_mode)['correction_ns'])


def accepted_classes(ptp_config):
    # The v22 list is ordered-by system: sysrepo may reorder keyed entries.
    # Interpret the complete membership set, as MP 13.4.1 permits.
    return tuple(sorted((entry["clock-classes"] for entry in ptp_config.get("accepted-clock-classes", [])),
                        reverse=True)) or ACCEPTED_CLOCK_CLASSES


def validate_config(sync):
    """Writable v22 subset; libyang owns types, ranges and feature constraints."""
    def supported(node, leaves, path):
        for key in node.keys() - set(leaves.split()):
            raise ValueError(f"{path}/{key} is not implemented as writable")
    supported(sync, "ptp-config ptp-status synce-config synce-status", "sync")
    # These model defaults exist even without SyncE support. No SyncE edit is applied.
    for name, defaults in (("synce-config", {"acceptance-list-of-ssm": ["PRC"]}),
                           ("synce-status", {"reporting-period": 10})):
        if sync.get(name, {}) not in ({}, defaults):
            raise ValueError("SyncE is not implemented")
    supported(sync.get("ptp-status", {}), "reporting-period", "ptp-status")
    config = sync.get("ptp-config", {})
    supported(config, "domain-number ptp-profile accepted-clock-classes delay-asymmetry g-8275-1-config", "ptp-config")
    if config.get("ptp-profile", "G_8275_1") != "G_8275_1":
        raise ValueError("only G_8275_1 is supported")
    g8275 = config.get("g-8275-1-config", {})
    supported(g8275, "multicast-mac-address delay-asymmetry", "g-8275-1-config")
    if g8275.get("delay-asymmetry", 0) != 0:
        raise ValueError("use ptp-config/delay-asymmetry; the deprecated per-profile value is unsupported")


def ptp4l_config(ptp_config, interface, timestamping, uds_address, latency=None, epoch_armed=False,
                 *, role="slave", clock_class=6, clock_accuracy=0x21,
                 offset_scaled_log_variance=0x4E5D, time_source=0x20, utc_offset=37):
    validate_config({"ptp-config": ptp_config})
    assert timestamping in ("hardware", "software")
    assert role in ("slave", "master")
    if timestamping == "hardware" and (latency is None or any(v is None for v in latency)):
        raise ValueError("hardware timestamping requires qualified ingress/egress corrections")
    multicast = ptp_config.get("g-8275-1-config", {}).get("multicast-mac-address", "FORWARDABLE")
    # linuxptp configs/G.8275.1.cfg, with T-TSC / T-GM and O-RAN settings.
    # 3.1.1 calls clientOnly 'slaveOnly' (and serverOnly 'masterOnly').
    settings = {
        "dataset_comparison": "G.8275.x", "G.8275.defaultDS.localPriority": 128,
        "G.8275.portDS.localPriority": 128, "maxStepsRemoved": 255,
        "logAnnounceInterval": -3, "logSyncInterval": -4, "logMinDelayReqInterval": -4,
        "announceReceiptTimeout": 3, "network_transport": "L2", "delay_mechanism": "E2E",
        "slaveOnly": 1 if role == "slave" else 0,
        "twoStepFlag": 1, "domainNumber": ptp_config.get("domain-number", PTP_DOMAIN),
        "ptp_dst_mac": {"FORWARDABLE": "01:1B:19:00:00:00",
                        "NONFORWARDABLE": "01:80:C2:00:00:0E"}[multicast],
        "delayAsymmetry": ptp_config.get("delay-asymmetry", 0),
        "time_stamping": timestamping, "uds_address": uds_address,
    }
    if role == "slave":
        # The radio timebase latches its epoch from the PHC second edge, so the
        # PHC may step only before the epoch is armed: once (above 20 us) at the
        # first update, never after lock.
        settings["first_step_threshold"] = 0.0 if epoch_armed else 0.00002
        settings["step_threshold"] = 0.0
        if os.environ.get("ORU_PTP_SOURCE_GUARD") == "1":
            settings["oru_accepted_clock_classes"] = ",".join(map(str, accepted_classes(ptp_config)))
    else:
        settings.update(
            masterOnly=1, clockClass=int(clock_class),
            clockAccuracy=f"0x{int(clock_accuracy):02x}",
            offsetScaledLogVariance=f"0x{int(offset_scaled_log_variance):04x}",
            timeSource=f"0x{int(time_source):02x}", utc_offset=int(utc_offset),
        )
    if timestamping == "hardware":
        # Timestamp delivery can exceed the 1 ms default on this board.
        # This changes the wait, not the captured hardware timestamp.
        settings.update(ingressLatency=latency[0], egressLatency=latency[1],
                        tx_timestamp_timeout=100)
    return "[global]\n" + "".join(f"{key} {value}\n" for key, value in settings.items()) + f"[{interface}]\n"


def pps_phase_error_ns(extts_ns, *, clock_hz=245760000, capture_latency_clocks=PPS_CAPTURE_LATENCY_CLOCKS):
    """Signed 1PPS phase residual in [-0.5 s, +0.5 s) after fixed capture latency."""
    assert clock_hz > 0 and capture_latency_clocks >= 0
    latency_ns = round(capture_latency_clocks * 1_000_000_000 / clock_hz)
    corrected = int(extts_ns) - latency_ns
    return ((corrected + 500_000_000) % 1_000_000_000) - 500_000_000


def pps_target_tai_seconds(system_utc_s, tai_utc_offset_s=37, *, explicit_tai_s=None):
    """Integer TAI second aligned to the nearest 1PPS rising edge."""
    if explicit_tai_s is not None:
        assert type(explicit_tai_s) is int and explicit_tai_s > 0
        return explicit_tai_s
    assert type(tai_utc_offset_s) is int and tai_utc_offset_s > 0
    return int(round(system_utc_s)) + tai_utc_offset_s


def pps_lock_tolerance_ns(clock_hz=245760000, tolerance_clocks=2):
    """Maximum allowed 1PPS EXTTS phase residual (default 2 radio clocks)."""
    assert clock_hz > 0 and tolerance_clocks >= 1
    return tolerance_clocks * 1e9 / clock_hz


class _LinuxPhcIo:
    """Direct Linux /dev/ptpN EXTTS + clock_gettime/settime/adjtime adapter."""
    def __init__(self, phc_path):
        import ctypes as c
        import fcntl
        import struct
        self._c, self._fcntl, self._struct = c, fcntl, struct
        self.fd = os.open(str(phc_path), os.O_RDWR)
        self.clock_id = (~self.fd << 3) | 3  # Linux FD_TO_CLOCKID(fd)
        self.libc = c.CDLL(None, use_errno=True)
        class Timespec(c.Structure):
            _fields_ = [('tv_sec', c.c_long), ('tv_nsec', c.c_long)]
        class Timex(c.Structure):
            _fields_ = ([('modes', c.c_uint)] +
                        [(n, c.c_long) for n in ('offset', 'freq', 'maxerror', 'esterror')] +
                        [('status', c.c_int)] +
                        [(n, c.c_long) for n in ('constant', 'precision', 'tolerance', 'tv_sec', 'tv_usec', 'tick', 'ppsfreq', 'jitter')] +
                        [('shift', c.c_int)] +
                        [(n, c.c_long) for n in ('stabil', 'jitcnt', 'calcnt', 'errcnt', 'stbcnt')] +
                        [('tai', c.c_int), ('reserved', c.c_int * 11)])
        self._Timespec, self._Timex = Timespec, Timex
        self.libc.clock_gettime.argtypes = [c.c_int, c.POINTER(Timespec)]
        self.libc.clock_settime.argtypes = [c.c_int, c.POINTER(Timespec)]
        self.libc.clock_adjtime.argtypes = [c.c_int, c.POINTER(Timex)]

    def enable_extts(self, enable):
        flags = (PTP_ENABLE_FEATURE | PTP_RISING_EDGE) if enable else 0
        req = self._struct.pack('<IIII', 0, flags, 0, 0)
        self._fcntl.ioctl(self.fd, PTP_EXTTS_REQUEST, req)

    def read_extts_ns(self, timeout_s):
        ready, _, _ = select.select([self.fd], [], [], max(0.0, timeout_s))
        if not ready:
            raise TimeoutError('timed out waiting for J7 1PPS EXTTS event')
        raw = os.read(self.fd, 32)
        if len(raw) != 32:
            raise RuntimeError(f'short PTP EXTTS read: {len(raw)} bytes')
        sec, nsec, _rsv, index, _flags, _r0, _r1 = self._struct.unpack('<qIIIIII', raw)
        assert index == 0, f'unexpected EXTTS channel {index}'
        return sec * 1_000_000_000 + nsec

    def gettime_ns(self):
        ts = self._Timespec()
        if self.libc.clock_gettime(self.clock_id, self._c.byref(ts)) != 0:
            raise OSError(self._c.get_errno(), 'PHC clock_gettime failed')
        return ts.tv_sec * 1_000_000_000 + ts.tv_nsec

    def settime_ns(self, ns):
        sec, rem = divmod(int(ns), 1_000_000_000)
        ts = self._Timespec(sec, rem)
        if self.libc.clock_settime(self.clock_id, self._c.byref(ts)) != 0:
            raise OSError(self._c.get_errno(), 'PHC clock_settime failed')

    def step_ns(self, delta_ns):
        delta_ns = int(delta_ns)
        if abs(delta_ns) < 500_000_000:
            tx = self._Timex()
            tx.modes = ADJ_SETOFFSET | ADJ_NANO
            sec, rem = divmod(delta_ns, 1_000_000_000)
            tx.tv_sec, tx.tv_usec = sec, rem
            if self.libc.clock_adjtime(self.clock_id, self._c.byref(tx)) != 0:
                raise OSError(self._c.get_errno(), 'PHC clock_adjtime(ADJ_SETOFFSET) failed')
        else:
            self.settime_ns(self.gettime_ns() + delta_ns)

    def close(self):
        os.close(self.fd)


def discipline_phc_to_pps(phc_path, *, clock_hz=245760000, tai_utc_offset_s=37,
                          tolerance_clocks=2, explicit_tai_s=None, required_locked_edges=3,
                          timeout_s=30, capture_latency_clocks=PPS_CAPTURE_LATENCY_CLOCKS,
                          io_ops=None, wall_clock=time.time, mono_clock=time.monotonic):
    """Align PHC phase and TAI integer second to J7 GPSDO 1PPS via EXTTS.

    Subtracts the fixed 2-radio-clock hardware synchronizer latency, steps the
    PHC onto the target TAI second, and verifies `required_locked_edges`
    consecutive 1PPS rising edges within `tolerance_clocks` radio clocks.
    """
    assert required_locked_edges >= 1 and timeout_s > 0
    tol_ns = pps_lock_tolerance_ns(clock_hz, tolerance_clocks)
    latency_ns = round(capture_latency_clocks * 1_000_000_000 / clock_hz)
    io = _LinuxPhcIo(phc_path) if io_ops is None else io_ops
    edges = []
    locked = 0
    deadline = mono_clock() + timeout_s
    initialized = False
    try:
        io.enable_extts(True)
        while locked < required_locked_edges:
            remaining = deadline - mono_clock()
            if remaining <= 0:
                raise TimeoutError(f'J7 1PPS phase discipline did not lock within {timeout_s} s: {edges[-3:]}')
            extts_ns = io.read_extts_ns(min(remaining, 2.5))
            corrected_ns = extts_ns - latency_ns
            if not initialized:
                target_sec = pps_target_tai_seconds(wall_clock(), tai_utc_offset_s, explicit_tai_s=explicit_tai_s)
                delta_ns = target_sec * 1_000_000_000 - corrected_ns
                if delta_ns != 0:
                    io.step_ns(delta_ns)
                edges.append(dict(extts_ns=extts_ns, target_tai_s=target_sec, step_ns=delta_ns, phase_error_ns=None))
                initialized = True
                continue
            err_ns = pps_phase_error_ns(extts_ns, clock_hz=clock_hz, capture_latency_clocks=capture_latency_clocks)
            if abs(err_ns) <= tol_ns:
                locked += 1
                edges.append(dict(extts_ns=extts_ns, phase_error_ns=err_ns, step_ns=0, locked_streak=locked))
            else:
                locked = 0
                io.step_ns(-err_ns)
                edges.append(dict(extts_ns=extts_ns, phase_error_ns=err_ns, step_ns=-err_ns, locked_streak=0))
        locked_errors = [abs(e['phase_error_ns']) for e in edges[-required_locked_edges:]]
        return dict(status='LOCKED', phc=str(phc_path), clock_hz=clock_hz,
                    capture_latency_clocks=capture_latency_clocks, capture_latency_ns=latency_ns,
                    tolerance_clocks=tolerance_clocks, tolerance_ns=tol_ns,
                    tai_utc_offset_s=tai_utc_offset_s, locked_edges=locked,
                    max_abs_error_ns=max(locked_errors), edges=edges)
    finally:
        try:
            io.enable_extts(False)
        finally:
            if io_ops is None:
                io.close()


class PtpMonitor:
    DATASETS = ("PORT_DATA_SET", "TIME_STATUS_NP", "PARENT_DATA_SET",
                "TIME_PROPERTIES_DATA_SET", "CURRENT_DATA_SET", "DEFAULT_DATA_SET")

    def __init__(self, pmc, uds_address, domain, accepted_clock_classes=ACCEPTED_CLOCK_CLASSES, role="slave"):
        assert role in ("slave", "master")
        self.command = [str(pmc), "-u", "-b", "0", "-d", str(domain), "-s", str(uds_address)]
        self.accepted_clock_classes = accepted_clock_classes
        self.role = role

    def publish_grandmaster(self, *, clock_class=6, utc_offset=37, clock_accuracy=0x21,
                            offset_scaled_log_variance=0x4E5D, time_source=0x20):
        settings = (f"SET GRANDMASTER_SETTINGS_NP clockClass {int(clock_class)} "
                    f"clockAccuracy 0x{int(clock_accuracy):02x} "
                    f"offsetScaledLogVariance 0x{int(offset_scaled_log_variance):04x} "
                    f"currentUtcOffset {int(utc_offset)} leap61 0 leap59 0 "
                    "currentUtcOffsetValid 1 ptpTimescale 1 timeTraceable 1 "
                    f"frequencyTraceable 1 timeSource 0x{int(time_source):02x}")
        result = subprocess.run([*self.command, settings], check=True, capture_output=True, text=True, timeout=3)
        if "RESPONSE MANAGEMENT GRANDMASTER_SETTINGS_NP" not in result.stdout:
            raise RuntimeError("pmc GRANDMASTER_SETTINGS_NP failed: " + result.stdout)
        return result.stdout

    def status(self):
        """Return (YANG ptp-status, numeric inputs); one local physical port."""
        return self.parse(self.query())

    def query(self):
        # pmc 3.1.1 batch mode exits after only 100 ms without a reply. Keep
        # stdin open until all six responses arrive, in one pmc process. Send
        # one command per response so fgets cannot prefetch pending commands.
        output, deadline = b"", time.monotonic() + 2
        with subprocess.Popen(self.command, stdin=subprocess.PIPE, stdout=subprocess.PIPE,
                              stderr=subprocess.STDOUT, bufsize=0) as child:
            try:
                for name in self.DATASETS:
                    child.stdin.write(f"GET {name}\n".encode())
                    while f"RESPONSE MANAGEMENT {name}".encode() not in output:
                        ready, _, _ = select.select([child.stdout], [], [], max(0, deadline - time.monotonic()))
                        if not ready:
                            raise TimeoutError(f"pmc response timed out: {output.decode()}")
                        data = os.read(child.stdout.fileno(), 65536)
                        if not data:
                            raise RuntimeError(f"pmc exited before all responses: {output.decode()}")
                        output += data
                child.stdin.close()
                child.stdin = None
                tail, _ = child.communicate(timeout=max(0, deadline - time.monotonic()))
                output += tail
                if child.returncode:
                    raise subprocess.CalledProcessError(child.returncode, self.command, output=output)
            finally:
                if child.poll() is None:
                    child.kill()  # Only this owned pmc process; context manager reaps it.
        return output.decode()

    def parse(self, output):
        datasets, fields = {}, None
        for line in output.splitlines():
            header = re.search(r"RESPONSE MANAGEMENT (\w+)\s*$", line)
            if header:
                fields = datasets.setdefault(header[1], {})
            elif fields is not None and line.startswith("\t\t"):
                key, value = line.split(maxsplit=1)
                fields[key] = value.strip()
        if set(datasets) != set(self.DATASETS):
            raise RuntimeError("pmc did not supply all PTP datasets")
        port, timing, parent, properties, current, local = (datasets[name] for name in self.DATASETS)
        gm_present = timing["gmPresent"] == "true"
        port_state = port["portState"]
        gm_class = int(parent["gm.ClockClass"])
        if self.role == "master":
            locked = port_state == "MASTER" and gm_class in self.accepted_clock_classes and properties["ptpTimescale"] == "1"
            connected = port_state == "MASTER"
        else:
            locked = port_state == "SLAVE" and gm_present
            connected = gm_present and port_state in ("SLAVE", "UNCALIBRATED", "PASSIVE")
        source_state = ("DISABLED" if not connected else
                        "NOK" if gm_class not in self.accepted_clock_classes or properties["ptpTimescale"] != "1" else
                        "PARENT" if locked else "OK")
        def identity(value):
            return "0x" + value.replace(".", "")
        source_clock, source_port = parent["parentPortIdentity"].split("-")
        source = {"local-port-number": LOCAL_PORT_NUMBER,
                  "state": source_state, "source-clock-identity": identity(source_clock),
                  "source-port-number": int(source_port),
                  "grandmaster-clock-identity": identity(parent["grandmasterIdentity"])}
        for leaf, field in (("priority1", "grandmasterPriority1"), ("clock-class", "gm.ClockClass"),
                            ("clock-accuracy", "gm.ClockAccuracy"),
                            ("offset-scaled-log-variance", "gm.OffsetScaledLogVariance"),
                            ("priority2", "grandmasterPriority2")):
            source[leaf] = int(parent[field], 0)
        for leaf, field in (("leap61", "leap61"), ("leap59", "leap59"),
                            ("current-utc-offset-valid", "currentUtcOffsetValid"),
                            ("ptp-timescale", "ptpTimescale"), ("time-traceable", "timeTraceable"),
                            ("frequency-traceable", "frequencyTraceable")):
            source[leaf] = bool(int(properties[field]))
        source["current-utc-offset"] = int(properties["currentUtcOffset"])
        source["time-source"] = int(properties["timeSource"], 0)
        # Source quality fields are explicitly not relevant when DISABLED.
        # Linuxptp retains stale parent data after loss: do not present it as
        # a current Announce. For controllers requiring a numeric class even
        # in this state, expose the actual local fallback class (255 for this
        # client-only clock), with DISABLED making its non-source status explicit.
        if source_state == "DISABLED":
            source = {"local-port-number": LOCAL_PORT_NUMBER, "state": "DISABLED",
                      "clock-class": int(local["clockClass"])}
        # Local twoStepFlag/stepsRemoved do not describe the received Announce;
        # pmc does not expose source two-step-flag or steps-removed. Omit both.
        status = {"lock-state": "LOCKED" if locked else "UNLOCKED",
                  "clock-class": int(local["clockClass"]),
                  "clock-identity": identity(local["clockIdentity"]), "sources": [source]}
        numbers = {"port_state": port_state, "master_offset_ns": float(current["offsetFromMaster"]),
                   "mean_path_delay_ns": float(current["meanPathDelay"]), "gm_clock_class": gm_class,
                   "ptp_timescale": properties["ptpTimescale"] == "1"}
        return status, numbers


def system_tai_offset():
    """Read Linux's TAI offset with adjtimex modes=0; never adjust a clock."""
    import ctypes as c
    # The supported host/board ABI is LP64 (x86_64/aarch64 Linux).
    assert c.sizeof(c.c_long) == 8
    class Timex(c.Structure):
        _fields_ = ([('modes', c.c_uint)] +
                    [(name, c.c_long) for name in ('offset','freq','maxerror','esterror')] +
                    [('status', c.c_int)] +
                    [(name, c.c_long) for name in ('constant','precision','tolerance','tv_sec','tv_usec','tick','ppsfreq','jitter')] +
                    [('shift', c.c_int)] +
                    [(name, c.c_long) for name in ('stabil','jitcnt','calcnt','errcnt','stbcnt')] +
                    [('tai', c.c_int), ('reserved', c.c_int * 11)])
    value=Timex()  # modes=0 is the read-only syscall operation.
    read=c.CDLL(None,use_errno=True).adjtimex
    read.argtypes=[c.POINTER(Timex)];read.restype=c.c_int
    if read(c.byref(value)) < 0:
        raise OSError(c.get_errno(), 'adjtimex TAI read failed')
    return value.tai


def tai_utc_offset(calibration):
    """The RU calibration's TAI-UTC fact, the only configured source of the offset."""
    fact=calibration.get('ptp',{}).get('tai_utc_offset_s')
    if (not isinstance(fact,dict) or type(fact.get('value')) is not int or fact['value'] <= 0 or
            fact.get('basis') != 'laboratory_convention' or not fact.get('source')):
        raise RuntimeError('HOST_CLOCK_TAI_UNCONFIGURED: ru_calibration.json needs ptp.tai_utc_offset_s '
                           '{value: positive seconds, basis: laboratory_convention, source}')
    return fact['value']


def configured_timescale(offset):
    """Linux's TAI offset is read, never set: 0 (unset after boot) stays as it is."""
    assert type(offset) is int and offset > 0, ('configured TAI-UTC offset', offset)
    kernel=system_tai_offset()
    if kernel not in (0,offset):
        raise RuntimeError(f'HOST_CLOCK_TAI_MISMATCH: kernel TAI offset {kernel} s, '
                           f'ru_calibration.json ptp.tai_utc_offset_s {offset} s')
    return dict(tai_utc_offset=offset,offset_source='ru_calibration',kernel_tai_offset=kernel,
                statement=f"TAI-UTC {offset} s from the calibration file (ru_calibration.json "
                          "ptp.tai_utc_offset_s), the laboratory's convention, not a UTC traceability "
                          f"claim; CLOCK_TAI on this host is not changed (kernel TAI offset {kernel} s)")


def host_clock_command(interface, ptp, configured, binary='phc2sys'):
    """PHC is always the source; CLOCK_REALTIME is the only adjusted clock.

    A valid PTP-advertised UTC offset wins; otherwise the configured one applies."""
    status,numbers=ptp
    source=next((s for s in status.get('sources', []) if s.get('ptp-timescale') and
                 s.get('current-utc-offset-valid')), None)
    if not numbers.get('ptp_timescale'):
        raise RuntimeError('HOST_CLOCK_UNKNOWN_TAI: PHC must use the PTP timescale')
    facts=(dict(tai_utc_offset=source['current-utc-offset'],offset_source='ptp_time_properties')
           if source else configured_timescale(configured))
    offset=facts['tai_utc_offset']
    if type(offset) is not int or offset <= 0:
        raise RuntimeError('HOST_CLOCK_UNKNOWN_TAI: the PTP-advertised UTC offset must be positive')
    command=[str(binary),'-s',interface,'-c','CLOCK_REALTIME','-O',str(-offset),'-m']
    return command,dict(source_clock=interface,destination_clock='CLOCK_REALTIME',**facts,argv=command)


class HostClockFollower:
    """Own one PHC-to-host follower, including UTC-offset updates and cleanup."""
    def __init__(self, interface, directory, configured):
        """`configured` is tai_utc_offset(calibration)."""
        self.interface,self.directory,self.configured=interface,Path(directory),configured
        self.child=self.log=self.receipt=None

    def check(self):
        if self.child is not None and self.child.poll() is not None:
            raise RuntimeError('HOST_CLOCK_FAILED: phc2sys exited; retain host-clock.log')

    def ensure(self, ptp):
        binary=Path(os.environ.get('LINUXPTP',''))/'phc2sys'
        executable=shutil.which(str(binary))
        if not executable:
            raise RuntimeError('HOST_CLOCK_UNAVAILABLE: phc2sys executable not found')
        try:
            command,receipt=host_clock_command(self.interface,ptp,self.configured,executable)
        except BaseException:
            self.stop()
            raise
        self.check()
        if self.receipt != receipt:
            self.stop()
            self.log=(self.directory/'host-clock.log').open('a')
            try:
                self.child=subprocess.Popen(command,stdout=self.log,stderr=subprocess.STDOUT)
                self.check()
                from startup_trace import write_json
                write_json(self.directory/'host-clock.json',receipt)
                self.receipt=receipt
            except BaseException:
                self.stop()
                raise
        return self.receipt

    def stop(self):
        try:
            if self.child is not None:
                if self.child.poll() is None:self.child.terminate()
                try:self.child.wait(timeout=5)
                except subprocess.TimeoutExpired:
                    self.child.kill();self.child.wait(timeout=5)
        finally:
            self.child=None
            if self.log is not None:self.log.close()
            self.log=self.receipt=None


class SyncState:
    """o-ran-sync sync-state (MP v22 13.2, Figure 13.2-1).

    `radio_locked` combines Clock Wizard lock, RFDC PLL lock and fabric time
    validity. It cannot detect LMK holdover after external 10 MHz loss. PTP loss
    with the radio reference intact is HOLDOVER when `holdover_s` > 0 (the
    optional state; 0 disables it); losing the radio reference is FREERUN.
    """

    def __init__(self, accepted_clock_classes, holdover_s, max_offset_ns=None,
                 min_lock_s=0, source_guarded=False):
        assert math.isfinite(holdover_s) and holdover_s >= 0
        assert math.isfinite(min_lock_s) and min_lock_s >= 0
        self.accepted_clock_classes, self.holdover_s = accepted_clock_classes, holdover_s
        self.max_offset_ns = max_offset_ns
        self.min_lock_s = min_lock_s
        self.source_guarded = bool(source_guarded)
        self.state, self.holdover_since, self.locked_since = "FREERUN", None, None
        self.listeners = []

    def ptp_reference_locked(self, ptp):
        status, numbers = ptp
        return (status["lock-state"] == "LOCKED" and numbers["ptp_timescale"] and
                numbers["gm_clock_class"] in self.accepted_clock_classes and
                math.isfinite(numbers.get("master_offset_ns", math.nan)))

    def ptp_locked(self, ptp):
        # Strict convergence is required for initial epoch admission and
        # reacquisition. A radio/PHC epoch tolerance is not an RF time-error
        # limit and must not be applied to every sample of a tracking servo.
        return (self.ptp_reference_locked(ptp) and
                (self.max_offset_ns is None or abs(ptp[1]["master_offset_ns"]) <= self.max_offset_ns))

    def update(self, now_s, ptp, radio_locked, *, same_reference=True):
        """`ptp` is PtpMonitor.status(); listeners see every state change."""
        ptp_locked = (self.ptp_reference_locked(ptp) if self.state == "LOCKED" and same_reference
                      else self.ptp_locked(ptp))
        _, numbers = ptp
        trained = self.locked_since is not None and now_s - self.locked_since >= self.min_lock_s
        state = self.state
        if not radio_locked:
            state = "FREERUN"
        elif ptp_locked:
            state = "LOCKED"
        elif state == "LOCKED":
            # Qualified holdover requires a trained lock and a held actuator.
            port = numbers.get("port_state")
            quality_rejected = (numbers["gm_clock_class"] not in self.accepted_clock_classes
                                or not numbers["ptp_timescale"])
            actuator_held = (
                self.min_lock_s == 0
                or port in ("LISTENING", "DISABLED", "FAULTY")
                or (quality_rejected and (port == "UNCALIBRATED" or (port == "SLAVE" and self.source_guarded)))
            )
            state = "HOLDOVER" if self.holdover_s > 0 and trained and actuator_held else "FREERUN"
        elif state == "HOLDOVER" and now_s - self.holdover_since >= self.holdover_s:
            state = "FREERUN"
        if state == "LOCKED":
            if self.locked_since is None:
                self.locked_since = now_s
        else:
            self.locked_since = None
        if state != self.state:
            self.state = state
            self.holdover_since = now_s if state == "HOLDOVER" else None
            for listener in self.listeners:
                listener(state)
        return state


class SyncAuthority:
    """App event-loop owner of linuxptp, radio readiness and sync notifications."""
    def __init__(self, interface, directory, platform, holdover_s, notify, set_condition, tai_utc,
                 *, sync_mode="ptp_slave"):
        """`tai_utc` is tai_utc_offset(calibration)."""
        assert sync_mode in ("ptp_slave", "clockmatrix", "gpsdo_gm")
        self.interface, self.directory, self.platform = interface, Path(directory), platform
        self.notify, self.set_condition = notify, set_condition
        self.sync_mode = "ptp_slave" if sync_mode == "clockmatrix" else sync_mode
        self.tai_utc = tai_utc
        self._gm_published = False
        limit = None
        if platform is not None:
            h = platform.hardware
            # !HEURISTIC!: bound servo residual by the authored timebase tolerance
            # for epoch admission/reacquisition, pending board characterization.
            # This is a PHC residual bound, not a measurement of TAE at RF.
            limit = h["timebase"]["tolerance_cycles"] * 1e9 / h["clock_hz"]
        guarded = os.environ.get("ORU_PTP_SOURCE_GUARD") == "1"
        if holdover_s > 0 and platform is not None and not guarded:
            raise RuntimeError("HOLDOVER_REQUIRES_SOURCE_QUALITY_ACTUATOR_GUARD")
        self.sync = SyncState(ACCEPTED_CLOCK_CLASSES, holdover_s, limit,
                              min_lock_s=20 if holdover_s > 0 else 0,
                              source_guarded=guarded)
        self.child, self.writer, self.log, self.config, self.monitor = None, None, None, None, None
        self.launch = None
        self.host_clock = HostClockFollower(interface, self.directory, tai_utc)
        self.uds = self.directory / "ptp4l.sock"
        self.next_poll, self.last_report = 0, float("-inf")
        self.reported, self.condition = None, object()
        self.ptp = ({"lock-state": "UNLOCKED"}, {"gm_clock_class": 255, "ptp_timescale": False})

    def document(self):
        return {"sync-status": {"sync-state": self.sync.state, "supported-reference-types": [{"item": "PTP"}]},
                "sync-capability": {"boundary-clock-supported": False, "extended-ql-tlv-supported": False},
                # MP v22 13.5: class of the clock controlled by the O-RU.
                # The selected reference is usable only in the one full LOCKED state.
                "ptp-status": {**self.ptp[0], "clock-class": self.ptp[1]["gm_clock_class"]
                    if self.sync.state == "LOCKED" else 255, "partial-timing-supported": False},
                # v22 unconditionally requires at least one SyncE source even
                # without SYNCE in supported-reference-types. This port is unused.
                "synce-status": {"lock-state": "UNLOCKED", "sources": [
                    {"local-port-number": LOCAL_PORT_NUMBER, "state": "DISABLED"}]}}

    def configure(self, config):
        validate_config(config)
        ptp = config.get("ptp-config", {})
        if ptp == self.config:
            return
        self.stop()
        self._gm_published = False
        role = "master" if self.sync_mode == "gpsdo_gm" else "slave"
        self.sync.accepted_clock_classes = accepted_classes(ptp)
        binary = Path(os.environ.get("LINUXPTP", ""))
        self.monitor = PtpMonitor(binary / "pmc", self.uds, ptp.get("domain-number", PTP_DOMAIN),
                                  self.sync.accepted_clock_classes, role=role)
        config_file = self.directory / "ptp4l.cfg"
        configuration = ptp4l_config(ptp, self.interface, "hardware" if self.platform else "software",
            self.uds, self.platform.latency if self.platform else None,
            epoch_armed=self.platform.epoch_armed if self.platform else False,
            role=role, utc_offset=self.tai_utc)
        if self.platform:
            configuration = "# " + self.platform.ptp_pcs_latency["message"] + "\n" + configuration
        config_file.write_text(configuration)
        self.log = (self.directory / "ptp4l.log").open("a")
        if self.platform:
            self.log.write(self.platform.ptp_pcs_latency["message"]+"\n")
            self.log.flush()
        chrt, cat = shutil.which("chrt"), shutil.which("cat")
        if not chrt:
            self.stop()
            raise RuntimeError("PTP_REALTIME_UNAVAILABLE: chrt executable not found")
        executable = shutil.which(str(binary / "ptp4l"))
        if not executable or not cat:
            self.stop()
            raise RuntimeError("PTP_LAUNCH_UNAVAILABLE: ptp4l and cat executables are required")
        executable = str(Path(executable).resolve())
        try:
            version = subprocess.check_output([executable, "-v"], text=True,
                stderr=subprocess.STDOUT, timeout=3).strip()
            if not version:
                raise RuntimeError("PTP_LAUNCH_UNAVAILABLE: empty ptp4l version")
            identity = dict(binary_path=executable, version=version,
                sha256=hashlib.sha256(Path(executable).read_bytes()).hexdigest())
            self.log.write(json.dumps(dict(type="ptp_binary", **identity)) + "\n")
            self.log.flush()
            servo = [chrt, "--fifo", str(PTP_FIFO_PRIORITY), executable, "-q", "-i", self.interface,
                     "-f", str(config_file), "--summary_interval", "-4", "-m"]
            writer = [chrt, "--other", "0", cat]
            self.child = subprocess.Popen(servo, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
            self.writer = subprocess.Popen(writer, stdin=self.child.stdout, stdout=self.log, stderr=self.log)
            self.child.stdout.close()  # Only the writer owns the read end now.
            self.launch = dict(**identity, servo_argv=servo, writer_argv=writer,
                servo_schedule=self.schedule(self.child, os.SCHED_FIFO, PTP_FIFO_PRIORITY),
                writer_schedule=self.schedule(self.writer, os.SCHED_OTHER, 0),
                separate_log_writer=True, summary_interval=-4, syslog=False)
            self.log.write(json.dumps(dict(type="ptp_launch", **self.launch)) + "\n")
            self.log.flush()
            (self.directory / "ptp-launch.json").write_text(json.dumps(self.launch, indent=2) + "\n")
        except BaseException:
            self.stop()
            raise
        self.config = copy.deepcopy(ptp)
        self.next_poll = 0

    @staticmethod
    def schedule(child, policy, priority):
        """Read back chrt's completed change; never accept inherited scheduling."""
        deadline = time.monotonic() + 2
        while child.poll() is None:
            try:
                actual = os.sched_getscheduler(child.pid)
                parameter = os.sched_getparam(child.pid).sched_priority
                if (actual, parameter) == (policy, priority):
                    return dict(policy="SCHED_FIFO" if actual == os.SCHED_FIFO else "SCHED_OTHER", priority=parameter)
            except ProcessLookupError:
                break
            if time.monotonic() >= deadline:
                break
            time.sleep(.01)
        raise RuntimeError(f"PTP_REALTIME_UNAVAILABLE: child {child.pid} did not obtain policy={policy} priority={priority}")

    @staticmethod
    def selected_parent(status):
        return tuple((s.get("grandmaster-clock-identity"), s.get("source-clock-identity"), s.get("source-port-number"))
                     for s in status.get("sources", ()))

    def poll(self, config):
        previous_monitor, previous_status = self.monitor, self.ptp[0]
        self.configure(config)
        now = time.monotonic()
        if now < self.next_poll:
            return
        self.next_poll = now + 0.5
        try:
            if self.child.poll() is not None or self.writer.poll() is not None or not self.uds.exists():
                raise RuntimeError("ptp4l is unavailable")
            if self.sync_mode == "gpsdo_gm" and not self._gm_published:
                if self.platform and not getattr(self.platform, "pps_disciplined", False):
                    self.platform.discipline_pps(self.tai_utc)
                self.monitor.publish_grandmaster(clock_class=6, utc_offset=self.tai_utc)
                self._gm_published = True
            self.ptp = self.monitor.status()
            if self.platform:
                self.host_clock.check()
                if self.sync.ptp_locked(self.ptp):
                    self.host_clock.ensure(self.ptp)
        except (OSError, RuntimeError, TimeoutError, subprocess.SubprocessError) as error:
            self.ptp = ({"lock-state": "UNLOCKED"}, {"gm_clock_class": 255, "ptp_timescale": False})
            if self.reported == "LOCKED":
                print(f"PTP monitor: {error}", flush=True)
        locked = self.platform.locked() if self.platform else True
        # A loss first passes through FREERUN/carrier teardown; rearm can only
        # occur on a later poll, with an acceptable, converged PTP reference.
        if self.platform and not locked and self.sync.state == "FREERUN" and self.sync.ptp_locked(self.ptp):
            try:
                self.platform.arm_epoch()
                locked = self.platform.locked()
            except RuntimeError as error:
                print(f"radio epoch: {error}", flush=True)
        previous = self.sync.state
        # A changed parent or restarted ptp4l can appear LOCKED on the first poll.
        same_reference = (self.monitor is previous_monitor and
                          self.selected_parent(self.ptp[0]) == self.selected_parent(previous_status))
        state = self.sync.update(time.monotonic(), self.ptp, locked, same_reference=same_reference)
        # Raw linuxptp local/default class is diagnostic, never the standard leaf.
        offset = self.ptp[1].get("master_offset_ns", math.nan)
        (self.directory / "ptp-clock-diagnostic.json").write_text(json.dumps(dict(
            local_default_clock_class=self.ptp[0].get("clock-class"),
            selected_source_class=self.ptp[1]["gm_clock_class"],
            reported_clock_class=self.document()["ptp-status"]["clock-class"],
            master_offset_ns=offset if math.isfinite(offset) else None,
            epoch_admission_limit_ns=self.sync.max_offset_ns,
            epoch_admission_converged=self.sync.ptp_locked(self.ptp),
            radio_reference_locked=bool(locked))) + "\n")
        condition = "DEPENDENCY" if state == "FREERUN" else None
        if self.condition != condition:
            self.set_condition("sync lost", condition)
            self.condition = condition
        if self.platform:
            self.platform.write_receipt('sync-status.json', dict(sync_state=state, ptp_launch=self.launch))
        if state != previous:
            if self.platform:
                print(f"sync-state {state}; {self.platform.ptp_pcs_latency['message']}", flush=True)
            self.notify("synchronization-state-change", {"sync-state": state})
        # MP 13.5: only lock-state changes, respecting the configured minimum
        # reporting period. Coalesce changes during that interval to current state.
        lock = self.ptp[0]["lock-state"]
        period = config.get("ptp-status", {}).get("reporting-period", 10)
        if lock != self.reported and time.monotonic() - self.last_report >= period:
            self.notify("ptp-state-change", {"ptp-state": lock})
            self.reported, self.last_report = lock, time.monotonic()

    def stop(self):
        self.host_clock.stop()
        # Both processes belong to this authority; no process-name/group kills.
        children = [child for child in (self.child, self.writer) if child is not None]
        for child in children:
            if child.poll() is None:
                child.terminate()
        if self.child is not None and self.child.stdout is not None:
            self.child.stdout.close()  # Also covers writer launch failure.
        for child in children:
            try:
                child.wait(timeout=5)
            except subprocess.TimeoutExpired:
                child.kill()
                child.wait(timeout=5)
        self.child = self.writer = None
        if self.log is not None:
            self.log.close()
            self.log = None
        self.uds.unlink(missing_ok=True)


def follow_host_clock(argv=None):
    """Follow the PHC only while the caller's owned ptp4l process is alive."""
    import argparse
    parser=argparse.ArgumentParser(description=follow_host_clock.__doc__)
    parser.add_argument('interface');parser.add_argument('directory',type=Path)
    parser.add_argument('--ptp-pid',type=int,required=True)
    parser.add_argument('--ptp-socket',required=True)
    parser.add_argument('--role',choices=('MASTER','SLAVE'),required=True)
    parser.add_argument('--calibration',type=Path,required=True,help='ru_calibration.json with ptp.tai_utc_offset_s')
    args=parser.parse_args(argv)
    binary=Path(os.environ.get('LINUXPTP',''))/'pmc'
    monitor=PtpMonitor(binary,args.ptp_socket,PTP_DOMAIN)
    follower=HostClockFollower(args.interface,args.directory,tai_utc_offset(json.loads(args.calibration.read_text())))
    def interrupted(signum, frame):raise SystemExit(128+signum)
    previous={s:signal.signal(s,interrupted) for s in (signal.SIGINT,signal.SIGTERM)}
    try:
        # pidfd reports exit even before the parent reaps its child, without
        # PID-reuse races. Both deployed Linux kernels support this read-only API.
        with os.fdopen(os.pidfd_open(args.ptp_pid),'rb') as process:
            while not select.select([process],[],[],0.5)[0]:
                follower.check()
                if not Path(args.ptp_socket).exists():continue
                try:ptp=monitor.status()
                except (OSError,RuntimeError,TimeoutError,subprocess.SubprocessError):
                    if select.select([process],[],[],0)[0]:break
                    raise
                if ptp[1]['port_state']==args.role:follower.ensure(ptp)
        if follower.receipt is None:
            raise RuntimeError('HOST_CLOCK_UNAVAILABLE: PTP ended before a known-offset follower started')
        return 0
    finally:
        try:follower.stop()
        finally:
            for sig,handler in previous.items():signal.signal(sig,handler)


if __name__=='__main__':
    raise SystemExit(follow_host_clock())
