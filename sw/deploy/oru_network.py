#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""The exclusive Linux optical DMA owner, derived from the loaded HWH."""
from pathlib import Path
import platform
import subprocess
import json
import os
import signal
import select
import sys
import tempfile



OVERLAY_NAME = "siderix-oru-network"
CLOCKMATRIX_I2C_OVERLAY_NAME = "siderix-oru-clockmatrix-i2c"


def host_mtu(hardware):
    # The capture queue's payload bound, from the hardware description.
    return min(9600, hardware["network"]["host_payload"])


def dma_memory_range(overlay, dma_name):
    """Reachable DDR is narrower than the DMA IP's AXI address bus.

    All three masters must expose the same single identity-mapped memory
    aperture. Linux dma-ranges then constrains allocation and streaming maps
    (including SWIOTLB for skb storage in high DDR).
    """
    import xml.etree.ElementTree as ET
    root = ET.parse(Path(overlay.bitfile_name).with_suffix('.hwh'))
    modules = root.findall("MODULES/MODULE[@INSTANCE='%s']" % dma_name)
    if len(modules) != 1:
        raise RuntimeError('HWH must identify one DMA module')
    module = modules[0]
    if module.get('MODTYPE') != 'axi_dma':
        raise RuntimeError('HWH DMA module type mismatch')
    intervals = []
    for master in ('M_AXI_SG','M_AXI_MM2S','M_AXI_S2MM'):
        ranges = module.findall("MEMORYMAP/MEMRANGE[@MASTERBUSINTERFACE='%s']" % master)
        if len(ranges) != 1 or ranges[0].get('MEMTYPE') != 'MEMORY':
            raise RuntimeError('DMA requires one DDR aperture per initiator')
        r = ranges[0]
        begin, end = int(r.get('BASEVALUE'),16), int(r.get('HIGHVALUE'),16)
        if begin != 0 or end < begin or (end + 1) & end:
            raise RuntimeError('DMA DDR aperture must be zero-based power-of-two')
        intervals.append((begin,end))
    if len(set(intervals)) != 1:
        raise RuntimeError('DMA masters have different DDR apertures')
    begin, end = intervals[0]
    return begin, end - begin + 1


