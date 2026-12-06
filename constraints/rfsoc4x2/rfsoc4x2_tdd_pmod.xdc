# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# RFSoC 4x2 PMOD0 2x6 header (Bank 64 LVCMOS18 -> 3.3 V via NVT2008):
# Top row (active-high TX):    PMOD0_0 (pin 1, AF16) = Ch 0, PMOD0_1 (pin 2, AG17) = Ch 1
# Bottom row (complementary):  PMOD0_4 (pin 7, AF15) = Ch 0_N, PMOD0_5 (pin 8, AF17) = Ch 1_N
set_property PACKAGE_PIN AF16 [get_ports "PMOD0_0"]
set_property PACKAGE_PIN AG17 [get_ports "PMOD0_1"]
set_property PACKAGE_PIN AF15 [get_ports "PMOD0_4"]
set_property PACKAGE_PIN AF17 [get_ports "PMOD0_5"]
set_property IOSTANDARD LVCMOS18 [get_ports {PMOD0_0 PMOD0_1 PMOD0_4 PMOD0_5}]
set_property PULLTYPE PULLDOWN [get_ports {PMOD0_0 PMOD0_1}]
set_property PULLTYPE PULLUP   [get_ports {PMOD0_4 PMOD0_5}]
set tr_switch_pads [get_ports {PMOD0_0 PMOD0_1 PMOD0_4 PMOD0_5}]
set tr_switch_regs [filter [all_fanin -flat -startpoints_only -only_cells -to $tr_switch_pads] {IS_SEQUENTIAL == 1}]
set_max_delay -datapath_only -from $tr_switch_regs -to $tr_switch_pads 50.0
