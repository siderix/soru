# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# RealDigital RFSoC 4x2 V3I1 schematic, sheet "PL GTY" (page 26):
# QSFP28 lane 1 uses split channels on GTY Quad 128:
#   TX1 = ch0 X0Y4 (Y35/Y36), RX1 = ch3 X0Y7 (R38/R39).
# MGTREFCLK0_128 (AA33/AA34, Si5395 156.25 MHz) and QSFP28 module sidebands
# (AL21/AN22/AK22) are constrained by rfsoc4x2.toml (rfsoc4x2_qsfp100g.xdc).
set_property PACKAGE_PIN Y35 [get_ports qsfp_tx_p]
set_property PACKAGE_PIN Y36 [get_ports qsfp_tx_n]
set_property PACKAGE_PIN R38 [get_ports qsfp_rx_p]
set_property PACKAGE_PIN R39 [get_ports qsfp_rx_n]