def device_tree(overlay, hardware, deployment, bus_path='/amba_pl@0'):
    from radio_time import ps_interrupt, ps_interrupt_routes
    network = hardware["network"]
    dma_name, transport, phc_name = network["dma"], network["transport"], network["phc"]
    dma, csr, phc = (hardware["blocks"][name] for name in (dma_name, transport, phc_name))
    # The release and loaded metadata describe the same immutable handoff.
    for name, block in ((dma_name, dma), (transport, csr), (phc_name, phc)):
        assert overlay.ip_dict[name]["phys_addr"] == block["address"]
        assert overlay.ip_dict[name]["addr_range"] == block["size"]
    dma_base, dma_size = dma_memory_range(overlay, dma_name)
    routes = ps_interrupt_routes(overlay)
    tx_irq = ps_interrupt(overlay, *network["tx_irq"].split("/"), routes=routes)
    rx_irq = ps_interrupt(overlay, *network["rx_irq"].split("/"), routes=routes)
    assert tx_irq != rx_irq
    irq_cell, irq_pin = network["phc_irq_source"].split("/")
    phc_irq = ps_interrupt(overlay, irq_cell, irq_pin, routes=routes)
    route = routes[f"{irq_cell}/{irq_pin}"]
    assert route["index"] == network["phc_irq"]
    # The loaded parser resolves the concat's inputs to PS GIC interrupts.
    assert any(pin.startswith(network["phc_irq_concat"] + "/In") and
               interrupt["raw_irq"] == route["raw_irq"]
               for pin, interrupt in routes.items())
    assert network["reg_names"] == ["eth", "phc"]
    assert network["interrupt_names"] == ["phc"]
    interface = deployment["network_interface"]
    assert 0 < len(interface) < 16 and all(c.isalnum() or c in "_-" for c in interface)
    mac = " ".join(deployment["port_mac"].split(":"))
    assert bus_path in ('/amba_pl@0', '/axi')
    return f'''/dts-v1/;
/plugin/;
/ {{
    fragment@0 {{
        target-path = "{bus_path}";
        __overlay__ {{
            #address-cells = <2>;
            #size-cells = <2>;
            // This is the HWH's configured native output, not a second oscillator.
            oru_network_clock: oru-network-clock {{
                compatible = "fixed-clock";
                #clock-cells = <0>;
                clock-frequency = <{network["clock_hz"]}>;
            }};
            oru_network_dma: dma@{dma["address"]:x} {{
                compatible = "xlnx,axi-dma-1.00.a";
                reg = <0 {dma["address"]:#x} 0 {dma["size"]:#x}>;
                #dma-cells = <1>;
                #address-cells = <2>;
                #size-cells = <2>;
                // HWH-reachable DDR, distinct from the IP's address-bus width.
                // Cap xlnx,addrwidth at 33 for PYNQ 4.0.0 / Linux 6.12 xilinx-vdma
                // high-DDR DMA compatibility (avoids xilinx-vdma errors 40).
                dma-ranges = <{dma_base >> 32:#x} {dma_base & 0xffffffff:#x} {dma_base >> 32:#x} {dma_base & 0xffffffff:#x} {dma_size >> 32:#x} {dma_size & 0xffffffff:#x}>;
                xlnx,include-sg;
                xlnx,addrwidth = <{min(int(network["address_width"]), 33)}>;
                xlnx,sg-length-width = <{network["length_width"]}>;
                clocks = <&oru_network_clock>, <&oru_network_clock>, <&oru_network_clock>, <&oru_network_clock>;
                clock-names = "s_axi_lite_aclk", "m_axi_mm2s_aclk", "m_axi_s2mm_aclk", "m_axi_sg_aclk";
                interrupt-parent = <&gic>;
                dma-channel-mm2s {{
                    compatible = "xlnx,axi-dma-mm2s-channel";
                    interrupts = <0 {tx_irq} 4>;
                    xlnx,datawidth = <{network["tx_width"]}>;
                    xlnx,include-dre;
                }};
                dma-channel-s2mm {{
                    compatible = "xlnx,axi-dma-s2mm-channel";
                    interrupts = <0 {rx_irq} 4>;
                    xlnx,datawidth = <{network["rx_width"]}>;
                }};
            }};
            ethernet@{csr["address"]:x} {{
                compatible = "siderix,oru-ethernet-1.0";
                reg = <0 {csr["address"]:#x} 0 {csr["size"]:#x}>, <0 {phc["address"]:#x} 0 {phc["size"]:#x}>;
                reg-names = "{network["reg_names"][0]}", "{network["reg_names"][1]}";
                interrupt-parent = <&gic>;
                interrupts = <0 {phc_irq} 4>;
                interrupt-names = "{network["interrupt_names"][0]}";
                dmas = <&oru_network_dma 1>, <&oru_network_dma 0>;
                dma-names = "rx", "tx";
                local-mac-address = [{mac}];
                max-frame-mtu = <{host_mtu(hardware)}>;
                siderix,interface-name = "{interface}";
            }};
        }};
    }};
}};
'''


