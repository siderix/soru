#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Use the unchanged production O-RU Platform/driver/clock gates from one zip."""
import argparse,datetime,hashlib,json,os,shutil,subprocess,sys,site
from pathlib import Path
HERE=Path(__file__).resolve().parent

def verify_files(package):
    for name,digest in package['sha256'].items():
        assert hashlib.sha256((HERE/name).read_bytes()).hexdigest()==digest,'Package changed: '+name

def _package_board():
    dep = HERE / 'board/release/ru_deployment.json'
    if dep.is_file():
        return json.loads(dep.read_text()).get('board', 'zcu208')
    return 'zcu208'


def prepare_driver(results):
    assert not results.resolve().is_relative_to((HERE/'board').resolve()), 'Choose a results directory outside the packaged board tree'
    board=results/'board';shutil.copytree(HERE/'board',board)
    release=board/'release';tmp=results/'tmp';tmp.mkdir()
    board_name = _package_board()
    env=dict(os.environ,TMPDIR=str(tmp),BOARD={'rfsoc4x2':'RFSoC4x2','zcu216':'ZCU216'}.get(board_name,'ZCU208'))
    with (results/'driver-build.log').open('w') as log:
        subprocess.run(['bash',str(board/'build_driver.sh'),str(results/'driver-build')],cwd=board,env=env,stdout=log,stderr=log,check=True)
    module=next((p for p in (board/'siderix_oru_net.ko', board/'sw/kernel/siderix_oru_net.ko', board/'examples/nr/kernel/siderix_oru_net.ko') if p.is_file()), board/'sw/kernel/siderix_oru_net.ko')
    vermagic=subprocess.check_output(['modinfo','-F','vermagic',str(module)],text=True).split()[0]
    assert vermagic==os.uname().release
    (release/'network').mkdir(exist_ok=True);shutil.copy2(module,release/'network/siderix_oru_net.ko')
    manifest=json.loads((release/'release-template.json').read_text())
    manifest['network']['kernel_release']=vermagic
    manifest['sha256']={str(p.relative_to(release)):hashlib.sha256(p.read_bytes()).hexdigest() for p in release.rglob('*') if p.is_file() and p.name not in ['release.json','release-template.json']}
    (release/'release.json').write_text(json.dumps(manifest,indent=2)+'\n')
    return release,env

