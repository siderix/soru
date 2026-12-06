# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Implementation, timing-optimization profiles, CDC/DRC/timing signoff gates,
# and bitstream/HWH generation for ZCU208, ZCU216, and RFSoC 4x2.

set soru_impl_flow_tcl [file normalize [info script]]

proc soru_check_stage {run step} {
    set status [get_property STATUS [get_runs $run]]
    if {$status eq "$step Complete!" ||
        ($step eq "route_design" && $status eq "route_design Complete, Failed Timing!") ||
        ($step eq "synth_design" && $status eq "Using cached IP results")} {
        return
    }
    set directory [get_property DIRECTORY [get_runs $run]]
    if {[string match "Not started *" $status] &&
        [file exists $directory/.$step.end.rst] && ![file exists $directory/.$step.error.rst]} {
        return
    }
    error "$run: $step did not complete ($status)"
}

# Reject any clock pair that Vivado times but classifies as unsafe (missing CDC exception).
proc soru_require_safe_clock_interaction {report} {
    set text [report_clock_interaction -delay_type min_max -significant_digits 3 -return_string]
    set fh [open $report w]
    puts $fh $text
    close $fh
    set unsafe {}
    foreach line [split $text \n] {
        set at [string first {(unsafe)} $line]
        if {$at < 0} { continue }
        set cols [regexp -all -inline {\S+(?: \S+)*} [string range $line 0 [expr {$at - 1}]]]
        lappend unsafe "[lindex $cols 0] -> [lindex $cols 1]: [lindex $cols end] (unsafe)"
    }
    if {[llength $unsafe]} {
        error "Unsafe clock interaction detected (missing CDC constraint): [join $unsafe {; }] ($report)"
    }
}

# Apply selectable timing-optimization directives to impl_1.
# Supported profiles:
#   default    - Production verified: ExtraTimingOpt (ZCU208/RFSoC4x2) or AltSpreadLogic_low (ZCU216),
#                phys_opt AggressiveExplore, route AggressiveExplore, post-route phys_opt if WNS < 0.
#   aggressive - ExploreWithRemap opt_design, ExtraPostPlacementOpt place_design, multi-pass post-place
#                and post-route phys_opt (AggressiveExplore + AggressiveFanoutOpt + AlternateFlowWithRetiming).
#   congestion - AltSpreadLogic_high placement + AlternateCLBRouting for heavily congested devices.
proc soru_configure_timing_profile {board profile} {
    set impl [get_runs impl_1]
    switch -- $profile {
        default {
            set place_dir [expr {$board eq "zcu216" ? "AltSpreadLogic_low" : "ExtraTimingOpt"}]
            set_property STEPS.PLACE_DESIGN.ARGS.DIRECTIVE $place_dir $impl
            set_property STEPS.PHYS_OPT_DESIGN.IS_ENABLED true $impl
            set_property STEPS.PHYS_OPT_DESIGN.ARGS.DIRECTIVE AggressiveExplore $impl
            set_property STEPS.ROUTE_DESIGN.ARGS.DIRECTIVE AggressiveExplore $impl
            set_property STEPS.POST_ROUTE_PHYS_OPT_DESIGN.IS_ENABLED false $impl
        }
        aggressive {
            set_property STEPS.OPT_DESIGN.ARGS.DIRECTIVE ExploreWithRemap $impl
            set_property STEPS.PLACE_DESIGN.ARGS.DIRECTIVE ExtraPostPlacementOpt $impl
            set_property STEPS.PHYS_OPT_DESIGN.IS_ENABLED true $impl
            set_property STEPS.PHYS_OPT_DESIGN.ARGS.DIRECTIVE AggressiveExplore $impl
            set_property STEPS.ROUTE_DESIGN.ARGS.DIRECTIVE AggressiveExplore $impl
            set_property STEPS.POST_ROUTE_PHYS_OPT_DESIGN.IS_ENABLED true $impl
            set_property STEPS.POST_ROUTE_PHYS_OPT_DESIGN.ARGS.DIRECTIVE AggressiveExplore $impl
        }
        congestion {
            set_property STEPS.OPT_DESIGN.ARGS.DIRECTIVE Explore $impl
            set_property STEPS.PLACE_DESIGN.ARGS.DIRECTIVE AltSpreadLogic_high $impl
            set_property STEPS.PHYS_OPT_DESIGN.IS_ENABLED true $impl
            set_property STEPS.PHYS_OPT_DESIGN.ARGS.DIRECTIVE AggressiveExplore $impl
            set_property STEPS.ROUTE_DESIGN.ARGS.DIRECTIVE AlternateCLBRouting $impl
            set_property STEPS.POST_ROUTE_PHYS_OPT_DESIGN.IS_ENABLED true $impl
            set_property STEPS.POST_ROUTE_PHYS_OPT_DESIGN.ARGS.DIRECTIVE AggressiveExplore $impl
        }
        default {
            error "Unsupported timing profile '$profile' (expected: default, aggressive, congestion)"
        }
    }
    puts "Configured impl_1 timing profile '$profile' for board '$board'."
}

