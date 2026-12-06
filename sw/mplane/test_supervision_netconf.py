#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Real local NETCONF supervision/reset with the loopback software radio."""
import argparse
from contextlib import contextmanager
from datetime import datetime, timezone, timedelta
import json
import os
from pathlib import Path
import subprocess
import tempfile
import threading
import time
from unittest.mock import patch
from lxml import etree
import hashlib
import libyang
from ncclient.operations.rpc import RPCError
import client
import conformance as conf
import ru_mplane as ru

RU = Path(__file__).resolve().parent.parent / "ru"
SU = 'urn:o-ran:supervision:1.0'
# LitePoint PCON:M:CONF:RES:TIM defaults to 180 s (SPEC-2 section 5,
# CONF 3.1.7.2 recovery). Keep 30 s of margin; schema validation is untimed.
RECOVERY_ALLOWANCE_S, RECOVERY_MARGIN_S = 180, 30
RECOVERY_BOUND_S = RECOVERY_ALLOWANCE_S - RECOVERY_MARGIN_S


def recovery_probe(peer, started):
    reply=peer.get_config('running',filter=('subtree',
        '<nacm xmlns="urn:ietf:params:xml:ns:yang:ietf-netconf-acm"><enable-nacm/></nacm>'))
    assert reply.data_ele.findtext('.//{urn:ietf:params:xml:ns:yang:ietf-netconf-acm}enable-nacm')=='true'
    elapsed=time.monotonic()-started
    assert elapsed<RECOVERY_BOUND_S, (elapsed,RECOVERY_BOUND_S)
    return elapsed


def measured_schema_get(peer, server_pid):
    def cpu():
        fields=Path(f'/proc/{server_pid}/stat').read_text().rsplit(')',1)[1].split()
        return (int(fields[11])+int(fields[12]))/os.sysconf('SC_CLK_TCK')
    before=cpu()
    result=conf.strict_get(peer)
    result['timing']['server_cpu_seconds']=cpu()-before
    return result


def fixture(sync_poll=lambda *_: None):
    popen = subprocess.Popen
    probe = {'management_generations': 0, 'sync_instances': 0, 'sync_stops': 0,
             'startup_calls': 0, 'mutes': 0}
    def save():
        state = Path(os.environ['SUPERVISION_STATE'])
        (state / 'reset-probe.json').write_text(json.dumps(probe))
    class OperationalPlatform:
        hardware = {'timebase': {'tolerance_cycles': 1}, 'clock_hz': 245760000}
        ptp_pcs_latency = {'message': 'software radio fixture'}
        epoch_armed = True
        network_started = False
        def locked(self): return True
        def mute(self): probe['mutes'] += 1; save()
        def configure_switch(self, activation): pass
        def write_receipt(self, name, data): pass
        def start(self):
            probe['startup_calls'] += 1; save()
            raise AssertionError('management restart called platform startup')
        def stop(self): raise AssertionError('management restart stopped the persistent platform')
    operational = OperationalPlatform()
    construct = ru.RuDatastore.__init__
    sync_init, sync_stop = ru.SyncAuthority.__init__, ru.SyncAuthority.stop
    def datastore_init(owner, *args, **kwargs):
        construct(owner, *args, **kwargs)
        # Test-only injection of the already-started operational driver surface.
        # No production tolerance for a missing attribute is introduced.
        owner.platform = operational
        probe['management_generations'] += 1; save()
    def initialize_sync(owner, *args, **kwargs):
        probe['sync_instances'] += 1; save()
        sync_init(owner, *args, **kwargs)
    def stop_sync(owner):
        probe['sync_stops'] += 1; save()
        return sync_stop(owner)
    def start(command, *args, **kwargs):
        if Path(command[0]).name == 'netopeer2-server' and 'SUPERVISION_SERVER' in os.environ:
            command = [os.environ['SUPERVISION_SERVER'], *command[1:]]
        return popen(command, *args, **kwargs)
    def radio_start(controller, config):
        # Only the external AF_PACKET/radio boundary is replaced. The child
        # executes real RuSession/LoopbackTransport; lifecycle remains production.
        controller.write_activation(config)
        controller.log = (controller.state / 'daemon.log').open('a', buffering=1)
        controller.child = popen([os.environ['SUPERVISION_RADIO'], str(controller.app.config_path),
            str(controller.app.deployment_path), str(controller.activation)], stdout=subprocess.PIPE,
            stderr=controller.log, text=True)
        controller.reader = threading.Thread(target=controller.read_output,
            args=(controller.child, controller.log), daemon=True)
        controller.reader.start()
    with patch.object(ru.subprocess, 'Popen', side_effect=start), \
            patch.object(ru.CarrierController, 'start', radio_start), \
            patch.object(ru.RuDatastore, '__init__', datastore_init), \
            patch.object(ru.SyncAuthority, '__init__', initialize_sync), \
            patch.object(ru.SyncAuthority, 'stop', stop_sync), \
            patch.object(ru.SyncAuthority, 'poll', sync_poll):
        return ru.main()


