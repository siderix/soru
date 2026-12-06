# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# ZCU208 REV-A01 XTP653 sheets 5, 7, 8, 36, 67 and RDF0605 reference XDC.
# CLK104 A02 XTP635 sheets 3-4: E15/E16 terminate at LMK CLKin2.
set_property PACKAGE_PIN Y31 [get_ports qsfp_refclk_clk_p]
set_property PACKAGE_PIN Y32 [get_ports qsfp_refclk_clk_n]
set_property PACKAGE_PIN Y35 [get_ports qsfp_tx_p]
set_property PACKAGE_PIN Y36 [get_ports qsfp_tx_n]
set_property PACKAGE_PIN AA38 [get_ports qsfp_rx_p]
set_property PACKAGE_PIN AA39 [get_ports qsfp_rx_n]
set_property PACKAGE_PIN AA33 [get_ports recovery_p]
set_property PACKAGE_PIN AA34 [get_ports recovery_n]
set_property PACKAGE_PIN B8 [get_ports radio_ref_clk_p]
set_property PACKAGE_PIN B7 [get_ports radio_ref_clk_n]
set_property PACKAGE_PIN H22 [get_ports cleaned_clock_p]
set_property PACKAGE_PIN G22 [get_ports cleaned_clock_n]
set_property PACKAGE_PIN M20 [get_ports lmk_reference_p]
set_property PACKAGE_PIN L21 [get_ports lmk_reference_n]
# Bank 87 is HD: input-only LVDS_25, with board resistor R919 (100 ohm).
# RDF0605's LVDS declaration is incompatible with this bank; AMD's CLK104
# example and RFSoC DS926 specify LVDS_25. Do not enable internal termination.
set_property IOSTANDARD LVDS_25 [get_ports {radio_ref_clk_p radio_ref_clk_n}]
# HD I/O does not support a DIFF_TERM_ADV property, including TERM_NONE.
set_property IOSTANDARD LVDS [get_ports {cleaned_clock_p cleaned_clock_n lmk_reference_p lmk_reference_n}]
# Bank 67 VADJ_FMC must be 1.8 V for the LVDS output. This is a bench gate.
set_property PACKAGE_PIN AT20 [get_ports sfp_tx_disable_b]
set_property PACKAGE_PIN C11 [get_ports {clock_spi_select[0]}]
set_property PACKAGE_PIN B12 [get_ports {clock_spi_select[1]}]
set_property IOSTANDARD LVCMOS12 [get_ports {sfp_tx_disable_b clock_spi_select[*]}]
# timing_zcu208.tcl constrains the profile's radio input; MMCM clocks derive from it.
# HDGC has no adjacent CMT. UG572 Global Clock Inputs requires the HDIO BUFG
# to reach the MMCM through another clock region; ANY_CMT_COLUMN retains
# dedicated global clock routing (UG949), unlike CLOCK_DEDICATED_ROUTE FALSE.
# Shared hdgc.tcl author applies this after link, from the radio reference port.
