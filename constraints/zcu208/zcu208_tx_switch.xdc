# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
set_property PACKAGE_PIN A9 [get_ports {DACIO_00[0]}]
set_property PACKAGE_PIN A10 [get_ports {DACIO_01[0]}]
set_property IOSTANDARD LVCMOS18 [get_ports {DACIO_00[0] DACIO_01[0]}]
set tr_switch_pads [get_ports {DACIO_00[0] DACIO_01[0]}]
set tr_switch_regs [filter [all_fanin -flat -startpoints_only -only_cells -to $tr_switch_pads] {IS_SEQUENTIAL == 1}]
set_max_delay -datapath_only -from $tr_switch_regs -to $tr_switch_pads 50.0