def rpc(peer, name, **values):
    root = etree.Element('{'+SU+'}'+name)
    for key, value in values.items(): etree.SubElement(root, '{'+SU+'}'+key).text = str(value)
    return peer.dispatch(root)


def subscribe(peer, stream, payload=None):
    # RFC 5277's schema defines filter in the notifications namespace;
    # ncclient's generic build_filter uses the base NETCONF namespace.
    ns = 'urn:ietf:params:xml:ns:netconf:notification:1.0'
    root = etree.Element('{'+ns+'}create-subscription')
    etree.SubElement(root, '{'+ns+'}stream').text = stream
    if payload is not None:
        element = etree.SubElement(root, '{'+ns+'}filter', type='subtree')
        element.append(etree.fromstring(payload.encode()))
    return peer.dispatch(root)


def reset_watchdog(peer, interval=1, overhead=2):
    reply = rpc(peer, 'supervision-watchdog-reset', **{
        'supervision-notification-interval': interval, 'guard-timer-overhead': overhead})
    assert reply.xml and etree.fromstring(reply.xml.encode()).find('{'+SU+'}next-update-at') is not None


def notification(peer, timeout=3):
    end = time.monotonic() + timeout
    while time.monotonic() < end:
        event = peer.take_notification(timeout=min(1, max(0,end-time.monotonic())))
        if event is not None and event.notification_ele.find('{'+SU+'}supervision-notification') is not None:
            return event
    raise AssertionError('no supervision notification')


@contextmanager
def connected(*args, **kwargs):
    peer = client.session(*args, **kwargs)
    try: yield peer
    finally:
        if peer.connected: peer.close_session()


class Audit:
    """Independent local collector survives management generations; no remote grant."""
    def __init__(self, state):
        self.state, self.events = state, []
        self.lock = threading.Lock()
    def __enter__(self):
        self.environment = patch.dict(os.environ, SYSREPO_REPOSITORY_PATH=str(self.state/'sysrepo'),
            SYSREPO_SHM_PREFIX='oru_'+hashlib.sha256(str(self.state).encode()).hexdigest()[:24])
        self.environment.__enter__()
        self.connection = ru.sysrepo.SysrepoConnection()
        self.session = self.connection.start_session('running')
        self.session.subscribe_notification('netopeer-notifications',
            '/netopeer-notifications:netconf-rpc-execution', self.receive)
        return self
    def receive(self, xpath, kind, data, timestamp, private):
        if kind != 'realtime': return
        if data['name'] not in ('reset','supervision-watchdog-reset','get'): return
        # Parse and validate the actual received payload against the extended
        # vendor module. A before-patch enum cannot produce/validate these names.
        encoded = dict(data)
        if 'pre-execution' in encoded:
            # The binding prints YANG empty as None; RFC 7951 requires [null].
            assert encoded['pre-execution'] is None
            encoded['pre-execution'] = [None]
        with self.connection.get_ly_ctx() as context:
            tree = context.parse_op_mem('json', json.dumps({
                'netopeer-notifications:netconf-rpc-execution': encoded}),
                dtype=libyang.DataType.NOTIF_YANG, strict=True)
            try: tree.validate_op(libyang.DataType.NOTIF_YANG)
            finally: tree.free()
        with self.lock: self.events.append(dict(data, schema_valid=True))
    def pair(self, name, sid, outcome='success', since=0):
        until=time.monotonic()+5
        while time.monotonic()<until:
            with self.lock:
                events=[e for e in self.events[since:] if e['name']==name and int(e['netconf-sid'])==int(sid)]
            if any('pre-execution' in e for e in events) and any(e.get('post-execution')==outcome for e in events):
                return events
            time.sleep(.01)
        raise AssertionError(('missing validated pre/post audit',name,sid,events))
    def __exit__(self,*error):
        self.session.stop();self.connection.disconnect();self.environment.__exit__(*error)