def clockmatrix_i2c_device_tree(overlay, hardware, address=0x5b, bus_path='/amba_pl@0'):
    """Emit a DT overlay for PL AXI IIC (`clockmatrix_i2c`) with an 8A34001 child."""
    from radio_time import ps_interrupt, ps_interrupt_routes
    i2c = hardware["clockmatrix_i2c"]
    name = i2c["block"]
    assert overlay.ip_dict[name]["phys_addr"] == i2c["address"]
    assert overlay.ip_dict[name]["addr_range"] == i2c["size"]
    assert 0 < int(address) <= 0x7f
    routes = ps_interrupt_routes(overlay)
    irq_cell, irq_pin = i2c["irq_source"].split("/")
    i2c_irq = ps_interrupt(overlay, irq_cell, irq_pin, routes=routes)
    route = routes[f"{irq_cell}/{irq_pin}"]
    assert route["index"] == i2c["irq"]
    assert any(pin.startswith(i2c["irq_concat"] + "/In") and interrupt["raw_irq"] == route["raw_irq"]
               for pin, interrupt in routes.items())
    assert bus_path in ('/amba_pl@0', '/axi')
    return f'''/dts-v1/;
/plugin/;
/ {{
    fragment@0 {{
        target-path = "{bus_path}";
        __overlay__ {{
            #address-cells = <2>;
            #size-cells = <2>;
            oru_clockmatrix_i2c_clock: oru-clockmatrix-i2c-clock {{
                compatible = "fixed-clock";
                #clock-cells = <0>;
                clock-frequency = <{i2c["clock_hz"]}>;
            }};
            i2c@{i2c["address"]:x} {{
                compatible = "xlnx,xps-iic-2.00.a";
                reg = <0 {i2c["address"]:#x} 0 {i2c["size"]:#x}>;
                #address-cells = <1>;
                #size-cells = <0>;
                clock-frequency = <100000>;
                clocks = <&oru_clockmatrix_i2c_clock>;
                clock-names = "s_axi_aclk";
                interrupt-parent = <&gic>;
                interrupts = <0 {i2c_irq} 4>;
                clockmatrix@{address:x} {{
                    compatible = "idt,8a34001";
                    reg = <{address:#x}>;
                }};
            }};
        }};
    }};
}};
'''


def discover_pl_i2c_bus(address, sysfs=Path("/sys"), timeout_s=5.0):
    """Discover the Linux `/dev/i2c-<N>` bus number created for `xps-iic` at `address`."""
    import re
    import time
    devices = Path(sysfs) / "bus/platform/devices"
    pattern = f"{address:08x}"
    deadline = time.monotonic() + timeout_s
    while True:
        if devices.is_dir():
            for entry in sorted(devices.iterdir()):
                if pattern not in entry.name.lower():
                    continue
                for child in sorted(entry.glob("i2c-*")):
                    m = re.fullmatch(r"i2c-(\d+)", child.name)
                    if m:
                        return int(m[1])
        if time.monotonic() >= deadline:
            raise TimeoutError(f"PL AXI IIC bus at {address:#x} did not register under {devices}")
        time.sleep(0.05)


def start_clockmatrix_i2c(overlay, runtime_dir, hardware, address=0x5b,
                          configfs="/sys/kernel/config/device-tree/overlays",
                          sysfs=Path("/sys"), timeout_s=5.0):
    """Install the PL AXI IIC DT overlay and return the discovered Linux I2C bus number."""
    runtime_dir = Path(runtime_dir)
    dts = runtime_dir / "oru-clockmatrix-i2c.dts"
    dtbo = runtime_dir / "oru-clockmatrix-i2c.dtbo"
    dts.write_text(clockmatrix_i2c_device_tree(overlay, hardware, address, platform_bus()))
    subprocess.run(["dtc", "-@", "-I", "dts", "-O", "dtb", "-o", str(dtbo), str(dts)], check=True)
    # i2c_xiic may be built into the kernel or loaded as a module.
    subprocess.run(["modprobe", "i2c_xiic"], check=False)
    destination = Path(configfs) / CLOCKMATRIX_I2C_OVERLAY_NAME
    installed = False
    try:
        destination.mkdir()
        installed = True
        (destination / "dtbo").write_bytes(dtbo.read_bytes())
        bus = discover_pl_i2c_bus(hardware["clockmatrix_i2c"]["address"], sysfs=sysfs, timeout_s=timeout_s)
        return bus, dts, dtbo
    except BaseException:
        if installed and destination.exists():
            destination.rmdir()
        raise


