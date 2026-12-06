// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Operator 1000000047 owned by source function `tx_radio`; selected variant 0 has a dynamic completion boundary.
// Memory `odd.i` (object 0): 8192 elements, 4 bytes each; physical banks 13-14.
// Memory `even.i` (object 1): 8192 elements, 4 bytes each; physical banks 1-2.
module siderix_kernel__tx_timed_f47_component_f26_op1000000047 (
    input clk,
    input rst_n,
    input start,
    output done,
    output ret,
    output ready,
    input [31:0] time_count_arg4,
    input time_valid_arg5,
    input radio_armed_arg6,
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
    output [15:0] stream_pin_endpoint1_field0,
    output [15:0] stream_pin_endpoint1_field1,
    output [15:0] stream_pin_endpoint1_field2,
    output [15:0] stream_pin_endpoint1_field3,
    input [15:0] stream_pin_endpoint1_ingress0,
    input [15:0] stream_pin_endpoint1_ingress1,
    input [15:0] stream_pin_endpoint1_ingress2,
    input [15:0] stream_pin_endpoint1_ingress3,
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
    input stream_pin_endpoint2_available_next,
    output stream_pin_endpoint2_reserved_next,
    output stream_pin_endpoint2_quota_next,
    output [15:0] stream_pin_endpoint2_field0,
    output [15:0] stream_pin_endpoint2_field1,
    output stream_pin_endpoint2_field2,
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
    output [31:0] stream_pin_endpoint3_field7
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
    string siderix_input_2;
    `endif
    `ifdef SIDERIX_OBSERVE
    string siderix_stream_descriptors;
    string siderix_stream_iq;
    string siderix_stream_tx;
    string siderix_stream_events;
    `endif
    // M14 kernel interface contract:
//   param `descriptors` (in, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `descriptors`
//   param `iq` (in, stream [64b, 4 field(s), 8B storage], axis, data=64b) → stream `iq`
//   param `tx` (out, stream [33b, 3 field(s), 5B storage], axis, data=32b) → stream `tx`
//   param `events` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `events`
//   param `time_count` (in, scalar [32 bits], axilite subordinate id=`control`, offset=0x18 (stub))
//   param `time_valid` (in, scalar [1 bits], axilite subordinate id=`control`, offset=0x20 (stub))
//   param `radio_armed` (in, scalar [1 bits], axilite subordinate id=`control`, offset=0x28 (stub))
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg entry_admission_first_q = 1'd1;
reg entry_token_first_s0 = 1'd0;
reg entry_token_first_s1 = 1'd0;
reg entry_token_first_s2 = 1'd0;
reg entry_token_last_token_s0 = 1'd0;
reg entry_token_last_token_s1 = 1'd0;
reg entry_token_last_token_s2 = 1'd0;
reg entry_r0_pending_q = 1'd1;
reg entry_r0_token_q = 1'd1;
reg [2:0] entry_step = 3'd0;
reg entry_phase_q = 1'd0;
reg pipeline_b1_v4125_g1_q = 1'd0;
reg pipeline_b1_v4131_g1_q = 1'd0;
reg [3:0] pipeline_b1_v4137_g1_q = 4'd15;
reg [31:0] pipeline_b1_v4154_g1_q = 32'd0;
reg input_home_p0_count = 1'd0;
reg [31:0] input_home_p0_f0_r0 = 32'd0;
reg [31:0] input_home_p0_f1_r0 = 32'd0;
reg [31:0] input_home_p0_f2_r0 = 32'd0;
reg [31:0] input_home_p0_f3_r0 = 32'd0;
reg [31:0] input_home_p0_f4_r0 = 32'd0;
reg [31:0] input_home_p0_f5_r0 = 32'd0;
reg [31:0] input_home_p0_f6_r0 = 32'd0;
reg [31:0] input_home_p0_f7_r0 = 32'd0;
reg [31:0] input_home_p0_f8_r0 = 32'd0;
reg [31:0] input_home_p0_f9_r0 = 32'd0;
reg endpoint0_ready_q = 1'd0;
reg input_home_p1_count = 1'd0;
reg [15:0] input_home_p1_f0_r0 = 16'd0;
reg [15:0] input_home_p1_f1_r0 = 16'd0;
reg [15:0] input_home_p1_f2_r0 = 16'd0;
reg [15:0] input_home_p1_f3_r0 = 16'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_reserved_b1_p2 = 1'd0;
reg [15:0] pipeline_b1_v4096_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4097_g0_q = 16'd0;
reg [31:0] pipeline_b1_v4098_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4099_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4100_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4101_g0_q = 32'd0;
reg [3:0] pipeline_b1_v4102_g0_q = 4'd0;
reg [3:0] pipeline_b1_v4103_g0_q = 4'd0;
reg [31:0] pipeline_b1_v4104_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4105_g0_q = 32'd0;
reg [16:0] pipeline_b1_v4106_g0_q = 17'd0;
reg [16:0] pipeline_b1_v4107_g0_q = 17'd0;
reg pipeline_b1_v4108_g0_q = 1'd0;
reg pipeline_b1_v4109_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4110_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4111_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4112_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4113_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4114_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4115_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4116_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4117_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4118_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4119_g0_q = 16'd0;
reg [31:0] pipeline_b1_v4120_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4121_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4122_g0_q = 32'd0;
reg pipeline_b1_v4123_g0_q = 1'd0;
reg pipeline_b1_v4124_g0_q = 1'd0;
reg pipeline_b1_v4125_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4126_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4127_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4128_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4129_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4130_g0_q = 16'd0;
reg pipeline_b1_v4131_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4132_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4133_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4134_g0_q = 32'd0;
reg [3:0] pipeline_b1_v4135_g0_q = 4'd0;
reg [3:0] pipeline_b1_v4136_g0_q = 4'd9;
reg [3:0] pipeline_b1_v4137_g0_q = 4'd15;
reg pipeline_b1_v4138_g0_q = 1'd0;
reg [1:0] pipeline_b1_v4139_g0_q = 2'd0;
reg [31:0] pipeline_b1_v4140_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4141_g0_q = 32'd0;
reg pipeline_b1_v4142_g0_q = 1'd0;
reg pipeline_b1_v4143_g0_q = 1'd0;
reg pipeline_b1_v4144_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4145_g0_q = 32'd0;
reg [3:0] pipeline_b1_v4146_g0_q = 4'd0;
reg [31:0] pipeline_b1_v4147_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4148_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4149_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4150_g0_q = 32'd0;
reg [3:0] pipeline_b1_v4151_g0_q = 4'd0;
reg [3:0] pipeline_b1_v4152_g0_q = 4'd9;
reg [31:0] pipeline_b1_v4153_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4154_g0_q = 32'd0;
reg pipeline_b1_v4155_g0_q = 1'd0;
reg pipeline_b1_v4156_g0_q = 1'd0;
reg pipeline_b1_v4157_g0_q = 1'd0;
reg [15:0] pipeline_b1_v4158_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4159_g0_q = 16'd0;
reg [31:0] pipeline_b1_v4160_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4174_g0_q = 16'd0;
reg [31:0] pipeline_b1_v4179_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4239_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4240_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4241_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4244_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4245_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4246_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4247_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4248_g0_q = 16'd0;
reg endpoint2_publication_phase = 1'd0;
reg [31:0] endpoint2_input0_snapshot = 32'd0;
reg endpoint2_input1_snapshot = 1'd0;
reg endpoint2_input2_snapshot = 1'd0;
wire pipeline_b1_v4144_g0_read_e0_w1u = pipeline_b1_v4144_g0_q;
wire [15:0] pipeline_b1_v4122_g0_read_e0_w16s = pipeline_b1_v4122_g0_q;
wire direct_out_b34000001_c0_s12_use_e0_exclude_c0_s12 = ($unsigned(32'd352) < $unsigned({{16{1'b0}}, pipeline_b1_v4122_g0_read_e0_w16s}));
wire pipeline_b1_v4142_g0_read_e0_w1u = pipeline_b1_v4142_g0_q;
wire direct_out_b34000001_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b34000001_c0_s12_use_e0_exclude_c0_s12 | pipeline_b1_v4142_g0_read_e0_w1u);
wire [31:0] pipeline_b1_v4145_g0_read_e0_w32s = pipeline_b1_v4145_g0_q;
wire [31:0] pipeline_b1_v4140_g0_read_e0_w32s = pipeline_b1_v4140_g0_q;
wire [31:0] direct_out_b34000001_c0_s9_use_e0_exclude_c0_s9 = (pipeline_b1_v4145_g0_read_e0_w32s - pipeline_b1_v4140_g0_read_e0_w32s);
wire direct_out_b34000001_c0_s11_use_e0_exclude_c0_s11 = ($signed(32'd4294967295) < $signed(direct_out_b34000001_c0_s9_use_e0_exclude_c0_s9));
wire [7:0] pipeline_b1_v4126_g0_read_e0_w8s = pipeline_b1_v4126_g0_q;
wire [7:0] direct_out_b34000001_c0_s1_use_e0_exclude_c0_s1 = (pipeline_b1_v4126_g0_read_e0_w8s & 8'd224);
wire direct_out_b34000001_c0_s7_use_e0_exclude_c0_s7 = ($unsigned({{24{1'b0}}, direct_out_b34000001_c0_s1_use_e0_exclude_c0_s1}) < $unsigned(32'd96));
wire [3:0] pipeline_b1_v4126_g0_read_e0_w4s = pipeline_b1_v4126_g0_q;
wire [4:0] direct_out_b34000001_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, pipeline_b1_v4126_g0_read_e0_w4s} + 5'd31);
wire direct_out_b34000001_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{27{(($signed(direct_out_b34000001_c0_s2_use_e0_exclude_c0_s2) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b34000001_c0_s2_use_e0_exclude_c0_s2}) < $unsigned(32'd3));
wire [31:0] pipeline_b1_v4141_g0_read_e0_w32s = pipeline_b1_v4141_g0_q;
wire direct_out_b34000001_c0_s5_use_e0_exclude_c0_s5 = ($unsigned(pipeline_b1_v4141_g0_read_e0_w32s) < $unsigned(32'd65536));
wire direct_out_b34000001_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b34000001_c0_s4_use_e0_exclude_c0_s4 & direct_out_b34000001_c0_s5_use_e0_exclude_c0_s5);
wire direct_out_b34000001_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b34000001_c0_s7_use_e0_exclude_c0_s7 & direct_out_b34000001_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b34000001_c0_s10_use_e0_exclude_c0_s10 = (!direct_out_b34000001_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b34000001_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b34000001_c0_s11_use_e0_exclude_c0_s11 | direct_out_b34000001_c0_s10_use_e0_exclude_c0_s10);
wire direct_out_b34000001_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b34000001_c0_s14_use_e0_exclude_c0_s14 | direct_out_b34000001_c0_s13_use_e0_exclude_c0_s13);
wire direct_out_b34000001_c0_s16_use_e0_exclude_c0_s16 = (!direct_out_b34000001_c0_s15_use_e0_exclude_c0_s15);
wire direct_out_b34000001_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b34000001_c0_s16_use_e0_exclude_c0_s16 | direct_out_b34000001_c0_s8_use_e0_exclude_c0_s8);
wire pipeline_b1_v4124_g0_read_e0_w1u = pipeline_b1_v4124_g0_q;
wire direct_out_b34000001_c0_s18_use_e0_exclude_c0_s18 = (pipeline_b1_v4144_g0_read_e0_w1u ? direct_out_b34000001_c0_s17_use_e0_exclude_c0_s17 : pipeline_b1_v4124_g0_read_e0_w1u);
wire pipeline_b1_v4125_g0_read_e0_w1u = pipeline_b1_v4125_g0_q;
wire pipeline_b1_v4108_g0_read_e0_w1u = pipeline_b1_v4108_g0_q;
wire pipeline_b1_v4109_g0_read_e0_w1u = pipeline_b1_v4109_g0_q;
wire direct_out_b34000001_c0_s25_use_e0_exclude_c0_s25 = (pipeline_b1_v4125_g0_read_e0_w1u ? pipeline_b1_v4108_g0_read_e0_w1u : pipeline_b1_v4109_g0_read_e0_w1u);
wire direct_out_b34000001_c0_s28_use_e0_exclude_c0_s28 = (direct_out_b34000001_c0_s18_use_e0_exclude_c0_s18 | direct_out_b34000001_c0_s25_use_e0_exclude_c0_s25);
wire direct_out_b34000001_c0_s29_use_e0_exclude_c0_s29 = (!direct_out_b34000001_c0_s28_use_e0_exclude_c0_s28);
wire direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32;
wire direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21;
wire pipeline_b1_v4138_g0_read_e1_w1u = pipeline_b1_v4138_g0_q;
wire [3:0] pipeline_b1_v4152_g0_read_e1_w4u = pipeline_b1_v4152_g0_q;
wire [3:0] direct_out_b34000001_c1_s50_use_e1_exclude_c1_s50 = (pipeline_b1_v4138_g0_read_e1_w1u ? 4'd9 : pipeline_b1_v4152_g0_read_e1_w4u);
wire [3:0] direct_out_b34000001_c1_s51_use_e1_exclude_c1_s51;
wire direct_out_b34000001_c1_s79_use_e1_exclude_c1_s79 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s51_use_e1_exclude_c1_s51}) == $unsigned(32'd2));
wire direct_out_b34000001_c1_s78_use_e1_exclude_c1_s78 = (!(|{{28{1'b0}}, direct_out_b34000001_c1_s51_use_e1_exclude_c1_s51}));
wire direct_out_b34000001_c1_s80_use_e1_exclude_c1_s80 = (direct_out_b34000001_c1_s79_use_e1_exclude_c1_s79 | direct_out_b34000001_c1_s78_use_e1_exclude_c1_s78);
wire direct_out_b34000001_c1_s117_use_e1_exclude_c1_s117;
wire direct_out_b34000001_c1_s131_use_e1_exclude_c1_s131 = (direct_out_b34000001_c1_s80_use_e1_exclude_c1_s80 & direct_out_b34000001_c1_s117_use_e1_exclude_c1_s117);
wire direct_out_b34000001_c2_s4_use_e2_exclude_c2_s4;
wire entry_admission_first = entry_admission_first_q;
wire entry_r0_candidate;
wire entry_r0_admit;
wire entry_phase_next_use_e0 = (($unsigned(entry_phase_q) == $unsigned(1'd1)) ? 1'd0 : (entry_phase_q + 1'd1));
wire entry_r0_candidate_next;
wire entry_r0_live = entry_r0_token_q;
wire entry_r0_c1_active = (entry_r0_live & (($unsigned(entry_phase_q) == $unsigned(1'd1)) & (((entry_step >> 2'd0) & 1'b1) != 1'b0)));
wire entry_r0_c2_active = (entry_r0_live & ((!entry_phase_q) & (((entry_step >> 2'd0) & 1'b1) != 1'b0)));
wire entry_r0_c3_active = (entry_r0_live & (($unsigned(entry_phase_q) == $unsigned(1'd1)) & (((entry_step >> 2'd1) & 1'b1) != 1'b0)));
wire entry_r0_c5_active = (entry_r0_live & (($unsigned(entry_phase_q) == $unsigned(1'd1)) & (((entry_step >> 2'd2) & 1'b1) != 1'b0)));
wire entry_r0_c0_selected = (entry_r0_admit & entry_r0_live);
wire entry_c1_execute = (entry_r0_live & ($unsigned(entry_phase_q) == $unsigned(1'd1)));
wire entry_r0_c1_selected = (entry_r0_c1_active & entry_r0_live);
wire entry_r0_c2_selected = (entry_r0_c2_active & entry_r0_live);
wire entry_r0_c3_selected = (entry_r0_c3_active & entry_r0_live);
wire entry_r0_c5_selected = (entry_r0_c5_active & entry_r0_live);
wire entry_r0_c1_commit = (rst_n & entry_r0_c1_selected);
wire entry_r0_c2_commit = (rst_n & entry_r0_c2_selected);
wire entry_r0_c3_commit = (rst_n & entry_r0_c3_selected);
wire entry_r0_c5_commit = (rst_n & entry_r0_c5_selected);
wire [4:0] entry_commits = {entry_r0_c5_commit, entry_r0_c3_commit, entry_r0_c2_commit, entry_r0_c1_commit, entry_r0_c0_selected};
wire direct_out_b34000001_c0_s22_use_e0_exclude_c0_s22 = (pipeline_b1_v4144_g0_read_e0_w1u & direct_out_b34000001_c0_s15_use_e0_exclude_c0_s15);
wire [3:0] pipeline_b1_v4136_g0_read_e0_w4u = pipeline_b1_v4136_g0_q;
wire direct_out_b34000001_c0_s23_use_e0_exclude_c0_s23 = ($unsigned({{28{1'b0}}, pipeline_b1_v4136_g0_read_e0_w4u}) == $unsigned(32'd9));
wire direct_out_b34000001_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b34000001_c0_s22_use_e0_exclude_c0_s22 & direct_out_b34000001_c0_s23_use_e0_exclude_c0_s23);
wire [3:0] pipeline_b1_v4152_g0_read_e0_w4u = pipeline_b1_v4152_g0_q;
wire direct_out_b34000001_c0_s27_use_e0_exclude_c0_s27 = ($unsigned({{28{1'b0}}, pipeline_b1_v4152_g0_read_e0_w4u}) == $unsigned(32'd9));
wire [1:0] direct_out_b34000001_c0_s33_use_e0_exclude_c0_s33 = (direct_out_b34000001_c0_s8_use_e0_exclude_c0_s8 ? 2'd2 : 2'd0);
wire [3:0] direct_out_b34000001_c0_s34_use_e0_exclude_c0_s34 = (direct_out_b34000001_c0_s24_use_e0_exclude_c0_s24 ? {{2{1'b0}}, direct_out_b34000001_c0_s33_use_e0_exclude_c0_s33} : pipeline_b1_v4136_g0_read_e0_w4u);
wire direct_out_b34000001_c0_s35_use_e0_exclude_c0_s35 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s34_use_e0_exclude_c0_s34}) != $unsigned(32'd9));
wire direct_out_b34000001_c0_s36_use_e0_exclude_c0_s36 = (direct_out_b34000001_c0_s27_use_e0_exclude_c0_s27 & direct_out_b34000001_c0_s35_use_e0_exclude_c0_s35);
wire [31:0] pipeline_b1_v4121_g0_read_e0_w32s = pipeline_b1_v4121_g0_q;
wire [31:0] pipeline_b1_v4132_g0_read_e0_w32s = pipeline_b1_v4132_g0_q;
wire [31:0] direct_out_b34000001_c0_s38_use_e0_exclude_c0_s38 = (direct_out_b34000001_c0_s24_use_e0_exclude_c0_s24 ? pipeline_b1_v4121_g0_read_e0_w32s : pipeline_b1_v4132_g0_read_e0_w32s);
wire [1:0] direct_out_b34000001_c0_s39_use_e0_exclude_c0_s39 = ({{1{1'b0}}, direct_out_b34000001_c0_s22_use_e0_exclude_c0_s22} - {{1{1'b0}}, direct_out_b34000001_c0_s36_use_e0_exclude_c0_s36});
wire [31:0] pipeline_b1_v4148_g0_read_e0_w32s = pipeline_b1_v4148_g0_q;
wire [31:0] direct_out_b34000001_c0_s40_use_e0_exclude_c0_s40 = (direct_out_b34000001_c0_s27_use_e0_exclude_c0_s27 ? direct_out_b34000001_c0_s38_use_e0_exclude_c0_s38 : pipeline_b1_v4148_g0_read_e0_w32s);
wire [31:0] pipeline_b1_v4153_g0_read_e0_w32s = pipeline_b1_v4153_g0_q;
wire [31:0] direct_out_b34000001_c0_s41_use_e0_exclude_c0_s41 = (pipeline_b1_v4153_g0_read_e0_w32s + 32'd1);
wire [1:0] pipeline_b1_v4139_g0_read_e0_w2u = pipeline_b1_v4139_g0_q;
wire [3:0] direct_out_b34000001_c0_s42_use_e0_exclude_c0_s42 = ({{2{1'b0}}, pipeline_b1_v4139_g0_read_e0_w2u} + {{2{(($signed(direct_out_b34000001_c0_s39_use_e0_exclude_c0_s39) < 2'sd0) ? 1'b1 : 1'b0)}}, direct_out_b34000001_c0_s39_use_e0_exclude_c0_s39});
wire [31:0] direct_out_b34000001_c0_s43_use_e0_exclude_c0_s43;
wire [31:0] pipeline_b1_v4126_g0_read_e0_w32s = pipeline_b1_v4126_g0_q;
wire [27:0] direct_out_b34000001_c0_s44_use_e0_exclude_c0_s44 = (pipeline_b1_v4126_g0_read_e0_w32s >> 4);
wire [28:0] direct_out_b34000001_c0_s45_use_e0_exclude_c0_s45 = (direct_out_b34000001_c0_s8_use_e0_exclude_c0_s8 ? {{1{1'b0}}, direct_out_b34000001_c0_s44_use_e0_exclude_c0_s44} : 29'd536870911);
wire pipeline_b1_v4125_g1_read_e0_w1u = pipeline_b1_v4125_g1_q;
wire pipeline_b1_v4143_g0_completion_e0_w1u = (entry_admission_first ? 1'd0 : pipeline_b1_v4125_g1_read_e0_w1u);
wire direct_out_b34000001_c0_s46_use_e0_exclude_c0_s46 = (!pipeline_b1_v4143_g0_completion_e0_w1u);
wire direct_out_b34000001_c0_s47_use_e0_exclude_c0_s47 = ($unsigned(pipeline_b1_v4153_g0_read_e0_w32s) < $unsigned(32'd4096));
wire [12:0] direct_out_b34000001_c0_s48_use_e0_exclude_c0_s48 = (direct_out_b34000001_c0_s47_use_e0_exclude_c0_s47 ? 13'd0 : 13'd4096);
wire direct_out_b34000001_c0_s49_use_e0_exclude_c0_s49 = (pipeline_b1_v4144_g0_read_e0_w1u & direct_out_b34000001_c0_s46_use_e0_exclude_c0_s46);
wire [3:0] direct_out_b34000001_c0_s50_use_e0_exclude_c0_s50 = direct_out_b34000001_c0_s45_use_e0_exclude_c0_s45[3:0];
wire direct_out_b34000001_c0_s51_use_e0_exclude_c0_s51 = (pipeline_b1_v4144_g0_read_e0_w1u & pipeline_b1_v4143_g0_completion_e0_w1u);
wire [31:0] pipeline_b1_v4104_g0_read_e0_w32s = pipeline_b1_v4104_g0_q;
wire [31:0] direct_out_b34000001_c0_s52_use_e0_exclude_c0_s52 = (direct_out_b34000001_c0_s51_use_e0_exclude_c0_s51 ? pipeline_b1_v4140_g0_read_e0_w32s : pipeline_b1_v4104_g0_read_e0_w32s);
wire [3:0] pipeline_b1_v4135_g0_read_e0_w4u = pipeline_b1_v4135_g0_q;
wire [3:0] direct_out_b34000001_c0_s53_use_e0_exclude_c0_s53 = (direct_out_b34000001_c0_s24_use_e0_exclude_c0_s24 ? direct_out_b34000001_c0_s50_use_e0_exclude_c0_s50 : pipeline_b1_v4135_g0_read_e0_w4u);
wire [31:0] pipeline_b1_v4105_g0_read_e0_w32s = pipeline_b1_v4105_g0_q;
wire [31:0] direct_out_b34000001_c0_s54_use_e0_exclude_c0_s54 = (direct_out_b34000001_c0_s49_use_e0_exclude_c0_s49 ? pipeline_b1_v4140_g0_read_e0_w32s : pipeline_b1_v4105_g0_read_e0_w32s);
wire [3:0] pipeline_b1_v4151_g0_read_e0_w4u = pipeline_b1_v4151_g0_q;
wire [3:0] direct_out_b34000001_c0_s55_use_e0_exclude_c0_s55 = (direct_out_b34000001_c0_s27_use_e0_exclude_c0_s27 ? direct_out_b34000001_c0_s53_use_e0_exclude_c0_s53 : pipeline_b1_v4151_g0_read_e0_w4u);
wire direct_out_b34000001_c0_s56_use_e0_exclude_c0_s56 = ($unsigned(direct_out_b34000001_c0_s41_use_e0_exclude_c0_s41) < $unsigned(32'd4096));
wire [31:0] direct_out_b34000001_c0_s57_use_e0_exclude_c0_s57 = (direct_out_b34000001_c0_s43_use_e0_exclude_c0_s43 - direct_out_b34000001_c0_s52_use_e0_exclude_c0_s52);
wire [31:0] direct_out_b34000001_c0_s58_use_e0_exclude_c0_s58 = (direct_out_b34000001_c0_s43_use_e0_exclude_c0_s43 - direct_out_b34000001_c0_s54_use_e0_exclude_c0_s54);
wire [12:0] direct_out_b34000001_c0_s59_use_e0_exclude_c0_s59 = (direct_out_b34000001_c0_s56_use_e0_exclude_c0_s56 ? 13'd1 : 13'd4097);
wire [31:0] direct_out_b34000001_c0_s60_use_e0_exclude_c0_s60 = ({{19{(($signed(direct_out_b34000001_c0_s48_use_e0_exclude_c0_s48) < 13'sd0) ? 1'b1 : 1'b0)}}, direct_out_b34000001_c0_s48_use_e0_exclude_c0_s48} + pipeline_b1_v4153_g0_read_e0_w32s);
wire direct_out_b34000001_c0_s61_use_e0_exclude_c0_s61 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s55_use_e0_exclude_c0_s55}) == $unsigned(32'd15));
wire [3:0] direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62 = (direct_out_b34000001_c0_s61_use_e0_exclude_c0_s61 ? 4'd6 : direct_out_b34000001_c0_s55_use_e0_exclude_c0_s55);
wire [31:0] direct_out_b34000001_c0_s63_use_e0_exclude_c0_s63 = ({{19{(($signed(direct_out_b34000001_c0_s59_use_e0_exclude_c0_s59) < 13'sd0) ? 1'b1 : 1'b0)}}, direct_out_b34000001_c0_s59_use_e0_exclude_c0_s59} + pipeline_b1_v4153_g0_read_e0_w32s);
wire direct_out_b34000001_c0_s64_use_e0_exclude_c0_s64 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd1));
wire direct_out_b34000001_c0_s65_use_e0_exclude_c0_s65 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd2));
wire [4:0] direct_out_b34000001_c0_s66_use_e0_exclude_c0_s66 = (direct_out_b34000001_c0_s64_use_e0_exclude_c0_s64 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b34000001_c0_s67_use_e0_exclude_c0_s67 = (direct_out_b34000001_c0_s65_use_e0_exclude_c0_s65 ? 6'd44 : {{1{1'b0}}, direct_out_b34000001_c0_s66_use_e0_exclude_c0_s66});
wire direct_out_b34000001_c0_s68_use_e0_exclude_c0_s68 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd3));
wire direct_out_b34000001_c0_s69_use_e0_exclude_c0_s69 = ($unsigned(direct_out_b34000001_c0_s57_use_e0_exclude_c0_s57) < $unsigned(32'd2));
wire [6:0] direct_out_b34000001_c0_s70_use_e0_exclude_c0_s70 = (direct_out_b34000001_c0_s68_use_e0_exclude_c0_s68 ? 7'd66 : {{1{1'b0}}, direct_out_b34000001_c0_s67_use_e0_exclude_c0_s67});
wire direct_out_b34000001_c0_s71_use_e0_exclude_c0_s71 = ($unsigned(direct_out_b34000001_c0_s58_use_e0_exclude_c0_s58) < $unsigned(32'd2));
wire direct_out_b34000001_c0_s73_use_e0_exclude_c0_s73 = (direct_out_b34000001_c0_s69_use_e0_exclude_c0_s69 & pipeline_b1_v4108_g0_read_e0_w1u);
wire direct_out_b34000001_c0_s75_use_e0_exclude_c0_s75 = (direct_out_b34000001_c0_s71_use_e0_exclude_c0_s71 & pipeline_b1_v4109_g0_read_e0_w1u);
wire pipeline_b1_v4157_g0_read_e0_w1u = pipeline_b1_v4157_g0_q;
wire direct_out_b34000001_c0_s76_use_e0_exclude_c0_s76 = (pipeline_b1_v4157_g0_read_e0_w1u ? direct_out_b34000001_c0_s73_use_e0_exclude_c0_s73 : direct_out_b34000001_c0_s75_use_e0_exclude_c0_s75);
wire direct_out_b34000001_c0_s77_use_e0_exclude_c0_s77 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd4));
wire [16:0] direct_out_b34000001_c0_s78_use_e0_exclude_c0_s78 = ({{1{1'b0}}, pipeline_b1_v4122_g0_read_e0_w16s} + 17'd4096);
wire [16:0] pipeline_b1_v4107_g0_read_e0_w17u = pipeline_b1_v4107_g0_q;
wire [16:0] direct_out_b34000001_c0_s79_use_e0_exclude_c0_s79 = (direct_out_b34000001_c0_s51_use_e0_exclude_c0_s51 ? direct_out_b34000001_c0_s78_use_e0_exclude_c0_s78 : pipeline_b1_v4107_g0_read_e0_w17u);
wire [1:0] direct_out_b34000001_c0_s80_use_e0_exclude_c0_s80 = ({{1{1'b0}}, direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21} + {{1{1'b0}}, direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21});
wire [16:0] pipeline_b1_v4106_g0_read_e0_w17u = pipeline_b1_v4106_g0_q;
wire [16:0] direct_out_b34000001_c0_s81_use_e0_exclude_c0_s81 = (direct_out_b34000001_c0_s49_use_e0_exclude_c0_s49 ? direct_out_b34000001_c0_s78_use_e0_exclude_c0_s78 : pipeline_b1_v4106_g0_read_e0_w17u);
wire direct_out_b34000001_c0_s82_use_e0_exclude_c0_s82 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd5));
wire pipeline_b1_v4123_g0_read_e0_w1u = pipeline_b1_v4123_g0_q;
wire direct_out_b34000001_c0_s83_use_e0_exclude_c0_s83 = (pipeline_b1_v4123_g0_read_e0_w1u | direct_out_b34000001_c0_s76_use_e0_exclude_c0_s76);
wire direct_out_b34000001_c0_s84_use_e0_exclude_c0_s84 = (!pipeline_b1_v4157_g0_read_e0_w1u);
wire direct_out_b34000001_c0_s85_use_e0_exclude_c0_s85 = (direct_out_b34000001_c0_s83_use_e0_exclude_c0_s83 ? pipeline_b1_v4157_g0_read_e0_w1u : direct_out_b34000001_c0_s84_use_e0_exclude_c0_s84);
wire [16:0] direct_out_b34000001_c0_s86_use_e0_exclude_c0_s86 = (direct_out_b34000001_c0_s85_use_e0_exclude_c0_s85 ? direct_out_b34000001_c0_s79_use_e0_exclude_c0_s79 : direct_out_b34000001_c0_s81_use_e0_exclude_c0_s81);
wire direct_out_b34000001_c0_s87_use_e0_exclude_c0_s87 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd6));
wire direct_out_b34000001_c0_s88_use_e0_exclude_c0_s88 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd7));
wire direct_out_b34000001_c0_s89_use_e0_exclude_c0_s89 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd8));
wire direct_out_b34000001_c0_s90_use_e0_exclude_c0_s90 = (!pipeline_b1_v4123_g0_read_e0_w1u);
wire direct_out_b34000001_c0_s91_use_e0_exclude_c0_s91 = (pipeline_b1_v4108_g0_read_e0_w1u & direct_out_b34000001_c0_s90_use_e0_exclude_c0_s90);
wire direct_out_b34000001_c0_s92_use_e0_exclude_c0_s92 = (pipeline_b1_v4109_g0_read_e0_w1u & direct_out_b34000001_c0_s90_use_e0_exclude_c0_s90);
wire direct_out_b34000001_c0_s93_use_e0_exclude_c0_s93 = ($signed(32'd1) < $signed(direct_out_b34000001_c0_s57_use_e0_exclude_c0_s57));
wire direct_out_b34000001_c0_s94_use_e0_exclude_c0_s94 = (direct_out_b34000001_c0_s93_use_e0_exclude_c0_s93 & direct_out_b34000001_c0_s91_use_e0_exclude_c0_s91);
wire direct_out_b34000001_c0_s95_use_e0_exclude_c0_s95 = ($signed(32'd1) < $signed(direct_out_b34000001_c0_s58_use_e0_exclude_c0_s58));
wire [31:0] direct_out_b34000001_c0_s96_use_e0_exclude_c0_s96;
wire direct_out_b34000001_c0_s97_use_e0_exclude_c0_s97 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd9));
wire [31:0] direct_out_b34000001_c0_s98_use_e0_exclude_c0_s98;
wire [31:0] direct_out_b34000001_c0_s99_use_e0_exclude_c0_s99 = (direct_out_b34000001_c0_s98_use_e0_exclude_c0_s98 & direct_out_b34000001_c0_s96_use_e0_exclude_c0_s96);
wire direct_out_b34000001_c0_s100_use_e0_exclude_c0_s100 = (direct_out_b34000001_c0_s95_use_e0_exclude_c0_s95 & direct_out_b34000001_c0_s92_use_e0_exclude_c0_s92);
wire direct_out_b34000001_c0_s101_use_e0_exclude_c0_s101 = direct_out_b34000001_c0_s99_use_e0_exclude_c0_s99[0];
wire direct_out_b34000001_c0_s102_use_e0_exclude_c0_s102 = (pipeline_b1_v4125_g0_read_e0_w1u ? direct_out_b34000001_c0_s94_use_e0_exclude_c0_s94 : direct_out_b34000001_c0_s100_use_e0_exclude_c0_s100);
wire direct_out_b34000001_c0_s103_use_e0_exclude_c0_s103 = (!(|direct_out_b34000001_c0_s60_use_e0_exclude_c0_s60));
wire [31:0] direct_out_b34000001_c0_s104_use_e0_exclude_c0_s104 = ({{31{1'b0}}, direct_out_b34000001_c0_s46_use_e0_exclude_c0_s46} ^ {{31{1'b0}}, direct_out_b34000001_c0_s85_use_e0_exclude_c0_s85});
wire [31:0] pipeline_b1_v4154_g0_read_e0_w32s = pipeline_b1_v4154_g0_q;
wire [31:0] direct_out_b34000001_c0_s105_use_e0_exclude_c0_s105 = (pipeline_b1_v4154_g0_read_e0_w32s + {{30{1'b0}}, direct_out_b34000001_c0_s80_use_e0_exclude_c0_s80});
wire direct_out_b34000001_c0_s106_use_e0_exclude_c0_s106 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd10));
wire [31:0] direct_out_b34000001_c0_s107_use_e0_exclude_c0_s107 = (pipeline_b1_v4125_g0_read_e0_w1u ? direct_out_b34000001_c0_s57_use_e0_exclude_c0_s57 : direct_out_b34000001_c0_s58_use_e0_exclude_c0_s58);
wire [15:0] pipeline_b1_v4116_g0_read_e0_w16s = pipeline_b1_v4116_g0_q;
wire [15:0] pipeline_b1_v4118_g0_read_e0_w16s = pipeline_b1_v4118_g0_q;
wire [15:0] direct_out_b34000001_c0_s108_use_e0_exclude_c0_s108 = (direct_out_b34000001_c0_s85_use_e0_exclude_c0_s85 ? pipeline_b1_v4116_g0_read_e0_w16s : pipeline_b1_v4118_g0_read_e0_w16s);
wire [15:0] pipeline_b1_v4115_g0_read_e0_w16s = pipeline_b1_v4115_g0_q;
wire [15:0] pipeline_b1_v4113_g0_read_e0_w16s = pipeline_b1_v4113_g0_q;
wire [15:0] direct_out_b34000001_c0_s109_use_e0_exclude_c0_s109 = (direct_out_b34000001_c0_s85_use_e0_exclude_c0_s85 ? pipeline_b1_v4115_g0_read_e0_w16s : pipeline_b1_v4113_g0_read_e0_w16s);
wire pipeline_b1_v4155_g0_read_e0_w1u = pipeline_b1_v4155_g0_q;
wire direct_out_b34000001_c0_s110_use_e0_exclude_c0_s110 = (!pipeline_b1_v4155_g0_read_e0_w1u);
wire direct_out_b34000001_c0_s111_use_e0_exclude_c0_s111 = (direct_out_b34000001_c0_s110_use_e0_exclude_c0_s110 & direct_out_b34000001_c0_s101_use_e0_exclude_c0_s101);
wire direct_out_b34000001_c0_s112_use_e0_exclude_c0_s112 = (direct_out_b34000001_c0_s111_use_e0_exclude_c0_s111 & direct_out_b34000001_c0_s102_use_e0_exclude_c0_s102);
wire direct_out_b34000001_c0_s113_use_e0_exclude_c0_s113 = (direct_out_b34000001_c0_s75_use_e0_exclude_c0_s75 | direct_out_b34000001_c0_s73_use_e0_exclude_c0_s73);
wire [12:0] direct_out_b34000001_c0_s114_use_e0_exclude_c0_s114 = (pipeline_b1_v4143_g0_completion_e0_w1u ? 13'd4096 : 13'd0);
wire direct_out_b34000001_c0_s115_use_e0_exclude_c0_s115 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd11));
wire direct_out_b34000001_c0_s116_use_e0_exclude_c0_s116 = ($unsigned(direct_out_b34000001_c0_s60_use_e0_exclude_c0_s60) == $unsigned(32'd1));
wire direct_out_b34000001_c0_s117_use_e0_exclude_c0_s117 = (!direct_out_b34000001_c0_s101_use_e0_exclude_c0_s101);
wire direct_out_b34000001_c0_s118_use_e0_exclude_c0_s118 = ($signed(32'd4294967295) < $signed(direct_out_b34000001_c0_s107_use_e0_exclude_c0_s107));
wire direct_out_b34000001_c0_s119_use_e0_exclude_c0_s119 = (direct_out_b34000001_c0_s25_use_e0_exclude_c0_s25 ? direct_out_b34000001_c0_s112_use_e0_exclude_c0_s112 : direct_out_b34000001_c0_s118_use_e0_exclude_c0_s118);
wire direct_out_b34000001_c0_s120_use_e0_exclude_c0_s120 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd12));
wire pipeline_b1_v4156_g0_read_e0_w1u = pipeline_b1_v4156_g0_q;
wire direct_out_b34000001_c0_s121_use_e0_exclude_c0_s121 = (pipeline_b1_v4144_g0_read_e0_w1u ? direct_out_b34000001_c0_s15_use_e0_exclude_c0_s15 : pipeline_b1_v4156_g0_read_e0_w1u);
wire [31:0] pipeline_b1_v4134_g0_read_e0_w32s = pipeline_b1_v4134_g0_q;
wire [31:0] direct_out_b34000001_c0_s122_use_e0_exclude_c0_s122 = (direct_out_b34000001_c0_s24_use_e0_exclude_c0_s24 ? pipeline_b1_v4141_g0_read_e0_w32s : pipeline_b1_v4134_g0_read_e0_w32s);
wire direct_out_b34000001_c0_s123_use_e0_exclude_c0_s123 = (direct_out_b34000001_c0_s119_use_e0_exclude_c0_s119 | direct_out_b34000001_c0_s117_use_e0_exclude_c0_s117);
wire direct_out_b34000001_c0_s124_use_e0_exclude_c0_s124 = (pipeline_b1_v4123_g0_read_e0_w1u | direct_out_b34000001_c0_s113_use_e0_exclude_c0_s113);
wire direct_out_b34000001_c0_s125_use_e0_exclude_c0_s125 = (pipeline_b1_v4123_g0_read_e0_w1u & direct_out_b34000001_c0_s117_use_e0_exclude_c0_s117);
wire direct_out_b34000001_c0_s126_use_e0_exclude_c0_s126 = (direct_out_b34000001_c0_s111_use_e0_exclude_c0_s111 & direct_out_b34000001_c0_s124_use_e0_exclude_c0_s124);
wire direct_out_b34000001_c0_s127_use_e0_exclude_c0_s127 = (!direct_out_b34000001_c0_s121_use_e0_exclude_c0_s121);
wire direct_out_b34000001_c0_s128_use_e0_exclude_c0_s128 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd13));
wire [31:0] pipeline_b1_v4150_g0_read_e0_w32s = pipeline_b1_v4150_g0_q;
wire [31:0] direct_out_b34000001_c0_s129_use_e0_exclude_c0_s129 = (direct_out_b34000001_c0_s27_use_e0_exclude_c0_s27 ? direct_out_b34000001_c0_s122_use_e0_exclude_c0_s122 : pipeline_b1_v4150_g0_read_e0_w32s);
wire direct_out_b34000001_c0_s130_use_e0_exclude_c0_s130 = (direct_out_b34000001_c0_s123_use_e0_exclude_c0_s123 & direct_out_b34000001_c0_s127_use_e0_exclude_c0_s127);
wire direct_out_b34000001_c0_s131_use_e0_exclude_c0_s131 = (!direct_out_b34000001_c0_s125_use_e0_exclude_c0_s125);
wire direct_out_b34000001_c0_s132_use_e0_exclude_c0_s132 = (direct_out_b34000001_c0_s111_use_e0_exclude_c0_s111 & direct_out_b34000001_c0_s100_use_e0_exclude_c0_s100);
wire direct_out_b34000001_c0_s133_use_e0_exclude_c0_s133 = (pipeline_b1_v4109_g0_read_e0_w1u & direct_out_b34000001_c0_s117_use_e0_exclude_c0_s117);
wire direct_out_b34000001_c0_s134_use_e0_exclude_c0_s134 = (direct_out_b34000001_c0_s126_use_e0_exclude_c0_s126 & direct_out_b34000001_c0_s131_use_e0_exclude_c0_s131);
wire [15:0] pipeline_b1_v4096_g0_read_e0_w16s = pipeline_b1_v4096_g0_q;
wire [15:0] direct_out_b34000001_c0_s135_use_e0_exclude_c0_s135 = (direct_out_b34000001_c0_s125_use_e0_exclude_c0_s125 ? 16'd0 : pipeline_b1_v4096_g0_read_e0_w16s);
wire [15:0] pipeline_b1_v4097_g0_read_e0_w16s = pipeline_b1_v4097_g0_q;
wire [15:0] direct_out_b34000001_c0_s136_use_e0_exclude_c0_s136 = (direct_out_b34000001_c0_s125_use_e0_exclude_c0_s125 ? 16'd0 : pipeline_b1_v4097_g0_read_e0_w16s);
wire [31:0] direct_out_b34000001_c0_s137_use_e0_exclude_c0_s137 = ({{4{(($signed(direct_out_b34000001_c0_s129_use_e0_exclude_c0_s129[27:0]) < 28'sd0) ? 1'b1 : 1'b0)}}, direct_out_b34000001_c0_s129_use_e0_exclude_c0_s129[27:0]} << 4);
wire direct_out_b34000001_c0_s138_use_e0_exclude_c0_s138 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd14));
wire direct_out_b34000001_c0_s139_use_e0_exclude_c0_s139 = (!direct_out_b34000001_c0_s18_use_e0_exclude_c0_s18);
wire direct_out_b34000001_c0_s140_use_e0_exclude_c0_s140 = (direct_out_b34000001_c0_s18_use_e0_exclude_c0_s18 & direct_out_b34000001_c0_s130_use_e0_exclude_c0_s130);
wire direct_out_b34000001_c0_s141_use_e0_exclude_c0_s141 = (direct_out_b34000001_c0_s133_use_e0_exclude_c0_s133 | direct_out_b34000001_c0_s132_use_e0_exclude_c0_s132);
wire direct_out_b34000001_c0_s142_use_e0_exclude_c0_s142 = (direct_out_b34000001_c0_s134_use_e0_exclude_c0_s134 ? 1'd1 : direct_out_b34000001_c0_s125_use_e0_exclude_c0_s125);
wire direct_out_b34000001_c0_s143_use_e0_exclude_c0_s143 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c0_s62_use_e0_exclude_c0_s62}) == $unsigned(32'd15));
wire direct_out_b34000001_c0_s144_use_e0_exclude_c0_s144 = (pipeline_b1_v4125_g0_read_e0_w1u | direct_out_b34000001_c0_s139_use_e0_exclude_c0_s139);
wire direct_out_b34000001_c0_s145_use_e0_exclude_c0_s145 = (direct_out_b34000001_c0_s121_use_e0_exclude_c0_s121 | direct_out_b34000001_c0_s140_use_e0_exclude_c0_s140);
wire direct_out_b34000001_c0_s146_use_e0_exclude_c0_s146 = (direct_out_b34000001_c0_s144_use_e0_exclude_c0_s144 & direct_out_b34000001_c0_s141_use_e0_exclude_c0_s141);
wire direct_out_b34000001_c0_s147_use_e0_exclude_c0_s147 = (!direct_out_b34000001_c0_s142_use_e0_exclude_c0_s142);
wire direct_out_b34000001_c0_s148_use_e0_exclude_c0_s148 = (direct_out_b34000001_c0_s111_use_e0_exclude_c0_s111 & direct_out_b34000001_c0_s94_use_e0_exclude_c0_s94);
wire direct_out_b34000001_c0_s149_use_e0_exclude_c0_s149 = (!direct_out_b34000001_c0_s85_use_e0_exclude_c0_s85);
wire direct_out_b34000001_c0_s150_use_e0_exclude_c0_s150 = (pipeline_b1_v4108_g0_read_e0_w1u & direct_out_b34000001_c0_s117_use_e0_exclude_c0_s117);
wire [31:0] direct_out_b34000001_c0_s151_use_e0_exclude_c0_s151 = ({{31{1'b0}}, direct_out_b34000001_c0_s46_use_e0_exclude_c0_s46} ^ {{31{1'b0}}, pipeline_b1_v4157_g0_read_e0_w1u});
wire direct_out_b34000001_c0_s152_use_e0_exclude_c0_s152 = (!direct_out_b34000001_c0_s145_use_e0_exclude_c0_s145);
wire direct_out_b34000001_c0_s153_use_e0_exclude_c0_s153 = (pipeline_b1_v4125_g0_read_e0_w1u & direct_out_b34000001_c0_s18_use_e0_exclude_c0_s18);
wire direct_out_b34000001_c0_s154_use_e0_exclude_c0_s154 = (direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21 & direct_out_b34000001_c0_s152_use_e0_exclude_c0_s152);
wire direct_out_b34000001_c0_s155_use_e0_exclude_c0_s155 = (direct_out_b34000001_c0_s150_use_e0_exclude_c0_s150 | direct_out_b34000001_c0_s148_use_e0_exclude_c0_s148);
wire direct_out_b34000001_c0_s156_use_e0_exclude_c0_s156 = (direct_out_b34000001_c0_s145_use_e0_exclude_c0_s145 | direct_out_b34000001_c0_s25_use_e0_exclude_c0_s25);
wire direct_out_b34000001_c0_s157_use_e0_exclude_c0_s157 = ($unsigned(direct_out_b34000001_c0_s63_use_e0_exclude_c0_s63) < $unsigned(32'd4095));
wire direct_out_b34000001_c0_s158_use_e0_exclude_c0_s158 = (!direct_out_b34000001_c0_s153_use_e0_exclude_c0_s153);
wire direct_out_b34000001_c0_s159_use_e0_exclude_c0_s159 = (direct_out_b34000001_c0_s155_use_e0_exclude_c0_s155 & direct_out_b34000001_c0_s158_use_e0_exclude_c0_s158);
wire direct_out_b34000001_c0_s160_use_e0_exclude_c0_s160 = (direct_out_b34000001_c0_s101_use_e0_exclude_c0_s101 & pipeline_b1_v4157_g0_read_e0_w1u);
wire direct_out_b34000001_c0_s161_use_e0_exclude_c0_s161 = (direct_out_b34000001_c0_s160_use_e0_exclude_c0_s160 ? direct_out_b34000001_c0_s146_use_e0_exclude_c0_s146 : direct_out_b34000001_c0_s159_use_e0_exclude_c0_s159);
wire direct_out_b34000001_c0_s162_use_e0_exclude_c0_s162 = (direct_out_b34000001_c0_s160_use_e0_exclude_c0_s160 ? direct_out_b34000001_c0_s159_use_e0_exclude_c0_s159 : direct_out_b34000001_c0_s146_use_e0_exclude_c0_s146);
wire direct_out_b34000001_c0_s163_use_e0_exclude_c0_s163 = (pipeline_b1_v4157_g0_read_e0_w1u ? direct_out_b34000001_c0_s94_use_e0_exclude_c0_s94 : direct_out_b34000001_c0_s100_use_e0_exclude_c0_s100);
wire direct_out_b34000001_c0_s164_use_e0_exclude_c0_s164 = (pipeline_b1_v4157_g0_read_e0_w1u ? direct_out_b34000001_c0_s100_use_e0_exclude_c0_s100 : direct_out_b34000001_c0_s94_use_e0_exclude_c0_s94);
wire [1:0] direct_out_b34000001_c0_s165_use_e0_exclude_c0_s165 = ({{1{1'b0}}, direct_out_b34000001_c0_s146_use_e0_exclude_c0_s146} + {{1{1'b0}}, direct_out_b34000001_c0_s140_use_e0_exclude_c0_s140});
wire direct_out_b34000001_c0_s166_use_e0_exclude_c0_s166 = (!(|pipeline_b1_v4154_g0_read_e0_w32s));
wire direct_out_b34000001_c0_s167_use_e0_exclude_c0_s167 = (direct_out_b34000001_c0_s166_use_e0_exclude_c0_s166 & direct_out_b34000001_c0_s154_use_e0_exclude_c0_s154);
wire direct_out_b34000001_c0_s168_use_e0_exclude_c0_s168 = (!direct_out_b34000001_c0_s156_use_e0_exclude_c0_s156);
wire direct_out_b34000001_c0_s169_use_e0_exclude_c0_s169 = (!direct_out_b34000001_c0_s160_use_e0_exclude_c0_s160);
wire direct_out_b34000001_c0_s170_use_e0_exclude_c0_s170 = (direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21 & direct_out_b34000001_c0_s168_use_e0_exclude_c0_s168);
wire direct_out_b34000001_c0_s171_use_e0_exclude_c0_s171 = (direct_out_b34000001_c0_s161_use_e0_exclude_c0_s161 ? direct_out_b34000001_c0_s169_use_e0_exclude_c0_s169 : pipeline_b1_v4125_g0_read_e0_w1u);
wire direct_out_b34000001_c0_s172_use_e0_exclude_c0_s172 = (direct_out_b34000001_c0_s162_use_e0_exclude_c0_s162 ? direct_out_b34000001_c0_s160_use_e0_exclude_c0_s160 : direct_out_b34000001_c0_s171_use_e0_exclude_c0_s171);
wire [3:0] direct_out_b34000001_c0_s173_use_e0_exclude_c0_s173 = direct_out_b34000001_c0_s44_use_e0_exclude_c0_s44[3:0];
wire direct_out_b34000001_c0_s174_use_e0_exclude_c0_s174 = (direct_out_b34000001_c0_s111_use_e0_exclude_c0_s111 & direct_out_b34000001_c0_s163_use_e0_exclude_c0_s163);
wire [31:0] pipeline_b1_v4120_g0_read_e0_w32s = pipeline_b1_v4120_g0_q;
wire [31:0] pipeline_b1_v4133_g0_read_e0_w32s = pipeline_b1_v4133_g0_q;
wire [31:0] direct_out_b34000001_c0_s175_use_e0_exclude_c0_s175 = (direct_out_b34000001_c0_s24_use_e0_exclude_c0_s24 ? pipeline_b1_v4120_g0_read_e0_w32s : pipeline_b1_v4133_g0_read_e0_w32s);
wire [31:0] pipeline_b1_v4099_g0_read_e0_w32s = pipeline_b1_v4099_g0_q;
wire [31:0] direct_out_b34000001_c0_s176_use_e0_exclude_c0_s176 = (direct_out_b34000001_c0_s51_use_e0_exclude_c0_s51 ? pipeline_b1_v4120_g0_read_e0_w32s : pipeline_b1_v4099_g0_read_e0_w32s);
wire [31:0] pipeline_b1_v4101_g0_read_e0_w32s = pipeline_b1_v4101_g0_q;
wire [31:0] direct_out_b34000001_c0_s177_use_e0_exclude_c0_s177 = (direct_out_b34000001_c0_s51_use_e0_exclude_c0_s51 ? pipeline_b1_v4141_g0_read_e0_w32s : pipeline_b1_v4101_g0_read_e0_w32s);
wire [31:0] pipeline_b1_v4110_g0_read_e0_w32s = pipeline_b1_v4110_g0_q;
wire [31:0] direct_out_b34000001_c0_s178_use_e0_exclude_c0_s178 = (direct_out_b34000001_c0_s51_use_e0_exclude_c0_s51 ? pipeline_b1_v4121_g0_read_e0_w32s : pipeline_b1_v4110_g0_read_e0_w32s);
wire [31:0] pipeline_b1_v4098_g0_read_e0_w32s = pipeline_b1_v4098_g0_q;
wire [31:0] direct_out_b34000001_c0_s179_use_e0_exclude_c0_s179 = (direct_out_b34000001_c0_s49_use_e0_exclude_c0_s49 ? pipeline_b1_v4120_g0_read_e0_w32s : pipeline_b1_v4098_g0_read_e0_w32s);
wire [31:0] pipeline_b1_v4100_g0_read_e0_w32s = pipeline_b1_v4100_g0_q;
wire [31:0] direct_out_b34000001_c0_s180_use_e0_exclude_c0_s180 = (direct_out_b34000001_c0_s49_use_e0_exclude_c0_s49 ? pipeline_b1_v4141_g0_read_e0_w32s : pipeline_b1_v4100_g0_read_e0_w32s);
wire [31:0] pipeline_b1_v4111_g0_read_e0_w32s = pipeline_b1_v4111_g0_q;
wire [31:0] direct_out_b34000001_c0_s181_use_e0_exclude_c0_s181 = (direct_out_b34000001_c0_s49_use_e0_exclude_c0_s49 ? pipeline_b1_v4121_g0_read_e0_w32s : pipeline_b1_v4111_g0_read_e0_w32s);
wire [31:0] direct_out_b34000001_c0_s182_use_e0_exclude_c0_s182 = (direct_out_b34000001_c0_s172_use_e0_exclude_c0_s172 ? direct_out_b34000001_c0_s177_use_e0_exclude_c0_s177 : direct_out_b34000001_c0_s180_use_e0_exclude_c0_s180);
wire [31:0] direct_out_b34000001_c0_s183_use_e0_exclude_c0_s183 = (direct_out_b34000001_c0_s172_use_e0_exclude_c0_s172 ? direct_out_b34000001_c0_s176_use_e0_exclude_c0_s176 : direct_out_b34000001_c0_s179_use_e0_exclude_c0_s179);
wire [31:0] direct_out_b34000001_c0_s184_use_e0_exclude_c0_s184 = (direct_out_b34000001_c0_s172_use_e0_exclude_c0_s172 ? direct_out_b34000001_c0_s178_use_e0_exclude_c0_s178 : direct_out_b34000001_c0_s181_use_e0_exclude_c0_s181);
wire [3:0] pipeline_b1_v4103_g0_read_e0_w4u = pipeline_b1_v4103_g0_q;
wire [3:0] direct_out_b34000001_c0_s185_use_e0_exclude_c0_s185 = (direct_out_b34000001_c0_s51_use_e0_exclude_c0_s51 ? direct_out_b34000001_c0_s173_use_e0_exclude_c0_s173 : pipeline_b1_v4103_g0_read_e0_w4u);
wire direct_out_b34000001_c0_s186_use_e0_exclude_c0_s186 = (!direct_out_b34000001_c0_s164_use_e0_exclude_c0_s164);
wire direct_out_b34000001_c0_s187_use_e0_exclude_c0_s187 = (!direct_out_b34000001_c0_s111_use_e0_exclude_c0_s111);
wire [3:0] pipeline_b1_v4102_g0_read_e0_w4u = pipeline_b1_v4102_g0_q;
wire [3:0] direct_out_b34000001_c0_s188_use_e0_exclude_c0_s188 = (direct_out_b34000001_c0_s49_use_e0_exclude_c0_s49 ? direct_out_b34000001_c0_s173_use_e0_exclude_c0_s173 : pipeline_b1_v4102_g0_read_e0_w4u);
wire [3:0] direct_out_b34000001_c0_s189_use_e0_exclude_c0_s189 = (direct_out_b34000001_c0_s172_use_e0_exclude_c0_s172 ? direct_out_b34000001_c0_s185_use_e0_exclude_c0_s185 : direct_out_b34000001_c0_s188_use_e0_exclude_c0_s188);
wire direct_out_b34000001_c0_s190_use_e0_exclude_c0_s190 = (direct_out_b34000001_c0_s146_use_e0_exclude_c0_s146 | direct_out_b34000001_c0_s159_use_e0_exclude_c0_s159);
wire direct_out_b34000001_c0_s191_use_e0_exclude_c0_s191 = (direct_out_b34000001_c0_s174_use_e0_exclude_c0_s174 & direct_out_b34000001_c0_s186_use_e0_exclude_c0_s186);
wire direct_out_b34000001_c0_s192_use_e0_exclude_c0_s192 = (direct_out_b34000001_c0_s18_use_e0_exclude_c0_s18 | direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32);
wire [31:0] pipeline_b1_v4149_g0_read_e0_w32s = pipeline_b1_v4149_g0_q;
wire [31:0] direct_out_b34000001_c0_s193_use_e0_exclude_c0_s193 = (direct_out_b34000001_c0_s27_use_e0_exclude_c0_s27 ? direct_out_b34000001_c0_s175_use_e0_exclude_c0_s175 : pipeline_b1_v4149_g0_read_e0_w32s);
wire [31:0] direct_out_b34000001_c0_s194_use_e0_exclude_c0_s194 = (direct_out_b34000001_c0_s137_use_e0_exclude_c0_s137 + {{28{1'b0}}, direct_out_b34000001_c0_s55_use_e0_exclude_c0_s55});
wire direct_out_b34000001_c0_s195_use_e0_exclude_c0_s195 = (!pipeline_b1_v4125_g0_read_e0_w1u);
wire [31:0] direct_out_b34000001_c0_s196_use_e0_exclude_c0_s196 = (direct_out_b34000001_c0_s126_use_e0_exclude_c0_s126 ? direct_out_b34000001_c0_s41_use_e0_exclude_c0_s41 : pipeline_b1_v4153_g0_read_e0_w32s);
wire direct_out_b34000001_c0_s197_use_e0_exclude_c0_s197 = (direct_out_b34000001_c0_s160_use_e0_exclude_c0_s160 ^ direct_out_b34000001_c0_s161_use_e0_exclude_c0_s161);
wire direct_out_b34000001_c0_s198_use_e0_exclude_c0_s198 = (direct_out_b34000001_c0_s191_use_e0_exclude_c0_s191 ? direct_out_b34000001_c0_s84_use_e0_exclude_c0_s84 : pipeline_b1_v4157_g0_read_e0_w1u);
wire direct_out_b34000001_c0_s199_use_e0_exclude_c0_s199 = (pipeline_b1_v4123_g0_read_e0_w1u & direct_out_b34000001_c0_s187_use_e0_exclude_c0_s187);
wire direct_out_b34000001_c0_s200_use_e0_exclude_c0_s200 = (direct_out_b34000001_c0_s190_use_e0_exclude_c0_s190 | direct_out_b34000001_c0_s140_use_e0_exclude_c0_s140);
wire direct_out_b34000001_c0_s201_use_e0_exclude_c0_s201 = (direct_out_b34000001_c0_s140_use_e0_exclude_c0_s140 ? pipeline_b1_v4125_g0_read_e0_w1u : direct_out_b34000001_c0_s197_use_e0_exclude_c0_s197);
wire direct_out_b34000001_c0_s202_use_e0_exclude_c0_s202 = ($unsigned(pipeline_b1_v4154_g0_read_e0_w32s) == $unsigned(32'd1));
wire [3:0] direct_out_b34000001_c0_s203_use_e0_exclude_c0_s203 = (direct_out_b34000001_c0_s201_use_e0_exclude_c0_s201 ? direct_out_b34000001_c0_s185_use_e0_exclude_c0_s185 : direct_out_b34000001_c0_s188_use_e0_exclude_c0_s188);
wire direct_out_b34000001_c0_s204_use_e0_exclude_c0_s204 = (pipeline_b1_v4155_g0_read_e0_w1u & direct_out_b34000001_c0_s192_use_e0_exclude_c0_s192);
wire [31:0] direct_out_b34000001_c0_s205_use_e0_exclude_c0_s205 = (direct_out_b34000001_c0_s200_use_e0_exclude_c0_s200 ? direct_out_b34000001_c0_s182_use_e0_exclude_c0_s182 : pipeline_b1_v4134_g0_read_e0_w32s);
wire [3:0] direct_out_b34000001_c0_s206_use_e0_exclude_c0_s206 = (direct_out_b34000001_c0_s200_use_e0_exclude_c0_s200 ? direct_out_b34000001_c0_s189_use_e0_exclude_c0_s189 : pipeline_b1_v4135_g0_read_e0_w4u);
wire [31:0] direct_out_b34000001_c0_s207_use_e0_exclude_c0_s207 = (direct_out_b34000001_c0_s200_use_e0_exclude_c0_s200 ? direct_out_b34000001_c0_s183_use_e0_exclude_c0_s183 : pipeline_b1_v4133_g0_read_e0_w32s);
wire [31:0] direct_out_b34000001_c0_s208_use_e0_exclude_c0_s208 = (direct_out_b34000001_c0_s200_use_e0_exclude_c0_s200 ? direct_out_b34000001_c0_s184_use_e0_exclude_c0_s184 : pipeline_b1_v4132_g0_read_e0_w32s);
wire direct_out_b34000001_c0_s209_use_e0_exclude_c0_s209 = (direct_out_b34000001_c0_s204_use_e0_exclude_c0_s204 | direct_out_b34000001_c0_s117_use_e0_exclude_c0_s117);
wire [31:0] direct_out_b34000001_c0_s210_use_e0_exclude_c0_s210 = (direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32 ? 32'd0 : direct_out_b34000001_c0_s105_use_e0_exclude_c0_s105);
wire direct_out_b34000001_c0_s211_use_e0_exclude_c0_s211 = (pipeline_b1_v4155_g0_read_e0_w1u | direct_out_b34000001_c0_s117_use_e0_exclude_c0_s117);
wire [3:0] direct_out_b34000001_c0_s212_use_e0_exclude_c0_s212 = (direct_out_b34000001_c0_s200_use_e0_exclude_c0_s200 ? 4'd2 : 4'd9);
wire [12:0] direct_out_b34000001_c0_s213_use_e0_exclude_c0_s213 = (pipeline_b1_v4157_g0_read_e0_w1u ? 13'd4096 : 13'd0);
wire [3:0] pipeline_b1_v4137_g1_read_e1_w4u = pipeline_b1_v4137_g1_q;
wire [3:0] direct_out_b34000001_c1_s0_use_e1_exclude_c1_s0;
wire direct_out_b34000001_c1_s1_use_e1_exclude_c1_s1;
wire [3:0] pipeline_b1_v4146_g0_read_e1_w4u = pipeline_b1_v4146_g0_q;
wire [3:0] direct_out_b34000001_c1_s2_use_e1_exclude_c1_s2 = (direct_out_b34000001_c1_s1_use_e1_exclude_c1_s1 ? pipeline_b1_v4146_g0_read_e1_w4u : direct_out_b34000001_c1_s0_use_e1_exclude_c1_s0);
wire direct_out_b34000001_c1_s3_use_e1_exclude_c1_s3 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s2_use_e1_exclude_c1_s2}) == $unsigned(32'd15));
wire [3:0] direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4 = (direct_out_b34000001_c1_s3_use_e1_exclude_c1_s3 ? 4'd6 : direct_out_b34000001_c1_s2_use_e1_exclude_c1_s2);
wire [31:0] pipeline_b1_v4160_g0_read_e1_w32s = pipeline_b1_v4160_g0_q;
wire [31:0] direct_out_b34000001_c1_s5_use_e1_exclude_c1_s5;
wire direct_out_b34000001_c1_s6_use_e1_exclude_c1_s6 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd1));
wire direct_out_b34000001_c1_s7_use_e1_exclude_c1_s7 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd2));
wire [4:0] direct_out_b34000001_c1_s8_use_e1_exclude_c1_s8 = (direct_out_b34000001_c1_s6_use_e1_exclude_c1_s6 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b34000001_c1_s9_use_e1_exclude_c1_s9 = (direct_out_b34000001_c1_s7_use_e1_exclude_c1_s7 ? 6'd44 : {{1{1'b0}}, direct_out_b34000001_c1_s8_use_e1_exclude_c1_s8});
wire direct_out_b34000001_c1_s10_use_e1_exclude_c1_s10;
wire direct_out_b34000001_c1_s11_use_e1_exclude_c1_s11 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd3));
wire [6:0] direct_out_b34000001_c1_s13_use_e1_exclude_c1_s13 = (direct_out_b34000001_c1_s11_use_e1_exclude_c1_s11 ? 7'd66 : {{1{1'b0}}, direct_out_b34000001_c1_s9_use_e1_exclude_c1_s9});
wire [31:0] pipeline_b1_v4147_g0_read_e1_w32s = pipeline_b1_v4147_g0_q;
wire [31:0] direct_out_b34000001_c1_s14_use_e1_exclude_c1_s14 = (direct_out_b34000001_c1_s10_use_e1_exclude_c1_s10 ? 32'd0 : pipeline_b1_v4147_g0_read_e1_w32s);
wire direct_out_b34000001_c1_s15_use_e1_exclude_c1_s15 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd4));
wire [6:0] direct_out_b34000001_c1_s17_use_e1_exclude_c1_s17 = (direct_out_b34000001_c1_s15_use_e1_exclude_c1_s15 ? 7'd88 : direct_out_b34000001_c1_s13_use_e1_exclude_c1_s13);
wire direct_out_b34000001_c1_s19_use_e1_exclude_c1_s19 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd5));
wire [6:0] direct_out_b34000001_c1_s20_use_e1_exclude_c1_s20 = (direct_out_b34000001_c1_s19_use_e1_exclude_c1_s19 ? 7'd110 : direct_out_b34000001_c1_s17_use_e1_exclude_c1_s17);
wire [31:0] direct_out_b34000001_c1_s21_use_e1_exclude_c1_s21;
wire direct_out_b34000001_c1_s23_use_e1_exclude_c1_s23 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd6));
wire [7:0] direct_out_b34000001_c1_s24_use_e1_exclude_c1_s24 = (direct_out_b34000001_c1_s23_use_e1_exclude_c1_s23 ? 8'd132 : {{1{1'b0}}, direct_out_b34000001_c1_s20_use_e1_exclude_c1_s20});
wire [31:0] direct_out_b34000001_c1_s26_use_e1_exclude_c1_s26;
wire direct_out_b34000001_c1_s27_use_e1_exclude_c1_s27 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd7));
wire [7:0] direct_out_b34000001_c1_s28_use_e1_exclude_c1_s28 = (direct_out_b34000001_c1_s27_use_e1_exclude_c1_s27 ? 8'd154 : direct_out_b34000001_c1_s24_use_e1_exclude_c1_s24);
wire [15:0] pipeline_b1_v4117_g0_read_e1_w16s = pipeline_b1_v4117_g0_q;
wire [15:0] pipeline_b1_v4119_g0_read_e1_w16s = pipeline_b1_v4119_g0_q;
wire [15:0] pipeline_b1_v4114_g0_read_e1_w16s = pipeline_b1_v4114_g0_q;
wire [15:0] pipeline_b1_v4112_g0_read_e1_w16s = pipeline_b1_v4112_g0_q;
wire direct_out_b34000001_c1_s32_use_e1_exclude_c1_s32 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd8));
wire [7:0] direct_out_b34000001_c1_s33_use_e1_exclude_c1_s33 = (direct_out_b34000001_c1_s32_use_e1_exclude_c1_s32 ? 8'd176 : direct_out_b34000001_c1_s28_use_e1_exclude_c1_s28);
wire [15:0] pipeline_b1_v4158_g0_read_e1_w16s = pipeline_b1_v4158_g0_q;
wire [15:0] pipeline_b1_v4159_g0_read_e1_w16s = pipeline_b1_v4159_g0_q;
wire direct_out_b34000001_c1_s37_use_e1_exclude_c1_s37 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd9));
wire [7:0] direct_out_b34000001_c1_s38_use_e1_exclude_c1_s38 = (direct_out_b34000001_c1_s37_use_e1_exclude_c1_s37 ? 8'd198 : direct_out_b34000001_c1_s33_use_e1_exclude_c1_s33);
wire direct_out_b34000001_c1_s39_use_e1_exclude_c1_s39 = ($unsigned(direct_out_b34000001_c1_s5_use_e1_exclude_c1_s5) < $unsigned(32'd2));
wire direct_out_b34000001_c1_s40_use_e1_exclude_c1_s40;
wire direct_out_b34000001_c1_s41_use_e1_exclude_c1_s41;
wire [15:0] direct_out_b34000001_c1_s42_use_e1_exclude_c1_s42;
wire [15:0] direct_out_b34000001_c1_s43_use_e1_exclude_c1_s43;
wire direct_out_b34000001_c1_s45_use_e1_exclude_c1_s45 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd10));
wire [7:0] direct_out_b34000001_c1_s46_use_e1_exclude_c1_s46 = (direct_out_b34000001_c1_s45_use_e1_exclude_c1_s45 ? 8'd220 : direct_out_b34000001_c1_s38_use_e1_exclude_c1_s38);
wire [15:0] pipeline_b1_v4129_g0_read_e1_w16s = pipeline_b1_v4129_g0_q;
wire [15:0] pipeline_b1_v4127_g0_read_e1_w16s = pipeline_b1_v4127_g0_q;
wire [15:0] direct_out_b34000001_c1_s47_use_e1_exclude_c1_s47 = (direct_out_b34000001_c1_s40_use_e1_exclude_c1_s40 ? pipeline_b1_v4129_g0_read_e1_w16s : pipeline_b1_v4127_g0_read_e1_w16s);
wire [15:0] pipeline_b1_v4130_g0_read_e1_w16s = pipeline_b1_v4130_g0_q;
wire [15:0] pipeline_b1_v4128_g0_read_e1_w16s = pipeline_b1_v4128_g0_q;
wire [15:0] direct_out_b34000001_c1_s48_use_e1_exclude_c1_s48 = (direct_out_b34000001_c1_s40_use_e1_exclude_c1_s40 ? pipeline_b1_v4130_g0_read_e1_w16s : pipeline_b1_v4128_g0_read_e1_w16s);
wire direct_out_b34000001_c1_s52_use_e1_exclude_c1_s52 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd11));
wire pipeline_b1_v4131_g1_read_e1_w1u = pipeline_b1_v4131_g1_q;
wire direct_out_b34000001_c1_s53_use_e1_exclude_c1_s53 = (direct_out_b34000001_c1_s41_use_e1_exclude_c1_s41 & pipeline_b1_v4131_g1_read_e1_w1u);
wire [15:0] direct_out_b34000001_c1_s54_use_e1_exclude_c1_s54 = (direct_out_b34000001_c1_s53_use_e1_exclude_c1_s53 ? direct_out_b34000001_c1_s48_use_e1_exclude_c1_s48 : direct_out_b34000001_c1_s43_use_e1_exclude_c1_s43);
wire [15:0] direct_out_b34000001_c1_s55_use_e1_exclude_c1_s55 = (direct_out_b34000001_c1_s53_use_e1_exclude_c1_s53 ? direct_out_b34000001_c1_s47_use_e1_exclude_c1_s47 : direct_out_b34000001_c1_s42_use_e1_exclude_c1_s42);
wire [7:0] direct_out_b34000001_c1_s56_use_e1_exclude_c1_s56 = (direct_out_b34000001_c1_s52_use_e1_exclude_c1_s52 ? 8'd242 : direct_out_b34000001_c1_s46_use_e1_exclude_c1_s46);
wire direct_out_b34000001_c1_s58_use_e1_exclude_c1_s58 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd12));
wire [8:0] direct_out_b34000001_c1_s61_use_e1_exclude_c1_s61 = (direct_out_b34000001_c1_s58_use_e1_exclude_c1_s58 ? 9'd264 : {{1{1'b0}}, direct_out_b34000001_c1_s56_use_e1_exclude_c1_s56});
wire direct_out_b34000001_c1_s63_use_e1_exclude_c1_s63 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd13));
wire [8:0] direct_out_b34000001_c1_s64_use_e1_exclude_c1_s64 = (direct_out_b34000001_c1_s63_use_e1_exclude_c1_s63 ? 9'd286 : direct_out_b34000001_c1_s61_use_e1_exclude_c1_s61);
wire [8:0] direct_out_b34000001_c1_s65_use_e1_exclude_c1_s65;
wire direct_out_b34000001_c1_s67_use_e1_exclude_c1_s67 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd14));
wire [31:0] direct_out_b34000001_c1_s68_use_e1_exclude_c1_s68;
wire [8:0] direct_out_b34000001_c1_s69_use_e1_exclude_c1_s69 = (direct_out_b34000001_c1_s67_use_e1_exclude_c1_s67 ? 9'd308 : direct_out_b34000001_c1_s64_use_e1_exclude_c1_s64);
wire [15:0] direct_out_b34000001_c1_s70_use_e1_exclude_c1_s70;
wire [15:0] direct_out_b34000001_c1_s71_use_e1_exclude_c1_s71;
wire direct_out_b34000001_c1_s74_use_e1_exclude_c1_s74 = ($unsigned({{28{1'b0}}, direct_out_b34000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(32'd15));
wire [8:0] direct_out_b34000001_c1_s75_use_e1_exclude_c1_s75 = (direct_out_b34000001_c1_s74_use_e1_exclude_c1_s74 ? 9'd330 : direct_out_b34000001_c1_s69_use_e1_exclude_c1_s69);
wire direct_out_b34000001_c1_s76_use_e1_exclude_c1_s76 = ($unsigned(direct_out_b34000001_c1_s21_use_e1_exclude_c1_s21) < $unsigned(32'd2));
wire direct_out_b34000001_c1_s77_use_e1_exclude_c1_s77;
wire [11:0] direct_out_b34000001_c1_s83_use_e1_exclude_c1_s83;
wire direct_out_b34000001_c1_s84_use_e1_exclude_c1_s84;
wire direct_out_b34000001_c1_s85_use_e1_exclude_c1_s85;
wire direct_out_b34000001_c1_s86_use_e1_exclude_c1_s86 = direct_out_b34000001_c1_s83_use_e1_exclude_c1_s83[0];
wire direct_out_b34000001_c1_s87_use_e1_exclude_c1_s87 = (direct_out_b34000001_c1_s77_use_e1_exclude_c1_s77 & pipeline_b1_v4131_g1_read_e1_w1u);
wire direct_out_b34000001_c1_s88_use_e1_exclude_c1_s88 = (!direct_out_b34000001_c1_s80_use_e1_exclude_c1_s80);
wire direct_out_b34000001_c1_s89_use_e1_exclude_c1_s89 = (!(|direct_out_b34000001_c1_s26_use_e1_exclude_c1_s26));
wire direct_out_b34000001_c1_s91_use_e1_exclude_c1_s91 = (direct_out_b34000001_c1_s89_use_e1_exclude_c1_s89 & direct_out_b34000001_c1_s88_use_e1_exclude_c1_s88);
wire direct_out_b34000001_c1_s92_use_e1_exclude_c1_s92 = (|direct_out_b34000001_c1_s26_use_e1_exclude_c1_s26);
wire direct_out_b34000001_c1_s93_use_e1_exclude_c1_s93 = (!direct_out_b34000001_c1_s86_use_e1_exclude_c1_s86);
wire direct_out_b34000001_c1_s94_use_e1_exclude_c1_s94 = (!direct_out_b34000001_c1_s87_use_e1_exclude_c1_s87);
wire direct_out_b34000001_c1_s95_use_e1_exclude_c1_s95 = (direct_out_b34000001_c1_s88_use_e1_exclude_c1_s88 & direct_out_b34000001_c1_s92_use_e1_exclude_c1_s92);
wire direct_out_b34000001_c1_s96_use_e1_exclude_c1_s96 = (direct_out_b34000001_c1_s94_use_e1_exclude_c1_s94 & direct_out_b34000001_c1_s93_use_e1_exclude_c1_s93);
wire direct_out_b34000001_c1_s98_use_e1_exclude_c1_s98 = (!direct_out_b34000001_c1_s84_use_e1_exclude_c1_s84);
wire direct_out_b34000001_c1_s99_use_e1_exclude_c1_s99 = (!direct_out_b34000001_c1_s85_use_e1_exclude_c1_s85);
wire direct_out_b34000001_c1_s102_use_e1_exclude_c1_s102;
wire direct_out_b34000001_c1_s106_use_e1_exclude_c1_s106 = (direct_out_b34000001_c1_s86_use_e1_exclude_c1_s86 & direct_out_b34000001_c1_s94_use_e1_exclude_c1_s94);
wire direct_out_b34000001_c1_s107_use_e1_exclude_c1_s107;
wire [31:0] direct_out_b34000001_c1_s110_use_e1_exclude_c1_s110 = ({{31{1'b0}}, direct_out_b34000001_c1_s91_use_e1_exclude_c1_s91} ^ 32'd1);
wire direct_out_b34000001_c1_s111_use_e1_exclude_c1_s111;
wire direct_out_b34000001_c1_s112_use_e1_exclude_c1_s112;
wire direct_out_b34000001_c1_s113_use_e1_exclude_c1_s113;
wire direct_out_b34000001_c1_s114_use_e1_exclude_c1_s114;
wire direct_out_b34000001_c1_s115_use_e1_exclude_c1_s115;
wire direct_out_b34000001_c1_s118_use_e1_exclude_c1_s118 = (direct_out_b34000001_c1_s106_use_e1_exclude_c1_s106 | direct_out_b34000001_c1_s96_use_e1_exclude_c1_s96);
wire direct_out_b34000001_c1_s119_use_e1_exclude_c1_s119;
wire [8:0] direct_out_b34000001_c1_s121_use_e1_exclude_c1_s121 = (direct_out_b34000001_c1_s65_use_e1_exclude_c1_s65 + 9'd2);
wire [31:0] direct_out_b34000001_c1_s122_use_e1_exclude_c1_s122;
wire [15:0] direct_out_b34000001_c1_s123_use_e1_exclude_c1_s123 = (direct_out_b34000001_c1_s107_use_e1_exclude_c1_s107 ? pipeline_b1_v4130_g0_read_e1_w16s : pipeline_b1_v4128_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s124_use_e1_exclude_c1_s124 = (direct_out_b34000001_c1_s107_use_e1_exclude_c1_s107 ? pipeline_b1_v4129_g0_read_e1_w16s : pipeline_b1_v4127_g0_read_e1_w16s);
wire direct_out_b34000001_c1_s125_use_e1_exclude_c1_s125 = (direct_out_b34000001_c1_s95_use_e1_exclude_c1_s95 | direct_out_b34000001_c1_s91_use_e1_exclude_c1_s91);
wire direct_out_b34000001_c1_s127_use_e1_exclude_c1_s127 = (!direct_out_b34000001_c1_s102_use_e1_exclude_c1_s102);
wire pipeline_b1_v4125_g0_read_e1_w1u = pipeline_b1_v4125_g0_q;
wire direct_out_b34000001_c1_s128_use_e1_exclude_c1_s128;
wire [31:0] direct_out_b34000001_c1_s129_use_e1_exclude_c1_s129;
wire [31:0] direct_out_b34000001_c1_s130_use_e1_exclude_c1_s130;
wire direct_out_b34000001_c1_s133_use_e1_exclude_c1_s133 = (direct_out_b34000001_c1_s114_use_e1_exclude_c1_s114 | direct_out_b34000001_c1_s111_use_e1_exclude_c1_s111);
wire direct_out_b34000001_c1_s134_use_e1_exclude_c1_s134 = (direct_out_b34000001_c1_s115_use_e1_exclude_c1_s115 | direct_out_b34000001_c1_s112_use_e1_exclude_c1_s112);
wire pipeline_b1_v4160_g0_read_e1_w1s = pipeline_b1_v4160_g0_q;
wire [31:0] direct_out_b34000001_c1_s140_use_e1_exclude_c1_s140 = {{28{1'b0}}, direct_out_b34000001_c1_s51_use_e1_exclude_c1_s51};
wire [15:0] direct_out_b34000001_c1_s143_use_e1_exclude_c1_s143 = (pipeline_b1_v4160_g0_read_e1_w1s ? pipeline_b1_v4129_g0_read_e1_w16s : pipeline_b1_v4127_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s144_use_e1_exclude_c1_s144 = (pipeline_b1_v4160_g0_read_e1_w1s ? pipeline_b1_v4130_g0_read_e1_w16s : pipeline_b1_v4128_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s145_use_e1_exclude_c1_s145 = (pipeline_b1_v4160_g0_read_e1_w1s ? pipeline_b1_v4127_g0_read_e1_w16s : pipeline_b1_v4129_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s146_use_e1_exclude_c1_s146 = (pipeline_b1_v4160_g0_read_e1_w1s ? pipeline_b1_v4128_g0_read_e1_w16s : pipeline_b1_v4130_g0_read_e1_w16s);
wire [31:0] direct_out_b34000001_c1_s147_use_e1_exclude_c1_s147 = (direct_out_b34000001_c1_s68_use_e1_exclude_c1_s68 + 32'd1);
wire [29:0] direct_out_b34000001_c1_s148_use_e1_exclude_c1_s148 = (direct_out_b34000001_c1_s147_use_e1_exclude_c1_s147[29:0] & 30'd1073741822);
wire [31:0] direct_out_b34000001_c1_s149_use_e1_exclude_c1_s149 = (direct_out_b34000001_c1_s147_use_e1_exclude_c1_s147 | 32'd1);
wire [29:0] direct_out_b34000001_c1_s150_use_e1_exclude_c1_s150 = direct_out_b34000001_c1_s149_use_e1_exclude_c1_s149[29:0];
wire [29:0] direct_out_b34000001_c1_s151_use_e1_exclude_c1_s151 = (direct_out_b34000001_c1_s68_use_e1_exclude_c1_s68[29:0] & 30'd1073741822);
wire [31:0] direct_out_b34000001_c1_s152_use_e1_exclude_c1_s152 = (direct_out_b34000001_c1_s68_use_e1_exclude_c1_s68 | 32'd1);
wire [29:0] direct_out_b34000001_c1_s153_use_e1_exclude_c1_s153 = direct_out_b34000001_c1_s152_use_e1_exclude_c1_s152[29:0];
wire direct_out_b34000001_c1_s154_use_e1_exclude_c1_s154 = (pipeline_b1_v4125_g0_read_e1_w1u ^ direct_out_b34000001_c1_s113_use_e1_exclude_c1_s113);
wire [12:0] direct_out_b34000001_c1_s157_use_e1_exclude_c1_s157;
wire [12:0] direct_out_b34000001_c1_s158_use_e1_exclude_c1_s158 = (direct_out_b34000001_c1_s157_use_e1_exclude_c1_s157 & 13'd8190);
wire [15:0] direct_out_b34000001_c1_s159_use_e2_exclude_c1_s159;
wire [15:0] direct_out_b34000001_c1_s160_use_e2_exclude_c1_s160;
wire [31:0] store_b1_c1_s161_payload_use_e1 = {{{16{(($signed(direct_out_b34000001_c1_s146_use_e1_exclude_c1_s146) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b34000001_c1_s146_use_e1_exclude_c1_s146}};
wire [31:0] store_b1_c1_s162_payload_use_e1 = {{{16{(($signed(direct_out_b34000001_c1_s144_use_e1_exclude_c1_s144) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b34000001_c1_s144_use_e1_exclude_c1_s144}};
wire [12:0] direct_out_b34000001_c1_s163_use_e1_exclude_c1_s163 = (direct_out_b34000001_c1_s158_use_e1_exclude_c1_s158 | 13'd1);
wire [15:0] direct_out_b34000001_c1_s164_use_e2_exclude_c1_s164;
wire [15:0] direct_out_b34000001_c1_s165_use_e2_exclude_c1_s165;
wire [31:0] store_b1_c1_s166_payload_use_e1 = {{{16{(($signed(direct_out_b34000001_c1_s145_use_e1_exclude_c1_s145) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b34000001_c1_s145_use_e1_exclude_c1_s145}};
wire [31:0] store_b1_c1_s167_payload_use_e1 = {{{16{(($signed(direct_out_b34000001_c1_s143_use_e1_exclude_c1_s143) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b34000001_c1_s143_use_e1_exclude_c1_s143}};
wire [15:0] pipeline_b1_v4248_g0_read_e1_w16s = pipeline_b1_v4248_g0_q;
wire [15:0] pipeline_b1_v4115_g0_read_e1_w16s = pipeline_b1_v4115_g0_q;
wire [15:0] pipeline_b1_v4247_g0_read_e1_w16s = pipeline_b1_v4247_g0_q;
wire [15:0] pipeline_b1_v4116_g0_read_e1_w16s = pipeline_b1_v4116_g0_q;
wire [15:0] pipeline_b1_v4118_g0_read_e1_w16s = pipeline_b1_v4118_g0_q;
wire [15:0] pipeline_b1_v4113_g0_read_e1_w16s = pipeline_b1_v4113_g0_q;
wire [15:0] direct_out_b34000001_c1_s172_use_e1_exclude_c1_s172;
wire [15:0] direct_out_b34000001_c1_s173_use_e1_exclude_c1_s173;
wire [15:0] direct_out_b34000001_c1_s174_use_e1_exclude_c1_s174;
wire [15:0] direct_out_b34000001_c1_s175_use_e1_exclude_c1_s175;
wire [15:0] pipeline_b1_v4174_g0_read_e1_w16s = pipeline_b1_v4174_g0_q;
wire [15:0] direct_out_b34000001_c1_s176_use_e1_exclude_c1_s176 = (direct_out_b34000001_c1_s119_use_e1_exclude_c1_s119 ? pipeline_b1_v4174_g0_read_e1_w16s : pipeline_b1_v4119_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s177_use_e1_exclude_c1_s177 = (pipeline_b1_v4125_g0_read_e1_w1u ? pipeline_b1_v4118_g0_read_e1_w16s : direct_out_b34000001_c1_s174_use_e1_exclude_c1_s174);
wire [15:0] direct_out_b34000001_c1_s178_use_e1_exclude_c1_s178 = (pipeline_b1_v4125_g0_read_e1_w1u ? pipeline_b1_v4113_g0_read_e1_w16s : direct_out_b34000001_c1_s175_use_e1_exclude_c1_s175);
wire [15:0] pipeline_b1_v4246_g0_read_e1_w16s = pipeline_b1_v4246_g0_q;
wire [15:0] direct_out_b34000001_c1_s179_use_e1_exclude_c1_s179 = (direct_out_b34000001_c1_s119_use_e1_exclude_c1_s119 ? pipeline_b1_v4246_g0_read_e1_w16s : pipeline_b1_v4112_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s180_use_e1_exclude_c1_s180 = (direct_out_b34000001_c1_s128_use_e1_exclude_c1_s128 ? pipeline_b1_v4246_g0_read_e1_w16s : pipeline_b1_v4114_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s181_use_e1_exclude_c1_s181 = (pipeline_b1_v4125_g0_read_e1_w1u ? direct_out_b34000001_c1_s172_use_e1_exclude_c1_s172 : pipeline_b1_v4115_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s182_use_e1_exclude_c1_s182 = (pipeline_b1_v4125_g0_read_e1_w1u ? direct_out_b34000001_c1_s173_use_e1_exclude_c1_s173 : pipeline_b1_v4116_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s183_use_e1_exclude_c1_s183 = (direct_out_b34000001_c1_s128_use_e1_exclude_c1_s128 ? pipeline_b1_v4174_g0_read_e1_w16s : pipeline_b1_v4117_g0_read_e1_w16s);
wire [8:0] direct_out_b34000001_c2_s5_use_e2_exclude_c2_s5;
wire [31:0] direct_out_b34000001_c2_s6_use_e2_exclude_c2_s6 = {{23{1'b0}}, direct_out_b34000001_c2_s5_use_e2_exclude_c2_s5};
wire [31:0] direct_out_b34000001_c2_s7_use_e2_exclude_c2_s7 = ({{16{1'b0}}, direct_out_b34000001_c1_s159_use_e2_exclude_c1_s159} << 16);
wire [15:0] direct_out_b34000001_c2_s8_use_e2_exclude_c2_s8 = $unsigned($signed(direct_out_b34000001_c2_s7_use_e2_exclude_c2_s7) >>> 16);
wire [31:0] direct_out_b34000001_c2_s9_use_e2_exclude_c2_s9 = ({{16{1'b0}}, direct_out_b34000001_c1_s160_use_e2_exclude_c1_s160} << 16);
wire [15:0] direct_out_b34000001_c2_s10_use_e2_exclude_c2_s10 = $unsigned($signed(direct_out_b34000001_c2_s9_use_e2_exclude_c2_s9) >>> 16);
wire [31:0] direct_out_b34000001_c2_s13_use_e2_exclude_c2_s13 = ({{16{1'b0}}, direct_out_b34000001_c1_s164_use_e2_exclude_c1_s164} << 16);
wire [15:0] direct_out_b34000001_c2_s14_use_e2_exclude_c2_s14 = $unsigned($signed(direct_out_b34000001_c2_s13_use_e2_exclude_c2_s13) >>> 16);
wire [31:0] direct_out_b34000001_c2_s15_use_e2_exclude_c2_s15 = ({{16{1'b0}}, direct_out_b34000001_c1_s165_use_e2_exclude_c1_s165} << 16);
wire [15:0] direct_out_b34000001_c2_s16_use_e2_exclude_c2_s16 = $unsigned($signed(direct_out_b34000001_c2_s15_use_e2_exclude_c2_s15) >>> 16);
wire [2:0] entry_valid_next_use_e1 = ((!entry_phase_q) ? (((entry_step & (3'd7 ^ ({{2{1'b0}}, entry_r0_c5_commit} << 2))) << 1) | {{2{1'b0}}, entry_r0_admit}) : (entry_step & (3'd7 ^ ({{2{1'b0}}, entry_r0_c5_commit} << 2))));
wire [31:0] pipeline_b1_v4239_g0_read_e1_w32s = pipeline_b1_v4239_g0_q;
wire [31:0] pipeline_b1_v4240_g0_read_e1_w32s = pipeline_b1_v4240_g0_q;
wire [31:0] pipeline_b1_v4241_g0_read_e1_w32s = pipeline_b1_v4241_g0_q;
wire [31:0] pipeline_b1_v4179_g0_read_e1_w32s = pipeline_b1_v4179_g0_q;
wire [31:0] pipeline_b1_v4245_g0_read_e1_w32s = pipeline_b1_v4245_g0_q;
wire [31:0] pipeline_b1_v4154_g1_read_e0_w32s = pipeline_b1_v4154_g1_q;
wire entry_r0_live_next = entry_r0_token_q;
wire input_home_p0_capture;
wire input_home_p0_pop;
wire input_home_p0_present = input_home_p0_count;
wire input_home_p0_remaining = (input_home_p0_count - input_home_p0_pop);
wire input_home_p0_next = ((input_home_p0_count - input_home_p0_pop) + input_home_p0_capture);
wire [31:0] input_home_p0_head0 = (input_home_p0_present ? input_home_p0_f0_r0 : stream_pin_endpoint0_ingress0);
wire [31:0] input_home_p0_head1 = (input_home_p0_present ? input_home_p0_f1_r0 : stream_pin_endpoint0_ingress1);
wire [31:0] input_home_p0_head2 = (input_home_p0_present ? input_home_p0_f2_r0 : stream_pin_endpoint0_ingress2);
wire [31:0] input_home_p0_head3 = (input_home_p0_present ? input_home_p0_f3_r0 : stream_pin_endpoint0_ingress3);
wire [31:0] input_home_p0_head4 = (input_home_p0_present ? input_home_p0_f4_r0 : stream_pin_endpoint0_ingress4);
wire [31:0] input_home_p0_head5 = (input_home_p0_present ? input_home_p0_f5_r0 : stream_pin_endpoint0_ingress5);
wire [31:0] input_home_p0_head6 = (input_home_p0_present ? input_home_p0_f6_r0 : stream_pin_endpoint0_ingress6);
wire [31:0] input_home_p0_head7 = (input_home_p0_present ? input_home_p0_f7_r0 : stream_pin_endpoint0_ingress7);
wire [31:0] input_home_p0_head8 = (input_home_p0_present ? input_home_p0_f8_r0 : stream_pin_endpoint0_ingress8);
wire [31:0] input_home_p0_head9 = (input_home_p0_present ? input_home_p0_f9_r0 : stream_pin_endpoint0_ingress9);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_valid = (input_home_p0_present | stream_pin_endpoint0_peer);
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire input_home_p1_capture;
wire input_home_p1_pop;
wire input_home_p1_present = input_home_p1_count;
wire input_home_p1_remaining = (input_home_p1_count - input_home_p1_pop);
wire input_home_p1_next = ((input_home_p1_count - input_home_p1_pop) + input_home_p1_capture);
wire [15:0] input_home_p1_head0 = (input_home_p1_present ? input_home_p1_f0_r0 : stream_pin_endpoint1_ingress0);
wire [15:0] input_home_p1_head1 = (input_home_p1_present ? input_home_p1_f1_r0 : stream_pin_endpoint1_ingress1);
wire [15:0] input_home_p1_head2 = (input_home_p1_present ? input_home_p1_f2_r0 : stream_pin_endpoint1_ingress2);
wire [15:0] input_home_p1_head3 = (input_home_p1_present ? input_home_p1_f3_r0 : stream_pin_endpoint1_ingress3);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_valid = (input_home_p1_present | stream_pin_endpoint1_peer);
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_payload_b1_c1_p2_r0_f2;
wire endpoint2_reserved_next = ((stream_reserved_b1_p2 + entry_r0_admit) - entry_r0_c1_commit);
wire endpoint2_reserved = stream_reserved_b1_p2;
wire stream_capture_b1_c1_p3_offer_credit = (entry_r0_c1_selected & stream_pin_endpoint3_offer_credit);
wire stream_capture_b1_c2_p3_offer_credit = (entry_r0_c2_selected & stream_pin_endpoint3_offer_credit);
wire [31:0] stream_payload_b1_c2_p3_r0_f2;
wire [31:0] stream_enqueue_p3_field0 = ((entry_r0_c2_commit & direct_out_b34000001_c2_s4_use_e2_exclude_c2_s4) ? 32'd0 : direct_out_b34000001_c1_s140_use_e1_exclude_c1_s140);
wire [31:0] stream_enqueue_p3_field1 = ((entry_r0_c2_commit & direct_out_b34000001_c2_s4_use_e2_exclude_c2_s4) ? direct_out_b34000001_c2_s6_use_e2_exclude_c2_s6 : direct_out_b34000001_c1_s122_use_e1_exclude_c1_s122);
wire [31:0] stream_enqueue_p3_field2 = ((entry_r0_c2_commit & direct_out_b34000001_c2_s4_use_e2_exclude_c2_s4) ? stream_payload_b1_c2_p3_r0_f2 : direct_out_b34000001_c1_s130_use_e1_exclude_c1_s130);
wire [31:0] stream_enqueue_p3_field3 = ((entry_r0_c2_commit & direct_out_b34000001_c2_s4_use_e2_exclude_c2_s4) ? 32'd0 : direct_out_b34000001_c1_s129_use_e1_exclude_c1_s129);
wire endpoint3_enqueue = ((entry_r0_c1_commit & direct_out_b34000001_c1_s131_use_e1_exclude_c1_s131) | (entry_r0_c2_commit & direct_out_b34000001_c2_s4_use_e2_exclude_c2_s4));
wire capture_b1_c0_s18_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s22_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s27_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s34_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s40_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s41_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s42_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s50_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s60_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s63_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s70_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s72_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s74_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s77_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s82_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s85_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s86_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s87_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s88_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s89_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s97_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s101_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s103_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s104_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s105_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s106_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s108_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s109_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s114_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s115_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s116_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s117_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s120_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s126_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s128_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s132_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s134_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s135_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s136_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s138_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s142_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s143_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s147_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s148_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s149_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s151_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s152_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s153_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s157_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s159_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s165_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s167_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s170_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s193_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s194_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s195_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s196_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s198_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s199_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s202_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s213_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s214_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s215_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s216_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s217_enable_source_issue = entry_commits[0];
wire capture_b1_c1_s26_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s75_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s95_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s96_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s106_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s110_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s118_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s123_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s124_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s125_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s126_enable_source_issue = entry_commits[1];
wire [15:0] entry_write_1_0_4174_data = (direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21 ? input_home_p1_head0[15:0] : 16'd0);
wire [15:0] entry_write_1_0_4246_data = (direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21 ? input_home_p1_head1[15:0] : 16'd0);
wire [15:0] entry_write_1_0_4247_data = (direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21 ? input_home_p1_head2[15:0] : 16'd0);
wire [15:0] entry_write_1_0_4248_data = (direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21 ? input_home_p1_head3[15:0] : 16'd0);
wire [31:0] entry_write_1_0_4179_data = (direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32 ? input_home_p0_head0[31:0] : 32'd0);
wire [31:0] entry_write_1_0_4239_data = (direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32 ? input_home_p0_head3[31:0] : 32'd0);
wire [31:0] entry_write_1_0_4240_data = (direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32 ? input_home_p0_head4[31:0] : 32'd0);
wire [31:0] entry_write_1_0_4241_data = (direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32 ? input_home_p0_head5[31:0] : 32'd0);
wire [31:0] entry_write_1_0_4244_data = (direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32 ? input_home_p0_head8[31:0] : 32'd0);
wire [31:0] entry_write_1_0_4245_data = (direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32 ? input_home_p0_head9[31:0] : 32'd0);
wire endpoint2_snapshot_capture = ((!rst_n) | (!endpoint2_publication_phase));
wire [31:0] endpoint2_input0_snapshot_observed = (endpoint2_snapshot_capture ? time_count_arg4 : endpoint2_input0_snapshot);
wire endpoint2_input1_snapshot_observed = (endpoint2_snapshot_capture ? time_valid_arg5 : endpoint2_input1_snapshot);
wire endpoint2_input2_snapshot_observed = (endpoint2_snapshot_capture ? radio_armed_arg6 : endpoint2_input2_snapshot);
wire [15:0] c0_int_addsub__w16__s16__s16__VLUT16_fu0_a_drive = (entry_c1_execute ? direct_out_b34000001_c1_s70_use_e1_exclude_c1_s70 : 16'd0);
wire [15:0] c0_int_addsub__w16__s16__s16__VLUT16_fu1_a_drive = (entry_c1_execute ? direct_out_b34000001_c1_s71_use_e1_exclude_c1_s71 : 16'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).

// FU c0.int_addsub__w16__s16__s16__VLUT16[0]
wire [15:0] c0_int_addsub__w16__s16__s16__VLUT16_fu0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) c0_int_addsub__w16__s16__s16__VLUT16_fu0_u (
    .clk(clk),
    .reset(!rst_n),
    .ce(entry_c1_execute),
    .sel(2'd3),
    .a(c0_int_addsub__w16__s16__s16__VLUT16_fu0_a_drive),
    .b(16'd0),
    .y(c0_int_addsub__w16__s16__s16__VLUT16_fu0_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[1]
wire [15:0] c0_int_addsub__w16__s16__s16__VLUT16_fu1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) c0_int_addsub__w16__s16__s16__VLUT16_fu1_u (
    .clk(clk),
    .reset(!rst_n),
    .ce(entry_c1_execute),
    .sel(2'd3),
    .a(c0_int_addsub__w16__s16__s16__VLUT16_fu1_a_drive),
    .b(16'd0),
    .y(c0_int_addsub__w16__s16__s16__VLUT16_fu1_y)
);

wire [15:0] rescaled_b34000001_c1_s141 = $unsigned($signed(c0_int_addsub__w16__s16__s16__VLUT16_fu0_y));
wire [15:0] rescaled_b34000001_c1_s142 = $unsigned($signed(c0_int_addsub__w16__s16__s16__VLUT16_fu1_y));
// bank_1 (4096 words × 16 bits)
wire bank_1_p0_en;
wire [11:0] bank_1_p0_addr;
wire signed [15:0] bank_1_p0_wdata = 16'd0;
wire signed [15:0] bank_1_p0_rdata;
wire bank_1_p1_en;
wire bank_1_p1_we;
wire [11:0] bank_1_p1_addr;
wire signed [15:0] bank_1_p1_wdata;
wire signed [15:0] bank_1_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(16), .ADDR_W(12), .DEPTH(4096), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(16), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_1 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_1_p0_en),
    .p0_we(1'd0),
    .p0_addr(bank_1_p0_addr[11:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_1_p0_wdata[15:0]),
    .p0_rdata(bank_1_p0_rdata),
    .p1_en(bank_1_p1_en),
    .p1_we(bank_1_p1_we),
    .p1_addr(bank_1_p1_addr[11:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_1_p1_wdata[15:0]),
    .p1_rdata(bank_1_p1_rdata)
);

// bank_2 (4096 words × 16 bits)
wire bank_2_p0_en;
wire [11:0] bank_2_p0_addr;
wire signed [15:0] bank_2_p0_wdata = 16'd0;
wire signed [15:0] bank_2_p0_rdata;
wire bank_2_p1_en;
wire bank_2_p1_we;
wire [11:0] bank_2_p1_addr;
wire signed [15:0] bank_2_p1_wdata;
wire signed [15:0] bank_2_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(16), .ADDR_W(12), .DEPTH(4096), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(16), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_2 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_2_p0_en),
    .p0_we(1'd0),
    .p0_addr(bank_2_p0_addr[11:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_2_p0_wdata[15:0]),
    .p0_rdata(bank_2_p0_rdata),
    .p1_en(bank_2_p1_en),
    .p1_we(bank_2_p1_we),
    .p1_addr(bank_2_p1_addr[11:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_2_p1_wdata[15:0]),
    .p1_rdata(bank_2_p1_rdata)
);

// bank_13 (4096 words × 16 bits)
wire bank_13_p0_en;
wire [11:0] bank_13_p0_addr;
wire signed [15:0] bank_13_p0_wdata = 16'd0;
wire signed [15:0] bank_13_p0_rdata;
wire bank_13_p1_en;
wire bank_13_p1_we;
wire [11:0] bank_13_p1_addr;
wire signed [15:0] bank_13_p1_wdata;
wire signed [15:0] bank_13_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(16), .ADDR_W(12), .DEPTH(4096), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(16), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_13 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_13_p0_en),
    .p0_we(1'd0),
    .p0_addr(bank_13_p0_addr[11:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_13_p0_wdata[15:0]),
    .p0_rdata(bank_13_p0_rdata),
    .p1_en(bank_13_p1_en),
    .p1_we(bank_13_p1_we),
    .p1_addr(bank_13_p1_addr[11:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_13_p1_wdata[15:0]),
    .p1_rdata(bank_13_p1_rdata)
);

// bank_14 (4096 words × 16 bits)
wire bank_14_p0_en;
wire [11:0] bank_14_p0_addr;
wire signed [15:0] bank_14_p0_wdata = 16'd0;
wire signed [15:0] bank_14_p0_rdata;
wire bank_14_p1_en;
wire bank_14_p1_we;
wire [11:0] bank_14_p1_addr;
wire signed [15:0] bank_14_p1_wdata;
wire signed [15:0] bank_14_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(16), .ADDR_W(12), .DEPTH(4096), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(16), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_14 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_14_p0_en),
    .p0_we(1'd0),
    .p0_addr(bank_14_p0_addr[11:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_14_p0_wdata[15:0]),
    .p0_rdata(bank_14_p0_rdata),
    .p1_en(bank_14_p1_en),
    .p1_we(bank_14_p1_we),
    .p1_addr(bank_14_p1_addr[11:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_14_p1_wdata[15:0]),
    .p1_rdata(bank_14_p1_rdata)
);

// Registered-read memory load pipeline
wire [31:0] mem_ld_k1_p0_w32u = {{16{1'b0}}, bank_1_p0_rdata};
wire [31:0] mem_ld_k13_p0_w32u = {{16{1'b0}}, bank_13_p0_rdata};
wire [31:0] mem_ld_k2_p0_w32u = {{16{1'b0}}, bank_2_p0_rdata};
wire [31:0] mem_ld_k14_p0_w32u = {{16{1'b0}}, bank_14_p0_rdata};

// Producer-qualified local completion-value registers
reg lreg_b34000001_c0_s18_18;
reg lreg_b34000001_c0_s22_22;
reg lreg_b34000001_c0_s27_27;
reg [3:0] lreg_b34000001_c0_s34_34;
reg [31:0] lreg_b34000001_c0_s40_40;
reg [31:0] lreg_b34000001_c0_s41_41;
reg [3:0] lreg_b34000001_c0_s42_42;
reg [3:0] lreg_b34000001_c0_s50_50;
reg [31:0] lreg_b34000001_c0_s60_60;
reg [31:0] lreg_b34000001_c0_s63_63;
reg [6:0] lreg_b34000001_c0_s70_70;
reg lreg_b34000001_c0_s72_72;
reg lreg_b34000001_c0_s74_74;
reg lreg_b34000001_c0_s77_77;
reg lreg_b34000001_c0_s82_82;
reg lreg_b34000001_c0_s85_85;
reg [16:0] lreg_b34000001_c0_s86_86;
reg lreg_b34000001_c0_s87_87;
reg lreg_b34000001_c0_s88_88;
reg lreg_b34000001_c0_s89_89;
reg lreg_b34000001_c0_s97_97;
reg lreg_b34000001_c0_s101_101;
reg lreg_b34000001_c0_s103_103;
// Packed logical bits, high-to-low:
//   [0]
reg lreg_b34000001_c0_s104_104;
reg [31:0] lreg_b34000001_c0_s105_105;
reg lreg_b34000001_c0_s106_106;
reg [15:0] lreg_b34000001_c0_s108_108;
reg [15:0] lreg_b34000001_c0_s109_109;
reg [12:0] lreg_b34000001_c0_s114_114;
reg lreg_b34000001_c0_s115_115;
reg lreg_b34000001_c0_s116_116;
reg lreg_b34000001_c0_s117_117;
reg lreg_b34000001_c0_s120_120;
reg lreg_b34000001_c0_s126_126;
reg lreg_b34000001_c0_s128_128;
reg lreg_b34000001_c0_s132_132;
reg lreg_b34000001_c0_s134_134;
reg [15:0] lreg_b34000001_c0_s135_135;
reg [15:0] lreg_b34000001_c0_s136_136;
reg lreg_b34000001_c0_s138_138;
reg lreg_b34000001_c0_s142_142;
reg lreg_b34000001_c0_s143_143;
reg lreg_b34000001_c0_s147_147;
reg lreg_b34000001_c0_s148_148;
reg lreg_b34000001_c0_s149_149;
// Packed logical bits, high-to-low:
//   [0]
reg lreg_b34000001_c0_s151_151;
reg lreg_b34000001_c0_s152_152;
reg lreg_b34000001_c0_s153_153;
reg lreg_b34000001_c0_s157_157;
reg lreg_b34000001_c0_s159_159;
reg [1:0] lreg_b34000001_c0_s165_165;
reg lreg_b34000001_c0_s167_167;
reg lreg_b34000001_c0_s170_170;
reg [31:0] lreg_b34000001_c0_s193_193;
reg [31:0] lreg_b34000001_c0_s194_194;
reg lreg_b34000001_c0_s195_195;
reg [31:0] lreg_b34000001_c0_s196_196;
reg lreg_b34000001_c0_s198_198;
reg lreg_b34000001_c0_s199_199;
reg lreg_b34000001_c0_s202_202;
reg [12:0] lreg_b34000001_c0_s213_213;
reg [15:0] lreg_b34000001_c0_s214_214;
reg [15:0] lreg_b34000001_c0_s215_215;
reg [15:0] lreg_b34000001_c0_s216_216;
reg [15:0] lreg_b34000001_c0_s217_217;
reg [31:0] lreg_b34000001_c1_s26_26;
reg [8:0] lreg_b34000001_c1_s75_75;
reg lreg_b34000001_c1_s95_95;
reg lreg_b34000001_c1_s96_96;
reg lreg_b34000001_c1_s106_106;
// Packed logical bits, high-to-low:
//   [0]
reg lreg_b34000001_c1_s110_110;
reg lreg_b34000001_c1_s118_118;
reg [15:0] lreg_b34000001_c1_s123_123;
reg [15:0] lreg_b34000001_c1_s124_124;
reg lreg_b34000001_c1_s125_125;
reg lreg_b34000001_c1_s126_126;

assign stream_pin_endpoint0_available = endpoint0_valid;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_handshake;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = endpoint0_valid;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = input_home_p0_head0;
assign stream_pin_endpoint0_field1 = input_home_p0_head1;
assign stream_pin_endpoint0_field2 = input_home_p0_head2;
assign stream_pin_endpoint0_field3 = input_home_p0_head3;
assign stream_pin_endpoint0_field4 = input_home_p0_head4;
assign stream_pin_endpoint0_field5 = input_home_p0_head5;
assign stream_pin_endpoint0_field6 = input_home_p0_head6;
assign stream_pin_endpoint0_field7 = input_home_p0_head7;
assign stream_pin_endpoint0_field8 = input_home_p0_head8;
assign stream_pin_endpoint0_field9 = input_home_p0_head9;
assign stream_pin_endpoint1_available = endpoint1_valid;
assign stream_pin_endpoint1_handshake = endpoint1_handshake;
assign stream_pin_endpoint1_consume = endpoint1_handshake;
assign stream_pin_endpoint1_drained = 1'd1;
assign stream_pin_endpoint1_valid = endpoint1_valid;
assign stream_pin_endpoint1_ready = endpoint1_ready;
assign stream_pin_endpoint1_field0 = input_home_p1_head0;
assign stream_pin_endpoint1_field1 = input_home_p1_head1;
assign stream_pin_endpoint1_field2 = input_home_p1_head2;
assign stream_pin_endpoint1_field3 = input_home_p1_head3;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = endpoint2_reserved;
assign stream_pin_endpoint2_quota = entry_r0_candidate;
assign stream_pin_endpoint2_enqueue = entry_r0_c1_commit;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_reserved_next = endpoint2_reserved_next;
assign stream_pin_endpoint2_quota_next = entry_r0_candidate_next;
assign stream_pin_endpoint2_field0 = rescaled_b34000001_c1_s141;
assign stream_pin_endpoint2_field1 = rescaled_b34000001_c1_s142;
assign stream_pin_endpoint2_field2 = stream_payload_b1_c1_p2_r0_f2;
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
assign stream_pin_endpoint3_field4 = 32'd0;
assign stream_pin_endpoint3_field5 = 32'd0;
assign stream_pin_endpoint3_field6 = 32'd0;
assign stream_pin_endpoint3_field7 = 32'd0;
`ifdef SIDERIX_OBSERVE
string siderix_opportunity_origin_tx;
always_comb if (siderix_stream_tx == "") siderix_opportunity_origin_tx = "";
else siderix_opportunity_origin_tx = {"opportunity:", siderix_stream_tx};
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (stream_pin_endpoint2_handshake)) begin
    if (siderix_opportunity_origin_tx == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_opportunity_origin_tx, $unsigned(stream_pin_endpoint2_valid), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_opportunity_origin_tx, $unsigned(stream_pin_endpoint2_valid), siderix_clock);
