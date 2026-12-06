# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Standalone post-place / post-route timing closure script for an existing checkpoint.
#
# Usage:
#   vivado -mode batch -nojournal -nolog -source scripts/timing_closure.tcl \
#     -tclargs <input.dcp> <output_dir> [write_bit:0|1] [max_passes:3]

set script_dir [file dirname [file normalize [info script]]]
source [file join $script_dir impl_flow.tcl]

if {[llength $argv] < 2} {
    error "Usage: timing_closure.tcl <input.dcp> <output_dir> [write_bit:0|1] [max_passes:3]"
}
set in_dcp     [file normalize [lindex $argv 0]]
set out_dir    [file normalize [lindex $argv 1]]
set write_bit  [expr {[llength $argv] >= 3 ? [lindex $argv 2] : 0}]
set max_passes [expr {[llength $argv] >= 4 ? [lindex $argv 3] : 3}]

file mkdir $out_dir
open_checkpoint $in_dcp

set directives {AggressiveExplore AggressiveFanoutOpt AlternateFlowWithRetiming}
set wns [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
puts [format "Initial checkpoint WNS = %.3f ns" $wns]

for {set pass 0} {$pass < $max_passes && $wns < 0.0} {incr pass} {
    set dir [lindex $directives [expr {$pass % [llength $directives]}]]
    puts [format "Pass %d/%d: phys_opt_design -directive %s" [expr {$pass + 1}] $max_passes $dir]
    phys_opt_design -directive $dir
    set wns [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
    puts [format "  After phys_opt (%s): WNS = %.3f ns" $dir $wns]
    if {$wns < 0.0} {
        puts "  Running route_design -tns_cleanup"
        route_design -tns_cleanup
        set wns [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
        puts [format "  After tns_cleanup: WNS = %.3f ns" $wns]
    }
}

soru_write_signoff_reports [file join $out_dir artifacts] $write_bit 0.0
exit 0
