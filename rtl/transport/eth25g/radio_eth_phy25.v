// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// PHY clock/reset control shared by the foundry graph and Ethernet diagnostics.
`timescale 1ns/1ps

// Shared or split TX/RX GT; vendor helpers own clock/reset registers.
// Wiring follows xxv_ethernet 5.0 GT_LOCATION=0 open_example_project:
// top_set.tcl, gt_wrapper, reset_wrapper and ultrascale_*_userclk.
// pcs.tcl orders active channels: first TX, last RX (same channel for ZCU208).
module radio_eth_phy25 #(parameter DATA_WIDTH=128, parameter real LINE_RATE=25.78125,
    parameter RX_RESET_ENABLE=0, parameter CHANNELS=2) (
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 dclk CLK" *)
    input wire dclk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 control_clk CLK" *) input wire control_clk,
    (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 gt_refclk CLK_P" *)
    (* X_INTERFACE_PARAMETER = "FREQ_HZ 156250000" *) input wire gt_refclk_p,
    (* X_INTERFACE_INFO = "xilinx.com:interface:diff_clock:1.0 gt_refclk CLK_N" *) input wire gt_refclk_n,
    input wire sys_reset,
    input wire gt_rx_p, gt_rx_n,
    output wire gt_tx_p, gt_tx_n,
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_RESET tx_rst" *) output wire tx_clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_RESET rx_rst" *) output wire rx_clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:gt_usrclk:1.0 rx_serdes_clk CLK" *)
    output wire rx_serdes_clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 tx_rst RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_HIGH" *) output wire tx_rst,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rx_rst RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_HIGH" *) output wire rx_rst,
    (* X_INTERFACE_IGNORE = "true" *) output wire recovered_clock,
    input wire [DATA_WIDTH-1:0] tx_serdes_data,
    input wire [5:0] tx_header,
    output wire [DATA_WIDTH-1:0] rx_serdes_data,
    output wire [5:0] rx_header,
    output wire [1:0] rx_header_valid, rx_data_valid,
    input wire rx_gearbox_slip, rx_reset_req,
    input wire rx_block_lock, rx_status, hi_ber,
    output wire [2:0] pcs_status,
    output wire tx_raw_clk, rx_raw_clk, tx_buffer_reset, rx_buffer_reset,
    output wire gt_gtrefclk00_in,
    output wire gt_qpll0reset_in,
    input wire gt_qpll0lock_out,
    output wire gt_gtwiz_userclk_tx_active_in,
    output wire gt_gtwiz_userclk_rx_active_in,
    output wire gt_gtwiz_reset_tx_done_in,
    output wire gt_gtwiz_reset_rx_done_in,
    output wire [CHANNELS-1:0] gt_gtrxreset_in,
    output wire [CHANNELS-1:0] gt_gttxreset_in,
    output wire [CHANNELS-1:0] gt_rxprogdivreset_in,
    output wire [CHANNELS-1:0] gt_txprogdivreset_in,
    output wire [CHANNELS-1:0] gt_rxuserrdy_in,
    output wire [CHANNELS-1:0] gt_txuserrdy_in,
    output wire [CHANNELS-1:0] gt_rxusrclk_in,
    output wire [CHANNELS-1:0] gt_rxusrclk2_in,
    output wire [CHANNELS-1:0] gt_txusrclk_in,
    output wire [CHANNELS-1:0] gt_txusrclk2_in,
    output wire [2*CHANNELS-1:0] gt_rxpd_in,
    output wire [2*CHANNELS-1:0] gt_txpd_in,
    output wire [CHANNELS-1:0] gt_gtyrxp_in,
    output wire [CHANNELS-1:0] gt_gtyrxn_in,
    input wire [CHANNELS-1:0] gt_gtytxp_out,
    input wire [CHANNELS-1:0] gt_gtytxn_out,
    output wire [CHANNELS*DATA_WIDTH-1:0] gt_txdata_in,
    output wire [6*CHANNELS-1:0] gt_txheader_in,
    output wire [7*CHANNELS-1:0] gt_txsequence_in,
    input wire [CHANNELS*DATA_WIDTH-1:0] gt_rxdata_out,
    input wire [6*CHANNELS-1:0] gt_rxheader_out,
    input wire [2*CHANNELS-1:0] gt_rxdatavalid_out,
    input wire [2*CHANNELS-1:0] gt_rxheadervalid_out,
    output wire [CHANNELS-1:0] gt_rxgearboxslip_in,
    output wire [CHANNELS-1:0] gt_rxlpmen_in,
    output wire [3*CHANNELS-1:0] gt_rxoutclksel_in,
    output wire [3*CHANNELS-1:0] gt_txoutclksel_in,
    input wire [CHANNELS-1:0] gt_txoutclk_out,
    input wire [CHANNELS-1:0] gt_rxoutclk_out,
    input wire [CHANNELS-1:0] gt_rxrecclkout_out,
    input wire [CHANNELS-1:0] gt_txpmaresetdone_out,
    input wire [CHANNELS-1:0] gt_rxpmaresetdone_out,
    input wire [CHANNELS-1:0] gt_txprgdivresetdone_out,
    input wire [CHANNELS-1:0] gt_txresetdone_out,
    input wire [CHANNELS-1:0] gt_rxresetdone_out,
    input wire [CHANNELS-1:0] gt_gtpowergood_out,
    input wire [CHANNELS-1:0] gt_rxcdrlock_out
);
    localparam RX_CHANNEL=CHANNELS-1;
    wire refclk;
    IBUFDS_GTE4 refclk_buffer (.I(gt_refclk_p), .IB(gt_refclk_n), .CEB(1'b0), .O(refclk), .ODIV2());
    wire [CHANNELS-1:0] txoutclk, rxoutclk, txpma_done, rxpma_done, txdiv_done;
    wire [CHANNELS-1:0] tx_done, rx_done, powergood, cdr_lock, recclk;
    wire [CHANNELS-1:0] tx_p, tx_n;
    wire [CHANNELS*DATA_WIDTH-1:0] rx_data;
    wire [6*CHANNELS-1:0] rx_headers;
    wire [2*CHANNELS-1:0] rx_valid, rx_hvalid;
    wire tx_clock_active, rx_clock_active;
    wire tx_ready, rx_ready, tx_reset, rx_reset, tx_div_reset, rx_div_reset;
    wire qpll_lock, qpll_reset_tx, qpll_reset_rx, tx_reset_done, rx_reset_done;
    assign tx_raw_clk = txoutclk[0];
    assign rx_raw_clk = rxoutclk[RX_CHANNEL];
    assign tx_buffer_reset = tx_clock_reset;
    assign rx_buffer_reset = rx_clock_reset;
    wire tx_clock_reset = !(txpma_done[0] && txdiv_done[0]);
    wire rx_clock_reset = !rxpma_done[RX_CHANNEL];
    gtwizard_ultrascale_v1_7_22_gtwiz_userclk_tx tx_clocking (
        .gtwiz_userclk_tx_srcclk_in(txoutclk[0]), .gtwiz_userclk_tx_reset_in(tx_clock_reset),
        .gtwiz_userclk_tx_usrclk_out(tx_clk), .gtwiz_userclk_tx_usrclk2_out(),
        .gtwiz_userclk_tx_active_out(tx_clock_active)
    );
    gtwizard_ultrascale_v1_7_22_gtwiz_userclk_rx rx_clocking (
        .gtwiz_userclk_rx_srcclk_in(rxoutclk[RX_CHANNEL]), .gtwiz_userclk_rx_reset_in(rx_clock_reset),
        .gtwiz_userclk_rx_usrclk_out(rx_clk), .gtwiz_userclk_rx_usrclk2_out(),
        .gtwiz_userclk_rx_active_out(rx_clock_active)
    );
    wire [1:0] channel_done_control;
    // The generated GT wrapper synchronizes raw channel RESETDONE before
    // the external reset helper. Match its five stages for the active halves.
    xpm_cdc_array_single #(.WIDTH(2), .SRC_INPUT_REG(0), .DEST_SYNC_FF(5)) channel_done_to_control (
        .src_clk(dclk), .src_in({rx_done[RX_CHANNEL], tx_done[0]}),
        .dest_clk(dclk), .dest_out(channel_done_control)
    );
    xpm_cdc_array_single #(.WIDTH(3), .SRC_INPUT_REG(1), .DEST_SYNC_FF(3)) status_to_csr (
        .src_clk(rx_clk), .src_in({rx_block_lock, rx_status, hi_ber}),
        .dest_clk(control_clk), .dest_out(pcs_status)
    );
    gtwizard_ultrascale_v1_7_22_gtwiz_reset #(
        .P_FREERUN_FREQUENCY(100.0), .P_TX_PLL_TYPE(0), .P_RX_PLL_TYPE(0), .P_RX_LINE_RATE(LINE_RATE)
    ) reset_control (
        .gtwiz_reset_clk_freerun_in(dclk), .gtwiz_reset_all_in(sys_reset),
        .gtwiz_reset_tx_pll_and_datapath_in(1'b0), .gtwiz_reset_rx_pll_and_datapath_in(1'b0),
        .gtwiz_reset_tx_datapath_in(1'b0), .gtwiz_reset_rx_datapath_in(RX_RESET_ENABLE ? rx_reset_req : 1'b0),
        .gtwiz_reset_rx_cdr_stable_out(),
        .gtwiz_reset_tx_done_out(tx_reset_done), .gtwiz_reset_rx_done_out(rx_reset_done),
        .gtwiz_reset_userclk_tx_active_in(tx_clock_active), .gtwiz_reset_userclk_rx_active_in(rx_clock_active),
        .gtpowergood_in(&powergood), .txusrclk2_in(tx_clk), .rxusrclk2_in(rx_clk),
        .plllock_tx_in(qpll_lock), .plllock_rx_in(qpll_lock),
        .txresetdone_in(channel_done_control[0]), .rxresetdone_in(channel_done_control[1]), .rxcdrlock_in(cdr_lock[RX_CHANNEL]),
        .pllreset_tx_out(qpll_reset_tx), .pllreset_rx_out(qpll_reset_rx),
        .txprogdivreset_out(tx_div_reset), .rxprogdivreset_out(rx_div_reset),
        .gttxreset_out(tx_reset), .gtrxreset_out(rx_reset), .txuserrdy_out(tx_ready), .rxuserrdy_out(rx_ready),
        .tx_enabled_tie_in(1'b1), .rx_enabled_tie_in(1'b1), .shared_pll_tie_in(1'b1)
    );
    // As in the example, PCS/MAC reset follows GT reset completion. XPM provides
    // asynchronous assertion and synchronous release in each actual user domain.
    xpm_cdc_async_rst #(.DEST_SYNC_FF(3), .INIT_SYNC_FF(1), .RST_ACTIVE_HIGH(1)) tx_reset_sync (
        .src_arst(!tx_reset_done), .dest_clk(tx_clk), .dest_arst(tx_rst)
    );
    xpm_cdc_async_rst #(.DEST_SYNC_FF(3), .INIT_SYNC_FF(1), .RST_ACTIVE_HIGH(1)) rx_reset_sync (
        .src_arst(!rx_reset_done), .dest_clk(rx_clk), .dest_arst(rx_rst)
    );
    assign gt_gtrefclk00_in = refclk;
assign gt_qpll0reset_in = qpll_reset_tx || qpll_reset_rx;
assign qpll_lock = gt_qpll0lock_out;
assign gt_gtwiz_userclk_tx_active_in = tx_clock_active;
assign gt_gtwiz_userclk_rx_active_in = rx_clock_active;
assign gt_gtwiz_reset_tx_done_in = tx_reset_done;
assign gt_gtwiz_reset_rx_done_in = rx_reset_done;
assign gt_gtrxreset_in = {CHANNELS{rx_reset}};
assign gt_gttxreset_in = {CHANNELS{tx_reset}};
assign gt_rxprogdivreset_in = {CHANNELS{rx_div_reset}};
assign gt_txprogdivreset_in = {CHANNELS{tx_div_reset}};
assign gt_rxusrclk_in = {CHANNELS{rx_clk}};
assign gt_rxusrclk2_in = {CHANNELS{rx_clk}};
assign gt_txusrclk_in = {CHANNELS{tx_clk}};
assign gt_txusrclk2_in = {CHANNELS{tx_clk}};
genvar lane;
generate for(lane=0;lane<CHANNELS;lane=lane+1) begin: channel
    assign gt_rxuserrdy_in[lane] = lane==RX_CHANNEL ? rx_ready : 1'b0;
    assign gt_txuserrdy_in[lane] = lane==0 ? tx_ready : 1'b0;
    assign gt_rxpd_in[lane*2 +: 2] = lane==RX_CHANNEL ? 2'b00 : 2'b11;
    assign gt_txpd_in[lane*2 +: 2] = lane==0 ? 2'b00 : 2'b11;
    assign gt_gtyrxp_in[lane] = lane==RX_CHANNEL ? gt_rx_p : 1'b0;
    assign gt_gtyrxn_in[lane] = lane==RX_CHANNEL ? gt_rx_n : 1'b1;
    assign gt_txdata_in[lane*DATA_WIDTH +: DATA_WIDTH] = lane==0 ? tx_serdes_data : {DATA_WIDTH{1'b0}};
    assign gt_txheader_in[lane*6 +: 6] = lane==0 ? tx_header : 6'd0;
    assign gt_txsequence_in[lane*7 +: 7] = 7'd0;
    assign gt_rxgearboxslip_in[lane] = lane==RX_CHANNEL ? rx_gearbox_slip : 1'b0;
    assign gt_rxlpmen_in[lane] = 1'b0;
    assign gt_rxoutclksel_in[lane*3 +: 3] = 3'd5;
    assign gt_txoutclksel_in[lane*3 +: 3] = 3'd5;
end endgenerate
assign tx_p = gt_gtytxp_out;
assign tx_n = gt_gtytxn_out;
assign rx_data = gt_rxdata_out;
assign rx_headers = gt_rxheader_out;
assign rx_valid = gt_rxdatavalid_out;
assign rx_hvalid = gt_rxheadervalid_out;
assign txoutclk = gt_txoutclk_out;
assign rxoutclk = gt_rxoutclk_out;
assign recclk = gt_rxrecclkout_out;
assign txpma_done = gt_txpmaresetdone_out;
assign rxpma_done = gt_rxpmaresetdone_out;
assign txdiv_done = gt_txprgdivresetdone_out;
assign tx_done = gt_txresetdone_out;
assign rx_done = gt_rxresetdone_out;
assign powergood = gt_gtpowergood_out;
assign cdr_lock = gt_rxcdrlock_out;
    assign gt_tx_p = tx_p[0];
    assign gt_tx_n = tx_n[0];
    assign rx_serdes_data = rx_data[RX_CHANNEL*DATA_WIDTH +: DATA_WIDTH];
    assign rx_header = rx_headers[RX_CHANNEL*6 +: 6];
    assign rx_header_valid = rx_hvalid[RX_CHANNEL*2 +: 2];
    assign rx_data_valid = rx_valid[RX_CHANNEL*2 +: 2];
    assign recovered_clock = recclk[RX_CHANNEL];
    assign rx_serdes_clk = rx_clk;
endmodule
