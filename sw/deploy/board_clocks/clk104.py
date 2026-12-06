# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""CLK104 access through the installed PYNQ SPI bridge and clock writer."""
import hashlib
import os
from pathlib import Path
import time
from startup_trace import step
from siderix_rfdc import LMK04828_SYSREF_INITIALIZATION


def ensure_vadj_fmc(bus=4, address=0x44, page=2, *, trace=None):
    """Enable ZCU216 VADJ_FMC (1.8 V) on IRPS5401 so HP Banks 66/67 power ClockMatrix Q3 -> CLK104."""
    def _read_vadj_mv():
        for hwmon in sorted(Path('/sys/class/hwmon').glob('hwmon*')):
            name_path = hwmon / 'name'
            if name_path.is_file() and name_path.read_text().strip() == 'ina226_vadj_fmc':
                in2 = hwmon / 'in2_input'
                if in2.is_file():
                    return int(in2.read_text().strip()), str(in2)
        return None, None

    with step(trace, 'radio.vadj_fmc_enable', bus=bus, address=hex(address), page=page):
        before_mv, sensor = _read_vadj_mv()
        enabled_now = False
        if before_mv is None or before_mv < 1700:
            from smbus2 import SMBus
            with SMBus(bus) as i2c:
                i2c.write_byte_data(address, 0x00, page)
                i2c.write_byte_data(address, 0x01, 0x80)
            enabled_now = True
            time.sleep(0.15)
        after_mv, sensor = _read_vadj_mv()
        if after_mv is not None:
            assert 1700 <= after_mv <= 1900, f'ZCU216 VADJ_FMC out of 1.8 V range after IRPS5401 enable: {after_mv} mV'
    return dict(status='PASS', bus=bus, address=hex(address), page=page, sensor=sensor,
                before_mv=before_mv, after_mv=after_mv, enabled_now=enabled_now)


def initialize_sysref(bus, chip_select, *, trace=None):
    import xrfclk.xrfclk as writer
    import spidev
    with step(trace,'radio.lmk_sysref_initialize',bus=bus,chip_select=chip_select):
        writer._write_LMK_regs(LMK04828_SYSREF_INITIALIZATION,
                              dict(spi_device=f'/dev/spidev{bus}.{chip_select}',num_bytes=3))
        spi=spidev.SpiDev()
        try:
            spi.open(bus,chip_select);spi.mode=0;spi.max_speed_hz=1000000
            actual={address:spi.xfer2([0x80|(address>>8),address&255,0])[2]
                    for address in (0x13c,0x13d,0x143,0x144)}
        finally:
            spi.close()
        assert actual=={0x13c:0,0x13d:8,0x143:0x11,0x144:0xff},actual
    return dict(writes=[hex(word) for word in LMK04828_SYSREF_INITIALIZATION],readback=actual)


def profile_words():
    board = os.environ.get('BOARD', 'ZCU208').lower()
    clocks_dir = Path(__file__).resolve().parents[3] / 'deploy/clocks' / (board if board in ('zcu208', 'zcu216') else 'zcu208')
    if not clocks_dir.is_dir(): clocks_dir = Path(__file__).parent / 'clocks'
    profile = clocks_dir / 'LMK04828_synce_10M_245M76.txt'
    words = [int(line.split()[1], 16) for line in profile.read_text().splitlines() if line.startswith('R')]
    return profile, words


def program_lmk(overlay, bus, chip_select, *, trace=None):
    assert os.environ.get('BOARD') in ('ZCU208', 'ZCU216'), 'this profile is only for ZCU208/ZCU216 CLK104'
    device = f'spi{bus}.{chip_select}'
    compatible = (Path('/sys/bus/spi/devices')/device/'of_node/compatible').read_bytes().split(b'\0')
    assert b'ti,lmk04828' in compatible, 'select the CLK104 LMK device from the Linux device tree'
    profile, words = profile_words()
    if os.environ.get('BOARD') == 'ZCU216':
        # Clear HOLDOVER_ENABLE (R89 0x015013 -> 0x015000) so ZCU216 CLK104
        # LMK04828 exits holdover (0x188=0x10) and locks PLL1+PLL2 to CLKin2.
        words = [*words, 0x015000]
    # The supplied profile selects Status_LD1 SPI readback, push-pull. The
    # CLK104 SDO mux selects LMK on input 2; this GPIO is on the PS clock.
    with step(trace,'radio.lmk_mux_bind'):
        mux=overlay.clock_spi_mux
    with step(trace,'radio.lmk_mux_write',offset=0,value=2):
        mux.write(0,2)
    with step(trace,'radio.lmk_writer_import'):
        import xrfclk.xrfclk as writer
    with step(trace,'radio.lmk_spi_write',bus=bus,chip_select=chip_select,words=len(words)):
        writer._write_LMK_regs(words,dict(spi_device=f'/dev/spidev{bus}.{chip_select}',num_bytes=3))
    sysref=initialize_sysref(bus,chip_select,trace=trace)
    return dict(profile=str(profile), frequency_source='PTP_DCO_Q3_CLKIN2', programmed_words_sha256=hashlib.sha256(
                b''.join(word.to_bytes(3, 'big') for word in [*words,*LMK04828_SYSREF_INITIALIZATION])).hexdigest(),sysref=sysref,
                clockmatrix='NOT_PROGRAMMED', analog_qualification='NOT_RUN')


def program_lmx(*,trace=None):
    """Both CLK104491.52MHz official ADC/DAC exports are byte-identical."""
    assert os.environ.get('BOARD') in ('ZCU208', 'ZCU216')
    board = os.environ.get('BOARD', 'ZCU208').lower()
    clocks_dir = Path(__file__).resolve().parents[3] / 'deploy/clocks' / (board if board in ('zcu208', 'zcu216') else 'zcu208')
    if not clocks_dir.is_dir(): clocks_dir = Path(__file__).parent / 'clocks'
    profile = clocks_dir / 'LMX2594_491M52_08262019_I_D.txt'
    assert hashlib.sha256(profile.read_bytes()).hexdigest()=='0751c1ab6e48b9ddfdc8860abdd026d37a3e2aefaa8ce08d6c81d59e9cd4a13d'
    words=[int(line.split()[1],16) for line in profile.read_text().splitlines() if line.startswith('R')]
    devices=[p for p in Path('/sys/bus/spi/devices').glob('spi*')
             if b'ti,lmx2594' in (p/'of_node/compatible').read_bytes().split(b'\0')]
    assert len(devices)==2, 'require exactly the two CLK104 LMX2594 devices'
    with step(trace,'radio.lmx_writer_import'):
        import xrfclk.xrfclk as writer
    for device in devices:
        node=Path('/dev')/('spidev'+device.name[3:])
        with step(trace,'radio.lmx_binding_check',device=device.name):
            assert node.exists() and (device/'driver').resolve().name=='spidev', 'LMX SPI must already be exposed as spidev; never unbind another owner'
        with step(trace,'radio.lmx_spi_write',device=device.name,words=len(words)):
            writer._write_LMX_regs(words,dict(spi_device=str(node)))
    return dict(profile=str(profile),sha256=hashlib.sha256(profile.read_bytes()).hexdigest(),
                devices=[p.name for p in devices],nominal_hz=491520000,hardware_qualified=False)
