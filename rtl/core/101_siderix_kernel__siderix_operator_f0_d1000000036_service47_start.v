// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000036_service47_start (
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
    output stream_pin_endpoint1_available,
    output stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    output stream_pin_endpoint1_drained,
    output stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    input stream_pin_endpoint1_peer,
    output [23:0] stream_pin_endpoint1_field0,
    output [23:0] stream_pin_endpoint1_field1,
    input [23:0] stream_pin_endpoint1_ingress0,
    input [23:0] stream_pin_endpoint1_ingress1,
    output stream_pin_endpoint2_available,
    output stream_pin_endpoint2_handshake,
    output stream_pin_endpoint2_consume,
    output stream_pin_endpoint2_drained,
    output stream_pin_endpoint2_valid,
    output stream_pin_endpoint2_ready,
    input stream_pin_endpoint2_peer,
    output [23:0] stream_pin_endpoint2_field0,
    output [23:0] stream_pin_endpoint2_field1,
    input [23:0] stream_pin_endpoint2_ingress0,
    input [23:0] stream_pin_endpoint2_ingress1,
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
    output [7:0] stream_pin_endpoint3_field0,
    input stream_pin_endpoint4_available,
    input stream_pin_endpoint4_handshake,
    output stream_pin_endpoint4_consume,
    input stream_pin_endpoint4_drained,
    input stream_pin_endpoint4_valid,
    output stream_pin_endpoint4_ready,
    output stream_pin_endpoint4_reserved,
    output stream_pin_endpoint4_quota,
    output stream_pin_endpoint4_enqueue,
    output stream_pin_endpoint4_release,
    output stream_pin_endpoint4_publication,
    output [31:0] stream_pin_endpoint4_field0,
    output [31:0] stream_pin_endpoint4_field1,
    output [31:0] stream_pin_endpoint4_field2,
    output [31:0] stream_pin_endpoint4_field3,
    output [31:0] stream_pin_endpoint4_field4,
    output [31:0] stream_pin_endpoint4_field5,
    output [31:0] stream_pin_endpoint4_field6,
    output [31:0] stream_pin_endpoint4_field7,
    output [31:0] stream_pin_endpoint4_field8,
    output [31:0] stream_pin_endpoint4_field9,
    input stream_pin_endpoint5_available,
    input stream_pin_endpoint5_handshake,
    output stream_pin_endpoint5_consume,
    input stream_pin_endpoint5_drained,
    input stream_pin_endpoint5_valid,
    output stream_pin_endpoint5_ready,
    output stream_pin_endpoint5_reserved,
    output stream_pin_endpoint5_quota,
    output stream_pin_endpoint5_enqueue,
    output stream_pin_endpoint5_release,
    output stream_pin_endpoint5_publication,
    output [23:0] stream_pin_endpoint5_field0,
    output [23:0] stream_pin_endpoint5_field1,
    output [23:0] stream_pin_endpoint5_field2,
    output [23:0] stream_pin_endpoint5_field3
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
    string siderix_stream_commands;
    string siderix_stream_elements;
    string siderix_stream_prach_elements;
    string siderix_stream_loaded;
    string siderix_stream_ordered;
    string siderix_stream_selected;
    `endif
    // M14 kernel interface contract:
//   param `commands` (in, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `commands`
//   param `elements` (in, stream [48b, 2 field(s), 6B storage], axis, data=48b) → stream `elements`
//   param `prach_elements` (in, stream [48b, 2 field(s), 6B storage], axis, data=48b) → stream `prach_elements`
//   param `loaded` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `loaded`
//   param `ordered` (out, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `ordered`
//   param `selected` (out, stream [96b, 4 field(s), 12B storage], axis, data=96b) → stream `selected`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg launch_seen_q = 1'd0;
reg blk41000001_r0_token_q = 1'd0;
reg blk41000002_r0_token_q = 1'd0;
reg blk41000003_r0_token_q = 1'd0;
reg blk41000006_r0_token_q = 1'd0;
reg blk41000009_r0_token_q = 1'd0;
reg blk41000010_r0_token_q = 1'd0;
reg blk41000011_r0_first_q = 1'd1;
reg blk41000011_r0_token_q = 1'd0;
reg [2:0] blk41000011_tok_r0 = 3'd1;
reg blk41000012_r0_token_q = 1'd0;
reg blk41000013_r0_first_q = 1'd1;
reg blk41000013_r0_token_q = 1'd0;
reg [1:0] blk41000013_tok_r0 = 2'd1;
reg blk41000014_r0_first_q = 1'd1;
reg blk41000014_r0_token_q = 1'd0;
reg [1:0] blk41000014_tok_r0 = 2'd1;
reg blk41000015_r0_token_q = 1'd0;
reg stream_capture_b3_c0_p0_full_r0 = 1'd0;
reg stream_capture_b3_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg [1:0] input_home_p1_count = 2'd0;
reg [23:0] input_home_p1_f0_r0 = 24'd0;
reg [23:0] input_home_p1_f0_r1 = 24'd0;
reg [23:0] input_home_p1_f1_r0 = 24'd0;
reg [23:0] input_home_p1_f1_r1 = 24'd0;
reg endpoint1_ready_q = 1'd0;
reg [1:0] input_home_p2_count = 2'd0;
reg [23:0] input_home_p2_f0_r0 = 24'd0;
reg [23:0] input_home_p2_f0_r1 = 24'd0;
reg [23:0] input_home_p2_f1_r0 = 24'd0;
reg [23:0] input_home_p2_f1_r1 = 24'd0;
reg endpoint2_ready_q = 1'd0;
reg scalar_stage_r0 = 1'd0;
reg capture_b11_c0_s32_enable_source_physical0_valid_q = 1'd0;
reg capture_b11_c0_s35_enable_source_physical0_valid_q = 1'd0;
reg capture_b11_c1_s6_enable_source_physical0_valid_q = 1'd0;
reg capture_b11_c1_s7_enable_source_physical0_valid_q = 1'd0;
wire blk41000001_r0_live = blk41000001_r0_token_q;
wire blk41000002_r0_live = blk41000002_r0_token_q;
wire blk41000003_r0_live = blk41000003_r0_token_q;
wire blk41000003_r0_c0_active = (blk41000003_r0_live & (!scalar_stage_r0));
wire blk41000003_r0_c1_active = (blk41000003_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk41000003_r0_c2_active = (blk41000003_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk41000003_r0_c0_commit;
wire [2:0] blk41000003_commit = {blk41000003_r0_c2_active, blk41000003_r0_c1_active, blk41000003_r0_c0_commit};
wire blk41000003_c1_branch_use_e1;
wire blk41000003_c1_branch_0f_use_e1;
wire blk41000003_c1_branch_1t_use_e1;
wire blk41000003_c1_branch_1f_use_e1;
wire blk41000006_r0_live = blk41000006_r0_token_q;
wire blk41000006_r0_c0_commit = (blk41000006_r0_live & stream_pin_endpoint4_available);
wire blk41000006_c0_branch_use_e0;
wire blk41000009_r0_live = blk41000009_r0_token_q;
wire blk41000010_r0_live = blk41000010_r0_token_q;
wire [1:0] blk41000010_commit = {1'd0, blk41000010_r0_live};
wire [31:0] direct_out_b41000010_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b41000010_c0_s1_use_e0_exclude_c0_s1;
wire [31:0] direct_out_b41000010_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b41000010_c0_s0_use_e0_exclude_c0_s0 - direct_out_b41000010_c0_s1_use_e0_exclude_c0_s1);
wire [31:0] direct_out_b41000010_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b41000010_c0_s2_use_e0_exclude_c0_s2 | 32'd8);
wire blk41000011_r0_live = blk41000011_r0_token_q;
wire blk41000011_r0_c0_active = (blk41000011_r0_live & (((blk41000011_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk41000011_r0_c1_active = (blk41000011_r0_live & (((blk41000011_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk41000011_r0_c2_active = (blk41000011_r0_live & (((blk41000011_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk41000011_r0_c3_active = (blk41000011_r0_live & (((blk41000011_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk41000011_r0_c2_commit = (blk41000011_r0_c2_active & stream_pin_endpoint5_available);
wire [3:0] blk41000011_commit = {blk41000011_r0_c3_active, blk41000011_r0_c2_commit, blk41000011_r0_c1_active, blk41000011_r0_c0_active};
wire blk41000011_r0_step = (blk41000011_r0_live & ((!blk41000011_r0_c2_active) | stream_pin_endpoint5_available));
wire [4:0] initial_r4115_read;
wire [4:0] direct_out_b41000011_c0_s0_use_e0_exclude_c0_s0 = (initial_r4115_read + 5'd30);
wire [3:0] direct_out_b41000011_c0_s1_use_e0_exclude_c0_s1 = (initial_r4115_read[3:0] + 4'd11);
wire [30:0] direct_out_b41000011_c0_s2_use_e0_exclude_c0_s2 = ({{27{1'b0}}, direct_out_b41000011_c0_s1_use_e0_exclude_c0_s1} >> 1);
wire direct_out_b41000011_c0_s3_use_e0_exclude_c0_s3 = direct_out_b41000011_c0_s2_use_e0_exclude_c0_s2[0];
wire [1:0] direct_out_b41000011_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b41000011_c0_s3_use_e0_exclude_c0_s3 ? 2'd3 : 2'd1);
wire [3:0] direct_out_b41000011_c0_s5_use_e0_exclude_c0_s5 = (initial_r4115_read[3:0] + 4'd10);
wire [30:0] direct_out_b41000011_c0_s6_use_e0_exclude_c0_s6 = ({{27{1'b0}}, direct_out_b41000011_c0_s5_use_e0_exclude_c0_s5} >> 1);
wire direct_out_b41000011_c0_s7_use_e0_exclude_c0_s7 = direct_out_b41000011_c0_s6_use_e0_exclude_c0_s6[0];
wire [31:0] direct_out_b41000011_c0_s8_use_e0_exclude_c0_s8;
wire [27:0] direct_out_b41000011_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b41000011_c0_s8_use_e0_exclude_c0_s8 >> 4);
wire [29:0] direct_out_b41000011_c0_s10_use_e0_exclude_c0_s10 = ({{26{1'b0}}, direct_out_b41000011_c0_s5_use_e0_exclude_c0_s5} >> 2);
wire direct_out_b41000011_c0_s11_use_e0_exclude_c0_s11 = direct_out_b41000011_c0_s10_use_e0_exclude_c0_s10[0];
wire [31:0] direct_out_b41000011_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b41000011_c0_s11_use_e0_exclude_c0_s11 ? {{4{1'b0}}, direct_out_b41000011_c0_s9_use_e0_exclude_c0_s9} : direct_out_b41000011_c0_s8_use_e0_exclude_c0_s8);
wire [29:0] direct_out_b41000011_c0_s14_use_e0_exclude_c0_s14 = ({{26{1'b0}}, direct_out_b41000011_c0_s1_use_e0_exclude_c0_s1} >> 2);
wire direct_out_b41000011_c0_s15_use_e0_exclude_c0_s15 = direct_out_b41000011_c0_s14_use_e0_exclude_c0_s14[0];
wire [30:0] direct_out_b41000011_c0_s17_use_e0_exclude_c0_s17;
wire [23:0] direct_out_b41000011_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b41000011_c0_s12_use_e0_exclude_c0_s12 >> 8);
wire [28:0] direct_out_b41000011_c0_s19_use_e0_exclude_c0_s19 = ({{25{1'b0}}, direct_out_b41000011_c0_s1_use_e0_exclude_c0_s1} >> 3);
wire direct_out_b41000011_c0_s20_use_e0_exclude_c0_s20 = direct_out_b41000011_c0_s19_use_e0_exclude_c0_s19[0];
wire [22:0] direct_out_b41000011_c0_s21_use_e0_exclude_c0_s21 = ({{1{1'b0}}, direct_out_b41000011_c0_s17_use_e0_exclude_c0_s17} >> 8);
wire [30:0] direct_out_b41000011_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b41000011_c0_s20_use_e0_exclude_c0_s20 ? {{8{1'b0}}, direct_out_b41000011_c0_s21_use_e0_exclude_c0_s21} : direct_out_b41000011_c0_s17_use_e0_exclude_c0_s17);
wire [28:0] direct_out_b41000011_c0_s23_use_e0_exclude_c0_s23 = ({{25{1'b0}}, direct_out_b41000011_c0_s5_use_e0_exclude_c0_s5} >> 3);
wire direct_out_b41000011_c0_s24_use_e0_exclude_c0_s24 = direct_out_b41000011_c0_s23_use_e0_exclude_c0_s23[0];
wire [31:0] direct_out_b41000011_c0_s25_use_e0_exclude_c0_s25 = (direct_out_b41000011_c0_s24_use_e0_exclude_c0_s24 ? {{8{1'b0}}, direct_out_b41000011_c0_s18_use_e0_exclude_c0_s18} : direct_out_b41000011_c0_s12_use_e0_exclude_c0_s12);
wire direct_out_b41000011_c0_s26_use_e0_exclude_c0_s26 = direct_out_b41000011_c0_s22_use_e0_exclude_c0_s22[0];
wire direct_out_b41000011_c0_s27_use_e0_exclude_c0_s27 = direct_out_b41000011_c0_s25_use_e0_exclude_c0_s25[0];
wire direct_out_b41000011_c0_s28_use_e0_exclude_c0_s28 = (1'd0 - direct_out_b41000011_c0_s26_use_e0_exclude_c0_s26);
wire direct_out_b41000011_c0_s29_use_e0_exclude_c0_s29 = (1'd0 - direct_out_b41000011_c0_s27_use_e0_exclude_c0_s27);
wire [31:0] direct_out_b41000011_c0_s30_use_e0_exclude_c0_s30;
wire [29:0] direct_out_b41000011_c0_s31_use_e0_exclude_c0_s31 = (direct_out_b41000011_c0_s30_use_e0_exclude_c0_s30 >> 2);
wire [31:0] direct_out_b41000011_c0_s33_use_e0_exclude_c0_s33;
wire [29:0] direct_out_b41000011_c0_s34_use_e0_exclude_c0_s34 = (direct_out_b41000011_c0_s33_use_e0_exclude_c0_s33 >> 2);
wire [31:0] direct_out_b41000011_c0_s37_use_e0_exclude_c0_s37;
wire [29:0] direct_out_b41000011_c0_s38_use_e0_exclude_c0_s38 = (direct_out_b41000011_c0_s37_use_e0_exclude_c0_s37 >> 2);
wire [31:0] direct_out_b41000011_c1_s0_use_e1_exclude_c1_s0;
wire [17:0] direct_out_b41000011_c1_s1_use_e1_exclude_c1_s1 = $unsigned($signed(direct_out_b41000011_c1_s0_use_e1_exclude_c1_s0) >>> 14);
wire [17:0] direct_out_b41000011_c1_s2_use_e1_exclude_c1_s2;
wire [31:0] direct_out_b41000011_c1_s3_use_e1_exclude_c1_s3;
wire [17:0] direct_out_b41000011_c1_s4_use_e1_exclude_c1_s4 = $unsigned($signed(direct_out_b41000011_c1_s3_use_e1_exclude_c1_s3) >>> 14);
wire [17:0] direct_out_b41000011_c1_s5_use_e1_exclude_c1_s5;
wire [31:0] direct_out_b41000011_c2_s0_use_e2_exclude_c2_s0;
wire [17:0] direct_out_b41000011_c2_s1_use_e2_exclude_c2_s1 = $unsigned($signed(direct_out_b41000011_c2_s0_use_e2_exclude_c2_s0) >>> 14);
wire [17:0] direct_out_b41000011_c2_s2_use_e2_exclude_c2_s2;
wire [31:0] direct_out_b41000011_c2_s3_use_e2_exclude_c2_s3;
wire [17:0] direct_out_b41000011_c2_s4_use_e2_exclude_c2_s4 = $unsigned($signed(direct_out_b41000011_c2_s3_use_e2_exclude_c2_s3) >>> 14);
wire [17:0] direct_out_b41000011_c2_s5_use_e2_exclude_c2_s5;
wire blk41000011_c2_branch_use_e2;
wire blk41000012_r0_live = blk41000012_r0_token_q;
wire blk41000012_r0_c0_commit = (blk41000012_r0_live & stream_pin_endpoint3_available);
wire blk41000013_r0_live = blk41000013_r0_token_q;
wire blk41000013_r0_c0_active = (blk41000013_r0_live & (((blk41000013_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk41000013_r0_c1_active = (blk41000013_r0_live & (((blk41000013_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk41000013_r0_c2_active = (blk41000013_r0_live & (((blk41000013_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk41000013_r0_c0_commit;
wire blk41000013_r0_c1_commit;
wire [2:0] blk41000013_commit = {blk41000013_r0_c2_active, blk41000013_r0_c1_commit, blk41000013_r0_c0_commit};
wire [10:0] initial_r4119_read;
wire [10:0] direct_out_b41000013_c0_s0_use_e0_exclude_c0_s0 = (initial_r4119_read + 11'd16);
wire [8:0] direct_out_b41000013_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, initial_r4119_read} >> 2);
wire [10:0] direct_out_b41000013_c0_s3_use_e0_exclude_c0_s3 = (initial_r4119_read + 11'd4);
wire [8:0] direct_out_b41000013_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, direct_out_b41000013_c0_s3_use_e0_exclude_c0_s3} >> 2);
wire [10:0] direct_out_b41000013_c0_s6_use_e0_exclude_c0_s6 = (initial_r4119_read + 11'd8);
wire [8:0] direct_out_b41000013_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b41000013_c0_s6_use_e0_exclude_c0_s6} >> 2);
wire [10:0] direct_out_b41000013_c0_s8_use_e0_exclude_c0_s8 = (initial_r4119_read + 11'd12);
wire [8:0] direct_out_b41000013_c0_s9_use_e0_exclude_c0_s9 = ({{1{1'b0}}, direct_out_b41000013_c0_s8_use_e0_exclude_c0_s8} >> 2);
wire blk41000013_c1_branch_use_e1;
wire blk41000014_r0_live = blk41000014_r0_token_q;
wire blk41000014_r0_c0_active = (blk41000014_r0_live & (((blk41000014_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk41000014_r0_c1_active = (blk41000014_r0_live & (((blk41000014_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk41000014_r0_c2_active = (blk41000014_r0_live & (((blk41000014_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk41000014_r0_c0_commit;
wire blk41000014_r0_c1_commit;
wire [2:0] blk41000014_commit = {blk41000014_r0_c2_active, blk41000014_r0_c1_commit, blk41000014_r0_c0_commit};
wire [10:0] initial_r4121_read;
wire [10:0] direct_out_b41000014_c0_s0_use_e0_exclude_c0_s0 = (initial_r4121_read + 11'd2047);
wire [14:0] initial_r4122_read;
wire [14:0] direct_out_b41000014_c0_s1_use_e0_exclude_c0_s1 = (initial_r4122_read + 15'd32760);
wire [12:0] direct_out_b41000014_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b41000014_c0_s1_use_e0_exclude_c0_s1} >> 2);
wire [14:0] direct_out_b41000014_c0_s4_use_e0_exclude_c0_s4 = (initial_r4122_read + 15'd32764);
wire [12:0] direct_out_b41000014_c0_s5_use_e0_exclude_c0_s5 = ({{1{1'b0}}, direct_out_b41000014_c0_s4_use_e0_exclude_c0_s4} >> 2);
wire [12:0] direct_out_b41000014_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, initial_r4122_read} >> 2);
wire [14:0] direct_out_b41000014_c0_s8_use_e0_exclude_c0_s8 = (initial_r4122_read + 15'd4);
wire [12:0] direct_out_b41000014_c0_s9_use_e0_exclude_c0_s9 = ({{1{1'b0}}, direct_out_b41000014_c0_s8_use_e0_exclude_c0_s8} >> 2);
wire [14:0] direct_out_b41000014_c0_s10_use_e0_exclude_c0_s10 = (initial_r4122_read + 15'd16);
wire blk41000014_c1_branch_use_e1;
wire blk41000015_r0_live = blk41000015_r0_token_q;
wire blk41000015_r0_c0_commit = (blk41000015_r0_live & stream_pin_endpoint3_available);
wire blk41000003_r0_take_0 = (blk41000003_r0_c1_active & blk41000003_c1_branch_use_e1);
wire blk41000003_r0_take_1 = ((blk41000003_r0_c1_active & blk41000003_c1_branch_0f_use_e1) & blk41000003_c1_branch_1t_use_e1);
wire blk41000003_r0_take_2 = ((blk41000003_r0_c1_active & blk41000003_c1_branch_0f_use_e1) & blk41000003_c1_branch_1f_use_e1);
wire blk41000006_r0_take_0 = (blk41000006_r0_c0_commit & blk41000006_c0_branch_use_e0);
wire blk41000006_r0_take_1 = (blk41000006_r0_c0_commit & (!blk41000006_c0_branch_use_e0));
wire blk41000011_r0_take_0 = (blk41000011_r0_c2_commit & blk41000011_c2_branch_use_e2);
wire blk41000011_r0_take_1 = (blk41000011_r0_c2_commit & (!blk41000011_c2_branch_use_e2));
wire blk41000013_r0_take_0 = (blk41000013_r0_c1_commit & blk41000013_c1_branch_use_e1);
wire blk41000013_r0_take_1 = (blk41000013_r0_c1_commit & (!blk41000013_c1_branch_use_e1));
wire blk41000014_r0_take_0 = (blk41000014_r0_c1_commit & blk41000014_c1_branch_use_e1);
wire blk41000014_r0_take_1 = (blk41000014_r0_c1_commit & (!blk41000014_c1_branch_use_e1));
wire blk41000001_r0_arrive = (blk41000012_r0_c0_commit | blk41000015_r0_c0_commit);
wire blk41000003_r0_arrive = (blk41000001_r0_live | blk41000009_r0_live);
wire blk41000003_r0_reset = ((blk41000001_r0_live | blk41000009_r0_live) | ((blk41000003_r0_take_0 | blk41000003_r0_take_1) | blk41000003_r0_take_2));
wire blk41000011_r0_first = blk41000011_r0_first_q;
wire blk41000011_r0_reset = ((blk41000010_r0_live | blk41000011_r0_take_1) | blk41000011_r0_take_0);
wire blk41000013_r0_first = (blk41000013_r0_first_q | blk41000003_r0_take_0);
wire blk41000013_r0_reset = ((blk41000003_r0_take_0 | blk41000013_r0_take_1) | blk41000013_r0_take_0);
wire blk41000014_r0_first = (blk41000014_r0_first_q | blk41000003_r0_take_2);
wire blk41000014_r0_reset = ((blk41000003_r0_take_2 | blk41000014_r0_take_0) | blk41000014_r0_take_1);
wire stream_capture_b3_c0_p0_take_r0;
wire stream_capture_b3_c0_p0_ready_r0 = (stream_capture_b3_c0_p0_full_r0 | stream_capture_b3_c0_p0_take_r0);
wire stream_capture_b3_c0_p0_write = ((blk41000003_r0_c0_commit & (!(stream_capture_b3_c0_p0_full_r0 | stream_capture_b3_c0_p0_take_r0))) | stream_capture_b3_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire input_home_p1_pop = (blk41000014_r0_c0_commit | blk41000014_r0_c1_commit);
wire input_home_p1_present = (|input_home_p1_count);
wire [1:0] input_home_p1_remaining = (input_home_p1_count - {{1{1'b0}}, input_home_p1_pop});
wire [23:0] input_home_p1_head0 = input_home_p1_f0_r0;
wire [23:0] input_home_p1_head1 = input_home_p1_f1_r0;
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_valid = (input_home_p1_present | stream_pin_endpoint1_peer);
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire input_home_p2_pop = (blk41000013_r0_c0_commit | blk41000013_r0_c1_commit);
wire input_home_p2_present = (|input_home_p2_count);
wire [1:0] input_home_p2_remaining = (input_home_p2_count - {{1{1'b0}}, input_home_p2_pop});
wire [23:0] input_home_p2_head0 = input_home_p2_f0_r0;
wire [23:0] input_home_p2_head1 = input_home_p2_f1_r0;
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_valid = (input_home_p2_present | stream_pin_endpoint2_peer);
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire endpoint3_quota = (blk41000012_r0_live | blk41000015_r0_live);
wire [31:0] stream_payload_b6_c0_p4_r0_f0;
wire [31:0] stream_payload_b6_c0_p4_r0_f1;
wire [31:0] stream_payload_b6_c0_p4_r0_f2;
wire [31:0] stream_payload_b6_c0_p4_r0_f3;
wire [31:0] stream_payload_b6_c0_p4_r0_f4;
wire [31:0] stream_payload_b6_c0_p4_r0_f5;
wire [31:0] stream_payload_b6_c0_p4_r0_f6;
wire [31:0] stream_payload_b6_c0_p4_r0_f7;
wire [31:0] stream_payload_b6_c0_p4_r0_f8;
wire [31:0] stream_payload_b6_c0_p4_r0_f9;
wire [23:0] stream_payload_b11_c2_p5_r0_f0;
wire [23:0] stream_payload_b11_c2_p5_r0_f1;
wire [23:0] stream_payload_b11_c2_p5_r0_f2;
wire [23:0] stream_payload_b11_c2_p5_r0_f3;
wire capture_b11_c0_s28_enable_source_issue = blk41000011_commit[0];
wire capture_b11_c0_s29_enable_source_issue = blk41000011_commit[0];
wire capture_b11_c0_s36_enable_source_issue = blk41000011_commit[0];
wire capture_b11_c0_s38_enable_source_issue = blk41000011_commit[0];
wire capture_b11_c0_s32_enable_source_issue = blk41000011_commit[0];
wire capture_b11_c0_s32_enable_source_physical0_valid = capture_b11_c0_s32_enable_source_physical0_valid_q;
wire capture_b11_c0_s35_enable_source_issue = blk41000011_commit[0];
wire capture_b11_c0_s35_enable_source_physical0_valid = capture_b11_c0_s35_enable_source_physical0_valid_q;
wire capture_b11_c1_s8_enable_source_issue = blk41000011_commit[1];
wire capture_b11_c1_s9_enable_source_issue = blk41000011_commit[1];
wire capture_b11_c1_s6_enable_source_issue = blk41000011_commit[1];
wire capture_b11_c1_s6_enable_source_physical0_valid = capture_b11_c1_s6_enable_source_physical0_valid_q;
wire capture_b11_c1_s7_enable_source_issue = blk41000011_commit[1];
wire capture_b11_c1_s7_enable_source_physical0_valid = capture_b11_c1_s7_enable_source_physical0_valid_q;
wire capture_b13_c0_s7_enable_source_issue = blk41000013_commit[0];
wire capture_b13_c0_s9_enable_source_issue = blk41000013_commit[0];
wire capture_b14_c0_s7_enable_source_issue = blk41000014_commit[0];
wire capture_b14_c0_s9_enable_source_issue = blk41000014_commit[0];
wire [31:0] blk41000003_write_1_0_4098_data = stream_pin_endpoint0_ingress0[31:0];
wire [31:0] blk41000003_write_1_0_4134_data = stream_pin_endpoint0_ingress1[31:0];
wire [31:0] blk41000003_write_1_0_4135_data = stream_pin_endpoint0_ingress2[31:0];
wire [31:0] blk41000003_write_1_0_4136_data = stream_pin_endpoint0_ingress3[31:0];
wire [31:0] blk41000003_write_1_0_4137_data = stream_pin_endpoint0_ingress4[31:0];
wire [31:0] blk41000003_write_1_0_4138_data = stream_pin_endpoint0_ingress5[31:0];
wire [31:0] blk41000003_write_1_0_4139_data = stream_pin_endpoint0_ingress6[31:0];
wire [31:0] blk41000003_write_1_0_4140_data = stream_pin_endpoint0_ingress7[31:0];
wire [31:0] blk41000003_write_1_0_4141_data = stream_pin_endpoint0_ingress8[31:0];
wire [31:0] blk41000003_write_1_0_4142_data = stream_pin_endpoint0_ingress9[31:0];
wire [17:0] blk41000013_write_1_0_4146_data = input_home_p2_head0[17:0];
wire [17:0] blk41000013_write_1_0_4145_data = input_home_p2_head1[17:0];
wire [17:0] blk41000013_write_1_1_4147_data = input_home_p2_head0[17:0];
wire [17:0] blk41000013_write_1_1_4144_data = input_home_p2_head1[17:0];
wire [17:0] blk41000014_write_1_0_4161_data = input_home_p1_head0[17:0];
wire [17:0] blk41000014_write_1_0_4160_data = input_home_p1_head1[17:0];
wire [17:0] blk41000014_write_1_1_4162_data = input_home_p1_head0[17:0];
wire [17:0] blk41000014_write_1_1_4159_data = input_home_p1_head1[17:0];
wire fu_c0_int_addsub__w18__s18__s18__VLUT18_0_ce_drive = (blk41000011_r0_live & blk41000011_r0_c1_active);
wire [17:0] fu_c0_int_addsub__w18__s18__s18__VLUT18_2_a_drive = ((blk41000011_r0_live & blk41000011_r0_c2_active) ? direct_out_b41000011_c2_s2_use_e2_exclude_c2_s2 : 18'd0);
wire fu_c0_int_addsub__w18__s18__s18__VLUT18_2_ce_drive = (blk41000011_r0_live & blk41000011_r0_c2_commit);
wire [17:0] fu_c0_int_addsub__w18__s18__s18__VLUT18_3_a_drive = ((blk41000011_r0_live & blk41000011_r0_c2_active) ? direct_out_b41000011_c2_s5_use_e2_exclude_c2_s5 : 18'd0);
wire [31:0] fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_p0_arm0;
wire fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_p1_arm0 = {((({{3{1'b0}}, direct_out_b41000011_c0_s4_use_e0_exclude_c0_s4} >> 32'd1) & 1'b1) != 1'b0)};
wire fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_ce_drive = (blk41000011_r0_live & blk41000011_r0_c0_active);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [31:0] arch_r4098;
initial arch_r4098 = 0;
reg [10:0] arch_r4110;
initial arch_r4110 = 0;
reg [4:0] arch_r4115;
initial arch_r4115 = 0;
reg [31:0] arch_r4116;
initial arch_r4116 = 0;
reg [10:0] arch_r4119;
initial arch_r4119 = 0;
reg [10:0] arch_r4121;
initial arch_r4121 = 0;
reg [14:0] arch_r4122;
initial arch_r4122 = 0;
reg [31:0] arch_r4134;
initial arch_r4134 = 0;
reg [31:0] arch_r4135;
initial arch_r4135 = 0;
reg [31:0] arch_r4136;
initial arch_r4136 = 0;
reg [31:0] arch_r4137;
initial arch_r4137 = 0;
reg [31:0] arch_r4138;
initial arch_r4138 = 0;
reg [31:0] arch_r4139;
initial arch_r4139 = 0;
reg [31:0] arch_r4140;
initial arch_r4140 = 0;
reg [31:0] arch_r4141;
initial arch_r4141 = 0;
reg [31:0] arch_r4142;
initial arch_r4142 = 0;
reg [17:0] arch_r4144;
initial arch_r4144 = 0;
reg [17:0] arch_r4145;
initial arch_r4145 = 0;
reg [17:0] arch_r4146;
initial arch_r4146 = 0;
reg [17:0] arch_r4147;
initial arch_r4147 = 0;
reg [17:0] arch_r4159;
initial arch_r4159 = 0;
reg [17:0] arch_r4160;
initial arch_r4160 = 0;
reg [17:0] arch_r4161;
initial arch_r4161 = 0;
reg [17:0] arch_r4162;
initial arch_r4162 = 0;
reg [29:0] arch_r4221;
initial arch_r4221 = 0;
wire [4:0] arch_r4117 = arch_r4115;
wire [10:0] arch_r4120 = arch_r4119;
wire [10:0] arch_r4123 = arch_r4121;

// FU c0.int_addsub__w18__s18__s18__VLUT18[0]
wire [17:0] fu_c0_int_addsub__w18__s18__s18__VLUT18_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w18__s18__s18__VLUT18_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w18__s18__s18__VLUT18_0_ce_drive),
    .sel(2'd3),
    .a(direct_out_b41000011_c1_s2_use_e1_exclude_c1_s2),
    .b(18'd0),
    .y(fu_c0_int_addsub__w18__s18__s18__VLUT18_0_y)
);

// FU c0.int_addsub__w18__s18__s18__VLUT18[1]
wire [17:0] fu_c0_int_addsub__w18__s18__s18__VLUT18_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w18__s18__s18__VLUT18_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w18__s18__s18__VLUT18_0_ce_drive),
    .sel(2'd3),
    .a(direct_out_b41000011_c1_s5_use_e1_exclude_c1_s5),
    .b(18'd0),
    .y(fu_c0_int_addsub__w18__s18__s18__VLUT18_1_y)
);

// FU c0.int_addsub__w18__s18__s18__VLUT18[2]
wire [17:0] fu_c0_int_addsub__w18__s18__s18__VLUT18_2_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w18__s18__s18__VLUT18_2 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w18__s18__s18__VLUT18_2_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w18__s18__s18__VLUT18_2_a_drive),
    .b(18'd0),
    .y(fu_c0_int_addsub__w18__s18__s18__VLUT18_2_y)
);

// FU c0.int_addsub__w18__s18__s18__VLUT18[3]
wire [17:0] fu_c0_int_addsub__w18__s18__s18__VLUT18_3_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w18__s18__s18__VLUT18_3 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w18__s18__s18__VLUT18_2_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w18__s18__s18__VLUT18_3_a_drive),
    .b(18'd0),
    .y(fu_c0_int_addsub__w18__s18__s18__VLUT18_3_y)
);

// FU c0.int_shift__w32__s32__u1__a5f1p1__VLUT72[0]
wire [31:0] fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(32),
    .SHIFT_W(5),
    .OUT_WIDTH(32),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(2),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_ce_drive),
    .sel(2'd1),
    .a(fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_p0_arm0),
    .shamt({1'b0, 1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_p1_arm0) >> 0), 1'b1}),
    .y(fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_y)
);

wire [17:0] rescaled_b41000011_c1_s8 = $unsigned($signed(fu_c0_int_addsub__w18__s18__s18__VLUT18_0_y));
wire [17:0] rescaled_b41000011_c1_s9 = $unsigned($signed(fu_c0_int_addsub__w18__s18__s18__VLUT18_1_y));
wire [17:0] rescaled_b41000011_c2_s6 = $unsigned($signed(fu_c0_int_addsub__w18__s18__s18__VLUT18_2_y));
wire [17:0] rescaled_b41000011_c2_s7 = $unsigned($signed(fu_c0_int_addsub__w18__s18__s18__VLUT18_3_y));
// bank_0 (8192 words × 18 bits)
wire bank_0_p0_en;
wire bank_0_p0_we;
wire [12:0] bank_0_p0_addr;
wire signed [17:0] bank_0_p0_wdata;
wire signed [17:0] bank_0_p0_rdata;
wire bank_0_p1_en;
wire bank_0_p1_we;
wire [12:0] bank_0_p1_addr;
wire signed [17:0] bank_0_p1_wdata;
wire signed [17:0] bank_0_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(18), .ADDR_W(13), .DEPTH(8192), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(18), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_0 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_0_p0_en),
    .p0_we(bank_0_p0_we),
    .p0_addr(bank_0_p0_addr[12:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_0_p0_wdata[17:0]),
    .p0_rdata(bank_0_p0_rdata),
    .p1_en(bank_0_p1_en),
    .p1_we(bank_0_p1_we),
    .p1_addr(bank_0_p1_addr[12:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_0_p1_wdata[17:0]),
    .p1_rdata(bank_0_p1_rdata)
);

// Registered-read memory load pipeline
wire signed [31:0] mem_ld_k0_p0_w32s = {{14{bank_0_p0_rdata[17]}}, bank_0_p0_rdata};
wire signed [31:0] mem_ld_k0_p1_w32s = {{14{bank_0_p1_rdata[17]}}, bank_0_p1_rdata};

// Producer-qualified local completion-value registers
reg lreg_b41000011_c0_s28_28;
reg lreg_b41000011_c0_s29_29;
reg [17:0] lreg_b41000011_c0_s32_32;
wire [17:0] lreg_b41000011_c0_s32_32_read_capture_b11_c0_s32_row_read_e1_age1_r0;
reg [17:0] lreg_b41000011_c0_s35_35;
wire [17:0] lreg_b41000011_c0_s35_35_read_capture_b11_c0_s35_row_read_e1_age1_r0;
reg [29:0] lreg_b41000011_c0_s36_36;
reg [29:0] lreg_b41000011_c0_s38_38;
reg [17:0] lreg_b41000011_c1_s6_6;
wire [17:0] lreg_b41000011_c1_s6_6_read_capture_b11_c1_s6_row_read_e2_age1_r0;
reg [17:0] lreg_b41000011_c1_s7_7;
wire [17:0] lreg_b41000011_c1_s7_7_read_capture_b11_c1_s7_row_read_e2_age1_r0;
reg [17:0] lreg_b41000011_c1_s8_8;
reg [17:0] lreg_b41000011_c1_s9_9;
reg [8:0] lreg_b41000013_c0_s7_7;
reg [8:0] lreg_b41000013_c0_s9_9;
reg [12:0] lreg_b41000014_c0_s7_7;
reg [12:0] lreg_b41000014_c0_s9_9;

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
assign stream_pin_endpoint1_available = endpoint1_valid;
assign stream_pin_endpoint1_handshake = endpoint1_handshake;
assign stream_pin_endpoint1_consume = endpoint1_handshake;
assign stream_pin_endpoint1_drained = 1'd1;
assign stream_pin_endpoint1_valid = endpoint1_valid;
assign stream_pin_endpoint1_ready = endpoint1_ready;
assign stream_pin_endpoint1_field0 = input_home_p1_head0;
assign stream_pin_endpoint1_field1 = input_home_p1_head1;
assign stream_pin_endpoint2_available = endpoint2_valid;
assign stream_pin_endpoint2_handshake = endpoint2_handshake;
assign stream_pin_endpoint2_consume = endpoint2_handshake;
assign stream_pin_endpoint2_drained = 1'd1;
assign stream_pin_endpoint2_valid = endpoint2_valid;
assign stream_pin_endpoint2_ready = endpoint2_ready;
assign stream_pin_endpoint2_field0 = input_home_p2_head0;
assign stream_pin_endpoint2_field1 = input_home_p2_head1;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = 1'd0;
assign stream_pin_endpoint3_quota = endpoint3_quota;
assign stream_pin_endpoint3_enqueue = blk41000001_r0_arrive;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_field0 = 8'd1;
assign stream_pin_endpoint4_consume = 1'd0;
assign stream_pin_endpoint4_ready = 1'd0;
assign stream_pin_endpoint4_reserved = 1'd0;
assign stream_pin_endpoint4_quota = blk41000006_r0_live;
assign stream_pin_endpoint4_enqueue = blk41000006_r0_c0_commit;
assign stream_pin_endpoint4_release = 1'd0;
assign stream_pin_endpoint4_publication = 1'd1;
assign stream_pin_endpoint4_field0 = stream_payload_b6_c0_p4_r0_f0;
assign stream_pin_endpoint4_field1 = stream_payload_b6_c0_p4_r0_f1;
assign stream_pin_endpoint4_field2 = stream_payload_b6_c0_p4_r0_f2;
assign stream_pin_endpoint4_field3 = stream_payload_b6_c0_p4_r0_f3;
assign stream_pin_endpoint4_field4 = stream_payload_b6_c0_p4_r0_f4;
assign stream_pin_endpoint4_field5 = stream_payload_b6_c0_p4_r0_f5;
assign stream_pin_endpoint4_field6 = stream_payload_b6_c0_p4_r0_f6;
assign stream_pin_endpoint4_field7 = stream_payload_b6_c0_p4_r0_f7;
assign stream_pin_endpoint4_field8 = stream_payload_b6_c0_p4_r0_f8;
assign stream_pin_endpoint4_field9 = stream_payload_b6_c0_p4_r0_f9;
assign stream_pin_endpoint5_consume = 1'd0;
assign stream_pin_endpoint5_ready = 1'd0;
assign stream_pin_endpoint5_reserved = 1'd0;
assign stream_pin_endpoint5_quota = blk41000011_r0_c2_active;
assign stream_pin_endpoint5_enqueue = blk41000011_r0_c2_commit;
assign stream_pin_endpoint5_release = 1'd0;
assign stream_pin_endpoint5_publication = 1'd1;
assign stream_pin_endpoint5_field0 = stream_payload_b11_c2_p5_r0_f0;
assign stream_pin_endpoint5_field1 = stream_payload_b11_c2_p5_r0_f1;
assign stream_pin_endpoint5_field2 = stream_payload_b11_c2_p5_r0_f2;
assign stream_pin_endpoint5_field3 = stream_payload_b11_c2_p5_r0_f3;
assign blk41000003_r0_c0_commit = (blk41000003_r0_c0_active & stream_capture_b3_c0_p0_ready_r0);
wire blk41000003_r0_step = (blk41000003_r0_live & ((!blk41000003_r0_c0_active) | stream_capture_b3_c0_p0_ready_r0));
wire [10:0] direct_out_b41000003_c1_s0_use_e1_exclude_c1_s0 = ({{20{arch_r4134[11]}}, arch_r4134[11:0]} >> 1);
assign blk41000003_c1_branch_use_e1 = ($unsigned(arch_r4098) == $unsigned(32'd6));
assign blk41000003_c1_branch_0f_use_e1 = ($unsigned(arch_r4098) != $unsigned(32'd6));
assign blk41000003_c1_branch_1t_use_e1 = ($unsigned(arch_r4098) != $unsigned(32'd4));
assign blk41000003_c1_branch_1f_use_e1 = ($unsigned(arch_r4098) == $unsigned(32'd4));
assign blk41000006_c0_branch_use_e0 = ($unsigned(arch_r4098) == $unsigned(32'd5));
assign direct_out_b41000010_c0_s0_use_e0_exclude_c0_s0 = ({{7{arch_r4135[24]}}, arch_r4135[24:0]} << 7);
assign direct_out_b41000010_c0_s1_use_e0_exclude_c0_s1 = ({{5{arch_r4135[26]}}, arch_r4135[26:0]} << 5);
wire [29:0] direct_out_b41000010_c0_s5_use_e0_exclude_c0_s5 = (arch_r4136 >> 2);
assign initial_r4115_read = (blk41000011_r0_first ? 5'd0 : arch_r4115);
assign direct_out_b41000011_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b41000011_c0_s7_use_e0_exclude_c0_s7 ? {{2{1'b0}}, arch_r4221} : arch_r4136);
wire [26:0] direct_out_b41000011_c0_s16_use_e0_exclude_c0_s16 = ({{1{1'b0}}, fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_y[30:0]} >> 4);
assign direct_out_b41000011_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b41000011_c0_s15_use_e0_exclude_c0_s15 ? {{4{1'b0}}, direct_out_b41000011_c0_s16_use_e0_exclude_c0_s16} : fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_y[30:0]);
assign direct_out_b41000011_c0_s30_use_e0_exclude_c0_s30 = (arch_r4116 + 32'd4294967288);
assign direct_out_b41000011_c0_s33_use_e0_exclude_c0_s33 = (arch_r4116 + 32'd4294967292);
wire [29:0] direct_out_b41000011_c0_s36_use_e0_exclude_c0_s36 = (arch_r4116 >> 2);
assign direct_out_b41000011_c0_s37_use_e0_exclude_c0_s37 = (arch_r4116 + 32'd4);
wire [31:0] direct_out_b41000011_c0_s39_use_e0_exclude_c0_s39 = (arch_r4116 + 32'd16);
assign direct_out_b41000011_c1_s0_use_e1_exclude_c1_s0 = ({{14{lreg_b41000011_c0_s32_32_read_capture_b11_c0_s32_row_read_e1_age1_r0[17]}}, lreg_b41000011_c0_s32_32_read_capture_b11_c0_s32_row_read_e1_age1_r0} << 14);
assign direct_out_b41000011_c1_s2_use_e1_exclude_c1_s2 = (direct_out_b41000011_c1_s1_use_e1_exclude_c1_s1 & {{17{lreg_b41000011_c0_s28_28}}, lreg_b41000011_c0_s28_28});
assign direct_out_b41000011_c1_s3_use_e1_exclude_c1_s3 = ({{14{lreg_b41000011_c0_s35_35_read_capture_b11_c0_s35_row_read_e1_age1_r0[17]}}, lreg_b41000011_c0_s35_35_read_capture_b11_c0_s35_row_read_e1_age1_r0} << 14);
assign direct_out_b41000011_c1_s5_use_e1_exclude_c1_s5 = (direct_out_b41000011_c1_s4_use_e1_exclude_c1_s4 & {{17{lreg_b41000011_c0_s28_28}}, lreg_b41000011_c0_s28_28});
assign direct_out_b41000011_c2_s0_use_e2_exclude_c2_s0 = ({{14{lreg_b41000011_c1_s6_6_read_capture_b11_c1_s6_row_read_e2_age1_r0[17]}}, lreg_b41000011_c1_s6_6_read_capture_b11_c1_s6_row_read_e2_age1_r0} << 14);
assign direct_out_b41000011_c2_s2_use_e2_exclude_c2_s2 = (direct_out_b41000011_c2_s1_use_e2_exclude_c2_s1 & {{17{lreg_b41000011_c0_s29_29}}, lreg_b41000011_c0_s29_29});
assign direct_out_b41000011_c2_s3_use_e2_exclude_c2_s3 = ({{14{lreg_b41000011_c1_s7_7_read_capture_b11_c1_s7_row_read_e2_age1_r0[17]}}, lreg_b41000011_c1_s7_7_read_capture_b11_c1_s7_row_read_e2_age1_r0} << 14);
assign direct_out_b41000011_c2_s5_use_e2_exclude_c2_s5 = (direct_out_b41000011_c2_s4_use_e2_exclude_c2_s4 & {{17{lreg_b41000011_c0_s29_29}}, lreg_b41000011_c0_s29_29});
assign blk41000011_c2_branch_use_e2 = ($unsigned({{27{arch_r4117[4]}}, arch_r4117}) == $unsigned(32'd4294967284));
assign blk41000013_r0_c0_commit = (blk41000013_r0_c0_active & input_home_p2_present);
assign blk41000013_r0_c1_commit = (blk41000013_r0_c1_active & input_home_p2_present);
wire blk41000013_r0_step = ((blk41000013_r0_live & ((!blk41000013_r0_c0_active) | input_home_p2_present)) & ((!blk41000013_r0_c1_active) | input_home_p2_present));
assign initial_r4119_read = (blk41000013_r0_first ? 11'd0 : arch_r4119);
wire [31:0] store_b13_c0_s2_payload_use_e0 = {{{14{blk41000013_write_1_0_4146_data[17]}}, blk41000013_write_1_0_4146_data}};
wire [31:0] store_b13_c0_s5_payload_use_e0 = {{{14{blk41000013_write_1_0_4145_data[17]}}, blk41000013_write_1_0_4145_data}};
wire [31:0] store_b13_c1_s0_payload_use_e1 = {{{14{blk41000013_write_1_1_4147_data[17]}}, blk41000013_write_1_1_4147_data}};
wire [31:0] store_b13_c1_s1_payload_use_e1 = {{{14{blk41000013_write_1_1_4144_data[17]}}, blk41000013_write_1_1_4144_data}};
assign blk41000013_c1_branch_use_e1 = ($unsigned({{21{1'b0}}, arch_r4120}) == $unsigned(32'd1152));
assign blk41000014_r0_c0_commit = (blk41000014_r0_c0_active & input_home_p1_present);
assign blk41000014_r0_c1_commit = (blk41000014_r0_c1_active & input_home_p1_present);
wire blk41000014_r0_step = ((blk41000014_r0_live & ((!blk41000014_r0_c0_active) | input_home_p1_present)) & ((!blk41000014_r0_c1_active) | input_home_p1_present));
assign initial_r4121_read = (blk41000014_r0_first ? arch_r4110 : arch_r4121);
assign initial_r4122_read = (blk41000014_r0_first ? 15'd8 : arch_r4122);
wire [31:0] store_b14_c0_s3_payload_use_e0 = {{{14{blk41000014_write_1_0_4161_data[17]}}, blk41000014_write_1_0_4161_data}};
wire [31:0] store_b14_c0_s6_payload_use_e0 = {{{14{blk41000014_write_1_0_4160_data[17]}}, blk41000014_write_1_0_4160_data}};
wire [31:0] store_b14_c1_s0_payload_use_e1 = {{{14{blk41000014_write_1_1_4162_data[17]}}, blk41000014_write_1_1_4162_data}};
wire [31:0] store_b14_c1_s1_payload_use_e1 = {{{14{blk41000014_write_1_1_4159_data[17]}}, blk41000014_write_1_1_4159_data}};
assign blk41000014_c1_branch_use_e1 = (|{{21{1'b0}}, arch_r4123});
assign stream_capture_b3_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & ((((!((stream_capture_b3_c0_p0_acquired_q | stream_capture_b3_c0_p0_take_r0) & (!blk41000003_r0_arrive))) & (blk41000003_r0_live | blk41000003_r0_arrive)) | (blk41000001_r0_live | blk41000001_r0_arrive)) & (!(((stream_capture_b3_c0_p0_full_r0 | stream_capture_b3_c0_p0_take_r0) & (!(((blk41000003_r0_take_0 | blk41000003_r0_take_2) | blk41000006_r0_take_1) | blk41000011_r0_take_0))) | (stream_capture_b3_c0_p0_full_r0 & stream_capture_b3_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
wire [1:0] input_home_p1_next = ((input_home_p1_count - {{1{1'b0}}, input_home_p1_pop}) + {{1{1'b0}}, endpoint1_handshake});
wire [1:0] input_home_p2_next = ((input_home_p2_count - {{1{1'b0}}, input_home_p2_pop}) + {{1{1'b0}}, endpoint2_handshake});
assign stream_payload_b6_c0_p4_r0_f0 = arch_r4098;
assign stream_payload_b6_c0_p4_r0_f1 = arch_r4134;
assign stream_payload_b6_c0_p4_r0_f2 = arch_r4135;
assign stream_payload_b6_c0_p4_r0_f3 = arch_r4136;
assign stream_payload_b6_c0_p4_r0_f4 = arch_r4137;
assign stream_payload_b6_c0_p4_r0_f5 = arch_r4138;
assign stream_payload_b6_c0_p4_r0_f6 = arch_r4139;
assign stream_payload_b6_c0_p4_r0_f7 = arch_r4140;
assign stream_payload_b6_c0_p4_r0_f8 = arch_r4141;
assign stream_payload_b6_c0_p4_r0_f9 = arch_r4142;
assign stream_payload_b11_c2_p5_r0_f0 = {{6{lreg_b41000011_c1_s8_8[17]}}, lreg_b41000011_c1_s8_8};
assign stream_payload_b11_c2_p5_r0_f1 = {{6{lreg_b41000011_c1_s9_9[17]}}, lreg_b41000011_c1_s9_9};
assign stream_payload_b11_c2_p5_r0_f2 = {{6{rescaled_b41000011_c2_s6[17]}}, rescaled_b41000011_c2_s6};
assign stream_payload_b11_c2_p5_r0_f3 = {{6{rescaled_b41000011_c2_s7[17]}}, rescaled_b41000011_c2_s7};
assign fu_c0_int_shift__w32__s32__u1__a5f1p1__VLUT72_0_p0_arm0 = arch_r4136;
always @(posedge clk) begin
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk41000001_r0_token_q <= 1'd0;
    else blk41000001_r0_token_q <= (((blk41000012_r0_c0_commit | blk41000015_r0_c0_commit) | (blk41000001_r0_token_q & (!blk41000001_r0_live))) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk41000002_r0_token_q <= 1'd0;
    else blk41000002_r0_token_q <= (blk41000011_r0_take_0 | (blk41000002_r0_token_q & (!blk41000002_r0_live)));
    if (!rst_n) blk41000003_r0_token_q <= 1'd0;
    else blk41000003_r0_token_q <= ((blk41000001_r0_live | blk41000009_r0_live) | (blk41000003_r0_token_q & (!((blk41000003_r0_take_0 | blk41000003_r0_take_1) | blk41000003_r0_take_2))));
    if (!rst_n) blk41000006_r0_token_q <= 1'd0;
    else blk41000006_r0_token_q <= (blk41000003_r0_take_1 | (blk41000006_r0_token_q & (!(blk41000006_r0_take_0 | blk41000006_r0_take_1))));
    if (!rst_n) blk41000009_r0_token_q <= 1'd0;
    else blk41000009_r0_token_q <= ((blk41000002_r0_live | blk41000006_r0_take_1) | (blk41000009_r0_token_q & (!blk41000009_r0_live)));
    if (!rst_n) blk41000010_r0_token_q <= 1'd0;
    else blk41000010_r0_token_q <= (blk41000006_r0_take_0 | (blk41000010_r0_token_q & (!blk41000010_r0_live)));
    if (!rst_n) blk41000011_r0_first_q <= 1'd1;
    else blk41000011_r0_first_q <= ((blk41000011_r0_first_q | blk41000010_r0_live) & (!blk41000011_r0_take_1));
    if (!rst_n) blk41000011_r0_token_q <= 1'd0;
    else blk41000011_r0_token_q <= ((blk41000010_r0_live | blk41000011_r0_take_1) | (blk41000011_r0_token_q & (!(blk41000011_r0_take_0 | blk41000011_r0_take_1))));
    if (!rst_n) blk41000011_tok_r0 <= 3'd1;
    else blk41000011_tok_r0 <= (blk41000011_r0_reset ? 3'd1 : ((blk41000011_r0_live & blk41000011_r0_step) ? ((blk41000011_tok_r0 << 1) | (blk41000011_r0_c2_active & (!blk41000011_c2_branch_use_e2))) : blk41000011_tok_r0));
    if (!rst_n) blk41000012_r0_token_q <= 1'd0;
    else blk41000012_r0_token_q <= (blk41000013_r0_take_0 | (blk41000012_r0_token_q & (!blk41000012_r0_c0_commit)));
    if (!rst_n) blk41000013_r0_first_q <= 1'd1;
    else blk41000013_r0_first_q <= ((blk41000013_r0_first_q | blk41000003_r0_take_0) & (!blk41000013_r0_take_1));
    if (!rst_n) blk41000013_r0_token_q <= 1'd0;
    else blk41000013_r0_token_q <= ((blk41000003_r0_take_0 | blk41000013_r0_take_1) | (blk41000013_r0_token_q & (!(blk41000013_r0_take_0 | blk41000013_r0_take_1))));
    if (!rst_n) blk41000013_tok_r0 <= 2'd1;
    else blk41000013_tok_r0 <= (blk41000013_r0_reset ? 2'd1 : ((blk41000013_r0_live & blk41000013_r0_step) ? ((blk41000013_tok_r0 << 1) | (blk41000013_r0_c1_active & (!blk41000013_c1_branch_use_e1))) : blk41000013_tok_r0));
    if (!rst_n) blk41000014_r0_first_q <= 1'd1;
    else blk41000014_r0_first_q <= ((blk41000014_r0_first_q | blk41000003_r0_take_2) & (!blk41000014_r0_take_0));
    if (!rst_n) blk41000014_r0_token_q <= 1'd0;
    else blk41000014_r0_token_q <= ((blk41000003_r0_take_2 | blk41000014_r0_take_0) | (blk41000014_r0_token_q & (!(blk41000014_r0_take_0 | blk41000014_r0_take_1))));
    if (!rst_n) blk41000014_tok_r0 <= 2'd1;
    else blk41000014_tok_r0 <= (blk41000014_r0_reset ? 2'd1 : ((blk41000014_r0_live & blk41000014_r0_step) ? ((blk41000014_tok_r0 << 1) | (blk41000014_r0_c1_active & blk41000014_c1_branch_use_e1)) : blk41000014_tok_r0));
    if (!rst_n) blk41000015_r0_token_q <= 1'd0;
    else blk41000015_r0_token_q <= (blk41000014_r0_take_1 | (blk41000015_r0_token_q & (!blk41000015_r0_c0_commit)));
    if (!rst_n) stream_capture_b3_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b3_c0_p0_full_r0 <= (((stream_capture_b3_c0_p0_full_r0 | stream_capture_b3_c0_p0_take_r0) & (!(((blk41000003_r0_take_0 | blk41000003_r0_take_2) | blk41000006_r0_take_1) | blk41000011_r0_take_0))) | (stream_capture_b3_c0_p0_full_r0 & stream_capture_b3_c0_p0_take_r0));
    if (!rst_n) stream_capture_b3_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b3_c0_p0_acquired_q <= ((stream_capture_b3_c0_p0_acquired_q | stream_capture_b3_c0_p0_take_r0) & (!blk41000003_r0_arrive));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | ((((!((stream_capture_b3_c0_p0_acquired_q | stream_capture_b3_c0_p0_take_r0) & (!blk41000003_r0_arrive))) & (blk41000003_r0_live | blk41000003_r0_arrive)) | (blk41000001_r0_live | blk41000001_r0_arrive)) & (!(((stream_capture_b3_c0_p0_full_r0 | stream_capture_b3_c0_p0_take_r0) & (!(((blk41000003_r0_take_0 | blk41000003_r0_take_2) | blk41000006_r0_take_1) | blk41000011_r0_take_0))) | (stream_capture_b3_c0_p0_full_r0 & stream_capture_b3_c0_p0_take_r0)))));
    if (!rst_n) input_home_p1_count <= 2'd0;
    else input_home_p1_count <= ((input_home_p1_count - {{1{1'b0}}, input_home_p1_pop}) + {{1{1'b0}}, endpoint1_handshake});
    input_home_p1_f0_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress0 : (input_home_p1_pop ? input_home_p1_f0_r1 : input_home_p1_f0_r0));
    input_home_p1_f0_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress0 : input_home_p1_f0_r1);
    input_home_p1_f1_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress1 : (input_home_p1_pop ? input_home_p1_f1_r1 : input_home_p1_f1_r0));
    input_home_p1_f1_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress1 : input_home_p1_f1_r1);
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ($unsigned(input_home_p1_next) < $unsigned(2'd2));
    if (!rst_n) input_home_p2_count <= 2'd0;
    else input_home_p2_count <= ((input_home_p2_count - {{1{1'b0}}, input_home_p2_pop}) + {{1{1'b0}}, endpoint2_handshake});
    input_home_p2_f0_r0 <= ((endpoint2_handshake & (!(|input_home_p2_remaining))) ? stream_pin_endpoint2_ingress0 : (input_home_p2_pop ? input_home_p2_f0_r1 : input_home_p2_f0_r0));
    input_home_p2_f0_r1 <= ((endpoint2_handshake & ($unsigned(input_home_p2_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint2_ingress0 : input_home_p2_f0_r1);
    input_home_p2_f1_r0 <= ((endpoint2_handshake & (!(|input_home_p2_remaining))) ? stream_pin_endpoint2_ingress1 : (input_home_p2_pop ? input_home_p2_f1_r1 : input_home_p2_f1_r0));
    input_home_p2_f1_r1 <= ((endpoint2_handshake & ($unsigned(input_home_p2_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint2_ingress1 : input_home_p2_f1_r1);
    if (!rst_n) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ($unsigned(input_home_p2_next) < $unsigned(2'd2));
    if (!rst_n) scalar_stage_r0 <= 1'd0;
    else scalar_stage_r0 <= (blk41000003_r0_reset ? 1'd0 : ((blk41000003_r0_live & (blk41000003_r0_step & (!blk41000003_r0_c1_active))) ? (scalar_stage_r0 + 1'd1) : scalar_stage_r0));
    if (!rst_n) capture_b11_c0_s32_enable_source_physical0_valid_q <= 1'd0;
    else capture_b11_c0_s32_enable_source_physical0_valid_q <= capture_b11_c0_s32_enable_source_issue;
    if (!rst_n) capture_b11_c0_s35_enable_source_physical0_valid_q <= 1'd0;
    else capture_b11_c0_s35_enable_source_physical0_valid_q <= capture_b11_c0_s35_enable_source_issue;
    if (!rst_n) capture_b11_c1_s6_enable_source_physical0_valid_q <= 1'd0;
    else capture_b11_c1_s6_enable_source_physical0_valid_q <= capture_b11_c1_s6_enable_source_issue;
    if (!rst_n) capture_b11_c1_s7_enable_source_physical0_valid_q <= 1'd0;
    else capture_b11_c1_s7_enable_source_physical0_valid_q <= capture_b11_c1_s7_enable_source_issue;
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, blk41000012_r0_c0_commit} + {{1{1'b0}}, blk41000015_r0_c0_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p3_one_writer");
end
`endif
`endif

wire [17:0] mem_store_b41000013_c0_s2_wdata = store_b13_c0_s2_payload_use_e0[0 +: 18];
wire [17:0] mem_store_b41000013_c0_s5_wdata = store_b13_c0_s5_payload_use_e0[0 +: 18];
wire [17:0] mem_store_b41000013_c1_s0_wdata = store_b13_c1_s0_payload_use_e1[0 +: 18];
wire [17:0] mem_store_b41000013_c1_s1_wdata = store_b13_c1_s1_payload_use_e1[0 +: 18];
wire [17:0] mem_store_b41000014_c0_s3_wdata = store_b14_c0_s3_payload_use_e0[0 +: 18];
wire [17:0] mem_store_b41000014_c0_s6_wdata = store_b14_c0_s6_payload_use_e0[0 +: 18];
wire [17:0] mem_store_b41000014_c1_s0_wdata = store_b14_c1_s0_payload_use_e1[0 +: 18];
wire [17:0] mem_store_b41000014_c1_s1_wdata = store_b14_c1_s1_payload_use_e1[0 +: 18];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk41000011_c0_s32_bank0_en = (blk41000011_r0_live && blk41000011_commit[0]);
wire [12:0] memory_commands_blk41000011_c0_s32_bank0_addr = (direct_out_b41000011_c0_s31_use_e0_exclude_c0_s31 & 13'h1fff);
wire [0:0] memory_commands_blk41000011_c0_s35_bank0_en = (blk41000011_r0_live && blk41000011_commit[0]);
wire [12:0] memory_commands_blk41000011_c0_s35_bank0_addr = (direct_out_b41000011_c0_s34_use_e0_exclude_c0_s34 & 13'h1fff);
wire [0:0] memory_commands_blk41000011_c1_s6_bank0_en = (blk41000011_r0_live && blk41000011_commit[1]);
wire [12:0] memory_commands_blk41000011_c1_s6_bank0_addr = (lreg_b41000011_c0_s36_36 & 13'h1fff);
wire [0:0] memory_commands_blk41000011_c1_s7_bank0_en = (blk41000011_r0_live && blk41000011_commit[1]);
wire [12:0] memory_commands_blk41000011_c1_s7_bank0_addr = (lreg_b41000011_c0_s38_38 & 13'h1fff);
wire [0:0] memory_commands_blk41000013_c0_s2_bank0_en = (blk41000013_r0_live && blk41000013_commit[0]);
wire [12:0] memory_commands_blk41000013_c0_s2_bank0_addr = (direct_out_b41000013_c0_s1_use_e0_exclude_c0_s1 & 13'h1fff);
wire [0:0] memory_commands_blk41000013_c0_s5_bank0_en = (blk41000013_r0_live && blk41000013_commit[0]);
wire [12:0] memory_commands_blk41000013_c0_s5_bank0_addr = (direct_out_b41000013_c0_s4_use_e0_exclude_c0_s4 & 13'h1fff);
wire [0:0] memory_commands_blk41000013_c1_s0_bank0_en = (blk41000013_r0_live && blk41000013_commit[1]);
wire [12:0] memory_commands_blk41000013_c1_s0_bank0_addr = (lreg_b41000013_c0_s7_7 & 13'h1fff);
wire [0:0] memory_commands_blk41000013_c1_s1_bank0_en = (blk41000013_r0_live && blk41000013_commit[1]);
wire [12:0] memory_commands_blk41000013_c1_s1_bank0_addr = (lreg_b41000013_c0_s9_9 & 13'h1fff);
wire [0:0] memory_commands_blk41000014_c0_s3_bank0_en = (blk41000014_r0_live && blk41000014_commit[0]);
wire [0:0] memory_commands_blk41000014_c0_s6_bank0_en = (blk41000014_r0_live && blk41000014_commit[0]);
wire [0:0] memory_commands_blk41000014_c1_s0_bank0_en = (blk41000014_r0_live && blk41000014_commit[1]);
wire [12:0] memory_commands_blk41000014_c1_s0_bank0_addr = lreg_b41000014_c0_s7_7;
wire [0:0] memory_commands_blk41000014_c1_s1_bank0_en = (blk41000014_r0_live && blk41000014_commit[1]);
wire [12:0] memory_commands_blk41000014_c1_s1_bank0_addr = lreg_b41000014_c0_s9_9;
wire [12:0] memory_commands_bank0_p0_address_0_value = (blk41000011_r0_c0_active ? memory_commands_blk41000011_c0_s32_bank0_addr : memory_commands_blk41000011_c1_s6_bank0_addr);
wire [0:0] memory_commands_bank0_p0_address_0_valid = (blk41000011_r0_c0_active | blk41000011_r0_c1_active);
wire [12:0] memory_commands_bank0_p0_address_1_value = (blk41000013_r0_c0_active ? memory_commands_blk41000013_c0_s2_bank0_addr : memory_commands_blk41000013_c1_s0_bank0_addr);
wire [0:0] memory_commands_bank0_p0_address_1_valid = (blk41000013_r0_c0_active | blk41000013_r0_c1_active);
wire [12:0] memory_commands_bank0_p0_address_2_value = (blk41000014_r0_c0_active ? direct_out_b41000014_c0_s2_use_e0_exclude_c0_s2 : memory_commands_blk41000014_c1_s0_bank0_addr);
wire [12:0] memory_commands_bank0_p0_address_3_value = (memory_commands_bank0_p0_address_0_valid ? memory_commands_bank0_p0_address_0_value : memory_commands_bank0_p0_address_1_value);
wire [0:0] memory_commands_bank0_p0_address_3_valid = (memory_commands_bank0_p0_address_0_valid | memory_commands_bank0_p0_address_1_valid);
wire [12:0] memory_commands_bank0_p0_address_4_value = (memory_commands_bank0_p0_address_3_valid ? memory_commands_bank0_p0_address_3_value : memory_commands_bank0_p0_address_2_value);
wire [17:0] memory_commands_bank0_p0_data_0_value = (blk41000013_r0_c0_active ? mem_store_b41000013_c0_s2_wdata : mem_store_b41000013_c1_s0_wdata);
wire [0:0] memory_commands_bank0_p0_data_0_valid = (blk41000013_r0_c0_active | blk41000013_r0_c1_active);
wire [17:0] memory_commands_bank0_p0_data_1_value = (blk41000014_r0_c0_active ? mem_store_b41000014_c0_s3_wdata : mem_store_b41000014_c1_s0_wdata);
wire [17:0] memory_commands_bank0_p0_data_2_value = (memory_commands_bank0_p0_data_0_valid ? memory_commands_bank0_p0_data_0_value : memory_commands_bank0_p0_data_1_value);
wire [0:0] memory_commands_bank0_p0_en = (((((memory_commands_blk41000011_c0_s32_bank0_en | memory_commands_blk41000011_c1_s6_bank0_en) | memory_commands_blk41000013_c0_s2_bank0_en) | memory_commands_blk41000013_c1_s0_bank0_en) | memory_commands_blk41000014_c0_s3_bank0_en) | memory_commands_blk41000014_c1_s0_bank0_en);
wire [0:0] memory_commands_bank0_p0_we = (((memory_commands_blk41000013_c0_s2_bank0_en | memory_commands_blk41000013_c1_s0_bank0_en) | memory_commands_blk41000014_c0_s3_bank0_en) | memory_commands_blk41000014_c1_s0_bank0_en);
wire [12:0] memory_commands_bank0_p1_address_0_value = (blk41000011_r0_c0_active ? memory_commands_blk41000011_c0_s35_bank0_addr : memory_commands_blk41000011_c1_s7_bank0_addr);
wire [0:0] memory_commands_bank0_p1_address_0_valid = (blk41000011_r0_c0_active | blk41000011_r0_c1_active);
wire [12:0] memory_commands_bank0_p1_address_1_value = (blk41000013_r0_c0_active ? memory_commands_blk41000013_c0_s5_bank0_addr : memory_commands_blk41000013_c1_s1_bank0_addr);
wire [0:0] memory_commands_bank0_p1_address_1_valid = (blk41000013_r0_c0_active | blk41000013_r0_c1_active);
wire [12:0] memory_commands_bank0_p1_address_2_value = (blk41000014_r0_c0_active ? direct_out_b41000014_c0_s5_use_e0_exclude_c0_s5 : memory_commands_blk41000014_c1_s1_bank0_addr);
wire [12:0] memory_commands_bank0_p1_address_3_value = (memory_commands_bank0_p1_address_0_valid ? memory_commands_bank0_p1_address_0_value : memory_commands_bank0_p1_address_1_value);
wire [0:0] memory_commands_bank0_p1_address_3_valid = (memory_commands_bank0_p1_address_0_valid | memory_commands_bank0_p1_address_1_valid);
wire [12:0] memory_commands_bank0_p1_address_4_value = (memory_commands_bank0_p1_address_3_valid ? memory_commands_bank0_p1_address_3_value : memory_commands_bank0_p1_address_2_value);
wire [17:0] memory_commands_bank0_p1_data_0_value = (blk41000013_r0_c0_active ? mem_store_b41000013_c0_s5_wdata : mem_store_b41000013_c1_s1_wdata);
wire [0:0] memory_commands_bank0_p1_data_0_valid = (blk41000013_r0_c0_active | blk41000013_r0_c1_active);
wire [17:0] memory_commands_bank0_p1_data_1_value = (blk41000014_r0_c0_active ? mem_store_b41000014_c0_s6_wdata : mem_store_b41000014_c1_s1_wdata);
wire [17:0] memory_commands_bank0_p1_data_2_value = (memory_commands_bank0_p1_data_0_valid ? memory_commands_bank0_p1_data_0_value : memory_commands_bank0_p1_data_1_value);
wire [0:0] memory_commands_bank0_p1_en = (((((memory_commands_blk41000011_c0_s35_bank0_en | memory_commands_blk41000011_c1_s7_bank0_en) | memory_commands_blk41000013_c0_s5_bank0_en) | memory_commands_blk41000013_c1_s1_bank0_en) | memory_commands_blk41000014_c0_s6_bank0_en) | memory_commands_blk41000014_c1_s1_bank0_en);
wire [0:0] memory_commands_bank0_p1_we = (((memory_commands_blk41000013_c0_s5_bank0_en | memory_commands_blk41000013_c1_s1_bank0_en) | memory_commands_blk41000014_c0_s6_bank0_en) | memory_commands_blk41000014_c1_s1_bank0_en);
assign bank_0_p0_en = memory_commands_bank0_p0_en;
assign bank_0_p0_we = memory_commands_bank0_p0_we;
assign bank_0_p0_addr = memory_commands_bank0_p0_address_4_value;
assign bank_0_p0_wdata = memory_commands_bank0_p0_data_2_value;
assign bank_0_p1_en = memory_commands_bank0_p1_en;
assign bank_0_p1_we = memory_commands_bank0_p1_we;
assign bank_0_p1_addr = memory_commands_bank0_p1_address_4_value;
assign bank_0_p1_wdata = memory_commands_bank0_p1_data_2_value;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && ((((((((blk41000011_r0_live) && (blk41000011_commit[0])) && ((((direct_out_b41000011_c0_s31_use_e0_exclude_c0_s31) & 13'h1fff) !== bank_0_p0_addr) || ((1'b0) !== bank_0_p0_we) || ((1'b0) && (((18'sd0) !== bank_0_p0_wdata))))) | (((blk41000011_r0_live) && (blk41000011_commit[1])) && ((((lreg_b41000011_c0_s36_36) & 13'h1fff) !== bank_0_p0_addr) || ((1'b0) !== bank_0_p0_we) || ((1'b0) && (((18'sd0) !== bank_0_p0_wdata))))))) | ((((memory_commands_blk41000013_c0_s2_bank0_en) && (((memory_commands_blk41000013_c0_s2_bank0_addr) !== bank_0_p0_addr) || ((1'b1) !== bank_0_p0_we) || ((1'b1) && (((mem_store_b41000013_c0_s2_wdata) !== bank_0_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk41000013_c1_s0_bank0_en) && (((memory_commands_blk41000013_c1_s0_bank0_addr) !== bank_0_p0_addr) || ((1'b1) !== bank_0_p0_we) || ((1'b1) && (((mem_store_b41000013_c1_s0_wdata) !== bank_0_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((memory_commands_blk41000014_c0_s3_bank0_en) && (((direct_out_b41000014_c0_s2_use_e0_exclude_c0_s2) !== bank_0_p0_addr) || ((1'b1) !== bank_0_p0_we) || ((1'b1) && (((mem_store_b41000014_c0_s3_wdata) !== bank_0_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk41000014_c1_s0_bank0_en) && (((memory_commands_blk41000014_c1_s0_bank0_addr) !== bank_0_p0_addr) || ((1'b1) !== bank_0_p0_we) || ((1'b1) && (((mem_store_b41000014_c1_s0_wdata) !== bank_0_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 0 port 0 received conflicting scheduled commands");
    if (rst_n && ((((((((blk41000011_r0_live) && (blk41000011_commit[0])) && ((((direct_out_b41000011_c0_s34_use_e0_exclude_c0_s34) & 13'h1fff) !== bank_0_p1_addr) || ((1'b0) !== bank_0_p1_we) || ((1'b0) && (((18'sd0) !== bank_0_p1_wdata))))) | (((blk41000011_r0_live) && (blk41000011_commit[1])) && ((((lreg_b41000011_c0_s38_38) & 13'h1fff) !== bank_0_p1_addr) || ((1'b0) !== bank_0_p1_we) || ((1'b0) && (((18'sd0) !== bank_0_p1_wdata))))))) | ((((memory_commands_blk41000013_c0_s5_bank0_en) && (((memory_commands_blk41000013_c0_s5_bank0_addr) !== bank_0_p1_addr) || ((1'b1) !== bank_0_p1_we) || ((1'b1) && (((mem_store_b41000013_c0_s5_wdata) !== bank_0_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk41000013_c1_s1_bank0_en) && (((memory_commands_blk41000013_c1_s1_bank0_addr) !== bank_0_p1_addr) || ((1'b1) !== bank_0_p1_we) || ((1'b1) && (((mem_store_b41000013_c1_s1_wdata) !== bank_0_p1_wdata) || ((1'd1) !== 1'd1))))))))) | ((((memory_commands_blk41000014_c0_s6_bank0_en) && (((direct_out_b41000014_c0_s5_use_e0_exclude_c0_s5) !== bank_0_p1_addr) || ((1'b1) !== bank_0_p1_we) || ((1'b1) && (((mem_store_b41000014_c0_s6_wdata) !== bank_0_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk41000014_c1_s1_bank0_en) && (((memory_commands_blk41000014_c1_s1_bank0_addr) !== bank_0_p1_addr) || ((1'b1) !== bank_0_p1_we) || ((1'b1) && (((mem_store_b41000014_c1_s1_wdata) !== bank_0_p1_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 0 port 1 received conflicting scheduled commands");
end
`endif
`endif

// Architectural write networks (one-hot per context row)
wire arch_r4110_c0_we = (blk41000003_r0_live && blk41000003_commit[1]);
wire arch_r4115_c0_we = (blk41000011_r0_live && blk41000011_commit[0]);
wire arch_r4116_c0_we = ((blk41000010_r0_live && blk41000010_commit[0]) || (blk41000011_r0_live && blk41000011_commit[0]));
reg [31:0] arch_wd_r4116_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk41000010_r0_live && (blk41000010_commit[0]))): arch_wd_r4116_c0 = (direct_out_b41000010_c0_s3_use_e0_exclude_c0_s3);
        ((blk41000011_r0_live && (blk41000011_commit[0]))): arch_wd_r4116_c0 = (direct_out_b41000011_c0_s39_use_e0_exclude_c0_s39);
        default: arch_wd_r4116_c0 = 'bx;
    endcase
end
wire arch_r4119_c0_we = (blk41000013_r0_live && blk41000013_commit[0]);
wire arch_r4121_c0_we = (blk41000014_r0_live && blk41000014_commit[0]);
wire arch_r4122_c0_we = (blk41000014_r0_live && blk41000014_commit[0]);
wire arch_r4221_c0_we = (blk41000010_r0_live && blk41000010_commit[0]);

// Local completion-value write enables
wire [17:0] lreg_b41000011_c0_s32_32_wd = mem_ld_k0_p0_w32s[17:0];
assign lreg_b41000011_c0_s32_32_read_capture_b11_c0_s32_row_read_e1_age1_r0 = (capture_b11_c0_s32_enable_source_physical0_valid ? lreg_b41000011_c0_s32_32_wd : lreg_b41000011_c0_s32_32);
wire [17:0] lreg_b41000011_c0_s35_35_wd = mem_ld_k0_p1_w32s[17:0];
assign lreg_b41000011_c0_s35_35_read_capture_b11_c0_s35_row_read_e1_age1_r0 = (capture_b11_c0_s35_enable_source_physical0_valid ? lreg_b41000011_c0_s35_35_wd : lreg_b41000011_c0_s35_35);
wire [17:0] lreg_b41000011_c1_s6_6_wd = mem_ld_k0_p0_w32s[17:0];
assign lreg_b41000011_c1_s6_6_read_capture_b11_c1_s6_row_read_e2_age1_r0 = (capture_b11_c1_s6_enable_source_physical0_valid ? lreg_b41000011_c1_s6_6_wd : lreg_b41000011_c1_s6_6);
wire [17:0] lreg_b41000011_c1_s7_7_wd = mem_ld_k0_p1_w32s[17:0];
assign lreg_b41000011_c1_s7_7_read_capture_b11_c1_s7_row_read_e2_age1_r0 = (capture_b11_c1_s7_enable_source_physical0_valid ? lreg_b41000011_c1_s7_7_wd : lreg_b41000011_c1_s7_7);

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk41000001_r0_live) begin
        end
        if (blk41000002_r0_live) begin
        end
        if (blk41000003_r0_live) begin
        end
        if (blk41000006_r0_live) begin
        end
        if (blk41000009_r0_live) begin
        end
        if (blk41000010_r0_live) begin
        end
        if (blk41000011_r0_live) begin
        end
        if (blk41000012_r0_live) begin
        end
        if (blk41000013_r0_live) begin
        end
        if (blk41000014_r0_live) begin
        end
        if (blk41000015_r0_live) begin
        end
        if (blk41000001_r0_live) begin
        end
        if (blk41000002_r0_live) begin
        end
        if (blk41000003_r0_take_0) begin
        end
        if (blk41000003_r0_take_1) begin
        end
        if (blk41000003_r0_take_2) begin
        end
        if (blk41000006_r0_take_0) begin
        end
        if (blk41000006_r0_take_1) begin
        end
        if (blk41000009_r0_live) begin
        end
        if (blk41000010_r0_live) begin
        end
        if (blk41000011_r0_take_0) begin
        end
        if (blk41000011_r0_take_1) begin
        end
        if (blk41000012_r0_c0_commit) begin
        end
        if (blk41000013_r0_take_0) begin
        end
        if (blk41000013_r0_take_1) begin
        end
        if (blk41000014_r0_take_0) begin
        end
        if (blk41000014_r0_take_1) begin
        end
        if (blk41000015_r0_c0_commit) begin
        end
    end
    if (stream_capture_b3_c0_p0_write) arch_r4098 <= blk41000003_write_1_0_4098_data;
    if (arch_r4110_c0_we) arch_r4110 <= direct_out_b41000003_c1_s0_use_e1_exclude_c1_s0;
    if (arch_r4115_c0_we) arch_r4115 <= direct_out_b41000011_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4116_c0_we) arch_r4116 <= arch_wd_r4116_c0;
    if (arch_r4119_c0_we) arch_r4119 <= direct_out_b41000013_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4121_c0_we) arch_r4121 <= direct_out_b41000014_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4122_c0_we) arch_r4122 <= direct_out_b41000014_c0_s10_use_e0_exclude_c0_s10;
    if (stream_capture_b3_c0_p0_write) arch_r4134 <= blk41000003_write_1_0_4134_data;
    if (stream_capture_b3_c0_p0_write) arch_r4135 <= blk41000003_write_1_0_4135_data;
    if (stream_capture_b3_c0_p0_write) arch_r4136 <= blk41000003_write_1_0_4136_data;
    if (stream_capture_b3_c0_p0_write) arch_r4137 <= blk41000003_write_1_0_4137_data;
    if (stream_capture_b3_c0_p0_write) arch_r4138 <= blk41000003_write_1_0_4138_data;
    if (stream_capture_b3_c0_p0_write) arch_r4139 <= blk41000003_write_1_0_4139_data;
    if (stream_capture_b3_c0_p0_write) arch_r4140 <= blk41000003_write_1_0_4140_data;
    if (stream_capture_b3_c0_p0_write) arch_r4141 <= blk41000003_write_1_0_4141_data;
    if (stream_capture_b3_c0_p0_write) arch_r4142 <= blk41000003_write_1_0_4142_data;
    if (blk41000013_r0_c1_commit) arch_r4144 <= blk41000013_write_1_1_4144_data;
    if (blk41000013_r0_c0_commit) arch_r4145 <= blk41000013_write_1_0_4145_data;
    if (blk41000013_r0_c0_commit) arch_r4146 <= blk41000013_write_1_0_4146_data;
    if (blk41000013_r0_c1_commit) arch_r4147 <= blk41000013_write_1_1_4147_data;
    if (blk41000014_r0_c1_commit) arch_r4159 <= blk41000014_write_1_1_4159_data;
    if (blk41000014_r0_c0_commit) arch_r4160 <= blk41000014_write_1_0_4160_data;
    if (blk41000014_r0_c0_commit) arch_r4161 <= blk41000014_write_1_0_4161_data;
    if (blk41000014_r0_c1_commit) arch_r4162 <= blk41000014_write_1_1_4162_data;
    if (arch_r4221_c0_we) arch_r4221 <= direct_out_b41000010_c0_s5_use_e0_exclude_c0_s5;
end

always @(posedge clk) begin
    if (capture_b11_c0_s28_enable_source_issue) lreg_b41000011_c0_s28_28 <= direct_out_b41000011_c0_s28_use_e0_exclude_c0_s28;
    if (capture_b11_c0_s29_enable_source_issue) lreg_b41000011_c0_s29_29 <= direct_out_b41000011_c0_s29_use_e0_exclude_c0_s29;
    if (capture_b11_c0_s32_enable_source_physical0_valid) lreg_b41000011_c0_s32_32 <= lreg_b41000011_c0_s32_32_wd;
    if (capture_b11_c0_s35_enable_source_physical0_valid) lreg_b41000011_c0_s35_35 <= lreg_b41000011_c0_s35_35_wd;
    if (capture_b11_c0_s36_enable_source_issue) lreg_b41000011_c0_s36_36 <= direct_out_b41000011_c0_s36_use_e0_exclude_c0_s36;
    if (capture_b11_c0_s38_enable_source_issue) lreg_b41000011_c0_s38_38 <= direct_out_b41000011_c0_s38_use_e0_exclude_c0_s38;
    if (capture_b11_c1_s6_enable_source_physical0_valid) lreg_b41000011_c1_s6_6 <= lreg_b41000011_c1_s6_6_wd;
    if (capture_b11_c1_s7_enable_source_physical0_valid) lreg_b41000011_c1_s7_7 <= lreg_b41000011_c1_s7_7_wd;
    if (capture_b11_c1_s8_enable_source_issue) lreg_b41000011_c1_s8_8 <= rescaled_b41000011_c1_s8;
    if (capture_b11_c1_s9_enable_source_issue) lreg_b41000011_c1_s9_9 <= rescaled_b41000011_c1_s9;
    if (capture_b13_c0_s7_enable_source_issue) lreg_b41000013_c0_s7_7 <= direct_out_b41000013_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b13_c0_s9_enable_source_issue) lreg_b41000013_c0_s9_9 <= direct_out_b41000013_c0_s9_use_e0_exclude_c0_s9;
    if (capture_b14_c0_s7_enable_source_issue) lreg_b41000014_c0_s7_7 <= direct_out_b41000014_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b14_c0_s9_enable_source_issue) lreg_b41000014_c0_s9_9 <= direct_out_b41000014_c0_s9_use_e0_exclude_c0_s9;
end

endmodule
