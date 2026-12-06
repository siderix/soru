// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f17_d1000000046_service1_start (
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
    output [7:0] stream_pin_endpoint1_field0,
    input [7:0] stream_pin_endpoint1_ingress0,
    output stream_pin_endpoint2_available,
    output stream_pin_endpoint2_handshake,
    output stream_pin_endpoint2_consume,
    output stream_pin_endpoint2_drained,
    output stream_pin_endpoint2_valid,
    output stream_pin_endpoint2_ready,
    input stream_pin_endpoint2_peer,
    output [31:0] stream_pin_endpoint2_field0,
    input [31:0] stream_pin_endpoint2_ingress0,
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
    input stream_pin_endpoint3_available_next,
    output stream_pin_endpoint3_reserved_next,
    output stream_pin_endpoint3_quota_next,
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
    input stream_pin_endpoint4_available_next,
    output stream_pin_endpoint4_reserved_next,
    output stream_pin_endpoint4_quota_next,
    output [31:0] stream_pin_endpoint4_field0,
    output [31:0] stream_pin_endpoint4_field1,
    output [31:0] stream_pin_endpoint4_field2,
    output [31:0] stream_pin_endpoint4_field3,
    output [31:0] stream_pin_endpoint4_field4,
    output [31:0] stream_pin_endpoint4_field5,
    output [31:0] stream_pin_endpoint4_field6,
    output [31:0] stream_pin_endpoint4_field7,
    output [31:0] stream_pin_endpoint4_field8,
    output stream_pin_endpoint4_field9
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
    string siderix_stream_input;
    string siderix_stream_start_body;
    string siderix_stream_commands;
    string siderix_stream_status;
    string siderix_stream_output;
    `endif
    // M14 kernel interface contract:
//   param `input` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `input`
//   param `start_body` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `start_body`
//   param `commands` (in, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `commands`
//   param `status` (out, stream [352b, 11 field(s), 44B storage], axis, data=352b) → stream `status`
//   param `output` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `output`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk29000003_admission_first_q = 1'd1;
reg blk29000003_token_first_s0 = 1'd0;
reg blk29000003_token_first_s1 = 1'd0;
reg blk29000003_token_first_s2 = 1'd0;
reg blk29000003_token_last_token_s0 = 1'd0;
reg blk29000003_token_last_token_s1 = 1'd0;
reg blk29000003_token_last_token_s2 = 1'd0;
reg blk29000003_r0_pending_q = 1'd1;
reg launch_seen_q = 1'd0;
reg blk29000000_r0_token_q = 1'd0;
reg blk29000001_r0_token_q = 1'd0;
reg blk29000003_r0_token_q = 1'd0;
reg [2:0] blk29000003_valid_q = 3'd0;
reg [2:0] blk29000003_phase_q = 3'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg input_capture_p2_owner_q = 1'd0;
reg endpoint2_ready_q = 1'd0;
reg stream_reserved_b3_p4 = 1'd0;
reg [10:0] scalar_stage_r0 = 11'd0;
reg capture_b3_c0_s3_enable_source_r0_next_q = 1'd0;
reg capture_b3_c0_s3_enable_source_r0_age0_q = 1'd0;
reg capture_b3_c0_s3_enable_source_r0_age1_q = 1'd0;
reg capture_b3_c0_s3_enable_source_r0_age2_q = 1'd0;
reg capture_b3_c0_s3_enable_source_r0_age3_q = 1'd0;
reg capture_b3_c0_s3_enable_source_r0_age4_q = 1'd0;
reg capture_b3_c0_s3_enable_source_r0_age5_q = 1'd0;
reg capture_b3_c0_s3_enable_source_r0_age6_q = 1'd0;
reg capture_b3_c2_s58_enable_source_r0_next_q = 1'd0;
reg capture_b3_c2_s58_enable_source_r0_age0_q = 1'd0;
reg capture_b3_c2_s58_enable_source_r0_age1_q = 1'd0;
reg capture_b3_c2_s58_enable_source_r0_age2_q = 1'd0;
reg capture_b3_c2_s58_enable_source_r0_age3_q = 1'd0;
reg capture_b3_c2_s58_enable_source_r0_age4_q = 1'd0;
reg capture_b3_c2_s58_enable_source_r0_age5_q = 1'd0;
reg capture_b3_c2_s58_enable_source_r0_age6_q = 1'd0;
reg capture_b3_c2_s58_enable_source_r0_age7_q = 1'd0;
reg capture_b3_c2_s58_enable_source_r0_age8_q = 1'd0;
reg capture_b3_c2_s10_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s13_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s15_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s17_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s19_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s21_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s23_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s25_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s27_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s29_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s31_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s33_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s35_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s37_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c2_s39_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c3_s12_enable_source_r0_next_q = 1'd0;
reg capture_b3_c3_s12_enable_source_r0_age0_q = 1'd0;
reg capture_b3_c3_s12_enable_source_r0_age1_q = 1'd0;
reg capture_b3_c3_s12_enable_source_r0_age2_q = 1'd0;
reg capture_b3_c3_s12_enable_source_r0_age3_q = 1'd0;
reg capture_b3_c3_s12_enable_source_r0_age4_q = 1'd0;
reg capture_b3_c3_s12_enable_source_r0_age5_q = 1'd0;
reg capture_b3_c3_s12_enable_source_r0_age6_q = 1'd0;
reg capture_b3_c3_s12_enable_source_r0_age7_q = 1'd0;
reg capture_b3_c3_s29_enable_source_r0_next_q = 1'd0;
reg capture_b3_c3_s29_enable_source_r0_age0_q = 1'd0;
reg capture_b3_c3_s29_enable_source_r0_age1_q = 1'd0;
reg capture_b3_c3_s29_enable_source_r0_age2_q = 1'd0;
reg capture_b3_c3_s29_enable_source_r0_age3_q = 1'd0;
reg capture_b3_c3_s29_enable_source_r0_age4_q = 1'd0;
reg capture_b3_c3_s29_enable_source_r0_age5_q = 1'd0;
reg capture_b3_c3_s29_enable_source_r0_age6_q = 1'd0;
reg capture_b3_c3_s29_enable_source_r0_age7_q = 1'd0;
reg capture_b3_c3_s30_enable_source_r0_next_q = 1'd0;
reg capture_b3_c3_s30_enable_source_r0_age0_q = 1'd0;
reg capture_b3_c3_s30_enable_source_r0_age1_q = 1'd0;
reg capture_b3_c3_s30_enable_source_r0_age2_q = 1'd0;
reg capture_b3_c3_s30_enable_source_r0_age3_q = 1'd0;
reg capture_b3_c3_s30_enable_source_r0_age4_q = 1'd0;
reg capture_b3_c3_s30_enable_source_r0_age5_q = 1'd0;
reg capture_b3_c3_s30_enable_source_r0_age6_q = 1'd0;
reg capture_b3_c3_s30_enable_source_r0_age7_q = 1'd0;
reg capture_b3_c3_s31_enable_source_r0_next_q = 1'd0;
reg capture_b3_c3_s31_enable_source_r0_age0_q = 1'd0;
reg capture_b3_c3_s31_enable_source_r0_age1_q = 1'd0;
reg capture_b3_c3_s31_enable_source_r0_age2_q = 1'd0;
reg capture_b3_c3_s31_enable_source_r0_age3_q = 1'd0;
reg capture_b3_c3_s31_enable_source_r0_age4_q = 1'd0;
reg capture_b3_c3_s31_enable_source_r0_age5_q = 1'd0;
reg capture_b3_c3_s31_enable_source_r0_age6_q = 1'd0;
reg capture_b3_c3_s31_enable_source_r0_age7_q = 1'd0;
reg capture_b3_c3_s32_enable_source_r0_next_q = 1'd0;
reg capture_b3_c3_s32_enable_source_r0_age0_q = 1'd0;
reg capture_b3_c3_s32_enable_source_r0_age1_q = 1'd0;
reg capture_b3_c3_s32_enable_source_r0_age2_q = 1'd0;
reg capture_b3_c3_s32_enable_source_r0_age3_q = 1'd0;
reg capture_b3_c3_s32_enable_source_r0_age4_q = 1'd0;
reg capture_b3_c3_s32_enable_source_r0_age5_q = 1'd0;
reg capture_b3_c3_s32_enable_source_r0_age6_q = 1'd0;
reg capture_b3_c3_s32_enable_source_r0_age7_q = 1'd0;
reg capture_b3_c3_s10_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s1_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s3_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s5_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s7_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s9_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s11_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s13_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s15_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s17_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s19_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s21_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s23_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s25_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s27_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s29_enable_source_physical0_valid_q = 1'd0;
reg capture_b3_c4_s31_enable_source_physical0_valid_q = 1'd0;
reg operator0_body_slot0_live_q = 1'd0;
reg [10:0] operator0_body_slot0_age_q = 11'd0;
reg operator0_r0_complete_q = 1'd0;
reg operator0_p2_0_active_response0_active_q = 1'd0;
reg [31:0] pipeline_b3_v4098_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4099_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4100_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4101_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4102_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4103_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4104_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4105_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4106_g0_q = 32'd0;
reg [8:0] pipeline_b3_v4107_g0_q = 9'd0;
reg [7:0] pipeline_b3_v4108_g0_q = 8'd0;
reg pipeline_b3_v4109_g0_q = 1'd0;
reg [31:0] pipeline_b3_v4110_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4171_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4172_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4173_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4174_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4175_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4176_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4177_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4178_g0_q = 32'd0;
reg pipeline_b3_v4179_g0_q = 1'd0;
reg pipeline_b3_v4187_g0_q = 1'd0;
reg [31:0] pipeline_b3_v4369_g0_q = 32'd0;
reg [31:0] pipeline_b3_v4401_g0_q = 32'd0;
wire [7:0] pipeline_b3_v4108_g0_read_e0_w8s;
wire direct_out_b29000003_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{24{(($signed(pipeline_b3_v4108_g0_read_e0_w8s) < 8'sd0) ? 1'b1 : 1'b0)}}, pipeline_b3_v4108_g0_read_e0_w8s}) == $unsigned(32'd5));
wire direct_out_b29000003_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{24{(($signed(pipeline_b3_v4108_g0_read_e0_w8s) < 8'sd0) ? 1'b1 : 1'b0)}}, pipeline_b3_v4108_g0_read_e0_w8s}) == $unsigned(32'd1));
wire direct_out_b29000003_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b29000003_c0_s3_use_e0_exclude_c0_s3 | direct_out_b29000003_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b29000003_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(pipeline_b3_v4108_g0_read_e0_w8s) < 8'sd0) ? 1'b1 : 1'b0)}}, pipeline_b3_v4108_g0_read_e0_w8s}) == $unsigned(32'd2));
wire direct_out_b29000003_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b29000003_c0_s4_use_e0_exclude_c0_s4 | direct_out_b29000003_c0_s1_use_e0_exclude_c0_s1);
wire direct_out_b29000003_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{24{(($signed(pipeline_b3_v4108_g0_read_e0_w8s) < 8'sd0) ? 1'b1 : 1'b0)}}, pipeline_b3_v4108_g0_read_e0_w8s}) == $unsigned(32'd3));
wire direct_out_b29000003_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b29000003_c0_s5_use_e0_exclude_c0_s5 | direct_out_b29000003_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b29000003_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{24{(($signed(pipeline_b3_v4108_g0_read_e0_w8s) < 8'sd0) ? 1'b1 : 1'b0)}}, pipeline_b3_v4108_g0_read_e0_w8s}) == $unsigned(32'd4));
wire direct_out_b29000003_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b29000003_c0_s7_use_e0_exclude_c0_s7 | direct_out_b29000003_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b29000003_c0_s10_use_e0_exclude_c0_s10 = (!direct_out_b29000003_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b29000003_c1_s0_use_e1_exclude_c1_s0;
wire direct_out_b29000003_c1_s1_use_e1_exclude_c1_s1 = (!direct_out_b29000003_c1_s0_use_e1_exclude_c1_s0);
wire direct_out_b29000003_c1_s2_use_e1_exclude_c1_s2;
wire blk29000003_stream_request_i363_r0;
wire direct_out_b29000003_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b29000003_c3_s8_use_e3_exclude_c3_s8;
wire direct_out_b29000003_c5_s1_use_e5_exclude_c5_s1;
wire direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6;
wire blk29000003_stream_request_i450_r0;
wire blk29000000_r0_live = blk29000000_r0_token_q;
wire blk29000000_r0_c0_active = (blk29000000_r0_live & (!(|scalar_stage_r0)));
wire blk29000000_r0_c1_active = (blk29000000_r0_live & ($unsigned({{53{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk29000000_r0_c1440_active = (blk29000000_r0_live & ($unsigned({{53{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1440)));
wire [2:0] blk29000000_commit = {blk29000000_r0_c1440_active, blk29000000_r0_c1_active, blk29000000_r0_c0_active};
wire blk29000001_r0_live = blk29000001_r0_token_q;
wire blk29000003_admission_first = blk29000003_admission_first_q;
wire blk29000003_r0_candidate;
wire blk29000003_r0_live = blk29000003_r0_token_q;
wire blk29000003_r0_c0_active = ((!(|blk29000003_phase_q)) & blk29000003_r0_candidate);
wire blk29000003_r0_c1_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd1)) & (((blk29000003_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk29000003_r0_c2_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd2)) & (((blk29000003_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk29000003_r0_c3_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd3)) & (((blk29000003_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk29000003_r0_c4_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd4)) & (((blk29000003_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk29000003_r0_c5_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd5)) & (((blk29000003_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk29000003_r0_c6_active = (blk29000003_r0_live & ((!(|blk29000003_phase_q)) & (((blk29000003_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk29000003_r0_c7_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd1)) & (((blk29000003_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk29000003_r0_c8_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd2)) & (((blk29000003_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk29000003_r0_c9_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd3)) & (((blk29000003_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk29000003_r0_c10_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd4)) & (((blk29000003_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk29000003_r0_c11_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd5)) & (((blk29000003_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk29000003_r0_c12_active = (blk29000003_r0_live & ((!(|blk29000003_phase_q)) & (((blk29000003_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk29000003_r0_c13_active = (blk29000003_r0_live & (($unsigned(blk29000003_phase_q) == $unsigned(3'd1)) & (((blk29000003_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk29000003_r0_c0_selected = (blk29000003_r0_c0_active & blk29000003_r0_live);
wire blk29000003_r0_c1_selected = (blk29000003_r0_c1_active & blk29000003_r0_live);
wire blk29000003_c2_token_first = blk29000003_token_first_s0;
wire blk29000003_c2_execute = (blk29000003_r0_live & ($unsigned(blk29000003_phase_q) == $unsigned(3'd2)));
wire blk29000003_r0_c2_selected = (blk29000003_r0_c2_active & blk29000003_r0_live);
wire blk29000003_c3_token_first = blk29000003_token_first_s0;
wire blk29000003_r0_c3_selected = (blk29000003_r0_c3_active & blk29000003_r0_live);
wire blk29000003_r0_c4_selected = (blk29000003_r0_c4_active & blk29000003_r0_live);
wire blk29000003_c5_token_first = blk29000003_token_first_s0;
wire blk29000003_r0_c5_selected = (blk29000003_r0_c5_active & blk29000003_r0_live);
wire blk29000003_r0_c6_selected = (blk29000003_r0_c6_active & blk29000003_r0_live);
wire blk29000003_c7_token_first = blk29000003_token_first_s1;
wire blk29000003_r0_c7_selected = (blk29000003_r0_c7_active & blk29000003_r0_live);
wire blk29000003_r0_c8_selected = (blk29000003_r0_c8_active & blk29000003_r0_live);
wire blk29000003_r0_c9_selected = (blk29000003_r0_c9_active & blk29000003_r0_live);
wire blk29000003_r0_c10_selected = (blk29000003_r0_c10_active & blk29000003_r0_live);
wire blk29000003_r0_c11_selected = (blk29000003_r0_c11_active & blk29000003_r0_live);
wire blk29000003_r0_c12_selected = (blk29000003_r0_c12_active & blk29000003_r0_live);
wire blk29000003_c13_token_last = blk29000003_token_last_token_s2;
wire blk29000003_r0_c13_selected = (blk29000003_r0_c13_active & blk29000003_r0_live);
wire [13:0] blk29000003_commit = {blk29000003_r0_c13_selected, blk29000003_r0_c12_selected, blk29000003_r0_c11_selected, blk29000003_r0_c10_selected, blk29000003_r0_c9_selected, blk29000003_r0_c8_selected, blk29000003_r0_c7_selected, blk29000003_r0_c6_selected, blk29000003_r0_c5_selected, blk29000003_r0_c4_selected, blk29000003_r0_c3_selected, blk29000003_r0_c2_selected, blk29000003_r0_c1_selected, blk29000003_r0_c0_selected};
wire direct_out_b29000003_c1_s3_use_e1_exclude_c1_s3;
wire direct_out_b29000003_c1_s5_use_e1_exclude_c1_s5 = (!direct_out_b29000003_c1_s3_use_e1_exclude_c1_s3);
wire [28:0] pipeline_b3_v4098_g0_read_e2_w29s = (blk29000003_c2_token_first ? 29'd0 : pipeline_b3_v4098_g0_q);
wire [31:0] direct_out_b29000003_c2_s0_use_e2_exclude_c2_s0 = ({{3{(($signed(pipeline_b3_v4098_g0_read_e2_w29s) < 29'sd0) ? 1'b1 : 1'b0)}}, pipeline_b3_v4098_g0_read_e2_w29s} << 3);
wire [8:0] pipeline_b3_v4107_g0_read_e2_w9u = (blk29000003_c2_token_first ? 9'd1 : pipeline_b3_v4107_g0_q);
wire [11:0] direct_out_b29000003_c2_s1_use_e2_exclude_c2_s1 = ({{3{1'b0}}, pipeline_b3_v4107_g0_read_e2_w9u} << 3);
wire [26:0] pipeline_b3_v4098_g0_read_e2_w27s = (blk29000003_c2_token_first ? 27'd0 : pipeline_b3_v4098_g0_q);
wire [31:0] direct_out_b29000003_c2_s2_use_e2_exclude_c2_s2 = ({{5{(($signed(pipeline_b3_v4098_g0_read_e2_w27s) < 27'sd0) ? 1'b1 : 1'b0)}}, pipeline_b3_v4098_g0_read_e2_w27s} << 5);
wire [13:0] direct_out_b29000003_c2_s3_use_e2_exclude_c2_s3 = ({{5{1'b0}}, pipeline_b3_v4107_g0_read_e2_w9u} << 5);
wire [31:0] direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b29000003_c2_s0_use_e2_exclude_c2_s0 + direct_out_b29000003_c2_s2_use_e2_exclude_c2_s2);
wire [13:0] direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 = ({{2{1'b0}}, direct_out_b29000003_c2_s1_use_e2_exclude_c2_s1} + direct_out_b29000003_c2_s3_use_e2_exclude_c2_s3);
wire direct_out_b29000003_c2_s6_use_e2_exclude_c2_s6;
wire [31:0] pipeline_b3_v4098_g0_read_e2_w32s = (blk29000003_c2_token_first ? 32'd0 : pipeline_b3_v4098_g0_q);
wire direct_out_b29000003_c2_s9_use_e2_exclude_c2_s9 = (|pipeline_b3_v4098_g0_read_e2_w32s);
wire direct_out_b29000003_c2_s11_use_e2_exclude_c2_s11 = ($unsigned(pipeline_b3_v4098_g0_read_e2_w32s) < $unsigned(32'd288));
wire [13:0] direct_out_b29000003_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 | 14'd1);
wire [13:0] direct_out_b29000003_c2_s14_use_e2_exclude_c2_s14 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 | 14'd2);
wire [13:0] direct_out_b29000003_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 | 14'd3);
wire [13:0] direct_out_b29000003_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 | 14'd4);
wire [13:0] direct_out_b29000003_c2_s20_use_e2_exclude_c2_s20 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 | 14'd5);
wire [13:0] direct_out_b29000003_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 | 14'd6);
wire [13:0] direct_out_b29000003_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 | 14'd7);
wire [13:0] direct_out_b29000003_c2_s26_use_e2_exclude_c2_s26 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 + 14'd8);
wire [13:0] direct_out_b29000003_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 + 14'd9);
wire [13:0] direct_out_b29000003_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 + 14'd10);
wire [13:0] direct_out_b29000003_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 + 14'd11);
wire [13:0] direct_out_b29000003_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 + 14'd13);
wire [13:0] direct_out_b29000003_c2_s36_use_e2_exclude_c2_s36 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 + 14'd14);
wire [13:0] direct_out_b29000003_c2_s38_use_e2_exclude_c2_s38 = (direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 + 14'd15);
wire direct_out_b29000003_c2_s40_use_e2_exclude_c2_s40;
wire [31:0] direct_out_b29000003_c2_s41_use_e2_exclude_c2_s41 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 | 32'd1);
wire [31:0] direct_out_b29000003_c2_s42_use_e2_exclude_c2_s42 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 | 32'd2);
wire [31:0] direct_out_b29000003_c2_s43_use_e2_exclude_c2_s43 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 | 32'd3);
wire [31:0] direct_out_b29000003_c2_s44_use_e2_exclude_c2_s44 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 | 32'd4);
wire [31:0] direct_out_b29000003_c2_s45_use_e2_exclude_c2_s45 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 | 32'd5);
wire [31:0] direct_out_b29000003_c2_s46_use_e2_exclude_c2_s46 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 | 32'd6);
wire [31:0] direct_out_b29000003_c2_s47_use_e2_exclude_c2_s47 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 | 32'd7);
wire [31:0] direct_out_b29000003_c2_s48_use_e2_exclude_c2_s48 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 + 32'd8);
wire [31:0] direct_out_b29000003_c2_s49_use_e2_exclude_c2_s49 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 + 32'd9);
wire [31:0] direct_out_b29000003_c2_s50_use_e2_exclude_c2_s50 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 + 32'd10);
wire [31:0] direct_out_b29000003_c2_s51_use_e2_exclude_c2_s51 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 + 32'd11);
wire [31:0] direct_out_b29000003_c2_s52_use_e2_exclude_c2_s52 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 + 32'd13);
wire [31:0] direct_out_b29000003_c2_s53_use_e2_exclude_c2_s53 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 + 32'd14);
wire [31:0] direct_out_b29000003_c2_s54_use_e2_exclude_c2_s54 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 + 32'd15);
wire [31:0] direct_out_b29000003_c2_s55_use_e2_exclude_c2_s55 = (direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 + 32'd36);
wire direct_out_b29000003_c2_s56_use_e2_exclude_c2_s56;
wire direct_out_b29000003_c2_s57_use_e2_exclude_c2_s57 = (direct_out_b29000003_c2_s9_use_e2_exclude_c2_s9 & direct_out_b29000003_c2_s56_use_e2_exclude_c2_s56);
wire direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58 = (direct_out_b29000003_c2_s11_use_e2_exclude_c2_s11 & direct_out_b29000003_c2_s57_use_e2_exclude_c2_s57);
wire pipeline_b3_v4179_g0_read_e2_w1u = pipeline_b3_v4179_g0_q;
wire [7:0] store_b3_c2_s59_payload_use_e2 = {{{31{1'b0}}, pipeline_b3_v4179_g0_read_e2_w1u}};
wire direct_out_b29000003_c2_s61_use_e2_exclude_c2_s61 = (!direct_out_b29000003_c2_s40_use_e2_exclude_c2_s40);
wire [7:0] pipeline_b3_v4401_g0_read_e2_w8s = pipeline_b3_v4401_g0_q;
wire [7:0] store_b3_c2_s63_payload_use_e2 = {{{24{1'b0}}, pipeline_b3_v4401_g0_read_e2_w8s}};
wire [31:0] pipeline_b3_v4401_g0_read_e2_w32s = pipeline_b3_v4401_g0_q;
wire [23:0] direct_out_b29000003_c2_s64_use_e2_exclude_c2_s64 = (pipeline_b3_v4401_g0_read_e2_w32s >> 8);
wire [7:0] direct_out_b29000003_c2_s65_use_e2_exclude_c2_s65 = direct_out_b29000003_c2_s64_use_e2_exclude_c2_s64[7:0];
wire [7:0] store_b3_c2_s66_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s65_use_e2_exclude_c2_s65}};
wire [15:0] direct_out_b29000003_c2_s67_use_e2_exclude_c2_s67 = (pipeline_b3_v4401_g0_read_e2_w32s >> 16);
wire [7:0] direct_out_b29000003_c2_s68_use_e2_exclude_c2_s68 = direct_out_b29000003_c2_s67_use_e2_exclude_c2_s67[7:0];
wire [7:0] store_b3_c2_s69_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s68_use_e2_exclude_c2_s68}};
wire [7:0] direct_out_b29000003_c2_s70_use_e2_exclude_c2_s70 = (pipeline_b3_v4401_g0_read_e2_w32s >> 24);
wire [7:0] store_b3_c2_s71_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s70_use_e2_exclude_c2_s70}};
wire [7:0] pipeline_b3_v4171_g0_read_e2_w8s = pipeline_b3_v4171_g0_q;
wire [7:0] store_b3_c2_s73_payload_use_e2 = {{{24{1'b0}}, pipeline_b3_v4171_g0_read_e2_w8s}};
wire [31:0] pipeline_b3_v4171_g0_read_e2_w32s = pipeline_b3_v4171_g0_q;
wire [23:0] direct_out_b29000003_c2_s74_use_e2_exclude_c2_s74 = (pipeline_b3_v4171_g0_read_e2_w32s >> 8);
wire [7:0] direct_out_b29000003_c2_s75_use_e2_exclude_c2_s75 = direct_out_b29000003_c2_s74_use_e2_exclude_c2_s74[7:0];
wire [7:0] store_b3_c2_s76_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s75_use_e2_exclude_c2_s75}};
wire [15:0] direct_out_b29000003_c2_s77_use_e2_exclude_c2_s77 = (pipeline_b3_v4171_g0_read_e2_w32s >> 16);
wire [7:0] direct_out_b29000003_c2_s78_use_e2_exclude_c2_s78 = direct_out_b29000003_c2_s77_use_e2_exclude_c2_s77[7:0];
wire [7:0] store_b3_c2_s79_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s78_use_e2_exclude_c2_s78}};
wire [7:0] direct_out_b29000003_c2_s80_use_e2_exclude_c2_s80 = (pipeline_b3_v4171_g0_read_e2_w32s >> 24);
wire [7:0] store_b3_c2_s81_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s80_use_e2_exclude_c2_s80}};
wire [7:0] pipeline_b3_v4172_g0_read_e2_w8s = pipeline_b3_v4172_g0_q;
wire [7:0] store_b3_c2_s83_payload_use_e2 = {{{24{1'b0}}, pipeline_b3_v4172_g0_read_e2_w8s}};
wire [31:0] pipeline_b3_v4172_g0_read_e2_w32s = pipeline_b3_v4172_g0_q;
wire [23:0] direct_out_b29000003_c2_s84_use_e2_exclude_c2_s84 = (pipeline_b3_v4172_g0_read_e2_w32s >> 8);
wire [7:0] direct_out_b29000003_c2_s85_use_e2_exclude_c2_s85 = direct_out_b29000003_c2_s84_use_e2_exclude_c2_s84[7:0];
wire [7:0] store_b3_c2_s86_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s85_use_e2_exclude_c2_s85}};
wire [15:0] direct_out_b29000003_c2_s87_use_e2_exclude_c2_s87 = (pipeline_b3_v4172_g0_read_e2_w32s >> 16);
wire [7:0] direct_out_b29000003_c2_s88_use_e2_exclude_c2_s88 = direct_out_b29000003_c2_s87_use_e2_exclude_c2_s87[7:0];
wire [7:0] store_b3_c2_s89_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s88_use_e2_exclude_c2_s88}};
wire [7:0] direct_out_b29000003_c2_s90_use_e2_exclude_c2_s90 = (pipeline_b3_v4172_g0_read_e2_w32s >> 24);
wire [7:0] store_b3_c2_s91_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s90_use_e2_exclude_c2_s90}};
wire [31:0] pipeline_b3_v4173_g0_read_e2_w32s = pipeline_b3_v4173_g0_q;
wire [23:0] direct_out_b29000003_c2_s92_use_e2_exclude_c2_s92 = (pipeline_b3_v4173_g0_read_e2_w32s >> 8);
wire [7:0] direct_out_b29000003_c2_s93_use_e2_exclude_c2_s93 = direct_out_b29000003_c2_s92_use_e2_exclude_c2_s92[7:0];
wire [7:0] store_b3_c2_s94_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s93_use_e2_exclude_c2_s93}};
wire [15:0] direct_out_b29000003_c2_s95_use_e2_exclude_c2_s95 = (pipeline_b3_v4173_g0_read_e2_w32s >> 16);
wire [7:0] direct_out_b29000003_c2_s96_use_e2_exclude_c2_s96 = direct_out_b29000003_c2_s95_use_e2_exclude_c2_s95[7:0];
wire [7:0] store_b3_c2_s97_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s96_use_e2_exclude_c2_s96}};
wire [7:0] direct_out_b29000003_c2_s98_use_e2_exclude_c2_s98 = (pipeline_b3_v4173_g0_read_e2_w32s >> 24);
wire [7:0] store_b3_c2_s99_payload_use_e2 = {{{24{1'b0}}, direct_out_b29000003_c2_s98_use_e2_exclude_c2_s98}};
wire [31:0] pipeline_b3_v4098_g0_read_e3_w32s = (blk29000003_c3_token_first ? 32'd0 : pipeline_b3_v4098_g0_q);
wire direct_out_b29000003_c3_s0_use_e3_exclude_c3_s0 = ($unsigned(pipeline_b3_v4098_g0_read_e3_w32s) < $unsigned(32'd289));
wire direct_out_b29000003_c3_s2_use_e3_exclude_c3_s2 = (!direct_out_b29000003_c3_s1_use_e3_exclude_c3_s1);
wire [31:0] direct_out_b29000003_c3_s3_use_e3_exclude_c3_s3 = (direct_out_b29000003_c3_s2_use_e3_exclude_c3_s2 ? pipeline_b3_v4098_g0_read_e3_w32s : 32'd0);
wire [31:0] direct_out_b29000003_c3_s4_use_e3_exclude_c3_s4 = (pipeline_b3_v4098_g0_read_e3_w32s + {{31{1'b0}}, direct_out_b29000003_c3_s0_use_e3_exclude_c3_s0});
wire [31:0] direct_out_b29000003_c3_s5_use_e3_exclude_c3_s5;
wire direct_out_b29000003_c3_s7_use_e3_exclude_c3_s7 = (!(|pipeline_b3_v4098_g0_read_e3_w32s));
wire [31:0] direct_out_b29000003_c3_s11_use_e3_exclude_c3_s11 = (direct_out_b29000003_c3_s0_use_e3_exclude_c3_s0 ? pipeline_b3_v4098_g0_read_e3_w32s : 32'd0);
wire direct_out_b29000003_c3_s33_use_e3_exclude_c3_s33;
wire direct_out_b29000003_c3_s34_use_e3_exclude_c3_s34;
wire [7:0] pipeline_b3_v4175_g0_read_e3_w8s = pipeline_b3_v4175_g0_q;
wire [7:0] store_b3_c3_s36_payload_use_e3 = {{{24{1'b0}}, pipeline_b3_v4175_g0_read_e3_w8s}};
wire [31:0] pipeline_b3_v4369_g0_read_e3_w32s = pipeline_b3_v4369_g0_q;
wire direct_out_b29000003_c3_s37_use_e3_exclude_c3_s37 = ($unsigned(pipeline_b3_v4369_g0_read_e3_w32s) == $unsigned(32'd2));
wire direct_out_b29000003_c3_s38_use_e3_exclude_c3_s38 = (direct_out_b29000003_c3_s34_use_e3_exclude_c3_s34 & direct_out_b29000003_c3_s37_use_e3_exclude_c3_s37);
wire [31:0] direct_out_b29000003_c3_s39_use_e3_exclude_c3_s39 = (direct_out_b29000003_c3_s38_use_e3_exclude_c3_s38 ? 32'd1 : pipeline_b3_v4098_g0_read_e3_w32s);
wire [31:0] direct_out_b29000003_c3_s40_use_e3_exclude_c3_s40 = (direct_out_b29000003_c3_s33_use_e3_exclude_c3_s33 ? direct_out_b29000003_c3_s5_use_e3_exclude_c3_s5 : direct_out_b29000003_c3_s39_use_e3_exclude_c3_s39);
wire [7:0] direct_out_b29000003_c4_s31_use_e5_exclude_c4_s31;
wire direct_out_b29000003_c5_s2_use_e5_exclude_c5_s2 = (!direct_out_b29000003_c5_s1_use_e5_exclude_c5_s1);
wire direct_out_b29000003_c5_s3_use_e5_exclude_c5_s3;
wire [1:0] direct_out_b29000003_c5_s4_use_e5_exclude_c5_s4 = (direct_out_b29000003_c5_s3_use_e5_exclude_c5_s3 ? 2'd1 : 2'd2);
wire [7:0] direct_out_b29000003_c5_s7_use_e5_exclude_c5_s7 = (direct_out_b29000003_c4_s31_use_e5_exclude_c4_s31 + 8'd3);
wire pipeline_b3_v4109_g0_read_e5_w1u = (blk29000003_c5_token_first ? 1'd0 : pipeline_b3_v4109_g0_q);
wire [31:0] direct_out_b29000003_c5_s9_use_e5_exclude_c5_s9 = {{31{1'b0}}, pipeline_b3_v4109_g0_read_e5_w1u};
wire direct_out_b29000003_c5_s10_use_e5_exclude_c5_s10;
wire direct_out_b29000003_c5_s11_use_e5_exclude_c5_s11 = (!direct_out_b29000003_c5_s10_use_e5_exclude_c5_s10);
wire [2:0] direct_out_b29000003_c5_s12_use_e5_exclude_c5_s12 = (direct_out_b29000003_c5_s11_use_e5_exclude_c5_s11 ? 3'd4 : 3'd5);
wire direct_out_b29000003_c5_s13_use_e5_exclude_c5_s13;
wire [7:0] direct_out_b29000003_c5_s14_use_e5_exclude_c5_s14 = (direct_out_b29000003_c5_s13_use_e5_exclude_c5_s13 ? 8'd0 : direct_out_b29000003_c5_s7_use_e5_exclude_c5_s7);
wire direct_out_b29000003_c5_s15_use_e5_exclude_c5_s15;
wire direct_out_b29000003_c5_s16_use_e5_exclude_c5_s16 = (direct_out_b29000003_c5_s13_use_e5_exclude_c5_s13 | direct_out_b29000003_c5_s15_use_e5_exclude_c5_s15);
wire direct_out_b29000003_c5_s17_use_e5_exclude_c5_s17;
wire pipeline_b3_v4179_g0_read_e5_w1u = pipeline_b3_v4179_g0_q;
wire [2:0] direct_out_b29000003_c5_s20_use_e5_exclude_c5_s20;
wire [2:0] direct_out_b29000003_c5_s21_use_e5_exclude_c5_s21;
wire direct_out_b29000003_c5_s22_use_e5_exclude_c5_s22;
wire [7:0] direct_out_b29000003_c5_s23_use_e5_exclude_c5_s23 = (direct_out_b29000003_c5_s15_use_e5_exclude_c5_s15 ? {{5{1'b0}}, direct_out_b29000003_c5_s21_use_e5_exclude_c5_s21} : direct_out_b29000003_c5_s14_use_e5_exclude_c5_s14);
wire [2:0] direct_out_b29000003_c5_s24_use_e5_exclude_c5_s24 = (direct_out_b29000003_c5_s22_use_e5_exclude_c5_s22 ? {{1{1'b0}}, direct_out_b29000003_c5_s4_use_e5_exclude_c5_s4} : direct_out_b29000003_c5_s20_use_e5_exclude_c5_s20);
wire [7:0] direct_out_b29000003_c5_s25_use_e5_exclude_c5_s25 = (direct_out_b29000003_c5_s17_use_e5_exclude_c5_s17 ? direct_out_b29000003_c5_s23_use_e5_exclude_c5_s23 : {{5{1'b0}}, direct_out_b29000003_c5_s24_use_e5_exclude_c5_s24});
wire [7:0] direct_out_b29000003_c6_s1_use_e7_exclude_c6_s1;
wire [7:0] direct_out_b29000003_c6_s3_use_e7_exclude_c6_s3;
wire [7:0] direct_out_b29000003_c6_s5_use_e7_exclude_c6_s5;
wire [7:0] direct_out_b29000003_c6_s7_use_e7_exclude_c6_s7;
wire [7:0] direct_out_b29000003_c6_s9_use_e7_exclude_c6_s9;
wire [8:0] pipeline_b3_v4107_g0_read_e7_w9u = (blk29000003_c7_token_first ? 9'd1 : pipeline_b3_v4107_g0_q);
wire direct_out_b29000003_c7_s1_use_e7_exclude_c7_s1;
wire [8:0] direct_out_b29000003_c7_s2_use_e7_exclude_c7_s2 = (pipeline_b3_v4107_g0_read_e7_w9u + 9'd1);
wire [8:0] direct_out_b29000003_c7_s3_use_e7_exclude_c7_s3;
wire [8:0] direct_out_b29000003_c7_s4_use_e7_exclude_c7_s4 = (direct_out_b29000003_c7_s1_use_e7_exclude_c7_s1 ? direct_out_b29000003_c7_s3_use_e7_exclude_c7_s3 : pipeline_b3_v4107_g0_read_e7_w9u);
wire [7:0] direct_out_b29000003_c7_s5_use_e7_exclude_c7_s5;
wire [7:0] direct_out_b29000003_c7_s6_use_e7_exclude_c7_s6;
wire [15:0] direct_out_b29000003_c7_s7_use_e7_exclude_c7_s7 = ({{8{1'b0}}, direct_out_b29000003_c7_s6_use_e7_exclude_c7_s6} << 8);
wire [31:0] direct_out_b29000003_c7_s8_use_e7_exclude_c7_s8 = ({{24{1'b0}}, direct_out_b29000003_c7_s5_use_e7_exclude_c7_s5} | {{16{1'b0}}, direct_out_b29000003_c7_s7_use_e7_exclude_c7_s7});
wire [7:0] direct_out_b29000003_c7_s9_use_e7_exclude_c7_s9;
wire [23:0] direct_out_b29000003_c7_s10_use_e7_exclude_c7_s10 = ({{16{1'b0}}, direct_out_b29000003_c7_s9_use_e7_exclude_c7_s9} << 16);
wire [31:0] direct_out_b29000003_c7_s11_use_e7_exclude_c7_s11 = (direct_out_b29000003_c7_s8_use_e7_exclude_c7_s8 | {{8{1'b0}}, direct_out_b29000003_c7_s10_use_e7_exclude_c7_s10});
wire [7:0] direct_out_b29000003_c7_s12_use_e7_exclude_c7_s12;
wire [31:0] direct_out_b29000003_c7_s13_use_e7_exclude_c7_s13 = ({{24{1'b0}}, direct_out_b29000003_c7_s12_use_e7_exclude_c7_s12} << 24);
wire [31:0] direct_out_b29000003_c7_s14_use_e7_exclude_c7_s14 = (direct_out_b29000003_c7_s11_use_e7_exclude_c7_s11 | direct_out_b29000003_c7_s13_use_e7_exclude_c7_s13);
wire [7:0] direct_out_b29000003_c7_s15_use_e7_exclude_c7_s15;
wire [7:0] direct_out_b29000003_c7_s16_use_e7_exclude_c7_s16;
wire [15:0] direct_out_b29000003_c7_s17_use_e7_exclude_c7_s17 = ({{8{1'b0}}, direct_out_b29000003_c7_s16_use_e7_exclude_c7_s16} << 8);
wire [31:0] direct_out_b29000003_c7_s18_use_e7_exclude_c7_s18 = ({{24{1'b0}}, direct_out_b29000003_c7_s15_use_e7_exclude_c7_s15} | {{16{1'b0}}, direct_out_b29000003_c7_s17_use_e7_exclude_c7_s17});
wire [7:0] direct_out_b29000003_c7_s19_use_e7_exclude_c7_s19;
wire [23:0] direct_out_b29000003_c7_s20_use_e7_exclude_c7_s20 = ({{16{1'b0}}, direct_out_b29000003_c7_s19_use_e7_exclude_c7_s19} << 16);
wire [31:0] direct_out_b29000003_c7_s21_use_e7_exclude_c7_s21 = (direct_out_b29000003_c7_s18_use_e7_exclude_c7_s18 | {{8{1'b0}}, direct_out_b29000003_c7_s20_use_e7_exclude_c7_s20});
wire [7:0] direct_out_b29000003_c7_s22_use_e7_exclude_c7_s22;
wire [31:0] direct_out_b29000003_c7_s23_use_e7_exclude_c7_s23 = ({{24{1'b0}}, direct_out_b29000003_c7_s22_use_e7_exclude_c7_s22} << 24);
wire [31:0] direct_out_b29000003_c7_s24_use_e7_exclude_c7_s24 = (direct_out_b29000003_c7_s21_use_e7_exclude_c7_s21 | direct_out_b29000003_c7_s23_use_e7_exclude_c7_s23);
wire [7:0] direct_out_b29000003_c7_s25_use_e7_exclude_c7_s25;
wire [7:0] direct_out_b29000003_c7_s26_use_e7_exclude_c7_s26;
wire [15:0] direct_out_b29000003_c7_s27_use_e7_exclude_c7_s27 = ({{8{1'b0}}, direct_out_b29000003_c7_s26_use_e7_exclude_c7_s26} << 8);
wire [31:0] direct_out_b29000003_c7_s28_use_e7_exclude_c7_s28 = ({{24{1'b0}}, direct_out_b29000003_c7_s25_use_e7_exclude_c7_s25} | {{16{1'b0}}, direct_out_b29000003_c7_s27_use_e7_exclude_c7_s27});
wire [7:0] direct_out_b29000003_c7_s29_use_e7_exclude_c7_s29;
wire [23:0] direct_out_b29000003_c7_s30_use_e7_exclude_c7_s30 = ({{16{1'b0}}, direct_out_b29000003_c7_s29_use_e7_exclude_c7_s29} << 16);
wire [31:0] direct_out_b29000003_c7_s31_use_e7_exclude_c7_s31 = (direct_out_b29000003_c7_s28_use_e7_exclude_c7_s28 | {{8{1'b0}}, direct_out_b29000003_c7_s30_use_e7_exclude_c7_s30});
wire [7:0] direct_out_b29000003_c7_s32_use_e7_exclude_c7_s32;
wire [31:0] direct_out_b29000003_c7_s33_use_e7_exclude_c7_s33 = ({{24{1'b0}}, direct_out_b29000003_c7_s32_use_e7_exclude_c7_s32} << 24);
wire [31:0] direct_out_b29000003_c7_s34_use_e7_exclude_c7_s34 = (direct_out_b29000003_c7_s31_use_e7_exclude_c7_s31 | direct_out_b29000003_c7_s33_use_e7_exclude_c7_s33);
wire [7:0] direct_out_b29000003_c7_s36_use_e7_exclude_c7_s36;
wire [15:0] direct_out_b29000003_c7_s37_use_e7_exclude_c7_s37 = ({{8{1'b0}}, direct_out_b29000003_c7_s36_use_e7_exclude_c7_s36} << 8);
wire [31:0] direct_out_b29000003_c7_s38_use_e7_exclude_c7_s38 = ({{24{1'b0}}, direct_out_b29000003_c6_s1_use_e7_exclude_c6_s1} | {{16{1'b0}}, direct_out_b29000003_c7_s37_use_e7_exclude_c7_s37});
wire [7:0] direct_out_b29000003_c7_s39_use_e7_exclude_c7_s39;
wire [23:0] direct_out_b29000003_c7_s40_use_e7_exclude_c7_s40 = ({{16{1'b0}}, direct_out_b29000003_c7_s39_use_e7_exclude_c7_s39} << 16);
wire [31:0] direct_out_b29000003_c7_s41_use_e7_exclude_c7_s41 = (direct_out_b29000003_c7_s38_use_e7_exclude_c7_s38 | {{8{1'b0}}, direct_out_b29000003_c7_s40_use_e7_exclude_c7_s40});
wire [7:0] direct_out_b29000003_c7_s42_use_e7_exclude_c7_s42;
wire [31:0] direct_out_b29000003_c7_s43_use_e7_exclude_c7_s43 = ({{24{1'b0}}, direct_out_b29000003_c7_s42_use_e7_exclude_c7_s42} << 24);
wire [31:0] direct_out_b29000003_c7_s44_use_e7_exclude_c7_s44 = (direct_out_b29000003_c7_s41_use_e7_exclude_c7_s41 | direct_out_b29000003_c7_s43_use_e7_exclude_c7_s43);
wire [7:0] direct_out_b29000003_c7_s45_use_e7_exclude_c7_s45;
wire [7:0] direct_out_b29000003_c7_s46_use_e7_exclude_c7_s46;
wire [15:0] direct_out_b29000003_c7_s47_use_e7_exclude_c7_s47 = ({{8{1'b0}}, direct_out_b29000003_c7_s46_use_e7_exclude_c7_s46} << 8);
wire [31:0] direct_out_b29000003_c7_s48_use_e7_exclude_c7_s48 = ({{24{1'b0}}, direct_out_b29000003_c7_s45_use_e7_exclude_c7_s45} | {{16{1'b0}}, direct_out_b29000003_c7_s47_use_e7_exclude_c7_s47});
wire [7:0] direct_out_b29000003_c7_s49_use_e7_exclude_c7_s49;
wire [23:0] direct_out_b29000003_c7_s50_use_e7_exclude_c7_s50 = ({{16{1'b0}}, direct_out_b29000003_c7_s49_use_e7_exclude_c7_s49} << 16);
wire [31:0] direct_out_b29000003_c7_s51_use_e7_exclude_c7_s51 = (direct_out_b29000003_c7_s48_use_e7_exclude_c7_s48 | {{8{1'b0}}, direct_out_b29000003_c7_s50_use_e7_exclude_c7_s50});
wire [7:0] direct_out_b29000003_c7_s52_use_e7_exclude_c7_s52;
wire [31:0] direct_out_b29000003_c7_s53_use_e7_exclude_c7_s53 = ({{24{1'b0}}, direct_out_b29000003_c7_s52_use_e7_exclude_c7_s52} << 24);
wire [31:0] direct_out_b29000003_c7_s54_use_e7_exclude_c7_s54 = (direct_out_b29000003_c7_s51_use_e7_exclude_c7_s51 | direct_out_b29000003_c7_s53_use_e7_exclude_c7_s53);
wire [7:0] direct_out_b29000003_c7_s55_use_e7_exclude_c7_s55;
wire [7:0] direct_out_b29000003_c7_s56_use_e7_exclude_c7_s56;
wire [15:0] direct_out_b29000003_c7_s57_use_e7_exclude_c7_s57 = ({{8{1'b0}}, direct_out_b29000003_c7_s56_use_e7_exclude_c7_s56} << 8);
wire [31:0] direct_out_b29000003_c7_s58_use_e7_exclude_c7_s58 = ({{24{1'b0}}, direct_out_b29000003_c7_s55_use_e7_exclude_c7_s55} | {{16{1'b0}}, direct_out_b29000003_c7_s57_use_e7_exclude_c7_s57});
wire [7:0] direct_out_b29000003_c7_s59_use_e7_exclude_c7_s59;
wire [23:0] direct_out_b29000003_c7_s60_use_e7_exclude_c7_s60 = ({{16{1'b0}}, direct_out_b29000003_c7_s59_use_e7_exclude_c7_s59} << 16);
wire [31:0] direct_out_b29000003_c7_s61_use_e7_exclude_c7_s61 = (direct_out_b29000003_c7_s58_use_e7_exclude_c7_s58 | {{8{1'b0}}, direct_out_b29000003_c7_s60_use_e7_exclude_c7_s60});
wire [7:0] direct_out_b29000003_c7_s62_use_e7_exclude_c7_s62;
wire [31:0] direct_out_b29000003_c7_s63_use_e7_exclude_c7_s63 = ({{24{1'b0}}, direct_out_b29000003_c7_s62_use_e7_exclude_c7_s62} << 24);
wire [31:0] direct_out_b29000003_c7_s64_use_e7_exclude_c7_s64 = (direct_out_b29000003_c7_s61_use_e7_exclude_c7_s61 | direct_out_b29000003_c7_s63_use_e7_exclude_c7_s63);
wire [7:0] direct_out_b29000003_c7_s65_use_e7_exclude_c7_s65;
wire [7:0] direct_out_b29000003_c7_s66_use_e7_exclude_c7_s66;
wire [15:0] direct_out_b29000003_c7_s67_use_e7_exclude_c7_s67 = ({{8{1'b0}}, direct_out_b29000003_c7_s66_use_e7_exclude_c7_s66} << 8);
wire [31:0] direct_out_b29000003_c7_s68_use_e7_exclude_c7_s68 = ({{24{1'b0}}, direct_out_b29000003_c7_s65_use_e7_exclude_c7_s65} | {{16{1'b0}}, direct_out_b29000003_c7_s67_use_e7_exclude_c7_s67});
wire [7:0] direct_out_b29000003_c7_s69_use_e7_exclude_c7_s69;
wire [23:0] direct_out_b29000003_c7_s70_use_e7_exclude_c7_s70 = ({{16{1'b0}}, direct_out_b29000003_c7_s69_use_e7_exclude_c7_s69} << 16);
wire [31:0] direct_out_b29000003_c7_s71_use_e7_exclude_c7_s71 = (direct_out_b29000003_c7_s68_use_e7_exclude_c7_s68 | {{8{1'b0}}, direct_out_b29000003_c7_s70_use_e7_exclude_c7_s70});
wire [7:0] direct_out_b29000003_c7_s72_use_e7_exclude_c7_s72;
wire [31:0] direct_out_b29000003_c7_s73_use_e7_exclude_c7_s73 = ({{24{1'b0}}, direct_out_b29000003_c7_s72_use_e7_exclude_c7_s72} << 24);
wire [31:0] direct_out_b29000003_c7_s74_use_e7_exclude_c7_s74 = (direct_out_b29000003_c7_s71_use_e7_exclude_c7_s71 | direct_out_b29000003_c7_s73_use_e7_exclude_c7_s73);
wire [7:0] direct_out_b29000003_c7_s75_use_e7_exclude_c7_s75;
wire [7:0] direct_out_b29000003_c7_s76_use_e7_exclude_c7_s76;
wire [15:0] direct_out_b29000003_c7_s77_use_e7_exclude_c7_s77 = ({{8{1'b0}}, direct_out_b29000003_c7_s76_use_e7_exclude_c7_s76} << 8);
wire [31:0] direct_out_b29000003_c7_s78_use_e7_exclude_c7_s78 = ({{24{1'b0}}, direct_out_b29000003_c7_s75_use_e7_exclude_c7_s75} | {{16{1'b0}}, direct_out_b29000003_c7_s77_use_e7_exclude_c7_s77});
wire [7:0] direct_out_b29000003_c7_s79_use_e7_exclude_c7_s79;
wire [23:0] direct_out_b29000003_c7_s80_use_e7_exclude_c7_s80 = ({{16{1'b0}}, direct_out_b29000003_c7_s79_use_e7_exclude_c7_s79} << 16);
wire [31:0] direct_out_b29000003_c7_s81_use_e7_exclude_c7_s81 = (direct_out_b29000003_c7_s78_use_e7_exclude_c7_s78 | {{8{1'b0}}, direct_out_b29000003_c7_s80_use_e7_exclude_c7_s80});
wire [7:0] direct_out_b29000003_c7_s82_use_e7_exclude_c7_s82;
wire [31:0] direct_out_b29000003_c7_s83_use_e7_exclude_c7_s83 = ({{24{1'b0}}, direct_out_b29000003_c7_s82_use_e7_exclude_c7_s82} << 24);
wire [31:0] direct_out_b29000003_c7_s84_use_e7_exclude_c7_s84 = (direct_out_b29000003_c7_s81_use_e7_exclude_c7_s81 | direct_out_b29000003_c7_s83_use_e7_exclude_c7_s83);
wire [15:0] direct_out_b29000003_c7_s87_use_e7_exclude_c7_s87 = ({{8{1'b0}}, direct_out_b29000003_c6_s5_use_e7_exclude_c6_s5} << 8);
wire [31:0] direct_out_b29000003_c7_s88_use_e7_exclude_c7_s88 = ({{24{1'b0}}, direct_out_b29000003_c6_s3_use_e7_exclude_c6_s3} | {{16{1'b0}}, direct_out_b29000003_c7_s87_use_e7_exclude_c7_s87});
wire [23:0] direct_out_b29000003_c7_s90_use_e7_exclude_c7_s90 = ({{16{1'b0}}, direct_out_b29000003_c6_s7_use_e7_exclude_c6_s7} << 16);
wire [31:0] direct_out_b29000003_c7_s91_use_e7_exclude_c7_s91 = (direct_out_b29000003_c7_s88_use_e7_exclude_c7_s88 | {{8{1'b0}}, direct_out_b29000003_c7_s90_use_e7_exclude_c7_s90});
wire [31:0] direct_out_b29000003_c7_s93_use_e7_exclude_c7_s93 = ({{24{1'b0}}, direct_out_b29000003_c6_s9_use_e7_exclude_c6_s9} << 24);
wire [31:0] direct_out_b29000003_c7_s94_use_e7_exclude_c7_s94 = (direct_out_b29000003_c7_s91_use_e7_exclude_c7_s91 | direct_out_b29000003_c7_s93_use_e7_exclude_c7_s93);
wire direct_out_b29000003_c7_s95_use_e7_exclude_c7_s95;
wire [7:0] pipeline_b3_v4173_g0_read_e7_w8s = pipeline_b3_v4173_g0_q;
wire [7:0] pipeline_b3_v4174_g0_read_e7_w8s = pipeline_b3_v4174_g0_q;
wire [31:0] pipeline_b3_v4174_g0_read_e7_w32s = pipeline_b3_v4174_g0_q;
wire [23:0] direct_out_b29000003_c7_s100_use_e7_exclude_c7_s100 = (pipeline_b3_v4174_g0_read_e7_w32s >> 8);
wire [7:0] direct_out_b29000003_c7_s101_use_e7_exclude_c7_s101 = direct_out_b29000003_c7_s100_use_e7_exclude_c7_s100[7:0];
wire [15:0] direct_out_b29000003_c7_s102_use_e7_exclude_c7_s102 = (pipeline_b3_v4174_g0_read_e7_w32s >> 16);
wire [7:0] direct_out_b29000003_c7_s103_use_e7_exclude_c7_s103 = direct_out_b29000003_c7_s102_use_e7_exclude_c7_s102[7:0];
wire [7:0] direct_out_b29000003_c7_s104_use_e7_exclude_c7_s104 = (pipeline_b3_v4174_g0_read_e7_w32s >> 24);
wire [31:0] pipeline_b3_v4175_g0_read_e7_w32s = pipeline_b3_v4175_g0_q;
wire [23:0] direct_out_b29000003_c7_s105_use_e7_exclude_c7_s105 = (pipeline_b3_v4175_g0_read_e7_w32s >> 8);
wire [7:0] direct_out_b29000003_c7_s106_use_e7_exclude_c7_s106 = direct_out_b29000003_c7_s105_use_e7_exclude_c7_s105[7:0];
wire [15:0] direct_out_b29000003_c7_s107_use_e7_exclude_c7_s107 = (pipeline_b3_v4175_g0_read_e7_w32s >> 16);
wire [7:0] direct_out_b29000003_c7_s108_use_e7_exclude_c7_s108 = direct_out_b29000003_c7_s107_use_e7_exclude_c7_s107[7:0];
wire [7:0] direct_out_b29000003_c7_s109_use_e7_exclude_c7_s109 = (pipeline_b3_v4175_g0_read_e7_w32s >> 24);
wire [7:0] pipeline_b3_v4176_g0_read_e7_w8s = pipeline_b3_v4176_g0_q;
wire [31:0] pipeline_b3_v4176_g0_read_e7_w32s = pipeline_b3_v4176_g0_q;
wire [23:0] direct_out_b29000003_c7_s111_use_e7_exclude_c7_s111 = (pipeline_b3_v4176_g0_read_e7_w32s >> 8);
wire [7:0] direct_out_b29000003_c7_s112_use_e7_exclude_c7_s112 = direct_out_b29000003_c7_s111_use_e7_exclude_c7_s111[7:0];
wire [15:0] direct_out_b29000003_c7_s113_use_e7_exclude_c7_s113 = (pipeline_b3_v4176_g0_read_e7_w32s >> 16);
wire [7:0] direct_out_b29000003_c7_s114_use_e7_exclude_c7_s114 = direct_out_b29000003_c7_s113_use_e7_exclude_c7_s113[7:0];
wire [7:0] direct_out_b29000003_c7_s115_use_e7_exclude_c7_s115 = (pipeline_b3_v4176_g0_read_e7_w32s >> 24);
wire [7:0] pipeline_b3_v4177_g0_read_e7_w8s = pipeline_b3_v4177_g0_q;
wire [31:0] pipeline_b3_v4177_g0_read_e7_w32s = pipeline_b3_v4177_g0_q;
wire [23:0] direct_out_b29000003_c7_s117_use_e7_exclude_c7_s117 = (pipeline_b3_v4177_g0_read_e7_w32s >> 8);
wire [7:0] direct_out_b29000003_c7_s118_use_e7_exclude_c7_s118 = direct_out_b29000003_c7_s117_use_e7_exclude_c7_s117[7:0];
wire [15:0] direct_out_b29000003_c7_s119_use_e7_exclude_c7_s119 = (pipeline_b3_v4177_g0_read_e7_w32s >> 16);
wire [7:0] direct_out_b29000003_c7_s120_use_e7_exclude_c7_s120 = direct_out_b29000003_c7_s119_use_e7_exclude_c7_s119[7:0];
wire [7:0] direct_out_b29000003_c7_s121_use_e7_exclude_c7_s121 = (pipeline_b3_v4177_g0_read_e7_w32s >> 24);
wire [7:0] pipeline_b3_v4178_g0_read_e7_w8u = pipeline_b3_v4178_g0_q;
wire [31:0] pipeline_b3_v4178_g0_read_e7_w32u = pipeline_b3_v4178_g0_q;
wire [23:0] direct_out_b29000003_c7_s123_use_e7_exclude_c7_s123 = (pipeline_b3_v4178_g0_read_e7_w32u >> 8);
wire [7:0] direct_out_b29000003_c7_s124_use_e7_exclude_c7_s124 = direct_out_b29000003_c7_s123_use_e7_exclude_c7_s123[7:0];
wire [15:0] direct_out_b29000003_c7_s125_use_e7_exclude_c7_s125 = (pipeline_b3_v4178_g0_read_e7_w32u >> 16);
wire [7:0] direct_out_b29000003_c7_s126_use_e7_exclude_c7_s126 = direct_out_b29000003_c7_s125_use_e7_exclude_c7_s125[7:0];
wire [7:0] direct_out_b29000003_c7_s127_use_e7_exclude_c7_s127 = (pipeline_b3_v4178_g0_read_e7_w32u >> 24);
wire [31:0] pipeline_b3_v4401_g0_read_e7_w32s = pipeline_b3_v4401_g0_q;
wire [31:0] pipeline_b3_v4099_g0_read_e7_w32s = (blk29000003_c7_token_first ? 32'd0 : pipeline_b3_v4099_g0_q);
wire [31:0] pipeline_b3_v4171_g0_read_e7_w32s = pipeline_b3_v4171_g0_q;
wire [31:0] pipeline_b3_v4100_g0_read_e7_w32s = (blk29000003_c7_token_first ? 32'd0 : pipeline_b3_v4100_g0_q);
wire [31:0] pipeline_b3_v4172_g0_read_e7_w32s = pipeline_b3_v4172_g0_q;
wire [31:0] pipeline_b3_v4101_g0_read_e7_w32s = (blk29000003_c7_token_first ? 32'd0 : pipeline_b3_v4101_g0_q);
wire [31:0] pipeline_b3_v4173_g0_read_e7_w32s = pipeline_b3_v4173_g0_q;
wire [31:0] pipeline_b3_v4102_g0_read_e7_w32s = (blk29000003_c7_token_first ? 32'd0 : pipeline_b3_v4102_g0_q);
wire [31:0] pipeline_b3_v4103_g0_read_e7_w32s = (blk29000003_c7_token_first ? 32'd0 : pipeline_b3_v4103_g0_q);
wire [31:0] pipeline_b3_v4104_g0_read_e7_w32s = (blk29000003_c7_token_first ? 32'd0 : pipeline_b3_v4104_g0_q);
wire [31:0] pipeline_b3_v4105_g0_read_e7_w32s = (blk29000003_c7_token_first ? 32'd0 : pipeline_b3_v4105_g0_q);
wire [31:0] pipeline_b3_v4106_g0_read_e7_w32s = (blk29000003_c7_token_first ? 32'd0 : pipeline_b3_v4106_g0_q);
wire pipeline_b3_v4179_g0_read_e7_w1u = pipeline_b3_v4179_g0_q;
wire pipeline_b3_v4109_g0_read_e7_w1u = (blk29000003_c7_token_first ? 1'd0 : pipeline_b3_v4109_g0_q);
wire [31:0] pipeline_b3_v4110_g0_read_e7_w32s = (blk29000003_c7_token_first ? 32'd0 : pipeline_b3_v4110_g0_q);
wire [2:0] blk29000003_valid_next_use_e5 = ((!(|blk29000003_phase_q)) ? (((blk29000003_valid_q & (3'd7 ^ ({{2{1'b0}}, blk29000003_r0_c13_selected} << 2))) << 1) | {{2{1'b0}}, blk29000003_r0_candidate}) : (blk29000003_valid_q & (3'd7 ^ ({{2{1'b0}}, blk29000003_r0_c13_selected} << 2))));
wire [2:0] blk29000003_phase_next_use_e5 = ((((blk29000003_r0_c13_selected & blk29000003_c13_token_last) | (!blk29000003_r0_live)) & (!(|blk29000003_valid_next_use_e5))) ? 3'd0 : (($unsigned(blk29000003_phase_q) == $unsigned(3'd5)) ? 3'd0 : (blk29000003_phase_q + 3'd1)));
wire [31:0] pipeline_b3_v4099_g0_read_e5_w32s = (blk29000003_c5_token_first ? 32'd0 : pipeline_b3_v4099_g0_q);
wire [31:0] pipeline_b3_v4100_g0_read_e5_w32s = (blk29000003_c5_token_first ? 32'd0 : pipeline_b3_v4100_g0_q);
wire [31:0] pipeline_b3_v4101_g0_read_e5_w32s = (blk29000003_c5_token_first ? 32'd0 : pipeline_b3_v4101_g0_q);
wire [31:0] pipeline_b3_v4102_g0_read_e5_w32s = (blk29000003_c5_token_first ? 32'd0 : pipeline_b3_v4102_g0_q);
wire [31:0] pipeline_b3_v4103_g0_read_e5_w32s = (blk29000003_c5_token_first ? 32'd0 : pipeline_b3_v4103_g0_q);
wire [31:0] pipeline_b3_v4104_g0_read_e5_w32s = (blk29000003_c5_token_first ? 32'd0 : pipeline_b3_v4104_g0_q);
wire [31:0] pipeline_b3_v4105_g0_read_e5_w32s = (blk29000003_c5_token_first ? 32'd0 : pipeline_b3_v4105_g0_q);
wire [31:0] pipeline_b3_v4106_g0_read_e5_w32s = (blk29000003_c5_token_first ? 32'd0 : pipeline_b3_v4106_g0_q);
wire [31:0] pipeline_b3_v4110_g0_read_e5_w32s = (blk29000003_c5_token_first ? 32'd0 : pipeline_b3_v4110_g0_q);
wire pipeline_b3_v4187_g0_read_e7_w1u = pipeline_b3_v4187_g0_q;
wire stream_capture_b3_c1_p0_take_r0;
wire stream_capture_b3_c1_p0_present = (blk29000003_r0_c1_selected & stream_capture_b3_c1_p0_take_r0);
wire stream_capture_b3_c1_p0_write = (blk29000003_r0_c1_selected | stream_capture_b3_c1_p0_take_r0);
wire input_capture_p0_next_owner = ((blk29000003_r0_c0_selected & direct_out_b29000003_c0_s10_use_e0_exclude_c0_s10) ? 1'd0 : input_capture_p0_owner_q);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b3_c1_p1_take_r0;
wire stream_capture_b3_c1_p1_present = (blk29000003_r0_c1_selected & stream_capture_b3_c1_p1_take_r0);
wire input_capture_p1_next_owner = ((blk29000003_r0_c0_selected & direct_out_b29000003_c0_s1_use_e0_exclude_c0_s1) ? 1'd0 : input_capture_p1_owner_q);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b3_c2_p2_take_r0;
wire stream_capture_b3_c2_p2_present = (blk29000003_r0_c2_selected & stream_capture_b3_c2_p2_take_r0);
wire stream_capture_b3_c2_p2_write = (blk29000003_r0_c2_selected | stream_capture_b3_c2_p2_take_r0);
wire stream_capture_b3_c5_p2_take_r0;
wire stream_capture_b3_c5_p2_present = (blk29000003_r0_c5_selected & stream_capture_b3_c5_p2_take_r0);
wire input_capture_p2_next_owner = ((blk29000003_r0_c4_selected & blk29000003_stream_request_i363_r0) ? 1'd1 : ((blk29000003_r0_c1_selected & direct_out_b29000003_c1_s2_use_e1_exclude_c1_s2) ? 1'd0 : input_capture_p2_owner_q));
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire stream_capture_b3_c3_p3_offer_credit = (blk29000003_r0_c3_selected & stream_pin_endpoint3_offer_credit);
wire stream_capture_b3_c5_p3_offer_credit = (blk29000003_r0_c5_selected & stream_pin_endpoint3_offer_credit);
wire [31:0] stream_payload_b3_c5_p3_r0_f0;
wire [31:0] stream_enqueue_p3_field0 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? stream_payload_b3_c5_p3_r0_f0 : 32'd4294967295);
wire [31:0] stream_enqueue_p3_field1 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? pipeline_b3_v4099_g0_read_e5_w32s : 32'd0);
wire [31:0] stream_enqueue_p3_field2 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? pipeline_b3_v4100_g0_read_e5_w32s : 32'd0);
wire [31:0] stream_enqueue_p3_field3 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? pipeline_b3_v4101_g0_read_e5_w32s : 32'd0);
wire [31:0] stream_enqueue_p3_field4 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? pipeline_b3_v4102_g0_read_e5_w32s : 32'd0);
wire [31:0] stream_enqueue_p3_field5 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? pipeline_b3_v4103_g0_read_e5_w32s : 32'd0);
wire [31:0] stream_enqueue_p3_field6 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? pipeline_b3_v4104_g0_read_e5_w32s : 32'd0);
wire [31:0] stream_enqueue_p3_field7 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? pipeline_b3_v4105_g0_read_e5_w32s : 32'd0);
wire [31:0] stream_enqueue_p3_field8 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? pipeline_b3_v4106_g0_read_e5_w32s : 32'd0);
wire [31:0] stream_enqueue_p3_field9 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? pipeline_b3_v4110_g0_read_e5_w32s : 32'd0);
wire [31:0] stream_enqueue_p3_field10 = ((blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6) ? direct_out_b29000003_c5_s9_use_e5_exclude_c5_s9 : 32'd0);
wire endpoint3_enqueue = ((blk29000003_r0_c3_selected & direct_out_b29000003_c3_s8_use_e3_exclude_c3_s8) | (blk29000003_r0_c5_selected & direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6));
wire stream_capture_b3_c7_p4_offer_credit = (blk29000003_r0_c2_selected & stream_pin_endpoint4_offer_credit);
wire stream_capture_b3_c7_p4_credit_return_r0 = (blk29000003_r0_c7_selected & pipeline_b3_v4187_g0_read_e7_w1u);
wire stream_offer_b3_c7_p4 = (blk29000003_r0_c7_selected & blk29000003_stream_request_i450_r0);
wire endpoint4_reserved_next = ((stream_reserved_b3_p4 + (blk29000003_r0_c2_selected & direct_out_b29000003_c2_s6_use_e2_exclude_c2_s6)) - stream_capture_b3_c7_p4_credit_return_r0);
wire endpoint4_reserved = stream_reserved_b3_p4;
wire endpoint4_release = (stream_capture_b3_c7_p4_credit_return_r0 & (!blk29000003_stream_request_i450_r0));
wire capture_b3_c0_s1_enable_source_issue = blk29000003_commit[0];
wire capture_b3_c0_s2_enable_source_issue = blk29000003_commit[0];
wire capture_b3_c0_s3_enable_source_issue = blk29000003_commit[0];
wire capture_b3_c0_s3_enable_source_r0_next = capture_b3_c0_s3_enable_source_r0_next_q;
wire capture_b3_c0_s3_row_read_e3_age3_r0 = capture_b3_c0_s3_enable_source_r0_age2_q;
wire capture_b3_c0_s3_row_read_e5_age5_r0 = capture_b3_c0_s3_enable_source_r0_age4_q;
wire capture_b3_c0_s3_row_read_e7_age7_r0 = capture_b3_c0_s3_enable_source_r0_age6_q;
wire capture_b3_c0_s3_enable_source_allocated = (capture_b3_c0_s3_enable_source_issue ? capture_b3_c0_s3_enable_source_r0_next : 1'd0);
wire capture_b3_c0_s6_enable_source_issue = blk29000003_commit[0];
wire capture_b3_c0_s8_enable_source_issue = blk29000003_commit[0];
wire capture_b3_c0_s10_enable_source_issue = blk29000003_commit[0];
wire capture_b3_c1_s2_enable_source_issue = blk29000003_commit[1];
wire capture_b3_c1_s4_enable_source_issue = blk29000003_commit[1];
wire capture_b3_c1_s5_enable_source_issue = blk29000003_commit[1];
wire capture_b3_c2_s4_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s5_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s8_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s56_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s58_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s58_enable_source_r0_next = capture_b3_c2_s58_enable_source_r0_next_q;
wire capture_b3_c2_s58_row_read_e3_age1_r0 = capture_b3_c2_s58_enable_source_r0_age0_q;
wire capture_b3_c2_s58_row_read_e9_age7_r0 = capture_b3_c2_s58_enable_source_r0_age6_q;
wire capture_b3_c2_s58_row_read_e11_age9_r0 = capture_b3_c2_s58_enable_source_r0_age8_q;
wire capture_b3_c2_s58_enable_source_allocated = (capture_b3_c2_s58_enable_source_issue ? capture_b3_c2_s58_enable_source_r0_next : 1'd0);
wire capture_b3_c2_s60_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s61_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s10_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s10_enable_source_physical0_valid = capture_b3_c2_s10_enable_source_physical0_valid_q;
wire capture_b3_c2_s13_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s13_enable_source_physical0_valid = capture_b3_c2_s13_enable_source_physical0_valid_q;
wire capture_b3_c2_s15_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s15_enable_source_physical0_valid = capture_b3_c2_s15_enable_source_physical0_valid_q;
wire capture_b3_c2_s17_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s17_enable_source_physical0_valid = capture_b3_c2_s17_enable_source_physical0_valid_q;
wire capture_b3_c2_s19_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s19_enable_source_physical0_valid = capture_b3_c2_s19_enable_source_physical0_valid_q;
wire capture_b3_c2_s21_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s21_enable_source_physical0_valid = capture_b3_c2_s21_enable_source_physical0_valid_q;
wire capture_b3_c2_s23_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s23_enable_source_physical0_valid = capture_b3_c2_s23_enable_source_physical0_valid_q;
wire capture_b3_c2_s25_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s25_enable_source_physical0_valid = capture_b3_c2_s25_enable_source_physical0_valid_q;
wire capture_b3_c2_s27_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s27_enable_source_physical0_valid = capture_b3_c2_s27_enable_source_physical0_valid_q;
wire capture_b3_c2_s29_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s29_enable_source_physical0_valid = capture_b3_c2_s29_enable_source_physical0_valid_q;
wire capture_b3_c2_s31_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s31_enable_source_physical0_valid = capture_b3_c2_s31_enable_source_physical0_valid_q;
wire capture_b3_c2_s33_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s33_enable_source_physical0_valid = capture_b3_c2_s33_enable_source_physical0_valid_q;
wire capture_b3_c2_s35_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s35_enable_source_physical0_valid = capture_b3_c2_s35_enable_source_physical0_valid_q;
wire capture_b3_c2_s37_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s37_enable_source_physical0_valid = capture_b3_c2_s37_enable_source_physical0_valid_q;
wire capture_b3_c2_s39_enable_source_issue = blk29000003_commit[2];
wire capture_b3_c2_s39_enable_source_physical0_valid = capture_b3_c2_s39_enable_source_physical0_valid_q;
wire capture_b3_c3_s2_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s7_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s11_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s12_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s12_enable_source_r0_next = capture_b3_c3_s12_enable_source_r0_next_q;
wire capture_b3_c3_s12_row_read_e11_age8_r0 = capture_b3_c3_s12_enable_source_r0_age7_q;
wire capture_b3_c3_s12_enable_source_allocated = (capture_b3_c3_s12_enable_source_issue ? capture_b3_c3_s12_enable_source_r0_next : 1'd0);
wire capture_b3_c3_s13_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s14_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s15_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s16_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s18_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s19_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s20_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s21_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s22_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s23_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s24_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s25_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s26_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s27_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s28_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s29_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s29_enable_source_r0_next = capture_b3_c3_s29_enable_source_r0_next_q;
wire capture_b3_c3_s29_row_read_e11_age8_r0 = capture_b3_c3_s29_enable_source_r0_age7_q;
wire capture_b3_c3_s29_enable_source_allocated = (capture_b3_c3_s29_enable_source_issue ? capture_b3_c3_s29_enable_source_r0_next : 1'd0);
wire capture_b3_c3_s30_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s30_enable_source_r0_next = capture_b3_c3_s30_enable_source_r0_next_q;
wire capture_b3_c3_s30_row_read_e11_age8_r0 = capture_b3_c3_s30_enable_source_r0_age7_q;
wire capture_b3_c3_s30_enable_source_allocated = (capture_b3_c3_s30_enable_source_issue ? capture_b3_c3_s30_enable_source_r0_next : 1'd0);
wire capture_b3_c3_s31_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s31_enable_source_r0_next = capture_b3_c3_s31_enable_source_r0_next_q;
wire capture_b3_c3_s31_row_read_e11_age8_r0 = capture_b3_c3_s31_enable_source_r0_age7_q;
wire capture_b3_c3_s31_enable_source_allocated = (capture_b3_c3_s31_enable_source_issue ? capture_b3_c3_s31_enable_source_r0_next : 1'd0);
wire capture_b3_c3_s32_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s32_enable_source_r0_next = capture_b3_c3_s32_enable_source_r0_next_q;
wire capture_b3_c3_s32_row_read_e11_age8_r0 = capture_b3_c3_s32_enable_source_r0_age7_q;
wire capture_b3_c3_s32_enable_source_allocated = (capture_b3_c3_s32_enable_source_issue ? capture_b3_c3_s32_enable_source_r0_next : 1'd0);
wire capture_b3_c3_s33_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s34_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s10_enable_source_issue = blk29000003_commit[3];
wire capture_b3_c3_s10_enable_source_physical0_valid = capture_b3_c3_s10_enable_source_physical0_valid_q;
wire capture_b3_c4_s1_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s1_enable_source_physical0_valid = capture_b3_c4_s1_enable_source_physical0_valid_q;
wire capture_b3_c4_s3_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s3_enable_source_physical0_valid = capture_b3_c4_s3_enable_source_physical0_valid_q;
wire capture_b3_c4_s5_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s5_enable_source_physical0_valid = capture_b3_c4_s5_enable_source_physical0_valid_q;
wire capture_b3_c4_s7_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s7_enable_source_physical0_valid = capture_b3_c4_s7_enable_source_physical0_valid_q;
wire capture_b3_c4_s9_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s9_enable_source_physical0_valid = capture_b3_c4_s9_enable_source_physical0_valid_q;
wire capture_b3_c4_s11_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s11_enable_source_physical0_valid = capture_b3_c4_s11_enable_source_physical0_valid_q;
wire capture_b3_c4_s13_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s13_enable_source_physical0_valid = capture_b3_c4_s13_enable_source_physical0_valid_q;
wire capture_b3_c4_s15_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s15_enable_source_physical0_valid = capture_b3_c4_s15_enable_source_physical0_valid_q;
wire capture_b3_c4_s17_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s17_enable_source_physical0_valid = capture_b3_c4_s17_enable_source_physical0_valid_q;
wire capture_b3_c4_s19_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s19_enable_source_physical0_valid = capture_b3_c4_s19_enable_source_physical0_valid_q;
wire capture_b3_c4_s21_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s21_enable_source_physical0_valid = capture_b3_c4_s21_enable_source_physical0_valid_q;
wire capture_b3_c4_s23_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s23_enable_source_physical0_valid = capture_b3_c4_s23_enable_source_physical0_valid_q;
wire capture_b3_c4_s25_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s25_enable_source_physical0_valid = capture_b3_c4_s25_enable_source_physical0_valid_q;
wire capture_b3_c4_s27_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s27_enable_source_physical0_valid = capture_b3_c4_s27_enable_source_physical0_valid_q;
wire capture_b3_c4_s29_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s29_enable_source_physical0_valid = capture_b3_c4_s29_enable_source_physical0_valid_q;
wire capture_b3_c4_s31_enable_source_issue = blk29000003_commit[4];
wire capture_b3_c4_s31_enable_source_physical0_valid = capture_b3_c4_s31_enable_source_physical0_valid_q;
wire capture_b3_c6_s10_enable_source_issue = blk29000003_commit[6];
wire capture_b3_c7_s98_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s99_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s101_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s103_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s104_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s106_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s108_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s109_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s110_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s112_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s114_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s115_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s116_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s118_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s120_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s121_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s122_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s124_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s126_enable_source_issue = blk29000003_commit[7];
wire capture_b3_c7_s127_enable_source_issue = blk29000003_commit[7];
wire operator0_request = (blk29000000_r0_live & blk29000000_commit[0]);
wire operator0_body_slot0_live = (operator0_request | operator0_body_slot0_live_q);
wire [10:0] operator0_body_slot0_age = (operator0_request ? 11'd0 : operator0_body_slot0_age_q);
wire [10:0] operator0_body_slot0_age_saved = operator0_body_slot0_age_q;
wire operator0_body_p2_0_active = ((operator0_request & (!($unsigned(64'd1439) < $unsigned({{63{1'b0}}, operator0_body_slot0_age})))) | (operator0_body_slot0_live_q & (!($unsigned(64'd1439) < $unsigned({{53{1'b0}}, operator0_body_slot0_age_saved})))));
wire [31:0] blk29000003_write_1_1_4401_data = (stream_capture_b3_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk29000003_write_1_1_4171_data = (stream_capture_b3_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk29000003_write_1_1_4172_data = (stream_capture_b3_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk29000003_write_1_1_4173_data = (stream_capture_b3_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk29000003_write_1_1_4174_data = (stream_capture_b3_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk29000003_write_1_1_4175_data = (stream_capture_b3_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk29000003_write_1_1_4176_data = (stream_capture_b3_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk29000003_write_1_1_4177_data = (stream_capture_b3_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk29000003_write_1_1_4178_data = (stream_capture_b3_c1_p0_take_r0 ? stream_pin_endpoint0_ingress8[31:0] : 32'd0);
wire blk29000003_write_1_1_4179_data = (stream_capture_b3_c1_p0_take_r0 ? stream_pin_endpoint0_ingress9 : 1'd0);
wire [31:0] blk29000003_write_1_2_4369_data = (stream_capture_b3_c2_p2_take_r0 ? stream_pin_endpoint2_ingress0[31:0] : 32'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).

// bank_1 (2048 words × 8 bits)
wire bank_1_p0_en;
wire bank_1_p0_we;
wire [10:0] bank_1_p0_addr;
wire signed [7:0] bank_1_p0_wdata;
wire signed [7:0] bank_1_p0_rdata;
wire bank_1_p1_en;
wire bank_1_p1_we;
wire [10:0] bank_1_p1_addr;
wire signed [7:0] bank_1_p1_wdata;
wire signed [7:0] bank_1_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(8), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(8), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_1 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_1_p0_en),
    .p0_we(bank_1_p0_we),
    .p0_addr(bank_1_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_1_p0_wdata[7:0]),
    .p0_rdata(bank_1_p0_rdata),
    .p1_en(bank_1_p1_en),
    .p1_we(bank_1_p1_we),
    .p1_addr(bank_1_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_1_p1_wdata[7:0]),
    .p1_rdata(bank_1_p1_rdata)
);

// bank_2 (2048 words × 8 bits)
wire bank_2_p0_en;
wire bank_2_p0_we;
wire [10:0] bank_2_p0_addr;
wire signed [7:0] bank_2_p0_wdata;
wire signed [7:0] bank_2_p0_rdata;
wire bank_2_p1_en;
wire bank_2_p1_we;
wire [10:0] bank_2_p1_addr;
wire signed [7:0] bank_2_p1_wdata;
wire signed [7:0] bank_2_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(8), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(8), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_2 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_2_p0_en),
    .p0_we(bank_2_p0_we),
    .p0_addr(bank_2_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_2_p0_wdata[7:0]),
    .p0_rdata(bank_2_p0_rdata),
    .p1_en(bank_2_p1_en),
    .p1_we(bank_2_p1_we),
    .p1_addr(bank_2_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_2_p1_wdata[7:0]),
    .p1_rdata(bank_2_p1_rdata)
);

// bank_3 (2048 words × 8 bits)
wire bank_3_p0_en;
wire bank_3_p0_we;
wire [10:0] bank_3_p0_addr;
wire signed [7:0] bank_3_p0_wdata;
wire signed [7:0] bank_3_p0_rdata;
wire bank_3_p1_en;
wire bank_3_p1_we;
wire [10:0] bank_3_p1_addr;
wire signed [7:0] bank_3_p1_wdata;
wire signed [7:0] bank_3_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(8), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(8), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_3 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_3_p0_en),
    .p0_we(bank_3_p0_we),
    .p0_addr(bank_3_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_3_p0_wdata[7:0]),
    .p0_rdata(bank_3_p0_rdata),
    .p1_en(bank_3_p1_en),
    .p1_we(bank_3_p1_we),
    .p1_addr(bank_3_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_3_p1_wdata[7:0]),
    .p1_rdata(bank_3_p1_rdata)
);

// bank_4 (2048 words × 8 bits)
wire bank_4_p0_en;
wire bank_4_p0_we;
wire [10:0] bank_4_p0_addr;
wire signed [7:0] bank_4_p0_wdata;
wire signed [7:0] bank_4_p0_rdata;
wire bank_4_p1_en;
wire bank_4_p1_we;
wire [10:0] bank_4_p1_addr;
wire signed [7:0] bank_4_p1_wdata;
wire signed [7:0] bank_4_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(8), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(8), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_4 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_4_p0_en),
    .p0_we(bank_4_p0_we),
    .p0_addr(bank_4_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_4_p0_wdata[7:0]),
    .p0_rdata(bank_4_p0_rdata),
    .p1_en(bank_4_p1_en),
    .p1_we(bank_4_p1_we),
    .p1_addr(bank_4_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_4_p1_wdata[7:0]),
    .p1_rdata(bank_4_p1_rdata)
);

// bank_5 (2048 words × 8 bits)
wire bank_5_p0_en;
wire bank_5_p0_we;
wire [10:0] bank_5_p0_addr;
wire signed [7:0] bank_5_p0_wdata;
wire signed [7:0] bank_5_p0_rdata;
wire bank_5_p1_en;
wire bank_5_p1_we;
wire [10:0] bank_5_p1_addr;
wire signed [7:0] bank_5_p1_wdata;
wire signed [7:0] bank_5_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(8), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(8), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_5 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_5_p0_en),
    .p0_we(bank_5_p0_we),
    .p0_addr(bank_5_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_5_p0_wdata[7:0]),
    .p0_rdata(bank_5_p0_rdata),
    .p1_en(bank_5_p1_en),
    .p1_we(bank_5_p1_we),
    .p1_addr(bank_5_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_5_p1_wdata[7:0]),
    .p1_rdata(bank_5_p1_rdata)
);

// bank_6 (2048 words × 8 bits)
wire bank_6_p0_en;
wire bank_6_p0_we;
wire [10:0] bank_6_p0_addr;
wire signed [7:0] bank_6_p0_wdata;
wire signed [7:0] bank_6_p0_rdata;
wire bank_6_p1_en;
wire bank_6_p1_we;
wire [10:0] bank_6_p1_addr;
wire signed [7:0] bank_6_p1_wdata;
wire signed [7:0] bank_6_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(8), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(8), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_6 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_6_p0_en),
    .p0_we(bank_6_p0_we),
    .p0_addr(bank_6_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_6_p0_wdata[7:0]),
    .p0_rdata(bank_6_p0_rdata),
    .p1_en(bank_6_p1_en),
    .p1_we(bank_6_p1_we),
    .p1_addr(bank_6_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_6_p1_wdata[7:0]),
    .p1_rdata(bank_6_p1_rdata)
);

// bank_7 (2048 words × 8 bits)
wire bank_7_p0_en;
wire bank_7_p0_we;
wire [10:0] bank_7_p0_addr;
wire signed [7:0] bank_7_p0_wdata;
wire signed [7:0] bank_7_p0_rdata;
wire bank_7_p1_en;
wire bank_7_p1_we;
wire [10:0] bank_7_p1_addr;
wire signed [7:0] bank_7_p1_wdata;
wire signed [7:0] bank_7_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(8), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(8), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_7 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_7_p0_en),
    .p0_we(bank_7_p0_we),
    .p0_addr(bank_7_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_7_p0_wdata[7:0]),
    .p0_rdata(bank_7_p0_rdata),
    .p1_en(bank_7_p1_en),
    .p1_we(bank_7_p1_we),
    .p1_addr(bank_7_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_7_p1_wdata[7:0]),
    .p1_rdata(bank_7_p1_rdata)
);

// bank_8 (2048 words × 8 bits)
wire bank_8_p0_en;
wire bank_8_p0_we;
wire [10:0] bank_8_p0_addr;
wire signed [7:0] bank_8_p0_wdata;
wire signed [7:0] bank_8_p0_rdata;
wire bank_8_p1_en;
wire bank_8_p1_we;
wire [10:0] bank_8_p1_addr;
wire signed [7:0] bank_8_p1_wdata;
wire signed [7:0] bank_8_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(8), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(8), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_8 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_8_p0_en),
    .p0_we(bank_8_p0_we),
    .p0_addr(bank_8_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_8_p0_wdata[7:0]),
    .p0_rdata(bank_8_p0_rdata),
    .p1_en(bank_8_p1_en),
    .p1_we(bank_8_p1_we),
    .p1_addr(bank_8_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_8_p1_wdata[7:0]),
    .p1_rdata(bank_8_p1_rdata)
);

// Registered-read memory load pipeline
wire [7:0] mem_ld_k1_p0_w8u = bank_1_p0_rdata;
wire [7:0] mem_ld_k2_p0_w8u = bank_2_p0_rdata;
wire [7:0] mem_ld_k3_p0_w8u = bank_3_p0_rdata;
wire [7:0] mem_ld_k4_p0_w8u = bank_4_p0_rdata;
wire [7:0] mem_ld_k5_p0_w8u = bank_5_p0_rdata;
wire [7:0] mem_ld_k6_p0_w8u = bank_6_p0_rdata;
wire [7:0] mem_ld_k7_p0_w8u = bank_7_p0_rdata;
wire [7:0] mem_ld_k8_p0_w8u = bank_8_p0_rdata;
wire [7:0] mem_ld_k1_p1_w8u = bank_1_p1_rdata;
wire [7:0] mem_ld_k2_p1_w8u = bank_2_p1_rdata;
wire [7:0] mem_ld_k3_p1_w8u = bank_3_p1_rdata;
wire [7:0] mem_ld_k4_p1_w8u = bank_4_p1_rdata;
wire [7:0] mem_ld_k6_p1_w8u = bank_6_p1_rdata;
wire [7:0] mem_ld_k7_p1_w8u = bank_7_p1_rdata;
wire [7:0] mem_ld_k8_p1_w8u = bank_8_p1_rdata;

// Producer-qualified local completion-value registers
reg lreg_b29000003_c0_s1_1;
reg lreg_b29000003_c0_s2_2;
reg lreg_b29000003_c0_s3_3 [0:1];
reg lreg_b29000003_c0_s6_6;
reg lreg_b29000003_c0_s8_8;
reg lreg_b29000003_c0_s10_10;
reg lreg_b29000003_c1_s2_2;
reg lreg_b29000003_c1_s4_4;
reg lreg_b29000003_c1_s5_5;
reg [31:0] lreg_b29000003_c2_s4_4;
reg [13:0] lreg_b29000003_c2_s5_5;
reg lreg_b29000003_c2_s8_8;
reg [7:0] lreg_b29000003_c2_s10_10;
reg [7:0] lreg_b29000003_c2_s13_13;
reg [7:0] lreg_b29000003_c2_s15_15;
reg [7:0] lreg_b29000003_c2_s17_17;
reg [7:0] lreg_b29000003_c2_s19_19;
reg [7:0] lreg_b29000003_c2_s21_21;
reg [7:0] lreg_b29000003_c2_s23_23;
reg [7:0] lreg_b29000003_c2_s25_25;
reg [7:0] lreg_b29000003_c2_s27_27;
reg [7:0] lreg_b29000003_c2_s29_29;
reg [7:0] lreg_b29000003_c2_s31_31;
reg [7:0] lreg_b29000003_c2_s33_33;
reg [7:0] lreg_b29000003_c2_s35_35;
reg [7:0] lreg_b29000003_c2_s37_37;
reg [7:0] lreg_b29000003_c2_s39_39;
reg lreg_b29000003_c2_s56_56;
reg lreg_b29000003_c2_s58_58 [0:1];
reg lreg_b29000003_c2_s60_60;
reg lreg_b29000003_c2_s61_61;
reg lreg_b29000003_c3_s2_2;
reg lreg_b29000003_c3_s7_7;
reg [7:0] lreg_b29000003_c3_s10_10;
reg [31:0] lreg_b29000003_c3_s11_11;
reg [31:0] lreg_b29000003_c3_s12_12 [0:1];
reg [31:0] lreg_b29000003_c3_s13_13;
reg [31:0] lreg_b29000003_c3_s14_14;
reg [31:0] lreg_b29000003_c3_s15_15;
reg [31:0] lreg_b29000003_c3_s16_16;
reg [31:0] lreg_b29000003_c3_s18_18;
reg [31:0] lreg_b29000003_c3_s19_19;
reg [31:0] lreg_b29000003_c3_s20_20;
reg [31:0] lreg_b29000003_c3_s21_21;
reg [31:0] lreg_b29000003_c3_s22_22;
reg [31:0] lreg_b29000003_c3_s23_23;
reg [31:0] lreg_b29000003_c3_s24_24;
reg [31:0] lreg_b29000003_c3_s25_25;
reg [31:0] lreg_b29000003_c3_s26_26;
reg [31:0] lreg_b29000003_c3_s27_27;
reg [31:0] lreg_b29000003_c3_s28_28;
reg [31:0] lreg_b29000003_c3_s29_29 [0:1];
reg [31:0] lreg_b29000003_c3_s30_30 [0:1];
reg [31:0] lreg_b29000003_c3_s31_31 [0:1];
reg [31:0] lreg_b29000003_c3_s32_32 [0:1];
reg lreg_b29000003_c3_s33_33;
reg lreg_b29000003_c3_s34_34;
reg [7:0] lreg_b29000003_c4_s1_1;
reg [7:0] lreg_b29000003_c4_s3_3;
reg [7:0] lreg_b29000003_c4_s5_5;
reg [7:0] lreg_b29000003_c4_s7_7;
reg [7:0] lreg_b29000003_c4_s9_9;
reg [7:0] lreg_b29000003_c4_s11_11;
reg [7:0] lreg_b29000003_c4_s13_13;
reg [7:0] lreg_b29000003_c4_s15_15;
reg [7:0] lreg_b29000003_c4_s17_17;
reg [7:0] lreg_b29000003_c4_s19_19;
reg [7:0] lreg_b29000003_c4_s21_21;
reg [7:0] lreg_b29000003_c4_s23_23;
reg [7:0] lreg_b29000003_c4_s25_25;
reg [7:0] lreg_b29000003_c4_s27_27;
reg [7:0] lreg_b29000003_c4_s29_29;
// Packed logical bits, high-to-low:
//   [0]
reg lreg_b29000003_c4_s31_31;
reg lreg_b29000003_c6_s10_10;
reg [7:0] lreg_b29000003_c7_s98_98;
reg [7:0] lreg_b29000003_c7_s99_99;
reg [7:0] lreg_b29000003_c7_s101_101;
reg [7:0] lreg_b29000003_c7_s103_103;
reg [7:0] lreg_b29000003_c7_s104_104;
reg [7:0] lreg_b29000003_c7_s106_106;
reg [7:0] lreg_b29000003_c7_s108_108;
reg [7:0] lreg_b29000003_c7_s109_109;
reg [7:0] lreg_b29000003_c7_s110_110;
reg [7:0] lreg_b29000003_c7_s112_112;
reg [7:0] lreg_b29000003_c7_s114_114;
reg [7:0] lreg_b29000003_c7_s115_115;
reg [7:0] lreg_b29000003_c7_s116_116;
reg [7:0] lreg_b29000003_c7_s118_118;
reg [7:0] lreg_b29000003_c7_s120_120;
reg [7:0] lreg_b29000003_c7_s121_121;
reg [7:0] lreg_b29000003_c7_s122_122;
reg [7:0] lreg_b29000003_c7_s124_124;
reg [7:0] lreg_b29000003_c7_s126_126;
reg [7:0] lreg_b29000003_c7_s127_127;

wire rr_f46_i0_done;
wire rr_f46_i0_ret;
wire rr_f46_i0_bank_1_p0_en;
wire rr_f46_i0_bank_1_p0_we;
wire rr_f46_i0_bank_1_p0_be;
wire [10:0] rr_f46_i0_bank_1_p0_addr;
wire [7:0] rr_f46_i0_bank_1_p0_wdata;
wire rr_f46_i0_bank_2_p0_en;
wire rr_f46_i0_bank_2_p0_we;
wire rr_f46_i0_bank_2_p0_be;
wire [10:0] rr_f46_i0_bank_2_p0_addr;
wire [7:0] rr_f46_i0_bank_2_p0_wdata;
wire rr_f46_i0_bank_3_p0_en;
wire rr_f46_i0_bank_3_p0_we;
wire rr_f46_i0_bank_3_p0_be;
wire [10:0] rr_f46_i0_bank_3_p0_addr;
wire [7:0] rr_f46_i0_bank_3_p0_wdata;
wire rr_f46_i0_bank_4_p0_en;
wire rr_f46_i0_bank_4_p0_we;
wire rr_f46_i0_bank_4_p0_be;
wire [10:0] rr_f46_i0_bank_4_p0_addr;
wire [7:0] rr_f46_i0_bank_4_p0_wdata;
wire rr_f46_i0_bank_5_p0_en;
wire rr_f46_i0_bank_5_p0_we;
wire rr_f46_i0_bank_5_p0_be;
wire [10:0] rr_f46_i0_bank_5_p0_addr;
wire [7:0] rr_f46_i0_bank_5_p0_wdata;
wire rr_f46_i0_bank_6_p0_en;
wire rr_f46_i0_bank_6_p0_we;
wire rr_f46_i0_bank_6_p0_be;
wire [10:0] rr_f46_i0_bank_6_p0_addr;
wire [7:0] rr_f46_i0_bank_6_p0_wdata;
wire rr_f46_i0_bank_7_p0_en;
wire rr_f46_i0_bank_7_p0_we;
wire rr_f46_i0_bank_7_p0_be;
wire [10:0] rr_f46_i0_bank_7_p0_addr;
wire [7:0] rr_f46_i0_bank_7_p0_wdata;
wire rr_f46_i0_bank_8_p0_en;
wire rr_f46_i0_bank_8_p0_we;
wire rr_f46_i0_bank_8_p0_be;
wire [10:0] rr_f46_i0_bank_8_p0_addr;
wire [7:0] rr_f46_i0_bank_8_p0_wdata;
wire rr_f46_i0_event_memory_0;
`ifdef SIDERIX_OBSERVE
assign u_rr_f46_i0.siderix_observe = siderix_observe;
assign u_rr_f46_i0.siderix_clock = siderix_clock;
assign u_rr_f46_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f46_i0.siderix_process = siderix_process;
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
assign stream_pin_endpoint0_field8 = stream_pin_endpoint0_ingress8;
assign stream_pin_endpoint0_field9 = stream_pin_endpoint0_ingress9;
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
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = 1'd0;
assign stream_pin_endpoint3_quota = 1'd0;
assign stream_pin_endpoint3_enqueue = endpoint3_enqueue;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_reserved_next = 1'd0;
assign stream_pin_endpoint3_quota_next = 1'd0;
assign stream_pin_endpoint3_field0 = stream_enqueue_p3_field0;
assign stream_pin_endpoint3_field1 = stream_enqueue_p3_field1;
assign stream_pin_endpoint3_field2 = stream_enqueue_p3_field2;
assign stream_pin_endpoint3_field3 = stream_enqueue_p3_field3;
assign stream_pin_endpoint3_field4 = stream_enqueue_p3_field4;
assign stream_pin_endpoint3_field5 = stream_enqueue_p3_field5;
assign stream_pin_endpoint3_field6 = stream_enqueue_p3_field6;
assign stream_pin_endpoint3_field7 = stream_enqueue_p3_field7;
assign stream_pin_endpoint3_field8 = stream_enqueue_p3_field8;
assign stream_pin_endpoint3_field9 = stream_enqueue_p3_field9;
assign stream_pin_endpoint3_field10 = stream_enqueue_p3_field10;
assign stream_pin_endpoint4_consume = 1'd0;
assign stream_pin_endpoint4_ready = 1'd0;
assign stream_pin_endpoint4_reserved = endpoint4_reserved;
assign stream_pin_endpoint4_quota = 1'd0;
assign stream_pin_endpoint4_enqueue = stream_offer_b3_c7_p4;
assign stream_pin_endpoint4_release = endpoint4_release;
assign stream_pin_endpoint4_publication = 1'd1;
assign stream_pin_endpoint4_reserved_next = endpoint4_reserved_next;
assign stream_pin_endpoint4_quota_next = 1'd0;
assign stream_pin_endpoint4_field0 = direct_out_b29000003_c7_s14_use_e7_exclude_c7_s14;
assign stream_pin_endpoint4_field1 = direct_out_b29000003_c7_s24_use_e7_exclude_c7_s24;
assign stream_pin_endpoint4_field2 = direct_out_b29000003_c7_s34_use_e7_exclude_c7_s34;
assign stream_pin_endpoint4_field3 = direct_out_b29000003_c7_s44_use_e7_exclude_c7_s44;
assign stream_pin_endpoint4_field4 = direct_out_b29000003_c7_s54_use_e7_exclude_c7_s54;
assign stream_pin_endpoint4_field5 = direct_out_b29000003_c7_s64_use_e7_exclude_c7_s64;
assign stream_pin_endpoint4_field6 = direct_out_b29000003_c7_s74_use_e7_exclude_c7_s74;
assign stream_pin_endpoint4_field7 = direct_out_b29000003_c7_s84_use_e7_exclude_c7_s84;
assign stream_pin_endpoint4_field8 = direct_out_b29000003_c7_s94_use_e7_exclude_c7_s94;
assign stream_pin_endpoint4_field9 = direct_out_b29000003_c7_s95_use_e7_exclude_c7_s95;
siderix_kernel__tx_packet_slot_f46_region_1_op1 u_rr_f46_i0 (
    .clk(clk),
    .rst_n(rst_n),
    .start(operator0_request),
    .done(rr_f46_i0_done),
    .ret(rr_f46_i0_ret),
    .event_memory_0(rr_f46_i0_event_memory_0),
    .bank_1_p0_en(rr_f46_i0_bank_1_p0_en),
    .bank_1_p0_we(rr_f46_i0_bank_1_p0_we),
    .bank_1_p0_addr(rr_f46_i0_bank_1_p0_addr),
    .bank_1_p0_wdata(rr_f46_i0_bank_1_p0_wdata),
    .bank_1_p0_be(rr_f46_i0_bank_1_p0_be),
    .bank_1_p0_rdata(bank_1_p0_rdata),
    .bank_2_p0_en(rr_f46_i0_bank_2_p0_en),
    .bank_2_p0_we(rr_f46_i0_bank_2_p0_we),
    .bank_2_p0_addr(rr_f46_i0_bank_2_p0_addr),
    .bank_2_p0_wdata(rr_f46_i0_bank_2_p0_wdata),
    .bank_2_p0_be(rr_f46_i0_bank_2_p0_be),
    .bank_2_p0_rdata(bank_2_p0_rdata),
    .bank_3_p0_en(rr_f46_i0_bank_3_p0_en),
    .bank_3_p0_we(rr_f46_i0_bank_3_p0_we),
    .bank_3_p0_addr(rr_f46_i0_bank_3_p0_addr),
    .bank_3_p0_wdata(rr_f46_i0_bank_3_p0_wdata),
    .bank_3_p0_be(rr_f46_i0_bank_3_p0_be),
    .bank_3_p0_rdata(bank_3_p0_rdata),
    .bank_4_p0_en(rr_f46_i0_bank_4_p0_en),
    .bank_4_p0_we(rr_f46_i0_bank_4_p0_we),
    .bank_4_p0_addr(rr_f46_i0_bank_4_p0_addr),
    .bank_4_p0_wdata(rr_f46_i0_bank_4_p0_wdata),
    .bank_4_p0_be(rr_f46_i0_bank_4_p0_be),
    .bank_4_p0_rdata(bank_4_p0_rdata),
    .bank_5_p0_en(rr_f46_i0_bank_5_p0_en),
    .bank_5_p0_we(rr_f46_i0_bank_5_p0_we),
    .bank_5_p0_addr(rr_f46_i0_bank_5_p0_addr),
    .bank_5_p0_wdata(rr_f46_i0_bank_5_p0_wdata),
    .bank_5_p0_be(rr_f46_i0_bank_5_p0_be),
    .bank_5_p0_rdata(bank_5_p0_rdata),
    .bank_6_p0_en(rr_f46_i0_bank_6_p0_en),
    .bank_6_p0_we(rr_f46_i0_bank_6_p0_we),
    .bank_6_p0_addr(rr_f46_i0_bank_6_p0_addr),
    .bank_6_p0_wdata(rr_f46_i0_bank_6_p0_wdata),
    .bank_6_p0_be(rr_f46_i0_bank_6_p0_be),
    .bank_6_p0_rdata(bank_6_p0_rdata),
    .bank_7_p0_en(rr_f46_i0_bank_7_p0_en),
    .bank_7_p0_we(rr_f46_i0_bank_7_p0_we),
    .bank_7_p0_addr(rr_f46_i0_bank_7_p0_addr),
    .bank_7_p0_wdata(rr_f46_i0_bank_7_p0_wdata),
    .bank_7_p0_be(rr_f46_i0_bank_7_p0_be),
    .bank_7_p0_rdata(bank_7_p0_rdata),
    .bank_8_p0_en(rr_f46_i0_bank_8_p0_en),
    .bank_8_p0_we(rr_f46_i0_bank_8_p0_we),
    .bank_8_p0_addr(rr_f46_i0_bank_8_p0_addr),
    .bank_8_p0_wdata(rr_f46_i0_bank_8_p0_wdata),
    .bank_8_p0_be(rr_f46_i0_bank_8_p0_be),
    .bank_8_p0_rdata(bank_8_p0_rdata)
);
assign pipeline_b3_v4108_g0_read_e0_w8s = (blk29000003_admission_first ? 8'd0 : pipeline_b3_v4108_g0_q);
assign direct_out_b29000003_c1_s0_use_e1_exclude_c1_s0 = (lreg_b29000003_c0_s1_1 ? stream_capture_b3_c1_p1_present : 1'd0);
assign direct_out_b29000003_c1_s2_use_e1_exclude_c1_s2 = (direct_out_b29000003_c1_s1_use_e1_exclude_c1_s1 & lreg_b29000003_c0_s1_1);
assign blk29000003_stream_request_i363_r0 = lreg_b29000003_c0_s8_8;
assign direct_out_b29000003_c3_s1_use_e3_exclude_c3_s1 = (lreg_b29000003_c0_s3_3[capture_b3_c0_s3_row_read_e3_age3_r0] ? stream_capture_b3_c3_p3_offer_credit : 1'd0);
assign direct_out_b29000003_c3_s8_use_e3_exclude_c3_s8 = (lreg_b29000003_c0_s3_3[capture_b3_c0_s3_row_read_e3_age3_r0] & direct_out_b29000003_c3_s1_use_e3_exclude_c3_s1);
assign direct_out_b29000003_c5_s1_use_e5_exclude_c5_s1 = (lreg_b29000003_c0_s2_2 ? stream_capture_b3_c5_p3_offer_credit : 1'd0);
assign direct_out_b29000003_c5_s6_use_e5_exclude_c5_s6 = (lreg_b29000003_c0_s2_2 & direct_out_b29000003_c5_s1_use_e5_exclude_c5_s1);
assign blk29000003_stream_request_i450_r0 = lreg_b29000003_c2_s8_8;
assign blk29000003_r0_candidate = ((blk29000003_r0_live & blk29000003_r0_pending_q) & (!(|blk29000003_phase_q)));
assign direct_out_b29000003_c1_s3_use_e1_exclude_c1_s3 = (lreg_b29000003_c0_s10_10 ? stream_capture_b3_c1_p0_present : 1'd0);
assign direct_out_b29000003_c2_s6_use_e2_exclude_c2_s6 = (lreg_b29000003_c0_s6_6 ? stream_capture_b3_c7_p4_offer_credit : 1'd0);
wire direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b29000003_c2_s6_use_e2_exclude_c2_s6 & lreg_b29000003_c0_s6_6);
wire [7:0] direct_out_b29000003_c2_s10_use_e3_exclude_c2_s10 = (lreg_b29000003_c2_s8_8 ? mem_ld_k1_p0_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s13_use_e3_exclude_c2_s13 = (lreg_b29000003_c2_s8_8 ? mem_ld_k2_p0_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s15_use_e3_exclude_c2_s15 = (lreg_b29000003_c2_s8_8 ? mem_ld_k3_p0_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s17_use_e3_exclude_c2_s17 = (lreg_b29000003_c2_s8_8 ? mem_ld_k4_p0_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s19_use_e3_exclude_c2_s19 = (lreg_b29000003_c2_s8_8 ? mem_ld_k5_p0_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s21_use_e3_exclude_c2_s21 = (lreg_b29000003_c2_s8_8 ? mem_ld_k6_p0_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s23_use_e3_exclude_c2_s23 = (lreg_b29000003_c2_s8_8 ? mem_ld_k7_p0_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s25_use_e3_exclude_c2_s25 = (lreg_b29000003_c2_s8_8 ? mem_ld_k8_p0_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s27_use_e3_exclude_c2_s27 = (lreg_b29000003_c2_s8_8 ? mem_ld_k1_p1_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s29_use_e3_exclude_c2_s29 = (lreg_b29000003_c2_s8_8 ? mem_ld_k2_p1_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s31_use_e3_exclude_c2_s31 = (lreg_b29000003_c2_s8_8 ? mem_ld_k3_p1_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s33_use_e3_exclude_c2_s33 = (lreg_b29000003_c2_s8_8 ? mem_ld_k4_p1_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s35_use_e3_exclude_c2_s35 = (lreg_b29000003_c2_s8_8 ? mem_ld_k6_p1_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s37_use_e3_exclude_c2_s37 = (lreg_b29000003_c2_s8_8 ? mem_ld_k7_p1_w8u : 8'd0);
wire [7:0] direct_out_b29000003_c2_s39_use_e3_exclude_c2_s39 = (lreg_b29000003_c2_s8_8 ? mem_ld_k8_p1_w8u : 8'd0);
assign direct_out_b29000003_c2_s40_use_e2_exclude_c2_s40 = (lreg_b29000003_c1_s2_2 ? stream_capture_b3_c2_p2_present : 1'd0);
assign direct_out_b29000003_c2_s56_use_e2_exclude_c2_s56 = (lreg_b29000003_c0_s10_10 & lreg_b29000003_c1_s4_4);
assign direct_out_b29000003_c3_s5_use_e3_exclude_c3_s5 = (lreg_b29000003_c0_s3_3[capture_b3_c0_s3_row_read_e3_age3_r0] ? direct_out_b29000003_c3_s3_use_e3_exclude_c3_s3 : direct_out_b29000003_c3_s4_use_e3_exclude_c3_s4);
wire [13:0] direct_out_b29000003_c3_s9_use_e3_exclude_c3_s9 = (lreg_b29000003_c2_s5_5 + 14'd20);
wire [7:0] direct_out_b29000003_c3_s10_use_e4_exclude_c3_s10 = (lreg_b29000003_c2_s8_8 ? mem_ld_k5_p0_w8u : 8'd0);
wire [31:0] direct_out_b29000003_c3_s12_use_e3_exclude_c3_s12 = (lreg_b29000003_c2_s4_4 + 32'd12);
wire [31:0] direct_out_b29000003_c3_s13_use_e3_exclude_c3_s13 = (lreg_b29000003_c2_s4_4 + 32'd16);
wire [31:0] direct_out_b29000003_c3_s14_use_e3_exclude_c3_s14 = (lreg_b29000003_c2_s4_4 + 32'd17);
wire [31:0] direct_out_b29000003_c3_s15_use_e3_exclude_c3_s15 = (lreg_b29000003_c2_s4_4 + 32'd18);
wire [31:0] direct_out_b29000003_c3_s16_use_e3_exclude_c3_s16 = (lreg_b29000003_c2_s4_4 + 32'd19);
wire [31:0] direct_out_b29000003_c3_s17_use_e3_exclude_c3_s17 = (lreg_b29000003_c2_s4_4 + 32'd20);
wire [31:0] direct_out_b29000003_c3_s18_use_e3_exclude_c3_s18 = (lreg_b29000003_c2_s4_4 + 32'd21);
wire [31:0] direct_out_b29000003_c3_s19_use_e3_exclude_c3_s19 = (lreg_b29000003_c2_s4_4 + 32'd22);
wire [31:0] direct_out_b29000003_c3_s20_use_e3_exclude_c3_s20 = (lreg_b29000003_c2_s4_4 + 32'd23);
wire [31:0] direct_out_b29000003_c3_s21_use_e3_exclude_c3_s21 = (lreg_b29000003_c2_s4_4 + 32'd24);
wire [31:0] direct_out_b29000003_c3_s22_use_e3_exclude_c3_s22 = (lreg_b29000003_c2_s4_4 + 32'd25);
wire [31:0] direct_out_b29000003_c3_s23_use_e3_exclude_c3_s23 = (lreg_b29000003_c2_s4_4 + 32'd26);
wire [31:0] direct_out_b29000003_c3_s24_use_e3_exclude_c3_s24 = (lreg_b29000003_c2_s4_4 + 32'd27);
wire [31:0] direct_out_b29000003_c3_s25_use_e3_exclude_c3_s25 = (lreg_b29000003_c2_s4_4 + 32'd28);
wire [31:0] direct_out_b29000003_c3_s26_use_e3_exclude_c3_s26 = (lreg_b29000003_c2_s4_4 + 32'd29);
wire [31:0] direct_out_b29000003_c3_s27_use_e3_exclude_c3_s27 = (lreg_b29000003_c2_s4_4 + 32'd30);
wire [31:0] direct_out_b29000003_c3_s28_use_e3_exclude_c3_s28 = (lreg_b29000003_c2_s4_4 + 32'd31);
wire [31:0] direct_out_b29000003_c3_s29_use_e3_exclude_c3_s29 = (lreg_b29000003_c2_s4_4 + 32'd32);
wire [31:0] direct_out_b29000003_c3_s30_use_e3_exclude_c3_s30 = (lreg_b29000003_c2_s4_4 + 32'd33);
wire [31:0] direct_out_b29000003_c3_s31_use_e3_exclude_c3_s31 = (lreg_b29000003_c2_s4_4 + 32'd34);
wire [31:0] direct_out_b29000003_c3_s32_use_e3_exclude_c3_s32 = (lreg_b29000003_c2_s4_4 + 32'd35);
assign direct_out_b29000003_c3_s33_use_e3_exclude_c3_s33 = (lreg_b29000003_c2_s56_56 | lreg_b29000003_c0_s3_3[capture_b3_c0_s3_row_read_e3_age3_r0]);
assign direct_out_b29000003_c3_s34_use_e3_exclude_c3_s34 = (lreg_b29000003_c2_s60_60 & lreg_b29000003_c1_s2_2);
wire [13:0] direct_out_b29000003_c4_s0_use_e4_exclude_c4_s0 = (lreg_b29000003_c2_s5_5 + 14'd16);
wire [7:0] direct_out_b29000003_c4_s1_use_e5_exclude_c4_s1 = (lreg_b29000003_c2_s8_8 ? mem_ld_k1_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s2_use_e4_exclude_c4_s2 = (lreg_b29000003_c2_s5_5 + 14'd17);
wire [7:0] direct_out_b29000003_c4_s3_use_e5_exclude_c4_s3 = (lreg_b29000003_c2_s8_8 ? mem_ld_k2_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s4_use_e4_exclude_c4_s4 = (lreg_b29000003_c2_s5_5 + 14'd18);
wire [7:0] direct_out_b29000003_c4_s5_use_e5_exclude_c4_s5 = (lreg_b29000003_c2_s8_8 ? mem_ld_k3_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s6_use_e4_exclude_c4_s6 = (lreg_b29000003_c2_s5_5 + 14'd19);
wire [7:0] direct_out_b29000003_c4_s7_use_e5_exclude_c4_s7 = (lreg_b29000003_c2_s8_8 ? mem_ld_k4_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s8_use_e4_exclude_c4_s8 = (lreg_b29000003_c2_s5_5 + 14'd21);
wire [7:0] direct_out_b29000003_c4_s9_use_e5_exclude_c4_s9 = (lreg_b29000003_c2_s8_8 ? mem_ld_k6_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s10_use_e4_exclude_c4_s10 = (lreg_b29000003_c2_s5_5 + 14'd22);
wire [7:0] direct_out_b29000003_c4_s11_use_e5_exclude_c4_s11 = (lreg_b29000003_c2_s8_8 ? mem_ld_k7_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s12_use_e4_exclude_c4_s12 = (lreg_b29000003_c2_s5_5 + 14'd23);
wire [7:0] direct_out_b29000003_c4_s13_use_e5_exclude_c4_s13 = (lreg_b29000003_c2_s8_8 ? mem_ld_k8_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s14_use_e4_exclude_c4_s14 = (lreg_b29000003_c2_s5_5 + 14'd24);
wire [7:0] direct_out_b29000003_c4_s15_use_e5_exclude_c4_s15 = (lreg_b29000003_c2_s8_8 ? mem_ld_k1_p1_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s16_use_e4_exclude_c4_s16 = (lreg_b29000003_c2_s5_5 + 14'd25);
wire [7:0] direct_out_b29000003_c4_s17_use_e5_exclude_c4_s17 = (lreg_b29000003_c2_s8_8 ? mem_ld_k2_p1_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s18_use_e4_exclude_c4_s18 = (lreg_b29000003_c2_s5_5 + 14'd26);
wire [7:0] direct_out_b29000003_c4_s19_use_e5_exclude_c4_s19 = (lreg_b29000003_c2_s8_8 ? mem_ld_k3_p1_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s20_use_e4_exclude_c4_s20 = (lreg_b29000003_c2_s5_5 + 14'd27);
wire [7:0] direct_out_b29000003_c4_s21_use_e5_exclude_c4_s21 = (lreg_b29000003_c2_s8_8 ? mem_ld_k4_p1_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s22_use_e4_exclude_c4_s22 = (lreg_b29000003_c2_s5_5 + 14'd28);
wire [7:0] direct_out_b29000003_c4_s23_use_e5_exclude_c4_s23 = (lreg_b29000003_c2_s8_8 ? mem_ld_k5_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s24_use_e4_exclude_c4_s24 = (lreg_b29000003_c2_s5_5 + 14'd29);
wire [7:0] direct_out_b29000003_c4_s25_use_e5_exclude_c4_s25 = (lreg_b29000003_c2_s8_8 ? mem_ld_k6_p1_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s26_use_e4_exclude_c4_s26 = (lreg_b29000003_c2_s5_5 + 14'd30);
wire [7:0] direct_out_b29000003_c4_s27_use_e5_exclude_c4_s27 = (lreg_b29000003_c2_s8_8 ? mem_ld_k7_p1_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s28_use_e4_exclude_c4_s28 = (lreg_b29000003_c2_s5_5 + 14'd31);
wire [7:0] direct_out_b29000003_c4_s29_use_e5_exclude_c4_s29 = (lreg_b29000003_c2_s8_8 ? mem_ld_k8_p1_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c4_s30_use_e4_exclude_c4_s30 = (lreg_b29000003_c2_s5_5 + 14'd36);
assign direct_out_b29000003_c4_s31_use_e5_exclude_c4_s31 = (lreg_b29000003_c2_s8_8 ? bank_5_p1_rdata : 8'd0);
wire [2:0] direct_out_b29000003_c5_s0_use_e5_exclude_c5_s0 = (lreg_b29000003_c3_s2_2 ? 3'd5 : 3'd0);
assign direct_out_b29000003_c5_s3_use_e5_exclude_c5_s3 = (lreg_b29000003_c0_s2_2 & direct_out_b29000003_c5_s2_use_e5_exclude_c5_s2);
assign direct_out_b29000003_c5_s10_use_e5_exclude_c5_s10 = (lreg_b29000003_c0_s8_8 ? stream_capture_b3_c5_p2_present : 1'd0);
assign direct_out_b29000003_c5_s13_use_e5_exclude_c5_s13 = (lreg_b29000003_c1_s5_5 & lreg_b29000003_c0_s10_10);
assign direct_out_b29000003_c5_s15_use_e5_exclude_c5_s15 = (lreg_b29000003_c0_s8_8 | lreg_b29000003_c3_s33_33);
assign direct_out_b29000003_c5_s17_use_e5_exclude_c5_s17 = (lreg_b29000003_c2_s8_8 | direct_out_b29000003_c5_s16_use_e5_exclude_c5_s16);
wire [2:0] direct_out_b29000003_c5_s18_use_e5_exclude_c5_s18 = (lreg_b29000003_c0_s3_3[capture_b3_c0_s3_row_read_e5_age5_r0] ? direct_out_b29000003_c5_s0_use_e5_exclude_c5_s0 : {{2{1'b0}}, pipeline_b3_v4179_g0_read_e5_w1u});
wire direct_out_b29000003_c5_s19_use_e5_exclude_c5_s19 = (lreg_b29000003_c2_s61_61 & lreg_b29000003_c1_s2_2);
assign direct_out_b29000003_c5_s20_use_e5_exclude_c5_s20 = (lreg_b29000003_c3_s34_34 ? 3'd5 : 3'd3);
assign direct_out_b29000003_c5_s21_use_e5_exclude_c5_s21 = (lreg_b29000003_c3_s33_33 ? direct_out_b29000003_c5_s18_use_e5_exclude_c5_s18 : direct_out_b29000003_c5_s12_use_e5_exclude_c5_s12);
assign direct_out_b29000003_c5_s22_use_e5_exclude_c5_s22 = (direct_out_b29000003_c5_s19_use_e5_exclude_c5_s19 | lreg_b29000003_c0_s2_2);
wire [13:0] direct_out_b29000003_c6_s0_use_e6_exclude_c6_s0 = (lreg_b29000003_c2_s5_5 + 14'd12);
assign direct_out_b29000003_c6_s1_use_e7_exclude_c6_s1 = (lreg_b29000003_c2_s8_8 ? mem_ld_k5_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c6_s2_use_e6_exclude_c6_s2 = (lreg_b29000003_c2_s5_5 + 14'd32);
assign direct_out_b29000003_c6_s3_use_e7_exclude_c6_s3 = (lreg_b29000003_c2_s8_8 ? mem_ld_k1_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c6_s4_use_e6_exclude_c6_s4 = (lreg_b29000003_c2_s5_5 + 14'd33);
assign direct_out_b29000003_c6_s5_use_e7_exclude_c6_s5 = (lreg_b29000003_c2_s8_8 ? mem_ld_k2_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c6_s6_use_e6_exclude_c6_s6 = (lreg_b29000003_c2_s5_5 + 14'd34);
assign direct_out_b29000003_c6_s7_use_e7_exclude_c6_s7 = (lreg_b29000003_c2_s8_8 ? mem_ld_k3_p0_w8u : 8'd0);
wire [13:0] direct_out_b29000003_c6_s8_use_e6_exclude_c6_s8 = (lreg_b29000003_c2_s5_5 + 14'd35);
assign direct_out_b29000003_c6_s9_use_e7_exclude_c6_s9 = (lreg_b29000003_c2_s8_8 ? mem_ld_k4_p0_w8u : 8'd0);
wire direct_out_b29000003_c6_s10_use_e6_exclude_c6_s10 = (lreg_b29000003_c3_s7_7 & lreg_b29000003_c2_s56_56);
wire [8:0] direct_out_b29000003_c7_s0_use_e7_exclude_c7_s0 = (lreg_b29000003_c3_s2_2 ? pipeline_b3_v4107_g0_read_e7_w9u : 9'd1);
assign direct_out_b29000003_c7_s1_use_e7_exclude_c7_s1 = (lreg_b29000003_c2_s8_8 | lreg_b29000003_c0_s3_3[capture_b3_c0_s3_row_read_e7_age7_r0]);
assign direct_out_b29000003_c7_s3_use_e7_exclude_c7_s3 = (lreg_b29000003_c0_s3_3[capture_b3_c0_s3_row_read_e7_age7_r0] ? direct_out_b29000003_c7_s0_use_e7_exclude_c7_s0 : direct_out_b29000003_c7_s2_use_e7_exclude_c7_s2);
assign direct_out_b29000003_c7_s5_use_e7_exclude_c7_s5 = lreg_b29000003_c2_s10_10;
assign direct_out_b29000003_c7_s6_use_e7_exclude_c7_s6 = lreg_b29000003_c2_s13_13;
assign direct_out_b29000003_c7_s9_use_e7_exclude_c7_s9 = lreg_b29000003_c2_s15_15;
assign direct_out_b29000003_c7_s12_use_e7_exclude_c7_s12 = lreg_b29000003_c2_s17_17;
assign direct_out_b29000003_c7_s15_use_e7_exclude_c7_s15 = lreg_b29000003_c2_s19_19;
assign direct_out_b29000003_c7_s16_use_e7_exclude_c7_s16 = lreg_b29000003_c2_s21_21;
assign direct_out_b29000003_c7_s19_use_e7_exclude_c7_s19 = lreg_b29000003_c2_s23_23;
assign direct_out_b29000003_c7_s22_use_e7_exclude_c7_s22 = lreg_b29000003_c2_s25_25;
assign direct_out_b29000003_c7_s25_use_e7_exclude_c7_s25 = lreg_b29000003_c2_s27_27;
assign direct_out_b29000003_c7_s26_use_e7_exclude_c7_s26 = lreg_b29000003_c2_s29_29;
assign direct_out_b29000003_c7_s29_use_e7_exclude_c7_s29 = lreg_b29000003_c2_s31_31;
assign direct_out_b29000003_c7_s32_use_e7_exclude_c7_s32 = lreg_b29000003_c2_s33_33;
assign direct_out_b29000003_c7_s36_use_e7_exclude_c7_s36 = lreg_b29000003_c2_s35_35;
assign direct_out_b29000003_c7_s39_use_e7_exclude_c7_s39 = lreg_b29000003_c2_s37_37;
assign direct_out_b29000003_c7_s42_use_e7_exclude_c7_s42 = lreg_b29000003_c2_s39_39;
assign direct_out_b29000003_c7_s45_use_e7_exclude_c7_s45 = lreg_b29000003_c4_s1_1;
assign direct_out_b29000003_c7_s46_use_e7_exclude_c7_s46 = lreg_b29000003_c4_s3_3;
assign direct_out_b29000003_c7_s49_use_e7_exclude_c7_s49 = lreg_b29000003_c4_s5_5;
assign direct_out_b29000003_c7_s52_use_e7_exclude_c7_s52 = lreg_b29000003_c4_s7_7;
assign direct_out_b29000003_c7_s55_use_e7_exclude_c7_s55 = lreg_b29000003_c3_s10_10;
assign direct_out_b29000003_c7_s56_use_e7_exclude_c7_s56 = lreg_b29000003_c4_s9_9;
assign direct_out_b29000003_c7_s59_use_e7_exclude_c7_s59 = lreg_b29000003_c4_s11_11;
assign direct_out_b29000003_c7_s62_use_e7_exclude_c7_s62 = lreg_b29000003_c4_s13_13;
assign direct_out_b29000003_c7_s65_use_e7_exclude_c7_s65 = lreg_b29000003_c4_s15_15;
assign direct_out_b29000003_c7_s66_use_e7_exclude_c7_s66 = lreg_b29000003_c4_s17_17;
assign direct_out_b29000003_c7_s69_use_e7_exclude_c7_s69 = lreg_b29000003_c4_s19_19;
assign direct_out_b29000003_c7_s72_use_e7_exclude_c7_s72 = lreg_b29000003_c4_s21_21;
assign direct_out_b29000003_c7_s75_use_e7_exclude_c7_s75 = lreg_b29000003_c4_s23_23;
assign direct_out_b29000003_c7_s76_use_e7_exclude_c7_s76 = lreg_b29000003_c4_s25_25;
assign direct_out_b29000003_c7_s79_use_e7_exclude_c7_s79 = lreg_b29000003_c4_s27_27;
assign direct_out_b29000003_c7_s82_use_e7_exclude_c7_s82 = lreg_b29000003_c4_s29_29;
assign direct_out_b29000003_c7_s95_use_e7_exclude_c7_s95 = lreg_b29000003_c4_s31_31;
wire [31:0] direct_out_b29000003_c7_s128_use_e7_exclude_c7_s128 = (lreg_b29000003_c6_s10_10 ? pipeline_b3_v4401_g0_read_e7_w32s : pipeline_b3_v4099_g0_read_e7_w32s);
wire [31:0] direct_out_b29000003_c7_s129_use_e7_exclude_c7_s129 = (lreg_b29000003_c6_s10_10 ? pipeline_b3_v4171_g0_read_e7_w32s : pipeline_b3_v4100_g0_read_e7_w32s);
wire [31:0] direct_out_b29000003_c7_s130_use_e7_exclude_c7_s130 = (lreg_b29000003_c6_s10_10 ? pipeline_b3_v4172_g0_read_e7_w32s : pipeline_b3_v4101_g0_read_e7_w32s);
wire [31:0] direct_out_b29000003_c7_s131_use_e7_exclude_c7_s131 = (lreg_b29000003_c6_s10_10 ? pipeline_b3_v4173_g0_read_e7_w32s : pipeline_b3_v4102_g0_read_e7_w32s);
wire [31:0] direct_out_b29000003_c7_s132_use_e7_exclude_c7_s132 = (lreg_b29000003_c6_s10_10 ? pipeline_b3_v4174_g0_read_e7_w32s : pipeline_b3_v4103_g0_read_e7_w32s);
wire [31:0] direct_out_b29000003_c7_s133_use_e7_exclude_c7_s133 = (lreg_b29000003_c6_s10_10 ? pipeline_b3_v4175_g0_read_e7_w32s : pipeline_b3_v4104_g0_read_e7_w32s);
wire [31:0] direct_out_b29000003_c7_s134_use_e7_exclude_c7_s134 = (lreg_b29000003_c6_s10_10 ? pipeline_b3_v4176_g0_read_e7_w32s : pipeline_b3_v4105_g0_read_e7_w32s);
wire [31:0] direct_out_b29000003_c7_s135_use_e7_exclude_c7_s135 = (lreg_b29000003_c6_s10_10 ? pipeline_b3_v4177_g0_read_e7_w32s : pipeline_b3_v4106_g0_read_e7_w32s);
wire direct_out_b29000003_c7_s136_use_e7_exclude_c7_s136 = (lreg_b29000003_c6_s10_10 ? pipeline_b3_v4179_g0_read_e7_w1u : pipeline_b3_v4109_g0_read_e7_w1u);
wire [31:0] direct_out_b29000003_c7_s137_use_e7_exclude_c7_s137 = (lreg_b29000003_c6_s10_10 ? pipeline_b3_v4178_g0_read_e7_w32u : pipeline_b3_v4110_g0_read_e7_w32s);
wire [7:0] store_b3_c9_s0_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s99_99}};
wire [7:0] store_b3_c9_s1_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s101_101}};
wire [7:0] store_b3_c9_s2_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s103_103}};
wire [7:0] store_b3_c9_s3_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s104_104}};
wire [7:0] store_b3_c9_s4_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s106_106}};
wire [7:0] store_b3_c9_s5_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s108_108}};
wire [7:0] store_b3_c9_s6_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s109_109}};
wire [7:0] store_b3_c9_s7_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s110_110}};
wire [7:0] store_b3_c9_s8_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s112_112}};
wire [7:0] store_b3_c9_s9_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s114_114}};
wire [7:0] store_b3_c9_s10_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s115_115}};
wire [7:0] store_b3_c9_s11_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s116_116}};
wire [7:0] store_b3_c9_s12_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s118_118}};
wire [7:0] store_b3_c9_s13_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s120_120}};
wire [7:0] store_b3_c9_s14_payload_use_e9 = {{{24{1'b0}}, lreg_b29000003_c7_s121_121}};
wire [7:0] store_b3_c11_s0_payload_use_e11 = {{{24{1'b0}}, lreg_b29000003_c7_s98_98}};
wire [7:0] store_b3_c11_s1_payload_use_e11 = {{{24{1'b0}}, lreg_b29000003_c7_s122_122}};
wire [7:0] store_b3_c11_s2_payload_use_e11 = {{{24{1'b0}}, lreg_b29000003_c7_s124_124}};
wire [7:0] store_b3_c11_s3_payload_use_e11 = {{{24{1'b0}}, lreg_b29000003_c7_s126_126}};
wire [7:0] store_b3_c11_s4_payload_use_e11 = {{{24{1'b0}}, lreg_b29000003_c7_s127_127}};
assign stream_capture_b3_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_capture_b3_c1_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
assign stream_capture_b3_c2_p2_take_r0 = (endpoint2_handshake & (!input_capture_p2_owner_q));
assign stream_capture_b3_c5_p2_take_r0 = (endpoint2_handshake & ($unsigned(input_capture_p2_owner_q) == $unsigned(1'd1)));
assign stream_payload_b3_c5_p3_r0_f0 = lreg_b29000003_c3_s11_11;
wire operator0_body_slot0_done = (operator0_body_slot0_live & ($unsigned({{10{1'b0}}, operator0_body_slot0_age}) == $unsigned(11'd1440)));
always @(posedge clk) begin
    if (!rst_n) blk29000003_admission_first_q <= 1'd1;
    else blk29000003_admission_first_q <= (blk29000003_r0_candidate ? 1'd0 : blk29000003_admission_first_q);
    if (!rst_n) blk29000003_token_first_s0 <= 1'd0;
    else blk29000003_token_first_s0 <= ((!(|blk29000003_phase_q)) ? blk29000003_admission_first : blk29000003_token_first_s0);
    if (!rst_n) blk29000003_token_first_s1 <= 1'd0;
    else blk29000003_token_first_s1 <= ((!(|blk29000003_phase_q)) ? blk29000003_token_first_s0 : blk29000003_token_first_s1);
    if (!rst_n) blk29000003_token_first_s2 <= 1'd0;
    else blk29000003_token_first_s2 <= ((!(|blk29000003_phase_q)) ? blk29000003_token_first_s1 : blk29000003_token_first_s2);
    if (!rst_n) blk29000003_token_last_token_s0 <= 1'd0;
    else blk29000003_token_last_token_s0 <= ((!(|blk29000003_phase_q)) ? 1'd0 : blk29000003_token_last_token_s0);
    if (!rst_n) blk29000003_token_last_token_s1 <= 1'd0;
    else blk29000003_token_last_token_s1 <= ((!(|blk29000003_phase_q)) ? blk29000003_token_last_token_s0 : blk29000003_token_last_token_s1);
    if (!rst_n) blk29000003_token_last_token_s2 <= 1'd0;
    else blk29000003_token_last_token_s2 <= ((!(|blk29000003_phase_q)) ? blk29000003_token_last_token_s1 : blk29000003_token_last_token_s2);
    if (!rst_n) blk29000003_r0_pending_q <= 1'd1;
    else blk29000003_r0_pending_q <= (blk29000001_r0_live ? 1'd1 : blk29000003_r0_pending_q);
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk29000000_r0_token_q <= 1'd0;
    else blk29000000_r0_token_q <= ((blk29000000_r0_token_q & (!blk29000000_r0_c1440_active)) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk29000001_r0_token_q <= 1'd0;
    else blk29000001_r0_token_q <= (blk29000000_r0_c1440_active | (blk29000001_r0_token_q & (!blk29000001_r0_live)));
    if (!rst_n) blk29000003_r0_token_q <= 1'd0;
    else blk29000003_r0_token_q <= (blk29000001_r0_live | blk29000003_r0_token_q);
    if (!rst_n) blk29000003_valid_q <= 3'd0;
    else blk29000003_valid_q <= blk29000003_valid_next_use_e5;
    if (!rst_n) blk29000003_phase_q <= 3'd0;
    else blk29000003_phase_q <= blk29000003_phase_next_use_e5;
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= (blk29000003_r0_c0_selected & direct_out_b29000003_c0_s10_use_e0_exclude_c0_s10);
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= (blk29000003_r0_c0_selected & direct_out_b29000003_c0_s1_use_e0_exclude_c0_s1);
    if (!rst_n) input_capture_p2_owner_q <= 1'd0;
    else input_capture_p2_owner_q <= input_capture_p2_next_owner;
    if (!rst_n) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ((blk29000003_r0_c1_selected & direct_out_b29000003_c1_s2_use_e1_exclude_c1_s2) | (blk29000003_r0_c4_selected & blk29000003_stream_request_i363_r0));
    if (!rst_n) stream_reserved_b3_p4 <= 1'd0;
    else stream_reserved_b3_p4 <= ((stream_reserved_b3_p4 + (blk29000003_r0_c2_selected & direct_out_b29000003_c2_s6_use_e2_exclude_c2_s6)) - stream_capture_b3_c7_p4_credit_return_r0);
    if (!rst_n) scalar_stage_r0 <= 11'd0;
    else scalar_stage_r0 <= (blk29000000_r0_c1440_active ? 11'd0 : ((blk29000000_r0_live & (blk29000000_r0_live & (!blk29000000_r0_c1440_active))) ? (scalar_stage_r0 + 11'd1) : scalar_stage_r0));
    if (!rst_n) capture_b3_c0_s3_enable_source_r0_next_q <= 1'd0;
    else capture_b3_c0_s3_enable_source_r0_next_q <= (capture_b3_c0_s3_enable_source_issue ? (($unsigned(capture_b3_c0_s3_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b3_c0_s3_enable_source_r0_next_q + 1'd1)) : capture_b3_c0_s3_enable_source_r0_next_q);
    if (!rst_n) capture_b3_c0_s3_enable_source_r0_age0_q <= 1'd0;
    else capture_b3_c0_s3_enable_source_r0_age0_q <= capture_b3_c0_s3_enable_source_r0_next;
    if (!rst_n) capture_b3_c0_s3_enable_source_r0_age1_q <= 1'd0;
    else capture_b3_c0_s3_enable_source_r0_age1_q <= capture_b3_c0_s3_enable_source_r0_age0_q;
    if (!rst_n) capture_b3_c0_s3_enable_source_r0_age2_q <= 1'd0;
    else capture_b3_c0_s3_enable_source_r0_age2_q <= capture_b3_c0_s3_enable_source_r0_age1_q;
    if (!rst_n) capture_b3_c0_s3_enable_source_r0_age3_q <= 1'd0;
    else capture_b3_c0_s3_enable_source_r0_age3_q <= capture_b3_c0_s3_enable_source_r0_age2_q;
    if (!rst_n) capture_b3_c0_s3_enable_source_r0_age4_q <= 1'd0;
    else capture_b3_c0_s3_enable_source_r0_age4_q <= capture_b3_c0_s3_enable_source_r0_age3_q;
    if (!rst_n) capture_b3_c0_s3_enable_source_r0_age5_q <= 1'd0;
    else capture_b3_c0_s3_enable_source_r0_age5_q <= capture_b3_c0_s3_enable_source_r0_age4_q;
    if (!rst_n) capture_b3_c0_s3_enable_source_r0_age6_q <= 1'd0;
    else capture_b3_c0_s3_enable_source_r0_age6_q <= capture_b3_c0_s3_enable_source_r0_age5_q;
    if (!rst_n) capture_b3_c2_s58_enable_source_r0_next_q <= 1'd0;
    else capture_b3_c2_s58_enable_source_r0_next_q <= (capture_b3_c2_s58_enable_source_issue ? (($unsigned(capture_b3_c2_s58_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b3_c2_s58_enable_source_r0_next_q + 1'd1)) : capture_b3_c2_s58_enable_source_r0_next_q);
    if (!rst_n) capture_b3_c2_s58_enable_source_r0_age0_q <= 1'd0;
    else capture_b3_c2_s58_enable_source_r0_age0_q <= capture_b3_c2_s58_enable_source_r0_next;
    if (!rst_n) capture_b3_c2_s58_enable_source_r0_age1_q <= 1'd0;
    else capture_b3_c2_s58_enable_source_r0_age1_q <= capture_b3_c2_s58_enable_source_r0_age0_q;
    if (!rst_n) capture_b3_c2_s58_enable_source_r0_age2_q <= 1'd0;
    else capture_b3_c2_s58_enable_source_r0_age2_q <= capture_b3_c2_s58_enable_source_r0_age1_q;
    if (!rst_n) capture_b3_c2_s58_enable_source_r0_age3_q <= 1'd0;
    else capture_b3_c2_s58_enable_source_r0_age3_q <= capture_b3_c2_s58_enable_source_r0_age2_q;
    if (!rst_n) capture_b3_c2_s58_enable_source_r0_age4_q <= 1'd0;
    else capture_b3_c2_s58_enable_source_r0_age4_q <= capture_b3_c2_s58_enable_source_r0_age3_q;
    if (!rst_n) capture_b3_c2_s58_enable_source_r0_age5_q <= 1'd0;
    else capture_b3_c2_s58_enable_source_r0_age5_q <= capture_b3_c2_s58_enable_source_r0_age4_q;
    if (!rst_n) capture_b3_c2_s58_enable_source_r0_age6_q <= 1'd0;
    else capture_b3_c2_s58_enable_source_r0_age6_q <= capture_b3_c2_s58_enable_source_r0_age5_q;
    if (!rst_n) capture_b3_c2_s58_enable_source_r0_age7_q <= 1'd0;
    else capture_b3_c2_s58_enable_source_r0_age7_q <= capture_b3_c2_s58_enable_source_r0_age6_q;
    if (!rst_n) capture_b3_c2_s58_enable_source_r0_age8_q <= 1'd0;
    else capture_b3_c2_s58_enable_source_r0_age8_q <= capture_b3_c2_s58_enable_source_r0_age7_q;
    if (!rst_n) capture_b3_c2_s10_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s10_enable_source_physical0_valid_q <= capture_b3_c2_s10_enable_source_issue;
    if (!rst_n) capture_b3_c2_s13_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s13_enable_source_physical0_valid_q <= capture_b3_c2_s13_enable_source_issue;
    if (!rst_n) capture_b3_c2_s15_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s15_enable_source_physical0_valid_q <= capture_b3_c2_s15_enable_source_issue;
    if (!rst_n) capture_b3_c2_s17_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s17_enable_source_physical0_valid_q <= capture_b3_c2_s17_enable_source_issue;
    if (!rst_n) capture_b3_c2_s19_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s19_enable_source_physical0_valid_q <= capture_b3_c2_s19_enable_source_issue;
    if (!rst_n) capture_b3_c2_s21_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s21_enable_source_physical0_valid_q <= capture_b3_c2_s21_enable_source_issue;
    if (!rst_n) capture_b3_c2_s23_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s23_enable_source_physical0_valid_q <= capture_b3_c2_s23_enable_source_issue;
    if (!rst_n) capture_b3_c2_s25_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s25_enable_source_physical0_valid_q <= capture_b3_c2_s25_enable_source_issue;
    if (!rst_n) capture_b3_c2_s27_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s27_enable_source_physical0_valid_q <= capture_b3_c2_s27_enable_source_issue;
    if (!rst_n) capture_b3_c2_s29_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s29_enable_source_physical0_valid_q <= capture_b3_c2_s29_enable_source_issue;
    if (!rst_n) capture_b3_c2_s31_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s31_enable_source_physical0_valid_q <= capture_b3_c2_s31_enable_source_issue;
    if (!rst_n) capture_b3_c2_s33_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s33_enable_source_physical0_valid_q <= capture_b3_c2_s33_enable_source_issue;
    if (!rst_n) capture_b3_c2_s35_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s35_enable_source_physical0_valid_q <= capture_b3_c2_s35_enable_source_issue;
    if (!rst_n) capture_b3_c2_s37_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s37_enable_source_physical0_valid_q <= capture_b3_c2_s37_enable_source_issue;
    if (!rst_n) capture_b3_c2_s39_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c2_s39_enable_source_physical0_valid_q <= capture_b3_c2_s39_enable_source_issue;
    if (!rst_n) capture_b3_c3_s12_enable_source_r0_next_q <= 1'd0;
    else capture_b3_c3_s12_enable_source_r0_next_q <= (capture_b3_c3_s12_enable_source_issue ? (($unsigned(capture_b3_c3_s12_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b3_c3_s12_enable_source_r0_next_q + 1'd1)) : capture_b3_c3_s12_enable_source_r0_next_q);
    if (!rst_n) capture_b3_c3_s12_enable_source_r0_age0_q <= 1'd0;
    else capture_b3_c3_s12_enable_source_r0_age0_q <= capture_b3_c3_s12_enable_source_r0_next;
    if (!rst_n) capture_b3_c3_s12_enable_source_r0_age1_q <= 1'd0;
    else capture_b3_c3_s12_enable_source_r0_age1_q <= capture_b3_c3_s12_enable_source_r0_age0_q;
    if (!rst_n) capture_b3_c3_s12_enable_source_r0_age2_q <= 1'd0;
    else capture_b3_c3_s12_enable_source_r0_age2_q <= capture_b3_c3_s12_enable_source_r0_age1_q;
    if (!rst_n) capture_b3_c3_s12_enable_source_r0_age3_q <= 1'd0;
    else capture_b3_c3_s12_enable_source_r0_age3_q <= capture_b3_c3_s12_enable_source_r0_age2_q;
    if (!rst_n) capture_b3_c3_s12_enable_source_r0_age4_q <= 1'd0;
    else capture_b3_c3_s12_enable_source_r0_age4_q <= capture_b3_c3_s12_enable_source_r0_age3_q;
    if (!rst_n) capture_b3_c3_s12_enable_source_r0_age5_q <= 1'd0;
    else capture_b3_c3_s12_enable_source_r0_age5_q <= capture_b3_c3_s12_enable_source_r0_age4_q;
    if (!rst_n) capture_b3_c3_s12_enable_source_r0_age6_q <= 1'd0;
    else capture_b3_c3_s12_enable_source_r0_age6_q <= capture_b3_c3_s12_enable_source_r0_age5_q;
    if (!rst_n) capture_b3_c3_s12_enable_source_r0_age7_q <= 1'd0;
    else capture_b3_c3_s12_enable_source_r0_age7_q <= capture_b3_c3_s12_enable_source_r0_age6_q;
    if (!rst_n) capture_b3_c3_s29_enable_source_r0_next_q <= 1'd0;
    else capture_b3_c3_s29_enable_source_r0_next_q <= (capture_b3_c3_s29_enable_source_issue ? (($unsigned(capture_b3_c3_s29_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b3_c3_s29_enable_source_r0_next_q + 1'd1)) : capture_b3_c3_s29_enable_source_r0_next_q);
    if (!rst_n) capture_b3_c3_s29_enable_source_r0_age0_q <= 1'd0;
    else capture_b3_c3_s29_enable_source_r0_age0_q <= capture_b3_c3_s29_enable_source_r0_next;
    if (!rst_n) capture_b3_c3_s29_enable_source_r0_age1_q <= 1'd0;
    else capture_b3_c3_s29_enable_source_r0_age1_q <= capture_b3_c3_s29_enable_source_r0_age0_q;
    if (!rst_n) capture_b3_c3_s29_enable_source_r0_age2_q <= 1'd0;
    else capture_b3_c3_s29_enable_source_r0_age2_q <= capture_b3_c3_s29_enable_source_r0_age1_q;
    if (!rst_n) capture_b3_c3_s29_enable_source_r0_age3_q <= 1'd0;
    else capture_b3_c3_s29_enable_source_r0_age3_q <= capture_b3_c3_s29_enable_source_r0_age2_q;
    if (!rst_n) capture_b3_c3_s29_enable_source_r0_age4_q <= 1'd0;
    else capture_b3_c3_s29_enable_source_r0_age4_q <= capture_b3_c3_s29_enable_source_r0_age3_q;
    if (!rst_n) capture_b3_c3_s29_enable_source_r0_age5_q <= 1'd0;
    else capture_b3_c3_s29_enable_source_r0_age5_q <= capture_b3_c3_s29_enable_source_r0_age4_q;
    if (!rst_n) capture_b3_c3_s29_enable_source_r0_age6_q <= 1'd0;
    else capture_b3_c3_s29_enable_source_r0_age6_q <= capture_b3_c3_s29_enable_source_r0_age5_q;
    if (!rst_n) capture_b3_c3_s29_enable_source_r0_age7_q <= 1'd0;
    else capture_b3_c3_s29_enable_source_r0_age7_q <= capture_b3_c3_s29_enable_source_r0_age6_q;
    if (!rst_n) capture_b3_c3_s30_enable_source_r0_next_q <= 1'd0;
    else capture_b3_c3_s30_enable_source_r0_next_q <= (capture_b3_c3_s30_enable_source_issue ? (($unsigned(capture_b3_c3_s30_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b3_c3_s30_enable_source_r0_next_q + 1'd1)) : capture_b3_c3_s30_enable_source_r0_next_q);
    if (!rst_n) capture_b3_c3_s30_enable_source_r0_age0_q <= 1'd0;
    else capture_b3_c3_s30_enable_source_r0_age0_q <= capture_b3_c3_s30_enable_source_r0_next;
    if (!rst_n) capture_b3_c3_s30_enable_source_r0_age1_q <= 1'd0;
    else capture_b3_c3_s30_enable_source_r0_age1_q <= capture_b3_c3_s30_enable_source_r0_age0_q;
    if (!rst_n) capture_b3_c3_s30_enable_source_r0_age2_q <= 1'd0;
    else capture_b3_c3_s30_enable_source_r0_age2_q <= capture_b3_c3_s30_enable_source_r0_age1_q;
    if (!rst_n) capture_b3_c3_s30_enable_source_r0_age3_q <= 1'd0;
    else capture_b3_c3_s30_enable_source_r0_age3_q <= capture_b3_c3_s30_enable_source_r0_age2_q;
    if (!rst_n) capture_b3_c3_s30_enable_source_r0_age4_q <= 1'd0;
    else capture_b3_c3_s30_enable_source_r0_age4_q <= capture_b3_c3_s30_enable_source_r0_age3_q;
    if (!rst_n) capture_b3_c3_s30_enable_source_r0_age5_q <= 1'd0;
    else capture_b3_c3_s30_enable_source_r0_age5_q <= capture_b3_c3_s30_enable_source_r0_age4_q;
    if (!rst_n) capture_b3_c3_s30_enable_source_r0_age6_q <= 1'd0;
    else capture_b3_c3_s30_enable_source_r0_age6_q <= capture_b3_c3_s30_enable_source_r0_age5_q;
    if (!rst_n) capture_b3_c3_s30_enable_source_r0_age7_q <= 1'd0;
    else capture_b3_c3_s30_enable_source_r0_age7_q <= capture_b3_c3_s30_enable_source_r0_age6_q;
    if (!rst_n) capture_b3_c3_s31_enable_source_r0_next_q <= 1'd0;
    else capture_b3_c3_s31_enable_source_r0_next_q <= (capture_b3_c3_s31_enable_source_issue ? (($unsigned(capture_b3_c3_s31_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b3_c3_s31_enable_source_r0_next_q + 1'd1)) : capture_b3_c3_s31_enable_source_r0_next_q);
    if (!rst_n) capture_b3_c3_s31_enable_source_r0_age0_q <= 1'd0;
    else capture_b3_c3_s31_enable_source_r0_age0_q <= capture_b3_c3_s31_enable_source_r0_next;
    if (!rst_n) capture_b3_c3_s31_enable_source_r0_age1_q <= 1'd0;
    else capture_b3_c3_s31_enable_source_r0_age1_q <= capture_b3_c3_s31_enable_source_r0_age0_q;
    if (!rst_n) capture_b3_c3_s31_enable_source_r0_age2_q <= 1'd0;
    else capture_b3_c3_s31_enable_source_r0_age2_q <= capture_b3_c3_s31_enable_source_r0_age1_q;
    if (!rst_n) capture_b3_c3_s31_enable_source_r0_age3_q <= 1'd0;
    else capture_b3_c3_s31_enable_source_r0_age3_q <= capture_b3_c3_s31_enable_source_r0_age2_q;
    if (!rst_n) capture_b3_c3_s31_enable_source_r0_age4_q <= 1'd0;
    else capture_b3_c3_s31_enable_source_r0_age4_q <= capture_b3_c3_s31_enable_source_r0_age3_q;
    if (!rst_n) capture_b3_c3_s31_enable_source_r0_age5_q <= 1'd0;
    else capture_b3_c3_s31_enable_source_r0_age5_q <= capture_b3_c3_s31_enable_source_r0_age4_q;
    if (!rst_n) capture_b3_c3_s31_enable_source_r0_age6_q <= 1'd0;
    else capture_b3_c3_s31_enable_source_r0_age6_q <= capture_b3_c3_s31_enable_source_r0_age5_q;
    if (!rst_n) capture_b3_c3_s31_enable_source_r0_age7_q <= 1'd0;
    else capture_b3_c3_s31_enable_source_r0_age7_q <= capture_b3_c3_s31_enable_source_r0_age6_q;
    if (!rst_n) capture_b3_c3_s32_enable_source_r0_next_q <= 1'd0;
    else capture_b3_c3_s32_enable_source_r0_next_q <= (capture_b3_c3_s32_enable_source_issue ? (($unsigned(capture_b3_c3_s32_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b3_c3_s32_enable_source_r0_next_q + 1'd1)) : capture_b3_c3_s32_enable_source_r0_next_q);
    if (!rst_n) capture_b3_c3_s32_enable_source_r0_age0_q <= 1'd0;
    else capture_b3_c3_s32_enable_source_r0_age0_q <= capture_b3_c3_s32_enable_source_r0_next;
    if (!rst_n) capture_b3_c3_s32_enable_source_r0_age1_q <= 1'd0;
    else capture_b3_c3_s32_enable_source_r0_age1_q <= capture_b3_c3_s32_enable_source_r0_age0_q;
    if (!rst_n) capture_b3_c3_s32_enable_source_r0_age2_q <= 1'd0;
    else capture_b3_c3_s32_enable_source_r0_age2_q <= capture_b3_c3_s32_enable_source_r0_age1_q;
    if (!rst_n) capture_b3_c3_s32_enable_source_r0_age3_q <= 1'd0;
    else capture_b3_c3_s32_enable_source_r0_age3_q <= capture_b3_c3_s32_enable_source_r0_age2_q;
    if (!rst_n) capture_b3_c3_s32_enable_source_r0_age4_q <= 1'd0;
    else capture_b3_c3_s32_enable_source_r0_age4_q <= capture_b3_c3_s32_enable_source_r0_age3_q;
    if (!rst_n) capture_b3_c3_s32_enable_source_r0_age5_q <= 1'd0;
    else capture_b3_c3_s32_enable_source_r0_age5_q <= capture_b3_c3_s32_enable_source_r0_age4_q;
    if (!rst_n) capture_b3_c3_s32_enable_source_r0_age6_q <= 1'd0;
    else capture_b3_c3_s32_enable_source_r0_age6_q <= capture_b3_c3_s32_enable_source_r0_age5_q;
    if (!rst_n) capture_b3_c3_s32_enable_source_r0_age7_q <= 1'd0;
    else capture_b3_c3_s32_enable_source_r0_age7_q <= capture_b3_c3_s32_enable_source_r0_age6_q;
    if (!rst_n) capture_b3_c3_s10_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c3_s10_enable_source_physical0_valid_q <= capture_b3_c3_s10_enable_source_issue;
    if (!rst_n) capture_b3_c4_s1_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s1_enable_source_physical0_valid_q <= capture_b3_c4_s1_enable_source_issue;
    if (!rst_n) capture_b3_c4_s3_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s3_enable_source_physical0_valid_q <= capture_b3_c4_s3_enable_source_issue;
    if (!rst_n) capture_b3_c4_s5_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s5_enable_source_physical0_valid_q <= capture_b3_c4_s5_enable_source_issue;
    if (!rst_n) capture_b3_c4_s7_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s7_enable_source_physical0_valid_q <= capture_b3_c4_s7_enable_source_issue;
    if (!rst_n) capture_b3_c4_s9_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s9_enable_source_physical0_valid_q <= capture_b3_c4_s9_enable_source_issue;
    if (!rst_n) capture_b3_c4_s11_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s11_enable_source_physical0_valid_q <= capture_b3_c4_s11_enable_source_issue;
    if (!rst_n) capture_b3_c4_s13_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s13_enable_source_physical0_valid_q <= capture_b3_c4_s13_enable_source_issue;
    if (!rst_n) capture_b3_c4_s15_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s15_enable_source_physical0_valid_q <= capture_b3_c4_s15_enable_source_issue;
    if (!rst_n) capture_b3_c4_s17_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s17_enable_source_physical0_valid_q <= capture_b3_c4_s17_enable_source_issue;
    if (!rst_n) capture_b3_c4_s19_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s19_enable_source_physical0_valid_q <= capture_b3_c4_s19_enable_source_issue;
    if (!rst_n) capture_b3_c4_s21_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s21_enable_source_physical0_valid_q <= capture_b3_c4_s21_enable_source_issue;
    if (!rst_n) capture_b3_c4_s23_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s23_enable_source_physical0_valid_q <= capture_b3_c4_s23_enable_source_issue;
    if (!rst_n) capture_b3_c4_s25_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s25_enable_source_physical0_valid_q <= capture_b3_c4_s25_enable_source_issue;
    if (!rst_n) capture_b3_c4_s27_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s27_enable_source_physical0_valid_q <= capture_b3_c4_s27_enable_source_issue;
    if (!rst_n) capture_b3_c4_s29_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s29_enable_source_physical0_valid_q <= capture_b3_c4_s29_enable_source_issue;
    if (!rst_n) capture_b3_c4_s31_enable_source_physical0_valid_q <= 1'd0;
    else capture_b3_c4_s31_enable_source_physical0_valid_q <= capture_b3_c4_s31_enable_source_issue;
    if (!rst_n) operator0_body_slot0_live_q <= 1'd0;
    else operator0_body_slot0_live_q <= ((operator0_request | operator0_body_slot0_live_q) & (!operator0_body_slot0_done));
    if (!rst_n) operator0_body_slot0_age_q <= 11'd0;
    else operator0_body_slot0_age_q <= (operator0_request ? 11'd1 : ((operator0_body_slot0_live_q & ($unsigned(operator0_body_slot0_age_q) < $unsigned(11'd1441))) ? (operator0_body_slot0_age_q + 11'd1) : operator0_body_slot0_age_q));
    if (!rst_n) operator0_r0_complete_q <= 1'd0;
    else operator0_r0_complete_q <= (rr_f46_i0_done | (operator0_r0_complete_q & (!operator0_request)));
    if (!rst_n) operator0_p2_0_active_response0_active_q <= 1'd0;
    else operator0_p2_0_active_response0_active_q <= (operator0_body_p2_0_active & rr_f46_i0_event_memory_0);
    pipeline_b3_v4098_g0_q <= (blk29000003_r0_c3_selected ? direct_out_b29000003_c3_s40_use_e3_exclude_c3_s40 : pipeline_b3_v4098_g0_q);
    pipeline_b3_v4099_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s128_use_e7_exclude_c7_s128 : pipeline_b3_v4099_g0_q);
    pipeline_b3_v4100_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s129_use_e7_exclude_c7_s129 : pipeline_b3_v4100_g0_q);
    pipeline_b3_v4101_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s130_use_e7_exclude_c7_s130 : pipeline_b3_v4101_g0_q);
    pipeline_b3_v4102_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s131_use_e7_exclude_c7_s131 : pipeline_b3_v4102_g0_q);
    pipeline_b3_v4103_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s132_use_e7_exclude_c7_s132 : pipeline_b3_v4103_g0_q);
    pipeline_b3_v4104_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s133_use_e7_exclude_c7_s133 : pipeline_b3_v4104_g0_q);
    pipeline_b3_v4105_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s134_use_e7_exclude_c7_s134 : pipeline_b3_v4105_g0_q);
    pipeline_b3_v4106_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s135_use_e7_exclude_c7_s135 : pipeline_b3_v4106_g0_q);
    pipeline_b3_v4107_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s4_use_e7_exclude_c7_s4 : pipeline_b3_v4107_g0_q);
    pipeline_b3_v4108_g0_q <= (blk29000003_r0_c5_selected ? direct_out_b29000003_c5_s25_use_e5_exclude_c5_s25 : pipeline_b3_v4108_g0_q);
    pipeline_b3_v4109_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s136_use_e7_exclude_c7_s136 : pipeline_b3_v4109_g0_q);
    pipeline_b3_v4110_g0_q <= (blk29000003_r0_c7_selected ? direct_out_b29000003_c7_s137_use_e7_exclude_c7_s137 : pipeline_b3_v4110_g0_q);
    pipeline_b3_v4171_g0_q <= (stream_capture_b3_c1_p0_write ? blk29000003_write_1_1_4171_data : pipeline_b3_v4171_g0_q);
    pipeline_b3_v4172_g0_q <= (stream_capture_b3_c1_p0_write ? blk29000003_write_1_1_4172_data : pipeline_b3_v4172_g0_q);
    pipeline_b3_v4173_g0_q <= (stream_capture_b3_c1_p0_write ? blk29000003_write_1_1_4173_data : pipeline_b3_v4173_g0_q);
    pipeline_b3_v4174_g0_q <= (stream_capture_b3_c1_p0_write ? blk29000003_write_1_1_4174_data : pipeline_b3_v4174_g0_q);
    pipeline_b3_v4175_g0_q <= (stream_capture_b3_c1_p0_write ? blk29000003_write_1_1_4175_data : pipeline_b3_v4175_g0_q);
    pipeline_b3_v4176_g0_q <= (stream_capture_b3_c1_p0_write ? blk29000003_write_1_1_4176_data : pipeline_b3_v4176_g0_q);
    pipeline_b3_v4177_g0_q <= (stream_capture_b3_c1_p0_write ? blk29000003_write_1_1_4177_data : pipeline_b3_v4177_g0_q);
    pipeline_b3_v4178_g0_q <= (stream_capture_b3_c1_p0_write ? blk29000003_write_1_1_4178_data : pipeline_b3_v4178_g0_q);
    pipeline_b3_v4179_g0_q <= (stream_capture_b3_c1_p0_write ? blk29000003_write_1_1_4179_data : pipeline_b3_v4179_g0_q);
    pipeline_b3_v4187_g0_q <= (blk29000003_c2_execute ? direct_out_b29000003_c2_s6_use_e2_exclude_c2_s6 : pipeline_b3_v4187_g0_q);
    pipeline_b3_v4369_g0_q <= (stream_capture_b3_c2_p2_write ? blk29000003_write_1_2_4369_data : pipeline_b3_v4369_g0_q);
    pipeline_b3_v4401_g0_q <= (stream_capture_b3_c1_p0_write ? blk29000003_write_1_1_4401_data : pipeline_b3_v4401_g0_q);
end

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk29000003_c2_s10_bank1_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s10_bank1_addr = ((direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s13_bank2_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s13_bank2_addr = ((direct_out_b29000003_c2_s12_use_e2_exclude_c2_s12 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s15_bank3_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s15_bank3_addr = ((direct_out_b29000003_c2_s14_use_e2_exclude_c2_s14 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s17_bank4_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s17_bank4_addr = ((direct_out_b29000003_c2_s16_use_e2_exclude_c2_s16 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s19_bank5_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s19_bank5_addr = ((direct_out_b29000003_c2_s18_use_e2_exclude_c2_s18 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s21_bank6_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s21_bank6_addr = ((direct_out_b29000003_c2_s20_use_e2_exclude_c2_s20 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s23_bank7_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s23_bank7_addr = ((direct_out_b29000003_c2_s22_use_e2_exclude_c2_s22 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s25_bank8_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s25_bank8_addr = ((direct_out_b29000003_c2_s24_use_e2_exclude_c2_s24 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s27_bank1_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s27_bank1_addr = ((direct_out_b29000003_c2_s26_use_e2_exclude_c2_s26 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s29_bank2_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s29_bank2_addr = ((direct_out_b29000003_c2_s28_use_e2_exclude_c2_s28 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s31_bank3_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s31_bank3_addr = ((direct_out_b29000003_c2_s30_use_e2_exclude_c2_s30 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s33_bank4_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s33_bank4_addr = ((direct_out_b29000003_c2_s32_use_e2_exclude_c2_s32 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s35_bank6_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s35_bank6_addr = ((direct_out_b29000003_c2_s34_use_e2_exclude_c2_s34 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s37_bank7_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s37_bank7_addr = ((direct_out_b29000003_c2_s36_use_e2_exclude_c2_s36 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s39_bank8_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8));
wire [10:0] memory_commands_blk29000003_c2_s39_bank8_addr = ((direct_out_b29000003_c2_s38_use_e2_exclude_c2_s38 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s59_bank5_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s59_bank5_addr = ((direct_out_b29000003_c2_s55_use_e2_exclude_c2_s55 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s63_bank1_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s63_bank1_addr = ((direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s66_bank2_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s66_bank2_addr = ((direct_out_b29000003_c2_s41_use_e2_exclude_c2_s41 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s69_bank3_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s69_bank3_addr = ((direct_out_b29000003_c2_s42_use_e2_exclude_c2_s42 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s71_bank4_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s71_bank4_addr = ((direct_out_b29000003_c2_s43_use_e2_exclude_c2_s43 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s73_bank5_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s73_bank5_addr = ((direct_out_b29000003_c2_s44_use_e2_exclude_c2_s44 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s76_bank6_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s76_bank6_addr = ((direct_out_b29000003_c2_s45_use_e2_exclude_c2_s45 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s79_bank7_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s79_bank7_addr = ((direct_out_b29000003_c2_s46_use_e2_exclude_c2_s46 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s81_bank8_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s81_bank8_addr = ((direct_out_b29000003_c2_s47_use_e2_exclude_c2_s47 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s83_bank1_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s83_bank1_addr = ((direct_out_b29000003_c2_s48_use_e2_exclude_c2_s48 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s86_bank2_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s86_bank2_addr = ((direct_out_b29000003_c2_s49_use_e2_exclude_c2_s49 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s89_bank3_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s89_bank3_addr = ((direct_out_b29000003_c2_s50_use_e2_exclude_c2_s50 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s91_bank4_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s91_bank4_addr = ((direct_out_b29000003_c2_s51_use_e2_exclude_c2_s51 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s94_bank6_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s94_bank6_addr = ((direct_out_b29000003_c2_s52_use_e2_exclude_c2_s52 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s97_bank7_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s97_bank7_addr = ((direct_out_b29000003_c2_s53_use_e2_exclude_c2_s53 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c2_s99_bank8_en = ((blk29000003_r0_live && blk29000003_commit[2]) && (blk29000003_commit[2] & direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58));
wire [10:0] memory_commands_blk29000003_c2_s99_bank8_addr = ((direct_out_b29000003_c2_s54_use_e2_exclude_c2_s54 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c3_s10_bank5_en = ((blk29000003_r0_live && blk29000003_commit[3]) && (blk29000003_commit[3] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c3_s10_bank5_addr = ((direct_out_b29000003_c3_s9_use_e3_exclude_c3_s9 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c3_s36_bank5_en = ((blk29000003_r0_live) && (blk29000003_commit[3])) && ((blk29000003_commit[3] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e3_age1_r0]));
wire [10:0] memory_commands_blk29000003_c3_s36_bank5_addr = ((direct_out_b29000003_c3_s17_use_e3_exclude_c3_s17 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s1_bank1_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s1_bank1_addr = ((direct_out_b29000003_c4_s0_use_e4_exclude_c4_s0 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s3_bank2_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s3_bank2_addr = ((direct_out_b29000003_c4_s2_use_e4_exclude_c4_s2 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s5_bank3_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s5_bank3_addr = ((direct_out_b29000003_c4_s4_use_e4_exclude_c4_s4 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s7_bank4_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s7_bank4_addr = ((direct_out_b29000003_c4_s6_use_e4_exclude_c4_s6 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s9_bank6_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s9_bank6_addr = ((direct_out_b29000003_c4_s8_use_e4_exclude_c4_s8 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s11_bank7_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s11_bank7_addr = ((direct_out_b29000003_c4_s10_use_e4_exclude_c4_s10 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s13_bank8_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s13_bank8_addr = ((direct_out_b29000003_c4_s12_use_e4_exclude_c4_s12 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s15_bank1_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s15_bank1_addr = ((direct_out_b29000003_c4_s14_use_e4_exclude_c4_s14 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s17_bank2_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s17_bank2_addr = ((direct_out_b29000003_c4_s16_use_e4_exclude_c4_s16 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s19_bank3_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s19_bank3_addr = ((direct_out_b29000003_c4_s18_use_e4_exclude_c4_s18 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s21_bank4_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s21_bank4_addr = ((direct_out_b29000003_c4_s20_use_e4_exclude_c4_s20 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s23_bank5_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s23_bank5_addr = ((direct_out_b29000003_c4_s22_use_e4_exclude_c4_s22 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s25_bank6_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s25_bank6_addr = ((direct_out_b29000003_c4_s24_use_e4_exclude_c4_s24 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s27_bank7_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s27_bank7_addr = ((direct_out_b29000003_c4_s26_use_e4_exclude_c4_s26 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s29_bank8_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s29_bank8_addr = ((direct_out_b29000003_c4_s28_use_e4_exclude_c4_s28 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c4_s31_bank5_en = ((blk29000003_r0_live && blk29000003_commit[4]) && (blk29000003_commit[4] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c4_s31_bank5_addr = ((direct_out_b29000003_c4_s30_use_e4_exclude_c4_s30 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c6_s1_bank5_en = ((blk29000003_r0_live && blk29000003_commit[6]) && (blk29000003_commit[6] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c6_s1_bank5_addr = ((direct_out_b29000003_c6_s0_use_e6_exclude_c6_s0 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c6_s3_bank1_en = ((blk29000003_r0_live && blk29000003_commit[6]) && (blk29000003_commit[6] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c6_s3_bank1_addr = ((direct_out_b29000003_c6_s2_use_e6_exclude_c6_s2 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c6_s5_bank2_en = ((blk29000003_r0_live && blk29000003_commit[6]) && (blk29000003_commit[6] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c6_s5_bank2_addr = ((direct_out_b29000003_c6_s4_use_e6_exclude_c6_s4 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c6_s7_bank3_en = ((blk29000003_r0_live && blk29000003_commit[6]) && (blk29000003_commit[6] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c6_s7_bank3_addr = ((direct_out_b29000003_c6_s6_use_e6_exclude_c6_s6 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c6_s9_bank4_en = ((blk29000003_r0_live && blk29000003_commit[6]) && (blk29000003_commit[6] & lreg_b29000003_c2_s8_8));
wire [10:0] memory_commands_blk29000003_c6_s9_bank4_addr = ((direct_out_b29000003_c6_s8_use_e6_exclude_c6_s8 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s0_bank1_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s0_bank1_addr = ((lreg_b29000003_c3_s13_13 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s1_bank2_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s1_bank2_addr = ((lreg_b29000003_c3_s14_14 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s2_bank3_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s2_bank3_addr = ((lreg_b29000003_c3_s15_15 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s3_bank4_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s3_bank4_addr = ((lreg_b29000003_c3_s16_16 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s4_bank6_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s4_bank6_addr = ((lreg_b29000003_c3_s18_18 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s5_bank7_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s5_bank7_addr = ((lreg_b29000003_c3_s19_19 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s6_bank8_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s6_bank8_addr = ((lreg_b29000003_c3_s20_20 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s7_bank1_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s7_bank1_addr = ((lreg_b29000003_c3_s21_21 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s8_bank2_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s8_bank2_addr = ((lreg_b29000003_c3_s22_22 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s9_bank3_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s9_bank3_addr = ((lreg_b29000003_c3_s23_23 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s10_bank4_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s10_bank4_addr = ((lreg_b29000003_c3_s24_24 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s11_bank5_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s11_bank5_addr = ((lreg_b29000003_c3_s25_25 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s12_bank6_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s12_bank6_addr = ((lreg_b29000003_c3_s26_26 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s13_bank7_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s13_bank7_addr = ((lreg_b29000003_c3_s27_27 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c9_s14_bank8_en = ((blk29000003_r0_live) && (blk29000003_commit[9])) && ((blk29000003_commit[9] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e9_age7_r0]));
wire [10:0] memory_commands_blk29000003_c9_s14_bank8_addr = ((lreg_b29000003_c3_s28_28 >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c11_s0_bank5_en = ((blk29000003_r0_live) && (blk29000003_commit[11])) && ((blk29000003_commit[11] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e11_age9_r0]));
wire [10:0] memory_commands_blk29000003_c11_s0_bank5_addr = ((lreg_b29000003_c3_s12_12[capture_b3_c3_s12_row_read_e11_age8_r0] >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c11_s1_bank1_en = ((blk29000003_r0_live) && (blk29000003_commit[11])) && ((blk29000003_commit[11] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e11_age9_r0]));
wire [10:0] memory_commands_blk29000003_c11_s1_bank1_addr = ((lreg_b29000003_c3_s29_29[capture_b3_c3_s29_row_read_e11_age8_r0] >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c11_s2_bank2_en = ((blk29000003_r0_live) && (blk29000003_commit[11])) && ((blk29000003_commit[11] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e11_age9_r0]));
wire [10:0] memory_commands_blk29000003_c11_s2_bank2_addr = ((lreg_b29000003_c3_s30_30[capture_b3_c3_s30_row_read_e11_age8_r0] >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c11_s3_bank3_en = ((blk29000003_r0_live) && (blk29000003_commit[11])) && ((blk29000003_commit[11] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e11_age9_r0]));
wire [10:0] memory_commands_blk29000003_c11_s3_bank3_addr = ((lreg_b29000003_c3_s31_31[capture_b3_c3_s31_row_read_e11_age8_r0] >> 3)) & 11'h7ff;
wire [0:0] memory_commands_blk29000003_c11_s4_bank4_en = ((blk29000003_r0_live) && (blk29000003_commit[11])) && ((blk29000003_commit[11] & lreg_b29000003_c2_s58_58[capture_b3_c2_s58_row_read_e11_age9_r0]));
wire [10:0] memory_commands_blk29000003_c11_s4_bank4_addr = ((lreg_b29000003_c3_s32_32[capture_b3_c3_s32_row_read_e11_age8_r0] >> 3)) & 11'h7ff;
wire [0:0] memory_commands_operator0_m1_p0_b1_p0_en = (rr_f46_i0_bank_1_p0_en && operator0_body_p2_0_active);
wire [0:0] memory_commands_operator0_m2_p0_b2_p0_en = (rr_f46_i0_bank_2_p0_en && operator0_body_p2_0_active);
wire [0:0] memory_commands_operator0_m3_p0_b3_p0_en = (rr_f46_i0_bank_3_p0_en && operator0_body_p2_0_active);
wire [0:0] memory_commands_operator0_m4_p0_b4_p0_en = (rr_f46_i0_bank_4_p0_en && operator0_body_p2_0_active);
wire [0:0] memory_commands_operator0_m5_p0_b5_p0_en = (rr_f46_i0_bank_5_p0_en && operator0_body_p2_0_active);
wire [0:0] memory_commands_operator0_m6_p0_b6_p0_en = (rr_f46_i0_bank_6_p0_en && operator0_body_p2_0_active);
wire [0:0] memory_commands_operator0_m7_p0_b7_p0_en = (rr_f46_i0_bank_7_p0_en && operator0_body_p2_0_active);
wire [0:0] memory_commands_operator0_m8_p0_b8_p0_en = (rr_f46_i0_bank_8_p0_en && operator0_body_p2_0_active);
wire [10:0] memory_commands_bank1_p0_address_group1_0_value = (memory_commands_blk29000003_c2_s10_bank1_en ? memory_commands_blk29000003_c2_s10_bank1_addr : memory_commands_blk29000003_c2_s63_bank1_addr);
wire [0:0] memory_commands_bank1_p0_address_group1_0_valid = (memory_commands_blk29000003_c2_s10_bank1_en | memory_commands_blk29000003_c2_s63_bank1_en);
wire [10:0] memory_commands_bank1_p0_address_0_value = (blk29000003_r0_c6_selected ? memory_commands_blk29000003_c6_s3_bank1_addr : memory_commands_bank1_p0_address_group1_0_value);
wire [0:0] memory_commands_bank1_p0_address_0_valid = (blk29000003_r0_c6_selected | blk29000003_r0_c2_selected);
wire [10:0] memory_commands_bank1_p0_address_1_value = (blk29000003_r0_c9_selected ? memory_commands_blk29000003_c9_s0_bank1_addr : memory_commands_blk29000003_c4_s1_bank1_addr);
wire [0:0] memory_commands_bank1_p0_address_1_valid = (blk29000003_r0_c9_selected | blk29000003_r0_c4_selected);
wire [10:0] memory_commands_bank1_p0_address_2_value = (blk29000003_r0_c11_selected ? memory_commands_blk29000003_c11_s1_bank1_addr : rr_f46_i0_bank_1_p0_addr);
wire [10:0] memory_commands_bank1_p0_address_3_value = (memory_commands_bank1_p0_address_0_valid ? memory_commands_bank1_p0_address_0_value : memory_commands_bank1_p0_address_1_value);
wire [0:0] memory_commands_bank1_p0_address_3_valid = (memory_commands_bank1_p0_address_0_valid | memory_commands_bank1_p0_address_1_valid);
wire [10:0] memory_commands_bank1_p0_address_4_value = (memory_commands_bank1_p0_address_3_valid ? memory_commands_bank1_p0_address_3_value : memory_commands_bank1_p0_address_2_value);
wire [7:0] memory_commands_bank1_p0_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s63_payload_use_e2 : store_b3_c9_s0_payload_use_e9);
wire [0:0] memory_commands_bank1_p0_data_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [7:0] memory_commands_bank1_p0_data_1_value = (blk29000003_r0_c11_selected ? store_b3_c11_s1_payload_use_e11 : rr_f46_i0_bank_1_p0_wdata);
wire [7:0] memory_commands_bank1_p0_data_2_value = (memory_commands_bank1_p0_data_0_valid ? memory_commands_bank1_p0_data_0_value : memory_commands_bank1_p0_data_1_value);
wire [0:0] memory_commands_bank1_p0_en = (((((memory_commands_blk29000003_c6_s3_bank1_en | memory_commands_bank1_p0_address_group1_0_valid) | memory_commands_blk29000003_c9_s0_bank1_en) | memory_commands_blk29000003_c4_s1_bank1_en) | memory_commands_blk29000003_c11_s1_bank1_en) | memory_commands_operator0_m1_p0_b1_p0_en);
wire [0:0] memory_commands_bank1_p0_we = (((memory_commands_blk29000003_c2_s63_bank1_en | memory_commands_blk29000003_c9_s0_bank1_en) | memory_commands_blk29000003_c11_s1_bank1_en) | memory_commands_operator0_m1_p0_b1_p0_en);
wire [10:0] memory_commands_bank1_p1_address_group0_0_value = (memory_commands_blk29000003_c2_s27_bank1_en ? memory_commands_blk29000003_c2_s27_bank1_addr : memory_commands_blk29000003_c2_s83_bank1_addr);
wire [0:0] memory_commands_bank1_p1_address_group0_0_valid = (memory_commands_blk29000003_c2_s27_bank1_en | memory_commands_blk29000003_c2_s83_bank1_en);
wire [10:0] memory_commands_bank1_p1_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_bank1_p1_address_group0_0_value : memory_commands_blk29000003_c9_s7_bank1_addr);
wire [0:0] memory_commands_bank1_p1_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank1_p1_address_1_value = (memory_commands_bank1_p1_address_0_valid ? memory_commands_bank1_p1_address_0_value : memory_commands_blk29000003_c4_s15_bank1_addr);
wire [7:0] memory_commands_bank1_p1_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s83_payload_use_e2 : store_b3_c9_s7_payload_use_e9);
wire [0:0] memory_commands_bank1_p1_en = ((memory_commands_bank1_p1_address_group0_0_valid | memory_commands_blk29000003_c9_s7_bank1_en) | memory_commands_blk29000003_c4_s15_bank1_en);
wire [0:0] memory_commands_bank1_p1_we = (memory_commands_blk29000003_c2_s83_bank1_en | memory_commands_blk29000003_c9_s7_bank1_en);
wire [10:0] memory_commands_bank2_p0_address_group1_0_value = (memory_commands_blk29000003_c2_s13_bank2_en ? memory_commands_blk29000003_c2_s13_bank2_addr : memory_commands_blk29000003_c2_s66_bank2_addr);
wire [0:0] memory_commands_bank2_p0_address_group1_0_valid = (memory_commands_blk29000003_c2_s13_bank2_en | memory_commands_blk29000003_c2_s66_bank2_en);
wire [10:0] memory_commands_bank2_p0_address_0_value = (blk29000003_r0_c6_selected ? memory_commands_blk29000003_c6_s5_bank2_addr : memory_commands_bank2_p0_address_group1_0_value);
wire [0:0] memory_commands_bank2_p0_address_0_valid = (blk29000003_r0_c6_selected | blk29000003_r0_c2_selected);
wire [10:0] memory_commands_bank2_p0_address_1_value = (blk29000003_r0_c9_selected ? memory_commands_blk29000003_c9_s1_bank2_addr : memory_commands_blk29000003_c4_s3_bank2_addr);
wire [0:0] memory_commands_bank2_p0_address_1_valid = (blk29000003_r0_c9_selected | blk29000003_r0_c4_selected);
wire [10:0] memory_commands_bank2_p0_address_2_value = (blk29000003_r0_c11_selected ? memory_commands_blk29000003_c11_s2_bank2_addr : rr_f46_i0_bank_2_p0_addr);
wire [10:0] memory_commands_bank2_p0_address_3_value = (memory_commands_bank2_p0_address_0_valid ? memory_commands_bank2_p0_address_0_value : memory_commands_bank2_p0_address_1_value);
wire [0:0] memory_commands_bank2_p0_address_3_valid = (memory_commands_bank2_p0_address_0_valid | memory_commands_bank2_p0_address_1_valid);
wire [10:0] memory_commands_bank2_p0_address_4_value = (memory_commands_bank2_p0_address_3_valid ? memory_commands_bank2_p0_address_3_value : memory_commands_bank2_p0_address_2_value);
wire [7:0] memory_commands_bank2_p0_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s66_payload_use_e2 : store_b3_c9_s1_payload_use_e9);
wire [0:0] memory_commands_bank2_p0_data_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [7:0] memory_commands_bank2_p0_data_1_value = (blk29000003_r0_c11_selected ? store_b3_c11_s2_payload_use_e11 : rr_f46_i0_bank_2_p0_wdata);
wire [7:0] memory_commands_bank2_p0_data_2_value = (memory_commands_bank2_p0_data_0_valid ? memory_commands_bank2_p0_data_0_value : memory_commands_bank2_p0_data_1_value);
wire [0:0] memory_commands_bank2_p0_en = (((((memory_commands_blk29000003_c6_s5_bank2_en | memory_commands_bank2_p0_address_group1_0_valid) | memory_commands_blk29000003_c9_s1_bank2_en) | memory_commands_blk29000003_c4_s3_bank2_en) | memory_commands_blk29000003_c11_s2_bank2_en) | memory_commands_operator0_m2_p0_b2_p0_en);
wire [0:0] memory_commands_bank2_p0_we = (((memory_commands_blk29000003_c2_s66_bank2_en | memory_commands_blk29000003_c9_s1_bank2_en) | memory_commands_blk29000003_c11_s2_bank2_en) | memory_commands_operator0_m2_p0_b2_p0_en);
wire [10:0] memory_commands_bank2_p1_address_group0_0_value = (memory_commands_blk29000003_c2_s29_bank2_en ? memory_commands_blk29000003_c2_s29_bank2_addr : memory_commands_blk29000003_c2_s86_bank2_addr);
wire [0:0] memory_commands_bank2_p1_address_group0_0_valid = (memory_commands_blk29000003_c2_s29_bank2_en | memory_commands_blk29000003_c2_s86_bank2_en);
wire [10:0] memory_commands_bank2_p1_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_bank2_p1_address_group0_0_value : memory_commands_blk29000003_c9_s8_bank2_addr);
wire [0:0] memory_commands_bank2_p1_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank2_p1_address_1_value = (memory_commands_bank2_p1_address_0_valid ? memory_commands_bank2_p1_address_0_value : memory_commands_blk29000003_c4_s17_bank2_addr);
wire [7:0] memory_commands_bank2_p1_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s86_payload_use_e2 : store_b3_c9_s8_payload_use_e9);
wire [0:0] memory_commands_bank2_p1_en = ((memory_commands_bank2_p1_address_group0_0_valid | memory_commands_blk29000003_c9_s8_bank2_en) | memory_commands_blk29000003_c4_s17_bank2_en);
wire [0:0] memory_commands_bank2_p1_we = (memory_commands_blk29000003_c2_s86_bank2_en | memory_commands_blk29000003_c9_s8_bank2_en);
wire [10:0] memory_commands_bank3_p0_address_group1_0_value = (memory_commands_blk29000003_c2_s15_bank3_en ? memory_commands_blk29000003_c2_s15_bank3_addr : memory_commands_blk29000003_c2_s69_bank3_addr);
wire [0:0] memory_commands_bank3_p0_address_group1_0_valid = (memory_commands_blk29000003_c2_s15_bank3_en | memory_commands_blk29000003_c2_s69_bank3_en);
wire [10:0] memory_commands_bank3_p0_address_0_value = (blk29000003_r0_c6_selected ? memory_commands_blk29000003_c6_s7_bank3_addr : memory_commands_bank3_p0_address_group1_0_value);
wire [0:0] memory_commands_bank3_p0_address_0_valid = (blk29000003_r0_c6_selected | blk29000003_r0_c2_selected);
wire [10:0] memory_commands_bank3_p0_address_1_value = (blk29000003_r0_c9_selected ? memory_commands_blk29000003_c9_s2_bank3_addr : memory_commands_blk29000003_c4_s5_bank3_addr);
wire [0:0] memory_commands_bank3_p0_address_1_valid = (blk29000003_r0_c9_selected | blk29000003_r0_c4_selected);
wire [10:0] memory_commands_bank3_p0_address_2_value = (blk29000003_r0_c11_selected ? memory_commands_blk29000003_c11_s3_bank3_addr : rr_f46_i0_bank_3_p0_addr);
wire [10:0] memory_commands_bank3_p0_address_3_value = (memory_commands_bank3_p0_address_0_valid ? memory_commands_bank3_p0_address_0_value : memory_commands_bank3_p0_address_1_value);
wire [0:0] memory_commands_bank3_p0_address_3_valid = (memory_commands_bank3_p0_address_0_valid | memory_commands_bank3_p0_address_1_valid);
wire [10:0] memory_commands_bank3_p0_address_4_value = (memory_commands_bank3_p0_address_3_valid ? memory_commands_bank3_p0_address_3_value : memory_commands_bank3_p0_address_2_value);
wire [7:0] memory_commands_bank3_p0_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s69_payload_use_e2 : store_b3_c9_s2_payload_use_e9);
wire [0:0] memory_commands_bank3_p0_data_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [7:0] memory_commands_bank3_p0_data_1_value = (blk29000003_r0_c11_selected ? store_b3_c11_s3_payload_use_e11 : rr_f46_i0_bank_3_p0_wdata);
wire [7:0] memory_commands_bank3_p0_data_2_value = (memory_commands_bank3_p0_data_0_valid ? memory_commands_bank3_p0_data_0_value : memory_commands_bank3_p0_data_1_value);
wire [0:0] memory_commands_bank3_p0_en = (((((memory_commands_blk29000003_c6_s7_bank3_en | memory_commands_bank3_p0_address_group1_0_valid) | memory_commands_blk29000003_c9_s2_bank3_en) | memory_commands_blk29000003_c4_s5_bank3_en) | memory_commands_blk29000003_c11_s3_bank3_en) | memory_commands_operator0_m3_p0_b3_p0_en);
wire [0:0] memory_commands_bank3_p0_we = (((memory_commands_blk29000003_c2_s69_bank3_en | memory_commands_blk29000003_c9_s2_bank3_en) | memory_commands_blk29000003_c11_s3_bank3_en) | memory_commands_operator0_m3_p0_b3_p0_en);
wire [10:0] memory_commands_bank3_p1_address_group0_0_value = (memory_commands_blk29000003_c2_s31_bank3_en ? memory_commands_blk29000003_c2_s31_bank3_addr : memory_commands_blk29000003_c2_s89_bank3_addr);
wire [0:0] memory_commands_bank3_p1_address_group0_0_valid = (memory_commands_blk29000003_c2_s31_bank3_en | memory_commands_blk29000003_c2_s89_bank3_en);
wire [10:0] memory_commands_bank3_p1_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_bank3_p1_address_group0_0_value : memory_commands_blk29000003_c9_s9_bank3_addr);
wire [0:0] memory_commands_bank3_p1_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank3_p1_address_1_value = (memory_commands_bank3_p1_address_0_valid ? memory_commands_bank3_p1_address_0_value : memory_commands_blk29000003_c4_s19_bank3_addr);
wire [7:0] memory_commands_bank3_p1_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s89_payload_use_e2 : store_b3_c9_s9_payload_use_e9);
wire [0:0] memory_commands_bank3_p1_en = ((memory_commands_bank3_p1_address_group0_0_valid | memory_commands_blk29000003_c9_s9_bank3_en) | memory_commands_blk29000003_c4_s19_bank3_en);
wire [0:0] memory_commands_bank3_p1_we = (memory_commands_blk29000003_c2_s89_bank3_en | memory_commands_blk29000003_c9_s9_bank3_en);
wire [10:0] memory_commands_bank4_p0_address_group1_0_value = (memory_commands_blk29000003_c2_s17_bank4_en ? memory_commands_blk29000003_c2_s17_bank4_addr : memory_commands_blk29000003_c2_s71_bank4_addr);
wire [0:0] memory_commands_bank4_p0_address_group1_0_valid = (memory_commands_blk29000003_c2_s17_bank4_en | memory_commands_blk29000003_c2_s71_bank4_en);
wire [10:0] memory_commands_bank4_p0_address_0_value = (blk29000003_r0_c6_selected ? memory_commands_blk29000003_c6_s9_bank4_addr : memory_commands_bank4_p0_address_group1_0_value);
wire [0:0] memory_commands_bank4_p0_address_0_valid = (blk29000003_r0_c6_selected | blk29000003_r0_c2_selected);
wire [10:0] memory_commands_bank4_p0_address_1_value = (blk29000003_r0_c9_selected ? memory_commands_blk29000003_c9_s3_bank4_addr : memory_commands_blk29000003_c4_s7_bank4_addr);
wire [0:0] memory_commands_bank4_p0_address_1_valid = (blk29000003_r0_c9_selected | blk29000003_r0_c4_selected);
wire [10:0] memory_commands_bank4_p0_address_2_value = (blk29000003_r0_c11_selected ? memory_commands_blk29000003_c11_s4_bank4_addr : rr_f46_i0_bank_4_p0_addr);
wire [10:0] memory_commands_bank4_p0_address_3_value = (memory_commands_bank4_p0_address_0_valid ? memory_commands_bank4_p0_address_0_value : memory_commands_bank4_p0_address_1_value);
wire [0:0] memory_commands_bank4_p0_address_3_valid = (memory_commands_bank4_p0_address_0_valid | memory_commands_bank4_p0_address_1_valid);
wire [10:0] memory_commands_bank4_p0_address_4_value = (memory_commands_bank4_p0_address_3_valid ? memory_commands_bank4_p0_address_3_value : memory_commands_bank4_p0_address_2_value);
wire [7:0] memory_commands_bank4_p0_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s71_payload_use_e2 : store_b3_c9_s3_payload_use_e9);
wire [0:0] memory_commands_bank4_p0_data_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [7:0] memory_commands_bank4_p0_data_1_value = (blk29000003_r0_c11_selected ? store_b3_c11_s4_payload_use_e11 : rr_f46_i0_bank_4_p0_wdata);
wire [7:0] memory_commands_bank4_p0_data_2_value = (memory_commands_bank4_p0_data_0_valid ? memory_commands_bank4_p0_data_0_value : memory_commands_bank4_p0_data_1_value);
wire [0:0] memory_commands_bank4_p0_en = (((((memory_commands_blk29000003_c6_s9_bank4_en | memory_commands_bank4_p0_address_group1_0_valid) | memory_commands_blk29000003_c9_s3_bank4_en) | memory_commands_blk29000003_c4_s7_bank4_en) | memory_commands_blk29000003_c11_s4_bank4_en) | memory_commands_operator0_m4_p0_b4_p0_en);
wire [0:0] memory_commands_bank4_p0_we = (((memory_commands_blk29000003_c2_s71_bank4_en | memory_commands_blk29000003_c9_s3_bank4_en) | memory_commands_blk29000003_c11_s4_bank4_en) | memory_commands_operator0_m4_p0_b4_p0_en);
wire [10:0] memory_commands_bank4_p1_address_group0_0_value = (memory_commands_blk29000003_c2_s33_bank4_en ? memory_commands_blk29000003_c2_s33_bank4_addr : memory_commands_blk29000003_c2_s91_bank4_addr);
wire [0:0] memory_commands_bank4_p1_address_group0_0_valid = (memory_commands_blk29000003_c2_s33_bank4_en | memory_commands_blk29000003_c2_s91_bank4_en);
wire [10:0] memory_commands_bank4_p1_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_bank4_p1_address_group0_0_value : memory_commands_blk29000003_c9_s10_bank4_addr);
wire [0:0] memory_commands_bank4_p1_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank4_p1_address_1_value = (memory_commands_bank4_p1_address_0_valid ? memory_commands_bank4_p1_address_0_value : memory_commands_blk29000003_c4_s21_bank4_addr);
wire [7:0] memory_commands_bank4_p1_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s91_payload_use_e2 : store_b3_c9_s10_payload_use_e9);
wire [0:0] memory_commands_bank4_p1_en = ((memory_commands_bank4_p1_address_group0_0_valid | memory_commands_blk29000003_c9_s10_bank4_en) | memory_commands_blk29000003_c4_s21_bank4_en);
wire [0:0] memory_commands_bank4_p1_we = (memory_commands_blk29000003_c2_s91_bank4_en | memory_commands_blk29000003_c9_s10_bank4_en);
wire [10:0] memory_commands_bank5_p0_address_group1_0_value = (memory_commands_blk29000003_c2_s19_bank5_en ? memory_commands_blk29000003_c2_s19_bank5_addr : memory_commands_blk29000003_c2_s59_bank5_addr);
wire [0:0] memory_commands_bank5_p0_address_group1_0_valid = (memory_commands_blk29000003_c2_s19_bank5_en | memory_commands_blk29000003_c2_s59_bank5_en);
wire [10:0] memory_commands_bank5_p0_address_group2_0_value = (memory_commands_blk29000003_c3_s10_bank5_en ? memory_commands_blk29000003_c3_s10_bank5_addr : memory_commands_blk29000003_c3_s36_bank5_addr);
wire [0:0] memory_commands_bank5_p0_address_group2_0_valid = (memory_commands_blk29000003_c3_s10_bank5_en | memory_commands_blk29000003_c3_s36_bank5_en);
wire [10:0] memory_commands_bank5_p0_address_0_value = (blk29000003_r0_c6_selected ? memory_commands_blk29000003_c6_s1_bank5_addr : memory_commands_bank5_p0_address_group1_0_value);
wire [0:0] memory_commands_bank5_p0_address_0_valid = (blk29000003_r0_c6_selected | blk29000003_r0_c2_selected);
wire [10:0] memory_commands_bank5_p0_address_1_value = (blk29000003_r0_c3_selected ? memory_commands_bank5_p0_address_group2_0_value : memory_commands_blk29000003_c4_s23_bank5_addr);
wire [0:0] memory_commands_bank5_p0_address_1_valid = (blk29000003_r0_c3_selected | blk29000003_r0_c4_selected);
wire [10:0] memory_commands_bank5_p0_address_2_value = (blk29000003_r0_c11_selected ? memory_commands_blk29000003_c11_s0_bank5_addr : rr_f46_i0_bank_5_p0_addr);
wire [10:0] memory_commands_bank5_p0_address_3_value = (memory_commands_bank5_p0_address_0_valid ? memory_commands_bank5_p0_address_0_value : memory_commands_bank5_p0_address_1_value);
wire [0:0] memory_commands_bank5_p0_address_3_valid = (memory_commands_bank5_p0_address_0_valid | memory_commands_bank5_p0_address_1_valid);
wire [10:0] memory_commands_bank5_p0_address_4_value = (memory_commands_bank5_p0_address_3_valid ? memory_commands_bank5_p0_address_3_value : memory_commands_bank5_p0_address_2_value);
wire [7:0] memory_commands_bank5_p0_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s59_payload_use_e2 : store_b3_c3_s36_payload_use_e3);
wire [0:0] memory_commands_bank5_p0_data_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c3_selected);
wire [7:0] memory_commands_bank5_p0_data_1_value = (blk29000003_r0_c11_selected ? store_b3_c11_s0_payload_use_e11 : rr_f46_i0_bank_5_p0_wdata);
wire [7:0] memory_commands_bank5_p0_data_2_value = (memory_commands_bank5_p0_data_0_valid ? memory_commands_bank5_p0_data_0_value : memory_commands_bank5_p0_data_1_value);
wire [0:0] memory_commands_bank5_p0_en = (((((memory_commands_blk29000003_c6_s1_bank5_en | memory_commands_bank5_p0_address_group1_0_valid) | memory_commands_bank5_p0_address_group2_0_valid) | memory_commands_blk29000003_c4_s23_bank5_en) | memory_commands_blk29000003_c11_s0_bank5_en) | memory_commands_operator0_m5_p0_b5_p0_en);
wire [0:0] memory_commands_bank5_p0_we = (((memory_commands_blk29000003_c2_s59_bank5_en | memory_commands_blk29000003_c3_s36_bank5_en) | memory_commands_blk29000003_c11_s0_bank5_en) | memory_commands_operator0_m5_p0_b5_p0_en);
wire [10:0] memory_commands_bank5_p1_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_blk29000003_c2_s73_bank5_addr : memory_commands_blk29000003_c9_s11_bank5_addr);
wire [0:0] memory_commands_bank5_p1_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank5_p1_address_1_value = (memory_commands_bank5_p1_address_0_valid ? memory_commands_bank5_p1_address_0_value : memory_commands_blk29000003_c4_s31_bank5_addr);
wire [7:0] memory_commands_bank5_p1_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s73_payload_use_e2 : store_b3_c9_s11_payload_use_e9);
wire [0:0] memory_commands_bank5_p1_en = ((memory_commands_blk29000003_c2_s73_bank5_en | memory_commands_blk29000003_c9_s11_bank5_en) | memory_commands_blk29000003_c4_s31_bank5_en);
wire [0:0] memory_commands_bank5_p1_we = (memory_commands_blk29000003_c2_s73_bank5_en | memory_commands_blk29000003_c9_s11_bank5_en);
wire [10:0] memory_commands_bank6_p0_address_group0_0_value = (memory_commands_blk29000003_c2_s21_bank6_en ? memory_commands_blk29000003_c2_s21_bank6_addr : memory_commands_blk29000003_c2_s76_bank6_addr);
wire [0:0] memory_commands_bank6_p0_address_group0_0_valid = (memory_commands_blk29000003_c2_s21_bank6_en | memory_commands_blk29000003_c2_s76_bank6_en);
wire [10:0] memory_commands_bank6_p0_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_bank6_p0_address_group0_0_value : memory_commands_blk29000003_c9_s4_bank6_addr);
wire [0:0] memory_commands_bank6_p0_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank6_p0_address_1_value = (blk29000003_r0_c4_selected ? memory_commands_blk29000003_c4_s9_bank6_addr : rr_f46_i0_bank_6_p0_addr);
wire [10:0] memory_commands_bank6_p0_address_2_value = (memory_commands_bank6_p0_address_0_valid ? memory_commands_bank6_p0_address_0_value : memory_commands_bank6_p0_address_1_value);
wire [7:0] memory_commands_bank6_p0_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s76_payload_use_e2 : store_b3_c9_s4_payload_use_e9);
wire [0:0] memory_commands_bank6_p0_data_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [7:0] memory_commands_bank6_p0_data_1_value = (memory_commands_bank6_p0_data_0_valid ? memory_commands_bank6_p0_data_0_value : rr_f46_i0_bank_6_p0_wdata);
wire [0:0] memory_commands_bank6_p0_en = (((memory_commands_bank6_p0_address_group0_0_valid | memory_commands_blk29000003_c9_s4_bank6_en) | memory_commands_blk29000003_c4_s9_bank6_en) | memory_commands_operator0_m6_p0_b6_p0_en);
wire [0:0] memory_commands_bank6_p0_we = ((memory_commands_blk29000003_c2_s76_bank6_en | memory_commands_blk29000003_c9_s4_bank6_en) | memory_commands_operator0_m6_p0_b6_p0_en);
wire [10:0] memory_commands_bank6_p1_address_group0_0_value = (memory_commands_blk29000003_c2_s35_bank6_en ? memory_commands_blk29000003_c2_s35_bank6_addr : memory_commands_blk29000003_c2_s94_bank6_addr);
wire [0:0] memory_commands_bank6_p1_address_group0_0_valid = (memory_commands_blk29000003_c2_s35_bank6_en | memory_commands_blk29000003_c2_s94_bank6_en);
wire [10:0] memory_commands_bank6_p1_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_bank6_p1_address_group0_0_value : memory_commands_blk29000003_c9_s12_bank6_addr);
wire [0:0] memory_commands_bank6_p1_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank6_p1_address_1_value = (memory_commands_bank6_p1_address_0_valid ? memory_commands_bank6_p1_address_0_value : memory_commands_blk29000003_c4_s25_bank6_addr);
wire [7:0] memory_commands_bank6_p1_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s94_payload_use_e2 : store_b3_c9_s12_payload_use_e9);
wire [0:0] memory_commands_bank6_p1_en = ((memory_commands_bank6_p1_address_group0_0_valid | memory_commands_blk29000003_c9_s12_bank6_en) | memory_commands_blk29000003_c4_s25_bank6_en);
wire [0:0] memory_commands_bank6_p1_we = (memory_commands_blk29000003_c2_s94_bank6_en | memory_commands_blk29000003_c9_s12_bank6_en);
wire [10:0] memory_commands_bank7_p0_address_group0_0_value = (memory_commands_blk29000003_c2_s23_bank7_en ? memory_commands_blk29000003_c2_s23_bank7_addr : memory_commands_blk29000003_c2_s79_bank7_addr);
wire [0:0] memory_commands_bank7_p0_address_group0_0_valid = (memory_commands_blk29000003_c2_s23_bank7_en | memory_commands_blk29000003_c2_s79_bank7_en);
wire [10:0] memory_commands_bank7_p0_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_bank7_p0_address_group0_0_value : memory_commands_blk29000003_c9_s5_bank7_addr);
wire [0:0] memory_commands_bank7_p0_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank7_p0_address_1_value = (blk29000003_r0_c4_selected ? memory_commands_blk29000003_c4_s11_bank7_addr : rr_f46_i0_bank_7_p0_addr);
wire [10:0] memory_commands_bank7_p0_address_2_value = (memory_commands_bank7_p0_address_0_valid ? memory_commands_bank7_p0_address_0_value : memory_commands_bank7_p0_address_1_value);
wire [7:0] memory_commands_bank7_p0_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s79_payload_use_e2 : store_b3_c9_s5_payload_use_e9);
wire [0:0] memory_commands_bank7_p0_data_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [7:0] memory_commands_bank7_p0_data_1_value = (memory_commands_bank7_p0_data_0_valid ? memory_commands_bank7_p0_data_0_value : rr_f46_i0_bank_7_p0_wdata);
wire [0:0] memory_commands_bank7_p0_en = (((memory_commands_bank7_p0_address_group0_0_valid | memory_commands_blk29000003_c9_s5_bank7_en) | memory_commands_blk29000003_c4_s11_bank7_en) | memory_commands_operator0_m7_p0_b7_p0_en);
wire [0:0] memory_commands_bank7_p0_we = ((memory_commands_blk29000003_c2_s79_bank7_en | memory_commands_blk29000003_c9_s5_bank7_en) | memory_commands_operator0_m7_p0_b7_p0_en);
wire [10:0] memory_commands_bank7_p1_address_group0_0_value = (memory_commands_blk29000003_c2_s37_bank7_en ? memory_commands_blk29000003_c2_s37_bank7_addr : memory_commands_blk29000003_c2_s97_bank7_addr);
wire [0:0] memory_commands_bank7_p1_address_group0_0_valid = (memory_commands_blk29000003_c2_s37_bank7_en | memory_commands_blk29000003_c2_s97_bank7_en);
wire [10:0] memory_commands_bank7_p1_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_bank7_p1_address_group0_0_value : memory_commands_blk29000003_c9_s13_bank7_addr);
wire [0:0] memory_commands_bank7_p1_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank7_p1_address_1_value = (memory_commands_bank7_p1_address_0_valid ? memory_commands_bank7_p1_address_0_value : memory_commands_blk29000003_c4_s27_bank7_addr);
wire [7:0] memory_commands_bank7_p1_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s97_payload_use_e2 : store_b3_c9_s13_payload_use_e9);
wire [0:0] memory_commands_bank7_p1_en = ((memory_commands_bank7_p1_address_group0_0_valid | memory_commands_blk29000003_c9_s13_bank7_en) | memory_commands_blk29000003_c4_s27_bank7_en);
wire [0:0] memory_commands_bank7_p1_we = (memory_commands_blk29000003_c2_s97_bank7_en | memory_commands_blk29000003_c9_s13_bank7_en);
wire [10:0] memory_commands_bank8_p0_address_group0_0_value = (memory_commands_blk29000003_c2_s25_bank8_en ? memory_commands_blk29000003_c2_s25_bank8_addr : memory_commands_blk29000003_c2_s81_bank8_addr);
wire [0:0] memory_commands_bank8_p0_address_group0_0_valid = (memory_commands_blk29000003_c2_s25_bank8_en | memory_commands_blk29000003_c2_s81_bank8_en);
wire [10:0] memory_commands_bank8_p0_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_bank8_p0_address_group0_0_value : memory_commands_blk29000003_c9_s6_bank8_addr);
wire [0:0] memory_commands_bank8_p0_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank8_p0_address_1_value = (blk29000003_r0_c4_selected ? memory_commands_blk29000003_c4_s13_bank8_addr : rr_f46_i0_bank_8_p0_addr);
wire [10:0] memory_commands_bank8_p0_address_2_value = (memory_commands_bank8_p0_address_0_valid ? memory_commands_bank8_p0_address_0_value : memory_commands_bank8_p0_address_1_value);
wire [7:0] memory_commands_bank8_p0_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s81_payload_use_e2 : store_b3_c9_s6_payload_use_e9);
wire [0:0] memory_commands_bank8_p0_data_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [7:0] memory_commands_bank8_p0_data_1_value = (memory_commands_bank8_p0_data_0_valid ? memory_commands_bank8_p0_data_0_value : rr_f46_i0_bank_8_p0_wdata);
wire [0:0] memory_commands_bank8_p0_en = (((memory_commands_bank8_p0_address_group0_0_valid | memory_commands_blk29000003_c9_s6_bank8_en) | memory_commands_blk29000003_c4_s13_bank8_en) | memory_commands_operator0_m8_p0_b8_p0_en);
wire [0:0] memory_commands_bank8_p0_we = ((memory_commands_blk29000003_c2_s81_bank8_en | memory_commands_blk29000003_c9_s6_bank8_en) | memory_commands_operator0_m8_p0_b8_p0_en);
wire [10:0] memory_commands_bank8_p1_address_group0_0_value = (memory_commands_blk29000003_c2_s39_bank8_en ? memory_commands_blk29000003_c2_s39_bank8_addr : memory_commands_blk29000003_c2_s99_bank8_addr);
wire [0:0] memory_commands_bank8_p1_address_group0_0_valid = (memory_commands_blk29000003_c2_s39_bank8_en | memory_commands_blk29000003_c2_s99_bank8_en);
wire [10:0] memory_commands_bank8_p1_address_0_value = (blk29000003_r0_c2_selected ? memory_commands_bank8_p1_address_group0_0_value : memory_commands_blk29000003_c9_s14_bank8_addr);
wire [0:0] memory_commands_bank8_p1_address_0_valid = (blk29000003_r0_c2_selected | blk29000003_r0_c9_selected);
wire [10:0] memory_commands_bank8_p1_address_1_value = (memory_commands_bank8_p1_address_0_valid ? memory_commands_bank8_p1_address_0_value : memory_commands_blk29000003_c4_s29_bank8_addr);
wire [7:0] memory_commands_bank8_p1_data_0_value = (blk29000003_r0_c2_selected ? store_b3_c2_s99_payload_use_e2 : store_b3_c9_s14_payload_use_e9);
wire [0:0] memory_commands_bank8_p1_en = ((memory_commands_bank8_p1_address_group0_0_valid | memory_commands_blk29000003_c9_s14_bank8_en) | memory_commands_blk29000003_c4_s29_bank8_en);
wire [0:0] memory_commands_bank8_p1_we = (memory_commands_blk29000003_c2_s99_bank8_en | memory_commands_blk29000003_c9_s14_bank8_en);
assign bank_1_p0_en = memory_commands_bank1_p0_en;
assign bank_1_p0_we = memory_commands_bank1_p0_we;
assign bank_1_p0_addr = memory_commands_bank1_p0_address_4_value;
assign bank_1_p0_wdata = memory_commands_bank1_p0_data_2_value;
assign bank_1_p1_en = memory_commands_bank1_p1_en;
assign bank_1_p1_we = memory_commands_bank1_p1_we;
assign bank_1_p1_addr = memory_commands_bank1_p1_address_1_value;
assign bank_1_p1_wdata = memory_commands_bank1_p1_data_0_value;
assign bank_2_p0_en = memory_commands_bank2_p0_en;
assign bank_2_p0_we = memory_commands_bank2_p0_we;
assign bank_2_p0_addr = memory_commands_bank2_p0_address_4_value;
assign bank_2_p0_wdata = memory_commands_bank2_p0_data_2_value;
assign bank_2_p1_en = memory_commands_bank2_p1_en;
assign bank_2_p1_we = memory_commands_bank2_p1_we;
assign bank_2_p1_addr = memory_commands_bank2_p1_address_1_value;
assign bank_2_p1_wdata = memory_commands_bank2_p1_data_0_value;
assign bank_3_p0_en = memory_commands_bank3_p0_en;
assign bank_3_p0_we = memory_commands_bank3_p0_we;
assign bank_3_p0_addr = memory_commands_bank3_p0_address_4_value;
assign bank_3_p0_wdata = memory_commands_bank3_p0_data_2_value;
assign bank_3_p1_en = memory_commands_bank3_p1_en;
assign bank_3_p1_we = memory_commands_bank3_p1_we;
assign bank_3_p1_addr = memory_commands_bank3_p1_address_1_value;
assign bank_3_p1_wdata = memory_commands_bank3_p1_data_0_value;
assign bank_4_p0_en = memory_commands_bank4_p0_en;
assign bank_4_p0_we = memory_commands_bank4_p0_we;
assign bank_4_p0_addr = memory_commands_bank4_p0_address_4_value;
assign bank_4_p0_wdata = memory_commands_bank4_p0_data_2_value;
assign bank_4_p1_en = memory_commands_bank4_p1_en;
assign bank_4_p1_we = memory_commands_bank4_p1_we;
assign bank_4_p1_addr = memory_commands_bank4_p1_address_1_value;
assign bank_4_p1_wdata = memory_commands_bank4_p1_data_0_value;
assign bank_5_p0_en = memory_commands_bank5_p0_en;
assign bank_5_p0_we = memory_commands_bank5_p0_we;
assign bank_5_p0_addr = memory_commands_bank5_p0_address_4_value;
assign bank_5_p0_wdata = memory_commands_bank5_p0_data_2_value;
assign bank_5_p1_en = memory_commands_bank5_p1_en;
assign bank_5_p1_we = memory_commands_bank5_p1_we;
assign bank_5_p1_addr = memory_commands_bank5_p1_address_1_value;
assign bank_5_p1_wdata = memory_commands_bank5_p1_data_0_value;
assign bank_6_p0_en = memory_commands_bank6_p0_en;
assign bank_6_p0_we = memory_commands_bank6_p0_we;
assign bank_6_p0_addr = memory_commands_bank6_p0_address_2_value;
assign bank_6_p0_wdata = memory_commands_bank6_p0_data_1_value;
assign bank_6_p1_en = memory_commands_bank6_p1_en;
assign bank_6_p1_we = memory_commands_bank6_p1_we;
assign bank_6_p1_addr = memory_commands_bank6_p1_address_1_value;
assign bank_6_p1_wdata = memory_commands_bank6_p1_data_0_value;
assign bank_7_p0_en = memory_commands_bank7_p0_en;
assign bank_7_p0_we = memory_commands_bank7_p0_we;
assign bank_7_p0_addr = memory_commands_bank7_p0_address_2_value;
assign bank_7_p0_wdata = memory_commands_bank7_p0_data_1_value;
assign bank_7_p1_en = memory_commands_bank7_p1_en;
assign bank_7_p1_we = memory_commands_bank7_p1_we;
assign bank_7_p1_addr = memory_commands_bank7_p1_address_1_value;
assign bank_7_p1_wdata = memory_commands_bank7_p1_data_0_value;
assign bank_8_p0_en = memory_commands_bank8_p0_en;
assign bank_8_p0_we = memory_commands_bank8_p0_we;
assign bank_8_p0_addr = memory_commands_bank8_p0_address_2_value;
assign bank_8_p0_wdata = memory_commands_bank8_p0_data_1_value;
assign bank_8_p1_en = memory_commands_bank8_p1_en;
assign bank_8_p1_we = memory_commands_bank8_p1_we;
assign bank_8_p1_addr = memory_commands_bank8_p1_address_1_value;
assign bank_8_p1_wdata = memory_commands_bank8_p1_data_0_value;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && (((((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5 >> 3)) & 11'h7ff) !== bank_1_p0_addr) || ((1'b0) !== bank_1_p0_we) || ((1'b0) && (((8'sd0) !== bank_1_p0_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s0_use_e4_exclude_c4_s0 >> 3)) & 11'h7ff) !== bank_1_p0_addr) || ((1'b0) !== bank_1_p0_we) || ((1'b0) && (((8'sd0) !== bank_1_p0_wdata))))))) | ((((((blk29000003_r0_live) && (blk29000003_commit[6])) && ((blk29000003_commit[6] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c6_s2_use_e6_exclude_c6_s2 >> 3)) & 11'h7ff) !== bank_1_p0_addr) || ((1'b0) !== bank_1_p0_we) || ((1'b0) && (((8'sd0) !== bank_1_p0_wdata))))) | (((rr_f46_i0_bank_1_p0_en) && ((operator0_body_p2_0_active))) && (((rr_f46_i0_bank_1_p0_addr) !== bank_1_p0_addr) || ((rr_f46_i0_bank_1_p0_we) !== bank_1_p0_we) || ((rr_f46_i0_bank_1_p0_we) && (((rr_f46_i0_bank_1_p0_wdata) !== bank_1_p0_wdata) || ((rr_f46_i0_bank_1_p0_be) !== 1'd1))))))))) | ((((((memory_commands_blk29000003_c2_s63_bank1_en) && (((memory_commands_blk29000003_c2_s63_bank1_addr) !== bank_1_p0_addr) || ((1'b1) !== bank_1_p0_we) || ((1'b1) && (((store_b3_c2_s63_payload_use_e2) !== bank_1_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s0_bank1_en) && (((memory_commands_blk29000003_c9_s0_bank1_addr) !== bank_1_p0_addr) || ((1'b1) !== bank_1_p0_we) || ((1'b1) && (((store_b3_c9_s0_payload_use_e9) !== bank_1_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk29000003_c11_s1_bank1_en) && (((memory_commands_blk29000003_c11_s1_bank1_addr) !== bank_1_p0_addr) || ((1'b1) !== bank_1_p0_we) || ((1'b1) && (((store_b3_c11_s1_payload_use_e11) !== bank_1_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 1 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s26_use_e2_exclude_c2_s26 >> 3)) & 11'h7ff) !== bank_1_p1_addr) || ((1'b0) !== bank_1_p1_we) || ((1'b0) && (((8'sd0) !== bank_1_p1_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s14_use_e4_exclude_c4_s14 >> 3)) & 11'h7ff) !== bank_1_p1_addr) || ((1'b0) !== bank_1_p1_we) || ((1'b0) && (((8'sd0) !== bank_1_p1_wdata))))))) | ((((memory_commands_blk29000003_c2_s83_bank1_en) && (((memory_commands_blk29000003_c2_s83_bank1_addr) !== bank_1_p1_addr) || ((1'b1) !== bank_1_p1_we) || ((1'b1) && (((store_b3_c2_s83_payload_use_e2) !== bank_1_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s7_bank1_en) && (((memory_commands_blk29000003_c9_s7_bank1_addr) !== bank_1_p1_addr) || ((1'b1) !== bank_1_p1_we) || ((1'b1) && (((store_b3_c9_s7_payload_use_e9) !== bank_1_p1_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 1 port 1 received conflicting scheduled commands");
    if (rst_n && (((((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s12_use_e2_exclude_c2_s12 >> 3)) & 11'h7ff) !== bank_2_p0_addr) || ((1'b0) !== bank_2_p0_we) || ((1'b0) && (((8'sd0) !== bank_2_p0_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s2_use_e4_exclude_c4_s2 >> 3)) & 11'h7ff) !== bank_2_p0_addr) || ((1'b0) !== bank_2_p0_we) || ((1'b0) && (((8'sd0) !== bank_2_p0_wdata))))))) | ((((((blk29000003_r0_live) && (blk29000003_commit[6])) && ((blk29000003_commit[6] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c6_s4_use_e6_exclude_c6_s4 >> 3)) & 11'h7ff) !== bank_2_p0_addr) || ((1'b0) !== bank_2_p0_we) || ((1'b0) && (((8'sd0) !== bank_2_p0_wdata))))) | (((rr_f46_i0_bank_2_p0_en) && ((operator0_body_p2_0_active))) && (((rr_f46_i0_bank_2_p0_addr) !== bank_2_p0_addr) || ((rr_f46_i0_bank_2_p0_we) !== bank_2_p0_we) || ((rr_f46_i0_bank_2_p0_we) && (((rr_f46_i0_bank_2_p0_wdata) !== bank_2_p0_wdata) || ((rr_f46_i0_bank_2_p0_be) !== 1'd1))))))))) | ((((((memory_commands_blk29000003_c2_s66_bank2_en) && (((memory_commands_blk29000003_c2_s66_bank2_addr) !== bank_2_p0_addr) || ((1'b1) !== bank_2_p0_we) || ((1'b1) && (((store_b3_c2_s66_payload_use_e2) !== bank_2_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s1_bank2_en) && (((memory_commands_blk29000003_c9_s1_bank2_addr) !== bank_2_p0_addr) || ((1'b1) !== bank_2_p0_we) || ((1'b1) && (((store_b3_c9_s1_payload_use_e9) !== bank_2_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk29000003_c11_s2_bank2_en) && (((memory_commands_blk29000003_c11_s2_bank2_addr) !== bank_2_p0_addr) || ((1'b1) !== bank_2_p0_we) || ((1'b1) && (((store_b3_c11_s2_payload_use_e11) !== bank_2_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 2 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s28_use_e2_exclude_c2_s28 >> 3)) & 11'h7ff) !== bank_2_p1_addr) || ((1'b0) !== bank_2_p1_we) || ((1'b0) && (((8'sd0) !== bank_2_p1_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s16_use_e4_exclude_c4_s16 >> 3)) & 11'h7ff) !== bank_2_p1_addr) || ((1'b0) !== bank_2_p1_we) || ((1'b0) && (((8'sd0) !== bank_2_p1_wdata))))))) | ((((memory_commands_blk29000003_c2_s86_bank2_en) && (((memory_commands_blk29000003_c2_s86_bank2_addr) !== bank_2_p1_addr) || ((1'b1) !== bank_2_p1_we) || ((1'b1) && (((store_b3_c2_s86_payload_use_e2) !== bank_2_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s8_bank2_en) && (((memory_commands_blk29000003_c9_s8_bank2_addr) !== bank_2_p1_addr) || ((1'b1) !== bank_2_p1_we) || ((1'b1) && (((store_b3_c9_s8_payload_use_e9) !== bank_2_p1_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 2 port 1 received conflicting scheduled commands");
    if (rst_n && (((((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s14_use_e2_exclude_c2_s14 >> 3)) & 11'h7ff) !== bank_3_p0_addr) || ((1'b0) !== bank_3_p0_we) || ((1'b0) && (((8'sd0) !== bank_3_p0_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s4_use_e4_exclude_c4_s4 >> 3)) & 11'h7ff) !== bank_3_p0_addr) || ((1'b0) !== bank_3_p0_we) || ((1'b0) && (((8'sd0) !== bank_3_p0_wdata))))))) | ((((((blk29000003_r0_live) && (blk29000003_commit[6])) && ((blk29000003_commit[6] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c6_s6_use_e6_exclude_c6_s6 >> 3)) & 11'h7ff) !== bank_3_p0_addr) || ((1'b0) !== bank_3_p0_we) || ((1'b0) && (((8'sd0) !== bank_3_p0_wdata))))) | (((rr_f46_i0_bank_3_p0_en) && ((operator0_body_p2_0_active))) && (((rr_f46_i0_bank_3_p0_addr) !== bank_3_p0_addr) || ((rr_f46_i0_bank_3_p0_we) !== bank_3_p0_we) || ((rr_f46_i0_bank_3_p0_we) && (((rr_f46_i0_bank_3_p0_wdata) !== bank_3_p0_wdata) || ((rr_f46_i0_bank_3_p0_be) !== 1'd1))))))))) | ((((((memory_commands_blk29000003_c2_s69_bank3_en) && (((memory_commands_blk29000003_c2_s69_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== bank_3_p0_we) || ((1'b1) && (((store_b3_c2_s69_payload_use_e2) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s2_bank3_en) && (((memory_commands_blk29000003_c9_s2_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== bank_3_p0_we) || ((1'b1) && (((store_b3_c9_s2_payload_use_e9) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk29000003_c11_s3_bank3_en) && (((memory_commands_blk29000003_c11_s3_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== bank_3_p0_we) || ((1'b1) && (((store_b3_c11_s3_payload_use_e11) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 3 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s30_use_e2_exclude_c2_s30 >> 3)) & 11'h7ff) !== bank_3_p1_addr) || ((1'b0) !== bank_3_p1_we) || ((1'b0) && (((8'sd0) !== bank_3_p1_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s18_use_e4_exclude_c4_s18 >> 3)) & 11'h7ff) !== bank_3_p1_addr) || ((1'b0) !== bank_3_p1_we) || ((1'b0) && (((8'sd0) !== bank_3_p1_wdata))))))) | ((((memory_commands_blk29000003_c2_s89_bank3_en) && (((memory_commands_blk29000003_c2_s89_bank3_addr) !== bank_3_p1_addr) || ((1'b1) !== bank_3_p1_we) || ((1'b1) && (((store_b3_c2_s89_payload_use_e2) !== bank_3_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s9_bank3_en) && (((memory_commands_blk29000003_c9_s9_bank3_addr) !== bank_3_p1_addr) || ((1'b1) !== bank_3_p1_we) || ((1'b1) && (((store_b3_c9_s9_payload_use_e9) !== bank_3_p1_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 3 port 1 received conflicting scheduled commands");
    if (rst_n && (((((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s16_use_e2_exclude_c2_s16 >> 3)) & 11'h7ff) !== bank_4_p0_addr) || ((1'b0) !== bank_4_p0_we) || ((1'b0) && (((8'sd0) !== bank_4_p0_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s6_use_e4_exclude_c4_s6 >> 3)) & 11'h7ff) !== bank_4_p0_addr) || ((1'b0) !== bank_4_p0_we) || ((1'b0) && (((8'sd0) !== bank_4_p0_wdata))))))) | ((((((blk29000003_r0_live) && (blk29000003_commit[6])) && ((blk29000003_commit[6] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c6_s8_use_e6_exclude_c6_s8 >> 3)) & 11'h7ff) !== bank_4_p0_addr) || ((1'b0) !== bank_4_p0_we) || ((1'b0) && (((8'sd0) !== bank_4_p0_wdata))))) | (((rr_f46_i0_bank_4_p0_en) && ((operator0_body_p2_0_active))) && (((rr_f46_i0_bank_4_p0_addr) !== bank_4_p0_addr) || ((rr_f46_i0_bank_4_p0_we) !== bank_4_p0_we) || ((rr_f46_i0_bank_4_p0_we) && (((rr_f46_i0_bank_4_p0_wdata) !== bank_4_p0_wdata) || ((rr_f46_i0_bank_4_p0_be) !== 1'd1))))))))) | ((((((memory_commands_blk29000003_c2_s71_bank4_en) && (((memory_commands_blk29000003_c2_s71_bank4_addr) !== bank_4_p0_addr) || ((1'b1) !== bank_4_p0_we) || ((1'b1) && (((store_b3_c2_s71_payload_use_e2) !== bank_4_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s3_bank4_en) && (((memory_commands_blk29000003_c9_s3_bank4_addr) !== bank_4_p0_addr) || ((1'b1) !== bank_4_p0_we) || ((1'b1) && (((store_b3_c9_s3_payload_use_e9) !== bank_4_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk29000003_c11_s4_bank4_en) && (((memory_commands_blk29000003_c11_s4_bank4_addr) !== bank_4_p0_addr) || ((1'b1) !== bank_4_p0_we) || ((1'b1) && (((store_b3_c11_s4_payload_use_e11) !== bank_4_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 4 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s32_use_e2_exclude_c2_s32 >> 3)) & 11'h7ff) !== bank_4_p1_addr) || ((1'b0) !== bank_4_p1_we) || ((1'b0) && (((8'sd0) !== bank_4_p1_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s20_use_e4_exclude_c4_s20 >> 3)) & 11'h7ff) !== bank_4_p1_addr) || ((1'b0) !== bank_4_p1_we) || ((1'b0) && (((8'sd0) !== bank_4_p1_wdata))))))) | ((((memory_commands_blk29000003_c2_s91_bank4_en) && (((memory_commands_blk29000003_c2_s91_bank4_addr) !== bank_4_p1_addr) || ((1'b1) !== bank_4_p1_we) || ((1'b1) && (((store_b3_c2_s91_payload_use_e2) !== bank_4_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s10_bank4_en) && (((memory_commands_blk29000003_c9_s10_bank4_addr) !== bank_4_p1_addr) || ((1'b1) !== bank_4_p1_we) || ((1'b1) && (((store_b3_c9_s10_payload_use_e9) !== bank_4_p1_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 4 port 1 received conflicting scheduled commands");
    if (rst_n && (((((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s18_use_e2_exclude_c2_s18 >> 3)) & 11'h7ff) !== bank_5_p0_addr) || ((1'b0) !== bank_5_p0_we) || ((1'b0) && (((8'sd0) !== bank_5_p0_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[3])) && ((blk29000003_commit[3] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c3_s9_use_e3_exclude_c3_s9 >> 3)) & 11'h7ff) !== bank_5_p0_addr) || ((1'b0) !== bank_5_p0_we) || ((1'b0) && (((8'sd0) !== bank_5_p0_wdata))))))) | ((((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s22_use_e4_exclude_c4_s22 >> 3)) & 11'h7ff) !== bank_5_p0_addr) || ((1'b0) !== bank_5_p0_we) || ((1'b0) && (((8'sd0) !== bank_5_p0_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[6])) && ((blk29000003_commit[6] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c6_s0_use_e6_exclude_c6_s0 >> 3)) & 11'h7ff) !== bank_5_p0_addr) || ((1'b0) !== bank_5_p0_we) || ((1'b0) && (((8'sd0) !== bank_5_p0_wdata))))))))) | (((((((rr_f46_i0_bank_5_p0_en) && ((operator0_body_p2_0_active))) && (((rr_f46_i0_bank_5_p0_addr) !== bank_5_p0_addr) || ((rr_f46_i0_bank_5_p0_we) !== bank_5_p0_we) || ((rr_f46_i0_bank_5_p0_we) && (((rr_f46_i0_bank_5_p0_wdata) !== bank_5_p0_wdata) || ((rr_f46_i0_bank_5_p0_be) !== 1'd1))))) | ((memory_commands_blk29000003_c2_s59_bank5_en) && (((memory_commands_blk29000003_c2_s59_bank5_addr) !== bank_5_p0_addr) || ((1'b1) !== bank_5_p0_we) || ((1'b1) && (((store_b3_c2_s59_payload_use_e2) !== bank_5_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk29000003_c3_s36_bank5_en) && (((memory_commands_blk29000003_c3_s36_bank5_addr) !== bank_5_p0_addr) || ((1'b1) !== bank_5_p0_we) || ((1'b1) && (((store_b3_c3_s36_payload_use_e3) !== bank_5_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c11_s0_bank5_en) && (((memory_commands_blk29000003_c11_s0_bank5_addr) !== bank_5_p0_addr) || ((1'b1) !== bank_5_p0_we) || ((1'b1) && (((store_b3_c11_s0_payload_use_e11) !== bank_5_p0_wdata) || ((1'd1) !== 1'd1)))))))))))
        $fatal(1, "local-memory bank 5 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s30_use_e4_exclude_c4_s30 >> 3)) & 11'h7ff) !== bank_5_p1_addr) || ((1'b0) !== bank_5_p1_we) || ((1'b0) && (((8'sd0) !== bank_5_p1_wdata))))) | ((memory_commands_blk29000003_c2_s73_bank5_en) && (((memory_commands_blk29000003_c2_s73_bank5_addr) !== bank_5_p1_addr) || ((1'b1) !== bank_5_p1_we) || ((1'b1) && (((store_b3_c2_s73_payload_use_e2) !== bank_5_p1_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk29000003_c9_s11_bank5_en) && (((memory_commands_blk29000003_c9_s11_bank5_addr) !== bank_5_p1_addr) || ((1'b1) !== bank_5_p1_we) || ((1'b1) && (((store_b3_c9_s11_payload_use_e9) !== bank_5_p1_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 5 port 1 received conflicting scheduled commands");
    if (rst_n && (((((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s20_use_e2_exclude_c2_s20 >> 3)) & 11'h7ff) !== bank_6_p0_addr) || ((1'b0) !== bank_6_p0_we) || ((1'b0) && (((8'sd0) !== bank_6_p0_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s8_use_e4_exclude_c4_s8 >> 3)) & 11'h7ff) !== bank_6_p0_addr) || ((1'b0) !== bank_6_p0_we) || ((1'b0) && (((8'sd0) !== bank_6_p0_wdata))))))) | (((((rr_f46_i0_bank_6_p0_en) && ((operator0_body_p2_0_active))) && (((rr_f46_i0_bank_6_p0_addr) !== bank_6_p0_addr) || ((rr_f46_i0_bank_6_p0_we) !== bank_6_p0_we) || ((rr_f46_i0_bank_6_p0_we) && (((rr_f46_i0_bank_6_p0_wdata) !== bank_6_p0_wdata) || ((rr_f46_i0_bank_6_p0_be) !== 1'd1))))) | ((memory_commands_blk29000003_c2_s76_bank6_en) && (((memory_commands_blk29000003_c2_s76_bank6_addr) !== bank_6_p0_addr) || ((1'b1) !== bank_6_p0_we) || ((1'b1) && (((store_b3_c2_s76_payload_use_e2) !== bank_6_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((memory_commands_blk29000003_c9_s4_bank6_en) && (((memory_commands_blk29000003_c9_s4_bank6_addr) !== bank_6_p0_addr) || ((1'b1) !== bank_6_p0_we) || ((1'b1) && (((store_b3_c9_s4_payload_use_e9) !== bank_6_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 6 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s34_use_e2_exclude_c2_s34 >> 3)) & 11'h7ff) !== bank_6_p1_addr) || ((1'b0) !== bank_6_p1_we) || ((1'b0) && (((8'sd0) !== bank_6_p1_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s24_use_e4_exclude_c4_s24 >> 3)) & 11'h7ff) !== bank_6_p1_addr) || ((1'b0) !== bank_6_p1_we) || ((1'b0) && (((8'sd0) !== bank_6_p1_wdata))))))) | ((((memory_commands_blk29000003_c2_s94_bank6_en) && (((memory_commands_blk29000003_c2_s94_bank6_addr) !== bank_6_p1_addr) || ((1'b1) !== bank_6_p1_we) || ((1'b1) && (((store_b3_c2_s94_payload_use_e2) !== bank_6_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s12_bank6_en) && (((memory_commands_blk29000003_c9_s12_bank6_addr) !== bank_6_p1_addr) || ((1'b1) !== bank_6_p1_we) || ((1'b1) && (((store_b3_c9_s12_payload_use_e9) !== bank_6_p1_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 6 port 1 received conflicting scheduled commands");
    if (rst_n && (((((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s22_use_e2_exclude_c2_s22 >> 3)) & 11'h7ff) !== bank_7_p0_addr) || ((1'b0) !== bank_7_p0_we) || ((1'b0) && (((8'sd0) !== bank_7_p0_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s10_use_e4_exclude_c4_s10 >> 3)) & 11'h7ff) !== bank_7_p0_addr) || ((1'b0) !== bank_7_p0_we) || ((1'b0) && (((8'sd0) !== bank_7_p0_wdata))))))) | (((((rr_f46_i0_bank_7_p0_en) && ((operator0_body_p2_0_active))) && (((rr_f46_i0_bank_7_p0_addr) !== bank_7_p0_addr) || ((rr_f46_i0_bank_7_p0_we) !== bank_7_p0_we) || ((rr_f46_i0_bank_7_p0_we) && (((rr_f46_i0_bank_7_p0_wdata) !== bank_7_p0_wdata) || ((rr_f46_i0_bank_7_p0_be) !== 1'd1))))) | ((memory_commands_blk29000003_c2_s79_bank7_en) && (((memory_commands_blk29000003_c2_s79_bank7_addr) !== bank_7_p0_addr) || ((1'b1) !== bank_7_p0_we) || ((1'b1) && (((store_b3_c2_s79_payload_use_e2) !== bank_7_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((memory_commands_blk29000003_c9_s5_bank7_en) && (((memory_commands_blk29000003_c9_s5_bank7_addr) !== bank_7_p0_addr) || ((1'b1) !== bank_7_p0_we) || ((1'b1) && (((store_b3_c9_s5_payload_use_e9) !== bank_7_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 7 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s36_use_e2_exclude_c2_s36 >> 3)) & 11'h7ff) !== bank_7_p1_addr) || ((1'b0) !== bank_7_p1_we) || ((1'b0) && (((8'sd0) !== bank_7_p1_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s26_use_e4_exclude_c4_s26 >> 3)) & 11'h7ff) !== bank_7_p1_addr) || ((1'b0) !== bank_7_p1_we) || ((1'b0) && (((8'sd0) !== bank_7_p1_wdata))))))) | ((((memory_commands_blk29000003_c2_s97_bank7_en) && (((memory_commands_blk29000003_c2_s97_bank7_addr) !== bank_7_p1_addr) || ((1'b1) !== bank_7_p1_we) || ((1'b1) && (((store_b3_c2_s97_payload_use_e2) !== bank_7_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s13_bank7_en) && (((memory_commands_blk29000003_c9_s13_bank7_addr) !== bank_7_p1_addr) || ((1'b1) !== bank_7_p1_we) || ((1'b1) && (((store_b3_c9_s13_payload_use_e9) !== bank_7_p1_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 7 port 1 received conflicting scheduled commands");
    if (rst_n && (((((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s24_use_e2_exclude_c2_s24 >> 3)) & 11'h7ff) !== bank_8_p0_addr) || ((1'b0) !== bank_8_p0_we) || ((1'b0) && (((8'sd0) !== bank_8_p0_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s12_use_e4_exclude_c4_s12 >> 3)) & 11'h7ff) !== bank_8_p0_addr) || ((1'b0) !== bank_8_p0_we) || ((1'b0) && (((8'sd0) !== bank_8_p0_wdata))))))) | (((((rr_f46_i0_bank_8_p0_en) && ((operator0_body_p2_0_active))) && (((rr_f46_i0_bank_8_p0_addr) !== bank_8_p0_addr) || ((rr_f46_i0_bank_8_p0_we) !== bank_8_p0_we) || ((rr_f46_i0_bank_8_p0_we) && (((rr_f46_i0_bank_8_p0_wdata) !== bank_8_p0_wdata) || ((rr_f46_i0_bank_8_p0_be) !== 1'd1))))) | ((memory_commands_blk29000003_c2_s81_bank8_en) && (((memory_commands_blk29000003_c2_s81_bank8_addr) !== bank_8_p0_addr) || ((1'b1) !== bank_8_p0_we) || ((1'b1) && (((store_b3_c2_s81_payload_use_e2) !== bank_8_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((memory_commands_blk29000003_c9_s6_bank8_en) && (((memory_commands_blk29000003_c9_s6_bank8_addr) !== bank_8_p0_addr) || ((1'b1) !== bank_8_p0_we) || ((1'b1) && (((store_b3_c9_s6_payload_use_e9) !== bank_8_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 8 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk29000003_r0_live) && (blk29000003_commit[2])) && ((blk29000003_commit[2] & direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8))) && (((((direct_out_b29000003_c2_s38_use_e2_exclude_c2_s38 >> 3)) & 11'h7ff) !== bank_8_p1_addr) || ((1'b0) !== bank_8_p1_we) || ((1'b0) && (((8'sd0) !== bank_8_p1_wdata))))) | ((((blk29000003_r0_live) && (blk29000003_commit[4])) && ((blk29000003_commit[4] & lreg_b29000003_c2_s8_8))) && (((((direct_out_b29000003_c4_s28_use_e4_exclude_c4_s28 >> 3)) & 11'h7ff) !== bank_8_p1_addr) || ((1'b0) !== bank_8_p1_we) || ((1'b0) && (((8'sd0) !== bank_8_p1_wdata))))))) | ((((memory_commands_blk29000003_c2_s99_bank8_en) && (((memory_commands_blk29000003_c2_s99_bank8_addr) !== bank_8_p1_addr) || ((1'b1) !== bank_8_p1_we) || ((1'b1) && (((store_b3_c2_s99_payload_use_e2) !== bank_8_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk29000003_c9_s14_bank8_en) && (((memory_commands_blk29000003_c9_s14_bank8_addr) !== bank_8_p1_addr) || ((1'b1) !== bank_8_p1_we) || ((1'b1) && (((store_b3_c9_s14_payload_use_e9) !== bank_8_p1_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 8 port 1 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk29000003_commit[1] & lreg_b29000003_c0_s1_1))) begin
    if (siderix_stream_start_body == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start_body, $unsigned(stream_capture_b3_c1_p1_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start_body, $unsigned(stream_capture_b3_c1_p1_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk29000003_commit[1] & lreg_b29000003_c0_s10_10))) begin
    if (siderix_stream_input == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned(stream_capture_b3_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned(stream_capture_b3_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk29000003_commit[2] & lreg_b29000003_c0_s6_6))) begin
    if (siderix_stream_output == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_output, $unsigned(stream_capture_b3_c7_p4_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_output, $unsigned(stream_capture_b3_c7_p4_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk29000003_commit[2] & lreg_b29000003_c1_s2_2))) begin
    if (siderix_stream_commands == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands, $unsigned(stream_capture_b3_c2_p2_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands, $unsigned(stream_capture_b3_c2_p2_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk29000003_commit[3] & lreg_b29000003_c0_s3_3[capture_b3_c0_s3_row_read_e3_age3_r0]))) begin
    if (siderix_stream_status == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status, $unsigned(stream_capture_b3_c3_p3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status, $unsigned(stream_capture_b3_c3_p3_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk29000003_commit[5] & lreg_b29000003_c0_s2_2))) begin
    if (siderix_stream_status == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status, $unsigned(stream_capture_b3_c5_p3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_status, $unsigned(stream_capture_b3_c5_p3_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk29000003_commit[5] & lreg_b29000003_c0_s8_8))) begin
    if (siderix_stream_commands == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands, $unsigned(stream_capture_b3_c5_p2_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands, $unsigned(stream_capture_b3_c5_p2_present), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)

// Local completion-value write enables
wire lreg_b29000003_c4_s31_31_wd = direct_out_b29000003_c4_s31_use_e5_exclude_c4_s31[0];

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk29000000_r0_live) begin
        end
        if (blk29000001_r0_live) begin
        end
        if (blk29000003_r0_live) begin
        end
        if (blk29000000_r0_c1440_active) begin
        end
        if (blk29000001_r0_live) begin
        end
    end
end

always @(posedge clk) begin
    if (capture_b3_c0_s1_enable_source_issue) lreg_b29000003_c0_s1_1 <= direct_out_b29000003_c0_s1_use_e0_exclude_c0_s1;
    if (capture_b3_c0_s2_enable_source_issue) lreg_b29000003_c0_s2_2 <= direct_out_b29000003_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b3_c0_s3_enable_source_issue) lreg_b29000003_c0_s3_3[capture_b3_c0_s3_enable_source_allocated] <= direct_out_b29000003_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b3_c0_s6_enable_source_issue) lreg_b29000003_c0_s6_6 <= direct_out_b29000003_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b3_c0_s8_enable_source_issue) lreg_b29000003_c0_s8_8 <= direct_out_b29000003_c0_s8_use_e0_exclude_c0_s8;
    if (capture_b3_c0_s10_enable_source_issue) lreg_b29000003_c0_s10_10 <= direct_out_b29000003_c0_s10_use_e0_exclude_c0_s10;
    if (capture_b3_c1_s2_enable_source_issue) lreg_b29000003_c1_s2_2 <= direct_out_b29000003_c1_s2_use_e1_exclude_c1_s2;
    if (capture_b3_c1_s4_enable_source_issue) lreg_b29000003_c1_s4_4 <= direct_out_b29000003_c1_s3_use_e1_exclude_c1_s3;
    if (capture_b3_c1_s5_enable_source_issue) lreg_b29000003_c1_s5_5 <= direct_out_b29000003_c1_s5_use_e1_exclude_c1_s5;
    if (capture_b3_c2_s4_enable_source_issue) lreg_b29000003_c2_s4_4 <= direct_out_b29000003_c2_s4_use_e2_exclude_c2_s4;
    if (capture_b3_c2_s5_enable_source_issue) lreg_b29000003_c2_s5_5 <= direct_out_b29000003_c2_s5_use_e2_exclude_c2_s5;
    if (capture_b3_c2_s8_enable_source_issue) lreg_b29000003_c2_s8_8 <= direct_out_b29000003_c2_s8_use_e2_exclude_c2_s8;
    if (capture_b3_c2_s10_enable_source_physical0_valid) lreg_b29000003_c2_s10_10 <= direct_out_b29000003_c2_s10_use_e3_exclude_c2_s10;
    if (capture_b3_c2_s13_enable_source_physical0_valid) lreg_b29000003_c2_s13_13 <= direct_out_b29000003_c2_s13_use_e3_exclude_c2_s13;
    if (capture_b3_c2_s15_enable_source_physical0_valid) lreg_b29000003_c2_s15_15 <= direct_out_b29000003_c2_s15_use_e3_exclude_c2_s15;
    if (capture_b3_c2_s17_enable_source_physical0_valid) lreg_b29000003_c2_s17_17 <= direct_out_b29000003_c2_s17_use_e3_exclude_c2_s17;
    if (capture_b3_c2_s19_enable_source_physical0_valid) lreg_b29000003_c2_s19_19 <= direct_out_b29000003_c2_s19_use_e3_exclude_c2_s19;
    if (capture_b3_c2_s21_enable_source_physical0_valid) lreg_b29000003_c2_s21_21 <= direct_out_b29000003_c2_s21_use_e3_exclude_c2_s21;
    if (capture_b3_c2_s23_enable_source_physical0_valid) lreg_b29000003_c2_s23_23 <= direct_out_b29000003_c2_s23_use_e3_exclude_c2_s23;
    if (capture_b3_c2_s25_enable_source_physical0_valid) lreg_b29000003_c2_s25_25 <= direct_out_b29000003_c2_s25_use_e3_exclude_c2_s25;
    if (capture_b3_c2_s27_enable_source_physical0_valid) lreg_b29000003_c2_s27_27 <= direct_out_b29000003_c2_s27_use_e3_exclude_c2_s27;
    if (capture_b3_c2_s29_enable_source_physical0_valid) lreg_b29000003_c2_s29_29 <= direct_out_b29000003_c2_s29_use_e3_exclude_c2_s29;
    if (capture_b3_c2_s31_enable_source_physical0_valid) lreg_b29000003_c2_s31_31 <= direct_out_b29000003_c2_s31_use_e3_exclude_c2_s31;
    if (capture_b3_c2_s33_enable_source_physical0_valid) lreg_b29000003_c2_s33_33 <= direct_out_b29000003_c2_s33_use_e3_exclude_c2_s33;
    if (capture_b3_c2_s35_enable_source_physical0_valid) lreg_b29000003_c2_s35_35 <= direct_out_b29000003_c2_s35_use_e3_exclude_c2_s35;
    if (capture_b3_c2_s37_enable_source_physical0_valid) lreg_b29000003_c2_s37_37 <= direct_out_b29000003_c2_s37_use_e3_exclude_c2_s37;
    if (capture_b3_c2_s39_enable_source_physical0_valid) lreg_b29000003_c2_s39_39 <= direct_out_b29000003_c2_s39_use_e3_exclude_c2_s39;
    if (capture_b3_c2_s56_enable_source_issue) lreg_b29000003_c2_s56_56 <= direct_out_b29000003_c2_s56_use_e2_exclude_c2_s56;
    if (capture_b3_c2_s58_enable_source_issue) lreg_b29000003_c2_s58_58[capture_b3_c2_s58_enable_source_allocated] <= direct_out_b29000003_c2_s58_use_e2_exclude_c2_s58;
    if (capture_b3_c2_s60_enable_source_issue) lreg_b29000003_c2_s60_60 <= direct_out_b29000003_c2_s40_use_e2_exclude_c2_s40;
    if (capture_b3_c2_s61_enable_source_issue) lreg_b29000003_c2_s61_61 <= direct_out_b29000003_c2_s61_use_e2_exclude_c2_s61;
    if (capture_b3_c3_s2_enable_source_issue) lreg_b29000003_c3_s2_2 <= direct_out_b29000003_c3_s2_use_e3_exclude_c3_s2;
    if (capture_b3_c3_s7_enable_source_issue) lreg_b29000003_c3_s7_7 <= direct_out_b29000003_c3_s7_use_e3_exclude_c3_s7;
    if (capture_b3_c3_s10_enable_source_physical0_valid) lreg_b29000003_c3_s10_10 <= direct_out_b29000003_c3_s10_use_e4_exclude_c3_s10;
    if (capture_b3_c3_s11_enable_source_issue) lreg_b29000003_c3_s11_11 <= direct_out_b29000003_c3_s11_use_e3_exclude_c3_s11;
    if (capture_b3_c3_s12_enable_source_issue) lreg_b29000003_c3_s12_12[capture_b3_c3_s12_enable_source_allocated] <= direct_out_b29000003_c3_s12_use_e3_exclude_c3_s12;
    if (capture_b3_c3_s13_enable_source_issue) lreg_b29000003_c3_s13_13 <= direct_out_b29000003_c3_s13_use_e3_exclude_c3_s13;
    if (capture_b3_c3_s14_enable_source_issue) lreg_b29000003_c3_s14_14 <= direct_out_b29000003_c3_s14_use_e3_exclude_c3_s14;
    if (capture_b3_c3_s15_enable_source_issue) lreg_b29000003_c3_s15_15 <= direct_out_b29000003_c3_s15_use_e3_exclude_c3_s15;
    if (capture_b3_c3_s16_enable_source_issue) lreg_b29000003_c3_s16_16 <= direct_out_b29000003_c3_s16_use_e3_exclude_c3_s16;
    if (capture_b3_c3_s18_enable_source_issue) lreg_b29000003_c3_s18_18 <= direct_out_b29000003_c3_s18_use_e3_exclude_c3_s18;
    if (capture_b3_c3_s19_enable_source_issue) lreg_b29000003_c3_s19_19 <= direct_out_b29000003_c3_s19_use_e3_exclude_c3_s19;
    if (capture_b3_c3_s20_enable_source_issue) lreg_b29000003_c3_s20_20 <= direct_out_b29000003_c3_s20_use_e3_exclude_c3_s20;
    if (capture_b3_c3_s21_enable_source_issue) lreg_b29000003_c3_s21_21 <= direct_out_b29000003_c3_s21_use_e3_exclude_c3_s21;
    if (capture_b3_c3_s22_enable_source_issue) lreg_b29000003_c3_s22_22 <= direct_out_b29000003_c3_s22_use_e3_exclude_c3_s22;
    if (capture_b3_c3_s23_enable_source_issue) lreg_b29000003_c3_s23_23 <= direct_out_b29000003_c3_s23_use_e3_exclude_c3_s23;
    if (capture_b3_c3_s24_enable_source_issue) lreg_b29000003_c3_s24_24 <= direct_out_b29000003_c3_s24_use_e3_exclude_c3_s24;
    if (capture_b3_c3_s25_enable_source_issue) lreg_b29000003_c3_s25_25 <= direct_out_b29000003_c3_s25_use_e3_exclude_c3_s25;
    if (capture_b3_c3_s26_enable_source_issue) lreg_b29000003_c3_s26_26 <= direct_out_b29000003_c3_s26_use_e3_exclude_c3_s26;
    if (capture_b3_c3_s27_enable_source_issue) lreg_b29000003_c3_s27_27 <= direct_out_b29000003_c3_s27_use_e3_exclude_c3_s27;
    if (capture_b3_c3_s28_enable_source_issue) lreg_b29000003_c3_s28_28 <= direct_out_b29000003_c3_s28_use_e3_exclude_c3_s28;
    if (capture_b3_c3_s29_enable_source_issue) lreg_b29000003_c3_s29_29[capture_b3_c3_s29_enable_source_allocated] <= direct_out_b29000003_c3_s29_use_e3_exclude_c3_s29;
    if (capture_b3_c3_s30_enable_source_issue) lreg_b29000003_c3_s30_30[capture_b3_c3_s30_enable_source_allocated] <= direct_out_b29000003_c3_s30_use_e3_exclude_c3_s30;
    if (capture_b3_c3_s31_enable_source_issue) lreg_b29000003_c3_s31_31[capture_b3_c3_s31_enable_source_allocated] <= direct_out_b29000003_c3_s31_use_e3_exclude_c3_s31;
    if (capture_b3_c3_s32_enable_source_issue) lreg_b29000003_c3_s32_32[capture_b3_c3_s32_enable_source_allocated] <= direct_out_b29000003_c3_s32_use_e3_exclude_c3_s32;
    if (capture_b3_c3_s33_enable_source_issue) lreg_b29000003_c3_s33_33 <= direct_out_b29000003_c3_s33_use_e3_exclude_c3_s33;
    if (capture_b3_c3_s34_enable_source_issue) lreg_b29000003_c3_s34_34 <= direct_out_b29000003_c3_s34_use_e3_exclude_c3_s34;
    if (capture_b3_c4_s1_enable_source_physical0_valid) lreg_b29000003_c4_s1_1 <= direct_out_b29000003_c4_s1_use_e5_exclude_c4_s1;
    if (capture_b3_c4_s3_enable_source_physical0_valid) lreg_b29000003_c4_s3_3 <= direct_out_b29000003_c4_s3_use_e5_exclude_c4_s3;
    if (capture_b3_c4_s5_enable_source_physical0_valid) lreg_b29000003_c4_s5_5 <= direct_out_b29000003_c4_s5_use_e5_exclude_c4_s5;
    if (capture_b3_c4_s7_enable_source_physical0_valid) lreg_b29000003_c4_s7_7 <= direct_out_b29000003_c4_s7_use_e5_exclude_c4_s7;
    if (capture_b3_c4_s9_enable_source_physical0_valid) lreg_b29000003_c4_s9_9 <= direct_out_b29000003_c4_s9_use_e5_exclude_c4_s9;
    if (capture_b3_c4_s11_enable_source_physical0_valid) lreg_b29000003_c4_s11_11 <= direct_out_b29000003_c4_s11_use_e5_exclude_c4_s11;
    if (capture_b3_c4_s13_enable_source_physical0_valid) lreg_b29000003_c4_s13_13 <= direct_out_b29000003_c4_s13_use_e5_exclude_c4_s13;
    if (capture_b3_c4_s15_enable_source_physical0_valid) lreg_b29000003_c4_s15_15 <= direct_out_b29000003_c4_s15_use_e5_exclude_c4_s15;
    if (capture_b3_c4_s17_enable_source_physical0_valid) lreg_b29000003_c4_s17_17 <= direct_out_b29000003_c4_s17_use_e5_exclude_c4_s17;
    if (capture_b3_c4_s19_enable_source_physical0_valid) lreg_b29000003_c4_s19_19 <= direct_out_b29000003_c4_s19_use_e5_exclude_c4_s19;
    if (capture_b3_c4_s21_enable_source_physical0_valid) lreg_b29000003_c4_s21_21 <= direct_out_b29000003_c4_s21_use_e5_exclude_c4_s21;
    if (capture_b3_c4_s23_enable_source_physical0_valid) lreg_b29000003_c4_s23_23 <= direct_out_b29000003_c4_s23_use_e5_exclude_c4_s23;
    if (capture_b3_c4_s25_enable_source_physical0_valid) lreg_b29000003_c4_s25_25 <= direct_out_b29000003_c4_s25_use_e5_exclude_c4_s25;
    if (capture_b3_c4_s27_enable_source_physical0_valid) lreg_b29000003_c4_s27_27 <= direct_out_b29000003_c4_s27_use_e5_exclude_c4_s27;
    if (capture_b3_c4_s29_enable_source_physical0_valid) lreg_b29000003_c4_s29_29 <= direct_out_b29000003_c4_s29_use_e5_exclude_c4_s29;
    if (capture_b3_c4_s31_enable_source_physical0_valid) lreg_b29000003_c4_s31_31 <= lreg_b29000003_c4_s31_31_wd;
    if (capture_b3_c6_s10_enable_source_issue) lreg_b29000003_c6_s10_10 <= direct_out_b29000003_c6_s10_use_e6_exclude_c6_s10;
    if (capture_b3_c7_s98_enable_source_issue) lreg_b29000003_c7_s98_98 <= pipeline_b3_v4173_g0_read_e7_w8s;
    if (capture_b3_c7_s99_enable_source_issue) lreg_b29000003_c7_s99_99 <= pipeline_b3_v4174_g0_read_e7_w8s;
    if (capture_b3_c7_s101_enable_source_issue) lreg_b29000003_c7_s101_101 <= direct_out_b29000003_c7_s101_use_e7_exclude_c7_s101;
    if (capture_b3_c7_s103_enable_source_issue) lreg_b29000003_c7_s103_103 <= direct_out_b29000003_c7_s103_use_e7_exclude_c7_s103;
    if (capture_b3_c7_s104_enable_source_issue) lreg_b29000003_c7_s104_104 <= direct_out_b29000003_c7_s104_use_e7_exclude_c7_s104;
    if (capture_b3_c7_s106_enable_source_issue) lreg_b29000003_c7_s106_106 <= direct_out_b29000003_c7_s106_use_e7_exclude_c7_s106;
    if (capture_b3_c7_s108_enable_source_issue) lreg_b29000003_c7_s108_108 <= direct_out_b29000003_c7_s108_use_e7_exclude_c7_s108;
    if (capture_b3_c7_s109_enable_source_issue) lreg_b29000003_c7_s109_109 <= direct_out_b29000003_c7_s109_use_e7_exclude_c7_s109;
    if (capture_b3_c7_s110_enable_source_issue) lreg_b29000003_c7_s110_110 <= pipeline_b3_v4176_g0_read_e7_w8s;
    if (capture_b3_c7_s112_enable_source_issue) lreg_b29000003_c7_s112_112 <= direct_out_b29000003_c7_s112_use_e7_exclude_c7_s112;
    if (capture_b3_c7_s114_enable_source_issue) lreg_b29000003_c7_s114_114 <= direct_out_b29000003_c7_s114_use_e7_exclude_c7_s114;
    if (capture_b3_c7_s115_enable_source_issue) lreg_b29000003_c7_s115_115 <= direct_out_b29000003_c7_s115_use_e7_exclude_c7_s115;
    if (capture_b3_c7_s116_enable_source_issue) lreg_b29000003_c7_s116_116 <= pipeline_b3_v4177_g0_read_e7_w8s;
    if (capture_b3_c7_s118_enable_source_issue) lreg_b29000003_c7_s118_118 <= direct_out_b29000003_c7_s118_use_e7_exclude_c7_s118;
    if (capture_b3_c7_s120_enable_source_issue) lreg_b29000003_c7_s120_120 <= direct_out_b29000003_c7_s120_use_e7_exclude_c7_s120;
    if (capture_b3_c7_s121_enable_source_issue) lreg_b29000003_c7_s121_121 <= direct_out_b29000003_c7_s121_use_e7_exclude_c7_s121;
    if (capture_b3_c7_s122_enable_source_issue) lreg_b29000003_c7_s122_122 <= pipeline_b3_v4178_g0_read_e7_w8u;
    if (capture_b3_c7_s124_enable_source_issue) lreg_b29000003_c7_s124_124 <= direct_out_b29000003_c7_s124_use_e7_exclude_c7_s124;
    if (capture_b3_c7_s126_enable_source_issue) lreg_b29000003_c7_s126_126 <= direct_out_b29000003_c7_s126_use_e7_exclude_c7_s126;
    if (capture_b3_c7_s127_enable_source_issue) lreg_b29000003_c7_s127_127 <= direct_out_b29000003_c7_s127_use_e7_exclude_c7_s127;
end

endmodule
