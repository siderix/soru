// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f16_d1000000018_service3_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    output control_pin_reset_ready,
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
    output stream_pin_endpoint1_available,
    output stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    output stream_pin_endpoint1_drained,
    output stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    input stream_pin_endpoint1_peer,
    output [31:0] stream_pin_endpoint1_field0,
    input [31:0] stream_pin_endpoint1_ingress0,
    output stream_pin_endpoint2_available,
    output stream_pin_endpoint2_handshake,
    output stream_pin_endpoint2_consume,
    output stream_pin_endpoint2_drained,
    output stream_pin_endpoint2_valid,
    output stream_pin_endpoint2_ready,
    input stream_pin_endpoint2_peer,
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
    input [31:0] stream_pin_endpoint2_ingress0,
    input [31:0] stream_pin_endpoint2_ingress1,
    input [31:0] stream_pin_endpoint2_ingress2,
    input [31:0] stream_pin_endpoint2_ingress3,
    input [31:0] stream_pin_endpoint2_ingress4,
    input [31:0] stream_pin_endpoint2_ingress5,
    input [31:0] stream_pin_endpoint2_ingress6,
    input [31:0] stream_pin_endpoint2_ingress7,
    input [31:0] stream_pin_endpoint2_ingress8,
    input [31:0] stream_pin_endpoint2_ingress9,
    input [31:0] stream_pin_endpoint2_ingress10,
    output stream_pin_endpoint3_available,
    output stream_pin_endpoint3_handshake,
    output stream_pin_endpoint3_consume,
    output stream_pin_endpoint3_drained,
    output stream_pin_endpoint3_valid,
    output stream_pin_endpoint3_ready,
    input stream_pin_endpoint3_peer,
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
    input [31:0] stream_pin_endpoint3_ingress0,
    input [31:0] stream_pin_endpoint3_ingress1,
    input [31:0] stream_pin_endpoint3_ingress2,
    input [31:0] stream_pin_endpoint3_ingress3,
    input [31:0] stream_pin_endpoint3_ingress4,
    input [31:0] stream_pin_endpoint3_ingress5,
    input [31:0] stream_pin_endpoint3_ingress6,
    input [31:0] stream_pin_endpoint3_ingress7,
    input [31:0] stream_pin_endpoint3_ingress8,
    input [31:0] stream_pin_endpoint3_ingress9,
    input [31:0] stream_pin_endpoint3_ingress10,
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
    input stream_pin_endpoint4_offer_credit,
    output [31:0] stream_pin_endpoint4_field0,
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
    output [31:0] stream_pin_endpoint5_field0,
    input stream_pin_endpoint6_available,
    input stream_pin_endpoint6_handshake,
    output stream_pin_endpoint6_consume,
    input stream_pin_endpoint6_drained,
    input stream_pin_endpoint6_valid,
    output stream_pin_endpoint6_ready,
    output stream_pin_endpoint6_reserved,
    output [1:0] stream_pin_endpoint6_quota,
    output stream_pin_endpoint6_enqueue,
    output stream_pin_endpoint6_release,
    output stream_pin_endpoint6_publication,
    input stream_pin_endpoint6_offer_credit,
    output [31:0] stream_pin_endpoint6_field0,
    input stream_pin_endpoint7_available,
    input stream_pin_endpoint7_handshake,
    output stream_pin_endpoint7_consume,
    input stream_pin_endpoint7_drained,
    input stream_pin_endpoint7_valid,
    output stream_pin_endpoint7_ready,
    output stream_pin_endpoint7_reserved,
    output stream_pin_endpoint7_quota,
    output stream_pin_endpoint7_enqueue,
    output stream_pin_endpoint7_release,
    output stream_pin_endpoint7_publication,
    input stream_pin_endpoint7_offer_credit,
    output [7:0] stream_pin_endpoint7_field0,
    input stream_pin_endpoint8_available,
    input stream_pin_endpoint8_handshake,
    output stream_pin_endpoint8_consume,
    input stream_pin_endpoint8_drained,
    input stream_pin_endpoint8_valid,
    output stream_pin_endpoint8_ready,
    output stream_pin_endpoint8_reserved,
    output stream_pin_endpoint8_quota,
    output stream_pin_endpoint8_enqueue,
    output stream_pin_endpoint8_release,
    output stream_pin_endpoint8_publication,
    input stream_pin_endpoint8_offer_credit,
    output [31:0] stream_pin_endpoint8_field0,
    output [31:0] stream_pin_endpoint8_field1,
    output [31:0] stream_pin_endpoint8_field2,
    output [31:0] stream_pin_endpoint8_field3,
    output [31:0] stream_pin_endpoint8_field4,
    output [31:0] stream_pin_endpoint8_field5,
    output [31:0] stream_pin_endpoint8_field6,
    output [31:0] stream_pin_endpoint8_field7,
    output [31:0] stream_pin_endpoint8_field8,
    output [31:0] stream_pin_endpoint8_field9,
    output [31:0] stream_pin_endpoint8_field10,
    output [31:0] stream_pin_endpoint8_field11,
    output [31:0] stream_pin_endpoint8_field12,
    output [31:0] stream_pin_endpoint8_field13,
    output [31:0] stream_pin_endpoint8_field14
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
    string siderix_stream_headers;
    string siderix_stream_requests;
    string siderix_stream_status0;
    string siderix_stream_status1;
    string siderix_stream_assignment;
    string siderix_stream_commands0;
    string siderix_stream_commands1;
    string siderix_stream_fences;
    string siderix_stream_notices;
    `endif
    // M14 kernel interface contract:
//   param `headers` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `headers`
//   param `requests` (in, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `requests`
//   param `status0` (in, stream [352b, 11 field(s), 44B storage], axis, data=352b) → stream `status0`
//   param `status1` (in, stream [352b, 11 field(s), 44B storage], axis, data=352b) → stream `status1`
//   param `assignment` (out, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `assignment`
//   param `commands0` (out, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `commands0`
//   param `commands1` (out, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `commands1`
//   param `fences` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `fences`
//   param `notices` (out, stream [480b, 15 field(s), 60B storage], axis, data=480b) → stream `notices`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

(* DONT_TOUCH = "TRUE" *)
reg scope_reset_n_q = 1'd0;
reg bank85_reset_ready_q = 1'd0;
reg [3:0] bank85_reset_cycle_q = 4'd0;
reg launch_seen_q = 1'd0;
reg blk35000000_r0_token_q = 1'd0;
reg blk35000001_r0_token_q = 1'd0;
reg blk35000002_r0_token_q = 1'd0;
reg blk35000003_r0_token_q = 1'd0;
reg blk35000004_r0_token_q = 1'd0;
reg blk35000005_r0_token_q = 1'd0;
reg blk35000006_r0_token_q = 1'd0;
reg blk35000007_r0_token_q = 1'd0;
reg blk35000008_r0_token_q = 1'd0;
reg blk35000009_r0_token_q = 1'd0;
reg blk35000010_r0_token_q = 1'd0;
reg blk35000011_r0_token_q = 1'd0;
reg blk35000012_r0_token_q = 1'd0;
reg blk35000013_r0_token_q = 1'd0;
reg blk35000014_r0_first_q = 1'd1;
reg blk35000014_r0_token_q = 1'd0;
reg blk35000015_r0_token_q = 1'd0;
reg blk35000016_r0_token_q = 1'd0;
reg blk35000017_r0_token_q = 1'd0;
reg blk35000018_r0_token_q = 1'd0;
reg blk35000019_r0_token_q = 1'd0;
reg blk35000020_r0_token_q = 1'd0;
reg blk35000021_r0_token_q = 1'd0;
reg blk35000022_r0_token_q = 1'd0;
reg blk35000023_r0_token_q = 1'd0;
reg blk35000024_r0_token_q = 1'd0;
reg blk35000026_r0_token_q = 1'd0;
reg blk35000027_r0_token_q = 1'd0;
reg blk35000028_r0_token_q = 1'd0;
reg blk35000029_r0_token_q = 1'd0;
reg blk35000030_r0_token_q = 1'd0;
reg blk35000031_r0_token_q = 1'd0;
reg blk35000032_r0_token_q = 1'd0;
reg blk35000033_r0_token_q = 1'd0;
reg blk35000035_r0_token_q = 1'd0;
reg blk35000036_r0_token_q = 1'd0;
reg blk35000037_r0_token_q = 1'd0;
reg blk35000038_r0_token_q = 1'd0;
reg blk35000039_r0_token_q = 1'd0;
reg blk35000040_r0_token_q = 1'd0;
reg blk35000041_r0_token_q = 1'd0;
reg blk35000042_r0_token_q = 1'd0;
reg blk35000043_r0_token_q = 1'd0;
reg blk35000044_r0_token_q = 1'd0;
reg blk35000045_r0_token_q = 1'd0;
reg blk35000047_r0_token_q = 1'd0;
reg blk35000048_r0_token_q = 1'd0;
reg blk35000049_r0_token_q = 1'd0;
reg blk35000050_r0_token_q = 1'd0;
reg blk35000051_r0_token_q = 1'd0;
reg blk35000052_r0_token_q = 1'd0;
reg stream_capture_b2_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b19_c1_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_capture_b15_c1_p2_full_r0 = 1'd0;
reg input_capture_p2_owner_q = 1'd0;
reg endpoint2_ready_q = 1'd0;
reg stream_capture_b16_c1_p3_full_r0 = 1'd0;
reg input_capture_p3_owner_q = 1'd0;
reg endpoint3_ready_q = 1'd0;
reg [2:0] scalar_stage_r0 = 3'd0;
reg operator0_body_used_q = 1'd0;
reg operator0_body_head_q = 1'd0;
reg operator0_body_tail_q = 1'd0;
reg operator0_body_slot0_live_q = 1'd0;
reg [1:0] operator0_body_slot0_age_q = 2'd0;
reg operator0_body_slot1_live_q = 1'd0;
reg [1:0] operator0_body_slot1_age_q = 2'd0;
reg operator0_r0_complete_q = 1'd0;
wire bank85_reset_p0_en = (scope_reset_n_q & ($unsigned(bank85_reset_cycle_q) < $unsigned(4'd8)));
wire [2:0] bank85_reset_p0_addr = bank85_reset_cycle_q;
wire reset_ready = bank85_reset_ready_q;
wire direct_out_b35000024_c1_s2_use_e1_exclude_c1_s2;
wire blk35000000_r0_live = blk35000000_r0_token_q;
wire [1:0] blk35000000_commit = {1'd0, blk35000000_r0_live};
wire blk35000001_r0_live = blk35000001_r0_token_q;
wire direct_out_b35000001_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b35000001_c0_s1_use_e0_exclude_c0_s1;
wire [31:0] direct_out_b35000001_c0_s2_use_e0_exclude_c0_s2 = ({{24{1'b0}}, direct_out_b35000001_c0_s1_use_e0_exclude_c0_s1} | {{31{1'b0}}, direct_out_b35000001_c0_s0_use_e0_exclude_c0_s0});
wire direct_out_b35000001_c0_s3_use_e0_exclude_c0_s3 = (|direct_out_b35000001_c0_s2_use_e0_exclude_c0_s2);
wire blk35000002_r0_live = blk35000002_r0_token_q;
wire blk35000002_r0_c0_active = (blk35000002_r0_live & (!scalar_stage_r0[0]));
wire blk35000002_r0_c1_active = (blk35000002_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk35000002_r0_c2_active = (blk35000002_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk35000002_commit = {blk35000002_r0_c2_active, blk35000002_r0_c1_active, blk35000002_r0_c0_active};
wire blk35000002_c1_branch_use_e1;
wire blk35000003_r0_live = blk35000003_r0_token_q;
wire blk35000004_r0_live = blk35000004_r0_token_q;
wire blk35000005_r0_live = blk35000005_r0_token_q;
wire blk35000005_c0_branch_use_e0;
wire blk35000006_r0_live = blk35000006_r0_token_q;
wire blk35000006_c0_branch_use_e0;
wire blk35000007_r0_live = blk35000007_r0_token_q;
wire [1:0] blk35000007_commit = {1'd0, blk35000007_r0_live};
wire direct_out_b35000007_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint7_offer_credit);
wire blk35000008_r0_live = blk35000008_r0_token_q;
wire blk35000008_r0_c0_commit = (blk35000008_r0_live & stream_pin_endpoint7_available);
wire blk35000009_r0_live = blk35000009_r0_token_q;
wire blk35000009_c0_branch_use_e0;
wire blk35000010_r0_live = blk35000010_r0_token_q;
wire [1:0] blk35000010_commit = {1'd0, blk35000010_r0_live};
wire [7:0] direct_out_b35000010_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b35000010_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b35000010_c0_s2_use_e0_exclude_c0_s2 = ({{7{1'b0}}, direct_out_b35000010_c0_s1_use_e0_exclude_c0_s1[1:0]} >> 1);
wire [1:0] direct_out_b35000010_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b35000010_c0_s5_use_e0_exclude_c0_s5 = direct_out_b35000010_c0_s4_use_e0_exclude_c0_s4[0];
wire direct_out_b35000010_c0_s7_use_e0_exclude_c0_s7;
wire direct_out_b35000010_c0_s8_use_e0_exclude_c0_s8 = (!direct_out_b35000010_c0_s7_use_e0_exclude_c0_s7);
wire [1:0] direct_out_b35000010_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b35000010_c0_s8_use_e0_exclude_c0_s8 ? 2'd1 : 2'd2);
wire [1:0] direct_out_b35000010_c0_s10_use_e0_exclude_c0_s10;
wire direct_out_b35000010_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{24{(($signed(direct_out_b35000010_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35000010_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire direct_out_b35000010_c0_s13_use_e0_exclude_c0_s13 = (!(|{{30{1'b0}}, direct_out_b35000010_c0_s10_use_e0_exclude_c0_s10}));
wire direct_out_b35000010_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b35000010_c0_s13_use_e0_exclude_c0_s13 & direct_out_b35000010_c0_s12_use_e0_exclude_c0_s12);
wire direct_out_b35000010_c0_s15_use_e0_exclude_c0_s15 = ($unsigned({{31{1'b0}}, direct_out_b35000010_c0_s14_use_e0_exclude_c0_s14}) != $unsigned(32'd1));
wire blk35000011_r0_live = blk35000011_r0_token_q;
wire [1:0] blk35000011_commit = {1'd0, blk35000011_r0_live};
wire [31:0] direct_out_b35000011_c0_s1_use_e0_exclude_c0_s1;
wire blk35000011_c0_branch_use_e0;
wire blk35000012_r0_live = blk35000012_r0_token_q;
wire blk35000012_r0_c0_active = (blk35000012_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk35000012_r0_c1_active = (blk35000012_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk35000012_r0_c2_active = (blk35000012_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk35000012_r0_c3_active = (blk35000012_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire blk35000012_r0_c4_active = (blk35000012_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd4)));
wire [4:0] blk35000012_commit = {blk35000012_r0_c4_active, blk35000012_r0_c3_active, blk35000012_r0_c2_active, blk35000012_r0_c1_active, blk35000012_r0_c0_active};
wire [2:0] direct_out_b35000012_c0_s0_use_e0_exclude_c0_s0;
wire [2:0] direct_out_b35000012_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b35000012_c0_s0_use_e0_exclude_c0_s0 | 3'd1);
wire [2:0] direct_out_b35000012_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b35000012_c0_s0_use_e0_exclude_c0_s0 | 3'd2);
wire [2:0] direct_out_b35000012_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b35000012_c0_s0_use_e0_exclude_c0_s0 | 3'd3);
wire blk35000013_r0_live = blk35000013_r0_token_q;
wire [1:0] blk35000013_commit = {1'd0, blk35000013_r0_live};
wire blk35000014_r0_live = blk35000014_r0_token_q;
wire [31:0] initial_r4167_read;
wire blk35000014_c0_branch_use_e0 = ($unsigned(initial_r4167_read) == $unsigned(32'd4));
wire blk35000015_r0_live = blk35000015_r0_token_q;
wire blk35000015_r0_c0_active = (blk35000015_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk35000015_r0_c1_active = (blk35000015_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk35000015_r0_c2_active = (blk35000015_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire [2:0] blk35000015_commit = {blk35000015_r0_c2_active, blk35000015_r0_c1_active, blk35000015_r0_c0_active};
wire blk35000016_r0_live = blk35000016_r0_token_q;
wire blk35000016_r0_c0_active = (blk35000016_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk35000016_r0_c1_active = (blk35000016_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk35000016_r0_c2_active = (blk35000016_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire [2:0] blk35000016_commit = {blk35000016_r0_c2_active, blk35000016_r0_c1_active, blk35000016_r0_c0_active};
wire blk35000017_r0_live = blk35000017_r0_token_q;
wire blk35000017_c0_branch_use_e0;
wire initial_r4152_read;
wire [1:0] initial_r4153_read;
wire initial_r4154_read;
wire initial_r4155_read;
wire [1:0] initial_r4157_read;
wire initial_r4158_read;
wire blk35000018_r0_live = blk35000018_r0_token_q;
wire blk35000018_c0_branch_use_e0;
wire blk35000019_r0_live = blk35000019_r0_token_q;
wire blk35000019_r0_c0_active = (blk35000019_r0_live & (!scalar_stage_r0[0]));
wire blk35000019_r0_c1_active = (blk35000019_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk35000019_r0_c2_active = (blk35000019_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk35000019_commit = {blk35000019_r0_c2_active, blk35000019_r0_c1_active, blk35000019_r0_c0_active};
wire blk35000019_c1_branch_use_e1;
wire blk35000020_r0_live = blk35000020_r0_token_q;
wire blk35000020_c0_branch_use_e0;
wire blk35000021_r0_live = blk35000021_r0_token_q;
wire blk35000021_c0_branch_use_e0;
wire blk35000022_r0_live = blk35000022_r0_token_q;
wire blk35000022_c0_branch_use_e0;
wire blk35000023_r0_live = blk35000023_r0_token_q;
wire blk35000023_c0_branch_use_e0;
wire blk35000024_r0_live = blk35000024_r0_token_q;
wire blk35000024_r0_c0_active = (blk35000024_r0_live & (!scalar_stage_r0[0]));
wire blk35000024_r0_c1_active = (blk35000024_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk35000024_r0_c2_active = (blk35000024_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire blk35000024_r0_c1_commit;
wire [2:0] blk35000024_commit = {blk35000024_r0_c2_active, blk35000024_r0_c1_commit, blk35000024_r0_c0_active};
wire direct_out_b35000024_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b35000024_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b35000024_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b35000024_c0_s1_use_e0_exclude_c0_s1 | direct_out_b35000024_c0_s2_use_e0_exclude_c0_s2);
wire [7:0] direct_out_b35000024_c0_s4_use_e0_exclude_c0_s4;
wire [30:0] direct_out_b35000024_c0_s5_use_e0_exclude_c0_s5 = ({{23{1'b0}}, direct_out_b35000024_c0_s4_use_e0_exclude_c0_s4} >> 1);
wire direct_out_b35000024_c0_s6_use_e0_exclude_c0_s6 = direct_out_b35000024_c0_s5_use_e0_exclude_c0_s5[0];
wire direct_out_b35000024_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b35000024_c0_s3_use_e0_exclude_c0_s3 & direct_out_b35000024_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b35000024_c0_s9_use_e0_exclude_c0_s9;
wire direct_out_b35000024_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b35000024_c0_s7_use_e0_exclude_c0_s7 & direct_out_b35000024_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b35000024_c0_s11_use_e0_exclude_c0_s11;
wire direct_out_b35000024_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b35000024_c0_s1_use_e0_exclude_c0_s1 | direct_out_b35000024_c0_s11_use_e0_exclude_c0_s11);
wire direct_out_b35000024_c0_s13_use_e0_exclude_c0_s13;
wire direct_out_b35000024_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b35000024_c0_s12_use_e0_exclude_c0_s12 & direct_out_b35000024_c0_s13_use_e0_exclude_c0_s13);
wire blk35000024_c1_branch_use_e1;
wire blk35000026_r0_live = blk35000026_r0_token_q;
wire blk35000026_c0_branch_use_e0;
wire blk35000027_r0_live = blk35000027_r0_token_q;
wire blk35000027_r0_c0_commit = (blk35000027_r0_live & stream_pin_endpoint5_available);
wire blk35000028_r0_live = blk35000028_r0_token_q;
wire blk35000028_r0_c0_commit = (blk35000028_r0_live & stream_pin_endpoint6_available);
wire blk35000029_r0_live = blk35000029_r0_token_q;
wire blk35000029_r0_c0_active = (blk35000029_r0_live & (!scalar_stage_r0[0]));
wire blk35000029_r0_c1_active = (blk35000029_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk35000029_r0_c0_commit;
wire blk35000029_r0_c1_commit;
wire [1:0] blk35000029_commit = {blk35000029_r0_c1_commit, blk35000029_r0_c0_commit};
wire blk35000030_r0_live = blk35000030_r0_token_q;
wire blk35000030_r0_c0_commit = (blk35000030_r0_live & stream_pin_endpoint5_available);
wire blk35000031_r0_live = blk35000031_r0_token_q;
wire blk35000031_r0_c0_commit = (blk35000031_r0_live & stream_pin_endpoint6_available);
wire blk35000032_r0_live = blk35000032_r0_token_q;
wire blk35000032_r0_c0_active = (blk35000032_r0_live & (!scalar_stage_r0[0]));
wire blk35000032_r0_c1_active = (blk35000032_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk35000032_r0_c2_active = (blk35000032_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk35000032_commit = {blk35000032_r0_c2_active, blk35000032_r0_c1_active, blk35000032_r0_c0_active};
wire [7:0] direct_out_b35000032_c0_s0_use_e0_exclude_c0_s0;
wire [1:0] direct_out_b35000032_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b35000032_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b35000032_c0_s4_use_e0_exclude_c0_s4 = (!(|{{30{1'b0}}, direct_out_b35000032_c0_s1_use_e0_exclude_c0_s1}));
wire direct_out_b35000032_c0_s5_use_e0_exclude_c0_s5 = (!direct_out_b35000032_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b35000032_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{24{(($signed(direct_out_b35000032_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35000032_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire direct_out_b35000032_c0_s8_use_e0_exclude_c0_s8;
wire direct_out_b35000032_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b35000032_c0_s5_use_e0_exclude_c0_s5 | direct_out_b35000032_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b35000032_c1_s4_use_e1_exclude_c1_s4;
wire blk35000033_r0_live = blk35000033_r0_token_q;
wire [7:0] direct_out_b35000033_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b35000033_c0_s1_use_e0_exclude_c0_s1 = (!(|{{24{(($signed(direct_out_b35000033_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35000033_c0_s0_use_e0_exclude_c0_s0}));
wire blk35000033_c0_branch_use_e0 = (!direct_out_b35000033_c0_s1_use_e0_exclude_c0_s1);
wire blk35000035_r0_live = blk35000035_r0_token_q;
wire [7:0] direct_out_b35000035_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b35000035_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b35000035_c0_s4_use_e0_exclude_c0_s4 = ($unsigned(32'd1) < $unsigned({{24{1'b0}}, direct_out_b35000035_c0_s0_use_e0_exclude_c0_s0}));
wire [31:0] direct_out_b35000035_c0_s5_use_e0_exclude_c0_s5 = ({{31{1'b0}}, direct_out_b35000035_c0_s4_use_e0_exclude_c0_s4} | direct_out_b35000035_c0_s3_use_e0_exclude_c0_s3);
wire blk35000035_c0_branch_use_e0 = (|direct_out_b35000035_c0_s5_use_e0_exclude_c0_s5);
wire blk35000036_r0_live = blk35000036_r0_token_q;
wire direct_out_b35000036_c0_s0_use_e0_exclude_c0_s0;
wire [1:0] direct_out_b35000036_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b35000036_c0_s0_use_e0_exclude_c0_s0 ? 2'd1 : 2'd2);
wire [1:0] direct_out_b35000036_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b35000036_c0_s4_use_e0_exclude_c0_s4 = (!(|{{30{1'b0}}, direct_out_b35000036_c0_s2_use_e0_exclude_c0_s2}));
wire blk35000037_r0_live = blk35000037_r0_token_q;
wire [1:0] blk35000037_commit = {1'd0, blk35000037_r0_live};
wire [2:0] direct_out_b35000037_c0_s0_use_e0_exclude_c0_s0;
wire [2:0] direct_out_b35000037_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b35000037_c0_s0_use_e0_exclude_c0_s0 | 3'd3);
wire blk35000037_c0_branch_use_e0;
wire blk35000038_r0_live = blk35000038_r0_token_q;
wire blk35000038_c0_branch_use_e0;
wire blk35000039_r0_live = blk35000039_r0_token_q;
wire blk35000039_r0_c0_active = (blk35000039_r0_live & (!(|scalar_stage_r0)));
wire blk35000039_r0_c1_active = (blk35000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk35000039_r0_c2_active = (blk35000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk35000039_r0_c3_active = (blk35000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk35000039_r0_c4_active = (blk35000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk35000039_r0_c5_active = (blk35000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk35000039_r0_c6_active = (blk35000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk35000039_r0_c7_active = (blk35000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk35000039_r0_c8_active = (blk35000039_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire [8:0] blk35000039_commit = {blk35000039_r0_c8_active, blk35000039_r0_c7_active, blk35000039_r0_c6_active, blk35000039_r0_c5_active, blk35000039_r0_c4_active, blk35000039_r0_c3_active, blk35000039_r0_c2_active, blk35000039_r0_c1_active, blk35000039_r0_c0_active};
wire [23:0] direct_out_b35000039_c0_s10_use_e0_exclude_c0_s10;
wire [31:0] direct_out_b35000039_c0_s12_use_e0_exclude_c0_s12;
wire [31:0] direct_out_b35000039_c0_s13_use_e0_exclude_c0_s13;
wire [31:0] direct_out_b35000039_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b35000039_c0_s13_use_e0_exclude_c0_s13 | {{8{1'b0}}, direct_out_b35000039_c0_s10_use_e0_exclude_c0_s10});
wire [31:0] direct_out_b35000039_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b35000039_c0_s14_use_e0_exclude_c0_s14 | direct_out_b35000039_c0_s12_use_e0_exclude_c0_s12);
wire blk35000040_r0_live = blk35000040_r0_token_q;
wire blk35000040_r0_c0_active = (blk35000040_r0_live & (!(|scalar_stage_r0)));
wire blk35000040_r0_c1_active = (blk35000040_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk35000040_r0_c2_active = (blk35000040_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk35000040_r0_c3_active = (blk35000040_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk35000040_r0_c4_active = (blk35000040_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk35000040_r0_c5_active = (blk35000040_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk35000040_r0_c6_active = (blk35000040_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk35000040_r0_c7_active = (blk35000040_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk35000040_r0_c8_active = (blk35000040_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire [8:0] blk35000040_commit = {blk35000040_r0_c8_active, blk35000040_r0_c7_active, blk35000040_r0_c6_active, blk35000040_r0_c5_active, blk35000040_r0_c4_active, blk35000040_r0_c3_active, blk35000040_r0_c2_active, blk35000040_r0_c1_active, blk35000040_r0_c0_active};
wire [23:0] direct_out_b35000040_c0_s10_use_e0_exclude_c0_s10;
wire [31:0] direct_out_b35000040_c0_s12_use_e0_exclude_c0_s12;
wire [31:0] direct_out_b35000040_c0_s13_use_e0_exclude_c0_s13;
wire [31:0] direct_out_b35000040_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b35000040_c0_s13_use_e0_exclude_c0_s13 | {{8{1'b0}}, direct_out_b35000040_c0_s10_use_e0_exclude_c0_s10});
wire [31:0] direct_out_b35000040_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b35000040_c0_s14_use_e0_exclude_c0_s14 | direct_out_b35000040_c0_s12_use_e0_exclude_c0_s12);
wire blk35000041_r0_live = blk35000041_r0_token_q;
wire blk35000041_r0_c0_active = (blk35000041_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk35000041_r0_c1_active = (blk35000041_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk35000041_r0_c2_active = (blk35000041_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk35000041_r0_c3_active = (blk35000041_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [3:0] blk35000041_commit = {blk35000041_r0_c3_active, blk35000041_r0_c2_active, blk35000041_r0_c1_active, blk35000041_r0_c0_active};
wire blk35000042_r0_live = blk35000042_r0_token_q;
wire [1:0] blk35000042_commit = {1'd0, blk35000042_r0_live};
wire [31:0] direct_out_b35000042_c0_s3_use_e0_exclude_c0_s3;
wire [31:0] direct_out_b35000042_c0_s4_use_e0_exclude_c0_s4;
wire [31:0] direct_out_b35000042_c0_s5_use_e0_exclude_c0_s5;
wire blk35000042_c0_branch_use_e0;
wire blk35000043_r0_live = blk35000043_r0_token_q;
wire blk35000043_c0_branch_use_e0;
wire blk35000044_r0_live = blk35000044_r0_token_q;
wire blk35000044_c0_branch_use_e0;
wire blk35000045_r0_live = blk35000045_r0_token_q;
wire blk35000047_r0_live = blk35000047_r0_token_q;
wire blk35000048_r0_live = blk35000048_r0_token_q;
wire [1:0] blk35000048_commit = {1'd0, blk35000048_r0_live};
wire [4:0] initial_r4163_read;
wire [4:0] direct_out_b35000048_c0_s0_use_e0_exclude_c0_s0 = (initial_r4163_read + 5'd12);
wire [2:0] direct_out_b35000048_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, direct_out_b35000048_c0_s0_use_e0_exclude_c0_s0} >> 2);
wire blk35000048_c0_branch_use_e0;
wire blk35000049_r0_live = blk35000049_r0_token_q;
wire blk35000049_r0_c0_active = (blk35000049_r0_live & (!(|scalar_stage_r0)));
wire blk35000049_r0_c1_active = (blk35000049_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk35000049_r0_c2_active = (blk35000049_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk35000049_r0_c3_active = (blk35000049_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk35000049_r0_c4_active = (blk35000049_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk35000049_r0_c5_active = (blk35000049_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk35000049_r0_c6_active = (blk35000049_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk35000049_r0_c7_active = (blk35000049_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk35000049_r0_c8_active = (blk35000049_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire [8:0] blk35000049_commit = {blk35000049_r0_c8_active, blk35000049_r0_c7_active, blk35000049_r0_c6_active, blk35000049_r0_c5_active, blk35000049_r0_c4_active, blk35000049_r0_c3_active, blk35000049_r0_c2_active, blk35000049_r0_c1_active, blk35000049_r0_c0_active};
wire direct_out_b35000049_c0_s1_use_e0_exclude_c0_s1;
wire [2:0] direct_out_b35000049_c0_s2_use_e0_exclude_c0_s2 = ({{2{(($signed(direct_out_b35000049_c0_s1_use_e0_exclude_c0_s1) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35000049_c0_s1_use_e0_exclude_c0_s1} & 3'd5);
wire [3:0] direct_out_b35000049_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, direct_out_b35000049_c0_s2_use_e0_exclude_c0_s2} + 4'd4);
wire [5:0] initial_r4165_read;
wire [3:0] direct_out_b35000049_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, initial_r4165_read} >> 2);
wire [5:0] direct_out_b35000049_c0_s6_use_e0_exclude_c0_s6 = (initial_r4165_read + 6'd4);
wire [3:0] direct_out_b35000049_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b35000049_c0_s6_use_e0_exclude_c0_s6} >> 2);
wire [5:0] direct_out_b35000049_c0_s8_use_e0_exclude_c0_s8 = (initial_r4165_read + 6'd8);
wire [3:0] direct_out_b35000049_c0_s9_use_e0_exclude_c0_s9 = ({{1{1'b0}}, direct_out_b35000049_c0_s8_use_e0_exclude_c0_s8} >> 2);
wire [5:0] direct_out_b35000049_c0_s10_use_e0_exclude_c0_s10 = (initial_r4165_read + 6'd12);
wire [3:0] direct_out_b35000049_c0_s11_use_e0_exclude_c0_s11 = ({{1{1'b0}}, direct_out_b35000049_c0_s10_use_e0_exclude_c0_s10} >> 2);
wire [5:0] direct_out_b35000049_c0_s12_use_e0_exclude_c0_s12 = (initial_r4165_read + 6'd16);
wire [3:0] direct_out_b35000049_c0_s13_use_e0_exclude_c0_s13 = ({{1{1'b0}}, direct_out_b35000049_c0_s12_use_e0_exclude_c0_s12} >> 2);
wire [5:0] direct_out_b35000049_c0_s14_use_e0_exclude_c0_s14 = (initial_r4165_read + 6'd20);
wire [3:0] direct_out_b35000049_c0_s15_use_e0_exclude_c0_s15 = ({{1{1'b0}}, direct_out_b35000049_c0_s14_use_e0_exclude_c0_s14} >> 2);
wire [5:0] direct_out_b35000049_c0_s16_use_e0_exclude_c0_s16 = (initial_r4165_read + 6'd24);
wire [3:0] direct_out_b35000049_c0_s17_use_e0_exclude_c0_s17 = ({{1{1'b0}}, direct_out_b35000049_c0_s16_use_e0_exclude_c0_s16} >> 2);
wire [5:0] direct_out_b35000049_c0_s18_use_e0_exclude_c0_s18 = (initial_r4165_read + 6'd28);
wire [3:0] direct_out_b35000049_c0_s19_use_e0_exclude_c0_s19 = ({{1{1'b0}}, direct_out_b35000049_c0_s18_use_e0_exclude_c0_s18} >> 2);
wire [7:0] direct_out_b35000049_c0_s20_use_e0_exclude_c0_s20;
wire [7:0] store_b49_c0_s21_payload_use_e0 = {{{24{1'b0}}, direct_out_b35000049_c0_s20_use_e0_exclude_c0_s20}};
wire [23:0] direct_out_b35000049_c0_s22_use_e0_exclude_c0_s22;
wire [2:0] initial_r4164_read;
wire [2:0] direct_out_b35000049_c0_s23_use_e0_exclude_c0_s23 = (initial_r4164_read + 3'd1);
wire [7:0] direct_out_b35000049_c0_s24_use_e0_exclude_c0_s24 = direct_out_b35000049_c0_s22_use_e0_exclude_c0_s22[7:0];
wire [7:0] store_b49_c0_s25_payload_use_e0 = {{{24{1'b0}}, direct_out_b35000049_c0_s24_use_e0_exclude_c0_s24}};
wire [15:0] direct_out_b35000049_c0_s26_use_e0_exclude_c0_s26;
wire [2:0] direct_out_b35000049_c0_s27_use_e0_exclude_c0_s27 = (initial_r4164_read + 3'd2);
wire [7:0] direct_out_b35000049_c0_s28_use_e0_exclude_c0_s28 = direct_out_b35000049_c0_s26_use_e0_exclude_c0_s26[7:0];
wire [7:0] store_b49_c0_s29_payload_use_e0 = {{{24{1'b0}}, direct_out_b35000049_c0_s28_use_e0_exclude_c0_s28}};
wire [7:0] direct_out_b35000049_c0_s30_use_e0_exclude_c0_s30;
wire [3:0] direct_out_b35000049_c0_s31_use_e0_exclude_c0_s31 = ({{1{1'b0}}, initial_r4164_read} + 4'd3);
wire [7:0] store_b49_c0_s32_payload_use_e0 = {{{24{1'b0}}, direct_out_b35000049_c0_s30_use_e0_exclude_c0_s30}};
wire direct_out_b35000049_c0_s33_use_e0_exclude_c0_s33;
wire [7:0] store_b49_c0_s34_payload_use_e0 = {{{31{1'b0}}, direct_out_b35000049_c0_s33_use_e0_exclude_c0_s33}};
wire blk35000050_r0_live = blk35000050_r0_token_q;
wire blk35000050_r0_c0_active = (blk35000050_r0_live & (!scalar_stage_r0[0]));
wire blk35000050_r0_c1_active = (blk35000050_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk35000050_r0_c2_active = (blk35000050_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk35000050_commit = {blk35000050_r0_c2_active, blk35000050_r0_c1_active, blk35000050_r0_c0_active};
wire [2:0] direct_out_b35000050_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, initial_r4163_read} >> 2);
wire [2:0] direct_out_b35000050_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b35000050_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{29{1'b0}}, direct_out_b35000050_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd1));
wire direct_out_b35000050_c0_s5_use_e0_exclude_c0_s5 = ($unsigned({{29{1'b0}}, direct_out_b35000050_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd2));
wire [4:0] direct_out_b35000050_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b35000050_c0_s4_use_e0_exclude_c0_s4 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b35000050_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b35000050_c0_s5_use_e0_exclude_c0_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b35000050_c0_s6_use_e0_exclude_c0_s6});
wire direct_out_b35000050_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b35000050_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd3));
wire [6:0] direct_out_b35000050_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b35000050_c0_s8_use_e0_exclude_c0_s8 ? 7'd66 : {{1{1'b0}}, direct_out_b35000050_c0_s7_use_e0_exclude_c0_s7});
wire direct_out_b35000050_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b35000050_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd4));
wire [6:0] direct_out_b35000050_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b35000050_c0_s10_use_e0_exclude_c0_s10 ? 7'd88 : direct_out_b35000050_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b35000050_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b35000050_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd5));
wire [6:0] direct_out_b35000050_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b35000050_c0_s12_use_e0_exclude_c0_s12 ? 7'd110 : direct_out_b35000050_c0_s11_use_e0_exclude_c0_s11);
wire direct_out_b35000050_c0_s14_use_e0_exclude_c0_s14 = ($unsigned({{29{1'b0}}, direct_out_b35000050_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd6));
wire [7:0] direct_out_b35000050_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b35000050_c0_s14_use_e0_exclude_c0_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b35000050_c0_s13_use_e0_exclude_c0_s13});
wire blk35000051_r0_live = blk35000051_r0_token_q;
wire [1:0] blk35000051_commit = {1'd0, blk35000051_r0_live};
wire initial_r4161_read;
wire [7:0] direct_out_b35000051_c0_s0_use_e0_exclude_c0_s0 = {{7{1'b0}}, initial_r4161_read};
wire [7:0] direct_out_b35000051_c0_s1_use_e0_exclude_c0_s1 = {{6{1'b0}}, initial_r4157_read};
wire initial_r4166_read;
wire direct_out_b35000051_c0_s3_use_e0_exclude_c0_s3 = (1'd0 - initial_r4166_read);
wire [2:0] direct_out_b35000051_c0_s4_use_e0_exclude_c0_s4 = ({{2{(($signed(direct_out_b35000051_c0_s3_use_e0_exclude_c0_s3) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35000051_c0_s3_use_e0_exclude_c0_s3} & 3'd5);
wire direct_out_b35000051_c0_s5_use_e0_exclude_c0_s5 = (!(|{{24{(($signed(direct_out_b35000051_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35000051_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b35000051_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{24{(($signed(direct_out_b35000051_c0_s1_use_e0_exclude_c0_s1) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35000051_c0_s1_use_e0_exclude_c0_s1}) != $unsigned(32'd2));
wire [1:0] direct_out_b35000051_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b35000051_c0_s5_use_e0_exclude_c0_s5 ? 2'd1 : 2'd2);
wire direct_out_b35000051_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{31{1'b0}}, initial_r4155_read}) == $unsigned({{31{1'b0}}, initial_r4166_read}));
wire direct_out_b35000051_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b35000051_c0_s6_use_e0_exclude_c0_s6 & direct_out_b35000051_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b35000051_c0_s10_use_e0_exclude_c0_s10;
wire direct_out_b35000051_c0_s12_use_e0_exclude_c0_s12 = (initial_r4158_read & direct_out_b35000051_c0_s10_use_e0_exclude_c0_s10);
wire [2:0] direct_out_b35000051_c0_s13_use_e0_exclude_c0_s13 = ({{1{1'b0}}, direct_out_b35000051_c0_s7_use_e0_exclude_c0_s7} ^ 3'd7);
wire [3:0] direct_out_b35000051_c0_s14_use_e0_exclude_c0_s14 = ({{1{1'b0}}, direct_out_b35000051_c0_s4_use_e0_exclude_c0_s4} + 4'd4);
wire [1:0] direct_out_b35000051_c0_s15_use_e0_exclude_c0_s15 = (initial_r4153_read & direct_out_b35000051_c0_s13_use_e0_exclude_c0_s13[1:0]);
wire direct_out_b35000051_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b35000051_c0_s12_use_e0_exclude_c0_s12 ? 1'd0 : initial_r4152_read);
wire direct_out_b35000051_c0_s18_use_e0_exclude_c0_s18 = (initial_r4154_read ^ direct_out_b35000051_c0_s12_use_e0_exclude_c0_s12);
wire direct_out_b35000051_c0_s19_use_e0_exclude_c0_s19 = (direct_out_b35000051_c0_s12_use_e0_exclude_c0_s12 ? 1'd0 : initial_r4158_read);
wire [1:0] direct_out_b35000051_c0_s20_use_e0_exclude_c0_s20 = (direct_out_b35000051_c0_s9_use_e0_exclude_c0_s9 ? 2'd2 : initial_r4157_read);
wire blk35000052_r0_live = blk35000052_r0_token_q;
wire [31:0] initial_r4160_read;
wire [31:0] direct_out_b35000052_c0_s0_use_e0_exclude_c0_s0 = (initial_r4160_read + 32'd4);
wire direct_out_b35000052_c0_s1_use_e0_exclude_c0_s1 = ($unsigned(initial_r4160_read) == $unsigned(32'd8));
wire [31:0] direct_out_b35000052_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b35000052_c0_s1_use_e0_exclude_c0_s1 ? 32'd8 : direct_out_b35000052_c0_s0_use_e0_exclude_c0_s0);
wire initial_r4162_read;
wire blk35000001_r0_take_0 = (blk35000001_r0_live & direct_out_b35000001_c0_s3_use_e0_exclude_c0_s3);
wire blk35000001_r0_take_1 = (blk35000001_r0_live & (!direct_out_b35000001_c0_s3_use_e0_exclude_c0_s3));
wire blk35000002_r0_take_0 = (blk35000002_r0_c1_active & blk35000002_c1_branch_use_e1);
wire blk35000002_r0_take_1 = (blk35000002_r0_c1_active & (!blk35000002_c1_branch_use_e1));
wire blk35000005_r0_take_0 = (blk35000005_r0_live & blk35000005_c0_branch_use_e0);
wire blk35000005_r0_take_1 = (blk35000005_r0_live & (!blk35000005_c0_branch_use_e0));
wire blk35000006_r0_take_0 = (blk35000006_r0_live & blk35000006_c0_branch_use_e0);
wire blk35000006_r0_take_1 = (blk35000006_r0_live & (!blk35000006_c0_branch_use_e0));
wire blk35000007_r0_take_0 = (blk35000007_r0_live & direct_out_b35000007_c0_s2_use_e0_exclude_c0_s2);
wire blk35000007_r0_take_1 = (blk35000007_r0_live & (!direct_out_b35000007_c0_s2_use_e0_exclude_c0_s2));
wire blk35000009_r0_take_0 = (blk35000009_r0_live & blk35000009_c0_branch_use_e0);
wire blk35000009_r0_take_1 = (blk35000009_r0_live & (!blk35000009_c0_branch_use_e0));
wire blk35000010_r0_take_0 = (blk35000010_r0_live & direct_out_b35000010_c0_s15_use_e0_exclude_c0_s15);
wire blk35000010_r0_take_1 = (blk35000010_r0_live & (!direct_out_b35000010_c0_s15_use_e0_exclude_c0_s15));
wire blk35000011_r0_take_0 = (blk35000011_r0_live & blk35000011_c0_branch_use_e0);
wire blk35000011_r0_take_1 = (blk35000011_r0_live & (!blk35000011_c0_branch_use_e0));
wire blk35000014_r0_take_0 = (blk35000014_r0_live & blk35000014_c0_branch_use_e0);
wire blk35000014_r0_take_1 = (blk35000014_r0_live & (!blk35000014_c0_branch_use_e0));
wire blk35000017_r0_take_0 = (blk35000017_r0_live & blk35000017_c0_branch_use_e0);
wire blk35000017_r0_take_1 = (blk35000017_r0_live & (!blk35000017_c0_branch_use_e0));
wire blk35000018_r0_take_0 = (blk35000018_r0_live & blk35000018_c0_branch_use_e0);
wire blk35000018_r0_take_1 = (blk35000018_r0_live & (!blk35000018_c0_branch_use_e0));
wire blk35000019_r0_take_0 = (blk35000019_r0_c1_active & blk35000019_c1_branch_use_e1);
wire blk35000019_r0_take_1 = (blk35000019_r0_c1_active & (!blk35000019_c1_branch_use_e1));
wire blk35000020_r0_take_0 = (blk35000020_r0_live & blk35000020_c0_branch_use_e0);
wire blk35000020_r0_take_1 = (blk35000020_r0_live & (!blk35000020_c0_branch_use_e0));
wire blk35000021_r0_take_0 = (blk35000021_r0_live & blk35000021_c0_branch_use_e0);
wire blk35000021_r0_take_1 = (blk35000021_r0_live & (!blk35000021_c0_branch_use_e0));
wire blk35000022_r0_take_0 = (blk35000022_r0_live & blk35000022_c0_branch_use_e0);
wire blk35000022_r0_take_1 = (blk35000022_r0_live & (!blk35000022_c0_branch_use_e0));
wire blk35000023_r0_take_0 = (blk35000023_r0_live & blk35000023_c0_branch_use_e0);
wire blk35000023_r0_take_1 = (blk35000023_r0_live & (!blk35000023_c0_branch_use_e0));
wire blk35000024_r0_take_0 = (blk35000024_r0_c1_commit & blk35000024_c1_branch_use_e1);
wire blk35000024_r0_take_1 = (blk35000024_r0_c1_commit & (!blk35000024_c1_branch_use_e1));
wire blk35000026_r0_take_0 = (blk35000026_r0_live & blk35000026_c0_branch_use_e0);
wire blk35000026_r0_take_1 = (blk35000026_r0_live & (!blk35000026_c0_branch_use_e0));
wire blk35000032_r0_take_0 = (blk35000032_r0_c1_active & direct_out_b35000032_c1_s4_use_e1_exclude_c1_s4);
wire blk35000032_r0_take_1 = (blk35000032_r0_c1_active & (!direct_out_b35000032_c1_s4_use_e1_exclude_c1_s4));
wire blk35000033_r0_take_0 = (blk35000033_r0_live & blk35000033_c0_branch_use_e0);
wire blk35000033_r0_take_1 = (blk35000033_r0_live & (!blk35000033_c0_branch_use_e0));
wire blk35000035_r0_take_0 = (blk35000035_r0_live & blk35000035_c0_branch_use_e0);
wire blk35000035_r0_take_1 = (blk35000035_r0_live & (!blk35000035_c0_branch_use_e0));
wire blk35000036_r0_take_0 = (blk35000036_r0_live & direct_out_b35000036_c0_s4_use_e0_exclude_c0_s4);
wire blk35000036_r0_take_1 = (blk35000036_r0_live & (!direct_out_b35000036_c0_s4_use_e0_exclude_c0_s4));
wire blk35000037_r0_take_0 = (blk35000037_r0_live & blk35000037_c0_branch_use_e0);
wire blk35000037_r0_take_1 = (blk35000037_r0_live & (!blk35000037_c0_branch_use_e0));
wire blk35000038_r0_take_0 = (blk35000038_r0_live & blk35000038_c0_branch_use_e0);
wire blk35000038_r0_take_1 = (blk35000038_r0_live & (!blk35000038_c0_branch_use_e0));
wire blk35000042_r0_take_0 = (blk35000042_r0_live & blk35000042_c0_branch_use_e0);
wire blk35000042_r0_take_1 = (blk35000042_r0_live & (!blk35000042_c0_branch_use_e0));
wire blk35000043_r0_take_0 = (blk35000043_r0_live & blk35000043_c0_branch_use_e0);
wire blk35000043_r0_take_1 = (blk35000043_r0_live & (!blk35000043_c0_branch_use_e0));
wire blk35000044_r0_take_0 = (blk35000044_r0_live & blk35000044_c0_branch_use_e0);
wire blk35000044_r0_take_1 = (blk35000044_r0_live & (!blk35000044_c0_branch_use_e0));
wire blk35000048_r0_take_0 = (blk35000048_r0_live & blk35000048_c0_branch_use_e0);
wire blk35000048_r0_take_1 = (blk35000048_r0_live & (!blk35000048_c0_branch_use_e0));
wire blk35000052_r0_take_0 = (blk35000052_r0_live & initial_r4162_read);
wire blk35000052_r0_take_1 = (blk35000052_r0_live & (!initial_r4162_read));
wire blk35000002_r0_reset = (blk35000001_r0_take_1 | (blk35000002_r0_take_0 | blk35000002_r0_take_1));
wire blk35000012_r0_reset = (blk35000011_r0_take_1 | blk35000012_r0_c3_active);
wire blk35000014_r0_first = blk35000014_r0_first_q;
wire blk35000015_r0_reset = (blk35000014_r0_take_1 | blk35000015_r0_c2_active);
wire blk35000016_r0_reset = (blk35000014_r0_take_0 | blk35000016_r0_c2_active);
wire blk35000019_r0_reset = (blk35000052_r0_take_0 | (blk35000019_r0_take_0 | blk35000019_r0_take_1));
wire blk35000024_r0_reset = (blk35000020_r0_take_0 | (blk35000024_r0_take_0 | blk35000024_r0_take_1));
wire blk35000029_r0_reset = (blk35000024_r0_take_0 | blk35000029_r0_c1_commit);
wire blk35000032_r0_reset = ((((((((blk35000019_r0_take_0 | blk35000021_r0_take_0) | blk35000024_r0_take_1) | blk35000027_r0_c0_commit) | blk35000028_r0_c0_commit) | blk35000029_r0_c1_commit) | blk35000030_r0_c0_commit) | blk35000031_r0_c0_commit) | (blk35000032_r0_take_0 | blk35000032_r0_take_1));
wire blk35000039_r0_reset = (blk35000038_r0_take_1 | blk35000039_r0_c7_active);
wire blk35000040_r0_reset = (blk35000038_r0_take_0 | blk35000040_r0_c7_active);
wire blk35000041_r0_reset = ((blk35000039_r0_c7_active | blk35000040_r0_c7_active) | blk35000041_r0_c2_active);
wire blk35000049_r0_reset = (blk35000048_r0_take_1 | blk35000049_r0_c7_active);
wire blk35000050_r0_reset = (blk35000048_r0_take_0 | blk35000050_r0_c1_active);
wire stream_capture_b2_c1_p0_take_r0;
wire stream_capture_b2_c1_p0_present = (blk35000002_r0_c1_active & (stream_capture_b2_c1_p0_full_r0 | stream_capture_b2_c1_p0_take_r0));
wire stream_capture_b2_c1_p0_write = ((blk35000002_r0_c1_active & (!(stream_capture_b2_c1_p0_full_r0 | stream_capture_b2_c1_p0_take_r0))) | stream_capture_b2_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b19_c1_p1_take_r0;
wire stream_capture_b19_c1_p1_present = (blk35000019_r0_c1_active & (stream_capture_b19_c1_p1_full_r0 | stream_capture_b19_c1_p1_take_r0));
wire stream_capture_b19_c1_p1_write = ((blk35000019_r0_c1_active & (!(stream_capture_b19_c1_p1_full_r0 | stream_capture_b19_c1_p1_take_r0))) | stream_capture_b19_c1_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b15_c1_p2_take_r0;
wire stream_capture_b15_c1_p2_present = (blk35000015_r0_c1_active & (stream_capture_b15_c1_p2_full_r0 | stream_capture_b15_c1_p2_take_r0));
wire stream_capture_b15_c1_p2_write = ((blk35000015_r0_c1_active & (!(stream_capture_b15_c1_p2_full_r0 | stream_capture_b15_c1_p2_take_r0))) | stream_capture_b15_c1_p2_take_r0);
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire stream_capture_b16_c1_p3_take_r0;
wire stream_capture_b16_c1_p3_present = (blk35000016_r0_c1_active & (stream_capture_b16_c1_p3_full_r0 | stream_capture_b16_c1_p3_take_r0));
wire stream_capture_b16_c1_p3_write = ((blk35000016_r0_c1_active & (!(stream_capture_b16_c1_p3_full_r0 | stream_capture_b16_c1_p3_take_r0))) | stream_capture_b16_c1_p3_take_r0);
wire endpoint3_ready = endpoint3_ready_q;
wire endpoint3_handshake = (stream_pin_endpoint3_peer & endpoint3_ready);
wire stream_capture_b11_c0_p4_offer_credit = (blk35000011_r0_live & stream_pin_endpoint4_offer_credit);
wire stream_offer_b11_c0_p4 = (blk35000011_r0_live & stream_capture_b11_c0_p4_offer_credit);
wire stream_capture_b24_c1_p5_ready_r0 = ((!direct_out_b35000024_c1_s2_use_e1_exclude_c1_s2) | stream_pin_endpoint5_available);
wire [31:0] stream_enqueue_p5_field0 = (blk35000027_r0_c0_commit ? 32'd2 : 32'd3);
wire endpoint5_quota = ((blk35000024_r0_c1_active | blk35000027_r0_live) | blk35000030_r0_live);
wire endpoint5_enqueue = (((blk35000024_r0_c1_commit & direct_out_b35000024_c1_s2_use_e1_exclude_c1_s2) | blk35000027_r0_c0_commit) | blk35000030_r0_c0_commit);
wire [31:0] stream_enqueue_p6_field0;
wire [1:0] endpoint6_quota;
wire endpoint6_enqueue;
wire [7:0] stream_payload_b8_c0_p7_r0_f0;
wire stream_capture_b42_c0_p8_offer_credit = (blk35000042_r0_live & stream_pin_endpoint8_offer_credit);
wire [31:0] stream_payload_b42_c0_p8_r0_f1;
wire [31:0] stream_payload_b42_c0_p8_r0_f2;
wire [31:0] stream_payload_b42_c0_p8_r0_f3;
wire [31:0] stream_payload_b42_c0_p8_r0_f5;
wire [31:0] stream_payload_b42_c0_p8_r0_f6;
wire [31:0] stream_payload_b42_c0_p8_r0_f7;
wire [31:0] stream_payload_b42_c0_p8_r0_f8;
wire [31:0] stream_payload_b42_c0_p8_r0_f9;
wire [31:0] stream_payload_b42_c0_p8_r0_f10;
wire [31:0] stream_payload_b42_c0_p8_r0_f11;
wire [31:0] stream_payload_b42_c0_p8_r0_f12;
wire [31:0] stream_payload_b42_c0_p8_r0_f13;
wire stream_offer_b42_c0_p8 = (blk35000042_r0_live & stream_capture_b42_c0_p8_offer_credit);
wire capture_b12_c0_s1_enable_source_issue = blk35000012_commit[0];
wire capture_b12_c0_s2_enable_source_issue = blk35000012_commit[0];
wire capture_b12_c0_s3_enable_source_issue = blk35000012_commit[0];
wire capture_b24_c0_s14_enable_source_issue = blk35000024_commit[0];
wire capture_b32_c0_s4_enable_source_issue = blk35000032_commit[0];
wire capture_b32_c0_s6_enable_source_issue = blk35000032_commit[0];
wire capture_b32_c0_s9_enable_source_issue = blk35000032_commit[0];
wire capture_b41_c0_s1_enable_source_issue = blk35000041_commit[0];
wire capture_b41_c0_s2_enable_source_issue = blk35000041_commit[0];
wire capture_b49_c0_s7_enable_source_issue = blk35000049_commit[0];
wire capture_b49_c0_s9_enable_source_issue = blk35000049_commit[0];
wire capture_b49_c0_s11_enable_source_issue = blk35000049_commit[0];
wire capture_b49_c0_s13_enable_source_issue = blk35000049_commit[0];
wire capture_b49_c0_s15_enable_source_issue = blk35000049_commit[0];
wire capture_b49_c0_s17_enable_source_issue = blk35000049_commit[0];
wire capture_b49_c0_s19_enable_source_issue = blk35000049_commit[0];
wire capture_b50_c0_s15_enable_source_issue = blk35000050_commit[0];
wire operator0_request = (blk35000029_r0_live & blk35000029_commit[0]);
wire operator0_start;
wire operator0_body_complete;
wire operator0_body_can_start;
wire operator0_body_head = operator0_body_head_q;
wire operator0_body_tail = operator0_body_tail_q;
wire operator0_body_slot0_start = (operator0_start & (!operator0_body_head));
wire operator0_body_slot0_done = (operator0_body_complete & (!operator0_body_tail));
wire operator0_body_slot1_start = (operator0_start & ($unsigned(operator0_body_head) == $unsigned(1'd1)));
wire operator0_body_slot1_done = (operator0_body_complete & ($unsigned(operator0_body_tail) == $unsigned(1'd1)));
wire operator0_r0_complete_level;
wire [31:0] blk35000002_write_1_1_4117_data = (stream_capture_b2_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk35000002_write_1_1_4299_data = (stream_capture_b2_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk35000002_write_1_1_4300_data = (stream_capture_b2_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk35000002_write_1_1_4301_data = (stream_capture_b2_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4169_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress0[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4349_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress1[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4350_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress2[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4351_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress3[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4352_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress4[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4353_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress5[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4354_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress6[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4355_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress7[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4356_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress8[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4357_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress9[31:0] : 32'd0);
wire [31:0] blk35000015_write_1_1_4358_data = (stream_capture_b15_c1_p2_take_r0 ? stream_pin_endpoint2_ingress10[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4181_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress0[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4359_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress1[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4360_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress2[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4361_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress3[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4362_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress4[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4363_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress5[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4364_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress6[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4365_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress7[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4366_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress8[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4367_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress9[31:0] : 32'd0);
wire [31:0] blk35000016_write_1_1_4368_data = (stream_capture_b16_c1_p3_take_r0 ? stream_pin_endpoint3_ingress10[31:0] : 32'd0);
wire [31:0] blk35000019_write_1_1_4206_data = (stream_capture_b19_c1_p1_take_r0 ? stream_pin_endpoint1_ingress0[31:0] : 32'd0);
wire [31:0] arch_w_r4192_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4169_data : blk35000016_write_1_1_4181_data);
wire arch_w_r4192_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
wire [31:0] arch_w_r4193_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4349_data : blk35000016_write_1_1_4359_data);
wire arch_w_r4193_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
wire [31:0] arch_w_r4194_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4350_data : blk35000016_write_1_1_4360_data);
wire arch_w_r4194_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
wire [31:0] arch_w_r4195_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4351_data : blk35000016_write_1_1_4361_data);
wire arch_w_r4195_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
wire [31:0] arch_w_r4196_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4352_data : blk35000016_write_1_1_4362_data);
wire arch_w_r4196_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
wire [31:0] arch_w_r4197_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4353_data : blk35000016_write_1_1_4363_data);
wire arch_w_r4197_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
wire [31:0] arch_w_r4198_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4354_data : blk35000016_write_1_1_4364_data);
wire arch_w_r4198_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
wire [31:0] arch_w_r4199_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4355_data : blk35000016_write_1_1_4365_data);
wire arch_w_r4199_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
wire [31:0] arch_w_r4200_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4356_data : blk35000016_write_1_1_4366_data);
wire arch_w_r4200_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
wire [31:0] arch_w_r4201_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4357_data : blk35000016_write_1_1_4367_data);
wire arch_w_r4201_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
wire [31:0] arch_w_r4202_c0_0_value = (stream_capture_b15_c1_p2_write ? blk35000015_write_1_1_4358_data : blk35000016_write_1_1_4368_data);
wire arch_w_r4202_c0_0_valid = (stream_capture_b15_c1_p2_write | stream_capture_b16_c1_p3_write);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg arch_r4096;
initial arch_r4096 = 0;
reg arch_r4097;
initial arch_r4097 = 0;
reg [1:0] arch_r4098;
initial arch_r4098 = 0;
reg [1:0] arch_r4099;
initial arch_r4099 = 0;
reg arch_r4100;
initial arch_r4100 = 0;
reg arch_r4101;
initial arch_r4101 = 0;
reg [7:0] arch_r4102;
initial arch_r4102 = 0;
reg [1:0] arch_r4103;
initial arch_r4103 = 2'h2;
reg arch_r4104;
initial arch_r4104 = 0;
reg [31:0] arch_r4105;
initial arch_r4105 = 0;
reg [31:0] arch_r4106;
initial arch_r4106 = 0;
reg [31:0] arch_r4107;
initial arch_r4107 = 0;
reg [31:0] arch_r4108;
initial arch_r4108 = 0;
reg arch_r4109;
initial arch_r4109 = 0;
reg arch_r4110;
initial arch_r4110 = 0;
reg arch_r4111;
initial arch_r4111 = 0;
reg arch_r4112;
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
reg arch_r4144;
initial arch_r4144 = 0;
reg [1:0] arch_r4145;
initial arch_r4145 = 0;
reg arch_r4149;
initial arch_r4149 = 0;
reg arch_r4152;
initial arch_r4152 = 0;
reg [1:0] arch_r4153;
initial arch_r4153 = 0;
reg arch_r4154;
initial arch_r4154 = 0;
reg arch_r4155;
initial arch_r4155 = 0;
reg [7:0] arch_r4156;
initial arch_r4156 = 0;
reg [1:0] arch_r4157;
initial arch_r4157 = 0;
reg arch_r4158;
initial arch_r4158 = 0;
reg arch_r4159;
initial arch_r4159 = 0;
reg [31:0] arch_r4160;
initial arch_r4160 = 0;
reg arch_r4161;
initial arch_r4161 = 0;
reg arch_r4162;
initial arch_r4162 = 0;
reg [4:0] arch_r4163;
initial arch_r4163 = 0;
reg [2:0] arch_r4164;
initial arch_r4164 = 0;
reg [5:0] arch_r4165;
initial arch_r4165 = 0;
reg arch_r4166;
initial arch_r4166 = 0;
reg [31:0] arch_r4167;
initial arch_r4167 = 0;
reg [31:0] arch_r4192;
initial arch_r4192 = 0;
reg [31:0] arch_r4193;
initial arch_r4193 = 0;
reg [31:0] arch_r4194;
initial arch_r4194 = 0;
reg [31:0] arch_r4195;
initial arch_r4195 = 0;
reg [31:0] arch_r4196;
initial arch_r4196 = 0;
reg [31:0] arch_r4197;
initial arch_r4197 = 0;
reg [31:0] arch_r4198;
initial arch_r4198 = 0;
reg [31:0] arch_r4199;
initial arch_r4199 = 0;
reg [31:0] arch_r4200;
initial arch_r4200 = 0;
reg [31:0] arch_r4201;
initial arch_r4201 = 0;
reg [31:0] arch_r4202;
initial arch_r4202 = 0;
reg arch_r4203;
initial arch_r4203 = 0;
reg [31:0] arch_r4206;
initial arch_r4206 = 0;
reg [31:0] arch_r4235;
initial arch_r4235 = 0;
reg [7:0] arch_r4236;
initial arch_r4236 = 0;
reg [31:0] arch_r4237;
initial arch_r4237 = 0;
reg [31:0] arch_r4238;
initial arch_r4238 = 0;
reg [31:0] arch_r4239;
initial arch_r4239 = 0;
reg [31:0] arch_r4240;
initial arch_r4240 = 0;
reg [31:0] arch_r4241;
initial arch_r4241 = 0;
reg [31:0] arch_r4242;
initial arch_r4242 = 0;
reg [31:0] arch_r4243;
initial arch_r4243 = 0;
reg [31:0] arch_r4244;
initial arch_r4244 = 0;
reg arch_r4247;
initial arch_r4247 = 0;
reg [2:0] arch_r4248;
initial arch_r4248 = 0;
reg [31:0] arch_r4249;
initial arch_r4249 = 0;
reg [31:0] arch_r4250;
initial arch_r4250 = 0;
reg [31:0] arch_r4251;
initial arch_r4251 = 0;
reg [31:0] arch_r4252;
initial arch_r4252 = 0;
reg [31:0] arch_r4253;
initial arch_r4253 = 0;
reg [31:0] arch_r4254;
initial arch_r4254 = 0;
reg [31:0] arch_r4255;
initial arch_r4255 = 0;
reg [31:0] arch_r4256;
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
reg [31:0] arch_r4299;
initial arch_r4299 = 0;
reg [31:0] arch_r4300;
initial arch_r4300 = 0;
reg [31:0] arch_r4301;
initial arch_r4301 = 0;
reg arch_r4306;
initial arch_r4306 = 0;
reg arch_r4399;
initial arch_r4399 = 0;
reg arch_r4404;
initial arch_r4404 = 0;
reg arch_r4472;
initial arch_r4472 = 0;
reg [1:0] arch_r4482;
initial arch_r4482 = 0;
reg [1:0] arch_r4580;
initial arch_r4580 = 0;
wire [1:0] arch_r4208 = arch_r4098;
wire [1:0] arch_r4148 = arch_r4099;
wire arch_r4135 = arch_r4104;
wire [31:0] arch_r4136 = arch_r4105;
wire [31:0] arch_r4137 = arch_r4106;
wire [31:0] arch_r4138 = arch_r4107;
wire [31:0] arch_r4139 = arch_r4108;
wire arch_r4150 = arch_r4111;
wire arch_r4151 = arch_r4112;
wire [31:0] arch_r4133 = arch_r4113;
wire [31:0] arch_r4132 = arch_r4114;
wire [31:0] arch_r4131 = arch_r4115;
wire [31:0] arch_r4130 = arch_r4116;
wire arch_r4207 = arch_r4152;
wire [1:0] arch_r4272 = arch_r4153;
wire arch_r4273 = arch_r4154;
wire arch_r4274 = arch_r4155;
wire [7:0] arch_r4275 = arch_r4156;
wire [1:0] arch_r4264 = arch_r4157;
wire [1:0] arch_r4276 = arch_r4157;
wire arch_r4209 = arch_r4158;
wire arch_r4277 = arch_r4158;
wire arch_r4278 = arch_r4159;
wire arch_r4481 = arch_r4247;
wire [2:0] arch_r4523 = arch_r4248;

// bank_36 (10 words × 8 bits)
wire bank_36_p0_en;
wire bank_36_p0_we;
wire [3:0] bank_36_p0_addr;
wire signed [7:0] bank_36_p0_wdata = 8'd2;
wire signed [7:0] bank_36_p0_rdata;
wire bank_36_p1_en;
wire bank_36_p1_we;
wire [3:0] bank_36_p1_addr;
wire signed [7:0] bank_36_p1_wdata = 8'd2;
wire signed [7:0] bank_36_p1_rdata;
wire bank_36_p2_en;
wire [3:0] bank_36_p2_addr = 4'd9;
wire signed [7:0] bank_36_p2_wdata = 8'd0;
wire signed [7:0] bank_36_p2_rdata;
wire bank_36_p3_en;
wire [3:0] bank_36_p3_addr = 4'd5;
wire signed [7:0] bank_36_p3_wdata = 8'd0;
wire signed [7:0] bank_36_p3_rdata;
wire bank_36_p4_en;
wire [3:0] bank_36_p4_addr = 4'd6;
wire signed [7:0] bank_36_p4_wdata = 8'd0;
wire signed [7:0] bank_36_p4_rdata;
wire bank_36_p5_en;
wire [3:0] bank_36_p5_addr = 4'd7;
wire signed [7:0] bank_36_p5_wdata = 8'd0;
wire signed [7:0] bank_36_p5_rdata;
wire bank_36_p6_en;
wire [3:0] bank_36_p6_addr = 4'd8;
wire signed [7:0] bank_36_p6_wdata = 8'd0;
wire signed [7:0] bank_36_p6_rdata;
wire bank_36_p7_en;
wire [3:0] bank_36_p7_addr = 4'd4;
wire signed [7:0] bank_36_p7_wdata = 8'd0;
wire signed [7:0] bank_36_p7_rdata;
wire bank_36_p8_en;
wire [3:0] bank_36_p8_addr = 4'd0;
wire signed [7:0] bank_36_p8_wdata = 8'd0;
wire signed [7:0] bank_36_p8_rdata;
wire bank_36_p9_en;
wire [3:0] bank_36_p9_addr = 4'd1;
wire signed [7:0] bank_36_p9_wdata = 8'd0;
wire signed [7:0] bank_36_p9_rdata;
wire bank_36_p10_en;
wire [3:0] bank_36_p10_addr = 4'd2;
wire signed [7:0] bank_36_p10_wdata = 8'd0;
wire signed [7:0] bank_36_p10_rdata;
wire bank_36_p11_en;
wire [3:0] bank_36_p11_addr = 4'd3;
wire signed [7:0] bank_36_p11_wdata = 8'd0;
wire signed [7:0] bank_36_p11_rdata;
wire bank_36_p12_en;
wire bank_36_p12_we;
wire [3:0] bank_36_p12_addr;
wire signed [7:0] bank_36_p12_wdata = store_b49_c0_s21_payload_use_e0;
wire signed [7:0] bank_36_p12_rdata;
wire bank_36_p13_en;
wire bank_36_p13_we;
wire [3:0] bank_36_p13_addr;
wire signed [7:0] bank_36_p13_wdata = store_b49_c0_s25_payload_use_e0;
wire signed [7:0] bank_36_p13_rdata;
wire bank_36_p14_en;
wire bank_36_p14_we;
wire [3:0] bank_36_p14_addr;
wire signed [7:0] bank_36_p14_wdata = store_b49_c0_s29_payload_use_e0;
wire signed [7:0] bank_36_p14_rdata;
wire bank_36_p15_en;
wire bank_36_p15_we;
wire signed [7:0] bank_36_p15_wdata = store_b49_c0_s32_payload_use_e0;
wire signed [7:0] bank_36_p15_rdata;
wire bank_36_p16_en;
wire bank_36_p16_we;
wire signed [7:0] bank_36_p16_wdata = store_b49_c0_s34_payload_use_e0;
wire signed [7:0] bank_36_p16_rdata;
wire bank_36_p17_en;
wire bank_36_p17_we;
wire signed [7:0] bank_36_p17_wdata = 8'd2;
wire signed [7:0] bank_36_p17_rdata;
siderix_kernel__siderix_regfile #(.WORD_W(8), .ADDR_W(4), .DEPTH(10), .PORTS(18), .READ_LATENCY(0), .WRITE_GRANULE_W(8), .READ_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(10), .READ_OFFSETS({32'd10, 32'd10, 32'd10, 32'd10, 32'd10, 32'd10, 32'd10, 32'd9, 32'd8, 32'd7, 32'd6, 32'd5, 32'd4, 32'd3, 32'd2, 32'd1, 32'd0, 32'd0, 32'd0}), .READ_ROWS({4'd3, 4'd2, 4'd1, 4'd0, 4'd4, 4'd8, 4'd7, 4'd6, 4'd5, 4'd9}), .WRITE_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .WRITE_CONNECTIONS(14), .WRITE_OFFSETS({32'd14, 32'd12, 32'd10, 32'd8, 32'd6, 32'd4, 32'd2, 32'd2, 32'd2, 32'd2, 32'd2, 32'd2, 32'd2, 32'd2, 32'd2, 32'd2, 32'd2, 32'd1, 32'd0}), .WRITE_ROWS({4'd9, 4'd4, 4'd9, 4'd4, 4'd8, 4'd3, 4'd7, 4'd2, 4'd6, 4'd1, 4'd5, 4'd0, 4'd9, 4'd4}), .INIT_ENABLE(0)) bank_36 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_36_p17_en, bank_36_p16_en, bank_36_p15_en, bank_36_p14_en, bank_36_p13_en, bank_36_p12_en, bank_36_p11_en, bank_36_p10_en, bank_36_p9_en, bank_36_p8_en, bank_36_p7_en, bank_36_p6_en, bank_36_p5_en, bank_36_p4_en, bank_36_p3_en, bank_36_p2_en, bank_36_p1_en, bank_36_p0_en}),
    .we({bank_36_p17_we, bank_36_p16_we, bank_36_p15_we, bank_36_p14_we, bank_36_p13_we, bank_36_p12_we, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, bank_36_p1_we, bank_36_p0_we}),
    .addr({direct_out_b35000051_c0_s14_use_e0_exclude_c0_s14[3:0], direct_out_b35000049_c0_s3_use_e0_exclude_c0_s3[3:0], direct_out_b35000049_c0_s31_use_e0_exclude_c0_s31[3:0], bank_36_p14_addr[3:0], bank_36_p13_addr[3:0], bank_36_p12_addr[3:0], bank_36_p11_addr[3:0], bank_36_p10_addr[3:0], bank_36_p9_addr[3:0], bank_36_p8_addr[3:0], bank_36_p7_addr[3:0], bank_36_p6_addr[3:0], bank_36_p5_addr[3:0], bank_36_p4_addr[3:0], bank_36_p3_addr[3:0], bank_36_p2_addr[3:0], bank_36_p1_addr[3:0], bank_36_p0_addr[3:0]}),
    .read_index({4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0, 4'd0}),
    .be({1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_36_p17_wdata[7:0], bank_36_p16_wdata[7:0], bank_36_p15_wdata[7:0], bank_36_p14_wdata[7:0], bank_36_p13_wdata[7:0], bank_36_p12_wdata[7:0], bank_36_p11_wdata[7:0], bank_36_p10_wdata[7:0], bank_36_p9_wdata[7:0], bank_36_p8_wdata[7:0], bank_36_p7_wdata[7:0], bank_36_p6_wdata[7:0], bank_36_p5_wdata[7:0], bank_36_p4_wdata[7:0], bank_36_p3_wdata[7:0], bank_36_p2_wdata[7:0], bank_36_p1_wdata[7:0], bank_36_p0_wdata[7:0]}),
    .rdata({bank_36_p17_rdata, bank_36_p16_rdata, bank_36_p15_rdata, bank_36_p14_rdata, bank_36_p13_rdata, bank_36_p12_rdata, bank_36_p11_rdata, bank_36_p10_rdata, bank_36_p9_rdata, bank_36_p8_rdata, bank_36_p7_rdata, bank_36_p6_rdata, bank_36_p5_rdata, bank_36_p4_rdata, bank_36_p3_rdata, bank_36_p2_rdata, bank_36_p1_rdata, bank_36_p0_rdata})
);

// bank_85 (8 words × 32 bits)
wire bank_85_p0_en;
wire [2:0] bank_85_p0_addr;
wire signed [31:0] bank_85_p0_wdata;
wire bank_85_p1_en;
wire [2:0] bank_85_p1_addr;
wire signed [31:0] bank_85_p1_rdata;
wire signed [31:0] bank_85_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(3), .DEPTH(8), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_85 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_85_p0_en),
    .w_addr(bank_85_p0_addr[2:0]),
    .w_data(bank_85_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_85_p1_en),
    .r_addr(bank_85_p1_addr[2:0]),
    .r_data(bank_85_p1_rdata), .r_data_native(bank_85_p1_rdata_native)
);

// bank_97 (16 words × 32 bits)
wire bank_97_p0_en;
wire [3:0] bank_97_p0_addr;
wire signed [31:0] bank_97_p0_wdata;
wire bank_97_p1_en;
wire [3:0] bank_97_p1_addr;
wire signed [31:0] bank_97_p1_rdata;
wire signed [31:0] bank_97_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(4), .DEPTH(16), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_97 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_97_p0_en),
    .w_addr(bank_97_p0_addr[3:0]),
    .w_data(bank_97_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_97_p1_en),
    .r_addr(bank_97_p1_addr[3:0]),
    .r_data(bank_97_p1_rdata), .r_data_native(bank_97_p1_rdata_native)
);

wire [7:0] mem_ld_k36_p3_w8u = bank_36_p3_rdata;
wire [7:0] mem_ld_k36_p4_w8u = bank_36_p4_rdata;
wire [7:0] mem_ld_k36_p5_w8u = bank_36_p5_rdata;
wire [7:0] mem_ld_k36_p6_w8u = bank_36_p6_rdata;
wire [7:0] mem_ld_k36_p8_w8u = bank_36_p8_rdata;
wire [7:0] mem_ld_k36_p9_w8u = bank_36_p9_rdata;
wire [7:0] mem_ld_k36_p10_w8u = bank_36_p10_rdata;
wire [7:0] mem_ld_k36_p11_w8u = bank_36_p11_rdata;
// Producer-qualified local completion-value registers
reg [2:0] lreg_b35000012_c0_s1_1;
reg [2:0] lreg_b35000012_c0_s2_2;
reg [2:0] lreg_b35000012_c0_s3_3;
reg lreg_b35000024_c0_s14_14;
reg lreg_b35000032_c0_s4_4;
reg lreg_b35000032_c0_s6_6;
reg lreg_b35000032_c0_s9_9;
reg [2:0] lreg_b35000041_c0_s1_1;
reg [2:0] lreg_b35000041_c0_s2_2;
reg [3:0] lreg_b35000049_c0_s7_7;
reg [3:0] lreg_b35000049_c0_s9_9;
reg [3:0] lreg_b35000049_c0_s11_11;
reg [3:0] lreg_b35000049_c0_s13_13;
reg [3:0] lreg_b35000049_c0_s15_15;
reg [3:0] lreg_b35000049_c0_s17_17;
reg [3:0] lreg_b35000049_c0_s19_19;
reg [7:0] lreg_b35000050_c0_s15_15;

wire rr_f18_i0_done;
wire rr_f18_i0_ret;
`ifdef SIDERIX_OBSERVE
assign u_rr_f18_i0.siderix_observe = siderix_observe;
assign u_rr_f18_i0.siderix_clock = siderix_clock;
assign u_rr_f18_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f18_i0.siderix_process = siderix_process;
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f18_i0.siderix_stream_stream_0 = siderix_stream_commands1;
`endif
wire rr_f18_i0_stream_pin_endpoint0_consume;
wire rr_f18_i0_stream_pin_endpoint0_ready;
wire operator0_endpoint0_reserved;
wire operator0_endpoint0_quota;
wire operator0_endpoint0_enqueue;
wire operator0_endpoint0_release;
wire rr_f18_i0_stream_pin_endpoint0_publication;
wire [31:0] operator0_endpoint0_field0;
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
assign stream_pin_endpoint1_available = stream_pin_endpoint1_peer;
assign stream_pin_endpoint1_handshake = endpoint1_handshake;
assign stream_pin_endpoint1_consume = endpoint1_handshake;
assign stream_pin_endpoint1_drained = 1'd1;
assign stream_pin_endpoint1_valid = stream_pin_endpoint1_peer;
assign stream_pin_endpoint1_ready = endpoint1_ready;
assign stream_pin_endpoint1_field0 = stream_pin_endpoint1_ingress0;
assign stream_pin_endpoint2_available = stream_pin_endpoint2_peer;
assign stream_pin_endpoint2_handshake = endpoint2_handshake;
assign stream_pin_endpoint2_consume = endpoint2_handshake;
assign stream_pin_endpoint2_drained = 1'd1;
assign stream_pin_endpoint2_valid = stream_pin_endpoint2_peer;
assign stream_pin_endpoint2_ready = endpoint2_ready;
assign stream_pin_endpoint2_field0 = stream_pin_endpoint2_ingress0;
assign stream_pin_endpoint2_field1 = stream_pin_endpoint2_ingress1;
assign stream_pin_endpoint2_field2 = stream_pin_endpoint2_ingress2;
assign stream_pin_endpoint2_field3 = stream_pin_endpoint2_ingress3;
assign stream_pin_endpoint2_field4 = stream_pin_endpoint2_ingress4;
assign stream_pin_endpoint2_field5 = stream_pin_endpoint2_ingress5;
assign stream_pin_endpoint2_field6 = stream_pin_endpoint2_ingress6;
assign stream_pin_endpoint2_field7 = stream_pin_endpoint2_ingress7;
assign stream_pin_endpoint2_field8 = stream_pin_endpoint2_ingress8;
assign stream_pin_endpoint2_field9 = stream_pin_endpoint2_ingress9;
assign stream_pin_endpoint2_field10 = stream_pin_endpoint2_ingress10;
assign stream_pin_endpoint3_available = stream_pin_endpoint3_peer;
assign stream_pin_endpoint3_handshake = endpoint3_handshake;
assign stream_pin_endpoint3_consume = endpoint3_handshake;
assign stream_pin_endpoint3_drained = 1'd1;
assign stream_pin_endpoint3_valid = stream_pin_endpoint3_peer;
assign stream_pin_endpoint3_ready = endpoint3_ready;
assign stream_pin_endpoint3_field0 = stream_pin_endpoint3_ingress0;
assign stream_pin_endpoint3_field1 = stream_pin_endpoint3_ingress1;
assign stream_pin_endpoint3_field2 = stream_pin_endpoint3_ingress2;
assign stream_pin_endpoint3_field3 = stream_pin_endpoint3_ingress3;
assign stream_pin_endpoint3_field4 = stream_pin_endpoint3_ingress4;
assign stream_pin_endpoint3_field5 = stream_pin_endpoint3_ingress5;
assign stream_pin_endpoint3_field6 = stream_pin_endpoint3_ingress6;
assign stream_pin_endpoint3_field7 = stream_pin_endpoint3_ingress7;
assign stream_pin_endpoint3_field8 = stream_pin_endpoint3_ingress8;
assign stream_pin_endpoint3_field9 = stream_pin_endpoint3_ingress9;
assign stream_pin_endpoint3_field10 = stream_pin_endpoint3_ingress10;
assign stream_pin_endpoint4_consume = 1'd0;
assign stream_pin_endpoint4_ready = 1'd0;
assign stream_pin_endpoint4_reserved = 1'd0;
assign stream_pin_endpoint4_quota = 1'd0;
assign stream_pin_endpoint4_enqueue = stream_offer_b11_c0_p4;
assign stream_pin_endpoint4_release = 1'd0;
assign stream_pin_endpoint4_publication = 1'd1;
assign stream_pin_endpoint4_field0 = direct_out_b35000011_c0_s1_use_e0_exclude_c0_s1;
assign stream_pin_endpoint5_consume = 1'd0;
assign stream_pin_endpoint5_ready = 1'd0;
assign stream_pin_endpoint5_reserved = 1'd0;
assign stream_pin_endpoint5_quota = endpoint5_quota;
assign stream_pin_endpoint5_enqueue = endpoint5_enqueue;
assign stream_pin_endpoint5_release = 1'd0;
assign stream_pin_endpoint5_publication = 1'd1;
assign stream_pin_endpoint5_field0 = stream_enqueue_p5_field0;
assign stream_pin_endpoint6_consume = 1'd0;
assign stream_pin_endpoint6_ready = 1'd0;
assign stream_pin_endpoint6_reserved = operator0_endpoint0_reserved;
assign stream_pin_endpoint6_quota = endpoint6_quota;
assign stream_pin_endpoint6_enqueue = endpoint6_enqueue;
assign stream_pin_endpoint6_release = operator0_endpoint0_release;
assign stream_pin_endpoint6_publication = 1'd1;
assign stream_pin_endpoint6_field0 = stream_enqueue_p6_field0;
assign stream_pin_endpoint7_consume = 1'd0;
assign stream_pin_endpoint7_ready = 1'd0;
assign stream_pin_endpoint7_reserved = 1'd0;
assign stream_pin_endpoint7_quota = blk35000008_r0_live;
assign stream_pin_endpoint7_enqueue = blk35000008_r0_c0_commit;
assign stream_pin_endpoint7_release = 1'd0;
assign stream_pin_endpoint7_publication = 1'd1;
assign stream_pin_endpoint7_field0 = stream_payload_b8_c0_p7_r0_f0;
assign stream_pin_endpoint8_consume = 1'd0;
assign stream_pin_endpoint8_ready = 1'd0;
assign stream_pin_endpoint8_reserved = 1'd0;
assign stream_pin_endpoint8_quota = 1'd0;
assign stream_pin_endpoint8_enqueue = stream_offer_b42_c0_p8;
assign stream_pin_endpoint8_release = 1'd0;
assign stream_pin_endpoint8_publication = 1'd1;
assign stream_pin_endpoint8_field0 = direct_out_b35000042_c0_s3_use_e0_exclude_c0_s3;
assign stream_pin_endpoint8_field1 = stream_payload_b42_c0_p8_r0_f1;
assign stream_pin_endpoint8_field2 = stream_payload_b42_c0_p8_r0_f2;
assign stream_pin_endpoint8_field3 = stream_payload_b42_c0_p8_r0_f3;
assign stream_pin_endpoint8_field4 = direct_out_b35000042_c0_s4_use_e0_exclude_c0_s4;
assign stream_pin_endpoint8_field5 = stream_payload_b42_c0_p8_r0_f5;
assign stream_pin_endpoint8_field6 = stream_payload_b42_c0_p8_r0_f6;
assign stream_pin_endpoint8_field7 = stream_payload_b42_c0_p8_r0_f7;
assign stream_pin_endpoint8_field8 = stream_payload_b42_c0_p8_r0_f8;
assign stream_pin_endpoint8_field9 = stream_payload_b42_c0_p8_r0_f9;
assign stream_pin_endpoint8_field10 = stream_payload_b42_c0_p8_r0_f10;
assign stream_pin_endpoint8_field11 = stream_payload_b42_c0_p8_r0_f11;
assign stream_pin_endpoint8_field12 = stream_payload_b42_c0_p8_r0_f12;
assign stream_pin_endpoint8_field13 = stream_payload_b42_c0_p8_r0_f13;
assign stream_pin_endpoint8_field14 = direct_out_b35000042_c0_s5_use_e0_exclude_c0_s5;
siderix_kernel__tx_ul_control_f18_region_53_op53 u_rr_f18_i0 (
    .clk(clk),
    .rst_n(rst_n),
    .start(operator0_start),
    .done(rr_f18_i0_done),
    .ret(rr_f18_i0_ret),
    .stream_pin_endpoint0_available(stream_pin_endpoint6_available),
    .stream_pin_endpoint0_handshake(stream_pin_endpoint6_handshake),
    .stream_pin_endpoint0_consume(rr_f18_i0_stream_pin_endpoint0_consume),
    .stream_pin_endpoint0_drained(stream_pin_endpoint6_drained),
    .stream_pin_endpoint0_valid(stream_pin_endpoint6_valid),
    .stream_pin_endpoint0_ready(rr_f18_i0_stream_pin_endpoint0_ready),
    .stream_pin_endpoint0_reserved(operator0_endpoint0_reserved),
    .stream_pin_endpoint0_quota(operator0_endpoint0_quota),
    .stream_pin_endpoint0_enqueue(operator0_endpoint0_enqueue),
    .stream_pin_endpoint0_release(operator0_endpoint0_release),
    .stream_pin_endpoint0_publication(rr_f18_i0_stream_pin_endpoint0_publication),
    .stream_pin_endpoint0_offer_credit(stream_pin_endpoint6_offer_credit),
    .stream_pin_endpoint0_field0(operator0_endpoint0_field0)
);
wire direct_out_b35000024_c1_s1_use_e1_exclude_c1_s1 = ($signed(32'd0) < $signed(bank_85_p1_rdata));
assign direct_out_b35000024_c1_s2_use_e1_exclude_c1_s2 = (lreg_b35000024_c0_s14_14 & direct_out_b35000024_c1_s1_use_e1_exclude_c1_s1);
assign direct_out_b35000001_c0_s0_use_e0_exclude_c0_s0 = (arch_r4111 | arch_r4104);
assign direct_out_b35000001_c0_s1_use_e0_exclude_c0_s1 = {{6{1'b0}}, arch_r4098};
assign blk35000002_c1_branch_use_e1 = (!stream_capture_b2_c1_p0_present);
wire direct_out_b35000004_c0_s0_use_e0_exclude_c0_s0 = arch_r4306;
assign blk35000005_c0_branch_use_e0 = (!arch_r4135);
assign blk35000006_c0_branch_use_e0 = (!(|arch_r4136));
assign blk35000009_c0_branch_use_e0 = arch_r4111;
assign direct_out_b35000010_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4103};
assign direct_out_b35000010_c0_s1_use_e0_exclude_c0_s1 = {{6{1'b0}}, arch_r4099};
wire direct_out_b35000010_c0_s3_use_e0_exclude_c0_s3 = (!arch_r4100);
assign direct_out_b35000010_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b35000010_c0_s3_use_e0_exclude_c0_s3 ? arch_r4099 : {{1{1'b0}}, direct_out_b35000010_c0_s2_use_e0_exclude_c0_s2});
assign direct_out_b35000010_c0_s7_use_e0_exclude_c0_s7 = (arch_r4100 ^ direct_out_b35000010_c0_s5_use_e0_exclude_c0_s5);
assign direct_out_b35000010_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b35000010_c0_s9_use_e0_exclude_c0_s9 & arch_r4099);
assign direct_out_b35000011_c0_s1_use_e0_exclude_c0_s1 = {{31{1'b0}}, arch_r4144};
assign blk35000011_c0_branch_use_e0 = (!stream_capture_b11_c0_p4_offer_credit);
assign direct_out_b35000012_c0_s0_use_e0_exclude_c0_s0 = ({{2{1'b0}}, arch_r4144} << 2);
wire [1:0] direct_out_b35000012_c0_s5_use_e0_exclude_c0_s5 = (arch_r4145 | arch_r4099);
assign initial_r4167_read = (blk35000014_r0_first ? 32'd0 : arch_r4167);
assign blk35000017_c0_branch_use_e0 = (!arch_r4203);
assign initial_r4152_read = (blk35000014_r0_first ? arch_r4097 : arch_r4152);
assign initial_r4153_read = (blk35000014_r0_first ? arch_r4148 : arch_r4153);
assign initial_r4154_read = (blk35000014_r0_first ? arch_r4100 : arch_r4154);
assign initial_r4155_read = (blk35000014_r0_first ? arch_r4101 : arch_r4155);
wire [7:0] initial_r4156_read = (blk35000014_r0_first ? arch_r4102 : arch_r4156);
assign initial_r4157_read = (blk35000014_r0_first ? arch_r4103 : arch_r4157);
assign initial_r4158_read = (blk35000014_r0_first ? arch_r4109 : arch_r4158);
wire initial_r4159_read = (blk35000014_r0_first ? arch_r4150 : arch_r4159);
assign blk35000018_c0_branch_use_e0 = ($unsigned(arch_r4192) == $unsigned(32'd4294967295));
assign blk35000019_c1_branch_use_e1 = (!stream_capture_b19_c1_p1_present);
assign blk35000020_c0_branch_use_e0 = ($unsigned(arch_r4206) == $unsigned(32'd3));
assign blk35000021_c0_branch_use_e0 = ($unsigned(arch_r4206) == $unsigned(32'd4));
assign blk35000022_c0_branch_use_e0 = ($unsigned(arch_r4206) == $unsigned(32'd5));
assign blk35000023_c0_branch_use_e0 = (!arch_r4273);
assign blk35000024_r0_c1_commit = (blk35000024_r0_c1_active & stream_capture_b24_c1_p5_ready_r0);
wire blk35000024_r0_step = (blk35000024_r0_live & ((!blk35000024_r0_c1_active) | stream_capture_b24_c1_p5_ready_r0));
assign direct_out_b35000024_c0_s1_use_e0_exclude_c0_s1 = (!arch_r4277);
assign direct_out_b35000024_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{31{1'b0}}, arch_r4110}) != $unsigned(32'd1));
assign direct_out_b35000024_c0_s4_use_e0_exclude_c0_s4 = {{6{1'b0}}, arch_r4272};
assign direct_out_b35000024_c0_s9_use_e0_exclude_c0_s9 = ($signed(32'd0) < $signed(bank_85_p1_rdata));
assign direct_out_b35000024_c0_s11_use_e0_exclude_c0_s11 = arch_r4110;
assign direct_out_b35000024_c0_s13_use_e0_exclude_c0_s13 = arch_r4272[0];
assign blk35000024_c1_branch_use_e1 = arch_r4472;
assign blk35000026_c0_branch_use_e0 = (!arch_r4274);
assign blk35000029_r0_c0_commit = (blk35000029_r0_c0_active & operator0_body_can_start);
assign blk35000029_r0_c1_commit = (blk35000029_r0_c1_active & operator0_r0_complete_level);
wire blk35000029_r0_step = ((blk35000029_r0_live & ((!blk35000029_r0_c0_active) | operator0_body_can_start)) & ((!blk35000029_r0_c1_active) | operator0_r0_complete_level));
assign direct_out_b35000032_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4208};
assign direct_out_b35000032_c0_s1_use_e0_exclude_c0_s1 = (arch_r4272 & 2'd2);
assign direct_out_b35000032_c0_s3_use_e0_exclude_c0_s3 = arch_r4272[0];
assign direct_out_b35000032_c0_s8_use_e0_exclude_c0_s8 = (!(|bank_85_p1_rdata));
wire direct_out_b35000032_c1_s1_use_e1_exclude_c1_s1 = (!(|bank_85_p1_rdata));
wire direct_out_b35000032_c1_s2_use_e1_exclude_c1_s2 = (lreg_b35000032_c0_s4_4 | direct_out_b35000032_c1_s1_use_e1_exclude_c1_s1);
wire direct_out_b35000032_c1_s3_use_e1_exclude_c1_s3 = (lreg_b35000032_c0_s9_9 & direct_out_b35000032_c1_s2_use_e1_exclude_c1_s2);
assign direct_out_b35000032_c1_s4_use_e1_exclude_c1_s4 = (lreg_b35000032_c0_s6_6 & direct_out_b35000032_c1_s3_use_e1_exclude_c1_s3);
assign direct_out_b35000033_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4276};
assign direct_out_b35000035_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4208};
assign direct_out_b35000035_c0_s3_use_e0_exclude_c0_s3 = ({{31{1'b0}}, arch_r4207} | {{31{1'b0}}, arch_r4209});
assign direct_out_b35000036_c0_s0_use_e0_exclude_c0_s0 = (!arch_r4273);
assign direct_out_b35000036_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b35000036_c0_s1_use_e0_exclude_c0_s1 & arch_r4272);
assign direct_out_b35000037_c0_s0_use_e0_exclude_c0_s0 = ({{2{1'b0}}, arch_r4273} << 2);
assign blk35000037_c0_branch_use_e0 = ($signed(bank_85_p1_rdata) < $signed(32'd1));
assign blk35000038_c0_branch_use_e0 = (!arch_r4273);
wire [15:0] direct_out_b35000039_c0_s8_use_e0_exclude_c0_s8 = ({{8{1'b0}}, mem_ld_k36_p4_w8u} << 8);
assign direct_out_b35000039_c0_s10_use_e0_exclude_c0_s10 = ({{16{1'b0}}, mem_ld_k36_p5_w8u} << 16);
assign direct_out_b35000039_c0_s12_use_e0_exclude_c0_s12 = ({{24{1'b0}}, mem_ld_k36_p6_w8u} << 24);
assign direct_out_b35000039_c0_s13_use_e0_exclude_c0_s13 = ({{24{1'b0}}, mem_ld_k36_p3_w8u} | {{16{1'b0}}, direct_out_b35000039_c0_s8_use_e0_exclude_c0_s8});
wire [15:0] direct_out_b35000040_c0_s8_use_e0_exclude_c0_s8 = ({{8{1'b0}}, mem_ld_k36_p9_w8u} << 8);
assign direct_out_b35000040_c0_s10_use_e0_exclude_c0_s10 = ({{16{1'b0}}, mem_ld_k36_p10_w8u} << 16);
assign direct_out_b35000040_c0_s12_use_e0_exclude_c0_s12 = ({{24{1'b0}}, mem_ld_k36_p11_w8u} << 24);
assign direct_out_b35000040_c0_s13_use_e0_exclude_c0_s13 = ({{24{1'b0}}, mem_ld_k36_p8_w8u} | {{16{1'b0}}, direct_out_b35000040_c0_s8_use_e0_exclude_c0_s8});
wire [2:0] direct_out_b35000041_c0_s1_use_e0_exclude_c0_s1 = (arch_r4523 | 3'd1);
wire [2:0] direct_out_b35000041_c0_s2_use_e0_exclude_c0_s2 = (arch_r4523 | 3'd2);
wire direct_out_b35000041_c0_s3_use_e0_exclude_c0_s3 = arch_r4236[0];
wire [1:0] direct_out_b35000042_c0_s2_use_e0_exclude_c0_s2 = arch_r4248[1:0];
assign direct_out_b35000042_c0_s3_use_e0_exclude_c0_s3 = {{29{1'b0}}, arch_r4248};
assign direct_out_b35000042_c0_s4_use_e0_exclude_c0_s4 = {{1{1'b0}}, arch_r4252[30:0]};
assign direct_out_b35000042_c0_s5_use_e0_exclude_c0_s5 = {{31{1'b0}}, arch_r4247};
assign blk35000042_c0_branch_use_e0 = (!stream_capture_b42_c0_p8_offer_credit);
assign blk35000043_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4580}) == $unsigned(32'd1));
assign blk35000044_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4580}) == $unsigned(32'd2));
assign initial_r4163_read = (blk35000014_r0_first ? 5'd0 : arch_r4163);
wire [31:0] store_b48_c0_s2_payload_use_e0 = arch_r4192;
assign blk35000048_c0_branch_use_e0 = (!(|arch_r4192));
assign direct_out_b35000049_c0_s1_use_e0_exclude_c0_s1 = (1'd0 - arch_r4399);
assign initial_r4165_read = (blk35000014_r0_first ? 6'd0 : arch_r4165);
wire [31:0] store_b49_c0_s5_payload_use_e0 = arch_r4193;
assign direct_out_b35000049_c0_s20_use_e0_exclude_c0_s20 = arch_r4201[7:0];
assign direct_out_b35000049_c0_s22_use_e0_exclude_c0_s22 = (arch_r4201 >> 8);
assign initial_r4164_read = (blk35000014_r0_first ? 3'd0 : arch_r4164);
assign direct_out_b35000049_c0_s26_use_e0_exclude_c0_s26 = (arch_r4201 >> 16);
assign direct_out_b35000049_c0_s30_use_e0_exclude_c0_s30 = (arch_r4201 >> 24);
assign direct_out_b35000049_c0_s33_use_e0_exclude_c0_s33 = (|arch_r4202);
wire [31:0] store_b49_c1_s0_payload_use_e1 = arch_r4194;
wire [31:0] store_b49_c2_s0_payload_use_e2 = arch_r4195;
wire [31:0] store_b49_c3_s0_payload_use_e3 = arch_r4196;
wire [31:0] store_b49_c4_s0_payload_use_e4 = arch_r4197;
wire [31:0] store_b49_c5_s0_payload_use_e5 = arch_r4198;
wire [31:0] store_b49_c6_s0_payload_use_e6 = arch_r4199;
wire [31:0] store_b49_c7_s0_payload_use_e7 = arch_r4200;
wire direct_out_b35000050_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(bank_85_p1_rdata) == $unsigned(32'd15));
assign direct_out_b35000050_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b35000050_c0_s2_use_e0_exclude_c0_s2 ? 3'd6 : bank_85_p1_rdata[2:0]);
wire [7:0] direct_out_b35000050_c1_s0_use_e1_exclude_c1_s0 = (lreg_b35000050_c0_s15_15 + 8'd6);
assign initial_r4161_read = (blk35000014_r0_first ? 1'd0 : arch_r4161);
assign initial_r4166_read = (blk35000014_r0_first ? 1'd0 : arch_r4166);
assign direct_out_b35000051_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{31{1'b0}}, arch_r4110}) == $unsigned({{31{1'b0}}, initial_r4166_read}));
assign initial_r4160_read = (blk35000014_r0_first ? 32'd4 : arch_r4160);
assign initial_r4162_read = (blk35000014_r0_first ? 1'd0 : arch_r4162);
assign stream_capture_b2_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake)))) & blk35000002_r0_c0_active) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b19_c1_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
wire input_capture_p1_next_owner = (((!(input_capture_p1_owner_q & (endpoint1_ready & (!endpoint1_handshake)))) & blk35000019_r0_c0_active) ? 1'd0 : input_capture_p1_owner_q);
assign stream_capture_b15_c1_p2_take_r0 = (endpoint2_handshake & (!input_capture_p2_owner_q));
wire input_capture_p2_next_owner = (((!(input_capture_p2_owner_q & (endpoint2_ready & (!endpoint2_handshake)))) & blk35000015_r0_c0_active) ? 1'd0 : input_capture_p2_owner_q);
assign stream_capture_b16_c1_p3_take_r0 = (endpoint3_handshake & (!input_capture_p3_owner_q));
wire input_capture_p3_next_owner = (((!(input_capture_p3_owner_q & (endpoint3_ready & (!endpoint3_handshake)))) & blk35000016_r0_c0_active) ? 1'd0 : input_capture_p3_owner_q);
assign stream_enqueue_p6_field0 = (operator0_endpoint0_enqueue ? operator0_endpoint0_field0 : (blk35000031_r0_c0_commit ? 32'd3 : 32'd2));
assign endpoint6_quota = (((blk35000028_r0_live ? 2'd1 : 2'd0) | (blk35000031_r0_live ? 2'd1 : 2'd0)) + {{1{1'b0}}, operator0_endpoint0_quota});
assign endpoint6_enqueue = ((blk35000028_r0_c0_commit | blk35000031_r0_c0_commit) | operator0_endpoint0_enqueue);
assign stream_payload_b8_c0_p7_r0_f0 = {{7{1'b0}}, arch_r4096};
assign stream_payload_b42_c0_p8_r0_f1 = arch_r4249;
assign stream_payload_b42_c0_p8_r0_f2 = arch_r4250;
assign stream_payload_b42_c0_p8_r0_f3 = arch_r4251;
assign stream_payload_b42_c0_p8_r0_f5 = arch_r4254;
assign stream_payload_b42_c0_p8_r0_f6 = arch_r4255;
assign stream_payload_b42_c0_p8_r0_f7 = arch_r4256;
assign stream_payload_b42_c0_p8_r0_f8 = arch_r4257;
assign stream_payload_b42_c0_p8_r0_f9 = arch_r4258;
assign stream_payload_b42_c0_p8_r0_f10 = arch_r4259;
assign stream_payload_b42_c0_p8_r0_f11 = arch_r4260;
assign stream_payload_b42_c0_p8_r0_f12 = arch_r4261;
assign stream_payload_b42_c0_p8_r0_f13 = arch_r4253;
assign operator0_start = (operator0_request & operator0_body_can_start);
assign operator0_body_complete = (rr_f18_i0_done & operator0_body_used_q);
assign operator0_body_can_start = (($unsigned(operator0_body_used_q) < $unsigned(1'd1)) | rr_f18_i0_done);
assign operator0_r0_complete_level = ((rr_f18_i0_done & operator0_body_used_q) | operator0_r0_complete_q);
always @(posedge clk) begin
    if (!rst_n) scope_reset_n_q <= 1'd0;
    else scope_reset_n_q <= rst_n;
    if (!scope_reset_n_q) bank85_reset_ready_q <= 1'd0;
    else bank85_reset_ready_q <= (bank85_reset_ready_q | ($unsigned(bank85_reset_cycle_q) == $unsigned(4'd7)));
    if (!scope_reset_n_q) bank85_reset_cycle_q <= 4'd0;
    else bank85_reset_cycle_q <= (bank85_reset_ready_q ? bank85_reset_cycle_q : (bank85_reset_cycle_q + 4'd1));
    if (!scope_reset_n_q) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!scope_reset_n_q) blk35000000_r0_token_q <= 1'd0;
    else blk35000000_r0_token_q <= ((blk35000000_r0_token_q & (!blk35000000_r0_live)) | (control_pin_launch_level & (!launch_seen_q)));
    if (!scope_reset_n_q) blk35000001_r0_token_q <= 1'd0;
    else blk35000001_r0_token_q <= ((blk35000000_r0_live | blk35000045_r0_live) | (blk35000001_r0_token_q & (!(blk35000001_r0_take_0 | blk35000001_r0_take_1))));
    if (!scope_reset_n_q) blk35000002_r0_token_q <= 1'd0;
    else blk35000002_r0_token_q <= (blk35000001_r0_take_1 | (blk35000002_r0_token_q & (!(blk35000002_r0_take_0 | blk35000002_r0_take_1))));
    if (!scope_reset_n_q) blk35000003_r0_token_q <= 1'd0;
    else blk35000003_r0_token_q <= (blk35000002_r0_take_1 | (blk35000003_r0_token_q & (!blk35000003_r0_live)));
    if (!scope_reset_n_q) blk35000004_r0_token_q <= 1'd0;
    else blk35000004_r0_token_q <= ((blk35000002_r0_take_0 | blk35000003_r0_live) | (blk35000004_r0_token_q & (!blk35000004_r0_live)));
    if (!scope_reset_n_q) blk35000005_r0_token_q <= 1'd0;
    else blk35000005_r0_token_q <= ((blk35000001_r0_take_0 | blk35000004_r0_live) | (blk35000005_r0_token_q & (!(blk35000005_r0_take_0 | blk35000005_r0_take_1))));
    if (!scope_reset_n_q) blk35000006_r0_token_q <= 1'd0;
    else blk35000006_r0_token_q <= (blk35000005_r0_take_1 | (blk35000006_r0_token_q & (!(blk35000006_r0_take_0 | blk35000006_r0_take_1))));
    if (!scope_reset_n_q) blk35000007_r0_token_q <= 1'd0;
    else blk35000007_r0_token_q <= (blk35000006_r0_take_1 | (blk35000007_r0_token_q & (!(blk35000007_r0_take_0 | blk35000007_r0_take_1))));
    if (!scope_reset_n_q) blk35000008_r0_token_q <= 1'd0;
    else blk35000008_r0_token_q <= (blk35000007_r0_take_1 | (blk35000008_r0_token_q & (!blk35000008_r0_c0_commit)));
    if (!scope_reset_n_q) blk35000009_r0_token_q <= 1'd0;
    else blk35000009_r0_token_q <= (blk35000006_r0_take_0 | (blk35000009_r0_token_q & (!(blk35000009_r0_take_0 | blk35000009_r0_take_1))));
    if (!scope_reset_n_q) blk35000010_r0_token_q <= 1'd0;
    else blk35000010_r0_token_q <= (blk35000009_r0_take_1 | (blk35000010_r0_token_q & (!(blk35000010_r0_take_0 | blk35000010_r0_take_1))));
    if (!scope_reset_n_q) blk35000011_r0_token_q <= 1'd0;
    else blk35000011_r0_token_q <= (blk35000010_r0_take_1 | (blk35000011_r0_token_q & (!(blk35000011_r0_take_0 | blk35000011_r0_take_1))));
    if (!scope_reset_n_q) blk35000012_r0_token_q <= 1'd0;
    else blk35000012_r0_token_q <= (blk35000011_r0_take_1 | (blk35000012_r0_token_q & (!blk35000012_r0_c3_active)));
    if (!scope_reset_n_q) blk35000013_r0_token_q <= 1'd0;
    else blk35000013_r0_token_q <= (((((((blk35000005_r0_take_0 | blk35000007_r0_take_0) | blk35000008_r0_c0_commit) | blk35000009_r0_take_0) | blk35000010_r0_take_0) | blk35000011_r0_take_0) | blk35000012_r0_c3_active) | (blk35000013_r0_token_q & (!blk35000013_r0_live)));
    if (!scope_reset_n_q) blk35000014_r0_first_q <= 1'd1;
    else blk35000014_r0_first_q <= ((blk35000014_r0_first_q | blk35000013_r0_live) & (!blk35000052_r0_take_1));
    if (!scope_reset_n_q) blk35000014_r0_token_q <= 1'd0;
    else blk35000014_r0_token_q <= ((blk35000013_r0_live | blk35000052_r0_take_1) | (blk35000014_r0_token_q & (!(blk35000014_r0_take_0 | blk35000014_r0_take_1))));
    if (!scope_reset_n_q) blk35000015_r0_token_q <= 1'd0;
    else blk35000015_r0_token_q <= (blk35000014_r0_take_1 | (blk35000015_r0_token_q & (!blk35000015_r0_c2_active)));
    if (!scope_reset_n_q) blk35000016_r0_token_q <= 1'd0;
    else blk35000016_r0_token_q <= (blk35000014_r0_take_0 | (blk35000016_r0_token_q & (!blk35000016_r0_c2_active)));
    if (!scope_reset_n_q) blk35000017_r0_token_q <= 1'd0;
    else blk35000017_r0_token_q <= ((blk35000015_r0_c2_active | blk35000016_r0_c2_active) | (blk35000017_r0_token_q & (!(blk35000017_r0_take_0 | blk35000017_r0_take_1))));
    if (!scope_reset_n_q) blk35000018_r0_token_q <= 1'd0;
    else blk35000018_r0_token_q <= (blk35000017_r0_take_1 | (blk35000018_r0_token_q & (!(blk35000018_r0_take_0 | blk35000018_r0_take_1))));
    if (!scope_reset_n_q) blk35000019_r0_token_q <= 1'd0;
    else blk35000019_r0_token_q <= (blk35000052_r0_take_0 | (blk35000019_r0_token_q & (!(blk35000019_r0_take_0 | blk35000019_r0_take_1))));
    if (!scope_reset_n_q) blk35000020_r0_token_q <= 1'd0;
    else blk35000020_r0_token_q <= (blk35000019_r0_take_1 | (blk35000020_r0_token_q & (!(blk35000020_r0_take_0 | blk35000020_r0_take_1))));
    if (!scope_reset_n_q) blk35000021_r0_token_q <= 1'd0;
    else blk35000021_r0_token_q <= (blk35000020_r0_take_1 | (blk35000021_r0_token_q & (!(blk35000021_r0_take_0 | blk35000021_r0_take_1))));
    if (!scope_reset_n_q) blk35000022_r0_token_q <= 1'd0;
    else blk35000022_r0_token_q <= (blk35000021_r0_take_1 | (blk35000022_r0_token_q & (!(blk35000022_r0_take_0 | blk35000022_r0_take_1))));
    if (!scope_reset_n_q) blk35000023_r0_token_q <= 1'd0;
    else blk35000023_r0_token_q <= (blk35000022_r0_take_1 | (blk35000023_r0_token_q & (!(blk35000023_r0_take_0 | blk35000023_r0_take_1))));
    if (!scope_reset_n_q) blk35000024_r0_token_q <= 1'd0;
    else blk35000024_r0_token_q <= (blk35000020_r0_take_0 | (blk35000024_r0_token_q & (!(blk35000024_r0_take_0 | blk35000024_r0_take_1))));
    if (!scope_reset_n_q) blk35000026_r0_token_q <= 1'd0;
    else blk35000026_r0_token_q <= (blk35000022_r0_take_0 | (blk35000026_r0_token_q & (!(blk35000026_r0_take_0 | blk35000026_r0_take_1))));
    if (!scope_reset_n_q) blk35000027_r0_token_q <= 1'd0;
    else blk35000027_r0_token_q <= (blk35000023_r0_take_0 | (blk35000027_r0_token_q & (!blk35000027_r0_c0_commit)));
    if (!scope_reset_n_q) blk35000028_r0_token_q <= 1'd0;
    else blk35000028_r0_token_q <= (blk35000023_r0_take_1 | (blk35000028_r0_token_q & (!blk35000028_r0_c0_commit)));
    if (!scope_reset_n_q) blk35000029_r0_token_q <= 1'd0;
    else blk35000029_r0_token_q <= (blk35000024_r0_take_0 | (blk35000029_r0_token_q & (!blk35000029_r0_c1_commit)));
    if (!scope_reset_n_q) blk35000030_r0_token_q <= 1'd0;
    else blk35000030_r0_token_q <= (blk35000026_r0_take_0 | (blk35000030_r0_token_q & (!blk35000030_r0_c0_commit)));
    if (!scope_reset_n_q) blk35000031_r0_token_q <= 1'd0;
    else blk35000031_r0_token_q <= (blk35000026_r0_take_1 | (blk35000031_r0_token_q & (!blk35000031_r0_c0_commit)));
    if (!scope_reset_n_q) blk35000032_r0_token_q <= 1'd0;
    else blk35000032_r0_token_q <= ((((((((blk35000019_r0_take_0 | blk35000021_r0_take_0) | blk35000024_r0_take_1) | blk35000027_r0_c0_commit) | blk35000028_r0_c0_commit) | blk35000029_r0_c1_commit) | blk35000030_r0_c0_commit) | blk35000031_r0_c0_commit) | (blk35000032_r0_token_q & (!(blk35000032_r0_take_0 | blk35000032_r0_take_1))));
    if (!scope_reset_n_q) blk35000033_r0_token_q <= 1'd0;
    else blk35000033_r0_token_q <= (blk35000032_r0_take_1 | (blk35000033_r0_token_q & (!(blk35000033_r0_take_0 | blk35000033_r0_take_1))));
    if (!scope_reset_n_q) blk35000035_r0_token_q <= 1'd0;
    else blk35000035_r0_token_q <= (blk35000033_r0_take_0 | (blk35000035_r0_token_q & (!(blk35000035_r0_take_0 | blk35000035_r0_take_1))));
    if (!scope_reset_n_q) blk35000036_r0_token_q <= 1'd0;
    else blk35000036_r0_token_q <= (blk35000035_r0_take_1 | (blk35000036_r0_token_q & (!(blk35000036_r0_take_0 | blk35000036_r0_take_1))));
    if (!scope_reset_n_q) blk35000037_r0_token_q <= 1'd0;
    else blk35000037_r0_token_q <= (blk35000036_r0_take_1 | (blk35000037_r0_token_q & (!(blk35000037_r0_take_0 | blk35000037_r0_take_1))));
    if (!scope_reset_n_q) blk35000038_r0_token_q <= 1'd0;
    else blk35000038_r0_token_q <= (blk35000037_r0_take_1 | (blk35000038_r0_token_q & (!(blk35000038_r0_take_0 | blk35000038_r0_take_1))));
    if (!scope_reset_n_q) blk35000039_r0_token_q <= 1'd0;
    else blk35000039_r0_token_q <= (blk35000038_r0_take_1 | (blk35000039_r0_token_q & (!blk35000039_r0_c7_active)));
    if (!scope_reset_n_q) blk35000040_r0_token_q <= 1'd0;
    else blk35000040_r0_token_q <= (blk35000038_r0_take_0 | (blk35000040_r0_token_q & (!blk35000040_r0_c7_active)));
    if (!scope_reset_n_q) blk35000041_r0_token_q <= 1'd0;
    else blk35000041_r0_token_q <= ((blk35000039_r0_c7_active | blk35000040_r0_c7_active) | (blk35000041_r0_token_q & (!blk35000041_r0_c2_active)));
    if (!scope_reset_n_q) blk35000042_r0_token_q <= 1'd0;
    else blk35000042_r0_token_q <= (((blk35000032_r0_take_0 | blk35000033_r0_take_1) | blk35000041_r0_c2_active) | (blk35000042_r0_token_q & (!(blk35000042_r0_take_0 | blk35000042_r0_take_1))));
    if (!scope_reset_n_q) blk35000043_r0_token_q <= 1'd0;
    else blk35000043_r0_token_q <= (blk35000042_r0_take_1 | (blk35000043_r0_token_q & (!(blk35000043_r0_take_0 | blk35000043_r0_take_1))));
    if (!scope_reset_n_q) blk35000044_r0_token_q <= 1'd0;
    else blk35000044_r0_token_q <= (blk35000043_r0_take_1 | (blk35000044_r0_token_q & (!(blk35000044_r0_take_0 | blk35000044_r0_take_1))));
    if (!scope_reset_n_q) blk35000045_r0_token_q <= 1'd0;
    else blk35000045_r0_token_q <= (((((((blk35000035_r0_take_0 | blk35000036_r0_take_0) | blk35000037_r0_take_0) | blk35000042_r0_take_0) | blk35000043_r0_take_0) | blk35000044_r0_take_1) | blk35000047_r0_live) | (blk35000045_r0_token_q & (!blk35000045_r0_live)));
    if (!scope_reset_n_q) blk35000047_r0_token_q <= 1'd0;
    else blk35000047_r0_token_q <= (blk35000044_r0_take_0 | (blk35000047_r0_token_q & (!blk35000047_r0_live)));
    if (!scope_reset_n_q) blk35000048_r0_token_q <= 1'd0;
    else blk35000048_r0_token_q <= (blk35000018_r0_take_1 | (blk35000048_r0_token_q & (!(blk35000048_r0_take_0 | blk35000048_r0_take_1))));
    if (!scope_reset_n_q) blk35000049_r0_token_q <= 1'd0;
    else blk35000049_r0_token_q <= (blk35000048_r0_take_1 | (blk35000049_r0_token_q & (!blk35000049_r0_c7_active)));
    if (!scope_reset_n_q) blk35000050_r0_token_q <= 1'd0;
    else blk35000050_r0_token_q <= (blk35000048_r0_take_0 | (blk35000050_r0_token_q & (!blk35000050_r0_c1_active)));
    if (!scope_reset_n_q) blk35000051_r0_token_q <= 1'd0;
    else blk35000051_r0_token_q <= (blk35000018_r0_take_0 | (blk35000051_r0_token_q & (!blk35000051_r0_live)));
    if (!scope_reset_n_q) blk35000052_r0_token_q <= 1'd0;
    else blk35000052_r0_token_q <= ((((blk35000017_r0_take_0 | blk35000049_r0_c7_active) | blk35000050_r0_c1_active) | blk35000051_r0_live) | (blk35000052_r0_token_q & (!(blk35000052_r0_take_0 | blk35000052_r0_take_1))));
    if (!scope_reset_n_q) stream_capture_b2_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b2_c1_p0_full_r0 <= ((stream_capture_b2_c1_p0_full_r0 | stream_capture_b2_c1_p0_take_r0) & (!blk35000002_r0_c1_active));
    if (!scope_reset_n_q) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!scope_reset_n_q) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake))) | blk35000002_r0_c0_active);
    if (!scope_reset_n_q) stream_capture_b19_c1_p1_full_r0 <= 1'd0;
    else stream_capture_b19_c1_p1_full_r0 <= ((stream_capture_b19_c1_p1_full_r0 | stream_capture_b19_c1_p1_take_r0) & (!blk35000019_r0_c1_active));
    if (!scope_reset_n_q) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!scope_reset_n_q) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((input_capture_p1_owner_q & (endpoint1_ready & (!endpoint1_handshake))) | blk35000019_r0_c0_active);
    if (!scope_reset_n_q) stream_capture_b15_c1_p2_full_r0 <= 1'd0;
    else stream_capture_b15_c1_p2_full_r0 <= ((stream_capture_b15_c1_p2_full_r0 | stream_capture_b15_c1_p2_take_r0) & (!blk35000015_r0_c1_active));
    if (!scope_reset_n_q) input_capture_p2_owner_q <= 1'd0;
    else input_capture_p2_owner_q <= input_capture_p2_next_owner;
    if (!scope_reset_n_q) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ((input_capture_p2_owner_q & (endpoint2_ready & (!endpoint2_handshake))) | blk35000015_r0_c0_active);
    if (!scope_reset_n_q) stream_capture_b16_c1_p3_full_r0 <= 1'd0;
    else stream_capture_b16_c1_p3_full_r0 <= ((stream_capture_b16_c1_p3_full_r0 | stream_capture_b16_c1_p3_take_r0) & (!blk35000016_r0_c1_active));
    if (!scope_reset_n_q) input_capture_p3_owner_q <= 1'd0;
    else input_capture_p3_owner_q <= input_capture_p3_next_owner;
    if (!scope_reset_n_q) endpoint3_ready_q <= 1'd0;
    else endpoint3_ready_q <= ((input_capture_p3_owner_q & (endpoint3_ready & (!endpoint3_handshake))) | blk35000016_r0_c0_active);
    if (!scope_reset_n_q) scalar_stage_r0 <= 3'd0;
    else scalar_stage_r0 <= (((((((((((((blk35000002_r0_reset | blk35000012_r0_reset) | blk35000015_r0_reset) | blk35000016_r0_reset) | blk35000019_r0_reset) | blk35000024_r0_reset) | blk35000029_r0_reset) | blk35000032_r0_reset) | blk35000039_r0_reset) | blk35000040_r0_reset) | blk35000041_r0_reset) | blk35000049_r0_reset) | blk35000050_r0_reset) ? 3'd0 : ((((((((((((((blk35000002_r0_live & (blk35000002_r0_live & (!blk35000002_r0_c1_active))) | (blk35000012_r0_live & (blk35000012_r0_live & (!blk35000012_r0_c3_active)))) | (blk35000015_r0_live & (blk35000015_r0_live & (!blk35000015_r0_c2_active)))) | (blk35000016_r0_live & (blk35000016_r0_live & (!blk35000016_r0_c2_active)))) | (blk35000019_r0_live & (blk35000019_r0_live & (!blk35000019_r0_c1_active)))) | (blk35000024_r0_live & (blk35000024_r0_step & (!blk35000024_r0_c1_active)))) | (blk35000029_r0_live & (blk35000029_r0_step & (!blk35000029_r0_c1_active)))) | (blk35000032_r0_live & (blk35000032_r0_live & (!blk35000032_r0_c1_active)))) | (blk35000039_r0_live & (blk35000039_r0_live & (!blk35000039_r0_c7_active)))) | (blk35000040_r0_live & (blk35000040_r0_live & (!blk35000040_r0_c7_active)))) | (blk35000041_r0_live & (blk35000041_r0_live & (!blk35000041_r0_c2_active)))) | (blk35000049_r0_live & (blk35000049_r0_live & (!blk35000049_r0_c7_active)))) | (blk35000050_r0_live & (blk35000050_r0_live & (!blk35000050_r0_c1_active)))) ? (scalar_stage_r0 + 3'd1) : scalar_stage_r0));
    if (!scope_reset_n_q) operator0_body_used_q <= 1'd0;
    else operator0_body_used_q <= ((operator0_body_used_q + operator0_start) - operator0_body_complete);
    if (!scope_reset_n_q) operator0_body_head_q <= 1'd0;
    else operator0_body_head_q <= (operator0_start ? (($unsigned(operator0_body_head_q) == $unsigned(1'd1)) ? 1'd0 : (operator0_body_head_q + 1'd1)) : operator0_body_head_q);
    if (!scope_reset_n_q) operator0_body_tail_q <= 1'd0;
    else operator0_body_tail_q <= (operator0_body_complete ? (($unsigned(operator0_body_tail_q) == $unsigned(1'd1)) ? 1'd0 : (operator0_body_tail_q + 1'd1)) : operator0_body_tail_q);
    if (!scope_reset_n_q) operator0_body_slot0_live_q <= 1'd0;
    else operator0_body_slot0_live_q <= ((operator0_body_slot0_start | operator0_body_slot0_live_q) & (!operator0_body_slot0_done));
    if (!scope_reset_n_q) operator0_body_slot0_age_q <= 2'd0;
    else operator0_body_slot0_age_q <= (operator0_body_slot0_start ? 2'd1 : ((operator0_body_slot0_live_q & ($unsigned(operator0_body_slot0_age_q) < $unsigned(2'd2))) ? (operator0_body_slot0_age_q + 2'd1) : operator0_body_slot0_age_q));
    if (!scope_reset_n_q) operator0_body_slot1_live_q <= 1'd0;
    else operator0_body_slot1_live_q <= ((operator0_body_slot1_start | operator0_body_slot1_live_q) & (!operator0_body_slot1_done));
    if (!scope_reset_n_q) operator0_body_slot1_age_q <= 2'd0;
    else operator0_body_slot1_age_q <= (operator0_body_slot1_start ? 2'd1 : ((operator0_body_slot1_live_q & ($unsigned(operator0_body_slot1_age_q) < $unsigned(2'd2))) ? (operator0_body_slot1_age_q + 2'd1) : operator0_body_slot1_age_q));
    if (!scope_reset_n_q) operator0_r0_complete_q <= 1'd0;
    else operator0_r0_complete_q <= (blk35000024_r0_take_0 ? (operator0_start & operator0_body_complete) : (operator0_body_complete | (operator0_r0_complete_q & (!operator0_start))));
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned((({{1{1'b0}}, (blk35000024_r0_c1_commit & direct_out_b35000024_c1_s2_use_e1_exclude_c1_s2)} + {{1{1'b0}}, blk35000027_r0_c0_commit}) + {{1{1'b0}}, blk35000030_r0_c0_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p5_one_writer");
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, blk35000028_r0_c0_commit} + {{1{1'b0}}, blk35000031_r0_c0_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p6_one_writer");
end
`endif
`endif
// Asynchronous local-memory load data

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk35000000_c0_s0_bank36_en = (blk35000000_r0_live && blk35000000_commit[0]);
wire [3:0] memory_commands_blk35000000_c0_s0_bank36_addr = (4'sd4 & 4'hf);
wire [0:0] memory_commands_blk35000000_c0_s1_bank36_en = (blk35000000_r0_live && blk35000000_commit[0]);
wire [3:0] memory_commands_blk35000000_c0_s1_bank36_addr = (5'sd9 & 4'hf);
wire [0:0] memory_commands_blk35000012_c0_s4_bank85_en = (blk35000012_r0_live && blk35000012_commit[0]);
wire [0:0] memory_commands_blk35000012_c1_s0_bank85_en = (blk35000012_r0_live && blk35000012_commit[1]);
wire [2:0] memory_commands_blk35000012_c1_s0_bank85_addr = lreg_b35000012_c0_s1_1;
wire [0:0] memory_commands_blk35000012_c2_s0_bank85_en = (blk35000012_r0_live && blk35000012_commit[2]);
wire [2:0] memory_commands_blk35000012_c2_s0_bank85_addr = lreg_b35000012_c0_s2_2;
wire [0:0] memory_commands_blk35000012_c3_s0_bank85_en = (blk35000012_r0_live && blk35000012_commit[3]);
wire [2:0] memory_commands_blk35000012_c3_s0_bank85_addr = lreg_b35000012_c0_s3_3;
wire [0:0] memory_commands_blk35000024_c0_s8_bank85_en = (blk35000024_r0_live && blk35000024_commit[0]);
wire [0:0] memory_commands_blk35000024_c1_s0_bank85_en = (blk35000024_r0_live && blk35000024_commit[1]);
wire [0:0] memory_commands_blk35000032_c0_s7_bank85_en = (blk35000032_r0_live && blk35000032_commit[0]);
wire [0:0] memory_commands_blk35000032_c1_s0_bank85_en = (blk35000032_r0_live && blk35000032_commit[1]);
wire [0:0] memory_commands_blk35000037_c0_s2_bank85_en = (blk35000037_r0_live && blk35000037_commit[0]);
wire [0:0] memory_commands_blk35000039_c0_s0_bank36_en = (blk35000039_r0_live && blk35000039_commit[0]);
wire [0:0] memory_commands_blk35000039_c0_s1_bank97_en = (blk35000039_r0_live && blk35000039_commit[0]);
wire [0:0] memory_commands_blk35000039_c0_s2_bank36_en = (blk35000039_r0_live && blk35000039_commit[0]);
wire [0:0] memory_commands_blk35000039_c0_s3_bank36_en = (blk35000039_r0_live && blk35000039_commit[0]);
wire [0:0] memory_commands_blk35000039_c0_s4_bank36_en = (blk35000039_r0_live && blk35000039_commit[0]);
wire [0:0] memory_commands_blk35000039_c0_s5_bank36_en = (blk35000039_r0_live && blk35000039_commit[0]);
wire [0:0] memory_commands_blk35000039_c1_s0_bank97_en = (blk35000039_r0_live && blk35000039_commit[1]);
wire [0:0] memory_commands_blk35000039_c2_s0_bank97_en = (blk35000039_r0_live && blk35000039_commit[2]);
wire [0:0] memory_commands_blk35000039_c3_s0_bank97_en = (blk35000039_r0_live && blk35000039_commit[3]);
wire [0:0] memory_commands_blk35000039_c4_s0_bank97_en = (blk35000039_r0_live && blk35000039_commit[4]);
wire [0:0] memory_commands_blk35000039_c5_s0_bank97_en = (blk35000039_r0_live && blk35000039_commit[5]);
wire [0:0] memory_commands_blk35000039_c6_s0_bank97_en = (blk35000039_r0_live && blk35000039_commit[6]);
wire [0:0] memory_commands_blk35000039_c7_s0_bank97_en = (blk35000039_r0_live && blk35000039_commit[7]);
wire [0:0] memory_commands_blk35000040_c0_s0_bank36_en = (blk35000040_r0_live && blk35000040_commit[0]);
wire [0:0] memory_commands_blk35000040_c0_s1_bank97_en = (blk35000040_r0_live && blk35000040_commit[0]);
wire [0:0] memory_commands_blk35000040_c0_s2_bank36_en = (blk35000040_r0_live && blk35000040_commit[0]);
wire [0:0] memory_commands_blk35000040_c0_s3_bank36_en = (blk35000040_r0_live && blk35000040_commit[0]);
wire [0:0] memory_commands_blk35000040_c0_s4_bank36_en = (blk35000040_r0_live && blk35000040_commit[0]);
wire [0:0] memory_commands_blk35000040_c0_s5_bank36_en = (blk35000040_r0_live && blk35000040_commit[0]);
wire [0:0] memory_commands_blk35000040_c1_s0_bank97_en = (blk35000040_r0_live && blk35000040_commit[1]);
wire [0:0] memory_commands_blk35000040_c2_s0_bank97_en = (blk35000040_r0_live && blk35000040_commit[2]);
wire [0:0] memory_commands_blk35000040_c3_s0_bank97_en = (blk35000040_r0_live && blk35000040_commit[3]);
wire [0:0] memory_commands_blk35000040_c4_s0_bank97_en = (blk35000040_r0_live && blk35000040_commit[4]);
wire [0:0] memory_commands_blk35000040_c5_s0_bank97_en = (blk35000040_r0_live && blk35000040_commit[5]);
wire [0:0] memory_commands_blk35000040_c6_s0_bank97_en = (blk35000040_r0_live && blk35000040_commit[6]);
wire [0:0] memory_commands_blk35000040_c7_s0_bank97_en = (blk35000040_r0_live && blk35000040_commit[7]);
wire [0:0] memory_commands_blk35000041_c0_s0_bank85_en = (blk35000041_r0_live && blk35000041_commit[0]);
wire [0:0] memory_commands_blk35000041_c1_s0_bank85_en = (blk35000041_r0_live && blk35000041_commit[1]);
wire [2:0] memory_commands_blk35000041_c1_s0_bank85_addr = lreg_b35000041_c0_s1_1;
wire [0:0] memory_commands_blk35000041_c2_s0_bank85_en = (blk35000041_r0_live && blk35000041_commit[2]);
wire [2:0] memory_commands_blk35000041_c2_s0_bank85_addr = lreg_b35000041_c0_s2_2;
wire [0:0] memory_commands_blk35000048_c0_s2_bank85_en = (blk35000048_r0_live && blk35000048_commit[0]);
wire [0:0] memory_commands_blk35000049_c0_s5_bank97_en = (blk35000049_r0_live && blk35000049_commit[0]);
wire [0:0] memory_commands_blk35000049_c0_s21_bank36_en = (blk35000049_r0_live && blk35000049_commit[0]);
wire [3:0] memory_commands_blk35000049_c0_s21_bank36_addr = (initial_r4164_read & 4'hf);
wire [0:0] memory_commands_blk35000049_c0_s25_bank36_en = (blk35000049_r0_live && blk35000049_commit[0]);
wire [3:0] memory_commands_blk35000049_c0_s25_bank36_addr = (direct_out_b35000049_c0_s23_use_e0_exclude_c0_s23 & 4'hf);
wire [0:0] memory_commands_blk35000049_c0_s29_bank36_en = (blk35000049_r0_live && blk35000049_commit[0]);
wire [3:0] memory_commands_blk35000049_c0_s29_bank36_addr = (direct_out_b35000049_c0_s27_use_e0_exclude_c0_s27 & 4'hf);
wire [0:0] memory_commands_blk35000049_c0_s32_bank36_en = (blk35000049_r0_live && blk35000049_commit[0]);
wire [0:0] memory_commands_blk35000049_c0_s34_bank36_en = (blk35000049_r0_live && blk35000049_commit[0]);
wire [0:0] memory_commands_blk35000049_c1_s0_bank97_en = (blk35000049_r0_live && blk35000049_commit[1]);
wire [3:0] memory_commands_blk35000049_c1_s0_bank97_addr = lreg_b35000049_c0_s7_7;
wire [0:0] memory_commands_blk35000049_c2_s0_bank97_en = (blk35000049_r0_live && blk35000049_commit[2]);
wire [3:0] memory_commands_blk35000049_c2_s0_bank97_addr = lreg_b35000049_c0_s9_9;
wire [0:0] memory_commands_blk35000049_c3_s0_bank97_en = (blk35000049_r0_live && blk35000049_commit[3]);
wire [3:0] memory_commands_blk35000049_c3_s0_bank97_addr = lreg_b35000049_c0_s11_11;
wire [0:0] memory_commands_blk35000049_c4_s0_bank97_en = (blk35000049_r0_live && blk35000049_commit[4]);
wire [3:0] memory_commands_blk35000049_c4_s0_bank97_addr = lreg_b35000049_c0_s13_13;
wire [0:0] memory_commands_blk35000049_c5_s0_bank97_en = (blk35000049_r0_live && blk35000049_commit[5]);
wire [3:0] memory_commands_blk35000049_c5_s0_bank97_addr = lreg_b35000049_c0_s15_15;
wire [0:0] memory_commands_blk35000049_c6_s0_bank97_en = (blk35000049_r0_live && blk35000049_commit[6]);
wire [3:0] memory_commands_blk35000049_c6_s0_bank97_addr = lreg_b35000049_c0_s17_17;
wire [0:0] memory_commands_blk35000049_c7_s0_bank97_en = (blk35000049_r0_live && blk35000049_commit[7]);
wire [3:0] memory_commands_blk35000049_c7_s0_bank97_addr = lreg_b35000049_c0_s19_19;
wire [0:0] memory_commands_blk35000050_c0_s1_bank85_en = (blk35000050_r0_live && blk35000050_commit[0]);
wire [0:0] memory_commands_blk35000051_c0_s16_bank36_en = (blk35000051_r0_live && blk35000051_commit[0]);
wire [2:0] memory_commands_bank85_p0_address_0_value = (blk35000012_r0_c0_active ? direct_out_b35000012_c0_s0_use_e0_exclude_c0_s0 : memory_commands_blk35000012_c1_s0_bank85_addr);
wire [0:0] memory_commands_bank85_p0_address_0_valid = (blk35000012_r0_c0_active | blk35000012_r0_c1_active);
wire [2:0] memory_commands_bank85_p0_address_1_value = (blk35000012_r0_c2_active ? memory_commands_blk35000012_c2_s0_bank85_addr : memory_commands_blk35000012_c3_s0_bank85_addr);
wire [0:0] memory_commands_bank85_p0_address_1_valid = (blk35000012_r0_c2_active | blk35000012_r0_c3_active);
wire [2:0] memory_commands_bank85_p0_address_2_value = (blk35000048_r0_live ? direct_out_b35000048_c0_s1_use_e0_exclude_c0_s1 : bank85_reset_p0_addr);
wire [2:0] memory_commands_bank85_p0_address_3_value = (memory_commands_bank85_p0_address_0_valid ? memory_commands_bank85_p0_address_0_value : memory_commands_bank85_p0_address_1_value);
wire [0:0] memory_commands_bank85_p0_address_3_valid = (memory_commands_bank85_p0_address_0_valid | memory_commands_bank85_p0_address_1_valid);
wire [2:0] memory_commands_bank85_p0_address_4_value = (memory_commands_bank85_p0_address_3_valid ? memory_commands_bank85_p0_address_3_value : memory_commands_bank85_p0_address_2_value);
wire [31:0] memory_commands_bank85_p0_data_0_value = (blk35000012_r0_c0_active ? arch_r4137 : arch_r4138);
wire [0:0] memory_commands_bank85_p0_data_0_valid = (blk35000012_r0_c0_active | blk35000012_r0_c1_active);
wire [31:0] memory_commands_bank85_p0_data_1_value = (blk35000012_r0_c2_active ? arch_r4139 : 32'd4294967295);
wire [0:0] memory_commands_bank85_p0_data_1_valid = (blk35000012_r0_c2_active | blk35000012_r0_c3_active);
wire [31:0] memory_commands_bank85_p0_data_2_value = (blk35000048_r0_live ? store_b48_c0_s2_payload_use_e0 : 32'd0);
wire [31:0] memory_commands_bank85_p0_data_3_value = (memory_commands_bank85_p0_data_0_valid ? memory_commands_bank85_p0_data_0_value : memory_commands_bank85_p0_data_1_value);
wire [0:0] memory_commands_bank85_p0_data_3_valid = (memory_commands_bank85_p0_data_0_valid | memory_commands_bank85_p0_data_1_valid);
wire [31:0] memory_commands_bank85_p0_data_4_value = (memory_commands_bank85_p0_data_3_valid ? memory_commands_bank85_p0_data_3_value : memory_commands_bank85_p0_data_2_value);
wire [0:0] memory_commands_bank85_p0_en = (((((memory_commands_blk35000012_c0_s4_bank85_en | memory_commands_blk35000012_c1_s0_bank85_en) | memory_commands_blk35000012_c2_s0_bank85_en) | memory_commands_blk35000012_c3_s0_bank85_en) | memory_commands_blk35000048_c0_s2_bank85_en) | bank85_reset_p0_en);
wire [2:0] memory_commands_bank85_p1_address_0_value = (blk35000024_r0_c0_active ? 3'd7 : 3'd3);
wire [0:0] memory_commands_bank85_p1_address_0_valid = (blk35000024_r0_c0_active | blk35000024_r0_c1_active);
wire [2:0] memory_commands_bank85_p1_address_1_value = (blk35000032_r0_c0_active ? 3'd3 : 3'd7);
wire [0:0] memory_commands_bank85_p1_address_1_valid = (blk35000032_r0_c0_active | blk35000032_r0_c1_active);
wire [2:0] memory_commands_bank85_p1_address_2_value = (blk35000037_r0_live ? direct_out_b35000037_c0_s1_use_e0_exclude_c0_s1 : arch_r4523);
wire [0:0] memory_commands_bank85_p1_address_2_valid = (blk35000037_r0_live | blk35000041_r0_c0_active);
wire [2:0] memory_commands_bank85_p1_address_3_value = (blk35000041_r0_c1_active ? memory_commands_blk35000041_c1_s0_bank85_addr : memory_commands_blk35000041_c2_s0_bank85_addr);
wire [0:0] memory_commands_bank85_p1_address_3_valid = (blk35000041_r0_c1_active | blk35000041_r0_c2_active);
wire [2:0] memory_commands_bank85_p1_address_4_value = (memory_commands_bank85_p1_address_0_valid ? memory_commands_bank85_p1_address_0_value : memory_commands_bank85_p1_address_1_value);
wire [0:0] memory_commands_bank85_p1_address_4_valid = (memory_commands_bank85_p1_address_0_valid | memory_commands_bank85_p1_address_1_valid);
wire [2:0] memory_commands_bank85_p1_address_5_value = (memory_commands_bank85_p1_address_2_valid ? memory_commands_bank85_p1_address_2_value : memory_commands_bank85_p1_address_3_value);
wire [0:0] memory_commands_bank85_p1_address_5_valid = (memory_commands_bank85_p1_address_2_valid | memory_commands_bank85_p1_address_3_valid);
wire [2:0] memory_commands_bank85_p1_address_6_value = (memory_commands_bank85_p1_address_4_valid ? memory_commands_bank85_p1_address_4_value : memory_commands_bank85_p1_address_5_value);
wire [0:0] memory_commands_bank85_p1_address_6_valid = (memory_commands_bank85_p1_address_4_valid | memory_commands_bank85_p1_address_5_valid);
wire [2:0] memory_commands_bank85_p1_address_7_value = (memory_commands_bank85_p1_address_6_valid ? memory_commands_bank85_p1_address_6_value : direct_out_b35000050_c0_s0_use_e0_exclude_c0_s0);
wire [0:0] memory_commands_bank85_p1_en = ((((((((memory_commands_blk35000024_c0_s8_bank85_en | memory_commands_blk35000024_c1_s0_bank85_en) | memory_commands_blk35000032_c0_s7_bank85_en) | memory_commands_blk35000032_c1_s0_bank85_en) | memory_commands_blk35000037_c0_s2_bank85_en) | memory_commands_blk35000041_c0_s0_bank85_en) | memory_commands_blk35000041_c1_s0_bank85_en) | memory_commands_blk35000041_c2_s0_bank85_en) | memory_commands_blk35000050_c0_s1_bank85_en);
wire [0:0] memory_commands_bank97_p0_address_enc0_0 = (|{blk35000049_r0_c1_active, blk35000049_r0_c3_active, blk35000049_r0_c5_active, blk35000049_r0_c7_active});
wire [0:0] memory_commands_bank97_p0_address_enc1_1 = (|{blk35000049_r0_c2_active, blk35000049_r0_c3_active, blk35000049_r0_c6_active, blk35000049_r0_c7_active});
wire [0:0] memory_commands_bank97_p0_address_enc2_2 = (|{blk35000049_r0_c4_active, blk35000049_r0_c5_active, blk35000049_r0_c6_active, blk35000049_r0_c7_active});
wire [3:0] memory_commands_bank97_p0_address_bm3 = (memory_commands_bank97_p0_address_enc0_0 ? memory_commands_blk35000049_c1_s0_bank97_addr : direct_out_b35000049_c0_s4_use_e0_exclude_c0_s4);
wire [3:0] memory_commands_bank97_p0_address_bm4 = (memory_commands_bank97_p0_address_enc0_0 ? memory_commands_blk35000049_c3_s0_bank97_addr : memory_commands_blk35000049_c2_s0_bank97_addr);
wire [3:0] memory_commands_bank97_p0_address_bm5 = (memory_commands_bank97_p0_address_enc0_0 ? memory_commands_blk35000049_c5_s0_bank97_addr : memory_commands_blk35000049_c4_s0_bank97_addr);
wire [3:0] memory_commands_bank97_p0_address_bm6 = (memory_commands_bank97_p0_address_enc0_0 ? memory_commands_blk35000049_c7_s0_bank97_addr : memory_commands_blk35000049_c6_s0_bank97_addr);
wire [3:0] memory_commands_bank97_p0_address_bm7 = (memory_commands_bank97_p0_address_enc1_1 ? memory_commands_bank97_p0_address_bm4 : memory_commands_bank97_p0_address_bm3);
wire [3:0] memory_commands_bank97_p0_address_bm8 = (memory_commands_bank97_p0_address_enc1_1 ? memory_commands_bank97_p0_address_bm6 : memory_commands_bank97_p0_address_bm5);
wire [3:0] memory_commands_bank97_p0_address_bm9 = (memory_commands_bank97_p0_address_enc2_2 ? memory_commands_bank97_p0_address_bm8 : memory_commands_bank97_p0_address_bm7);
wire [0:0] memory_commands_bank97_p0_data_enc0_0 = (|{blk35000049_r0_c1_active, blk35000049_r0_c3_active, blk35000049_r0_c5_active, blk35000049_r0_c7_active});
wire [0:0] memory_commands_bank97_p0_data_enc1_1 = (|{blk35000049_r0_c2_active, blk35000049_r0_c3_active, blk35000049_r0_c6_active, blk35000049_r0_c7_active});
wire [0:0] memory_commands_bank97_p0_data_enc2_2 = (|{blk35000049_r0_c4_active, blk35000049_r0_c5_active, blk35000049_r0_c6_active, blk35000049_r0_c7_active});
wire [31:0] memory_commands_bank97_p0_data_bm3 = (memory_commands_bank97_p0_data_enc0_0 ? store_b49_c1_s0_payload_use_e1 : store_b49_c0_s5_payload_use_e0);
wire [31:0] memory_commands_bank97_p0_data_bm4 = (memory_commands_bank97_p0_data_enc0_0 ? store_b49_c3_s0_payload_use_e3 : store_b49_c2_s0_payload_use_e2);
wire [31:0] memory_commands_bank97_p0_data_bm5 = (memory_commands_bank97_p0_data_enc0_0 ? store_b49_c5_s0_payload_use_e5 : store_b49_c4_s0_payload_use_e4);
wire [31:0] memory_commands_bank97_p0_data_bm6 = (memory_commands_bank97_p0_data_enc0_0 ? store_b49_c7_s0_payload_use_e7 : store_b49_c6_s0_payload_use_e6);
wire [31:0] memory_commands_bank97_p0_data_bm7 = (memory_commands_bank97_p0_data_enc1_1 ? memory_commands_bank97_p0_data_bm4 : memory_commands_bank97_p0_data_bm3);
wire [31:0] memory_commands_bank97_p0_data_bm8 = (memory_commands_bank97_p0_data_enc1_1 ? memory_commands_bank97_p0_data_bm6 : memory_commands_bank97_p0_data_bm5);
wire [31:0] memory_commands_bank97_p0_data_bm9 = (memory_commands_bank97_p0_data_enc2_2 ? memory_commands_bank97_p0_data_bm8 : memory_commands_bank97_p0_data_bm7);
wire [0:0] memory_commands_bank97_p0_en = (((((((memory_commands_blk35000049_c0_s5_bank97_en | memory_commands_blk35000049_c1_s0_bank97_en) | memory_commands_blk35000049_c2_s0_bank97_en) | memory_commands_blk35000049_c3_s0_bank97_en) | memory_commands_blk35000049_c4_s0_bank97_en) | memory_commands_blk35000049_c5_s0_bank97_en) | memory_commands_blk35000049_c6_s0_bank97_en) | memory_commands_blk35000049_c7_s0_bank97_en);
wire [0:0] memory_commands_bank97_p1_address_enc0_0 = (|{blk35000039_r0_c1_active, blk35000039_r0_c3_active, blk35000039_r0_c5_active, blk35000039_r0_c7_active, blk35000040_r0_c1_active, blk35000040_r0_c3_active});
wire [0:0] memory_commands_bank97_p1_address_enc0_1 = (|{blk35000040_r0_c5_active, blk35000040_r0_c7_active});
wire [0:0] memory_commands_bank97_p1_address_enc0_2 = (|{memory_commands_bank97_p1_address_enc0_0, memory_commands_bank97_p1_address_enc0_1});
wire [0:0] memory_commands_bank97_p1_address_enc1_3 = (|{blk35000039_r0_c2_active, blk35000039_r0_c3_active, blk35000039_r0_c6_active, blk35000039_r0_c7_active, blk35000040_r0_c2_active, blk35000040_r0_c3_active});
wire [0:0] memory_commands_bank97_p1_address_enc1_4 = (|{blk35000040_r0_c6_active, blk35000040_r0_c7_active});
wire [0:0] memory_commands_bank97_p1_address_enc1_5 = (|{memory_commands_bank97_p1_address_enc1_3, memory_commands_bank97_p1_address_enc1_4});
wire [0:0] memory_commands_bank97_p1_address_enc2_6 = (|{blk35000039_r0_c4_active, blk35000039_r0_c5_active, blk35000039_r0_c6_active, blk35000039_r0_c7_active, blk35000040_r0_c4_active, blk35000040_r0_c5_active});
wire [0:0] memory_commands_bank97_p1_address_enc2_8 = (|{memory_commands_bank97_p1_address_enc2_6, memory_commands_bank97_p1_address_enc1_4});
wire [0:0] memory_commands_bank97_p1_address_enc3_9 = (|{blk35000040_r0_c0_active, blk35000040_r0_c1_active, blk35000040_r0_c2_active, blk35000040_r0_c3_active, blk35000040_r0_c4_active, blk35000040_r0_c5_active});
wire [0:0] memory_commands_bank97_p1_address_enc3_11 = (|{memory_commands_bank97_p1_address_enc3_9, memory_commands_bank97_p1_address_enc1_4});
wire [3:0] memory_commands_bank97_p1_address_bm12 = (memory_commands_bank97_p1_address_enc0_2 ? 4'd14 : 4'd15);
wire [3:0] memory_commands_bank97_p1_address_bm13 = (memory_commands_bank97_p1_address_enc0_2 ? 4'd12 : 4'd13);
wire [3:0] memory_commands_bank97_p1_address_bm14 = (memory_commands_bank97_p1_address_enc0_2 ? 4'd10 : 4'd11);
wire [3:0] memory_commands_bank97_p1_address_bm15 = (memory_commands_bank97_p1_address_enc0_2 ? 4'd8 : 4'd9);
wire [3:0] memory_commands_bank97_p1_address_bm16 = (memory_commands_bank97_p1_address_enc0_2 ? 4'd6 : 4'd7);
wire [3:0] memory_commands_bank97_p1_address_bm17 = (memory_commands_bank97_p1_address_enc0_2 ? 4'd4 : 4'd5);
wire [3:0] memory_commands_bank97_p1_address_bm18 = (memory_commands_bank97_p1_address_enc0_2 ? 4'd2 : 4'd3);
wire [3:0] memory_commands_bank97_p1_address_bm19 = (memory_commands_bank97_p1_address_enc0_2 ? 4'd0 : 4'd1);
wire [3:0] memory_commands_bank97_p1_address_bm20 = (memory_commands_bank97_p1_address_enc1_5 ? memory_commands_bank97_p1_address_bm13 : memory_commands_bank97_p1_address_bm12);
wire [3:0] memory_commands_bank97_p1_address_bm21 = (memory_commands_bank97_p1_address_enc1_5 ? memory_commands_bank97_p1_address_bm15 : memory_commands_bank97_p1_address_bm14);
wire [3:0] memory_commands_bank97_p1_address_bm22 = (memory_commands_bank97_p1_address_enc1_5 ? memory_commands_bank97_p1_address_bm17 : memory_commands_bank97_p1_address_bm16);
wire [3:0] memory_commands_bank97_p1_address_bm23 = (memory_commands_bank97_p1_address_enc1_5 ? memory_commands_bank97_p1_address_bm19 : memory_commands_bank97_p1_address_bm18);
wire [3:0] memory_commands_bank97_p1_address_bm24 = (memory_commands_bank97_p1_address_enc2_8 ? memory_commands_bank97_p1_address_bm21 : memory_commands_bank97_p1_address_bm20);
wire [3:0] memory_commands_bank97_p1_address_bm25 = (memory_commands_bank97_p1_address_enc2_8 ? memory_commands_bank97_p1_address_bm23 : memory_commands_bank97_p1_address_bm22);
wire [3:0] memory_commands_bank97_p1_address_bm26 = (memory_commands_bank97_p1_address_enc3_11 ? memory_commands_bank97_p1_address_bm25 : memory_commands_bank97_p1_address_bm24);
wire [0:0] memory_commands_bank97_p1_en = (((((((((((((((memory_commands_blk35000039_c0_s1_bank97_en | memory_commands_blk35000039_c1_s0_bank97_en) | memory_commands_blk35000039_c2_s0_bank97_en) | memory_commands_blk35000039_c3_s0_bank97_en) | memory_commands_blk35000039_c4_s0_bank97_en) | memory_commands_blk35000039_c5_s0_bank97_en) | memory_commands_blk35000039_c6_s0_bank97_en) | memory_commands_blk35000039_c7_s0_bank97_en) | memory_commands_blk35000040_c0_s1_bank97_en) | memory_commands_blk35000040_c1_s0_bank97_en) | memory_commands_blk35000040_c2_s0_bank97_en) | memory_commands_blk35000040_c3_s0_bank97_en) | memory_commands_blk35000040_c4_s0_bank97_en) | memory_commands_blk35000040_c5_s0_bank97_en) | memory_commands_blk35000040_c6_s0_bank97_en) | memory_commands_blk35000040_c7_s0_bank97_en);
assign bank_36_p0_en = memory_commands_blk35000000_c0_s0_bank36_en;
assign bank_36_p0_we = memory_commands_blk35000000_c0_s0_bank36_en;
assign bank_36_p0_addr = memory_commands_blk35000000_c0_s0_bank36_addr;
assign bank_36_p1_en = memory_commands_blk35000000_c0_s1_bank36_en;
assign bank_36_p1_we = memory_commands_blk35000000_c0_s1_bank36_en;
assign bank_36_p1_addr = memory_commands_blk35000000_c0_s1_bank36_addr;
assign bank_36_p2_en = memory_commands_blk35000039_c0_s0_bank36_en;
assign bank_36_p3_en = memory_commands_blk35000039_c0_s2_bank36_en;
assign bank_36_p4_en = memory_commands_blk35000039_c0_s3_bank36_en;
assign bank_36_p5_en = memory_commands_blk35000039_c0_s4_bank36_en;
assign bank_36_p6_en = memory_commands_blk35000039_c0_s5_bank36_en;
assign bank_36_p7_en = memory_commands_blk35000040_c0_s0_bank36_en;
assign bank_36_p8_en = memory_commands_blk35000040_c0_s2_bank36_en;
assign bank_36_p9_en = memory_commands_blk35000040_c0_s3_bank36_en;
assign bank_36_p10_en = memory_commands_blk35000040_c0_s4_bank36_en;
assign bank_36_p11_en = memory_commands_blk35000040_c0_s5_bank36_en;
assign bank_36_p12_en = memory_commands_blk35000049_c0_s21_bank36_en;
assign bank_36_p12_we = memory_commands_blk35000049_c0_s21_bank36_en;
assign bank_36_p12_addr = memory_commands_blk35000049_c0_s21_bank36_addr;
assign bank_36_p13_en = memory_commands_blk35000049_c0_s25_bank36_en;
assign bank_36_p13_we = memory_commands_blk35000049_c0_s25_bank36_en;
assign bank_36_p13_addr = memory_commands_blk35000049_c0_s25_bank36_addr;
assign bank_36_p14_en = memory_commands_blk35000049_c0_s29_bank36_en;
assign bank_36_p14_we = memory_commands_blk35000049_c0_s29_bank36_en;
assign bank_36_p14_addr = memory_commands_blk35000049_c0_s29_bank36_addr;
assign bank_36_p15_en = memory_commands_blk35000049_c0_s32_bank36_en;
assign bank_36_p15_we = memory_commands_blk35000049_c0_s32_bank36_en;
assign bank_36_p16_en = memory_commands_blk35000049_c0_s34_bank36_en;
assign bank_36_p16_we = memory_commands_blk35000049_c0_s34_bank36_en;
assign bank_36_p17_en = memory_commands_blk35000051_c0_s16_bank36_en;
assign bank_36_p17_we = memory_commands_blk35000051_c0_s16_bank36_en;
assign bank_85_p0_en = memory_commands_bank85_p0_en;
assign bank_85_p0_addr = memory_commands_bank85_p0_address_4_value;
assign bank_85_p0_wdata = memory_commands_bank85_p0_data_4_value;
assign bank_85_p1_en = memory_commands_bank85_p1_en;
assign bank_85_p1_addr = memory_commands_bank85_p1_address_7_value;
assign bank_97_p0_en = memory_commands_bank97_p0_en;
assign bank_97_p0_addr = memory_commands_bank97_p0_address_bm9;
assign bank_97_p0_wdata = memory_commands_bank97_p0_data_bm9;
assign bank_97_p1_en = memory_commands_bank97_p1_en;
assign bank_97_p1_addr = memory_commands_bank97_p1_address_bm26;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && (((((((bank85_reset_p0_en) && (((bank85_reset_p0_addr) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((32'd0) !== bank_85_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk35000012_c0_s4_bank85_en) && (((direct_out_b35000012_c0_s0_use_e0_exclude_c0_s0) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((arch_r4137) !== bank_85_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk35000012_c1_s0_bank85_en) && (((memory_commands_blk35000012_c1_s0_bank85_addr) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((arch_r4138) !== bank_85_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk35000012_c2_s0_bank85_en) && (((memory_commands_blk35000012_c2_s0_bank85_addr) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((arch_r4139) !== bank_85_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((memory_commands_blk35000012_c3_s0_bank85_en) && (((memory_commands_blk35000012_c3_s0_bank85_addr) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((32'd4294967295) !== bank_85_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk35000048_c0_s2_bank85_en) && (((direct_out_b35000048_c0_s1_use_e0_exclude_c0_s1) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((store_b48_c0_s2_payload_use_e0) !== bank_85_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 85 port 0 received conflicting scheduled commands");
    if (rst_n && ((((((((((blk35000024_r0_live) && (blk35000024_commit[0])) && ((((3'd7) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000024_r0_live) && (blk35000024_commit[1])) && ((((2'd3) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk35000032_r0_live) && (blk35000032_commit[0])) && ((((2'd3) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000032_r0_live) && (blk35000032_commit[1])) && ((((3'd7) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk35000037_r0_live) && (blk35000037_commit[0])) && ((((direct_out_b35000037_c0_s1_use_e0_exclude_c0_s1) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000041_r0_live) && (blk35000041_commit[0])) && ((((arch_r4523) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk35000041_r0_live) && (blk35000041_commit[1])) && ((((lreg_b35000041_c0_s1_1) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000041_r0_live) && (blk35000041_commit[2])) && ((((lreg_b35000041_c0_s2_2) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((blk35000050_r0_live) && (blk35000050_commit[0])) && ((((direct_out_b35000050_c0_s0_use_e0_exclude_c0_s0) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0)))))))
        $fatal(1, "local-memory bank 85 port 1 received conflicting scheduled commands");
    if (rst_n && (((((((memory_commands_blk35000049_c0_s5_bank97_en) && (((direct_out_b35000049_c0_s4_use_e0_exclude_c0_s4) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b49_c0_s5_payload_use_e0) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk35000049_c1_s0_bank97_en) && (((memory_commands_blk35000049_c1_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b49_c1_s0_payload_use_e1) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk35000049_c2_s0_bank97_en) && (((memory_commands_blk35000049_c2_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b49_c2_s0_payload_use_e2) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk35000049_c3_s0_bank97_en) && (((memory_commands_blk35000049_c3_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b49_c3_s0_payload_use_e3) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk35000049_c4_s0_bank97_en) && (((memory_commands_blk35000049_c4_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b49_c4_s0_payload_use_e4) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk35000049_c5_s0_bank97_en) && (((memory_commands_blk35000049_c5_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b49_c5_s0_payload_use_e5) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk35000049_c6_s0_bank97_en) && (((memory_commands_blk35000049_c6_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b49_c6_s0_payload_use_e6) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk35000049_c7_s0_bank97_en) && (((memory_commands_blk35000049_c7_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b49_c7_s0_payload_use_e7) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1)))))))))))
        $fatal(1, "local-memory bank 97 port 0 received conflicting scheduled commands");
    if (rst_n && ((((((((((blk35000039_r0_live) && (blk35000039_commit[0])) && ((((4'd15) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000039_r0_live) && (blk35000039_commit[1])) && ((((4'd14) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk35000039_r0_live) && (blk35000039_commit[2])) && ((((4'd13) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000039_r0_live) && (blk35000039_commit[3])) && ((((4'd12) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk35000039_r0_live) && (blk35000039_commit[4])) && ((((4'd11) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000039_r0_live) && (blk35000039_commit[5])) && ((((4'd10) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk35000039_r0_live) && (blk35000039_commit[6])) && ((((4'd9) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000039_r0_live) && (blk35000039_commit[7])) && ((((4'd8) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((((((((blk35000040_r0_live) && (blk35000040_commit[0])) && ((((3'd7) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000040_r0_live) && (blk35000040_commit[1])) && ((((3'd6) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk35000040_r0_live) && (blk35000040_commit[2])) && ((((3'd5) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000040_r0_live) && (blk35000040_commit[3])) && ((((3'd4) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk35000040_r0_live) && (blk35000040_commit[4])) && ((((2'd3) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000040_r0_live) && (blk35000040_commit[5])) && ((((2'd2) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk35000040_r0_live) && (blk35000040_commit[6])) && ((((1'd1) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35000040_r0_live) && (blk35000040_commit[7])) && ((((1'd0) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0)))))))))))))
        $fatal(1, "local-memory bank 97 port 1 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk35000002_commit[1])) begin
    if (siderix_stream_headers == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_headers, $unsigned(stream_capture_b2_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_headers, $unsigned(stream_capture_b2_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk35000007_commit[0])) begin
    if (siderix_stream_fences == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_fences, $unsigned(stream_pin_endpoint7_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_fences, $unsigned(stream_pin_endpoint7_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk35000011_commit[0])) begin
    if (siderix_stream_assignment == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_assignment, $unsigned(stream_capture_b11_c0_p4_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_assignment, $unsigned(stream_capture_b11_c0_p4_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk35000015_commit[1])) begin
    if (siderix_stream_status0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status0, $unsigned(stream_capture_b15_c1_p2_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status0, $unsigned(stream_capture_b15_c1_p2_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk35000016_commit[1])) begin
    if (siderix_stream_status1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status1, $unsigned(stream_capture_b16_c1_p3_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status1, $unsigned(stream_capture_b16_c1_p3_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk35000019_commit[1])) begin
    if (siderix_stream_requests == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_requests, $unsigned(stream_capture_b19_c1_p1_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_requests, $unsigned(stream_capture_b19_c1_p1_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk35000042_commit[0])) begin
    if (siderix_stream_notices == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_notices, $unsigned(stream_capture_b42_c0_p8_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_notices, $unsigned(stream_capture_b42_c0_p8_offer_credit), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk35000000_r0_live && blk35000000_commit[0]);
wire arch_r4097_c0_we = (((((((blk35000035_r0_live && blk35000035_r0_take_0) || (blk35000042_r0_live && blk35000042_r0_take_0)) || (blk35000043_r0_live && blk35000043_r0_take_0)) || blk35000047_r0_live) || (blk35000036_r0_live && blk35000036_r0_take_0)) || (blk35000037_r0_live && blk35000037_r0_take_0)) || (blk35000044_r0_live && blk35000044_r0_take_1));
reg arch_wd_r4097_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000035_r0_live && (blk35000035_r0_take_0)) || (blk35000042_r0_live && (blk35000042_r0_take_0)) || (blk35000043_r0_live && (blk35000043_r0_take_0)) || (blk35000047_r0_live && (blk35000047_r0_live))): arch_wd_r4097_c0 = (arch_r4207);
        ((blk35000036_r0_live && (blk35000036_r0_take_0))): arch_wd_r4097_c0 = (1'd0);
        ((blk35000037_r0_live && (blk35000037_r0_take_0))): arch_wd_r4097_c0 = (1'd0);
        ((blk35000044_r0_live && (blk35000044_r0_take_1))): arch_wd_r4097_c0 = (1'd1);
        default: arch_wd_r4097_c0 = 'bx;
    endcase
end
wire arch_r4098_c0_we = (((((blk35000008_r0_live && blk35000008_r0_c0_commit) || (blk35000021_r0_live && blk35000021_r0_take_0)) || (blk35000024_r0_live && blk35000024_commit[0])) || (blk35000029_r0_live && blk35000029_r0_c1_commit)) || blk35000047_r0_live);
reg [1:0] arch_wd_r4098_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000008_r0_live && (blk35000008_r0_c0_commit))): arch_wd_r4098_c0 = (2'd1);
        ((blk35000021_r0_live && (blk35000021_r0_take_0))): arch_wd_r4098_c0 = (2'd0);
        ((blk35000024_r0_live && (blk35000024_commit[0]))): arch_wd_r4098_c0 = (2'd2);
        ((blk35000029_r0_live && (blk35000029_r0_c1_commit))): arch_wd_r4098_c0 = (2'd2);
        ((blk35000047_r0_live && (blk35000047_r0_live))): arch_wd_r4098_c0 = (2'd3);
        default: arch_wd_r4098_c0 = 'bx;
    endcase
end
wire arch_r4099_c0_we = ((blk35000012_r0_live && blk35000012_commit[0]) || blk35000045_r0_live);
reg [1:0] arch_wd_r4099_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000012_r0_live && (blk35000012_commit[0]))): arch_wd_r4099_c0 = (direct_out_b35000012_c0_s5_use_e0_exclude_c0_s5);
        ((blk35000045_r0_live && (blk35000045_r0_live))): arch_wd_r4099_c0 = (arch_r4272);
        default: arch_wd_r4099_c0 = 'bx;
    endcase
end
wire arch_r4104_c0_we = (blk35000004_r0_live || blk35000045_r0_live);
reg arch_wd_r4104_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000004_r0_live && (blk35000004_r0_live))): arch_wd_r4104_c0 = (direct_out_b35000004_c0_s0_use_e0_exclude_c0_s0);
        ((blk35000045_r0_live && (blk35000045_r0_live))): arch_wd_r4104_c0 = (arch_r4149);
        default: arch_wd_r4104_c0 = 'bx;
    endcase
end
wire arch_r4110_c0_we = ((blk35000027_r0_live && blk35000027_r0_c0_commit) || (blk35000028_r0_live && blk35000028_r0_c0_commit));
reg arch_wd_r4110_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000027_r0_live && (blk35000027_r0_c0_commit))): arch_wd_r4110_c0 = (1'd0);
        ((blk35000028_r0_live && (blk35000028_r0_c0_commit))): arch_wd_r4110_c0 = (1'd1);
        default: arch_wd_r4110_c0 = 'bx;
    endcase
end
wire arch_r4111_c0_we = (((((blk35000009_r0_live && blk35000009_r0_take_0) || (blk35000010_r0_live && blk35000010_r0_take_0)) || (blk35000011_r0_live && blk35000011_r0_take_0)) || (blk35000012_r0_live && blk35000012_r0_c3_active)) || blk35000045_r0_live);
reg arch_wd_r4111_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000009_r0_live && (blk35000009_r0_take_0))): arch_wd_r4111_c0 = (1'd1);
        ((blk35000010_r0_live && (blk35000010_r0_take_0))): arch_wd_r4111_c0 = (1'd0);
        ((blk35000011_r0_live && (blk35000011_r0_take_0))): arch_wd_r4111_c0 = (1'd0);
        ((blk35000012_r0_live && (blk35000012_r0_c3_active))): arch_wd_r4111_c0 = (1'd1);
        ((blk35000045_r0_live && (blk35000045_r0_live))): arch_wd_r4111_c0 = (arch_r4278);
        default: arch_wd_r4111_c0 = 'bx;
    endcase
end
wire arch_r4112_c0_we = (blk35000012_r0_live && blk35000012_r0_c3_active);
wire arch_wd_r4112_c0 = arch_r4144;
wire [31:0] arch_wd_r4113_c0 = arch_r4301;
wire [31:0] arch_wd_r4114_c0 = arch_r4300;
wire [31:0] arch_wd_r4115_c0 = arch_r4299;
wire [31:0] arch_wd_r4116_c0 = arch_r4117;
wire arch_r4144_c0_we = (blk35000010_r0_live && blk35000010_commit[0]);
wire arch_r4145_c0_we = (blk35000010_r0_live && blk35000010_commit[0]);
wire arch_r4149_c0_we = ((((((blk35000005_r0_live && blk35000005_r0_take_0) || (blk35000007_r0_live && blk35000007_r0_take_0)) || (blk35000008_r0_live && blk35000008_r0_c0_commit)) || (blk35000009_r0_live && blk35000009_r0_take_0)) || ((blk35000010_r0_live && blk35000010_r0_take_0) || (blk35000011_r0_live && blk35000011_r0_take_0))) || (blk35000012_r0_live && blk35000012_commit[0]));
reg arch_wd_r4149_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000005_r0_live && (blk35000005_r0_take_0))): arch_wd_r4149_c0 = (1'd0);
        ((blk35000007_r0_live && (blk35000007_r0_take_0))): arch_wd_r4149_c0 = (1'd1);
        ((blk35000008_r0_live && (blk35000008_r0_c0_commit))): arch_wd_r4149_c0 = (1'd0);
        ((blk35000009_r0_live && (blk35000009_r0_take_0))): arch_wd_r4149_c0 = (1'd1);
        ((blk35000010_r0_live && (blk35000010_r0_take_0)) || (blk35000011_r0_live && (blk35000011_r0_take_0))): arch_wd_r4149_c0 = (1'd1);
        ((blk35000012_r0_live && (blk35000012_commit[0]))): arch_wd_r4149_c0 = (1'd0);
        default: arch_wd_r4149_c0 = 'bx;
    endcase
end
wire arch_r4152_c0_we = ((((((((blk35000017_r0_live && blk35000017_r0_take_0) || (blk35000049_r0_live && blk35000049_r0_c7_active)) || (blk35000050_r0_live && blk35000050_r0_c1_active)) || (blk35000024_r0_live && blk35000024_commit[0])) || (blk35000027_r0_live && blk35000027_r0_c0_commit)) || (blk35000028_r0_live && blk35000028_r0_c0_commit)) || (blk35000029_r0_live && blk35000029_r0_c1_commit)) || blk35000051_r0_live);
reg arch_wd_r4152_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000017_r0_live && (blk35000017_r0_take_0)) || (blk35000049_r0_live && (blk35000049_r0_c7_active)) || (blk35000050_r0_live && (blk35000050_r0_c1_active))): arch_wd_r4152_c0 = (initial_r4152_read);
        ((blk35000024_r0_live && (blk35000024_commit[0]))): arch_wd_r4152_c0 = (1'd0);
        ((blk35000027_r0_live && (blk35000027_r0_c0_commit))): arch_wd_r4152_c0 = (1'd1);
        ((blk35000028_r0_live && (blk35000028_r0_c0_commit))): arch_wd_r4152_c0 = (1'd1);
        ((blk35000029_r0_live && (blk35000029_r0_c1_commit))): arch_wd_r4152_c0 = (1'd0);
        ((blk35000051_r0_live && (blk35000051_r0_live))): arch_wd_r4152_c0 = (direct_out_b35000051_c0_s17_use_e0_exclude_c0_s17);
        default: arch_wd_r4152_c0 = 'bx;
    endcase
end
wire arch_r4153_c0_we = ((((blk35000017_r0_live && blk35000017_r0_take_0) || (blk35000049_r0_live && blk35000049_r0_c7_active)) || (blk35000050_r0_live && blk35000050_r0_c1_active)) || blk35000051_r0_live);
reg [1:0] arch_wd_r4153_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000017_r0_live && (blk35000017_r0_take_0)) || (blk35000049_r0_live && (blk35000049_r0_c7_active)) || (blk35000050_r0_live && (blk35000050_r0_c1_active))): arch_wd_r4153_c0 = (initial_r4153_read);
        ((blk35000051_r0_live && (blk35000051_r0_live))): arch_wd_r4153_c0 = (direct_out_b35000051_c0_s15_use_e0_exclude_c0_s15);
        default: arch_wd_r4153_c0 = 'bx;
    endcase
end
wire arch_r4154_c0_we = ((((blk35000017_r0_live && blk35000017_r0_take_0) || (blk35000049_r0_live && blk35000049_r0_c7_active)) || (blk35000050_r0_live && blk35000050_r0_c1_active)) || blk35000051_r0_live);
reg arch_wd_r4154_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000017_r0_live && (blk35000017_r0_take_0)) || (blk35000049_r0_live && (blk35000049_r0_c7_active)) || (blk35000050_r0_live && (blk35000050_r0_c1_active))): arch_wd_r4154_c0 = (initial_r4154_read);
        ((blk35000051_r0_live && (blk35000051_r0_live))): arch_wd_r4154_c0 = (direct_out_b35000051_c0_s18_use_e0_exclude_c0_s18);
        default: arch_wd_r4154_c0 = 'bx;
    endcase
end
wire arch_r4155_c0_we = ((((blk35000017_r0_live && blk35000017_r0_take_0) || (blk35000049_r0_live && blk35000049_r0_c7_active)) || blk35000051_r0_live) || (blk35000050_r0_live && blk35000050_r0_c1_active));
reg arch_wd_r4155_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000017_r0_live && (blk35000017_r0_take_0)) || (blk35000049_r0_live && (blk35000049_r0_c7_active)) || (blk35000051_r0_live && (blk35000051_r0_live))): arch_wd_r4155_c0 = (initial_r4155_read);
        ((blk35000050_r0_live && (blk35000050_r0_c1_active))): arch_wd_r4155_c0 = (arch_r4151);
        default: arch_wd_r4155_c0 = 'bx;
    endcase
end
wire arch_r4156_c0_we = ((((blk35000017_r0_live && blk35000017_r0_take_0) || (blk35000049_r0_live && blk35000049_r0_c7_active)) || blk35000051_r0_live) || (blk35000050_r0_live && blk35000050_r0_c1_active));
reg [7:0] arch_wd_r4156_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000017_r0_live && (blk35000017_r0_take_0)) || (blk35000049_r0_live && (blk35000049_r0_c7_active)) || (blk35000051_r0_live && (blk35000051_r0_live))): arch_wd_r4156_c0 = (initial_r4156_read);
        ((blk35000050_r0_live && (blk35000050_r0_c1_active))): arch_wd_r4156_c0 = (direct_out_b35000050_c1_s0_use_e1_exclude_c1_s0);
        default: arch_wd_r4156_c0 = 'bx;
    endcase
end
wire arch_r4157_c0_we = (((((blk35000017_r0_live && blk35000017_r0_take_0) || (blk35000049_r0_live && blk35000049_r0_c7_active)) || (blk35000043_r0_live && blk35000043_r0_take_0)) || (blk35000050_r0_live && blk35000050_r0_c1_active)) || blk35000051_r0_live);
reg [1:0] arch_wd_r4157_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000017_r0_live && (blk35000017_r0_take_0)) || (blk35000049_r0_live && (blk35000049_r0_c7_active))): arch_wd_r4157_c0 = (initial_r4157_read);
        ((blk35000043_r0_live && (blk35000043_r0_take_0))): arch_wd_r4157_c0 = (2'd1);
        ((blk35000050_r0_live && (blk35000050_r0_c1_active))): arch_wd_r4157_c0 = ({{1{1'b0}}, arch_r4404});
        ((blk35000051_r0_live && (blk35000051_r0_live))): arch_wd_r4157_c0 = (direct_out_b35000051_c0_s20_use_e0_exclude_c0_s20);
        default: arch_wd_r4157_c0 = 'bx;
    endcase
end
wire arch_r4158_c0_we = ((((((blk35000017_r0_live && blk35000017_r0_take_0) || (blk35000049_r0_live && blk35000049_r0_c7_active)) || (blk35000050_r0_live && blk35000050_r0_c1_active)) || (blk35000027_r0_live && blk35000027_r0_c0_commit)) || (blk35000028_r0_live && blk35000028_r0_c0_commit)) || blk35000051_r0_live);
reg arch_wd_r4158_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000017_r0_live && (blk35000017_r0_take_0)) || (blk35000049_r0_live && (blk35000049_r0_c7_active)) || (blk35000050_r0_live && (blk35000050_r0_c1_active))): arch_wd_r4158_c0 = (initial_r4158_read);
        ((blk35000027_r0_live && (blk35000027_r0_c0_commit))): arch_wd_r4158_c0 = (1'd1);
        ((blk35000028_r0_live && (blk35000028_r0_c0_commit))): arch_wd_r4158_c0 = (1'd1);
        ((blk35000051_r0_live && (blk35000051_r0_live))): arch_wd_r4158_c0 = (direct_out_b35000051_c0_s19_use_e0_exclude_c0_s19);
        default: arch_wd_r4158_c0 = 'bx;
    endcase
end
wire arch_r4159_c0_we = ((((blk35000017_r0_live && blk35000017_r0_take_0) || blk35000051_r0_live) || (blk35000049_r0_live && blk35000049_commit[0])) || (blk35000050_r0_live && blk35000050_commit[0]));
reg arch_wd_r4159_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000017_r0_live && (blk35000017_r0_take_0)) || (blk35000051_r0_live && (blk35000051_r0_live))): arch_wd_r4159_c0 = (initial_r4159_read);
        ((blk35000049_r0_live && (blk35000049_commit[0]))): arch_wd_r4159_c0 = (1'd0);
        ((blk35000050_r0_live && (blk35000050_commit[0]))): arch_wd_r4159_c0 = (1'd0);
        default: arch_wd_r4159_c0 = 'bx;
    endcase
end
wire arch_r4160_c0_we = (blk35000052_r0_live && blk35000052_r0_take_1);
wire arch_r4161_c0_we = (blk35000052_r0_live && blk35000052_r0_take_1);
wire arch_r4162_c0_we = (blk35000052_r0_live && blk35000052_r0_take_1);
wire arch_r4163_c0_we = (blk35000052_r0_live && blk35000052_r0_take_1);
wire arch_r4164_c0_we = (blk35000052_r0_live && blk35000052_r0_take_1);
wire arch_r4165_c0_we = (blk35000052_r0_live && blk35000052_r0_take_1);
wire arch_r4166_c0_we = (blk35000052_r0_live && blk35000052_r0_take_1);
wire arch_r4167_c0_we = (blk35000052_r0_live && blk35000052_r0_take_1);
wire arch_r4203_c0_we = ((blk35000015_r0_live && blk35000015_commit[1]) || (blk35000016_r0_live && blk35000016_commit[1]));
reg arch_wd_r4203_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000015_r0_live && (blk35000015_commit[1]))): arch_wd_r4203_c0 = (stream_capture_b15_c1_p2_present);
        ((blk35000016_r0_live && (blk35000016_commit[1]))): arch_wd_r4203_c0 = (stream_capture_b16_c1_p3_present);
        default: arch_wd_r4203_c0 = 'bx;
    endcase
end
wire arch_r4235_c0_we = ((blk35000039_r0_live && blk35000039_commit[0]) || (blk35000040_r0_live && blk35000040_commit[0]));
reg [31:0] arch_wd_r4235_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000039_r0_live && (blk35000039_commit[0]))): arch_wd_r4235_c0 = (direct_out_b35000039_c0_s15_use_e0_exclude_c0_s15);
        ((blk35000040_r0_live && (blk35000040_commit[0]))): arch_wd_r4235_c0 = (direct_out_b35000040_c0_s15_use_e0_exclude_c0_s15);
        default: arch_wd_r4235_c0 = 'bx;
    endcase
end
wire arch_r4236_c0_we = ((blk35000039_r0_live && blk35000039_commit[0]) || (blk35000040_r0_live && blk35000040_commit[0]));
reg [7:0] arch_wd_r4236_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000039_r0_live && (blk35000039_commit[0]))): arch_wd_r4236_c0 = (bank_36_p2_rdata);
        ((blk35000040_r0_live && (blk35000040_commit[0]))): arch_wd_r4236_c0 = (bank_36_p7_rdata);
        default: arch_wd_r4236_c0 = 'bx;
    endcase
end
wire arch_r4237_c0_we = ((blk35000039_r0_live && blk35000039_r0_c7_active) || (blk35000040_r0_live && blk35000040_r0_c7_active));
wire [31:0] arch_wd_r4237_c0 = bank_97_p1_rdata;
wire arch_r4238_c0_we = ((blk35000039_r0_live && blk35000039_commit[6]) || (blk35000040_r0_live && blk35000040_commit[6]));
wire [31:0] arch_wd_r4238_c0 = bank_97_p1_rdata;
wire arch_r4239_c0_we = ((blk35000039_r0_live && blk35000039_commit[5]) || (blk35000040_r0_live && blk35000040_commit[5]));
wire [31:0] arch_wd_r4239_c0 = bank_97_p1_rdata;
wire arch_r4240_c0_we = ((blk35000039_r0_live && blk35000039_commit[4]) || (blk35000040_r0_live && blk35000040_commit[4]));
wire [31:0] arch_wd_r4240_c0 = bank_97_p1_rdata;
wire arch_r4241_c0_we = ((blk35000039_r0_live && blk35000039_commit[3]) || (blk35000040_r0_live && blk35000040_commit[3]));
wire [31:0] arch_wd_r4241_c0 = bank_97_p1_rdata;
wire arch_r4242_c0_we = ((blk35000039_r0_live && blk35000039_commit[2]) || (blk35000040_r0_live && blk35000040_commit[2]));
wire [31:0] arch_wd_r4242_c0 = bank_97_p1_rdata;
wire arch_r4243_c0_we = ((blk35000039_r0_live && blk35000039_commit[1]) || (blk35000040_r0_live && blk35000040_commit[1]));
wire [31:0] arch_wd_r4243_c0 = bank_97_p1_rdata;
wire arch_r4244_c0_we = ((blk35000039_r0_live && blk35000039_commit[0]) || (blk35000040_r0_live && blk35000040_commit[0]));
wire [31:0] arch_wd_r4244_c0 = bank_97_p1_rdata;
wire arch_r4247_c0_we = (((blk35000032_r0_live && blk35000032_commit[0]) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_commit[0]));
reg arch_wd_r4247_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_commit[0]))): arch_wd_r4247_c0 = (1'd0);
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4247_c0 = (1'd0);
        ((blk35000041_r0_live && (blk35000041_commit[0]))): arch_wd_r4247_c0 = (direct_out_b35000041_c0_s3_use_e0_exclude_c0_s3);
        default: arch_wd_r4247_c0 = 'bx;
    endcase
end
wire arch_r4248_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000037_r0_live && blk35000037_commit[0]));
reg [2:0] arch_wd_r4248_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4248_c0 = ({{1{1'b0}}, arch_r4482});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4248_c0 = (3'd1);
        ((blk35000037_r0_live && (blk35000037_commit[0]))): arch_wd_r4248_c0 = (direct_out_b35000037_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4248_c0 = 'bx;
    endcase
end
wire arch_r4249_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_commit[0]));
reg [31:0] arch_wd_r4249_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4249_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4249_c0 = ({{24{1'b0}}, arch_r4275});
        ((blk35000041_r0_live && (blk35000041_commit[0]))): arch_wd_r4249_c0 = (bank_85_p1_rdata);
        default: arch_wd_r4249_c0 = 'bx;
    endcase
end
wire arch_r4250_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_commit[1]));
reg [31:0] arch_wd_r4250_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4250_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4250_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_commit[1]))): arch_wd_r4250_c0 = (bank_85_p1_rdata);
        default: arch_wd_r4250_c0 = 'bx;
    endcase
end
wire arch_r4251_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_r0_c2_active));
reg [31:0] arch_wd_r4251_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4251_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4251_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_r0_c2_active))): arch_wd_r4251_c0 = (bank_85_p1_rdata);
        default: arch_wd_r4251_c0 = 'bx;
    endcase
end
wire arch_r4252_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000037_r0_live && blk35000037_commit[0]));
reg [31:0] arch_wd_r4252_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4252_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4252_c0 = ({{1{1'b0}}, 31'd0});
        ((blk35000037_r0_live && (blk35000037_commit[0]))): arch_wd_r4252_c0 = (bank_85_p1_rdata);
        default: arch_wd_r4252_c0 = 'bx;
    endcase
end
wire arch_r4253_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_r0_c2_active));
reg [31:0] arch_wd_r4253_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4253_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4253_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_r0_c2_active))): arch_wd_r4253_c0 = (arch_r4235);
        default: arch_wd_r4253_c0 = 'bx;
    endcase
end
wire arch_r4254_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_r0_c2_active));
reg [31:0] arch_wd_r4254_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4254_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4254_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_r0_c2_active))): arch_wd_r4254_c0 = (arch_r4237);
        default: arch_wd_r4254_c0 = 'bx;
    endcase
end
wire arch_r4255_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_r0_c2_active));
reg [31:0] arch_wd_r4255_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4255_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4255_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_r0_c2_active))): arch_wd_r4255_c0 = (arch_r4238);
        default: arch_wd_r4255_c0 = 'bx;
    endcase
end
wire arch_r4256_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_r0_c2_active));
reg [31:0] arch_wd_r4256_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4256_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4256_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_r0_c2_active))): arch_wd_r4256_c0 = (arch_r4239);
        default: arch_wd_r4256_c0 = 'bx;
    endcase
end
wire arch_r4257_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_r0_c2_active));
reg [31:0] arch_wd_r4257_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4257_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4257_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_r0_c2_active))): arch_wd_r4257_c0 = (arch_r4240);
        default: arch_wd_r4257_c0 = 'bx;
    endcase
end
wire arch_r4258_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_r0_c2_active));
reg [31:0] arch_wd_r4258_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4258_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4258_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_r0_c2_active))): arch_wd_r4258_c0 = (arch_r4241);
        default: arch_wd_r4258_c0 = 'bx;
    endcase
end
wire arch_r4259_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_r0_c2_active));
reg [31:0] arch_wd_r4259_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4259_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4259_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_r0_c2_active))): arch_wd_r4259_c0 = (arch_r4242);
        default: arch_wd_r4259_c0 = 'bx;
    endcase
end
wire arch_r4260_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_r0_c2_active));
reg [31:0] arch_wd_r4260_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4260_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4260_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_r0_c2_active))): arch_wd_r4260_c0 = (arch_r4243);
        default: arch_wd_r4260_c0 = 'bx;
    endcase
end
wire arch_r4261_c0_we = (((blk35000032_r0_live && blk35000032_r0_take_0) || (blk35000033_r0_live && blk35000033_r0_take_1)) || (blk35000041_r0_live && blk35000041_r0_c2_active));
reg [31:0] arch_wd_r4261_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk35000032_r0_live && (blk35000032_r0_take_0))): arch_wd_r4261_c0 = ({{31{1'b0}}, arch_r4481});
        ((blk35000033_r0_live && (blk35000033_r0_take_1))): arch_wd_r4261_c0 = (32'sd0);
        ((blk35000041_r0_live && (blk35000041_r0_c2_active))): arch_wd_r4261_c0 = (arch_r4244);
        default: arch_wd_r4261_c0 = 'bx;
    endcase
end
wire arch_r4306_c0_we = (blk35000002_r0_live && blk35000002_commit[1]);
wire arch_r4399_c0_we = (blk35000013_r0_live && blk35000013_commit[0]);
wire arch_r4404_c0_we = (blk35000050_r0_live && blk35000050_commit[0]);
wire arch_r4472_c0_we = (blk35000024_r0_live && blk35000024_commit[0]);
wire arch_r4482_c0_we = (blk35000032_r0_live && blk35000032_commit[0]);
wire arch_r4580_c0_we = (blk35000042_r0_live && blk35000042_commit[0]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!scope_reset_n_q) begin
        arch_r4097 <= 0;
        arch_r4098 <= 0;
        arch_r4099 <= 0;
        arch_r4100 <= 0;
        arch_r4101 <= 0;
        arch_r4102 <= 0;
        arch_r4103 <= 2'h2;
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
        arch_r4149 <= 0;
        arch_r4152 <= 0;
        arch_r4153 <= 0;
        arch_r4154 <= 0;
        arch_r4155 <= 0;
        arch_r4156 <= 0;
        arch_r4157 <= 0;
        arch_r4158 <= 0;
        arch_r4159 <= 0;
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
    end else begin
        if (blk35000000_r0_live) begin
        end
        if (blk35000001_r0_live) begin
        end
        if (blk35000002_r0_live) begin
        end
        if (blk35000003_r0_live) begin
        end
        if (blk35000004_r0_live) begin
        end
        if (blk35000005_r0_live) begin
        end
        if (blk35000006_r0_live) begin
        end
        if (blk35000007_r0_live) begin
        end
        if (blk35000008_r0_live) begin
        end
        if (blk35000009_r0_live) begin
        end
        if (blk35000010_r0_live) begin
        end
        if (blk35000011_r0_live) begin
        end
        if (blk35000012_r0_live) begin
        end
        if (blk35000013_r0_live) begin
        end
        if (blk35000014_r0_live) begin
        end
        if (blk35000015_r0_live) begin
        end
        if (blk35000016_r0_live) begin
        end
        if (blk35000017_r0_live) begin
        end
        if (blk35000018_r0_live) begin
        end
        if (blk35000019_r0_live) begin
        end
        if (blk35000020_r0_live) begin
        end
        if (blk35000021_r0_live) begin
        end
        if (blk35000022_r0_live) begin
        end
        if (blk35000023_r0_live) begin
        end
        if (blk35000024_r0_live) begin
        end
        if (blk35000026_r0_live) begin
        end
        if (blk35000027_r0_live) begin
        end
        if (blk35000028_r0_live) begin
        end
        if (blk35000029_r0_live) begin
        end
        if (blk35000030_r0_live) begin
        end
        if (blk35000031_r0_live) begin
        end
        if (blk35000032_r0_live) begin
        end
        if (blk35000033_r0_live) begin
        end
        if (blk35000035_r0_live) begin
        end
        if (blk35000036_r0_live) begin
        end
        if (blk35000037_r0_live) begin
        end
        if (blk35000038_r0_live) begin
        end
        if (blk35000039_r0_live) begin
        end
        if (blk35000040_r0_live) begin
        end
        if (blk35000041_r0_live) begin
        end
        if (blk35000042_r0_live) begin
        end
        if (blk35000043_r0_live) begin
        end
        if (blk35000044_r0_live) begin
        end
        if (blk35000045_r0_live) begin
        end
        if (blk35000047_r0_live) begin
        end
        if (blk35000048_r0_live) begin
        end
        if (blk35000049_r0_live) begin
        end
        if (blk35000050_r0_live) begin
        end
        if (blk35000051_r0_live) begin
        end
        if (blk35000052_r0_live) begin
        end
        if (arch_r4097_c0_we) arch_r4097 <= arch_wd_r4097_c0;
        if (arch_r4098_c0_we) arch_r4098 <= arch_wd_r4098_c0;
        if (arch_r4099_c0_we) arch_r4099 <= arch_wd_r4099_c0;
        if (blk35000045_r0_live) arch_r4100 <= arch_r4273;
        if (blk35000045_r0_live) arch_r4101 <= arch_r4274;
        if (blk35000045_r0_live) arch_r4102 <= arch_r4275;
        if (blk35000045_r0_live) arch_r4103 <= arch_r4264;
        if (arch_r4104_c0_we) arch_r4104 <= arch_wd_r4104_c0;
        if (blk35000004_r0_live) arch_r4105 <= arch_r4130;
        if (blk35000004_r0_live) arch_r4106 <= arch_r4131;
        if (blk35000004_r0_live) arch_r4107 <= arch_r4132;
        if (blk35000004_r0_live) arch_r4108 <= arch_r4133;
        if (blk35000045_r0_live) arch_r4109 <= arch_r4209;
        if (arch_r4110_c0_we) arch_r4110 <= arch_wd_r4110_c0;
        if (arch_r4111_c0_we) arch_r4111 <= arch_wd_r4111_c0;
        if (arch_r4112_c0_we) arch_r4112 <= arch_wd_r4112_c0;
        if (blk35000003_r0_live) arch_r4113 <= arch_wd_r4113_c0;
        if (blk35000003_r0_live) arch_r4114 <= arch_wd_r4114_c0;
        if (blk35000003_r0_live) arch_r4115 <= arch_wd_r4115_c0;
        if (blk35000003_r0_live) arch_r4116 <= arch_wd_r4116_c0;
        if (arch_r4149_c0_we) arch_r4149 <= arch_wd_r4149_c0;
        if (arch_r4152_c0_we) arch_r4152 <= arch_wd_r4152_c0;
        if (arch_r4153_c0_we) arch_r4153 <= arch_wd_r4153_c0;
        if (arch_r4154_c0_we) arch_r4154 <= arch_wd_r4154_c0;
        if (arch_r4155_c0_we) arch_r4155 <= arch_wd_r4155_c0;
        if (arch_r4156_c0_we) arch_r4156 <= arch_wd_r4156_c0;
        if (arch_r4157_c0_we) arch_r4157 <= arch_wd_r4157_c0;
        if (arch_r4158_c0_we) arch_r4158 <= arch_wd_r4158_c0;
        if (arch_r4159_c0_we) arch_r4159 <= arch_wd_r4159_c0;
        if (arch_w_r4192_c0_0_valid) arch_r4192 <= arch_w_r4192_c0_0_value;
        if (arch_w_r4193_c0_0_valid) arch_r4193 <= arch_w_r4193_c0_0_value;
        if (arch_w_r4194_c0_0_valid) arch_r4194 <= arch_w_r4194_c0_0_value;
        if (arch_w_r4195_c0_0_valid) arch_r4195 <= arch_w_r4195_c0_0_value;
        if (arch_w_r4196_c0_0_valid) arch_r4196 <= arch_w_r4196_c0_0_value;
        if (arch_w_r4197_c0_0_valid) arch_r4197 <= arch_w_r4197_c0_0_value;
        if (arch_w_r4198_c0_0_valid) arch_r4198 <= arch_w_r4198_c0_0_value;
        if (arch_w_r4199_c0_0_valid) arch_r4199 <= arch_w_r4199_c0_0_value;
        if (arch_w_r4200_c0_0_valid) arch_r4200 <= arch_w_r4200_c0_0_value;
        if (arch_w_r4201_c0_0_valid) arch_r4201 <= arch_w_r4201_c0_0_value;
        if (arch_w_r4202_c0_0_valid) arch_r4202 <= arch_w_r4202_c0_0_value;
        if (arch_r4203_c0_we) arch_r4203 <= arch_wd_r4203_c0;
        if (arch_r4235_c0_we) arch_r4235 <= arch_wd_r4235_c0;
        if (arch_r4236_c0_we) arch_r4236 <= arch_wd_r4236_c0;
        if (arch_r4237_c0_we) arch_r4237 <= arch_wd_r4237_c0;
        if (arch_r4238_c0_we) arch_r4238 <= arch_wd_r4238_c0;
        if (arch_r4239_c0_we) arch_r4239 <= arch_wd_r4239_c0;
        if (arch_r4240_c0_we) arch_r4240 <= arch_wd_r4240_c0;
        if (arch_r4241_c0_we) arch_r4241 <= arch_wd_r4241_c0;
        if (arch_r4242_c0_we) arch_r4242 <= arch_wd_r4242_c0;
        if (arch_r4243_c0_we) arch_r4243 <= arch_wd_r4243_c0;
        if (arch_r4244_c0_we) arch_r4244 <= arch_wd_r4244_c0;
        if (arch_r4247_c0_we) arch_r4247 <= arch_wd_r4247_c0;
        if (arch_r4248_c0_we) arch_r4248 <= arch_wd_r4248_c0;
        if (arch_r4249_c0_we) arch_r4249 <= arch_wd_r4249_c0;
        if (arch_r4250_c0_we) arch_r4250 <= arch_wd_r4250_c0;
        if (arch_r4251_c0_we) arch_r4251 <= arch_wd_r4251_c0;
        if (arch_r4252_c0_we) arch_r4252 <= arch_wd_r4252_c0;
        if (arch_r4253_c0_we) arch_r4253 <= arch_wd_r4253_c0;
        if (arch_r4254_c0_we) arch_r4254 <= arch_wd_r4254_c0;
        if (arch_r4255_c0_we) arch_r4255 <= arch_wd_r4255_c0;
        if (arch_r4256_c0_we) arch_r4256 <= arch_wd_r4256_c0;
        if (arch_r4257_c0_we) arch_r4257 <= arch_wd_r4257_c0;
        if (arch_r4258_c0_we) arch_r4258 <= arch_wd_r4258_c0;
        if (arch_r4259_c0_we) arch_r4259 <= arch_wd_r4259_c0;
        if (arch_r4260_c0_we) arch_r4260 <= arch_wd_r4260_c0;
        if (arch_r4261_c0_we) arch_r4261 <= arch_wd_r4261_c0;
        if (blk35000000_r0_live) begin
        end
        if (blk35000001_r0_take_0) begin
        end
        if (blk35000001_r0_take_1) begin
        end
        if (blk35000002_r0_take_0) begin
        end
        if (blk35000002_r0_take_1) begin
        end
        if (blk35000003_r0_live) begin
        end
        if (blk35000004_r0_live) begin
        end
        if (blk35000005_r0_take_0) begin
        end
        if (blk35000005_r0_take_1) begin
        end
        if (blk35000006_r0_take_0) begin
        end
        if (blk35000006_r0_take_1) begin
        end
        if (blk35000007_r0_take_0) begin
        end
        if (blk35000007_r0_take_1) begin
        end
        if (blk35000008_r0_c0_commit) begin
        end
        if (blk35000009_r0_take_0) begin
        end
        if (blk35000009_r0_take_1) begin
        end
        if (blk35000010_r0_take_0) begin
        end
        if (blk35000010_r0_take_1) begin
        end
        if (blk35000011_r0_take_0) begin
        end
        if (blk35000011_r0_take_1) begin
        end
        if (blk35000012_r0_c3_active) begin
        end
        if (blk35000013_r0_live) begin
        end
        if (blk35000014_r0_take_0) begin
        end
        if (blk35000014_r0_take_1) begin
        end
        if (blk35000015_r0_c2_active) begin
        end
        if (blk35000016_r0_c2_active) begin
        end
        if (blk35000017_r0_take_0) begin
        end
        if (blk35000017_r0_take_1) begin
        end
        if (blk35000018_r0_take_0) begin
        end
        if (blk35000018_r0_take_1) begin
        end
        if (blk35000019_r0_take_0) begin
        end
        if (blk35000019_r0_take_1) begin
        end
        if (blk35000020_r0_take_0) begin
        end
        if (blk35000020_r0_take_1) begin
        end
        if (blk35000021_r0_take_0) begin
        end
        if (blk35000021_r0_take_1) begin
        end
        if (blk35000022_r0_take_0) begin
        end
        if (blk35000022_r0_take_1) begin
        end
        if (blk35000023_r0_take_0) begin
        end
        if (blk35000023_r0_take_1) begin
        end
        if (blk35000024_r0_take_0) begin
        end
        if (blk35000024_r0_take_1) begin
        end
        if (blk35000026_r0_take_0) begin
        end
        if (blk35000026_r0_take_1) begin
        end
        if (blk35000027_r0_c0_commit) begin
        end
        if (blk35000028_r0_c0_commit) begin
        end
        if (blk35000029_r0_c1_commit) begin
        end
        if (blk35000030_r0_c0_commit) begin
        end
        if (blk35000031_r0_c0_commit) begin
        end
        if (blk35000032_r0_take_0) begin
        end
        if (blk35000032_r0_take_1) begin
        end
        if (blk35000033_r0_take_0) begin
        end
        if (blk35000033_r0_take_1) begin
        end
        if (blk35000035_r0_take_0) begin
        end
        if (blk35000035_r0_take_1) begin
        end
        if (blk35000036_r0_take_0) begin
        end
        if (blk35000036_r0_take_1) begin
        end
        if (blk35000037_r0_take_0) begin
        end
        if (blk35000037_r0_take_1) begin
        end
        if (blk35000038_r0_take_0) begin
        end
        if (blk35000038_r0_take_1) begin
        end
        if (blk35000039_r0_c7_active) begin
        end
        if (blk35000040_r0_c7_active) begin
        end
        if (blk35000041_r0_c2_active) begin
        end
        if (blk35000042_r0_take_0) begin
        end
        if (blk35000042_r0_take_1) begin
        end
        if (blk35000043_r0_take_0) begin
        end
        if (blk35000043_r0_take_1) begin
        end
        if (blk35000044_r0_take_0) begin
        end
        if (blk35000044_r0_take_1) begin
        end
        if (blk35000045_r0_live) begin
        end
        if (blk35000047_r0_live) begin
        end
        if (blk35000048_r0_take_0) begin
        end
        if (blk35000048_r0_take_1) begin
        end
        if (blk35000049_r0_c7_active) begin
        end
        if (blk35000050_r0_c1_active) begin
        end
        if (blk35000051_r0_live) begin
        end
        if (blk35000052_r0_take_0) begin
        end
        if (blk35000052_r0_take_1) begin
        end
    end
    if (arch_r4096_c0_we) arch_r4096 <= 1'd1;
    if (stream_capture_b2_c1_p0_write) arch_r4117 <= blk35000002_write_1_1_4117_data;
    if (arch_r4144_c0_we) arch_r4144 <= direct_out_b35000010_c0_s7_use_e0_exclude_c0_s7;
    if (arch_r4145_c0_we) arch_r4145 <= direct_out_b35000010_c0_s9_use_e0_exclude_c0_s9;
    if (arch_r4160_c0_we) arch_r4160 <= direct_out_b35000052_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4161_c0_we) arch_r4161 <= 1'd1;
    if (arch_r4162_c0_we) arch_r4162 <= 1'd1;
    if (arch_r4163_c0_we) arch_r4163 <= 5'd16;
    if (arch_r4164_c0_we) arch_r4164 <= 3'd5;
    if (arch_r4165_c0_we) arch_r4165 <= 6'd32;
    if (arch_r4166_c0_we) arch_r4166 <= 1'd1;
    if (arch_r4167_c0_we) arch_r4167 <= initial_r4160_read;
    if (stream_capture_b19_c1_p1_write) arch_r4206 <= blk35000019_write_1_1_4206_data;
    if (stream_capture_b2_c1_p0_write) arch_r4299 <= blk35000002_write_1_1_4299_data;
    if (stream_capture_b2_c1_p0_write) arch_r4300 <= blk35000002_write_1_1_4300_data;
    if (stream_capture_b2_c1_p0_write) arch_r4301 <= blk35000002_write_1_1_4301_data;
    if (arch_r4306_c0_we) arch_r4306 <= stream_capture_b2_c1_p0_present;
    if (arch_r4399_c0_we) arch_r4399 <= arch_r4151;
    if (arch_r4404_c0_we) arch_r4404 <= 1'd0;
    if (arch_r4472_c0_we) arch_r4472 <= direct_out_b35000024_c0_s10_use_e0_exclude_c0_s10;
    if (arch_r4482_c0_we) arch_r4482 <= 2'd2;
    if (arch_r4580_c0_we) arch_r4580 <= direct_out_b35000042_c0_s2_use_e0_exclude_c0_s2;
end

always @(posedge clk) begin
    if (capture_b12_c0_s1_enable_source_issue) lreg_b35000012_c0_s1_1 <= direct_out_b35000012_c0_s1_use_e0_exclude_c0_s1;
    if (capture_b12_c0_s2_enable_source_issue) lreg_b35000012_c0_s2_2 <= direct_out_b35000012_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b12_c0_s3_enable_source_issue) lreg_b35000012_c0_s3_3 <= direct_out_b35000012_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b24_c0_s14_enable_source_issue) lreg_b35000024_c0_s14_14 <= direct_out_b35000024_c0_s14_use_e0_exclude_c0_s14;
    if (capture_b32_c0_s4_enable_source_issue) lreg_b35000032_c0_s4_4 <= direct_out_b35000032_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b32_c0_s6_enable_source_issue) lreg_b35000032_c0_s6_6 <= direct_out_b35000032_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b32_c0_s9_enable_source_issue) lreg_b35000032_c0_s9_9 <= direct_out_b35000032_c0_s9_use_e0_exclude_c0_s9;
    if (capture_b41_c0_s1_enable_source_issue) lreg_b35000041_c0_s1_1 <= direct_out_b35000041_c0_s1_use_e0_exclude_c0_s1;
    if (capture_b41_c0_s2_enable_source_issue) lreg_b35000041_c0_s2_2 <= direct_out_b35000041_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b49_c0_s7_enable_source_issue) lreg_b35000049_c0_s7_7 <= direct_out_b35000049_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b49_c0_s9_enable_source_issue) lreg_b35000049_c0_s9_9 <= direct_out_b35000049_c0_s9_use_e0_exclude_c0_s9;
    if (capture_b49_c0_s11_enable_source_issue) lreg_b35000049_c0_s11_11 <= direct_out_b35000049_c0_s11_use_e0_exclude_c0_s11;
    if (capture_b49_c0_s13_enable_source_issue) lreg_b35000049_c0_s13_13 <= direct_out_b35000049_c0_s13_use_e0_exclude_c0_s13;
    if (capture_b49_c0_s15_enable_source_issue) lreg_b35000049_c0_s15_15 <= direct_out_b35000049_c0_s15_use_e0_exclude_c0_s15;
    if (capture_b49_c0_s17_enable_source_issue) lreg_b35000049_c0_s17_17 <= direct_out_b35000049_c0_s17_use_e0_exclude_c0_s17;
    if (capture_b49_c0_s19_enable_source_issue) lreg_b35000049_c0_s19_19 <= direct_out_b35000049_c0_s19_use_e0_exclude_c0_s19;
    if (capture_b50_c0_s15_enable_source_issue) lreg_b35000050_c0_s15_15 <= direct_out_b35000050_c0_s15_use_e0_exclude_c0_s15;
end

    assign control_pin_reset_ready = reset_ready;
endmodule