def main():
    ap=argparse.ArgumentParser(description=__doc__,allow_abbrev=False)
    ap.add_argument('results',type=Path,help='new absolute persistent receipt directory')
    ap.add_argument('--accept-timing-not-met',action='store_true')
    ap.add_argument('--accept-whole-strict-not-finished',action='store_true')
    ap.add_argument('--verify-only',action='store_true',help='verify files/timing policy; no native build, clocks or hardware')
    ap.add_argument('--sync-mode',choices=('gpsdo_gm','clockmatrix'),default=None,
                    help='override RFSoC 4x2 sync mode (gpsdo_gm or clockmatrix)')
    ap.add_argument('--clockmatrix-bus',default=None,
                    help='ClockMatrix I2C bus in clockmatrix mode: auto (PL PMOD1 axi_iic) or integer bus')
    ap.add_argument('--clockmatrix-addr',default=None,
                    help='ClockMatrix 7-bit I2C address in clockmatrix mode (default 0x5b)')
    a=ap.parse_args();package=json.loads((HERE/'PACKAGE.json').read_text())
    assert a.results.is_absolute() and a.results != Path('/tmp') and Path('/tmp') not in a.results.parents and not a.results.exists(),'Use a new absolute persistent directory'
    if package.get('format')=='siderix-oru-tester-driver-v1':
        verify_files(package)
        if a.verify_only: return 0
        allowed = ('5.15.19-xilinx','6.6.','6.12.') if _package_board()=='zcu208' else ('5.15.','6.1.','6.6.','6.12.')
        assert os.uname().machine=='aarch64' and os.uname().release.startswith(allowed), 'Build on the target RFSoC board running the supported SD image'
        a.results.mkdir(parents=True)
        release,_=prepare_driver(a.results)
        print(release,flush=True)
        return 0
    statement=package['timing_statement'];print(statement,flush=True)
    strict_statement=package.get('whole_strict_statement')
    if strict_statement:print(strict_statement,flush=True)
    print(package.get('calibration_statement','Stock calibration unchanged; PTP measurement gate remains mandatory'),flush=True)
    a.results.mkdir(parents=True);proof=package['verification'];accepted=bool(a.accept_timing_not_met)
    receipt={'date':datetime.datetime.now(datetime.timezone.utc).isoformat(),'argv':sys.argv,'timing_statement':statement,'accepted':accepted,'explicit_operator_flag':'--accept-timing-not-met'if accepted else None,'package_sha256':hashlib.sha256((HERE/'PACKAGE.json').read_bytes()).hexdigest(),'hardware_started':False,'whole_strict_statement':strict_statement,'accepted_whole_strict_not_finished':bool(a.accept_whole_strict_not_finished),'explicit_whole_strict_flag':'--accept-whole-strict-not-finished'if a.accept_whole_strict_not_finished else None}
    receipt_path=a.results/'timing-acceptance.json';receipt_path.write_text(json.dumps(receipt,indent=2)+'\n')
    verify_files(package)
    sys.path.insert(0,str(HERE/'board/release'));from timing_acceptance import require,require_board_test
    try:
        if package.get('purpose')=='board_test': require_board_test(proof)
        else: require(proof,accepted,a.accept_whole_strict_not_finished)
    except ValueError as e:ap.error(str(e)+'; refusal receipt retained')
    if a.verify_only:
        receipt['status']='PACKAGE_HASHES_VERIFIED; GAP_ACCEPTANCE_RECORDED; NATIVE_STARTUP_NOT_RUN';receipt_path.write_text(json.dumps(receipt,indent=2)+'\n');return 0
    assert os.geteuid()==0 and os.uname().machine=='aarch64','Program only on the target RFSoC board with its existing privileged runner environment'
    board_name = _package_board()
    # Preserve the earlier board runner's read-only environment prerequisites
    # before clocks/overlay/network startup. No missing tool is installed here.
    if board_name in ('zcu208', 'zcu216'):
        assert os.environ.get('LMK_BUS') is not None and os.environ.get('LMK_CS') is not None,'Set actual CLK104 SPI bus/chip select from the board device tree'
    for command in ['ptp4l','pmc','phc2sys','dtc','ip','modinfo','timeout','prlimit','fuser','chrt','cat','phc_ctl','cmake','make','gcc','g++','git','patch']:
        assert shutil.which(command),'Missing native prerequisite: '+command
    dep_sync = json.loads((HERE/'board/release/ru_deployment.json').read_text()).get('sync_mode') if (HERE/'board/release/ru_deployment.json').is_file() else None
    effective_sync = a.sync_mode or os.environ.get('ORU_SYNC_MODE') or dep_sync or ('gpsdo_gm' if board_name == 'rfsoc4x2' else 'clockmatrix')
    import pynq,xrfclk,spidev
    if board_name in ('zcu208', 'zcu216') or effective_sync == 'clockmatrix':
        import smbus2  # noqa: F401
    assert pynq.Device.devices,'Load the installed XRT profile before programming'
    release,env=prepare_driver(a.results)
    receipt['release_sha256']=hashlib.sha256((release/'release.json').read_bytes()).hexdigest();receipt_path.write_text(json.dumps(receipt,indent=2)+'\n')
    # Stage A calls Platform.start here, not in a subprocess. One path author
    # supplies both the current verify gate and later child processes.
    env['ORU_TIMING_ACCEPTANCE_RECEIPT']=os.environ['ORU_TIMING_ACCEPTANCE_RECEIPT']=str(receipt_path)
    # Include the existing PYNQ environment in the native M-plane venv; no package installation or gate substitution.
    env['PYTHONPATH']=os.pathsep.join([str(release),*site.getsitepackages()]);env['PATH']=str(Path(sys.executable).parent)+os.pathsep+env.get('PATH','')
    from oru_board import verify
    verify(release)  # Receipt and HWH preflight before Stage A preparation touches the board.
    from board_prepare import prepare
    from startup_trace import StartupTrace
    trace=StartupTrace(a.results/'preparation/startup.jsonl')
    with trace.step('runner.preparation_sync'):
        os.sync()  # Preserve copied .ko, native receipts and release before hardware.
    prepared=prepare(release,a.results/'preparation')
    if prepared['rfdc'].get('private_root'):
        env['ORU_RFDC_BINDING']=os.environ['ORU_RFDC_BINDING']=prepared['rfdc']['private_root']
    else:
        env.pop('ORU_RFDC_BINDING',None);os.environ.pop('ORU_RFDC_BINDING',None)
    with trace.step('runner.pre_hardware_sync'):
        os.sync()  # Include private binding files and preparation receipts.
    from stage_a import run
    return run(release,a.results,env,sync_mode=a.sync_mode or os.environ.get('ORU_SYNC_MODE'),
               clockmatrix_bus=a.clockmatrix_bus or os.environ.get('ORU_CLOCKMATRIX_BUS'),
               clockmatrix_addr=a.clockmatrix_addr or os.environ.get('ORU_CLOCKMATRIX_ADDR'))
if __name__=='__main__':raise SystemExit(main())
