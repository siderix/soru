// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Operator 1000000028 owned by source function `nr_oru`; selected variant 0 has a dynamic completion boundary.
module siderix_kernel__rx_radio_f28_component_f0_op1000000028 (
    input clk,
    input rst_n,
    input start,
    output done,
    output ret,
    output ready,
    input [31:0] endpoint_arg0,
    input [31:0] time_count_arg8,
    input time_valid_arg9,
    input radio_armed_arg10,
    output stream_pin_endpoint0_available,
    output stream_pin_endpoint0_handshake,
    output stream_pin_endpoint0_consume,
    output stream_pin_endpoint0_drained,
    output stream_pin_endpoint0_valid,
    output stream_pin_endpoint0_ready,
    input stream_pin_endpoint0_peer,
    output [23:0] stream_pin_endpoint0_field0,
    output [23:0] stream_pin_endpoint0_field1,
    output stream_pin_endpoint0_field2,
    input [23:0] stream_pin_endpoint0_ingress0,
    input [23:0] stream_pin_endpoint0_ingress1,
    input stream_pin_endpoint0_ingress2,
    output stream_pin_endpoint0_opportunity_complete,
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
    output [31:0] stream_pin_endpoint2_field8,
    output [31:0] stream_pin_endpoint2_field9,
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
    output stream_pin_endpoint5_available,
    output stream_pin_endpoint5_handshake,
    output stream_pin_endpoint5_consume,
    output stream_pin_endpoint5_drained,
    output stream_pin_endpoint5_valid,
    output stream_pin_endpoint5_ready,
    input stream_pin_endpoint5_peer,
    output [7:0] stream_pin_endpoint5_field0,
    input [7:0] stream_pin_endpoint5_ingress0,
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
    output [23:0] stream_pin_endpoint4_field0,
    output [23:0] stream_pin_endpoint4_field1,
    output [23:0] stream_pin_endpoint4_field2,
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
    input stream_pin_endpoint6_available_next,
    output stream_pin_endpoint6_reserved_next,
    output stream_pin_endpoint6_quota_next,
    output [31:0] stream_pin_endpoint6_field0,
    output [31:0] stream_pin_endpoint6_field1,
    output [31:0] stream_pin_endpoint6_field2,
    output [31:0] stream_pin_endpoint6_field3,
    output [31:0] stream_pin_endpoint6_field4,
    output [31:0] stream_pin_endpoint6_field5,
    output [31:0] stream_pin_endpoint6_field6,
    output [31:0] stream_pin_endpoint6_field7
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
    string siderix_input_3;
    `endif
    `ifdef SIDERIX_OBSERVE
    string siderix_stream_rx;
    string siderix_stream_config;
    string siderix_stream_descriptors;
    string siderix_stream_symbols;
    string siderix_stream_transfers;
    string siderix_stream_released;
    string siderix_stream_events;
    `endif
    // M14 kernel interface contract:
//   param `endpoint` (in, scalar [32 bits], axilite subordinate id=`control`, offset=0x18 (stub))
//   param `rx` (in, stream [49b, 3 field(s), 7B storage], axis, data=48b) → stream `rx`
//   param `config` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `config`
//   param `descriptors` (in, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `descriptors`
//   param `symbols` (out, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `symbols`
//   param `transfers` (out, stream [72b, 3 field(s), 9B storage], axis, data=72b) → stream `transfers`
//   param `released` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `released`
//   param `events` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `events`
//   param `time_count` (in, scalar [32 bits], axilite subordinate id=`control`, offset=0x20 (stub))
//   param `time_valid` (in, scalar [1 bits], axilite subordinate id=`control`, offset=0x28 (stub))
//   param `radio_armed` (in, scalar [1 bits], axilite subordinate id=`control`, offset=0x30 (stub))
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
reg stream_capture_b1_c0_p0_full_r0 = 1'd0;
reg endpoint0_publication_phase = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg input_home_p2_count = 1'd0;
reg [31:0] input_home_p2_f0_r0 = 32'd0;
reg [31:0] input_home_p2_f1_r0 = 32'd0;
reg [31:0] input_home_p2_f2_r0 = 32'd0;
reg [31:0] input_home_p2_f3_r0 = 32'd0;
reg [31:0] input_home_p2_f4_r0 = 32'd0;
reg [31:0] input_home_p2_f5_r0 = 32'd0;
reg [31:0] input_home_p2_f6_r0 = 32'd0;
reg [31:0] input_home_p2_f7_r0 = 32'd0;
reg [31:0] input_home_p2_f8_r0 = 32'd0;
reg [31:0] input_home_p2_f9_r0 = 32'd0;
reg endpoint2_ready_q = 1'd0;
reg input_capture_p5_owner_q = 1'd0;
reg endpoint5_ready_q = 1'd0;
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
reg [31:0] pipeline_b1_v4108_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4109_g0_q = 32'd0;
reg [3:0] pipeline_b1_v4110_g0_q = 4'd0;
reg pipeline_b1_v4111_g0_q = 1'd0;
reg [3:0] pipeline_b1_v4112_g0_q = 4'd0;
reg [31:0] pipeline_b1_v4113_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4114_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4115_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4116_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4117_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4118_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4119_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4120_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4121_g0_q = 32'd0;
reg pipeline_b1_v4122_g0_q = 1'd0;
reg pipeline_b1_v4123_g0_q = 1'd0;
reg pipeline_b1_v4124_g0_q = 1'd0;
reg pipeline_b1_v4125_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4126_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4127_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4128_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4129_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4130_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4131_g0_q = 32'd0;
reg [3:0] pipeline_b1_v4132_g0_q = 4'd0;
reg [3:0] pipeline_b1_v4133_g0_q = 4'd0;
reg [31:0] pipeline_b1_v4134_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4135_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4136_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4137_g0_q = 16'd0;
reg pipeline_b1_v4138_g0_q = 1'd0;
reg pipeline_b1_v4139_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4140_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4141_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4142_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4143_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4144_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4145_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4146_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4147_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4148_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4149_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4150_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4151_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4152_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4153_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4154_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4155_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4156_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4157_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4158_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4159_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4160_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4161_g0_q = 32'd0;
reg pipeline_b1_v4162_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4163_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4164_g0_q = 32'd2;
reg [31:0] pipeline_b1_v4165_g0_q = 32'd2;
reg [31:0] pipeline_b1_v4166_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4167_g0_q = 32'd0;
reg [8:0] pipeline_b1_v4168_g0_q = 9'd0;
reg [31:0] pipeline_b1_v4169_g0_q = 32'd0;
reg pipeline_b1_v4170_g0_q = 1'd0;
reg pipeline_b1_v4171_g0_q = 1'd0;
reg pipeline_b1_v4172_g0_q = 1'd0;
reg pipeline_b1_v4173_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4174_g0_q = 32'd0;
reg [8:0] pipeline_b1_v4175_g0_q = 9'd0;
reg [31:0] pipeline_b1_v4176_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4177_g0_q = 32'd0;
reg [8:0] pipeline_b1_v4178_g0_q = 9'd0;
reg [31:0] pipeline_b1_v4179_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4284_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4285_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4286_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4287_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4288_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4289_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4290_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4291_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4292_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4293_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4294_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4295_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4296_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4297_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4298_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4299_g0_q = 32'd0;
reg [16:0] pipeline_b1_v4300_g0_q = 17'd0;
reg pipeline_b1_v4301_g0_q = 1'd0;
reg [16:0] pipeline_b1_v4302_g0_q = 17'd0;
reg [31:0] pipeline_b1_v4538_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4694_g0_q = 32'd0;
reg [31:0] endpoint0_input1_snapshot = 32'd0;
reg endpoint0_input2_snapshot = 1'd0;
reg endpoint0_input3_snapshot = 1'd0;
wire pipeline_b1_v4170_g0_read_e0_w1u = pipeline_b1_v4170_g0_q;
wire direct_out_b23000001_c0_s18_use_e0_exclude_c0_s18 = (!pipeline_b1_v4170_g0_read_e0_w1u);
wire pipeline_b1_v4170_g0_read_e1_w1u = pipeline_b1_v4170_g0_q;
wire pipeline_b1_v4171_g0_read_e1_w1u = pipeline_b1_v4171_g0_q;
wire [31:0] pipeline_b1_v4134_g0_read_e1_w32s = pipeline_b1_v4134_g0_q;
wire [31:0] direct_out_b23000001_c1_s96_use_e1_exclude_c1_s96;
wire direct_out_b23000001_c1_s98_use_e1_exclude_c1_s98 = ($signed(32'd4294967295) < $signed(direct_out_b23000001_c1_s96_use_e1_exclude_c1_s96));
wire direct_out_b23000001_c1_s99_use_e1_exclude_c1_s99;
wire direct_out_b23000001_c1_s100_use_e1_exclude_c1_s100 = (direct_out_b23000001_c1_s98_use_e1_exclude_c1_s98 | direct_out_b23000001_c1_s99_use_e1_exclude_c1_s99);
wire direct_out_b23000001_c1_s103_use_e1_exclude_c1_s103 = (pipeline_b1_v4171_g0_read_e1_w1u | direct_out_b23000001_c1_s100_use_e1_exclude_c1_s100);
wire direct_out_b23000001_c1_s104_use_e1_exclude_c1_s104;
wire direct_out_b23000001_c1_s108_use_e1_exclude_c1_s108 = (pipeline_b1_v4170_g0_read_e1_w1u | direct_out_b23000001_c1_s104_use_e1_exclude_c1_s104);
wire [31:0] pipeline_b1_v4135_g0_read_e1_w32s = pipeline_b1_v4135_g0_q;
wire [31:0] direct_out_b23000001_c1_s95_use_e1_exclude_c1_s95;
wire direct_out_b23000001_c1_s97_use_e1_exclude_c1_s97 = ($signed(32'd4294967295) < $signed(direct_out_b23000001_c1_s95_use_e1_exclude_c1_s95));
wire direct_out_b23000001_c1_s101_use_e1_exclude_c1_s101;
wire direct_out_b23000001_c1_s102_use_e1_exclude_c1_s102 = (direct_out_b23000001_c1_s97_use_e1_exclude_c1_s97 | direct_out_b23000001_c1_s101_use_e1_exclude_c1_s101);
wire direct_out_b23000001_c1_s105_use_e1_exclude_c1_s105 = (pipeline_b1_v4171_g0_read_e1_w1u | direct_out_b23000001_c1_s102_use_e1_exclude_c1_s102);
wire direct_out_b23000001_c1_s106_use_e1_exclude_c1_s106;
wire direct_out_b23000001_c1_s107_use_e1_exclude_c1_s107;
wire direct_out_b23000001_c1_s109_use_e1_exclude_c1_s109 = (direct_out_b23000001_c1_s108_use_e1_exclude_c1_s108 | direct_out_b23000001_c1_s107_use_e1_exclude_c1_s107);
wire direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110;
wire entry_stream_request_i237_r0;
wire direct_out_b23000001_c2_s55_use_e2_exclude_c2_s55;
wire pipeline_b1_v4111_g0_read_e1_w1u = pipeline_b1_v4111_g0_q;
wire direct_out_b23000001_c1_s163_use_e1_exclude_c1_s163;
wire direct_out_b23000001_c1_s290_use_e1_exclude_c1_s290 = (pipeline_b1_v4111_g0_read_e1_w1u & direct_out_b23000001_c1_s163_use_e1_exclude_c1_s163);
wire direct_out_b23000001_c1_s54_use_e1_exclude_c1_s54 = (!pipeline_b1_v4111_g0_read_e1_w1u);
wire [31:0] pipeline_b1_v4106_g0_read_e1_w32s = pipeline_b1_v4106_g0_q;
wire direct_out_b23000001_c1_s55_use_e1_exclude_c1_s55 = (|pipeline_b1_v4106_g0_read_e1_w32s);
wire direct_out_b23000001_c1_s56_use_e1_exclude_c1_s56 = (direct_out_b23000001_c1_s54_use_e1_exclude_c1_s54 & direct_out_b23000001_c1_s55_use_e1_exclude_c1_s55);
wire direct_out_b23000001_c1_s168_use_e1_exclude_c1_s168;
wire direct_out_b23000001_c1_s188_use_e1_exclude_c1_s188 = (direct_out_b23000001_c1_s56_use_e1_exclude_c1_s56 & direct_out_b23000001_c1_s168_use_e1_exclude_c1_s168);
wire [31:0] pipeline_b1_v4103_g0_read_e1_w32s = pipeline_b1_v4103_g0_q;
wire direct_out_b23000001_c1_s24_use_e1_exclude_c1_s24 = (|pipeline_b1_v4103_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4102_g0_read_e1_w32s = pipeline_b1_v4102_g0_q;
wire [31:0] pipeline_b1_v4101_g0_read_e1_w32s = pipeline_b1_v4101_g0_q;
wire [31:0] pipeline_b1_v4100_g0_read_e1_w32s = pipeline_b1_v4100_g0_q;
wire [31:0] direct_out_b23000001_c1_s0_use_e1_exclude_c1_s0 = ({{31{1'b0}}, pipeline_b1_v4111_g0_read_e1_w1u} | pipeline_b1_v4106_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s1_use_e1_exclude_c1_s1 = (pipeline_b1_v4100_g0_read_e1_w32s | direct_out_b23000001_c1_s0_use_e1_exclude_c1_s0);
wire [31:0] direct_out_b23000001_c1_s2_use_e1_exclude_c1_s2 = (pipeline_b1_v4101_g0_read_e1_w32s | direct_out_b23000001_c1_s1_use_e1_exclude_c1_s1);
wire [31:0] direct_out_b23000001_c1_s3_use_e1_exclude_c1_s3 = (pipeline_b1_v4102_g0_read_e1_w32s | direct_out_b23000001_c1_s2_use_e1_exclude_c1_s2);
wire direct_out_b23000001_c1_s17_use_e1_exclude_c1_s17 = (!(|direct_out_b23000001_c1_s3_use_e1_exclude_c1_s3));
wire direct_out_b23000001_c1_s25_use_e1_exclude_c1_s25 = (direct_out_b23000001_c1_s24_use_e1_exclude_c1_s24 & direct_out_b23000001_c1_s17_use_e1_exclude_c1_s17);
wire [31:0] pipeline_b1_v4104_g0_read_e1_w32s = pipeline_b1_v4104_g0_q;
wire direct_out_b23000001_c1_s12_use_e1_exclude_c1_s12 = (|pipeline_b1_v4104_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s4_use_e1_exclude_c1_s4 = (pipeline_b1_v4103_g0_read_e1_w32s | direct_out_b23000001_c1_s3_use_e1_exclude_c1_s3);
wire direct_out_b23000001_c1_s7_use_e1_exclude_c1_s7 = (!(|direct_out_b23000001_c1_s4_use_e1_exclude_c1_s4));
wire direct_out_b23000001_c1_s13_use_e1_exclude_c1_s13 = (direct_out_b23000001_c1_s12_use_e1_exclude_c1_s12 & direct_out_b23000001_c1_s7_use_e1_exclude_c1_s7);
wire [31:0] pipeline_b1_v4105_g0_read_e1_w32s = pipeline_b1_v4105_g0_q;
wire direct_out_b23000001_c1_s10_use_e1_exclude_c1_s10 = (|pipeline_b1_v4105_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s5_use_e1_exclude_c1_s5 = (pipeline_b1_v4104_g0_read_e1_w32s | direct_out_b23000001_c1_s4_use_e1_exclude_c1_s4);
wire direct_out_b23000001_c1_s6_use_e1_exclude_c1_s6 = (!(|direct_out_b23000001_c1_s5_use_e1_exclude_c1_s5));
wire direct_out_b23000001_c1_s11_use_e1_exclude_c1_s11 = (direct_out_b23000001_c1_s10_use_e1_exclude_c1_s10 & direct_out_b23000001_c1_s6_use_e1_exclude_c1_s6);
wire direct_out_b23000001_c1_s16_use_e1_exclude_c1_s16 = (direct_out_b23000001_c1_s13_use_e1_exclude_c1_s13 | direct_out_b23000001_c1_s11_use_e1_exclude_c1_s11);
wire direct_out_b23000001_c1_s28_use_e1_exclude_c1_s28 = (direct_out_b23000001_c1_s25_use_e1_exclude_c1_s25 | direct_out_b23000001_c1_s16_use_e1_exclude_c1_s16);
wire direct_out_b23000001_c1_s18_use_e1_exclude_c1_s18 = (|pipeline_b1_v4101_g0_read_e1_w32s);
wire direct_out_b23000001_c1_s9_use_e1_exclude_c1_s9 = (!(|direct_out_b23000001_c1_s1_use_e1_exclude_c1_s1));
wire direct_out_b23000001_c1_s19_use_e1_exclude_c1_s19 = (direct_out_b23000001_c1_s18_use_e1_exclude_c1_s18 & direct_out_b23000001_c1_s9_use_e1_exclude_c1_s9);
wire direct_out_b23000001_c1_s14_use_e1_exclude_c1_s14 = (|pipeline_b1_v4102_g0_read_e1_w32s);
wire direct_out_b23000001_c1_s8_use_e1_exclude_c1_s8 = (!(|direct_out_b23000001_c1_s2_use_e1_exclude_c1_s2));
wire direct_out_b23000001_c1_s15_use_e1_exclude_c1_s15 = (direct_out_b23000001_c1_s14_use_e1_exclude_c1_s14 & direct_out_b23000001_c1_s8_use_e1_exclude_c1_s8);
wire direct_out_b23000001_c1_s21_use_e1_exclude_c1_s21 = (direct_out_b23000001_c1_s19_use_e1_exclude_c1_s19 | direct_out_b23000001_c1_s15_use_e1_exclude_c1_s15);
wire direct_out_b23000001_c1_s40_use_e1_exclude_c1_s40 = (|pipeline_b1_v4100_g0_read_e1_w32s);
wire direct_out_b23000001_c1_s36_use_e1_exclude_c1_s36 = (!(|direct_out_b23000001_c1_s0_use_e1_exclude_c1_s0));
wire direct_out_b23000001_c1_s41_use_e1_exclude_c1_s41 = (direct_out_b23000001_c1_s40_use_e1_exclude_c1_s40 & direct_out_b23000001_c1_s36_use_e1_exclude_c1_s36);
wire direct_out_b23000001_c1_s46_use_e1_exclude_c1_s46 = (direct_out_b23000001_c1_s21_use_e1_exclude_c1_s21 | direct_out_b23000001_c1_s41_use_e1_exclude_c1_s41);
wire direct_out_b23000001_c1_s51_use_e1_exclude_c1_s51 = (direct_out_b23000001_c1_s28_use_e1_exclude_c1_s28 | direct_out_b23000001_c1_s46_use_e1_exclude_c1_s46);
wire direct_out_b23000001_c1_s167_use_e1_exclude_c1_s167;
wire direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189 = (direct_out_b23000001_c1_s51_use_e1_exclude_c1_s51 & direct_out_b23000001_c1_s167_use_e1_exclude_c1_s167);
wire entry_admission_first = entry_admission_first_q;
wire entry_r0_admit;
wire entry_phase_next_use_e0 = (($unsigned(entry_phase_q) == $unsigned(1'd1)) ? 1'd0 : (entry_phase_q + 1'd1));
wire entry_r0_live = entry_r0_token_q;
wire entry_r0_c1_active = (entry_r0_live & (($unsigned(entry_phase_q) == $unsigned(1'd1)) & (((entry_step >> 2'd0) & 1'b1) != 1'b0)));
wire entry_r0_c2_active = (entry_r0_live & ((!entry_phase_q) & (((entry_step >> 2'd0) & 1'b1) != 1'b0)));
wire entry_r0_c3_active = (entry_r0_live & (($unsigned(entry_phase_q) == $unsigned(1'd1)) & (((entry_step >> 2'd1) & 1'b1) != 1'b0)));
wire entry_r0_c4_active = (entry_r0_live & ((!entry_phase_q) & (((entry_step >> 2'd1) & 1'b1) != 1'b0)));
wire entry_c0_execute = (entry_r0_live & (!entry_phase_q));
wire entry_r0_c0_selected = (entry_r0_admit & entry_r0_live);
wire entry_c1_execute = (entry_r0_live & ($unsigned(entry_phase_q) == $unsigned(1'd1)));
wire entry_r0_c1_selected = (entry_r0_c1_active & entry_r0_live);
wire entry_r0_c2_selected = (entry_r0_c2_active & entry_r0_live);
wire entry_r0_c3_selected = (entry_r0_c3_active & entry_r0_live);
wire entry_r0_c4_selected = (entry_r0_c4_active & entry_r0_live);
wire entry_r0_c1_commit = (rst_n & entry_r0_c1_selected);
wire entry_r0_c2_commit = (rst_n & entry_r0_c2_selected);
wire entry_r0_c3_commit = (rst_n & entry_r0_c3_selected);
wire entry_r0_c4_commit = (rst_n & entry_r0_c4_selected);
wire [4:0] entry_commits = {entry_r0_c4_commit, entry_r0_c3_commit, entry_r0_c2_commit, entry_r0_c1_commit, entry_r0_c0_selected};
wire [3:0] pipeline_b1_v4164_g0_read_e0_w4s = pipeline_b1_v4164_g0_q;
wire [3:0] pipeline_b1_v4165_g0_read_e0_w4s = pipeline_b1_v4165_g0_q;
wire [7:0] pipeline_b1_v4164_g0_read_e0_w8s = pipeline_b1_v4164_g0_q;
wire [7:0] direct_out_b23000001_c0_s2_use_e0_exclude_c0_s2 = (pipeline_b1_v4164_g0_read_e0_w8s & 8'd224);
wire [7:0] pipeline_b1_v4165_g0_read_e0_w8s = pipeline_b1_v4165_g0_q;
wire [7:0] direct_out_b23000001_c0_s3_use_e0_exclude_c0_s3 = (pipeline_b1_v4165_g0_read_e0_w8s & 8'd224);
wire [4:0] direct_out_b23000001_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, pipeline_b1_v4164_g0_read_e0_w4s} + 5'd28);
wire [4:0] direct_out_b23000001_c0_s5_use_e0_exclude_c0_s5 = ({{1{1'b0}}, pipeline_b1_v4165_g0_read_e0_w4s} + 5'd28);
wire direct_out_b23000001_c0_s6_use_e0_exclude_c0_s6 = ($unsigned(32'd95) < $unsigned({{24{1'b0}}, direct_out_b23000001_c0_s2_use_e0_exclude_c0_s2}));
wire [31:0] pipeline_b1_v4176_g0_read_e0_w32s = pipeline_b1_v4176_g0_q;
wire direct_out_b23000001_c0_s7_use_e0_exclude_c0_s7 = ($unsigned(32'd65535) < $unsigned(pipeline_b1_v4176_g0_read_e0_w32s));
wire [31:0] direct_out_b23000001_c0_s8_use_e0_exclude_c0_s8 = ({{31{1'b0}}, direct_out_b23000001_c0_s7_use_e0_exclude_c0_s7} | {{31{1'b0}}, direct_out_b23000001_c0_s6_use_e0_exclude_c0_s6});
wire direct_out_b23000001_c0_s9_use_e0_exclude_c0_s9 = ($unsigned({{27{(($signed(direct_out_b23000001_c0_s4_use_e0_exclude_c0_s4) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b23000001_c0_s4_use_e0_exclude_c0_s4}) < $unsigned(32'd4294967293));
wire direct_out_b23000001_c0_s10_use_e0_exclude_c0_s10 = ($unsigned(32'd95) < $unsigned({{24{1'b0}}, direct_out_b23000001_c0_s3_use_e0_exclude_c0_s3}));
wire direct_out_b23000001_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b23000001_c0_s8_use_e0_exclude_c0_s8[0] | direct_out_b23000001_c0_s9_use_e0_exclude_c0_s9);
wire [31:0] pipeline_b1_v4179_g0_read_e0_w32s = pipeline_b1_v4179_g0_q;
wire direct_out_b23000001_c0_s12_use_e0_exclude_c0_s12 = ($unsigned(32'd65535) < $unsigned(pipeline_b1_v4179_g0_read_e0_w32s));
wire [31:0] direct_out_b23000001_c0_s13_use_e0_exclude_c0_s13 = ({{31{1'b0}}, direct_out_b23000001_c0_s12_use_e0_exclude_c0_s12} | {{31{1'b0}}, direct_out_b23000001_c0_s10_use_e0_exclude_c0_s10});
wire direct_out_b23000001_c0_s14_use_e0_exclude_c0_s14 = ($unsigned({{27{(($signed(direct_out_b23000001_c0_s5_use_e0_exclude_c0_s5) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b23000001_c0_s5_use_e0_exclude_c0_s5}) < $unsigned(32'd4294967293));
wire direct_out_b23000001_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b23000001_c0_s13_use_e0_exclude_c0_s13[0] | direct_out_b23000001_c0_s14_use_e0_exclude_c0_s14);
wire pipeline_b1_v4138_g0_read_e0_w1u = pipeline_b1_v4138_g0_q;
wire pipeline_b1_v4139_g0_read_e0_w1u = pipeline_b1_v4139_g0_q;
wire pipeline_b1_v4125_g0_read_e0_w1u = pipeline_b1_v4125_g0_q;
wire pipeline_b1_v4124_g0_read_e0_w1u = pipeline_b1_v4124_g0_q;
wire direct_out_b23000001_c0_s19_use_e0_exclude_c0_s19 = (pipeline_b1_v4125_g0_read_e0_w1u & pipeline_b1_v4124_g0_read_e0_w1u);
wire direct_out_b23000001_c0_s21_use_e0_exclude_c0_s21 = (!direct_out_b23000001_c0_s19_use_e0_exclude_c0_s19);
wire [31:0] pipeline_b1_v4121_g0_read_e0_w32s = pipeline_b1_v4121_g0_q;
wire [15:0] pipeline_b1_v4137_g0_read_e0_w16u = pipeline_b1_v4137_g0_q;
wire direct_out_b23000001_c0_s23_use_e0_exclude_c0_s23 = (!($unsigned(pipeline_b1_v4121_g0_read_e0_w32s) < $unsigned({{16{1'b0}}, pipeline_b1_v4137_g0_read_e0_w16u})));
wire pipeline_b1_v4123_g0_read_e0_w1u = pipeline_b1_v4123_g0_q;
wire direct_out_b23000001_c0_s24_use_e0_exclude_c0_s24 = (pipeline_b1_v4139_g0_read_e0_w1u | pipeline_b1_v4123_g0_read_e0_w1u);
wire direct_out_b23000001_c0_s26_use_e0_exclude_c0_s26 = (!direct_out_b23000001_c0_s24_use_e0_exclude_c0_s24);
wire [31:0] pipeline_b1_v4120_g0_read_e0_w32s = pipeline_b1_v4120_g0_q;
wire [15:0] pipeline_b1_v4136_g0_read_e0_w16u = pipeline_b1_v4136_g0_q;
wire direct_out_b23000001_c0_s28_use_e0_exclude_c0_s28 = (!($unsigned(pipeline_b1_v4120_g0_read_e0_w32s) < $unsigned({{16{1'b0}}, pipeline_b1_v4136_g0_read_e0_w16u})));
wire pipeline_b1_v4162_g0_read_e0_w1u = pipeline_b1_v4162_g0_q;
wire pipeline_b1_v4172_g0_read_e0_w1u = pipeline_b1_v4172_g0_q;
wire direct_out_b23000001_c0_s29_use_e0_exclude_c0_s29 = (pipeline_b1_v4162_g0_read_e0_w1u & pipeline_b1_v4172_g0_read_e0_w1u);
wire direct_out_b23000001_c0_s30_use_e0_exclude_c0_s30 = (!pipeline_b1_v4172_g0_read_e0_w1u);
wire direct_out_b23000001_c0_s31_use_e0_exclude_c0_s31 = (!direct_out_b23000001_c0_s29_use_e0_exclude_c0_s29);
wire pipeline_b1_v4122_g0_read_e0_w1u = pipeline_b1_v4122_g0_q;
wire direct_out_b23000001_c0_s32_use_e0_exclude_c0_s32 = (pipeline_b1_v4138_g0_read_e0_w1u | pipeline_b1_v4122_g0_read_e0_w1u);
wire direct_out_b23000001_c0_s34_use_e0_exclude_c0_s34 = (!direct_out_b23000001_c0_s32_use_e0_exclude_c0_s32);
wire direct_out_b23000001_c0_s35_use_e0_exclude_c0_s35 = (pipeline_b1_v4162_g0_read_e0_w1u | direct_out_b23000001_c0_s30_use_e0_exclude_c0_s30);
wire [3:0] pipeline_b1_v4132_g0_read_e0_w4u = pipeline_b1_v4132_g0_q;
wire [3:0] direct_out_b23000001_c0_s36_use_e0_exclude_c0_s36 = (direct_out_b23000001_c0_s11_use_e0_exclude_c0_s11 ? 4'd15 : pipeline_b1_v4132_g0_read_e0_w4u);
wire [3:0] pipeline_b1_v4133_g0_read_e0_w4u = pipeline_b1_v4133_g0_q;
wire [3:0] direct_out_b23000001_c0_s38_use_e0_exclude_c0_s38 = (direct_out_b23000001_c0_s15_use_e0_exclude_c0_s15 ? 4'd15 : pipeline_b1_v4133_g0_read_e0_w4u);
wire direct_out_b23000001_c0_s39_use_e0_exclude_c0_s39 = (!pipeline_b1_v4123_g0_read_e0_w1u);
wire direct_out_b23000001_c0_s41_use_e0_exclude_c0_s41 = (pipeline_b1_v4122_g0_read_e0_w1u & direct_out_b23000001_c0_s39_use_e0_exclude_c0_s39);
wire direct_out_b23000001_c0_s42_use_e0_exclude_c0_s42 = (pipeline_b1_v4125_g0_read_e0_w1u | pipeline_b1_v4124_g0_read_e0_w1u);
wire direct_out_b23000001_c0_s44_use_e0_exclude_c0_s44 = ($unsigned(pipeline_b1_v4121_g0_read_e0_w32s) == $unsigned({{16{1'b0}}, pipeline_b1_v4137_g0_read_e0_w16u}));
wire direct_out_b23000001_c0_s45_use_e0_exclude_c0_s45 = ($unsigned(pipeline_b1_v4120_g0_read_e0_w32s) == $unsigned({{16{1'b0}}, pipeline_b1_v4136_g0_read_e0_w16u}));
wire [16:0] direct_out_b23000001_c0_s46_use_e0_exclude_c0_s46 = ({{1{1'b0}}, pipeline_b1_v4137_g0_read_e0_w16u} + 17'd4095);
wire [16:0] direct_out_b23000001_c0_s47_use_e0_exclude_c0_s47 = ({{1{1'b0}}, pipeline_b1_v4136_g0_read_e0_w16u} + 17'd4095);
wire direct_out_b23000001_c0_s48_use_e0_exclude_c0_s48 = (!pipeline_b1_v4162_g0_read_e0_w1u);
wire direct_out_b23000001_c0_s49_use_e0_exclude_c0_s49 = (pipeline_b1_v4139_g0_read_e0_w1u | pipeline_b1_v4138_g0_read_e0_w1u);
wire direct_out_b23000001_c0_s52_use_e0_exclude_c0_s52 = ($unsigned(pipeline_b1_v4121_g0_read_e0_w32s) == $unsigned({{15{1'b0}}, direct_out_b23000001_c0_s46_use_e0_exclude_c0_s46}));
wire direct_out_b23000001_c0_s53_use_e0_exclude_c0_s53 = ($unsigned(pipeline_b1_v4120_g0_read_e0_w32s) == $unsigned({{15{1'b0}}, direct_out_b23000001_c0_s47_use_e0_exclude_c0_s47}));
wire [31:0] direct_out_b23000001_c0_s55_use_e0_exclude_c0_s55;
wire [31:0] direct_out_b23000001_c0_s56_use_e0_exclude_c0_s56;
wire [31:0] direct_out_b23000001_c0_s57_use_e0_exclude_c0_s57 = (direct_out_b23000001_c0_s56_use_e0_exclude_c0_s56 & direct_out_b23000001_c0_s55_use_e0_exclude_c0_s55);
wire direct_out_b23000001_c0_s58_use_e0_exclude_c0_s58 = direct_out_b23000001_c0_s57_use_e0_exclude_c0_s57[0];
wire direct_out_b23000001_c0_s59_use_e0_exclude_c0_s59 = (!direct_out_b23000001_c0_s58_use_e0_exclude_c0_s58);
wire direct_out_b23000001_c0_s60_use_e0_exclude_c0_s60 = (pipeline_b1_v4170_g0_read_e0_w1u | direct_out_b23000001_c0_s59_use_e0_exclude_c0_s59);
wire direct_out_b23000001_c0_s63_use_e0_exclude_c0_s63 = (pipeline_b1_v4125_g0_read_e0_w1u & direct_out_b23000001_c0_s60_use_e0_exclude_c0_s60);
wire direct_out_b23000001_c0_s64_use_e0_exclude_c0_s64 = (direct_out_b23000001_c0_s31_use_e0_exclude_c0_s31 & direct_out_b23000001_c0_s60_use_e0_exclude_c0_s60);
wire direct_out_b23000001_c0_s65_use_e0_exclude_c0_s65 = (direct_out_b23000001_c0_s35_use_e0_exclude_c0_s35 & direct_out_b23000001_c0_s63_use_e0_exclude_c0_s63);
wire direct_out_b23000001_c0_s66_use_e0_exclude_c0_s66 = (pipeline_b1_v4124_g0_read_e0_w1u & direct_out_b23000001_c0_s64_use_e0_exclude_c0_s64);
wire direct_out_b23000001_c0_s67_use_e0_exclude_c0_s67 = (pipeline_b1_v4172_g0_read_e0_w1u | direct_out_b23000001_c0_s60_use_e0_exclude_c0_s60);
wire direct_out_b23000001_c0_s68_use_e0_exclude_c0_s68 = (!direct_out_b23000001_c0_s67_use_e0_exclude_c0_s67);
wire direct_out_b23000001_c0_s69_use_e0_exclude_c0_s69;
wire direct_out_b23000001_c0_s70_use_e0_exclude_c0_s70 = (direct_out_b23000001_c0_s42_use_e0_exclude_c0_s42 | direct_out_b23000001_c0_s69_use_e0_exclude_c0_s69);
wire direct_out_b23000001_c0_s71_use_e0_exclude_c0_s71 = (!direct_out_b23000001_c0_s70_use_e0_exclude_c0_s70);
wire [4:0] direct_out_b23000001_c1_s22_use_e1_exclude_c1_s22 = (direct_out_b23000001_c1_s11_use_e1_exclude_c1_s11 ? 5'd23 : 5'd22);
wire [4:0] direct_out_b23000001_c1_s26_use_e1_exclude_c1_s26 = (direct_out_b23000001_c1_s15_use_e1_exclude_c1_s15 ? 5'd20 : 5'd19);
wire [4:0] direct_out_b23000001_c1_s27_use_e1_exclude_c1_s27 = (direct_out_b23000001_c1_s16_use_e1_exclude_c1_s16 ? direct_out_b23000001_c1_s22_use_e1_exclude_c1_s22 : 5'd21);
wire [4:0] direct_out_b23000001_c1_s29_use_e1_exclude_c1_s29 = (direct_out_b23000001_c1_s21_use_e1_exclude_c1_s21 ? direct_out_b23000001_c1_s26_use_e1_exclude_c1_s26 : 5'd18);
wire [4:0] direct_out_b23000001_c1_s30_use_e1_exclude_c1_s30 = (direct_out_b23000001_c1_s28_use_e1_exclude_c1_s28 ? direct_out_b23000001_c1_s27_use_e1_exclude_c1_s27 : direct_out_b23000001_c1_s29_use_e1_exclude_c1_s29);
wire [31:0] direct_out_b23000001_c1_s31_use_e1_exclude_c1_s31 = (pipeline_b1_v4105_g0_read_e1_w32s | direct_out_b23000001_c1_s5_use_e1_exclude_c1_s5);
wire direct_out_b23000001_c1_s32_use_e1_exclude_c1_s32 = ($unsigned(pipeline_b1_v4134_g0_read_e1_w32s) == $unsigned(pipeline_b1_v4135_g0_read_e1_w32s));
wire direct_out_b23000001_c1_s33_use_e1_exclude_c1_s33;
wire direct_out_b23000001_c1_s34_use_e1_exclude_c1_s34;
wire direct_out_b23000001_c1_s35_use_e1_exclude_c1_s35 = (direct_out_b23000001_c1_s34_use_e1_exclude_c1_s34 | direct_out_b23000001_c1_s33_use_e1_exclude_c1_s33);
wire direct_out_b23000001_c1_s37_use_e1_exclude_c1_s37 = ($unsigned({{27{1'b0}}, direct_out_b23000001_c1_s30_use_e1_exclude_c1_s30}) == $unsigned(32'd19));
wire direct_out_b23000001_c1_s38_use_e1_exclude_c1_s38 = ($unsigned({{27{1'b0}}, direct_out_b23000001_c1_s30_use_e1_exclude_c1_s30}) == $unsigned(32'd18));
wire direct_out_b23000001_c1_s39_use_e1_exclude_c1_s39 = (direct_out_b23000001_c1_s38_use_e1_exclude_c1_s38 | direct_out_b23000001_c1_s37_use_e1_exclude_c1_s37);
wire direct_out_b23000001_c1_s42_use_e1_exclude_c1_s42 = ($unsigned({{27{1'b0}}, direct_out_b23000001_c1_s30_use_e1_exclude_c1_s30}) == $unsigned(32'd20));
wire [31:0] direct_out_b23000001_c1_s43_use_e1_exclude_c1_s43 = (pipeline_b1_v4134_g0_read_e1_w32s - pipeline_b1_v4135_g0_read_e1_w32s);
wire direct_out_b23000001_c1_s44_use_e1_exclude_c1_s44 = ($signed(direct_out_b23000001_c1_s43_use_e1_exclude_c1_s43) < $signed(32'd0));
wire direct_out_b23000001_c1_s45_use_e1_exclude_c1_s45 = (direct_out_b23000001_c1_s44_use_e1_exclude_c1_s44 | direct_out_b23000001_c1_s35_use_e1_exclude_c1_s35);
wire direct_out_b23000001_c1_s47_use_e1_exclude_c1_s47 = (direct_out_b23000001_c1_s39_use_e1_exclude_c1_s39 | direct_out_b23000001_c1_s42_use_e1_exclude_c1_s42);
wire direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48;
wire direct_out_b23000001_c1_s49_use_e1_exclude_c1_s49 = ($unsigned({{27{1'b0}}, direct_out_b23000001_c1_s30_use_e1_exclude_c1_s30}) == $unsigned(32'd21));
wire direct_out_b23000001_c1_s50_use_e1_exclude_c1_s50 = (direct_out_b23000001_c1_s47_use_e1_exclude_c1_s47 | direct_out_b23000001_c1_s49_use_e1_exclude_c1_s49);
wire direct_out_b23000001_c1_s53_use_e1_exclude_c1_s53 = ($unsigned({{27{1'b0}}, direct_out_b23000001_c1_s30_use_e1_exclude_c1_s30}) == $unsigned(32'd22));
wire direct_out_b23000001_c1_s57_use_e1_exclude_c1_s57 = (direct_out_b23000001_c1_s50_use_e1_exclude_c1_s50 | direct_out_b23000001_c1_s53_use_e1_exclude_c1_s53);
wire [2:0] direct_out_b23000001_c1_s58_use_e1_exclude_c1_s58 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? 3'd5 : 3'd4);
wire direct_out_b23000001_c1_s59_use_e1_exclude_c1_s59 = (!direct_out_b23000001_c1_s57_use_e1_exclude_c1_s57);
wire direct_out_b23000001_c1_s60_use_e1_exclude_c1_s60 = (pipeline_b1_v4111_g0_read_e1_w1u | direct_out_b23000001_c1_s56_use_e1_exclude_c1_s56);
wire direct_out_b23000001_c1_s61_use_e1_exclude_c1_s61 = (!(|direct_out_b23000001_c1_s31_use_e1_exclude_c1_s31));
wire [3:0] pipeline_b1_v4161_g0_read_e1_w4s = pipeline_b1_v4161_g0_q;
wire [3:0] direct_out_b23000001_c1_s62_use_e1_exclude_c1_s62 = (pipeline_b1_v4161_g0_read_e1_w4s & 4'd12);
wire direct_out_b23000001_c1_s63_use_e1_exclude_c1_s63 = ($unsigned({{29{1'b0}}, direct_out_b23000001_c1_s58_use_e1_exclude_c1_s58}) == $unsigned(32'd4));
wire pipeline_b1_v4122_g0_read_e1_w1u = pipeline_b1_v4122_g0_q;
wire pipeline_b1_v4123_g0_read_e1_w1u = pipeline_b1_v4123_g0_q;
wire direct_out_b23000001_c1_s64_use_e1_exclude_c1_s64 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4122_g0_read_e1_w1u : pipeline_b1_v4123_g0_read_e1_w1u);
wire [2:0] direct_out_b23000001_c1_s66_use_e1_exclude_c1_s66 = (direct_out_b23000001_c1_s63_use_e1_exclude_c1_s63 ? 3'd4 : 3'd5);
wire direct_out_b23000001_c1_s67_use_e1_exclude_c1_s67 = (|{{28{1'b0}}, direct_out_b23000001_c1_s62_use_e1_exclude_c1_s62});
wire direct_out_b23000001_c1_s68_use_e1_exclude_c1_s68 = (!(|{{28{1'b0}}, direct_out_b23000001_c1_s62_use_e1_exclude_c1_s62}));
wire [2:0] direct_out_b23000001_c1_s69_use_e1_exclude_c1_s69;
wire [3:0] direct_out_b23000001_c1_s70_use_e1_exclude_c1_s70;
wire [31:0] direct_out_b23000001_c1_s71_use_e1_exclude_c1_s71 = (direct_out_b23000001_c1_s11_use_e1_exclude_c1_s11 ? pipeline_b1_v4105_g0_read_e1_w32s : pipeline_b1_v4104_g0_read_e1_w32s);
wire [6:0] direct_out_b23000001_c1_s72_use_e1_exclude_c1_s72 = (direct_out_b23000001_c1_s11_use_e1_exclude_c1_s11 ? 7'd123 : 7'd101);
wire [31:0] direct_out_b23000001_c1_s73_use_e1_exclude_c1_s73 = (direct_out_b23000001_c1_s15_use_e1_exclude_c1_s15 ? pipeline_b1_v4102_g0_read_e1_w32s : pipeline_b1_v4101_g0_read_e1_w32s);
wire [5:0] direct_out_b23000001_c1_s74_use_e1_exclude_c1_s74 = (direct_out_b23000001_c1_s15_use_e1_exclude_c1_s15 ? 6'd57 : 6'd35);
wire [31:0] pipeline_b1_v4176_g0_read_e1_w32s = pipeline_b1_v4176_g0_q;
wire [31:0] pipeline_b1_v4179_g0_read_e1_w32s = pipeline_b1_v4179_g0_q;
wire [31:0] direct_out_b23000001_c1_s75_use_e1_exclude_c1_s75 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4176_g0_read_e1_w32s : pipeline_b1_v4179_g0_read_e1_w32s);
wire [8:0] pipeline_b1_v4175_g0_read_e1_w9u = pipeline_b1_v4175_g0_q;
wire [8:0] pipeline_b1_v4178_g0_read_e1_w9u = pipeline_b1_v4178_g0_q;
wire [8:0] direct_out_b23000001_c1_s76_use_e1_exclude_c1_s76 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4175_g0_read_e1_w9u : pipeline_b1_v4178_g0_read_e1_w9u);
wire [24:0] direct_out_b23000001_c1_s77_use_e1_exclude_c1_s77 = ({{16{1'b0}}, direct_out_b23000001_c1_s76_use_e1_exclude_c1_s76} << 16);
wire [31:0] direct_out_b23000001_c1_s78_use_e1_exclude_c1_s78 = (direct_out_b23000001_c1_s16_use_e1_exclude_c1_s16 ? direct_out_b23000001_c1_s71_use_e1_exclude_c1_s71 : pipeline_b1_v4103_g0_read_e1_w32s);
wire [6:0] direct_out_b23000001_c1_s79_use_e1_exclude_c1_s79 = (direct_out_b23000001_c1_s16_use_e1_exclude_c1_s16 ? direct_out_b23000001_c1_s72_use_e1_exclude_c1_s72 : 7'd79);
wire [31:0] direct_out_b23000001_c1_s80_use_e1_exclude_c1_s80 = (direct_out_b23000001_c1_s21_use_e1_exclude_c1_s21 ? direct_out_b23000001_c1_s73_use_e1_exclude_c1_s73 : pipeline_b1_v4100_g0_read_e1_w32s);
wire [5:0] direct_out_b23000001_c1_s81_use_e1_exclude_c1_s81 = (direct_out_b23000001_c1_s21_use_e1_exclude_c1_s21 ? direct_out_b23000001_c1_s74_use_e1_exclude_c1_s74 : 6'd13);
wire [31:0] direct_out_b23000001_c1_s82_use_e1_exclude_c1_s82 = ({{7{1'b0}}, direct_out_b23000001_c1_s77_use_e1_exclude_c1_s77} | direct_out_b23000001_c1_s75_use_e1_exclude_c1_s75);
wire [31:0] direct_out_b23000001_c1_s83_use_e1_exclude_c1_s83 = (direct_out_b23000001_c1_s28_use_e1_exclude_c1_s28 ? direct_out_b23000001_c1_s78_use_e1_exclude_c1_s78 : direct_out_b23000001_c1_s80_use_e1_exclude_c1_s80);
wire [6:0] direct_out_b23000001_c1_s84_use_e1_exclude_c1_s84 = (direct_out_b23000001_c1_s28_use_e1_exclude_c1_s28 ? direct_out_b23000001_c1_s79_use_e1_exclude_c1_s79 : {{1{1'b0}}, direct_out_b23000001_c1_s81_use_e1_exclude_c1_s81});
wire [31:0] pipeline_b1_v4151_g0_read_e1_w32s = pipeline_b1_v4151_g0_q;
wire [31:0] pipeline_b1_v4150_g0_read_e1_w32s = pipeline_b1_v4150_g0_q;
wire [31:0] direct_out_b23000001_c1_s85_use_e1_exclude_c1_s85 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4151_g0_read_e1_w32s : pipeline_b1_v4150_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4154_g0_read_e1_w32s = pipeline_b1_v4154_g0_q;
wire [31:0] pipeline_b1_v4152_g0_read_e1_w32s = pipeline_b1_v4152_g0_q;
wire [31:0] direct_out_b23000001_c1_s86_use_e1_exclude_c1_s86 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4154_g0_read_e1_w32s : pipeline_b1_v4152_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4155_g0_read_e1_w32s = pipeline_b1_v4155_g0_q;
wire [31:0] pipeline_b1_v4153_g0_read_e1_w32s = pipeline_b1_v4153_g0_q;
wire [31:0] direct_out_b23000001_c1_s87_use_e1_exclude_c1_s87 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4155_g0_read_e1_w32s : pipeline_b1_v4153_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4164_g0_read_e1_w32s = pipeline_b1_v4164_g0_q;
wire [31:0] pipeline_b1_v4165_g0_read_e1_w32s = pipeline_b1_v4165_g0_q;
wire [31:0] direct_out_b23000001_c1_s88_use_e1_exclude_c1_s88 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4164_g0_read_e1_w32s : pipeline_b1_v4165_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4174_g0_read_e1_w32s = pipeline_b1_v4174_g0_q;
wire [31:0] pipeline_b1_v4177_g0_read_e1_w32s = pipeline_b1_v4177_g0_q;
wire [31:0] direct_out_b23000001_c1_s89_use_e1_exclude_c1_s89 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4174_g0_read_e1_w32s : pipeline_b1_v4177_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4141_g0_read_e1_w32s = pipeline_b1_v4141_g0_q;
wire [31:0] pipeline_b1_v4145_g0_read_e1_w32s = pipeline_b1_v4145_g0_q;
wire [31:0] direct_out_b23000001_c1_s90_use_e1_exclude_c1_s90 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4141_g0_read_e1_w32s : pipeline_b1_v4145_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4140_g0_read_e1_w32s = pipeline_b1_v4140_g0_q;
wire [31:0] pipeline_b1_v4144_g0_read_e1_w32s = pipeline_b1_v4144_g0_q;
wire [31:0] direct_out_b23000001_c1_s91_use_e1_exclude_c1_s91 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4140_g0_read_e1_w32s : pipeline_b1_v4144_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4143_g0_read_e1_w32s = pipeline_b1_v4143_g0_q;
wire [31:0] pipeline_b1_v4147_g0_read_e1_w32s = pipeline_b1_v4147_g0_q;
wire [31:0] direct_out_b23000001_c1_s92_use_e1_exclude_c1_s92 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4143_g0_read_e1_w32s : pipeline_b1_v4147_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4142_g0_read_e1_w32s = pipeline_b1_v4142_g0_q;
wire [31:0] pipeline_b1_v4146_g0_read_e1_w32s = pipeline_b1_v4146_g0_q;
wire [31:0] direct_out_b23000001_c1_s93_use_e1_exclude_c1_s93 = (direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 ? pipeline_b1_v4142_g0_read_e1_w32s : pipeline_b1_v4146_g0_read_e1_w32s);
wire [3:0] pipeline_b1_v4110_g0_read_e1_w4u = pipeline_b1_v4110_g0_q;
wire [31:0] direct_out_b23000001_c1_s94_use_e1_exclude_c1_s94 = {{28{1'b0}}, pipeline_b1_v4110_g0_read_e1_w4u};
wire [30:0] direct_out_b23000001_c1_s111_use_e1_exclude_c1_s111 = (direct_out_b23000001_c1_s95_use_e1_exclude_c1_s95 >> 1);
wire [30:0] direct_out_b23000001_c1_s113_use_e1_exclude_c1_s113 = (direct_out_b23000001_c1_s96_use_e1_exclude_c1_s96 >> 1);
wire [31:0] direct_out_b23000001_c1_s114_use_e1_exclude_c1_s114 = {{25{1'b0}}, direct_out_b23000001_c1_s84_use_e1_exclude_c1_s84};
wire [31:0] pipeline_b1_v4121_g0_read_e1_w32s = pipeline_b1_v4121_g0_q;
wire direct_out_b23000001_c1_s115_use_e1_exclude_c1_s115 = ($unsigned({{1{1'b0}}, direct_out_b23000001_c1_s111_use_e1_exclude_c1_s111}) == $unsigned(pipeline_b1_v4121_g0_read_e1_w32s));
wire pipeline_b1_v4301_g0_read_e1_w1u = pipeline_b1_v4301_g0_q;
wire direct_out_b23000001_c1_s118_use_e1_exclude_c1_s118 = (pipeline_b1_v4301_g0_read_e1_w1u & direct_out_b23000001_c1_s115_use_e1_exclude_c1_s115);
wire [31:0] pipeline_b1_v4120_g0_read_e1_w32s = pipeline_b1_v4120_g0_q;
wire direct_out_b23000001_c1_s119_use_e1_exclude_c1_s119 = ($unsigned({{1{1'b0}}, direct_out_b23000001_c1_s113_use_e1_exclude_c1_s113}) == $unsigned(pipeline_b1_v4120_g0_read_e1_w32s));
wire direct_out_b23000001_c1_s121_use_e1_exclude_c1_s121 = (!stream_pin_endpoint4_offer_credit);
wire direct_out_b23000001_c1_s122_use_e1_exclude_c1_s122 = (pipeline_b1_v4301_g0_read_e1_w1u & direct_out_b23000001_c1_s119_use_e1_exclude_c1_s119);
wire direct_out_b23000001_c1_s123_use_e1_exclude_c1_s123 = (!direct_out_b23000001_c1_s118_use_e1_exclude_c1_s118);
wire direct_out_b23000001_c1_s125_use_e1_exclude_c1_s125;
wire direct_out_b23000001_c1_s126_use_e1_exclude_c1_s126 = (!direct_out_b23000001_c1_s122_use_e1_exclude_c1_s122);
wire direct_out_b23000001_c1_s128_use_e1_exclude_c1_s128;
wire direct_out_b23000001_c1_s129_use_e1_exclude_c1_s129 = (direct_out_b23000001_c1_s125_use_e1_exclude_c1_s125 | direct_out_b23000001_c1_s123_use_e1_exclude_c1_s123);
wire direct_out_b23000001_c1_s130_use_e1_exclude_c1_s130 = (direct_out_b23000001_c1_s128_use_e1_exclude_c1_s128 | direct_out_b23000001_c1_s126_use_e1_exclude_c1_s126);
wire direct_out_b23000001_c1_s131_use_e1_exclude_c1_s131;
wire direct_out_b23000001_c1_s132_use_e1_exclude_c1_s132 = (direct_out_b23000001_c1_s131_use_e1_exclude_c1_s131 & direct_out_b23000001_c1_s129_use_e1_exclude_c1_s129);
wire direct_out_b23000001_c1_s133_use_e1_exclude_c1_s133;
wire direct_out_b23000001_c1_s134_use_e1_exclude_c1_s134 = (direct_out_b23000001_c1_s133_use_e1_exclude_c1_s133 & direct_out_b23000001_c1_s130_use_e1_exclude_c1_s130);
wire direct_out_b23000001_c1_s135_use_e1_exclude_c1_s135;
wire direct_out_b23000001_c1_s136_use_e1_exclude_c1_s136;
wire direct_out_b23000001_c1_s137_use_e1_exclude_c1_s137;
wire direct_out_b23000001_c1_s138_use_e1_exclude_c1_s138;
wire direct_out_b23000001_c1_s139_use_e1_exclude_c1_s139 = (!direct_out_b23000001_c1_s136_use_e1_exclude_c1_s136);
wire direct_out_b23000001_c1_s140_use_e1_exclude_c1_s140;
wire [2:0] direct_out_b23000001_c1_s141_use_e1_exclude_c1_s141 = (direct_out_b23000001_c1_s135_use_e1_exclude_c1_s135 ? 3'd6 : 3'd3);
wire direct_out_b23000001_c1_s142_use_e1_exclude_c1_s142;
wire [2:0] direct_out_b23000001_c1_s143_use_e1_exclude_c1_s143 = (direct_out_b23000001_c1_s137_use_e1_exclude_c1_s137 ? 3'd6 : 3'd3);
wire direct_out_b23000001_c1_s144_use_e1_exclude_c1_s144;
wire [3:0] direct_out_b23000001_c1_s145_use_e1_exclude_c1_s145 = (direct_out_b23000001_c1_s140_use_e1_exclude_c1_s140 ? 4'd8 : {{1{1'b0}}, direct_out_b23000001_c1_s141_use_e1_exclude_c1_s141});
wire [3:0] direct_out_b23000001_c1_s146_use_e1_exclude_c1_s146 = (direct_out_b23000001_c1_s142_use_e1_exclude_c1_s142 ? 4'd8 : {{1{1'b0}}, direct_out_b23000001_c1_s143_use_e1_exclude_c1_s143});
wire direct_out_b23000001_c1_s147_use_e1_exclude_c1_s147 = (direct_out_b23000001_c1_s104_use_e1_exclude_c1_s104 | direct_out_b23000001_c1_s138_use_e1_exclude_c1_s138);
wire direct_out_b23000001_c1_s148_use_e1_exclude_c1_s148 = (direct_out_b23000001_c1_s106_use_e1_exclude_c1_s106 | direct_out_b23000001_c1_s136_use_e1_exclude_c1_s136);
wire direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 = (direct_out_b23000001_c1_s144_use_e1_exclude_c1_s144 & direct_out_b23000001_c1_s147_use_e1_exclude_c1_s147);
wire direct_out_b23000001_c1_s150_use_e1_exclude_c1_s150 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? direct_out_b23000001_c1_s147_use_e1_exclude_c1_s147 : direct_out_b23000001_c1_s148_use_e1_exclude_c1_s148);
wire [3:0] direct_out_b23000001_c1_s151_use_e1_exclude_c1_s151;
wire direct_out_b23000001_c1_s152_use_e1_exclude_c1_s152 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? direct_out_b23000001_c1_s148_use_e1_exclude_c1_s148 : direct_out_b23000001_c1_s147_use_e1_exclude_c1_s147);
wire [3:0] direct_out_b23000001_c1_s153_use_e1_exclude_c1_s153;
wire [3:0] direct_out_b23000001_c1_s154_use_e1_exclude_c1_s154 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? direct_out_b23000001_c1_s151_use_e1_exclude_c1_s151 : direct_out_b23000001_c1_s153_use_e1_exclude_c1_s153);
wire [3:0] direct_out_b23000001_c1_s155_use_e1_exclude_c1_s155 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? direct_out_b23000001_c1_s153_use_e1_exclude_c1_s153 : direct_out_b23000001_c1_s151_use_e1_exclude_c1_s151);
wire direct_out_b23000001_c1_s156_use_e1_exclude_c1_s156;
wire [3:0] direct_out_b23000001_c1_s157_use_e1_exclude_c1_s157 = (direct_out_b23000001_c1_s156_use_e1_exclude_c1_s156 ? direct_out_b23000001_c1_s154_use_e1_exclude_c1_s154 : 4'd9);
wire [3:0] direct_out_b23000001_c1_s158_use_e1_exclude_c1_s158;
wire direct_out_b23000001_c1_s159_use_e1_exclude_c1_s159;
wire [3:0] direct_out_b23000001_c1_s160_use_e1_exclude_c1_s160 = (direct_out_b23000001_c1_s159_use_e1_exclude_c1_s159 ? direct_out_b23000001_c1_s155_use_e1_exclude_c1_s155 : 4'd9);
wire [3:0] direct_out_b23000001_c1_s161_use_e1_exclude_c1_s161;
wire direct_out_b23000001_c1_s162_use_e1_exclude_c1_s162 = ($unsigned({{28{1'b0}}, direct_out_b23000001_c1_s157_use_e1_exclude_c1_s157}) == $unsigned(32'd9));
wire direct_out_b23000001_c1_s164_use_e1_exclude_c1_s164 = (!direct_out_b23000001_c1_s163_use_e1_exclude_c1_s163);
wire direct_out_b23000001_c1_s165_use_e1_exclude_c1_s165 = ($unsigned({{28{1'b0}}, direct_out_b23000001_c1_s160_use_e1_exclude_c1_s160}) == $unsigned(32'd9));
wire direct_out_b23000001_c1_s166_use_e1_exclude_c1_s166 = (!(|{{28{1'b0}}, direct_out_b23000001_c1_s157_use_e1_exclude_c1_s157}));
wire direct_out_b23000001_c1_s169_use_e1_exclude_c1_s169 = (!(|{{28{1'b0}}, direct_out_b23000001_c1_s160_use_e1_exclude_c1_s160}));
wire direct_out_b23000001_c1_s172_use_e1_exclude_c1_s172 = (direct_out_b23000001_c1_s169_use_e1_exclude_c1_s169 | direct_out_b23000001_c1_s165_use_e1_exclude_c1_s165);
wire direct_out_b23000001_c1_s173_use_e1_exclude_c1_s173 = (direct_out_b23000001_c1_s54_use_e1_exclude_c1_s54 ? 1'd0 : direct_out_b23000001_c1_s164_use_e1_exclude_c1_s164);
wire direct_out_b23000001_c1_s175_use_e1_exclude_c1_s175 = (direct_out_b23000001_c1_s166_use_e1_exclude_c1_s166 | direct_out_b23000001_c1_s162_use_e1_exclude_c1_s162);
wire direct_out_b23000001_c1_s176_use_e1_exclude_c1_s176 = (direct_out_b23000001_c1_s175_use_e1_exclude_c1_s175 ? direct_out_b23000001_c1_s173_use_e1_exclude_c1_s173 : 1'd1);
wire [3:0] pipeline_b1_v4112_g0_read_e1_w4u = pipeline_b1_v4112_g0_q;
wire [3:0] direct_out_b23000001_c1_s178_use_e1_exclude_c1_s178 = (direct_out_b23000001_c1_s156_use_e1_exclude_c1_s156 ? direct_out_b23000001_c1_s158_use_e1_exclude_c1_s158 : pipeline_b1_v4112_g0_read_e1_w4u);
wire [3:0] direct_out_b23000001_c1_s179_use_e1_exclude_c1_s179 = (direct_out_b23000001_c1_s159_use_e1_exclude_c1_s159 ? direct_out_b23000001_c1_s161_use_e1_exclude_c1_s161 : direct_out_b23000001_c1_s178_use_e1_exclude_c1_s178);
wire direct_out_b23000001_c1_s180_use_e1_exclude_c1_s180 = ($unsigned(32'd4) < $unsigned({{28{1'b0}}, direct_out_b23000001_c1_s178_use_e1_exclude_c1_s178}));
wire direct_out_b23000001_c1_s181_use_e1_exclude_c1_s181 = ($unsigned({{28{1'b0}}, direct_out_b23000001_c1_s178_use_e1_exclude_c1_s178}) == $unsigned(32'd4));
wire direct_out_b23000001_c1_s182_use_e1_exclude_c1_s182 = ($unsigned({{28{1'b0}}, direct_out_b23000001_c1_s178_use_e1_exclude_c1_s178}) == $unsigned(32'd3));
wire direct_out_b23000001_c1_s183_use_e1_exclude_c1_s183 = ($unsigned({{28{1'b0}}, direct_out_b23000001_c1_s178_use_e1_exclude_c1_s178}) == $unsigned(32'd2));
wire direct_out_b23000001_c1_s184_use_e1_exclude_c1_s184 = ($unsigned({{28{1'b0}}, direct_out_b23000001_c1_s178_use_e1_exclude_c1_s178}) == $unsigned(32'd1));
wire direct_out_b23000001_c1_s185_use_e1_exclude_c1_s185 = (!(|{{28{1'b0}}, direct_out_b23000001_c1_s178_use_e1_exclude_c1_s178}));
wire direct_out_b23000001_c1_s186_use_e1_exclude_c1_s186 = (!direct_out_b23000001_c1_s175_use_e1_exclude_c1_s175);
wire direct_out_b23000001_c1_s187_use_e1_exclude_c1_s187 = (!direct_out_b23000001_c1_s172_use_e1_exclude_c1_s172);
wire direct_out_b23000001_c1_s190_use_e1_exclude_c1_s190 = (direct_out_b23000001_c1_s53_use_e1_exclude_c1_s53 & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189);
wire direct_out_b23000001_c1_s191_use_e1_exclude_c1_s191 = (direct_out_b23000001_c1_s49_use_e1_exclude_c1_s49 & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189);
wire direct_out_b23000001_c1_s192_use_e1_exclude_c1_s192 = (direct_out_b23000001_c1_s42_use_e1_exclude_c1_s42 & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189);
wire direct_out_b23000001_c1_s193_use_e1_exclude_c1_s193 = (direct_out_b23000001_c1_s37_use_e1_exclude_c1_s37 & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189);
wire direct_out_b23000001_c1_s194_use_e1_exclude_c1_s194 = (direct_out_b23000001_c1_s59_use_e1_exclude_c1_s59 & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189);
wire direct_out_b23000001_c1_s195_use_e1_exclude_c1_s195 = (direct_out_b23000001_c1_s38_use_e1_exclude_c1_s38 & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189);
wire direct_out_b23000001_c1_s196_use_e1_exclude_c1_s196 = (!direct_out_b23000001_c1_s188_use_e1_exclude_c1_s188);
wire direct_out_b23000001_c1_s197_use_e1_exclude_c1_s197 = (direct_out_b23000001_c1_s186_use_e1_exclude_c1_s186 & direct_out_b23000001_c1_s173_use_e1_exclude_c1_s173);
wire direct_out_b23000001_c1_s198_use_e1_exclude_c1_s198 = (direct_out_b23000001_c1_s61_use_e1_exclude_c1_s61 | direct_out_b23000001_c1_s195_use_e1_exclude_c1_s195);
wire direct_out_b23000001_c1_s199_use_e1_exclude_c1_s199 = (direct_out_b23000001_c1_s61_use_e1_exclude_c1_s61 | direct_out_b23000001_c1_s193_use_e1_exclude_c1_s193);
wire direct_out_b23000001_c1_s200_use_e1_exclude_c1_s200 = (direct_out_b23000001_c1_s61_use_e1_exclude_c1_s61 | direct_out_b23000001_c1_s192_use_e1_exclude_c1_s192);
wire direct_out_b23000001_c1_s201_use_e1_exclude_c1_s201 = (direct_out_b23000001_c1_s61_use_e1_exclude_c1_s61 | direct_out_b23000001_c1_s191_use_e1_exclude_c1_s191);
wire direct_out_b23000001_c1_s202_use_e1_exclude_c1_s202 = (direct_out_b23000001_c1_s61_use_e1_exclude_c1_s61 | direct_out_b23000001_c1_s190_use_e1_exclude_c1_s190);
wire direct_out_b23000001_c1_s203_use_e1_exclude_c1_s203 = (direct_out_b23000001_c1_s61_use_e1_exclude_c1_s61 | direct_out_b23000001_c1_s194_use_e1_exclude_c1_s194);
wire direct_out_b23000001_c1_s204_use_e1_exclude_c1_s204 = (direct_out_b23000001_c1_s60_use_e1_exclude_c1_s60 & direct_out_b23000001_c1_s196_use_e1_exclude_c1_s196);
wire [31:0] direct_out_b23000001_c1_s206_use_e1_exclude_c1_s206 = ({{31{1'b0}}, stream_pin_endpoint4_offer_credit} & {{31{1'b0}}, stream_pin_endpoint3_offer_credit});
wire direct_out_b23000001_c1_s207_use_e1_exclude_c1_s207 = direct_out_b23000001_c1_s206_use_e1_exclude_c1_s206[0];
wire direct_out_b23000001_c1_s208_use_e1_exclude_c1_s208;
wire direct_out_b23000001_c1_s209_use_e1_exclude_c1_s209;
wire [31:0] direct_out_b23000001_c1_s210_use_e1_exclude_c1_s210 = (direct_out_b23000001_c1_s198_use_e1_exclude_c1_s198 ? 32'd0 : pipeline_b1_v4100_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s211_use_e1_exclude_c1_s211 = (direct_out_b23000001_c1_s199_use_e1_exclude_c1_s199 ? 32'd0 : pipeline_b1_v4101_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s212_use_e1_exclude_c1_s212 = (direct_out_b23000001_c1_s200_use_e1_exclude_c1_s200 ? 32'd0 : pipeline_b1_v4102_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s213_use_e1_exclude_c1_s213 = (direct_out_b23000001_c1_s201_use_e1_exclude_c1_s201 ? 32'd0 : pipeline_b1_v4103_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s214_use_e1_exclude_c1_s214 = (direct_out_b23000001_c1_s202_use_e1_exclude_c1_s202 ? 32'd0 : pipeline_b1_v4104_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s215_use_e1_exclude_c1_s215 = (direct_out_b23000001_c1_s203_use_e1_exclude_c1_s203 ? 32'd0 : pipeline_b1_v4105_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s216_use_e1_exclude_c1_s216 = (direct_out_b23000001_c1_s204_use_e1_exclude_c1_s204 ? pipeline_b1_v4106_g0_read_e1_w32s : 32'd0);
wire direct_out_b23000001_c1_s217_use_e1_exclude_c1_s217 = (pipeline_b1_v4301_g0_read_e1_w1u & direct_out_b23000001_c1_s208_use_e1_exclude_c1_s208);
wire direct_out_b23000001_c1_s218_use_e1_exclude_c1_s218 = (direct_out_b23000001_c1_s131_use_e1_exclude_c1_s131 & direct_out_b23000001_c1_s217_use_e1_exclude_c1_s217);
wire direct_out_b23000001_c1_s219_use_e1_exclude_c1_s219 = (direct_out_b23000001_c1_s133_use_e1_exclude_c1_s133 & direct_out_b23000001_c1_s217_use_e1_exclude_c1_s217);
wire direct_out_b23000001_c1_s220_use_e1_exclude_c1_s220 = (direct_out_b23000001_c1_s64_use_e1_exclude_c1_s64 & direct_out_b23000001_c1_s209_use_e1_exclude_c1_s209);
wire direct_out_b23000001_c1_s221_use_e1_exclude_c1_s221 = (direct_out_b23000001_c1_s115_use_e1_exclude_c1_s115 & direct_out_b23000001_c1_s218_use_e1_exclude_c1_s218);
wire direct_out_b23000001_c1_s222_use_e1_exclude_c1_s222 = (direct_out_b23000001_c1_s221_use_e1_exclude_c1_s221 & stream_pin_endpoint4_offer_credit);
wire direct_out_b23000001_c1_s223_use_e1_exclude_c1_s223 = (direct_out_b23000001_c1_s119_use_e1_exclude_c1_s119 & direct_out_b23000001_c1_s219_use_e1_exclude_c1_s219);
wire direct_out_b23000001_c1_s224_use_e1_exclude_c1_s224 = (direct_out_b23000001_c1_s223_use_e1_exclude_c1_s223 & stream_pin_endpoint4_offer_credit);
wire direct_out_b23000001_c1_s226_use_e1_exclude_c1_s226;
wire direct_out_b23000001_c1_s227_use_e1_exclude_c1_s227;
wire [31:0] pipeline_b1_v4130_g0_read_e1_w32s = pipeline_b1_v4130_g0_q;
wire [31:0] pipeline_b1_v4131_g0_read_e1_w32s = pipeline_b1_v4131_g0_q;
wire [31:0] direct_out_b23000001_c1_s228_use_e1_exclude_c1_s228 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? pipeline_b1_v4130_g0_read_e1_w32s : pipeline_b1_v4131_g0_read_e1_w32s);
wire [2:0] direct_out_b23000001_c1_s229_use_e1_exclude_c1_s229 = (direct_out_b23000001_c1_s226_use_e1_exclude_c1_s226 ? direct_out_b23000001_c1_s69_use_e1_exclude_c1_s69 : 3'd0);
wire [3:0] direct_out_b23000001_c1_s230_use_e1_exclude_c1_s230 = (direct_out_b23000001_c1_s227_use_e1_exclude_c1_s227 ? direct_out_b23000001_c1_s70_use_e1_exclude_c1_s70 : 4'd0);
wire [3:0] direct_out_b23000001_c1_s232_use_e1_exclude_c1_s232 = (direct_out_b23000001_c1_s230_use_e1_exclude_c1_s230 | {{1{1'b0}}, direct_out_b23000001_c1_s229_use_e1_exclude_c1_s229});
wire direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233;
wire [31:0] direct_out_b23000001_c1_s235_use_e1_exclude_c1_s235 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? pipeline_b1_v4131_g0_read_e1_w32s : pipeline_b1_v4130_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4113_g0_read_e1_w32s = pipeline_b1_v4113_g0_q;
wire [31:0] direct_out_b23000001_c1_s236_use_e1_exclude_c1_s236 = (direct_out_b23000001_c1_s156_use_e1_exclude_c1_s156 ? direct_out_b23000001_c1_s228_use_e1_exclude_c1_s228 : pipeline_b1_v4113_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s237_use_e1_exclude_c1_s237 = ({{4{(($signed(direct_out_b23000001_c1_s236_use_e1_exclude_c1_s236[27:0]) < 28'sd0) ? 1'b1 : 1'b0)}}, direct_out_b23000001_c1_s236_use_e1_exclude_c1_s236[27:0]} << 4);
wire [31:0] direct_out_b23000001_c1_s238_use_e1_exclude_c1_s238 = (direct_out_b23000001_c1_s159_use_e1_exclude_c1_s159 ? direct_out_b23000001_c1_s235_use_e1_exclude_c1_s235 : direct_out_b23000001_c1_s236_use_e1_exclude_c1_s236);
wire direct_out_b23000001_c1_s239_use_e1_exclude_c1_s239 = (!direct_out_b23000001_c1_s104_use_e1_exclude_c1_s104);
wire direct_out_b23000001_c1_s240_use_e1_exclude_c1_s240 = (!direct_out_b23000001_c1_s106_use_e1_exclude_c1_s106);
wire [16:0] pipeline_b1_v4302_g0_read_e1_w17s = pipeline_b1_v4302_g0_q;
wire [16:0] direct_out_b23000001_c1_s241_use_e1_exclude_c1_s241 = (pipeline_b1_v4301_g0_read_e1_w1u ? pipeline_b1_v4302_g0_read_e1_w17s : 17'd0);
wire [16:0] pipeline_b1_v4300_g0_read_e1_w17s = pipeline_b1_v4300_g0_q;
wire [16:0] direct_out_b23000001_c1_s242_use_e1_exclude_c1_s242 = (pipeline_b1_v4301_g0_read_e1_w1u ? pipeline_b1_v4300_g0_read_e1_w17s : 17'd0);
wire direct_out_b23000001_c1_s243_use_e1_exclude_c1_s243;
wire direct_out_b23000001_c1_s244_use_e1_exclude_c1_s244;
wire [31:0] pipeline_b1_v4126_g0_read_e1_w32s = pipeline_b1_v4126_g0_q;
wire [31:0] pipeline_b1_v4127_g0_read_e1_w32s = pipeline_b1_v4127_g0_q;
wire [31:0] direct_out_b23000001_c1_s245_use_e1_exclude_c1_s245 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? pipeline_b1_v4126_g0_read_e1_w32s : pipeline_b1_v4127_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4128_g0_read_e1_w32s = pipeline_b1_v4128_g0_q;
wire [31:0] pipeline_b1_v4129_g0_read_e1_w32s = pipeline_b1_v4129_g0_q;
wire [31:0] direct_out_b23000001_c1_s246_use_e1_exclude_c1_s246 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? pipeline_b1_v4128_g0_read_e1_w32s : pipeline_b1_v4129_g0_read_e1_w32s);
wire pipeline_b1_v4173_g0_read_e1_w1u = pipeline_b1_v4173_g0_q;
wire direct_out_b23000001_c1_s248_use_e1_exclude_c1_s248 = (pipeline_b1_v4173_g0_read_e1_w1u ? direct_out_b23000001_c1_s243_use_e1_exclude_c1_s243 : direct_out_b23000001_c1_s244_use_e1_exclude_c1_s244);
wire direct_out_b23000001_c1_s250_use_e1_exclude_c1_s250;
wire pipeline_b1_v4162_g0_read_e1_w1u = pipeline_b1_v4162_g0_q;
wire direct_out_b23000001_c1_s251_use_e1_exclude_c1_s251;
wire [31:0] direct_out_b23000001_c1_s252_use_e1_exclude_c1_s252 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? pipeline_b1_v4127_g0_read_e1_w32s : pipeline_b1_v4126_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s253_use_e1_exclude_c1_s253 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? pipeline_b1_v4129_g0_read_e1_w32s : pipeline_b1_v4128_g0_read_e1_w32s);
wire direct_out_b23000001_c1_s254_use_e1_exclude_c1_s254 = (!direct_out_b23000001_c1_s173_use_e1_exclude_c1_s173);
wire [31:0] direct_out_b23000001_c1_s255_use_e1_exclude_c1_s255 = (direct_out_b23000001_c1_s237_use_e1_exclude_c1_s237 + {{28{1'b0}}, direct_out_b23000001_c1_s178_use_e1_exclude_c1_s178});
wire direct_out_b23000001_c1_s256_use_e1_exclude_c1_s256 = (direct_out_b23000001_c1_s148_use_e1_exclude_c1_s148 | direct_out_b23000001_c1_s250_use_e1_exclude_c1_s250);
wire direct_out_b23000001_c1_s257_use_e1_exclude_c1_s257 = (direct_out_b23000001_c1_s147_use_e1_exclude_c1_s147 | direct_out_b23000001_c1_s251_use_e1_exclude_c1_s251);
wire direct_out_b23000001_c1_s258_use_e1_exclude_c1_s258;
wire direct_out_b23000001_c1_s259_use_e1_exclude_c1_s259 = (pipeline_b1_v4173_g0_read_e1_w1u ^ direct_out_b23000001_c1_s248_use_e1_exclude_c1_s248);
wire direct_out_b23000001_c1_s260_use_e1_exclude_c1_s260 = (pipeline_b1_v4170_g0_read_e1_w1u | direct_out_b23000001_c1_s259_use_e1_exclude_c1_s259);
wire direct_out_b23000001_c1_s261_use_e1_exclude_c1_s261;
wire direct_out_b23000001_c1_s262_use_e1_exclude_c1_s262;
wire [31:0] pipeline_b1_v4114_g0_read_e1_w32s = pipeline_b1_v4114_g0_q;
wire [31:0] direct_out_b23000001_c1_s263_use_e1_exclude_c1_s263 = (direct_out_b23000001_c1_s156_use_e1_exclude_c1_s156 ? direct_out_b23000001_c1_s246_use_e1_exclude_c1_s246 : pipeline_b1_v4114_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4115_g0_read_e1_w32s = pipeline_b1_v4115_g0_q;
wire [31:0] direct_out_b23000001_c1_s264_use_e1_exclude_c1_s264 = (direct_out_b23000001_c1_s156_use_e1_exclude_c1_s156 ? direct_out_b23000001_c1_s245_use_e1_exclude_c1_s245 : pipeline_b1_v4115_g0_read_e1_w32s);
wire direct_out_b23000001_c1_s265_use_e1_exclude_c1_s265;
wire direct_out_b23000001_c1_s266_use_e1_exclude_c1_s266 = (!direct_out_b23000001_c1_s176_use_e1_exclude_c1_s176);
wire direct_out_b23000001_c1_s267_use_e1_exclude_c1_s267 = (pipeline_b1_v4171_g0_read_e1_w1u & direct_out_b23000001_c1_s258_use_e1_exclude_c1_s258);
wire direct_out_b23000001_c1_s269_use_e1_exclude_c1_s269 = (!direct_out_b23000001_c1_s260_use_e1_exclude_c1_s260);
wire [31:0] direct_out_b23000001_c1_s270_use_e1_exclude_c1_s270 = (direct_out_b23000001_c1_s159_use_e1_exclude_c1_s159 ? direct_out_b23000001_c1_s253_use_e1_exclude_c1_s253 : direct_out_b23000001_c1_s263_use_e1_exclude_c1_s263);
wire [31:0] direct_out_b23000001_c1_s271_use_e1_exclude_c1_s271 = (direct_out_b23000001_c1_s159_use_e1_exclude_c1_s159 ? direct_out_b23000001_c1_s252_use_e1_exclude_c1_s252 : direct_out_b23000001_c1_s264_use_e1_exclude_c1_s264);
wire direct_out_b23000001_c1_s272_use_e1_exclude_c1_s272 = (direct_out_b23000001_c1_s254_use_e1_exclude_c1_s254 & direct_out_b23000001_c1_s186_use_e1_exclude_c1_s186);
wire [31:0] direct_out_b23000001_c1_s273_use_e1_exclude_c1_s273 = (pipeline_b1_v4121_g0_read_e1_w32s + {{31{1'b0}}, direct_out_b23000001_c1_s221_use_e1_exclude_c1_s221});
wire [31:0] direct_out_b23000001_c1_s274_use_e1_exclude_c1_s274 = (pipeline_b1_v4120_g0_read_e1_w32s + {{31{1'b0}}, direct_out_b23000001_c1_s223_use_e1_exclude_c1_s223});
wire direct_out_b23000001_c1_s275_use_e1_exclude_c1_s275 = (pipeline_b1_v4123_g0_read_e1_w1u | direct_out_b23000001_c1_s261_use_e1_exclude_c1_s261);
wire direct_out_b23000001_c1_s277_use_e1_exclude_c1_s277 = (pipeline_b1_v4122_g0_read_e1_w1u | direct_out_b23000001_c1_s262_use_e1_exclude_c1_s262);
wire direct_out_b23000001_c1_s279_use_e1_exclude_c1_s279 = (!direct_out_b23000001_c1_s256_use_e1_exclude_c1_s256);
wire direct_out_b23000001_c1_s280_use_e1_exclude_c1_s280 = (!direct_out_b23000001_c1_s259_use_e1_exclude_c1_s259);
wire direct_out_b23000001_c1_s281_use_e1_exclude_c1_s281 = (!direct_out_b23000001_c1_s257_use_e1_exclude_c1_s257);
wire direct_out_b23000001_c1_s283_use_e1_exclude_c1_s283;
wire direct_out_b23000001_c1_s284_use_e1_exclude_c1_s284;
wire pipeline_b1_v4172_g0_read_e1_w1u = pipeline_b1_v4172_g0_q;
wire direct_out_b23000001_c1_s285_use_e1_exclude_c1_s285 = (pipeline_b1_v4172_g0_read_e1_w1u & direct_out_b23000001_c1_s265_use_e1_exclude_c1_s265);
wire direct_out_b23000001_c1_s286_use_e1_exclude_c1_s286 = (!direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233);
wire direct_out_b23000001_c1_s293_use_e1_exclude_c1_s293 = (direct_out_b23000001_c1_s220_use_e1_exclude_c1_s220 | direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233);
wire [31:0] pipeline_b1_v4161_g0_read_e1_w32s = pipeline_b1_v4161_g0_q;
wire [31:0] direct_out_b23000001_c1_s294_use_e1_exclude_c1_s294 = (direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233 ? pipeline_b1_v4161_g0_read_e1_w32s : direct_out_b23000001_c1_s91_use_e1_exclude_c1_s91);
wire [31:0] pipeline_b1_v4160_g0_read_e1_w32s = pipeline_b1_v4160_g0_q;
wire [31:0] direct_out_b23000001_c1_s295_use_e1_exclude_c1_s295 = (direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233 ? pipeline_b1_v4160_g0_read_e1_w32s : direct_out_b23000001_c1_s90_use_e1_exclude_c1_s90);
wire [31:0] pipeline_b1_v4099_g0_read_e1_w32s = pipeline_b1_v4099_g0_q;
wire [31:0] direct_out_b23000001_c1_s296_use_e1_exclude_c1_s296 = (direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233 ? pipeline_b1_v4099_g0_read_e1_w32s : direct_out_b23000001_c1_s87_use_e1_exclude_c1_s87);
wire [31:0] pipeline_b1_v4098_g0_read_e1_w32s = pipeline_b1_v4098_g0_q;
wire [31:0] direct_out_b23000001_c1_s297_use_e1_exclude_c1_s297 = (direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233 ? pipeline_b1_v4098_g0_read_e1_w32s : direct_out_b23000001_c1_s85_use_e1_exclude_c1_s85);
wire [31:0] pipeline_b1_v4097_g0_read_e1_w32s = pipeline_b1_v4097_g0_q;
wire [31:0] direct_out_b23000001_c1_s298_use_e1_exclude_c1_s298 = (direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233 ? pipeline_b1_v4097_g0_read_e1_w32s : direct_out_b23000001_c1_s93_use_e1_exclude_c1_s93);
wire [31:0] pipeline_b1_v4096_g0_read_e1_w32s = pipeline_b1_v4096_g0_q;
wire [31:0] direct_out_b23000001_c1_s299_use_e1_exclude_c1_s299 = (direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233 ? pipeline_b1_v4096_g0_read_e1_w32s : direct_out_b23000001_c1_s92_use_e1_exclude_c1_s92);
wire [31:0] direct_out_b23000001_c1_s300_use_e1_exclude_c1_s300 = (direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233 ? 32'd0 : direct_out_b23000001_c1_s82_use_e1_exclude_c1_s82);
wire [31:0] direct_out_b23000001_c1_s301_use_e1_exclude_c1_s301 = (direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233 ? 32'd0 : direct_out_b23000001_c1_s89_use_e1_exclude_c1_s89);
wire direct_out_b23000001_c1_s302_use_e1_exclude_c1_s302 = (direct_out_b23000001_c1_s175_use_e1_exclude_c1_s175 & direct_out_b23000001_c1_s172_use_e1_exclude_c1_s172);
wire direct_out_b23000001_c1_s303_use_e1_exclude_c1_s303 = (direct_out_b23000001_c1_s302_use_e1_exclude_c1_s302 ? direct_out_b23000001_c1_s173_use_e1_exclude_c1_s173 : 1'd1);
wire direct_out_b23000001_c1_s304_use_e1_exclude_c1_s304;
wire direct_out_b23000001_c1_s305_use_e1_exclude_c1_s305 = (direct_out_b23000001_c1_s304_use_e1_exclude_c1_s304 & direct_out_b23000001_c1_s280_use_e1_exclude_c1_s280);
wire direct_out_b23000001_c1_s306_use_e1_exclude_c1_s306 = (direct_out_b23000001_c1_s305_use_e1_exclude_c1_s305 | direct_out_b23000001_c1_s283_use_e1_exclude_c1_s283);
wire direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 = (direct_out_b23000001_c1_s259_use_e1_exclude_c1_s259 & direct_out_b23000001_c1_s304_use_e1_exclude_c1_s304);
wire direct_out_b23000001_c1_s308_use_e1_exclude_c1_s308 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 | direct_out_b23000001_c1_s284_use_e1_exclude_c1_s284);
wire direct_out_b23000001_c1_s309_use_e1_exclude_c1_s309 = (direct_out_b23000001_c1_s275_use_e1_exclude_c1_s275 & direct_out_b23000001_c1_s279_use_e1_exclude_c1_s279);
wire direct_out_b23000001_c1_s310_use_e1_exclude_c1_s310 = (direct_out_b23000001_c1_s277_use_e1_exclude_c1_s277 & direct_out_b23000001_c1_s281_use_e1_exclude_c1_s281);
wire [31:0] direct_out_b23000001_c1_s312_use_e1_exclude_c1_s312 = (direct_out_b23000001_c1_s305_use_e1_exclude_c1_s305 ? 32'd0 : direct_out_b23000001_c1_s273_use_e1_exclude_c1_s273);
wire [31:0] direct_out_b23000001_c1_s314_use_e1_exclude_c1_s314 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? 32'd0 : direct_out_b23000001_c1_s274_use_e1_exclude_c1_s274);
wire direct_out_b23000001_c1_s315_use_e1_exclude_c1_s315 = (direct_out_b23000001_c1_s220_use_e1_exclude_c1_s220 ? direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 : pipeline_b1_v4162_g0_read_e1_w1u);
wire direct_out_b23000001_c1_s317_use_e1_exclude_c1_s317 = (direct_out_b23000001_c1_s220_use_e1_exclude_c1_s220 | direct_out_b23000001_c1_s285_use_e1_exclude_c1_s285);
wire direct_out_b23000001_c1_s319_use_e1_exclude_c1_s319 = (direct_out_b23000001_c1_s304_use_e1_exclude_c1_s304 ? direct_out_b23000001_c1_s280_use_e1_exclude_c1_s280 : pipeline_b1_v4173_g0_read_e1_w1u);
wire direct_out_b23000001_c1_s324_use_e1_exclude_c1_s324 = (pipeline_b1_v4170_g0_read_e1_w1u & direct_out_b23000001_c1_s286_use_e1_exclude_c1_s286);
wire direct_out_b23000001_c1_s325_use_e1_exclude_c1_s325;
wire direct_out_b23000001_c1_s326_use_e1_exclude_c1_s326 = (direct_out_b23000001_c1_s324_use_e1_exclude_c1_s324 | direct_out_b23000001_c1_s325_use_e1_exclude_c1_s325);
wire direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 & direct_out_b23000001_c1_s269_use_e1_exclude_c1_s269);
wire [31:0] direct_out_b23000001_c1_s328_use_e1_exclude_c1_s328;
wire [3:0] direct_out_b23000001_c1_s329_use_e1_exclude_c1_s329 = direct_out_b23000001_c1_s328_use_e1_exclude_c1_s328[3:0];
wire direct_out_b23000001_c1_s330_use_e1_exclude_c1_s330 = ($unsigned({{28{1'b0}}, direct_out_b23000001_c1_s329_use_e1_exclude_c1_s329}) == $unsigned(32'd3));
wire [15:0] direct_out_b23000001_c1_s331_use_e1_exclude_c1_s331;
wire [8:0] direct_out_b23000001_c1_s332_use_e1_exclude_c1_s332 = direct_out_b23000001_c1_s331_use_e1_exclude_c1_s331[8:0];
wire [31:0] direct_out_b23000001_c1_s333_use_e1_exclude_c1_s333;
wire [27:0] direct_out_b23000001_c1_s334_use_e1_exclude_c1_s334 = (direct_out_b23000001_c1_s328_use_e1_exclude_c1_s328 >> 4);
wire [15:0] pipeline_b1_v4295_g0_completion_e1_w16s;
wire [31:0] pipeline_b1_v4117_g0_read_e1_w32s = pipeline_b1_v4117_g0_q;
wire [31:0] direct_out_b23000001_c1_s336_use_e1_exclude_c1_s336;
wire [31:0] pipeline_b1_v4116_g0_read_e1_w32s = pipeline_b1_v4116_g0_q;
wire [31:0] direct_out_b23000001_c1_s337_use_e1_exclude_c1_s337;
wire [31:0] pipeline_b1_v4119_g0_read_e1_w32s = pipeline_b1_v4119_g0_q;
wire [31:0] direct_out_b23000001_c1_s338_use_e1_exclude_c1_s338;
wire [31:0] pipeline_b1_v4118_g0_read_e1_w32s = pipeline_b1_v4118_g0_q;
wire [31:0] direct_out_b23000001_c1_s339_use_e1_exclude_c1_s339;
wire [31:0] pipeline_b1_v4156_g0_read_e1_w32s = pipeline_b1_v4156_g0_q;
wire [31:0] direct_out_b23000001_c1_s340_use_e1_exclude_c1_s340;
wire [31:0] pipeline_b1_v4157_g0_read_e1_w32s = pipeline_b1_v4157_g0_q;
wire [31:0] direct_out_b23000001_c1_s341_use_e1_exclude_c1_s341;
wire [31:0] pipeline_b1_v4158_g0_read_e1_w32s = pipeline_b1_v4158_g0_q;
wire [31:0] direct_out_b23000001_c1_s342_use_e1_exclude_c1_s342;
wire [31:0] pipeline_b1_v4163_g0_read_e1_w32s = pipeline_b1_v4163_g0_q;
wire [31:0] direct_out_b23000001_c1_s343_use_e1_exclude_c1_s343;
wire [31:0] pipeline_b1_v4167_g0_read_e1_w32s = pipeline_b1_v4167_g0_q;
wire [31:0] direct_out_b23000001_c1_s344_use_e1_exclude_c1_s344;
wire [31:0] pipeline_b1_v4169_g0_read_e1_w32s = pipeline_b1_v4169_g0_q;
wire [31:0] direct_out_b23000001_c1_s345_use_e1_exclude_c1_s345 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? direct_out_b23000001_c1_s333_use_e1_exclude_c1_s333 : pipeline_b1_v4169_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s348_use_e1_exclude_c1_s348 = (direct_out_b23000001_c1_s305_use_e1_exclude_c1_s305 ? direct_out_b23000001_c1_s333_use_e1_exclude_c1_s333 : pipeline_b1_v4131_g0_read_e1_w32s);
wire [3:0] direct_out_b23000001_c1_s349_use_e1_exclude_c1_s349 = direct_out_b23000001_c1_s334_use_e1_exclude_c1_s334[3:0];
wire [3:0] pipeline_b1_v4133_g0_read_e1_w4u = pipeline_b1_v4133_g0_q;
wire [3:0] direct_out_b23000001_c1_s350_use_e1_exclude_c1_s350 = (direct_out_b23000001_c1_s305_use_e1_exclude_c1_s305 ? direct_out_b23000001_c1_s349_use_e1_exclude_c1_s349 : pipeline_b1_v4133_g0_read_e1_w4u);
wire [15:0] pipeline_b1_v4137_g0_read_e1_w16u = pipeline_b1_v4137_g0_q;
wire [15:0] direct_out_b23000001_c1_s351_use_e1_exclude_c1_s351 = (direct_out_b23000001_c1_s305_use_e1_exclude_c1_s305 ? pipeline_b1_v4295_g0_completion_e1_w16s : pipeline_b1_v4137_g0_read_e1_w16u);
wire [31:0] direct_out_b23000001_c1_s354_use_e1_exclude_c1_s354 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s333_use_e1_exclude_c1_s333 : pipeline_b1_v4130_g0_read_e1_w32s);
wire [3:0] pipeline_b1_v4132_g0_read_e1_w4u = pipeline_b1_v4132_g0_q;
wire [3:0] direct_out_b23000001_c1_s355_use_e1_exclude_c1_s355 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s349_use_e1_exclude_c1_s349 : pipeline_b1_v4132_g0_read_e1_w4u);
wire [15:0] pipeline_b1_v4136_g0_read_e1_w16u = pipeline_b1_v4136_g0_q;
wire [15:0] direct_out_b23000001_c1_s356_use_e1_exclude_c1_s356 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? pipeline_b1_v4295_g0_completion_e1_w16s : pipeline_b1_v4136_g0_read_e1_w16u);
wire [31:0] direct_out_b23000001_c1_s357_use_e1_exclude_c1_s357 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s337_use_e1_exclude_c1_s337 : pipeline_b1_v4140_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s358_use_e1_exclude_c1_s358 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s336_use_e1_exclude_c1_s336 : pipeline_b1_v4141_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s359_use_e1_exclude_c1_s359 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s339_use_e1_exclude_c1_s339 : pipeline_b1_v4142_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s360_use_e1_exclude_c1_s360 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s338_use_e1_exclude_c1_s338 : pipeline_b1_v4143_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s361_use_e1_exclude_c1_s361 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s337_use_e1_exclude_c1_s337 : pipeline_b1_v4144_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s362_use_e1_exclude_c1_s362 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s336_use_e1_exclude_c1_s336 : pipeline_b1_v4145_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s363_use_e1_exclude_c1_s363 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s339_use_e1_exclude_c1_s339 : pipeline_b1_v4146_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s364_use_e1_exclude_c1_s364 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s338_use_e1_exclude_c1_s338 : pipeline_b1_v4147_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s365_use_e1_exclude_c1_s365 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s342_use_e1_exclude_c1_s342 : pipeline_b1_v4150_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s366_use_e1_exclude_c1_s366 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s342_use_e1_exclude_c1_s342 : pipeline_b1_v4151_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s367_use_e1_exclude_c1_s367 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s340_use_e1_exclude_c1_s340 : pipeline_b1_v4152_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s368_use_e1_exclude_c1_s368 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s341_use_e1_exclude_c1_s341 : pipeline_b1_v4153_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s369_use_e1_exclude_c1_s369 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s340_use_e1_exclude_c1_s340 : pipeline_b1_v4154_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s370_use_e1_exclude_c1_s370 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s341_use_e1_exclude_c1_s341 : pipeline_b1_v4155_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s371_use_e1_exclude_c1_s371 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s343_use_e1_exclude_c1_s343 : pipeline_b1_v4164_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s372_use_e1_exclude_c1_s372 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s343_use_e1_exclude_c1_s343 : pipeline_b1_v4165_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s373_use_e1_exclude_c1_s373 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s344_use_e1_exclude_c1_s344 : pipeline_b1_v4174_g0_read_e1_w32s);
wire [8:0] pipeline_b1_v4168_g0_read_e1_w9u = pipeline_b1_v4168_g0_q;
wire [8:0] direct_out_b23000001_c1_s374_use_e1_exclude_c1_s374 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? direct_out_b23000001_c1_s332_use_e1_exclude_c1_s332 : pipeline_b1_v4168_g0_read_e1_w9u);
wire [8:0] direct_out_b23000001_c1_s375_use_e1_exclude_c1_s375 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s374_use_e1_exclude_c1_s374 : pipeline_b1_v4175_g0_read_e1_w9u);
wire [31:0] direct_out_b23000001_c1_s376_use_e1_exclude_c1_s376 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? direct_out_b23000001_c1_s345_use_e1_exclude_c1_s345 : pipeline_b1_v4176_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s377_use_e1_exclude_c1_s377 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s344_use_e1_exclude_c1_s344 : pipeline_b1_v4177_g0_read_e1_w32s);
wire [8:0] direct_out_b23000001_c1_s378_use_e1_exclude_c1_s378 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s374_use_e1_exclude_c1_s374 : pipeline_b1_v4178_g0_read_e1_w9u);
wire [31:0] direct_out_b23000001_c1_s379_use_e1_exclude_c1_s379 = (direct_out_b23000001_c1_s327_use_e1_exclude_c1_s327 ? direct_out_b23000001_c1_s345_use_e1_exclude_c1_s345 : pipeline_b1_v4179_g0_read_e1_w32s);
wire [3:0] pipeline_b1_v4166_g0_read_e2_w4s = pipeline_b1_v4166_g0_q;
wire direct_out_b23000001_c2_s1_use_e2_exclude_c2_s1 = ($unsigned({{28{1'b0}}, pipeline_b1_v4166_g0_read_e2_w4s}) == $unsigned(32'd5));
wire direct_out_b23000001_c2_s4_use_e2_exclude_c2_s4;
wire direct_out_b23000001_c2_s5_use_e2_exclude_c2_s5;
wire direct_out_b23000001_c2_s6_use_e2_exclude_c2_s6;
wire direct_out_b23000001_c2_s7_use_e2_exclude_c2_s7;
wire direct_out_b23000001_c2_s8_use_e2_exclude_c2_s8;
wire direct_out_b23000001_c2_s9_use_e2_exclude_c2_s9;
wire direct_out_b23000001_c2_s10_use_e2_exclude_c2_s10;
wire direct_out_b23000001_c2_s11_use_e2_exclude_c2_s11;
wire direct_out_b23000001_c2_s12_use_e2_exclude_c2_s12;
wire direct_out_b23000001_c2_s13_use_e2_exclude_c2_s13;
wire direct_out_b23000001_c2_s14_use_e2_exclude_c2_s14;
wire direct_out_b23000001_c2_s15_use_e2_exclude_c2_s15;
wire direct_out_b23000001_c2_s16_use_e2_exclude_c2_s16;
wire direct_out_b23000001_c2_s17_use_e2_exclude_c2_s17 = (direct_out_b23000001_c2_s16_use_e2_exclude_c2_s16 ? direct_out_b23000001_c2_s4_use_e2_exclude_c2_s4 : 1'd0);
wire direct_out_b23000001_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b23000001_c2_s16_use_e2_exclude_c2_s16 ? direct_out_b23000001_c2_s5_use_e2_exclude_c2_s5 : 1'd0);
wire direct_out_b23000001_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b23000001_c2_s16_use_e2_exclude_c2_s16 ? direct_out_b23000001_c2_s6_use_e2_exclude_c2_s6 : 1'd0);
wire direct_out_b23000001_c2_s20_use_e2_exclude_c2_s20 = (direct_out_b23000001_c2_s16_use_e2_exclude_c2_s16 ? direct_out_b23000001_c2_s7_use_e2_exclude_c2_s7 : 1'd0);
wire direct_out_b23000001_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b23000001_c2_s16_use_e2_exclude_c2_s16 ? direct_out_b23000001_c2_s8_use_e2_exclude_c2_s8 : 1'd0);
wire direct_out_b23000001_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b23000001_c2_s16_use_e2_exclude_c2_s16 ? direct_out_b23000001_c2_s9_use_e2_exclude_c2_s9 : 1'd0);
wire [1:0] direct_out_b23000001_c2_s24_use_e2_exclude_c2_s24 = ({{1{1'b0}}, direct_out_b23000001_c2_s22_use_e2_exclude_c2_s22} + {{1{1'b0}}, direct_out_b23000001_c2_s15_use_e2_exclude_c2_s15});
wire [1:0] direct_out_b23000001_c2_s25_use_e2_exclude_c2_s25 = ({{1{1'b0}}, direct_out_b23000001_c2_s21_use_e2_exclude_c2_s21} + {{1{1'b0}}, direct_out_b23000001_c2_s14_use_e2_exclude_c2_s14});
wire [1:0] direct_out_b23000001_c2_s26_use_e2_exclude_c2_s26 = ({{1{1'b0}}, direct_out_b23000001_c2_s20_use_e2_exclude_c2_s20} + {{1{1'b0}}, direct_out_b23000001_c2_s13_use_e2_exclude_c2_s13});
wire [1:0] direct_out_b23000001_c2_s27_use_e2_exclude_c2_s27 = ({{1{1'b0}}, direct_out_b23000001_c2_s19_use_e2_exclude_c2_s19} + {{1{1'b0}}, direct_out_b23000001_c2_s12_use_e2_exclude_c2_s12});
wire [1:0] direct_out_b23000001_c2_s28_use_e2_exclude_c2_s28 = ({{1{1'b0}}, direct_out_b23000001_c2_s18_use_e2_exclude_c2_s18} + {{1{1'b0}}, direct_out_b23000001_c2_s11_use_e2_exclude_c2_s11});
wire [1:0] direct_out_b23000001_c2_s29_use_e2_exclude_c2_s29 = ({{1{1'b0}}, direct_out_b23000001_c2_s17_use_e2_exclude_c2_s17} + {{1{1'b0}}, direct_out_b23000001_c2_s10_use_e2_exclude_c2_s10});
wire [31:0] direct_out_b23000001_c2_s30_use_e2_exclude_c2_s30;
wire [31:0] direct_out_b23000001_c2_s31_use_e2_exclude_c2_s31;
wire [31:0] pipeline_b1_v4159_g0_read_e2_w32s = pipeline_b1_v4159_g0_q;
wire [31:0] pipeline_b1_v4149_g0_read_e2_w32s = pipeline_b1_v4149_g0_q;
wire [31:0] direct_out_b23000001_c2_s32_use_e2_exclude_c2_s32 = ((|direct_out_b23000001_c2_s30_use_e2_exclude_c2_s30) ? pipeline_b1_v4159_g0_read_e2_w32s : pipeline_b1_v4149_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4148_g0_read_e2_w32s = pipeline_b1_v4148_g0_q;
wire [31:0] direct_out_b23000001_c2_s33_use_e2_exclude_c2_s33 = ((|direct_out_b23000001_c2_s31_use_e2_exclude_c2_s31) ? pipeline_b1_v4159_g0_read_e2_w32s : pipeline_b1_v4148_g0_read_e2_w32s);
wire [31:0] direct_out_b23000001_c2_s34_use_e2_exclude_c2_s34;
wire [31:0] direct_out_b23000001_c2_s35_use_e2_exclude_c2_s35;
wire [31:0] direct_out_b23000001_c2_s36_use_e2_exclude_c2_s36;
wire [31:0] direct_out_b23000001_c2_s37_use_e2_exclude_c2_s37;
wire [31:0] direct_out_b23000001_c2_s38_use_e2_exclude_c2_s38;
wire [31:0] direct_out_b23000001_c2_s39_use_e2_exclude_c2_s39;
wire [31:0] direct_out_b23000001_c2_s40_use_e2_exclude_c2_s40;
wire [31:0] direct_out_b23000001_c2_s42_use_e2_exclude_c2_s42;
wire [31:0] pipeline_b1_v4107_g0_read_e2_w32s = pipeline_b1_v4107_g0_q;
wire [31:0] pipeline_b1_v4108_g0_read_e2_w32s = pipeline_b1_v4108_g0_q;
wire [31:0] pipeline_b1_v4109_g0_read_e2_w32s = pipeline_b1_v4109_g0_q;
wire [31:0] direct_out_b23000001_c2_s45_use_e2_exclude_c2_s45;
wire [3:0] pipeline_b1_v4110_g0_read_e2_w4u = pipeline_b1_v4110_g0_q;
wire direct_out_b23000001_c2_s48_use_e2_exclude_c2_s48;
wire direct_out_b23000001_c2_s49_use_e2_exclude_c2_s49;
wire direct_out_b23000001_c2_s50_use_e2_exclude_c2_s50;
wire direct_out_b23000001_c2_s51_use_e2_exclude_c2_s51;
wire direct_out_b23000001_c2_s52_use_e2_exclude_c2_s52;
wire direct_out_b23000001_c2_s53_use_e2_exclude_c2_s53;
wire direct_out_b23000001_c2_s54_use_e2_exclude_c2_s54;
wire [31:0] pipeline_b1_v4166_g0_read_e2_w32s = pipeline_b1_v4166_g0_q;
wire [31:0] direct_out_b23000001_c2_s57_use_e2_exclude_c2_s57;
wire [31:0] direct_out_b23000001_c2_s58_use_e2_exclude_c2_s58;
wire direct_out_b23000001_c2_s59_use_e2_exclude_c2_s59;
wire [31:0] direct_out_b23000001_c2_s62_use_e2_exclude_c2_s62 = (direct_out_b23000001_c2_s59_use_e2_exclude_c2_s59 ? direct_out_b23000001_c2_s42_use_e2_exclude_c2_s42 : direct_out_b23000001_c2_s45_use_e2_exclude_c2_s45);
wire [31:0] direct_out_b23000001_c2_s64_use_e2_exclude_c2_s64 = (direct_out_b23000001_c2_s48_use_e2_exclude_c2_s48 ? 32'd4294967295 : direct_out_b23000001_c2_s34_use_e2_exclude_c2_s34);
wire [31:0] direct_out_b23000001_c2_s65_use_e2_exclude_c2_s65 = (direct_out_b23000001_c2_s49_use_e2_exclude_c2_s49 ? 32'd4294967295 : direct_out_b23000001_c2_s35_use_e2_exclude_c2_s35);
wire [31:0] direct_out_b23000001_c2_s66_use_e2_exclude_c2_s66 = (direct_out_b23000001_c2_s50_use_e2_exclude_c2_s50 ? 32'd4294967295 : direct_out_b23000001_c2_s36_use_e2_exclude_c2_s36);
wire [31:0] direct_out_b23000001_c2_s67_use_e2_exclude_c2_s67 = (direct_out_b23000001_c2_s51_use_e2_exclude_c2_s51 ? 32'd4294967295 : direct_out_b23000001_c2_s37_use_e2_exclude_c2_s37);
wire [31:0] direct_out_b23000001_c2_s68_use_e2_exclude_c2_s68 = (direct_out_b23000001_c2_s52_use_e2_exclude_c2_s52 ? 32'd4294967295 : direct_out_b23000001_c2_s38_use_e2_exclude_c2_s38);
wire [31:0] direct_out_b23000001_c2_s69_use_e2_exclude_c2_s69 = (direct_out_b23000001_c2_s53_use_e2_exclude_c2_s53 ? 32'd4294967295 : direct_out_b23000001_c2_s39_use_e2_exclude_c2_s39);
wire [31:0] direct_out_b23000001_c2_s70_use_e2_exclude_c2_s70 = (direct_out_b23000001_c2_s54_use_e2_exclude_c2_s54 ? 32'd4294967295 : direct_out_b23000001_c2_s40_use_e2_exclude_c2_s40);
wire [31:0] pipeline_b1_v4290_g0_read_e2_w32s = pipeline_b1_v4290_g0_q;
wire [31:0] pipeline_b1_v4096_g0_read_e2_w32s = pipeline_b1_v4096_g0_q;
wire [31:0] pipeline_b1_v4289_g0_read_e2_w32s = pipeline_b1_v4289_g0_q;
wire [31:0] pipeline_b1_v4097_g0_read_e2_w32s = pipeline_b1_v4097_g0_q;
wire [31:0] pipeline_b1_v4288_g0_read_e2_w32s = pipeline_b1_v4288_g0_q;
wire [31:0] pipeline_b1_v4098_g0_read_e2_w32s = pipeline_b1_v4098_g0_q;
wire [31:0] pipeline_b1_v4287_g0_read_e2_w32s = pipeline_b1_v4287_g0_q;
wire [31:0] pipeline_b1_v4099_g0_read_e2_w32s = pipeline_b1_v4099_g0_q;
wire [31:0] pipeline_b1_v4286_g0_read_e2_w32s = pipeline_b1_v4286_g0_q;
wire [31:0] pipeline_b1_v4285_g0_read_e2_w32s = pipeline_b1_v4285_g0_q;
wire [31:0] pipeline_b1_v4160_g0_read_e2_w32s = pipeline_b1_v4160_g0_q;
wire [31:0] pipeline_b1_v4284_g0_read_e2_w32s = pipeline_b1_v4284_g0_q;
wire [31:0] pipeline_b1_v4161_g0_read_e2_w32s = pipeline_b1_v4161_g0_q;
wire [31:0] pipeline_b1_v4694_g0_read_e2_w32s = pipeline_b1_v4694_g0_q;
wire [31:0] direct_out_b23000001_c2_s79_use_e2_exclude_c2_s79;
wire [31:0] pipeline_b1_v4299_g0_read_e2_w32s = pipeline_b1_v4299_g0_q;
wire [31:0] direct_out_b23000001_c2_s80_use_e2_exclude_c2_s80 = (direct_out_b23000001_c2_s79_use_e2_exclude_c2_s79 + pipeline_b1_v4299_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4135_g0_read_e2_w32s = pipeline_b1_v4135_g0_q;
wire [31:0] pipeline_b1_v4134_g0_read_e2_w32s = pipeline_b1_v4134_g0_q;
wire [2:0] entry_valid_next_use_e1 = ((!entry_phase_q) ? (((entry_step & (3'd7 ^ ({{2{1'b0}}, entry_r0_c4_commit} << 1))) << 1) | {{2{1'b0}}, entry_r0_admit}) : (entry_step & (3'd7 ^ ({{2{1'b0}}, entry_r0_c4_commit} << 1))));
wire [31:0] pipeline_b1_v4109_g0_read_e1_w32s = pipeline_b1_v4109_g0_q;
wire [31:0] pipeline_b1_v4108_g0_read_e1_w32s = pipeline_b1_v4108_g0_q;
wire [31:0] pipeline_b1_v4107_g0_read_e1_w32s = pipeline_b1_v4107_g0_q;
wire input_capture_p0_capture_credit = (entry_r0_c0_selected & (!stream_capture_b1_c0_p0_full_r0));
wire endpoint0_available = (!endpoint0_publication_phase);
wire endpoint0_handshake = (stream_pin_endpoint0_peer & (!endpoint0_publication_phase));
wire endpoint0_opportunity_complete = ((!endpoint0_publication_phase) & (entry_r0_c0_selected & (!stream_capture_b1_c0_p0_full_r0)));
wire endpoint0_consume = (!endpoint0_publication_phase);
wire stream_capture_b1_c1_p1_take_r0;
wire stream_capture_b1_c1_p1_present = (entry_r0_c1_selected & stream_capture_b1_c1_p1_take_r0);
wire stream_capture_b1_c1_p1_write = (entry_r0_c1_commit | stream_capture_b1_c1_p1_take_r0);
wire input_capture_p1_next_owner = ((entry_r0_c0_selected & direct_out_b23000001_c0_s18_use_e0_exclude_c0_s18) ? 1'd0 : input_capture_p1_owner_q);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire input_home_p2_capture;
wire input_home_p2_pop;
wire input_home_p2_present = input_home_p2_count;
wire input_home_p2_remaining = (input_home_p2_count - input_home_p2_pop);
wire input_home_p2_next = ((input_home_p2_count - input_home_p2_pop) + input_home_p2_capture);
wire [31:0] input_home_p2_head0 = (input_home_p2_present ? input_home_p2_f0_r0 : stream_pin_endpoint2_ingress0);
wire [31:0] input_home_p2_head1 = (input_home_p2_present ? input_home_p2_f1_r0 : stream_pin_endpoint2_ingress1);
wire [31:0] input_home_p2_head2 = (input_home_p2_present ? input_home_p2_f2_r0 : stream_pin_endpoint2_ingress2);
wire [31:0] input_home_p2_head3 = (input_home_p2_present ? input_home_p2_f3_r0 : stream_pin_endpoint2_ingress3);
wire [31:0] input_home_p2_head4 = (input_home_p2_present ? input_home_p2_f4_r0 : stream_pin_endpoint2_ingress4);
wire [31:0] input_home_p2_head5 = (input_home_p2_present ? input_home_p2_f5_r0 : stream_pin_endpoint2_ingress5);
wire [31:0] input_home_p2_head6 = (input_home_p2_present ? input_home_p2_f6_r0 : stream_pin_endpoint2_ingress6);
wire [31:0] input_home_p2_head7 = (input_home_p2_present ? input_home_p2_f7_r0 : stream_pin_endpoint2_ingress7);
wire [31:0] input_home_p2_head8 = (input_home_p2_present ? input_home_p2_f8_r0 : stream_pin_endpoint2_ingress8);
wire [31:0] input_home_p2_head9 = (input_home_p2_present ? input_home_p2_f9_r0 : stream_pin_endpoint2_ingress9);
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_valid = (input_home_p2_present | stream_pin_endpoint2_peer);
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire stream_capture_b1_c1_p5_take_r0;
wire stream_capture_b1_c1_p5_present = (entry_r0_c1_selected & stream_capture_b1_c1_p5_take_r0);
wire input_capture_p5_next_owner = (entry_r0_c0_selected ? 1'd0 : input_capture_p5_owner_q);
wire endpoint5_ready = endpoint5_ready_q;
wire endpoint5_handshake = (stream_pin_endpoint5_peer & endpoint5_ready);
wire [31:0] stream_payload_b1_c2_p3_r0_f1;
wire [31:0] stream_payload_b1_c2_p3_r0_f2;
wire [31:0] stream_payload_b1_c2_p3_r0_f4;
wire [31:0] stream_payload_b1_c2_p3_r0_f5;
wire [31:0] stream_payload_b1_c2_p3_r0_f6;
wire [31:0] stream_payload_b1_c2_p3_r0_f7;
wire [31:0] stream_payload_b1_c2_p3_r0_f8;
wire [31:0] stream_payload_b1_c2_p3_r0_f9;
wire stream_offer_b1_c2_p3 = (entry_r0_c2_commit & entry_stream_request_i237_r0);
wire [23:0] stream_payload_b1_c2_p4_r0_f0;
wire [23:0] stream_payload_b1_c2_p4_r0_f1;
wire [23:0] stream_payload_b1_c2_p4_r0_f2;
wire stream_offer_b1_c2_p4 = (entry_r0_c2_commit & direct_out_b23000001_c2_s55_use_e2_exclude_c2_s55);
wire stream_capture_b1_c1_p6_i639_offer_credit = (entry_r0_c1_selected & stream_pin_endpoint6_offer_credit);
wire [31:0] stream_enqueue_p6_field0 = ((entry_r0_c1_commit & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189) ? 32'd0 : ((entry_r0_c1_commit & direct_out_b23000001_c1_s188_use_e1_exclude_c1_s188) ? 32'd0 : direct_out_b23000001_c1_s94_use_e1_exclude_c1_s94));
wire [31:0] stream_enqueue_p6_field1 = ((entry_r0_c1_commit & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189) ? direct_out_b23000001_c1_s114_use_e1_exclude_c1_s114 : ((entry_r0_c1_commit & direct_out_b23000001_c1_s188_use_e1_exclude_c1_s188) ? 32'd134 : pipeline_b1_v4109_g0_read_e1_w32s));
wire [31:0] stream_enqueue_p6_field2 = ((entry_r0_c1_commit & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189) ? direct_out_b23000001_c1_s83_use_e1_exclude_c1_s83 : ((entry_r0_c1_commit & direct_out_b23000001_c1_s188_use_e1_exclude_c1_s188) ? pipeline_b1_v4106_g0_read_e1_w32s : pipeline_b1_v4108_g0_read_e1_w32s));
wire [31:0] stream_enqueue_p6_field3 = ((entry_r0_c1_commit & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189) ? 32'd0 : ((entry_r0_c1_commit & direct_out_b23000001_c1_s188_use_e1_exclude_c1_s188) ? 32'd0 : pipeline_b1_v4107_g0_read_e1_w32s));
wire endpoint6_enqueue = (((entry_r0_c1_commit & direct_out_b23000001_c1_s290_use_e1_exclude_c1_s290) | (entry_r0_c1_commit & direct_out_b23000001_c1_s188_use_e1_exclude_c1_s188)) | (entry_r0_c1_commit & direct_out_b23000001_c1_s189_use_e1_exclude_c1_s189));
wire capture_b1_c0_s11_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s15_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s16_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s17_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s18_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s21_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s22_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s23_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s26_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s27_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s28_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s34_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s36_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s38_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s41_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s44_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s45_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s48_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s51_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s52_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s53_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s54_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s59_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s60_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s62_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s65_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s66_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s68_enable_source_issue = entry_commits[0];
wire capture_b1_c0_s71_enable_source_issue = entry_commits[0];
wire capture_b1_c1_s67_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s68_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s86_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s88_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s120_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s154_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s155_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s166_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s169_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s177_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s179_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s180_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s181_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s182_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s183_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s184_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s185_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s187_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s197_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s210_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s211_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s212_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s213_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s214_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s215_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s216_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s233_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s234_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s238_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s255_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s263_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s264_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s266_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s270_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s271_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s272_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s291_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s292_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s293_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s294_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s295_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s296_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s297_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s298_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s299_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s300_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s301_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s305_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s307_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s325_enable_source_issue = entry_commits[1];
wire capture_b1_c1_s330_enable_source_issue = entry_commits[1];
wire [16:0] entry_write_1_0_4302_data = stream_pin_endpoint0_ingress0[16:0];
wire [16:0] entry_write_1_0_4300_data = stream_pin_endpoint0_ingress1[16:0];
wire [31:0] entry_write_1_1_4694_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress0[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4284_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress1[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4285_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress2[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4286_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress3[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4287_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress4[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4288_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress5[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4289_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress6[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4290_data = (stream_capture_b1_c1_p1_take_r0 ? stream_pin_endpoint1_ingress7[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4538_data = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? input_home_p2_head0[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4291_data = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? input_home_p2_head1[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4292_data = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? input_home_p2_head2[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4293_data = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? input_home_p2_head3[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4294_data = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? input_home_p2_head4[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4295_data = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? input_home_p2_head5[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4296_data = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? input_home_p2_head6[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4297_data = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? input_home_p2_head7[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4298_data = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? input_home_p2_head8[31:0] : 32'd0);
wire [31:0] entry_write_1_1_4299_data = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? input_home_p2_head9[31:0] : 32'd0);
wire endpoint0_snapshot_capture = ((!rst_n) | (!endpoint0_publication_phase));
wire [31:0] endpoint0_input1_snapshot_observed = (endpoint0_snapshot_capture ? time_count_arg8 : endpoint0_input1_snapshot);
wire endpoint0_input2_snapshot_observed = (endpoint0_snapshot_capture ? time_valid_arg9 : endpoint0_input2_snapshot);
wire endpoint0_input3_snapshot_observed = (endpoint0_snapshot_capture ? radio_armed_arg10 : endpoint0_input3_snapshot);
wire [6:0] c0_int_addsub__w7__s7__s7__VLUT7_fu0_p0_arm0;
wire [6:0] c0_int_addsub__w7__s7__s7__VLUT7_fu0_a_drive = (entry_c0_execute ? c0_int_addsub__w7__s7__s7__VLUT7_fu0_p0_arm0 : 7'd0);
wire [5:0] c0_int_shift__w6__s6__u1__a5f4p0__VLUT9_fu0_p0_arm0 = {{5{1'b0}}, direct_out_b23000001_c1_s220_use_e1_exclude_c1_s220};
wire c0_int_shift__w6__s6__u1__a5f4p0__VLUT9_fu0_p1_arm0 = {((({{4{1'b0}}, direct_out_b23000001_c1_s66_use_e1_exclude_c1_s66[0]} >> 32'd0) & 1'b1) != 1'b0)};
// Stationary architectural register homes (one per
// register x invocation context; never per block).

// FU c0.int_addsub__w17__s17__s17__VLUT17[0]
wire [16:0] c0_int_addsub__w17__s17__s17__VLUT17_fu0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) c0_int_addsub__w17__s17__s17__VLUT17_fu0_u (
    .clk(clk),
    .reset(!rst_n),
    .ce(entry_c1_execute),
    .sel(2'd3),
    .a(direct_out_b23000001_c1_s241_use_e1_exclude_c1_s241),
    .b(17'd0),
    .y(c0_int_addsub__w17__s17__s17__VLUT17_fu0_y)
);

// FU c0.int_addsub__w17__s17__s17__VLUT17[1]
wire [16:0] c0_int_addsub__w17__s17__s17__VLUT17_fu1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) c0_int_addsub__w17__s17__s17__VLUT17_fu1_u (
    .clk(clk),
    .reset(!rst_n),
    .ce(entry_c1_execute),
    .sel(2'd3),
    .a(direct_out_b23000001_c1_s242_use_e1_exclude_c1_s242),
    .b(17'd0),
    .y(c0_int_addsub__w17__s17__s17__VLUT17_fu1_y)
);

// FU c0.int_addsub__w7__s7__s7__VLUT7[0]
wire [6:0] c0_int_addsub__w7__s7__s7__VLUT7_fu0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(7),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) c0_int_addsub__w7__s7__s7__VLUT7_fu0_u (
    .clk(clk),
    .reset(!rst_n),
    .ce(entry_c0_execute),
    .sel(2'd3),
    .a(c0_int_addsub__w7__s7__s7__VLUT7_fu0_a_drive),
    .b(7'd0),
    .y(c0_int_addsub__w7__s7__s7__VLUT7_fu0_y)
);

// FU c0.int_shift__w6__s6__u1__a5f4p0__VLUT9[0]
wire [5:0] c0_int_shift__w6__s6__u1__a5f4p0__VLUT9_fu0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(6),
    .SHIFT_W(5),
    .OUT_WIDTH(6),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) c0_int_shift__w6__s6__u1__a5f4p0__VLUT9_fu0_u (
    .clk(clk),
    .reset(!rst_n),
    .ce(entry_c1_execute),
    .sel(2'd0),
    .a(c0_int_shift__w6__s6__u1__a5f4p0__VLUT9_fu0_p0_arm0),
    .shamt({1'b0, 1'b0, 1'b1, 1'b0, 1'($unsigned(c0_int_shift__w6__s6__u1__a5f4p0__VLUT9_fu0_p1_arm0) >> 0)}),
    .y(c0_int_shift__w6__s6__u1__a5f4p0__VLUT9_fu0_y)
);

wire [16:0] rescaled_b23000001_c1_s291 = $unsigned($signed(c0_int_addsub__w17__s17__s17__VLUT17_fu0_y));
wire [16:0] rescaled_b23000001_c1_s292 = $unsigned($signed(c0_int_addsub__w17__s17__s17__VLUT17_fu1_y));
wire [16:0] rescaled_b23000001_c2_s56 = $unsigned($signed({{10{c0_int_addsub__w7__s7__s7__VLUT7_fu0_y[6]}}, c0_int_addsub__w7__s7__s7__VLUT7_fu0_y}));
// Producer-qualified local completion-value registers
reg lreg_b23000001_c0_s11_11;
reg lreg_b23000001_c0_s15_15;
reg lreg_b23000001_c0_s16_16;
reg lreg_b23000001_c0_s17_17;
reg lreg_b23000001_c0_s18_18;
reg lreg_b23000001_c0_s21_21;
reg lreg_b23000001_c0_s22_22;
reg lreg_b23000001_c0_s23_23;
reg lreg_b23000001_c0_s26_26;
reg lreg_b23000001_c0_s27_27;
reg lreg_b23000001_c0_s28_28;
reg lreg_b23000001_c0_s34_34;
reg [3:0] lreg_b23000001_c0_s36_36;
reg [3:0] lreg_b23000001_c0_s38_38;
reg lreg_b23000001_c0_s41_41;
reg lreg_b23000001_c0_s44_44;
reg lreg_b23000001_c0_s45_45;
reg lreg_b23000001_c0_s48_48;
reg lreg_b23000001_c0_s51_51;
reg lreg_b23000001_c0_s52_52;
reg lreg_b23000001_c0_s53_53;
reg [31:0] lreg_b23000001_c0_s54_54;
reg lreg_b23000001_c0_s59_59;
reg lreg_b23000001_c0_s60_60;
reg lreg_b23000001_c0_s62_62;
reg lreg_b23000001_c0_s65_65;
reg lreg_b23000001_c0_s66_66;
reg lreg_b23000001_c0_s68_68;
reg lreg_b23000001_c0_s71_71;
reg lreg_b23000001_c1_s67_67;
reg lreg_b23000001_c1_s68_68;
reg [31:0] lreg_b23000001_c1_s86_86;
reg [31:0] lreg_b23000001_c1_s88_88;
reg lreg_b23000001_c1_s120_120;
reg [3:0] lreg_b23000001_c1_s154_154;
reg [3:0] lreg_b23000001_c1_s155_155;
reg lreg_b23000001_c1_s166_166;
reg lreg_b23000001_c1_s169_169;
reg lreg_b23000001_c1_s177_177;
reg [3:0] lreg_b23000001_c1_s179_179;
reg lreg_b23000001_c1_s180_180;
reg lreg_b23000001_c1_s181_181;
reg lreg_b23000001_c1_s182_182;
reg lreg_b23000001_c1_s183_183;
reg lreg_b23000001_c1_s184_184;
reg lreg_b23000001_c1_s185_185;
reg lreg_b23000001_c1_s187_187;
reg lreg_b23000001_c1_s197_197;
reg [31:0] lreg_b23000001_c1_s210_210;
reg [31:0] lreg_b23000001_c1_s211_211;
reg [31:0] lreg_b23000001_c1_s212_212;
reg [31:0] lreg_b23000001_c1_s213_213;
reg [31:0] lreg_b23000001_c1_s214_214;
reg [31:0] lreg_b23000001_c1_s215_215;
reg [31:0] lreg_b23000001_c1_s216_216;
reg lreg_b23000001_c1_s233_233;
reg [5:0] lreg_b23000001_c1_s234_234;
// Packed logical bits, high-to-low:
//   [27:0]
reg [27:0] lreg_b23000001_c1_s238_238;
reg [31:0] lreg_b23000001_c1_s255_255;
reg [31:0] lreg_b23000001_c1_s263_263;
reg [31:0] lreg_b23000001_c1_s264_264;
reg lreg_b23000001_c1_s266_266;
reg [31:0] lreg_b23000001_c1_s270_270;
reg [31:0] lreg_b23000001_c1_s271_271;
reg lreg_b23000001_c1_s272_272;
reg [16:0] lreg_b23000001_c1_s291_291;
reg [16:0] lreg_b23000001_c1_s292_292;
reg lreg_b23000001_c1_s293_293;
reg [31:0] lreg_b23000001_c1_s294_294;
reg [31:0] lreg_b23000001_c1_s295_295;
reg [31:0] lreg_b23000001_c1_s296_296;
reg [31:0] lreg_b23000001_c1_s297_297;
reg [31:0] lreg_b23000001_c1_s298_298;
reg [31:0] lreg_b23000001_c1_s299_299;
reg [31:0] lreg_b23000001_c1_s300_300;
reg [31:0] lreg_b23000001_c1_s301_301;
reg lreg_b23000001_c1_s305_305;
reg lreg_b23000001_c1_s307_307;
reg lreg_b23000001_c1_s325_325;
reg lreg_b23000001_c1_s330_330;

assign stream_pin_endpoint0_available = endpoint0_available;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_consume;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_ready = 1'd0;
assign stream_pin_endpoint0_field0 = stream_pin_endpoint0_ingress0;
assign stream_pin_endpoint0_field1 = stream_pin_endpoint0_ingress1;
assign stream_pin_endpoint0_field2 = stream_pin_endpoint0_ingress2;
assign stream_pin_endpoint0_opportunity_complete = endpoint0_opportunity_complete;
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
assign stream_pin_endpoint2_available = endpoint2_valid;
assign stream_pin_endpoint2_handshake = endpoint2_handshake;
assign stream_pin_endpoint2_consume = endpoint2_handshake;
assign stream_pin_endpoint2_drained = 1'd1;
assign stream_pin_endpoint2_valid = endpoint2_valid;
assign stream_pin_endpoint2_ready = endpoint2_ready;
assign stream_pin_endpoint2_field0 = input_home_p2_head0;
assign stream_pin_endpoint2_field1 = input_home_p2_head1;
assign stream_pin_endpoint2_field2 = input_home_p2_head2;
assign stream_pin_endpoint2_field3 = input_home_p2_head3;
assign stream_pin_endpoint2_field4 = input_home_p2_head4;
assign stream_pin_endpoint2_field5 = input_home_p2_head5;
assign stream_pin_endpoint2_field6 = input_home_p2_head6;
assign stream_pin_endpoint2_field7 = input_home_p2_head7;
assign stream_pin_endpoint2_field8 = input_home_p2_head8;
assign stream_pin_endpoint2_field9 = input_home_p2_head9;
assign stream_pin_endpoint5_available = stream_pin_endpoint5_peer;
assign stream_pin_endpoint5_handshake = endpoint5_handshake;
assign stream_pin_endpoint5_consume = endpoint5_handshake;
assign stream_pin_endpoint5_drained = 1'd1;
assign stream_pin_endpoint5_valid = stream_pin_endpoint5_peer;
assign stream_pin_endpoint5_ready = endpoint5_ready;
assign stream_pin_endpoint5_field0 = stream_pin_endpoint5_ingress0;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = 1'd0;
assign stream_pin_endpoint3_quota = 1'd0;
assign stream_pin_endpoint3_enqueue = stream_offer_b1_c2_p3;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_reserved_next = 1'd0;
assign stream_pin_endpoint3_quota_next = 1'd0;
assign stream_pin_endpoint3_field0 = direct_out_b23000001_c2_s57_use_e2_exclude_c2_s57;
assign stream_pin_endpoint3_field1 = stream_payload_b1_c2_p3_r0_f1;
assign stream_pin_endpoint3_field2 = stream_payload_b1_c2_p3_r0_f2;
assign stream_pin_endpoint3_field3 = direct_out_b23000001_c2_s58_use_e2_exclude_c2_s58;
assign stream_pin_endpoint3_field4 = stream_payload_b1_c2_p3_r0_f4;
assign stream_pin_endpoint3_field5 = stream_payload_b1_c2_p3_r0_f5;
assign stream_pin_endpoint3_field6 = stream_payload_b1_c2_p3_r0_f6;
assign stream_pin_endpoint3_field7 = stream_payload_b1_c2_p3_r0_f7;
assign stream_pin_endpoint3_field8 = stream_payload_b1_c2_p3_r0_f8;
assign stream_pin_endpoint3_field9 = stream_payload_b1_c2_p3_r0_f9;
assign stream_pin_endpoint4_consume = 1'd0;
assign stream_pin_endpoint4_ready = 1'd0;
assign stream_pin_endpoint4_reserved = 1'd0;
assign stream_pin_endpoint4_quota = 1'd0;
assign stream_pin_endpoint4_enqueue = stream_offer_b1_c2_p4;
assign stream_pin_endpoint4_release = 1'd0;
assign stream_pin_endpoint4_publication = 1'd1;
assign stream_pin_endpoint4_reserved_next = 1'd0;
assign stream_pin_endpoint4_quota_next = 1'd0;
assign stream_pin_endpoint4_field0 = stream_payload_b1_c2_p4_r0_f0;
assign stream_pin_endpoint4_field1 = stream_payload_b1_c2_p4_r0_f1;
assign stream_pin_endpoint4_field2 = stream_payload_b1_c2_p4_r0_f2;
assign stream_pin_endpoint6_consume = 1'd0;
assign stream_pin_endpoint6_ready = 1'd0;
assign stream_pin_endpoint6_reserved = 1'd0;
assign stream_pin_endpoint6_quota = 1'd0;
assign stream_pin_endpoint6_enqueue = endpoint6_enqueue;
assign stream_pin_endpoint6_release = 1'd0;
assign stream_pin_endpoint6_publication = 1'd1;
assign stream_pin_endpoint6_reserved_next = 1'd0;
assign stream_pin_endpoint6_quota_next = 1'd0;
assign stream_pin_endpoint6_field0 = stream_enqueue_p6_field0;
assign stream_pin_endpoint6_field1 = stream_enqueue_p6_field1;
assign stream_pin_endpoint6_field2 = stream_enqueue_p6_field2;
assign stream_pin_endpoint6_field3 = stream_enqueue_p6_field3;
assign stream_pin_endpoint6_field4 = 32'd0;
assign stream_pin_endpoint6_field5 = 32'd0;
assign stream_pin_endpoint6_field6 = 32'd0;
assign stream_pin_endpoint6_field7 = 32'd0;
`ifdef SIDERIX_OBSERVE
string siderix_opportunity_origin_rx;
always_comb if (siderix_stream_rx == "") siderix_opportunity_origin_rx = "";
else siderix_opportunity_origin_rx = {"opportunity:", siderix_stream_rx};
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (endpoint0_opportunity_complete)) begin
    if (siderix_opportunity_origin_rx == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_opportunity_origin_rx, $unsigned(stream_pin_endpoint0_peer), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_opportunity_origin_rx, $unsigned(stream_pin_endpoint0_peer), siderix_clock);
