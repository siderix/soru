# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# ZCU216 (XCZU49DR-FFVF1760-2-E) Vivado project setup (SFP0 Bank 128 Ch0 X0Y4, REFCLK1).
set _bdir [file dirname [file normalize [info script]]]
if {![info exists repo_root]} { set repo_root [file normalize [file join $_bdir .. .. ..]] }
if {![info exists build_dir]} { set build_dir [file normalize [file join $repo_root build zcu216]] }
source [file join $repo_root scripts common_project.tcl]

soru_create_board_project \
    $repo_root \
    $build_dir \
    zcu216 \
    xczu49dr-ffvf1760-2-e \
    xilinx.com:zcu216:part0:2.0 \
    {X0Y4} \
    X0Y4 \
    X0Y4 \
    {X0Y4 clk1} \
    {zcu216_tx_switch.xdc ptp_clock_cdc.tcl board_clocks.xdc}
