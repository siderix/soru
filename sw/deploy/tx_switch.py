# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Board switch windows in the frozen kernel's antenna AIR reference.

No converter-delay estimate lives here. The frozen path's RFDC allowance may
remain null: these controls are provisional until connector timing is measured.
"""
from fractions import Fraction
import time
from tdd import TddSchedule


def segments(begin, end, period):
    assert 0 <= end-begin, (begin, end, period)
    if end-begin >= period:
        return [(0, period)]
    if begin == end:
        return []
    width = end-begin
    begin %= period
    end = begin + width
    return [(begin, min(end, period))] + ([(0, end-period)] if end > period else [])


def plan(contract, geometry, paths, calibration, activation):
    schedule = TddSchedule(contract['tdd'], contract['carrier']['scs_khz'])
    runs = schedule.clock_runs(geometry)
    clock, period, step = geometry['clock_hz'], runs['period'], geometry['sample_period_cc']
    assert clock % period == 0, (clock, period)
    # TC is the standardized NR time unit used by the existing activation/DU.
    advance = Fraction(activation['n_ta_offset_tc'] * clock, 480000*4096)
    assert advance.denominator == 1, ('N_TA offset in radio clocks', advance)
    uplink = [piece for begin, end in runs['U'] for piece in segments(begin-int(advance), end-int(advance), period)]
    antennas, enabled = [], 0
    for antenna in range(contract['carrier']['nof_antennas_dl']):
        path, = (p for p in paths if p['name'] == f'dl{antenna}')
        # This is the exact frozen interface contract, not a newly estimated delay.
        assert path['budget_cc']['frame'] == 'oran.dl.last_sample_air'
        steps = path['reference_timing']['protocols'][0]['pattern']['body']['steps']
        assert steps[1]['point']['name'] == 'oran.dl.first_sample_air'
        assert steps[-1]['point']['name'] == 'oran.dl.last_sample_air'
        assert steps[2]['body']['duration']['min'] == steps[2]['body']['duration']['max'] == step
        assert steps[-2]['count']['value'] == contract['carrier']['fft_size']-1
        fact = calibration['arrays'][f'tx{antenna}']
        lead, lag = (fact[key]['value'] for key in ('tx_switch_lead_clocks', 'tx_switch_lag_clocks'))
        assert type(lead) is int and type(lag) is int and lead >= 0 and lag >= 0, (antenna, lead, lag)
        windows = []
        for first, end in runs['D']:
            last = end-step
            begin, finish = first-lead, last+lag+1
            high = segments(begin, finish, period)
            for lo, hi in high:
                for ul_lo, ul_hi in uplink:
                    assert max(lo, ul_lo) >= min(hi, ul_hi), (
                        f'antenna {antenna}: TX [{lo},{hi}) overlaps UL [{ul_lo},{ul_hi}); '
                        f'lead={lead} lag={lag} period={period} N_TA={int(advance)} clocks')
            windows.append([0, period] if finish-begin >= period else [begin % period, finish % period])
        antennas.append(windows)
        if activation['endpoints'][f'tx{antenna}']['active']:
            enabled |= 1 << antenna
    return dict(period=period, windows=antennas, enabled=enabled,
                reference='antenna AIR', rfdc_allowance=[p['budget_cc']['allowances_cc']['rfdc_reference_delay']['value_cc']
                    for p in paths if p['name'].startswith('dl')])


class Switch:
    """The existing board runner owns these AXI writes; no direct shell access."""
    @classmethod
    def from_overlay(cls, overlay, hardware, timeout=1):
        # PYNQ 3.0.1 also emits an empty hierarchy for a module_ref IP;
        # getattr chooses that hierarchy before the register-backed IP.
        # Bind the HWH's real IP description explicitly after clock readiness.
        from pynq import DefaultIP
        descriptor = overlay.ip_dict[hardware['block']]
        assert descriptor['type'] == 'xilinx.com:module_ref:radio_tdd_switch:1.0'
        assert descriptor['addr_range'] >= 24 + 8*hardware['antennas']*hardware['windows'] + 4*hardware['antennas']
        return cls(DefaultIP(descriptor), hardware, timeout)

    def __init__(self, registers, hardware, timeout=1):
        self.registers, self.hardware, self.timeout = registers, hardware, timeout
        assert registers.read(0) == 0x54585333, 'radio_tdd_switch window/mute/permission ID'
        assert registers.read(12) == hardware['period_clocks'], 'radio_tdd_switch period'

    @property
    def permit_address(self):
        return 20+8*self.hardware['antennas']*self.hardware['windows']+4*self.hardware['antennas']

    def set_playout(self, permitted):
        self.registers.write(self.permit_address, int(bool(permitted)))
        assert self.registers.read(self.permit_address) == int(bool(permitted)), 'DAC playout permission readback'

    def disable(self):
        self.set_playout(False)
        self.registers.write(4, 0)
        deadline = time.monotonic() + self.timeout
        while self.registers.read(8):
            assert time.monotonic() < deadline, 'TX switch enable acknowledgment did not clear'
            time.sleep(.001)

    def program(self, configuration):
        assert configuration['period'] == self.hardware['period_clocks']
        assert len(configuration['windows']) <= self.hardware['antennas']
        # Remove disabled antennas first. Existing enabled antennas must keep
        # identical windows; lifecycle updates therefore cannot chatter a peer.
        enabled = self.registers.read(4) & configuration['enabled']
        self.registers.write(4, enabled)
        deadline = time.monotonic() + self.timeout
        while self.registers.read(8) != enabled:
            assert time.monotonic() < deadline, 'TX switch enable acknowledgment did not settle'
            time.sleep(.001)
        capacity = self.hardware['windows']
        for antenna in range(self.hardware['antennas']):
            windows = configuration['windows'][antenna] if antenna < len(configuration['windows']) else []
            assert len(windows) <= capacity
            for index in range(capacity):
                values = windows[index] if index < len(windows) else [0, 0]
                for edge, value in enumerate(values):
                    address = 16+8*(antenna*capacity+index)+4*edge
                    if enabled & (1 << antenna):
                        assert self.registers.read(address) == value, (
                            'quasi-static TX switch window changed while enabled', antenna, address, value)
                    else:
                        self.registers.write(address, value)
        self.registers.write(4, configuration['enabled'])

    def status(self):
        base = 16+8*self.hardware['antennas']*self.hardware['windows']
        counts = [self.registers.read(base+4*a) for a in range(self.hardware['antennas'])]
        return dict(enable_request=self.registers.read(4), enable_ack=self.registers.read(8),
                    window_mask=self.registers.read(base+4*self.hardware['antennas']),
                    playout_permitted=bool(self.registers.read(self.permit_address)),
                    muted_nonzero_beats=counts, saturated=[count == 0xffffffff for count in counts])

    def clear_muted(self, antenna):
        assert 0 <= antenna < self.hardware['antennas'], antenna
        assert not (self.registers.read(4) | self.registers.read(8)) & (1 << antenna), 'disable and acknowledge before clearing mute count'
        self.registers.write(16+8*self.hardware['antennas']*self.hardware['windows']+4*antenna, 0)