end
`endif
assign direct_out_b23000001_c1_s96_use_e1_exclude_c1_s96 = (lreg_b23000001_c0_s54_54 - pipeline_b1_v4134_g0_read_e1_w32s);
assign direct_out_b23000001_c1_s99_use_e1_exclude_c1_s99 = (lreg_b23000001_c0_s11_11 | lreg_b23000001_c0_s60_60);
assign direct_out_b23000001_c1_s104_use_e1_exclude_c1_s104 = (direct_out_b23000001_c1_s103_use_e1_exclude_c1_s103 & lreg_b23000001_c0_s16_16);
assign direct_out_b23000001_c1_s95_use_e1_exclude_c1_s95 = (lreg_b23000001_c0_s54_54 - pipeline_b1_v4135_g0_read_e1_w32s);
assign direct_out_b23000001_c1_s101_use_e1_exclude_c1_s101 = (lreg_b23000001_c0_s15_15 | lreg_b23000001_c0_s60_60);
assign direct_out_b23000001_c1_s106_use_e1_exclude_c1_s106 = (direct_out_b23000001_c1_s105_use_e1_exclude_c1_s105 & lreg_b23000001_c0_s17_17);
assign direct_out_b23000001_c1_s107_use_e1_exclude_c1_s107 = (lreg_b23000001_c0_s21_21 | direct_out_b23000001_c1_s106_use_e1_exclude_c1_s106);
assign direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 = (direct_out_b23000001_c1_s109_use_e1_exclude_c1_s109 & lreg_b23000001_c0_s62_62);
assign entry_stream_request_i237_r0 = lreg_b23000001_c1_s293_293;
wire direct_out_b23000001_c2_s46_use_e2_exclude_c2_s46 = (|{{26{1'b0}}, lreg_b23000001_c1_s234_234});
assign direct_out_b23000001_c2_s55_use_e2_exclude_c2_s55 = (direct_out_b23000001_c2_s46_use_e2_exclude_c2_s46 & lreg_b23000001_c1_s120_120);
assign direct_out_b23000001_c1_s163_use_e1_exclude_c1_s163 = (pipeline_b1_v4111_g0_read_e1_w1u ? stream_capture_b1_c1_p6_i639_offer_credit : 1'd0);
assign direct_out_b23000001_c1_s168_use_e1_exclude_c1_s168 = (direct_out_b23000001_c1_s56_use_e1_exclude_c1_s56 ? stream_capture_b1_c1_p6_i639_offer_credit : 1'd0);
assign direct_out_b23000001_c1_s167_use_e1_exclude_c1_s167 = (direct_out_b23000001_c1_s51_use_e1_exclude_c1_s51 ? stream_capture_b1_c1_p6_i639_offer_credit : 1'd0);
assign entry_r0_admit = (rst_n & ((entry_r0_live & entry_r0_pending_q) & (!entry_phase_q)));
assign direct_out_b23000001_c0_s55_use_e0_exclude_c0_s55 = {{31{1'b0}}, endpoint0_input2_snapshot_observed};
assign direct_out_b23000001_c0_s56_use_e0_exclude_c0_s56 = {{31{1'b0}}, endpoint0_input3_snapshot_observed};
assign direct_out_b23000001_c0_s69_use_e0_exclude_c0_s69 = (direct_out_b23000001_c0_s18_use_e0_exclude_c0_s18 | endpoint2_valid);
wire direct_out_b23000001_c1_s20_use_e1_exclude_c1_s20 = (pipeline_b1_v4171_g0_read_e1_w1u & lreg_b23000001_c0_s16_16);
wire direct_out_b23000001_c1_s23_use_e1_exclude_c1_s23 = (pipeline_b1_v4171_g0_read_e1_w1u & lreg_b23000001_c0_s17_17);
assign direct_out_b23000001_c1_s33_use_e1_exclude_c1_s33 = (direct_out_b23000001_c1_s32_use_e1_exclude_c1_s32 & lreg_b23000001_c0_s41_41);
assign direct_out_b23000001_c1_s34_use_e1_exclude_c1_s34 = (!lreg_b23000001_c0_s22_22);
assign direct_out_b23000001_c1_s48_use_e1_exclude_c1_s48 = (direct_out_b23000001_c1_s45_use_e1_exclude_c1_s45 & lreg_b23000001_c0_s27_27);
assign direct_out_b23000001_c1_s69_use_e1_exclude_c1_s69 = (lreg_b23000001_c0_s44_44 ? 3'd5 : 3'd1);
assign direct_out_b23000001_c1_s70_use_e1_exclude_c1_s70 = (lreg_b23000001_c0_s45_45 ? 4'd10 : 4'd2);
wire direct_out_b23000001_c1_s112_use_e1_exclude_c1_s112 = (lreg_b23000001_c0_s18_18 ? stream_capture_b1_c1_p1_present : 1'd0);
wire direct_out_b23000001_c1_s124_use_e1_exclude_c1_s124 = (lreg_b23000001_c0_s22_22 & direct_out_b23000001_c1_s97_use_e1_exclude_c1_s97);
assign direct_out_b23000001_c1_s125_use_e1_exclude_c1_s125 = (lreg_b23000001_c0_s23_23 & direct_out_b23000001_c1_s121_use_e1_exclude_c1_s121);
wire direct_out_b23000001_c1_s127_use_e1_exclude_c1_s127 = (lreg_b23000001_c0_s27_27 & direct_out_b23000001_c1_s98_use_e1_exclude_c1_s98);
assign direct_out_b23000001_c1_s128_use_e1_exclude_c1_s128 = (lreg_b23000001_c0_s28_28 & direct_out_b23000001_c1_s121_use_e1_exclude_c1_s121);
assign direct_out_b23000001_c1_s131_use_e1_exclude_c1_s131 = (lreg_b23000001_c0_s26_26 & direct_out_b23000001_c1_s124_use_e1_exclude_c1_s124);
assign direct_out_b23000001_c1_s133_use_e1_exclude_c1_s133 = (lreg_b23000001_c0_s34_34 & direct_out_b23000001_c1_s127_use_e1_exclude_c1_s127);
assign direct_out_b23000001_c1_s135_use_e1_exclude_c1_s135 = (direct_out_b23000001_c1_s20_use_e1_exclude_c1_s20 | lreg_b23000001_c0_s60_60);
assign direct_out_b23000001_c1_s136_use_e1_exclude_c1_s136 = (lreg_b23000001_c0_s65_65 | direct_out_b23000001_c1_s132_use_e1_exclude_c1_s132);
assign direct_out_b23000001_c1_s137_use_e1_exclude_c1_s137 = (direct_out_b23000001_c1_s23_use_e1_exclude_c1_s23 | lreg_b23000001_c0_s60_60);
assign direct_out_b23000001_c1_s138_use_e1_exclude_c1_s138 = (lreg_b23000001_c0_s66_66 | direct_out_b23000001_c1_s134_use_e1_exclude_c1_s134);
assign direct_out_b23000001_c1_s140_use_e1_exclude_c1_s140 = (direct_out_b23000001_c1_s98_use_e1_exclude_c1_s98 & lreg_b23000001_c0_s16_16);
assign direct_out_b23000001_c1_s142_use_e1_exclude_c1_s142 = (direct_out_b23000001_c1_s97_use_e1_exclude_c1_s97 & lreg_b23000001_c0_s17_17);
assign direct_out_b23000001_c1_s144_use_e1_exclude_c1_s144 = (lreg_b23000001_c0_s17_17 | direct_out_b23000001_c1_s139_use_e1_exclude_c1_s139);
assign direct_out_b23000001_c1_s151_use_e1_exclude_c1_s151 = (lreg_b23000001_c0_s11_11 ? 4'd0 : direct_out_b23000001_c1_s145_use_e1_exclude_c1_s145);
assign direct_out_b23000001_c1_s153_use_e1_exclude_c1_s153 = (lreg_b23000001_c0_s15_15 ? 4'd0 : direct_out_b23000001_c1_s146_use_e1_exclude_c1_s146);
assign direct_out_b23000001_c1_s156_use_e1_exclude_c1_s156 = (lreg_b23000001_c0_s18_18 & direct_out_b23000001_c1_s150_use_e1_exclude_c1_s150);
assign direct_out_b23000001_c1_s158_use_e1_exclude_c1_s158 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? lreg_b23000001_c0_s36_36 : lreg_b23000001_c0_s38_38);
assign direct_out_b23000001_c1_s159_use_e1_exclude_c1_s159 = (lreg_b23000001_c0_s18_18 & direct_out_b23000001_c1_s152_use_e1_exclude_c1_s152);
assign direct_out_b23000001_c1_s161_use_e1_exclude_c1_s161 = (direct_out_b23000001_c1_s149_use_e1_exclude_c1_s149 ? lreg_b23000001_c0_s38_38 : lreg_b23000001_c0_s36_36);
assign direct_out_b23000001_c1_s208_use_e1_exclude_c1_s208 = (!lreg_b23000001_c0_s60_60);
assign direct_out_b23000001_c1_s209_use_e1_exclude_c1_s209 = (lreg_b23000001_c0_s68_68 & direct_out_b23000001_c1_s207_use_e1_exclude_c1_s207);
assign direct_out_b23000001_c1_s226_use_e1_exclude_c1_s226 = (lreg_b23000001_c0_s23_23 & direct_out_b23000001_c1_s222_use_e1_exclude_c1_s222);
assign direct_out_b23000001_c1_s227_use_e1_exclude_c1_s227 = (lreg_b23000001_c0_s28_28 & direct_out_b23000001_c1_s224_use_e1_exclude_c1_s224);
assign direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233 = (lreg_b23000001_c0_s71_71 & stream_pin_endpoint3_offer_credit);
wire [5:0] direct_out_b23000001_c1_s234_use_e1_exclude_c1_s234 = (c0_int_shift__w6__s6__u1__a5f4p0__VLUT9_fu0_y | {{2{1'b0}}, direct_out_b23000001_c1_s232_use_e1_exclude_c1_s232});
assign direct_out_b23000001_c1_s243_use_e1_exclude_c1_s243 = (lreg_b23000001_c0_s27_27 & direct_out_b23000001_c1_s239_use_e1_exclude_c1_s239);
assign direct_out_b23000001_c1_s244_use_e1_exclude_c1_s244 = (lreg_b23000001_c0_s22_22 & direct_out_b23000001_c1_s240_use_e1_exclude_c1_s240);
assign direct_out_b23000001_c1_s250_use_e1_exclude_c1_s250 = (stream_capture_b1_c1_p5_present & lreg_b23000001_c0_s48_48);
assign direct_out_b23000001_c1_s251_use_e1_exclude_c1_s251 = (pipeline_b1_v4162_g0_read_e1_w1u & stream_capture_b1_c1_p5_present);
assign direct_out_b23000001_c1_s258_use_e1_exclude_c1_s258 = (lreg_b23000001_c0_s51_51 | direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110);
assign direct_out_b23000001_c1_s261_use_e1_exclude_c1_s261 = (lreg_b23000001_c0_s52_52 & direct_out_b23000001_c1_s221_use_e1_exclude_c1_s221);
assign direct_out_b23000001_c1_s262_use_e1_exclude_c1_s262 = (lreg_b23000001_c0_s53_53 & direct_out_b23000001_c1_s223_use_e1_exclude_c1_s223);
assign direct_out_b23000001_c1_s265_use_e1_exclude_c1_s265 = (!stream_capture_b1_c1_p5_present);
assign direct_out_b23000001_c1_s283_use_e1_exclude_c1_s283 = (lreg_b23000001_c0_s22_22 & direct_out_b23000001_c1_s279_use_e1_exclude_c1_s279);
assign direct_out_b23000001_c1_s284_use_e1_exclude_c1_s284 = (lreg_b23000001_c0_s27_27 & direct_out_b23000001_c1_s281_use_e1_exclude_c1_s281);
wire direct_out_b23000001_c1_s289_use_e1_exclude_c1_s289 = (lreg_b23000001_c0_s59_59 | direct_out_b23000001_c1_s267_use_e1_exclude_c1_s267);
assign direct_out_b23000001_c1_s304_use_e1_exclude_c1_s304 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 & lreg_b23000001_c0_s18_18);
wire direct_out_b23000001_c1_s316_use_e1_exclude_c1_s316 = (stream_capture_b1_c1_p5_present ? lreg_b23000001_c0_s48_48 : direct_out_b23000001_c1_s315_use_e1_exclude_c1_s315);
wire direct_out_b23000001_c1_s318_use_e1_exclude_c1_s318 = (direct_out_b23000001_c1_s289_use_e1_exclude_c1_s289 & lreg_b23000001_c0_s18_18);
assign direct_out_b23000001_c1_s325_use_e1_exclude_c1_s325 = (lreg_b23000001_c0_s18_18 & direct_out_b23000001_c1_s112_use_e1_exclude_c1_s112);
assign direct_out_b23000001_c1_s328_use_e1_exclude_c1_s328 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? entry_write_1_1_4538_data : 32'd2);
assign direct_out_b23000001_c1_s331_use_e1_exclude_c1_s331 = (entry_write_1_1_4298_data >> 16);
assign direct_out_b23000001_c1_s333_use_e1_exclude_c1_s333 = (entry_write_1_1_4298_data & 32'd4261478399);
assign pipeline_b1_v4295_g0_completion_e1_w16s = entry_write_1_1_4295_data[15:0];
assign direct_out_b23000001_c1_s336_use_e1_exclude_c1_s336 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? entry_write_1_1_4292_data : pipeline_b1_v4117_g0_read_e1_w32s);
assign direct_out_b23000001_c1_s337_use_e1_exclude_c1_s337 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? entry_write_1_1_4291_data : pipeline_b1_v4116_g0_read_e1_w32s);
assign direct_out_b23000001_c1_s338_use_e1_exclude_c1_s338 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? entry_write_1_1_4297_data : pipeline_b1_v4119_g0_read_e1_w32s);
assign direct_out_b23000001_c1_s339_use_e1_exclude_c1_s339 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? entry_write_1_1_4296_data : pipeline_b1_v4118_g0_read_e1_w32s);
assign direct_out_b23000001_c1_s340_use_e1_exclude_c1_s340 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? entry_write_1_1_4293_data : pipeline_b1_v4156_g0_read_e1_w32s);
assign direct_out_b23000001_c1_s341_use_e1_exclude_c1_s341 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? entry_write_1_1_4294_data : pipeline_b1_v4157_g0_read_e1_w32s);
assign direct_out_b23000001_c1_s342_use_e1_exclude_c1_s342 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? entry_write_1_1_4295_data : pipeline_b1_v4158_g0_read_e1_w32s);
assign direct_out_b23000001_c1_s343_use_e1_exclude_c1_s343 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? entry_write_1_1_4538_data : pipeline_b1_v4163_g0_read_e1_w32s);
assign direct_out_b23000001_c1_s344_use_e1_exclude_c1_s344 = (direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110 ? entry_write_1_1_4299_data : pipeline_b1_v4167_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s346_use_e1_exclude_c1_s346 = (direct_out_b23000001_c1_s305_use_e1_exclude_c1_s305 ? entry_write_1_1_4294_data : pipeline_b1_v4127_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s347_use_e1_exclude_c1_s347 = (direct_out_b23000001_c1_s305_use_e1_exclude_c1_s305 ? entry_write_1_1_4293_data : pipeline_b1_v4129_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s352_use_e1_exclude_c1_s352 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? entry_write_1_1_4294_data : pipeline_b1_v4126_g0_read_e1_w32s);
wire [31:0] direct_out_b23000001_c1_s353_use_e1_exclude_c1_s353 = (direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 ? entry_write_1_1_4293_data : pipeline_b1_v4128_g0_read_e1_w32s);
wire direct_out_b23000001_c2_s2_use_e2_exclude_c2_s2 = (direct_out_b23000001_c2_s1_use_e2_exclude_c2_s1 & lreg_b23000001_c1_s67_67);
wire direct_out_b23000001_c2_s3_use_e2_exclude_c2_s3 = (direct_out_b23000001_c2_s1_use_e2_exclude_c2_s1 & lreg_b23000001_c1_s68_68);
assign direct_out_b23000001_c2_s4_use_e2_exclude_c2_s4 = ($unsigned(32'd4) < $unsigned({{28{1'b0}}, lreg_b23000001_c1_s179_179}));
assign direct_out_b23000001_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{28{1'b0}}, lreg_b23000001_c1_s179_179}) == $unsigned(32'd4));
assign direct_out_b23000001_c2_s6_use_e2_exclude_c2_s6 = ($unsigned({{28{1'b0}}, lreg_b23000001_c1_s179_179}) == $unsigned(32'd3));
assign direct_out_b23000001_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{28{1'b0}}, lreg_b23000001_c1_s179_179}) == $unsigned(32'd2));
assign direct_out_b23000001_c2_s8_use_e2_exclude_c2_s8 = ($unsigned({{28{1'b0}}, lreg_b23000001_c1_s179_179}) == $unsigned(32'd1));
assign direct_out_b23000001_c2_s9_use_e2_exclude_c2_s9 = (!(|{{28{1'b0}}, lreg_b23000001_c1_s179_179}));
assign direct_out_b23000001_c2_s10_use_e2_exclude_c2_s10 = (lreg_b23000001_c1_s197_197 ? lreg_b23000001_c1_s180_180 : 1'd0);
assign direct_out_b23000001_c2_s11_use_e2_exclude_c2_s11 = (lreg_b23000001_c1_s197_197 ? lreg_b23000001_c1_s181_181 : 1'd0);
assign direct_out_b23000001_c2_s12_use_e2_exclude_c2_s12 = (lreg_b23000001_c1_s197_197 ? lreg_b23000001_c1_s182_182 : 1'd0);
assign direct_out_b23000001_c2_s13_use_e2_exclude_c2_s13 = (lreg_b23000001_c1_s197_197 ? lreg_b23000001_c1_s183_183 : 1'd0);
assign direct_out_b23000001_c2_s14_use_e2_exclude_c2_s14 = (lreg_b23000001_c1_s197_197 ? lreg_b23000001_c1_s184_184 : 1'd0);
assign direct_out_b23000001_c2_s15_use_e2_exclude_c2_s15 = (lreg_b23000001_c1_s197_197 ? lreg_b23000001_c1_s185_185 : 1'd0);
assign direct_out_b23000001_c2_s16_use_e2_exclude_c2_s16 = (lreg_b23000001_c1_s187_187 & lreg_b23000001_c1_s177_177);
wire [1:0] direct_out_b23000001_c2_s23_use_e2_exclude_c2_s23 = ({{1{1'b0}}, lreg_b23000001_c1_s169_169} + {{1{1'b0}}, lreg_b23000001_c1_s166_166});
assign direct_out_b23000001_c2_s30_use_e2_exclude_c2_s30 = ({{31{1'b0}}, lreg_b23000001_c1_s233_233} & {{31{1'b0}}, direct_out_b23000001_c2_s2_use_e2_exclude_c2_s2});
assign direct_out_b23000001_c2_s31_use_e2_exclude_c2_s31 = ({{31{1'b0}}, lreg_b23000001_c1_s233_233} & {{31{1'b0}}, direct_out_b23000001_c2_s3_use_e2_exclude_c2_s3});
assign direct_out_b23000001_c2_s34_use_e2_exclude_c2_s34 = (lreg_b23000001_c1_s216_216 + {{30{1'b0}}, direct_out_b23000001_c2_s23_use_e2_exclude_c2_s23});
assign direct_out_b23000001_c2_s35_use_e2_exclude_c2_s35 = (lreg_b23000001_c1_s210_210 + {{30{1'b0}}, direct_out_b23000001_c2_s24_use_e2_exclude_c2_s24});
assign direct_out_b23000001_c2_s36_use_e2_exclude_c2_s36 = (lreg_b23000001_c1_s211_211 + {{30{1'b0}}, direct_out_b23000001_c2_s25_use_e2_exclude_c2_s25});
assign direct_out_b23000001_c2_s37_use_e2_exclude_c2_s37 = (lreg_b23000001_c1_s212_212 + {{30{1'b0}}, direct_out_b23000001_c2_s26_use_e2_exclude_c2_s26});
assign direct_out_b23000001_c2_s38_use_e2_exclude_c2_s38 = (lreg_b23000001_c1_s213_213 + {{30{1'b0}}, direct_out_b23000001_c2_s27_use_e2_exclude_c2_s27});
assign direct_out_b23000001_c2_s39_use_e2_exclude_c2_s39 = (lreg_b23000001_c1_s214_214 + {{30{1'b0}}, direct_out_b23000001_c2_s28_use_e2_exclude_c2_s28});
assign direct_out_b23000001_c2_s40_use_e2_exclude_c2_s40 = (lreg_b23000001_c1_s215_215 + {{30{1'b0}}, direct_out_b23000001_c2_s29_use_e2_exclude_c2_s29});
wire [31:0] direct_out_b23000001_c2_s41_use_e2_exclude_c2_s41 = ({{4{lreg_b23000001_c1_s238_238[27]}}, lreg_b23000001_c1_s238_238} << 4);
assign direct_out_b23000001_c2_s42_use_e2_exclude_c2_s42 = (direct_out_b23000001_c2_s41_use_e2_exclude_c2_s41 + {{28{1'b0}}, lreg_b23000001_c1_s179_179});
wire [31:0] direct_out_b23000001_c2_s43_use_e2_exclude_c2_s43 = (lreg_b23000001_c1_s272_272 ? lreg_b23000001_c1_s264_264 : pipeline_b1_v4107_g0_read_e2_w32s);
wire [31:0] direct_out_b23000001_c2_s44_use_e2_exclude_c2_s44 = (lreg_b23000001_c1_s272_272 ? lreg_b23000001_c1_s263_263 : pipeline_b1_v4108_g0_read_e2_w32s);
assign direct_out_b23000001_c2_s45_use_e2_exclude_c2_s45 = (lreg_b23000001_c1_s272_272 ? lreg_b23000001_c1_s255_255 : pipeline_b1_v4109_g0_read_e2_w32s);
wire [3:0] direct_out_b23000001_c2_s47_use_e2_exclude_c2_s47 = (lreg_b23000001_c1_s272_272 ? lreg_b23000001_c1_s154_154 : pipeline_b1_v4110_g0_read_e2_w4u);
assign direct_out_b23000001_c2_s48_use_e2_exclude_c2_s48 = ($unsigned(direct_out_b23000001_c2_s34_use_e2_exclude_c2_s34) < $unsigned(lreg_b23000001_c1_s216_216));
assign direct_out_b23000001_c2_s49_use_e2_exclude_c2_s49 = ($unsigned(direct_out_b23000001_c2_s35_use_e2_exclude_c2_s35) < $unsigned(lreg_b23000001_c1_s210_210));
assign direct_out_b23000001_c2_s50_use_e2_exclude_c2_s50 = ($unsigned(direct_out_b23000001_c2_s36_use_e2_exclude_c2_s36) < $unsigned(lreg_b23000001_c1_s211_211));
assign direct_out_b23000001_c2_s51_use_e2_exclude_c2_s51 = ($unsigned(direct_out_b23000001_c2_s37_use_e2_exclude_c2_s37) < $unsigned(lreg_b23000001_c1_s212_212));
assign direct_out_b23000001_c2_s52_use_e2_exclude_c2_s52 = ($unsigned(direct_out_b23000001_c2_s38_use_e2_exclude_c2_s38) < $unsigned(lreg_b23000001_c1_s213_213));
assign direct_out_b23000001_c2_s53_use_e2_exclude_c2_s53 = ($unsigned(direct_out_b23000001_c2_s39_use_e2_exclude_c2_s39) < $unsigned(lreg_b23000001_c1_s214_214));
assign direct_out_b23000001_c2_s54_use_e2_exclude_c2_s54 = ($unsigned(direct_out_b23000001_c2_s40_use_e2_exclude_c2_s40) < $unsigned(lreg_b23000001_c1_s215_215));
assign direct_out_b23000001_c2_s57_use_e2_exclude_c2_s57 = (lreg_b23000001_c1_s233_233 ? pipeline_b1_v4166_g0_read_e2_w32s : lreg_b23000001_c1_s88_88);
assign direct_out_b23000001_c2_s58_use_e2_exclude_c2_s58 = (lreg_b23000001_c1_s233_233 ? pipeline_b1_v4159_g0_read_e2_w32s : lreg_b23000001_c1_s86_86);
assign direct_out_b23000001_c2_s59_use_e2_exclude_c2_s59 = (lreg_b23000001_c1_s266_266 & lreg_b23000001_c1_s187_187);
wire [31:0] direct_out_b23000001_c2_s60_use_e2_exclude_c2_s60 = (direct_out_b23000001_c2_s59_use_e2_exclude_c2_s59 ? lreg_b23000001_c1_s271_271 : direct_out_b23000001_c2_s43_use_e2_exclude_c2_s43);
wire [31:0] direct_out_b23000001_c2_s61_use_e2_exclude_c2_s61 = (direct_out_b23000001_c2_s59_use_e2_exclude_c2_s59 ? lreg_b23000001_c1_s270_270 : direct_out_b23000001_c2_s44_use_e2_exclude_c2_s44);
wire [3:0] direct_out_b23000001_c2_s63_use_e2_exclude_c2_s63 = (direct_out_b23000001_c2_s59_use_e2_exclude_c2_s59 ? lreg_b23000001_c1_s155_155 : direct_out_b23000001_c2_s47_use_e2_exclude_c2_s47);
wire [31:0] direct_out_b23000001_c2_s71_use_e2_exclude_c2_s71 = (lreg_b23000001_c1_s325_325 ? pipeline_b1_v4290_g0_read_e2_w32s : pipeline_b1_v4096_g0_read_e2_w32s);
wire [31:0] direct_out_b23000001_c2_s72_use_e2_exclude_c2_s72 = (lreg_b23000001_c1_s325_325 ? pipeline_b1_v4289_g0_read_e2_w32s : pipeline_b1_v4097_g0_read_e2_w32s);
wire [31:0] direct_out_b23000001_c2_s73_use_e2_exclude_c2_s73 = (lreg_b23000001_c1_s325_325 ? pipeline_b1_v4288_g0_read_e2_w32s : pipeline_b1_v4098_g0_read_e2_w32s);
wire [31:0] direct_out_b23000001_c2_s74_use_e2_exclude_c2_s74 = (lreg_b23000001_c1_s325_325 ? pipeline_b1_v4287_g0_read_e2_w32s : pipeline_b1_v4099_g0_read_e2_w32s);
wire [31:0] direct_out_b23000001_c2_s75_use_e2_exclude_c2_s75 = (lreg_b23000001_c1_s325_325 ? pipeline_b1_v4286_g0_read_e2_w32s : pipeline_b1_v4159_g0_read_e2_w32s);
wire [31:0] direct_out_b23000001_c2_s76_use_e2_exclude_c2_s76 = (lreg_b23000001_c1_s325_325 ? pipeline_b1_v4285_g0_read_e2_w32s : pipeline_b1_v4160_g0_read_e2_w32s);
wire [31:0] direct_out_b23000001_c2_s77_use_e2_exclude_c2_s77 = (lreg_b23000001_c1_s325_325 ? pipeline_b1_v4284_g0_read_e2_w32s : pipeline_b1_v4161_g0_read_e2_w32s);
wire [31:0] direct_out_b23000001_c2_s78_use_e2_exclude_c2_s78 = (lreg_b23000001_c1_s325_325 ? pipeline_b1_v4694_g0_read_e2_w32s : pipeline_b1_v4166_g0_read_e2_w32s);
assign direct_out_b23000001_c2_s79_use_e2_exclude_c2_s79 = (lreg_b23000001_c1_s330_330 ? direct_out_b23000001_c2_s32_use_e2_exclude_c2_s32 : direct_out_b23000001_c2_s33_use_e2_exclude_c2_s33);
wire [31:0] direct_out_b23000001_c2_s81_use_e2_exclude_c2_s81 = (lreg_b23000001_c1_s305_305 ? direct_out_b23000001_c2_s80_use_e2_exclude_c2_s80 : pipeline_b1_v4135_g0_read_e2_w32s);
wire [31:0] direct_out_b23000001_c2_s82_use_e2_exclude_c2_s82 = (lreg_b23000001_c1_s307_307 ? direct_out_b23000001_c2_s80_use_e2_exclude_c2_s80 : pipeline_b1_v4134_g0_read_e2_w32s);
wire stream_capture_b1_c0_p0_take_r0 = (endpoint0_consume & input_capture_p0_capture_credit);
assign stream_capture_b1_c1_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
assign input_home_p2_capture = (endpoint2_handshake & (input_home_p2_present | (!(entry_r0_c1_commit & direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110))));
assign input_home_p2_pop = ((entry_r0_c1_commit & direct_out_b23000001_c1_s110_use_e1_exclude_c1_s110) & input_home_p2_present);
assign stream_capture_b1_c1_p5_take_r0 = (endpoint5_handshake & (!input_capture_p5_owner_q));
assign stream_payload_b1_c2_p3_r0_f1 = lreg_b23000001_c1_s294_294;
assign stream_payload_b1_c2_p3_r0_f2 = lreg_b23000001_c1_s295_295;
assign stream_payload_b1_c2_p3_r0_f4 = lreg_b23000001_c1_s296_296;
assign stream_payload_b1_c2_p3_r0_f5 = lreg_b23000001_c1_s297_297;
assign stream_payload_b1_c2_p3_r0_f6 = lreg_b23000001_c1_s298_298;
assign stream_payload_b1_c2_p3_r0_f7 = lreg_b23000001_c1_s299_299;
assign stream_payload_b1_c2_p3_r0_f8 = lreg_b23000001_c1_s300_300;
assign stream_payload_b1_c2_p3_r0_f9 = lreg_b23000001_c1_s301_301;
assign stream_payload_b1_c2_p4_r0_f0 = {{7{lreg_b23000001_c1_s291_291[16]}}, lreg_b23000001_c1_s291_291};
assign stream_payload_b1_c2_p4_r0_f1 = {{7{lreg_b23000001_c1_s292_292[16]}}, lreg_b23000001_c1_s292_292};
assign stream_payload_b1_c2_p4_r0_f2 = {{7{rescaled_b23000001_c2_s56[16]}}, rescaled_b23000001_c2_s56};
assign c0_int_addsub__w7__s7__s7__VLUT7_fu0_p0_arm0 = {{1{1'b0}}, lreg_b23000001_c1_s234_234};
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
    if (!rst_n) stream_capture_b1_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c0_p0_full_r0 <= ((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!entry_r0_c0_selected));
    if (!rst_n) endpoint0_publication_phase <= 1'd0;
    else endpoint0_publication_phase <= (endpoint0_publication_phase - 1'd1);
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= (entry_r0_c0_selected & direct_out_b23000001_c0_s18_use_e0_exclude_c0_s18);
    if (!rst_n) input_home_p2_count <= 1'd0;
    else input_home_p2_count <= ((input_home_p2_count - input_home_p2_pop) + input_home_p2_capture);
    input_home_p2_f0_r0 <= ((input_home_p2_capture & (!input_home_p2_remaining)) ? stream_pin_endpoint2_ingress0 : input_home_p2_f0_r0);
    input_home_p2_f1_r0 <= ((input_home_p2_capture & (!input_home_p2_remaining)) ? stream_pin_endpoint2_ingress1 : input_home_p2_f1_r0);
    input_home_p2_f2_r0 <= ((input_home_p2_capture & (!input_home_p2_remaining)) ? stream_pin_endpoint2_ingress2 : input_home_p2_f2_r0);
    input_home_p2_f3_r0 <= ((input_home_p2_capture & (!input_home_p2_remaining)) ? stream_pin_endpoint2_ingress3 : input_home_p2_f3_r0);
    input_home_p2_f4_r0 <= ((input_home_p2_capture & (!input_home_p2_remaining)) ? stream_pin_endpoint2_ingress4 : input_home_p2_f4_r0);
    input_home_p2_f5_r0 <= ((input_home_p2_capture & (!input_home_p2_remaining)) ? stream_pin_endpoint2_ingress5 : input_home_p2_f5_r0);
    input_home_p2_f6_r0 <= ((input_home_p2_capture & (!input_home_p2_remaining)) ? stream_pin_endpoint2_ingress6 : input_home_p2_f6_r0);
    input_home_p2_f7_r0 <= ((input_home_p2_capture & (!input_home_p2_remaining)) ? stream_pin_endpoint2_ingress7 : input_home_p2_f7_r0);
    input_home_p2_f8_r0 <= ((input_home_p2_capture & (!input_home_p2_remaining)) ? stream_pin_endpoint2_ingress8 : input_home_p2_f8_r0);
    input_home_p2_f9_r0 <= ((input_home_p2_capture & (!input_home_p2_remaining)) ? stream_pin_endpoint2_ingress9 : input_home_p2_f9_r0);
    if (!rst_n) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ($unsigned(input_home_p2_next) < $unsigned(1'd1));
    if (!rst_n) input_capture_p5_owner_q <= 1'd0;
    else input_capture_p5_owner_q <= input_capture_p5_next_owner;
    if (!rst_n) endpoint5_ready_q <= 1'd0;
    else endpoint5_ready_q <= entry_r0_c0_selected;
    if (!rst_n) pipeline_b1_v4096_g0_q <= 32'd0;
    else pipeline_b1_v4096_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s71_use_e2_exclude_c2_s71 : pipeline_b1_v4096_g0_q);
    if (!rst_n) pipeline_b1_v4097_g0_q <= 32'd0;
    else pipeline_b1_v4097_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s72_use_e2_exclude_c2_s72 : pipeline_b1_v4097_g0_q);
    if (!rst_n) pipeline_b1_v4098_g0_q <= 32'd0;
    else pipeline_b1_v4098_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s73_use_e2_exclude_c2_s73 : pipeline_b1_v4098_g0_q);
    if (!rst_n) pipeline_b1_v4099_g0_q <= 32'd0;
    else pipeline_b1_v4099_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s74_use_e2_exclude_c2_s74 : pipeline_b1_v4099_g0_q);
    if (!rst_n) pipeline_b1_v4100_g0_q <= 32'd0;
    else pipeline_b1_v4100_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s65_use_e2_exclude_c2_s65 : pipeline_b1_v4100_g0_q);
    if (!rst_n) pipeline_b1_v4101_g0_q <= 32'd0;
    else pipeline_b1_v4101_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s66_use_e2_exclude_c2_s66 : pipeline_b1_v4101_g0_q);
    if (!rst_n) pipeline_b1_v4102_g0_q <= 32'd0;
    else pipeline_b1_v4102_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s67_use_e2_exclude_c2_s67 : pipeline_b1_v4102_g0_q);
    if (!rst_n) pipeline_b1_v4103_g0_q <= 32'd0;
    else pipeline_b1_v4103_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s68_use_e2_exclude_c2_s68 : pipeline_b1_v4103_g0_q);
    if (!rst_n) pipeline_b1_v4104_g0_q <= 32'd0;
    else pipeline_b1_v4104_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s69_use_e2_exclude_c2_s69 : pipeline_b1_v4104_g0_q);
    if (!rst_n) pipeline_b1_v4105_g0_q <= 32'd0;
    else pipeline_b1_v4105_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s70_use_e2_exclude_c2_s70 : pipeline_b1_v4105_g0_q);
    if (!rst_n) pipeline_b1_v4106_g0_q <= 32'd0;
    else pipeline_b1_v4106_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s64_use_e2_exclude_c2_s64 : pipeline_b1_v4106_g0_q);
    if (!rst_n) pipeline_b1_v4107_g0_q <= 32'd0;
    else pipeline_b1_v4107_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s60_use_e2_exclude_c2_s60 : pipeline_b1_v4107_g0_q);
    if (!rst_n) pipeline_b1_v4108_g0_q <= 32'd0;
    else pipeline_b1_v4108_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s61_use_e2_exclude_c2_s61 : pipeline_b1_v4108_g0_q);
    if (!rst_n) pipeline_b1_v4109_g0_q <= 32'd0;
    else pipeline_b1_v4109_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s62_use_e2_exclude_c2_s62 : pipeline_b1_v4109_g0_q);
    if (!rst_n) pipeline_b1_v4110_g0_q <= 4'd0;
    else pipeline_b1_v4110_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s63_use_e2_exclude_c2_s63 : pipeline_b1_v4110_g0_q);
    if (!rst_n) pipeline_b1_v4111_g0_q <= 1'd0;
    else pipeline_b1_v4111_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s303_use_e1_exclude_c1_s303 : pipeline_b1_v4111_g0_q);
    if (!rst_n) pipeline_b1_v4112_g0_q <= 4'd0;
    else pipeline_b1_v4112_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s179_use_e1_exclude_c1_s179 : pipeline_b1_v4112_g0_q);
    if (!rst_n) pipeline_b1_v4113_g0_q <= 32'd0;
    else pipeline_b1_v4113_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s238_use_e1_exclude_c1_s238 : pipeline_b1_v4113_g0_q);
    if (!rst_n) pipeline_b1_v4114_g0_q <= 32'd0;
    else pipeline_b1_v4114_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s270_use_e1_exclude_c1_s270 : pipeline_b1_v4114_g0_q);
    if (!rst_n) pipeline_b1_v4115_g0_q <= 32'd0;
    else pipeline_b1_v4115_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s271_use_e1_exclude_c1_s271 : pipeline_b1_v4115_g0_q);
    if (!rst_n) pipeline_b1_v4116_g0_q <= 32'd0;
    else pipeline_b1_v4116_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s337_use_e1_exclude_c1_s337 : pipeline_b1_v4116_g0_q);
    if (!rst_n) pipeline_b1_v4117_g0_q <= 32'd0;
    else pipeline_b1_v4117_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s336_use_e1_exclude_c1_s336 : pipeline_b1_v4117_g0_q);
    if (!rst_n) pipeline_b1_v4118_g0_q <= 32'd0;
    else pipeline_b1_v4118_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s339_use_e1_exclude_c1_s339 : pipeline_b1_v4118_g0_q);
    if (!rst_n) pipeline_b1_v4119_g0_q <= 32'd0;
    else pipeline_b1_v4119_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s338_use_e1_exclude_c1_s338 : pipeline_b1_v4119_g0_q);
    if (!rst_n) pipeline_b1_v4120_g0_q <= 32'd0;
    else pipeline_b1_v4120_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s314_use_e1_exclude_c1_s314 : pipeline_b1_v4120_g0_q);
    if (!rst_n) pipeline_b1_v4121_g0_q <= 32'd0;
    else pipeline_b1_v4121_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s312_use_e1_exclude_c1_s312 : pipeline_b1_v4121_g0_q);
    if (!rst_n) pipeline_b1_v4122_g0_q <= 1'd0;
    else pipeline_b1_v4122_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s310_use_e1_exclude_c1_s310 : pipeline_b1_v4122_g0_q);
    if (!rst_n) pipeline_b1_v4123_g0_q <= 1'd0;
    else pipeline_b1_v4123_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s309_use_e1_exclude_c1_s309 : pipeline_b1_v4123_g0_q);
    if (!rst_n) pipeline_b1_v4124_g0_q <= 1'd0;
    else pipeline_b1_v4124_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s308_use_e1_exclude_c1_s308 : pipeline_b1_v4124_g0_q);
    if (!rst_n) pipeline_b1_v4125_g0_q <= 1'd0;
    else pipeline_b1_v4125_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s306_use_e1_exclude_c1_s306 : pipeline_b1_v4125_g0_q);
    if (!rst_n) pipeline_b1_v4126_g0_q <= 32'd0;
    else pipeline_b1_v4126_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s352_use_e1_exclude_c1_s352 : pipeline_b1_v4126_g0_q);
    if (!rst_n) pipeline_b1_v4127_g0_q <= 32'd0;
    else pipeline_b1_v4127_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s346_use_e1_exclude_c1_s346 : pipeline_b1_v4127_g0_q);
    if (!rst_n) pipeline_b1_v4128_g0_q <= 32'd0;
    else pipeline_b1_v4128_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s353_use_e1_exclude_c1_s353 : pipeline_b1_v4128_g0_q);
    if (!rst_n) pipeline_b1_v4129_g0_q <= 32'd0;
    else pipeline_b1_v4129_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s347_use_e1_exclude_c1_s347 : pipeline_b1_v4129_g0_q);
    if (!rst_n) pipeline_b1_v4130_g0_q <= 32'd0;
    else pipeline_b1_v4130_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s354_use_e1_exclude_c1_s354 : pipeline_b1_v4130_g0_q);
    if (!rst_n) pipeline_b1_v4131_g0_q <= 32'd0;
    else pipeline_b1_v4131_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s348_use_e1_exclude_c1_s348 : pipeline_b1_v4131_g0_q);
    if (!rst_n) pipeline_b1_v4132_g0_q <= 4'd0;
    else pipeline_b1_v4132_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s355_use_e1_exclude_c1_s355 : pipeline_b1_v4132_g0_q);
    if (!rst_n) pipeline_b1_v4133_g0_q <= 4'd0;
    else pipeline_b1_v4133_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s350_use_e1_exclude_c1_s350 : pipeline_b1_v4133_g0_q);
    if (!rst_n) pipeline_b1_v4134_g0_q <= 32'd0;
    else pipeline_b1_v4134_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s82_use_e2_exclude_c2_s82 : pipeline_b1_v4134_g0_q);
    if (!rst_n) pipeline_b1_v4135_g0_q <= 32'd0;
    else pipeline_b1_v4135_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s81_use_e2_exclude_c2_s81 : pipeline_b1_v4135_g0_q);
    if (!rst_n) pipeline_b1_v4136_g0_q <= 16'd0;
    else pipeline_b1_v4136_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s356_use_e1_exclude_c1_s356 : pipeline_b1_v4136_g0_q);
    if (!rst_n) pipeline_b1_v4137_g0_q <= 16'd0;
    else pipeline_b1_v4137_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s351_use_e1_exclude_c1_s351 : pipeline_b1_v4137_g0_q);
    if (!rst_n) pipeline_b1_v4138_g0_q <= 1'd0;
    else pipeline_b1_v4138_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307 : pipeline_b1_v4138_g0_q);
    if (!rst_n) pipeline_b1_v4139_g0_q <= 1'd0;
    else pipeline_b1_v4139_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s305_use_e1_exclude_c1_s305 : pipeline_b1_v4139_g0_q);
    if (!rst_n) pipeline_b1_v4140_g0_q <= 32'd0;
    else pipeline_b1_v4140_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s357_use_e1_exclude_c1_s357 : pipeline_b1_v4140_g0_q);
    if (!rst_n) pipeline_b1_v4141_g0_q <= 32'd0;
    else pipeline_b1_v4141_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s358_use_e1_exclude_c1_s358 : pipeline_b1_v4141_g0_q);
    if (!rst_n) pipeline_b1_v4142_g0_q <= 32'd0;
    else pipeline_b1_v4142_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s359_use_e1_exclude_c1_s359 : pipeline_b1_v4142_g0_q);
    if (!rst_n) pipeline_b1_v4143_g0_q <= 32'd0;
    else pipeline_b1_v4143_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s360_use_e1_exclude_c1_s360 : pipeline_b1_v4143_g0_q);
    if (!rst_n) pipeline_b1_v4144_g0_q <= 32'd0;
    else pipeline_b1_v4144_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s361_use_e1_exclude_c1_s361 : pipeline_b1_v4144_g0_q);
    if (!rst_n) pipeline_b1_v4145_g0_q <= 32'd0;
    else pipeline_b1_v4145_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s362_use_e1_exclude_c1_s362 : pipeline_b1_v4145_g0_q);
    if (!rst_n) pipeline_b1_v4146_g0_q <= 32'd0;
    else pipeline_b1_v4146_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s363_use_e1_exclude_c1_s363 : pipeline_b1_v4146_g0_q);
    if (!rst_n) pipeline_b1_v4147_g0_q <= 32'd0;
    else pipeline_b1_v4147_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s364_use_e1_exclude_c1_s364 : pipeline_b1_v4147_g0_q);
    if (!rst_n) pipeline_b1_v4148_g0_q <= 32'd0;
    else pipeline_b1_v4148_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s33_use_e2_exclude_c2_s33 : pipeline_b1_v4148_g0_q);
    if (!rst_n) pipeline_b1_v4149_g0_q <= 32'd0;
    else pipeline_b1_v4149_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s32_use_e2_exclude_c2_s32 : pipeline_b1_v4149_g0_q);
    if (!rst_n) pipeline_b1_v4150_g0_q <= 32'd0;
    else pipeline_b1_v4150_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s365_use_e1_exclude_c1_s365 : pipeline_b1_v4150_g0_q);
    if (!rst_n) pipeline_b1_v4151_g0_q <= 32'd0;
    else pipeline_b1_v4151_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s366_use_e1_exclude_c1_s366 : pipeline_b1_v4151_g0_q);
    if (!rst_n) pipeline_b1_v4152_g0_q <= 32'd0;
    else pipeline_b1_v4152_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s367_use_e1_exclude_c1_s367 : pipeline_b1_v4152_g0_q);
    if (!rst_n) pipeline_b1_v4153_g0_q <= 32'd0;
    else pipeline_b1_v4153_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s368_use_e1_exclude_c1_s368 : pipeline_b1_v4153_g0_q);
    if (!rst_n) pipeline_b1_v4154_g0_q <= 32'd0;
    else pipeline_b1_v4154_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s369_use_e1_exclude_c1_s369 : pipeline_b1_v4154_g0_q);
    if (!rst_n) pipeline_b1_v4155_g0_q <= 32'd0;
    else pipeline_b1_v4155_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s370_use_e1_exclude_c1_s370 : pipeline_b1_v4155_g0_q);
    if (!rst_n) pipeline_b1_v4156_g0_q <= 32'd0;
    else pipeline_b1_v4156_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s340_use_e1_exclude_c1_s340 : pipeline_b1_v4156_g0_q);
    if (!rst_n) pipeline_b1_v4157_g0_q <= 32'd0;
    else pipeline_b1_v4157_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s341_use_e1_exclude_c1_s341 : pipeline_b1_v4157_g0_q);
    if (!rst_n) pipeline_b1_v4158_g0_q <= 32'd0;
    else pipeline_b1_v4158_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s342_use_e1_exclude_c1_s342 : pipeline_b1_v4158_g0_q);
    if (!rst_n) pipeline_b1_v4159_g0_q <= 32'd0;
    else pipeline_b1_v4159_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s75_use_e2_exclude_c2_s75 : pipeline_b1_v4159_g0_q);
    if (!rst_n) pipeline_b1_v4160_g0_q <= 32'd0;
    else pipeline_b1_v4160_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s76_use_e2_exclude_c2_s76 : pipeline_b1_v4160_g0_q);
    if (!rst_n) pipeline_b1_v4161_g0_q <= 32'd0;
    else pipeline_b1_v4161_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s77_use_e2_exclude_c2_s77 : pipeline_b1_v4161_g0_q);
    if (!rst_n) pipeline_b1_v4162_g0_q <= 1'd0;
    else pipeline_b1_v4162_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s316_use_e1_exclude_c1_s316 : pipeline_b1_v4162_g0_q);
    if (!rst_n) pipeline_b1_v4163_g0_q <= 32'd0;
    else pipeline_b1_v4163_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s343_use_e1_exclude_c1_s343 : pipeline_b1_v4163_g0_q);
    if (!rst_n) pipeline_b1_v4164_g0_q <= 32'd2;
    else pipeline_b1_v4164_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s371_use_e1_exclude_c1_s371 : pipeline_b1_v4164_g0_q);
    if (!rst_n) pipeline_b1_v4165_g0_q <= 32'd2;
    else pipeline_b1_v4165_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s372_use_e1_exclude_c1_s372 : pipeline_b1_v4165_g0_q);
    if (!rst_n) pipeline_b1_v4166_g0_q <= 32'd0;
    else pipeline_b1_v4166_g0_q <= (entry_r0_c2_commit ? direct_out_b23000001_c2_s78_use_e2_exclude_c2_s78 : pipeline_b1_v4166_g0_q);
    if (!rst_n) pipeline_b1_v4167_g0_q <= 32'd0;
    else pipeline_b1_v4167_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s344_use_e1_exclude_c1_s344 : pipeline_b1_v4167_g0_q);
    if (!rst_n) pipeline_b1_v4168_g0_q <= 9'd0;
    else pipeline_b1_v4168_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s374_use_e1_exclude_c1_s374 : pipeline_b1_v4168_g0_q);
    if (!rst_n) pipeline_b1_v4169_g0_q <= 32'd0;
    else pipeline_b1_v4169_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s345_use_e1_exclude_c1_s345 : pipeline_b1_v4169_g0_q);
    if (!rst_n) pipeline_b1_v4170_g0_q <= 1'd0;
    else pipeline_b1_v4170_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s326_use_e1_exclude_c1_s326 : pipeline_b1_v4170_g0_q);
    if (!rst_n) pipeline_b1_v4171_g0_q <= 1'd0;
    else pipeline_b1_v4171_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s318_use_e1_exclude_c1_s318 : pipeline_b1_v4171_g0_q);
    if (!rst_n) pipeline_b1_v4172_g0_q <= 1'd0;
    else pipeline_b1_v4172_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s317_use_e1_exclude_c1_s317 : pipeline_b1_v4172_g0_q);
    if (!rst_n) pipeline_b1_v4173_g0_q <= 1'd0;
    else pipeline_b1_v4173_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s319_use_e1_exclude_c1_s319 : pipeline_b1_v4173_g0_q);
    if (!rst_n) pipeline_b1_v4174_g0_q <= 32'd0;
    else pipeline_b1_v4174_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s373_use_e1_exclude_c1_s373 : pipeline_b1_v4174_g0_q);
    if (!rst_n) pipeline_b1_v4175_g0_q <= 9'd0;
    else pipeline_b1_v4175_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s375_use_e1_exclude_c1_s375 : pipeline_b1_v4175_g0_q);
    if (!rst_n) pipeline_b1_v4176_g0_q <= 32'd0;
    else pipeline_b1_v4176_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s376_use_e1_exclude_c1_s376 : pipeline_b1_v4176_g0_q);
    if (!rst_n) pipeline_b1_v4177_g0_q <= 32'd0;
    else pipeline_b1_v4177_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s377_use_e1_exclude_c1_s377 : pipeline_b1_v4177_g0_q);
    if (!rst_n) pipeline_b1_v4178_g0_q <= 9'd0;
    else pipeline_b1_v4178_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s378_use_e1_exclude_c1_s378 : pipeline_b1_v4178_g0_q);
    if (!rst_n) pipeline_b1_v4179_g0_q <= 32'd0;
    else pipeline_b1_v4179_g0_q <= (entry_r0_c1_commit ? direct_out_b23000001_c1_s379_use_e1_exclude_c1_s379 : pipeline_b1_v4179_g0_q);
    pipeline_b1_v4284_g0_q <= (stream_capture_b1_c1_p1_write ? entry_write_1_1_4284_data : pipeline_b1_v4284_g0_q);
    pipeline_b1_v4285_g0_q <= (stream_capture_b1_c1_p1_write ? entry_write_1_1_4285_data : pipeline_b1_v4285_g0_q);
    pipeline_b1_v4286_g0_q <= (stream_capture_b1_c1_p1_write ? entry_write_1_1_4286_data : pipeline_b1_v4286_g0_q);
    pipeline_b1_v4287_g0_q <= (stream_capture_b1_c1_p1_write ? entry_write_1_1_4287_data : pipeline_b1_v4287_g0_q);
    pipeline_b1_v4288_g0_q <= (stream_capture_b1_c1_p1_write ? entry_write_1_1_4288_data : pipeline_b1_v4288_g0_q);
    pipeline_b1_v4289_g0_q <= (stream_capture_b1_c1_p1_write ? entry_write_1_1_4289_data : pipeline_b1_v4289_g0_q);
    pipeline_b1_v4290_g0_q <= (stream_capture_b1_c1_p1_write ? entry_write_1_1_4290_data : pipeline_b1_v4290_g0_q);
    pipeline_b1_v4291_g0_q <= (entry_r0_c1_commit ? entry_write_1_1_4291_data : pipeline_b1_v4291_g0_q);
    pipeline_b1_v4292_g0_q <= (entry_r0_c1_commit ? entry_write_1_1_4292_data : pipeline_b1_v4292_g0_q);
    pipeline_b1_v4293_g0_q <= (entry_r0_c1_commit ? entry_write_1_1_4293_data : pipeline_b1_v4293_g0_q);
    pipeline_b1_v4294_g0_q <= (entry_r0_c1_commit ? entry_write_1_1_4294_data : pipeline_b1_v4294_g0_q);
    pipeline_b1_v4295_g0_q <= (entry_r0_c1_commit ? entry_write_1_1_4295_data : pipeline_b1_v4295_g0_q);
    pipeline_b1_v4296_g0_q <= (entry_r0_c1_commit ? entry_write_1_1_4296_data : pipeline_b1_v4296_g0_q);
    pipeline_b1_v4297_g0_q <= (entry_r0_c1_commit ? entry_write_1_1_4297_data : pipeline_b1_v4297_g0_q);
    pipeline_b1_v4298_g0_q <= (entry_r0_c1_commit ? entry_write_1_1_4298_data : pipeline_b1_v4298_g0_q);
    pipeline_b1_v4299_g0_q <= (entry_r0_c1_commit ? entry_write_1_1_4299_data : pipeline_b1_v4299_g0_q);
    pipeline_b1_v4300_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? entry_write_1_0_4300_data : pipeline_b1_v4300_g0_q);
    pipeline_b1_v4301_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? stream_pin_endpoint0_ingress2 : pipeline_b1_v4301_g0_q);
    pipeline_b1_v4302_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? entry_write_1_0_4302_data : pipeline_b1_v4302_g0_q);
    pipeline_b1_v4538_g0_q <= (entry_r0_c1_commit ? entry_write_1_1_4538_data : pipeline_b1_v4538_g0_q);
    pipeline_b1_v4694_g0_q <= (stream_capture_b1_c1_p1_write ? entry_write_1_1_4694_data : pipeline_b1_v4694_g0_q);
    endpoint0_input1_snapshot <= endpoint0_input1_snapshot_observed;
    endpoint0_input2_snapshot <= endpoint0_input2_snapshot_observed;
    endpoint0_input3_snapshot <= endpoint0_input3_snapshot_observed;
end
assign done = 1'd0;
assign ready = 1'd0;
assign ret = 1'b0;

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[0])) begin
    if (siderix_input_1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_1, $signed(endpoint0_input1_snapshot_observed), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_1, $signed(endpoint0_input1_snapshot_observed), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[0])) begin
    if (siderix_input_2 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_2, $unsigned(endpoint0_input2_snapshot_observed), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_2, $unsigned(endpoint0_input2_snapshot_observed), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[0])) begin
    if (siderix_input_3 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_3, $unsigned(endpoint0_input3_snapshot_observed), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_3, $unsigned(endpoint0_input3_snapshot_observed), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[0])) begin
    if (siderix_stream_descriptors == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_descriptors, $unsigned((|endpoint2_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_descriptors, $unsigned((|endpoint2_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((entry_commits[1] & lreg_b23000001_c0_s18_18))) begin
    if (siderix_stream_config == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned(stream_capture_b1_c1_p1_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned(stream_capture_b1_c1_p1_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[1])) begin
    if (siderix_stream_transfers == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_transfers, $unsigned(stream_pin_endpoint4_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_transfers, $unsigned(stream_pin_endpoint4_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((entry_commits[1] & pipeline_b1_v4111_g0_read_e1_w1u))) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c1_p6_i639_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c1_p6_i639_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((entry_commits[1] & direct_out_b23000001_c1_s51_use_e1_exclude_c1_s51))) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c1_p6_i639_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c1_p6_i639_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((entry_commits[1] & direct_out_b23000001_c1_s56_use_e1_exclude_c1_s56))) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c1_p6_i639_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c1_p6_i639_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[1])) begin
    if (siderix_stream_symbols == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_symbols, $unsigned(stream_pin_endpoint3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_symbols, $unsigned(stream_pin_endpoint3_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (entry_commits[1])) begin
    if (siderix_stream_released == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_released, $unsigned(stream_capture_b1_c1_p5_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_released, $unsigned(stream_capture_b1_c1_p5_present), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)

// Local completion-value write enables
wire [27:0] lreg_b23000001_c1_s238_238_wd = direct_out_b23000001_c1_s238_use_e1_exclude_c1_s238[27:0];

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
    if (rst_n && capture_b1_c0_s11_enable_source_issue) lreg_b23000001_c0_s11_11 <= direct_out_b23000001_c0_s11_use_e0_exclude_c0_s11;
    if (rst_n && capture_b1_c0_s15_enable_source_issue) lreg_b23000001_c0_s15_15 <= direct_out_b23000001_c0_s15_use_e0_exclude_c0_s15;
    if (rst_n && capture_b1_c0_s16_enable_source_issue) lreg_b23000001_c0_s16_16 <= pipeline_b1_v4138_g0_read_e0_w1u;
    if (rst_n && capture_b1_c0_s17_enable_source_issue) lreg_b23000001_c0_s17_17 <= pipeline_b1_v4139_g0_read_e0_w1u;
    if (rst_n && capture_b1_c0_s18_enable_source_issue) lreg_b23000001_c0_s18_18 <= direct_out_b23000001_c0_s18_use_e0_exclude_c0_s18;
    if (rst_n && capture_b1_c0_s21_enable_source_issue) lreg_b23000001_c0_s21_21 <= direct_out_b23000001_c0_s21_use_e0_exclude_c0_s21;
    if (rst_n && capture_b1_c0_s22_enable_source_issue) lreg_b23000001_c0_s22_22 <= pipeline_b1_v4125_g0_read_e0_w1u;
    if (rst_n && capture_b1_c0_s23_enable_source_issue) lreg_b23000001_c0_s23_23 <= direct_out_b23000001_c0_s23_use_e0_exclude_c0_s23;
    if (rst_n && capture_b1_c0_s26_enable_source_issue) lreg_b23000001_c0_s26_26 <= direct_out_b23000001_c0_s26_use_e0_exclude_c0_s26;
    if (rst_n && capture_b1_c0_s27_enable_source_issue) lreg_b23000001_c0_s27_27 <= pipeline_b1_v4124_g0_read_e0_w1u;
    if (rst_n && capture_b1_c0_s28_enable_source_issue) lreg_b23000001_c0_s28_28 <= direct_out_b23000001_c0_s28_use_e0_exclude_c0_s28;
    if (rst_n && capture_b1_c0_s34_enable_source_issue) lreg_b23000001_c0_s34_34 <= direct_out_b23000001_c0_s34_use_e0_exclude_c0_s34;
    if (rst_n && capture_b1_c0_s36_enable_source_issue) lreg_b23000001_c0_s36_36 <= direct_out_b23000001_c0_s36_use_e0_exclude_c0_s36;
    if (rst_n && capture_b1_c0_s38_enable_source_issue) lreg_b23000001_c0_s38_38 <= direct_out_b23000001_c0_s38_use_e0_exclude_c0_s38;
    if (rst_n && capture_b1_c0_s41_enable_source_issue) lreg_b23000001_c0_s41_41 <= direct_out_b23000001_c0_s41_use_e0_exclude_c0_s41;
    if (rst_n && capture_b1_c0_s44_enable_source_issue) lreg_b23000001_c0_s44_44 <= direct_out_b23000001_c0_s44_use_e0_exclude_c0_s44;
    if (rst_n && capture_b1_c0_s45_enable_source_issue) lreg_b23000001_c0_s45_45 <= direct_out_b23000001_c0_s45_use_e0_exclude_c0_s45;
    if (rst_n && capture_b1_c0_s48_enable_source_issue) lreg_b23000001_c0_s48_48 <= direct_out_b23000001_c0_s48_use_e0_exclude_c0_s48;
    if (rst_n && capture_b1_c0_s51_enable_source_issue) lreg_b23000001_c0_s51_51 <= direct_out_b23000001_c0_s49_use_e0_exclude_c0_s49;
    if (rst_n && capture_b1_c0_s52_enable_source_issue) lreg_b23000001_c0_s52_52 <= direct_out_b23000001_c0_s52_use_e0_exclude_c0_s52;
    if (rst_n && capture_b1_c0_s53_enable_source_issue) lreg_b23000001_c0_s53_53 <= direct_out_b23000001_c0_s53_use_e0_exclude_c0_s53;
    if (rst_n && capture_b1_c0_s54_enable_source_issue) lreg_b23000001_c0_s54_54 <= endpoint0_input1_snapshot_observed;
    if (rst_n && capture_b1_c0_s59_enable_source_issue) lreg_b23000001_c0_s59_59 <= direct_out_b23000001_c0_s59_use_e0_exclude_c0_s59;
    if (rst_n && capture_b1_c0_s60_enable_source_issue) lreg_b23000001_c0_s60_60 <= direct_out_b23000001_c0_s60_use_e0_exclude_c0_s60;
    if (rst_n && capture_b1_c0_s62_enable_source_issue) lreg_b23000001_c0_s62_62 <= endpoint2_valid;
    if (rst_n && capture_b1_c0_s65_enable_source_issue) lreg_b23000001_c0_s65_65 <= direct_out_b23000001_c0_s65_use_e0_exclude_c0_s65;
    if (rst_n && capture_b1_c0_s66_enable_source_issue) lreg_b23000001_c0_s66_66 <= direct_out_b23000001_c0_s66_use_e0_exclude_c0_s66;
    if (rst_n && capture_b1_c0_s68_enable_source_issue) lreg_b23000001_c0_s68_68 <= direct_out_b23000001_c0_s68_use_e0_exclude_c0_s68;
    if (rst_n && capture_b1_c0_s71_enable_source_issue) lreg_b23000001_c0_s71_71 <= direct_out_b23000001_c0_s71_use_e0_exclude_c0_s71;
    if (rst_n && capture_b1_c1_s67_enable_source_issue) lreg_b23000001_c1_s67_67 <= direct_out_b23000001_c1_s67_use_e1_exclude_c1_s67;
    if (rst_n && capture_b1_c1_s68_enable_source_issue) lreg_b23000001_c1_s68_68 <= direct_out_b23000001_c1_s68_use_e1_exclude_c1_s68;
    if (rst_n && capture_b1_c1_s86_enable_source_issue) lreg_b23000001_c1_s86_86 <= direct_out_b23000001_c1_s86_use_e1_exclude_c1_s86;
    if (rst_n && capture_b1_c1_s88_enable_source_issue) lreg_b23000001_c1_s88_88 <= direct_out_b23000001_c1_s88_use_e1_exclude_c1_s88;
    if (rst_n && capture_b1_c1_s120_enable_source_issue) lreg_b23000001_c1_s120_120 <= stream_pin_endpoint4_offer_credit;
    if (rst_n && capture_b1_c1_s154_enable_source_issue) lreg_b23000001_c1_s154_154 <= direct_out_b23000001_c1_s154_use_e1_exclude_c1_s154;
    if (rst_n && capture_b1_c1_s155_enable_source_issue) lreg_b23000001_c1_s155_155 <= direct_out_b23000001_c1_s155_use_e1_exclude_c1_s155;
    if (rst_n && capture_b1_c1_s166_enable_source_issue) lreg_b23000001_c1_s166_166 <= direct_out_b23000001_c1_s166_use_e1_exclude_c1_s166;
    if (rst_n && capture_b1_c1_s169_enable_source_issue) lreg_b23000001_c1_s169_169 <= direct_out_b23000001_c1_s169_use_e1_exclude_c1_s169;
    if (rst_n && capture_b1_c1_s177_enable_source_issue) lreg_b23000001_c1_s177_177 <= direct_out_b23000001_c1_s176_use_e1_exclude_c1_s176;
    if (rst_n && capture_b1_c1_s179_enable_source_issue) lreg_b23000001_c1_s179_179 <= direct_out_b23000001_c1_s179_use_e1_exclude_c1_s179;
    if (rst_n && capture_b1_c1_s180_enable_source_issue) lreg_b23000001_c1_s180_180 <= direct_out_b23000001_c1_s180_use_e1_exclude_c1_s180;
    if (rst_n && capture_b1_c1_s181_enable_source_issue) lreg_b23000001_c1_s181_181 <= direct_out_b23000001_c1_s181_use_e1_exclude_c1_s181;
    if (rst_n && capture_b1_c1_s182_enable_source_issue) lreg_b23000001_c1_s182_182 <= direct_out_b23000001_c1_s182_use_e1_exclude_c1_s182;
    if (rst_n && capture_b1_c1_s183_enable_source_issue) lreg_b23000001_c1_s183_183 <= direct_out_b23000001_c1_s183_use_e1_exclude_c1_s183;
    if (rst_n && capture_b1_c1_s184_enable_source_issue) lreg_b23000001_c1_s184_184 <= direct_out_b23000001_c1_s184_use_e1_exclude_c1_s184;
    if (rst_n && capture_b1_c1_s185_enable_source_issue) lreg_b23000001_c1_s185_185 <= direct_out_b23000001_c1_s185_use_e1_exclude_c1_s185;
    if (rst_n && capture_b1_c1_s187_enable_source_issue) lreg_b23000001_c1_s187_187 <= direct_out_b23000001_c1_s187_use_e1_exclude_c1_s187;
    if (rst_n && capture_b1_c1_s197_enable_source_issue) lreg_b23000001_c1_s197_197 <= direct_out_b23000001_c1_s197_use_e1_exclude_c1_s197;
    if (rst_n && capture_b1_c1_s210_enable_source_issue) lreg_b23000001_c1_s210_210 <= direct_out_b23000001_c1_s210_use_e1_exclude_c1_s210;
    if (rst_n && capture_b1_c1_s211_enable_source_issue) lreg_b23000001_c1_s211_211 <= direct_out_b23000001_c1_s211_use_e1_exclude_c1_s211;
    if (rst_n && capture_b1_c1_s212_enable_source_issue) lreg_b23000001_c1_s212_212 <= direct_out_b23000001_c1_s212_use_e1_exclude_c1_s212;
    if (rst_n && capture_b1_c1_s213_enable_source_issue) lreg_b23000001_c1_s213_213 <= direct_out_b23000001_c1_s213_use_e1_exclude_c1_s213;
    if (rst_n && capture_b1_c1_s214_enable_source_issue) lreg_b23000001_c1_s214_214 <= direct_out_b23000001_c1_s214_use_e1_exclude_c1_s214;
    if (rst_n && capture_b1_c1_s215_enable_source_issue) lreg_b23000001_c1_s215_215 <= direct_out_b23000001_c1_s215_use_e1_exclude_c1_s215;
    if (rst_n && capture_b1_c1_s216_enable_source_issue) lreg_b23000001_c1_s216_216 <= direct_out_b23000001_c1_s216_use_e1_exclude_c1_s216;
    if (rst_n && capture_b1_c1_s233_enable_source_issue) lreg_b23000001_c1_s233_233 <= direct_out_b23000001_c1_s233_use_e1_exclude_c1_s233;
    if (rst_n && capture_b1_c1_s234_enable_source_issue) lreg_b23000001_c1_s234_234 <= direct_out_b23000001_c1_s234_use_e1_exclude_c1_s234;
    if (rst_n && capture_b1_c1_s238_enable_source_issue) lreg_b23000001_c1_s238_238 <= lreg_b23000001_c1_s238_238_wd;
    if (rst_n && capture_b1_c1_s255_enable_source_issue) lreg_b23000001_c1_s255_255 <= direct_out_b23000001_c1_s255_use_e1_exclude_c1_s255;
    if (rst_n && capture_b1_c1_s263_enable_source_issue) lreg_b23000001_c1_s263_263 <= direct_out_b23000001_c1_s263_use_e1_exclude_c1_s263;
    if (rst_n && capture_b1_c1_s264_enable_source_issue) lreg_b23000001_c1_s264_264 <= direct_out_b23000001_c1_s264_use_e1_exclude_c1_s264;
    if (rst_n && capture_b1_c1_s266_enable_source_issue) lreg_b23000001_c1_s266_266 <= direct_out_b23000001_c1_s266_use_e1_exclude_c1_s266;
    if (rst_n && capture_b1_c1_s270_enable_source_issue) lreg_b23000001_c1_s270_270 <= direct_out_b23000001_c1_s270_use_e1_exclude_c1_s270;
    if (rst_n && capture_b1_c1_s271_enable_source_issue) lreg_b23000001_c1_s271_271 <= direct_out_b23000001_c1_s271_use_e1_exclude_c1_s271;
    if (rst_n && capture_b1_c1_s272_enable_source_issue) lreg_b23000001_c1_s272_272 <= direct_out_b23000001_c1_s272_use_e1_exclude_c1_s272;
    if (rst_n && capture_b1_c1_s291_enable_source_issue) lreg_b23000001_c1_s291_291 <= rescaled_b23000001_c1_s291;
    if (rst_n && capture_b1_c1_s292_enable_source_issue) lreg_b23000001_c1_s292_292 <= rescaled_b23000001_c1_s292;
    if (rst_n && capture_b1_c1_s293_enable_source_issue) lreg_b23000001_c1_s293_293 <= direct_out_b23000001_c1_s293_use_e1_exclude_c1_s293;
    if (rst_n && capture_b1_c1_s294_enable_source_issue) lreg_b23000001_c1_s294_294 <= direct_out_b23000001_c1_s294_use_e1_exclude_c1_s294;
    if (rst_n && capture_b1_c1_s295_enable_source_issue) lreg_b23000001_c1_s295_295 <= direct_out_b23000001_c1_s295_use_e1_exclude_c1_s295;
    if (rst_n && capture_b1_c1_s296_enable_source_issue) lreg_b23000001_c1_s296_296 <= direct_out_b23000001_c1_s296_use_e1_exclude_c1_s296;
    if (rst_n && capture_b1_c1_s297_enable_source_issue) lreg_b23000001_c1_s297_297 <= direct_out_b23000001_c1_s297_use_e1_exclude_c1_s297;
    if (rst_n && capture_b1_c1_s298_enable_source_issue) lreg_b23000001_c1_s298_298 <= direct_out_b23000001_c1_s298_use_e1_exclude_c1_s298;
    if (rst_n && capture_b1_c1_s299_enable_source_issue) lreg_b23000001_c1_s299_299 <= direct_out_b23000001_c1_s299_use_e1_exclude_c1_s299;
    if (rst_n && capture_b1_c1_s300_enable_source_issue) lreg_b23000001_c1_s300_300 <= direct_out_b23000001_c1_s300_use_e1_exclude_c1_s300;
    if (rst_n && capture_b1_c1_s301_enable_source_issue) lreg_b23000001_c1_s301_301 <= direct_out_b23000001_c1_s301_use_e1_exclude_c1_s301;
    if (rst_n && capture_b1_c1_s305_enable_source_issue) lreg_b23000001_c1_s305_305 <= direct_out_b23000001_c1_s305_use_e1_exclude_c1_s305;
    if (rst_n && capture_b1_c1_s307_enable_source_issue) lreg_b23000001_c1_s307_307 <= direct_out_b23000001_c1_s307_use_e1_exclude_c1_s307;
    if (rst_n && capture_b1_c1_s325_enable_source_issue) lreg_b23000001_c1_s325_325 <= direct_out_b23000001_c1_s325_use_e1_exclude_c1_s325;
    if (rst_n && capture_b1_c1_s330_enable_source_issue) lreg_b23000001_c1_s330_330 <= direct_out_b23000001_c1_s330_use_e1_exclude_c1_s330;
end

endmodule
