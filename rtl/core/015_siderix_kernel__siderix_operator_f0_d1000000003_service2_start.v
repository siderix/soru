// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000003_service2_start (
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
    output stream_pin_endpoint0_field9,
    input [31:0] stream_pin_endpoint0_ingress0,
    input [31:0] stream_pin_endpoint0_ingress1,
    input [31:0] stream_pin_endpoint0_ingress2,
    input [31:0] stream_pin_endpoint0_ingress3,
    input [31:0] stream_pin_endpoint0_ingress4,
    input [31:0] stream_pin_endpoint0_ingress5,
    input [31:0] stream_pin_endpoint0_ingress6,
    input [31:0] stream_pin_endpoint0_ingress7,
    input [31:0] stream_pin_endpoint0_ingress8,
    input stream_pin_endpoint0_ingress9,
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
    input [31:0] stream_pin_endpoint1_ingress0,
    input [31:0] stream_pin_endpoint1_ingress1,
    input [31:0] stream_pin_endpoint1_ingress2,
    input [31:0] stream_pin_endpoint1_ingress3,
    input [31:0] stream_pin_endpoint1_ingress4,
    input [31:0] stream_pin_endpoint1_ingress5,
    input [31:0] stream_pin_endpoint1_ingress6,
    input [31:0] stream_pin_endpoint1_ingress7,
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
    output [7:0] stream_pin_endpoint3_field0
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
    string siderix_stream_frames;
    string siderix_stream_config;
    string siderix_stream_out;
    string siderix_stream_events;
    `endif
    // M14 kernel interface contract:
//   param `frames` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `frames`
//   param `config` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `config`
//   param `out` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `out`
//   param `events` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `events`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

(* DONT_TOUCH = "TRUE" *)
reg scope_reset_n_q = 1'd0;
reg bank2_reset_ready_q = 1'd0;
reg [6:0] bank2_reset_cycle_q = 7'd0;
reg bank7_reset_ready_q = 1'd0;
reg [8:0] bank7_reset_cycle_q = 9'd0;
reg launch_seen_q = 1'd0;
reg blk2000001_r0_token_q = 1'd0;
reg blk2000002_r0_token_q = 1'd0;
reg blk2000003_r0_token_q = 1'd0;
reg blk2000004_r0_token_q = 1'd0;
reg blk2000005_r0_token_q = 1'd0;
reg blk2000006_r0_token_q = 1'd0;
reg blk2000008_r0_token_q = 1'd0;
reg blk2000010_r0_token_q = 1'd0;
reg blk2000011_r0_token_q = 1'd0;
reg blk2000013_r0_token_q = 1'd0;
reg blk2000015_r0_token_q = 1'd0;
reg blk2000016_r0_token_q = 1'd0;
reg blk2000017_r0_token_q = 1'd0;
reg blk2000019_r0_token_q = 1'd0;
reg blk2000021_r0_token_q = 1'd0;
reg blk2000022_r0_token_q = 1'd0;
reg blk2000024_r0_token_q = 1'd0;
reg blk2000026_r0_token_q = 1'd0;
reg blk2000027_r0_token_q = 1'd0;
reg blk2000028_r0_token_q = 1'd0;
reg blk2000029_r0_token_q = 1'd0;
reg blk2000031_r0_token_q = 1'd0;
reg blk2000032_r0_token_q = 1'd0;
reg blk2000033_r0_token_q = 1'd0;
reg blk2000034_r0_token_q = 1'd0;
reg blk2000035_r0_token_q = 1'd0;
reg blk2000036_r0_token_q = 1'd0;
reg blk2000038_r0_token_q = 1'd0;
reg blk2000039_r0_token_q = 1'd0;
reg blk2000041_r0_token_q = 1'd0;
reg blk2000042_r0_token_q = 1'd0;
reg blk2000043_r0_token_q = 1'd0;
reg blk2000044_r0_token_q = 1'd0;
reg blk2000045_r0_token_q = 1'd0;
reg blk2000046_r0_token_q = 1'd0;
reg blk2000047_r0_token_q = 1'd0;
reg blk2000048_r0_token_q = 1'd0;
reg blk2000050_r0_token_q = 1'd0;
reg blk2000052_r0_token_q = 1'd0;
reg blk2000053_r0_token_q = 1'd0;
reg blk2000054_r0_token_q = 1'd0;
reg blk2000055_r0_token_q = 1'd0;
reg blk2000056_r0_token_q = 1'd0;
reg blk2000057_r0_token_q = 1'd0;
reg blk2000058_r0_token_q = 1'd0;
reg blk2000059_r0_token_q = 1'd0;
reg blk2000060_r0_token_q = 1'd0;
reg blk2000062_r0_token_q = 1'd0;
reg blk2000063_r0_token_q = 1'd0;
reg blk2000064_r0_token_q = 1'd0;
reg blk2000065_r0_token_q = 1'd0;
reg blk2000066_r0_token_q = 1'd0;
reg blk2000067_r0_token_q = 1'd0;
reg blk2000068_r0_token_q = 1'd0;
reg blk2000069_r0_token_q = 1'd0;
reg blk2000072_r0_token_q = 1'd0;
reg blk2000074_r0_token_q = 1'd0;
reg blk2000076_r0_token_q = 1'd0;
reg blk2000081_r0_token_q = 1'd0;
reg blk2000082_r0_token_q = 1'd0;
reg blk2000083_r0_token_q = 1'd0;
reg blk2000084_r0_token_q = 1'd0;
reg blk2000085_r0_token_q = 1'd0;
reg blk2000087_r0_token_q = 1'd0;
reg blk2000088_r0_token_q = 1'd0;
reg blk2000089_r0_token_q = 1'd0;
reg blk2000098_r0_token_q = 1'd0;
reg blk2000099_r0_token_q = 1'd0;
reg blk2000103_r0_token_q = 1'd0;
reg blk2000105_r0_token_q = 1'd0;
reg blk2000107_r0_token_q = 1'd0;
reg blk2000108_r0_token_q = 1'd0;
reg blk2000109_r0_token_q = 1'd0;
reg blk2000111_r0_token_q = 1'd0;
reg blk2000112_r0_token_q = 1'd0;
reg blk2000113_r0_token_q = 1'd0;
reg blk2000114_r0_token_q = 1'd0;
reg blk2000115_r0_token_q = 1'd0;
reg blk2000116_r0_token_q = 1'd0;
reg blk2000117_r0_token_q = 1'd0;
reg blk2000118_r0_token_q = 1'd0;
reg blk2000119_r0_token_q = 1'd0;
reg blk2000120_r0_token_q = 1'd0;
reg blk2000121_r0_token_q = 1'd0;
reg blk2000122_r0_token_q = 1'd0;
reg blk2000123_r0_token_q = 1'd0;
reg blk2000124_r0_token_q = 1'd0;
reg stream_capture_b31_c1_p0_full_r0 = 1'd0;
reg stream_capture_b48_c1_p0_full_r0 = 1'd0;
reg stream_capture_b58_c1_p0_full_r0 = 1'd0;
reg [1:0] input_capture_p0_owner_q = 2'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b54_c0_p1_full_r0 = 1'd0;
reg stream_capture_b54_c0_p1_acquired_q = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg [2:0] scalar_stage_r0 = 3'd0;
reg capture_b64_c1_s5_enable_source_physical0_valid_q = 1'd0;
reg capture_b64_c1_s5_enable_source_physical1_valid_q = 1'd0;
wire bank2_reset_p0_en = (scope_reset_n_q & ($unsigned(bank2_reset_cycle_q) < $unsigned(7'd64)));
wire [5:0] bank2_reset_p0_addr = bank2_reset_cycle_q;
wire bank7_reset_p0_en = (scope_reset_n_q & ($unsigned(bank7_reset_cycle_q) < $unsigned(9'd256)));
wire [7:0] bank7_reset_p0_addr = bank7_reset_cycle_q;
wire blk2000001_r0_live = blk2000001_r0_token_q;
wire blk2000001_c0_branch_use_e0;
wire blk2000002_r0_live = blk2000002_r0_token_q;
wire [1:0] blk2000002_commit = {1'd0, blk2000002_r0_live};
wire blk2000003_r0_live = blk2000003_r0_token_q;
wire [1:0] blk2000003_commit = {1'd0, blk2000003_r0_live};
wire [31:0] direct_out_b2000003_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b2000003_c0_s1_use_e0_exclude_c0_s1 = $unsigned($signed(direct_out_b2000003_c0_s0_use_e0_exclude_c0_s0) >>> 24);
wire direct_out_b2000003_c0_s2_use_e0_exclude_c0_s2 = ($signed(32'd7) < $signed({{24{(($signed(direct_out_b2000003_c0_s1_use_e0_exclude_c0_s1) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000003_c0_s1_use_e0_exclude_c0_s1}));
wire blk2000004_r0_live = blk2000004_r0_token_q;
wire direct_out_b2000004_c0_s0_use_e0_exclude_c0_s0;
wire blk2000005_r0_live = blk2000005_r0_token_q;
wire direct_out_b2000005_c0_s0_use_e0_exclude_c0_s0;
wire blk2000006_r0_live = blk2000006_r0_token_q;
wire [7:0] direct_out_b2000006_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000006_c0_s1_use_e0_exclude_c0_s1 = (!(|{{24{1'b0}}, direct_out_b2000006_c0_s0_use_e0_exclude_c0_s0}));
wire blk2000008_r0_live = blk2000008_r0_token_q;
wire [7:0] direct_out_b2000008_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000008_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b2000008_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire blk2000010_r0_live = blk2000010_r0_token_q;
wire direct_out_b2000010_c0_s0_use_e0_exclude_c0_s0;
wire blk2000011_r0_live = blk2000011_r0_token_q;
wire [7:0] direct_out_b2000011_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000011_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b2000011_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd4));
wire blk2000013_r0_live = blk2000013_r0_token_q;
wire [7:0] direct_out_b2000013_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000013_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b2000013_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd6));
wire blk2000015_r0_live = blk2000015_r0_token_q;
wire direct_out_b2000015_c0_s0_use_e0_exclude_c0_s0;
wire blk2000016_r0_live = blk2000016_r0_token_q;
wire direct_out_b2000016_c0_s0_use_e0_exclude_c0_s0;
wire blk2000017_r0_live = blk2000017_r0_token_q;
wire [7:0] direct_out_b2000017_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000017_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b2000017_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd8));
wire blk2000019_r0_live = blk2000019_r0_token_q;
wire [7:0] direct_out_b2000019_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000019_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b2000019_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd10));
wire blk2000021_r0_live = blk2000021_r0_token_q;
wire [1:0] blk2000021_commit = {1'd0, blk2000021_r0_live};
wire direct_out_b2000021_c0_s0_use_e0_exclude_c0_s0;
wire blk2000022_r0_live = blk2000022_r0_token_q;
wire direct_out_b2000022_c0_s0_use_e0_exclude_c0_s0;
wire blk2000024_r0_live = blk2000024_r0_token_q;
wire direct_out_b2000024_c0_s0_use_e0_exclude_c0_s0;
wire blk2000026_r0_live = blk2000026_r0_token_q;
wire blk2000026_r0_c0_commit = (blk2000026_r0_live & stream_pin_endpoint3_available);
wire [7:0] direct_out_b2000026_c0_s1_use_e0_exclude_c0_s1;
wire blk2000027_r0_live = blk2000027_r0_token_q;
wire blk2000027_c0_branch_use_e0;
wire blk2000028_r0_live = blk2000028_r0_token_q;
wire [1:0] blk2000028_commit = {1'd0, blk2000028_r0_live};
wire direct_out_b2000028_c0_s15_use_e0_exclude_c0_s15;
wire [31:0] direct_out_b2000028_c0_s18_use_e0_exclude_c0_s18;
wire [5:0] direct_out_b2000028_c0_s19_use_e0_exclude_c0_s19 = direct_out_b2000028_c0_s18_use_e0_exclude_c0_s18[5:0];
wire [1:0] direct_out_b2000028_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b2000028_c0_s15_use_e0_exclude_c0_s15 ? 2'd1 : 2'd2);
wire [3:0] phi_resize_b28_r4612_to_b60_e0_use_e0 = {{2{1'b0}}, direct_out_b2000028_c0_s21_use_e0_exclude_c0_s21};
wire blk2000029_r0_live = blk2000029_r0_token_q;
wire [1:0] blk2000029_commit = {1'd0, blk2000029_r0_live};
wire blk2000031_r0_live = blk2000031_r0_token_q;
wire blk2000031_r0_c0_active = (blk2000031_r0_live & (!scalar_stage_r0[0]));
wire blk2000031_r0_c1_active = (blk2000031_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk2000031_r0_c2_active = (blk2000031_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk2000031_commit = {blk2000031_r0_c2_active, blk2000031_r0_c1_active, blk2000031_r0_c0_active};
wire blk2000031_c1_branch_use_e1;
wire blk2000032_r0_live = blk2000032_r0_token_q;
wire blk2000032_c0_branch_use_e0;
wire blk2000033_r0_live = blk2000033_r0_token_q;
wire blk2000033_c0_branch_use_e0;
wire blk2000034_r0_live = blk2000034_r0_token_q;
wire blk2000034_c0_branch_use_e0;
wire blk2000035_r0_live = blk2000035_r0_token_q;
wire [1:0] blk2000035_commit = {1'd0, blk2000035_r0_live};
wire [7:0] direct_out_b2000035_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000035_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b2000035_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd6));
wire [2:0] direct_out_b2000035_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b2000035_c0_s1_use_e0_exclude_c0_s1 ? 3'd6 : 3'd5);
wire [3:0] phi_resize_b35_r4612_to_b60_e0_use_e0 = {{1{1'b0}}, direct_out_b2000035_c0_s8_use_e0_exclude_c0_s8};
wire blk2000036_r0_live = blk2000036_r0_token_q;
wire direct_out_b2000036_c0_s1_use_e0_exclude_c0_s1;
wire blk2000038_r0_live = blk2000038_r0_token_q;
wire [1:0] blk2000038_commit = {1'd0, blk2000038_r0_live};
wire [7:0] direct_out_b2000038_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000038_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b2000038_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd1));
wire [15:0] direct_out_b2000038_c0_s2_use_e0_exclude_c0_s2;
wire [15:0] direct_out_b2000038_c0_s3_use_e0_exclude_c0_s3 = {direct_out_b2000038_c0_s2_use_e0_exclude_c0_s2[7:0], direct_out_b2000038_c0_s2_use_e0_exclude_c0_s2[15:8]};
wire [15:0] direct_out_b2000038_c0_s5_use_e0_exclude_c0_s5;
wire [16:0] direct_out_b2000038_c0_s6_use_e0_exclude_c0_s6 = ({{1{1'b0}}, direct_out_b2000038_c0_s3_use_e0_exclude_c0_s3} + 17'd22);
wire direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 = ($unsigned({{24{1'b0}}, direct_out_b2000038_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd3));
wire [6:0] direct_out_b2000038_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b2000038_c0_s5_use_e0_exclude_c0_s5[6:0] & 7'd112);
wire [31:0] direct_out_b2000038_c0_s9_use_e0_exclude_c0_s9;
wire [5:0] direct_out_b2000038_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b2000038_c0_s1_use_e0_exclude_c0_s1 ? 6'd34 : 6'd38);
wire [15:0] direct_out_b2000038_c0_s11_use_e0_exclude_c0_s11;
wire direct_out_b2000038_c0_s12_use_e0_exclude_c0_s12;
wire direct_out_b2000038_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000038_c0_s12_use_e0_exclude_c0_s12 | direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b2000038_c0_s14_use_e0_exclude_c0_s14;
wire direct_out_b2000038_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b2000038_c0_s13_use_e0_exclude_c0_s13 & direct_out_b2000038_c0_s14_use_e0_exclude_c0_s14);
wire direct_out_b2000038_c0_s16_use_e0_exclude_c0_s16 = ($unsigned({{25{1'b0}}, direct_out_b2000038_c0_s8_use_e0_exclude_c0_s8}) == $unsigned(32'd16));
wire direct_out_b2000038_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b2000038_c0_s16_use_e0_exclude_c0_s16 & direct_out_b2000038_c0_s15_use_e0_exclude_c0_s15);
wire direct_out_b2000038_c0_s18_use_e0_exclude_c0_s18 = ($unsigned(direct_out_b2000038_c0_s9_use_e0_exclude_c0_s9) == $unsigned(32'd34603008));
wire direct_out_b2000038_c0_s19_use_e0_exclude_c0_s19 = ($unsigned({{16{1'b0}}, direct_out_b2000038_c0_s11_use_e0_exclude_c0_s11}) == $unsigned(32'd32768));
wire direct_out_b2000038_c0_s20_use_e0_exclude_c0_s20 = ($unsigned(32'd9) < $unsigned({{16{(($signed(direct_out_b2000038_c0_s3_use_e0_exclude_c0_s3) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000038_c0_s3_use_e0_exclude_c0_s3}));
wire direct_out_b2000038_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b2000038_c0_s19_use_e0_exclude_c0_s19 & direct_out_b2000038_c0_s17_use_e0_exclude_c0_s17);
wire direct_out_b2000038_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b2000038_c0_s20_use_e0_exclude_c0_s20 & direct_out_b2000038_c0_s18_use_e0_exclude_c0_s18);
wire direct_out_b2000038_c0_s23_use_e0_exclude_c0_s23 = (!($unsigned({{15{1'b0}}, direct_out_b2000038_c0_s6_use_e0_exclude_c0_s6}) < $unsigned({{26{1'b0}}, direct_out_b2000038_c0_s10_use_e0_exclude_c0_s10})));
wire direct_out_b2000038_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b2000038_c0_s22_use_e0_exclude_c0_s22 & direct_out_b2000038_c0_s21_use_e0_exclude_c0_s21);
wire direct_out_b2000038_c0_s25_use_e0_exclude_c0_s25 = (direct_out_b2000038_c0_s24_use_e0_exclude_c0_s24 & direct_out_b2000038_c0_s23_use_e0_exclude_c0_s23);
wire [15:0] direct_out_b2000038_c0_s26_use_e0_exclude_c0_s26;
wire [3:0] direct_out_b2000038_c0_s27_use_e0_exclude_c0_s27 = direct_out_b2000038_c0_s26_use_e0_exclude_c0_s26[3:0];
wire [3:0] direct_out_b2000038_c0_s28_use_e0_exclude_c0_s28 = (direct_out_b2000038_c0_s1_use_e0_exclude_c0_s1 ? 4'd0 : direct_out_b2000038_c0_s27_use_e0_exclude_c0_s27);
wire [23:0] direct_out_b2000038_c0_s29_use_e0_exclude_c0_s29;
wire [15:0] direct_out_b2000038_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b2000038_c0_s29_use_e0_exclude_c0_s29[15:0] & 16'd65280);
wire [7:0] direct_out_b2000038_c0_s31_use_e0_exclude_c0_s31;
wire [15:0] direct_out_b2000038_c0_s32_use_e0_exclude_c0_s32 = (direct_out_b2000038_c0_s30_use_e0_exclude_c0_s30 | {{8{1'b0}}, direct_out_b2000038_c0_s31_use_e0_exclude_c0_s31});
wire [4:0] direct_out_b2000038_c0_s33_use_e0_exclude_c0_s33 = ({{1{1'b0}}, direct_out_b2000038_c0_s28_use_e0_exclude_c0_s28} + 5'd18);
wire [7:0] direct_out_b2000038_c0_s34_use_e0_exclude_c0_s34 = direct_out_b2000038_c0_s5_use_e0_exclude_c0_s5[7:0];
wire [31:0] direct_out_b2000038_c0_s35_use_e0_exclude_c0_s35 = ({{24{(($signed(direct_out_b2000038_c0_s34_use_e0_exclude_c0_s34) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000038_c0_s34_use_e0_exclude_c0_s34} << 24);
wire [7:0] direct_out_b2000038_c0_s36_use_e0_exclude_c0_s36 = $unsigned($signed(direct_out_b2000038_c0_s35_use_e0_exclude_c0_s35) >>> 24);
wire direct_out_b2000038_c0_s37_use_e0_exclude_c0_s37 = ($signed({{24{(($signed(direct_out_b2000038_c0_s36_use_e0_exclude_c0_s36) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000038_c0_s36_use_e0_exclude_c0_s36}) < $signed(32'd0));
wire [2:0] direct_out_b2000038_c0_s38_use_e0_exclude_c0_s38 = (direct_out_b2000038_c0_s37_use_e0_exclude_c0_s37 ? 3'd2 : 3'd4);
wire [2:0] direct_out_b2000038_c0_s39_use_e0_exclude_c0_s39 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ? 3'd6 : direct_out_b2000038_c0_s38_use_e0_exclude_c0_s38);
wire direct_out_b2000038_c0_s40_use_e0_exclude_c0_s40 = ($unsigned({{24{1'b0}}, direct_out_b2000038_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd3));
wire direct_out_b2000038_c0_s41_use_e0_exclude_c0_s41 = (direct_out_b2000038_c0_s40_use_e0_exclude_c0_s40 & direct_out_b2000038_c0_s37_use_e0_exclude_c0_s37);
wire direct_out_b2000038_c0_s42_use_e0_exclude_c0_s42 = ($unsigned({{27{(($signed(direct_out_b2000038_c0_s33_use_e0_exclude_c0_s33) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000038_c0_s33_use_e0_exclude_c0_s33}) < $unsigned(32'd4294967294));
wire direct_out_b2000038_c0_s43_use_e0_exclude_c0_s43 = (|{{28{1'b0}}, direct_out_b2000038_c0_s28_use_e0_exclude_c0_s28});
wire direct_out_b2000038_c0_s44_use_e0_exclude_c0_s44 = (direct_out_b2000038_c0_s43_use_e0_exclude_c0_s43 & direct_out_b2000038_c0_s42_use_e0_exclude_c0_s42);
wire direct_out_b2000038_c0_s45_use_e0_exclude_c0_s45 = ($unsigned({{28{1'b0}}, direct_out_b2000038_c0_s28_use_e0_exclude_c0_s28}) == $unsigned(32'd1));
wire [31:0] direct_out_b2000038_c0_s46_use_e0_exclude_c0_s46 = ({{31{1'b0}}, direct_out_b2000038_c0_s44_use_e0_exclude_c0_s44} << 31);
wire direct_out_b2000038_c0_s47_use_e0_exclude_c0_s47 = $unsigned($signed(direct_out_b2000038_c0_s46_use_e0_exclude_c0_s46) >>> 31);
wire [1:0] direct_out_b2000038_c0_s48_use_e0_exclude_c0_s48 = (direct_out_b2000038_c0_s45_use_e0_exclude_c0_s45 ? 2'd1 : {{1{(($signed(direct_out_b2000038_c0_s47_use_e0_exclude_c0_s47) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000038_c0_s47_use_e0_exclude_c0_s47});
wire direct_out_b2000038_c0_s49_use_e0_exclude_c0_s49;
wire direct_out_b2000038_c0_s50_use_e0_exclude_c0_s50;
wire direct_out_b2000038_c0_s51_use_e0_exclude_c0_s51 = (direct_out_b2000038_c0_s50_use_e0_exclude_c0_s50 & direct_out_b2000038_c0_s49_use_e0_exclude_c0_s49);
wire direct_out_b2000038_c0_s52_use_e0_exclude_c0_s52 = ($unsigned(32'd2) < $unsigned({{29{1'b0}}, direct_out_b2000038_c0_s39_use_e0_exclude_c0_s39}));
wire direct_out_b2000038_c0_s53_use_e0_exclude_c0_s53 = ($unsigned({{28{1'b0}}, direct_out_b2000038_c0_s28_use_e0_exclude_c0_s28}) == $unsigned(32'd2));
wire direct_out_b2000038_c0_s54_use_e0_exclude_c0_s54 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ^ direct_out_b2000038_c0_s52_use_e0_exclude_c0_s52);
wire [2:0] direct_out_b2000038_c0_s55_use_e0_exclude_c0_s55 = (direct_out_b2000038_c0_s53_use_e0_exclude_c0_s53 ? 3'd2 : {{1{(($signed(direct_out_b2000038_c0_s48_use_e0_exclude_c0_s48) < 2'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000038_c0_s48_use_e0_exclude_c0_s48});
wire direct_out_b2000038_c0_s56_use_e0_exclude_c0_s56;
wire direct_out_b2000038_c0_s57_use_e0_exclude_c0_s57;
wire direct_out_b2000038_c0_s58_use_e0_exclude_c0_s58 = (direct_out_b2000038_c0_s57_use_e0_exclude_c0_s57 & direct_out_b2000038_c0_s56_use_e0_exclude_c0_s56);
wire direct_out_b2000038_c0_s60_use_e0_exclude_c0_s60 = ($unsigned(32'd3) < $unsigned({{29{1'b0}}, direct_out_b2000038_c0_s39_use_e0_exclude_c0_s39}));
wire direct_out_b2000038_c0_s61_use_e0_exclude_c0_s61 = ($unsigned({{28{1'b0}}, direct_out_b2000038_c0_s28_use_e0_exclude_c0_s28}) == $unsigned(32'd3));
wire direct_out_b2000038_c0_s63_use_e0_exclude_c0_s63 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ^ direct_out_b2000038_c0_s60_use_e0_exclude_c0_s60);
wire [2:0] direct_out_b2000038_c0_s64_use_e0_exclude_c0_s64 = (direct_out_b2000038_c0_s61_use_e0_exclude_c0_s61 ? 3'd3 : direct_out_b2000038_c0_s55_use_e0_exclude_c0_s55);
wire direct_out_b2000038_c0_s65_use_e0_exclude_c0_s65;
wire direct_out_b2000038_c0_s66_use_e0_exclude_c0_s66;
wire direct_out_b2000038_c0_s67_use_e0_exclude_c0_s67 = (direct_out_b2000038_c0_s66_use_e0_exclude_c0_s66 & direct_out_b2000038_c0_s65_use_e0_exclude_c0_s65);
wire [3:0] direct_out_b2000038_c0_s68_use_e0_exclude_c0_s68;
wire direct_out_b2000038_c0_s70_use_e0_exclude_c0_s70;
wire direct_out_b2000038_c0_s71_use_e0_exclude_c0_s71;
wire direct_out_b2000038_c0_s72_use_e0_exclude_c0_s72 = (direct_out_b2000038_c0_s71_use_e0_exclude_c0_s71 & direct_out_b2000038_c0_s70_use_e0_exclude_c0_s70);
wire [3:0] direct_out_b2000038_c0_s75_use_e0_exclude_c0_s75 = (direct_out_b2000038_c0_s51_use_e0_exclude_c0_s51 ? 4'd0 : 4'd15);
wire [3:0] direct_out_b2000038_c0_s78_use_e0_exclude_c0_s78 = (direct_out_b2000038_c0_s58_use_e0_exclude_c0_s58 ? 4'd1 : direct_out_b2000038_c0_s75_use_e0_exclude_c0_s75);
wire [2:0] direct_out_b2000038_c0_s79_use_e0_exclude_c0_s79;
wire [3:0] direct_out_b2000038_c0_s83_use_e0_exclude_c0_s83 = (direct_out_b2000038_c0_s67_use_e0_exclude_c0_s67 ? 4'd2 : direct_out_b2000038_c0_s78_use_e0_exclude_c0_s78);
wire direct_out_b2000038_c0_s84_use_e0_exclude_c0_s84;
wire [3:0] direct_out_b2000038_c0_s87_use_e0_exclude_c0_s87;
wire [3:0] direct_out_b2000038_c0_s88_use_e0_exclude_c0_s88;
wire [3:0] direct_out_b2000038_c0_s89_use_e0_exclude_c0_s89 = (direct_out_b2000038_c0_s72_use_e0_exclude_c0_s72 ? 4'd3 : direct_out_b2000038_c0_s83_use_e0_exclude_c0_s83);
wire direct_out_b2000038_c0_s90_use_e0_exclude_c0_s90;
wire direct_out_b2000038_c0_s91_use_e0_exclude_c0_s91 = (direct_out_b2000038_c0_s51_use_e0_exclude_c0_s51 & direct_out_b2000038_c0_s90_use_e0_exclude_c0_s90);
wire [3:0] direct_out_b2000038_c0_s97_use_e0_exclude_c0_s97 = (direct_out_b2000038_c0_s84_use_e0_exclude_c0_s84 ? 4'd4 : direct_out_b2000038_c0_s89_use_e0_exclude_c0_s89);
wire direct_out_b2000038_c0_s98_use_e0_exclude_c0_s98;
wire direct_out_b2000038_c0_s99_use_e0_exclude_c0_s99 = (direct_out_b2000038_c0_s58_use_e0_exclude_c0_s58 ? direct_out_b2000038_c0_s98_use_e0_exclude_c0_s98 : direct_out_b2000038_c0_s91_use_e0_exclude_c0_s91);
wire direct_out_b2000038_c0_s100_use_e0_exclude_c0_s100;
wire direct_out_b2000038_c0_s101_use_e0_exclude_c0_s101;
wire [2:0] direct_out_b2000038_c0_s102_use_e0_exclude_c0_s102;
wire direct_out_b2000038_c0_s103_use_e0_exclude_c0_s103;
wire direct_out_b2000038_c0_s104_use_e0_exclude_c0_s104 = (direct_out_b2000038_c0_s67_use_e0_exclude_c0_s67 ? direct_out_b2000038_c0_s103_use_e0_exclude_c0_s103 : direct_out_b2000038_c0_s99_use_e0_exclude_c0_s99);
wire [3:0] direct_out_b2000038_c0_s106_use_e0_exclude_c0_s106;
wire [3:0] direct_out_b2000038_c0_s107_use_e0_exclude_c0_s107;
wire [3:0] direct_out_b2000038_c0_s108_use_e0_exclude_c0_s108 = (direct_out_b2000038_c0_s100_use_e0_exclude_c0_s100 ? 4'd5 : direct_out_b2000038_c0_s97_use_e0_exclude_c0_s97);
wire direct_out_b2000038_c0_s109_use_e0_exclude_c0_s109;
wire direct_out_b2000038_c0_s110_use_e0_exclude_c0_s110 = (direct_out_b2000038_c0_s72_use_e0_exclude_c0_s72 ? direct_out_b2000038_c0_s109_use_e0_exclude_c0_s109 : direct_out_b2000038_c0_s104_use_e0_exclude_c0_s104);
wire direct_out_b2000038_c0_s111_use_e0_exclude_c0_s111;
wire [15:0] direct_out_b2000038_c0_s112_use_e0_exclude_c0_s112 = (direct_out_b2000038_c0_s26_use_e0_exclude_c0_s26 & 16'd65280);
wire [3:0] direct_out_b2000038_c0_s113_use_e0_exclude_c0_s113 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b2000038_c0_s108_use_e0_exclude_c0_s108 : direct_out_b2000038_c0_s89_use_e0_exclude_c0_s89);
wire [3:0] direct_out_b2000038_c0_s114_use_e0_exclude_c0_s114 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b2000038_c0_s107_use_e0_exclude_c0_s107 : direct_out_b2000038_c0_s88_use_e0_exclude_c0_s88);
wire [3:0] direct_out_b2000038_c0_s115_use_e0_exclude_c0_s115 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b2000038_c0_s106_use_e0_exclude_c0_s106 : direct_out_b2000038_c0_s87_use_e0_exclude_c0_s87);
wire [2:0] direct_out_b2000038_c0_s116_use_e0_exclude_c0_s116 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b2000038_c0_s102_use_e0_exclude_c0_s102 : direct_out_b2000038_c0_s79_use_e0_exclude_c0_s79);
wire direct_out_b2000038_c0_s117_use_e0_exclude_c0_s117 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b2000038_c0_s111_use_e0_exclude_c0_s111 : direct_out_b2000038_c0_s101_use_e0_exclude_c0_s101);
wire [23:0] direct_out_b2000038_c0_s118_use_e0_exclude_c0_s118;
wire [7:0] direct_out_b2000038_c0_s119_use_e0_exclude_c0_s119 = direct_out_b2000038_c0_s118_use_e0_exclude_c0_s118[7:0];
wire [7:0] direct_out_b2000038_c0_s120_use_e0_exclude_c0_s120 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b2000038_c0_s119_use_e0_exclude_c0_s119 : 8'd0);
wire direct_out_b2000038_c0_s121_use_e0_exclude_c0_s121;
wire direct_out_b2000038_c0_s122_use_e0_exclude_c0_s122 = (direct_out_b2000038_c0_s84_use_e0_exclude_c0_s84 ? direct_out_b2000038_c0_s121_use_e0_exclude_c0_s121 : direct_out_b2000038_c0_s110_use_e0_exclude_c0_s110);
wire direct_out_b2000038_c0_s123_use_e0_exclude_c0_s123;
wire direct_out_b2000038_c0_s124_use_e0_exclude_c0_s124 = (direct_out_b2000038_c0_s100_use_e0_exclude_c0_s100 ? direct_out_b2000038_c0_s123_use_e0_exclude_c0_s123 : direct_out_b2000038_c0_s122_use_e0_exclude_c0_s122);
wire direct_out_b2000038_c0_s125_use_e0_exclude_c0_s125 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b2000038_c0_s124_use_e0_exclude_c0_s124 : direct_out_b2000038_c0_s110_use_e0_exclude_c0_s110);
wire direct_out_b2000038_c0_s126_use_e0_exclude_c0_s126 = ($unsigned({{28{(($signed(direct_out_b2000038_c0_s68_use_e0_exclude_c0_s68) < 4'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000038_c0_s68_use_e0_exclude_c0_s68}) == $unsigned(32'd4294967295));
wire [15:0] direct_out_b2000038_c0_s127_use_e0_exclude_c0_s127;
wire [15:0] direct_out_b2000038_c0_s128_use_e0_exclude_c0_s128 = {direct_out_b2000038_c0_s127_use_e0_exclude_c0_s127[7:0], direct_out_b2000038_c0_s127_use_e0_exclude_c0_s127[15:8]};
wire [7:0] direct_out_b2000038_c0_s130_use_e0_exclude_c0_s130;
wire [15:0] direct_out_b2000038_c0_s131_use_e0_exclude_c0_s131 = (direct_out_b2000038_c0_s112_use_e0_exclude_c0_s112 | {{8{1'b0}}, direct_out_b2000038_c0_s130_use_e0_exclude_c0_s130});
wire [15:0] direct_out_b2000038_c0_s132_use_e0_exclude_c0_s132 = (direct_out_b2000038_c0_s1_use_e0_exclude_c0_s1 ? 16'd0 : direct_out_b2000038_c0_s131_use_e0_exclude_c0_s131);
wire [15:0] direct_out_b2000038_c0_s133_use_e0_exclude_c0_s133 = (direct_out_b2000038_c0_s1_use_e0_exclude_c0_s1 ? 16'd0 : direct_out_b2000038_c0_s128_use_e0_exclude_c0_s128);
wire [7:0] direct_out_b2000038_c0_s135_use_e0_exclude_c0_s135;
wire [7:0] direct_out_b2000038_c0_s136_use_e0_exclude_c0_s136 = (direct_out_b2000038_c0_s1_use_e0_exclude_c0_s1 ? direct_out_b2000038_c0_s135_use_e0_exclude_c0_s135 : direct_out_b2000038_c0_s120_use_e0_exclude_c0_s120);
wire [11:0] direct_out_b2000038_c0_s137_use_e0_exclude_c0_s137;
wire [3:0] direct_out_b2000038_c0_s138_use_e0_exclude_c0_s138 = direct_out_b2000038_c0_s137_use_e0_exclude_c0_s137[3:0];
wire [3:0] direct_out_b2000038_c0_s139_use_e0_exclude_c0_s139 = (direct_out_b2000038_c0_s1_use_e0_exclude_c0_s1 ? 4'd0 : direct_out_b2000038_c0_s138_use_e0_exclude_c0_s138);
wire [3:0] direct_out_b2000038_c0_s140_use_e0_exclude_c0_s140 = direct_out_b2000038_c0_s5_use_e0_exclude_c0_s5[3:0];
wire [27:0] direct_out_b2000038_c0_s143_use_e0_exclude_c0_s143;
wire [3:0] direct_out_b2000038_c0_s144_use_e0_exclude_c0_s144 = direct_out_b2000038_c0_s143_use_e0_exclude_c0_s143[3:0];
wire [31:0] direct_out_b2000038_c0_s145_use_e0_exclude_c0_s145;
wire [5:0] direct_out_b2000038_c0_s146_use_e0_exclude_c0_s146 = (direct_out_b2000038_c0_s145_use_e0_exclude_c0_s145[5:0] & 6'd60);
wire [17:0] direct_out_b2000038_c0_s147_use_e0_exclude_c0_s147;
wire [1:0] direct_out_b2000038_c0_s148_use_e0_exclude_c0_s148 = direct_out_b2000038_c0_s147_use_e0_exclude_c0_s147[1:0];
wire [5:0] direct_out_b2000038_c0_s149_use_e0_exclude_c0_s149 = (direct_out_b2000038_c0_s146_use_e0_exclude_c0_s146 | {{4{1'b0}}, direct_out_b2000038_c0_s148_use_e0_exclude_c0_s148});
wire [23:0] direct_out_b2000038_c0_s150_use_e0_exclude_c0_s150;
wire [5:0] direct_out_b2000038_c0_s151_use_e0_exclude_c0_s151 = direct_out_b2000038_c0_s150_use_e0_exclude_c0_s150[5:0];
wire [15:0] direct_out_b2000038_c0_s152_use_e0_exclude_c0_s152;
wire [7:0] direct_out_b2000038_c0_s153_use_e0_exclude_c0_s153 = direct_out_b2000038_c0_s152_use_e0_exclude_c0_s152[7:0];
wire blk2000039_r0_live = blk2000039_r0_token_q;
wire blk2000039_r0_c0_active = (blk2000039_r0_live & (!(|scalar_stage_r0)));
wire blk2000039_r0_c1_active = (blk2000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk2000039_r0_c2_active = (blk2000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk2000039_r0_c3_active = (blk2000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk2000039_r0_c4_active = (blk2000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk2000039_r0_c5_active = (blk2000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk2000039_r0_c6_active = (blk2000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk2000039_r0_c7_active = (blk2000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire [7:0] blk2000039_commit = {blk2000039_r0_c7_active, blk2000039_r0_c6_active, blk2000039_r0_c5_active, blk2000039_r0_c4_active, blk2000039_r0_c3_active, blk2000039_r0_c2_active, blk2000039_r0_c1_active, blk2000039_r0_c0_active};
wire [9:0] direct_out_b2000039_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b2000039_c0_s1_use_e0_exclude_c0_s1;
wire [4:0] direct_out_b2000039_c0_s2_use_e0_exclude_c0_s2;
wire [10:0] direct_out_b2000039_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, direct_out_b2000039_c0_s0_use_e0_exclude_c0_s0} - {{4{1'b0}}, direct_out_b2000039_c0_s1_use_e0_exclude_c0_s1});
wire [11:0] direct_out_b2000039_c0_s5_use_e0_exclude_c0_s5;
wire [15:0] direct_out_b2000039_c0_s8_use_e0_exclude_c0_s8;
wire [16:0] direct_out_b2000039_c0_s10_use_e0_exclude_c0_s10;
wire [15:0] direct_out_b2000039_c0_s13_use_e0_exclude_c0_s13;
wire direct_out_b2000039_c0_s14_use_e0_exclude_c0_s14;
wire direct_out_b2000039_c0_s15_use_e0_exclude_c0_s15 = (!(|{{20{(($signed(direct_out_b2000039_c0_s5_use_e0_exclude_c0_s5) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000039_c0_s5_use_e0_exclude_c0_s5}));
wire [15:0] direct_out_b2000039_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b2000039_c0_s15_use_e0_exclude_c0_s15 ? 16'd0 : direct_out_b2000039_c0_s13_use_e0_exclude_c0_s13);
wire [15:0] direct_out_b2000039_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b2000039_c0_s14_use_e0_exclude_c0_s14 ? direct_out_b2000039_c0_s13_use_e0_exclude_c0_s13 : 16'd0);
wire [21:0] direct_out_b2000039_c0_s18_use_e0_exclude_c0_s18;
wire [17:0] direct_out_b2000039_c0_s19_use_e0_exclude_c0_s19;
wire [16:0] direct_out_b2000039_c0_s20_use_e0_exclude_c0_s20 = ({{1{1'b0}}, direct_out_b2000039_c0_s16_use_e0_exclude_c0_s16} + {{1{1'b0}}, direct_out_b2000039_c0_s17_use_e0_exclude_c0_s17});
wire [22:0] direct_out_b2000039_c0_s21_use_e0_exclude_c0_s21 = ({{1{1'b0}}, direct_out_b2000039_c0_s18_use_e0_exclude_c0_s18} - {{5{1'b0}}, direct_out_b2000039_c0_s19_use_e0_exclude_c0_s19});
wire [2:0] direct_out_b2000039_c0_s25_use_e0_exclude_c0_s25;
wire direct_out_b2000039_c0_s28_use_e0_exclude_c0_s28 = ($unsigned({{29{1'b0}}, direct_out_b2000039_c0_s25_use_e0_exclude_c0_s25}) == $unsigned(32'd1));
wire direct_out_b2000039_c0_s29_use_e0_exclude_c0_s29 = ($unsigned({{29{1'b0}}, direct_out_b2000039_c0_s25_use_e0_exclude_c0_s25}) == $unsigned(32'd2));
wire [4:0] direct_out_b2000039_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b2000039_c0_s28_use_e0_exclude_c0_s28 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b2000039_c0_s31_use_e0_exclude_c0_s31 = (direct_out_b2000039_c0_s29_use_e0_exclude_c0_s29 ? 6'd44 : {{1{1'b0}}, direct_out_b2000039_c0_s30_use_e0_exclude_c0_s30});
wire direct_out_b2000039_c0_s32_use_e0_exclude_c0_s32 = ($unsigned({{29{1'b0}}, direct_out_b2000039_c0_s25_use_e0_exclude_c0_s25}) == $unsigned(32'd3));
wire [6:0] direct_out_b2000039_c0_s33_use_e0_exclude_c0_s33 = (direct_out_b2000039_c0_s32_use_e0_exclude_c0_s32 ? 7'd66 : {{1{1'b0}}, direct_out_b2000039_c0_s31_use_e0_exclude_c0_s31});
wire direct_out_b2000039_c0_s34_use_e0_exclude_c0_s34 = ($unsigned({{29{1'b0}}, direct_out_b2000039_c0_s25_use_e0_exclude_c0_s25}) == $unsigned(32'd4));
wire [6:0] direct_out_b2000039_c0_s35_use_e0_exclude_c0_s35 = (direct_out_b2000039_c0_s34_use_e0_exclude_c0_s34 ? 7'd88 : direct_out_b2000039_c0_s33_use_e0_exclude_c0_s33);
wire direct_out_b2000039_c0_s36_use_e0_exclude_c0_s36 = ($unsigned({{29{1'b0}}, direct_out_b2000039_c0_s25_use_e0_exclude_c0_s25}) == $unsigned(32'd5));
wire [6:0] direct_out_b2000039_c0_s37_use_e0_exclude_c0_s37 = (direct_out_b2000039_c0_s36_use_e0_exclude_c0_s36 ? 7'd110 : direct_out_b2000039_c0_s35_use_e0_exclude_c0_s35);
wire direct_out_b2000039_c0_s38_use_e0_exclude_c0_s38 = ($unsigned({{29{1'b0}}, direct_out_b2000039_c0_s25_use_e0_exclude_c0_s25}) == $unsigned(32'd6));
wire [7:0] direct_out_b2000039_c0_s39_use_e0_exclude_c0_s39 = (direct_out_b2000039_c0_s38_use_e0_exclude_c0_s38 ? 8'd132 : {{1{1'b0}}, direct_out_b2000039_c0_s37_use_e0_exclude_c0_s37});
wire [5:0] direct_out_b2000039_c2_s0_use_e2_exclude_c2_s0;
wire [30:0] direct_out_b2000039_c2_s3_use_e2_exclude_c2_s3;
wire [27:0] direct_out_b2000039_c2_s4_use_e2_exclude_c2_s4;
wire [30:0] direct_out_b2000039_c2_s5_use_e2_exclude_c2_s5 = (direct_out_b2000039_c2_s3_use_e2_exclude_c2_s3 + {{3{(($signed(direct_out_b2000039_c2_s4_use_e2_exclude_c2_s4) < 28'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000039_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b2000039_c2_s6_use_e2_exclude_c2_s6;
wire [29:0] direct_out_b2000039_c2_s7_use_e2_exclude_c2_s7 = (direct_out_b2000039_c2_s6_use_e2_exclude_c2_s6 ? 30'd629145600 : 30'd0);
wire [31:0] direct_out_b2000039_c2_s8_use_e2_exclude_c2_s8 = ({{1{(($signed(direct_out_b2000039_c2_s5_use_e2_exclude_c2_s5) < 31'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000039_c2_s5_use_e2_exclude_c2_s5} + {{2{1'b0}}, direct_out_b2000039_c2_s7_use_e2_exclude_c2_s7});
wire [29:0] direct_out_b2000039_c4_s1_use_e4_exclude_c4_s1;
wire direct_out_b2000039_c4_s2_use_e4_exclude_c4_s2 = ($unsigned({{2{1'b0}}, direct_out_b2000039_c4_s1_use_e4_exclude_c4_s1}) < $unsigned(32'd629145600));
wire [29:0] direct_out_b2000039_c4_s3_use_e4_exclude_c4_s3 = (direct_out_b2000039_c4_s2_use_e4_exclude_c4_s2 ? 30'd0 : 30'd629145600);
wire [31:0] direct_out_b2000039_c4_s4_use_e4_exclude_c4_s4;
wire [31:0] direct_out_b2000039_c4_s5_use_e4_exclude_c4_s5 = ({{2{1'b0}}, direct_out_b2000039_c4_s3_use_e4_exclude_c4_s3} - direct_out_b2000039_c4_s4_use_e4_exclude_c4_s4);
wire direct_out_b2000039_c5_s0_use_e5_exclude_c5_s0;
wire direct_out_b2000039_c5_s1_use_e5_exclude_c5_s1;
wire [29:0] direct_out_b2000039_c5_s2_use_e5_exclude_c5_s2 = (direct_out_b2000039_c5_s0_use_e5_exclude_c5_s0 ? 30'd629145600 : 30'd0);
wire [30:0] direct_out_b2000039_c5_s3_use_e5_exclude_c5_s3 = (direct_out_b2000039_c5_s1_use_e5_exclude_c5_s1 ? 31'd1518338048 : {{1{1'b0}}, direct_out_b2000039_c5_s2_use_e5_exclude_c5_s2});
wire direct_out_b2000039_c5_s5_use_e5_exclude_c5_s5;
wire [4:0] direct_out_b2000039_c5_s6_use_e5_exclude_c5_s6 = (direct_out_b2000039_c5_s5_use_e5_exclude_c5_s5 ? 5'd15 : 5'd16);
wire direct_out_b2000039_c5_s7_use_e5_exclude_c5_s7;
wire [4:0] direct_out_b2000039_c5_s8_use_e5_exclude_c5_s8 = (direct_out_b2000039_c5_s7_use_e5_exclude_c5_s7 ? direct_out_b2000039_c5_s6_use_e5_exclude_c5_s6 : 5'd14);
wire direct_out_b2000039_c5_s10_use_e5_exclude_c5_s10;
wire direct_out_b2000039_c5_s11_use_e5_exclude_c5_s11 = (direct_out_b2000039_c5_s5_use_e5_exclude_c5_s5 | direct_out_b2000039_c5_s10_use_e5_exclude_c5_s10);
wire direct_out_b2000039_c5_s13_use_e5_exclude_c5_s13 = (direct_out_b2000039_c5_s7_use_e5_exclude_c5_s7 & direct_out_b2000039_c5_s11_use_e5_exclude_c5_s11);
wire blk2000039_c6_branch_use_e6;
wire blk2000041_r0_live = blk2000041_r0_token_q;
wire blk2000041_c0_branch_use_e0;
wire blk2000042_r0_live = blk2000042_r0_token_q;
wire blk2000042_c0_branch_use_e0;
wire blk2000043_r0_live = blk2000043_r0_token_q;
wire blk2000043_r0_c0_active = (blk2000043_r0_live & (!scalar_stage_r0[0]));
wire blk2000043_r0_c1_active = (blk2000043_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk2000043_r0_c2_active = (blk2000043_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk2000043_commit = {blk2000043_r0_c2_active, blk2000043_r0_c1_active, blk2000043_r0_c0_active};
wire direct_out_b2000043_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000043_c0_s1_use_e0_exclude_c0_s1;
wire [31:0] direct_out_b2000043_c0_s2_use_e0_exclude_c0_s2 = ({{31{1'b0}}, direct_out_b2000043_c0_s1_use_e0_exclude_c0_s1} ^ 32'd1);
wire direct_out_b2000043_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b2000043_c0_s4_use_e0_exclude_c0_s4 = (!direct_out_b2000043_c0_s3_use_e0_exclude_c0_s3);
wire [7:0] direct_out_b2000043_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b2000043_c0_s7_use_e0_exclude_c0_s7 = (!(|{{24{(($signed(direct_out_b2000043_c0_s6_use_e0_exclude_c0_s6) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000043_c0_s6_use_e0_exclude_c0_s6}));
wire [9:0] direct_out_b2000043_c0_s8_use_e0_exclude_c0_s8;
wire [7:0] direct_out_b2000043_c0_s9_use_e0_exclude_c0_s9;
wire [31:0] direct_out_b2000043_c0_s10_use_e0_exclude_c0_s10 = ({{29{1'b0}}, direct_out_b2000043_c0_s9_use_e0_exclude_c0_s9[2:0]} << 29);
wire direct_out_b2000043_c0_s11_use_e0_exclude_c0_s11 = $unsigned($signed(direct_out_b2000043_c0_s10_use_e0_exclude_c0_s10) >>> 31);
wire [3:0] direct_out_b2000043_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000043_c0_s9_use_e0_exclude_c0_s9[3:0] & 4'd8);
wire direct_out_b2000043_c0_s14_use_e0_exclude_c0_s14 = (!(|{{28{1'b0}}, direct_out_b2000043_c0_s13_use_e0_exclude_c0_s13}));
wire direct_out_b2000043_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b2000043_c0_s7_use_e0_exclude_c0_s7 | direct_out_b2000043_c0_s14_use_e0_exclude_c0_s14);
wire [10:0] direct_out_b2000043_c0_s16_use_e0_exclude_c0_s16 = ({{1{1'b0}}, direct_out_b2000043_c0_s8_use_e0_exclude_c0_s8} + 11'd2047);
wire [11:0] direct_out_b2000043_c0_s17_use_e0_exclude_c0_s17 = ({{1{(($signed(direct_out_b2000043_c0_s16_use_e0_exclude_c0_s16) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000043_c0_s16_use_e0_exclude_c0_s16} << 1);
wire [11:0] direct_out_b2000043_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b2000043_c0_s15_use_e0_exclude_c0_s15 ? {{1{(($signed(direct_out_b2000043_c0_s16_use_e0_exclude_c0_s16) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000043_c0_s16_use_e0_exclude_c0_s16} : direct_out_b2000043_c0_s17_use_e0_exclude_c0_s17);
wire [4:0] direct_out_b2000043_c0_s19_use_e0_exclude_c0_s19;
wire [31:0] direct_out_b2000043_c0_s20_use_e0_exclude_c0_s20;
wire [15:0] direct_out_b2000043_c0_s21_use_e0_exclude_c0_s21 = ({{8{1'b0}}, direct_out_b2000043_c0_s9_use_e0_exclude_c0_s9} << 8);
wire [9:0] direct_out_b2000043_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b2000043_c0_s21_use_e0_exclude_c0_s21[9:0] & 10'd768);
wire [7:0] direct_out_b2000043_c0_s23_use_e0_exclude_c0_s23;
wire [9:0] direct_out_b2000043_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b2000043_c0_s22_use_e0_exclude_c0_s22 | {{2{1'b0}}, direct_out_b2000043_c0_s23_use_e0_exclude_c0_s23});
wire [9:0] direct_out_b2000043_c0_s25_use_e0_exclude_c0_s25 = (direct_out_b2000043_c0_s7_use_e0_exclude_c0_s7 ? 10'd0 : direct_out_b2000043_c0_s24_use_e0_exclude_c0_s24);
wire [3:0] direct_out_b2000043_c0_s26_use_e0_exclude_c0_s26;
wire [7:0] direct_out_b2000043_c0_s29_use_e0_exclude_c0_s29;
wire [31:0] direct_out_b2000043_c0_s31_use_e0_exclude_c0_s31 = ({{20{(($signed(direct_out_b2000043_c0_s18_use_e0_exclude_c0_s18) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000043_c0_s18_use_e0_exclude_c0_s18} + {{22{1'b0}}, direct_out_b2000043_c0_s25_use_e0_exclude_c0_s25});
wire [31:0] direct_out_b2000043_c0_s32_use_e0_exclude_c0_s32 = (direct_out_b2000043_c0_s20_use_e0_exclude_c0_s20 + {{28{1'b0}}, direct_out_b2000043_c0_s26_use_e0_exclude_c0_s26});
wire [3:0] direct_out_b2000043_c0_s33_use_e0_exclude_c0_s33;
wire [4:0] direct_out_b2000043_c0_s34_use_e0_exclude_c0_s34;
wire direct_out_b2000043_c0_s35_use_e0_exclude_c0_s35 = ($unsigned({{28{1'b0}}, direct_out_b2000043_c0_s33_use_e0_exclude_c0_s33}) == $unsigned(32'd12));
wire direct_out_b2000043_c0_s36_use_e0_exclude_c0_s36 = ($unsigned({{28{1'b0}}, direct_out_b2000043_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd1));
wire direct_out_b2000043_c0_s37_use_e0_exclude_c0_s37 = (direct_out_b2000043_c0_s36_use_e0_exclude_c0_s36 & direct_out_b2000043_c0_s35_use_e0_exclude_c0_s35);
wire direct_out_b2000043_c0_s38_use_e0_exclude_c0_s38;
wire direct_out_b2000043_c0_s39_use_e0_exclude_c0_s39 = (direct_out_b2000043_c0_s37_use_e0_exclude_c0_s37 & direct_out_b2000043_c0_s38_use_e0_exclude_c0_s38);
wire direct_out_b2000043_c0_s40_use_e0_exclude_c0_s40 = (|{{28{1'b0}}, direct_out_b2000043_c0_s26_use_e0_exclude_c0_s26});
wire direct_out_b2000043_c0_s42_use_e0_exclude_c0_s42 = (direct_out_b2000043_c0_s40_use_e0_exclude_c0_s40 | direct_out_b2000043_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b2000043_c0_s43_use_e0_exclude_c0_s43;
wire direct_out_b2000043_c0_s44_use_e0_exclude_c0_s44 = (direct_out_b2000043_c0_s43_use_e0_exclude_c0_s43 | direct_out_b2000043_c0_s39_use_e0_exclude_c0_s39);
wire direct_out_b2000043_c0_s45_use_e0_exclude_c0_s45;
wire direct_out_b2000043_c0_s46_use_e0_exclude_c0_s46 = ($unsigned({{28{1'b0}}, direct_out_b2000043_c0_s26_use_e0_exclude_c0_s26}) != $unsigned(32'd15));
wire direct_out_b2000043_c0_s47_use_e0_exclude_c0_s47 = ($unsigned(direct_out_b2000043_c0_s20_use_e0_exclude_c0_s20) < $unsigned(32'd14));
wire direct_out_b2000043_c0_s48_use_e0_exclude_c0_s48 = (direct_out_b2000043_c0_s46_use_e0_exclude_c0_s46 & direct_out_b2000043_c0_s42_use_e0_exclude_c0_s42);
wire direct_out_b2000043_c0_s49_use_e0_exclude_c0_s49;
wire direct_out_b2000043_c0_s50_use_e0_exclude_c0_s50 = (direct_out_b2000043_c0_s47_use_e0_exclude_c0_s47 & direct_out_b2000043_c0_s45_use_e0_exclude_c0_s45);
wire direct_out_b2000043_c0_s51_use_e0_exclude_c0_s51 = (direct_out_b2000043_c0_s49_use_e0_exclude_c0_s49 & direct_out_b2000043_c0_s44_use_e0_exclude_c0_s44);
wire direct_out_b2000043_c0_s52_use_e0_exclude_c0_s52 = (!(|{{24{(($signed(direct_out_b2000043_c0_s29_use_e0_exclude_c0_s29) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000043_c0_s29_use_e0_exclude_c0_s29}));
wire direct_out_b2000043_c0_s53_use_e0_exclude_c0_s53 = ($unsigned({{27{(($signed(direct_out_b2000043_c0_s34_use_e0_exclude_c0_s34) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000043_c0_s34_use_e0_exclude_c0_s34}) < $unsigned(32'd11));
wire direct_out_b2000043_c0_s54_use_e0_exclude_c0_s54 = (direct_out_b2000043_c0_s52_use_e0_exclude_c0_s52 | direct_out_b2000043_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b2000043_c0_s55_use_e0_exclude_c0_s55 = (direct_out_b2000043_c0_s50_use_e0_exclude_c0_s50 & direct_out_b2000043_c0_s48_use_e0_exclude_c0_s48);
wire direct_out_b2000043_c0_s56_use_e0_exclude_c0_s56 = (direct_out_b2000043_c0_s51_use_e0_exclude_c0_s51 & direct_out_b2000043_c0_s53_use_e0_exclude_c0_s53);
wire direct_out_b2000043_c0_s57_use_e0_exclude_c0_s57;
wire direct_out_b2000043_c0_s58_use_e0_exclude_c0_s58 = (!direct_out_b2000043_c0_s57_use_e0_exclude_c0_s57);
wire direct_out_b2000043_c0_s59_use_e0_exclude_c0_s59 = (|{{22{1'b0}}, direct_out_b2000043_c0_s8_use_e0_exclude_c0_s8});
wire direct_out_b2000043_c0_s60_use_e0_exclude_c0_s60 = (direct_out_b2000043_c0_s55_use_e0_exclude_c0_s55 & direct_out_b2000043_c0_s54_use_e0_exclude_c0_s54);
wire direct_out_b2000043_c0_s61_use_e0_exclude_c0_s61 = (direct_out_b2000043_c0_s56_use_e0_exclude_c0_s56 & direct_out_b2000043_c0_s58_use_e0_exclude_c0_s58);
wire direct_out_b2000043_c0_s62_use_e0_exclude_c0_s62;
wire [31:0] direct_out_b2000043_c0_s63_use_e0_exclude_c0_s63 = ({{31{1'b0}}, direct_out_b2000043_c0_s59_use_e0_exclude_c0_s59} & {{31{1'b0}}, direct_out_b2000043_c0_s62_use_e0_exclude_c0_s62});
wire direct_out_b2000043_c0_s64_use_e0_exclude_c0_s64;
wire direct_out_b2000043_c0_s66_use_e0_exclude_c0_s66 = ($unsigned(direct_out_b2000043_c0_s32_use_e0_exclude_c0_s32) < $unsigned(32'd15));
wire direct_out_b2000043_c0_s67_use_e0_exclude_c0_s67 = (direct_out_b2000043_c0_s60_use_e0_exclude_c0_s60 & direct_out_b2000043_c0_s64_use_e0_exclude_c0_s64);
wire direct_out_b2000043_c0_s68_use_e0_exclude_c0_s68 = (direct_out_b2000043_c0_s61_use_e0_exclude_c0_s61 & direct_out_b2000043_c0_s59_use_e0_exclude_c0_s59);
wire direct_out_b2000043_c0_s69_use_e0_exclude_c0_s69 = (direct_out_b2000043_c0_s63_use_e0_exclude_c0_s63[0] & direct_out_b2000043_c0_s66_use_e0_exclude_c0_s66);
wire direct_out_b2000043_c0_s70_use_e0_exclude_c0_s70 = (direct_out_b2000043_c0_s68_use_e0_exclude_c0_s68 & direct_out_b2000043_c0_s67_use_e0_exclude_c0_s67);
wire direct_out_b2000043_c0_s71_use_e0_exclude_c0_s71;
wire direct_out_b2000043_c0_s72_use_e0_exclude_c0_s72 = (direct_out_b2000043_c0_s0_use_e0_exclude_c0_s0 | direct_out_b2000043_c0_s71_use_e0_exclude_c0_s71);
wire blk2000043_c1_branch_use_e1;
wire blk2000044_r0_live = blk2000044_r0_token_q;
wire blk2000044_c0_branch_use_e0;
wire blk2000045_r0_live = blk2000045_r0_token_q;
wire blk2000045_c0_branch_use_e0;
wire blk2000046_r0_live = blk2000046_r0_token_q;
wire blk2000046_c0_branch_use_e0;
wire blk2000047_r0_live = blk2000047_r0_token_q;
wire [1:0] blk2000047_commit = {1'd0, blk2000047_r0_live};
wire blk2000048_r0_live = blk2000048_r0_token_q;
wire blk2000048_r0_c0_active = (blk2000048_r0_live & (!scalar_stage_r0[0]));
wire blk2000048_r0_c1_active = (blk2000048_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk2000048_r0_c2_active = (blk2000048_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk2000048_commit = {blk2000048_r0_c2_active, blk2000048_r0_c1_active, blk2000048_r0_c0_active};
wire blk2000050_r0_live = blk2000050_r0_token_q;
wire blk2000050_c0_branch_use_e0;
wire blk2000052_r0_live = blk2000052_r0_token_q;
wire [1:0] blk2000052_commit = {1'd0, blk2000052_r0_live};
wire blk2000053_r0_live = blk2000053_r0_token_q;
wire direct_out_b2000053_c0_s0_use_e0_exclude_c0_s0;
wire [2:0] direct_out_b2000053_c0_s4_use_e0_exclude_c0_s4;
wire [15:0] direct_out_b2000053_c0_s8_use_e0_exclude_c0_s8;
wire direct_out_b2000053_c0_s9_use_e0_exclude_c0_s9 = direct_out_b2000053_c0_s8_use_e0_exclude_c0_s8[0];
wire [15:0] direct_out_b2000053_c0_s10_use_e0_exclude_c0_s10;
wire [31:0] direct_out_b2000053_c0_s11_use_e0_exclude_c0_s11;
wire [31:0] direct_out_b2000053_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b2000053_c0_s11_use_e0_exclude_c0_s11 | {{16{1'b0}}, direct_out_b2000053_c0_s10_use_e0_exclude_c0_s10});
wire [15:0] direct_out_b2000053_c0_s13_use_e0_exclude_c0_s13;
wire [31:0] direct_out_b2000053_c0_s14_use_e0_exclude_c0_s14;
wire [31:0] direct_out_b2000053_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b2000053_c0_s14_use_e0_exclude_c0_s14 | {{16{1'b0}}, direct_out_b2000053_c0_s13_use_e0_exclude_c0_s13});
wire [31:0] phi_resize_b53_r4547_to_b60_e0_use_e0 = {{31{1'b0}}, direct_out_b2000053_c0_s0_use_e0_exclude_c0_s0};
wire [3:0] phi_resize_b53_r4612_to_b60_e0_use_e0 = {{1{1'b0}}, direct_out_b2000053_c0_s4_use_e0_exclude_c0_s4};
wire blk2000054_r0_live = blk2000054_r0_token_q;
wire blk2000054_r0_c0_active = (blk2000054_r0_live & (!scalar_stage_r0[0]));
wire blk2000054_r0_c1_active = (blk2000054_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk2000054_r0_c0_commit;
wire [1:0] direct_out_b2000054_c1_s0_use_e1_exclude_c1_s0;
wire [20:0] direct_out_b2000054_c1_s1_use_e1_exclude_c1_s1;
wire [2:0] direct_out_b2000054_c1_s2_use_e1_exclude_c1_s2 = direct_out_b2000054_c1_s1_use_e1_exclude_c1_s1[2:0];
wire [3:0] direct_out_b2000054_c1_s3_use_e1_exclude_c1_s3;
wire direct_out_b2000054_c1_s4_use_e1_exclude_c1_s4 = (!(|{{29{1'b0}}, direct_out_b2000054_c1_s2_use_e1_exclude_c1_s2}));
wire [3:0] direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5;
wire direct_out_b2000054_c1_s6_use_e1_exclude_c1_s6 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}) == $unsigned(32'd5));
wire direct_out_b2000054_c1_s7_use_e1_exclude_c1_s7 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}) == $unsigned(32'd4));
wire direct_out_b2000054_c1_s8_use_e1_exclude_c1_s8 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}) == $unsigned(32'd3));
wire direct_out_b2000054_c1_s9_use_e1_exclude_c1_s9 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}) == $unsigned(32'd2));
wire direct_out_b2000054_c1_s10_use_e1_exclude_c1_s10 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}) == $unsigned(32'd1));
wire direct_out_b2000054_c1_s11_use_e1_exclude_c1_s11 = (!(|{{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}));
wire direct_out_b2000054_c1_s12_use_e1_exclude_c1_s12 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s3_use_e1_exclude_c1_s3}) != $unsigned(32'd11));
wire direct_out_b2000054_c1_s13_use_e1_exclude_c1_s13 = (|{{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5});
wire direct_out_b2000054_c1_s14_use_e1_exclude_c1_s14 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}) != $unsigned(32'd1));
wire direct_out_b2000054_c1_s15_use_e1_exclude_c1_s15 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}) != $unsigned(32'd2));
wire direct_out_b2000054_c1_s16_use_e1_exclude_c1_s16 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}) != $unsigned(32'd3));
wire direct_out_b2000054_c1_s17_use_e1_exclude_c1_s17 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}) != $unsigned(32'd4));
wire direct_out_b2000054_c1_s18_use_e1_exclude_c1_s18 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5}) != $unsigned(32'd5));
wire [27:0] direct_out_b2000054_c1_s22_use_e1_exclude_c1_s22;
wire direct_out_b2000054_c1_s23_use_e1_exclude_c1_s23 = ($unsigned({{30{1'b0}}, direct_out_b2000054_c1_s0_use_e1_exclude_c1_s0}) == $unsigned(32'd3));
wire direct_out_b2000054_c1_s24_use_e1_exclude_c1_s24;
wire direct_out_b2000054_c1_s25_use_e1_exclude_c1_s25;
wire direct_out_b2000054_c1_s26_use_e1_exclude_c1_s26;
wire direct_out_b2000054_c1_s27_use_e1_exclude_c1_s27;
wire direct_out_b2000054_c1_s28_use_e1_exclude_c1_s28;
wire direct_out_b2000054_c1_s29_use_e1_exclude_c1_s29;
wire [21:0] direct_out_b2000054_c1_s31_use_e1_exclude_c1_s31;
wire [3:0] direct_out_b2000054_c1_s32_use_e1_exclude_c1_s32 = direct_out_b2000054_c1_s31_use_e1_exclude_c1_s31[3:0];
wire [17:0] direct_out_b2000054_c1_s33_use_e1_exclude_c1_s33;
wire [2:0] direct_out_b2000054_c1_s34_use_e1_exclude_c1_s34 = direct_out_b2000054_c1_s33_use_e1_exclude_c1_s33[2:0];
wire [14:0] direct_out_b2000054_c1_s35_use_e1_exclude_c1_s35;
wire [3:0] direct_out_b2000054_c1_s36_use_e1_exclude_c1_s36 = direct_out_b2000054_c1_s35_use_e1_exclude_c1_s35[3:0];
wire [10:0] direct_out_b2000054_c1_s37_use_e1_exclude_c1_s37;
wire [7:0] direct_out_b2000054_c1_s38_use_e1_exclude_c1_s38 = direct_out_b2000054_c1_s37_use_e1_exclude_c1_s37[7:0];
wire [11:0] direct_out_b2000054_c1_s39_use_e1_exclude_c1_s39;
wire [7:0] direct_out_b2000054_c1_s40_use_e1_exclude_c1_s40;
wire direct_out_b2000054_c1_s42_use_e1_exclude_c1_s42 = (direct_out_b2000054_c1_s12_use_e1_exclude_c1_s12 | direct_out_b2000054_c1_s4_use_e1_exclude_c1_s4);
wire [27:0] direct_out_b2000054_c1_s43_use_e1_exclude_c1_s43;
wire direct_out_b2000054_c1_s44_use_e1_exclude_c1_s44 = direct_out_b2000054_c1_s43_use_e1_exclude_c1_s43[0];
wire [2:0] direct_out_b2000054_c1_s45_use_e1_exclude_c1_s45;
wire [3:0] direct_out_b2000054_c1_s46_use_e1_exclude_c1_s46;
wire direct_out_b2000054_c1_s47_use_e1_exclude_c1_s47;
wire direct_out_b2000054_c1_s48_use_e1_exclude_c1_s48;
wire direct_out_b2000054_c1_s49_use_e1_exclude_c1_s49;
wire direct_out_b2000054_c1_s50_use_e1_exclude_c1_s50;
wire direct_out_b2000054_c1_s51_use_e1_exclude_c1_s51;
wire direct_out_b2000054_c1_s52_use_e1_exclude_c1_s52;
wire direct_out_b2000054_c1_s53_use_e1_exclude_c1_s53 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s3_use_e1_exclude_c1_s3}) != $unsigned(32'd9));
wire direct_out_b2000054_c1_s54_use_e1_exclude_c1_s54;
wire direct_out_b2000054_c1_s55_use_e1_exclude_c1_s55;
wire direct_out_b2000054_c1_s56_use_e1_exclude_c1_s56;
wire direct_out_b2000054_c1_s57_use_e1_exclude_c1_s57;
wire direct_out_b2000054_c1_s58_use_e1_exclude_c1_s58;
wire direct_out_b2000054_c1_s59_use_e1_exclude_c1_s59;
wire direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s3_use_e1_exclude_c1_s3}) == $unsigned(32'd11));
wire direct_out_b2000054_c1_s68_use_e1_exclude_c1_s68 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s3_use_e1_exclude_c1_s3}) == $unsigned(32'd7));
wire direct_out_b2000054_c1_s69_use_e1_exclude_c1_s69 = (direct_out_b2000054_c1_s68_use_e1_exclude_c1_s68 ? direct_out_b2000054_c1_s24_use_e1_exclude_c1_s24 : direct_out_b2000054_c1_s54_use_e1_exclude_c1_s54);
wire direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s3_use_e1_exclude_c1_s3}) == $unsigned(32'd5));
wire direct_out_b2000054_c1_s71_use_e1_exclude_c1_s71 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 ? direct_out_b2000054_c1_s47_use_e1_exclude_c1_s47 : direct_out_b2000054_c1_s69_use_e1_exclude_c1_s69);
wire direct_out_b2000054_c1_s72_use_e1_exclude_c1_s72 = (direct_out_b2000054_c1_s68_use_e1_exclude_c1_s68 ? direct_out_b2000054_c1_s25_use_e1_exclude_c1_s25 : direct_out_b2000054_c1_s55_use_e1_exclude_c1_s55);
wire direct_out_b2000054_c1_s73_use_e1_exclude_c1_s73 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 ? direct_out_b2000054_c1_s48_use_e1_exclude_c1_s48 : direct_out_b2000054_c1_s72_use_e1_exclude_c1_s72);
wire direct_out_b2000054_c1_s74_use_e1_exclude_c1_s74 = (direct_out_b2000054_c1_s68_use_e1_exclude_c1_s68 ? direct_out_b2000054_c1_s26_use_e1_exclude_c1_s26 : direct_out_b2000054_c1_s56_use_e1_exclude_c1_s56);
wire direct_out_b2000054_c1_s75_use_e1_exclude_c1_s75 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 ? direct_out_b2000054_c1_s49_use_e1_exclude_c1_s49 : direct_out_b2000054_c1_s74_use_e1_exclude_c1_s74);
wire direct_out_b2000054_c1_s76_use_e1_exclude_c1_s76 = (direct_out_b2000054_c1_s68_use_e1_exclude_c1_s68 ? direct_out_b2000054_c1_s27_use_e1_exclude_c1_s27 : direct_out_b2000054_c1_s57_use_e1_exclude_c1_s57);
wire direct_out_b2000054_c1_s77_use_e1_exclude_c1_s77 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 ? direct_out_b2000054_c1_s50_use_e1_exclude_c1_s50 : direct_out_b2000054_c1_s76_use_e1_exclude_c1_s76);
wire direct_out_b2000054_c1_s78_use_e1_exclude_c1_s78 = (direct_out_b2000054_c1_s68_use_e1_exclude_c1_s68 ? direct_out_b2000054_c1_s28_use_e1_exclude_c1_s28 : direct_out_b2000054_c1_s58_use_e1_exclude_c1_s58);
wire direct_out_b2000054_c1_s79_use_e1_exclude_c1_s79 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 ? direct_out_b2000054_c1_s51_use_e1_exclude_c1_s51 : direct_out_b2000054_c1_s78_use_e1_exclude_c1_s78);
wire direct_out_b2000054_c1_s80_use_e1_exclude_c1_s80 = (direct_out_b2000054_c1_s68_use_e1_exclude_c1_s68 ? direct_out_b2000054_c1_s29_use_e1_exclude_c1_s29 : direct_out_b2000054_c1_s59_use_e1_exclude_c1_s59);
wire direct_out_b2000054_c1_s81_use_e1_exclude_c1_s81 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 ? direct_out_b2000054_c1_s52_use_e1_exclude_c1_s52 : direct_out_b2000054_c1_s80_use_e1_exclude_c1_s80);
wire direct_out_b2000054_c1_s82_use_e1_exclude_c1_s82 = direct_out_b2000054_c1_s46_use_e1_exclude_c1_s46[0];
wire direct_out_b2000054_c1_s83_use_e1_exclude_c1_s83 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 & direct_out_b2000054_c1_s6_use_e1_exclude_c1_s6);
wire direct_out_b2000054_c1_s85_use_e1_exclude_c1_s85 = direct_out_b2000054_c1_s45_use_e1_exclude_c1_s45[0];
wire [3:0] direct_out_b2000054_c1_s90_use_e1_exclude_c1_s90 = direct_out_b2000054_c1_s40_use_e1_exclude_c1_s40[3:0];
wire [3:0] direct_out_b2000054_c1_s92_use_e1_exclude_c1_s92 = direct_out_b2000054_c1_s39_use_e1_exclude_c1_s39[3:0];
wire [15:0] direct_out_b2000054_c1_s94_use_e1_exclude_c1_s94 = direct_out_b2000054_c1_s22_use_e1_exclude_c1_s22[15:0];
wire direct_out_b2000054_c1_s96_use_e1_exclude_c1_s96 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 & direct_out_b2000054_c1_s7_use_e1_exclude_c1_s7);
wire direct_out_b2000054_c1_s104_use_e1_exclude_c1_s104 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 & direct_out_b2000054_c1_s8_use_e1_exclude_c1_s8);
wire direct_out_b2000054_c1_s112_use_e1_exclude_c1_s112 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 & direct_out_b2000054_c1_s9_use_e1_exclude_c1_s9);
wire direct_out_b2000054_c1_s120_use_e1_exclude_c1_s120 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 & direct_out_b2000054_c1_s10_use_e1_exclude_c1_s10);
wire direct_out_b2000054_c1_s128_use_e1_exclude_c1_s128 = (direct_out_b2000054_c1_s70_use_e1_exclude_c1_s70 & direct_out_b2000054_c1_s11_use_e1_exclude_c1_s11);
wire [1:0] direct_out_b2000054_c1_s140_use_e1_exclude_c1_s140 = (direct_out_b2000054_c1_s42_use_e1_exclude_c1_s42 ? 2'd2 : 2'd1);
wire direct_out_b2000054_c1_s141_use_e1_exclude_c1_s141 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s3_use_e1_exclude_c1_s3}) == $unsigned(32'd10));
wire direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 = ($unsigned({{28{1'b0}}, direct_out_b2000054_c1_s3_use_e1_exclude_c1_s3}) == $unsigned(32'd9));
wire [3:0] phi_resize_b54_r4612_to_b60_e1_use_e1 = {{2{1'b0}}, direct_out_b2000054_c1_s140_use_e1_exclude_c1_s140};
wire blk2000055_r0_live = blk2000055_r0_token_q;
wire blk2000055_r0_c0_commit = (blk2000055_r0_live & stream_pin_endpoint2_available);
wire blk2000056_r0_live = blk2000056_r0_token_q;
wire direct_out_b2000056_c0_s0_use_e0_exclude_c0_s0;
wire [2:0] direct_out_b2000056_c0_s4_use_e0_exclude_c0_s4;
wire [15:0] direct_out_b2000056_c0_s8_use_e0_exclude_c0_s8;
wire direct_out_b2000056_c0_s9_use_e0_exclude_c0_s9 = direct_out_b2000056_c0_s8_use_e0_exclude_c0_s8[0];
wire [15:0] direct_out_b2000056_c0_s10_use_e0_exclude_c0_s10;
wire [31:0] direct_out_b2000056_c0_s11_use_e0_exclude_c0_s11;
wire [31:0] direct_out_b2000056_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b2000056_c0_s11_use_e0_exclude_c0_s11 | {{16{1'b0}}, direct_out_b2000056_c0_s10_use_e0_exclude_c0_s10});
wire [15:0] direct_out_b2000056_c0_s13_use_e0_exclude_c0_s13;
wire [31:0] direct_out_b2000056_c0_s14_use_e0_exclude_c0_s14;
wire [31:0] direct_out_b2000056_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b2000056_c0_s14_use_e0_exclude_c0_s14 | {{16{1'b0}}, direct_out_b2000056_c0_s13_use_e0_exclude_c0_s13});
wire [31:0] phi_resize_b56_r4547_to_b60_e0_use_e0 = {{31{1'b0}}, direct_out_b2000056_c0_s0_use_e0_exclude_c0_s0};
wire [3:0] phi_resize_b56_r4612_to_b60_e0_use_e0 = {{1{1'b0}}, direct_out_b2000056_c0_s4_use_e0_exclude_c0_s4};
wire blk2000057_r0_live = blk2000057_r0_token_q;
wire blk2000058_r0_live = blk2000058_r0_token_q;
wire blk2000058_r0_c0_active = (blk2000058_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk2000058_r0_c1_active = (blk2000058_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk2000058_r0_c2_active = (blk2000058_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire [2:0] blk2000058_commit = {blk2000058_r0_c2_active, blk2000058_r0_c1_active, blk2000058_r0_c0_active};
wire blk2000058_c2_branch_use_e2;
wire blk2000059_r0_live = blk2000059_r0_token_q;
wire blk2000060_r0_live = blk2000060_r0_token_q;
wire blk2000062_r0_live = blk2000062_r0_token_q;
wire [16:0] direct_out_b2000062_c0_s0_use_e0_exclude_c0_s0;
wire [3:0] direct_out_b2000062_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b2000062_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{15{(($signed(direct_out_b2000062_c0_s0_use_e0_exclude_c0_s0) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000062_c0_s0_use_e0_exclude_c0_s0}) < $unsigned(32'd4294966303));
wire direct_out_b2000062_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b2000062_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{28{1'b0}}, direct_out_b2000062_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd8));
wire direct_out_b2000062_c0_s5_use_e0_exclude_c0_s5;
wire direct_out_b2000062_c0_s6_use_e0_exclude_c0_s6 = (!direct_out_b2000062_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b2000062_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000062_c0_s5_use_e0_exclude_c0_s5 & direct_out_b2000062_c0_s3_use_e0_exclude_c0_s3);
wire [2:0] direct_out_b2000062_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b2000062_c0_s3_use_e0_exclude_c0_s3 ? 3'd0 : 3'd5);
wire direct_out_b2000062_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000062_c0_s5_use_e0_exclude_c0_s5 & direct_out_b2000062_c0_s6_use_e0_exclude_c0_s6);
wire [2:0] direct_out_b2000062_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b2000062_c0_s5_use_e0_exclude_c0_s5 ? direct_out_b2000062_c0_s8_use_e0_exclude_c0_s8 : 3'd4);
wire [31:0] phi_resize_b62_r4547_to_b60_e0_use_e0 = {{31{1'b0}}, direct_out_b2000062_c0_s7_use_e0_exclude_c0_s7};
wire [3:0] phi_resize_b62_r4612_to_b60_e0_use_e0 = {{1{1'b0}}, direct_out_b2000062_c0_s10_use_e0_exclude_c0_s10};
wire blk2000063_r0_live = blk2000063_r0_token_q;
wire [1:0] blk2000063_commit = {1'd0, blk2000063_r0_live};
wire blk2000064_r0_live = blk2000064_r0_token_q;
wire blk2000064_r0_c0_active = (blk2000064_r0_live & (!(|scalar_stage_r0)));
wire blk2000064_r0_c1_active = (blk2000064_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk2000064_r0_c2_active = (blk2000064_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk2000064_r0_c3_active = (blk2000064_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk2000064_r0_c4_active = (blk2000064_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk2000064_r0_c5_active = (blk2000064_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk2000064_r0_c6_active = (blk2000064_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk2000064_commit = {blk2000064_r0_c6_active, blk2000064_r0_c5_active, blk2000064_r0_c4_active, blk2000064_r0_c3_active, blk2000064_r0_c2_active, blk2000064_r0_c1_active, blk2000064_r0_c0_active};
wire [31:0] direct_out_b2000064_c0_s0_use_e0_exclude_c0_s0;
wire [15:0] direct_out_b2000064_c0_s1_use_e0_exclude_c0_s1;
wire [31:0] direct_out_b2000064_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b2000064_c0_s0_use_e0_exclude_c0_s0 | {{16{1'b0}}, direct_out_b2000064_c0_s1_use_e0_exclude_c0_s1});
wire [31:0] direct_out_b2000064_c0_s3_use_e0_exclude_c0_s3 = ({{2{(($signed(direct_out_b2000064_c0_s2_use_e0_exclude_c0_s2[29:0]) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000064_c0_s2_use_e0_exclude_c0_s2[29:0]} << 2);
wire [31:0] direct_out_b2000064_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b2000064_c0_s3_use_e0_exclude_c0_s3 - direct_out_b2000064_c0_s2_use_e0_exclude_c0_s2);
wire [1:0] direct_out_b2000064_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000064_c0_s0_use_e0_exclude_c0_s0 >> 30);
wire [15:0] direct_out_b2000064_c0_s6_use_e0_exclude_c0_s6;
wire [17:0] direct_out_b2000064_c0_s7_use_e0_exclude_c0_s7 = ({{2{1'b0}}, direct_out_b2000064_c0_s6_use_e0_exclude_c0_s6} << 2);
wire [31:0] direct_out_b2000064_c0_s8_use_e0_exclude_c0_s8 = ({{14{1'b0}}, direct_out_b2000064_c0_s7_use_e0_exclude_c0_s7} | {{30{1'b0}}, direct_out_b2000064_c0_s5_use_e0_exclude_c0_s5});
wire [31:0] direct_out_b2000064_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000064_c0_s4_use_e0_exclude_c0_s4 + 32'd400000);
wire [31:0] direct_out_b2000064_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b2000064_c0_s8_use_e0_exclude_c0_s8 - {{16{1'b0}}, direct_out_b2000064_c0_s6_use_e0_exclude_c0_s6});
wire direct_out_b2000064_c0_s11_use_e0_exclude_c0_s11 = ($unsigned(direct_out_b2000064_c0_s3_use_e0_exclude_c0_s3) < $unsigned(direct_out_b2000064_c0_s2_use_e0_exclude_c0_s2));
wire [31:0] direct_out_b2000064_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b2000064_c0_s10_use_e0_exclude_c0_s10 - {{31{1'b0}}, direct_out_b2000064_c0_s11_use_e0_exclude_c0_s11});
wire direct_out_b2000064_c0_s13_use_e0_exclude_c0_s13 = ($unsigned(direct_out_b2000064_c0_s9_use_e0_exclude_c0_s9) < $unsigned(direct_out_b2000064_c0_s4_use_e0_exclude_c0_s4));
wire [31:0] direct_out_b2000064_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b2000064_c0_s12_use_e0_exclude_c0_s12 + {{31{1'b0}}, direct_out_b2000064_c0_s13_use_e0_exclude_c0_s13});
wire [31:0] direct_out_b2000064_c0_s15_use_e0_exclude_c0_s15 = ({{24{(($signed(direct_out_b2000064_c0_s14_use_e0_exclude_c0_s14[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000064_c0_s14_use_e0_exclude_c0_s14[7:0]} << 24);
wire [23:0] direct_out_b2000064_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b2000064_c0_s9_use_e0_exclude_c0_s9 >> 8);
wire [31:0] direct_out_b2000064_c0_s17_use_e0_exclude_c0_s17 = ({{8{1'b0}}, direct_out_b2000064_c0_s16_use_e0_exclude_c0_s16} | direct_out_b2000064_c0_s15_use_e0_exclude_c0_s15);
wire [23:0] direct_out_b2000064_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b2000064_c0_s14_use_e0_exclude_c0_s14 >> 8);
wire [28:0] direct_out_b2000064_c0_s19_use_e0_exclude_c0_s19 = direct_out_b2000064_c0_s17_use_e0_exclude_c0_s17[28:0];
wire [31:0] product_word_b64_c1_s1_use_e3_exclude_c1_s1;
wire [31:0] product_word_b64_c1_s3_use_e3_exclude_c1_s3;
wire [31:0] direct_out_b2000064_c3_s0_use_e3_exclude_c3_s0;
wire [31:0] direct_out_b2000064_c3_s1_use_e3_exclude_c3_s1;
wire [31:0] direct_out_b2000064_c3_s2_use_e3_exclude_c3_s2 = (direct_out_b2000064_c3_s0_use_e3_exclude_c3_s0 + direct_out_b2000064_c3_s1_use_e3_exclude_c3_s1);
wire direct_out_b2000064_c3_s3_use_e3_exclude_c3_s3;
wire direct_out_b2000064_c3_s4_use_e3_exclude_c3_s4 = ($unsigned(direct_out_b2000064_c3_s2_use_e3_exclude_c3_s2) < $unsigned(direct_out_b2000064_c3_s0_use_e3_exclude_c3_s0));
wire [31:0] direct_out_b2000064_c3_s5_use_e3_exclude_c3_s5 = (product_word_b64_c1_s3_use_e3_exclude_c1_s3 + {{31{1'b0}}, direct_out_b2000064_c3_s3_use_e3_exclude_c3_s3});
wire [31:0] direct_out_b2000064_c3_s6_use_e3_exclude_c3_s6 = (product_word_b64_c1_s1_use_e3_exclude_c1_s1 + {{31{1'b0}}, direct_out_b2000064_c3_s4_use_e3_exclude_c3_s4});
wire [31:0] direct_out_b2000064_c4_s1_use_e4_exclude_c4_s1;
wire [31:0] direct_out_b2000064_c4_s3_use_e4_exclude_c4_s3;
wire direct_out_b2000064_c4_s4_use_e4_exclude_c4_s4;
wire [31:0] direct_out_b2000064_c4_s5_use_e4_exclude_c4_s5 = (direct_out_b2000064_c4_s3_use_e4_exclude_c4_s3 + {{31{1'b0}}, direct_out_b2000064_c4_s4_use_e4_exclude_c4_s4});
wire [31:0] direct_out_b2000064_c4_s6_use_e4_exclude_c4_s6 = ({{28{(($signed(direct_out_b2000064_c4_s5_use_e4_exclude_c4_s5[3:0]) < 4'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000064_c4_s5_use_e4_exclude_c4_s5[3:0]} << 28);
wire [27:0] direct_out_b2000064_c4_s7_use_e4_exclude_c4_s7 = (direct_out_b2000064_c4_s1_use_e4_exclude_c4_s1 >> 4);
wire [31:0] direct_out_b2000064_c4_s8_use_e4_exclude_c4_s8 = ({{4{1'b0}}, direct_out_b2000064_c4_s7_use_e4_exclude_c4_s7} | direct_out_b2000064_c4_s6_use_e4_exclude_c4_s6);
wire direct_out_b2000064_c5_s0_use_e5_exclude_c5_s0;
wire [29:0] direct_out_b2000064_c5_s1_use_e5_exclude_c5_s1 = (direct_out_b2000064_c5_s0_use_e5_exclude_c5_s0 ? 30'd757777006 : 30'd757777005);
wire blk2000065_r0_live = blk2000065_r0_token_q;
wire [2:0] direct_out_b2000065_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b2000065_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b2000065_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b2000065_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b2000065_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b2000065_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b2000065_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b2000065_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000065_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b2000065_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b2000065_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b2000065_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b2000065_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000065_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b2000065_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b2000065_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b2000065_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b2000065_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000065_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b2000065_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b2000065_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b2000065_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b2000065_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000065_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b2000065_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b2000065_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b2000065_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b2000065_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000065_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b2000065_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b2000065_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b2000065_c0_s13_use_e0_exclude_c0_s13 + 8'd2);
wire blk2000066_r0_live = blk2000066_r0_token_q;
wire [4:0] direct_out_b2000066_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000066_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b2000066_c0_s3_use_e0_exclude_c0_s3;
wire [31:0] direct_out_b2000066_c0_s4_use_e0_exclude_c0_s4 = ({{31{1'b0}}, direct_out_b2000066_c0_s3_use_e0_exclude_c0_s3} & {{31{1'b0}}, direct_out_b2000066_c0_s2_use_e0_exclude_c0_s2});
wire direct_out_b2000066_c0_s5_use_e0_exclude_c0_s5;
wire direct_out_b2000066_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b2000066_c0_s4_use_e0_exclude_c0_s4[0] & direct_out_b2000066_c0_s5_use_e0_exclude_c0_s5);
wire blk2000067_r0_live = blk2000067_r0_token_q;
wire [2:0] direct_out_b2000067_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b2000067_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b2000067_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b2000067_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b2000067_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b2000067_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b2000067_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b2000067_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000067_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b2000067_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b2000067_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b2000067_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b2000067_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000067_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b2000067_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b2000067_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b2000067_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b2000067_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000067_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b2000067_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b2000067_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b2000067_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b2000067_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000067_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b2000067_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b2000067_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b2000067_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b2000067_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000067_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b2000067_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b2000067_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b2000067_c0_s13_use_e0_exclude_c0_s13 + 8'd2);
wire blk2000068_r0_live = blk2000068_r0_token_q;
wire direct_out_b2000068_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000068_c0_s1_use_e0_exclude_c0_s1 = (!direct_out_b2000068_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b2000068_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b2000068_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b2000068_c0_s1_use_e0_exclude_c0_s1 & direct_out_b2000068_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b2000068_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b2000068_c0_s5_use_e0_exclude_c0_s5;
wire direct_out_b2000068_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b2000068_c0_s5_use_e0_exclude_c0_s5 & direct_out_b2000068_c0_s4_use_e0_exclude_c0_s4);
wire blk2000069_r0_live = blk2000069_r0_token_q;
wire blk2000069_c0_branch_use_e0;
wire blk2000069_c0_branch_0f_use_e0;
wire blk2000069_c0_branch_1t_use_e0;
wire blk2000069_c0_branch_1f_use_e0;
wire blk2000072_r0_live = blk2000072_r0_token_q;
wire blk2000072_c0_branch_use_e0;
wire blk2000072_c0_branch_0f_use_e0;
wire blk2000072_c0_branch_1t_use_e0;
wire blk2000072_c0_branch_1f_use_e0;
wire blk2000074_r0_live = blk2000074_r0_token_q;
wire blk2000074_c0_branch_use_e0;
wire blk2000074_c0_branch_0f_use_e0;
wire blk2000074_c0_branch_1t_use_e0;
wire blk2000074_c0_branch_1f_use_e0;
wire blk2000076_r0_live = blk2000076_r0_token_q;
wire blk2000076_c0_branch_use_e0;
wire blk2000081_r0_live = blk2000081_r0_token_q;
wire [7:0] direct_out_b2000081_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b2000081_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b2000081_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{24{(($signed(direct_out_b2000081_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000081_c0_s0_use_e0_exclude_c0_s0}) != $unsigned({{24{(($signed(direct_out_b2000081_c0_s2_use_e0_exclude_c0_s2) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000081_c0_s2_use_e0_exclude_c0_s2}));
wire direct_out_b2000081_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b2000081_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000081_c0_s4_use_e0_exclude_c0_s4 & direct_out_b2000081_c0_s3_use_e0_exclude_c0_s3);
wire blk2000082_r0_live = blk2000082_r0_token_q;
wire [7:0] direct_out_b2000082_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b2000082_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b2000082_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{24{(($signed(direct_out_b2000082_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000082_c0_s0_use_e0_exclude_c0_s0}) != $unsigned({{24{(($signed(direct_out_b2000082_c0_s2_use_e0_exclude_c0_s2) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000082_c0_s2_use_e0_exclude_c0_s2}));
wire direct_out_b2000082_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b2000082_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000082_c0_s4_use_e0_exclude_c0_s4 & direct_out_b2000082_c0_s3_use_e0_exclude_c0_s3);
wire blk2000083_r0_live = blk2000083_r0_token_q;
wire [2:0] direct_out_b2000083_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b2000083_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b2000083_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b2000083_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b2000083_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b2000083_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b2000083_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b2000083_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000083_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b2000083_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b2000083_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b2000083_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b2000083_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000083_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b2000083_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b2000083_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b2000083_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b2000083_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000083_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b2000083_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b2000083_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b2000083_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b2000083_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000083_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b2000083_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b2000083_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b2000083_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b2000083_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000083_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b2000083_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b2000083_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b2000083_c0_s13_use_e0_exclude_c0_s13 + 8'd17);
wire blk2000084_r0_live = blk2000084_r0_token_q;
wire direct_out_b2000084_c0_s0_use_e0_exclude_c0_s0;
wire [3:0] direct_out_b2000084_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000084_c0_s0_use_e0_exclude_c0_s0 ? 4'd12 : 4'd8);
wire blk2000085_r0_live = blk2000085_r0_token_q;
wire [1:0] blk2000085_commit = {1'd0, blk2000085_r0_live};
wire blk2000085_c0_branch_use_e0;
wire blk2000087_r0_live = blk2000087_r0_token_q;
wire blk2000088_r0_live = blk2000088_r0_token_q;
wire [1:0] blk2000088_commit = {1'd0, blk2000088_r0_live};
wire [31:0] direct_out_b2000088_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b2000088_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b2000088_c0_s2_use_e0_exclude_c0_s2 = direct_out_b2000088_c0_s1_use_e0_exclude_c0_s1[0];
wire [30:0] direct_out_b2000088_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b2000088_c0_s1_use_e0_exclude_c0_s1 >> 1);
wire direct_out_b2000088_c0_s4_use_e0_exclude_c0_s4 = direct_out_b2000088_c0_s3_use_e0_exclude_c0_s3[0];
wire direct_out_b2000088_c0_s5_use_e0_exclude_c0_s5;
wire [31:0] direct_out_b2000088_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b2000088_c0_s5_use_e0_exclude_c0_s5 ? 32'd0 : direct_out_b2000088_c0_s0_use_e0_exclude_c0_s0);
wire [29:0] direct_out_b2000088_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000088_c0_s1_use_e0_exclude_c0_s1 >> 2);
wire [7:0] direct_out_b2000088_c0_s8_use_e0_exclude_c0_s8 = direct_out_b2000088_c0_s7_use_e0_exclude_c0_s7[7:0];
wire [31:0] direct_out_b2000088_c0_s11_use_e0_exclude_c0_s11;
wire [15:0] direct_out_b2000088_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b2000088_c0_s11_use_e0_exclude_c0_s11 >> 16);
wire [31:0] direct_out_b2000088_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000088_c0_s4_use_e0_exclude_c0_s4 ? {{16{1'b0}}, direct_out_b2000088_c0_s12_use_e0_exclude_c0_s12} : direct_out_b2000088_c0_s11_use_e0_exclude_c0_s11);
wire [7:0] direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 = direct_out_b2000088_c0_s13_use_e0_exclude_c0_s13[7:0];
wire [3:0] direct_out_b2000088_c0_s38_use_e0_exclude_c0_s38 = (direct_out_b2000088_c0_s5_use_e0_exclude_c0_s5 ? 4'd11 : 4'd10);
wire blk2000089_r0_live = blk2000089_r0_token_q;
wire blk2000089_c0_branch_use_e0;
wire blk2000089_c0_branch_1t_use_e0;
wire blk2000089_c0_branch_1f_use_e0;
wire blk2000089_c0_branch_0f_use_e0;
wire blk2000089_c0_branch_2t_use_e0;
wire blk2000089_c0_branch_3t_use_e0;
wire blk2000089_c0_branch_4t_use_e0;
wire blk2000089_c0_branch_4f_use_e0;
wire blk2000089_c0_branch_3f_use_e0;
wire blk2000089_c0_branch_2f_use_e0;
wire blk2000098_r0_live = blk2000098_r0_token_q;
wire blk2000098_c0_branch_use_e0;
wire blk2000098_c0_branch_1t_use_e0;
wire blk2000098_c0_branch_1f_use_e0;
wire blk2000098_c0_branch_0f_use_e0;
wire blk2000099_r0_live = blk2000099_r0_token_q;
wire direct_out_b2000099_c0_s2_use_e0_exclude_c0_s2;
wire blk2000103_r0_live = blk2000103_r0_token_q;
wire direct_out_b2000103_c0_s0_use_e0_exclude_c0_s0;
wire blk2000103_c0_branch_use_e0 = (!direct_out_b2000103_c0_s0_use_e0_exclude_c0_s0);
wire blk2000105_r0_live = blk2000105_r0_token_q;
wire [31:0] direct_out_b2000105_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b2000105_c0_s1_use_e0_exclude_c0_s1 = $unsigned($signed(direct_out_b2000105_c0_s0_use_e0_exclude_c0_s0) >>> 24);
wire direct_out_b2000105_c0_s2_use_e0_exclude_c0_s2 = ($signed({{24{(($signed(direct_out_b2000105_c0_s1_use_e0_exclude_c0_s1) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000105_c0_s1_use_e0_exclude_c0_s1}) < $signed(32'd0));
wire direct_out_b2000105_c0_s3_use_e0_exclude_c0_s3;
wire blk2000105_c0_branch_use_e0 = (!direct_out_b2000105_c0_s3_use_e0_exclude_c0_s3);
wire blk2000107_r0_live = blk2000107_r0_token_q;
wire blk2000108_r0_live = blk2000108_r0_token_q;
wire blk2000109_r0_live = blk2000109_r0_token_q;
wire blk2000109_c0_branch_use_e0;
wire blk2000111_r0_live = blk2000111_r0_token_q;
wire blk2000111_c0_branch_use_e0;
wire blk2000112_r0_live = blk2000112_r0_token_q;
wire blk2000112_r0_c0_active = (blk2000112_r0_live & (!scalar_stage_r0[0]));
wire blk2000112_r0_c1_active = (blk2000112_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk2000112_r0_c2_active = (blk2000112_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk2000112_commit = {blk2000112_r0_c2_active, blk2000112_r0_c1_active, blk2000112_r0_c0_active};
wire [31:0] direct_out_b2000112_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000112_c0_s1_use_e0_exclude_c0_s1 = direct_out_b2000112_c0_s0_use_e0_exclude_c0_s0[0];
wire [30:0] direct_out_b2000112_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b2000112_c0_s0_use_e0_exclude_c0_s0 >> 1);
wire direct_out_b2000112_c0_s3_use_e0_exclude_c0_s3 = direct_out_b2000112_c0_s2_use_e0_exclude_c0_s2[0];
wire [31:0] direct_out_b2000112_c0_s4_use_e0_exclude_c0_s4;
wire [7:0] direct_out_b2000112_c0_s5_use_e0_exclude_c0_s5 = $unsigned($signed(direct_out_b2000112_c0_s4_use_e0_exclude_c0_s4) >>> 24);
wire direct_out_b2000112_c0_s6_use_e0_exclude_c0_s6 = ($signed({{24{(($signed(direct_out_b2000112_c0_s5_use_e0_exclude_c0_s5) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000112_c0_s5_use_e0_exclude_c0_s5}) < $signed(32'd0));
wire [29:0] direct_out_b2000112_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000112_c0_s0_use_e0_exclude_c0_s0 >> 2);
wire [7:0] direct_out_b2000112_c0_s8_use_e0_exclude_c0_s8 = direct_out_b2000112_c0_s7_use_e0_exclude_c0_s7[7:0];
wire [31:0] direct_out_b2000112_c0_s11_use_e0_exclude_c0_s11;
wire [15:0] direct_out_b2000112_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b2000112_c0_s11_use_e0_exclude_c0_s11 >> 16);
wire [31:0] direct_out_b2000112_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000112_c0_s3_use_e0_exclude_c0_s3 ? {{16{1'b0}}, direct_out_b2000112_c0_s12_use_e0_exclude_c0_s12} : direct_out_b2000112_c0_s11_use_e0_exclude_c0_s11);
wire [7:0] direct_out_b2000112_c0_s14_use_e0_exclude_c0_s14 = direct_out_b2000112_c0_s13_use_e0_exclude_c0_s13[7:0];
wire [9:0] direct_out_b2000112_c0_s15_use_e0_exclude_c0_s15 = ({{2{1'b0}}, direct_out_b2000112_c0_s14_use_e0_exclude_c0_s14} << 2);
wire direct_out_b2000112_c0_s17_use_e0_exclude_c0_s17 = (!(|{{24{1'b0}}, direct_out_b2000112_c0_s14_use_e0_exclude_c0_s14}));
wire direct_out_b2000112_c1_s1_use_e1_exclude_c1_s1;
wire direct_out_b2000112_c1_s2_use_e1_exclude_c1_s2 = (!direct_out_b2000112_c1_s1_use_e1_exclude_c1_s1);
wire [3:0] direct_out_b2000112_c1_s7_use_e1_exclude_c1_s7 = (direct_out_b2000112_c1_s1_use_e1_exclude_c1_s1 ? 4'd13 : 4'd12);
wire blk2000113_r0_live = blk2000113_r0_token_q;
wire [1:0] blk2000113_commit = {1'd0, blk2000113_r0_live};
wire [30:0] direct_out_b2000113_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b2000113_c0_s2_use_e0_exclude_c0_s2 = direct_out_b2000113_c0_s1_use_e0_exclude_c0_s1[0];
wire [29:0] direct_out_b2000113_c0_s3_use_e0_exclude_c0_s3;
wire [7:0] direct_out_b2000113_c0_s4_use_e0_exclude_c0_s4 = direct_out_b2000113_c0_s3_use_e0_exclude_c0_s3[7:0];
wire [31:0] direct_out_b2000113_c0_s7_use_e0_exclude_c0_s7;
wire [15:0] direct_out_b2000113_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b2000113_c0_s7_use_e0_exclude_c0_s7 >> 16);
wire [31:0] direct_out_b2000113_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000113_c0_s2_use_e0_exclude_c0_s2 ? {{16{1'b0}}, direct_out_b2000113_c0_s8_use_e0_exclude_c0_s8} : direct_out_b2000113_c0_s7_use_e0_exclude_c0_s7);
wire [7:0] direct_out_b2000113_c0_s12_use_e0_exclude_c0_s12 = direct_out_b2000113_c0_s11_use_e0_exclude_c0_s11[7:0];
wire blk2000114_r0_live = blk2000114_r0_token_q;
wire [2:0] direct_out_b2000114_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b2000114_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b2000114_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b2000114_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b2000114_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b2000114_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b2000114_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b2000114_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000114_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b2000114_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b2000114_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b2000114_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b2000114_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000114_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b2000114_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b2000114_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b2000114_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b2000114_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000114_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b2000114_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b2000114_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b2000114_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b2000114_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000114_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b2000114_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b2000114_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b2000114_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b2000114_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000114_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b2000114_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b2000114_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b2000114_c0_s13_use_e0_exclude_c0_s13 + 8'd2);
wire blk2000115_r0_live = blk2000115_r0_token_q;
wire blk2000115_c0_branch_use_e0;
wire blk2000116_r0_live = blk2000116_r0_token_q;
wire [2:0] direct_out_b2000116_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b2000116_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b2000116_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b2000116_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b2000116_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b2000116_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b2000116_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b2000116_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000116_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b2000116_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b2000116_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b2000116_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b2000116_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000116_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b2000116_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b2000116_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b2000116_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b2000116_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000116_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b2000116_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b2000116_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b2000116_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b2000116_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000116_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b2000116_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b2000116_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b2000116_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b2000116_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000116_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b2000116_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b2000116_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b2000116_c0_s13_use_e0_exclude_c0_s13 + 8'd3);
wire blk2000117_r0_live = blk2000117_r0_token_q;
wire blk2000117_c0_branch_use_e0;
wire blk2000118_r0_live = blk2000118_r0_token_q;
wire [2:0] direct_out_b2000118_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b2000118_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b2000118_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b2000118_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b2000118_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b2000118_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b2000118_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b2000118_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000118_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b2000118_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b2000118_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b2000118_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b2000118_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000118_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b2000118_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b2000118_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b2000118_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b2000118_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000118_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b2000118_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b2000118_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b2000118_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b2000118_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000118_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b2000118_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b2000118_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b2000118_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire direct_out_b2000118_c0_s13_use_e0_exclude_c0_s13;
wire [7:0] direct_out_b2000118_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b2000118_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b2000118_c0_s11_use_e0_exclude_c0_s11});
wire [4:0] direct_out_b2000118_c0_s15_use_e0_exclude_c0_s15;
wire [4:0] direct_out_b2000118_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b2000118_c0_s13_use_e0_exclude_c0_s13 ? 5'd20 : direct_out_b2000118_c0_s15_use_e0_exclude_c0_s15);
wire [3:0] direct_out_b2000118_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b2000118_c0_s13_use_e0_exclude_c0_s13 ? 4'd12 : 4'd8);
wire [7:0] direct_out_b2000118_c0_s18_use_e0_exclude_c0_s18 = ({{3{1'b0}}, direct_out_b2000118_c0_s16_use_e0_exclude_c0_s16} + direct_out_b2000118_c0_s14_use_e0_exclude_c0_s14);
wire blk2000119_r0_live = blk2000119_r0_token_q;
wire [2:0] direct_out_b2000119_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b2000119_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b2000119_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b2000119_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b2000119_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b2000119_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b2000119_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b2000119_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000119_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b2000119_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b2000119_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b2000119_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b2000119_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000119_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b2000119_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b2000119_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b2000119_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b2000119_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000119_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b2000119_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b2000119_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b2000119_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b2000119_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000119_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b2000119_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b2000119_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b2000119_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b2000119_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000119_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b2000119_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b2000119_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b2000119_c0_s13_use_e0_exclude_c0_s13 + 8'd21);
wire blk2000120_r0_live = blk2000120_r0_token_q;
wire blk2000120_r0_c0_active = (blk2000120_r0_live & (!scalar_stage_r0[0]));
wire blk2000120_r0_c1_active = (blk2000120_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk2000120_r0_c2_active = (blk2000120_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk2000120_commit = {blk2000120_r0_c2_active, blk2000120_r0_c1_active, blk2000120_r0_c0_active};
wire [31:0] direct_out_b2000120_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000120_c0_s1_use_e0_exclude_c0_s1 = direct_out_b2000120_c0_s0_use_e0_exclude_c0_s0[0];
wire [30:0] direct_out_b2000120_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b2000120_c0_s0_use_e0_exclude_c0_s0 >> 1);
wire direct_out_b2000120_c0_s3_use_e0_exclude_c0_s3 = direct_out_b2000120_c0_s2_use_e0_exclude_c0_s2[0];
wire [31:0] direct_out_b2000120_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9;
wire direct_out_b2000120_c0_s15_use_e0_exclude_c0_s15;
wire [31:0] direct_out_b2000120_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? 32'd0 : direct_out_b2000120_c0_s4_use_e0_exclude_c0_s4);
wire [29:0] direct_out_b2000120_c0_s20_use_e0_exclude_c0_s20 = (direct_out_b2000120_c0_s0_use_e0_exclude_c0_s0 >> 2);
wire [7:0] direct_out_b2000120_c0_s21_use_e0_exclude_c0_s21 = direct_out_b2000120_c0_s20_use_e0_exclude_c0_s20[7:0];
wire [31:0] direct_out_b2000120_c0_s24_use_e0_exclude_c0_s24;
wire [15:0] direct_out_b2000120_c0_s25_use_e0_exclude_c0_s25 = (direct_out_b2000120_c0_s24_use_e0_exclude_c0_s24 >> 16);
wire [31:0] direct_out_b2000120_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b2000120_c0_s3_use_e0_exclude_c0_s3 ? {{16{1'b0}}, direct_out_b2000120_c0_s25_use_e0_exclude_c0_s25} : direct_out_b2000120_c0_s24_use_e0_exclude_c0_s24);
wire [7:0] direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 = direct_out_b2000120_c0_s26_use_e0_exclude_c0_s26[7:0];
wire [7:0] direct_out_b2000120_c0_s28_use_e0_exclude_c0_s28;
wire [7:0] direct_out_b2000120_c0_s29_use_e0_exclude_c0_s29;
wire [11:0] direct_out_b2000120_c0_s31_use_e0_exclude_c0_s31 = ({{4{1'b0}}, direct_out_b2000120_c0_s28_use_e0_exclude_c0_s28} << 4);
wire [3:0] direct_out_b2000120_c0_s33_use_e0_exclude_c0_s33 = ({{1{1'b0}}, direct_out_b2000120_c0_s29_use_e0_exclude_c0_s29} >> 4);
wire [11:0] direct_out_b2000120_c0_s35_use_e0_exclude_c0_s35 = (direct_out_b2000120_c0_s31_use_e0_exclude_c0_s31 | {{8{1'b0}}, direct_out_b2000120_c0_s33_use_e0_exclude_c0_s33});
wire [7:0] direct_out_b2000120_c0_s36_use_e0_exclude_c0_s36;
wire [7:0] direct_out_b2000120_c0_s38_use_e0_exclude_c0_s38;
wire [29:0] direct_out_b2000120_c0_s40_use_e0_exclude_c0_s40 = ({{22{1'b0}}, direct_out_b2000120_c0_s38_use_e0_exclude_c0_s38} >> 2);
wire direct_out_b2000120_c0_s41_use_e0_exclude_c0_s41 = direct_out_b2000120_c0_s40_use_e0_exclude_c0_s40[0];
wire direct_out_b2000120_c0_s42_use_e0_exclude_c0_s42 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 & direct_out_b2000120_c0_s41_use_e0_exclude_c0_s41);
wire direct_out_b2000120_c0_s44_use_e0_exclude_c0_s44 = (!(|{{20{1'b0}}, direct_out_b2000120_c0_s35_use_e0_exclude_c0_s35}));
wire direct_out_b2000120_c0_s45_use_e0_exclude_c0_s45 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 & direct_out_b2000120_c0_s44_use_e0_exclude_c0_s44);
wire [7:0] direct_out_b2000120_c0_s46_use_e0_exclude_c0_s46;
wire [7:0] direct_out_b2000120_c0_s47_use_e0_exclude_c0_s47;
wire [7:0] direct_out_b2000120_c0_s48_use_e0_exclude_c0_s48;
wire [7:0] direct_out_b2000120_c0_s49_use_e0_exclude_c0_s49;
wire [23:0] direct_out_b2000120_c0_s51_use_e0_exclude_c0_s51 = ({{16{1'b0}}, direct_out_b2000120_c0_s47_use_e0_exclude_c0_s47} << 16);
wire [15:0] direct_out_b2000120_c0_s53_use_e0_exclude_c0_s53 = ({{8{1'b0}}, direct_out_b2000120_c0_s48_use_e0_exclude_c0_s48} << 8);
wire [23:0] direct_out_b2000120_c0_s55_use_e0_exclude_c0_s55 = (direct_out_b2000120_c0_s51_use_e0_exclude_c0_s51 | {{16{1'b0}}, direct_out_b2000120_c0_s46_use_e0_exclude_c0_s46});
wire [31:0] direct_out_b2000120_c0_s56_use_e0_exclude_c0_s56 = ({{24{(($signed(direct_out_b2000120_c0_s47_use_e0_exclude_c0_s47) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000120_c0_s47_use_e0_exclude_c0_s47} << 24);
wire [7:0] direct_out_b2000120_c0_s57_use_e0_exclude_c0_s57 = $unsigned($signed(direct_out_b2000120_c0_s56_use_e0_exclude_c0_s56) >>> 24);
wire [24:0] direct_out_b2000120_c0_s58_use_e0_exclude_c0_s58 = ({{17{(($signed(direct_out_b2000120_c0_s57_use_e0_exclude_c0_s57) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000120_c0_s57_use_e0_exclude_c0_s57} & 25'd16777216);
wire [24:0] direct_out_b2000120_c0_s59_use_e0_exclude_c0_s59 = ({{9{1'b0}}, direct_out_b2000120_c0_s53_use_e0_exclude_c0_s53} | direct_out_b2000120_c0_s58_use_e0_exclude_c0_s58);
wire [24:0] direct_out_b2000120_c0_s60_use_e0_exclude_c0_s60 = ({{1{1'b0}}, direct_out_b2000120_c0_s55_use_e0_exclude_c0_s55} | direct_out_b2000120_c0_s59_use_e0_exclude_c0_s59);
wire [15:0] direct_out_b2000120_c0_s61_use_e0_exclude_c0_s61 = ({{8{1'b0}}, direct_out_b2000120_c0_s38_use_e0_exclude_c0_s38} << 8);
wire [9:0] direct_out_b2000120_c0_s62_use_e0_exclude_c0_s62 = (direct_out_b2000120_c0_s61_use_e0_exclude_c0_s61[9:0] & 10'd768);
wire [9:0] direct_out_b2000120_c0_s64_use_e0_exclude_c0_s64 = (direct_out_b2000120_c0_s62_use_e0_exclude_c0_s62 | {{2{1'b0}}, direct_out_b2000120_c0_s49_use_e0_exclude_c0_s49});
wire direct_out_b2000120_c0_s65_use_e0_exclude_c0_s65 = (!(|{{24{(($signed(direct_out_b2000120_c0_s36_use_e0_exclude_c0_s36) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000120_c0_s36_use_e0_exclude_c0_s36}));
wire direct_out_b2000120_c0_s66_use_e0_exclude_c0_s66 = (|{{20{1'b0}}, direct_out_b2000120_c0_s35_use_e0_exclude_c0_s35});
wire [9:0] direct_out_b2000120_c0_s67_use_e0_exclude_c0_s67 = (direct_out_b2000120_c0_s65_use_e0_exclude_c0_s65 ? 10'd0 : direct_out_b2000120_c0_s64_use_e0_exclude_c0_s64);
wire [24:0] direct_out_b2000120_c0_s69_use_e0_exclude_c0_s69 = (direct_out_b2000120_c0_s15_use_e0_exclude_c0_s15 ? direct_out_b2000120_c0_s60_use_e0_exclude_c0_s60 : 25'd0);
wire [28:0] direct_out_b2000120_c0_s70_use_e0_exclude_c0_s70 = ({{21{1'b0}}, direct_out_b2000120_c0_s38_use_e0_exclude_c0_s38} >> 3);
wire direct_out_b2000120_c0_s71_use_e0_exclude_c0_s71 = direct_out_b2000120_c0_s70_use_e0_exclude_c0_s70[0];
wire [7:0] direct_out_b2000120_c0_s72_use_e0_exclude_c0_s72;
wire direct_out_b2000120_c0_s73_use_e0_exclude_c0_s73 = (|{{24{(($signed(direct_out_b2000120_c0_s36_use_e0_exclude_c0_s36) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000120_c0_s36_use_e0_exclude_c0_s36});
wire direct_out_b2000120_c0_s74_use_e0_exclude_c0_s74 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 & direct_out_b2000120_c0_s66_use_e0_exclude_c0_s66);
wire direct_out_b2000120_c0_s75_use_e0_exclude_c0_s75 = (direct_out_b2000120_c0_s73_use_e0_exclude_c0_s73 & direct_out_b2000120_c0_s71_use_e0_exclude_c0_s71);
wire [3:0] direct_out_b2000120_c0_s76_use_e0_exclude_c0_s76 = direct_out_b2000120_c0_s29_use_e0_exclude_c0_s29[3:0];
wire [11:0] direct_out_b2000120_c0_s79_use_e0_exclude_c0_s79 = ({{4{1'b0}}, direct_out_b2000120_c0_s72_use_e0_exclude_c0_s72} << 4);
wire [3:0] direct_out_b2000120_c0_s80_use_e0_exclude_c0_s80 = ({{1{1'b0}}, direct_out_b2000120_c0_s38_use_e0_exclude_c0_s38} >> 4);
wire [11:0] direct_out_b2000120_c0_s81_use_e0_exclude_c0_s81 = ({{8{1'b0}}, direct_out_b2000120_c0_s80_use_e0_exclude_c0_s80} | direct_out_b2000120_c0_s79_use_e0_exclude_c0_s79);
wire [3:0] direct_out_b2000120_c0_s95_use_e0_exclude_c0_s95 = (direct_out_b2000120_c0_s74_use_e0_exclude_c0_s74 ? 4'd15 : 4'd14);
wire blk2000121_r0_live = blk2000121_r0_token_q;
wire [1:0] blk2000121_commit = {1'd0, blk2000121_r0_live};
wire [9:0] direct_out_b2000121_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b2000121_c0_s1_use_e0_exclude_c0_s1;
wire [10:0] direct_out_b2000121_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b2000121_c0_s0_use_e0_exclude_c0_s0} - {{4{1'b0}}, direct_out_b2000121_c0_s1_use_e0_exclude_c0_s1});
wire blk2000121_c0_branch_use_e0;
wire blk2000122_r0_live = blk2000122_r0_token_q;
wire blk2000122_r0_c0_active = (blk2000122_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk2000122_r0_c1_active = (blk2000122_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk2000122_r0_c2_active = (blk2000122_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk2000122_r0_c3_active = (blk2000122_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [3:0] blk2000122_commit = {blk2000122_r0_c3_active, blk2000122_r0_c2_active, blk2000122_r0_c1_active, blk2000122_r0_c0_active};
wire [31:0] direct_out_b2000122_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b2000122_c0_s4_use_e0_exclude_c0_s4 = (!(|direct_out_b2000122_c0_s0_use_e0_exclude_c0_s0));
wire [15:0] direct_out_b2000122_c0_s5_use_e0_exclude_c0_s5;
wire [15:0] direct_out_b2000122_c0_s6_use_e0_exclude_c0_s6;
wire [16:0] direct_out_b2000122_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b2000122_c0_s5_use_e0_exclude_c0_s5} + {{1{1'b0}}, direct_out_b2000122_c0_s6_use_e0_exclude_c0_s6});
wire direct_out_b2000122_c0_s8_use_e0_exclude_c0_s8;
wire direct_out_b2000122_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000122_c0_s4_use_e0_exclude_c0_s4 | direct_out_b2000122_c0_s8_use_e0_exclude_c0_s8);
wire [31:0] direct_out_b2000122_c0_s10_use_e0_exclude_c0_s10;
wire [4:0] direct_out_b2000122_c0_s11_use_e0_exclude_c0_s11 = direct_out_b2000122_c0_s0_use_e0_exclude_c0_s0[4:0];
wire [6:0] direct_out_b2000122_c0_s12_use_e0_exclude_c0_s12 = ({{2{1'b0}}, direct_out_b2000122_c0_s11_use_e0_exclude_c0_s11} << 2);
wire [15:0] direct_out_b2000122_c0_s13_use_e0_exclude_c0_s13 = direct_out_b2000122_c0_s10_use_e0_exclude_c0_s10[15:0];
wire [7:0] direct_out_b2000122_c0_s17_use_e0_exclude_c0_s17;
wire [7:0] direct_out_b2000122_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b2000122_c0_s17_use_e0_exclude_c0_s17 | {{1{1'b0}}, direct_out_b2000122_c0_s12_use_e0_exclude_c0_s12});
wire [5:0] direct_out_b2000122_c0_s19_use_e0_exclude_c0_s19 = ({{1{1'b0}}, direct_out_b2000122_c0_s18_use_e0_exclude_c0_s18} >> 2);
wire blk2000123_r0_live = blk2000123_r0_token_q;
wire blk2000123_r0_c0_active = (blk2000123_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk2000123_r0_c1_active = (blk2000123_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk2000123_r0_c2_active = (blk2000123_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk2000123_r0_c3_active = (blk2000123_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [3:0] blk2000123_commit = {blk2000123_r0_c3_active, blk2000123_r0_c2_active, blk2000123_r0_c1_active, blk2000123_r0_c0_active};
wire [31:0] direct_out_b2000123_c0_s0_use_e0_exclude_c0_s0;
wire [4:0] direct_out_b2000123_c0_s2_use_e0_exclude_c0_s2;
wire [13:0] direct_out_b2000123_c0_s3_use_e0_exclude_c0_s3;
wire [14:0] direct_out_b2000123_c0_s4_use_e0_exclude_c0_s4;
wire [17:0] direct_out_b2000123_c0_s5_use_e0_exclude_c0_s5;
wire [15:0] direct_out_b2000123_c0_s7_use_e0_exclude_c0_s7;
wire [18:0] direct_out_b2000123_c0_s8_use_e0_exclude_c0_s8;
wire [16:0] direct_out_b2000123_c0_s9_use_e0_exclude_c0_s9;
wire [19:0] direct_out_b2000123_c0_s10_use_e0_exclude_c0_s10;
wire [31:0] direct_out_b2000123_c0_s11_use_e0_exclude_c0_s11 = ({{18{(($signed(direct_out_b2000123_c0_s3_use_e0_exclude_c0_s3) < 14'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s3_use_e0_exclude_c0_s3} + {{14{(($signed(direct_out_b2000123_c0_s5_use_e0_exclude_c0_s5) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s5_use_e0_exclude_c0_s5});
wire [20:0] direct_out_b2000123_c0_s12_use_e0_exclude_c0_s12;
wire [11:0] direct_out_b2000123_c0_s13_use_e0_exclude_c0_s13;
wire [31:0] direct_out_b2000123_c0_s14_use_e0_exclude_c0_s14 = ({{17{(($signed(direct_out_b2000123_c0_s4_use_e0_exclude_c0_s4) < 15'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s4_use_e0_exclude_c0_s4} + {{13{(($signed(direct_out_b2000123_c0_s8_use_e0_exclude_c0_s8) < 19'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s8_use_e0_exclude_c0_s8});
wire [21:0] direct_out_b2000123_c0_s15_use_e0_exclude_c0_s15;
wire [12:0] direct_out_b2000123_c0_s16_use_e0_exclude_c0_s16;
wire [31:0] direct_out_b2000123_c0_s17_use_e0_exclude_c0_s17 = ({{16{(($signed(direct_out_b2000123_c0_s7_use_e0_exclude_c0_s7) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s7_use_e0_exclude_c0_s7} + {{12{(($signed(direct_out_b2000123_c0_s10_use_e0_exclude_c0_s10) < 20'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s10_use_e0_exclude_c0_s10});
wire [22:0] direct_out_b2000123_c0_s18_use_e0_exclude_c0_s18;
wire [31:0] direct_out_b2000123_c0_s19_use_e0_exclude_c0_s19 = ({{15{(($signed(direct_out_b2000123_c0_s9_use_e0_exclude_c0_s9) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s9_use_e0_exclude_c0_s9} + {{11{(($signed(direct_out_b2000123_c0_s12_use_e0_exclude_c0_s12) < 21'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s12_use_e0_exclude_c0_s12});
wire [23:0] direct_out_b2000123_c0_s20_use_e0_exclude_c0_s20;
wire [31:0] direct_out_b2000123_c0_s21_use_e0_exclude_c0_s21 = ({{14{(($signed(direct_out_b2000123_c0_s5_use_e0_exclude_c0_s5) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s5_use_e0_exclude_c0_s5} + {{10{(($signed(direct_out_b2000123_c0_s15_use_e0_exclude_c0_s15) < 22'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s15_use_e0_exclude_c0_s15});
wire [31:0] direct_out_b2000123_c0_s22_use_e0_exclude_c0_s22;
wire [24:0] direct_out_b2000123_c0_s23_use_e0_exclude_c0_s23;
wire [31:0] direct_out_b2000123_c0_s24_use_e0_exclude_c0_s24 = ({{20{(($signed(direct_out_b2000123_c0_s13_use_e0_exclude_c0_s13) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s13_use_e0_exclude_c0_s13} + direct_out_b2000123_c0_s14_use_e0_exclude_c0_s14);
wire direct_out_b2000123_c0_s25_use_e0_exclude_c0_s25;
wire [31:0] direct_out_b2000123_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b2000123_c0_s25_use_e0_exclude_c0_s25 ? direct_out_b2000123_c0_s22_use_e0_exclude_c0_s22 : 32'd0);
wire [31:0] direct_out_b2000123_c0_s27_use_e0_exclude_c0_s27 = ({{13{(($signed(direct_out_b2000123_c0_s8_use_e0_exclude_c0_s8) < 19'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s8_use_e0_exclude_c0_s8} + {{9{(($signed(direct_out_b2000123_c0_s18_use_e0_exclude_c0_s18) < 23'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s18_use_e0_exclude_c0_s18});
wire [31:0] direct_out_b2000123_c0_s28_use_e0_exclude_c0_s28 = ({{19{(($signed(direct_out_b2000123_c0_s16_use_e0_exclude_c0_s16) < 13'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s16_use_e0_exclude_c0_s16} + direct_out_b2000123_c0_s17_use_e0_exclude_c0_s17);
wire direct_out_b2000123_c0_s29_use_e0_exclude_c0_s29;
wire [31:0] direct_out_b2000123_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b2000123_c0_s29_use_e0_exclude_c0_s29 ? direct_out_b2000123_c0_s24_use_e0_exclude_c0_s24 : direct_out_b2000123_c0_s26_use_e0_exclude_c0_s26);
wire [31:0] direct_out_b2000123_c0_s31_use_e0_exclude_c0_s31 = ({{12{(($signed(direct_out_b2000123_c0_s10_use_e0_exclude_c0_s10) < 20'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s10_use_e0_exclude_c0_s10} + {{8{(($signed(direct_out_b2000123_c0_s20_use_e0_exclude_c0_s20) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s20_use_e0_exclude_c0_s20});
wire direct_out_b2000123_c0_s32_use_e0_exclude_c0_s32;
wire [7:0] direct_out_b2000123_c0_s33_use_e0_exclude_c0_s33 = (direct_out_b2000123_c0_s32_use_e0_exclude_c0_s32 ? 8'd0 : 8'd128);
wire [31:0] direct_out_b2000123_c0_s34_use_e0_exclude_c0_s34 = ({{18{(($signed(direct_out_b2000123_c0_s3_use_e0_exclude_c0_s3) < 14'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s3_use_e0_exclude_c0_s3} + direct_out_b2000123_c0_s19_use_e0_exclude_c0_s19);
wire direct_out_b2000123_c0_s35_use_e0_exclude_c0_s35;
wire [31:0] direct_out_b2000123_c0_s36_use_e0_exclude_c0_s36 = (direct_out_b2000123_c0_s35_use_e0_exclude_c0_s35 ? direct_out_b2000123_c0_s28_use_e0_exclude_c0_s28 : direct_out_b2000123_c0_s30_use_e0_exclude_c0_s30);
wire [31:0] direct_out_b2000123_c0_s37_use_e0_exclude_c0_s37 = ({{11{(($signed(direct_out_b2000123_c0_s12_use_e0_exclude_c0_s12) < 21'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s12_use_e0_exclude_c0_s12} + {{7{(($signed(direct_out_b2000123_c0_s23_use_e0_exclude_c0_s23) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s23_use_e0_exclude_c0_s23});
wire [31:0] direct_out_b2000123_c0_s38_use_e0_exclude_c0_s38 = ({{17{(($signed(direct_out_b2000123_c0_s4_use_e0_exclude_c0_s4) < 15'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s4_use_e0_exclude_c0_s4} + direct_out_b2000123_c0_s21_use_e0_exclude_c0_s21);
wire direct_out_b2000123_c0_s39_use_e0_exclude_c0_s39;
wire [31:0] direct_out_b2000123_c0_s40_use_e0_exclude_c0_s40 = (direct_out_b2000123_c0_s39_use_e0_exclude_c0_s39 ? direct_out_b2000123_c0_s34_use_e0_exclude_c0_s34 : direct_out_b2000123_c0_s36_use_e0_exclude_c0_s36);
wire [16:0] direct_out_b2000123_c0_s41_use_e0_exclude_c0_s41;
wire [19:0] direct_out_b2000123_c0_s42_use_e0_exclude_c0_s42 = ({{3{1'b0}}, direct_out_b2000123_c0_s41_use_e0_exclude_c0_s41} << 3);
wire [31:0] direct_out_b2000123_c0_s43_use_e0_exclude_c0_s43 = ({{16{(($signed(direct_out_b2000123_c0_s7_use_e0_exclude_c0_s7) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s7_use_e0_exclude_c0_s7} + direct_out_b2000123_c0_s27_use_e0_exclude_c0_s27);
wire direct_out_b2000123_c0_s44_use_e0_exclude_c0_s44;
wire [31:0] direct_out_b2000123_c0_s45_use_e0_exclude_c0_s45 = (direct_out_b2000123_c0_s44_use_e0_exclude_c0_s44 ? direct_out_b2000123_c0_s38_use_e0_exclude_c0_s38 : direct_out_b2000123_c0_s40_use_e0_exclude_c0_s40);
wire [31:0] direct_out_b2000123_c0_s46_use_e0_exclude_c0_s46 = ({{15{(($signed(direct_out_b2000123_c0_s9_use_e0_exclude_c0_s9) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s9_use_e0_exclude_c0_s9} + direct_out_b2000123_c0_s31_use_e0_exclude_c0_s31);
wire direct_out_b2000123_c0_s47_use_e0_exclude_c0_s47;
wire [31:0] direct_out_b2000123_c0_s48_use_e0_exclude_c0_s48 = (direct_out_b2000123_c0_s47_use_e0_exclude_c0_s47 ? direct_out_b2000123_c0_s43_use_e0_exclude_c0_s43 : direct_out_b2000123_c0_s45_use_e0_exclude_c0_s45);
wire [20:0] direct_out_b2000123_c0_s50_use_e0_exclude_c0_s50 = ({{13{1'b0}}, direct_out_b2000123_c0_s33_use_e0_exclude_c0_s33} + {{1{1'b0}}, direct_out_b2000123_c0_s42_use_e0_exclude_c0_s42});
wire [31:0] direct_out_b2000123_c0_s51_use_e0_exclude_c0_s51 = ({{14{(($signed(direct_out_b2000123_c0_s5_use_e0_exclude_c0_s5) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s5_use_e0_exclude_c0_s5} + direct_out_b2000123_c0_s37_use_e0_exclude_c0_s37);
wire direct_out_b2000123_c0_s52_use_e0_exclude_c0_s52;
wire [31:0] direct_out_b2000123_c0_s53_use_e0_exclude_c0_s53 = (direct_out_b2000123_c0_s52_use_e0_exclude_c0_s52 ? direct_out_b2000123_c0_s46_use_e0_exclude_c0_s46 : direct_out_b2000123_c0_s48_use_e0_exclude_c0_s48);
wire direct_out_b2000123_c0_s54_use_e0_exclude_c0_s54;
wire [31:0] direct_out_b2000123_c0_s55_use_e0_exclude_c0_s55 = (direct_out_b2000123_c0_s54_use_e0_exclude_c0_s54 ? direct_out_b2000123_c0_s51_use_e0_exclude_c0_s51 : direct_out_b2000123_c0_s53_use_e0_exclude_c0_s53);
wire [31:0] direct_out_b2000123_c0_s56_use_e0_exclude_c0_s56 = ({{11{1'b0}}, direct_out_b2000123_c0_s50_use_e0_exclude_c0_s50} + direct_out_b2000123_c0_s55_use_e0_exclude_c0_s55);
wire direct_out_b2000123_c0_s57_use_e0_exclude_c0_s57;
wire [13:0] direct_out_b2000123_c0_s58_use_e0_exclude_c0_s58;
wire [11:0] direct_out_b2000123_c0_s59_use_e0_exclude_c0_s59;
wire [7:0] direct_out_b2000123_c0_s60_use_e0_exclude_c0_s60 = (direct_out_b2000123_c0_s57_use_e0_exclude_c0_s57 ? 8'd128 : 8'd0);
wire [14:0] direct_out_b2000123_c0_s61_use_e0_exclude_c0_s61 = ({{1{1'b0}}, direct_out_b2000123_c0_s58_use_e0_exclude_c0_s58} - {{3{1'b0}}, direct_out_b2000123_c0_s59_use_e0_exclude_c0_s59});
wire [30:0] direct_out_b2000123_c0_s62_use_e0_exclude_c0_s62;
wire [31:0] direct_out_b2000123_c0_s63_use_e0_exclude_c0_s63 = ({{17{(($signed(direct_out_b2000123_c0_s61_use_e0_exclude_c0_s61) < 15'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000123_c0_s61_use_e0_exclude_c0_s61} + {{1{1'b0}}, direct_out_b2000123_c0_s62_use_e0_exclude_c0_s62});
wire [14:0] direct_out_b2000123_c0_s65_use_e0_exclude_c0_s65;
wire [14:0] direct_out_b2000123_c0_s66_use_e0_exclude_c0_s66 = (direct_out_b2000123_c0_s63_use_e0_exclude_c0_s63[14:0] & direct_out_b2000123_c0_s65_use_e0_exclude_c0_s65);
wire blk2000124_r0_live = blk2000124_r0_token_q;
wire blk2000124_r0_c0_commit = (blk2000124_r0_live & stream_pin_endpoint2_available);
wire [31:0] direct_out_b2000124_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b2000124_c0_s1_use_e0_exclude_c0_s1;
wire [31:0] direct_out_b2000124_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b2000124_c0_s0_use_e0_exclude_c0_s0 + direct_out_b2000124_c0_s1_use_e0_exclude_c0_s1);
wire direct_out_b2000124_c0_s4_use_e0_exclude_c0_s4 = ($unsigned(direct_out_b2000124_c0_s2_use_e0_exclude_c0_s2) < $unsigned(32'd4049207296));
wire direct_out_b2000124_c0_s5_use_e0_exclude_c0_s5 = ($unsigned(32'd491519999) < $unsigned(direct_out_b2000124_c0_s2_use_e0_exclude_c0_s2));
wire [1:0] direct_out_b2000124_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b2000124_c0_s4_use_e0_exclude_c0_s4 ? 2'd2 : 2'd3);
wire direct_out_b2000124_c0_s7_use_e0_exclude_c0_s7 = $unsigned($signed(direct_out_b2000124_c0_s2_use_e0_exclude_c0_s2) >>> 31);
wire [1:0] direct_out_b2000124_c0_s8_use_e0_exclude_c0_s8 = ({{1{(($signed(direct_out_b2000124_c0_s7_use_e0_exclude_c0_s7) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000124_c0_s7_use_e0_exclude_c0_s7} & direct_out_b2000124_c0_s6_use_e0_exclude_c0_s6);
wire [7:0] direct_out_b2000124_c0_s9_use_e0_exclude_c0_s9;
wire [7:0] direct_out_b2000124_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b2000124_c0_s9_use_e0_exclude_c0_s9 & 8'd240);
wire [27:0] direct_out_b2000124_c0_s11_use_e0_exclude_c0_s11;
wire [27:0] direct_out_b2000124_c0_s12_use_e0_exclude_c0_s12 = ({{20{1'b0}}, direct_out_b2000124_c0_s10_use_e0_exclude_c0_s10} | direct_out_b2000124_c0_s11_use_e0_exclude_c0_s11);
wire [28:0] direct_out_b2000124_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000124_c0_s4_use_e0_exclude_c0_s4 ? 29'd491520000 : 29'd245760000);
wire [28:0] direct_out_b2000124_c0_s14_use_e0_exclude_c0_s14 = ({{28{(($signed(direct_out_b2000124_c0_s7_use_e0_exclude_c0_s7) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000124_c0_s7_use_e0_exclude_c0_s7} & direct_out_b2000124_c0_s13_use_e0_exclude_c0_s13);
wire [1:0] direct_out_b2000124_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b2000124_c0_s5_use_e0_exclude_c0_s5 ? 2'd2 : 2'd1);
wire [23:0] direct_out_b2000124_c0_s16_use_e0_exclude_c0_s16;
wire [23:0] direct_out_b2000124_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b2000124_c0_s16_use_e0_exclude_c0_s16 & 24'd16515072);
wire [27:0] direct_out_b2000124_c0_s18_use_e0_exclude_c0_s18 = ({{4{1'b0}}, direct_out_b2000124_c0_s17_use_e0_exclude_c0_s17} | direct_out_b2000124_c0_s12_use_e0_exclude_c0_s12);
wire direct_out_b2000124_c0_s19_use_e0_exclude_c0_s19 = ($signed(32'd245759999) < $signed(direct_out_b2000124_c0_s2_use_e0_exclude_c0_s2));
wire [2:0] direct_out_b2000124_c0_s20_use_e0_exclude_c0_s20 = (direct_out_b2000124_c0_s19_use_e0_exclude_c0_s19 ? {{1{1'b0}}, direct_out_b2000124_c0_s15_use_e0_exclude_c0_s15} : {{1{(($signed(direct_out_b2000124_c0_s8_use_e0_exclude_c0_s8) < 2'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000124_c0_s8_use_e0_exclude_c0_s8});
wire [29:0] direct_out_b2000124_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b2000124_c0_s5_use_e0_exclude_c0_s5 ? 30'd582221824 : 30'd827981824);
wire [29:0] direct_out_b2000124_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b2000124_c0_s19_use_e0_exclude_c0_s19 ? direct_out_b2000124_c0_s21_use_e0_exclude_c0_s21 : {{1{1'b0}}, direct_out_b2000124_c0_s14_use_e0_exclude_c0_s14});
wire [30:0] direct_out_b2000124_c0_s23_use_e0_exclude_c0_s23;
wire [11:0] direct_out_b2000124_c0_s24_use_e0_exclude_c0_s24;
wire [17:0] direct_out_b2000124_c0_s25_use_e0_exclude_c0_s25;
wire [28:0] direct_out_b2000124_c0_s26_use_e0_exclude_c0_s26;
wire [28:0] direct_out_b2000124_c0_s27_use_e0_exclude_c0_s27 = ({{11{1'b0}}, direct_out_b2000124_c0_s25_use_e0_exclude_c0_s25} | direct_out_b2000124_c0_s26_use_e0_exclude_c0_s26);
wire direct_out_b2000124_c0_s28_use_e0_exclude_c0_s28;
wire [19:0] direct_out_b2000124_c0_s29_use_e0_exclude_c0_s29;
wire [19:0] direct_out_b2000124_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b2000124_c0_s29_use_e0_exclude_c0_s29 & 20'd1048320);
wire [31:0] direct_out_b2000124_c0_s31_use_e0_exclude_c0_s31;
wire [31:0] direct_out_b2000124_c0_s32_use_e0_exclude_c0_s32 = ({{12{1'b0}}, direct_out_b2000124_c0_s30_use_e0_exclude_c0_s30} | direct_out_b2000124_c0_s31_use_e0_exclude_c0_s31);
wire [3:0] direct_out_b2000124_c0_s35_use_e0_exclude_c0_s35;
wire [3:0] direct_out_b2000124_c0_s37_use_e0_exclude_c0_s37;
wire [23:0] direct_out_b2000124_c0_s38_use_e0_exclude_c0_s38 = ({{20{1'b0}}, direct_out_b2000124_c0_s35_use_e0_exclude_c0_s35} << 20);
wire [27:0] direct_out_b2000124_c0_s39_use_e0_exclude_c0_s39 = ({{24{1'b0}}, direct_out_b2000124_c0_s37_use_e0_exclude_c0_s37} << 24);
wire [28:0] direct_out_b2000124_c0_s40_use_e0_exclude_c0_s40 = ({{1{1'b0}}, direct_out_b2000124_c0_s18_use_e0_exclude_c0_s18} + {{17{1'b0}}, direct_out_b2000124_c0_s24_use_e0_exclude_c0_s24});
wire [30:0] direct_out_b2000124_c0_s41_use_e0_exclude_c0_s41 = (direct_out_b2000124_c0_s23_use_e0_exclude_c0_s23 + {{2{1'b0}}, direct_out_b2000124_c0_s27_use_e0_exclude_c0_s27});
wire [27:0] direct_out_b2000124_c0_s42_use_e0_exclude_c0_s42 = ({{4{1'b0}}, direct_out_b2000124_c0_s38_use_e0_exclude_c0_s38} | direct_out_b2000124_c0_s39_use_e0_exclude_c0_s39);
wire [19:0] direct_out_b2000124_c0_s44_use_e0_exclude_c0_s44;
wire [31:0] direct_out_b2000124_c0_s46_use_e0_exclude_c0_s46 = ({{2{(($signed(direct_out_b2000124_c0_s22_use_e0_exclude_c0_s22) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000124_c0_s22_use_e0_exclude_c0_s22} + direct_out_b2000124_c0_s2_use_e0_exclude_c0_s2);
wire [30:0] direct_out_b2000124_c0_s47_use_e0_exclude_c0_s47 = ({{2{1'b0}}, direct_out_b2000124_c0_s40_use_e0_exclude_c0_s40} | direct_out_b2000124_c0_s41_use_e0_exclude_c0_s41);
wire [27:0] direct_out_b2000124_c0_s48_use_e0_exclude_c0_s48 = ({{8{1'b0}}, direct_out_b2000124_c0_s44_use_e0_exclude_c0_s44} | direct_out_b2000124_c0_s42_use_e0_exclude_c0_s42);
wire [31:0] direct_out_b2000124_c0_s49_use_e0_exclude_c0_s49;
wire [31:0] direct_out_b2000124_c0_s50_use_e0_exclude_c0_s50;
wire [30:0] direct_out_b2000124_c0_s51_use_e0_exclude_c0_s51;
wire [31:0] direct_out_b2000124_c0_s52_use_e0_exclude_c0_s52 = {{1{1'b0}}, direct_out_b2000124_c0_s51_use_e0_exclude_c0_s51};
wire [31:0] direct_out_b2000124_c0_s53_use_e0_exclude_c0_s53 = {{4{1'b0}}, direct_out_b2000124_c0_s48_use_e0_exclude_c0_s48};
wire [3:0] direct_out_b2000124_c0_s55_use_e0_exclude_c0_s55 = (direct_out_b2000124_c0_s28_use_e0_exclude_c0_s28 ? 4'd14 : 4'd15);
wire [30:0] direct_out_b2000124_c0_s57_use_e0_exclude_c0_s57;
wire [31:0] direct_out_b2000124_c0_s58_use_e0_exclude_c0_s58 = {{1{1'b0}}, direct_out_b2000124_c0_s57_use_e0_exclude_c0_s57};
wire blk2000001_r0_take_0 = (blk2000001_r0_live & blk2000001_c0_branch_use_e0);
wire blk2000001_r0_take_1 = (blk2000001_r0_live & (!blk2000001_c0_branch_use_e0));
wire blk2000002_r0_take_0 = (blk2000002_r0_live & stream_pin_endpoint3_offer_credit);
wire blk2000002_r0_take_1 = (blk2000002_r0_live & (!stream_pin_endpoint3_offer_credit));
wire blk2000003_r0_take_0 = (blk2000003_r0_live & direct_out_b2000003_c0_s2_use_e0_exclude_c0_s2);
wire blk2000003_r0_take_1 = (blk2000003_r0_live & (!direct_out_b2000003_c0_s2_use_e0_exclude_c0_s2));
wire blk2000004_r0_take_0 = (blk2000004_r0_live & direct_out_b2000004_c0_s0_use_e0_exclude_c0_s0);
wire blk2000004_r0_take_1 = (blk2000004_r0_live & (!direct_out_b2000004_c0_s0_use_e0_exclude_c0_s0));
wire blk2000005_r0_take_0 = (blk2000005_r0_live & direct_out_b2000005_c0_s0_use_e0_exclude_c0_s0);
wire blk2000005_r0_take_1 = (blk2000005_r0_live & (!direct_out_b2000005_c0_s0_use_e0_exclude_c0_s0));
wire blk2000006_r0_take_0 = (blk2000006_r0_live & direct_out_b2000006_c0_s1_use_e0_exclude_c0_s1);
wire blk2000006_r0_take_1 = (blk2000006_r0_live & (!direct_out_b2000006_c0_s1_use_e0_exclude_c0_s1));
wire blk2000008_r0_take_0 = (blk2000008_r0_live & direct_out_b2000008_c0_s1_use_e0_exclude_c0_s1);
wire blk2000008_r0_take_1 = (blk2000008_r0_live & (!direct_out_b2000008_c0_s1_use_e0_exclude_c0_s1));
wire blk2000010_r0_take_0 = (blk2000010_r0_live & direct_out_b2000010_c0_s0_use_e0_exclude_c0_s0);
wire blk2000010_r0_take_1 = (blk2000010_r0_live & (!direct_out_b2000010_c0_s0_use_e0_exclude_c0_s0));
wire blk2000011_r0_take_0 = (blk2000011_r0_live & direct_out_b2000011_c0_s1_use_e0_exclude_c0_s1);
wire blk2000011_r0_take_1 = (blk2000011_r0_live & (!direct_out_b2000011_c0_s1_use_e0_exclude_c0_s1));
wire blk2000013_r0_take_0 = (blk2000013_r0_live & direct_out_b2000013_c0_s1_use_e0_exclude_c0_s1);
wire blk2000013_r0_take_1 = (blk2000013_r0_live & (!direct_out_b2000013_c0_s1_use_e0_exclude_c0_s1));
wire blk2000015_r0_take_0 = (blk2000015_r0_live & direct_out_b2000015_c0_s0_use_e0_exclude_c0_s0);
wire blk2000015_r0_take_1 = (blk2000015_r0_live & (!direct_out_b2000015_c0_s0_use_e0_exclude_c0_s0));
wire blk2000016_r0_take_0 = (blk2000016_r0_live & direct_out_b2000016_c0_s0_use_e0_exclude_c0_s0);
wire blk2000016_r0_take_1 = (blk2000016_r0_live & (!direct_out_b2000016_c0_s0_use_e0_exclude_c0_s0));
wire blk2000017_r0_take_0 = (blk2000017_r0_live & direct_out_b2000017_c0_s1_use_e0_exclude_c0_s1);
wire blk2000017_r0_take_1 = (blk2000017_r0_live & (!direct_out_b2000017_c0_s1_use_e0_exclude_c0_s1));
wire blk2000019_r0_take_0 = (blk2000019_r0_live & direct_out_b2000019_c0_s1_use_e0_exclude_c0_s1);
wire blk2000019_r0_take_1 = (blk2000019_r0_live & (!direct_out_b2000019_c0_s1_use_e0_exclude_c0_s1));
wire blk2000021_r0_take_0 = (blk2000021_r0_live & direct_out_b2000021_c0_s0_use_e0_exclude_c0_s0);
wire blk2000021_r0_take_1 = (blk2000021_r0_live & (!direct_out_b2000021_c0_s0_use_e0_exclude_c0_s0));
wire blk2000022_r0_take_0 = (blk2000022_r0_live & direct_out_b2000022_c0_s0_use_e0_exclude_c0_s0);
wire blk2000022_r0_take_1 = (blk2000022_r0_live & (!direct_out_b2000022_c0_s0_use_e0_exclude_c0_s0));
wire blk2000024_r0_take_0 = (blk2000024_r0_live & direct_out_b2000024_c0_s0_use_e0_exclude_c0_s0);
wire blk2000024_r0_take_1 = (blk2000024_r0_live & (!direct_out_b2000024_c0_s0_use_e0_exclude_c0_s0));
wire blk2000027_r0_take_0 = (blk2000027_r0_live & blk2000027_c0_branch_use_e0);
wire blk2000027_r0_take_1 = (blk2000027_r0_live & (!blk2000027_c0_branch_use_e0));
wire blk2000029_r0_take_0 = (blk2000029_r0_live & stream_pin_endpoint2_offer_credit);
wire blk2000029_r0_take_1 = (blk2000029_r0_live & (!stream_pin_endpoint2_offer_credit));
wire blk2000031_r0_take_0 = (blk2000031_r0_c1_active & blk2000031_c1_branch_use_e1);
wire blk2000031_r0_take_1 = (blk2000031_r0_c1_active & (!blk2000031_c1_branch_use_e1));
wire blk2000032_r0_take_0 = (blk2000032_r0_live & blk2000032_c0_branch_use_e0);
wire blk2000032_r0_take_1 = (blk2000032_r0_live & (!blk2000032_c0_branch_use_e0));
wire blk2000033_r0_take_0 = (blk2000033_r0_live & blk2000033_c0_branch_use_e0);
wire blk2000033_r0_take_1 = (blk2000033_r0_live & (!blk2000033_c0_branch_use_e0));
wire blk2000034_r0_take_0 = (blk2000034_r0_live & blk2000034_c0_branch_use_e0);
wire blk2000034_r0_take_1 = (blk2000034_r0_live & (!blk2000034_c0_branch_use_e0));
wire blk2000036_r0_take_0 = (blk2000036_r0_live & direct_out_b2000036_c0_s1_use_e0_exclude_c0_s1);
wire blk2000036_r0_take_1 = (blk2000036_r0_live & (!direct_out_b2000036_c0_s1_use_e0_exclude_c0_s1));
wire blk2000038_r0_take_0 = (blk2000038_r0_live & direct_out_b2000038_c0_s25_use_e0_exclude_c0_s25);
wire blk2000038_r0_take_1 = (blk2000038_r0_live & (!direct_out_b2000038_c0_s25_use_e0_exclude_c0_s25));
wire blk2000039_r0_take_0 = (blk2000039_r0_c6_active & blk2000039_c6_branch_use_e6);
wire blk2000039_r0_take_1 = (blk2000039_r0_c6_active & (!blk2000039_c6_branch_use_e6));
wire blk2000041_r0_take_0 = (blk2000041_r0_live & blk2000041_c0_branch_use_e0);
wire blk2000041_r0_take_1 = (blk2000041_r0_live & (!blk2000041_c0_branch_use_e0));
wire blk2000042_r0_take_0 = (blk2000042_r0_live & blk2000042_c0_branch_use_e0);
wire blk2000042_r0_take_1 = (blk2000042_r0_live & (!blk2000042_c0_branch_use_e0));
wire blk2000043_r0_take_0 = (blk2000043_r0_c1_active & blk2000043_c1_branch_use_e1);
wire blk2000043_r0_take_1 = (blk2000043_r0_c1_active & (!blk2000043_c1_branch_use_e1));
wire blk2000044_r0_take_0 = (blk2000044_r0_live & blk2000044_c0_branch_use_e0);
wire blk2000044_r0_take_1 = (blk2000044_r0_live & (!blk2000044_c0_branch_use_e0));
wire blk2000045_r0_take_0 = (blk2000045_r0_live & blk2000045_c0_branch_use_e0);
wire blk2000045_r0_take_1 = (blk2000045_r0_live & (!blk2000045_c0_branch_use_e0));
wire blk2000046_r0_take_0 = (blk2000046_r0_live & blk2000046_c0_branch_use_e0);
wire blk2000046_r0_take_1 = (blk2000046_r0_live & (!blk2000046_c0_branch_use_e0));
wire blk2000047_r0_take_0 = (blk2000047_r0_live & stream_pin_endpoint2_offer_credit);
wire blk2000047_r0_take_1 = (blk2000047_r0_live & (!stream_pin_endpoint2_offer_credit));
wire blk2000048_r0_take_0;
wire blk2000048_r0_take_1;
wire blk2000050_r0_take_0 = (blk2000050_r0_live & blk2000050_c0_branch_use_e0);
wire blk2000050_r0_take_1 = (blk2000050_r0_live & (!blk2000050_c0_branch_use_e0));
wire blk2000052_r0_take_0 = (blk2000052_r0_live & stream_pin_endpoint1_peer);
wire blk2000052_r0_take_1 = (blk2000052_r0_live & (!stream_pin_endpoint1_peer));
wire blk2000058_r0_take_0 = (blk2000058_r0_c2_active & blk2000058_c2_branch_use_e2);
wire blk2000058_r0_take_1 = (blk2000058_r0_c2_active & (!blk2000058_c2_branch_use_e2));
wire blk2000066_r0_take_0 = (blk2000066_r0_live & direct_out_b2000066_c0_s6_use_e0_exclude_c0_s6);
wire blk2000066_r0_take_1 = (blk2000066_r0_live & (!direct_out_b2000066_c0_s6_use_e0_exclude_c0_s6));
wire blk2000069_r0_take_0 = (blk2000069_r0_live & blk2000069_c0_branch_use_e0);
wire blk2000069_r0_take_1 = ((blk2000069_r0_live & blk2000069_c0_branch_0f_use_e0) & blk2000069_c0_branch_1t_use_e0);
wire blk2000069_r0_take_2 = ((blk2000069_r0_live & blk2000069_c0_branch_0f_use_e0) & blk2000069_c0_branch_1f_use_e0);
wire blk2000072_r0_take_0 = (blk2000072_r0_live & blk2000072_c0_branch_use_e0);
wire blk2000072_r0_take_1 = ((blk2000072_r0_live & blk2000072_c0_branch_0f_use_e0) & blk2000072_c0_branch_1t_use_e0);
wire blk2000072_r0_take_2 = ((blk2000072_r0_live & blk2000072_c0_branch_0f_use_e0) & blk2000072_c0_branch_1f_use_e0);
wire blk2000074_r0_take_0 = (blk2000074_r0_live & blk2000074_c0_branch_use_e0);
wire blk2000074_r0_take_1 = ((blk2000074_r0_live & blk2000074_c0_branch_0f_use_e0) & blk2000074_c0_branch_1t_use_e0);
wire blk2000074_r0_take_2 = ((blk2000074_r0_live & blk2000074_c0_branch_0f_use_e0) & blk2000074_c0_branch_1f_use_e0);
wire blk2000076_r0_take_0 = (blk2000076_r0_live & blk2000076_c0_branch_use_e0);
wire blk2000076_r0_take_1 = (blk2000076_r0_live & (!blk2000076_c0_branch_use_e0));
wire blk2000085_r0_take_0 = (blk2000085_r0_live & blk2000085_c0_branch_use_e0);
wire blk2000085_r0_take_1 = (blk2000085_r0_live & (!blk2000085_c0_branch_use_e0));
wire blk2000089_r0_take_0 = ((blk2000089_r0_live & blk2000089_c0_branch_use_e0) & blk2000089_c0_branch_1t_use_e0);
wire blk2000089_r0_take_1 = ((blk2000089_r0_live & blk2000089_c0_branch_use_e0) & blk2000089_c0_branch_1f_use_e0);
wire blk2000089_r0_take_2 = ((((blk2000089_r0_live & blk2000089_c0_branch_0f_use_e0) & blk2000089_c0_branch_2t_use_e0) & blk2000089_c0_branch_3t_use_e0) & blk2000089_c0_branch_4t_use_e0);
wire blk2000089_r0_take_3 = ((((blk2000089_r0_live & blk2000089_c0_branch_0f_use_e0) & blk2000089_c0_branch_2t_use_e0) & blk2000089_c0_branch_3t_use_e0) & blk2000089_c0_branch_4f_use_e0);
wire blk2000089_r0_take_4 = (((blk2000089_r0_live & blk2000089_c0_branch_0f_use_e0) & blk2000089_c0_branch_2t_use_e0) & blk2000089_c0_branch_3f_use_e0);
wire blk2000089_r0_take_5 = ((blk2000089_r0_live & blk2000089_c0_branch_0f_use_e0) & blk2000089_c0_branch_2f_use_e0);
wire blk2000098_r0_take_0 = ((blk2000098_r0_live & blk2000098_c0_branch_use_e0) & blk2000098_c0_branch_1t_use_e0);
wire blk2000098_r0_take_1 = ((blk2000098_r0_live & blk2000098_c0_branch_use_e0) & blk2000098_c0_branch_1f_use_e0);
wire blk2000098_r0_take_2 = (blk2000098_r0_live & blk2000098_c0_branch_0f_use_e0);
wire blk2000099_r0_take_0 = (blk2000099_r0_live & direct_out_b2000099_c0_s2_use_e0_exclude_c0_s2);
wire blk2000099_r0_take_1 = (blk2000099_r0_live & (!direct_out_b2000099_c0_s2_use_e0_exclude_c0_s2));
wire blk2000103_r0_take_0 = (blk2000103_r0_live & blk2000103_c0_branch_use_e0);
wire blk2000103_r0_take_1 = (blk2000103_r0_live & (!blk2000103_c0_branch_use_e0));
wire blk2000105_r0_take_0 = (blk2000105_r0_live & blk2000105_c0_branch_use_e0);
wire blk2000105_r0_take_1 = (blk2000105_r0_live & (!blk2000105_c0_branch_use_e0));
wire blk2000109_r0_take_0 = (blk2000109_r0_live & blk2000109_c0_branch_use_e0);
wire blk2000109_r0_take_1 = (blk2000109_r0_live & (!blk2000109_c0_branch_use_e0));
wire blk2000111_r0_take_0 = (blk2000111_r0_live & blk2000111_c0_branch_use_e0);
wire blk2000111_r0_take_1 = (blk2000111_r0_live & (!blk2000111_c0_branch_use_e0));
wire blk2000115_r0_take_0 = (blk2000115_r0_live & blk2000115_c0_branch_use_e0);
wire blk2000115_r0_take_1 = (blk2000115_r0_live & (!blk2000115_c0_branch_use_e0));
wire blk2000117_r0_take_0 = (blk2000117_r0_live & blk2000117_c0_branch_use_e0);
wire blk2000117_r0_take_1 = (blk2000117_r0_live & (!blk2000117_c0_branch_use_e0));
wire blk2000121_r0_take_0 = (blk2000121_r0_live & blk2000121_c0_branch_use_e0);
wire blk2000121_r0_take_1 = (blk2000121_r0_live & (!blk2000121_c0_branch_use_e0));
wire blk2000031_r0_reset = (blk2000008_r0_take_1 | (blk2000031_r0_take_0 | blk2000031_r0_take_1));
wire blk2000039_r0_reset = (blk2000017_r0_take_0 | (blk2000039_r0_take_0 | blk2000039_r0_take_1));
wire blk2000043_r0_reset = (blk2000019_r0_take_1 | (blk2000043_r0_take_0 | blk2000043_r0_take_1));
wire blk2000048_r0_reset = (blk2000027_r0_take_1 | (blk2000048_r0_take_0 | blk2000048_r0_take_1));
wire blk2000054_r0_reset = (blk2000052_r0_take_0 | blk2000054_r0_c1_active);
wire blk2000058_r0_reset = (blk2000033_r0_take_0 | (blk2000058_r0_take_0 | blk2000058_r0_take_1));
wire blk2000064_r0_reset = (blk2000036_r0_take_0 | blk2000064_r0_c5_active);
wire blk2000112_r0_reset = (blk2000111_r0_take_1 | blk2000112_r0_c1_active);
wire blk2000120_r0_reset = (blk2000046_r0_take_1 | blk2000120_r0_c1_active);
wire blk2000122_r0_reset = (blk2000121_r0_take_1 | blk2000122_r0_c2_active);
wire blk2000123_r0_reset = (blk2000121_r0_take_0 | blk2000123_r0_c2_active);
wire stream_capture_b31_c1_p0_take_r0;
wire stream_capture_b31_c1_p0_present = (blk2000031_r0_c1_active & (stream_capture_b31_c1_p0_full_r0 | stream_capture_b31_c1_p0_take_r0));
wire stream_capture_b31_c1_p0_write = ((blk2000031_r0_c1_active & (!(stream_capture_b31_c1_p0_full_r0 | stream_capture_b31_c1_p0_take_r0))) | stream_capture_b31_c1_p0_take_r0);
wire stream_capture_b48_c1_p0_take_r0;
wire stream_capture_b48_c1_p0_present = (blk2000048_r0_c1_active & (stream_capture_b48_c1_p0_full_r0 | stream_capture_b48_c1_p0_take_r0));
wire stream_capture_b48_c1_p0_write = ((blk2000048_r0_c1_active & (!(stream_capture_b48_c1_p0_full_r0 | stream_capture_b48_c1_p0_take_r0))) | stream_capture_b48_c1_p0_take_r0);
wire stream_capture_b58_c1_p0_take_r0;
wire stream_capture_b58_c1_p0_present = (blk2000058_r0_c1_active & (stream_capture_b58_c1_p0_full_r0 | stream_capture_b58_c1_p0_take_r0));
wire stream_capture_b58_c1_p0_write = ((blk2000058_r0_c1_active & (!(stream_capture_b58_c1_p0_full_r0 | stream_capture_b58_c1_p0_take_r0))) | stream_capture_b58_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b54_c0_p1_take_r0;
wire stream_capture_b54_c0_p1_ready_r0 = (stream_capture_b54_c0_p1_full_r0 | stream_capture_b54_c0_p1_take_r0);
wire stream_capture_b54_c0_p1_write = ((blk2000054_r0_c0_commit & (!(stream_capture_b54_c0_p1_full_r0 | stream_capture_b54_c0_p1_take_r0))) | stream_capture_b54_c0_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire [31:0] stream_payload_b55_c0_p2_r0_f0;
wire [31:0] stream_payload_b55_c0_p2_r0_f1;
wire [31:0] stream_payload_b55_c0_p2_r0_f2;
wire [31:0] stream_payload_b55_c0_p2_r0_f3;
wire [31:0] stream_payload_b55_c0_p2_r0_f4;
wire [31:0] stream_payload_b55_c0_p2_r0_f5;
wire [31:0] stream_payload_b55_c0_p2_r0_f6;
wire [31:0] stream_payload_b55_c0_p2_r0_f7;
wire [31:0] stream_payload_b124_c0_p2_r0_f6;
wire [31:0] stream_enqueue_p2_field0 = (blk2000124_r0_c0_commit ? direct_out_b2000124_c0_s52_use_e0_exclude_c0_s52 : stream_payload_b55_c0_p2_r0_f0);
wire [31:0] stream_enqueue_p2_field1 = (blk2000124_r0_c0_commit ? direct_out_b2000124_c0_s50_use_e0_exclude_c0_s50 : stream_payload_b55_c0_p2_r0_f1);
wire [31:0] stream_enqueue_p2_field2 = (blk2000124_r0_c0_commit ? direct_out_b2000124_c0_s53_use_e0_exclude_c0_s53 : stream_payload_b55_c0_p2_r0_f2);
wire [31:0] stream_enqueue_p2_field3 = (blk2000124_r0_c0_commit ? direct_out_b2000124_c0_s49_use_e0_exclude_c0_s49 : stream_payload_b55_c0_p2_r0_f3);
wire [31:0] stream_enqueue_p2_field4 = (blk2000124_r0_c0_commit ? direct_out_b2000124_c0_s46_use_e0_exclude_c0_s46 : stream_payload_b55_c0_p2_r0_f4);
wire [31:0] stream_enqueue_p2_field5 = (blk2000124_r0_c0_commit ? direct_out_b2000124_c0_s58_use_e0_exclude_c0_s58 : stream_payload_b55_c0_p2_r0_f5);
wire [31:0] stream_enqueue_p2_field6 = (blk2000124_r0_c0_commit ? stream_payload_b124_c0_p2_r0_f6 : stream_payload_b55_c0_p2_r0_f6);
wire [31:0] stream_enqueue_p2_field7 = (blk2000055_r0_c0_commit ? stream_payload_b55_c0_p2_r0_f7 : 32'd0);
wire endpoint2_quota = (blk2000055_r0_live | blk2000124_r0_live);
wire endpoint2_enqueue = (blk2000055_r0_c0_commit | blk2000124_r0_c0_commit);
wire capture_b39_c0_s20_enable_source_issue = blk2000039_commit[0];
wire capture_b39_c0_s21_enable_source_issue = blk2000039_commit[0];
wire capture_b39_c0_s22_enable_source_issue = blk2000039_commit[0];
wire capture_b39_c0_s23_enable_source_issue = blk2000039_commit[0];
wire capture_b39_c0_s26_enable_source_issue = blk2000039_commit[0];
wire capture_b39_c0_s27_enable_source_issue = blk2000039_commit[0];
wire capture_b39_c0_s39_enable_source_issue = blk2000039_commit[0];
wire capture_b39_c0_s40_enable_source_issue = blk2000039_commit[0];
wire capture_b39_c2_s8_enable_source_issue = blk2000039_commit[2];
wire capture_b39_c4_s6_enable_source_issue = blk2000039_commit[4];
wire capture_b39_c5_s8_enable_source_issue = blk2000039_commit[5];
wire capture_b43_c0_s60_enable_source_issue = blk2000043_commit[0];
wire capture_b43_c0_s65_enable_source_issue = blk2000043_commit[0];
wire capture_b43_c0_s69_enable_source_issue = blk2000043_commit[0];
wire capture_b43_c0_s70_enable_source_issue = blk2000043_commit[0];
wire capture_b43_c0_s72_enable_source_issue = blk2000043_commit[0];
wire capture_b43_c0_s74_enable_source_issue = blk2000043_commit[0];
wire capture_b64_c0_s17_enable_source_issue = blk2000064_commit[0];
wire capture_b64_c0_s18_enable_source_issue = blk2000064_commit[0];
wire capture_b64_c0_s19_enable_source_issue = blk2000064_commit[0];
wire capture_b64_c1_s5_enable_source_issue = blk2000064_commit[1];
wire capture_b64_c1_s5_enable_source_physical0_valid = capture_b64_c1_s5_enable_source_physical0_valid_q;
wire capture_b64_c1_s5_enable_source_physical1_valid = capture_b64_c1_s5_enable_source_physical1_valid_q;
wire capture_b64_c3_s5_enable_source_issue = blk2000064_commit[3];
wire capture_b64_c3_s6_enable_source_issue = blk2000064_commit[3];
wire capture_b64_c3_s7_enable_source_issue = blk2000064_commit[3];
wire capture_b64_c4_s8_enable_source_issue = blk2000064_commit[4];
wire capture_b112_c0_s6_enable_source_issue = blk2000112_commit[0];
wire capture_b112_c0_s16_enable_source_issue = blk2000112_commit[0];
wire capture_b112_c0_s17_enable_source_issue = blk2000112_commit[0];
wire capture_b120_c0_s45_enable_source_issue = blk2000120_commit[0];
wire capture_b122_c0_s7_enable_source_issue = blk2000122_commit[0];
wire capture_b123_c0_s56_enable_source_issue = blk2000123_commit[0];
wire capture_b123_c0_s60_enable_source_issue = blk2000123_commit[0];
wire capture_b123_c1_s0_enable_source_issue = blk2000123_commit[1];
wire [31:0] blk2000031_write_1_1_4276_data = (stream_capture_b31_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk2000031_write_1_1_5747_data = (stream_capture_b31_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk2000031_write_1_1_5748_data = (stream_capture_b31_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk2000031_write_1_1_5749_data = (stream_capture_b31_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire blk2000031_write_1_1_5755_data = (stream_capture_b31_c1_p0_take_r0 ? stream_pin_endpoint0_ingress9 : 1'd0);
wire [31:0] blk2000048_write_1_1_4327_data = (stream_capture_b48_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk2000048_write_1_1_5798_data = (stream_capture_b48_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk2000048_write_1_1_5799_data = (stream_capture_b48_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk2000048_write_1_1_5800_data = (stream_capture_b48_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk2000048_write_1_1_5805_data = (stream_capture_b48_c1_p0_take_r0 ? stream_pin_endpoint0_ingress8[31:0] : 32'd0);
wire blk2000048_write_1_1_5806_data = (stream_capture_b48_c1_p0_take_r0 ? stream_pin_endpoint0_ingress9 : 1'd0);
wire [31:0] blk2000054_write_1_0_4347_data = stream_pin_endpoint1_ingress0[31:0];
wire [31:0] blk2000054_write_1_0_5825_data = stream_pin_endpoint1_ingress1[31:0];
wire [31:0] blk2000054_write_1_0_5826_data = stream_pin_endpoint1_ingress2[31:0];
wire [31:0] blk2000054_write_1_0_5827_data = stream_pin_endpoint1_ingress3[31:0];
wire [31:0] blk2000054_write_1_0_5828_data = stream_pin_endpoint1_ingress4[31:0];
wire [31:0] blk2000054_write_1_0_5829_data = stream_pin_endpoint1_ingress5[31:0];
wire [31:0] blk2000054_write_1_0_5830_data = stream_pin_endpoint1_ingress6[31:0];
wire [31:0] blk2000054_write_1_0_5831_data = stream_pin_endpoint1_ingress7[31:0];
wire [31:0] blk2000058_write_1_1_4442_data = (stream_capture_b58_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk2000058_write_1_1_5707_data = (stream_capture_b58_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk2000058_write_1_1_5708_data = (stream_capture_b58_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk2000058_write_1_1_5709_data = (stream_capture_b58_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk2000058_write_1_1_5710_data = (stream_capture_b58_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk2000058_write_1_1_5711_data = (stream_capture_b58_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk2000058_write_1_1_5712_data = (stream_capture_b58_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk2000058_write_1_1_5713_data = (stream_capture_b58_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire blk2000058_write_1_1_5715_data = (stream_capture_b58_c1_p0_take_r0 ? stream_pin_endpoint0_ingress9 : 1'd0);
wire fu_c0_int_mul__w13__u6__s8__VDSP1_0_ce_drive = (blk2000039_r0_live & blk2000039_r0_c2_active);
wire fu_c0_int_mul__w24__u17__s8__VDSP1_0_ce_drive = (blk2000039_r0_live & blk2000039_r0_c0_active);
wire [23:0] fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_p0_arm0;
wire fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_ce_drive = (blk2000064_r0_live & blk2000064_r0_c1_active);
wire [23:0] fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_p0_arm0;
wire [31:0] fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_p0_arm0;
wire [31:0] fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_p0_arm0;
wire [31:0] fu_c0_int_mul__w32__s32__s32__VDSP3_0_p0_arm0;
wire fu_c0_int_mul__w32__s32__s32__VDSP3_0_ce_drive = (blk2000123_r0_live & blk2000123_r0_c0_active);
wire [31:0] fu_c0_int_mul__w32__s32__s6__VDSP2_0_p0_arm0;
wire [15:0] fu_c0_int_mul__w32__u16__s32__VDSP2_0_p0_arm0;
wire fu_c0_int_mul__w32__u16__s32__VDSP2_0_ce_drive = (blk2000122_r0_live & blk2000122_r0_c0_active);
wire [23:0] fu_c0_int_mul__w32__u24__s23__VDSP2_0_p0_arm0;
wire [23:0] fu_c0_int_mul__w32__u24__s32__VDSP2_0_p0_arm0;
wire [28:0] fu_c0_int_mul__w32__u29__s23__VDSP2_0_p0_arm0;
wire [3:0] fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_p1_arm0;
wire fu_c0_int_shift__w16__s16__u5__VLUT29_0_p0_or0 = (|{(blk2000039_r0_live & blk2000039_r0_c0_active), (blk2000123_r0_live & blk2000123_r0_c0_active)});
wire [15:0] fu_c0_int_shift__w16__s16__u5__VLUT29_0_p0_1_value = (fu_c0_int_shift__w16__s16__u5__VLUT29_0_p0_or0 ? 16'd17536 : 16'd30720);
wire [15:0] fu_c0_int_shift__w16__s16__u5__VLUT29_0_a_drive = ((((blk2000039_r0_live & blk2000039_r0_c0_active) | (blk2000043_r0_live & blk2000043_r0_c0_active)) | (blk2000123_r0_live & blk2000123_r0_c0_active)) ? fu_c0_int_shift__w16__s16__u5__VLUT29_0_p0_1_value : 16'd0);
wire fu_c0_int_shift__w16__s16__u5__VLUT29_0_p1_0_select = (blk2000039_r0_live & blk2000039_r0_c0_active);
wire [4:0] fu_c0_int_shift__w16__s16__u5__VLUT29_0_p1_0_value = (fu_c0_int_shift__w16__s16__u5__VLUT29_0_p1_0_select ? direct_out_b2000039_c0_s2_use_e0_exclude_c0_s2 : direct_out_b2000043_c0_s19_use_e0_exclude_c0_s19);
wire fu_c0_int_shift__w16__s16__u5__VLUT29_0_p1_0_valid = (fu_c0_int_shift__w16__s16__u5__VLUT29_0_p1_0_select | (blk2000043_r0_live & blk2000043_r0_c0_active));
wire [4:0] fu_c0_int_shift__w16__s16__u5__VLUT29_0_p1_1_value = (fu_c0_int_shift__w16__s16__u5__VLUT29_0_p1_0_valid ? fu_c0_int_shift__w16__s16__u5__VLUT29_0_p1_0_value : direct_out_b2000123_c0_s2_use_e0_exclude_c0_s2);
wire [4:0] fu_c0_int_shift__w16__s16__u5__VLUT29_0_b_drive = ((((blk2000039_r0_live & blk2000039_r0_c0_active) | (blk2000043_r0_live & blk2000043_r0_c0_active)) | (blk2000123_r0_live & blk2000123_r0_c0_active)) ? fu_c0_int_shift__w16__s16__u5__VLUT29_0_p1_1_value : 5'd0);
wire fu_c0_int_shift__w16__s16__u5__VLUT29_0_ce_drive = (((blk2000039_r0_live & blk2000039_r0_c0_active) | (blk2000123_r0_live & blk2000123_r0_c0_active)) | (blk2000043_r0_live & blk2000043_r0_c0_active));
wire [4:0] fu_c0_int_shift__w31__s31__u5__VLUT70_0_p1_arm0;
wire [4:0] fu_c0_int_shift__w32__s32__u5__VLUT72_0_p1_0_value = (fu_c0_int_shift__w16__s16__u5__VLUT29_0_p1_0_select ? direct_out_b2000039_c0_s2_use_e0_exclude_c0_s2 : direct_out_b2000123_c0_s2_use_e0_exclude_c0_s2);
wire [4:0] fu_c0_int_shift__w32__s32__u5__VLUT72_0_b_drive = (((blk2000039_r0_live & blk2000039_r0_c0_active) | (blk2000123_r0_live & blk2000123_r0_c0_active)) ? fu_c0_int_shift__w32__s32__u5__VLUT72_0_p1_0_value : 5'd0);
wire fu_c0_int_shift__w32__s32__u5__VLUT72_0_ce_drive = ((blk2000039_r0_live & blk2000039_r0_c0_active) | (blk2000123_r0_live & blk2000123_r0_c0_active));
wire [3:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p0_arm0;
wire [3:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_a_drive = (blk2000099_r0_live ? fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p0_arm0 : 4'd0);
wire [1:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p1_arm0;
wire [1:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_b_drive = (blk2000099_r0_live ? fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p1_arm0 : 2'd0);
wire [6:0] fu_c0_int_shift__w7__s7__u5__VLUT10_0_p0_arm0;
wire [6:0] fu_c0_int_shift__w7__s7__u5__VLUT10_0_a_drive = (blk2000066_r0_live ? fu_c0_int_shift__w7__s7__u5__VLUT10_0_p0_arm0 : 7'd0);
wire [4:0] fu_c0_int_shift__w7__s7__u5__VLUT10_0_b_drive = (blk2000066_r0_live ? direct_out_b2000066_c0_s0_use_e0_exclude_c0_s0 : 5'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [7:0] arch_r4096;
initial arch_r4096 = 0;
reg [7:0] arch_r4097;
initial arch_r4097 = 0;
reg [7:0] arch_r4098;
initial arch_r4098 = 0;
reg [7:0] arch_r4099;
initial arch_r4099 = 0;
reg [7:0] arch_r4100;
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
reg arch_r4122;
initial arch_r4122 = 0;
reg arch_r4123;
initial arch_r4123 = 0;
reg arch_r4124;
initial arch_r4124 = 0;
reg arch_r4125;
initial arch_r4125 = 0;
reg arch_r4126;
initial arch_r4126 = 0;
reg arch_r4127;
initial arch_r4127 = 0;
reg [7:0] arch_r4128;
initial arch_r4128 = 0;
reg [7:0] arch_r4129;
initial arch_r4129 = 0;
reg [7:0] arch_r4130;
initial arch_r4130 = 0;
reg [7:0] arch_r4131;
initial arch_r4131 = 0;
reg [7:0] arch_r4132;
initial arch_r4132 = 0;
reg [7:0] arch_r4133;
initial arch_r4133 = 0;
reg [7:0] arch_r4134;
initial arch_r4134 = 0;
reg arch_r4135;
initial arch_r4135 = 0;
reg arch_r4136;
initial arch_r4136 = 0;
reg arch_r4137;
initial arch_r4137 = 0;
reg [2:0] arch_r4138;
initial arch_r4138 = 0;
reg [3:0] arch_r4139;
initial arch_r4139 = 0;
reg [3:0] arch_r4140;
initial arch_r4140 = 0;
reg [15:0] arch_r4141;
initial arch_r4141 = 0;
reg [7:0] arch_r4142;
initial arch_r4142 = 0;
reg arch_r4143;
initial arch_r4143 = 0;
reg arch_r4144;
initial arch_r4144 = 0;
reg arch_r4145;
initial arch_r4145 = 0;
reg [2:0] arch_r4146;
initial arch_r4146 = 0;
reg [3:0] arch_r4147;
initial arch_r4147 = 0;
reg [3:0] arch_r4148;
initial arch_r4148 = 0;
reg [15:0] arch_r4149;
initial arch_r4149 = 0;
reg [7:0] arch_r4150;
initial arch_r4150 = 0;
reg arch_r4151;
initial arch_r4151 = 0;
reg arch_r4152;
initial arch_r4152 = 0;
reg arch_r4153;
initial arch_r4153 = 0;
reg [2:0] arch_r4154;
initial arch_r4154 = 0;
reg [3:0] arch_r4155;
initial arch_r4155 = 0;
reg [3:0] arch_r4156;
initial arch_r4156 = 0;
reg [15:0] arch_r4157;
initial arch_r4157 = 0;
reg [7:0] arch_r4158;
initial arch_r4158 = 0;
reg arch_r4159;
initial arch_r4159 = 0;
reg arch_r4160;
initial arch_r4160 = 0;
reg arch_r4161;
initial arch_r4161 = 0;
reg [2:0] arch_r4162;
initial arch_r4162 = 0;
reg [3:0] arch_r4163;
initial arch_r4163 = 0;
reg [3:0] arch_r4164;
initial arch_r4164 = 0;
reg [15:0] arch_r4165;
initial arch_r4165 = 0;
reg [7:0] arch_r4166;
initial arch_r4166 = 0;
reg arch_r4167;
initial arch_r4167 = 0;
reg arch_r4168;
initial arch_r4168 = 0;
reg arch_r4169;
initial arch_r4169 = 0;
reg [2:0] arch_r4170;
initial arch_r4170 = 0;
reg [3:0] arch_r4171;
initial arch_r4171 = 0;
reg [3:0] arch_r4172;
initial arch_r4172 = 0;
reg [15:0] arch_r4173;
initial arch_r4173 = 0;
reg [7:0] arch_r4174;
initial arch_r4174 = 0;
reg arch_r4175;
initial arch_r4175 = 0;
reg arch_r4176;
initial arch_r4176 = 0;
reg arch_r4177;
initial arch_r4177 = 0;
reg [2:0] arch_r4178;
initial arch_r4178 = 0;
reg [3:0] arch_r4179;
initial arch_r4179 = 0;
reg [3:0] arch_r4180;
initial arch_r4180 = 0;
reg [15:0] arch_r4181;
initial arch_r4181 = 0;
reg [31:0] arch_r4182;
initial arch_r4182 = 0;
reg [31:0] arch_r4183;
initial arch_r4183 = 0;
reg [31:0] arch_r4184;
initial arch_r4184 = 0;
reg [31:0] arch_r4185;
initial arch_r4185 = 0;
reg [31:0] arch_r4186;
initial arch_r4186 = 0;
reg [31:0] arch_r4187;
initial arch_r4187 = 0;
reg [31:0] arch_r4188;
initial arch_r4188 = 0;
reg [31:0] arch_r4189;
initial arch_r4189 = 0;
reg [7:0] arch_r4190;
initial arch_r4190 = 0;
reg [31:0] arch_r4191;
initial arch_r4191 = 0;
reg [31:0] arch_r4192;
initial arch_r4192 = 0;
reg [24:0] arch_r4193;
initial arch_r4193 = 0;
reg [3:0] arch_r4194;
initial arch_r4194 = 0;
reg [11:0] arch_r4195;
initial arch_r4195 = 0;
reg [9:0] arch_r4196;
initial arch_r4196 = 0;
reg [9:0] arch_r4197;
initial arch_r4197 = 0;
reg arch_r4198;
initial arch_r4198 = 0;
reg [11:0] arch_r4199;
initial arch_r4199 = 0;
reg arch_r4200;
initial arch_r4200 = 0;
reg [7:0] arch_r4201;
initial arch_r4201 = 0;
reg arch_r4202;
initial arch_r4202 = 0;
reg arch_r4203;
initial arch_r4203 = 0;
reg [3:0] arch_r4204;
initial arch_r4204 = 4'h1;
reg [31:0] arch_r4205;
initial arch_r4205 = 0;
reg [3:0] arch_r4206;
initial arch_r4206 = 4'h8;
reg [31:0] arch_r4207;
initial arch_r4207 = 0;
reg [31:0] arch_r4208;
initial arch_r4208 = 0;
reg [31:0] arch_r4209;
initial arch_r4209 = 0;
reg arch_r4210;
initial arch_r4210 = 0;
reg arch_r4211;
initial arch_r4211 = 0;
reg [27:0] arch_r4212;
initial arch_r4212 = 0;
reg [31:0] arch_r4213;
initial arch_r4213 = 0;
reg arch_r4214;
initial arch_r4214 = 0;
reg arch_r4215;
initial arch_r4215 = 0;
reg [2:0] arch_r4216;
initial arch_r4216 = 0;
reg [3:0] arch_r4217;
initial arch_r4217 = 0;
reg [3:0] arch_r4218;
initial arch_r4218 = 0;
reg arch_r4219;
initial arch_r4219 = 0;
reg [3:0] arch_r4220;
initial arch_r4220 = 4'hf;
reg [3:0] arch_r4221;
initial arch_r4221 = 0;
reg [6:0] arch_r4222;
initial arch_r4222 = 0;
reg [15:0] arch_r4223;
initial arch_r4223 = 0;
reg [3:0] arch_r4224;
initial arch_r4224 = 0;
reg [3:0] arch_r4225;
initial arch_r4225 = 0;
reg [15:0] arch_r4226;
initial arch_r4226 = 0;
reg [7:0] arch_r4227;
initial arch_r4227 = 0;
reg [7:0] arch_r4228;
initial arch_r4228 = 0;
reg [31:0] arch_r4229;
initial arch_r4229 = 0;
reg [6:0] arch_r4230;
initial arch_r4230 = 0;
reg [5:0] arch_r4231;
initial arch_r4231 = 0;
reg [3:0] arch_r4232;
initial arch_r4232 = 0;
reg [7:0] arch_r4233;
initial arch_r4233 = 0;
reg [3:0] arch_r4234;
initial arch_r4234 = 0;
reg arch_r4235;
initial arch_r4235 = 0;
reg [7:0] arch_r4236;
initial arch_r4236 = 0;
reg [16:0] arch_r4237;
initial arch_r4237 = 0;
reg [7:0] arch_r4238;
initial arch_r4238 = 0;
reg [27:0] arch_r4239;
initial arch_r4239 = 0;
reg [31:0] arch_r4240;
initial arch_r4240 = 0;
reg [15:0] arch_r4241;
initial arch_r4241 = 0;
reg [31:0] arch_r4242;
initial arch_r4242 = 0;
reg [31:0] arch_r4243;
initial arch_r4243 = 0;
reg arch_r4244;
initial arch_r4244 = 0;
reg [15:0] arch_r4245;
initial arch_r4245 = 0;
reg arch_r4246;
initial arch_r4246 = 0;
reg [8:0] arch_r4247;
initial arch_r4247 = 0;
reg arch_r4248;
initial arch_r4248 = 0;
reg [3:0] arch_r4249;
initial arch_r4249 = 0;
reg [31:0] arch_r4250;
initial arch_r4250 = 0;
reg [31:0] arch_r4251;
initial arch_r4251 = 0;
reg [2:0] arch_r4252;
initial arch_r4252 = 0;
reg [26:0] arch_r4253;
initial arch_r4253 = 0;
reg arch_r4254;
initial arch_r4254 = 0;
reg arch_r4255;
initial arch_r4255 = 0;
reg [3:0] arch_r4256;
initial arch_r4256 = 0;
reg [31:0] arch_r4257;
initial arch_r4257 = 0;
reg [31:0] arch_r4258;
initial arch_r4258 = 0;
reg [31:0] arch_r4259;
initial arch_r4259 = 0;
reg [31:0] arch_r4260;
initial arch_r4260 = 0;
reg [31:0] arch_r4261;
initial arch_r4261 = 0;
reg arch_r4262;
initial arch_r4262 = 0;
reg [31:0] arch_r4263;
initial arch_r4263 = 0;
reg [31:0] arch_r4264;
initial arch_r4264 = 0;
reg [15:0] arch_r4265;
initial arch_r4265 = 0;
reg [15:0] arch_r4266;
initial arch_r4266 = 0;
reg [15:0] arch_r4267;
initial arch_r4267 = 0;
reg [31:0] arch_r4268;
initial arch_r4268 = 0;
reg [7:0] arch_r4269;
initial arch_r4269 = 0;
reg [3:0] arch_r4270;
initial arch_r4270 = 0;
reg [3:0] arch_r4271;
initial arch_r4271 = 0;
reg [3:0] arch_r4272;
initial arch_r4272 = 0;
reg [9:0] arch_r4273;
initial arch_r4273 = 0;
reg [31:0] arch_r4276;
initial arch_r4276 = 0;
reg [7:0] arch_r4301;
initial arch_r4301 = 0;
reg arch_r4310;
initial arch_r4310 = 0;
reg arch_r4317;
initial arch_r4317 = 0;
reg arch_r4323;
initial arch_r4323 = 0;
reg arch_r4326;
initial arch_r4326 = 0;
reg [31:0] arch_r4327;
initial arch_r4327 = 0;
reg [31:0] arch_r4347;
initial arch_r4347 = 0;
reg [31:0] arch_r4442;
initial arch_r4442 = 0;
reg [5:0] arch_r4578;
initial arch_r4578 = 0;
reg [5:0] arch_r4586;
initial arch_r4586 = 0;
reg [7:0] arch_r4652;
initial arch_r4652 = 0;
reg arch_r4653;
initial arch_r4653 = 0;
reg arch_r4668;
initial arch_r4668 = 0;
reg [31:0] arch_r4676;
initial arch_r4676 = 0;
reg [1:0] arch_r4692;
initial arch_r4692 = 0;
reg [31:0] arch_r4737;
initial arch_r4737 = 0;
reg [10:0] arch_r4738;
initial arch_r4738 = 0;
reg [1:0] arch_r4746;
initial arch_r4746 = 0;
reg [9:0] arch_r4747;
initial arch_r4747 = 0;
reg [15:0] arch_r4748;
initial arch_r4748 = 0;
reg [14:0] arch_r4749;
initial arch_r4749 = 0;
reg [31:0] arch_r4750;
initial arch_r4750 = 0;
reg [31:0] arch_r4751;
initial arch_r4751 = 0;
reg [7:0] arch_r4768;
initial arch_r4768 = 0;
reg arch_r4825;
initial arch_r4825 = 0;
reg arch_r4845;
initial arch_r4845 = 0;
reg arch_r5251;
initial arch_r5251 = 0;
reg [3:0] arch_r5257;
initial arch_r5257 = 0;
reg [3:0] arch_r5263;
initial arch_r5263 = 0;
reg [7:0] arch_r5269;
initial arch_r5269 = 0;
reg arch_r5635;
initial arch_r5635 = 0;
reg [2:0] arch_r5637;
initial arch_r5637 = 0;
reg [2:0] arch_r5706;
initial arch_r5706 = 0;
reg [31:0] arch_r5707;
initial arch_r5707 = 0;
reg [31:0] arch_r5708;
initial arch_r5708 = 0;
reg [31:0] arch_r5709;
initial arch_r5709 = 0;
reg [31:0] arch_r5710;
initial arch_r5710 = 0;
reg [31:0] arch_r5711;
initial arch_r5711 = 0;
reg [31:0] arch_r5712;
initial arch_r5712 = 0;
reg [31:0] arch_r5713;
initial arch_r5713 = 0;
reg arch_r5715;
initial arch_r5715 = 0;
reg arch_r5716;
initial arch_r5716 = 0;
reg arch_r5745;
initial arch_r5745 = 0;
reg [1:0] arch_r5746;
initial arch_r5746 = 0;
reg [31:0] arch_r5747;
initial arch_r5747 = 0;
reg [31:0] arch_r5748;
initial arch_r5748 = 0;
reg [31:0] arch_r5749;
initial arch_r5749 = 0;
reg arch_r5755;
initial arch_r5755 = 0;
reg [31:0] arch_r5798;
initial arch_r5798 = 0;
reg [31:0] arch_r5799;
initial arch_r5799 = 0;
reg [31:0] arch_r5800;
initial arch_r5800 = 0;
reg [31:0] arch_r5805;
initial arch_r5805 = 0;
reg arch_r5806;
initial arch_r5806 = 0;
reg [31:0] arch_r5825;
initial arch_r5825 = 0;
reg [31:0] arch_r5826;
initial arch_r5826 = 0;
reg [31:0] arch_r5827;
initial arch_r5827 = 0;
reg [31:0] arch_r5828;
initial arch_r5828 = 0;
reg [31:0] arch_r5829;
initial arch_r5829 = 0;
reg [31:0] arch_r5830;
initial arch_r5830 = 0;
reg [31:0] arch_r5831;
initial arch_r5831 = 0;
reg [7:0] arch_r5921;
initial arch_r5921 = 0;
wire arch_r4321 = arch_r4211;
wire [3:0] arch_r4311 = arch_r4220;
wire [3:0] arch_r4318 = arch_r4221;
wire [3:0] arch_r4306 = arch_r4224;
wire [5:0] arch_r4299 = arch_r4231;
wire [3:0] arch_r4298 = arch_r4232;
wire arch_r4295 = arch_r4235;
wire arch_r4639 = arch_r4246;
wire [5:0] arch_r4300 = arch_r4586;

// FU c0.int_mul__w13__u6__s8__VDSP1[0]
wire [12:0] fu_c0_int_mul__w13__u6__s8__VDSP1_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(13),
    .A_WIDTH(6),
    .B_WIDTH(8),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(13),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w13__u6__s8__VDSP1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w13__u6__s8__VDSP1_0_ce_drive),
    .din0(direct_out_b2000039_c2_s0_use_e2_exclude_c2_s0),
    .din1(8'd75),
    .dout(fu_c0_int_mul__w13__u6__s8__VDSP1_0_y)
);

// FU c0.int_mul__w24__u17__s8__VDSP1[0]
wire [23:0] fu_c0_int_mul__w24__u17__s8__VDSP1_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(24),
    .A_WIDTH(17),
    .B_WIDTH(8),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(24),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w24__u17__s8__VDSP1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w24__u17__s8__VDSP1_0_ce_drive),
    .din0(direct_out_b2000039_c0_s10_use_e0_exclude_c0_s10),
    .din1(8'd75),
    .dout(fu_c0_int_mul__w24__u17__s8__VDSP1_0_y)
);

// FU c0.int_mul__w25__o49__u24__u25__VDSP2[0]
wire [48:0] fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(25),
    .A_WIDTH(24),
    .B_WIDTH(25),
    .A_SIGNED(0),
    .B_SIGNED(0),
    .OUT_WIDTH(49),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_ce_drive),
    .din0(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_p0_arm0),
    .din1(25'd21990232),
    .dout(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_y)
);

// FU c0.int_mul__w28__u16__s12__VDSP1[0]
wire [27:0] fu_c0_int_mul__w28__u16__s12__VDSP1_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(28),
    .A_WIDTH(16),
    .B_WIDTH(12),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(28),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w28__u16__s12__VDSP1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w24__u17__s8__VDSP1_0_ce_drive),
    .din0(direct_out_b2000039_c0_s8_use_e0_exclude_c0_s8),
    .din1(direct_out_b2000039_c0_s5_use_e0_exclude_c0_s5),
    .dout(fu_c0_int_mul__w28__u16__s12__VDSP1_0_y)
);

// FU c0.int_mul__w32__o56__u24__u32__VDSP2[0]
wire [55:0] fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(24),
    .B_WIDTH(32),
    .A_SIGNED(0),
    .B_SIGNED(0),
    .OUT_WIDTH(56),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_ce_drive),
    .din0(fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_p0_arm0),
    .din1(32'd2385940233),
    .dout(fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_y)
);

// FU c0.int_mul__w32__o57__u32__u25__VDSP2[0]
wire [56:0] fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(32),
    .B_WIDTH(25),
    .A_SIGNED(0),
    .B_SIGNED(0),
    .OUT_WIDTH(57),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_ce_drive),
    .din0(fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_p0_arm0),
    .din1(25'd21990232),
    .dout(fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_y)
);

// FU c0.int_mul__w32__o64__u32__u32__VDSP4[0]
wire [63:0] fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(32),
    .B_WIDTH(32),
    .A_SIGNED(0),
    .B_SIGNED(0),
    .OUT_WIDTH(64),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_ce_drive),
    .din0(fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_p0_arm0),
    .din1(32'd2385940233),
    .dout(fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_y)
);

// FU c0.int_mul__w32__s32__s32__VDSP3[0]
wire [31:0] fu_c0_int_mul__w32__s32__s32__VDSP3_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(32),
    .B_WIDTH(32),
    .A_SIGNED(1),
    .B_SIGNED(1),
    .OUT_WIDTH(32),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__s32__s32__VDSP3_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w32__s32__s32__VDSP3_0_ce_drive),
    .din0(fu_c0_int_mul__w32__s32__s32__VDSP3_0_p0_arm0),
    .din1(direct_out_b2000123_c0_s0_use_e0_exclude_c0_s0),
    .dout(fu_c0_int_mul__w32__s32__s32__VDSP3_0_y)
);

// FU c0.int_mul__w32__s32__s6__VDSP2[0]
wire [31:0] fu_c0_int_mul__w32__s32__s6__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(32),
    .B_WIDTH(6),
    .A_SIGNED(1),
    .B_SIGNED(1),
    .OUT_WIDTH(32),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__s32__s6__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w24__u17__s8__VDSP1_0_ce_drive),
    .din0(fu_c0_int_mul__w32__s32__s6__VDSP2_0_p0_arm0),
    .din1(6'd25),
    .dout(fu_c0_int_mul__w32__s32__s6__VDSP2_0_y)
);

// FU c0.int_mul__w32__u16__s32__VDSP2[0]
wire [31:0] fu_c0_int_mul__w32__u16__s32__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(16),
    .B_WIDTH(32),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(32),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__u16__s32__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w32__u16__s32__VDSP2_0_ce_drive),
    .din0(fu_c0_int_mul__w32__u16__s32__VDSP2_0_p0_arm0),
    .din1(direct_out_b2000122_c0_s0_use_e0_exclude_c0_s0),
    .dout(fu_c0_int_mul__w32__u16__s32__VDSP2_0_y)
);

// FU c0.int_mul__w32__u24__s23__VDSP2[0]
wire [31:0] fu_c0_int_mul__w32__u24__s23__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(24),
    .B_WIDTH(23),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(32),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__u24__s23__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_ce_drive),
    .din0(fu_c0_int_mul__w32__u24__s23__VDSP2_0_p0_arm0),
    .din1(23'd2748779),
    .dout(fu_c0_int_mul__w32__u24__s23__VDSP2_0_y)
);

// FU c0.int_mul__w32__u24__s32__VDSP2[0]
wire [31:0] fu_c0_int_mul__w32__u24__s32__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(24),
    .B_WIDTH(32),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(32),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__u24__s32__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_ce_drive),
    .din0(fu_c0_int_mul__w32__u24__s32__VDSP2_0_p0_arm0),
    .din1(32'd2385940233),
    .dout(fu_c0_int_mul__w32__u24__s32__VDSP2_0_y)
);

// FU c0.int_mul__w32__u29__s23__VDSP2[0]
wire [31:0] fu_c0_int_mul__w32__u29__s23__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(29),
    .B_WIDTH(23),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(32),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__u29__s23__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_ce_drive),
    .din0(fu_c0_int_mul__w32__u29__s23__VDSP2_0_p0_arm0),
    .din1(23'd2748779),
    .dout(fu_c0_int_mul__w32__u29__s23__VDSP2_0_y)
);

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
    .ce(fu_c0_int_mul__w32__s32__s32__VDSP3_0_ce_drive),
    .sel(2'd0),
    .a(16'd65535),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_p1_arm0) >> 3), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_y)
);

// FU c0.int_shift__w16__s16__u5__VLUT29[0]
wire [15:0] fu_c0_int_shift__w16__s16__u5__VLUT29_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(16),
    .SHIFT_W(5),
    .OUT_WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(2),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w16__s16__u5__VLUT29_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w16__s16__u5__VLUT29_0_ce_drive),
    .sel(2'd1),
    .a(fu_c0_int_shift__w16__s16__u5__VLUT29_0_a_drive),
    .shamt(fu_c0_int_shift__w16__s16__u5__VLUT29_0_b_drive),
    .y(fu_c0_int_shift__w16__s16__u5__VLUT29_0_y)
);

// FU c0.int_shift__w31__s31__u5__VLUT70[0]
wire [30:0] fu_c0_int_shift__w31__s31__u5__VLUT70_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(31),
    .SHIFT_W(5),
    .OUT_WIDTH(31),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w31__s31__u5__VLUT70_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w32__u16__s32__VDSP2_0_ce_drive),
    .sel(2'd0),
    .a(31'd7),
    .shamt(fu_c0_int_shift__w31__s31__u5__VLUT70_0_p1_arm0),
    .y(fu_c0_int_shift__w31__s31__u5__VLUT70_0_y)
);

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
    .a(32'd7),
    .shamt(fu_c0_int_shift__w32__s32__u5__VLUT72_0_b_drive),
    .y(fu_c0_int_shift__w32__s32__u5__VLUT72_0_y)
);

// FU c0.int_shift__w4__s4__u2__a5f0p0p1__VLUT4[0]
wire [3:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(4),
    .SHIFT_W(5),
    .OUT_WIDTH(4),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(2),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk2000099_r0_live),
    .sel(2'd1),
    .a(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_a_drive),
    .shamt({1'b0, 1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_y)
);

// FU c0.int_shift__w7__s7__u5__VLUT10[0]
wire [6:0] fu_c0_int_shift__w7__s7__u5__VLUT10_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(7),
    .SHIFT_W(5),
    .OUT_WIDTH(7),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(2),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w7__s7__u5__VLUT10_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk2000066_r0_live),
    .sel(2'd1),
    .a(fu_c0_int_shift__w7__s7__u5__VLUT10_0_a_drive),
    .shamt(fu_c0_int_shift__w7__s7__u5__VLUT10_0_b_drive),
    .y(fu_c0_int_shift__w7__s7__u5__VLUT10_0_y)
);

// bank_2 (64 words × 32 bits)
wire bank_2_p0_en;
wire [5:0] bank_2_p0_addr;
wire signed [31:0] bank_2_p0_wdata;
wire bank_2_p1_en;
wire signed [31:0] bank_2_p1_rdata;
wire signed [31:0] bank_2_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(6), .DEPTH(64), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_2 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_2_p0_en),
    .w_addr(bank_2_p0_addr[5:0]),
    .w_data(bank_2_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_2_p1_en),
    .r_addr(direct_out_b2000122_c0_s19_use_e0_exclude_c0_s19[5:0]),
    .r_data(bank_2_p1_rdata), .r_data_native(bank_2_p1_rdata_native)
);

// bank_7 (256 words × 32 bits)
wire bank_7_p0_en;
wire [7:0] bank_7_p0_addr;
wire signed [31:0] bank_7_p0_wdata;
wire bank_7_p1_en;
wire [7:0] bank_7_p1_addr;
wire signed [31:0] bank_7_p1_rdata;
wire signed [31:0] bank_7_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(8), .DEPTH(256), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_7 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_7_p0_en),
    .w_addr(bank_7_p0_addr[7:0]),
    .w_data(bank_7_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_7_p1_en),
    .r_addr(bank_7_p1_addr[7:0]),
    .r_data(bank_7_p1_rdata), .r_data_native(bank_7_p1_rdata_native)
);

// Producer-qualified local completion-value registers
reg [16:0] lreg_b2000039_c0_s20_20;
reg [22:0] lreg_b2000039_c0_s21_21;
reg [31:0] lreg_b2000039_c0_s22_22;
reg [31:0] lreg_b2000039_c0_s23_23;
reg [31:0] lreg_b2000039_c0_s26_26;
reg [31:0] lreg_b2000039_c0_s27_27;
reg [7:0] lreg_b2000039_c0_s39_39;
reg lreg_b2000039_c0_s40_40;
reg [31:0] lreg_b2000039_c2_s8_8;
reg [31:0] lreg_b2000039_c4_s6_6;
reg [4:0] lreg_b2000039_c5_s8_8;
reg lreg_b2000043_c0_s60_60;
reg lreg_b2000043_c0_s65_65;
reg lreg_b2000043_c0_s69_69;
reg lreg_b2000043_c0_s70_70;
reg lreg_b2000043_c0_s72_72;
reg lreg_b2000043_c0_s74_74;
reg [31:0] lreg_b2000064_c0_s17_17;
reg [23:0] lreg_b2000064_c0_s18_18;
reg [28:0] lreg_b2000064_c0_s19_19;
reg [31:0] lreg_b2000064_c1_s5_5;
reg [31:0] lreg_b2000064_c3_s5_5;
reg [31:0] lreg_b2000064_c3_s6_6;
reg [31:0] lreg_b2000064_c3_s7_7;
reg [31:0] lreg_b2000064_c4_s8_8;
reg lreg_b2000112_c0_s6_6;
reg [31:0] lreg_b2000112_c0_s16_16;
reg lreg_b2000112_c0_s17_17;
reg lreg_b2000120_c0_s45_45;
reg [16:0] lreg_b2000122_c0_s7_7;
reg [31:0] lreg_b2000123_c0_s56_56;
reg [7:0] lreg_b2000123_c0_s60_60;
reg [31:0] lreg_b2000123_c1_s0_0;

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
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = 1'd0;
assign stream_pin_endpoint3_quota = blk2000026_r0_live;
assign stream_pin_endpoint3_enqueue = blk2000026_r0_c0_commit;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_field0 = direct_out_b2000026_c0_s1_use_e0_exclude_c0_s1;
assign blk2000001_c0_branch_use_e0 = ($unsigned(arch_r4191) != $unsigned(32'd1));
assign direct_out_b2000003_c0_s0_use_e0_exclude_c0_s0 = ({{28{1'b0}}, arch_r4256} << 24);
assign direct_out_b2000004_c0_s0_use_e0_exclude_c0_s0 = ($signed(32'd3) < $signed({{24{arch_r4768[7]}}, arch_r4768}));
assign direct_out_b2000005_c0_s0_use_e0_exclude_c0_s0 = ($signed(32'd1) < $signed({{24{arch_r4768[7]}}, arch_r4768}));
assign direct_out_b2000006_c0_s0_use_e0_exclude_c0_s0 = {{4{1'b0}}, arch_r4256};
assign direct_out_b2000008_c0_s0_use_e0_exclude_c0_s0 = {{4{1'b0}}, arch_r4256};
assign direct_out_b2000010_c0_s0_use_e0_exclude_c0_s0 = ($signed(32'd5) < $signed({{24{arch_r4768[7]}}, arch_r4768}));
assign direct_out_b2000011_c0_s0_use_e0_exclude_c0_s0 = {{4{1'b0}}, arch_r4256};
assign direct_out_b2000013_c0_s0_use_e0_exclude_c0_s0 = {{4{1'b0}}, arch_r4256};
assign direct_out_b2000015_c0_s0_use_e0_exclude_c0_s0 = ($signed(32'd11) < $signed({{24{arch_r4768[7]}}, arch_r4768}));
assign direct_out_b2000016_c0_s0_use_e0_exclude_c0_s0 = ($signed(32'd9) < $signed({{24{arch_r4768[7]}}, arch_r4768}));
assign direct_out_b2000017_c0_s0_use_e0_exclude_c0_s0 = {{4{1'b0}}, arch_r4256};
assign direct_out_b2000019_c0_s0_use_e0_exclude_c0_s0 = {{4{1'b0}}, arch_r4256};
assign direct_out_b2000021_c0_s0_use_e0_exclude_c0_s0 = ($signed(32'd13) < $signed({{24{arch_r4768[7]}}, arch_r4768}));
wire [7:0] direct_out_b2000021_c0_s1_use_e0_exclude_c0_s1 = {{4{1'b0}}, arch_r4256};
assign direct_out_b2000022_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r5921}) == $unsigned(32'd12));
assign direct_out_b2000024_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r5921}) == $unsigned(32'd14));
assign direct_out_b2000026_c0_s1_use_e0_exclude_c0_s1 = arch_r4190;
assign blk2000027_c0_branch_use_e0 = arch_r4255;
wire [31:0] direct_out_b2000028_c0_s0_use_e0_exclude_c0_s0 = (arch_r4251 + 32'd1);
wire [5:0] direct_out_b2000028_c0_s1_use_e0_exclude_c0_s1 = ({{5{1'b0}}, arch_r4254} << 5);
wire direct_out_b2000028_c0_s2_use_e0_exclude_c0_s2 = (!(|arch_r4251));
wire [31:0] direct_out_b2000028_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b2000028_c0_s2_use_e0_exclude_c0_s2 ? arch_r4115 : 32'd0);
wire direct_out_b2000028_c0_s4_use_e0_exclude_c0_s4 = ($unsigned(arch_r4251) == $unsigned(32'd1));
wire [31:0] direct_out_b2000028_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000028_c0_s4_use_e0_exclude_c0_s4 ? arch_r4116 : direct_out_b2000028_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b2000028_c0_s6_use_e0_exclude_c0_s6 = ($unsigned(arch_r4251) == $unsigned(32'd2));
wire [31:0] direct_out_b2000028_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000028_c0_s6_use_e0_exclude_c0_s6 ? arch_r4117 : direct_out_b2000028_c0_s5_use_e0_exclude_c0_s5);
wire [31:0] direct_out_b2000028_c0_s8_use_e0_exclude_c0_s8 = (arch_r4251 + {{26{1'b0}}, direct_out_b2000028_c0_s1_use_e0_exclude_c0_s1});
wire direct_out_b2000028_c0_s9_use_e0_exclude_c0_s9 = ($unsigned(arch_r4251) == $unsigned(32'd3));
wire [31:0] direct_out_b2000028_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b2000028_c0_s9_use_e0_exclude_c0_s9 ? arch_r4118 : direct_out_b2000028_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b2000028_c0_s11_use_e0_exclude_c0_s11 = ($unsigned(arch_r4251) == $unsigned(32'd4));
wire [31:0] direct_out_b2000028_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b2000028_c0_s11_use_e0_exclude_c0_s11 ? arch_r4119 : direct_out_b2000028_c0_s10_use_e0_exclude_c0_s10);
wire direct_out_b2000028_c0_s13_use_e0_exclude_c0_s13 = ($unsigned(arch_r4251) == $unsigned(32'd5));
wire [31:0] direct_out_b2000028_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b2000028_c0_s13_use_e0_exclude_c0_s13 ? arch_r4120 : direct_out_b2000028_c0_s12_use_e0_exclude_c0_s12);
assign direct_out_b2000028_c0_s15_use_e0_exclude_c0_s15 = ($unsigned(direct_out_b2000028_c0_s0_use_e0_exclude_c0_s0) < $unsigned({{29{1'b0}}, arch_r4252}));
wire direct_out_b2000028_c0_s16_use_e0_exclude_c0_s16 = ($unsigned(arch_r4251) == $unsigned(32'd6));
wire [31:0] direct_out_b2000028_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b2000028_c0_s16_use_e0_exclude_c0_s16 ? arch_r4121 : direct_out_b2000028_c0_s14_use_e0_exclude_c0_s14);
assign direct_out_b2000028_c0_s18_use_e0_exclude_c0_s18 = ({{5{1'b0}}, arch_r4253} + direct_out_b2000028_c0_s8_use_e0_exclude_c0_s8);
assign blk2000031_c1_branch_use_e1 = (!stream_capture_b31_c1_p0_present);
assign blk2000032_c0_branch_use_e0 = (!(|arch_r4250));
assign blk2000033_c0_branch_use_e0 = ($unsigned(32'd7) < $unsigned({{28{1'b0}}, arch_r4249}));
assign blk2000034_c0_branch_use_e0 = ($unsigned({{23{1'b0}}, arch_r4247}) < $unsigned(32'd256));
assign direct_out_b2000035_c0_s0_use_e0_exclude_c0_s0 = (arch_r4238 + 8'd1);
wire direct_out_b2000035_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{24{1'b0}}, arch_r4238}) == $unsigned(32'd4));
wire direct_out_b2000035_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{24{1'b0}}, arch_r4238}) == $unsigned(32'd2));
wire direct_out_b2000035_c0_s4_use_e0_exclude_c0_s4 = (!(|{{24{1'b0}}, arch_r4238}));
wire direct_out_b2000035_c0_s5_use_e0_exclude_c0_s5 = ($unsigned({{24{1'b0}}, arch_r4238}) == $unsigned(32'd1));
wire direct_out_b2000035_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{24{1'b0}}, arch_r4238}) == $unsigned(32'd3));
wire direct_out_b2000035_c0_s7_use_e0_exclude_c0_s7 = ($unsigned({{24{1'b0}}, arch_r4238}) == $unsigned(32'd5));
wire [7:0] direct_out_b2000035_c0_s10_use_e0_exclude_c0_s10 = (arch_r4238 + 8'd4);
wire [31:0] direct_out_b2000035_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000035_c0_s2_use_e0_exclude_c0_s2 ? bank_7_p1_rdata : arch_r4105);
wire [31:0] direct_out_b2000035_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b2000035_c0_s3_use_e0_exclude_c0_s3 ? bank_7_p1_rdata : arch_r4103);
wire [31:0] direct_out_b2000035_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b2000035_c0_s4_use_e0_exclude_c0_s4 ? bank_7_p1_rdata : arch_r4101);
wire [31:0] direct_out_b2000035_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b2000035_c0_s5_use_e0_exclude_c0_s5 ? bank_7_p1_rdata : arch_r4102);
wire [31:0] direct_out_b2000035_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b2000035_c0_s6_use_e0_exclude_c0_s6 ? bank_7_p1_rdata : arch_r4104);
wire [31:0] direct_out_b2000035_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b2000035_c0_s7_use_e0_exclude_c0_s7 ? bank_7_p1_rdata : arch_r4106);
wire direct_out_b2000036_c0_s0_use_e0_exclude_c0_s0 = ($unsigned(arch_r4242) < $unsigned(32'd1000000000));
assign direct_out_b2000036_c0_s1_use_e0_exclude_c0_s1 = (arch_r4244 & direct_out_b2000036_c0_s0_use_e0_exclude_c0_s0);
assign direct_out_b2000038_c0_s0_use_e0_exclude_c0_s0 = (arch_r4104 >> 24);
assign direct_out_b2000038_c0_s2_use_e0_exclude_c0_s2 = arch_r4102[15:0];
assign direct_out_b2000038_c0_s5_use_e0_exclude_c0_s5 = (arch_r4103 >> 16);
assign direct_out_b2000038_c0_s9_use_e0_exclude_c0_s9 = (arch_r4101 & 32'd4293984256);
assign direct_out_b2000038_c0_s11_use_e0_exclude_c0_s11 = (arch_r4103[15:0] & 16'd65280);
assign direct_out_b2000038_c0_s12_use_e0_exclude_c0_s12 = ($unsigned(arch_r4104) < $unsigned(32'd33554432));
assign direct_out_b2000038_c0_s14_use_e0_exclude_c0_s14 = (!($unsigned({{16{1'b0}}, arch_r4245}) < $unsigned({{15{1'b0}}, direct_out_b2000038_c0_s6_use_e0_exclude_c0_s6})));
assign direct_out_b2000038_c0_s26_use_e0_exclude_c0_s26 = (arch_r4105 >> 16);
assign direct_out_b2000038_c0_s29_use_e0_exclude_c0_s29 = (arch_r4102 >> 8);
assign direct_out_b2000038_c0_s31_use_e0_exclude_c0_s31 = (arch_r4102 >> 24);
assign direct_out_b2000038_c0_s49_use_e0_exclude_c0_s49 = ($unsigned({{16{1'b0}}, arch_r4181}) == $unsigned({{16{1'b0}}, direct_out_b2000038_c0_s32_use_e0_exclude_c0_s32}));
assign direct_out_b2000038_c0_s50_use_e0_exclude_c0_s50 = (direct_out_b2000038_c0_s41_use_e0_exclude_c0_s41 & arch_r4177);
assign direct_out_b2000038_c0_s56_use_e0_exclude_c0_s56 = ($unsigned({{16{1'b0}}, arch_r4173}) == $unsigned({{16{1'b0}}, direct_out_b2000038_c0_s32_use_e0_exclude_c0_s32}));
assign direct_out_b2000038_c0_s57_use_e0_exclude_c0_s57 = (direct_out_b2000038_c0_s41_use_e0_exclude_c0_s41 & arch_r4169);
wire [2:0] direct_out_b2000038_c0_s59_use_e0_exclude_c0_s59 = (direct_out_b2000038_c0_s51_use_e0_exclude_c0_s51 ? arch_r4178 : 3'd0);
wire [2:0] direct_out_b2000038_c0_s62_use_e0_exclude_c0_s62 = (direct_out_b2000038_c0_s58_use_e0_exclude_c0_s58 ? arch_r4170 : direct_out_b2000038_c0_s59_use_e0_exclude_c0_s59);
assign direct_out_b2000038_c0_s65_use_e0_exclude_c0_s65 = ($unsigned({{16{1'b0}}, arch_r4165}) == $unsigned({{16{1'b0}}, direct_out_b2000038_c0_s32_use_e0_exclude_c0_s32}));
assign direct_out_b2000038_c0_s66_use_e0_exclude_c0_s66 = (direct_out_b2000038_c0_s54_use_e0_exclude_c0_s54 & arch_r4161);
assign direct_out_b2000038_c0_s68_use_e0_exclude_c0_s68 = (direct_out_b2000038_c0_s7_use_e0_exclude_c0_s7 ? {{1{(($signed(direct_out_b2000038_c0_s64_use_e0_exclude_c0_s64) < 3'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000038_c0_s64_use_e0_exclude_c0_s64} : arch_r4271);
wire [2:0] direct_out_b2000038_c0_s69_use_e0_exclude_c0_s69 = (direct_out_b2000038_c0_s67_use_e0_exclude_c0_s67 ? arch_r4162 : direct_out_b2000038_c0_s62_use_e0_exclude_c0_s62);
assign direct_out_b2000038_c0_s70_use_e0_exclude_c0_s70 = ($unsigned({{16{1'b0}}, arch_r4157}) == $unsigned({{16{1'b0}}, direct_out_b2000038_c0_s32_use_e0_exclude_c0_s32}));
assign direct_out_b2000038_c0_s71_use_e0_exclude_c0_s71 = (direct_out_b2000038_c0_s63_use_e0_exclude_c0_s63 & arch_r4153);
wire [3:0] direct_out_b2000038_c0_s73_use_e0_exclude_c0_s73 = (direct_out_b2000038_c0_s51_use_e0_exclude_c0_s51 ? arch_r4179 : 4'd0);
wire [3:0] direct_out_b2000038_c0_s74_use_e0_exclude_c0_s74 = (direct_out_b2000038_c0_s51_use_e0_exclude_c0_s51 ? arch_r4180 : 4'd0);
wire [3:0] direct_out_b2000038_c0_s76_use_e0_exclude_c0_s76 = (direct_out_b2000038_c0_s58_use_e0_exclude_c0_s58 ? arch_r4171 : direct_out_b2000038_c0_s73_use_e0_exclude_c0_s73);
wire [3:0] direct_out_b2000038_c0_s77_use_e0_exclude_c0_s77 = (direct_out_b2000038_c0_s58_use_e0_exclude_c0_s58 ? arch_r4172 : direct_out_b2000038_c0_s74_use_e0_exclude_c0_s74);
assign direct_out_b2000038_c0_s79_use_e0_exclude_c0_s79 = (direct_out_b2000038_c0_s72_use_e0_exclude_c0_s72 ? arch_r4154 : direct_out_b2000038_c0_s69_use_e0_exclude_c0_s69);
wire direct_out_b2000038_c0_s80_use_e0_exclude_c0_s80 = ($unsigned({{16{1'b0}}, arch_r4149}) == $unsigned({{16{1'b0}}, direct_out_b2000038_c0_s32_use_e0_exclude_c0_s32}));
wire [3:0] direct_out_b2000038_c0_s81_use_e0_exclude_c0_s81 = (direct_out_b2000038_c0_s67_use_e0_exclude_c0_s67 ? arch_r4163 : direct_out_b2000038_c0_s76_use_e0_exclude_c0_s76);
wire [3:0] direct_out_b2000038_c0_s82_use_e0_exclude_c0_s82 = (direct_out_b2000038_c0_s67_use_e0_exclude_c0_s67 ? arch_r4164 : direct_out_b2000038_c0_s77_use_e0_exclude_c0_s77);
assign direct_out_b2000038_c0_s84_use_e0_exclude_c0_s84 = (arch_r4145 & direct_out_b2000038_c0_s80_use_e0_exclude_c0_s80);
wire [2:0] direct_out_b2000038_c0_s85_use_e0_exclude_c0_s85 = (direct_out_b2000038_c0_s84_use_e0_exclude_c0_s84 ? arch_r4146 : direct_out_b2000038_c0_s79_use_e0_exclude_c0_s79);
wire direct_out_b2000038_c0_s86_use_e0_exclude_c0_s86 = ($unsigned({{16{1'b0}}, arch_r4141}) == $unsigned({{16{1'b0}}, direct_out_b2000038_c0_s32_use_e0_exclude_c0_s32}));
assign direct_out_b2000038_c0_s87_use_e0_exclude_c0_s87 = (direct_out_b2000038_c0_s72_use_e0_exclude_c0_s72 ? arch_r4155 : direct_out_b2000038_c0_s81_use_e0_exclude_c0_s81);
assign direct_out_b2000038_c0_s88_use_e0_exclude_c0_s88 = (direct_out_b2000038_c0_s72_use_e0_exclude_c0_s72 ? arch_r4156 : direct_out_b2000038_c0_s82_use_e0_exclude_c0_s82);
assign direct_out_b2000038_c0_s90_use_e0_exclude_c0_s90 = (!arch_r4176);
wire direct_out_b2000038_c0_s92_use_e0_exclude_c0_s92 = (direct_out_b2000038_c0_s51_use_e0_exclude_c0_s51 & arch_r4175);
wire direct_out_b2000038_c0_s93_use_e0_exclude_c0_s93 = (direct_out_b2000038_c0_s58_use_e0_exclude_c0_s58 ? arch_r4167 : direct_out_b2000038_c0_s92_use_e0_exclude_c0_s92);
wire direct_out_b2000038_c0_s94_use_e0_exclude_c0_s94 = (direct_out_b2000038_c0_s67_use_e0_exclude_c0_s67 ? arch_r4159 : direct_out_b2000038_c0_s93_use_e0_exclude_c0_s93);
wire [3:0] direct_out_b2000038_c0_s95_use_e0_exclude_c0_s95 = (direct_out_b2000038_c0_s84_use_e0_exclude_c0_s84 ? arch_r4147 : direct_out_b2000038_c0_s87_use_e0_exclude_c0_s87);
wire [3:0] direct_out_b2000038_c0_s96_use_e0_exclude_c0_s96 = (direct_out_b2000038_c0_s84_use_e0_exclude_c0_s84 ? arch_r4148 : direct_out_b2000038_c0_s88_use_e0_exclude_c0_s88);
assign direct_out_b2000038_c0_s98_use_e0_exclude_c0_s98 = (!arch_r4168);
assign direct_out_b2000038_c0_s100_use_e0_exclude_c0_s100 = (arch_r4137 & direct_out_b2000038_c0_s86_use_e0_exclude_c0_s86);
assign direct_out_b2000038_c0_s101_use_e0_exclude_c0_s101 = (direct_out_b2000038_c0_s72_use_e0_exclude_c0_s72 ? arch_r4151 : direct_out_b2000038_c0_s94_use_e0_exclude_c0_s94);
assign direct_out_b2000038_c0_s102_use_e0_exclude_c0_s102 = (direct_out_b2000038_c0_s100_use_e0_exclude_c0_s100 ? arch_r4138 : direct_out_b2000038_c0_s85_use_e0_exclude_c0_s85);
assign direct_out_b2000038_c0_s103_use_e0_exclude_c0_s103 = (!arch_r4160);
wire direct_out_b2000038_c0_s105_use_e0_exclude_c0_s105 = (direct_out_b2000038_c0_s84_use_e0_exclude_c0_s84 ? arch_r4143 : direct_out_b2000038_c0_s101_use_e0_exclude_c0_s101);
assign direct_out_b2000038_c0_s106_use_e0_exclude_c0_s106 = (direct_out_b2000038_c0_s100_use_e0_exclude_c0_s100 ? arch_r4139 : direct_out_b2000038_c0_s95_use_e0_exclude_c0_s95);
assign direct_out_b2000038_c0_s107_use_e0_exclude_c0_s107 = (direct_out_b2000038_c0_s100_use_e0_exclude_c0_s100 ? arch_r4140 : direct_out_b2000038_c0_s96_use_e0_exclude_c0_s96);
assign direct_out_b2000038_c0_s109_use_e0_exclude_c0_s109 = (!arch_r4152);
assign direct_out_b2000038_c0_s111_use_e0_exclude_c0_s111 = (direct_out_b2000038_c0_s100_use_e0_exclude_c0_s100 ? arch_r4135 : direct_out_b2000038_c0_s105_use_e0_exclude_c0_s105);
assign direct_out_b2000038_c0_s118_use_e0_exclude_c0_s118 = (arch_r4106 >> 8);
assign direct_out_b2000038_c0_s121_use_e0_exclude_c0_s121 = (!arch_r4144);
assign direct_out_b2000038_c0_s123_use_e0_exclude_c0_s123 = (!arch_r4136);
assign direct_out_b2000038_c0_s127_use_e0_exclude_c0_s127 = arch_r4105[15:0];
assign direct_out_b2000038_c0_s130_use_e0_exclude_c0_s130 = arch_r4106[7:0];
wire [3:0] direct_out_b2000038_c0_s134_use_e0_exclude_c0_s134 = (direct_out_b2000038_c0_s126_use_e0_exclude_c0_s126 ? arch_r4271 : direct_out_b2000038_c0_s68_use_e0_exclude_c0_s68);
assign direct_out_b2000038_c0_s135_use_e0_exclude_c0_s135 = arch_r4105[7:0];
assign direct_out_b2000038_c0_s137_use_e0_exclude_c0_s137 = (arch_r4105 >> 20);
wire [7:0] direct_out_b2000038_c0_s141_use_e0_exclude_c0_s141 = arch_r4103[7:0];
wire [7:0] direct_out_b2000038_c0_s142_use_e0_exclude_c0_s142 = (arch_r4103 >> 24);
assign direct_out_b2000038_c0_s143_use_e0_exclude_c0_s143 = (arch_r4104 >> 4);
assign direct_out_b2000038_c0_s145_use_e0_exclude_c0_s145 = ({{2{arch_r4104[29]}}, arch_r4104[29:0]} << 2);
assign direct_out_b2000038_c0_s147_use_e0_exclude_c0_s147 = (arch_r4104 >> 14);
assign direct_out_b2000038_c0_s150_use_e0_exclude_c0_s150 = (arch_r4104 >> 8);
assign direct_out_b2000038_c0_s152_use_e0_exclude_c0_s152 = (arch_r4104 >> 16);
assign direct_out_b2000039_c0_s0_use_e0_exclude_c0_s0 = ({{4{1'b0}}, arch_r4231} << 4);
assign direct_out_b2000039_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, arch_r4231} << 1);
assign direct_out_b2000039_c0_s2_use_e0_exclude_c0_s2 = {{1{arch_r4221[3]}}, arch_r4221};
assign direct_out_b2000039_c0_s5_use_e0_exclude_c0_s5 = ({{1{(($signed(direct_out_b2000039_c0_s3_use_e0_exclude_c0_s3) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000039_c0_s3_use_e0_exclude_c0_s3} + {{5{arch_r4230[6]}}, arch_r4230});
wire direct_out_b2000039_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{24{1'b0}}, arch_r4228}) == $unsigned(32'd3));
assign direct_out_b2000039_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b2000039_c0_s6_use_e0_exclude_c0_s6 ? {{1{1'b0}}, fu_c0_int_shift__w16__s16__u5__VLUT29_0_y[14:0]} : arch_r4266);
assign direct_out_b2000039_c0_s10_use_e0_exclude_c0_s10 = {{9{1'b0}}, arch_r4233};
assign direct_out_b2000039_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000039_c0_s6_use_e0_exclude_c0_s6 ? 16'd128 : arch_r4265);
assign direct_out_b2000039_c0_s14_use_e0_exclude_c0_s14 = ($unsigned(fu_c0_int_shift__w32__s32__u5__VLUT72_0_y) < $unsigned({{20{(($signed(direct_out_b2000039_c0_s5_use_e0_exclude_c0_s5) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000039_c0_s5_use_e0_exclude_c0_s5}));
assign direct_out_b2000039_c0_s18_use_e0_exclude_c0_s18 = ({{18{1'b0}}, arch_r4232} << 18);
assign direct_out_b2000039_c0_s19_use_e0_exclude_c0_s19 = ({{14{1'b0}}, arch_r4232} << 14);
wire [31:0] direct_out_b2000039_c0_s22_use_e0_exclude_c0_s22 = (arch_r4235 ? 32'd0 : arch_r4264);
wire [31:0] direct_out_b2000039_c0_s23_use_e0_exclude_c0_s23 = (arch_r4235 ? arch_r4261 : arch_r4259);
wire direct_out_b2000039_c0_s24_use_e0_exclude_c0_s24 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd15));
assign direct_out_b2000039_c0_s25_use_e0_exclude_c0_s25 = (direct_out_b2000039_c0_s24_use_e0_exclude_c0_s24 ? 3'd6 : arch_r4220[2:0]);
wire [31:0] direct_out_b2000039_c0_s26_use_e0_exclude_c0_s26 = (arch_r4235 ? arch_r4260 : arch_r4258);
wire [31:0] direct_out_b2000039_c0_s27_use_e0_exclude_c0_s27 = (direct_out_b2000039_c0_s23_use_e0_exclude_c0_s23 - arch_r4257);
wire direct_out_b2000039_c0_s40_use_e0_exclude_c0_s40 = (|arch_r4257);
assign direct_out_b2000039_c2_s0_use_e2_exclude_c2_s0 = fu_c0_int_mul__w32__s32__s6__VDSP2_0_y[5:0];
wire [29:0] direct_out_b2000039_c2_s2_use_e2_exclude_c2_s2 = ({{15{1'b0}}, fu_c0_int_mul__w24__u17__s8__VDSP1_0_y[14:0]} << 15);
assign direct_out_b2000039_c2_s3_use_e2_exclude_c2_s3 = ({{1{1'b0}}, direct_out_b2000039_c2_s2_use_e2_exclude_c2_s2} + {{8{lreg_b2000039_c0_s21_21[22]}}, lreg_b2000039_c0_s21_21});
assign direct_out_b2000039_c2_s4_use_e2_exclude_c2_s4 = ({{11{1'b0}}, lreg_b2000039_c0_s20_20} + fu_c0_int_mul__w28__u16__s12__VDSP1_0_y);
assign direct_out_b2000039_c2_s6_use_e2_exclude_c2_s6 = ($unsigned({{1{(($signed(direct_out_b2000039_c2_s5_use_e2_exclude_c2_s5) < 31'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000039_c2_s5_use_e2_exclude_c2_s5}) < $unsigned(lreg_b2000039_c0_s22_22));
wire [29:0] direct_out_b2000039_c4_s0_use_e4_exclude_c4_s0 = ({{17{1'b0}}, fu_c0_int_mul__w13__u6__s8__VDSP1_0_y} << 17);
assign direct_out_b2000039_c4_s1_use_e4_exclude_c4_s1 = (direct_out_b2000039_c4_s0_use_e4_exclude_c4_s0 + {{2{1'b0}}, arch_r4239});
assign direct_out_b2000039_c4_s4_use_e4_exclude_c4_s4 = ({{2{1'b0}}, direct_out_b2000039_c4_s1_use_e4_exclude_c4_s1} + lreg_b2000039_c0_s22_22);
wire [31:0] direct_out_b2000039_c4_s6_use_e4_exclude_c4_s6 = (direct_out_b2000039_c4_s5_use_e4_exclude_c4_s5 + lreg_b2000039_c2_s8_8);
assign direct_out_b2000039_c5_s0_use_e5_exclude_c5_s0 = ($signed(lreg_b2000039_c4_s6_6) < $signed(32'd3980394496));
assign direct_out_b2000039_c5_s1_use_e5_exclude_c5_s1 = ($signed(32'd314572800) < $signed(lreg_b2000039_c4_s6_6));
wire [31:0] direct_out_b2000039_c5_s4_use_e5_exclude_c5_s4 = ({{1{(($signed(direct_out_b2000039_c5_s3_use_e5_exclude_c5_s3) < 31'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000039_c5_s3_use_e5_exclude_c5_s3} + lreg_b2000039_c4_s6_6);
assign direct_out_b2000039_c5_s5_use_e5_exclude_c5_s5 = (!($signed(direct_out_b2000039_c5_s4_use_e5_exclude_c5_s4) < $signed(lreg_b2000039_c0_s23_23)));
assign direct_out_b2000039_c5_s7_use_e5_exclude_c5_s7 = (!($signed(lreg_b2000039_c0_s26_26) < $signed(direct_out_b2000039_c5_s4_use_e5_exclude_c5_s4)));
wire direct_out_b2000039_c5_s9_use_e5_exclude_c5_s9 = (!($signed(direct_out_b2000039_c5_s4_use_e5_exclude_c5_s4) < $signed(lreg_b2000039_c0_s27_27)));
assign direct_out_b2000039_c5_s10_use_e5_exclude_c5_s10 = (lreg_b2000039_c0_s40_40 & direct_out_b2000039_c5_s9_use_e5_exclude_c5_s9);
wire [7:0] direct_out_b2000039_c6_s0_use_e6_exclude_c6_s0 = ({{3{1'b0}}, lreg_b2000039_c5_s8_8} + lreg_b2000039_c0_s39_39);
assign blk2000039_c6_branch_use_e6 = ($unsigned({{28{1'b0}}, arch_r4220}) != $unsigned(32'd15));
assign blk2000041_c0_branch_use_e0 = arch_r4210;
assign blk2000042_c0_branch_use_e0 = ($unsigned(arch_r4209) == $unsigned(arch_r4229));
assign direct_out_b2000043_c0_s0_use_e0_exclude_c0_s0 = (!(|{{24{1'b0}}, arch_r4228}));
assign direct_out_b2000043_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000043_c0_s0_use_e0_exclude_c0_s0 | arch_r4235);
assign direct_out_b2000043_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b2000043_c0_s2_use_e0_exclude_c0_s2[0] & arch_r4219);
wire direct_out_b2000043_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000043_c0_s4_use_e0_exclude_c0_s4 | arch_r4215);
assign direct_out_b2000043_c0_s6_use_e0_exclude_c0_s6 = arch_r4150;
assign direct_out_b2000043_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b2000043_c0_s7_use_e0_exclude_c0_s7 ? arch_r4273 : {{2{1'b0}}, direct_out_b2000043_c0_s6_use_e0_exclude_c0_s6});
assign direct_out_b2000043_c0_s9_use_e0_exclude_c0_s9 = arch_r4166;
wire [3:0] direct_out_b2000043_c0_s12_use_e0_exclude_c0_s12 = ({{3{(($signed(direct_out_b2000043_c0_s11_use_e0_exclude_c0_s11) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000043_c0_s11_use_e0_exclude_c0_s11} & arch_r4204);
assign direct_out_b2000043_c0_s19_use_e0_exclude_c0_s19 = {{1{arch_r4221[3]}}, arch_r4221};
assign direct_out_b2000043_c0_s20_use_e0_exclude_c0_s20 = ({{28{1'b0}}, direct_out_b2000043_c0_s12_use_e0_exclude_c0_s12} + arch_r4205);
assign direct_out_b2000043_c0_s23_use_e0_exclude_c0_s23 = arch_r4158;
assign direct_out_b2000043_c0_s26_use_e0_exclude_c0_s26 = arch_r4134[3:0];
assign direct_out_b2000043_c0_s29_use_e0_exclude_c0_s29 = (arch_r4097 | arch_r4096);
assign direct_out_b2000043_c0_s33_use_e0_exclude_c0_s33 = (arch_r4224 & 4'd14);
assign direct_out_b2000043_c0_s34_use_e0_exclude_c0_s34 = ({{1{1'b0}}, arch_r4225} + 5'd28);
assign direct_out_b2000043_c0_s38_use_e0_exclude_c0_s38 = ($unsigned(direct_out_b2000043_c0_s20_use_e0_exclude_c0_s20) == $unsigned({{25{arch_r4230[6]}}, arch_r4230}));
wire direct_out_b2000043_c0_s41_use_e0_exclude_c0_s41 = (direct_out_b2000043_c0_s15_use_e0_exclude_c0_s15 | arch_r4235);
assign direct_out_b2000043_c0_s43_use_e0_exclude_c0_s43 = (!(|{{16{1'b0}}, arch_r4223}));
assign direct_out_b2000043_c0_s45_use_e0_exclude_c0_s45 = (direct_out_b2000043_c0_s41_use_e0_exclude_c0_s41 | arch_r4262);
assign direct_out_b2000043_c0_s49_use_e0_exclude_c0_s49 = ($unsigned({{16{1'b0}}, arch_r4226}) < $unsigned({{17{1'b0}}, fu_c0_int_shift__w16__s16__u5__VLUT29_0_y[14:0]}));
assign direct_out_b2000043_c0_s57_use_e0_exclude_c0_s57 = arch_r4100[0];
assign direct_out_b2000043_c0_s62_use_e0_exclude_c0_s62 = (|{{22{1'b0}}, arch_r4273});
assign direct_out_b2000043_c0_s64_use_e0_exclude_c0_s64 = (!($unsigned({{24{1'b0}}, arch_r4269}) < $unsigned({{22{1'b0}}, direct_out_b2000043_c0_s8_use_e0_exclude_c0_s8})));
wire direct_out_b2000043_c0_s65_use_e0_exclude_c0_s65 = ($unsigned(direct_out_b2000043_c0_s31_use_e0_exclude_c0_s31) < $unsigned({{22{1'b0}}, arch_r4273}));
assign direct_out_b2000043_c0_s71_use_e0_exclude_c0_s71 = (!arch_r4219);
wire direct_out_b2000043_c0_s73_use_e0_exclude_c0_s73 = ($unsigned({{24{1'b0}}, arch_r4228}) == $unsigned(32'd3));
wire direct_out_b2000043_c0_s74_use_e0_exclude_c0_s74 = (arch_r4219 & direct_out_b2000043_c0_s73_use_e0_exclude_c0_s73);
wire [3:0] direct_out_b2000043_c0_s75_use_e0_exclude_c0_s75 = arch_r4227[3:0];
wire [7:0] direct_out_b2000043_c0_s76_use_e0_exclude_c0_s76 = (arch_r4227 & 8'd240);
wire [3:0] direct_out_b2000043_c0_s77_use_e0_exclude_c0_s77 = ({{1{1'b0}}, arch_r4227} >> 4);
wire direct_out_b2000043_c1_s0_use_e1_exclude_c1_s0 = (lreg_b2000043_c0_s60_60 & lreg_b2000043_c0_s65_65);
wire direct_out_b2000043_c1_s1_use_e1_exclude_c1_s1 = (lreg_b2000043_c0_s69_69 & direct_out_b2000043_c1_s0_use_e1_exclude_c1_s0);
wire direct_out_b2000043_c1_s2_use_e1_exclude_c1_s2 = (lreg_b2000043_c0_s72_72 ? lreg_b2000043_c0_s60_60 : direct_out_b2000043_c1_s1_use_e1_exclude_c1_s1);
wire direct_out_b2000043_c1_s3_use_e1_exclude_c1_s3 = (lreg_b2000043_c0_s74_74 ? lreg_b2000043_c0_s70_70 : direct_out_b2000043_c1_s2_use_e1_exclude_c1_s2);
assign blk2000043_c1_branch_use_e1 = arch_r5251;
assign blk2000044_c0_branch_use_e0 = arch_r4203;
assign blk2000045_c0_branch_use_e0 = arch_r4200;
assign blk2000046_c0_branch_use_e0 = ($unsigned(arch_r4209) == $unsigned(arch_r4229));
assign blk2000050_c0_branch_use_e0 = ($unsigned(arch_r5805) == $unsigned(32'd65535));
assign direct_out_b2000053_c0_s0_use_e0_exclude_c0_s0 = arch_r5806;
wire [15:0] direct_out_b2000053_c0_s1_use_e0_exclude_c0_s1 = arch_r5798[15:0];
wire [15:0] direct_out_b2000053_c0_s2_use_e0_exclude_c0_s2 = arch_r4327[15:0];
wire [7:0] direct_out_b2000053_c0_s3_use_e0_exclude_c0_s3 = (arch_r5806 ? 8'd134 : arch_r4190);
assign direct_out_b2000053_c0_s4_use_e0_exclude_c0_s4 = (arch_r5806 ? 3'd0 : 3'd4);
assign direct_out_b2000053_c0_s8_use_e0_exclude_c0_s8 = (arch_r4327 >> 16);
assign direct_out_b2000053_c0_s10_use_e0_exclude_c0_s10 = (arch_r5799 >> 16);
assign direct_out_b2000053_c0_s11_use_e0_exclude_c0_s11 = ({{16{arch_r5800[15]}}, arch_r5800[15:0]} << 16);
assign direct_out_b2000053_c0_s13_use_e0_exclude_c0_s13 = (arch_r5798 >> 16);
assign direct_out_b2000053_c0_s14_use_e0_exclude_c0_s14 = ({{16{arch_r5799[15]}}, arch_r5799[15:0]} << 16);
assign blk2000054_r0_c0_commit = (blk2000054_r0_c0_active & stream_capture_b54_c0_p1_ready_r0);
wire blk2000054_r0_step = (blk2000054_r0_live & ((!blk2000054_r0_c0_active) | stream_capture_b54_c0_p1_ready_r0));
assign direct_out_b2000054_c1_s0_use_e1_exclude_c1_s0 = arch_r5825[1:0];
assign direct_out_b2000054_c1_s1_use_e1_exclude_c1_s1 = (arch_r4347 >> 11);
assign direct_out_b2000054_c1_s3_use_e1_exclude_c1_s3 = arch_r4347[3:0];
assign direct_out_b2000054_c1_s5_use_e1_exclude_c1_s5 = arch_r5825[3:0];
wire [15:0] direct_out_b2000054_c1_s19_use_e1_exclude_c1_s19 = (arch_r5826 >> 16);
wire [15:0] direct_out_b2000054_c1_s20_use_e1_exclude_c1_s20 = arch_r5827[15:0];
wire [15:0] direct_out_b2000054_c1_s21_use_e1_exclude_c1_s21 = (arch_r5827 >> 16);
assign direct_out_b2000054_c1_s22_use_e1_exclude_c1_s22 = (arch_r5825 >> 4);
assign direct_out_b2000054_c1_s24_use_e1_exclude_c1_s24 = (direct_out_b2000054_c1_s23_use_e1_exclude_c1_s23 & arch_r4122);
assign direct_out_b2000054_c1_s25_use_e1_exclude_c1_s25 = (direct_out_b2000054_c1_s23_use_e1_exclude_c1_s23 & arch_r4123);
assign direct_out_b2000054_c1_s26_use_e1_exclude_c1_s26 = (direct_out_b2000054_c1_s23_use_e1_exclude_c1_s23 & arch_r4124);
assign direct_out_b2000054_c1_s27_use_e1_exclude_c1_s27 = (direct_out_b2000054_c1_s23_use_e1_exclude_c1_s23 & arch_r4125);
assign direct_out_b2000054_c1_s28_use_e1_exclude_c1_s28 = (direct_out_b2000054_c1_s23_use_e1_exclude_c1_s23 & arch_r4126);
assign direct_out_b2000054_c1_s29_use_e1_exclude_c1_s29 = (direct_out_b2000054_c1_s23_use_e1_exclude_c1_s23 & arch_r4127);
wire [9:0] direct_out_b2000054_c1_s30_use_e1_exclude_c1_s30 = arch_r5825[9:0];
assign direct_out_b2000054_c1_s31_use_e1_exclude_c1_s31 = (arch_r5825 >> 10);
assign direct_out_b2000054_c1_s33_use_e1_exclude_c1_s33 = (arch_r5825 >> 14);
assign direct_out_b2000054_c1_s35_use_e1_exclude_c1_s35 = (arch_r5825 >> 17);
assign direct_out_b2000054_c1_s37_use_e1_exclude_c1_s37 = (arch_r5825 >> 21);
assign direct_out_b2000054_c1_s39_use_e1_exclude_c1_s39 = (arch_r5825 >> 20);
assign direct_out_b2000054_c1_s40_use_e1_exclude_c1_s40 = (arch_r5825 >> 24);
wire [26:0] direct_out_b2000054_c1_s41_use_e1_exclude_c1_s41 = (arch_r4347 >> 5);
assign direct_out_b2000054_c1_s43_use_e1_exclude_c1_s43 = (arch_r4347 >> 4);
assign direct_out_b2000054_c1_s45_use_e1_exclude_c1_s45 = (arch_r5825 >> 29);
assign direct_out_b2000054_c1_s46_use_e1_exclude_c1_s46 = (arch_r5825 >> 28);
assign direct_out_b2000054_c1_s47_use_e1_exclude_c1_s47 = (direct_out_b2000054_c1_s13_use_e1_exclude_c1_s13 & arch_r4122);
assign direct_out_b2000054_c1_s48_use_e1_exclude_c1_s48 = (direct_out_b2000054_c1_s14_use_e1_exclude_c1_s14 & arch_r4123);
assign direct_out_b2000054_c1_s49_use_e1_exclude_c1_s49 = (direct_out_b2000054_c1_s15_use_e1_exclude_c1_s15 & arch_r4124);
assign direct_out_b2000054_c1_s50_use_e1_exclude_c1_s50 = (direct_out_b2000054_c1_s16_use_e1_exclude_c1_s16 & arch_r4125);
assign direct_out_b2000054_c1_s51_use_e1_exclude_c1_s51 = (direct_out_b2000054_c1_s17_use_e1_exclude_c1_s17 & arch_r4126);
assign direct_out_b2000054_c1_s52_use_e1_exclude_c1_s52 = (direct_out_b2000054_c1_s18_use_e1_exclude_c1_s18 & arch_r4127);
assign direct_out_b2000054_c1_s54_use_e1_exclude_c1_s54 = (direct_out_b2000054_c1_s53_use_e1_exclude_c1_s53 & arch_r4122);
assign direct_out_b2000054_c1_s55_use_e1_exclude_c1_s55 = (direct_out_b2000054_c1_s53_use_e1_exclude_c1_s53 & arch_r4123);
assign direct_out_b2000054_c1_s56_use_e1_exclude_c1_s56 = (direct_out_b2000054_c1_s53_use_e1_exclude_c1_s53 & arch_r4124);
assign direct_out_b2000054_c1_s57_use_e1_exclude_c1_s57 = (direct_out_b2000054_c1_s53_use_e1_exclude_c1_s53 & arch_r4125);
assign direct_out_b2000054_c1_s58_use_e1_exclude_c1_s58 = (direct_out_b2000054_c1_s53_use_e1_exclude_c1_s53 & arch_r4126);
assign direct_out_b2000054_c1_s59_use_e1_exclude_c1_s59 = (direct_out_b2000054_c1_s53_use_e1_exclude_c1_s53 & arch_r4127);
wire [31:0] direct_out_b2000054_c1_s61_use_e1_exclude_c1_s61 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? arch_r5825 : arch_r4115);
wire [31:0] direct_out_b2000054_c1_s62_use_e1_exclude_c1_s62 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? arch_r5826 : arch_r4116);
wire [31:0] direct_out_b2000054_c1_s63_use_e1_exclude_c1_s63 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? arch_r5827 : arch_r4117);
wire [31:0] direct_out_b2000054_c1_s64_use_e1_exclude_c1_s64 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? arch_r5828 : arch_r4118);
wire [31:0] direct_out_b2000054_c1_s65_use_e1_exclude_c1_s65 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? arch_r5829 : arch_r4119);
wire [31:0] direct_out_b2000054_c1_s66_use_e1_exclude_c1_s66 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? arch_r5830 : arch_r4120);
wire [31:0] direct_out_b2000054_c1_s67_use_e1_exclude_c1_s67 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? arch_r5831 : arch_r4121);
wire direct_out_b2000054_c1_s84_use_e1_exclude_c1_s84 = (direct_out_b2000054_c1_s83_use_e1_exclude_c1_s83 ? direct_out_b2000054_c1_s82_use_e1_exclude_c1_s82 : arch_r4135);
wire direct_out_b2000054_c1_s86_use_e1_exclude_c1_s86 = (direct_out_b2000054_c1_s83_use_e1_exclude_c1_s83 ? direct_out_b2000054_c1_s85_use_e1_exclude_c1_s85 : arch_r4136);
wire direct_out_b2000054_c1_s87_use_e1_exclude_c1_s87 = (direct_out_b2000054_c1_s83_use_e1_exclude_c1_s83 | arch_r4137);
wire [2:0] direct_out_b2000054_c1_s88_use_e1_exclude_c1_s88 = arch_r5829[2:0];
wire [2:0] direct_out_b2000054_c1_s89_use_e1_exclude_c1_s89 = (direct_out_b2000054_c1_s83_use_e1_exclude_c1_s83 ? direct_out_b2000054_c1_s88_use_e1_exclude_c1_s88 : arch_r4138);
wire [3:0] direct_out_b2000054_c1_s91_use_e1_exclude_c1_s91 = (direct_out_b2000054_c1_s83_use_e1_exclude_c1_s83 ? direct_out_b2000054_c1_s90_use_e1_exclude_c1_s90 : arch_r4139);
wire [3:0] direct_out_b2000054_c1_s93_use_e1_exclude_c1_s93 = (direct_out_b2000054_c1_s83_use_e1_exclude_c1_s83 ? direct_out_b2000054_c1_s92_use_e1_exclude_c1_s92 : arch_r4140);
wire [15:0] direct_out_b2000054_c1_s95_use_e1_exclude_c1_s95 = (direct_out_b2000054_c1_s83_use_e1_exclude_c1_s83 ? direct_out_b2000054_c1_s94_use_e1_exclude_c1_s94 : arch_r4141);
wire direct_out_b2000054_c1_s97_use_e1_exclude_c1_s97 = (direct_out_b2000054_c1_s96_use_e1_exclude_c1_s96 ? direct_out_b2000054_c1_s82_use_e1_exclude_c1_s82 : arch_r4143);
wire direct_out_b2000054_c1_s98_use_e1_exclude_c1_s98 = (direct_out_b2000054_c1_s96_use_e1_exclude_c1_s96 ? direct_out_b2000054_c1_s85_use_e1_exclude_c1_s85 : arch_r4144);
wire direct_out_b2000054_c1_s99_use_e1_exclude_c1_s99 = (direct_out_b2000054_c1_s96_use_e1_exclude_c1_s96 | arch_r4145);
wire [2:0] direct_out_b2000054_c1_s100_use_e1_exclude_c1_s100 = (direct_out_b2000054_c1_s96_use_e1_exclude_c1_s96 ? direct_out_b2000054_c1_s88_use_e1_exclude_c1_s88 : arch_r4146);
wire [3:0] direct_out_b2000054_c1_s101_use_e1_exclude_c1_s101 = (direct_out_b2000054_c1_s96_use_e1_exclude_c1_s96 ? direct_out_b2000054_c1_s90_use_e1_exclude_c1_s90 : arch_r4147);
wire [3:0] direct_out_b2000054_c1_s102_use_e1_exclude_c1_s102 = (direct_out_b2000054_c1_s96_use_e1_exclude_c1_s96 ? direct_out_b2000054_c1_s92_use_e1_exclude_c1_s92 : arch_r4148);
wire [15:0] direct_out_b2000054_c1_s103_use_e1_exclude_c1_s103 = (direct_out_b2000054_c1_s96_use_e1_exclude_c1_s96 ? direct_out_b2000054_c1_s94_use_e1_exclude_c1_s94 : arch_r4149);
wire direct_out_b2000054_c1_s105_use_e1_exclude_c1_s105 = (direct_out_b2000054_c1_s104_use_e1_exclude_c1_s104 ? direct_out_b2000054_c1_s82_use_e1_exclude_c1_s82 : arch_r4151);
wire direct_out_b2000054_c1_s106_use_e1_exclude_c1_s106 = (direct_out_b2000054_c1_s104_use_e1_exclude_c1_s104 ? direct_out_b2000054_c1_s85_use_e1_exclude_c1_s85 : arch_r4152);
wire direct_out_b2000054_c1_s107_use_e1_exclude_c1_s107 = (direct_out_b2000054_c1_s104_use_e1_exclude_c1_s104 | arch_r4153);
wire [2:0] direct_out_b2000054_c1_s108_use_e1_exclude_c1_s108 = (direct_out_b2000054_c1_s104_use_e1_exclude_c1_s104 ? direct_out_b2000054_c1_s88_use_e1_exclude_c1_s88 : arch_r4154);
wire [3:0] direct_out_b2000054_c1_s109_use_e1_exclude_c1_s109 = (direct_out_b2000054_c1_s104_use_e1_exclude_c1_s104 ? direct_out_b2000054_c1_s90_use_e1_exclude_c1_s90 : arch_r4155);
wire [3:0] direct_out_b2000054_c1_s110_use_e1_exclude_c1_s110 = (direct_out_b2000054_c1_s104_use_e1_exclude_c1_s104 ? direct_out_b2000054_c1_s92_use_e1_exclude_c1_s92 : arch_r4156);
wire [15:0] direct_out_b2000054_c1_s111_use_e1_exclude_c1_s111 = (direct_out_b2000054_c1_s104_use_e1_exclude_c1_s104 ? direct_out_b2000054_c1_s94_use_e1_exclude_c1_s94 : arch_r4157);
wire direct_out_b2000054_c1_s113_use_e1_exclude_c1_s113 = (direct_out_b2000054_c1_s112_use_e1_exclude_c1_s112 ? direct_out_b2000054_c1_s82_use_e1_exclude_c1_s82 : arch_r4159);
wire direct_out_b2000054_c1_s114_use_e1_exclude_c1_s114 = (direct_out_b2000054_c1_s112_use_e1_exclude_c1_s112 ? direct_out_b2000054_c1_s85_use_e1_exclude_c1_s85 : arch_r4160);
wire direct_out_b2000054_c1_s115_use_e1_exclude_c1_s115 = (direct_out_b2000054_c1_s112_use_e1_exclude_c1_s112 | arch_r4161);
wire [2:0] direct_out_b2000054_c1_s116_use_e1_exclude_c1_s116 = (direct_out_b2000054_c1_s112_use_e1_exclude_c1_s112 ? direct_out_b2000054_c1_s88_use_e1_exclude_c1_s88 : arch_r4162);
wire [3:0] direct_out_b2000054_c1_s117_use_e1_exclude_c1_s117 = (direct_out_b2000054_c1_s112_use_e1_exclude_c1_s112 ? direct_out_b2000054_c1_s90_use_e1_exclude_c1_s90 : arch_r4163);
wire [3:0] direct_out_b2000054_c1_s118_use_e1_exclude_c1_s118 = (direct_out_b2000054_c1_s112_use_e1_exclude_c1_s112 ? direct_out_b2000054_c1_s92_use_e1_exclude_c1_s92 : arch_r4164);
wire [15:0] direct_out_b2000054_c1_s119_use_e1_exclude_c1_s119 = (direct_out_b2000054_c1_s112_use_e1_exclude_c1_s112 ? direct_out_b2000054_c1_s94_use_e1_exclude_c1_s94 : arch_r4165);
wire direct_out_b2000054_c1_s121_use_e1_exclude_c1_s121 = (direct_out_b2000054_c1_s120_use_e1_exclude_c1_s120 ? direct_out_b2000054_c1_s82_use_e1_exclude_c1_s82 : arch_r4167);
wire direct_out_b2000054_c1_s122_use_e1_exclude_c1_s122 = (direct_out_b2000054_c1_s120_use_e1_exclude_c1_s120 ? direct_out_b2000054_c1_s85_use_e1_exclude_c1_s85 : arch_r4168);
wire direct_out_b2000054_c1_s123_use_e1_exclude_c1_s123 = (direct_out_b2000054_c1_s120_use_e1_exclude_c1_s120 | arch_r4169);
wire [2:0] direct_out_b2000054_c1_s124_use_e1_exclude_c1_s124 = (direct_out_b2000054_c1_s120_use_e1_exclude_c1_s120 ? direct_out_b2000054_c1_s88_use_e1_exclude_c1_s88 : arch_r4170);
wire [3:0] direct_out_b2000054_c1_s125_use_e1_exclude_c1_s125 = (direct_out_b2000054_c1_s120_use_e1_exclude_c1_s120 ? direct_out_b2000054_c1_s90_use_e1_exclude_c1_s90 : arch_r4171);
wire [3:0] direct_out_b2000054_c1_s126_use_e1_exclude_c1_s126 = (direct_out_b2000054_c1_s120_use_e1_exclude_c1_s120 ? direct_out_b2000054_c1_s92_use_e1_exclude_c1_s92 : arch_r4172);
wire [15:0] direct_out_b2000054_c1_s127_use_e1_exclude_c1_s127 = (direct_out_b2000054_c1_s120_use_e1_exclude_c1_s120 ? direct_out_b2000054_c1_s94_use_e1_exclude_c1_s94 : arch_r4173);
wire direct_out_b2000054_c1_s129_use_e1_exclude_c1_s129 = (direct_out_b2000054_c1_s128_use_e1_exclude_c1_s128 ? direct_out_b2000054_c1_s82_use_e1_exclude_c1_s82 : arch_r4175);
wire direct_out_b2000054_c1_s130_use_e1_exclude_c1_s130 = (direct_out_b2000054_c1_s128_use_e1_exclude_c1_s128 ? direct_out_b2000054_c1_s85_use_e1_exclude_c1_s85 : arch_r4176);
wire direct_out_b2000054_c1_s131_use_e1_exclude_c1_s131 = (direct_out_b2000054_c1_s128_use_e1_exclude_c1_s128 | arch_r4177);
wire [2:0] direct_out_b2000054_c1_s132_use_e1_exclude_c1_s132 = (direct_out_b2000054_c1_s128_use_e1_exclude_c1_s128 ? direct_out_b2000054_c1_s88_use_e1_exclude_c1_s88 : arch_r4178);
wire [3:0] direct_out_b2000054_c1_s133_use_e1_exclude_c1_s133 = (direct_out_b2000054_c1_s128_use_e1_exclude_c1_s128 ? direct_out_b2000054_c1_s90_use_e1_exclude_c1_s90 : arch_r4179);
wire [3:0] direct_out_b2000054_c1_s134_use_e1_exclude_c1_s134 = (direct_out_b2000054_c1_s128_use_e1_exclude_c1_s128 ? direct_out_b2000054_c1_s92_use_e1_exclude_c1_s92 : arch_r4180);
wire [15:0] direct_out_b2000054_c1_s135_use_e1_exclude_c1_s135 = (direct_out_b2000054_c1_s128_use_e1_exclude_c1_s128 ? direct_out_b2000054_c1_s94_use_e1_exclude_c1_s94 : arch_r4181);
wire [31:0] direct_out_b2000054_c1_s136_use_e1_exclude_c1_s136 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? 32'd0 : arch_r4251);
wire [2:0] direct_out_b2000054_c1_s137_use_e1_exclude_c1_s137 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? direct_out_b2000054_c1_s2_use_e1_exclude_c1_s2 : arch_r4252);
wire [26:0] direct_out_b2000054_c1_s138_use_e1_exclude_c1_s138 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? direct_out_b2000054_c1_s41_use_e1_exclude_c1_s41 : arch_r4253);
wire direct_out_b2000054_c1_s139_use_e1_exclude_c1_s139 = (direct_out_b2000054_c1_s60_use_e1_exclude_c1_s60 ? direct_out_b2000054_c1_s44_use_e1_exclude_c1_s44 : arch_r4254);
wire [31:0] direct_out_b2000054_c1_s142_use_e1_exclude_c1_s142 = (direct_out_b2000054_c1_s141_use_e1_exclude_c1_s141 ? arch_r5829 : arch_r4257);
wire [31:0] direct_out_b2000054_c1_s143_use_e1_exclude_c1_s143 = (direct_out_b2000054_c1_s141_use_e1_exclude_c1_s141 ? arch_r5828 : arch_r4258);
wire [31:0] direct_out_b2000054_c1_s144_use_e1_exclude_c1_s144 = (direct_out_b2000054_c1_s141_use_e1_exclude_c1_s141 ? arch_r5827 : arch_r4259);
wire [31:0] direct_out_b2000054_c1_s145_use_e1_exclude_c1_s145 = (direct_out_b2000054_c1_s141_use_e1_exclude_c1_s141 ? arch_r5826 : arch_r4260);
wire [31:0] direct_out_b2000054_c1_s146_use_e1_exclude_c1_s146 = (direct_out_b2000054_c1_s141_use_e1_exclude_c1_s141 ? arch_r5825 : arch_r4261);
wire direct_out_b2000054_c1_s148_use_e1_exclude_c1_s148 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? direct_out_b2000054_c1_s85_use_e1_exclude_c1_s85 : arch_r4262);
wire [31:0] direct_out_b2000054_c1_s149_use_e1_exclude_c1_s149 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? arch_r5829 : arch_r4263);
wire [31:0] direct_out_b2000054_c1_s150_use_e1_exclude_c1_s150 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? arch_r5828 : arch_r4264);
wire [15:0] direct_out_b2000054_c1_s151_use_e1_exclude_c1_s151 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? direct_out_b2000054_c1_s21_use_e1_exclude_c1_s21 : arch_r4265);
wire [15:0] direct_out_b2000054_c1_s152_use_e1_exclude_c1_s152 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? direct_out_b2000054_c1_s20_use_e1_exclude_c1_s20 : arch_r4266);
wire [15:0] direct_out_b2000054_c1_s153_use_e1_exclude_c1_s153 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? direct_out_b2000054_c1_s19_use_e1_exclude_c1_s19 : arch_r4267);
wire [31:0] direct_out_b2000054_c1_s154_use_e1_exclude_c1_s154 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? arch_r5826 : arch_r4268);
wire [7:0] direct_out_b2000054_c1_s155_use_e1_exclude_c1_s155 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? direct_out_b2000054_c1_s38_use_e1_exclude_c1_s38 : arch_r4269);
wire [3:0] direct_out_b2000054_c1_s156_use_e1_exclude_c1_s156 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? direct_out_b2000054_c1_s36_use_e1_exclude_c1_s36 : arch_r4270);
wire [3:0] direct_out_b2000054_c1_s157_use_e1_exclude_c1_s157 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? {{1{1'b0}}, direct_out_b2000054_c1_s34_use_e1_exclude_c1_s34} : arch_r4271);
wire [3:0] direct_out_b2000054_c1_s158_use_e1_exclude_c1_s158 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? direct_out_b2000054_c1_s32_use_e1_exclude_c1_s32 : arch_r4272);
wire [9:0] direct_out_b2000054_c1_s159_use_e1_exclude_c1_s159 = (direct_out_b2000054_c1_s147_use_e1_exclude_c1_s147 ? direct_out_b2000054_c1_s30_use_e1_exclude_c1_s30 : arch_r4273);
assign direct_out_b2000056_c0_s0_use_e0_exclude_c0_s0 = arch_r5755;
wire [15:0] direct_out_b2000056_c0_s1_use_e0_exclude_c0_s1 = arch_r5747[15:0];
wire [15:0] direct_out_b2000056_c0_s2_use_e0_exclude_c0_s2 = arch_r4276[15:0];
wire [7:0] direct_out_b2000056_c0_s3_use_e0_exclude_c0_s3 = (arch_r5755 ? 8'd134 : arch_r4190);
assign direct_out_b2000056_c0_s4_use_e0_exclude_c0_s4 = (arch_r5755 ? 3'd0 : 3'd4);
assign direct_out_b2000056_c0_s8_use_e0_exclude_c0_s8 = (arch_r4276 >> 16);
assign direct_out_b2000056_c0_s10_use_e0_exclude_c0_s10 = (arch_r5748 >> 16);
assign direct_out_b2000056_c0_s11_use_e0_exclude_c0_s11 = ({{16{arch_r5749[15]}}, arch_r5749[15:0]} << 16);
assign direct_out_b2000056_c0_s13_use_e0_exclude_c0_s13 = (arch_r5747 >> 16);
assign direct_out_b2000056_c0_s14_use_e0_exclude_c0_s14 = ({{16{arch_r5748[15]}}, arch_r5748[15:0]} << 16);
wire [31:0] direct_out_b2000057_c0_s0_use_e0_exclude_c0_s0 = (arch_r4250 + 32'd1);
assign blk2000058_c2_branch_use_e2 = arch_r5716;
assign direct_out_b2000062_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, arch_r4245} + 17'd130047);
assign direct_out_b2000062_c0_s1_use_e0_exclude_c0_s1 = (arch_r4249 + 4'd1);
assign direct_out_b2000062_c0_s3_use_e0_exclude_c0_s3 = (arch_r4639 | direct_out_b2000062_c0_s2_use_e0_exclude_c0_s2);
assign direct_out_b2000062_c0_s5_use_e0_exclude_c0_s5 = (arch_r4248 & direct_out_b2000062_c0_s4_use_e0_exclude_c0_s4);
wire [7:0] direct_out_b2000062_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000062_c0_s7_use_e0_exclude_c0_s7 ? 8'd134 : arch_r4190);
wire [7:0] direct_out_b2000062_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000062_c0_s9_use_e0_exclude_c0_s9 ? 8'd0 : arch_r4238);
wire direct_out_b2000063_c0_s0_use_e0_exclude_c0_s0 = (!(|{{28{1'b0}}, arch_r4249}));
wire [31:0] direct_out_b2000063_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000063_c0_s0_use_e0_exclude_c0_s0 ? arch_r4107 : 32'd0);
wire direct_out_b2000063_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{28{1'b0}}, arch_r4249}) == $unsigned(32'd1));
wire [31:0] direct_out_b2000063_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b2000063_c0_s2_use_e0_exclude_c0_s2 ? arch_r4108 : direct_out_b2000063_c0_s1_use_e0_exclude_c0_s1);
wire direct_out_b2000063_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{28{1'b0}}, arch_r4249}) == $unsigned(32'd2));
wire [31:0] direct_out_b2000063_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000063_c0_s4_use_e0_exclude_c0_s4 ? arch_r4109 : direct_out_b2000063_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b2000063_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{28{1'b0}}, arch_r4249}) == $unsigned(32'd3));
wire [31:0] direct_out_b2000063_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000063_c0_s6_use_e0_exclude_c0_s6 ? arch_r4110 : direct_out_b2000063_c0_s5_use_e0_exclude_c0_s5);
wire direct_out_b2000063_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{28{1'b0}}, arch_r4249}) == $unsigned(32'd4));
wire [31:0] direct_out_b2000063_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b2000063_c0_s8_use_e0_exclude_c0_s8 ? arch_r4111 : direct_out_b2000063_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b2000063_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{28{1'b0}}, arch_r4249}) == $unsigned(32'd5));
wire [31:0] direct_out_b2000063_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000063_c0_s10_use_e0_exclude_c0_s10 ? arch_r4112 : direct_out_b2000063_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b2000063_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{28{1'b0}}, arch_r4249}) == $unsigned(32'd6));
wire [31:0] direct_out_b2000063_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b2000063_c0_s12_use_e0_exclude_c0_s12 ? arch_r4113 : direct_out_b2000063_c0_s11_use_e0_exclude_c0_s11);
wire direct_out_b2000063_c0_s14_use_e0_exclude_c0_s14 = ($unsigned({{28{1'b0}}, arch_r4249}) == $unsigned(32'd7));
wire [31:0] direct_out_b2000063_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b2000063_c0_s14_use_e0_exclude_c0_s14 ? arch_r4114 : direct_out_b2000063_c0_s13_use_e0_exclude_c0_s13);
wire [8:0] direct_out_b2000063_c0_s17_use_e0_exclude_c0_s17 = (arch_r4247 + 9'd1);
assign direct_out_b2000064_c0_s0_use_e0_exclude_c0_s0 = ({{16{arch_r4242[15]}}, arch_r4242[15:0]} << 16);
assign direct_out_b2000064_c0_s1_use_e0_exclude_c0_s1 = arch_r4241;
assign direct_out_b2000064_c0_s6_use_e0_exclude_c0_s6 = (arch_r4242 >> 16);
wire [31:0] product_word_b64_c1_s0_use_e3_exclude_c1_s0 = (fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_y >> 32);
assign product_word_b64_c1_s1_use_e3_exclude_c1_s1 = ({{7{1'b0}}, fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_y} >> 32);
assign product_word_b64_c1_s3_use_e3_exclude_c1_s3 = ({{8{1'b0}}, fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_y} >> 32);
wire [31:0] product_word_b64_c1_s5_use_e3_exclude_c1_s5 = ({{15{1'b0}}, fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_y} >> 32);
assign direct_out_b2000064_c3_s0_use_e3_exclude_c3_s0 = (fu_c0_int_mul__w32__u24__s32__VDSP2_0_y + product_word_b64_c1_s0_use_e3_exclude_c1_s0);
assign direct_out_b2000064_c3_s1_use_e3_exclude_c3_s1 = ({{3{fu_c0_int_mul__w32__u29__s23__VDSP2_0_y[28]}}, fu_c0_int_mul__w32__u29__s23__VDSP2_0_y[28:0]} << 3);
assign direct_out_b2000064_c3_s3_use_e3_exclude_c3_s3 = ($unsigned(direct_out_b2000064_c3_s0_use_e3_exclude_c3_s0) < $unsigned(fu_c0_int_mul__w32__u24__s32__VDSP2_0_y));
wire [31:0] direct_out_b2000064_c3_s7_use_e3_exclude_c3_s7 = ({{3{fu_c0_int_mul__w32__u24__s23__VDSP2_0_y[28]}}, fu_c0_int_mul__w32__u24__s23__VDSP2_0_y[28:0]} << 3);
wire [31:0] direct_out_b2000064_c4_s0_use_e4_exclude_c4_s0 = (lreg_b2000064_c3_s5_5 + lreg_b2000064_c3_s6_6);
assign direct_out_b2000064_c4_s1_use_e4_exclude_c4_s1 = (lreg_b2000064_c3_s7_7 + direct_out_b2000064_c4_s0_use_e4_exclude_c4_s0);
wire direct_out_b2000064_c4_s2_use_e4_exclude_c4_s2 = ($unsigned(direct_out_b2000064_c4_s0_use_e4_exclude_c4_s0) < $unsigned(lreg_b2000064_c3_s5_5));
assign direct_out_b2000064_c4_s3_use_e4_exclude_c4_s3 = (lreg_b2000064_c1_s5_5 + {{31{1'b0}}, direct_out_b2000064_c4_s2_use_e4_exclude_c4_s2});
assign direct_out_b2000064_c4_s4_use_e4_exclude_c4_s4 = ($unsigned(direct_out_b2000064_c4_s1_use_e4_exclude_c4_s1) < $unsigned(lreg_b2000064_c3_s7_7));
assign direct_out_b2000064_c5_s0_use_e5_exclude_c5_s0 = ($unsigned(32'd245759999) < $unsigned(lreg_b2000064_c4_s8_8));
wire [27:0] direct_out_b2000064_c5_s2_use_e5_exclude_c5_s2 = (direct_out_b2000064_c5_s0_use_e5_exclude_c5_s0 ? 28'd0 : lreg_b2000064_c4_s8_8[27:0]);
wire [31:0] direct_out_b2000064_c5_s3_use_e5_exclude_c5_s3 = ({{2{(($signed(direct_out_b2000064_c5_s1_use_e5_exclude_c5_s1) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000064_c5_s1_use_e5_exclude_c5_s1} + arch_r4243);
wire direct_out_b2000065_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4311}) == $unsigned(32'd15));
assign direct_out_b2000065_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000065_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4311[2:0]);
assign direct_out_b2000066_c0_s0_use_e0_exclude_c0_s0 = {{1{arch_r4318[3]}}, arch_r4318};
assign direct_out_b2000066_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{26{1'b0}}, arch_r4300}) < $unsigned(32'd14));
assign direct_out_b2000066_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{28{1'b0}}, arch_r4298}) < $unsigned(32'd10));
assign direct_out_b2000066_c0_s5_use_e0_exclude_c0_s5 = (!(|{{26{1'b0}}, fu_c0_int_shift__w7__s7__u5__VLUT10_0_y[5:0]}));
wire direct_out_b2000067_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4311}) == $unsigned(32'd15));
assign direct_out_b2000067_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000067_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4311[2:0]);
assign direct_out_b2000068_c0_s0_use_e0_exclude_c0_s0 = (arch_r4295 | arch_r4317);
assign direct_out_b2000068_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{28{1'b0}}, arch_r4306}) == $unsigned({{28{1'b0}}, arch_r4270}));
assign direct_out_b2000068_c0_s4_use_e0_exclude_c0_s4 = (arch_r4310 | direct_out_b2000068_c0_s3_use_e0_exclude_c0_s3);
assign direct_out_b2000068_c0_s5_use_e0_exclude_c0_s5 = (|{{24{1'b0}}, arch_r4301});
assign blk2000069_c0_branch_use_e0 = ($signed(32'd2) < $signed({{28{1'b0}}, arch_r4220}));
assign blk2000069_c0_branch_0f_use_e0 = (!($signed(32'd2) < $signed({{28{1'b0}}, arch_r4220})));
assign blk2000069_c0_branch_1t_use_e0 = (|{{28{1'b0}}, arch_r4220});
assign blk2000069_c0_branch_1f_use_e0 = (!(|{{28{1'b0}}, arch_r4220}));
assign blk2000072_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd1));
assign blk2000072_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4220}) != $unsigned(32'd1));
assign blk2000072_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd2));
assign blk2000072_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4220}) != $unsigned(32'd2));
assign blk2000074_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd3));
assign blk2000074_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4220}) != $unsigned(32'd3));
assign blk2000074_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd4));
assign blk2000074_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4220}) != $unsigned(32'd4));
assign blk2000076_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd5));
assign direct_out_b2000081_c0_s0_use_e0_exclude_c0_s0 = (arch_r4652 + 8'd1);
assign direct_out_b2000081_c0_s2_use_e0_exclude_c0_s2 = arch_r4236;
assign direct_out_b2000081_c0_s4_use_e0_exclude_c0_s4 = (arch_r4321 & arch_r4653);
assign direct_out_b2000082_c0_s0_use_e0_exclude_c0_s0 = (arch_r4133 + 8'd1);
assign direct_out_b2000082_c0_s2_use_e0_exclude_c0_s2 = arch_r4236;
assign direct_out_b2000082_c0_s4_use_e0_exclude_c0_s4 = (arch_r4321 & arch_r4127);
wire direct_out_b2000083_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd15));
assign direct_out_b2000083_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000083_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4220[2:0]);
assign direct_out_b2000084_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r4228}) == $unsigned(32'd3));
wire [3:0] direct_out_b2000084_c0_s2_use_e0_exclude_c0_s2 = (arch_r4214 ? direct_out_b2000084_c0_s1_use_e0_exclude_c0_s1 : arch_r4206);
wire [3:0] direct_out_b2000084_c0_s3_use_e0_exclude_c0_s3 = (arch_r4214 ? 4'd1 : arch_r4204);
wire [31:0] direct_out_b2000084_c0_s4_use_e0_exclude_c0_s4 = (arch_r4214 ? {{25{arch_r4230[6]}}, arch_r4230} : arch_r4205);
wire [31:0] direct_out_b2000084_c0_s5_use_e0_exclude_c0_s5 = (arch_r4214 ? 32'd0 : arch_r4207);
wire [31:0] direct_out_b2000084_c0_s6_use_e0_exclude_c0_s6 = (arch_r4214 ? {{25{arch_r4222[6]}}, arch_r4222} : arch_r4208);
wire [31:0] direct_out_b2000084_c0_s7_use_e0_exclude_c0_s7 = (arch_r4214 ? 32'd0 : arch_r4209);
wire [3:0] direct_out_b2000084_c0_s8_use_e0_exclude_c0_s8 = (arch_r4214 ? 4'd10 : 4'd13);
wire [31:0] direct_out_b2000085_c0_s0_use_e0_exclude_c0_s0 = (arch_r4208 + {{28{1'b0}}, arch_r4206});
assign blk2000085_c0_branch_use_e0 = (!($unsigned({{15{1'b0}}, arch_r4237}) < $unsigned(direct_out_b2000085_c0_s0_use_e0_exclude_c0_s0)));
wire direct_out_b2000087_c0_s0_use_e0_exclude_c0_s0 = ($unsigned(arch_r4208) == $unsigned({{15{1'b0}}, arch_r4237}));
wire direct_out_b2000087_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000087_c0_s0_use_e0_exclude_c0_s0 & arch_r4200);
assign direct_out_b2000088_c0_s0_use_e0_exclude_c0_s0 = (arch_r4207 + 32'd1);
assign direct_out_b2000088_c0_s1_use_e0_exclude_c0_s1 = (arch_r4208 + arch_r4207);
assign direct_out_b2000088_c0_s5_use_e0_exclude_c0_s5 = ($unsigned(direct_out_b2000088_c0_s0_use_e0_exclude_c0_s0) == $unsigned({{28{1'b0}}, arch_r4206}));
wire [23:0] direct_out_b2000088_c0_s10_use_e0_exclude_c0_s10 = (bank_7_p1_rdata >> 8);
assign direct_out_b2000088_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000088_c0_s2_use_e0_exclude_c0_s2 ? {{8{1'b0}}, direct_out_b2000088_c0_s10_use_e0_exclude_c0_s10} : bank_7_p1_rdata);
wire direct_out_b2000088_c0_s15_use_e0_exclude_c0_s15 = ($unsigned(arch_r4207) == $unsigned(32'd10));
wire [7:0] direct_out_b2000088_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b2000088_c0_s15_use_e0_exclude_c0_s15 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4100);
wire direct_out_b2000088_c0_s17_use_e0_exclude_c0_s17 = ($unsigned(arch_r4207) == $unsigned(32'd8));
wire [7:0] direct_out_b2000088_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b2000088_c0_s17_use_e0_exclude_c0_s17 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4098);
wire direct_out_b2000088_c0_s19_use_e0_exclude_c0_s19 = ($unsigned(arch_r4207) == $unsigned(32'd6));
wire [7:0] direct_out_b2000088_c0_s20_use_e0_exclude_c0_s20 = (direct_out_b2000088_c0_s19_use_e0_exclude_c0_s19 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4096);
wire direct_out_b2000088_c0_s21_use_e0_exclude_c0_s21 = ($unsigned(arch_r4207) == $unsigned(32'd4));
wire [7:0] direct_out_b2000088_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b2000088_c0_s21_use_e0_exclude_c0_s21 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4142);
wire direct_out_b2000088_c0_s23_use_e0_exclude_c0_s23 = ($unsigned(arch_r4207) == $unsigned(32'd2));
wire [7:0] direct_out_b2000088_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b2000088_c0_s23_use_e0_exclude_c0_s23 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4158);
wire direct_out_b2000088_c0_s25_use_e0_exclude_c0_s25 = (!(|arch_r4207));
wire [7:0] direct_out_b2000088_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b2000088_c0_s25_use_e0_exclude_c0_s25 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4174);
wire direct_out_b2000088_c0_s27_use_e0_exclude_c0_s27 = ($unsigned(arch_r4207) == $unsigned(32'd1));
wire [7:0] direct_out_b2000088_c0_s28_use_e0_exclude_c0_s28 = (direct_out_b2000088_c0_s27_use_e0_exclude_c0_s27 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4166);
wire direct_out_b2000088_c0_s29_use_e0_exclude_c0_s29 = ($unsigned(arch_r4207) == $unsigned(32'd3));
wire [7:0] direct_out_b2000088_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b2000088_c0_s29_use_e0_exclude_c0_s29 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4150);
wire direct_out_b2000088_c0_s31_use_e0_exclude_c0_s31 = ($unsigned(arch_r4207) == $unsigned(32'd5));
wire [7:0] direct_out_b2000088_c0_s32_use_e0_exclude_c0_s32 = (direct_out_b2000088_c0_s31_use_e0_exclude_c0_s31 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4134);
wire direct_out_b2000088_c0_s33_use_e0_exclude_c0_s33 = ($unsigned(arch_r4207) == $unsigned(32'd7));
wire [7:0] direct_out_b2000088_c0_s34_use_e0_exclude_c0_s34 = (direct_out_b2000088_c0_s33_use_e0_exclude_c0_s33 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4097);
wire direct_out_b2000088_c0_s35_use_e0_exclude_c0_s35 = ($unsigned(arch_r4207) == $unsigned(32'd9));
wire [7:0] direct_out_b2000088_c0_s36_use_e0_exclude_c0_s36 = (direct_out_b2000088_c0_s35_use_e0_exclude_c0_s35 ? direct_out_b2000088_c0_s14_use_e0_exclude_c0_s14 : arch_r4099);
wire [31:0] direct_out_b2000088_c0_s37_use_e0_exclude_c0_s37 = (direct_out_b2000088_c0_s5_use_e0_exclude_c0_s5 ? arch_r4676 : arch_r4208);
assign blk2000089_c0_branch_use_e0 = (!(|{{28{1'b0}}, arch_r5257}));
assign blk2000089_c0_branch_1t_use_e0 = (|{{24{1'b0}}, arch_r5269});
assign blk2000089_c0_branch_1f_use_e0 = (!(|{{24{1'b0}}, arch_r5269}));
assign blk2000089_c0_branch_0f_use_e0 = (|{{28{1'b0}}, arch_r5257});
assign blk2000089_c0_branch_2t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5257}) == $unsigned(32'd1));
assign blk2000089_c0_branch_3t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5263}) != $unsigned(32'd9));
assign blk2000089_c0_branch_4t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5263}) == $unsigned(32'd14));
assign blk2000089_c0_branch_4f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5263}) != $unsigned(32'd14));
assign blk2000089_c0_branch_3f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5263}) == $unsigned(32'd9));
assign blk2000089_c0_branch_2f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5257}) != $unsigned(32'd1));
assign blk2000098_c0_branch_use_e0 = (!(|{{29{1'b0}}, arch_r4216}));
assign blk2000098_c0_branch_1t_use_e0 = arch_r4326;
assign blk2000098_c0_branch_1f_use_e0 = (!arch_r4326);
assign blk2000098_c0_branch_0f_use_e0 = (|{{29{1'b0}}, arch_r4216});
wire direct_out_b2000099_c0_s1_use_e0_exclude_c0_s1 = fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_y[0];
assign direct_out_b2000099_c0_s2_use_e0_exclude_c0_s2 = (arch_r4326 & direct_out_b2000099_c0_s1_use_e0_exclude_c0_s1);
assign direct_out_b2000103_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{31{1'b0}}, arch_r4326}) != $unsigned(32'd1));
assign direct_out_b2000105_c0_s0_use_e0_exclude_c0_s0 = ({{24{arch_r4096[7]}}, arch_r4096} << 24);
assign direct_out_b2000105_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b2000105_c0_s2_use_e0_exclude_c0_s2 & arch_r4323);
wire [31:0] direct_out_b2000107_c0_s0_use_e0_exclude_c0_s0 = (arch_r4209 + 32'd1);
wire [31:0] direct_out_b2000108_c0_s0_use_e0_exclude_c0_s0 = (arch_r4209 + 32'd1);
wire [31:0] direct_out_b2000109_c0_s0_use_e0_exclude_c0_s0 = (arch_r4208 + 32'd2);
assign blk2000109_c0_branch_use_e0 = (!($unsigned({{15{1'b0}}, arch_r4237}) < $unsigned(direct_out_b2000109_c0_s0_use_e0_exclude_c0_s0)));
assign blk2000111_c0_branch_use_e0 = (!arch_r4202);
assign direct_out_b2000112_c0_s0_use_e0_exclude_c0_s0 = (arch_r4208 + 32'd1);
assign direct_out_b2000112_c0_s4_use_e0_exclude_c0_s4 = ({{24{arch_r4201[7]}}, arch_r4201} << 24);
wire [23:0] direct_out_b2000112_c0_s10_use_e0_exclude_c0_s10 = (bank_7_p1_rdata >> 8);
assign direct_out_b2000112_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b2000112_c0_s1_use_e0_exclude_c0_s1 ? {{8{1'b0}}, direct_out_b2000112_c0_s10_use_e0_exclude_c0_s10} : bank_7_p1_rdata);
wire [31:0] direct_out_b2000112_c0_s16_use_e0_exclude_c0_s16 = ({{22{1'b0}}, direct_out_b2000112_c0_s15_use_e0_exclude_c0_s15} + arch_r4208);
wire direct_out_b2000112_c1_s0_use_e1_exclude_c1_s0 = ($unsigned({{15{1'b0}}, arch_r4237}) < $unsigned(lreg_b2000112_c0_s16_16));
assign direct_out_b2000112_c1_s1_use_e1_exclude_c1_s1 = (lreg_b2000112_c0_s17_17 | direct_out_b2000112_c1_s0_use_e1_exclude_c1_s0);
wire direct_out_b2000112_c1_s3_use_e1_exclude_c1_s3 = (direct_out_b2000112_c1_s1_use_e1_exclude_c1_s1 | lreg_b2000112_c0_s6_6);
wire [31:0] direct_out_b2000112_c1_s4_use_e1_exclude_c1_s4 = (direct_out_b2000112_c1_s1_use_e1_exclude_c1_s1 ? arch_r4208 : lreg_b2000112_c0_s16_16);
wire direct_out_b2000112_c1_s5_use_e1_exclude_c1_s5 = (direct_out_b2000112_c1_s2_use_e1_exclude_c1_s2 & arch_r4200);
wire direct_out_b2000113_c0_s0_use_e0_exclude_c0_s0 = arch_r4208[0];
assign direct_out_b2000113_c0_s1_use_e0_exclude_c0_s1 = (arch_r4208 >> 1);
assign direct_out_b2000113_c0_s3_use_e0_exclude_c0_s3 = (arch_r4208 >> 2);
wire [23:0] direct_out_b2000113_c0_s6_use_e0_exclude_c0_s6 = (bank_7_p1_rdata >> 8);
assign direct_out_b2000113_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b2000113_c0_s0_use_e0_exclude_c0_s0 ? {{8{1'b0}}, direct_out_b2000113_c0_s6_use_e0_exclude_c0_s6} : bank_7_p1_rdata);
wire direct_out_b2000114_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd15));
assign direct_out_b2000114_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000114_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4220[2:0]);
assign blk2000115_c0_branch_use_e0 = arch_r4219;
wire direct_out_b2000116_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd15));
assign direct_out_b2000116_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000116_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4220[2:0]);
assign blk2000117_c0_branch_use_e0 = (!(|{{24{1'b0}}, arch_r4228}));
wire direct_out_b2000118_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd15));
assign direct_out_b2000118_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000118_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4220[2:0]);
assign direct_out_b2000118_c0_s13_use_e0_exclude_c0_s13 = ($unsigned({{24{1'b0}}, arch_r4228}) == $unsigned(32'd3));
assign direct_out_b2000118_c0_s15_use_e0_exclude_c0_s15 = (arch_r4235 ? 5'd18 : 5'd19);
wire [3:0] direct_out_b2000118_c0_s19_use_e0_exclude_c0_s19 = (arch_r4211 ? direct_out_b2000118_c0_s17_use_e0_exclude_c0_s17 : arch_r4206);
wire [3:0] direct_out_b2000118_c0_s20_use_e0_exclude_c0_s20 = (arch_r4211 ? 4'd1 : arch_r4204);
wire [31:0] direct_out_b2000118_c0_s21_use_e0_exclude_c0_s21 = (arch_r4211 ? {{25{arch_r4230[6]}}, arch_r4230} : arch_r4205);
wire [31:0] direct_out_b2000118_c0_s22_use_e0_exclude_c0_s22 = (arch_r4211 ? 32'd0 : arch_r4207);
wire [31:0] direct_out_b2000118_c0_s23_use_e0_exclude_c0_s23 = (arch_r4211 ? {{25{arch_r4222[6]}}, arch_r4222} : arch_r4208);
wire [31:0] direct_out_b2000118_c0_s24_use_e0_exclude_c0_s24 = (arch_r4211 ? 32'd0 : arch_r4209);
wire [3:0] direct_out_b2000118_c0_s25_use_e0_exclude_c0_s25 = (arch_r4211 ? 4'd14 : 4'd0);
wire direct_out_b2000119_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4220}) == $unsigned(32'd15));
assign direct_out_b2000119_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b2000119_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4220[2:0]);
assign direct_out_b2000120_c0_s0_use_e0_exclude_c0_s0 = (arch_r4208 + arch_r4207);
assign direct_out_b2000120_c0_s4_use_e0_exclude_c0_s4 = (arch_r4207 + 32'd1);
wire direct_out_b2000120_c0_s5_use_e0_exclude_c0_s5 = ($unsigned(arch_r4207) == $unsigned(32'd4));
wire direct_out_b2000120_c0_s6_use_e0_exclude_c0_s6 = ($unsigned(arch_r4207) == $unsigned(32'd5));
wire direct_out_b2000120_c0_s7_use_e0_exclude_c0_s7 = ($unsigned(arch_r4207) == $unsigned(32'd3));
wire direct_out_b2000120_c0_s8_use_e0_exclude_c0_s8 = ($unsigned(arch_r4207) == $unsigned(32'd1));
assign direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 = ($unsigned(direct_out_b2000120_c0_s4_use_e0_exclude_c0_s4) == $unsigned({{28{1'b0}}, arch_r4206}));
wire [3:0] direct_out_b2000120_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? arch_r4206 : 4'd0);
wire direct_out_b2000120_c0_s11_use_e0_exclude_c0_s11 = ($unsigned(arch_r4207) == $unsigned(32'd10));
wire direct_out_b2000120_c0_s12_use_e0_exclude_c0_s12 = ($unsigned(arch_r4207) == $unsigned(32'd8));
wire direct_out_b2000120_c0_s13_use_e0_exclude_c0_s13 = ($unsigned(arch_r4207) == $unsigned(32'd9));
wire direct_out_b2000120_c0_s14_use_e0_exclude_c0_s14 = ($unsigned(arch_r4207) == $unsigned(32'd2));
assign direct_out_b2000120_c0_s15_use_e0_exclude_c0_s15 = ($unsigned({{24{1'b0}}, arch_r4228}) == $unsigned(32'd3));
wire direct_out_b2000120_c0_s16_use_e0_exclude_c0_s16 = (!(|arch_r4207));
wire direct_out_b2000120_c0_s18_use_e0_exclude_c0_s18 = ($unsigned(arch_r4207) == $unsigned(32'd6));
wire direct_out_b2000120_c0_s19_use_e0_exclude_c0_s19 = ($unsigned(arch_r4207) == $unsigned(32'd7));
wire [23:0] direct_out_b2000120_c0_s23_use_e0_exclude_c0_s23 = (bank_7_p1_rdata >> 8);
assign direct_out_b2000120_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b2000120_c0_s1_use_e0_exclude_c0_s1 ? {{8{1'b0}}, direct_out_b2000120_c0_s23_use_e0_exclude_c0_s23} : bank_7_p1_rdata);
assign direct_out_b2000120_c0_s28_use_e0_exclude_c0_s28 = (direct_out_b2000120_c0_s5_use_e0_exclude_c0_s5 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4142);
assign direct_out_b2000120_c0_s29_use_e0_exclude_c0_s29 = (direct_out_b2000120_c0_s6_use_e0_exclude_c0_s6 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4134);
assign direct_out_b2000120_c0_s36_use_e0_exclude_c0_s36 = (direct_out_b2000120_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4150);
assign direct_out_b2000120_c0_s38_use_e0_exclude_c0_s38 = (direct_out_b2000120_c0_s8_use_e0_exclude_c0_s8 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4166);
wire [3:0] direct_out_b2000120_c0_s43_use_e0_exclude_c0_s43 = (direct_out_b2000120_c0_s42_use_e0_exclude_c0_s42 ? arch_r4204 : 4'd0);
assign direct_out_b2000120_c0_s46_use_e0_exclude_c0_s46 = (direct_out_b2000120_c0_s11_use_e0_exclude_c0_s11 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4100);
assign direct_out_b2000120_c0_s47_use_e0_exclude_c0_s47 = (direct_out_b2000120_c0_s12_use_e0_exclude_c0_s12 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4098);
assign direct_out_b2000120_c0_s48_use_e0_exclude_c0_s48 = (direct_out_b2000120_c0_s13_use_e0_exclude_c0_s13 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4099);
assign direct_out_b2000120_c0_s49_use_e0_exclude_c0_s49 = (direct_out_b2000120_c0_s14_use_e0_exclude_c0_s14 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4158);
wire [9:0] direct_out_b2000120_c0_s68_use_e0_exclude_c0_s68 = (direct_out_b2000120_c0_s65_use_e0_exclude_c0_s65 ? arch_r4273 : {{2{1'b0}}, direct_out_b2000120_c0_s36_use_e0_exclude_c0_s36});
assign direct_out_b2000120_c0_s72_use_e0_exclude_c0_s72 = (direct_out_b2000120_c0_s16_use_e0_exclude_c0_s16 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4174);
wire [7:0] direct_out_b2000120_c0_s82_use_e0_exclude_c0_s82 = (direct_out_b2000120_c0_s18_use_e0_exclude_c0_s18 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4096);
wire [7:0] direct_out_b2000120_c0_s83_use_e0_exclude_c0_s83 = (direct_out_b2000120_c0_s19_use_e0_exclude_c0_s19 ? direct_out_b2000120_c0_s27_use_e0_exclude_c0_s27 : arch_r4097);
wire [24:0] direct_out_b2000120_c0_s84_use_e0_exclude_c0_s84 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b2000120_c0_s69_use_e0_exclude_c0_s69 : arch_r4193);
wire [3:0] direct_out_b2000120_c0_s85_use_e0_exclude_c0_s85 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b2000120_c0_s76_use_e0_exclude_c0_s76 : arch_r4194);
wire [11:0] direct_out_b2000120_c0_s86_use_e0_exclude_c0_s86 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b2000120_c0_s35_use_e0_exclude_c0_s35 : arch_r4195);
wire [9:0] direct_out_b2000120_c0_s87_use_e0_exclude_c0_s87 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b2000120_c0_s68_use_e0_exclude_c0_s68 : arch_r4196);
wire [9:0] direct_out_b2000120_c0_s88_use_e0_exclude_c0_s88 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b2000120_c0_s67_use_e0_exclude_c0_s67 : arch_r4197);
wire direct_out_b2000120_c0_s89_use_e0_exclude_c0_s89 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b2000120_c0_s75_use_e0_exclude_c0_s75 : arch_r4198);
wire [11:0] direct_out_b2000120_c0_s90_use_e0_exclude_c0_s90 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b2000120_c0_s81_use_e0_exclude_c0_s81 : arch_r4199);
wire [3:0] direct_out_b2000120_c0_s91_use_e0_exclude_c0_s91 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b2000120_c0_s76_use_e0_exclude_c0_s76 : arch_r4204);
wire [31:0] direct_out_b2000120_c0_s92_use_e0_exclude_c0_s92 = (direct_out_b2000120_c0_s9_use_e0_exclude_c0_s9 ? 32'd0 : arch_r4192);
wire [31:0] direct_out_b2000120_c0_s93_use_e0_exclude_c0_s93 = ({{28{1'b0}}, direct_out_b2000120_c0_s43_use_e0_exclude_c0_s43} + arch_r4205);
wire [31:0] direct_out_b2000120_c0_s94_use_e0_exclude_c0_s94 = ({{28{1'b0}}, direct_out_b2000120_c0_s10_use_e0_exclude_c0_s10} + arch_r4208);
wire [31:0] direct_out_b2000120_c1_s0_use_e1_exclude_c1_s0 = (arch_r4209 + {{31{1'b0}}, lreg_b2000120_c0_s45_45});
assign direct_out_b2000121_c0_s0_use_e0_exclude_c0_s0 = ({{4{1'b0}}, arch_r4231} << 4);
assign direct_out_b2000121_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, arch_r4231} << 1);
wire [31:0] direct_out_b2000121_c0_s3_use_e0_exclude_c0_s3 = (arch_r4205 + arch_r4192);
assign blk2000121_c0_branch_use_e0 = ($unsigned({{24{1'b0}}, arch_r4228}) == $unsigned(32'd3));
assign direct_out_b2000122_c0_s0_use_e0_exclude_c0_s0 = ({{21{arch_r4738[10]}}, arch_r4738} + arch_r4737);
wire direct_out_b2000122_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{1{1'b0}}, fu_c0_int_shift__w31__s31__u5__VLUT70_0_y}) < $unsigned(direct_out_b2000122_c0_s0_use_e0_exclude_c0_s0));
assign direct_out_b2000122_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b2000122_c0_s4_use_e0_exclude_c0_s4 ? 16'd0 : arch_r4265);
assign direct_out_b2000122_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b2000122_c0_s3_use_e0_exclude_c0_s3 ? arch_r4265 : 16'd0);
assign direct_out_b2000122_c0_s8_use_e0_exclude_c0_s8 = ($unsigned(direct_out_b2000122_c0_s0_use_e0_exclude_c0_s0) == $unsigned({{1{1'b0}}, fu_c0_int_shift__w31__s31__u5__VLUT70_0_y}));
assign direct_out_b2000122_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b2000122_c0_s9_use_e0_exclude_c0_s9 ? arch_r4268 : {{16{1'b0}}, arch_r4267});
wire [1:0] direct_out_b2000122_c0_s14_use_e0_exclude_c0_s14 = (arch_r4235 ? 2'd1 : 2'd2);
wire [9:0] direct_out_b2000122_c0_s15_use_e0_exclude_c0_s15 = arch_r4197;
assign direct_out_b2000122_c0_s17_use_e0_exclude_c0_s17 = (arch_r4235 ? 8'd0 : 8'd128);
wire [31:0] direct_out_b2000122_c2_s0_use_e2_exclude_c2_s0 = (fu_c0_int_mul__w32__u16__s32__VDSP2_0_y + {{15{1'b0}}, lreg_b2000122_c0_s7_7});
assign direct_out_b2000123_c0_s0_use_e0_exclude_c0_s0 = (arch_r4737 - {{25{arch_r4230[6]}}, arch_r4230});
assign direct_out_b2000123_c0_s2_use_e0_exclude_c0_s2 = {{1{arch_r4221[3]}}, arch_r4221};
assign direct_out_b2000123_c0_s3_use_e0_exclude_c0_s3 = ({{3{arch_r4738[10]}}, arch_r4738} << 3);
assign direct_out_b2000123_c0_s4_use_e0_exclude_c0_s4 = ({{4{arch_r4738[10]}}, arch_r4738} << 4);
assign direct_out_b2000123_c0_s5_use_e0_exclude_c0_s5 = ({{7{arch_r4738[10]}}, arch_r4738} << 7);
assign direct_out_b2000123_c0_s7_use_e0_exclude_c0_s7 = ({{5{arch_r4738[10]}}, arch_r4738} << 5);
assign direct_out_b2000123_c0_s8_use_e0_exclude_c0_s8 = ({{8{arch_r4738[10]}}, arch_r4738} << 8);
assign direct_out_b2000123_c0_s9_use_e0_exclude_c0_s9 = ({{6{arch_r4738[10]}}, arch_r4738} << 6);
assign direct_out_b2000123_c0_s10_use_e0_exclude_c0_s10 = ({{9{arch_r4738[10]}}, arch_r4738} << 9);
assign direct_out_b2000123_c0_s12_use_e0_exclude_c0_s12 = ({{10{arch_r4738[10]}}, arch_r4738} << 10);
assign direct_out_b2000123_c0_s13_use_e0_exclude_c0_s13 = ({{1{arch_r4738[10]}}, arch_r4738} << 1);
assign direct_out_b2000123_c0_s15_use_e0_exclude_c0_s15 = ({{11{arch_r4738[10]}}, arch_r4738} << 11);
assign direct_out_b2000123_c0_s16_use_e0_exclude_c0_s16 = ({{2{arch_r4738[10]}}, arch_r4738} << 2);
assign direct_out_b2000123_c0_s18_use_e0_exclude_c0_s18 = ({{12{arch_r4738[10]}}, arch_r4738} << 12);
assign direct_out_b2000123_c0_s20_use_e0_exclude_c0_s20 = ({{13{arch_r4738[10]}}, arch_r4738} << 13);
assign direct_out_b2000123_c0_s22_use_e0_exclude_c0_s22 = ({{21{arch_r4738[10]}}, arch_r4738} + direct_out_b2000123_c0_s11_use_e0_exclude_c0_s11);
assign direct_out_b2000123_c0_s23_use_e0_exclude_c0_s23 = ({{14{arch_r4738[10]}}, arch_r4738} << 14);
assign direct_out_b2000123_c0_s25_use_e0_exclude_c0_s25 = ($unsigned({{17{1'b0}}, fu_c0_int_shift__w16__s16__u5__VLUT29_0_y[14:0]}) == $unsigned(32'd137));
assign direct_out_b2000123_c0_s29_use_e0_exclude_c0_s29 = ($unsigned({{17{1'b0}}, fu_c0_int_shift__w16__s16__u5__VLUT29_0_y[14:0]}) == $unsigned(32'd274));
assign direct_out_b2000123_c0_s32_use_e0_exclude_c0_s32 = (!(|{{26{1'b0}}, arch_r4231}));
assign direct_out_b2000123_c0_s35_use_e0_exclude_c0_s35 = ($unsigned({{17{1'b0}}, fu_c0_int_shift__w16__s16__u5__VLUT29_0_y[14:0]}) == $unsigned(32'd548));
assign direct_out_b2000123_c0_s39_use_e0_exclude_c0_s39 = ($unsigned({{17{1'b0}}, fu_c0_int_shift__w16__s16__u5__VLUT29_0_y[14:0]}) == $unsigned(32'd1096));
assign direct_out_b2000123_c0_s41_use_e0_exclude_c0_s41 = ({{1{1'b0}}, arch_r4226} + {{1{1'b0}}, arch_r4223});
assign direct_out_b2000123_c0_s44_use_e0_exclude_c0_s44 = ($unsigned({{17{1'b0}}, fu_c0_int_shift__w16__s16__u5__VLUT29_0_y[14:0]}) == $unsigned(32'd2192));
assign direct_out_b2000123_c0_s47_use_e0_exclude_c0_s47 = ($unsigned({{17{1'b0}}, fu_c0_int_shift__w16__s16__u5__VLUT29_0_y[14:0]}) == $unsigned(32'd4384));
assign direct_out_b2000123_c0_s52_use_e0_exclude_c0_s52 = ($unsigned({{17{1'b0}}, fu_c0_int_shift__w16__s16__u5__VLUT29_0_y[14:0]}) == $unsigned(32'd8768));
assign direct_out_b2000123_c0_s54_use_e0_exclude_c0_s54 = ($unsigned({{17{1'b0}}, fu_c0_int_shift__w16__s16__u5__VLUT29_0_y[14:0]}) == $unsigned(32'd17536));
assign direct_out_b2000123_c0_s57_use_e0_exclude_c0_s57 = ($unsigned(fu_c0_int_shift__w32__s32__u5__VLUT72_0_y) < $unsigned({{21{arch_r4738[10]}}, arch_r4738}));
assign direct_out_b2000123_c0_s58_use_e0_exclude_c0_s58 = ({{4{1'b0}}, arch_r4197} << 4);
assign direct_out_b2000123_c0_s59_use_e0_exclude_c0_s59 = ({{2{1'b0}}, arch_r4197} << 2);
assign direct_out_b2000123_c0_s62_use_e0_exclude_c0_s62 = ({{7{arch_r4193[24]}}, arch_r4193} >> 1);
assign direct_out_b2000123_c0_s65_use_e0_exclude_c0_s65 = (fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_y[14:0] ^ 15'd32767);
wire [31:0] direct_out_b2000123_c1_s0_use_e1_exclude_c1_s0 = (lreg_b2000123_c0_s56_56 + {{24{1'b0}}, lreg_b2000123_c0_s60_60});
wire [31:0] direct_out_b2000123_c2_s0_use_e2_exclude_c2_s0 = (lreg_b2000123_c1_s0_0 + fu_c0_int_mul__w32__s32__s32__VDSP3_0_y);
assign direct_out_b2000124_c0_s0_use_e0_exclude_c0_s0 = (arch_r4213 - {{4{arch_r4212[27]}}, arch_r4212});
assign direct_out_b2000124_c0_s1_use_e0_exclude_c0_s1 = ({{4{1'b0}}, arch_r4239} + arch_r4751);
wire [31:0] direct_out_b2000124_c0_s3_use_e0_exclude_c0_s3 = (arch_r4192 + 32'd1);
assign direct_out_b2000124_c0_s9_use_e0_exclude_c0_s9 = ({{4{1'b0}}, arch_r4220} << 4);
assign direct_out_b2000124_c0_s11_use_e0_exclude_c0_s11 = ({{24{1'b0}}, arch_r4232} << 24);
assign direct_out_b2000124_c0_s16_use_e0_exclude_c0_s16 = ({{18{1'b0}}, arch_r4231} << 18);
assign direct_out_b2000124_c0_s23_use_e0_exclude_c0_s23 = (arch_r4215 ? 31'd1073741824 : 31'd0);
assign direct_out_b2000124_c0_s24_use_e0_exclude_c0_s24 = ({{8{1'b0}}, arch_r4234} << 8);
assign direct_out_b2000124_c0_s25_use_e0_exclude_c0_s25 = ({{12{arch_r4737[5]}}, arch_r4737[5:0]} << 12);
assign direct_out_b2000124_c0_s26_use_e0_exclude_c0_s26 = ({{28{1'b0}}, arch_r4198} << 28);
assign direct_out_b2000124_c0_s28_use_e0_exclude_c0_s28 = (!($unsigned(direct_out_b2000124_c0_s3_use_e0_exclude_c0_s3) < $unsigned({{28{1'b0}}, arch_r4194})));
assign direct_out_b2000124_c0_s29_use_e0_exclude_c0_s29 = ({{8{1'b0}}, arch_r4199} << 8);
assign direct_out_b2000124_c0_s31_use_e0_exclude_c0_s31 = ({{20{1'b0}}, arch_r4195} << 20);
wire direct_out_b2000124_c0_s33_use_e0_exclude_c0_s33 = (arch_r4235 | arch_r4215);
wire [3:0] direct_out_b2000124_c0_s34_use_e0_exclude_c0_s34 = ({{1{1'b0}}, arch_r4227} >> 4);
assign direct_out_b2000124_c0_s35_use_e0_exclude_c0_s35 = (direct_out_b2000124_c0_s33_use_e0_exclude_c0_s33 ? arch_r4218 : direct_out_b2000124_c0_s34_use_e0_exclude_c0_s34);
wire [3:0] direct_out_b2000124_c0_s36_use_e0_exclude_c0_s36 = arch_r4227[3:0];
assign direct_out_b2000124_c0_s37_use_e0_exclude_c0_s37 = (direct_out_b2000124_c0_s33_use_e0_exclude_c0_s33 ? arch_r4217 : direct_out_b2000124_c0_s36_use_e0_exclude_c0_s36);
wire [19:0] direct_out_b2000124_c0_s43_use_e0_exclude_c0_s43 = ({{10{1'b0}}, arch_r4196} << 10);
assign direct_out_b2000124_c0_s44_use_e0_exclude_c0_s44 = ({{10{1'b0}}, arch_r4747} | direct_out_b2000124_c0_s43_use_e0_exclude_c0_s43);
assign direct_out_b2000124_c0_s49_use_e0_exclude_c0_s49 = ({{29{(($signed(direct_out_b2000124_c0_s20_use_e0_exclude_c0_s20) < 3'sd0) ? 1'b1 : 1'b0)}}, direct_out_b2000124_c0_s20_use_e0_exclude_c0_s20} + arch_r4240);
assign direct_out_b2000124_c0_s50_use_e0_exclude_c0_s50 = ({{24{1'b0}}, arch_r4233} + direct_out_b2000124_c0_s32_use_e0_exclude_c0_s32);
assign direct_out_b2000124_c0_s51_use_e0_exclude_c0_s51 = ({{29{1'b0}}, arch_r4746} | direct_out_b2000124_c0_s47_use_e0_exclude_c0_s47);
wire [31:0] direct_out_b2000124_c0_s54_use_e0_exclude_c0_s54 = (arch_r4209 + {{31{1'b0}}, direct_out_b2000124_c0_s28_use_e0_exclude_c0_s28});
wire [30:0] direct_out_b2000124_c0_s56_use_e0_exclude_c0_s56 = ({{16{1'b0}}, arch_r4749} << 16);
assign direct_out_b2000124_c0_s57_use_e0_exclude_c0_s57 = (direct_out_b2000124_c0_s56_use_e0_exclude_c0_s56 | {{15{1'b0}}, arch_r4748});
assign blk2000048_r0_take_0 = (blk2000048_r0_c1_active & stream_capture_b48_c1_p0_present);
assign blk2000048_r0_take_1 = (blk2000048_r0_c1_active & (!stream_capture_b48_c1_p0_present));
assign stream_capture_b31_c1_p0_take_r0 = (endpoint0_handshake & (!(|input_capture_p0_owner_q)));
assign stream_capture_b48_c1_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd1)));
assign stream_capture_b58_c1_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd2)));
wire [1:0] input_capture_p0_next_owner = (((!((((!(((!(|input_capture_p0_owner_q)) | ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd1))) | ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd2)))) & (endpoint0_ready & (!endpoint0_handshake))) | blk2000031_r0_c0_active) | blk2000048_r0_c0_active)) & blk2000058_r0_c0_active) ? 2'd2 : (((!(((!(((!(|input_capture_p0_owner_q)) | ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd1))) | ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd2)))) & (endpoint0_ready & (!endpoint0_handshake))) | blk2000031_r0_c0_active)) & blk2000048_r0_c0_active) ? 2'd1 : (((!((!(((!(|input_capture_p0_owner_q)) | ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd1))) | ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd2)))) & (endpoint0_ready & (!endpoint0_handshake)))) & blk2000031_r0_c0_active) ? 2'd0 : input_capture_p0_owner_q)));
assign stream_capture_b54_c0_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
wire input_capture_p1_next_owner = (((!(endpoint1_ready & (!endpoint1_handshake))) & (((!((stream_capture_b54_c0_p1_acquired_q | stream_capture_b54_c0_p1_take_r0) & (!blk2000052_r0_take_0))) & (blk2000054_r0_live | blk2000052_r0_take_0)) & (!(((stream_capture_b54_c0_p1_full_r0 | stream_capture_b54_c0_p1_take_r0) & (!blk2000054_r0_c1_active)) | (stream_capture_b54_c0_p1_full_r0 & stream_capture_b54_c0_p1_take_r0))))) ? 1'd0 : input_capture_p1_owner_q);
assign stream_payload_b55_c0_p2_r0_f0 = arch_r4189;
assign stream_payload_b55_c0_p2_r0_f1 = arch_r4188;
assign stream_payload_b55_c0_p2_r0_f2 = arch_r4187;
assign stream_payload_b55_c0_p2_r0_f3 = arch_r4186;
assign stream_payload_b55_c0_p2_r0_f4 = arch_r4185;
assign stream_payload_b55_c0_p2_r0_f5 = arch_r4184;
assign stream_payload_b55_c0_p2_r0_f6 = arch_r4183;
assign stream_payload_b55_c0_p2_r0_f7 = arch_r4182;
assign stream_payload_b124_c0_p2_r0_f6 = arch_r4750;
assign fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_p0_arm0 = lreg_b2000064_c0_s18_18;
assign fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_p0_arm0 = lreg_b2000064_c0_s18_18;
assign fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_p0_arm0 = lreg_b2000064_c0_s17_17;
assign fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_p0_arm0 = lreg_b2000064_c0_s17_17;
assign fu_c0_int_mul__w32__s32__s32__VDSP3_0_p0_arm0 = arch_r4263;
assign fu_c0_int_mul__w32__s32__s6__VDSP2_0_p0_arm0 = arch_r4240;
assign fu_c0_int_mul__w32__u16__s32__VDSP2_0_p0_arm0 = arch_r4266;
assign fu_c0_int_mul__w32__u24__s23__VDSP2_0_p0_arm0 = lreg_b2000064_c0_s18_18;
assign fu_c0_int_mul__w32__u24__s32__VDSP2_0_p0_arm0 = lreg_b2000064_c0_s18_18;
assign fu_c0_int_mul__w32__u29__s23__VDSP2_0_p0_arm0 = lreg_b2000064_c0_s19_19;
assign fu_c0_int_shift__w16__s16__u4__a5f0p0p1p2p3__VLUT29_0_p1_arm0 = {((({{1{1'b0}}, arch_r4272} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r4272} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r4272} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r4272} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w31__s31__u5__VLUT70_0_p1_arm0 = {{1{arch_r4271[3]}}, arch_r4271};
assign fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p0_arm0 = {{1{1'b0}}, arch_r4216};
assign fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p1_arm0 = {((({{3{1'b0}}, arch_r4692} >> 32'd1) & 1'b1) != 1'b0), ((({{3{1'b0}}, arch_r4692} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w7__s7__u5__VLUT10_0_p0_arm0 = {{1{1'b0}}, arch_r4299};
always @(posedge clk) begin
    if (!rst_n) scope_reset_n_q <= 1'd0;
    else scope_reset_n_q <= rst_n;
    if (!scope_reset_n_q) bank2_reset_ready_q <= 1'd0;
    else bank2_reset_ready_q <= (bank2_reset_ready_q | ($unsigned(bank2_reset_cycle_q) == $unsigned(7'd63)));
    if (!scope_reset_n_q) bank2_reset_cycle_q <= 7'd0;
    else bank2_reset_cycle_q <= (bank2_reset_ready_q ? bank2_reset_cycle_q : (bank2_reset_cycle_q + 7'd1));
    if (!scope_reset_n_q) bank7_reset_ready_q <= 1'd0;
    else bank7_reset_ready_q <= (bank7_reset_ready_q | ($unsigned(bank7_reset_cycle_q) == $unsigned(9'd255)));
    if (!scope_reset_n_q) bank7_reset_cycle_q <= 9'd0;
    else bank7_reset_cycle_q <= (bank7_reset_ready_q ? bank7_reset_cycle_q : (bank7_reset_cycle_q + 9'd1));
    if (!scope_reset_n_q) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!scope_reset_n_q) blk2000001_r0_token_q <= 1'd0;
    else blk2000001_r0_token_q <= ((blk2000060_r0_live | (blk2000001_r0_token_q & (!(blk2000001_r0_take_0 | blk2000001_r0_take_1)))) | (control_pin_launch_level & (!launch_seen_q)));
    if (!scope_reset_n_q) blk2000002_r0_token_q <= 1'd0;
    else blk2000002_r0_token_q <= (blk2000001_r0_take_1 | (blk2000002_r0_token_q & (!(blk2000002_r0_take_0 | blk2000002_r0_take_1))));
    if (!scope_reset_n_q) blk2000003_r0_token_q <= 1'd0;
    else blk2000003_r0_token_q <= (blk2000001_r0_take_0 | (blk2000003_r0_token_q & (!(blk2000003_r0_take_0 | blk2000003_r0_take_1))));
    if (!scope_reset_n_q) blk2000004_r0_token_q <= 1'd0;
    else blk2000004_r0_token_q <= (blk2000003_r0_take_1 | (blk2000004_r0_token_q & (!(blk2000004_r0_take_0 | blk2000004_r0_take_1))));
    if (!scope_reset_n_q) blk2000005_r0_token_q <= 1'd0;
    else blk2000005_r0_token_q <= (blk2000004_r0_take_1 | (blk2000005_r0_token_q & (!(blk2000005_r0_take_0 | blk2000005_r0_take_1))));
    if (!scope_reset_n_q) blk2000006_r0_token_q <= 1'd0;
    else blk2000006_r0_token_q <= (blk2000005_r0_take_1 | (blk2000006_r0_token_q & (!(blk2000006_r0_take_0 | blk2000006_r0_take_1))));
    if (!scope_reset_n_q) blk2000008_r0_token_q <= 1'd0;
    else blk2000008_r0_token_q <= (blk2000005_r0_take_0 | (blk2000008_r0_token_q & (!(blk2000008_r0_take_0 | blk2000008_r0_take_1))));
    if (!scope_reset_n_q) blk2000010_r0_token_q <= 1'd0;
    else blk2000010_r0_token_q <= (blk2000004_r0_take_0 | (blk2000010_r0_token_q & (!(blk2000010_r0_take_0 | blk2000010_r0_take_1))));
    if (!scope_reset_n_q) blk2000011_r0_token_q <= 1'd0;
    else blk2000011_r0_token_q <= (blk2000010_r0_take_1 | (blk2000011_r0_token_q & (!(blk2000011_r0_take_0 | blk2000011_r0_take_1))));
    if (!scope_reset_n_q) blk2000013_r0_token_q <= 1'd0;
    else blk2000013_r0_token_q <= (blk2000010_r0_take_0 | (blk2000013_r0_token_q & (!(blk2000013_r0_take_0 | blk2000013_r0_take_1))));
    if (!scope_reset_n_q) blk2000015_r0_token_q <= 1'd0;
    else blk2000015_r0_token_q <= (blk2000003_r0_take_0 | (blk2000015_r0_token_q & (!(blk2000015_r0_take_0 | blk2000015_r0_take_1))));
    if (!scope_reset_n_q) blk2000016_r0_token_q <= 1'd0;
    else blk2000016_r0_token_q <= (blk2000015_r0_take_1 | (blk2000016_r0_token_q & (!(blk2000016_r0_take_0 | blk2000016_r0_take_1))));
    if (!scope_reset_n_q) blk2000017_r0_token_q <= 1'd0;
    else blk2000017_r0_token_q <= (blk2000016_r0_take_1 | (blk2000017_r0_token_q & (!(blk2000017_r0_take_0 | blk2000017_r0_take_1))));
    if (!scope_reset_n_q) blk2000019_r0_token_q <= 1'd0;
    else blk2000019_r0_token_q <= (blk2000016_r0_take_0 | (blk2000019_r0_token_q & (!(blk2000019_r0_take_0 | blk2000019_r0_take_1))));
    if (!scope_reset_n_q) blk2000021_r0_token_q <= 1'd0;
    else blk2000021_r0_token_q <= (blk2000015_r0_take_0 | (blk2000021_r0_token_q & (!(blk2000021_r0_take_0 | blk2000021_r0_take_1))));
    if (!scope_reset_n_q) blk2000022_r0_token_q <= 1'd0;
    else blk2000022_r0_token_q <= (blk2000021_r0_take_1 | (blk2000022_r0_token_q & (!(blk2000022_r0_take_0 | blk2000022_r0_take_1))));
    if (!scope_reset_n_q) blk2000024_r0_token_q <= 1'd0;
    else blk2000024_r0_token_q <= (blk2000021_r0_take_0 | (blk2000024_r0_token_q & (!(blk2000024_r0_take_0 | blk2000024_r0_take_1))));
    if (!scope_reset_n_q) blk2000026_r0_token_q <= 1'd0;
    else blk2000026_r0_token_q <= (blk2000002_r0_take_0 | (blk2000026_r0_token_q & (!blk2000026_r0_c0_commit)));
    if (!scope_reset_n_q) blk2000027_r0_token_q <= 1'd0;
    else blk2000027_r0_token_q <= (blk2000006_r0_take_0 | (blk2000027_r0_token_q & (!(blk2000027_r0_take_0 | blk2000027_r0_take_1))));
    if (!scope_reset_n_q) blk2000028_r0_token_q <= 1'd0;
    else blk2000028_r0_token_q <= (blk2000006_r0_take_1 | (blk2000028_r0_token_q & (!blk2000028_r0_live)));
    if (!scope_reset_n_q) blk2000029_r0_token_q <= 1'd0;
    else blk2000029_r0_token_q <= (blk2000008_r0_take_0 | (blk2000029_r0_token_q & (!(blk2000029_r0_take_0 | blk2000029_r0_take_1))));
    if (!scope_reset_n_q) blk2000031_r0_token_q <= 1'd0;
    else blk2000031_r0_token_q <= (blk2000008_r0_take_1 | (blk2000031_r0_token_q & (!(blk2000031_r0_take_0 | blk2000031_r0_take_1))));
    if (!scope_reset_n_q) blk2000032_r0_token_q <= 1'd0;
    else blk2000032_r0_token_q <= (blk2000031_r0_take_1 | (blk2000032_r0_token_q & (!(blk2000032_r0_take_0 | blk2000032_r0_take_1))));
    if (!scope_reset_n_q) blk2000033_r0_token_q <= 1'd0;
    else blk2000033_r0_token_q <= (blk2000011_r0_take_0 | (blk2000033_r0_token_q & (!(blk2000033_r0_take_0 | blk2000033_r0_take_1))));
    if (!scope_reset_n_q) blk2000034_r0_token_q <= 1'd0;
    else blk2000034_r0_token_q <= (blk2000033_r0_take_1 | (blk2000034_r0_token_q & (!(blk2000034_r0_take_0 | blk2000034_r0_take_1))));
    if (!scope_reset_n_q) blk2000035_r0_token_q <= 1'd0;
    else blk2000035_r0_token_q <= (blk2000011_r0_take_1 | (blk2000035_r0_token_q & (!blk2000035_r0_live)));
    if (!scope_reset_n_q) blk2000036_r0_token_q <= 1'd0;
    else blk2000036_r0_token_q <= (blk2000013_r0_take_0 | (blk2000036_r0_token_q & (!(blk2000036_r0_take_0 | blk2000036_r0_take_1))));
    if (!scope_reset_n_q) blk2000038_r0_token_q <= 1'd0;
    else blk2000038_r0_token_q <= (blk2000013_r0_take_1 | (blk2000038_r0_token_q & (!(blk2000038_r0_take_0 | blk2000038_r0_take_1))));
    if (!scope_reset_n_q) blk2000039_r0_token_q <= 1'd0;
    else blk2000039_r0_token_q <= (blk2000017_r0_take_0 | (blk2000039_r0_token_q & (!(blk2000039_r0_take_0 | blk2000039_r0_take_1))));
    if (!scope_reset_n_q) blk2000041_r0_token_q <= 1'd0;
    else blk2000041_r0_token_q <= (blk2000017_r0_take_1 | (blk2000041_r0_token_q & (!(blk2000041_r0_take_0 | blk2000041_r0_take_1))));
    if (!scope_reset_n_q) blk2000042_r0_token_q <= 1'd0;
    else blk2000042_r0_token_q <= (blk2000019_r0_take_0 | (blk2000042_r0_token_q & (!(blk2000042_r0_take_0 | blk2000042_r0_take_1))));
    if (!scope_reset_n_q) blk2000043_r0_token_q <= 1'd0;
    else blk2000043_r0_token_q <= (blk2000019_r0_take_1 | (blk2000043_r0_token_q & (!(blk2000043_r0_take_0 | blk2000043_r0_take_1))));
    if (!scope_reset_n_q) blk2000044_r0_token_q <= 1'd0;
    else blk2000044_r0_token_q <= (blk2000022_r0_take_0 | (blk2000044_r0_token_q & (!(blk2000044_r0_take_0 | blk2000044_r0_take_1))));
    if (!scope_reset_n_q) blk2000045_r0_token_q <= 1'd0;
    else blk2000045_r0_token_q <= (blk2000022_r0_take_1 | (blk2000045_r0_token_q & (!(blk2000045_r0_take_0 | blk2000045_r0_take_1))));
    if (!scope_reset_n_q) blk2000046_r0_token_q <= 1'd0;
    else blk2000046_r0_token_q <= (blk2000024_r0_take_0 | (blk2000046_r0_token_q & (!(blk2000046_r0_take_0 | blk2000046_r0_take_1))));
    if (!scope_reset_n_q) blk2000047_r0_token_q <= 1'd0;
    else blk2000047_r0_token_q <= (blk2000024_r0_take_1 | (blk2000047_r0_token_q & (!(blk2000047_r0_take_0 | blk2000047_r0_take_1))));
    if (!scope_reset_n_q) blk2000048_r0_token_q <= 1'd0;
    else blk2000048_r0_token_q <= (blk2000027_r0_take_1 | (blk2000048_r0_token_q & (!(blk2000048_r0_take_0 | blk2000048_r0_take_1))));
    if (!scope_reset_n_q) blk2000050_r0_token_q <= 1'd0;
    else blk2000050_r0_token_q <= (blk2000048_r0_take_0 | (blk2000050_r0_token_q & (!(blk2000050_r0_take_0 | blk2000050_r0_take_1))));
    if (!scope_reset_n_q) blk2000052_r0_token_q <= 1'd0;
    else blk2000052_r0_token_q <= (blk2000027_r0_take_0 | (blk2000052_r0_token_q & (!(blk2000052_r0_take_0 | blk2000052_r0_take_1))));
    if (!scope_reset_n_q) blk2000053_r0_token_q <= 1'd0;
    else blk2000053_r0_token_q <= (blk2000050_r0_take_0 | (blk2000053_r0_token_q & (!blk2000053_r0_live)));
    if (!scope_reset_n_q) blk2000054_r0_token_q <= 1'd0;
    else blk2000054_r0_token_q <= (blk2000052_r0_take_0 | (blk2000054_r0_token_q & (!blk2000054_r0_c1_active)));
    if (!scope_reset_n_q) blk2000055_r0_token_q <= 1'd0;
    else blk2000055_r0_token_q <= (blk2000029_r0_take_0 | (blk2000055_r0_token_q & (!blk2000055_r0_c0_commit)));
    if (!scope_reset_n_q) blk2000056_r0_token_q <= 1'd0;
    else blk2000056_r0_token_q <= (blk2000032_r0_take_0 | (blk2000056_r0_token_q & (!blk2000056_r0_live)));
    if (!scope_reset_n_q) blk2000057_r0_token_q <= 1'd0;
    else blk2000057_r0_token_q <= (blk2000032_r0_take_1 | (blk2000057_r0_token_q & (!blk2000057_r0_live)));
    if (!scope_reset_n_q) blk2000058_r0_token_q <= 1'd0;
    else blk2000058_r0_token_q <= (blk2000033_r0_take_0 | (blk2000058_r0_token_q & (!(blk2000058_r0_take_0 | blk2000058_r0_take_1))));
    if (!scope_reset_n_q) blk2000059_r0_token_q <= 1'd0;
    else blk2000059_r0_token_q <= (blk2000058_r0_take_1 | (blk2000059_r0_token_q & (!blk2000059_r0_live)));
    if (!scope_reset_n_q) blk2000060_r0_token_q <= 1'd0;
    else blk2000060_r0_token_q <= (((((((((((((((((((((((((((((((((((((((((((((((((((blk2000002_r0_take_1 | blk2000026_r0_c0_commit) | blk2000028_r0_live) | blk2000029_r0_take_1) | blk2000031_r0_take_0) | blk2000035_r0_live) | blk2000036_r0_take_1) | blk2000039_r0_take_1) | blk2000046_r0_take_0) | blk2000047_r0_take_1) | blk2000048_r0_take_1) | blk2000050_r0_take_1) | blk2000052_r0_take_1) | blk2000053_r0_live) | blk2000054_r0_c1_active) | blk2000055_r0_c0_commit) | blk2000056_r0_live) | blk2000057_r0_live) | blk2000058_r0_take_0) | blk2000059_r0_live) | blk2000062_r0_live) | blk2000064_r0_c5_active) | blk2000065_r0_live) | blk2000067_r0_live) | blk2000068_r0_live) | blk2000072_r0_take_2) | blk2000076_r0_take_1) | blk2000081_r0_live) | blk2000082_r0_live) | blk2000084_r0_live) | blk2000085_r0_take_1) | blk2000087_r0_live) | blk2000088_r0_live) | blk2000089_r0_take_0) | blk2000089_r0_take_3) | blk2000089_r0_take_5) | blk2000098_r0_take_1) | blk2000099_r0_take_1) | blk2000103_r0_take_1) | blk2000105_r0_take_1) | blk2000107_r0_live) | blk2000108_r0_live) | blk2000109_r0_take_1) | blk2000112_r0_c1_active) | blk2000113_r0_live) | blk2000114_r0_live) | blk2000116_r0_live) | blk2000118_r0_live) | blk2000119_r0_live) | blk2000120_r0_c1_active) | blk2000124_r0_c0_commit) | (blk2000060_r0_token_q & (!blk2000060_r0_live)));
    if (!scope_reset_n_q) blk2000062_r0_token_q <= 1'd0;
    else blk2000062_r0_token_q <= ((blk2000034_r0_take_1 | blk2000063_r0_live) | (blk2000062_r0_token_q & (!blk2000062_r0_live)));
    if (!scope_reset_n_q) blk2000063_r0_token_q <= 1'd0;
    else blk2000063_r0_token_q <= (blk2000034_r0_take_0 | (blk2000063_r0_token_q & (!blk2000063_r0_live)));
    if (!scope_reset_n_q) blk2000064_r0_token_q <= 1'd0;
    else blk2000064_r0_token_q <= (blk2000036_r0_take_0 | (blk2000064_r0_token_q & (!blk2000064_r0_c5_active)));
    if (!scope_reset_n_q) blk2000065_r0_token_q <= 1'd0;
    else blk2000065_r0_token_q <= (blk2000038_r0_take_1 | (blk2000065_r0_token_q & (!blk2000065_r0_live)));
    if (!scope_reset_n_q) blk2000066_r0_token_q <= 1'd0;
    else blk2000066_r0_token_q <= (blk2000038_r0_take_0 | (blk2000066_r0_token_q & (!(blk2000066_r0_take_0 | blk2000066_r0_take_1))));
    if (!scope_reset_n_q) blk2000067_r0_token_q <= 1'd0;
    else blk2000067_r0_token_q <= (blk2000066_r0_take_1 | (blk2000067_r0_token_q & (!blk2000067_r0_live)));
    if (!scope_reset_n_q) blk2000068_r0_token_q <= 1'd0;
    else blk2000068_r0_token_q <= (blk2000066_r0_take_0 | (blk2000068_r0_token_q & (!blk2000068_r0_live)));
    if (!scope_reset_n_q) blk2000069_r0_token_q <= 1'd0;
    else blk2000069_r0_token_q <= (blk2000039_r0_take_0 | (blk2000069_r0_token_q & (!((blk2000069_r0_take_0 | blk2000069_r0_take_1) | blk2000069_r0_take_2))));
    if (!scope_reset_n_q) blk2000072_r0_token_q <= 1'd0;
    else blk2000072_r0_token_q <= (blk2000069_r0_take_1 | (blk2000072_r0_token_q & (!((blk2000072_r0_take_0 | blk2000072_r0_take_1) | blk2000072_r0_take_2))));
    if (!scope_reset_n_q) blk2000074_r0_token_q <= 1'd0;
    else blk2000074_r0_token_q <= (blk2000069_r0_take_0 | (blk2000074_r0_token_q & (!((blk2000074_r0_take_0 | blk2000074_r0_take_1) | blk2000074_r0_take_2))));
    if (!scope_reset_n_q) blk2000076_r0_token_q <= 1'd0;
    else blk2000076_r0_token_q <= (blk2000074_r0_take_2 | (blk2000076_r0_token_q & (!(blk2000076_r0_take_0 | blk2000076_r0_take_1))));
    if (!scope_reset_n_q) blk2000081_r0_token_q <= 1'd0;
    else blk2000081_r0_token_q <= (((((blk2000069_r0_take_2 | blk2000072_r0_take_0) | blk2000072_r0_take_1) | blk2000074_r0_take_0) | blk2000074_r0_take_1) | (blk2000081_r0_token_q & (!blk2000081_r0_live)));
    if (!scope_reset_n_q) blk2000082_r0_token_q <= 1'd0;
    else blk2000082_r0_token_q <= (blk2000076_r0_take_0 | (blk2000082_r0_token_q & (!blk2000082_r0_live)));
    if (!scope_reset_n_q) blk2000083_r0_token_q <= 1'd0;
    else blk2000083_r0_token_q <= (blk2000041_r0_take_0 | (blk2000083_r0_token_q & (!blk2000083_r0_live)));
    if (!scope_reset_n_q) blk2000084_r0_token_q <= 1'd0;
    else blk2000084_r0_token_q <= ((blk2000041_r0_take_1 | blk2000083_r0_live) | (blk2000084_r0_token_q & (!blk2000084_r0_live)));
    if (!scope_reset_n_q) blk2000085_r0_token_q <= 1'd0;
    else blk2000085_r0_token_q <= (blk2000042_r0_take_1 | (blk2000085_r0_token_q & (!(blk2000085_r0_take_0 | blk2000085_r0_take_1))));
    if (!scope_reset_n_q) blk2000087_r0_token_q <= 1'd0;
    else blk2000087_r0_token_q <= (blk2000042_r0_take_0 | (blk2000087_r0_token_q & (!blk2000087_r0_live)));
    if (!scope_reset_n_q) blk2000088_r0_token_q <= 1'd0;
    else blk2000088_r0_token_q <= (blk2000085_r0_take_0 | (blk2000088_r0_token_q & (!blk2000088_r0_live)));
    if (!scope_reset_n_q) blk2000089_r0_token_q <= 1'd0;
    else blk2000089_r0_token_q <= (blk2000043_r0_take_1 | (blk2000089_r0_token_q & (!(((((blk2000089_r0_take_0 | blk2000089_r0_take_1) | blk2000089_r0_take_2) | blk2000089_r0_take_3) | blk2000089_r0_take_4) | blk2000089_r0_take_5))));
    if (!scope_reset_n_q) blk2000098_r0_token_q <= 1'd0;
    else blk2000098_r0_token_q <= (((blk2000089_r0_take_1 | blk2000089_r0_take_2) | blk2000089_r0_take_4) | (blk2000098_r0_token_q & (!((blk2000098_r0_take_0 | blk2000098_r0_take_1) | blk2000098_r0_take_2))));
    if (!scope_reset_n_q) blk2000099_r0_token_q <= 1'd0;
    else blk2000099_r0_token_q <= (blk2000098_r0_take_2 | (blk2000099_r0_token_q & (!(blk2000099_r0_take_0 | blk2000099_r0_take_1))));
    if (!scope_reset_n_q) blk2000103_r0_token_q <= 1'd0;
    else blk2000103_r0_token_q <= (blk2000043_r0_take_0 | (blk2000103_r0_token_q & (!(blk2000103_r0_take_0 | blk2000103_r0_take_1))));
    if (!scope_reset_n_q) blk2000105_r0_token_q <= 1'd0;
    else blk2000105_r0_token_q <= (blk2000103_r0_take_0 | (blk2000105_r0_token_q & (!(blk2000105_r0_take_0 | blk2000105_r0_take_1))));
    if (!scope_reset_n_q) blk2000107_r0_token_q <= 1'd0;
    else blk2000107_r0_token_q <= (((blk2000098_r0_take_0 | blk2000099_r0_take_0) | blk2000105_r0_take_0) | (blk2000107_r0_token_q & (!blk2000107_r0_live)));
    if (!scope_reset_n_q) blk2000108_r0_token_q <= 1'd0;
    else blk2000108_r0_token_q <= (blk2000044_r0_take_1 | (blk2000108_r0_token_q & (!blk2000108_r0_live)));
    if (!scope_reset_n_q) blk2000109_r0_token_q <= 1'd0;
    else blk2000109_r0_token_q <= (blk2000044_r0_take_0 | (blk2000109_r0_token_q & (!(blk2000109_r0_take_0 | blk2000109_r0_take_1))));
    if (!scope_reset_n_q) blk2000111_r0_token_q <= 1'd0;
    else blk2000111_r0_token_q <= (blk2000109_r0_take_0 | (blk2000111_r0_token_q & (!(blk2000111_r0_take_0 | blk2000111_r0_take_1))));
    if (!scope_reset_n_q) blk2000112_r0_token_q <= 1'd0;
    else blk2000112_r0_token_q <= (blk2000111_r0_take_1 | (blk2000112_r0_token_q & (!blk2000112_r0_c1_active)));
    if (!scope_reset_n_q) blk2000113_r0_token_q <= 1'd0;
    else blk2000113_r0_token_q <= (blk2000111_r0_take_0 | (blk2000113_r0_token_q & (!blk2000113_r0_live)));
    if (!scope_reset_n_q) blk2000114_r0_token_q <= 1'd0;
    else blk2000114_r0_token_q <= (blk2000045_r0_take_1 | (blk2000114_r0_token_q & (!blk2000114_r0_live)));
    if (!scope_reset_n_q) blk2000115_r0_token_q <= 1'd0;
    else blk2000115_r0_token_q <= (blk2000045_r0_take_0 | (blk2000115_r0_token_q & (!(blk2000115_r0_take_0 | blk2000115_r0_take_1))));
    if (!scope_reset_n_q) blk2000116_r0_token_q <= 1'd0;
    else blk2000116_r0_token_q <= (blk2000115_r0_take_1 | (blk2000116_r0_token_q & (!blk2000116_r0_live)));
    if (!scope_reset_n_q) blk2000117_r0_token_q <= 1'd0;
    else blk2000117_r0_token_q <= (blk2000115_r0_take_0 | (blk2000117_r0_token_q & (!(blk2000117_r0_take_0 | blk2000117_r0_take_1))));
    if (!scope_reset_n_q) blk2000118_r0_token_q <= 1'd0;
    else blk2000118_r0_token_q <= (blk2000117_r0_take_1 | (blk2000118_r0_token_q & (!blk2000118_r0_live)));
    if (!scope_reset_n_q) blk2000119_r0_token_q <= 1'd0;
    else blk2000119_r0_token_q <= (blk2000117_r0_take_0 | (blk2000119_r0_token_q & (!blk2000119_r0_live)));
    if (!scope_reset_n_q) blk2000120_r0_token_q <= 1'd0;
    else blk2000120_r0_token_q <= (blk2000046_r0_take_1 | (blk2000120_r0_token_q & (!blk2000120_r0_c1_active)));
    if (!scope_reset_n_q) blk2000121_r0_token_q <= 1'd0;
    else blk2000121_r0_token_q <= (blk2000047_r0_take_0 | (blk2000121_r0_token_q & (!(blk2000121_r0_take_0 | blk2000121_r0_take_1))));
    if (!scope_reset_n_q) blk2000122_r0_token_q <= 1'd0;
    else blk2000122_r0_token_q <= (blk2000121_r0_take_1 | (blk2000122_r0_token_q & (!blk2000122_r0_c2_active)));
    if (!scope_reset_n_q) blk2000123_r0_token_q <= 1'd0;
    else blk2000123_r0_token_q <= (blk2000121_r0_take_0 | (blk2000123_r0_token_q & (!blk2000123_r0_c2_active)));
    if (!scope_reset_n_q) blk2000124_r0_token_q <= 1'd0;
    else blk2000124_r0_token_q <= ((blk2000122_r0_c2_active | blk2000123_r0_c2_active) | (blk2000124_r0_token_q & (!blk2000124_r0_c0_commit)));
    if (!scope_reset_n_q) stream_capture_b31_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b31_c1_p0_full_r0 <= ((stream_capture_b31_c1_p0_full_r0 | stream_capture_b31_c1_p0_take_r0) & (!blk2000031_r0_c1_active));
    if (!scope_reset_n_q) stream_capture_b48_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b48_c1_p0_full_r0 <= ((stream_capture_b48_c1_p0_full_r0 | stream_capture_b48_c1_p0_take_r0) & (!blk2000048_r0_c1_active));
    if (!scope_reset_n_q) stream_capture_b58_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b58_c1_p0_full_r0 <= ((stream_capture_b58_c1_p0_full_r0 | stream_capture_b58_c1_p0_take_r0) & (!blk2000058_r0_c1_active));
    if (!scope_reset_n_q) input_capture_p0_owner_q <= 2'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!scope_reset_n_q) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= (((((!(((!(|input_capture_p0_owner_q)) | ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd1))) | ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd2)))) & (endpoint0_ready & (!endpoint0_handshake))) | blk2000031_r0_c0_active) | blk2000048_r0_c0_active) | blk2000058_r0_c0_active);
    if (!scope_reset_n_q) stream_capture_b54_c0_p1_full_r0 <= 1'd0;
    else stream_capture_b54_c0_p1_full_r0 <= (((stream_capture_b54_c0_p1_full_r0 | stream_capture_b54_c0_p1_take_r0) & (!blk2000054_r0_c1_active)) | (stream_capture_b54_c0_p1_full_r0 & stream_capture_b54_c0_p1_take_r0));
    if (!scope_reset_n_q) stream_capture_b54_c0_p1_acquired_q <= 1'd0;
    else stream_capture_b54_c0_p1_acquired_q <= ((stream_capture_b54_c0_p1_acquired_q | stream_capture_b54_c0_p1_take_r0) & (!blk2000052_r0_take_0));
    if (!scope_reset_n_q) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!scope_reset_n_q) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((endpoint1_ready & (!endpoint1_handshake)) | (((!((stream_capture_b54_c0_p1_acquired_q | stream_capture_b54_c0_p1_take_r0) & (!blk2000052_r0_take_0))) & (blk2000054_r0_live | blk2000052_r0_take_0)) & (!(((stream_capture_b54_c0_p1_full_r0 | stream_capture_b54_c0_p1_take_r0) & (!blk2000054_r0_c1_active)) | (stream_capture_b54_c0_p1_full_r0 & stream_capture_b54_c0_p1_take_r0)))));
    if (!scope_reset_n_q) scalar_stage_r0 <= 3'd0;
    else scalar_stage_r0 <= (((((((((((blk2000031_r0_reset | blk2000039_r0_reset) | blk2000043_r0_reset) | blk2000048_r0_reset) | blk2000054_r0_reset) | blk2000058_r0_reset) | blk2000064_r0_reset) | blk2000112_r0_reset) | blk2000120_r0_reset) | blk2000122_r0_reset) | blk2000123_r0_reset) ? 3'd0 : ((((((((((((blk2000031_r0_live & (blk2000031_r0_live & (!blk2000031_r0_c1_active))) | (blk2000039_r0_live & (blk2000039_r0_live & (!blk2000039_r0_c6_active)))) | (blk2000043_r0_live & (blk2000043_r0_live & (!blk2000043_r0_c1_active)))) | (blk2000048_r0_live & (blk2000048_r0_live & (!blk2000048_r0_c1_active)))) | (blk2000054_r0_live & (blk2000054_r0_step & (!blk2000054_r0_c1_active)))) | (blk2000058_r0_live & (blk2000058_r0_live & (!blk2000058_r0_c2_active)))) | (blk2000064_r0_live & (blk2000064_r0_live & (!blk2000064_r0_c5_active)))) | (blk2000112_r0_live & (blk2000112_r0_live & (!blk2000112_r0_c1_active)))) | (blk2000120_r0_live & (blk2000120_r0_live & (!blk2000120_r0_c1_active)))) | (blk2000122_r0_live & (blk2000122_r0_live & (!blk2000122_r0_c2_active)))) | (blk2000123_r0_live & (blk2000123_r0_live & (!blk2000123_r0_c2_active)))) ? (scalar_stage_r0 + 3'd1) : scalar_stage_r0));
    if (!scope_reset_n_q) capture_b64_c1_s5_enable_source_physical0_valid_q <= 1'd0;
    else capture_b64_c1_s5_enable_source_physical0_valid_q <= capture_b64_c1_s5_enable_source_issue;
    if (!scope_reset_n_q) capture_b64_c1_s5_enable_source_physical1_valid_q <= 1'd0;
    else capture_b64_c1_s5_enable_source_physical1_valid_q <= capture_b64_c1_s5_enable_source_physical0_valid;
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, blk2000055_r0_c0_commit} + {{1{1'b0}}, blk2000124_r0_c0_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p2_one_writer");
end
`endif
`endif
// Asynchronous local-memory load data

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk2000028_c0_s20_bank2_en = (blk2000028_r0_live && blk2000028_commit[0]);
wire [0:0] memory_commands_blk2000035_c0_s12_bank7_en = (blk2000035_r0_live && blk2000035_commit[0]);
wire [0:0] memory_commands_blk2000063_c0_s16_bank7_en = (blk2000063_r0_live && blk2000063_commit[0]);
wire [7:0] memory_commands_blk2000063_c0_s16_bank7_addr = (arch_r4247 & 8'hff);
wire [0:0] memory_commands_blk2000088_c0_s9_bank7_en = (blk2000088_r0_live && blk2000088_commit[0]);
wire [0:0] memory_commands_blk2000112_c0_s9_bank7_en = (blk2000112_r0_live && blk2000112_commit[0]);
wire [0:0] memory_commands_blk2000113_c0_s5_bank7_en = (blk2000113_r0_live && blk2000113_commit[0]);
wire [0:0] memory_commands_blk2000120_c0_s22_bank7_en = (blk2000120_r0_live && blk2000120_commit[0]);
wire [0:0] memory_commands_blk2000122_c0_s20_bank2_en = (blk2000122_r0_live && blk2000122_commit[0]);
wire [5:0] memory_commands_bank2_p0_address_0_value = (blk2000028_r0_live ? direct_out_b2000028_c0_s19_use_e0_exclude_c0_s19 : bank2_reset_p0_addr);
wire [31:0] memory_commands_bank2_p0_data_0_value = (blk2000028_r0_live ? direct_out_b2000028_c0_s17_use_e0_exclude_c0_s17 : 32'd0);
wire [0:0] memory_commands_bank2_p0_en = (memory_commands_blk2000028_c0_s20_bank2_en | bank2_reset_p0_en);
wire [7:0] memory_commands_bank7_p0_address_0_value = (blk2000063_r0_live ? memory_commands_blk2000063_c0_s16_bank7_addr : bank7_reset_p0_addr);
wire [31:0] memory_commands_bank7_p0_data_0_value = (blk2000063_r0_live ? direct_out_b2000063_c0_s15_use_e0_exclude_c0_s15 : 32'd0);
wire [0:0] memory_commands_bank7_p0_en = (memory_commands_blk2000063_c0_s16_bank7_en | bank7_reset_p0_en);
wire [7:0] memory_commands_bank7_p1_address_0_value = (blk2000035_r0_live ? direct_out_b2000035_c0_s10_use_e0_exclude_c0_s10 : direct_out_b2000088_c0_s8_use_e0_exclude_c0_s8);
wire [0:0] memory_commands_bank7_p1_address_0_valid = (blk2000035_r0_live | blk2000088_r0_live);
wire [7:0] memory_commands_bank7_p1_address_1_value = (blk2000112_r0_c0_active ? direct_out_b2000112_c0_s8_use_e0_exclude_c0_s8 : direct_out_b2000113_c0_s4_use_e0_exclude_c0_s4);
wire [0:0] memory_commands_bank7_p1_address_1_valid = (blk2000112_r0_c0_active | blk2000113_r0_live);
wire [7:0] memory_commands_bank7_p1_address_2_value = (memory_commands_bank7_p1_address_0_valid ? memory_commands_bank7_p1_address_0_value : memory_commands_bank7_p1_address_1_value);
wire [0:0] memory_commands_bank7_p1_address_2_valid = (memory_commands_bank7_p1_address_0_valid | memory_commands_bank7_p1_address_1_valid);
wire [7:0] memory_commands_bank7_p1_address_3_value = (memory_commands_bank7_p1_address_2_valid ? memory_commands_bank7_p1_address_2_value : direct_out_b2000120_c0_s21_use_e0_exclude_c0_s21);
wire [0:0] memory_commands_bank7_p1_en = ((((memory_commands_blk2000035_c0_s12_bank7_en | memory_commands_blk2000088_c0_s9_bank7_en) | memory_commands_blk2000112_c0_s9_bank7_en) | memory_commands_blk2000113_c0_s5_bank7_en) | memory_commands_blk2000120_c0_s22_bank7_en);
assign bank_2_p0_en = memory_commands_bank2_p0_en;
assign bank_2_p0_addr = memory_commands_bank2_p0_address_0_value;
assign bank_2_p0_wdata = memory_commands_bank2_p0_data_0_value;
assign bank_2_p1_en = memory_commands_blk2000122_c0_s20_bank2_en;
assign bank_7_p0_en = memory_commands_bank7_p0_en;
assign bank_7_p0_addr = memory_commands_bank7_p0_address_0_value;
assign bank_7_p0_wdata = memory_commands_bank7_p0_data_0_value;
assign bank_7_p1_en = memory_commands_bank7_p1_en;
assign bank_7_p1_addr = memory_commands_bank7_p1_address_3_value;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && (((bank2_reset_p0_en) && (((bank2_reset_p0_addr) !== bank_2_p0_addr) || ((1'b1) !== memory_commands_bank2_p0_en) || ((1'b1) && (((32'd0) !== bank_2_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk2000028_c0_s20_bank2_en) && (((direct_out_b2000028_c0_s19_use_e0_exclude_c0_s19) !== bank_2_p0_addr) || ((1'b1) !== memory_commands_bank2_p0_en) || ((1'b1) && (((direct_out_b2000028_c0_s17_use_e0_exclude_c0_s17) !== bank_2_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 2 port 0 received conflicting scheduled commands");
    if (rst_n && (((bank7_reset_p0_en) && (((bank7_reset_p0_addr) !== bank_7_p0_addr) || ((1'b1) !== memory_commands_bank7_p0_en) || ((1'b1) && (((32'd0) !== bank_7_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk2000063_c0_s16_bank7_en) && (((memory_commands_blk2000063_c0_s16_bank7_addr) !== bank_7_p0_addr) || ((1'b1) !== memory_commands_bank7_p0_en) || ((1'b1) && (((direct_out_b2000063_c0_s15_use_e0_exclude_c0_s15) !== bank_7_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 7 port 0 received conflicting scheduled commands");
    if (rst_n && ((((((((blk2000035_r0_live) && (blk2000035_commit[0])) && ((((direct_out_b2000035_c0_s10_use_e0_exclude_c0_s10) & 8'hff) !== bank_7_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk2000088_r0_live) && (blk2000088_commit[0])) && ((((direct_out_b2000088_c0_s8_use_e0_exclude_c0_s8) & 8'hff) !== bank_7_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk2000112_r0_live) && (blk2000112_commit[0])) && ((((direct_out_b2000112_c0_s8_use_e0_exclude_c0_s8) & 8'hff) !== bank_7_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk2000113_r0_live) && (blk2000113_commit[0])) && ((((direct_out_b2000113_c0_s4_use_e0_exclude_c0_s4) & 8'hff) !== bank_7_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((blk2000120_r0_live) && (blk2000120_commit[0])) && ((((direct_out_b2000120_c0_s21_use_e0_exclude_c0_s21) & 8'hff) !== bank_7_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0)))))))
        $fatal(1, "local-memory bank 7 port 1 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk2000002_commit[0])) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_pin_endpoint3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_pin_endpoint3_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk2000029_commit[0])) begin
    if (siderix_stream_out == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_out, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_out, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk2000031_commit[1])) begin
    if (siderix_stream_frames == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_frames, $unsigned(stream_capture_b31_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_frames, $unsigned(stream_capture_b31_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk2000047_commit[0])) begin
    if (siderix_stream_out == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_out, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_out, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk2000048_commit[1])) begin
    if (siderix_stream_frames == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_frames, $unsigned(stream_capture_b48_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_frames, $unsigned(stream_capture_b48_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk2000052_commit[0])) begin
    if (siderix_stream_config == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned((|stream_pin_endpoint1_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned((|stream_pin_endpoint1_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk2000058_commit[1])) begin
    if (siderix_stream_frames == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_frames, $unsigned(stream_capture_b58_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_frames, $unsigned(stream_capture_b58_c1_p0_present), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4096_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4096_c0 = (direct_out_b2000088_c0_s20_use_e0_exclude_c0_s20);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4096_c0 = (direct_out_b2000120_c0_s82_use_e0_exclude_c0_s82);
        default: arch_wd_r4096_c0 = 'bx;
    endcase
end
wire arch_r4097_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4097_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4097_c0 = (direct_out_b2000088_c0_s34_use_e0_exclude_c0_s34);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4097_c0 = (direct_out_b2000120_c0_s83_use_e0_exclude_c0_s83);
        default: arch_wd_r4097_c0 = 'bx;
    endcase
end
wire arch_r4098_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4098_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4098_c0 = (direct_out_b2000088_c0_s18_use_e0_exclude_c0_s18);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4098_c0 = (direct_out_b2000120_c0_s47_use_e0_exclude_c0_s47);
        default: arch_wd_r4098_c0 = 'bx;
    endcase
end
wire arch_r4099_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4099_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4099_c0 = (direct_out_b2000088_c0_s36_use_e0_exclude_c0_s36);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4099_c0 = (direct_out_b2000120_c0_s48_use_e0_exclude_c0_s48);
        default: arch_wd_r4099_c0 = 'bx;
    endcase
end
wire arch_r4100_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4100_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4100_c0 = (direct_out_b2000088_c0_s16_use_e0_exclude_c0_s16);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4100_c0 = (direct_out_b2000120_c0_s46_use_e0_exclude_c0_s46);
        default: arch_wd_r4100_c0 = 'bx;
    endcase
end
wire arch_r4107_c0_we = (blk2000058_r0_live && blk2000058_r0_take_0);
wire [31:0] arch_wd_r4107_c0 = arch_r4442;
wire arch_r4108_c0_we = (blk2000058_r0_live && blk2000058_r0_take_0);
wire [31:0] arch_wd_r4108_c0 = arch_r5707;
wire arch_r4109_c0_we = (blk2000058_r0_live && blk2000058_r0_take_0);
wire [31:0] arch_wd_r4109_c0 = arch_r5708;
wire arch_r4110_c0_we = (blk2000058_r0_live && blk2000058_r0_take_0);
wire [31:0] arch_wd_r4110_c0 = arch_r5709;
wire arch_r4111_c0_we = (blk2000058_r0_live && blk2000058_r0_take_0);
wire [31:0] arch_wd_r4111_c0 = arch_r5710;
wire arch_r4112_c0_we = (blk2000058_r0_live && blk2000058_r0_take_0);
wire [31:0] arch_wd_r4112_c0 = arch_r5711;
wire arch_r4113_c0_we = (blk2000058_r0_live && blk2000058_r0_take_0);
wire [31:0] arch_wd_r4113_c0 = arch_r5712;
wire arch_r4114_c0_we = (blk2000058_r0_live && blk2000058_r0_take_0);
wire [31:0] arch_wd_r4114_c0 = arch_r5713;
wire arch_r4115_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4116_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4117_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4118_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4119_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4120_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4121_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4122_c0_we = ((blk2000054_r0_live && blk2000054_r0_c1_active) || (blk2000069_r0_live && blk2000069_r0_take_2));
reg arch_wd_r4122_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000054_r0_live && (blk2000054_r0_c1_active))): arch_wd_r4122_c0 = (direct_out_b2000054_c1_s71_use_e1_exclude_c1_s71);
        ((blk2000069_r0_live && (blk2000069_r0_take_2))): arch_wd_r4122_c0 = (1'd1);
        default: arch_wd_r4122_c0 = 'bx;
    endcase
end
wire arch_r4123_c0_we = ((blk2000054_r0_live && blk2000054_r0_c1_active) || (blk2000072_r0_live && blk2000072_r0_take_0));
reg arch_wd_r4123_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000054_r0_live && (blk2000054_r0_c1_active))): arch_wd_r4123_c0 = (direct_out_b2000054_c1_s73_use_e1_exclude_c1_s73);
        ((blk2000072_r0_live && (blk2000072_r0_take_0))): arch_wd_r4123_c0 = (1'd1);
        default: arch_wd_r4123_c0 = 'bx;
    endcase
end
wire arch_r4124_c0_we = ((blk2000054_r0_live && blk2000054_r0_c1_active) || (blk2000072_r0_live && blk2000072_r0_take_1));
reg arch_wd_r4124_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000054_r0_live && (blk2000054_r0_c1_active))): arch_wd_r4124_c0 = (direct_out_b2000054_c1_s75_use_e1_exclude_c1_s75);
        ((blk2000072_r0_live && (blk2000072_r0_take_1))): arch_wd_r4124_c0 = (1'd1);
        default: arch_wd_r4124_c0 = 'bx;
    endcase
end
wire arch_r4125_c0_we = ((blk2000054_r0_live && blk2000054_r0_c1_active) || (blk2000074_r0_live && blk2000074_r0_take_0));
reg arch_wd_r4125_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000054_r0_live && (blk2000054_r0_c1_active))): arch_wd_r4125_c0 = (direct_out_b2000054_c1_s77_use_e1_exclude_c1_s77);
        ((blk2000074_r0_live && (blk2000074_r0_take_0))): arch_wd_r4125_c0 = (1'd1);
        default: arch_wd_r4125_c0 = 'bx;
    endcase
end
wire arch_r4126_c0_we = ((blk2000054_r0_live && blk2000054_r0_c1_active) || (blk2000074_r0_live && blk2000074_r0_take_1));
reg arch_wd_r4126_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000054_r0_live && (blk2000054_r0_c1_active))): arch_wd_r4126_c0 = (direct_out_b2000054_c1_s79_use_e1_exclude_c1_s79);
        ((blk2000074_r0_live && (blk2000074_r0_take_1))): arch_wd_r4126_c0 = (1'd1);
        default: arch_wd_r4126_c0 = 'bx;
    endcase
end
wire arch_r4127_c0_we = ((blk2000054_r0_live && blk2000054_r0_c1_active) || blk2000082_r0_live);
reg arch_wd_r4127_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000054_r0_live && (blk2000054_r0_c1_active))): arch_wd_r4127_c0 = (direct_out_b2000054_c1_s81_use_e1_exclude_c1_s81);
        ((blk2000082_r0_live && (blk2000082_r0_live))): arch_wd_r4127_c0 = (1'd1);
        default: arch_wd_r4127_c0 = 'bx;
    endcase
end
wire arch_r4128_c0_we = (blk2000069_r0_live && blk2000069_r0_take_2);
wire [7:0] arch_wd_r4128_c0 = arch_r4236;
wire arch_r4129_c0_we = (blk2000072_r0_live && blk2000072_r0_take_0);
wire [7:0] arch_wd_r4129_c0 = arch_r4236;
wire arch_r4130_c0_we = (blk2000072_r0_live && blk2000072_r0_take_1);
wire [7:0] arch_wd_r4130_c0 = arch_r4236;
wire arch_r4131_c0_we = (blk2000074_r0_live && blk2000074_r0_take_0);
wire [7:0] arch_wd_r4131_c0 = arch_r4236;
wire arch_r4132_c0_we = (blk2000074_r0_live && blk2000074_r0_take_1);
wire [7:0] arch_wd_r4132_c0 = arch_r4236;
wire [7:0] arch_wd_r4133_c0 = arch_r4236;
wire arch_r4134_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4134_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4134_c0 = (direct_out_b2000088_c0_s32_use_e0_exclude_c0_s32);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4134_c0 = (direct_out_b2000120_c0_s29_use_e0_exclude_c0_s29);
        default: arch_wd_r4134_c0 = 'bx;
    endcase
end
wire arch_r4135_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4136_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4137_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4138_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4139_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4140_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4141_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4142_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4142_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4142_c0 = (direct_out_b2000088_c0_s22_use_e0_exclude_c0_s22);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4142_c0 = (direct_out_b2000120_c0_s28_use_e0_exclude_c0_s28);
        default: arch_wd_r4142_c0 = 'bx;
    endcase
end
wire arch_r4143_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4144_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4145_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4146_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4147_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4148_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4149_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4150_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4150_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4150_c0 = (direct_out_b2000088_c0_s30_use_e0_exclude_c0_s30);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4150_c0 = (direct_out_b2000120_c0_s36_use_e0_exclude_c0_s36);
        default: arch_wd_r4150_c0 = 'bx;
    endcase
end
wire arch_r4151_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4152_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4153_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4154_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4155_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4156_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4157_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4158_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4158_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4158_c0 = (direct_out_b2000088_c0_s24_use_e0_exclude_c0_s24);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4158_c0 = (direct_out_b2000120_c0_s49_use_e0_exclude_c0_s49);
        default: arch_wd_r4158_c0 = 'bx;
    endcase
end
wire arch_r4159_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4160_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4161_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4162_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4163_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4164_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4165_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4166_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4166_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4166_c0 = (direct_out_b2000088_c0_s28_use_e0_exclude_c0_s28);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4166_c0 = (direct_out_b2000120_c0_s38_use_e0_exclude_c0_s38);
        default: arch_wd_r4166_c0 = 'bx;
    endcase
end
wire arch_r4167_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4168_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4169_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4170_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4171_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4172_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4173_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4174_c0_we = (blk2000088_r0_live || (blk2000120_r0_live && blk2000120_commit[0]));
reg [7:0] arch_wd_r4174_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4174_c0 = (direct_out_b2000088_c0_s26_use_e0_exclude_c0_s26);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4174_c0 = (direct_out_b2000120_c0_s72_use_e0_exclude_c0_s72);
        default: arch_wd_r4174_c0 = 'bx;
    endcase
end
wire arch_r4175_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4176_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4177_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4178_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4179_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4180_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4181_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4182_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire [31:0] arch_wd_r4182_c0 = arch_r5831;
wire arch_r4183_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire [31:0] arch_wd_r4183_c0 = arch_r5830;
wire arch_r4184_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire [31:0] arch_wd_r4184_c0 = arch_r5829;
wire arch_r4185_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire [31:0] arch_wd_r4185_c0 = arch_r5828;
wire arch_r4186_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire [31:0] arch_wd_r4186_c0 = arch_r5827;
wire arch_r4187_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire [31:0] arch_wd_r4187_c0 = arch_r5826;
wire arch_r4188_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire [31:0] arch_wd_r4188_c0 = arch_r5825;
wire arch_r4189_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire [31:0] arch_wd_r4189_c0 = arch_r4347;
wire arch_r4190_c0_we = (((((((((((((blk2000026_r0_live && blk2000026_r0_c0_commit) || (blk2000036_r0_live && blk2000036_r0_take_1)) || (blk2000039_r0_live && blk2000039_commit[6])) || blk2000053_r0_live) || blk2000056_r0_live) || blk2000062_r0_live) || blk2000065_r0_live) || blk2000067_r0_live) || blk2000083_r0_live) || blk2000114_r0_live) || blk2000116_r0_live) || blk2000118_r0_live) || blk2000119_r0_live);
wire [3:0] arch_wsel_0;
assign arch_wsel_0[0] = ((blk2000036_r0_live && (blk2000036_r0_take_1))) || ((blk2000053_r0_live && (blk2000053_r0_live))) || ((blk2000062_r0_live && (blk2000062_r0_live))) || ((blk2000067_r0_live && (blk2000067_r0_live))) || ((blk2000114_r0_live && (blk2000114_r0_live))) || ((blk2000118_r0_live && (blk2000118_r0_live)));
assign arch_wsel_0[1] = ((blk2000039_r0_live && (blk2000039_commit[6]))) || ((blk2000053_r0_live && (blk2000053_r0_live))) || ((blk2000065_r0_live && (blk2000065_r0_live))) || ((blk2000067_r0_live && (blk2000067_r0_live))) || ((blk2000116_r0_live && (blk2000116_r0_live))) || ((blk2000118_r0_live && (blk2000118_r0_live)));
assign arch_wsel_0[2] = ((blk2000056_r0_live && (blk2000056_r0_live))) || ((blk2000062_r0_live && (blk2000062_r0_live))) || ((blk2000065_r0_live && (blk2000065_r0_live))) || ((blk2000067_r0_live && (blk2000067_r0_live))) || ((blk2000119_r0_live && (blk2000119_r0_live)));
assign arch_wsel_0[3] = ((blk2000083_r0_live && (blk2000083_r0_live))) || ((blk2000114_r0_live && (blk2000114_r0_live))) || ((blk2000116_r0_live && (blk2000116_r0_live))) || ((blk2000118_r0_live && (blk2000118_r0_live))) || ((blk2000119_r0_live && (blk2000119_r0_live)));
reg [7:0] arch_wd_r4190_c0;
always @* begin
    case (arch_wsel_0)
        4'd0: arch_wd_r4190_c0 = (8'd0);
        4'd1: arch_wd_r4190_c0 = (8'd134);
        4'd2: arch_wd_r4190_c0 = (direct_out_b2000039_c6_s0_use_e6_exclude_c6_s0);
        4'd3: arch_wd_r4190_c0 = (direct_out_b2000053_c0_s3_use_e0_exclude_c0_s3);
        4'd4: arch_wd_r4190_c0 = (direct_out_b2000056_c0_s3_use_e0_exclude_c0_s3);
        4'd5: arch_wd_r4190_c0 = (direct_out_b2000062_c0_s11_use_e0_exclude_c0_s11);
        4'd6: arch_wd_r4190_c0 = (direct_out_b2000065_c0_s14_use_e0_exclude_c0_s14);
        4'd7: arch_wd_r4190_c0 = (direct_out_b2000067_c0_s14_use_e0_exclude_c0_s14);
        4'd8: arch_wd_r4190_c0 = (direct_out_b2000083_c0_s14_use_e0_exclude_c0_s14);
        4'd9: arch_wd_r4190_c0 = (direct_out_b2000114_c0_s14_use_e0_exclude_c0_s14);
        4'd10: arch_wd_r4190_c0 = (direct_out_b2000116_c0_s14_use_e0_exclude_c0_s14);
        4'd11: arch_wd_r4190_c0 = (direct_out_b2000118_c0_s18_use_e0_exclude_c0_s18);
        4'd12: arch_wd_r4190_c0 = (direct_out_b2000119_c0_s14_use_e0_exclude_c0_s14);
        default: arch_wd_r4190_c0 = 'bx;
    endcase
end
wire arch_r4191_c0_we = ((((((((((((((((((((((((((((((blk2000002_r0_live && blk2000002_r0_take_1) || (blk2000026_r0_live && blk2000026_r0_c0_commit)) || blk2000028_r0_live) || (((((((((((((((((blk2000029_r0_live && blk2000029_r0_take_1) || (blk2000048_r0_live && blk2000048_r0_take_1)) || (blk2000054_r0_live && blk2000054_r0_c1_active)) || blk2000057_r0_live) || (blk2000058_r0_live && blk2000058_r0_take_0)) || blk2000088_r0_live) || (blk2000089_r0_live && blk2000089_r0_take_0)) || (blk2000089_r0_live && blk2000089_r0_take_3)) || (blk2000089_r0_live && blk2000089_r0_take_5)) || (blk2000098_r0_live && blk2000098_r0_take_1)) || (blk2000099_r0_live && blk2000099_r0_take_1)) || (blk2000103_r0_live && blk2000103_r0_take_1)) || (blk2000105_r0_live && blk2000105_r0_take_1)) || (blk2000112_r0_live && blk2000112_r0_c1_active)) || blk2000113_r0_live) || (blk2000120_r0_live && blk2000120_r0_c1_active)) || (blk2000124_r0_live && blk2000124_r0_c0_commit))) || (blk2000031_r0_live && blk2000031_r0_take_0)) || blk2000035_r0_live) || ((((((blk2000036_r0_live && blk2000036_r0_take_1) || (blk2000039_r0_live && blk2000039_r0_take_1)) || (blk2000072_r0_live && blk2000072_r0_take_2)) || (blk2000076_r0_live && blk2000076_r0_take_1)) || blk2000081_r0_live) || blk2000082_r0_live)) || (blk2000046_r0_live && blk2000046_r0_take_0)) || (blk2000047_r0_live && blk2000047_r0_take_1)) || (blk2000050_r0_live && blk2000050_r0_take_1)) || (blk2000052_r0_live && blk2000052_r0_take_1)) || blk2000053_r0_live) || (blk2000055_r0_live && blk2000055_r0_c0_commit)) || blk2000056_r0_live) || blk2000059_r0_live) || blk2000062_r0_live) || (blk2000064_r0_live && blk2000064_r0_c5_active)) || blk2000065_r0_live) || blk2000067_r0_live) || blk2000068_r0_live) || blk2000084_r0_live) || (blk2000085_r0_live && blk2000085_r0_take_1)) || blk2000087_r0_live) || blk2000107_r0_live) || blk2000108_r0_live) || (blk2000109_r0_live && blk2000109_r0_take_1)) || blk2000114_r0_live) || blk2000116_r0_live) || blk2000118_r0_live) || blk2000119_r0_live);
wire [4:0] arch_wsel_1;
assign arch_wsel_1[0] = ((blk2000026_r0_live && (blk2000026_r0_c0_commit))) || ((blk2000029_r0_live && (blk2000029_r0_take_1)) || (blk2000048_r0_live && (blk2000048_r0_take_1)) || (blk2000054_r0_live && (blk2000054_r0_c1_active)) || (blk2000057_r0_live && (blk2000057_r0_live)) || (blk2000058_r0_live && (blk2000058_r0_take_0)) || (blk2000088_r0_live && (blk2000088_r0_live)) || (blk2000089_r0_live && (blk2000089_r0_take_0)) || (blk2000089_r0_live && (blk2000089_r0_take_3)) || (blk2000089_r0_live && (blk2000089_r0_take_5)) || (blk2000098_r0_live && (blk2000098_r0_take_1)) || (blk2000099_r0_live && (blk2000099_r0_take_1)) || (blk2000103_r0_live && (blk2000103_r0_take_1)) || (blk2000105_r0_live && (blk2000105_r0_take_1)) || (blk2000112_r0_live && (blk2000112_r0_c1_active)) || (blk2000113_r0_live && (blk2000113_r0_live)) || (blk2000120_r0_live && (blk2000120_r0_c1_active)) || (blk2000124_r0_live && (blk2000124_r0_c0_commit))) || ((blk2000035_r0_live && (blk2000035_r0_live))) || ((blk2000046_r0_live && (blk2000046_r0_take_0))) || ((blk2000050_r0_live && (blk2000050_r0_take_1))) || ((blk2000053_r0_live && (blk2000053_r0_live))) || ((blk2000056_r0_live && (blk2000056_r0_live))) || ((blk2000062_r0_live && (blk2000062_r0_live))) || ((blk2000065_r0_live && (blk2000065_r0_live))) || ((blk2000068_r0_live && (blk2000068_r0_live))) || ((blk2000085_r0_live && (blk2000085_r0_take_1))) || ((blk2000107_r0_live && (blk2000107_r0_live))) || ((blk2000109_r0_live && (blk2000109_r0_take_1))) || ((blk2000116_r0_live && (blk2000116_r0_live))) || ((blk2000119_r0_live && (blk2000119_r0_live)));
assign arch_wsel_1[1] = ((blk2000028_r0_live && (blk2000028_r0_live))) || ((blk2000029_r0_live && (blk2000029_r0_take_1)) || (blk2000048_r0_live && (blk2000048_r0_take_1)) || (blk2000054_r0_live && (blk2000054_r0_c1_active)) || (blk2000057_r0_live && (blk2000057_r0_live)) || (blk2000058_r0_live && (blk2000058_r0_take_0)) || (blk2000088_r0_live && (blk2000088_r0_live)) || (blk2000089_r0_live && (blk2000089_r0_take_0)) || (blk2000089_r0_live && (blk2000089_r0_take_3)) || (blk2000089_r0_live && (blk2000089_r0_take_5)) || (blk2000098_r0_live && (blk2000098_r0_take_1)) || (blk2000099_r0_live && (blk2000099_r0_take_1)) || (blk2000103_r0_live && (blk2000103_r0_take_1)) || (blk2000105_r0_live && (blk2000105_r0_take_1)) || (blk2000112_r0_live && (blk2000112_r0_c1_active)) || (blk2000113_r0_live && (blk2000113_r0_live)) || (blk2000120_r0_live && (blk2000120_r0_c1_active)) || (blk2000124_r0_live && (blk2000124_r0_c0_commit))) || ((blk2000036_r0_live && (blk2000036_r0_take_1)) || (blk2000039_r0_live && (blk2000039_r0_take_1)) || (blk2000072_r0_live && (blk2000072_r0_take_2)) || (blk2000076_r0_live && (blk2000076_r0_take_1)) || (blk2000081_r0_live && (blk2000081_r0_live)) || (blk2000082_r0_live && (blk2000082_r0_live))) || ((blk2000046_r0_live && (blk2000046_r0_take_0))) || ((blk2000052_r0_live && (blk2000052_r0_take_1))) || ((blk2000053_r0_live && (blk2000053_r0_live))) || ((blk2000059_r0_live && (blk2000059_r0_live))) || ((blk2000062_r0_live && (blk2000062_r0_live))) || ((blk2000067_r0_live && (blk2000067_r0_live))) || ((blk2000068_r0_live && (blk2000068_r0_live))) || ((blk2000087_r0_live && (blk2000087_r0_live))) || ((blk2000107_r0_live && (blk2000107_r0_live))) || ((blk2000114_r0_live && (blk2000114_r0_live))) || ((blk2000116_r0_live && (blk2000116_r0_live)));
assign arch_wsel_1[2] = ((blk2000031_r0_live && (blk2000031_r0_take_0))) || ((blk2000035_r0_live && (blk2000035_r0_live))) || ((blk2000036_r0_live && (blk2000036_r0_take_1)) || (blk2000039_r0_live && (blk2000039_r0_take_1)) || (blk2000072_r0_live && (blk2000072_r0_take_2)) || (blk2000076_r0_live && (blk2000076_r0_take_1)) || (blk2000081_r0_live && (blk2000081_r0_live)) || (blk2000082_r0_live && (blk2000082_r0_live))) || ((blk2000046_r0_live && (blk2000046_r0_take_0))) || ((blk2000055_r0_live && (blk2000055_r0_c0_commit))) || ((blk2000056_r0_live && (blk2000056_r0_live))) || ((blk2000059_r0_live && (blk2000059_r0_live))) || ((blk2000062_r0_live && (blk2000062_r0_live))) || ((blk2000084_r0_live && (blk2000084_r0_live))) || ((blk2000085_r0_live && (blk2000085_r0_take_1))) || ((blk2000087_r0_live && (blk2000087_r0_live))) || ((blk2000107_r0_live && (blk2000107_r0_live))) || ((blk2000118_r0_live && (blk2000118_r0_live))) || ((blk2000119_r0_live && (blk2000119_r0_live)));
assign arch_wsel_1[3] = ((blk2000047_r0_live && (blk2000047_r0_take_1))) || ((blk2000050_r0_live && (blk2000050_r0_take_1))) || ((blk2000052_r0_live && (blk2000052_r0_take_1))) || ((blk2000053_r0_live && (blk2000053_r0_live))) || ((blk2000055_r0_live && (blk2000055_r0_c0_commit))) || ((blk2000056_r0_live && (blk2000056_r0_live))) || ((blk2000059_r0_live && (blk2000059_r0_live))) || ((blk2000062_r0_live && (blk2000062_r0_live))) || ((blk2000108_r0_live && (blk2000108_r0_live))) || ((blk2000109_r0_live && (blk2000109_r0_take_1))) || ((blk2000114_r0_live && (blk2000114_r0_live))) || ((blk2000116_r0_live && (blk2000116_r0_live))) || ((blk2000118_r0_live && (blk2000118_r0_live))) || ((blk2000119_r0_live && (blk2000119_r0_live)));
assign arch_wsel_1[4] = ((blk2000064_r0_live && (blk2000064_r0_c5_active))) || ((blk2000065_r0_live && (blk2000065_r0_live))) || ((blk2000067_r0_live && (blk2000067_r0_live))) || ((blk2000068_r0_live && (blk2000068_r0_live))) || ((blk2000084_r0_live && (blk2000084_r0_live))) || ((blk2000085_r0_live && (blk2000085_r0_take_1))) || ((blk2000087_r0_live && (blk2000087_r0_live))) || ((blk2000107_r0_live && (blk2000107_r0_live))) || ((blk2000108_r0_live && (blk2000108_r0_live))) || ((blk2000109_r0_live && (blk2000109_r0_take_1))) || ((blk2000114_r0_live && (blk2000114_r0_live))) || ((blk2000116_r0_live && (blk2000116_r0_live))) || ((blk2000118_r0_live && (blk2000118_r0_live))) || ((blk2000119_r0_live && (blk2000119_r0_live)));
reg [31:0] arch_wd_r4191_c0;
always @* begin
    case (arch_wsel_1)
        5'd0: arch_wd_r4191_c0 = (32'd1);
        5'd1: arch_wd_r4191_c0 = (32'd0);
        5'd2: arch_wd_r4191_c0 = (32'd0);
        5'd3: arch_wd_r4191_c0 = (32'sd0);
        5'd4: arch_wd_r4191_c0 = ({{31{1'b0}}, arch_r5745});
        5'd5: arch_wd_r4191_c0 = (32'd0);
        5'd6: arch_wd_r4191_c0 = (32'sd1);
        5'd7: arch_wd_r4191_c0 = (32'd0);
        5'd8: arch_wd_r4191_c0 = (32'd0);
        5'd9: arch_wd_r4191_c0 = (arch_r5805);
        5'd10: arch_wd_r4191_c0 = (32'd0);
        5'd11: arch_wd_r4191_c0 = (phi_resize_b53_r4547_to_b60_e0_use_e0);
        5'd12: arch_wd_r4191_c0 = (32'd0);
        5'd13: arch_wd_r4191_c0 = (phi_resize_b56_r4547_to_b60_e0_use_e0);
        5'd14: arch_wd_r4191_c0 = (32'd0);
        5'd15: arch_wd_r4191_c0 = (phi_resize_b62_r4547_to_b60_e0_use_e0);
        5'd16: arch_wd_r4191_c0 = ({{31{1'b0}}, arch_r5635});
        5'd17: arch_wd_r4191_c0 = (32'd1);
        5'd18: arch_wd_r4191_c0 = (32'd1);
        5'd19: arch_wd_r4191_c0 = (32'd0);
        5'd20: arch_wd_r4191_c0 = ({{31{1'b0}}, arch_r4668});
        5'd21: arch_wd_r4191_c0 = (32'd0);
        5'd22: arch_wd_r4191_c0 = (32'd0);
        5'd23: arch_wd_r4191_c0 = (32'd0);
        5'd24: arch_wd_r4191_c0 = (32'd0);
        5'd25: arch_wd_r4191_c0 = (32'd0);
        5'd26: arch_wd_r4191_c0 = (32'd1);
        5'd27: arch_wd_r4191_c0 = (32'd1);
        5'd28: arch_wd_r4191_c0 = (32'd1);
        5'd29: arch_wd_r4191_c0 = (32'd1);
        default: arch_wd_r4191_c0 = 'bx;
    endcase
end
wire arch_r4192_c0_we = ((blk2000120_r0_live && blk2000120_commit[0]) || (blk2000124_r0_live && blk2000124_r0_c0_commit));
reg [31:0] arch_wd_r4192_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4192_c0 = (direct_out_b2000120_c0_s92_use_e0_exclude_c0_s92);
        ((blk2000124_r0_live && (blk2000124_r0_c0_commit))): arch_wd_r4192_c0 = (direct_out_b2000124_c0_s3_use_e0_exclude_c0_s3);
        default: arch_wd_r4192_c0 = 'bx;
    endcase
end
wire arch_r4193_c0_we = (blk2000120_r0_live && blk2000120_commit[0]);
wire arch_r4194_c0_we = (blk2000120_r0_live && blk2000120_commit[0]);
wire arch_r4195_c0_we = (blk2000120_r0_live && blk2000120_commit[0]);
wire arch_r4196_c0_we = (blk2000120_r0_live && blk2000120_commit[0]);
wire arch_r4197_c0_we = (blk2000120_r0_live && blk2000120_commit[0]);
wire arch_r4198_c0_we = (blk2000120_r0_live && blk2000120_commit[0]);
wire arch_r4199_c0_we = (blk2000120_r0_live && blk2000120_commit[0]);
wire arch_r4200_c0_we = (((((((blk2000084_r0_live || ((((((((blk2000085_r0_live && blk2000085_r0_take_1) || (blk2000089_r0_live && blk2000089_r0_take_0)) || (blk2000089_r0_live && blk2000089_r0_take_3)) || (blk2000089_r0_live && blk2000089_r0_take_5)) || (blk2000098_r0_live && blk2000098_r0_take_1)) || (blk2000099_r0_live && blk2000099_r0_take_1)) || (blk2000103_r0_live && blk2000103_r0_take_1)) || (blk2000109_r0_live && blk2000109_r0_take_1))) || blk2000087_r0_live) || (blk2000112_r0_live && blk2000112_r0_c1_active)) || blk2000114_r0_live) || blk2000116_r0_live) || blk2000118_r0_live) || blk2000119_r0_live);
reg arch_wd_r4200_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000084_r0_live && (blk2000084_r0_live))): arch_wd_r4200_c0 = (arch_r4214);
        ((blk2000085_r0_live && (blk2000085_r0_take_1)) || (blk2000089_r0_live && (blk2000089_r0_take_0)) || (blk2000089_r0_live && (blk2000089_r0_take_3)) || (blk2000089_r0_live && (blk2000089_r0_take_5)) || (blk2000098_r0_live && (blk2000098_r0_take_1)) || (blk2000099_r0_live && (blk2000099_r0_take_1)) || (blk2000103_r0_live && (blk2000103_r0_take_1)) || (blk2000109_r0_live && (blk2000109_r0_take_1))): arch_wd_r4200_c0 = (1'd0);
        ((blk2000087_r0_live && (blk2000087_r0_live))): arch_wd_r4200_c0 = (direct_out_b2000087_c0_s1_use_e0_exclude_c0_s1);
        ((blk2000112_r0_live && (blk2000112_r0_c1_active))): arch_wd_r4200_c0 = (direct_out_b2000112_c1_s5_use_e1_exclude_c1_s5);
        ((blk2000114_r0_live && (blk2000114_r0_live))): arch_wd_r4200_c0 = (1'd0);
        ((blk2000116_r0_live && (blk2000116_r0_live))): arch_wd_r4200_c0 = (1'd1);
        ((blk2000118_r0_live && (blk2000118_r0_live))): arch_wd_r4200_c0 = (1'd1);
        ((blk2000119_r0_live && (blk2000119_r0_live))): arch_wd_r4200_c0 = (1'd1);
        default: arch_wd_r4200_c0 = 'bx;
    endcase
end
wire arch_r4202_c0_we = (((blk2000105_r0_live && blk2000105_r0_take_1) || (blk2000112_r0_live && blk2000112_r0_c1_active)) || blk2000113_r0_live);
reg arch_wd_r4202_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000105_r0_live && (blk2000105_r0_take_1))): arch_wd_r4202_c0 = (1'd0);
        ((blk2000112_r0_live && (blk2000112_r0_c1_active))): arch_wd_r4202_c0 = (direct_out_b2000112_c1_s1_use_e1_exclude_c1_s1);
        ((blk2000113_r0_live && (blk2000113_r0_live))): arch_wd_r4202_c0 = (1'd1);
        default: arch_wd_r4202_c0 = 'bx;
    endcase
end
wire arch_r4203_c0_we = (((((blk2000105_r0_live && blk2000105_r0_take_1) || blk2000113_r0_live) || blk2000108_r0_live) || (blk2000109_r0_live && blk2000109_r0_take_1)) || (blk2000112_r0_live && blk2000112_r0_c1_active));
reg arch_wd_r4203_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000105_r0_live && (blk2000105_r0_take_1)) || (blk2000113_r0_live && (blk2000113_r0_live))): arch_wd_r4203_c0 = (1'd1);
        ((blk2000108_r0_live && (blk2000108_r0_live))): arch_wd_r4203_c0 = (1'd0);
        ((blk2000109_r0_live && (blk2000109_r0_take_1))): arch_wd_r4203_c0 = (1'd1);
        ((blk2000112_r0_live && (blk2000112_r0_c1_active))): arch_wd_r4203_c0 = (direct_out_b2000112_c1_s3_use_e1_exclude_c1_s3);
        default: arch_wd_r4203_c0 = 'bx;
    endcase
end
wire arch_r4204_c0_we = ((((blk2000043_r0_live && blk2000043_commit[0]) || blk2000084_r0_live) || blk2000118_r0_live) || (blk2000120_r0_live && blk2000120_commit[0]));
reg [3:0] arch_wd_r4204_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000043_r0_live && (blk2000043_commit[0]))): arch_wd_r4204_c0 = (direct_out_b2000043_c0_s26_use_e0_exclude_c0_s26);
        ((blk2000084_r0_live && (blk2000084_r0_live))): arch_wd_r4204_c0 = (direct_out_b2000084_c0_s3_use_e0_exclude_c0_s3);
        ((blk2000118_r0_live && (blk2000118_r0_live))): arch_wd_r4204_c0 = (direct_out_b2000118_c0_s20_use_e0_exclude_c0_s20);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4204_c0 = (direct_out_b2000120_c0_s91_use_e0_exclude_c0_s91);
        default: arch_wd_r4204_c0 = 'bx;
    endcase
end
wire arch_r4205_c0_we = ((((blk2000043_r0_live && blk2000043_commit[0]) || blk2000084_r0_live) || blk2000118_r0_live) || (blk2000120_r0_live && blk2000120_commit[0]));
reg [31:0] arch_wd_r4205_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000043_r0_live && (blk2000043_commit[0]))): arch_wd_r4205_c0 = (direct_out_b2000043_c0_s20_use_e0_exclude_c0_s20);
        ((blk2000084_r0_live && (blk2000084_r0_live))): arch_wd_r4205_c0 = (direct_out_b2000084_c0_s4_use_e0_exclude_c0_s4);
        ((blk2000118_r0_live && (blk2000118_r0_live))): arch_wd_r4205_c0 = (direct_out_b2000118_c0_s21_use_e0_exclude_c0_s21);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4205_c0 = (direct_out_b2000120_c0_s93_use_e0_exclude_c0_s93);
        default: arch_wd_r4205_c0 = 'bx;
    endcase
end
wire arch_r4206_c0_we = (blk2000084_r0_live || blk2000118_r0_live);
reg [3:0] arch_wd_r4206_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000084_r0_live && (blk2000084_r0_live))): arch_wd_r4206_c0 = (direct_out_b2000084_c0_s2_use_e0_exclude_c0_s2);
        ((blk2000118_r0_live && (blk2000118_r0_live))): arch_wd_r4206_c0 = (direct_out_b2000118_c0_s19_use_e0_exclude_c0_s19);
        default: arch_wd_r4206_c0 = 'bx;
    endcase
end
wire arch_r4207_c0_we = (((blk2000084_r0_live || blk2000088_r0_live) || blk2000118_r0_live) || (blk2000120_r0_live && blk2000120_commit[0]));
reg [31:0] arch_wd_r4207_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000084_r0_live && (blk2000084_r0_live))): arch_wd_r4207_c0 = (direct_out_b2000084_c0_s5_use_e0_exclude_c0_s5);
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4207_c0 = (direct_out_b2000088_c0_s6_use_e0_exclude_c0_s6);
        ((blk2000118_r0_live && (blk2000118_r0_live))): arch_wd_r4207_c0 = (direct_out_b2000118_c0_s22_use_e0_exclude_c0_s22);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4207_c0 = (direct_out_b2000120_c0_s17_use_e0_exclude_c0_s17);
        default: arch_wd_r4207_c0 = 'bx;
    endcase
end
wire arch_r4208_c0_we = ((((blk2000084_r0_live || blk2000088_r0_live) || (blk2000112_r0_live && blk2000112_r0_c1_active)) || blk2000118_r0_live) || (blk2000120_r0_live && blk2000120_commit[0]));
reg [31:0] arch_wd_r4208_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000084_r0_live && (blk2000084_r0_live))): arch_wd_r4208_c0 = (direct_out_b2000084_c0_s6_use_e0_exclude_c0_s6);
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4208_c0 = (direct_out_b2000088_c0_s37_use_e0_exclude_c0_s37);
        ((blk2000112_r0_live && (blk2000112_r0_c1_active))): arch_wd_r4208_c0 = (direct_out_b2000112_c1_s4_use_e1_exclude_c1_s4);
        ((blk2000118_r0_live && (blk2000118_r0_live))): arch_wd_r4208_c0 = (direct_out_b2000118_c0_s23_use_e0_exclude_c0_s23);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4208_c0 = (direct_out_b2000120_c0_s94_use_e0_exclude_c0_s94);
        default: arch_wd_r4208_c0 = 'bx;
    endcase
end
wire arch_r4209_c0_we = (((((blk2000084_r0_live || blk2000107_r0_live) || blk2000108_r0_live) || blk2000118_r0_live) || (blk2000120_r0_live && blk2000120_r0_c1_active)) || (blk2000124_r0_live && blk2000124_r0_c0_commit));
reg [31:0] arch_wd_r4209_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000084_r0_live && (blk2000084_r0_live))): arch_wd_r4209_c0 = (direct_out_b2000084_c0_s7_use_e0_exclude_c0_s7);
        ((blk2000107_r0_live && (blk2000107_r0_live))): arch_wd_r4209_c0 = (direct_out_b2000107_c0_s0_use_e0_exclude_c0_s0);
        ((blk2000108_r0_live && (blk2000108_r0_live))): arch_wd_r4209_c0 = (direct_out_b2000108_c0_s0_use_e0_exclude_c0_s0);
        ((blk2000118_r0_live && (blk2000118_r0_live))): arch_wd_r4209_c0 = (direct_out_b2000118_c0_s24_use_e0_exclude_c0_s24);
        ((blk2000120_r0_live && (blk2000120_r0_c1_active))): arch_wd_r4209_c0 = (direct_out_b2000120_c1_s0_use_e1_exclude_c1_s0);
        ((blk2000124_r0_live && (blk2000124_r0_c0_commit))): arch_wd_r4209_c0 = (direct_out_b2000124_c0_s54_use_e0_exclude_c0_s54);
        default: arch_wd_r4209_c0 = 'bx;
    endcase
end
wire arch_r4210_c0_we = ((((blk2000039_r0_live && blk2000039_commit[0]) || (((blk2000072_r0_live && blk2000072_r0_take_2) || (blk2000076_r0_live && blk2000076_r0_take_1)) || blk2000084_r0_live)) || blk2000081_r0_live) || blk2000082_r0_live);
reg arch_wd_r4210_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000039_r0_live && (blk2000039_commit[0]))): arch_wd_r4210_c0 = (1'd0);
        ((blk2000072_r0_live && (blk2000072_r0_take_2)) || (blk2000076_r0_live && (blk2000076_r0_take_1)) || (blk2000084_r0_live && (blk2000084_r0_live))): arch_wd_r4210_c0 = (1'd0);
        ((blk2000081_r0_live && (blk2000081_r0_live))): arch_wd_r4210_c0 = (direct_out_b2000081_c0_s5_use_e0_exclude_c0_s5);
        ((blk2000082_r0_live && (blk2000082_r0_live))): arch_wd_r4210_c0 = (direct_out_b2000082_c0_s5_use_e0_exclude_c0_s5);
        default: arch_wd_r4210_c0 = 'bx;
    endcase
end
wire arch_r4211_c0_we = (blk2000039_r0_live && blk2000039_commit[5]);
wire arch_r4212_c0_we = (blk2000039_r0_live && blk2000039_commit[2]);
wire arch_r4213_c0_we = (blk2000039_r0_live && blk2000039_commit[5]);
wire arch_r4215_c0_we = ((blk2000038_r0_live && blk2000038_commit[0]) || (((((blk2000089_r0_live && blk2000089_r0_take_0) || (blk2000089_r0_live && blk2000089_r0_take_3)) || (blk2000089_r0_live && blk2000089_r0_take_5)) || (blk2000098_r0_live && blk2000098_r0_take_1)) || (blk2000099_r0_live && blk2000099_r0_take_1)));
reg arch_wd_r4215_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000038_r0_live && (blk2000038_commit[0]))): arch_wd_r4215_c0 = (direct_out_b2000038_c0_s117_use_e0_exclude_c0_s117);
        ((blk2000089_r0_live && (blk2000089_r0_take_0)) || (blk2000089_r0_live && (blk2000089_r0_take_3)) || (blk2000089_r0_live && (blk2000089_r0_take_5)) || (blk2000098_r0_live && (blk2000098_r0_take_1)) || (blk2000099_r0_live && (blk2000099_r0_take_1))): arch_wd_r4215_c0 = (1'd0);
        default: arch_wd_r4215_c0 = 'bx;
    endcase
end
wire arch_r4216_c0_we = ((blk2000038_r0_live && blk2000038_commit[0]) || (blk2000098_r0_live && blk2000098_r0_take_1));
reg [2:0] arch_wd_r4216_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000038_r0_live && (blk2000038_commit[0]))): arch_wd_r4216_c0 = (direct_out_b2000038_c0_s116_use_e0_exclude_c0_s116);
        ((blk2000098_r0_live && (blk2000098_r0_take_1))): arch_wd_r4216_c0 = (3'd0);
        default: arch_wd_r4216_c0 = 'bx;
    endcase
end
wire arch_r4217_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4218_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4219_c0_we = ((((((blk2000038_r0_live && blk2000038_commit[0]) || ((blk2000089_r0_live && blk2000089_r0_take_0) || (blk2000089_r0_live && blk2000089_r0_take_5))) || (((blk2000089_r0_live && blk2000089_r0_take_3) || (blk2000098_r0_live && blk2000098_r0_take_1)) || (blk2000099_r0_live && blk2000099_r0_take_1))) || blk2000116_r0_live) || blk2000118_r0_live) || blk2000119_r0_live);
reg arch_wd_r4219_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000038_r0_live && (blk2000038_commit[0]))): arch_wd_r4219_c0 = (direct_out_b2000038_c0_s125_use_e0_exclude_c0_s125);
        ((blk2000089_r0_live && (blk2000089_r0_take_0)) || (blk2000089_r0_live && (blk2000089_r0_take_5))): arch_wd_r4219_c0 = (1'd1);
        ((blk2000089_r0_live && (blk2000089_r0_take_3)) || (blk2000098_r0_live && (blk2000098_r0_take_1)) || (blk2000099_r0_live && (blk2000099_r0_take_1))): arch_wd_r4219_c0 = (1'd1);
        ((blk2000116_r0_live && (blk2000116_r0_live))): arch_wd_r4219_c0 = (1'd0);
        ((blk2000118_r0_live && (blk2000118_r0_live))): arch_wd_r4219_c0 = (1'd1);
        ((blk2000119_r0_live && (blk2000119_r0_live))): arch_wd_r4219_c0 = (1'd1);
        default: arch_wd_r4219_c0 = 'bx;
    endcase
end
wire arch_r4220_c0_we = (((blk2000038_r0_live && blk2000038_commit[0]) || (blk2000039_r0_live && blk2000039_r0_take_1)) || blk2000082_r0_live);
reg [3:0] arch_wd_r4220_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000038_r0_live && (blk2000038_commit[0]))): arch_wd_r4220_c0 = (direct_out_b2000038_c0_s113_use_e0_exclude_c0_s113);
        ((blk2000039_r0_live && (blk2000039_r0_take_1))): arch_wd_r4220_c0 = (4'd15);
        ((blk2000082_r0_live && (blk2000082_r0_live))): arch_wd_r4220_c0 = (4'd5);
        default: arch_wd_r4220_c0 = 'bx;
    endcase
end
wire arch_r4221_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire [6:0] arch_wd_r4222_c0 = {{1{1'b0}}, arch_r4578};
wire arch_r4223_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4224_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4225_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4226_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4227_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4228_c0_we = (((blk2000038_r0_live && blk2000038_commit[0]) || (blk2000105_r0_live && blk2000105_r0_take_1)) || blk2000119_r0_live);
reg [7:0] arch_wd_r4228_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000038_r0_live && (blk2000038_commit[0]))): arch_wd_r4228_c0 = (direct_out_b2000038_c0_s0_use_e0_exclude_c0_s0);
        ((blk2000105_r0_live && (blk2000105_r0_take_1))): arch_wd_r4228_c0 = (8'd0);
        ((blk2000119_r0_live && (blk2000119_r0_live))): arch_wd_r4228_c0 = (8'd0);
        default: arch_wd_r4228_c0 = 'bx;
    endcase
end
wire arch_r4229_c0_we = (((blk2000046_r0_live && blk2000046_r0_take_0) || blk2000087_r0_live) || ((blk2000065_r0_live || blk2000067_r0_live) || blk2000068_r0_live));
reg [31:0] arch_wd_r4229_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000046_r0_live && (blk2000046_r0_take_0)) || (blk2000087_r0_live && (blk2000087_r0_live))): arch_wd_r4229_c0 = (arch_r4209);
        ((blk2000065_r0_live && (blk2000065_r0_live)) || (blk2000067_r0_live && (blk2000067_r0_live)) || (blk2000068_r0_live && (blk2000068_r0_live))): arch_wd_r4229_c0 = ({{24{1'b0}}, arch_r4301});
        default: arch_wd_r4229_c0 = 'bx;
    endcase
end
wire [6:0] arch_wd_r4230_c0 = {{1{1'b0}}, arch_r4586};
wire arch_r4231_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4232_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4233_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4234_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4235_c0_we = ((blk2000038_r0_live && blk2000038_commit[0]) || (((((blk2000089_r0_live && blk2000089_r0_take_0) || (blk2000089_r0_live && blk2000089_r0_take_3)) || (blk2000089_r0_live && blk2000089_r0_take_5)) || (blk2000098_r0_live && blk2000098_r0_take_1)) || (blk2000099_r0_live && blk2000099_r0_take_1)));
reg arch_wd_r4235_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000038_r0_live && (blk2000038_commit[0]))): arch_wd_r4235_c0 = (direct_out_b2000038_c0_s37_use_e0_exclude_c0_s37);
        ((blk2000089_r0_live && (blk2000089_r0_take_0)) || (blk2000089_r0_live && (blk2000089_r0_take_3)) || (blk2000089_r0_live && (blk2000089_r0_take_5)) || (blk2000098_r0_live && (blk2000098_r0_take_1)) || (blk2000099_r0_live && (blk2000099_r0_take_1))): arch_wd_r4235_c0 = (1'd0);
        default: arch_wd_r4235_c0 = 'bx;
    endcase
end
wire arch_r4236_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4237_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4238_c0_we = (blk2000035_r0_live || blk2000062_r0_live);
reg [7:0] arch_wd_r4238_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000035_r0_live && (blk2000035_r0_live))): arch_wd_r4238_c0 = (direct_out_b2000035_c0_s0_use_e0_exclude_c0_s0);
        ((blk2000062_r0_live && (blk2000062_r0_live))): arch_wd_r4238_c0 = (direct_out_b2000062_c0_s13_use_e0_exclude_c0_s13);
        default: arch_wd_r4238_c0 = 'bx;
    endcase
end
wire arch_r4239_c0_we = (blk2000064_r0_live && blk2000064_r0_c5_active);
wire arch_r4240_c0_we = (blk2000064_r0_live && blk2000064_r0_c5_active);
wire arch_r4241_c0_we = (blk2000053_r0_live || blk2000056_r0_live);
reg [15:0] arch_wd_r4241_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4241_c0 = (direct_out_b2000053_c0_s1_use_e0_exclude_c0_s1);
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4241_c0 = (direct_out_b2000056_c0_s1_use_e0_exclude_c0_s1);
        default: arch_wd_r4241_c0 = 'bx;
    endcase
end
wire arch_r4242_c0_we = (blk2000053_r0_live || blk2000056_r0_live);
reg [31:0] arch_wd_r4242_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4242_c0 = (direct_out_b2000053_c0_s15_use_e0_exclude_c0_s15);
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4242_c0 = (direct_out_b2000056_c0_s15_use_e0_exclude_c0_s15);
        default: arch_wd_r4242_c0 = 'bx;
    endcase
end
wire arch_r4243_c0_we = (blk2000053_r0_live || blk2000056_r0_live);
reg [31:0] arch_wd_r4243_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4243_c0 = (direct_out_b2000053_c0_s12_use_e0_exclude_c0_s12);
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4243_c0 = (direct_out_b2000056_c0_s12_use_e0_exclude_c0_s12);
        default: arch_wd_r4243_c0 = 'bx;
    endcase
end
wire arch_r4244_c0_we = ((blk2000053_r0_live || blk2000056_r0_live) || (blk2000064_r0_live && blk2000064_commit[0]));
reg arch_wd_r4244_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4244_c0 = (direct_out_b2000053_c0_s9_use_e0_exclude_c0_s9);
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4244_c0 = (direct_out_b2000056_c0_s9_use_e0_exclude_c0_s9);
        ((blk2000064_r0_live && (blk2000064_commit[0]))): arch_wd_r4244_c0 = (1'd1);
        default: arch_wd_r4244_c0 = 'bx;
    endcase
end
wire arch_r4245_c0_we = (blk2000053_r0_live || blk2000056_r0_live);
reg [15:0] arch_wd_r4245_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4245_c0 = (direct_out_b2000053_c0_s2_use_e0_exclude_c0_s2);
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4245_c0 = (direct_out_b2000056_c0_s2_use_e0_exclude_c0_s2);
        default: arch_wd_r4245_c0 = 'bx;
    endcase
end
wire arch_r4246_c0_we = (((blk2000034_r0_live && blk2000034_r0_take_1) || blk2000053_r0_live) || blk2000056_r0_live);
reg arch_wd_r4246_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000034_r0_live && (blk2000034_r0_take_1))): arch_wd_r4246_c0 = (1'd1);
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4246_c0 = (arch_r5806);
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4246_c0 = (arch_r5755);
        default: arch_wd_r4246_c0 = 'bx;
    endcase
end
wire arch_r4247_c0_we = ((blk2000053_r0_live || blk2000056_r0_live) || blk2000063_r0_live);
reg [8:0] arch_wd_r4247_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4247_c0 = (9'd0);
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4247_c0 = (9'd0);
        ((blk2000063_r0_live && (blk2000063_r0_live))): arch_wd_r4247_c0 = (direct_out_b2000063_c0_s17_use_e0_exclude_c0_s17);
        default: arch_wd_r4247_c0 = 'bx;
    endcase
end
wire arch_r4248_c0_we = ((blk2000053_r0_live || blk2000056_r0_live) || (blk2000058_r0_live && blk2000058_r0_take_0));
reg arch_wd_r4248_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4248_c0 = (arch_r5806);
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4248_c0 = (arch_r5755);
        ((blk2000058_r0_live && (blk2000058_r0_take_0))): arch_wd_r4248_c0 = (arch_r5715);
        default: arch_wd_r4248_c0 = 'bx;
    endcase
end
wire arch_r4249_c0_we = ((((blk2000053_r0_live || blk2000056_r0_live) || (blk2000058_r0_live && blk2000058_r0_take_0)) || blk2000059_r0_live) || blk2000062_r0_live);
reg [3:0] arch_wd_r4249_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4249_c0 = (4'd8);
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4249_c0 = (4'd8);
        ((blk2000058_r0_live && (blk2000058_r0_take_0))): arch_wd_r4249_c0 = (4'd0);
        ((blk2000059_r0_live && (blk2000059_r0_live))): arch_wd_r4249_c0 = (4'd8);
        ((blk2000062_r0_live && (blk2000062_r0_live))): arch_wd_r4249_c0 = (direct_out_b2000062_c0_s1_use_e0_exclude_c0_s1);
        default: arch_wd_r4249_c0 = 'bx;
    endcase
end
wire arch_r4250_c0_we = (blk2000056_r0_live || blk2000057_r0_live);
reg [31:0] arch_wd_r4250_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4250_c0 = (32'd1);
        ((blk2000057_r0_live && (blk2000057_r0_live))): arch_wd_r4250_c0 = (direct_out_b2000057_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4250_c0 = 'bx;
    endcase
end
wire arch_r4251_c0_we = (blk2000028_r0_live || (blk2000054_r0_live && blk2000054_r0_c1_active));
reg [31:0] arch_wd_r4251_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000028_r0_live && (blk2000028_r0_live))): arch_wd_r4251_c0 = (direct_out_b2000028_c0_s0_use_e0_exclude_c0_s0);
        ((blk2000054_r0_live && (blk2000054_r0_c1_active))): arch_wd_r4251_c0 = (direct_out_b2000054_c1_s136_use_e1_exclude_c1_s136);
        default: arch_wd_r4251_c0 = 'bx;
    endcase
end
wire arch_r4252_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4253_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4254_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4255_c0_we = (((((blk2000048_r0_live && blk2000048_r0_take_1) || ((blk2000050_r0_live && blk2000050_r0_take_1) || (blk2000054_r0_live && blk2000054_r0_c1_active))) || (blk2000052_r0_live && blk2000052_r0_take_1)) || blk2000053_r0_live) || (blk2000055_r0_live && blk2000055_r0_c0_commit));
reg arch_wd_r4255_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000048_r0_live && (blk2000048_r0_take_1))): arch_wd_r4255_c0 = (1'd0);
        ((blk2000050_r0_live && (blk2000050_r0_take_1)) || (blk2000054_r0_live && (blk2000054_r0_c1_active))): arch_wd_r4255_c0 = (1'd1);
        ((blk2000052_r0_live && (blk2000052_r0_take_1))): arch_wd_r4255_c0 = (1'd1);
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4255_c0 = (1'd0);
        ((blk2000055_r0_live && (blk2000055_r0_c0_commit))): arch_wd_r4255_c0 = (1'd0);
        default: arch_wd_r4255_c0 = 'bx;
    endcase
end
wire arch_r4256_c0_we = (((((((((((((((((((((((((((((((((((((blk2000028_r0_live || (blk2000029_r0_live && blk2000029_r0_take_1)) || (blk2000031_r0_live && blk2000031_r0_take_0)) || blk2000035_r0_live) || (((blk2000036_r0_live && blk2000036_r0_take_1) || (blk2000048_r0_live && blk2000048_r0_take_1)) || (blk2000050_r0_live && blk2000050_r0_take_1))) || (blk2000039_r0_live && blk2000039_commit[0])) || (blk2000046_r0_live && blk2000046_r0_take_0)) || (blk2000047_r0_live && blk2000047_r0_take_1)) || (blk2000052_r0_live && blk2000052_r0_take_1)) || blk2000053_r0_live) || (blk2000054_r0_live && blk2000054_r0_c1_active)) || (blk2000055_r0_live && blk2000055_r0_c0_commit)) || blk2000056_r0_live) || blk2000057_r0_live) || (blk2000058_r0_live && blk2000058_r0_take_0)) || blk2000059_r0_live) || blk2000062_r0_live) || (blk2000064_r0_live && blk2000064_r0_c5_active)) || blk2000065_r0_live) || blk2000067_r0_live) || blk2000068_r0_live) || ((((blk2000072_r0_live && blk2000072_r0_take_2) || (blk2000076_r0_live && blk2000076_r0_take_1)) || blk2000081_r0_live) || blk2000082_r0_live)) || blk2000084_r0_live) || (((((blk2000085_r0_live && blk2000085_r0_take_1) || (blk2000098_r0_live && blk2000098_r0_take_1)) || (blk2000099_r0_live && blk2000099_r0_take_1)) || (blk2000103_r0_live && blk2000103_r0_take_1)) || (blk2000109_r0_live && blk2000109_r0_take_1))) || blk2000087_r0_live) || blk2000088_r0_live) || (((blk2000089_r0_live && blk2000089_r0_take_0) || (blk2000089_r0_live && blk2000089_r0_take_3)) || (blk2000089_r0_live && blk2000089_r0_take_5))) || (blk2000105_r0_live && blk2000105_r0_take_1)) || blk2000107_r0_live) || blk2000108_r0_live) || (blk2000112_r0_live && blk2000112_r0_c1_active)) || blk2000113_r0_live) || blk2000114_r0_live) || blk2000116_r0_live) || blk2000118_r0_live) || blk2000119_r0_live) || (blk2000120_r0_live && blk2000120_commit[0])) || (blk2000124_r0_live && blk2000124_r0_c0_commit));
reg [3:0] arch_wd_r4256_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000028_r0_live && (blk2000028_r0_live))): arch_wd_r4256_c0 = (phi_resize_b28_r4612_to_b60_e0_use_e0);
        ((blk2000029_r0_live && (blk2000029_r0_take_1))): arch_wd_r4256_c0 = (4'd2);
        ((blk2000031_r0_live && (blk2000031_r0_take_0))): arch_wd_r4256_c0 = ({{2{1'b0}}, arch_r5746});
        ((blk2000035_r0_live && (blk2000035_r0_live))): arch_wd_r4256_c0 = (phi_resize_b35_r4612_to_b60_e0_use_e0);
        ((blk2000036_r0_live && (blk2000036_r0_take_1)) || (blk2000048_r0_live && (blk2000048_r0_take_1)) || (blk2000050_r0_live && (blk2000050_r0_take_1))): arch_wd_r4256_c0 = (4'd0);
        ((blk2000039_r0_live && (blk2000039_commit[0]))): arch_wd_r4256_c0 = (4'd9);
        ((blk2000046_r0_live && (blk2000046_r0_take_0))): arch_wd_r4256_c0 = (4'd0);
        ((blk2000047_r0_live && (blk2000047_r0_take_1))): arch_wd_r4256_c0 = (4'd15);
        ((blk2000052_r0_live && (blk2000052_r0_take_1))): arch_wd_r4256_c0 = (4'd0);
        ((blk2000053_r0_live && (blk2000053_r0_live))): arch_wd_r4256_c0 = (phi_resize_b53_r4612_to_b60_e0_use_e0);
        ((blk2000054_r0_live && (blk2000054_r0_c1_active))): arch_wd_r4256_c0 = (phi_resize_b54_r4612_to_b60_e1_use_e1);
        ((blk2000055_r0_live && (blk2000055_r0_c0_commit))): arch_wd_r4256_c0 = (4'd0);
        ((blk2000056_r0_live && (blk2000056_r0_live))): arch_wd_r4256_c0 = (phi_resize_b56_r4612_to_b60_e0_use_e0);
        ((blk2000057_r0_live && (blk2000057_r0_live))): arch_wd_r4256_c0 = (4'd3);
        ((blk2000058_r0_live && (blk2000058_r0_take_0))): arch_wd_r4256_c0 = ({{1{1'b0}}, arch_r5706});
        ((blk2000059_r0_live && (blk2000059_r0_live))): arch_wd_r4256_c0 = (4'd4);
        ((blk2000062_r0_live && (blk2000062_r0_live))): arch_wd_r4256_c0 = (phi_resize_b62_r4612_to_b60_e0_use_e0);
        ((blk2000064_r0_live && (blk2000064_r0_c5_active))): arch_wd_r4256_c0 = ({{1{1'b0}}, arch_r5637});
        ((blk2000065_r0_live && (blk2000065_r0_live))): arch_wd_r4256_c0 = (4'd0);
        ((blk2000067_r0_live && (blk2000067_r0_live))): arch_wd_r4256_c0 = (4'd0);
        ((blk2000068_r0_live && (blk2000068_r0_live))): arch_wd_r4256_c0 = (4'd8);
        ((blk2000072_r0_live && (blk2000072_r0_take_2)) || (blk2000076_r0_live && (blk2000076_r0_take_1)) || (blk2000081_r0_live && (blk2000081_r0_live)) || (blk2000082_r0_live && (blk2000082_r0_live))): arch_wd_r4256_c0 = (4'd9);
        ((blk2000084_r0_live && (blk2000084_r0_live))): arch_wd_r4256_c0 = (direct_out_b2000084_c0_s8_use_e0_exclude_c0_s8);
        ((blk2000085_r0_live && (blk2000085_r0_take_1)) || (blk2000098_r0_live && (blk2000098_r0_take_1)) || (blk2000099_r0_live && (blk2000099_r0_take_1)) || (blk2000103_r0_live && (blk2000103_r0_take_1)) || (blk2000109_r0_live && (blk2000109_r0_take_1))): arch_wd_r4256_c0 = (4'd13);
        ((blk2000087_r0_live && (blk2000087_r0_live))): arch_wd_r4256_c0 = (4'd13);
        ((blk2000088_r0_live && (blk2000088_r0_live))): arch_wd_r4256_c0 = (direct_out_b2000088_c0_s38_use_e0_exclude_c0_s38);
        ((blk2000089_r0_live && (blk2000089_r0_take_0)) || (blk2000089_r0_live && (blk2000089_r0_take_3)) || (blk2000089_r0_live && (blk2000089_r0_take_5))): arch_wd_r4256_c0 = (4'd13);
        ((blk2000105_r0_live && (blk2000105_r0_take_1))): arch_wd_r4256_c0 = (4'd12);
        ((blk2000107_r0_live && (blk2000107_r0_live))): arch_wd_r4256_c0 = (4'd10);
        ((blk2000108_r0_live && (blk2000108_r0_live))): arch_wd_r4256_c0 = (4'd10);
        ((blk2000112_r0_live && (blk2000112_r0_c1_active))): arch_wd_r4256_c0 = (direct_out_b2000112_c1_s7_use_e1_exclude_c1_s7);
        ((blk2000113_r0_live && (blk2000113_r0_live))): arch_wd_r4256_c0 = (4'd12);
        ((blk2000114_r0_live && (blk2000114_r0_live))): arch_wd_r4256_c0 = (4'd0);
        ((blk2000116_r0_live && (blk2000116_r0_live))): arch_wd_r4256_c0 = (4'd0);
        ((blk2000118_r0_live && (blk2000118_r0_live))): arch_wd_r4256_c0 = (direct_out_b2000118_c0_s25_use_e0_exclude_c0_s25);
        ((blk2000119_r0_live && (blk2000119_r0_live))): arch_wd_r4256_c0 = (4'd0);
        ((blk2000120_r0_live && (blk2000120_commit[0]))): arch_wd_r4256_c0 = (direct_out_b2000120_c0_s95_use_e0_exclude_c0_s95);
        ((blk2000124_r0_live && (blk2000124_r0_c0_commit))): arch_wd_r4256_c0 = (direct_out_b2000124_c0_s55_use_e0_exclude_c0_s55);
        default: arch_wd_r4256_c0 = 'bx;
    endcase
end
wire arch_r4257_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4258_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4259_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4260_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4261_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4262_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4263_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4264_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4265_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4266_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4267_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4268_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4269_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4270_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4271_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4272_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4273_c0_we = (blk2000054_r0_live && blk2000054_r0_c1_active);
wire arch_r4301_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4310_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4317_c0_we = (blk2000038_r0_live && blk2000038_commit[0]);
wire arch_r4323_c0_we = (blk2000043_r0_live && blk2000043_commit[0]);
wire arch_r4326_c0_we = (blk2000043_r0_live && blk2000043_commit[1]);
wire arch_r4578_c0_we = (((((((((((((((((((((((((((((((((((((((((((((((((blk2000002_r0_live && blk2000002_r0_take_1) || (blk2000026_r0_live && blk2000026_r0_c0_commit)) || blk2000028_r0_live) || (blk2000029_r0_live && blk2000029_r0_take_1)) || (blk2000031_r0_live && blk2000031_r0_take_0)) || blk2000035_r0_live) || (blk2000036_r0_live && blk2000036_r0_take_1)) || (blk2000039_r0_live && blk2000039_r0_take_1)) || (blk2000046_r0_live && blk2000046_r0_take_0)) || (blk2000047_r0_live && blk2000047_r0_take_1)) || (blk2000048_r0_live && blk2000048_r0_take_1)) || (blk2000050_r0_live && blk2000050_r0_take_1)) || (blk2000052_r0_live && blk2000052_r0_take_1)) || blk2000053_r0_live) || (blk2000054_r0_live && blk2000054_r0_c1_active)) || (blk2000055_r0_live && blk2000055_r0_c0_commit)) || blk2000056_r0_live) || blk2000057_r0_live) || (blk2000058_r0_live && blk2000058_r0_take_0)) || blk2000059_r0_live) || blk2000062_r0_live) || (blk2000064_r0_live && blk2000064_r0_c5_active)) || (blk2000072_r0_live && blk2000072_r0_take_2)) || (blk2000076_r0_live && blk2000076_r0_take_1)) || blk2000081_r0_live) || blk2000082_r0_live) || blk2000084_r0_live) || (blk2000085_r0_live && blk2000085_r0_take_1)) || blk2000087_r0_live) || blk2000088_r0_live) || (blk2000089_r0_live && blk2000089_r0_take_0)) || (blk2000089_r0_live && blk2000089_r0_take_3)) || (blk2000089_r0_live && blk2000089_r0_take_5)) || (blk2000098_r0_live && blk2000098_r0_take_1)) || (blk2000099_r0_live && blk2000099_r0_take_1)) || (blk2000103_r0_live && blk2000103_r0_take_1)) || (blk2000105_r0_live && blk2000105_r0_take_1)) || blk2000107_r0_live) || blk2000108_r0_live) || (blk2000109_r0_live && blk2000109_r0_take_1)) || (blk2000112_r0_live && blk2000112_r0_c1_active)) || blk2000113_r0_live) || blk2000114_r0_live) || blk2000116_r0_live) || blk2000118_r0_live) || blk2000119_r0_live) || (blk2000120_r0_live && blk2000120_r0_c1_active)) || (blk2000124_r0_live && blk2000124_r0_c0_commit)) || (blk2000038_r0_live && blk2000038_commit[0]));
reg [5:0] arch_wd_r4578_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000002_r0_live && (blk2000002_r0_take_1)) || (blk2000026_r0_live && (blk2000026_r0_c0_commit)) || (blk2000028_r0_live && (blk2000028_r0_live)) || (blk2000029_r0_live && (blk2000029_r0_take_1)) || (blk2000031_r0_live && (blk2000031_r0_take_0)) || (blk2000035_r0_live && (blk2000035_r0_live)) || (blk2000036_r0_live && (blk2000036_r0_take_1)) || (blk2000039_r0_live && (blk2000039_r0_take_1)) || (blk2000046_r0_live && (blk2000046_r0_take_0)) || (blk2000047_r0_live && (blk2000047_r0_take_1)) || (blk2000048_r0_live && (blk2000048_r0_take_1)) || (blk2000050_r0_live && (blk2000050_r0_take_1)) || (blk2000052_r0_live && (blk2000052_r0_take_1)) || (blk2000053_r0_live && (blk2000053_r0_live)) || (blk2000054_r0_live && (blk2000054_r0_c1_active)) || (blk2000055_r0_live && (blk2000055_r0_c0_commit)) || (blk2000056_r0_live && (blk2000056_r0_live)) || (blk2000057_r0_live && (blk2000057_r0_live)) || (blk2000058_r0_live && (blk2000058_r0_take_0)) || (blk2000059_r0_live && (blk2000059_r0_live)) || (blk2000062_r0_live && (blk2000062_r0_live)) || (blk2000064_r0_live && (blk2000064_r0_c5_active)) || (blk2000072_r0_live && (blk2000072_r0_take_2)) || (blk2000076_r0_live && (blk2000076_r0_take_1)) || (blk2000081_r0_live && (blk2000081_r0_live)) || (blk2000082_r0_live && (blk2000082_r0_live)) || (blk2000084_r0_live && (blk2000084_r0_live)) || (blk2000085_r0_live && (blk2000085_r0_take_1)) || (blk2000087_r0_live && (blk2000087_r0_live)) || (blk2000088_r0_live && (blk2000088_r0_live)) || (blk2000089_r0_live && (blk2000089_r0_take_0)) || (blk2000089_r0_live && (blk2000089_r0_take_3)) || (blk2000089_r0_live && (blk2000089_r0_take_5)) || (blk2000098_r0_live && (blk2000098_r0_take_1)) || (blk2000099_r0_live && (blk2000099_r0_take_1)) || (blk2000103_r0_live && (blk2000103_r0_take_1)) || (blk2000105_r0_live && (blk2000105_r0_take_1)) || (blk2000107_r0_live && (blk2000107_r0_live)) || (blk2000108_r0_live && (blk2000108_r0_live)) || (blk2000109_r0_live && (blk2000109_r0_take_1)) || (blk2000112_r0_live && (blk2000112_r0_c1_active)) || (blk2000113_r0_live && (blk2000113_r0_live)) || (blk2000114_r0_live && (blk2000114_r0_live)) || (blk2000116_r0_live && (blk2000116_r0_live)) || (blk2000118_r0_live && (blk2000118_r0_live)) || (blk2000119_r0_live && (blk2000119_r0_live)) || (blk2000120_r0_live && (blk2000120_r0_c1_active)) || (blk2000124_r0_live && (blk2000124_r0_c0_commit))): arch_wd_r4578_c0 = (arch_r4222[5:0]);
        ((blk2000038_r0_live && (blk2000038_commit[0]))): arch_wd_r4578_c0 = (direct_out_b2000038_c0_s10_use_e0_exclude_c0_s10);
        default: arch_wd_r4578_c0 = 'bx;
    endcase
end
wire arch_r4586_c0_we = (((((((((((((((((((((((((((((((((((((((((((((((((blk2000002_r0_live && blk2000002_r0_take_1) || (blk2000026_r0_live && blk2000026_r0_c0_commit)) || blk2000028_r0_live) || (blk2000029_r0_live && blk2000029_r0_take_1)) || (blk2000031_r0_live && blk2000031_r0_take_0)) || blk2000035_r0_live) || (blk2000036_r0_live && blk2000036_r0_take_1)) || (blk2000039_r0_live && blk2000039_r0_take_1)) || (blk2000046_r0_live && blk2000046_r0_take_0)) || (blk2000047_r0_live && blk2000047_r0_take_1)) || (blk2000048_r0_live && blk2000048_r0_take_1)) || (blk2000050_r0_live && blk2000050_r0_take_1)) || (blk2000052_r0_live && blk2000052_r0_take_1)) || blk2000053_r0_live) || (blk2000054_r0_live && blk2000054_r0_c1_active)) || (blk2000055_r0_live && blk2000055_r0_c0_commit)) || blk2000056_r0_live) || blk2000057_r0_live) || (blk2000058_r0_live && blk2000058_r0_take_0)) || blk2000059_r0_live) || blk2000062_r0_live) || (blk2000064_r0_live && blk2000064_r0_c5_active)) || (blk2000072_r0_live && blk2000072_r0_take_2)) || (blk2000076_r0_live && blk2000076_r0_take_1)) || blk2000081_r0_live) || blk2000082_r0_live) || blk2000084_r0_live) || (blk2000085_r0_live && blk2000085_r0_take_1)) || blk2000087_r0_live) || blk2000088_r0_live) || (blk2000089_r0_live && blk2000089_r0_take_0)) || (blk2000089_r0_live && blk2000089_r0_take_3)) || (blk2000089_r0_live && blk2000089_r0_take_5)) || (blk2000098_r0_live && blk2000098_r0_take_1)) || (blk2000099_r0_live && blk2000099_r0_take_1)) || (blk2000103_r0_live && blk2000103_r0_take_1)) || (blk2000105_r0_live && blk2000105_r0_take_1)) || blk2000107_r0_live) || blk2000108_r0_live) || (blk2000109_r0_live && blk2000109_r0_take_1)) || (blk2000112_r0_live && blk2000112_r0_c1_active)) || blk2000113_r0_live) || blk2000114_r0_live) || blk2000116_r0_live) || blk2000118_r0_live) || blk2000119_r0_live) || (blk2000120_r0_live && blk2000120_r0_c1_active)) || (blk2000124_r0_live && blk2000124_r0_c0_commit)) || (blk2000038_r0_live && blk2000038_commit[0]));
reg [5:0] arch_wd_r4586_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000002_r0_live && (blk2000002_r0_take_1)) || (blk2000026_r0_live && (blk2000026_r0_c0_commit)) || (blk2000028_r0_live && (blk2000028_r0_live)) || (blk2000029_r0_live && (blk2000029_r0_take_1)) || (blk2000031_r0_live && (blk2000031_r0_take_0)) || (blk2000035_r0_live && (blk2000035_r0_live)) || (blk2000036_r0_live && (blk2000036_r0_take_1)) || (blk2000039_r0_live && (blk2000039_r0_take_1)) || (blk2000046_r0_live && (blk2000046_r0_take_0)) || (blk2000047_r0_live && (blk2000047_r0_take_1)) || (blk2000048_r0_live && (blk2000048_r0_take_1)) || (blk2000050_r0_live && (blk2000050_r0_take_1)) || (blk2000052_r0_live && (blk2000052_r0_take_1)) || (blk2000053_r0_live && (blk2000053_r0_live)) || (blk2000054_r0_live && (blk2000054_r0_c1_active)) || (blk2000055_r0_live && (blk2000055_r0_c0_commit)) || (blk2000056_r0_live && (blk2000056_r0_live)) || (blk2000057_r0_live && (blk2000057_r0_live)) || (blk2000058_r0_live && (blk2000058_r0_take_0)) || (blk2000059_r0_live && (blk2000059_r0_live)) || (blk2000062_r0_live && (blk2000062_r0_live)) || (blk2000064_r0_live && (blk2000064_r0_c5_active)) || (blk2000072_r0_live && (blk2000072_r0_take_2)) || (blk2000076_r0_live && (blk2000076_r0_take_1)) || (blk2000081_r0_live && (blk2000081_r0_live)) || (blk2000082_r0_live && (blk2000082_r0_live)) || (blk2000084_r0_live && (blk2000084_r0_live)) || (blk2000085_r0_live && (blk2000085_r0_take_1)) || (blk2000087_r0_live && (blk2000087_r0_live)) || (blk2000088_r0_live && (blk2000088_r0_live)) || (blk2000089_r0_live && (blk2000089_r0_take_0)) || (blk2000089_r0_live && (blk2000089_r0_take_3)) || (blk2000089_r0_live && (blk2000089_r0_take_5)) || (blk2000098_r0_live && (blk2000098_r0_take_1)) || (blk2000099_r0_live && (blk2000099_r0_take_1)) || (blk2000103_r0_live && (blk2000103_r0_take_1)) || (blk2000105_r0_live && (blk2000105_r0_take_1)) || (blk2000107_r0_live && (blk2000107_r0_live)) || (blk2000108_r0_live && (blk2000108_r0_live)) || (blk2000109_r0_live && (blk2000109_r0_take_1)) || (blk2000112_r0_live && (blk2000112_r0_c1_active)) || (blk2000113_r0_live && (blk2000113_r0_live)) || (blk2000114_r0_live && (blk2000114_r0_live)) || (blk2000116_r0_live && (blk2000116_r0_live)) || (blk2000118_r0_live && (blk2000118_r0_live)) || (blk2000119_r0_live && (blk2000119_r0_live)) || (blk2000120_r0_live && (blk2000120_r0_c1_active)) || (blk2000124_r0_live && (blk2000124_r0_c0_commit))): arch_wd_r4586_c0 = (arch_r4230[5:0]);
        ((blk2000038_r0_live && (blk2000038_commit[0]))): arch_wd_r4586_c0 = (direct_out_b2000038_c0_s151_use_e0_exclude_c0_s151);
        default: arch_wd_r4586_c0 = 'bx;
    endcase
end
wire arch_r4652_c0_we = (((((blk2000069_r0_live && blk2000069_r0_take_2) || (blk2000072_r0_live && blk2000072_r0_take_0)) || (blk2000072_r0_live && blk2000072_r0_take_1)) || (blk2000074_r0_live && blk2000074_r0_take_0)) || (blk2000074_r0_live && blk2000074_r0_take_1));
reg [7:0] arch_wd_r4652_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000069_r0_live && (blk2000069_r0_take_2))): arch_wd_r4652_c0 = (arch_r4128);
        ((blk2000072_r0_live && (blk2000072_r0_take_0))): arch_wd_r4652_c0 = (arch_r4129);
        ((blk2000072_r0_live && (blk2000072_r0_take_1))): arch_wd_r4652_c0 = (arch_r4130);
        ((blk2000074_r0_live && (blk2000074_r0_take_0))): arch_wd_r4652_c0 = (arch_r4131);
        ((blk2000074_r0_live && (blk2000074_r0_take_1))): arch_wd_r4652_c0 = (arch_r4132);
        default: arch_wd_r4652_c0 = 'bx;
    endcase
end
wire arch_r4653_c0_we = (((((blk2000069_r0_live && blk2000069_r0_take_2) || (blk2000072_r0_live && blk2000072_r0_take_0)) || (blk2000072_r0_live && blk2000072_r0_take_1)) || (blk2000074_r0_live && blk2000074_r0_take_0)) || (blk2000074_r0_live && blk2000074_r0_take_1));
reg arch_wd_r4653_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000069_r0_live && (blk2000069_r0_take_2))): arch_wd_r4653_c0 = (arch_r4122);
        ((blk2000072_r0_live && (blk2000072_r0_take_0))): arch_wd_r4653_c0 = (arch_r4123);
        ((blk2000072_r0_live && (blk2000072_r0_take_1))): arch_wd_r4653_c0 = (arch_r4124);
        ((blk2000074_r0_live && (blk2000074_r0_take_0))): arch_wd_r4653_c0 = (arch_r4125);
        ((blk2000074_r0_live && (blk2000074_r0_take_1))): arch_wd_r4653_c0 = (arch_r4126);
        default: arch_wd_r4653_c0 = 'bx;
    endcase
end
wire arch_r4668_c0_we = ((blk2000041_r0_live && blk2000041_r0_take_1) || blk2000083_r0_live);
reg arch_wd_r4668_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000041_r0_live && (blk2000041_r0_take_1))): arch_wd_r4668_c0 = (1'd0);
        ((blk2000083_r0_live && (blk2000083_r0_live))): arch_wd_r4668_c0 = (1'd1);
        default: arch_wd_r4668_c0 = 'bx;
    endcase
end
wire arch_r4676_c0_we = (blk2000085_r0_live && blk2000085_commit[0]);
wire arch_r4692_c0_we = (((blk2000089_r0_live && blk2000089_r0_take_1) || (blk2000089_r0_live && blk2000089_r0_take_2)) || (blk2000089_r0_live && blk2000089_r0_take_4));
reg [1:0] arch_wd_r4692_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000089_r0_live && (blk2000089_r0_take_1))): arch_wd_r4692_c0 = (2'd0);
        ((blk2000089_r0_live && (blk2000089_r0_take_2))): arch_wd_r4692_c0 = (2'd2);
        ((blk2000089_r0_live && (blk2000089_r0_take_4))): arch_wd_r4692_c0 = (2'd1);
        default: arch_wd_r4692_c0 = 'bx;
    endcase
end
wire arch_r4737_c0_we = (blk2000121_r0_live && blk2000121_commit[0]);
wire arch_r4738_c0_we = (blk2000121_r0_live && blk2000121_commit[0]);
wire arch_r4746_c0_we = ((blk2000122_r0_live && blk2000122_commit[0]) || (blk2000123_r0_live && blk2000123_commit[0]));
reg [1:0] arch_wd_r4746_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000122_r0_live && (blk2000122_commit[0]))): arch_wd_r4746_c0 = (direct_out_b2000122_c0_s14_use_e0_exclude_c0_s14);
        ((blk2000123_r0_live && (blk2000123_commit[0]))): arch_wd_r4746_c0 = (2'd3);
        default: arch_wd_r4746_c0 = 'bx;
    endcase
end
wire arch_r4747_c0_we = ((blk2000122_r0_live && blk2000122_commit[0]) || (blk2000123_r0_live && blk2000123_r0_c2_active));
reg [9:0] arch_wd_r4747_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000122_r0_live && (blk2000122_commit[0]))): arch_wd_r4747_c0 = (direct_out_b2000122_c0_s15_use_e0_exclude_c0_s15);
        ((blk2000123_r0_live && (blk2000123_r0_c2_active))): arch_wd_r4747_c0 = ({{9{1'b0}}, arch_r4845});
        default: arch_wd_r4747_c0 = 'bx;
    endcase
end
wire arch_r4748_c0_we = ((blk2000122_r0_live && blk2000122_commit[0]) || (blk2000123_r0_live && blk2000123_r0_c2_active));
reg [15:0] arch_wd_r4748_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000122_r0_live && (blk2000122_commit[0]))): arch_wd_r4748_c0 = (direct_out_b2000122_c0_s13_use_e0_exclude_c0_s13);
        ((blk2000123_r0_live && (blk2000123_r0_c2_active))): arch_wd_r4748_c0 = ({{15{1'b0}}, arch_r4845});
        default: arch_wd_r4748_c0 = 'bx;
    endcase
end
wire arch_r4749_c0_we = ((blk2000122_r0_live && blk2000122_r0_c2_active) || (blk2000123_r0_live && blk2000123_commit[0]));
reg [14:0] arch_wd_r4749_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000122_r0_live && (blk2000122_r0_c2_active))): arch_wd_r4749_c0 = ({{14{1'b0}}, arch_r4825});
        ((blk2000123_r0_live && (blk2000123_commit[0]))): arch_wd_r4749_c0 = (direct_out_b2000123_c0_s66_use_e0_exclude_c0_s66);
        default: arch_wd_r4749_c0 = 'bx;
    endcase
end
wire arch_r4750_c0_we = ((blk2000122_r0_live && blk2000122_commit[0]) || (blk2000123_r0_live && blk2000123_r0_c2_active));
reg [31:0] arch_wd_r4750_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000122_r0_live && (blk2000122_commit[0]))): arch_wd_r4750_c0 = (bank_2_p1_rdata);
        ((blk2000123_r0_live && (blk2000123_r0_c2_active))): arch_wd_r4750_c0 = ({{31{1'b0}}, arch_r4845});
        default: arch_wd_r4750_c0 = 'bx;
    endcase
end
wire arch_r4751_c0_we = ((blk2000122_r0_live && blk2000122_r0_c2_active) || (blk2000123_r0_live && blk2000123_r0_c2_active));
reg [31:0] arch_wd_r4751_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk2000122_r0_live && (blk2000122_r0_c2_active))): arch_wd_r4751_c0 = (direct_out_b2000122_c2_s0_use_e2_exclude_c2_s0);
        ((blk2000123_r0_live && (blk2000123_r0_c2_active))): arch_wd_r4751_c0 = (direct_out_b2000123_c2_s0_use_e2_exclude_c2_s0);
        default: arch_wd_r4751_c0 = 'bx;
    endcase
end
wire arch_r4768_c0_we = (blk2000003_r0_live && blk2000003_commit[0]);
wire arch_r4825_c0_we = (blk2000122_r0_live && blk2000122_commit[0]);
wire arch_r4845_c0_we = (blk2000123_r0_live && blk2000123_commit[0]);
wire arch_r5251_c0_we = (blk2000043_r0_live && blk2000043_commit[0]);
wire arch_r5257_c0_we = (blk2000043_r0_live && blk2000043_commit[0]);
wire arch_r5263_c0_we = (blk2000043_r0_live && blk2000043_commit[0]);
wire arch_r5269_c0_we = (blk2000043_r0_live && blk2000043_commit[0]);
wire arch_r5635_c0_we = (blk2000064_r0_live && blk2000064_commit[0]);
wire arch_r5637_c0_we = (blk2000064_r0_live && blk2000064_commit[0]);
wire arch_r5706_c0_we = (blk2000058_r0_live && blk2000058_commit[0]);
wire arch_r5716_c0_we = (blk2000058_r0_live && blk2000058_commit[1]);
wire arch_r5745_c0_we = (blk2000031_r0_live && blk2000031_commit[0]);
wire arch_r5746_c0_we = (blk2000031_r0_live && blk2000031_commit[0]);
wire arch_r5921_c0_we = (blk2000021_r0_live && blk2000021_commit[0]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!scope_reset_n_q) begin
        arch_r4096 <= 0;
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
        arch_r4107 <= 0;
        arch_r4108 <= 0;
        arch_r4109 <= 0;
        arch_r4110 <= 0;
        arch_r4111 <= 0;
        arch_r4112 <= 0;
        arch_r4113 <= 0;
        arch_r4114 <= 0;
        arch_r4115 <= 0;
        arch_r4116 <= 0;
        arch_r4117 <= 0;
        arch_r4118 <= 0;
        arch_r4119 <= 0;
        arch_r4120 <= 0;
        arch_r4121 <= 0;
        arch_r4122 <= 0;
        arch_r4123 <= 0;
        arch_r4124 <= 0;
        arch_r4125 <= 0;
        arch_r4126 <= 0;
        arch_r4127 <= 0;
        arch_r4128 <= 0;
        arch_r4129 <= 0;
        arch_r4130 <= 0;
        arch_r4131 <= 0;
        arch_r4132 <= 0;
        arch_r4133 <= 0;
        arch_r4134 <= 0;
        arch_r4135 <= 0;
        arch_r4136 <= 0;
        arch_r4137 <= 0;
        arch_r4138 <= 0;
        arch_r4139 <= 0;
        arch_r4140 <= 0;
        arch_r4141 <= 0;
        arch_r4142 <= 0;
        arch_r4143 <= 0;
        arch_r4144 <= 0;
        arch_r4145 <= 0;
        arch_r4146 <= 0;
        arch_r4147 <= 0;
        arch_r4148 <= 0;
        arch_r4149 <= 0;
        arch_r4150 <= 0;
        arch_r4151 <= 0;
        arch_r4152 <= 0;
        arch_r4153 <= 0;
        arch_r4154 <= 0;
        arch_r4155 <= 0;
        arch_r4156 <= 0;
        arch_r4157 <= 0;
        arch_r4158 <= 0;
        arch_r4159 <= 0;
        arch_r4160 <= 0;
        arch_r4161 <= 0;
        arch_r4162 <= 0;
        arch_r4163 <= 0;
        arch_r4164 <= 0;
        arch_r4165 <= 0;
        arch_r4166 <= 0;
        arch_r4167 <= 0;
        arch_r4168 <= 0;
        arch_r4169 <= 0;
        arch_r4170 <= 0;
        arch_r4171 <= 0;
        arch_r4172 <= 0;
        arch_r4173 <= 0;
        arch_r4174 <= 0;
        arch_r4175 <= 0;
        arch_r4176 <= 0;
        arch_r4177 <= 0;
        arch_r4178 <= 0;
        arch_r4179 <= 0;
        arch_r4180 <= 0;
        arch_r4181 <= 0;
        arch_r4182 <= 0;
        arch_r4183 <= 0;
        arch_r4184 <= 0;
        arch_r4185 <= 0;
        arch_r4186 <= 0;
        arch_r4187 <= 0;
        arch_r4188 <= 0;
        arch_r4189 <= 0;
        arch_r4190 <= 0;
        arch_r4191 <= 0;
        arch_r4192 <= 0;
        arch_r4193 <= 0;
        arch_r4194 <= 0;
        arch_r4195 <= 0;
        arch_r4196 <= 0;
        arch_r4197 <= 0;
        arch_r4198 <= 0;
        arch_r4199 <= 0;
        arch_r4200 <= 0;
        arch_r4201 <= 0;
        arch_r4202 <= 0;
        arch_r4203 <= 0;
        arch_r4204 <= 4'h1;
        arch_r4205 <= 0;
        arch_r4206 <= 4'h8;
        arch_r4207 <= 0;
        arch_r4208 <= 0;
        arch_r4209 <= 0;
        arch_r4210 <= 0;
        arch_r4211 <= 0;
        arch_r4212 <= 0;
        arch_r4213 <= 0;
        arch_r4214 <= 0;
        arch_r4215 <= 0;
        arch_r4216 <= 0;
        arch_r4217 <= 0;
        arch_r4218 <= 0;
        arch_r4219 <= 0;
        arch_r4220 <= 4'hf;
        arch_r4221 <= 0;
        arch_r4222 <= 0;
        arch_r4223 <= 0;
        arch_r4224 <= 0;
        arch_r4225 <= 0;
        arch_r4226 <= 0;
        arch_r4227 <= 0;
        arch_r4228 <= 0;
        arch_r4229 <= 0;
        arch_r4230 <= 0;
        arch_r4231 <= 0;
        arch_r4232 <= 0;
        arch_r4233 <= 0;
        arch_r4234 <= 0;
        arch_r4235 <= 0;
        arch_r4236 <= 0;
        arch_r4237 <= 0;
        arch_r4238 <= 0;
        arch_r4239 <= 0;
        arch_r4240 <= 0;
        arch_r4241 <= 0;
        arch_r4242 <= 0;
        arch_r4243 <= 0;
        arch_r4244 <= 0;
        arch_r4245 <= 0;
        arch_r4246 <= 0;
        arch_r4247 <= 0;
        arch_r4248 <= 0;
        arch_r4249 <= 0;
        arch_r4250 <= 0;
        arch_r4251 <= 0;
        arch_r4252 <= 0;
        arch_r4253 <= 0;
        arch_r4254 <= 0;
        arch_r4255 <= 0;
        arch_r4256 <= 0;
        arch_r4257 <= 0;
        arch_r4258 <= 0;
        arch_r4259 <= 0;
        arch_r4260 <= 0;
        arch_r4261 <= 0;
        arch_r4262 <= 0;
        arch_r4263 <= 0;
        arch_r4264 <= 0;
        arch_r4265 <= 0;
        arch_r4266 <= 0;
        arch_r4267 <= 0;
        arch_r4268 <= 0;
        arch_r4269 <= 0;
        arch_r4270 <= 0;
        arch_r4271 <= 0;
        arch_r4272 <= 0;
        arch_r4273 <= 0;
        arch_r4578 <= 0;
        arch_r4586 <= 0;
        arch_r4652 <= 0;
        arch_r4653 <= 0;
        arch_r4668 <= 0;
        arch_r4692 <= 0;
        arch_r4746 <= 0;
        arch_r4747 <= 0;
        arch_r4748 <= 0;
        arch_r4749 <= 0;
        arch_r4750 <= 0;
        arch_r4751 <= 0;
    end else begin
        if (blk2000001_r0_live) begin
        end
        if (blk2000002_r0_live) begin
        end
        if (blk2000003_r0_live) begin
        end
        if (blk2000004_r0_live) begin
        end
        if (blk2000005_r0_live) begin
        end
        if (blk2000006_r0_live) begin
        end
        if (blk2000008_r0_live) begin
        end
        if (blk2000010_r0_live) begin
        end
        if (blk2000011_r0_live) begin
        end
        if (blk2000013_r0_live) begin
        end
        if (blk2000015_r0_live) begin
        end
        if (blk2000016_r0_live) begin
        end
        if (blk2000017_r0_live) begin
        end
        if (blk2000019_r0_live) begin
        end
        if (blk2000021_r0_live) begin
        end
        if (blk2000022_r0_live) begin
        end
        if (blk2000024_r0_live) begin
        end
        if (blk2000026_r0_live) begin
        end
        if (blk2000027_r0_live) begin
        end
        if (blk2000028_r0_live) begin
        end
        if (blk2000029_r0_live) begin
        end
        if (blk2000031_r0_live) begin
        end
        if (blk2000032_r0_live) begin
        end
        if (blk2000033_r0_live) begin
        end
        if (blk2000034_r0_live) begin
        end
        if (blk2000035_r0_live) begin
        end
        if (blk2000036_r0_live) begin
        end
        if (blk2000038_r0_live) begin
        end
        if (blk2000039_r0_live) begin
        end
        if (blk2000041_r0_live) begin
        end
        if (blk2000042_r0_live) begin
        end
        if (blk2000043_r0_live) begin
        end
        if (blk2000044_r0_live) begin
        end
        if (blk2000045_r0_live) begin
        end
        if (blk2000046_r0_live) begin
        end
        if (blk2000047_r0_live) begin
        end
        if (blk2000048_r0_live) begin
        end
        if (blk2000050_r0_live) begin
        end
        if (blk2000052_r0_live) begin
        end
        if (blk2000053_r0_live) begin
        end
        if (blk2000054_r0_live) begin
        end
        if (blk2000055_r0_live) begin
        end
        if (blk2000056_r0_live) begin
        end
        if (blk2000057_r0_live) begin
        end
        if (blk2000058_r0_live) begin
        end
        if (blk2000059_r0_live) begin
        end
        if (blk2000060_r0_live) begin
        end
        if (blk2000062_r0_live) begin
        end
        if (blk2000063_r0_live) begin
        end
        if (blk2000064_r0_live) begin
        end
        if (blk2000065_r0_live) begin
        end
        if (blk2000066_r0_live) begin
        end
        if (blk2000067_r0_live) begin
        end
        if (blk2000068_r0_live) begin
        end
        if (blk2000069_r0_live) begin
        end
        if (blk2000072_r0_live) begin
        end
        if (blk2000074_r0_live) begin
        end
        if (blk2000076_r0_live) begin
        end
        if (blk2000081_r0_live) begin
        end
        if (blk2000082_r0_live) begin
        end
        if (blk2000083_r0_live) begin
        end
        if (blk2000084_r0_live) begin
        end
        if (blk2000085_r0_live) begin
        end
        if (blk2000087_r0_live) begin
        end
        if (blk2000088_r0_live) begin
        end
        if (blk2000089_r0_live) begin
        end
        if (blk2000098_r0_live) begin
        end
        if (blk2000099_r0_live) begin
        end
        if (blk2000103_r0_live) begin
        end
        if (blk2000105_r0_live) begin
        end
        if (blk2000107_r0_live) begin
        end
        if (blk2000108_r0_live) begin
        end
        if (blk2000109_r0_live) begin
        end
        if (blk2000111_r0_live) begin
        end
        if (blk2000112_r0_live) begin
        end
        if (blk2000113_r0_live) begin
        end
        if (blk2000114_r0_live) begin
        end
        if (blk2000115_r0_live) begin
        end
        if (blk2000116_r0_live) begin
        end
        if (blk2000117_r0_live) begin
        end
        if (blk2000118_r0_live) begin
        end
        if (blk2000119_r0_live) begin
        end
        if (blk2000120_r0_live) begin
        end
        if (blk2000121_r0_live) begin
        end
        if (blk2000122_r0_live) begin
        end
        if (blk2000123_r0_live) begin
        end
        if (blk2000124_r0_live) begin
        end
        if (arch_r4096_c0_we) arch_r4096 <= arch_wd_r4096_c0;
        if (arch_r4097_c0_we) arch_r4097 <= arch_wd_r4097_c0;
        if (arch_r4098_c0_we) arch_r4098 <= arch_wd_r4098_c0;
        if (arch_r4099_c0_we) arch_r4099 <= arch_wd_r4099_c0;
        if (arch_r4100_c0_we) arch_r4100 <= arch_wd_r4100_c0;
        if (blk2000035_r0_live) arch_r4101 <= direct_out_b2000035_c0_s15_use_e0_exclude_c0_s15;
        if (blk2000035_r0_live) arch_r4102 <= direct_out_b2000035_c0_s16_use_e0_exclude_c0_s16;
        if (blk2000035_r0_live) arch_r4103 <= direct_out_b2000035_c0_s14_use_e0_exclude_c0_s14;
        if (blk2000035_r0_live) arch_r4104 <= direct_out_b2000035_c0_s17_use_e0_exclude_c0_s17;
        if (blk2000035_r0_live) arch_r4105 <= direct_out_b2000035_c0_s13_use_e0_exclude_c0_s13;
        if (blk2000035_r0_live) arch_r4106 <= direct_out_b2000035_c0_s18_use_e0_exclude_c0_s18;
        if (arch_r4107_c0_we) arch_r4107 <= arch_wd_r4107_c0;
        if (arch_r4108_c0_we) arch_r4108 <= arch_wd_r4108_c0;
        if (arch_r4109_c0_we) arch_r4109 <= arch_wd_r4109_c0;
        if (arch_r4110_c0_we) arch_r4110 <= arch_wd_r4110_c0;
        if (arch_r4111_c0_we) arch_r4111 <= arch_wd_r4111_c0;
        if (arch_r4112_c0_we) arch_r4112 <= arch_wd_r4112_c0;
        if (arch_r4113_c0_we) arch_r4113 <= arch_wd_r4113_c0;
        if (arch_r4114_c0_we) arch_r4114 <= arch_wd_r4114_c0;
        if (arch_r4115_c0_we) arch_r4115 <= direct_out_b2000054_c1_s61_use_e1_exclude_c1_s61;
        if (arch_r4116_c0_we) arch_r4116 <= direct_out_b2000054_c1_s62_use_e1_exclude_c1_s62;
        if (arch_r4117_c0_we) arch_r4117 <= direct_out_b2000054_c1_s63_use_e1_exclude_c1_s63;
        if (arch_r4118_c0_we) arch_r4118 <= direct_out_b2000054_c1_s64_use_e1_exclude_c1_s64;
        if (arch_r4119_c0_we) arch_r4119 <= direct_out_b2000054_c1_s65_use_e1_exclude_c1_s65;
        if (arch_r4120_c0_we) arch_r4120 <= direct_out_b2000054_c1_s66_use_e1_exclude_c1_s66;
        if (arch_r4121_c0_we) arch_r4121 <= direct_out_b2000054_c1_s67_use_e1_exclude_c1_s67;
        if (arch_r4122_c0_we) arch_r4122 <= arch_wd_r4122_c0;
        if (arch_r4123_c0_we) arch_r4123 <= arch_wd_r4123_c0;
        if (arch_r4124_c0_we) arch_r4124 <= arch_wd_r4124_c0;
        if (arch_r4125_c0_we) arch_r4125 <= arch_wd_r4125_c0;
        if (arch_r4126_c0_we) arch_r4126 <= arch_wd_r4126_c0;
        if (arch_r4127_c0_we) arch_r4127 <= arch_wd_r4127_c0;
        if (arch_r4128_c0_we) arch_r4128 <= arch_wd_r4128_c0;
        if (arch_r4129_c0_we) arch_r4129 <= arch_wd_r4129_c0;
        if (arch_r4130_c0_we) arch_r4130 <= arch_wd_r4130_c0;
        if (arch_r4131_c0_we) arch_r4131 <= arch_wd_r4131_c0;
        if (arch_r4132_c0_we) arch_r4132 <= arch_wd_r4132_c0;
        if (blk2000082_r0_live) arch_r4133 <= arch_wd_r4133_c0;
        if (arch_r4134_c0_we) arch_r4134 <= arch_wd_r4134_c0;
        if (arch_r4135_c0_we) arch_r4135 <= direct_out_b2000054_c1_s84_use_e1_exclude_c1_s84;
        if (arch_r4136_c0_we) arch_r4136 <= direct_out_b2000054_c1_s86_use_e1_exclude_c1_s86;
        if (arch_r4137_c0_we) arch_r4137 <= direct_out_b2000054_c1_s87_use_e1_exclude_c1_s87;
        if (arch_r4138_c0_we) arch_r4138 <= direct_out_b2000054_c1_s89_use_e1_exclude_c1_s89;
        if (arch_r4139_c0_we) arch_r4139 <= direct_out_b2000054_c1_s91_use_e1_exclude_c1_s91;
        if (arch_r4140_c0_we) arch_r4140 <= direct_out_b2000054_c1_s93_use_e1_exclude_c1_s93;
        if (arch_r4141_c0_we) arch_r4141 <= direct_out_b2000054_c1_s95_use_e1_exclude_c1_s95;
        if (arch_r4142_c0_we) arch_r4142 <= arch_wd_r4142_c0;
        if (arch_r4143_c0_we) arch_r4143 <= direct_out_b2000054_c1_s97_use_e1_exclude_c1_s97;
        if (arch_r4144_c0_we) arch_r4144 <= direct_out_b2000054_c1_s98_use_e1_exclude_c1_s98;
        if (arch_r4145_c0_we) arch_r4145 <= direct_out_b2000054_c1_s99_use_e1_exclude_c1_s99;
        if (arch_r4146_c0_we) arch_r4146 <= direct_out_b2000054_c1_s100_use_e1_exclude_c1_s100;
        if (arch_r4147_c0_we) arch_r4147 <= direct_out_b2000054_c1_s101_use_e1_exclude_c1_s101;
        if (arch_r4148_c0_we) arch_r4148 <= direct_out_b2000054_c1_s102_use_e1_exclude_c1_s102;
        if (arch_r4149_c0_we) arch_r4149 <= direct_out_b2000054_c1_s103_use_e1_exclude_c1_s103;
        if (arch_r4150_c0_we) arch_r4150 <= arch_wd_r4150_c0;
        if (arch_r4151_c0_we) arch_r4151 <= direct_out_b2000054_c1_s105_use_e1_exclude_c1_s105;
        if (arch_r4152_c0_we) arch_r4152 <= direct_out_b2000054_c1_s106_use_e1_exclude_c1_s106;
        if (arch_r4153_c0_we) arch_r4153 <= direct_out_b2000054_c1_s107_use_e1_exclude_c1_s107;
        if (arch_r4154_c0_we) arch_r4154 <= direct_out_b2000054_c1_s108_use_e1_exclude_c1_s108;
        if (arch_r4155_c0_we) arch_r4155 <= direct_out_b2000054_c1_s109_use_e1_exclude_c1_s109;
        if (arch_r4156_c0_we) arch_r4156 <= direct_out_b2000054_c1_s110_use_e1_exclude_c1_s110;
        if (arch_r4157_c0_we) arch_r4157 <= direct_out_b2000054_c1_s111_use_e1_exclude_c1_s111;
        if (arch_r4158_c0_we) arch_r4158 <= arch_wd_r4158_c0;
        if (arch_r4159_c0_we) arch_r4159 <= direct_out_b2000054_c1_s113_use_e1_exclude_c1_s113;
        if (arch_r4160_c0_we) arch_r4160 <= direct_out_b2000054_c1_s114_use_e1_exclude_c1_s114;
        if (arch_r4161_c0_we) arch_r4161 <= direct_out_b2000054_c1_s115_use_e1_exclude_c1_s115;
        if (arch_r4162_c0_we) arch_r4162 <= direct_out_b2000054_c1_s116_use_e1_exclude_c1_s116;
        if (arch_r4163_c0_we) arch_r4163 <= direct_out_b2000054_c1_s117_use_e1_exclude_c1_s117;
        if (arch_r4164_c0_we) arch_r4164 <= direct_out_b2000054_c1_s118_use_e1_exclude_c1_s118;
        if (arch_r4165_c0_we) arch_r4165 <= direct_out_b2000054_c1_s119_use_e1_exclude_c1_s119;
        if (arch_r4166_c0_we) arch_r4166 <= arch_wd_r4166_c0;
        if (arch_r4167_c0_we) arch_r4167 <= direct_out_b2000054_c1_s121_use_e1_exclude_c1_s121;
        if (arch_r4168_c0_we) arch_r4168 <= direct_out_b2000054_c1_s122_use_e1_exclude_c1_s122;
        if (arch_r4169_c0_we) arch_r4169 <= direct_out_b2000054_c1_s123_use_e1_exclude_c1_s123;
        if (arch_r4170_c0_we) arch_r4170 <= direct_out_b2000054_c1_s124_use_e1_exclude_c1_s124;
        if (arch_r4171_c0_we) arch_r4171 <= direct_out_b2000054_c1_s125_use_e1_exclude_c1_s125;
        if (arch_r4172_c0_we) arch_r4172 <= direct_out_b2000054_c1_s126_use_e1_exclude_c1_s126;
        if (arch_r4173_c0_we) arch_r4173 <= direct_out_b2000054_c1_s127_use_e1_exclude_c1_s127;
        if (arch_r4174_c0_we) arch_r4174 <= arch_wd_r4174_c0;
        if (arch_r4175_c0_we) arch_r4175 <= direct_out_b2000054_c1_s129_use_e1_exclude_c1_s129;
        if (arch_r4176_c0_we) arch_r4176 <= direct_out_b2000054_c1_s130_use_e1_exclude_c1_s130;
        if (arch_r4177_c0_we) arch_r4177 <= direct_out_b2000054_c1_s131_use_e1_exclude_c1_s131;
        if (arch_r4178_c0_we) arch_r4178 <= direct_out_b2000054_c1_s132_use_e1_exclude_c1_s132;
        if (arch_r4179_c0_we) arch_r4179 <= direct_out_b2000054_c1_s133_use_e1_exclude_c1_s133;
        if (arch_r4180_c0_we) arch_r4180 <= direct_out_b2000054_c1_s134_use_e1_exclude_c1_s134;
        if (arch_r4181_c0_we) arch_r4181 <= direct_out_b2000054_c1_s135_use_e1_exclude_c1_s135;
        if (arch_r4182_c0_we) arch_r4182 <= arch_wd_r4182_c0;
        if (arch_r4183_c0_we) arch_r4183 <= arch_wd_r4183_c0;
        if (arch_r4184_c0_we) arch_r4184 <= arch_wd_r4184_c0;
        if (arch_r4185_c0_we) arch_r4185 <= arch_wd_r4185_c0;
        if (arch_r4186_c0_we) arch_r4186 <= arch_wd_r4186_c0;
        if (arch_r4187_c0_we) arch_r4187 <= arch_wd_r4187_c0;
        if (arch_r4188_c0_we) arch_r4188 <= arch_wd_r4188_c0;
        if (arch_r4189_c0_we) arch_r4189 <= arch_wd_r4189_c0;
        if (arch_r4190_c0_we) arch_r4190 <= arch_wd_r4190_c0;
        if (arch_r4191_c0_we) arch_r4191 <= arch_wd_r4191_c0;
        if (arch_r4192_c0_we) arch_r4192 <= arch_wd_r4192_c0;
        if (arch_r4193_c0_we) arch_r4193 <= direct_out_b2000120_c0_s84_use_e0_exclude_c0_s84;
        if (arch_r4194_c0_we) arch_r4194 <= direct_out_b2000120_c0_s85_use_e0_exclude_c0_s85;
        if (arch_r4195_c0_we) arch_r4195 <= direct_out_b2000120_c0_s86_use_e0_exclude_c0_s86;
        if (arch_r4196_c0_we) arch_r4196 <= direct_out_b2000120_c0_s87_use_e0_exclude_c0_s87;
        if (arch_r4197_c0_we) arch_r4197 <= direct_out_b2000120_c0_s88_use_e0_exclude_c0_s88;
        if (arch_r4198_c0_we) arch_r4198 <= direct_out_b2000120_c0_s89_use_e0_exclude_c0_s89;
        if (arch_r4199_c0_we) arch_r4199 <= direct_out_b2000120_c0_s90_use_e0_exclude_c0_s90;
        if (arch_r4200_c0_we) arch_r4200 <= arch_wd_r4200_c0;
        if (blk2000113_r0_live) arch_r4201 <= direct_out_b2000113_c0_s12_use_e0_exclude_c0_s12;
        if (arch_r4202_c0_we) arch_r4202 <= arch_wd_r4202_c0;
        if (arch_r4203_c0_we) arch_r4203 <= arch_wd_r4203_c0;
        if (arch_r4204_c0_we) arch_r4204 <= arch_wd_r4204_c0;
        if (arch_r4205_c0_we) arch_r4205 <= arch_wd_r4205_c0;
        if (arch_r4206_c0_we) arch_r4206 <= arch_wd_r4206_c0;
        if (arch_r4207_c0_we) arch_r4207 <= arch_wd_r4207_c0;
        if (arch_r4208_c0_we) arch_r4208 <= arch_wd_r4208_c0;
        if (arch_r4209_c0_we) arch_r4209 <= arch_wd_r4209_c0;
        if (arch_r4210_c0_we) arch_r4210 <= arch_wd_r4210_c0;
        if (arch_r4211_c0_we) arch_r4211 <= direct_out_b2000039_c5_s13_use_e5_exclude_c5_s13;
        if (arch_r4212_c0_we) arch_r4212 <= direct_out_b2000039_c2_s4_use_e2_exclude_c2_s4;
        if (arch_r4213_c0_we) arch_r4213 <= direct_out_b2000039_c5_s4_use_e5_exclude_c5_s4;
        if (blk2000068_r0_live) arch_r4214 <= direct_out_b2000068_c0_s6_use_e0_exclude_c0_s6;
        if (arch_r4215_c0_we) arch_r4215 <= arch_wd_r4215_c0;
        if (arch_r4216_c0_we) arch_r4216 <= arch_wd_r4216_c0;
        if (arch_r4217_c0_we) arch_r4217 <= direct_out_b2000038_c0_s115_use_e0_exclude_c0_s115;
        if (arch_r4218_c0_we) arch_r4218 <= direct_out_b2000038_c0_s114_use_e0_exclude_c0_s114;
        if (arch_r4219_c0_we) arch_r4219 <= arch_wd_r4219_c0;
        if (arch_r4220_c0_we) arch_r4220 <= arch_wd_r4220_c0;
        if (arch_r4221_c0_we) arch_r4221 <= direct_out_b2000038_c0_s134_use_e0_exclude_c0_s134;
        if (blk2000060_r0_live) arch_r4222 <= arch_wd_r4222_c0;
        if (arch_r4223_c0_we) arch_r4223 <= direct_out_b2000038_c0_s132_use_e0_exclude_c0_s132;
        if (arch_r4224_c0_we) arch_r4224 <= direct_out_b2000038_c0_s28_use_e0_exclude_c0_s28;
        if (arch_r4225_c0_we) arch_r4225 <= direct_out_b2000038_c0_s139_use_e0_exclude_c0_s139;
        if (arch_r4226_c0_we) arch_r4226 <= direct_out_b2000038_c0_s133_use_e0_exclude_c0_s133;
        if (arch_r4227_c0_we) arch_r4227 <= direct_out_b2000038_c0_s136_use_e0_exclude_c0_s136;
        if (arch_r4228_c0_we) arch_r4228 <= arch_wd_r4228_c0;
        if (arch_r4229_c0_we) arch_r4229 <= arch_wd_r4229_c0;
        if (blk2000060_r0_live) arch_r4230 <= arch_wd_r4230_c0;
        if (arch_r4231_c0_we) arch_r4231 <= direct_out_b2000038_c0_s149_use_e0_exclude_c0_s149;
        if (arch_r4232_c0_we) arch_r4232 <= direct_out_b2000038_c0_s144_use_e0_exclude_c0_s144;
        if (arch_r4233_c0_we) arch_r4233 <= direct_out_b2000038_c0_s142_use_e0_exclude_c0_s142;
        if (arch_r4234_c0_we) arch_r4234 <= direct_out_b2000038_c0_s140_use_e0_exclude_c0_s140;
        if (arch_r4235_c0_we) arch_r4235 <= arch_wd_r4235_c0;
        if (arch_r4236_c0_we) arch_r4236 <= direct_out_b2000038_c0_s141_use_e0_exclude_c0_s141;
        if (arch_r4237_c0_we) arch_r4237 <= direct_out_b2000038_c0_s6_use_e0_exclude_c0_s6;
        if (arch_r4238_c0_we) arch_r4238 <= arch_wd_r4238_c0;
        if (arch_r4239_c0_we) arch_r4239 <= direct_out_b2000064_c5_s2_use_e5_exclude_c5_s2;
        if (arch_r4240_c0_we) arch_r4240 <= direct_out_b2000064_c5_s3_use_e5_exclude_c5_s3;
        if (arch_r4241_c0_we) arch_r4241 <= arch_wd_r4241_c0;
        if (arch_r4242_c0_we) arch_r4242 <= arch_wd_r4242_c0;
        if (arch_r4243_c0_we) arch_r4243 <= arch_wd_r4243_c0;
        if (arch_r4244_c0_we) arch_r4244 <= arch_wd_r4244_c0;
        if (arch_r4245_c0_we) arch_r4245 <= arch_wd_r4245_c0;
        if (arch_r4246_c0_we) arch_r4246 <= arch_wd_r4246_c0;
        if (arch_r4247_c0_we) arch_r4247 <= arch_wd_r4247_c0;
        if (arch_r4248_c0_we) arch_r4248 <= arch_wd_r4248_c0;
        if (arch_r4249_c0_we) arch_r4249 <= arch_wd_r4249_c0;
        if (arch_r4250_c0_we) arch_r4250 <= arch_wd_r4250_c0;
        if (arch_r4251_c0_we) arch_r4251 <= arch_wd_r4251_c0;
        if (arch_r4252_c0_we) arch_r4252 <= direct_out_b2000054_c1_s137_use_e1_exclude_c1_s137;
        if (arch_r4253_c0_we) arch_r4253 <= direct_out_b2000054_c1_s138_use_e1_exclude_c1_s138;
        if (arch_r4254_c0_we) arch_r4254 <= direct_out_b2000054_c1_s139_use_e1_exclude_c1_s139;
        if (arch_r4255_c0_we) arch_r4255 <= arch_wd_r4255_c0;
        if (arch_r4256_c0_we) arch_r4256 <= arch_wd_r4256_c0;
        if (arch_r4257_c0_we) arch_r4257 <= direct_out_b2000054_c1_s142_use_e1_exclude_c1_s142;
        if (arch_r4258_c0_we) arch_r4258 <= direct_out_b2000054_c1_s143_use_e1_exclude_c1_s143;
        if (arch_r4259_c0_we) arch_r4259 <= direct_out_b2000054_c1_s144_use_e1_exclude_c1_s144;
        if (arch_r4260_c0_we) arch_r4260 <= direct_out_b2000054_c1_s145_use_e1_exclude_c1_s145;
        if (arch_r4261_c0_we) arch_r4261 <= direct_out_b2000054_c1_s146_use_e1_exclude_c1_s146;
        if (arch_r4262_c0_we) arch_r4262 <= direct_out_b2000054_c1_s148_use_e1_exclude_c1_s148;
        if (arch_r4263_c0_we) arch_r4263 <= direct_out_b2000054_c1_s149_use_e1_exclude_c1_s149;
        if (arch_r4264_c0_we) arch_r4264 <= direct_out_b2000054_c1_s150_use_e1_exclude_c1_s150;
        if (arch_r4265_c0_we) arch_r4265 <= direct_out_b2000054_c1_s151_use_e1_exclude_c1_s151;
        if (arch_r4266_c0_we) arch_r4266 <= direct_out_b2000054_c1_s152_use_e1_exclude_c1_s152;
        if (arch_r4267_c0_we) arch_r4267 <= direct_out_b2000054_c1_s153_use_e1_exclude_c1_s153;
        if (arch_r4268_c0_we) arch_r4268 <= direct_out_b2000054_c1_s154_use_e1_exclude_c1_s154;
        if (arch_r4269_c0_we) arch_r4269 <= direct_out_b2000054_c1_s155_use_e1_exclude_c1_s155;
        if (arch_r4270_c0_we) arch_r4270 <= direct_out_b2000054_c1_s156_use_e1_exclude_c1_s156;
        if (arch_r4271_c0_we) arch_r4271 <= direct_out_b2000054_c1_s157_use_e1_exclude_c1_s157;
        if (arch_r4272_c0_we) arch_r4272 <= direct_out_b2000054_c1_s158_use_e1_exclude_c1_s158;
        if (arch_r4273_c0_we) arch_r4273 <= direct_out_b2000054_c1_s159_use_e1_exclude_c1_s159;
        if (arch_r4578_c0_we) arch_r4578 <= arch_wd_r4578_c0;
        if (arch_r4586_c0_we) arch_r4586 <= arch_wd_r4586_c0;
        if (arch_r4652_c0_we) arch_r4652 <= arch_wd_r4652_c0;
        if (arch_r4653_c0_we) arch_r4653 <= arch_wd_r4653_c0;
        if (arch_r4668_c0_we) arch_r4668 <= arch_wd_r4668_c0;
        if (arch_r4692_c0_we) arch_r4692 <= arch_wd_r4692_c0;
        if (arch_r4746_c0_we) arch_r4746 <= arch_wd_r4746_c0;
        if (arch_r4747_c0_we) arch_r4747 <= arch_wd_r4747_c0;
        if (arch_r4748_c0_we) arch_r4748 <= arch_wd_r4748_c0;
        if (arch_r4749_c0_we) arch_r4749 <= arch_wd_r4749_c0;
        if (arch_r4750_c0_we) arch_r4750 <= arch_wd_r4750_c0;
        if (arch_r4751_c0_we) arch_r4751 <= arch_wd_r4751_c0;
        if (blk2000001_r0_take_0) begin
        end
        if (blk2000001_r0_take_1) begin
        end
        if (blk2000002_r0_take_0) begin
        end
        if (blk2000002_r0_take_1) begin
        end
        if (blk2000003_r0_take_0) begin
        end
        if (blk2000003_r0_take_1) begin
        end
        if (blk2000004_r0_take_0) begin
        end
        if (blk2000004_r0_take_1) begin
        end
        if (blk2000005_r0_take_0) begin
        end
        if (blk2000005_r0_take_1) begin
        end
        if (blk2000006_r0_take_0) begin
        end
        if (blk2000006_r0_take_1) begin
        end
        if (blk2000008_r0_take_0) begin
        end
        if (blk2000008_r0_take_1) begin
        end
        if (blk2000010_r0_take_0) begin
        end
        if (blk2000010_r0_take_1) begin
        end
        if (blk2000011_r0_take_0) begin
        end
        if (blk2000011_r0_take_1) begin
        end
        if (blk2000013_r0_take_0) begin
        end
        if (blk2000013_r0_take_1) begin
        end
        if (blk2000015_r0_take_0) begin
        end
        if (blk2000015_r0_take_1) begin
        end
        if (blk2000016_r0_take_0) begin
        end
        if (blk2000016_r0_take_1) begin
        end
        if (blk2000017_r0_take_0) begin
        end
        if (blk2000017_r0_take_1) begin
        end
        if (blk2000019_r0_take_0) begin
        end
        if (blk2000019_r0_take_1) begin
        end
        if (blk2000021_r0_take_0) begin
        end
        if (blk2000021_r0_take_1) begin
        end
        if (blk2000022_r0_take_0) begin
        end
        if (blk2000022_r0_take_1) begin
        end
        if (blk2000024_r0_take_0) begin
        end
        if (blk2000024_r0_take_1) begin
        end
        if (blk2000026_r0_c0_commit) begin
        end
        if (blk2000027_r0_take_0) begin
        end
        if (blk2000027_r0_take_1) begin
        end
        if (blk2000028_r0_live) begin
        end
        if (blk2000029_r0_take_0) begin
        end
        if (blk2000029_r0_take_1) begin
        end
        if (blk2000031_r0_take_0) begin
        end
        if (blk2000031_r0_take_1) begin
        end
        if (blk2000032_r0_take_0) begin
        end
        if (blk2000032_r0_take_1) begin
        end
        if (blk2000033_r0_take_0) begin
        end
        if (blk2000033_r0_take_1) begin
        end
        if (blk2000034_r0_take_0) begin
        end
        if (blk2000034_r0_take_1) begin
        end
        if (blk2000035_r0_live) begin
        end
        if (blk2000036_r0_take_0) begin
        end
        if (blk2000036_r0_take_1) begin
        end
        if (blk2000038_r0_take_0) begin
        end
        if (blk2000038_r0_take_1) begin
        end
        if (blk2000039_r0_take_0) begin
        end
        if (blk2000039_r0_take_1) begin
        end
        if (blk2000041_r0_take_0) begin
        end
        if (blk2000041_r0_take_1) begin
        end
        if (blk2000042_r0_take_0) begin
        end
        if (blk2000042_r0_take_1) begin
        end
        if (blk2000043_r0_take_0) begin
        end
        if (blk2000043_r0_take_1) begin
        end
        if (blk2000044_r0_take_0) begin
        end
        if (blk2000044_r0_take_1) begin
        end
        if (blk2000045_r0_take_0) begin
        end
        if (blk2000045_r0_take_1) begin
        end
        if (blk2000046_r0_take_0) begin
        end
        if (blk2000046_r0_take_1) begin
        end
        if (blk2000047_r0_take_0) begin
        end
        if (blk2000047_r0_take_1) begin
        end
        if (blk2000048_r0_take_0) begin
        end
        if (blk2000048_r0_take_1) begin
        end
        if (blk2000050_r0_take_0) begin
        end
        if (blk2000050_r0_take_1) begin
        end
        if (blk2000052_r0_take_0) begin
        end
        if (blk2000052_r0_take_1) begin
        end
        if (blk2000053_r0_live) begin
        end
        if (blk2000054_r0_c1_active) begin
        end
        if (blk2000055_r0_c0_commit) begin
        end
        if (blk2000056_r0_live) begin
        end
        if (blk2000057_r0_live) begin
        end
        if (blk2000058_r0_take_0) begin
        end
        if (blk2000058_r0_take_1) begin
        end
        if (blk2000059_r0_live) begin
        end
        if (blk2000060_r0_live) begin
        end
        if (blk2000062_r0_live) begin
        end
        if (blk2000063_r0_live) begin
        end
        if (blk2000064_r0_c5_active) begin
        end
        if (blk2000065_r0_live) begin
        end
        if (blk2000066_r0_take_0) begin
        end
        if (blk2000066_r0_take_1) begin
        end
        if (blk2000067_r0_live) begin
        end
        if (blk2000068_r0_live) begin
        end
        if (blk2000069_r0_take_0) begin
        end
        if (blk2000069_r0_take_1) begin
        end
        if (blk2000069_r0_take_2) begin
        end
        if (blk2000072_r0_take_0) begin
        end
        if (blk2000072_r0_take_1) begin
        end
        if (blk2000072_r0_take_2) begin
        end
        if (blk2000074_r0_take_0) begin
        end
        if (blk2000074_r0_take_1) begin
        end
        if (blk2000074_r0_take_2) begin
        end
        if (blk2000076_r0_take_0) begin
        end
        if (blk2000076_r0_take_1) begin
        end
        if (blk2000081_r0_live) begin
        end
        if (blk2000082_r0_live) begin
        end
        if (blk2000083_r0_live) begin
        end
        if (blk2000084_r0_live) begin
        end
        if (blk2000085_r0_take_0) begin
        end
        if (blk2000085_r0_take_1) begin
        end
        if (blk2000087_r0_live) begin
        end
        if (blk2000088_r0_live) begin
        end
        if (blk2000089_r0_take_0) begin
        end
        if (blk2000089_r0_take_1) begin
        end
        if (blk2000089_r0_take_2) begin
        end
        if (blk2000089_r0_take_3) begin
        end
        if (blk2000089_r0_take_4) begin
        end
        if (blk2000089_r0_take_5) begin
        end
        if (blk2000098_r0_take_0) begin
        end
        if (blk2000098_r0_take_1) begin
        end
        if (blk2000098_r0_take_2) begin
        end
        if (blk2000099_r0_take_0) begin
        end
        if (blk2000099_r0_take_1) begin
        end
        if (blk2000103_r0_take_0) begin
        end
        if (blk2000103_r0_take_1) begin
        end
        if (blk2000105_r0_take_0) begin
        end
        if (blk2000105_r0_take_1) begin
        end
        if (blk2000107_r0_live) begin
        end
        if (blk2000108_r0_live) begin
        end
        if (blk2000109_r0_take_0) begin
        end
        if (blk2000109_r0_take_1) begin
        end
        if (blk2000111_r0_take_0) begin
        end
        if (blk2000111_r0_take_1) begin
        end
        if (blk2000112_r0_c1_active) begin
        end
        if (blk2000113_r0_live) begin
        end
        if (blk2000114_r0_live) begin
        end
        if (blk2000115_r0_take_0) begin
        end
        if (blk2000115_r0_take_1) begin
        end
        if (blk2000116_r0_live) begin
        end
        if (blk2000117_r0_take_0) begin
        end
        if (blk2000117_r0_take_1) begin
        end
        if (blk2000118_r0_live) begin
        end
        if (blk2000119_r0_live) begin
        end
        if (blk2000120_r0_c1_active) begin
        end
        if (blk2000121_r0_take_0) begin
        end
        if (blk2000121_r0_take_1) begin
        end
        if (blk2000122_r0_c2_active) begin
        end
        if (blk2000123_r0_c2_active) begin
        end
        if (blk2000124_r0_c0_commit) begin
        end
    end
    if (stream_capture_b31_c1_p0_write) arch_r4276 <= blk2000031_write_1_1_4276_data;
    if (arch_r4301_c0_we) arch_r4301 <= direct_out_b2000038_c0_s153_use_e0_exclude_c0_s153;
    if (arch_r4310_c0_we) arch_r4310 <= direct_out_b2000038_c0_s40_use_e0_exclude_c0_s40;
    if (arch_r4317_c0_we) arch_r4317 <= direct_out_b2000038_c0_s126_use_e0_exclude_c0_s126;
    if (arch_r4323_c0_we) arch_r4323 <= direct_out_b2000043_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4326_c0_we) arch_r4326 <= direct_out_b2000043_c1_s3_use_e1_exclude_c1_s3;
    if (stream_capture_b48_c1_p0_write) arch_r4327 <= blk2000048_write_1_1_4327_data;
    if (stream_capture_b54_c0_p1_write) arch_r4347 <= blk2000054_write_1_0_4347_data;
    if (stream_capture_b58_c1_p0_write) arch_r4442 <= blk2000058_write_1_1_4442_data;
    if (arch_r4676_c0_we) arch_r4676 <= direct_out_b2000085_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4737_c0_we) arch_r4737 <= direct_out_b2000121_c0_s3_use_e0_exclude_c0_s3;
    if (arch_r4738_c0_we) arch_r4738 <= direct_out_b2000121_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4768_c0_we) arch_r4768 <= direct_out_b2000003_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r4825_c0_we) arch_r4825 <= 1'd0;
    if (arch_r4845_c0_we) arch_r4845 <= 1'd0;
    if (arch_r5251_c0_we) arch_r5251 <= direct_out_b2000043_c0_s5_use_e0_exclude_c0_s5;
    if (arch_r5257_c0_we) arch_r5257 <= direct_out_b2000043_c0_s75_use_e0_exclude_c0_s75;
    if (arch_r5263_c0_we) arch_r5263 <= direct_out_b2000043_c0_s77_use_e0_exclude_c0_s77;
    if (arch_r5269_c0_we) arch_r5269 <= direct_out_b2000043_c0_s76_use_e0_exclude_c0_s76;
    if (arch_r5635_c0_we) arch_r5635 <= 1'd0;
    if (arch_r5637_c0_we) arch_r5637 <= 3'd7;
    if (arch_r5706_c0_we) arch_r5706 <= 3'd4;
    if (stream_capture_b58_c1_p0_write) arch_r5707 <= blk2000058_write_1_1_5707_data;
    if (stream_capture_b58_c1_p0_write) arch_r5708 <= blk2000058_write_1_1_5708_data;
    if (stream_capture_b58_c1_p0_write) arch_r5709 <= blk2000058_write_1_1_5709_data;
    if (stream_capture_b58_c1_p0_write) arch_r5710 <= blk2000058_write_1_1_5710_data;
    if (stream_capture_b58_c1_p0_write) arch_r5711 <= blk2000058_write_1_1_5711_data;
    if (stream_capture_b58_c1_p0_write) arch_r5712 <= blk2000058_write_1_1_5712_data;
    if (stream_capture_b58_c1_p0_write) arch_r5713 <= blk2000058_write_1_1_5713_data;
    if (stream_capture_b58_c1_p0_write) arch_r5715 <= blk2000058_write_1_1_5715_data;
    if (arch_r5716_c0_we) arch_r5716 <= stream_capture_b58_c1_p0_present;
    if (arch_r5745_c0_we) arch_r5745 <= 1'd0;
    if (arch_r5746_c0_we) arch_r5746 <= 2'd3;
    if (stream_capture_b31_c1_p0_write) arch_r5747 <= blk2000031_write_1_1_5747_data;
    if (stream_capture_b31_c1_p0_write) arch_r5748 <= blk2000031_write_1_1_5748_data;
    if (stream_capture_b31_c1_p0_write) arch_r5749 <= blk2000031_write_1_1_5749_data;
    if (stream_capture_b31_c1_p0_write) arch_r5755 <= blk2000031_write_1_1_5755_data;
    if (stream_capture_b48_c1_p0_write) arch_r5798 <= blk2000048_write_1_1_5798_data;
    if (stream_capture_b48_c1_p0_write) arch_r5799 <= blk2000048_write_1_1_5799_data;
    if (stream_capture_b48_c1_p0_write) arch_r5800 <= blk2000048_write_1_1_5800_data;
    if (stream_capture_b48_c1_p0_write) arch_r5805 <= blk2000048_write_1_1_5805_data;
    if (stream_capture_b48_c1_p0_write) arch_r5806 <= blk2000048_write_1_1_5806_data;
    if (stream_capture_b54_c0_p1_write) arch_r5825 <= blk2000054_write_1_0_5825_data;
    if (stream_capture_b54_c0_p1_write) arch_r5826 <= blk2000054_write_1_0_5826_data;
    if (stream_capture_b54_c0_p1_write) arch_r5827 <= blk2000054_write_1_0_5827_data;
    if (stream_capture_b54_c0_p1_write) arch_r5828 <= blk2000054_write_1_0_5828_data;
    if (stream_capture_b54_c0_p1_write) arch_r5829 <= blk2000054_write_1_0_5829_data;
    if (stream_capture_b54_c0_p1_write) arch_r5830 <= blk2000054_write_1_0_5830_data;
    if (stream_capture_b54_c0_p1_write) arch_r5831 <= blk2000054_write_1_0_5831_data;
    if (arch_r5921_c0_we) arch_r5921 <= direct_out_b2000021_c0_s1_use_e0_exclude_c0_s1;
end

always @(posedge clk) begin
    if (capture_b39_c0_s20_enable_source_issue) lreg_b2000039_c0_s20_20 <= direct_out_b2000039_c0_s20_use_e0_exclude_c0_s20;
    if (capture_b39_c0_s21_enable_source_issue) lreg_b2000039_c0_s21_21 <= direct_out_b2000039_c0_s21_use_e0_exclude_c0_s21;
    if (capture_b39_c0_s22_enable_source_issue) lreg_b2000039_c0_s22_22 <= direct_out_b2000039_c0_s22_use_e0_exclude_c0_s22;
    if (capture_b39_c0_s23_enable_source_issue) lreg_b2000039_c0_s23_23 <= direct_out_b2000039_c0_s23_use_e0_exclude_c0_s23;
    if (capture_b39_c0_s26_enable_source_issue) lreg_b2000039_c0_s26_26 <= direct_out_b2000039_c0_s26_use_e0_exclude_c0_s26;
    if (capture_b39_c0_s27_enable_source_issue) lreg_b2000039_c0_s27_27 <= direct_out_b2000039_c0_s27_use_e0_exclude_c0_s27;
    if (capture_b39_c0_s39_enable_source_issue) lreg_b2000039_c0_s39_39 <= direct_out_b2000039_c0_s39_use_e0_exclude_c0_s39;
    if (capture_b39_c0_s40_enable_source_issue) lreg_b2000039_c0_s40_40 <= direct_out_b2000039_c0_s40_use_e0_exclude_c0_s40;
    if (capture_b39_c2_s8_enable_source_issue) lreg_b2000039_c2_s8_8 <= direct_out_b2000039_c2_s8_use_e2_exclude_c2_s8;
    if (capture_b39_c4_s6_enable_source_issue) lreg_b2000039_c4_s6_6 <= direct_out_b2000039_c4_s6_use_e4_exclude_c4_s6;
    if (capture_b39_c5_s8_enable_source_issue) lreg_b2000039_c5_s8_8 <= direct_out_b2000039_c5_s8_use_e5_exclude_c5_s8;
    if (capture_b43_c0_s60_enable_source_issue) lreg_b2000043_c0_s60_60 <= direct_out_b2000043_c0_s60_use_e0_exclude_c0_s60;
    if (capture_b43_c0_s65_enable_source_issue) lreg_b2000043_c0_s65_65 <= direct_out_b2000043_c0_s65_use_e0_exclude_c0_s65;
    if (capture_b43_c0_s69_enable_source_issue) lreg_b2000043_c0_s69_69 <= direct_out_b2000043_c0_s69_use_e0_exclude_c0_s69;
    if (capture_b43_c0_s70_enable_source_issue) lreg_b2000043_c0_s70_70 <= direct_out_b2000043_c0_s70_use_e0_exclude_c0_s70;
    if (capture_b43_c0_s72_enable_source_issue) lreg_b2000043_c0_s72_72 <= direct_out_b2000043_c0_s72_use_e0_exclude_c0_s72;
    if (capture_b43_c0_s74_enable_source_issue) lreg_b2000043_c0_s74_74 <= direct_out_b2000043_c0_s74_use_e0_exclude_c0_s74;
    if (capture_b64_c0_s17_enable_source_issue) lreg_b2000064_c0_s17_17 <= direct_out_b2000064_c0_s17_use_e0_exclude_c0_s17;
    if (capture_b64_c0_s18_enable_source_issue) lreg_b2000064_c0_s18_18 <= direct_out_b2000064_c0_s18_use_e0_exclude_c0_s18;
    if (capture_b64_c0_s19_enable_source_issue) lreg_b2000064_c0_s19_19 <= direct_out_b2000064_c0_s19_use_e0_exclude_c0_s19;
    if (capture_b64_c1_s5_enable_source_physical1_valid) lreg_b2000064_c1_s5_5 <= product_word_b64_c1_s5_use_e3_exclude_c1_s5;
    if (capture_b64_c3_s5_enable_source_issue) lreg_b2000064_c3_s5_5 <= direct_out_b2000064_c3_s5_use_e3_exclude_c3_s5;
    if (capture_b64_c3_s6_enable_source_issue) lreg_b2000064_c3_s6_6 <= direct_out_b2000064_c3_s6_use_e3_exclude_c3_s6;
    if (capture_b64_c3_s7_enable_source_issue) lreg_b2000064_c3_s7_7 <= direct_out_b2000064_c3_s7_use_e3_exclude_c3_s7;
    if (capture_b64_c4_s8_enable_source_issue) lreg_b2000064_c4_s8_8 <= direct_out_b2000064_c4_s8_use_e4_exclude_c4_s8;
    if (capture_b112_c0_s6_enable_source_issue) lreg_b2000112_c0_s6_6 <= direct_out_b2000112_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b112_c0_s16_enable_source_issue) lreg_b2000112_c0_s16_16 <= direct_out_b2000112_c0_s16_use_e0_exclude_c0_s16;
    if (capture_b112_c0_s17_enable_source_issue) lreg_b2000112_c0_s17_17 <= direct_out_b2000112_c0_s17_use_e0_exclude_c0_s17;
    if (capture_b120_c0_s45_enable_source_issue) lreg_b2000120_c0_s45_45 <= direct_out_b2000120_c0_s45_use_e0_exclude_c0_s45;
    if (capture_b122_c0_s7_enable_source_issue) lreg_b2000122_c0_s7_7 <= direct_out_b2000122_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b123_c0_s56_enable_source_issue) lreg_b2000123_c0_s56_56 <= direct_out_b2000123_c0_s56_use_e0_exclude_c0_s56;
    if (capture_b123_c0_s60_enable_source_issue) lreg_b2000123_c0_s60_60 <= direct_out_b2000123_c0_s60_use_e0_exclude_c0_s60;
    if (capture_b123_c1_s0_enable_source_issue) lreg_b2000123_c1_s0_0 <= direct_out_b2000123_c1_s0_use_e1_exclude_c1_s0;
end

endmodule
