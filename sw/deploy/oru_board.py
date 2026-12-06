#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Verify an O-RU release and expose its shared platform bring-up functions.

The M-plane app owns the platform; CarrierController owns the daemon.
This CLI only verifies the packaged files and routed timing evidence.
"""
import argparse
import hashlib
import json
import os
from pathlib import Path
import sys
import time
from uuid import uuid4

HERE = Path(__file__).resolve().parent
sys.path[:0] = [str(p) for p in (HERE, HERE / "host_radio", HERE.parent / "du") if p.is_dir()]
from radio_time_bootstrap import establish_epoch, load_radio, radio_reference_locked, tune_mixer_center  # noqa: E402
import hwh_gate
import oru_network  # noqa: E402
import oru_hardware  # noqa: E402
from clock_startup import driver_dco_gate
from timing_monitor import read_channel
from tx_switch import Switch
from startup_trace import StartupTrace,write_json


def verify(release):
    """Every file against `release.json`, and the routed timing it records.

    The one release check: the board runs it before any hardware write, and
    `coordinator.py` runs it on this server before it touches a board.
    """
    release = Path(release).resolve()
    manifest = json.loads((release / "release.json").read_text())
    assert manifest["format"] == "siderix-nr-oru-release-v2"
    for name, digest in manifest["sha256"].items():
        assert hashlib.sha256((release / name).read_bytes()).hexdigest() == digest, name
    hwh_gate.validate((release / "nr_oru.hwh").read_bytes())
    proof = manifest["verification"]
    if manifest.get('purpose') == 'board_test':
        from timing_acceptance import require_board_test
        require_board_test(proof)
    else:
        assert min(proof["setup_slack_ns"], proof["hold_slack_ns"],proof["pulse_width_slack_ns"]) >= 0
    assert manifest["board"]["name"] in ("zcu208", "zcu216", "rfsoc4x2")
    return manifest


class Platform:
    """One app-lifetime overlay/network; activation never reprograms either."""
    def __init__(self, release, state, deployment, calibration, timeout):
        self.release, self.state, self.deployment = release, state, deployment
        self.calibration, self.timeout = calibration, timeout
        self.overlay, self.network_started, self.epoch_armed = None, False, False
        self.pps_disciplined = False
        self.clock_spi=None
        self.tx_switch=None
        self.irq_placement=None
        self.trace=StartupTrace(self.state/'startup.jsonl')
        self.rf_center_path = self.state / 'rf-center.json'
        self.rf_center = None
        self.rf_center_failed = False
        self.rf_center_image = None

    @property
    def sync_mode(self):
        return self.deployment.get('sync_mode') or ('gpsdo_gm' if self.deployment.get('board') == 'rfsoc4x2' else 'clockmatrix')

    @property
    def ptp_pcs_latency(self):
        from oru_sync import ptp_latency_plan
        return ptp_latency_plan(self.calibration, self.deployment['fronthaul_fec'])

    def write_receipt(self, name, document):
        document = dict(document, ptp_pcs_latency=self.ptp_pcs_latency)
        write_json(self.state/name,document)

    def start(self):
        self.rf_center_path.unlink(missing_ok=True)
        with self.trace.step('platform.verify'):
            manifest = verify(self.release)
        with self.trace.step('platform.hardware_read'):
            self.hardware = json.loads((self.release / "oru_hardware.json").read_text())
        with self.trace.step('platform.hardware_format'):
            assert self.hardware["format"] == "siderix-nr-oru-hardware-v3"
        with self.trace.step('platform.transport_check'):
            oru_hardware.check_transport(self.hardware, self.deployment)
        with self.trace.step('platform.pcs_plan'):
            self.latency = tuple(self.ptp_pcs_latency['correction_ns'])
        with self.trace.step('platform.pcs_receipt'):
            self.write_receipt('ptp-latency.json', {})
        with self.trace.step('platform.pcs_disclosure'):
            print(self.ptp_pcs_latency['message'], flush=True)
        with self.trace.step('platform.kernel_check'):
            oru_network.check_kernel(manifest)
        with self.trace.step('platform.old_netdev_stop'):
            oru_network.stop_for_reprogram()
        self.board=manifest['board']
        if 'rf_passband_hz' in self.hardware:
            self.rf_center_image = self.center_image(manifest)
        self.clock_profile=self.release/'clock_profile.json'
        def clock_receipt(report):
            with self.trace.step('platform.clock_receipt'):
                self.write_receipt('clock-startup.json',report)
        with self.trace.step('platform.load_radio'):
            load_kwargs = dict(trace=self.trace, clock_receipt=clock_receipt,
                               dac_receipt=lambda report: self.write_receipt('dac-level.json', report))
            if self.board['name'] == 'rfsoc4x2':
                load_kwargs.update(
                    sync_mode=self.sync_mode,
                    clockmatrix_bus=self.deployment.get('clockmatrix_bus'),
                    clockmatrix_address=self.deployment.get('clockmatrix_address'),
                    clockmatrix_profile=self.deployment.get('clockmatrix_profile'),
                    runtime_dir=self.state,
                    hardware=self.hardware,
                )
            self.overlay,self.clock_spi,self.clock_monitor,report=load_radio(
                self.release/'nr_oru.bit',self.clock_profile,self.board,manifest['radio'],**load_kwargs)
        with self.trace.step('platform.switch_identify'):
            self.tx_switch = Switch.from_overlay(self.overlay, self.hardware['tx_switch'])
        with self.trace.step('platform.initial_mute'):
            self.mute()
        with self.trace.step('platform.rf_datapath_reset'):
            self.reset_rf_datapath()
        with self.trace.step('platform.driver_profile'):
            profile=json.loads(self.clock_profile.read_text())
        use_clockmatrix = ('clockmatrix' in profile) or (self.board['name'] == 'rfsoc4x2' and self.sync_mode == 'clockmatrix')
        with self.trace.step('platform.driver_parameters'):
            if 'clockmatrix' in profile:
                cm=profile['clockmatrix']
                parameters=[f'clockmatrix_bus={cm["bus"]}',f'clockmatrix_address={cm["address"]}',
                            f'clockmatrix_dpll={cm["dco"]["dpll"]}',f'clockmatrix_max_adj={cm["dco"]["max_adj_ppb"]}']
            elif use_clockmatrix:
                cm_report=report.get('clockmatrix') or {}
                evk=profile['clockmatrix_evk']
                bus=cm_report['resolved_bus']
                addr=cm_report['address']
                dco=cm_report.get('dco', evk['dco'])
                parameters=['sync_mode=clockmatrix',
                            f'clockmatrix_bus={bus}',f'clockmatrix_address={addr}',
                            f'clockmatrix_dpll={dco["dpll"]}',f'clockmatrix_max_adj={dco["max_adj_ppb"]}',
                            'clockmatrix_allow_evk_fw=1']
            else:
                assert self.sync_mode=='gpsdo_gm', 'Clock profile requires clockmatrix or gpsdo_gm'
                parameters=['sync_mode=gpsdo_gm']
        with self.trace.step('platform.network_start'):
            oru_network.start(self.release,self.overlay,self.state,self.hardware,self.deployment,
                              module_parameters=parameters, ptp_pcs_latency=self.ptp_pcs_latency, before_up=self.place_irqs)
        self.network_started=True
        if use_clockmatrix:
            import tempfile
            with self.trace.step('platform.dco_receipt_path'):
                receipt=Path(tempfile.mkdtemp(prefix='clock-',dir=self.state))/'DCO-GATE.json'
            with self.trace.step('platform.driver_dco_gate'):
                driver_dco_gate(self.deployment['network_interface'],lambda:read_channel(self.clock_monitor,2),
                                receipt, ptp_pcs_latency=self.ptp_pcs_latency)
        else:
            with self.trace.step('platform.gpsdo_gm_clock_gate'):
                phc = self._phc_device()
                self.write_receipt('gpsdo-gm-clock-gate.json', dict(
                    status='PASS', sync_mode='gpsdo_gm', phc=phc,
                    radio_monitor=read_channel(self.clock_monitor, 0),
                    ps_monitor=read_channel(self.clock_monitor, 2)))

    def _phc_device(self):
        import re, subprocess
        out = subprocess.run(['ethtool', '-T', self.deployment['network_interface']],
                             check=True, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True, timeout=3).stdout
        match = re.search(r'PTP Hardware Clock:\s*(\d+)', out)
        assert match, 'netdev must expose its own hardware PHC index'
        return '/dev/ptp' + match[1]

    def discipline_pps(self, tai_utc_offset_s=37, explicit_tai_s=None):
        from oru_sync import discipline_phc_to_pps
        with self.trace.step('platform.pps_discipline'):
            phc = self._phc_device()
            receipt = discipline_phc_to_pps(
                phc, clock_hz=self.hardware['clock_hz'],
                tai_utc_offset_s=tai_utc_offset_s,
                tolerance_clocks=self.hardware['timebase']['tolerance_cycles'],
                explicit_tai_s=explicit_tai_s, timeout_s=min(self.timeout, 30))
            self.write_receipt('pps-discipline.json', receipt)
            self.pps_disciplined = True
            return receipt

    def place_irqs(self):
        cpu = os.environ.get("ORU_DAEMON_CPU")
        keep = os.environ.get("ORU_KEEP_IRQ_AFFINITY", "0")
        assert keep in ("0", "1"), "ORU_KEEP_IRQ_AFFINITY must be 0 or 1"
        if cpu is None:
            self.write_receipt("irq-affinity.json", dict(opt_out=True, reason="daemon CPU not requested"))
            return
        cpu = int(cpu)
        available = os.sched_getaffinity(0) - {cpu}
        assert keep == "1" or available, "IRQ placement requires a CPU other than the daemon CPU"
        irq_cpu = int(os.environ.get("ORU_IRQ_CPU", str(min(available) if available else cpu)))
        assert keep == "1" or irq_cpu in available, "IRQ CPU is unavailable or shares the daemon CPU"
        from radio_time import ps_interrupt_routes
        routes = ps_interrupt_routes(self.overlay)
        network = self.hardware["network"]
        hwirqs = {role: int(routes[network[source]]["raw_irq"])
                  for role, source in (("dma_rx", "rx_irq"), ("phc", "phc_irq_source"))}
        self.irq_placement = oru_network.IrqPlacement(self.state / "irq-affinity.json", hwirqs,
            self.deployment["network_interface"], cpu, irq_cpu, keep=keep == "1")
        return self.irq_placement

    def configure_switch(self, activation):
        from tx_switch import plan
        configuration = plan(json.loads((self.release/'carrier.json').read_text()),
            json.loads((self.release/'nr_timing.json').read_text()),
            json.loads((self.release/'radio_paths.json').read_text()), self.calibration, activation)
        self.tx_switch.program(configuration)
        self.tx_switch.set_playout(True)
        self.write_receipt('tx-switch.json', dict(configuration, playout_permitted=True))

    def center_image(self, manifest):
        # Validated at startup before loading the immutable package.
        radio, hardware = manifest['radio'], self.hardware
        converter_hz = round(radio['converter_msps'] * 1e6)
        low, high = hardware['rf_passband_hz']
        center = hardware['center_freq_hz']
        assert ('bandwidth_profiles' in hardware and hardware['scs_khz'] == 30 and radio['nyquist_zone'] == 2
                ), 'center tuning requires a selectable 30 kHz second-zone radio'
        assert all(type(n) is int for n in (low, high, center))
        assert converter_hz // 2 < low < center < high < converter_hz, 'invalid RF passband for this converter'
        if 'adc_converter_msps' in radio:
            adc_hz = round(radio['adc_converter_msps'] * 1e6)
            adc_zone = radio['adc_nyquist_zone']
            assert adc_zone % 2 == 0 and (adc_zone - 1) * (adc_hz // 2) < low < center < high < adc_zone * (adc_hz // 2), \
                'invalid RF passband for ADC converter'
        assert abs(radio['mixer_mhz'] * 1e6 - (center - converter_hz)) <= 1, 'compiled DAC mixer differs from the physical center'
        ports = self.board['rfdc_ports']
        assert len(ports) == 4 and all(sum(p['kind'] == kind for p in ports.values()) == 2 for kind in ('adc', 'dac'))
        assert len({(p['kind'], p['tile'], p['driver_block']) for p in ports.values()}) == len(ports)
        return dict(converter_hz=converter_hz, physical_center_hz=center, rf_passband_hz=[low, high],
                    sha256={name: manifest['sha256'][name] for name in ('nr_oru.bit', 'nr_oru.hwh', 'oru_hardware.json')})

    def _require_rf_muted(self):
        arm = self.overlay.radio_arm
        status = self.tx_switch.status()
        assert not arm.read(0) and not (arm.read(8) & (1 << self.hardware['status']['armed'])), 'RF center change requires a disarmed radio'
        assert not any(status[field] for field in ('playout_permitted', 'enable_request', 'enable_ack')), 'RF center change requires muted transmit paths'

    def _write_rf_center(self, receipt):
        pending = self.rf_center_path.with_suffix('.pending')
        write_json(pending, receipt)
        os.replace(pending, self.rf_center_path)
        directory = os.open(self.state, os.O_RDONLY | os.O_DIRECTORY)
        try:
            os.fsync(directory)
        finally:
            os.close(directory)

    def tune_center(self, center_hz, bandwidth_mhz):
        """Return the generation of a fresh, all-port RFDC readback while muted."""
        image = self.rf_center_image
        if image is None:
            raise ValueError('this radio release has a fixed RF center')
        low, high = image['rf_passband_hz']
        widths = {profile['channel_bandwidth_mhz'] for profile in self.hardware['bandwidth_profiles']}
        if (type(center_hz) is not int or type(bandwidth_mhz) is not int or bandwidth_mhz not in widths or
                not low + bandwidth_mhz * 500_000 <= center_hz <= high - bandwidth_mhz * 500_000):
            raise ValueError('the complete requested channel must fit the verified RF passband')
        if (center_hz - image['physical_center_hz']) % (self.hardware['scs_khz'] * 1000):
            raise ValueError('RF center is off the selectable image channel raster')
        if self.rf_center_failed:
            raise RuntimeError('RF center readback was lost and requires cold startup')
        if not self.epoch_armed or not self.locked():
            error = 'radio clocks must be locked before tuning'
            if self.rf_center is not None:
                self._write_rf_center(dict(self.rf_center, status='REFUSED', error=error))
            raise RuntimeError(error)
        self._require_rf_muted()
        previous = self.rf_center['center_freq_hz'] if self.rf_center else image['physical_center_hz']
        generation = self.rf_center['generation'] if self.rf_center and previous == center_hz else uuid4().hex
        receipt = dict(format='siderix-oru-rf-center-v1', status='PENDING', generation=generation,
                       center_freq_hz=center_hz, image=image, ports={}, tile_updates=[])
        self._write_rf_center(receipt)
        try:
            tune_mixer_center(self.overlay.rfdc, self.board['rfdc_ports'], previous_hz=previous,
                              center_hz=center_hz, converter_hz=image['converter_hz'], receipt=receipt,
                              mts=self.board['radio_mts'])
            assert self.locked(), 'radio clocks lost lock during RF center change'
            self._require_rf_muted()
            receipt['status'] = 'PASS'
            self._write_rf_center(receipt)
            self.rf_center = receipt
        except BaseException as error:
            self.rf_center_failed = True
            self.rf_center = None
            receipt.update(status='REFUSED', error=str(error))
            try:
                self.mute()
            finally:
                self._write_rf_center(receipt)
            raise
        return generation

    def reset_rf_datapath(self):
        # HWH: radio_arm bit1 drives rf_reset.aux_reset_in; bit0 is arm.
        # MTS can latch DAC-not-ready faults before the converter is running.
        # Clear them once after successful RFDC/MTS startup, while disarmed.
        control = self.overlay.radio_arm
        assert control.read(0) == 0, "RF datapath reset requires a muted radio"
        mask = sum(((1 << f['width']) - 1) << f['bit'] for f in self.hardware['faults'])
        before = control.read(8)
        control.write(0, 2)
        try:
            time.sleep(0.1)
            held = control.read(8)
        finally:
            control.write(0, 0)
        time.sleep(0.1)
        after = control.read(8)
        self.write_receipt('rf-datapath-reset.json', dict(before=before, held=held, after=after, fault_mask=mask))
        assert after & mask == 0, f"RF datapath faults remain after startup reset: {after:#010x}"

    def arm_epoch(self):
        # Sticky across PTP restarts and reference loss: never permit another step.
        # Also covers an arm that completes after the wait reports a timeout.
        self.epoch_armed = True
        establish_epoch(self.overlay, self.hardware["clock_hz"], self.timeout)

    def locked(self):
        locked = radio_reference_locked(self.overlay,self.hardware["clock_hz"],self.board["radio_mts"],
            lambda address:self.clock_spi.xfer2([0x80|(address>>8),address&255,0])[2])
        # Never touch a radio-clocked counter CSR after reference lock is lost.
        status = dict(available=locked, radio_locked=locked, monotonic_s=time.monotonic())
        if locked:
            status.update(self.tx_switch.status())
        with (self.state/'tx-switch-status.jsonl').open('a') as stream:
            stream.write(json.dumps(status)+'\n')
        return locked

    def mute(self):
        if self.overlay is not None:
            self.overlay.radio_arm.write(0, 0)
        if self.tx_switch is not None:
            self.tx_switch.disable()

    def stop(self):
        try:
            if self.irq_placement:
                self.irq_placement.close()
                self.irq_placement = None
        finally:
            self._stop_hardware()

    def _stop_hardware(self):
        self.mute()
        if self.network_started:
            oru_network.stop_for_reprogram()
            self.network_started = False
        elif hasattr(oru_network, 'stop_clockmatrix_i2c'):
            oru_network.stop_clockmatrix_i2c()
        if self.clock_spi is not None:
            self.clock_spi.close()
            self.clock_spi=None
        if self.overlay is not None:
            self.overlay.free()
            self.overlay = None
        if self.rf_center is not None:
            self._write_rf_center(dict(self.rf_center, status='WITHDRAWN'))
            self.rf_center = None


def main(argv=None):
    parser = argparse.ArgumentParser(description="Verify a packaged O-RU release")
    parser.add_argument("release", type=Path, nargs="?", default=HERE)
    verify(parser.parse_args(argv).release)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
