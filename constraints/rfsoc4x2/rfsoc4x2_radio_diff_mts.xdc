# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
set_property PACKAGE_PIN AN11     [get_ports radio_ref_clk_p]
set_property PACKAGE_PIN AP11     [get_ports radio_ref_clk_n]
set_property IOSTANDARD  LVDS     [get_ports {radio_ref_clk_p radio_ref_clk_n}]
set_property DIFF_TERM_ADV TERM_NONE [get_ports {radio_ref_clk_p radio_ref_clk_n}]
set_property PACKAGE_PIN AP18     [get_ports radio_sysref_clk_p]
set_property PACKAGE_PIN AR18     [get_ports radio_sysref_clk_n]
set_property IOSTANDARD  LVDS     [get_ports {radio_sysref_clk_p radio_sysref_clk_n}]
set_property DIFF_TERM_ADV TERM_NONE [get_ports {radio_sysref_clk_p radio_sysref_clk_n}]