def stop_clockmatrix_i2c(configfs="/sys/kernel/config/device-tree/overlays"):
    destination = Path(configfs) / CLOCKMATRIX_I2C_OVERLAY_NAME
    if destination.exists():
        destination.rmdir()


def stop_for_reprogram(configfs="/sys/kernel/config/device-tree/overlays"):
    """Only bitstream replacement removes the netdev; radio stop does not."""
    destination = Path(configfs) / OVERLAY_NAME
    # Unregister the client first: ndo_stop requests RX/TX termination; remove
    # releases channels while the DMA supplier and old fabric clocks still exist.
    # A busy module must abort before DT removal or subsequent reprogramming.
    if Path("/sys/module/siderix_oru_net").exists():
        subprocess.run(["rmmod", "siderix_oru_net"], check=True)
    if destination.exists():
        destination.rmdir()
    stop_clockmatrix_i2c(configfs)


def check_kernel(manifest):
    required = manifest["network"]["kernel_release"]
    if platform.release() != required:
        raise RuntimeError(f"optical module requires kernel {required}, running {platform.release()}")


def platform_bus(base=Path('/sys/firmware/devicetree/base')):
    for name in ('amba_pl@0', 'axi'):
        node = base / name
        if not node.exists(): continue
        if (b'simple-bus' in (node/'compatible').read_bytes().split(b'\0')
                and all(int.from_bytes((node/key).read_bytes(),'big') == 2
                        for key in ('#address-cells', '#size-cells'))
                and (node/'ranges').read_bytes() == b''):
            return '/' + name
    raise RuntimeError('No supported identity-mapped 64-bit platform bus')


def release_unused_fabric_uio(overlay, hardware, runtime_dir, *, ptp_pcs_latency=None):
    """Transfer the SD image's PL IRQ placeholder only when no user owns it."""
    from radio_time import ps_interrupt, ps_interrupt_routes
    driver = Path('/sys/bus/platform/drivers/uio_pdrv_genirq')
    device = driver/'a0000000.fabric'
    if not device.exists(): return None
    node = device/'of_node'
    assert b'generic-uio' in (node/'compatible').read_bytes().split(b'\0')
    raw = (node/'interrupts').read_bytes()
    cells = [int.from_bytes(raw[i:i+4], 'big') for i in range(0,len(raw),4)]
    routes = ps_interrupt_routes(overlay)
    tx_irq=ps_interrupt(overlay,*hardware['network']['tx_irq'].split('/'),routes=routes)
    if cells != [0,tx_irq,4]:
        raise RuntimeError('Generic fabric UIO interrupt does not match this overlay')
    devices = sorted((device/'uio').glob('uio*'))
    assert devices, 'Fabric UIO has no device node'
    for item in devices:
        check = subprocess.run(['fuser',str(Path('/dev')/item.name)],capture_output=True,text=True)
        if check.returncode != 1 or check.stdout or check.stderr:
            raise RuntimeError('Fabric UIO is in use or ownership check failed: '+check.stdout+check.stderr)
    receipt = {'device':device.name,'driver':str(driver),'interrupt_cells':cells,
               'uio_nodes':[item.name for item in devices],'action':'unbind unused PL placeholder'}
    if ptp_pcs_latency is not None:receipt['ptp_pcs_latency']=ptp_pcs_latency
    (runtime_dir/'uio-ownership.json').write_text(json.dumps(receipt,indent=2)+'\n')
    (driver/'unbind').write_text(device.name)
    return driver,device.name


