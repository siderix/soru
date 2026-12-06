#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Offline boundary tests; no fake netdev or claim of board DMA qualification."""
import json
from pathlib import Path
import sys
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest.mock import patch

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(HERE), str(HERE / "host_radio")]
import oru_network

RU = HERE.parent / "ru"
HARDWARE = json.loads((RU / "test/oru_hardware.json").read_text())
CARRIER = json.loads((RU / "ru_config.json").read_text())
DEPLOYMENT = json.loads((RU / "ru_deployment.json").read_text())


def overlay():
    blocks, network = HARDWARE["blocks"], HARDWARE["network"]
    ip_dict = {name: {"phys_addr": blocks[name]["address"], "addr_range": blocks[name]["size"],
                     "interrupts": {}}
               for name in (network["dma"], network["transport"], network["phc"])}
    for key, raw in (("tx_irq", 123), ("rx_irq", 124), ("phc_irq_source", 125)):
        name, pin = network[key].split("/")
        ip_dict[name] = {"interrupts": {pin: {"controller": "", "raw_irq": raw, "index": network["phc_irq"]}}}
    name, pin = network["phc_irq_source"].split("/")
    route = ip_dict[name]["interrupts"][pin]
    pins={f'{name}/{pin}':value for name,block in ip_dict.items()
          for pin,value in block.get('interrupts',{}).items()}
    pins[f'{network["phc_irq_concat"]}/In{network["phc_irq"]}']=route
    # Supply the loaded DMA's HWH memory map, not an inferred AXI-width limit.
    import xml.etree.ElementTree as ET
    temporary=TemporaryDirectory()
    bit=Path(temporary.name)/'radio.bit'
    root=ET.Element('EDKSYSTEM');modules=ET.SubElement(root,'MODULES')
    dma=ET.SubElement(modules,'MODULE',INSTANCE=network['dma'],MODTYPE='axi_dma')
    memory=ET.SubElement(dma,'MEMORYMAP')
    for master in ('M_AXI_SG','M_AXI_MM2S','M_AXI_S2MM'):
        ET.SubElement(memory,'MEMRANGE',MASTERBUSINTERFACE=master,MEMTYPE='MEMORY',BASEVALUE='0x0',HIGHVALUE='0x7fffffff')
    ET.ElementTree(root).write(bit.with_suffix('.hwh'))
    return SimpleNamespace(ip_dict=ip_dict,interrupt_pins=pins,bitfile_name=str(bit),_hwh=temporary)



def test_dt_uses_loaded_interrupts_and_canonical_host_capacity():
    hardware = json.loads(json.dumps(HARDWARE))
    assert oru_network.host_mtu(hardware) == 9198
    hardware["network"]["host_payload"] = 8154
    assert oru_network.host_mtu(hardware) == 8154
    hardware["network"]["host_payload"] = 32730
    assert oru_network.host_mtu(hardware) == 9600
    source = overlay()
    dts = oru_network.device_tree(source, HARDWARE, DEPLOYMENT)
    assert "interrupts = <0 91 4>" in dts and "interrupts = <0 92 4>" in dts
    netdev = dts.split("ethernet@", 1)[1].split("};", 1)[0]
    assert netdev.count("interrupts =") == 1 and "interrupts = <0 93 4>;" in netdev
    assert 'interrupt-names = "phc";' in netdev and 'interrupt-parent = <&gic>;' in netdev
    assert 'reg-names = "eth", "phc"' in dts
    phc = HARDWARE["blocks"][HARDWARE["network"]["phc"]]
    assert f'<0 {phc["address"]:#x} 0 {phc["size"]:#x}>' in dts
    assert 'dma-names = "rx", "tx"' in dts and "xlnx,include-sg" in dts
    tx_cell, tx_pin = HARDWARE["network"]["tx_irq"].split("/")
    source.ip_dict[tx_cell]["interrupts"][tx_pin]["raw_irq"] = 140
    assert "interrupts = <0 108 4>" in oru_network.device_tree(source, HARDWARE, DEPLOYMENT)
    source.ip_dict["oru_dma"]["phys_addr"] += 0x10000
    try:
        oru_network.device_tree(source, HARDWARE, DEPLOYMENT)
    except AssertionError:
        pass
    else:
        raise AssertionError("release/loaded HWH address mismatch accepted")


