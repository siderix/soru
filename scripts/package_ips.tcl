# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Package local RTL IPs into $build_dir/ip_repo for block-design integration:
#   1. siderix.org:siderix:nr_oru:1.0        (Unified shared-PRACH O-RU core + Xilinx xfft:9.1)
#   2. siderix.org:radio:radio_eth_mac25:1.0 (25GbE MAC + IEEE 1588v2 timestamp interface)
#   3. siderix.org:radio:radio_eth_phc:1.0   (Precision Hardware Clock + radio-domain CDC)

set _pkg_script_dir [file dirname [file normalize [info script]]]
source [file join $_pkg_script_dir vendor_xfft.tcl]

proc soru_add_port_map {bus logical physical} {
    set map [ipx::add_port_map $logical $bus]
    set_property physical_name $physical $map
}

proc soru_add_bus_param {bus name value} {
    set param [ipx::add_bus_parameter $name $bus]
    set_property value $value $param
}

proc soru_package_oru_core {repo_root build_dir part} {
    set ip_root [file normalize [file join $build_dir ip_repo nr_oru]]
    set ip_proj [file normalize [file join $build_dir ip_packager_project nr_oru]]
    if {[file exists $ip_root]} { file delete -force $ip_root }
    if {[file exists $ip_proj]} { file delete -force $ip_proj }

    create_project package_nr_oru $ip_proj -part $part -force
    set_property target_language Verilog [current_project]
    soru_ensure_xfft all

    set ooc_xdc [file join $ip_proj kernel_ooc.xdc]
    set fd [open $ooc_xdc w]
    puts $fd {create_clock -name clk -period 4.069010417 [get_ports clk]}
    close $fd
    add_files -fileset constrs_1 -norecurse $ooc_xdc
    set_property USED_IN {synthesis implementation out_of_context} [get_files $ooc_xdc]

    set core_dir [file normalize [file join $repo_root rtl core]]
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
    set added_core [add_files -norecurse $core_files]
    set_property file_type SystemVerilog $added_core
    set_property top siderix_kernel [current_fileset]
    update_compile_order -fileset sources_1

    ipx::package_project -root_dir $ip_root -vendor siderix.org -library siderix -taxonomy /Siderix -import_files -force
    set core [ipx::current_core]
    set_property name nr_oru $core
    set_property version 1.0 $core
    set_property display_name {Unified 5G NR O-RU Core (nr_oru)} $core

    set clk_bus [ipx::add_bus_interface clk $core]
    set_property abstraction_type_vlnv xilinx.com:signal:clock_rtl:1.0 $clk_bus
    set_property bus_type_vlnv xilinx.com:signal:clock:1.0 $clk_bus
    set_property interface_mode slave $clk_bus
    soru_add_port_map $clk_bus CLK clk
    soru_add_bus_param $clk_bus FREQ_HZ 245760000
    soru_add_bus_param $clk_bus ASSOCIATED_BUSIF {ps_rx:eth_tx:status:tx0:tx1:eth_rx:ps_tx:grants:rx0:rx1:rx0_prach:rx1_prach}
    soru_add_bus_param $clk_bus ASSOCIATED_RESET rst_n

    set rst_bus [ipx::add_bus_interface rst_n $core]
    set_property abstraction_type_vlnv xilinx.com:signal:reset_rtl:1.0 $rst_bus
    set_property bus_type_vlnv xilinx.com:signal:reset:1.0 $rst_bus
    set_property interface_mode slave $rst_bus
    soru_add_port_map $rst_bus RST rst_n
    soru_add_bus_param $rst_bus POLARITY ACTIVE_LOW

    foreach spec {
        {ps_rx     master 32 {TDATA ps_rx_tdata TVALID ps_rx_tvalid TKEEP ps_rx_tkeep TREADY ps_rx_tready TLAST ps_rx_tlast}}
        {eth_tx    master 32 {TDATA eth_tx_tdata TVALID eth_tx_tvalid TKEEP eth_tx_tkeep TREADY eth_tx_tready TLAST eth_tx_tlast}}
        {status    master 4  {TDATA status_tdata TVALID status_tvalid TREADY status_tready TLAST status_tlast}}
        {tx0       master 4  {TDATA tx0_tdata TVALID tx0_tvalid}}
        {tx1       master 4  {TDATA tx1_tdata TVALID tx1_tvalid}}
        {eth_rx    slave  32 {TDATA eth_rx_tdata TVALID eth_rx_tvalid TKEEP eth_rx_tkeep TREADY eth_rx_tready TLAST eth_rx_tlast}}
        {ps_tx     slave  32 {TDATA ps_tx_tdata TVALID ps_tx_tvalid TKEEP ps_tx_tkeep TREADY ps_tx_tready TLAST ps_tx_tlast}}
        {grants    slave  4  {TDATA grants_tdata TVALID grants_tvalid TREADY grants_tready}}
        {rx0       slave  6  {TDATA rx0_tdata TVALID rx0_tvalid}}
        {rx1       slave  6  {TDATA rx1_tdata TVALID rx1_tvalid}}
        {rx0_prach slave  6  {TDATA rx0_prach_tdata TVALID rx0_prach_tvalid}}
        {rx1_prach slave  6  {TDATA rx1_prach_tdata TVALID rx1_prach_tvalid}}
    } {
        lassign $spec ifname mode nbytes pmap
        set axis_bus [ipx::add_bus_interface $ifname $core]
        set_property abstraction_type_vlnv xilinx.com:interface:axis_rtl:1.0 $axis_bus
        set_property bus_type_vlnv xilinx.com:interface:axis:1.0 $axis_bus
        set_property interface_mode $mode $axis_bus
        soru_add_bus_param $axis_bus TDATA_NUM_BYTES $nbytes
        foreach {logical physical} $pmap {
            soru_add_port_map $axis_bus $logical $physical
        }
    }

    ipx::update_checksums $core
    ipx::check_integrity $core
    ipx::save_core $core
    close_project
    puts "Packaged IP: $ip_root/component.xml"
}

