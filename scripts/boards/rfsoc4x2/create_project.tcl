# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# RealDigital RFSoC 4x2 (XCZU48DR-FFVG1517-2-E) Vivado project setup.
# QSFP28 Lane 1 uses split GTY Quad 128 channels: TX1 = X0Y4 (Y35/Y36), RX1 = X0Y7 (R38/R39), REFCLK0 (AA33/AA34).
set _bdir [file dirname [file normalize [info script]]]
if {![info exists repo_root]} { set repo_root [file normalize [file join $_bdir .. .. ..]] }
if {![info exists build_dir]} { set build_dir [file normalize [file join $repo_root build rfsoc4x2]] }
source [file join $repo_root scripts common_project.tcl]

soru_create_board_project \
    $repo_root \
    $build_dir \
    rfsoc4x2 \
    xczu48dr-ffvg1517-2-e \
    realdigital.org:rfsoc4x2:part0:1.0 \
    {X0Y4 X0Y7} \
    X0Y4 \
    X0Y7 \
    {X0Y4 clk0 X0Y7 clk0} \
    {rfsoc4x2_tdd_pmod.xdc ptp_clock_cdc.tcl}
