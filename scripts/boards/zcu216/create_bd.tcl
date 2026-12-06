# SPDX-License-Identifier: GPL-3.0-or-later
# Copyright (c) 2026 SORU Contributors @ UCSD
# Relocatable Vivado Block Design for ZCU216 5G NR O-RU (unified shared-PRACH core).
set _soru_bd_script_dir [file dirname [file normalize [info script]]]
set _soru_repo_root     [file normalize [file join $_soru_bd_script_dir .. .. ..]]
set _soru_coeff_dir     [file normalize [file join $_soru_repo_root constraints common fir]]
set _soru_rx_coe        [file join $_soru_coeff_dir rx.coe]
set _soru_tx_coe        [file join $_soru_coeff_dir tx.coe]
set script_dir [file dirname [file normalize [info script]]]
set foundry_root [file normalize "$script_dir/.."]
set design_name oru
proc siderix_bd_object {command name} {
  set objects [$command -quiet $name]
  if {[llength $objects] != 1} {error "expected one $command endpoint: $name"}
  return $objects
}
create_bd_design $design_name
current_bd_design $design_name
if {[package vcompare [version -short] {2022.1}] < 0} {
  error "board requires Vivado 2022.1 or newer; running [version -short]"
}
set required_ips [list {siderix.org:radio:radio_eth_mac25:1.0} {siderix.org:radio:radio_eth_phc:1.0} {siderix.org:siderix:nr_oru:1.0} {xilinx.com:ip:axi_dma:7.1} {xilinx.com:ip:axi_fifo_mm_s:4.3} {xilinx.com:ip:axi_gpio:2.0} {xilinx.com:ip:axis_data_fifo:2.0} {xilinx.com:ip:axis_dwidth_converter:1.1} {xilinx.com:ip:clk_wiz:6.0} {xilinx.com:ip:fir_compiler:7.2} {xilinx.com:ip:proc_sys_reset:5.0} {xilinx.com:ip:smartconnect:1.0} {xilinx.com:ip:usp_rf_data_converter:2.6} {xilinx.com:ip:util_ds_buf:2.2} {xilinx.com:ip:util_reduced_logic:2.0} {xilinx.com:ip:util_vector_logic:2.0} {xilinx.com:ip:xlconcat:2.1} {xilinx.com:ip:xlconstant:1.1} {xilinx.com:ip:xlslice:1.0} {xilinx.com:ip:xpm_cdc_gen:1.0} {xilinx.com:ip:xxv_ethernet:5.0} {xilinx.com:ip:zynq_ultra_ps_e:3.5}]
set missing_ips [list]
foreach ip_vlnv $required_ips {
  if {[get_ipdefs -all $ip_vlnv] eq ""} { lappend missing_ips $ip_vlnv }
}
if {[llength $missing_ips] != 0} { error "Missing IP definitions: $missing_ips" }
set DACIO_00 [create_bd_port -dir O DACIO_00]
set DACIO_01 [create_bd_port -dir O DACIO_01]
set PMOD0_0 [create_bd_port -dir O PMOD0_0]
set PMOD0_1 [create_bd_port -dir O PMOD0_1]
set PMOD0_4 [create_bd_port -dir O PMOD0_4]
set PMOD0_5 [create_bd_port -dir O PMOD0_5]
set cleaned_clock_n [create_bd_port -dir I cleaned_clock_n]
set cleaned_clock_p [create_bd_port -dir I -type clk cleaned_clock_p]
set_property -dict [list \
  CONFIG.FREQ_HZ {10000000} \
] $cleaned_clock_p
set clock_spi_select [create_bd_port -dir O -from 1 -to 0 clock_spi_select]
set dac2_clk [create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 dac2_clk]
set_property -dict [list \
  CONFIG.FREQ_HZ {491520000} \
] $dac2_clk
set lmk_reference_n [create_bd_port -dir O lmk_reference_n]
set lmk_reference_p [create_bd_port -dir O lmk_reference_p]
set qsfp_refclk [create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 qsfp_refclk]
set_property -dict [list \
  CONFIG.FREQ_HZ {156250000} \
] $qsfp_refclk
set qsfp_rx_n [create_bd_port -dir I qsfp_rx_n]
set qsfp_rx_p [create_bd_port -dir I qsfp_rx_p]
set qsfp_tx_n [create_bd_port -dir O qsfp_tx_n]
set qsfp_tx_p [create_bd_port -dir O qsfp_tx_p]
set radio_ref [create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 radio_ref]
set_property -dict [list \
  CONFIG.FREQ_HZ {122880000} \
] $radio_ref
set radio_sysref [create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_clock_rtl:1.0 radio_sysref]
set_property -dict [list \
  CONFIG.FREQ_HZ {7680000} \
] $radio_sysref
set recovery_n [create_bd_port -dir O recovery_n]
set recovery_p [create_bd_port -dir O recovery_p]
set sfp_tx_disable_b [create_bd_port -dir O sfp_tx_disable_b]
set sysref_in [create_bd_intf_port -mode Slave -vlnv xilinx.com:display_usp_rf_data_converter:diff_pins_rtl:1.0 sysref_in]
set vin20 [create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vin20]
set vin22 [create_bd_intf_port -mode Slave -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vin22]
set vout20 [create_bd_intf_port -mode Master -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vout20]
set vout22 [create_bd_intf_port -mode Master -vlnv xilinx.com:interface:diff_analog_io_rtl:1.0 vout22]
set clock_spi_mux [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 clock_spi_mux]
set const_1_0 [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 const_1_0]
set const_1_1 [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 const_1_1]
set const_32_0 [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 const_32_0]
set const_58_0 [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 const_58_0]
set control [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 control]
set eth_csr [create_bd_cell -type module -reference radio_eth_csr eth_csr]
set eth_envelope [create_bd_cell -type module -reference oran_rx_metadata eth_envelope]
set eth_frame [create_bd_cell -type module -reference radio_eth_frame eth_frame]
set eth_gt [create_bd_cell -type module -reference radio_eth_gt25_bd eth_gt]
set eth_mac [create_bd_cell -type ip -vlnv siderix.org:radio:radio_eth_mac25:1.0 eth_mac]
set eth_mac_width [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 eth_mac_width]
set eth_pcs [create_bd_cell -type ip -vlnv xilinx.com:ip:xxv_ethernet:5.0 eth_pcs]
set eth_phc [create_bd_cell -type ip -vlnv siderix.org:radio:radio_eth_phc:1.0 eth_phc]
set eth_phy [create_bd_cell -type module -reference radio_eth_phy25 eth_phy]
set eth_rx_pack [create_bd_cell -type module -reference radio_eth_rx_pack eth_rx_pack]
set eth_rx_width [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 eth_rx_width]
set eth_tx_fifo [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_data_fifo:2.0 eth_tx_fifo]
set eth_tx_width [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 eth_tx_width]
set fec_faults_zero [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 fec_faults_zero]
set fec_status_zero [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconstant:1.1 fec_status_zero]
set irq1 [create_bd_cell -type ip -vlnv xilinx.com:ip:xpm_cdc_gen:1.0 irq1]
set irq2 [create_bd_cell -type ip -vlnv xilinx.com:ip:xpm_cdc_gen:1.0 irq2]
set irq3 [create_bd_cell -type ip -vlnv xilinx.com:ip:xpm_cdc_gen:1.0 irq3]
set irq4 [create_bd_cell -type ip -vlnv xilinx.com:ip:xpm_cdc_gen:1.0 irq4]
set irq5 [create_bd_cell -type ip -vlnv xilinx.com:ip:xpm_cdc_gen:1.0 irq5]
set irq_extend [create_bd_cell -type module -reference siderix_zero_extend_irq_extend irq_extend]
set memory [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 memory]
set oru [create_bd_cell -type ip -vlnv siderix.org:siderix:nr_oru:1.0 oru]
set oru_dma [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_dma:7.1 oru_dma]
set oru_records [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_fifo_mm_s:4.3 oru_records]
set ps [create_bd_cell -type ip -vlnv xilinx.com:ip:zynq_ultra_ps_e:3.5 ps]
set ps_down [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 ps_down]
set ps_frame [create_bd_cell -type module -reference radio_eth_frame ps_frame]
set ps_reset [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 ps_reset]
set ps_rx_align [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 ps_rx_align]
set ps_tx_width [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 ps_tx_width]
set ps_up [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_dwidth_converter:1.1 ps_up]
set radio_arm [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 radio_arm]
set radio_arm_bit [create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 radio_arm_bit]
set radio_control [create_bd_cell -type ip -vlnv xilinx.com:ip:smartconnect:1.0 radio_control]
set radio_control_reset [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 radio_control_reset]
set radio_control_reset_sync [create_bd_cell -type ip -vlnv xilinx.com:ip:xpm_cdc_gen:1.0 radio_control_reset_sync]
set radio_csr_reset [create_bd_cell -type ip -vlnv xilinx.com:ip:util_vector_logic:2.0 radio_csr_reset]
set radio_fault_any [create_bd_cell -type ip -vlnv xilinx.com:ip:util_reduced_logic:2.0 radio_fault_any]
set radio_faults [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 radio_faults]
set radio_fir_bank [create_bd_cell -type module -reference oru_fir_bank radio_fir_bank]
set radio_health [create_bd_cell -type ip -vlnv xilinx.com:ip:util_vector_logic:2.0 radio_health]
set radio_input [create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.2 radio_input]
set radio_irqs [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 radio_irqs]
set radio_mts_clock [create_bd_cell -type ip -vlnv xilinx.com:ip:clk_wiz:6.0 radio_mts_clock]
set radio_mts_sysref [create_bd_cell -type ip -vlnv xilinx.com:ip:xpm_cdc_gen:1.0 radio_mts_sysref]
set radio_phase_epoch [create_bd_cell -type module -reference radio_phase_epoch radio_phase_epoch]
set radio_pl_clock_bufg [create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.2 radio_pl_clock_bufg]
set radio_ready [create_bd_cell -type ip -vlnv xilinx.com:ip:xpm_cdc_gen:1.0 radio_ready]
set radio_request [create_bd_cell -type ip -vlnv xilinx.com:ip:util_vector_logic:2.0 radio_request]
set radio_reset [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 radio_reset]
set radio_reset_bit [create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 radio_reset_bit]
set radio_sample_grid [create_bd_cell -type module -reference oru_sample_grid radio_sample_grid]
set radio_status [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 radio_status]
set radio_status_extend [create_bd_cell -type module -reference siderix_zero_extend_radio_status_extend radio_status_extend]
set radio_sysref_input [create_bd_cell -type ip -vlnv xilinx.com:ip:util_ds_buf:2.2 radio_sysref_input]
set radio_tdd_switch [create_bd_cell -type module -reference radio_tdd_switch radio_tdd_switch]
set radio_time_clock [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 radio_time_clock]
set radio_time_command [create_bd_cell -type ip -vlnv xilinx.com:ip:axi_gpio:2.0 radio_time_command]
set radio_timebase [create_bd_cell -type module -reference radio_timebase radio_timebase]
set rf_reset [create_bd_cell -type ip -vlnv xilinx.com:ip:proc_sys_reset:5.0 rf_reset]
set rfdc [create_bd_cell -type ip -vlnv xilinx.com:ip:usp_rf_data_converter:2.6 rfdc]
set rx0_adc [create_bd_cell -type module -reference oru_adc rx0_adc]
set rx0_adc_i_slice [create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 rx0_adc_i_slice]
set rx0_adc_q_slice [create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 rx0_adc_q_slice]
set rx0_fifo [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_data_fifo:2.0 rx0_fifo]
set rx0_fir [create_bd_cell -type ip -vlnv xilinx.com:ip:fir_compiler:7.2 rx0_fir]
set rx0_sample [create_bd_cell -type module -reference oru_rx_sample rx0_sample]
set rx1_adc [create_bd_cell -type module -reference oru_adc rx1_adc]
set rx1_adc_i_slice [create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 rx1_adc_i_slice]
set rx1_adc_q_slice [create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 rx1_adc_q_slice]
set rx1_fifo [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_data_fifo:2.0 rx1_fifo]
set rx1_fir [create_bd_cell -type ip -vlnv xilinx.com:ip:fir_compiler:7.2 rx1_fir]
set rx1_sample [create_bd_cell -type module -reference oru_rx_sample rx1_sample]
set synce_route [create_bd_cell -type module -reference radio_synce_clock_route synce_route]
set timing_monitor [create_bd_cell -type module -reference radio_timing_monitor timing_monitor]
set tx0_dac [create_bd_cell -type module -reference oru_dac tx0_dac]
set tx0_fifo [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_data_fifo:2.0 tx0_fifo]
set tx0_fir [create_bd_cell -type ip -vlnv xilinx.com:ip:fir_compiler:7.2 tx0_fir]
set tx0_fir_fault [create_bd_cell -type module -reference oru_fir_fault tx0_fir_fault]
set tx0_sample [create_bd_cell -type module -reference oru_tx_sample tx0_sample]
set tx1_dac [create_bd_cell -type module -reference oru_dac tx1_dac]
set tx1_fifo [create_bd_cell -type ip -vlnv xilinx.com:ip:axis_data_fifo:2.0 tx1_fifo]
set tx1_fir [create_bd_cell -type ip -vlnv xilinx.com:ip:fir_compiler:7.2 tx1_fir]
set tx1_fir_fault [create_bd_cell -type module -reference oru_fir_fault tx1_fir_fault]
set tx1_sample [create_bd_cell -type module -reference oru_tx_sample tx1_sample]
set tx_muted [create_bd_cell -type ip -vlnv xilinx.com:ip:xlconcat:2.1 tx_muted]
set tx_switch_0 [create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 tx_switch_0]
set tx_switch_1 [create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 tx_switch_1]
set tx_switch_n_0 [create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 tx_switch_n_0]
set tx_switch_n_1 [create_bd_cell -type ip -vlnv xilinx.com:ip:xlslice:1.0 tx_switch_n_1]
apply_bd_automation -rule xilinx.com:bd_rule:zynq_ultra_ps_e -config {apply_board_preset 1} [get_bd_cells ps]
set_property -dict [list \
  CONFIG.C_ALL_OUTPUTS {1} \
  CONFIG.C_GPIO_WIDTH {2} \
] $clock_spi_mux
set_property -dict [list \
  CONFIG.CONST_VAL {0} \
] $const_1_0
set_property -dict [list \
  CONFIG.CONST_VAL {0} \
  CONFIG.CONST_WIDTH {32} \
] $const_32_0
set_property -dict [list \
  CONFIG.CONST_VAL {0} \
  CONFIG.CONST_WIDTH {58} \
] $const_58_0
set_property -dict [list \
  CONFIG.NUM_CLKS {1} \
  CONFIG.NUM_MI {4} \
  CONFIG.NUM_SI {1} \
] $control
set_property -dict [list \
  CONFIG.RS_FEC {0} \
] $eth_csr
set_property -dict [list \
  CONFIG.DEPTH {4096} \
  CONFIG.FRAME_BEATS {24} \
  CONFIG.LENGTH_ENABLE {1} \
  CONFIG.RECORDS {2048} \
  CONFIG.TIMESTAMP_WIDTH {96} \
] $eth_frame
set_property -dict [list \
  CONFIG.CHANNELS {1} \
  CONFIG.DATA_WIDTH {128} \
] $eth_gt
set_property -dict [list \
  CONFIG.HAS_MI_TKEEP {1} \
  CONFIG.HAS_TKEEP {1} \
  CONFIG.HAS_TLAST {1} \
  CONFIG.M_TDATA_NUM_BYTES {8} \
  CONFIG.S_TDATA_NUM_BYTES {64} \
] $eth_mac_width
set_property -dict [list \
  CONFIG.BASE_R_KR {BASE-R} \
  CONFIG.CORE {Ethernet PCS/PMA 64-bit} \
  CONFIG.ENABLE_TIME_STAMPING {0} \
  CONFIG.GT_DRP_CLK {100.00} \
  CONFIG.GT_GROUP_SELECT {Quad_X0Y1} \
  CONFIG.GT_LOCATION {0} \
  CONFIG.GT_REF_CLK_FREQ {156.25} \
  CONFIG.INCLUDE_AUTO_NEG_LT_LOGIC {None} \
  CONFIG.INCLUDE_AXI4_INTERFACE {0} \
  CONFIG.INCLUDE_FEC_LOGIC {0} \
  CONFIG.INCLUDE_RSFEC_LOGIC {0} \
  CONFIG.INCLUDE_STATISTICS_COUNTERS {0} \
  CONFIG.LANE1_GT_LOC {X0Y4} \
  CONFIG.LINE_RATE {25} \
  CONFIG.NUM_OF_CORES {1} \
] $eth_pcs
set_property -dict [list \
  CONFIG.CLOCK_HZ {245760000} \
] $eth_phc
set_property -dict [list \
  CONFIG.CHANNELS {1} \
  CONFIG.DATA_WIDTH {128} \
  CONFIG.LINE_RATE {25.78125} \
  CONFIG.RX_RESET_ENABLE {0} \
] $eth_phy
set_property -dict [list \
  CONFIG.TIMESTAMP_WIDTH {96} \
] $eth_rx_pack
set_property -dict [list \
  CONFIG.HAS_MI_TKEEP {1} \
  CONFIG.HAS_TKEEP {1} \
  CONFIG.HAS_TLAST {1} \
  CONFIG.M_TDATA_NUM_BYTES {32} \
  CONFIG.S_TDATA_NUM_BYTES {64} \
] $eth_rx_width
set_property -dict [list \
  CONFIG.FIFO_DEPTH {2048} \
  CONFIG.FIFO_MODE {2} \
  CONFIG.HAS_TKEEP {1} \
  CONFIG.HAS_TLAST {1} \
  CONFIG.IS_ACLK_ASYNC {1} \
  CONFIG.TDATA_NUM_BYTES {8} \
] $eth_tx_fifo
set_property -dict [list \
  CONFIG.HAS_MI_TKEEP {1} \
  CONFIG.HAS_TKEEP {1} \
  CONFIG.HAS_TLAST {1} \
  CONFIG.M_TDATA_NUM_BYTES {64} \
  CONFIG.S_TDATA_NUM_BYTES {32} \
] $eth_tx_width
set_property -dict [list \
  CONFIG.CONST_VAL {0} \
  CONFIG.CONST_WIDTH {2} \
] $fec_faults_zero
set_property -dict [list \
  CONFIG.CONST_VAL {0} \
  CONFIG.CONST_WIDTH {97} \
] $fec_status_zero
set_property -dict [list \
  CONFIG.CDC_TYPE {xpm_cdc_single} \
  CONFIG.DEST_SYNC_FF {3} \
  CONFIG.INIT_SYNC_FF {true} \
  CONFIG.WIDTH {1} \
] $irq1
set_property -dict [list \
  CONFIG.CDC_TYPE {xpm_cdc_single} \
  CONFIG.DEST_SYNC_FF {3} \
  CONFIG.INIT_SYNC_FF {true} \
  CONFIG.WIDTH {1} \
] $irq2
set_property -dict [list \
  CONFIG.CDC_TYPE {xpm_cdc_single} \
  CONFIG.DEST_SYNC_FF {3} \
  CONFIG.INIT_SYNC_FF {true} \
  CONFIG.WIDTH {1} \
] $irq3
set_property -dict [list \
  CONFIG.CDC_TYPE {xpm_cdc_single} \
  CONFIG.DEST_SYNC_FF {3} \
  CONFIG.INIT_SYNC_FF {true} \
  CONFIG.WIDTH {1} \
] $irq4
set_property -dict [list \
  CONFIG.CDC_TYPE {xpm_cdc_single} \
  CONFIG.DEST_SYNC_FF {3} \
  CONFIG.INIT_SYNC_FF {true} \
  CONFIG.WIDTH {1} \
] $irq5
set_property -dict [list \
  CONFIG.IN_BITS {6} \
  CONFIG.OUT_BITS {8} \
] $irq_extend
set_property -dict [list \
  CONFIG.NUM_SI {3} \
] $memory
set_property -dict [list \
  CONFIG.c_addr_width {64} \
  CONFIG.c_include_mm2s_dre {1} \
  CONFIG.c_include_s2mm_dre {1} \
  CONFIG.c_m_axi_mm2s_data_width {128} \
  CONFIG.c_m_axi_s2mm_data_width {128} \
  CONFIG.c_m_axis_mm2s_tdata_width {128} \
  CONFIG.c_s_axis_s2mm_tdata_width {64} \
  CONFIG.c_sg_include_stscntrl_strm {0} \
  CONFIG.c_sg_length_width {23} \
] $oru_dma
set_property -dict [list \
  CONFIG.C_RX_FIFO_DEPTH {8192} \
  CONFIG.C_TX_FIFO_DEPTH {2048} \
  CONFIG.C_USE_TX_CTRL {0} \
] $oru_records
set_property -dict [list \
  CONFIG.PSU__CRL_APB__PL0_REF_CTRL__FREQMHZ {100.000000} \
  CONFIG.PSU__FPGA_PL0_ENABLE {1} \
  CONFIG.PSU__PL_CLK0_BUF {TRUE} \
  CONFIG.PSU__USE__M_AXI_GP0 {1} \
  CONFIG.PSU__USE__M_AXI_GP1 {0} \
  CONFIG.PSU__USE__M_AXI_GP2 {0} \
  CONFIG.PSU__USE__S_AXI_GP0 {1} \
] $ps
set_property -dict [list \
  CONFIG.HAS_MI_TKEEP {1} \
  CONFIG.HAS_TKEEP {1} \
  CONFIG.HAS_TLAST {1} \
  CONFIG.M_TDATA_NUM_BYTES {8} \
  CONFIG.S_TDATA_NUM_BYTES {64} \
] $ps_down
set_property -dict [list \
  CONFIG.DEPTH {8192} \
  CONFIG.FRAME_BEATS {25} \
  CONFIG.RECORDS {4096} \
] $ps_frame
set_property -dict [list \
  CONFIG.C_AUX_RESET_HIGH {1} \
] $ps_reset
set_property -dict [list \
  CONFIG.HAS_MI_TKEEP {1} \
  CONFIG.HAS_TKEEP {1} \
  CONFIG.HAS_TLAST {1} \
  CONFIG.M_TDATA_NUM_BYTES {16} \
  CONFIG.S_TDATA_NUM_BYTES {32} \
] $ps_rx_align
set_property -dict [list \
  CONFIG.HAS_MI_TKEEP {1} \
  CONFIG.HAS_TKEEP {1} \
  CONFIG.HAS_TLAST {1} \
  CONFIG.M_TDATA_NUM_BYTES {32} \
  CONFIG.S_TDATA_NUM_BYTES {16} \
] $ps_tx_width
set_property -dict [list \
  CONFIG.HAS_MI_TKEEP {1} \
  CONFIG.HAS_TKEEP {1} \
  CONFIG.HAS_TLAST {1} \
  CONFIG.M_TDATA_NUM_BYTES {64} \
  CONFIG.S_TDATA_NUM_BYTES {16} \
] $ps_up
set_property -dict [list \
  CONFIG.C_ALL_INPUTS_2 {1} \
  CONFIG.C_ALL_OUTPUTS {1} \
  CONFIG.C_GPIO_WIDTH {5} \
  CONFIG.C_IS_DUAL {1} \
] $radio_arm
set_property -dict [list \
  CONFIG.DIN_WIDTH {5} \
] $radio_arm_bit
set_property -dict [list \
  CONFIG.NUM_CLKS {2} \
  CONFIG.NUM_MI {9} \
  CONFIG.NUM_SI {1} \
] $radio_control
set_property -dict [list \
  CONFIG.C_AUX_RESET_HIGH {1} \
] $radio_control_reset
set_property -dict [list \
  CONFIG.CDC_TYPE {xpm_cdc_async_rst} \
  CONFIG.DEST_SYNC_FF {4} \
  CONFIG.INIT_SYNC_FF {true} \
  CONFIG.RST_ACTIVE_HIGH {false} \
] $radio_control_reset_sync
set_property -dict [list \
  CONFIG.C_OPERATION {and} \
  CONFIG.C_SIZE {1} \
] $radio_csr_reset
set_property -dict [list \
  CONFIG.C_OPERATION {or} \
  CONFIG.C_SIZE {16} \
] $radio_fault_any
set_property -dict [list \
  CONFIG.IN0_WIDTH {2} \
  CONFIG.IN1_WIDTH {2} \
  CONFIG.IN3_WIDTH {2} \
  CONFIG.IN5_WIDTH {2} \
  CONFIG.IN6_WIDTH {2} \
  CONFIG.IN8_WIDTH {2} \
  CONFIG.NUM_PORTS {10} \
] $radio_faults
set_property -dict [list \
  CONFIG.BANKS {3} \
  CONFIG.REQUEST_BIT {4} \
  CONFIG.RX_SETTLE_OUTPUTS {204} \
  CONFIG.TX_SETTLE_OUTPUTS {334} \
] $radio_fir_bank
set_property -dict [list \
  CONFIG.C_OPERATION {not} \
  CONFIG.C_SIZE {1} \
] $radio_health
set_property -dict [list \
  CONFIG.C_BUF_TYPE {IBUFDS} \
] $radio_input
set_property -dict [list \
  CONFIG.NUM_PORTS {6} \
] $radio_irqs
set_property -dict [list \
  CONFIG.AUTO_PRIMITIVE {MMCM} \
  CONFIG.CLKOUT1_REQUESTED_OUT_FREQ {245.76} \
  CONFIG.CLKOUT1_REQUESTED_PHASE {180.0} \
  CONFIG.ENABLE_CLOCK_MONITOR {true} \
  CONFIG.INTERFACE_SELECTION {Enable_AXI} \
  CONFIG.OPTIMIZE_CLOCKING_STRUCTURE_EN {false} \
  CONFIG.PRIMITIVE {MMCM} \
  CONFIG.PRIM_IN_FREQ {122.88} \
  CONFIG.PRIM_SOURCE {Global_buffer} \
  CONFIG.RESET_TYPE {ACTIVE_HIGH} \
  CONFIG.USE_LOCKED {true} \
  CONFIG.USE_PHASE_ALIGNMENT {true} \
  CONFIG.USE_RESET {true} \
] $radio_mts_clock
set_property -dict [list \
  CONFIG.CDC_TYPE {xpm_cdc_single} \
  CONFIG.DEST_SYNC_FF {2} \
  CONFIG.INIT_SYNC_FF {true} \
  CONFIG.WIDTH {1} \
] $radio_mts_sysref
set_property -dict [list \
  CONFIG.C_BUF_TYPE {BUFG} \
] $radio_pl_clock_bufg
set_property -dict [list \
  CONFIG.CDC_TYPE {xpm_cdc_single} \
  CONFIG.DEST_SYNC_FF {3} \
  CONFIG.INIT_SYNC_FF {true} \
  CONFIG.SRC_INPUT_REG {false} \
  CONFIG.WIDTH {1} \
] $radio_ready
set_property -dict [list \
  CONFIG.C_SIZE {1} \
] $radio_request
set_property -dict [list \
  CONFIG.C_AUX_RESET_HIGH {1} \
] $radio_reset
set_property -dict [list \
  CONFIG.DIN_FROM {1} \
  CONFIG.DIN_TO {1} \
  CONFIG.DIN_WIDTH {5} \
] $radio_reset_bit
set_property -dict [list \
  CONFIG.PHASE_BITS {1} \
  CONFIG.SAMPLE_PERIOD_CLOCKS {2} \
] $radio_sample_grid
set_property -dict [list \
  CONFIG.IN0_WIDTH {16} \
  CONFIG.IN3_WIDTH {1} \
  CONFIG.IN4_WIDTH {1} \
  CONFIG.IN7_WIDTH {3} \
  CONFIG.NUM_PORTS {8} \
] $radio_status
set_property -dict [list \
  CONFIG.IN_BITS {25} \
  CONFIG.OUT_BITS {32} \
] $radio_status_extend
set_property -dict [list \
  CONFIG.C_BUF_TYPE {IBUFDS} \
] $radio_sysref_input
set_property -dict [list \
  CONFIG.ANTENNAS {2} \
  CONFIG.CLOCK_HZ {245760000} \
  CONFIG.PERIOD_CLOCKS {1228800} \
  CONFIG.WINDOWS {1} \
] $radio_tdd_switch
set_property -dict [list \
  CONFIG.C_ALL_INPUTS {1} \
  CONFIG.C_ALL_INPUTS_2 {1} \
  CONFIG.C_IS_DUAL {1} \
] $radio_time_clock
set_property -dict [list \
  CONFIG.C_ALL_OUTPUTS {1} \
] $radio_time_command
set_property -dict [list \
  CONFIG.CLOCK_HZ {245760000} \
] $radio_timebase
set_property -dict [list \
  CONFIG.C_AUX_RESET_HIGH {1} \
] $rf_reset
set_property -dict [list \
  CONFIG.ADC0_Clock_Dist {0} \
  CONFIG.ADC0_Clock_Source {6} \
  CONFIG.ADC0_Multi_Tile_Sync {true} \
  CONFIG.ADC0_Outclk_Freq {245.760} \
  CONFIG.ADC0_PLL_Enable {true} \
  CONFIG.ADC0_Refclk_Freq {491.520} \
  CONFIG.ADC0_Sampling_Rate {1.9660799999999998} \
  CONFIG.ADC1_Clock_Dist {0} \
  CONFIG.ADC1_Clock_Source {6} \
  CONFIG.ADC1_Multi_Tile_Sync {true} \
  CONFIG.ADC1_Outclk_Freq {245.760} \
  CONFIG.ADC1_PLL_Enable {true} \
  CONFIG.ADC1_Refclk_Freq {491.520} \
  CONFIG.ADC1_Sampling_Rate {1.9660799999999998} \
  CONFIG.ADC2_Clock_Dist {0} \
  CONFIG.ADC2_Clock_Source {6} \
  CONFIG.ADC2_Multi_Tile_Sync {true} \
  CONFIG.ADC2_Outclk_Freq {245.760} \
  CONFIG.ADC2_PLL_Enable {true} \
  CONFIG.ADC2_Refclk_Freq {491.520} \
  CONFIG.ADC2_Sampling_Rate {1.9660799999999998} \
  CONFIG.ADC3_Clock_Dist {0} \
  CONFIG.ADC3_Clock_Source {6} \
  CONFIG.ADC3_Multi_Tile_Sync {true} \
  CONFIG.ADC3_Outclk_Freq {245.760} \
  CONFIG.ADC3_PLL_Enable {true} \
  CONFIG.ADC3_Refclk_Freq {491.520} \
  CONFIG.ADC3_Sampling_Rate {1.9660799999999998} \
  CONFIG.ADC_Data_Type00 {1} \
  CONFIG.ADC_Data_Type10 {1} \
  CONFIG.ADC_Data_Type20 {1} \
  CONFIG.ADC_Data_Type22 {1} \
  CONFIG.ADC_Data_Type30 {1} \
  CONFIG.ADC_Data_Width00 {2} \
  CONFIG.ADC_Data_Width10 {2} \
  CONFIG.ADC_Data_Width20 {2} \
  CONFIG.ADC_Data_Width22 {2} \
  CONFIG.ADC_Data_Width30 {2} \
  CONFIG.ADC_Decimation_Mode00 {8} \
  CONFIG.ADC_Decimation_Mode10 {8} \
  CONFIG.ADC_Decimation_Mode20 {8} \
  CONFIG.ADC_Decimation_Mode22 {8} \
  CONFIG.ADC_Decimation_Mode30 {8} \
  CONFIG.ADC_Mixer_Mode00 {0} \
  CONFIG.ADC_Mixer_Mode10 {0} \
  CONFIG.ADC_Mixer_Mode20 {0} \
  CONFIG.ADC_Mixer_Mode22 {0} \
  CONFIG.ADC_Mixer_Mode30 {0} \
  CONFIG.ADC_Mixer_Type00 {2} \
  CONFIG.ADC_Mixer_Type10 {2} \
  CONFIG.ADC_Mixer_Type20 {2} \
  CONFIG.ADC_Mixer_Type22 {2} \
  CONFIG.ADC_Mixer_Type30 {2} \
  CONFIG.ADC_NCO_Freq00 {0.30702000000000046} \
  CONFIG.ADC_NCO_Freq10 {0.30702000000000046} \
  CONFIG.ADC_NCO_Freq20 {0.30702000000000046} \
  CONFIG.ADC_NCO_Freq22 {0.30702000000000046} \
  CONFIG.ADC_NCO_Freq30 {0.30702000000000046} \
  CONFIG.ADC_Nyquist00 {1} \
  CONFIG.ADC_Nyquist10 {1} \
  CONFIG.ADC_Nyquist20 {1} \
  CONFIG.ADC_Nyquist22 {1} \
  CONFIG.ADC_Nyquist30 {1} \
  CONFIG.ADC_Slice00_Enable {true} \
  CONFIG.ADC_Slice10_Enable {true} \
  CONFIG.ADC_Slice20_Enable {true} \
  CONFIG.ADC_Slice22_Enable {true} \
  CONFIG.ADC_Slice30_Enable {true} \
  CONFIG.Axiclk_Freq {245.76} \
  CONFIG.DAC0_Clock_Dist {0} \
  CONFIG.DAC0_Clock_Source {6} \
  CONFIG.DAC0_Multi_Tile_Sync {true} \
  CONFIG.DAC0_Outclk_Freq {245.760} \
  CONFIG.DAC0_PLL_Enable {true} \
  CONFIG.DAC0_Refclk_Freq {491.520} \
  CONFIG.DAC0_Sampling_Rate {3.9321599999999997} \
  CONFIG.DAC1_Clock_Dist {0} \
  CONFIG.DAC1_Clock_Source {6} \
  CONFIG.DAC1_Multi_Tile_Sync {true} \
  CONFIG.DAC1_Outclk_Freq {245.760} \
  CONFIG.DAC1_PLL_Enable {true} \
  CONFIG.DAC1_Refclk_Freq {491.520} \
  CONFIG.DAC1_Sampling_Rate {3.9321599999999997} \
  CONFIG.DAC2_Clock_Dist {1} \
  CONFIG.DAC2_Clock_Source {6} \
  CONFIG.DAC2_Multi_Tile_Sync {true} \
  CONFIG.DAC2_Outclk_Freq {245.760} \
  CONFIG.DAC2_PLL_Enable {true} \
  CONFIG.DAC2_Refclk_Freq {491.520} \
  CONFIG.DAC2_Sampling_Rate {3.9321599999999997} \
  CONFIG.DAC_Data_Type00 {0} \
  CONFIG.DAC_Data_Type10 {0} \
  CONFIG.DAC_Data_Type20 {0} \
  CONFIG.DAC_Data_Type22 {0} \
  CONFIG.DAC_Data_Width00 {2} \
  CONFIG.DAC_Data_Width10 {2} \
  CONFIG.DAC_Data_Width20 {2} \
  CONFIG.DAC_Data_Width22 {2} \
  CONFIG.DAC_Interpolation_Mode00 {16} \
  CONFIG.DAC_Interpolation_Mode10 {16} \
  CONFIG.DAC_Interpolation_Mode20 {16} \
  CONFIG.DAC_Interpolation_Mode22 {16} \
  CONFIG.DAC_Mixer_Mode00 {0} \
  CONFIG.DAC_Mixer_Mode10 {0} \
  CONFIG.DAC_Mixer_Mode20 {0} \
  CONFIG.DAC_Mixer_Mode22 {0} \
  CONFIG.DAC_Mixer_Type00 {2} \
  CONFIG.DAC_Mixer_Type10 {2} \
  CONFIG.DAC_Mixer_Type20 {2} \
  CONFIG.DAC_Mixer_Type22 {2} \
  CONFIG.DAC_NCO_Freq00 {-0.30702000000000046} \
  CONFIG.DAC_NCO_Freq10 {-0.30702000000000046} \
  CONFIG.DAC_NCO_Freq20 {-0.30702000000000046} \
  CONFIG.DAC_NCO_Freq22 {-0.30702000000000046} \
  CONFIG.DAC_Nyquist00 {1} \
  CONFIG.DAC_Nyquist10 {1} \
  CONFIG.DAC_Nyquist20 {1} \
  CONFIG.DAC_Nyquist22 {1} \
  CONFIG.DAC_Slice00_Enable {true} \
  CONFIG.DAC_Slice10_Enable {true} \
  CONFIG.DAC_Slice20_Enable {true} \
  CONFIG.DAC_Slice22_Enable {true} \
] $rfdc
set_property -dict [list \
  CONFIG.DIN_FROM {15} \
  CONFIG.DIN_TO {0} \
  CONFIG.DIN_WIDTH {32} \
  CONFIG.DOUT_WIDTH {16} \
] $rx0_adc_i_slice
set_property -dict [list \
  CONFIG.DIN_FROM {31} \
  CONFIG.DIN_TO {16} \
  CONFIG.DIN_WIDTH {32} \
  CONFIG.DOUT_WIDTH {16} \
] $rx0_adc_q_slice
set_property -dict [list \
  CONFIG.FIFO_DEPTH {1024} \
  CONFIG.TDATA_NUM_BYTES {4} \
] $rx0_fifo
set_property -dict [list \
  CONFIG.Clock_Frequency {245.76} \
  CONFIG.CoefficientSource {COE_File} \
  CONFIG.Coefficient_File $_soru_rx_coe \
  CONFIG.Coefficient_Fractional_Bits {17} \
  CONFIG.Coefficient_Sets {3} \
  CONFIG.Coefficient_Width {18} \
  CONFIG.Data_Fractional_Bits {0} \
  CONFIG.Data_Width {16} \
  CONFIG.Decimation_Rate {2} \
  CONFIG.Filter_Type {Decimation} \
  CONFIG.Has_ARESETn {true} \
  CONFIG.Interpolation_Rate {1} \
  CONFIG.M_DATA_Has_TREADY {false} \
  CONFIG.Number_Paths {2} \
  CONFIG.Output_Rounding_Mode {Convergent_Rounding_to_Even} \
  CONFIG.Output_Width {17} \
  CONFIG.Quantization {Quantize_Only} \
  CONFIG.RateSpecification {Frequency_Specification} \
  CONFIG.Rate_Change_Type {Integer} \
  CONFIG.Reset_Data_Vector {false} \
  CONFIG.S_CONFIG_Method {Single} \
  CONFIG.S_CONFIG_Sync_Mode {On_Vector} \
  CONFIG.S_DATA_Has_FIFO {false} \
  CONFIG.Sample_Frequency {245.76} \
] $rx0_fir
set_property -dict [list \
  CONFIG.DISCARD_OUTPUTS {129} \
  CONFIG.FIR_LANE_BITS {24} \
  CONFIG.PHASE_BITS {1} \
  CONFIG.SAMPLE_BITS {17} \
  CONFIG.SAMPLE_PERIOD_CLOCKS {2} \
] $rx0_sample
set_property -dict [list \
  CONFIG.DIN_FROM {15} \
  CONFIG.DIN_TO {0} \
  CONFIG.DIN_WIDTH {32} \
  CONFIG.DOUT_WIDTH {16} \
] $rx1_adc_i_slice
set_property -dict [list \
  CONFIG.DIN_FROM {31} \
  CONFIG.DIN_TO {16} \
  CONFIG.DIN_WIDTH {32} \
  CONFIG.DOUT_WIDTH {16} \
] $rx1_adc_q_slice
set_property -dict [list \
  CONFIG.FIFO_DEPTH {1024} \
  CONFIG.TDATA_NUM_BYTES {4} \
] $rx1_fifo
set_property -dict [list \
  CONFIG.Clock_Frequency {245.76} \
  CONFIG.CoefficientSource {COE_File} \
  CONFIG.Coefficient_File $_soru_rx_coe \
  CONFIG.Coefficient_Fractional_Bits {17} \
  CONFIG.Coefficient_Sets {3} \
  CONFIG.Coefficient_Width {18} \
  CONFIG.Data_Fractional_Bits {0} \
  CONFIG.Data_Width {16} \
  CONFIG.Decimation_Rate {2} \
  CONFIG.Filter_Type {Decimation} \
  CONFIG.Has_ARESETn {true} \
  CONFIG.Interpolation_Rate {1} \
  CONFIG.M_DATA_Has_TREADY {false} \
  CONFIG.Number_Paths {2} \
  CONFIG.Output_Rounding_Mode {Convergent_Rounding_to_Even} \
  CONFIG.Output_Width {17} \
  CONFIG.Quantization {Quantize_Only} \
  CONFIG.RateSpecification {Frequency_Specification} \
  CONFIG.Rate_Change_Type {Integer} \
  CONFIG.Reset_Data_Vector {false} \
  CONFIG.S_CONFIG_Method {Single} \
  CONFIG.S_CONFIG_Sync_Mode {On_Vector} \
  CONFIG.S_DATA_Has_FIFO {false} \
  CONFIG.Sample_Frequency {245.76} \
] $rx1_fir
set_property -dict [list \
  CONFIG.DISCARD_OUTPUTS {129} \
  CONFIG.FIR_LANE_BITS {24} \
  CONFIG.PHASE_BITS {1} \
  CONFIG.SAMPLE_BITS {17} \
  CONFIG.SAMPLE_PERIOD_CLOCKS {2} \
] $rx1_sample
set_property -dict [list \
  CONFIG.PS_HZ {100000000} \
  CONFIG.RADIO_HZ {245760000} \
  CONFIG.RX_HZ {390625000} \
] $timing_monitor
set_property -dict [list \
  CONFIG.FIR_LANE_BITS {24} \
  CONFIG.SAMPLE_BITS {17} \
] $tx0_dac
set_property -dict [list \
  CONFIG.FIFO_DEPTH {1024} \
  CONFIG.TDATA_NUM_BYTES {6} \
] $tx0_fifo
set_property -dict [list \
  CONFIG.Clock_Frequency {245.76} \
  CONFIG.CoefficientSource {COE_File} \
  CONFIG.Coefficient_File $_soru_tx_coe \
  CONFIG.Coefficient_Fractional_Bits {17} \
  CONFIG.Coefficient_Sets {3} \
  CONFIG.Coefficient_Width {18} \
  CONFIG.Data_Fractional_Bits {0} \
  CONFIG.Data_Width {16} \
  CONFIG.Decimation_Rate {1} \
  CONFIG.Filter_Type {Interpolation} \
  CONFIG.Has_ARESETn {true} \
  CONFIG.Interpolation_Rate {2} \
  CONFIG.M_DATA_Has_TREADY {false} \
  CONFIG.Number_Paths {2} \
  CONFIG.Output_Rounding_Mode {Convergent_Rounding_to_Even} \
  CONFIG.Output_Width {17} \
  CONFIG.Quantization {Quantize_Only} \
  CONFIG.RateSpecification {Frequency_Specification} \
  CONFIG.Rate_Change_Type {Integer} \
  CONFIG.Reset_Data_Vector {false} \
  CONFIG.S_CONFIG_Method {Single} \
  CONFIG.S_CONFIG_Sync_Mode {On_Vector} \
  CONFIG.S_DATA_Has_FIFO {false} \
  CONFIG.Sample_Frequency {122.88} \
] $tx0_fir
set_property -dict [list \
  CONFIG.DISCARD_OUTPUTS {257} \
] $tx0_fir_fault
set_property -dict [list \
  CONFIG.FIR_LANE_BITS {24} \
  CONFIG.SAMPLE_BITS {17} \
] $tx1_dac
set_property -dict [list \
  CONFIG.FIFO_DEPTH {1024} \
  CONFIG.TDATA_NUM_BYTES {6} \
] $tx1_fifo
set_property -dict [list \
  CONFIG.Clock_Frequency {245.76} \
  CONFIG.CoefficientSource {COE_File} \
  CONFIG.Coefficient_File $_soru_tx_coe \
  CONFIG.Coefficient_Fractional_Bits {17} \
  CONFIG.Coefficient_Sets {3} \
  CONFIG.Coefficient_Width {18} \
  CONFIG.Data_Fractional_Bits {0} \
  CONFIG.Data_Width {16} \
  CONFIG.Decimation_Rate {1} \
  CONFIG.Filter_Type {Interpolation} \
  CONFIG.Has_ARESETn {true} \
  CONFIG.Interpolation_Rate {2} \
  CONFIG.M_DATA_Has_TREADY {false} \
  CONFIG.Number_Paths {2} \
  CONFIG.Output_Rounding_Mode {Convergent_Rounding_to_Even} \
  CONFIG.Output_Width {17} \
  CONFIG.Quantization {Quantize_Only} \
  CONFIG.RateSpecification {Frequency_Specification} \
  CONFIG.Rate_Change_Type {Integer} \
  CONFIG.Reset_Data_Vector {false} \
  CONFIG.S_CONFIG_Method {Single} \
  CONFIG.S_CONFIG_Sync_Mode {On_Vector} \
  CONFIG.S_DATA_Has_FIFO {false} \
  CONFIG.Sample_Frequency {122.88} \
] $tx1_fir
set_property -dict [list \
  CONFIG.DISCARD_OUTPUTS {257} \
] $tx1_fir_fault
set_property -dict [list \
  CONFIG.NUM_PORTS {2} \
] $tx_muted
set_property -dict [list \
  CONFIG.DIN_FROM {0} \
  CONFIG.DIN_TO {0} \
  CONFIG.DIN_WIDTH {2} \
] $tx_switch_0
set_property -dict [list \
  CONFIG.DIN_FROM {1} \
  CONFIG.DIN_TO {1} \
  CONFIG.DIN_WIDTH {2} \
] $tx_switch_1
set_property -dict [list \
  CONFIG.DIN_FROM {0} \
  CONFIG.DIN_TO {0} \
  CONFIG.DIN_WIDTH {2} \
] $tx_switch_n_0
set_property -dict [list \
  CONFIG.DIN_FROM {1} \
  CONFIG.DIN_TO {1} \
  CONFIG.DIN_WIDTH {2} \
] $tx_switch_n_1
set_property -dict [list \
  CONFIG.FREQ_HZ {390625000} \
] [siderix_bd_object get_bd_pins eth_phy/rx_clk]
set_property -dict [list \
  CONFIG.FREQ_HZ {390625000} \
] [siderix_bd_object get_bd_pins eth_phy/rx_raw_clk]
set_property -dict [list \
  CONFIG.FREQ_HZ {390625000} \
] [siderix_bd_object get_bd_pins eth_phy/rx_serdes_clk]
set_property -dict [list \
  CONFIG.FREQ_HZ {390625000} \
] [siderix_bd_object get_bd_pins eth_phy/tx_clk]
set_property -dict [list \
  CONFIG.FREQ_HZ {390625000} \
] [siderix_bd_object get_bd_pins eth_phy/tx_raw_clk]
connect_bd_intf_net -intf_net ps_M_AXI_HPM0_FPD_to_control_S00_AXI [siderix_bd_object get_bd_intf_pins ps/M_AXI_HPM0_FPD] [siderix_bd_object get_bd_intf_pins control/S00_AXI]
connect_bd_intf_net -intf_net memory_M00_AXI_to_ps_S_AXI_HPC0_FPD [siderix_bd_object get_bd_intf_pins memory/M00_AXI] [siderix_bd_object get_bd_intf_pins ps/S_AXI_HPC0_FPD]
connect_bd_intf_net -intf_net rx0_fifo_M_AXIS_to_rx0_fir_S_AXIS_DATA [siderix_bd_object get_bd_intf_pins rx0_fifo/M_AXIS] [siderix_bd_object get_bd_intf_pins rx0_fir/S_AXIS_DATA]
connect_bd_intf_net -intf_net rx1_fifo_M_AXIS_to_rx1_fir_S_AXIS_DATA [siderix_bd_object get_bd_intf_pins rx1_fifo/M_AXIS] [siderix_bd_object get_bd_intf_pins rx1_fir/S_AXIS_DATA]
connect_bd_intf_net -intf_net oru_status_to_oru_records_AXI_STR_RXD [siderix_bd_object get_bd_intf_pins oru/status] [siderix_bd_object get_bd_intf_pins oru_records/AXI_STR_RXD]
connect_bd_intf_net -intf_net ps_up_M_AXIS_to_ps_frame_s_rx [siderix_bd_object get_bd_intf_pins ps_up/M_AXIS] [siderix_bd_object get_bd_intf_pins ps_frame/s_rx]
connect_bd_intf_net -intf_net ps_frame_m_fronthaul_to_ps_down_S_AXIS [siderix_bd_object get_bd_intf_pins ps_frame/m_fronthaul] [siderix_bd_object get_bd_intf_pins ps_down/S_AXIS]
connect_bd_intf_net -intf_net ps_down_M_AXIS_to_oru_dma_S_AXIS_S2MM [siderix_bd_object get_bd_intf_pins ps_down/M_AXIS] [siderix_bd_object get_bd_intf_pins oru_dma/S_AXIS_S2MM]
connect_bd_intf_net -intf_net oru_dma_M_AXI_SG_to_memory_S00_AXI [siderix_bd_object get_bd_intf_pins oru_dma/M_AXI_SG] [siderix_bd_object get_bd_intf_pins memory/S00_AXI]
connect_bd_intf_net -intf_net oru_dma_M_AXI_MM2S_to_memory_S01_AXI [siderix_bd_object get_bd_intf_pins oru_dma/M_AXI_MM2S] [siderix_bd_object get_bd_intf_pins memory/S01_AXI]
connect_bd_intf_net -intf_net oru_dma_M_AXI_S2MM_to_memory_S02_AXI [siderix_bd_object get_bd_intf_pins oru_dma/M_AXI_S2MM] [siderix_bd_object get_bd_intf_pins memory/S02_AXI]
connect_bd_intf_net -intf_net qsfp_refclk_to_eth_phy_gt_refclk [siderix_bd_object get_bd_intf_ports qsfp_refclk] [siderix_bd_object get_bd_intf_pins eth_phy/gt_refclk]
connect_bd_intf_net -intf_net eth_mac_m_rx_to_eth_rx_pack_s_rx [siderix_bd_object get_bd_intf_pins eth_mac/m_rx] [siderix_bd_object get_bd_intf_pins eth_rx_pack/s_rx]
connect_bd_intf_net -intf_net eth_rx_pack_m_rx_to_eth_frame_s_rx [siderix_bd_object get_bd_intf_pins eth_rx_pack/m_rx] [siderix_bd_object get_bd_intf_pins eth_frame/s_rx]
connect_bd_intf_net -intf_net eth_frame_m_fronthaul_to_eth_envelope_s_frame [siderix_bd_object get_bd_intf_pins eth_frame/m_fronthaul] [siderix_bd_object get_bd_intf_pins eth_envelope/s_frame]
connect_bd_intf_net -intf_net eth_envelope_m_frame_to_eth_rx_width_S_AXIS [siderix_bd_object get_bd_intf_pins eth_envelope/m_frame] [siderix_bd_object get_bd_intf_pins eth_rx_width/S_AXIS]
connect_bd_intf_net -intf_net eth_rx_width_M_AXIS_to_oru_eth_rx [siderix_bd_object get_bd_intf_pins eth_rx_width/M_AXIS] [siderix_bd_object get_bd_intf_pins oru/eth_rx]
connect_bd_intf_net -intf_net oru_eth_tx_to_eth_tx_width_S_AXIS [siderix_bd_object get_bd_intf_pins oru/eth_tx] [siderix_bd_object get_bd_intf_pins eth_tx_width/S_AXIS]
connect_bd_intf_net -intf_net eth_tx_width_M_AXIS_to_eth_frame_s_fronthaul [siderix_bd_object get_bd_intf_pins eth_tx_width/M_AXIS] [siderix_bd_object get_bd_intf_pins eth_frame/s_fronthaul]
connect_bd_intf_net -intf_net eth_frame_m_tx_to_eth_mac_width_S_AXIS [siderix_bd_object get_bd_intf_pins eth_frame/m_tx] [siderix_bd_object get_bd_intf_pins eth_mac_width/S_AXIS]
connect_bd_intf_net -intf_net eth_mac_width_M_AXIS_to_eth_tx_fifo_S_AXIS [siderix_bd_object get_bd_intf_pins eth_mac_width/M_AXIS] [siderix_bd_object get_bd_intf_pins eth_tx_fifo/S_AXIS]
connect_bd_intf_net -intf_net eth_tx_fifo_M_AXIS_to_eth_mac_s_tx [siderix_bd_object get_bd_intf_pins eth_tx_fifo/M_AXIS] [siderix_bd_object get_bd_intf_pins eth_mac/s_tx]
connect_bd_intf_net -intf_net radio_control_M00_AXI_to_rfdc_s_axi [siderix_bd_object get_bd_intf_pins radio_control/M00_AXI] [siderix_bd_object get_bd_intf_pins rfdc/s_axi]
connect_bd_intf_net -intf_net control_M00_AXI_to_radio_mts_clock_s_axi_lite [siderix_bd_object get_bd_intf_pins control/M00_AXI] [siderix_bd_object get_bd_intf_pins radio_mts_clock/s_axi_lite]
connect_bd_intf_net -intf_net radio_control_M01_AXI_to_radio_time_command_S_AXI [siderix_bd_object get_bd_intf_pins radio_control/M01_AXI] [siderix_bd_object get_bd_intf_pins radio_time_command/S_AXI]
connect_bd_intf_net -intf_net radio_control_M02_AXI_to_radio_time_clock_S_AXI [siderix_bd_object get_bd_intf_pins radio_control/M02_AXI] [siderix_bd_object get_bd_intf_pins radio_time_clock/S_AXI]
connect_bd_intf_net -intf_net radio_control_M03_AXI_to_radio_arm_S_AXI [siderix_bd_object get_bd_intf_pins radio_control/M03_AXI] [siderix_bd_object get_bd_intf_pins radio_arm/S_AXI]
connect_bd_intf_net -intf_net radio_control_M04_AXI_to_eth_csr_s_axi [siderix_bd_object get_bd_intf_pins radio_control/M04_AXI] [siderix_bd_object get_bd_intf_pins eth_csr/s_axi]
connect_bd_intf_net -intf_net radio_control_M05_AXI_to_eth_phc_s_axi [siderix_bd_object get_bd_intf_pins radio_control/M05_AXI] [siderix_bd_object get_bd_intf_pins eth_phc/s_axi]
connect_bd_intf_net -intf_net radio_control_M06_AXI_to_oru_records_S_AXI [siderix_bd_object get_bd_intf_pins radio_control/M06_AXI] [siderix_bd_object get_bd_intf_pins oru_records/S_AXI]
connect_bd_intf_net -intf_net radio_control_M07_AXI_to_oru_dma_S_AXI_LITE [siderix_bd_object get_bd_intf_pins radio_control/M07_AXI] [siderix_bd_object get_bd_intf_pins oru_dma/S_AXI_LITE]
connect_bd_intf_net -intf_net radio_ref_to_radio_input_CLK_IN_D [siderix_bd_object get_bd_intf_ports radio_ref] [siderix_bd_object get_bd_intf_pins radio_input/CLK_IN_D]
connect_bd_intf_net -intf_net radio_sysref_to_radio_sysref_input_CLK_IN_D [siderix_bd_object get_bd_intf_ports radio_sysref] [siderix_bd_object get_bd_intf_pins radio_sysref_input/CLK_IN_D]
connect_bd_intf_net -intf_net control_M01_AXI_to_clock_spi_mux_S_AXI [siderix_bd_object get_bd_intf_pins control/M01_AXI] [siderix_bd_object get_bd_intf_pins clock_spi_mux/S_AXI]
connect_bd_intf_net -intf_net control_M02_AXI_to_timing_monitor_s_axi [siderix_bd_object get_bd_intf_pins control/M02_AXI] [siderix_bd_object get_bd_intf_pins timing_monitor/s_axi]
connect_bd_intf_net -intf_net radio_control_M08_AXI_to_radio_tdd_switch_s_axi [siderix_bd_object get_bd_intf_pins radio_control/M08_AXI] [siderix_bd_object get_bd_intf_pins radio_tdd_switch/s_axi]
connect_bd_intf_net -intf_net control_M03_AXI_to_radio_control_S00_AXI [siderix_bd_object get_bd_intf_pins control/M03_AXI] [siderix_bd_object get_bd_intf_pins radio_control/S00_AXI]
connect_bd_intf_net -intf_net vout20_to_rfdc_vout20 [siderix_bd_object get_bd_intf_ports vout20] [siderix_bd_object get_bd_intf_pins rfdc/vout20]
connect_bd_intf_net -intf_net vout22_to_rfdc_vout22 [siderix_bd_object get_bd_intf_ports vout22] [siderix_bd_object get_bd_intf_pins rfdc/vout22]
connect_bd_intf_net -intf_net vin20_to_rfdc_vin20 [siderix_bd_object get_bd_intf_ports vin20] [siderix_bd_object get_bd_intf_pins rfdc/vin20]
connect_bd_intf_net -intf_net vin22_to_rfdc_vin22 [siderix_bd_object get_bd_intf_ports vin22] [siderix_bd_object get_bd_intf_pins rfdc/vin22]
connect_bd_intf_net -intf_net dac2_clk_to_rfdc_dac2_clk [siderix_bd_object get_bd_intf_ports dac2_clk] [siderix_bd_object get_bd_intf_pins rfdc/dac2_clk]
connect_bd_intf_net -intf_net sysref_in_to_rfdc_sysref_in [siderix_bd_object get_bd_intf_ports sysref_in] [siderix_bd_object get_bd_intf_pins rfdc/sysref_in]
connect_bd_intf_net -intf_net oru_ps_rx_to_ps_rx_align_S_AXIS [siderix_bd_object get_bd_intf_pins oru/ps_rx] [siderix_bd_object get_bd_intf_pins ps_rx_align/S_AXIS]
connect_bd_intf_net -intf_net ps_rx_align_M_AXIS_to_ps_up_S_AXIS [siderix_bd_object get_bd_intf_pins ps_rx_align/M_AXIS] [siderix_bd_object get_bd_intf_pins ps_up/S_AXIS]
connect_bd_intf_net -intf_net oru_dma_M_AXIS_MM2S_to_ps_tx_width_S_AXIS [siderix_bd_object get_bd_intf_pins oru_dma/M_AXIS_MM2S] [siderix_bd_object get_bd_intf_pins ps_tx_width/S_AXIS]
connect_bd_intf_net -intf_net ps_tx_width_M_AXIS_to_oru_ps_tx [siderix_bd_object get_bd_intf_pins ps_tx_width/M_AXIS] [siderix_bd_object get_bd_intf_pins oru/ps_tx]
connect_bd_net -net rfdc_axis_clock [siderix_bd_object get_bd_pins radio_mts_clock/clk_out1] [siderix_bd_object get_bd_pins oru/clk] [siderix_bd_object get_bd_pins rfdc/s_axi_aclk] [siderix_bd_object get_bd_pins irq1/src_clk] [siderix_bd_object get_bd_pins irq2/src_clk] [siderix_bd_object get_bd_pins irq3/src_clk] [siderix_bd_object get_bd_pins irq4/src_clk] [siderix_bd_object get_bd_pins irq5/src_clk] [siderix_bd_object get_bd_pins memory/aclk] [siderix_bd_object get_bd_pins radio_control/aclk1] [siderix_bd_object get_bd_pins ps/saxihpc0_fpd_aclk] [siderix_bd_object get_bd_pins radio_reset/slowest_sync_clk] [siderix_bd_object get_bd_pins radio_control_reset_sync/dest_clk] [siderix_bd_object get_bd_pins radio_mts_sysref/dest_clk] [siderix_bd_object get_bd_pins radio_timebase/clk] [siderix_bd_object get_bd_pins radio_phase_epoch/clk] [siderix_bd_object get_bd_pins radio_sample_grid/clk] [siderix_bd_object get_bd_pins radio_time_command/s_axi_aclk] [siderix_bd_object get_bd_pins radio_time_clock/s_axi_aclk] [siderix_bd_object get_bd_pins radio_arm/s_axi_aclk] [siderix_bd_object get_bd_pins tx0_fir/aclk] [siderix_bd_object get_bd_pins tx0_fifo/s_axis_aclk] [siderix_bd_object get_bd_pins tx0_sample/clk] [siderix_bd_object get_bd_pins rx0_fir/aclk] [siderix_bd_object get_bd_pins rx0_fifo/s_axis_aclk] [siderix_bd_object get_bd_pins rx0_sample/clk] [siderix_bd_object get_bd_pins tx0_dac/clk] [siderix_bd_object get_bd_pins tx0_fir_fault/clk] [siderix_bd_object get_bd_pins rx0_adc/clk] [siderix_bd_object get_bd_pins tx1_fir/aclk] [siderix_bd_object get_bd_pins tx1_fifo/s_axis_aclk] [siderix_bd_object get_bd_pins tx1_sample/clk] [siderix_bd_object get_bd_pins rx1_fir/aclk] [siderix_bd_object get_bd_pins rx1_fifo/s_axis_aclk] [siderix_bd_object get_bd_pins rx1_sample/clk] [siderix_bd_object get_bd_pins tx1_dac/clk] [siderix_bd_object get_bd_pins tx1_fir_fault/clk] [siderix_bd_object get_bd_pins rx1_adc/clk] [siderix_bd_object get_bd_pins oru_records/s_axi_aclk] [siderix_bd_object get_bd_pins oru_dma/s_axi_lite_aclk] [siderix_bd_object get_bd_pins oru_dma/m_axi_sg_aclk] [siderix_bd_object get_bd_pins oru_dma/m_axi_mm2s_aclk] [siderix_bd_object get_bd_pins oru_dma/m_axi_s2mm_aclk] [siderix_bd_object get_bd_pins eth_phy/control_clk] [siderix_bd_object get_bd_pins eth_phc/clk] [siderix_bd_object get_bd_pins eth_frame/clk] [siderix_bd_object get_bd_pins eth_envelope/clk] [siderix_bd_object get_bd_pins eth_rx_width/aclk] [siderix_bd_object get_bd_pins eth_tx_width/aclk] [siderix_bd_object get_bd_pins eth_mac_width/aclk] [siderix_bd_object get_bd_pins eth_tx_fifo/s_axis_aclk] [siderix_bd_object get_bd_pins eth_csr/clk] [siderix_bd_object get_bd_pins ps_up/aclk] [siderix_bd_object get_bd_pins ps_frame/rx_clk] [siderix_bd_object get_bd_pins ps_frame/clk] [siderix_bd_object get_bd_pins ps_down/aclk] [siderix_bd_object get_bd_pins timing_monitor/radio_clk] [siderix_bd_object get_bd_pins radio_tdd_switch/clk] [siderix_bd_object get_bd_pins radio_tdd_switch/radio_clk] [siderix_bd_object get_bd_pins radio_ready/src_clk]
connect_bd_net -net rfdc_axis_reset [siderix_bd_object get_bd_pins radio_reset/peripheral_aresetn] [siderix_bd_object get_bd_pins oru/rst_n] [siderix_bd_object get_bd_pins memory/aresetn] [siderix_bd_object get_bd_pins radio_timebase/rst_n] [siderix_bd_object get_bd_pins radio_phase_epoch/rst_n] [siderix_bd_object get_bd_pins radio_sample_grid/rst_n] [siderix_bd_object get_bd_pins eth_frame/rst_n] [siderix_bd_object get_bd_pins eth_envelope/rst_n] [siderix_bd_object get_bd_pins eth_rx_width/aresetn] [siderix_bd_object get_bd_pins eth_tx_width/aresetn] [siderix_bd_object get_bd_pins eth_mac_width/aresetn] [siderix_bd_object get_bd_pins eth_tx_fifo/s_axis_aresetn] [siderix_bd_object get_bd_pins ps_up/aresetn] [siderix_bd_object get_bd_pins ps_frame/rst_n] [siderix_bd_object get_bd_pins ps_down/aresetn] [siderix_bd_object get_bd_pins radio_csr_reset/Op2]
connect_bd_net -net const_1_1_dout [siderix_bd_object get_bd_pins const_1_1/dout] [siderix_bd_object get_bd_pins ps_reset/dcm_locked] [siderix_bd_object get_bd_ports sfp_tx_disable_b] [siderix_bd_object get_bd_pins ps_frame/link_up]
connect_bd_net -net const_1_0_dout [siderix_bd_object get_bd_pins const_1_0/dout] [siderix_bd_object get_bd_pins ps_reset/aux_reset_in] [siderix_bd_object get_bd_pins ps_reset/mb_debug_sys_rst] [siderix_bd_object get_bd_pins radio_reset/aux_reset_in] [siderix_bd_object get_bd_pins radio_reset/mb_debug_sys_rst] [siderix_bd_object get_bd_pins eth_phc/pps_in] [siderix_bd_object get_bd_pins radio_control_reset/aux_reset_in] [siderix_bd_object get_bd_pins radio_control_reset/mb_debug_sys_rst] [siderix_bd_object get_bd_pins ps_frame/rx_rst] [siderix_bd_object get_bd_pins ps_frame/s_rx_timestamp] [siderix_bd_object get_bd_pins ps_frame/s_rx_timestamp_valid] [siderix_bd_object get_bd_pins ps_frame/s_fronthaul_tvalid]
connect_bd_net -net ps_pl_resetn0 [siderix_bd_object get_bd_pins ps/pl_resetn0] [siderix_bd_object get_bd_pins ps_reset/ext_reset_in] [siderix_bd_object get_bd_pins radio_reset/ext_reset_in] [siderix_bd_object get_bd_pins radio_control_reset/ext_reset_in]
connect_bd_net -net ps_clock [siderix_bd_object get_bd_pins ps/pl_clk0] [siderix_bd_object get_bd_pins ps/maxihpm0_fpd_aclk] [siderix_bd_object get_bd_pins control/aclk] [siderix_bd_object get_bd_pins ps_reset/slowest_sync_clk] [siderix_bd_object get_bd_pins radio_mts_clock/s_axi_aclk] [siderix_bd_object get_bd_pins radio_mts_clock/ref_clk] [siderix_bd_object get_bd_pins eth_phy/dclk] [siderix_bd_object get_bd_pins eth_phc/sample_clk] [siderix_bd_object get_bd_pins irq1/dest_clk] [siderix_bd_object get_bd_pins irq2/dest_clk] [siderix_bd_object get_bd_pins irq3/dest_clk] [siderix_bd_object get_bd_pins irq4/dest_clk] [siderix_bd_object get_bd_pins irq5/dest_clk] [siderix_bd_object get_bd_pins clock_spi_mux/s_axi_aclk] [siderix_bd_object get_bd_pins timing_monitor/clk] [siderix_bd_object get_bd_pins radio_control/aclk] [siderix_bd_object get_bd_pins radio_control_reset/slowest_sync_clk] [siderix_bd_object get_bd_pins radio_ready/dest_clk]
connect_bd_net -net ps_reset_peripheral_aresetn [siderix_bd_object get_bd_pins ps_reset/peripheral_aresetn] [siderix_bd_object get_bd_pins control/aresetn] [siderix_bd_object get_bd_pins radio_mts_clock/s_axi_aresetn] [siderix_bd_object get_bd_pins clock_spi_mux/s_axi_aresetn] [siderix_bd_object get_bd_pins timing_monitor/rst_n]
connect_bd_net -net radio_mts_clock_locked [siderix_bd_object get_bd_pins radio_mts_clock/locked] [siderix_bd_object get_bd_pins radio_timebase/clock_locked] [siderix_bd_object get_bd_pins radio_ready/src_in]
connect_bd_net -net radio_pl_clk [siderix_bd_object get_bd_pins radio_input/IBUF_OUT] [siderix_bd_object get_bd_pins radio_pl_clock_bufg/BUFG_I]
connect_bd_net -net radio_pl_clock_bufg_BUFG_O [siderix_bd_object get_bd_pins radio_pl_clock_bufg/BUFG_O] [siderix_bd_object get_bd_pins radio_mts_clock/clk_in1] [siderix_bd_object get_bd_pins radio_mts_sysref/src_clk]
connect_bd_net -net radio_pl_sysref [siderix_bd_object get_bd_pins radio_sysref_input/IBUF_OUT] [siderix_bd_object get_bd_pins radio_mts_sysref/src_in]
connect_bd_net -net radio_mts_sysref_dest_out [siderix_bd_object get_bd_pins radio_mts_sysref/dest_out] [siderix_bd_object get_bd_pins rfdc/user_sysref_adc] [siderix_bd_object get_bd_pins rfdc/user_sysref_dac]
connect_bd_net -net radio_time_command_gpio_io_o [siderix_bd_object get_bd_pins radio_time_command/gpio_io_o] [siderix_bd_object get_bd_pins radio_timebase/epoch_sequence]
connect_bd_net -net radio_timebase_time_seconds [siderix_bd_object get_bd_pins radio_timebase/time_seconds] [siderix_bd_object get_bd_pins radio_time_clock/gpio_io_i]
connect_bd_net -net radio_timebase_status [siderix_bd_object get_bd_pins radio_timebase/status] [siderix_bd_object get_bd_pins radio_time_clock/gpio2_io_i]
connect_bd_net -net radio_timebase_time_valid [siderix_bd_object get_bd_pins radio_timebase/time_valid] [siderix_bd_object get_bd_pins radio_phase_epoch/time_valid] [siderix_bd_object get_bd_pins radio_status/In2] [siderix_bd_object get_bd_pins radio_tdd_switch/time_valid]
connect_bd_net -net radio_timebase_time_cycles [siderix_bd_object get_bd_pins radio_timebase/time_cycles] [siderix_bd_object get_bd_pins radio_phase_epoch/time_cycles] [siderix_bd_object get_bd_pins radio_tdd_switch/time_cycles]
connect_bd_net -net radio_arm_gpio_io_o [siderix_bd_object get_bd_pins radio_arm/gpio_io_o] [siderix_bd_object get_bd_pins radio_arm_bit/Din] [siderix_bd_object get_bd_pins radio_reset_bit/Din]
connect_bd_net -net radio_health_Res [siderix_bd_object get_bd_pins radio_health/Res] [siderix_bd_object get_bd_pins radio_request/Op2] [siderix_bd_object get_bd_pins radio_tdd_switch/healthy]
connect_bd_net -net radio_fault_any_Res [siderix_bd_object get_bd_pins radio_fault_any/Res] [siderix_bd_object get_bd_pins radio_health/Op1]
connect_bd_net -net radio_faults_dout [siderix_bd_object get_bd_pins radio_faults/dout] [siderix_bd_object get_bd_pins radio_fault_any/Op1] [siderix_bd_object get_bd_pins radio_status/In0]
connect_bd_net -net radio_phase_epoch_armed [siderix_bd_object get_bd_pins radio_phase_epoch/armed] [siderix_bd_object get_bd_pins radio_status/In1] [siderix_bd_object get_bd_pins tx0_sample/armed] [siderix_bd_object get_bd_pins tx0_dac/armed] [siderix_bd_object get_bd_pins tx1_sample/armed] [siderix_bd_object get_bd_pins tx1_dac/armed] [siderix_bd_object get_bd_pins radio_tdd_switch/armed]
connect_bd_net -net radio_status_dout [siderix_bd_object get_bd_pins radio_status/dout] [siderix_bd_object get_bd_pins radio_status_extend/din]
connect_bd_net -net radio_status_extend_dout [siderix_bd_object get_bd_pins radio_status_extend/dout] [siderix_bd_object get_bd_pins radio_arm/gpio2_io_i]
connect_bd_net -net oru_tx0_tdata [siderix_bd_object get_bd_pins oru/tx0_tdata] [siderix_bd_object get_bd_pins tx0_sample/sample_data]
connect_bd_net -net tx0_sample_fir_data [siderix_bd_object get_bd_pins tx0_sample/fir_data] [siderix_bd_object get_bd_pins tx0_fir/s_axis_data_tdata]
connect_bd_net -net oru_tx0_tvalid [siderix_bd_object get_bd_pins oru/tx0_tvalid] [siderix_bd_object get_bd_pins tx0_sample/sample_valid]
connect_bd_net -net tx0_sample_fir_valid [siderix_bd_object get_bd_pins tx0_sample/fir_valid] [siderix_bd_object get_bd_pins tx0_fir/s_axis_data_tvalid]
connect_bd_net -net tx0_fir_s_axis_data_tready [siderix_bd_object get_bd_pins tx0_fir/s_axis_data_tready] [siderix_bd_object get_bd_pins radio_sample_grid/tx0_fir_ready] [siderix_bd_object get_bd_pins tx0_sample/fir_ready]
connect_bd_net -net tx0_fir_m_axis_data_tdata [siderix_bd_object get_bd_pins tx0_fir/m_axis_data_tdata] [siderix_bd_object get_bd_pins tx0_fifo/s_axis_tdata]
connect_bd_net -net tx0_fir_m_axis_data_tvalid [siderix_bd_object get_bd_pins tx0_fir/m_axis_data_tvalid] [siderix_bd_object get_bd_pins tx0_fir_fault/valid]
connect_bd_net -net tx0_fifo_s_axis_tready [siderix_bd_object get_bd_pins tx0_fifo/s_axis_tready] [siderix_bd_object get_bd_pins tx0_fir_fault/ready] [siderix_bd_object get_bd_pins radio_sample_grid/tx0_ready]
connect_bd_net -net tx0_fifo_m_axis_tdata [siderix_bd_object get_bd_pins tx0_fifo/m_axis_tdata] [siderix_bd_object get_bd_pins tx0_dac/fifo_data]
connect_bd_net -net tx0_fifo_m_axis_tvalid [siderix_bd_object get_bd_pins tx0_fifo/m_axis_tvalid] [siderix_bd_object get_bd_pins tx0_dac/fifo_valid]
connect_bd_net -net tx0_fifo_m_axis_tready [siderix_bd_object get_bd_pins tx0_fifo/m_axis_tready] [siderix_bd_object get_bd_pins tx0_dac/fifo_ready]
connect_bd_net -net rx0_adc_fifo_data [siderix_bd_object get_bd_pins rx0_adc/fifo_data] [siderix_bd_object get_bd_pins rx0_fifo/s_axis_tdata]
connect_bd_net -net rx0_adc_fifo_valid [siderix_bd_object get_bd_pins rx0_adc/fifo_valid] [siderix_bd_object get_bd_pins rx0_fifo/s_axis_tvalid]
connect_bd_net -net rx0_adc_fifo_ready [siderix_bd_object get_bd_pins rx0_adc/fifo_ready] [siderix_bd_object get_bd_pins rx0_fifo/s_axis_tready] [siderix_bd_object get_bd_pins radio_sample_grid/rx0_ready]
connect_bd_net -net rx0_fir_m_axis_data_tdata [siderix_bd_object get_bd_pins rx0_fir/m_axis_data_tdata] [siderix_bd_object get_bd_pins rx0_sample/fir_data]
connect_bd_net -net rx0_sample_sample_data [siderix_bd_object get_bd_pins rx0_sample/sample_data] [siderix_bd_object get_bd_pins oru/rx0_tdata] [siderix_bd_object get_bd_pins oru/rx0_prach_tdata]
connect_bd_net -net rx0_fir_m_axis_data_tvalid [siderix_bd_object get_bd_pins rx0_fir/m_axis_data_tvalid] [siderix_bd_object get_bd_pins rx0_sample/fir_valid]
connect_bd_net -net rx0_sample_sample_valid [siderix_bd_object get_bd_pins rx0_sample/sample_valid] [siderix_bd_object get_bd_pins oru/rx0_tvalid] [siderix_bd_object get_bd_pins oru/rx0_prach_tvalid]
connect_bd_net -net tx0_sample_faults [siderix_bd_object get_bd_pins tx0_sample/faults] [siderix_bd_object get_bd_pins radio_faults/In0]
connect_bd_net -net tx0_dac_faults [siderix_bd_object get_bd_pins tx0_dac/faults] [siderix_bd_object get_bd_pins radio_faults/In1]
connect_bd_net -net tx0_fir_fault_fault [siderix_bd_object get_bd_pins tx0_fir_fault/fault] [siderix_bd_object get_bd_pins radio_faults/In2]
connect_bd_net -net rx0_adc_faults [siderix_bd_object get_bd_pins rx0_adc/faults] [siderix_bd_object get_bd_pins radio_faults/In3]
connect_bd_net -net rx0_sample_fault [siderix_bd_object get_bd_pins rx0_sample/fault] [siderix_bd_object get_bd_pins radio_faults/In4]
connect_bd_net -net oru_tx1_tdata [siderix_bd_object get_bd_pins oru/tx1_tdata] [siderix_bd_object get_bd_pins tx1_sample/sample_data]
connect_bd_net -net tx1_sample_fir_data [siderix_bd_object get_bd_pins tx1_sample/fir_data] [siderix_bd_object get_bd_pins tx1_fir/s_axis_data_tdata]
connect_bd_net -net oru_tx1_tvalid [siderix_bd_object get_bd_pins oru/tx1_tvalid] [siderix_bd_object get_bd_pins tx1_sample/sample_valid]
connect_bd_net -net tx1_sample_fir_valid [siderix_bd_object get_bd_pins tx1_sample/fir_valid] [siderix_bd_object get_bd_pins tx1_fir/s_axis_data_tvalid]
connect_bd_net -net tx1_fir_s_axis_data_tready [siderix_bd_object get_bd_pins tx1_fir/s_axis_data_tready] [siderix_bd_object get_bd_pins radio_sample_grid/tx1_fir_ready] [siderix_bd_object get_bd_pins tx1_sample/fir_ready]
connect_bd_net -net tx1_fir_m_axis_data_tdata [siderix_bd_object get_bd_pins tx1_fir/m_axis_data_tdata] [siderix_bd_object get_bd_pins tx1_fifo/s_axis_tdata]
connect_bd_net -net tx1_fir_m_axis_data_tvalid [siderix_bd_object get_bd_pins tx1_fir/m_axis_data_tvalid] [siderix_bd_object get_bd_pins tx1_fir_fault/valid]
connect_bd_net -net tx1_fifo_s_axis_tready [siderix_bd_object get_bd_pins tx1_fifo/s_axis_tready] [siderix_bd_object get_bd_pins tx1_fir_fault/ready] [siderix_bd_object get_bd_pins radio_sample_grid/tx1_ready]
connect_bd_net -net tx1_fifo_m_axis_tdata [siderix_bd_object get_bd_pins tx1_fifo/m_axis_tdata] [siderix_bd_object get_bd_pins tx1_dac/fifo_data]
connect_bd_net -net tx1_fifo_m_axis_tvalid [siderix_bd_object get_bd_pins tx1_fifo/m_axis_tvalid] [siderix_bd_object get_bd_pins tx1_dac/fifo_valid]
connect_bd_net -net tx1_fifo_m_axis_tready [siderix_bd_object get_bd_pins tx1_fifo/m_axis_tready] [siderix_bd_object get_bd_pins tx1_dac/fifo_ready]
connect_bd_net -net rx1_adc_fifo_data [siderix_bd_object get_bd_pins rx1_adc/fifo_data] [siderix_bd_object get_bd_pins rx1_fifo/s_axis_tdata]
connect_bd_net -net rx1_adc_fifo_valid [siderix_bd_object get_bd_pins rx1_adc/fifo_valid] [siderix_bd_object get_bd_pins rx1_fifo/s_axis_tvalid]
connect_bd_net -net rx1_adc_fifo_ready [siderix_bd_object get_bd_pins rx1_adc/fifo_ready] [siderix_bd_object get_bd_pins rx1_fifo/s_axis_tready] [siderix_bd_object get_bd_pins radio_sample_grid/rx1_ready]
connect_bd_net -net rx1_fir_m_axis_data_tdata [siderix_bd_object get_bd_pins rx1_fir/m_axis_data_tdata] [siderix_bd_object get_bd_pins rx1_sample/fir_data]
connect_bd_net -net rx1_sample_sample_data [siderix_bd_object get_bd_pins rx1_sample/sample_data] [siderix_bd_object get_bd_pins oru/rx1_tdata] [siderix_bd_object get_bd_pins oru/rx1_prach_tdata]
connect_bd_net -net rx1_fir_m_axis_data_tvalid [siderix_bd_object get_bd_pins rx1_fir/m_axis_data_tvalid] [siderix_bd_object get_bd_pins rx1_sample/fir_valid]
connect_bd_net -net rx1_sample_sample_valid [siderix_bd_object get_bd_pins rx1_sample/sample_valid] [siderix_bd_object get_bd_pins oru/rx1_tvalid] [siderix_bd_object get_bd_pins oru/rx1_prach_tvalid]
connect_bd_net -net tx1_sample_faults [siderix_bd_object get_bd_pins tx1_sample/faults] [siderix_bd_object get_bd_pins radio_faults/In5]
connect_bd_net -net tx1_dac_faults [siderix_bd_object get_bd_pins tx1_dac/faults] [siderix_bd_object get_bd_pins radio_faults/In6]
connect_bd_net -net tx1_fir_fault_fault [siderix_bd_object get_bd_pins tx1_fir_fault/fault] [siderix_bd_object get_bd_pins radio_faults/In7]
connect_bd_net -net rx1_adc_faults [siderix_bd_object get_bd_pins rx1_adc/faults] [siderix_bd_object get_bd_pins radio_faults/In8]
connect_bd_net -net rx1_sample_fault [siderix_bd_object get_bd_pins rx1_sample/fault] [siderix_bd_object get_bd_pins radio_faults/In9]
connect_bd_net -net const_32_0_dout [siderix_bd_object get_bd_pins const_32_0/dout] [siderix_bd_object get_bd_pins eth_frame/filter_low] [siderix_bd_object get_bd_pins eth_frame/filter_high] [siderix_bd_object get_bd_pins ps_frame/filter_low] [siderix_bd_object get_bd_pins ps_frame/filter_high]
connect_bd_net -net oru_records_axi_str_txd_tdata [siderix_bd_object get_bd_pins oru_records/axi_str_txd_tdata] [siderix_bd_object get_bd_pins oru/grants_tdata]
connect_bd_net -net oru_records_axi_str_txd_tvalid [siderix_bd_object get_bd_pins oru_records/axi_str_txd_tvalid] [siderix_bd_object get_bd_pins oru/grants_tvalid]
connect_bd_net -net oru_records_axi_str_txd_tready [siderix_bd_object get_bd_pins oru_records/axi_str_txd_tready] [siderix_bd_object get_bd_pins oru/grants_tready]
connect_bd_net -net ps_reset_peripheral_reset [siderix_bd_object get_bd_pins ps_reset/peripheral_reset] [siderix_bd_object get_bd_pins eth_phy/sys_reset]
connect_bd_net -net eth_phy_gt_gtrefclk00_in [siderix_bd_object get_bd_pins eth_phy/gt_gtrefclk00_in] [siderix_bd_object get_bd_pins eth_gt/gtrefclk00_in]
connect_bd_net -net eth_phy_gt_qpll0reset_in [siderix_bd_object get_bd_pins eth_phy/gt_qpll0reset_in] [siderix_bd_object get_bd_pins eth_gt/qpll0reset_in]
connect_bd_net -net eth_phy_gt_qpll0lock_out [siderix_bd_object get_bd_pins eth_phy/gt_qpll0lock_out] [siderix_bd_object get_bd_pins eth_gt/qpll0lock_out]
connect_bd_net -net eth_phy_gt_gtwiz_userclk_tx_active_in [siderix_bd_object get_bd_pins eth_phy/gt_gtwiz_userclk_tx_active_in] [siderix_bd_object get_bd_pins eth_gt/gtwiz_userclk_tx_active_in]
connect_bd_net -net eth_phy_gt_gtwiz_userclk_rx_active_in [siderix_bd_object get_bd_pins eth_phy/gt_gtwiz_userclk_rx_active_in] [siderix_bd_object get_bd_pins eth_gt/gtwiz_userclk_rx_active_in]
connect_bd_net -net eth_phy_gt_gtwiz_reset_tx_done_in [siderix_bd_object get_bd_pins eth_phy/gt_gtwiz_reset_tx_done_in] [siderix_bd_object get_bd_pins eth_gt/gtwiz_reset_tx_done_in]
connect_bd_net -net eth_phy_gt_gtwiz_reset_rx_done_in [siderix_bd_object get_bd_pins eth_phy/gt_gtwiz_reset_rx_done_in] [siderix_bd_object get_bd_pins eth_gt/gtwiz_reset_rx_done_in]
connect_bd_net -net eth_phy_gt_gtrxreset_in [siderix_bd_object get_bd_pins eth_phy/gt_gtrxreset_in] [siderix_bd_object get_bd_pins eth_gt/gtrxreset_in]
connect_bd_net -net eth_phy_gt_gttxreset_in [siderix_bd_object get_bd_pins eth_phy/gt_gttxreset_in] [siderix_bd_object get_bd_pins eth_gt/gttxreset_in]
connect_bd_net -net eth_phy_gt_rxprogdivreset_in [siderix_bd_object get_bd_pins eth_phy/gt_rxprogdivreset_in] [siderix_bd_object get_bd_pins eth_gt/rxprogdivreset_in]
connect_bd_net -net eth_phy_gt_txprogdivreset_in [siderix_bd_object get_bd_pins eth_phy/gt_txprogdivreset_in] [siderix_bd_object get_bd_pins eth_gt/txprogdivreset_in]
connect_bd_net -net eth_phy_gt_rxuserrdy_in [siderix_bd_object get_bd_pins eth_phy/gt_rxuserrdy_in] [siderix_bd_object get_bd_pins eth_gt/rxuserrdy_in]
connect_bd_net -net eth_phy_gt_txuserrdy_in [siderix_bd_object get_bd_pins eth_phy/gt_txuserrdy_in] [siderix_bd_object get_bd_pins eth_gt/txuserrdy_in]
connect_bd_net -net eth_phy_gt_rxusrclk_in [siderix_bd_object get_bd_pins eth_phy/gt_rxusrclk_in] [siderix_bd_object get_bd_pins eth_gt/rxusrclk_in]
connect_bd_net -net eth_phy_gt_rxusrclk2_in [siderix_bd_object get_bd_pins eth_phy/gt_rxusrclk2_in] [siderix_bd_object get_bd_pins eth_gt/rxusrclk2_in]
connect_bd_net -net eth_phy_gt_txusrclk_in [siderix_bd_object get_bd_pins eth_phy/gt_txusrclk_in] [siderix_bd_object get_bd_pins eth_gt/txusrclk_in]
connect_bd_net -net eth_phy_gt_txusrclk2_in [siderix_bd_object get_bd_pins eth_phy/gt_txusrclk2_in] [siderix_bd_object get_bd_pins eth_gt/txusrclk2_in]
connect_bd_net -net eth_phy_gt_rxpd_in [siderix_bd_object get_bd_pins eth_phy/gt_rxpd_in] [siderix_bd_object get_bd_pins eth_gt/rxpd_in]
connect_bd_net -net eth_phy_gt_txpd_in [siderix_bd_object get_bd_pins eth_phy/gt_txpd_in] [siderix_bd_object get_bd_pins eth_gt/txpd_in]
connect_bd_net -net eth_phy_gt_gtyrxp_in [siderix_bd_object get_bd_pins eth_phy/gt_gtyrxp_in] [siderix_bd_object get_bd_pins eth_gt/gtyrxp_in]
connect_bd_net -net eth_phy_gt_gtyrxn_in [siderix_bd_object get_bd_pins eth_phy/gt_gtyrxn_in] [siderix_bd_object get_bd_pins eth_gt/gtyrxn_in]
connect_bd_net -net eth_phy_gt_gtytxp_out [siderix_bd_object get_bd_pins eth_phy/gt_gtytxp_out] [siderix_bd_object get_bd_pins eth_gt/gtytxp_out]
connect_bd_net -net eth_phy_gt_gtytxn_out [siderix_bd_object get_bd_pins eth_phy/gt_gtytxn_out] [siderix_bd_object get_bd_pins eth_gt/gtytxn_out]
connect_bd_net -net eth_phy_gt_txdata_in [siderix_bd_object get_bd_pins eth_phy/gt_txdata_in] [siderix_bd_object get_bd_pins eth_gt/txdata_in]
connect_bd_net -net eth_phy_gt_txheader_in [siderix_bd_object get_bd_pins eth_phy/gt_txheader_in] [siderix_bd_object get_bd_pins eth_gt/txheader_in]
connect_bd_net -net eth_phy_gt_txsequence_in [siderix_bd_object get_bd_pins eth_phy/gt_txsequence_in] [siderix_bd_object get_bd_pins eth_gt/txsequence_in]
connect_bd_net -net eth_phy_gt_rxdata_out [siderix_bd_object get_bd_pins eth_phy/gt_rxdata_out] [siderix_bd_object get_bd_pins eth_gt/rxdata_out]
connect_bd_net -net eth_phy_gt_rxheader_out [siderix_bd_object get_bd_pins eth_phy/gt_rxheader_out] [siderix_bd_object get_bd_pins eth_gt/rxheader_out]
connect_bd_net -net eth_phy_gt_rxdatavalid_out [siderix_bd_object get_bd_pins eth_phy/gt_rxdatavalid_out] [siderix_bd_object get_bd_pins eth_gt/rxdatavalid_out]
connect_bd_net -net eth_phy_gt_rxheadervalid_out [siderix_bd_object get_bd_pins eth_phy/gt_rxheadervalid_out] [siderix_bd_object get_bd_pins eth_gt/rxheadervalid_out]
connect_bd_net -net eth_phy_gt_rxgearboxslip_in [siderix_bd_object get_bd_pins eth_phy/gt_rxgearboxslip_in] [siderix_bd_object get_bd_pins eth_gt/rxgearboxslip_in]
connect_bd_net -net eth_phy_gt_rxlpmen_in [siderix_bd_object get_bd_pins eth_phy/gt_rxlpmen_in] [siderix_bd_object get_bd_pins eth_gt/rxlpmen_in]
connect_bd_net -net eth_phy_gt_rxoutclksel_in [siderix_bd_object get_bd_pins eth_phy/gt_rxoutclksel_in] [siderix_bd_object get_bd_pins eth_gt/rxoutclksel_in]
connect_bd_net -net eth_phy_gt_txoutclksel_in [siderix_bd_object get_bd_pins eth_phy/gt_txoutclksel_in] [siderix_bd_object get_bd_pins eth_gt/txoutclksel_in]
connect_bd_net -net eth_phy_gt_txoutclk_out [siderix_bd_object get_bd_pins eth_phy/gt_txoutclk_out] [siderix_bd_object get_bd_pins eth_gt/txoutclk_out]
connect_bd_net -net eth_phy_gt_rxoutclk_out [siderix_bd_object get_bd_pins eth_phy/gt_rxoutclk_out] [siderix_bd_object get_bd_pins eth_gt/rxoutclk_out]
connect_bd_net -net eth_phy_gt_rxrecclkout_out [siderix_bd_object get_bd_pins eth_phy/gt_rxrecclkout_out] [siderix_bd_object get_bd_pins eth_gt/rxrecclkout_out]
connect_bd_net -net eth_phy_gt_txpmaresetdone_out [siderix_bd_object get_bd_pins eth_phy/gt_txpmaresetdone_out] [siderix_bd_object get_bd_pins eth_gt/txpmaresetdone_out]
connect_bd_net -net eth_phy_gt_rxpmaresetdone_out [siderix_bd_object get_bd_pins eth_phy/gt_rxpmaresetdone_out] [siderix_bd_object get_bd_pins eth_gt/rxpmaresetdone_out]
connect_bd_net -net eth_phy_gt_txprgdivresetdone_out [siderix_bd_object get_bd_pins eth_phy/gt_txprgdivresetdone_out] [siderix_bd_object get_bd_pins eth_gt/txprgdivresetdone_out]
connect_bd_net -net eth_phy_gt_txresetdone_out [siderix_bd_object get_bd_pins eth_phy/gt_txresetdone_out] [siderix_bd_object get_bd_pins eth_gt/txresetdone_out]
connect_bd_net -net eth_phy_gt_rxresetdone_out [siderix_bd_object get_bd_pins eth_phy/gt_rxresetdone_out] [siderix_bd_object get_bd_pins eth_gt/rxresetdone_out]
connect_bd_net -net eth_phy_gt_gtpowergood_out [siderix_bd_object get_bd_pins eth_phy/gt_gtpowergood_out] [siderix_bd_object get_bd_pins eth_gt/gtpowergood_out]
connect_bd_net -net eth_phy_gt_rxcdrlock_out [siderix_bd_object get_bd_pins eth_phy/gt_rxcdrlock_out] [siderix_bd_object get_bd_pins eth_gt/rxcdrlock_out]
connect_bd_net -net qsfp_rx_p [siderix_bd_object get_bd_ports qsfp_rx_p] [siderix_bd_object get_bd_pins eth_phy/gt_rx_p]
connect_bd_net -net qsfp_rx_n [siderix_bd_object get_bd_ports qsfp_rx_n] [siderix_bd_object get_bd_pins eth_phy/gt_rx_n]
connect_bd_net -net qsfp_tx_p [siderix_bd_object get_bd_ports qsfp_tx_p] [siderix_bd_object get_bd_pins eth_phy/gt_tx_p]
connect_bd_net -net qsfp_tx_n [siderix_bd_object get_bd_ports qsfp_tx_n] [siderix_bd_object get_bd_pins eth_phy/gt_tx_n]
connect_bd_net -net eth_phy_rx_clk [siderix_bd_object get_bd_pins eth_phy/rx_clk] [siderix_bd_object get_bd_pins eth_mac/rx_clk] [siderix_bd_object get_bd_pins eth_phc/rx_clk] [siderix_bd_object get_bd_pins eth_frame/rx_clk] [siderix_bd_object get_bd_pins eth_rx_pack/clk] [siderix_bd_object get_bd_pins timing_monitor/rx_clk]
connect_bd_net -net eth_phy_rx_rst [siderix_bd_object get_bd_pins eth_phy/rx_rst] [siderix_bd_object get_bd_pins eth_mac/rx_rst] [siderix_bd_object get_bd_pins eth_phc/rx_rst] [siderix_bd_object get_bd_pins eth_frame/rx_rst] [siderix_bd_object get_bd_pins eth_rx_pack/rst]
connect_bd_net -net eth_phy_tx_clk [siderix_bd_object get_bd_pins eth_phy/tx_clk] [siderix_bd_object get_bd_pins eth_mac/tx_clk] [siderix_bd_object get_bd_pins eth_phc/tx_clk] [siderix_bd_object get_bd_pins eth_tx_fifo/m_axis_aclk]
connect_bd_net -net eth_phy_tx_rst [siderix_bd_object get_bd_pins eth_phy/tx_rst] [siderix_bd_object get_bd_pins eth_mac/tx_rst] [siderix_bd_object get_bd_pins eth_phc/tx_rst]
connect_bd_net -net eth_phc_tx_ptp_time [siderix_bd_object get_bd_pins eth_phc/tx_ptp_time] [siderix_bd_object get_bd_pins eth_mac/tx_ptp_time]
connect_bd_net -net eth_phc_rx_ptp_time [siderix_bd_object get_bd_pins eth_phc/rx_ptp_time] [siderix_bd_object get_bd_pins eth_mac/rx_ptp_time]
connect_bd_net -net eth_phc_rx_ptp_locked [siderix_bd_object get_bd_pins eth_phc/rx_ptp_locked] [siderix_bd_object get_bd_pins eth_mac/rx_ptp_locked]
connect_bd_net -net eth_mac_tx_event_id [siderix_bd_object get_bd_pins eth_mac/tx_event_id] [siderix_bd_object get_bd_pins eth_phc/tx_event_id]
connect_bd_net -net eth_mac_tx_event_ts [siderix_bd_object get_bd_pins eth_mac/tx_event_ts] [siderix_bd_object get_bd_pins eth_phc/tx_event_ts]
connect_bd_net -net eth_mac_tx_event_valid [siderix_bd_object get_bd_pins eth_mac/tx_event_valid] [siderix_bd_object get_bd_pins eth_phc/tx_event_valid]
connect_bd_net -net eth_mac_tx_join_error [siderix_bd_object get_bd_pins eth_mac/tx_join_error] [siderix_bd_object get_bd_pins eth_phc/tx_join_error]
connect_bd_net -net eth_phc_second [siderix_bd_object get_bd_pins eth_phc/second] [siderix_bd_object get_bd_pins radio_timebase/second] [siderix_bd_object get_bd_pins timing_monitor/reference_pulse]
connect_bd_net -net eth_phc_second_seconds [siderix_bd_object get_bd_pins eth_phc/second_seconds] [siderix_bd_object get_bd_pins radio_timebase/second_seconds]
connect_bd_net -net eth_phc_time_step [siderix_bd_object get_bd_pins eth_phc/time_step] [siderix_bd_object get_bd_pins radio_timebase/phc_step] [siderix_bd_object get_bd_pins timing_monitor/reference_step]
connect_bd_net -net eth_mac_rx_ptp_timestamp [siderix_bd_object get_bd_pins eth_mac/rx_ptp_timestamp] [siderix_bd_object get_bd_pins eth_rx_pack/s_rx_timestamp]
connect_bd_net -net eth_rx_pack_m_rx_timestamp [siderix_bd_object get_bd_pins eth_rx_pack/m_rx_timestamp] [siderix_bd_object get_bd_pins eth_frame/s_rx_timestamp]
connect_bd_net -net eth_mac_rx_ptp_timestamp_valid [siderix_bd_object get_bd_pins eth_mac/rx_ptp_timestamp_valid] [siderix_bd_object get_bd_pins eth_rx_pack/s_rx_timestamp_valid]
connect_bd_net -net eth_rx_pack_m_rx_timestamp_valid [siderix_bd_object get_bd_pins eth_rx_pack/m_rx_timestamp_valid] [siderix_bd_object get_bd_pins eth_frame/s_rx_timestamp_valid]
connect_bd_net -net eth_frame_m_fronthaul_timestamp [siderix_bd_object get_bd_pins eth_frame/m_fronthaul_timestamp] [siderix_bd_object get_bd_pins eth_envelope/s_timestamp]
connect_bd_net -net eth_frame_m_fronthaul_timestamp_valid [siderix_bd_object get_bd_pins eth_frame/m_fronthaul_timestamp_valid] [siderix_bd_object get_bd_pins eth_envelope/s_timestamp_valid]
connect_bd_net -net eth_phy_pcs_status [siderix_bd_object get_bd_pins eth_phy/pcs_status] [siderix_bd_object get_bd_pins eth_csr/pcs_status]
connect_bd_net -net eth_frame_link_status [siderix_bd_object get_bd_pins eth_frame/link_status] [siderix_bd_object get_bd_pins eth_csr/link_status]
connect_bd_net -net eth_frame_rx_frames [siderix_bd_object get_bd_pins eth_frame/rx_frames] [siderix_bd_object get_bd_pins eth_csr/rx_frames]
connect_bd_net -net eth_frame_rx_drops [siderix_bd_object get_bd_pins eth_frame/rx_drops] [siderix_bd_object get_bd_pins eth_csr/rx_drops]
connect_bd_net -net eth_frame_tx_frames [siderix_bd_object get_bd_pins eth_frame/tx_frames] [siderix_bd_object get_bd_pins eth_csr/tx_frames]
connect_bd_net -net ps_frame_rx_frames [siderix_bd_object get_bd_pins ps_frame/rx_frames] [siderix_bd_object get_bd_pins eth_csr/ps_rx_frames]
connect_bd_net -net ps_frame_rx_drops [siderix_bd_object get_bd_pins ps_frame/rx_drops] [siderix_bd_object get_bd_pins eth_csr/ps_rx_drops]
connect_bd_net -net radio_mts_clock_interrupt [siderix_bd_object get_bd_pins radio_mts_clock/interrupt] [siderix_bd_object get_bd_pins radio_irqs/In4]
connect_bd_net -net rfdc_irq [siderix_bd_object get_bd_pins rfdc/irq] [siderix_bd_object get_bd_pins irq1/src_in]
connect_bd_net -net irq1_dest_out [siderix_bd_object get_bd_pins irq1/dest_out] [siderix_bd_object get_bd_pins radio_irqs/In3]
connect_bd_net -net oru_dma_mm2s_introut [siderix_bd_object get_bd_pins oru_dma/mm2s_introut] [siderix_bd_object get_bd_pins irq2/src_in]
connect_bd_net -net irq2_dest_out [siderix_bd_object get_bd_pins irq2/dest_out] [siderix_bd_object get_bd_pins radio_irqs/In0]
connect_bd_net -net oru_dma_s2mm_introut [siderix_bd_object get_bd_pins oru_dma/s2mm_introut] [siderix_bd_object get_bd_pins irq3/src_in]
connect_bd_net -net irq3_dest_out [siderix_bd_object get_bd_pins irq3/dest_out] [siderix_bd_object get_bd_pins radio_irqs/In1]
connect_bd_net -net eth_phc_irq [siderix_bd_object get_bd_pins eth_phc/irq] [siderix_bd_object get_bd_pins irq4/src_in]
connect_bd_net -net irq4_dest_out [siderix_bd_object get_bd_pins irq4/dest_out] [siderix_bd_object get_bd_pins radio_irqs/In2]
connect_bd_net -net oru_records_interrupt [siderix_bd_object get_bd_pins oru_records/interrupt] [siderix_bd_object get_bd_pins irq5/src_in]
connect_bd_net -net irq5_dest_out [siderix_bd_object get_bd_pins irq5/dest_out] [siderix_bd_object get_bd_pins radio_irqs/In5]
connect_bd_net -net radio_irqs_dout [siderix_bd_object get_bd_pins radio_irqs/dout] [siderix_bd_object get_bd_pins irq_extend/din]
connect_bd_net -net irq_extend_dout [siderix_bd_object get_bd_pins irq_extend/dout] [siderix_bd_object get_bd_pins ps/pl_ps_irq0]
connect_bd_net -net rf_reset_peripheral_aresetn [siderix_bd_object get_bd_pins radio_sample_grid/rf_rst_n] [siderix_bd_object get_bd_pins tx0_fifo/s_axis_aresetn] [siderix_bd_object get_bd_pins rx0_fifo/s_axis_aresetn] [siderix_bd_object get_bd_pins tx1_fifo/s_axis_aresetn] [siderix_bd_object get_bd_pins rx1_fifo/s_axis_aresetn]
connect_bd_net -net radio_arm_bit_Dout [siderix_bd_object get_bd_pins radio_arm_bit/Dout] [siderix_bd_object get_bd_pins radio_request/Op1]
connect_bd_net -net radio_reset_bit_Dout [siderix_bd_object get_bd_pins radio_reset_bit/Dout] [siderix_bd_object get_bd_pins rf_reset/aux_reset_in]
connect_bd_net -net rfdc_axis_clock [siderix_bd_object get_bd_pins radio_mts_clock/clk_out1] [siderix_bd_object get_bd_pins rf_reset/slowest_sync_clk]
connect_bd_net -net ps_pl_resetn0 [siderix_bd_object get_bd_pins ps/pl_resetn0] [siderix_bd_object get_bd_pins rf_reset/ext_reset_in]
connect_bd_net -net radio_mts_clock_locked [siderix_bd_object get_bd_pins radio_mts_clock/locked] [siderix_bd_object get_bd_pins rf_reset/dcm_locked]
connect_bd_net -net const_1_0_dout [siderix_bd_object get_bd_pins const_1_0/dout] [siderix_bd_object get_bd_pins rf_reset/mb_debug_sys_rst]
connect_bd_net -net radio_sample_grid_slot [siderix_bd_object get_bd_pins radio_sample_grid/slot] [siderix_bd_object get_bd_pins rx0_sample/slot] [siderix_bd_object get_bd_pins rx1_sample/slot] [siderix_bd_object get_bd_pins tx0_sample/slot] [siderix_bd_object get_bd_pins tx1_sample/slot]
connect_bd_net -net rf_reset_request [siderix_bd_object get_bd_pins rf_reset/peripheral_aresetn] [siderix_bd_object get_bd_pins radio_sample_grid/rf_request_n]
connect_bd_net -net radio_grid_phase [siderix_bd_object get_bd_pins radio_sample_grid/phase] [siderix_bd_object get_bd_pins rx0_sample/grid_phase] [siderix_bd_object get_bd_pins rx1_sample/grid_phase]
connect_bd_net -net rx0_alignment_phase [siderix_bd_object get_bd_pins rx0_sample/observed_phase] [siderix_bd_object get_bd_pins radio_status/In3]
connect_bd_net -net rx1_alignment_phase [siderix_bd_object get_bd_pins rx1_sample/observed_phase] [siderix_bd_object get_bd_pins radio_status/In4]
connect_bd_net -net rf_chain_active [siderix_bd_object get_bd_pins radio_sample_grid/active_n] [siderix_bd_object get_bd_pins tx0_sample/rst_n] [siderix_bd_object get_bd_pins rx0_sample/rst_n] [siderix_bd_object get_bd_pins tx0_dac/rst_n] [siderix_bd_object get_bd_pins tx0_fir_fault/rst_n] [siderix_bd_object get_bd_pins rx0_adc/rst_n] [siderix_bd_object get_bd_pins tx1_sample/rst_n] [siderix_bd_object get_bd_pins rx1_sample/rst_n] [siderix_bd_object get_bd_pins tx1_dac/rst_n] [siderix_bd_object get_bd_pins tx1_fir_fault/rst_n] [siderix_bd_object get_bd_pins rx1_adc/rst_n] [siderix_bd_object get_bd_pins radio_tdd_switch/rf_active]
connect_bd_net -net tx0_fir_transfer [siderix_bd_object get_bd_pins tx0_fir_fault/transfer_valid] [siderix_bd_object get_bd_pins tx0_fifo/s_axis_tvalid]
connect_bd_net -net tx1_fir_transfer [siderix_bd_object get_bd_pins tx1_fir_fault/transfer_valid] [siderix_bd_object get_bd_pins tx1_fifo/s_axis_tvalid]
connect_bd_net -net rx0_fir_ready [siderix_bd_object get_bd_pins rx0_fir/s_axis_data_tready] [siderix_bd_object get_bd_pins rx0_fifo/m_axis_tready] [siderix_bd_object get_bd_pins radio_sample_grid/rx0_fir_ready]
connect_bd_net -net rx1_fir_ready [siderix_bd_object get_bd_pins rx1_fir/s_axis_data_tready] [siderix_bd_object get_bd_pins rx1_fifo/m_axis_tready] [siderix_bd_object get_bd_pins radio_sample_grid/rx1_fir_ready]
connect_bd_net -net rf_fir_reset [siderix_bd_object get_bd_pins radio_sample_grid/fir_rst_n] [siderix_bd_object get_bd_pins tx0_fir/aresetn] [siderix_bd_object get_bd_pins tx1_fir/aresetn] [siderix_bd_object get_bd_pins rx0_fir/aresetn] [siderix_bd_object get_bd_pins rx1_fir/aresetn]
connect_bd_net -net clock_spi_select [siderix_bd_object get_bd_pins clock_spi_mux/gpio_io_o] [siderix_bd_object get_bd_ports clock_spi_select]
connect_bd_net -net recovered_clock_forward [siderix_bd_object get_bd_pins eth_phy/recovered_clock] [siderix_bd_object get_bd_pins synce_route/recovered_clock]
connect_bd_net -net cleaned_clock_p [siderix_bd_object get_bd_ports cleaned_clock_p] [siderix_bd_object get_bd_pins synce_route/cleaned_clock_p]
connect_bd_net -net cleaned_clock_n [siderix_bd_object get_bd_ports cleaned_clock_n] [siderix_bd_object get_bd_pins synce_route/cleaned_clock_n]
connect_bd_net -net lmk_reference_p [siderix_bd_object get_bd_ports lmk_reference_p] [siderix_bd_object get_bd_pins synce_route/lmk_reference_p]
connect_bd_net -net lmk_reference_n [siderix_bd_object get_bd_ports lmk_reference_n] [siderix_bd_object get_bd_pins synce_route/lmk_reference_n]
connect_bd_net -net recovery_p [siderix_bd_object get_bd_ports recovery_p] [siderix_bd_object get_bd_pins synce_route/recovery_p]
connect_bd_net -net recovery_n [siderix_bd_object get_bd_ports recovery_n] [siderix_bd_object get_bd_pins synce_route/recovery_n]
connect_bd_net -net fronthaul_frame_length [siderix_bd_object get_bd_pins eth_frame/m_fronthaul_length] [siderix_bd_object get_bd_pins eth_envelope/s_length]
connect_bd_net -net radio_ready_ps [siderix_bd_object get_bd_pins radio_ready/dest_out] [siderix_bd_object get_bd_pins radio_control_reset/dcm_locked]
connect_bd_net -net radio_control_aresetn [siderix_bd_object get_bd_pins radio_control_reset/peripheral_aresetn] [siderix_bd_object get_bd_pins radio_control/aresetn] [siderix_bd_object get_bd_pins radio_control_reset_sync/src_arst]
connect_bd_net -net radio_control_aresetn_radio [siderix_bd_object get_bd_pins radio_control_reset_sync/dest_arst] [siderix_bd_object get_bd_pins radio_csr_reset/Op1] [siderix_bd_object get_bd_pins radio_reset/dcm_locked]
connect_bd_net -net radio_csr_aresetn [siderix_bd_object get_bd_pins radio_csr_reset/Res] [siderix_bd_object get_bd_pins rfdc/s_axi_aresetn] [siderix_bd_object get_bd_pins radio_time_command/s_axi_aresetn] [siderix_bd_object get_bd_pins radio_time_clock/s_axi_aresetn] [siderix_bd_object get_bd_pins radio_arm/s_axi_aresetn] [siderix_bd_object get_bd_pins oru_records/s_axi_aresetn] [siderix_bd_object get_bd_pins oru_dma/axi_resetn] [siderix_bd_object get_bd_pins eth_phc/rst_n] [siderix_bd_object get_bd_pins eth_csr/rst_n] [siderix_bd_object get_bd_pins radio_tdd_switch/rst_n] [siderix_bd_object get_bd_pins radio_tdd_switch/radio_rst_n]
connect_bd_net -net eth_phy_tx_serdes_data [siderix_bd_object get_bd_pins eth_phy/tx_serdes_data] [siderix_bd_object get_bd_pins eth_pcs/tx_serdes_data_in_0]
connect_bd_net -net eth_phy_tx_header [siderix_bd_object get_bd_pins eth_phy/tx_header] [siderix_bd_object get_bd_pins eth_pcs/txheader_in_0]
connect_bd_net -net eth_phy_rx_serdes_data [siderix_bd_object get_bd_pins eth_phy/rx_serdes_data] [siderix_bd_object get_bd_pins eth_pcs/rx_serdes_data_out_0]
connect_bd_net -net eth_phy_rx_header [siderix_bd_object get_bd_pins eth_phy/rx_header] [siderix_bd_object get_bd_pins eth_pcs/rxheader_out_0]
connect_bd_net -net eth_phy_rx_header_valid [siderix_bd_object get_bd_pins eth_phy/rx_header_valid] [siderix_bd_object get_bd_pins eth_pcs/rxheadervalid_out_0]
connect_bd_net -net eth_phy_rx_data_valid [siderix_bd_object get_bd_pins eth_phy/rx_data_valid] [siderix_bd_object get_bd_pins eth_pcs/rxdatavalid_out_0]
connect_bd_net -net eth_phy_rx_gearbox_slip [siderix_bd_object get_bd_pins eth_phy/rx_gearbox_slip] [siderix_bd_object get_bd_pins eth_pcs/rxgearboxslip_in_0]
connect_bd_net -net eth_phy_tx_clk [siderix_bd_object get_bd_pins eth_phy/tx_clk] [siderix_bd_object get_bd_pins eth_pcs/tx_core_clk_0]
connect_bd_net -net eth_phy_rx_clk [siderix_bd_object get_bd_pins eth_phy/rx_clk] [siderix_bd_object get_bd_pins eth_pcs/rx_core_clk_0]
connect_bd_net -net eth_phy_rx_serdes_clk [siderix_bd_object get_bd_pins eth_phy/rx_serdes_clk] [siderix_bd_object get_bd_pins eth_pcs/rx_serdes_clk_0]
connect_bd_net -net eth_phy_tx_rst [siderix_bd_object get_bd_pins eth_phy/tx_rst] [siderix_bd_object get_bd_pins eth_pcs/tx_reset_0]
connect_bd_net -net eth_phy_rx_rst [siderix_bd_object get_bd_pins eth_phy/rx_rst] [siderix_bd_object get_bd_pins eth_pcs/rx_reset_0] [siderix_bd_object get_bd_pins eth_pcs/rx_serdes_reset_0]
connect_bd_net -net eth_phy_rx_block_lock [siderix_bd_object get_bd_pins eth_phy/rx_block_lock] [siderix_bd_object get_bd_pins eth_pcs/stat_rx_block_lock_0]
connect_bd_net -net eth_phy_rx_status [siderix_bd_object get_bd_pins eth_phy/rx_status] [siderix_bd_object get_bd_pins eth_pcs/stat_rx_status_0] [siderix_bd_object get_bd_pins eth_frame/link_up]
connect_bd_net -net eth_phy_hi_ber [siderix_bd_object get_bd_pins eth_phy/hi_ber] [siderix_bd_object get_bd_pins eth_pcs/stat_rx_hi_ber_0]
connect_bd_net -net const_1_0_dout [siderix_bd_object get_bd_pins const_1_0/dout] [siderix_bd_object get_bd_pins eth_phy/rx_reset_req] [siderix_bd_object get_bd_pins eth_pcs/ctl_rx_data_pattern_select_0] [siderix_bd_object get_bd_pins eth_pcs/ctl_rx_test_pattern_0] [siderix_bd_object get_bd_pins eth_pcs/ctl_rx_test_pattern_enable_0] [siderix_bd_object get_bd_pins eth_pcs/ctl_rx_prbs31_test_pattern_enable_0] [siderix_bd_object get_bd_pins eth_pcs/ctl_tx_data_pattern_select_0] [siderix_bd_object get_bd_pins eth_pcs/ctl_tx_test_pattern_0] [siderix_bd_object get_bd_pins eth_pcs/ctl_tx_test_pattern_enable_0] [siderix_bd_object get_bd_pins eth_pcs/ctl_tx_test_pattern_select_0] [siderix_bd_object get_bd_pins eth_pcs/ctl_tx_prbs31_test_pattern_enable_0]
connect_bd_net -net const_58_0_dout [siderix_bd_object get_bd_pins const_58_0/dout] [siderix_bd_object get_bd_pins eth_pcs/ctl_tx_test_pattern_seed_a_0] [siderix_bd_object get_bd_pins eth_pcs/ctl_tx_test_pattern_seed_b_0]
connect_bd_net -net eth_xgmii_rxd [siderix_bd_object get_bd_pins eth_pcs/rx_mii_d_0] [siderix_bd_object get_bd_pins eth_mac/xgmii_rxd]
connect_bd_net -net eth_xgmii_rxc [siderix_bd_object get_bd_pins eth_pcs/rx_mii_c_0] [siderix_bd_object get_bd_pins eth_mac/xgmii_rxc]
connect_bd_net -net eth_xgmii_txd [siderix_bd_object get_bd_pins eth_pcs/tx_mii_d_0] [siderix_bd_object get_bd_pins eth_mac/xgmii_txd]
connect_bd_net -net eth_xgmii_txc [siderix_bd_object get_bd_pins eth_pcs/tx_mii_c_0] [siderix_bd_object get_bd_pins eth_mac/xgmii_txc]
connect_bd_net -net fec_status_zero [siderix_bd_object get_bd_pins fec_status_zero/dout] [siderix_bd_object get_bd_pins eth_csr/fec_status]
connect_bd_net -net fec_faults_zero [siderix_bd_object get_bd_pins fec_faults_zero/dout] [siderix_bd_object get_bd_pins eth_csr/fec_faults]
connect_bd_net -net radio_arm_gpio_io_o [siderix_bd_object get_bd_pins radio_arm/gpio_io_o] [siderix_bd_object get_bd_pins radio_fir_bank/command]
connect_bd_net -net rfdc_axis_clock [siderix_bd_object get_bd_pins radio_mts_clock/clk_out1] [siderix_bd_object get_bd_pins radio_fir_bank/clk]
connect_bd_net -net rf_fir_reset [siderix_bd_object get_bd_pins radio_sample_grid/fir_rst_n] [siderix_bd_object get_bd_pins radio_fir_bank/rst_n]
connect_bd_net -net radio_request_Res [siderix_bd_object get_bd_pins radio_request/Res] [siderix_bd_object get_bd_pins radio_fir_bank/arm_request]
connect_bd_net -net radio_fir_bank_armed [siderix_bd_object get_bd_pins radio_fir_bank/accepted_arm] [siderix_bd_object get_bd_pins radio_phase_epoch/request]
connect_bd_net -net radio_fir_bank_selection [siderix_bd_object get_bd_pins radio_fir_bank/selection] [siderix_bd_object get_bd_pins radio_status/In7]
connect_bd_net -net tx0_fir_config_ready [siderix_bd_object get_bd_pins tx0_fir/s_axis_config_tready] [siderix_bd_object get_bd_pins radio_fir_bank/tx0_config_ready]
connect_bd_net -net tx0_fir_config_valid [siderix_bd_object get_bd_pins radio_fir_bank/tx0_config_valid] [siderix_bd_object get_bd_pins tx0_fir/s_axis_config_tvalid]
connect_bd_net -net tx0_fir_m_axis_data_tvalid [siderix_bd_object get_bd_pins tx0_fir/m_axis_data_tvalid] [siderix_bd_object get_bd_pins radio_fir_bank/tx0_output]
connect_bd_net -net tx0_dac_clipped [siderix_bd_object get_bd_pins tx0_dac/clipped] [siderix_bd_object get_bd_pins radio_status/In5]
connect_bd_net -net tx0_dac_data [siderix_bd_object get_bd_pins tx0_dac/dac_data] [siderix_bd_object get_bd_pins rfdc/s20_axis_tdata]
connect_bd_net -net tx0_dac_valid [siderix_bd_object get_bd_pins tx0_dac/dac_valid] [siderix_bd_object get_bd_pins rfdc/s20_axis_tvalid]
connect_bd_net -net tx0_dac_ready [siderix_bd_object get_bd_pins tx0_dac/dac_ready] [siderix_bd_object get_bd_pins rfdc/s20_axis_tready]
connect_bd_net -net tx1_fir_config_ready [siderix_bd_object get_bd_pins tx1_fir/s_axis_config_tready] [siderix_bd_object get_bd_pins radio_fir_bank/tx1_config_ready]
connect_bd_net -net tx1_fir_config_valid [siderix_bd_object get_bd_pins radio_fir_bank/tx1_config_valid] [siderix_bd_object get_bd_pins tx1_fir/s_axis_config_tvalid]
connect_bd_net -net tx1_fir_m_axis_data_tvalid [siderix_bd_object get_bd_pins tx1_fir/m_axis_data_tvalid] [siderix_bd_object get_bd_pins radio_fir_bank/tx1_output]
connect_bd_net -net tx1_dac_clipped [siderix_bd_object get_bd_pins tx1_dac/clipped] [siderix_bd_object get_bd_pins radio_status/In6]
connect_bd_net -net tx1_dac_data [siderix_bd_object get_bd_pins tx1_dac/dac_data] [siderix_bd_object get_bd_pins rfdc/s22_axis_tdata]
connect_bd_net -net tx1_dac_valid [siderix_bd_object get_bd_pins tx1_dac/dac_valid] [siderix_bd_object get_bd_pins rfdc/s22_axis_tvalid]
connect_bd_net -net tx1_dac_ready [siderix_bd_object get_bd_pins tx1_dac/dac_ready] [siderix_bd_object get_bd_pins rfdc/s22_axis_tready]
connect_bd_net -net rx0_fir_config_ready [siderix_bd_object get_bd_pins rx0_fir/s_axis_config_tready] [siderix_bd_object get_bd_pins radio_fir_bank/rx0_config_ready]
connect_bd_net -net rx0_fir_config_valid [siderix_bd_object get_bd_pins radio_fir_bank/rx0_config_valid] [siderix_bd_object get_bd_pins rx0_fir/s_axis_config_tvalid]
connect_bd_net -net rx0_fir_m_axis_data_tvalid [siderix_bd_object get_bd_pins rx0_fir/m_axis_data_tvalid] [siderix_bd_object get_bd_pins radio_fir_bank/rx0_output]
connect_bd_net -net rx0_i_data [siderix_bd_object get_bd_pins rx0_adc_i_slice/Dout] [siderix_bd_object get_bd_pins rx0_adc/adc_i]
connect_bd_net -net rx0_q_data [siderix_bd_object get_bd_pins rx0_adc_q_slice/Dout] [siderix_bd_object get_bd_pins rx0_adc/adc_q]
connect_bd_net -net rx0_iq_data [siderix_bd_object get_bd_pins rfdc/m20_axis_tdata] [siderix_bd_object get_bd_pins rx0_adc_i_slice/Din] [siderix_bd_object get_bd_pins rx0_adc_q_slice/Din]
connect_bd_net -net rx0_iq_valid [siderix_bd_object get_bd_pins rfdc/m20_axis_tvalid] [siderix_bd_object get_bd_pins rx0_adc/adc_valid_i] [siderix_bd_object get_bd_pins rx0_adc/adc_valid_q]
connect_bd_net -net rx0_i_ready [siderix_bd_object get_bd_pins rx0_adc/adc_ready_i] [siderix_bd_object get_bd_pins rfdc/m20_axis_tready]
connect_bd_net -net rx1_fir_config_ready [siderix_bd_object get_bd_pins rx1_fir/s_axis_config_tready] [siderix_bd_object get_bd_pins radio_fir_bank/rx1_config_ready]
connect_bd_net -net rx1_fir_config_valid [siderix_bd_object get_bd_pins radio_fir_bank/rx1_config_valid] [siderix_bd_object get_bd_pins rx1_fir/s_axis_config_tvalid]
connect_bd_net -net rx1_fir_m_axis_data_tvalid [siderix_bd_object get_bd_pins rx1_fir/m_axis_data_tvalid] [siderix_bd_object get_bd_pins radio_fir_bank/rx1_output]
connect_bd_net -net rx1_i_data [siderix_bd_object get_bd_pins rx1_adc_i_slice/Dout] [siderix_bd_object get_bd_pins rx1_adc/adc_i]
connect_bd_net -net rx1_q_data [siderix_bd_object get_bd_pins rx1_adc_q_slice/Dout] [siderix_bd_object get_bd_pins rx1_adc/adc_q]
connect_bd_net -net rx1_iq_data [siderix_bd_object get_bd_pins rfdc/m22_axis_tdata] [siderix_bd_object get_bd_pins rx1_adc_i_slice/Din] [siderix_bd_object get_bd_pins rx1_adc_q_slice/Din]
connect_bd_net -net rx1_iq_valid [siderix_bd_object get_bd_pins rfdc/m22_axis_tvalid] [siderix_bd_object get_bd_pins rx1_adc/adc_valid_i] [siderix_bd_object get_bd_pins rx1_adc/adc_valid_q]
connect_bd_net -net rx1_i_ready [siderix_bd_object get_bd_pins rx1_adc/adc_ready_i] [siderix_bd_object get_bd_pins rfdc/m22_axis_tready]
connect_bd_net -net radio_fir_bank_config_data [siderix_bd_object get_bd_pins radio_fir_bank/config_data] [siderix_bd_object get_bd_pins tx0_fir/s_axis_config_tdata] [siderix_bd_object get_bd_pins tx1_fir/s_axis_config_tdata] [siderix_bd_object get_bd_pins rx0_fir/s_axis_config_tdata] [siderix_bd_object get_bd_pins rx1_fir/s_axis_config_tdata]
connect_bd_net -net rfdc_axis_clock [siderix_bd_object get_bd_pins radio_mts_clock/clk_out1] [siderix_bd_object get_bd_pins rfdc/m0_axis_aclk] [siderix_bd_object get_bd_pins rfdc/m1_axis_aclk] [siderix_bd_object get_bd_pins rfdc/m2_axis_aclk] [siderix_bd_object get_bd_pins rfdc/m3_axis_aclk] [siderix_bd_object get_bd_pins rfdc/s0_axis_aclk] [siderix_bd_object get_bd_pins rfdc/s1_axis_aclk] [siderix_bd_object get_bd_pins rfdc/s2_axis_aclk]
connect_bd_net -net rfdc_axis_reset [siderix_bd_object get_bd_pins radio_reset/peripheral_aresetn] [siderix_bd_object get_bd_pins rfdc/m0_axis_aresetn] [siderix_bd_object get_bd_pins rfdc/m1_axis_aresetn] [siderix_bd_object get_bd_pins rfdc/m2_axis_aresetn] [siderix_bd_object get_bd_pins rfdc/m3_axis_aresetn] [siderix_bd_object get_bd_pins rfdc/s0_axis_aresetn] [siderix_bd_object get_bd_pins rfdc/s1_axis_aresetn] [siderix_bd_object get_bd_pins rfdc/s2_axis_aresetn]
connect_bd_net -net tx_switch_0 [siderix_bd_object get_bd_pins tx_switch_0/Dout] [siderix_bd_object get_bd_ports DACIO_00] [siderix_bd_object get_bd_pins tx0_dac/tx_window] [siderix_bd_object get_bd_ports PMOD0_0]
connect_bd_net -net tx_switch_1 [siderix_bd_object get_bd_pins tx_switch_1/Dout] [siderix_bd_object get_bd_ports DACIO_01] [siderix_bd_object get_bd_pins tx1_dac/tx_window] [siderix_bd_object get_bd_ports PMOD0_1]
connect_bd_net -net tx_switch [siderix_bd_object get_bd_pins radio_tdd_switch/tx_switch] [siderix_bd_object get_bd_pins tx_switch_0/Din] [siderix_bd_object get_bd_pins tx_switch_1/Din]
connect_bd_net -net tx_switch_n_0 [siderix_bd_object get_bd_pins tx_switch_n_0/Dout] [siderix_bd_object get_bd_ports PMOD0_4]
connect_bd_net -net tx_switch_n_1 [siderix_bd_object get_bd_pins tx_switch_n_1/Dout] [siderix_bd_object get_bd_ports PMOD0_5]
connect_bd_net -net tx_switch_n [siderix_bd_object get_bd_pins radio_tdd_switch/tx_switch_n] [siderix_bd_object get_bd_pins tx_switch_n_0/Din] [siderix_bd_object get_bd_pins tx_switch_n_1/Din]
connect_bd_net -net tx_muted_0 [siderix_bd_object get_bd_pins tx0_dac/muted_nonzero] [siderix_bd_object get_bd_pins tx_muted/In0]
connect_bd_net -net tx_muted_1 [siderix_bd_object get_bd_pins tx1_dac/muted_nonzero] [siderix_bd_object get_bd_pins tx_muted/In1]
connect_bd_net -net tx_muted [siderix_bd_object get_bd_pins tx_muted/dout] [siderix_bd_object get_bd_pins radio_tdd_switch/muted_nonzero]
connect_bd_net -net tx_playout_permit [siderix_bd_object get_bd_pins radio_tdd_switch/playout_permit] [siderix_bd_object get_bd_pins tx0_dac/playout_permit] [siderix_bd_object get_bd_pins tx1_dac/playout_permit]
connect_bd_net -net const_32_0_dout [siderix_bd_object get_bd_pins const_32_0/dout] [siderix_bd_object get_bd_pins rfdc/s00_axis_tdata] [siderix_bd_object get_bd_pins rfdc/s10_axis_tdata]
connect_bd_net -net const_1_0_dout [siderix_bd_object get_bd_pins const_1_0/dout] [siderix_bd_object get_bd_pins rfdc/s00_axis_tvalid] [siderix_bd_object get_bd_pins rfdc/s10_axis_tvalid]
connect_bd_net -net const_1_1_dout [siderix_bd_object get_bd_pins const_1_1/dout] [siderix_bd_object get_bd_pins rfdc/m00_axis_tready] [siderix_bd_object get_bd_pins rfdc/m10_axis_tready] [siderix_bd_object get_bd_pins rfdc/m30_axis_tready]
connect_bd_net -net rfdc_axis_clock [siderix_bd_object get_bd_pins ps_rx_align/aclk] [siderix_bd_object get_bd_pins ps_tx_width/aclk]
connect_bd_net -net rfdc_axis_reset [siderix_bd_object get_bd_pins ps_rx_align/aresetn] [siderix_bd_object get_bd_pins ps_tx_width/aresetn]
connect_bd_net -net radio_timebase_time_count [siderix_bd_object get_bd_pins radio_timebase/time_count] [siderix_bd_object get_bd_pins oru/time_count_arg10]
connect_bd_net -net radio_timebase_time_valid [siderix_bd_object get_bd_pins radio_timebase/time_valid] [siderix_bd_object get_bd_pins oru/time_valid_arg11]
connect_bd_net -net radio_phase_epoch_armed [siderix_bd_object get_bd_pins radio_phase_epoch/armed] [siderix_bd_object get_bd_pins oru/radio_armed_arg12]
assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces oru_dma/Data_SG] [get_bd_addr_segs ps/SAXIGP0/HPC0_DDR_LOW] -force
assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces oru_dma/Data_MM2S] [get_bd_addr_segs ps/SAXIGP0/HPC0_DDR_LOW] -force
assign_bd_address -offset 0x00000000 -range 0x80000000 -target_address_space [get_bd_addr_spaces oru_dma/Data_S2MM] [get_bd_addr_segs ps/SAXIGP0/HPC0_DDR_LOW] -force
assign_bd_address -offset 0xa0000000 -range 0x00040000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs rfdc/s_axi/Reg] -force
assign_bd_address -offset 0xa0040000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs radio_mts_clock/s_axi_lite/Reg] -force
assign_bd_address -offset 0xa0050000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs radio_time_command/S_AXI/Reg] -force
assign_bd_address -offset 0xa0060000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs radio_time_clock/S_AXI/Reg] -force
assign_bd_address -offset 0xa0070000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs radio_arm/S_AXI/Reg] -force
assign_bd_address -offset 0xa0080000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs eth_csr/s_axi/reg0] -force
assign_bd_address -offset 0xa0090000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs eth_phc/s_axi/reg0] -force
assign_bd_address -offset 0xa00a0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs oru_records/S_AXI/Mem0] -force
assign_bd_address -offset 0xa00b0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs oru_dma/S_AXI_LITE/Reg] -force
assign_bd_address -offset 0xa00c0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs clock_spi_mux/S_AXI/Reg] -force
assign_bd_address -offset 0xa00d0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs timing_monitor/s_axi/reg0] -force
assign_bd_address -offset 0xa00e0000 -range 0x00010000 -target_address_space [get_bd_addr_spaces ps/Data] [get_bd_addr_segs radio_tdd_switch/s_axi/reg0] -force
validate_bd_design
save_bd_design
