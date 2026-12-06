#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Real NETCONF config -> production activation -> real fabric-record serializer."""
import argparse,json,os,subprocess,tempfile
from pathlib import Path
from unittest.mock import patch
from lxml import etree
from ncclient.operations.rpc import RPCError
import client,conformance as conf,ru_mplane as ru
from test_supervision_netconf import fixture
RU = Path(__file__).resolve().parent.parent / "ru"
U=client.NS['o-ran-uplane-conf']


def fixture_server():
    construct=ru.RuDatastore.__init__
    def initialize(owner,*args,**kwargs):
        construct(owner,*args,**kwargs)
        # Only the capability source is doubled: use the real hardware-mode
        # --capabilities export without constructing any hardware driver.
        owner.limits=json.loads(Path(os.environ['DYNAMIC_CAPABILITIES']).read_text())
    with patch.object(ru.RuDatastore,'__init__',initialize):return fixture()


def capabilities(daemon, deployment, directory):
    hardware_path = RU / "test/oru_hardware.json"
    hardware = json.loads(hardware_path.read_text())
    command = [str(daemon), "--config", str(RU / "ru_config.json"),
               "--deployment", str(deployment), "--capabilities", "--hardware"]
    caps = subprocess.check_output([*command, str(hardware_path)], text=True)
    assert json.loads(caps)["min_l2_mtu"] == hardware["rated_l2_mtu"]
    revised = directory / "hardware.json"
    hardware["rated_l2_mtu"] += 1
    revised.write_text(json.dumps(hardware))
    assert json.loads(subprocess.check_output([*command, str(revised)]))["min_l2_mtu"] == hardware["rated_l2_mtu"]
    del hardware["rated_l2_mtu"]
    revised.write_text(json.dumps(hardware))
    rejected = subprocess.run([*command, str(revised)], capture_output=True, text=True)
    assert rejected.returncode != 0 and "rated_l2_mtu" in rejected.stderr
    return caps


def check_activation_mtu(peer, names, port, minimum):
    def set_mtu(mtu):
        conf.oc.edit(peer, {"if:interfaces": {"if:interface": [
            {"if:name": port, "o-ran-int:l2-mtu": mtu}]}})
    set_mtu(minimum - 1)
    try:
        conf.oc.set_active(peer, names, "ACTIVE")
    except RPCError as error:
        assert error.tag == "invalid-value" and f"l2-mtu must be at least {minimum}" in str(error), error
    else:
        raise AssertionError("activation below the rated MTU was accepted")
    assert not (peer.state / "activation.json").exists()
    set_mtu(minimum)


