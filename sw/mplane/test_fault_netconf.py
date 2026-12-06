#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Real NETCONF + SyncAuthority/CarrierController + the loopback radio.

Only the external PTP process/PHC boundary is a test double: real PtpMonitor
parses complete pmc datasets and the real synchronization state machine runs.
No namespace, raw socket, clock discipline or privileged scheduling is used.
"""
import argparse
import json
import os
from pathlib import Path
import signal
import subprocess
import tempfile
import time
from unittest.mock import patch
from lxml import etree
import client
import conformance as conf
import ru_mplane as ru
from oru_sync import PtpMonitor, HostClockFollower
from test_oru_sync import PMC_CAPTURE
from test_supervision_netconf import fixture, connected, subscribe

RU = Path(__file__).resolve().parent.parent / "ru"
FM='urn:o-ran:fm:1.0'


class Process:
    stdout=None
    def __init__(self):self.code=None
    def poll(self):return self.code
    def terminate(self):self.code=0
    def kill(self):self.code=-9
    def wait(self,timeout):return self.code


def fixture_server():
    def configure(owner,config):
        if owner.config==config.get('ptp-config',{}):return
        owner.config=config.get('ptp-config',{}).copy()
        owner.monitor=PtpMonitor('unused',owner.uds,24)
        owner.monitor.query=lambda:Path(os.environ['FM_PTP_RESPONSE']).read_text()
        owner.child,owner.writer=Process(),Process()
        owner.uds.touch()
    poll=ru.SyncAuthority.poll
    with patch.object(ru.SyncAuthority,'configure',configure), \
            patch.object(HostClockFollower,'check',lambda *_:None), \
            patch.object(HostClockFollower,'ensure',lambda *_:None):
        return fixture(poll)


alarms=conf.active_alarms
event=conf.alarm_event


def run(daemon,radio):
    with tempfile.TemporaryDirectory(prefix='psl9-fm-') as directory:
        root=Path(directory)
        response=root/'pmc.txt'
        locked=PMC_CAPTURE.replace('offsetFromMaster 455.0','offsetFromMaster 0.0')
        def ptp(text):
            temporary=response.with_suffix('.new');temporary.write_text(text);temporary.replace(response)
        ptp(locked)
        dep=json.loads((RU/'ru_deployment.json').read_text())
        dep.update(datapath='software',network_interface='lo')
        dep['mplane']['call_home']=[]
        path=root/'deployment.json';path.write_text(json.dumps(dep))
        popen=subprocess.Popen
        def launch(command,*args,**kwargs):
            if str(command[1]).endswith('/ru_mplane.py'):
                command=[command[0],str(Path(__file__).resolve()),*command[2:]]
                kwargs['env']=dict(os.environ,SUPERVISION_RADIO=str(radio),
                    SUPERVISION_STATE=str(root/'state'),FM_PTP_RESPONSE=str(response))
            return popen(command,*args,**kwargs)
        with patch.object(client.subprocess,'Popen',side_effect=launch), \
                client.local_session(path,RU/'ru_config.json',daemon,state_dir=root/'state',holdover_seconds=2) as peer:
            conf.wait_sync(peer,'LOCKED',5)
            assert alarms(peer)==[]
            with patch.object(client,'mac_of',return_value='02:00:00:00:00:02'):conf.provision(peer)
            subscribe(peer,'NETCONF','<alarm-notif xmlns="'+FM+'"/>')
            names={'tx':['tx-array'],'rx':['rx-array']}
            conf.oc.set_active(peer,names,'ACTIVE');conf.wait_state(peer,'READY')
            # Real PMC parser, sync-state and deactivation owner handle loss.
            ptp(locked.replace('gmPresent                  true','gmPresent                  false').replace('portState               SLAVE','portState               LISTENING'))
            event(peer,17,False)
            conf.wait_sync(peer,'HOLDOVER',5)
            conf.wait_state(peer,'READY','ACTIVE')
            assert {int(a['fault-id']) for a in alarms(peer)}=={17}
            # Subscription catches up by GET, never replaying existing alarms.
            conf.oc.edit(peer, {
                'o-ran-usermgmt:users': {'o-ran-usermgmt:user': [{
                    'o-ran-usermgmt:name':'swmtest','o-ran-usermgmt:password':'12345678',
                    'o-ran-usermgmt:enabled':True}]},
                'nacm:nacm': {'nacm:groups': {'nacm:group': [{
                    'nacm:name':'swm','nacm:user-name':['swmtest']}]}}})
            account=dep['mplane']['default_account']['name']
            with connected('127.0.0.1',peer.ssh_port,account,password='o-ran-password') as observer:
                subscribe(observer,'NETCONF','<alarm-notif xmlns="'+FM+'"/>')
                assert {int(a['fault-id']) for a in alarms(observer)}=={17}
                assert observer.take_notification(timeout=.15) is None
                event(peer,18,False)
                conf.wait_state(peer,'DISABLED','INACTIVE',['DEPENDENCY'])
                assert {int(a['fault-id']) for a in alarms(peer)}=={17,18}
                validation=conf.strict_get(peer);assert validation['valid'],validation
                with connected('127.0.0.1',peer.ssh_port,'swmtest',password='12345678') as restricted:
                    subscribe(restricted,'NETCONF','<alarm-notif xmlns="'+FM+'"/>')
                    assert conf.no_read(restricted)['fm_read']=='empty data, no error'
                    ptp(locked)
                    event(peer,17,True);event(peer,18,True)
                    assert restricted.take_notification(timeout=.2) is None
                conf.wait_sync(peer,'LOCKED',5)
                assert alarms(peer)==[]
                conf.wait_state(peer,'DISABLED','INACTIVE',[''])
                # Without S-plane: terminate only the test-owned loopback radio.
                conf.oc.set_active(peer,names,'ACTIVE');conf.wait_state(peer,'READY')
                child_pids=Path(f'/proc/{peer.server_process.pid}/task/{peer.server_process.pid}/children').read_text().split()
                radio_pid=next(int(p) for p in child_pids if Path(f'/proc/{p}/exe').resolve()==radio.resolve())
                os.kill(radio_pid,signal.SIGTERM)
                first=event(peer,1000,False);second=event(peer,1000,False)
                assert first.findtext('{'+FM+'}fault-source')!=second.findtext('{'+FM+'}fault-source')
                conf.wait_state(peer,'DISABLED','INACTIVE',['FAILED'])
                assert len(alarms(peer))==2
                conf.oc.set_active(peer,names,'ACTIVE');conf.wait_state(peer,'READY')
                event(peer,1000,True);event(peer,1000,True)
                assert alarms(peer)==[]
                validation=conf.strict_get(peer);assert validation['valid'],validation
            print(json.dumps({'case':'fault NETCONF / loopback','pass':True,
                'raised_and_cleared':[17,18,1000],'strict_schema_validation':validation}),flush=True)


def main():
    if 'FM_PTP_RESPONSE' in os.environ:return fixture_server()
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--daemon',type=Path,required=True)
    parser.add_argument('--radio',type=Path,required=True)
    args=parser.parse_args();return run(args.daemon,args.radio)


if __name__=='__main__':main()
