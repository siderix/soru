# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Arm PHC-driven hardware radio time; software never estimates a second.

AXI GPIO exposes one arm sequence and atomic GPS seconds/cycles/status.
The S-plane owns PHC synchronization and must establish it before arming.
"""
import time
from pathlib import Path


class RadioTimebase:
    def __init__(self, command, clock, clock_hz):
        assert 0 < clock_hz <= 1 << 28
        self.command, self.clock, self.clock_hz = command, clock, clock_hz

    @classmethod
    def from_overlay(cls, overlay, clock_hz, prefix="radio"):
        """Bind GPIO names from the exact bitstream's HWH."""
        names = [f"{prefix}_time_{part}" for part in ("command", "clock")]
        missing = [name for name in names if name not in overlay.ip_dict]
        if missing:
            raise RuntimeError(f"HWH lacks radio time GPIOs: {', '.join(missing)}")
        return cls(*(getattr(overlay, name) for name in names), clock_hz)

    def snapshot(self):
        # Keep the native read-retry rule shared with FabricRadioClock.
        for _ in range(4):
            seconds = self.clock.read(0)
            word = self.clock.read(8)
            if seconds == self.clock.read(0):
                return seconds, word >> 4, word & 15
        raise RuntimeError("radio second changed during every MMIO snapshot")

    def synchronize(self, timeout=120):
        """Wait for rate lock, arm once, then await the next PHC second latch."""
        deadline = time.monotonic() + timeout
        armed = False
        while True:
            snapshot = self.snapshot()
            status = snapshot[2]
            if status & 1:
                return snapshot
            if armed and status & 8:
                raise RuntimeError("fabric rejected the radio epoch arm")
            if not armed and status & 2:
                self.command.write(0, (self.command.read(0) + 1) & 0xffffffff)
                armed = True
            if time.monotonic() >= deadline:
                raise RuntimeError("PHC second did not establish valid radio time before timeout")
            time.sleep(0.01)


def ps_interrupt_routes(overlay):
    """Use the full pin map, including non-addressable interrupt CDC cells."""
    if overlay.interrupt_pins:
        if not any(name.endswith("/dout") for name in overlay.interrupt_pins):
            return overlay.interrupt_pins
        return expand_zero_extended_interrupts(overlay.interrupt_pins,
            Path(overlay.bitfile_name).with_suffix(".hwh"))
    # PYNQ 3.0's metadata frontend can omit these CDC interrupt nets. Its
    # installed HWH parser still resolves their actual concat/GIC routing.
    from pynq.pl_server.hwh_parser import HWH
    parsed = HWH(hwh_name=str(Path(overlay.bitfile_name).with_suffix('.hwh')))
    for name, block in overlay.ip_dict.items():
        if 'phys_addr' in block:
            match = parsed.ip_dict.get(name, {})
            if any(match.get(key) != block[key] for key in ('phys_addr', 'addr_range')):
                raise RuntimeError(f'HWH address metadata disagrees for {name}')
    if not parsed.interrupt_pins:
        raise RuntimeError('HWH contains no resolved PS interrupt routes')
    return expand_zero_extended_interrupts(parsed.interrupt_pins,
        Path(overlay.bitfile_name).with_suffix(".hwh"))


