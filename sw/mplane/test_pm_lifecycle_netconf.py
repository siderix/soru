#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Real NETCONF, real controller and RuSession; PHC/MMIO are isolated fixtures."""
import argparse
from datetime import datetime
import json
import os
from pathlib import Path
import subprocess
import sys
import time
from unittest.mock import patch

from lxml import etree

import client
import conformance as conf
from test_pm_netconf import PM
import ru_mplane as ru

pm = '{' + PM + '}'
objects = ('RX_ON_TIME', 'RX_EARLY', 'RX_LATE', 'RX_ON_TIME_C', 'RX_EARLY_C', 'RX_LATE_C', 'RX_SEQID_ERR_C')
pm_filter = ('subtree', '<performance-measurement-objects xmlns="' + PM + '"/>')

def fixture():
    real_popen = subprocess.Popen
    scenario = Path(os.environ['PM_LIFECYCLE_SCENARIO'])
    expected_daemon = Path(os.environ['PM_LIFECYCLE_DAEMON'])
    radio = Path(os.environ['PM_LIFECYCLE_RADIO'])

    class RadioBoundary:
        epoch_armed = True
        ptp_pcs_latency = {'fixture': True}
        network_started = False
        hardware = {'timebase': {'tolerance_cycles': 1}, 'clock_hz': 245760000}
        def __init__(self, *args): self.muted = True
        def mute(self): self.muted = True
        def locked(self): return True
        def start(self): pass
        def stop(self): assert self.muted
        def configure_switch(self, activation):
            assert any(e['active'] for e in activation['endpoints'].values())
            self.muted = False

    def launch(command, *args, **kwargs):
        if Path(command[0]) == expected_daemon and '--capabilities' not in command:
            get = lambda flag: command[command.index(flag) + 1]
            inactive = '--observe-inactive' in command
            state = Path(get('--activation')).parent
            config = json.loads(Path(get('--activation')).read_text())
            # A configured switch on an inactive start is an error in the
            # test boundary's configure_switch, before the child is launched.
            with (state / 'test-daemon-commands.jsonl').open('a') as out:
                print(json.dumps({'inactive': inactive, 'endpoint_flags': [
                    ep['active'] for ep in config['endpoints'].values()]}), file=out)
            command = [str(radio), get('--config'), get('--deployment'), get('--activation'),
                       str(scenario), 'inactive' if inactive else 'active']
        return real_popen(command, *args, **kwargs)

    with patch.object(ru, 'Platform', RadioBoundary), patch.object(ru.SyncAuthority, 'poll', lambda *_: None), \
            patch.object(ru.CarrierController, 'kernel_snapshot', lambda *_: None), \
            patch.object(ru.subprocess, 'Popen', side_effect=launch):
        return ru.main()

def activate_pm(peer, active):
    config = etree.Element('{' + client.BASE + '}config')
    body = etree.SubElement(config, pm + 'performance-measurement-objects')
    for name in ('rx-window-measurement-interval', 'notification-interval'):
        etree.SubElement(body, pm + name).text = '1'
    for name in objects:
        row = etree.SubElement(body, pm + 'rx-window-measurement-objects')
        for field, value in (('measurement-object', name), ('object-unit', 'EAXC_ID'), ('report-info', 'COUNT'),
                             ('active', str(active).lower())):
            etree.SubElement(row, pm + field).text = value
    assert peer.edit_config(config=etree.tostring(config, encoding='unicode'), target='running').ok

def operational(peer):
    rows = peer.get(filter=pm_filter).data_ele.findall('.//' + pm + 'rx-window-measurement-objects')
    return {r.findtext(pm + 'measurement-object'): len(r.findall('.//' + pm + 'count')) for r in rows}

def next_complete(peer, wanted, started, timeout=12):
    expiry = time.monotonic() + timeout
    while time.monotonic() < expiry:
        event = peer.take_notification(timeout=1)
        if event is None:
            continue
        measurements = {}
        for row in event.notification_ele.findall('.//' + pm + 'rx-window-stats'):
            start = datetime.fromisoformat(row.findtext(pm + 'start-time')).timestamp()
            end = datetime.fromisoformat(row.findtext(pm + 'end-time')).timestamp()
            if end != start + 1 or start < started:
                continue
            name = row.findtext(pm + 'measurement-object')
            counts = {int(item.findtext(pm + 'eaxc-id')): int(item.findtext(pm + 'count'))
                      for item in row.findall(pm + 'eaxc-measured-result')}
            if {0, 1} <= counts.keys() and wanted(name, counts):
                measurements[name] = counts
        if set(measurements) == set(objects):
            return measurements
    raise AssertionError('no full PM result for ' + str(wanted))

def poll_until(test, seconds=10):
    deadline = time.monotonic() + seconds
    while time.monotonic() < deadline:
        result = test()
        if result: return result
        time.sleep(0.05)
    raise AssertionError('condition did not become true')