def run(daemon, radio, server):
    with tempfile.TemporaryDirectory(prefix='psl9-supervision-') as directory:
        root = Path(directory)
        dep = json.loads((RU / 'ru_deployment.json').read_text())
        dep.update(datapath='software', network_interface='lo')
        dep['mplane'].update(call_home=[], retry_interval=1, max_call_home_attempts=2)
        path = root / 'deployment.json'; path.write_text(json.dumps(dep))
        popen = subprocess.Popen
        def launch(command, *args, **kwargs):
            if str(command[1]).endswith('/ru_mplane.py'):
                command = [command[0], str(Path(__file__).resolve()), *command[2:]]
                kwargs['env'] = dict(os.environ, SUPERVISION_RADIO=str(radio), SUPERVISION_STATE=str(root/'state'))
                if server: kwargs['env']['SUPERVISION_SERVER'] = str(server)
            return popen(command, *args, **kwargs)
        with patch.object(client.subprocess, 'Popen', side_effect=launch), \
                client.local_session(path, RU / 'ru_config.json', daemon, state_dir=root / 'state') as peer, Audit(root/'state') as audit:
            with patch.object(client, 'mac_of', return_value='02:00:00:00:00:02'):
                conf.provision(peer)
            conf.oc.edit(peer, {
                'o-ran-usermgmt:users': {'o-ran-usermgmt:user': [{
                    'o-ran-usermgmt:name':'smotest', 'o-ran-usermgmt:password':'12345678',
                    'o-ran-usermgmt:enabled':True}]},
                'nacm:nacm': {'nacm:groups': {'nacm:group': [{
                    'nacm:name':'smo','nacm:user-name':['smotest']}]}}})
            with connected('127.0.0.1',peer.ssh_port,'smotest',password='12345678') as restricted:
                assert conf.event_stream(restricted)['subscribed']=='NETCONF'
                try:reset_watchdog(restricted)
                except RPCError as error:assert error.tag=='access-denied',error
                else:raise AssertionError('SMO executed supervision watchdog RPC')
            account = dep['mplane']['default_account']['name']
            secondary = client.session('127.0.0.1',peer.ssh_port,account,password='o-ran-password')
            def pid(): return int((peer.state/'netopeer2.pid').read_text().rstrip('\x00\n'))
            def reconnect(previous):
                until=time.monotonic()+RECOVERY_BOUND_S
                while time.monotonic()<until:
                    path=peer.state/'netopeer2.pid'
                    if path.exists() and pid()!=previous:
                        return connected('127.0.0.1',peer.ssh_port,account,password='o-ran-password')
                    time.sleep(.05)
                raise AssertionError('reset did not replace NETCONF server')
            try:
                try: reset_watchdog(secondary)
                except RPCError: pass
                else: raise AssertionError('unsubscribed watchdog accepted')
                subscribe(peer, 'o-ran-supervision')
                defaults=rpc(peer,'supervision-watchdog-reset')
                at=etree.fromstring(defaults.xml.encode()).find('{'+SU+'}next-update-at').text
                assert 58 < (datetime.fromisoformat(at.replace('Z','+00:00'))-datetime.now(timezone.utc)).total_seconds() <= 61
                subscribe(secondary, 'NETCONF', '<supervision-notification xmlns="'+SU+'"/>')
                reset_watchdog(peer,1,10)
                audit.pair('supervision-watchdog-reset',peer.session_id)
                assert peer.get().ok
                audit.pair('get',peer.session_id)  # Existing audit path unchanged.
                reset_watchdog(secondary,1,1)
                conf.oc.set_active(peer, {'tx':['tx-array'],'rx':['rx-array']}, 'ACTIVE')
                conf.wait_state(peer,'READY')
                original=pid()
                # One expired client must not end the other client or radio.
                for _ in range(3):
                    notice=notification(peer)
                    assert notice.notification_ele.find('.//{'+SU+'}session-id').text==peer.session_id
                    reset_watchdog(peer,1,10)
                assert not secondary.connected, 'expired session still connected'
                assert pid()==original
                conf.wait_state(peer,'READY',active='ACTIVE')
                reset_watchdog(peer,1,30)
                ns='urn:ietf:params:xml:ns:yang:ietf-subscribed-notifications'
                with connected('127.0.0.1',peer.ssh_port,account,password='o-ran-password') as modern:
                    establish=etree.Element('{'+ns+'}establish-subscription')
                    etree.SubElement(establish,'{'+ns+'}stream').text='o-ran-supervision'
                    reply=modern.dispatch(establish)
                    identity=etree.fromstring(reply.xml.encode()).find('{'+ns+'}id').text
                    reset_watchdog(modern,1,5)
                    notification(modern)
                    for match in (False,True):
                        modify=etree.Element('{'+ns+'}modify-subscription')
                        etree.SubElement(modify,'{'+ns+'}id').text=identity
                        selected=etree.SubElement(modify,'{'+ns+'}stream-subtree-filter')
                        event=etree.SubElement(selected,'{'+SU+'}supervision-notification')
                        etree.SubElement(event,'{'+SU+'}session-id').text=modern.session_id if match else '4294967295'
                        assert modern.dispatch(modify).ok
                        if match:
                            reset_watchdog(modern,1,5)
                            notification(modern)
                        else:
                            try:reset_watchdog(modern)
                            except RPCError:pass
                            else:raise AssertionError('nonmatching filter armed supervision')
                    delete=etree.Element('{'+ns+'}delete-subscription')
                    etree.SubElement(delete,'{'+ns+'}id').text=identity
                    assert modern.dispatch(delete).ok
                    try: reset_watchdog(modern)
                    except RPCError: pass
                    else: raise AssertionError('deleted subscription retained a watchdog')
                    stopped=etree.Element('{'+ns+'}establish-subscription')
                    etree.SubElement(stopped,'{'+ns+'}stream').text='o-ran-supervision'
                    etree.SubElement(stopped,'{'+ns+'}stop-time').text=(datetime.now(timezone.utc)+timedelta(seconds=2)).isoformat()
                    assert modern.dispatch(stopped).ok
                    reset_watchdog(modern,1,10)
                    time.sleep(2.2)
                    try:reset_watchdog(modern)
                    except RPCError:pass
                    else:raise AssertionError('expired subscription retained a watchdog')
                # CONF positive procedure: thirty resets/notifications, shortened
                # by legal RPC input, not a test-only timer or clock override.
                assert conf.supervision_positive(peer, subscribed=True)['notification_cycles']==30
                # Normal last-subscriber termination stops radio, without reset.
                peer.close_session()
                with connected('127.0.0.1',peer.ssh_port,account,password='o-ran-password') as observer:
                    conf.wait_state(observer,'DISABLED',active='INACTIVE')
                    assert pid()==original
                    # Last supervised client's expiry stops radio and takes case2
                    # immediately here: this listening session has no CH identity.
                    subscribe(observer,'o-ran-supervision')
                    reset_watchdog(observer,1,1)
                    conf.oc.set_active(observer, {'tx':['tx-array'],'rx':['rx-array']}, 'ACTIVE')
                    conf.wait_state(observer,'READY')
                    notification(observer)
                    reset_watchdog(observer,1,1)
                    # Autonomous reset has no operations reset reply. Start at
                    # the final watchdog RPC reply, conservatively including
                    # its 1 s notification interval and 1 s guard.
                    begun=time.monotonic()
                    notification(observer)
                    recoveries={}
                    schema_samples=[]
                    with reconnect(original) as restored:
                        recoveries['supervision']=recovery_probe(restored,begun)
                        conf.wait_state(restored,'DISABLED',active='INACTIVE')
                        validation=measured_schema_get(restored,pid())
                        assert validation['valid'],validation
                        schema_samples.append(validation['timing'])
                        # The default account is sudo, the most privileged group.
                        # Its unfiltered stream must deliver supervision but never
                        # the internal lifecycle event, including across reset.
                        subscribe(restored,'NETCONF')
                        reset_watchdog(restored,1,10)
                        received=[]
                        deadline=time.monotonic()+3
                        while time.monotonic()<deadline:
                            event=restored.take_notification(timeout=.1)
                            if event is not None:
                                received.append(event.notification_ele)
                                if received[-1].find('{'+SU+'}supervision-notification') is not None:break
                        assert any(e.find('{'+SU+'}supervision-notification') is not None for e in received)
                        # Explicit reset also passes through the same stop owner.
                        conf.oc.set_active(restored, {'tx':['tx-array'],'rx':['rx-array']}, 'ACTIVE')
                        conf.wait_state(restored,'READY')
                        before=pid()
                        audit_start=len(audit.events)
                        reset_session=restored.session_id
                        reply=restored.dispatch(etree.Element('{urn:o-ran:operations:1.0}reset'))
                        begun=time.monotonic()
                        assert reply.ok
                        with reconnect(before) as again:
                            recoveries['rpc']=recovery_probe(again,begun)
                            audit.pair('reset',reset_session,since=audit_start)
                            conf.wait_state(again,'DISABLED',active='INACTIVE')
                            validation=measured_schema_get(again,pid())
                            assert validation['valid'],validation
                            schema_samples.append(validation['timing'])
                        # Reconnect proves the old server has exited. Drain its
                        # already-delivered notifications without an RPC.
                        assert not restored.connected
                        while (event:=restored.take_notification(timeout=.1)) is not None:
                            received.append(event.notification_ele)
                        assert all(e.find('{urn:siderix:radio-lifecycle}radio-lifecycle') is None for e in received), received
                # A failed Call Home supervisor retries the original controller;
                # after its declared bound, the native owner requests case2 reset.
                with connected('127.0.0.1',peer.ssh_port,account,password='o-ran-password') as observer:
                    callhome=client.call_home('127.0.0.1',peer.call_home_port,account,'o-ran-password')
                    try:
                        subscribe(callhome,'o-ran-supervision')
                        reset_watchdog(callhome,1,1)
                        conf.oc.set_active(observer, {'tx':['tx-array'],'rx':['rx-array']}, 'ACTIVE')
                        conf.wait_state(observer,'READY')
                        original=pid()
                        notification(callhome)
                        with reconnect(original) as recovered:
                            conf.wait_state(recovered,'DISABLED',active='INACTIVE')
                    finally:
                        if callhome.connected:callhome.close_session()

                probe=json.loads((peer.state/'reset-probe.json').read_text())
                assert probe['management_generations']>=3 and probe['sync_instances']==1,probe
                assert probe['startup_calls']==0 and probe['sync_stops']==0 and probe['mutes']>0,probe
                lines=[json.loads(l) for l in (peer.state/'radio-lifecycle.jsonl').read_text().splitlines()]
                assert any(l['action']=='radio-stop' and l['reason']=='supervision-expired' for l in lines),lines
                assert any(l['action']=='reset' and l['reason']=='rpc' for l in lines),lines
                assert any(l['action']=='reset' and l['reason']=='retry-exhausted' for l in lines),lines
                print(json.dumps({'case':'supervision/reset NETCONF loopback','pass':True,'restart_seconds':recoveries,'recovery_bound_seconds':RECOVERY_BOUND_S,'strict_get_samples':schema_samples,'events':lines,'reset_probe':probe,'validated_audit_names':sorted({e['name'] for e in audit.events})}),flush=True)
            finally:
                if secondary.connected:secondary.close_session()



if __name__=='__main__':
    if 'SUPERVISION_RADIO' in os.environ:raise SystemExit(fixture())
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--daemon',type=Path,required=True)
    parser.add_argument('--radio',type=Path,required=True)
    parser.add_argument('--server',type=Path)
    args=parser.parse_args();run(args.daemon.resolve(),args.radio.resolve(),args.server.resolve() if args.server else None)
