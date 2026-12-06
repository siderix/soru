# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Unified standalone Vivado build entry point for the 5G NR O-RU.
#
# Usage:
#   vivado -mode batch -nojournal -nolog -source scripts/build_bitstream.tcl \
#     -tclargs <board> <output_dir> [stage] [timing_profile] [ip_cache_dir]
#
# Arguments:
#   board          : zcu208 | zcu216 | rfsoc4x2
#   output_dir     : Build output directory (created if missing)
#   stage          : validate | synth | route | bitstream (default: bitstream)
#   timing_profile : default | aggressive | congestion    (default: default)
#   ip_cache_dir   : Optional persistent Vivado IP cache directory

set script_dir [file dirname [file normalize [info script]]]
set repo_root  [file normalize [file join $script_dir ..]]

if {[llength $argv] < 2} {
    error "Usage: build_bitstream.tcl <zcu208|zcu216|rfsoc4x2> <output_dir> [validate|synth|route|bitstream] [default|aggressive|congestion] [ip_cache_dir]"
}

set board          [lindex $argv 0]
set build_dir      [file normalize [lindex $argv 1]]
set stage          [expr {[llength $argv] >= 3 && [lindex $argv 2] ne "" ? [lindex $argv 2] : "bitstream"}]
set timing_profile [expr {[llength $argv] >= 4 && [lindex $argv 3] ne "" ? [lindex $argv 3] : "default"}]
set ip_cache_dir   [expr {[llength $argv] >= 5 && [lindex $argv 4] ne "" ? [file normalize [lindex $argv 4]] : ""}]

if {$board ni {zcu208 zcu216 rfsoc4x2}} {
    error "Unsupported board '$board' (expected: zcu208, zcu216, rfsoc4x2)"
}
if {$stage ni {validate synth route bitstream}} {
    error "Unsupported stage '$stage' (expected: validate, synth, route, bitstream)"
}

set part_map [dict create \
    zcu208   xczu48dr-fsvg1517-2-e \
    zcu216   xczu49dr-ffvf1760-2-e \
    rfsoc4x2 xczu48dr-ffvg1517-2-e \
]
set part [dict get $part_map $board]

set max_threads [expr {[info exists ::env(VIVADO_THREADS)] ? $::env(VIVADO_THREADS) : 8}]
set jobs        [expr {[info exists ::env(VIVADO_JOBS)]    ? $::env(VIVADO_JOBS)    : 16}]
set_param general.maxThreads $max_threads

file mkdir $build_dir
source [file join $script_dir package_ips.tcl]
source [file join $script_dir impl_flow.tcl]

puts "=== O-RU Build: board=$board part=$part stage=$stage timing_profile=$timing_profile ==="
puts "=== Repo: $repo_root | Output: $build_dir ==="

# 1. Package unified shared-PRACH O-RU core (nr_oru) + 25GbE MAC/PHC IPs from local RTL
soru_package_all_ips $repo_root $build_dir $part

# 2. Create board Vivado project, GTY IP, constraints, and loose RTL
source [file join $script_dir boards $board create_project.tcl]

if {$ip_cache_dir ne ""} {
    file mkdir $ip_cache_dir
    config_ip_cache -use_cache_location $ip_cache_dir
    set_property IP_CACHE_PERMISSIONS {read write} [current_project]
}

# 3. Create & validate block design wired to unified nr_oru core
source [file join $script_dir boards $board create_bd.tcl]

if {$stage eq "validate"} {
    puts "Block design validated cleanly for $board (stage=validate)."
    close_project
    exit 0
}

# 4. Synthesis, implementation, timing optimization, signoff gates, and optional bitstream
soru_implement $repo_root $build_dir $board $stage $timing_profile $jobs
close_project
puts "=== O-RU Build Complete ($board / $stage) ==="
exit 0
