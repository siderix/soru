#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""One native JetPack/ConnectX CU+DU bring-up entry; print a paste-back receipt."""
import argparse
import fcntl
import hashlib
import json
import os
from pathlib import Path
import platform
import re
import resource
import shlex
import signal
import socket
import subprocess
import sys
import time

ROOT=Path(__file__).resolve().parents[2]
RU_TARGETS=('ru_daemon','ofh_trace','ofh_vectors')
sys.path[:0]=[str(ROOT/'sw/du'),str(ROOT/'sw/ru/test'),str(ROOT/'sw/deploy'),str(ROOT/'sw/deploy/host_radio')]
from oru_sync import PtpMonitor, PTP_DOMAIN, host_clock_command, tai_utc_offset
from rt_qualify import affinity, cpus, preflight
from check_ru_stats import check as check_ru_stats


def connectx_interfaces(sys_net=Path('/sys/class/net')):
    found=[]
    for path in sorted(sys_net.iterdir()):
        try:
            device=(path/'device').resolve(strict=True)
            if (device/'driver').resolve(strict=True).name=='mlx5_core' and not (device/'physfn').exists():
                found.append(path.name)
        except OSError: pass
    return found


def choose_interface(candidates, requested):
    if requested:
        assert requested in candidates, 'requested interface is not a ConnectX PF: '+str(candidates)
        return requested
    assert len(candidates)==1, 'select --interface from discovered ConnectX PFs: '+str(candidates)
    return candidates[0]


def set_rt_runtime(state, save, path=Path('/proc/sys/kernel/sched_rt_runtime_us')):
    # The caller holds the native-run lock and has verified RT/isolation plus
    # housekeeping CPUs. Journal before writing so interrupted runs retain it.
    state.update(path=str(path), requested='-1', before=path.read_text().strip())
    save()
    if state['before']!='-1':path.write_text('-1\n')
    state['readback']=path.read_text().strip();save()
    assert state['readback']=='-1','RT runtime setting did not take effect'


def restore_rt_runtime(state):
    if 'before' not in state:return True
    try:
        path=Path(state['path']);current=path.read_text().strip()
        # Do not overwrite an unrelated change made during the bounded test.
        assert current in (state['requested'],state['before']),'RT runtime changed externally; not overwritten'
        if current!=state['before']:path.write_text(state['before']+'\n')
        state['restored']=path.read_text().strip()==state['before']
        assert state['restored'],'RT runtime restore readback differs'
    except (OSError,AssertionError) as e:
        state['restore_error']=str(e);state['restored']=False
    return state['restored']


class Commands:
    def __init__(self, output): self.output=output;self.rows=[];self.active=[]
    def start(self, label, argv, env=None):
        log=(self.output/(label+'.log')).open('w')
        p=subprocess.Popen(argv,stdout=log,stderr=subprocess.STDOUT,env=env,start_new_session=True)
        self.active.append((p,log));return p
    def stop(self,p):
        if p.poll() is None:
            try:os.killpg(p.pid,signal.SIGTERM)
            except ProcessLookupError:p.wait();return
            try:p.wait(timeout=5)
            except subprocess.TimeoutExpired:os.killpg(p.pid,signal.SIGKILL);p.wait()
    def run(self,label,argv,timeout=120,env=None,allowed=(0,)):
        start=time.monotonic();p=self.start(label,argv,env)
        try:rc=p.wait(timeout=timeout)
        except subprocess.TimeoutExpired:self.stop(p);rc=124
        row={'step':label,'rc':rc,'wall_s':round(time.monotonic()-start,3),'log':str(self.output/(label+'.log'))}
        self.rows.append(row)
        assert rc in allowed, label+' failed; see '+row['log']
        return row
    def close(self):
        for p,log in reversed(self.active):self.stop(p);log.close()