def start(release, overlay, runtime_dir, hardware, deployment,
          configfs="/sys/kernel/config/device-tree/overlays", module_parameters=(), ptp_pcs_latency=None, before_up=None):
    release, runtime_dir = Path(release), Path(runtime_dir)
    dts, dtbo = runtime_dir / "oru-network.dts", runtime_dir / "oru-network.dtbo"
    dts.write_text(device_tree(overlay, hardware, deployment, platform_bus()))
    subprocess.run(["dtc", "-@", "-I", "dts", "-O", "dtb", "-o", str(dtbo), str(dts)], check=True)
    subprocess.run(["modprobe", "xilinx_dma"], check=True)
    subprocess.run(["insmod", str(release / "network/siderix_oru_net.ko"), *module_parameters], check=True)
    destination = Path(configfs) / OVERLAY_NAME
    installed = False
    released_uio = None
    placement = None
    try:
        metadata = {} if ptp_pcs_latency is None else dict(ptp_pcs_latency=ptp_pcs_latency)
        released_uio = release_unused_fabric_uio(overlay, hardware, runtime_dir, **metadata)
        destination.mkdir()
        installed = True
        (destination / "dtbo").write_bytes(dtbo.read_bytes())
        if before_up:
            placement = before_up()  # No descriptors until netdev open below.
        subprocess.run(["ip", "link", "set", "dev", deployment["network_interface"],
                        "mtu", str(host_mtu(hardware)), "up"], check=True)
    except BaseException:
        try:
            try:
                if placement:
                    placement.close()  # IRQs must still exist during restoration.
            finally:
                if installed:
                    destination.rmdir()
        finally:
            try:
                subprocess.run(["rmmod", "siderix_oru_net"], check=True)
            finally:
                if released_uio:
                    driver, name = released_uio
                    (driver/'bind').write_text(name)
        raise
    # The network stays bound when radio is disabled or the daemon exits.
    return dts, dtbo


def cpu_list(text):
    result = set()
    for item in text.strip().split(","):
        ends = [int(value) for value in item.split("-")]
        result.update(range(ends[0], ends[-1] + 1))
    return result


def _irq_receipt(path, document):
    # Atomic replacement leaves the watchdog a complete restore plan on death.
    with tempfile.NamedTemporaryFile(mode="w", dir=Path(path).parent, delete=False) as stream:
        json.dump(document, stream, indent=2)
        stream.write("\n")
        name = stream.name
    os.replace(name, path)


def _restore_irqs(receipt):
    document = json.loads(Path(receipt).read_text())
    errors = []
    for entry in document["irqs"]:
        path = Path(entry["path"])
        try:
            current = path.read_text().strip()
            entry["before_restore"] = current
            # Preserve an operator's intervening change, as RtBudget does.
            if cpu_list(current) == {document["irq_cpu"]}:
                path.write_text(entry["before"] + "\n")
            entry["restored"] = path.read_text().strip()
            assert cpu_list(entry["restored"]) == cpu_list(entry["before"]), "affinity changed meanwhile"
        except (OSError, AssertionError) as error:
            entry["restore_error"] = str(error)
            errors.append(str(error))
    document["restoration"] = "failed" if errors else "restored"
    _irq_receipt(receipt, document)
    return errors


def _watch_irqs(fd, receipt, ready):
    for number in (signal.SIGINT, signal.SIGTERM, signal.SIGHUP):
        signal.signal(number, signal.SIG_IGN)
    os.sched_setscheduler(0, os.SCHED_OTHER, os.sched_param(0))
    os.write(ready, b"1")
    os.close(ready)
    # The pipe write end belongs only to the runner, never to its subprocesses.
    if not os.read(fd, 1):
        errors = _restore_irqs(receipt)
        if errors:
            print("IRQ affinity watchdog: " + "; ".join(errors), file=sys.stderr, flush=True)
    os.close(fd)