def run(args):
    dep = json.loads(args.deployment.read_text())
    dep['mplane']['call_home'] = []
    profile = args.state / 'profile'
    profile.mkdir(parents=True)
    dep_path = profile / 'deployment.json'
    dep_path.write_text(json.dumps(dep))
    for name, source in (('carrier.json', args.carrier), ('oru_hardware.json', args.hardware)):
        (profile / name).write_bytes(source.read_bytes())
    scenario = args.state / 'scenario'
    def set_scenario(value):
        pending = scenario.with_suffix('.new')
        pending.write_text(value + '\n')
        pending.replace(scenario)

    set_scenario('quiet')
    real_popen = subprocess.Popen
    def launch(command, *pos, **kwargs):
        if len(command) > 1 and str(command[1]).endswith('/ru_mplane.py'):
            command = [command[0], __file__, *command[2:]]
            kwargs['env'] = dict(os.environ, PM_LIFECYCLE_SCENARIO=str(scenario),
                                 PM_LIFECYCLE_DAEMON=str(args.daemon), PM_LIFECYCLE_RADIO=str(args.radio))
        return real_popen(command, *pos, **kwargs)

    # Only the DU identity here is synthetic. NETCONF model facts provide the
    # configured radio and endpoints through the unchanged provisioning helper.
    with patch.object(client.subprocess, 'Popen', side_effect=launch), \
            patch.object(client, 'mac_of', return_value='02:00:00:00:00:02'), \
            client.local_session(dep_path, profile / 'carrier.json', args.daemon, args.state / 'server') as peer:
        peer.create_subscription()
        activate_pm(peer, True)
        assert not any(operational(peer).values())  # No configured flow yet.
        assert not (peer.state / 'test-daemon-commands.jsonl').exists()
        gnb = conf.tester_config(peer)
        gnb['ru_ofh']['cells'][0]['mtu'] = 1500
        conf.oc.edit(peer, conf.oc.running_config(client.document(peer), gnb, conf.oc.DEFAULT_TRANSPORT))
        ports = {d: [d + '-array'] for d in ('tx', 'rx')}
        conf.wait_state(peer, 'DISABLED', active='INACTIVE')
        zero_initial = next_complete(peer, lambda _, counts: not any(counts.values()), 0)
        conf.oc.set_active(peer, ports, 'ACTIVE')
        conf.wait_state(peer, 'READY', active='ACTIVE')
        since = time.time()
        conf.oc.set_active(peer, ports, 'INACTIVE')
        conf.wait_state(peer, 'DISABLED', active='INACTIVE')
        zero_switched = next_complete(peer, lambda _, counts: not any(counts.values()), since)
        assert {name for name, count in operational(peer).items() if count} == set(objects)
        since = time.time()
        set_scenario('traffic')
        injected = next_complete(peer, lambda _, counts: counts[0] > 0 and counts[0] == counts[1], since)
        assert all(not any(count for eaxc, count in result.items() if eaxc > 1) for result in injected.values()), injected
        assert all(row['endpoint_flags'] == [False]*6 if row['inactive'] else row['endpoint_flags'] == [True]*6
                   for row in map(json.loads, (peer.state / 'test-daemon-commands.jsonl').read_text().splitlines()))
        set_scenario('lost')
        poll_until(lambda: not any(operational(peer).values()))
        since = time.time()
        set_scenario('quiet')
        zero_recovered = next_complete(peer, lambda _, counts: not any(counts.values()), since)
        set_scenario('failed')
        poll_until(lambda: not (peer.state / 'activation.json').exists())
        assert not any(operational(peer).values())
        conf.wait_state(peer, 'DISABLED', active='INACTIVE')
        count = len((peer.state / 'test-daemon-commands.jsonl').read_text().splitlines())
        time.sleep(2.1)
        assert len((peer.state / 'test-daemon-commands.jsonl').read_text().splitlines()) == count
        assert not any(operational(peer).values())
        activate_pm(peer, False)
        set_scenario('quiet')
        activate_pm(peer, True)
        zero_reconfigured = next_complete(peer, lambda _, counts: not any(counts.values()), time.time())
        assert peer.get_config('running', filter=pm_filter).ok
        result = dict(passed=True, stack='vendored NETCONF/sysrepo with native RuSession fixtures',
            counters=list(objects), initial_inactive=zero_initial, transitioned_inactive=zero_switched,
            injected=injected, explicit_loss_recovered=zero_recovered, reconfigured=zero_reconfigured,
            cold_unconfigured_has_no_data=True, observer_failure_no_data=True, reset_baselines=True,
            actual_mmio=False, physical_board=False)
        (args.state / 'RESULT.json').write_text(json.dumps(result, indent=2) + '\n')
        print(json.dumps(result))

def main():
    if 'PM_LIFECYCLE_SCENARIO' in os.environ:
        return fixture()
    parser = argparse.ArgumentParser(description=__doc__)
    for name in ('daemon', 'radio', 'carrier', 'deployment', 'hardware', 'state'):
        parser.add_argument('--' + name, required=True, type=lambda p: Path(p).resolve())
    run(parser.parse_args())

if __name__ == '__main__':
    main()
