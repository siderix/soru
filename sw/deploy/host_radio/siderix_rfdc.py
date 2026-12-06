# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Foundry PYNQ RFDC bring-up. Board facts come from the emitted manifest.

No waveform processing, application frequencies, or board-specific indices live
here. The caller must mute/stop an existing design before changing its clocks.
"""
import math
import struct
import time

LMK04828_INPUT_SELECT = {"CLK_IN0": 0x01470A, "CLK_IN1": 0x01471A}

# RFSoC-PYNQ's 245.76 MHz profile uses DCLKout8 /20 and SYSREF /320,
# but programs the global SYSREF delay to the data-sheet-reserved value 1.
# Make that delay 8, synchronize every divider, then restore the profile's
# disabled-SYNC state. Values follow LMK04828 data-sheet tables 29, 35 and 36.
LMK04828_SYSREF_INITIALIZATION = (
    0x0143B1,  # assert SYSREF_CLR with SYNC_POL high
    0x013D08,  # documented minimum SYSREF_DDLY
    0x014400,  # allow SYSREF and every DCLK divider to synchronize
    0x014391,  # SYNC_POL high -> low generates the manual SYNC event
    0x0144FF,  # prevent later SYSREF events from resetting the dividers
    0x014311,  # release SYSREF_CLR
)


# Existing RFSoC4x2 callers use the same device sequence.
RFSOC4X2_24576_MTS_WRITES = LMK04828_SYSREF_INITIALIZATION

def _write_lmk04828(xrfclk, values):
    if not xrfclk.lmk_devices:
        xrfclk._find_devices()
    if not xrfclk.lmk_devices:
        raise RuntimeError("xrfclk did not discover the RFSoC4x2 LMK04828")
    for device in xrfclk.lmk_devices:
        width = int(device["num_bytes"])
        with open(device["spi_device"], "rb+", buffering=0) as stream:
            for value in values:
                data = struct.pack(">I", int(value))
                payload = data[1:] if width == 3 else data
                written = stream.write(payload)
                if written != len(payload):
                    raise IOError(
                        f"short LMK04828 SPI write: {written} of {len(payload)} bytes")


def select_lmk04828_input(xrfclk, input_name):
    """Select an RFSoC4x2 LMK input using TI register 0x147.

    The board's J14 external CLK IN connector feeds CLKin0. xrfclk exposes no
    public single-register write operation, so
    use its discovered SPI device with the same 24-bit transfer it uses.
    """
    input_name = str(input_name).upper()
    if input_name not in LMK04828_INPUT_SELECT:
        raise ValueError(f"unsupported LMK04828 input {input_name!r}")
    value = LMK04828_INPUT_SELECT[input_name]
    _write_lmk04828(xrfclk, (value,))
    return value


def configure_rfsoc4x2_24576_mts(xrfclk):
    """Make the stock 245.76 MHz profile's PL clock/SYSREF phase documented."""
    _write_lmk04828(xrfclk, RFSOC4X2_24576_MTS_WRITES)
    return RFSOC4X2_24576_MTS_WRITES


def load_overlay(bitstream, *, lmk_freq, lmx_freq, clock_input=None,
                 configure_lmk=None, settle_seconds=0.5):
    import xrfdc  # registers its driver before PYNQ resolves Overlay IPs
    import pynq
    import xrfclk
    xrfclk.set_ref_clks(lmk_freq=lmk_freq, lmx_freq=lmx_freq)
    if clock_input is not None:
        select_lmk04828_input(xrfclk, clock_input)
    time.sleep(settle_seconds)
    if configure_lmk is not None:
        configure_lmk(xrfclk)
        time.sleep(settle_seconds)
    return pynq.Overlay(str(bitstream))


def _mts_configs(rf):
    names = ("mts_dac_config", "mts_adc_config", "mts_dac", "mts_adc")
    missing = [name for name in names if not hasattr(rf, name)]
    if missing:
        raise RuntimeError("xrfdc lacks AMD MTS support: " + ", ".join(missing))
    return rf.mts_dac_config, rf.mts_adc_config