def run(daemon,radio,probe):
    with tempfile.TemporaryDirectory(prefix='psl9-dynamic-') as directory:
        root=Path(directory)
        dep=json.loads((RU/'ru_deployment.json').read_text());dep.update(datapath='hardware',network_interface='lo')
        path=root/'hardware-deployment.json';path.write_text(json.dumps(dep))
        caps=capabilities(daemon,path,root)
        cap_path=root/'capabilities.json';cap_path.write_text(caps)
        dep['datapath']='software';dep['mplane']['call_home']=[]
        path=root/'deployment.json';path.write_text(json.dumps(dep))
        popen=subprocess.Popen
        def launch(command,*args,**kwargs):
            if str(command[1]).endswith('/ru_mplane.py'):
                command=[command[0],str(Path(__file__).resolve()),*command[2:]]
                kwargs['env']=dict(os.environ,DYNAMIC_CAPABILITIES=str(cap_path),
                    SUPERVISION_RADIO=str(radio),SUPERVISION_STATE=str(root/'state'))
            return popen(command,*args,**kwargs)
        with patch.object(client.subprocess,'Popen',side_effect=launch), \
                client.local_session(path,RU/'ru_config.json',daemon,state_dir=root/'state') as peer:
            with patch.object(client,'mac_of',return_value='02:00:00:00:00:02'):
                du=conf.tester_config(peer)
                du['ru_ofh'].update(enable_dl_static_compr_hdr=False,enable_ul_static_compr_hdr=False)
                config=conf.oc.running_config(client.document(peer),du,conf.oc.DEFAULT_TRANSPORT)
                conf.oc.edit(peer,config)
            plane=client.document(peer)['o-ran-uplane-conf:user-plane-configuration']
            names={'tx':['tx-array'],'rx':['rx-array']}
            check_activation_mtu(peer,names,dep['network_interface'],json.loads(caps)['min_l2_mtu'])
            conf.oc.set_active(peer,names,'ACTIVE');conf.wait_state(peer,'READY')
            activation=peer.state/'activation.json'
            assert json.loads(activation.read_text())["mtu"] == json.loads(caps)["min_l2_mtu"]
            def records():return json.loads(subprocess.check_output([str(probe),str(RU/'ru_config.json'),str(path),str(activation),str(RU/'test/oru_hardware.json'),'--masks'],text=True))
            table=records()['formats']
            rows=client.each(plane,'o-ran-uplane-conf:supported-compression-method-sets')[0]
            advertised={(r['o-ran-uplane-conf:compression-method'],int(r['o-ran-uplane-conf:iq-bitwidth']))
                        for r in client.each(rows,'o-ran-uplane-conf:compression-method-supported')}
            methods={0:'NO_COMPRESSION',1:'BLOCK_FLOATING_POINT'}
            assert advertised=={(methods[f['method']],f['bitwidth']) for f in table}
            for direction in ('tx','rx'):
                for e in client.each(plane,f'o-ran-uplane-conf:static-low-level-{direction}-endpoints'):
                    assert e['o-ran-uplane-conf:compression']['o-ran-uplane-conf:supported-compression-set-id']=='0'
                for e in config['o-ran-uplane-conf:user-plane-configuration']['o-ran-uplane-conf:low-level-'+direction+'-endpoints']:
                    assert len(e['o-ran-uplane-conf:compression']['o-ran-uplane-conf:dynamic-compression-configuration'])==1
            for subset in range(1<<len(table)):
                conf.oc.set_active(peer,names,'INACTIVE');conf.wait_state(peer,'DISABLED')
                body=etree.Element('{'+client.BASE+'}config');up=etree.SubElement(body,'{'+U+'}user-plane-configuration')
                for direction,prefixes in (('tx',('tx',)),('rx',('rx','prach'))):
                    for prefix in prefixes:
                        for antenna in range(2):
                            e=etree.SubElement(up,'{'+U+'}low-level-'+direction+'-endpoints')
                            etree.SubElement(e,'{'+U+'}name').text=prefix+str(antenna)
                            c=etree.SubElement(e,'{'+U+'}compression');c.set('{'+client.BASE+'}operation','replace')
                            for key,value in [('compression-type','DYNAMIC'),('compression-method','NO_COMPRESSION'),('iq-bitwidth',16)]:
                                etree.SubElement(c,'{'+U+'}'+key).text=str(value)
                            endpoint=(0 if prefix=='tx' else 2 if prefix=='rx' else 4)+antenna
                            selected=(subset+endpoint)%(1<<len(table))
                            for index,f in enumerate(table):
                                if selected&f['mask']:
                                    row=etree.SubElement(c,'{'+U+'}dynamic-compression-configuration')
                                    for key,value in [('id',index),('compression-method',methods[f['method']]),('iq-bitwidth',f['bitwidth'])]:
                                        etree.SubElement(row,'{'+U+'}'+key).text=str(value)
                peer.edit_config(target='running',config=etree.tostring(body,encoding='unicode'))
                conf.oc.set_active(peer,names,'ACTIVE');conf.wait_state(peer,'READY')
                assert records()['masks']==[(subset+endpoint)%(1<<len(table)) for endpoint in range(6)]
            before=activation.read_bytes();mask_before=records()['masks']
            conf.oc.set_active(peer,names,'INACTIVE');conf.wait_state(peer,'DISABLED')
            running=conf.running(peer)
            assert not activation.exists()
            bad=etree.Element('{'+client.BASE+'}config');up=etree.SubElement(bad,'{'+U+'}user-plane-configuration')
            e=etree.SubElement(up,'{'+U+'}low-level-tx-endpoints');etree.SubElement(e,'{'+U+'}name').text='tx0'
            c=etree.SubElement(e,'{'+U+'}compression');r=etree.SubElement(c,'{'+U+'}dynamic-compression-configuration')
            unsupported=next(width for width in range(1,17) if not any(f['method']==1 and f['bitwidth']==width for f in table))
            for key,value in [('id',99),('compression-method','BLOCK_FLOATING_POINT'),('iq-bitwidth',unsupported)]:etree.SubElement(r,'{'+U+'}'+key).text=str(value)
            try:peer.edit_config(target='running',config=etree.tostring(bad,encoding='unicode'))
            except RPCError as error:
                assert error.tag=='invalid-value' and error.path and f'BLOCK_FLOATING_POINT/{unsupported}' in str(error),error
            else:raise AssertionError('unadvertised hardware format accepted')
            assert conf.running(peer)==running and not activation.exists()
            conf.oc.set_active(peer,names,'ACTIVE');conf.wait_state(peer,'READY')
            assert activation.read_bytes()==before and records()['masks']==mask_before
            validation=conf.strict_get(peer);assert validation['valid'],validation
            print(json.dumps({'case':'H-3 NETCONF -> activation -> endpoint masks','pass':True,'subsets':1<<len(table),
                'advertised':table,'unsupported':f'BFP{unsupported} refused; running/activation/masks unchanged','schema':validation}),flush=True)


if __name__=='__main__':
    if 'DYNAMIC_CAPABILITIES' in os.environ:fixture_server()
    else:
        p=argparse.ArgumentParser();p.add_argument('--daemon',type=Path,required=True);p.add_argument('--radio',type=Path,required=True);p.add_argument('--probe',type=Path,required=True)
        a=p.parse_args();run(a.daemon,a.radio,a.probe)
