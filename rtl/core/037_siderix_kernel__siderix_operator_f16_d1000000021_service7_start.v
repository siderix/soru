// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f16_d1000000021_service7_start (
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
    output stream_pin_endpoint1_field9,
    input [31:0] stream_pin_endpoint1_ingress0,
    input [31:0] stream_pin_endpoint1_ingress1,
    input [31:0] stream_pin_endpoint1_ingress2,
    input [31:0] stream_pin_endpoint1_ingress3,
    input [31:0] stream_pin_endpoint1_ingress4,
    input [31:0] stream_pin_endpoint1_ingress5,
    input [31:0] stream_pin_endpoint1_ingress6,
    input [31:0] stream_pin_endpoint1_ingress7,
    input [31:0] stream_pin_endpoint1_ingress8,
    input stream_pin_endpoint1_ingress9,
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
    output stream_pin_endpoint2_field9,
    input [31:0] stream_pin_endpoint2_ingress0,
    input [31:0] stream_pin_endpoint2_ingress1,
    input [31:0] stream_pin_endpoint2_ingress2,
    input [31:0] stream_pin_endpoint2_ingress3,
    input [31:0] stream_pin_endpoint2_ingress4,
    input [31:0] stream_pin_endpoint2_ingress5,
    input [31:0] stream_pin_endpoint2_ingress6,
    input [31:0] stream_pin_endpoint2_ingress7,
    input [31:0] stream_pin_endpoint2_ingress8,
    input stream_pin_endpoint2_ingress9,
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
    output stream_pin_endpoint3_field9,
    input [31:0] stream_pin_endpoint3_ingress0,
    input [31:0] stream_pin_endpoint3_ingress1,
    input [31:0] stream_pin_endpoint3_ingress2,
    input [31:0] stream_pin_endpoint3_ingress3,
    input [31:0] stream_pin_endpoint3_ingress4,
    input [31:0] stream_pin_endpoint3_ingress5,
    input [31:0] stream_pin_endpoint3_ingress6,
    input [31:0] stream_pin_endpoint3_ingress7,
    input [31:0] stream_pin_endpoint3_ingress8,
    input stream_pin_endpoint3_ingress9,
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
    output [31:0] stream_pin_endpoint4_field8,
    output stream_pin_endpoint4_field9,
    input [31:0] stream_pin_endpoint4_ingress0,
    input [31:0] stream_pin_endpoint4_ingress1,
    input [31:0] stream_pin_endpoint4_ingress2,
    input [31:0] stream_pin_endpoint4_ingress3,
    input [31:0] stream_pin_endpoint4_ingress4,
    input [31:0] stream_pin_endpoint4_ingress5,
    input [31:0] stream_pin_endpoint4_ingress6,
    input [31:0] stream_pin_endpoint4_ingress7,
    input [31:0] stream_pin_endpoint4_ingress8,
    input stream_pin_endpoint4_ingress9,
    output stream_pin_endpoint5_available,
    output stream_pin_endpoint5_handshake,
    output stream_pin_endpoint5_consume,
    output stream_pin_endpoint5_drained,
    output stream_pin_endpoint5_valid,
    output stream_pin_endpoint5_ready,
    input stream_pin_endpoint5_peer,
    output [31:0] stream_pin_endpoint5_field0,
    output [31:0] stream_pin_endpoint5_field1,
    output [31:0] stream_pin_endpoint5_field2,
    output [31:0] stream_pin_endpoint5_field3,
    output [31:0] stream_pin_endpoint5_field4,
    output [31:0] stream_pin_endpoint5_field5,
    output [31:0] stream_pin_endpoint5_field6,
    output [31:0] stream_pin_endpoint5_field7,
    output [31:0] stream_pin_endpoint5_field8,
    output stream_pin_endpoint5_field9,
    input [31:0] stream_pin_endpoint5_ingress0,
    input [31:0] stream_pin_endpoint5_ingress1,
    input [31:0] stream_pin_endpoint5_ingress2,
    input [31:0] stream_pin_endpoint5_ingress3,
    input [31:0] stream_pin_endpoint5_ingress4,
    input [31:0] stream_pin_endpoint5_ingress5,
    input [31:0] stream_pin_endpoint5_ingress6,
    input [31:0] stream_pin_endpoint5_ingress7,
    input [31:0] stream_pin_endpoint5_ingress8,
    input stream_pin_endpoint5_ingress9,
    output stream_pin_endpoint6_available,
    output stream_pin_endpoint6_handshake,
    output stream_pin_endpoint6_consume,
    output stream_pin_endpoint6_drained,
    output stream_pin_endpoint6_valid,
    output stream_pin_endpoint6_ready,
    input stream_pin_endpoint6_peer,
    output [31:0] stream_pin_endpoint6_field0,
    output [31:0] stream_pin_endpoint6_field1,
    output [31:0] stream_pin_endpoint6_field2,
    output [31:0] stream_pin_endpoint6_field3,
    output [31:0] stream_pin_endpoint6_field4,
    output [31:0] stream_pin_endpoint6_field5,
    output [31:0] stream_pin_endpoint6_field6,
    output [31:0] stream_pin_endpoint6_field7,
    output [31:0] stream_pin_endpoint6_field8,
    output stream_pin_endpoint6_field9,
    input [31:0] stream_pin_endpoint6_ingress0,
    input [31:0] stream_pin_endpoint6_ingress1,
    input [31:0] stream_pin_endpoint6_ingress2,
    input [31:0] stream_pin_endpoint6_ingress3,
    input [31:0] stream_pin_endpoint6_ingress4,
    input [31:0] stream_pin_endpoint6_ingress5,
    input [31:0] stream_pin_endpoint6_ingress6,
    input [31:0] stream_pin_endpoint6_ingress7,
    input [31:0] stream_pin_endpoint6_ingress8,
    input stream_pin_endpoint6_ingress9,
    output stream_pin_endpoint8_available,
    output stream_pin_endpoint8_handshake,
    output stream_pin_endpoint8_consume,
    output stream_pin_endpoint8_drained,
    output stream_pin_endpoint8_valid,
    output stream_pin_endpoint8_ready,
    input stream_pin_endpoint8_peer,
    output [7:0] stream_pin_endpoint8_field0,
    input [7:0] stream_pin_endpoint8_ingress0,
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
    output [31:0] stream_pin_endpoint9_field0,
    output [31:0] stream_pin_endpoint9_field1,
    output [31:0] stream_pin_endpoint9_field2,
    output [31:0] stream_pin_endpoint9_field3,
    output [31:0] stream_pin_endpoint9_field4,
    output [31:0] stream_pin_endpoint9_field5,
    output [31:0] stream_pin_endpoint9_field6,
    output [31:0] stream_pin_endpoint9_field7,
    output [31:0] stream_pin_endpoint9_field8,
    output stream_pin_endpoint9_field9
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
    string siderix_stream_selected;
    string siderix_stream_lane0_slot0;
    string siderix_stream_lane0_slot1;
    string siderix_stream_lane1_slot0;
    string siderix_stream_lane1_slot1;
    string siderix_stream_ps_slot0;
    string siderix_stream_ps_slot1;
    string siderix_stream_tail_waiting;
    string siderix_stream_tail_granted;
    string siderix_stream_output;
    `endif
    // M14 kernel interface contract:
//   param `selected` (in, stream [384b, 12 field(s), 48B storage], axis, data=384b) → stream `selected`
//   param `lane0_slot0` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `lane0_slot0`
//   param `lane0_slot1` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `lane0_slot1`
//   param `lane1_slot0` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `lane1_slot0`
//   param `lane1_slot1` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `lane1_slot1`
//   param `ps_slot0` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `ps_slot0`
//   param `ps_slot1` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `ps_slot1`
//   param `tail_waiting` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `tail_waiting`
//   param `tail_granted` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `tail_granted`
//   param `output` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `output`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg launch_seen_q = 1'd0;
reg blk36000001_r0_token_q = 1'd0;
reg [2:0] blk36000001_tok_r0 = 3'd1;
reg stream_capture_b1_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b1_c1_p1_requested_r0 = 1'd0;
reg stream_capture_b1_c1_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_capture_b1_c1_p2_requested_r0 = 1'd0;
reg stream_capture_b1_c1_p2_full_r0 = 1'd0;
reg input_capture_p2_owner_q = 1'd0;
reg endpoint2_ready_q = 1'd0;
reg stream_capture_b1_c1_p3_requested_r0 = 1'd0;
reg stream_capture_b1_c1_p3_full_r0 = 1'd0;
reg input_capture_p3_owner_q = 1'd0;
reg endpoint3_ready_q = 1'd0;
reg stream_capture_b1_c1_p4_requested_r0 = 1'd0;
reg stream_capture_b1_c1_p4_full_r0 = 1'd0;
reg input_capture_p4_owner_q = 1'd0;
reg endpoint4_ready_q = 1'd0;
reg stream_capture_b1_c1_p5_requested_r0 = 1'd0;
reg stream_capture_b1_c1_p5_full_r0 = 1'd0;
reg input_capture_p5_owner_q = 1'd0;
reg endpoint5_ready_q = 1'd0;
reg stream_capture_b1_c1_p6_requested_r0 = 1'd0;
reg stream_capture_b1_c1_p6_full_r0 = 1'd0;
reg input_capture_p6_owner_q = 1'd0;
reg endpoint6_ready_q = 1'd0;
reg stream_capture_b1_c1_p8_full_r0 = 1'd0;
reg input_capture_p8_owner_q = 1'd0;
reg endpoint8_ready_q = 1'd0;
wire direct_out_b36000001_c0_s18_use_e0_exclude_c0_s18;
wire direct_out_b36000001_c0_s16_use_e0_exclude_c0_s16;
wire direct_out_b36000001_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b36000001_c0_s18_use_e0_exclude_c0_s18 | direct_out_b36000001_c0_s16_use_e0_exclude_c0_s16);
wire direct_out_b36000001_c0_s20_use_e0_exclude_c0_s20;
wire direct_out_b36000001_c0_s25_use_e0_exclude_c0_s25 = (direct_out_b36000001_c0_s24_use_e0_exclude_c0_s24 | direct_out_b36000001_c0_s20_use_e0_exclude_c0_s20);
wire direct_out_b36000001_c0_s12_use_e0_exclude_c0_s12;
wire direct_out_b36000001_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b36000001_c0_s25_use_e0_exclude_c0_s25 | direct_out_b36000001_c0_s12_use_e0_exclude_c0_s12);
wire direct_out_b36000001_c0_s10_use_e0_exclude_c0_s10;
wire direct_out_b36000001_c0_s27_use_e0_exclude_c0_s27 = (direct_out_b36000001_c0_s26_use_e0_exclude_c0_s26 | direct_out_b36000001_c0_s10_use_e0_exclude_c0_s10);
wire direct_out_b36000001_c0_s28_use_e0_exclude_c0_s28 = (!direct_out_b36000001_c0_s27_use_e0_exclude_c0_s27);
wire [7:0] direct_out_b36000001_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b36000001_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{24{(($signed(direct_out_b36000001_c0_s1_use_e0_exclude_c0_s1) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b36000001_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire direct_out_b36000001_c0_s4_use_e0_exclude_c0_s4;
wire [7:0] direct_out_b36000001_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b36000001_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{24{(($signed(direct_out_b36000001_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b36000001_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire direct_out_b36000001_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b36000001_c0_s4_use_e0_exclude_c0_s4 | direct_out_b36000001_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b36000001_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b36000001_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b36000001_c0_s5_use_e0_exclude_c0_s5 & direct_out_b36000001_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b36000001_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b36000001_c0_s8_use_e0_exclude_c0_s8 & direct_out_b36000001_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b36000001_c0_s29_use_e0_exclude_c0_s29 = (direct_out_b36000001_c0_s28_use_e0_exclude_c0_s28 & direct_out_b36000001_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b36000001_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b36000001_c0_s16_use_e0_exclude_c0_s16 & direct_out_b36000001_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b36000001_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b36000001_c0_s20_use_e0_exclude_c0_s20 & direct_out_b36000001_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b36000001_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b36000001_c0_s12_use_e0_exclude_c0_s12 & direct_out_b36000001_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b36000001_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b36000001_c0_s10_use_e0_exclude_c0_s10 & direct_out_b36000001_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b36000001_c0_s19_use_e0_exclude_c0_s19 = (direct_out_b36000001_c0_s18_use_e0_exclude_c0_s18 & direct_out_b36000001_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b36000001_c0_s22_use_e0_exclude_c0_s22 = (|{{24{1'b0}}, direct_out_b36000001_c0_s0_use_e0_exclude_c0_s0});
wire direct_out_b36000001_c0_s14_use_e0_exclude_c0_s14 = (!direct_out_b36000001_c0_s5_use_e0_exclude_c0_s5);
wire direct_out_b36000001_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b36000001_c0_s6_use_e0_exclude_c0_s6 & direct_out_b36000001_c0_s14_use_e0_exclude_c0_s14);
wire direct_out_b36000001_c0_s23_use_e0_exclude_c0_s23 = (direct_out_b36000001_c0_s22_use_e0_exclude_c0_s22 & direct_out_b36000001_c0_s15_use_e0_exclude_c0_s15);
wire direct_out_b36000001_c0_s30_use_e0_exclude_c0_s30 = (!(|{{24{(($signed(direct_out_b36000001_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b36000001_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b36000001_c0_s31_use_e0_exclude_c0_s31 = (direct_out_b36000001_c0_s30_use_e0_exclude_c0_s30 & direct_out_b36000001_c0_s15_use_e0_exclude_c0_s15);
wire direct_out_b36000001_c0_s32_use_e0_exclude_c0_s32 = (direct_out_b36000001_c0_s31_use_e0_exclude_c0_s31 ? stream_pin_endpoint9_offer_credit : 1'd0);
wire direct_out_b36000001_c0_s34_use_e0_exclude_c0_s34 = (direct_out_b36000001_c0_s32_use_e0_exclude_c0_s32 & direct_out_b36000001_c0_s31_use_e0_exclude_c0_s31);
wire direct_out_b36000001_c0_s35_use_e0_exclude_c0_s35;
wire direct_out_b36000001_c0_s37_use_e0_exclude_c0_s37 = (direct_out_b36000001_c0_s35_use_e0_exclude_c0_s35 & direct_out_b36000001_c0_s34_use_e0_exclude_c0_s34);
wire blk36000001_stream_request_i124_r0;
wire blk36000001_r0_live = blk36000001_r0_token_q;
wire blk36000001_r0_c0_active = (blk36000001_r0_live & (((blk36000001_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk36000001_r0_c1_active = (blk36000001_r0_live & (((blk36000001_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk36000001_r0_c2_active = (blk36000001_r0_live & (((blk36000001_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk36000001_r0_c3_active = (blk36000001_r0_live & (((blk36000001_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk36000001_r0_c1_ready;
wire blk36000001_r0_c1_commit = (blk36000001_r0_c1_active & blk36000001_r0_c1_ready);
wire blk36000001_r0_c2_commit;
wire [3:0] blk36000001_commit = {blk36000001_r0_c3_active, blk36000001_r0_c2_commit, blk36000001_r0_c1_commit, blk36000001_r0_c0_active};
wire direct_out_b36000001_c0_s38_use_e0_exclude_c0_s38 = ($unsigned({{24{1'b0}}, direct_out_b36000001_c0_s1_use_e0_exclude_c0_s1}) != $unsigned(32'd2));
wire direct_out_b36000001_c0_s39_use_e0_exclude_c0_s39 = (direct_out_b36000001_c0_s38_use_e0_exclude_c0_s38 & direct_out_b36000001_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b36000001_c0_s40_use_e0_exclude_c0_s40 = (direct_out_b36000001_c0_s11_use_e0_exclude_c0_s11 | direct_out_b36000001_c0_s39_use_e0_exclude_c0_s39);
wire direct_out_b36000001_c0_s41_use_e0_exclude_c0_s41 = (direct_out_b36000001_c0_s13_use_e0_exclude_c0_s13 | direct_out_b36000001_c0_s40_use_e0_exclude_c0_s40);
wire direct_out_b36000001_c0_s43_use_e0_exclude_c0_s43 = (direct_out_b36000001_c0_s19_use_e0_exclude_c0_s19 | direct_out_b36000001_c0_s17_use_e0_exclude_c0_s17);
wire direct_out_b36000001_c0_s44_use_e0_exclude_c0_s44 = (direct_out_b36000001_c0_s21_use_e0_exclude_c0_s21 | direct_out_b36000001_c0_s41_use_e0_exclude_c0_s41);
wire direct_out_b36000001_c1_s1_use_e1_exclude_c1_s1;
wire [31:0] direct_out_b36000001_c1_s6_use_e1_exclude_c1_s6;
wire direct_out_b36000001_c1_s7_use_e1_exclude_c1_s7 = (!direct_out_b36000001_c1_s1_use_e1_exclude_c1_s1);
wire direct_out_b36000001_c1_s9_use_e1_exclude_c1_s9 = (|direct_out_b36000001_c1_s6_use_e1_exclude_c1_s6);
wire direct_out_b36000001_c2_s5_use_e2_exclude_c2_s5;
wire [31:0] direct_out_b36000001_c2_s57_use_e2_exclude_c2_s57;
wire [31:0] direct_out_b36000001_c2_s58_use_e2_exclude_c2_s58;
wire [31:0] direct_out_b36000001_c2_s59_use_e2_exclude_c2_s59;
wire [31:0] direct_out_b36000001_c2_s60_use_e2_exclude_c2_s60;
wire [31:0] direct_out_b36000001_c2_s61_use_e2_exclude_c2_s61;
wire [31:0] direct_out_b36000001_c2_s62_use_e2_exclude_c2_s62;
wire [31:0] direct_out_b36000001_c2_s63_use_e2_exclude_c2_s63;
wire [31:0] direct_out_b36000001_c2_s64_use_e2_exclude_c2_s64;
wire [31:0] direct_out_b36000001_c2_s65_use_e2_exclude_c2_s65;
wire blk36000001_r0_take_0;
wire blk36000001_r0_take_1;
wire blk36000001_r0_take_2;
wire blk36000001_r0_take_3;
wire blk36000001_r0_take_4;
wire blk36000001_r0_arrive = ((((blk36000001_r0_take_0 | blk36000001_r0_take_1) | blk36000001_r0_take_2) | blk36000001_r0_take_3) | blk36000001_r0_take_4);
wire stream_capture_b1_c1_p0_take_r0;
wire stream_capture_b1_c1_p0_present = (blk36000001_r0_c1_active & (stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0));
wire stream_capture_b1_c1_p0_write = ((blk36000001_r0_c1_commit & (!(stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0))) | stream_capture_b1_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b1_c1_p1_take_r0;
wire stream_capture_b1_c1_p1_ready_r0;
wire stream_capture_b1_c1_p1_write = ((blk36000001_r0_c1_commit & (!(stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0))) | stream_capture_b1_c1_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b1_c1_p2_take_r0;
wire stream_capture_b1_c1_p2_ready_r0;
wire stream_capture_b1_c1_p2_write = ((blk36000001_r0_c1_commit & (!(stream_capture_b1_c1_p2_full_r0 | stream_capture_b1_c1_p2_take_r0))) | stream_capture_b1_c1_p2_take_r0);
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire stream_capture_b1_c1_p3_take_r0;
wire stream_capture_b1_c1_p3_ready_r0;
wire stream_capture_b1_c1_p3_write = ((blk36000001_r0_c1_commit & (!(stream_capture_b1_c1_p3_full_r0 | stream_capture_b1_c1_p3_take_r0))) | stream_capture_b1_c1_p3_take_r0);
wire endpoint3_ready = endpoint3_ready_q;
wire endpoint3_handshake = (stream_pin_endpoint3_peer & endpoint3_ready);
wire stream_capture_b1_c1_p4_take_r0;
wire stream_capture_b1_c1_p4_ready_r0;
wire stream_capture_b1_c1_p4_write = ((blk36000001_r0_c1_commit & (!(stream_capture_b1_c1_p4_full_r0 | stream_capture_b1_c1_p4_take_r0))) | stream_capture_b1_c1_p4_take_r0);
wire endpoint4_ready = endpoint4_ready_q;
wire endpoint4_handshake = (stream_pin_endpoint4_peer & endpoint4_ready);
wire stream_capture_b1_c1_p5_take_r0;
wire stream_capture_b1_c1_p5_ready_r0;
wire stream_capture_b1_c1_p5_write = ((blk36000001_r0_c1_commit & (!(stream_capture_b1_c1_p5_full_r0 | stream_capture_b1_c1_p5_take_r0))) | stream_capture_b1_c1_p5_take_r0);
wire endpoint5_ready = endpoint5_ready_q;
wire endpoint5_handshake = (stream_pin_endpoint5_peer & endpoint5_ready);
wire stream_capture_b1_c1_p6_take_r0;
wire stream_capture_b1_c1_p6_ready_r0;
wire stream_capture_b1_c1_p6_write = ((blk36000001_r0_c1_commit & (!(stream_capture_b1_c1_p6_full_r0 | stream_capture_b1_c1_p6_take_r0))) | stream_capture_b1_c1_p6_take_r0);
wire endpoint6_ready = endpoint6_ready_q;
wire endpoint6_handshake = (stream_pin_endpoint6_peer & endpoint6_ready);
wire stream_capture_b1_c1_p8_take_r0;
wire stream_capture_b1_c1_p8_present = (blk36000001_r0_c1_active & (stream_capture_b1_c1_p8_full_r0 | stream_capture_b1_c1_p8_take_r0));
wire endpoint8_ready = endpoint8_ready_q;
wire endpoint8_handshake = (stream_pin_endpoint8_peer & endpoint8_ready);
wire stream_capture_b1_c0_p7_offer_credit = (blk36000001_r0_c0_active & stream_pin_endpoint7_offer_credit);
wire stream_capture_b1_c0_p7_credit_return_r0;
wire stream_offer_b1_c0_p7 = (blk36000001_r0_c0_active & direct_out_b36000001_c0_s37_use_e0_exclude_c0_s37);
wire endpoint7_release = (stream_capture_b1_c0_p7_credit_return_r0 & (!direct_out_b36000001_c0_s37_use_e0_exclude_c0_s37));
wire stream_capture_b1_c2_p9_ready_r0 = ((!blk36000001_stream_request_i124_r0) | stream_pin_endpoint9_available);
wire stream_offer_b1_c2_p9 = (blk36000001_r0_c2_commit & blk36000001_stream_request_i124_r0);
wire capture_b1_c0_s2_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s7_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s13_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s17_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s23_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s37_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s39_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s40_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s42_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s43_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s44_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c0_s45_enable_source_issue = blk36000001_commit[0];
wire capture_b1_c1_s4_enable_source_issue = blk36000001_commit[1];
wire capture_b1_c1_s5_enable_source_issue = blk36000001_commit[1];
wire capture_b1_c1_s9_enable_source_issue = blk36000001_commit[1];
wire capture_b1_c1_s10_enable_source_issue = blk36000001_commit[1];
wire capture_b1_c1_s11_enable_source_issue = blk36000001_commit[1];
wire capture_b1_c1_s12_enable_source_issue = blk36000001_commit[1];
wire capture_b1_c1_s13_enable_source_issue = blk36000001_commit[1];
wire [31:0] blk36000001_write_1_1_4235_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress0[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4194_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress1[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4195_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress2[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4196_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress3[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4197_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress4[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4198_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress5[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4199_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress6[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4200_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress7[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4201_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress8[31:0] : 32'd0);
wire blk36000001_write_1_1_4202_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress9 : 1'd0);
wire [31:0] blk36000001_write_1_1_4238_data = (stream_capture_b1_c1_p4_take_r0 ? stream_pin_endpoint4_ingress0[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4185_data = (stream_capture_b1_c1_p4_take_r0 ? stream_pin_endpoint4_ingress1[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4186_data = (stream_capture_b1_c1_p4_take_r0 ? stream_pin_endpoint4_ingress2[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4187_data = (stream_capture_b1_c1_p4_take_r0 ? stream_pin_endpoint4_ingress3[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4188_data = (stream_capture_b1_c1_p4_take_r0 ? stream_pin_endpoint4_ingress4[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4189_data = (stream_capture_b1_c1_p4_take_r0 ? stream_pin_endpoint4_ingress5[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4190_data = (stream_capture_b1_c1_p4_take_r0 ? stream_pin_endpoint4_ingress6[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4191_data = (stream_capture_b1_c1_p4_take_r0 ? stream_pin_endpoint4_ingress7[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4192_data = (stream_capture_b1_c1_p4_take_r0 ? stream_pin_endpoint4_ingress8[31:0] : 32'd0);
wire blk36000001_write_1_1_4193_data = (stream_capture_b1_c1_p4_take_r0 ? stream_pin_endpoint4_ingress9 : 1'd0);
wire [31:0] blk36000001_write_1_1_4241_data = (stream_capture_b1_c1_p3_take_r0 ? stream_pin_endpoint3_ingress0[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4176_data = (stream_capture_b1_c1_p3_take_r0 ? stream_pin_endpoint3_ingress1[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4177_data = (stream_capture_b1_c1_p3_take_r0 ? stream_pin_endpoint3_ingress2[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4178_data = (stream_capture_b1_c1_p3_take_r0 ? stream_pin_endpoint3_ingress3[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4179_data = (stream_capture_b1_c1_p3_take_r0 ? stream_pin_endpoint3_ingress4[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4180_data = (stream_capture_b1_c1_p3_take_r0 ? stream_pin_endpoint3_ingress5[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4181_data = (stream_capture_b1_c1_p3_take_r0 ? stream_pin_endpoint3_ingress6[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4182_data = (stream_capture_b1_c1_p3_take_r0 ? stream_pin_endpoint3_ingress7[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4183_data = (stream_capture_b1_c1_p3_take_r0 ? stream_pin_endpoint3_ingress8[31:0] : 32'd0);
wire blk36000001_write_1_1_4184_data = (stream_capture_b1_c1_p3_take_r0 ? stream_pin_endpoint3_ingress9 : 1'd0);
wire [31:0] blk36000001_write_1_1_4244_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress0[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4167_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress1[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4168_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress2[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4169_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress3[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4170_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress4[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4171_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress5[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4172_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress6[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4173_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress7[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4174_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress8[31:0] : 32'd0);
wire blk36000001_write_1_1_4175_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress9 : 1'd0);
wire [31:0] blk36000001_write_1_1_4247_data = (stream_capture_b1_c1_p6_take_r0 ? stream_pin_endpoint6_ingress0[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4158_data = (stream_capture_b1_c1_p6_take_r0 ? stream_pin_endpoint6_ingress1[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4159_data = (stream_capture_b1_c1_p6_take_r0 ? stream_pin_endpoint6_ingress2[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4160_data = (stream_capture_b1_c1_p6_take_r0 ? stream_pin_endpoint6_ingress3[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4161_data = (stream_capture_b1_c1_p6_take_r0 ? stream_pin_endpoint6_ingress4[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4162_data = (stream_capture_b1_c1_p6_take_r0 ? stream_pin_endpoint6_ingress5[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4163_data = (stream_capture_b1_c1_p6_take_r0 ? stream_pin_endpoint6_ingress6[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4164_data = (stream_capture_b1_c1_p6_take_r0 ? stream_pin_endpoint6_ingress7[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4165_data = (stream_capture_b1_c1_p6_take_r0 ? stream_pin_endpoint6_ingress8[31:0] : 32'd0);
wire blk36000001_write_1_1_4166_data = (stream_capture_b1_c1_p6_take_r0 ? stream_pin_endpoint6_ingress9 : 1'd0);
wire [31:0] blk36000001_write_1_1_4254_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress0[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4149_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress1[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4150_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress2[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4151_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress3[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4152_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress4[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4153_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress5[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4154_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress6[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4155_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress7[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4156_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress8[31:0] : 32'd0);
wire blk36000001_write_1_1_4157_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress9 : 1'd0);
wire [31:0] blk36000001_write_1_1_4327_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4138_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4139_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4140_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4141_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4142_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4143_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4144_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4145_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress8[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4146_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress9[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4147_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress10[31:0] : 32'd0);
wire [31:0] blk36000001_write_1_1_4148_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress11[31:0] : 32'd0);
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
reg [1:0] arch_r4106;
initial arch_r4106 = 0;
reg [1:0] arch_r4107;
initial arch_r4107 = 2'h2;
reg [31:0] arch_r4108;
initial arch_r4108 = 0;
reg [31:0] arch_r4109;
initial arch_r4109 = 0;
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
reg [31:0] arch_r4143;
initial arch_r4143 = 0;
reg [31:0] arch_r4144;
initial arch_r4144 = 0;
reg [31:0] arch_r4145;
initial arch_r4145 = 0;
reg [31:0] arch_r4146;
initial arch_r4146 = 0;
reg [31:0] arch_r4147;
initial arch_r4147 = 0;
reg [31:0] arch_r4148;
initial arch_r4148 = 0;
reg [31:0] arch_r4149;
initial arch_r4149 = 0;
reg [31:0] arch_r4150;
initial arch_r4150 = 0;
reg [31:0] arch_r4151;
initial arch_r4151 = 0;
reg [31:0] arch_r4152;
initial arch_r4152 = 0;
reg [31:0] arch_r4153;
initial arch_r4153 = 0;
reg [31:0] arch_r4154;
initial arch_r4154 = 0;
reg [31:0] arch_r4155;
initial arch_r4155 = 0;
reg [31:0] arch_r4156;
initial arch_r4156 = 0;
reg arch_r4157;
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
reg [31:0] arch_r4164;
initial arch_r4164 = 0;
reg [31:0] arch_r4165;
initial arch_r4165 = 0;
reg arch_r4166;
initial arch_r4166 = 0;
reg [31:0] arch_r4167;
initial arch_r4167 = 0;
reg [31:0] arch_r4168;
initial arch_r4168 = 0;
reg [31:0] arch_r4169;
initial arch_r4169 = 0;
reg [31:0] arch_r4170;
initial arch_r4170 = 0;
reg [31:0] arch_r4171;
initial arch_r4171 = 0;
reg [31:0] arch_r4172;
initial arch_r4172 = 0;
reg [31:0] arch_r4173;
initial arch_r4173 = 0;
reg [31:0] arch_r4174;
initial arch_r4174 = 0;
reg arch_r4175;
initial arch_r4175 = 0;
reg [31:0] arch_r4176;
initial arch_r4176 = 0;
reg [31:0] arch_r4177;
initial arch_r4177 = 0;
reg [31:0] arch_r4178;
initial arch_r4178 = 0;
reg [31:0] arch_r4179;
initial arch_r4179 = 0;
reg [31:0] arch_r4180;
initial arch_r4180 = 0;
reg [31:0] arch_r4181;
initial arch_r4181 = 0;
reg [31:0] arch_r4182;
initial arch_r4182 = 0;
reg [31:0] arch_r4183;
initial arch_r4183 = 0;
reg arch_r4184;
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
reg [31:0] arch_r4190;
initial arch_r4190 = 0;
reg [31:0] arch_r4191;
initial arch_r4191 = 0;
reg [31:0] arch_r4192;
initial arch_r4192 = 0;
reg arch_r4193;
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
reg arch_r4202;
initial arch_r4202 = 0;
reg arch_r4217;
initial arch_r4217 = 0;
reg arch_r4223;
initial arch_r4223 = 0;
reg arch_r4225;
initial arch_r4225 = 0;
reg arch_r4226;
initial arch_r4226 = 0;
reg [31:0] arch_r4235;
initial arch_r4235 = 0;
reg [31:0] arch_r4238;
initial arch_r4238 = 0;
reg [31:0] arch_r4241;
initial arch_r4241 = 0;
reg [31:0] arch_r4244;
initial arch_r4244 = 0;
reg [31:0] arch_r4247;
initial arch_r4247 = 0;
reg [31:0] arch_r4254;
initial arch_r4254 = 0;
reg [31:0] arch_r4327;
initial arch_r4327 = 0;
reg arch_r4329;
initial arch_r4329 = 0;
reg [1:0] arch_r4338;
initial arch_r4338 = 0;

// Producer-qualified local completion-value registers
reg lreg_b36000001_c0_s2_2;
reg lreg_b36000001_c0_s7_7;
reg lreg_b36000001_c0_s13_13;
reg lreg_b36000001_c0_s17_17;
reg lreg_b36000001_c0_s23_23;
reg lreg_b36000001_c0_s37_37;
reg lreg_b36000001_c0_s39_39;
reg lreg_b36000001_c0_s40_40;
reg lreg_b36000001_c0_s42_42;
reg lreg_b36000001_c0_s43_43;
reg lreg_b36000001_c0_s44_44;
reg [31:0] lreg_b36000001_c0_s45_45;
reg lreg_b36000001_c1_s4_4;
reg lreg_b36000001_c1_s5_5;
reg lreg_b36000001_c1_s9_9;
reg lreg_b36000001_c1_s10_10;
reg lreg_b36000001_c1_s11_11;
reg [1:0] lreg_b36000001_c1_s12_12;
reg lreg_b36000001_c1_s13_13;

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
assign stream_pin_endpoint4_field8 = stream_pin_endpoint4_ingress8;
assign stream_pin_endpoint4_field9 = stream_pin_endpoint4_ingress9;
assign stream_pin_endpoint5_available = stream_pin_endpoint5_peer;
assign stream_pin_endpoint5_handshake = endpoint5_handshake;
assign stream_pin_endpoint5_consume = endpoint5_handshake;
assign stream_pin_endpoint5_drained = 1'd1;
assign stream_pin_endpoint5_valid = stream_pin_endpoint5_peer;
assign stream_pin_endpoint5_ready = endpoint5_ready;
assign stream_pin_endpoint5_field0 = stream_pin_endpoint5_ingress0;
assign stream_pin_endpoint5_field1 = stream_pin_endpoint5_ingress1;
assign stream_pin_endpoint5_field2 = stream_pin_endpoint5_ingress2;
assign stream_pin_endpoint5_field3 = stream_pin_endpoint5_ingress3;
assign stream_pin_endpoint5_field4 = stream_pin_endpoint5_ingress4;
assign stream_pin_endpoint5_field5 = stream_pin_endpoint5_ingress5;
assign stream_pin_endpoint5_field6 = stream_pin_endpoint5_ingress6;
assign stream_pin_endpoint5_field7 = stream_pin_endpoint5_ingress7;
assign stream_pin_endpoint5_field8 = stream_pin_endpoint5_ingress8;
assign stream_pin_endpoint5_field9 = stream_pin_endpoint5_ingress9;
assign stream_pin_endpoint6_available = stream_pin_endpoint6_peer;
assign stream_pin_endpoint6_handshake = endpoint6_handshake;
assign stream_pin_endpoint6_consume = endpoint6_handshake;
assign stream_pin_endpoint6_drained = 1'd1;
assign stream_pin_endpoint6_valid = stream_pin_endpoint6_peer;
assign stream_pin_endpoint6_ready = endpoint6_ready;
assign stream_pin_endpoint6_field0 = stream_pin_endpoint6_ingress0;
assign stream_pin_endpoint6_field1 = stream_pin_endpoint6_ingress1;
assign stream_pin_endpoint6_field2 = stream_pin_endpoint6_ingress2;
assign stream_pin_endpoint6_field3 = stream_pin_endpoint6_ingress3;
assign stream_pin_endpoint6_field4 = stream_pin_endpoint6_ingress4;
assign stream_pin_endpoint6_field5 = stream_pin_endpoint6_ingress5;
assign stream_pin_endpoint6_field6 = stream_pin_endpoint6_ingress6;
assign stream_pin_endpoint6_field7 = stream_pin_endpoint6_ingress7;
assign stream_pin_endpoint6_field8 = stream_pin_endpoint6_ingress8;
assign stream_pin_endpoint6_field9 = stream_pin_endpoint6_ingress9;
assign stream_pin_endpoint8_available = stream_pin_endpoint8_peer;
assign stream_pin_endpoint8_handshake = endpoint8_handshake;
assign stream_pin_endpoint8_consume = endpoint8_handshake;
assign stream_pin_endpoint8_drained = 1'd1;
assign stream_pin_endpoint8_valid = stream_pin_endpoint8_peer;
assign stream_pin_endpoint8_ready = endpoint8_ready;
assign stream_pin_endpoint8_field0 = stream_pin_endpoint8_ingress0;
assign stream_pin_endpoint7_consume = 1'd0;
assign stream_pin_endpoint7_ready = 1'd0;
assign stream_pin_endpoint7_reserved = 1'd0;
assign stream_pin_endpoint7_quota = 1'd0;
assign stream_pin_endpoint7_enqueue = stream_offer_b1_c0_p7;
assign stream_pin_endpoint7_release = endpoint7_release;
assign stream_pin_endpoint7_publication = 1'd1;
assign stream_pin_endpoint7_field0 = 8'd1;
assign stream_pin_endpoint9_consume = 1'd0;
assign stream_pin_endpoint9_ready = 1'd0;
assign stream_pin_endpoint9_reserved = 1'd0;
assign stream_pin_endpoint9_quota = blk36000001_r0_c2_active;
assign stream_pin_endpoint9_enqueue = stream_offer_b1_c2_p9;
assign stream_pin_endpoint9_release = 1'd0;
assign stream_pin_endpoint9_publication = 1'd1;
assign stream_pin_endpoint9_field0 = direct_out_b36000001_c2_s57_use_e2_exclude_c2_s57;
assign stream_pin_endpoint9_field1 = direct_out_b36000001_c2_s58_use_e2_exclude_c2_s58;
assign stream_pin_endpoint9_field2 = direct_out_b36000001_c2_s59_use_e2_exclude_c2_s59;
assign stream_pin_endpoint9_field3 = direct_out_b36000001_c2_s60_use_e2_exclude_c2_s60;
assign stream_pin_endpoint9_field4 = direct_out_b36000001_c2_s61_use_e2_exclude_c2_s61;
assign stream_pin_endpoint9_field5 = direct_out_b36000001_c2_s62_use_e2_exclude_c2_s62;
assign stream_pin_endpoint9_field6 = direct_out_b36000001_c2_s63_use_e2_exclude_c2_s63;
assign stream_pin_endpoint9_field7 = direct_out_b36000001_c2_s64_use_e2_exclude_c2_s64;
assign stream_pin_endpoint9_field8 = direct_out_b36000001_c2_s65_use_e2_exclude_c2_s65;
assign stream_pin_endpoint9_field9 = direct_out_b36000001_c2_s5_use_e2_exclude_c2_s5;
wire direct_out_b36000001_c0_s2_use_e0_exclude_c0_s2 = (!(|arch_r4108));
assign direct_out_b36000001_c0_s18_use_e0_exclude_c0_s18 = ($unsigned(arch_r4109) == $unsigned(32'd5));
assign direct_out_b36000001_c0_s16_use_e0_exclude_c0_s16 = ($unsigned(arch_r4109) == $unsigned(32'd1));
assign direct_out_b36000001_c0_s20_use_e0_exclude_c0_s20 = ($unsigned(arch_r4109) == $unsigned(32'd2));
assign direct_out_b36000001_c0_s12_use_e0_exclude_c0_s12 = ($unsigned(arch_r4109) == $unsigned(32'd3));
assign direct_out_b36000001_c0_s10_use_e0_exclude_c0_s10 = ($unsigned(arch_r4109) == $unsigned(32'd4));
assign direct_out_b36000001_c0_s1_use_e0_exclude_c0_s1 = {{6{1'b0}}, arch_r4107};
assign direct_out_b36000001_c0_s4_use_e0_exclude_c0_s4 = ($signed(32'd1) < $signed(arch_r4108));
assign direct_out_b36000001_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4106};
assign direct_out_b36000001_c0_s6_use_e0_exclude_c0_s6 = (|arch_r4108);
assign direct_out_b36000001_c0_s35_use_e0_exclude_c0_s35 = (direct_out_b36000001_c0_s34_use_e0_exclude_c0_s34 ? stream_capture_b1_c0_p7_offer_credit : 1'd0);
assign blk36000001_stream_request_i124_r0 = lreg_b36000001_c0_s7_7;
assign blk36000001_r0_c1_ready = (((((stream_capture_b1_c1_p1_ready_r0 & stream_capture_b1_c1_p2_ready_r0) & stream_capture_b1_c1_p3_ready_r0) & stream_capture_b1_c1_p4_ready_r0) & stream_capture_b1_c1_p5_ready_r0) & stream_capture_b1_c1_p6_ready_r0);
assign blk36000001_r0_c2_commit = (blk36000001_r0_c2_active & stream_capture_b1_c2_p9_ready_r0);
wire blk36000001_r0_step = ((blk36000001_r0_live & ((!blk36000001_r0_c1_active) | blk36000001_r0_c1_ready)) & ((!blk36000001_r0_c2_active) | stream_capture_b1_c2_p9_ready_r0));
wire direct_out_b36000001_c0_s42_use_e0_exclude_c0_s42 = arch_r4107[0];
wire [31:0] direct_out_b36000001_c0_s45_use_e0_exclude_c0_s45 = (arch_r4108 + 32'd4294967295);
wire direct_out_b36000001_c1_s0_use_e1_exclude_c1_s0 = (lreg_b36000001_c0_s2_2 ? stream_capture_b1_c1_p0_present : 1'd0);
assign direct_out_b36000001_c1_s1_use_e1_exclude_c1_s1 = (lreg_b36000001_c0_s23_23 ? stream_capture_b1_c1_p8_present : 1'd0);
wire direct_out_b36000001_c1_s4_use_e1_exclude_c1_s4 = (direct_out_b36000001_c1_s1_use_e1_exclude_c1_s1 & lreg_b36000001_c0_s23_23);
wire direct_out_b36000001_c1_s5_use_e1_exclude_c1_s5 = (lreg_b36000001_c0_s2_2 & direct_out_b36000001_c1_s0_use_e1_exclude_c1_s0);
assign direct_out_b36000001_c1_s6_use_e1_exclude_c1_s6 = (arch_r4108 | {{31{1'b0}}, direct_out_b36000001_c1_s0_use_e1_exclude_c1_s0});
wire direct_out_b36000001_c1_s8_use_e1_exclude_c1_s8 = (direct_out_b36000001_c1_s7_use_e1_exclude_c1_s7 & lreg_b36000001_c0_s23_23);
wire direct_out_b36000001_c1_s10_use_e1_exclude_c1_s10 = (lreg_b36000001_c0_s7_7 | direct_out_b36000001_c1_s4_use_e1_exclude_c1_s4);
wire direct_out_b36000001_c1_s11_use_e1_exclude_c1_s11 = (lreg_b36000001_c0_s37_37 | direct_out_b36000001_c1_s10_use_e1_exclude_c1_s10);
wire [1:0] direct_out_b36000001_c1_s12_use_e1_exclude_c1_s12 = (direct_out_b36000001_c1_s8_use_e1_exclude_c1_s8 ? arch_r4106 : 2'd0);
wire direct_out_b36000001_c1_s13_use_e1_exclude_c1_s13 = (lreg_b36000001_c0_s7_7 | direct_out_b36000001_c1_s5_use_e1_exclude_c1_s5);
wire direct_out_b36000001_c2_s0_use_e2_exclude_c2_s0 = (lreg_b36000001_c0_s39_39 ? lreg_b36000001_c0_s42_42 : arch_r4202);
wire direct_out_b36000001_c2_s1_use_e2_exclude_c2_s1 = (lreg_b36000001_c0_s17_17 ? arch_r4175 : arch_r4166);
wire direct_out_b36000001_c2_s2_use_e2_exclude_c2_s2 = (lreg_b36000001_c0_s13_13 ? arch_r4193 : arch_r4184);
wire direct_out_b36000001_c2_s3_use_e2_exclude_c2_s3 = (lreg_b36000001_c0_s40_40 ? direct_out_b36000001_c2_s0_use_e2_exclude_c2_s0 : direct_out_b36000001_c2_s2_use_e2_exclude_c2_s2);
wire direct_out_b36000001_c2_s4_use_e2_exclude_c2_s4 = (lreg_b36000001_c0_s43_43 ? direct_out_b36000001_c2_s1_use_e2_exclude_c2_s1 : arch_r4157);
assign direct_out_b36000001_c2_s5_use_e2_exclude_c2_s5 = (lreg_b36000001_c0_s44_44 ? direct_out_b36000001_c2_s3_use_e2_exclude_c2_s3 : direct_out_b36000001_c2_s4_use_e2_exclude_c2_s4);
wire [31:0] direct_out_b36000001_c2_s6_use_e2_exclude_c2_s6 = (lreg_b36000001_c0_s39_39 ? arch_r4097 : arch_r4235);
wire [31:0] direct_out_b36000001_c2_s7_use_e2_exclude_c2_s7 = (lreg_b36000001_c0_s39_39 ? arch_r4098 : arch_r4194);
wire [31:0] direct_out_b36000001_c2_s8_use_e2_exclude_c2_s8 = (lreg_b36000001_c0_s39_39 ? arch_r4099 : arch_r4195);
wire [31:0] direct_out_b36000001_c2_s9_use_e2_exclude_c2_s9 = (lreg_b36000001_c0_s39_39 ? arch_r4100 : arch_r4196);
wire [31:0] direct_out_b36000001_c2_s10_use_e2_exclude_c2_s10 = (lreg_b36000001_c0_s39_39 ? arch_r4101 : arch_r4197);
wire [31:0] direct_out_b36000001_c2_s11_use_e2_exclude_c2_s11 = (lreg_b36000001_c0_s39_39 ? arch_r4102 : arch_r4198);
wire [31:0] direct_out_b36000001_c2_s12_use_e2_exclude_c2_s12 = (lreg_b36000001_c0_s39_39 ? arch_r4103 : arch_r4199);
wire [31:0] direct_out_b36000001_c2_s13_use_e2_exclude_c2_s13 = (lreg_b36000001_c0_s39_39 ? arch_r4104 : arch_r4200);
wire [31:0] direct_out_b36000001_c2_s14_use_e2_exclude_c2_s14 = (lreg_b36000001_c0_s39_39 ? arch_r4105 : arch_r4201);
wire [1:0] direct_out_b36000001_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b36000001_c2_s5_use_e2_exclude_c2_s5 ? 2'd0 : arch_r4106);
wire [31:0] direct_out_b36000001_c2_s16_use_e2_exclude_c2_s16 = (lreg_b36000001_c0_s17_17 ? arch_r4244 : arch_r4247);
wire [31:0] direct_out_b36000001_c2_s17_use_e2_exclude_c2_s17 = (lreg_b36000001_c0_s13_13 ? arch_r4238 : arch_r4241);
wire [31:0] direct_out_b36000001_c2_s18_use_e2_exclude_c2_s18 = (lreg_b36000001_c0_s17_17 ? arch_r4167 : arch_r4158);
wire [31:0] direct_out_b36000001_c2_s19_use_e2_exclude_c2_s19 = (lreg_b36000001_c0_s13_13 ? arch_r4185 : arch_r4176);
wire [31:0] direct_out_b36000001_c2_s20_use_e2_exclude_c2_s20 = (lreg_b36000001_c0_s17_17 ? arch_r4168 : arch_r4159);
wire [31:0] direct_out_b36000001_c2_s21_use_e2_exclude_c2_s21 = (lreg_b36000001_c0_s13_13 ? arch_r4186 : arch_r4177);
wire [31:0] direct_out_b36000001_c2_s22_use_e2_exclude_c2_s22 = (lreg_b36000001_c0_s17_17 ? arch_r4169 : arch_r4160);
wire [31:0] direct_out_b36000001_c2_s23_use_e2_exclude_c2_s23 = (lreg_b36000001_c0_s13_13 ? arch_r4187 : arch_r4178);
wire [31:0] direct_out_b36000001_c2_s24_use_e2_exclude_c2_s24 = (lreg_b36000001_c0_s17_17 ? arch_r4170 : arch_r4161);
wire [31:0] direct_out_b36000001_c2_s25_use_e2_exclude_c2_s25 = (lreg_b36000001_c0_s13_13 ? arch_r4188 : arch_r4179);
wire [31:0] direct_out_b36000001_c2_s26_use_e2_exclude_c2_s26 = (lreg_b36000001_c0_s17_17 ? arch_r4171 : arch_r4162);
wire [31:0] direct_out_b36000001_c2_s27_use_e2_exclude_c2_s27 = (lreg_b36000001_c0_s13_13 ? arch_r4189 : arch_r4180);
wire [31:0] direct_out_b36000001_c2_s28_use_e2_exclude_c2_s28 = (lreg_b36000001_c0_s17_17 ? arch_r4172 : arch_r4163);
wire [31:0] direct_out_b36000001_c2_s29_use_e2_exclude_c2_s29 = (lreg_b36000001_c0_s13_13 ? arch_r4190 : arch_r4181);
wire [31:0] direct_out_b36000001_c2_s30_use_e2_exclude_c2_s30 = (lreg_b36000001_c0_s17_17 ? arch_r4173 : arch_r4164);
wire [31:0] direct_out_b36000001_c2_s31_use_e2_exclude_c2_s31 = (lreg_b36000001_c0_s13_13 ? arch_r4191 : arch_r4182);
wire [31:0] direct_out_b36000001_c2_s32_use_e2_exclude_c2_s32 = (lreg_b36000001_c0_s17_17 ? arch_r4174 : arch_r4165);
wire [31:0] direct_out_b36000001_c2_s33_use_e2_exclude_c2_s33 = (lreg_b36000001_c0_s13_13 ? arch_r4192 : arch_r4183);
wire direct_out_b36000001_c2_s34_use_e2_exclude_c2_s34 = (|arch_r4148);
wire [1:0] direct_out_b36000001_c2_s35_use_e2_exclude_c2_s35 = (lreg_b36000001_c1_s4_4 ? 2'd2 : direct_out_b36000001_c2_s15_use_e2_exclude_c2_s15);
wire [31:0] direct_out_b36000001_c2_s36_use_e2_exclude_c2_s36 = (lreg_b36000001_c0_s40_40 ? direct_out_b36000001_c2_s6_use_e2_exclude_c2_s6 : direct_out_b36000001_c2_s17_use_e2_exclude_c2_s17);
wire [31:0] direct_out_b36000001_c2_s37_use_e2_exclude_c2_s37 = (lreg_b36000001_c0_s40_40 ? direct_out_b36000001_c2_s7_use_e2_exclude_c2_s7 : direct_out_b36000001_c2_s19_use_e2_exclude_c2_s19);
wire [31:0] direct_out_b36000001_c2_s38_use_e2_exclude_c2_s38 = (lreg_b36000001_c0_s40_40 ? direct_out_b36000001_c2_s8_use_e2_exclude_c2_s8 : direct_out_b36000001_c2_s21_use_e2_exclude_c2_s21);
wire [31:0] direct_out_b36000001_c2_s39_use_e2_exclude_c2_s39 = (lreg_b36000001_c0_s40_40 ? direct_out_b36000001_c2_s9_use_e2_exclude_c2_s9 : direct_out_b36000001_c2_s23_use_e2_exclude_c2_s23);
wire [31:0] direct_out_b36000001_c2_s40_use_e2_exclude_c2_s40 = (lreg_b36000001_c0_s40_40 ? direct_out_b36000001_c2_s10_use_e2_exclude_c2_s10 : direct_out_b36000001_c2_s25_use_e2_exclude_c2_s25);
wire [31:0] direct_out_b36000001_c2_s41_use_e2_exclude_c2_s41 = (lreg_b36000001_c0_s40_40 ? direct_out_b36000001_c2_s11_use_e2_exclude_c2_s11 : direct_out_b36000001_c2_s27_use_e2_exclude_c2_s27);
wire [31:0] direct_out_b36000001_c2_s42_use_e2_exclude_c2_s42 = (lreg_b36000001_c0_s40_40 ? direct_out_b36000001_c2_s12_use_e2_exclude_c2_s12 : direct_out_b36000001_c2_s29_use_e2_exclude_c2_s29);
wire [31:0] direct_out_b36000001_c2_s43_use_e2_exclude_c2_s43 = (lreg_b36000001_c0_s40_40 ? direct_out_b36000001_c2_s13_use_e2_exclude_c2_s13 : direct_out_b36000001_c2_s31_use_e2_exclude_c2_s31);
wire [31:0] direct_out_b36000001_c2_s44_use_e2_exclude_c2_s44 = (lreg_b36000001_c0_s40_40 ? direct_out_b36000001_c2_s14_use_e2_exclude_c2_s14 : direct_out_b36000001_c2_s33_use_e2_exclude_c2_s33);
wire [31:0] direct_out_b36000001_c2_s45_use_e2_exclude_c2_s45 = (lreg_b36000001_c1_s5_5 ? arch_r4138 : lreg_b36000001_c0_s45_45);
wire [31:0] direct_out_b36000001_c2_s46_use_e2_exclude_c2_s46 = (lreg_b36000001_c0_s43_43 ? direct_out_b36000001_c2_s16_use_e2_exclude_c2_s16 : arch_r4254);
wire [31:0] direct_out_b36000001_c2_s47_use_e2_exclude_c2_s47 = (lreg_b36000001_c0_s43_43 ? direct_out_b36000001_c2_s18_use_e2_exclude_c2_s18 : arch_r4149);
wire [31:0] direct_out_b36000001_c2_s48_use_e2_exclude_c2_s48 = (lreg_b36000001_c0_s43_43 ? direct_out_b36000001_c2_s20_use_e2_exclude_c2_s20 : arch_r4150);
wire [31:0] direct_out_b36000001_c2_s49_use_e2_exclude_c2_s49 = (lreg_b36000001_c0_s43_43 ? direct_out_b36000001_c2_s22_use_e2_exclude_c2_s22 : arch_r4151);
wire [31:0] direct_out_b36000001_c2_s50_use_e2_exclude_c2_s50 = (lreg_b36000001_c0_s43_43 ? direct_out_b36000001_c2_s24_use_e2_exclude_c2_s24 : arch_r4152);
wire [31:0] direct_out_b36000001_c2_s51_use_e2_exclude_c2_s51 = (lreg_b36000001_c0_s43_43 ? direct_out_b36000001_c2_s26_use_e2_exclude_c2_s26 : arch_r4153);
wire [31:0] direct_out_b36000001_c2_s52_use_e2_exclude_c2_s52 = (lreg_b36000001_c0_s43_43 ? direct_out_b36000001_c2_s28_use_e2_exclude_c2_s28 : arch_r4154);
wire [31:0] direct_out_b36000001_c2_s53_use_e2_exclude_c2_s53 = (lreg_b36000001_c0_s43_43 ? direct_out_b36000001_c2_s30_use_e2_exclude_c2_s30 : arch_r4155);
wire [31:0] direct_out_b36000001_c2_s54_use_e2_exclude_c2_s54 = (lreg_b36000001_c0_s43_43 ? direct_out_b36000001_c2_s32_use_e2_exclude_c2_s32 : arch_r4156);
wire [1:0] direct_out_b36000001_c2_s55_use_e2_exclude_c2_s55 = (lreg_b36000001_c1_s10_10 ? direct_out_b36000001_c2_s35_use_e2_exclude_c2_s35 : 2'd1);
wire [1:0] direct_out_b36000001_c2_s56_use_e2_exclude_c2_s56 = (lreg_b36000001_c1_s5_5 ? {{1{1'b0}}, direct_out_b36000001_c2_s34_use_e2_exclude_c2_s34} : 2'd2);
assign direct_out_b36000001_c2_s57_use_e2_exclude_c2_s57 = (lreg_b36000001_c0_s44_44 ? direct_out_b36000001_c2_s36_use_e2_exclude_c2_s36 : direct_out_b36000001_c2_s46_use_e2_exclude_c2_s46);
assign direct_out_b36000001_c2_s58_use_e2_exclude_c2_s58 = (lreg_b36000001_c0_s44_44 ? direct_out_b36000001_c2_s37_use_e2_exclude_c2_s37 : direct_out_b36000001_c2_s47_use_e2_exclude_c2_s47);
assign direct_out_b36000001_c2_s59_use_e2_exclude_c2_s59 = (lreg_b36000001_c0_s44_44 ? direct_out_b36000001_c2_s38_use_e2_exclude_c2_s38 : direct_out_b36000001_c2_s48_use_e2_exclude_c2_s48);
assign direct_out_b36000001_c2_s60_use_e2_exclude_c2_s60 = (lreg_b36000001_c0_s44_44 ? direct_out_b36000001_c2_s39_use_e2_exclude_c2_s39 : direct_out_b36000001_c2_s49_use_e2_exclude_c2_s49);
assign direct_out_b36000001_c2_s61_use_e2_exclude_c2_s61 = (lreg_b36000001_c0_s44_44 ? direct_out_b36000001_c2_s40_use_e2_exclude_c2_s40 : direct_out_b36000001_c2_s50_use_e2_exclude_c2_s50);
assign direct_out_b36000001_c2_s62_use_e2_exclude_c2_s62 = (lreg_b36000001_c0_s44_44 ? direct_out_b36000001_c2_s41_use_e2_exclude_c2_s41 : direct_out_b36000001_c2_s51_use_e2_exclude_c2_s51);
assign direct_out_b36000001_c2_s63_use_e2_exclude_c2_s63 = (lreg_b36000001_c0_s44_44 ? direct_out_b36000001_c2_s42_use_e2_exclude_c2_s42 : direct_out_b36000001_c2_s52_use_e2_exclude_c2_s52);
assign direct_out_b36000001_c2_s64_use_e2_exclude_c2_s64 = (lreg_b36000001_c0_s44_44 ? direct_out_b36000001_c2_s43_use_e2_exclude_c2_s43 : direct_out_b36000001_c2_s53_use_e2_exclude_c2_s53);
assign direct_out_b36000001_c2_s65_use_e2_exclude_c2_s65 = (lreg_b36000001_c0_s44_44 ? direct_out_b36000001_c2_s44_use_e2_exclude_c2_s44 : direct_out_b36000001_c2_s54_use_e2_exclude_c2_s54);
wire [31:0] direct_out_b36000001_c2_s68_use_e2_exclude_c2_s68 = (lreg_b36000001_c1_s5_5 ? arch_r4139 : arch_r4097);
wire [31:0] direct_out_b36000001_c2_s69_use_e2_exclude_c2_s69 = (lreg_b36000001_c1_s5_5 ? arch_r4140 : arch_r4098);
wire [31:0] direct_out_b36000001_c2_s70_use_e2_exclude_c2_s70 = (lreg_b36000001_c1_s5_5 ? arch_r4141 : arch_r4099);
wire [31:0] direct_out_b36000001_c2_s71_use_e2_exclude_c2_s71 = (lreg_b36000001_c1_s5_5 ? arch_r4142 : arch_r4100);
wire [31:0] direct_out_b36000001_c2_s72_use_e2_exclude_c2_s72 = (lreg_b36000001_c1_s5_5 ? arch_r4143 : arch_r4101);
wire [31:0] direct_out_b36000001_c2_s73_use_e2_exclude_c2_s73 = (lreg_b36000001_c1_s5_5 ? arch_r4144 : arch_r4102);
wire [31:0] direct_out_b36000001_c2_s74_use_e2_exclude_c2_s74 = (lreg_b36000001_c1_s5_5 ? arch_r4145 : arch_r4103);
wire [31:0] direct_out_b36000001_c2_s75_use_e2_exclude_c2_s75 = (lreg_b36000001_c1_s5_5 ? arch_r4146 : arch_r4104);
wire [31:0] direct_out_b36000001_c2_s76_use_e2_exclude_c2_s76 = (lreg_b36000001_c1_s13_13 ? arch_r4147 : arch_r4105);
wire [1:0] direct_out_b36000001_c2_s77_use_e2_exclude_c2_s77 = (lreg_b36000001_c1_s11_11 ? direct_out_b36000001_c2_s55_use_e2_exclude_c2_s55 : lreg_b36000001_c1_s12_12);
wire [1:0] direct_out_b36000001_c2_s78_use_e2_exclude_c2_s78 = (lreg_b36000001_c1_s13_13 ? direct_out_b36000001_c2_s56_use_e2_exclude_c2_s56 : arch_r4107);
wire [31:0] direct_out_b36000001_c2_s79_use_e2_exclude_c2_s79 = (lreg_b36000001_c1_s13_13 ? direct_out_b36000001_c2_s45_use_e2_exclude_c2_s45 : {{31{1'b0}}, lreg_b36000001_c1_s9_9});
wire [31:0] direct_out_b36000001_c2_s80_use_e2_exclude_c2_s80 = (lreg_b36000001_c1_s5_5 ? arch_r4327 : arch_r4109);
assign blk36000001_r0_take_0 = (blk36000001_r0_c2_commit & arch_r4329);
assign blk36000001_r0_take_1 = ((blk36000001_r0_c2_commit & (!arch_r4329)) & arch_r4217);
assign blk36000001_r0_take_2 = (((blk36000001_r0_c2_commit & (!arch_r4329)) & (!arch_r4217)) & arch_r4226);
assign blk36000001_r0_take_3 = ((((blk36000001_r0_c2_commit & (!arch_r4329)) & (!arch_r4217)) & (!arch_r4226)) & arch_r4225);
assign blk36000001_r0_take_4 = ((((blk36000001_r0_c2_commit & (!arch_r4329)) & (!arch_r4217)) & (!arch_r4226)) & (!arch_r4225));
assign stream_capture_b1_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake)))) & (blk36000001_r0_c0_active & direct_out_b36000001_c0_s2_use_e0_exclude_c0_s2)) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b1_c1_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
assign stream_capture_b1_c1_p1_ready_r0 = ((stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0) | ((!stream_capture_b1_c1_p1_requested_r0) & (!(endpoint1_ready & (!input_capture_p1_owner_q)))));
wire input_capture_p1_next_owner = (((!(endpoint1_ready & (!endpoint1_handshake))) & ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s29_use_e0_exclude_c0_s29) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p1_requested_r0)) & (!((stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit))) ? 1'd0 : input_capture_p1_owner_q);
assign stream_capture_b1_c1_p2_take_r0 = (endpoint2_handshake & (!input_capture_p2_owner_q));
assign stream_capture_b1_c1_p2_ready_r0 = ((stream_capture_b1_c1_p2_full_r0 | stream_capture_b1_c1_p2_take_r0) | ((!stream_capture_b1_c1_p2_requested_r0) & (!(endpoint2_ready & (!input_capture_p2_owner_q)))));
wire input_capture_p2_next_owner = (((!(endpoint2_ready & (!endpoint2_handshake))) & ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s17_use_e0_exclude_c0_s17) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p2_requested_r0)) & (!((stream_capture_b1_c1_p2_full_r0 | stream_capture_b1_c1_p2_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit))) ? 1'd0 : input_capture_p2_owner_q);
assign stream_capture_b1_c1_p3_take_r0 = (endpoint3_handshake & (!input_capture_p3_owner_q));
assign stream_capture_b1_c1_p3_ready_r0 = ((stream_capture_b1_c1_p3_full_r0 | stream_capture_b1_c1_p3_take_r0) | ((!stream_capture_b1_c1_p3_requested_r0) & (!(endpoint3_ready & (!input_capture_p3_owner_q)))));
wire input_capture_p3_next_owner = (((!(endpoint3_ready & (!endpoint3_handshake))) & ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s21_use_e0_exclude_c0_s21) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p3_requested_r0)) & (!((stream_capture_b1_c1_p3_full_r0 | stream_capture_b1_c1_p3_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit))) ? 1'd0 : input_capture_p3_owner_q);
assign stream_capture_b1_c1_p4_take_r0 = (endpoint4_handshake & (!input_capture_p4_owner_q));
assign stream_capture_b1_c1_p4_ready_r0 = ((stream_capture_b1_c1_p4_full_r0 | stream_capture_b1_c1_p4_take_r0) | ((!stream_capture_b1_c1_p4_requested_r0) & (!(endpoint4_ready & (!input_capture_p4_owner_q)))));
wire input_capture_p4_next_owner = (((!(endpoint4_ready & (!endpoint4_handshake))) & ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s13_use_e0_exclude_c0_s13) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p4_requested_r0)) & (!((stream_capture_b1_c1_p4_full_r0 | stream_capture_b1_c1_p4_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit))) ? 1'd0 : input_capture_p4_owner_q);
assign stream_capture_b1_c1_p5_take_r0 = (endpoint5_handshake & (!input_capture_p5_owner_q));
assign stream_capture_b1_c1_p5_ready_r0 = ((stream_capture_b1_c1_p5_full_r0 | stream_capture_b1_c1_p5_take_r0) | ((!stream_capture_b1_c1_p5_requested_r0) & (!(endpoint5_ready & (!input_capture_p5_owner_q)))));
wire input_capture_p5_next_owner = (((!(endpoint5_ready & (!endpoint5_handshake))) & ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s11_use_e0_exclude_c0_s11) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p5_requested_r0)) & (!((stream_capture_b1_c1_p5_full_r0 | stream_capture_b1_c1_p5_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit))) ? 1'd0 : input_capture_p5_owner_q);
assign stream_capture_b1_c1_p6_take_r0 = (endpoint6_handshake & (!input_capture_p6_owner_q));
assign stream_capture_b1_c1_p6_ready_r0 = ((stream_capture_b1_c1_p6_full_r0 | stream_capture_b1_c1_p6_take_r0) | ((!stream_capture_b1_c1_p6_requested_r0) & (!(endpoint6_ready & (!input_capture_p6_owner_q)))));
wire input_capture_p6_next_owner = (((!(endpoint6_ready & (!endpoint6_handshake))) & ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s19_use_e0_exclude_c0_s19) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p6_requested_r0)) & (!((stream_capture_b1_c1_p6_full_r0 | stream_capture_b1_c1_p6_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit))) ? 1'd0 : input_capture_p6_owner_q);
assign stream_capture_b1_c1_p8_take_r0 = (endpoint8_handshake & (!input_capture_p8_owner_q));
wire input_capture_p8_next_owner = (((!(input_capture_p8_owner_q & (endpoint8_ready & (!endpoint8_handshake)))) & (blk36000001_r0_c0_active & direct_out_b36000001_c0_s23_use_e0_exclude_c0_s23)) ? 1'd0 : input_capture_p8_owner_q);
assign stream_capture_b1_c0_p7_credit_return_r0 = (blk36000001_r0_c0_active & arch_r4223);
always @(posedge clk) begin
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk36000001_r0_token_q <= 1'd0;
    else blk36000001_r0_token_q <= ((((((blk36000001_r0_take_0 | blk36000001_r0_take_1) | blk36000001_r0_take_2) | blk36000001_r0_take_3) | blk36000001_r0_take_4) | (blk36000001_r0_token_q & (!((((blk36000001_r0_take_0 | blk36000001_r0_take_1) | blk36000001_r0_take_2) | blk36000001_r0_take_3) | blk36000001_r0_take_4)))) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk36000001_tok_r0 <= 3'd1;
    else blk36000001_tok_r0 <= (blk36000001_r0_arrive ? 3'd1 : ((blk36000001_r0_live & blk36000001_r0_step) ? ((blk36000001_tok_r0 << 1) | blk36000001_r0_c2_active) : blk36000001_tok_r0));
    if (!rst_n) stream_capture_b1_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p0_full_r0 <= ((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk36000001_r0_c1_commit));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake))) | (blk36000001_r0_c0_active & direct_out_b36000001_c0_s2_use_e0_exclude_c0_s2));
    if (!rst_n) stream_capture_b1_c1_p1_requested_r0 <= 1'd0;
    else stream_capture_b1_c1_p1_requested_r0 <= (blk36000001_r0_c0_active ? direct_out_b36000001_c0_s29_use_e0_exclude_c0_s29 : stream_capture_b1_c1_p1_requested_r0);
    if (!rst_n) stream_capture_b1_c1_p1_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p1_full_r0 <= ((stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0) & (!blk36000001_r0_c1_commit));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((endpoint1_ready & (!endpoint1_handshake)) | ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s29_use_e0_exclude_c0_s29) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p1_requested_r0)) & (!((stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit)));
    if (!rst_n) stream_capture_b1_c1_p2_requested_r0 <= 1'd0;
    else stream_capture_b1_c1_p2_requested_r0 <= (blk36000001_r0_c0_active ? direct_out_b36000001_c0_s17_use_e0_exclude_c0_s17 : stream_capture_b1_c1_p2_requested_r0);
    if (!rst_n) stream_capture_b1_c1_p2_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p2_full_r0 <= ((stream_capture_b1_c1_p2_full_r0 | stream_capture_b1_c1_p2_take_r0) & (!blk36000001_r0_c1_commit));
    if (!rst_n) input_capture_p2_owner_q <= 1'd0;
    else input_capture_p2_owner_q <= input_capture_p2_next_owner;
    if (!rst_n) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ((endpoint2_ready & (!endpoint2_handshake)) | ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s17_use_e0_exclude_c0_s17) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p2_requested_r0)) & (!((stream_capture_b1_c1_p2_full_r0 | stream_capture_b1_c1_p2_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit)));
    if (!rst_n) stream_capture_b1_c1_p3_requested_r0 <= 1'd0;
    else stream_capture_b1_c1_p3_requested_r0 <= (blk36000001_r0_c0_active ? direct_out_b36000001_c0_s21_use_e0_exclude_c0_s21 : stream_capture_b1_c1_p3_requested_r0);
    if (!rst_n) stream_capture_b1_c1_p3_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p3_full_r0 <= ((stream_capture_b1_c1_p3_full_r0 | stream_capture_b1_c1_p3_take_r0) & (!blk36000001_r0_c1_commit));
    if (!rst_n) input_capture_p3_owner_q <= 1'd0;
    else input_capture_p3_owner_q <= input_capture_p3_next_owner;
    if (!rst_n) endpoint3_ready_q <= 1'd0;
    else endpoint3_ready_q <= ((endpoint3_ready & (!endpoint3_handshake)) | ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s21_use_e0_exclude_c0_s21) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p3_requested_r0)) & (!((stream_capture_b1_c1_p3_full_r0 | stream_capture_b1_c1_p3_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit)));
    if (!rst_n) stream_capture_b1_c1_p4_requested_r0 <= 1'd0;
    else stream_capture_b1_c1_p4_requested_r0 <= (blk36000001_r0_c0_active ? direct_out_b36000001_c0_s13_use_e0_exclude_c0_s13 : stream_capture_b1_c1_p4_requested_r0);
    if (!rst_n) stream_capture_b1_c1_p4_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p4_full_r0 <= ((stream_capture_b1_c1_p4_full_r0 | stream_capture_b1_c1_p4_take_r0) & (!blk36000001_r0_c1_commit));
    if (!rst_n) input_capture_p4_owner_q <= 1'd0;
    else input_capture_p4_owner_q <= input_capture_p4_next_owner;
    if (!rst_n) endpoint4_ready_q <= 1'd0;
    else endpoint4_ready_q <= ((endpoint4_ready & (!endpoint4_handshake)) | ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s13_use_e0_exclude_c0_s13) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p4_requested_r0)) & (!((stream_capture_b1_c1_p4_full_r0 | stream_capture_b1_c1_p4_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit)));
    if (!rst_n) stream_capture_b1_c1_p5_requested_r0 <= 1'd0;
    else stream_capture_b1_c1_p5_requested_r0 <= (blk36000001_r0_c0_active ? direct_out_b36000001_c0_s11_use_e0_exclude_c0_s11 : stream_capture_b1_c1_p5_requested_r0);
    if (!rst_n) stream_capture_b1_c1_p5_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p5_full_r0 <= ((stream_capture_b1_c1_p5_full_r0 | stream_capture_b1_c1_p5_take_r0) & (!blk36000001_r0_c1_commit));
    if (!rst_n) input_capture_p5_owner_q <= 1'd0;
    else input_capture_p5_owner_q <= input_capture_p5_next_owner;
    if (!rst_n) endpoint5_ready_q <= 1'd0;
    else endpoint5_ready_q <= ((endpoint5_ready & (!endpoint5_handshake)) | ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s11_use_e0_exclude_c0_s11) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p5_requested_r0)) & (!((stream_capture_b1_c1_p5_full_r0 | stream_capture_b1_c1_p5_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit)));
    if (!rst_n) stream_capture_b1_c1_p6_requested_r0 <= 1'd0;
    else stream_capture_b1_c1_p6_requested_r0 <= (blk36000001_r0_c0_active ? direct_out_b36000001_c0_s19_use_e0_exclude_c0_s19 : stream_capture_b1_c1_p6_requested_r0);
    if (!rst_n) stream_capture_b1_c1_p6_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p6_full_r0 <= ((stream_capture_b1_c1_p6_full_r0 | stream_capture_b1_c1_p6_take_r0) & (!blk36000001_r0_c1_commit));
    if (!rst_n) input_capture_p6_owner_q <= 1'd0;
    else input_capture_p6_owner_q <= input_capture_p6_next_owner;
    if (!rst_n) endpoint6_ready_q <= 1'd0;
    else endpoint6_ready_q <= ((endpoint6_ready & (!endpoint6_handshake)) | ((((blk36000001_r0_c0_active & direct_out_b36000001_c0_s19_use_e0_exclude_c0_s19) | (blk36000001_r0_c1_active & stream_capture_b1_c1_p6_requested_r0)) & (!((stream_capture_b1_c1_p6_full_r0 | stream_capture_b1_c1_p6_take_r0) & (!blk36000001_r0_c1_commit)))) & (!blk36000001_r0_c1_commit)));
    if (!rst_n) stream_capture_b1_c1_p8_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p8_full_r0 <= ((stream_capture_b1_c1_p8_full_r0 | stream_capture_b1_c1_p8_take_r0) & (!blk36000001_r0_c1_commit));
    if (!rst_n) input_capture_p8_owner_q <= 1'd0;
    else input_capture_p8_owner_q <= input_capture_p8_next_owner;
    if (!rst_n) endpoint8_ready_q <= 1'd0;
    else endpoint8_ready_q <= ((input_capture_p8_owner_q & (endpoint8_ready & (!endpoint8_handshake))) | (blk36000001_r0_c0_active & direct_out_b36000001_c0_s23_use_e0_exclude_c0_s23));
end

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk36000001_commit[0] & direct_out_b36000001_c0_s31_use_e0_exclude_c0_s31))) begin
    if (siderix_stream_output == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_output, $unsigned(stream_pin_endpoint9_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_output, $unsigned(stream_pin_endpoint9_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk36000001_commit[0] & direct_out_b36000001_c0_s34_use_e0_exclude_c0_s34))) begin
    if (siderix_stream_tail_waiting == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tail_waiting, $unsigned(stream_capture_b1_c0_p7_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tail_waiting, $unsigned(stream_capture_b1_c0_p7_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk36000001_commit[1] & lreg_b36000001_c0_s2_2))) begin
    if (siderix_stream_selected == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_selected, $unsigned(stream_capture_b1_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_selected, $unsigned(stream_capture_b1_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk36000001_commit[1] & lreg_b36000001_c0_s23_23))) begin
    if (siderix_stream_tail_granted == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tail_granted, $unsigned(stream_capture_b1_c1_p8_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tail_granted, $unsigned(stream_capture_b1_c1_p8_present), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4097_c0_we = (blk36000001_r0_live && blk36000001_r0_take_0);
wire arch_r4098_c0_we = (blk36000001_r0_live && blk36000001_r0_take_0);
wire arch_r4099_c0_we = (blk36000001_r0_live && blk36000001_r0_take_0);
wire arch_r4100_c0_we = (blk36000001_r0_live && blk36000001_r0_take_0);
wire arch_r4101_c0_we = (blk36000001_r0_live && blk36000001_r0_take_0);
wire arch_r4102_c0_we = (blk36000001_r0_live && blk36000001_r0_take_0);
wire arch_r4103_c0_we = (blk36000001_r0_live && blk36000001_r0_take_0);
wire arch_r4104_c0_we = (blk36000001_r0_live && blk36000001_r0_take_0);
wire arch_r4105_c0_we = ((blk36000001_r0_live && blk36000001_r0_take_0) || (blk36000001_r0_live && blk36000001_r0_take_2));
reg [31:0] arch_wd_r4105_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk36000001_r0_live && (blk36000001_r0_take_0))): arch_wd_r4105_c0 = (direct_out_b36000001_c2_s76_use_e2_exclude_c2_s76);
        ((blk36000001_r0_live && (blk36000001_r0_take_2))): arch_wd_r4105_c0 = (arch_r4147);
        default: arch_wd_r4105_c0 = 'bx;
    endcase
end
wire arch_r4106_c0_we = ((((blk36000001_r0_live && blk36000001_r0_take_0) || ((blk36000001_r0_live && blk36000001_r0_take_1) || (blk36000001_r0_live && blk36000001_r0_take_3))) || (blk36000001_r0_live && blk36000001_r0_take_2)) || (blk36000001_r0_live && blk36000001_r0_take_4));
reg [1:0] arch_wd_r4106_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk36000001_r0_live && (blk36000001_r0_take_0))): arch_wd_r4106_c0 = (2'd0);
        ((blk36000001_r0_live && (blk36000001_r0_take_1)) || (blk36000001_r0_live && (blk36000001_r0_take_3))): arch_wd_r4106_c0 = (direct_out_b36000001_c2_s77_use_e2_exclude_c2_s77);
        ((blk36000001_r0_live && (blk36000001_r0_take_2))): arch_wd_r4106_c0 = (direct_out_b36000001_c2_s15_use_e2_exclude_c2_s15);
        ((blk36000001_r0_live && (blk36000001_r0_take_4))): arch_wd_r4106_c0 = (arch_r4338);
        default: arch_wd_r4106_c0 = 'bx;
    endcase
end
wire arch_r4107_c0_we = ((blk36000001_r0_live && blk36000001_r0_take_0) || (blk36000001_r0_live && blk36000001_r0_take_2));
reg [1:0] arch_wd_r4107_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk36000001_r0_live && (blk36000001_r0_take_0))): arch_wd_r4107_c0 = (direct_out_b36000001_c2_s78_use_e2_exclude_c2_s78);
        ((blk36000001_r0_live && (blk36000001_r0_take_2))): arch_wd_r4107_c0 = (direct_out_b36000001_c2_s56_use_e2_exclude_c2_s56);
        default: arch_wd_r4107_c0 = 'bx;
    endcase
end
wire arch_r4108_c0_we = (((((blk36000001_r0_live && blk36000001_r0_take_0) || (blk36000001_r0_live && blk36000001_r0_take_1)) || (blk36000001_r0_live && blk36000001_r0_take_2)) || (blk36000001_r0_live && blk36000001_r0_take_3)) || (blk36000001_r0_live && blk36000001_r0_take_4));
wire arch_r4109_c0_we = (blk36000001_r0_live && blk36000001_r0_take_0);
wire arch_r4217_c0_we = (blk36000001_r0_live && blk36000001_commit[1]);
wire arch_r4223_c0_we = (blk36000001_r0_live && blk36000001_commit[0]);
wire arch_r4225_c0_we = (blk36000001_r0_live && blk36000001_commit[0]);
wire arch_r4226_c0_we = (blk36000001_r0_live && blk36000001_commit[0]);
wire arch_r4329_c0_we = (blk36000001_r0_live && blk36000001_commit[1]);
wire arch_r4338_c0_we = (blk36000001_r0_live && blk36000001_commit[1]);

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
        arch_r4107 <= 2'h2;
        arch_r4108 <= 0;
        arch_r4109 <= 0;
    end else begin
        if (blk36000001_r0_live) begin
        end
        if (arch_r4097_c0_we) arch_r4097 <= direct_out_b36000001_c2_s68_use_e2_exclude_c2_s68;
        if (arch_r4098_c0_we) arch_r4098 <= direct_out_b36000001_c2_s69_use_e2_exclude_c2_s69;
        if (arch_r4099_c0_we) arch_r4099 <= direct_out_b36000001_c2_s70_use_e2_exclude_c2_s70;
        if (arch_r4100_c0_we) arch_r4100 <= direct_out_b36000001_c2_s71_use_e2_exclude_c2_s71;
        if (arch_r4101_c0_we) arch_r4101 <= direct_out_b36000001_c2_s72_use_e2_exclude_c2_s72;
        if (arch_r4102_c0_we) arch_r4102 <= direct_out_b36000001_c2_s73_use_e2_exclude_c2_s73;
        if (arch_r4103_c0_we) arch_r4103 <= direct_out_b36000001_c2_s74_use_e2_exclude_c2_s74;
        if (arch_r4104_c0_we) arch_r4104 <= direct_out_b36000001_c2_s75_use_e2_exclude_c2_s75;
        if (arch_r4105_c0_we) arch_r4105 <= arch_wd_r4105_c0;
        if (arch_r4106_c0_we) arch_r4106 <= arch_wd_r4106_c0;
        if (arch_r4107_c0_we) arch_r4107 <= arch_wd_r4107_c0;
        if (arch_r4108_c0_we) arch_r4108 <= direct_out_b36000001_c2_s79_use_e2_exclude_c2_s79;
        if (arch_r4109_c0_we) arch_r4109 <= direct_out_b36000001_c2_s80_use_e2_exclude_c2_s80;
        if (blk36000001_r0_take_0) begin
        end
        if (blk36000001_r0_take_1) begin
        end
        if (blk36000001_r0_take_2) begin
        end
        if (blk36000001_r0_take_3) begin
        end
        if (blk36000001_r0_take_4) begin
        end
    end
    if (stream_capture_b1_c1_p0_write) arch_r4138 <= blk36000001_write_1_1_4138_data;
    if (stream_capture_b1_c1_p0_write) arch_r4139 <= blk36000001_write_1_1_4139_data;
    if (stream_capture_b1_c1_p0_write) arch_r4140 <= blk36000001_write_1_1_4140_data;
    if (stream_capture_b1_c1_p0_write) arch_r4141 <= blk36000001_write_1_1_4141_data;
    if (stream_capture_b1_c1_p0_write) arch_r4142 <= blk36000001_write_1_1_4142_data;
    if (stream_capture_b1_c1_p0_write) arch_r4143 <= blk36000001_write_1_1_4143_data;
    if (stream_capture_b1_c1_p0_write) arch_r4144 <= blk36000001_write_1_1_4144_data;
    if (stream_capture_b1_c1_p0_write) arch_r4145 <= blk36000001_write_1_1_4145_data;
    if (stream_capture_b1_c1_p0_write) arch_r4146 <= blk36000001_write_1_1_4146_data;
    if (stream_capture_b1_c1_p0_write) arch_r4147 <= blk36000001_write_1_1_4147_data;
    if (stream_capture_b1_c1_p0_write) arch_r4148 <= blk36000001_write_1_1_4148_data;
    if (stream_capture_b1_c1_p1_write) arch_r4149 <= blk36000001_write_1_1_4149_data;
    if (stream_capture_b1_c1_p1_write) arch_r4150 <= blk36000001_write_1_1_4150_data;
    if (stream_capture_b1_c1_p1_write) arch_r4151 <= blk36000001_write_1_1_4151_data;
    if (stream_capture_b1_c1_p1_write) arch_r4152 <= blk36000001_write_1_1_4152_data;
    if (stream_capture_b1_c1_p1_write) arch_r4153 <= blk36000001_write_1_1_4153_data;
    if (stream_capture_b1_c1_p1_write) arch_r4154 <= blk36000001_write_1_1_4154_data;
    if (stream_capture_b1_c1_p1_write) arch_r4155 <= blk36000001_write_1_1_4155_data;
    if (stream_capture_b1_c1_p1_write) arch_r4156 <= blk36000001_write_1_1_4156_data;
    if (stream_capture_b1_c1_p1_write) arch_r4157 <= blk36000001_write_1_1_4157_data;
    if (stream_capture_b1_c1_p6_write) arch_r4158 <= blk36000001_write_1_1_4158_data;
    if (stream_capture_b1_c1_p6_write) arch_r4159 <= blk36000001_write_1_1_4159_data;
    if (stream_capture_b1_c1_p6_write) arch_r4160 <= blk36000001_write_1_1_4160_data;
    if (stream_capture_b1_c1_p6_write) arch_r4161 <= blk36000001_write_1_1_4161_data;
    if (stream_capture_b1_c1_p6_write) arch_r4162 <= blk36000001_write_1_1_4162_data;
    if (stream_capture_b1_c1_p6_write) arch_r4163 <= blk36000001_write_1_1_4163_data;
    if (stream_capture_b1_c1_p6_write) arch_r4164 <= blk36000001_write_1_1_4164_data;
    if (stream_capture_b1_c1_p6_write) arch_r4165 <= blk36000001_write_1_1_4165_data;
    if (stream_capture_b1_c1_p6_write) arch_r4166 <= blk36000001_write_1_1_4166_data;
    if (stream_capture_b1_c1_p2_write) arch_r4167 <= blk36000001_write_1_1_4167_data;
    if (stream_capture_b1_c1_p2_write) arch_r4168 <= blk36000001_write_1_1_4168_data;
    if (stream_capture_b1_c1_p2_write) arch_r4169 <= blk36000001_write_1_1_4169_data;
    if (stream_capture_b1_c1_p2_write) arch_r4170 <= blk36000001_write_1_1_4170_data;
    if (stream_capture_b1_c1_p2_write) arch_r4171 <= blk36000001_write_1_1_4171_data;
    if (stream_capture_b1_c1_p2_write) arch_r4172 <= blk36000001_write_1_1_4172_data;
    if (stream_capture_b1_c1_p2_write) arch_r4173 <= blk36000001_write_1_1_4173_data;
    if (stream_capture_b1_c1_p2_write) arch_r4174 <= blk36000001_write_1_1_4174_data;
    if (stream_capture_b1_c1_p2_write) arch_r4175 <= blk36000001_write_1_1_4175_data;
    if (stream_capture_b1_c1_p3_write) arch_r4176 <= blk36000001_write_1_1_4176_data;
    if (stream_capture_b1_c1_p3_write) arch_r4177 <= blk36000001_write_1_1_4177_data;
    if (stream_capture_b1_c1_p3_write) arch_r4178 <= blk36000001_write_1_1_4178_data;
    if (stream_capture_b1_c1_p3_write) arch_r4179 <= blk36000001_write_1_1_4179_data;
    if (stream_capture_b1_c1_p3_write) arch_r4180 <= blk36000001_write_1_1_4180_data;
    if (stream_capture_b1_c1_p3_write) arch_r4181 <= blk36000001_write_1_1_4181_data;
    if (stream_capture_b1_c1_p3_write) arch_r4182 <= blk36000001_write_1_1_4182_data;
    if (stream_capture_b1_c1_p3_write) arch_r4183 <= blk36000001_write_1_1_4183_data;
    if (stream_capture_b1_c1_p3_write) arch_r4184 <= blk36000001_write_1_1_4184_data;
    if (stream_capture_b1_c1_p4_write) arch_r4185 <= blk36000001_write_1_1_4185_data;
    if (stream_capture_b1_c1_p4_write) arch_r4186 <= blk36000001_write_1_1_4186_data;
    if (stream_capture_b1_c1_p4_write) arch_r4187 <= blk36000001_write_1_1_4187_data;
    if (stream_capture_b1_c1_p4_write) arch_r4188 <= blk36000001_write_1_1_4188_data;
    if (stream_capture_b1_c1_p4_write) arch_r4189 <= blk36000001_write_1_1_4189_data;
    if (stream_capture_b1_c1_p4_write) arch_r4190 <= blk36000001_write_1_1_4190_data;
    if (stream_capture_b1_c1_p4_write) arch_r4191 <= blk36000001_write_1_1_4191_data;
    if (stream_capture_b1_c1_p4_write) arch_r4192 <= blk36000001_write_1_1_4192_data;
    if (stream_capture_b1_c1_p4_write) arch_r4193 <= blk36000001_write_1_1_4193_data;
    if (stream_capture_b1_c1_p5_write) arch_r4194 <= blk36000001_write_1_1_4194_data;
    if (stream_capture_b1_c1_p5_write) arch_r4195 <= blk36000001_write_1_1_4195_data;
    if (stream_capture_b1_c1_p5_write) arch_r4196 <= blk36000001_write_1_1_4196_data;
    if (stream_capture_b1_c1_p5_write) arch_r4197 <= blk36000001_write_1_1_4197_data;
    if (stream_capture_b1_c1_p5_write) arch_r4198 <= blk36000001_write_1_1_4198_data;
    if (stream_capture_b1_c1_p5_write) arch_r4199 <= blk36000001_write_1_1_4199_data;
    if (stream_capture_b1_c1_p5_write) arch_r4200 <= blk36000001_write_1_1_4200_data;
    if (stream_capture_b1_c1_p5_write) arch_r4201 <= blk36000001_write_1_1_4201_data;
    if (stream_capture_b1_c1_p5_write) arch_r4202 <= blk36000001_write_1_1_4202_data;
    if (arch_r4217_c0_we) arch_r4217 <= direct_out_b36000001_c1_s4_use_e1_exclude_c1_s4;
    if (arch_r4223_c0_we) arch_r4223 <= direct_out_b36000001_c0_s35_use_e0_exclude_c0_s35;
    if (arch_r4225_c0_we) arch_r4225 <= direct_out_b36000001_c0_s37_use_e0_exclude_c0_s37;
    if (arch_r4226_c0_we) arch_r4226 <= direct_out_b36000001_c0_s7_use_e0_exclude_c0_s7;
    if (stream_capture_b1_c1_p5_write) arch_r4235 <= blk36000001_write_1_1_4235_data;
    if (stream_capture_b1_c1_p4_write) arch_r4238 <= blk36000001_write_1_1_4238_data;
    if (stream_capture_b1_c1_p3_write) arch_r4241 <= blk36000001_write_1_1_4241_data;
    if (stream_capture_b1_c1_p2_write) arch_r4244 <= blk36000001_write_1_1_4244_data;
    if (stream_capture_b1_c1_p6_write) arch_r4247 <= blk36000001_write_1_1_4247_data;
    if (stream_capture_b1_c1_p1_write) arch_r4254 <= blk36000001_write_1_1_4254_data;
    if (stream_capture_b1_c1_p0_write) arch_r4327 <= blk36000001_write_1_1_4327_data;
    if (arch_r4329_c0_we) arch_r4329 <= direct_out_b36000001_c1_s5_use_e1_exclude_c1_s5;
    if (arch_r4338_c0_we) arch_r4338 <= direct_out_b36000001_c1_s12_use_e1_exclude_c1_s12;
end

always @(posedge clk) begin
    if (capture_b1_c0_s2_enable_source_issue) lreg_b36000001_c0_s2_2 <= direct_out_b36000001_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b1_c0_s7_enable_source_issue) lreg_b36000001_c0_s7_7 <= direct_out_b36000001_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b1_c0_s13_enable_source_issue) lreg_b36000001_c0_s13_13 <= direct_out_b36000001_c0_s13_use_e0_exclude_c0_s13;
    if (capture_b1_c0_s17_enable_source_issue) lreg_b36000001_c0_s17_17 <= direct_out_b36000001_c0_s17_use_e0_exclude_c0_s17;
    if (capture_b1_c0_s23_enable_source_issue) lreg_b36000001_c0_s23_23 <= direct_out_b36000001_c0_s23_use_e0_exclude_c0_s23;
    if (capture_b1_c0_s37_enable_source_issue) lreg_b36000001_c0_s37_37 <= direct_out_b36000001_c0_s37_use_e0_exclude_c0_s37;
    if (capture_b1_c0_s39_enable_source_issue) lreg_b36000001_c0_s39_39 <= direct_out_b36000001_c0_s39_use_e0_exclude_c0_s39;
    if (capture_b1_c0_s40_enable_source_issue) lreg_b36000001_c0_s40_40 <= direct_out_b36000001_c0_s40_use_e0_exclude_c0_s40;
    if (capture_b1_c0_s42_enable_source_issue) lreg_b36000001_c0_s42_42 <= direct_out_b36000001_c0_s42_use_e0_exclude_c0_s42;
    if (capture_b1_c0_s43_enable_source_issue) lreg_b36000001_c0_s43_43 <= direct_out_b36000001_c0_s43_use_e0_exclude_c0_s43;
    if (capture_b1_c0_s44_enable_source_issue) lreg_b36000001_c0_s44_44 <= direct_out_b36000001_c0_s44_use_e0_exclude_c0_s44;
    if (capture_b1_c0_s45_enable_source_issue) lreg_b36000001_c0_s45_45 <= direct_out_b36000001_c0_s45_use_e0_exclude_c0_s45;
    if (capture_b1_c1_s4_enable_source_issue) lreg_b36000001_c1_s4_4 <= direct_out_b36000001_c1_s4_use_e1_exclude_c1_s4;
    if (capture_b1_c1_s5_enable_source_issue) lreg_b36000001_c1_s5_5 <= direct_out_b36000001_c1_s5_use_e1_exclude_c1_s5;
    if (capture_b1_c1_s9_enable_source_issue) lreg_b36000001_c1_s9_9 <= direct_out_b36000001_c1_s9_use_e1_exclude_c1_s9;
    if (capture_b1_c1_s10_enable_source_issue) lreg_b36000001_c1_s10_10 <= direct_out_b36000001_c1_s10_use_e1_exclude_c1_s10;
    if (capture_b1_c1_s11_enable_source_issue) lreg_b36000001_c1_s11_11 <= direct_out_b36000001_c1_s11_use_e1_exclude_c1_s11;
    if (capture_b1_c1_s12_enable_source_issue) lreg_b36000001_c1_s12_12 <= direct_out_b36000001_c1_s12_use_e1_exclude_c1_s12;
    if (capture_b1_c1_s13_enable_source_issue) lreg_b36000001_c1_s13_13 <= direct_out_b36000001_c1_s13_use_e1_exclude_c1_s13;
end

endmodule