def initialize_reference_tiles(rf, parameters, mts):
    """Load every selected tile's bitstream defaults before MTS.

    Shared-reference tiles can wait for an uninitialized relay during Reset.
    Preserve these intermediate clock-wait errors, then require all selected
    tiles running with their enabled PLLs locked and correct frequencies.
    Then apply the same common reference and sample rates through the installed
    AMD distribution API, and verify every real tile before MTS.
    """
    if int(parameters['C_IP_Type']) != 2:
        raise ValueError('Reference distribution requires the Gen3 RFDC ABI')
    reference = mts['reference']
    if reference['kind'] not in ('dac', 'adc') or not 0 <= int(reference['tile']) < 4:
        raise ValueError('Invalid reference tile')
    source = int(reference['tile']) + (4 if reference['kind'] == 'dac' else 0)
    settings = {'DAC': [], 'ADC': []}
    expected = []
    for kind in ('DAC', 'ADC'):
        mask = int(mts[kind.lower() + '_tiles'])
        if not 0 <= mask <= 15:
            raise ValueError('MTS tiles must be a four-bit mask')
        for index in range(4):
            prefix = f'C_{kind}{index}_'
            enabled = str(parameters[prefix + 'Enable']).lower() in ('true', '1')
            if enabled != bool(mask & (1 << index)):
                raise ValueError(f'{kind}{index}: HWH enable and MTS mask differ')
            hwh_source = int(parameters[prefix + 'Clock_Source'])
            pll = int(str(parameters[prefix + 'PLL_Enable']).lower() in ('true', '1'))
            ref_mhz = float(parameters[prefix + 'Refclk_Freq'])
            sample_ghz = float(parameters[prefix + 'Sampling_Rate'])
            distribution = int(parameters[prefix + 'Clock_Dist'])
            if not 0 <= hwh_source < 8:
                raise ValueError('HWH clock source out of range')
            if enabled:
                is_source = (kind.lower() == reference['kind'] and index == int(reference['tile']))
                if hwh_source != source or not pll or distribution != int(is_source):
                    raise ValueError(f'{kind}{index}: HWH differs from reference-before-PLL topology')
                if not (math.isfinite(ref_mhz) and ref_mhz > 0 and
                        math.isfinite(sample_ghz) and sample_ghz > 0):
                    raise ValueError('Invalid HWH clock frequency')
                expected.append((kind, index, ref_mhz, sample_ghz))
            settings[kind].append(dict(SourceTile=7-hwh_source, PLLEnable=pll,
                DistributedClock=distribution,
                PLLSettings=dict(RefClkFreq=ref_mhz, SampleRate=sample_ghz*1000)))
    if not any(kind.lower() == reference['kind'] and index == int(reference['tile'])
               for kind, index, _, _ in expected):
        raise ValueError('Reference must name a selected tile')
    split = mts.get('split_clock_distribution')
    if split:
        dac_src = int(split['dac_tile'])
        adc_src = int(split['adc_tile'])
        if not (0 <= dac_src < 4 and 0 <= adc_src < 4):
            raise ValueError('Invalid split clock distribution tiles')
        order = sorted(expected, key=lambda item: (
            0 if item[0] == 'DAC' else 1,
            abs(item[1] - (dac_src if item[0] == 'DAC' else adc_src))))
    else:
        # Initialize outward from the reference along the physical tile chain.
        order = sorted(expected, key=lambda item: abs(
            (item[1] + (4 if item[0] == 'DAC' else 0)) - source))
    initialization = []
    for kind, index, _, _ in order:
        tile = getattr(rf, kind.lower() + '_tiles')[index]
        record = dict(kind=kind, tile=index)
        try:
            tile.Reset()
            record['reset'] = 'returned'
        except RuntimeError as error:
            # Reset loads defaults before the PLL can lock through every relay.
            # Only the documented intermediate clock waits are deferred.
            message = str(error)
            state = rf.IPStatus[kind + 'TileStatus'][index]['TileState']
            if ('XRFdc_Reset call failed' not in message or
                    'XRFdc_WaitForRestartClr' not in message or state not in (6, 7)):
                raise
            record.update(reset='intermediate_clock_wait', state=state, error=message)
        initialization.append(record)
    # AMD 2020.2 checks all eight input entries to recognize the permitted
    # common-reference/PLL topology, including physically disabled tiles.
    # Supply consistent unused entries; CheckTileEnabled still excludes them
    # from programming. The enabled masks and bitstream remain unchanged.
    ref_values = next(item for item in expected if
                      item[0].lower() == reference['kind'] and item[1] == int(reference['tile']))
    driver_settings = {'DAC': [], 'ADC': []}
    for kind in ('DAC', 'ADC'):
        kind_ref = next((item for item in expected if item[0] == kind), ref_values)
        for index, entry in enumerate(settings[kind]):
            if split:
                src_tile = dac_src if kind == 'DAC' else adc_src
                src_code = 7 - (src_tile + (4 if kind == 'DAC' else 0))
                if int(mts[kind.lower() + '_tiles']) & (1 << index):
                    pll_cfg = dict(entry['PLLSettings'])
                else:
                    pll_cfg = dict(RefClkFreq=kind_ref[2], SampleRate=kind_ref[3]*1000)
                driver_settings[kind].append(dict(
                    SourceTile=src_code, PLLEnable=1,
                    DistributedClock=int(index == src_tile), PLLSettings=pll_cfg))
            elif int(mts[kind.lower() + '_tiles']) & (1 << index):
                driver_settings[kind].append(entry)
            else:
                driver_settings[kind].append(dict(SourceTile=7-source, PLLEnable=1,
                    DistributedClock=0, PLLSettings=dict(RefClkFreq=ref_values[2], SampleRate=ref_values[3]*1000)))
    rf.ClkDistribution = driver_settings
    # This is the acceptance gate, after every relay has its initial settings.
    status = rf.IPStatus
    for kind in ('DAC', 'ADC'):
        for index in range(4):
            if bool(status[kind+'TileStatus'][index]['IsEnabled']) != bool(int(mts[kind.lower()+'_tiles']) & (1 << index)):
                raise RuntimeError('RFDC enabled tile mask changed')
    readback = []
    for kind, index, ref_mhz, sample_ghz in expected:
        tile = getattr(rf, kind.lower() + '_tiles')[index]
        pll = dict(tile.PLLConfig)
        if (status[kind + 'TileStatus'][index]['TileState'] != 15 or
                tile.PLLLockStatus != 2 or pll['Enabled'] != 1 or
                not math.isclose(pll['RefClkFreq'], ref_mhz, rel_tol=0, abs_tol=1e-6) or
                not math.isclose(pll['SampleRate'], sample_ghz, rel_tol=0, abs_tol=1e-9)):
            raise RuntimeError(f'{kind}{index}: RFDC startup/PLL readback failed before MTS')
        readback.append(dict(kind=kind, tile=index, pll=pll))
    time.sleep(0.5)
    return dict(hwh_clock_topology=settings, driver_clock_distribution=driver_settings,
                initialization=initialization, ip_status=status, pll_readback=readback)