def test_phc_resource_and_interrupt_follow_the_loaded_handoff():
    hardware = json.loads(json.dumps(HARDWARE))
    phc_name = hardware["network"]["phc"]
    hardware["blocks"][phc_name] = {"address": 0xa0900000, "size": 0x20000}
    hardware["network"]["phc_irq"] = 0
    hardware["network"]["phc_irq_concat"] = "moved_irqs"
    source = overlay()
    source.ip_dict[phc_name].update(phys_addr=0xa0900000, addr_range=0x20000)
    irq_cell, irq_pin = hardware["network"]["phc_irq_source"].split("/")
    route = source.ip_dict[irq_cell]["interrupts"][irq_pin]
    route.update(raw_irq=140, index=0)
    source.interrupt_pins = {k:v for k,v in source.interrupt_pins.items() if not k.startswith("radio_irqs/")}
    source.interrupt_pins["moved_irqs/In0"]=route
    dts = oru_network.device_tree(source, hardware, DEPLOYMENT)
    assert '<0 0xa0900000 0 0x20000>' in dts
    netdev = dts.split("ethernet@", 1)[1].split("};", 1)[0]
    assert "interrupts = <0 108 4>;" in netdev
    for change in ("address", "irq_index", "concat", "interrupt_names", "controller", "missing_irq"):
        invalid = json.loads(json.dumps(hardware))
        if change == "address":
            invalid["blocks"][phc_name]["address"] += 0x10000
        elif change == "irq_index":
            invalid["network"]["phc_irq"] += 1
        elif change == "concat":
            invalid["network"]["phc_irq_concat"] = "wrong_irqs"
        elif change == "interrupt_names":
            invalid["network"]["interrupt_names"] = ["eth", "phc"]
        elif change == "controller":
            route["controller"] = "axi_intc"
        else:
            source.ip_dict[irq_cell]["interrupts"].clear()
            source.interrupt_pins.pop(f"{irq_cell}/{irq_pin}")
        try:
            oru_network.device_tree(source, invalid, DEPLOYMENT)
        except (AssertionError, RuntimeError):
            pass
        else:
            raise AssertionError(f"invalid PHC {change} accepted")
        route["controller"] = ""


def test_reprogram_unbinds_client_before_dma_supplier_and_is_idempotent():
    for client, supplier in ((True,True),(True,False),(False,True),(False,False)):
        with TemporaryDirectory() as directory:
            root=Path(directory);module=root/'module';destination=root/oru_network.OVERLAY_NAME
            if client:module.mkdir()
            if supplier:destination.mkdir()
            def path(value):return module if str(value)=='/sys/module/siderix_oru_net' else Path(value)
            def unload(command,**kwargs):
                assert command==['rmmod','siderix_oru_net'] and kwargs['check']
                assert destination.exists()==supplier, 'supplier removed before client stop/unbind'
                module.rmdir()  # Stand in for successful synchronous client removal.
            with patch('oru_network.Path',side_effect=path), \
                    patch('oru_network.subprocess.run',side_effect=unload) as run:
                oru_network.stop_for_reprogram(root)
                oru_network.stop_for_reprogram(root)
                assert run.call_count==int(client)
            assert not module.exists() and not destination.exists()


def test_reprogram_failure_preserves_supplier_and_propagates_before_download():
    import subprocess
    for busy in (True,False):
        with TemporaryDirectory() as directory:
            root=Path(directory);module=root/'module';module.mkdir()
            destination=root/oru_network.OVERLAY_NAME;destination.mkdir()
            if not busy:(destination/'keep').write_text('stand in for DT removal failure')
            def path(value):return module if str(value)=='/sys/module/siderix_oru_net' else Path(value)
            def unload(command,**kwargs):
                assert destination.is_dir()
                if busy:raise subprocess.CalledProcessError(1,command)
                module.rmdir()
            with patch('oru_network.Path',side_effect=path), \
                    patch('oru_network.subprocess.run',side_effect=unload):
                try:oru_network.stop_for_reprogram(root)
                except (subprocess.CalledProcessError,OSError):pass
                else:raise AssertionError('teardown failure ignored; reprogramming could continue')
            assert destination.is_dir() and module.exists()==busy


