// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000025_service4_start (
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
    input [31:0] stream_pin_endpoint2_ingress0,
    input [31:0] stream_pin_endpoint2_ingress1,
    input [31:0] stream_pin_endpoint2_ingress2,
    input [31:0] stream_pin_endpoint2_ingress3,
    input [31:0] stream_pin_endpoint2_ingress4,
    input [31:0] stream_pin_endpoint2_ingress5,
    input [31:0] stream_pin_endpoint2_ingress6,
    input [31:0] stream_pin_endpoint2_ingress7,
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
    input [31:0] stream_pin_endpoint3_ingress0,
    input [31:0] stream_pin_endpoint3_ingress1,
    input [31:0] stream_pin_endpoint3_ingress2,
    input [31:0] stream_pin_endpoint3_ingress3,
    input [31:0] stream_pin_endpoint3_ingress4,
    input [31:0] stream_pin_endpoint3_ingress5,
    input [31:0] stream_pin_endpoint3_ingress6,
    input [31:0] stream_pin_endpoint3_ingress7,
    output stream_pin_endpoint4_available,
    output stream_pin_endpoint4_handshake,
    output stream_pin_endpoint4_consume,
    output stream_pin_endpoint4_drained,
    output stream_pin_endpoint4_valid,
    output stream_pin_endpoint4_ready,
    input stream_pin_endpoint4_peer,
    output [31:0] stream_pin_endpoint4_field0,
    output [31:0] stream_pin_endpoint4_field1,
    output [31:0] stream_pin_endpoint4_field2,
    output [31:0] stream_pin_endpoint4_field3,
    output [31:0] stream_pin_endpoint4_field4,
    output [31:0] stream_pin_endpoint4_field5,
    output [31:0] stream_pin_endpoint4_field6,
    output [31:0] stream_pin_endpoint4_field7,
    input [31:0] stream_pin_endpoint4_ingress0,
    input [31:0] stream_pin_endpoint4_ingress1,
    input [31:0] stream_pin_endpoint4_ingress2,
    input [31:0] stream_pin_endpoint4_ingress3,
    input [31:0] stream_pin_endpoint4_ingress4,
    input [31:0] stream_pin_endpoint4_ingress5,
    input [31:0] stream_pin_endpoint4_ingress6,
    input [31:0] stream_pin_endpoint4_ingress7,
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
    input stream_pin_endpoint5_offer_credit,
    output [31:0] stream_pin_endpoint5_field0,
    output [31:0] stream_pin_endpoint5_field1,
    output [31:0] stream_pin_endpoint5_field2,
    output [31:0] stream_pin_endpoint5_field3,
    output [31:0] stream_pin_endpoint5_field4,
    output [31:0] stream_pin_endpoint5_field5,
    output [31:0] stream_pin_endpoint5_field6,
    output [31:0] stream_pin_endpoint5_field7,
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
    output [31:0] stream_pin_endpoint7_field0,
    output [31:0] stream_pin_endpoint7_field1,
    output [31:0] stream_pin_endpoint7_field2,
    output [31:0] stream_pin_endpoint7_field3,
    output [31:0] stream_pin_endpoint7_field4,
    output [31:0] stream_pin_endpoint7_field5,
    output [31:0] stream_pin_endpoint7_field6,
    output [31:0] stream_pin_endpoint7_field7,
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
    input stream_pin_endpoint9_available,
    input stream_pin_endpoint9_handshake,
    output stream_pin_endpoint9_consume,
    input stream_pin_endpoint9_drained,
    input stream_pin_endpoint9_valid,
    output stream_pin_endpoint9_ready,
    output stream_pin_endpoint9_reserved,
    output stream_pin_endpoint9_quota,
    output stream_pin_endpoint9_enqueue,
    output stream_pin_endpoint9_release,
    output stream_pin_endpoint9_publication,
    input stream_pin_endpoint9_offer_credit,
    output [7:0] stream_pin_endpoint9_field0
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
    string siderix_stream_pl_grants;
    string siderix_stream_ps_dl0;
    string siderix_stream_ps_dl1;
    string siderix_stream_ps_ul0;
    string siderix_stream_ps_ul1;
    string siderix_stream_dl0;
    string siderix_stream_dl1;
    string siderix_stream_ul0;
    string siderix_stream_ul1;
    string siderix_stream_config_applied;
    `endif
    // M14 kernel interface contract:
//   param `pl_grants` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `pl_grants`
//   param `ps_dl0` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `ps_dl0`
//   param `ps_dl1` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `ps_dl1`
//   param `ps_ul0` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `ps_ul0`
//   param `ps_ul1` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `ps_ul1`
//   param `dl0` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `dl0`
//   param `dl1` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `dl1`
//   param `ul0` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `ul0`
//   param `ul1` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `ul1`
//   param `config_applied` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `config_applied`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg launch_seen_q = 1'd0;
reg blk18000001_r0_token_q = 1'd0;
reg blk18000002_r0_token_q = 1'd0;
reg blk18000003_r0_token_q = 1'd0;
reg blk18000004_r0_token_q = 1'd0;
reg blk18000005_r0_token_q = 1'd0;
reg blk18000006_r0_token_q = 1'd0;
reg blk18000007_r0_token_q = 1'd0;
reg blk18000008_r0_token_q = 1'd0;
reg blk18000009_r0_token_q = 1'd0;
reg blk18000011_r0_token_q = 1'd0;
reg blk18000012_r0_token_q = 1'd0;
reg blk18000014_r0_token_q = 1'd0;
reg blk18000015_r0_token_q = 1'd0;
reg blk18000018_r0_token_q = 1'd0;
reg blk18000019_r0_token_q = 1'd0;
reg blk18000020_r0_token_q = 1'd0;
reg blk18000021_r0_token_q = 1'd0;
reg blk18000022_r0_token_q = 1'd0;
reg blk18000023_r0_token_q = 1'd0;
reg blk18000024_r0_token_q = 1'd0;
reg blk18000025_r0_token_q = 1'd0;
reg blk18000026_r0_token_q = 1'd0;
reg blk18000027_r0_token_q = 1'd0;
reg blk18000028_r0_token_q = 1'd0;
reg blk18000029_r0_token_q = 1'd0;
reg blk18000030_r0_token_q = 1'd0;
reg blk18000031_r0_token_q = 1'd0;
reg blk18000032_r0_token_q = 1'd0;
reg blk18000033_r0_token_q = 1'd0;
reg blk18000034_r0_token_q = 1'd0;
reg blk18000035_r0_token_q = 1'd0;
reg blk18000036_r0_token_q = 1'd0;
reg blk18000037_r0_token_q = 1'd0;
reg blk18000038_r0_token_q = 1'd0;
reg blk18000039_r0_token_q = 1'd0;
reg blk18000040_r0_token_q = 1'd0;
reg blk18000041_r0_token_q = 1'd0;
reg blk18000042_r0_token_q = 1'd0;
reg blk18000043_r0_token_q = 1'd0;
reg blk18000044_r0_token_q = 1'd0;
reg blk18000045_r0_token_q = 1'd0;
reg blk18000046_r0_token_q = 1'd0;
reg blk18000047_r0_token_q = 1'd0;
reg blk18000048_r0_token_q = 1'd0;
reg blk18000049_r0_token_q = 1'd0;
reg blk18000050_r0_token_q = 1'd0;
reg blk18000051_r0_token_q = 1'd0;
reg stream_capture_b6_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b25_c0_p1_full_r0 = 1'd0;
reg stream_capture_b25_c0_p1_acquired_q = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_capture_b28_c0_p2_full_r0 = 1'd0;
reg stream_capture_b28_c0_p2_acquired_q = 1'd0;
reg input_capture_p2_owner_q = 1'd0;
reg endpoint2_ready_q = 1'd0;
reg stream_capture_b31_c0_p3_full_r0 = 1'd0;
reg stream_capture_b31_c0_p3_acquired_q = 1'd0;
reg input_capture_p3_owner_q = 1'd0;
reg endpoint3_ready_q = 1'd0;
reg stream_capture_b33_c0_p4_full_r0 = 1'd0;
reg stream_capture_b33_c0_p4_acquired_q = 1'd0;
reg input_capture_p4_owner_q = 1'd0;
reg endpoint4_ready_q = 1'd0;
reg [1:0] scalar_stage_r0 = 2'd0;
wire blk18000001_r0_live = blk18000001_r0_token_q;
wire [1:0] blk18000001_commit = {1'd0, blk18000001_r0_live};
wire [7:0] direct_out_b18000001_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000001_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b18000001_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd3));
wire blk18000002_r0_live = blk18000002_r0_token_q;
wire direct_out_b18000002_c0_s0_use_e0_exclude_c0_s0;
wire blk18000003_r0_live = blk18000003_r0_token_q;
wire [1:0] direct_out_b18000003_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000003_c0_s2_use_e0_exclude_c0_s2 = (!(|{{30{1'b0}}, direct_out_b18000003_c0_s0_use_e0_exclude_c0_s0}));
wire blk18000004_r0_live = blk18000004_r0_token_q;
wire [1:0] blk18000004_commit = {1'd0, blk18000004_r0_live};
wire [7:0] direct_out_b18000004_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000004_c0_s1_use_e0_exclude_c0_s1 = (!(|{{24{(($signed(direct_out_b18000004_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b18000004_c0_s0_use_e0_exclude_c0_s0}));
wire blk18000005_r0_live = blk18000005_r0_token_q;
wire [1:0] blk18000005_commit = {1'd0, blk18000005_r0_live};
wire blk18000006_r0_live = blk18000006_r0_token_q;
wire blk18000006_r0_c0_active = (blk18000006_r0_live & (!(|scalar_stage_r0)));
wire blk18000006_r0_c1_active = (blk18000006_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk18000006_r0_c2_active = (blk18000006_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk18000006_r0_c3_active = (blk18000006_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [3:0] blk18000006_commit = {blk18000006_r0_c3_active, blk18000006_r0_c2_active, blk18000006_r0_c1_active, blk18000006_r0_c0_active};
wire blk18000006_c2_branch_use_e2;
wire blk18000007_r0_live = blk18000007_r0_token_q;
wire blk18000007_c0_branch_use_e0;
wire blk18000008_r0_live = blk18000008_r0_token_q;
wire blk18000008_c0_branch_use_e0;
wire blk18000009_r0_live = blk18000009_r0_token_q;
wire blk18000009_c0_branch_use_e0;
wire blk18000009_c0_branch_0f_use_e0;
wire blk18000009_c0_branch_1t_use_e0;
wire blk18000009_c0_branch_1f_use_e0;
wire blk18000011_r0_live = blk18000011_r0_token_q;
wire [31:0] direct_out_b18000011_c0_s0_use_e0_exclude_c0_s0;
wire blk18000011_c0_branch_use_e0 = ($unsigned(direct_out_b18000011_c0_s0_use_e0_exclude_c0_s0) < $unsigned(32'd2));
wire blk18000012_r0_live = blk18000012_r0_token_q;
wire blk18000012_c0_branch_use_e0;
wire blk18000012_c0_branch_0f_use_e0;
wire blk18000012_c0_branch_1t_use_e0;
wire blk18000012_c0_branch_1f_use_e0;
wire blk18000014_r0_live = blk18000014_r0_token_q;
wire blk18000015_r0_live = blk18000015_r0_token_q;
wire [1:0] blk18000015_commit = {1'd0, blk18000015_r0_live};
wire [7:0] direct_out_b18000015_c0_s1_use_e0_exclude_c0_s1;
wire [1:0] direct_out_b18000015_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b18000015_c0_s1_use_e0_exclude_c0_s1[1:0] & 2'd2);
wire direct_out_b18000015_c0_s4_use_e0_exclude_c0_s4 = (!(|{{30{1'b0}}, direct_out_b18000015_c0_s2_use_e0_exclude_c0_s2}));
wire blk18000018_r0_live = blk18000018_r0_token_q;
wire [27:0] direct_out_b18000018_c0_s0_use_e0_exclude_c0_s0;
wire [2:0] direct_out_b18000018_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b18000018_c0_s0_use_e0_exclude_c0_s0[2:0] & 3'd6);
wire direct_out_b18000018_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b18000018_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [2:0] direct_out_b18000018_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b18000018_c0_s2_use_e0_exclude_c0_s2 ? 3'd6 : 3'd0);
wire [28:0] direct_out_b18000018_c0_s4_use_e0_exclude_c0_s4 = ({{26{1'b0}}, direct_out_b18000018_c0_s3_use_e0_exclude_c0_s3} + {{1{1'b0}}, direct_out_b18000018_c0_s0_use_e0_exclude_c0_s0});
wire [7:0] direct_out_b18000018_c0_s5_use_e0_exclude_c0_s5 = direct_out_b18000018_c0_s4_use_e0_exclude_c0_s4[7:0];
wire [2:0] direct_out_b18000018_c0_s6_use_e0_exclude_c0_s6 = direct_out_b18000018_c0_s5_use_e0_exclude_c0_s5[2:0];
wire blk18000019_r0_live = blk18000019_r0_token_q;
wire [3:0] direct_out_b18000019_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000019_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{28{1'b0}}, direct_out_b18000019_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd4));
wire [2:0] direct_out_b18000019_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b18000019_c0_s1_use_e0_exclude_c0_s1 ? 3'd6 : 3'd0);
wire [31:0] direct_out_b18000019_c0_s3_use_e0_exclude_c0_s3;
wire [7:0] direct_out_b18000019_c0_s4_use_e0_exclude_c0_s4 = direct_out_b18000019_c0_s3_use_e0_exclude_c0_s3[7:0];
wire [2:0] direct_out_b18000019_c0_s5_use_e0_exclude_c0_s5 = direct_out_b18000019_c0_s4_use_e0_exclude_c0_s4[2:0];
wire direct_out_b18000019_c0_s7_use_e0_exclude_c0_s7 = ($unsigned({{28{1'b0}}, direct_out_b18000019_c0_s0_use_e0_exclude_c0_s0}) < $unsigned(32'd6));
wire blk18000020_r0_live = blk18000020_r0_token_q;
wire [1:0] blk18000020_commit = {1'd0, blk18000020_r0_live};
wire [7:0] direct_out_b18000020_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b18000020_c0_s3_use_e0_exclude_c0_s3 = (|{{24{1'b0}}, direct_out_b18000020_c0_s1_use_e0_exclude_c0_s1});
wire blk18000021_r0_live = blk18000021_r0_token_q;
wire [7:0] direct_out_b18000021_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000021_c0_s1_use_e0_exclude_c0_s1 = (!(|{{24{(($signed(direct_out_b18000021_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b18000021_c0_s0_use_e0_exclude_c0_s0}));
wire blk18000022_r0_live = blk18000022_r0_token_q;
wire blk18000023_r0_live = blk18000023_r0_token_q;
wire [1:0] blk18000023_commit = {1'd0, blk18000023_r0_live};
wire blk18000024_r0_live = blk18000024_r0_token_q;
wire [2:0] direct_out_b18000024_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000024_c0_s2_use_e0_exclude_c0_s2 = (!(|{{29{1'b0}}, direct_out_b18000024_c0_s0_use_e0_exclude_c0_s0}));
wire blk18000025_r0_live = blk18000025_r0_token_q;
wire blk18000025_r0_c0_active = (blk18000025_r0_live & (!scalar_stage_r0[0]));
wire blk18000025_r0_c1_active = (blk18000025_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk18000025_r0_c0_commit;
wire [1:0] blk18000025_commit = {blk18000025_r0_c1_active, blk18000025_r0_c0_commit};
wire blk18000026_r0_live = blk18000026_r0_token_q;
wire [1:0] blk18000026_commit = {1'd0, blk18000026_r0_live};
wire blk18000027_r0_live = blk18000027_r0_token_q;
wire [3:0] direct_out_b18000027_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000027_c0_s2_use_e0_exclude_c0_s2 = (!(|{{28{1'b0}}, direct_out_b18000027_c0_s0_use_e0_exclude_c0_s0}));
wire blk18000028_r0_live = blk18000028_r0_token_q;
wire blk18000028_r0_c0_active = (blk18000028_r0_live & (!scalar_stage_r0[0]));
wire blk18000028_r0_c1_active = (blk18000028_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk18000028_r0_c0_commit;
wire [1:0] blk18000028_commit = {blk18000028_r0_c1_active, blk18000028_r0_c0_commit};
wire blk18000029_r0_live = blk18000029_r0_token_q;
wire [1:0] blk18000029_commit = {1'd0, blk18000029_r0_live};
wire blk18000030_r0_live = blk18000030_r0_token_q;
wire [4:0] direct_out_b18000030_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000030_c0_s2_use_e0_exclude_c0_s2 = (!(|{{27{1'b0}}, direct_out_b18000030_c0_s0_use_e0_exclude_c0_s0}));
wire blk18000031_r0_live = blk18000031_r0_token_q;
wire blk18000031_r0_c0_active = (blk18000031_r0_live & (!scalar_stage_r0[0]));
wire blk18000031_r0_c1_active = (blk18000031_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk18000031_r0_c0_commit;
wire [1:0] blk18000031_commit = {blk18000031_r0_c1_active, blk18000031_r0_c0_commit};
wire blk18000032_r0_live = blk18000032_r0_token_q;
wire [1:0] blk18000032_commit = {1'd0, blk18000032_r0_live};
wire direct_out_b18000032_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint4_peer);
wire blk18000033_r0_live = blk18000033_r0_token_q;
wire blk18000033_r0_c0_active = (blk18000033_r0_live & (!scalar_stage_r0[0]));
wire blk18000033_r0_c1_active = (blk18000033_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk18000033_r0_c0_commit;
wire [1:0] blk18000033_commit = {blk18000033_r0_c1_active, blk18000033_r0_c0_commit};
wire blk18000034_r0_live = blk18000034_r0_token_q;
wire [3:0] direct_out_b18000034_c0_s0_use_e0_exclude_c0_s0;
wire [4:0] direct_out_b18000034_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, direct_out_b18000034_c0_s0_use_e0_exclude_c0_s0} + 5'd31);
wire blk18000034_c0_branch_use_e0 = ($unsigned({{27{(($signed(direct_out_b18000034_c0_s1_use_e0_exclude_c0_s1) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b18000034_c0_s1_use_e0_exclude_c0_s1}) < $unsigned(32'd3));
wire blk18000035_r0_live = blk18000035_r0_token_q;
wire blk18000035_c0_branch_use_e0;
wire blk18000036_r0_live = blk18000036_r0_token_q;
wire [7:0] direct_out_b18000036_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b18000036_c0_s3_use_e0_exclude_c0_s3 = (!(|{{24{(($signed(direct_out_b18000036_c0_s1_use_e0_exclude_c0_s1) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b18000036_c0_s1_use_e0_exclude_c0_s1}));
wire blk18000037_r0_live = blk18000037_r0_token_q;
wire blk18000038_r0_live = blk18000038_r0_token_q;
wire blk18000039_r0_live = blk18000039_r0_token_q;
wire blk18000039_r0_c0_commit = (blk18000039_r0_live & stream_pin_endpoint9_available);
wire blk18000040_r0_live = blk18000040_r0_token_q;
wire [1:0] blk18000040_commit = {1'd0, blk18000040_r0_live};
wire direct_out_b18000040_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint5_offer_credit);
wire blk18000041_r0_live = blk18000041_r0_token_q;
wire blk18000041_r0_c0_commit = (blk18000041_r0_live & stream_pin_endpoint5_available);
wire blk18000042_r0_live = blk18000042_r0_token_q;
wire [2:0] direct_out_b18000042_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000042_c0_s2_use_e0_exclude_c0_s2 = (!(|{{29{1'b0}}, direct_out_b18000042_c0_s0_use_e0_exclude_c0_s0}));
wire blk18000043_r0_live = blk18000043_r0_token_q;
wire [1:0] blk18000043_commit = {1'd0, blk18000043_r0_live};
wire direct_out_b18000043_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint6_offer_credit);
wire blk18000044_r0_live = blk18000044_r0_token_q;
wire blk18000044_r0_c0_commit = (blk18000044_r0_live & stream_pin_endpoint6_available);
wire blk18000045_r0_live = blk18000045_r0_token_q;
wire [3:0] direct_out_b18000045_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000045_c0_s2_use_e0_exclude_c0_s2 = (!(|{{28{1'b0}}, direct_out_b18000045_c0_s0_use_e0_exclude_c0_s0}));
wire blk18000046_r0_live = blk18000046_r0_token_q;
wire [1:0] blk18000046_commit = {1'd0, blk18000046_r0_live};
wire direct_out_b18000046_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint7_offer_credit);
wire blk18000047_r0_live = blk18000047_r0_token_q;
wire blk18000047_r0_c0_commit = (blk18000047_r0_live & stream_pin_endpoint7_available);
wire blk18000048_r0_live = blk18000048_r0_token_q;
wire [4:0] direct_out_b18000048_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000048_c0_s2_use_e0_exclude_c0_s2 = (!(|{{27{1'b0}}, direct_out_b18000048_c0_s0_use_e0_exclude_c0_s0}));
wire blk18000049_r0_live = blk18000049_r0_token_q;
wire [1:0] blk18000049_commit = {1'd0, blk18000049_r0_live};
wire direct_out_b18000049_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint8_offer_credit);
wire blk18000050_r0_live = blk18000050_r0_token_q;
wire blk18000050_r0_c0_commit = (blk18000050_r0_live & stream_pin_endpoint8_available);
wire blk18000051_r0_live = blk18000051_r0_token_q;
wire [7:0] direct_out_b18000051_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b18000051_c0_s1_use_e0_exclude_c0_s1 = (!(|{{24{(($signed(direct_out_b18000051_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b18000051_c0_s0_use_e0_exclude_c0_s0}));
wire blk18000001_r0_take_0 = (blk18000001_r0_live & direct_out_b18000001_c0_s1_use_e0_exclude_c0_s1);
wire blk18000001_r0_take_1 = (blk18000001_r0_live & (!direct_out_b18000001_c0_s1_use_e0_exclude_c0_s1));
wire blk18000002_r0_take_0 = (blk18000002_r0_live & direct_out_b18000002_c0_s0_use_e0_exclude_c0_s0);
wire blk18000002_r0_take_1 = (blk18000002_r0_live & (!direct_out_b18000002_c0_s0_use_e0_exclude_c0_s0));
wire blk18000003_r0_take_0 = (blk18000003_r0_live & direct_out_b18000003_c0_s2_use_e0_exclude_c0_s2);
wire blk18000003_r0_take_1 = (blk18000003_r0_live & (!direct_out_b18000003_c0_s2_use_e0_exclude_c0_s2));
wire blk18000004_r0_take_0 = (blk18000004_r0_live & direct_out_b18000004_c0_s1_use_e0_exclude_c0_s1);
wire blk18000004_r0_take_1 = (blk18000004_r0_live & (!direct_out_b18000004_c0_s1_use_e0_exclude_c0_s1));
wire blk18000005_r0_take_0 = (blk18000005_r0_live & stream_pin_endpoint9_offer_credit);
wire blk18000005_r0_take_1 = (blk18000005_r0_live & (!stream_pin_endpoint9_offer_credit));
wire blk18000006_r0_take_0 = (blk18000006_r0_c2_active & blk18000006_c2_branch_use_e2);
wire blk18000006_r0_take_1 = (blk18000006_r0_c2_active & (!blk18000006_c2_branch_use_e2));
wire blk18000007_r0_take_0 = (blk18000007_r0_live & blk18000007_c0_branch_use_e0);
wire blk18000007_r0_take_1 = (blk18000007_r0_live & (!blk18000007_c0_branch_use_e0));
wire blk18000008_r0_take_0 = (blk18000008_r0_live & blk18000008_c0_branch_use_e0);
wire blk18000008_r0_take_1 = (blk18000008_r0_live & (!blk18000008_c0_branch_use_e0));
wire blk18000009_r0_take_0 = (blk18000009_r0_live & blk18000009_c0_branch_use_e0);
wire blk18000009_r0_take_1 = ((blk18000009_r0_live & blk18000009_c0_branch_0f_use_e0) & blk18000009_c0_branch_1t_use_e0);
wire blk18000009_r0_take_2 = ((blk18000009_r0_live & blk18000009_c0_branch_0f_use_e0) & blk18000009_c0_branch_1f_use_e0);
wire blk18000011_r0_take_0 = (blk18000011_r0_live & blk18000011_c0_branch_use_e0);
wire blk18000011_r0_take_1 = (blk18000011_r0_live & (!blk18000011_c0_branch_use_e0));
wire blk18000012_r0_take_0 = (blk18000012_r0_live & blk18000012_c0_branch_use_e0);
wire blk18000012_r0_take_1 = ((blk18000012_r0_live & blk18000012_c0_branch_0f_use_e0) & blk18000012_c0_branch_1t_use_e0);
wire blk18000012_r0_take_2 = ((blk18000012_r0_live & blk18000012_c0_branch_0f_use_e0) & blk18000012_c0_branch_1f_use_e0);
wire blk18000015_r0_take_0 = (blk18000015_r0_live & direct_out_b18000015_c0_s4_use_e0_exclude_c0_s4);
wire blk18000015_r0_take_1 = (blk18000015_r0_live & (!direct_out_b18000015_c0_s4_use_e0_exclude_c0_s4));
wire blk18000020_r0_take_0 = (blk18000020_r0_live & direct_out_b18000020_c0_s3_use_e0_exclude_c0_s3);
wire blk18000020_r0_take_1 = (blk18000020_r0_live & (!direct_out_b18000020_c0_s3_use_e0_exclude_c0_s3));
wire blk18000021_r0_take_0 = (blk18000021_r0_live & direct_out_b18000021_c0_s1_use_e0_exclude_c0_s1);
wire blk18000021_r0_take_1 = (blk18000021_r0_live & (!direct_out_b18000021_c0_s1_use_e0_exclude_c0_s1));
wire blk18000023_r0_take_0 = (blk18000023_r0_live & stream_pin_endpoint1_peer);
wire blk18000023_r0_take_1 = (blk18000023_r0_live & (!stream_pin_endpoint1_peer));
wire blk18000024_r0_take_0 = (blk18000024_r0_live & direct_out_b18000024_c0_s2_use_e0_exclude_c0_s2);
wire blk18000024_r0_take_1 = (blk18000024_r0_live & (!direct_out_b18000024_c0_s2_use_e0_exclude_c0_s2));
wire blk18000026_r0_take_0 = (blk18000026_r0_live & stream_pin_endpoint2_peer);
wire blk18000026_r0_take_1 = (blk18000026_r0_live & (!stream_pin_endpoint2_peer));
wire blk18000027_r0_take_0 = (blk18000027_r0_live & direct_out_b18000027_c0_s2_use_e0_exclude_c0_s2);
wire blk18000027_r0_take_1 = (blk18000027_r0_live & (!direct_out_b18000027_c0_s2_use_e0_exclude_c0_s2));
wire blk18000029_r0_take_0 = (blk18000029_r0_live & stream_pin_endpoint3_peer);
wire blk18000029_r0_take_1 = (blk18000029_r0_live & (!stream_pin_endpoint3_peer));
wire blk18000030_r0_take_0 = (blk18000030_r0_live & direct_out_b18000030_c0_s2_use_e0_exclude_c0_s2);
wire blk18000030_r0_take_1 = (blk18000030_r0_live & (!direct_out_b18000030_c0_s2_use_e0_exclude_c0_s2));
wire blk18000032_r0_take_0 = (blk18000032_r0_live & direct_out_b18000032_c0_s2_use_e0_exclude_c0_s2);
wire blk18000032_r0_take_1 = (blk18000032_r0_live & (!direct_out_b18000032_c0_s2_use_e0_exclude_c0_s2));
wire blk18000034_r0_take_0 = (blk18000034_r0_live & blk18000034_c0_branch_use_e0);
wire blk18000034_r0_take_1 = (blk18000034_r0_live & (!blk18000034_c0_branch_use_e0));
wire blk18000035_r0_take_0 = (blk18000035_r0_live & blk18000035_c0_branch_use_e0);
wire blk18000035_r0_take_1 = (blk18000035_r0_live & (!blk18000035_c0_branch_use_e0));
wire blk18000036_r0_take_0 = (blk18000036_r0_live & direct_out_b18000036_c0_s3_use_e0_exclude_c0_s3);
wire blk18000036_r0_take_1 = (blk18000036_r0_live & (!direct_out_b18000036_c0_s3_use_e0_exclude_c0_s3));
wire blk18000040_r0_take_0 = (blk18000040_r0_live & direct_out_b18000040_c0_s2_use_e0_exclude_c0_s2);
wire blk18000040_r0_take_1 = (blk18000040_r0_live & (!direct_out_b18000040_c0_s2_use_e0_exclude_c0_s2));
wire blk18000042_r0_take_0 = (blk18000042_r0_live & direct_out_b18000042_c0_s2_use_e0_exclude_c0_s2);
wire blk18000042_r0_take_1 = (blk18000042_r0_live & (!direct_out_b18000042_c0_s2_use_e0_exclude_c0_s2));
wire blk18000043_r0_take_0 = (blk18000043_r0_live & direct_out_b18000043_c0_s2_use_e0_exclude_c0_s2);
wire blk18000043_r0_take_1 = (blk18000043_r0_live & (!direct_out_b18000043_c0_s2_use_e0_exclude_c0_s2));
wire blk18000045_r0_take_0 = (blk18000045_r0_live & direct_out_b18000045_c0_s2_use_e0_exclude_c0_s2);
wire blk18000045_r0_take_1 = (blk18000045_r0_live & (!direct_out_b18000045_c0_s2_use_e0_exclude_c0_s2));
wire blk18000046_r0_take_0 = (blk18000046_r0_live & direct_out_b18000046_c0_s2_use_e0_exclude_c0_s2);
wire blk18000046_r0_take_1 = (blk18000046_r0_live & (!direct_out_b18000046_c0_s2_use_e0_exclude_c0_s2));
wire blk18000048_r0_take_0 = (blk18000048_r0_live & direct_out_b18000048_c0_s2_use_e0_exclude_c0_s2);
wire blk18000048_r0_take_1 = (blk18000048_r0_live & (!direct_out_b18000048_c0_s2_use_e0_exclude_c0_s2));
wire blk18000049_r0_take_0 = (blk18000049_r0_live & direct_out_b18000049_c0_s2_use_e0_exclude_c0_s2);
wire blk18000049_r0_take_1 = (blk18000049_r0_live & (!direct_out_b18000049_c0_s2_use_e0_exclude_c0_s2));
wire blk18000006_r0_reset = (blk18000004_r0_take_0 | (blk18000006_r0_take_0 | blk18000006_r0_take_1));
wire blk18000025_r0_reset = (blk18000023_r0_take_0 | blk18000025_r0_c1_active);
wire blk18000028_r0_reset = (blk18000026_r0_take_0 | blk18000028_r0_c1_active);
wire blk18000031_r0_reset = (blk18000029_r0_take_0 | blk18000031_r0_c1_active);
wire blk18000033_r0_reset = (blk18000032_r0_take_1 | blk18000033_r0_c1_active);
wire stream_capture_b6_c1_p0_take_r0;
wire stream_capture_b6_c1_p0_present = (blk18000006_r0_c1_active & (stream_capture_b6_c1_p0_full_r0 | stream_capture_b6_c1_p0_take_r0));
wire stream_capture_b6_c1_p0_write = ((blk18000006_r0_c1_active & (!(stream_capture_b6_c1_p0_full_r0 | stream_capture_b6_c1_p0_take_r0))) | stream_capture_b6_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b25_c0_p1_take_r0;
wire stream_capture_b25_c0_p1_ready_r0 = (stream_capture_b25_c0_p1_full_r0 | stream_capture_b25_c0_p1_take_r0);
wire stream_capture_b25_c0_p1_write = ((blk18000025_r0_c0_commit & (!(stream_capture_b25_c0_p1_full_r0 | stream_capture_b25_c0_p1_take_r0))) | stream_capture_b25_c0_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b28_c0_p2_take_r0;
wire stream_capture_b28_c0_p2_ready_r0 = (stream_capture_b28_c0_p2_full_r0 | stream_capture_b28_c0_p2_take_r0);
wire stream_capture_b28_c0_p2_write = ((blk18000028_r0_c0_commit & (!(stream_capture_b28_c0_p2_full_r0 | stream_capture_b28_c0_p2_take_r0))) | stream_capture_b28_c0_p2_take_r0);
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire stream_capture_b31_c0_p3_take_r0;
wire stream_capture_b31_c0_p3_ready_r0 = (stream_capture_b31_c0_p3_full_r0 | stream_capture_b31_c0_p3_take_r0);
wire stream_capture_b31_c0_p3_write = ((blk18000031_r0_c0_commit & (!(stream_capture_b31_c0_p3_full_r0 | stream_capture_b31_c0_p3_take_r0))) | stream_capture_b31_c0_p3_take_r0);
wire endpoint3_ready = endpoint3_ready_q;
wire endpoint3_handshake = (stream_pin_endpoint3_peer & endpoint3_ready);
wire stream_capture_b33_c0_p4_take_r0;
wire stream_capture_b33_c0_p4_ready_r0 = (stream_capture_b33_c0_p4_full_r0 | stream_capture_b33_c0_p4_take_r0);
wire stream_capture_b33_c0_p4_write = ((blk18000033_r0_c0_commit & (!(stream_capture_b33_c0_p4_full_r0 | stream_capture_b33_c0_p4_take_r0))) | stream_capture_b33_c0_p4_take_r0);
wire endpoint4_ready = endpoint4_ready_q;
wire endpoint4_handshake = (stream_pin_endpoint4_peer & endpoint4_ready);
wire [31:0] stream_payload_b41_c0_p5_r0_f0;
wire [31:0] stream_payload_b41_c0_p5_r0_f1;
wire [31:0] stream_payload_b41_c0_p5_r0_f2;
wire [31:0] stream_payload_b41_c0_p5_r0_f3;
wire [31:0] stream_payload_b41_c0_p5_r0_f4;
wire [31:0] stream_payload_b41_c0_p5_r0_f5;
wire [31:0] stream_payload_b41_c0_p5_r0_f6;
wire [31:0] stream_payload_b41_c0_p5_r0_f7;
wire [31:0] stream_payload_b44_c0_p6_r0_f0;
wire [31:0] stream_payload_b44_c0_p6_r0_f1;
wire [31:0] stream_payload_b44_c0_p6_r0_f2;
wire [31:0] stream_payload_b44_c0_p6_r0_f3;
wire [31:0] stream_payload_b44_c0_p6_r0_f4;
wire [31:0] stream_payload_b44_c0_p6_r0_f5;
wire [31:0] stream_payload_b44_c0_p6_r0_f6;
wire [31:0] stream_payload_b44_c0_p6_r0_f7;
wire [31:0] stream_payload_b47_c0_p7_r0_f0;
wire [31:0] stream_payload_b47_c0_p7_r0_f1;
wire [31:0] stream_payload_b47_c0_p7_r0_f2;
wire [31:0] stream_payload_b47_c0_p7_r0_f3;
wire [31:0] stream_payload_b47_c0_p7_r0_f4;
wire [31:0] stream_payload_b47_c0_p7_r0_f5;
wire [31:0] stream_payload_b47_c0_p7_r0_f6;
wire [31:0] stream_payload_b47_c0_p7_r0_f7;
wire [31:0] stream_payload_b50_c0_p8_r0_f0;
wire [31:0] stream_payload_b50_c0_p8_r0_f1;
wire [31:0] stream_payload_b50_c0_p8_r0_f2;
wire [31:0] stream_payload_b50_c0_p8_r0_f3;
wire [31:0] stream_payload_b50_c0_p8_r0_f4;
wire [31:0] stream_payload_b50_c0_p8_r0_f5;
wire [31:0] stream_payload_b50_c0_p8_r0_f6;
wire [31:0] stream_payload_b50_c0_p8_r0_f7;
wire [31:0] blk18000006_write_1_1_4120_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk18000006_write_1_1_4285_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk18000006_write_1_1_4286_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk18000006_write_1_1_4287_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk18000006_write_1_1_4288_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk18000006_write_1_1_4289_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk18000006_write_1_1_4290_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk18000006_write_1_1_4291_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk18000025_write_1_0_4166_data = stream_pin_endpoint1_ingress0[31:0];
wire [31:0] blk18000025_write_1_0_4344_data = stream_pin_endpoint1_ingress1[31:0];
wire [31:0] blk18000025_write_1_0_4345_data = stream_pin_endpoint1_ingress2[31:0];
wire [31:0] blk18000025_write_1_0_4346_data = stream_pin_endpoint1_ingress3[31:0];
wire [31:0] blk18000025_write_1_0_4347_data = stream_pin_endpoint1_ingress4[31:0];
wire [31:0] blk18000025_write_1_0_4348_data = stream_pin_endpoint1_ingress5[31:0];
wire [31:0] blk18000025_write_1_0_4349_data = stream_pin_endpoint1_ingress6[31:0];
wire [31:0] blk18000025_write_1_0_4350_data = stream_pin_endpoint1_ingress7[31:0];
wire [31:0] blk18000028_write_1_0_4174_data = stream_pin_endpoint2_ingress0[31:0];
wire [31:0] blk18000028_write_1_0_4358_data = stream_pin_endpoint2_ingress1[31:0];
wire [31:0] blk18000028_write_1_0_4359_data = stream_pin_endpoint2_ingress2[31:0];
wire [31:0] blk18000028_write_1_0_4360_data = stream_pin_endpoint2_ingress3[31:0];
wire [31:0] blk18000028_write_1_0_4361_data = stream_pin_endpoint2_ingress4[31:0];
wire [31:0] blk18000028_write_1_0_4362_data = stream_pin_endpoint2_ingress5[31:0];
wire [31:0] blk18000028_write_1_0_4363_data = stream_pin_endpoint2_ingress6[31:0];
wire [31:0] blk18000028_write_1_0_4364_data = stream_pin_endpoint2_ingress7[31:0];
wire [31:0] blk18000031_write_1_0_4182_data = stream_pin_endpoint3_ingress0[31:0];
wire [31:0] blk18000031_write_1_0_4372_data = stream_pin_endpoint3_ingress1[31:0];
wire [31:0] blk18000031_write_1_0_4373_data = stream_pin_endpoint3_ingress2[31:0];
wire [31:0] blk18000031_write_1_0_4374_data = stream_pin_endpoint3_ingress3[31:0];
wire [31:0] blk18000031_write_1_0_4375_data = stream_pin_endpoint3_ingress4[31:0];
wire [31:0] blk18000031_write_1_0_4376_data = stream_pin_endpoint3_ingress5[31:0];
wire [31:0] blk18000031_write_1_0_4377_data = stream_pin_endpoint3_ingress6[31:0];
wire [31:0] blk18000031_write_1_0_4378_data = stream_pin_endpoint3_ingress7[31:0];
wire [31:0] blk18000033_write_1_0_4190_data = stream_pin_endpoint4_ingress0[31:0];
wire [31:0] blk18000033_write_1_0_4388_data = stream_pin_endpoint4_ingress1[31:0];
wire [31:0] blk18000033_write_1_0_4389_data = stream_pin_endpoint4_ingress2[31:0];
wire [31:0] blk18000033_write_1_0_4390_data = stream_pin_endpoint4_ingress3[31:0];
wire [31:0] blk18000033_write_1_0_4391_data = stream_pin_endpoint4_ingress4[31:0];
wire [31:0] blk18000033_write_1_0_4392_data = stream_pin_endpoint4_ingress5[31:0];
wire [31:0] blk18000033_write_1_0_4393_data = stream_pin_endpoint4_ingress6[31:0];
wire [31:0] blk18000033_write_1_0_4394_data = stream_pin_endpoint4_ingress7[31:0];
wire [7:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p0_arm0 = {{6{1'b0}}, 2'd2};
wire [2:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p1_arm0 = {((({{2{1'b0}}, direct_out_b18000018_c0_s6_use_e0_exclude_c0_s6} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, direct_out_b18000018_c0_s6_use_e0_exclude_c0_s6} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, direct_out_b18000018_c0_s6_use_e0_exclude_c0_s6} >> 32'd0) & 1'b1) != 1'b0)};
wire [2:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_p1_arm0 = {((({{2{1'b0}}, direct_out_b18000019_c0_s5_use_e0_exclude_c0_s5} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, direct_out_b18000019_c0_s5_use_e0_exclude_c0_s5} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, direct_out_b18000019_c0_s5_use_e0_exclude_c0_s5} >> 32'd0) & 1'b1) != 1'b0)};
// Stationary architectural register homes (one per
// register x invocation context; never per block).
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
reg [1:0] arch_r4113;
initial arch_r4113 = 0;
reg [7:0] arch_r4114;
initial arch_r4114 = 0;
reg [7:0] arch_r4115;
initial arch_r4115 = 0;
reg [7:0] arch_r4116;
initial arch_r4116 = 0;
reg [4:0] arch_r4117;
initial arch_r4117 = 0;
reg [1:0] arch_r4118;
initial arch_r4118 = 0;
reg arch_r4119;
initial arch_r4119 = 0;
reg [31:0] arch_r4120;
initial arch_r4120 = 0;
reg [7:0] arch_r4158;
initial arch_r4158 = 0;
reg [7:0] arch_r4163;
initial arch_r4163 = 0;
reg [31:0] arch_r4166;
initial arch_r4166 = 0;
reg [31:0] arch_r4174;
initial arch_r4174 = 0;
reg [31:0] arch_r4182;
initial arch_r4182 = 0;
reg [31:0] arch_r4190;
initial arch_r4190 = 0;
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
reg [4:0] arch_r4206;
initial arch_r4206 = 0;
reg [7:0] arch_r4218;
initial arch_r4218 = 0;
reg [7:0] arch_r4220;
initial arch_r4220 = 0;
reg [7:0] arch_r4222;
initial arch_r4222 = 0;
reg [7:0] arch_r4224;
initial arch_r4224 = 0;
reg [7:0] arch_r4239;
initial arch_r4239 = 0;
reg [31:0] arch_r4285;
initial arch_r4285 = 0;
reg [31:0] arch_r4286;
initial arch_r4286 = 0;
reg [31:0] arch_r4287;
initial arch_r4287 = 0;
reg [31:0] arch_r4288;
initial arch_r4288 = 0;
reg [31:0] arch_r4289;
initial arch_r4289 = 0;
reg [31:0] arch_r4290;
initial arch_r4290 = 0;
reg [31:0] arch_r4291;
initial arch_r4291 = 0;
reg arch_r4292;
initial arch_r4292 = 0;
reg [3:0] arch_r4298;
initial arch_r4298 = 0;
reg [1:0] arch_r4343;
initial arch_r4343 = 0;
reg [31:0] arch_r4344;
initial arch_r4344 = 0;
reg [31:0] arch_r4345;
initial arch_r4345 = 0;
reg [31:0] arch_r4346;
initial arch_r4346 = 0;
reg [31:0] arch_r4347;
initial arch_r4347 = 0;
reg [31:0] arch_r4348;
initial arch_r4348 = 0;
reg [31:0] arch_r4349;
initial arch_r4349 = 0;
reg [31:0] arch_r4350;
initial arch_r4350 = 0;
reg [2:0] arch_r4357;
initial arch_r4357 = 0;
reg [31:0] arch_r4358;
initial arch_r4358 = 0;
reg [31:0] arch_r4359;
initial arch_r4359 = 0;
reg [31:0] arch_r4360;
initial arch_r4360 = 0;
reg [31:0] arch_r4361;
initial arch_r4361 = 0;
reg [31:0] arch_r4362;
initial arch_r4362 = 0;
reg [31:0] arch_r4363;
initial arch_r4363 = 0;
reg [31:0] arch_r4364;
initial arch_r4364 = 0;
reg [3:0] arch_r4371;
initial arch_r4371 = 0;
reg [31:0] arch_r4372;
initial arch_r4372 = 0;
reg [31:0] arch_r4373;
initial arch_r4373 = 0;
reg [31:0] arch_r4374;
initial arch_r4374 = 0;
reg [31:0] arch_r4375;
initial arch_r4375 = 0;
reg [31:0] arch_r4376;
initial arch_r4376 = 0;
reg [31:0] arch_r4377;
initial arch_r4377 = 0;
reg [31:0] arch_r4378;
initial arch_r4378 = 0;
reg [31:0] arch_r4388;
initial arch_r4388 = 0;
reg [31:0] arch_r4389;
initial arch_r4389 = 0;
reg [31:0] arch_r4390;
initial arch_r4390 = 0;
reg [31:0] arch_r4391;
initial arch_r4391 = 0;
reg [31:0] arch_r4392;
initial arch_r4392 = 0;
reg [31:0] arch_r4393;
initial arch_r4393 = 0;
reg [31:0] arch_r4394;
initial arch_r4394 = 0;

// FU c0.int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11[0]
wire [7:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(8),
    .SHIFT_W(5),
    .OUT_WIDTH(8),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk18000018_r0_live),
    .sel(2'd0),
    .a(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_y)
);

// FU c0.int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11[1]
wire [7:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(8),
    .SHIFT_W(5),
    .OUT_WIDTH(8),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk18000019_r0_live),
    .sel(2'd0),
    .a(8'd2),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_y)
);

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
assign stream_pin_endpoint1_field1 = stream_pin_endpoint1_ingress1;
assign stream_pin_endpoint1_field2 = stream_pin_endpoint1_ingress2;
assign stream_pin_endpoint1_field3 = stream_pin_endpoint1_ingress3;
assign stream_pin_endpoint1_field4 = stream_pin_endpoint1_ingress4;
assign stream_pin_endpoint1_field5 = stream_pin_endpoint1_ingress5;
assign stream_pin_endpoint1_field6 = stream_pin_endpoint1_ingress6;
assign stream_pin_endpoint1_field7 = stream_pin_endpoint1_ingress7;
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
assign stream_pin_endpoint4_available = stream_pin_endpoint4_peer;
assign stream_pin_endpoint4_handshake = endpoint4_handshake;
assign stream_pin_endpoint4_consume = endpoint4_handshake;
assign stream_pin_endpoint4_drained = 1'd1;
assign stream_pin_endpoint4_valid = stream_pin_endpoint4_peer;
assign stream_pin_endpoint4_ready = endpoint4_ready;
assign stream_pin_endpoint4_field0 = stream_pin_endpoint4_ingress0;
assign stream_pin_endpoint4_field1 = stream_pin_endpoint4_ingress1;
assign stream_pin_endpoint4_field2 = stream_pin_endpoint4_ingress2;
assign stream_pin_endpoint4_field3 = stream_pin_endpoint4_ingress3;
assign stream_pin_endpoint4_field4 = stream_pin_endpoint4_ingress4;
assign stream_pin_endpoint4_field5 = stream_pin_endpoint4_ingress5;
assign stream_pin_endpoint4_field6 = stream_pin_endpoint4_ingress6;
assign stream_pin_endpoint4_field7 = stream_pin_endpoint4_ingress7;
assign stream_pin_endpoint5_consume = 1'd0;
assign stream_pin_endpoint5_ready = 1'd0;
assign stream_pin_endpoint5_reserved = 1'd0;
assign stream_pin_endpoint5_quota = blk18000041_r0_live;
assign stream_pin_endpoint5_enqueue = blk18000041_r0_c0_commit;
assign stream_pin_endpoint5_release = 1'd0;
assign stream_pin_endpoint5_publication = 1'd1;
assign stream_pin_endpoint5_field0 = stream_payload_b41_c0_p5_r0_f0;
assign stream_pin_endpoint5_field1 = stream_payload_b41_c0_p5_r0_f1;
assign stream_pin_endpoint5_field2 = stream_payload_b41_c0_p5_r0_f2;
assign stream_pin_endpoint5_field3 = stream_payload_b41_c0_p5_r0_f3;
assign stream_pin_endpoint5_field4 = stream_payload_b41_c0_p5_r0_f4;
assign stream_pin_endpoint5_field5 = stream_payload_b41_c0_p5_r0_f5;
assign stream_pin_endpoint5_field6 = stream_payload_b41_c0_p5_r0_f6;
assign stream_pin_endpoint5_field7 = stream_payload_b41_c0_p5_r0_f7;
assign stream_pin_endpoint6_consume = 1'd0;
assign stream_pin_endpoint6_ready = 1'd0;
assign stream_pin_endpoint6_reserved = 1'd0;
assign stream_pin_endpoint6_quota = blk18000044_r0_live;
assign stream_pin_endpoint6_enqueue = blk18000044_r0_c0_commit;
assign stream_pin_endpoint6_release = 1'd0;
assign stream_pin_endpoint6_publication = 1'd1;
assign stream_pin_endpoint6_field0 = stream_payload_b44_c0_p6_r0_f0;
assign stream_pin_endpoint6_field1 = stream_payload_b44_c0_p6_r0_f1;
assign stream_pin_endpoint6_field2 = stream_payload_b44_c0_p6_r0_f2;
assign stream_pin_endpoint6_field3 = stream_payload_b44_c0_p6_r0_f3;
assign stream_pin_endpoint6_field4 = stream_payload_b44_c0_p6_r0_f4;
assign stream_pin_endpoint6_field5 = stream_payload_b44_c0_p6_r0_f5;
assign stream_pin_endpoint6_field6 = stream_payload_b44_c0_p6_r0_f6;
assign stream_pin_endpoint6_field7 = stream_payload_b44_c0_p6_r0_f7;
assign stream_pin_endpoint7_consume = 1'd0;
assign stream_pin_endpoint7_ready = 1'd0;
assign stream_pin_endpoint7_reserved = 1'd0;
assign stream_pin_endpoint7_quota = blk18000047_r0_live;
assign stream_pin_endpoint7_enqueue = blk18000047_r0_c0_commit;
assign stream_pin_endpoint7_release = 1'd0;
assign stream_pin_endpoint7_publication = 1'd1;
assign stream_pin_endpoint7_field0 = stream_payload_b47_c0_p7_r0_f0;
assign stream_pin_endpoint7_field1 = stream_payload_b47_c0_p7_r0_f1;
assign stream_pin_endpoint7_field2 = stream_payload_b47_c0_p7_r0_f2;
assign stream_pin_endpoint7_field3 = stream_payload_b47_c0_p7_r0_f3;
assign stream_pin_endpoint7_field4 = stream_payload_b47_c0_p7_r0_f4;
assign stream_pin_endpoint7_field5 = stream_payload_b47_c0_p7_r0_f5;
assign stream_pin_endpoint7_field6 = stream_payload_b47_c0_p7_r0_f6;
assign stream_pin_endpoint7_field7 = stream_payload_b47_c0_p7_r0_f7;
assign stream_pin_endpoint8_consume = 1'd0;
assign stream_pin_endpoint8_ready = 1'd0;
assign stream_pin_endpoint8_reserved = 1'd0;
assign stream_pin_endpoint8_quota = blk18000050_r0_live;
assign stream_pin_endpoint8_enqueue = blk18000050_r0_c0_commit;
assign stream_pin_endpoint8_release = 1'd0;
assign stream_pin_endpoint8_publication = 1'd1;
assign stream_pin_endpoint8_field0 = stream_payload_b50_c0_p8_r0_f0;
assign stream_pin_endpoint8_field1 = stream_payload_b50_c0_p8_r0_f1;
assign stream_pin_endpoint8_field2 = stream_payload_b50_c0_p8_r0_f2;
assign stream_pin_endpoint8_field3 = stream_payload_b50_c0_p8_r0_f3;
assign stream_pin_endpoint8_field4 = stream_payload_b50_c0_p8_r0_f4;
assign stream_pin_endpoint8_field5 = stream_payload_b50_c0_p8_r0_f5;
assign stream_pin_endpoint8_field6 = stream_payload_b50_c0_p8_r0_f6;
assign stream_pin_endpoint8_field7 = stream_payload_b50_c0_p8_r0_f7;
assign stream_pin_endpoint9_consume = 1'd0;
assign stream_pin_endpoint9_ready = 1'd0;
assign stream_pin_endpoint9_reserved = 1'd0;
assign stream_pin_endpoint9_quota = blk18000039_r0_live;
assign stream_pin_endpoint9_enqueue = blk18000039_r0_c0_commit;
assign stream_pin_endpoint9_release = 1'd0;
assign stream_pin_endpoint9_publication = 1'd1;
assign stream_pin_endpoint9_field0 = 8'd1;
assign direct_out_b18000001_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4118};
assign direct_out_b18000002_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r4239}) != $unsigned(32'd2));
assign direct_out_b18000003_c0_s0_use_e0_exclude_c0_s0 = (arch_r4114[1:0] & 2'd2);
assign direct_out_b18000004_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4118};
wire [3:0] direct_out_b18000006_c2_s0_use_e2_exclude_c2_s0 = arch_r4120[3:0];
assign blk18000006_c2_branch_use_e2 = (!arch_r4292);
assign blk18000007_c0_branch_use_e0 = ($signed(32'd3) < $signed({{28{1'b0}}, arch_r4298}));
assign blk18000008_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4298}) == $unsigned(32'd1));
assign blk18000009_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4298}) == $unsigned(32'd2));
assign blk18000009_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4298}) != $unsigned(32'd2));
assign blk18000009_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r4298}) == $unsigned(32'd3));
assign blk18000009_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4298}) != $unsigned(32'd3));
assign direct_out_b18000011_c0_s0_use_e0_exclude_c0_s0 = ({{28{1'b0}}, arch_r4298} + 32'd4294967291);
assign blk18000012_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4298}) == $unsigned(32'd4));
assign blk18000012_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4298}) != $unsigned(32'd4));
assign blk18000012_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r4298}) == $unsigned(32'd7));
assign blk18000012_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4298}) != $unsigned(32'd7));
wire [4:0] direct_out_b18000015_c0_s0_use_e0_exclude_c0_s0 = (arch_r4117 ^ 5'd30);
assign direct_out_b18000015_c0_s1_use_e0_exclude_c0_s1 = (arch_r4119 ? {{3{1'b0}}, direct_out_b18000015_c0_s0_use_e0_exclude_c0_s0} : arch_r4116);
assign direct_out_b18000018_c0_s0_use_e0_exclude_c0_s0 = (arch_r4120 >> 4);
assign direct_out_b18000019_c0_s0_use_e0_exclude_c0_s0 = (arch_r4285[3:0] & 4'd14);
assign direct_out_b18000019_c0_s3_use_e0_exclude_c0_s3 = ({{29{1'b0}}, direct_out_b18000019_c0_s2_use_e0_exclude_c0_s2} + arch_r4285);
wire [7:0] direct_out_b18000019_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b18000019_c0_s7_use_e0_exclude_c0_s7 ? fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_y : 8'd0);
wire [5:0] direct_out_b18000020_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, arch_r4117} ^ 6'd63);
assign direct_out_b18000020_c0_s1_use_e0_exclude_c0_s1 = (arch_r4163 & {{2{(($signed(direct_out_b18000020_c0_s0_use_e0_exclude_c0_s0) < 6'sd0) ? 1'b1 : 1'b0)}}, direct_out_b18000020_c0_s0_use_e0_exclude_c0_s0});
wire [7:0] direct_out_b18000020_c0_s4_use_e0_exclude_c0_s4 = (arch_r4163 ^ 8'd255);
wire [4:0] direct_out_b18000020_c0_s5_use_e0_exclude_c0_s5 = (arch_r4117 & direct_out_b18000020_c0_s4_use_e0_exclude_c0_s4[4:0]);
assign direct_out_b18000021_c0_s0_use_e0_exclude_c0_s0 = arch_r4163;
assign direct_out_b18000024_c0_s0_use_e0_exclude_c0_s0 = (arch_r4158[2:0] & 3'd4);
assign blk18000025_r0_c0_commit = (blk18000025_r0_c0_active & stream_capture_b25_c0_p1_ready_r0);
wire blk18000025_r0_step = (blk18000025_r0_live & ((!blk18000025_r0_c0_active) | stream_capture_b25_c0_p1_ready_r0));
assign direct_out_b18000027_c0_s0_use_e0_exclude_c0_s0 = (arch_r4158[3:0] & 4'd8);
assign blk18000028_r0_c0_commit = (blk18000028_r0_c0_active & stream_capture_b28_c0_p2_ready_r0);
wire blk18000028_r0_step = (blk18000028_r0_live & ((!blk18000028_r0_c0_active) | stream_capture_b28_c0_p2_ready_r0));
assign direct_out_b18000030_c0_s0_use_e0_exclude_c0_s0 = (arch_r4158[4:0] & 5'd16);
assign blk18000031_r0_c0_commit = (blk18000031_r0_c0_active & stream_capture_b31_c0_p3_ready_r0);
wire blk18000031_r0_step = (blk18000031_r0_live & ((!blk18000031_r0_c0_active) | stream_capture_b31_c0_p3_ready_r0));
assign blk18000033_r0_c0_commit = (blk18000033_r0_c0_active & stream_capture_b33_c0_p4_ready_r0);
wire blk18000033_r0_step = (blk18000033_r0_live & ((!blk18000033_r0_c0_active) | stream_capture_b33_c0_p4_ready_r0));
assign direct_out_b18000034_c0_s0_use_e0_exclude_c0_s0 = arch_r4198[3:0];
assign blk18000035_c0_branch_use_e0 = arch_r4119;
wire [5:0] direct_out_b18000036_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, arch_r4206} ^ 6'd63);
assign direct_out_b18000036_c0_s1_use_e0_exclude_c0_s1 = (arch_r4116 & {{2{(($signed(direct_out_b18000036_c0_s0_use_e0_exclude_c0_s0) < 6'sd0) ? 1'b1 : 1'b0)}}, direct_out_b18000036_c0_s0_use_e0_exclude_c0_s0});
wire [4:0] direct_out_b18000037_c0_s0_use_e0_exclude_c0_s0 = (arch_r4206 | arch_r4117);
wire [7:0] direct_out_b18000041_c0_s0_use_e0_exclude_c0_s0 = (arch_r4114 & 8'd253);
assign direct_out_b18000042_c0_s0_use_e0_exclude_c0_s0 = (arch_r4218[2:0] & 3'd4);
wire [7:0] direct_out_b18000044_c0_s0_use_e0_exclude_c0_s0 = (arch_r4218 & 8'd251);
assign direct_out_b18000045_c0_s0_use_e0_exclude_c0_s0 = (arch_r4220[3:0] & 4'd8);
wire [7:0] direct_out_b18000047_c0_s0_use_e0_exclude_c0_s0 = (arch_r4220 & 8'd247);
assign direct_out_b18000048_c0_s0_use_e0_exclude_c0_s0 = (arch_r4222[4:0] & 5'd16);
wire [7:0] direct_out_b18000050_c0_s0_use_e0_exclude_c0_s0 = (arch_r4222 & 8'd239);
assign direct_out_b18000051_c0_s0_use_e0_exclude_c0_s0 = arch_r4224;
wire [1:0] direct_out_b18000051_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b18000051_c0_s1_use_e0_exclude_c0_s1 ? arch_r4113 : 2'd2);
assign stream_capture_b6_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake)))) & blk18000006_r0_c0_active) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b25_c0_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
wire input_capture_p1_next_owner = (((!(endpoint1_ready & (!endpoint1_handshake))) & (((!((stream_capture_b25_c0_p1_acquired_q | stream_capture_b25_c0_p1_take_r0) & (!blk18000023_r0_take_0))) & (blk18000025_r0_live | blk18000023_r0_take_0)) & (!(((stream_capture_b25_c0_p1_full_r0 | stream_capture_b25_c0_p1_take_r0) & (!blk18000025_r0_c1_active)) | (stream_capture_b25_c0_p1_full_r0 & stream_capture_b25_c0_p1_take_r0))))) ? 1'd0 : input_capture_p1_owner_q);
assign stream_capture_b28_c0_p2_take_r0 = (endpoint2_handshake & (!input_capture_p2_owner_q));
wire input_capture_p2_next_owner = (((!(endpoint2_ready & (!endpoint2_handshake))) & (((!((stream_capture_b28_c0_p2_acquired_q | stream_capture_b28_c0_p2_take_r0) & (!blk18000026_r0_take_0))) & (blk18000028_r0_live | blk18000026_r0_take_0)) & (!(((stream_capture_b28_c0_p2_full_r0 | stream_capture_b28_c0_p2_take_r0) & (!blk18000028_r0_c1_active)) | (stream_capture_b28_c0_p2_full_r0 & stream_capture_b28_c0_p2_take_r0))))) ? 1'd0 : input_capture_p2_owner_q);
assign stream_capture_b31_c0_p3_take_r0 = (endpoint3_handshake & (!input_capture_p3_owner_q));
wire input_capture_p3_next_owner = (((!(endpoint3_ready & (!endpoint3_handshake))) & (((!((stream_capture_b31_c0_p3_acquired_q | stream_capture_b31_c0_p3_take_r0) & (!blk18000029_r0_take_0))) & (blk18000031_r0_live | blk18000029_r0_take_0)) & (!(((stream_capture_b31_c0_p3_full_r0 | stream_capture_b31_c0_p3_take_r0) & (!blk18000031_r0_c1_active)) | (stream_capture_b31_c0_p3_full_r0 & stream_capture_b31_c0_p3_take_r0))))) ? 1'd0 : input_capture_p3_owner_q);
assign stream_capture_b33_c0_p4_take_r0 = (endpoint4_handshake & (!input_capture_p4_owner_q));
wire input_capture_p4_next_owner = (((!(endpoint4_ready & (!endpoint4_handshake))) & (((!((stream_capture_b33_c0_p4_acquired_q | stream_capture_b33_c0_p4_take_r0) & (!blk18000032_r0_take_1))) & (blk18000033_r0_live | blk18000032_r0_take_1)) & (!(((stream_capture_b33_c0_p4_full_r0 | stream_capture_b33_c0_p4_take_r0) & (!blk18000033_r0_c1_active)) | (stream_capture_b33_c0_p4_full_r0 & stream_capture_b33_c0_p4_take_r0))))) ? 1'd0 : input_capture_p4_owner_q);
assign stream_payload_b41_c0_p5_r0_f0 = arch_r4112;
assign stream_payload_b41_c0_p5_r0_f1 = arch_r4110;
assign stream_payload_b41_c0_p5_r0_f2 = arch_r4102;
assign stream_payload_b41_c0_p5_r0_f3 = arch_r4101;
assign stream_payload_b41_c0_p5_r0_f4 = arch_r4097;
assign stream_payload_b41_c0_p5_r0_f5 = arch_r4098;
assign stream_payload_b41_c0_p5_r0_f6 = arch_r4099;
assign stream_payload_b41_c0_p5_r0_f7 = arch_r4100;
assign stream_payload_b44_c0_p6_r0_f0 = arch_r4112;
assign stream_payload_b44_c0_p6_r0_f1 = arch_r4110;
assign stream_payload_b44_c0_p6_r0_f2 = arch_r4102;
assign stream_payload_b44_c0_p6_r0_f3 = arch_r4101;
assign stream_payload_b44_c0_p6_r0_f4 = arch_r4097;
assign stream_payload_b44_c0_p6_r0_f5 = arch_r4098;
assign stream_payload_b44_c0_p6_r0_f6 = arch_r4099;
assign stream_payload_b44_c0_p6_r0_f7 = arch_r4100;
assign stream_payload_b47_c0_p7_r0_f0 = arch_r4112;
assign stream_payload_b47_c0_p7_r0_f1 = arch_r4110;
assign stream_payload_b47_c0_p7_r0_f2 = arch_r4102;
assign stream_payload_b47_c0_p7_r0_f3 = arch_r4101;
assign stream_payload_b47_c0_p7_r0_f4 = arch_r4097;
assign stream_payload_b47_c0_p7_r0_f5 = arch_r4098;
assign stream_payload_b47_c0_p7_r0_f6 = arch_r4099;
assign stream_payload_b47_c0_p7_r0_f7 = arch_r4100;
assign stream_payload_b50_c0_p8_r0_f0 = arch_r4112;
assign stream_payload_b50_c0_p8_r0_f1 = arch_r4110;
assign stream_payload_b50_c0_p8_r0_f2 = arch_r4102;
assign stream_payload_b50_c0_p8_r0_f3 = arch_r4101;
assign stream_payload_b50_c0_p8_r0_f4 = arch_r4097;
assign stream_payload_b50_c0_p8_r0_f5 = arch_r4098;
assign stream_payload_b50_c0_p8_r0_f6 = arch_r4099;
assign stream_payload_b50_c0_p8_r0_f7 = arch_r4100;
always @(posedge clk) begin
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk18000001_r0_token_q <= 1'd0;
    else blk18000001_r0_token_q <= ((blk18000014_r0_live | (blk18000001_r0_token_q & (!(blk18000001_r0_take_0 | blk18000001_r0_take_1)))) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk18000002_r0_token_q <= 1'd0;
    else blk18000002_r0_token_q <= (blk18000001_r0_take_1 | (blk18000002_r0_token_q & (!(blk18000002_r0_take_0 | blk18000002_r0_take_1))));
    if (!rst_n) blk18000003_r0_token_q <= 1'd0;
    else blk18000003_r0_token_q <= (blk18000002_r0_take_1 | (blk18000003_r0_token_q & (!(blk18000003_r0_take_0 | blk18000003_r0_take_1))));
    if (!rst_n) blk18000004_r0_token_q <= 1'd0;
    else blk18000004_r0_token_q <= (blk18000002_r0_take_0 | (blk18000004_r0_token_q & (!(blk18000004_r0_take_0 | blk18000004_r0_take_1))));
    if (!rst_n) blk18000005_r0_token_q <= 1'd0;
    else blk18000005_r0_token_q <= (blk18000001_r0_take_0 | (blk18000005_r0_token_q & (!(blk18000005_r0_take_0 | blk18000005_r0_take_1))));
    if (!rst_n) blk18000006_r0_token_q <= 1'd0;
    else blk18000006_r0_token_q <= (blk18000004_r0_take_0 | (blk18000006_r0_token_q & (!(blk18000006_r0_take_0 | blk18000006_r0_take_1))));
    if (!rst_n) blk18000007_r0_token_q <= 1'd0;
    else blk18000007_r0_token_q <= (blk18000006_r0_take_1 | (blk18000007_r0_token_q & (!(blk18000007_r0_take_0 | blk18000007_r0_take_1))));
    if (!rst_n) blk18000008_r0_token_q <= 1'd0;
    else blk18000008_r0_token_q <= (blk18000007_r0_take_1 | (blk18000008_r0_token_q & (!(blk18000008_r0_take_0 | blk18000008_r0_take_1))));
    if (!rst_n) blk18000009_r0_token_q <= 1'd0;
    else blk18000009_r0_token_q <= (blk18000008_r0_take_1 | (blk18000009_r0_token_q & (!((blk18000009_r0_take_0 | blk18000009_r0_take_1) | blk18000009_r0_take_2))));
    if (!rst_n) blk18000011_r0_token_q <= 1'd0;
    else blk18000011_r0_token_q <= (blk18000007_r0_take_0 | (blk18000011_r0_token_q & (!(blk18000011_r0_take_0 | blk18000011_r0_take_1))));
    if (!rst_n) blk18000012_r0_token_q <= 1'd0;
    else blk18000012_r0_token_q <= (blk18000011_r0_take_1 | (blk18000012_r0_token_q & (!((blk18000012_r0_take_0 | blk18000012_r0_take_1) | blk18000012_r0_take_2))));
    if (!rst_n) blk18000014_r0_token_q <= 1'd0;
    else blk18000014_r0_token_q <= (((((((((((((((blk18000005_r0_take_1 | blk18000009_r0_take_2) | blk18000012_r0_take_2) | blk18000018_r0_live) | blk18000020_r0_take_0) | blk18000021_r0_take_0) | blk18000022_r0_live) | blk18000030_r0_take_0) | blk18000032_r0_take_0) | blk18000034_r0_take_0) | blk18000036_r0_take_1) | blk18000037_r0_live) | blk18000038_r0_live) | blk18000039_r0_c0_commit) | blk18000051_r0_live) | (blk18000014_r0_token_q & (!blk18000014_r0_live)));
    if (!rst_n) blk18000015_r0_token_q <= 1'd0;
    else blk18000015_r0_token_q <= ((blk18000004_r0_take_1 | blk18000006_r0_take_0) | (blk18000015_r0_token_q & (!(blk18000015_r0_take_0 | blk18000015_r0_take_1))));
    if (!rst_n) blk18000018_r0_token_q <= 1'd0;
    else blk18000018_r0_token_q <= (((blk18000008_r0_take_0 | blk18000009_r0_take_0) | blk18000009_r0_take_1) | (blk18000018_r0_token_q & (!blk18000018_r0_live)));
    if (!rst_n) blk18000019_r0_token_q <= 1'd0;
    else blk18000019_r0_token_q <= (blk18000011_r0_take_0 | (blk18000019_r0_token_q & (!blk18000019_r0_live)));
    if (!rst_n) blk18000020_r0_token_q <= 1'd0;
    else blk18000020_r0_token_q <= (((blk18000012_r0_take_0 | blk18000012_r0_take_1) | blk18000019_r0_live) | (blk18000020_r0_token_q & (!(blk18000020_r0_take_0 | blk18000020_r0_take_1))));
    if (!rst_n) blk18000021_r0_token_q <= 1'd0;
    else blk18000021_r0_token_q <= (blk18000020_r0_take_1 | (blk18000021_r0_token_q & (!(blk18000021_r0_take_0 | blk18000021_r0_take_1))));
    if (!rst_n) blk18000022_r0_token_q <= 1'd0;
    else blk18000022_r0_token_q <= (blk18000021_r0_take_1 | (blk18000022_r0_token_q & (!blk18000022_r0_live)));
    if (!rst_n) blk18000023_r0_token_q <= 1'd0;
    else blk18000023_r0_token_q <= (blk18000015_r0_take_1 | (blk18000023_r0_token_q & (!(blk18000023_r0_take_0 | blk18000023_r0_take_1))));
    if (!rst_n) blk18000024_r0_token_q <= 1'd0;
    else blk18000024_r0_token_q <= ((blk18000015_r0_take_0 | blk18000023_r0_take_1) | (blk18000024_r0_token_q & (!(blk18000024_r0_take_0 | blk18000024_r0_take_1))));
    if (!rst_n) blk18000025_r0_token_q <= 1'd0;
    else blk18000025_r0_token_q <= (blk18000023_r0_take_0 | (blk18000025_r0_token_q & (!blk18000025_r0_c1_active)));
    if (!rst_n) blk18000026_r0_token_q <= 1'd0;
    else blk18000026_r0_token_q <= (blk18000024_r0_take_1 | (blk18000026_r0_token_q & (!(blk18000026_r0_take_0 | blk18000026_r0_take_1))));
    if (!rst_n) blk18000027_r0_token_q <= 1'd0;
    else blk18000027_r0_token_q <= ((blk18000024_r0_take_0 | blk18000026_r0_take_1) | (blk18000027_r0_token_q & (!(blk18000027_r0_take_0 | blk18000027_r0_take_1))));
    if (!rst_n) blk18000028_r0_token_q <= 1'd0;
    else blk18000028_r0_token_q <= (blk18000026_r0_take_0 | (blk18000028_r0_token_q & (!blk18000028_r0_c1_active)));
    if (!rst_n) blk18000029_r0_token_q <= 1'd0;
    else blk18000029_r0_token_q <= (blk18000027_r0_take_1 | (blk18000029_r0_token_q & (!(blk18000029_r0_take_0 | blk18000029_r0_take_1))));
    if (!rst_n) blk18000030_r0_token_q <= 1'd0;
    else blk18000030_r0_token_q <= ((blk18000027_r0_take_0 | blk18000029_r0_take_1) | (blk18000030_r0_token_q & (!(blk18000030_r0_take_0 | blk18000030_r0_take_1))));
    if (!rst_n) blk18000031_r0_token_q <= 1'd0;
    else blk18000031_r0_token_q <= (blk18000029_r0_take_0 | (blk18000031_r0_token_q & (!blk18000031_r0_c1_active)));
    if (!rst_n) blk18000032_r0_token_q <= 1'd0;
    else blk18000032_r0_token_q <= (blk18000030_r0_take_1 | (blk18000032_r0_token_q & (!(blk18000032_r0_take_0 | blk18000032_r0_take_1))));
    if (!rst_n) blk18000033_r0_token_q <= 1'd0;
    else blk18000033_r0_token_q <= (blk18000032_r0_take_1 | (blk18000033_r0_token_q & (!blk18000033_r0_c1_active)));
    if (!rst_n) blk18000034_r0_token_q <= 1'd0;
    else blk18000034_r0_token_q <= ((((blk18000025_r0_c1_active | blk18000028_r0_c1_active) | blk18000031_r0_c1_active) | blk18000033_r0_c1_active) | (blk18000034_r0_token_q & (!(blk18000034_r0_take_0 | blk18000034_r0_take_1))));
    if (!rst_n) blk18000035_r0_token_q <= 1'd0;
    else blk18000035_r0_token_q <= (blk18000034_r0_take_1 | (blk18000035_r0_token_q & (!(blk18000035_r0_take_0 | blk18000035_r0_take_1))));
    if (!rst_n) blk18000036_r0_token_q <= 1'd0;
    else blk18000036_r0_token_q <= (blk18000035_r0_take_1 | (blk18000036_r0_token_q & (!(blk18000036_r0_take_0 | blk18000036_r0_take_1))));
    if (!rst_n) blk18000037_r0_token_q <= 1'd0;
    else blk18000037_r0_token_q <= (blk18000035_r0_take_0 | (blk18000037_r0_token_q & (!blk18000037_r0_live)));
    if (!rst_n) blk18000038_r0_token_q <= 1'd0;
    else blk18000038_r0_token_q <= (blk18000036_r0_take_0 | (blk18000038_r0_token_q & (!blk18000038_r0_live)));
    if (!rst_n) blk18000039_r0_token_q <= 1'd0;
    else blk18000039_r0_token_q <= (blk18000005_r0_take_0 | (blk18000039_r0_token_q & (!blk18000039_r0_c0_commit)));
    if (!rst_n) blk18000040_r0_token_q <= 1'd0;
    else blk18000040_r0_token_q <= (blk18000003_r0_take_1 | (blk18000040_r0_token_q & (!(blk18000040_r0_take_0 | blk18000040_r0_take_1))));
    if (!rst_n) blk18000041_r0_token_q <= 1'd0;
    else blk18000041_r0_token_q <= (blk18000040_r0_take_1 | (blk18000041_r0_token_q & (!blk18000041_r0_c0_commit)));
    if (!rst_n) blk18000042_r0_token_q <= 1'd0;
    else blk18000042_r0_token_q <= (((blk18000003_r0_take_0 | blk18000040_r0_take_0) | blk18000041_r0_c0_commit) | (blk18000042_r0_token_q & (!(blk18000042_r0_take_0 | blk18000042_r0_take_1))));
    if (!rst_n) blk18000043_r0_token_q <= 1'd0;
    else blk18000043_r0_token_q <= (blk18000042_r0_take_1 | (blk18000043_r0_token_q & (!(blk18000043_r0_take_0 | blk18000043_r0_take_1))));
    if (!rst_n) blk18000044_r0_token_q <= 1'd0;
    else blk18000044_r0_token_q <= (blk18000043_r0_take_1 | (blk18000044_r0_token_q & (!blk18000044_r0_c0_commit)));
    if (!rst_n) blk18000045_r0_token_q <= 1'd0;
    else blk18000045_r0_token_q <= (((blk18000042_r0_take_0 | blk18000043_r0_take_0) | blk18000044_r0_c0_commit) | (blk18000045_r0_token_q & (!(blk18000045_r0_take_0 | blk18000045_r0_take_1))));
    if (!rst_n) blk18000046_r0_token_q <= 1'd0;
    else blk18000046_r0_token_q <= (blk18000045_r0_take_1 | (blk18000046_r0_token_q & (!(blk18000046_r0_take_0 | blk18000046_r0_take_1))));
    if (!rst_n) blk18000047_r0_token_q <= 1'd0;
    else blk18000047_r0_token_q <= (blk18000046_r0_take_1 | (blk18000047_r0_token_q & (!blk18000047_r0_c0_commit)));
    if (!rst_n) blk18000048_r0_token_q <= 1'd0;
    else blk18000048_r0_token_q <= (((blk18000045_r0_take_0 | blk18000046_r0_take_0) | blk18000047_r0_c0_commit) | (blk18000048_r0_token_q & (!(blk18000048_r0_take_0 | blk18000048_r0_take_1))));
    if (!rst_n) blk18000049_r0_token_q <= 1'd0;
    else blk18000049_r0_token_q <= (blk18000048_r0_take_1 | (blk18000049_r0_token_q & (!(blk18000049_r0_take_0 | blk18000049_r0_take_1))));
    if (!rst_n) blk18000050_r0_token_q <= 1'd0;
    else blk18000050_r0_token_q <= (blk18000049_r0_take_1 | (blk18000050_r0_token_q & (!blk18000050_r0_c0_commit)));
    if (!rst_n) blk18000051_r0_token_q <= 1'd0;
    else blk18000051_r0_token_q <= (((blk18000048_r0_take_0 | blk18000049_r0_take_0) | blk18000050_r0_c0_commit) | (blk18000051_r0_token_q & (!blk18000051_r0_live)));
    if (!rst_n) stream_capture_b6_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b6_c1_p0_full_r0 <= ((stream_capture_b6_c1_p0_full_r0 | stream_capture_b6_c1_p0_take_r0) & (!blk18000006_r0_c1_active));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake))) | blk18000006_r0_c0_active);
    if (!rst_n) stream_capture_b25_c0_p1_full_r0 <= 1'd0;
    else stream_capture_b25_c0_p1_full_r0 <= (((stream_capture_b25_c0_p1_full_r0 | stream_capture_b25_c0_p1_take_r0) & (!blk18000025_r0_c1_active)) | (stream_capture_b25_c0_p1_full_r0 & stream_capture_b25_c0_p1_take_r0));
    if (!rst_n) stream_capture_b25_c0_p1_acquired_q <= 1'd0;
    else stream_capture_b25_c0_p1_acquired_q <= ((stream_capture_b25_c0_p1_acquired_q | stream_capture_b25_c0_p1_take_r0) & (!blk18000023_r0_take_0));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((endpoint1_ready & (!endpoint1_handshake)) | (((!((stream_capture_b25_c0_p1_acquired_q | stream_capture_b25_c0_p1_take_r0) & (!blk18000023_r0_take_0))) & (blk18000025_r0_live | blk18000023_r0_take_0)) & (!(((stream_capture_b25_c0_p1_full_r0 | stream_capture_b25_c0_p1_take_r0) & (!blk18000025_r0_c1_active)) | (stream_capture_b25_c0_p1_full_r0 & stream_capture_b25_c0_p1_take_r0)))));
    if (!rst_n) stream_capture_b28_c0_p2_full_r0 <= 1'd0;
    else stream_capture_b28_c0_p2_full_r0 <= (((stream_capture_b28_c0_p2_full_r0 | stream_capture_b28_c0_p2_take_r0) & (!blk18000028_r0_c1_active)) | (stream_capture_b28_c0_p2_full_r0 & stream_capture_b28_c0_p2_take_r0));
    if (!rst_n) stream_capture_b28_c0_p2_acquired_q <= 1'd0;
    else stream_capture_b28_c0_p2_acquired_q <= ((stream_capture_b28_c0_p2_acquired_q | stream_capture_b28_c0_p2_take_r0) & (!blk18000026_r0_take_0));
    if (!rst_n) input_capture_p2_owner_q <= 1'd0;
    else input_capture_p2_owner_q <= input_capture_p2_next_owner;
    if (!rst_n) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ((endpoint2_ready & (!endpoint2_handshake)) | (((!((stream_capture_b28_c0_p2_acquired_q | stream_capture_b28_c0_p2_take_r0) & (!blk18000026_r0_take_0))) & (blk18000028_r0_live | blk18000026_r0_take_0)) & (!(((stream_capture_b28_c0_p2_full_r0 | stream_capture_b28_c0_p2_take_r0) & (!blk18000028_r0_c1_active)) | (stream_capture_b28_c0_p2_full_r0 & stream_capture_b28_c0_p2_take_r0)))));
    if (!rst_n) stream_capture_b31_c0_p3_full_r0 <= 1'd0;
    else stream_capture_b31_c0_p3_full_r0 <= (((stream_capture_b31_c0_p3_full_r0 | stream_capture_b31_c0_p3_take_r0) & (!blk18000031_r0_c1_active)) | (stream_capture_b31_c0_p3_full_r0 & stream_capture_b31_c0_p3_take_r0));
    if (!rst_n) stream_capture_b31_c0_p3_acquired_q <= 1'd0;
    else stream_capture_b31_c0_p3_acquired_q <= ((stream_capture_b31_c0_p3_acquired_q | stream_capture_b31_c0_p3_take_r0) & (!blk18000029_r0_take_0));
    if (!rst_n) input_capture_p3_owner_q <= 1'd0;
    else input_capture_p3_owner_q <= input_capture_p3_next_owner;
    if (!rst_n) endpoint3_ready_q <= 1'd0;
    else endpoint3_ready_q <= ((endpoint3_ready & (!endpoint3_handshake)) | (((!((stream_capture_b31_c0_p3_acquired_q | stream_capture_b31_c0_p3_take_r0) & (!blk18000029_r0_take_0))) & (blk18000031_r0_live | blk18000029_r0_take_0)) & (!(((stream_capture_b31_c0_p3_full_r0 | stream_capture_b31_c0_p3_take_r0) & (!blk18000031_r0_c1_active)) | (stream_capture_b31_c0_p3_full_r0 & stream_capture_b31_c0_p3_take_r0)))));
    if (!rst_n) stream_capture_b33_c0_p4_full_r0 <= 1'd0;
    else stream_capture_b33_c0_p4_full_r0 <= (((stream_capture_b33_c0_p4_full_r0 | stream_capture_b33_c0_p4_take_r0) & (!blk18000033_r0_c1_active)) | (stream_capture_b33_c0_p4_full_r0 & stream_capture_b33_c0_p4_take_r0));
    if (!rst_n) stream_capture_b33_c0_p4_acquired_q <= 1'd0;
    else stream_capture_b33_c0_p4_acquired_q <= ((stream_capture_b33_c0_p4_acquired_q | stream_capture_b33_c0_p4_take_r0) & (!blk18000032_r0_take_1));
    if (!rst_n) input_capture_p4_owner_q <= 1'd0;
    else input_capture_p4_owner_q <= input_capture_p4_next_owner;
    if (!rst_n) endpoint4_ready_q <= 1'd0;
    else endpoint4_ready_q <= ((endpoint4_ready & (!endpoint4_handshake)) | (((!((stream_capture_b33_c0_p4_acquired_q | stream_capture_b33_c0_p4_take_r0) & (!blk18000032_r0_take_1))) & (blk18000033_r0_live | blk18000032_r0_take_1)) & (!(((stream_capture_b33_c0_p4_full_r0 | stream_capture_b33_c0_p4_take_r0) & (!blk18000033_r0_c1_active)) | (stream_capture_b33_c0_p4_full_r0 & stream_capture_b33_c0_p4_take_r0)))));
    if (!rst_n) scalar_stage_r0 <= 2'd0;
    else scalar_stage_r0 <= (((((blk18000006_r0_reset | blk18000025_r0_reset) | blk18000028_r0_reset) | blk18000031_r0_reset) | blk18000033_r0_reset) ? 2'd0 : ((((((blk18000006_r0_live & (blk18000006_r0_live & (!blk18000006_r0_c2_active))) | (blk18000025_r0_live & (blk18000025_r0_step & (!blk18000025_r0_c1_active)))) | (blk18000028_r0_live & (blk18000028_r0_step & (!blk18000028_r0_c1_active)))) | (blk18000031_r0_live & (blk18000031_r0_step & (!blk18000031_r0_c1_active)))) | (blk18000033_r0_live & (blk18000033_r0_step & (!blk18000033_r0_c1_active)))) ? (scalar_stage_r0 + 2'd1) : scalar_stage_r0));
end

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk18000005_commit[0])) begin
    if (siderix_stream_config_applied == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config_applied, $unsigned(stream_pin_endpoint9_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config_applied, $unsigned(stream_pin_endpoint9_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk18000006_commit[1])) begin
    if (siderix_stream_pl_grants == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_pl_grants, $unsigned(stream_capture_b6_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_pl_grants, $unsigned(stream_capture_b6_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk18000023_commit[0])) begin
    if (siderix_stream_ps_dl0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ps_dl0, $unsigned((|stream_pin_endpoint1_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ps_dl0, $unsigned((|stream_pin_endpoint1_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk18000026_commit[0])) begin
    if (siderix_stream_ps_dl1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ps_dl1, $unsigned((|stream_pin_endpoint2_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ps_dl1, $unsigned((|stream_pin_endpoint2_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk18000029_commit[0])) begin
    if (siderix_stream_ps_ul0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ps_ul0, $unsigned((|stream_pin_endpoint3_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ps_ul0, $unsigned((|stream_pin_endpoint3_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk18000032_commit[0])) begin
    if (siderix_stream_ps_ul1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ps_ul1, $unsigned((|stream_pin_endpoint4_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ps_ul1, $unsigned((|stream_pin_endpoint4_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk18000040_commit[0])) begin
    if (siderix_stream_dl0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_dl0, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_dl0, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk18000043_commit[0])) begin
    if (siderix_stream_dl1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_dl1, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_dl1, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk18000046_commit[0])) begin
    if (siderix_stream_ul0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0, $unsigned(stream_pin_endpoint7_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0, $unsigned(stream_pin_endpoint7_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk18000049_commit[0])) begin
    if (siderix_stream_ul1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1, $unsigned(stream_pin_endpoint8_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1, $unsigned(stream_pin_endpoint8_offer_credit), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4097_c0_we = (((blk18000018_r0_live || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000038_r0_live);
reg [31:0] arch_wd_r4097_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000018_r0_live && (blk18000018_r0_live)) || (blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4097_c0 = (arch_r4288);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4097_c0 = (arch_r4202);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4097_c0 = (arch_r4106);
        default: arch_wd_r4097_c0 = 'bx;
    endcase
end
wire arch_r4098_c0_we = (((blk18000018_r0_live || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000038_r0_live);
reg [31:0] arch_wd_r4098_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000018_r0_live && (blk18000018_r0_live)) || (blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4098_c0 = (arch_r4289);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4098_c0 = (arch_r4203);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4098_c0 = (arch_r4105);
        default: arch_wd_r4098_c0 = 'bx;
    endcase
end
wire arch_r4099_c0_we = (((blk18000018_r0_live || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000038_r0_live);
reg [31:0] arch_wd_r4099_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000018_r0_live && (blk18000018_r0_live)) || (blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4099_c0 = (arch_r4290);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4099_c0 = (arch_r4204);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4099_c0 = (arch_r4104);
        default: arch_wd_r4099_c0 = 'bx;
    endcase
end
wire arch_r4100_c0_we = (((blk18000018_r0_live || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000038_r0_live);
reg [31:0] arch_wd_r4100_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000018_r0_live && (blk18000018_r0_live)) || (blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4100_c0 = (arch_r4291);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4100_c0 = (arch_r4205);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4100_c0 = (arch_r4103);
        default: arch_wd_r4100_c0 = 'bx;
    endcase
end
wire arch_r4101_c0_we = (((blk18000018_r0_live || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000038_r0_live);
reg [31:0] arch_wd_r4101_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000018_r0_live && (blk18000018_r0_live)) || (blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4101_c0 = (arch_r4287);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4101_c0 = (arch_r4201);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4101_c0 = (arch_r4107);
        default: arch_wd_r4101_c0 = 'bx;
    endcase
end
wire arch_r4102_c0_we = (((blk18000018_r0_live || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000038_r0_live);
reg [31:0] arch_wd_r4102_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000018_r0_live && (blk18000018_r0_live)) || (blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4102_c0 = (arch_r4286);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4102_c0 = (arch_r4200);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4102_c0 = (arch_r4108);
        default: arch_wd_r4102_c0 = 'bx;
    endcase
end
wire arch_r4103_c0_we = (((((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000020_r0_live && blk18000020_r0_take_0)) || (blk18000021_r0_live && blk18000021_r0_take_0)) || blk18000022_r0_live);
wire [31:0] arch_wd_r4103_c0 = arch_r4291;
wire arch_r4104_c0_we = (((((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000020_r0_live && blk18000020_r0_take_0)) || (blk18000021_r0_live && blk18000021_r0_take_0)) || blk18000022_r0_live);
wire [31:0] arch_wd_r4104_c0 = arch_r4290;
wire arch_r4105_c0_we = (((((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000020_r0_live && blk18000020_r0_take_0)) || (blk18000021_r0_live && blk18000021_r0_take_0)) || blk18000022_r0_live);
wire [31:0] arch_wd_r4105_c0 = arch_r4289;
wire arch_r4106_c0_we = (((((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000020_r0_live && blk18000020_r0_take_0)) || (blk18000021_r0_live && blk18000021_r0_take_0)) || blk18000022_r0_live);
wire [31:0] arch_wd_r4106_c0 = arch_r4288;
wire arch_r4107_c0_we = (((((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000020_r0_live && blk18000020_r0_take_0)) || (blk18000021_r0_live && blk18000021_r0_take_0)) || blk18000022_r0_live);
wire [31:0] arch_wd_r4107_c0 = arch_r4287;
wire arch_r4108_c0_we = (((((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000020_r0_live && blk18000020_r0_take_0)) || (blk18000021_r0_live && blk18000021_r0_take_0)) || blk18000022_r0_live);
wire [31:0] arch_wd_r4108_c0 = arch_r4286;
wire arch_r4109_c0_we = (((((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000020_r0_live && blk18000020_r0_take_0)) || (blk18000021_r0_live && blk18000021_r0_take_0)) || blk18000022_r0_live);
wire [31:0] arch_wd_r4109_c0 = arch_r4285;
wire arch_r4110_c0_we = (((blk18000018_r0_live || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000038_r0_live);
reg [31:0] arch_wd_r4110_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000018_r0_live && (blk18000018_r0_live)) || (blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4110_c0 = (arch_r4285);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4110_c0 = (arch_r4199);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4110_c0 = (arch_r4109);
        default: arch_wd_r4110_c0 = 'bx;
    endcase
end
wire arch_r4111_c0_we = (((((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000020_r0_live && blk18000020_r0_take_0)) || (blk18000021_r0_live && blk18000021_r0_take_0)) || blk18000022_r0_live);
wire [31:0] arch_wd_r4111_c0 = arch_r4120;
wire arch_r4112_c0_we = (((blk18000018_r0_live || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000038_r0_live);
reg [31:0] arch_wd_r4112_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000018_r0_live && (blk18000018_r0_live)) || (blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4112_c0 = (arch_r4120);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4112_c0 = (arch_r4198);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4112_c0 = (arch_r4111);
        default: arch_wd_r4112_c0 = 'bx;
    endcase
end
wire arch_r4113_c0_we = (((blk18000018_r0_live || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000038_r0_live);
reg [1:0] arch_wd_r4113_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000018_r0_live && (blk18000018_r0_live))): arch_wd_r4113_c0 = (2'd0);
        ((blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4113_c0 = (2'd3);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4113_c0 = (arch_r4118);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4113_c0 = (2'd3);
        default: arch_wd_r4113_c0 = 'bx;
    endcase
end
wire arch_r4114_c0_we = ((((blk18000018_r0_live || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000038_r0_live) || blk18000051_r0_live);
reg [7:0] arch_wd_r4114_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000018_r0_live && (blk18000018_r0_live))): arch_wd_r4114_c0 = (fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_y);
        ((blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4114_c0 = (arch_r4163);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4114_c0 = ({{3{1'b0}}, arch_r4206});
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4114_c0 = (arch_r4115);
        ((blk18000051_r0_live && (blk18000051_r0_live))): arch_wd_r4114_c0 = (arch_r4224);
        default: arch_wd_r4114_c0 = 'bx;
    endcase
end
wire arch_r4115_c0_we = ((((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000021_r0_live && blk18000021_r0_take_0)) || ((blk18000020_r0_live && blk18000020_r0_take_0) || blk18000022_r0_live));
reg [7:0] arch_wd_r4115_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000009_r0_live && (blk18000009_r0_take_2)) || (blk18000012_r0_live && (blk18000012_r0_take_2)) || (blk18000021_r0_live && (blk18000021_r0_take_0))): arch_wd_r4115_c0 = (8'sd0);
        ((blk18000020_r0_live && (blk18000020_r0_take_0)) || (blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4115_c0 = (arch_r4163);
        default: arch_wd_r4115_c0 = 'bx;
    endcase
end
wire arch_r4116_c0_we = (((((((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000021_r0_live && blk18000021_r0_take_0)) || blk18000022_r0_live) || (blk18000020_r0_live && blk18000020_r0_take_0)) || (blk18000036_r0_live && blk18000036_r0_take_1)) || blk18000038_r0_live);
reg [7:0] arch_wd_r4116_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000009_r0_live && (blk18000009_r0_take_2)) || (blk18000012_r0_live && (blk18000012_r0_take_2)) || (blk18000021_r0_live && (blk18000021_r0_take_0)) || (blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4116_c0 = (8'sd0);
        ((blk18000020_r0_live && (blk18000020_r0_take_0))): arch_wd_r4116_c0 = (direct_out_b18000020_c0_s1_use_e0_exclude_c0_s1);
        ((blk18000036_r0_live && (blk18000036_r0_take_1))): arch_wd_r4116_c0 = (direct_out_b18000036_c0_s1_use_e0_exclude_c0_s1);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4116_c0 = (8'd0);
        default: arch_wd_r4116_c0 = 'bx;
    endcase
end
wire arch_r4117_c0_we = ((blk18000020_r0_live && blk18000020_commit[0]) || blk18000037_r0_live);
reg [4:0] arch_wd_r4117_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000020_r0_live && (blk18000020_commit[0]))): arch_wd_r4117_c0 = (direct_out_b18000020_c0_s5_use_e0_exclude_c0_s5);
        ((blk18000037_r0_live && (blk18000037_r0_live))): arch_wd_r4117_c0 = (direct_out_b18000037_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4117_c0 = 'bx;
    endcase
end
wire arch_r4118_c0_we = ((((((((((blk18000005_r0_live && blk18000005_r0_take_1) || (((blk18000009_r0_live && blk18000009_r0_take_2) || (blk18000012_r0_live && blk18000012_r0_take_2)) || (blk18000021_r0_live && blk18000021_r0_take_0))) || blk18000018_r0_live) || (blk18000020_r0_live && blk18000020_r0_take_0)) || blk18000022_r0_live) || (blk18000034_r0_live && blk18000034_r0_take_0)) || blk18000037_r0_live) || blk18000038_r0_live) || (blk18000039_r0_live && blk18000039_r0_c0_commit)) || blk18000051_r0_live);
reg [1:0] arch_wd_r4118_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000005_r0_live && (blk18000005_r0_take_1))): arch_wd_r4118_c0 = (2'd3);
        ((blk18000009_r0_live && (blk18000009_r0_take_2)) || (blk18000012_r0_live && (blk18000012_r0_take_2)) || (blk18000021_r0_live && (blk18000021_r0_take_0))): arch_wd_r4118_c0 = (2'd3);
        ((blk18000018_r0_live && (blk18000018_r0_live))): arch_wd_r4118_c0 = (2'd2);
        ((blk18000020_r0_live && (blk18000020_r0_take_0))): arch_wd_r4118_c0 = (2'd1);
        ((blk18000022_r0_live && (blk18000022_r0_live))): arch_wd_r4118_c0 = (2'd2);
        ((blk18000034_r0_live && (blk18000034_r0_take_0))): arch_wd_r4118_c0 = (2'd2);
        ((blk18000037_r0_live && (blk18000037_r0_live))): arch_wd_r4118_c0 = (2'd0);
        ((blk18000038_r0_live && (blk18000038_r0_live))): arch_wd_r4118_c0 = (2'd2);
        ((blk18000039_r0_live && (blk18000039_r0_c0_commit))): arch_wd_r4118_c0 = (2'd0);
        ((blk18000051_r0_live && (blk18000051_r0_live))): arch_wd_r4118_c0 = (direct_out_b18000051_c0_s2_use_e0_exclude_c0_s2);
        default: arch_wd_r4118_c0 = 'bx;
    endcase
end
wire arch_r4119_c0_we = (blk18000004_r0_live && blk18000004_commit[0]);
wire arch_r4158_c0_we = (blk18000015_r0_live && blk18000015_commit[0]);
wire arch_r4163_c0_we = (((blk18000012_r0_live && blk18000012_r0_take_0) || (blk18000012_r0_live && blk18000012_r0_take_1)) || blk18000019_r0_live);
reg [7:0] arch_wd_r4163_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000012_r0_live && (blk18000012_r0_take_0))): arch_wd_r4163_c0 = (8'd24);
        ((blk18000012_r0_live && (blk18000012_r0_take_1))): arch_wd_r4163_c0 = (8'd24);
        ((blk18000019_r0_live && (blk18000019_r0_live))): arch_wd_r4163_c0 = (direct_out_b18000019_c0_s8_use_e0_exclude_c0_s8);
        default: arch_wd_r4163_c0 = 'bx;
    endcase
end
wire arch_r4198_c0_we = ((((blk18000025_r0_live && blk18000025_r0_c1_active) || (blk18000028_r0_live && blk18000028_r0_c1_active)) || (blk18000031_r0_live && blk18000031_r0_c1_active)) || (blk18000033_r0_live && blk18000033_r0_c1_active));
reg [31:0] arch_wd_r4198_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000025_r0_live && (blk18000025_r0_c1_active))): arch_wd_r4198_c0 = (arch_r4166);
        ((blk18000028_r0_live && (blk18000028_r0_c1_active))): arch_wd_r4198_c0 = (arch_r4174);
        ((blk18000031_r0_live && (blk18000031_r0_c1_active))): arch_wd_r4198_c0 = (arch_r4182);
        ((blk18000033_r0_live && (blk18000033_r0_c1_active))): arch_wd_r4198_c0 = (arch_r4190);
        default: arch_wd_r4198_c0 = 'bx;
    endcase
end
wire arch_r4199_c0_we = ((((blk18000025_r0_live && blk18000025_r0_c1_active) || (blk18000028_r0_live && blk18000028_r0_c1_active)) || (blk18000031_r0_live && blk18000031_r0_c1_active)) || (blk18000033_r0_live && blk18000033_r0_c1_active));
reg [31:0] arch_wd_r4199_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000025_r0_live && (blk18000025_r0_c1_active))): arch_wd_r4199_c0 = (arch_r4344);
        ((blk18000028_r0_live && (blk18000028_r0_c1_active))): arch_wd_r4199_c0 = (arch_r4358);
        ((blk18000031_r0_live && (blk18000031_r0_c1_active))): arch_wd_r4199_c0 = (arch_r4372);
        ((blk18000033_r0_live && (blk18000033_r0_c1_active))): arch_wd_r4199_c0 = (arch_r4388);
        default: arch_wd_r4199_c0 = 'bx;
    endcase
end
wire arch_r4200_c0_we = ((((blk18000025_r0_live && blk18000025_r0_c1_active) || (blk18000028_r0_live && blk18000028_r0_c1_active)) || (blk18000031_r0_live && blk18000031_r0_c1_active)) || (blk18000033_r0_live && blk18000033_r0_c1_active));
reg [31:0] arch_wd_r4200_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000025_r0_live && (blk18000025_r0_c1_active))): arch_wd_r4200_c0 = (arch_r4345);
        ((blk18000028_r0_live && (blk18000028_r0_c1_active))): arch_wd_r4200_c0 = (arch_r4359);
        ((blk18000031_r0_live && (blk18000031_r0_c1_active))): arch_wd_r4200_c0 = (arch_r4373);
        ((blk18000033_r0_live && (blk18000033_r0_c1_active))): arch_wd_r4200_c0 = (arch_r4389);
        default: arch_wd_r4200_c0 = 'bx;
    endcase
end
wire arch_r4201_c0_we = ((((blk18000025_r0_live && blk18000025_r0_c1_active) || (blk18000028_r0_live && blk18000028_r0_c1_active)) || (blk18000031_r0_live && blk18000031_r0_c1_active)) || (blk18000033_r0_live && blk18000033_r0_c1_active));
reg [31:0] arch_wd_r4201_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000025_r0_live && (blk18000025_r0_c1_active))): arch_wd_r4201_c0 = (arch_r4346);
        ((blk18000028_r0_live && (blk18000028_r0_c1_active))): arch_wd_r4201_c0 = (arch_r4360);
        ((blk18000031_r0_live && (blk18000031_r0_c1_active))): arch_wd_r4201_c0 = (arch_r4374);
        ((blk18000033_r0_live && (blk18000033_r0_c1_active))): arch_wd_r4201_c0 = (arch_r4390);
        default: arch_wd_r4201_c0 = 'bx;
    endcase
end
wire arch_r4202_c0_we = ((((blk18000025_r0_live && blk18000025_r0_c1_active) || (blk18000028_r0_live && blk18000028_r0_c1_active)) || (blk18000031_r0_live && blk18000031_r0_c1_active)) || (blk18000033_r0_live && blk18000033_r0_c1_active));
reg [31:0] arch_wd_r4202_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000025_r0_live && (blk18000025_r0_c1_active))): arch_wd_r4202_c0 = (arch_r4347);
        ((blk18000028_r0_live && (blk18000028_r0_c1_active))): arch_wd_r4202_c0 = (arch_r4361);
        ((blk18000031_r0_live && (blk18000031_r0_c1_active))): arch_wd_r4202_c0 = (arch_r4375);
        ((blk18000033_r0_live && (blk18000033_r0_c1_active))): arch_wd_r4202_c0 = (arch_r4391);
        default: arch_wd_r4202_c0 = 'bx;
    endcase
end
wire arch_r4203_c0_we = ((((blk18000025_r0_live && blk18000025_r0_c1_active) || (blk18000028_r0_live && blk18000028_r0_c1_active)) || (blk18000031_r0_live && blk18000031_r0_c1_active)) || (blk18000033_r0_live && blk18000033_r0_c1_active));
reg [31:0] arch_wd_r4203_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000025_r0_live && (blk18000025_r0_c1_active))): arch_wd_r4203_c0 = (arch_r4348);
        ((blk18000028_r0_live && (blk18000028_r0_c1_active))): arch_wd_r4203_c0 = (arch_r4362);
        ((blk18000031_r0_live && (blk18000031_r0_c1_active))): arch_wd_r4203_c0 = (arch_r4376);
        ((blk18000033_r0_live && (blk18000033_r0_c1_active))): arch_wd_r4203_c0 = (arch_r4392);
        default: arch_wd_r4203_c0 = 'bx;
    endcase
end
wire arch_r4204_c0_we = ((((blk18000025_r0_live && blk18000025_r0_c1_active) || (blk18000028_r0_live && blk18000028_r0_c1_active)) || (blk18000031_r0_live && blk18000031_r0_c1_active)) || (blk18000033_r0_live && blk18000033_r0_c1_active));
reg [31:0] arch_wd_r4204_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000025_r0_live && (blk18000025_r0_c1_active))): arch_wd_r4204_c0 = (arch_r4349);
        ((blk18000028_r0_live && (blk18000028_r0_c1_active))): arch_wd_r4204_c0 = (arch_r4363);
        ((blk18000031_r0_live && (blk18000031_r0_c1_active))): arch_wd_r4204_c0 = (arch_r4377);
        ((blk18000033_r0_live && (blk18000033_r0_c1_active))): arch_wd_r4204_c0 = (arch_r4393);
        default: arch_wd_r4204_c0 = 'bx;
    endcase
end
wire arch_r4205_c0_we = ((((blk18000025_r0_live && blk18000025_r0_c1_active) || (blk18000028_r0_live && blk18000028_r0_c1_active)) || (blk18000031_r0_live && blk18000031_r0_c1_active)) || (blk18000033_r0_live && blk18000033_r0_c1_active));
reg [31:0] arch_wd_r4205_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000025_r0_live && (blk18000025_r0_c1_active))): arch_wd_r4205_c0 = (arch_r4350);
        ((blk18000028_r0_live && (blk18000028_r0_c1_active))): arch_wd_r4205_c0 = (arch_r4364);
        ((blk18000031_r0_live && (blk18000031_r0_c1_active))): arch_wd_r4205_c0 = (arch_r4378);
        ((blk18000033_r0_live && (blk18000033_r0_c1_active))): arch_wd_r4205_c0 = (arch_r4394);
        default: arch_wd_r4205_c0 = 'bx;
    endcase
end
wire arch_r4206_c0_we = ((((blk18000025_r0_live && blk18000025_r0_c1_active) || (blk18000028_r0_live && blk18000028_r0_c1_active)) || (blk18000031_r0_live && blk18000031_r0_c1_active)) || (blk18000033_r0_live && blk18000033_commit[0]));
reg [4:0] arch_wd_r4206_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000025_r0_live && (blk18000025_r0_c1_active))): arch_wd_r4206_c0 = ({{3{1'b0}}, arch_r4343});
        ((blk18000028_r0_live && (blk18000028_r0_c1_active))): arch_wd_r4206_c0 = ({{2{1'b0}}, arch_r4357});
        ((blk18000031_r0_live && (blk18000031_r0_c1_active))): arch_wd_r4206_c0 = ({{1{1'b0}}, arch_r4371});
        ((blk18000033_r0_live && (blk18000033_commit[0]))): arch_wd_r4206_c0 = (5'd16);
        default: arch_wd_r4206_c0 = 'bx;
    endcase
end
wire arch_r4218_c0_we = (((blk18000003_r0_live && blk18000003_r0_take_0) || (blk18000040_r0_live && blk18000040_r0_take_0)) || (blk18000041_r0_live && blk18000041_r0_c0_commit));
reg [7:0] arch_wd_r4218_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000003_r0_live && (blk18000003_r0_take_0)) || (blk18000040_r0_live && (blk18000040_r0_take_0))): arch_wd_r4218_c0 = (arch_r4114);
        ((blk18000041_r0_live && (blk18000041_r0_c0_commit))): arch_wd_r4218_c0 = (direct_out_b18000041_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4218_c0 = 'bx;
    endcase
end
wire arch_r4220_c0_we = (((blk18000042_r0_live && blk18000042_r0_take_0) || (blk18000043_r0_live && blk18000043_r0_take_0)) || (blk18000044_r0_live && blk18000044_r0_c0_commit));
reg [7:0] arch_wd_r4220_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000042_r0_live && (blk18000042_r0_take_0)) || (blk18000043_r0_live && (blk18000043_r0_take_0))): arch_wd_r4220_c0 = (arch_r4218);
        ((blk18000044_r0_live && (blk18000044_r0_c0_commit))): arch_wd_r4220_c0 = (direct_out_b18000044_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4220_c0 = 'bx;
    endcase
end
wire arch_r4222_c0_we = (((blk18000045_r0_live && blk18000045_r0_take_0) || (blk18000046_r0_live && blk18000046_r0_take_0)) || (blk18000047_r0_live && blk18000047_r0_c0_commit));
reg [7:0] arch_wd_r4222_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000045_r0_live && (blk18000045_r0_take_0)) || (blk18000046_r0_live && (blk18000046_r0_take_0))): arch_wd_r4222_c0 = (arch_r4220);
        ((blk18000047_r0_live && (blk18000047_r0_c0_commit))): arch_wd_r4222_c0 = (direct_out_b18000047_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4222_c0 = 'bx;
    endcase
end
wire arch_r4224_c0_we = (((blk18000048_r0_live && blk18000048_r0_take_0) || (blk18000049_r0_live && blk18000049_r0_take_0)) || (blk18000050_r0_live && blk18000050_r0_c0_commit));
reg [7:0] arch_wd_r4224_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk18000048_r0_live && (blk18000048_r0_take_0)) || (blk18000049_r0_live && (blk18000049_r0_take_0))): arch_wd_r4224_c0 = (arch_r4222);
        ((blk18000050_r0_live && (blk18000050_r0_c0_commit))): arch_wd_r4224_c0 = (direct_out_b18000050_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4224_c0 = 'bx;
    endcase
end
wire arch_r4239_c0_we = (blk18000001_r0_live && blk18000001_commit[0]);
wire arch_r4292_c0_we = (blk18000006_r0_live && blk18000006_commit[1]);
wire arch_r4298_c0_we = (blk18000006_r0_live && blk18000006_commit[2]);
wire arch_r4343_c0_we = (blk18000025_r0_live && blk18000025_commit[0]);
wire arch_r4357_c0_we = (blk18000028_r0_live && blk18000028_commit[0]);
wire arch_r4371_c0_we = (blk18000031_r0_live && blk18000031_commit[0]);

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
        arch_r4163 <= 0;
        arch_r4198 <= 0;
        arch_r4199 <= 0;
        arch_r4200 <= 0;
        arch_r4201 <= 0;
        arch_r4202 <= 0;
        arch_r4203 <= 0;
        arch_r4204 <= 0;
        arch_r4205 <= 0;
        arch_r4206 <= 0;
        arch_r4218 <= 0;
        arch_r4220 <= 0;
        arch_r4222 <= 0;
        arch_r4224 <= 0;
    end else begin
        if (blk18000001_r0_live) begin
        end
        if (blk18000002_r0_live) begin
        end
        if (blk18000003_r0_live) begin
        end
        if (blk18000004_r0_live) begin
        end
        if (blk18000005_r0_live) begin
        end
        if (blk18000006_r0_live) begin
        end
        if (blk18000007_r0_live) begin
        end
        if (blk18000008_r0_live) begin
        end
        if (blk18000009_r0_live) begin
        end
        if (blk18000011_r0_live) begin
        end
        if (blk18000012_r0_live) begin
        end
        if (blk18000014_r0_live) begin
        end
        if (blk18000015_r0_live) begin
        end
        if (blk18000018_r0_live) begin
        end
        if (blk18000019_r0_live) begin
        end
        if (blk18000020_r0_live) begin
        end
        if (blk18000021_r0_live) begin
        end
        if (blk18000022_r0_live) begin
        end
        if (blk18000023_r0_live) begin
        end
        if (blk18000024_r0_live) begin
        end
        if (blk18000025_r0_live) begin
        end
        if (blk18000026_r0_live) begin
        end
        if (blk18000027_r0_live) begin
        end
        if (blk18000028_r0_live) begin
        end
        if (blk18000029_r0_live) begin
        end
        if (blk18000030_r0_live) begin
        end
        if (blk18000031_r0_live) begin
        end
        if (blk18000032_r0_live) begin
        end
        if (blk18000033_r0_live) begin
        end
        if (blk18000034_r0_live) begin
        end
        if (blk18000035_r0_live) begin
        end
        if (blk18000036_r0_live) begin
        end
        if (blk18000037_r0_live) begin
        end
        if (blk18000038_r0_live) begin
        end
        if (blk18000039_r0_live) begin
        end
        if (blk18000040_r0_live) begin
        end
        if (blk18000041_r0_live) begin
        end
        if (blk18000042_r0_live) begin
        end
        if (blk18000043_r0_live) begin
        end
        if (blk18000044_r0_live) begin
        end
        if (blk18000045_r0_live) begin
        end
        if (blk18000046_r0_live) begin
        end
        if (blk18000047_r0_live) begin
        end
        if (blk18000048_r0_live) begin
        end
        if (blk18000049_r0_live) begin
        end
        if (blk18000050_r0_live) begin
        end
        if (blk18000051_r0_live) begin
        end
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
        if (arch_r4113_c0_we) arch_r4113 <= arch_wd_r4113_c0;
        if (arch_r4114_c0_we) arch_r4114 <= arch_wd_r4114_c0;
        if (arch_r4115_c0_we) arch_r4115 <= arch_wd_r4115_c0;
        if (arch_r4116_c0_we) arch_r4116 <= arch_wd_r4116_c0;
        if (arch_r4117_c0_we) arch_r4117 <= arch_wd_r4117_c0;
        if (arch_r4118_c0_we) arch_r4118 <= arch_wd_r4118_c0;
        if (arch_r4163_c0_we) arch_r4163 <= arch_wd_r4163_c0;
        if (arch_r4198_c0_we) arch_r4198 <= arch_wd_r4198_c0;
        if (arch_r4199_c0_we) arch_r4199 <= arch_wd_r4199_c0;
        if (arch_r4200_c0_we) arch_r4200 <= arch_wd_r4200_c0;
        if (arch_r4201_c0_we) arch_r4201 <= arch_wd_r4201_c0;
        if (arch_r4202_c0_we) arch_r4202 <= arch_wd_r4202_c0;
        if (arch_r4203_c0_we) arch_r4203 <= arch_wd_r4203_c0;
        if (arch_r4204_c0_we) arch_r4204 <= arch_wd_r4204_c0;
        if (arch_r4205_c0_we) arch_r4205 <= arch_wd_r4205_c0;
        if (arch_r4206_c0_we) arch_r4206 <= arch_wd_r4206_c0;
        if (arch_r4218_c0_we) arch_r4218 <= arch_wd_r4218_c0;
        if (arch_r4220_c0_we) arch_r4220 <= arch_wd_r4220_c0;
        if (arch_r4222_c0_we) arch_r4222 <= arch_wd_r4222_c0;
        if (arch_r4224_c0_we) arch_r4224 <= arch_wd_r4224_c0;
        if (blk18000001_r0_take_0) begin
        end
        if (blk18000001_r0_take_1) begin
        end
        if (blk18000002_r0_take_0) begin
        end
        if (blk18000002_r0_take_1) begin
        end
        if (blk18000003_r0_take_0) begin
        end
        if (blk18000003_r0_take_1) begin
        end
        if (blk18000004_r0_take_0) begin
        end
        if (blk18000004_r0_take_1) begin
        end
        if (blk18000005_r0_take_0) begin
        end
        if (blk18000005_r0_take_1) begin
        end
        if (blk18000006_r0_take_0) begin
        end
        if (blk18000006_r0_take_1) begin
        end
        if (blk18000007_r0_take_0) begin
        end
        if (blk18000007_r0_take_1) begin
        end
        if (blk18000008_r0_take_0) begin
        end
        if (blk18000008_r0_take_1) begin
        end
        if (blk18000009_r0_take_0) begin
        end
        if (blk18000009_r0_take_1) begin
        end
        if (blk18000009_r0_take_2) begin
        end
        if (blk18000011_r0_take_0) begin
        end
        if (blk18000011_r0_take_1) begin
        end
        if (blk18000012_r0_take_0) begin
        end
        if (blk18000012_r0_take_1) begin
        end
        if (blk18000012_r0_take_2) begin
        end
        if (blk18000014_r0_live) begin
        end
        if (blk18000015_r0_take_0) begin
        end
        if (blk18000015_r0_take_1) begin
        end
        if (blk18000018_r0_live) begin
        end
        if (blk18000019_r0_live) begin
        end
        if (blk18000020_r0_take_0) begin
        end
        if (blk18000020_r0_take_1) begin
        end
        if (blk18000021_r0_take_0) begin
        end
        if (blk18000021_r0_take_1) begin
        end
        if (blk18000022_r0_live) begin
        end
        if (blk18000023_r0_take_0) begin
        end
        if (blk18000023_r0_take_1) begin
        end
        if (blk18000024_r0_take_0) begin
        end
        if (blk18000024_r0_take_1) begin
        end
        if (blk18000025_r0_c1_active) begin
        end
        if (blk18000026_r0_take_0) begin
        end
        if (blk18000026_r0_take_1) begin
        end
        if (blk18000027_r0_take_0) begin
        end
        if (blk18000027_r0_take_1) begin
        end
        if (blk18000028_r0_c1_active) begin
        end
        if (blk18000029_r0_take_0) begin
        end
        if (blk18000029_r0_take_1) begin
        end
        if (blk18000030_r0_take_0) begin
        end
        if (blk18000030_r0_take_1) begin
        end
        if (blk18000031_r0_c1_active) begin
        end
        if (blk18000032_r0_take_0) begin
        end
        if (blk18000032_r0_take_1) begin
        end
        if (blk18000033_r0_c1_active) begin
        end
        if (blk18000034_r0_take_0) begin
        end
        if (blk18000034_r0_take_1) begin
        end
        if (blk18000035_r0_take_0) begin
        end
        if (blk18000035_r0_take_1) begin
        end
        if (blk18000036_r0_take_0) begin
        end
        if (blk18000036_r0_take_1) begin
        end
        if (blk18000037_r0_live) begin
        end
        if (blk18000038_r0_live) begin
        end
        if (blk18000039_r0_c0_commit) begin
        end
        if (blk18000040_r0_take_0) begin
        end
        if (blk18000040_r0_take_1) begin
        end
        if (blk18000041_r0_c0_commit) begin
        end
        if (blk18000042_r0_take_0) begin
        end
        if (blk18000042_r0_take_1) begin
        end
        if (blk18000043_r0_take_0) begin
        end
        if (blk18000043_r0_take_1) begin
        end
        if (blk18000044_r0_c0_commit) begin
        end
        if (blk18000045_r0_take_0) begin
        end
        if (blk18000045_r0_take_1) begin
        end
        if (blk18000046_r0_take_0) begin
        end
        if (blk18000046_r0_take_1) begin
        end
        if (blk18000047_r0_c0_commit) begin
        end
        if (blk18000048_r0_take_0) begin
        end
        if (blk18000048_r0_take_1) begin
        end
        if (blk18000049_r0_take_0) begin
        end
        if (blk18000049_r0_take_1) begin
        end
        if (blk18000050_r0_c0_commit) begin
        end
        if (blk18000051_r0_live) begin
        end
    end
    if (arch_r4119_c0_we) arch_r4119 <= direct_out_b18000004_c0_s1_use_e0_exclude_c0_s1;
    if (stream_capture_b6_c1_p0_write) arch_r4120 <= blk18000006_write_1_1_4120_data;
    if (arch_r4158_c0_we) arch_r4158 <= direct_out_b18000015_c0_s1_use_e0_exclude_c0_s1;
    if (stream_capture_b25_c0_p1_write) arch_r4166 <= blk18000025_write_1_0_4166_data;
    if (stream_capture_b28_c0_p2_write) arch_r4174 <= blk18000028_write_1_0_4174_data;
    if (stream_capture_b31_c0_p3_write) arch_r4182 <= blk18000031_write_1_0_4182_data;
    if (stream_capture_b33_c0_p4_write) arch_r4190 <= blk18000033_write_1_0_4190_data;
    if (arch_r4239_c0_we) arch_r4239 <= direct_out_b18000001_c0_s0_use_e0_exclude_c0_s0;
    if (stream_capture_b6_c1_p0_write) arch_r4285 <= blk18000006_write_1_1_4285_data;
    if (stream_capture_b6_c1_p0_write) arch_r4286 <= blk18000006_write_1_1_4286_data;
    if (stream_capture_b6_c1_p0_write) arch_r4287 <= blk18000006_write_1_1_4287_data;
    if (stream_capture_b6_c1_p0_write) arch_r4288 <= blk18000006_write_1_1_4288_data;
    if (stream_capture_b6_c1_p0_write) arch_r4289 <= blk18000006_write_1_1_4289_data;
    if (stream_capture_b6_c1_p0_write) arch_r4290 <= blk18000006_write_1_1_4290_data;
    if (stream_capture_b6_c1_p0_write) arch_r4291 <= blk18000006_write_1_1_4291_data;
    if (arch_r4292_c0_we) arch_r4292 <= stream_capture_b6_c1_p0_present;
    if (arch_r4298_c0_we) arch_r4298 <= direct_out_b18000006_c2_s0_use_e2_exclude_c2_s0;
    if (arch_r4343_c0_we) arch_r4343 <= 2'd2;
    if (stream_capture_b25_c0_p1_write) arch_r4344 <= blk18000025_write_1_0_4344_data;
    if (stream_capture_b25_c0_p1_write) arch_r4345 <= blk18000025_write_1_0_4345_data;
    if (stream_capture_b25_c0_p1_write) arch_r4346 <= blk18000025_write_1_0_4346_data;
    if (stream_capture_b25_c0_p1_write) arch_r4347 <= blk18000025_write_1_0_4347_data;
    if (stream_capture_b25_c0_p1_write) arch_r4348 <= blk18000025_write_1_0_4348_data;
    if (stream_capture_b25_c0_p1_write) arch_r4349 <= blk18000025_write_1_0_4349_data;
    if (stream_capture_b25_c0_p1_write) arch_r4350 <= blk18000025_write_1_0_4350_data;
    if (arch_r4357_c0_we) arch_r4357 <= 3'd4;
    if (stream_capture_b28_c0_p2_write) arch_r4358 <= blk18000028_write_1_0_4358_data;
    if (stream_capture_b28_c0_p2_write) arch_r4359 <= blk18000028_write_1_0_4359_data;
    if (stream_capture_b28_c0_p2_write) arch_r4360 <= blk18000028_write_1_0_4360_data;
    if (stream_capture_b28_c0_p2_write) arch_r4361 <= blk18000028_write_1_0_4361_data;
    if (stream_capture_b28_c0_p2_write) arch_r4362 <= blk18000028_write_1_0_4362_data;
    if (stream_capture_b28_c0_p2_write) arch_r4363 <= blk18000028_write_1_0_4363_data;
    if (stream_capture_b28_c0_p2_write) arch_r4364 <= blk18000028_write_1_0_4364_data;
    if (arch_r4371_c0_we) arch_r4371 <= 4'd8;
    if (stream_capture_b31_c0_p3_write) arch_r4372 <= blk18000031_write_1_0_4372_data;
    if (stream_capture_b31_c0_p3_write) arch_r4373 <= blk18000031_write_1_0_4373_data;
    if (stream_capture_b31_c0_p3_write) arch_r4374 <= blk18000031_write_1_0_4374_data;
    if (stream_capture_b31_c0_p3_write) arch_r4375 <= blk18000031_write_1_0_4375_data;
    if (stream_capture_b31_c0_p3_write) arch_r4376 <= blk18000031_write_1_0_4376_data;
    if (stream_capture_b31_c0_p3_write) arch_r4377 <= blk18000031_write_1_0_4377_data;
    if (stream_capture_b31_c0_p3_write) arch_r4378 <= blk18000031_write_1_0_4378_data;
    if (stream_capture_b33_c0_p4_write) arch_r4388 <= blk18000033_write_1_0_4388_data;
    if (stream_capture_b33_c0_p4_write) arch_r4389 <= blk18000033_write_1_0_4389_data;
    if (stream_capture_b33_c0_p4_write) arch_r4390 <= blk18000033_write_1_0_4390_data;
    if (stream_capture_b33_c0_p4_write) arch_r4391 <= blk18000033_write_1_0_4391_data;
    if (stream_capture_b33_c0_p4_write) arch_r4392 <= blk18000033_write_1_0_4392_data;
    if (stream_capture_b33_c0_p4_write) arch_r4393 <= blk18000033_write_1_0_4393_data;
    if (stream_capture_b33_c0_p4_write) arch_r4394 <= blk18000033_write_1_0_4394_data;
end

endmodule
