// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f16_d1000000019_service5_start (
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
    input [31:0] stream_pin_endpoint0_ingress0,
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
    input stream_pin_endpoint5_available,
    input stream_pin_endpoint5_handshake,
    output stream_pin_endpoint5_consume,
    input stream_pin_endpoint5_drained,
    input stream_pin_endpoint5_valid,
    output stream_pin_endpoint5_ready,
    output stream_pin_endpoint5_reserved,
    output [1:0] stream_pin_endpoint5_quota,
    output stream_pin_endpoint5_enqueue,
    output stream_pin_endpoint5_release,
    output stream_pin_endpoint5_publication,
    input stream_pin_endpoint5_offer_credit,
    output [31:0] stream_pin_endpoint5_field0,
    input stream_pin_endpoint6_available,
    input stream_pin_endpoint6_handshake,
    output stream_pin_endpoint6_consume,
    input stream_pin_endpoint6_drained,
    input stream_pin_endpoint6_valid,
    output stream_pin_endpoint6_ready,
    output stream_pin_endpoint6_reserved,
    output stream_pin_endpoint6_quota,
    output stream_pin_endpoint6_enqueue,
    output stream_pin_endpoint6_release,
    output stream_pin_endpoint6_publication,
    input stream_pin_endpoint6_offer_credit,
    output [31:0] stream_pin_endpoint6_field0,
    output [31:0] stream_pin_endpoint6_field1,
    output [31:0] stream_pin_endpoint6_field2,
    output [31:0] stream_pin_endpoint6_field3,
    output [31:0] stream_pin_endpoint6_field4,
    output [31:0] stream_pin_endpoint6_field5,
    output [31:0] stream_pin_endpoint6_field6,
    output [31:0] stream_pin_endpoint6_field7,
    output [31:0] stream_pin_endpoint6_field8,
    output [31:0] stream_pin_endpoint6_field9,
    output [31:0] stream_pin_endpoint6_field10,
    output [31:0] stream_pin_endpoint6_field11,
    output [31:0] stream_pin_endpoint6_field12,
    output [31:0] stream_pin_endpoint6_field13,
    output [31:0] stream_pin_endpoint6_field14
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
    string siderix_stream_requests;
    string siderix_stream_status0;
    string siderix_stream_status1;
    string siderix_stream_assignment;
    string siderix_stream_commands0;
    string siderix_stream_commands1;
    string siderix_stream_notices;
    `endif
    // M14 kernel interface contract:
//   param `requests` (in, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `requests`
//   param `status0` (in, stream [352b, 11 field(s), 44B storage], axis, data=352b) → stream `status0`
//   param `status1` (in, stream [352b, 11 field(s), 44B storage], axis, data=352b) → stream `status1`
//   param `assignment` (out, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `assignment`
//   param `commands0` (out, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `commands0`
//   param `commands1` (out, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `commands1`
//   param `notices` (out, stream [480b, 15 field(s), 60B storage], axis, data=480b) → stream `notices`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

(* DONT_TOUCH = "TRUE" *)
reg scope_reset_n_q = 1'd0;
reg bank85_reset_ready_q = 1'd0;
reg [3:0] bank85_reset_cycle_q = 4'd0;
reg launch_seen_q = 1'd0;
reg blk31000000_r0_token_q = 1'd0;
reg blk31000001_r0_token_q = 1'd0;
reg blk31000002_r0_token_q = 1'd0;
reg blk31000003_r0_token_q = 1'd0;
reg blk31000004_r0_token_q = 1'd0;
reg blk31000005_r0_token_q = 1'd0;
reg blk31000006_r0_first_q = 1'd1;
reg blk31000006_r0_token_q = 1'd0;
reg blk31000007_r0_token_q = 1'd0;
reg blk31000008_r0_token_q = 1'd0;
reg blk31000009_r0_token_q = 1'd0;
reg blk31000010_r0_token_q = 1'd0;
reg blk31000011_r0_token_q = 1'd0;
reg blk31000012_r0_token_q = 1'd0;
reg blk31000013_r0_token_q = 1'd0;
reg blk31000014_r0_token_q = 1'd0;
reg blk31000015_r0_token_q = 1'd0;
reg blk31000016_r0_token_q = 1'd0;
reg blk31000018_r0_token_q = 1'd0;
reg blk31000019_r0_token_q = 1'd0;
reg blk31000020_r0_token_q = 1'd0;
reg blk31000021_r0_token_q = 1'd0;
reg blk31000022_r0_token_q = 1'd0;
reg blk31000023_r0_token_q = 1'd0;
reg blk31000024_r0_token_q = 1'd0;
reg blk31000025_r0_token_q = 1'd0;
reg blk31000027_r0_token_q = 1'd0;
reg blk31000028_r0_token_q = 1'd0;
reg blk31000029_r0_token_q = 1'd0;
reg blk31000030_r0_token_q = 1'd0;
reg blk31000031_r0_token_q = 1'd0;
reg blk31000032_r0_token_q = 1'd0;
reg blk31000033_r0_token_q = 1'd0;
reg blk31000034_r0_token_q = 1'd0;
reg blk31000035_r0_token_q = 1'd0;
reg blk31000036_r0_token_q = 1'd0;
reg blk31000037_r0_token_q = 1'd0;
reg blk31000039_r0_token_q = 1'd0;
reg blk31000040_r0_token_q = 1'd0;
reg blk31000041_r0_token_q = 1'd0;
reg blk31000042_r0_token_q = 1'd0;
reg blk31000043_r0_token_q = 1'd0;
reg blk31000044_r0_token_q = 1'd0;
reg stream_capture_b11_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b7_c1_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_capture_b8_c1_p2_full_r0 = 1'd0;
reg input_capture_p2_owner_q = 1'd0;
reg endpoint2_ready_q = 1'd0;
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
wire direct_out_b31000016_c1_s2_use_e1_exclude_c1_s2;
wire blk31000000_r0_live = blk31000000_r0_token_q;
wire [1:0] blk31000000_commit = {1'd0, blk31000000_r0_live};
wire blk31000001_r0_live = blk31000001_r0_token_q;
wire blk31000001_c0_branch_use_e0;
wire blk31000002_r0_live = blk31000002_r0_token_q;
wire [1:0] blk31000002_commit = {1'd0, blk31000002_r0_live};
wire [7:0] direct_out_b31000002_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b31000002_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b31000002_c0_s2_use_e0_exclude_c0_s2 = ({{7{1'b0}}, direct_out_b31000002_c0_s1_use_e0_exclude_c0_s1[1:0]} >> 1);
wire [1:0] direct_out_b31000002_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b31000002_c0_s5_use_e0_exclude_c0_s5 = direct_out_b31000002_c0_s4_use_e0_exclude_c0_s4[0];
wire direct_out_b31000002_c0_s7_use_e0_exclude_c0_s7;
wire direct_out_b31000002_c0_s8_use_e0_exclude_c0_s8 = (!direct_out_b31000002_c0_s7_use_e0_exclude_c0_s7);
wire [1:0] direct_out_b31000002_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b31000002_c0_s8_use_e0_exclude_c0_s8 ? 2'd1 : 2'd2);
wire [1:0] direct_out_b31000002_c0_s10_use_e0_exclude_c0_s10;
wire direct_out_b31000002_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{24{(($signed(direct_out_b31000002_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b31000002_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire direct_out_b31000002_c0_s13_use_e0_exclude_c0_s13 = (!(|{{30{1'b0}}, direct_out_b31000002_c0_s10_use_e0_exclude_c0_s10}));
wire direct_out_b31000002_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b31000002_c0_s13_use_e0_exclude_c0_s13 & direct_out_b31000002_c0_s12_use_e0_exclude_c0_s12);
wire direct_out_b31000002_c0_s15_use_e0_exclude_c0_s15 = ($unsigned({{31{1'b0}}, direct_out_b31000002_c0_s14_use_e0_exclude_c0_s14}) != $unsigned(32'd1));
wire blk31000003_r0_live = blk31000003_r0_token_q;
wire [1:0] blk31000003_commit = {1'd0, blk31000003_r0_live};
wire [31:0] direct_out_b31000003_c0_s1_use_e0_exclude_c0_s1;
wire blk31000003_c0_branch_use_e0;
wire blk31000004_r0_live = blk31000004_r0_token_q;
wire blk31000004_r0_c0_active = (blk31000004_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk31000004_r0_c1_active = (blk31000004_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk31000004_r0_c2_active = (blk31000004_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk31000004_r0_c3_active = (blk31000004_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire blk31000004_r0_c4_active = (blk31000004_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd4)));
wire [4:0] blk31000004_commit = {blk31000004_r0_c4_active, blk31000004_r0_c3_active, blk31000004_r0_c2_active, blk31000004_r0_c1_active, blk31000004_r0_c0_active};
wire [2:0] direct_out_b31000004_c0_s0_use_e0_exclude_c0_s0;
wire [2:0] direct_out_b31000004_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b31000004_c0_s0_use_e0_exclude_c0_s0 | 3'd1);
wire [2:0] direct_out_b31000004_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b31000004_c0_s0_use_e0_exclude_c0_s0 | 3'd2);
wire [2:0] direct_out_b31000004_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b31000004_c0_s0_use_e0_exclude_c0_s0 | 3'd3);
wire blk31000005_r0_live = blk31000005_r0_token_q;
wire [1:0] blk31000005_commit = {1'd0, blk31000005_r0_live};
wire blk31000006_r0_live = blk31000006_r0_token_q;
wire [31:0] initial_r4128_read;
wire blk31000006_c0_branch_use_e0 = ($unsigned(initial_r4128_read) == $unsigned(32'd4));
wire blk31000007_r0_live = blk31000007_r0_token_q;
wire blk31000007_r0_c0_active = (blk31000007_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk31000007_r0_c1_active = (blk31000007_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk31000007_r0_c2_active = (blk31000007_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire [2:0] blk31000007_commit = {blk31000007_r0_c2_active, blk31000007_r0_c1_active, blk31000007_r0_c0_active};
wire blk31000008_r0_live = blk31000008_r0_token_q;
wire blk31000008_r0_c0_active = (blk31000008_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk31000008_r0_c1_active = (blk31000008_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk31000008_r0_c2_active = (blk31000008_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire [2:0] blk31000008_commit = {blk31000008_r0_c2_active, blk31000008_r0_c1_active, blk31000008_r0_c0_active};
wire blk31000009_r0_live = blk31000009_r0_token_q;
wire blk31000009_c0_branch_use_e0;
wire initial_r4113_read;
wire [1:0] initial_r4114_read;
wire initial_r4115_read;
wire initial_r4116_read;
wire [1:0] initial_r4118_read;
wire initial_r4119_read;
wire blk31000010_r0_live = blk31000010_r0_token_q;
wire blk31000010_c0_branch_use_e0;
wire blk31000011_r0_live = blk31000011_r0_token_q;
wire blk31000011_r0_c0_active = (blk31000011_r0_live & (!scalar_stage_r0[0]));
wire blk31000011_r0_c1_active = (blk31000011_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk31000011_r0_c2_active = (blk31000011_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk31000011_commit = {blk31000011_r0_c2_active, blk31000011_r0_c1_active, blk31000011_r0_c0_active};
wire blk31000011_c1_branch_use_e1;
wire blk31000012_r0_live = blk31000012_r0_token_q;
wire blk31000012_c0_branch_use_e0;
wire blk31000013_r0_live = blk31000013_r0_token_q;
wire blk31000013_c0_branch_use_e0;
wire blk31000014_r0_live = blk31000014_r0_token_q;
wire blk31000014_c0_branch_use_e0;
wire blk31000015_r0_live = blk31000015_r0_token_q;
wire blk31000015_c0_branch_use_e0;
wire blk31000016_r0_live = blk31000016_r0_token_q;
wire blk31000016_r0_c0_active = (blk31000016_r0_live & (!scalar_stage_r0[0]));
wire blk31000016_r0_c1_active = (blk31000016_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk31000016_r0_c2_active = (blk31000016_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire blk31000016_r0_c1_commit;
wire [2:0] blk31000016_commit = {blk31000016_r0_c2_active, blk31000016_r0_c1_commit, blk31000016_r0_c0_active};
wire direct_out_b31000016_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b31000016_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b31000016_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b31000016_c0_s1_use_e0_exclude_c0_s1 | direct_out_b31000016_c0_s2_use_e0_exclude_c0_s2);
wire [7:0] direct_out_b31000016_c0_s4_use_e0_exclude_c0_s4;
wire [30:0] direct_out_b31000016_c0_s5_use_e0_exclude_c0_s5 = ({{23{1'b0}}, direct_out_b31000016_c0_s4_use_e0_exclude_c0_s4} >> 1);
wire direct_out_b31000016_c0_s6_use_e0_exclude_c0_s6 = direct_out_b31000016_c0_s5_use_e0_exclude_c0_s5[0];
wire direct_out_b31000016_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b31000016_c0_s3_use_e0_exclude_c0_s3 & direct_out_b31000016_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b31000016_c0_s9_use_e0_exclude_c0_s9;
wire direct_out_b31000016_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b31000016_c0_s7_use_e0_exclude_c0_s7 & direct_out_b31000016_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b31000016_c0_s11_use_e0_exclude_c0_s11;
wire direct_out_b31000016_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b31000016_c0_s1_use_e0_exclude_c0_s1 | direct_out_b31000016_c0_s11_use_e0_exclude_c0_s11);
wire direct_out_b31000016_c0_s13_use_e0_exclude_c0_s13;
wire direct_out_b31000016_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b31000016_c0_s12_use_e0_exclude_c0_s12 & direct_out_b31000016_c0_s13_use_e0_exclude_c0_s13);
wire blk31000016_c1_branch_use_e1;
wire blk31000018_r0_live = blk31000018_r0_token_q;
wire blk31000018_c0_branch_use_e0;
wire blk31000019_r0_live = blk31000019_r0_token_q;
wire blk31000019_r0_c0_commit = (blk31000019_r0_live & stream_pin_endpoint4_available);
wire blk31000020_r0_live = blk31000020_r0_token_q;
wire blk31000020_r0_c0_commit = (blk31000020_r0_live & stream_pin_endpoint5_available);
wire blk31000021_r0_live = blk31000021_r0_token_q;
wire blk31000021_r0_c0_active = (blk31000021_r0_live & (!scalar_stage_r0[0]));
wire blk31000021_r0_c1_active = (blk31000021_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk31000021_r0_c0_commit;
wire blk31000021_r0_c1_commit;
wire [1:0] blk31000021_commit = {blk31000021_r0_c1_commit, blk31000021_r0_c0_commit};
wire blk31000022_r0_live = blk31000022_r0_token_q;
wire blk31000022_r0_c0_commit = (blk31000022_r0_live & stream_pin_endpoint4_available);
wire blk31000023_r0_live = blk31000023_r0_token_q;
wire blk31000023_r0_c0_commit = (blk31000023_r0_live & stream_pin_endpoint5_available);
wire blk31000024_r0_live = blk31000024_r0_token_q;
wire blk31000024_r0_c0_active = (blk31000024_r0_live & (!scalar_stage_r0[0]));
wire blk31000024_r0_c1_active = (blk31000024_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk31000024_r0_c2_active = (blk31000024_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk31000024_commit = {blk31000024_r0_c2_active, blk31000024_r0_c1_active, blk31000024_r0_c0_active};
wire [7:0] direct_out_b31000024_c0_s0_use_e0_exclude_c0_s0;
wire [1:0] direct_out_b31000024_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b31000024_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b31000024_c0_s4_use_e0_exclude_c0_s4 = (!(|{{30{1'b0}}, direct_out_b31000024_c0_s1_use_e0_exclude_c0_s1}));
wire direct_out_b31000024_c0_s5_use_e0_exclude_c0_s5 = (!direct_out_b31000024_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b31000024_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{24{(($signed(direct_out_b31000024_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b31000024_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire direct_out_b31000024_c0_s8_use_e0_exclude_c0_s8;
wire direct_out_b31000024_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b31000024_c0_s5_use_e0_exclude_c0_s5 | direct_out_b31000024_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b31000024_c1_s4_use_e1_exclude_c1_s4;
wire blk31000025_r0_live = blk31000025_r0_token_q;
wire [7:0] direct_out_b31000025_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b31000025_c0_s1_use_e0_exclude_c0_s1 = (!(|{{24{(($signed(direct_out_b31000025_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b31000025_c0_s0_use_e0_exclude_c0_s0}));
wire blk31000025_c0_branch_use_e0 = (!direct_out_b31000025_c0_s1_use_e0_exclude_c0_s1);
wire blk31000027_r0_live = blk31000027_r0_token_q;
wire [7:0] direct_out_b31000027_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b31000027_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b31000027_c0_s4_use_e0_exclude_c0_s4 = ($unsigned(32'd1) < $unsigned({{24{1'b0}}, direct_out_b31000027_c0_s0_use_e0_exclude_c0_s0}));
wire [31:0] direct_out_b31000027_c0_s5_use_e0_exclude_c0_s5 = ({{31{1'b0}}, direct_out_b31000027_c0_s4_use_e0_exclude_c0_s4} | direct_out_b31000027_c0_s3_use_e0_exclude_c0_s3);
wire blk31000027_c0_branch_use_e0 = (|direct_out_b31000027_c0_s5_use_e0_exclude_c0_s5);
wire blk31000028_r0_live = blk31000028_r0_token_q;
wire direct_out_b31000028_c0_s0_use_e0_exclude_c0_s0;
wire [1:0] direct_out_b31000028_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b31000028_c0_s0_use_e0_exclude_c0_s0 ? 2'd1 : 2'd2);
wire [1:0] direct_out_b31000028_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b31000028_c0_s4_use_e0_exclude_c0_s4 = (!(|{{30{1'b0}}, direct_out_b31000028_c0_s2_use_e0_exclude_c0_s2}));
wire blk31000029_r0_live = blk31000029_r0_token_q;
wire [1:0] blk31000029_commit = {1'd0, blk31000029_r0_live};
wire [2:0] direct_out_b31000029_c0_s0_use_e0_exclude_c0_s0;
wire [2:0] direct_out_b31000029_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b31000029_c0_s0_use_e0_exclude_c0_s0 | 3'd3);
wire blk31000029_c0_branch_use_e0;
wire blk31000030_r0_live = blk31000030_r0_token_q;
wire blk31000030_c0_branch_use_e0;
wire blk31000031_r0_live = blk31000031_r0_token_q;
wire blk31000031_r0_c0_active = (blk31000031_r0_live & (!(|scalar_stage_r0)));
wire blk31000031_r0_c1_active = (blk31000031_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk31000031_r0_c2_active = (blk31000031_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk31000031_r0_c3_active = (blk31000031_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk31000031_r0_c4_active = (blk31000031_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk31000031_r0_c5_active = (blk31000031_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk31000031_r0_c6_active = (blk31000031_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk31000031_r0_c7_active = (blk31000031_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk31000031_r0_c8_active = (blk31000031_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire [8:0] blk31000031_commit = {blk31000031_r0_c8_active, blk31000031_r0_c7_active, blk31000031_r0_c6_active, blk31000031_r0_c5_active, blk31000031_r0_c4_active, blk31000031_r0_c3_active, blk31000031_r0_c2_active, blk31000031_r0_c1_active, blk31000031_r0_c0_active};
wire [23:0] direct_out_b31000031_c0_s10_use_e0_exclude_c0_s10;
wire [31:0] direct_out_b31000031_c0_s12_use_e0_exclude_c0_s12;
wire [31:0] direct_out_b31000031_c0_s13_use_e0_exclude_c0_s13;
wire [31:0] direct_out_b31000031_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b31000031_c0_s13_use_e0_exclude_c0_s13 | {{8{1'b0}}, direct_out_b31000031_c0_s10_use_e0_exclude_c0_s10});
wire [31:0] direct_out_b31000031_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b31000031_c0_s14_use_e0_exclude_c0_s14 | direct_out_b31000031_c0_s12_use_e0_exclude_c0_s12);
wire blk31000032_r0_live = blk31000032_r0_token_q;
wire blk31000032_r0_c0_active = (blk31000032_r0_live & (!(|scalar_stage_r0)));
wire blk31000032_r0_c1_active = (blk31000032_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk31000032_r0_c2_active = (blk31000032_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk31000032_r0_c3_active = (blk31000032_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk31000032_r0_c4_active = (blk31000032_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk31000032_r0_c5_active = (blk31000032_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk31000032_r0_c6_active = (blk31000032_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk31000032_r0_c7_active = (blk31000032_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk31000032_r0_c8_active = (blk31000032_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire [8:0] blk31000032_commit = {blk31000032_r0_c8_active, blk31000032_r0_c7_active, blk31000032_r0_c6_active, blk31000032_r0_c5_active, blk31000032_r0_c4_active, blk31000032_r0_c3_active, blk31000032_r0_c2_active, blk31000032_r0_c1_active, blk31000032_r0_c0_active};
wire [23:0] direct_out_b31000032_c0_s10_use_e0_exclude_c0_s10;
wire [31:0] direct_out_b31000032_c0_s12_use_e0_exclude_c0_s12;
wire [31:0] direct_out_b31000032_c0_s13_use_e0_exclude_c0_s13;
wire [31:0] direct_out_b31000032_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b31000032_c0_s13_use_e0_exclude_c0_s13 | {{8{1'b0}}, direct_out_b31000032_c0_s10_use_e0_exclude_c0_s10});
wire [31:0] direct_out_b31000032_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b31000032_c0_s14_use_e0_exclude_c0_s14 | direct_out_b31000032_c0_s12_use_e0_exclude_c0_s12);
wire blk31000033_r0_live = blk31000033_r0_token_q;
wire blk31000033_r0_c0_active = (blk31000033_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk31000033_r0_c1_active = (blk31000033_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk31000033_r0_c2_active = (blk31000033_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk31000033_r0_c3_active = (blk31000033_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [3:0] blk31000033_commit = {blk31000033_r0_c3_active, blk31000033_r0_c2_active, blk31000033_r0_c1_active, blk31000033_r0_c0_active};
wire blk31000034_r0_live = blk31000034_r0_token_q;
wire [1:0] blk31000034_commit = {1'd0, blk31000034_r0_live};
wire [31:0] direct_out_b31000034_c0_s3_use_e0_exclude_c0_s3;
wire [31:0] direct_out_b31000034_c0_s4_use_e0_exclude_c0_s4;
wire [31:0] direct_out_b31000034_c0_s5_use_e0_exclude_c0_s5;
wire blk31000034_c0_branch_use_e0;
wire blk31000035_r0_live = blk31000035_r0_token_q;
wire blk31000035_c0_branch_use_e0;
wire blk31000036_r0_live = blk31000036_r0_token_q;
wire blk31000036_c0_branch_use_e0;
wire blk31000037_r0_live = blk31000037_r0_token_q;
wire blk31000039_r0_live = blk31000039_r0_token_q;
wire blk31000040_r0_live = blk31000040_r0_token_q;
wire [1:0] blk31000040_commit = {1'd0, blk31000040_r0_live};
wire [4:0] initial_r4124_read;
wire [4:0] direct_out_b31000040_c0_s0_use_e0_exclude_c0_s0 = (initial_r4124_read + 5'd12);
wire [2:0] direct_out_b31000040_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, direct_out_b31000040_c0_s0_use_e0_exclude_c0_s0} >> 2);
wire blk31000040_c0_branch_use_e0;
wire blk31000041_r0_live = blk31000041_r0_token_q;
wire blk31000041_r0_c0_active = (blk31000041_r0_live & (!(|scalar_stage_r0)));
wire blk31000041_r0_c1_active = (blk31000041_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk31000041_r0_c2_active = (blk31000041_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk31000041_r0_c3_active = (blk31000041_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk31000041_r0_c4_active = (blk31000041_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk31000041_r0_c5_active = (blk31000041_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk31000041_r0_c6_active = (blk31000041_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk31000041_r0_c7_active = (blk31000041_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk31000041_r0_c8_active = (blk31000041_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire [8:0] blk31000041_commit = {blk31000041_r0_c8_active, blk31000041_r0_c7_active, blk31000041_r0_c6_active, blk31000041_r0_c5_active, blk31000041_r0_c4_active, blk31000041_r0_c3_active, blk31000041_r0_c2_active, blk31000041_r0_c1_active, blk31000041_r0_c0_active};
wire direct_out_b31000041_c0_s1_use_e0_exclude_c0_s1;
wire [2:0] direct_out_b31000041_c0_s2_use_e0_exclude_c0_s2 = ({{2{(($signed(direct_out_b31000041_c0_s1_use_e0_exclude_c0_s1) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b31000041_c0_s1_use_e0_exclude_c0_s1} & 3'd5);
wire [3:0] direct_out_b31000041_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, direct_out_b31000041_c0_s2_use_e0_exclude_c0_s2} + 4'd4);
wire [5:0] initial_r4126_read;
wire [3:0] direct_out_b31000041_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, initial_r4126_read} >> 2);
wire [5:0] direct_out_b31000041_c0_s6_use_e0_exclude_c0_s6 = (initial_r4126_read + 6'd4);
wire [3:0] direct_out_b31000041_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b31000041_c0_s6_use_e0_exclude_c0_s6} >> 2);
wire [5:0] direct_out_b31000041_c0_s8_use_e0_exclude_c0_s8 = (initial_r4126_read + 6'd8);
wire [3:0] direct_out_b31000041_c0_s9_use_e0_exclude_c0_s9 = ({{1{1'b0}}, direct_out_b31000041_c0_s8_use_e0_exclude_c0_s8} >> 2);
wire [5:0] direct_out_b31000041_c0_s10_use_e0_exclude_c0_s10 = (initial_r4126_read + 6'd12);
wire [3:0] direct_out_b31000041_c0_s11_use_e0_exclude_c0_s11 = ({{1{1'b0}}, direct_out_b31000041_c0_s10_use_e0_exclude_c0_s10} >> 2);
wire [5:0] direct_out_b31000041_c0_s12_use_e0_exclude_c0_s12 = (initial_r4126_read + 6'd16);
wire [3:0] direct_out_b31000041_c0_s13_use_e0_exclude_c0_s13 = ({{1{1'b0}}, direct_out_b31000041_c0_s12_use_e0_exclude_c0_s12} >> 2);
wire [5:0] direct_out_b31000041_c0_s14_use_e0_exclude_c0_s14 = (initial_r4126_read + 6'd20);
wire [3:0] direct_out_b31000041_c0_s15_use_e0_exclude_c0_s15 = ({{1{1'b0}}, direct_out_b31000041_c0_s14_use_e0_exclude_c0_s14} >> 2);
wire [5:0] direct_out_b31000041_c0_s16_use_e0_exclude_c0_s16 = (initial_r4126_read + 6'd24);
wire [3:0] direct_out_b31000041_c0_s17_use_e0_exclude_c0_s17 = ({{1{1'b0}}, direct_out_b31000041_c0_s16_use_e0_exclude_c0_s16} >> 2);
wire [5:0] direct_out_b31000041_c0_s18_use_e0_exclude_c0_s18 = (initial_r4126_read + 6'd28);
wire [3:0] direct_out_b31000041_c0_s19_use_e0_exclude_c0_s19 = ({{1{1'b0}}, direct_out_b31000041_c0_s18_use_e0_exclude_c0_s18} >> 2);
wire [7:0] direct_out_b31000041_c0_s20_use_e0_exclude_c0_s20;
wire [7:0] store_b41_c0_s21_payload_use_e0 = {{{24{1'b0}}, direct_out_b31000041_c0_s20_use_e0_exclude_c0_s20}};
wire [23:0] direct_out_b31000041_c0_s22_use_e0_exclude_c0_s22;
wire [2:0] initial_r4125_read;
wire [2:0] direct_out_b31000041_c0_s23_use_e0_exclude_c0_s23 = (initial_r4125_read + 3'd1);
wire [7:0] direct_out_b31000041_c0_s24_use_e0_exclude_c0_s24 = direct_out_b31000041_c0_s22_use_e0_exclude_c0_s22[7:0];
wire [7:0] store_b41_c0_s25_payload_use_e0 = {{{24{1'b0}}, direct_out_b31000041_c0_s24_use_e0_exclude_c0_s24}};
wire [15:0] direct_out_b31000041_c0_s26_use_e0_exclude_c0_s26;
wire [2:0] direct_out_b31000041_c0_s27_use_e0_exclude_c0_s27 = (initial_r4125_read + 3'd2);
wire [7:0] direct_out_b31000041_c0_s28_use_e0_exclude_c0_s28 = direct_out_b31000041_c0_s26_use_e0_exclude_c0_s26[7:0];
wire [7:0] store_b41_c0_s29_payload_use_e0 = {{{24{1'b0}}, direct_out_b31000041_c0_s28_use_e0_exclude_c0_s28}};
wire [7:0] direct_out_b31000041_c0_s30_use_e0_exclude_c0_s30;
wire [3:0] direct_out_b31000041_c0_s31_use_e0_exclude_c0_s31 = ({{1{1'b0}}, initial_r4125_read} + 4'd3);
wire [7:0] store_b41_c0_s32_payload_use_e0 = {{{24{1'b0}}, direct_out_b31000041_c0_s30_use_e0_exclude_c0_s30}};
wire direct_out_b31000041_c0_s33_use_e0_exclude_c0_s33;
wire [7:0] store_b41_c0_s34_payload_use_e0 = {{{31{1'b0}}, direct_out_b31000041_c0_s33_use_e0_exclude_c0_s33}};
wire blk31000042_r0_live = blk31000042_r0_token_q;
wire blk31000042_r0_c0_active = (blk31000042_r0_live & (!scalar_stage_r0[0]));
wire blk31000042_r0_c1_active = (blk31000042_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk31000042_r0_c2_active = (blk31000042_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk31000042_commit = {blk31000042_r0_c2_active, blk31000042_r0_c1_active, blk31000042_r0_c0_active};
wire [2:0] direct_out_b31000042_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, initial_r4124_read} >> 2);
wire [2:0] direct_out_b31000042_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b31000042_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{29{1'b0}}, direct_out_b31000042_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd1));
wire direct_out_b31000042_c0_s5_use_e0_exclude_c0_s5 = ($unsigned({{29{1'b0}}, direct_out_b31000042_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd2));
wire [4:0] direct_out_b31000042_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b31000042_c0_s4_use_e0_exclude_c0_s4 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b31000042_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b31000042_c0_s5_use_e0_exclude_c0_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b31000042_c0_s6_use_e0_exclude_c0_s6});
wire direct_out_b31000042_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b31000042_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd3));
wire [6:0] direct_out_b31000042_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b31000042_c0_s8_use_e0_exclude_c0_s8 ? 7'd66 : {{1{1'b0}}, direct_out_b31000042_c0_s7_use_e0_exclude_c0_s7});
wire direct_out_b31000042_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b31000042_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd4));
wire [6:0] direct_out_b31000042_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b31000042_c0_s10_use_e0_exclude_c0_s10 ? 7'd88 : direct_out_b31000042_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b31000042_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b31000042_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd5));
wire [6:0] direct_out_b31000042_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b31000042_c0_s12_use_e0_exclude_c0_s12 ? 7'd110 : direct_out_b31000042_c0_s11_use_e0_exclude_c0_s11);
wire direct_out_b31000042_c0_s14_use_e0_exclude_c0_s14 = ($unsigned({{29{1'b0}}, direct_out_b31000042_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd6));
wire [7:0] direct_out_b31000042_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b31000042_c0_s14_use_e0_exclude_c0_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b31000042_c0_s13_use_e0_exclude_c0_s13});
wire blk31000043_r0_live = blk31000043_r0_token_q;
wire [1:0] blk31000043_commit = {1'd0, blk31000043_r0_live};
wire initial_r4122_read;
wire [7:0] direct_out_b31000043_c0_s0_use_e0_exclude_c0_s0 = {{7{1'b0}}, initial_r4122_read};
wire [7:0] direct_out_b31000043_c0_s1_use_e0_exclude_c0_s1 = {{6{1'b0}}, initial_r4118_read};
wire initial_r4127_read;
wire direct_out_b31000043_c0_s3_use_e0_exclude_c0_s3 = (1'd0 - initial_r4127_read);
wire [2:0] direct_out_b31000043_c0_s4_use_e0_exclude_c0_s4 = ({{2{(($signed(direct_out_b31000043_c0_s3_use_e0_exclude_c0_s3) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b31000043_c0_s3_use_e0_exclude_c0_s3} & 3'd5);
wire direct_out_b31000043_c0_s5_use_e0_exclude_c0_s5 = (!(|{{24{(($signed(direct_out_b31000043_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b31000043_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b31000043_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{24{(($signed(direct_out_b31000043_c0_s1_use_e0_exclude_c0_s1) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b31000043_c0_s1_use_e0_exclude_c0_s1}) != $unsigned(32'd2));
wire [1:0] direct_out_b31000043_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b31000043_c0_s5_use_e0_exclude_c0_s5 ? 2'd1 : 2'd2);
wire direct_out_b31000043_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{31{1'b0}}, initial_r4116_read}) == $unsigned({{31{1'b0}}, initial_r4127_read}));
wire direct_out_b31000043_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b31000043_c0_s6_use_e0_exclude_c0_s6 & direct_out_b31000043_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b31000043_c0_s10_use_e0_exclude_c0_s10;
wire direct_out_b31000043_c0_s12_use_e0_exclude_c0_s12 = (initial_r4119_read & direct_out_b31000043_c0_s10_use_e0_exclude_c0_s10);
wire [2:0] direct_out_b31000043_c0_s13_use_e0_exclude_c0_s13 = ({{1{1'b0}}, direct_out_b31000043_c0_s7_use_e0_exclude_c0_s7} ^ 3'd7);
wire [3:0] direct_out_b31000043_c0_s14_use_e0_exclude_c0_s14 = ({{1{1'b0}}, direct_out_b31000043_c0_s4_use_e0_exclude_c0_s4} + 4'd4);
wire [1:0] direct_out_b31000043_c0_s15_use_e0_exclude_c0_s15 = (initial_r4114_read & direct_out_b31000043_c0_s13_use_e0_exclude_c0_s13[1:0]);
wire direct_out_b31000043_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b31000043_c0_s12_use_e0_exclude_c0_s12 ? 1'd0 : initial_r4113_read);
wire direct_out_b31000043_c0_s18_use_e0_exclude_c0_s18 = (initial_r4115_read ^ direct_out_b31000043_c0_s12_use_e0_exclude_c0_s12);
wire direct_out_b31000043_c0_s19_use_e0_exclude_c0_s19 = (direct_out_b31000043_c0_s12_use_e0_exclude_c0_s12 ? 1'd0 : initial_r4119_read);
wire [1:0] direct_out_b31000043_c0_s20_use_e0_exclude_c0_s20 = (direct_out_b31000043_c0_s9_use_e0_exclude_c0_s9 ? 2'd2 : initial_r4118_read);
wire blk31000044_r0_live = blk31000044_r0_token_q;
wire [31:0] initial_r4121_read;
wire [31:0] direct_out_b31000044_c0_s0_use_e0_exclude_c0_s0 = (initial_r4121_read + 32'd4);
wire direct_out_b31000044_c0_s1_use_e0_exclude_c0_s1 = ($unsigned(initial_r4121_read) == $unsigned(32'd8));
wire [31:0] direct_out_b31000044_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b31000044_c0_s1_use_e0_exclude_c0_s1 ? 32'd8 : direct_out_b31000044_c0_s0_use_e0_exclude_c0_s0);
wire initial_r4123_read;
wire blk31000001_r0_take_0 = (blk31000001_r0_live & blk31000001_c0_branch_use_e0);
wire blk31000001_r0_take_1 = (blk31000001_r0_live & (!blk31000001_c0_branch_use_e0));
wire blk31000002_r0_take_0 = (blk31000002_r0_live & direct_out_b31000002_c0_s15_use_e0_exclude_c0_s15);
wire blk31000002_r0_take_1 = (blk31000002_r0_live & (!direct_out_b31000002_c0_s15_use_e0_exclude_c0_s15));
wire blk31000003_r0_take_0 = (blk31000003_r0_live & blk31000003_c0_branch_use_e0);
wire blk31000003_r0_take_1 = (blk31000003_r0_live & (!blk31000003_c0_branch_use_e0));
wire blk31000006_r0_take_0 = (blk31000006_r0_live & blk31000006_c0_branch_use_e0);
wire blk31000006_r0_take_1 = (blk31000006_r0_live & (!blk31000006_c0_branch_use_e0));
wire blk31000009_r0_take_0 = (blk31000009_r0_live & blk31000009_c0_branch_use_e0);
wire blk31000009_r0_take_1 = (blk31000009_r0_live & (!blk31000009_c0_branch_use_e0));
wire blk31000010_r0_take_0 = (blk31000010_r0_live & blk31000010_c0_branch_use_e0);
wire blk31000010_r0_take_1 = (blk31000010_r0_live & (!blk31000010_c0_branch_use_e0));
wire blk31000011_r0_take_0 = (blk31000011_r0_c1_active & blk31000011_c1_branch_use_e1);
wire blk31000011_r0_take_1 = (blk31000011_r0_c1_active & (!blk31000011_c1_branch_use_e1));
wire blk31000012_r0_take_0 = (blk31000012_r0_live & blk31000012_c0_branch_use_e0);
wire blk31000012_r0_take_1 = (blk31000012_r0_live & (!blk31000012_c0_branch_use_e0));
wire blk31000013_r0_take_0 = (blk31000013_r0_live & blk31000013_c0_branch_use_e0);
wire blk31000013_r0_take_1 = (blk31000013_r0_live & (!blk31000013_c0_branch_use_e0));
wire blk31000014_r0_take_0 = (blk31000014_r0_live & blk31000014_c0_branch_use_e0);
wire blk31000014_r0_take_1 = (blk31000014_r0_live & (!blk31000014_c0_branch_use_e0));
wire blk31000015_r0_take_0 = (blk31000015_r0_live & blk31000015_c0_branch_use_e0);
wire blk31000015_r0_take_1 = (blk31000015_r0_live & (!blk31000015_c0_branch_use_e0));
wire blk31000016_r0_take_0 = (blk31000016_r0_c1_commit & blk31000016_c1_branch_use_e1);
wire blk31000016_r0_take_1 = (blk31000016_r0_c1_commit & (!blk31000016_c1_branch_use_e1));
wire blk31000018_r0_take_0 = (blk31000018_r0_live & blk31000018_c0_branch_use_e0);
wire blk31000018_r0_take_1 = (blk31000018_r0_live & (!blk31000018_c0_branch_use_e0));
wire blk31000024_r0_take_0 = (blk31000024_r0_c1_active & direct_out_b31000024_c1_s4_use_e1_exclude_c1_s4);
wire blk31000024_r0_take_1 = (blk31000024_r0_c1_active & (!direct_out_b31000024_c1_s4_use_e1_exclude_c1_s4));
wire blk31000025_r0_take_0 = (blk31000025_r0_live & blk31000025_c0_branch_use_e0);
wire blk31000025_r0_take_1 = (blk31000025_r0_live & (!blk31000025_c0_branch_use_e0));
wire blk31000027_r0_take_0 = (blk31000027_r0_live & blk31000027_c0_branch_use_e0);
wire blk31000027_r0_take_1 = (blk31000027_r0_live & (!blk31000027_c0_branch_use_e0));
wire blk31000028_r0_take_0 = (blk31000028_r0_live & direct_out_b31000028_c0_s4_use_e0_exclude_c0_s4);
wire blk31000028_r0_take_1 = (blk31000028_r0_live & (!direct_out_b31000028_c0_s4_use_e0_exclude_c0_s4));
wire blk31000029_r0_take_0 = (blk31000029_r0_live & blk31000029_c0_branch_use_e0);
wire blk31000029_r0_take_1 = (blk31000029_r0_live & (!blk31000029_c0_branch_use_e0));
wire blk31000030_r0_take_0 = (blk31000030_r0_live & blk31000030_c0_branch_use_e0);
wire blk31000030_r0_take_1 = (blk31000030_r0_live & (!blk31000030_c0_branch_use_e0));
wire blk31000034_r0_take_0 = (blk31000034_r0_live & blk31000034_c0_branch_use_e0);
wire blk31000034_r0_take_1 = (blk31000034_r0_live & (!blk31000034_c0_branch_use_e0));
wire blk31000035_r0_take_0 = (blk31000035_r0_live & blk31000035_c0_branch_use_e0);
wire blk31000035_r0_take_1 = (blk31000035_r0_live & (!blk31000035_c0_branch_use_e0));
wire blk31000036_r0_take_0 = (blk31000036_r0_live & blk31000036_c0_branch_use_e0);
wire blk31000036_r0_take_1 = (blk31000036_r0_live & (!blk31000036_c0_branch_use_e0));
wire blk31000040_r0_take_0 = (blk31000040_r0_live & blk31000040_c0_branch_use_e0);
wire blk31000040_r0_take_1 = (blk31000040_r0_live & (!blk31000040_c0_branch_use_e0));
wire blk31000044_r0_take_0 = (blk31000044_r0_live & initial_r4123_read);
wire blk31000044_r0_take_1 = (blk31000044_r0_live & (!initial_r4123_read));
wire blk31000004_r0_reset = (blk31000003_r0_take_1 | blk31000004_r0_c3_active);
wire blk31000006_r0_first = blk31000006_r0_first_q;
wire blk31000007_r0_reset = (blk31000006_r0_take_1 | blk31000007_r0_c2_active);
wire blk31000008_r0_reset = (blk31000006_r0_take_0 | blk31000008_r0_c2_active);
wire blk31000011_r0_reset = (blk31000044_r0_take_0 | (blk31000011_r0_take_0 | blk31000011_r0_take_1));
wire blk31000016_r0_reset = (blk31000012_r0_take_0 | (blk31000016_r0_take_0 | blk31000016_r0_take_1));
wire blk31000021_r0_reset = (blk31000016_r0_take_0 | blk31000021_r0_c1_commit);
wire blk31000024_r0_reset = ((((((((blk31000011_r0_take_0 | blk31000013_r0_take_0) | blk31000016_r0_take_1) | blk31000019_r0_c0_commit) | blk31000020_r0_c0_commit) | blk31000021_r0_c1_commit) | blk31000022_r0_c0_commit) | blk31000023_r0_c0_commit) | (blk31000024_r0_take_0 | blk31000024_r0_take_1));
wire blk31000031_r0_reset = (blk31000030_r0_take_1 | blk31000031_r0_c7_active);
wire blk31000032_r0_reset = (blk31000030_r0_take_0 | blk31000032_r0_c7_active);
wire blk31000033_r0_reset = ((blk31000031_r0_c7_active | blk31000032_r0_c7_active) | blk31000033_r0_c2_active);
wire blk31000041_r0_reset = (blk31000040_r0_take_1 | blk31000041_r0_c7_active);
wire blk31000042_r0_reset = (blk31000040_r0_take_0 | blk31000042_r0_c1_active);
wire stream_capture_b11_c1_p0_take_r0;
wire stream_capture_b11_c1_p0_present = (blk31000011_r0_c1_active & (stream_capture_b11_c1_p0_full_r0 | stream_capture_b11_c1_p0_take_r0));
wire stream_capture_b11_c1_p0_write = ((blk31000011_r0_c1_active & (!(stream_capture_b11_c1_p0_full_r0 | stream_capture_b11_c1_p0_take_r0))) | stream_capture_b11_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b7_c1_p1_take_r0;
wire stream_capture_b7_c1_p1_present = (blk31000007_r0_c1_active & (stream_capture_b7_c1_p1_full_r0 | stream_capture_b7_c1_p1_take_r0));
wire stream_capture_b7_c1_p1_write = ((blk31000007_r0_c1_active & (!(stream_capture_b7_c1_p1_full_r0 | stream_capture_b7_c1_p1_take_r0))) | stream_capture_b7_c1_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b8_c1_p2_take_r0;
wire stream_capture_b8_c1_p2_present = (blk31000008_r0_c1_active & (stream_capture_b8_c1_p2_full_r0 | stream_capture_b8_c1_p2_take_r0));
wire stream_capture_b8_c1_p2_write = ((blk31000008_r0_c1_active & (!(stream_capture_b8_c1_p2_full_r0 | stream_capture_b8_c1_p2_take_r0))) | stream_capture_b8_c1_p2_take_r0);
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire stream_capture_b3_c0_p3_offer_credit = (blk31000003_r0_live & stream_pin_endpoint3_offer_credit);
wire stream_offer_b3_c0_p3 = (blk31000003_r0_live & stream_capture_b3_c0_p3_offer_credit);
wire stream_capture_b16_c1_p4_ready_r0 = ((!direct_out_b31000016_c1_s2_use_e1_exclude_c1_s2) | stream_pin_endpoint4_available);
wire [31:0] stream_enqueue_p4_field0 = (blk31000019_r0_c0_commit ? 32'd2 : 32'd3);
wire endpoint4_quota = ((blk31000016_r0_c1_active | blk31000019_r0_live) | blk31000022_r0_live);
wire endpoint4_enqueue = (((blk31000016_r0_c1_commit & direct_out_b31000016_c1_s2_use_e1_exclude_c1_s2) | blk31000019_r0_c0_commit) | blk31000022_r0_c0_commit);
wire [31:0] stream_enqueue_p5_field0;
wire [1:0] endpoint5_quota;
wire endpoint5_enqueue;
wire stream_capture_b34_c0_p6_offer_credit = (blk31000034_r0_live & stream_pin_endpoint6_offer_credit);
wire [31:0] stream_payload_b34_c0_p6_r0_f1;
wire [31:0] stream_payload_b34_c0_p6_r0_f2;
wire [31:0] stream_payload_b34_c0_p6_r0_f3;
wire [31:0] stream_payload_b34_c0_p6_r0_f5;
wire [31:0] stream_payload_b34_c0_p6_r0_f6;
wire [31:0] stream_payload_b34_c0_p6_r0_f7;
wire [31:0] stream_payload_b34_c0_p6_r0_f8;
wire [31:0] stream_payload_b34_c0_p6_r0_f9;
wire [31:0] stream_payload_b34_c0_p6_r0_f10;
wire [31:0] stream_payload_b34_c0_p6_r0_f11;
wire [31:0] stream_payload_b34_c0_p6_r0_f12;
wire [31:0] stream_payload_b34_c0_p6_r0_f13;
wire stream_offer_b34_c0_p6 = (blk31000034_r0_live & stream_capture_b34_c0_p6_offer_credit);
wire capture_b4_c0_s1_enable_source_issue = blk31000004_commit[0];
wire capture_b4_c0_s2_enable_source_issue = blk31000004_commit[0];
wire capture_b4_c0_s3_enable_source_issue = blk31000004_commit[0];
wire capture_b16_c0_s14_enable_source_issue = blk31000016_commit[0];
wire capture_b24_c0_s4_enable_source_issue = blk31000024_commit[0];
wire capture_b24_c0_s6_enable_source_issue = blk31000024_commit[0];
wire capture_b24_c0_s9_enable_source_issue = blk31000024_commit[0];
wire capture_b33_c0_s1_enable_source_issue = blk31000033_commit[0];
wire capture_b33_c0_s2_enable_source_issue = blk31000033_commit[0];
wire capture_b41_c0_s7_enable_source_issue = blk31000041_commit[0];
wire capture_b41_c0_s9_enable_source_issue = blk31000041_commit[0];
wire capture_b41_c0_s11_enable_source_issue = blk31000041_commit[0];
wire capture_b41_c0_s13_enable_source_issue = blk31000041_commit[0];
wire capture_b41_c0_s15_enable_source_issue = blk31000041_commit[0];
wire capture_b41_c0_s17_enable_source_issue = blk31000041_commit[0];
wire capture_b41_c0_s19_enable_source_issue = blk31000041_commit[0];
wire capture_b42_c0_s15_enable_source_issue = blk31000042_commit[0];
wire operator0_request = (blk31000021_r0_live & blk31000021_commit[0]);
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
wire [31:0] blk31000007_write_1_1_4130_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress0[31:0] : 32'd0);
wire [31:0] blk31000007_write_1_1_4283_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress1[31:0] : 32'd0);
wire [31:0] blk31000007_write_1_1_4284_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress2[31:0] : 32'd0);
wire [31:0] blk31000007_write_1_1_4285_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress3[31:0] : 32'd0);
wire [31:0] blk31000007_write_1_1_4286_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress4[31:0] : 32'd0);
wire [31:0] blk31000007_write_1_1_4287_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress5[31:0] : 32'd0);
wire [31:0] blk31000007_write_1_1_4288_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress6[31:0] : 32'd0);
wire [31:0] blk31000007_write_1_1_4289_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress7[31:0] : 32'd0);
wire [31:0] blk31000007_write_1_1_4290_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress8[31:0] : 32'd0);
wire [31:0] blk31000007_write_1_1_4291_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress9[31:0] : 32'd0);
wire [31:0] blk31000007_write_1_1_4292_data = (stream_capture_b7_c1_p1_take_r0 ? stream_pin_endpoint1_ingress10[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4142_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress0[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4293_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress1[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4294_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress2[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4295_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress3[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4296_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress4[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4297_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress5[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4298_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress6[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4299_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress7[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4300_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress8[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4301_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress9[31:0] : 32'd0);
wire [31:0] blk31000008_write_1_1_4302_data = (stream_capture_b8_c1_p2_take_r0 ? stream_pin_endpoint2_ingress10[31:0] : 32'd0);
wire [31:0] blk31000011_write_1_1_4167_data = (stream_capture_b11_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] arch_w_r4153_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4130_data : blk31000008_write_1_1_4142_data);
wire arch_w_r4153_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
wire [31:0] arch_w_r4154_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4283_data : blk31000008_write_1_1_4293_data);
wire arch_w_r4154_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
wire [31:0] arch_w_r4155_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4284_data : blk31000008_write_1_1_4294_data);
wire arch_w_r4155_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
wire [31:0] arch_w_r4156_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4285_data : blk31000008_write_1_1_4295_data);
wire arch_w_r4156_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
wire [31:0] arch_w_r4157_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4286_data : blk31000008_write_1_1_4296_data);
wire arch_w_r4157_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
wire [31:0] arch_w_r4158_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4287_data : blk31000008_write_1_1_4297_data);
wire arch_w_r4158_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
wire [31:0] arch_w_r4159_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4288_data : blk31000008_write_1_1_4298_data);
wire arch_w_r4159_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
wire [31:0] arch_w_r4160_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4289_data : blk31000008_write_1_1_4299_data);
wire arch_w_r4160_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
wire [31:0] arch_w_r4161_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4290_data : blk31000008_write_1_1_4300_data);
wire arch_w_r4161_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
wire [31:0] arch_w_r4162_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4291_data : blk31000008_write_1_1_4301_data);
wire arch_w_r4162_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
wire [31:0] arch_w_r4163_c0_0_value = (stream_capture_b7_c1_p1_write ? blk31000007_write_1_1_4292_data : blk31000008_write_1_1_4302_data);
wire arch_w_r4163_c0_0_valid = (stream_capture_b7_c1_p1_write | stream_capture_b8_c1_p2_write);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg arch_r4096;
initial arch_r4096 = 0;
reg [1:0] arch_r4097;
initial arch_r4097 = 0;
reg [1:0] arch_r4098;
initial arch_r4098 = 0;
reg arch_r4099;
initial arch_r4099 = 0;
reg arch_r4100;
initial arch_r4100 = 0;
reg [7:0] arch_r4101;
initial arch_r4101 = 0;
reg [1:0] arch_r4102;
initial arch_r4102 = 2'h2;
reg arch_r4103;
initial arch_r4103 = 0;
reg arch_r4104;
initial arch_r4104 = 0;
reg arch_r4105;
initial arch_r4105 = 0;
reg arch_r4106;
initial arch_r4106 = 0;
reg arch_r4107;
initial arch_r4107 = 0;
reg [1:0] arch_r4108;
initial arch_r4108 = 0;
reg arch_r4111;
initial arch_r4111 = 0;
reg arch_r4113;
initial arch_r4113 = 0;
reg [1:0] arch_r4114;
initial arch_r4114 = 0;
reg arch_r4115;
initial arch_r4115 = 0;
reg arch_r4116;
initial arch_r4116 = 0;
reg [7:0] arch_r4117;
initial arch_r4117 = 0;
reg [1:0] arch_r4118;
initial arch_r4118 = 0;
reg arch_r4119;
initial arch_r4119 = 0;
reg arch_r4120;
initial arch_r4120 = 0;
reg [31:0] arch_r4121;
initial arch_r4121 = 0;
reg arch_r4122;
initial arch_r4122 = 0;
reg arch_r4123;
initial arch_r4123 = 0;
reg [4:0] arch_r4124;
initial arch_r4124 = 0;
reg [2:0] arch_r4125;
initial arch_r4125 = 0;
reg [5:0] arch_r4126;
initial arch_r4126 = 0;
reg arch_r4127;
initial arch_r4127 = 0;
reg [31:0] arch_r4128;
initial arch_r4128 = 0;
reg [31:0] arch_r4153;
initial arch_r4153 = 0;
reg [31:0] arch_r4154;
initial arch_r4154 = 0;
reg [31:0] arch_r4155;
initial arch_r4155 = 0;
reg [31:0] arch_r4156;
initial arch_r4156 = 0;
reg [31:0] arch_r4157;
initial arch_r4157 = 0;
reg [31:0] arch_r4158;
initial arch_r4158 = 0;
reg [31:0] arch_r4159;
initial arch_r4159 = 0;
reg [31:0] arch_r4160;
initial arch_r4160 = 0;
reg [31:0] arch_r4161;
initial arch_r4161 = 0;
reg [31:0] arch_r4162;
initial arch_r4162 = 0;
reg [31:0] arch_r4163;
initial arch_r4163 = 0;
reg arch_r4164;
initial arch_r4164 = 0;
reg [31:0] arch_r4167;
initial arch_r4167 = 0;
reg [31:0] arch_r4196;
initial arch_r4196 = 0;
reg [7:0] arch_r4197;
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
reg [31:0] arch_r4203;
initial arch_r4203 = 0;
reg [31:0] arch_r4204;
initial arch_r4204 = 0;
reg [31:0] arch_r4205;
initial arch_r4205 = 0;
reg [2:0] arch_r4208;
initial arch_r4208 = 0;
reg [31:0] arch_r4209;
initial arch_r4209 = 0;
reg [31:0] arch_r4210;
initial arch_r4210 = 0;
reg [31:0] arch_r4211;
initial arch_r4211 = 0;
reg [31:0] arch_r4212;
initial arch_r4212 = 0;
reg [31:0] arch_r4213;
initial arch_r4213 = 0;
reg arch_r4214;
initial arch_r4214 = 0;
reg [31:0] arch_r4215;
initial arch_r4215 = 0;
reg [31:0] arch_r4216;
initial arch_r4216 = 0;
reg [31:0] arch_r4217;
initial arch_r4217 = 0;
reg [31:0] arch_r4218;
initial arch_r4218 = 0;
reg [31:0] arch_r4219;
initial arch_r4219 = 0;
reg [31:0] arch_r4220;
initial arch_r4220 = 0;
reg [31:0] arch_r4221;
initial arch_r4221 = 0;
reg [31:0] arch_r4222;
initial arch_r4222 = 0;
reg arch_r4333;
initial arch_r4333 = 0;
reg arch_r4338;
initial arch_r4338 = 0;
reg arch_r4406;
initial arch_r4406 = 0;
reg [1:0] arch_r4415;
initial arch_r4415 = 0;
reg [1:0] arch_r4514;
initial arch_r4514 = 0;
wire [1:0] arch_r4169 = arch_r4097;
wire [1:0] arch_r4110 = arch_r4098;
wire arch_r4112 = arch_r4106;
wire arch_r4168 = arch_r4113;
wire [1:0] arch_r4233 = arch_r4114;
wire arch_r4234 = arch_r4115;
wire arch_r4235 = arch_r4116;
wire [7:0] arch_r4236 = arch_r4117;
wire [1:0] arch_r4225 = arch_r4118;
wire [1:0] arch_r4237 = arch_r4118;
wire arch_r4170 = arch_r4119;
wire arch_r4238 = arch_r4119;
wire arch_r4239 = arch_r4120;
wire [2:0] arch_r4457 = arch_r4208;
wire arch_r4416 = arch_r4214;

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
wire signed [7:0] bank_36_p12_wdata = store_b41_c0_s21_payload_use_e0;
wire signed [7:0] bank_36_p12_rdata;
wire bank_36_p13_en;
wire bank_36_p13_we;
wire [3:0] bank_36_p13_addr;
wire signed [7:0] bank_36_p13_wdata = store_b41_c0_s25_payload_use_e0;
wire signed [7:0] bank_36_p13_rdata;
wire bank_36_p14_en;
wire bank_36_p14_we;
wire [3:0] bank_36_p14_addr;
wire signed [7:0] bank_36_p14_wdata = store_b41_c0_s29_payload_use_e0;
wire signed [7:0] bank_36_p14_rdata;
wire bank_36_p15_en;
wire bank_36_p15_we;
wire signed [7:0] bank_36_p15_wdata = store_b41_c0_s32_payload_use_e0;
wire signed [7:0] bank_36_p15_rdata;
wire bank_36_p16_en;
wire bank_36_p16_we;
wire signed [7:0] bank_36_p16_wdata = store_b41_c0_s34_payload_use_e0;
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
    .addr({direct_out_b31000043_c0_s14_use_e0_exclude_c0_s14[3:0], direct_out_b31000041_c0_s3_use_e0_exclude_c0_s3[3:0], direct_out_b31000041_c0_s31_use_e0_exclude_c0_s31[3:0], bank_36_p14_addr[3:0], bank_36_p13_addr[3:0], bank_36_p12_addr[3:0], bank_36_p11_addr[3:0], bank_36_p10_addr[3:0], bank_36_p9_addr[3:0], bank_36_p8_addr[3:0], bank_36_p7_addr[3:0], bank_36_p6_addr[3:0], bank_36_p5_addr[3:0], bank_36_p4_addr[3:0], bank_36_p3_addr[3:0], bank_36_p2_addr[3:0], bank_36_p1_addr[3:0], bank_36_p0_addr[3:0]}),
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
reg [2:0] lreg_b31000004_c0_s1_1;
reg [2:0] lreg_b31000004_c0_s2_2;
reg [2:0] lreg_b31000004_c0_s3_3;
reg lreg_b31000016_c0_s14_14;
reg lreg_b31000024_c0_s4_4;
reg lreg_b31000024_c0_s6_6;
reg lreg_b31000024_c0_s9_9;
reg [2:0] lreg_b31000033_c0_s1_1;
reg [2:0] lreg_b31000033_c0_s2_2;
reg [3:0] lreg_b31000041_c0_s7_7;
reg [3:0] lreg_b31000041_c0_s9_9;
reg [3:0] lreg_b31000041_c0_s11_11;
reg [3:0] lreg_b31000041_c0_s13_13;
reg [3:0] lreg_b31000041_c0_s15_15;
reg [3:0] lreg_b31000041_c0_s17_17;
reg [3:0] lreg_b31000041_c0_s19_19;
reg [7:0] lreg_b31000042_c0_s15_15;

wire rr_f19_i0_done;
wire rr_f19_i0_ret;
`ifdef SIDERIX_OBSERVE
assign u_rr_f19_i0.siderix_observe = siderix_observe;
assign u_rr_f19_i0.siderix_clock = siderix_clock;
assign u_rr_f19_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f19_i0.siderix_process = siderix_process;
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f19_i0.siderix_stream_stream_0 = siderix_stream_commands1;
`endif
wire rr_f19_i0_stream_pin_endpoint0_consume;
wire rr_f19_i0_stream_pin_endpoint0_ready;
wire operator0_endpoint0_reserved;
wire operator0_endpoint0_quota;
wire operator0_endpoint0_enqueue;
wire operator0_endpoint0_release;
wire rr_f19_i0_stream_pin_endpoint0_publication;
wire [31:0] operator0_endpoint0_field0;
assign stream_pin_endpoint0_available = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_handshake;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = stream_pin_endpoint0_ingress0;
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
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = 1'd0;
assign stream_pin_endpoint3_quota = 1'd0;
assign stream_pin_endpoint3_enqueue = stream_offer_b3_c0_p3;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_field0 = direct_out_b31000003_c0_s1_use_e0_exclude_c0_s1;
assign stream_pin_endpoint4_consume = 1'd0;
assign stream_pin_endpoint4_ready = 1'd0;
assign stream_pin_endpoint4_reserved = 1'd0;
assign stream_pin_endpoint4_quota = endpoint4_quota;
assign stream_pin_endpoint4_enqueue = endpoint4_enqueue;
assign stream_pin_endpoint4_release = 1'd0;
assign stream_pin_endpoint4_publication = 1'd1;
assign stream_pin_endpoint4_field0 = stream_enqueue_p4_field0;
assign stream_pin_endpoint5_consume = 1'd0;
assign stream_pin_endpoint5_ready = 1'd0;
assign stream_pin_endpoint5_reserved = operator0_endpoint0_reserved;
assign stream_pin_endpoint5_quota = endpoint5_quota;
assign stream_pin_endpoint5_enqueue = endpoint5_enqueue;
assign stream_pin_endpoint5_release = operator0_endpoint0_release;
assign stream_pin_endpoint5_publication = 1'd1;
assign stream_pin_endpoint5_field0 = stream_enqueue_p5_field0;
assign stream_pin_endpoint6_consume = 1'd0;
assign stream_pin_endpoint6_ready = 1'd0;
assign stream_pin_endpoint6_reserved = 1'd0;
assign stream_pin_endpoint6_quota = 1'd0;
assign stream_pin_endpoint6_enqueue = stream_offer_b34_c0_p6;
assign stream_pin_endpoint6_release = 1'd0;
assign stream_pin_endpoint6_publication = 1'd1;
assign stream_pin_endpoint6_field0 = direct_out_b31000034_c0_s3_use_e0_exclude_c0_s3;
assign stream_pin_endpoint6_field1 = stream_payload_b34_c0_p6_r0_f1;
assign stream_pin_endpoint6_field2 = stream_payload_b34_c0_p6_r0_f2;
assign stream_pin_endpoint6_field3 = stream_payload_b34_c0_p6_r0_f3;
assign stream_pin_endpoint6_field4 = direct_out_b31000034_c0_s4_use_e0_exclude_c0_s4;
assign stream_pin_endpoint6_field5 = stream_payload_b34_c0_p6_r0_f5;
assign stream_pin_endpoint6_field6 = stream_payload_b34_c0_p6_r0_f6;
assign stream_pin_endpoint6_field7 = stream_payload_b34_c0_p6_r0_f7;
assign stream_pin_endpoint6_field8 = stream_payload_b34_c0_p6_r0_f8;
assign stream_pin_endpoint6_field9 = stream_payload_b34_c0_p6_r0_f9;
assign stream_pin_endpoint6_field10 = stream_payload_b34_c0_p6_r0_f10;
assign stream_pin_endpoint6_field11 = stream_payload_b34_c0_p6_r0_f11;
assign stream_pin_endpoint6_field12 = stream_payload_b34_c0_p6_r0_f12;
assign stream_pin_endpoint6_field13 = stream_payload_b34_c0_p6_r0_f13;
assign stream_pin_endpoint6_field14 = direct_out_b31000034_c0_s5_use_e0_exclude_c0_s5;
siderix_kernel__tx_ps_control_f19_region_52_op52 u_rr_f19_i0 (
    .clk(clk),
    .rst_n(rst_n),
    .start(operator0_start),
    .done(rr_f19_i0_done),
    .ret(rr_f19_i0_ret),
    .stream_pin_endpoint0_available(stream_pin_endpoint5_available),
    .stream_pin_endpoint0_handshake(stream_pin_endpoint5_handshake),
    .stream_pin_endpoint0_consume(rr_f19_i0_stream_pin_endpoint0_consume),
    .stream_pin_endpoint0_drained(stream_pin_endpoint5_drained),
    .stream_pin_endpoint0_valid(stream_pin_endpoint5_valid),
    .stream_pin_endpoint0_ready(rr_f19_i0_stream_pin_endpoint0_ready),
    .stream_pin_endpoint0_reserved(operator0_endpoint0_reserved),
    .stream_pin_endpoint0_quota(operator0_endpoint0_quota),
    .stream_pin_endpoint0_enqueue(operator0_endpoint0_enqueue),
    .stream_pin_endpoint0_release(operator0_endpoint0_release),
    .stream_pin_endpoint0_publication(rr_f19_i0_stream_pin_endpoint0_publication),
    .stream_pin_endpoint0_offer_credit(stream_pin_endpoint5_offer_credit),
    .stream_pin_endpoint0_field0(operator0_endpoint0_field0)
);
wire direct_out_b31000016_c1_s1_use_e1_exclude_c1_s1 = ($signed(32'd0) < $signed(bank_85_p1_rdata));
assign direct_out_b31000016_c1_s2_use_e1_exclude_c1_s2 = (lreg_b31000016_c0_s14_14 & direct_out_b31000016_c1_s1_use_e1_exclude_c1_s1);
assign blk31000001_c0_branch_use_e0 = arch_r4105;
assign direct_out_b31000002_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4102};
assign direct_out_b31000002_c0_s1_use_e0_exclude_c0_s1 = {{6{1'b0}}, arch_r4098};
wire direct_out_b31000002_c0_s3_use_e0_exclude_c0_s3 = (!arch_r4099);
assign direct_out_b31000002_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b31000002_c0_s3_use_e0_exclude_c0_s3 ? arch_r4098 : {{1{1'b0}}, direct_out_b31000002_c0_s2_use_e0_exclude_c0_s2});
assign direct_out_b31000002_c0_s7_use_e0_exclude_c0_s7 = (arch_r4099 ^ direct_out_b31000002_c0_s5_use_e0_exclude_c0_s5);
assign direct_out_b31000002_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b31000002_c0_s9_use_e0_exclude_c0_s9 & arch_r4098);
assign direct_out_b31000003_c0_s1_use_e0_exclude_c0_s1 = {{31{1'b0}}, arch_r4107};
assign blk31000003_c0_branch_use_e0 = (!stream_capture_b3_c0_p3_offer_credit);
assign direct_out_b31000004_c0_s0_use_e0_exclude_c0_s0 = ({{2{1'b0}}, arch_r4107} << 2);
wire [1:0] direct_out_b31000004_c0_s5_use_e0_exclude_c0_s5 = (arch_r4108 | arch_r4098);
assign initial_r4128_read = (blk31000006_r0_first ? 32'd0 : arch_r4128);
assign blk31000009_c0_branch_use_e0 = (!arch_r4164);
assign initial_r4113_read = (blk31000006_r0_first ? arch_r4096 : arch_r4113);
assign initial_r4114_read = (blk31000006_r0_first ? arch_r4110 : arch_r4114);
assign initial_r4115_read = (blk31000006_r0_first ? arch_r4099 : arch_r4115);
assign initial_r4116_read = (blk31000006_r0_first ? arch_r4100 : arch_r4116);
wire [7:0] initial_r4117_read = (blk31000006_r0_first ? arch_r4101 : arch_r4117);
assign initial_r4118_read = (blk31000006_r0_first ? arch_r4102 : arch_r4118);
assign initial_r4119_read = (blk31000006_r0_first ? arch_r4103 : arch_r4119);
wire initial_r4120_read = (blk31000006_r0_first ? arch_r4111 : arch_r4120);
assign blk31000010_c0_branch_use_e0 = ($unsigned(arch_r4153) == $unsigned(32'd4294967295));
assign blk31000011_c1_branch_use_e1 = (!stream_capture_b11_c1_p0_present);
assign blk31000012_c0_branch_use_e0 = ($unsigned(arch_r4167) == $unsigned(32'd3));
assign blk31000013_c0_branch_use_e0 = ($unsigned(arch_r4167) == $unsigned(32'd4));
assign blk31000014_c0_branch_use_e0 = ($unsigned(arch_r4167) == $unsigned(32'd5));
assign blk31000015_c0_branch_use_e0 = (!arch_r4234);
assign blk31000016_r0_c1_commit = (blk31000016_r0_c1_active & stream_capture_b16_c1_p4_ready_r0);
wire blk31000016_r0_step = (blk31000016_r0_live & ((!blk31000016_r0_c1_active) | stream_capture_b16_c1_p4_ready_r0));
assign direct_out_b31000016_c0_s1_use_e0_exclude_c0_s1 = (!arch_r4238);
assign direct_out_b31000016_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{31{1'b0}}, arch_r4104}) != $unsigned(32'd1));
assign direct_out_b31000016_c0_s4_use_e0_exclude_c0_s4 = {{6{1'b0}}, arch_r4233};
assign direct_out_b31000016_c0_s9_use_e0_exclude_c0_s9 = ($signed(32'd0) < $signed(bank_85_p1_rdata));
assign direct_out_b31000016_c0_s11_use_e0_exclude_c0_s11 = arch_r4104;
assign direct_out_b31000016_c0_s13_use_e0_exclude_c0_s13 = arch_r4233[0];
assign blk31000016_c1_branch_use_e1 = arch_r4406;
assign blk31000018_c0_branch_use_e0 = (!arch_r4235);
assign blk31000021_r0_c0_commit = (blk31000021_r0_c0_active & operator0_body_can_start);
assign blk31000021_r0_c1_commit = (blk31000021_r0_c1_active & operator0_r0_complete_level);
wire blk31000021_r0_step = ((blk31000021_r0_live & ((!blk31000021_r0_c0_active) | operator0_body_can_start)) & ((!blk31000021_r0_c1_active) | operator0_r0_complete_level));
assign direct_out_b31000024_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4169};
assign direct_out_b31000024_c0_s1_use_e0_exclude_c0_s1 = (arch_r4233 & 2'd2);
assign direct_out_b31000024_c0_s3_use_e0_exclude_c0_s3 = arch_r4233[0];
assign direct_out_b31000024_c0_s8_use_e0_exclude_c0_s8 = (!(|bank_85_p1_rdata));
wire direct_out_b31000024_c1_s1_use_e1_exclude_c1_s1 = (!(|bank_85_p1_rdata));
wire direct_out_b31000024_c1_s2_use_e1_exclude_c1_s2 = (lreg_b31000024_c0_s4_4 | direct_out_b31000024_c1_s1_use_e1_exclude_c1_s1);
wire direct_out_b31000024_c1_s3_use_e1_exclude_c1_s3 = (lreg_b31000024_c0_s9_9 & direct_out_b31000024_c1_s2_use_e1_exclude_c1_s2);
assign direct_out_b31000024_c1_s4_use_e1_exclude_c1_s4 = (lreg_b31000024_c0_s6_6 & direct_out_b31000024_c1_s3_use_e1_exclude_c1_s3);
assign direct_out_b31000025_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4237};
assign direct_out_b31000027_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4169};
assign direct_out_b31000027_c0_s3_use_e0_exclude_c0_s3 = ({{31{1'b0}}, arch_r4168} | {{31{1'b0}}, arch_r4170});
assign direct_out_b31000028_c0_s0_use_e0_exclude_c0_s0 = (!arch_r4234);
assign direct_out_b31000028_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b31000028_c0_s1_use_e0_exclude_c0_s1 & arch_r4233);
assign direct_out_b31000029_c0_s0_use_e0_exclude_c0_s0 = ({{2{1'b0}}, arch_r4234} << 2);
assign blk31000029_c0_branch_use_e0 = ($signed(bank_85_p1_rdata) < $signed(32'd1));
assign blk31000030_c0_branch_use_e0 = (!arch_r4234);
wire [15:0] direct_out_b31000031_c0_s8_use_e0_exclude_c0_s8 = ({{8{1'b0}}, mem_ld_k36_p4_w8u} << 8);
assign direct_out_b31000031_c0_s10_use_e0_exclude_c0_s10 = ({{16{1'b0}}, mem_ld_k36_p5_w8u} << 16);
assign direct_out_b31000031_c0_s12_use_e0_exclude_c0_s12 = ({{24{1'b0}}, mem_ld_k36_p6_w8u} << 24);
assign direct_out_b31000031_c0_s13_use_e0_exclude_c0_s13 = ({{24{1'b0}}, mem_ld_k36_p3_w8u} | {{16{1'b0}}, direct_out_b31000031_c0_s8_use_e0_exclude_c0_s8});
wire [15:0] direct_out_b31000032_c0_s8_use_e0_exclude_c0_s8 = ({{8{1'b0}}, mem_ld_k36_p9_w8u} << 8);
assign direct_out_b31000032_c0_s10_use_e0_exclude_c0_s10 = ({{16{1'b0}}, mem_ld_k36_p10_w8u} << 16);
assign direct_out_b31000032_c0_s12_use_e0_exclude_c0_s12 = ({{24{1'b0}}, mem_ld_k36_p11_w8u} << 24);
assign direct_out_b31000032_c0_s13_use_e0_exclude_c0_s13 = ({{24{1'b0}}, mem_ld_k36_p8_w8u} | {{16{1'b0}}, direct_out_b31000032_c0_s8_use_e0_exclude_c0_s8});
wire [2:0] direct_out_b31000033_c0_s1_use_e0_exclude_c0_s1 = (arch_r4457 | 3'd1);
wire [2:0] direct_out_b31000033_c0_s2_use_e0_exclude_c0_s2 = (arch_r4457 | 3'd2);
wire direct_out_b31000033_c0_s3_use_e0_exclude_c0_s3 = arch_r4197[0];
wire [1:0] direct_out_b31000034_c0_s2_use_e0_exclude_c0_s2 = arch_r4208[1:0];
assign direct_out_b31000034_c0_s3_use_e0_exclude_c0_s3 = {{29{1'b0}}, arch_r4208};
assign direct_out_b31000034_c0_s4_use_e0_exclude_c0_s4 = {{1{1'b0}}, arch_r4212[30:0]};
assign direct_out_b31000034_c0_s5_use_e0_exclude_c0_s5 = {{31{1'b0}}, arch_r4214};
assign blk31000034_c0_branch_use_e0 = (!stream_capture_b34_c0_p6_offer_credit);
assign blk31000035_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4514}) == $unsigned(32'd1));
assign blk31000036_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4514}) == $unsigned(32'd2));
assign initial_r4124_read = (blk31000006_r0_first ? 5'd0 : arch_r4124);
wire [31:0] store_b40_c0_s2_payload_use_e0 = arch_r4153;
assign blk31000040_c0_branch_use_e0 = (!(|arch_r4153));
assign direct_out_b31000041_c0_s1_use_e0_exclude_c0_s1 = (1'd0 - arch_r4333);
assign initial_r4126_read = (blk31000006_r0_first ? 6'd0 : arch_r4126);
wire [31:0] store_b41_c0_s5_payload_use_e0 = arch_r4154;
assign direct_out_b31000041_c0_s20_use_e0_exclude_c0_s20 = arch_r4162[7:0];
assign direct_out_b31000041_c0_s22_use_e0_exclude_c0_s22 = (arch_r4162 >> 8);
assign initial_r4125_read = (blk31000006_r0_first ? 3'd0 : arch_r4125);
assign direct_out_b31000041_c0_s26_use_e0_exclude_c0_s26 = (arch_r4162 >> 16);
assign direct_out_b31000041_c0_s30_use_e0_exclude_c0_s30 = (arch_r4162 >> 24);
assign direct_out_b31000041_c0_s33_use_e0_exclude_c0_s33 = (|arch_r4163);
wire [31:0] store_b41_c1_s0_payload_use_e1 = arch_r4155;
wire [31:0] store_b41_c2_s0_payload_use_e2 = arch_r4156;
wire [31:0] store_b41_c3_s0_payload_use_e3 = arch_r4157;
wire [31:0] store_b41_c4_s0_payload_use_e4 = arch_r4158;
wire [31:0] store_b41_c5_s0_payload_use_e5 = arch_r4159;
wire [31:0] store_b41_c6_s0_payload_use_e6 = arch_r4160;
wire [31:0] store_b41_c7_s0_payload_use_e7 = arch_r4161;
wire direct_out_b31000042_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(bank_85_p1_rdata) == $unsigned(32'd15));
assign direct_out_b31000042_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b31000042_c0_s2_use_e0_exclude_c0_s2 ? 3'd6 : bank_85_p1_rdata[2:0]);
wire [7:0] direct_out_b31000042_c1_s0_use_e1_exclude_c1_s0 = (lreg_b31000042_c0_s15_15 + 8'd6);
assign initial_r4122_read = (blk31000006_r0_first ? 1'd0 : arch_r4122);
assign initial_r4127_read = (blk31000006_r0_first ? 1'd0 : arch_r4127);
assign direct_out_b31000043_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{31{1'b0}}, arch_r4104}) == $unsigned({{31{1'b0}}, initial_r4127_read}));
assign initial_r4121_read = (blk31000006_r0_first ? 32'd4 : arch_r4121);
assign initial_r4123_read = (blk31000006_r0_first ? 1'd0 : arch_r4123);
assign stream_capture_b11_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake)))) & blk31000011_r0_c0_active) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b7_c1_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
wire input_capture_p1_next_owner = (((!(input_capture_p1_owner_q & (endpoint1_ready & (!endpoint1_handshake)))) & blk31000007_r0_c0_active) ? 1'd0 : input_capture_p1_owner_q);
assign stream_capture_b8_c1_p2_take_r0 = (endpoint2_handshake & (!input_capture_p2_owner_q));
wire input_capture_p2_next_owner = (((!(input_capture_p2_owner_q & (endpoint2_ready & (!endpoint2_handshake)))) & blk31000008_r0_c0_active) ? 1'd0 : input_capture_p2_owner_q);
assign stream_enqueue_p5_field0 = (operator0_endpoint0_enqueue ? operator0_endpoint0_field0 : (blk31000023_r0_c0_commit ? 32'd3 : 32'd2));
assign endpoint5_quota = (((blk31000020_r0_live ? 2'd1 : 2'd0) | (blk31000023_r0_live ? 2'd1 : 2'd0)) + {{1{1'b0}}, operator0_endpoint0_quota});
assign endpoint5_enqueue = ((blk31000020_r0_c0_commit | blk31000023_r0_c0_commit) | operator0_endpoint0_enqueue);
assign stream_payload_b34_c0_p6_r0_f1 = arch_r4209;
assign stream_payload_b34_c0_p6_r0_f2 = arch_r4210;
assign stream_payload_b34_c0_p6_r0_f3 = arch_r4211;
assign stream_payload_b34_c0_p6_r0_f5 = arch_r4215;
assign stream_payload_b34_c0_p6_r0_f6 = arch_r4216;
assign stream_payload_b34_c0_p6_r0_f7 = arch_r4217;
assign stream_payload_b34_c0_p6_r0_f8 = arch_r4218;
assign stream_payload_b34_c0_p6_r0_f9 = arch_r4219;
assign stream_payload_b34_c0_p6_r0_f10 = arch_r4220;
assign stream_payload_b34_c0_p6_r0_f11 = arch_r4221;
assign stream_payload_b34_c0_p6_r0_f12 = arch_r4222;
assign stream_payload_b34_c0_p6_r0_f13 = arch_r4213;
assign operator0_start = (operator0_request & operator0_body_can_start);
assign operator0_body_complete = (rr_f19_i0_done & operator0_body_used_q);
assign operator0_body_can_start = (($unsigned(operator0_body_used_q) < $unsigned(1'd1)) | rr_f19_i0_done);
assign operator0_r0_complete_level = ((rr_f19_i0_done & operator0_body_used_q) | operator0_r0_complete_q);
always @(posedge clk) begin
    if (!rst_n) scope_reset_n_q <= 1'd0;
    else scope_reset_n_q <= rst_n;
    if (!scope_reset_n_q) bank85_reset_ready_q <= 1'd0;
    else bank85_reset_ready_q <= (bank85_reset_ready_q | ($unsigned(bank85_reset_cycle_q) == $unsigned(4'd7)));
    if (!scope_reset_n_q) bank85_reset_cycle_q <= 4'd0;
    else bank85_reset_cycle_q <= (bank85_reset_ready_q ? bank85_reset_cycle_q : (bank85_reset_cycle_q + 4'd1));
    if (!scope_reset_n_q) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!scope_reset_n_q) blk31000000_r0_token_q <= 1'd0;
    else blk31000000_r0_token_q <= ((blk31000000_r0_token_q & (!blk31000000_r0_live)) | (control_pin_launch_level & (!launch_seen_q)));
    if (!scope_reset_n_q) blk31000001_r0_token_q <= 1'd0;
    else blk31000001_r0_token_q <= ((blk31000000_r0_live | blk31000037_r0_live) | (blk31000001_r0_token_q & (!(blk31000001_r0_take_0 | blk31000001_r0_take_1))));
    if (!scope_reset_n_q) blk31000002_r0_token_q <= 1'd0;
    else blk31000002_r0_token_q <= (blk31000001_r0_take_1 | (blk31000002_r0_token_q & (!(blk31000002_r0_take_0 | blk31000002_r0_take_1))));
    if (!scope_reset_n_q) blk31000003_r0_token_q <= 1'd0;
    else blk31000003_r0_token_q <= (blk31000002_r0_take_1 | (blk31000003_r0_token_q & (!(blk31000003_r0_take_0 | blk31000003_r0_take_1))));
    if (!scope_reset_n_q) blk31000004_r0_token_q <= 1'd0;
    else blk31000004_r0_token_q <= (blk31000003_r0_take_1 | (blk31000004_r0_token_q & (!blk31000004_r0_c3_active)));
    if (!scope_reset_n_q) blk31000005_r0_token_q <= 1'd0;
    else blk31000005_r0_token_q <= ((((blk31000001_r0_take_0 | blk31000002_r0_take_0) | blk31000003_r0_take_0) | blk31000004_r0_c3_active) | (blk31000005_r0_token_q & (!blk31000005_r0_live)));
    if (!scope_reset_n_q) blk31000006_r0_first_q <= 1'd1;
    else blk31000006_r0_first_q <= ((blk31000006_r0_first_q | blk31000005_r0_live) & (!blk31000044_r0_take_1));
    if (!scope_reset_n_q) blk31000006_r0_token_q <= 1'd0;
    else blk31000006_r0_token_q <= ((blk31000005_r0_live | blk31000044_r0_take_1) | (blk31000006_r0_token_q & (!(blk31000006_r0_take_0 | blk31000006_r0_take_1))));
    if (!scope_reset_n_q) blk31000007_r0_token_q <= 1'd0;
    else blk31000007_r0_token_q <= (blk31000006_r0_take_1 | (blk31000007_r0_token_q & (!blk31000007_r0_c2_active)));
    if (!scope_reset_n_q) blk31000008_r0_token_q <= 1'd0;
    else blk31000008_r0_token_q <= (blk31000006_r0_take_0 | (blk31000008_r0_token_q & (!blk31000008_r0_c2_active)));
    if (!scope_reset_n_q) blk31000009_r0_token_q <= 1'd0;
    else blk31000009_r0_token_q <= ((blk31000007_r0_c2_active | blk31000008_r0_c2_active) | (blk31000009_r0_token_q & (!(blk31000009_r0_take_0 | blk31000009_r0_take_1))));
    if (!scope_reset_n_q) blk31000010_r0_token_q <= 1'd0;
    else blk31000010_r0_token_q <= (blk31000009_r0_take_1 | (blk31000010_r0_token_q & (!(blk31000010_r0_take_0 | blk31000010_r0_take_1))));
    if (!scope_reset_n_q) blk31000011_r0_token_q <= 1'd0;
    else blk31000011_r0_token_q <= (blk31000044_r0_take_0 | (blk31000011_r0_token_q & (!(blk31000011_r0_take_0 | blk31000011_r0_take_1))));
    if (!scope_reset_n_q) blk31000012_r0_token_q <= 1'd0;
    else blk31000012_r0_token_q <= (blk31000011_r0_take_1 | (blk31000012_r0_token_q & (!(blk31000012_r0_take_0 | blk31000012_r0_take_1))));
    if (!scope_reset_n_q) blk31000013_r0_token_q <= 1'd0;
    else blk31000013_r0_token_q <= (blk31000012_r0_take_1 | (blk31000013_r0_token_q & (!(blk31000013_r0_take_0 | blk31000013_r0_take_1))));
    if (!scope_reset_n_q) blk31000014_r0_token_q <= 1'd0;
    else blk31000014_r0_token_q <= (blk31000013_r0_take_1 | (blk31000014_r0_token_q & (!(blk31000014_r0_take_0 | blk31000014_r0_take_1))));
    if (!scope_reset_n_q) blk31000015_r0_token_q <= 1'd0;
    else blk31000015_r0_token_q <= (blk31000014_r0_take_1 | (blk31000015_r0_token_q & (!(blk31000015_r0_take_0 | blk31000015_r0_take_1))));
    if (!scope_reset_n_q) blk31000016_r0_token_q <= 1'd0;
    else blk31000016_r0_token_q <= (blk31000012_r0_take_0 | (blk31000016_r0_token_q & (!(blk31000016_r0_take_0 | blk31000016_r0_take_1))));
    if (!scope_reset_n_q) blk31000018_r0_token_q <= 1'd0;
    else blk31000018_r0_token_q <= (blk31000014_r0_take_0 | (blk31000018_r0_token_q & (!(blk31000018_r0_take_0 | blk31000018_r0_take_1))));
    if (!scope_reset_n_q) blk31000019_r0_token_q <= 1'd0;
    else blk31000019_r0_token_q <= (blk31000015_r0_take_0 | (blk31000019_r0_token_q & (!blk31000019_r0_c0_commit)));
    if (!scope_reset_n_q) blk31000020_r0_token_q <= 1'd0;
    else blk31000020_r0_token_q <= (blk31000015_r0_take_1 | (blk31000020_r0_token_q & (!blk31000020_r0_c0_commit)));
    if (!scope_reset_n_q) blk31000021_r0_token_q <= 1'd0;
    else blk31000021_r0_token_q <= (blk31000016_r0_take_0 | (blk31000021_r0_token_q & (!blk31000021_r0_c1_commit)));
    if (!scope_reset_n_q) blk31000022_r0_token_q <= 1'd0;
    else blk31000022_r0_token_q <= (blk31000018_r0_take_0 | (blk31000022_r0_token_q & (!blk31000022_r0_c0_commit)));
    if (!scope_reset_n_q) blk31000023_r0_token_q <= 1'd0;
    else blk31000023_r0_token_q <= (blk31000018_r0_take_1 | (blk31000023_r0_token_q & (!blk31000023_r0_c0_commit)));
    if (!scope_reset_n_q) blk31000024_r0_token_q <= 1'd0;
    else blk31000024_r0_token_q <= ((((((((blk31000011_r0_take_0 | blk31000013_r0_take_0) | blk31000016_r0_take_1) | blk31000019_r0_c0_commit) | blk31000020_r0_c0_commit) | blk31000021_r0_c1_commit) | blk31000022_r0_c0_commit) | blk31000023_r0_c0_commit) | (blk31000024_r0_token_q & (!(blk31000024_r0_take_0 | blk31000024_r0_take_1))));
    if (!scope_reset_n_q) blk31000025_r0_token_q <= 1'd0;
    else blk31000025_r0_token_q <= (blk31000024_r0_take_1 | (blk31000025_r0_token_q & (!(blk31000025_r0_take_0 | blk31000025_r0_take_1))));
    if (!scope_reset_n_q) blk31000027_r0_token_q <= 1'd0;
    else blk31000027_r0_token_q <= (blk31000025_r0_take_0 | (blk31000027_r0_token_q & (!(blk31000027_r0_take_0 | blk31000027_r0_take_1))));
    if (!scope_reset_n_q) blk31000028_r0_token_q <= 1'd0;
    else blk31000028_r0_token_q <= (blk31000027_r0_take_1 | (blk31000028_r0_token_q & (!(blk31000028_r0_take_0 | blk31000028_r0_take_1))));
    if (!scope_reset_n_q) blk31000029_r0_token_q <= 1'd0;
    else blk31000029_r0_token_q <= (blk31000028_r0_take_1 | (blk31000029_r0_token_q & (!(blk31000029_r0_take_0 | blk31000029_r0_take_1))));
    if (!scope_reset_n_q) blk31000030_r0_token_q <= 1'd0;
    else blk31000030_r0_token_q <= (blk31000029_r0_take_1 | (blk31000030_r0_token_q & (!(blk31000030_r0_take_0 | blk31000030_r0_take_1))));
    if (!scope_reset_n_q) blk31000031_r0_token_q <= 1'd0;
    else blk31000031_r0_token_q <= (blk31000030_r0_take_1 | (blk31000031_r0_token_q & (!blk31000031_r0_c7_active)));
    if (!scope_reset_n_q) blk31000032_r0_token_q <= 1'd0;
    else blk31000032_r0_token_q <= (blk31000030_r0_take_0 | (blk31000032_r0_token_q & (!blk31000032_r0_c7_active)));
    if (!scope_reset_n_q) blk31000033_r0_token_q <= 1'd0;
    else blk31000033_r0_token_q <= ((blk31000031_r0_c7_active | blk31000032_r0_c7_active) | (blk31000033_r0_token_q & (!blk31000033_r0_c2_active)));
    if (!scope_reset_n_q) blk31000034_r0_token_q <= 1'd0;
    else blk31000034_r0_token_q <= (((blk31000024_r0_take_0 | blk31000025_r0_take_1) | blk31000033_r0_c2_active) | (blk31000034_r0_token_q & (!(blk31000034_r0_take_0 | blk31000034_r0_take_1))));
    if (!scope_reset_n_q) blk31000035_r0_token_q <= 1'd0;
    else blk31000035_r0_token_q <= (blk31000034_r0_take_1 | (blk31000035_r0_token_q & (!(blk31000035_r0_take_0 | blk31000035_r0_take_1))));
    if (!scope_reset_n_q) blk31000036_r0_token_q <= 1'd0;
    else blk31000036_r0_token_q <= (blk31000035_r0_take_1 | (blk31000036_r0_token_q & (!(blk31000036_r0_take_0 | blk31000036_r0_take_1))));
    if (!scope_reset_n_q) blk31000037_r0_token_q <= 1'd0;
    else blk31000037_r0_token_q <= (((((((blk31000027_r0_take_0 | blk31000028_r0_take_0) | blk31000029_r0_take_0) | blk31000034_r0_take_0) | blk31000035_r0_take_0) | blk31000036_r0_take_1) | blk31000039_r0_live) | (blk31000037_r0_token_q & (!blk31000037_r0_live)));
    if (!scope_reset_n_q) blk31000039_r0_token_q <= 1'd0;
    else blk31000039_r0_token_q <= (blk31000036_r0_take_0 | (blk31000039_r0_token_q & (!blk31000039_r0_live)));
    if (!scope_reset_n_q) blk31000040_r0_token_q <= 1'd0;
    else blk31000040_r0_token_q <= (blk31000010_r0_take_1 | (blk31000040_r0_token_q & (!(blk31000040_r0_take_0 | blk31000040_r0_take_1))));
    if (!scope_reset_n_q) blk31000041_r0_token_q <= 1'd0;
    else blk31000041_r0_token_q <= (blk31000040_r0_take_1 | (blk31000041_r0_token_q & (!blk31000041_r0_c7_active)));
    if (!scope_reset_n_q) blk31000042_r0_token_q <= 1'd0;
    else blk31000042_r0_token_q <= (blk31000040_r0_take_0 | (blk31000042_r0_token_q & (!blk31000042_r0_c1_active)));
    if (!scope_reset_n_q) blk31000043_r0_token_q <= 1'd0;
    else blk31000043_r0_token_q <= (blk31000010_r0_take_0 | (blk31000043_r0_token_q & (!blk31000043_r0_live)));
    if (!scope_reset_n_q) blk31000044_r0_token_q <= 1'd0;
    else blk31000044_r0_token_q <= ((((blk31000009_r0_take_0 | blk31000041_r0_c7_active) | blk31000042_r0_c1_active) | blk31000043_r0_live) | (blk31000044_r0_token_q & (!(blk31000044_r0_take_0 | blk31000044_r0_take_1))));
    if (!scope_reset_n_q) stream_capture_b11_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b11_c1_p0_full_r0 <= ((stream_capture_b11_c1_p0_full_r0 | stream_capture_b11_c1_p0_take_r0) & (!blk31000011_r0_c1_active));
    if (!scope_reset_n_q) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!scope_reset_n_q) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake))) | blk31000011_r0_c0_active);
    if (!scope_reset_n_q) stream_capture_b7_c1_p1_full_r0 <= 1'd0;
    else stream_capture_b7_c1_p1_full_r0 <= ((stream_capture_b7_c1_p1_full_r0 | stream_capture_b7_c1_p1_take_r0) & (!blk31000007_r0_c1_active));
    if (!scope_reset_n_q) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!scope_reset_n_q) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((input_capture_p1_owner_q & (endpoint1_ready & (!endpoint1_handshake))) | blk31000007_r0_c0_active);
    if (!scope_reset_n_q) stream_capture_b8_c1_p2_full_r0 <= 1'd0;
    else stream_capture_b8_c1_p2_full_r0 <= ((stream_capture_b8_c1_p2_full_r0 | stream_capture_b8_c1_p2_take_r0) & (!blk31000008_r0_c1_active));
    if (!scope_reset_n_q) input_capture_p2_owner_q <= 1'd0;
    else input_capture_p2_owner_q <= input_capture_p2_next_owner;
    if (!scope_reset_n_q) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ((input_capture_p2_owner_q & (endpoint2_ready & (!endpoint2_handshake))) | blk31000008_r0_c0_active);
    if (!scope_reset_n_q) scalar_stage_r0 <= 3'd0;
    else scalar_stage_r0 <= ((((((((((((blk31000004_r0_reset | blk31000007_r0_reset) | blk31000008_r0_reset) | blk31000011_r0_reset) | blk31000016_r0_reset) | blk31000021_r0_reset) | blk31000024_r0_reset) | blk31000031_r0_reset) | blk31000032_r0_reset) | blk31000033_r0_reset) | blk31000041_r0_reset) | blk31000042_r0_reset) ? 3'd0 : (((((((((((((blk31000004_r0_live & (blk31000004_r0_live & (!blk31000004_r0_c3_active))) | (blk31000007_r0_live & (blk31000007_r0_live & (!blk31000007_r0_c2_active)))) | (blk31000008_r0_live & (blk31000008_r0_live & (!blk31000008_r0_c2_active)))) | (blk31000011_r0_live & (blk31000011_r0_live & (!blk31000011_r0_c1_active)))) | (blk31000016_r0_live & (blk31000016_r0_step & (!blk31000016_r0_c1_active)))) | (blk31000021_r0_live & (blk31000021_r0_step & (!blk31000021_r0_c1_active)))) | (blk31000024_r0_live & (blk31000024_r0_live & (!blk31000024_r0_c1_active)))) | (blk31000031_r0_live & (blk31000031_r0_live & (!blk31000031_r0_c7_active)))) | (blk31000032_r0_live & (blk31000032_r0_live & (!blk31000032_r0_c7_active)))) | (blk31000033_r0_live & (blk31000033_r0_live & (!blk31000033_r0_c2_active)))) | (blk31000041_r0_live & (blk31000041_r0_live & (!blk31000041_r0_c7_active)))) | (blk31000042_r0_live & (blk31000042_r0_live & (!blk31000042_r0_c1_active)))) ? (scalar_stage_r0 + 3'd1) : scalar_stage_r0));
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
    else operator0_r0_complete_q <= (blk31000016_r0_take_0 ? (operator0_start & operator0_body_complete) : (operator0_body_complete | (operator0_r0_complete_q & (!operator0_start))));
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned((({{1{1'b0}}, (blk31000016_r0_c1_commit & direct_out_b31000016_c1_s2_use_e1_exclude_c1_s2)} + {{1{1'b0}}, blk31000019_r0_c0_commit}) + {{1{1'b0}}, blk31000022_r0_c0_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p4_one_writer");
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, blk31000020_r0_c0_commit} + {{1{1'b0}}, blk31000023_r0_c0_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p5_one_writer");
end
`endif
`endif
// Asynchronous local-memory load data

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk31000000_c0_s0_bank36_en = (blk31000000_r0_live && blk31000000_commit[0]);
wire [3:0] memory_commands_blk31000000_c0_s0_bank36_addr = (4'sd4 & 4'hf);
wire [0:0] memory_commands_blk31000000_c0_s1_bank36_en = (blk31000000_r0_live && blk31000000_commit[0]);
wire [3:0] memory_commands_blk31000000_c0_s1_bank36_addr = (5'sd9 & 4'hf);
wire [0:0] memory_commands_blk31000004_c0_s4_bank85_en = (blk31000004_r0_live && blk31000004_commit[0]);
wire [0:0] memory_commands_blk31000004_c1_s0_bank85_en = (blk31000004_r0_live && blk31000004_commit[1]);
wire [2:0] memory_commands_blk31000004_c1_s0_bank85_addr = lreg_b31000004_c0_s1_1;
wire [0:0] memory_commands_blk31000004_c2_s0_bank85_en = (blk31000004_r0_live && blk31000004_commit[2]);
wire [2:0] memory_commands_blk31000004_c2_s0_bank85_addr = lreg_b31000004_c0_s2_2;
wire [0:0] memory_commands_blk31000004_c3_s0_bank85_en = (blk31000004_r0_live && blk31000004_commit[3]);
wire [2:0] memory_commands_blk31000004_c3_s0_bank85_addr = lreg_b31000004_c0_s3_3;
wire [0:0] memory_commands_blk31000016_c0_s8_bank85_en = (blk31000016_r0_live && blk31000016_commit[0]);
wire [0:0] memory_commands_blk31000016_c1_s0_bank85_en = (blk31000016_r0_live && blk31000016_commit[1]);
wire [0:0] memory_commands_blk31000024_c0_s7_bank85_en = (blk31000024_r0_live && blk31000024_commit[0]);
wire [0:0] memory_commands_blk31000024_c1_s0_bank85_en = (blk31000024_r0_live && blk31000024_commit[1]);
wire [0:0] memory_commands_blk31000029_c0_s2_bank85_en = (blk31000029_r0_live && blk31000029_commit[0]);
wire [0:0] memory_commands_blk31000031_c0_s0_bank36_en = (blk31000031_r0_live && blk31000031_commit[0]);
wire [0:0] memory_commands_blk31000031_c0_s1_bank97_en = (blk31000031_r0_live && blk31000031_commit[0]);
wire [0:0] memory_commands_blk31000031_c0_s2_bank36_en = (blk31000031_r0_live && blk31000031_commit[0]);
wire [0:0] memory_commands_blk31000031_c0_s3_bank36_en = (blk31000031_r0_live && blk31000031_commit[0]);
wire [0:0] memory_commands_blk31000031_c0_s4_bank36_en = (blk31000031_r0_live && blk31000031_commit[0]);
wire [0:0] memory_commands_blk31000031_c0_s5_bank36_en = (blk31000031_r0_live && blk31000031_commit[0]);
wire [0:0] memory_commands_blk31000031_c1_s0_bank97_en = (blk31000031_r0_live && blk31000031_commit[1]);
wire [0:0] memory_commands_blk31000031_c2_s0_bank97_en = (blk31000031_r0_live && blk31000031_commit[2]);
wire [0:0] memory_commands_blk31000031_c3_s0_bank97_en = (blk31000031_r0_live && blk31000031_commit[3]);
wire [0:0] memory_commands_blk31000031_c4_s0_bank97_en = (blk31000031_r0_live && blk31000031_commit[4]);
wire [0:0] memory_commands_blk31000031_c5_s0_bank97_en = (blk31000031_r0_live && blk31000031_commit[5]);
wire [0:0] memory_commands_blk31000031_c6_s0_bank97_en = (blk31000031_r0_live && blk31000031_commit[6]);
wire [0:0] memory_commands_blk31000031_c7_s0_bank97_en = (blk31000031_r0_live && blk31000031_commit[7]);
wire [0:0] memory_commands_blk31000032_c0_s0_bank36_en = (blk31000032_r0_live && blk31000032_commit[0]);
wire [0:0] memory_commands_blk31000032_c0_s1_bank97_en = (blk31000032_r0_live && blk31000032_commit[0]);
wire [0:0] memory_commands_blk31000032_c0_s2_bank36_en = (blk31000032_r0_live && blk31000032_commit[0]);
wire [0:0] memory_commands_blk31000032_c0_s3_bank36_en = (blk31000032_r0_live && blk31000032_commit[0]);
wire [0:0] memory_commands_blk31000032_c0_s4_bank36_en = (blk31000032_r0_live && blk31000032_commit[0]);
wire [0:0] memory_commands_blk31000032_c0_s5_bank36_en = (blk31000032_r0_live && blk31000032_commit[0]);
wire [0:0] memory_commands_blk31000032_c1_s0_bank97_en = (blk31000032_r0_live && blk31000032_commit[1]);
wire [0:0] memory_commands_blk31000032_c2_s0_bank97_en = (blk31000032_r0_live && blk31000032_commit[2]);
wire [0:0] memory_commands_blk31000032_c3_s0_bank97_en = (blk31000032_r0_live && blk31000032_commit[3]);
wire [0:0] memory_commands_blk31000032_c4_s0_bank97_en = (blk31000032_r0_live && blk31000032_commit[4]);
wire [0:0] memory_commands_blk31000032_c5_s0_bank97_en = (blk31000032_r0_live && blk31000032_commit[5]);
wire [0:0] memory_commands_blk31000032_c6_s0_bank97_en = (blk31000032_r0_live && blk31000032_commit[6]);
wire [0:0] memory_commands_blk31000032_c7_s0_bank97_en = (blk31000032_r0_live && blk31000032_commit[7]);
wire [0:0] memory_commands_blk31000033_c0_s0_bank85_en = (blk31000033_r0_live && blk31000033_commit[0]);
wire [0:0] memory_commands_blk31000033_c1_s0_bank85_en = (blk31000033_r0_live && blk31000033_commit[1]);
wire [2:0] memory_commands_blk31000033_c1_s0_bank85_addr = lreg_b31000033_c0_s1_1;
wire [0:0] memory_commands_blk31000033_c2_s0_bank85_en = (blk31000033_r0_live && blk31000033_commit[2]);
wire [2:0] memory_commands_blk31000033_c2_s0_bank85_addr = lreg_b31000033_c0_s2_2;
wire [0:0] memory_commands_blk31000040_c0_s2_bank85_en = (blk31000040_r0_live && blk31000040_commit[0]);
wire [0:0] memory_commands_blk31000041_c0_s5_bank97_en = (blk31000041_r0_live && blk31000041_commit[0]);
wire [0:0] memory_commands_blk31000041_c0_s21_bank36_en = (blk31000041_r0_live && blk31000041_commit[0]);
wire [3:0] memory_commands_blk31000041_c0_s21_bank36_addr = (initial_r4125_read & 4'hf);
wire [0:0] memory_commands_blk31000041_c0_s25_bank36_en = (blk31000041_r0_live && blk31000041_commit[0]);
wire [3:0] memory_commands_blk31000041_c0_s25_bank36_addr = (direct_out_b31000041_c0_s23_use_e0_exclude_c0_s23 & 4'hf);
wire [0:0] memory_commands_blk31000041_c0_s29_bank36_en = (blk31000041_r0_live && blk31000041_commit[0]);
wire [3:0] memory_commands_blk31000041_c0_s29_bank36_addr = (direct_out_b31000041_c0_s27_use_e0_exclude_c0_s27 & 4'hf);
wire [0:0] memory_commands_blk31000041_c0_s32_bank36_en = (blk31000041_r0_live && blk31000041_commit[0]);
wire [0:0] memory_commands_blk31000041_c0_s34_bank36_en = (blk31000041_r0_live && blk31000041_commit[0]);
wire [0:0] memory_commands_blk31000041_c1_s0_bank97_en = (blk31000041_r0_live && blk31000041_commit[1]);
wire [3:0] memory_commands_blk31000041_c1_s0_bank97_addr = lreg_b31000041_c0_s7_7;
wire [0:0] memory_commands_blk31000041_c2_s0_bank97_en = (blk31000041_r0_live && blk31000041_commit[2]);
wire [3:0] memory_commands_blk31000041_c2_s0_bank97_addr = lreg_b31000041_c0_s9_9;
wire [0:0] memory_commands_blk31000041_c3_s0_bank97_en = (blk31000041_r0_live && blk31000041_commit[3]);
wire [3:0] memory_commands_blk31000041_c3_s0_bank97_addr = lreg_b31000041_c0_s11_11;
wire [0:0] memory_commands_blk31000041_c4_s0_bank97_en = (blk31000041_r0_live && blk31000041_commit[4]);
wire [3:0] memory_commands_blk31000041_c4_s0_bank97_addr = lreg_b31000041_c0_s13_13;
wire [0:0] memory_commands_blk31000041_c5_s0_bank97_en = (blk31000041_r0_live && blk31000041_commit[5]);
wire [3:0] memory_commands_blk31000041_c5_s0_bank97_addr = lreg_b31000041_c0_s15_15;
wire [0:0] memory_commands_blk31000041_c6_s0_bank97_en = (blk31000041_r0_live && blk31000041_commit[6]);
wire [3:0] memory_commands_blk31000041_c6_s0_bank97_addr = lreg_b31000041_c0_s17_17;
wire [0:0] memory_commands_blk31000041_c7_s0_bank97_en = (blk31000041_r0_live && blk31000041_commit[7]);
wire [3:0] memory_commands_blk31000041_c7_s0_bank97_addr = lreg_b31000041_c0_s19_19;
wire [0:0] memory_commands_blk31000042_c0_s1_bank85_en = (blk31000042_r0_live && blk31000042_commit[0]);
wire [0:0] memory_commands_blk31000043_c0_s16_bank36_en = (blk31000043_r0_live && blk31000043_commit[0]);
wire [2:0] memory_commands_bank85_p0_address_0_value = (blk31000004_r0_c0_active ? direct_out_b31000004_c0_s0_use_e0_exclude_c0_s0 : memory_commands_blk31000004_c1_s0_bank85_addr);
wire [0:0] memory_commands_bank85_p0_address_0_valid = (blk31000004_r0_c0_active | blk31000004_r0_c1_active);
wire [2:0] memory_commands_bank85_p0_address_1_value = (blk31000004_r0_c2_active ? memory_commands_blk31000004_c2_s0_bank85_addr : memory_commands_blk31000004_c3_s0_bank85_addr);
wire [0:0] memory_commands_bank85_p0_address_1_valid = (blk31000004_r0_c2_active | blk31000004_r0_c3_active);
wire [2:0] memory_commands_bank85_p0_address_2_value = (blk31000040_r0_live ? direct_out_b31000040_c0_s1_use_e0_exclude_c0_s1 : bank85_reset_p0_addr);
wire [2:0] memory_commands_bank85_p0_address_3_value = (memory_commands_bank85_p0_address_0_valid ? memory_commands_bank85_p0_address_0_value : memory_commands_bank85_p0_address_1_value);
wire [0:0] memory_commands_bank85_p0_address_3_valid = (memory_commands_bank85_p0_address_0_valid | memory_commands_bank85_p0_address_1_valid);
wire [2:0] memory_commands_bank85_p0_address_4_value = (memory_commands_bank85_p0_address_3_valid ? memory_commands_bank85_p0_address_3_value : memory_commands_bank85_p0_address_2_value);
wire [31:0] memory_commands_bank85_p0_data_0_value = (blk31000004_r0_c0_active ? 32'd15 : 32'd0);
wire [0:0] memory_commands_bank85_p0_data_0_valid = (blk31000004_r0_c0_active | blk31000004_r0_c1_active);
wire [31:0] memory_commands_bank85_p0_data_1_value = (blk31000004_r0_c2_active ? 32'd0 : 32'd4294967295);
wire [0:0] memory_commands_bank85_p0_data_1_valid = (blk31000004_r0_c2_active | blk31000004_r0_c3_active);
wire [31:0] memory_commands_bank85_p0_data_2_value = (blk31000040_r0_live ? store_b40_c0_s2_payload_use_e0 : 32'd0);
wire [31:0] memory_commands_bank85_p0_data_3_value = (memory_commands_bank85_p0_data_0_valid ? memory_commands_bank85_p0_data_0_value : memory_commands_bank85_p0_data_1_value);
wire [0:0] memory_commands_bank85_p0_data_3_valid = (memory_commands_bank85_p0_data_0_valid | memory_commands_bank85_p0_data_1_valid);
wire [31:0] memory_commands_bank85_p0_data_4_value = (memory_commands_bank85_p0_data_3_valid ? memory_commands_bank85_p0_data_3_value : memory_commands_bank85_p0_data_2_value);
wire [0:0] memory_commands_bank85_p0_en = (((((memory_commands_blk31000004_c0_s4_bank85_en | memory_commands_blk31000004_c1_s0_bank85_en) | memory_commands_blk31000004_c2_s0_bank85_en) | memory_commands_blk31000004_c3_s0_bank85_en) | memory_commands_blk31000040_c0_s2_bank85_en) | bank85_reset_p0_en);
wire [2:0] memory_commands_bank85_p1_address_0_value = (blk31000016_r0_c0_active ? 3'd7 : 3'd3);
wire [0:0] memory_commands_bank85_p1_address_0_valid = (blk31000016_r0_c0_active | blk31000016_r0_c1_active);
wire [2:0] memory_commands_bank85_p1_address_1_value = (blk31000024_r0_c0_active ? 3'd3 : 3'd7);
wire [0:0] memory_commands_bank85_p1_address_1_valid = (blk31000024_r0_c0_active | blk31000024_r0_c1_active);
wire [2:0] memory_commands_bank85_p1_address_2_value = (blk31000029_r0_live ? direct_out_b31000029_c0_s1_use_e0_exclude_c0_s1 : arch_r4457);
wire [0:0] memory_commands_bank85_p1_address_2_valid = (blk31000029_r0_live | blk31000033_r0_c0_active);
wire [2:0] memory_commands_bank85_p1_address_3_value = (blk31000033_r0_c1_active ? memory_commands_blk31000033_c1_s0_bank85_addr : memory_commands_blk31000033_c2_s0_bank85_addr);
wire [0:0] memory_commands_bank85_p1_address_3_valid = (blk31000033_r0_c1_active | blk31000033_r0_c2_active);
wire [2:0] memory_commands_bank85_p1_address_4_value = (memory_commands_bank85_p1_address_0_valid ? memory_commands_bank85_p1_address_0_value : memory_commands_bank85_p1_address_1_value);
wire [0:0] memory_commands_bank85_p1_address_4_valid = (memory_commands_bank85_p1_address_0_valid | memory_commands_bank85_p1_address_1_valid);
wire [2:0] memory_commands_bank85_p1_address_5_value = (memory_commands_bank85_p1_address_2_valid ? memory_commands_bank85_p1_address_2_value : memory_commands_bank85_p1_address_3_value);
wire [0:0] memory_commands_bank85_p1_address_5_valid = (memory_commands_bank85_p1_address_2_valid | memory_commands_bank85_p1_address_3_valid);
wire [2:0] memory_commands_bank85_p1_address_6_value = (memory_commands_bank85_p1_address_4_valid ? memory_commands_bank85_p1_address_4_value : memory_commands_bank85_p1_address_5_value);
wire [0:0] memory_commands_bank85_p1_address_6_valid = (memory_commands_bank85_p1_address_4_valid | memory_commands_bank85_p1_address_5_valid);
wire [2:0] memory_commands_bank85_p1_address_7_value = (memory_commands_bank85_p1_address_6_valid ? memory_commands_bank85_p1_address_6_value : direct_out_b31000042_c0_s0_use_e0_exclude_c0_s0);
wire [0:0] memory_commands_bank85_p1_en = ((((((((memory_commands_blk31000016_c0_s8_bank85_en | memory_commands_blk31000016_c1_s0_bank85_en) | memory_commands_blk31000024_c0_s7_bank85_en) | memory_commands_blk31000024_c1_s0_bank85_en) | memory_commands_blk31000029_c0_s2_bank85_en) | memory_commands_blk31000033_c0_s0_bank85_en) | memory_commands_blk31000033_c1_s0_bank85_en) | memory_commands_blk31000033_c2_s0_bank85_en) | memory_commands_blk31000042_c0_s1_bank85_en);
wire [0:0] memory_commands_bank97_p0_address_enc0_0 = (|{blk31000041_r0_c1_active, blk31000041_r0_c3_active, blk31000041_r0_c5_active, blk31000041_r0_c7_active});
wire [0:0] memory_commands_bank97_p0_address_enc1_1 = (|{blk31000041_r0_c2_active, blk31000041_r0_c3_active, blk31000041_r0_c6_active, blk31000041_r0_c7_active});
wire [0:0] memory_commands_bank97_p0_address_enc2_2 = (|{blk31000041_r0_c4_active, blk31000041_r0_c5_active, blk31000041_r0_c6_active, blk31000041_r0_c7_active});
wire [3:0] memory_commands_bank97_p0_address_bm3 = (memory_commands_bank97_p0_address_enc0_0 ? memory_commands_blk31000041_c1_s0_bank97_addr : direct_out_b31000041_c0_s4_use_e0_exclude_c0_s4);
wire [3:0] memory_commands_bank97_p0_address_bm4 = (memory_commands_bank97_p0_address_enc0_0 ? memory_commands_blk31000041_c3_s0_bank97_addr : memory_commands_blk31000041_c2_s0_bank97_addr);
wire [3:0] memory_commands_bank97_p0_address_bm5 = (memory_commands_bank97_p0_address_enc0_0 ? memory_commands_blk31000041_c5_s0_bank97_addr : memory_commands_blk31000041_c4_s0_bank97_addr);
wire [3:0] memory_commands_bank97_p0_address_bm6 = (memory_commands_bank97_p0_address_enc0_0 ? memory_commands_blk31000041_c7_s0_bank97_addr : memory_commands_blk31000041_c6_s0_bank97_addr);
wire [3:0] memory_commands_bank97_p0_address_bm7 = (memory_commands_bank97_p0_address_enc1_1 ? memory_commands_bank97_p0_address_bm4 : memory_commands_bank97_p0_address_bm3);
wire [3:0] memory_commands_bank97_p0_address_bm8 = (memory_commands_bank97_p0_address_enc1_1 ? memory_commands_bank97_p0_address_bm6 : memory_commands_bank97_p0_address_bm5);
wire [3:0] memory_commands_bank97_p0_address_bm9 = (memory_commands_bank97_p0_address_enc2_2 ? memory_commands_bank97_p0_address_bm8 : memory_commands_bank97_p0_address_bm7);
wire [0:0] memory_commands_bank97_p0_data_enc0_0 = (|{blk31000041_r0_c1_active, blk31000041_r0_c3_active, blk31000041_r0_c5_active, blk31000041_r0_c7_active});
wire [0:0] memory_commands_bank97_p0_data_enc1_1 = (|{blk31000041_r0_c2_active, blk31000041_r0_c3_active, blk31000041_r0_c6_active, blk31000041_r0_c7_active});
wire [0:0] memory_commands_bank97_p0_data_enc2_2 = (|{blk31000041_r0_c4_active, blk31000041_r0_c5_active, blk31000041_r0_c6_active, blk31000041_r0_c7_active});
wire [31:0] memory_commands_bank97_p0_data_bm3 = (memory_commands_bank97_p0_data_enc0_0 ? store_b41_c1_s0_payload_use_e1 : store_b41_c0_s5_payload_use_e0);
wire [31:0] memory_commands_bank97_p0_data_bm4 = (memory_commands_bank97_p0_data_enc0_0 ? store_b41_c3_s0_payload_use_e3 : store_b41_c2_s0_payload_use_e2);
wire [31:0] memory_commands_bank97_p0_data_bm5 = (memory_commands_bank97_p0_data_enc0_0 ? store_b41_c5_s0_payload_use_e5 : store_b41_c4_s0_payload_use_e4);
wire [31:0] memory_commands_bank97_p0_data_bm6 = (memory_commands_bank97_p0_data_enc0_0 ? store_b41_c7_s0_payload_use_e7 : store_b41_c6_s0_payload_use_e6);
wire [31:0] memory_commands_bank97_p0_data_bm7 = (memory_commands_bank97_p0_data_enc1_1 ? memory_commands_bank97_p0_data_bm4 : memory_commands_bank97_p0_data_bm3);
wire [31:0] memory_commands_bank97_p0_data_bm8 = (memory_commands_bank97_p0_data_enc1_1 ? memory_commands_bank97_p0_data_bm6 : memory_commands_bank97_p0_data_bm5);
wire [31:0] memory_commands_bank97_p0_data_bm9 = (memory_commands_bank97_p0_data_enc2_2 ? memory_commands_bank97_p0_data_bm8 : memory_commands_bank97_p0_data_bm7);
wire [0:0] memory_commands_bank97_p0_en = (((((((memory_commands_blk31000041_c0_s5_bank97_en | memory_commands_blk31000041_c1_s0_bank97_en) | memory_commands_blk31000041_c2_s0_bank97_en) | memory_commands_blk31000041_c3_s0_bank97_en) | memory_commands_blk31000041_c4_s0_bank97_en) | memory_commands_blk31000041_c5_s0_bank97_en) | memory_commands_blk31000041_c6_s0_bank97_en) | memory_commands_blk31000041_c7_s0_bank97_en);
wire [0:0] memory_commands_bank97_p1_address_enc0_0 = (|{blk31000031_r0_c1_active, blk31000031_r0_c3_active, blk31000031_r0_c5_active, blk31000031_r0_c7_active, blk31000032_r0_c1_active, blk31000032_r0_c3_active});
wire [0:0] memory_commands_bank97_p1_address_enc0_1 = (|{blk31000032_r0_c5_active, blk31000032_r0_c7_active});
wire [0:0] memory_commands_bank97_p1_address_enc0_2 = (|{memory_commands_bank97_p1_address_enc0_0, memory_commands_bank97_p1_address_enc0_1});
wire [0:0] memory_commands_bank97_p1_address_enc1_3 = (|{blk31000031_r0_c2_active, blk31000031_r0_c3_active, blk31000031_r0_c6_active, blk31000031_r0_c7_active, blk31000032_r0_c2_active, blk31000032_r0_c3_active});
wire [0:0] memory_commands_bank97_p1_address_enc1_4 = (|{blk31000032_r0_c6_active, blk31000032_r0_c7_active});
wire [0:0] memory_commands_bank97_p1_address_enc1_5 = (|{memory_commands_bank97_p1_address_enc1_3, memory_commands_bank97_p1_address_enc1_4});
wire [0:0] memory_commands_bank97_p1_address_enc2_6 = (|{blk31000031_r0_c4_active, blk31000031_r0_c5_active, blk31000031_r0_c6_active, blk31000031_r0_c7_active, blk31000032_r0_c4_active, blk31000032_r0_c5_active});
wire [0:0] memory_commands_bank97_p1_address_enc2_8 = (|{memory_commands_bank97_p1_address_enc2_6, memory_commands_bank97_p1_address_enc1_4});
wire [0:0] memory_commands_bank97_p1_address_enc3_9 = (|{blk31000032_r0_c0_active, blk31000032_r0_c1_active, blk31000032_r0_c2_active, blk31000032_r0_c3_active, blk31000032_r0_c4_active, blk31000032_r0_c5_active});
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
wire [0:0] memory_commands_bank97_p1_en = (((((((((((((((memory_commands_blk31000031_c0_s1_bank97_en | memory_commands_blk31000031_c1_s0_bank97_en) | memory_commands_blk31000031_c2_s0_bank97_en) | memory_commands_blk31000031_c3_s0_bank97_en) | memory_commands_blk31000031_c4_s0_bank97_en) | memory_commands_blk31000031_c5_s0_bank97_en) | memory_commands_blk31000031_c6_s0_bank97_en) | memory_commands_blk31000031_c7_s0_bank97_en) | memory_commands_blk31000032_c0_s1_bank97_en) | memory_commands_blk31000032_c1_s0_bank97_en) | memory_commands_blk31000032_c2_s0_bank97_en) | memory_commands_blk31000032_c3_s0_bank97_en) | memory_commands_blk31000032_c4_s0_bank97_en) | memory_commands_blk31000032_c5_s0_bank97_en) | memory_commands_blk31000032_c6_s0_bank97_en) | memory_commands_blk31000032_c7_s0_bank97_en);
assign bank_36_p0_en = memory_commands_blk31000000_c0_s0_bank36_en;
assign bank_36_p0_we = memory_commands_blk31000000_c0_s0_bank36_en;
assign bank_36_p0_addr = memory_commands_blk31000000_c0_s0_bank36_addr;
assign bank_36_p1_en = memory_commands_blk31000000_c0_s1_bank36_en;
assign bank_36_p1_we = memory_commands_blk31000000_c0_s1_bank36_en;
assign bank_36_p1_addr = memory_commands_blk31000000_c0_s1_bank36_addr;
assign bank_36_p2_en = memory_commands_blk31000031_c0_s0_bank36_en;
assign bank_36_p3_en = memory_commands_blk31000031_c0_s2_bank36_en;
assign bank_36_p4_en = memory_commands_blk31000031_c0_s3_bank36_en;
assign bank_36_p5_en = memory_commands_blk31000031_c0_s4_bank36_en;
assign bank_36_p6_en = memory_commands_blk31000031_c0_s5_bank36_en;
assign bank_36_p7_en = memory_commands_blk31000032_c0_s0_bank36_en;
assign bank_36_p8_en = memory_commands_blk31000032_c0_s2_bank36_en;
assign bank_36_p9_en = memory_commands_blk31000032_c0_s3_bank36_en;
assign bank_36_p10_en = memory_commands_blk31000032_c0_s4_bank36_en;
assign bank_36_p11_en = memory_commands_blk31000032_c0_s5_bank36_en;
assign bank_36_p12_en = memory_commands_blk31000041_c0_s21_bank36_en;
assign bank_36_p12_we = memory_commands_blk31000041_c0_s21_bank36_en;
assign bank_36_p12_addr = memory_commands_blk31000041_c0_s21_bank36_addr;
assign bank_36_p13_en = memory_commands_blk31000041_c0_s25_bank36_en;
assign bank_36_p13_we = memory_commands_blk31000041_c0_s25_bank36_en;
assign bank_36_p13_addr = memory_commands_blk31000041_c0_s25_bank36_addr;
assign bank_36_p14_en = memory_commands_blk31000041_c0_s29_bank36_en;
assign bank_36_p14_we = memory_commands_blk31000041_c0_s29_bank36_en;
assign bank_36_p14_addr = memory_commands_blk31000041_c0_s29_bank36_addr;
assign bank_36_p15_en = memory_commands_blk31000041_c0_s32_bank36_en;
assign bank_36_p15_we = memory_commands_blk31000041_c0_s32_bank36_en;
assign bank_36_p16_en = memory_commands_blk31000041_c0_s34_bank36_en;
assign bank_36_p16_we = memory_commands_blk31000041_c0_s34_bank36_en;
assign bank_36_p17_en = memory_commands_blk31000043_c0_s16_bank36_en;
assign bank_36_p17_we = memory_commands_blk31000043_c0_s16_bank36_en;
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
    if (rst_n && (((((((bank85_reset_p0_en) && (((bank85_reset_p0_addr) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((32'd0) !== bank_85_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk31000004_c0_s4_bank85_en) && (((direct_out_b31000004_c0_s0_use_e0_exclude_c0_s0) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((32'd15) !== bank_85_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk31000004_c1_s0_bank85_en) && (((memory_commands_blk31000004_c1_s0_bank85_addr) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((32'd0) !== bank_85_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk31000004_c2_s0_bank85_en) && (((memory_commands_blk31000004_c2_s0_bank85_addr) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((32'd0) !== bank_85_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((memory_commands_blk31000004_c3_s0_bank85_en) && (((memory_commands_blk31000004_c3_s0_bank85_addr) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((32'd4294967295) !== bank_85_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk31000040_c0_s2_bank85_en) && (((direct_out_b31000040_c0_s1_use_e0_exclude_c0_s1) !== bank_85_p0_addr) || ((1'b1) !== memory_commands_bank85_p0_en) || ((1'b1) && (((store_b40_c0_s2_payload_use_e0) !== bank_85_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 85 port 0 received conflicting scheduled commands");
    if (rst_n && ((((((((((blk31000016_r0_live) && (blk31000016_commit[0])) && ((((3'd7) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000016_r0_live) && (blk31000016_commit[1])) && ((((2'd3) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk31000024_r0_live) && (blk31000024_commit[0])) && ((((2'd3) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000024_r0_live) && (blk31000024_commit[1])) && ((((3'd7) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk31000029_r0_live) && (blk31000029_commit[0])) && ((((direct_out_b31000029_c0_s1_use_e0_exclude_c0_s1) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000033_r0_live) && (blk31000033_commit[0])) && ((((arch_r4457) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk31000033_r0_live) && (blk31000033_commit[1])) && ((((lreg_b31000033_c0_s1_1) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000033_r0_live) && (blk31000033_commit[2])) && ((((lreg_b31000033_c0_s2_2) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((blk31000042_r0_live) && (blk31000042_commit[0])) && ((((direct_out_b31000042_c0_s0_use_e0_exclude_c0_s0) & 3'h7) !== bank_85_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0)))))))
        $fatal(1, "local-memory bank 85 port 1 received conflicting scheduled commands");
    if (rst_n && (((((((memory_commands_blk31000041_c0_s5_bank97_en) && (((direct_out_b31000041_c0_s4_use_e0_exclude_c0_s4) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b41_c0_s5_payload_use_e0) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk31000041_c1_s0_bank97_en) && (((memory_commands_blk31000041_c1_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b41_c1_s0_payload_use_e1) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk31000041_c2_s0_bank97_en) && (((memory_commands_blk31000041_c2_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b41_c2_s0_payload_use_e2) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk31000041_c3_s0_bank97_en) && (((memory_commands_blk31000041_c3_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b41_c3_s0_payload_use_e3) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk31000041_c4_s0_bank97_en) && (((memory_commands_blk31000041_c4_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b41_c4_s0_payload_use_e4) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk31000041_c5_s0_bank97_en) && (((memory_commands_blk31000041_c5_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b41_c5_s0_payload_use_e5) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk31000041_c6_s0_bank97_en) && (((memory_commands_blk31000041_c6_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b41_c6_s0_payload_use_e6) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk31000041_c7_s0_bank97_en) && (((memory_commands_blk31000041_c7_s0_bank97_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((store_b41_c7_s0_payload_use_e7) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1)))))))))))
        $fatal(1, "local-memory bank 97 port 0 received conflicting scheduled commands");
    if (rst_n && ((((((((((blk31000031_r0_live) && (blk31000031_commit[0])) && ((((4'd15) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000031_r0_live) && (blk31000031_commit[1])) && ((((4'd14) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk31000031_r0_live) && (blk31000031_commit[2])) && ((((4'd13) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000031_r0_live) && (blk31000031_commit[3])) && ((((4'd12) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk31000031_r0_live) && (blk31000031_commit[4])) && ((((4'd11) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000031_r0_live) && (blk31000031_commit[5])) && ((((4'd10) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk31000031_r0_live) && (blk31000031_commit[6])) && ((((4'd9) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000031_r0_live) && (blk31000031_commit[7])) && ((((4'd8) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((((((((blk31000032_r0_live) && (blk31000032_commit[0])) && ((((3'd7) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000032_r0_live) && (blk31000032_commit[1])) && ((((3'd6) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk31000032_r0_live) && (blk31000032_commit[2])) && ((((3'd5) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000032_r0_live) && (blk31000032_commit[3])) && ((((3'd4) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk31000032_r0_live) && (blk31000032_commit[4])) && ((((2'd3) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000032_r0_live) && (blk31000032_commit[5])) && ((((2'd2) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk31000032_r0_live) && (blk31000032_commit[6])) && ((((1'd1) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk31000032_r0_live) && (blk31000032_commit[7])) && ((((1'd0) & 4'hf) !== bank_97_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0)))))))))))))
        $fatal(1, "local-memory bank 97 port 1 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk31000003_commit[0])) begin
    if (siderix_stream_assignment == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_assignment, $unsigned(stream_capture_b3_c0_p3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_assignment, $unsigned(stream_capture_b3_c0_p3_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk31000007_commit[1])) begin
    if (siderix_stream_status0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status0, $unsigned(stream_capture_b7_c1_p1_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status0, $unsigned(stream_capture_b7_c1_p1_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk31000008_commit[1])) begin
    if (siderix_stream_status1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status1, $unsigned(stream_capture_b8_c1_p2_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status1, $unsigned(stream_capture_b8_c1_p2_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk31000011_commit[1])) begin
    if (siderix_stream_requests == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_requests, $unsigned(stream_capture_b11_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_requests, $unsigned(stream_capture_b11_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk31000034_commit[0])) begin
    if (siderix_stream_notices == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_notices, $unsigned(stream_capture_b34_c0_p6_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_notices, $unsigned(stream_capture_b34_c0_p6_offer_credit), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (((((((blk31000027_r0_live && blk31000027_r0_take_0) || (blk31000034_r0_live && blk31000034_r0_take_0)) || (blk31000035_r0_live && blk31000035_r0_take_0)) || blk31000039_r0_live) || (blk31000028_r0_live && blk31000028_r0_take_0)) || (blk31000029_r0_live && blk31000029_r0_take_0)) || (blk31000036_r0_live && blk31000036_r0_take_1));
reg arch_wd_r4096_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000027_r0_live && (blk31000027_r0_take_0)) || (blk31000034_r0_live && (blk31000034_r0_take_0)) || (blk31000035_r0_live && (blk31000035_r0_take_0)) || (blk31000039_r0_live && (blk31000039_r0_live))): arch_wd_r4096_c0 = (arch_r4168);
        ((blk31000028_r0_live && (blk31000028_r0_take_0))): arch_wd_r4096_c0 = (1'd0);
        ((blk31000029_r0_live && (blk31000029_r0_take_0))): arch_wd_r4096_c0 = (1'd0);
        ((blk31000036_r0_live && (blk31000036_r0_take_1))): arch_wd_r4096_c0 = (1'd1);
        default: arch_wd_r4096_c0 = 'bx;
    endcase
end
wire arch_r4097_c0_we = ((((blk31000013_r0_live && blk31000013_r0_take_0) || (blk31000016_r0_live && blk31000016_commit[0])) || (blk31000021_r0_live && blk31000021_r0_c1_commit)) || blk31000039_r0_live);
reg [1:0] arch_wd_r4097_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000013_r0_live && (blk31000013_r0_take_0))): arch_wd_r4097_c0 = (2'd0);
        ((blk31000016_r0_live && (blk31000016_commit[0]))): arch_wd_r4097_c0 = (2'd2);
        ((blk31000021_r0_live && (blk31000021_r0_c1_commit))): arch_wd_r4097_c0 = (2'd2);
        ((blk31000039_r0_live && (blk31000039_r0_live))): arch_wd_r4097_c0 = (2'd3);
        default: arch_wd_r4097_c0 = 'bx;
    endcase
end
wire arch_r4098_c0_we = ((blk31000004_r0_live && blk31000004_commit[0]) || blk31000037_r0_live);
reg [1:0] arch_wd_r4098_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000004_r0_live && (blk31000004_commit[0]))): arch_wd_r4098_c0 = (direct_out_b31000004_c0_s5_use_e0_exclude_c0_s5);
        ((blk31000037_r0_live && (blk31000037_r0_live))): arch_wd_r4098_c0 = (arch_r4233);
        default: arch_wd_r4098_c0 = 'bx;
    endcase
end
wire arch_r4104_c0_we = ((blk31000019_r0_live && blk31000019_r0_c0_commit) || (blk31000020_r0_live && blk31000020_r0_c0_commit));
reg arch_wd_r4104_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000019_r0_live && (blk31000019_r0_c0_commit))): arch_wd_r4104_c0 = (1'd0);
        ((blk31000020_r0_live && (blk31000020_r0_c0_commit))): arch_wd_r4104_c0 = (1'd1);
        default: arch_wd_r4104_c0 = 'bx;
    endcase
end
wire arch_r4106_c0_we = (blk31000004_r0_live && blk31000004_r0_c3_active);
wire arch_wd_r4106_c0 = arch_r4107;
wire arch_r4107_c0_we = (blk31000002_r0_live && blk31000002_commit[0]);
wire arch_r4108_c0_we = (blk31000002_r0_live && blk31000002_commit[0]);
wire arch_r4111_c0_we = ((((blk31000001_r0_live && blk31000001_r0_take_0) || (blk31000004_r0_live && blk31000004_r0_c3_active)) || (blk31000002_r0_live && blk31000002_r0_take_0)) || (blk31000003_r0_live && blk31000003_r0_take_0));
reg arch_wd_r4111_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000001_r0_live && (blk31000001_r0_take_0)) || (blk31000004_r0_live && (blk31000004_r0_c3_active))): arch_wd_r4111_c0 = (1'd1);
        ((blk31000002_r0_live && (blk31000002_r0_take_0))): arch_wd_r4111_c0 = (1'd0);
        ((blk31000003_r0_live && (blk31000003_r0_take_0))): arch_wd_r4111_c0 = (1'd0);
        default: arch_wd_r4111_c0 = 'bx;
    endcase
end
wire arch_r4113_c0_we = ((((((((blk31000009_r0_live && blk31000009_r0_take_0) || (blk31000041_r0_live && blk31000041_r0_c7_active)) || (blk31000042_r0_live && blk31000042_r0_c1_active)) || (blk31000016_r0_live && blk31000016_commit[0])) || (blk31000019_r0_live && blk31000019_r0_c0_commit)) || (blk31000020_r0_live && blk31000020_r0_c0_commit)) || (blk31000021_r0_live && blk31000021_r0_c1_commit)) || blk31000043_r0_live);
reg arch_wd_r4113_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000009_r0_live && (blk31000009_r0_take_0)) || (blk31000041_r0_live && (blk31000041_r0_c7_active)) || (blk31000042_r0_live && (blk31000042_r0_c1_active))): arch_wd_r4113_c0 = (initial_r4113_read);
        ((blk31000016_r0_live && (blk31000016_commit[0]))): arch_wd_r4113_c0 = (1'd0);
        ((blk31000019_r0_live && (blk31000019_r0_c0_commit))): arch_wd_r4113_c0 = (1'd1);
        ((blk31000020_r0_live && (blk31000020_r0_c0_commit))): arch_wd_r4113_c0 = (1'd1);
        ((blk31000021_r0_live && (blk31000021_r0_c1_commit))): arch_wd_r4113_c0 = (1'd0);
        ((blk31000043_r0_live && (blk31000043_r0_live))): arch_wd_r4113_c0 = (direct_out_b31000043_c0_s17_use_e0_exclude_c0_s17);
        default: arch_wd_r4113_c0 = 'bx;
    endcase
end
wire arch_r4114_c0_we = ((((blk31000009_r0_live && blk31000009_r0_take_0) || (blk31000041_r0_live && blk31000041_r0_c7_active)) || (blk31000042_r0_live && blk31000042_r0_c1_active)) || blk31000043_r0_live);
reg [1:0] arch_wd_r4114_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000009_r0_live && (blk31000009_r0_take_0)) || (blk31000041_r0_live && (blk31000041_r0_c7_active)) || (blk31000042_r0_live && (blk31000042_r0_c1_active))): arch_wd_r4114_c0 = (initial_r4114_read);
        ((blk31000043_r0_live && (blk31000043_r0_live))): arch_wd_r4114_c0 = (direct_out_b31000043_c0_s15_use_e0_exclude_c0_s15);
        default: arch_wd_r4114_c0 = 'bx;
    endcase
end
wire arch_r4115_c0_we = ((((blk31000009_r0_live && blk31000009_r0_take_0) || (blk31000041_r0_live && blk31000041_r0_c7_active)) || (blk31000042_r0_live && blk31000042_r0_c1_active)) || blk31000043_r0_live);
reg arch_wd_r4115_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000009_r0_live && (blk31000009_r0_take_0)) || (blk31000041_r0_live && (blk31000041_r0_c7_active)) || (blk31000042_r0_live && (blk31000042_r0_c1_active))): arch_wd_r4115_c0 = (initial_r4115_read);
        ((blk31000043_r0_live && (blk31000043_r0_live))): arch_wd_r4115_c0 = (direct_out_b31000043_c0_s18_use_e0_exclude_c0_s18);
        default: arch_wd_r4115_c0 = 'bx;
    endcase
end
wire arch_r4116_c0_we = ((((blk31000009_r0_live && blk31000009_r0_take_0) || (blk31000041_r0_live && blk31000041_r0_c7_active)) || blk31000043_r0_live) || (blk31000042_r0_live && blk31000042_r0_c1_active));
reg arch_wd_r4116_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000009_r0_live && (blk31000009_r0_take_0)) || (blk31000041_r0_live && (blk31000041_r0_c7_active)) || (blk31000043_r0_live && (blk31000043_r0_live))): arch_wd_r4116_c0 = (initial_r4116_read);
        ((blk31000042_r0_live && (blk31000042_r0_c1_active))): arch_wd_r4116_c0 = (arch_r4112);
        default: arch_wd_r4116_c0 = 'bx;
    endcase
end
wire arch_r4117_c0_we = ((((blk31000009_r0_live && blk31000009_r0_take_0) || (blk31000041_r0_live && blk31000041_r0_c7_active)) || blk31000043_r0_live) || (blk31000042_r0_live && blk31000042_r0_c1_active));
reg [7:0] arch_wd_r4117_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000009_r0_live && (blk31000009_r0_take_0)) || (blk31000041_r0_live && (blk31000041_r0_c7_active)) || (blk31000043_r0_live && (blk31000043_r0_live))): arch_wd_r4117_c0 = (initial_r4117_read);
        ((blk31000042_r0_live && (blk31000042_r0_c1_active))): arch_wd_r4117_c0 = (direct_out_b31000042_c1_s0_use_e1_exclude_c1_s0);
        default: arch_wd_r4117_c0 = 'bx;
    endcase
end
wire arch_r4118_c0_we = (((((blk31000009_r0_live && blk31000009_r0_take_0) || (blk31000041_r0_live && blk31000041_r0_c7_active)) || (blk31000035_r0_live && blk31000035_r0_take_0)) || (blk31000042_r0_live && blk31000042_r0_c1_active)) || blk31000043_r0_live);
reg [1:0] arch_wd_r4118_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000009_r0_live && (blk31000009_r0_take_0)) || (blk31000041_r0_live && (blk31000041_r0_c7_active))): arch_wd_r4118_c0 = (initial_r4118_read);
        ((blk31000035_r0_live && (blk31000035_r0_take_0))): arch_wd_r4118_c0 = (2'd1);
        ((blk31000042_r0_live && (blk31000042_r0_c1_active))): arch_wd_r4118_c0 = ({{1{1'b0}}, arch_r4338});
        ((blk31000043_r0_live && (blk31000043_r0_live))): arch_wd_r4118_c0 = (direct_out_b31000043_c0_s20_use_e0_exclude_c0_s20);
        default: arch_wd_r4118_c0 = 'bx;
    endcase
end
wire arch_r4119_c0_we = ((((((blk31000009_r0_live && blk31000009_r0_take_0) || (blk31000041_r0_live && blk31000041_r0_c7_active)) || (blk31000042_r0_live && blk31000042_r0_c1_active)) || (blk31000019_r0_live && blk31000019_r0_c0_commit)) || (blk31000020_r0_live && blk31000020_r0_c0_commit)) || blk31000043_r0_live);
reg arch_wd_r4119_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000009_r0_live && (blk31000009_r0_take_0)) || (blk31000041_r0_live && (blk31000041_r0_c7_active)) || (blk31000042_r0_live && (blk31000042_r0_c1_active))): arch_wd_r4119_c0 = (initial_r4119_read);
        ((blk31000019_r0_live && (blk31000019_r0_c0_commit))): arch_wd_r4119_c0 = (1'd1);
        ((blk31000020_r0_live && (blk31000020_r0_c0_commit))): arch_wd_r4119_c0 = (1'd1);
        ((blk31000043_r0_live && (blk31000043_r0_live))): arch_wd_r4119_c0 = (direct_out_b31000043_c0_s19_use_e0_exclude_c0_s19);
        default: arch_wd_r4119_c0 = 'bx;
    endcase
end
wire arch_r4120_c0_we = ((((blk31000009_r0_live && blk31000009_r0_take_0) || blk31000043_r0_live) || (blk31000041_r0_live && blk31000041_commit[0])) || (blk31000042_r0_live && blk31000042_commit[0]));
reg arch_wd_r4120_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000009_r0_live && (blk31000009_r0_take_0)) || (blk31000043_r0_live && (blk31000043_r0_live))): arch_wd_r4120_c0 = (initial_r4120_read);
        ((blk31000041_r0_live && (blk31000041_commit[0]))): arch_wd_r4120_c0 = (1'd0);
        ((blk31000042_r0_live && (blk31000042_commit[0]))): arch_wd_r4120_c0 = (1'd0);
        default: arch_wd_r4120_c0 = 'bx;
    endcase
end
wire arch_r4121_c0_we = (blk31000044_r0_live && blk31000044_r0_take_1);
wire arch_r4122_c0_we = (blk31000044_r0_live && blk31000044_r0_take_1);
wire arch_r4123_c0_we = (blk31000044_r0_live && blk31000044_r0_take_1);
wire arch_r4124_c0_we = (blk31000044_r0_live && blk31000044_r0_take_1);
wire arch_r4125_c0_we = (blk31000044_r0_live && blk31000044_r0_take_1);
wire arch_r4126_c0_we = (blk31000044_r0_live && blk31000044_r0_take_1);
wire arch_r4127_c0_we = (blk31000044_r0_live && blk31000044_r0_take_1);
wire arch_r4128_c0_we = (blk31000044_r0_live && blk31000044_r0_take_1);
wire arch_r4164_c0_we = ((blk31000007_r0_live && blk31000007_commit[1]) || (blk31000008_r0_live && blk31000008_commit[1]));
reg arch_wd_r4164_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000007_r0_live && (blk31000007_commit[1]))): arch_wd_r4164_c0 = (stream_capture_b7_c1_p1_present);
        ((blk31000008_r0_live && (blk31000008_commit[1]))): arch_wd_r4164_c0 = (stream_capture_b8_c1_p2_present);
        default: arch_wd_r4164_c0 = 'bx;
    endcase
end
wire arch_r4196_c0_we = ((blk31000031_r0_live && blk31000031_commit[0]) || (blk31000032_r0_live && blk31000032_commit[0]));
reg [31:0] arch_wd_r4196_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000031_r0_live && (blk31000031_commit[0]))): arch_wd_r4196_c0 = (direct_out_b31000031_c0_s15_use_e0_exclude_c0_s15);
        ((blk31000032_r0_live && (blk31000032_commit[0]))): arch_wd_r4196_c0 = (direct_out_b31000032_c0_s15_use_e0_exclude_c0_s15);
        default: arch_wd_r4196_c0 = 'bx;
    endcase
end
wire arch_r4197_c0_we = ((blk31000031_r0_live && blk31000031_commit[0]) || (blk31000032_r0_live && blk31000032_commit[0]));
reg [7:0] arch_wd_r4197_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000031_r0_live && (blk31000031_commit[0]))): arch_wd_r4197_c0 = (bank_36_p2_rdata);
        ((blk31000032_r0_live && (blk31000032_commit[0]))): arch_wd_r4197_c0 = (bank_36_p7_rdata);
        default: arch_wd_r4197_c0 = 'bx;
    endcase
end
wire arch_r4198_c0_we = ((blk31000031_r0_live && blk31000031_r0_c7_active) || (blk31000032_r0_live && blk31000032_r0_c7_active));
wire [31:0] arch_wd_r4198_c0 = bank_97_p1_rdata;
wire arch_r4199_c0_we = ((blk31000031_r0_live && blk31000031_commit[6]) || (blk31000032_r0_live && blk31000032_commit[6]));
wire [31:0] arch_wd_r4199_c0 = bank_97_p1_rdata;
wire arch_r4200_c0_we = ((blk31000031_r0_live && blk31000031_commit[5]) || (blk31000032_r0_live && blk31000032_commit[5]));
wire [31:0] arch_wd_r4200_c0 = bank_97_p1_rdata;
wire arch_r4201_c0_we = ((blk31000031_r0_live && blk31000031_commit[4]) || (blk31000032_r0_live && blk31000032_commit[4]));
wire [31:0] arch_wd_r4201_c0 = bank_97_p1_rdata;
wire arch_r4202_c0_we = ((blk31000031_r0_live && blk31000031_commit[3]) || (blk31000032_r0_live && blk31000032_commit[3]));
wire [31:0] arch_wd_r4202_c0 = bank_97_p1_rdata;
wire arch_r4203_c0_we = ((blk31000031_r0_live && blk31000031_commit[2]) || (blk31000032_r0_live && blk31000032_commit[2]));
wire [31:0] arch_wd_r4203_c0 = bank_97_p1_rdata;
wire arch_r4204_c0_we = ((blk31000031_r0_live && blk31000031_commit[1]) || (blk31000032_r0_live && blk31000032_commit[1]));
wire [31:0] arch_wd_r4204_c0 = bank_97_p1_rdata;
wire arch_r4205_c0_we = ((blk31000031_r0_live && blk31000031_commit[0]) || (blk31000032_r0_live && blk31000032_commit[0]));
wire [31:0] arch_wd_r4205_c0 = bank_97_p1_rdata;
wire arch_r4208_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000029_r0_live && blk31000029_commit[0]));
reg [2:0] arch_wd_r4208_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4208_c0 = ({{1{1'b0}}, arch_r4415});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4208_c0 = (3'd1);
        ((blk31000029_r0_live && (blk31000029_commit[0]))): arch_wd_r4208_c0 = (direct_out_b31000029_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4208_c0 = 'bx;
    endcase
end
wire arch_r4209_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_commit[0]));
reg [31:0] arch_wd_r4209_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4209_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4209_c0 = ({{24{1'b0}}, arch_r4236});
        ((blk31000033_r0_live && (blk31000033_commit[0]))): arch_wd_r4209_c0 = (bank_85_p1_rdata);
        default: arch_wd_r4209_c0 = 'bx;
    endcase
end
wire arch_r4210_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_commit[1]));
reg [31:0] arch_wd_r4210_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4210_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4210_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_commit[1]))): arch_wd_r4210_c0 = (bank_85_p1_rdata);
        default: arch_wd_r4210_c0 = 'bx;
    endcase
end
wire arch_r4211_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_r0_c2_active));
reg [31:0] arch_wd_r4211_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4211_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4211_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_r0_c2_active))): arch_wd_r4211_c0 = (bank_85_p1_rdata);
        default: arch_wd_r4211_c0 = 'bx;
    endcase
end
wire arch_r4212_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000029_r0_live && blk31000029_commit[0]));
reg [31:0] arch_wd_r4212_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4212_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4212_c0 = ({{1{1'b0}}, 31'd0});
        ((blk31000029_r0_live && (blk31000029_commit[0]))): arch_wd_r4212_c0 = (bank_85_p1_rdata);
        default: arch_wd_r4212_c0 = 'bx;
    endcase
end
wire arch_r4213_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_r0_c2_active));
reg [31:0] arch_wd_r4213_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4213_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4213_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_r0_c2_active))): arch_wd_r4213_c0 = (arch_r4196);
        default: arch_wd_r4213_c0 = 'bx;
    endcase
end
wire arch_r4214_c0_we = (((blk31000024_r0_live && blk31000024_commit[0]) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_commit[0]));
reg arch_wd_r4214_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_commit[0]))): arch_wd_r4214_c0 = (1'd0);
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4214_c0 = (1'd0);
        ((blk31000033_r0_live && (blk31000033_commit[0]))): arch_wd_r4214_c0 = (direct_out_b31000033_c0_s3_use_e0_exclude_c0_s3);
        default: arch_wd_r4214_c0 = 'bx;
    endcase
end
wire arch_r4215_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_r0_c2_active));
reg [31:0] arch_wd_r4215_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4215_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4215_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_r0_c2_active))): arch_wd_r4215_c0 = (arch_r4198);
        default: arch_wd_r4215_c0 = 'bx;
    endcase
end
wire arch_r4216_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_r0_c2_active));
reg [31:0] arch_wd_r4216_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4216_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4216_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_r0_c2_active))): arch_wd_r4216_c0 = (arch_r4199);
        default: arch_wd_r4216_c0 = 'bx;
    endcase
end
wire arch_r4217_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_r0_c2_active));
reg [31:0] arch_wd_r4217_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4217_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4217_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_r0_c2_active))): arch_wd_r4217_c0 = (arch_r4200);
        default: arch_wd_r4217_c0 = 'bx;
    endcase
end
wire arch_r4218_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_r0_c2_active));
reg [31:0] arch_wd_r4218_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4218_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4218_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_r0_c2_active))): arch_wd_r4218_c0 = (arch_r4201);
        default: arch_wd_r4218_c0 = 'bx;
    endcase
end
wire arch_r4219_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_r0_c2_active));
reg [31:0] arch_wd_r4219_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4219_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4219_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_r0_c2_active))): arch_wd_r4219_c0 = (arch_r4202);
        default: arch_wd_r4219_c0 = 'bx;
    endcase
end
wire arch_r4220_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_r0_c2_active));
reg [31:0] arch_wd_r4220_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4220_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4220_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_r0_c2_active))): arch_wd_r4220_c0 = (arch_r4203);
        default: arch_wd_r4220_c0 = 'bx;
    endcase
end
wire arch_r4221_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_r0_c2_active));
reg [31:0] arch_wd_r4221_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4221_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4221_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_r0_c2_active))): arch_wd_r4221_c0 = (arch_r4204);
        default: arch_wd_r4221_c0 = 'bx;
    endcase
end
wire arch_r4222_c0_we = (((blk31000024_r0_live && blk31000024_r0_take_0) || (blk31000025_r0_live && blk31000025_r0_take_1)) || (blk31000033_r0_live && blk31000033_r0_c2_active));
reg [31:0] arch_wd_r4222_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk31000024_r0_live && (blk31000024_r0_take_0))): arch_wd_r4222_c0 = ({{31{1'b0}}, arch_r4416});
        ((blk31000025_r0_live && (blk31000025_r0_take_1))): arch_wd_r4222_c0 = (32'sd0);
        ((blk31000033_r0_live && (blk31000033_r0_c2_active))): arch_wd_r4222_c0 = (arch_r4205);
        default: arch_wd_r4222_c0 = 'bx;
    endcase
end
wire arch_r4333_c0_we = (blk31000005_r0_live && blk31000005_commit[0]);
wire arch_r4338_c0_we = (blk31000042_r0_live && blk31000042_commit[0]);
wire arch_r4406_c0_we = (blk31000016_r0_live && blk31000016_commit[0]);
wire arch_r4415_c0_we = (blk31000024_r0_live && blk31000024_commit[0]);
wire arch_r4514_c0_we = (blk31000034_r0_live && blk31000034_commit[0]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!scope_reset_n_q) begin
        arch_r4096 <= 0;
        arch_r4097 <= 0;
        arch_r4098 <= 0;
        arch_r4099 <= 0;
        arch_r4100 <= 0;
        arch_r4101 <= 0;
        arch_r4102 <= 2'h2;
        arch_r4103 <= 0;
        arch_r4104 <= 0;
        arch_r4105 <= 0;
        arch_r4106 <= 0;
        arch_r4111 <= 0;
        arch_r4113 <= 0;
        arch_r4114 <= 0;
        arch_r4115 <= 0;
        arch_r4116 <= 0;
        arch_r4117 <= 0;
        arch_r4118 <= 0;
        arch_r4119 <= 0;
        arch_r4120 <= 0;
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
        arch_r4196 <= 0;
        arch_r4197 <= 0;
        arch_r4198 <= 0;
        arch_r4199 <= 0;
        arch_r4200 <= 0;
        arch_r4201 <= 0;
        arch_r4202 <= 0;
        arch_r4203 <= 0;
        arch_r4204 <= 0;
        arch_r4205 <= 0;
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
        arch_r4220 <= 0;
        arch_r4221 <= 0;
        arch_r4222 <= 0;
    end else begin
        if (blk31000000_r0_live) begin
        end
        if (blk31000001_r0_live) begin
        end
        if (blk31000002_r0_live) begin
        end
        if (blk31000003_r0_live) begin
        end
        if (blk31000004_r0_live) begin
        end
        if (blk31000005_r0_live) begin
        end
        if (blk31000006_r0_live) begin
        end
        if (blk31000007_r0_live) begin
        end
        if (blk31000008_r0_live) begin
        end
        if (blk31000009_r0_live) begin
        end
        if (blk31000010_r0_live) begin
        end
        if (blk31000011_r0_live) begin
        end
        if (blk31000012_r0_live) begin
        end
        if (blk31000013_r0_live) begin
        end
        if (blk31000014_r0_live) begin
        end
        if (blk31000015_r0_live) begin
        end
        if (blk31000016_r0_live) begin
        end
        if (blk31000018_r0_live) begin
        end
        if (blk31000019_r0_live) begin
        end
        if (blk31000020_r0_live) begin
        end
        if (blk31000021_r0_live) begin
        end
        if (blk31000022_r0_live) begin
        end
        if (blk31000023_r0_live) begin
        end
        if (blk31000024_r0_live) begin
        end
        if (blk31000025_r0_live) begin
        end
        if (blk31000027_r0_live) begin
        end
        if (blk31000028_r0_live) begin
        end
        if (blk31000029_r0_live) begin
        end
        if (blk31000030_r0_live) begin
        end
        if (blk31000031_r0_live) begin
        end
        if (blk31000032_r0_live) begin
        end
        if (blk31000033_r0_live) begin
        end
        if (blk31000034_r0_live) begin
        end
        if (blk31000035_r0_live) begin
        end
        if (blk31000036_r0_live) begin
        end
        if (blk31000037_r0_live) begin
        end
        if (blk31000039_r0_live) begin
        end
        if (blk31000040_r0_live) begin
        end
        if (blk31000041_r0_live) begin
        end
        if (blk31000042_r0_live) begin
        end
        if (blk31000043_r0_live) begin
        end
        if (blk31000044_r0_live) begin
        end
        if (arch_r4096_c0_we) arch_r4096 <= arch_wd_r4096_c0;
        if (arch_r4097_c0_we) arch_r4097 <= arch_wd_r4097_c0;
        if (arch_r4098_c0_we) arch_r4098 <= arch_wd_r4098_c0;
        if (blk31000037_r0_live) arch_r4099 <= arch_r4234;
        if (blk31000037_r0_live) arch_r4100 <= arch_r4235;
        if (blk31000037_r0_live) arch_r4101 <= arch_r4236;
        if (blk31000037_r0_live) arch_r4102 <= arch_r4225;
        if (blk31000037_r0_live) arch_r4103 <= arch_r4170;
        if (arch_r4104_c0_we) arch_r4104 <= arch_wd_r4104_c0;
        if (blk31000037_r0_live) arch_r4105 <= arch_r4239;
        if (arch_r4106_c0_we) arch_r4106 <= arch_wd_r4106_c0;
        if (arch_r4111_c0_we) arch_r4111 <= arch_wd_r4111_c0;
        if (arch_r4113_c0_we) arch_r4113 <= arch_wd_r4113_c0;
        if (arch_r4114_c0_we) arch_r4114 <= arch_wd_r4114_c0;
        if (arch_r4115_c0_we) arch_r4115 <= arch_wd_r4115_c0;
        if (arch_r4116_c0_we) arch_r4116 <= arch_wd_r4116_c0;
        if (arch_r4117_c0_we) arch_r4117 <= arch_wd_r4117_c0;
        if (arch_r4118_c0_we) arch_r4118 <= arch_wd_r4118_c0;
        if (arch_r4119_c0_we) arch_r4119 <= arch_wd_r4119_c0;
        if (arch_r4120_c0_we) arch_r4120 <= arch_wd_r4120_c0;
        if (arch_w_r4153_c0_0_valid) arch_r4153 <= arch_w_r4153_c0_0_value;
        if (arch_w_r4154_c0_0_valid) arch_r4154 <= arch_w_r4154_c0_0_value;
        if (arch_w_r4155_c0_0_valid) arch_r4155 <= arch_w_r4155_c0_0_value;
        if (arch_w_r4156_c0_0_valid) arch_r4156 <= arch_w_r4156_c0_0_value;
        if (arch_w_r4157_c0_0_valid) arch_r4157 <= arch_w_r4157_c0_0_value;
        if (arch_w_r4158_c0_0_valid) arch_r4158 <= arch_w_r4158_c0_0_value;
        if (arch_w_r4159_c0_0_valid) arch_r4159 <= arch_w_r4159_c0_0_value;
        if (arch_w_r4160_c0_0_valid) arch_r4160 <= arch_w_r4160_c0_0_value;
        if (arch_w_r4161_c0_0_valid) arch_r4161 <= arch_w_r4161_c0_0_value;
        if (arch_w_r4162_c0_0_valid) arch_r4162 <= arch_w_r4162_c0_0_value;
        if (arch_w_r4163_c0_0_valid) arch_r4163 <= arch_w_r4163_c0_0_value;
        if (arch_r4164_c0_we) arch_r4164 <= arch_wd_r4164_c0;
        if (arch_r4196_c0_we) arch_r4196 <= arch_wd_r4196_c0;
        if (arch_r4197_c0_we) arch_r4197 <= arch_wd_r4197_c0;
        if (arch_r4198_c0_we) arch_r4198 <= arch_wd_r4198_c0;
        if (arch_r4199_c0_we) arch_r4199 <= arch_wd_r4199_c0;
        if (arch_r4200_c0_we) arch_r4200 <= arch_wd_r4200_c0;
        if (arch_r4201_c0_we) arch_r4201 <= arch_wd_r4201_c0;
        if (arch_r4202_c0_we) arch_r4202 <= arch_wd_r4202_c0;
        if (arch_r4203_c0_we) arch_r4203 <= arch_wd_r4203_c0;
        if (arch_r4204_c0_we) arch_r4204 <= arch_wd_r4204_c0;
        if (arch_r4205_c0_we) arch_r4205 <= arch_wd_r4205_c0;
        if (arch_r4208_c0_we) arch_r4208 <= arch_wd_r4208_c0;
        if (arch_r4209_c0_we) arch_r4209 <= arch_wd_r4209_c0;
        if (arch_r4210_c0_we) arch_r4210 <= arch_wd_r4210_c0;
        if (arch_r4211_c0_we) arch_r4211 <= arch_wd_r4211_c0;
        if (arch_r4212_c0_we) arch_r4212 <= arch_wd_r4212_c0;
        if (arch_r4213_c0_we) arch_r4213 <= arch_wd_r4213_c0;
        if (arch_r4214_c0_we) arch_r4214 <= arch_wd_r4214_c0;
        if (arch_r4215_c0_we) arch_r4215 <= arch_wd_r4215_c0;
        if (arch_r4216_c0_we) arch_r4216 <= arch_wd_r4216_c0;
        if (arch_r4217_c0_we) arch_r4217 <= arch_wd_r4217_c0;
        if (arch_r4218_c0_we) arch_r4218 <= arch_wd_r4218_c0;
        if (arch_r4219_c0_we) arch_r4219 <= arch_wd_r4219_c0;
        if (arch_r4220_c0_we) arch_r4220 <= arch_wd_r4220_c0;
        if (arch_r4221_c0_we) arch_r4221 <= arch_wd_r4221_c0;
        if (arch_r4222_c0_we) arch_r4222 <= arch_wd_r4222_c0;
        if (blk31000000_r0_live) begin
        end
        if (blk31000001_r0_take_0) begin
        end
        if (blk31000001_r0_take_1) begin
        end
        if (blk31000002_r0_take_0) begin
        end
        if (blk31000002_r0_take_1) begin
        end
        if (blk31000003_r0_take_0) begin
        end
        if (blk31000003_r0_take_1) begin
        end
        if (blk31000004_r0_c3_active) begin
        end
        if (blk31000005_r0_live) begin
        end
        if (blk31000006_r0_take_0) begin
        end
        if (blk31000006_r0_take_1) begin
        end
        if (blk31000007_r0_c2_active) begin
        end
        if (blk31000008_r0_c2_active) begin
        end
        if (blk31000009_r0_take_0) begin
        end
        if (blk31000009_r0_take_1) begin
        end
        if (blk31000010_r0_take_0) begin
        end
        if (blk31000010_r0_take_1) begin
        end
        if (blk31000011_r0_take_0) begin
        end
        if (blk31000011_r0_take_1) begin
        end
        if (blk31000012_r0_take_0) begin
        end
        if (blk31000012_r0_take_1) begin
        end
        if (blk31000013_r0_take_0) begin
        end
        if (blk31000013_r0_take_1) begin
        end
        if (blk31000014_r0_take_0) begin
        end
        if (blk31000014_r0_take_1) begin
        end
        if (blk31000015_r0_take_0) begin
        end
        if (blk31000015_r0_take_1) begin
        end
        if (blk31000016_r0_take_0) begin
        end
        if (blk31000016_r0_take_1) begin
        end
        if (blk31000018_r0_take_0) begin
        end
        if (blk31000018_r0_take_1) begin
        end
        if (blk31000019_r0_c0_commit) begin
        end
        if (blk31000020_r0_c0_commit) begin
        end
        if (blk31000021_r0_c1_commit) begin
        end
        if (blk31000022_r0_c0_commit) begin
        end
        if (blk31000023_r0_c0_commit) begin
        end
        if (blk31000024_r0_take_0) begin
        end
        if (blk31000024_r0_take_1) begin
        end
        if (blk31000025_r0_take_0) begin
        end
        if (blk31000025_r0_take_1) begin
        end
        if (blk31000027_r0_take_0) begin
        end
        if (blk31000027_r0_take_1) begin
        end
        if (blk31000028_r0_take_0) begin
        end
        if (blk31000028_r0_take_1) begin
        end
        if (blk31000029_r0_take_0) begin
        end
        if (blk31000029_r0_take_1) begin
        end
        if (blk31000030_r0_take_0) begin
        end
        if (blk31000030_r0_take_1) begin
        end
        if (blk31000031_r0_c7_active) begin
        end
        if (blk31000032_r0_c7_active) begin
        end
        if (blk31000033_r0_c2_active) begin
        end
        if (blk31000034_r0_take_0) begin
        end
        if (blk31000034_r0_take_1) begin
        end
        if (blk31000035_r0_take_0) begin
        end
        if (blk31000035_r0_take_1) begin
        end
        if (blk31000036_r0_take_0) begin
        end
        if (blk31000036_r0_take_1) begin
        end
        if (blk31000037_r0_live) begin
        end
        if (blk31000039_r0_live) begin
        end
        if (blk31000040_r0_take_0) begin
        end
        if (blk31000040_r0_take_1) begin
        end
        if (blk31000041_r0_c7_active) begin
        end
        if (blk31000042_r0_c1_active) begin
        end
        if (blk31000043_r0_live) begin
        end
        if (blk31000044_r0_take_0) begin
        end
        if (blk31000044_r0_take_1) begin
        end
    end
    if (arch_r4107_c0_we) arch_r4107 <= direct_out_b31000002_c0_s7_use_e0_exclude_c0_s7;
    if (arch_r4108_c0_we) arch_r4108 <= direct_out_b31000002_c0_s9_use_e0_exclude_c0_s9;
    if (arch_r4121_c0_we) arch_r4121 <= direct_out_b31000044_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4122_c0_we) arch_r4122 <= 1'd1;
    if (arch_r4123_c0_we) arch_r4123 <= 1'd1;
    if (arch_r4124_c0_we) arch_r4124 <= 5'd16;
    if (arch_r4125_c0_we) arch_r4125 <= 3'd5;
    if (arch_r4126_c0_we) arch_r4126 <= 6'd32;
    if (arch_r4127_c0_we) arch_r4127 <= 1'd1;
    if (arch_r4128_c0_we) arch_r4128 <= initial_r4121_read;
    if (stream_capture_b11_c1_p0_write) arch_r4167 <= blk31000011_write_1_1_4167_data;
    if (arch_r4333_c0_we) arch_r4333 <= arch_r4112;
    if (arch_r4338_c0_we) arch_r4338 <= 1'd0;
    if (arch_r4406_c0_we) arch_r4406 <= direct_out_b31000016_c0_s10_use_e0_exclude_c0_s10;
    if (arch_r4415_c0_we) arch_r4415 <= 2'd2;
    if (arch_r4514_c0_we) arch_r4514 <= direct_out_b31000034_c0_s2_use_e0_exclude_c0_s2;
end

always @(posedge clk) begin
    if (capture_b4_c0_s1_enable_source_issue) lreg_b31000004_c0_s1_1 <= direct_out_b31000004_c0_s1_use_e0_exclude_c0_s1;
    if (capture_b4_c0_s2_enable_source_issue) lreg_b31000004_c0_s2_2 <= direct_out_b31000004_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b4_c0_s3_enable_source_issue) lreg_b31000004_c0_s3_3 <= direct_out_b31000004_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b16_c0_s14_enable_source_issue) lreg_b31000016_c0_s14_14 <= direct_out_b31000016_c0_s14_use_e0_exclude_c0_s14;
    if (capture_b24_c0_s4_enable_source_issue) lreg_b31000024_c0_s4_4 <= direct_out_b31000024_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b24_c0_s6_enable_source_issue) lreg_b31000024_c0_s6_6 <= direct_out_b31000024_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b24_c0_s9_enable_source_issue) lreg_b31000024_c0_s9_9 <= direct_out_b31000024_c0_s9_use_e0_exclude_c0_s9;
    if (capture_b33_c0_s1_enable_source_issue) lreg_b31000033_c0_s1_1 <= direct_out_b31000033_c0_s1_use_e0_exclude_c0_s1;
    if (capture_b33_c0_s2_enable_source_issue) lreg_b31000033_c0_s2_2 <= direct_out_b31000033_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b41_c0_s7_enable_source_issue) lreg_b31000041_c0_s7_7 <= direct_out_b31000041_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b41_c0_s9_enable_source_issue) lreg_b31000041_c0_s9_9 <= direct_out_b31000041_c0_s9_use_e0_exclude_c0_s9;
    if (capture_b41_c0_s11_enable_source_issue) lreg_b31000041_c0_s11_11 <= direct_out_b31000041_c0_s11_use_e0_exclude_c0_s11;
    if (capture_b41_c0_s13_enable_source_issue) lreg_b31000041_c0_s13_13 <= direct_out_b31000041_c0_s13_use_e0_exclude_c0_s13;
    if (capture_b41_c0_s15_enable_source_issue) lreg_b31000041_c0_s15_15 <= direct_out_b31000041_c0_s15_use_e0_exclude_c0_s15;
    if (capture_b41_c0_s17_enable_source_issue) lreg_b31000041_c0_s17_17 <= direct_out_b31000041_c0_s17_use_e0_exclude_c0_s17;
    if (capture_b41_c0_s19_enable_source_issue) lreg_b31000041_c0_s19_19 <= direct_out_b31000041_c0_s19_use_e0_exclude_c0_s19;
    if (capture_b42_c0_s15_enable_source_issue) lreg_b31000042_c0_s15_15 <= direct_out_b31000042_c0_s15_use_e0_exclude_c0_s15;
end

endmodule