def initialize_tile_sync(rf, *, dac_tiles, adc_tiles, clock_wizard=None,
                         dac_reference_tile=2, adc_reference_tile=2,
                         settle_seconds=0.1):
    """Run the RFSoC-MTS initialization/reset sequence before final alignment."""
    dac_config, adc_config = _mts_configs(rf)
    groups = ((dac_config, dac_reference_tile, int(dac_tiles), rf.mts_dac),
              (adc_config, adc_reference_tile, int(adc_tiles), rf.mts_adc))
    for config, reference, mask, sync in groups:
        if not 0 <= int(reference) < 4 or not 0 <= mask <= 15 or mask and not mask & (1 << int(reference)):
            raise ValueError('MTS reference must name a selected tile')
    for config, reference, mask, sync in groups:
        config.RefTile = int(reference)
        config.Tiles = (1 << int(reference)) if mask else 0
        config.SysRef_Enable = int(bool(mask))
        config.Target_Latency = -1
        if mask:
            sync()
    if clock_wizard is not None:
        clock_wizard.write(0, 0xA)
        time.sleep(settle_seconds)
        verify_mts_clock(clock_wizard)
    for tile in range(4):
        if int(dac_tiles) & (1 << tile):
            # Disable DAC FIFO instead of Reset() so ClkDistribution is preserved before MTS.
            rf.dac_tiles[tile].SetupFIFO(False)
        if int(adc_tiles) & (1 << tile):
            rf.adc_tiles[tile].SetupFIFOBoth(0)
    return rf