proc soru_package_ethernet_ips {repo_root build_dir part {radio_hz 245760000} {rx_hz 390625000}} {
    set transport_dir [file normalize [file join $repo_root rtl transport]]
    set eth25g_dir    [file join $transport_dir eth25g]
    set vendor_dir    [file join $eth25g_dir vendor]
    set ip_repo       [file normalize [file join $build_dir ip_repo]]

    foreach {module leaves clocks} [list \
        radio_eth_mac25 {eth_mac_10g axis_xgmii_rx_64 axis_xgmii_tx_64 lfsr} [list rx_clk $rx_hz tx_clk $rx_hz] \
        radio_eth_phc   {ptp_clock ptp_clock_cdc} [list clk $radio_hz rx_clk $rx_hz tx_clk $rx_hz sample_clk 100000000] \
    ] {
        set ip_proj [file normalize [file join $build_dir ip_packager_project $module]]
        set ip_root [file join $ip_repo $module]
        if {[file exists $ip_root]} { file delete -force $ip_root }
        if {[file exists $ip_proj]} { file delete -force $ip_proj }

        create_project package_$module $ip_proj -part $part -force
        set_property XPM_LIBRARIES {XPM_CDC XPM_FIFO} [current_project]
        add_files -norecurse [file join $eth25g_dir ${module}.v]
        foreach leaf $leaves {
            add_files -norecurse [file join $vendor_dir ${leaf}.v]
        }
        if {$module eq "radio_eth_phc"} {
            set hdr [file join $transport_dir oran_contract.vh]
            add_files -norecurse $hdr
            set_property file_type {Verilog Header} [get_files $hdr]
            set_property include_dirs $transport_dir [current_fileset]
        }
        set_property top $module [current_fileset]

        set constraint [file join $ip_proj ooc.xdc]
        set fh [open $constraint w]
        foreach {clock hz} $clocks {
            puts $fh [format {create_clock -name %s -period %.9f [get_ports %s]} $clock [expr {1e9 / double($hz)}] $clock]
        }
        close $fh
        add_files -fileset constrs_1 $constraint
        set_property USED_IN {synthesis out_of_context} [get_files $constraint]
        update_compile_order -fileset sources_1

        ipx::package_project -root_dir $ip_root -vendor siderix.org -library radio -taxonomy /Siderix -import_files -force
        set core [ipx::current_core]
        set_property name $module $core
        set_property version 1.0 $core
        foreach {clock hz} $clocks {
            set intf [ipx::get_bus_interfaces $clock -of_objects $core]
            if {![llength $intf]} { error "Missing packaged clock $module/$clock" }
            set param [ipx::get_bus_parameters FREQ_HZ -of_objects $intf]
            if {$clock eq "sample_clk"} {
                if {[llength $param]} { ipx::remove_bus_parameter FREQ_HZ $intf }
                continue
            }
            if {![llength $param]} { set param [ipx::add_bus_parameter FREQ_HZ $intf] }
            set_property value $hz $param
        }
        ipx::create_xgui_files $core
        ipx::update_checksums $core
        ipx::save_core $core
        close_project
        puts "Packaged IP: $ip_root/component.xml"
    }
}

proc soru_package_all_ips {repo_root build_dir part} {
    soru_package_ethernet_ips $repo_root $build_dir $part
    soru_package_oru_core $repo_root $build_dir $part
}
