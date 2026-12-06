# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Runner-only Linux SPI ownership preparation; no clock registers or FPGA IO."""
from pathlib import Path
import json
import re
import stat
import subprocess
import time


def prepare_spi(profile,*,devices=Path('/sys/bus/spi/devices'),drivers=Path('/sys/bus/spi/drivers'),nodes=Path('/dev'),run=subprocess.run):
    import os
    raw=json.loads(Path(profile).read_text())
    profile=raw['clock_spi']
    bus=int(os.environ['LMK_BUS']) if raw.get('board')=='rfsoc4x2' and os.environ.get('LMK_BUS') is not None else profile['lmk_bus']
    cs=int(os.environ['LMK_CS']) if raw.get('board')=='rfsoc4x2' and os.environ.get('LMK_CS') is not None else profile['lmk_chip_select']
    lmk=f'spi{bus}.{cs}'
    selected=[]
    for device in sorted(devices.glob('spi*')):
        compatible=(device/'of_node/compatible').read_bytes().split(b'\0')
        if device.name==lmk:
            assert b'ti,lmk04828'in compatible,'SPI_PREP_LMK_COMPATIBLE'
            selected.append((device,'lmk'))
        elif b'ti,lmx2594'in compatible:selected.append((device,'lmx'))
    assert sum(kind=='lmk'for _,kind in selected)==1,'SPI_PREP_LMK_MISSING'
    assert sum(kind=='lmx'for _,kind in selected)==2,'SPI_PREP_LMX_COUNT: require the two LMX2594 devices'
    # The board device tree is the chip-select author, not an uploaded script.
    # Cross-check its reg cell against sysfs and the board profile's SPI bus.
    for device,_ in selected:
        match=re.fullmatch(r'spi(\d+)\.(\d+)',device.name);assert match,'SPI_PREP_NAME'
        assert int(match[1])==bus,'SPI_PREP_BOARD_BUS'
        register=(device/'of_node/reg').read_bytes()
        assert len(register)==4 and int.from_bytes(register,'big')==int(match[2]),'SPI_PREP_DT_CHIP_SELECT'
        if (device/'driver').exists():
            assert (device/'driver').resolve()==(drivers/'spidev').resolve(),'SPI_PREP_OWNED: refuse to replace '+device.name
    records=[]
    for device,kind in selected:
        bound=(device/'driver').exists()
        if not bound:
            run(['modprobe','spidev'],check=True,timeout=10)
            (device/'driver_override').write_text('spidev')
            (drivers/'spidev/bind').write_text(device.name)
        node=nodes/('spidev'+device.name[3:]);deadline=time.monotonic()+3
        while not node.exists()and time.monotonic()<deadline:time.sleep(.1)
        assert (device/'driver').resolve()==(drivers/'spidev').resolve(),'SPI_PREP_BIND_FAILED: '+device.name
        assert stat.S_ISCHR(node.stat().st_mode),'SPI_PREP_NODE: '+str(node)
        records.append(dict(device=device.name,kind=kind,previously_bound=bound,driver='spidev',node=str(node),identity='board clock profile bus + live device-tree compatible/reg'))
    return dict(status='PASS',devices=records,registers_programmed=False)


def prepare(release,state):
    """Called by the first-package runner before Stage A or hardware startup."""
    import os
    from rfdc_binding import prepare_private,require_mts
    from startup_trace import StartupTrace,write_json
    state=Path(state);trace=StartupTrace(state/'startup.jsonl')
    result={}
    for name in ('rfdc','spi'):
        try:
            with trace.step('runner.prepare_'+name):
                if name=='rfdc':
                    private=state/'private-rfdc'
                    record=prepare_private(private)
                    if record.get('native_mts'):
                        os.environ.pop('ORU_RFDC_BINDING',None)
                        record=dict(record,capability=require_mts(),private_root=None)
                    else:
                        os.environ['ORU_RFDC_BINDING']=str(private.resolve())
                        record=dict(record,capability=require_mts(),private_root=str(private.resolve()))
                else:record=prepare_spi(Path(release)/'clock_profile.json')
                write_json(state/(name+'-preparation.json'),record)
                result[name]=record
        except BaseException as error:
            write_json(state/(name+'-preparation.json'),dict(status='REFUSED',error_type=type(error).__name__,error=str(error)))
            raise
    return result
