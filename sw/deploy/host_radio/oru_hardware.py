#!/usr/bin/env python3
# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
"""Describe one O-RU bitstream to the RU daemon from its hardware handoff.

The HWH owns register addresses, clocks, status concatenations and interrupt
routing. The build's radio_build.json supplies the carrier's measured
antenna-to-trigger timing.
"""
import argparse
import json
from pathlib import Path
import sys
if sys.version_info >= (3, 11):
    import tomllib
else:
    import tomli as tomllib
import xml.etree.ElementTree as ET

sys.path.append(str(Path(__file__).resolve().parent.parent))  # Repository layout; a release is flat.
from oran_record import RX_RECORD_BYTES  # noqa: E402


# Block-design prefix, daemon role, carrier antenna count.
ROLES = (("tx", "downlink", "nof_antennas_dl"), ("rx", "uplink", "nof_antennas_ul"), ("prach", "prach", "nof_antennas_ul"))
BUILD_RECORD = "radio_build.json"
BUILD_FORMAT = "siderix-nr-oru-radio-build-v2"


def load_board(name):
    assert name in ("rfsoc4x2", "zcu208", "zcu216")
    return tomllib.loads(Path(__file__).with_name(name+".toml").read_text())


def connectors(contract, board=None):
    """The radio plan uses the first RF ports of each kind in the board map."""
    board=load_board("rfsoc4x2") if board is None else board
    result = {}
    for direction, kind in (("dl", "dac"), ("ul", "adc")):
        count = contract["carrier"][f"nof_antennas_{direction}"]
        names = [name for name, port in board["rfdc_ports"].items() if port["kind"] == kind]
        assert 0 < count <= 2, "the O-RU radio plan uses at most two ports per direction"
        result[direction] = names[:count]
    return result


def transport_rate(deployment):
    """The deployment selects one implemented physical transport, at build time."""
    rate = deployment["fronthaul"]["line_rate_mbps"]
    assert isinstance(rate, int), "line_rate_mbps is an integer"
    assert (rate, deployment["fronthaul_fec"]) == (25000, "off"), \
        "implemented O-RU deployment is 25G/off; the 100G/rs-fec integration is pending"
    assert deployment["fronthaul"]["autoneg"] is False, "O-RU links require forced rate"
    return rate // 1000


def transport_kernels(deployment):
    transport_rate(deployment)
    return [("oru", "nr_oru")]


def check_transport(hardware, deployment):
    network = hardware["network"]
    assert deployment["fronthaul_fec"] in network["fec_modes"], \
        f"fronthaul_fec {deployment['fronthaul_fec']} is unsupported by this bitstream"
    assert transport_rate(deployment) * 1000 == network["line_rate_mbps"], \
        "deployment line rate differs from this bitstream"


