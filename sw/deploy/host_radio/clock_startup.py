# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Startup reads touch only the PS-clocked Wizard and timing monitor."""
import time
from timing_monitor import read_channel, lmk_status


def wait_ready(wizard, monitor, timeout=120, clock=time.monotonic, sleep=time.sleep):
    ps_hz=int(monitor.read(0xc0+40))
    assert ps_hz>0
    deadline=clock()+timeout
    previous=None
    last={}
    while clock()<deadline:
        # Frozen generated AXI_CLK_CONFIG: offset 4 returns program_status,
        # LOCKED in bit 0, SRDY in bit 1. AXI/ref clocks are PS PL0.
        status=int(wizard.read(4))
        last={'wizard_status':status,'mmcm_locked':bool(status & 1)}
        if status & 1:
            samples={name:read_channel(monitor,index) for name,index in (('radio',0),('ps',2))}
            last['channels']=samples
            fresh=all(s['flags'] & 1 and not(s['flags'] & 2) and s['periods'] and s['age']<3*ps_hz for s in samples.values())
            periods=tuple(s['periods'] for s in samples.values())
            if fresh and previous is not None and all(a!=b for a,b in zip(periods,previous)):
                return last
            previous=periods if fresh else None
        else:
            previous=None
        sleep(.1)
    raise RuntimeError('PS startup gate failed before driver binding: '+str(last))


def wait_lmk(read, timeout=30, clock=time.monotonic, sleep=time.sleep):
    """SPI is PS-owned: prove both PLLs before radio-domain access or ptp4l."""
    deadline=clock()+timeout
    last={}
    while clock()<deadline:
        last=lmk_status(read)
        if last['pll1_locked'] and last['pll2_locked'] and not last['holdover']:
            return last
        sleep(.1)
    raise RuntimeError('CLK104 PLL1/PLL2 lock gate failed before driver/PTP: '+str(last))


class DcoGateError(RuntimeError):
    code='DCO_SIGN_OR_GAIN'

    def __init__(self, receipt):
        self.receipt=receipt
        super().__init__(self.code+': '+str(receipt))


def dco_sign_gain(read, adjust, receipt_path, clock=time.monotonic, sleep=time.sleep, *, ptp_pcs_latency=None):
    """Measure differential PS counts through driver adjfine, never raw I2C.

    Discard two PHC periods after each change, then difference cumulative
    snapshots over>=5 complete periods. Unknown PS/crystal offsets cancel.
    """
    import json
    from fractions import Fraction
    result={'type':'DCO_SIGN_OR_GAIN','status':'FAIL','measurements':dict.fromkeys(('zero_before','plus','minus','zero_after')),'commands':[],
            'expected_ps_delta_ppb':{'plus':-1000,'minus':1000},'gain_limits':[.95,1.05]}
    if ptp_pcs_latency is not None:result['ptp_pcs_latency']=ptp_pcs_latency
    failures=[]

    def command(ppb):
        result['commands'].append({'ppb':ppb,'result':adjust(ppb)})

    def measure():
        deadline=clock()+12
        def sample():
            value=read()
            if not value['flags'] & 1 or value['flags'] & 2 or value['hz']<=0 or value['age']>=3*value['hz']:
                raise RuntimeError('PS monitor snapshot stale, missing or overrun')
            return value
        def after(previous,periods):
            while clock()<deadline:
                current=sample()
                if current['periods']<previous['periods'] or current['total']<previous['total']:
                    raise RuntimeError('PS snapshot reset during DCO measurement')
                if current['periods']-previous['periods']>=periods:return current
                sleep(.05)
            raise RuntimeError('PS/PHC measurement did not advance before deadline')
        start=after(sample(),2)
        end=after(start,5)
        periods=end['periods']-start['periods'];cycles=end['total']-start['total']
        nominal=start['hz']*periods
        ppb=Fraction((cycles-nominal)*10**9,nominal)
        return dict(start=start,end=end,periods=periods,cycles=cycles,
                    ps_ppb=float(ppb),quantization_ppb=10**9/nominal)

    try:
        for name,ppb in (('zero_before',0),('plus',1000),('minus',-1000)):
            command(ppb)
            result['measurements'][name]=measure()
    except BaseException as error:
        failures.append(type(error).__name__+': '+str(error))
    finally:
        try:
            command(0)
            result['restored_zero']=True
            result['measurements']['zero_after']=measure()
        except BaseException as error:
            failures.append('restore/measure zero: '+str(error))
    samples=result['measurements']
    if all(samples[name] is not None for name in ('zero_before','plus','minus','zero_after')):
        baseline=(samples['zero_before']['ps_ppb']+samples['zero_after']['ps_ppb'])/2
        result['baseline_ps_ppb']=baseline
        result['gains']={name:(samples[name]['ps_ppb']-baseline)/expected
                         for name,expected in result['expected_ps_delta_ppb'].items()}
        if not all(.95<=gain<=1.05 for gain in result['gains'].values()):
            failures.append('opposite sign and gain1.00+/-0.05 required for BOTH steps')
    else:
        failures.append('incomplete plus/minus/baseline measurements')
    result['errors']=failures
    result['status']='FAIL' if failures else 'PASS'
    with receipt_path.open('x') as output:json.dump(result,output,indent=2);output.write('\n')
    if failures:raise DcoGateError(result)
    return result


def driver_dco_gate(interface,read,receipt_path, *, ptp_pcs_latency=None):
    """Resolve the selected netdev's PHC and invoke only its driver adjfine."""
    import re
    import subprocess
    def query(command):
        return subprocess.run(command,check=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,
                              text=True,timeout=3).stdout
    match=re.search(r'PTP Hardware Clock:\s*(\d+)',query(['ethtool','-T',interface]))
    assert match, 'netdev must expose its own hardware PHC index'
    phc='/dev/ptp'+match[1]
    import signal
    def terminate(*_):raise SystemExit('terminated')
    previous=signal.signal(signal.SIGTERM,terminate)
    try:
        metadata = {} if ptp_pcs_latency is None else dict(ptp_pcs_latency=ptp_pcs_latency)
        return dco_sign_gain(read,lambda ppb:query(['phc_ctl',phc,'--','freq',str(ppb)]),receipt_path, **metadata)
    finally:
        signal.signal(signal.SIGTERM,previous)
