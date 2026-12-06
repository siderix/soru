#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Off-board checks of the O-RU bring-up order, with PYNQ, the shared radio
helpers and the daemon mocked. Run standalone or under pytest.
"""
import io
import copy
import hashlib
import json
import sys
from pathlib import Path
from tempfile import TemporaryDirectory
from types import SimpleNamespace
from unittest import TestCase
from unittest.mock import MagicMock, patch

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import oru_board  # noqa: E402
sys.path.insert(0, str(HERE.parent / "mplane"))
from ru_mplane import CarrierController, U, hardware
sys.path.insert(0, str(HERE.parent / "du"))

RU = HERE.parent / "ru"


def stand_in_release(directory, fec_modes=("off",), fec_mode="off", rate=25000):
    hardware = json.loads((RU / "test/oru_hardware.json").read_text())
    hardware["network"]["fec_modes"] = list(fec_modes)
    hardware["network"]["line_rate_mbps"] = rate
    deployment = json.loads((RU / "ru_deployment.json").read_text())
    deployment["fronthaul_fec"] = fec_mode
    deployment["fronthaul"]["line_rate_mbps"] = hardware["network"]["line_rate_mbps"]
    files = {"nr_oru.hwh": b"<EDKSYSTEM><MODULES/></EDKSYSTEM>", "nr_oru.bit": b"bitstream", "ru_daemon": b"daemon",
             "oru_hardware.json": json.dumps(hardware).encode(),
             "carrier.json": (RU / "ru_config.json").read_bytes(),
             "ru_deployment.json": json.dumps(deployment).encode(),
             "nr_timing.json": (RU/'test/nr_timing.json').read_bytes(),
             "radio_paths.json": (RU / "test/radio_paths.json").read_bytes(),
             "clock_profile.json": (HERE.parents[1]/"deploy/clocks/zcu208/clock_profile.json").read_bytes()}
    manifest = {"format": "siderix-nr-oru-release-v2", "radio": {"lmk_mhz": 245.76, "lmx_mhz": 491.52},
                "board": oru_board.oru_hardware.load_board("zcu208"),
                "verification": {"setup_slack_ns": 0.01, "hold_slack_ns": 0.02,"pulse_width_slack_ns":.03},
                "network": {"kernel_release": "6.6.10-test"},
                "sha256": {name: hashlib.sha256(data).hexdigest() for name, data in files.items()}}
    files["release.json"] = json.dumps(manifest).encode()
    for name, data in files.items():
        (Path(directory) / name).write_bytes(data)
    return Path(directory).resolve()


def controller(release):
    state = release / "state"
    state.mkdir()
    app = SimpleNamespace(config_path=release / "carrier.json", deployment_path=release / "ru_deployment.json",
        deployment=json.loads((release / "ru_deployment.json").read_text()),
        connection=MagicMock(),
        activation=lambda _: json.loads((RU / "test/activation.json").read_text()))
    calibration = json.loads((RU/"ru_calibration.json").read_text())
    calibration.update({"ptp": {name: {"off": {"value": value, "source": "test measurement", "provisional": False}}
                           for name, value in (("ingress_latency_ns", 10), ("egress_latency_ns", 20))}})
    app.platform = oru_board.Platform(release, state, app.deployment, calibration, 120)
    app.platform.tx_switch = MagicMock()  # Hardware access is mocked throughout this lifecycle suite.
    return CarrierController(app, state, release / "ru_daemon", release,
        SimpleNamespace(radio_timeout=120, record=None))


def deactivate(owner, keys):
    # Stand in only for the running transaction; NETCONF tests exercise it.
    config = copy.deepcopy(owner.config)
    for direction, name in keys:
        for carrier in config[U][direction + "-array-carriers"]:
            if carrier["name"] == name:
                carrier["active"] = "INACTIVE"
    owner.configure(config, client=False)


def test_hardware_connector_labels_follow_the_deployment_board():
    config=json.loads((RU/'ru_config.json').read_text())
    def labels(board):
        document=hardware({'board':board,'network_interface':'ofh-ru'},config)
        return {item['hw:name']:item['o-ran-hw:connector-label']
                for item in document['hw:hardware']['hw:component'] if 'o-ran-hw:connector-label' in item}
    zcu,legacy=labels('zcu208'),labels('rfsoc4x2')
    assert set(zcu)==set(legacy)=={'DAC_A','DAC_B','ADC_A','ADC_B'}
    assert zcu == {name: port['label'] for name, port in oru_board.oru_hardware.load_board('zcu208')['rfdc_ports'].items()}
    assert zcu['DAC_B']!=legacy['DAC_B']


def test_bring_up_order_and_teardown():
    with TemporaryDirectory() as directory:
        release = stand_in_release(directory)
        owner, steps = controller(release), MagicMock()
        steps.daemon.return_value.stdout = io.StringIO("ru_daemon: armed\n")
        steps.daemon.return_value.poll.return_value = None
        with patch("oru_board.Switch", steps.switch), patch("oru_board.verify", steps.verify), patch("oru_board.load_radio", steps.load), patch("oru_board.driver_dco_gate",steps.dco), \
                patch("oru_board.oru_network.check_kernel", steps.kernel), \
                patch("oru_board.oru_network.stop_for_reprogram", steps.detach), \
                patch("oru_board.oru_network.start", steps.network), \
                patch("oru_board.establish_epoch", steps.epoch), \
                patch("oru_board.radio_reference_locked", return_value=True), \
                patch("ru_mplane.subprocess.Popen", steps.daemon):
            steps.overlay.radio_arm.read.return_value=0
            steps.load.return_value=(steps.overlay,steps.spi,steps.monitor,{"clock_ready":"mocked"})
            steps.verify.return_value = json.loads((release / "release.json").read_text())
            owner.app.platform.start()
            assert not owner.app.platform.epoch_armed
            steps.epoch.assert_not_called()
            owner.app.platform.arm_epoch()
            owner.start({})
            owner.app.platform.tx_switch.set_playout.assert_called_with(True)
            activation = owner.activation
            assert activation.exists()
            command = steps.daemon.call_args.args[0]
            assert command[command.index("--deployment") + 1] == str(release / "ru_deployment.json")
            assert command[command.index("--activation") + 1] == str(activation)
            assert command[-2:] == ["--hardware", str(release / "oru_hardware.json")]
            owner.stop()
            # A second activation uses the same live platform and radio epoch.
            steps.daemon.return_value.stdout = io.StringIO("ru_daemon: armed\n")
            owner.start({})
            owner.stop()
            owner.app.platform.stop()
        names = [call[0] for call in steps.mock_calls]
        assert [name for name in names if name in ("verify", "kernel", "detach", "load", "network", "epoch", "daemon")] == [
            "verify", "kernel", "detach", "load", "network", "epoch", "daemon", "daemon", "detach"]
        # The hardware latches the epoch at the PHC second edge: clock rate and timeout only.
        assert steps.epoch.call_args.args[1:] == (245760000, 120)
        writes=[call.args for call in steps.overlay.radio_arm.write.call_args_list]
        assert writes.count((0,2))==1 and all(value in ((0,0),(0,2))for value in writes)
        assert writes[writes.index((0,2))-1:writes.index((0,2))+2]==[(0,0),(0,2),(0,0)]
        steps.overlay.free.assert_called_once()
        assert steps.daemon.return_value.terminate.call_count == 2
        assert not activation.exists() and not (release / "state/ru_deployment.json").exists()


def test_platform_failure_mutes_and_tears_down():
    with TemporaryDirectory() as directory:
        release = stand_in_release(directory)
        owner, overlay = controller(release), MagicMock()
        overlay.radio_arm.read.return_value=0
        with patch("oru_board.Switch"), patch("oru_board.load_radio", return_value=(overlay,MagicMock(),MagicMock(),{})), patch("oru_board.driver_dco_gate"), \
                patch("oru_board.establish_epoch", side_effect=RuntimeError("epoch failure")), \
                patch("oru_board.oru_network.check_kernel"), patch("oru_board.oru_network.stop_for_reprogram") as detach, \
                patch("oru_board.oru_network.start"):
            try:
                owner.app.platform.start()
                owner.app.platform.arm_epoch()
            except RuntimeError as error:
                assert str(error) == "epoch failure"
            else:
                raise AssertionError("epoch failure ignored")
            finally:
                owner.app.platform.stop()
        assert detach.call_count == 2
        overlay.radio_arm.write.assert_called_with(0, 0)
        overlay.free.assert_called_once()
        assert owner.child is None and owner.app.platform.epoch_armed
        assert not owner.activation.exists()


def test_owner_accepted_latency_is_printed_and_attached_to_runtime_receipts():
    from contextlib import redirect_stdout
    with TemporaryDirectory() as directory:
        release=stand_in_release(directory);owner=controller(release);platform=owner.app.platform
        platform.calibration=json.loads((RU/'ru_calibration.json').read_text())
        report=platform.ptp_pcs_latency
        def loaded(*args,clock_receipt,**kwargs):
            report=dict(clock_ready='mocked',clock_admission='PASS');clock_receipt(report)
            overlay=MagicMock();overlay.radio_arm.read.return_value=0
            return overlay,MagicMock(),MagicMock(),report
        with patch('oru_board.Switch'), patch('oru_board.load_radio',side_effect=loaded), \
                patch('oru_board.oru_network.check_kernel'), patch('oru_board.oru_network.stop_for_reprogram'), \
                patch('oru_board.oru_network.start') as network, patch('oru_board.driver_dco_gate') as dco, redirect_stdout(io.StringIO()) as output:
            platform.start()
            owner.write_activation({})
            platform.write_receipt('sync-status.json',dict(sync_state='LOCKED'))
            platform.stop()
        assert platform.latency==(0,0)
        assert report['message'] in output.getvalue()
        assert dco.call_args.kwargs['ptp_pcs_latency']==report
        assert network.call_args.kwargs['ptp_pcs_latency']==report
        for name in ('ptp-latency.json','clock-startup.json','tx-switch.json','sync-status.json','activation.json'):
            observed=json.loads((platform.state/name).read_text())['ptp_pcs_latency']
            assert observed==report and not observed['pcs_separately_calibrated'] and not observed['commissioned']


def test_incomplete_owner_acceptance_refuses_before_any_hardware_write():
    for field in ('statement','date','evidence_reference'):
        with TemporaryDirectory() as directory:
            platform=controller(stand_in_release(directory)).app.platform
            platform.calibration=json.loads((RU/'ru_calibration.json').read_text())
            del platform.calibration['ptp']['ingress_latency_ns']['off']['acceptance'][field]
            with patch('oru_board.load_radio') as load, patch('oru_board.oru_network') as network:
                with TestCase().assertRaisesRegex(ValueError,'requires statement, date and evidence_reference'):
                    platform.start()
                load.assert_not_called();assert not network.mock_calls


def test_changed_release_is_refused_before_any_hardware_write():
    with TemporaryDirectory() as directory:
        release = stand_in_release(directory)
        (release / "nr_oru.bit").write_bytes(b"changed")
        owner = controller(release)
        with patch("oru_board.load_radio") as load:
            try:
                owner.app.platform.start()
            except AssertionError as error:
                assert "nr_oru.bit" in str(error)
            else:
                raise AssertionError("changed bitstream accepted")
            owner.stop()
        load.assert_not_called()


def test_deployment_fec_is_supported_and_calibrated_before_hardware_writes():
    for rate, modes, mode, message in (
            (10000, ("off",), "off", "implemented O-RU deployment"),
            (25000, ("off",), "rs-fec", "fronthaul_fec rs-fec"),
            (25000, ("rs-fec",), "rs-fec", "implemented O-RU deployment")):
        with TemporaryDirectory() as directory:
            platform = controller(stand_in_release(directory, modes, mode, rate)).app.platform
            with patch("oru_board.load_radio") as load, patch("oru_board.oru_network") as network:
                with TestCase().assertRaisesRegex(AssertionError, message):
                    platform.start()
                load.assert_not_called()
                assert not network.mock_calls
    with TemporaryDirectory() as directory:
        platform = controller(stand_in_release(directory)).app.platform
        for facts in platform.calibration["ptp"].values():
            facts["off"] = {"value": None, "source": "unmeasured", "provisional": True}
        with patch("oru_board.load_radio") as load, patch("oru_board.oru_network") as network:
            with TestCase().assertRaisesRegex(ValueError, "unmeasured PTP PCS latency for off"):
                platform.start()
            load.assert_not_called()
            assert not network.mock_calls
        # Distinct calibration facts still prove selection uses the deployment.
        for index, facts in enumerate(platform.calibration["ptp"].values()):
            facts["rs-fec"] = {"value": 99, "source": "other transport", "provisional": False}
            facts["off"] = {"value": 30 + index, "source": "test measurement", "provisional": False}
        with patch("oru_board.Switch"), patch("oru_board.load_radio",return_value=(SimpleNamespace(radio_arm=MagicMock(read=MagicMock(return_value=0)),free=MagicMock()),MagicMock(),MagicMock(),{})), patch("oru_board.driver_dco_gate"), patch("oru_board.oru_network"):
            platform.start()
            assert platform.latency == (30, 31)
            platform.stop()


def test_freerun_forces_inactive_and_stops_the_owner():
    with TemporaryDirectory() as directory:
        owner = controller(stand_in_release(directory))
        data = {U: {"tx-array-carriers": [{"name": "tx", "active": "ACTIVE"}],
                    "rx-array-carriers": [{"name": "rx", "active": "ACTIVE"}]}}
        owner.config = data
        owner.states = {("tx", "tx"): "READY", ("rx", "rx"): "READY"}
        with patch.object(owner, "stop") as stop, \
                patch.object(owner, "deactivate", side_effect=lambda keys: deactivate(owner, keys)) as edit:
            owner.set_condition("sync lost", "DEPENDENCY")
        edit.assert_called_once_with({("tx", "tx"), ("rx", "rx")})
        stop.assert_called_once()
        for direction in ("tx", "rx"):
            assert owner.config[U][direction + "-array-carriers"][0]["active"] == "INACTIVE"
            assert owner.states[(direction, direction)] == "DISABLED"
            assert owner.availability((direction, direction)) == ["DEPENDENCY"]


def test_hardware_sleep_mutes_when_the_last_active_carrier_sleeps():
    with TemporaryDirectory() as directory:
        owner = controller(stand_in_release(directory))
        overlay = owner.app.platform.overlay = MagicMock()
        owner.child = MagicMock()
        owner.child.poll.return_value = None
        owner.config = {U: {f"{direction}-array-carriers": [{"name": direction, "active": "ACTIVE"}]
                            for direction in ("tx", "rx")}}
        owner.installed = copy.deepcopy(owner.config)
        owner.states = {("tx", "tx"): "READY", ("rx", "rx"): "READY"}
        sleeping = {U: {f"{direction}-array-carriers": [{"name": direction, "active": "SLEEP"}]
                       for direction in ("tx", "rx")}}
        owner.configure(sleeping)
        owner.poll()
        assert owner.child is None and set(owner.states.values()) == {"READY"}
        overlay.radio_arm.write.assert_called_once_with(0, 0)
        overlay.free.assert_not_called()


def test_fast_deactivate_reconfigure_reactivate_uses_latest_running():
    with TemporaryDirectory() as directory:
        owner = controller(stand_in_release(directory))
        key = ("tx", "tx")
        owner.config = {U: {"tx-array-carriers": [{"name": "tx", "active": "ACTIVE"}],
            "low-level-tx-links": [{"name": "link", "tx-array-carrier": "tx",
                                   "low-level-tx-endpoint": "tx0", "processing-element": "pe"}],
            "low-level-tx-endpoints": [{"name": "tx0", "e-axcid": {"eaxc-id": 0}}]}}
        owner.installed = copy.deepcopy(owner.config)
        owner.states[key] = "READY"
        owner.child = MagicMock()
        owner.child.poll.return_value = None
        inactive = copy.deepcopy(owner.config)
        inactive[U]["tx-array-carriers"][0]["active"] = "INACTIVE"
        owner.configure(inactive)
        latest = copy.deepcopy(owner.installed)
        latest[U]["low-level-tx-endpoints"][0]["e-axcid"]["eaxc-id"] = 42
        owner.configure(latest)
        with patch.object(owner, "stop") as stop, patch.object(owner, "start") as start:
            owner.poll()
        stop.assert_called_once()
        start.assert_called_once_with(latest)
        session = owner.app.connection.start_session.return_value.__enter__.return_value
        assert [call.args[1]["tx-array-carriers"][0]["state"]
                for call in session.notification_send.call_args_list] == ["BUSY", "READY"]


def main():
    tests = [v for k, v in sorted(globals().items()) if k.startswith("test_")]
    for test in tests:
        test()
        print(f"ok {test.__name__}")
    print(f"OK: {len(tests)} carrier controller hardware boundary checks")


def test_mute_telemetry_is_read_only_while_radio_reference_locked():
    with TemporaryDirectory() as directory:
        release=stand_in_release(directory);owner=controller(release)
        platform=owner.app.platform
        platform.overlay=MagicMock();platform.hardware=json.loads((release/'oru_hardware.json').read_text())
        platform.board=oru_board.oru_hardware.load_board('zcu208');platform.clock_spi=MagicMock()
        platform.tx_switch.status.return_value=dict(muted_nonzero_beats=[7,11],window_mask=1,enable_request=3,enable_ack=3)
        with patch('oru_board.radio_reference_locked',return_value=True):
            assert platform.locked()
        status=json.loads((platform.state/'tx-switch-status.jsonl').read_text().splitlines()[-1])
        assert status['available'] and status['muted_nonzero_beats']==[7,11]
        platform.tx_switch.status.reset_mock()
        with patch('oru_board.radio_reference_locked',return_value=False):
            assert not platform.locked()
        platform.tx_switch.status.assert_not_called()
        assert not json.loads((platform.state/'tx-switch-status.jsonl').read_text().splitlines()[-1])['available']


if __name__ == "__main__":
    main()


def test_clock_gate_refuses_before_radio_mmio_or_driver_binding():
    """Run the real loader; only PS-owned clocks/status may precede admission."""
    import functools
    import radio_time_bootstrap as bootstrap
    from contextlib import ExitStack
    from board_clocks import clockmatrix, clk104 as clock_control
    for failure in ('lmk', 'wizard', 'events', 'stale', None):
        with TemporaryDirectory() as directory, ExitStack() as stack:
            release=stand_in_release(directory);platform=controller(release).app.platform
            wizard=MagicMock();wizard.read.return_value=0 if failure=='wizard' else 1
            # Missing radio peripherals deliberately raise on any premature access.
            overlay=SimpleNamespace(radio_mts_clock=wizard,free=MagicMock(),
                ip_dict={'timing_monitor':dict(phys_addr=0,addr_range=4096)})
            monitor=MagicMock();monitor.read.side_effect={0:0x54494d31,4:1,0xe8:100000000}.__getitem__
            def first_radio_write(address,value):
                assert (address,value)==(0,0)
                receipt=json.loads((platform.state/'clock-startup.json').read_text())
                assert receipt['clock_admission']=='PASS' and receipt['clock_ready']['mmcm_locked']
                events=[json.loads(line)for line in (platform.state/'startup.jsonl').read_text().splitlines()]
                assert any(e['step']=='platform.clock_receipt'and e['phase']=='after'for e in events)
                assert any(e['step']=='radio.ps_clock_alive_gate'and e['phase']=='after'for e in events)
                raise RuntimeError('first admitted radio write')
            if failure is None:overlay.radio_arm=SimpleNamespace(write=first_radio_write)
            spi=MagicMock()
            stack.enter_context(patch.dict(sys.modules,{
                'pynq':SimpleNamespace(Overlay=MagicMock(return_value=overlay),MMIO=MagicMock(return_value=monitor)),
                'spidev':SimpleNamespace(SpiDev=MagicMock(return_value=spi)),
                'xrfdc':SimpleNamespace(RFdc=SimpleNamespace(mts_adc=lambda:None,mts_dac=lambda:None)),
                'siderix_rfdc':SimpleNamespace(initialize_reference_tiles=MagicMock(),initialize_tile_sync=MagicMock(),synchronize_tiles=MagicMock(),start_converter=MagicMock())}))
            stack.enter_context(patch.object(clockmatrix,'Device'))
            stack.enter_context(patch.object(clockmatrix,'configure',return_value={}))
            stack.enter_context(patch.object(clock_control,'program_lmk',return_value={}))
            stack.enter_context(patch.object(clock_control,'program_lmx',return_value={}))
            stack.enter_context(patch.object(bootstrap,'wait_lmk',side_effect=RuntimeError('LMK not locked') if failure=='lmk' else None,return_value={}))
            ticks=iter(range(20))
            stack.enter_context(patch.object(bootstrap,'wait_ready',functools.partial(bootstrap.wait_ready,
                timeout=3,clock=lambda:next(ticks),sleep=lambda _:None)))
            samples=iter(range(1,20))
            def sample(_monitor,_index):
                return dict(periods=0 if failure=='events'else next(samples),flags=1,
                    age=300000000 if failure=='stale'else 0)
            stack.enter_context(patch('clock_startup.read_channel',side_effect=sample))
            network=stack.enter_context(patch('oru_board.oru_network'))
            stack.enter_context(patch('oru_board.verify',return_value=json.loads((release/'release.json').read_text())))
            with TestCase().assertRaisesRegex(RuntimeError,'LMK not locked|PS startup gate failed before driver binding|first admitted radio write'):
                platform.start()
            receipt=json.loads((platform.state/'clock-startup.json').read_text())
            assert receipt['clock_admission']==('PASS' if failure is None else 'REFUSED')
            events=[json.loads(line)for line in (platform.state/'startup.jsonl').read_text().splitlines()]
            if failure is not None:
                assert receipt['error_type']=='RuntimeError' and receipt['error']
                gate='radio.lmk_lock' if failure=='lmk'else 'radio.ps_clock_alive_gate'
                assert any(e['step']==gate and e['phase']=='failed'for e in events)
                assert not any(e['step']in ('radio.arm_clear','radio.mts_initialize','platform.network_start')for e in events)
            network.start.assert_not_called()
            wizard.write.assert_not_called();monitor.write.assert_not_called()
            for operation in ('initialize_reference_tiles','initialize_tile_sync','synchronize_tiles','start_converter'):
                getattr(sys.modules['siderix_rfdc'],operation).assert_not_called()
            overlay.free.assert_called_once()