def build_ru_tools(commands, root, source, build, jobs, cmake='cmake', label='native-ru'):
    commands.run(label+'-configure',[cmake,'-S',str(root/'sw/ru'),'-B',str(build),
        '-G','Unix Makefiles','-DOCUDU_ROOT='+str(source),'-DCMAKE_BUILD_TYPE=Release'],180)
    commands.run(label+'-compile',[cmake,'--build',str(build),'--target',*RU_TARGETS,'-j',str(jobs)],1800)


def remote_stats(commands, host, user, key, explicit_log, label):
    # Discover only our existing managed daemon state; emit counters, not other
    # process command lines. Never start or replace a remote daemon here.
    code="""import json,sys
from pathlib import Path
paths=[]
if sys.argv[1]:paths=[Path(sys.argv[1])]
else:
 for p in Path('/proc').glob('[0-9]*/cmdline'):
  try:a=p.read_bytes().decode().split('\\0')
  except (OSError,UnicodeError):continue
  if any(x.endswith('/ru_mplane.py') for x in a) and '--state' in a:
   paths.append(Path(a[a.index('--state')+1])/'daemon.log')
assert len(set(paths))==1,'supply --ru-log; managed daemon log not uniquely discoverable'
p=paths[0]
with p.open('rb') as f:
 f.seek(max(0,p.stat().st_size-262144));text=f.read().decode()
rows=[json.loads(x) for x in text.splitlines() if x.startswith('{"type":"ru_stats"')]
assert rows,'no RU counter snapshot';print(json.dumps(rows[-1]))
"""
    argv=['ssh','-o','BatchMode=yes','-o','ConnectTimeout=10']
    if key:argv+=['-i',str(key)]
    argv += [user+'@'+host,'python3 -c '+shlex.quote(code)+' '+shlex.quote(explicit_log or '')]
    commands.run(label,argv,30)
    return json.loads((commands.output/(label+'.log')).read_text())


