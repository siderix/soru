# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Stage A: production startup plus the existing echo PTP/observe-only monitor."""

# Package-author import roots for the published layout; -I ignores PYTHONPATH.
import sys as _package_sys
from pathlib import Path as _PackagePath
_package_root = _PackagePath(__file__).resolve().parents[0]
_package_sys.path[:0] = [str(_PackagePath(__file__).resolve().parent), str(_package_root / 'board/release'), str(_package_root)]
from pathlib import Path
import json,os,signal,subprocess,sys
MONITOR_SECONDS=1050  # The monitor's own observation, counted after its startup gates.

def run(release,results,env,*,sync_mode=None,clockmatrix_bus=None,clockmatrix_addr=None):
    import oru_board
    from oru_sync import (ptp4l_config, PtpMonitor, PTP_DOMAIN, PTP_FIFO_PRIORITY,
                          configured_timescale, tai_utc_offset)
    here=Path(__file__).resolve().parent
    deployment=json.loads((release/'ru_deployment.json').read_text());calibration=json.loads((release/'ru_calibration.json').read_text())
    if sync_mode is not None:
        deployment['sync_mode']=sync_mode
    if clockmatrix_bus is not None:
        deployment['clockmatrix_bus']=clockmatrix_bus
    if clockmatrix_addr is not None:
        deployment['clockmatrix_address']=int(clockmatrix_addr,0) if isinstance(clockmatrix_addr,str) else int(clockmatrix_addr)
    tai_offset = tai_utc_offset(calibration)
    # The monitor's host clock follower refuses the same way; this stops before hardware.
    print('STAGE-A HOST-TIMESCALE: '+configured_timescale(tai_offset)['statement']+
          '; used only while the primary time source advertises no valid UTC offset',flush=True)
    board_name = deployment.get('board', 'zcu208')
    effective_sync_mode = deployment.get('sync_mode') or ('gpsdo_gm' if board_name == 'rfsoc4x2' else 'clockmatrix')
    is_gpsdo_gm = (effective_sync_mode == 'gpsdo_gm')
    if board_name in ('zcu208', 'zcu216'):
        prep = here/'prepare_board.py'
        if not prep.is_file():
            prep = here/'board/examples/oru_loopback/prepare_board.py'
        subprocess.run([sys.executable,str(prep),'--bus',env['LMK_BUS'],'--chip-select',env['LMK_CS']],env=env,check=True)
    state=results/'state';state.mkdir()
    platform=oru_board.Platform(release,state,deployment,calibration,120)
    children=[];logs=[]
    try:
        platform.start()
        if is_gpsdo_gm:
            print('STAGE-A PLATFORM-READY: RFSoC 4x2 GPSDO 10 MHz clocks, converters and 25G netdev passed',flush=True)
            pps = platform.discipline_pps(tai_offset)
            print(f'STAGE-A PPS-LOCKED: J7 1PPS EXTTS max_abs_error_ns={pps["max_abs_error_ns"]:.2f} (<= {pps["tolerance_ns"]:.2f} ns)',flush=True)
            platform.arm_epoch()
            print('STAGE-A RADIO-EPOCH-ARMED: radio_timebase latched to GPSDO-locked PHC',flush=True)
            iface=deployment['network_interface'];plan=platform.ptp_pcs_latency
            sock = results/'ptp4l.sock'
            (results/'ptp4l.cfg').write_text('# '+plan['message']+'\n'+ptp4l_config(
                {},iface,'hardware',str(sock),latency=platform.latency,role='master',clock_class=6,utc_offset=tai_offset))
            command=f'set -o pipefail; trap ":" INT TERM; chrt --fifo {PTP_FIFO_PRIORITY} ptp4l -q -i "$1" -f "$2/ptp4l.cfg" --summary_interval -4 -m 2>&1 | (trap "" INT TERM; exec chrt --other 0 cat >"$2/ptp4l.log"); exit "${{PIPESTATUS[0]}}"'
            servo=subprocess.Popen(['timeout','--signal=INT','--kill-after=5',str(MONITOR_SECONDS),'bash','-c',command,'ptp-writer',iface,str(results)],env=env,start_new_session=True);children.append(servo)
            import time as _t
            deadline = _t.monotonic() + 15
            while not sock.exists() and _t.monotonic() < deadline:
                assert servo.poll() is None, 'GM ptp4l exited before creating UDS'
                _t.sleep(0.1)
            assert sock.exists(), 'GM ptp4l UDS did not appear'
            PtpMonitor(Path(os.environ.get('LINUXPTP',''))/'pmc', sock, PTP_DOMAIN, role='master').publish_grandmaster(clock_class=6, utc_offset=tai_offset)
            platform.configure_switch(json.loads((here/'stage-a-switch-input.json').read_text()))
            print('STAGE-A GPSDO-GM-RUNNING: G.8275.1 clockClass 6 GM on domain 24; TDD switch on PMOD0_0/4 (AF16/AF15) & PMOD0_1/5 (AG17/AF17); logs '+str(results),flush=True)
            rc = servo.wait()
            assert rc in (0, 124), ('GM ptp4l failed', rc)
            ptp_res = here/'ptp_results.py' if (here/'ptp_results.py').is_file() else here/'board/ptp_results.py'
            subprocess.run([sys.executable,str(ptp_res),str(results/'ptp4l.log'),str(results/'PTP-RESULT.json'),'--role','master'],env=env,check=True)
            print('STAGE-A PASS: RFSoC 4x2 GPSDO primary-time-source PTP gate passed; verify Orin client PTP-RESULT.json and PMOD0 scope manually',flush=True)
            return 0
        print('STAGE-A PLATFORM-READY: clocks, converters, network and driver DCO gate passed',flush=True)
        iface=deployment['network_interface'];plan=platform.ptp_pcs_latency
        (results/'ptp4l.cfg').write_text('# '+plan['message']+'\n'+ptp4l_config({},iface,'hardware',str(results/'ptp4l.sock'),latency=platform.latency))
        # Same echo priority: only ptp4l is FIFO50; its log writer is normal priority.
        command=f'set -o pipefail; trap ":" INT TERM; chrt --fifo {PTP_FIFO_PRIORITY} ptp4l -q -i "$1" -f "$2/ptp4l.cfg" --summary_interval -4 -m 2>&1 | (trap "" INT TERM; exec chrt --other 0 cat >"$2/ptp4l.log"); exit "${{PIPESTATUS[0]}}"'
        # The supervisor owns the servo: the cleanup below stops it once the monitor
        # has ended. The timer only bounds a servo whose supervisor died uncleaned.
        # !HEURISTIC!: twice the observation; it can expire first only if the
        # monitor's startup (LMK and clock gates bound 30 s and 120 s) took longer.
        servo=subprocess.Popen(['timeout','--signal=INT','--kill-after=5',str(2*MONITOR_SECONDS),'bash','-c',command,'ptp-writer',iface,str(results)],env=env,start_new_session=True);children.append(servo)
        log=(results/'monitor.jsonl').open('w');logs.append(log)
        lmk_bus = env.get('LMK_BUS', '0') if board_name == 'rfsoc4x2' else env['LMK_BUS']
        lmk_cs = env.get('LMK_CS', '0') if board_name == 'rfsoc4x2' else env['LMK_CS']
        mon_script = here/'monitor.py'
        if not mon_script.is_file():
            mon_script = here/'board/examples/ru_timing/monitor.py'
        monitor=subprocess.Popen([sys.executable,'-u',str(mon_script),str(release/'nr_oru.bit'),iface,'--carrier',str(release/'carrier.json'),'--calibration',str(release/'ru_calibration.json'),'--seconds',str(MONITOR_SECONDS),'--lmk-spi',lmk_bus,lmk_cs,'--arm-radio-time','--ptp-log',str(results/'ptp4l.log'),'--ptp-socket',str(results/'ptp4l.sock')],env=env,stdout=log,stderr=log,start_new_session=True);children.append(monitor)
        print('STAGE-A PTP-MONITOR-RUNNING: domain 24; echo configuration; logs '+str(results),flush=True)
        # The existing switch planner owns every window and write; bench activation
        # is used only for direction controls, never to start the RU data daemon.
        platform.configure_switch(json.loads((here/'stage-a-switch-input.json').read_text()))
        pins = ('PMOD0_0/4 (AF16/AF15) & PMOD0_1/5 (AG17/AF17)' if board_name == 'rfsoc4x2'
                else 'J44 pins 1/3 + PMOD0_0/4 (G15/G13) & PMOD0_1/5 (G16/H13)' if board_name == 'zcu216'
                else 'J44 pins 1/3; ground pin 5')
        print(f'STAGE-A DIRECTION-WINDOWS-CONFIGURED: {pins}; HIGH=TX; verify on scope after radio_time valid',flush=True)
        rc=monitor.wait();assert rc==0,('monitor failed',rc,'retain monitor.jsonl')
        for child in children:
            if child.poll() is None:os.killpg(child.pid,signal.SIGINT)
        for child in children:
            try:child.wait(timeout=10)
            except subprocess.TimeoutExpired:os.killpg(child.pid,signal.SIGTERM);child.wait(timeout=5)
        ptp_res = here/'ptp_results.py' if (here/'ptp_results.py').is_file() else here/'board/ptp_results.py'
        subprocess.run([sys.executable,str(ptp_res),str(results/'ptp4l.log'),str(results/'PTP-RESULT.json'),'--role','slave'],env=env,check=True)
        rad_res = here/'radio_results.py' if (here/'radio_results.py').is_file() else here/'board/examples/ru_timing/radio_results.py'
        subprocess.run([sys.executable,str(rad_res),str(results/'monitor.jsonl'),str(results/'RADIO-RESULT.json')],env=env,check=True)
        print('STAGE-A PASS: existing PTP and radio-time result gates passed; scope verification remains manual',flush=True)
        return 0
    finally:
        for child in children:
            if child.poll() is None:
                os.killpg(child.pid,signal.SIGTERM)
                try:child.wait(timeout=10)
                except subprocess.TimeoutExpired:os.killpg(child.pid,signal.SIGKILL);child.wait()
        for log in logs:log.close()
        platform.stop()
