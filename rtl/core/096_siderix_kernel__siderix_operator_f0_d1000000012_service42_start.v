// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000012_service42_start (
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
    output [31:0] stream_pin_endpoint0_field12,
    output [31:0] stream_pin_endpoint0_field13,
    output [31:0] stream_pin_endpoint0_field14,
    output [31:0] stream_pin_endpoint0_field15,
    output [31:0] stream_pin_endpoint0_field16,
    output [31:0] stream_pin_endpoint0_field17,
    output [31:0] stream_pin_endpoint0_field18,
    output [31:0] stream_pin_endpoint0_field19,
    output [31:0] stream_pin_endpoint0_field20,
    output [31:0] stream_pin_endpoint0_field21,
    output [31:0] stream_pin_endpoint0_field22,
    output [31:0] stream_pin_endpoint0_field23,
    output [31:0] stream_pin_endpoint0_field24,
    output [31:0] stream_pin_endpoint0_field25,
    output [31:0] stream_pin_endpoint0_field26,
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
    input [31:0] stream_pin_endpoint0_ingress12,
    input [31:0] stream_pin_endpoint0_ingress13,
    input [31:0] stream_pin_endpoint0_ingress14,
    input [31:0] stream_pin_endpoint0_ingress15,
    input [31:0] stream_pin_endpoint0_ingress16,
    input [31:0] stream_pin_endpoint0_ingress17,
    input [31:0] stream_pin_endpoint0_ingress18,
    input [31:0] stream_pin_endpoint0_ingress19,
    input [31:0] stream_pin_endpoint0_ingress20,
    input [31:0] stream_pin_endpoint0_ingress21,
    input [31:0] stream_pin_endpoint0_ingress22,
    input [31:0] stream_pin_endpoint0_ingress23,
    input [31:0] stream_pin_endpoint0_ingress24,
    input [31:0] stream_pin_endpoint0_ingress25,
    input [31:0] stream_pin_endpoint0_ingress26,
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
    input stream_pin_endpoint1_available_next,
    output stream_pin_endpoint1_reserved_next,
    output stream_pin_endpoint1_quota_next,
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
    output [31:0] stream_pin_endpoint1_field11,
    output [31:0] stream_pin_endpoint1_field12,
    output [31:0] stream_pin_endpoint1_field13,
    output [31:0] stream_pin_endpoint1_field14,
    output [31:0] stream_pin_endpoint1_field15,
    output [31:0] stream_pin_endpoint1_field16,
    output [31:0] stream_pin_endpoint1_field17,
    output [31:0] stream_pin_endpoint1_field18,
    output [31:0] stream_pin_endpoint1_field19,
    output [31:0] stream_pin_endpoint1_field20,
    output [31:0] stream_pin_endpoint1_field21,
    output [31:0] stream_pin_endpoint1_field22,
    output [31:0] stream_pin_endpoint1_field23,
    output [31:0] stream_pin_endpoint1_field24,
    output [31:0] stream_pin_endpoint1_field25,
    output [31:0] stream_pin_endpoint1_field26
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
    string siderix_stream_classified;
    string siderix_stream_parsed;
    `endif
    // M14 kernel interface contract:
//   param `classified` (in, stream [864b, 27 field(s), 108B storage], axis, data=864b) → stream `classified`
//   param `parsed` (out, stream [864b, 27 field(s), 108B storage], axis, data=864b) → stream `parsed`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk11000001_admission_first_q = 1'd1;
reg blk11000001_token_first_s0 = 1'd0;
reg blk11000001_token_first_s1 = 1'd0;
reg blk11000001_token_first_s2 = 1'd0;
reg blk11000001_token_last_token_s0 = 1'd0;
reg blk11000001_token_last_token_s1 = 1'd0;
reg blk11000001_token_last_token_s2 = 1'd0;
reg blk11000001_r0_pending_q = 1'd1;
reg launch_seen_q = 1'd0;
reg blk11000001_r0_token_q = 1'd0;
reg [2:0] blk11000001_valid_q = 3'd0;
reg [1:0] blk11000001_phase_q = 2'd0;
reg [31:0] pipeline_b1_v4112_g1_q = 32'd0;
reg [31:0] pipeline_b1_v4113_g1_q = 32'd0;
reg stream_capture_b1_c0_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_reserved_b1_p1 = 1'd0;
reg [31:0] pipeline_b1_v4096_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4097_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4098_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4099_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4100_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4101_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4102_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4103_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4104_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4105_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4106_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4107_g0_q = 32'd0;
reg [7:0] pipeline_b1_v4109_g0_q = 8'd0;
reg [31:0] pipeline_b1_v4110_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4111_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4112_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4113_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4114_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4115_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4116_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4117_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4118_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4119_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4120_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4121_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4122_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4123_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4124_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4125_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4126_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4127_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4165_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4166_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4167_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4168_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4169_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4170_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4171_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4172_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4173_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4174_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4175_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4176_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4177_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4178_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4179_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4180_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4181_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4182_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4183_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4184_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4185_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4186_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4187_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4188_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4189_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4190_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4191_g0_q = 32'd0;
wire blk11000001_stream_request_i116_r0;
wire blk11000001_admission_first = blk11000001_admission_first_q;
wire blk11000001_r0_candidate;
wire blk11000001_r0_admit;
wire blk11000001_r0_preparation_next;
wire [1:0] blk11000001_phase_next_use_e0;
wire blk11000001_r0_candidate_next;
wire blk11000001_r0_live = blk11000001_r0_token_q;
wire blk11000001_r0_c0_active = ((!(|blk11000001_phase_q)) & blk11000001_r0_admit);
wire blk11000001_r0_c1_active = (blk11000001_r0_live & (($unsigned(blk11000001_phase_q) == $unsigned(2'd1)) & (((blk11000001_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk11000001_r0_c2_active = (blk11000001_r0_live & (($unsigned(blk11000001_phase_q) == $unsigned(2'd2)) & (((blk11000001_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk11000001_r0_c3_active = (blk11000001_r0_live & ((!(|blk11000001_phase_q)) & (((blk11000001_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk11000001_r0_c4_active = (blk11000001_r0_live & (($unsigned(blk11000001_phase_q) == $unsigned(2'd1)) & (((blk11000001_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk11000001_r0_c6_active = (blk11000001_r0_live & ((!(|blk11000001_phase_q)) & (((blk11000001_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk11000001_r0_c0_selected = (blk11000001_r0_c0_active & blk11000001_r0_live);
wire blk11000001_c1_execute = (blk11000001_r0_live & ($unsigned(blk11000001_phase_q) == $unsigned(2'd1)));
wire blk11000001_r0_c1_selected = (blk11000001_r0_c1_active & blk11000001_r0_live);
wire blk11000001_r0_c2_selected = (blk11000001_r0_c2_active & blk11000001_r0_live);
wire blk11000001_r0_c3_selected = (blk11000001_r0_c3_active & blk11000001_r0_live);
wire blk11000001_r0_c4_selected = (blk11000001_r0_c4_active & blk11000001_r0_live);
wire blk11000001_c6_token_last = blk11000001_token_last_token_s1;
wire blk11000001_r0_c6_selected = (blk11000001_r0_c6_active & blk11000001_r0_live);
wire [5:0] blk11000001_commit = {blk11000001_r0_c6_selected, blk11000001_r0_c4_selected, blk11000001_r0_c3_selected, blk11000001_r0_c2_selected, blk11000001_r0_c1_selected, blk11000001_r0_c0_selected};
wire [7:0] pipeline_b1_v4109_g0_read_e0_w8s = pipeline_b1_v4109_g0_q;
wire direct_out_b11000001_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(pipeline_b1_v4109_g0_read_e0_w8s) < 8'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4109_g0_read_e0_w8s}) != $unsigned(32'd1));
wire direct_out_b11000001_c0_s2_use_e0_exclude_c0_s2 = (|{{24{(($signed(pipeline_b1_v4109_g0_read_e0_w8s) < 8'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4109_g0_read_e0_w8s});
wire direct_out_b11000001_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{24{(($signed(pipeline_b1_v4109_g0_read_e0_w8s) < 8'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4109_g0_read_e0_w8s}) == $unsigned(32'd2));
wire [31:0] pipeline_b1_v4110_g0_read_e0_w32s = pipeline_b1_v4110_g0_q;
wire [31:0] direct_out_b11000001_c0_s4_use_e0_exclude_c0_s4 = (pipeline_b1_v4110_g0_read_e0_w32s + 32'd1);
wire direct_out_b11000001_c0_s5_use_e0_exclude_c0_s5 = ($unsigned({{24{(($signed(pipeline_b1_v4109_g0_read_e0_w8s) < 8'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4109_g0_read_e0_w8s}) == $unsigned(32'd1));
wire direct_out_b11000001_c0_s6_use_e0_exclude_c0_s6 = (!(|{{24{(($signed(pipeline_b1_v4109_g0_read_e0_w8s) < 8'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4109_g0_read_e0_w8s}));
wire [7:0] direct_out_b11000001_c0_s7_use_e0_exclude_c0_s7 = (pipeline_b1_v4109_g0_read_e0_w8s + 8'd1);
wire [31:0] pipeline_b1_v4114_g0_read_e1_w32s = pipeline_b1_v4114_g0_q;
wire [31:0] direct_out_b11000001_c1_s0_use_e1_exclude_c1_s0 = (pipeline_b1_v4114_g0_read_e1_w32s + 32'd1);
wire [31:0] pipeline_b1_v4115_g0_read_e1_w32s = pipeline_b1_v4115_g0_q;
wire direct_out_b11000001_c1_s2_use_e1_exclude_c1_s2 = (!(|pipeline_b1_v4115_g0_read_e1_w32s));
wire [5:0] pipeline_b1_v4168_g0_read_e1_w6s = pipeline_b1_v4168_g0_q;
wire [5:0] direct_out_b11000001_c1_s3_use_e1_exclude_c1_s3 = (pipeline_b1_v4168_g0_read_e1_w6s & 6'd32);
wire [4:0] pipeline_b1_v4168_g0_read_e1_w5s = pipeline_b1_v4168_g0_q;
wire [31:0] pipeline_b1_v4168_g0_read_e1_w32s = pipeline_b1_v4168_g0_q;
wire [26:0] direct_out_b11000001_c1_s5_use_e1_exclude_c1_s5 = (pipeline_b1_v4168_g0_read_e1_w32s >> 5);
wire direct_out_b11000001_c1_s6_use_e1_exclude_c1_s6 = direct_out_b11000001_c1_s5_use_e1_exclude_c1_s5[0];
wire direct_out_b11000001_c1_s7_use_e1_exclude_c1_s7 = ($unsigned(32'd4) < $unsigned({{27{1'b0}}, pipeline_b1_v4168_g0_read_e1_w5s}));
wire direct_out_b11000001_c1_s8_use_e1_exclude_c1_s8 = ($unsigned(32'd8) < $unsigned({{27{1'b0}}, pipeline_b1_v4168_g0_read_e1_w5s}));
wire direct_out_b11000001_c1_s9_use_e1_exclude_c1_s9 = ($unsigned(32'd12) < $unsigned({{27{1'b0}}, pipeline_b1_v4168_g0_read_e1_w5s}));
wire direct_out_b11000001_c1_s10_use_e1_exclude_c1_s10 = (!(|{{26{1'b0}}, direct_out_b11000001_c1_s3_use_e1_exclude_c1_s3}));
wire direct_out_b11000001_c1_s11_use_e1_exclude_c1_s11 = ($unsigned({{27{1'b0}}, pipeline_b1_v4168_g0_read_e1_w5s}) < $unsigned(32'd5));
wire direct_out_b11000001_c1_s12_use_e1_exclude_c1_s12 = ($unsigned({{27{1'b0}}, pipeline_b1_v4168_g0_read_e1_w5s}) < $unsigned(32'd9));
wire direct_out_b11000001_c1_s13_use_e1_exclude_c1_s13 = ($unsigned({{27{1'b0}}, pipeline_b1_v4168_g0_read_e1_w5s}) < $unsigned(32'd13));
wire [31:0] pipeline_b1_v4182_g0_read_e1_w32s = pipeline_b1_v4182_g0_q;
wire direct_out_b11000001_c1_s14_use_e1_exclude_c1_s14 = ($unsigned(pipeline_b1_v4182_g0_read_e1_w32s) != $unsigned(32'd8));
wire direct_out_b11000001_c1_s15_use_e1_exclude_c1_s15 = ($unsigned(pipeline_b1_v4182_g0_read_e1_w32s) != $unsigned(32'd9));
wire direct_out_b11000001_c1_s16_use_e1_exclude_c1_s16;
wire direct_out_b11000001_c1_s17_use_e1_exclude_c1_s17;
wire direct_out_b11000001_c1_s18_use_e1_exclude_c1_s18;
wire direct_out_b11000001_c1_s19_use_e1_exclude_c1_s19;
wire direct_out_b11000001_c1_s20_use_e1_exclude_c1_s20;
wire direct_out_b11000001_c1_s21_use_e1_exclude_c1_s21;
wire direct_out_b11000001_c1_s22_use_e1_exclude_c1_s22;
wire direct_out_b11000001_c1_s23_use_e1_exclude_c1_s23;
wire direct_out_b11000001_c1_s24_use_e1_exclude_c1_s24;
wire direct_out_b11000001_c1_s25_use_e1_exclude_c1_s25 = (!direct_out_b11000001_c1_s21_use_e1_exclude_c1_s21);
wire direct_out_b11000001_c1_s26_use_e1_exclude_c1_s26 = (!direct_out_b11000001_c1_s20_use_e1_exclude_c1_s20);
wire direct_out_b11000001_c1_s27_use_e1_exclude_c1_s27 = (!direct_out_b11000001_c1_s19_use_e1_exclude_c1_s19);
wire direct_out_b11000001_c1_s28_use_e1_exclude_c1_s28 = (!direct_out_b11000001_c1_s22_use_e1_exclude_c1_s22);
wire direct_out_b11000001_c1_s29_use_e1_exclude_c1_s29 = (!direct_out_b11000001_c1_s23_use_e1_exclude_c1_s23);
wire direct_out_b11000001_c1_s30_use_e1_exclude_c1_s30 = (!direct_out_b11000001_c1_s24_use_e1_exclude_c1_s24);
wire [31:0] pipeline_b1_v4122_g0_read_e1_w32s = pipeline_b1_v4122_g0_q;
wire [31:0] pipeline_b1_v4165_g0_read_e1_w32s = pipeline_b1_v4165_g0_q;
wire [31:0] direct_out_b11000001_c1_s31_use_e1_exclude_c1_s31 = (direct_out_b11000001_c1_s19_use_e1_exclude_c1_s19 ? pipeline_b1_v4122_g0_read_e1_w32s : pipeline_b1_v4165_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4121_g0_read_e1_w32s = pipeline_b1_v4121_g0_q;
wire [31:0] pipeline_b1_v4166_g0_read_e1_w32s = pipeline_b1_v4166_g0_q;
wire [31:0] direct_out_b11000001_c1_s32_use_e1_exclude_c1_s32 = (direct_out_b11000001_c1_s20_use_e1_exclude_c1_s20 ? pipeline_b1_v4121_g0_read_e1_w32s : pipeline_b1_v4166_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4120_g0_read_e1_w32s = pipeline_b1_v4120_g0_q;
wire [31:0] pipeline_b1_v4167_g0_read_e1_w32s = pipeline_b1_v4167_g0_q;
wire [31:0] direct_out_b11000001_c1_s33_use_e1_exclude_c1_s33 = (direct_out_b11000001_c1_s21_use_e1_exclude_c1_s21 ? pipeline_b1_v4120_g0_read_e1_w32s : pipeline_b1_v4167_g0_read_e1_w32s);
wire direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 = ($unsigned(pipeline_b1_v4182_g0_read_e1_w32s) == $unsigned(32'd9));
wire direct_out_b11000001_c1_s35_use_e1_exclude_c1_s35 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 & direct_out_b11000001_c1_s6_use_e1_exclude_c1_s6);
wire [31:0] direct_out_b11000001_c1_s36_use_e1_exclude_c1_s36;
wire direct_out_b11000001_c1_s37_use_e1_exclude_c1_s37 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 & direct_out_b11000001_c1_s10_use_e1_exclude_c1_s10);
wire [7:0] pipeline_b1_v4109_g0_read_e1_w8s = pipeline_b1_v4109_g0_q;
wire [7:0] direct_out_b11000001_c1_s38_use_e1_exclude_c1_s38;
wire direct_out_b11000001_c1_s39_use_e1_exclude_c1_s39 = (direct_out_b11000001_c1_s15_use_e1_exclude_c1_s15 & direct_out_b11000001_c1_s14_use_e1_exclude_c1_s14);
wire [31:0] pipeline_b1_v4191_g0_read_e1_w32s = pipeline_b1_v4191_g0_q;
wire [31:0] pipeline_b1_v4123_g0_read_e1_w32s = pipeline_b1_v4123_g0_q;
wire [31:0] direct_out_b11000001_c1_s40_use_e1_exclude_c1_s40;
wire [31:0] pipeline_b1_v4127_g0_read_e1_w32s = pipeline_b1_v4127_g0_q;
wire [31:0] direct_out_b11000001_c1_s41_use_e1_exclude_c1_s41;
wire [31:0] pipeline_b1_v4116_g0_read_e1_w32s = pipeline_b1_v4116_g0_q;
wire [31:0] direct_out_b11000001_c1_s42_use_e1_exclude_c1_s42 = (direct_out_b11000001_c1_s16_use_e1_exclude_c1_s16 ? pipeline_b1_v4167_g0_read_e1_w32s : pipeline_b1_v4116_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4117_g0_read_e1_w32s = pipeline_b1_v4117_g0_q;
wire [31:0] direct_out_b11000001_c1_s43_use_e1_exclude_c1_s43 = (direct_out_b11000001_c1_s17_use_e1_exclude_c1_s17 ? pipeline_b1_v4166_g0_read_e1_w32s : pipeline_b1_v4117_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4118_g0_read_e1_w32s = pipeline_b1_v4118_g0_q;
wire [31:0] direct_out_b11000001_c1_s44_use_e1_exclude_c1_s44 = (direct_out_b11000001_c1_s18_use_e1_exclude_c1_s18 ? pipeline_b1_v4165_g0_read_e1_w32s : pipeline_b1_v4118_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4119_g0_read_e1_w32s = pipeline_b1_v4119_g0_q;
wire [31:0] direct_out_b11000001_c1_s45_use_e1_exclude_c1_s45;
wire direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 = (direct_out_b11000001_c1_s2_use_e1_exclude_c1_s2 & direct_out_b11000001_c1_s35_use_e1_exclude_c1_s35);
wire [31:0] direct_out_b11000001_c1_s47_use_e1_exclude_c1_s47 = ({{31{1'b0}}, direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46} & {{31{1'b0}}, direct_out_b11000001_c1_s24_use_e1_exclude_c1_s24});
wire [31:0] direct_out_b11000001_c1_s48_use_e1_exclude_c1_s48 = ({{31{1'b0}}, direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46} & {{31{1'b0}}, direct_out_b11000001_c1_s23_use_e1_exclude_c1_s23});
wire [31:0] direct_out_b11000001_c1_s49_use_e1_exclude_c1_s49 = ({{31{1'b0}}, direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46} & {{31{1'b0}}, direct_out_b11000001_c1_s22_use_e1_exclude_c1_s22});
wire direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 = ($unsigned(pipeline_b1_v4182_g0_read_e1_w32s) == $unsigned(32'd8));
wire direct_out_b11000001_c1_s51_use_e1_exclude_c1_s51 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 | direct_out_b11000001_c1_s35_use_e1_exclude_c1_s35);
wire direct_out_b11000001_c1_s52_use_e1_exclude_c1_s52 = (direct_out_b11000001_c1_s39_use_e1_exclude_c1_s39 | direct_out_b11000001_c1_s37_use_e1_exclude_c1_s37);
wire direct_out_b11000001_c1_s53_use_e1_exclude_c1_s53 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 & direct_out_b11000001_c1_s25_use_e1_exclude_c1_s25);
wire direct_out_b11000001_c1_s54_use_e1_exclude_c1_s54 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 & direct_out_b11000001_c1_s26_use_e1_exclude_c1_s26);
wire direct_out_b11000001_c1_s55_use_e1_exclude_c1_s55 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 & direct_out_b11000001_c1_s27_use_e1_exclude_c1_s27);
wire direct_out_b11000001_c1_s56_use_e1_exclude_c1_s56 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 & direct_out_b11000001_c1_s28_use_e1_exclude_c1_s28);
wire direct_out_b11000001_c1_s57_use_e1_exclude_c1_s57 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 & direct_out_b11000001_c1_s29_use_e1_exclude_c1_s29);
wire direct_out_b11000001_c1_s58_use_e1_exclude_c1_s58 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 & direct_out_b11000001_c1_s30_use_e1_exclude_c1_s30);
wire [31:0] pipeline_b1_v4190_g0_read_e1_w32s = pipeline_b1_v4190_g0_q;
wire [31:0] pipeline_b1_v4096_g0_read_e1_w32s = pipeline_b1_v4096_g0_q;
wire [31:0] direct_out_b11000001_c1_s59_use_e1_exclude_c1_s59 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4190_g0_read_e1_w32s : pipeline_b1_v4096_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4189_g0_read_e1_w32s = pipeline_b1_v4189_g0_q;
wire [31:0] pipeline_b1_v4097_g0_read_e1_w32s = pipeline_b1_v4097_g0_q;
wire [31:0] direct_out_b11000001_c1_s60_use_e1_exclude_c1_s60 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4189_g0_read_e1_w32s : pipeline_b1_v4097_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4188_g0_read_e1_w32s = pipeline_b1_v4188_g0_q;
wire [31:0] pipeline_b1_v4098_g0_read_e1_w32s = pipeline_b1_v4098_g0_q;
wire [31:0] direct_out_b11000001_c1_s61_use_e1_exclude_c1_s61 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4188_g0_read_e1_w32s : pipeline_b1_v4098_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4187_g0_read_e1_w32s = pipeline_b1_v4187_g0_q;
wire [31:0] pipeline_b1_v4099_g0_read_e1_w32s = pipeline_b1_v4099_g0_q;
wire [31:0] direct_out_b11000001_c1_s62_use_e1_exclude_c1_s62 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4187_g0_read_e1_w32s : pipeline_b1_v4099_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4186_g0_read_e1_w32s = pipeline_b1_v4186_g0_q;
wire [31:0] pipeline_b1_v4100_g0_read_e1_w32s = pipeline_b1_v4100_g0_q;
wire [31:0] direct_out_b11000001_c1_s63_use_e1_exclude_c1_s63 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4186_g0_read_e1_w32s : pipeline_b1_v4100_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4185_g0_read_e1_w32s = pipeline_b1_v4185_g0_q;
wire [31:0] pipeline_b1_v4101_g0_read_e1_w32s = pipeline_b1_v4101_g0_q;
wire [31:0] direct_out_b11000001_c1_s64_use_e1_exclude_c1_s64 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4185_g0_read_e1_w32s : pipeline_b1_v4101_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4184_g0_read_e1_w32s = pipeline_b1_v4184_g0_q;
wire [31:0] pipeline_b1_v4102_g0_read_e1_w32s = pipeline_b1_v4102_g0_q;
wire [31:0] direct_out_b11000001_c1_s65_use_e1_exclude_c1_s65 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4184_g0_read_e1_w32s : pipeline_b1_v4102_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4183_g0_read_e1_w32s = pipeline_b1_v4183_g0_q;
wire [31:0] pipeline_b1_v4103_g0_read_e1_w32s = pipeline_b1_v4103_g0_q;
wire [31:0] direct_out_b11000001_c1_s66_use_e1_exclude_c1_s66 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4183_g0_read_e1_w32s : pipeline_b1_v4103_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4179_g0_read_e1_w32s = pipeline_b1_v4179_g0_q;
wire [31:0] pipeline_b1_v4104_g0_read_e1_w32s = pipeline_b1_v4104_g0_q;
wire [31:0] direct_out_b11000001_c1_s67_use_e1_exclude_c1_s67 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4179_g0_read_e1_w32s : pipeline_b1_v4104_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4178_g0_read_e1_w32s = pipeline_b1_v4178_g0_q;
wire [31:0] pipeline_b1_v4105_g0_read_e1_w32s = pipeline_b1_v4105_g0_q;
wire [31:0] direct_out_b11000001_c1_s68_use_e1_exclude_c1_s68 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4178_g0_read_e1_w32s : pipeline_b1_v4105_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4177_g0_read_e1_w32s = pipeline_b1_v4177_g0_q;
wire [31:0] pipeline_b1_v4106_g0_read_e1_w32s = pipeline_b1_v4106_g0_q;
wire [31:0] direct_out_b11000001_c1_s69_use_e1_exclude_c1_s69 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4177_g0_read_e1_w32s : pipeline_b1_v4106_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4176_g0_read_e1_w32s = pipeline_b1_v4176_g0_q;
wire [31:0] pipeline_b1_v4107_g0_read_e1_w32s = pipeline_b1_v4107_g0_q;
wire [31:0] direct_out_b11000001_c1_s70_use_e1_exclude_c1_s70 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4176_g0_read_e1_w32s : pipeline_b1_v4107_g0_read_e1_w32s);
wire [7:0] direct_out_b11000001_c1_s71_use_e1_exclude_c1_s71 = (direct_out_b11000001_c1_s52_use_e1_exclude_c1_s52 ? direct_out_b11000001_c1_s38_use_e1_exclude_c1_s38 : 8'd0);
wire [31:0] pipeline_b1_v4110_g0_read_e1_w32s = pipeline_b1_v4110_g0_q;
wire [31:0] direct_out_b11000001_c1_s72_use_e1_exclude_c1_s72 = (direct_out_b11000001_c1_s51_use_e1_exclude_c1_s51 ? direct_out_b11000001_c1_s36_use_e1_exclude_c1_s36 : pipeline_b1_v4110_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4181_g0_read_e1_w32s = pipeline_b1_v4181_g0_q;
wire [31:0] pipeline_b1_v4111_g0_read_e1_w32s = pipeline_b1_v4111_g0_q;
wire [31:0] direct_out_b11000001_c1_s73_use_e1_exclude_c1_s73 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4181_g0_read_e1_w32s : pipeline_b1_v4111_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4180_g0_read_e1_w32s = pipeline_b1_v4180_g0_q;
wire [31:0] pipeline_b1_v4112_g0_read_e1_w32s = pipeline_b1_v4112_g0_q;
wire [31:0] direct_out_b11000001_c1_s74_use_e1_exclude_c1_s74 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4180_g0_read_e1_w32s : pipeline_b1_v4112_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4113_g0_read_e1_w32s = pipeline_b1_v4113_g0_q;
wire [31:0] direct_out_b11000001_c1_s75_use_e1_exclude_c1_s75 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4168_g0_read_e1_w32s : pipeline_b1_v4113_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s76_use_e1_exclude_c1_s76 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4167_g0_read_e1_w32s : pipeline_b1_v4114_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s77_use_e1_exclude_c1_s77 = (direct_out_b11000001_c1_s50_use_e1_exclude_c1_s50 ? pipeline_b1_v4165_g0_read_e1_w32s : pipeline_b1_v4115_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s78_use_e1_exclude_c1_s78 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 ? direct_out_b11000001_c1_s42_use_e1_exclude_c1_s42 : pipeline_b1_v4116_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s79_use_e1_exclude_c1_s79 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 ? direct_out_b11000001_c1_s43_use_e1_exclude_c1_s43 : pipeline_b1_v4117_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s80_use_e1_exclude_c1_s80 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 ? direct_out_b11000001_c1_s44_use_e1_exclude_c1_s44 : pipeline_b1_v4118_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s81_use_e1_exclude_c1_s81 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 ? direct_out_b11000001_c1_s45_use_e1_exclude_c1_s45 : pipeline_b1_v4119_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s82_use_e1_exclude_c1_s82 = (direct_out_b11000001_c1_s53_use_e1_exclude_c1_s53 ? pipeline_b1_v4167_g0_read_e1_w32s : pipeline_b1_v4120_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s83_use_e1_exclude_c1_s83 = (direct_out_b11000001_c1_s54_use_e1_exclude_c1_s54 ? pipeline_b1_v4166_g0_read_e1_w32s : pipeline_b1_v4121_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s84_use_e1_exclude_c1_s84 = (direct_out_b11000001_c1_s55_use_e1_exclude_c1_s55 ? pipeline_b1_v4165_g0_read_e1_w32s : pipeline_b1_v4122_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s85_use_e1_exclude_c1_s85 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 ? direct_out_b11000001_c1_s40_use_e1_exclude_c1_s40 : pipeline_b1_v4123_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4124_g0_read_e1_w32s = pipeline_b1_v4124_g0_q;
wire [31:0] direct_out_b11000001_c1_s86_use_e1_exclude_c1_s86 = (direct_out_b11000001_c1_s56_use_e1_exclude_c1_s56 ? pipeline_b1_v4167_g0_read_e1_w32s : pipeline_b1_v4124_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4125_g0_read_e1_w32s = pipeline_b1_v4125_g0_q;
wire [31:0] direct_out_b11000001_c1_s87_use_e1_exclude_c1_s87 = (direct_out_b11000001_c1_s57_use_e1_exclude_c1_s57 ? pipeline_b1_v4166_g0_read_e1_w32s : pipeline_b1_v4125_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4126_g0_read_e1_w32s = pipeline_b1_v4126_g0_q;
wire [31:0] direct_out_b11000001_c1_s88_use_e1_exclude_c1_s88 = (direct_out_b11000001_c1_s58_use_e1_exclude_c1_s58 ? pipeline_b1_v4165_g0_read_e1_w32s : pipeline_b1_v4126_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s89_use_e1_exclude_c1_s89 = (direct_out_b11000001_c1_s34_use_e1_exclude_c1_s34 ? direct_out_b11000001_c1_s41_use_e1_exclude_c1_s41 : pipeline_b1_v4127_g0_read_e1_w32s);
wire direct_out_b11000001_c1_s90_use_e1_exclude_c1_s90 = (direct_out_b11000001_c1_s39_use_e1_exclude_c1_s39 | direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46);
wire [31:0] direct_out_b11000001_c1_s91_use_e1_exclude_c1_s91 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? direct_out_b11000001_c1_s41_use_e1_exclude_c1_s41 : pipeline_b1_v4191_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s92_use_e1_exclude_c1_s92 = ((|direct_out_b11000001_c1_s47_use_e1_exclude_c1_s47) ? pipeline_b1_v4126_g0_read_e1_w32s : pipeline_b1_v4165_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s93_use_e1_exclude_c1_s93 = ((|direct_out_b11000001_c1_s48_use_e1_exclude_c1_s48) ? pipeline_b1_v4125_g0_read_e1_w32s : pipeline_b1_v4166_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s94_use_e1_exclude_c1_s94 = ((|direct_out_b11000001_c1_s49_use_e1_exclude_c1_s49) ? pipeline_b1_v4124_g0_read_e1_w32s : pipeline_b1_v4167_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s95_use_e1_exclude_c1_s95 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? direct_out_b11000001_c1_s40_use_e1_exclude_c1_s40 : pipeline_b1_v4168_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4169_g0_read_e1_w32s = pipeline_b1_v4169_g0_q;
wire [31:0] direct_out_b11000001_c1_s96_use_e1_exclude_c1_s96 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? direct_out_b11000001_c1_s31_use_e1_exclude_c1_s31 : pipeline_b1_v4169_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4170_g0_read_e1_w32s = pipeline_b1_v4170_g0_q;
wire [31:0] direct_out_b11000001_c1_s97_use_e1_exclude_c1_s97 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? direct_out_b11000001_c1_s32_use_e1_exclude_c1_s32 : pipeline_b1_v4170_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4171_g0_read_e1_w32s = pipeline_b1_v4171_g0_q;
wire [31:0] direct_out_b11000001_c1_s98_use_e1_exclude_c1_s98 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? direct_out_b11000001_c1_s33_use_e1_exclude_c1_s33 : pipeline_b1_v4171_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4172_g0_read_e1_w32s = pipeline_b1_v4172_g0_q;
wire [31:0] direct_out_b11000001_c1_s99_use_e1_exclude_c1_s99 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? direct_out_b11000001_c1_s45_use_e1_exclude_c1_s45 : pipeline_b1_v4172_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4173_g0_read_e1_w32s = pipeline_b1_v4173_g0_q;
wire [31:0] direct_out_b11000001_c1_s100_use_e1_exclude_c1_s100 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? direct_out_b11000001_c1_s44_use_e1_exclude_c1_s44 : pipeline_b1_v4173_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4174_g0_read_e1_w32s = pipeline_b1_v4174_g0_q;
wire [31:0] direct_out_b11000001_c1_s101_use_e1_exclude_c1_s101 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? direct_out_b11000001_c1_s43_use_e1_exclude_c1_s43 : pipeline_b1_v4174_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4175_g0_read_e1_w32s = pipeline_b1_v4175_g0_q;
wire [31:0] direct_out_b11000001_c1_s102_use_e1_exclude_c1_s102 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? direct_out_b11000001_c1_s42_use_e1_exclude_c1_s42 : pipeline_b1_v4175_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s103_use_e1_exclude_c1_s103 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4107_g0_read_e1_w32s : pipeline_b1_v4176_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s104_use_e1_exclude_c1_s104 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4106_g0_read_e1_w32s : pipeline_b1_v4177_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s105_use_e1_exclude_c1_s105 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4105_g0_read_e1_w32s : pipeline_b1_v4178_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s106_use_e1_exclude_c1_s106 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4104_g0_read_e1_w32s : pipeline_b1_v4179_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s107_use_e1_exclude_c1_s107 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4111_g0_read_e1_w32s : pipeline_b1_v4181_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s108_use_e1_exclude_c1_s108 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? 32'd0 : pipeline_b1_v4182_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s109_use_e1_exclude_c1_s109 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4103_g0_read_e1_w32s : pipeline_b1_v4183_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s110_use_e1_exclude_c1_s110 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4102_g0_read_e1_w32s : pipeline_b1_v4184_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s111_use_e1_exclude_c1_s111 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4101_g0_read_e1_w32s : pipeline_b1_v4185_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s112_use_e1_exclude_c1_s112 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4100_g0_read_e1_w32s : pipeline_b1_v4186_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s113_use_e1_exclude_c1_s113 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4099_g0_read_e1_w32s : pipeline_b1_v4187_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s114_use_e1_exclude_c1_s114 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4098_g0_read_e1_w32s : pipeline_b1_v4188_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s115_use_e1_exclude_c1_s115 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4097_g0_read_e1_w32s : pipeline_b1_v4189_g0_read_e1_w32s);
wire [31:0] direct_out_b11000001_c1_s116_use_e1_exclude_c1_s116 = (direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46 ? pipeline_b1_v4096_g0_read_e1_w32s : pipeline_b1_v4190_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4112_g1_read_e3_w32s = pipeline_b1_v4112_g1_q;
wire [31:0] direct_out_b11000001_c3_s0_use_e3_exclude_c3_s0;
wire [31:0] pipeline_b1_v4113_g1_read_e3_w32s = pipeline_b1_v4113_g1_q;
wire [31:0] direct_out_b11000001_c3_s1_use_e3_exclude_c3_s1 = (pipeline_b1_v4113_g1_read_e3_w32s + direct_out_b11000001_c3_s0_use_e3_exclude_c3_s0);
wire [13:0] direct_out_b11000001_c3_s2_use_e3_exclude_c3_s2 = direct_out_b11000001_c3_s1_use_e3_exclude_c3_s1[13:0];
wire [31:0] direct_out_b11000001_c3_s3_use_e3_exclude_c3_s3 = {{18{1'b0}}, direct_out_b11000001_c3_s2_use_e3_exclude_c3_s2};
wire [31:0] pipeline_b1_v4180_g0_read_e3_w32s = pipeline_b1_v4180_g0_q;
wire [31:0] direct_out_b11000001_c3_s4_use_e3_exclude_c3_s4;
wire [2:0] blk11000001_valid_next_use_e2 = ((!(|blk11000001_phase_q)) ? (((blk11000001_valid_q & (3'd7 ^ ({{2{1'b0}}, blk11000001_r0_c6_selected} << 1))) << 1) | {{2{1'b0}}, blk11000001_r0_admit}) : (blk11000001_valid_q & (3'd7 ^ ({{2{1'b0}}, blk11000001_r0_c6_selected} << 1))));
wire [1:0] blk11000001_phase_next_use_e2 = ((((blk11000001_r0_c6_selected & blk11000001_c6_token_last) | (!blk11000001_r0_live)) & (!(|blk11000001_valid_next_use_e2))) ? 2'd0 : (($unsigned(blk11000001_phase_q) == $unsigned(2'd2)) ? 2'd0 : (blk11000001_phase_q + 2'd1)));
wire blk11000001_r0_live_next = (blk11000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
wire stream_capture_b1_c0_p0_take_r0;
wire stream_capture_b1_c0_p0_admission_ready_r0 = (stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0);
wire input_capture_p0_next_owner = ((((blk11000001_r0_preparation_next & (!(|blk11000001_phase_next_use_e0))) & stream_pin_endpoint1_available_next) & (!((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk11000001_r0_admit)))) ? 1'd0 : input_capture_p0_owner_q);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire [31:0] stream_payload_b1_c3_p1_r0_f0;
wire [31:0] stream_payload_b1_c3_p1_r0_f1;
wire [31:0] stream_payload_b1_c3_p1_r0_f2;
wire [31:0] stream_payload_b1_c3_p1_r0_f3;
wire [31:0] stream_payload_b1_c3_p1_r0_f4;
wire [31:0] stream_payload_b1_c3_p1_r0_f5;
wire [31:0] stream_payload_b1_c3_p1_r0_f6;
wire [31:0] stream_payload_b1_c3_p1_r0_f7;
wire [31:0] stream_payload_b1_c3_p1_r0_f8;
wire [31:0] stream_payload_b1_c3_p1_r0_f9;
wire [31:0] stream_payload_b1_c3_p1_r0_f10;
wire [31:0] stream_payload_b1_c3_p1_r0_f11;
wire [31:0] stream_payload_b1_c3_p1_r0_f12;
wire [31:0] stream_payload_b1_c3_p1_r0_f13;
wire [31:0] stream_payload_b1_c3_p1_r0_f14;
wire [31:0] stream_payload_b1_c3_p1_r0_f15;
wire [31:0] stream_payload_b1_c3_p1_r0_f17;
wire [31:0] stream_payload_b1_c3_p1_r0_f18;
wire [31:0] stream_payload_b1_c3_p1_r0_f19;
wire [31:0] stream_payload_b1_c3_p1_r0_f20;
wire [31:0] stream_payload_b1_c3_p1_r0_f21;
wire [31:0] stream_payload_b1_c3_p1_r0_f22;
wire [31:0] stream_payload_b1_c3_p1_r0_f23;
wire [31:0] stream_payload_b1_c3_p1_r0_f24;
wire [31:0] stream_payload_b1_c3_p1_r0_f25;
wire [31:0] stream_payload_b1_c3_p1_r0_f26;
wire stream_offer_b1_c3_p1 = (blk11000001_r0_c3_selected & blk11000001_stream_request_i116_r0);
wire endpoint1_reserved_next = ((stream_reserved_b1_p1 + blk11000001_r0_admit) - blk11000001_r0_c3_selected);
wire endpoint1_reserved = stream_reserved_b1_p1;
wire endpoint1_release = (blk11000001_r0_c3_selected & (!blk11000001_stream_request_i116_r0));
wire capture_b1_c0_s1_enable_source_issue = blk11000001_commit[0];
wire capture_b1_c0_s2_enable_source_issue = blk11000001_commit[0];
wire capture_b1_c0_s3_enable_source_issue = blk11000001_commit[0];
wire capture_b1_c0_s4_enable_source_issue = blk11000001_commit[0];
wire capture_b1_c0_s5_enable_source_issue = blk11000001_commit[0];
wire capture_b1_c0_s6_enable_source_issue = blk11000001_commit[0];
wire capture_b1_c0_s7_enable_source_issue = blk11000001_commit[0];
wire capture_b1_c1_s46_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s90_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s91_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s92_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s93_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s94_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s95_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s96_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s97_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s98_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s99_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s100_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s101_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s102_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s103_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s104_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s105_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s106_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s107_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s108_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s109_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s110_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s111_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s112_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s113_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s114_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s115_enable_source_issue = blk11000001_commit[1];
wire capture_b1_c1_s116_enable_source_issue = blk11000001_commit[1];
wire [31:0] blk11000001_write_1_0_4191_data = stream_pin_endpoint0_ingress0[31:0];
wire [31:0] blk11000001_write_1_0_4165_data = stream_pin_endpoint0_ingress1[31:0];
wire [31:0] blk11000001_write_1_0_4166_data = stream_pin_endpoint0_ingress2[31:0];
wire [31:0] blk11000001_write_1_0_4167_data = stream_pin_endpoint0_ingress3[31:0];
wire [31:0] blk11000001_write_1_0_4168_data = stream_pin_endpoint0_ingress4[31:0];
wire [31:0] blk11000001_write_1_0_4169_data = stream_pin_endpoint0_ingress5[31:0];
wire [31:0] blk11000001_write_1_0_4170_data = stream_pin_endpoint0_ingress6[31:0];
wire [31:0] blk11000001_write_1_0_4171_data = stream_pin_endpoint0_ingress7[31:0];
wire [31:0] blk11000001_write_1_0_4172_data = stream_pin_endpoint0_ingress8[31:0];
wire [31:0] blk11000001_write_1_0_4173_data = stream_pin_endpoint0_ingress9[31:0];
wire [31:0] blk11000001_write_1_0_4174_data = stream_pin_endpoint0_ingress10[31:0];
wire [31:0] blk11000001_write_1_0_4175_data = stream_pin_endpoint0_ingress11[31:0];
wire [31:0] blk11000001_write_1_0_4176_data = stream_pin_endpoint0_ingress12[31:0];
wire [31:0] blk11000001_write_1_0_4177_data = stream_pin_endpoint0_ingress13[31:0];
wire [31:0] blk11000001_write_1_0_4178_data = stream_pin_endpoint0_ingress14[31:0];
wire [31:0] blk11000001_write_1_0_4179_data = stream_pin_endpoint0_ingress15[31:0];
wire [31:0] blk11000001_write_1_0_4180_data = stream_pin_endpoint0_ingress16[31:0];
wire [31:0] blk11000001_write_1_0_4181_data = stream_pin_endpoint0_ingress17[31:0];
wire [31:0] blk11000001_write_1_0_4182_data = stream_pin_endpoint0_ingress18[31:0];
wire [31:0] blk11000001_write_1_0_4183_data = stream_pin_endpoint0_ingress19[31:0];
wire [31:0] blk11000001_write_1_0_4184_data = stream_pin_endpoint0_ingress20[31:0];
wire [31:0] blk11000001_write_1_0_4185_data = stream_pin_endpoint0_ingress21[31:0];
wire [31:0] blk11000001_write_1_0_4186_data = stream_pin_endpoint0_ingress22[31:0];
wire [31:0] blk11000001_write_1_0_4187_data = stream_pin_endpoint0_ingress23[31:0];
wire [31:0] blk11000001_write_1_0_4188_data = stream_pin_endpoint0_ingress24[31:0];
wire [31:0] blk11000001_write_1_0_4189_data = stream_pin_endpoint0_ingress25[31:0];
wire [31:0] blk11000001_write_1_0_4190_data = stream_pin_endpoint0_ingress26[31:0];
// Stationary architectural register homes (one per
// register x invocation context; never per block).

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
    .ce(blk11000001_c1_execute),
    .din0(direct_out_b11000001_c1_s0_use_e1_exclude_c1_s0),
    .din1(pipeline_b1_v4110_g0_read_e1_w32s),
    .dout(fu_c0_int_mul__w32__s32__s32__VDSP3_0_y)
);

// Producer-qualified local completion-value registers
reg lreg_b11000001_c0_s1_1;
reg lreg_b11000001_c0_s2_2;
reg lreg_b11000001_c0_s3_3;
reg [31:0] lreg_b11000001_c0_s4_4;
reg lreg_b11000001_c0_s5_5;
reg lreg_b11000001_c0_s6_6;
reg [7:0] lreg_b11000001_c0_s7_7;
reg lreg_b11000001_c1_s46_46;
reg lreg_b11000001_c1_s90_90;
reg [31:0] lreg_b11000001_c1_s91_91;
reg [31:0] lreg_b11000001_c1_s92_92;
reg [31:0] lreg_b11000001_c1_s93_93;
reg [31:0] lreg_b11000001_c1_s94_94;
reg [31:0] lreg_b11000001_c1_s95_95;
reg [31:0] lreg_b11000001_c1_s96_96;
reg [31:0] lreg_b11000001_c1_s97_97;
reg [31:0] lreg_b11000001_c1_s98_98;
reg [31:0] lreg_b11000001_c1_s99_99;
reg [31:0] lreg_b11000001_c1_s100_100;
reg [31:0] lreg_b11000001_c1_s101_101;
reg [31:0] lreg_b11000001_c1_s102_102;
reg [31:0] lreg_b11000001_c1_s103_103;
reg [31:0] lreg_b11000001_c1_s104_104;
reg [31:0] lreg_b11000001_c1_s105_105;
reg [31:0] lreg_b11000001_c1_s106_106;
reg [31:0] lreg_b11000001_c1_s107_107;
reg [31:0] lreg_b11000001_c1_s108_108;
reg [31:0] lreg_b11000001_c1_s109_109;
reg [31:0] lreg_b11000001_c1_s110_110;
reg [31:0] lreg_b11000001_c1_s111_111;
reg [31:0] lreg_b11000001_c1_s112_112;
reg [31:0] lreg_b11000001_c1_s113_113;
reg [31:0] lreg_b11000001_c1_s114_114;
reg [31:0] lreg_b11000001_c1_s115_115;
reg [31:0] lreg_b11000001_c1_s116_116;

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
assign stream_pin_endpoint0_field12 = stream_pin_endpoint0_ingress12;
assign stream_pin_endpoint0_field13 = stream_pin_endpoint0_ingress13;
assign stream_pin_endpoint0_field14 = stream_pin_endpoint0_ingress14;
assign stream_pin_endpoint0_field15 = stream_pin_endpoint0_ingress15;
assign stream_pin_endpoint0_field16 = stream_pin_endpoint0_ingress16;
assign stream_pin_endpoint0_field17 = stream_pin_endpoint0_ingress17;
assign stream_pin_endpoint0_field18 = stream_pin_endpoint0_ingress18;
assign stream_pin_endpoint0_field19 = stream_pin_endpoint0_ingress19;
assign stream_pin_endpoint0_field20 = stream_pin_endpoint0_ingress20;
assign stream_pin_endpoint0_field21 = stream_pin_endpoint0_ingress21;
assign stream_pin_endpoint0_field22 = stream_pin_endpoint0_ingress22;
assign stream_pin_endpoint0_field23 = stream_pin_endpoint0_ingress23;
assign stream_pin_endpoint0_field24 = stream_pin_endpoint0_ingress24;
assign stream_pin_endpoint0_field25 = stream_pin_endpoint0_ingress25;
assign stream_pin_endpoint0_field26 = stream_pin_endpoint0_ingress26;
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = endpoint1_reserved;
assign stream_pin_endpoint1_quota = blk11000001_r0_candidate;
assign stream_pin_endpoint1_enqueue = stream_offer_b1_c3_p1;
assign stream_pin_endpoint1_release = endpoint1_release;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_reserved_next = endpoint1_reserved_next;
assign stream_pin_endpoint1_quota_next = blk11000001_r0_candidate_next;
assign stream_pin_endpoint1_field0 = stream_payload_b1_c3_p1_r0_f0;
assign stream_pin_endpoint1_field1 = stream_payload_b1_c3_p1_r0_f1;
assign stream_pin_endpoint1_field2 = stream_payload_b1_c3_p1_r0_f2;
assign stream_pin_endpoint1_field3 = stream_payload_b1_c3_p1_r0_f3;
assign stream_pin_endpoint1_field4 = stream_payload_b1_c3_p1_r0_f4;
assign stream_pin_endpoint1_field5 = stream_payload_b1_c3_p1_r0_f5;
assign stream_pin_endpoint1_field6 = stream_payload_b1_c3_p1_r0_f6;
assign stream_pin_endpoint1_field7 = stream_payload_b1_c3_p1_r0_f7;
assign stream_pin_endpoint1_field8 = stream_payload_b1_c3_p1_r0_f8;
assign stream_pin_endpoint1_field9 = stream_payload_b1_c3_p1_r0_f9;
assign stream_pin_endpoint1_field10 = stream_payload_b1_c3_p1_r0_f10;
assign stream_pin_endpoint1_field11 = stream_payload_b1_c3_p1_r0_f11;
assign stream_pin_endpoint1_field12 = stream_payload_b1_c3_p1_r0_f12;
assign stream_pin_endpoint1_field13 = stream_payload_b1_c3_p1_r0_f13;
assign stream_pin_endpoint1_field14 = stream_payload_b1_c3_p1_r0_f14;
assign stream_pin_endpoint1_field15 = stream_payload_b1_c3_p1_r0_f15;
assign stream_pin_endpoint1_field16 = direct_out_b11000001_c3_s4_use_e3_exclude_c3_s4;
assign stream_pin_endpoint1_field17 = stream_payload_b1_c3_p1_r0_f17;
assign stream_pin_endpoint1_field18 = stream_payload_b1_c3_p1_r0_f18;
assign stream_pin_endpoint1_field19 = stream_payload_b1_c3_p1_r0_f19;
assign stream_pin_endpoint1_field20 = stream_payload_b1_c3_p1_r0_f20;
assign stream_pin_endpoint1_field21 = stream_payload_b1_c3_p1_r0_f21;
assign stream_pin_endpoint1_field22 = stream_payload_b1_c3_p1_r0_f22;
assign stream_pin_endpoint1_field23 = stream_payload_b1_c3_p1_r0_f23;
assign stream_pin_endpoint1_field24 = stream_payload_b1_c3_p1_r0_f24;
assign stream_pin_endpoint1_field25 = stream_payload_b1_c3_p1_r0_f25;
assign stream_pin_endpoint1_field26 = stream_payload_b1_c3_p1_r0_f26;
assign blk11000001_stream_request_i116_r0 = lreg_b11000001_c1_s90_90;
assign blk11000001_r0_candidate = ((blk11000001_r0_live & blk11000001_r0_pending_q) & (!(|blk11000001_phase_q)));
assign blk11000001_r0_admit = ((((blk11000001_r0_live & blk11000001_r0_pending_q) & (!(|blk11000001_phase_q))) & stream_pin_endpoint1_available) & stream_capture_b1_c0_p0_admission_ready_r0);
assign blk11000001_r0_preparation_next = (blk11000001_r0_live_next & blk11000001_r0_pending_q);
wire [2:0] blk11000001_valid_next_use_e0 = ((!(|blk11000001_phase_q)) ? (((blk11000001_valid_q & (3'd7 ^ ({{2{1'b0}}, blk11000001_r0_c6_selected} << 1))) << 1) | {{2{1'b0}}, blk11000001_r0_admit}) : (blk11000001_valid_q & (3'd7 ^ ({{2{1'b0}}, blk11000001_r0_c6_selected} << 1))));
assign blk11000001_phase_next_use_e0 = ((((blk11000001_r0_c6_selected & blk11000001_c6_token_last) | (!blk11000001_r0_live)) & (!(|blk11000001_valid_next_use_e0))) ? 2'd0 : (($unsigned(blk11000001_phase_q) == $unsigned(2'd2)) ? 2'd0 : (blk11000001_phase_q + 2'd1)));
assign blk11000001_r0_candidate_next = ((blk11000001_r0_live_next & blk11000001_r0_pending_q) & (!(|blk11000001_phase_next_use_e0)));
assign direct_out_b11000001_c1_s16_use_e1_exclude_c1_s16 = (lreg_b11000001_c0_s3_3 & direct_out_b11000001_c1_s9_use_e1_exclude_c1_s9);
assign direct_out_b11000001_c1_s17_use_e1_exclude_c1_s17 = (lreg_b11000001_c0_s3_3 & direct_out_b11000001_c1_s8_use_e1_exclude_c1_s8);
assign direct_out_b11000001_c1_s18_use_e1_exclude_c1_s18 = (lreg_b11000001_c0_s3_3 & direct_out_b11000001_c1_s7_use_e1_exclude_c1_s7);
assign direct_out_b11000001_c1_s19_use_e1_exclude_c1_s19 = (lreg_b11000001_c0_s1_1 | direct_out_b11000001_c1_s11_use_e1_exclude_c1_s11);
assign direct_out_b11000001_c1_s20_use_e1_exclude_c1_s20 = (lreg_b11000001_c0_s1_1 | direct_out_b11000001_c1_s12_use_e1_exclude_c1_s12);
assign direct_out_b11000001_c1_s21_use_e1_exclude_c1_s21 = (lreg_b11000001_c0_s1_1 | direct_out_b11000001_c1_s13_use_e1_exclude_c1_s13);
assign direct_out_b11000001_c1_s22_use_e1_exclude_c1_s22 = (lreg_b11000001_c0_s2_2 | direct_out_b11000001_c1_s13_use_e1_exclude_c1_s13);
assign direct_out_b11000001_c1_s23_use_e1_exclude_c1_s23 = (lreg_b11000001_c0_s2_2 | direct_out_b11000001_c1_s12_use_e1_exclude_c1_s12);
assign direct_out_b11000001_c1_s24_use_e1_exclude_c1_s24 = (lreg_b11000001_c0_s2_2 | direct_out_b11000001_c1_s11_use_e1_exclude_c1_s11);
assign direct_out_b11000001_c1_s36_use_e1_exclude_c1_s36 = (direct_out_b11000001_c1_s35_use_e1_exclude_c1_s35 ? lreg_b11000001_c0_s4_4 : 32'd0);
assign direct_out_b11000001_c1_s38_use_e1_exclude_c1_s38 = (direct_out_b11000001_c1_s37_use_e1_exclude_c1_s37 ? lreg_b11000001_c0_s7_7 : pipeline_b1_v4109_g0_read_e1_w8s);
assign direct_out_b11000001_c1_s40_use_e1_exclude_c1_s40 = (lreg_b11000001_c0_s5_5 ? pipeline_b1_v4191_g0_read_e1_w32s : pipeline_b1_v4123_g0_read_e1_w32s);
assign direct_out_b11000001_c1_s41_use_e1_exclude_c1_s41 = (lreg_b11000001_c0_s6_6 ? pipeline_b1_v4191_g0_read_e1_w32s : pipeline_b1_v4127_g0_read_e1_w32s);
assign direct_out_b11000001_c1_s45_use_e1_exclude_c1_s45 = (lreg_b11000001_c0_s3_3 ? pipeline_b1_v4191_g0_read_e1_w32s : pipeline_b1_v4119_g0_read_e1_w32s);
assign direct_out_b11000001_c3_s0_use_e3_exclude_c3_s0 = (pipeline_b1_v4112_g1_read_e3_w32s + fu_c0_int_mul__w32__s32__s32__VDSP3_0_y);
assign direct_out_b11000001_c3_s4_use_e3_exclude_c3_s4 = (lreg_b11000001_c1_s46_46 ? direct_out_b11000001_c3_s3_use_e3_exclude_c3_s3 : pipeline_b1_v4180_g0_read_e3_w32s);
assign stream_capture_b1_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_payload_b1_c3_p1_r0_f0 = lreg_b11000001_c1_s91_91;
assign stream_payload_b1_c3_p1_r0_f1 = lreg_b11000001_c1_s92_92;
assign stream_payload_b1_c3_p1_r0_f2 = lreg_b11000001_c1_s93_93;
assign stream_payload_b1_c3_p1_r0_f3 = lreg_b11000001_c1_s94_94;
assign stream_payload_b1_c3_p1_r0_f4 = lreg_b11000001_c1_s95_95;
assign stream_payload_b1_c3_p1_r0_f5 = lreg_b11000001_c1_s96_96;
assign stream_payload_b1_c3_p1_r0_f6 = lreg_b11000001_c1_s97_97;
assign stream_payload_b1_c3_p1_r0_f7 = lreg_b11000001_c1_s98_98;
assign stream_payload_b1_c3_p1_r0_f8 = lreg_b11000001_c1_s99_99;
assign stream_payload_b1_c3_p1_r0_f9 = lreg_b11000001_c1_s100_100;
assign stream_payload_b1_c3_p1_r0_f10 = lreg_b11000001_c1_s101_101;
assign stream_payload_b1_c3_p1_r0_f11 = lreg_b11000001_c1_s102_102;
assign stream_payload_b1_c3_p1_r0_f12 = lreg_b11000001_c1_s103_103;
assign stream_payload_b1_c3_p1_r0_f13 = lreg_b11000001_c1_s104_104;
assign stream_payload_b1_c3_p1_r0_f14 = lreg_b11000001_c1_s105_105;
assign stream_payload_b1_c3_p1_r0_f15 = lreg_b11000001_c1_s106_106;
assign stream_payload_b1_c3_p1_r0_f17 = lreg_b11000001_c1_s107_107;
assign stream_payload_b1_c3_p1_r0_f18 = lreg_b11000001_c1_s108_108;
assign stream_payload_b1_c3_p1_r0_f19 = lreg_b11000001_c1_s109_109;
assign stream_payload_b1_c3_p1_r0_f20 = lreg_b11000001_c1_s110_110;
assign stream_payload_b1_c3_p1_r0_f21 = lreg_b11000001_c1_s111_111;
assign stream_payload_b1_c3_p1_r0_f22 = lreg_b11000001_c1_s112_112;
assign stream_payload_b1_c3_p1_r0_f23 = lreg_b11000001_c1_s113_113;
assign stream_payload_b1_c3_p1_r0_f24 = lreg_b11000001_c1_s114_114;
assign stream_payload_b1_c3_p1_r0_f25 = lreg_b11000001_c1_s115_115;
assign stream_payload_b1_c3_p1_r0_f26 = lreg_b11000001_c1_s116_116;
always @(posedge clk) begin
    if (!rst_n) blk11000001_admission_first_q <= 1'd1;
    else blk11000001_admission_first_q <= (blk11000001_r0_admit ? 1'd0 : blk11000001_admission_first_q);
    if (!rst_n) blk11000001_token_first_s0 <= 1'd0;
    else blk11000001_token_first_s0 <= ((!(|blk11000001_phase_q)) ? blk11000001_admission_first : blk11000001_token_first_s0);
    if (!rst_n) blk11000001_token_first_s1 <= 1'd0;
    else blk11000001_token_first_s1 <= ((!(|blk11000001_phase_q)) ? blk11000001_token_first_s0 : blk11000001_token_first_s1);
    if (!rst_n) blk11000001_token_first_s2 <= 1'd0;
    else blk11000001_token_first_s2 <= ((!(|blk11000001_phase_q)) ? blk11000001_token_first_s1 : blk11000001_token_first_s2);
    if (!rst_n) blk11000001_token_last_token_s0 <= 1'd0;
    else blk11000001_token_last_token_s0 <= ((!(|blk11000001_phase_q)) ? 1'd0 : blk11000001_token_last_token_s0);
    if (!rst_n) blk11000001_token_last_token_s1 <= 1'd0;
    else blk11000001_token_last_token_s1 <= ((!(|blk11000001_phase_q)) ? blk11000001_token_last_token_s0 : blk11000001_token_last_token_s1);
    if (!rst_n) blk11000001_token_last_token_s2 <= 1'd0;
    else blk11000001_token_last_token_s2 <= ((!(|blk11000001_phase_q)) ? blk11000001_token_last_token_s1 : blk11000001_token_last_token_s2);
    if (!rst_n) blk11000001_r0_pending_q <= 1'd1;
    else blk11000001_r0_pending_q <= (1'd0 ? 1'd1 : blk11000001_r0_pending_q);
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk11000001_r0_token_q <= 1'd0;
    else blk11000001_r0_token_q <= (blk11000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk11000001_valid_q <= 3'd0;
    else blk11000001_valid_q <= blk11000001_valid_next_use_e2;
    if (!rst_n) blk11000001_phase_q <= 2'd0;
    else blk11000001_phase_q <= blk11000001_phase_next_use_e2;
    if (!rst_n) pipeline_b1_v4112_g1_q <= 32'd0;
    else pipeline_b1_v4112_g1_q <= (blk11000001_r0_c4_selected ? pipeline_b1_v4112_g0_q : pipeline_b1_v4112_g1_q);
    if (!rst_n) pipeline_b1_v4113_g1_q <= 32'd0;
    else pipeline_b1_v4113_g1_q <= (blk11000001_r0_c4_selected ? pipeline_b1_v4113_g0_q : pipeline_b1_v4113_g1_q);
    if (!rst_n) stream_capture_b1_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c0_p0_full_r0 <= ((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk11000001_r0_admit));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= (((blk11000001_r0_preparation_next & (!(|blk11000001_phase_next_use_e0))) & stream_pin_endpoint1_available_next) & (!((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk11000001_r0_admit))));
    if (!rst_n) stream_reserved_b1_p1 <= 1'd0;
    else stream_reserved_b1_p1 <= ((stream_reserved_b1_p1 + blk11000001_r0_admit) - blk11000001_r0_c3_selected);
    if (!rst_n) pipeline_b1_v4096_g0_q <= 32'd0;
    else pipeline_b1_v4096_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s59_use_e1_exclude_c1_s59 : pipeline_b1_v4096_g0_q);
    if (!rst_n) pipeline_b1_v4097_g0_q <= 32'd0;
    else pipeline_b1_v4097_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s60_use_e1_exclude_c1_s60 : pipeline_b1_v4097_g0_q);
    if (!rst_n) pipeline_b1_v4098_g0_q <= 32'd0;
    else pipeline_b1_v4098_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s61_use_e1_exclude_c1_s61 : pipeline_b1_v4098_g0_q);
    if (!rst_n) pipeline_b1_v4099_g0_q <= 32'd0;
    else pipeline_b1_v4099_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s62_use_e1_exclude_c1_s62 : pipeline_b1_v4099_g0_q);
    if (!rst_n) pipeline_b1_v4100_g0_q <= 32'd0;
    else pipeline_b1_v4100_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s63_use_e1_exclude_c1_s63 : pipeline_b1_v4100_g0_q);
    if (!rst_n) pipeline_b1_v4101_g0_q <= 32'd0;
    else pipeline_b1_v4101_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s64_use_e1_exclude_c1_s64 : pipeline_b1_v4101_g0_q);
    if (!rst_n) pipeline_b1_v4102_g0_q <= 32'd0;
    else pipeline_b1_v4102_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s65_use_e1_exclude_c1_s65 : pipeline_b1_v4102_g0_q);
    if (!rst_n) pipeline_b1_v4103_g0_q <= 32'd0;
    else pipeline_b1_v4103_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s66_use_e1_exclude_c1_s66 : pipeline_b1_v4103_g0_q);
    if (!rst_n) pipeline_b1_v4104_g0_q <= 32'd0;
    else pipeline_b1_v4104_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s67_use_e1_exclude_c1_s67 : pipeline_b1_v4104_g0_q);
    if (!rst_n) pipeline_b1_v4105_g0_q <= 32'd0;
    else pipeline_b1_v4105_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s68_use_e1_exclude_c1_s68 : pipeline_b1_v4105_g0_q);
    if (!rst_n) pipeline_b1_v4106_g0_q <= 32'd0;
    else pipeline_b1_v4106_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s69_use_e1_exclude_c1_s69 : pipeline_b1_v4106_g0_q);
    if (!rst_n) pipeline_b1_v4107_g0_q <= 32'd0;
    else pipeline_b1_v4107_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s70_use_e1_exclude_c1_s70 : pipeline_b1_v4107_g0_q);
    if (!rst_n) pipeline_b1_v4109_g0_q <= 8'd0;
    else pipeline_b1_v4109_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s71_use_e1_exclude_c1_s71 : pipeline_b1_v4109_g0_q);
    if (!rst_n) pipeline_b1_v4110_g0_q <= 32'd0;
    else pipeline_b1_v4110_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s72_use_e1_exclude_c1_s72 : pipeline_b1_v4110_g0_q);
    if (!rst_n) pipeline_b1_v4111_g0_q <= 32'd0;
    else pipeline_b1_v4111_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s73_use_e1_exclude_c1_s73 : pipeline_b1_v4111_g0_q);
    if (!rst_n) pipeline_b1_v4112_g0_q <= 32'd0;
    else pipeline_b1_v4112_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s74_use_e1_exclude_c1_s74 : pipeline_b1_v4112_g0_q);
    if (!rst_n) pipeline_b1_v4113_g0_q <= 32'd0;
    else pipeline_b1_v4113_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s75_use_e1_exclude_c1_s75 : pipeline_b1_v4113_g0_q);
    if (!rst_n) pipeline_b1_v4114_g0_q <= 32'd0;
    else pipeline_b1_v4114_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s76_use_e1_exclude_c1_s76 : pipeline_b1_v4114_g0_q);
    if (!rst_n) pipeline_b1_v4115_g0_q <= 32'd0;
    else pipeline_b1_v4115_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s77_use_e1_exclude_c1_s77 : pipeline_b1_v4115_g0_q);
    if (!rst_n) pipeline_b1_v4116_g0_q <= 32'd0;
    else pipeline_b1_v4116_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s78_use_e1_exclude_c1_s78 : pipeline_b1_v4116_g0_q);
    if (!rst_n) pipeline_b1_v4117_g0_q <= 32'd0;
    else pipeline_b1_v4117_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s79_use_e1_exclude_c1_s79 : pipeline_b1_v4117_g0_q);
    if (!rst_n) pipeline_b1_v4118_g0_q <= 32'd0;
    else pipeline_b1_v4118_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s80_use_e1_exclude_c1_s80 : pipeline_b1_v4118_g0_q);
    if (!rst_n) pipeline_b1_v4119_g0_q <= 32'd0;
    else pipeline_b1_v4119_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s81_use_e1_exclude_c1_s81 : pipeline_b1_v4119_g0_q);
    if (!rst_n) pipeline_b1_v4120_g0_q <= 32'd0;
    else pipeline_b1_v4120_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s82_use_e1_exclude_c1_s82 : pipeline_b1_v4120_g0_q);
    if (!rst_n) pipeline_b1_v4121_g0_q <= 32'd0;
    else pipeline_b1_v4121_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s83_use_e1_exclude_c1_s83 : pipeline_b1_v4121_g0_q);
    if (!rst_n) pipeline_b1_v4122_g0_q <= 32'd0;
    else pipeline_b1_v4122_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s84_use_e1_exclude_c1_s84 : pipeline_b1_v4122_g0_q);
    if (!rst_n) pipeline_b1_v4123_g0_q <= 32'd0;
    else pipeline_b1_v4123_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s85_use_e1_exclude_c1_s85 : pipeline_b1_v4123_g0_q);
    if (!rst_n) pipeline_b1_v4124_g0_q <= 32'd0;
    else pipeline_b1_v4124_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s86_use_e1_exclude_c1_s86 : pipeline_b1_v4124_g0_q);
    if (!rst_n) pipeline_b1_v4125_g0_q <= 32'd0;
    else pipeline_b1_v4125_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s87_use_e1_exclude_c1_s87 : pipeline_b1_v4125_g0_q);
    if (!rst_n) pipeline_b1_v4126_g0_q <= 32'd0;
    else pipeline_b1_v4126_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s88_use_e1_exclude_c1_s88 : pipeline_b1_v4126_g0_q);
    if (!rst_n) pipeline_b1_v4127_g0_q <= 32'd0;
    else pipeline_b1_v4127_g0_q <= (blk11000001_r0_c1_selected ? direct_out_b11000001_c1_s89_use_e1_exclude_c1_s89 : pipeline_b1_v4127_g0_q);
    pipeline_b1_v4165_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4165_data : pipeline_b1_v4165_g0_q);
    pipeline_b1_v4166_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4166_data : pipeline_b1_v4166_g0_q);
    pipeline_b1_v4167_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4167_data : pipeline_b1_v4167_g0_q);
    pipeline_b1_v4168_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4168_data : pipeline_b1_v4168_g0_q);
    pipeline_b1_v4169_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4169_data : pipeline_b1_v4169_g0_q);
    pipeline_b1_v4170_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4170_data : pipeline_b1_v4170_g0_q);
    pipeline_b1_v4171_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4171_data : pipeline_b1_v4171_g0_q);
    pipeline_b1_v4172_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4172_data : pipeline_b1_v4172_g0_q);
    pipeline_b1_v4173_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4173_data : pipeline_b1_v4173_g0_q);
    pipeline_b1_v4174_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4174_data : pipeline_b1_v4174_g0_q);
    pipeline_b1_v4175_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4175_data : pipeline_b1_v4175_g0_q);
    pipeline_b1_v4176_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4176_data : pipeline_b1_v4176_g0_q);
    pipeline_b1_v4177_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4177_data : pipeline_b1_v4177_g0_q);
    pipeline_b1_v4178_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4178_data : pipeline_b1_v4178_g0_q);
    pipeline_b1_v4179_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4179_data : pipeline_b1_v4179_g0_q);
    pipeline_b1_v4180_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4180_data : pipeline_b1_v4180_g0_q);
    pipeline_b1_v4181_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4181_data : pipeline_b1_v4181_g0_q);
    pipeline_b1_v4182_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4182_data : pipeline_b1_v4182_g0_q);
    pipeline_b1_v4183_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4183_data : pipeline_b1_v4183_g0_q);
    pipeline_b1_v4184_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4184_data : pipeline_b1_v4184_g0_q);
    pipeline_b1_v4185_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4185_data : pipeline_b1_v4185_g0_q);
    pipeline_b1_v4186_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4186_data : pipeline_b1_v4186_g0_q);
    pipeline_b1_v4187_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4187_data : pipeline_b1_v4187_g0_q);
    pipeline_b1_v4188_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4188_data : pipeline_b1_v4188_g0_q);
    pipeline_b1_v4189_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4189_data : pipeline_b1_v4189_g0_q);
    pipeline_b1_v4190_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4190_data : pipeline_b1_v4190_g0_q);
    pipeline_b1_v4191_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk11000001_write_1_0_4191_data : pipeline_b1_v4191_g0_q);
end

// Architectural write networks (one-hot per context row)

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk11000001_r0_live) begin
        end
    end
end

always @(posedge clk) begin
    if (capture_b1_c0_s1_enable_source_issue) lreg_b11000001_c0_s1_1 <= direct_out_b11000001_c0_s1_use_e0_exclude_c0_s1;
    if (capture_b1_c0_s2_enable_source_issue) lreg_b11000001_c0_s2_2 <= direct_out_b11000001_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b1_c0_s3_enable_source_issue) lreg_b11000001_c0_s3_3 <= direct_out_b11000001_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b1_c0_s4_enable_source_issue) lreg_b11000001_c0_s4_4 <= direct_out_b11000001_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b1_c0_s5_enable_source_issue) lreg_b11000001_c0_s5_5 <= direct_out_b11000001_c0_s5_use_e0_exclude_c0_s5;
    if (capture_b1_c0_s6_enable_source_issue) lreg_b11000001_c0_s6_6 <= direct_out_b11000001_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b1_c0_s7_enable_source_issue) lreg_b11000001_c0_s7_7 <= direct_out_b11000001_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b1_c1_s46_enable_source_issue) lreg_b11000001_c1_s46_46 <= direct_out_b11000001_c1_s46_use_e1_exclude_c1_s46;
    if (capture_b1_c1_s90_enable_source_issue) lreg_b11000001_c1_s90_90 <= direct_out_b11000001_c1_s90_use_e1_exclude_c1_s90;
    if (capture_b1_c1_s91_enable_source_issue) lreg_b11000001_c1_s91_91 <= direct_out_b11000001_c1_s91_use_e1_exclude_c1_s91;
    if (capture_b1_c1_s92_enable_source_issue) lreg_b11000001_c1_s92_92 <= direct_out_b11000001_c1_s92_use_e1_exclude_c1_s92;
    if (capture_b1_c1_s93_enable_source_issue) lreg_b11000001_c1_s93_93 <= direct_out_b11000001_c1_s93_use_e1_exclude_c1_s93;
    if (capture_b1_c1_s94_enable_source_issue) lreg_b11000001_c1_s94_94 <= direct_out_b11000001_c1_s94_use_e1_exclude_c1_s94;
    if (capture_b1_c1_s95_enable_source_issue) lreg_b11000001_c1_s95_95 <= direct_out_b11000001_c1_s95_use_e1_exclude_c1_s95;
    if (capture_b1_c1_s96_enable_source_issue) lreg_b11000001_c1_s96_96 <= direct_out_b11000001_c1_s96_use_e1_exclude_c1_s96;
    if (capture_b1_c1_s97_enable_source_issue) lreg_b11000001_c1_s97_97 <= direct_out_b11000001_c1_s97_use_e1_exclude_c1_s97;
    if (capture_b1_c1_s98_enable_source_issue) lreg_b11000001_c1_s98_98 <= direct_out_b11000001_c1_s98_use_e1_exclude_c1_s98;
    if (capture_b1_c1_s99_enable_source_issue) lreg_b11000001_c1_s99_99 <= direct_out_b11000001_c1_s99_use_e1_exclude_c1_s99;
    if (capture_b1_c1_s100_enable_source_issue) lreg_b11000001_c1_s100_100 <= direct_out_b11000001_c1_s100_use_e1_exclude_c1_s100;
    if (capture_b1_c1_s101_enable_source_issue) lreg_b11000001_c1_s101_101 <= direct_out_b11000001_c1_s101_use_e1_exclude_c1_s101;
    if (capture_b1_c1_s102_enable_source_issue) lreg_b11000001_c1_s102_102 <= direct_out_b11000001_c1_s102_use_e1_exclude_c1_s102;
    if (capture_b1_c1_s103_enable_source_issue) lreg_b11000001_c1_s103_103 <= direct_out_b11000001_c1_s103_use_e1_exclude_c1_s103;
    if (capture_b1_c1_s104_enable_source_issue) lreg_b11000001_c1_s104_104 <= direct_out_b11000001_c1_s104_use_e1_exclude_c1_s104;
    if (capture_b1_c1_s105_enable_source_issue) lreg_b11000001_c1_s105_105 <= direct_out_b11000001_c1_s105_use_e1_exclude_c1_s105;
    if (capture_b1_c1_s106_enable_source_issue) lreg_b11000001_c1_s106_106 <= direct_out_b11000001_c1_s106_use_e1_exclude_c1_s106;
    if (capture_b1_c1_s107_enable_source_issue) lreg_b11000001_c1_s107_107 <= direct_out_b11000001_c1_s107_use_e1_exclude_c1_s107;
    if (capture_b1_c1_s108_enable_source_issue) lreg_b11000001_c1_s108_108 <= direct_out_b11000001_c1_s108_use_e1_exclude_c1_s108;
    if (capture_b1_c1_s109_enable_source_issue) lreg_b11000001_c1_s109_109 <= direct_out_b11000001_c1_s109_use_e1_exclude_c1_s109;
    if (capture_b1_c1_s110_enable_source_issue) lreg_b11000001_c1_s110_110 <= direct_out_b11000001_c1_s110_use_e1_exclude_c1_s110;
    if (capture_b1_c1_s111_enable_source_issue) lreg_b11000001_c1_s111_111 <= direct_out_b11000001_c1_s111_use_e1_exclude_c1_s111;
    if (capture_b1_c1_s112_enable_source_issue) lreg_b11000001_c1_s112_112 <= direct_out_b11000001_c1_s112_use_e1_exclude_c1_s112;
    if (capture_b1_c1_s113_enable_source_issue) lreg_b11000001_c1_s113_113 <= direct_out_b11000001_c1_s113_use_e1_exclude_c1_s113;
    if (capture_b1_c1_s114_enable_source_issue) lreg_b11000001_c1_s114_114 <= direct_out_b11000001_c1_s114_use_e1_exclude_c1_s114;
    if (capture_b1_c1_s115_enable_source_issue) lreg_b11000001_c1_s115_115 <= direct_out_b11000001_c1_s115_use_e1_exclude_c1_s115;
    if (capture_b1_c1_s116_enable_source_issue) lreg_b11000001_c1_s116_116 <= direct_out_b11000001_c1_s116_use_e1_exclude_c1_s116;
end

endmodule
