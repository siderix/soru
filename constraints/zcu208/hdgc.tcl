# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# ZCU208 HDGC has no adjacent CMT. UG572/UG949 ANY_CMT_COLUMN retains
# dedicated clock routing. Invoke only on a linked design; FALSE is forbidden.
namespace eval siderix_zcu208 {}
proc siderix_zcu208::walk_reference {nets seen_var found_var} {
    upvar 1 $seen_var seen $found_var found
    foreach pin [get_pins -quiet -leaf -of_objects $nets -filter {DIRECTION == IN}] {
        set cell [get_cells -of_objects $pin]
        if {[llength $cell] != 1} {error "Radio reference load has no unique cell: $pin"}
        set name [get_property NAME $cell]
        if {[dict exists $seen $name]} {continue}
        dict set seen $name 1
        set ref [get_property REF_NAME $cell]
        if {[string match BUFG* $ref]} {
            set output [get_pins -of_objects $cell -filter {DIRECTION == OUT && REF_PIN_NAME == O}]
            if {[llength $output] != 1} {error "Radio global buffer has no unique output: $cell"}
            set net [get_nets -of_objects $output]
            if {[llength $net] != 1} {error "Radio global buffer output net is not unique: $cell"}
            dict set found [get_property NAME $net] $net
        } elseif {[string match IBUF* $ref] || $ref eq "DIFFINBUF"} {
            foreach output [get_pins -of_objects $cell -filter {DIRECTION == OUT}] {
                set next [get_nets -quiet -segments -of_objects $output]
                if {[llength $next]} {walk_reference $next seen found}
            }
        } else {error "Unexpected primitive on radio reference input: $cell ($ref)"}
    }
}
proc siderix_zcu208::radio_reference_net {} {
    set port [get_ports -quiet radio_ref_clk_p]
    if {[llength $port] != 1} {error "Expected one radio reference input port"}
    set seen [dict create]
    set found [dict create]
    walk_reference [get_nets -segments -of_objects $port] seen found
    if {[dict size $found] != 1} {error "Expected one radio reference global-buffer output net: [dict keys $found]"}
    return [dict get $found [lindex [dict keys $found] 0]]
}
proc siderix_zcu208::constrain_reference {} {
    set net [radio_reference_net]
    set_property CLOCK_DEDICATED_ROUTE ANY_CMT_COLUMN $net
    if {[get_property CLOCK_DEDICATED_ROUTE $net] ne "ANY_CMT_COLUMN"} {error "Radio HDGC constraint was not applied"}
    return $net
}
