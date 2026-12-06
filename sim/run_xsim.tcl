# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Standalone Vivado Xsim simulation driver for soru.
#
# Usage:
#   vivado -mode batch -nojournal -nolog -source sim/run_xsim.tcl \
#     -tclargs <test_name> <work_dir> [wave:0|1]
#
# Supported test_name values:
#   oru_core          - Unified shared-PRACH full O-RU core + Xilinx xfft:9.1 + oran_rx_metadata
#   oru_boundary      - RF sample grid, TX/RX aligner, DAC/ADC boundary & faults
#   mac25             - 25GbE MAC payload, FCS, and IEEE 1588v2 hardware timestamps
#   phc               - Precision Hardware Clock & radio timebase synchronization
#   timing_monitor    - Cross-clock frequency & lock monitor
#   synce_clock_route - SyncE recovered clock divider & ClockMatrix forwarding

set sim_dir   [file dirname [file normalize [info script]]]
set repo_root [file normalize [file join $sim_dir ..]]
set rtl_dir   [file join $repo_root rtl]
set tr_dir    [file join $rtl_dir transport]
set eth_dir   [file join $tr_dir eth25g]
set vend_dir  [file join $eth_dir vendor]

if {[llength $argv] < 2} {
    error "Usage: run_xsim.tcl <oru_core|oru_boundary|mac25|phc|timing_monitor|synce_clock_route> <work_dir> [wave:0|1]"
}

set test_name [lindex $argv 0]
set work_dir  [file normalize [lindex $argv 1]]
set save_wave [expr {[llength $argv] >= 3 ? [lindex $argv 2] : 0}]
set part      xczu48dr-fsvg1517-2-e

set proj_dir [file join $work_dir $test_name]
if {[file exists $proj_dir]} { file delete -force $proj_dir }
file mkdir $proj_dir

create_project sim_${test_name} $proj_dir -part $part -force
set_property target_language Verilog [current_project]

