#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Real local NETCONF + production PM callbacks + the existing software radio.

The fixture replaces only CarrierController.boot's external packet interface:
its child runs RuSession with LoopbackTransport. No namespaces, raw sockets,
root helpers, mock NETCONF RPCs or fabricated counter values are involved.
"""
import argparse
import json
import os
from pathlib import Path
import subprocess
import sys
import tempfile
import threading
import time
from unittest.mock import patch

import client
import ru_mplane as ru
from lxml import etree
from ncclient.operations.rpc import RPCError

RU = Path(__file__).resolve().parent.parent / "ru"
PM = 'urn:o-ran:performance-management:1.0'


def fixture_server():
    radio = Path(os.environ['PM_LOOPBACK_RADIO'])
    def boot(controller, session):
        controller.config = ru.snapshot(session)
        controller.log = (controller.state / 'daemon.log').open('a', buffering=1)
        controller.child = subprocess.Popen([str(radio), str(controller.app.config_path),
            str(controller.app.deployment_path), str(RU / 'test/activation.json')],
            stdout=subprocess.PIPE, stderr=controller.log, text=True)
        controller.reader = threading.Thread(target=controller.read_output,
            args=(controller.child, controller.log), daemon=True)
        controller.reader.start()
    # Test double boundary only. All schema, NACM, config/oper callbacks,
    # notification emission and NETCONF transport are the shipped application.
    ru.CarrierController.boot = boot
    # The PM proof uses the software radio's explicit time; no PTP process,
    # timestamp ioctl or clock discipline is part of this unprivileged fixture.
    popen = subprocess.Popen
    def server_process(command, *args, **kwargs):
        if Path(command[0]).name == 'netopeer2-server' and 'PM_NETCONF_SERVER' in os.environ:
            command = [os.environ['PM_NETCONF_SERVER'], *command[1:]]
        return popen(command, *args, **kwargs)
    with patch.object(ru.SyncAuthority, 'poll', lambda *_: None), patch.object(ru.subprocess, 'Popen', side_effect=server_process):
        return ru.main()


def strict_schema_get(peer):
    from conformance import library, strict_get
    entries = library(peer)
    entry = next(e for (name, _), e in entries.items() if name == 'o-ran-file-management')
    assert etree.QName(entry).localname == 'module', 'file management must be implemented'
    result = strict_get(peer)
    assert result['valid'], result
    assert result['fetched_submodules'] > 0, 'declared includes were not retrieved'
    return result


def run(daemon, radio, memory_only=False, server=None):
    with tempfile.TemporaryDirectory(prefix='psl9-pm-netconf-') as directory:
        root = Path(directory)
        dep = json.loads((RU / 'ru_deployment.json').read_text())
        dep['datapath'] = 'software'
        dep['network_interface'] = 'lo'
        dep['mplane']['call_home'] = []  # Only client.local_session's local ephemeral listener.
        dep_path = root / 'deployment.json'
        dep_path.write_text(json.dumps(dep))
        real_popen = subprocess.Popen
        def start(command, *args, **kwargs):
            if str(command[1]).endswith('/ru_mplane.py'):
                command = list(command)
                command[1] = str(Path(__file__).resolve())
                kwargs['env'] = dict(os.environ, PM_LOOPBACK_RADIO=str(radio.resolve()))
                if server:
                    kwargs['env']['PM_NETCONF_SERVER'] = str(server.resolve())
            return real_popen(command, *args, **kwargs)
        with patch.object(client.subprocess, 'Popen', side_effect=start):
            with client.local_session(dep_path, RU / 'ru_config.json', daemon, state_dir=root / 'state') as peer:
                data = peer.get(filter=('subtree', '<performance-measurement-objects xmlns="'+PM+'"/>'))
                caps = {e.findtext('{'+PM+'}measurement-object') for e in data.data_ele.findall('.//{'+PM+'}rx-window-objects')}
                required = {'RX_ON_TIME', 'RX_EARLY', 'RX_LATE', 'RX_ON_TIME_C', 'RX_EARLY_C', 'RX_LATE_C', 'RX_SEQID_ERR_C'}
                assert required <= caps and 'RX_TOTAL' not in caps and 'RX_DUPL' not in caps and 'RX_ERR_DROP' not in caps, caps
                peer.create_subscription()
                def edit(objects, **settings):
                    cfg = etree.Element('{'+client.BASE+'}config')
                    body = etree.SubElement(cfg, '{'+PM+'}performance-measurement-objects')
                    for name, value in settings.items():
                        etree.SubElement(body, '{'+PM+'}'+name).text = str(value)
                    for name, unit, active in objects:
                        obj = etree.SubElement(body, '{'+PM+'}rx-window-measurement-objects')
                        for key, value in [('measurement-object', name), ('object-unit', unit), ('report-info', 'COUNT'), ('active', str(active).lower())]:
                            etree.SubElement(obj, '{'+PM+'}'+key).text = value
                    peer.edit_config(config=etree.tostring(cfg, encoding='unicode'), target='running')
                selected = [('RX_EARLY','RU',True), ('RX_LATE','EAXC_ID',True),
                            ('RX_EARLY_C','RU',True), ('RX_LATE_C','EAXC_ID',True),
                            ('RX_ON_TIME','RU',True), ('RX_ON_TIME_C','EAXC_ID',True),
                            ('RX_SEQID_ERR_C','RU',True), ('RX_SEQID_ERR','EAXC_ID',True)]
                edit(selected, **{'rx-window-measurement-interval':1, 'notification-interval':1})
                for refused in ('RX_TOTAL', 'RX_DUPL', 'RX_ERR_DROP'):
                    try:
                        edit([(refused,'RU',True)])
                    except RPCError as error:
                        assert error.tag == 'invalid-value', error
                    else:
                        raise AssertionError('unsupported PM object accepted: '+refused)
                positive = {}
                until = time.monotonic() + 20
                while time.monotonic() < until and len(positive) != len(selected):
                    event = peer.take_notification(timeout=2)
                    if event is None:
                        continue
                    for row in event.notification_ele.findall('.//{'+PM+'}rx-window-stats'):
                        name = row.findtext('{'+PM+'}measurement-object')
                        counts = [int(e.text) for e in row.findall('.//{'+PM+'}count')]
                        if counts and any(n > 0 for n in counts):
                            for item in row.findall('{'+PM+'}eaxc-measured-result'):
                                if int(item.findtext('{'+PM+'}eaxc-id')) in (0,1):
                                    assert int(item.findtext('{'+PM+'}count')) > 0
                            positive[name] = counts
                assert set(positive) == {o[0] for o in selected}, positive
                reply = peer.get(filter=('subtree','<performance-measurement-objects xmlns="'+PM+'"/>'))
                for row in reply.data_ele.findall('.//{'+PM+'}rx-window-measurement-objects'):
                    if row.findtext('{'+PM+'}measurement-object') in positive:
                        assert row.findall('.//{'+PM+'}count'), etree.tostring(row)
                # A combined deactivate/reconfigure is forbidden without the
                # optional IMMEDIATE-PM-CONFIGURATION feature.
                try:
                    edit([('RX_EARLY','EAXC_ID',False)])
                except RPCError as error:
                    assert error.tag == 'invalid-value', error
                else:
                    raise AssertionError('active measurement reconfigured')
                pid = int((peer.state / 'netopeer2.pid').read_text().rstrip('\x00\n'))
                status = {}
                for line in Path(f'/proc/{pid}/status').read_text().splitlines():
                    if line.startswith(('VmRSS:', 'VmHWM:', 'VmSize:')):
                        key, value = line.split(':',1)
                        status[key + '_kb'] = int(value.split()[0])
                for line in Path(f'/proc/{pid}/smaps_rollup').read_text().splitlines():
                    if line.startswith(('Rss:', 'Pss:')):
                        key, value = line.split(':',1)
                        status[key + '_kb'] = int(value.split()[0])
                # The explicit memory benchmark uses the same workload/state
                # before schema retrieval, which the baseline cannot complete.
                schemas = {'not_run':'memory comparison only'} if memory_only else strict_schema_get(peer)
                edit([(name, unit, False) for name, unit, _ in selected])
                print(json.dumps({'case':'PM local NETCONF / loopback early-late', 'pass':True,
                                  'positive_notification_counts':positive, 'rx_total_advertised':False, 'strict_schema_validation':schemas, 'server_memory':status, 'server_override':str(server) if server else None}), flush=True)


def main():
    if 'PM_LOOPBACK_RADIO' in os.environ:
        return fixture_server()
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--daemon', type=Path, required=True)
    parser.add_argument('--radio', type=Path, required=True)
    parser.add_argument('--memory-only', action='store_true')
    parser.add_argument('--server', type=Path, help='test-only server binary for controlled before/after comparison')
    args = parser.parse_args()
    run(args.daemon.resolve(), args.radio.resolve(), args.memory_only, args.server)


if __name__ == '__main__':
    raise SystemExit(main())
