// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000034_service30_start (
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
    input stream_pin_endpoint1_available,
    input stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    input stream_pin_endpoint1_drained,
    input stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    output stream_pin_endpoint1_reserved,
    output stream_pin_endpoint1_quota,
    output stream_pin_endpoint1_enqueue,
    output stream_pin_endpoint1_release,
    output stream_pin_endpoint1_publication,
    output [31:0] stream_pin_endpoint1_field0,
    output [31:0] stream_pin_endpoint1_field1,
    output [31:0] stream_pin_endpoint1_field2,
    output [31:0] stream_pin_endpoint1_field3,
    output [31:0] stream_pin_endpoint1_field4,
    output [31:0] stream_pin_endpoint1_field5,
    output [31:0] stream_pin_endpoint1_field6,
    output [31:0] stream_pin_endpoint1_field7,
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
    output [31:0] stream_pin_endpoint2_field0,
    output [31:0] stream_pin_endpoint2_field1,
    output [31:0] stream_pin_endpoint2_field2,
    output [31:0] stream_pin_endpoint2_field3,
    output [31:0] stream_pin_endpoint2_field4,
    output [31:0] stream_pin_endpoint2_field5,
    output [31:0] stream_pin_endpoint2_field6,
    output [31:0] stream_pin_endpoint2_field7,
    output [31:0] stream_pin_endpoint2_field8,
    output stream_pin_endpoint2_field9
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
    string siderix_stream_encoded;
    string siderix_stream_headers;
    string siderix_stream_packets;
    `endif
    // M14 kernel interface contract:
//   param `encoded` (in, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `encoded`
//   param `headers` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `headers`
//   param `packets` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `packets`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg launch_seen_q = 1'd0;
reg blk42000001_r0_token_q = 1'd0;
reg [2:0] blk42000001_tok_r0 = 3'd1;
reg stream_capture_b1_c0_p0_full_r0 = 1'd0;
reg stream_capture_b1_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
wire direct_out_b42000001_c1_s346_use_e1_exclude_c1_s346;
wire direct_out_b42000001_c1_s2_use_e1_exclude_c1_s2;
wire direct_out_b42000001_c1_s1_use_e1_exclude_c1_s1;
wire direct_out_b42000001_c1_s3_use_e1_exclude_c1_s3 = (direct_out_b42000001_c1_s2_use_e1_exclude_c1_s2 | direct_out_b42000001_c1_s1_use_e1_exclude_c1_s1);
wire direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361 = (direct_out_b42000001_c1_s3_use_e1_exclude_c1_s3 | direct_out_b42000001_c1_s346_use_e1_exclude_c1_s346);
wire direct_out_b42000001_c1_s370_use_e1_exclude_c1_s370 = (!direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361);
wire direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381 = (direct_out_b42000001_c1_s346_use_e1_exclude_c1_s346 | direct_out_b42000001_c1_s370_use_e1_exclude_c1_s370);
wire [31:0] direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0;
wire direct_out_b42000001_c1_s223_use_e1_exclude_c1_s223 = ($unsigned(32'd31) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s248_use_e1_exclude_c1_s248 = (direct_out_b42000001_c1_s223_use_e1_exclude_c1_s223 & direct_out_b42000001_c1_s3_use_e1_exclude_c1_s3);
wire blk42000001_stream_request_i431_r0;
wire blk42000001_r0_live = blk42000001_r0_token_q;
wire blk42000001_r0_c0_active = (blk42000001_r0_live & (((blk42000001_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk42000001_r0_c1_active = (blk42000001_r0_live & (((blk42000001_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk42000001_r0_c2_active = (blk42000001_r0_live & (((blk42000001_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk42000001_r0_c3_active = (blk42000001_r0_live & (((blk42000001_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk42000001_r0_c1_ready;
wire blk42000001_r0_c0_commit;
wire blk42000001_r0_c1_commit = (blk42000001_r0_c1_active & blk42000001_r0_c1_ready);
wire blk42000001_r0_c2_commit;
wire [3:0] blk42000001_commit = {blk42000001_r0_c3_active, blk42000001_r0_c2_commit, blk42000001_r0_c1_commit, blk42000001_r0_c0_commit};
wire [31:0] direct_out_b42000001_c0_s0_use_e0_exclude_c0_s0;
wire [4:0] direct_out_b42000001_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b42000001_c0_s0_use_e0_exclude_c0_s0[4:0] & 5'd24);
wire [4:0] direct_out_b42000001_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b42000001_c0_s1_use_e0_exclude_c0_s1 ^ 5'd31);
wire [28:0] direct_out_b42000001_c0_s3_use_e0_exclude_c0_s3 = ({{24{1'b0}}, direct_out_b42000001_c0_s2_use_e0_exclude_c0_s2} >> 3);
wire direct_out_b42000001_c0_s4_use_e0_exclude_c0_s4 = direct_out_b42000001_c0_s3_use_e0_exclude_c0_s3[0];
wire [2:0] direct_out_b42000001_c0_s5_use_e0_exclude_c0_s5;
wire [27:0] direct_out_b42000001_c0_s7_use_e0_exclude_c0_s7 = ({{23{1'b0}}, direct_out_b42000001_c0_s2_use_e0_exclude_c0_s2} >> 4);
wire direct_out_b42000001_c0_s8_use_e0_exclude_c0_s8 = direct_out_b42000001_c0_s7_use_e0_exclude_c0_s7[0];
wire [3:0] direct_out_b42000001_c0_s9_use_e0_exclude_c0_s9;
wire [4:0] direct_out_b42000001_c0_s10_use_e0_exclude_c0_s10;
wire [30:0] direct_out_b42000001_c0_s11_use_e0_exclude_c0_s11;
wire direct_out_b42000001_c0_s12_use_e0_exclude_c0_s12 = direct_out_b42000001_c0_s11_use_e0_exclude_c0_s11[0];
wire direct_out_b42000001_c0_s13_use_e0_exclude_c0_s13 = (!(|{{29{1'b0}}, direct_out_b42000001_c0_s5_use_e0_exclude_c0_s5}));
wire direct_out_b42000001_c0_s14_use_e0_exclude_c0_s14 = (!(|{{28{1'b0}}, direct_out_b42000001_c0_s9_use_e0_exclude_c0_s9}));
wire direct_out_b42000001_c0_s42_use_e0_exclude_c0_s42 = (!(|{{27{1'b0}}, direct_out_b42000001_c0_s10_use_e0_exclude_c0_s10}));
wire direct_out_b42000001_c0_s44_use_e0_exclude_c0_s44;
wire [7:0] direct_out_b42000001_c0_s45_use_e0_exclude_c0_s45 = (direct_out_b42000001_c0_s44_use_e0_exclude_c0_s44 ? 8'd255 : 8'd0);
wire [31:0] direct_out_b42000001_c1_s4_use_e1_exclude_c1_s4 = (direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0 + 32'd4294967264);
wire [31:0] direct_out_b42000001_c1_s5_use_e1_exclude_c1_s5;
wire [31:0] direct_out_b42000001_c1_s6_use_e1_exclude_c1_s6;
wire [31:0] direct_out_b42000001_c1_s7_use_e1_exclude_c1_s7;
wire [31:0] direct_out_b42000001_c1_s8_use_e1_exclude_c1_s8;
wire [31:0] direct_out_b42000001_c1_s9_use_e1_exclude_c1_s9;
wire [31:0] direct_out_b42000001_c1_s10_use_e1_exclude_c1_s10;
wire [31:0] direct_out_b42000001_c1_s11_use_e1_exclude_c1_s11 = ({{8{(($signed(direct_out_b42000001_c1_s5_use_e1_exclude_c1_s5[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s5_use_e1_exclude_c1_s5[23:0]} << 8);
wire [31:0] direct_out_b42000001_c1_s12_use_e1_exclude_c1_s12 = ({{8{(($signed(direct_out_b42000001_c1_s6_use_e1_exclude_c1_s6[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s6_use_e1_exclude_c1_s6[23:0]} << 8);
wire [31:0] direct_out_b42000001_c1_s13_use_e1_exclude_c1_s13 = ({{8{(($signed(direct_out_b42000001_c1_s7_use_e1_exclude_c1_s7[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s7_use_e1_exclude_c1_s7[23:0]} << 8);
wire [31:0] direct_out_b42000001_c1_s14_use_e1_exclude_c1_s14 = ({{8{(($signed(direct_out_b42000001_c1_s8_use_e1_exclude_c1_s8[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s8_use_e1_exclude_c1_s8[23:0]} << 8);
wire [31:0] direct_out_b42000001_c1_s15_use_e1_exclude_c1_s15 = ({{8{(($signed(direct_out_b42000001_c1_s9_use_e1_exclude_c1_s9[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s9_use_e1_exclude_c1_s9[23:0]} << 8);
wire [31:0] direct_out_b42000001_c1_s16_use_e1_exclude_c1_s16 = ({{8{(($signed(direct_out_b42000001_c1_s10_use_e1_exclude_c1_s10[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s10_use_e1_exclude_c1_s10[23:0]} << 8);
wire [31:0] direct_out_b42000001_c1_s17_use_e1_exclude_c1_s17;
wire [31:0] direct_out_b42000001_c1_s18_use_e1_exclude_c1_s18 = ({{8{(($signed(direct_out_b42000001_c1_s17_use_e1_exclude_c1_s17[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s17_use_e1_exclude_c1_s17[23:0]} << 8);
wire [31:0] direct_out_b42000001_c1_s20_use_e1_exclude_c1_s20;
wire [31:0] direct_out_b42000001_c1_s21_use_e1_exclude_c1_s21;
wire [31:0] direct_out_b42000001_c1_s22_use_e1_exclude_c1_s22;
wire [31:0] direct_out_b42000001_c1_s23_use_e1_exclude_c1_s23;
wire [31:0] direct_out_b42000001_c1_s24_use_e1_exclude_c1_s24;
wire [31:0] direct_out_b42000001_c1_s25_use_e1_exclude_c1_s25;
wire [23:0] direct_out_b42000001_c1_s26_use_e1_exclude_c1_s26 = (direct_out_b42000001_c1_s5_use_e1_exclude_c1_s5 >> 8);
wire [15:0] direct_out_b42000001_c1_s27_use_e1_exclude_c1_s27 = (direct_out_b42000001_c1_s5_use_e1_exclude_c1_s5 >> 16);
wire [23:0] direct_out_b42000001_c1_s28_use_e1_exclude_c1_s28 = (direct_out_b42000001_c1_s6_use_e1_exclude_c1_s6 >> 8);
wire [15:0] direct_out_b42000001_c1_s29_use_e1_exclude_c1_s29 = (direct_out_b42000001_c1_s6_use_e1_exclude_c1_s6 >> 16);
wire [23:0] direct_out_b42000001_c1_s30_use_e1_exclude_c1_s30 = (direct_out_b42000001_c1_s7_use_e1_exclude_c1_s7 >> 8);
wire [15:0] direct_out_b42000001_c1_s31_use_e1_exclude_c1_s31 = (direct_out_b42000001_c1_s7_use_e1_exclude_c1_s7 >> 16);
wire [23:0] direct_out_b42000001_c1_s32_use_e1_exclude_c1_s32 = (direct_out_b42000001_c1_s8_use_e1_exclude_c1_s8 >> 8);
wire [15:0] direct_out_b42000001_c1_s33_use_e1_exclude_c1_s33 = (direct_out_b42000001_c1_s8_use_e1_exclude_c1_s8 >> 16);
wire [23:0] direct_out_b42000001_c1_s34_use_e1_exclude_c1_s34 = (direct_out_b42000001_c1_s9_use_e1_exclude_c1_s9 >> 8);
wire [15:0] direct_out_b42000001_c1_s35_use_e1_exclude_c1_s35 = (direct_out_b42000001_c1_s9_use_e1_exclude_c1_s9 >> 16);
wire [31:0] direct_out_b42000001_c1_s36_use_e1_exclude_c1_s36;
wire [23:0] direct_out_b42000001_c1_s37_use_e1_exclude_c1_s37 = (direct_out_b42000001_c1_s17_use_e1_exclude_c1_s17 >> 8);
wire [15:0] direct_out_b42000001_c1_s38_use_e1_exclude_c1_s38 = (direct_out_b42000001_c1_s17_use_e1_exclude_c1_s17 >> 16);
wire [23:0] direct_out_b42000001_c1_s39_use_e1_exclude_c1_s39 = (direct_out_b42000001_c1_s10_use_e1_exclude_c1_s10 >> 8);
wire [15:0] direct_out_b42000001_c1_s40_use_e1_exclude_c1_s40 = (direct_out_b42000001_c1_s10_use_e1_exclude_c1_s10 >> 16);
wire [23:0] direct_out_b42000001_c1_s41_use_e1_exclude_c1_s41;
wire [23:0] direct_out_b42000001_c1_s42_use_e1_exclude_c1_s42;
wire [23:0] direct_out_b42000001_c1_s43_use_e1_exclude_c1_s43;
wire [23:0] direct_out_b42000001_c1_s44_use_e1_exclude_c1_s44;
wire [23:0] direct_out_b42000001_c1_s45_use_e1_exclude_c1_s45;
wire [23:0] direct_out_b42000001_c1_s46_use_e1_exclude_c1_s46;
wire [31:0] direct_out_b42000001_c1_s47_use_e1_exclude_c1_s47;
wire [31:0] direct_out_b42000001_c1_s48_use_e1_exclude_c1_s48 = ({{16{(($signed(direct_out_b42000001_c1_s47_use_e1_exclude_c1_s47[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s47_use_e1_exclude_c1_s47[15:0]} << 16);
wire [23:0] direct_out_b42000001_c1_s49_use_e1_exclude_c1_s49;
wire [31:0] direct_out_b42000001_c1_s50_use_e1_exclude_c1_s50 = ({{16{(($signed(direct_out_b42000001_c1_s20_use_e1_exclude_c1_s20[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s20_use_e1_exclude_c1_s20[15:0]} << 16);
wire [31:0] direct_out_b42000001_c1_s51_use_e1_exclude_c1_s51 = ({{16{(($signed(direct_out_b42000001_c1_s21_use_e1_exclude_c1_s21[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s21_use_e1_exclude_c1_s21[15:0]} << 16);
wire [31:0] direct_out_b42000001_c1_s52_use_e1_exclude_c1_s52 = ({{16{(($signed(direct_out_b42000001_c1_s22_use_e1_exclude_c1_s22[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s22_use_e1_exclude_c1_s22[15:0]} << 16);
wire [31:0] direct_out_b42000001_c1_s53_use_e1_exclude_c1_s53 = ({{16{(($signed(direct_out_b42000001_c1_s23_use_e1_exclude_c1_s23[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s23_use_e1_exclude_c1_s23[15:0]} << 16);
wire [31:0] direct_out_b42000001_c1_s54_use_e1_exclude_c1_s54 = ({{16{(($signed(direct_out_b42000001_c1_s24_use_e1_exclude_c1_s24[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s24_use_e1_exclude_c1_s24[15:0]} << 16);
wire [31:0] direct_out_b42000001_c1_s55_use_e1_exclude_c1_s55 = ({{16{(($signed(direct_out_b42000001_c1_s25_use_e1_exclude_c1_s25[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s25_use_e1_exclude_c1_s25[15:0]} << 16);
wire [23:0] direct_out_b42000001_c1_s58_use_e1_exclude_c1_s58;
wire [31:0] direct_out_b42000001_c1_s59_use_e1_exclude_c1_s59 = ({{16{(($signed(direct_out_b42000001_c1_s36_use_e1_exclude_c1_s36[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s36_use_e1_exclude_c1_s36[15:0]} << 16);
wire [7:0] direct_out_b42000001_c1_s60_use_e1_exclude_c1_s60 = ({{1{1'b0}}, direct_out_b42000001_c1_s58_use_e1_exclude_c1_s58} >> 16);
wire [7:0] direct_out_b42000001_c1_s61_use_e1_exclude_c1_s61 = ({{1{1'b0}}, direct_out_b42000001_c1_s41_use_e1_exclude_c1_s41} >> 16);
wire [7:0] direct_out_b42000001_c1_s62_use_e1_exclude_c1_s62 = ({{1{1'b0}}, direct_out_b42000001_c1_s42_use_e1_exclude_c1_s42} >> 16);
wire [7:0] direct_out_b42000001_c1_s63_use_e1_exclude_c1_s63 = ({{1{1'b0}}, direct_out_b42000001_c1_s43_use_e1_exclude_c1_s43} >> 16);
wire [7:0] direct_out_b42000001_c1_s64_use_e1_exclude_c1_s64 = ({{1{1'b0}}, direct_out_b42000001_c1_s44_use_e1_exclude_c1_s44} >> 16);
wire [7:0] direct_out_b42000001_c1_s65_use_e1_exclude_c1_s65 = ({{1{1'b0}}, direct_out_b42000001_c1_s45_use_e1_exclude_c1_s45} >> 16);
wire [7:0] direct_out_b42000001_c1_s66_use_e1_exclude_c1_s66 = ({{1{1'b0}}, direct_out_b42000001_c1_s46_use_e1_exclude_c1_s46} >> 16);
wire [7:0] direct_out_b42000001_c1_s67_use_e1_exclude_c1_s67 = ({{1{1'b0}}, direct_out_b42000001_c1_s49_use_e1_exclude_c1_s49} >> 16);
wire [31:0] direct_out_b42000001_c1_s68_use_e1_exclude_c1_s68;
wire [23:0] direct_out_b42000001_c1_s69_use_e1_exclude_c1_s69;
wire [23:0] direct_out_b42000001_c1_s70_use_e1_exclude_c1_s70;
wire [23:0] direct_out_b42000001_c1_s71_use_e1_exclude_c1_s71;
wire [23:0] direct_out_b42000001_c1_s72_use_e1_exclude_c1_s72;
wire [23:0] direct_out_b42000001_c1_s73_use_e1_exclude_c1_s73;
wire [23:0] direct_out_b42000001_c1_s74_use_e1_exclude_c1_s74;
wire [23:0] direct_out_b42000001_c1_s75_use_e1_exclude_c1_s75;
wire [31:0] direct_out_b42000001_c1_s76_use_e1_exclude_c1_s76;
wire [31:0] direct_out_b42000001_c1_s77_use_e1_exclude_c1_s77;
wire [31:0] direct_out_b42000001_c1_s78_use_e1_exclude_c1_s78;
wire [31:0] direct_out_b42000001_c1_s79_use_e1_exclude_c1_s79;
wire [31:0] direct_out_b42000001_c1_s80_use_e1_exclude_c1_s80;
wire [31:0] direct_out_b42000001_c1_s81_use_e1_exclude_c1_s81;
wire [23:0] direct_out_b42000001_c1_s82_use_e1_exclude_c1_s82;
wire [31:0] direct_out_b42000001_c1_s83_use_e1_exclude_c1_s83;
wire [31:0] direct_out_b42000001_c1_s84_use_e1_exclude_c1_s84 = ({{8{1'b0}}, direct_out_b42000001_c1_s75_use_e1_exclude_c1_s75} | direct_out_b42000001_c1_s68_use_e1_exclude_c1_s68);
wire [31:0] direct_out_b42000001_c1_s85_use_e1_exclude_c1_s85 = (direct_out_b42000001_c1_s76_use_e1_exclude_c1_s76 | {{8{1'b0}}, direct_out_b42000001_c1_s69_use_e1_exclude_c1_s69});
wire [31:0] direct_out_b42000001_c1_s86_use_e1_exclude_c1_s86 = (direct_out_b42000001_c1_s77_use_e1_exclude_c1_s77 | {{8{1'b0}}, direct_out_b42000001_c1_s70_use_e1_exclude_c1_s70});
wire [31:0] direct_out_b42000001_c1_s87_use_e1_exclude_c1_s87 = (direct_out_b42000001_c1_s78_use_e1_exclude_c1_s78 | {{8{1'b0}}, direct_out_b42000001_c1_s71_use_e1_exclude_c1_s71});
wire [31:0] direct_out_b42000001_c1_s88_use_e1_exclude_c1_s88 = (direct_out_b42000001_c1_s79_use_e1_exclude_c1_s79 | {{8{1'b0}}, direct_out_b42000001_c1_s72_use_e1_exclude_c1_s72});
wire [31:0] direct_out_b42000001_c1_s89_use_e1_exclude_c1_s89 = (direct_out_b42000001_c1_s80_use_e1_exclude_c1_s80 | {{8{1'b0}}, direct_out_b42000001_c1_s73_use_e1_exclude_c1_s73});
wire [31:0] direct_out_b42000001_c1_s90_use_e1_exclude_c1_s90 = (direct_out_b42000001_c1_s81_use_e1_exclude_c1_s81 | {{8{1'b0}}, direct_out_b42000001_c1_s74_use_e1_exclude_c1_s74});
wire [31:0] direct_out_b42000001_c1_s91_use_e1_exclude_c1_s91 = (direct_out_b42000001_c1_s83_use_e1_exclude_c1_s83 | {{8{1'b0}}, direct_out_b42000001_c1_s82_use_e1_exclude_c1_s82});
wire direct_out_b42000001_c1_s108_use_e1_exclude_c1_s108 = ($unsigned(32'd2) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s109_use_e1_exclude_c1_s109 = ($unsigned(32'd6) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s110_use_e1_exclude_c1_s110 = ($unsigned(32'd10) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s111_use_e1_exclude_c1_s111 = ($unsigned(32'd14) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s112_use_e1_exclude_c1_s112 = ($unsigned(32'd18) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s113_use_e1_exclude_c1_s113 = ($unsigned(32'd22) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s114_use_e1_exclude_c1_s114 = ($unsigned(32'd26) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s115_use_e1_exclude_c1_s115 = ($unsigned(32'd1) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s116_use_e1_exclude_c1_s116 = ($unsigned(32'd3) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s117_use_e1_exclude_c1_s117 = ($unsigned(32'd4) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s118_use_e1_exclude_c1_s118 = ($unsigned(32'd5) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s119_use_e1_exclude_c1_s119 = ($unsigned(32'd7) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s120_use_e1_exclude_c1_s120 = ($unsigned(32'd8) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s121_use_e1_exclude_c1_s121 = ($unsigned(32'd9) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s122_use_e1_exclude_c1_s122 = ($unsigned(32'd11) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s123_use_e1_exclude_c1_s123 = ($unsigned(32'd12) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s124_use_e1_exclude_c1_s124 = ($unsigned(32'd13) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s125_use_e1_exclude_c1_s125 = ($unsigned(32'd15) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s126_use_e1_exclude_c1_s126 = ($unsigned(32'd16) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s127_use_e1_exclude_c1_s127 = ($unsigned(32'd17) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s128_use_e1_exclude_c1_s128 = ($unsigned(32'd19) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s129_use_e1_exclude_c1_s129 = ($unsigned(32'd20) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s130_use_e1_exclude_c1_s130 = ($unsigned(32'd21) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s131_use_e1_exclude_c1_s131 = ($unsigned(32'd23) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s132_use_e1_exclude_c1_s132 = ($unsigned(32'd24) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s133_use_e1_exclude_c1_s133 = ($unsigned(32'd25) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s134_use_e1_exclude_c1_s134 = ($unsigned(32'd27) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s135_use_e1_exclude_c1_s135;
wire direct_out_b42000001_c1_s136_use_e1_exclude_c1_s136;
wire direct_out_b42000001_c1_s137_use_e1_exclude_c1_s137;
wire direct_out_b42000001_c1_s138_use_e1_exclude_c1_s138;
wire direct_out_b42000001_c1_s139_use_e1_exclude_c1_s139;
wire direct_out_b42000001_c1_s140_use_e1_exclude_c1_s140;
wire direct_out_b42000001_c1_s141_use_e1_exclude_c1_s141;
wire direct_out_b42000001_c1_s142_use_e1_exclude_c1_s142 = ($unsigned(32'd30) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s143_use_e1_exclude_c1_s143;
wire direct_out_b42000001_c1_s144_use_e1_exclude_c1_s144;
wire direct_out_b42000001_c1_s145_use_e1_exclude_c1_s145;
wire direct_out_b42000001_c1_s146_use_e1_exclude_c1_s146;
wire direct_out_b42000001_c1_s147_use_e1_exclude_c1_s147;
wire direct_out_b42000001_c1_s148_use_e1_exclude_c1_s148;
wire direct_out_b42000001_c1_s149_use_e1_exclude_c1_s149;
wire direct_out_b42000001_c1_s150_use_e1_exclude_c1_s150;
wire direct_out_b42000001_c1_s151_use_e1_exclude_c1_s151;
wire direct_out_b42000001_c1_s152_use_e1_exclude_c1_s152;
wire direct_out_b42000001_c1_s153_use_e1_exclude_c1_s153;
wire direct_out_b42000001_c1_s154_use_e1_exclude_c1_s154;
wire direct_out_b42000001_c1_s155_use_e1_exclude_c1_s155;
wire direct_out_b42000001_c1_s156_use_e1_exclude_c1_s156;
wire direct_out_b42000001_c1_s157_use_e1_exclude_c1_s157;
wire direct_out_b42000001_c1_s158_use_e1_exclude_c1_s158;
wire direct_out_b42000001_c1_s159_use_e1_exclude_c1_s159;
wire direct_out_b42000001_c1_s160_use_e1_exclude_c1_s160;
wire direct_out_b42000001_c1_s161_use_e1_exclude_c1_s161;
wire direct_out_b42000001_c1_s162_use_e1_exclude_c1_s162;
wire direct_out_b42000001_c1_s163_use_e1_exclude_c1_s163 = ($unsigned(32'd28) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s164_use_e1_exclude_c1_s164 = ($unsigned(32'd29) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire [31:0] direct_out_b42000001_c1_s165_use_e1_exclude_c1_s165;
wire [31:0] direct_out_b42000001_c1_s166_use_e1_exclude_c1_s166;
wire [31:0] direct_out_b42000001_c1_s167_use_e1_exclude_c1_s167;
wire [31:0] direct_out_b42000001_c1_s168_use_e1_exclude_c1_s168;
wire [31:0] direct_out_b42000001_c1_s169_use_e1_exclude_c1_s169;
wire [31:0] direct_out_b42000001_c1_s170_use_e1_exclude_c1_s170;
wire [31:0] direct_out_b42000001_c1_s171_use_e1_exclude_c1_s171;
wire direct_out_b42000001_c1_s172_use_e1_exclude_c1_s172;
wire [15:0] direct_out_b42000001_c1_s173_use_e1_exclude_c1_s173 = (direct_out_b42000001_c1_s143_use_e1_exclude_c1_s143 ? 16'd65280 : 16'd0);
wire [23:0] direct_out_b42000001_c1_s174_use_e1_exclude_c1_s174 = (direct_out_b42000001_c1_s135_use_e1_exclude_c1_s135 ? 24'd16711680 : 24'd0);
wire [24:0] direct_out_b42000001_c1_s175_use_e1_exclude_c1_s175 = (direct_out_b42000001_c1_s144_use_e1_exclude_c1_s144 ? 25'd16777216 : 25'd0);
wire [24:0] direct_out_b42000001_c1_s176_use_e1_exclude_c1_s176 = ({{1{1'b0}}, direct_out_b42000001_c1_s174_use_e1_exclude_c1_s174} | direct_out_b42000001_c1_s175_use_e1_exclude_c1_s175);
wire [15:0] direct_out_b42000001_c1_s177_use_e1_exclude_c1_s177;
wire [24:0] direct_out_b42000001_c1_s178_use_e1_exclude_c1_s178 = ({{9{1'b0}}, direct_out_b42000001_c1_s177_use_e1_exclude_c1_s177} | direct_out_b42000001_c1_s176_use_e1_exclude_c1_s176);
wire [7:0] direct_out_b42000001_c1_s179_use_e1_exclude_c1_s179 = (direct_out_b42000001_c1_s145_use_e1_exclude_c1_s145 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s180_use_e1_exclude_c1_s180 = (direct_out_b42000001_c1_s146_use_e1_exclude_c1_s146 ? 16'd65280 : 16'd0);
wire [15:0] direct_out_b42000001_c1_s181_use_e1_exclude_c1_s181 = (direct_out_b42000001_c1_s180_use_e1_exclude_c1_s180 | {{8{1'b0}}, direct_out_b42000001_c1_s179_use_e1_exclude_c1_s179});
wire [23:0] direct_out_b42000001_c1_s182_use_e1_exclude_c1_s182 = (direct_out_b42000001_c1_s136_use_e1_exclude_c1_s136 ? 24'd16711680 : 24'd0);
wire [24:0] direct_out_b42000001_c1_s183_use_e1_exclude_c1_s183 = (direct_out_b42000001_c1_s147_use_e1_exclude_c1_s147 ? 25'd16777216 : 25'd0);
wire [24:0] direct_out_b42000001_c1_s184_use_e1_exclude_c1_s184 = ({{1{1'b0}}, direct_out_b42000001_c1_s182_use_e1_exclude_c1_s182} | direct_out_b42000001_c1_s183_use_e1_exclude_c1_s183);
wire [24:0] direct_out_b42000001_c1_s185_use_e1_exclude_c1_s185 = ({{9{1'b0}}, direct_out_b42000001_c1_s181_use_e1_exclude_c1_s181} | direct_out_b42000001_c1_s184_use_e1_exclude_c1_s184);
wire [7:0] direct_out_b42000001_c1_s186_use_e1_exclude_c1_s186 = (direct_out_b42000001_c1_s148_use_e1_exclude_c1_s148 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s187_use_e1_exclude_c1_s187 = (direct_out_b42000001_c1_s149_use_e1_exclude_c1_s149 ? 16'd65280 : 16'd0);
wire [15:0] direct_out_b42000001_c1_s188_use_e1_exclude_c1_s188 = (direct_out_b42000001_c1_s187_use_e1_exclude_c1_s187 | {{8{1'b0}}, direct_out_b42000001_c1_s186_use_e1_exclude_c1_s186});
wire [23:0] direct_out_b42000001_c1_s189_use_e1_exclude_c1_s189 = (direct_out_b42000001_c1_s137_use_e1_exclude_c1_s137 ? 24'd16711680 : 24'd0);
wire [24:0] direct_out_b42000001_c1_s190_use_e1_exclude_c1_s190 = (direct_out_b42000001_c1_s150_use_e1_exclude_c1_s150 ? 25'd16777216 : 25'd0);
wire [24:0] direct_out_b42000001_c1_s191_use_e1_exclude_c1_s191 = ({{1{1'b0}}, direct_out_b42000001_c1_s189_use_e1_exclude_c1_s189} | direct_out_b42000001_c1_s190_use_e1_exclude_c1_s190);
wire [24:0] direct_out_b42000001_c1_s192_use_e1_exclude_c1_s192 = ({{9{1'b0}}, direct_out_b42000001_c1_s188_use_e1_exclude_c1_s188} | direct_out_b42000001_c1_s191_use_e1_exclude_c1_s191);
wire [7:0] direct_out_b42000001_c1_s193_use_e1_exclude_c1_s193 = (direct_out_b42000001_c1_s151_use_e1_exclude_c1_s151 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s194_use_e1_exclude_c1_s194 = (direct_out_b42000001_c1_s152_use_e1_exclude_c1_s152 ? 16'd65280 : 16'd0);
wire [15:0] direct_out_b42000001_c1_s195_use_e1_exclude_c1_s195 = (direct_out_b42000001_c1_s194_use_e1_exclude_c1_s194 | {{8{1'b0}}, direct_out_b42000001_c1_s193_use_e1_exclude_c1_s193});
wire [23:0] direct_out_b42000001_c1_s196_use_e1_exclude_c1_s196 = (direct_out_b42000001_c1_s138_use_e1_exclude_c1_s138 ? 24'd16711680 : 24'd0);
wire [24:0] direct_out_b42000001_c1_s197_use_e1_exclude_c1_s197 = (direct_out_b42000001_c1_s153_use_e1_exclude_c1_s153 ? 25'd16777216 : 25'd0);
wire [24:0] direct_out_b42000001_c1_s198_use_e1_exclude_c1_s198 = ({{1{1'b0}}, direct_out_b42000001_c1_s196_use_e1_exclude_c1_s196} | direct_out_b42000001_c1_s197_use_e1_exclude_c1_s197);
wire [24:0] direct_out_b42000001_c1_s199_use_e1_exclude_c1_s199 = ({{9{1'b0}}, direct_out_b42000001_c1_s195_use_e1_exclude_c1_s195} | direct_out_b42000001_c1_s198_use_e1_exclude_c1_s198);
wire [7:0] direct_out_b42000001_c1_s200_use_e1_exclude_c1_s200 = (direct_out_b42000001_c1_s154_use_e1_exclude_c1_s154 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s201_use_e1_exclude_c1_s201 = (direct_out_b42000001_c1_s155_use_e1_exclude_c1_s155 ? 16'd65280 : 16'd0);
wire [15:0] direct_out_b42000001_c1_s202_use_e1_exclude_c1_s202 = (direct_out_b42000001_c1_s201_use_e1_exclude_c1_s201 | {{8{1'b0}}, direct_out_b42000001_c1_s200_use_e1_exclude_c1_s200});
wire [23:0] direct_out_b42000001_c1_s203_use_e1_exclude_c1_s203 = (direct_out_b42000001_c1_s139_use_e1_exclude_c1_s139 ? 24'd16711680 : 24'd0);
wire [24:0] direct_out_b42000001_c1_s204_use_e1_exclude_c1_s204 = (direct_out_b42000001_c1_s156_use_e1_exclude_c1_s156 ? 25'd16777216 : 25'd0);
wire [24:0] direct_out_b42000001_c1_s205_use_e1_exclude_c1_s205 = ({{1{1'b0}}, direct_out_b42000001_c1_s203_use_e1_exclude_c1_s203} | direct_out_b42000001_c1_s204_use_e1_exclude_c1_s204);
wire [24:0] direct_out_b42000001_c1_s206_use_e1_exclude_c1_s206 = ({{9{1'b0}}, direct_out_b42000001_c1_s202_use_e1_exclude_c1_s202} | direct_out_b42000001_c1_s205_use_e1_exclude_c1_s205);
wire [7:0] direct_out_b42000001_c1_s207_use_e1_exclude_c1_s207 = (direct_out_b42000001_c1_s157_use_e1_exclude_c1_s157 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s208_use_e1_exclude_c1_s208 = (direct_out_b42000001_c1_s158_use_e1_exclude_c1_s158 ? 16'd65280 : 16'd0);
wire [15:0] direct_out_b42000001_c1_s209_use_e1_exclude_c1_s209 = (direct_out_b42000001_c1_s208_use_e1_exclude_c1_s208 | {{8{1'b0}}, direct_out_b42000001_c1_s207_use_e1_exclude_c1_s207});
wire [23:0] direct_out_b42000001_c1_s210_use_e1_exclude_c1_s210 = (direct_out_b42000001_c1_s140_use_e1_exclude_c1_s140 ? 24'd16711680 : 24'd0);
wire [24:0] direct_out_b42000001_c1_s211_use_e1_exclude_c1_s211 = (direct_out_b42000001_c1_s159_use_e1_exclude_c1_s159 ? 25'd16777216 : 25'd0);
wire [24:0] direct_out_b42000001_c1_s212_use_e1_exclude_c1_s212 = ({{1{1'b0}}, direct_out_b42000001_c1_s210_use_e1_exclude_c1_s210} | direct_out_b42000001_c1_s211_use_e1_exclude_c1_s211);
wire [24:0] direct_out_b42000001_c1_s213_use_e1_exclude_c1_s213 = ({{9{1'b0}}, direct_out_b42000001_c1_s209_use_e1_exclude_c1_s209} | direct_out_b42000001_c1_s212_use_e1_exclude_c1_s212);
wire [7:0] direct_out_b42000001_c1_s214_use_e1_exclude_c1_s214 = (direct_out_b42000001_c1_s160_use_e1_exclude_c1_s160 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s215_use_e1_exclude_c1_s215 = (direct_out_b42000001_c1_s161_use_e1_exclude_c1_s161 ? 16'd65280 : 16'd0);
wire [15:0] direct_out_b42000001_c1_s216_use_e1_exclude_c1_s216 = (direct_out_b42000001_c1_s215_use_e1_exclude_c1_s215 | {{8{1'b0}}, direct_out_b42000001_c1_s214_use_e1_exclude_c1_s214});
wire [23:0] direct_out_b42000001_c1_s217_use_e1_exclude_c1_s217 = (direct_out_b42000001_c1_s141_use_e1_exclude_c1_s141 ? 24'd16711680 : 24'd0);
wire [24:0] direct_out_b42000001_c1_s218_use_e1_exclude_c1_s218 = (direct_out_b42000001_c1_s162_use_e1_exclude_c1_s162 ? 25'd16777216 : 25'd0);
wire [24:0] direct_out_b42000001_c1_s219_use_e1_exclude_c1_s219 = ({{1{1'b0}}, direct_out_b42000001_c1_s217_use_e1_exclude_c1_s217} | direct_out_b42000001_c1_s218_use_e1_exclude_c1_s218);
wire [24:0] direct_out_b42000001_c1_s220_use_e1_exclude_c1_s220 = ({{9{1'b0}}, direct_out_b42000001_c1_s216_use_e1_exclude_c1_s216} | direct_out_b42000001_c1_s219_use_e1_exclude_c1_s219);
wire direct_out_b42000001_c1_s221_use_e1_exclude_c1_s221;
wire direct_out_b42000001_c1_s222_use_e1_exclude_c1_s222;
wire [31:0] direct_out_b42000001_c1_s224_use_e1_exclude_c1_s224;
wire [31:0] direct_out_b42000001_c1_s225_use_e1_exclude_c1_s225 = (direct_out_b42000001_c1_s165_use_e1_exclude_c1_s165 & {{7{(($signed(direct_out_b42000001_c1_s178_use_e1_exclude_c1_s178) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s178_use_e1_exclude_c1_s178});
wire [31:0] direct_out_b42000001_c1_s226_use_e1_exclude_c1_s226 = (direct_out_b42000001_c1_s166_use_e1_exclude_c1_s166 & {{7{(($signed(direct_out_b42000001_c1_s185_use_e1_exclude_c1_s185) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s185_use_e1_exclude_c1_s185});
wire [31:0] direct_out_b42000001_c1_s227_use_e1_exclude_c1_s227 = (direct_out_b42000001_c1_s167_use_e1_exclude_c1_s167 & {{7{(($signed(direct_out_b42000001_c1_s192_use_e1_exclude_c1_s192) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s192_use_e1_exclude_c1_s192});
wire [31:0] direct_out_b42000001_c1_s228_use_e1_exclude_c1_s228 = (direct_out_b42000001_c1_s168_use_e1_exclude_c1_s168 & {{7{(($signed(direct_out_b42000001_c1_s199_use_e1_exclude_c1_s199) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s199_use_e1_exclude_c1_s199});
wire [31:0] direct_out_b42000001_c1_s229_use_e1_exclude_c1_s229 = (direct_out_b42000001_c1_s169_use_e1_exclude_c1_s169 & {{7{(($signed(direct_out_b42000001_c1_s206_use_e1_exclude_c1_s206) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s206_use_e1_exclude_c1_s206});
wire [31:0] direct_out_b42000001_c1_s230_use_e1_exclude_c1_s230 = (direct_out_b42000001_c1_s170_use_e1_exclude_c1_s170 & {{7{(($signed(direct_out_b42000001_c1_s213_use_e1_exclude_c1_s213) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s213_use_e1_exclude_c1_s213});
wire [31:0] direct_out_b42000001_c1_s231_use_e1_exclude_c1_s231 = (direct_out_b42000001_c1_s171_use_e1_exclude_c1_s171 & {{7{(($signed(direct_out_b42000001_c1_s220_use_e1_exclude_c1_s220) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s220_use_e1_exclude_c1_s220});
wire direct_out_b42000001_c1_s232_use_e1_exclude_c1_s232;
wire [7:0] direct_out_b42000001_c1_s233_use_e1_exclude_c1_s233 = (direct_out_b42000001_c1_s221_use_e1_exclude_c1_s221 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s234_use_e1_exclude_c1_s234 = (direct_out_b42000001_c1_s222_use_e1_exclude_c1_s222 ? 16'd65280 : 16'd0);
wire [23:0] direct_out_b42000001_c1_s235_use_e1_exclude_c1_s235 = (direct_out_b42000001_c1_s172_use_e1_exclude_c1_s172 ? 24'd16711680 : 24'd0);
wire [23:0] direct_out_b42000001_c1_s236_use_e1_exclude_c1_s236 = ({{8{1'b0}}, direct_out_b42000001_c1_s234_use_e1_exclude_c1_s234} | direct_out_b42000001_c1_s235_use_e1_exclude_c1_s235);
wire [31:0] direct_out_b42000001_c1_s237_use_e1_exclude_c1_s237 = ({{8{1'b0}}, direct_out_b42000001_c1_s236_use_e1_exclude_c1_s236} | {{24{1'b0}}, direct_out_b42000001_c1_s233_use_e1_exclude_c1_s233});
wire [31:0] direct_out_b42000001_c1_s238_use_e1_exclude_c1_s238;
wire [31:0] direct_out_b42000001_c1_s239_use_e1_exclude_c1_s239;
wire [31:0] direct_out_b42000001_c1_s240_use_e1_exclude_c1_s240;
wire [31:0] direct_out_b42000001_c1_s241_use_e1_exclude_c1_s241;
wire [31:0] direct_out_b42000001_c1_s242_use_e1_exclude_c1_s242;
wire [31:0] direct_out_b42000001_c1_s243_use_e1_exclude_c1_s243;
wire [31:0] direct_out_b42000001_c1_s244_use_e1_exclude_c1_s244;
wire [24:0] direct_out_b42000001_c1_s245_use_e1_exclude_c1_s245 = ({{1{(($signed(direct_out_b42000001_c1_s237_use_e1_exclude_c1_s237[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s237_use_e1_exclude_c1_s237[23:0]} | 25'd16777216);
wire [31:0] direct_out_b42000001_c1_s246_use_e1_exclude_c1_s246 = (direct_out_b42000001_c1_s224_use_e1_exclude_c1_s224 & {{7{(($signed(direct_out_b42000001_c1_s245_use_e1_exclude_c1_s245) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s245_use_e1_exclude_c1_s245});
wire direct_out_b42000001_c1_s247_use_e1_exclude_c1_s247 = (!(|direct_out_b42000001_c1_s4_use_e1_exclude_c1_s4));
wire direct_out_b42000001_c1_s249_use_e1_exclude_c1_s249 = (direct_out_b42000001_c1_s232_use_e1_exclude_c1_s232 & direct_out_b42000001_c1_s247_use_e1_exclude_c1_s247);
wire [31:0] direct_out_b42000001_c1_s251_use_e1_exclude_c1_s251;
wire direct_out_b42000001_c1_s252_use_e1_exclude_c1_s252 = ($unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0) < $unsigned(32'd32));
wire direct_out_b42000001_c1_s253_use_e1_exclude_c1_s253 = (direct_out_b42000001_c1_s3_use_e1_exclude_c1_s3 & direct_out_b42000001_c1_s252_use_e1_exclude_c1_s252);
wire [31:0] direct_out_b42000001_c1_s254_use_e1_exclude_c1_s254 = (direct_out_b42000001_c1_s253_use_e1_exclude_c1_s253 ? direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0 : direct_out_b42000001_c1_s4_use_e1_exclude_c1_s4);
wire direct_out_b42000001_c1_s255_use_e1_exclude_c1_s255 = (|direct_out_b42000001_c1_s254_use_e1_exclude_c1_s254);
wire direct_out_b42000001_c1_s256_use_e1_exclude_c1_s256 = ($unsigned(32'd58) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s257_use_e1_exclude_c1_s257 = ($unsigned(32'd54) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s258_use_e1_exclude_c1_s258 = ($unsigned(32'd50) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s259_use_e1_exclude_c1_s259 = ($unsigned(32'd46) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s260_use_e1_exclude_c1_s260 = ($unsigned(32'd42) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s261_use_e1_exclude_c1_s261 = ($unsigned(32'd38) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s262_use_e1_exclude_c1_s262 = ($unsigned(32'd34) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s263_use_e1_exclude_c1_s263 = ($unsigned(32'd59) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s264_use_e1_exclude_c1_s264 = ($unsigned(32'd57) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s265_use_e1_exclude_c1_s265 = ($unsigned(32'd56) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s266_use_e1_exclude_c1_s266 = ($unsigned(32'd55) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s267_use_e1_exclude_c1_s267 = ($unsigned(32'd53) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s268_use_e1_exclude_c1_s268 = ($unsigned(32'd52) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s269_use_e1_exclude_c1_s269 = ($unsigned(32'd51) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s270_use_e1_exclude_c1_s270 = ($unsigned(32'd49) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s271_use_e1_exclude_c1_s271 = ($unsigned(32'd48) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s272_use_e1_exclude_c1_s272 = ($unsigned(32'd47) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s273_use_e1_exclude_c1_s273 = ($unsigned(32'd45) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s274_use_e1_exclude_c1_s274 = ($unsigned(32'd44) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s275_use_e1_exclude_c1_s275 = ($unsigned(32'd43) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s276_use_e1_exclude_c1_s276 = ($unsigned(32'd41) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s277_use_e1_exclude_c1_s277 = ($unsigned(32'd40) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s278_use_e1_exclude_c1_s278 = ($unsigned(32'd39) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s279_use_e1_exclude_c1_s279 = ($unsigned(32'd37) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s280_use_e1_exclude_c1_s280 = ($unsigned(32'd36) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s281_use_e1_exclude_c1_s281 = ($unsigned(32'd35) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s282_use_e1_exclude_c1_s282 = ($unsigned(32'd33) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s283_use_e1_exclude_c1_s283 = ($unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0) == $unsigned(32'd32));
wire direct_out_b42000001_c1_s284_use_e1_exclude_c1_s284 = ($unsigned(32'd62) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire [24:0] direct_out_b42000001_c1_s285_use_e1_exclude_c1_s285 = (direct_out_b42000001_c1_s223_use_e1_exclude_c1_s223 ? 25'd16777216 : 25'd0);
wire [24:0] direct_out_b42000001_c1_s286_use_e1_exclude_c1_s286 = (direct_out_b42000001_c1_s237_use_e1_exclude_c1_s237[24:0] | direct_out_b42000001_c1_s285_use_e1_exclude_c1_s285);
wire direct_out_b42000001_c1_s287_use_e1_exclude_c1_s287 = ($unsigned(32'd61) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b42000001_c1_s288_use_e1_exclude_c1_s288 = ($unsigned(32'd60) < $unsigned(direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0));
wire [24:0] direct_out_b42000001_c1_s289_use_e1_exclude_c1_s289 = (direct_out_b42000001_c1_s263_use_e1_exclude_c1_s263 ? 25'd16777216 : 25'd0);
wire [23:0] direct_out_b42000001_c1_s290_use_e1_exclude_c1_s290 = (direct_out_b42000001_c1_s256_use_e1_exclude_c1_s256 ? 24'd16711680 : 24'd0);
wire [15:0] direct_out_b42000001_c1_s291_use_e1_exclude_c1_s291 = (direct_out_b42000001_c1_s264_use_e1_exclude_c1_s264 ? 16'd65280 : 16'd0);
wire [7:0] direct_out_b42000001_c1_s292_use_e1_exclude_c1_s292 = (direct_out_b42000001_c1_s265_use_e1_exclude_c1_s265 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s293_use_e1_exclude_c1_s293 = (direct_out_b42000001_c1_s291_use_e1_exclude_c1_s291 | {{8{1'b0}}, direct_out_b42000001_c1_s292_use_e1_exclude_c1_s292});
wire [24:0] direct_out_b42000001_c1_s294_use_e1_exclude_c1_s294 = ({{1{1'b0}}, direct_out_b42000001_c1_s290_use_e1_exclude_c1_s290} | direct_out_b42000001_c1_s289_use_e1_exclude_c1_s289);
wire [24:0] direct_out_b42000001_c1_s295_use_e1_exclude_c1_s295 = ({{9{1'b0}}, direct_out_b42000001_c1_s293_use_e1_exclude_c1_s293} | direct_out_b42000001_c1_s294_use_e1_exclude_c1_s294);
wire [24:0] direct_out_b42000001_c1_s296_use_e1_exclude_c1_s296 = (direct_out_b42000001_c1_s266_use_e1_exclude_c1_s266 ? 25'd16777216 : 25'd0);
wire [23:0] direct_out_b42000001_c1_s297_use_e1_exclude_c1_s297 = (direct_out_b42000001_c1_s257_use_e1_exclude_c1_s257 ? 24'd16711680 : 24'd0);
wire [15:0] direct_out_b42000001_c1_s298_use_e1_exclude_c1_s298 = (direct_out_b42000001_c1_s267_use_e1_exclude_c1_s267 ? 16'd65280 : 16'd0);
wire [7:0] direct_out_b42000001_c1_s299_use_e1_exclude_c1_s299 = (direct_out_b42000001_c1_s268_use_e1_exclude_c1_s268 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s300_use_e1_exclude_c1_s300 = (direct_out_b42000001_c1_s298_use_e1_exclude_c1_s298 | {{8{1'b0}}, direct_out_b42000001_c1_s299_use_e1_exclude_c1_s299});
wire [24:0] direct_out_b42000001_c1_s301_use_e1_exclude_c1_s301 = ({{1{1'b0}}, direct_out_b42000001_c1_s297_use_e1_exclude_c1_s297} | direct_out_b42000001_c1_s296_use_e1_exclude_c1_s296);
wire [24:0] direct_out_b42000001_c1_s302_use_e1_exclude_c1_s302 = ({{9{1'b0}}, direct_out_b42000001_c1_s300_use_e1_exclude_c1_s300} | direct_out_b42000001_c1_s301_use_e1_exclude_c1_s301);
wire [24:0] direct_out_b42000001_c1_s303_use_e1_exclude_c1_s303 = (direct_out_b42000001_c1_s269_use_e1_exclude_c1_s269 ? 25'd16777216 : 25'd0);
wire [23:0] direct_out_b42000001_c1_s304_use_e1_exclude_c1_s304 = (direct_out_b42000001_c1_s258_use_e1_exclude_c1_s258 ? 24'd16711680 : 24'd0);
wire [15:0] direct_out_b42000001_c1_s305_use_e1_exclude_c1_s305 = (direct_out_b42000001_c1_s270_use_e1_exclude_c1_s270 ? 16'd65280 : 16'd0);
wire [7:0] direct_out_b42000001_c1_s306_use_e1_exclude_c1_s306 = (direct_out_b42000001_c1_s271_use_e1_exclude_c1_s271 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s307_use_e1_exclude_c1_s307 = (direct_out_b42000001_c1_s305_use_e1_exclude_c1_s305 | {{8{1'b0}}, direct_out_b42000001_c1_s306_use_e1_exclude_c1_s306});
wire [24:0] direct_out_b42000001_c1_s308_use_e1_exclude_c1_s308 = ({{1{1'b0}}, direct_out_b42000001_c1_s304_use_e1_exclude_c1_s304} | direct_out_b42000001_c1_s303_use_e1_exclude_c1_s303);
wire [24:0] direct_out_b42000001_c1_s309_use_e1_exclude_c1_s309 = ({{9{1'b0}}, direct_out_b42000001_c1_s307_use_e1_exclude_c1_s307} | direct_out_b42000001_c1_s308_use_e1_exclude_c1_s308);
wire [24:0] direct_out_b42000001_c1_s310_use_e1_exclude_c1_s310 = (direct_out_b42000001_c1_s272_use_e1_exclude_c1_s272 ? 25'd16777216 : 25'd0);
wire [23:0] direct_out_b42000001_c1_s311_use_e1_exclude_c1_s311 = (direct_out_b42000001_c1_s259_use_e1_exclude_c1_s259 ? 24'd16711680 : 24'd0);
wire [15:0] direct_out_b42000001_c1_s312_use_e1_exclude_c1_s312 = (direct_out_b42000001_c1_s273_use_e1_exclude_c1_s273 ? 16'd65280 : 16'd0);
wire [7:0] direct_out_b42000001_c1_s313_use_e1_exclude_c1_s313 = (direct_out_b42000001_c1_s274_use_e1_exclude_c1_s274 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s314_use_e1_exclude_c1_s314 = (direct_out_b42000001_c1_s312_use_e1_exclude_c1_s312 | {{8{1'b0}}, direct_out_b42000001_c1_s313_use_e1_exclude_c1_s313});
wire [24:0] direct_out_b42000001_c1_s315_use_e1_exclude_c1_s315 = ({{1{1'b0}}, direct_out_b42000001_c1_s311_use_e1_exclude_c1_s311} | direct_out_b42000001_c1_s310_use_e1_exclude_c1_s310);
wire [24:0] direct_out_b42000001_c1_s316_use_e1_exclude_c1_s316 = ({{9{1'b0}}, direct_out_b42000001_c1_s314_use_e1_exclude_c1_s314} | direct_out_b42000001_c1_s315_use_e1_exclude_c1_s315);
wire [24:0] direct_out_b42000001_c1_s317_use_e1_exclude_c1_s317 = (direct_out_b42000001_c1_s275_use_e1_exclude_c1_s275 ? 25'd16777216 : 25'd0);
wire [23:0] direct_out_b42000001_c1_s318_use_e1_exclude_c1_s318 = (direct_out_b42000001_c1_s260_use_e1_exclude_c1_s260 ? 24'd16711680 : 24'd0);
wire [15:0] direct_out_b42000001_c1_s319_use_e1_exclude_c1_s319 = (direct_out_b42000001_c1_s276_use_e1_exclude_c1_s276 ? 16'd65280 : 16'd0);
wire [7:0] direct_out_b42000001_c1_s320_use_e1_exclude_c1_s320 = (direct_out_b42000001_c1_s277_use_e1_exclude_c1_s277 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s321_use_e1_exclude_c1_s321 = (direct_out_b42000001_c1_s319_use_e1_exclude_c1_s319 | {{8{1'b0}}, direct_out_b42000001_c1_s320_use_e1_exclude_c1_s320});
wire [24:0] direct_out_b42000001_c1_s322_use_e1_exclude_c1_s322 = ({{1{1'b0}}, direct_out_b42000001_c1_s318_use_e1_exclude_c1_s318} | direct_out_b42000001_c1_s317_use_e1_exclude_c1_s317);
wire [24:0] direct_out_b42000001_c1_s323_use_e1_exclude_c1_s323 = ({{9{1'b0}}, direct_out_b42000001_c1_s321_use_e1_exclude_c1_s321} | direct_out_b42000001_c1_s322_use_e1_exclude_c1_s322);
wire [24:0] direct_out_b42000001_c1_s324_use_e1_exclude_c1_s324 = (direct_out_b42000001_c1_s278_use_e1_exclude_c1_s278 ? 25'd16777216 : 25'd0);
wire [23:0] direct_out_b42000001_c1_s325_use_e1_exclude_c1_s325 = (direct_out_b42000001_c1_s261_use_e1_exclude_c1_s261 ? 24'd16711680 : 24'd0);
wire [15:0] direct_out_b42000001_c1_s326_use_e1_exclude_c1_s326 = (direct_out_b42000001_c1_s279_use_e1_exclude_c1_s279 ? 16'd65280 : 16'd0);
wire [7:0] direct_out_b42000001_c1_s327_use_e1_exclude_c1_s327 = (direct_out_b42000001_c1_s280_use_e1_exclude_c1_s280 ? 8'd255 : 8'd0);
wire [15:0] direct_out_b42000001_c1_s328_use_e1_exclude_c1_s328 = (direct_out_b42000001_c1_s326_use_e1_exclude_c1_s326 | {{8{1'b0}}, direct_out_b42000001_c1_s327_use_e1_exclude_c1_s327});
wire [24:0] direct_out_b42000001_c1_s329_use_e1_exclude_c1_s329 = ({{1{1'b0}}, direct_out_b42000001_c1_s325_use_e1_exclude_c1_s325} | direct_out_b42000001_c1_s324_use_e1_exclude_c1_s324);
wire [24:0] direct_out_b42000001_c1_s330_use_e1_exclude_c1_s330 = ({{9{1'b0}}, direct_out_b42000001_c1_s328_use_e1_exclude_c1_s328} | direct_out_b42000001_c1_s329_use_e1_exclude_c1_s329);
wire [24:0] direct_out_b42000001_c1_s331_use_e1_exclude_c1_s331 = (direct_out_b42000001_c1_s281_use_e1_exclude_c1_s281 ? 25'd16777216 : 25'd0);
wire [23:0] direct_out_b42000001_c1_s332_use_e1_exclude_c1_s332 = (direct_out_b42000001_c1_s262_use_e1_exclude_c1_s262 ? 24'd16711680 : 24'd0);
wire [15:0] direct_out_b42000001_c1_s333_use_e1_exclude_c1_s333 = (direct_out_b42000001_c1_s282_use_e1_exclude_c1_s282 ? 16'd65280 : 16'd0);
wire [7:0] direct_out_b42000001_c1_s334_use_e1_exclude_c1_s334 = (direct_out_b42000001_c1_s283_use_e1_exclude_c1_s283 ? 8'd0 : 8'd255);
wire [15:0] direct_out_b42000001_c1_s335_use_e1_exclude_c1_s335 = (direct_out_b42000001_c1_s333_use_e1_exclude_c1_s333 | {{8{1'b0}}, direct_out_b42000001_c1_s334_use_e1_exclude_c1_s334});
wire [24:0] direct_out_b42000001_c1_s336_use_e1_exclude_c1_s336 = ({{1{1'b0}}, direct_out_b42000001_c1_s332_use_e1_exclude_c1_s332} | direct_out_b42000001_c1_s331_use_e1_exclude_c1_s331);
wire [24:0] direct_out_b42000001_c1_s337_use_e1_exclude_c1_s337 = ({{9{1'b0}}, direct_out_b42000001_c1_s335_use_e1_exclude_c1_s335} | direct_out_b42000001_c1_s336_use_e1_exclude_c1_s336);
wire direct_out_b42000001_c1_s338_use_e1_exclude_c1_s338 = (direct_out_b42000001_c1_s232_use_e1_exclude_c1_s232 & direct_out_b42000001_c1_s255_use_e1_exclude_c1_s255);
wire direct_out_b42000001_c1_s339_use_e1_exclude_c1_s339 = (!direct_out_b42000001_c1_s338_use_e1_exclude_c1_s338);
wire [23:0] direct_out_b42000001_c1_s341_use_e1_exclude_c1_s341 = (direct_out_b42000001_c1_s284_use_e1_exclude_c1_s284 ? 24'd16711680 : 24'd0);
wire [15:0] direct_out_b42000001_c1_s342_use_e1_exclude_c1_s342 = (direct_out_b42000001_c1_s287_use_e1_exclude_c1_s287 ? 16'd65280 : 16'd0);
wire [7:0] direct_out_b42000001_c1_s343_use_e1_exclude_c1_s343 = (direct_out_b42000001_c1_s288_use_e1_exclude_c1_s288 ? 8'd255 : 8'd0);
wire [23:0] direct_out_b42000001_c1_s344_use_e1_exclude_c1_s344 = ({{16{1'b0}}, direct_out_b42000001_c1_s343_use_e1_exclude_c1_s343} | direct_out_b42000001_c1_s341_use_e1_exclude_c1_s341);
wire [23:0] direct_out_b42000001_c1_s345_use_e1_exclude_c1_s345 = ({{8{1'b0}}, direct_out_b42000001_c1_s342_use_e1_exclude_c1_s342} | direct_out_b42000001_c1_s344_use_e1_exclude_c1_s344);
wire [31:0] direct_out_b42000001_c1_s347_use_e1_exclude_c1_s347 = (direct_out_b42000001_c1_s224_use_e1_exclude_c1_s224 & {{7{(($signed(direct_out_b42000001_c1_s286_use_e1_exclude_c1_s286) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s286_use_e1_exclude_c1_s286});
wire [31:0] direct_out_b42000001_c1_s348_use_e1_exclude_c1_s348 = (direct_out_b42000001_c1_s171_use_e1_exclude_c1_s171 & {{7{(($signed(direct_out_b42000001_c1_s295_use_e1_exclude_c1_s295) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s295_use_e1_exclude_c1_s295});
wire [31:0] direct_out_b42000001_c1_s349_use_e1_exclude_c1_s349 = (direct_out_b42000001_c1_s170_use_e1_exclude_c1_s170 & {{7{(($signed(direct_out_b42000001_c1_s302_use_e1_exclude_c1_s302) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s302_use_e1_exclude_c1_s302});
wire [31:0] direct_out_b42000001_c1_s350_use_e1_exclude_c1_s350 = (direct_out_b42000001_c1_s169_use_e1_exclude_c1_s169 & {{7{(($signed(direct_out_b42000001_c1_s309_use_e1_exclude_c1_s309) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s309_use_e1_exclude_c1_s309});
wire [31:0] direct_out_b42000001_c1_s351_use_e1_exclude_c1_s351 = (direct_out_b42000001_c1_s168_use_e1_exclude_c1_s168 & {{7{(($signed(direct_out_b42000001_c1_s316_use_e1_exclude_c1_s316) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s316_use_e1_exclude_c1_s316});
wire [31:0] direct_out_b42000001_c1_s352_use_e1_exclude_c1_s352 = (direct_out_b42000001_c1_s167_use_e1_exclude_c1_s167 & {{7{(($signed(direct_out_b42000001_c1_s323_use_e1_exclude_c1_s323) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s323_use_e1_exclude_c1_s323});
wire [31:0] direct_out_b42000001_c1_s353_use_e1_exclude_c1_s353 = (direct_out_b42000001_c1_s166_use_e1_exclude_c1_s166 & {{7{(($signed(direct_out_b42000001_c1_s330_use_e1_exclude_c1_s330) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s330_use_e1_exclude_c1_s330});
wire [31:0] direct_out_b42000001_c1_s354_use_e1_exclude_c1_s354 = (direct_out_b42000001_c1_s165_use_e1_exclude_c1_s165 & {{7{(($signed(direct_out_b42000001_c1_s337_use_e1_exclude_c1_s337) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42000001_c1_s337_use_e1_exclude_c1_s337});
wire [31:0] direct_out_b42000001_c1_s356_use_e1_exclude_c1_s356;
wire [23:0] direct_out_b42000001_c1_s357_use_e1_exclude_c1_s357 = (direct_out_b42000001_c1_s224_use_e1_exclude_c1_s224[23:0] & direct_out_b42000001_c1_s345_use_e1_exclude_c1_s345);
wire direct_out_b42000001_c1_s358_use_e1_exclude_c1_s358 = ($unsigned(direct_out_b42000001_c1_s254_use_e1_exclude_c1_s254) < $unsigned(32'd32));
wire direct_out_b42000001_c1_s359_use_e1_exclude_c1_s359 = (direct_out_b42000001_c1_s3_use_e1_exclude_c1_s3 & direct_out_b42000001_c1_s339_use_e1_exclude_c1_s339);
wire [31:0] direct_out_b42000001_c1_s360_use_e1_exclude_c1_s360;
wire [31:0] direct_out_b42000001_c1_s362_use_e1_exclude_c1_s362;
wire [31:0] direct_out_b42000001_c1_s363_use_e1_exclude_c1_s363;
wire [31:0] direct_out_b42000001_c1_s364_use_e1_exclude_c1_s364;
wire [31:0] direct_out_b42000001_c1_s365_use_e1_exclude_c1_s365;
wire [31:0] direct_out_b42000001_c1_s366_use_e1_exclude_c1_s366;
wire [31:0] direct_out_b42000001_c1_s367_use_e1_exclude_c1_s367;
wire [31:0] direct_out_b42000001_c1_s368_use_e1_exclude_c1_s368;
wire [31:0] direct_out_b42000001_c1_s369_use_e1_exclude_c1_s369;
wire [23:0] direct_out_b42000001_c1_s371_use_e1_exclude_c1_s371;
wire [31:0] direct_out_b42000001_c1_s372_use_e1_exclude_c1_s372;
wire direct_out_b42000001_c1_s373_use_e1_exclude_c1_s373 = (direct_out_b42000001_c1_s370_use_e1_exclude_c1_s370 | direct_out_b42000001_c1_s359_use_e1_exclude_c1_s359);
wire [31:0] direct_out_b42000001_c1_s374_use_e1_exclude_c1_s374 = (direct_out_b42000001_c1_s253_use_e1_exclude_c1_s253 ? direct_out_b42000001_c1_s244_use_e1_exclude_c1_s244 : direct_out_b42000001_c1_s348_use_e1_exclude_c1_s348);
wire [31:0] direct_out_b42000001_c1_s375_use_e1_exclude_c1_s375 = (direct_out_b42000001_c1_s253_use_e1_exclude_c1_s253 ? direct_out_b42000001_c1_s243_use_e1_exclude_c1_s243 : direct_out_b42000001_c1_s349_use_e1_exclude_c1_s349);
wire [31:0] direct_out_b42000001_c1_s376_use_e1_exclude_c1_s376 = (direct_out_b42000001_c1_s253_use_e1_exclude_c1_s253 ? direct_out_b42000001_c1_s242_use_e1_exclude_c1_s242 : direct_out_b42000001_c1_s350_use_e1_exclude_c1_s350);
wire [31:0] direct_out_b42000001_c1_s377_use_e1_exclude_c1_s377 = (direct_out_b42000001_c1_s253_use_e1_exclude_c1_s253 ? direct_out_b42000001_c1_s241_use_e1_exclude_c1_s241 : direct_out_b42000001_c1_s351_use_e1_exclude_c1_s351);
wire [31:0] direct_out_b42000001_c1_s378_use_e1_exclude_c1_s378 = (direct_out_b42000001_c1_s253_use_e1_exclude_c1_s253 ? direct_out_b42000001_c1_s240_use_e1_exclude_c1_s240 : direct_out_b42000001_c1_s352_use_e1_exclude_c1_s352);
wire [31:0] direct_out_b42000001_c1_s379_use_e1_exclude_c1_s379 = (direct_out_b42000001_c1_s253_use_e1_exclude_c1_s253 ? direct_out_b42000001_c1_s239_use_e1_exclude_c1_s239 : direct_out_b42000001_c1_s353_use_e1_exclude_c1_s353);
wire [31:0] direct_out_b42000001_c1_s380_use_e1_exclude_c1_s380 = (direct_out_b42000001_c1_s253_use_e1_exclude_c1_s253 ? direct_out_b42000001_c1_s238_use_e1_exclude_c1_s238 : direct_out_b42000001_c1_s354_use_e1_exclude_c1_s354);
wire [31:0] direct_out_b42000001_c1_s382_use_e1_exclude_c1_s382 = (direct_out_b42000001_c1_s373_use_e1_exclude_c1_s373 ? direct_out_b42000001_c1_s360_use_e1_exclude_c1_s360 : 32'd0);
wire [31:0] direct_out_b42000001_c1_s383_use_e1_exclude_c1_s383 = (direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381 ? direct_out_b42000001_c1_s362_use_e1_exclude_c1_s362 : direct_out_b42000001_c1_s254_use_e1_exclude_c1_s254);
wire [23:0] direct_out_b42000001_c1_s384_use_e1_exclude_c1_s384 = (direct_out_b42000001_c1_s253_use_e1_exclude_c1_s253 ? direct_out_b42000001_c1_s356_use_e1_exclude_c1_s356[23:0] : direct_out_b42000001_c1_s357_use_e1_exclude_c1_s357);
wire [23:0] direct_out_b42000001_c1_s385_use_e1_exclude_c1_s385 = (direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381 ? direct_out_b42000001_c1_s371_use_e1_exclude_c1_s371 : direct_out_b42000001_c1_s384_use_e1_exclude_c1_s384);
wire [31:0] direct_out_b42000001_c1_s386_use_e1_exclude_c1_s386 = (direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381 ? direct_out_b42000001_c1_s363_use_e1_exclude_c1_s363 : direct_out_b42000001_c1_s374_use_e1_exclude_c1_s374);
wire [31:0] direct_out_b42000001_c1_s387_use_e1_exclude_c1_s387 = (direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381 ? direct_out_b42000001_c1_s364_use_e1_exclude_c1_s364 : direct_out_b42000001_c1_s375_use_e1_exclude_c1_s375);
wire [31:0] direct_out_b42000001_c1_s388_use_e1_exclude_c1_s388 = (direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381 ? direct_out_b42000001_c1_s365_use_e1_exclude_c1_s365 : direct_out_b42000001_c1_s376_use_e1_exclude_c1_s376);
wire [31:0] direct_out_b42000001_c1_s389_use_e1_exclude_c1_s389 = (direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381 ? direct_out_b42000001_c1_s366_use_e1_exclude_c1_s366 : direct_out_b42000001_c1_s377_use_e1_exclude_c1_s377);
wire [31:0] direct_out_b42000001_c1_s390_use_e1_exclude_c1_s390 = (direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381 ? direct_out_b42000001_c1_s367_use_e1_exclude_c1_s367 : direct_out_b42000001_c1_s378_use_e1_exclude_c1_s378);
wire [31:0] direct_out_b42000001_c1_s391_use_e1_exclude_c1_s391 = (direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381 ? direct_out_b42000001_c1_s368_use_e1_exclude_c1_s368 : direct_out_b42000001_c1_s379_use_e1_exclude_c1_s379);
wire [31:0] direct_out_b42000001_c1_s392_use_e1_exclude_c1_s392 = (direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381 ? direct_out_b42000001_c1_s369_use_e1_exclude_c1_s369 : direct_out_b42000001_c1_s380_use_e1_exclude_c1_s380);
wire direct_out_b42000001_c1_s393_use_e1_exclude_c1_s393 = (direct_out_b42000001_c1_s338_use_e1_exclude_c1_s338 & direct_out_b42000001_c1_s3_use_e1_exclude_c1_s3);
wire [31:0] direct_out_b42000001_c1_s394_use_e1_exclude_c1_s394 = (direct_out_b42000001_c1_s372_use_e1_exclude_c1_s372 ^ 32'd4294967295);
wire [31:0] direct_out_b42000001_c1_s395_use_e1_exclude_c1_s395 = {{8{1'b0}}, direct_out_b42000001_c1_s384_use_e1_exclude_c1_s384};
wire stream_capture_b1_c0_p0_take_r0;
wire stream_capture_b1_c0_p0_ready_r0 = (stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0);
wire stream_capture_b1_c0_p0_write = ((blk42000001_r0_c0_commit & (!(stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0))) | stream_capture_b1_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b1_c1_p1_ready_r0 = ((!direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381) | stream_pin_endpoint1_available);
wire [31:0] stream_payload_b1_c1_p1_r0_f0;
wire [31:0] stream_payload_b1_c1_p1_r0_f1;
wire [31:0] stream_payload_b1_c1_p1_r0_f2;
wire [31:0] stream_payload_b1_c1_p1_r0_f3;
wire [31:0] stream_payload_b1_c1_p1_r0_f4;
wire [31:0] stream_payload_b1_c1_p1_r0_f5;
wire [31:0] stream_payload_b1_c1_p1_r0_f6;
wire [31:0] stream_payload_b1_c1_p1_r0_f7;
wire stream_offer_b1_c1_p1 = (blk42000001_r0_c1_commit & direct_out_b42000001_c1_s381_use_e1_exclude_c1_s381);
wire stream_capture_b1_c1_p2_ready_r0 = ((!direct_out_b42000001_c1_s248_use_e1_exclude_c1_s248) | stream_pin_endpoint2_available);
wire stream_capture_b1_c2_p2_ready_r0 = ((!blk42000001_stream_request_i431_r0) | stream_pin_endpoint2_available);
wire [31:0] stream_payload_b1_c2_p2_r0_f0;
wire [31:0] stream_payload_b1_c2_p2_r0_f1;
wire [31:0] stream_payload_b1_c2_p2_r0_f2;
wire [31:0] stream_payload_b1_c2_p2_r0_f3;
wire [31:0] stream_payload_b1_c2_p2_r0_f4;
wire [31:0] stream_payload_b1_c2_p2_r0_f5;
wire [31:0] stream_payload_b1_c2_p2_r0_f6;
wire [31:0] stream_payload_b1_c2_p2_r0_f7;
wire [31:0] stream_payload_b1_c2_p2_r0_f8;
wire [31:0] stream_enqueue_p2_field0 = ((blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0) ? stream_payload_b1_c2_p2_r0_f0 : direct_out_b42000001_c1_s238_use_e1_exclude_c1_s238);
wire [31:0] stream_enqueue_p2_field1 = ((blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0) ? stream_payload_b1_c2_p2_r0_f1 : direct_out_b42000001_c1_s239_use_e1_exclude_c1_s239);
wire [31:0] stream_enqueue_p2_field2 = ((blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0) ? stream_payload_b1_c2_p2_r0_f2 : direct_out_b42000001_c1_s240_use_e1_exclude_c1_s240);
wire [31:0] stream_enqueue_p2_field3 = ((blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0) ? stream_payload_b1_c2_p2_r0_f3 : direct_out_b42000001_c1_s241_use_e1_exclude_c1_s241);
wire [31:0] stream_enqueue_p2_field4 = ((blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0) ? stream_payload_b1_c2_p2_r0_f4 : direct_out_b42000001_c1_s242_use_e1_exclude_c1_s242);
wire [31:0] stream_enqueue_p2_field5 = ((blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0) ? stream_payload_b1_c2_p2_r0_f5 : direct_out_b42000001_c1_s243_use_e1_exclude_c1_s243);
wire [31:0] stream_enqueue_p2_field6 = ((blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0) ? stream_payload_b1_c2_p2_r0_f6 : direct_out_b42000001_c1_s244_use_e1_exclude_c1_s244);
wire [31:0] stream_enqueue_p2_field7 = ((blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0) ? stream_payload_b1_c2_p2_r0_f7 : direct_out_b42000001_c1_s251_use_e1_exclude_c1_s251);
wire [31:0] stream_enqueue_p2_field8 = ((blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0) ? stream_payload_b1_c2_p2_r0_f8 : 32'd4294967295);
wire stream_enqueue_p2_field9 = ((blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0) ? 1'd1 : direct_out_b42000001_c1_s249_use_e1_exclude_c1_s249);
wire endpoint2_quota = (blk42000001_r0_c1_active | blk42000001_r0_c2_active);
wire endpoint2_enqueue = ((blk42000001_r0_c1_commit & direct_out_b42000001_c1_s248_use_e1_exclude_c1_s248) | (blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0));
wire capture_b1_c0_s4_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s6_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s8_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s12_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s13_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s14_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s15_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s16_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s17_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s18_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s19_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s20_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s21_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s22_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s23_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s24_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s25_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s26_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s27_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s28_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s29_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s30_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s31_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s32_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s33_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s34_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s35_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s36_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s37_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s38_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s39_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s40_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s41_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s42_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s43_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s45_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s46_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c0_s47_enable_source_issue = blk42000001_commit[0];
wire capture_b1_c1_s374_enable_source_issue = blk42000001_commit[1];
wire capture_b1_c1_s375_enable_source_issue = blk42000001_commit[1];
wire capture_b1_c1_s376_enable_source_issue = blk42000001_commit[1];
wire capture_b1_c1_s377_enable_source_issue = blk42000001_commit[1];
wire capture_b1_c1_s378_enable_source_issue = blk42000001_commit[1];
wire capture_b1_c1_s379_enable_source_issue = blk42000001_commit[1];
wire capture_b1_c1_s380_enable_source_issue = blk42000001_commit[1];
wire capture_b1_c1_s393_enable_source_issue = blk42000001_commit[1];
wire capture_b1_c1_s395_enable_source_issue = blk42000001_commit[1];
wire capture_b1_c1_s396_enable_source_issue = blk42000001_commit[1];
wire [31:0] blk42000001_write_1_0_4131_data = stream_pin_endpoint0_ingress0[31:0];
wire [31:0] blk42000001_write_1_0_4122_data = stream_pin_endpoint0_ingress1[31:0];
wire [31:0] blk42000001_write_1_0_4123_data = stream_pin_endpoint0_ingress2[31:0];
wire [31:0] blk42000001_write_1_0_4124_data = stream_pin_endpoint0_ingress3[31:0];
wire [31:0] blk42000001_write_1_0_4125_data = stream_pin_endpoint0_ingress4[31:0];
wire [31:0] blk42000001_write_1_0_4126_data = stream_pin_endpoint0_ingress5[31:0];
wire [31:0] blk42000001_write_1_0_4127_data = stream_pin_endpoint0_ingress6[31:0];
wire [31:0] blk42000001_write_1_0_4128_data = stream_pin_endpoint0_ingress7[31:0];
wire [31:0] blk42000001_write_1_0_4129_data = stream_pin_endpoint0_ingress8[31:0];
wire [31:0] blk42000001_write_1_0_4130_data = stream_pin_endpoint0_ingress9[31:0];
wire [4:0] fu_c0_int_shift__w32__s32__u5__VLUT72_0_p1_arm0 = direct_out_b42000001_c1_s254_use_e1_exclude_c1_s254[4:0];
wire fu_c0_int_shift__w32__s32__u5__VLUT72_0_ce_drive = (blk42000001_r0_live & blk42000001_r0_c1_commit);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [31:0] arch_r4097;
initial arch_r4097 = 0;
reg [31:0] arch_r4098;
initial arch_r4098 = 0;
reg [23:0] arch_r4099;
initial arch_r4099 = 0;
reg [31:0] arch_r4100;
initial arch_r4100 = 0;
reg [31:0] arch_r4101;
initial arch_r4101 = 0;
reg [31:0] arch_r4102;
initial arch_r4102 = 0;
reg [31:0] arch_r4103;
initial arch_r4103 = 0;
reg [31:0] arch_r4104;
initial arch_r4104 = 0;
reg [31:0] arch_r4105;
initial arch_r4105 = 0;
reg [31:0] arch_r4106;
initial arch_r4106 = 0;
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

// FU c0.int_shift__w32__s32__u5__VLUT72[0]
wire [31:0] fu_c0_int_shift__w32__s32__u5__VLUT72_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(32),
    .SHIFT_W(5),
    .OUT_WIDTH(32),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w32__s32__u5__VLUT72_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w32__s32__u5__VLUT72_0_ce_drive),
    .sel(2'd0),
    .a(32'd4294967295),
    .shamt(fu_c0_int_shift__w32__s32__u5__VLUT72_0_p1_arm0),
    .y(fu_c0_int_shift__w32__s32__u5__VLUT72_0_y)
);

// Producer-qualified local completion-value registers
reg lreg_b42000001_c0_s4_4;
reg lreg_b42000001_c0_s6_6;
reg lreg_b42000001_c0_s8_8;
reg lreg_b42000001_c0_s12_12;
reg lreg_b42000001_c0_s13_13;
reg lreg_b42000001_c0_s14_14;
reg lreg_b42000001_c0_s15_15;
reg lreg_b42000001_c0_s16_16;
reg lreg_b42000001_c0_s17_17;
reg lreg_b42000001_c0_s18_18;
reg lreg_b42000001_c0_s19_19;
reg lreg_b42000001_c0_s20_20;
reg lreg_b42000001_c0_s21_21;
reg lreg_b42000001_c0_s22_22;
reg lreg_b42000001_c0_s23_23;
reg lreg_b42000001_c0_s24_24;
reg lreg_b42000001_c0_s25_25;
reg lreg_b42000001_c0_s26_26;
reg lreg_b42000001_c0_s27_27;
reg lreg_b42000001_c0_s28_28;
reg lreg_b42000001_c0_s29_29;
reg lreg_b42000001_c0_s30_30;
reg lreg_b42000001_c0_s31_31;
reg lreg_b42000001_c0_s32_32;
reg lreg_b42000001_c0_s33_33;
reg lreg_b42000001_c0_s34_34;
reg lreg_b42000001_c0_s35_35;
reg lreg_b42000001_c0_s36_36;
reg lreg_b42000001_c0_s37_37;
reg lreg_b42000001_c0_s38_38;
reg lreg_b42000001_c0_s39_39;
reg lreg_b42000001_c0_s40_40;
reg lreg_b42000001_c0_s41_41;
reg lreg_b42000001_c0_s42_42;
reg lreg_b42000001_c0_s43_43;
reg [7:0] lreg_b42000001_c0_s45_45;
reg lreg_b42000001_c0_s46_46;
reg lreg_b42000001_c0_s47_47;
reg [31:0] lreg_b42000001_c1_s374_374;
reg [31:0] lreg_b42000001_c1_s375_375;
reg [31:0] lreg_b42000001_c1_s376_376;
reg [31:0] lreg_b42000001_c1_s377_377;
reg [31:0] lreg_b42000001_c1_s378_378;
reg [31:0] lreg_b42000001_c1_s379_379;
reg [31:0] lreg_b42000001_c1_s380_380;
reg lreg_b42000001_c1_s393_393;
reg [31:0] lreg_b42000001_c1_s395_395;
reg [31:0] lreg_b42000001_c1_s396_396;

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
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = 1'd0;
assign stream_pin_endpoint1_quota = blk42000001_r0_c1_active;
assign stream_pin_endpoint1_enqueue = stream_offer_b1_c1_p1;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_payload_b1_c1_p1_r0_f0;
assign stream_pin_endpoint1_field1 = stream_payload_b1_c1_p1_r0_f1;
assign stream_pin_endpoint1_field2 = stream_payload_b1_c1_p1_r0_f2;
assign stream_pin_endpoint1_field3 = stream_payload_b1_c1_p1_r0_f3;
assign stream_pin_endpoint1_field4 = stream_payload_b1_c1_p1_r0_f4;
assign stream_pin_endpoint1_field5 = stream_payload_b1_c1_p1_r0_f5;
assign stream_pin_endpoint1_field6 = stream_payload_b1_c1_p1_r0_f6;
assign stream_pin_endpoint1_field7 = stream_payload_b1_c1_p1_r0_f7;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = endpoint2_quota;
assign stream_pin_endpoint2_enqueue = endpoint2_enqueue;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = stream_enqueue_p2_field0;
assign stream_pin_endpoint2_field1 = stream_enqueue_p2_field1;
assign stream_pin_endpoint2_field2 = stream_enqueue_p2_field2;
assign stream_pin_endpoint2_field3 = stream_enqueue_p2_field3;
assign stream_pin_endpoint2_field4 = stream_enqueue_p2_field4;
assign stream_pin_endpoint2_field5 = stream_enqueue_p2_field5;
assign stream_pin_endpoint2_field6 = stream_enqueue_p2_field6;
assign stream_pin_endpoint2_field7 = stream_enqueue_p2_field7;
assign stream_pin_endpoint2_field8 = stream_enqueue_p2_field8;
assign stream_pin_endpoint2_field9 = stream_enqueue_p2_field9;
assign direct_out_b42000001_c1_s346_use_e1_exclude_c1_s346 = ($unsigned(arch_r4131) == $unsigned(32'd2));
assign direct_out_b42000001_c1_s2_use_e1_exclude_c1_s2 = ($unsigned(arch_r4131) == $unsigned(32'd3));
assign direct_out_b42000001_c1_s1_use_e1_exclude_c1_s1 = ($unsigned(arch_r4131) == $unsigned(32'd1));
assign direct_out_b42000001_c1_s0_use_e1_exclude_c1_s0 = (arch_r4122 + arch_r4098);
assign blk42000001_stream_request_i431_r0 = lreg_b42000001_c1_s393_393;
assign blk42000001_r0_c1_ready = (stream_capture_b1_c1_p1_ready_r0 & stream_capture_b1_c1_p2_ready_r0);
assign blk42000001_r0_c0_commit = (blk42000001_r0_c0_active & stream_capture_b1_c0_p0_ready_r0);
assign blk42000001_r0_c2_commit = (blk42000001_r0_c2_active & stream_capture_b1_c2_p2_ready_r0);
wire blk42000001_r0_step = (((blk42000001_r0_live & ((!blk42000001_r0_c0_active) | stream_capture_b1_c0_p0_ready_r0)) & ((!blk42000001_r0_c1_active) | blk42000001_r0_c1_ready)) & ((!blk42000001_r0_c2_active) | stream_capture_b1_c2_p2_ready_r0));
assign direct_out_b42000001_c0_s0_use_e0_exclude_c0_s0 = ({{3{arch_r4098[28]}}, arch_r4098[28:0]} << 3);
assign direct_out_b42000001_c0_s5_use_e0_exclude_c0_s5 = (arch_r4098[2:0] & 3'd4);
wire direct_out_b42000001_c0_s6_use_e0_exclude_c0_s6 = arch_r4098[0];
assign direct_out_b42000001_c0_s9_use_e0_exclude_c0_s9 = (arch_r4098[3:0] & 4'd8);
assign direct_out_b42000001_c0_s10_use_e0_exclude_c0_s10 = (arch_r4098[4:0] & 5'd16);
assign direct_out_b42000001_c0_s11_use_e0_exclude_c0_s11 = (arch_r4098 >> 1);
wire direct_out_b42000001_c0_s15_use_e0_exclude_c0_s15 = ($unsigned(arch_r4098) < $unsigned(32'd3));
wire direct_out_b42000001_c0_s16_use_e0_exclude_c0_s16 = ($unsigned(arch_r4098) < $unsigned(32'd7));
wire direct_out_b42000001_c0_s17_use_e0_exclude_c0_s17 = ($unsigned(arch_r4098) < $unsigned(32'd11));
wire direct_out_b42000001_c0_s18_use_e0_exclude_c0_s18 = ($unsigned(arch_r4098) < $unsigned(32'd15));
wire direct_out_b42000001_c0_s19_use_e0_exclude_c0_s19 = ($unsigned(arch_r4098) < $unsigned(32'd19));
wire direct_out_b42000001_c0_s20_use_e0_exclude_c0_s20 = ($unsigned(arch_r4098) < $unsigned(32'd23));
wire direct_out_b42000001_c0_s21_use_e0_exclude_c0_s21 = ($unsigned(arch_r4098) < $unsigned(32'd27));
wire direct_out_b42000001_c0_s22_use_e0_exclude_c0_s22 = ($unsigned(arch_r4098) < $unsigned(32'd2));
wire direct_out_b42000001_c0_s23_use_e0_exclude_c0_s23 = ($unsigned(arch_r4098) < $unsigned(32'd4));
wire direct_out_b42000001_c0_s24_use_e0_exclude_c0_s24 = ($unsigned(arch_r4098) < $unsigned(32'd5));
wire direct_out_b42000001_c0_s25_use_e0_exclude_c0_s25 = ($unsigned(arch_r4098) < $unsigned(32'd6));
wire direct_out_b42000001_c0_s26_use_e0_exclude_c0_s26 = ($unsigned(arch_r4098) < $unsigned(32'd8));
wire direct_out_b42000001_c0_s27_use_e0_exclude_c0_s27 = ($unsigned(arch_r4098) < $unsigned(32'd9));
wire direct_out_b42000001_c0_s28_use_e0_exclude_c0_s28 = ($unsigned(arch_r4098) < $unsigned(32'd10));
wire direct_out_b42000001_c0_s29_use_e0_exclude_c0_s29 = ($unsigned(arch_r4098) < $unsigned(32'd12));
wire direct_out_b42000001_c0_s30_use_e0_exclude_c0_s30 = ($unsigned(arch_r4098) < $unsigned(32'd13));
wire direct_out_b42000001_c0_s31_use_e0_exclude_c0_s31 = ($unsigned(arch_r4098) < $unsigned(32'd14));
wire direct_out_b42000001_c0_s32_use_e0_exclude_c0_s32 = ($unsigned(arch_r4098) < $unsigned(32'd16));
wire direct_out_b42000001_c0_s33_use_e0_exclude_c0_s33 = ($unsigned(arch_r4098) < $unsigned(32'd17));
wire direct_out_b42000001_c0_s34_use_e0_exclude_c0_s34 = ($unsigned(arch_r4098) < $unsigned(32'd18));
wire direct_out_b42000001_c0_s35_use_e0_exclude_c0_s35 = ($unsigned(arch_r4098) < $unsigned(32'd20));
wire direct_out_b42000001_c0_s36_use_e0_exclude_c0_s36 = ($unsigned(arch_r4098) < $unsigned(32'd21));
wire direct_out_b42000001_c0_s37_use_e0_exclude_c0_s37 = ($unsigned(arch_r4098) < $unsigned(32'd22));
wire direct_out_b42000001_c0_s38_use_e0_exclude_c0_s38 = ($unsigned(arch_r4098) < $unsigned(32'd24));
wire direct_out_b42000001_c0_s39_use_e0_exclude_c0_s39 = ($unsigned(arch_r4098) < $unsigned(32'd25));
wire direct_out_b42000001_c0_s40_use_e0_exclude_c0_s40 = ($unsigned(arch_r4098) < $unsigned(32'd26));
wire direct_out_b42000001_c0_s41_use_e0_exclude_c0_s41 = ($unsigned(arch_r4098) < $unsigned(32'd28));
wire direct_out_b42000001_c0_s43_use_e0_exclude_c0_s43 = ($unsigned(arch_r4098) < $unsigned(32'd31));
assign direct_out_b42000001_c0_s44_use_e0_exclude_c0_s44 = (!(|arch_r4098));
wire direct_out_b42000001_c0_s46_use_e0_exclude_c0_s46 = ($unsigned(arch_r4098) < $unsigned(32'd29));
wire direct_out_b42000001_c0_s47_use_e0_exclude_c0_s47 = ($unsigned(arch_r4098) < $unsigned(32'd30));
assign direct_out_b42000001_c1_s5_use_e1_exclude_c1_s5 = (direct_out_b42000001_c1_s2_use_e1_exclude_c1_s2 ? arch_r4124 : 32'd0);
assign direct_out_b42000001_c1_s6_use_e1_exclude_c1_s6 = (direct_out_b42000001_c1_s2_use_e1_exclude_c1_s2 ? arch_r4125 : 32'd0);
assign direct_out_b42000001_c1_s7_use_e1_exclude_c1_s7 = (direct_out_b42000001_c1_s2_use_e1_exclude_c1_s2 ? arch_r4126 : 32'd0);
assign direct_out_b42000001_c1_s8_use_e1_exclude_c1_s8 = (direct_out_b42000001_c1_s2_use_e1_exclude_c1_s2 ? arch_r4127 : 32'd0);
assign direct_out_b42000001_c1_s9_use_e1_exclude_c1_s9 = (direct_out_b42000001_c1_s2_use_e1_exclude_c1_s2 ? arch_r4128 : 32'd0);
assign direct_out_b42000001_c1_s10_use_e1_exclude_c1_s10 = (direct_out_b42000001_c1_s2_use_e1_exclude_c1_s2 ? arch_r4129 : 32'd0);
assign direct_out_b42000001_c1_s17_use_e1_exclude_c1_s17 = (direct_out_b42000001_c1_s2_use_e1_exclude_c1_s2 ? arch_r4130 : 32'd0);
wire [31:0] direct_out_b42000001_c1_s19_use_e1_exclude_c1_s19 = ({{8{arch_r4123[23]}}, arch_r4123[23:0]} << 8);
assign direct_out_b42000001_c1_s20_use_e1_exclude_c1_s20 = (lreg_b42000001_c0_s6_6 ? direct_out_b42000001_c1_s11_use_e1_exclude_c1_s11 : direct_out_b42000001_c1_s5_use_e1_exclude_c1_s5);
assign direct_out_b42000001_c1_s21_use_e1_exclude_c1_s21 = (lreg_b42000001_c0_s6_6 ? direct_out_b42000001_c1_s12_use_e1_exclude_c1_s12 : direct_out_b42000001_c1_s6_use_e1_exclude_c1_s6);
assign direct_out_b42000001_c1_s22_use_e1_exclude_c1_s22 = (lreg_b42000001_c0_s6_6 ? direct_out_b42000001_c1_s13_use_e1_exclude_c1_s13 : direct_out_b42000001_c1_s7_use_e1_exclude_c1_s7);
assign direct_out_b42000001_c1_s23_use_e1_exclude_c1_s23 = (lreg_b42000001_c0_s6_6 ? direct_out_b42000001_c1_s14_use_e1_exclude_c1_s14 : direct_out_b42000001_c1_s8_use_e1_exclude_c1_s8);
assign direct_out_b42000001_c1_s24_use_e1_exclude_c1_s24 = (lreg_b42000001_c0_s6_6 ? direct_out_b42000001_c1_s15_use_e1_exclude_c1_s15 : direct_out_b42000001_c1_s9_use_e1_exclude_c1_s9);
assign direct_out_b42000001_c1_s25_use_e1_exclude_c1_s25 = (lreg_b42000001_c0_s6_6 ? direct_out_b42000001_c1_s16_use_e1_exclude_c1_s16 : direct_out_b42000001_c1_s10_use_e1_exclude_c1_s10);
assign direct_out_b42000001_c1_s36_use_e1_exclude_c1_s36 = (lreg_b42000001_c0_s6_6 ? direct_out_b42000001_c1_s18_use_e1_exclude_c1_s18 : direct_out_b42000001_c1_s17_use_e1_exclude_c1_s17);
assign direct_out_b42000001_c1_s41_use_e1_exclude_c1_s41 = (lreg_b42000001_c0_s4_4 ? {{8{1'b0}}, direct_out_b42000001_c1_s27_use_e1_exclude_c1_s27} : direct_out_b42000001_c1_s26_use_e1_exclude_c1_s26);
assign direct_out_b42000001_c1_s42_use_e1_exclude_c1_s42 = (lreg_b42000001_c0_s4_4 ? {{8{1'b0}}, direct_out_b42000001_c1_s29_use_e1_exclude_c1_s29} : direct_out_b42000001_c1_s28_use_e1_exclude_c1_s28);
assign direct_out_b42000001_c1_s43_use_e1_exclude_c1_s43 = (lreg_b42000001_c0_s4_4 ? {{8{1'b0}}, direct_out_b42000001_c1_s31_use_e1_exclude_c1_s31} : direct_out_b42000001_c1_s30_use_e1_exclude_c1_s30);
assign direct_out_b42000001_c1_s44_use_e1_exclude_c1_s44 = (lreg_b42000001_c0_s4_4 ? {{8{1'b0}}, direct_out_b42000001_c1_s33_use_e1_exclude_c1_s33} : direct_out_b42000001_c1_s32_use_e1_exclude_c1_s32);
assign direct_out_b42000001_c1_s45_use_e1_exclude_c1_s45 = (lreg_b42000001_c0_s4_4 ? {{8{1'b0}}, direct_out_b42000001_c1_s35_use_e1_exclude_c1_s35} : direct_out_b42000001_c1_s34_use_e1_exclude_c1_s34);
assign direct_out_b42000001_c1_s46_use_e1_exclude_c1_s46 = (lreg_b42000001_c0_s4_4 ? {{8{1'b0}}, direct_out_b42000001_c1_s38_use_e1_exclude_c1_s38} : direct_out_b42000001_c1_s37_use_e1_exclude_c1_s37);
assign direct_out_b42000001_c1_s47_use_e1_exclude_c1_s47 = (lreg_b42000001_c0_s6_6 ? direct_out_b42000001_c1_s19_use_e1_exclude_c1_s19 : arch_r4123);
assign direct_out_b42000001_c1_s49_use_e1_exclude_c1_s49 = (lreg_b42000001_c0_s4_4 ? {{8{1'b0}}, direct_out_b42000001_c1_s40_use_e1_exclude_c1_s40} : direct_out_b42000001_c1_s39_use_e1_exclude_c1_s39);
wire [23:0] direct_out_b42000001_c1_s56_use_e1_exclude_c1_s56 = (arch_r4123 >> 8);
wire [15:0] direct_out_b42000001_c1_s57_use_e1_exclude_c1_s57 = (arch_r4123 >> 16);
assign direct_out_b42000001_c1_s58_use_e1_exclude_c1_s58 = (lreg_b42000001_c0_s4_4 ? {{8{1'b0}}, direct_out_b42000001_c1_s57_use_e1_exclude_c1_s57} : direct_out_b42000001_c1_s56_use_e1_exclude_c1_s56);
assign direct_out_b42000001_c1_s68_use_e1_exclude_c1_s68 = (lreg_b42000001_c0_s12_12 ? direct_out_b42000001_c1_s48_use_e1_exclude_c1_s48 : direct_out_b42000001_c1_s47_use_e1_exclude_c1_s47);
assign direct_out_b42000001_c1_s69_use_e1_exclude_c1_s69 = (lreg_b42000001_c0_s8_8 ? {{16{1'b0}}, direct_out_b42000001_c1_s60_use_e1_exclude_c1_s60} : direct_out_b42000001_c1_s58_use_e1_exclude_c1_s58);
assign direct_out_b42000001_c1_s70_use_e1_exclude_c1_s70 = (lreg_b42000001_c0_s8_8 ? {{16{1'b0}}, direct_out_b42000001_c1_s61_use_e1_exclude_c1_s61} : direct_out_b42000001_c1_s41_use_e1_exclude_c1_s41);
assign direct_out_b42000001_c1_s71_use_e1_exclude_c1_s71 = (lreg_b42000001_c0_s8_8 ? {{16{1'b0}}, direct_out_b42000001_c1_s62_use_e1_exclude_c1_s62} : direct_out_b42000001_c1_s42_use_e1_exclude_c1_s42);
assign direct_out_b42000001_c1_s72_use_e1_exclude_c1_s72 = (lreg_b42000001_c0_s8_8 ? {{16{1'b0}}, direct_out_b42000001_c1_s63_use_e1_exclude_c1_s63} : direct_out_b42000001_c1_s43_use_e1_exclude_c1_s43);
assign direct_out_b42000001_c1_s73_use_e1_exclude_c1_s73 = (lreg_b42000001_c0_s8_8 ? {{16{1'b0}}, direct_out_b42000001_c1_s64_use_e1_exclude_c1_s64} : direct_out_b42000001_c1_s44_use_e1_exclude_c1_s44);
assign direct_out_b42000001_c1_s74_use_e1_exclude_c1_s74 = (lreg_b42000001_c0_s8_8 ? {{16{1'b0}}, direct_out_b42000001_c1_s65_use_e1_exclude_c1_s65} : direct_out_b42000001_c1_s45_use_e1_exclude_c1_s45);
assign direct_out_b42000001_c1_s75_use_e1_exclude_c1_s75 = (lreg_b42000001_c0_s8_8 ? {{16{1'b0}}, direct_out_b42000001_c1_s66_use_e1_exclude_c1_s66} : direct_out_b42000001_c1_s46_use_e1_exclude_c1_s46);
assign direct_out_b42000001_c1_s76_use_e1_exclude_c1_s76 = (lreg_b42000001_c0_s12_12 ? direct_out_b42000001_c1_s50_use_e1_exclude_c1_s50 : direct_out_b42000001_c1_s20_use_e1_exclude_c1_s20);
assign direct_out_b42000001_c1_s77_use_e1_exclude_c1_s77 = (lreg_b42000001_c0_s12_12 ? direct_out_b42000001_c1_s51_use_e1_exclude_c1_s51 : direct_out_b42000001_c1_s21_use_e1_exclude_c1_s21);
assign direct_out_b42000001_c1_s78_use_e1_exclude_c1_s78 = (lreg_b42000001_c0_s12_12 ? direct_out_b42000001_c1_s52_use_e1_exclude_c1_s52 : direct_out_b42000001_c1_s22_use_e1_exclude_c1_s22);
assign direct_out_b42000001_c1_s79_use_e1_exclude_c1_s79 = (lreg_b42000001_c0_s12_12 ? direct_out_b42000001_c1_s53_use_e1_exclude_c1_s53 : direct_out_b42000001_c1_s23_use_e1_exclude_c1_s23);
assign direct_out_b42000001_c1_s80_use_e1_exclude_c1_s80 = (lreg_b42000001_c0_s12_12 ? direct_out_b42000001_c1_s54_use_e1_exclude_c1_s54 : direct_out_b42000001_c1_s24_use_e1_exclude_c1_s24);
assign direct_out_b42000001_c1_s81_use_e1_exclude_c1_s81 = (lreg_b42000001_c0_s12_12 ? direct_out_b42000001_c1_s55_use_e1_exclude_c1_s55 : direct_out_b42000001_c1_s25_use_e1_exclude_c1_s25);
assign direct_out_b42000001_c1_s82_use_e1_exclude_c1_s82 = (lreg_b42000001_c0_s8_8 ? {{16{1'b0}}, direct_out_b42000001_c1_s67_use_e1_exclude_c1_s67} : direct_out_b42000001_c1_s49_use_e1_exclude_c1_s49);
assign direct_out_b42000001_c1_s83_use_e1_exclude_c1_s83 = (lreg_b42000001_c0_s12_12 ? direct_out_b42000001_c1_s59_use_e1_exclude_c1_s59 : direct_out_b42000001_c1_s36_use_e1_exclude_c1_s36);
wire [31:0] direct_out_b42000001_c1_s92_use_e1_exclude_c1_s92 = (lreg_b42000001_c0_s13_13 ? direct_out_b42000001_c1_s84_use_e1_exclude_c1_s84 : direct_out_b42000001_c1_s91_use_e1_exclude_c1_s91);
wire [31:0] direct_out_b42000001_c1_s93_use_e1_exclude_c1_s93 = (lreg_b42000001_c0_s13_13 ? direct_out_b42000001_c1_s85_use_e1_exclude_c1_s85 : direct_out_b42000001_c1_s84_use_e1_exclude_c1_s84);
wire [31:0] direct_out_b42000001_c1_s94_use_e1_exclude_c1_s94 = (lreg_b42000001_c0_s13_13 ? direct_out_b42000001_c1_s86_use_e1_exclude_c1_s86 : direct_out_b42000001_c1_s85_use_e1_exclude_c1_s85);
wire [31:0] direct_out_b42000001_c1_s95_use_e1_exclude_c1_s95 = (lreg_b42000001_c0_s13_13 ? direct_out_b42000001_c1_s87_use_e1_exclude_c1_s87 : direct_out_b42000001_c1_s86_use_e1_exclude_c1_s86);
wire [31:0] direct_out_b42000001_c1_s96_use_e1_exclude_c1_s96 = (lreg_b42000001_c0_s13_13 ? direct_out_b42000001_c1_s88_use_e1_exclude_c1_s88 : direct_out_b42000001_c1_s87_use_e1_exclude_c1_s87);
wire [31:0] direct_out_b42000001_c1_s97_use_e1_exclude_c1_s97 = (lreg_b42000001_c0_s13_13 ? direct_out_b42000001_c1_s89_use_e1_exclude_c1_s89 : direct_out_b42000001_c1_s88_use_e1_exclude_c1_s88);
wire [31:0] direct_out_b42000001_c1_s98_use_e1_exclude_c1_s98 = (lreg_b42000001_c0_s13_13 ? direct_out_b42000001_c1_s90_use_e1_exclude_c1_s90 : direct_out_b42000001_c1_s89_use_e1_exclude_c1_s89);
wire [31:0] direct_out_b42000001_c1_s99_use_e1_exclude_c1_s99 = (lreg_b42000001_c0_s13_13 ? direct_out_b42000001_c1_s91_use_e1_exclude_c1_s91 : direct_out_b42000001_c1_s90_use_e1_exclude_c1_s90);
wire [31:0] direct_out_b42000001_c1_s100_use_e1_exclude_c1_s100 = (lreg_b42000001_c0_s14_14 ? direct_out_b42000001_c1_s92_use_e1_exclude_c1_s92 : direct_out_b42000001_c1_s98_use_e1_exclude_c1_s98);
wire [31:0] direct_out_b42000001_c1_s101_use_e1_exclude_c1_s101 = (lreg_b42000001_c0_s14_14 ? direct_out_b42000001_c1_s93_use_e1_exclude_c1_s93 : direct_out_b42000001_c1_s99_use_e1_exclude_c1_s99);
wire [31:0] direct_out_b42000001_c1_s102_use_e1_exclude_c1_s102 = (lreg_b42000001_c0_s14_14 ? direct_out_b42000001_c1_s94_use_e1_exclude_c1_s94 : direct_out_b42000001_c1_s92_use_e1_exclude_c1_s92);
wire [31:0] direct_out_b42000001_c1_s103_use_e1_exclude_c1_s103 = (lreg_b42000001_c0_s14_14 ? direct_out_b42000001_c1_s95_use_e1_exclude_c1_s95 : direct_out_b42000001_c1_s93_use_e1_exclude_c1_s93);
wire [31:0] direct_out_b42000001_c1_s104_use_e1_exclude_c1_s104 = (lreg_b42000001_c0_s14_14 ? direct_out_b42000001_c1_s96_use_e1_exclude_c1_s96 : direct_out_b42000001_c1_s94_use_e1_exclude_c1_s94);
wire [31:0] direct_out_b42000001_c1_s105_use_e1_exclude_c1_s105 = (lreg_b42000001_c0_s14_14 ? direct_out_b42000001_c1_s97_use_e1_exclude_c1_s97 : direct_out_b42000001_c1_s95_use_e1_exclude_c1_s95);
wire [31:0] direct_out_b42000001_c1_s106_use_e1_exclude_c1_s106 = (lreg_b42000001_c0_s14_14 ? direct_out_b42000001_c1_s98_use_e1_exclude_c1_s98 : direct_out_b42000001_c1_s96_use_e1_exclude_c1_s96);
wire [31:0] direct_out_b42000001_c1_s107_use_e1_exclude_c1_s107 = (lreg_b42000001_c0_s14_14 ? direct_out_b42000001_c1_s99_use_e1_exclude_c1_s99 : direct_out_b42000001_c1_s97_use_e1_exclude_c1_s97);
assign direct_out_b42000001_c1_s135_use_e1_exclude_c1_s135 = (lreg_b42000001_c0_s15_15 & direct_out_b42000001_c1_s108_use_e1_exclude_c1_s108);
assign direct_out_b42000001_c1_s136_use_e1_exclude_c1_s136 = (lreg_b42000001_c0_s16_16 & direct_out_b42000001_c1_s109_use_e1_exclude_c1_s109);
assign direct_out_b42000001_c1_s137_use_e1_exclude_c1_s137 = (lreg_b42000001_c0_s17_17 & direct_out_b42000001_c1_s110_use_e1_exclude_c1_s110);
assign direct_out_b42000001_c1_s138_use_e1_exclude_c1_s138 = (lreg_b42000001_c0_s18_18 & direct_out_b42000001_c1_s111_use_e1_exclude_c1_s111);
assign direct_out_b42000001_c1_s139_use_e1_exclude_c1_s139 = (lreg_b42000001_c0_s19_19 & direct_out_b42000001_c1_s112_use_e1_exclude_c1_s112);
assign direct_out_b42000001_c1_s140_use_e1_exclude_c1_s140 = (lreg_b42000001_c0_s20_20 & direct_out_b42000001_c1_s113_use_e1_exclude_c1_s113);
assign direct_out_b42000001_c1_s141_use_e1_exclude_c1_s141 = (lreg_b42000001_c0_s21_21 & direct_out_b42000001_c1_s114_use_e1_exclude_c1_s114);
assign direct_out_b42000001_c1_s143_use_e1_exclude_c1_s143 = (lreg_b42000001_c0_s22_22 & direct_out_b42000001_c1_s115_use_e1_exclude_c1_s115);
assign direct_out_b42000001_c1_s144_use_e1_exclude_c1_s144 = (lreg_b42000001_c0_s23_23 & direct_out_b42000001_c1_s116_use_e1_exclude_c1_s116);
assign direct_out_b42000001_c1_s145_use_e1_exclude_c1_s145 = (lreg_b42000001_c0_s24_24 & direct_out_b42000001_c1_s117_use_e1_exclude_c1_s117);
assign direct_out_b42000001_c1_s146_use_e1_exclude_c1_s146 = (lreg_b42000001_c0_s25_25 & direct_out_b42000001_c1_s118_use_e1_exclude_c1_s118);
assign direct_out_b42000001_c1_s147_use_e1_exclude_c1_s147 = (lreg_b42000001_c0_s26_26 & direct_out_b42000001_c1_s119_use_e1_exclude_c1_s119);
assign direct_out_b42000001_c1_s148_use_e1_exclude_c1_s148 = (lreg_b42000001_c0_s27_27 & direct_out_b42000001_c1_s120_use_e1_exclude_c1_s120);
assign direct_out_b42000001_c1_s149_use_e1_exclude_c1_s149 = (lreg_b42000001_c0_s28_28 & direct_out_b42000001_c1_s121_use_e1_exclude_c1_s121);
assign direct_out_b42000001_c1_s150_use_e1_exclude_c1_s150 = (lreg_b42000001_c0_s29_29 & direct_out_b42000001_c1_s122_use_e1_exclude_c1_s122);
assign direct_out_b42000001_c1_s151_use_e1_exclude_c1_s151 = (lreg_b42000001_c0_s30_30 & direct_out_b42000001_c1_s123_use_e1_exclude_c1_s123);
assign direct_out_b42000001_c1_s152_use_e1_exclude_c1_s152 = (lreg_b42000001_c0_s31_31 & direct_out_b42000001_c1_s124_use_e1_exclude_c1_s124);
assign direct_out_b42000001_c1_s153_use_e1_exclude_c1_s153 = (lreg_b42000001_c0_s32_32 & direct_out_b42000001_c1_s125_use_e1_exclude_c1_s125);
assign direct_out_b42000001_c1_s154_use_e1_exclude_c1_s154 = (lreg_b42000001_c0_s33_33 & direct_out_b42000001_c1_s126_use_e1_exclude_c1_s126);
assign direct_out_b42000001_c1_s155_use_e1_exclude_c1_s155 = (lreg_b42000001_c0_s34_34 & direct_out_b42000001_c1_s127_use_e1_exclude_c1_s127);
assign direct_out_b42000001_c1_s156_use_e1_exclude_c1_s156 = (lreg_b42000001_c0_s35_35 & direct_out_b42000001_c1_s128_use_e1_exclude_c1_s128);
assign direct_out_b42000001_c1_s157_use_e1_exclude_c1_s157 = (lreg_b42000001_c0_s36_36 & direct_out_b42000001_c1_s129_use_e1_exclude_c1_s129);
assign direct_out_b42000001_c1_s158_use_e1_exclude_c1_s158 = (lreg_b42000001_c0_s37_37 & direct_out_b42000001_c1_s130_use_e1_exclude_c1_s130);
assign direct_out_b42000001_c1_s159_use_e1_exclude_c1_s159 = (lreg_b42000001_c0_s38_38 & direct_out_b42000001_c1_s131_use_e1_exclude_c1_s131);
assign direct_out_b42000001_c1_s160_use_e1_exclude_c1_s160 = (lreg_b42000001_c0_s39_39 & direct_out_b42000001_c1_s132_use_e1_exclude_c1_s132);
assign direct_out_b42000001_c1_s161_use_e1_exclude_c1_s161 = (lreg_b42000001_c0_s40_40 & direct_out_b42000001_c1_s133_use_e1_exclude_c1_s133);
assign direct_out_b42000001_c1_s162_use_e1_exclude_c1_s162 = (lreg_b42000001_c0_s41_41 & direct_out_b42000001_c1_s134_use_e1_exclude_c1_s134);
assign direct_out_b42000001_c1_s165_use_e1_exclude_c1_s165 = (lreg_b42000001_c0_s42_42 ? direct_out_b42000001_c1_s100_use_e1_exclude_c1_s100 : direct_out_b42000001_c1_s104_use_e1_exclude_c1_s104);
assign direct_out_b42000001_c1_s166_use_e1_exclude_c1_s166 = (lreg_b42000001_c0_s42_42 ? direct_out_b42000001_c1_s101_use_e1_exclude_c1_s101 : direct_out_b42000001_c1_s105_use_e1_exclude_c1_s105);
assign direct_out_b42000001_c1_s167_use_e1_exclude_c1_s167 = (lreg_b42000001_c0_s42_42 ? direct_out_b42000001_c1_s102_use_e1_exclude_c1_s102 : direct_out_b42000001_c1_s106_use_e1_exclude_c1_s106);
assign direct_out_b42000001_c1_s168_use_e1_exclude_c1_s168 = (lreg_b42000001_c0_s42_42 ? direct_out_b42000001_c1_s103_use_e1_exclude_c1_s103 : direct_out_b42000001_c1_s107_use_e1_exclude_c1_s107);
assign direct_out_b42000001_c1_s169_use_e1_exclude_c1_s169 = (lreg_b42000001_c0_s42_42 ? direct_out_b42000001_c1_s104_use_e1_exclude_c1_s104 : direct_out_b42000001_c1_s100_use_e1_exclude_c1_s100);
assign direct_out_b42000001_c1_s170_use_e1_exclude_c1_s170 = (lreg_b42000001_c0_s42_42 ? direct_out_b42000001_c1_s105_use_e1_exclude_c1_s105 : direct_out_b42000001_c1_s101_use_e1_exclude_c1_s101);
assign direct_out_b42000001_c1_s171_use_e1_exclude_c1_s171 = (lreg_b42000001_c0_s42_42 ? direct_out_b42000001_c1_s106_use_e1_exclude_c1_s106 : direct_out_b42000001_c1_s102_use_e1_exclude_c1_s102);
assign direct_out_b42000001_c1_s172_use_e1_exclude_c1_s172 = (lreg_b42000001_c0_s43_43 & direct_out_b42000001_c1_s142_use_e1_exclude_c1_s142);
assign direct_out_b42000001_c1_s177_use_e1_exclude_c1_s177 = (direct_out_b42000001_c1_s173_use_e1_exclude_c1_s173 | {{8{1'b0}}, lreg_b42000001_c0_s45_45});
assign direct_out_b42000001_c1_s221_use_e1_exclude_c1_s221 = (lreg_b42000001_c0_s46_46 & direct_out_b42000001_c1_s163_use_e1_exclude_c1_s163);
assign direct_out_b42000001_c1_s222_use_e1_exclude_c1_s222 = (lreg_b42000001_c0_s47_47 & direct_out_b42000001_c1_s164_use_e1_exclude_c1_s164);
assign direct_out_b42000001_c1_s224_use_e1_exclude_c1_s224 = (lreg_b42000001_c0_s42_42 ? direct_out_b42000001_c1_s107_use_e1_exclude_c1_s107 : direct_out_b42000001_c1_s103_use_e1_exclude_c1_s103);
assign direct_out_b42000001_c1_s232_use_e1_exclude_c1_s232 = ($unsigned(arch_r4097) == $unsigned(arch_r4122));
assign direct_out_b42000001_c1_s238_use_e1_exclude_c1_s238 = (direct_out_b42000001_c1_s225_use_e1_exclude_c1_s225 | arch_r4106);
assign direct_out_b42000001_c1_s239_use_e1_exclude_c1_s239 = (direct_out_b42000001_c1_s226_use_e1_exclude_c1_s226 | arch_r4105);
assign direct_out_b42000001_c1_s240_use_e1_exclude_c1_s240 = (direct_out_b42000001_c1_s227_use_e1_exclude_c1_s227 | arch_r4104);
assign direct_out_b42000001_c1_s241_use_e1_exclude_c1_s241 = (direct_out_b42000001_c1_s228_use_e1_exclude_c1_s228 | arch_r4103);
assign direct_out_b42000001_c1_s242_use_e1_exclude_c1_s242 = (direct_out_b42000001_c1_s229_use_e1_exclude_c1_s229 | arch_r4102);
assign direct_out_b42000001_c1_s243_use_e1_exclude_c1_s243 = (direct_out_b42000001_c1_s230_use_e1_exclude_c1_s230 | arch_r4101);
assign direct_out_b42000001_c1_s244_use_e1_exclude_c1_s244 = (direct_out_b42000001_c1_s231_use_e1_exclude_c1_s231 | arch_r4100);
assign direct_out_b42000001_c1_s251_use_e1_exclude_c1_s251 = (direct_out_b42000001_c1_s246_use_e1_exclude_c1_s246 | {{8{1'b0}}, arch_r4099});
wire [31:0] direct_out_b42000001_c1_s340_use_e1_exclude_c1_s340 = (arch_r4097 - arch_r4122);
assign direct_out_b42000001_c1_s356_use_e1_exclude_c1_s356 = (direct_out_b42000001_c1_s347_use_e1_exclude_c1_s347 | {{8{1'b0}}, arch_r4099});
assign direct_out_b42000001_c1_s360_use_e1_exclude_c1_s360 = (direct_out_b42000001_c1_s359_use_e1_exclude_c1_s359 ? direct_out_b42000001_c1_s340_use_e1_exclude_c1_s340 : arch_r4122);
assign direct_out_b42000001_c1_s362_use_e1_exclude_c1_s362 = (direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361 ? arch_r4098 : 32'd0);
assign direct_out_b42000001_c1_s363_use_e1_exclude_c1_s363 = (direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361 ? arch_r4100 : 32'd0);
assign direct_out_b42000001_c1_s364_use_e1_exclude_c1_s364 = (direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361 ? arch_r4101 : 32'd0);
assign direct_out_b42000001_c1_s365_use_e1_exclude_c1_s365 = (direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361 ? arch_r4102 : 32'd0);
assign direct_out_b42000001_c1_s366_use_e1_exclude_c1_s366 = (direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361 ? arch_r4103 : 32'd0);
assign direct_out_b42000001_c1_s367_use_e1_exclude_c1_s367 = (direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361 ? arch_r4104 : 32'd0);
assign direct_out_b42000001_c1_s368_use_e1_exclude_c1_s368 = (direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361 ? arch_r4105 : 32'd0);
assign direct_out_b42000001_c1_s369_use_e1_exclude_c1_s369 = (direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361 ? arch_r4106 : 32'd0);
assign direct_out_b42000001_c1_s371_use_e1_exclude_c1_s371 = (direct_out_b42000001_c1_s361_use_e1_exclude_c1_s361 ? arch_r4099 : 24'd0);
assign direct_out_b42000001_c1_s372_use_e1_exclude_c1_s372 = (direct_out_b42000001_c1_s358_use_e1_exclude_c1_s358 ? fu_c0_int_shift__w32__s32__u5__VLUT72_0_y : 32'd0);
assign stream_capture_b1_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b1_c0_p0_acquired_q | stream_capture_b1_c0_p0_take_r0) & (!blk42000001_r0_c2_commit))) & blk42000001_r0_live) & (!(((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk42000001_r0_c2_commit)) | (stream_capture_b1_c0_p0_full_r0 & stream_capture_b1_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_payload_b1_c1_p1_r0_f0 = arch_r4123;
assign stream_payload_b1_c1_p1_r0_f1 = arch_r4124;
assign stream_payload_b1_c1_p1_r0_f2 = arch_r4125;
assign stream_payload_b1_c1_p1_r0_f3 = arch_r4126;
assign stream_payload_b1_c1_p1_r0_f4 = arch_r4127;
assign stream_payload_b1_c1_p1_r0_f5 = arch_r4128;
assign stream_payload_b1_c1_p1_r0_f6 = arch_r4129;
assign stream_payload_b1_c1_p1_r0_f7 = arch_r4130;
assign stream_payload_b1_c2_p2_r0_f0 = lreg_b42000001_c1_s380_380;
assign stream_payload_b1_c2_p2_r0_f1 = lreg_b42000001_c1_s379_379;
assign stream_payload_b1_c2_p2_r0_f2 = lreg_b42000001_c1_s378_378;
assign stream_payload_b1_c2_p2_r0_f3 = lreg_b42000001_c1_s377_377;
assign stream_payload_b1_c2_p2_r0_f4 = lreg_b42000001_c1_s376_376;
assign stream_payload_b1_c2_p2_r0_f5 = lreg_b42000001_c1_s375_375;
assign stream_payload_b1_c2_p2_r0_f6 = lreg_b42000001_c1_s374_374;
assign stream_payload_b1_c2_p2_r0_f7 = lreg_b42000001_c1_s395_395;
assign stream_payload_b1_c2_p2_r0_f8 = lreg_b42000001_c1_s396_396;
always @(posedge clk) begin
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk42000001_r0_token_q <= 1'd0;
    else blk42000001_r0_token_q <= ((blk42000001_r0_c2_commit | blk42000001_r0_token_q) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk42000001_tok_r0 <= 3'd1;
    else blk42000001_tok_r0 <= (blk42000001_r0_c2_commit ? 3'd1 : ((blk42000001_r0_live & blk42000001_r0_step) ? ((blk42000001_tok_r0 << 1) | blk42000001_r0_c2_active) : blk42000001_tok_r0));
    if (!rst_n) stream_capture_b1_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c0_p0_full_r0 <= (((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk42000001_r0_c2_commit)) | (stream_capture_b1_c0_p0_full_r0 & stream_capture_b1_c0_p0_take_r0));
    if (!rst_n) stream_capture_b1_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b1_c0_p0_acquired_q <= ((stream_capture_b1_c0_p0_acquired_q | stream_capture_b1_c0_p0_take_r0) & (!blk42000001_r0_c2_commit));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b1_c0_p0_acquired_q | stream_capture_b1_c0_p0_take_r0) & (!blk42000001_r0_c2_commit))) & blk42000001_r0_live) & (!(((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk42000001_r0_c2_commit)) | (stream_capture_b1_c0_p0_full_r0 & stream_capture_b1_c0_p0_take_r0)))));
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, (blk42000001_r0_c1_commit & direct_out_b42000001_c1_s248_use_e1_exclude_c1_s248)} + {{1{1'b0}}, (blk42000001_r0_c2_commit & blk42000001_stream_request_i431_r0)})))))) $fatal(1, "schedule assertion: stream_enqueue_p2_one_writer");
end
`endif
`endif

// Architectural write networks (one-hot per context row)
wire arch_r4097_c0_we = (blk42000001_r0_live && blk42000001_commit[1]);
wire arch_r4098_c0_we = (blk42000001_r0_live && blk42000001_commit[1]);
wire arch_r4099_c0_we = (blk42000001_r0_live && blk42000001_commit[1]);
wire arch_r4100_c0_we = (blk42000001_r0_live && blk42000001_commit[1]);
wire arch_r4101_c0_we = (blk42000001_r0_live && blk42000001_commit[1]);
wire arch_r4102_c0_we = (blk42000001_r0_live && blk42000001_commit[1]);
wire arch_r4103_c0_we = (blk42000001_r0_live && blk42000001_commit[1]);
wire arch_r4104_c0_we = (blk42000001_r0_live && blk42000001_commit[1]);
wire arch_r4105_c0_we = (blk42000001_r0_live && blk42000001_commit[1]);
wire arch_r4106_c0_we = (blk42000001_r0_live && blk42000001_commit[1]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
        arch_r4097 <= 0;
        arch_r4098 <= 0;
        arch_r4099 <= 0;
        arch_r4100 <= 0;
        arch_r4101 <= 0;
        arch_r4102 <= 0;
        arch_r4103 <= 0;
        arch_r4104 <= 0;
        arch_r4105 <= 0;
        arch_r4106 <= 0;
    end else begin
        if (blk42000001_r0_live) begin
        end
        if (arch_r4097_c0_we) arch_r4097 <= direct_out_b42000001_c1_s382_use_e1_exclude_c1_s382;
        if (arch_r4098_c0_we) arch_r4098 <= direct_out_b42000001_c1_s383_use_e1_exclude_c1_s383;
        if (arch_r4099_c0_we) arch_r4099 <= direct_out_b42000001_c1_s385_use_e1_exclude_c1_s385;
        if (arch_r4100_c0_we) arch_r4100 <= direct_out_b42000001_c1_s386_use_e1_exclude_c1_s386;
        if (arch_r4101_c0_we) arch_r4101 <= direct_out_b42000001_c1_s387_use_e1_exclude_c1_s387;
        if (arch_r4102_c0_we) arch_r4102 <= direct_out_b42000001_c1_s388_use_e1_exclude_c1_s388;
        if (arch_r4103_c0_we) arch_r4103 <= direct_out_b42000001_c1_s389_use_e1_exclude_c1_s389;
        if (arch_r4104_c0_we) arch_r4104 <= direct_out_b42000001_c1_s390_use_e1_exclude_c1_s390;
        if (arch_r4105_c0_we) arch_r4105 <= direct_out_b42000001_c1_s391_use_e1_exclude_c1_s391;
        if (arch_r4106_c0_we) arch_r4106 <= direct_out_b42000001_c1_s392_use_e1_exclude_c1_s392;
        if (blk42000001_r0_c2_commit) begin
        end
    end
    if (stream_capture_b1_c0_p0_write) arch_r4122 <= blk42000001_write_1_0_4122_data;
    if (stream_capture_b1_c0_p0_write) arch_r4123 <= blk42000001_write_1_0_4123_data;
    if (stream_capture_b1_c0_p0_write) arch_r4124 <= blk42000001_write_1_0_4124_data;
    if (stream_capture_b1_c0_p0_write) arch_r4125 <= blk42000001_write_1_0_4125_data;
    if (stream_capture_b1_c0_p0_write) arch_r4126 <= blk42000001_write_1_0_4126_data;
    if (stream_capture_b1_c0_p0_write) arch_r4127 <= blk42000001_write_1_0_4127_data;
    if (stream_capture_b1_c0_p0_write) arch_r4128 <= blk42000001_write_1_0_4128_data;
    if (stream_capture_b1_c0_p0_write) arch_r4129 <= blk42000001_write_1_0_4129_data;
    if (stream_capture_b1_c0_p0_write) arch_r4130 <= blk42000001_write_1_0_4130_data;
    if (stream_capture_b1_c0_p0_write) arch_r4131 <= blk42000001_write_1_0_4131_data;
end

always @(posedge clk) begin
    if (capture_b1_c0_s4_enable_source_issue) lreg_b42000001_c0_s4_4 <= direct_out_b42000001_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b1_c0_s6_enable_source_issue) lreg_b42000001_c0_s6_6 <= direct_out_b42000001_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b1_c0_s8_enable_source_issue) lreg_b42000001_c0_s8_8 <= direct_out_b42000001_c0_s8_use_e0_exclude_c0_s8;
    if (capture_b1_c0_s12_enable_source_issue) lreg_b42000001_c0_s12_12 <= direct_out_b42000001_c0_s12_use_e0_exclude_c0_s12;
    if (capture_b1_c0_s13_enable_source_issue) lreg_b42000001_c0_s13_13 <= direct_out_b42000001_c0_s13_use_e0_exclude_c0_s13;
    if (capture_b1_c0_s14_enable_source_issue) lreg_b42000001_c0_s14_14 <= direct_out_b42000001_c0_s14_use_e0_exclude_c0_s14;
    if (capture_b1_c0_s15_enable_source_issue) lreg_b42000001_c0_s15_15 <= direct_out_b42000001_c0_s15_use_e0_exclude_c0_s15;
    if (capture_b1_c0_s16_enable_source_issue) lreg_b42000001_c0_s16_16 <= direct_out_b42000001_c0_s16_use_e0_exclude_c0_s16;
    if (capture_b1_c0_s17_enable_source_issue) lreg_b42000001_c0_s17_17 <= direct_out_b42000001_c0_s17_use_e0_exclude_c0_s17;
    if (capture_b1_c0_s18_enable_source_issue) lreg_b42000001_c0_s18_18 <= direct_out_b42000001_c0_s18_use_e0_exclude_c0_s18;
    if (capture_b1_c0_s19_enable_source_issue) lreg_b42000001_c0_s19_19 <= direct_out_b42000001_c0_s19_use_e0_exclude_c0_s19;
    if (capture_b1_c0_s20_enable_source_issue) lreg_b42000001_c0_s20_20 <= direct_out_b42000001_c0_s20_use_e0_exclude_c0_s20;
    if (capture_b1_c0_s21_enable_source_issue) lreg_b42000001_c0_s21_21 <= direct_out_b42000001_c0_s21_use_e0_exclude_c0_s21;
    if (capture_b1_c0_s22_enable_source_issue) lreg_b42000001_c0_s22_22 <= direct_out_b42000001_c0_s22_use_e0_exclude_c0_s22;
    if (capture_b1_c0_s23_enable_source_issue) lreg_b42000001_c0_s23_23 <= direct_out_b42000001_c0_s23_use_e0_exclude_c0_s23;
    if (capture_b1_c0_s24_enable_source_issue) lreg_b42000001_c0_s24_24 <= direct_out_b42000001_c0_s24_use_e0_exclude_c0_s24;
    if (capture_b1_c0_s25_enable_source_issue) lreg_b42000001_c0_s25_25 <= direct_out_b42000001_c0_s25_use_e0_exclude_c0_s25;
    if (capture_b1_c0_s26_enable_source_issue) lreg_b42000001_c0_s26_26 <= direct_out_b42000001_c0_s26_use_e0_exclude_c0_s26;
    if (capture_b1_c0_s27_enable_source_issue) lreg_b42000001_c0_s27_27 <= direct_out_b42000001_c0_s27_use_e0_exclude_c0_s27;
    if (capture_b1_c0_s28_enable_source_issue) lreg_b42000001_c0_s28_28 <= direct_out_b42000001_c0_s28_use_e0_exclude_c0_s28;
    if (capture_b1_c0_s29_enable_source_issue) lreg_b42000001_c0_s29_29 <= direct_out_b42000001_c0_s29_use_e0_exclude_c0_s29;
    if (capture_b1_c0_s30_enable_source_issue) lreg_b42000001_c0_s30_30 <= direct_out_b42000001_c0_s30_use_e0_exclude_c0_s30;
    if (capture_b1_c0_s31_enable_source_issue) lreg_b42000001_c0_s31_31 <= direct_out_b42000001_c0_s31_use_e0_exclude_c0_s31;
    if (capture_b1_c0_s32_enable_source_issue) lreg_b42000001_c0_s32_32 <= direct_out_b42000001_c0_s32_use_e0_exclude_c0_s32;
    if (capture_b1_c0_s33_enable_source_issue) lreg_b42000001_c0_s33_33 <= direct_out_b42000001_c0_s33_use_e0_exclude_c0_s33;
    if (capture_b1_c0_s34_enable_source_issue) lreg_b42000001_c0_s34_34 <= direct_out_b42000001_c0_s34_use_e0_exclude_c0_s34;
    if (capture_b1_c0_s35_enable_source_issue) lreg_b42000001_c0_s35_35 <= direct_out_b42000001_c0_s35_use_e0_exclude_c0_s35;
    if (capture_b1_c0_s36_enable_source_issue) lreg_b42000001_c0_s36_36 <= direct_out_b42000001_c0_s36_use_e0_exclude_c0_s36;
    if (capture_b1_c0_s37_enable_source_issue) lreg_b42000001_c0_s37_37 <= direct_out_b42000001_c0_s37_use_e0_exclude_c0_s37;
    if (capture_b1_c0_s38_enable_source_issue) lreg_b42000001_c0_s38_38 <= direct_out_b42000001_c0_s38_use_e0_exclude_c0_s38;
    if (capture_b1_c0_s39_enable_source_issue) lreg_b42000001_c0_s39_39 <= direct_out_b42000001_c0_s39_use_e0_exclude_c0_s39;
    if (capture_b1_c0_s40_enable_source_issue) lreg_b42000001_c0_s40_40 <= direct_out_b42000001_c0_s40_use_e0_exclude_c0_s40;
    if (capture_b1_c0_s41_enable_source_issue) lreg_b42000001_c0_s41_41 <= direct_out_b42000001_c0_s41_use_e0_exclude_c0_s41;
    if (capture_b1_c0_s42_enable_source_issue) lreg_b42000001_c0_s42_42 <= direct_out_b42000001_c0_s42_use_e0_exclude_c0_s42;
    if (capture_b1_c0_s43_enable_source_issue) lreg_b42000001_c0_s43_43 <= direct_out_b42000001_c0_s43_use_e0_exclude_c0_s43;
    if (capture_b1_c0_s45_enable_source_issue) lreg_b42000001_c0_s45_45 <= direct_out_b42000001_c0_s45_use_e0_exclude_c0_s45;
    if (capture_b1_c0_s46_enable_source_issue) lreg_b42000001_c0_s46_46 <= direct_out_b42000001_c0_s46_use_e0_exclude_c0_s46;
    if (capture_b1_c0_s47_enable_source_issue) lreg_b42000001_c0_s47_47 <= direct_out_b42000001_c0_s47_use_e0_exclude_c0_s47;
    if (capture_b1_c1_s374_enable_source_issue) lreg_b42000001_c1_s374_374 <= direct_out_b42000001_c1_s374_use_e1_exclude_c1_s374;
    if (capture_b1_c1_s375_enable_source_issue) lreg_b42000001_c1_s375_375 <= direct_out_b42000001_c1_s375_use_e1_exclude_c1_s375;
    if (capture_b1_c1_s376_enable_source_issue) lreg_b42000001_c1_s376_376 <= direct_out_b42000001_c1_s376_use_e1_exclude_c1_s376;
    if (capture_b1_c1_s377_enable_source_issue) lreg_b42000001_c1_s377_377 <= direct_out_b42000001_c1_s377_use_e1_exclude_c1_s377;
    if (capture_b1_c1_s378_enable_source_issue) lreg_b42000001_c1_s378_378 <= direct_out_b42000001_c1_s378_use_e1_exclude_c1_s378;
    if (capture_b1_c1_s379_enable_source_issue) lreg_b42000001_c1_s379_379 <= direct_out_b42000001_c1_s379_use_e1_exclude_c1_s379;
    if (capture_b1_c1_s380_enable_source_issue) lreg_b42000001_c1_s380_380 <= direct_out_b42000001_c1_s380_use_e1_exclude_c1_s380;
    if (capture_b1_c1_s393_enable_source_issue) lreg_b42000001_c1_s393_393 <= direct_out_b42000001_c1_s393_use_e1_exclude_c1_s393;
    if (capture_b1_c1_s395_enable_source_issue) lreg_b42000001_c1_s395_395 <= direct_out_b42000001_c1_s395_use_e1_exclude_c1_s395;
    if (capture_b1_c1_s396_enable_source_issue) lreg_b42000001_c1_s396_396 <= direct_out_b42000001_c1_s394_use_e1_exclude_c1_s394;
end

endmodule