switch -- $test_name {
    oru_core -
    oru_core_fft {
        set_property XPM_LIBRARIES {XPM_FIFO XPM_CDC} [current_project]
        source [file join $repo_root scripts vendor_xfft.tcl]
        soru_ensure_xfft simulation

        create_ip -name axis_dwidth_converter -vendor xilinx.com -library ip -version 1.1 -module_name eth_rx_dwidth
        set_property -dict [list \
            CONFIG.S_TDATA_NUM_BYTES 64 \
            CONFIG.M_TDATA_NUM_BYTES 32 \
            CONFIG.HAS_TKEEP 1 \
            CONFIG.HAS_TLAST 1 \
            CONFIG.HAS_MI_TKEEP 1 \
        ] [get_ips eth_rx_dwidth]
        generate_target simulation [get_ips eth_rx_dwidth]

        set core_dir [file join $rtl_dir core]
        set manifest [file join $core_dir oru_core.f]
        set core_files {}
        set mfh [open $manifest r]
        while {[gets $mfh line] >= 0} {
            set trimmed [string trim $line]
            if {$trimmed eq "" || [string match "#*" $trimmed]} { continue }
            lappend core_files [file join $core_dir $trimmed]
        }
        close $mfh
        if {![llength $core_files]} { error "Empty core RTL manifest: $manifest" }
        set hdr_vh [file join $tr_dir oran_contract.vh]
        add_files -norecurse [list [file join $tr_dir oran_rx_metadata.v] $hdr_vh]
        set_property file_type {Verilog Header} [get_files $hdr_vh]
        set added_core [add_files -norecurse $core_files]
        set_property file_type SystemVerilog $added_core
        add_files -fileset sim_1 -norecurse [file join $sim_dir tb_oru_core.sv]
        set_property include_dirs $tr_dir [current_fileset]
        set_property include_dirs $tr_dir [get_filesets sim_1]
        if {$test_name eq "oru_core_fft"} {
            set_property -name xsim.simulate.xsim.more_options -value {-testplusarg FULL_FFT} -objects [get_filesets sim_1]
        }
        set top tb_oru_core
        set pass_glob {*PASS tb_oru_core:*}
    }
    oru_boundary {
        set_property XPM_LIBRARIES {XPM_CDC} [current_project]
        add_files -norecurse [list [file join $tr_dir oru_boundary.v]]
        set_property include_dirs $tr_dir [get_filesets sources_1]
        add_files -fileset sim_1 -norecurse [file join $sim_dir tb_oru_boundary.sv]
        set top oru_boundary_tb
        set pass_glob {*PASS *}
    }
    mac25 {
        set_property XPM_LIBRARIES {XPM_CDC XPM_FIFO} [current_project]
        set hdr_vh [file join $tr_dir oran_contract.vh]
        add_files -norecurse [concat [list \
            [file join $eth_dir radio_eth_mac25.v] \
            [file join $eth_dir radio_eth_phc.v] \
            [file join $tr_dir radio_eth_rx_pack.v] \
            [file join $tr_dir radio_eth_frame.v] \
            $hdr_vh] [glob [file join $vend_dir *.v]]]
        set_property file_type {Verilog Header} [get_files $hdr_vh]
        set_property include_dirs $tr_dir [current_fileset]
        set_property include_dirs $tr_dir [get_filesets sim_1]
        add_files -fileset sim_1 -norecurse [file join $sim_dir tb_mac25.sv]
        set_property generic LINE_RATE=25 [get_filesets sim_1]
        set top mac25_tb
        set pass_glob {*PASS MAC payload/FCS and PTP metadata:*}
    }
    phc {
        set_property XPM_LIBRARIES {XPM_CDC XPM_FIFO} [current_project]
        set hdr_vh [file join $tr_dir oran_contract.vh]
        add_files -norecurse [list \
            [file join $eth_dir radio_eth_phc.v] \
            [file join $tr_dir timebase.v] \
            [file join $vend_dir ptp_clock.v] \
            [file join $vend_dir ptp_clock_cdc.v] \
            $hdr_vh]
        set_property file_type {Verilog Header} [get_files $hdr_vh]
        set_property include_dirs $tr_dir [current_fileset]
        set_property include_dirs $tr_dir [get_filesets sim_1]
        add_files -fileset sim_1 -norecurse [file join $sim_dir tb_phc.sv]
        set top phc_tb
        set pass_glob {*PASS PHC:*}
    }
    timing_monitor {
        set_property XPM_LIBRARIES {XPM_CDC} [current_project]
        add_files -norecurse [file join $tr_dir timing_monitor.v]
        add_files -fileset sim_1 -norecurse [file join $sim_dir tb_timing_monitor.sv]
        set top timing_monitor_tb
        set pass_glob {*PASS timing monitor*}
    }
    synce_clock_route {
        add_files -norecurse [file join $rtl_dir boards zcu208 synce_clock_route.v]
        add_files -fileset sim_1 -norecurse [file join $sim_dir tb_synce_clock_route.sv]
        set top synce_clock_route_tb
        set pass_glob {*PASS SyncE forwarding:*}
    }
    default {
        error "Unknown test '$test_name'"
    }
}

set_property top $top [get_filesets sim_1]
if {$save_wave} {
    set_property xsim.elaborate.debug_level typical [get_filesets sim_1]
    set_property xsim.simulate.log_all_signals true [get_filesets sim_1]
} else {
    set_property xsim.elaborate.debug_level off [get_filesets sim_1]
}
set_property xsim.simulate.runtime all [get_filesets sim_1]

launch_simulation
close_sim

set log_file [file join $proj_dir sim_${test_name}.sim sim_1 behav xsim simulate.log]
set fh [open $log_file r]
set result [read $fh]
close $fh

puts "----- Xsim output ($test_name) -----"
puts $result
puts "------------------------------------"

if {![string match $pass_glob $result] || [string match {*Fatal:*} $result] || [string match {*ERROR:*} $result]} {
    close_project
    error "Xsim test '$test_name' FAILED (see $log_file)"
}

close_project
puts "XSIM TEST PASSED: $test_name"
exit 0
