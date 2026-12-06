# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# XM655 J44 pins 1/3 (1.8 V) + ZCU216 PMOD0 J46 (3.3 V via TI TXS0108E):
# Top row (active-high TX):    PMOD0_0 (pin 1, G15) = Ch 0, PMOD0_1 (pin 2, G16) = Ch 1
# Bottom row (complementary):  PMOD0_4 (pin 7, G13) = Ch 0_N, PMOD0_5 (pin 8, H13) = Ch 1_N
set_property PACKAGE_PIN F13 [get_ports {DACIO_00[0]}]
set_property PACKAGE_PIN F14 [get_ports {DACIO_01[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {DACIO_00[0] DACIO_01[0]}]
set_property PACKAGE_PIN G15 [get_ports {PMOD0_0[0]}]
set_property PACKAGE_PIN G16 [get_ports {PMOD0_1[0]}]
set_property PACKAGE_PIN G13 [get_ports {PMOD0_4[0]}]
set_property PACKAGE_PIN H13 [get_ports {PMOD0_5[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {PMOD0_0[0] PMOD0_1[0] PMOD0_4[0] PMOD0_5[0]}]
set_property PULLTYPE PULLDOWN [get_ports {PMOD0_0[0] PMOD0_1[0]}]
set_property PULLTYPE PULLUP   [get_ports {PMOD0_4[0] PMOD0_5[0]}]
set tr_switch_pads [get_ports {DACIO_00[0] DACIO_01[0] PMOD0_0[0] PMOD0_1[0] PMOD0_4[0] PMOD0_5[0]}]
set tr_switch_regs [filter [all_fanin -flat -startpoints_only -only_cells -to $tr_switch_pads] {IS_SEQUENTIAL == 1}]
set_max_delay -datapath_only -from $tr_switch_regs -to $tr_switch_pads 50.0