def test_kernel_release_is_checked_before_any_board_start():
    with patch("oru_network.platform.release", return_value="6.6.0-actual"):
        oru_network.check_kernel({"network": {"kernel_release": "6.6.0-actual"}})
        try:
            oru_network.check_kernel({"network": {"kernel_release": "6.6.0-other"}})
        except RuntimeError as error:
            assert "requires kernel" in str(error)
        else:
            raise AssertionError("nonmatching kernel module accepted")


def test_network_setup_installs_one_owner_then_enables_named_interface():
    with TemporaryDirectory() as directory:
        base = Path(directory)
        release, runtime, configfs = (base / name for name in ("release", "runtime", "configfs"))
        for path in (release, runtime, configfs):
            path.mkdir()
        (release / "carrier.json").write_text(json.dumps(CARRIER))
        commands = []
        def run(command, **kwargs):
            commands.append(command)
            if command[0] == "dtc":
                Path(command[command.index("-o") + 1]).write_bytes(b"stand-in compiled DT")
        def before_up():
            assert [command[0] for command in commands] == ["dtc", "modprobe", "insmod"]
            assert (configfs / oru_network.OVERLAY_NAME / "dtbo").is_file()
            commands.append(["placement"])
        with patch("oru_network.subprocess.run", side_effect=run), \
                patch("oru_network.platform_bus",return_value="/axi"), \
                patch("oru_network.release_unused_fabric_uio",return_value=None):
            oru_network.start(release, overlay(), runtime, HARDWARE, DEPLOYMENT, configfs,
                module_parameters=("clockmatrix_bus=10", "clockmatrix_dpll=1"), before_up=before_up)
        assert [command[0] for command in commands] == ["dtc", "modprobe", "insmod", "placement", "ip"]
        assert commands[2][-2:] == ["clockmatrix_bus=10", "clockmatrix_dpll=1"]
        assert commands[-1][3:5] == ["dev", DEPLOYMENT["network_interface"]]
        assert (configfs / oru_network.OVERLAY_NAME / "dtbo").is_file()
        assert not (runtime / "oru_runtime.json").exists()


def test_failed_overlay_creation_unloads_driver_without_removing_existing_owner():
    with TemporaryDirectory() as directory:
        base = Path(directory)
        release, runtime, configfs = (base / name for name in ("release", "runtime", "configfs"))
        for path in (release, runtime, configfs):
            path.mkdir()
        (release / "carrier.json").write_text(json.dumps(CARRIER))
        existing = configfs / oru_network.OVERLAY_NAME
        existing.mkdir()
        commands = []
        def run(command, **kwargs):
            commands.append(command)
            if command[0] == "dtc":
                Path(command[command.index("-o") + 1]).write_bytes(b"DT")
        with patch("oru_network.subprocess.run", side_effect=run), \
                patch("oru_network.platform_bus",return_value="/axi"), \
                patch("oru_network.release_unused_fabric_uio",return_value=None):
            try:
                oru_network.start(release, overlay(), runtime, HARDWARE, DEPLOYMENT, configfs)
            except FileExistsError:
                pass
            else:
                raise AssertionError("existing owner was replaced")
        assert existing.is_dir()
        assert commands[-1] == ["rmmod", "siderix_oru_net"]


def test_platform_bus_requires_identity_mapped_64bit_cells():
    with TemporaryDirectory() as directory:
        base=Path(directory);node=base/'axi';node.mkdir()
        (node/'compatible').write_bytes(b'simple-bus\0')
        for key in ('#address-cells','#size-cells'):(node/key).write_bytes((2).to_bytes(4,'big'))
        (node/'ranges').write_bytes(b'')
        assert oru_network.platform_bus(base)=='/axi'
        (node/'ranges').write_bytes(bytes(16))
        try:oru_network.platform_bus(base)
        except RuntimeError:pass
        else:raise AssertionError('Non-identity bus accepted')


