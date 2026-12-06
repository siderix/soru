# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""NR low-PHY control plane with autonomous FPGA grids and batched AXI DMA."""
import hashlib
import json
import math
from pathlib import Path
import threading
import time
import numpy as np
from measurements import decode_batch, grid_evm
from siderix_rfdc import load_overlay, start_converter


class Board:
    available_roles = ["tx", "rx"]  # The verified NR overlay contains both paths.

    def __init__(self, root):
        self.root = Path(root).resolve()
        self.release = json.loads((self.root / "release.json").read_text())
        assert self.release["format"] == "siderix-nr-lowphy-release-v2"
        for name, digest in self.release["sha256"].items():
            path = (self.root / name).resolve()
            assert path.is_relative_to(self.root)
            assert hashlib.sha256(path.read_bytes()).hexdigest() == digest, name
        proof = self.release["verification"]
        assert proof["cosim_passed"] and proof["vendor_transport_passed"]
        assert min(proof["setup_slack_ns"], proof["hold_slack_ns"]) >= 0
        self.geometry = json.loads((self.root / "known-grid.json").read_text())
        lanes = np.fromfile(self.root / "known-grid.iq16", dtype="<i2").reshape(self.geometry["tx_antennas"], -1, 2)
        self.references = lanes[:, :, 0] + 1j * lanes[:, :, 1]
        self.grid_subcarriers = self.references.shape[1]
        assert self.geometry["grid_subcarriers"] == self.grid_subcarriers
        self.overlay, self.buffer, self.worker = None, None, None
        self.fabric_ready = False
        self.role, self.config, self.error = "off", {}, None
        self.halt, self.lock = threading.Event(), threading.RLock()
        self.metrics = {}
        self.batch_symbols = 1

    def stop(self):
        self.halt.set()
        if self.worker:
            self.worker.join(timeout=3)
            assert not self.worker.is_alive(), "NR DMA worker did not stop"
        with self.lock:
            if self.overlay and self.fabric_ready:
                for gpio in self.paths.values():
                    gpio.write(0, 0)
                self.overlay.measurements.recvchannel.stop()
            self.role, self.worker = "off", None

    def configure(self, config):
        role = config.get("role")
        assert role in ("off", "tx", "rx")
        attenuation = config.get("tx_attenuation_db", 24)
        assert type(attenuation) in (int, float) and 0 <= attenuation <= 60
        if role == "tx":
            assert type(config.get("armed")) is bool
        self.stop()
        if role == "off":
            return
        active = self.geometry[role + "_antennas"]
        with self.lock:
            plan = self.release["radio"]
            if self.overlay is None:
                from pynq import allocate
                self.overlay = load_overlay(self.root / "nr_radio_test.bit",
                    lmk_freq=plan["lmk_mhz"], lmx_freq=plan["lmx_mhz"])
                self.manifest = json.loads((self.root / "nr_radio_test.manifest.json").read_text())
                [kernel] = [entry for entry in self.manifest["kernels"] if entry["cell"] == "kernel"]
                self.offsets = {arg["name"]: arg["word_offsets"][0]
                                for arg in kernel["control_axi"]["arguments"]}
                self.paths = {(direction, antenna): getattr(self.overlay, f"{direction}{antenna}_gpio")
                              for direction in ("tx", "rx") for antenna in range(2)}
                self.buffer = allocate(shape=(8 * max(self.geometry["tx_antennas"], self.geometry["rx_antennas"]) *
                                               (self.grid_subcarriers + 6),), dtype="u4")
            # DAC_A supplies the common fabric clock even when this node receives.
            # Its physical path remains muted until an explicit TX enable.
            start_converter(self.overlay.rfdc, self.manifest["rfdc_ports"]["DAC_A"],
                frequency_mhz=plan["mixer_mhz"])
            self.fabric_ready = True
            for gpio in self.paths.values():
                gpio.write(0, 0)
            self.controls = {path: 0 for path in self.paths}
            for antenna in range(active):
                connector = ("DAC_" if role == "tx" else "ADC_") + "AB"[antenna]
                block = start_converter(self.overlay.rfdc, self.manifest["rfdc_ports"][connector],
                    frequency_mhz=plan["mixer_mhz"] * (1 if role == "tx" else -1))
                if role == "tx":
                    import xrfdc
                    gain = 10 ** (-attenuation / 20)
                    block.QMCSettings = dict(block.QMCSettings, EnableGain=1,
                        GainCorrectionFactor=gain, EventSource=xrfdc.EVNT_SRC_IMMEDIATE)
                    actual = block.QMCSettings
                    assert actual["EnableGain"] and math.isclose(actual["GainCorrectionFactor"], gain, abs_tol=2 / (1 << 14))
            for antenna in reversed(range(active)):
                self.paths[role, antenna].write(0, 2)
                self.controls[role, antenna] = 2
            # Match the verified FIFO reset-busy settling before capture/RF enable.
            time.sleep(0.002)
            self.overlay.measurements.recvchannel.start()
            self.batch_symbols = 8 if role == "tx" else 1
            for name, value in dict(transmit=int(role == "tx"),
                                    symbols=self.batch_symbols).items():
                self.overlay.kernel.write(self.offsets[name], value)
            self.metrics = dict(tx_symbols=0, rx_symbols=0, rx_no_signal=0, rx_re=0,
                                adc_overflows=0, dac_underflows=0, evm=None, cfo_hz=None, rx_re_per_second=0)
            self.last_time, self.last_re = time.monotonic(), 0
            self.role, self.config, self.error = role, dict(config, antennas=active, carrier_mhz=plan["carrier_mhz"]), None
            self.halt.clear()
            if role == "rx" or config["armed"]:
                self.worker = threading.Thread(target=self.run_batches, daemon=True)
                self.worker.start()

    def wait_dma(self, channel, deadline):
        while not channel.idle:
            if self.halt.wait(0.001):
                channel.stop()
                return False
            assert not channel.error, "NR measurement DMA reported a transfer error"
            assert time.monotonic() < deadline, "NR measurement DMA timed out"
        channel.wait()
        assert channel.transferred % 4 == 0
        return True

    def trigger(self, count):
        assert 0 < count <= 65535
        # The board wires A's quota/trigger to both antennas; local enables keep
        # unused physical paths reset. One AXI write starts the configured ports.
        path = self.role, 0
        self.controls[path] = ((self.controls[path] ^ 4) & 7) | (count << 16)
        self.paths[path].write(0, self.controls[path])

    def run_batches(self):
        channel = self.overlay.measurements.recvchannel
        active, transmit = self.config["antennas"], self.role == "tx"
        samples = self.geometry["symbol_samples"] * (self.batch_symbols if transmit else self.batch_symbols + 3)
        assert samples < self.release["transport"]["baseband_fifo_depth"]
        try:
            with self.lock:
                for antenna in reversed(range(active)):
                    self.controls[self.role, antenna] = 3
                    self.paths[self.role, antenna].write(0, 3)
            while not self.halt.is_set():
                channel.transfer(self.buffer)
                self.overlay.kernel.write(0, 1)
                deadline = time.monotonic() + 2
                if not transmit:
                    with self.lock:
                        self.trigger(samples)
                if not self.wait_dma(channel, deadline):
                    return
                records = decode_batch(self.buffer[:channel.transferred // 4], active,
                    self.batch_symbols, self.grid_subcarriers, transmit)
                with self.lock:
                    for status, grid in records:
                        if transmit:
                            assert status[1] == 1
                        elif status[1]:
                            self.metrics["rx_symbols"] += 1
                            self.metrics["rx_re"] += len(grid)
                            self.metrics["cfo_hz"] = -float(status[2]) * self.geometry["sample_rate_hz"] / 2**32
                            self.metrics["evm"] = grid_evm(grid, self.references)
                        else:
                            self.metrics["rx_no_signal"] += 1
                    if transmit:
                        assert all(self.transport_status("tx", antenna, 3) == samples for antenna in range(active)), "NR burst is incomplete"
                        previous = [self.transport_status("tx", antenna, 2) for antenna in range(active)]
                        self.trigger(samples)
                if transmit:
                    while True:
                        with self.lock:
                            remaining = sum(self.transport_status("tx", antenna, 1) for antenna in range(active))
                        if remaining == 0:
                            break
                        if self.halt.wait(0.001):
                            return
                        assert time.monotonic() < deadline, "NR burst playback timed out"
                    with self.lock:
                        for antenna in range(active):
                            played = (self.transport_status("tx", antenna, 2) - previous[antenna]) & 0xffffffff
                            assert played == samples, "NR burst lost transmit samples"
                        self.metrics["tx_symbols"] += active * self.batch_symbols
                    if self.halt.wait(0.005):
                        return
        except Exception as error:
            with self.lock:
                self.error = str(error)
                for gpio in self.paths.values():
                    gpio.write(0, 0)
                channel.stop()
                self.role = "off"

    def transport_status(self, role, antenna, page=0):
        gpio, control = self.paths[role, antenna], self.controls[role, antenna]
        gpio.write(0, control | (page << 4))
        value = gpio.read(8)
        gpio.write(0, control)
        return value

    def status(self):
        with self.lock:
            if self.role != "off":
                key = "dac_underflows" if self.role == "tx" else "adc_overflows"
                self.metrics[key] = sum(self.transport_status(self.role, antenna)
                                       for antenna in range(self.config["antennas"]))
                now = time.monotonic()
                if now - self.last_time >= 0.5:
                    self.metrics["rx_re_per_second"] = (self.metrics["rx_re"] - self.last_re) / (now - self.last_time)
                    self.last_time, self.last_re = now, self.metrics["rx_re"]
            return dict(role=self.role, config=self.config, metrics=dict(self.metrics), error=self.error)
