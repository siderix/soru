# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Known-grid lower-PHY radio controls and measurement definitions."""
import os

BOARD = "RFSoC4x2"
SUBNET = os.environ.get("SIDERIX_RADIO_SUBNET", "192.168.50.0/24")
NAME = "NR lower PHY"
PROTOCOL = "siderix-nr-lowphy/1"
TOKEN_ENV = "NR_TOKEN"
NODE_PORT = 9170
DASHBOARD_PORT = 9171
LINK_LABEL = "NR lower PHY · finite OFDM bursts"
FIELDS = [
    dict(name="tx_attenuation_db", label="TX attenuation (dB)", type="number",
         default=24, min=0, max=60, step="any"),
]
TELEMETRY = dict(
    stats=[
        dict(label="Recovered resource elements", role="rx", key="rx_re_per_second", unit="RE/s",
             note=dict(label="Transmitted symbols", role="tx", key="tx_symbols")),
        dict(label="Grid EVM", role="rx", key="evm", scale=100, unit="%",
             note=dict(label="Acquired symbols", role="rx", key="rx_symbols")),
        dict(label="Carrier offset", role="rx", key="cfo_hz", unit="Hz",
             note=dict(label="Captures without acquisition", role="rx", key="rx_no_signal")),
        dict(label="ADC overflows", role="rx", key="adc_overflows",
             note=dict(label="DAC underflows", role="tx", key="dac_underflows")),
    ],
    charts=[
        dict(id="throughput", title="Resource-grid reception", unit="RE/s",
             description="Measured resource elements recovered by the FPGA",
             series=[dict(role="rx", key="rx_re_per_second", label="RX grid", color="#50ddbd")]),
        dict(id="errors", title="Grid error", unit="%",
             description="Known-grid error after common channel gain and delay measurement",
             series=[dict(role="rx", key="evm", label="EVM", color="#f7bd69", scale=100)]),
    ],
    nodes=dict(
        tx=[dict(label="Transmitted symbols", key="tx_symbols"), dict(label="DAC underflows", key="dac_underflows")],
        rx=[dict(label="Acquired symbols", key="rx_symbols"), dict(label="Without acquisition", key="rx_no_signal"),
            dict(label="Recovered resource elements", key="rx_re"), dict(label="ADC overflows", key="adc_overflows")]),
    counters=["tx_symbols", "rx_symbols", "rx_no_signal", "rx_re"],
    notes="Finite eight-symbol QPSK bursts exercise the FPGA lower PHY, including timing and carrier acquisition. "
          "Grid-domain diagnostics estimate common gain and delay before EVM. "
          "The 915 MHz laboratory waveform uses normal-CP OFDM symbols, with gaps between bursts; it does not provide a continuous RAN stream or cell attachment. "
          "Connect the RF paths specified by the release's compiled carrier configuration.",
)


def node_configs(config):
    attenuation = config.get("tx_attenuation_db", 24)
    if type(attenuation) not in (int, float) or not 0 <= attenuation <= 60:
        raise ValueError("TX attenuation must be 0–60 dB")
    return (dict(role="rx"),
            dict(role="tx", tx_attenuation_db=attenuation, armed=config["armed"]))
