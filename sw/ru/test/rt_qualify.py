#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Strict unchanged-window OFH experiments, with explicit capability/boot evidence."""
import argparse
import json
import os
from pathlib import Path
import platform
import resource
import socket
import subprocess
import sys


def cpus(text):
    result = set()
    for part in text.strip().split(','):
        if part:
            ends = list(map(int, part.split('-')))
            assert len(ends) <= 2 and ends[0] <= ends[-1]
            result.update(range(ends[0], ends[-1]+1))
    return sorted(result)


def probe(argv):
    try:
        p = subprocess.run(argv, capture_output=True, text=True, timeout=5)
        return {'argv': argv, 'rc': p.returncode, 'output': (p.stdout+p.stderr)[-8192:]}
    except (OSError, subprocess.SubprocessError) as e: return {'argv': argv, 'rc': None, 'error': str(e)}


def preflight(du_cpus):
    def read(path):
        try: return Path(path).read_text().strip()
        except OSError: return ''
    r = {'kernel': platform.release(), 'uid': os.geteuid(), 'cmdline': read('/proc/cmdline'),
         'isolated': cpus(read('/sys/devices/system/cpu/isolated')),
         'nohz_full': cpus(read('/sys/devices/system/cpu/nohz_full')),
         'allowed_cpus': sorted(os.sched_getaffinity(0)),
         'rt_runtime_us': read('/proc/sys/kernel/sched_rt_runtime_us'),
         'rt_period_us': read('/proc/sys/kernel/sched_rt_period_us'),
         'preempt_rt': read('/sys/kernel/realtime') == '1',
         'fifo_probe': probe(['chrt','-f','40','true']),
         'netns_probe': probe(['unshare','--net','true'])}
    try:
        with socket.socket(socket.AF_PACKET, socket.SOCK_RAW, socket.htons(3)): pass
        r['raw_socket'] = True
    except OSError as e: r['raw_socket'] = False; r['raw_socket_error'] = str(e)
    r['du_cpus_boot_isolated'] = set(du_cpus) <= set(r['isolated']) & set(r['nohz_full'])
    r['can_run'] = r['fifo_probe']['rc'] == r['netns_probe']['rc'] == 0 and r['raw_socket']
    return r


