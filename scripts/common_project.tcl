# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Shared Vivado project, 25GbE GTY IP, constraints, and RTL setup helper.
# Invoked by scripts/boards/<board>/create_project.tcl.

proc soru_create_board_project {repo_root build_dir board part board_part gt_channels gt_tx_master gt_rx_master gt_ref_sources late_xdc_names} {
    set project_name oru
    set project_dir [file normalize [file join $build_dir vivado_project $project_name]]
    if {[file exists $project_dir]} { file delete -force $project_dir }

    create_project $project_name $project_dir -part $part -force
    if {$board_part ne ""} {
        if {[catch {set_property BOARD_PART $board_part [current_project]} err]} {
            puts "WARNING: Could not set BOARD_PART '$board_part' ($err). Ensure AMD/RealDigital board files are installed if PS presets are required."
        }
    }
    set_property target_language Verilog [current_project]
    set_property XPM_LIBRARIES {XPM_CDC XPM_FIFO XPM_MEMORY} [current_project]
    set_property ip_repo_paths [list [file normalize [file join $build_dir ip_repo]]] [current_project]
    update_ip_catalog

    # 25GBASE-R GTY transceiver IP (external GT with shared QPLL0 common and example reset/userclk helpers)
    create_ip -vlnv xilinx.com:ip:gtwizard_ultrascale:1.7 -module_name radio_eth_gt25
    set_property -dict [list \
        CONFIG.CHANNEL_ENABLE $gt_channels \
        CONFIG.ENABLE_OPTIONAL_PORTS {rxrecclkout_out rxdatavalid_out rxgearboxslip_in rxheader_out rxheadervalid_out txheader_in txsequence_in txoutclksel_in rxoutclksel_in qpll0lock_out rxpd_in txpd_in rxlpmen_in rxcdrlock_out txresetdone_out rxresetdone_out txprgdivresetdone_out} \
        CONFIG.FREERUN_FREQUENCY {100.00} \
        CONFIG.INS_LOSS_NYQ {30} \
        CONFIG.LOCATE_COMMON {CORE} \
        CONFIG.LOCATE_RESET_CONTROLLER {EXAMPLE_DESIGN} \
        CONFIG.LOCATE_RX_USER_CLOCKING {EXAMPLE_DESIGN} \
        CONFIG.LOCATE_TX_USER_CLOCKING {EXAMPLE_DESIGN} \
        CONFIG.LOCATE_USER_DATA_WIDTH_SIZING {EXAMPLE_DESIGN} \
        CONFIG.PRESET {GTY-10GBASE-KR} \
        CONFIG.RX_DATA_DECODING {64B66B_ASYNC} \
        CONFIG.RX_EQ_MODE {AUTO} \
        CONFIG.RX_INT_DATA_WIDTH {64} \
        CONFIG.RX_LINE_RATE {25.78125} \
        CONFIG.RX_MASTER_CHANNEL $gt_rx_master \
        CONFIG.RX_QPLL_FRACN_NUMERATOR {8388608} \
        CONFIG.RX_REFCLK_FREQUENCY {156.25} \
        CONFIG.RX_REFCLK_SOURCE $gt_ref_sources \
        CONFIG.RX_USER_DATA_WIDTH {64} \
        CONFIG.TX_DATA_ENCODING {64B66B_ASYNC} \
        CONFIG.TX_DIFF_SWING_EMPH_MODE {CUSTOM} \
        CONFIG.TX_INT_DATA_WIDTH {64} \
        CONFIG.TX_LINE_RATE {25.78125} \
        CONFIG.TX_MASTER_CHANNEL $gt_tx_master \
        CONFIG.TX_QPLL_FRACN_NUMERATOR {8388608} \
        CONFIG.TX_REFCLK_FREQUENCY {156.25} \
        CONFIG.TX_REFCLK_SOURCE $gt_ref_sources \
        CONFIG.TX_USER_DATA_WIDTH {64} \
    ] [get_ips radio_eth_gt25]
    generate_target all [get_ips radio_eth_gt25]

    # Expose GT wizard example reset/userclk helper modules to radio_eth_phy25
    set ip_out_dir [get_property IP_OUTPUT_DIR [get_ips radio_eth_gt25]]
    set shared_dir [file join $build_dir ip_shared]
    file mkdir $shared_dir
    foreach helper {
        gtwizard_ultrascale_v1_7_bit_sync.v
        gtwizard_ultrascale_v1_7_gtwiz_reset.v
        gtwizard_ultrascale_v1_7_gtwiz_userclk_rx.v
        gtwizard_ultrascale_v1_7_gtwiz_userclk_tx.v
        gtwizard_ultrascale_v1_7_reset_inv_sync.v
        gtwizard_ultrascale_v1_7_reset_sync.v
    } {
        set src [file join $ip_out_dir hdl $helper]
        set dst [file join $shared_dir [format {radio_eth_gt25_%s} $helper]]
        file copy -force $src $dst
        add_files -norecurse $dst
    }

    # Add shared + board-specific XDC/Tcl constraints
    set common_cdir [file join $repo_root constraints common]
    set board_cdir  [file join $repo_root constraints $board]
    foreach xdc_file [concat \
        [glob -nocomplain [file join $common_cdir *.xdc] [file join $common_cdir *.tcl]] \
        [glob -nocomplain [file join $board_cdir *.xdc]]] {
        add_files -fileset constrs_1 -norecurse $xdc_file
    }
    foreach late_name $late_xdc_names {
        set matched [get_files -quiet "*$late_name"]
        if {[llength $matched]} {
            set_property PROCESSING_ORDER LATE $matched
        }
    }

    # Add shared transport RTL, board-common RTL, and board-specific helper RTL
    set transport_dir [file join $repo_root rtl transport]
    set rtl_files [concat \
        [glob -nocomplain [file join $transport_dir *.v]] \
        [list [file join $transport_dir eth25g radio_eth_phy25.v] \
              [file join $transport_dir eth25g radio_eth_gt25_bd.v]] \
        [glob -nocomplain [file join $repo_root rtl boards common *.v]]]
    foreach bfile [glob -nocomplain [file join $repo_root rtl boards $board *.v]] {
        # Ignore any stray top wrapper; impl_flow generates oru_wrapper.v fresh from the BD.
        if {[file tail $bfile] eq "oru_wrapper.v"} { continue }
        lappend rtl_files $bfile
    }
    add_files -norecurse $rtl_files

    foreach hdr {oran_contract.vh oru_carrier.vh} {
        set hpath [file join $transport_dir $hdr]
        add_files -norecurse $hpath
        set_property file_type {Verilog Header} [get_files $hpath]
    }
    set_property include_dirs [list $transport_dir] [current_fileset]
    update_compile_order -fileset sources_1
}
