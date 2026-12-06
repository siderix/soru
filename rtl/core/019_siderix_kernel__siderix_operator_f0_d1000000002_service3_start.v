// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000002_service3_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    input [31:0] in_param_0,
    input in_param_1,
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
    input [31:0] stream_pin_endpoint0_ingress0,
    input [31:0] stream_pin_endpoint0_ingress1,
    input [31:0] stream_pin_endpoint0_ingress2,
    input [31:0] stream_pin_endpoint0_ingress3,
    input [31:0] stream_pin_endpoint0_ingress4,
    input [31:0] stream_pin_endpoint0_ingress5,
    input [31:0] stream_pin_endpoint0_ingress6,
    input [31:0] stream_pin_endpoint0_ingress7,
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
    input stream_pin_endpoint1_offer_credit,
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
    input stream_pin_endpoint2_offer_credit,
    output [7:0] stream_pin_endpoint2_field0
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
    string siderix_input_0;
    string siderix_input_1;
    `endif
    `ifdef SIDERIX_OBSERVE
    string siderix_stream_input;
    string siderix_stream_grants_out;
    string siderix_stream_events;
    `endif
    // M14 kernel interface contract:
//   param `input` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `input`
//   param `grants_out` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `grants_out`
//   param `events` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `events`
//   param `time_count` (in, scalar [32 bits], axilite subordinate id=`control`, offset=0x18 (stub))
//   param `time_valid` (in, scalar [1 bits], axilite subordinate id=`control`, offset=0x20 (stub))
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

(* DONT_TOUCH = "TRUE" *)
reg scope_reset_n_q = 1'd0;
reg bank1_reset_ready_q = 1'd0;
reg [10:0] bank1_reset_cycle_q = 11'd0;
reg bank19_reset_ready_q = 1'd0;
reg [7:0] bank19_reset_cycle_q = 8'd0;
reg bank20_reset_ready_q = 1'd0;
reg [7:0] bank20_reset_cycle_q = 8'd0;
reg bank21_reset_ready_q = 1'd0;
reg [7:0] bank21_reset_cycle_q = 8'd0;
reg launch_seen_q = 1'd0;
reg blk1000001_r0_token_q = 1'd0;
reg blk1000002_r0_token_q = 1'd0;
reg blk1000003_r0_token_q = 1'd0;
reg blk1000004_r0_token_q = 1'd0;
reg blk1000005_r0_token_q = 1'd0;
reg blk1000006_r0_token_q = 1'd0;
reg blk1000007_r0_token_q = 1'd0;
reg blk1000008_r0_token_q = 1'd0;
reg blk1000009_r0_token_q = 1'd0;
reg blk1000011_r0_token_q = 1'd0;
reg blk1000013_r0_token_q = 1'd0;
reg blk1000015_r0_token_q = 1'd0;
reg blk1000016_r0_token_q = 1'd0;
reg blk1000018_r0_token_q = 1'd0;
reg blk1000019_r0_token_q = 1'd0;
reg blk1000020_r0_token_q = 1'd0;
reg blk1000022_r0_token_q = 1'd0;
reg blk1000024_r0_token_q = 1'd0;
reg blk1000025_r0_token_q = 1'd0;
reg blk1000027_r0_token_q = 1'd0;
reg blk1000034_r0_token_q = 1'd0;
reg blk1000036_r0_token_q = 1'd0;
reg blk1000039_r0_token_q = 1'd0;
reg blk1000040_r0_token_q = 1'd0;
reg blk1000042_r0_token_q = 1'd0;
reg blk1000043_r0_token_q = 1'd0;
reg blk1000046_r0_token_q = 1'd0;
reg blk1000048_r0_token_q = 1'd0;
reg blk1000049_r0_token_q = 1'd0;
reg blk1000050_r0_token_q = 1'd0;
reg blk1000052_r0_token_q = 1'd0;
reg blk1000053_r0_token_q = 1'd0;
reg blk1000054_r0_token_q = 1'd0;
reg blk1000055_r0_token_q = 1'd0;
reg blk1000056_r0_token_q = 1'd0;
reg blk1000057_r0_token_q = 1'd0;
reg blk1000058_r0_token_q = 1'd0;
reg blk1000059_r0_token_q = 1'd0;
reg blk1000060_r0_token_q = 1'd0;
reg blk1000062_r0_token_q = 1'd0;
reg blk1000063_r0_token_q = 1'd0;
reg blk1000064_r0_token_q = 1'd0;
reg blk1000065_r0_token_q = 1'd0;
reg blk1000066_r0_token_q = 1'd0;
reg blk1000067_r0_token_q = 1'd0;
reg blk1000068_r0_token_q = 1'd0;
reg blk1000070_r0_token_q = 1'd0;
reg blk1000072_r0_token_q = 1'd0;
reg blk1000075_r0_token_q = 1'd0;
reg blk1000076_r0_token_q = 1'd0;
reg stream_capture_b15_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg [1:0] scalar_stage_r0 = 2'd0;
reg operator0_body_slot0_live_q = 1'd0;
reg [1:0] operator0_body_slot0_age_q = 2'd0;
reg operator0_r0_complete_q = 1'd0;
reg operator3_body_slot0_live_q = 1'd0;
reg [1:0] operator3_body_slot0_age_q = 2'd0;
reg operator3_r0_complete_q = 1'd0;
reg operator3_p2_0_active_response0_active_q = 1'd0;
reg operator1_body_used_q = 1'd0;
reg operator1_body_head_q = 1'd0;
reg operator1_body_tail_q = 1'd0;
reg operator1_body_slot0_live_q = 1'd0;
reg operator1_body_slot0_owner_q = 1'd0;
reg [1:0] operator1_body_slot0_age_q = 2'd0;
reg operator1_body_slot1_live_q = 1'd0;
reg operator1_body_slot1_owner_q = 1'd0;
reg [1:0] operator1_body_slot1_age_q = 2'd0;
reg operator1_r0_complete_q = 1'd0;
reg operator2_r0_complete_q = 1'd0;
reg operator1_body_p0_0_cursor_q = 1'd0;
reg operator1_body_p2_0_cursor_q = 1'd0;
wire bank1_reset_p0_en = (scope_reset_n_q & ($unsigned(bank1_reset_cycle_q) < $unsigned(11'd1024)));
wire [9:0] bank1_reset_p0_addr = bank1_reset_cycle_q;
wire bank19_reset_p0_en = (scope_reset_n_q & ($unsigned(bank19_reset_cycle_q) < $unsigned(8'd128)));
wire [6:0] bank19_reset_p0_addr = bank19_reset_cycle_q;
wire bank20_reset_p0_en = (scope_reset_n_q & ($unsigned(bank20_reset_cycle_q) < $unsigned(8'd128)));
wire [6:0] bank20_reset_p0_addr = bank20_reset_cycle_q;
wire bank21_reset_p0_en = (scope_reset_n_q & ($unsigned(bank21_reset_cycle_q) < $unsigned(8'd128)));
wire [6:0] bank21_reset_p0_addr = bank21_reset_cycle_q;
wire blk1000001_r0_live = blk1000001_r0_token_q;
wire blk1000001_r0_c0_active = (blk1000001_r0_live & (!scalar_stage_r0[0]));
wire blk1000001_r0_c1_active = (blk1000001_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire [1:0] blk1000001_commit = {blk1000001_r0_c1_active, blk1000001_r0_c0_active};
wire [31:0] direct_out_b1000001_c0_s0_use_e0_exclude_c0_s0 = {{31{1'b0}}, in_param_1};
wire blk1000001_c1_branch_use_e1;
wire blk1000002_r0_live = blk1000002_r0_token_q;
wire [1:0] blk1000002_commit = {1'd0, blk1000002_r0_live};
wire blk1000003_r0_live = blk1000003_r0_token_q;
wire blk1000003_c0_branch_use_e0;
wire blk1000004_r0_live = blk1000004_r0_token_q;
wire blk1000004_r0_c0_commit = (blk1000004_r0_live & stream_pin_endpoint2_available);
wire [7:0] direct_out_b1000004_c0_s1_use_e0_exclude_c0_s1;
wire blk1000005_r0_live = blk1000005_r0_token_q;
wire [1:0] blk1000005_commit = {1'd0, blk1000005_r0_live};
wire direct_out_b1000005_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b1000005_c0_s1_use_e0_exclude_c0_s1 = (!direct_out_b1000005_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b1000005_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b1000005_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b1000005_c0_s1_use_e0_exclude_c0_s1 & direct_out_b1000005_c0_s2_use_e0_exclude_c0_s2);
wire blk1000006_r0_live = blk1000006_r0_token_q;
wire [1:0] blk1000006_commit = {1'd0, blk1000006_r0_live};
wire blk1000007_r0_live = blk1000007_r0_token_q;
wire [31:0] direct_out_b1000007_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b1000007_c0_s1_use_e0_exclude_c0_s1 = ($unsigned(32'd1) < $unsigned(direct_out_b1000007_c0_s0_use_e0_exclude_c0_s0));
wire [31:0] direct_out_b1000007_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b1000007_c0_s1_use_e0_exclude_c0_s1 ? direct_out_b1000007_c0_s0_use_e0_exclude_c0_s0 : 32'd1);
wire blk1000008_r0_live = blk1000008_r0_token_q;
wire [1:0] blk1000008_commit = {1'd0, blk1000008_r0_live};
wire [31:0] direct_out_b1000008_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b1000008_c0_s1_use_e0_exclude_c0_s1 = $unsigned($signed(direct_out_b1000008_c0_s0_use_e0_exclude_c0_s0) >>> 24);
wire direct_out_b1000008_c0_s2_use_e0_exclude_c0_s2 = ($signed(32'd1) < $signed({{24{(($signed(direct_out_b1000008_c0_s1_use_e0_exclude_c0_s1) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b1000008_c0_s1_use_e0_exclude_c0_s1}));
wire blk1000009_r0_live = blk1000009_r0_token_q;
wire direct_out_b1000009_c0_s0_use_e0_exclude_c0_s0;
wire blk1000011_r0_live = blk1000011_r0_token_q;
wire [1:0] blk1000011_commit = {1'd0, blk1000011_r0_live};
wire direct_out_b1000011_c0_s0_use_e0_exclude_c0_s0;
wire blk1000013_r0_live = blk1000013_r0_token_q;
wire [1:0] blk1000013_commit = {1'd0, blk1000013_r0_live};
wire [31:0] direct_out_b1000013_c0_s0_use_e0_exclude_c0_s0;
wire blk1000013_c0_branch_use_e0 = ($unsigned(direct_out_b1000013_c0_s0_use_e0_exclude_c0_s0) == $unsigned(32'd8));
wire blk1000015_r0_live = blk1000015_r0_token_q;
wire blk1000015_r0_c0_active = (blk1000015_r0_live & (!(|scalar_stage_r0)));
wire blk1000015_r0_c1_active = (blk1000015_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk1000015_r0_c2_active = (blk1000015_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk1000015_r0_c3_active = (blk1000015_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [3:0] blk1000015_commit = {blk1000015_r0_c3_active, blk1000015_r0_c2_active, blk1000015_r0_c1_active, blk1000015_r0_c0_active};
wire blk1000015_c2_branch_use_e2;
wire blk1000016_r0_live = blk1000016_r0_token_q;
wire direct_out_b1000016_c0_s1_use_e0_exclude_c0_s1;
wire blk1000016_c0_branch_use_e0 = (!direct_out_b1000016_c0_s1_use_e0_exclude_c0_s1);
wire blk1000018_r0_live = blk1000018_r0_token_q;
wire blk1000018_c0_branch_use_e0;
wire blk1000019_r0_live = blk1000019_r0_token_q;
wire [31:0] direct_out_b1000019_c0_s0_use_e0_exclude_c0_s0;
wire blk1000019_c0_branch_use_e0 = ($unsigned(direct_out_b1000019_c0_s0_use_e0_exclude_c0_s0) < $unsigned(32'd3));
wire blk1000020_r0_live = blk1000020_r0_token_q;
wire blk1000020_c0_branch_use_e0;
wire blk1000020_c0_branch_1t_use_e0;
wire blk1000020_c0_branch_1f_use_e0;
wire blk1000020_c0_branch_0f_use_e0;
wire blk1000020_c0_branch_2t_use_e0;
wire blk1000020_c0_branch_2f_use_e0;
wire blk1000022_r0_live = blk1000022_r0_token_q;
wire blk1000022_c0_branch_use_e0;
wire blk1000024_r0_live = blk1000024_r0_token_q;
wire blk1000024_c0_branch_use_e0;
wire blk1000025_r0_live = blk1000025_r0_token_q;
wire blk1000025_r0_c0_active = (blk1000025_r0_live & (!(|scalar_stage_r0)));
wire blk1000025_r0_c2_active = (blk1000025_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk1000025_r0_c3_active = (blk1000025_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [2:0] blk1000025_commit = {blk1000025_r0_c3_active, blk1000025_r0_c2_active, blk1000025_r0_c0_active};
wire [31:0] captured_output_b25_child1_out0_e2_w32s;
wire [30:0] direct_out_b1000025_c2_s0_use_e2_exclude_c2_s0 = (captured_output_b25_child1_out0_e2_w32s >> 1);
wire direct_out_b1000025_c2_s1_use_e2_exclude_c2_s1;
wire captured_output_b25_child1_out0_e2_w1s;
wire direct_out_b1000025_c2_s3_use_e2_exclude_c2_s3 = (captured_output_b25_child1_out0_e2_w1s & direct_out_b1000025_c2_s1_use_e2_exclude_c2_s1);
wire blk1000027_r0_live = blk1000027_r0_token_q;
wire blk1000027_r0_c0_active = (blk1000027_r0_live & (!scalar_stage_r0[0]));
wire blk1000027_r0_c1_active = (blk1000027_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk1000027_r0_c2_active = (blk1000027_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk1000027_commit = {blk1000027_r0_c2_active, blk1000027_r0_c1_active, blk1000027_r0_c0_active};
wire [9:0] direct_out_b1000027_c0_s1_use_e0_exclude_c0_s1;
wire blk1000027_c1_branch_use_e1;
wire blk1000027_c1_branch_1t_use_e1;
wire blk1000027_c1_branch_1f_use_e1;
wire blk1000027_c1_branch_0f_use_e1;
wire blk1000027_c1_branch_2t_use_e1;
wire blk1000027_c1_branch_5t_use_e1;
wire blk1000027_c1_branch_5f_use_e1;
wire blk1000027_c1_branch_6t_use_e1;
wire blk1000027_c1_branch_6f_use_e1;
wire blk1000027_c1_branch_2f_use_e1;
wire blk1000027_c1_branch_3t_use_e1;
wire blk1000027_c1_branch_3f_use_e1;
wire blk1000027_c1_branch_4t_use_e1;
wire blk1000027_c1_branch_4f_use_e1;
wire blk1000034_r0_live = blk1000034_r0_token_q;
wire blk1000034_c0_branch_use_e0;
wire blk1000034_c0_branch_0f_use_e0;
wire blk1000034_c0_branch_1t_use_e0;
wire blk1000034_c0_branch_1f_use_e0;
wire blk1000036_r0_live = blk1000036_r0_token_q;
wire blk1000036_c0_branch_use_e0;
wire blk1000036_c0_branch_0f_use_e0;
wire blk1000036_c0_branch_1t_use_e0;
wire blk1000036_c0_branch_1f_use_e0;
wire blk1000039_r0_live = blk1000039_r0_token_q;
wire blk1000039_r0_c0_active = (blk1000039_r0_live & (!(|scalar_stage_r0)));
wire blk1000039_r0_c1_active = (blk1000039_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk1000039_r0_c2_active = (blk1000039_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk1000039_r0_c3_active = (blk1000039_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [3:0] blk1000039_commit = {blk1000039_r0_c3_active, blk1000039_r0_c2_active, blk1000039_r0_c1_active, blk1000039_r0_c0_active};
wire [14:0] direct_out_b1000039_c0_s0_use_e0_exclude_c0_s0;
wire [27:0] direct_out_b1000039_c0_s2_use_e0_exclude_c0_s2;
wire [3:0] direct_out_b1000039_c0_s3_use_e0_exclude_c0_s3 = direct_out_b1000039_c0_s2_use_e0_exclude_c0_s2[3:0];
wire blk1000039_c2_branch_use_e2;
wire blk1000040_r0_live = blk1000040_r0_token_q;
wire [31:0] direct_out_b1000040_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b1000040_c0_s1_use_e0_exclude_c0_s1 = ($signed(direct_out_b1000040_c0_s0_use_e0_exclude_c0_s0) < $signed(32'd0));
wire direct_out_b1000040_c0_s2_use_e0_exclude_c0_s2;
wire blk1000040_c0_branch_use_e0 = (!direct_out_b1000040_c0_s2_use_e0_exclude_c0_s2);
wire blk1000042_r0_live = blk1000042_r0_token_q;
wire blk1000042_c0_branch_use_e0;
wire blk1000042_c0_branch_1t_use_e0;
wire blk1000042_c0_branch_1f_use_e0;
wire blk1000042_c0_branch_0f_use_e0;
wire blk1000043_r0_live = blk1000043_r0_token_q;
wire [2:0] direct_out_b1000043_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b1000043_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b1000043_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b1000043_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b1000043_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b1000043_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b1000043_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b1000043_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b1000043_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b1000043_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b1000043_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b1000043_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b1000043_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b1000043_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b1000043_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b1000043_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b1000043_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b1000043_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b1000043_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b1000043_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b1000043_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b1000043_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b1000043_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b1000043_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b1000043_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b1000043_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b1000043_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b1000043_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b1000043_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b1000043_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b1000043_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b1000043_c0_s13_use_e0_exclude_c0_s13 + 8'd5);
wire blk1000046_r0_live = blk1000046_r0_token_q;
wire direct_out_b1000046_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b1000046_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b1000046_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b1000046_c0_s2_use_e0_exclude_c0_s2 & direct_out_b1000046_c0_s1_use_e0_exclude_c0_s1);
wire blk1000048_r0_live = blk1000048_r0_token_q;
wire [31:0] direct_out_b1000048_c0_s1_use_e0_exclude_c0_s1;
wire blk1000048_c0_branch_use_e0 = ($signed(direct_out_b1000048_c0_s1_use_e0_exclude_c0_s1) < $signed(32'd0));
wire blk1000049_r0_live = blk1000049_r0_token_q;
wire [2:0] direct_out_b1000049_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b1000049_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b1000049_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b1000049_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b1000049_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b1000049_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b1000049_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b1000049_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b1000049_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b1000049_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b1000049_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b1000049_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b1000049_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b1000049_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b1000049_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b1000049_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b1000049_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b1000049_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b1000049_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b1000049_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b1000049_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b1000049_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b1000049_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b1000049_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b1000049_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b1000049_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b1000049_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b1000049_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b1000049_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b1000049_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b1000049_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b1000049_c0_s13_use_e0_exclude_c0_s13 + 8'd5);
wire blk1000050_r0_live = blk1000050_r0_token_q;
wire blk1000050_c0_branch_use_e0;
wire blk1000052_r0_live = blk1000052_r0_token_q;
wire [2:0] direct_out_b1000052_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b1000052_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b1000052_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b1000052_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b1000052_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b1000052_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b1000052_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b1000052_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b1000052_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b1000052_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b1000052_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b1000052_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b1000052_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b1000052_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b1000052_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b1000052_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b1000052_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b1000052_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b1000052_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b1000052_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b1000052_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b1000052_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b1000052_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b1000052_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b1000052_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b1000052_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b1000052_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b1000052_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b1000052_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b1000052_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b1000052_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b1000052_c0_s13_use_e0_exclude_c0_s13 + 8'd6);
wire blk1000053_r0_live = blk1000053_r0_token_q;
wire [31:0] direct_out_b1000053_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b1000053_c0_s1_use_e0_exclude_c0_s1 = ($unsigned(32'd1) < $unsigned(direct_out_b1000053_c0_s0_use_e0_exclude_c0_s0));
wire [31:0] direct_out_b1000053_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b1000053_c0_s1_use_e0_exclude_c0_s1 ? direct_out_b1000053_c0_s0_use_e0_exclude_c0_s0 : 32'd1);
wire blk1000054_r0_live = blk1000054_r0_token_q;
wire [31:0] direct_out_b1000054_c0_s0_use_e0_exclude_c0_s0;
wire [1:0] direct_out_b1000054_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b1000054_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(32'd1) < $unsigned(direct_out_b1000054_c0_s0_use_e0_exclude_c0_s0));
wire [31:0] direct_out_b1000054_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b1000054_c0_s2_use_e0_exclude_c0_s2 ? direct_out_b1000054_c0_s0_use_e0_exclude_c0_s0 : 32'd1);
wire direct_out_b1000054_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{30{1'b0}}, direct_out_b1000054_c0_s1_use_e0_exclude_c0_s1}) != $unsigned(32'd3));
wire direct_out_b1000054_c0_s7_use_e0_exclude_c0_s7 = ($unsigned({{30{1'b0}}, direct_out_b1000054_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire blk1000055_r0_live = blk1000055_r0_token_q;
wire blk1000056_r0_live = blk1000056_r0_token_q;
wire blk1000057_r0_live = blk1000057_r0_token_q;
wire blk1000057_r0_c0_active = (blk1000057_r0_live & (!(|scalar_stage_r0)));
wire blk1000057_r0_c1_active = (blk1000057_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk1000057_r0_c2_active = (blk1000057_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk1000057_r0_c3_active = (blk1000057_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [3:0] blk1000057_commit = {blk1000057_r0_c3_active, blk1000057_r0_c2_active, blk1000057_r0_c1_active, blk1000057_r0_c0_active};
wire [31:0] captured_output_b57_child2_out0_e2_w32s;
wire [30:0] direct_out_b1000057_c2_s0_use_e2_exclude_c2_s0 = (captured_output_b57_child2_out0_e2_w32s >> 1);
wire direct_out_b1000057_c2_s1_use_e2_exclude_c2_s1;
wire captured_output_b57_child2_out0_e2_w1s;
wire direct_out_b1000057_c2_s3_use_e2_exclude_c2_s3 = (captured_output_b57_child2_out0_e2_w1s & direct_out_b1000057_c2_s1_use_e2_exclude_c2_s1);
wire blk1000058_r0_live = blk1000058_r0_token_q;
wire [7:0] direct_out_b1000058_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b1000058_c0_s1_use_e0_exclude_c0_s1 = direct_out_b1000058_c0_s0_use_e0_exclude_c0_s0[6:0];
wire blk1000059_r0_live = blk1000059_r0_token_q;
wire [1:0] blk1000059_commit = {1'd0, blk1000059_r0_live};
wire [31:0] direct_out_b1000059_c0_s2_use_e0_exclude_c0_s2;
wire blk1000059_c0_branch_use_e0 = ($signed(32'd4294967295) < $signed(direct_out_b1000059_c0_s2_use_e0_exclude_c0_s2));
wire blk1000060_r0_live = blk1000060_r0_token_q;
wire blk1000060_c0_branch_use_e0;
wire blk1000062_r0_live = blk1000062_r0_token_q;
wire blk1000062_r0_c0_active = (blk1000062_r0_live & (!scalar_stage_r0[0]));
wire blk1000062_r0_c1_active = (blk1000062_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire [1:0] blk1000062_commit = {blk1000062_r0_c1_active, blk1000062_r0_c0_active};
wire blk1000063_r0_live = blk1000063_r0_token_q;
wire [1:0] blk1000063_commit = {1'd0, blk1000063_r0_live};
wire [3:0] direct_out_b1000063_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b1000063_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{28{1'b0}}, direct_out_b1000063_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd15));
wire [2:0] direct_out_b1000063_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b1000063_c0_s2_use_e0_exclude_c0_s2 ? 3'd6 : direct_out_b1000063_c0_s1_use_e0_exclude_c0_s1[2:0]);
wire direct_out_b1000063_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{29{1'b0}}, direct_out_b1000063_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd1));
wire direct_out_b1000063_c0_s5_use_e0_exclude_c0_s5 = ($unsigned({{29{1'b0}}, direct_out_b1000063_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd2));
wire [4:0] direct_out_b1000063_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b1000063_c0_s4_use_e0_exclude_c0_s4 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b1000063_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b1000063_c0_s5_use_e0_exclude_c0_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b1000063_c0_s6_use_e0_exclude_c0_s6});
wire direct_out_b1000063_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b1000063_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd3));
wire [6:0] direct_out_b1000063_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b1000063_c0_s8_use_e0_exclude_c0_s8 ? 7'd66 : {{1{1'b0}}, direct_out_b1000063_c0_s7_use_e0_exclude_c0_s7});
wire direct_out_b1000063_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b1000063_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd4));
wire [6:0] direct_out_b1000063_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b1000063_c0_s10_use_e0_exclude_c0_s10 ? 7'd88 : direct_out_b1000063_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b1000063_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b1000063_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd5));
wire [6:0] direct_out_b1000063_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b1000063_c0_s12_use_e0_exclude_c0_s12 ? 7'd110 : direct_out_b1000063_c0_s11_use_e0_exclude_c0_s11);
wire direct_out_b1000063_c0_s14_use_e0_exclude_c0_s14 = ($unsigned({{29{1'b0}}, direct_out_b1000063_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd6));
wire [7:0] direct_out_b1000063_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b1000063_c0_s14_use_e0_exclude_c0_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b1000063_c0_s13_use_e0_exclude_c0_s13});
wire [7:0] direct_out_b1000063_c0_s20_use_e0_exclude_c0_s20 = (direct_out_b1000063_c0_s15_use_e0_exclude_c0_s15 + 8'd5);
wire blk1000064_r0_live = blk1000064_r0_token_q;
wire [1:0] blk1000064_commit = {1'd0, blk1000064_r0_live};
wire [31:0] direct_out_b1000064_c0_s0_use_e0_exclude_c0_s0;
wire blk1000064_c0_branch_use_e0 = (!(|direct_out_b1000064_c0_s0_use_e0_exclude_c0_s0));
wire blk1000065_r0_live = blk1000065_r0_token_q;
wire [7:0] direct_out_b1000065_c0_s3_use_e0_exclude_c0_s3;
wire [6:0] direct_out_b1000065_c0_s4_use_e0_exclude_c0_s4 = direct_out_b1000065_c0_s3_use_e0_exclude_c0_s3[6:0];
wire blk1000066_r0_live = blk1000066_r0_token_q;
wire [2:0] direct_out_b1000066_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b1000066_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b1000066_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b1000066_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b1000066_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b1000066_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b1000066_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b1000066_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b1000066_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b1000066_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b1000066_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b1000066_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b1000066_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b1000066_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b1000066_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b1000066_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b1000066_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b1000066_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b1000066_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b1000066_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b1000066_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b1000066_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b1000066_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b1000066_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b1000066_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b1000066_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b1000066_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b1000066_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b1000066_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b1000066_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b1000066_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b1000066_c0_s13_use_e0_exclude_c0_s13 + 8'd6);
wire blk1000067_r0_live = blk1000067_r0_token_q;
wire [1:0] blk1000067_commit = {1'd0, blk1000067_r0_live};
wire [31:0] direct_out_b1000067_c0_s7_use_e0_exclude_c0_s7;
wire [31:0] direct_out_b1000067_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b1000067_c0_s7_use_e0_exclude_c0_s7 | 32'd1);
wire [7:0] direct_out_b1000067_c0_s10_use_e0_exclude_c0_s10;
wire [6:0] direct_out_b1000067_c0_s11_use_e0_exclude_c0_s11 = direct_out_b1000067_c0_s10_use_e0_exclude_c0_s10[6:0];
wire blk1000068_r0_live = blk1000068_r0_token_q;
wire blk1000070_r0_live = blk1000070_r0_token_q;
wire blk1000072_r0_live = blk1000072_r0_token_q;
wire blk1000075_r0_live = blk1000075_r0_token_q;
wire blk1000076_r0_live = blk1000076_r0_token_q;
wire blk1000076_r0_c0_commit = (blk1000076_r0_live & stream_pin_endpoint1_available);
wire blk1000001_r0_take_0 = (blk1000001_r0_c1_active & blk1000001_c1_branch_use_e1);
wire blk1000001_r0_take_1 = (blk1000001_r0_c1_active & (!blk1000001_c1_branch_use_e1));
wire blk1000002_r0_take_0 = (blk1000002_r0_live & stream_pin_endpoint2_offer_credit);
wire blk1000002_r0_take_1 = (blk1000002_r0_live & (!stream_pin_endpoint2_offer_credit));
wire blk1000003_r0_take_0 = (blk1000003_r0_live & blk1000003_c0_branch_use_e0);
wire blk1000003_r0_take_1 = (blk1000003_r0_live & (!blk1000003_c0_branch_use_e0));
wire blk1000005_r0_take_0 = (blk1000005_r0_live & direct_out_b1000005_c0_s3_use_e0_exclude_c0_s3);
wire blk1000005_r0_take_1 = (blk1000005_r0_live & (!direct_out_b1000005_c0_s3_use_e0_exclude_c0_s3));
wire blk1000006_r0_take_0 = (blk1000006_r0_live & stream_pin_endpoint1_offer_credit);
wire blk1000006_r0_take_1 = (blk1000006_r0_live & (!stream_pin_endpoint1_offer_credit));
wire blk1000008_r0_take_0 = (blk1000008_r0_live & direct_out_b1000008_c0_s2_use_e0_exclude_c0_s2);
wire blk1000008_r0_take_1 = (blk1000008_r0_live & (!direct_out_b1000008_c0_s2_use_e0_exclude_c0_s2));
wire blk1000009_r0_take_0 = (blk1000009_r0_live & direct_out_b1000009_c0_s0_use_e0_exclude_c0_s0);
wire blk1000009_r0_take_1 = (blk1000009_r0_live & (!direct_out_b1000009_c0_s0_use_e0_exclude_c0_s0));
wire blk1000011_r0_take_0 = (blk1000011_r0_live & direct_out_b1000011_c0_s0_use_e0_exclude_c0_s0);
wire blk1000011_r0_take_1 = (blk1000011_r0_live & (!direct_out_b1000011_c0_s0_use_e0_exclude_c0_s0));
wire blk1000013_r0_take_0 = (blk1000013_r0_live & blk1000013_c0_branch_use_e0);
wire blk1000013_r0_take_1 = (blk1000013_r0_live & (!blk1000013_c0_branch_use_e0));
wire blk1000015_r0_take_0 = (blk1000015_r0_c2_active & blk1000015_c2_branch_use_e2);
wire blk1000015_r0_take_1 = (blk1000015_r0_c2_active & (!blk1000015_c2_branch_use_e2));
wire blk1000016_r0_take_0 = (blk1000016_r0_live & blk1000016_c0_branch_use_e0);
wire blk1000016_r0_take_1 = (blk1000016_r0_live & (!blk1000016_c0_branch_use_e0));
wire blk1000018_r0_take_0 = (blk1000018_r0_live & blk1000018_c0_branch_use_e0);
wire blk1000018_r0_take_1 = (blk1000018_r0_live & (!blk1000018_c0_branch_use_e0));
wire blk1000019_r0_take_0 = (blk1000019_r0_live & blk1000019_c0_branch_use_e0);
wire blk1000019_r0_take_1 = (blk1000019_r0_live & (!blk1000019_c0_branch_use_e0));
wire blk1000020_r0_take_0 = ((blk1000020_r0_live & blk1000020_c0_branch_use_e0) & blk1000020_c0_branch_1t_use_e0);
wire blk1000020_r0_take_1 = ((blk1000020_r0_live & blk1000020_c0_branch_use_e0) & blk1000020_c0_branch_1f_use_e0);
wire blk1000020_r0_take_2 = ((blk1000020_r0_live & blk1000020_c0_branch_0f_use_e0) & blk1000020_c0_branch_2t_use_e0);
wire blk1000020_r0_take_3 = ((blk1000020_r0_live & blk1000020_c0_branch_0f_use_e0) & blk1000020_c0_branch_2f_use_e0);
wire blk1000022_r0_take_0 = (blk1000022_r0_live & blk1000022_c0_branch_use_e0);
wire blk1000022_r0_take_1 = (blk1000022_r0_live & (!blk1000022_c0_branch_use_e0));
wire blk1000024_r0_take_0 = (blk1000024_r0_live & blk1000024_c0_branch_use_e0);
wire blk1000024_r0_take_1 = (blk1000024_r0_live & (!blk1000024_c0_branch_use_e0));
wire blk1000025_r0_take_0 = (blk1000025_r0_c2_active & direct_out_b1000025_c2_s3_use_e2_exclude_c2_s3);
wire blk1000025_r0_take_1 = (blk1000025_r0_c2_active & (!direct_out_b1000025_c2_s3_use_e2_exclude_c2_s3));
wire blk1000027_r0_take_0 = ((blk1000027_r0_c1_active & blk1000027_c1_branch_use_e1) & blk1000027_c1_branch_1t_use_e1);
wire blk1000027_r0_take_1 = ((blk1000027_r0_c1_active & blk1000027_c1_branch_use_e1) & blk1000027_c1_branch_1f_use_e1);
wire blk1000027_r0_take_2 = (((blk1000027_r0_c1_active & blk1000027_c1_branch_0f_use_e1) & blk1000027_c1_branch_2t_use_e1) & blk1000027_c1_branch_5t_use_e1);
wire blk1000027_r0_take_3 = ((((blk1000027_r0_c1_active & blk1000027_c1_branch_0f_use_e1) & blk1000027_c1_branch_2t_use_e1) & blk1000027_c1_branch_5f_use_e1) & blk1000027_c1_branch_6t_use_e1);
wire blk1000027_r0_take_4 = ((((blk1000027_r0_c1_active & blk1000027_c1_branch_0f_use_e1) & blk1000027_c1_branch_2t_use_e1) & blk1000027_c1_branch_5f_use_e1) & blk1000027_c1_branch_6f_use_e1);
wire blk1000027_r0_take_5 = (((blk1000027_r0_c1_active & blk1000027_c1_branch_0f_use_e1) & blk1000027_c1_branch_2f_use_e1) & blk1000027_c1_branch_3t_use_e1);
wire blk1000027_r0_take_6 = ((((blk1000027_r0_c1_active & blk1000027_c1_branch_0f_use_e1) & blk1000027_c1_branch_2f_use_e1) & blk1000027_c1_branch_3f_use_e1) & blk1000027_c1_branch_4t_use_e1);
wire blk1000027_r0_take_7 = ((((blk1000027_r0_c1_active & blk1000027_c1_branch_0f_use_e1) & blk1000027_c1_branch_2f_use_e1) & blk1000027_c1_branch_3f_use_e1) & blk1000027_c1_branch_4f_use_e1);
wire blk1000034_r0_take_0 = (blk1000034_r0_live & blk1000034_c0_branch_use_e0);
wire blk1000034_r0_take_1 = ((blk1000034_r0_live & blk1000034_c0_branch_0f_use_e0) & blk1000034_c0_branch_1t_use_e0);
wire blk1000034_r0_take_2 = ((blk1000034_r0_live & blk1000034_c0_branch_0f_use_e0) & blk1000034_c0_branch_1f_use_e0);
wire blk1000036_r0_take_0 = (blk1000036_r0_live & blk1000036_c0_branch_use_e0);
wire blk1000036_r0_take_1 = ((blk1000036_r0_live & blk1000036_c0_branch_0f_use_e0) & blk1000036_c0_branch_1t_use_e0);
wire blk1000036_r0_take_2 = ((blk1000036_r0_live & blk1000036_c0_branch_0f_use_e0) & blk1000036_c0_branch_1f_use_e0);
wire blk1000039_r0_take_0 = (blk1000039_r0_c2_active & blk1000039_c2_branch_use_e2);
wire blk1000039_r0_take_1 = (blk1000039_r0_c2_active & (!blk1000039_c2_branch_use_e2));
wire blk1000040_r0_take_0 = (blk1000040_r0_live & blk1000040_c0_branch_use_e0);
wire blk1000040_r0_take_1 = (blk1000040_r0_live & (!blk1000040_c0_branch_use_e0));
wire blk1000042_r0_take_0 = ((blk1000042_r0_live & blk1000042_c0_branch_use_e0) & blk1000042_c0_branch_1t_use_e0);
wire blk1000042_r0_take_1 = ((blk1000042_r0_live & blk1000042_c0_branch_use_e0) & blk1000042_c0_branch_1f_use_e0);
wire blk1000042_r0_take_2 = (blk1000042_r0_live & blk1000042_c0_branch_0f_use_e0);
wire blk1000046_r0_take_0 = (blk1000046_r0_live & direct_out_b1000046_c0_s3_use_e0_exclude_c0_s3);
wire blk1000046_r0_take_1 = (blk1000046_r0_live & (!direct_out_b1000046_c0_s3_use_e0_exclude_c0_s3));
wire blk1000048_r0_take_0 = (blk1000048_r0_live & blk1000048_c0_branch_use_e0);
wire blk1000048_r0_take_1 = (blk1000048_r0_live & (!blk1000048_c0_branch_use_e0));
wire blk1000050_r0_take_0 = (blk1000050_r0_live & blk1000050_c0_branch_use_e0);
wire blk1000050_r0_take_1 = (blk1000050_r0_live & (!blk1000050_c0_branch_use_e0));
wire blk1000057_r0_take_0 = (blk1000057_r0_c2_active & direct_out_b1000057_c2_s3_use_e2_exclude_c2_s3);
wire blk1000057_r0_take_1 = (blk1000057_r0_c2_active & (!direct_out_b1000057_c2_s3_use_e2_exclude_c2_s3));
wire blk1000059_r0_take_0 = (blk1000059_r0_live & blk1000059_c0_branch_use_e0);
wire blk1000059_r0_take_1 = (blk1000059_r0_live & (!blk1000059_c0_branch_use_e0));
wire blk1000060_r0_take_0 = (blk1000060_r0_live & blk1000060_c0_branch_use_e0);
wire blk1000060_r0_take_1 = (blk1000060_r0_live & (!blk1000060_c0_branch_use_e0));
wire blk1000064_r0_take_0 = (blk1000064_r0_live & blk1000064_c0_branch_use_e0);
wire blk1000064_r0_take_1 = (blk1000064_r0_live & (!blk1000064_c0_branch_use_e0));
wire blk1000001_r0_reset = (blk1000055_r0_live | (blk1000001_r0_take_0 | blk1000001_r0_take_1));
wire blk1000015_r0_reset = ((blk1000007_r0_live | blk1000009_r0_take_0) | (blk1000015_r0_take_0 | blk1000015_r0_take_1));
wire blk1000025_r0_reset = (blk1000009_r0_take_1 | (blk1000025_r0_take_0 | blk1000025_r0_take_1));
wire blk1000027_r0_reset = (blk1000011_r0_take_0 | (((((((blk1000027_r0_take_0 | blk1000027_r0_take_1) | blk1000027_r0_take_2) | blk1000027_r0_take_3) | blk1000027_r0_take_4) | blk1000027_r0_take_5) | blk1000027_r0_take_6) | blk1000027_r0_take_7));
wire blk1000039_r0_reset = (blk1000019_r0_take_0 | (blk1000039_r0_take_0 | blk1000039_r0_take_1));
wire blk1000057_r0_reset = (blk1000016_r0_take_0 | (blk1000057_r0_take_0 | blk1000057_r0_take_1));
wire blk1000062_r0_reset = (blk1000060_r0_take_0 | blk1000062_r0_c1_active);
wire stream_capture_b15_c1_p0_take_r0;
wire stream_capture_b15_c1_p0_present = (blk1000015_r0_c1_active & (stream_capture_b15_c1_p0_full_r0 | stream_capture_b15_c1_p0_take_r0));
wire stream_capture_b15_c1_p0_write = ((blk1000015_r0_c1_active & (!(stream_capture_b15_c1_p0_full_r0 | stream_capture_b15_c1_p0_take_r0))) | stream_capture_b15_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire [31:0] stream_payload_b76_c0_p1_r0_f0;
wire [31:0] stream_payload_b76_c0_p1_r0_f1;
wire [31:0] stream_payload_b76_c0_p1_r0_f2;
wire [31:0] stream_payload_b76_c0_p1_r0_f3;
wire [31:0] stream_payload_b76_c0_p1_r0_f4;
wire [31:0] stream_payload_b76_c0_p1_r0_f5;
wire [31:0] stream_payload_b76_c0_p1_r0_f6;
wire [31:0] stream_payload_b76_c0_p1_r0_f7;
wire operator0_request = (blk1000001_r0_live & blk1000001_commit[0]);
wire operator3_request = (blk1000062_r0_live & blk1000062_commit[0]);
wire operator1_request = (blk1000025_r0_live & blk1000025_commit[0]);
wire operator2_request = (blk1000057_r0_live & blk1000057_commit[0]);
wire operator0_body_slot0_live = (operator0_request | operator0_body_slot0_live_q);
wire [1:0] operator0_body_slot0_age = (operator0_request ? 2'd0 : operator0_body_slot0_age_q);
wire [1:0] operator0_body_slot0_age_saved = operator0_body_slot0_age_q;
wire operator0_body_operator0_event1_s0 = (operator0_body_slot0_live_q & ($unsigned({{62{1'b0}}, operator0_body_slot0_age_saved}) == $unsigned(64'd1)));
wire operator3_body_slot0_live = (operator3_request | operator3_body_slot0_live_q);
wire [1:0] operator3_body_slot0_age = (operator3_request ? 2'd0 : operator3_body_slot0_age_q);
wire [6:0] operator3_body_slot0_scalar0_owner0;
wire operator3_body_operator3_event0_s0 = (operator3_request & (!operator3_body_slot0_age));
wire operator1_body_start = (operator1_request | operator2_request);
wire operator1_body_complete;
wire operator1_body_head = operator1_body_head_q;
wire operator1_body_tail = operator1_body_tail_q;
wire operator1_body_slot0_start = (operator1_body_start & (!operator1_body_head));
wire operator1_body_slot0_done = (operator1_body_complete & (!operator1_body_tail));
wire operator1_body_slot0_owner = (operator1_body_slot0_start ? operator2_request : operator1_body_slot0_owner_q);
wire [1:0] operator1_body_slot0_age = (operator1_body_slot0_start ? 2'd0 : operator1_body_slot0_age_q);
wire [1:0] operator1_body_slot0_age_saved = operator1_body_slot0_age_q;
wire [6:0] operator1_body_slot0_scalar0_owner0;
wire [6:0] operator1_body_slot0_scalar0_owner1;
wire [6:0] operator1_body_slot0_scalar0 = (((!operator1_body_slot0_owner) ? operator1_body_slot0_scalar0_owner0 : 7'd0) | (($unsigned(operator1_body_slot0_owner) == $unsigned(1'd1)) ? operator1_body_slot0_scalar0_owner1 : 7'd0));
wire operator1_body_slot1_start = (operator1_body_start & ($unsigned(operator1_body_head) == $unsigned(1'd1)));
wire operator1_body_slot1_done = (operator1_body_complete & ($unsigned(operator1_body_tail) == $unsigned(1'd1)));
wire operator1_body_slot1_owner = (operator1_body_slot1_start ? operator2_request : operator1_body_slot1_owner_q);
wire [1:0] operator1_body_slot1_age = (operator1_body_slot1_start ? 2'd0 : operator1_body_slot1_age_q);
wire [1:0] operator1_body_slot1_age_saved = operator1_body_slot1_age_q;
wire [6:0] operator1_body_slot1_scalar0_owner0;
wire [6:0] operator1_body_slot1_scalar0_owner1;
wire [6:0] operator1_body_slot1_scalar0 = (((!operator1_body_slot1_owner) ? operator1_body_slot1_scalar0_owner0 : 7'd0) | (($unsigned(operator1_body_slot1_owner) == $unsigned(1'd1)) ? operator1_body_slot1_scalar0_owner1 : 7'd0));
wire operator1_body_old_completed_owner = (((!operator1_body_tail) ? operator1_body_slot0_owner_q : 1'd0) | (($unsigned(operator1_body_tail) == $unsigned(1'd1)) ? operator1_body_slot1_owner_q : 1'd0));
wire operator1_complete = (operator1_body_complete & (!operator1_body_old_completed_owner));
wire operator2_complete = (operator1_body_complete & ($unsigned(operator1_body_old_completed_owner) == $unsigned(1'd1)));
wire operator1_body_operator1_event0_s0 = ((operator1_body_slot0_start & (!operator1_body_slot0_owner)) & (!(|operator1_body_slot0_age)));
wire operator1_body_operator1_event0_s1 = ((operator1_body_slot1_start & (!operator1_body_slot1_owner)) & (!(|operator1_body_slot1_age)));
wire operator1_body_operator1_event0 = (operator1_body_operator1_event0_s0 | operator1_body_operator1_event0_s1);
wire operator1_body_operator2_event0_s0 = ((operator1_body_slot0_start & ($unsigned(operator1_body_slot0_owner) == $unsigned(1'd1))) & (!(|operator1_body_slot0_age)));
wire operator1_body_operator2_event0_s1 = ((operator1_body_slot1_start & ($unsigned(operator1_body_slot1_owner) == $unsigned(1'd1))) & (!(|operator1_body_slot1_age)));
wire operator1_body_operator2_event0 = (operator1_body_operator2_event0_s0 | operator1_body_operator2_event0_s1);
wire operator1_body_p0_0_transfer = (operator1_body_operator1_event0 | operator1_body_operator2_event0);
wire operator1_body_p0_0_cursor = operator1_body_p0_0_cursor_q;
wire operator1_body_p0_0_read_cursor = ((operator1_body_start & (operator1_body_complete & ($unsigned((($unsigned(operator1_body_p0_0_cursor) == $unsigned(1'd1)) ? 1'd0 : (operator1_body_p0_0_cursor + 1'd1))) == $unsigned(operator1_body_head)))) ? operator1_body_head : operator1_body_p0_0_cursor);
wire operator1_body_p0_0_owner = (((!operator1_body_p0_0_read_cursor) ? operator1_body_slot0_owner : 1'd0) | (($unsigned(operator1_body_p0_0_read_cursor) == $unsigned(1'd1)) ? operator1_body_slot1_owner : 1'd0));
wire [6:0] operator1_body_p0_0_source = (((!operator1_body_p0_0_read_cursor) ? operator1_body_slot0_scalar0 : 7'd0) | (($unsigned(operator1_body_p0_0_read_cursor) == $unsigned(1'd1)) ? operator1_body_slot1_scalar0 : 7'd0));
wire operator1_body_p0_0_active = (($unsigned(operator1_body_p0_0_cursor) != $unsigned(operator1_body_head)) | operator1_body_start);
wire operator1_p0_0_active = (operator1_body_p0_0_active & (!operator1_body_p0_0_owner));
wire operator2_p0_0_active = (operator1_body_p0_0_active & ($unsigned(operator1_body_p0_0_owner) == $unsigned(1'd1)));
wire operator1_body_operator1_event1_s0 = ((operator1_body_slot0_live_q & (!operator1_body_slot0_owner_q)) & ($unsigned({{62{1'b0}}, operator1_body_slot0_age_saved}) == $unsigned(64'd2)));
wire operator1_body_operator1_event1_s1 = ((operator1_body_slot1_live_q & (!operator1_body_slot1_owner_q)) & ($unsigned({{62{1'b0}}, operator1_body_slot1_age_saved}) == $unsigned(64'd2)));
wire operator1_body_operator1_event1 = (operator1_body_operator1_event1_s0 | operator1_body_operator1_event1_s1);
wire operator1_body_operator2_event1_s0 = ((operator1_body_slot0_live_q & ($unsigned(operator1_body_slot0_owner_q) == $unsigned(1'd1))) & ($unsigned({{62{1'b0}}, operator1_body_slot0_age_saved}) == $unsigned(64'd2)));
wire operator1_body_operator2_event1_s1 = ((operator1_body_slot1_live_q & ($unsigned(operator1_body_slot1_owner_q) == $unsigned(1'd1))) & ($unsigned({{62{1'b0}}, operator1_body_slot1_age_saved}) == $unsigned(64'd2)));
wire operator1_body_operator2_event1 = (operator1_body_operator2_event1_s0 | operator1_body_operator2_event1_s1);
wire operator1_body_p2_0_cursor = operator1_body_p2_0_cursor_q;
wire operator1_body_p2_0_owner = (((!operator1_body_p2_0_cursor) ? operator1_body_slot0_owner : 1'd0) | (($unsigned(operator1_body_p2_0_cursor) == $unsigned(1'd1)) ? operator1_body_slot1_owner : 1'd0));
wire operator1_body_p2_0_active = (($unsigned(operator1_body_p2_0_cursor) != $unsigned(operator1_body_head)) | operator1_body_start);
wire operator1_p2_0_active = (operator1_body_p2_0_active & (!operator1_body_p2_0_owner));
wire operator2_p2_0_active = (operator1_body_p2_0_active & ($unsigned(operator1_body_p2_0_owner) == $unsigned(1'd1)));
wire [31:0] blk1000015_write_1_1_4127_data = (stream_capture_b15_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk1000015_write_1_1_4299_data = (stream_capture_b15_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk1000015_write_1_1_4300_data = (stream_capture_b15_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk1000015_write_1_1_4301_data = (stream_capture_b15_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk1000015_write_1_1_4302_data = (stream_capture_b15_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk1000015_write_1_1_4303_data = (stream_capture_b15_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk1000015_write_1_1_4304_data = (stream_capture_b15_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk1000015_write_1_1_4305_data = (stream_capture_b15_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_ce_drive = (blk1000039_r0_live & blk1000039_r0_c0_active);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [31:0] arch_r4096;
initial arch_r4096 = 0;
reg [31:0] arch_r4097;
initial arch_r4097 = 0;
reg [31:0] arch_r4098;
initial arch_r4098 = 0;
reg [31:0] arch_r4099;
initial arch_r4099 = 0;
reg [31:0] arch_r4100;
initial arch_r4100 = 0;
reg [31:0] arch_r4101;
initial arch_r4101 = 0;
reg [31:0] arch_r4102;
initial arch_r4102 = 0;
reg [31:0] arch_r4103;
initial arch_r4103 = 0;
reg arch_r4104;
initial arch_r4104 = 0;
reg [7:0] arch_r4105;
initial arch_r4105 = 0;
reg arch_r4106;
initial arch_r4106 = 0;
reg [31:0] arch_r4107;
initial arch_r4107 = 0;
reg [31:0] arch_r4108;
initial arch_r4108 = 0;
reg [6:0] arch_r4109;
initial arch_r4109 = 0;
reg [3:0] arch_r4110;
initial arch_r4110 = 0;
reg [31:0] arch_r4111;
initial arch_r4111 = 0;
reg [1:0] arch_r4112;
initial arch_r4112 = 0;
reg [6:0] arch_r4113;
initial arch_r4113 = 0;
reg [6:0] arch_r4114;
initial arch_r4114 = 0;
reg [31:0] arch_r4115;
initial arch_r4115 = 0;
reg [31:0] arch_r4116;
initial arch_r4116 = 0;
reg arch_r4117;
initial arch_r4117 = 0;
reg [31:0] arch_r4118;
initial arch_r4118 = 0;
reg [31:0] arch_r4119;
initial arch_r4119 = 32'h1;
reg [31:0] arch_r4120;
initial arch_r4120 = 0;
reg [31:0] arch_r4121;
initial arch_r4121 = 0;
reg arch_r4122;
initial arch_r4122 = 0;
reg [31:0] arch_r4127;
initial arch_r4127 = 0;
reg [3:0] arch_r4143;
initial arch_r4143 = 0;
reg [31:0] arch_r4144;
initial arch_r4144 = 0;
reg [3:0] arch_r4145;
initial arch_r4145 = 0;
reg [31:0] arch_r4146;
initial arch_r4146 = 0;
reg arch_r4179;
initial arch_r4179 = 0;
reg [1:0] arch_r4182;
initial arch_r4182 = 0;
reg [31:0] arch_r4183;
initial arch_r4183 = 0;
reg [31:0] arch_r4185;
initial arch_r4185 = 0;
reg [31:0] arch_r4267;
initial arch_r4267 = 0;
reg [31:0] arch_r4299;
initial arch_r4299 = 0;
reg [31:0] arch_r4300;
initial arch_r4300 = 0;
reg [31:0] arch_r4301;
initial arch_r4301 = 0;
reg [31:0] arch_r4302;
initial arch_r4302 = 0;
reg [31:0] arch_r4303;
initial arch_r4303 = 0;
reg [31:0] arch_r4304;
initial arch_r4304 = 0;
reg [31:0] arch_r4305;
initial arch_r4305 = 0;
reg arch_r4306;
initial arch_r4306 = 0;
reg arch_r4418;
initial arch_r4418 = 0;
reg [31:0] arch_r4419;
initial arch_r4419 = 0;
reg [9:0] arch_r4466;
initial arch_r4466 = 0;
reg [7:0] arch_r4467;
initial arch_r4467 = 0;
wire [31:0] arch_r4126 = arch_r4118;
wire [31:0] arch_r4125 = arch_r4119;
wire arch_r4431 = arch_r4179;

// FU c0.int_mul__w26__u15__s12__VDSP1[0]
wire [25:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(26),
    .A_WIDTH(15),
    .B_WIDTH(12),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(26),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w26__u15__s12__VDSP1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w26__u15__s12__VDSP1_0_ce_drive),
    .din0(direct_out_b1000039_c0_s0_use_e0_exclude_c0_s0),
    .din1(12'd1875),
    .dout(fu_c0_int_mul__w26__u15__s12__VDSP1_0_y)
);

// bank_1 (1024 words × 32 bits)
wire bank_1_p0_en;
wire [9:0] bank_1_p0_addr;
wire signed [31:0] bank_1_p0_wdata;
wire bank_1_p1_en;
wire signed [31:0] bank_1_p1_rdata;
wire signed [31:0] bank_1_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(10), .DEPTH(1024), .RAM_STYLE("block"), .READ_LATENCY(1), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_1 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_1_p0_en),
    .w_addr(bank_1_p0_addr[9:0]),
    .w_data(bank_1_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_1_p1_en),
    .r_addr(direct_out_b1000027_c0_s1_use_e0_exclude_c0_s1[9:0]),
    .r_data(bank_1_p1_rdata), .r_data_native(bank_1_p1_rdata_native)
);

// bank_19 (128 words × 32 bits)
wire bank_19_p0_en;
wire [6:0] bank_19_p0_addr;
wire signed [31:0] bank_19_p0_wdata;
wire signed [31:0] bank_19_p0_rdata;
wire bank_19_p1_en;
wire [6:0] bank_19_p1_addr;
wire signed [31:0] bank_19_p1_rdata;
wire signed [31:0] bank_19_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(7), .DEPTH(128), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_19 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_19_p0_en),
    .w_addr(bank_19_p0_addr[6:0]),
    .w_data(bank_19_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_19_p1_en),
    .r_addr(bank_19_p1_addr[6:0]),
    .r_data(bank_19_p1_rdata), .r_data_native(bank_19_p1_rdata_native)
);

// bank_20 (128 words × 4 bits)
wire bank_20_p0_en;
wire [6:0] bank_20_p0_addr;
wire signed [3:0] bank_20_p0_wdata;
wire bank_20_p1_en;
wire [6:0] bank_20_p1_addr;
wire signed [3:0] bank_20_p1_rdata;
wire signed [3:0] bank_20_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(4), .ADDR_W(7), .DEPTH(128), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(4), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_20 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_20_p0_en),
    .w_addr(bank_20_p0_addr[6:0]),
    .w_data(bank_20_p0_wdata[3:0]),
    .w_be(1'd1),
    .r_en(bank_20_p1_en),
    .r_addr(bank_20_p1_addr[6:0]),
    .r_data(bank_20_p1_rdata), .r_data_native(bank_20_p1_rdata_native)
);

// bank_21 (128 words × 32 bits)
wire bank_21_p0_en;
wire [6:0] bank_21_p0_addr;
wire signed [31:0] bank_21_p0_wdata;
wire bank_21_p1_en;
wire [6:0] bank_21_p1_addr;
wire signed [31:0] bank_21_p1_rdata;
wire signed [31:0] bank_21_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(7), .DEPTH(128), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_21 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_21_p0_en),
    .w_addr(bank_21_p0_addr[6:0]),
    .w_data(bank_21_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_21_p1_en),
    .r_addr(bank_21_p1_addr[6:0]),
    .r_data(bank_21_p1_rdata), .r_data_native(bank_21_p1_rdata_native)
);

// Registered-read memory load pipeline

wire signed [31:0] mem_ld_k20_p1_w32s = {{28{bank_20_p1_rdata[3]}}, bank_20_p1_rdata};
wire rr_f2_i0_done;
wire rr_f2_i0_ret;
wire [31:0] rr_f2_i0_out_scalar_0;
`ifdef SIDERIX_OBSERVE
assign u_rr_f2_i0.siderix_observe = siderix_observe;
assign u_rr_f2_i0.siderix_clock = siderix_clock;
assign u_rr_f2_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f2_i0.siderix_process = siderix_process;
always_comb u_rr_f2_i0.siderix_input_0 = siderix_input_0;
`endif
wire rr_f2_i1_start = (operator1_request || operator2_request);
wire rr_f2_i1_done;
wire rr_f2_i1_ret;
wire [31:0] rr_f2_i1_out_scalar_0;
wire rr_f2_i1_bank_19_p1_en;
wire rr_f2_i1_bank_19_p1_we;
wire rr_f2_i1_bank_19_p1_be;
wire [6:0] rr_f2_i1_bank_19_p1_addr;
wire [31:0] rr_f2_i1_bank_19_p1_wdata;
wire rr_f2_i1_event_memory_0;
`ifdef SIDERIX_OBSERVE
assign u_rr_f2_i1.siderix_observe = siderix_observe;
assign u_rr_f2_i1.siderix_clock = siderix_clock;
assign u_rr_f2_i1.siderix_transcript = siderix_transcript;
always_comb u_rr_f2_i1.siderix_process = siderix_process;
always_comb if (operator1_p0_0_active) u_rr_f2_i1.siderix_input_0 = ""; else if (operator2_p0_0_active) u_rr_f2_i1.siderix_input_0 = ""; else u_rr_f2_i1.siderix_input_0 = "";
`endif
wire rr_f2_i3_done;
wire rr_f2_i3_ret;
wire rr_f2_i3_bank_19_p0_en;
wire rr_f2_i3_bank_19_p0_we;
wire rr_f2_i3_bank_19_p0_be;
wire [6:0] rr_f2_i3_bank_19_p0_addr;
wire [31:0] rr_f2_i3_bank_19_p0_wdata;
wire rr_f2_i3_event_memory_0;
`ifdef SIDERIX_OBSERVE
assign u_rr_f2_i3.siderix_observe = siderix_observe;
assign u_rr_f2_i3.siderix_clock = siderix_clock;
assign u_rr_f2_i3.siderix_transcript = siderix_transcript;
always_comb u_rr_f2_i3.siderix_process = siderix_process;
always_comb u_rr_f2_i3.siderix_input_0 = "";
`endif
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
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = 1'd0;
assign stream_pin_endpoint1_quota = blk1000076_r0_live;
assign stream_pin_endpoint1_enqueue = blk1000076_r0_c0_commit;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_payload_b76_c0_p1_r0_f0;
assign stream_pin_endpoint1_field1 = stream_payload_b76_c0_p1_r0_f1;
assign stream_pin_endpoint1_field2 = stream_payload_b76_c0_p1_r0_f2;
assign stream_pin_endpoint1_field3 = stream_payload_b76_c0_p1_r0_f3;
assign stream_pin_endpoint1_field4 = stream_payload_b76_c0_p1_r0_f4;
assign stream_pin_endpoint1_field5 = stream_payload_b76_c0_p1_r0_f5;
assign stream_pin_endpoint1_field6 = stream_payload_b76_c0_p1_r0_f6;
assign stream_pin_endpoint1_field7 = stream_payload_b76_c0_p1_r0_f7;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = blk1000004_r0_live;
assign stream_pin_endpoint2_enqueue = blk1000004_r0_c0_commit;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = direct_out_b1000004_c0_s1_use_e0_exclude_c0_s1;
siderix_kernel__cplane_pacer_f2_region_0_op0 u_rr_f2_i0 (
    .clk(clk),
    .rst_n(rst_n),
    .start(operator0_request),
    .done(rr_f2_i0_done),
    .ret(rr_f2_i0_ret),
    .out_scalar_0(rr_f2_i0_out_scalar_0),
    .time_count_arg3(in_param_0)
);
siderix_kernel__cplane_pacer_f2_region_3_op3 u_rr_f2_i1 (
    .clk(clk),
    .rst_n(rst_n),
    .start(rr_f2_i1_start),
    .done(rr_f2_i1_done),
    .ret(rr_f2_i1_ret),
    .event_memory_0(rr_f2_i1_event_memory_0),
    .out_scalar_0(rr_f2_i1_out_scalar_0),
    .time_count_arg3((operator1_p0_0_active) ? (operator1_body_p0_0_source) : ((operator2_p0_0_active) ? (operator1_body_p0_0_source) : (7'd0))),
    .bank_19_p1_en(rr_f2_i1_bank_19_p1_en),
    .bank_19_p1_we(rr_f2_i1_bank_19_p1_we),
    .bank_19_p1_addr(rr_f2_i1_bank_19_p1_addr),
    .bank_19_p1_wdata(rr_f2_i1_bank_19_p1_wdata),
    .bank_19_p1_be(rr_f2_i1_bank_19_p1_be),
    .bank_19_p1_rdata(bank_19_p1_rdata)
);
siderix_kernel__cplane_pacer_f2_region_7_op7 u_rr_f2_i3 (
    .clk(clk),
    .rst_n(rst_n),
    .start(operator3_request),
    .done(rr_f2_i3_done),
    .ret(rr_f2_i3_ret),
    .event_memory_0(rr_f2_i3_event_memory_0),
    .time_count_arg3(operator3_body_slot0_scalar0_owner0),
    .bank_19_p0_en(rr_f2_i3_bank_19_p0_en),
    .bank_19_p0_we(rr_f2_i3_bank_19_p0_we),
    .bank_19_p0_addr(rr_f2_i3_bank_19_p0_addr),
    .bank_19_p0_wdata(rr_f2_i3_bank_19_p0_wdata),
    .bank_19_p0_be(rr_f2_i3_bank_19_p0_be),
    .bank_19_p0_rdata(bank_19_p0_rdata)
);
assign blk1000001_c1_branch_use_e1 = ($unsigned({{31{1'b0}}, arch_r4106}) != $unsigned(32'd1));
assign blk1000003_c0_branch_use_e0 = arch_r4104;
assign direct_out_b1000004_c0_s1_use_e0_exclude_c0_s1 = arch_r4105;
assign direct_out_b1000005_c0_s0_use_e0_exclude_c0_s0 = arch_r4121[0];
assign direct_out_b1000005_c0_s2_use_e0_exclude_c0_s2 = (|arch_r4118);
assign direct_out_b1000007_c0_s0_use_e0_exclude_c0_s0 = (arch_r4119 + 32'd1);
assign direct_out_b1000008_c0_s0_use_e0_exclude_c0_s0 = ({{30{1'b0}}, arch_r4112} << 24);
wire [7:0] direct_out_b1000008_c0_s3_use_e0_exclude_c0_s3 = {{6{1'b0}}, arch_r4112};
assign direct_out_b1000009_c0_s0_use_e0_exclude_c0_s0 = (!(|{{24{1'b0}}, arch_r4467}));
assign direct_out_b1000011_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r4467}) == $unsigned(32'd3));
wire [9:0] direct_out_b1000011_c0_s1_use_e0_exclude_c0_s1 = ({{3{1'b0}}, arch_r4109} << 3);
assign direct_out_b1000013_c0_s0_use_e0_exclude_c0_s0 = (arch_r4107 + 32'd1);
wire direct_out_b1000013_c0_s1_use_e0_exclude_c0_s1 = (!(|arch_r4107));
wire [31:0] direct_out_b1000013_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b1000013_c0_s1_use_e0_exclude_c0_s1 ? arch_r4096 : 32'd0);
wire direct_out_b1000013_c0_s3_use_e0_exclude_c0_s3 = ($unsigned(arch_r4107) == $unsigned(32'd1));
wire [31:0] direct_out_b1000013_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b1000013_c0_s3_use_e0_exclude_c0_s3 ? arch_r4097 : direct_out_b1000013_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b1000013_c0_s5_use_e0_exclude_c0_s5 = ($unsigned(arch_r4107) == $unsigned(32'd2));
wire [31:0] direct_out_b1000013_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b1000013_c0_s5_use_e0_exclude_c0_s5 ? arch_r4098 : direct_out_b1000013_c0_s4_use_e0_exclude_c0_s4);
wire direct_out_b1000013_c0_s7_use_e0_exclude_c0_s7 = ($unsigned(arch_r4107) == $unsigned(32'd3));
wire [31:0] direct_out_b1000013_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b1000013_c0_s7_use_e0_exclude_c0_s7 ? arch_r4099 : direct_out_b1000013_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b1000013_c0_s9_use_e0_exclude_c0_s9 = ($unsigned(arch_r4107) == $unsigned(32'd4));
wire [31:0] direct_out_b1000013_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b1000013_c0_s9_use_e0_exclude_c0_s9 ? arch_r4100 : direct_out_b1000013_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b1000013_c0_s11_use_e0_exclude_c0_s11 = ($unsigned(arch_r4107) == $unsigned(32'd5));
wire [31:0] direct_out_b1000013_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b1000013_c0_s11_use_e0_exclude_c0_s11 ? arch_r4101 : direct_out_b1000013_c0_s10_use_e0_exclude_c0_s10);
wire direct_out_b1000013_c0_s13_use_e0_exclude_c0_s13 = ($unsigned(arch_r4107) == $unsigned(32'd6));
wire [31:0] direct_out_b1000013_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b1000013_c0_s13_use_e0_exclude_c0_s13 ? arch_r4102 : direct_out_b1000013_c0_s12_use_e0_exclude_c0_s12);
wire direct_out_b1000013_c0_s15_use_e0_exclude_c0_s15 = ($unsigned(arch_r4107) == $unsigned(32'd7));
wire [9:0] direct_out_b1000013_c0_s16_use_e0_exclude_c0_s16 = (arch_r4466 + arch_r4107[9:0]);
wire [31:0] direct_out_b1000013_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b1000013_c0_s15_use_e0_exclude_c0_s15 ? arch_r4103 : direct_out_b1000013_c0_s14_use_e0_exclude_c0_s14);
wire [3:0] direct_out_b1000015_c2_s0_use_e2_exclude_c2_s0 = arch_r4127[3:0];
assign blk1000015_c2_branch_use_e2 = arch_r4306;
wire direct_out_b1000016_c0_s0_use_e0_exclude_c0_s0 = (!(|arch_r4126));
assign direct_out_b1000016_c0_s1_use_e0_exclude_c0_s1 = (arch_r4122 | direct_out_b1000016_c0_s0_use_e0_exclude_c0_s0);
assign blk1000018_c0_branch_use_e0 = ($signed(32'd4) < $signed({{28{1'b0}}, arch_r4143}));
assign direct_out_b1000019_c0_s0_use_e0_exclude_c0_s0 = ({{28{1'b0}}, arch_r4143} + 32'd4294967295);
assign blk1000020_c0_branch_use_e0 = ($signed(32'd8) < $signed({{28{1'b0}}, arch_r4143}));
assign blk1000020_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r4143}) == $unsigned(32'd9));
assign blk1000020_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4143}) != $unsigned(32'd9));
assign blk1000020_c0_branch_0f_use_e0 = (!($signed(32'd8) < $signed({{28{1'b0}}, arch_r4143})));
assign blk1000020_c0_branch_2t_use_e0 = ($unsigned({{28{1'b0}}, arch_r4143}) == $unsigned(32'd5));
assign blk1000020_c0_branch_2f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4143}) != $unsigned(32'd5));
assign blk1000022_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4143}) == $unsigned(32'd7));
assign blk1000024_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4143}) == $unsigned(32'd10));
assign captured_output_b25_child1_out0_e2_w32s = (operator1_body_operator1_event1 ? rr_f2_i1_out_scalar_0 : arch_r4267);
assign direct_out_b1000025_c2_s1_use_e2_exclude_c2_s1 = ($unsigned({{1{1'b0}}, direct_out_b1000025_c2_s0_use_e2_exclude_c2_s0}) == $unsigned(arch_r4119));
assign captured_output_b25_child1_out0_e2_w1s = (operator1_body_operator1_event1 ? rr_f2_i1_out_scalar_0[0] : arch_r4267[0]);
assign direct_out_b1000027_c0_s1_use_e0_exclude_c0_s1 = (arch_r4466 + arch_r4107[9:0]);
assign blk1000027_c1_branch_use_e1 = ($signed(32'd3) < $signed(arch_r4107));
assign blk1000027_c1_branch_1t_use_e1 = ($signed(32'd5) < $signed(arch_r4107));
assign blk1000027_c1_branch_1f_use_e1 = (!($signed(32'd5) < $signed(arch_r4107)));
assign blk1000027_c1_branch_0f_use_e1 = (!($signed(32'd3) < $signed(arch_r4107)));
assign blk1000027_c1_branch_2t_use_e1 = ($signed(32'd1) < $signed(arch_r4107));
assign blk1000027_c1_branch_5t_use_e1 = ($unsigned(arch_r4107) == $unsigned(32'd2));
assign blk1000027_c1_branch_5f_use_e1 = ($unsigned(arch_r4107) != $unsigned(32'd2));
assign blk1000027_c1_branch_6t_use_e1 = ($unsigned(arch_r4107) == $unsigned(32'd3));
assign blk1000027_c1_branch_6f_use_e1 = ($unsigned(arch_r4107) != $unsigned(32'd3));
assign blk1000027_c1_branch_2f_use_e1 = (!($signed(32'd1) < $signed(arch_r4107)));
assign blk1000027_c1_branch_3t_use_e1 = (!(|arch_r4107));
assign blk1000027_c1_branch_3f_use_e1 = (|arch_r4107);
assign blk1000027_c1_branch_4t_use_e1 = ($unsigned(arch_r4107) == $unsigned(32'd1));
assign blk1000027_c1_branch_4f_use_e1 = ($unsigned(arch_r4107) != $unsigned(32'd1));
assign blk1000034_c0_branch_use_e0 = ($unsigned(arch_r4107) == $unsigned(32'd4));
assign blk1000034_c0_branch_0f_use_e0 = ($unsigned(arch_r4107) != $unsigned(32'd4));
assign blk1000034_c0_branch_1t_use_e0 = ($unsigned(arch_r4107) == $unsigned(32'd5));
assign blk1000034_c0_branch_1f_use_e0 = ($unsigned(arch_r4107) != $unsigned(32'd5));
assign blk1000036_c0_branch_use_e0 = ($unsigned(arch_r4107) == $unsigned(32'd6));
assign blk1000036_c0_branch_0f_use_e0 = ($unsigned(arch_r4107) != $unsigned(32'd6));
assign blk1000036_c0_branch_1t_use_e0 = ($unsigned(arch_r4107) != $unsigned(32'd7));
assign blk1000036_c0_branch_1f_use_e0 = ($unsigned(arch_r4107) == $unsigned(32'd7));
assign direct_out_b1000039_c0_s0_use_e0_exclude_c0_s0 = arch_r4301[14:0];
assign direct_out_b1000039_c0_s2_use_e0_exclude_c0_s2 = (arch_r4127 >> 4);
wire [31:0] direct_out_b1000039_c2_s0_use_e2_exclude_c2_s0 = ({{17{1'b0}}, fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0]} << 17);
wire [31:0] direct_out_b1000039_c2_s1_use_e2_exclude_c2_s1 = (direct_out_b1000039_c2_s0_use_e2_exclude_c2_s0 + arch_r4302);
assign blk1000039_c2_branch_use_e2 = ($unsigned({{28{1'b0}}, arch_r4143}) == $unsigned(32'd1));
assign direct_out_b1000040_c0_s0_use_e0_exclude_c0_s0 = (arch_r4120 - arch_r4146);
assign direct_out_b1000040_c0_s2_use_e0_exclude_c0_s2 = (arch_r4122 | direct_out_b1000040_c0_s1_use_e0_exclude_c0_s1);
assign blk1000042_c0_branch_use_e0 = arch_r4122;
assign blk1000042_c0_branch_1t_use_e0 = (|arch_r4116);
assign blk1000042_c0_branch_1f_use_e0 = (!(|arch_r4116));
assign blk1000042_c0_branch_0f_use_e0 = (!arch_r4122);
wire direct_out_b1000043_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4145}) == $unsigned(32'd15));
assign direct_out_b1000043_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b1000043_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4145[2:0]);
wire [31:0] direct_out_b1000046_c0_s0_use_e0_exclude_c0_s0 = (arch_r4146 - arch_r4120);
assign direct_out_b1000046_c0_s1_use_e0_exclude_c0_s1 = ($signed(arch_r4116) < $signed(direct_out_b1000046_c0_s0_use_e0_exclude_c0_s0));
assign direct_out_b1000046_c0_s2_use_e0_exclude_c0_s2 = (|arch_r4116);
wire [31:0] direct_out_b1000048_c0_s0_use_e0_exclude_c0_s0 = (arch_r4120 + arch_r4115);
assign direct_out_b1000048_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b1000048_c0_s0_use_e0_exclude_c0_s0 - arch_r4146);
wire direct_out_b1000049_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4145}) == $unsigned(32'd15));
assign direct_out_b1000049_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b1000049_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4145[2:0]);
assign blk1000050_c0_branch_use_e0 = (!($unsigned(arch_r4126) < $unsigned(32'd128)));
wire direct_out_b1000052_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4145}) == $unsigned(32'd15));
assign direct_out_b1000052_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b1000052_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4145[2:0]);
assign direct_out_b1000053_c0_s0_use_e0_exclude_c0_s0 = (arch_r4125 + 32'd1);
assign direct_out_b1000054_c0_s0_use_e0_exclude_c0_s0 = (arch_r4125 + 32'd1);
assign direct_out_b1000054_c0_s1_use_e0_exclude_c0_s1 = arch_r4299[1:0];
wire direct_out_b1000054_c0_s5_use_e0_exclude_c0_s5 = (arch_r4117 & direct_out_b1000054_c0_s4_use_e0_exclude_c0_s4);
wire [31:0] direct_out_b1000054_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b1000054_c0_s5_use_e0_exclude_c0_s5 ? direct_out_b1000054_c0_s3_use_e0_exclude_c0_s3 : arch_r4125);
wire [31:0] direct_out_b1000054_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b1000054_c0_s5_use_e0_exclude_c0_s5 ? 32'd0 : arch_r4126);
assign captured_output_b57_child2_out0_e2_w32s = (operator1_body_operator2_event1 ? rr_f2_i1_out_scalar_0 : arch_r4419);
assign direct_out_b1000057_c2_s1_use_e2_exclude_c2_s1 = ($unsigned({{1{1'b0}}, direct_out_b1000057_c2_s0_use_e2_exclude_c2_s0}) == $unsigned(arch_r4125));
assign captured_output_b57_child2_out0_e2_w1s = (operator1_body_operator2_event1 ? rr_f2_i1_out_scalar_0[0] : arch_r4419[0]);
assign direct_out_b1000058_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, arch_r4114} + 8'd1);
wire [31:0] direct_out_b1000059_c0_s0_use_e0_exclude_c0_s0 = (arch_r4120 + arch_r4115);
assign direct_out_b1000059_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b1000059_c0_s0_use_e0_exclude_c0_s0 - bank_21_p1_rdata);
wire [31:0] direct_out_b1000060_c0_s0_use_e0_exclude_c0_s0 = (arch_r4185 - arch_r4120);
assign blk1000060_c0_branch_use_e0 = (!($signed(arch_r4116) < $signed(direct_out_b1000060_c0_s0_use_e0_exclude_c0_s0)));
wire [31:0] direct_out_b1000062_c0_s0_use_e0_exclude_c0_s0 = (arch_r4126 + 32'd4294967295);
assign direct_out_b1000063_c0_s1_use_e0_exclude_c0_s1 = mem_ld_k20_p1_w32s[3:0];
wire [31:0] direct_out_b1000063_c0_s17_use_e0_exclude_c0_s17 = (arch_r4126 + 32'd4294967295);
assign direct_out_b1000064_c0_s0_use_e0_exclude_c0_s0 = (arch_r4108 + 32'd4294967295);
assign direct_out_b1000065_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, arch_r4109} + 8'd1);
wire direct_out_b1000066_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4110}) == $unsigned(32'd15));
assign direct_out_b1000066_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b1000066_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4110[2:0]);
wire [31:0] store_b67_c0_s0_payload_use_e0 = arch_r4111;
wire [31:0] store_b67_c0_s1_payload_use_e0 = {{{28{1'b0}}, arch_r4110}};
wire [31:0] direct_out_b1000067_c0_s2_use_e0_exclude_c0_s2 = (arch_r4118 + 32'd1);
assign direct_out_b1000067_c0_s7_use_e0_exclude_c0_s7 = ({{1{arch_r4119[30]}}, arch_r4119[30:0]} << 1);
assign direct_out_b1000067_c0_s10_use_e0_exclude_c0_s10 = ({{1{1'b0}}, arch_r4109} + 8'd1);
wire [31:0] direct_out_b1000075_c0_s0_use_e0_exclude_c0_s0 = (arch_r4107 + 32'd1);
assign stream_capture_b15_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake)))) & blk1000015_r0_c0_active) ? 1'd0 : input_capture_p0_owner_q);
assign stream_payload_b76_c0_p1_r0_f0 = arch_r4096;
assign stream_payload_b76_c0_p1_r0_f1 = arch_r4097;
assign stream_payload_b76_c0_p1_r0_f2 = arch_r4098;
assign stream_payload_b76_c0_p1_r0_f3 = arch_r4099;
assign stream_payload_b76_c0_p1_r0_f4 = arch_r4100;
assign stream_payload_b76_c0_p1_r0_f5 = arch_r4101;
assign stream_payload_b76_c0_p1_r0_f6 = arch_r4102;
assign stream_payload_b76_c0_p1_r0_f7 = arch_r4103;
wire operator0_body_slot0_done = (operator0_body_slot0_live & ($unsigned({{1{1'b0}}, operator0_body_slot0_age}) == $unsigned(2'd1)));
wire operator3_body_slot0_done = (operator3_body_slot0_live & ($unsigned({{1{1'b0}}, operator3_body_slot0_age}) == $unsigned(2'd1)));
assign operator3_body_slot0_scalar0_owner0 = arch_r4114;
assign operator1_body_complete = (rr_f2_i1_done & operator1_body_used_q);
assign operator1_body_slot0_scalar0_owner0 = arch_r4109;
assign operator1_body_slot0_scalar0_owner1 = arch_r4114;
assign operator1_body_slot1_scalar0_owner0 = arch_r4109;
assign operator1_body_slot1_scalar0_owner1 = arch_r4114;
always @(posedge clk) begin
    if (!rst_n) scope_reset_n_q <= 1'd0;
    else scope_reset_n_q <= rst_n;
    if (!scope_reset_n_q) bank1_reset_ready_q <= 1'd0;
    else bank1_reset_ready_q <= (bank1_reset_ready_q | ($unsigned(bank1_reset_cycle_q) == $unsigned(11'd1023)));
    if (!scope_reset_n_q) bank1_reset_cycle_q <= 11'd0;
    else bank1_reset_cycle_q <= (bank1_reset_ready_q ? bank1_reset_cycle_q : (bank1_reset_cycle_q + 11'd1));
    if (!scope_reset_n_q) bank19_reset_ready_q <= 1'd0;
    else bank19_reset_ready_q <= (bank19_reset_ready_q | ($unsigned(bank19_reset_cycle_q) == $unsigned(8'd127)));
    if (!scope_reset_n_q) bank19_reset_cycle_q <= 8'd0;
    else bank19_reset_cycle_q <= (bank19_reset_ready_q ? bank19_reset_cycle_q : (bank19_reset_cycle_q + 8'd1));
    if (!scope_reset_n_q) bank20_reset_ready_q <= 1'd0;
    else bank20_reset_ready_q <= (bank20_reset_ready_q | ($unsigned(bank20_reset_cycle_q) == $unsigned(8'd127)));
    if (!scope_reset_n_q) bank20_reset_cycle_q <= 8'd0;
    else bank20_reset_cycle_q <= (bank20_reset_ready_q ? bank20_reset_cycle_q : (bank20_reset_cycle_q + 8'd1));
    if (!scope_reset_n_q) bank21_reset_ready_q <= 1'd0;
    else bank21_reset_ready_q <= (bank21_reset_ready_q | ($unsigned(bank21_reset_cycle_q) == $unsigned(8'd127)));
    if (!scope_reset_n_q) bank21_reset_cycle_q <= 8'd0;
    else bank21_reset_cycle_q <= (bank21_reset_ready_q ? bank21_reset_cycle_q : (bank21_reset_cycle_q + 8'd1));
    if (!scope_reset_n_q) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!scope_reset_n_q) blk1000001_r0_token_q <= 1'd0;
    else blk1000001_r0_token_q <= ((blk1000055_r0_live | (blk1000001_r0_token_q & (!(blk1000001_r0_take_0 | blk1000001_r0_take_1)))) | (control_pin_launch_level & (!launch_seen_q)));
    if (!scope_reset_n_q) blk1000002_r0_token_q <= 1'd0;
    else blk1000002_r0_token_q <= (blk1000001_r0_take_1 | (blk1000002_r0_token_q & (!(blk1000002_r0_take_0 | blk1000002_r0_take_1))));
    if (!scope_reset_n_q) blk1000003_r0_token_q <= 1'd0;
    else blk1000003_r0_token_q <= (blk1000001_r0_take_0 | (blk1000003_r0_token_q & (!(blk1000003_r0_take_0 | blk1000003_r0_take_1))));
    if (!scope_reset_n_q) blk1000004_r0_token_q <= 1'd0;
    else blk1000004_r0_token_q <= (blk1000002_r0_take_0 | (blk1000004_r0_token_q & (!blk1000004_r0_c0_commit)));
    if (!scope_reset_n_q) blk1000005_r0_token_q <= 1'd0;
    else blk1000005_r0_token_q <= (blk1000003_r0_take_1 | (blk1000005_r0_token_q & (!(blk1000005_r0_take_0 | blk1000005_r0_take_1))));
    if (!scope_reset_n_q) blk1000006_r0_token_q <= 1'd0;
    else blk1000006_r0_token_q <= (blk1000003_r0_take_0 | (blk1000006_r0_token_q & (!(blk1000006_r0_take_0 | blk1000006_r0_take_1))));
    if (!scope_reset_n_q) blk1000007_r0_token_q <= 1'd0;
    else blk1000007_r0_token_q <= (blk1000005_r0_take_0 | (blk1000007_r0_token_q & (!blk1000007_r0_live)));
    if (!scope_reset_n_q) blk1000008_r0_token_q <= 1'd0;
    else blk1000008_r0_token_q <= (blk1000005_r0_take_1 | (blk1000008_r0_token_q & (!(blk1000008_r0_take_0 | blk1000008_r0_take_1))));
    if (!scope_reset_n_q) blk1000009_r0_token_q <= 1'd0;
    else blk1000009_r0_token_q <= (blk1000008_r0_take_1 | (blk1000009_r0_token_q & (!(blk1000009_r0_take_0 | blk1000009_r0_take_1))));
    if (!scope_reset_n_q) blk1000011_r0_token_q <= 1'd0;
    else blk1000011_r0_token_q <= (blk1000008_r0_take_0 | (blk1000011_r0_token_q & (!(blk1000011_r0_take_0 | blk1000011_r0_take_1))));
    if (!scope_reset_n_q) blk1000013_r0_token_q <= 1'd0;
    else blk1000013_r0_token_q <= (blk1000011_r0_take_1 | (blk1000013_r0_token_q & (!(blk1000013_r0_take_0 | blk1000013_r0_take_1))));
    if (!scope_reset_n_q) blk1000015_r0_token_q <= 1'd0;
    else blk1000015_r0_token_q <= ((blk1000007_r0_live | blk1000009_r0_take_0) | (blk1000015_r0_token_q & (!(blk1000015_r0_take_0 | blk1000015_r0_take_1))));
    if (!scope_reset_n_q) blk1000016_r0_token_q <= 1'd0;
    else blk1000016_r0_token_q <= (blk1000015_r0_take_1 | (blk1000016_r0_token_q & (!(blk1000016_r0_take_0 | blk1000016_r0_take_1))));
    if (!scope_reset_n_q) blk1000018_r0_token_q <= 1'd0;
    else blk1000018_r0_token_q <= (blk1000015_r0_take_0 | (blk1000018_r0_token_q & (!(blk1000018_r0_take_0 | blk1000018_r0_take_1))));
    if (!scope_reset_n_q) blk1000019_r0_token_q <= 1'd0;
    else blk1000019_r0_token_q <= (blk1000018_r0_take_1 | (blk1000019_r0_token_q & (!(blk1000019_r0_take_0 | blk1000019_r0_take_1))));
    if (!scope_reset_n_q) blk1000020_r0_token_q <= 1'd0;
    else blk1000020_r0_token_q <= (blk1000018_r0_take_0 | (blk1000020_r0_token_q & (!(((blk1000020_r0_take_0 | blk1000020_r0_take_1) | blk1000020_r0_take_2) | blk1000020_r0_take_3))));
    if (!scope_reset_n_q) blk1000022_r0_token_q <= 1'd0;
    else blk1000022_r0_token_q <= (blk1000020_r0_take_3 | (blk1000022_r0_token_q & (!(blk1000022_r0_take_0 | blk1000022_r0_take_1))));
    if (!scope_reset_n_q) blk1000024_r0_token_q <= 1'd0;
    else blk1000024_r0_token_q <= (blk1000020_r0_take_1 | (blk1000024_r0_token_q & (!(blk1000024_r0_take_0 | blk1000024_r0_take_1))));
    if (!scope_reset_n_q) blk1000025_r0_token_q <= 1'd0;
    else blk1000025_r0_token_q <= (blk1000009_r0_take_1 | (blk1000025_r0_token_q & (!(blk1000025_r0_take_0 | blk1000025_r0_take_1))));
    if (!scope_reset_n_q) blk1000027_r0_token_q <= 1'd0;
    else blk1000027_r0_token_q <= (blk1000011_r0_take_0 | (blk1000027_r0_token_q & (!(((((((blk1000027_r0_take_0 | blk1000027_r0_take_1) | blk1000027_r0_take_2) | blk1000027_r0_take_3) | blk1000027_r0_take_4) | blk1000027_r0_take_5) | blk1000027_r0_take_6) | blk1000027_r0_take_7))));
    if (!scope_reset_n_q) blk1000034_r0_token_q <= 1'd0;
    else blk1000034_r0_token_q <= (blk1000027_r0_take_1 | (blk1000034_r0_token_q & (!((blk1000034_r0_take_0 | blk1000034_r0_take_1) | blk1000034_r0_take_2))));
    if (!scope_reset_n_q) blk1000036_r0_token_q <= 1'd0;
    else blk1000036_r0_token_q <= (blk1000027_r0_take_0 | (blk1000036_r0_token_q & (!((blk1000036_r0_take_0 | blk1000036_r0_take_1) | blk1000036_r0_take_2))));
    if (!scope_reset_n_q) blk1000039_r0_token_q <= 1'd0;
    else blk1000039_r0_token_q <= (blk1000019_r0_take_0 | (blk1000039_r0_token_q & (!(blk1000039_r0_take_0 | blk1000039_r0_take_1))));
    if (!scope_reset_n_q) blk1000040_r0_token_q <= 1'd0;
    else blk1000040_r0_token_q <= (blk1000039_r0_take_1 | (blk1000040_r0_token_q & (!(blk1000040_r0_take_0 | blk1000040_r0_take_1))));
    if (!scope_reset_n_q) blk1000042_r0_token_q <= 1'd0;
    else blk1000042_r0_token_q <= (blk1000039_r0_take_0 | (blk1000042_r0_token_q & (!((blk1000042_r0_take_0 | blk1000042_r0_take_1) | blk1000042_r0_take_2))));
    if (!scope_reset_n_q) blk1000043_r0_token_q <= 1'd0;
    else blk1000043_r0_token_q <= (blk1000040_r0_take_0 | (blk1000043_r0_token_q & (!blk1000043_r0_live)));
    if (!scope_reset_n_q) blk1000046_r0_token_q <= 1'd0;
    else blk1000046_r0_token_q <= (blk1000048_r0_take_0 | (blk1000046_r0_token_q & (!(blk1000046_r0_take_0 | blk1000046_r0_take_1))));
    if (!scope_reset_n_q) blk1000048_r0_token_q <= 1'd0;
    else blk1000048_r0_token_q <= (blk1000042_r0_take_2 | (blk1000048_r0_token_q & (!(blk1000048_r0_take_0 | blk1000048_r0_take_1))));
    if (!scope_reset_n_q) blk1000049_r0_token_q <= 1'd0;
    else blk1000049_r0_token_q <= (blk1000048_r0_take_1 | (blk1000049_r0_token_q & (!blk1000049_r0_live)));
    if (!scope_reset_n_q) blk1000050_r0_token_q <= 1'd0;
    else blk1000050_r0_token_q <= ((blk1000042_r0_take_0 | blk1000046_r0_take_0) | (blk1000050_r0_token_q & (!(blk1000050_r0_take_0 | blk1000050_r0_take_1))));
    if (!scope_reset_n_q) blk1000052_r0_token_q <= 1'd0;
    else blk1000052_r0_token_q <= (blk1000050_r0_take_0 | (blk1000052_r0_token_q & (!blk1000052_r0_live)));
    if (!scope_reset_n_q) blk1000053_r0_token_q <= 1'd0;
    else blk1000053_r0_token_q <= ((blk1000020_r0_take_0 | blk1000020_r0_take_2) | (blk1000053_r0_token_q & (!blk1000053_r0_live)));
    if (!scope_reset_n_q) blk1000054_r0_token_q <= 1'd0;
    else blk1000054_r0_token_q <= (blk1000022_r0_take_0 | (blk1000054_r0_token_q & (!blk1000054_r0_live)));
    if (!scope_reset_n_q) blk1000055_r0_token_q <= 1'd0;
    else blk1000055_r0_token_q <= ((((((((((((((((((((((((((blk1000002_r0_take_1 | blk1000004_r0_c0_commit) | blk1000006_r0_take_1) | blk1000013_r0_take_1) | blk1000016_r0_take_1) | blk1000019_r0_take_1) | blk1000022_r0_take_1) | blk1000024_r0_take_1) | blk1000025_r0_take_1) | blk1000036_r0_take_2) | blk1000040_r0_take_1) | blk1000042_r0_take_1) | blk1000043_r0_live) | blk1000046_r0_take_1) | blk1000049_r0_live) | blk1000050_r0_take_1) | blk1000052_r0_live) | blk1000053_r0_live) | blk1000054_r0_live) | blk1000056_r0_live) | blk1000058_r0_live) | blk1000065_r0_live) | blk1000066_r0_live) | blk1000067_r0_live) | blk1000075_r0_live) | blk1000076_r0_c0_commit) | (blk1000055_r0_token_q & (!blk1000055_r0_live)));
    if (!scope_reset_n_q) blk1000056_r0_token_q <= 1'd0;
    else blk1000056_r0_token_q <= (blk1000024_r0_take_0 | (blk1000056_r0_token_q & (!blk1000056_r0_live)));
    if (!scope_reset_n_q) blk1000057_r0_token_q <= 1'd0;
    else blk1000057_r0_token_q <= (blk1000016_r0_take_0 | (blk1000057_r0_token_q & (!(blk1000057_r0_take_0 | blk1000057_r0_take_1))));
    if (!scope_reset_n_q) blk1000058_r0_token_q <= 1'd0;
    else blk1000058_r0_token_q <= ((((blk1000057_r0_take_1 | blk1000060_r0_take_1) | blk1000062_r0_c1_active) | blk1000063_r0_live) | (blk1000058_r0_token_q & (!blk1000058_r0_live)));
    if (!scope_reset_n_q) blk1000059_r0_token_q <= 1'd0;
    else blk1000059_r0_token_q <= (blk1000057_r0_take_0 | (blk1000059_r0_token_q & (!(blk1000059_r0_take_0 | blk1000059_r0_take_1))));
    if (!scope_reset_n_q) blk1000060_r0_token_q <= 1'd0;
    else blk1000060_r0_token_q <= (blk1000059_r0_take_1 | (blk1000060_r0_token_q & (!(blk1000060_r0_take_0 | blk1000060_r0_take_1))));
    if (!scope_reset_n_q) blk1000062_r0_token_q <= 1'd0;
    else blk1000062_r0_token_q <= (blk1000060_r0_take_0 | (blk1000062_r0_token_q & (!blk1000062_r0_c1_active)));
    if (!scope_reset_n_q) blk1000063_r0_token_q <= 1'd0;
    else blk1000063_r0_token_q <= (blk1000059_r0_take_0 | (blk1000063_r0_token_q & (!blk1000063_r0_live)));
    if (!scope_reset_n_q) blk1000064_r0_token_q <= 1'd0;
    else blk1000064_r0_token_q <= (blk1000025_r0_take_0 | (blk1000064_r0_token_q & (!(blk1000064_r0_take_0 | blk1000064_r0_take_1))));
    if (!scope_reset_n_q) blk1000065_r0_token_q <= 1'd0;
    else blk1000065_r0_token_q <= (blk1000064_r0_take_1 | (blk1000065_r0_token_q & (!blk1000065_r0_live)));
    if (!scope_reset_n_q) blk1000066_r0_token_q <= 1'd0;
    else blk1000066_r0_token_q <= (blk1000064_r0_take_0 | (blk1000066_r0_token_q & (!blk1000066_r0_live)));
    if (!scope_reset_n_q) blk1000067_r0_token_q <= 1'd0;
    else blk1000067_r0_token_q <= (blk1000013_r0_take_0 | (blk1000067_r0_token_q & (!blk1000067_r0_live)));
    if (!scope_reset_n_q) blk1000068_r0_token_q <= 1'd0;
    else blk1000068_r0_token_q <= (blk1000027_r0_take_6 | (blk1000068_r0_token_q & (!blk1000068_r0_live)));
    if (!scope_reset_n_q) blk1000070_r0_token_q <= 1'd0;
    else blk1000070_r0_token_q <= (blk1000027_r0_take_3 | (blk1000070_r0_token_q & (!blk1000070_r0_live)));
    if (!scope_reset_n_q) blk1000072_r0_token_q <= 1'd0;
    else blk1000072_r0_token_q <= (blk1000034_r0_take_1 | (blk1000072_r0_token_q & (!blk1000072_r0_live)));
    if (!scope_reset_n_q) blk1000075_r0_token_q <= 1'd0;
    else blk1000075_r0_token_q <= (((((((((((blk1000027_r0_take_2 | blk1000027_r0_take_4) | blk1000027_r0_take_5) | blk1000027_r0_take_7) | blk1000034_r0_take_0) | blk1000034_r0_take_2) | blk1000036_r0_take_0) | blk1000036_r0_take_1) | blk1000068_r0_live) | blk1000070_r0_live) | blk1000072_r0_live) | (blk1000075_r0_token_q & (!blk1000075_r0_live)));
    if (!scope_reset_n_q) blk1000076_r0_token_q <= 1'd0;
    else blk1000076_r0_token_q <= (blk1000006_r0_take_0 | (blk1000076_r0_token_q & (!blk1000076_r0_c0_commit)));
    if (!scope_reset_n_q) stream_capture_b15_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b15_c1_p0_full_r0 <= ((stream_capture_b15_c1_p0_full_r0 | stream_capture_b15_c1_p0_take_r0) & (!blk1000015_r0_c1_active));
    if (!scope_reset_n_q) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!scope_reset_n_q) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake))) | blk1000015_r0_c0_active);
    if (!scope_reset_n_q) scalar_stage_r0 <= 2'd0;
    else scalar_stage_r0 <= (((((((blk1000001_r0_reset | blk1000015_r0_reset) | blk1000025_r0_reset) | blk1000027_r0_reset) | blk1000039_r0_reset) | blk1000057_r0_reset) | blk1000062_r0_reset) ? 2'd0 : ((((((((blk1000001_r0_live & (blk1000001_r0_live & (!blk1000001_r0_c1_active))) | (blk1000015_r0_live & (blk1000015_r0_live & (!blk1000015_r0_c2_active)))) | (blk1000025_r0_live & (blk1000025_r0_live & (!blk1000025_r0_c2_active)))) | (blk1000027_r0_live & (blk1000027_r0_live & (!blk1000027_r0_c1_active)))) | (blk1000039_r0_live & (blk1000039_r0_live & (!blk1000039_r0_c2_active)))) | (blk1000057_r0_live & (blk1000057_r0_live & (!blk1000057_r0_c2_active)))) | (blk1000062_r0_live & (blk1000062_r0_live & (!blk1000062_r0_c1_active)))) ? (scalar_stage_r0 + 2'd1) : scalar_stage_r0));
    if (!scope_reset_n_q) operator0_body_slot0_live_q <= 1'd0;
    else operator0_body_slot0_live_q <= ((operator0_request | operator0_body_slot0_live_q) & (!operator0_body_slot0_done));
    if (!scope_reset_n_q) operator0_body_slot0_age_q <= 2'd0;
    else operator0_body_slot0_age_q <= (operator0_request ? 2'd1 : ((operator0_body_slot0_live_q & ($unsigned(operator0_body_slot0_age_q) < $unsigned(2'd2))) ? (operator0_body_slot0_age_q + 2'd1) : operator0_body_slot0_age_q));
    if (!scope_reset_n_q) operator0_r0_complete_q <= 1'd0;
    else operator0_r0_complete_q <= (blk1000055_r0_live ? (operator0_request & rr_f2_i0_done) : (rr_f2_i0_done | (operator0_r0_complete_q & (!operator0_request))));
    if (!scope_reset_n_q) operator3_body_slot0_live_q <= 1'd0;
    else operator3_body_slot0_live_q <= ((operator3_request | operator3_body_slot0_live_q) & (!operator3_body_slot0_done));
    if (!scope_reset_n_q) operator3_body_slot0_age_q <= 2'd0;
    else operator3_body_slot0_age_q <= (operator3_request ? 2'd1 : ((operator3_body_slot0_live_q & ($unsigned(operator3_body_slot0_age_q) < $unsigned(2'd2))) ? (operator3_body_slot0_age_q + 2'd1) : operator3_body_slot0_age_q));
    if (!scope_reset_n_q) operator3_r0_complete_q <= 1'd0;
    else operator3_r0_complete_q <= (blk1000060_r0_take_0 ? (operator3_request & rr_f2_i3_done) : (rr_f2_i3_done | (operator3_r0_complete_q & (!operator3_request))));
    if (!scope_reset_n_q) operator3_p2_0_active_response0_active_q <= 1'd0;
    else operator3_p2_0_active_response0_active_q <= (operator3_body_operator3_event0_s0 & rr_f2_i3_event_memory_0);
    if (!scope_reset_n_q) operator1_body_used_q <= 1'd0;
    else operator1_body_used_q <= ((operator1_body_used_q + operator1_body_start) - operator1_body_complete);
    if (!scope_reset_n_q) operator1_body_head_q <= 1'd0;
    else operator1_body_head_q <= (operator1_body_start ? (($unsigned(operator1_body_head_q) == $unsigned(1'd1)) ? 1'd0 : (operator1_body_head_q + 1'd1)) : operator1_body_head_q);
    if (!scope_reset_n_q) operator1_body_tail_q <= 1'd0;
    else operator1_body_tail_q <= (operator1_body_complete ? (($unsigned(operator1_body_tail_q) == $unsigned(1'd1)) ? 1'd0 : (operator1_body_tail_q + 1'd1)) : operator1_body_tail_q);
    if (!scope_reset_n_q) operator1_body_slot0_live_q <= 1'd0;
    else operator1_body_slot0_live_q <= ((operator1_body_slot0_start | operator1_body_slot0_live_q) & (!operator1_body_slot0_done));
    if (!scope_reset_n_q) operator1_body_slot0_owner_q <= 1'd0;
    else operator1_body_slot0_owner_q <= (operator1_body_slot0_start ? operator2_request : operator1_body_slot0_owner_q);
    if (!scope_reset_n_q) operator1_body_slot0_age_q <= 2'd0;
    else operator1_body_slot0_age_q <= (operator1_body_slot0_start ? 2'd1 : ((operator1_body_slot0_live_q & ($unsigned(operator1_body_slot0_age_q) < $unsigned(2'd3))) ? (operator1_body_slot0_age_q + 2'd1) : operator1_body_slot0_age_q));
    if (!scope_reset_n_q) operator1_body_slot1_live_q <= 1'd0;
    else operator1_body_slot1_live_q <= ((operator1_body_slot1_start | operator1_body_slot1_live_q) & (!operator1_body_slot1_done));
    if (!scope_reset_n_q) operator1_body_slot1_owner_q <= 1'd0;
    else operator1_body_slot1_owner_q <= (operator1_body_slot1_start ? operator2_request : operator1_body_slot1_owner_q);
    if (!scope_reset_n_q) operator1_body_slot1_age_q <= 2'd0;
    else operator1_body_slot1_age_q <= (operator1_body_slot1_start ? 2'd1 : ((operator1_body_slot1_live_q & ($unsigned(operator1_body_slot1_age_q) < $unsigned(2'd3))) ? (operator1_body_slot1_age_q + 2'd1) : operator1_body_slot1_age_q));
    if (!scope_reset_n_q) operator1_r0_complete_q <= 1'd0;
    else operator1_r0_complete_q <= (blk1000009_r0_take_1 ? (operator1_request & operator1_complete) : (operator1_complete | (operator1_r0_complete_q & (!operator1_request))));
    if (!scope_reset_n_q) operator2_r0_complete_q <= 1'd0;
    else operator2_r0_complete_q <= (blk1000016_r0_take_0 ? (operator2_request & operator2_complete) : (operator2_complete | (operator2_r0_complete_q & (!operator2_request))));
    if (!scope_reset_n_q) operator1_body_p0_0_cursor_q <= 1'd0;
    else operator1_body_p0_0_cursor_q <= (operator1_body_complete ? (($unsigned(operator1_body_p0_0_cursor_q) == $unsigned(1'd1)) ? 1'd0 : (operator1_body_p0_0_cursor_q + 1'd1)) : operator1_body_p0_0_cursor_q);
    if (!scope_reset_n_q) operator1_body_p2_0_cursor_q <= 1'd0;
    else operator1_body_p2_0_cursor_q <= (operator1_body_p0_0_transfer ? (($unsigned(operator1_body_p2_0_cursor_q) == $unsigned(1'd1)) ? 1'd0 : (operator1_body_p2_0_cursor_q + 1'd1)) : operator1_body_p2_0_cursor_q);
end
// Asynchronous local-memory load data

wire [3:0] mem_store_b1000067_c0_s1_wdata = store_b67_c0_s1_payload_use_e0[0 +: 4];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk1000013_c0_s18_bank1_en = (blk1000013_r0_live && blk1000013_commit[0]);
wire [0:0] memory_commands_blk1000027_c0_s2_bank1_en = (blk1000027_r0_live && blk1000027_commit[0]);
wire [0:0] memory_commands_blk1000059_c0_s1_bank21_en = (blk1000059_r0_live && blk1000059_commit[0]);
wire [6:0] memory_commands_blk1000059_c0_s1_bank21_addr = arch_r4114;
wire [0:0] memory_commands_blk1000063_c0_s0_bank20_en = (blk1000063_r0_live && blk1000063_commit[0]);
wire [6:0] memory_commands_blk1000063_c0_s0_bank20_addr = arch_r4114;
wire [0:0] memory_commands_blk1000063_c0_s16_bank19_en = (blk1000063_r0_live && blk1000063_commit[0]);
wire [6:0] memory_commands_blk1000063_c0_s16_bank19_addr = arch_r4114;
wire [0:0] memory_commands_blk1000067_c0_s0_bank21_en = (blk1000067_r0_live && blk1000067_commit[0]);
wire [6:0] memory_commands_blk1000067_c0_s0_bank21_addr = arch_r4109;
wire [0:0] memory_commands_blk1000067_c0_s1_bank20_en = (blk1000067_r0_live && blk1000067_commit[0]);
wire [6:0] memory_commands_blk1000067_c0_s1_bank20_addr = arch_r4109;
wire [0:0] memory_commands_blk1000067_c0_s9_bank19_en = (blk1000067_r0_live && blk1000067_commit[0]);
wire [6:0] memory_commands_blk1000067_c0_s9_bank19_addr = arch_r4109;
wire [0:0] memory_commands_operator1_m19_p1_b19_p1_en = (rr_f2_i1_bank_19_p1_en && (operator1_p2_0_active || operator2_p2_0_active));
wire [0:0] memory_commands_operator3_m19_p0_b19_p0_en = (rr_f2_i3_bank_19_p0_en && operator3_body_operator3_event0_s0);
wire [9:0] memory_commands_bank1_p0_address_0_value = (blk1000013_r0_live ? direct_out_b1000013_c0_s16_use_e0_exclude_c0_s16 : bank1_reset_p0_addr);
wire [31:0] memory_commands_bank1_p0_data_0_value = (blk1000013_r0_live ? direct_out_b1000013_c0_s17_use_e0_exclude_c0_s17 : 32'd0);
wire [0:0] memory_commands_bank1_p0_en = (memory_commands_blk1000013_c0_s18_bank1_en | bank1_reset_p0_en);
wire [6:0] memory_commands_bank19_p0_address_group2_0_value = (bank19_reset_p0_en ? bank19_reset_p0_addr : rr_f2_i3_bank_19_p0_addr);
wire [0:0] memory_commands_bank19_p0_address_group2_0_valid = (bank19_reset_p0_en | memory_commands_operator3_m19_p0_b19_p0_en);
wire [6:0] memory_commands_bank19_p0_address_0_value = (blk1000063_r0_live ? memory_commands_blk1000063_c0_s16_bank19_addr : memory_commands_blk1000067_c0_s9_bank19_addr);
wire [0:0] memory_commands_bank19_p0_address_0_valid = (blk1000063_r0_live | blk1000067_r0_live);
wire [6:0] memory_commands_bank19_p0_address_1_value = (memory_commands_bank19_p0_address_0_valid ? memory_commands_bank19_p0_address_0_value : memory_commands_bank19_p0_address_group2_0_value);
wire [31:0] memory_commands_bank19_p0_data_group2_0_value = (bank19_reset_p0_en ? 32'd0 : rr_f2_i3_bank_19_p0_wdata);
wire [31:0] memory_commands_bank19_p0_data_0_value = (blk1000063_r0_live ? 32'd0 : direct_out_b1000067_c0_s8_use_e0_exclude_c0_s8);
wire [0:0] memory_commands_bank19_p0_data_0_valid = (blk1000063_r0_live | blk1000067_r0_live);
wire [31:0] memory_commands_bank19_p0_data_1_value = (memory_commands_bank19_p0_data_0_valid ? memory_commands_bank19_p0_data_0_value : memory_commands_bank19_p0_data_group2_0_value);
wire [0:0] memory_commands_bank19_p0_en = ((memory_commands_blk1000063_c0_s16_bank19_en | memory_commands_blk1000067_c0_s9_bank19_en) | memory_commands_bank19_p0_address_group2_0_valid);
wire [6:0] memory_commands_bank20_p0_address_0_value = (blk1000067_r0_live ? memory_commands_blk1000067_c0_s1_bank20_addr : bank20_reset_p0_addr);
wire [3:0] memory_commands_bank20_p0_data_0_value = (blk1000067_r0_live ? mem_store_b1000067_c0_s1_wdata : 4'd0);
wire [0:0] memory_commands_bank20_p0_en = (memory_commands_blk1000067_c0_s1_bank20_en | bank20_reset_p0_en);
wire [6:0] memory_commands_bank21_p0_address_0_value = (blk1000067_r0_live ? memory_commands_blk1000067_c0_s0_bank21_addr : bank21_reset_p0_addr);
wire [31:0] memory_commands_bank21_p0_data_0_value = (blk1000067_r0_live ? store_b67_c0_s0_payload_use_e0 : 32'd0);
wire [0:0] memory_commands_bank21_p0_en = (memory_commands_blk1000067_c0_s0_bank21_en | bank21_reset_p0_en);
assign bank_1_p0_en = memory_commands_bank1_p0_en;
assign bank_1_p0_addr = memory_commands_bank1_p0_address_0_value;
assign bank_1_p0_wdata = memory_commands_bank1_p0_data_0_value;
assign bank_1_p1_en = memory_commands_blk1000027_c0_s2_bank1_en;
assign bank_19_p0_en = memory_commands_bank19_p0_en;
assign bank_19_p0_addr = memory_commands_bank19_p0_address_1_value;
assign bank_19_p0_wdata = memory_commands_bank19_p0_data_1_value;
assign bank_19_p1_en = memory_commands_operator1_m19_p1_b19_p1_en;
assign bank_19_p1_addr = rr_f2_i1_bank_19_p1_addr;
assign bank_20_p0_en = memory_commands_bank20_p0_en;
assign bank_20_p0_addr = memory_commands_bank20_p0_address_0_value;
assign bank_20_p0_wdata = memory_commands_bank20_p0_data_0_value;
assign bank_20_p1_en = memory_commands_blk1000063_c0_s0_bank20_en;
assign bank_20_p1_addr = memory_commands_blk1000063_c0_s0_bank20_addr;
assign bank_21_p0_en = memory_commands_bank21_p0_en;
assign bank_21_p0_addr = memory_commands_bank21_p0_address_0_value;
assign bank_21_p0_wdata = memory_commands_bank21_p0_data_0_value;
assign bank_21_p1_en = memory_commands_blk1000059_c0_s1_bank21_en;
assign bank_21_p1_addr = memory_commands_blk1000059_c0_s1_bank21_addr;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && (((bank1_reset_p0_en) && (((bank1_reset_p0_addr) !== bank_1_p0_addr) || ((1'b1) !== memory_commands_bank1_p0_en) || ((1'b1) && (((32'd0) !== bank_1_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk1000013_c0_s18_bank1_en) && (((direct_out_b1000013_c0_s16_use_e0_exclude_c0_s16) !== bank_1_p0_addr) || ((1'b1) !== memory_commands_bank1_p0_en) || ((1'b1) && (((direct_out_b1000013_c0_s17_use_e0_exclude_c0_s17) !== bank_1_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 1 port 0 received conflicting scheduled commands");
    if (rst_n && ((((((rr_f2_i3_bank_19_p0_en) && ((operator3_body_operator3_event0_s0))) && (((rr_f2_i3_bank_19_p0_addr) !== bank_19_p0_addr) || ((rr_f2_i3_bank_19_p0_we) !== memory_commands_bank19_p0_en) || ((rr_f2_i3_bank_19_p0_we) && (((rr_f2_i3_bank_19_p0_wdata) !== bank_19_p0_wdata) || ((rr_f2_i3_bank_19_p0_be) !== 1'd1))))) | ((bank19_reset_p0_en) && (((bank19_reset_p0_addr) !== bank_19_p0_addr) || ((1'b1) !== memory_commands_bank19_p0_en) || ((1'b1) && (((32'd0) !== bank_19_p0_wdata) || (('1) !== 1'd1))))))) | ((((memory_commands_blk1000063_c0_s16_bank19_en) && (((memory_commands_blk1000063_c0_s16_bank19_addr) !== bank_19_p0_addr) || ((1'b1) !== memory_commands_bank19_p0_en) || ((1'b1) && (((32'd0) !== bank_19_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk1000067_c0_s9_bank19_en) && (((memory_commands_blk1000067_c0_s9_bank19_addr) !== bank_19_p0_addr) || ((1'b1) !== memory_commands_bank19_p0_en) || ((1'b1) && (((direct_out_b1000067_c0_s8_use_e0_exclude_c0_s8) !== bank_19_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 19 port 0 received conflicting scheduled commands");
    if (rst_n && (((bank20_reset_p0_en) && (((bank20_reset_p0_addr) !== bank_20_p0_addr) || ((1'b1) !== memory_commands_bank20_p0_en) || ((1'b1) && (((4'd0) !== bank_20_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk1000067_c0_s1_bank20_en) && (((memory_commands_blk1000067_c0_s1_bank20_addr) !== bank_20_p0_addr) || ((1'b1) !== memory_commands_bank20_p0_en) || ((1'b1) && (((mem_store_b1000067_c0_s1_wdata) !== bank_20_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 20 port 0 received conflicting scheduled commands");
    if (rst_n && (((bank21_reset_p0_en) && (((bank21_reset_p0_addr) !== bank_21_p0_addr) || ((1'b1) !== memory_commands_bank21_p0_en) || ((1'b1) && (((32'd0) !== bank_21_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk1000067_c0_s0_bank21_en) && (((memory_commands_blk1000067_c0_s0_bank21_addr) !== bank_21_p0_addr) || ((1'b1) !== memory_commands_bank21_p0_en) || ((1'b1) && (((store_b67_c0_s0_payload_use_e0) !== bank_21_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 21 port 0 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk1000001_commit[0])) begin
    if (siderix_input_1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_1, $unsigned(in_param_1), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_1, $unsigned(in_param_1), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk1000002_commit[0])) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk1000006_commit[0])) begin
    if (siderix_stream_grants_out == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grants_out, $unsigned(stream_pin_endpoint1_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grants_out, $unsigned(stream_pin_endpoint1_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk1000015_commit[1])) begin
    if (siderix_stream_input == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned(stream_capture_b15_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned(stream_capture_b15_c1_p0_present), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (((((((((((blk1000019_r0_live && blk1000019_r0_take_1) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1)) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live) || (blk1000027_r0_live && blk1000027_r0_take_5));
reg [31:0] arch_wd_r4096_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1)) || (blk1000050_r0_live && (blk1000050_r0_take_1)) || (blk1000053_r0_live && (blk1000053_r0_live)) || (blk1000054_r0_live && (blk1000054_r0_live)) || (blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4096_c0 = (arch_r4127);
        ((blk1000027_r0_live && (blk1000027_r0_take_5))): arch_wd_r4096_c0 = (bank_1_p1_rdata);
        default: arch_wd_r4096_c0 = 'bx;
    endcase
end
wire arch_r4097_c0_we = (((((((((((blk1000019_r0_live && blk1000019_r0_take_1) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1)) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live) || blk1000068_r0_live);
reg [31:0] arch_wd_r4097_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1)) || (blk1000050_r0_live && (blk1000050_r0_take_1)) || (blk1000053_r0_live && (blk1000053_r0_live)) || (blk1000054_r0_live && (blk1000054_r0_live)) || (blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4097_c0 = (arch_r4299);
        ((blk1000068_r0_live && (blk1000068_r0_live))): arch_wd_r4097_c0 = (arch_r4144);
        default: arch_wd_r4097_c0 = 'bx;
    endcase
end
wire arch_r4098_c0_we = (((((((((((blk1000019_r0_live && blk1000019_r0_take_1) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1)) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live) || (blk1000027_r0_live && blk1000027_r0_take_2));
reg [31:0] arch_wd_r4098_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1)) || (blk1000050_r0_live && (blk1000050_r0_take_1)) || (blk1000053_r0_live && (blk1000053_r0_live)) || (blk1000054_r0_live && (blk1000054_r0_live)) || (blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4098_c0 = (arch_r4300);
        ((blk1000027_r0_live && (blk1000027_r0_take_2))): arch_wd_r4098_c0 = (bank_1_p1_rdata);
        default: arch_wd_r4098_c0 = 'bx;
    endcase
end
wire arch_r4099_c0_we = (((((((((((blk1000019_r0_live && blk1000019_r0_take_1) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1)) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live) || blk1000070_r0_live);
reg [31:0] arch_wd_r4099_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1)) || (blk1000050_r0_live && (blk1000050_r0_take_1)) || (blk1000053_r0_live && (blk1000053_r0_live)) || (blk1000054_r0_live && (blk1000054_r0_live)) || (blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4099_c0 = (arch_r4301);
        ((blk1000070_r0_live && (blk1000070_r0_live))): arch_wd_r4099_c0 = (arch_r4144);
        default: arch_wd_r4099_c0 = 'bx;
    endcase
end
wire arch_r4100_c0_we = (((((((((((blk1000019_r0_live && blk1000019_r0_take_1) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1)) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live) || (blk1000034_r0_live && blk1000034_r0_take_0));
reg [31:0] arch_wd_r4100_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1)) || (blk1000050_r0_live && (blk1000050_r0_take_1)) || (blk1000053_r0_live && (blk1000053_r0_live)) || (blk1000054_r0_live && (blk1000054_r0_live)) || (blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4100_c0 = (arch_r4302);
        ((blk1000034_r0_live && (blk1000034_r0_take_0))): arch_wd_r4100_c0 = (arch_r4144);
        default: arch_wd_r4100_c0 = 'bx;
    endcase
end
wire arch_r4101_c0_we = (((((((((((blk1000019_r0_live && blk1000019_r0_take_1) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1)) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live) || blk1000072_r0_live);
reg [31:0] arch_wd_r4101_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1)) || (blk1000050_r0_live && (blk1000050_r0_take_1)) || (blk1000053_r0_live && (blk1000053_r0_live)) || (blk1000054_r0_live && (blk1000054_r0_live)) || (blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4101_c0 = (arch_r4303);
        ((blk1000072_r0_live && (blk1000072_r0_live))): arch_wd_r4101_c0 = (arch_r4144);
        default: arch_wd_r4101_c0 = 'bx;
    endcase
end
wire arch_r4102_c0_we = (((((((((((blk1000019_r0_live && blk1000019_r0_take_1) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1)) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live) || (blk1000036_r0_live && blk1000036_r0_take_0));
reg [31:0] arch_wd_r4102_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1)) || (blk1000050_r0_live && (blk1000050_r0_take_1)) || (blk1000053_r0_live && (blk1000053_r0_live)) || (blk1000054_r0_live && (blk1000054_r0_live)) || (blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4102_c0 = (arch_r4304);
        ((blk1000036_r0_live && (blk1000036_r0_take_0))): arch_wd_r4102_c0 = (arch_r4144);
        default: arch_wd_r4102_c0 = 'bx;
    endcase
end
wire arch_r4103_c0_we = (((((((((((blk1000019_r0_live && blk1000019_r0_take_1) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1)) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live) || (blk1000036_r0_live && blk1000036_r0_take_2));
reg [31:0] arch_wd_r4103_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1)) || (blk1000050_r0_live && (blk1000050_r0_take_1)) || (blk1000053_r0_live && (blk1000053_r0_live)) || (blk1000054_r0_live && (blk1000054_r0_live)) || (blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4103_c0 = (arch_r4305);
        ((blk1000036_r0_live && (blk1000036_r0_take_2))): arch_wd_r4103_c0 = (arch_r4144);
        default: arch_wd_r4103_c0 = 'bx;
    endcase
end
wire arch_r4104_c0_we = (((((((((((blk1000006_r0_live && blk1000006_r0_take_1) || (((((blk1000013_r0_live && blk1000013_r0_take_1) || (blk1000016_r0_live && blk1000016_r0_take_1)) || (blk1000025_r0_live && blk1000025_r0_take_1)) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000058_r0_live)) || ((((((((((blk1000019_r0_live && blk1000019_r0_take_1) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000036_r0_live && blk1000036_r0_take_2)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1)) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live)) || blk1000043_r0_live) || blk1000049_r0_live) || blk1000052_r0_live) || blk1000065_r0_live) || blk1000066_r0_live) || blk1000067_r0_live) || blk1000075_r0_live) || (blk1000076_r0_live && blk1000076_r0_c0_commit));
reg arch_wd_r4104_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000006_r0_live && (blk1000006_r0_take_1))): arch_wd_r4104_c0 = (1'd1);
        ((blk1000013_r0_live && (blk1000013_r0_take_1)) || (blk1000016_r0_live && (blk1000016_r0_take_1)) || (blk1000025_r0_live && (blk1000025_r0_take_1)) || (blk1000050_r0_live && (blk1000050_r0_take_1)) || (blk1000058_r0_live && (blk1000058_r0_live))): arch_wd_r4104_c0 = (1'd0);
        ((blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000036_r0_live && (blk1000036_r0_take_2)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1)) || (blk1000053_r0_live && (blk1000053_r0_live)) || (blk1000054_r0_live && (blk1000054_r0_live)) || (blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4104_c0 = (1'd1);
        ((blk1000043_r0_live && (blk1000043_r0_live))): arch_wd_r4104_c0 = (1'd0);
        ((blk1000049_r0_live && (blk1000049_r0_live))): arch_wd_r4104_c0 = (1'd0);
        ((blk1000052_r0_live && (blk1000052_r0_live))): arch_wd_r4104_c0 = (1'd0);
        ((blk1000065_r0_live && (blk1000065_r0_live))): arch_wd_r4104_c0 = (1'd0);
        ((blk1000066_r0_live && (blk1000066_r0_live))): arch_wd_r4104_c0 = (1'd0);
        ((blk1000067_r0_live && (blk1000067_r0_live))): arch_wd_r4104_c0 = (1'd0);
        ((blk1000075_r0_live && (blk1000075_r0_live))): arch_wd_r4104_c0 = (1'd0);
        ((blk1000076_r0_live && (blk1000076_r0_c0_commit))): arch_wd_r4104_c0 = (1'd0);
        default: arch_wd_r4104_c0 = 'bx;
    endcase
end
wire arch_r4105_c0_we = ((((((blk1000004_r0_live && blk1000004_r0_c0_commit) || blk1000043_r0_live) || blk1000049_r0_live) || blk1000052_r0_live) || blk1000063_r0_live) || blk1000066_r0_live);
reg [7:0] arch_wd_r4105_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000004_r0_live && (blk1000004_r0_c0_commit))): arch_wd_r4105_c0 = (8'd0);
        ((blk1000043_r0_live && (blk1000043_r0_live))): arch_wd_r4105_c0 = (direct_out_b1000043_c0_s14_use_e0_exclude_c0_s14);
        ((blk1000049_r0_live && (blk1000049_r0_live))): arch_wd_r4105_c0 = (direct_out_b1000049_c0_s14_use_e0_exclude_c0_s14);
        ((blk1000052_r0_live && (blk1000052_r0_live))): arch_wd_r4105_c0 = (direct_out_b1000052_c0_s14_use_e0_exclude_c0_s14);
        ((blk1000063_r0_live && (blk1000063_r0_live))): arch_wd_r4105_c0 = (direct_out_b1000063_c0_s20_use_e0_exclude_c0_s20);
        ((blk1000066_r0_live && (blk1000066_r0_live))): arch_wd_r4105_c0 = (direct_out_b1000066_c0_s14_use_e0_exclude_c0_s14);
        default: arch_wd_r4105_c0 = 'bx;
    endcase
end
wire arch_r4106_c0_we = ((((((((((((((blk1000002_r0_live && blk1000002_r0_take_1) || (blk1000004_r0_live && blk1000004_r0_c0_commit)) || (blk1000006_r0_live && blk1000006_r0_take_1)) || (((((((((((((blk1000013_r0_live && blk1000013_r0_take_1) || (blk1000016_r0_live && blk1000016_r0_take_1)) || (blk1000019_r0_live && blk1000019_r0_take_1)) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000025_r0_live && blk1000025_r0_take_1)) || (blk1000036_r0_live && blk1000036_r0_take_2)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1)) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000075_r0_live) || (blk1000076_r0_live && blk1000076_r0_c0_commit))) || blk1000043_r0_live) || blk1000049_r0_live) || blk1000052_r0_live) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live) || blk1000058_r0_live) || blk1000065_r0_live) || blk1000066_r0_live) || blk1000067_r0_live);
reg arch_wd_r4106_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000002_r0_live && (blk1000002_r0_take_1))): arch_wd_r4106_c0 = (1'd1);
        ((blk1000004_r0_live && (blk1000004_r0_c0_commit))): arch_wd_r4106_c0 = (1'd0);
        ((blk1000006_r0_live && (blk1000006_r0_take_1))): arch_wd_r4106_c0 = (1'd0);
        ((blk1000013_r0_live && (blk1000013_r0_take_1)) || (blk1000016_r0_live && (blk1000016_r0_take_1)) || (blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000025_r0_live && (blk1000025_r0_take_1)) || (blk1000036_r0_live && (blk1000036_r0_take_2)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1)) || (blk1000050_r0_live && (blk1000050_r0_take_1)) || (blk1000075_r0_live && (blk1000075_r0_live)) || (blk1000076_r0_live && (blk1000076_r0_c0_commit))): arch_wd_r4106_c0 = (1'd0);
        ((blk1000043_r0_live && (blk1000043_r0_live))): arch_wd_r4106_c0 = (1'd1);
        ((blk1000049_r0_live && (blk1000049_r0_live))): arch_wd_r4106_c0 = (1'd1);
        ((blk1000052_r0_live && (blk1000052_r0_live))): arch_wd_r4106_c0 = (1'd1);
        ((blk1000053_r0_live && (blk1000053_r0_live))): arch_wd_r4106_c0 = (1'd0);
        ((blk1000054_r0_live && (blk1000054_r0_live))): arch_wd_r4106_c0 = (1'd0);
        ((blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4106_c0 = (1'd0);
        ((blk1000058_r0_live && (blk1000058_r0_live))): arch_wd_r4106_c0 = (arch_r4179);
        ((blk1000065_r0_live && (blk1000065_r0_live))): arch_wd_r4106_c0 = (1'd0);
        ((blk1000066_r0_live && (blk1000066_r0_live))): arch_wd_r4106_c0 = (1'd1);
        ((blk1000067_r0_live && (blk1000067_r0_live))): arch_wd_r4106_c0 = (1'd0);
        default: arch_wd_r4106_c0 = 'bx;
    endcase
end
wire arch_r4107_c0_we = ((((((blk1000013_r0_live && blk1000013_r0_take_1) || (blk1000025_r0_live && blk1000025_r0_take_1)) || (blk1000036_r0_live && blk1000036_r0_take_2)) || (blk1000062_r0_live && blk1000062_r0_c1_active)) || blk1000067_r0_live) || blk1000075_r0_live);
reg [31:0] arch_wd_r4107_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000013_r0_live && (blk1000013_r0_take_1))): arch_wd_r4107_c0 = (direct_out_b1000013_c0_s0_use_e0_exclude_c0_s0);
        ((blk1000025_r0_live && (blk1000025_r0_take_1))): arch_wd_r4107_c0 = (32'sd0);
        ((blk1000036_r0_live && (blk1000036_r0_take_2))): arch_wd_r4107_c0 = (32'sd8);
        ((blk1000062_r0_live && (blk1000062_r0_c1_active))): arch_wd_r4107_c0 = ({{31{1'b0}}, arch_r4431});
        ((blk1000067_r0_live && (blk1000067_r0_live))): arch_wd_r4107_c0 = (32'd8);
        ((blk1000075_r0_live && (blk1000075_r0_live))): arch_wd_r4107_c0 = (direct_out_b1000075_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4107_c0 = 'bx;
    endcase
end
wire arch_r4108_c0_we = (((blk1000050_r0_live && blk1000050_r0_take_1) || (blk1000064_r0_live && blk1000064_commit[0])) || blk1000066_r0_live);
reg [31:0] arch_wd_r4108_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000050_r0_live && (blk1000050_r0_take_1))): arch_wd_r4108_c0 = (32'sd128);
        ((blk1000064_r0_live && (blk1000064_commit[0]))): arch_wd_r4108_c0 = (direct_out_b1000064_c0_s0_use_e0_exclude_c0_s0);
        ((blk1000066_r0_live && (blk1000066_r0_live))): arch_wd_r4108_c0 = (32'd0);
        default: arch_wd_r4108_c0 = 'bx;
    endcase
end
wire arch_r4109_c0_we = (((blk1000050_r0_live && blk1000050_r0_take_1) || (blk1000062_r0_live && blk1000062_r0_c1_active)) || blk1000065_r0_live);
reg [6:0] arch_wd_r4109_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000050_r0_live && (blk1000050_r0_take_1))): arch_wd_r4109_c0 = (arch_r4113);
        ((blk1000062_r0_live && (blk1000062_r0_c1_active))): arch_wd_r4109_c0 = (arch_r4114);
        ((blk1000065_r0_live && (blk1000065_r0_live))): arch_wd_r4109_c0 = (direct_out_b1000065_c0_s4_use_e0_exclude_c0_s4);
        default: arch_wd_r4109_c0 = 'bx;
    endcase
end
wire arch_r4110_c0_we = (blk1000050_r0_live && blk1000050_r0_take_1);
wire [3:0] arch_wd_r4110_c0 = arch_r4145;
wire arch_r4111_c0_we = (blk1000050_r0_live && blk1000050_r0_take_1);
wire [31:0] arch_wd_r4111_c0 = arch_r4146;
wire arch_r4112_c0_we = (((((((((((((((blk1000013_r0_live && blk1000013_r0_take_1) || (blk1000025_r0_live && blk1000025_r0_take_1)) || ((((((((blk1000016_r0_live && blk1000016_r0_take_1) || (blk1000019_r0_live && blk1000019_r0_take_1)) || (blk1000022_r0_live && blk1000022_r0_take_1)) || (blk1000024_r0_live && blk1000024_r0_take_1)) || (blk1000036_r0_live && blk1000036_r0_take_2)) || (blk1000040_r0_live && blk1000040_r0_take_1)) || (blk1000042_r0_live && blk1000042_r0_take_1)) || (blk1000046_r0_live && blk1000046_r0_take_1))) || blk1000043_r0_live) || blk1000049_r0_live) || (blk1000050_r0_live && blk1000050_r0_take_1)) || blk1000052_r0_live) || blk1000053_r0_live) || blk1000054_r0_live) || blk1000056_r0_live) || blk1000058_r0_live) || blk1000065_r0_live) || blk1000066_r0_live) || blk1000067_r0_live) || blk1000075_r0_live);
reg [1:0] arch_wd_r4112_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000013_r0_live && (blk1000013_r0_take_1)) || (blk1000025_r0_live && (blk1000025_r0_take_1))): arch_wd_r4112_c0 = (2'd2);
        ((blk1000016_r0_live && (blk1000016_r0_take_1)) || (blk1000019_r0_live && (blk1000019_r0_take_1)) || (blk1000022_r0_live && (blk1000022_r0_take_1)) || (blk1000024_r0_live && (blk1000024_r0_take_1)) || (blk1000036_r0_live && (blk1000036_r0_take_2)) || (blk1000040_r0_live && (blk1000040_r0_take_1)) || (blk1000042_r0_live && (blk1000042_r0_take_1)) || (blk1000046_r0_live && (blk1000046_r0_take_1))): arch_wd_r4112_c0 = (2'd0);
        ((blk1000043_r0_live && (blk1000043_r0_live))): arch_wd_r4112_c0 = (2'd0);
        ((blk1000049_r0_live && (blk1000049_r0_live))): arch_wd_r4112_c0 = (2'd0);
        ((blk1000050_r0_live && (blk1000050_r0_take_1))): arch_wd_r4112_c0 = (2'd1);
        ((blk1000052_r0_live && (blk1000052_r0_live))): arch_wd_r4112_c0 = (2'd0);
        ((blk1000053_r0_live && (blk1000053_r0_live))): arch_wd_r4112_c0 = (2'd0);
        ((blk1000054_r0_live && (blk1000054_r0_live))): arch_wd_r4112_c0 = (2'd0);
        ((blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4112_c0 = (2'd0);
        ((blk1000058_r0_live && (blk1000058_r0_live))): arch_wd_r4112_c0 = (arch_r4182);
        ((blk1000065_r0_live && (blk1000065_r0_live))): arch_wd_r4112_c0 = (2'd1);
        ((blk1000066_r0_live && (blk1000066_r0_live))): arch_wd_r4112_c0 = (2'd0);
        ((blk1000067_r0_live && (blk1000067_r0_live))): arch_wd_r4112_c0 = (2'd0);
        ((blk1000075_r0_live && (blk1000075_r0_live))): arch_wd_r4112_c0 = (2'd3);
        default: arch_wd_r4112_c0 = 'bx;
    endcase
end
wire [31:0] arch_wd_r4115_c0 = arch_r4305;
wire arch_r4116_c0_we = ((blk1000042_r0_live && blk1000042_r0_take_1) || blk1000056_r0_live);
reg [31:0] arch_wd_r4116_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000042_r0_live && (blk1000042_r0_take_1))): arch_wd_r4116_c0 = (32'sd0);
        ((blk1000056_r0_live && (blk1000056_r0_live))): arch_wd_r4116_c0 = (arch_r4304);
        default: arch_wd_r4116_c0 = 'bx;
    endcase
end
wire arch_r4118_c0_we = ((((blk1000007_r0_live || blk1000053_r0_live) || blk1000054_r0_live) || blk1000058_r0_live) || blk1000067_r0_live);
reg [31:0] arch_wd_r4118_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000007_r0_live && (blk1000007_r0_live))): arch_wd_r4118_c0 = (32'd0);
        ((blk1000053_r0_live && (blk1000053_r0_live))): arch_wd_r4118_c0 = (32'd0);
        ((blk1000054_r0_live && (blk1000054_r0_live))): arch_wd_r4118_c0 = (direct_out_b1000054_c0_s8_use_e0_exclude_c0_s8);
        ((blk1000058_r0_live && (blk1000058_r0_live))): arch_wd_r4118_c0 = (arch_r4183);
        ((blk1000067_r0_live && (blk1000067_r0_live))): arch_wd_r4118_c0 = (direct_out_b1000067_c0_s2_use_e0_exclude_c0_s2);
        default: arch_wd_r4118_c0 = 'bx;
    endcase
end
wire arch_r4119_c0_we = ((blk1000007_r0_live || blk1000053_r0_live) || blk1000054_r0_live);
reg [31:0] arch_wd_r4119_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000007_r0_live && (blk1000007_r0_live))): arch_wd_r4119_c0 = (direct_out_b1000007_c0_s2_use_e0_exclude_c0_s2);
        ((blk1000053_r0_live && (blk1000053_r0_live))): arch_wd_r4119_c0 = (direct_out_b1000053_c0_s2_use_e0_exclude_c0_s2);
        ((blk1000054_r0_live && (blk1000054_r0_live))): arch_wd_r4119_c0 = (direct_out_b1000054_c0_s6_use_e0_exclude_c0_s6);
        default: arch_wd_r4119_c0 = 'bx;
    endcase
end
wire arch_r4121_c0_we = (blk1000001_r0_live && blk1000001_commit[0]);
wire arch_r4122_c0_we = (blk1000005_r0_live && blk1000005_commit[0]);
wire arch_r4143_c0_we = (blk1000015_r0_live && blk1000015_commit[2]);
wire arch_r4144_c0_we = (blk1000027_r0_live && blk1000027_commit[1]);
wire [31:0] arch_wd_r4144_c0 = bank_1_p1_rdata;
wire arch_r4145_c0_we = (blk1000039_r0_live && blk1000039_commit[0]);
wire arch_r4146_c0_we = (blk1000039_r0_live && blk1000039_commit[2]);
wire arch_r4179_c0_we = ((((blk1000057_r0_live && blk1000057_commit[0]) || (blk1000060_r0_live && blk1000060_r0_take_1)) || (blk1000062_r0_live && blk1000062_commit[0])) || blk1000063_r0_live);
reg arch_wd_r4179_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000057_r0_live && (blk1000057_commit[0]))): arch_wd_r4179_c0 = (1'd0);
        ((blk1000060_r0_live && (blk1000060_r0_take_1))): arch_wd_r4179_c0 = (1'd0);
        ((blk1000062_r0_live && (blk1000062_commit[0]))): arch_wd_r4179_c0 = (1'd0);
        ((blk1000063_r0_live && (blk1000063_r0_live))): arch_wd_r4179_c0 = (1'd1);
        default: arch_wd_r4179_c0 = 'bx;
    endcase
end
wire arch_r4182_c0_we = ((((blk1000057_r0_live && blk1000057_r0_take_1) || (blk1000060_r0_live && blk1000060_r0_take_1)) || (blk1000062_r0_live && blk1000062_commit[0])) || blk1000063_r0_live);
reg [1:0] arch_wd_r4182_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000057_r0_live && (blk1000057_r0_take_1))): arch_wd_r4182_c0 = ({{1{1'b0}}, arch_r4418});
        ((blk1000060_r0_live && (blk1000060_r0_take_1))): arch_wd_r4182_c0 = (2'd0);
        ((blk1000062_r0_live && (blk1000062_commit[0]))): arch_wd_r4182_c0 = (2'd3);
        ((blk1000063_r0_live && (blk1000063_r0_live))): arch_wd_r4182_c0 = (2'd0);
        default: arch_wd_r4182_c0 = 'bx;
    endcase
end
wire arch_r4183_c0_we = ((((blk1000057_r0_live && blk1000057_r0_take_1) || (blk1000060_r0_live && blk1000060_r0_take_1)) || (blk1000062_r0_live && blk1000062_commit[0])) || blk1000063_r0_live);
reg [31:0] arch_wd_r4183_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk1000057_r0_live && (blk1000057_r0_take_1)) || (blk1000060_r0_live && (blk1000060_r0_take_1))): arch_wd_r4183_c0 = (arch_r4126);
        ((blk1000062_r0_live && (blk1000062_commit[0]))): arch_wd_r4183_c0 = (direct_out_b1000062_c0_s0_use_e0_exclude_c0_s0);
        ((blk1000063_r0_live && (blk1000063_r0_live))): arch_wd_r4183_c0 = (direct_out_b1000063_c0_s17_use_e0_exclude_c0_s17);
        default: arch_wd_r4183_c0 = 'bx;
    endcase
end
wire arch_r4185_c0_we = (blk1000059_r0_live && blk1000059_commit[0]);
wire [31:0] arch_wd_r4185_c0 = bank_21_p1_rdata;
wire arch_r4306_c0_we = (blk1000015_r0_live && blk1000015_commit[1]);
wire arch_r4418_c0_we = (blk1000057_r0_live && blk1000057_commit[0]);
wire arch_r4466_c0_we = (blk1000011_r0_live && blk1000011_commit[0]);
wire arch_r4467_c0_we = (blk1000008_r0_live && blk1000008_commit[0]);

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
        arch_r4119 <= 32'h1;
        arch_r4179 <= 0;
        arch_r4182 <= 0;
        arch_r4183 <= 0;
    end else begin
        if (blk1000001_r0_live) begin
        end
        if (blk1000002_r0_live) begin
        end
        if (blk1000003_r0_live) begin
        end
        if (blk1000004_r0_live) begin
        end
        if (blk1000005_r0_live) begin
        end
        if (blk1000006_r0_live) begin
        end
        if (blk1000007_r0_live) begin
        end
        if (blk1000008_r0_live) begin
        end
        if (blk1000009_r0_live) begin
        end
        if (blk1000011_r0_live) begin
        end
        if (blk1000013_r0_live) begin
        end
        if (blk1000015_r0_live) begin
        end
        if (blk1000016_r0_live) begin
        end
        if (blk1000018_r0_live) begin
        end
        if (blk1000019_r0_live) begin
        end
        if (blk1000020_r0_live) begin
        end
        if (blk1000022_r0_live) begin
        end
        if (blk1000024_r0_live) begin
        end
        if (blk1000025_r0_live) begin
        end
        if (blk1000027_r0_live) begin
        end
        if (blk1000034_r0_live) begin
        end
        if (blk1000036_r0_live) begin
        end
        if (blk1000039_r0_live) begin
        end
        if (blk1000040_r0_live) begin
        end
        if (blk1000042_r0_live) begin
        end
        if (blk1000043_r0_live) begin
        end
        if (blk1000046_r0_live) begin
        end
        if (blk1000048_r0_live) begin
        end
        if (blk1000049_r0_live) begin
        end
        if (blk1000050_r0_live) begin
        end
        if (blk1000052_r0_live) begin
        end
        if (blk1000053_r0_live) begin
        end
        if (blk1000054_r0_live) begin
        end
        if (blk1000055_r0_live) begin
        end
        if (blk1000056_r0_live) begin
        end
        if (blk1000057_r0_live) begin
        end
        if (blk1000058_r0_live) begin
        end
        if (blk1000059_r0_live) begin
        end
        if (blk1000060_r0_live) begin
        end
        if (blk1000062_r0_live) begin
        end
        if (blk1000063_r0_live) begin
        end
        if (blk1000064_r0_live) begin
        end
        if (blk1000065_r0_live) begin
        end
        if (blk1000066_r0_live) begin
        end
        if (blk1000067_r0_live) begin
        end
        if (blk1000068_r0_live) begin
        end
        if (blk1000070_r0_live) begin
        end
        if (blk1000072_r0_live) begin
        end
        if (blk1000075_r0_live) begin
        end
        if (blk1000076_r0_live) begin
        end
        if (arch_r4096_c0_we) arch_r4096 <= arch_wd_r4096_c0;
        if (arch_r4097_c0_we) arch_r4097 <= arch_wd_r4097_c0;
        if (arch_r4098_c0_we) arch_r4098 <= arch_wd_r4098_c0;
        if (arch_r4099_c0_we) arch_r4099 <= arch_wd_r4099_c0;
        if (arch_r4100_c0_we) arch_r4100 <= arch_wd_r4100_c0;
        if (arch_r4101_c0_we) arch_r4101 <= arch_wd_r4101_c0;
        if (arch_r4102_c0_we) arch_r4102 <= arch_wd_r4102_c0;
        if (arch_r4103_c0_we) arch_r4103 <= arch_wd_r4103_c0;
        if (arch_r4104_c0_we) arch_r4104 <= arch_wd_r4104_c0;
        if (arch_r4105_c0_we) arch_r4105 <= arch_wd_r4105_c0;
        if (arch_r4106_c0_we) arch_r4106 <= arch_wd_r4106_c0;
        if (arch_r4107_c0_we) arch_r4107 <= arch_wd_r4107_c0;
        if (arch_r4108_c0_we) arch_r4108 <= arch_wd_r4108_c0;
        if (arch_r4109_c0_we) arch_r4109 <= arch_wd_r4109_c0;
        if (arch_r4110_c0_we) arch_r4110 <= arch_wd_r4110_c0;
        if (arch_r4111_c0_we) arch_r4111 <= arch_wd_r4111_c0;
        if (arch_r4112_c0_we) arch_r4112 <= arch_wd_r4112_c0;
        if (blk1000067_r0_live) arch_r4113 <= direct_out_b1000067_c0_s11_use_e0_exclude_c0_s11;
        if (blk1000058_r0_live) arch_r4114 <= direct_out_b1000058_c0_s1_use_e0_exclude_c0_s1;
        if (blk1000056_r0_live) arch_r4115 <= arch_wd_r4115_c0;
        if (arch_r4116_c0_we) arch_r4116 <= arch_wd_r4116_c0;
        if (blk1000054_r0_live) arch_r4117 <= direct_out_b1000054_c0_s7_use_e0_exclude_c0_s7;
        if (arch_r4118_c0_we) arch_r4118 <= arch_wd_r4118_c0;
        if (arch_r4119_c0_we) arch_r4119 <= arch_wd_r4119_c0;
        if (arch_r4179_c0_we) arch_r4179 <= arch_wd_r4179_c0;
        if (arch_r4182_c0_we) arch_r4182 <= arch_wd_r4182_c0;
        if (arch_r4183_c0_we) arch_r4183 <= arch_wd_r4183_c0;
        if (blk1000001_r0_take_0) begin
        end
        if (blk1000001_r0_take_1) begin
        end
        if (blk1000002_r0_take_0) begin
        end
        if (blk1000002_r0_take_1) begin
        end
        if (blk1000003_r0_take_0) begin
        end
        if (blk1000003_r0_take_1) begin
        end
        if (blk1000004_r0_c0_commit) begin
        end
        if (blk1000005_r0_take_0) begin
        end
        if (blk1000005_r0_take_1) begin
        end
        if (blk1000006_r0_take_0) begin
        end
        if (blk1000006_r0_take_1) begin
        end
        if (blk1000007_r0_live) begin
        end
        if (blk1000008_r0_take_0) begin
        end
        if (blk1000008_r0_take_1) begin
        end
        if (blk1000009_r0_take_0) begin
        end
        if (blk1000009_r0_take_1) begin
        end
        if (blk1000011_r0_take_0) begin
        end
        if (blk1000011_r0_take_1) begin
        end
        if (blk1000013_r0_take_0) begin
        end
        if (blk1000013_r0_take_1) begin
        end
        if (blk1000015_r0_take_0) begin
        end
        if (blk1000015_r0_take_1) begin
        end
        if (blk1000016_r0_take_0) begin
        end
        if (blk1000016_r0_take_1) begin
        end
        if (blk1000018_r0_take_0) begin
        end
        if (blk1000018_r0_take_1) begin
        end
        if (blk1000019_r0_take_0) begin
        end
        if (blk1000019_r0_take_1) begin
        end
        if (blk1000020_r0_take_0) begin
        end
        if (blk1000020_r0_take_1) begin
        end
        if (blk1000020_r0_take_2) begin
        end
        if (blk1000020_r0_take_3) begin
        end
        if (blk1000022_r0_take_0) begin
        end
        if (blk1000022_r0_take_1) begin
        end
        if (blk1000024_r0_take_0) begin
        end
        if (blk1000024_r0_take_1) begin
        end
        if (blk1000025_r0_take_0) begin
        end
        if (blk1000025_r0_take_1) begin
        end
        if (blk1000027_r0_take_0) begin
        end
        if (blk1000027_r0_take_1) begin
        end
        if (blk1000027_r0_take_2) begin
        end
        if (blk1000027_r0_take_3) begin
        end
        if (blk1000027_r0_take_4) begin
        end
        if (blk1000027_r0_take_5) begin
        end
        if (blk1000027_r0_take_6) begin
        end
        if (blk1000027_r0_take_7) begin
        end
        if (blk1000034_r0_take_0) begin
        end
        if (blk1000034_r0_take_1) begin
        end
        if (blk1000034_r0_take_2) begin
        end
        if (blk1000036_r0_take_0) begin
        end
        if (blk1000036_r0_take_1) begin
        end
        if (blk1000036_r0_take_2) begin
        end
        if (blk1000039_r0_take_0) begin
        end
        if (blk1000039_r0_take_1) begin
        end
        if (blk1000040_r0_take_0) begin
        end
        if (blk1000040_r0_take_1) begin
        end
        if (blk1000042_r0_take_0) begin
        end
        if (blk1000042_r0_take_1) begin
        end
        if (blk1000042_r0_take_2) begin
        end
        if (blk1000043_r0_live) begin
        end
        if (blk1000046_r0_take_0) begin
        end
        if (blk1000046_r0_take_1) begin
        end
        if (blk1000048_r0_take_0) begin
        end
        if (blk1000048_r0_take_1) begin
        end
        if (blk1000049_r0_live) begin
        end
        if (blk1000050_r0_take_0) begin
        end
        if (blk1000050_r0_take_1) begin
        end
        if (blk1000052_r0_live) begin
        end
        if (blk1000053_r0_live) begin
        end
        if (blk1000054_r0_live) begin
        end
        if (blk1000055_r0_live) begin
        end
        if (blk1000056_r0_live) begin
        end
        if (blk1000057_r0_take_0) begin
        end
        if (blk1000057_r0_take_1) begin
        end
        if (blk1000058_r0_live) begin
        end
        if (blk1000059_r0_take_0) begin
        end
        if (blk1000059_r0_take_1) begin
        end
        if (blk1000060_r0_take_0) begin
        end
        if (blk1000060_r0_take_1) begin
        end
        if (blk1000062_r0_c1_active) begin
        end
        if (blk1000063_r0_live) begin
        end
        if (blk1000064_r0_take_0) begin
        end
        if (blk1000064_r0_take_1) begin
        end
        if (blk1000065_r0_live) begin
        end
        if (blk1000066_r0_live) begin
        end
        if (blk1000067_r0_live) begin
        end
        if (blk1000068_r0_live) begin
        end
        if (blk1000070_r0_live) begin
        end
        if (blk1000072_r0_live) begin
        end
        if (blk1000075_r0_live) begin
        end
        if (blk1000076_r0_c0_commit) begin
        end
    end
    if (operator0_body_operator0_event1_s0) arch_r4120 <= rr_f2_i0_out_scalar_0;
    if (arch_r4121_c0_we) arch_r4121 <= direct_out_b1000001_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4122_c0_we) arch_r4122 <= direct_out_b1000005_c0_s1_use_e0_exclude_c0_s1;
    if (stream_capture_b15_c1_p0_write) arch_r4127 <= blk1000015_write_1_1_4127_data;
    if (arch_r4143_c0_we) arch_r4143 <= direct_out_b1000015_c2_s0_use_e2_exclude_c2_s0;
    if (arch_r4144_c0_we) arch_r4144 <= arch_wd_r4144_c0;
    if (arch_r4145_c0_we) arch_r4145 <= direct_out_b1000039_c0_s3_use_e0_exclude_c0_s3;
    if (arch_r4146_c0_we) arch_r4146 <= direct_out_b1000039_c2_s1_use_e2_exclude_c2_s1;
    if (arch_r4185_c0_we) arch_r4185 <= arch_wd_r4185_c0;
    if (operator1_body_operator1_event1) arch_r4267 <= rr_f2_i1_out_scalar_0;
    if (stream_capture_b15_c1_p0_write) arch_r4299 <= blk1000015_write_1_1_4299_data;
    if (stream_capture_b15_c1_p0_write) arch_r4300 <= blk1000015_write_1_1_4300_data;
    if (stream_capture_b15_c1_p0_write) arch_r4301 <= blk1000015_write_1_1_4301_data;
    if (stream_capture_b15_c1_p0_write) arch_r4302 <= blk1000015_write_1_1_4302_data;
    if (stream_capture_b15_c1_p0_write) arch_r4303 <= blk1000015_write_1_1_4303_data;
    if (stream_capture_b15_c1_p0_write) arch_r4304 <= blk1000015_write_1_1_4304_data;
    if (stream_capture_b15_c1_p0_write) arch_r4305 <= blk1000015_write_1_1_4305_data;
    if (arch_r4306_c0_we) arch_r4306 <= stream_capture_b15_c1_p0_present;
    if (arch_r4418_c0_we) arch_r4418 <= 1'd0;
    if (operator1_body_operator2_event1) arch_r4419 <= rr_f2_i1_out_scalar_0;
    if (arch_r4466_c0_we) arch_r4466 <= direct_out_b1000011_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r4467_c0_we) arch_r4467 <= direct_out_b1000008_c0_s3_use_e0_exclude_c0_s3;
end

endmodule
