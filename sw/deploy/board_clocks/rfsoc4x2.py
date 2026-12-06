# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""RFSoC 4x2 LMK04828/LMX2594 clock access through PS MIO SPI0 and xrfclk."""
import hashlib
import os
from pathlib import Path
from startup_trace import step
from siderix_rfdc import LMK04828_SYSREF_INITIALIZATION

LMX_491M52_SHA256 = '0751c1ab6e48b9ddfdc8860abdd026d37a3e2aefaa8ce08d6c81d59e9cd4a13d'


def initialize_sysref(bus, chip_select, *, trace=None):
    import xrfclk.xrfclk as writer
    import spidev
    with step(trace, 'radio.lmk_sysref_initialize', bus=bus, chip_select=chip_select):
        writer._write_LMK_regs(LMK04828_SYSREF_INITIALIZATION,
                               dict(spi_device=f'/dev/spidev{bus}.{chip_select}', num_bytes=3))
        spi = spidev.SpiDev()
        try:
            spi.open(bus, chip_select)
            spi.mode, spi.max_speed_hz = 0, 1000000
            actual = {address: spi.xfer2([0x80 | (address >> 8), address & 255, 0])[2]
                      for address in (0x13c, 0x13d, 0x143, 0x144)}
        finally:
            spi.close()
        assert actual == {0x13c: 0, 0x13d: 8, 0x143: 0x11, 0x144: 0xff}, actual
    return dict(writes=[hex(word) for word in LMK04828_SYSREF_INITIALIZATION], readback=actual)


def profile_words():
    profile = (Path(__file__).resolve().parents[3] / 'deploy/clocks/rfsoc4x2' if (Path(__file__).resolve().parents[3] / 'deploy/clocks/rfsoc4x2').is_dir() else Path(__file__).parent / 'clocks') / 'LMK04828_gpsdo_10M_245M76.txt'
    words = [int(line.split()[1], 16) for line in profile.read_text().splitlines() if line.startswith('R')]
    return profile, words


def program_lmk(bus, chip_select, *, trace=None):
    assert os.environ.get('BOARD') == 'RFSoC4x2', 'this profile is only for RFSoC 4x2'
    device = f'spi{bus}.{chip_select}'
    compatible = (Path('/sys/bus/spi/devices') / device / 'of_node/compatible').read_bytes().split(b'\0')
    assert b'ti,lmk04828' in compatible, 'select the RFSoC 4x2 LMK04828 device from the Linux device tree'
    profile, words = profile_words()
    # RFSoC 4x2 wires LMK04828 directly to PS MIO SPI0 (schematic page 20);
    # STATUS_LD2 (0x16E=0x3B) drives RF_PLL_SDO when LMK_CSB is asserted. No PL SPI mux exists.
    with step(trace, 'radio.lmk_writer_import'):
        import xrfclk.xrfclk as writer
    with step(trace, 'radio.lmk_spi_write', bus=bus, chip_select=chip_select, words=len(words)):
        writer._write_LMK_regs(words, dict(spi_device=f'/dev/spidev{bus}.{chip_select}', num_bytes=3))
    sysref = initialize_sysref(bus, chip_select, trace=trace)
    return dict(profile=str(profile), frequency_source='GPSDO_10MHZ_CLKIN0',
                programmed_words_sha256=hashlib.sha256(
                    b''.join(word.to_bytes(3, 'big') for word in [*words, *LMK04828_SYSREF_INITIALIZATION])).hexdigest(),
                sysref=sysref, analog_qualification='NOT_RUN')


def program_lmx(*, trace=None):
    """Both RFSoC 4x2 LMX2594 synthesizers multiply 245.76 MHz -> 491.52 MHz (OUTA & OUTB)."""
    assert os.environ.get('BOARD') == 'RFSoC4x2'
    profile = (Path(__file__).resolve().parents[3] / 'deploy/clocks/rfsoc4x2' if (Path(__file__).resolve().parents[3] / 'deploy/clocks/rfsoc4x2').is_dir() else Path(__file__).parent / 'clocks') / 'LMX2594_491M52.txt'
    assert hashlib.sha256(profile.read_bytes()).hexdigest() == LMX_491M52_SHA256
    words = [int(line.split()[1], 16) for line in profile.read_text().splitlines() if line.startswith('R')]
    devices = sorted(p for p in Path('/sys/bus/spi/devices').glob('spi*')
                     if b'ti,lmx2594' in (p / 'of_node/compatible').read_bytes().split(b'\0'))
    assert len(devices) == 2, 'require exactly the two RFSoC 4x2 LMX2594 devices'
    with step(trace, 'radio.lmx_writer_import'):
        import xrfclk.xrfclk as writer
    for device in devices:
        node = Path('/dev') / ('spidev' + device.name[3:])
        with step(trace, 'radio.lmx_binding_check', device=device.name):
            assert node.exists() and (device / 'driver').resolve().name == 'spidev', \
                'LMX SPI must already be exposed as spidev; never unbind another owner'
        with step(trace, 'radio.lmx_spi_write', device=device.name, words=len(words)):
            writer._write_LMX_regs(words, dict(spi_device=str(node)))
    return dict(profile=str(profile), sha256=hashlib.sha256(profile.read_bytes()).hexdigest(),
                devices=[p.name for p in devices], nominal_hz=491520000, hardware_qualified=False)