proc soru_write_signoff_reports {artifacts_dir write_bit {min_setup_ns 0.0}} {
    file mkdir $artifacts_dir
    report_route_status -file [file join $artifacts_dir route-status.rpt]
    report_utilization -file [file join $artifacts_dir utilization.rpt]
    report_timing_summary -check_timing_verbose -file [file join $artifacts_dir timing.rpt]
    report_drc -file [file join $artifacts_dir drc.rpt]
    report_cdc -details -file [file join $artifacts_dir cdc.rpt]
    report_clocks -file [file join $artifacts_dir clocks.rpt]
    report_io -file [file join $artifacts_dir io.rpt]
    write_checkpoint -force [file join $artifacts_dir routed.dcp]

    # Gate 1: Full routing with zero errors
    set routing [report_route_status -return_string]
    foreach {label field} {{routable nets} needed {fully routed nets} routed {nets with routing errors} errors} {
        if {![regexp [format {# of %s\.+ +: +([0-9]+)} $label] $routing -> $field]} {
            error "Missing '$label' in report_route_status"
        }
    }
    if {$needed == 0 || $needed != $routed || $errors != 0} {
        error "Incomplete routing: routed=$routed/$needed errors=$errors"
    }

    # Gate 2: Zero unconstrained clocks / endpoints
    set chk [check_timing -override_defaults {no_clock unconstrained_internal_endpoints} -return_string]
    foreach check {no_clock unconstrained_internal_endpoints} {
        if {![regexp "checking $check \\((\\d+)\\)" $chk -> count] || $count != 0} {
            error "Incomplete timing constraints: $check ($count)"
        }
    }

    # Gate 3: Zero unsafe clock interactions
    soru_require_safe_clock_interaction [file join $artifacts_dir clock_interaction.rpt]

    # Gate 4: Static timing closure (setup >= min_setup_ns, hold >= 0.0 ns)
    set wns [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
    set whs [get_property SLACK [get_timing_paths -delay_type min -max_paths 1]]
    puts [format "Timing summary: WNS = %.3f ns, WHS = %.3f ns" $wns $whs]
    if {$wns < $min_setup_ns || $whs < 0.0} {
        error [format "Timing signoff failed: WNS=%.3f ns (min %.3f), WHS=%.3f ns (min 0.000)" $wns $min_setup_ns $whs]
    }

    if {$write_bit} {
        write_bitstream -force [file join $artifacts_dir oru.bit]
        set hwh_candidates [glob -nocomplain [file join [get_property DIRECTORY [current_project]] *.gen sources_1 bd oru hw_handoff oru.hwh]]
        if {[llength $hwh_candidates]} {
            file copy -force [lindex $hwh_candidates 0] [file join $artifacts_dir oru.hwh]
        }
        puts "Bitfile written: [file join $artifacts_dir oru.bit]"
    }
}

proc soru_implement {repo_root build_dir board stage timing_profile {jobs 16}} {
    global soru_impl_flow_tcl
    set artifacts_dir [file join $build_dir artifacts]
    file mkdir $artifacts_dir

    # ZCU208 and ZCU216 bring 122.88 MHz PL clock on an HDGC pin without an adjacent CMT.
    # Apply CLOCK_DEDICATED_ROUTE ANY_CMT_COLUMN after link (retains dedicated global routing).
    if {$board eq "zcu208" || $board eq "zcu216"} {
        set hdgc_src [file normalize [file join $repo_root constraints $board hdgc.tcl]]
        set hook [file join $build_dir hdgc-post-link.tcl]
        set fh [open $hook w]
        puts $fh [list source $hdgc_src]
        puts $fh {siderix_zcu208::constrain_reference}
        close $fh
        set_property STEPS.INIT_DESIGN.TCL.POST $hook [get_runs impl_1]
    }

    # Post-opt CDC safety gate: abort early before placement if any unsafe clock interaction exists.
    set opt_gate [file join $build_dir clock-interaction-post-opt.tcl]
    set fh [open $opt_gate w]
    puts $fh [list source $soru_impl_flow_tcl]
    puts $fh [list soru_require_safe_clock_interaction [file join $artifacts_dir clock_interaction_opt.rpt]]
    close $fh
    set_property STEPS.OPT_DESIGN.TCL.POST $opt_gate [get_runs impl_1]

    # Hierarchical OOC synthesis + top wrapper
    set_property synth_checkpoint_mode Hierarchical [get_files oru.bd]
    generate_target all [get_files oru.bd]
    create_ip_run [get_files oru.bd]
    if {![llength [get_runs -quiet radio_eth_gt25_synth_1]]} {
        create_ip_run [get_ips radio_eth_gt25]
    }

    # Preserve compiler-authored hierarchy in the O-RU core OOC run so timing paths stay structured.
    foreach run [get_runs -filter {NAME =~ *oru_0_synth_1 || NAME =~ *kernel_0_synth_1}] {
        set_property STEPS.SYNTH_DESIGN.ARGS.FLATTEN_HIERARCHY none $run
    }

    # Run all pending OOC IP synthesis runs in parallel
    set ip_runs [get_runs -filter {IS_SYNTHESIS == 1 && NAME != synth_1}]
    set pending {}
    foreach run $ip_runs {
        if {[get_property STATUS $run] ni {"synth_design Complete!" "Using cached IP results"}} {
            lappend pending $run
        }
    }
    if {[llength $pending]} {
        launch_runs $pending -jobs $jobs
        foreach run $pending {
            wait_on_run $run
            soru_check_stage $run synth_design
        }
    }

    # Top-level wrapper & synthesis
    add_files -norecurse [make_wrapper -files [get_files oru.bd] -top]
    set_property top oru_wrapper [current_fileset]
    soru_configure_timing_profile $board $timing_profile

    launch_runs synth_1 -jobs $jobs
    wait_on_run synth_1
    soru_check_stage synth_1 synth_design
    if {$stage eq "synth"} {
        puts "Synthesis complete (stage=synth)."
        return
    }

    # Placement (save placed.dcp checkpoint for incremental timing-closure experiments)
    launch_runs impl_1 -to_step place_design -jobs $jobs
    wait_on_run impl_1
    soru_check_stage impl_1 place_design
    set impl_dir [get_property DIRECTORY [get_runs impl_1]]
    file copy -force [file join $impl_dir oru_wrapper_placed.dcp] [file join $artifacts_dir placed.dcp]

    # Post-place phys_opt + Routing
    launch_runs impl_1 -to_step route_design -jobs $jobs
    wait_on_run impl_1
    soru_check_stage impl_1 route_design

    open_run impl_1

    # Conditional post-route timing closure loop if WNS < 0
    set wns [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
    if {$wns < 0.0} {
        puts [format "Post-route WNS=%.3f ns < 0; running post-route phys_opt_design (-directive AggressiveExplore)" $wns]
        phys_opt_design -directive AggressiveExplore
        set wns [get_property SLACK [get_timing_paths -delay_type max -max_paths 1]]
        if {$wns < 0.0 && $timing_profile eq "aggressive"} {
            puts [format "WNS=%.3f ns still < 0; running AggressiveFanoutOpt + route_design -tns_cleanup" $wns]
            phys_opt_design -directive AggressiveFanoutOpt
            route_design -tns_cleanup
            phys_opt_design -directive AlternateFlowWithRetiming
        }
    }

    set write_bit [expr {$stage eq "bitstream"}]
    soru_write_signoff_reports $artifacts_dir $write_bit 0.0
}