def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument('output',type=Path,help='new scratch directory outside /tmp')
    ap.add_argument('--interface',help='only needed if more than one ConnectX PF is discovered')
    ap.add_argument('--install-deps',action='store_true')
    ap.add_argument('--preflight-only',action='store_true')
    ap.add_argument('--diagnostic',action='store_true',help='allow unisolated/non-RT diagnostic runs, never a readiness PASS')
    ap.add_argument('--du-cpus');ap.add_argument('--peer-cpus');ap.add_argument('--trace-cpus')
    ap.add_argument('--seconds',type=int,default=15);ap.add_argument('--jobs',type=int,default=8)
    ap.add_argument('--ocudu-root',type=Path,help='existing read-only clone containing the pinned commit')
    ap.add_argument('--linux-source',type=Path,help='optional full kernel source for typed YNL DPLL queries')
    ap.add_argument('--config',type=Path,default=ROOT/'sw/ru/ru_config.json')
    ap.add_argument('--deployment',type=Path,default=ROOT/'sw/ru/ru_deployment.json')
    ap.add_argument('--ru-host');ap.add_argument('--ru-user');ap.add_argument('--ru-key',type=Path)
    ap.add_argument('--ru-ssh-user');ap.add_argument('--ru-log',help='managed RU JSONL log if it cannot be discovered')
    a=ap.parse_args()
    if sys.version_info<(3,10):
        print('DU1_RECEIPT='+json.dumps({'status':'BLOCKED_PYTHON_VERSION','python':platform.python_version(),'required':'>=3.10','next':'Use Python 3.10+ for the runner and configuration tools'}));return 2
    out=a.output.resolve()
    assert not out.is_relative_to('/tmp') and not out.exists(), 'use a new scratch output directory'
    out.mkdir(parents=True,mode=0o700);(out/'tmp').mkdir();os.environ['TMPDIR']=str(out/'tmp')
    assert 1<=a.jobs<=16 and 1<=a.seconds<=120
    for name,limit in ((resource.RLIMIT_AS,256000000000),(resource.RLIMIT_CPU,14400),(resource.RLIMIT_FSIZE,1900000000)):
        _,hard=resource.getrlimit(name);limit=min(limit,hard) if hard!=resource.RLIM_INFINITY else limit
        resource.setrlimit(name,(limit,limit))
    commands=Commands(out);rt_lock=None
    receipt={'status':'STARTED','architecture':platform.machine(),'kernel':platform.release(),
      'user':os.environ.get('SUDO_USER',os.environ.get('USER','unknown')),'hostname':socket.gethostname(),
      'ssh_connection':os.environ.get('SSH_CONNECTION',''),'commands':commands.rows,
      'transport':'kernel mlx5 sockets; PF and PHC retained','cu_du_ue_attach_qualified':False,
      'rt_runtime_setting':{}}
    def save():
        pending=out/'RECEIPT.json.tmp'
        pending.write_text(json.dumps(receipt,indent=2)+'\n');pending.replace(out/'RECEIPT.json')
    def interrupted(signum, frame):raise InterruptedError('received signal '+str(signum))
    old_signals={s:signal.signal(s,interrupted) for s in (signal.SIGINT,signal.SIGTERM)}
    try:
        candidates=connectx_interfaces();receipt['connectx_candidates']=candidates
        receipt['jetpack']={p:str(Path(p).read_text().strip()) for p in ('/etc/nv_tegra_release','/etc/os-release') if Path(p).is_file()}
        commands.run('addresses',['ip','-j','address','show'])
        allowed=sorted(os.sched_getaffinity(0)); isolated=cpus(Path('/sys/devices/system/cpu/isolated').read_text())
        if a.du_cpus:du=cpus(a.du_cpus)
        else:du=isolated if len(isolated)>=4 else allowed[1:-3]
        rest=[c for c in allowed if c not in du]
        peer=cpus(a.peer_cpus) if a.peer_cpus else rest[-3:-1]
        trace=cpus(a.trace_cpus) if a.trace_cpus else rest[-1:]
        receipt['rt']=preflight(du);receipt['cpu_groups']={'du':du,'peer':peer,'trace':trace};save()
        if a.preflight_only:receipt['status']='PREFLIGHT_ONLY';return 0
        assert platform.machine()=='aarch64','native Orin build requires aarch64'
        assert os.geteuid()==0,'run this entry with sudo; no automatic privilege escalation'
        assert len(du)>=4 and peer and trace and not(set(du)&set(peer) or set(du)&set(trace) or set(peer)&set(trace))
        assert set(du+peer+trace)<=set(allowed) and set(allowed)-set(du+peer+trace),'reserve at least one housekeeping CPU'
        housekeeping=sorted(set(allowed)-set(du+peer+trace));receipt['cpu_groups']['housekeeping']=housekeeping
        interface=choose_interface(candidates,a.interface);receipt['interface']=interface
        ssh=os.environ.get('SSH_CONNECTION','').split()
        if ssh:
            commands.run('management-route',['ip','-j','route','get',ssh[0]])
            assert json.loads((out/'management-route.log').read_text())[0]['dev']!=interface,'selected ConnectX carries the SSH management path'
        if a.install_deps:
            commands.run('apt-update',['apt-get','update'],300)
            commands.run('apt-dependencies',['apt-get','install','-y','build-essential','cmake','git','pkg-config','libsctp-dev','libmbedtls-dev','libyaml-cpp-dev','libfftw3-dev','python3-yaml','python3-ncclient','linuxptp','ethtool','iproute2','pciutils','util-linux','openssh-client'],600)
        import yaml
        import oran_config as oc
        pin=(ROOT/'sw/du/ocudu.pin').read_text().strip();receipt['ocudu_pin']=pin
        source=a.ocudu_root.resolve() if a.ocudu_root else out/'ocudu-clone'
        if not a.ocudu_root:
            commands.run('git-init',['git','init',str(source)])
            commands.run('git-fetch',['git','-C',str(source),'fetch','--depth','1','https://gitlab.com/ocudu/ocudu.git',pin],600)
        commands.run('git-pin',['git','-C',str(source),'rev-parse',pin+'^{commit}'])
        assert (out/'git-pin.log').read_text().strip()==pin
        env=dict(os.environ,OCUDU_ROOT=str(source),OCUDU_DEPS='/usr',OCUDU_ENABLE_FFTW='ON',JOBS=str(a.jobs),BUILD_TIMEOUT='7200',MAX_VMEM_KIB='250000000')
        commands.run('native-ocudu',['bash',str(ROOT/'sw/du/build_gnb.sh'),str(out/'ocudu-build')],7300,env)
        build_ru_tools(commands,ROOT,source,out/'ru-build',a.jobs)
        gnb=out/'ocudu-build/apps/gnb/gnb';emu=out/'ocudu-build/apps/examples/ofh/ru_emulator'
        receipt['binaries']={str(p.relative_to(out)):hashlib.sha256(p.read_bytes()).hexdigest() for p in (gnb,emu,out/'ru-build/ofh_trace')}
        deployment=json.loads(a.deployment.read_text());config=json.loads(a.config.read_text())
        # The RU calibration beside the deployment, as package_release reads it.
        calibration=json.loads(a.deployment.with_name('ru_calibration.json').read_text())
        commands.run('set-mtu',['ip','link','set','dev',interface,'mtu',str(deployment['fronthaul']['mtu'])])
        nic_args=[sys.executable,str(ROOT/'sw/du/orin_preflight.py'),interface,str(out/'nic'),'--setup-link']
        if a.linux_source:nic_args+=['--linux-source',str(a.linux_source)]
        commands.run('connectx-preflight',nic_args)
        nic=json.loads((out/'nic/report.json').read_text());receipt['nic_verdict']=nic['verdict'];evidence=nic['evidence']
        receipt['nic_identity']={k:{'rc':evidence[k].get('rc'),'output':evidence[k].get('output','')[:4096]} for k in ('pci','devlink','driver','firmware','flint') if k in evidence}
        receipt['synce_tx']='UNVERIFIED: no topology/driver configuration is inferred from DPLL presence'
        deployment['fronthaul']['du_interface']=interface
        deployment['fronthaul']['du_mac']=(Path('/sys/class/net')/interface/'address').read_text().strip()
        (out/'ru_deployment.json').write_text(json.dumps(deployment,indent=2)+'\n')
        base,activation=oc.generate(config,deployment)
        (out/'gnb.yml').write_text(yaml.safe_dump(base,sort_keys=False));(out/'activation.json').write_text(json.dumps(activation,indent=2)+'\n')
        receipt['configuration_sha256']={p.name:hashlib.sha256(p.read_bytes()).hexdigest() for p in (a.config,out/'ru_deployment.json',out/'gnb.yml',out/'activation.json')}
        if 'e2e' in deployment:
            oc.write_e2e(config,deployment,out/'e2e')
            receipt['e2e']='CONFIG_GENERATED_PLAN_ONLY_NOT_EXECUTED'
        if not a.diagnostic:
            assert receipt['rt']['preempt_rt'] and receipt['rt']['du_cpus_boot_isolated'] and receipt['rt']['can_run'],'RT kernel/isolation/capabilities not qualified; use --diagnostic only for evidence'
            rt_lock=os.open('/run/lock/siderix-ocudu-rt.lock',os.O_CREAT|os.O_RDWR|os.O_NOFOLLOW,0o600)
            fcntl.flock(rt_lock,fcntl.LOCK_EX|fcntl.LOCK_NB)
            receipt['memlock_before']=resource.getrlimit(resource.RLIMIT_MEMLOCK)
            resource.setrlimit(resource.RLIMIT_MEMLOCK,(resource.RLIM_INFINITY,resource.RLIM_INFINITY))
            receipt['memlock_after']=resource.getrlimit(resource.RLIMIT_MEMLOCK)
            set_rt_runtime(receipt['rt_runtime_setting'],save)
            receipt['rt_after_setup']=preflight(du);save()
        else:receipt['rt_runtime_setting']['status']='NOT_CHANGED_DIAGNOSTIC'
        # Loopback is on fresh veth netns, not the physical ConnectX. Physical
        # network identity/windows still come from the same generated contract.
        loop=dict(deployment);loop=json.loads(json.dumps(loop))
        loop['fronthaul']['du_interface']='ofh-du';loop['network_interface']='ofh-ru'
        (out/'loop-deployment.json').write_text(json.dumps(loop,indent=2)+'\n')
        loop_env=dict(os.environ,INTEROP_CONFIG=str(a.config.resolve()),INTEROP_DEPLOYMENT=str(out/'loop-deployment.json'))
        command=[sys.executable,str(ROOT/'sw/ru/test/rt_qualify.py'),str(out/'emulator-test'),'--du-cpus',','.join(map(str,du)),'--peer-cpus',','.join(map(str,peer)),'--trace-cpus',','.join(map(str,trace)),'--gnb',str(gnb),'--peer',str(emu),'--mode','emulator','--trace',str(out/'ru-build/ofh_trace'),'--vectors',str(out/'ru-build/ofh_vectors'),'--seconds',str(a.seconds),'--run']
        if a.diagnostic:command+=['--allow-unisolated']
        commands.run('strict-emulator',command,4*(a.seconds+65),loop_env,allowed=(0,1,2))
        receipt['emulator']=json.loads((out/'emulator-test/RECEIPT.json').read_text());save()
        gm=(ROOT/'sw/du/ptp4l-orin-gm.cfg').read_text()
        gm+='\nuds_address '+str(out/'ptp4l.sock')+'\n'
        (out/'ptp4l-gm.cfg').write_text(gm)
        for writer in ('ptp4l','phc2sys'):
            assert subprocess.run(['pgrep','-x',writer],stdout=subprocess.DEVNULL).returncode!=0,'existing '+writer+' found; resolve PHC ownership before this run'
        assert receipt['nic_verdict']['hardware_timestamps'] and receipt['nic_verdict']['link_up_25g_fec_off'],'ConnectX link/PHC capabilities are not ready'
        housekeeping_prefix=['taskset','-c',','.join(map(str,housekeeping))]
        ptp=commands.start('ptp4l',[*housekeeping_prefix,'timeout','--signal=INT','--kill-after=5',str(a.seconds+360),'ptp4l','-i',interface,'-f',str(out/'ptp4l-gm.cfg'),'-m'])
        phc=None
        monitor=PtpMonitor('pmc',out/'ptp4l.sock',PTP_DOMAIN)
        receipt['phc_reference']='PTP hardware clock; local untraceable GM, absolute RF accuracy unknown'
        deadline=time.monotonic()+60
        while True:
            assert ptp.poll() is None and (phc is None or phc.poll() is None),'PTP/host-clock process exited early'
            master=re.search(r'\bto MASTER\b',(out/'ptp4l.log').read_text())
            if master and phc is None and (out/'ptp4l.sock').exists():
                follower,receipt['host_clock']=host_clock_command(interface,monitor.status(),tai_utc_offset(calibration))
                phc=commands.start('phc2sys',[*housekeeping_prefix,'timeout','--signal=INT','--kill-after=5',str(a.seconds+360),*follower])
                save()
            servo=phc is not None and re.search(r'\bs[23]\b',(out/'phc2sys.log').read_text())
            if master and servo:break
            assert time.monotonic()<deadline,'PTP server/host-clock servo did not lock; inspect linuxptp logs'
            time.sleep(0.25)
        receipt['ptp_startup']='MASTER and PHC-to-host phc2sys s2/s3 observed before DU transmission'
        host=a.ru_host
        if not host:
            commands.run('neighbours',['ip','-j','neigh','show'])
            peers=[p['dst'] for p in json.loads((out/'neighbours.log').read_text()) if p.get('lladdr')==deployment['port_mac']]
            if len(set(peers))==1:host=peers[0]
        if not host:
            receipt['status']='BLOCKED_RU_MANAGEMENT_ADDRESS';receipt['next']='rerun with --ru-host and key; no unique RU neighbour discovered';return 2
        user=a.ru_user or deployment['mplane']['default_account']['name']
        assert re.fullmatch(r'[A-Za-z0-9_.:-]+',host) and re.fullmatch(r'[A-Za-z0-9_.-]+',user)
        assert a.ru_key and a.ru_key.is_file(),'provide --ru-key for managed NETCONF and counter readback'
        args=[str(out/'gnb.yml'),'--ofh-test-out',str(out/'gnb-ru-test.yml'),'--ru-host',host,'--ru-user',user,'--ru-key',str(a.ru_key)]
        for key in oc.DEFAULT_TRANSPORT:
            args += ['--'+key.replace('_','-'),str(deployment['fronthaul']['transport_ns'][key])]
        commands.run('activate-ru',[sys.executable,str(ROOT/'sw/du/oran_config.py'),*args],240)
        test=yaml.safe_load((out/'gnb-ru-test.yml').read_text())
        assert test['ru_ofh']==base['ru_ofh'],'RU advertised window/identity differs from deployment; no automatic tuning'
        affinity(test,du,receipt['emulator'].get('first_zero_error_measure')=='fifo_busy')
        test['log']['filename']=str(out/'ocudu-ru-test.log')
        (out/'gnb-ru-test.yml').write_text(yaml.safe_dump(test,sort_keys=False))
        ssh_user=a.ru_ssh_user or user
        assert re.fullmatch(r'[A-Za-z0-9_.-]+',ssh_user)
        before=remote_stats(commands,host,ssh_user,a.ru_key,a.ru_log,'ru-before')
        commands.run('strict-hardware-ru',['timeout','--signal=INT','--kill-after=5',str(a.seconds),'taskset','-c',','.join(map(str,du)),'chrt','-f','40',str(gnb),'-c',str(out/'gnb-ru-test.yml')],a.seconds+10,allowed=(124,))
        time.sleep(2)
        after=remote_stats(commands,host,ssh_user,a.ru_key,a.ru_log,'ru-after')
        receipt['ru_counter_delta']=check_ru_stats(after,before,require_uplink=True)
        assert ptp.poll() is None and phc.poll() is None,'PTP/PHC process ended during the RU test'
        receipt['bounded_hardware_ofh_counter_check']='PASS'
        text=(out/'ocudu-ru-test.log').read_text()
        assert not re.search(r'\[OFH\s*\] \[W\]',text),'DU OFH warnings'
        receipt['status']='DIAGNOSTIC_ONLY' if a.diagnostic else ('OFH_PASS_E2E_NOT_RUN' if receipt['emulator']['status']=='PASS' else 'FAIL_EMULATOR')
        return 0 if receipt['status']=='OFH_PASS_E2E_NOT_RUN' else 1
    except (AssertionError,OSError,ValueError,KeyError,TypeError,ImportError,RuntimeError,subprocess.SubprocessError) as e:
        receipt['status']='BLOCKED_OR_FAILED';receipt['reason']=str(e);return 1
    finally:
        for sig in old_signals:signal.signal(sig,signal.SIG_IGN)
        try:commands.close()
        except OSError as e:
            receipt['status']='CHILD_CLEANUP_FAILED';receipt['cleanup_error']=str(e)
        finally:
            restored=restore_rt_runtime(receipt['rt_runtime_setting'])
            if rt_lock is not None:os.close(rt_lock)
            if not restored:receipt['status']='RT_RESTORE_FAILED'
            for sig,handler in old_signals.items():signal.signal(sig,handler)
            save()
            print('DU1_RECEIPT='+json.dumps(receipt,separators=(',',':')))
            if not restored or 'cleanup_error' in receipt:return 1

if __name__=='__main__':raise SystemExit(main())