def affinity(config, cores, busy=False):
    assert len(cores) >= 4 and len(set(cores)) == len(cores)
    pool = ','.join(map(str, cores[3:]))
    config['expert_execution'] = {'affinities': {
        'main_pool_cpus': pool,
        'ofh': {'timing_cpu': str(cores[0]), 'txrx_cpus': [str(cores[1])]},
        'cell_affinities': [{'ru_cpus': str(cores[2]), 'ru_pinning': 'mask'}]},
        'threads': {'main_pool': {'nof_threads': len(cores)-3}, 'ofh': {'enable_busy_waiting': busy}}}
    return config


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument('output', type=Path)
    ap.add_argument('--du-cpus', required=True); ap.add_argument('--peer-cpus', required=True)
    ap.add_argument('--trace-cpus', required=True)
    ap.add_argument('--gnb', type=Path); ap.add_argument('--peer', type=Path)
    ap.add_argument('--mode', choices=('static','emulator'), default='static')
    ap.add_argument('--trace', type=Path); ap.add_argument('--vectors', type=Path)
    ap.add_argument('--seconds', type=int, default=15)
    ap.add_argument('--run', action='store_true'); ap.add_argument('--allow-unisolated', action='store_true')
    a = ap.parse_args()
    assert not a.output.resolve().is_relative_to('/tmp'), 'run output belongs on scratch'
    a.output.mkdir(parents=True); (a.output/'tmp').mkdir()
    for key, bound in ((resource.RLIMIT_AS,256000000000),(resource.RLIMIT_CPU,14400),(resource.RLIMIT_FSIZE,1900000000)):
        soft, hard = resource.getrlimit(key)
        value = min(bound, hard) if hard != resource.RLIM_INFINITY else bound
        resource.setrlimit(key,(value,value))
    os.environ['TMPDIR'] = str((a.output/'tmp').resolve())
    du, peer, trace = [cpus(s) for s in (a.du_cpus,a.peer_cpus,a.trace_cpus)]
    assert len(du)>=4 and peer and trace and 1 <= a.seconds <= 120
    assert not (set(du)&set(peer) or set(du)&set(trace) or set(peer)&set(trace)), 'CPU groups overlap'
    facts = preflight(du)
    assert set(du+peer+trace) <= set(facts['allowed_cpus'])
    result = {'preflight': facts, 'windows_changed': False, 'zero_error_criterion': True, 'runs': []}
    dest = a.output/'RECEIPT.json'
    def save(): dest.write_text(json.dumps(result,indent=2)+'\n')
    result['status'] = 'PREFLIGHT_ONLY'; save()
    if not a.run: print(dest); return 0
    if not facts['can_run'] or (not facts['du_cpus_boot_isolated'] and not a.allow_unisolated):
        result['status'] = 'BLOCKED_RT_OR_NAMESPACE_OR_BOOT_ISOLATION'; save(); print(json.dumps(result,indent=2)); return 2
    assert all(p and p.is_file() for p in (a.gnb,a.peer,a.trace,a.vectors))
    harness = Path(__file__).with_name('gnb_interop.sh')
    for name, fifo, busy in [('baseline',0,False),('cpu_split',0,False),('fifo_split',40,False),('fifo_busy',40,True)]:
        if busy and facts['rt_runtime_us'] != '-1':
            result['runs'].append({'name': name, 'status':'NOT_RUN_FINITE_RT_BUDGET', 'reason':'continuous FIFO busy polling would exhaust the global RT budget'}); save(); continue
        out=a.output/name; out.mkdir()
        env=dict(os.environ,INTEROP_OUTPUT=str(out.resolve()),OFH_TRACE_BIN=str(a.trace.resolve()),TRACE_CPUS=a.trace_cpus)
        if name != 'baseline': env.update(DU_CPUS=a.du_cpus,PEER_CPUS=a.peer_cpus)
        env.update(DU_SCHED_PRIORITY=str(fifo),PEER_SCHED_PRIORITY=str(30 if fifo else 0),DU_BUSY_WAIT=str(int(busy)))
        with (out/'run.log').open('w') as log:
            p=subprocess.run(['timeout','--signal=TERM','--kill-after=5',str(a.seconds+30),'taskset','-c',','.join(map(str,sorted(set(du+peer+trace)))),'unshare','--net',str(harness),str(a.peer.resolve()),str(a.gnb.resolve()),str(a.seconds),'',a.mode],env=env,stdout=log,stderr=subprocess.STDOUT)
        row={'name':name,'rc':p.returncode,'strict':'PASS' if p.returncode==0 else 'FAIL'}
        works=list(out.glob('gnb-interop.*'))
        if len(works)==1:
            w=works[0]; row['artifacts']=str(w)
            exports=[]
            for side in ('du','ru'):
                folder=w/(side+'-timing');folder.mkdir()
                cap=w/(side+'-trace.ofh')
                if not cap.is_file():break
                command=[str(a.vectors.resolve()),str(cap),str(harness.parents[1]/'ru_config.json'),str(w/'ru_deployment.json'),str(w/'activation.json'),str(folder),'--timing']
                with (folder/'export.log').open('w') as log:
                    rc=subprocess.run(command,stdout=log,stderr=subprocess.STDOUT,timeout=30).returncode
                if rc: break
                exports.append(folder/'ofh_timing.csv')
            if len(exports)==2:
                import yaml
                from ofh_trace import correlate
                try:
                    stats={side:json.loads((w/(side+'-trace.log')).read_text()) for side in ('du','ru')}
                    row['trace']=correlate(w/'du-trace.ofh',w/'ru-trace.ofh',*exports,yaml.safe_load((w/'gnb.yml').read_text()),stats,
                                           json.loads((w/'du-interval.json').read_text()))
                except (OSError,ValueError,KeyError,AssertionError) as e:
                    row['trace']={'complete':False,'failure':str(e)}
        result['runs'].append(row); save()
    successful=[r['name'] for r in result['runs'] if r.get('strict')=='PASS' and
                r.get('trace',{}).get('complete') and r['trace']['zero_window_errors']]
    result['zero_error_measures']=successful
    result['first_zero_error_measure']=successful[0] if successful else None
    result['status'] = ('PASS' if facts['du_cpus_boot_isolated'] else 'DIAGNOSTIC_UNISOLATED') if successful else 'FAIL'
    save(); print(json.dumps(result,indent=2)); return 0 if result['status']=='PASS' else 1

if __name__=='__main__': raise SystemExit(main())