def verify_mts_clock(clock_wizard):
    """Require the MTS Clock Wizard's documented LOCKED status."""
    if not int(clock_wizard.read(4)) & 1:
        raise RuntimeError("MTS PL clock is not locked")
    return clock_wizard


def synchronize_tiles(rf, *, dac_tiles=0, adc_tiles=0,
                      dac_reference_tile=2, adc_reference_tile=2,
                      target_latency=-1):
    """Run final RFDC SYSREF alignment for the explicit application masks."""
    dac_config, adc_config = _mts_configs(rf)
    masks = {"dac": int(dac_tiles), "adc": int(adc_tiles)}
    references = {"dac": int(dac_reference_tile), "adc": int(adc_reference_tile)}
    for kind, mask in masks.items():
        if mask < 0 or mask > 0xf:
            raise ValueError(f"{kind}_tiles must be a four-bit tile mask")
        reference = references[kind]
        if not 0 <= reference < 4 or mask and not mask & (1 << reference):
            raise ValueError(f"{kind}_reference_tile must name a selected tile")
        config = dac_config if kind == "dac" else adc_config
        config.Tiles = mask
        config.SysRef_Enable = int(bool(mask))
        config.Target_Latency = int(target_latency)
        config.RefTile = reference
        if mask:
            getattr(rf, f"mts_{kind}")()
    return rf


def start_converter(rf, port, *, frequency_mhz, timeout_seconds=1, pll_tile=None):
    """Enable a manifest-selected converter only after startup, PLL and NCO checks.

    The NCO is configured by the bitstream; this checks its readback rather than
    overriding it. Success permits subsequent access to RFDC-clocked fabric.
    """
    import xrfdc
    if not isinstance(rf, xrfdc.RFdc):
        raise RuntimeError("The overlay did not bind the xrfdc driver")
    kind, index = port["kind"], port["tile"]
    if kind not in ("dac", "adc"):
        raise ValueError("Unknown RFDC converter kind")
    tile = getattr(rf, kind + "_tiles")[index]
    tile.StartUp()
    deadline = time.monotonic() + timeout_seconds
    while rf.IPStatus[kind.upper() + "TileStatus"][index]["TileState"] != 15:
        if time.monotonic() >= deadline:
            raise RuntimeError("RF converter startup timed out; refusing fabric-register access")
        time.sleep(0.001)
    pll=tile if pll_tile is None else getattr(rf,kind+"_tiles")[pll_tile]
    if pll.PLLLockStatus != 2:  # XRFDC_PLL_LOCKED; 1 means XRFDC_PLL_UNLOCKED.
        raise RuntimeError("RF converter PLL is not locked; refusing fabric-register access")
    block = tile.blocks[port["driver_block"]]
    actual = block.MixerSettings["Freq"]
    if not math.isfinite(actual) or not math.isclose(actual, frequency_mhz, rel_tol=0, abs_tol=1e-6):
        raise RuntimeError(f"RFDC NCO readback {actual} does not match {frequency_mhz} MHz")
    tile.SetupFIFO(True)
    return block
