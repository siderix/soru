# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# The external-GT example constrains the board reference at 156.25 MHz.
create_clock -name qsfp_refclk -period 6.400 [get_ports qsfp_refclk_clk_p]
# Reproduce gtwizard_ultrascale 1.7's reset-controller exceptions outside the
# IP scope: first D stages and every asynchronous reset pin of its reset
# synchronizers. Subsequent synchronizer D stages remain timed. XPM supplies
# the constraints for our other crossings.
set_false_path -to [get_pins -hier -filter {NAME =~ */reset_control/*/i_in_meta_reg/D}]
set_false_path -to [get_pins -hier -filter {NAME =~ */reset_control/*/rst_in_meta_reg/D}]
set_false_path -to [get_pins -of_objects [get_cells -hier -filter \
    {NAME =~ */reset_control/*/rst_in_*_reg}] -filter {REF_PIN_NAME == PRE || REF_PIN_NAME == CLR}]