end
`endif
assign direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32 = (direct_out_b34000001_c0_s29_use_e0_exclude_c0_s29 & endpoint0_valid);
assign direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b34000001_c0_s18_use_e0_exclude_c0_s18 & endpoint1_valid);
assign direct_out_b34000001_c1_s51_use_e1_exclude_c1_s51 = (lreg_b34000001_c0_s27_27 ? lreg_b34000001_c0_s34_34 : direct_out_b34000001_c1_s50_use_e1_exclude_c1_s50);
assign direct_out_b34000001_c1_s117_use_e1_exclude_c1_s117 = (direct_out_b34000001_c1_s80_use_e1_exclude_c1_s80 ? stream_capture_b1_c1_p3_offer_credit : 1'd0);
wire direct_out_b34000001_c2_s0_use_e2_exclude_c2_s0 = (lreg_b34000001_c1_s95_95 ? stream_capture_b1_c2_p3_offer_credit : 1'd0);
assign direct_out_b34000001_c2_s4_use_e2_exclude_c2_s4 = (lreg_b34000001_c1_s95_95 & direct_out_b34000001_c2_s0_use_e2_exclude_c2_s0);
assign entry_r0_candidate = ((entry_r0_live & entry_r0_pending_q) & (!entry_phase_q));
assign entry_r0_admit = (rst_n & (((entry_r0_live & entry_r0_pending_q) & (!entry_phase_q)) & stream_pin_endpoint2_available));
assign entry_r0_candidate_next = ((entry_r0_live_next & entry_r0_pending_q) & (!entry_phase_next_use_e0));
assign direct_out_b34000001_c0_s43_use_e0_exclude_c0_s43 = (endpoint2_input0_snapshot_observed + 32'd2);
assign direct_out_b34000001_c0_s96_use_e0_exclude_c0_s96 = {{31{1'b0}}, endpoint2_input1_snapshot_observed};
assign direct_out_b34000001_c0_s98_use_e0_exclude_c0_s98 = {{31{1'b0}}, endpoint2_input2_snapshot_observed};
wire [15:0] direct_out_b34000001_c0_s214_use_e0_exclude_c0_s214 = (direct_out_b34000001_c0_s154_use_e0_exclude_c0_s154 ? entry_write_1_0_4246_data : pipeline_b1_v4115_g0_read_e0_w16s);
wire [15:0] direct_out_b34000001_c0_s215_use_e0_exclude_c0_s215 = (direct_out_b34000001_c0_s154_use_e0_exclude_c0_s154 ? entry_write_1_0_4174_data : pipeline_b1_v4116_g0_read_e0_w16s);
wire [15:0] direct_out_b34000001_c0_s216_use_e0_exclude_c0_s216 = (direct_out_b34000001_c0_s154_use_e0_exclude_c0_s154 ? entry_write_1_0_4174_data : pipeline_b1_v4118_g0_read_e0_w16s);
wire [15:0] direct_out_b34000001_c0_s217_use_e0_exclude_c0_s217 = (direct_out_b34000001_c0_s154_use_e0_exclude_c0_s154 ? entry_write_1_0_4246_data : pipeline_b1_v4113_g0_read_e0_w16s);
wire [31:0] direct_out_b34000001_c0_s218_use_e0_exclude_c0_s218 = (entry_write_1_0_4244_data & 32'd4261478399);
assign direct_out_b34000001_c1_s0_use_e1_exclude_c1_s0 = (lreg_b34000001_c0_s22_22 ? lreg_b34000001_c0_s50_50 : pipeline_b1_v4137_g1_read_e1_w4u);
assign direct_out_b34000001_c1_s1_use_e1_exclude_c1_s1 = (!(|{{28{lreg_b34000001_c0_s42_42[3]}}, lreg_b34000001_c0_s42_42}));
assign direct_out_b34000001_c1_s5_use_e1_exclude_c1_s5 = (lreg_b34000001_c0_s60_60 - pipeline_b1_v4160_g0_read_e1_w32s);
assign direct_out_b34000001_c1_s10_use_e1_exclude_c1_s10 = (pipeline_b1_v4138_g0_read_e1_w1u & lreg_b34000001_c0_s27_27);
wire [6:0] direct_out_b34000001_c1_s12_use_e1_exclude_c1_s12 = (lreg_b34000001_c0_s77_77 ? 7'd88 : lreg_b34000001_c0_s70_70);
wire [6:0] direct_out_b34000001_c1_s16_use_e1_exclude_c1_s16 = (lreg_b34000001_c0_s82_82 ? 7'd110 : direct_out_b34000001_c1_s12_use_e1_exclude_c1_s12);
wire [7:0] direct_out_b34000001_c1_s18_use_e1_exclude_c1_s18 = (lreg_b34000001_c0_s87_87 ? 8'd132 : {{1{1'b0}}, direct_out_b34000001_c1_s16_use_e1_exclude_c1_s16});
assign direct_out_b34000001_c1_s21_use_e1_exclude_c1_s21 = (lreg_b34000001_c0_s63_63 - pipeline_b1_v4160_g0_read_e1_w32s);
wire [7:0] direct_out_b34000001_c1_s22_use_e1_exclude_c1_s22 = (lreg_b34000001_c0_s88_88 ? 8'd154 : direct_out_b34000001_c1_s18_use_e1_exclude_c1_s18);
wire [7:0] direct_out_b34000001_c1_s25_use_e1_exclude_c1_s25 = (lreg_b34000001_c0_s89_89 ? 8'd176 : direct_out_b34000001_c1_s22_use_e1_exclude_c1_s22);
assign direct_out_b34000001_c1_s26_use_e1_exclude_c1_s26 = ({{28{lreg_b34000001_c0_s42_42[3]}}, lreg_b34000001_c0_s42_42} + direct_out_b34000001_c1_s14_use_e1_exclude_c1_s14);
wire [15:0] direct_out_b34000001_c1_s29_use_e1_exclude_c1_s29 = (lreg_b34000001_c0_s85_85 ? pipeline_b1_v4117_g0_read_e1_w16s : pipeline_b1_v4119_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s30_use_e1_exclude_c1_s30 = (lreg_b34000001_c0_s85_85 ? pipeline_b1_v4114_g0_read_e1_w16s : pipeline_b1_v4112_g0_read_e1_w16s);
wire [7:0] direct_out_b34000001_c1_s31_use_e1_exclude_c1_s31 = (lreg_b34000001_c0_s97_97 ? 8'd198 : direct_out_b34000001_c1_s25_use_e1_exclude_c1_s25);
wire [15:0] direct_out_b34000001_c1_s34_use_e1_exclude_c1_s34 = (lreg_b34000001_c0_s103_103 ? direct_out_b34000001_c1_s30_use_e1_exclude_c1_s30 : pipeline_b1_v4158_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s35_use_e1_exclude_c1_s35 = (lreg_b34000001_c0_s103_103 ? direct_out_b34000001_c1_s29_use_e1_exclude_c1_s29 : pipeline_b1_v4159_g0_read_e1_w16s);
wire [7:0] direct_out_b34000001_c1_s36_use_e1_exclude_c1_s36 = (lreg_b34000001_c0_s106_106 ? 8'd220 : direct_out_b34000001_c1_s31_use_e1_exclude_c1_s31);
assign direct_out_b34000001_c1_s40_use_e1_exclude_c1_s40 = ($unsigned(lreg_b34000001_c0_s60_60) == $unsigned(pipeline_b1_v4160_g0_read_e1_w32s));
assign direct_out_b34000001_c1_s41_use_e1_exclude_c1_s41 = (direct_out_b34000001_c1_s39_use_e1_exclude_c1_s39 & lreg_b34000001_c0_s104_104);
assign direct_out_b34000001_c1_s42_use_e1_exclude_c1_s42 = (lreg_b34000001_c0_s116_116 ? lreg_b34000001_c0_s109_109 : direct_out_b34000001_c1_s34_use_e1_exclude_c1_s34);
assign direct_out_b34000001_c1_s43_use_e1_exclude_c1_s43 = (lreg_b34000001_c0_s116_116 ? lreg_b34000001_c0_s108_108 : direct_out_b34000001_c1_s35_use_e1_exclude_c1_s35);
wire [7:0] direct_out_b34000001_c1_s44_use_e1_exclude_c1_s44 = (lreg_b34000001_c0_s115_115 ? 8'd242 : direct_out_b34000001_c1_s36_use_e1_exclude_c1_s36);
wire [8:0] direct_out_b34000001_c1_s49_use_e1_exclude_c1_s49 = (lreg_b34000001_c0_s120_120 ? 9'd264 : {{1{1'b0}}, direct_out_b34000001_c1_s44_use_e1_exclude_c1_s44});
wire [8:0] direct_out_b34000001_c1_s57_use_e1_exclude_c1_s57 = (lreg_b34000001_c0_s128_128 ? 9'd286 : direct_out_b34000001_c1_s49_use_e1_exclude_c1_s49);
wire [15:0] direct_out_b34000001_c1_s59_use_e1_exclude_c1_s59 = (lreg_b34000001_c0_s134_134 ? direct_out_b34000001_c1_s54_use_e1_exclude_c1_s54 : lreg_b34000001_c0_s135_135);
wire [15:0] direct_out_b34000001_c1_s60_use_e1_exclude_c1_s60 = (lreg_b34000001_c0_s134_134 ? direct_out_b34000001_c1_s55_use_e1_exclude_c1_s55 : lreg_b34000001_c0_s136_136);
wire [8:0] direct_out_b34000001_c1_s62_use_e1_exclude_c1_s62 = (lreg_b34000001_c0_s138_138 ? 9'd308 : direct_out_b34000001_c1_s57_use_e1_exclude_c1_s57);
assign direct_out_b34000001_c1_s65_use_e1_exclude_c1_s65 = (lreg_b34000001_c0_s143_143 ? 9'd330 : direct_out_b34000001_c1_s62_use_e1_exclude_c1_s62);
wire direct_out_b34000001_c1_s66_use_e1_exclude_c1_s66 = ($unsigned(lreg_b34000001_c0_s41_41) == $unsigned({{15{1'b0}}, lreg_b34000001_c0_s86_86}));
assign direct_out_b34000001_c1_s68_use_e1_exclude_c1_s68 = (pipeline_b1_v4160_g0_read_e1_w32s + {{19{1'b0}}, lreg_b34000001_c0_s114_114});
assign direct_out_b34000001_c1_s70_use_e1_exclude_c1_s70 = (lreg_b34000001_c0_s147_147 ? 16'd0 : direct_out_b34000001_c1_s59_use_e1_exclude_c1_s59);
assign direct_out_b34000001_c1_s71_use_e1_exclude_c1_s71 = (lreg_b34000001_c0_s147_147 ? 16'd0 : direct_out_b34000001_c1_s60_use_e1_exclude_c1_s60);
wire direct_out_b34000001_c1_s72_use_e1_exclude_c1_s72 = (lreg_b34000001_c0_s149_149 & direct_out_b34000001_c1_s66_use_e1_exclude_c1_s66);
wire direct_out_b34000001_c1_s73_use_e1_exclude_c1_s73 = (lreg_b34000001_c0_s85_85 & direct_out_b34000001_c1_s66_use_e1_exclude_c1_s66);
assign direct_out_b34000001_c1_s77_use_e1_exclude_c1_s77 = (lreg_b34000001_c0_s151_151 & direct_out_b34000001_c1_s76_use_e1_exclude_c1_s76);
wire direct_out_b34000001_c1_s81_use_e1_exclude_c1_s81 = (lreg_b34000001_c0_s126_126 & direct_out_b34000001_c1_s72_use_e1_exclude_c1_s72);
wire direct_out_b34000001_c1_s82_use_e1_exclude_c1_s82 = (lreg_b34000001_c0_s126_126 & direct_out_b34000001_c1_s73_use_e1_exclude_c1_s73);
assign direct_out_b34000001_c1_s83_use_e1_exclude_c1_s83 = (lreg_b34000001_c0_s157_157 ? lreg_b34000001_c0_s63_63[11:0] : 12'd4095);
assign direct_out_b34000001_c1_s84_use_e1_exclude_c1_s84 = (lreg_b34000001_c0_s132_132 | direct_out_b34000001_c1_s81_use_e1_exclude_c1_s81);
assign direct_out_b34000001_c1_s85_use_e1_exclude_c1_s85 = (lreg_b34000001_c0_s148_148 | direct_out_b34000001_c1_s82_use_e1_exclude_c1_s82);
wire direct_out_b34000001_c1_s90_use_e1_exclude_c1_s90 = ($unsigned(lreg_b34000001_c0_s41_41) != $unsigned({{15{1'b0}}, lreg_b34000001_c0_s86_86}));
wire direct_out_b34000001_c1_s97_use_e1_exclude_c1_s97 = ($unsigned(lreg_b34000001_c0_s105_105) == $unsigned(32'd4096));
wire direct_out_b34000001_c1_s100_use_e1_exclude_c1_s100 = (direct_out_b34000001_c1_s98_use_e1_exclude_c1_s98 & lreg_b34000001_c0_s101_101);
wire direct_out_b34000001_c1_s101_use_e1_exclude_c1_s101 = (direct_out_b34000001_c1_s99_use_e1_exclude_c1_s99 & lreg_b34000001_c0_s101_101);
assign direct_out_b34000001_c1_s102_use_e1_exclude_c1_s102 = (lreg_b34000001_c0_s18_18 & direct_out_b34000001_c1_s97_use_e1_exclude_c1_s97);
wire direct_out_b34000001_c1_s103_use_e1_exclude_c1_s103 = (lreg_b34000001_c0_s126_126 & direct_out_b34000001_c1_s90_use_e1_exclude_c1_s90);
wire direct_out_b34000001_c1_s104_use_e1_exclude_c1_s104 = (lreg_b34000001_c0_s85_85 ^ direct_out_b34000001_c1_s66_use_e1_exclude_c1_s66);
wire direct_out_b34000001_c1_s105_use_e1_exclude_c1_s105 = (lreg_b34000001_c0_s126_126 & direct_out_b34000001_c1_s66_use_e1_exclude_c1_s66);
assign direct_out_b34000001_c1_s107_use_e1_exclude_c1_s107 = ($unsigned(lreg_b34000001_c0_s63_63) == $unsigned(pipeline_b1_v4160_g0_read_e1_w32s));
wire direct_out_b34000001_c1_s108_use_e1_exclude_c1_s108 = (lreg_b34000001_c0_s170_170 & lreg_b34000001_c0_s195_195);
wire direct_out_b34000001_c1_s109_use_e1_exclude_c1_s109 = (lreg_b34000001_c0_s126_126 ? direct_out_b34000001_c1_s104_use_e1_exclude_c1_s104 : lreg_b34000001_c0_s198_198);
assign direct_out_b34000001_c1_s111_use_e1_exclude_c1_s111 = (lreg_b34000001_c0_s18_18 & direct_out_b34000001_c1_s108_use_e1_exclude_c1_s108);
assign direct_out_b34000001_c1_s112_use_e1_exclude_c1_s112 = (lreg_b34000001_c0_s153_153 & lreg_b34000001_c0_s170_170);
assign direct_out_b34000001_c1_s113_use_e1_exclude_c1_s113 = (direct_out_b34000001_c1_s102_use_e1_exclude_c1_s102 & lreg_b34000001_c0_s152_152);
assign direct_out_b34000001_c1_s114_use_e1_exclude_c1_s114 = (lreg_b34000001_c0_s74_74 & direct_out_b34000001_c1_s100_use_e1_exclude_c1_s100);
assign direct_out_b34000001_c1_s115_use_e1_exclude_c1_s115 = (lreg_b34000001_c0_s72_72 & direct_out_b34000001_c1_s101_use_e1_exclude_c1_s101);
wire direct_out_b34000001_c1_s116_use_e1_exclude_c1_s116 = (lreg_b34000001_c0_s199_199 | direct_out_b34000001_c1_s103_use_e1_exclude_c1_s103);
assign direct_out_b34000001_c1_s119_use_e1_exclude_c1_s119 = (lreg_b34000001_c0_s167_167 & lreg_b34000001_c0_s195_195);
wire direct_out_b34000001_c1_s120_use_e1_exclude_c1_s120 = (lreg_b34000001_c0_s117_117 | direct_out_b34000001_c1_s105_use_e1_exclude_c1_s105);
assign direct_out_b34000001_c1_s122_use_e1_exclude_c1_s122 = (direct_out_b34000001_c1_s79_use_e1_exclude_c1_s79 ? lreg_b34000001_c0_s194_194 : {{23{1'b0}}, direct_out_b34000001_c1_s121_use_e1_exclude_c1_s121});
assign direct_out_b34000001_c1_s128_use_e1_exclude_c1_s128 = (lreg_b34000001_c0_s167_167 & pipeline_b1_v4125_g0_read_e1_w1u);
assign direct_out_b34000001_c1_s129_use_e1_exclude_c1_s129 = (direct_out_b34000001_c1_s79_use_e1_exclude_c1_s79 ? lreg_b34000001_c0_s40_40 : 32'd0);
assign direct_out_b34000001_c1_s130_use_e1_exclude_c1_s130 = (direct_out_b34000001_c1_s79_use_e1_exclude_c1_s79 ? lreg_b34000001_c0_s193_193 : 32'd1);
wire [1:0] direct_out_b34000001_c1_s132_use_e1_exclude_c1_s132 = ({{1{1'b0}}, lreg_b34000001_c0_s159_159} + lreg_b34000001_c0_s165_165);
wire direct_out_b34000001_c1_s135_use_e1_exclude_c1_s135 = (lreg_b34000001_c0_s101_101 ? direct_out_b34000001_c1_s109_use_e1_exclude_c1_s109 : pipeline_b1_v4125_g0_read_e1_w1u);
wire [31:0] direct_out_b34000001_c1_s136_use_e1_exclude_c1_s136 = (direct_out_b34000001_c1_s120_use_e1_exclude_c1_s120 ? 32'd0 : lreg_b34000001_c0_s196_196);
wire direct_out_b34000001_c1_s137_use_e1_exclude_c1_s137 = (direct_out_b34000001_c1_s116_use_e1_exclude_c1_s116 & lreg_b34000001_c0_s101_101);
wire direct_out_b34000001_c1_s138_use_e1_exclude_c1_s138 = (lreg_b34000001_c0_s18_18 & direct_out_b34000001_c1_s127_use_e1_exclude_c1_s127);
assign direct_out_b34000001_c1_s157_use_e1_exclude_c1_s157 = (lreg_b34000001_c0_s213_213 | {{1{1'b0}}, direct_out_b34000001_c1_s83_use_e1_exclude_c1_s83});
assign direct_out_b34000001_c1_s159_use_e2_exclude_c1_s159 = (lreg_b34000001_c1_s96_96 ? mem_ld_k1_p0_w32u[15:0] : 16'd0);
assign direct_out_b34000001_c1_s160_use_e2_exclude_c1_s160 = (lreg_b34000001_c1_s106_106 ? mem_ld_k13_p0_w32u[15:0] : 16'd0);
assign direct_out_b34000001_c1_s164_use_e2_exclude_c1_s164 = (lreg_b34000001_c1_s96_96 ? mem_ld_k2_p0_w32u[15:0] : 16'd0);
assign direct_out_b34000001_c1_s165_use_e2_exclude_c1_s165 = (lreg_b34000001_c1_s106_106 ? mem_ld_k14_p0_w32u[15:0] : 16'd0);
wire [15:0] direct_out_b34000001_c1_s168_use_e1_exclude_c1_s168 = (lreg_b34000001_c0_s167_167 ? pipeline_b1_v4248_g0_read_e1_w16s : pipeline_b1_v4115_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s169_use_e1_exclude_c1_s169 = (lreg_b34000001_c0_s167_167 ? pipeline_b1_v4247_g0_read_e1_w16s : pipeline_b1_v4116_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s170_use_e1_exclude_c1_s170 = (lreg_b34000001_c0_s167_167 ? pipeline_b1_v4247_g0_read_e1_w16s : pipeline_b1_v4118_g0_read_e1_w16s);
wire [15:0] direct_out_b34000001_c1_s171_use_e1_exclude_c1_s171 = (lreg_b34000001_c0_s167_167 ? pipeline_b1_v4248_g0_read_e1_w16s : pipeline_b1_v4113_g0_read_e1_w16s);
assign direct_out_b34000001_c1_s172_use_e1_exclude_c1_s172 = (lreg_b34000001_c0_s202_202 ? lreg_b34000001_c0_s214_214 : direct_out_b34000001_c1_s168_use_e1_exclude_c1_s168);
assign direct_out_b34000001_c1_s173_use_e1_exclude_c1_s173 = (lreg_b34000001_c0_s202_202 ? lreg_b34000001_c0_s215_215 : direct_out_b34000001_c1_s169_use_e1_exclude_c1_s169);
assign direct_out_b34000001_c1_s174_use_e1_exclude_c1_s174 = (lreg_b34000001_c0_s202_202 ? lreg_b34000001_c0_s216_216 : direct_out_b34000001_c1_s170_use_e1_exclude_c1_s170);
assign direct_out_b34000001_c1_s175_use_e1_exclude_c1_s175 = (lreg_b34000001_c0_s202_202 ? lreg_b34000001_c0_s217_217 : direct_out_b34000001_c1_s171_use_e1_exclude_c1_s171);
wire direct_out_b34000001_c2_s2_use_e2_exclude_c2_s2 = (lreg_b34000001_c1_s110_110 & direct_out_b34000001_c2_s0_use_e2_exclude_c2_s0);
wire direct_out_b34000001_c2_s3_use_e2_exclude_c2_s3 = (lreg_b34000001_c1_s125_125 ? direct_out_b34000001_c2_s2_use_e2_exclude_c2_s2 : lreg_b34000001_c1_s126_126);
assign direct_out_b34000001_c2_s5_use_e2_exclude_c2_s5 = (lreg_b34000001_c1_s75_75 + 9'd13);
wire [15:0] direct_out_b34000001_c2_s11_use_e2_exclude_c2_s11 = (lreg_b34000001_c1_s96_96 ? direct_out_b34000001_c2_s8_use_e2_exclude_c2_s8 : direct_out_b34000001_c2_s10_use_e2_exclude_c2_s10);
wire [15:0] direct_out_b34000001_c2_s12_use_e2_exclude_c2_s12 = (lreg_b34000001_c1_s118_118 ? direct_out_b34000001_c2_s11_use_e2_exclude_c2_s11 : lreg_b34000001_c1_s123_123);
wire [15:0] direct_out_b34000001_c2_s17_use_e2_exclude_c2_s17 = (lreg_b34000001_c1_s96_96 ? direct_out_b34000001_c2_s14_use_e2_exclude_c2_s14 : direct_out_b34000001_c2_s16_use_e2_exclude_c2_s16);
wire [15:0] direct_out_b34000001_c2_s18_use_e2_exclude_c2_s18 = (lreg_b34000001_c1_s118_118 ? direct_out_b34000001_c2_s17_use_e2_exclude_c2_s17 : lreg_b34000001_c1_s124_124);
assign input_home_p0_capture = (endpoint0_handshake & (input_home_p0_present | (!(entry_r0_c0_selected & direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32))));
assign input_home_p0_pop = ((entry_r0_c0_selected & direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32) & input_home_p0_present);
assign input_home_p1_capture = (endpoint1_handshake & (input_home_p1_present | (!(entry_r0_c0_selected & direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21))));
assign input_home_p1_pop = ((entry_r0_c0_selected & direct_out_b34000001_c0_s21_use_e0_exclude_c0_s21) & input_home_p1_present);
assign stream_payload_b1_c1_p2_r0_f2 = lreg_b34000001_c0_s142_142;
assign stream_payload_b1_c2_p3_r0_f2 = lreg_b34000001_c1_s26_26;
always @(posedge clk) begin
    if (!rst_n) entry_admission_first_q <= 1'd1;
    else entry_admission_first_q <= (entry_r0_admit ? 1'd0 : entry_admission_first_q);
    if (!rst_n) entry_token_first_s0 <= 1'd0;
    else entry_token_first_s0 <= ((!entry_phase_q) ? entry_admission_first : entry_token_first_s0);
    if (!rst_n) entry_token_first_s1 <= 1'd0;
    else entry_token_first_s1 <= ((!entry_phase_q) ? entry_token_first_s0 : entry_token_first_s1);
    if (!rst_n) entry_token_first_s2 <= 1'd0;
    else entry_token_first_s2 <= ((!entry_phase_q) ? entry_token_first_s1 : entry_token_first_s2);
    if (!rst_n) entry_token_last_token_s0 <= 1'd0;
    else entry_token_last_token_s0 <= ((!entry_phase_q) ? 1'd0 : entry_token_last_token_s0);
    if (!rst_n) entry_token_last_token_s1 <= 1'd0;
    else entry_token_last_token_s1 <= ((!entry_phase_q) ? entry_token_last_token_s0 : entry_token_last_token_s1);
    if (!rst_n) entry_token_last_token_s2 <= 1'd0;
    else entry_token_last_token_s2 <= ((!entry_phase_q) ? entry_token_last_token_s1 : entry_token_last_token_s2);
    if (!rst_n) entry_r0_pending_q <= 1'd1;
    else entry_r0_pending_q <= (1'd0 ? 1'd1 : entry_r0_pending_q);
    if (!rst_n) entry_r0_token_q <= 1'd1;
    else entry_r0_token_q <= entry_r0_token_q;
    if (!rst_n) entry_step <= 3'd0;
    else entry_step <= entry_valid_next_use_e1;
    if (!rst_n) entry_phase_q <= 1'd0;
    else entry_phase_q <= entry_phase_next_use_e0;
    if (!rst_n) pipeline_b1_v4125_g1_q <= 1'd0;
    else pipeline_b1_v4125_g1_q <= (entry_r0_c3_commit ? pipeline_b1_v4125_g0_q : pipeline_b1_v4125_g1_q);
    if (!rst_n) pipeline_b1_v4131_g1_q <= 1'd0;
    else pipeline_b1_v4131_g1_q <= (entry_r0_c2_commit ? pipeline_b1_v4131_g0_q : pipeline_b1_v4131_g1_q);
    if (!rst_n) pipeline_b1_v4137_g1_q <= 4'd15;
    else pipeline_b1_v4137_g1_q <= (entry_r0_c2_commit ? pipeline_b1_v4137_g0_q : pipeline_b1_v4137_g1_q);
    if (!rst_n) pipeline_b1_v4154_g1_q <= 32'd0;
    else pipeline_b1_v4154_g1_q <= (entry_r0_c2_commit ? pipeline_b1_v4154_g0_q : pipeline_b1_v4154_g1_q);
    if (!rst_n) input_home_p0_count <= 1'd0;
    else input_home_p0_count <= ((input_home_p0_count - input_home_p0_pop) + input_home_p0_capture);
    input_home_p0_f0_r0 <= ((input_home_p0_capture & (!input_home_p0_remaining)) ? stream_pin_endpoint0_ingress0 : input_home_p0_f0_r0);
    input_home_p0_f1_r0 <= ((input_home_p0_capture & (!input_home_p0_remaining)) ? stream_pin_endpoint0_ingress1 : input_home_p0_f1_r0);
    input_home_p0_f2_r0 <= ((input_home_p0_capture & (!input_home_p0_remaining)) ? stream_pin_endpoint0_ingress2 : input_home_p0_f2_r0);
    input_home_p0_f3_r0 <= ((input_home_p0_capture & (!input_home_p0_remaining)) ? stream_pin_endpoint0_ingress3 : input_home_p0_f3_r0);
    input_home_p0_f4_r0 <= ((input_home_p0_capture & (!input_home_p0_remaining)) ? stream_pin_endpoint0_ingress4 : input_home_p0_f4_r0);
    input_home_p0_f5_r0 <= ((input_home_p0_capture & (!input_home_p0_remaining)) ? stream_pin_endpoint0_ingress5 : input_home_p0_f5_r0);
    input_home_p0_f6_r0 <= ((input_home_p0_capture & (!input_home_p0_remaining)) ? stream_pin_endpoint0_ingress6 : input_home_p0_f6_r0);
    input_home_p0_f7_r0 <= ((input_home_p0_capture & (!input_home_p0_remaining)) ? stream_pin_endpoint0_ingress7 : input_home_p0_f7_r0);
    input_home_p0_f8_r0 <= ((input_home_p0_capture & (!input_home_p0_remaining)) ? stream_pin_endpoint0_ingress8 : input_home_p0_f8_r0);
    input_home_p0_f9_r0 <= ((input_home_p0_capture & (!input_home_p0_remaining)) ? stream_pin_endpoint0_ingress9 : input_home_p0_f9_r0);
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ($unsigned(input_home_p0_next) < $unsigned(1'd1));
    if (!rst_n) input_home_p1_count <= 1'd0;
    else input_home_p1_count <= ((input_home_p1_count - input_home_p1_pop) + input_home_p1_capture);
    input_home_p1_f0_r0 <= ((input_home_p1_capture & (!input_home_p1_remaining)) ? stream_pin_endpoint1_ingress0 : input_home_p1_f0_r0);
    input_home_p1_f1_r0 <= ((input_home_p1_capture & (!input_home_p1_remaining)) ? stream_pin_endpoint1_ingress1 : input_home_p1_f1_r0);
    input_home_p1_f2_r0 <= ((input_home_p1_capture & (!input_home_p1_remaining)) ? stream_pin_endpoint1_ingress2 : input_home_p1_f2_r0);
    input_home_p1_f3_r0 <= ((input_home_p1_capture & (!input_home_p1_remaining)) ? stream_pin_endpoint1_ingress3 : input_home_p1_f3_r0);
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ($unsigned(input_home_p1_next) < $unsigned(1'd1));
    if (!rst_n) stream_reserved_b1_p2 <= 1'd0;
    else stream_reserved_b1_p2 <= ((stream_reserved_b1_p2 + entry_r0_admit) - entry_r0_c1_commit);
    if (!rst_n) pipeline_b1_v4096_g0_q <= 16'd0;
    else pipeline_b1_v4096_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s59_use_e1_exclude_c1_s59 : pipeline_b1_v4096_g0_q);
    if (!rst_n) pipeline_b1_v4097_g0_q <= 16'd0;
    else pipeline_b1_v4097_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s60_use_e1_exclude_c1_s60 : pipeline_b1_v4097_g0_q);
    if (!rst_n) pipeline_b1_v4098_g0_q <= 32'd0;
    else pipeline_b1_v4098_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s179_use_e0_exclude_c0_s179 : pipeline_b1_v4098_g0_q);
    if (!rst_n) pipeline_b1_v4099_g0_q <= 32'd0;
    else pipeline_b1_v4099_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s176_use_e0_exclude_c0_s176 : pipeline_b1_v4099_g0_q);
    if (!rst_n) pipeline_b1_v4100_g0_q <= 32'd0;
    else pipeline_b1_v4100_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s180_use_e0_exclude_c0_s180 : pipeline_b1_v4100_g0_q);
    if (!rst_n) pipeline_b1_v4101_g0_q <= 32'd0;
    else pipeline_b1_v4101_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s177_use_e0_exclude_c0_s177 : pipeline_b1_v4101_g0_q);
    if (!rst_n) pipeline_b1_v4102_g0_q <= 4'd0;
    else pipeline_b1_v4102_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s188_use_e0_exclude_c0_s188 : pipeline_b1_v4102_g0_q);
    if (!rst_n) pipeline_b1_v4103_g0_q <= 4'd0;
    else pipeline_b1_v4103_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s185_use_e0_exclude_c0_s185 : pipeline_b1_v4103_g0_q);
    if (!rst_n) pipeline_b1_v4104_g0_q <= 32'd0;
    else pipeline_b1_v4104_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s52_use_e0_exclude_c0_s52 : pipeline_b1_v4104_g0_q);
    if (!rst_n) pipeline_b1_v4105_g0_q <= 32'd0;
    else pipeline_b1_v4105_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s54_use_e0_exclude_c0_s54 : pipeline_b1_v4105_g0_q);
    if (!rst_n) pipeline_b1_v4106_g0_q <= 17'd0;
    else pipeline_b1_v4106_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s81_use_e0_exclude_c0_s81 : pipeline_b1_v4106_g0_q);
    if (!rst_n) pipeline_b1_v4107_g0_q <= 17'd0;
    else pipeline_b1_v4107_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s79_use_e0_exclude_c0_s79 : pipeline_b1_v4107_g0_q);
    if (!rst_n) pipeline_b1_v4108_g0_q <= 1'd0;
    else pipeline_b1_v4108_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s134_use_e1_exclude_c1_s134 : pipeline_b1_v4108_g0_q);
    if (!rst_n) pipeline_b1_v4109_g0_q <= 1'd0;
    else pipeline_b1_v4109_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s133_use_e1_exclude_c1_s133 : pipeline_b1_v4109_g0_q);
    if (!rst_n) pipeline_b1_v4110_g0_q <= 32'd0;
    else pipeline_b1_v4110_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s178_use_e0_exclude_c0_s178 : pipeline_b1_v4110_g0_q);
    if (!rst_n) pipeline_b1_v4111_g0_q <= 32'd0;
    else pipeline_b1_v4111_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s181_use_e0_exclude_c0_s181 : pipeline_b1_v4111_g0_q);
    if (!rst_n) pipeline_b1_v4112_g0_q <= 16'd0;
    else pipeline_b1_v4112_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s179_use_e1_exclude_c1_s179 : pipeline_b1_v4112_g0_q);
    if (!rst_n) pipeline_b1_v4113_g0_q <= 16'd0;
    else pipeline_b1_v4113_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s178_use_e1_exclude_c1_s178 : pipeline_b1_v4113_g0_q);
    if (!rst_n) pipeline_b1_v4114_g0_q <= 16'd0;
    else pipeline_b1_v4114_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s180_use_e1_exclude_c1_s180 : pipeline_b1_v4114_g0_q);
    if (!rst_n) pipeline_b1_v4115_g0_q <= 16'd0;
    else pipeline_b1_v4115_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s181_use_e1_exclude_c1_s181 : pipeline_b1_v4115_g0_q);
    if (!rst_n) pipeline_b1_v4116_g0_q <= 16'd0;
    else pipeline_b1_v4116_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s182_use_e1_exclude_c1_s182 : pipeline_b1_v4116_g0_q);
    if (!rst_n) pipeline_b1_v4117_g0_q <= 16'd0;
    else pipeline_b1_v4117_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s183_use_e1_exclude_c1_s183 : pipeline_b1_v4117_g0_q);
    if (!rst_n) pipeline_b1_v4118_g0_q <= 16'd0;
    else pipeline_b1_v4118_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s177_use_e1_exclude_c1_s177 : pipeline_b1_v4118_g0_q);
    if (!rst_n) pipeline_b1_v4119_g0_q <= 16'd0;
    else pipeline_b1_v4119_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s176_use_e1_exclude_c1_s176 : pipeline_b1_v4119_g0_q);
    if (!rst_n) pipeline_b1_v4120_g0_q <= 32'd0;
    else pipeline_b1_v4120_g0_q <= (entry_r0_c1_commit ? pipeline_b1_v4239_g0_read_e1_w32s : pipeline_b1_v4120_g0_q);
    if (!rst_n) pipeline_b1_v4121_g0_q <= 32'd0;
    else pipeline_b1_v4121_g0_q <= (entry_r0_c1_commit ? pipeline_b1_v4240_g0_read_e1_w32s : pipeline_b1_v4121_g0_q);
    if (!rst_n) pipeline_b1_v4122_g0_q <= 32'd0;
    else pipeline_b1_v4122_g0_q <= (entry_r0_c1_commit ? pipeline_b1_v4241_g0_read_e1_w32s : pipeline_b1_v4122_g0_q);
    if (!rst_n) pipeline_b1_v4123_g0_q <= 1'd0;
    else pipeline_b1_v4123_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s137_use_e1_exclude_c1_s137 : pipeline_b1_v4123_g0_q);
    if (!rst_n) pipeline_b1_v4124_g0_q <= 1'd0;
    else pipeline_b1_v4124_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s138_use_e1_exclude_c1_s138 : pipeline_b1_v4124_g0_q);
    if (!rst_n) pipeline_b1_v4125_g0_q <= 1'd0;
    else pipeline_b1_v4125_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s154_use_e1_exclude_c1_s154 : pipeline_b1_v4125_g0_q);
    if (!rst_n) pipeline_b1_v4126_g0_q <= 32'd0;
    else pipeline_b1_v4126_g0_q <= (entry_r0_c1_commit ? pipeline_b1_v4179_g0_read_e1_w32s : pipeline_b1_v4126_g0_q);
    if (!rst_n) pipeline_b1_v4127_g0_q <= 16'd0;
    else pipeline_b1_v4127_g0_q <= (entry_r0_c1_commit ? pipeline_b1_v4248_g0_read_e1_w16s : pipeline_b1_v4127_g0_q);
    if (!rst_n) pipeline_b1_v4128_g0_q <= 16'd0;
    else pipeline_b1_v4128_g0_q <= (entry_r0_c1_commit ? pipeline_b1_v4247_g0_read_e1_w16s : pipeline_b1_v4128_g0_q);
    if (!rst_n) pipeline_b1_v4129_g0_q <= 16'd0;
    else pipeline_b1_v4129_g0_q <= (entry_r0_c1_commit ? pipeline_b1_v4246_g0_read_e1_w16s : pipeline_b1_v4129_g0_q);
    if (!rst_n) pipeline_b1_v4130_g0_q <= 16'd0;
    else pipeline_b1_v4130_g0_q <= (entry_r0_c1_commit ? pipeline_b1_v4174_g0_read_e1_w16s : pipeline_b1_v4130_g0_q);
    if (!rst_n) pipeline_b1_v4131_g0_q <= 1'd0;
    else pipeline_b1_v4131_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s154_use_e0_exclude_c0_s154 : pipeline_b1_v4131_g0_q);
    if (!rst_n) pipeline_b1_v4132_g0_q <= 32'd0;
    else pipeline_b1_v4132_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s208_use_e0_exclude_c0_s208 : pipeline_b1_v4132_g0_q);
    if (!rst_n) pipeline_b1_v4133_g0_q <= 32'd0;
    else pipeline_b1_v4133_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s207_use_e0_exclude_c0_s207 : pipeline_b1_v4133_g0_q);
    if (!rst_n) pipeline_b1_v4134_g0_q <= 32'd0;
    else pipeline_b1_v4134_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s205_use_e0_exclude_c0_s205 : pipeline_b1_v4134_g0_q);
    if (!rst_n) pipeline_b1_v4135_g0_q <= 4'd0;
    else pipeline_b1_v4135_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s206_use_e0_exclude_c0_s206 : pipeline_b1_v4135_g0_q);
    if (!rst_n) pipeline_b1_v4136_g0_q <= 4'd9;
    else pipeline_b1_v4136_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s212_use_e0_exclude_c0_s212 : pipeline_b1_v4136_g0_q);
    if (!rst_n) pipeline_b1_v4137_g0_q <= 4'd15;
    else pipeline_b1_v4137_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s203_use_e0_exclude_c0_s203 : pipeline_b1_v4137_g0_q);
    if (!rst_n) pipeline_b1_v4138_g0_q <= 1'd0;
    else pipeline_b1_v4138_g0_q <= (entry_r0_c2_commit ? direct_out_b34000001_c2_s3_use_e2_exclude_c2_s3 : pipeline_b1_v4138_g0_q);
    if (!rst_n) pipeline_b1_v4139_g0_q <= 2'd0;
    else pipeline_b1_v4139_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s132_use_e1_exclude_c1_s132 : pipeline_b1_v4139_g0_q);
    if (!rst_n) pipeline_b1_v4140_g0_q <= 32'd0;
    else pipeline_b1_v4140_g0_q <= (entry_r0_c1_commit ? pipeline_b1_v4245_g0_read_e1_w32s : pipeline_b1_v4140_g0_q);
    if (!rst_n) pipeline_b1_v4141_g0_q <= 32'd0;
    else pipeline_b1_v4141_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s218_use_e0_exclude_c0_s218 : pipeline_b1_v4141_g0_q);
    if (!rst_n) pipeline_b1_v4142_g0_q <= 1'd0;
    else pipeline_b1_v4142_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s211_use_e0_exclude_c0_s211 : pipeline_b1_v4142_g0_q);
    if (!rst_n) pipeline_b1_v4143_g0_q <= 1'd0;
    else pipeline_b1_v4143_g0_q <= ((entry_admission_first & entry_r0_c0_selected) ? 1'd0 : ((entry_r0_c0_selected & (!entry_admission_first)) ? pipeline_b1_v4125_g1_read_e0_w1u : pipeline_b1_v4143_g0_q));
    if (!rst_n) pipeline_b1_v4144_g0_q <= 1'd0;
    else pipeline_b1_v4144_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s32_use_e0_exclude_c0_s32 : pipeline_b1_v4144_g0_q);
    if (!rst_n) pipeline_b1_v4145_g0_q <= 32'd0;
    else pipeline_b1_v4145_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s43_use_e0_exclude_c0_s43 : pipeline_b1_v4145_g0_q);
    if (!rst_n) pipeline_b1_v4146_g0_q <= 4'd0;
    else pipeline_b1_v4146_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s2_use_e1_exclude_c1_s2 : pipeline_b1_v4146_g0_q);
    if (!rst_n) pipeline_b1_v4147_g0_q <= 32'd0;
    else pipeline_b1_v4147_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s26_use_e1_exclude_c1_s26 : pipeline_b1_v4147_g0_q);
    if (!rst_n) pipeline_b1_v4148_g0_q <= 32'd0;
    else pipeline_b1_v4148_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s40_use_e0_exclude_c0_s40 : pipeline_b1_v4148_g0_q);
    if (!rst_n) pipeline_b1_v4149_g0_q <= 32'd0;
    else pipeline_b1_v4149_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s193_use_e0_exclude_c0_s193 : pipeline_b1_v4149_g0_q);
    if (!rst_n) pipeline_b1_v4150_g0_q <= 32'd0;
    else pipeline_b1_v4150_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s129_use_e0_exclude_c0_s129 : pipeline_b1_v4150_g0_q);
    if (!rst_n) pipeline_b1_v4151_g0_q <= 4'd0;
    else pipeline_b1_v4151_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s55_use_e0_exclude_c0_s55 : pipeline_b1_v4151_g0_q);
    if (!rst_n) pipeline_b1_v4152_g0_q <= 4'd9;
    else pipeline_b1_v4152_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s51_use_e1_exclude_c1_s51 : pipeline_b1_v4152_g0_q);
    if (!rst_n) pipeline_b1_v4153_g0_q <= 32'd0;
    else pipeline_b1_v4153_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s136_use_e1_exclude_c1_s136 : pipeline_b1_v4153_g0_q);
    if (!rst_n) pipeline_b1_v4154_g0_q <= 32'd0;
    else pipeline_b1_v4154_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s210_use_e0_exclude_c0_s210 : pipeline_b1_v4154_g0_q);
    if (!rst_n) pipeline_b1_v4155_g0_q <= 1'd0;
    else pipeline_b1_v4155_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s209_use_e0_exclude_c0_s209 : pipeline_b1_v4155_g0_q);
    if (!rst_n) pipeline_b1_v4156_g0_q <= 1'd0;
    else pipeline_b1_v4156_g0_q <= (entry_r0_c0_selected ? direct_out_b34000001_c0_s145_use_e0_exclude_c0_s145 : pipeline_b1_v4156_g0_q);
    if (!rst_n) pipeline_b1_v4157_g0_q <= 1'd0;
    else pipeline_b1_v4157_g0_q <= (entry_r0_c1_commit ? direct_out_b34000001_c1_s135_use_e1_exclude_c1_s135 : pipeline_b1_v4157_g0_q);
    if (!rst_n) pipeline_b1_v4158_g0_q <= 16'd0;
    else pipeline_b1_v4158_g0_q <= (entry_r0_c2_commit ? direct_out_b34000001_c2_s18_use_e2_exclude_c2_s18 : pipeline_b1_v4158_g0_q);
    if (!rst_n) pipeline_b1_v4159_g0_q <= 16'd0;
    else pipeline_b1_v4159_g0_q <= (entry_r0_c2_commit ? direct_out_b34000001_c2_s12_use_e2_exclude_c2_s12 : pipeline_b1_v4159_g0_q);
    if (!rst_n) pipeline_b1_v4160_g0_q <= 32'd0;
    else pipeline_b1_v4160_g0_q <= ((entry_admission_first & entry_r0_c0_selected) ? 32'd0 : ((entry_r0_c0_selected & (!entry_admission_first)) ? pipeline_b1_v4154_g1_read_e0_w32s : pipeline_b1_v4160_g0_q));
    pipeline_b1_v4174_g0_q <= (entry_r0_c0_selected ? entry_write_1_0_4174_data : pipeline_b1_v4174_g0_q);
    pipeline_b1_v4179_g0_q <= (entry_r0_c0_selected ? entry_write_1_0_4179_data : pipeline_b1_v4179_g0_q);
    pipeline_b1_v4239_g0_q <= (entry_r0_c0_selected ? entry_write_1_0_4239_data : pipeline_b1_v4239_g0_q);
    pipeline_b1_v4240_g0_q <= (entry_r0_c0_selected ? entry_write_1_0_4240_data : pipeline_b1_v4240_g0_q);
    pipeline_b1_v4241_g0_q <= (entry_r0_c0_selected ? entry_write_1_0_4241_data : pipeline_b1_v4241_g0_q);
    pipeline_b1_v4244_g0_q <= (entry_r0_c0_selected ? entry_write_1_0_4244_data : pipeline_b1_v4244_g0_q);
    pipeline_b1_v4245_g0_q <= (entry_r0_c0_selected ? entry_write_1_0_4245_data : pipeline_b1_v4245_g0_q);
    pipeline_b1_v4246_g0_q <= (entry_r0_c0_selected ? entry_write_1_0_4246_data : pipeline_b1_v4246_g0_q);
    pipeline_b1_v4247_g0_q <= (entry_r0_c0_selected ? entry_write_1_0_4247_data : pipeline_b1_v4247_g0_q);
    pipeline_b1_v4248_g0_q <= (entry_r0_c0_selected ? entry_write_1_0_4248_data : pipeline_b1_v4248_g0_q);
    if (!rst_n) endpoint2_publication_phase <= 1'd0;
    else endpoint2_publication_phase <= (endpoint2_publication_phase - 1'd1);
    endpoint2_input0_snapshot <= endpoint2_input0_snapshot_observed;
    endpoint2_input1_snapshot <= endpoint2_input1_snapshot_observed;
    endpoint2_input2_snapshot <= endpoint2_input2_snapshot_observed;
end
assign done = 1'd0;
assign ready = 1'd0;
assign ret = 1'b0;

wire [15:0] mem_store_b34000001_c1_s161_wdata = store_b1_c1_s161_payload_use_e1[0 +: 16];
wire [15:0] mem_store_b34000001_c1_s162_wdata = store_b1_c1_s162_payload_use_e1[0 +: 16];
wire [15:0] mem_store_b34000001_c1_s166_wdata = store_b1_c1_s166_payload_use_e1[0 +: 16];
wire [15:0] mem_store_b34000001_c1_s167_wdata = store_b1_c1_s167_payload_use_e1[0 +: 16];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk34000001_c1_s159_bank1_en = ((entry_r0_live && entry_commits[1]) && (entry_commits[1] & direct_out_b34000001_c1_s96_use_e1_exclude_c1_s96));
wire [11:0] memory_commands_blk34000001_c1_s159_bank1_addr = ((direct_out_b34000001_c1_s158_use_e1_exclude_c1_s158 >> 1)) & 12'hfff;
wire [0:0] memory_commands_blk34000001_c1_s160_bank13_en = ((entry_r0_live && entry_commits[1]) && (entry_commits[1] & direct_out_b34000001_c1_s106_use_e1_exclude_c1_s106));
wire [11:0] memory_commands_blk34000001_c1_s160_bank13_addr = ((direct_out_b34000001_c1_s158_use_e1_exclude_c1_s158 >> 1)) & 12'hfff;
wire [0:0] memory_commands_blk34000001_c1_s161_bank1_en = ((entry_r0_live && entry_commits[1]) && (entry_commits[1] & pipeline_b1_v4131_g1_read_e1_w1u));
wire [11:0] memory_commands_blk34000001_c1_s161_bank1_addr = ((direct_out_b34000001_c1_s148_use_e1_exclude_c1_s148 >> 1)) & 12'hfff;
wire [0:0] memory_commands_blk34000001_c1_s162_bank13_en = ((entry_r0_live && entry_commits[1]) && (entry_commits[1] & pipeline_b1_v4131_g1_read_e1_w1u));
wire [11:0] memory_commands_blk34000001_c1_s162_bank13_addr = ((direct_out_b34000001_c1_s151_use_e1_exclude_c1_s151 >> 1)) & 12'hfff;
wire [0:0] memory_commands_blk34000001_c1_s164_bank2_en = ((entry_r0_live && entry_commits[1]) && (entry_commits[1] & direct_out_b34000001_c1_s96_use_e1_exclude_c1_s96));
wire [11:0] memory_commands_blk34000001_c1_s164_bank2_addr = ((direct_out_b34000001_c1_s163_use_e1_exclude_c1_s163 >> 1)) & 12'hfff;
wire [0:0] memory_commands_blk34000001_c1_s165_bank14_en = ((entry_r0_live && entry_commits[1]) && (entry_commits[1] & direct_out_b34000001_c1_s106_use_e1_exclude_c1_s106));
wire [11:0] memory_commands_blk34000001_c1_s165_bank14_addr = ((direct_out_b34000001_c1_s163_use_e1_exclude_c1_s163 >> 1)) & 12'hfff;
wire [0:0] memory_commands_blk34000001_c1_s166_bank2_en = ((entry_r0_live && entry_commits[1]) && (entry_commits[1] & pipeline_b1_v4131_g1_read_e1_w1u));
wire [11:0] memory_commands_blk34000001_c1_s166_bank2_addr = ((direct_out_b34000001_c1_s150_use_e1_exclude_c1_s150 >> 1)) & 12'hfff;
wire [0:0] memory_commands_blk34000001_c1_s167_bank14_en = ((entry_r0_live && entry_commits[1]) && (entry_commits[1] & pipeline_b1_v4131_g1_read_e1_w1u));
wire [11:0] memory_commands_blk34000001_c1_s167_bank14_addr = ((direct_out_b34000001_c1_s153_use_e1_exclude_c1_s153 >> 1)) & 12'hfff;
assign bank_1_p0_en = memory_commands_blk34000001_c1_s159_bank1_en;
assign bank_1_p0_addr = memory_commands_blk34000001_c1_s159_bank1_addr;
assign bank_1_p1_en = memory_commands_blk34000001_c1_s161_bank1_en;
assign bank_1_p1_we = memory_commands_blk34000001_c1_s161_bank1_en;
assign bank_1_p1_addr = memory_commands_blk34000001_c1_s161_bank1_addr;
assign bank_1_p1_wdata = mem_store_b34000001_c1_s161_wdata;
assign bank_2_p0_en = memory_commands_blk34000001_c1_s164_bank2_en;
assign bank_2_p0_addr = memory_commands_blk34000001_c1_s164_bank2_addr;
assign bank_2_p1_en = memory_commands_blk34000001_c1_s166_bank2_en;
assign bank_2_p1_we = memory_commands_blk34000001_c1_s166_bank2_en;
assign bank_2_p1_addr = memory_commands_blk34000001_c1_s166_bank2_addr;
assign bank_2_p1_wdata = mem_store_b34000001_c1_s166_wdata;
assign bank_13_p0_en = memory_commands_blk34000001_c1_s160_bank13_en;
assign bank_13_p0_addr = memory_commands_blk34000001_c1_s160_bank13_addr;
assign bank_13_p1_en = memory_commands_blk34000001_c1_s162_bank13_en;
assign bank_13_p1_we = memory_commands_blk34000001_c1_s162_bank13_en;
assign bank_13_p1_addr = memory_commands_blk34000001_c1_s162_bank13_addr;
assign bank_13_p1_wdata = mem_store_b34000001_c1_s162_wdata;
assign bank_14_p0_en = memory_commands_blk34000001_c1_s165_bank14_en;
assign bank_14_p0_addr = memory_commands_blk34000001_c1_s165_bank14_addr;
assign bank_14_p1_en = memory_commands_blk34000001_c1_s167_bank14_en;
assign bank_14_p1_we = memory_commands_blk34000001_c1_s167_bank14_en;
assign bank_14_p1_addr = memory_commands_blk34000001_c1_s167_bank14_addr;
assign bank_14_p1_wdata = mem_store_b34000001_c1_s167_wdata;

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[0])) begin
    if (siderix_stream_iq == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_iq, $unsigned((|endpoint1_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_iq, $unsigned((|endpoint1_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[0])) begin
    if (siderix_stream_descriptors == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_descriptors, $unsigned((|endpoint0_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_descriptors, $unsigned((|endpoint0_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[0])) begin
    if (siderix_input_0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_0, $signed(endpoint2_input0_snapshot_observed), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_0, $signed(endpoint2_input0_snapshot_observed), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[0])) begin
    if (siderix_input_1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_1, $unsigned(endpoint2_input1_snapshot_observed), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_1, $unsigned(endpoint2_input1_snapshot_observed), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[0])) begin
    if (siderix_input_2 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_2, $unsigned(endpoint2_input2_snapshot_observed), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_2, $unsigned(endpoint2_input2_snapshot_observed), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((entry_commits[1] & direct_out_b34000001_c1_s80_use_e1_exclude_c1_s80))) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c1_p3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c1_p3_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((entry_commits[2] & lreg_b34000001_c1_s95_95))) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c2_p3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c2_p3_offer_credit), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)

// Local completion-value write enables
wire lreg_b34000001_c0_s104_104_wd = direct_out_b34000001_c0_s104_use_e0_exclude_c0_s104[0];
wire lreg_b34000001_c0_s151_151_wd = direct_out_b34000001_c0_s151_use_e0_exclude_c0_s151[0];
wire lreg_b34000001_c1_s110_110_wd = direct_out_b34000001_c1_s110_use_e1_exclude_c1_s110[0];

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (1'd0) begin
            if (!rst_n) begin
            end
        end
        if (rst_n) begin
            if (entry_r0_live) begin
            end
        end
    end
end

always @(posedge clk) begin
    if (rst_n && capture_b1_c0_s18_enable_source_issue) lreg_b34000001_c0_s18_18 <= direct_out_b34000001_c0_s18_use_e0_exclude_c0_s18;
    if (rst_n && capture_b1_c0_s22_enable_source_issue) lreg_b34000001_c0_s22_22 <= direct_out_b34000001_c0_s22_use_e0_exclude_c0_s22;
    if (rst_n && capture_b1_c0_s27_enable_source_issue) lreg_b34000001_c0_s27_27 <= direct_out_b34000001_c0_s27_use_e0_exclude_c0_s27;
    if (rst_n && capture_b1_c0_s34_enable_source_issue) lreg_b34000001_c0_s34_34 <= direct_out_b34000001_c0_s34_use_e0_exclude_c0_s34;
    if (rst_n && capture_b1_c0_s40_enable_source_issue) lreg_b34000001_c0_s40_40 <= direct_out_b34000001_c0_s40_use_e0_exclude_c0_s40;
    if (rst_n && capture_b1_c0_s41_enable_source_issue) lreg_b34000001_c0_s41_41 <= direct_out_b34000001_c0_s41_use_e0_exclude_c0_s41;
    if (rst_n && capture_b1_c0_s42_enable_source_issue) lreg_b34000001_c0_s42_42 <= direct_out_b34000001_c0_s42_use_e0_exclude_c0_s42;
    if (rst_n && capture_b1_c0_s50_enable_source_issue) lreg_b34000001_c0_s50_50 <= direct_out_b34000001_c0_s50_use_e0_exclude_c0_s50;
    if (rst_n && capture_b1_c0_s60_enable_source_issue) lreg_b34000001_c0_s60_60 <= direct_out_b34000001_c0_s60_use_e0_exclude_c0_s60;
    if (rst_n && capture_b1_c0_s63_enable_source_issue) lreg_b34000001_c0_s63_63 <= direct_out_b34000001_c0_s63_use_e0_exclude_c0_s63;
    if (rst_n && capture_b1_c0_s70_enable_source_issue) lreg_b34000001_c0_s70_70 <= direct_out_b34000001_c0_s70_use_e0_exclude_c0_s70;
    if (rst_n && capture_b1_c0_s72_enable_source_issue) lreg_b34000001_c0_s72_72 <= pipeline_b1_v4108_g0_read_e0_w1u;
    if (rst_n && capture_b1_c0_s74_enable_source_issue) lreg_b34000001_c0_s74_74 <= pipeline_b1_v4109_g0_read_e0_w1u;
    if (rst_n && capture_b1_c0_s77_enable_source_issue) lreg_b34000001_c0_s77_77 <= direct_out_b34000001_c0_s77_use_e0_exclude_c0_s77;
    if (rst_n && capture_b1_c0_s82_enable_source_issue) lreg_b34000001_c0_s82_82 <= direct_out_b34000001_c0_s82_use_e0_exclude_c0_s82;
    if (rst_n && capture_b1_c0_s85_enable_source_issue) lreg_b34000001_c0_s85_85 <= direct_out_b34000001_c0_s85_use_e0_exclude_c0_s85;
    if (rst_n && capture_b1_c0_s86_enable_source_issue) lreg_b34000001_c0_s86_86 <= direct_out_b34000001_c0_s86_use_e0_exclude_c0_s86;
    if (rst_n && capture_b1_c0_s87_enable_source_issue) lreg_b34000001_c0_s87_87 <= direct_out_b34000001_c0_s87_use_e0_exclude_c0_s87;
    if (rst_n && capture_b1_c0_s88_enable_source_issue) lreg_b34000001_c0_s88_88 <= direct_out_b34000001_c0_s88_use_e0_exclude_c0_s88;
    if (rst_n && capture_b1_c0_s89_enable_source_issue) lreg_b34000001_c0_s89_89 <= direct_out_b34000001_c0_s89_use_e0_exclude_c0_s89;
    if (rst_n && capture_b1_c0_s97_enable_source_issue) lreg_b34000001_c0_s97_97 <= direct_out_b34000001_c0_s97_use_e0_exclude_c0_s97;
    if (rst_n && capture_b1_c0_s101_enable_source_issue) lreg_b34000001_c0_s101_101 <= direct_out_b34000001_c0_s101_use_e0_exclude_c0_s101;
    if (rst_n && capture_b1_c0_s103_enable_source_issue) lreg_b34000001_c0_s103_103 <= direct_out_b34000001_c0_s103_use_e0_exclude_c0_s103;
    if (rst_n && capture_b1_c0_s104_enable_source_issue) lreg_b34000001_c0_s104_104 <= lreg_b34000001_c0_s104_104_wd;
    if (rst_n && capture_b1_c0_s105_enable_source_issue) lreg_b34000001_c0_s105_105 <= direct_out_b34000001_c0_s105_use_e0_exclude_c0_s105;
    if (rst_n && capture_b1_c0_s106_enable_source_issue) lreg_b34000001_c0_s106_106 <= direct_out_b34000001_c0_s106_use_e0_exclude_c0_s106;
    if (rst_n && capture_b1_c0_s108_enable_source_issue) lreg_b34000001_c0_s108_108 <= direct_out_b34000001_c0_s108_use_e0_exclude_c0_s108;
    if (rst_n && capture_b1_c0_s109_enable_source_issue) lreg_b34000001_c0_s109_109 <= direct_out_b34000001_c0_s109_use_e0_exclude_c0_s109;
    if (rst_n && capture_b1_c0_s114_enable_source_issue) lreg_b34000001_c0_s114_114 <= direct_out_b34000001_c0_s114_use_e0_exclude_c0_s114;
    if (rst_n && capture_b1_c0_s115_enable_source_issue) lreg_b34000001_c0_s115_115 <= direct_out_b34000001_c0_s115_use_e0_exclude_c0_s115;
    if (rst_n && capture_b1_c0_s116_enable_source_issue) lreg_b34000001_c0_s116_116 <= direct_out_b34000001_c0_s116_use_e0_exclude_c0_s116;
    if (rst_n && capture_b1_c0_s117_enable_source_issue) lreg_b34000001_c0_s117_117 <= direct_out_b34000001_c0_s117_use_e0_exclude_c0_s117;
    if (rst_n && capture_b1_c0_s120_enable_source_issue) lreg_b34000001_c0_s120_120 <= direct_out_b34000001_c0_s120_use_e0_exclude_c0_s120;
    if (rst_n && capture_b1_c0_s126_enable_source_issue) lreg_b34000001_c0_s126_126 <= direct_out_b34000001_c0_s126_use_e0_exclude_c0_s126;
    if (rst_n && capture_b1_c0_s128_enable_source_issue) lreg_b34000001_c0_s128_128 <= direct_out_b34000001_c0_s128_use_e0_exclude_c0_s128;
    if (rst_n && capture_b1_c0_s132_enable_source_issue) lreg_b34000001_c0_s132_132 <= direct_out_b34000001_c0_s132_use_e0_exclude_c0_s132;
    if (rst_n && capture_b1_c0_s134_enable_source_issue) lreg_b34000001_c0_s134_134 <= direct_out_b34000001_c0_s134_use_e0_exclude_c0_s134;
    if (rst_n && capture_b1_c0_s135_enable_source_issue) lreg_b34000001_c0_s135_135 <= direct_out_b34000001_c0_s135_use_e0_exclude_c0_s135;
    if (rst_n && capture_b1_c0_s136_enable_source_issue) lreg_b34000001_c0_s136_136 <= direct_out_b34000001_c0_s136_use_e0_exclude_c0_s136;
    if (rst_n && capture_b1_c0_s138_enable_source_issue) lreg_b34000001_c0_s138_138 <= direct_out_b34000001_c0_s138_use_e0_exclude_c0_s138;
    if (rst_n && capture_b1_c0_s142_enable_source_issue) lreg_b34000001_c0_s142_142 <= direct_out_b34000001_c0_s142_use_e0_exclude_c0_s142;
    if (rst_n && capture_b1_c0_s143_enable_source_issue) lreg_b34000001_c0_s143_143 <= direct_out_b34000001_c0_s143_use_e0_exclude_c0_s143;
    if (rst_n && capture_b1_c0_s147_enable_source_issue) lreg_b34000001_c0_s147_147 <= direct_out_b34000001_c0_s147_use_e0_exclude_c0_s147;
    if (rst_n && capture_b1_c0_s148_enable_source_issue) lreg_b34000001_c0_s148_148 <= direct_out_b34000001_c0_s148_use_e0_exclude_c0_s148;
    if (rst_n && capture_b1_c0_s149_enable_source_issue) lreg_b34000001_c0_s149_149 <= direct_out_b34000001_c0_s149_use_e0_exclude_c0_s149;
    if (rst_n && capture_b1_c0_s151_enable_source_issue) lreg_b34000001_c0_s151_151 <= lreg_b34000001_c0_s151_151_wd;
    if (rst_n && capture_b1_c0_s152_enable_source_issue) lreg_b34000001_c0_s152_152 <= direct_out_b34000001_c0_s152_use_e0_exclude_c0_s152;
    if (rst_n && capture_b1_c0_s153_enable_source_issue) lreg_b34000001_c0_s153_153 <= direct_out_b34000001_c0_s153_use_e0_exclude_c0_s153;
    if (rst_n && capture_b1_c0_s157_enable_source_issue) lreg_b34000001_c0_s157_157 <= direct_out_b34000001_c0_s157_use_e0_exclude_c0_s157;
    if (rst_n && capture_b1_c0_s159_enable_source_issue) lreg_b34000001_c0_s159_159 <= direct_out_b34000001_c0_s159_use_e0_exclude_c0_s159;
    if (rst_n && capture_b1_c0_s165_enable_source_issue) lreg_b34000001_c0_s165_165 <= direct_out_b34000001_c0_s165_use_e0_exclude_c0_s165;
    if (rst_n && capture_b1_c0_s167_enable_source_issue) lreg_b34000001_c0_s167_167 <= direct_out_b34000001_c0_s167_use_e0_exclude_c0_s167;
    if (rst_n && capture_b1_c0_s170_enable_source_issue) lreg_b34000001_c0_s170_170 <= direct_out_b34000001_c0_s170_use_e0_exclude_c0_s170;
    if (rst_n && capture_b1_c0_s193_enable_source_issue) lreg_b34000001_c0_s193_193 <= direct_out_b34000001_c0_s193_use_e0_exclude_c0_s193;
    if (rst_n && capture_b1_c0_s194_enable_source_issue) lreg_b34000001_c0_s194_194 <= direct_out_b34000001_c0_s194_use_e0_exclude_c0_s194;
    if (rst_n && capture_b1_c0_s195_enable_source_issue) lreg_b34000001_c0_s195_195 <= direct_out_b34000001_c0_s195_use_e0_exclude_c0_s195;
    if (rst_n && capture_b1_c0_s196_enable_source_issue) lreg_b34000001_c0_s196_196 <= direct_out_b34000001_c0_s196_use_e0_exclude_c0_s196;
    if (rst_n && capture_b1_c0_s198_enable_source_issue) lreg_b34000001_c0_s198_198 <= direct_out_b34000001_c0_s198_use_e0_exclude_c0_s198;
    if (rst_n && capture_b1_c0_s199_enable_source_issue) lreg_b34000001_c0_s199_199 <= direct_out_b34000001_c0_s199_use_e0_exclude_c0_s199;
    if (rst_n && capture_b1_c0_s202_enable_source_issue) lreg_b34000001_c0_s202_202 <= direct_out_b34000001_c0_s202_use_e0_exclude_c0_s202;
    if (rst_n && capture_b1_c0_s213_enable_source_issue) lreg_b34000001_c0_s213_213 <= direct_out_b34000001_c0_s213_use_e0_exclude_c0_s213;
    if (rst_n && capture_b1_c0_s214_enable_source_issue) lreg_b34000001_c0_s214_214 <= direct_out_b34000001_c0_s214_use_e0_exclude_c0_s214;
    if (rst_n && capture_b1_c0_s215_enable_source_issue) lreg_b34000001_c0_s215_215 <= direct_out_b34000001_c0_s215_use_e0_exclude_c0_s215;
    if (rst_n && capture_b1_c0_s216_enable_source_issue) lreg_b34000001_c0_s216_216 <= direct_out_b34000001_c0_s216_use_e0_exclude_c0_s216;
    if (rst_n && capture_b1_c0_s217_enable_source_issue) lreg_b34000001_c0_s217_217 <= direct_out_b34000001_c0_s217_use_e0_exclude_c0_s217;
    if (rst_n && capture_b1_c1_s26_enable_source_issue) lreg_b34000001_c1_s26_26 <= direct_out_b34000001_c1_s26_use_e1_exclude_c1_s26;
    if (rst_n && capture_b1_c1_s75_enable_source_issue) lreg_b34000001_c1_s75_75 <= direct_out_b34000001_c1_s75_use_e1_exclude_c1_s75;
    if (rst_n && capture_b1_c1_s95_enable_source_issue) lreg_b34000001_c1_s95_95 <= direct_out_b34000001_c1_s95_use_e1_exclude_c1_s95;
    if (rst_n && capture_b1_c1_s96_enable_source_issue) lreg_b34000001_c1_s96_96 <= direct_out_b34000001_c1_s96_use_e1_exclude_c1_s96;
    if (rst_n && capture_b1_c1_s106_enable_source_issue) lreg_b34000001_c1_s106_106 <= direct_out_b34000001_c1_s106_use_e1_exclude_c1_s106;
    if (rst_n && capture_b1_c1_s110_enable_source_issue) lreg_b34000001_c1_s110_110 <= lreg_b34000001_c1_s110_110_wd;
    if (rst_n && capture_b1_c1_s118_enable_source_issue) lreg_b34000001_c1_s118_118 <= direct_out_b34000001_c1_s118_use_e1_exclude_c1_s118;
    if (rst_n && capture_b1_c1_s123_enable_source_issue) lreg_b34000001_c1_s123_123 <= direct_out_b34000001_c1_s123_use_e1_exclude_c1_s123;
    if (rst_n && capture_b1_c1_s124_enable_source_issue) lreg_b34000001_c1_s124_124 <= direct_out_b34000001_c1_s124_use_e1_exclude_c1_s124;
    if (rst_n && capture_b1_c1_s125_enable_source_issue) lreg_b34000001_c1_s125_125 <= direct_out_b34000001_c1_s125_use_e1_exclude_c1_s125;
    if (rst_n && capture_b1_c1_s126_enable_source_issue) lreg_b34000001_c1_s126_126 <= direct_out_b34000001_c1_s117_use_e1_exclude_c1_s117;
end

endmodule
