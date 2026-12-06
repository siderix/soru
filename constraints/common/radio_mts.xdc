# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
create_clock -period 8.138020833333334 -name radio_mts_pl_clock [get_ports {radio_ref_clk_p}]
set_input_delay -clock [get_clocks radio_mts_pl_clock] -min -add_delay 0.813802 [get_ports {radio_sysref_clk_p}]
set_input_delay -clock [get_clocks radio_mts_pl_clock] -max -add_delay 0.844802 [get_ports {radio_sysref_clk_p}]