class IrqPlacement:
    """Runner-lifetime affinity only. No thread priority, RPS, or system config writes."""
    def __init__(self, receipt, hwirqs, interface, daemon_cpu, irq_cpu, keep=False,
                 proc=Path("/proc"), sysfs=Path("/sys")):
        self.receipt, self.watchdog, self.alive = Path(receipt), None, None
        assert keep or daemon_cpu != irq_cpu, "DMA/PHC IRQ CPU must differ from the busy-loop CPU"
        document = dict(daemon_cpu=daemon_cpu, irq_cpu=irq_cpu, opt_out=keep, irqs=[], rps={}, rps_flows={})
        for role, hwirq in hwirqs.items():
            matches = [entry for entry in (sysfs / "kernel/irq").iterdir()
                       if (entry / "chip_name").read_text().strip().startswith("GIC") and
                       int((entry / "hwirq").read_text()) == hwirq]
            assert len(matches) == 1, f"expected one GIC IRQ for {role}: {hwirq}"
            irq = int(matches[0].name)
            path = proc / "irq" / str(irq) / "smp_affinity_list"
            threads = []
            for task in proc.glob("[0-9]*/task/[0-9]*"):
                try:
                    if (task / "comm").read_text().strip().startswith(f"irq/{irq}-"):
                        tid = int(task.name)
                        threads.append(dict(tid=tid, policy=os.sched_getscheduler(tid),
                            priority=os.sched_getparam(tid).sched_priority,
                            affinity=sorted(os.sched_getaffinity(tid))))
                except FileNotFoundError:
                    continue  # An unrelated task exited during enumeration.
            document["irqs"].append(dict(role=role, irq=irq, hwirq=hwirq, path=str(path),
                before=path.read_text().strip(), threads=threads))
        rps = sorted((sysfs / "class/net" / interface / "queues").glob("rx-*/rps_cpus"))
        assert rps, "netdev RX queue RPS configuration is unavailable"
        for path in rps:
            mask = path.read_text().strip()
            document["rps"][str(path)] = mask
            assert keep or not (int(mask.replace(",", ""), 16) & (1 << daemon_cpu)), "RPS targets the busy-loop CPU"
            flow = path.with_name("rps_flow_cnt")
            document["rps_flows"][str(flow)] = int(flow.read_text())
            # RFS can choose a socket's CPU outside the static RPS CPU mask.
            assert keep or not document["rps_flows"][str(flow)], "RFS can target the busy-loop CPU"
        _irq_receipt(self.receipt, document)
        if keep:
            return
        read_fd, self.alive = os.pipe2(os.O_CLOEXEC)
        ready_read, ready_write = os.pipe2(os.O_CLOEXEC)
        try:
            self.watchdog = subprocess.Popen([sys.executable, str(Path(__file__).resolve()),
                "--watch-irqs", str(read_fd), str(self.receipt), str(ready_write)], pass_fds=(read_fd, ready_write),
                stdin=subprocess.DEVNULL, stdout=subprocess.DEVNULL, start_new_session=True)
            assert select.select([ready_read], [], [], 10)[0] and os.read(ready_read, 1) == b"1", "IRQ watchdog did not become ready"
        except BaseException:
            os.close(self.alive)
            self.alive = None
            if self.watchdog:
                self.watchdog.wait(timeout=10)
            raise
        finally:
            for fd in (read_fd, ready_read, ready_write):
                os.close(fd)
        try:
            for entry in document["irqs"]:
                path = Path(entry["path"])
                path.write_text(str(irq_cpu) + "\n")
                entry["applied"] = path.read_text().strip()
                entry["effective"] = path.with_name("effective_affinity_list").read_text().strip()
                assert cpu_list(entry["applied"]) == cpu_list(entry["effective"]) == {irq_cpu}, "IRQ placement was not obtained"
            document["restoration"] = "pending"
            _irq_receipt(self.receipt, document)
        except BaseException:
            self.close()
            raise

    def close(self):
        if self.alive is None:
            return
        errors = _restore_irqs(self.receipt)
        if not errors:
            os.write(self.alive, b"1")
        os.close(self.alive)
        self.alive = None
        self.watchdog.wait(timeout=10)
        assert not errors, "IRQ affinity restoration failed: " + "; ".join(errors)


if __name__ == "__main__":
    assert len(sys.argv) == 5 and sys.argv[1] == "--watch-irqs"
    _watch_irqs(int(sys.argv[2]), sys.argv[3], int(sys.argv[4]))
