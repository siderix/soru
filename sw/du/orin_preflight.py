#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Bounded, NIC-independent PTP-only preflight. Read-only unless --setup-link."""
import argparse
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import tempfile
import time


def command(argv):
    if not shutil.which(argv[0]):
        return {"command": argv, "rc": None, "error": "tool not installed"}
    # A timeout and a regular-file output cap also bound broken vendor tools.
    with tempfile.TemporaryFile() as output:
        child = subprocess.Popen(["prlimit", "--fsize=1048576", "--cpu=20", "--", *argv],
                                 stdout=output, stderr=subprocess.STDOUT)
        try:
            rc = child.wait(timeout=25)
        except subprocess.TimeoutExpired:
            child.kill()
            child.wait()
            rc = 124
        output.seek(0)
        return {"command": argv, "rc": rc, "output": output.read(1048576).decode(errors="replace")}


def link_result(link, fec, timestamps):
    text = link.get("output", "")
    active = re.search(r"Active FEC encoding:\s*(\S+)", fec.get("output", ""), re.I)
    caps = timestamps.get("output", "")
    phc = re.search(r"PTP Hardware Clock:\s*(\d+)", caps)
    return {"link_up_25g_fec_off": link.get("rc") == fec.get("rc") == 0
            and "Speed: 25000Mb/s" in text and "Auto-negotiation: off" in text
            and "Link detected: yes" in text and bool(active and active[1].lower() == "off"),
            "hardware_timestamps": timestamps.get("rc") == 0 and bool(phc)
            and all(x in caps for x in ("hardware-transmit", "hardware-receive", "hardware-raw-clock")),
            "phc_index": int(phc[1]) if phc else None}


def configured_25g(result):
    text=result.get('output','')
    advertised=re.search(r'Advertised link modes:\s*(.*?)(?=\n\s*Advertised (?!link)|\n\s*Speed:|$)',text,re.S)
    modes=set(re.findall(r'\d+base\S+',advertised[1])) if advertised else set()
    return result.get('rc')==0 and 'Auto-negotiation: off' in text and (
        'Speed: 25000Mb/s' in text or modes=={'25000baseCR/Full'})


def collect(interface, setup=False, run=command):
    """All acceptance comes from readback; command rc=0 is never proof."""
    evidence={'link_before':run(['ethtool',interface])}
    refusals=[]
    def change(name, argv):
        result=run(argv);evidence[name]=result
        if result['rc']!=0 or re.search(r'cannot set|not setting|operation not supported|\berror\b',result.get('output',''),re.I):
            refusals.append({'step':name,**result})
    if setup:
        if not configured_25g(evidence['link_before']):
            change('set_speed',['ethtool','-s',interface,'speed','25000','autoneg','off'])
            evidence['link_after_speed']=run(['ethtool',interface])
            if not configured_25g(evidence['link_after_speed']) and '25000baseCR/Full' in evidence['link_before'].get('output',''):
                # Linux ethtool link-mode bit31 is 25000baseCR/Full. Some
                # drivers expose advertising while rejecting forced speed.
                change('set_advertise',['ethtool','-s',interface,'advertise','0x80000000','autoneg','off'])
        change('set_fec',['ethtool','--set-fec',interface,'encoding','off'])
        change('set_up',['ip','link','set','dev',interface,'up'])
    for name,argv in {
        'timestamps':['ethtool','-T',interface], 'link':['ethtool',interface],
        'fec':['ethtool','--show-fec',interface],
        'netlink':['ip','-d','-j','link','show','dev',interface],
    }.items():evidence[name]=run(argv)
    verdict=link_result(evidence['link'],evidence['fec'],evidence['timestamps'])
    verdict.update(timing_mode='PTP_ONLY_STAGE_A',configured_25g=configured_25g(evidence['link']),
                   absolute_frequency='UNVERIFIED: relative PTP agreement does not prove absolute RF accuracy')
    verdict['ptp_ready']=verdict['hardware_timestamps'] and verdict['link_up_25g_fec_off']
    return {'interface':interface,'kernel':os.uname().release,'verdict':verdict,
            'setup_failure':refusals[0] if refusals else None,'setup_refusals':refusals,'evidence':evidence}


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("interface")
    ap.add_argument("output", type=Path, help="new report directory, never overwritten")
    ap.add_argument("--setup-link", action="store_true", help="force 25G, autoneg off and FEC off on this interface")
    args = ap.parse_args()
    interface = args.interface
    assert re.fullmatch(r"[A-Za-z0-9_.:-]+", interface), "invalid interface name"
    assert (Path("/sys/class/net") / interface).is_dir(), "network interface does not exist"
    args.output.mkdir(parents=True, exist_ok=False)
    env_tmp = args.output.resolve() / "tmp"
    env_tmp.mkdir(); tempfile.tempdir = str(env_tmp); os.environ["TMPDIR"] = str(env_tmp)
    if args.setup_link and os.environ.get('SSH_CONNECTION'):
        peer = os.environ['SSH_CONNECTION'].split()[0]
        route = command(['ip', '-j', 'route', 'get', peer])
        assert route['rc'] == 0 and all(r.get('dev') != interface for r in json.loads(route['output'])), 'selected interface carries SSH management'
    report = collect(interface, args.setup_link)
    # Give BASE-R alignment a bounded ten seconds after bringing the port up.
    # Retain the original requests/refusals; only read back during acquisition.
    report['acquisition_readbacks']=[]
    if args.setup_link:
        for _ in range(20):
            if report['verdict']['ptp_ready']:break
            time.sleep(.5)
            latest=collect(interface)
            report['acquisition_readbacks'].append(latest)
            report['verdict']=latest['verdict']
    (args.output / "report.json").write_text(json.dumps(report, indent=2)+"\n")
    print(json.dumps(report["verdict"], indent=2))
    if report['setup_failure']:
        print(json.dumps(report['setup_failure'], indent=2), file=sys.stderr)
    return 0 if report['verdict']['ptp_ready'] else 2


if __name__ == "__main__": raise SystemExit(main())