def build(hwh, contract, build_record=None):
    if contract is not None:
        assert build_record is not None and build_record.is_file(), f"O-RU needs a build's {BUILD_RECORD}"
        timing = json.loads(build_record.read_text())
        assert timing["format"] == BUILD_FORMAT, "unexpected radio build format"
        assert timing.get("selectable_bandwidths_mhz") == contract.get("selectable_bandwidths_mhz"), \
            "carrier profiles differ from the compiled radio"
        assert timing["phy_hz"] == contract["carrier"]["sample_rate_hz"], "radio build record is for another carrier"
        offsets = timing["trigger_offset_clocks"]
        rated_l2_mtu = timing["rated_l2_mtu"]
        assert type(rated_l2_mtu) is int and 0 < rated_l2_mtu <= 0xffff, "invalid rated_l2_mtu"
        assert set(offsets) == {role for _, role, _ in ROLES} and all(type(v) is int for v in offsets.values()), \
            "trigger_offset_clocks must give integer clocks for all radio roles"
    modules = {module.get("INSTANCE"): module for module in ET.parse(hwh).getroot().find("MODULES")}

    def module(name):
        if name not in modules:
            raise ValueError(f"HWH lacks {name}")
        return modules[name]

    def port(name, pin):
        return next(port for port in module(name).find("PORTS") if port.get("NAME") == pin)

    def parameter(name, key):
        return next(item.get("VALUE") for item in module(name).find("PARAMETERS") if item.get("NAME") == key)

    def interface_parameter(name, interface, key):
        bus = next(item for item in module(name).find("BUSINTERFACES") if item.get("NAME") == interface)
        return next(item.get("VALUE") for item in bus.findall("PARAMETER") if item.get("NAME") == key)

    processor, = (item for item in modules.values() if item.get("MODTYPE") == "zynq_ultra_ps_e")
    ranges = [item for item in processor.find("MEMORYMAP") if item.get("MEMTYPE") == "REGISTER"]
    blocks = {item.get("INSTANCE"): {"address": int(item.get("BASEVALUE"), 16),
                                     "size": int(item.get("HIGHVALUE"), 16) - int(item.get("BASEVALUE"), 16) + 1}
              for item in ranges}
    if len(blocks) != len(ranges):
        raise ValueError("a block has more than one register range")

    clock_hz = int(parameter("radio_timebase", "CLOCK_HZ"))
    if int(port("radio_timebase", "clk").get("CLKFREQUENCY")) != clock_hz:
        raise ValueError("radio_timebase counts a second that its clock does not have")

    # Follow only authored structural cells; never infer a bit from a name.
    def source(name, pin):
        connection, = port(name, pin).findall("CONNECTIONS/CONNECTION")
        return connection.get("INSTANCE"), connection.get("PORT")

    def leaves(name, pin, offset=0):
        kind = module(name).get("MODTYPE")
        if kind.startswith("siderix_zero_extend_"):
            return leaves(*source(name, "din"), offset)
        if kind == "xpm_cdc_gen":
            return leaves(*source(name, "src_in"), offset)
        if kind == "xlconcat":
            fields = {}
            for index in range(int(parameter(name, "NUM_PORTS"))):
                key = f"In{index}"
                fields.update(leaves(*source(name, key), offset))
                offset += int(port(name, key).get("LEFT")) - int(port(name, key).get("RIGHT")) + 1
            return fields
        p = port(name, pin)
        width = int(p.get("LEFT", "0")) - int(p.get("RIGHT", "0")) + 1
        return {(name, pin): (offset, width)}

    def block(name):
        if name not in blocks:
            raise ValueError(f"HWH lacks the {name} the carrier contract requires")
        return name

    if contract is None:
        assert not any(m.get("MODTYPE") in ("nr_oru", "usp_rf_data_converter") for m in modules.values()), \
            "the timing image contains no radio kernel or RFDC"
        description = {"format": "siderix-radio-timing-hardware-v1", "clock_hz": clock_hz, "blocks": blocks}
        assert int(parameter("eth_frame", "LENGTH_ENABLE")) == 1
        assert int(parameter("envelope", "PS_RECORD")) == 1, "PS DMA requires the shared packet-record envelope"
    else:
        assert timing["clock_hz"] == clock_hz, "trigger offsets use a different fabric clock"
        fields = leaves(*source("radio_arm", "gpio2_io_i"))
        def field(instance, pin, width):
            if fields.get((instance, pin), (None, None))[1] != width:
                raise ValueError(f"fabric status word lacks {width}-bit {instance}/{pin}")
            return fields[instance, pin][0]


        endpoints = []
        for prefix, role, ports in ROLES:
            for antenna in range(contract["carrier"][ports]):
                name = f"{prefix}{antenna}"
                module(f"{'rx' if prefix == 'prach' else prefix}{antenna}_sample")
                endpoint = {"role": role, "antenna": antenna}
                endpoints.append(endpoint)
        switch = 'radio_tdd_switch'
        switch_description = dict(block=block(switch), antennas=int(parameter(switch, 'ANTENNAS')),
            windows=int(parameter(switch, 'WINDOWS')), period_clocks=int(parameter(switch, 'PERIOD_CLOCKS')))
        assert switch_description['antennas'] >= contract['carrier']['nof_antennas_dl']
        alignment = {name: {"bit": bit, "width": width}
                     for (name, pin), (bit, width) in fields.items() if pin == "observed_phase"}
        # The phase counts the carrier's sample period in fabric clocks (oru_boundary.v PHASE_BITS).
        period, rest = divmod(clock_hz, contract["carrier"]["sample_rate_hz"])
        assert rest == 0 and all(item["width"] == max(1, (period - 1).bit_length()) for item in alignment.values()), \
            "alignment phase is not the carrier's sample-period phase"
        description = {"format": "siderix-nr-oru-hardware-v3", "clock_hz": clock_hz, "blocks": blocks,
                       "phy_hz": timing["phy_hz"],
                       "rated_l2_mtu": rated_l2_mtu,
                       "status": {"armed": field("radio_phase_epoch", "armed", 1),
                                  "time_valid": field("radio_timebase", "time_valid", 1)},
                       "timebase": {"command": block("radio_time_command"), "clock": block("radio_time_clock"),
                                    "tolerance_cycles": int(parameter("radio_timebase", "PPS_TOLERANCE_CYCLES"))},
                       "records": block("oru_records"), "tx_switch": switch_description,
                       "faults": [{"source": f"{name}/{pin}", "bit": bit, "width": width}
                                  for (name, pin), (bit, width) in fields.items()
                                  if pin not in ("observed_phase", "clipped") and (name, pin) not in
                                  (("radio_phase_epoch", "armed"), ("radio_timebase", "time_valid"), ("radio_fir_bank", "selection"))],
                       "endpoints": endpoints, "trigger_offset_clocks": offsets}
        if alignment:
            description["alignment_phase"] = alignment
        if "selectable_bandwidths_mhz" in timing:
            from oran_config import RF_BANDS, bandwidth_profiles
            profiles = bandwidth_profiles(contract)
            banks = timing["fir_set_bandwidths_mhz"]
            cell = "radio_fir_bank"
            assert len(banks) == len(profiles) == int(parameter(cell, "BANKS"))
            assert set(banks) == set(profiles) and banks[0] == contract["carrier"]["channel_bandwidth_mhz"]
            assert source(cell, "command") == ("radio_arm", "gpio_io_o")
            assert source("radio_phase_epoch", "request") == (cell, "accepted_arm")
            for antenna in range(2):
                for role in ("tx", "rx"):
                    lane = f"{role}{antenna}"
                    fir = f"{lane}_fir"
                    assert int(parameter(fir, "Coefficient_Sets")) == len(banks)
                    assert source(fir, "s_axis_config_tdata") == (cell, "config_data")
                    assert source(fir, "s_axis_config_tvalid") == (cell, f"{lane}_config_valid")
                    assert source(cell, f"{lane}_config_ready") == (fir, "s_axis_config_tready")
                    assert source(cell, f"{lane}_output") == (fir, "m_axis_data_tvalid")
            description["fir_selection"] = dict(status_bit=field(cell, "selection", 3),
                request_bit=int(parameter(cell, "REQUEST_BIT")), bank_lsb=int(parameter(cell, "BANK_LSB")))
            description["center_freq_hz"] = contract["carrier"]["center_freq_hz"]
            description["scs_khz"] = contract["carrier"]["scs_khz"]
            description["bandwidth_profiles"] = [
                dict(channel_bandwidth_mhz=width, n_rb=profile["carrier"]["n_rb"],
                     config=f"profiles/{width}MHz.json", deployment="ru_deployment.json", fir_bank=banks.index(width))
                for width, profile in profiles.items()]
            band = contract["carrier"]["band"]
            if band in RF_BANDS:
                _, _, low_mhz, high_mhz = RF_BANDS[band]
                description["rf_passband_hz"] = [low_mhz * 1_000_000, high_mhz * 1_000_000]
        # A sticky `clipped` pin is a warning: reported once when it rises, never a fault.
        warnings = [{"source": f"{name}/{pin}", "bit": bit, "width": width} for (name, pin), (bit, width) in fields.items() if pin == "clipped"]
        if warnings:
            description["warnings"] = warnings
        kernels = [item for item in modules.values() if item.get("MODTYPE") == "nr_oru"]
        assert len(kernels) == 1, "one nr_oru is required"
        # Compiled four-chain ABI: independent PRACH cadence intakes.
        dedicated = {f"rx{antenna}_prach_{signal}" for antenna in range(2) for signal in ("tdata", "tvalid")}
        present = dedicated & {pin.get("NAME") for pin in kernels[0].findall("PORTS/PORT")}
        assert not present or present == dedicated, "incomplete dedicated PRACH intake ports"
        # A hand top may preserve the old external ADC pins and fan out inside.
        # Its design must then export this metadata-only IP/HWH declaration.
        declared = kernels[0].find("PARAMETERS/PARAMETER[@NAME='PRACH_SHARES_ENGINE']")
        if declared is not None:
            assert declared.get("VALUE") in ("0", "1"), "PRACH_SHARES_ENGINE must be 0 or 1"
            assert not present or declared.get("VALUE") == "0", "PRACH_SHARES_ENGINE conflicts with dedicated PRACH intakes"
        description["prach_shares_engine"] = declared.get("VALUE") == "1" if declared is not None else not bool(present)
        for key in ("C_DATA_INTERFACE_TYPE", "C_USE_RX_CUT_THROUGH", "C_USE_TX_CUT_THROUGH"):
            assert int(parameter("oru_records", key)) == 0, "record FIFO requires AXI-Lite store-and-forward"
    block("eth_csr")
    if "eth_csr" in blocks:
        description["fronthaul"] = {"role": "fronthaul", "transport": "eth_csr"}
        pcs, = (item for item in modules.values() if item.get("MODTYPE") in ("xxv_ethernet", "cmac_usplus"))
        rsfec = [sum(item.get("MODTYPE") == kind for item in modules.values())
                 for kind in ("rsfec25_tx", "rsfec25_rx")]
        vendor_fec = "INCLUDE_RSFEC_LOGIC" if pcs.get("MODTYPE") == "xxv_ethernet" else "INCLUDE_RS_FEC"
        assert int(parameter(pcs.get("INSTANCE"), vendor_fec)) == 0, \
            f"vendor PCS RS-FEC {pcs.get('MODTYPE')}/{vendor_fec} is license-refused"
        rate = int(float(parameter(pcs.get("INSTANCE"), "LINE_RATE")) * 1000)
        assert rate == 25000, "the xxv PCS construction requires 25G"
        if int(parameter("eth_csr", "RS_FEC")):
            assert rsfec == [1, 1], "Siderix RS-FEC requires one rsfec25_tx and one rsfec25_rx per port"
            fec_modes = ["rs-fec"]
        else:
            assert rsfec == [0, 0], "FEC-off requires no RS-FEC kernels"
            assert not any(m.get("MODTYPE") == "radio_eth_fec" for m in modules.values()), "FEC-off has no FEC bridge"
            fec_modes = ["off"]
        width = 128
        assert float(parameter("eth_phy", "LINE_RATE")) == rate / 1000 * 66 / 64, "PCS/GT line rate mismatch"
        assert int(parameter("eth_phy", "DATA_WIDTH")) == width, "PCS/GT data width mismatch"
        assert int(parameter("eth_csr", "RS_FEC")) == (fec_modes == ["rs-fec"]), "CSR FEC capability mismatch"
        dma = block("oru_dma")
        assert int(parameter(dma, "C_INCLUDE_SG")) == 1
        assert int(parameter(dma, "C_INCLUDE_MM2S")) == 1
        assert int(parameter(dma, "C_INCLUDE_S2MM")) == 1
        assert int(parameter(dma, "C_INCLUDE_MM2S_DRE")) == 1
        assert int(port(dma, "s_axi_lite_aclk").get("CLKFREQUENCY")) == clock_hz
        description["network"] = {
            "fec_modes": fec_modes, "line_rate_mbps": rate,
            "dma": dma, "transport": "eth_csr", "clock_hz": clock_hz,
            "address_width": int(parameter(dma, "C_M_AXI_SG_ADDR_WIDTH")),
            "length_width": int(parameter(dma, "C_SG_LENGTH_WIDTH")),
            "tx_width": int(parameter(dma, "C_M_AXIS_MM2S_TDATA_WIDTH")),
            "rx_width": int(parameter(dma, "C_S_AXIS_S2MM_TDATA_WIDTH")),
            }
        # The network frame stage's limit is the packet bound. In the radio image nr_oru
        # relays each processor-bound frame, prefixed, into a second whole-frame stage
        # in front of S2MM, which must hold that record whole.
        def frame_bytes(name):
            return int(parameter(name, "FRAME_BEATS")) * int(interface_parameter(name, "m_fronthaul", "TDATA_NUM_BYTES"))
        if contract is not None:
            assert frame_bytes("ps_frame") >= RX_RECORD_BYTES + frame_bytes("eth_frame"), "ps_frame cuts a host record"
        payload = frame_bytes("eth_frame") - 18
        description["network"].update(host_payload=payload, max_ethernet_payload=payload)
        if "eth_phc" in blocks:
            concat, pin = source(processor.get("INSTANCE"), "pl_ps_irq0")
            for _ in range(len(modules)):
                if not module(concat).get("MODTYPE").startswith("siderix_zero_extend_"): break
                concat, pin = source(concat, "din")
            assert module(concat).get("MODTYPE") == "xlconcat"
            irq_fields = leaves(concat, pin)
            assert irq_fields.get(("eth_phc", "irq"), (None, None))[1] == 1, "HWH lacks the PHC interrupt connection"
            routes = {}
            for index in range(int(parameter(concat, "NUM_PORTS"))):
                key = f"In{index}"
                for leaf in leaves(*source(concat, key)):
                    routes[leaf] = "/".join(source(concat, key))
            description["network"].update(phc="eth_phc", phc_irq=irq_fields["eth_phc", "irq"][0],
                phc_irq_concat=concat, phc_irq_source=routes["eth_phc", "irq"],
                tx_irq=routes[dma, "mm2s_introut"], rx_irq=routes[dma, "s2mm_introut"],
                reg_names=["eth", "phc"], interrupt_names=["phc"])
            if "clockmatrix_i2c" in blocks:
                assert irq_fields.get(("clockmatrix_i2c", "iic2intc_irpt"), (None, None))[1] == 1, \
                    "HWH lacks the clockmatrix_i2c interrupt connection"
                description["clockmatrix_i2c"] = {
                    "block": "clockmatrix_i2c",
                    "address": blocks["clockmatrix_i2c"]["address"],
                    "size": blocks["clockmatrix_i2c"]["size"],
                    "irq": irq_fields["clockmatrix_i2c", "iic2intc_irpt"][0],
                    "irq_concat": concat,
                    "irq_source": routes["clockmatrix_i2c", "iic2intc_irpt"],
                    "clock_hz": int(port("clockmatrix_i2c", "s_axi_aclk").get("CLKFREQUENCY")),
                    "pins": {"scl": "AW13", "sda": "AR13"},
                }


    description['uplink_grant_capacity'] = 42  # Ring source UL_POSITIONS; per kind and antenna.
    return description


def main(argv=None):
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("hwh", type=Path)
    parser.add_argument("--carrier", type=Path, default=Path(__file__).resolve().parents[2] / "ru/ru_config.json")
    parser.add_argument("--build-record", type=Path, required=True)
    parser.add_argument("--out", type=Path, default=Path("oru_hardware.json"))
    args = parser.parse_args(argv)
    args.out.write_text(json.dumps(build(args.hwh, json.loads(args.carrier.read_text()), args.build_record), indent=2) + "\n")


if __name__ == "__main__":
    main()
