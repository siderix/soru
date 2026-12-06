// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000004_service14_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    output stream_pin_endpoint0_available,
    output stream_pin_endpoint0_handshake,
    output stream_pin_endpoint0_consume,
    output stream_pin_endpoint0_drained,
    output stream_pin_endpoint0_valid,
    output stream_pin_endpoint0_ready,
    input stream_pin_endpoint0_peer,
    output [31:0] stream_pin_endpoint0_field0,
    output [31:0] stream_pin_endpoint0_field1,
    output [31:0] stream_pin_endpoint0_field2,
    output [31:0] stream_pin_endpoint0_field3,
    output [31:0] stream_pin_endpoint0_field4,
    output [31:0] stream_pin_endpoint0_field5,
    output [31:0] stream_pin_endpoint0_field6,
    output [31:0] stream_pin_endpoint0_field7,
    output [31:0] stream_pin_endpoint0_field8,
    output [31:0] stream_pin_endpoint0_field9,
    output [31:0] stream_pin_endpoint0_field10,
    output [31:0] stream_pin_endpoint0_field11,
    output [31:0] stream_pin_endpoint0_field12,
    output [31:0] stream_pin_endpoint0_field13,
    output [31:0] stream_pin_endpoint0_field14,
    output [31:0] stream_pin_endpoint0_field15,
    output [31:0] stream_pin_endpoint0_field16,
    output [31:0] stream_pin_endpoint0_field17,
    input [31:0] stream_pin_endpoint0_ingress0,
    input [31:0] stream_pin_endpoint0_ingress1,
    input [31:0] stream_pin_endpoint0_ingress2,
    input [31:0] stream_pin_endpoint0_ingress3,
    input [31:0] stream_pin_endpoint0_ingress4,
    input [31:0] stream_pin_endpoint0_ingress5,
    input [31:0] stream_pin_endpoint0_ingress6,
    input [31:0] stream_pin_endpoint0_ingress7,
    input [31:0] stream_pin_endpoint0_ingress8,
    input [31:0] stream_pin_endpoint0_ingress9,
    input [31:0] stream_pin_endpoint0_ingress10,
    input [31:0] stream_pin_endpoint0_ingress11,
    input [31:0] stream_pin_endpoint0_ingress12,
    input [31:0] stream_pin_endpoint0_ingress13,
    input [31:0] stream_pin_endpoint0_ingress14,
    input [31:0] stream_pin_endpoint0_ingress15,
    input [31:0] stream_pin_endpoint0_ingress16,
    input [31:0] stream_pin_endpoint0_ingress17,
    output stream_pin_endpoint1_available,
    output stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    output stream_pin_endpoint1_drained,
    output stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    input stream_pin_endpoint1_peer,
    output [31:0] stream_pin_endpoint1_field0,
    output [31:0] stream_pin_endpoint1_field1,
    output [31:0] stream_pin_endpoint1_field2,
    output [31:0] stream_pin_endpoint1_field3,
    output [31:0] stream_pin_endpoint1_field4,
    output [31:0] stream_pin_endpoint1_field5,
    output [31:0] stream_pin_endpoint1_field6,
    output [31:0] stream_pin_endpoint1_field7,
    output [31:0] stream_pin_endpoint1_field8,
    output [31:0] stream_pin_endpoint1_field9,
    output [31:0] stream_pin_endpoint1_field10,
    output [31:0] stream_pin_endpoint1_field11,
    output [31:0] stream_pin_endpoint1_field12,
    output [31:0] stream_pin_endpoint1_field13,
    output [31:0] stream_pin_endpoint1_field14,
    output [31:0] stream_pin_endpoint1_field15,
    output [31:0] stream_pin_endpoint1_field16,
    output [31:0] stream_pin_endpoint1_field17,
    input [31:0] stream_pin_endpoint1_ingress0,
    input [31:0] stream_pin_endpoint1_ingress1,
    input [31:0] stream_pin_endpoint1_ingress2,
    input [31:0] stream_pin_endpoint1_ingress3,
    input [31:0] stream_pin_endpoint1_ingress4,
    input [31:0] stream_pin_endpoint1_ingress5,
    input [31:0] stream_pin_endpoint1_ingress6,
    input [31:0] stream_pin_endpoint1_ingress7,
    input [31:0] stream_pin_endpoint1_ingress8,
    input [31:0] stream_pin_endpoint1_ingress9,
    input [31:0] stream_pin_endpoint1_ingress10,
    input [31:0] stream_pin_endpoint1_ingress11,
    input [31:0] stream_pin_endpoint1_ingress12,
    input [31:0] stream_pin_endpoint1_ingress13,
    input [31:0] stream_pin_endpoint1_ingress14,
    input [31:0] stream_pin_endpoint1_ingress15,
    input [31:0] stream_pin_endpoint1_ingress16,
    input [31:0] stream_pin_endpoint1_ingress17,
    input stream_pin_endpoint2_available,
    input stream_pin_endpoint2_handshake,
    output stream_pin_endpoint2_consume,
    input stream_pin_endpoint2_drained,
    input stream_pin_endpoint2_valid,
    output stream_pin_endpoint2_ready,
    output stream_pin_endpoint2_reserved,
    output stream_pin_endpoint2_quota,
    output stream_pin_endpoint2_enqueue,
    output stream_pin_endpoint2_release,
    output stream_pin_endpoint2_publication,
    input stream_pin_endpoint2_offer_credit,
    output [31:0] stream_pin_endpoint2_field0,
    output [31:0] stream_pin_endpoint2_field1,
    output [31:0] stream_pin_endpoint2_field2,
    output [31:0] stream_pin_endpoint2_field3,
    output [31:0] stream_pin_endpoint2_field4,
    output [31:0] stream_pin_endpoint2_field5,
    output [31:0] stream_pin_endpoint2_field6,
    output [31:0] stream_pin_endpoint2_field7,
    output [31:0] stream_pin_endpoint2_field8,
    output [31:0] stream_pin_endpoint2_field9,
    output [31:0] stream_pin_endpoint2_field10,
    output [31:0] stream_pin_endpoint2_field11,
    output [31:0] stream_pin_endpoint2_field12,
    output [31:0] stream_pin_endpoint2_field13,
    output [31:0] stream_pin_endpoint2_field14,
    output [31:0] stream_pin_endpoint2_field15,
    input stream_pin_endpoint3_available,
    input stream_pin_endpoint3_handshake,
    output stream_pin_endpoint3_consume,
    input stream_pin_endpoint3_drained,
    input stream_pin_endpoint3_valid,
    output stream_pin_endpoint3_ready,
    output stream_pin_endpoint3_reserved,
    output stream_pin_endpoint3_quota,
    output stream_pin_endpoint3_enqueue,
    output stream_pin_endpoint3_release,
    output stream_pin_endpoint3_publication,
    input stream_pin_endpoint3_offer_credit,
    output [31:0] stream_pin_endpoint3_field0,
    output [31:0] stream_pin_endpoint3_field1,
    output [31:0] stream_pin_endpoint3_field2,
    output [31:0] stream_pin_endpoint3_field3,
    output [31:0] stream_pin_endpoint3_field4,
    output [31:0] stream_pin_endpoint3_field5,
    output [31:0] stream_pin_endpoint3_field6,
    output [31:0] stream_pin_endpoint3_field7,
    output [31:0] stream_pin_endpoint3_field8,
    output [31:0] stream_pin_endpoint3_field9,
    output [31:0] stream_pin_endpoint3_field10,
    output [31:0] stream_pin_endpoint3_field11,
    output [31:0] stream_pin_endpoint3_field12,
    output [31:0] stream_pin_endpoint3_field13,
    output [31:0] stream_pin_endpoint3_field14,
    output [31:0] stream_pin_endpoint3_field15
);
    `ifdef SIDERIX_OBSERVE
    wire siderix_observe;
    wire [64:0] siderix_clock;
    wire [31:0] siderix_transcript;
    string siderix_process;
    function automatic string siderix_channel_origin(input string root, input string owner);
        if (owner == "-") return root;
        return {root, owner.substr(1, owner.len() - 1)};
    endfunction
    `endif
    `ifdef SIDERIX_OBSERVE
    string siderix_stream_requests0;
    string siderix_stream_requests1;
    string siderix_stream_replies0;
    string siderix_stream_replies1;
    `endif
    // M14 kernel interface contract:
//   param `requests0` (in, stream [576b, 18 field(s), 72B storage], axis, data=576b) → stream `requests0`
//   param `requests1` (in, stream [576b, 18 field(s), 72B storage], axis, data=576b) → stream `requests1`
//   param `replies0` (out, stream [512b, 16 field(s), 64B storage], axis, data=512b) → stream `replies0`
//   param `replies1` (out, stream [512b, 16 field(s), 64B storage], axis, data=512b) → stream `replies1`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg launch_seen_q = 1'd0;
reg blk3000001_r0_token_q = 1'd0;
reg [2:0] blk3000001_tok_r0 = 3'd1;
reg stream_capture_b1_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b1_c1_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_reserved_b1_p3 = 1'd0;
wire blk3000001_stream_request_i448_r0;
wire blk3000001_stream_request_i476_r0;
wire blk3000001_r0_live = blk3000001_r0_token_q;
wire blk3000001_r0_c0_active = (blk3000001_r0_live & (((blk3000001_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk3000001_r0_c1_active = (blk3000001_r0_live & (((blk3000001_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk3000001_r0_c2_active = (blk3000001_r0_live & (((blk3000001_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk3000001_r0_c3_active = (blk3000001_r0_live & (((blk3000001_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk3000001_r0_c1_ready;
wire blk3000001_r0_c1_commit = (blk3000001_r0_c1_active & blk3000001_r0_c1_ready);
wire blk3000001_r0_c2_commit;
wire [3:0] blk3000001_commit = {blk3000001_r0_c3_active, blk3000001_r0_c2_commit, blk3000001_r0_c1_commit, blk3000001_r0_c0_active};
wire [31:0] direct_out_b3000001_c0_s4_use_e0_exclude_c0_s4 = ({{31{1'b0}}, stream_pin_endpoint2_offer_credit} & {{31{1'b0}}, stream_pin_endpoint0_peer});
wire direct_out_b3000001_c0_s5_use_e0_exclude_c0_s5 = direct_out_b3000001_c0_s4_use_e0_exclude_c0_s4[0];
wire direct_out_b3000001_c0_s6_use_e0_exclude_c0_s6 = (!direct_out_b3000001_c0_s5_use_e0_exclude_c0_s5);
wire [31:0] direct_out_b3000001_c0_s7_use_e0_exclude_c0_s7;
wire direct_out_b3000001_c0_s8_use_e0_exclude_c0_s8 = direct_out_b3000001_c0_s7_use_e0_exclude_c0_s7[0];
wire direct_out_b3000001_c0_s9_use_e0_exclude_c0_s9;
wire direct_out_b3000001_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b3000001_c0_s9_use_e0_exclude_c0_s9 & direct_out_b3000001_c0_s8_use_e0_exclude_c0_s8);
wire [31:0] direct_out_b3000001_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b3000001_c0_s7_use_e0_exclude_c0_s7 | direct_out_b3000001_c0_s4_use_e0_exclude_c0_s4);
wire direct_out_b3000001_c0_s12_use_e0_exclude_c0_s12 = direct_out_b3000001_c0_s11_use_e0_exclude_c0_s11[0];
wire direct_out_b3000001_c0_s13_use_e0_exclude_c0_s13 = (!direct_out_b3000001_c0_s10_use_e0_exclude_c0_s10);
wire direct_out_b3000001_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b3000001_c0_s13_use_e0_exclude_c0_s13 & direct_out_b3000001_c0_s12_use_e0_exclude_c0_s12);
wire direct_out_b3000001_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b3000001_c0_s10_use_e0_exclude_c0_s10 & direct_out_b3000001_c0_s12_use_e0_exclude_c0_s12);
wire [31:0] direct_out_b3000001_c2_s0_use_e2_exclude_c2_s0;
wire [31:0] direct_out_b3000001_c2_s1_use_e2_exclude_c2_s1;
wire direct_out_b3000001_c2_s2_use_e2_exclude_c2_s2 = (|direct_out_b3000001_c2_s0_use_e2_exclude_c2_s0);
wire direct_out_b3000001_c2_s3_use_e2_exclude_c2_s3 = ($unsigned(direct_out_b3000001_c2_s1_use_e2_exclude_c2_s1) == $unsigned(32'd14));
wire [31:0] direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4;
wire [31:0] direct_out_b3000001_c2_s5_use_e2_exclude_c2_s5 = ({{8{(($signed(direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4[23:0]} << 8);
wire [13:0] direct_out_b3000001_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b3000001_c2_s5_use_e2_exclude_c2_s5 >> 18);
wire direct_out_b3000001_c2_s7_use_e2_exclude_c2_s7 = $unsigned($signed(direct_out_b3000001_c2_s5_use_e2_exclude_c2_s5) >>> 31);
wire [15:0] direct_out_b3000001_c2_s8_use_e2_exclude_c2_s8 = ({{15{(($signed(direct_out_b3000001_c2_s7_use_e2_exclude_c2_s7) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s7_use_e2_exclude_c2_s7} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s9_use_e2_exclude_c2_s9 = ({{2{1'b0}}, direct_out_b3000001_c2_s6_use_e2_exclude_c2_s6} | direct_out_b3000001_c2_s8_use_e2_exclude_c2_s8);
wire [31:0] direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10;
wire [3:0] direct_out_b3000001_c2_s11_use_e2_exclude_c2_s11 = (direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10 >> 28);
wire [31:0] direct_out_b3000001_c2_s12_use_e2_exclude_c2_s12 = ({{22{(($signed(direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4[9:0]) < 10'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4[9:0]} << 22);
wire [13:0] direct_out_b3000001_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b3000001_c2_s12_use_e2_exclude_c2_s12 >> 18);
wire direct_out_b3000001_c2_s14_use_e2_exclude_c2_s14 = $unsigned($signed(direct_out_b3000001_c2_s12_use_e2_exclude_c2_s12) >>> 31);
wire [15:0] direct_out_b3000001_c2_s15_use_e2_exclude_c2_s15 = ({{15{(($signed(direct_out_b3000001_c2_s14_use_e2_exclude_c2_s14) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s14_use_e2_exclude_c2_s14} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s16_use_e2_exclude_c2_s16 = ({{2{1'b0}}, direct_out_b3000001_c2_s13_use_e2_exclude_c2_s13} | direct_out_b3000001_c2_s15_use_e2_exclude_c2_s15);
wire [15:0] direct_out_b3000001_c2_s17_use_e2_exclude_c2_s17 = ({{12{1'b0}}, direct_out_b3000001_c2_s11_use_e2_exclude_c2_s11} | direct_out_b3000001_c2_s16_use_e2_exclude_c2_s16);
wire [31:0] direct_out_b3000001_c2_s18_use_e2_exclude_c2_s18 = ({{4{(($signed(direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[27:0]) < 28'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[27:0]} << 4);
wire [13:0] direct_out_b3000001_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b3000001_c2_s18_use_e2_exclude_c2_s18 >> 18);
wire direct_out_b3000001_c2_s20_use_e2_exclude_c2_s20 = $unsigned($signed(direct_out_b3000001_c2_s18_use_e2_exclude_c2_s18) >>> 31);
wire [15:0] direct_out_b3000001_c2_s21_use_e2_exclude_c2_s21 = ({{15{(($signed(direct_out_b3000001_c2_s20_use_e2_exclude_c2_s20) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s20_use_e2_exclude_c2_s20} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s22_use_e2_exclude_c2_s22 = ({{2{1'b0}}, direct_out_b3000001_c2_s19_use_e2_exclude_c2_s19} | direct_out_b3000001_c2_s21_use_e2_exclude_c2_s21);
wire [13:0] direct_out_b3000001_c2_s23_use_e2_exclude_c2_s23 = direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[13:0];
wire [31:0] direct_out_b3000001_c2_s24_use_e2_exclude_c2_s24 = ({{18{(($signed(direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[13:0]) < 14'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[13:0]} << 18);
wire direct_out_b3000001_c2_s25_use_e2_exclude_c2_s25 = $unsigned($signed(direct_out_b3000001_c2_s24_use_e2_exclude_c2_s24) >>> 31);
wire [15:0] direct_out_b3000001_c2_s26_use_e2_exclude_c2_s26 = ({{15{(($signed(direct_out_b3000001_c2_s25_use_e2_exclude_c2_s25) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s25_use_e2_exclude_c2_s25} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s27_use_e2_exclude_c2_s27 = ({{2{1'b0}}, direct_out_b3000001_c2_s23_use_e2_exclude_c2_s23} | direct_out_b3000001_c2_s26_use_e2_exclude_c2_s26);
wire [31:0] direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28;
wire [13:0] direct_out_b3000001_c2_s29_use_e2_exclude_c2_s29 = (direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28 >> 18);
wire direct_out_b3000001_c2_s30_use_e2_exclude_c2_s30 = $unsigned($signed(direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28) >>> 31);
wire [15:0] direct_out_b3000001_c2_s31_use_e2_exclude_c2_s31 = ({{15{(($signed(direct_out_b3000001_c2_s30_use_e2_exclude_c2_s30) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s30_use_e2_exclude_c2_s30} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s32_use_e2_exclude_c2_s32 = ({{2{1'b0}}, direct_out_b3000001_c2_s29_use_e2_exclude_c2_s29} | direct_out_b3000001_c2_s31_use_e2_exclude_c2_s31);
wire [31:0] direct_out_b3000001_c2_s33_use_e2_exclude_c2_s33 = ({{14{(($signed(direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28[17:0]) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28[17:0]} << 14);
wire [13:0] direct_out_b3000001_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b3000001_c2_s33_use_e2_exclude_c2_s33 >> 18);
wire direct_out_b3000001_c2_s35_use_e2_exclude_c2_s35 = $unsigned($signed(direct_out_b3000001_c2_s33_use_e2_exclude_c2_s33) >>> 31);
wire [15:0] direct_out_b3000001_c2_s36_use_e2_exclude_c2_s36 = ({{15{(($signed(direct_out_b3000001_c2_s35_use_e2_exclude_c2_s35) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s35_use_e2_exclude_c2_s35} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s37_use_e2_exclude_c2_s37 = ({{2{1'b0}}, direct_out_b3000001_c2_s34_use_e2_exclude_c2_s34} | direct_out_b3000001_c2_s36_use_e2_exclude_c2_s36);
wire [31:0] direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38;
wire [9:0] direct_out_b3000001_c2_s39_use_e2_exclude_c2_s39 = (direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38 >> 22);
wire [31:0] direct_out_b3000001_c2_s40_use_e2_exclude_c2_s40 = ({{28{(($signed(direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28[3:0]) < 4'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28[3:0]} << 28);
wire [13:0] direct_out_b3000001_c2_s41_use_e2_exclude_c2_s41 = (direct_out_b3000001_c2_s40_use_e2_exclude_c2_s40 >> 18);
wire direct_out_b3000001_c2_s42_use_e2_exclude_c2_s42 = $unsigned($signed(direct_out_b3000001_c2_s40_use_e2_exclude_c2_s40) >>> 31);
wire [15:0] direct_out_b3000001_c2_s43_use_e2_exclude_c2_s43 = ({{15{(($signed(direct_out_b3000001_c2_s42_use_e2_exclude_c2_s42) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s42_use_e2_exclude_c2_s42} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s44_use_e2_exclude_c2_s44 = ({{2{1'b0}}, direct_out_b3000001_c2_s41_use_e2_exclude_c2_s41} | direct_out_b3000001_c2_s43_use_e2_exclude_c2_s43);
wire [15:0] direct_out_b3000001_c2_s45_use_e2_exclude_c2_s45 = ({{6{1'b0}}, direct_out_b3000001_c2_s39_use_e2_exclude_c2_s39} | direct_out_b3000001_c2_s44_use_e2_exclude_c2_s44);
wire [31:0] direct_out_b3000001_c2_s46_use_e2_exclude_c2_s46 = ({{10{(($signed(direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[21:0]) < 22'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[21:0]} << 10);
wire [13:0] direct_out_b3000001_c2_s47_use_e2_exclude_c2_s47 = (direct_out_b3000001_c2_s46_use_e2_exclude_c2_s46 >> 18);
wire direct_out_b3000001_c2_s48_use_e2_exclude_c2_s48 = $unsigned($signed(direct_out_b3000001_c2_s46_use_e2_exclude_c2_s46) >>> 31);
wire [15:0] direct_out_b3000001_c2_s49_use_e2_exclude_c2_s49 = ({{15{(($signed(direct_out_b3000001_c2_s48_use_e2_exclude_c2_s48) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s48_use_e2_exclude_c2_s48} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s50_use_e2_exclude_c2_s50 = ({{2{1'b0}}, direct_out_b3000001_c2_s47_use_e2_exclude_c2_s47} | direct_out_b3000001_c2_s49_use_e2_exclude_c2_s49);
wire [31:0] direct_out_b3000001_c2_s51_use_e2_exclude_c2_s51 = ({{24{(($signed(direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[7:0]} << 24);
wire [13:0] direct_out_b3000001_c2_s52_use_e2_exclude_c2_s52 = (direct_out_b3000001_c2_s51_use_e2_exclude_c2_s51 >> 18);
wire direct_out_b3000001_c2_s53_use_e2_exclude_c2_s53 = $unsigned($signed(direct_out_b3000001_c2_s51_use_e2_exclude_c2_s51) >>> 31);
wire [15:0] direct_out_b3000001_c2_s54_use_e2_exclude_c2_s54 = ({{15{(($signed(direct_out_b3000001_c2_s53_use_e2_exclude_c2_s53) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s53_use_e2_exclude_c2_s53} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s55_use_e2_exclude_c2_s55 = ({{2{1'b0}}, direct_out_b3000001_c2_s52_use_e2_exclude_c2_s52} | direct_out_b3000001_c2_s54_use_e2_exclude_c2_s54);
wire [31:0] direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56;
wire [5:0] direct_out_b3000001_c2_s57_use_e2_exclude_c2_s57 = (direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56 >> 26);
wire [15:0] direct_out_b3000001_c2_s58_use_e2_exclude_c2_s58 = ({{10{1'b0}}, direct_out_b3000001_c2_s57_use_e2_exclude_c2_s57} | direct_out_b3000001_c2_s55_use_e2_exclude_c2_s55);
wire [31:0] direct_out_b3000001_c2_s59_use_e2_exclude_c2_s59 = ({{6{(($signed(direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56[25:0]) < 26'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56[25:0]} << 6);
wire [13:0] direct_out_b3000001_c2_s60_use_e2_exclude_c2_s60 = (direct_out_b3000001_c2_s59_use_e2_exclude_c2_s59 >> 18);
wire direct_out_b3000001_c2_s61_use_e2_exclude_c2_s61 = $unsigned($signed(direct_out_b3000001_c2_s59_use_e2_exclude_c2_s59) >>> 31);
wire [15:0] direct_out_b3000001_c2_s62_use_e2_exclude_c2_s62 = ({{15{(($signed(direct_out_b3000001_c2_s61_use_e2_exclude_c2_s61) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s61_use_e2_exclude_c2_s61} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s63_use_e2_exclude_c2_s63 = ({{2{1'b0}}, direct_out_b3000001_c2_s60_use_e2_exclude_c2_s60} | direct_out_b3000001_c2_s62_use_e2_exclude_c2_s62);
wire [31:0] direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64;
wire [1:0] direct_out_b3000001_c2_s65_use_e2_exclude_c2_s65 = (direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64 >> 30);
wire [31:0] direct_out_b3000001_c2_s66_use_e2_exclude_c2_s66 = ({{20{(($signed(direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56[11:0]) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56[11:0]} << 20);
wire [13:0] direct_out_b3000001_c2_s67_use_e2_exclude_c2_s67 = (direct_out_b3000001_c2_s66_use_e2_exclude_c2_s66 >> 18);
wire direct_out_b3000001_c2_s68_use_e2_exclude_c2_s68 = $unsigned($signed(direct_out_b3000001_c2_s66_use_e2_exclude_c2_s66) >>> 31);
wire [15:0] direct_out_b3000001_c2_s69_use_e2_exclude_c2_s69 = ({{15{(($signed(direct_out_b3000001_c2_s68_use_e2_exclude_c2_s68) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s68_use_e2_exclude_c2_s68} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s70_use_e2_exclude_c2_s70 = ({{2{1'b0}}, direct_out_b3000001_c2_s67_use_e2_exclude_c2_s67} | direct_out_b3000001_c2_s69_use_e2_exclude_c2_s69);
wire [15:0] direct_out_b3000001_c2_s71_use_e2_exclude_c2_s71 = ({{14{1'b0}}, direct_out_b3000001_c2_s65_use_e2_exclude_c2_s65} | direct_out_b3000001_c2_s70_use_e2_exclude_c2_s70);
wire [31:0] direct_out_b3000001_c2_s72_use_e2_exclude_c2_s72 = ({{2{(($signed(direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[29:0]) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[29:0]} << 2);
wire [13:0] direct_out_b3000001_c2_s73_use_e2_exclude_c2_s73 = (direct_out_b3000001_c2_s72_use_e2_exclude_c2_s72 >> 18);
wire direct_out_b3000001_c2_s74_use_e2_exclude_c2_s74 = $unsigned($signed(direct_out_b3000001_c2_s72_use_e2_exclude_c2_s72) >>> 31);
wire [15:0] direct_out_b3000001_c2_s75_use_e2_exclude_c2_s75 = ({{15{(($signed(direct_out_b3000001_c2_s74_use_e2_exclude_c2_s74) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s74_use_e2_exclude_c2_s74} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s76_use_e2_exclude_c2_s76 = ({{2{1'b0}}, direct_out_b3000001_c2_s73_use_e2_exclude_c2_s73} | direct_out_b3000001_c2_s75_use_e2_exclude_c2_s75);
wire [31:0] direct_out_b3000001_c2_s77_use_e2_exclude_c2_s77 = ({{16{(($signed(direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[15:0]} << 16);
wire [13:0] direct_out_b3000001_c2_s78_use_e2_exclude_c2_s78 = (direct_out_b3000001_c2_s77_use_e2_exclude_c2_s77 >> 18);
wire direct_out_b3000001_c2_s79_use_e2_exclude_c2_s79 = $unsigned($signed(direct_out_b3000001_c2_s77_use_e2_exclude_c2_s77) >>> 31);
wire [15:0] direct_out_b3000001_c2_s80_use_e2_exclude_c2_s80 = ({{15{(($signed(direct_out_b3000001_c2_s79_use_e2_exclude_c2_s79) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s79_use_e2_exclude_c2_s79} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s81_use_e2_exclude_c2_s81 = ({{2{1'b0}}, direct_out_b3000001_c2_s78_use_e2_exclude_c2_s78} | direct_out_b3000001_c2_s80_use_e2_exclude_c2_s80);
wire [31:0] direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82;
wire [11:0] direct_out_b3000001_c2_s83_use_e2_exclude_c2_s83 = (direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82 >> 20);
wire [31:0] direct_out_b3000001_c2_s84_use_e2_exclude_c2_s84 = ({{30{(($signed(direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[1:0]) < 2'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[1:0]} << 30);
wire [13:0] direct_out_b3000001_c2_s85_use_e2_exclude_c2_s85 = (direct_out_b3000001_c2_s84_use_e2_exclude_c2_s84 >> 18);
wire direct_out_b3000001_c2_s86_use_e2_exclude_c2_s86 = $unsigned($signed(direct_out_b3000001_c2_s84_use_e2_exclude_c2_s84) >>> 31);
wire [15:0] direct_out_b3000001_c2_s87_use_e2_exclude_c2_s87 = ({{15{(($signed(direct_out_b3000001_c2_s86_use_e2_exclude_c2_s86) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s86_use_e2_exclude_c2_s86} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s88_use_e2_exclude_c2_s88 = ({{2{1'b0}}, direct_out_b3000001_c2_s85_use_e2_exclude_c2_s85} | direct_out_b3000001_c2_s87_use_e2_exclude_c2_s87);
wire [15:0] direct_out_b3000001_c2_s89_use_e2_exclude_c2_s89 = ({{4{1'b0}}, direct_out_b3000001_c2_s83_use_e2_exclude_c2_s83} | direct_out_b3000001_c2_s88_use_e2_exclude_c2_s88);
wire [31:0] direct_out_b3000001_c2_s90_use_e2_exclude_c2_s90 = ({{12{(($signed(direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[19:0]) < 20'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[19:0]} << 12);
wire [13:0] direct_out_b3000001_c2_s91_use_e2_exclude_c2_s91 = (direct_out_b3000001_c2_s90_use_e2_exclude_c2_s90 >> 18);
wire direct_out_b3000001_c2_s92_use_e2_exclude_c2_s92 = $unsigned($signed(direct_out_b3000001_c2_s90_use_e2_exclude_c2_s90) >>> 31);
wire [15:0] direct_out_b3000001_c2_s93_use_e2_exclude_c2_s93 = ({{15{(($signed(direct_out_b3000001_c2_s92_use_e2_exclude_c2_s92) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s92_use_e2_exclude_c2_s92} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s94_use_e2_exclude_c2_s94 = ({{2{1'b0}}, direct_out_b3000001_c2_s91_use_e2_exclude_c2_s91} | direct_out_b3000001_c2_s93_use_e2_exclude_c2_s93);
wire [31:0] direct_out_b3000001_c2_s95_use_e2_exclude_c2_s95;
wire [7:0] direct_out_b3000001_c2_s96_use_e2_exclude_c2_s96 = (direct_out_b3000001_c2_s95_use_e2_exclude_c2_s95 >> 24);
wire [31:0] direct_out_b3000001_c2_s97_use_e2_exclude_c2_s97 = ({{26{(($signed(direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[5:0]) < 6'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[5:0]} << 26);
wire [13:0] direct_out_b3000001_c2_s98_use_e2_exclude_c2_s98 = (direct_out_b3000001_c2_s97_use_e2_exclude_c2_s97 >> 18);
wire direct_out_b3000001_c2_s99_use_e2_exclude_c2_s99 = $unsigned($signed(direct_out_b3000001_c2_s97_use_e2_exclude_c2_s97) >>> 31);
wire [15:0] direct_out_b3000001_c2_s100_use_e2_exclude_c2_s100 = ({{15{(($signed(direct_out_b3000001_c2_s99_use_e2_exclude_c2_s99) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s99_use_e2_exclude_c2_s99} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s101_use_e2_exclude_c2_s101 = ({{2{1'b0}}, direct_out_b3000001_c2_s98_use_e2_exclude_c2_s98} | direct_out_b3000001_c2_s100_use_e2_exclude_c2_s100);
wire [15:0] direct_out_b3000001_c2_s102_use_e2_exclude_c2_s102 = ({{8{1'b0}}, direct_out_b3000001_c2_s96_use_e2_exclude_c2_s96} | direct_out_b3000001_c2_s101_use_e2_exclude_c2_s101);
wire [31:0] direct_out_b3000001_c2_s103_use_e2_exclude_c2_s103 = ({{8{(($signed(direct_out_b3000001_c2_s95_use_e2_exclude_c2_s95[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s95_use_e2_exclude_c2_s95[23:0]} << 8);
wire [13:0] direct_out_b3000001_c2_s104_use_e2_exclude_c2_s104 = (direct_out_b3000001_c2_s103_use_e2_exclude_c2_s103 >> 18);
wire direct_out_b3000001_c2_s105_use_e2_exclude_c2_s105 = $unsigned($signed(direct_out_b3000001_c2_s103_use_e2_exclude_c2_s103) >>> 31);
wire [15:0] direct_out_b3000001_c2_s106_use_e2_exclude_c2_s106 = ({{15{(($signed(direct_out_b3000001_c2_s105_use_e2_exclude_c2_s105) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s105_use_e2_exclude_c2_s105} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s107_use_e2_exclude_c2_s107 = ({{2{1'b0}}, direct_out_b3000001_c2_s104_use_e2_exclude_c2_s104} | direct_out_b3000001_c2_s106_use_e2_exclude_c2_s106);
wire [31:0] direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108;
wire [3:0] direct_out_b3000001_c2_s109_use_e2_exclude_c2_s109 = (direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108 >> 28);
wire [31:0] direct_out_b3000001_c2_s110_use_e2_exclude_c2_s110 = ({{22{(($signed(direct_out_b3000001_c2_s95_use_e2_exclude_c2_s95[9:0]) < 10'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s95_use_e2_exclude_c2_s95[9:0]} << 22);
wire [13:0] direct_out_b3000001_c2_s111_use_e2_exclude_c2_s111 = (direct_out_b3000001_c2_s110_use_e2_exclude_c2_s110 >> 18);
wire direct_out_b3000001_c2_s112_use_e2_exclude_c2_s112 = $unsigned($signed(direct_out_b3000001_c2_s110_use_e2_exclude_c2_s110) >>> 31);
wire [15:0] direct_out_b3000001_c2_s113_use_e2_exclude_c2_s113 = ({{15{(($signed(direct_out_b3000001_c2_s112_use_e2_exclude_c2_s112) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s112_use_e2_exclude_c2_s112} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s114_use_e2_exclude_c2_s114 = ({{2{1'b0}}, direct_out_b3000001_c2_s111_use_e2_exclude_c2_s111} | direct_out_b3000001_c2_s113_use_e2_exclude_c2_s113);
wire [15:0] direct_out_b3000001_c2_s115_use_e2_exclude_c2_s115 = ({{12{1'b0}}, direct_out_b3000001_c2_s109_use_e2_exclude_c2_s109} | direct_out_b3000001_c2_s114_use_e2_exclude_c2_s114);
wire [31:0] direct_out_b3000001_c2_s116_use_e2_exclude_c2_s116 = ({{4{(($signed(direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108[27:0]) < 28'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108[27:0]} << 4);
wire [13:0] direct_out_b3000001_c2_s117_use_e2_exclude_c2_s117 = (direct_out_b3000001_c2_s116_use_e2_exclude_c2_s116 >> 18);
wire direct_out_b3000001_c2_s118_use_e2_exclude_c2_s118 = $unsigned($signed(direct_out_b3000001_c2_s116_use_e2_exclude_c2_s116) >>> 31);
wire [15:0] direct_out_b3000001_c2_s119_use_e2_exclude_c2_s119 = ({{15{(($signed(direct_out_b3000001_c2_s118_use_e2_exclude_c2_s118) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s118_use_e2_exclude_c2_s118} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s120_use_e2_exclude_c2_s120 = ({{2{1'b0}}, direct_out_b3000001_c2_s117_use_e2_exclude_c2_s117} | direct_out_b3000001_c2_s119_use_e2_exclude_c2_s119);
wire [13:0] direct_out_b3000001_c2_s121_use_e2_exclude_c2_s121 = direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108[13:0];
wire [31:0] direct_out_b3000001_c2_s122_use_e2_exclude_c2_s122 = ({{18{(($signed(direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108[13:0]) < 14'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108[13:0]} << 18);
wire direct_out_b3000001_c2_s123_use_e2_exclude_c2_s123 = $unsigned($signed(direct_out_b3000001_c2_s122_use_e2_exclude_c2_s122) >>> 31);
wire [15:0] direct_out_b3000001_c2_s124_use_e2_exclude_c2_s124 = ({{15{(($signed(direct_out_b3000001_c2_s123_use_e2_exclude_c2_s123) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s123_use_e2_exclude_c2_s123} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s125_use_e2_exclude_c2_s125 = ({{2{1'b0}}, direct_out_b3000001_c2_s121_use_e2_exclude_c2_s121} | direct_out_b3000001_c2_s124_use_e2_exclude_c2_s124);
wire [31:0] direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126;
wire [13:0] direct_out_b3000001_c2_s127_use_e2_exclude_c2_s127 = (direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126 >> 18);
wire direct_out_b3000001_c2_s128_use_e2_exclude_c2_s128 = $unsigned($signed(direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126) >>> 31);
wire [15:0] direct_out_b3000001_c2_s129_use_e2_exclude_c2_s129 = ({{15{(($signed(direct_out_b3000001_c2_s128_use_e2_exclude_c2_s128) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s128_use_e2_exclude_c2_s128} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s130_use_e2_exclude_c2_s130 = ({{2{1'b0}}, direct_out_b3000001_c2_s127_use_e2_exclude_c2_s127} | direct_out_b3000001_c2_s129_use_e2_exclude_c2_s129);
wire [31:0] direct_out_b3000001_c2_s131_use_e2_exclude_c2_s131 = ({{14{(($signed(direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126[17:0]) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126[17:0]} << 14);
wire [13:0] direct_out_b3000001_c2_s132_use_e2_exclude_c2_s132 = (direct_out_b3000001_c2_s131_use_e2_exclude_c2_s131 >> 18);
wire direct_out_b3000001_c2_s133_use_e2_exclude_c2_s133 = $unsigned($signed(direct_out_b3000001_c2_s131_use_e2_exclude_c2_s131) >>> 31);
wire [15:0] direct_out_b3000001_c2_s134_use_e2_exclude_c2_s134 = ({{15{(($signed(direct_out_b3000001_c2_s133_use_e2_exclude_c2_s133) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s133_use_e2_exclude_c2_s133} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s135_use_e2_exclude_c2_s135 = ({{2{1'b0}}, direct_out_b3000001_c2_s132_use_e2_exclude_c2_s132} | direct_out_b3000001_c2_s134_use_e2_exclude_c2_s134);
wire [31:0] direct_out_b3000001_c2_s136_use_e2_exclude_c2_s136;
wire [9:0] direct_out_b3000001_c2_s137_use_e2_exclude_c2_s137 = (direct_out_b3000001_c2_s136_use_e2_exclude_c2_s136 >> 22);
wire [31:0] direct_out_b3000001_c2_s138_use_e2_exclude_c2_s138 = ({{28{(($signed(direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126[3:0]) < 4'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126[3:0]} << 28);
wire [13:0] direct_out_b3000001_c2_s139_use_e2_exclude_c2_s139 = (direct_out_b3000001_c2_s138_use_e2_exclude_c2_s138 >> 18);
wire direct_out_b3000001_c2_s140_use_e2_exclude_c2_s140 = $unsigned($signed(direct_out_b3000001_c2_s138_use_e2_exclude_c2_s138) >>> 31);
wire [15:0] direct_out_b3000001_c2_s141_use_e2_exclude_c2_s141 = ({{15{(($signed(direct_out_b3000001_c2_s140_use_e2_exclude_c2_s140) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s140_use_e2_exclude_c2_s140} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s142_use_e2_exclude_c2_s142 = ({{2{1'b0}}, direct_out_b3000001_c2_s139_use_e2_exclude_c2_s139} | direct_out_b3000001_c2_s141_use_e2_exclude_c2_s141);
wire [15:0] direct_out_b3000001_c2_s143_use_e2_exclude_c2_s143 = ({{6{1'b0}}, direct_out_b3000001_c2_s137_use_e2_exclude_c2_s137} | direct_out_b3000001_c2_s142_use_e2_exclude_c2_s142);
wire [31:0] direct_out_b3000001_c2_s144_use_e2_exclude_c2_s144 = ({{10{(($signed(direct_out_b3000001_c2_s136_use_e2_exclude_c2_s136[21:0]) < 22'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s136_use_e2_exclude_c2_s136[21:0]} << 10);
wire [13:0] direct_out_b3000001_c2_s145_use_e2_exclude_c2_s145 = (direct_out_b3000001_c2_s144_use_e2_exclude_c2_s144 >> 18);
wire direct_out_b3000001_c2_s146_use_e2_exclude_c2_s146 = $unsigned($signed(direct_out_b3000001_c2_s144_use_e2_exclude_c2_s144) >>> 31);
wire [15:0] direct_out_b3000001_c2_s147_use_e2_exclude_c2_s147 = ({{15{(($signed(direct_out_b3000001_c2_s146_use_e2_exclude_c2_s146) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s146_use_e2_exclude_c2_s146} & 16'd49152);
wire [15:0] direct_out_b3000001_c2_s148_use_e2_exclude_c2_s148 = ({{2{1'b0}}, direct_out_b3000001_c2_s145_use_e2_exclude_c2_s145} | direct_out_b3000001_c2_s147_use_e2_exclude_c2_s147);
wire [8:0] direct_out_b3000001_c2_s149_use_e2_exclude_c2_s149 = (direct_out_b3000001_c2_s5_use_e2_exclude_c2_s5 >> 23);
wire [15:0] direct_out_b3000001_c2_s150_use_e2_exclude_c2_s150 = ({{15{(($signed(direct_out_b3000001_c2_s7_use_e2_exclude_c2_s7) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s7_use_e2_exclude_c2_s7} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s151_use_e2_exclude_c2_s151 = ({{7{1'b0}}, direct_out_b3000001_c2_s149_use_e2_exclude_c2_s149} | direct_out_b3000001_c2_s150_use_e2_exclude_c2_s150);
wire [31:0] direct_out_b3000001_c2_s152_use_e2_exclude_c2_s152 = ({{17{(($signed(direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4[14:0]) < 15'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4[14:0]} << 17);
wire [8:0] direct_out_b3000001_c2_s153_use_e2_exclude_c2_s153 = (direct_out_b3000001_c2_s152_use_e2_exclude_c2_s152 >> 23);
wire direct_out_b3000001_c2_s154_use_e2_exclude_c2_s154 = $unsigned($signed(direct_out_b3000001_c2_s152_use_e2_exclude_c2_s152) >>> 31);
wire [15:0] direct_out_b3000001_c2_s155_use_e2_exclude_c2_s155 = ({{15{(($signed(direct_out_b3000001_c2_s154_use_e2_exclude_c2_s154) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s154_use_e2_exclude_c2_s154} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s156_use_e2_exclude_c2_s156 = ({{7{1'b0}}, direct_out_b3000001_c2_s153_use_e2_exclude_c2_s153} | direct_out_b3000001_c2_s155_use_e2_exclude_c2_s155);
wire [2:0] direct_out_b3000001_c2_s157_use_e2_exclude_c2_s157 = (direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10 >> 29);
wire [31:0] direct_out_b3000001_c2_s158_use_e2_exclude_c2_s158 = ({{26{(($signed(direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4[5:0]) < 6'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4[5:0]} << 26);
wire [8:0] direct_out_b3000001_c2_s159_use_e2_exclude_c2_s159 = (direct_out_b3000001_c2_s158_use_e2_exclude_c2_s158 >> 23);
wire direct_out_b3000001_c2_s160_use_e2_exclude_c2_s160 = $unsigned($signed(direct_out_b3000001_c2_s158_use_e2_exclude_c2_s158) >>> 31);
wire [15:0] direct_out_b3000001_c2_s161_use_e2_exclude_c2_s161 = ({{15{(($signed(direct_out_b3000001_c2_s160_use_e2_exclude_c2_s160) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s160_use_e2_exclude_c2_s160} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s162_use_e2_exclude_c2_s162 = ({{7{1'b0}}, direct_out_b3000001_c2_s159_use_e2_exclude_c2_s159} | direct_out_b3000001_c2_s161_use_e2_exclude_c2_s161);
wire [15:0] direct_out_b3000001_c2_s163_use_e2_exclude_c2_s163 = ({{13{1'b0}}, direct_out_b3000001_c2_s157_use_e2_exclude_c2_s157} | direct_out_b3000001_c2_s162_use_e2_exclude_c2_s162);
wire [31:0] direct_out_b3000001_c2_s164_use_e2_exclude_c2_s164 = ({{3{(($signed(direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[28:0]) < 29'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[28:0]} << 3);
wire [8:0] direct_out_b3000001_c2_s165_use_e2_exclude_c2_s165 = (direct_out_b3000001_c2_s164_use_e2_exclude_c2_s164 >> 23);
wire direct_out_b3000001_c2_s166_use_e2_exclude_c2_s166 = $unsigned($signed(direct_out_b3000001_c2_s164_use_e2_exclude_c2_s164) >>> 31);
wire [15:0] direct_out_b3000001_c2_s167_use_e2_exclude_c2_s167 = ({{15{(($signed(direct_out_b3000001_c2_s166_use_e2_exclude_c2_s166) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s166_use_e2_exclude_c2_s166} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s168_use_e2_exclude_c2_s168 = ({{7{1'b0}}, direct_out_b3000001_c2_s165_use_e2_exclude_c2_s165} | direct_out_b3000001_c2_s167_use_e2_exclude_c2_s167);
wire [31:0] direct_out_b3000001_c2_s169_use_e2_exclude_c2_s169 = ({{12{(($signed(direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[19:0]) < 20'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[19:0]} << 12);
wire [8:0] direct_out_b3000001_c2_s170_use_e2_exclude_c2_s170 = (direct_out_b3000001_c2_s169_use_e2_exclude_c2_s169 >> 23);
wire direct_out_b3000001_c2_s171_use_e2_exclude_c2_s171 = $unsigned($signed(direct_out_b3000001_c2_s169_use_e2_exclude_c2_s169) >>> 31);
wire [15:0] direct_out_b3000001_c2_s172_use_e2_exclude_c2_s172 = ({{15{(($signed(direct_out_b3000001_c2_s171_use_e2_exclude_c2_s171) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s171_use_e2_exclude_c2_s171} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s173_use_e2_exclude_c2_s173 = ({{7{1'b0}}, direct_out_b3000001_c2_s170_use_e2_exclude_c2_s170} | direct_out_b3000001_c2_s172_use_e2_exclude_c2_s172);
wire [31:0] direct_out_b3000001_c2_s174_use_e2_exclude_c2_s174 = ({{21{(($signed(direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[10:0]) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[10:0]} << 21);
wire [8:0] direct_out_b3000001_c2_s175_use_e2_exclude_c2_s175 = (direct_out_b3000001_c2_s174_use_e2_exclude_c2_s174 >> 23);
wire direct_out_b3000001_c2_s176_use_e2_exclude_c2_s176 = $unsigned($signed(direct_out_b3000001_c2_s174_use_e2_exclude_c2_s174) >>> 31);
wire [15:0] direct_out_b3000001_c2_s177_use_e2_exclude_c2_s177 = ({{15{(($signed(direct_out_b3000001_c2_s176_use_e2_exclude_c2_s176) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s176_use_e2_exclude_c2_s176} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s178_use_e2_exclude_c2_s178 = ({{7{1'b0}}, direct_out_b3000001_c2_s175_use_e2_exclude_c2_s175} | direct_out_b3000001_c2_s177_use_e2_exclude_c2_s177);
wire [6:0] direct_out_b3000001_c2_s179_use_e2_exclude_c2_s179 = (direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28 >> 25);
wire [31:0] direct_out_b3000001_c2_s180_use_e2_exclude_c2_s180 = ({{30{(($signed(direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[1:0]) < 2'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[1:0]} << 30);
wire [8:0] direct_out_b3000001_c2_s181_use_e2_exclude_c2_s181 = (direct_out_b3000001_c2_s180_use_e2_exclude_c2_s180 >> 23);
wire direct_out_b3000001_c2_s182_use_e2_exclude_c2_s182 = $unsigned($signed(direct_out_b3000001_c2_s180_use_e2_exclude_c2_s180) >>> 31);
wire [15:0] direct_out_b3000001_c2_s183_use_e2_exclude_c2_s183 = ({{15{(($signed(direct_out_b3000001_c2_s182_use_e2_exclude_c2_s182) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s182_use_e2_exclude_c2_s182} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s184_use_e2_exclude_c2_s184 = ({{7{1'b0}}, direct_out_b3000001_c2_s181_use_e2_exclude_c2_s181} | direct_out_b3000001_c2_s183_use_e2_exclude_c2_s183);
wire [15:0] direct_out_b3000001_c2_s185_use_e2_exclude_c2_s185 = ({{9{1'b0}}, direct_out_b3000001_c2_s179_use_e2_exclude_c2_s179} | direct_out_b3000001_c2_s184_use_e2_exclude_c2_s184);
wire [31:0] direct_out_b3000001_c2_s186_use_e2_exclude_c2_s186 = ({{7{(($signed(direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28[24:0]) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28[24:0]} << 7);
wire [8:0] direct_out_b3000001_c2_s187_use_e2_exclude_c2_s187 = (direct_out_b3000001_c2_s186_use_e2_exclude_c2_s186 >> 23);
wire direct_out_b3000001_c2_s188_use_e2_exclude_c2_s188 = $unsigned($signed(direct_out_b3000001_c2_s186_use_e2_exclude_c2_s186) >>> 31);
wire [15:0] direct_out_b3000001_c2_s189_use_e2_exclude_c2_s189 = ({{15{(($signed(direct_out_b3000001_c2_s188_use_e2_exclude_c2_s188) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s188_use_e2_exclude_c2_s188} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s190_use_e2_exclude_c2_s190 = ({{7{1'b0}}, direct_out_b3000001_c2_s187_use_e2_exclude_c2_s187} | direct_out_b3000001_c2_s189_use_e2_exclude_c2_s189);
wire [31:0] direct_out_b3000001_c2_s191_use_e2_exclude_c2_s191 = ({{16{(($signed(direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28[15:0]} << 16);
wire [8:0] direct_out_b3000001_c2_s192_use_e2_exclude_c2_s192 = (direct_out_b3000001_c2_s191_use_e2_exclude_c2_s191 >> 23);
wire direct_out_b3000001_c2_s193_use_e2_exclude_c2_s193 = $unsigned($signed(direct_out_b3000001_c2_s191_use_e2_exclude_c2_s191) >>> 31);
wire [15:0] direct_out_b3000001_c2_s194_use_e2_exclude_c2_s194 = ({{15{(($signed(direct_out_b3000001_c2_s193_use_e2_exclude_c2_s193) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s193_use_e2_exclude_c2_s193} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s195_use_e2_exclude_c2_s195 = ({{7{1'b0}}, direct_out_b3000001_c2_s192_use_e2_exclude_c2_s192} | direct_out_b3000001_c2_s194_use_e2_exclude_c2_s194);
wire [1:0] direct_out_b3000001_c2_s196_use_e2_exclude_c2_s196 = (direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38 >> 30);
wire [31:0] direct_out_b3000001_c2_s197_use_e2_exclude_c2_s197 = ({{25{(($signed(direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28[6:0]) < 7'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28[6:0]} << 25);
wire [8:0] direct_out_b3000001_c2_s198_use_e2_exclude_c2_s198 = (direct_out_b3000001_c2_s197_use_e2_exclude_c2_s197 >> 23);
wire direct_out_b3000001_c2_s199_use_e2_exclude_c2_s199 = $unsigned($signed(direct_out_b3000001_c2_s197_use_e2_exclude_c2_s197) >>> 31);
wire [15:0] direct_out_b3000001_c2_s200_use_e2_exclude_c2_s200 = ({{15{(($signed(direct_out_b3000001_c2_s199_use_e2_exclude_c2_s199) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s199_use_e2_exclude_c2_s199} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s201_use_e2_exclude_c2_s201 = ({{7{1'b0}}, direct_out_b3000001_c2_s198_use_e2_exclude_c2_s198} | direct_out_b3000001_c2_s200_use_e2_exclude_c2_s200);
wire [15:0] direct_out_b3000001_c2_s202_use_e2_exclude_c2_s202 = ({{14{1'b0}}, direct_out_b3000001_c2_s196_use_e2_exclude_c2_s196} | direct_out_b3000001_c2_s201_use_e2_exclude_c2_s201);
wire [31:0] direct_out_b3000001_c2_s203_use_e2_exclude_c2_s203 = ({{2{(($signed(direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[29:0]) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[29:0]} << 2);
wire [8:0] direct_out_b3000001_c2_s204_use_e2_exclude_c2_s204 = (direct_out_b3000001_c2_s203_use_e2_exclude_c2_s203 >> 23);
wire direct_out_b3000001_c2_s205_use_e2_exclude_c2_s205 = $unsigned($signed(direct_out_b3000001_c2_s203_use_e2_exclude_c2_s203) >>> 31);
wire [15:0] direct_out_b3000001_c2_s206_use_e2_exclude_c2_s206 = ({{15{(($signed(direct_out_b3000001_c2_s205_use_e2_exclude_c2_s205) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s205_use_e2_exclude_c2_s205} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s207_use_e2_exclude_c2_s207 = ({{7{1'b0}}, direct_out_b3000001_c2_s204_use_e2_exclude_c2_s204} | direct_out_b3000001_c2_s206_use_e2_exclude_c2_s206);
wire [31:0] direct_out_b3000001_c2_s208_use_e2_exclude_c2_s208 = ({{11{(($signed(direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[20:0]) < 21'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[20:0]} << 11);
wire [8:0] direct_out_b3000001_c2_s209_use_e2_exclude_c2_s209 = (direct_out_b3000001_c2_s208_use_e2_exclude_c2_s208 >> 23);
wire direct_out_b3000001_c2_s210_use_e2_exclude_c2_s210 = $unsigned($signed(direct_out_b3000001_c2_s208_use_e2_exclude_c2_s208) >>> 31);
wire [15:0] direct_out_b3000001_c2_s211_use_e2_exclude_c2_s211 = ({{15{(($signed(direct_out_b3000001_c2_s210_use_e2_exclude_c2_s210) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s210_use_e2_exclude_c2_s210} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s212_use_e2_exclude_c2_s212 = ({{7{1'b0}}, direct_out_b3000001_c2_s209_use_e2_exclude_c2_s209} | direct_out_b3000001_c2_s211_use_e2_exclude_c2_s211);
wire [31:0] direct_out_b3000001_c2_s213_use_e2_exclude_c2_s213 = ({{20{(($signed(direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[11:0]) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[11:0]} << 20);
wire [8:0] direct_out_b3000001_c2_s214_use_e2_exclude_c2_s214 = (direct_out_b3000001_c2_s213_use_e2_exclude_c2_s213 >> 23);
wire direct_out_b3000001_c2_s215_use_e2_exclude_c2_s215 = $unsigned($signed(direct_out_b3000001_c2_s213_use_e2_exclude_c2_s213) >>> 31);
wire [15:0] direct_out_b3000001_c2_s216_use_e2_exclude_c2_s216 = ({{15{(($signed(direct_out_b3000001_c2_s215_use_e2_exclude_c2_s215) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s215_use_e2_exclude_c2_s215} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s217_use_e2_exclude_c2_s217 = ({{7{1'b0}}, direct_out_b3000001_c2_s214_use_e2_exclude_c2_s214} | direct_out_b3000001_c2_s216_use_e2_exclude_c2_s216);
wire [31:0] direct_out_b3000001_c2_s218_use_e2_exclude_c2_s218 = ({{29{(($signed(direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[2:0]) < 3'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[2:0]} << 29);
wire [8:0] direct_out_b3000001_c2_s219_use_e2_exclude_c2_s219 = (direct_out_b3000001_c2_s218_use_e2_exclude_c2_s218 >> 23);
wire direct_out_b3000001_c2_s220_use_e2_exclude_c2_s220 = $unsigned($signed(direct_out_b3000001_c2_s218_use_e2_exclude_c2_s218) >>> 31);
wire [15:0] direct_out_b3000001_c2_s221_use_e2_exclude_c2_s221 = ({{15{(($signed(direct_out_b3000001_c2_s220_use_e2_exclude_c2_s220) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s220_use_e2_exclude_c2_s220} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s222_use_e2_exclude_c2_s222 = ({{7{1'b0}}, direct_out_b3000001_c2_s219_use_e2_exclude_c2_s219} | direct_out_b3000001_c2_s221_use_e2_exclude_c2_s221);
wire [15:0] direct_out_b3000001_c2_s223_use_e2_exclude_c2_s223 = ({{10{1'b0}}, direct_out_b3000001_c2_s57_use_e2_exclude_c2_s57} | direct_out_b3000001_c2_s222_use_e2_exclude_c2_s222);
wire [8:0] direct_out_b3000001_c2_s224_use_e2_exclude_c2_s224 = (direct_out_b3000001_c2_s59_use_e2_exclude_c2_s59 >> 23);
wire [15:0] direct_out_b3000001_c2_s225_use_e2_exclude_c2_s225 = ({{15{(($signed(direct_out_b3000001_c2_s61_use_e2_exclude_c2_s61) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s61_use_e2_exclude_c2_s61} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s226_use_e2_exclude_c2_s226 = ({{7{1'b0}}, direct_out_b3000001_c2_s224_use_e2_exclude_c2_s224} | direct_out_b3000001_c2_s225_use_e2_exclude_c2_s225);
wire [31:0] direct_out_b3000001_c2_s227_use_e2_exclude_c2_s227 = ({{15{(($signed(direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56[16:0]) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56[16:0]} << 15);
wire [8:0] direct_out_b3000001_c2_s228_use_e2_exclude_c2_s228 = (direct_out_b3000001_c2_s227_use_e2_exclude_c2_s227 >> 23);
wire direct_out_b3000001_c2_s229_use_e2_exclude_c2_s229 = $unsigned($signed(direct_out_b3000001_c2_s227_use_e2_exclude_c2_s227) >>> 31);
wire [15:0] direct_out_b3000001_c2_s230_use_e2_exclude_c2_s230 = ({{15{(($signed(direct_out_b3000001_c2_s229_use_e2_exclude_c2_s229) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s229_use_e2_exclude_c2_s229} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s231_use_e2_exclude_c2_s231 = ({{7{1'b0}}, direct_out_b3000001_c2_s228_use_e2_exclude_c2_s228} | direct_out_b3000001_c2_s230_use_e2_exclude_c2_s230);
wire direct_out_b3000001_c2_s232_use_e2_exclude_c2_s232 = (direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64 >> 31);
wire [31:0] direct_out_b3000001_c2_s233_use_e2_exclude_c2_s233 = ({{24{(($signed(direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56[7:0]} << 24);
wire [8:0] direct_out_b3000001_c2_s234_use_e2_exclude_c2_s234 = (direct_out_b3000001_c2_s233_use_e2_exclude_c2_s233 >> 23);
wire direct_out_b3000001_c2_s235_use_e2_exclude_c2_s235 = $unsigned($signed(direct_out_b3000001_c2_s233_use_e2_exclude_c2_s233) >>> 31);
wire [15:0] direct_out_b3000001_c2_s236_use_e2_exclude_c2_s236 = ({{15{(($signed(direct_out_b3000001_c2_s235_use_e2_exclude_c2_s235) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s235_use_e2_exclude_c2_s235} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s237_use_e2_exclude_c2_s237 = ({{7{1'b0}}, direct_out_b3000001_c2_s234_use_e2_exclude_c2_s234} | direct_out_b3000001_c2_s236_use_e2_exclude_c2_s236);
wire [15:0] direct_out_b3000001_c2_s238_use_e2_exclude_c2_s238 = ({{15{1'b0}}, direct_out_b3000001_c2_s232_use_e2_exclude_c2_s232} | direct_out_b3000001_c2_s237_use_e2_exclude_c2_s237);
wire [31:0] direct_out_b3000001_c2_s239_use_e2_exclude_c2_s239 = ({{1{(($signed(direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[30:0]) < 31'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[30:0]} << 1);
wire [8:0] direct_out_b3000001_c2_s240_use_e2_exclude_c2_s240 = (direct_out_b3000001_c2_s239_use_e2_exclude_c2_s239 >> 23);
wire direct_out_b3000001_c2_s241_use_e2_exclude_c2_s241 = $unsigned($signed(direct_out_b3000001_c2_s239_use_e2_exclude_c2_s239) >>> 31);
wire [15:0] direct_out_b3000001_c2_s242_use_e2_exclude_c2_s242 = ({{15{(($signed(direct_out_b3000001_c2_s241_use_e2_exclude_c2_s241) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s241_use_e2_exclude_c2_s241} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s243_use_e2_exclude_c2_s243 = ({{7{1'b0}}, direct_out_b3000001_c2_s240_use_e2_exclude_c2_s240} | direct_out_b3000001_c2_s242_use_e2_exclude_c2_s242);
wire [31:0] direct_out_b3000001_c2_s244_use_e2_exclude_c2_s244 = ({{10{(($signed(direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[21:0]) < 22'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[21:0]} << 10);
wire [8:0] direct_out_b3000001_c2_s245_use_e2_exclude_c2_s245 = (direct_out_b3000001_c2_s244_use_e2_exclude_c2_s244 >> 23);
wire direct_out_b3000001_c2_s246_use_e2_exclude_c2_s246 = $unsigned($signed(direct_out_b3000001_c2_s244_use_e2_exclude_c2_s244) >>> 31);
wire [15:0] direct_out_b3000001_c2_s247_use_e2_exclude_c2_s247 = ({{15{(($signed(direct_out_b3000001_c2_s246_use_e2_exclude_c2_s246) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s246_use_e2_exclude_c2_s246} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s248_use_e2_exclude_c2_s248 = ({{7{1'b0}}, direct_out_b3000001_c2_s245_use_e2_exclude_c2_s245} | direct_out_b3000001_c2_s247_use_e2_exclude_c2_s247);
wire [31:0] direct_out_b3000001_c2_s249_use_e2_exclude_c2_s249 = ({{19{(($signed(direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[12:0]) < 13'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[12:0]} << 19);
wire [8:0] direct_out_b3000001_c2_s250_use_e2_exclude_c2_s250 = (direct_out_b3000001_c2_s249_use_e2_exclude_c2_s249 >> 23);
wire direct_out_b3000001_c2_s251_use_e2_exclude_c2_s251 = $unsigned($signed(direct_out_b3000001_c2_s249_use_e2_exclude_c2_s249) >>> 31);
wire [15:0] direct_out_b3000001_c2_s252_use_e2_exclude_c2_s252 = ({{15{(($signed(direct_out_b3000001_c2_s251_use_e2_exclude_c2_s251) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s251_use_e2_exclude_c2_s251} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s253_use_e2_exclude_c2_s253 = ({{7{1'b0}}, direct_out_b3000001_c2_s250_use_e2_exclude_c2_s250} | direct_out_b3000001_c2_s252_use_e2_exclude_c2_s252);
wire [4:0] direct_out_b3000001_c2_s254_use_e2_exclude_c2_s254 = (direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82 >> 27);
wire [31:0] direct_out_b3000001_c2_s255_use_e2_exclude_c2_s255 = ({{28{(($signed(direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[3:0]) < 4'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64[3:0]} << 28);
wire [8:0] direct_out_b3000001_c2_s256_use_e2_exclude_c2_s256 = (direct_out_b3000001_c2_s255_use_e2_exclude_c2_s255 >> 23);
wire direct_out_b3000001_c2_s257_use_e2_exclude_c2_s257 = $unsigned($signed(direct_out_b3000001_c2_s255_use_e2_exclude_c2_s255) >>> 31);
wire [15:0] direct_out_b3000001_c2_s258_use_e2_exclude_c2_s258 = ({{15{(($signed(direct_out_b3000001_c2_s257_use_e2_exclude_c2_s257) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s257_use_e2_exclude_c2_s257} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s259_use_e2_exclude_c2_s259 = ({{7{1'b0}}, direct_out_b3000001_c2_s256_use_e2_exclude_c2_s256} | direct_out_b3000001_c2_s258_use_e2_exclude_c2_s258);
wire [15:0] direct_out_b3000001_c2_s260_use_e2_exclude_c2_s260 = ({{11{1'b0}}, direct_out_b3000001_c2_s254_use_e2_exclude_c2_s254} | direct_out_b3000001_c2_s259_use_e2_exclude_c2_s259);
wire [31:0] direct_out_b3000001_c2_s261_use_e2_exclude_c2_s261 = ({{5{(($signed(direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[26:0]) < 27'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[26:0]} << 5);
wire [8:0] direct_out_b3000001_c2_s262_use_e2_exclude_c2_s262 = (direct_out_b3000001_c2_s261_use_e2_exclude_c2_s261 >> 23);
wire direct_out_b3000001_c2_s263_use_e2_exclude_c2_s263 = $unsigned($signed(direct_out_b3000001_c2_s261_use_e2_exclude_c2_s261) >>> 31);
wire [15:0] direct_out_b3000001_c2_s264_use_e2_exclude_c2_s264 = ({{15{(($signed(direct_out_b3000001_c2_s263_use_e2_exclude_c2_s263) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s263_use_e2_exclude_c2_s263} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s265_use_e2_exclude_c2_s265 = ({{7{1'b0}}, direct_out_b3000001_c2_s262_use_e2_exclude_c2_s262} | direct_out_b3000001_c2_s264_use_e2_exclude_c2_s264);
wire [31:0] direct_out_b3000001_c2_s266_use_e2_exclude_c2_s266 = ({{14{(($signed(direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[17:0]) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[17:0]} << 14);
wire [8:0] direct_out_b3000001_c2_s267_use_e2_exclude_c2_s267 = (direct_out_b3000001_c2_s266_use_e2_exclude_c2_s266 >> 23);
wire direct_out_b3000001_c2_s268_use_e2_exclude_c2_s268 = $unsigned($signed(direct_out_b3000001_c2_s266_use_e2_exclude_c2_s266) >>> 31);
wire [15:0] direct_out_b3000001_c2_s269_use_e2_exclude_c2_s269 = ({{15{(($signed(direct_out_b3000001_c2_s268_use_e2_exclude_c2_s268) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s268_use_e2_exclude_c2_s268} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s270_use_e2_exclude_c2_s270 = ({{7{1'b0}}, direct_out_b3000001_c2_s267_use_e2_exclude_c2_s267} | direct_out_b3000001_c2_s269_use_e2_exclude_c2_s269);
wire [8:0] direct_out_b3000001_c2_s271_use_e2_exclude_c2_s271 = direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[8:0];
wire [31:0] direct_out_b3000001_c2_s272_use_e2_exclude_c2_s272 = ({{23{(($signed(direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[8:0]) < 9'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[8:0]} << 23);
wire direct_out_b3000001_c2_s273_use_e2_exclude_c2_s273 = $unsigned($signed(direct_out_b3000001_c2_s272_use_e2_exclude_c2_s272) >>> 31);
wire [15:0] direct_out_b3000001_c2_s274_use_e2_exclude_c2_s274 = ({{15{(($signed(direct_out_b3000001_c2_s273_use_e2_exclude_c2_s273) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s273_use_e2_exclude_c2_s273} & 16'd65024);
wire [15:0] direct_out_b3000001_c2_s275_use_e2_exclude_c2_s275 = ({{7{1'b0}}, direct_out_b3000001_c2_s271_use_e2_exclude_c2_s271} | direct_out_b3000001_c2_s274_use_e2_exclude_c2_s274);
wire direct_out_b3000001_c2_s276_use_e2_exclude_c2_s276;
wire [7:0] direct_out_b3000001_c2_s277_use_e2_exclude_c2_s277 = (direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4 >> 24);
wire direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 = (direct_out_b3000001_c2_s3_use_e2_exclude_c2_s3 & direct_out_b3000001_c2_s276_use_e2_exclude_c2_s276);
wire [15:0] direct_out_b3000001_c2_s279_use_e2_exclude_c2_s279 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s9_use_e2_exclude_c2_s9 : direct_out_b3000001_c2_s151_use_e2_exclude_c2_s151);
wire [15:0] direct_out_b3000001_c2_s282_use_e2_exclude_c2_s282 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s17_use_e2_exclude_c2_s17 : direct_out_b3000001_c2_s156_use_e2_exclude_c2_s156);
wire [15:0] direct_out_b3000001_c2_s284_use_e2_exclude_c2_s284 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s22_use_e2_exclude_c2_s22 : direct_out_b3000001_c2_s163_use_e2_exclude_c2_s163);
wire [15:0] direct_out_b3000001_c2_s286_use_e2_exclude_c2_s286 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s27_use_e2_exclude_c2_s27 : direct_out_b3000001_c2_s168_use_e2_exclude_c2_s168);
wire [15:0] direct_out_b3000001_c2_s288_use_e2_exclude_c2_s288 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s32_use_e2_exclude_c2_s32 : direct_out_b3000001_c2_s173_use_e2_exclude_c2_s173);
wire [15:0] direct_out_b3000001_c2_s290_use_e2_exclude_c2_s290 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s37_use_e2_exclude_c2_s37 : direct_out_b3000001_c2_s178_use_e2_exclude_c2_s178);
wire [15:0] direct_out_b3000001_c2_s292_use_e2_exclude_c2_s292 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s45_use_e2_exclude_c2_s45 : direct_out_b3000001_c2_s185_use_e2_exclude_c2_s185);
wire [15:0] direct_out_b3000001_c2_s294_use_e2_exclude_c2_s294 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s50_use_e2_exclude_c2_s50 : direct_out_b3000001_c2_s190_use_e2_exclude_c2_s190);
wire [15:0] direct_out_b3000001_c2_s296_use_e2_exclude_c2_s296 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s58_use_e2_exclude_c2_s58 : direct_out_b3000001_c2_s195_use_e2_exclude_c2_s195);
wire [15:0] direct_out_b3000001_c2_s298_use_e2_exclude_c2_s298 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s63_use_e2_exclude_c2_s63 : direct_out_b3000001_c2_s202_use_e2_exclude_c2_s202);
wire [15:0] direct_out_b3000001_c2_s300_use_e2_exclude_c2_s300 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s71_use_e2_exclude_c2_s71 : direct_out_b3000001_c2_s207_use_e2_exclude_c2_s207);
wire [15:0] direct_out_b3000001_c2_s302_use_e2_exclude_c2_s302 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s76_use_e2_exclude_c2_s76 : direct_out_b3000001_c2_s212_use_e2_exclude_c2_s212);
wire [15:0] direct_out_b3000001_c2_s304_use_e2_exclude_c2_s304 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s81_use_e2_exclude_c2_s81 : direct_out_b3000001_c2_s217_use_e2_exclude_c2_s217);
wire [15:0] direct_out_b3000001_c2_s306_use_e2_exclude_c2_s306 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s89_use_e2_exclude_c2_s89 : direct_out_b3000001_c2_s223_use_e2_exclude_c2_s223);
wire [15:0] direct_out_b3000001_c2_s308_use_e2_exclude_c2_s308 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s94_use_e2_exclude_c2_s94 : direct_out_b3000001_c2_s226_use_e2_exclude_c2_s226);
wire [15:0] direct_out_b3000001_c2_s310_use_e2_exclude_c2_s310 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s102_use_e2_exclude_c2_s102 : direct_out_b3000001_c2_s231_use_e2_exclude_c2_s231);
wire [15:0] direct_out_b3000001_c2_s312_use_e2_exclude_c2_s312 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s107_use_e2_exclude_c2_s107 : direct_out_b3000001_c2_s238_use_e2_exclude_c2_s238);
wire [15:0] direct_out_b3000001_c2_s314_use_e2_exclude_c2_s314 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s115_use_e2_exclude_c2_s115 : direct_out_b3000001_c2_s243_use_e2_exclude_c2_s243);
wire [15:0] direct_out_b3000001_c2_s316_use_e2_exclude_c2_s316 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s120_use_e2_exclude_c2_s120 : direct_out_b3000001_c2_s248_use_e2_exclude_c2_s248);
wire [15:0] direct_out_b3000001_c2_s318_use_e2_exclude_c2_s318 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s125_use_e2_exclude_c2_s125 : direct_out_b3000001_c2_s253_use_e2_exclude_c2_s253);
wire [15:0] direct_out_b3000001_c2_s320_use_e2_exclude_c2_s320 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s130_use_e2_exclude_c2_s130 : direct_out_b3000001_c2_s260_use_e2_exclude_c2_s260);
wire [15:0] direct_out_b3000001_c2_s322_use_e2_exclude_c2_s322 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s135_use_e2_exclude_c2_s135 : direct_out_b3000001_c2_s265_use_e2_exclude_c2_s265);
wire [15:0] direct_out_b3000001_c2_s324_use_e2_exclude_c2_s324 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s148_use_e2_exclude_c2_s148 : direct_out_b3000001_c2_s275_use_e2_exclude_c2_s275);
wire [15:0] direct_out_b3000001_c2_s326_use_e2_exclude_c2_s326 = (direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278 ? direct_out_b3000001_c2_s143_use_e2_exclude_c2_s143 : direct_out_b3000001_c2_s270_use_e2_exclude_c2_s270);
wire direct_out_b3000001_c2_s328_use_e2_exclude_c2_s328 = ($unsigned(direct_out_b3000001_c2_s1_use_e2_exclude_c2_s1) != $unsigned(32'd14));
wire direct_out_b3000001_c2_s329_use_e2_exclude_c2_s329 = (direct_out_b3000001_c2_s328_use_e2_exclude_c2_s328 & direct_out_b3000001_c2_s276_use_e2_exclude_c2_s276);
wire [3:0] direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330 = direct_out_b3000001_c2_s277_use_e2_exclude_c2_s277[3:0];
wire [31:0] direct_out_b3000001_c2_s336_use_e2_exclude_c2_s336;
wire [31:0] direct_out_b3000001_c2_s342_use_e2_exclude_c2_s342;
wire [31:0] direct_out_b3000001_c2_s348_use_e2_exclude_c2_s348;
wire [31:0] direct_out_b3000001_c2_s354_use_e2_exclude_c2_s354;
wire [31:0] direct_out_b3000001_c2_s360_use_e2_exclude_c2_s360;
wire [31:0] direct_out_b3000001_c2_s366_use_e2_exclude_c2_s366;
wire [31:0] direct_out_b3000001_c2_s372_use_e2_exclude_c2_s372;
wire [31:0] direct_out_b3000001_c2_s378_use_e2_exclude_c2_s378;
wire [31:0] direct_out_b3000001_c2_s384_use_e2_exclude_c2_s384;
wire [31:0] direct_out_b3000001_c2_s390_use_e2_exclude_c2_s390;
wire [31:0] direct_out_b3000001_c2_s396_use_e2_exclude_c2_s396;
wire [31:0] direct_out_b3000001_c2_s402_use_e2_exclude_c2_s402;
wire [15:0] direct_out_b3000001_c2_s403_use_e2_exclude_c2_s403 = (direct_out_b3000001_c2_s136_use_e2_exclude_c2_s136 >> 16);
wire [31:0] direct_out_b3000001_c2_s404_use_e2_exclude_c2_s404 = ({{16{(($signed(direct_out_b3000001_c2_s136_use_e2_exclude_c2_s136[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s136_use_e2_exclude_c2_s136[15:0]} << 16);
wire [31:0] direct_out_b3000001_c2_s405_use_e2_exclude_c2_s405 = (direct_out_b3000001_c2_s404_use_e2_exclude_c2_s404 | {{16{1'b0}}, direct_out_b3000001_c2_s403_use_e2_exclude_c2_s403});
wire [15:0] direct_out_b3000001_c2_s406_use_e2_exclude_c2_s406 = (direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126 >> 16);
wire [31:0] direct_out_b3000001_c2_s407_use_e2_exclude_c2_s407 = ({{16{(($signed(direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126[15:0]} << 16);
wire [31:0] direct_out_b3000001_c2_s408_use_e2_exclude_c2_s408 = (direct_out_b3000001_c2_s407_use_e2_exclude_c2_s407 | {{16{1'b0}}, direct_out_b3000001_c2_s406_use_e2_exclude_c2_s406});
wire [15:0] direct_out_b3000001_c2_s409_use_e2_exclude_c2_s409 = (direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108 >> 16);
wire [31:0] direct_out_b3000001_c2_s410_use_e2_exclude_c2_s410 = ({{16{(($signed(direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108[15:0]} << 16);
wire [31:0] direct_out_b3000001_c2_s411_use_e2_exclude_c2_s411 = (direct_out_b3000001_c2_s410_use_e2_exclude_c2_s410 | {{16{1'b0}}, direct_out_b3000001_c2_s409_use_e2_exclude_c2_s409});
wire [15:0] direct_out_b3000001_c2_s412_use_e2_exclude_c2_s412 = (direct_out_b3000001_c2_s95_use_e2_exclude_c2_s95 >> 16);
wire [31:0] direct_out_b3000001_c2_s413_use_e2_exclude_c2_s413 = ({{16{(($signed(direct_out_b3000001_c2_s95_use_e2_exclude_c2_s95[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s95_use_e2_exclude_c2_s95[15:0]} << 16);
wire [31:0] direct_out_b3000001_c2_s414_use_e2_exclude_c2_s414 = (direct_out_b3000001_c2_s413_use_e2_exclude_c2_s413 | {{16{1'b0}}, direct_out_b3000001_c2_s412_use_e2_exclude_c2_s412});
wire [15:0] direct_out_b3000001_c2_s415_use_e2_exclude_c2_s415 = (direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82 >> 16);
wire [31:0] direct_out_b3000001_c2_s416_use_e2_exclude_c2_s416 = ({{16{(($signed(direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82[15:0]} << 16);
wire [31:0] direct_out_b3000001_c2_s417_use_e2_exclude_c2_s417 = (direct_out_b3000001_c2_s416_use_e2_exclude_c2_s416 | {{16{1'b0}}, direct_out_b3000001_c2_s415_use_e2_exclude_c2_s415});
wire [15:0] direct_out_b3000001_c2_s418_use_e2_exclude_c2_s418 = (direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64 >> 16);
wire [31:0] direct_out_b3000001_c2_s419_use_e2_exclude_c2_s419 = (direct_out_b3000001_c2_s77_use_e2_exclude_c2_s77 | {{16{1'b0}}, direct_out_b3000001_c2_s418_use_e2_exclude_c2_s418});
wire [15:0] direct_out_b3000001_c2_s420_use_e2_exclude_c2_s420 = (direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56 >> 16);
wire [31:0] direct_out_b3000001_c2_s421_use_e2_exclude_c2_s421 = ({{16{(($signed(direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56[15:0]} << 16);
wire [31:0] direct_out_b3000001_c2_s422_use_e2_exclude_c2_s422 = (direct_out_b3000001_c2_s421_use_e2_exclude_c2_s421 | {{16{1'b0}}, direct_out_b3000001_c2_s420_use_e2_exclude_c2_s420});
wire [15:0] direct_out_b3000001_c2_s423_use_e2_exclude_c2_s423 = (direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38 >> 16);
wire [31:0] direct_out_b3000001_c2_s424_use_e2_exclude_c2_s424 = ({{16{(($signed(direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38[15:0]} << 16);
wire [31:0] direct_out_b3000001_c2_s425_use_e2_exclude_c2_s425 = (direct_out_b3000001_c2_s424_use_e2_exclude_c2_s424 | {{16{1'b0}}, direct_out_b3000001_c2_s423_use_e2_exclude_c2_s423});
wire [15:0] direct_out_b3000001_c2_s426_use_e2_exclude_c2_s426 = (direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28 >> 16);
wire [31:0] direct_out_b3000001_c2_s427_use_e2_exclude_c2_s427 = (direct_out_b3000001_c2_s191_use_e2_exclude_c2_s191 | {{16{1'b0}}, direct_out_b3000001_c2_s426_use_e2_exclude_c2_s426});
wire [15:0] direct_out_b3000001_c2_s428_use_e2_exclude_c2_s428 = (direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10 >> 16);
wire [31:0] direct_out_b3000001_c2_s429_use_e2_exclude_c2_s429 = ({{16{(($signed(direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10[15:0]} << 16);
wire [31:0] direct_out_b3000001_c2_s430_use_e2_exclude_c2_s430 = (direct_out_b3000001_c2_s429_use_e2_exclude_c2_s429 | {{16{1'b0}}, direct_out_b3000001_c2_s428_use_e2_exclude_c2_s428});
wire [15:0] direct_out_b3000001_c2_s431_use_e2_exclude_c2_s431 = (direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4 >> 16);
wire [31:0] direct_out_b3000001_c2_s432_use_e2_exclude_c2_s432 = ({{16{(($signed(direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4[15:0]} << 16);
wire [31:0] direct_out_b3000001_c2_s433_use_e2_exclude_c2_s433 = (direct_out_b3000001_c2_s432_use_e2_exclude_c2_s432 | {{16{1'b0}}, direct_out_b3000001_c2_s431_use_e2_exclude_c2_s431});
wire [31:0] direct_out_b3000001_c2_s434_use_e2_exclude_c2_s434;
wire [15:0] direct_out_b3000001_c2_s435_use_e2_exclude_c2_s435 = (direct_out_b3000001_c2_s434_use_e2_exclude_c2_s434 >> 16);
wire [31:0] direct_out_b3000001_c2_s436_use_e2_exclude_c2_s436 = ({{16{(($signed(direct_out_b3000001_c2_s434_use_e2_exclude_c2_s434[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b3000001_c2_s434_use_e2_exclude_c2_s434[15:0]} << 16);
wire [31:0] direct_out_b3000001_c2_s437_use_e2_exclude_c2_s437 = (direct_out_b3000001_c2_s436_use_e2_exclude_c2_s436 | {{16{1'b0}}, direct_out_b3000001_c2_s435_use_e2_exclude_c2_s435});
wire direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 = (direct_out_b3000001_c2_s329_use_e2_exclude_c2_s329 | direct_out_b3000001_c2_s278_use_e2_exclude_c2_s278);
wire [31:0] direct_out_b3000001_c2_s439_use_e2_exclude_c2_s439 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s336_use_e2_exclude_c2_s336 : direct_out_b3000001_c2_s433_use_e2_exclude_c2_s433);
wire [31:0] direct_out_b3000001_c2_s440_use_e2_exclude_c2_s440 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s342_use_e2_exclude_c2_s342 : direct_out_b3000001_c2_s430_use_e2_exclude_c2_s430);
wire [31:0] direct_out_b3000001_c2_s441_use_e2_exclude_c2_s441 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s348_use_e2_exclude_c2_s348 : direct_out_b3000001_c2_s427_use_e2_exclude_c2_s427);
wire [31:0] direct_out_b3000001_c2_s442_use_e2_exclude_c2_s442 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s354_use_e2_exclude_c2_s354 : direct_out_b3000001_c2_s425_use_e2_exclude_c2_s425);
wire [31:0] direct_out_b3000001_c2_s443_use_e2_exclude_c2_s443 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s360_use_e2_exclude_c2_s360 : direct_out_b3000001_c2_s422_use_e2_exclude_c2_s422);
wire [31:0] direct_out_b3000001_c2_s444_use_e2_exclude_c2_s444 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s366_use_e2_exclude_c2_s366 : direct_out_b3000001_c2_s419_use_e2_exclude_c2_s419);
wire [31:0] direct_out_b3000001_c2_s445_use_e2_exclude_c2_s445 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s372_use_e2_exclude_c2_s372 : direct_out_b3000001_c2_s417_use_e2_exclude_c2_s417);
wire [31:0] direct_out_b3000001_c2_s446_use_e2_exclude_c2_s446 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s378_use_e2_exclude_c2_s378 : direct_out_b3000001_c2_s414_use_e2_exclude_c2_s414);
wire [31:0] direct_out_b3000001_c2_s447_use_e2_exclude_c2_s447 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s384_use_e2_exclude_c2_s384 : direct_out_b3000001_c2_s411_use_e2_exclude_c2_s411);
wire [31:0] direct_out_b3000001_c2_s448_use_e2_exclude_c2_s448 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s390_use_e2_exclude_c2_s390 : direct_out_b3000001_c2_s408_use_e2_exclude_c2_s408);
wire [31:0] direct_out_b3000001_c2_s449_use_e2_exclude_c2_s449 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s396_use_e2_exclude_c2_s396 : direct_out_b3000001_c2_s405_use_e2_exclude_c2_s405);
wire [31:0] direct_out_b3000001_c2_s450_use_e2_exclude_c2_s450 = (direct_out_b3000001_c2_s438_use_e2_exclude_c2_s438 ? direct_out_b3000001_c2_s402_use_e2_exclude_c2_s402 : direct_out_b3000001_c2_s437_use_e2_exclude_c2_s437);
wire stream_capture_b1_c1_p0_take_r0;
wire stream_capture_b1_c1_p0_ready_r0;
wire stream_capture_b1_c1_p0_write = ((blk3000001_r0_c1_commit & (!(stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0))) | stream_capture_b1_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b1_c1_p1_take_r0;
wire stream_capture_b1_c1_p1_ready_r0;
wire stream_capture_b1_c1_p1_write = ((blk3000001_r0_c1_commit & (!(stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0))) | stream_capture_b1_c1_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b1_c2_p2_ready_r0 = ((!blk3000001_stream_request_i448_r0) | stream_pin_endpoint2_available);
wire [31:0] stream_payload_b1_c2_p2_r0_f12;
wire [31:0] stream_payload_b1_c2_p2_r0_f13;
wire [31:0] stream_payload_b1_c2_p2_r0_f14;
wire [31:0] stream_payload_b1_c2_p2_r0_f15;
wire stream_offer_b1_c2_p2 = (blk3000001_r0_c2_commit & blk3000001_stream_request_i448_r0);
wire stream_capture_b1_c2_p3_offer_credit = (blk3000001_r0_c0_active & stream_pin_endpoint3_offer_credit);
wire stream_capture_b1_c2_p3_credit_return_r0;
wire [31:0] stream_payload_b1_c2_p3_r0_f12;
wire [31:0] stream_payload_b1_c2_p3_r0_f13;
wire [31:0] stream_payload_b1_c2_p3_r0_f14;
wire [31:0] stream_payload_b1_c2_p3_r0_f15;
wire stream_offer_b1_c2_p3 = (blk3000001_r0_c2_commit & blk3000001_stream_request_i476_r0);
wire endpoint3_reserved = stream_reserved_b1_p3;
wire endpoint3_release = (stream_capture_b1_c2_p3_credit_return_r0 & (!blk3000001_stream_request_i476_r0));
wire capture_b1_c0_s12_enable_source_issue = blk3000001_commit[0];
wire capture_b1_c0_s14_enable_source_issue = blk3000001_commit[0];
wire capture_b1_c0_s15_enable_source_issue = blk3000001_commit[0];
wire [31:0] blk3000001_write_1_1_4156_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress0[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4103_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress1[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4104_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress2[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4105_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress3[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4106_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress4[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4107_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress5[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4108_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress6[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4109_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress7[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4110_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress8[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4111_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress9[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4112_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress10[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4113_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress11[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4114_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress12[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4115_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress13[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4116_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress14[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4117_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress15[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4118_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress16[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4119_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress17[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4154_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4120_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4121_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4122_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4123_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4124_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4125_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4126_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4127_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress8[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4128_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress9[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4129_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress10[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4130_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress11[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4131_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress12[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4132_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress13[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4133_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress14[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4134_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress15[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4135_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress16[31:0] : 32'd0);
wire [31:0] blk3000001_write_1_1_4136_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress17[31:0] : 32'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s279_use_e2_exclude_c2_s279 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_p1_arm0 : 4'd0);
wire fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive = (blk3000001_r0_live & blk3000001_r0_c2_commit);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s282_use_e2_exclude_c2_s282 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s284_use_e2_exclude_c2_s284 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s286_use_e2_exclude_c2_s286 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s288_use_e2_exclude_c2_s288 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s290_use_e2_exclude_c2_s290 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s292_use_e2_exclude_c2_s292 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s294_use_e2_exclude_c2_s294 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s296_use_e2_exclude_c2_s296 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s298_use_e2_exclude_c2_s298 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s300_use_e2_exclude_c2_s300 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s302_use_e2_exclude_c2_s302 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s304_use_e2_exclude_c2_s304 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s306_use_e2_exclude_c2_s306 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s308_use_e2_exclude_c2_s308 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s310_use_e2_exclude_c2_s310 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s312_use_e2_exclude_c2_s312 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s314_use_e2_exclude_c2_s314 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s316_use_e2_exclude_c2_s316 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s318_use_e2_exclude_c2_s318 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s320_use_e2_exclude_c2_s320 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s322_use_e2_exclude_c2_s322 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s324_use_e2_exclude_c2_s324 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_p1_arm0 : 4'd0);
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_a_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? direct_out_b3000001_c2_s326_use_e2_exclude_c2_s326 : 16'd0);
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_p1_arm0 = {((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b3000001_c2_s330_use_e2_exclude_c2_s330} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_b_drive = ((blk3000001_r0_live & blk3000001_r0_c2_active) ? fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_p1_arm0 : 4'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg arch_r4096;
initial arch_r4096 = 0;
reg [31:0] arch_r4103;
initial arch_r4103 = 0;
reg [31:0] arch_r4104;
initial arch_r4104 = 0;
reg [31:0] arch_r4105;
initial arch_r4105 = 0;
reg [31:0] arch_r4106;
initial arch_r4106 = 0;
reg [31:0] arch_r4107;
initial arch_r4107 = 0;
reg [31:0] arch_r4108;
initial arch_r4108 = 0;
reg [31:0] arch_r4109;
initial arch_r4109 = 0;
reg [31:0] arch_r4110;
initial arch_r4110 = 0;
reg [31:0] arch_r4111;
initial arch_r4111 = 0;
reg [31:0] arch_r4112;
initial arch_r4112 = 0;
reg [31:0] arch_r4113;
initial arch_r4113 = 0;
reg [31:0] arch_r4114;
initial arch_r4114 = 0;
reg [31:0] arch_r4115;
initial arch_r4115 = 0;
reg [31:0] arch_r4116;
initial arch_r4116 = 0;
reg [31:0] arch_r4117;
initial arch_r4117 = 0;
reg [31:0] arch_r4118;
initial arch_r4118 = 0;
reg [31:0] arch_r4119;
initial arch_r4119 = 0;
reg [31:0] arch_r4120;
initial arch_r4120 = 0;
reg [31:0] arch_r4121;
initial arch_r4121 = 0;
reg [31:0] arch_r4122;
initial arch_r4122 = 0;
reg [31:0] arch_r4123;
initial arch_r4123 = 0;
reg [31:0] arch_r4124;
initial arch_r4124 = 0;
reg [31:0] arch_r4125;
initial arch_r4125 = 0;
reg [31:0] arch_r4126;
initial arch_r4126 = 0;
reg [31:0] arch_r4127;
initial arch_r4127 = 0;
reg [31:0] arch_r4128;
initial arch_r4128 = 0;
reg [31:0] arch_r4129;
initial arch_r4129 = 0;
reg [31:0] arch_r4130;
initial arch_r4130 = 0;
reg [31:0] arch_r4131;
initial arch_r4131 = 0;
reg [31:0] arch_r4132;
initial arch_r4132 = 0;
reg [31:0] arch_r4133;
initial arch_r4133 = 0;
reg [31:0] arch_r4134;
initial arch_r4134 = 0;
reg [31:0] arch_r4135;
initial arch_r4135 = 0;
reg [31:0] arch_r4136;
initial arch_r4136 = 0;
reg arch_r4141;
initial arch_r4141 = 0;
reg [31:0] arch_r4154;
initial arch_r4154 = 0;
reg [31:0] arch_r4156;
initial arch_r4156 = 0;

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[0]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[1]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[2]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[3]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[4]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[5]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[6]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[7]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[8]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[9]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[10]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[11]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[12]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[13]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[14]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[15]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[16]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[17]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[18]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[19]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[20]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[21]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[22]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_y)
);

// FU c0.int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29[23]
wire [15:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_y)
);

// Producer-qualified local completion-value registers
reg lreg_b3000001_c0_s12_12;
reg lreg_b3000001_c0_s14_14;
reg lreg_b3000001_c0_s15_15;

assign stream_pin_endpoint0_available = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_handshake;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = stream_pin_endpoint0_ingress0;
assign stream_pin_endpoint0_field1 = stream_pin_endpoint0_ingress1;
assign stream_pin_endpoint0_field2 = stream_pin_endpoint0_ingress2;
assign stream_pin_endpoint0_field3 = stream_pin_endpoint0_ingress3;
assign stream_pin_endpoint0_field4 = stream_pin_endpoint0_ingress4;
assign stream_pin_endpoint0_field5 = stream_pin_endpoint0_ingress5;
assign stream_pin_endpoint0_field6 = stream_pin_endpoint0_ingress6;
assign stream_pin_endpoint0_field7 = stream_pin_endpoint0_ingress7;
assign stream_pin_endpoint0_field8 = stream_pin_endpoint0_ingress8;
assign stream_pin_endpoint0_field9 = stream_pin_endpoint0_ingress9;
assign stream_pin_endpoint0_field10 = stream_pin_endpoint0_ingress10;
assign stream_pin_endpoint0_field11 = stream_pin_endpoint0_ingress11;
assign stream_pin_endpoint0_field12 = stream_pin_endpoint0_ingress12;
assign stream_pin_endpoint0_field13 = stream_pin_endpoint0_ingress13;
assign stream_pin_endpoint0_field14 = stream_pin_endpoint0_ingress14;
assign stream_pin_endpoint0_field15 = stream_pin_endpoint0_ingress15;
assign stream_pin_endpoint0_field16 = stream_pin_endpoint0_ingress16;
assign stream_pin_endpoint0_field17 = stream_pin_endpoint0_ingress17;
assign stream_pin_endpoint1_available = stream_pin_endpoint1_peer;
assign stream_pin_endpoint1_handshake = endpoint1_handshake;
assign stream_pin_endpoint1_consume = endpoint1_handshake;
assign stream_pin_endpoint1_drained = 1'd1;
assign stream_pin_endpoint1_valid = stream_pin_endpoint1_peer;
assign stream_pin_endpoint1_ready = endpoint1_ready;
assign stream_pin_endpoint1_field0 = stream_pin_endpoint1_ingress0;
assign stream_pin_endpoint1_field1 = stream_pin_endpoint1_ingress1;
assign stream_pin_endpoint1_field2 = stream_pin_endpoint1_ingress2;
assign stream_pin_endpoint1_field3 = stream_pin_endpoint1_ingress3;
assign stream_pin_endpoint1_field4 = stream_pin_endpoint1_ingress4;
assign stream_pin_endpoint1_field5 = stream_pin_endpoint1_ingress5;
assign stream_pin_endpoint1_field6 = stream_pin_endpoint1_ingress6;
assign stream_pin_endpoint1_field7 = stream_pin_endpoint1_ingress7;
assign stream_pin_endpoint1_field8 = stream_pin_endpoint1_ingress8;
assign stream_pin_endpoint1_field9 = stream_pin_endpoint1_ingress9;
assign stream_pin_endpoint1_field10 = stream_pin_endpoint1_ingress10;
assign stream_pin_endpoint1_field11 = stream_pin_endpoint1_ingress11;
assign stream_pin_endpoint1_field12 = stream_pin_endpoint1_ingress12;
assign stream_pin_endpoint1_field13 = stream_pin_endpoint1_ingress13;
assign stream_pin_endpoint1_field14 = stream_pin_endpoint1_ingress14;
assign stream_pin_endpoint1_field15 = stream_pin_endpoint1_ingress15;
assign stream_pin_endpoint1_field16 = stream_pin_endpoint1_ingress16;
assign stream_pin_endpoint1_field17 = stream_pin_endpoint1_ingress17;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = blk3000001_r0_c2_active;
assign stream_pin_endpoint2_enqueue = stream_offer_b1_c2_p2;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = direct_out_b3000001_c2_s439_use_e2_exclude_c2_s439;
assign stream_pin_endpoint2_field1 = direct_out_b3000001_c2_s440_use_e2_exclude_c2_s440;
assign stream_pin_endpoint2_field2 = direct_out_b3000001_c2_s441_use_e2_exclude_c2_s441;
assign stream_pin_endpoint2_field3 = direct_out_b3000001_c2_s442_use_e2_exclude_c2_s442;
assign stream_pin_endpoint2_field4 = direct_out_b3000001_c2_s443_use_e2_exclude_c2_s443;
assign stream_pin_endpoint2_field5 = direct_out_b3000001_c2_s444_use_e2_exclude_c2_s444;
assign stream_pin_endpoint2_field6 = direct_out_b3000001_c2_s445_use_e2_exclude_c2_s445;
assign stream_pin_endpoint2_field7 = direct_out_b3000001_c2_s446_use_e2_exclude_c2_s446;
assign stream_pin_endpoint2_field8 = direct_out_b3000001_c2_s447_use_e2_exclude_c2_s447;
assign stream_pin_endpoint2_field9 = direct_out_b3000001_c2_s448_use_e2_exclude_c2_s448;
assign stream_pin_endpoint2_field10 = direct_out_b3000001_c2_s449_use_e2_exclude_c2_s449;
assign stream_pin_endpoint2_field11 = direct_out_b3000001_c2_s450_use_e2_exclude_c2_s450;
assign stream_pin_endpoint2_field12 = stream_payload_b1_c2_p2_r0_f12;
assign stream_pin_endpoint2_field13 = stream_payload_b1_c2_p2_r0_f13;
assign stream_pin_endpoint2_field14 = stream_payload_b1_c2_p2_r0_f14;
assign stream_pin_endpoint2_field15 = stream_payload_b1_c2_p2_r0_f15;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = endpoint3_reserved;
assign stream_pin_endpoint3_quota = 1'd0;
assign stream_pin_endpoint3_enqueue = stream_offer_b1_c2_p3;
assign stream_pin_endpoint3_release = endpoint3_release;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_field0 = direct_out_b3000001_c2_s439_use_e2_exclude_c2_s439;
assign stream_pin_endpoint3_field1 = direct_out_b3000001_c2_s440_use_e2_exclude_c2_s440;
assign stream_pin_endpoint3_field2 = direct_out_b3000001_c2_s441_use_e2_exclude_c2_s441;
assign stream_pin_endpoint3_field3 = direct_out_b3000001_c2_s442_use_e2_exclude_c2_s442;
assign stream_pin_endpoint3_field4 = direct_out_b3000001_c2_s443_use_e2_exclude_c2_s443;
assign stream_pin_endpoint3_field5 = direct_out_b3000001_c2_s444_use_e2_exclude_c2_s444;
assign stream_pin_endpoint3_field6 = direct_out_b3000001_c2_s445_use_e2_exclude_c2_s445;
assign stream_pin_endpoint3_field7 = direct_out_b3000001_c2_s446_use_e2_exclude_c2_s446;
assign stream_pin_endpoint3_field8 = direct_out_b3000001_c2_s447_use_e2_exclude_c2_s447;
assign stream_pin_endpoint3_field9 = direct_out_b3000001_c2_s448_use_e2_exclude_c2_s448;
assign stream_pin_endpoint3_field10 = direct_out_b3000001_c2_s449_use_e2_exclude_c2_s449;
assign stream_pin_endpoint3_field11 = direct_out_b3000001_c2_s450_use_e2_exclude_c2_s450;
assign stream_pin_endpoint3_field12 = stream_payload_b1_c2_p3_r0_f12;
assign stream_pin_endpoint3_field13 = stream_payload_b1_c2_p3_r0_f13;
assign stream_pin_endpoint3_field14 = stream_payload_b1_c2_p3_r0_f14;
assign stream_pin_endpoint3_field15 = stream_payload_b1_c2_p3_r0_f15;
wire blk3000001_stream_request_i19_r0 = lreg_b3000001_c0_s14_14;
wire blk3000001_stream_request_i452_r0 = lreg_b3000001_c0_s15_15;
assign blk3000001_stream_request_i448_r0 = lreg_b3000001_c0_s14_14;
assign blk3000001_stream_request_i476_r0 = lreg_b3000001_c0_s15_15;
assign blk3000001_r0_c1_ready = (stream_capture_b1_c1_p0_ready_r0 & stream_capture_b1_c1_p1_ready_r0);
assign blk3000001_r0_c2_commit = (blk3000001_r0_c2_active & stream_capture_b1_c2_p2_ready_r0);
wire blk3000001_r0_step = ((blk3000001_r0_live & ((!blk3000001_r0_c1_active) | blk3000001_r0_c1_ready)) & ((!blk3000001_r0_c2_active) | stream_capture_b1_c2_p2_ready_r0));
assign direct_out_b3000001_c0_s7_use_e0_exclude_c0_s7 = ({{31{1'b0}}, stream_capture_b1_c2_p3_offer_credit} & {{31{1'b0}}, stream_pin_endpoint1_peer});
assign direct_out_b3000001_c0_s9_use_e0_exclude_c0_s9 = (arch_r4096 | direct_out_b3000001_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b3000001_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b3000001_c0_s12_use_e0_exclude_c0_s12 ? direct_out_b3000001_c0_s13_use_e0_exclude_c0_s13 : arch_r4096);
assign direct_out_b3000001_c2_s0_use_e2_exclude_c2_s0 = (lreg_b3000001_c0_s14_14 ? arch_r4131 : arch_r4114);
assign direct_out_b3000001_c2_s1_use_e2_exclude_c2_s1 = (lreg_b3000001_c0_s14_14 ? arch_r4132 : arch_r4115);
assign direct_out_b3000001_c2_s4_use_e2_exclude_c2_s4 = (lreg_b3000001_c0_s14_14 ? arch_r4154 : arch_r4156);
assign direct_out_b3000001_c2_s10_use_e2_exclude_c2_s10 = (lreg_b3000001_c0_s14_14 ? arch_r4120 : arch_r4103);
assign direct_out_b3000001_c2_s28_use_e2_exclude_c2_s28 = (lreg_b3000001_c0_s14_14 ? arch_r4121 : arch_r4104);
assign direct_out_b3000001_c2_s38_use_e2_exclude_c2_s38 = (lreg_b3000001_c0_s14_14 ? arch_r4122 : arch_r4105);
assign direct_out_b3000001_c2_s56_use_e2_exclude_c2_s56 = (lreg_b3000001_c0_s14_14 ? arch_r4123 : arch_r4106);
assign direct_out_b3000001_c2_s64_use_e2_exclude_c2_s64 = (lreg_b3000001_c0_s14_14 ? arch_r4124 : arch_r4107);
assign direct_out_b3000001_c2_s82_use_e2_exclude_c2_s82 = (lreg_b3000001_c0_s14_14 ? arch_r4125 : arch_r4108);
assign direct_out_b3000001_c2_s95_use_e2_exclude_c2_s95 = (lreg_b3000001_c0_s14_14 ? arch_r4126 : arch_r4109);
assign direct_out_b3000001_c2_s108_use_e2_exclude_c2_s108 = (lreg_b3000001_c0_s14_14 ? arch_r4127 : arch_r4110);
assign direct_out_b3000001_c2_s126_use_e2_exclude_c2_s126 = (lreg_b3000001_c0_s14_14 ? arch_r4128 : arch_r4111);
assign direct_out_b3000001_c2_s136_use_e2_exclude_c2_s136 = (lreg_b3000001_c0_s14_14 ? arch_r4129 : arch_r4112);
assign direct_out_b3000001_c2_s276_use_e2_exclude_c2_s276 = (lreg_b3000001_c0_s12_12 & direct_out_b3000001_c2_s2_use_e2_exclude_c2_s2);
wire [31:0] direct_out_b3000001_c2_s335_use_e2_exclude_c2_s335 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_1_y} << 16);
assign direct_out_b3000001_c2_s336_use_e2_exclude_c2_s336 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_y} | direct_out_b3000001_c2_s335_use_e2_exclude_c2_s335);
wire [31:0] direct_out_b3000001_c2_s341_use_e2_exclude_c2_s341 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_3_y} << 16);
assign direct_out_b3000001_c2_s342_use_e2_exclude_c2_s342 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_2_y} | direct_out_b3000001_c2_s341_use_e2_exclude_c2_s341);
wire [31:0] direct_out_b3000001_c2_s347_use_e2_exclude_c2_s347 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_5_y} << 16);
assign direct_out_b3000001_c2_s348_use_e2_exclude_c2_s348 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_4_y} | direct_out_b3000001_c2_s347_use_e2_exclude_c2_s347);
wire [31:0] direct_out_b3000001_c2_s353_use_e2_exclude_c2_s353 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_7_y} << 16);
assign direct_out_b3000001_c2_s354_use_e2_exclude_c2_s354 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_6_y} | direct_out_b3000001_c2_s353_use_e2_exclude_c2_s353);
wire [31:0] direct_out_b3000001_c2_s359_use_e2_exclude_c2_s359 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_9_y} << 16);
assign direct_out_b3000001_c2_s360_use_e2_exclude_c2_s360 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_8_y} | direct_out_b3000001_c2_s359_use_e2_exclude_c2_s359);
wire [31:0] direct_out_b3000001_c2_s365_use_e2_exclude_c2_s365 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_11_y} << 16);
assign direct_out_b3000001_c2_s366_use_e2_exclude_c2_s366 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_10_y} | direct_out_b3000001_c2_s365_use_e2_exclude_c2_s365);
wire [31:0] direct_out_b3000001_c2_s371_use_e2_exclude_c2_s371 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_13_y} << 16);
assign direct_out_b3000001_c2_s372_use_e2_exclude_c2_s372 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_12_y} | direct_out_b3000001_c2_s371_use_e2_exclude_c2_s371);
wire [31:0] direct_out_b3000001_c2_s377_use_e2_exclude_c2_s377 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_15_y} << 16);
assign direct_out_b3000001_c2_s378_use_e2_exclude_c2_s378 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_14_y} | direct_out_b3000001_c2_s377_use_e2_exclude_c2_s377);
wire [31:0] direct_out_b3000001_c2_s383_use_e2_exclude_c2_s383 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_17_y} << 16);
assign direct_out_b3000001_c2_s384_use_e2_exclude_c2_s384 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_16_y} | direct_out_b3000001_c2_s383_use_e2_exclude_c2_s383);
wire [31:0] direct_out_b3000001_c2_s389_use_e2_exclude_c2_s389 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_19_y} << 16);
assign direct_out_b3000001_c2_s390_use_e2_exclude_c2_s390 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_18_y} | direct_out_b3000001_c2_s389_use_e2_exclude_c2_s389);
wire [31:0] direct_out_b3000001_c2_s395_use_e2_exclude_c2_s395 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_21_y} << 16);
assign direct_out_b3000001_c2_s396_use_e2_exclude_c2_s396 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_20_y} | direct_out_b3000001_c2_s395_use_e2_exclude_c2_s395);
wire [31:0] direct_out_b3000001_c2_s399_use_e2_exclude_c2_s399 = ({{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_22_y} << 16);
assign direct_out_b3000001_c2_s402_use_e2_exclude_c2_s402 = (direct_out_b3000001_c2_s399_use_e2_exclude_c2_s399 | {{16{1'b0}}, fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_23_y});
assign direct_out_b3000001_c2_s434_use_e2_exclude_c2_s434 = (lreg_b3000001_c0_s14_14 ? arch_r4130 : arch_r4113);
assign stream_capture_b1_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_capture_b1_c1_p0_ready_r0 = ((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) | ((!blk3000001_stream_request_i19_r0) & (!(endpoint0_ready & (!input_capture_p0_owner_q)))));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((blk3000001_r0_c1_active & blk3000001_stream_request_i19_r0) & (!((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk3000001_r0_c1_commit)))) & (!blk3000001_r0_c1_commit))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b1_c1_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
assign stream_capture_b1_c1_p1_ready_r0 = ((stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0) | ((!blk3000001_stream_request_i452_r0) & (!(endpoint1_ready & (!input_capture_p1_owner_q)))));
wire input_capture_p1_next_owner = (((!(endpoint1_ready & (!endpoint1_handshake))) & (((blk3000001_r0_c1_active & blk3000001_stream_request_i452_r0) & (!((stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0) & (!blk3000001_r0_c1_commit)))) & (!blk3000001_r0_c1_commit))) ? 1'd0 : input_capture_p1_owner_q);
assign stream_payload_b1_c2_p2_r0_f12 = arch_r4133;
assign stream_payload_b1_c2_p2_r0_f13 = arch_r4134;
assign stream_payload_b1_c2_p2_r0_f14 = arch_r4135;
assign stream_payload_b1_c2_p2_r0_f15 = arch_r4136;
assign stream_capture_b1_c2_p3_credit_return_r0 = (blk3000001_r0_c2_commit & arch_r4141);
assign stream_payload_b1_c2_p3_r0_f12 = arch_r4116;
assign stream_payload_b1_c2_p3_r0_f13 = arch_r4117;
assign stream_payload_b1_c2_p3_r0_f14 = arch_r4118;
assign stream_payload_b1_c2_p3_r0_f15 = arch_r4119;
always @(posedge clk) begin
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk3000001_r0_token_q <= 1'd0;
    else blk3000001_r0_token_q <= ((blk3000001_r0_c2_commit | blk3000001_r0_token_q) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk3000001_tok_r0 <= 3'd1;
    else blk3000001_tok_r0 <= (blk3000001_r0_c2_commit ? 3'd1 : ((blk3000001_r0_live & blk3000001_r0_step) ? ((blk3000001_tok_r0 << 1) | blk3000001_r0_c2_active) : blk3000001_tok_r0));
    if (!rst_n) stream_capture_b1_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p0_full_r0 <= ((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk3000001_r0_c1_commit));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((blk3000001_r0_c1_active & blk3000001_stream_request_i19_r0) & (!((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk3000001_r0_c1_commit)))) & (!blk3000001_r0_c1_commit)));
    if (!rst_n) stream_capture_b1_c1_p1_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p1_full_r0 <= ((stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0) & (!blk3000001_r0_c1_commit));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((endpoint1_ready & (!endpoint1_handshake)) | (((blk3000001_r0_c1_active & blk3000001_stream_request_i452_r0) & (!((stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0) & (!blk3000001_r0_c1_commit)))) & (!blk3000001_r0_c1_commit)));
    if (!rst_n) stream_reserved_b1_p3 <= 1'd0;
    else stream_reserved_b1_p3 <= ((stream_reserved_b1_p3 + (blk3000001_r0_c0_active & stream_capture_b1_c2_p3_offer_credit)) - stream_capture_b1_c2_p3_credit_return_r0);
end

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk3000001_commit[0])) begin
    if (siderix_stream_requests0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_requests0, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_requests0, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk3000001_commit[0])) begin
    if (siderix_stream_replies0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_replies0, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_replies0, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk3000001_commit[0])) begin
    if (siderix_stream_requests1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_requests1, $unsigned((|stream_pin_endpoint1_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_requests1, $unsigned((|stream_pin_endpoint1_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk3000001_commit[0])) begin
    if (siderix_stream_replies1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_replies1, $unsigned(stream_capture_b1_c2_p3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_replies1, $unsigned(stream_capture_b1_c2_p3_offer_credit), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk3000001_r0_live && blk3000001_commit[0]);
wire arch_r4141_c0_we = (blk3000001_r0_live && blk3000001_commit[0]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
        arch_r4096 <= 0;
    end else begin
        if (blk3000001_r0_live) begin
        end
        if (arch_r4096_c0_we) arch_r4096 <= direct_out_b3000001_c0_s16_use_e0_exclude_c0_s16;
        if (blk3000001_r0_c2_commit) begin
        end
    end
    if (stream_capture_b1_c1_p1_write) arch_r4103 <= blk3000001_write_1_1_4103_data;
    if (stream_capture_b1_c1_p1_write) arch_r4104 <= blk3000001_write_1_1_4104_data;
    if (stream_capture_b1_c1_p1_write) arch_r4105 <= blk3000001_write_1_1_4105_data;
    if (stream_capture_b1_c1_p1_write) arch_r4106 <= blk3000001_write_1_1_4106_data;
    if (stream_capture_b1_c1_p1_write) arch_r4107 <= blk3000001_write_1_1_4107_data;
    if (stream_capture_b1_c1_p1_write) arch_r4108 <= blk3000001_write_1_1_4108_data;
    if (stream_capture_b1_c1_p1_write) arch_r4109 <= blk3000001_write_1_1_4109_data;
    if (stream_capture_b1_c1_p1_write) arch_r4110 <= blk3000001_write_1_1_4110_data;
    if (stream_capture_b1_c1_p1_write) arch_r4111 <= blk3000001_write_1_1_4111_data;
    if (stream_capture_b1_c1_p1_write) arch_r4112 <= blk3000001_write_1_1_4112_data;
    if (stream_capture_b1_c1_p1_write) arch_r4113 <= blk3000001_write_1_1_4113_data;
    if (stream_capture_b1_c1_p1_write) arch_r4114 <= blk3000001_write_1_1_4114_data;
    if (stream_capture_b1_c1_p1_write) arch_r4115 <= blk3000001_write_1_1_4115_data;
    if (stream_capture_b1_c1_p1_write) arch_r4116 <= blk3000001_write_1_1_4116_data;
    if (stream_capture_b1_c1_p1_write) arch_r4117 <= blk3000001_write_1_1_4117_data;
    if (stream_capture_b1_c1_p1_write) arch_r4118 <= blk3000001_write_1_1_4118_data;
    if (stream_capture_b1_c1_p1_write) arch_r4119 <= blk3000001_write_1_1_4119_data;
    if (stream_capture_b1_c1_p0_write) arch_r4120 <= blk3000001_write_1_1_4120_data;
    if (stream_capture_b1_c1_p0_write) arch_r4121 <= blk3000001_write_1_1_4121_data;
    if (stream_capture_b1_c1_p0_write) arch_r4122 <= blk3000001_write_1_1_4122_data;
    if (stream_capture_b1_c1_p0_write) arch_r4123 <= blk3000001_write_1_1_4123_data;
    if (stream_capture_b1_c1_p0_write) arch_r4124 <= blk3000001_write_1_1_4124_data;
    if (stream_capture_b1_c1_p0_write) arch_r4125 <= blk3000001_write_1_1_4125_data;
    if (stream_capture_b1_c1_p0_write) arch_r4126 <= blk3000001_write_1_1_4126_data;
    if (stream_capture_b1_c1_p0_write) arch_r4127 <= blk3000001_write_1_1_4127_data;
    if (stream_capture_b1_c1_p0_write) arch_r4128 <= blk3000001_write_1_1_4128_data;
    if (stream_capture_b1_c1_p0_write) arch_r4129 <= blk3000001_write_1_1_4129_data;
    if (stream_capture_b1_c1_p0_write) arch_r4130 <= blk3000001_write_1_1_4130_data;
    if (stream_capture_b1_c1_p0_write) arch_r4131 <= blk3000001_write_1_1_4131_data;
    if (stream_capture_b1_c1_p0_write) arch_r4132 <= blk3000001_write_1_1_4132_data;
    if (stream_capture_b1_c1_p0_write) arch_r4133 <= blk3000001_write_1_1_4133_data;
    if (stream_capture_b1_c1_p0_write) arch_r4134 <= blk3000001_write_1_1_4134_data;
    if (stream_capture_b1_c1_p0_write) arch_r4135 <= blk3000001_write_1_1_4135_data;
    if (stream_capture_b1_c1_p0_write) arch_r4136 <= blk3000001_write_1_1_4136_data;
    if (arch_r4141_c0_we) arch_r4141 <= stream_capture_b1_c2_p3_offer_credit;
    if (stream_capture_b1_c1_p0_write) arch_r4154 <= blk3000001_write_1_1_4154_data;
    if (stream_capture_b1_c1_p1_write) arch_r4156 <= blk3000001_write_1_1_4156_data;
end

always @(posedge clk) begin
    if (capture_b1_c0_s12_enable_source_issue) lreg_b3000001_c0_s12_12 <= direct_out_b3000001_c0_s12_use_e0_exclude_c0_s12;
    if (capture_b1_c0_s14_enable_source_issue) lreg_b3000001_c0_s14_14 <= direct_out_b3000001_c0_s14_use_e0_exclude_c0_s14;
    if (capture_b1_c0_s15_enable_source_issue) lreg_b3000001_c0_s15_15 <= direct_out_b3000001_c0_s15_use_e0_exclude_c0_s15;
end

endmodule