def test_uio_release_requires_exact_tx_irq_and_no_users():
    from subprocess import CompletedProcess
    with TemporaryDirectory() as directory:
        root=Path(directory);driver=root/'driver';device=driver/'a0000000.fabric'
        node=device/'of_node';node.mkdir(parents=True);(device/'uio/uio0').mkdir(parents=True)
        (node/'compatible').write_bytes(b'generic-uio\0')
        (driver/'unbind').write_text('')
        def path(value):return driver if str(value)=='/sys/bus/platform/drivers/uio_pdrv_genirq' else Path(value)
        for irq,flags,rc,err,passes in ((91,4,1,'',True),(92,4,1,'',False),(91,1,1,'',False),
                                      (91,4,0,'',False),(91,4,1,'denied',False)):
            (node/'interrupts').write_bytes(b''.join(x.to_bytes(4,'big') for x in (0,irq,flags)))
            (driver/'unbind').write_text('')
            with patch('oru_network.Path',side_effect=path), \
                    patch('oru_network.subprocess.run',return_value=CompletedProcess([],rc,'',err)):
                qualification=dict(message='PTP PCS latency (off): owner-accepted, not separately calibrated; correction 0 ns',commissioned=False)
                try:released=oru_network.release_unused_fabric_uio(overlay(),HARDWARE,root,ptp_pcs_latency=qualification)
                except RuntimeError:
                    assert not passes
                    assert (driver/'unbind').read_text()==''
                else:
                    assert passes and released==(driver,'a0000000.fabric')
                    assert (driver/'unbind').read_text()=='a0000000.fabric'
                    assert json.loads((root/'uio-ownership.json').read_text())['ptp_pcs_latency']==qualification


def test_failed_start_restores_released_uio_even_if_module_cleanup_fails():
    import subprocess
    with TemporaryDirectory() as directory:
        root=Path(directory);driver=root/'driver';driver.mkdir();(driver/'bind').write_text('')
        release=root/'release';release.mkdir();runtime=root/'runtime';runtime.mkdir();configfs=root/'configfs';configfs.mkdir()
        def run(command,**kwargs):
            if command[0]=='dtc':Path(command[command.index('-o')+1]).write_bytes(b'DT')
            if command[0] in ('ip','rmmod'):raise subprocess.CalledProcessError(1,command)
        with patch('oru_network.platform_bus',return_value='/axi'), \
                patch('oru_network.release_unused_fabric_uio',return_value=(driver,'a0000000.fabric')), \
                patch('oru_network.subprocess.run',side_effect=run):
            try:oru_network.start(release,overlay(),runtime,HARDWARE,DEPLOYMENT,configfs)
            except subprocess.CalledProcessError:pass
            else:raise AssertionError('Startup failure ignored')
        assert (driver/'bind').read_text()=='a0000000.fabric'


def main():
    tests = [v for k, v in sorted(globals().items()) if k.startswith("test_")]
    for test in tests:
        test()
        print(f"ok {test.__name__}")
    print(f"OK: {len(tests)} optical setup boundary checks")


if __name__ == "__main__":
    main()


def test_failed_interface_up_restores_affinity_before_removing_irqs():
    with TemporaryDirectory() as directory:
        base = Path(directory)
        release, runtime, configfs = (base / name for name in ("release", "runtime", "configfs"))
        for path in (release, runtime, configfs):
            path.mkdir()
        commands = []
        destination = configfs / oru_network.OVERLAY_NAME
        def restore():
            assert destination.exists(), "IRQ owner was removed before restoration"
            commands.append("restore")
            (destination / 'dtbo').unlink()  # Fake configfs has ordinary files.
        def run(command, **kwargs):
            commands.append(command[0])
            if command[0] == 'dtc':
                Path(command[command.index('-o') + 1]).write_bytes(b'DT')
            if command[0] == 'ip':
                raise RuntimeError('interface up failed')
        with patch('oru_network.subprocess.run', side_effect=run), \
             patch('oru_network.platform_bus', return_value='/axi'), \
             patch('oru_network.release_unused_fabric_uio', return_value=None):
            try:
                oru_network.start(release, overlay(), runtime, HARDWARE, DEPLOYMENT, configfs,
                                  before_up=lambda: SimpleNamespace(close=restore))
            except RuntimeError as error:
                assert str(error) == 'interface up failed'
            else:
                raise AssertionError('failed link activation was accepted')
        assert commands == ['dtc', 'modprobe', 'insmod', 'ip', 'restore', 'rmmod']
        assert not destination.exists()