def expand_zero_extended_interrupts(routes, hwh):
    """Resolve the authored zero-extension between xlconcat and the PS IRQ bus.

    PYNQ resolves the PS GIC base but treats module_ref cells as opaque.
    The package's siderix_zero_extend_* cells preserve the low input bits;
    follow only that structural form and validate every width and connection.
    """
    import xml.etree.ElementTree as ET
    if not any(name.endswith('/dout') for name in routes):
        return routes
    modules = {m.get('INSTANCE'): m for m in ET.parse(hwh).find('MODULES')}
    result = dict(routes)
    def port(module, name):
        matches = module.findall("PORTS/PORT[@NAME='%s']" % name)
        if len(matches) != 1:
            raise RuntimeError('Ambiguous interrupt port ' + name)
        return matches[0]
    def width(p):
        if int(p.get('RIGHT', '0')) != 0:
            raise RuntimeError('Interrupt vector must start at bit zero')
        return int(p.get('LEFT', '0')) + 1
    def parameter(module, name):
        matches = module.findall("PARAMETERS/PARAMETER[@NAME='%s']" % name)
        if len(matches) != 1:
            raise RuntimeError('Missing interrupt parameter ' + name)
        return int(matches[0].get('VALUE'))
    def driver(p):
        connections = p.findall('CONNECTIONS/CONNECTION')
        outputs = [(c.get('INSTANCE'), c.get('PORT')) for c in connections
                   if c.get('INSTANCE') in modules and
                   port(modules[c.get('INSTANCE')], c.get('PORT')).get('DIR') == 'O']
        if len(outputs) != 1:
            raise RuntimeError('Interrupt net must have exactly one driver')
        return outputs[0]
    def add(name, base, offset):
        route = dict(controller='', index=int(base['index']) + offset,
                     raw_irq=int(base['raw_irq']) + offset, fullpath=name)
        previous = result.get(name)
        if previous and any(previous.get(k) != route[k] for k in ('controller','index','raw_irq')):
            raise RuntimeError('Conflicting interrupt route for ' + name)
        result[name] = route
    for name, module in modules.items():
        if not module.get('MODTYPE', '').startswith('siderix_zero_extend_'):
            continue
        base = routes.get(name + '/dout')
        if base is None:
            continue
        inp, out = port(module, 'din'), port(module, 'dout')
        in_bits, out_bits = width(inp), width(out)
        if not (0 < in_bits <= out_bits and
                in_bits == parameter(module, 'IN_BITS') and
                out_bits == parameter(module, 'OUT_BITS')):
            raise RuntimeError('Invalid interrupt zero-extension widths')
        # Require the pad output to be the direct PS bus already resolved by PYNQ.
        sinks = [(c.get('INSTANCE'), c.get('PORT')) for c in out.findall('CONNECTIONS/CONNECTION')]
        if len(sinks) != 1:
            raise RuntimeError('Interrupt pad must terminate directly at the PS')
        ps_name, ps_pin = sinks[0]
        ps = modules[ps_name]
        ps_route = routes.get(ps_name + '/' + ps_pin)
        if (ps.get('MODTYPE') != 'zynq_ultra_ps_e' or ps_pin not in ('pl_ps_irq0','pl_ps_irq1')
                or width(port(ps, ps_pin)) != out_bits or base.get('controller')
                or not ps_route or any(ps_route.get(k) != base.get(k)
                    for k in ('controller','index','raw_irq'))):
            raise RuntimeError('Interrupt pad disagrees with resolved PS routing')
        concat_name, concat_pin = driver(inp)
        concat = modules[concat_name]
        if concat.get('MODTYPE') != 'xlconcat' or concat_pin != 'dout' or width(port(concat,'dout')) != in_bits:
            raise RuntimeError('Interrupt pad must follow a matching xlconcat')
        offset = 0
        for index in range(parameter(concat,'NUM_PORTS')):
            pin = 'In' + str(index)
            p = port(concat, pin)
            source_name, source_pin = driver(p)
            if width(p) != 1 or width(port(modules[source_name],source_pin)) != 1:
                raise RuntimeError('Only scalar interrupt concat inputs are supported')
            add(concat_name + '/' + pin, base, offset)
            add(source_name + '/' + source_pin, base, offset)
            offset += 1
        if offset != in_bits:
            raise RuntimeError('Interrupt concat width mismatch')
    return result


def ps_interrupt(overlay, name, pin, routes=None):
    """The loaded HWH parser owns GIC routing; share it across system devices."""
    try:
        # CDC cells have no AXI address and are absent from ip_dict. The
        # complete HWH interrupt map includes their PS-facing output pins.
        interrupt = (ps_interrupt_routes(overlay) if routes is None else routes)[f"{name}/{pin}"]
    except KeyError as error:
        raise RuntimeError(f"HWH lacks interrupt metadata for {name}/{pin}") from error
    if interrupt.get("controller"):
        raise RuntimeError(f"{name}/{pin} must terminate at a PS interrupt, not an AXI INTC")
    raw_irq = int(interrupt["raw_irq"])
    if raw_irq < 32:
        raise RuntimeError(f"invalid GIC interrupt {raw_irq}")
    return raw_irq - 32
