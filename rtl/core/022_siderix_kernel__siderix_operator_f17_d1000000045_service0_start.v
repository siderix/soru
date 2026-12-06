// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f17_d1000000045_service0_start (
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
    input [31:0] stream_pin_endpoint1_ingress0,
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
    output stream_pin_endpoint2_field9,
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
    output stream_pin_endpoint3_field9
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
    string siderix_stream_assignment;
    string siderix_stream_slot0;
    string siderix_stream_slot1;
    `endif
    // M14 kernel interface contract:
//   param `input` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `input`
//   param `assignment` (in, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `assignment`
//   param `slot0` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `slot0`
//   param `slot1` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `slot1`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg launch_seen_q = 1'd0;
reg blk28000001_r0_token_q = 1'd0;
reg [5:0] blk28000001_tok_r0 = 6'd1;
reg stream_capture_b1_c4_p0_full_r0 = 1'd0;
reg stream_capture_b1_c3_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b1_c1_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_reserved_b1_p2 = 1'd0;
reg stream_reserved_b1_p3 = 1'd0;
wire [31:0] direct_out_b28000001_c2_s0_use_e2_exclude_c2_s0;
wire direct_out_b28000001_c2_s1_use_e2_exclude_c2_s1 = (!(|direct_out_b28000001_c2_s0_use_e2_exclude_c2_s0));
wire direct_out_b28000001_c2_s2_use_e2_exclude_c2_s2;
wire direct_out_b28000001_c2_s3_use_e2_exclude_c2_s3;
wire direct_out_b28000001_c2_s5_use_e2_exclude_c2_s5 = (direct_out_b28000001_c2_s3_use_e2_exclude_c2_s3 & direct_out_b28000001_c2_s2_use_e2_exclude_c2_s2);
wire blk28000001_stream_request_i50_r0;
wire blk28000001_stream_request_i49_r0;
wire blk28000001_r0_live = blk28000001_r0_token_q;
wire blk28000001_r0_c0_active = (blk28000001_r0_live & (((blk28000001_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk28000001_r0_c1_active = (blk28000001_r0_live & (((blk28000001_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk28000001_r0_c2_active = (blk28000001_r0_live & (((blk28000001_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk28000001_r0_c3_active = (blk28000001_r0_live & (((blk28000001_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk28000001_r0_c4_active = (blk28000001_r0_live & (((blk28000001_tok_r0 >> 64'd4) & 1'b1) != 1'b0));
wire blk28000001_r0_c5_active = (blk28000001_r0_live & (((blk28000001_tok_r0 >> 64'd5) & 1'b1) != 1'b0));
wire blk28000001_r0_c6_active = (blk28000001_r0_live & (((blk28000001_tok_r0 >> 64'd6) & 1'b1) != 1'b0));
wire [6:0] blk28000001_commit = {blk28000001_r0_c6_active, blk28000001_r0_c5_active, blk28000001_r0_c4_active, blk28000001_r0_c3_active, blk28000001_r0_c2_active, blk28000001_r0_c1_active, blk28000001_r0_c0_active};
wire direct_out_b28000001_c1_s0_use_e1_exclude_c1_s0;
wire direct_out_b28000001_c1_s4_use_e1_exclude_c1_s4 = (!direct_out_b28000001_c1_s0_use_e1_exclude_c1_s0);
wire direct_out_b28000001_c2_s6_use_e2_exclude_c2_s6 = (|direct_out_b28000001_c2_s0_use_e2_exclude_c2_s0);
wire direct_out_b28000001_c2_s7_use_e2_exclude_c2_s7;
wire direct_out_b28000001_c2_s8_use_e2_exclude_c2_s8;
wire direct_out_b28000001_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b28000001_c2_s8_use_e2_exclude_c2_s8 & direct_out_b28000001_c2_s7_use_e2_exclude_c2_s7);
wire direct_out_b28000001_c2_s11_use_e2_exclude_c2_s11 = (!direct_out_b28000001_c2_s3_use_e2_exclude_c2_s3);
wire direct_out_b28000001_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b28000001_c2_s11_use_e2_exclude_c2_s11 & direct_out_b28000001_c2_s2_use_e2_exclude_c2_s2);
wire direct_out_b28000001_c3_s0_use_e3_exclude_c3_s0;
wire direct_out_b28000001_c3_s1_use_e3_exclude_c3_s1 = (!direct_out_b28000001_c3_s0_use_e3_exclude_c3_s0);
wire direct_out_b28000001_c3_s3_use_e3_exclude_c3_s3;
wire direct_out_b28000001_c3_s4_use_e3_exclude_c3_s4;
wire direct_out_b28000001_c3_s5_use_e3_exclude_c3_s5 = (direct_out_b28000001_c3_s4_use_e3_exclude_c3_s4 | direct_out_b28000001_c3_s3_use_e3_exclude_c3_s3);
wire direct_out_b28000001_c3_s6_use_e3_exclude_c3_s6;
wire [31:0] direct_out_b28000001_c3_s7_use_e3_exclude_c3_s7 = ({{31{1'b0}}, direct_out_b28000001_c3_s6_use_e3_exclude_c3_s6} ^ 32'd1);
wire direct_out_b28000001_c3_s8_use_e3_exclude_c3_s8 = direct_out_b28000001_c3_s7_use_e3_exclude_c3_s7[0];
wire direct_out_b28000001_c4_s4_use_e4_exclude_c4_s4;
wire [31:0] direct_out_b28000001_c4_s5_use_e4_exclude_c4_s5;
wire direct_out_b28000001_c5_s1_use_e5_exclude_c5_s1;
wire [31:0] direct_out_b28000001_c5_s2_use_e5_exclude_c5_s2;
wire stream_capture_b1_c4_p0_take_r0;
wire stream_capture_b1_c4_p0_present = (blk28000001_r0_c4_active & (stream_capture_b1_c4_p0_full_r0 | stream_capture_b1_c4_p0_take_r0));
wire stream_capture_b1_c4_p0_write = ((blk28000001_r0_c4_active & (!(stream_capture_b1_c4_p0_full_r0 | stream_capture_b1_c4_p0_take_r0))) | stream_capture_b1_c4_p0_take_r0);
wire stream_capture_b1_c3_p0_take_r0;
wire stream_capture_b1_c3_p0_present = (blk28000001_r0_c3_active & (stream_capture_b1_c3_p0_full_r0 | stream_capture_b1_c3_p0_take_r0));
wire stream_capture_b1_c3_p0_write = ((blk28000001_r0_c3_active & (!(stream_capture_b1_c3_p0_full_r0 | stream_capture_b1_c3_p0_take_r0))) | stream_capture_b1_c3_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b1_c1_p1_take_r0;
wire stream_capture_b1_c1_p1_present = (blk28000001_r0_c1_active & (stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0));
wire stream_capture_b1_c1_p1_write = ((blk28000001_r0_c1_active & (!(stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0))) | stream_capture_b1_c1_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b1_c4_p2_offer_credit = (blk28000001_r0_c2_active & stream_pin_endpoint2_offer_credit);
wire stream_capture_b1_c4_p2_credit_return_r0;
wire [31:0] stream_payload_b1_c4_p2_r0_f0;
wire [31:0] stream_payload_b1_c4_p2_r0_f1;
wire [31:0] stream_payload_b1_c4_p2_r0_f2;
wire [31:0] stream_payload_b1_c4_p2_r0_f3;
wire [31:0] stream_payload_b1_c4_p2_r0_f4;
wire [31:0] stream_payload_b1_c4_p2_r0_f5;
wire [31:0] stream_payload_b1_c4_p2_r0_f6;
wire [31:0] stream_payload_b1_c4_p2_r0_f7;
wire stream_offer_b1_c4_p2 = (blk28000001_r0_c4_active & blk28000001_stream_request_i50_r0);
wire endpoint2_reserved = stream_reserved_b1_p2;
wire endpoint2_release = (stream_capture_b1_c4_p2_credit_return_r0 & (!blk28000001_stream_request_i50_r0));
wire stream_capture_b1_c5_p3_offer_credit = (blk28000001_r0_c2_active & stream_pin_endpoint3_offer_credit);
wire stream_capture_b1_c5_p3_credit_return_r0;
wire [31:0] stream_payload_b1_c5_p3_r0_f0;
wire [31:0] stream_payload_b1_c5_p3_r0_f1;
wire [31:0] stream_payload_b1_c5_p3_r0_f2;
wire [31:0] stream_payload_b1_c5_p3_r0_f3;
wire [31:0] stream_payload_b1_c5_p3_r0_f4;
wire [31:0] stream_payload_b1_c5_p3_r0_f5;
wire [31:0] stream_payload_b1_c5_p3_r0_f6;
wire [31:0] stream_payload_b1_c5_p3_r0_f7;
wire stream_offer_b1_c5_p3 = (blk28000001_r0_c5_active & blk28000001_stream_request_i49_r0);
wire endpoint3_reserved = stream_reserved_b1_p3;
wire endpoint3_release = (stream_capture_b1_c5_p3_credit_return_r0 & (!blk28000001_stream_request_i49_r0));
wire capture_b1_c0_s0_enable_source_issue = blk28000001_commit[0];
wire capture_b1_c1_s3_enable_source_issue = blk28000001_commit[1];
wire capture_b1_c1_s5_enable_source_issue = blk28000001_commit[1];
wire capture_b1_c2_s5_enable_source_issue = blk28000001_commit[2];
wire capture_b1_c2_s10_enable_source_issue = blk28000001_commit[2];
wire capture_b1_c2_s13_enable_source_issue = blk28000001_commit[2];
wire capture_b1_c3_s4_enable_source_issue = blk28000001_commit[3];
wire capture_b1_c4_s2_enable_source_issue = blk28000001_commit[4];
wire capture_b1_c4_s3_enable_source_issue = blk28000001_commit[4];
wire capture_b1_c4_s6_enable_source_issue = blk28000001_commit[4];
wire [31:0] blk28000001_write_1_1_4126_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress0[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_4_4142_data = (stream_capture_b1_c4_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_4_4115_data = (stream_capture_b1_c4_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_4_4116_data = (stream_capture_b1_c4_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_4_4117_data = (stream_capture_b1_c4_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_4_4118_data = (stream_capture_b1_c4_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_4_4119_data = (stream_capture_b1_c4_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_4_4120_data = (stream_capture_b1_c4_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_4_4121_data = (stream_capture_b1_c4_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_4_4122_data = (stream_capture_b1_c4_p0_take_r0 ? stream_pin_endpoint0_ingress8[31:0] : 32'd0);
wire blk28000001_write_1_4_4123_data = (stream_capture_b1_c4_p0_take_r0 ? stream_pin_endpoint0_ingress9 : 1'd0);
wire [31:0] blk28000001_write_1_3_4154_data = (stream_capture_b1_c3_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_3_4106_data = (stream_capture_b1_c3_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_3_4107_data = (stream_capture_b1_c3_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_3_4108_data = (stream_capture_b1_c3_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_3_4109_data = (stream_capture_b1_c3_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_3_4110_data = (stream_capture_b1_c3_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_3_4111_data = (stream_capture_b1_c3_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_3_4112_data = (stream_capture_b1_c3_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk28000001_write_1_3_4113_data = (stream_capture_b1_c3_p0_take_r0 ? stream_pin_endpoint0_ingress8[31:0] : 32'd0);
wire blk28000001_write_1_3_4114_data = (stream_capture_b1_c3_p0_take_r0 ? stream_pin_endpoint0_ingress9 : 1'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg arch_r4096;
initial arch_r4096 = 0;
reg arch_r4097;
initial arch_r4097 = 1'h1;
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
reg arch_r4114;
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
reg arch_r4123;
initial arch_r4123 = 0;
reg [31:0] arch_r4126;
initial arch_r4126 = 0;
reg arch_r4137;
initial arch_r4137 = 0;
reg [31:0] arch_r4142;
initial arch_r4142 = 0;
reg arch_r4149;
initial arch_r4149 = 0;
reg [31:0] arch_r4154;
initial arch_r4154 = 0;

// Producer-qualified local completion-value registers
reg lreg_b28000001_c0_s0_0;
reg lreg_b28000001_c1_s3_3;
reg lreg_b28000001_c1_s5_5;
reg lreg_b28000001_c2_s5_5;
reg lreg_b28000001_c2_s10_10;
reg lreg_b28000001_c2_s13_13;
reg lreg_b28000001_c3_s4_4;
reg lreg_b28000001_c4_s2_2;
reg lreg_b28000001_c4_s3_3;
reg lreg_b28000001_c4_s6_6;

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
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = endpoint2_reserved;
assign stream_pin_endpoint2_quota = 1'd0;
assign stream_pin_endpoint2_enqueue = stream_offer_b1_c4_p2;
assign stream_pin_endpoint2_release = endpoint2_release;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = stream_payload_b1_c4_p2_r0_f0;
assign stream_pin_endpoint2_field1 = stream_payload_b1_c4_p2_r0_f1;
assign stream_pin_endpoint2_field2 = stream_payload_b1_c4_p2_r0_f2;
assign stream_pin_endpoint2_field3 = stream_payload_b1_c4_p2_r0_f3;
assign stream_pin_endpoint2_field4 = stream_payload_b1_c4_p2_r0_f4;
assign stream_pin_endpoint2_field5 = stream_payload_b1_c4_p2_r0_f5;
assign stream_pin_endpoint2_field6 = stream_payload_b1_c4_p2_r0_f6;
assign stream_pin_endpoint2_field7 = stream_payload_b1_c4_p2_r0_f7;
assign stream_pin_endpoint2_field8 = direct_out_b28000001_c4_s5_use_e4_exclude_c4_s5;
assign stream_pin_endpoint2_field9 = direct_out_b28000001_c4_s4_use_e4_exclude_c4_s4;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = endpoint3_reserved;
assign stream_pin_endpoint3_quota = 1'd0;
assign stream_pin_endpoint3_enqueue = stream_offer_b1_c5_p3;
assign stream_pin_endpoint3_release = endpoint3_release;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_field0 = stream_payload_b1_c5_p3_r0_f0;
assign stream_pin_endpoint3_field1 = stream_payload_b1_c5_p3_r0_f1;
assign stream_pin_endpoint3_field2 = stream_payload_b1_c5_p3_r0_f2;
assign stream_pin_endpoint3_field3 = stream_payload_b1_c5_p3_r0_f3;
assign stream_pin_endpoint3_field4 = stream_payload_b1_c5_p3_r0_f4;
assign stream_pin_endpoint3_field5 = stream_payload_b1_c5_p3_r0_f5;
assign stream_pin_endpoint3_field6 = stream_payload_b1_c5_p3_r0_f6;
assign stream_pin_endpoint3_field7 = stream_payload_b1_c5_p3_r0_f7;
assign stream_pin_endpoint3_field8 = direct_out_b28000001_c5_s2_use_e5_exclude_c5_s2;
assign stream_pin_endpoint3_field9 = direct_out_b28000001_c5_s1_use_e5_exclude_c5_s1;
wire blk28000001_stream_request_i29_r0 = lreg_b28000001_c2_s10_10;
assign direct_out_b28000001_c2_s0_use_e2_exclude_c2_s0 = (arch_r4097 ? arch_r4126 : {{31{1'b0}}, arch_r4096});
assign direct_out_b28000001_c2_s2_use_e2_exclude_c2_s2 = (direct_out_b28000001_c2_s1_use_e2_exclude_c2_s1 & lreg_b28000001_c1_s3_3);
assign direct_out_b28000001_c2_s3_use_e2_exclude_c2_s3 = (direct_out_b28000001_c2_s2_use_e2_exclude_c2_s2 ? stream_capture_b1_c4_p2_offer_credit : 1'd0);
wire blk28000001_stream_request_i6_r0 = arch_r4097;
assign blk28000001_stream_request_i50_r0 = lreg_b28000001_c3_s4_4;
assign blk28000001_stream_request_i49_r0 = lreg_b28000001_c4_s2_2;
wire direct_out_b28000001_c0_s0_use_e0_exclude_c0_s0 = (!arch_r4097);
assign direct_out_b28000001_c1_s0_use_e1_exclude_c1_s0 = (arch_r4097 ? stream_capture_b1_c1_p1_present : 1'd0);
wire direct_out_b28000001_c1_s2_use_e1_exclude_c1_s2 = (arch_r4097 & direct_out_b28000001_c1_s0_use_e1_exclude_c1_s0);
wire direct_out_b28000001_c1_s3_use_e1_exclude_c1_s3 = (lreg_b28000001_c0_s0_0 | direct_out_b28000001_c1_s2_use_e1_exclude_c1_s2);
wire direct_out_b28000001_c1_s5_use_e1_exclude_c1_s5 = (arch_r4097 & direct_out_b28000001_c1_s4_use_e1_exclude_c1_s4);
assign direct_out_b28000001_c2_s7_use_e2_exclude_c2_s7 = (direct_out_b28000001_c2_s6_use_e2_exclude_c2_s6 & lreg_b28000001_c1_s3_3);
assign direct_out_b28000001_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b28000001_c2_s7_use_e2_exclude_c2_s7 ? stream_capture_b1_c5_p3_offer_credit : 1'd0);
wire direct_out_b28000001_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b28000001_c2_s12_use_e2_exclude_c2_s12 | lreg_b28000001_c1_s5_5);
assign direct_out_b28000001_c3_s0_use_e3_exclude_c3_s0 = (lreg_b28000001_c2_s5_5 ? stream_capture_b1_c3_p0_present : 1'd0);
assign direct_out_b28000001_c3_s3_use_e3_exclude_c3_s3 = (direct_out_b28000001_c3_s1_use_e3_exclude_c3_s1 & lreg_b28000001_c2_s5_5);
assign direct_out_b28000001_c3_s4_use_e3_exclude_c3_s4 = (direct_out_b28000001_c3_s0_use_e3_exclude_c3_s0 & lreg_b28000001_c2_s5_5);
assign direct_out_b28000001_c3_s6_use_e3_exclude_c3_s6 = (direct_out_b28000001_c3_s5_use_e3_exclude_c3_s5 | lreg_b28000001_c2_s13_13);
wire direct_out_b28000001_c4_s0_use_e4_exclude_c4_s0 = (lreg_b28000001_c2_s10_10 ? stream_capture_b1_c4_p0_present : 1'd0);
wire direct_out_b28000001_c4_s2_use_e4_exclude_c4_s2 = (direct_out_b28000001_c4_s0_use_e4_exclude_c4_s0 & lreg_b28000001_c2_s10_10);
wire direct_out_b28000001_c4_s3_use_e4_exclude_c4_s3 = (direct_out_b28000001_c4_s2_use_e4_exclude_c4_s2 | lreg_b28000001_c1_s5_5);
assign direct_out_b28000001_c4_s4_use_e4_exclude_c4_s4 = arch_r4114;
assign direct_out_b28000001_c4_s5_use_e4_exclude_c4_s5 = arch_r4113;
wire direct_out_b28000001_c4_s6_use_e4_exclude_c4_s6 = (lreg_b28000001_c3_s4_4 & arch_r4114);
wire direct_out_b28000001_c5_s0_use_e5_exclude_c5_s0 = (lreg_b28000001_c1_s5_5 | arch_r4123);
assign direct_out_b28000001_c5_s1_use_e5_exclude_c5_s1 = arch_r4123;
assign direct_out_b28000001_c5_s2_use_e5_exclude_c5_s2 = arch_r4122;
wire direct_out_b28000001_c5_s3_use_e5_exclude_c5_s3 = (lreg_b28000001_c4_s3_3 ? direct_out_b28000001_c5_s0_use_e5_exclude_c5_s0 : lreg_b28000001_c4_s6_6);
assign stream_capture_b1_c4_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_capture_b1_c3_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(1'd1)));
wire input_capture_p0_next_owner = (((!(((!((!input_capture_p0_owner_q) | ($unsigned(input_capture_p0_owner_q) == $unsigned(1'd1)))) & (endpoint0_ready & (!endpoint0_handshake))) | (blk28000001_r0_c3_active & blk28000001_stream_request_i29_r0))) & (blk28000001_r0_c2_active & direct_out_b28000001_c2_s5_use_e2_exclude_c2_s5)) ? 1'd1 : (((!((!((!input_capture_p0_owner_q) | ($unsigned(input_capture_p0_owner_q) == $unsigned(1'd1)))) & (endpoint0_ready & (!endpoint0_handshake)))) & (blk28000001_r0_c3_active & blk28000001_stream_request_i29_r0)) ? 1'd0 : input_capture_p0_owner_q));
assign stream_capture_b1_c1_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
wire input_capture_p1_next_owner = (((!(input_capture_p1_owner_q & (endpoint1_ready & (!endpoint1_handshake)))) & (blk28000001_r0_c0_active & blk28000001_stream_request_i6_r0)) ? 1'd0 : input_capture_p1_owner_q);
assign stream_capture_b1_c4_p2_credit_return_r0 = (blk28000001_r0_c4_active & arch_r4149);
assign stream_payload_b1_c4_p2_r0_f0 = arch_r4154;
assign stream_payload_b1_c4_p2_r0_f1 = arch_r4106;
assign stream_payload_b1_c4_p2_r0_f2 = arch_r4107;
assign stream_payload_b1_c4_p2_r0_f3 = arch_r4108;
assign stream_payload_b1_c4_p2_r0_f4 = arch_r4109;
assign stream_payload_b1_c4_p2_r0_f5 = arch_r4110;
assign stream_payload_b1_c4_p2_r0_f6 = arch_r4111;
assign stream_payload_b1_c4_p2_r0_f7 = arch_r4112;
assign stream_capture_b1_c5_p3_credit_return_r0 = (blk28000001_r0_c5_active & arch_r4137);
assign stream_payload_b1_c5_p3_r0_f0 = arch_r4142;
assign stream_payload_b1_c5_p3_r0_f1 = arch_r4115;
assign stream_payload_b1_c5_p3_r0_f2 = arch_r4116;
assign stream_payload_b1_c5_p3_r0_f3 = arch_r4117;
assign stream_payload_b1_c5_p3_r0_f4 = arch_r4118;
assign stream_payload_b1_c5_p3_r0_f5 = arch_r4119;
assign stream_payload_b1_c5_p3_r0_f6 = arch_r4120;
assign stream_payload_b1_c5_p3_r0_f7 = arch_r4121;
always @(posedge clk) begin
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk28000001_r0_token_q <= 1'd0;
    else blk28000001_r0_token_q <= ((blk28000001_r0_c5_active | blk28000001_r0_token_q) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk28000001_tok_r0 <= 6'd1;
    else blk28000001_tok_r0 <= (blk28000001_r0_c5_active ? 6'd1 : ((blk28000001_r0_live & blk28000001_r0_live) ? ((blk28000001_tok_r0 << 1) | blk28000001_r0_c5_active) : blk28000001_tok_r0));
    if (!rst_n) stream_capture_b1_c4_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c4_p0_full_r0 <= ((stream_capture_b1_c4_p0_full_r0 | stream_capture_b1_c4_p0_take_r0) & (!blk28000001_r0_c4_active));
    if (!rst_n) stream_capture_b1_c3_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c3_p0_full_r0 <= ((stream_capture_b1_c3_p0_full_r0 | stream_capture_b1_c3_p0_take_r0) & (!blk28000001_r0_c3_active));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((((!((!input_capture_p0_owner_q) | ($unsigned(input_capture_p0_owner_q) == $unsigned(1'd1)))) & (endpoint0_ready & (!endpoint0_handshake))) | (blk28000001_r0_c3_active & blk28000001_stream_request_i29_r0)) | (blk28000001_r0_c2_active & direct_out_b28000001_c2_s5_use_e2_exclude_c2_s5));
    if (!rst_n) stream_capture_b1_c1_p1_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p1_full_r0 <= ((stream_capture_b1_c1_p1_full_r0 | stream_capture_b1_c1_p1_take_r0) & (!blk28000001_r0_c1_active));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((input_capture_p1_owner_q & (endpoint1_ready & (!endpoint1_handshake))) | (blk28000001_r0_c0_active & blk28000001_stream_request_i6_r0));
    if (!rst_n) stream_reserved_b1_p2 <= 1'd0;
    else stream_reserved_b1_p2 <= ((stream_reserved_b1_p2 + (blk28000001_r0_c2_active & direct_out_b28000001_c2_s3_use_e2_exclude_c2_s3)) - stream_capture_b1_c4_p2_credit_return_r0);
    if (!rst_n) stream_reserved_b1_p3 <= 1'd0;
    else stream_reserved_b1_p3 <= ((stream_reserved_b1_p3 + (blk28000001_r0_c2_active & direct_out_b28000001_c2_s8_use_e2_exclude_c2_s8)) - stream_capture_b1_c5_p3_credit_return_r0);
end

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk28000001_commit[1] & arch_r4097))) begin
    if (siderix_stream_assignment == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_assignment, $unsigned(stream_capture_b1_c1_p1_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_assignment, $unsigned(stream_capture_b1_c1_p1_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk28000001_commit[2] & direct_out_b28000001_c2_s2_use_e2_exclude_c2_s2))) begin
    if (siderix_stream_slot0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_slot0, $unsigned(stream_capture_b1_c4_p2_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_slot0, $unsigned(stream_capture_b1_c4_p2_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk28000001_commit[2] & direct_out_b28000001_c2_s7_use_e2_exclude_c2_s7))) begin
    if (siderix_stream_slot1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_slot1, $unsigned(stream_capture_b1_c5_p3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_slot1, $unsigned(stream_capture_b1_c5_p3_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk28000001_commit[3] & lreg_b28000001_c2_s5_5))) begin
    if (siderix_stream_input == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned(stream_capture_b1_c3_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned(stream_capture_b1_c3_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk28000001_commit[4] & lreg_b28000001_c2_s10_10))) begin
    if (siderix_stream_input == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned(stream_capture_b1_c4_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned(stream_capture_b1_c4_p0_present), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk28000001_r0_live && blk28000001_commit[3]);
wire arch_r4097_c0_we = (blk28000001_r0_live && blk28000001_r0_c5_active);
wire arch_r4137_c0_we = (blk28000001_r0_live && blk28000001_commit[2]);
wire arch_r4149_c0_we = (blk28000001_r0_live && blk28000001_commit[2]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
        arch_r4096 <= 0;
        arch_r4097 <= 1'h1;
    end else begin
        if (blk28000001_r0_live) begin
        end
        if (arch_r4096_c0_we) arch_r4096 <= direct_out_b28000001_c3_s8_use_e3_exclude_c3_s8;
        if (arch_r4097_c0_we) arch_r4097 <= direct_out_b28000001_c5_s3_use_e5_exclude_c5_s3;
        if (blk28000001_r0_c5_active) begin
        end
    end
    if (stream_capture_b1_c3_p0_write) arch_r4106 <= blk28000001_write_1_3_4106_data;
    if (stream_capture_b1_c3_p0_write) arch_r4107 <= blk28000001_write_1_3_4107_data;
    if (stream_capture_b1_c3_p0_write) arch_r4108 <= blk28000001_write_1_3_4108_data;
    if (stream_capture_b1_c3_p0_write) arch_r4109 <= blk28000001_write_1_3_4109_data;
    if (stream_capture_b1_c3_p0_write) arch_r4110 <= blk28000001_write_1_3_4110_data;
    if (stream_capture_b1_c3_p0_write) arch_r4111 <= blk28000001_write_1_3_4111_data;
    if (stream_capture_b1_c3_p0_write) arch_r4112 <= blk28000001_write_1_3_4112_data;
    if (stream_capture_b1_c3_p0_write) arch_r4113 <= blk28000001_write_1_3_4113_data;
    if (stream_capture_b1_c3_p0_write) arch_r4114 <= blk28000001_write_1_3_4114_data;
    if (stream_capture_b1_c4_p0_write) arch_r4115 <= blk28000001_write_1_4_4115_data;
    if (stream_capture_b1_c4_p0_write) arch_r4116 <= blk28000001_write_1_4_4116_data;
    if (stream_capture_b1_c4_p0_write) arch_r4117 <= blk28000001_write_1_4_4117_data;
    if (stream_capture_b1_c4_p0_write) arch_r4118 <= blk28000001_write_1_4_4118_data;
    if (stream_capture_b1_c4_p0_write) arch_r4119 <= blk28000001_write_1_4_4119_data;
    if (stream_capture_b1_c4_p0_write) arch_r4120 <= blk28000001_write_1_4_4120_data;
    if (stream_capture_b1_c4_p0_write) arch_r4121 <= blk28000001_write_1_4_4121_data;
    if (stream_capture_b1_c4_p0_write) arch_r4122 <= blk28000001_write_1_4_4122_data;
    if (stream_capture_b1_c4_p0_write) arch_r4123 <= blk28000001_write_1_4_4123_data;
    if (stream_capture_b1_c1_p1_write) arch_r4126 <= blk28000001_write_1_1_4126_data;
    if (arch_r4137_c0_we) arch_r4137 <= direct_out_b28000001_c2_s8_use_e2_exclude_c2_s8;
    if (stream_capture_b1_c4_p0_write) arch_r4142 <= blk28000001_write_1_4_4142_data;
    if (arch_r4149_c0_we) arch_r4149 <= direct_out_b28000001_c2_s3_use_e2_exclude_c2_s3;
    if (stream_capture_b1_c3_p0_write) arch_r4154 <= blk28000001_write_1_3_4154_data;
end

always @(posedge clk) begin
    if (capture_b1_c0_s0_enable_source_issue) lreg_b28000001_c0_s0_0 <= direct_out_b28000001_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b1_c1_s3_enable_source_issue) lreg_b28000001_c1_s3_3 <= direct_out_b28000001_c1_s3_use_e1_exclude_c1_s3;
    if (capture_b1_c1_s5_enable_source_issue) lreg_b28000001_c1_s5_5 <= direct_out_b28000001_c1_s5_use_e1_exclude_c1_s5;
    if (capture_b1_c2_s5_enable_source_issue) lreg_b28000001_c2_s5_5 <= direct_out_b28000001_c2_s5_use_e2_exclude_c2_s5;
    if (capture_b1_c2_s10_enable_source_issue) lreg_b28000001_c2_s10_10 <= direct_out_b28000001_c2_s10_use_e2_exclude_c2_s10;
    if (capture_b1_c2_s13_enable_source_issue) lreg_b28000001_c2_s13_13 <= direct_out_b28000001_c2_s13_use_e2_exclude_c2_s13;
    if (capture_b1_c3_s4_enable_source_issue) lreg_b28000001_c3_s4_4 <= direct_out_b28000001_c3_s4_use_e3_exclude_c3_s4;
    if (capture_b1_c4_s2_enable_source_issue) lreg_b28000001_c4_s2_2 <= direct_out_b28000001_c4_s2_use_e4_exclude_c4_s2;
    if (capture_b1_c4_s3_enable_source_issue) lreg_b28000001_c4_s3_3 <= direct_out_b28000001_c4_s3_use_e4_exclude_c4_s3;
    if (capture_b1_c4_s6_enable_source_issue) lreg_b28000001_c4_s6_6 <= direct_out_b28000001_c4_s6_use_e4_exclude_c4_s6;
end

endmodule
