# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# ZCU216 (XCZU49DR-FFVF1760-2-E) UG1390, Vivado 2025.2 part0_pins.xml and board XDCs.
# Bank 128 Ch0 (GTYE4_CHANNEL_X0Y4) = SFP0; REFCLK1 = 8A34001 Q11_OUT; REFCLK0 = 8A34001 CLK5_IN.
set_property PACKAGE_PIN Y34 [get_ports qsfp_refclk_clk_p]
set_property PACKAGE_PIN Y35 [get_ports qsfp_refclk_clk_n]
set_property PACKAGE_PIN V38 [get_ports qsfp_tx_p]
set_property PACKAGE_PIN V39 [get_ports qsfp_tx_n]
set_property PACKAGE_PIN AC41 [get_ports qsfp_rx_p]
set_property PACKAGE_PIN AC42 [get_ports qsfp_rx_n]
set_property PACKAGE_PIN AA36 [get_ports recovery_p]
set_property PACKAGE_PIN AA37 [get_ports recovery_n]
set_property PACKAGE_PIN E10 [get_ports radio_ref_clk_p]
set_property PACKAGE_PIN E9 [get_ports radio_ref_clk_n]
set_property PACKAGE_PIN H30 [get_ports cleaned_clock_p]
set_property PACKAGE_PIN G30 [get_ports cleaned_clock_n]
set_property PACKAGE_PIN AY22 [get_ports lmk_reference_p]
set_property PACKAGE_PIN BA22 [get_ports lmk_reference_n]
# Bank 89 is HD: input-only LVDS_25 with external termination (no DIFF_TERM_ADV on HDIO).
set_property IOSTANDARD LVDS_25 [get_ports {radio_ref_clk_p radio_ref_clk_n}]
# Bank 67 (cleaned_clock) and Bank 66 (lmk_reference) are HP banks; Bank 66 VADJ_FMC must be 1.8 V (bench gate).
set_property IOSTANDARD LVDS [get_ports {cleaned_clock_p cleaned_clock_n lmk_reference_p lmk_reference_n}]
set_property PACKAGE_PIN K16 [get_ports sfp_tx_disable_b]
set_property IOSTANDARD LVCMOS18 [get_ports sfp_tx_disable_b]
set_property PACKAGE_PIN G10 [get_ports {clock_spi_select[0]}]
set_property PACKAGE_PIN H11 [get_ports {clock_spi_select[1]}]
set_property IOSTANDARD LVCMOS18 [get_ports {clock_spi_select[*]}]
# Bank 89 HDGC has no adjacent CMT. Shared hdgc.tcl applies ANY_CMT_COLUMN after link.
