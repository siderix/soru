// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000024_service1_start (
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
    input [31:0] stream_pin_endpoint5_ingress0,
    input [31:0] stream_pin_endpoint5_ingress1,
    input [31:0] stream_pin_endpoint5_ingress2,
    input [31:0] stream_pin_endpoint5_ingress3,
    input [31:0] stream_pin_endpoint5_ingress4,
    input [31:0] stream_pin_endpoint5_ingress5,
    input [31:0] stream_pin_endpoint5_ingress6,
    input [31:0] stream_pin_endpoint5_ingress7,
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
    output stream_pin_endpoint1_field9,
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
    input stream_pin_endpoint2_available_next,
    output stream_pin_endpoint2_reserved_next,
    output stream_pin_endpoint2_quota_next,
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
    output stream_pin_endpoint3_field9,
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
    output stream_pin_endpoint4_field9,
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
    input stream_pin_endpoint7_available_next,
    output stream_pin_endpoint7_reserved_next,
    output stream_pin_endpoint7_quota_next,
    output [7:0] stream_pin_endpoint7_field0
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
    string siderix_stream_eth_rx;
    string siderix_stream_ps_rx;
    string siderix_stream_dl0;
    string siderix_stream_dl1;
    string siderix_stream_cp;
    string siderix_stream_config;
    string siderix_stream_cp_cfg;
    string siderix_stream_events;
    `endif
    // M14 kernel interface contract:
//   param `eth_rx` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `eth_rx`
//   param `ps_rx` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `ps_rx`
//   param `dl0` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `dl0`
//   param `dl1` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `dl1`
//   param `cp` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `cp`
//   param `config` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `config`
//   param `cp_cfg` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `cp_cfg`
//   param `events` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `events`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk48000001_admission_first_q = 1'd1;
reg blk48000001_token_first_s0 = 1'd0;
reg blk48000001_token_first_s1 = 1'd0;
reg blk48000001_token_last_token_s0 = 1'd0;
reg blk48000001_token_last_token_s1 = 1'd0;
reg blk48000001_r0_pending_q = 1'd1;
reg blk48000001_entry_prepare_c0_done_r0 = 1'd0;
reg launch_seen_q = 1'd0;
reg blk48000001_r0_token_q = 1'd0;
reg [1:0] blk48000001_valid_q = 2'd0;
reg [1:0] blk48000001_phase_q = 2'd0;
reg stream_capture_b1_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b1_c1_p5_full_r0 = 1'd0;
reg input_capture_p5_owner_q = 1'd0;
reg endpoint5_ready_q = 1'd0;
reg stream_reserved_b1_p2 = 1'd0;
reg stream_reserved_b1_p3 = 1'd0;
reg stream_reserved_b1_p4 = 1'd0;
reg stream_reserved_b1_p6 = 1'd0;
reg stream_reserved_b1_p7 = 1'd0;
reg capture_b1_c0_s0_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s0_enable_source_r0_pending_q = 1'd0;
reg capture_b1_c0_s0_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c0_s1_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s1_enable_source_r0_pending_q = 1'd0;
reg capture_b1_c0_s2_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s2_enable_source_r0_pending_q = 1'd0;
reg capture_b1_c0_s3_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s3_enable_source_r0_pending_q = 1'd0;
reg capture_b1_c0_s4_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s4_enable_source_r0_pending_q = 1'd0;
reg capture_b1_c0_s5_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s5_enable_source_r0_pending_q = 1'd0;
reg capture_b1_c0_s5_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c0_s6_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s6_enable_source_r0_pending_q = 1'd0;
reg capture_b1_c0_s7_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s7_enable_source_r0_pending_q = 1'd0;
reg capture_b1_c0_s8_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s8_enable_source_r0_pending_q = 1'd0;
reg capture_b1_c0_s9_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s9_enable_source_r0_pending_q = 1'd0;
reg capture_b1_c0_s9_enable_source_r0_age0_q = 1'd0;
reg [7:0] pipeline_b1_v4096_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4097_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4098_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4099_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4100_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4101_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4102_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4103_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4104_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4105_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4106_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4107_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4108_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4109_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4110_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4111_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4112_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4113_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4114_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4115_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4116_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4117_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4118_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4119_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4120_g0_q = 8'd0;
reg [7:0] pipeline_b1_v4121_g0_q = 8'd0;
reg [31:0] pipeline_b1_v4122_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4123_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4124_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4125_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4126_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4127_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4128_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4129_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4130_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4131_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4132_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4133_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4134_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4135_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4136_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4137_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4138_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4139_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4140_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4141_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4142_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4143_g0_q = 32'd0;
reg [1:0] pipeline_b1_v4144_g0_q = 2'd0;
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
reg [1:0] pipeline_b1_v4162_g0_q = 2'd0;
reg [1:0] pipeline_b1_v4163_g0_q = 2'd0;
reg [31:0] pipeline_b1_v4164_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4165_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4166_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4167_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4168_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4169_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4170_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4171_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4172_g0_q = 32'd0;
reg [1:0] pipeline_b1_v4173_g0_q = 2'd0;
reg [31:0] pipeline_b1_v4174_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4175_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4176_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4177_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4178_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4179_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4180_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4181_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4182_g0_q = 32'd0;
reg [1:0] pipeline_b1_v4183_g0_q = 2'd0;
reg [31:0] pipeline_b1_v4184_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4185_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4186_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4187_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4188_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4189_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4190_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4191_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4192_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4193_g0_q = 32'd0;
reg pipeline_b1_v4194_g0_q = 1'd0;
reg [8:0] pipeline_b1_v4195_g0_q = 9'd0;
reg [11:0] pipeline_b1_v4196_g0_q = 12'd0;
reg [15:0] pipeline_b1_v4197_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4198_g0_q = 16'd0;
reg [31:0] pipeline_b1_v4199_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4200_g0_q = 16'd0;
reg [31:0] pipeline_b1_v4201_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4202_g0_q = 16'd0;
reg [31:0] pipeline_b1_v4203_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4204_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4205_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4206_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4207_g0_q = 32'd0;
reg [2:0] pipeline_b1_v4208_g0_q = 3'd6;
reg pipeline_b1_v4209_g0_q = 1'd0;
reg pipeline_b1_v4210_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4211_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4212_g0_q = 32'd0;
reg pipeline_b1_v4213_g0_q = 1'd0;
reg pipeline_b1_v4214_g0_q = 1'd0;
reg [2:0] pipeline_b1_v4215_g0_q = 3'd6;
reg pipeline_b1_v4216_g0_q = 1'd1;
reg [2:0] pipeline_b1_v4217_g0_q = 3'd0;
reg [31:0] pipeline_b1_v4218_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4219_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4361_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4362_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4363_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4364_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4365_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4366_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4367_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4368_g0_q = 32'd0;
reg pipeline_b1_v4369_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4370_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4371_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4372_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4373_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4374_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4375_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4376_g0_q = 32'd0;
reg pipeline_b1_v4399_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4423_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4554_g0_q = 32'd0;
wire [2:0] pipeline_b1_v4208_g0_read_e1_w3u = pipeline_b1_v4208_g0_q;
wire direct_out_b48000001_c1_s1_use_e1_exclude_c1_s1 = ($unsigned({{29{1'b0}}, pipeline_b1_v4208_g0_read_e1_w3u}) == $unsigned(32'd6));
wire [31:0] pipeline_b1_v4219_g0_read_e1_w32s = pipeline_b1_v4219_g0_q;
wire direct_out_b48000001_c1_s0_use_e1_exclude_c1_s0 = (|pipeline_b1_v4219_g0_read_e1_w32s);
wire direct_out_b48000001_c1_s2_use_e1_exclude_c1_s2 = (direct_out_b48000001_c1_s1_use_e1_exclude_c1_s1 & direct_out_b48000001_c1_s0_use_e1_exclude_c1_s0);
wire pipeline_b1_v4214_g0_read_e1_w1u = pipeline_b1_v4214_g0_q;
wire pipeline_b1_v4209_g0_read_e1_w1u = pipeline_b1_v4209_g0_q;
wire direct_out_b48000001_c1_s13_use_e1_exclude_c1_s13 = (direct_out_b48000001_c1_s2_use_e1_exclude_c1_s2 ? pipeline_b1_v4214_g0_read_e1_w1u : pipeline_b1_v4209_g0_read_e1_w1u);
wire direct_out_b48000001_c1_s21_use_e1_exclude_c1_s21 = (!direct_out_b48000001_c1_s13_use_e1_exclude_c1_s13);
wire [2:0] pipeline_b1_v4215_g0_read_e1_w3u = pipeline_b1_v4215_g0_q;
wire [2:0] direct_out_b48000001_c1_s3_use_e1_exclude_c1_s3 = (direct_out_b48000001_c1_s2_use_e1_exclude_c1_s2 ? pipeline_b1_v4215_g0_read_e1_w3u : pipeline_b1_v4208_g0_read_e1_w3u);
wire direct_out_b48000001_c1_s7_use_e1_exclude_c1_s7 = ($unsigned({{29{1'b0}}, direct_out_b48000001_c1_s3_use_e1_exclude_c1_s3}) != $unsigned(32'd6));
wire direct_out_b48000001_c1_s9_use_e1_exclude_c1_s9 = (direct_out_b48000001_c1_s0_use_e1_exclude_c1_s0 & direct_out_b48000001_c1_s7_use_e1_exclude_c1_s7);
wire direct_out_b48000001_c1_s4_use_e1_exclude_c1_s4 = ($unsigned({{29{1'b0}}, direct_out_b48000001_c1_s3_use_e1_exclude_c1_s3}) == $unsigned(32'd4));
wire direct_out_b48000001_c1_s11_use_e1_exclude_c1_s11 = (direct_out_b48000001_c1_s9_use_e1_exclude_c1_s9 & direct_out_b48000001_c1_s4_use_e1_exclude_c1_s4);
wire direct_out_b48000001_c1_s26_use_e1_exclude_c1_s26 = (direct_out_b48000001_c1_s21_use_e1_exclude_c1_s21 & direct_out_b48000001_c1_s11_use_e1_exclude_c1_s11);
wire direct_out_b48000001_c1_s17_use_e1_exclude_c1_s17 = (direct_out_b48000001_c1_s13_use_e1_exclude_c1_s13 & direct_out_b48000001_c1_s11_use_e1_exclude_c1_s11);
wire direct_out_b48000001_c1_s8_use_e1_exclude_c1_s8 = ($unsigned({{29{1'b0}}, direct_out_b48000001_c1_s3_use_e1_exclude_c1_s3}) == $unsigned(32'd5));
wire direct_out_b48000001_c1_s14_use_e1_exclude_c1_s14 = (direct_out_b48000001_c1_s9_use_e1_exclude_c1_s9 & direct_out_b48000001_c1_s8_use_e1_exclude_c1_s8);
wire direct_out_b48000001_c1_s24_use_e1_exclude_c1_s24 = (direct_out_b48000001_c1_s17_use_e1_exclude_c1_s17 | direct_out_b48000001_c1_s14_use_e1_exclude_c1_s14);
wire direct_out_b48000001_c1_s32_use_e1_exclude_c1_s32 = (direct_out_b48000001_c1_s26_use_e1_exclude_c1_s26 | direct_out_b48000001_c1_s24_use_e1_exclude_c1_s24);
wire direct_out_b48000001_c1_s19_use_e1_exclude_c1_s19 = (direct_out_b48000001_c1_s14_use_e1_exclude_c1_s14 ? 1'd1 : 1'd0);
wire direct_out_b48000001_c1_s27_use_e1_exclude_c1_s27 = (direct_out_b48000001_c1_s17_use_e1_exclude_c1_s17 ? 1'd1 : 1'd0);
wire direct_out_b48000001_c1_s29_use_e1_exclude_c1_s29 = (direct_out_b48000001_c1_s14_use_e1_exclude_c1_s14 ? direct_out_b48000001_c1_s19_use_e1_exclude_c1_s19 : direct_out_b48000001_c1_s27_use_e1_exclude_c1_s27);
wire direct_out_b48000001_c1_s33_use_e1_exclude_c1_s33 = (direct_out_b48000001_c1_s26_use_e1_exclude_c1_s26 ? 1'd1 : 1'd0);
wire direct_out_b48000001_c1_s35_use_e1_exclude_c1_s35 = (direct_out_b48000001_c1_s24_use_e1_exclude_c1_s24 ? direct_out_b48000001_c1_s29_use_e1_exclude_c1_s29 : direct_out_b48000001_c1_s33_use_e1_exclude_c1_s33);
wire direct_out_b48000001_c1_s5_use_e1_exclude_c1_s5 = (!(|{{29{1'b0}}, direct_out_b48000001_c1_s3_use_e1_exclude_c1_s3}));
wire direct_out_b48000001_c1_s6_use_e1_exclude_c1_s6 = (direct_out_b48000001_c1_s5_use_e1_exclude_c1_s5 | direct_out_b48000001_c1_s4_use_e1_exclude_c1_s4);
wire direct_out_b48000001_c1_s10_use_e1_exclude_c1_s10 = (direct_out_b48000001_c1_s6_use_e1_exclude_c1_s6 | direct_out_b48000001_c1_s8_use_e1_exclude_c1_s8);
wire direct_out_b48000001_c1_s16_use_e1_exclude_c1_s16 = (!direct_out_b48000001_c1_s10_use_e1_exclude_c1_s10);
wire [31:0] direct_out_b48000001_c1_s18_use_e1_exclude_c1_s18 = ({{31{1'b0}}, direct_out_b48000001_c1_s16_use_e1_exclude_c1_s16} | {{31{1'b0}}, direct_out_b48000001_c1_s5_use_e1_exclude_c1_s5});
wire direct_out_b48000001_c1_s31_use_e1_exclude_c1_s31 = (direct_out_b48000001_c1_s9_use_e1_exclude_c1_s9 & direct_out_b48000001_c1_s18_use_e1_exclude_c1_s18[0]);
wire direct_out_b48000001_c1_s12_use_e1_exclude_c1_s12 = (direct_out_b48000001_c1_s9_use_e1_exclude_c1_s9 & direct_out_b48000001_c1_s5_use_e1_exclude_c1_s5);
wire [31:0] direct_out_b48000001_c1_s25_use_e1_exclude_c1_s25 = ({{31{1'b0}}, direct_out_b48000001_c1_s12_use_e1_exclude_c1_s12} ^ 32'd1);
wire direct_out_b48000001_c1_s22_use_e1_exclude_c1_s22;
wire direct_out_b48000001_c1_s30_use_e1_exclude_c1_s30 = (direct_out_b48000001_c1_s25_use_e1_exclude_c1_s25[0] | direct_out_b48000001_c1_s22_use_e1_exclude_c1_s22);
wire direct_out_b48000001_c1_s36_use_e1_exclude_c1_s36 = (direct_out_b48000001_c1_s31_use_e1_exclude_c1_s31 & direct_out_b48000001_c1_s30_use_e1_exclude_c1_s30);
wire direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 = (direct_out_b48000001_c1_s32_use_e1_exclude_c1_s32 ? direct_out_b48000001_c1_s35_use_e1_exclude_c1_s35 : direct_out_b48000001_c1_s36_use_e1_exclude_c1_s36);
wire direct_out_b48000001_c1_s38_use_e1_exclude_c1_s38 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 & direct_out_b48000001_c1_s5_use_e1_exclude_c1_s5);
wire [3:0] pipeline_b1_v4423_g0_read_e2_w4s = pipeline_b1_v4423_g0_q;
wire direct_out_b48000001_c2_s131_use_e2_exclude_c2_s131 = ($unsigned({{28{1'b0}}, pipeline_b1_v4423_g0_read_e2_w4s}) == $unsigned(32'd4));
wire direct_out_b48000001_c2_s132_use_e2_exclude_c2_s132;
wire direct_out_b48000001_c2_s138_use_e2_exclude_c2_s138 = ($unsigned({{28{1'b0}}, pipeline_b1_v4423_g0_read_e2_w4s}) == $unsigned(32'd7));
wire direct_out_b48000001_c2_s139_use_e2_exclude_c2_s139;
wire direct_out_b48000001_c2_s143_use_e2_exclude_c2_s143 = ($unsigned({{28{1'b0}}, pipeline_b1_v4423_g0_read_e2_w4s}) == $unsigned(32'd6));
wire direct_out_b48000001_c2_s144_use_e2_exclude_c2_s144;
wire direct_out_b48000001_c2_s133_use_e2_exclude_c2_s133 = ($unsigned({{28{1'b0}}, pipeline_b1_v4423_g0_read_e2_w4s}) == $unsigned(32'd5));
wire direct_out_b48000001_c2_s134_use_e2_exclude_c2_s134;
wire direct_out_b48000001_c2_s145_use_e2_exclude_c2_s145 = (direct_out_b48000001_c2_s144_use_e2_exclude_c2_s144 | direct_out_b48000001_c2_s134_use_e2_exclude_c2_s134);
wire direct_out_b48000001_c2_s146_use_e2_exclude_c2_s146 = (direct_out_b48000001_c2_s139_use_e2_exclude_c2_s139 | direct_out_b48000001_c2_s145_use_e2_exclude_c2_s145);
wire direct_out_b48000001_c2_s149_use_e2_exclude_c2_s149 = (direct_out_b48000001_c2_s132_use_e2_exclude_c2_s132 | direct_out_b48000001_c2_s146_use_e2_exclude_c2_s146);
wire [7:0] direct_out_b48000001_c2_s148_use_e2_exclude_c2_s148;
wire [7:0] direct_out_b48000001_c2_s150_use_e2_exclude_c2_s150 = (direct_out_b48000001_c2_s149_use_e2_exclude_c2_s149 ? direct_out_b48000001_c2_s148_use_e2_exclude_c2_s148 : 8'd0);
wire [1:0] direct_out_b48000001_c2_s151_use_e2_exclude_c2_s151 = (direct_out_b48000001_c2_s150_use_e2_exclude_c2_s150[1:0] & 2'd2);
wire direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 = (!(|{{30{1'b0}}, direct_out_b48000001_c2_s151_use_e2_exclude_c2_s151}));
wire direct_out_b48000001_c2_s154_use_e2_exclude_c2_s154;
wire [31:0] direct_out_b48000001_c2_s155_use_e2_exclude_c2_s155 = ({{31{1'b0}}, direct_out_b48000001_c2_s154_use_e2_exclude_c2_s154} ^ 32'd1);
wire direct_out_b48000001_c2_s156_use_e2_exclude_c2_s156 = (direct_out_b48000001_c2_s155_use_e2_exclude_c2_s155[0] & direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153);
wire direct_out_b48000001_c2_s157_use_e2_exclude_c2_s157 = (!direct_out_b48000001_c2_s156_use_e2_exclude_c2_s156);
wire [2:0] direct_out_b48000001_c2_s169_use_e2_exclude_c2_s169 = (direct_out_b48000001_c2_s150_use_e2_exclude_c2_s150[2:0] & 3'd4);
wire direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 = (!(|{{29{1'b0}}, direct_out_b48000001_c2_s169_use_e2_exclude_c2_s169}));
wire direct_out_b48000001_c2_s172_use_e2_exclude_c2_s172;
wire [31:0] direct_out_b48000001_c2_s173_use_e2_exclude_c2_s173 = ({{31{1'b0}}, direct_out_b48000001_c2_s172_use_e2_exclude_c2_s172} ^ 32'd1);
wire direct_out_b48000001_c2_s174_use_e2_exclude_c2_s174 = (direct_out_b48000001_c2_s173_use_e2_exclude_c2_s173[0] & direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171);
wire direct_out_b48000001_c2_s175_use_e2_exclude_c2_s175 = (!direct_out_b48000001_c2_s174_use_e2_exclude_c2_s174);
wire direct_out_b48000001_c2_s193_use_e2_exclude_c2_s193 = (|{{24{(($signed(direct_out_b48000001_c2_s150_use_e2_exclude_c2_s150) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b48000001_c2_s150_use_e2_exclude_c2_s150});
wire direct_out_b48000001_c2_s188_use_e2_exclude_c2_s188 = (direct_out_b48000001_c2_s138_use_e2_exclude_c2_s138 | direct_out_b48000001_c2_s143_use_e2_exclude_c2_s143);
wire direct_out_b48000001_c2_s189_use_e2_exclude_c2_s189 = (direct_out_b48000001_c2_s188_use_e2_exclude_c2_s188 | direct_out_b48000001_c2_s133_use_e2_exclude_c2_s133);
wire direct_out_b48000001_c2_s190_use_e2_exclude_c2_s190 = (direct_out_b48000001_c2_s189_use_e2_exclude_c2_s189 | direct_out_b48000001_c2_s131_use_e2_exclude_c2_s131);
wire direct_out_b48000001_c2_s191_use_e2_exclude_c2_s191 = (!direct_out_b48000001_c2_s190_use_e2_exclude_c2_s190);
wire direct_out_b48000001_c2_s192_use_e2_exclude_c2_s192;
wire direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 = (direct_out_b48000001_c2_s193_use_e2_exclude_c2_s193 | direct_out_b48000001_c2_s192_use_e2_exclude_c2_s192);
wire direct_out_b48000001_c2_s195_use_e2_exclude_c2_s195;
wire blk48000001_stream_request_i275_r0;
wire [2:0] direct_out_b48000001_c3_s4_use_e3_exclude_c3_s4;
wire [1:0] direct_out_b48000001_c3_s2_use_e3_exclude_c3_s2;
wire [2:0] direct_out_b48000001_c3_s1_use_e3_exclude_c3_s1;
wire [2:0] direct_out_b48000001_c3_s3_use_e3_exclude_c3_s3 = ({{1{1'b0}}, direct_out_b48000001_c3_s2_use_e3_exclude_c3_s2} | direct_out_b48000001_c3_s1_use_e3_exclude_c3_s1);
wire [2:0] direct_out_b48000001_c3_s5_use_e3_exclude_c3_s5 = (direct_out_b48000001_c3_s4_use_e3_exclude_c3_s4 | direct_out_b48000001_c3_s3_use_e3_exclude_c3_s3);
wire [2:0] direct_out_b48000001_c3_s6_use_e3_exclude_c3_s6;
wire direct_out_b48000001_c3_s12_use_e3_exclude_c3_s12 = ($unsigned({{29{1'b0}}, direct_out_b48000001_c3_s6_use_e3_exclude_c3_s6}) == $unsigned(32'd3));
wire direct_out_b48000001_c3_s18_use_e3_exclude_c3_s18;
wire direct_out_b48000001_c3_s8_use_e3_exclude_c3_s8 = ($unsigned({{29{1'b0}}, direct_out_b48000001_c3_s6_use_e3_exclude_c3_s6}) == $unsigned(32'd2));
wire direct_out_b48000001_c3_s13_use_e3_exclude_c3_s13;
wire direct_out_b48000001_c3_s19_use_e3_exclude_c3_s19;
wire direct_out_b48000001_c3_s10_use_e3_exclude_c3_s10 = ($unsigned({{29{1'b0}}, direct_out_b48000001_c3_s6_use_e3_exclude_c3_s6}) == $unsigned(32'd4));
wire direct_out_b48000001_c3_s11_use_e3_exclude_c3_s11;
wire direct_out_b48000001_c3_s9_use_e3_exclude_c3_s9 = ($unsigned({{29{1'b0}}, direct_out_b48000001_c3_s6_use_e3_exclude_c3_s6}) == $unsigned(32'd5));
wire direct_out_b48000001_c3_s15_use_e3_exclude_c3_s15;
wire direct_out_b48000001_c3_s16_use_e3_exclude_c3_s16 = (direct_out_b48000001_c3_s11_use_e3_exclude_c3_s11 | direct_out_b48000001_c3_s15_use_e3_exclude_c3_s15);
wire direct_out_b48000001_c3_s22_use_e3_exclude_c3_s22 = (direct_out_b48000001_c3_s19_use_e3_exclude_c3_s19 | direct_out_b48000001_c3_s16_use_e3_exclude_c3_s16);
wire direct_out_b48000001_c3_s26_use_e3_exclude_c3_s26 = (direct_out_b48000001_c3_s18_use_e3_exclude_c3_s18 | direct_out_b48000001_c3_s22_use_e3_exclude_c3_s22);
wire blk48000001_admission_first = blk48000001_admission_first_q;
wire blk48000001_r0_preparation;
wire blk48000001_r0_candidate;
wire blk48000001_r0_admit;
wire blk48000001_r0_candidate_next;
wire blk48000001_entry_prepare_c0_ready_r0 = (blk48000001_entry_prepare_c0_done_r0 | (blk48000001_r0_preparation & (!(|blk48000001_phase_q))));
wire blk48000001_entry_prepare_c0 = (blk48000001_r0_preparation & ((!blk48000001_entry_prepare_c0_done_r0) & (!(|blk48000001_phase_q))));
wire blk48000001_r0_live = blk48000001_r0_token_q;
wire blk48000001_r0_c0_active = ((!(|blk48000001_phase_q)) & blk48000001_entry_prepare_c0);
wire blk48000001_r0_c1_active = (($unsigned(blk48000001_phase_q) == $unsigned(2'd1)) & blk48000001_r0_admit);
wire blk48000001_r0_c2_active = (blk48000001_r0_live & (($unsigned(blk48000001_phase_q) == $unsigned(2'd2)) & (((blk48000001_valid_q >> 1'd0) & 1'b1) != 1'b0)));
wire blk48000001_r0_c3_active = (blk48000001_r0_live & ((!(|blk48000001_phase_q)) & (((blk48000001_valid_q >> 1'd0) & 1'b1) != 1'b0)));
wire blk48000001_r0_c4_active = (blk48000001_r0_live & (($unsigned(blk48000001_phase_q) == $unsigned(2'd1)) & (((blk48000001_valid_q >> 1'd0) & 1'b1) != 1'b0)));
wire blk48000001_r0_c6_active = (blk48000001_r0_live & ((!(|blk48000001_phase_q)) & (((blk48000001_valid_q >> 1'd1) & 1'b1) != 1'b0)));
wire blk48000001_r0_c0_selected = (blk48000001_r0_c0_active & blk48000001_r0_live);
wire blk48000001_c1_execute = (blk48000001_r0_live & ($unsigned(blk48000001_phase_q) == $unsigned(2'd1)));
wire blk48000001_r0_c1_selected = (blk48000001_r0_c1_active & blk48000001_r0_live);
wire blk48000001_c2_execute = (blk48000001_r0_live & ($unsigned(blk48000001_phase_q) == $unsigned(2'd2)));
wire blk48000001_r0_c2_selected = (blk48000001_r0_c2_active & blk48000001_r0_live);
wire blk48000001_r0_c3_selected = (blk48000001_r0_c3_active & blk48000001_r0_live);
wire blk48000001_r0_c4_selected = (blk48000001_r0_c4_active & blk48000001_r0_live);
wire blk48000001_c6_token_last = blk48000001_token_last_token_s1;
wire blk48000001_r0_c6_selected = (blk48000001_r0_c6_active & blk48000001_r0_live);
wire [5:0] blk48000001_commit = {blk48000001_r0_c6_selected, blk48000001_r0_c4_selected, blk48000001_r0_c3_selected, blk48000001_r0_c2_selected, blk48000001_r0_c1_selected, blk48000001_r0_c0_selected};
wire [2:0] pipeline_b1_v4217_g0_read_e0_w3u = pipeline_b1_v4217_g0_q;
wire direct_out_b48000001_c0_s0_use_e0_exclude_c0_s0 = (!(|{{29{1'b0}}, pipeline_b1_v4217_g0_read_e0_w3u}));
wire direct_out_b48000001_c0_s1_use_e0_exclude_c0_s1;
wire [31:0] pipeline_b1_v4219_g0_read_e0_w32s = pipeline_b1_v4219_g0_q;
wire direct_out_b48000001_c0_s3_use_e0_exclude_c0_s3 = (!(|pipeline_b1_v4219_g0_read_e0_w32s));
wire direct_out_b48000001_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b48000001_c0_s5_use_e0_exclude_c0_s5;
wire [31:0] pipeline_b1_v4218_g0_read_e0_w32s = pipeline_b1_v4218_g0_q;
wire direct_out_b48000001_c0_s6_use_e0_exclude_c0_s6 = ($unsigned(pipeline_b1_v4218_g0_read_e0_w32s) < $unsigned(32'd2));
wire direct_out_b48000001_c0_s7_use_e0_exclude_c0_s7;
wire direct_out_b48000001_c0_s9_use_e0_exclude_c0_s9;
wire [1:0] pipeline_b1_v4183_g0_read_e1_w2u = pipeline_b1_v4183_g0_q;
wire [31:0] pipeline_b1_v4184_g0_read_e1_w32s = pipeline_b1_v4184_g0_q;
wire direct_out_b48000001_c1_s41_use_e1_exclude_c1_s41 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 & direct_out_b48000001_c1_s4_use_e1_exclude_c1_s4);
wire direct_out_b48000001_c1_s42_use_e1_exclude_c1_s42 = (direct_out_b48000001_c1_s41_use_e1_exclude_c1_s41 & direct_out_b48000001_c1_s21_use_e1_exclude_c1_s21);
wire direct_out_b48000001_c1_s43_use_e1_exclude_c1_s43 = ($unsigned({{31{1'b0}}, direct_out_b48000001_c1_s13_use_e1_exclude_c1_s13}) == $unsigned(32'd1));
wire direct_out_b48000001_c1_s44_use_e1_exclude_c1_s44 = (direct_out_b48000001_c1_s41_use_e1_exclude_c1_s41 & direct_out_b48000001_c1_s43_use_e1_exclude_c1_s43);
wire direct_out_b48000001_c1_s46_use_e1_exclude_c1_s46;
wire [2:0] pipeline_b1_v4217_g0_read_e1_w3u = pipeline_b1_v4217_g0_q;
wire direct_out_b48000001_c1_s47_use_e1_exclude_c1_s47 = (|{{29{1'b0}}, pipeline_b1_v4217_g0_read_e1_w3u});
wire direct_out_b48000001_c1_s48_use_e1_exclude_c1_s48 = (direct_out_b48000001_c1_s47_use_e1_exclude_c1_s47 | direct_out_b48000001_c1_s46_use_e1_exclude_c1_s46);
wire [31:0] direct_out_b48000001_c1_s49_use_e1_exclude_c1_s49 = ({{31{1'b0}}, direct_out_b48000001_c1_s48_use_e1_exclude_c1_s48} ^ 32'd1);
wire direct_out_b48000001_c1_s50_use_e1_exclude_c1_s50 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 & direct_out_b48000001_c1_s8_use_e1_exclude_c1_s8);
wire [2:0] direct_out_b48000001_c1_s51_use_e1_exclude_c1_s51 = (direct_out_b48000001_c1_s2_use_e1_exclude_c1_s2 ? 3'd6 : pipeline_b1_v4215_g0_read_e1_w3u);
wire direct_out_b48000001_c1_s52_use_e1_exclude_c1_s52;
wire direct_out_b48000001_c1_s53_use_e1_exclude_c1_s53 = (direct_out_b48000001_c1_s49_use_e1_exclude_c1_s49[0] | direct_out_b48000001_c1_s52_use_e1_exclude_c1_s52);
wire direct_out_b48000001_c1_s54_use_e1_exclude_c1_s54 = ($unsigned({{29{1'b0}}, direct_out_b48000001_c1_s51_use_e1_exclude_c1_s51}) == $unsigned(32'd6));
wire direct_out_b48000001_c1_s55_use_e1_exclude_c1_s55 = (direct_out_b48000001_c1_s47_use_e1_exclude_c1_s47 | direct_out_b48000001_c1_s54_use_e1_exclude_c1_s54);
wire direct_out_b48000001_c1_s56_use_e1_exclude_c1_s56 = ($unsigned(pipeline_b1_v4219_g0_read_e1_w32s) < $unsigned(32'd3));
wire direct_out_b48000001_c1_s57_use_e1_exclude_c1_s57 = (direct_out_b48000001_c1_s56_use_e1_exclude_c1_s56 | direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37);
wire [31:0] direct_out_b48000001_c1_s58_use_e1_exclude_c1_s58 = ({{31{1'b0}}, direct_out_b48000001_c1_s53_use_e1_exclude_c1_s53} ^ 32'd1);
wire direct_out_b48000001_c1_s59_use_e1_exclude_c1_s59 = (direct_out_b48000001_c1_s55_use_e1_exclude_c1_s55 & direct_out_b48000001_c1_s57_use_e1_exclude_c1_s57);
wire [31:0] pipeline_b1_v4218_g0_read_e1_w32s = pipeline_b1_v4218_g0_q;
wire direct_out_b48000001_c1_s60_use_e1_exclude_c1_s60 = (|pipeline_b1_v4218_g0_read_e1_w32s);
wire direct_out_b48000001_c1_s61_use_e1_exclude_c1_s61 = (direct_out_b48000001_c1_s60_use_e1_exclude_c1_s60 & direct_out_b48000001_c1_s58_use_e1_exclude_c1_s58[0]);
wire direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 = (direct_out_b48000001_c1_s61_use_e1_exclude_c1_s61 & direct_out_b48000001_c1_s59_use_e1_exclude_c1_s59);
wire [1:0] pipeline_b1_v4162_g0_read_e1_w2u = pipeline_b1_v4162_g0_q;
wire [1:0] direct_out_b48000001_c1_s63_use_e1_exclude_c1_s63 = (direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 ? pipeline_b1_v4162_g0_read_e1_w2u : 2'd2);
wire direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 = ($unsigned({{30{1'b0}}, direct_out_b48000001_c1_s63_use_e1_exclude_c1_s63}) != $unsigned(32'd2));
wire direct_out_b48000001_c1_s66_use_e1_exclude_c1_s66 = ($unsigned({{29{1'b0}}, pipeline_b1_v4217_g0_read_e1_w3u}) != $unsigned(32'd1));
wire direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 & direct_out_b48000001_c1_s66_use_e1_exclude_c1_s66);
wire [31:0] pipeline_b1_v4138_g0_read_e1_w32s = pipeline_b1_v4138_g0_q;
wire [31:0] pipeline_b1_v4159_g0_read_e1_w32s = pipeline_b1_v4159_g0_q;
wire [31:0] direct_out_b48000001_c1_s68_use_e1_exclude_c1_s68 = (direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 ? pipeline_b1_v4138_g0_read_e1_w32s : pipeline_b1_v4159_g0_read_e1_w32s);
wire [7:0] direct_out_b48000001_c1_s69_use_e1_exclude_c1_s69 = direct_out_b48000001_c1_s68_use_e1_exclude_c1_s68[7:0];
wire [23:0] direct_out_b48000001_c1_s70_use_e1_exclude_c1_s70 = (direct_out_b48000001_c1_s68_use_e1_exclude_c1_s68 >> 8);
wire [7:0] direct_out_b48000001_c1_s71_use_e1_exclude_c1_s71 = direct_out_b48000001_c1_s70_use_e1_exclude_c1_s70[7:0];
wire [7:0] pipeline_b1_v4116_g0_read_e1_w8s = pipeline_b1_v4116_g0_q;
wire [7:0] direct_out_b48000001_c1_s72_use_e1_exclude_c1_s72 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4116_g0_read_e1_w8s : direct_out_b48000001_c1_s69_use_e1_exclude_c1_s69);
wire [7:0] pipeline_b1_v4117_g0_read_e1_w8s = pipeline_b1_v4117_g0_q;
wire [7:0] direct_out_b48000001_c1_s73_use_e1_exclude_c1_s73 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4117_g0_read_e1_w8s : direct_out_b48000001_c1_s71_use_e1_exclude_c1_s71);
wire [31:0] pipeline_b1_v4142_g0_read_e1_w32s = pipeline_b1_v4142_g0_q;
wire [31:0] pipeline_b1_v4155_g0_read_e1_w32s = pipeline_b1_v4155_g0_q;
wire [31:0] direct_out_b48000001_c1_s76_use_e1_exclude_c1_s76 = (direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 ? pipeline_b1_v4142_g0_read_e1_w32s : pipeline_b1_v4155_g0_read_e1_w32s);
wire [15:0] direct_out_b48000001_c1_s77_use_e1_exclude_c1_s77 = (direct_out_b48000001_c1_s76_use_e1_exclude_c1_s76 >> 16);
wire [7:0] direct_out_b48000001_c1_s78_use_e1_exclude_c1_s78 = direct_out_b48000001_c1_s77_use_e1_exclude_c1_s77[7:0];
wire [7:0] direct_out_b48000001_c1_s79_use_e1_exclude_c1_s79 = (direct_out_b48000001_c1_s76_use_e1_exclude_c1_s76 >> 24);
wire [31:0] pipeline_b1_v4141_g0_read_e1_w32s = pipeline_b1_v4141_g0_q;
wire [31:0] pipeline_b1_v4156_g0_read_e1_w32s = pipeline_b1_v4156_g0_q;
wire [31:0] direct_out_b48000001_c1_s81_use_e1_exclude_c1_s81 = (direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 ? pipeline_b1_v4141_g0_read_e1_w32s : pipeline_b1_v4156_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4140_g0_read_e1_w32s = pipeline_b1_v4140_g0_q;
wire [31:0] pipeline_b1_v4157_g0_read_e1_w32s = pipeline_b1_v4157_g0_q;
wire [31:0] direct_out_b48000001_c1_s82_use_e1_exclude_c1_s82 = (direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 ? pipeline_b1_v4140_g0_read_e1_w32s : pipeline_b1_v4157_g0_read_e1_w32s);
wire [7:0] direct_out_b48000001_c1_s83_use_e1_exclude_c1_s83 = direct_out_b48000001_c1_s81_use_e1_exclude_c1_s81[7:0];
wire [23:0] direct_out_b48000001_c1_s84_use_e1_exclude_c1_s84 = (direct_out_b48000001_c1_s81_use_e1_exclude_c1_s81 >> 8);
wire [7:0] direct_out_b48000001_c1_s85_use_e1_exclude_c1_s85 = direct_out_b48000001_c1_s84_use_e1_exclude_c1_s84[7:0];
wire [15:0] direct_out_b48000001_c1_s86_use_e1_exclude_c1_s86 = (direct_out_b48000001_c1_s81_use_e1_exclude_c1_s81 >> 16);
wire [7:0] direct_out_b48000001_c1_s87_use_e1_exclude_c1_s87 = direct_out_b48000001_c1_s86_use_e1_exclude_c1_s86[7:0];
wire [7:0] direct_out_b48000001_c1_s88_use_e1_exclude_c1_s88 = (direct_out_b48000001_c1_s81_use_e1_exclude_c1_s81 >> 24);
wire [15:0] direct_out_b48000001_c1_s90_use_e1_exclude_c1_s90 = (direct_out_b48000001_c1_s82_use_e1_exclude_c1_s82 >> 16);
wire [7:0] direct_out_b48000001_c1_s91_use_e1_exclude_c1_s91 = direct_out_b48000001_c1_s90_use_e1_exclude_c1_s90[7:0];
wire [7:0] direct_out_b48000001_c1_s92_use_e1_exclude_c1_s92 = (direct_out_b48000001_c1_s82_use_e1_exclude_c1_s82 >> 24);
wire [7:0] pipeline_b1_v4102_g0_read_e1_w8s = pipeline_b1_v4102_g0_q;
wire [7:0] direct_out_b48000001_c1_s94_use_e1_exclude_c1_s94 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4102_g0_read_e1_w8s : direct_out_b48000001_c1_s78_use_e1_exclude_c1_s78);
wire [7:0] pipeline_b1_v4103_g0_read_e1_w8s = pipeline_b1_v4103_g0_q;
wire [7:0] direct_out_b48000001_c1_s95_use_e1_exclude_c1_s95 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4103_g0_read_e1_w8s : direct_out_b48000001_c1_s79_use_e1_exclude_c1_s79);
wire [7:0] pipeline_b1_v4104_g0_read_e1_w8s = pipeline_b1_v4104_g0_q;
wire [7:0] direct_out_b48000001_c1_s96_use_e1_exclude_c1_s96 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4104_g0_read_e1_w8s : direct_out_b48000001_c1_s83_use_e1_exclude_c1_s83);
wire [7:0] pipeline_b1_v4105_g0_read_e1_w8s = pipeline_b1_v4105_g0_q;
wire [7:0] direct_out_b48000001_c1_s97_use_e1_exclude_c1_s97 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4105_g0_read_e1_w8s : direct_out_b48000001_c1_s85_use_e1_exclude_c1_s85);
wire [7:0] pipeline_b1_v4106_g0_read_e1_w8s = pipeline_b1_v4106_g0_q;
wire [7:0] direct_out_b48000001_c1_s98_use_e1_exclude_c1_s98 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4106_g0_read_e1_w8s : direct_out_b48000001_c1_s87_use_e1_exclude_c1_s87);
wire [7:0] pipeline_b1_v4107_g0_read_e1_w8s = pipeline_b1_v4107_g0_q;
wire [7:0] direct_out_b48000001_c1_s99_use_e1_exclude_c1_s99 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4107_g0_read_e1_w8s : direct_out_b48000001_c1_s88_use_e1_exclude_c1_s88);
wire [7:0] pipeline_b1_v4110_g0_read_e1_w8s = pipeline_b1_v4110_g0_q;
wire [7:0] direct_out_b48000001_c1_s100_use_e1_exclude_c1_s100 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4110_g0_read_e1_w8s : direct_out_b48000001_c1_s91_use_e1_exclude_c1_s91);
wire [7:0] pipeline_b1_v4111_g0_read_e1_w8s = pipeline_b1_v4111_g0_q;
wire [7:0] direct_out_b48000001_c1_s101_use_e1_exclude_c1_s101 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4111_g0_read_e1_w8s : direct_out_b48000001_c1_s92_use_e1_exclude_c1_s92);
wire [31:0] pipeline_b1_v4143_g0_read_e1_w32s = pipeline_b1_v4143_g0_q;
wire [31:0] pipeline_b1_v4154_g0_read_e1_w32s = pipeline_b1_v4154_g0_q;
wire [31:0] direct_out_b48000001_c1_s102_use_e1_exclude_c1_s102 = (direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 ? pipeline_b1_v4143_g0_read_e1_w32s : pipeline_b1_v4154_g0_read_e1_w32s);
wire [7:0] direct_out_b48000001_c1_s103_use_e1_exclude_c1_s103 = direct_out_b48000001_c1_s102_use_e1_exclude_c1_s102[7:0];
wire [23:0] direct_out_b48000001_c1_s104_use_e1_exclude_c1_s104 = (direct_out_b48000001_c1_s102_use_e1_exclude_c1_s102 >> 8);
wire [7:0] direct_out_b48000001_c1_s105_use_e1_exclude_c1_s105 = direct_out_b48000001_c1_s104_use_e1_exclude_c1_s104[7:0];
wire [31:0] pipeline_b1_v4139_g0_read_e1_w32s = pipeline_b1_v4139_g0_q;
wire [31:0] pipeline_b1_v4158_g0_read_e1_w32s = pipeline_b1_v4158_g0_q;
wire [31:0] direct_out_b48000001_c1_s108_use_e1_exclude_c1_s108 = (direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 ? pipeline_b1_v4139_g0_read_e1_w32s : pipeline_b1_v4158_g0_read_e1_w32s);
wire [15:0] direct_out_b48000001_c1_s109_use_e1_exclude_c1_s109 = (direct_out_b48000001_c1_s102_use_e1_exclude_c1_s102 >> 16);
wire [7:0] direct_out_b48000001_c1_s110_use_e1_exclude_c1_s110 = direct_out_b48000001_c1_s109_use_e1_exclude_c1_s109[7:0];
wire [7:0] direct_out_b48000001_c1_s111_use_e1_exclude_c1_s111 = (direct_out_b48000001_c1_s102_use_e1_exclude_c1_s102 >> 24);
wire [7:0] direct_out_b48000001_c1_s113_use_e1_exclude_c1_s113 = direct_out_b48000001_c1_s76_use_e1_exclude_c1_s76[7:0];
wire [23:0] direct_out_b48000001_c1_s114_use_e1_exclude_c1_s114 = (direct_out_b48000001_c1_s76_use_e1_exclude_c1_s76 >> 8);
wire [7:0] direct_out_b48000001_c1_s115_use_e1_exclude_c1_s115 = direct_out_b48000001_c1_s114_use_e1_exclude_c1_s114[7:0];
wire [7:0] direct_out_b48000001_c1_s116_use_e1_exclude_c1_s116 = direct_out_b48000001_c1_s108_use_e1_exclude_c1_s108[7:0];
wire [23:0] direct_out_b48000001_c1_s117_use_e1_exclude_c1_s117 = (direct_out_b48000001_c1_s108_use_e1_exclude_c1_s108 >> 8);
wire [7:0] direct_out_b48000001_c1_s118_use_e1_exclude_c1_s118 = direct_out_b48000001_c1_s117_use_e1_exclude_c1_s117[7:0];
wire [3:0] direct_out_b48000001_c1_s119_use_e1_exclude_c1_s119 = direct_out_b48000001_c1_s100_use_e1_exclude_c1_s100[3:0];
wire [31:0] direct_out_b48000001_c1_s125_use_e1_exclude_c1_s125 = ({{24{(($signed(direct_out_b48000001_c1_s96_use_e1_exclude_c1_s96) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b48000001_c1_s96_use_e1_exclude_c1_s96} << 24);
wire [23:0] direct_out_b48000001_c1_s126_use_e1_exclude_c1_s126 = ({{16{1'b0}}, direct_out_b48000001_c1_s97_use_e1_exclude_c1_s97} << 16);
wire [15:0] direct_out_b48000001_c1_s127_use_e1_exclude_c1_s127 = ({{8{1'b0}}, direct_out_b48000001_c1_s98_use_e1_exclude_c1_s98} << 8);
wire [31:0] direct_out_b48000001_c1_s129_use_e1_exclude_c1_s129 = ({{16{1'b0}}, direct_out_b48000001_c1_s127_use_e1_exclude_c1_s127} | {{24{1'b0}}, direct_out_b48000001_c1_s99_use_e1_exclude_c1_s99});
wire [31:0] direct_out_b48000001_c1_s130_use_e1_exclude_c1_s130 = ({{8{1'b0}}, direct_out_b48000001_c1_s126_use_e1_exclude_c1_s126} | direct_out_b48000001_c1_s129_use_e1_exclude_c1_s129);
wire [31:0] direct_out_b48000001_c1_s131_use_e1_exclude_c1_s131 = (direct_out_b48000001_c1_s125_use_e1_exclude_c1_s125 | direct_out_b48000001_c1_s130_use_e1_exclude_c1_s130);
wire [7:0] direct_out_b48000001_c1_s132_use_e1_exclude_c1_s132 = direct_out_b48000001_c1_s82_use_e1_exclude_c1_s82[7:0];
wire [23:0] direct_out_b48000001_c1_s133_use_e1_exclude_c1_s133 = (direct_out_b48000001_c1_s82_use_e1_exclude_c1_s82 >> 8);
wire [7:0] direct_out_b48000001_c1_s134_use_e1_exclude_c1_s134 = direct_out_b48000001_c1_s133_use_e1_exclude_c1_s133[7:0];
wire [7:0] pipeline_b1_v4096_g0_read_e1_w8s = pipeline_b1_v4096_g0_q;
wire [7:0] direct_out_b48000001_c1_s135_use_e1_exclude_c1_s135 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4096_g0_read_e1_w8s : direct_out_b48000001_c1_s103_use_e1_exclude_c1_s103);
wire [7:0] pipeline_b1_v4097_g0_read_e1_w8s = pipeline_b1_v4097_g0_q;
wire [7:0] direct_out_b48000001_c1_s136_use_e1_exclude_c1_s136 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4097_g0_read_e1_w8s : direct_out_b48000001_c1_s105_use_e1_exclude_c1_s105);
wire [7:0] pipeline_b1_v4098_g0_read_e1_w8s = pipeline_b1_v4098_g0_q;
wire [7:0] direct_out_b48000001_c1_s137_use_e1_exclude_c1_s137 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4098_g0_read_e1_w8s : direct_out_b48000001_c1_s110_use_e1_exclude_c1_s110);
wire [7:0] pipeline_b1_v4099_g0_read_e1_w8s = pipeline_b1_v4099_g0_q;
wire [7:0] direct_out_b48000001_c1_s138_use_e1_exclude_c1_s138 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4099_g0_read_e1_w8s : direct_out_b48000001_c1_s111_use_e1_exclude_c1_s111);
wire [7:0] pipeline_b1_v4100_g0_read_e1_w8s = pipeline_b1_v4100_g0_q;
wire [7:0] direct_out_b48000001_c1_s139_use_e1_exclude_c1_s139 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4100_g0_read_e1_w8s : direct_out_b48000001_c1_s113_use_e1_exclude_c1_s113);
wire [7:0] pipeline_b1_v4101_g0_read_e1_w8s = pipeline_b1_v4101_g0_q;
wire [7:0] direct_out_b48000001_c1_s140_use_e1_exclude_c1_s140 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4101_g0_read_e1_w8s : direct_out_b48000001_c1_s115_use_e1_exclude_c1_s115);
wire [7:0] pipeline_b1_v4112_g0_read_e1_w8s = pipeline_b1_v4112_g0_q;
wire [7:0] direct_out_b48000001_c1_s141_use_e1_exclude_c1_s141 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4112_g0_read_e1_w8s : direct_out_b48000001_c1_s116_use_e1_exclude_c1_s116);
wire [7:0] pipeline_b1_v4113_g0_read_e1_w8s = pipeline_b1_v4113_g0_q;
wire [7:0] direct_out_b48000001_c1_s142_use_e1_exclude_c1_s142 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4113_g0_read_e1_w8s : direct_out_b48000001_c1_s118_use_e1_exclude_c1_s118);
wire [7:0] pipeline_b1_v4108_g0_read_e1_w8s = pipeline_b1_v4108_g0_q;
wire [7:0] direct_out_b48000001_c1_s143_use_e1_exclude_c1_s143 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4108_g0_read_e1_w8s : direct_out_b48000001_c1_s132_use_e1_exclude_c1_s132);
wire [7:0] pipeline_b1_v4109_g0_read_e1_w8s = pipeline_b1_v4109_g0_q;
wire [7:0] direct_out_b48000001_c1_s144_use_e1_exclude_c1_s144 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4109_g0_read_e1_w8s : direct_out_b48000001_c1_s134_use_e1_exclude_c1_s134);
wire [31:0] direct_out_b48000001_c1_s152_use_e1_exclude_c1_s152 = ({{24{(($signed(direct_out_b48000001_c1_s137_use_e1_exclude_c1_s137) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b48000001_c1_s137_use_e1_exclude_c1_s137} << 24);
wire [23:0] direct_out_b48000001_c1_s153_use_e1_exclude_c1_s153 = ({{16{1'b0}}, direct_out_b48000001_c1_s138_use_e1_exclude_c1_s138} << 16);
wire [15:0] direct_out_b48000001_c1_s154_use_e1_exclude_c1_s154 = ({{8{1'b0}}, direct_out_b48000001_c1_s139_use_e1_exclude_c1_s139} << 8);
wire [31:0] direct_out_b48000001_c1_s156_use_e1_exclude_c1_s156 = ({{16{1'b0}}, direct_out_b48000001_c1_s154_use_e1_exclude_c1_s154} | {{24{1'b0}}, direct_out_b48000001_c1_s140_use_e1_exclude_c1_s140});
wire [31:0] direct_out_b48000001_c1_s157_use_e1_exclude_c1_s157 = ({{8{1'b0}}, direct_out_b48000001_c1_s153_use_e1_exclude_c1_s153} | direct_out_b48000001_c1_s156_use_e1_exclude_c1_s156);
wire [31:0] direct_out_b48000001_c1_s158_use_e1_exclude_c1_s158 = (direct_out_b48000001_c1_s152_use_e1_exclude_c1_s152 | direct_out_b48000001_c1_s157_use_e1_exclude_c1_s157);
wire [31:0] pipeline_b1_v4137_g0_read_e1_w32s = pipeline_b1_v4137_g0_q;
wire [31:0] pipeline_b1_v4160_g0_read_e1_w32s = pipeline_b1_v4160_g0_q;
wire [31:0] direct_out_b48000001_c1_s161_use_e1_exclude_c1_s161 = (direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 ? pipeline_b1_v4137_g0_read_e1_w32s : pipeline_b1_v4160_g0_read_e1_w32s);
wire [23:0] direct_out_b48000001_c1_s162_use_e1_exclude_c1_s162 = (direct_out_b48000001_c1_s161_use_e1_exclude_c1_s161 >> 8);
wire [7:0] direct_out_b48000001_c1_s163_use_e1_exclude_c1_s163 = direct_out_b48000001_c1_s162_use_e1_exclude_c1_s162[7:0];
wire [7:0] direct_out_b48000001_c1_s164_use_e1_exclude_c1_s164 = (direct_out_b48000001_c1_s108_use_e1_exclude_c1_s108 >> 24);
wire [7:0] pipeline_b1_v4120_g0_read_e1_w8s = pipeline_b1_v4120_g0_q;
wire [7:0] direct_out_b48000001_c1_s166_use_e1_exclude_c1_s166 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4120_g0_read_e1_w8s : direct_out_b48000001_c1_s163_use_e1_exclude_c1_s163);
wire [7:0] pipeline_b1_v4115_g0_read_e1_w8s = pipeline_b1_v4115_g0_q;
wire [7:0] direct_out_b48000001_c1_s167_use_e1_exclude_c1_s167 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4115_g0_read_e1_w8s : direct_out_b48000001_c1_s164_use_e1_exclude_c1_s164);
wire [6:0] direct_out_b48000001_c1_s168_use_e1_exclude_c1_s168 = direct_out_b48000001_c1_s166_use_e1_exclude_c1_s166[6:0];
wire [15:0] direct_out_b48000001_c1_s169_use_e1_exclude_c1_s169 = (direct_out_b48000001_c1_s108_use_e1_exclude_c1_s108 >> 16);
wire [7:0] direct_out_b48000001_c1_s170_use_e1_exclude_c1_s170 = direct_out_b48000001_c1_s169_use_e1_exclude_c1_s169[7:0];
wire [15:0] pipeline_b1_v4134_g0_read_e1_w16s = pipeline_b1_v4134_g0_q;
wire [7:0] direct_out_b48000001_c1_s172_use_e1_exclude_c1_s172 = (direct_out_b48000001_c1_s167_use_e1_exclude_c1_s167 | {{1{1'b0}}, direct_out_b48000001_c1_s168_use_e1_exclude_c1_s168});
wire [7:0] pipeline_b1_v4114_g0_read_e1_w8s = pipeline_b1_v4114_g0_q;
wire [7:0] direct_out_b48000001_c1_s173_use_e1_exclude_c1_s173 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4114_g0_read_e1_w8s : direct_out_b48000001_c1_s170_use_e1_exclude_c1_s170);
wire [15:0] direct_out_b48000001_c1_s174_use_e1_exclude_c1_s174 = (direct_out_b48000001_c1_s68_use_e1_exclude_c1_s68 >> 16);
wire [7:0] direct_out_b48000001_c1_s175_use_e1_exclude_c1_s175 = direct_out_b48000001_c1_s174_use_e1_exclude_c1_s174[7:0];
wire [7:0] direct_out_b48000001_c1_s176_use_e1_exclude_c1_s176 = (direct_out_b48000001_c1_s68_use_e1_exclude_c1_s68 >> 24);
wire [15:0] direct_out_b48000001_c1_s178_use_e1_exclude_c1_s178 = (direct_out_b48000001_c1_s161_use_e1_exclude_c1_s161 >> 16);
wire [7:0] direct_out_b48000001_c1_s179_use_e1_exclude_c1_s179 = direct_out_b48000001_c1_s178_use_e1_exclude_c1_s178[7:0];
wire [7:0] direct_out_b48000001_c1_s181_use_e1_exclude_c1_s181 = (direct_out_b48000001_c1_s173_use_e1_exclude_c1_s173 & 8'd241);
wire [7:0] pipeline_b1_v4118_g0_read_e1_w8s = pipeline_b1_v4118_g0_q;
wire [7:0] direct_out_b48000001_c1_s183_use_e1_exclude_c1_s183 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4118_g0_read_e1_w8s : direct_out_b48000001_c1_s175_use_e1_exclude_c1_s175);
wire [7:0] pipeline_b1_v4119_g0_read_e1_w8s = pipeline_b1_v4119_g0_q;
wire [7:0] direct_out_b48000001_c1_s184_use_e1_exclude_c1_s184 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4119_g0_read_e1_w8s : direct_out_b48000001_c1_s176_use_e1_exclude_c1_s176);
wire [7:0] pipeline_b1_v4121_g0_read_e1_w8s = pipeline_b1_v4121_g0_q;
wire [7:0] direct_out_b48000001_c1_s185_use_e1_exclude_c1_s185 = (direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67 ? pipeline_b1_v4121_g0_read_e1_w8s : direct_out_b48000001_c1_s179_use_e1_exclude_c1_s179);
wire [7:0] direct_out_b48000001_c1_s188_use_e1_exclude_c1_s188 = (direct_out_b48000001_c1_s185_use_e1_exclude_c1_s185 & 8'd240);
wire [31:0] pipeline_b1_v4135_g0_read_e1_w32s = pipeline_b1_v4135_g0_q;
wire [31:0] pipeline_b1_v4193_g0_read_e1_w32s = pipeline_b1_v4193_g0_q;
wire [31:0] direct_out_b48000001_c1_s190_use_e1_exclude_c1_s190 = (direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 ? pipeline_b1_v4135_g0_read_e1_w32s : pipeline_b1_v4193_g0_read_e1_w32s);
wire [31:0] direct_out_b48000001_c1_s192_use_e1_exclude_c1_s192 = ({{24{(($signed(direct_out_b48000001_c1_s166_use_e1_exclude_c1_s166) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b48000001_c1_s166_use_e1_exclude_c1_s166} << 24);
wire [7:0] direct_out_b48000001_c1_s193_use_e1_exclude_c1_s193 = $unsigned($signed(direct_out_b48000001_c1_s192_use_e1_exclude_c1_s192) >>> 24);
wire direct_out_b48000001_c1_s194_use_e1_exclude_c1_s194 = ($signed({{24{(($signed(direct_out_b48000001_c1_s193_use_e1_exclude_c1_s193) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b48000001_c1_s193_use_e1_exclude_c1_s193}) < $signed(32'd0));
wire [31:0] direct_out_b48000001_c1_s195_use_e1_exclude_c1_s195 = ({{29{1'b0}}, pipeline_b1_v4217_g0_read_e1_w3u} + 32'd1);
wire direct_out_b48000001_c1_s196_use_e1_exclude_c1_s196 = ($unsigned({{29{1'b0}}, pipeline_b1_v4217_g0_read_e1_w3u}) == $unsigned(32'd1));
wire pipeline_b1_v4216_g0_read_e1_w1u = pipeline_b1_v4216_g0_q;
wire direct_out_b48000001_c1_s197_use_e1_exclude_c1_s197 = (direct_out_b48000001_c1_s66_use_e1_exclude_c1_s66 & pipeline_b1_v4216_g0_read_e1_w1u);
wire direct_out_b48000001_c1_s199_use_e1_exclude_c1_s199 = direct_out_b48000001_c1_s63_use_e1_exclude_c1_s63[0];
wire direct_out_b48000001_c1_s200_use_e1_exclude_c1_s200 = ($unsigned(direct_out_b48000001_c1_s195_use_e1_exclude_c1_s195) < $unsigned(32'd3));
wire direct_out_b48000001_c1_s201_use_e1_exclude_c1_s201 = (direct_out_b48000001_c1_s200_use_e1_exclude_c1_s200 & direct_out_b48000001_c1_s199_use_e1_exclude_c1_s199);
wire direct_out_b48000001_c1_s202_use_e1_exclude_c1_s202 = ($unsigned({{29{1'b0}}, pipeline_b1_v4217_g0_read_e1_w3u}) != $unsigned(32'd2));
wire direct_out_b48000001_c1_s203_use_e1_exclude_c1_s203 = ($unsigned(direct_out_b48000001_c1_s195_use_e1_exclude_c1_s195) == $unsigned(32'd3));
wire direct_out_b48000001_c1_s204_use_e1_exclude_c1_s204 = (direct_out_b48000001_c1_s203_use_e1_exclude_c1_s203 | direct_out_b48000001_c1_s201_use_e1_exclude_c1_s201);
wire [31:0] direct_out_b48000001_c1_s205_use_e1_exclude_c1_s205 = (pipeline_b1_v4219_g0_read_e1_w32s - {{31{1'b0}}, direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37});
wire direct_out_b48000001_c1_s206_use_e1_exclude_c1_s206 = ($unsigned({{29{1'b0}}, pipeline_b1_v4217_g0_read_e1_w3u}) == $unsigned(32'd2));
wire direct_out_b48000001_c1_s207_use_e1_exclude_c1_s207 = ($unsigned(direct_out_b48000001_c1_s195_use_e1_exclude_c1_s195) < $unsigned(32'd4));
wire [2:0] direct_out_b48000001_c1_s208_use_e1_exclude_c1_s208 = (direct_out_b48000001_c1_s207_use_e1_exclude_c1_s207 ? direct_out_b48000001_c1_s195_use_e1_exclude_c1_s195[2:0] : 3'd4);
wire [2:0] direct_out_b48000001_c1_s209_use_e1_exclude_c1_s209 = (direct_out_b48000001_c1_s199_use_e1_exclude_c1_s199 ? 3'd0 : direct_out_b48000001_c1_s208_use_e1_exclude_c1_s208);
wire [31:0] pipeline_b1_v4136_g0_read_e1_w32s = pipeline_b1_v4136_g0_q;
wire [31:0] pipeline_b1_v4161_g0_read_e1_w32s = pipeline_b1_v4161_g0_q;
wire [31:0] direct_out_b48000001_c1_s210_use_e1_exclude_c1_s210 = (direct_out_b48000001_c1_s62_use_e1_exclude_c1_s62 ? pipeline_b1_v4136_g0_read_e1_w32s : pipeline_b1_v4161_g0_read_e1_w32s);
wire direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 & direct_out_b48000001_c1_s196_use_e1_exclude_c1_s196);
wire direct_out_b48000001_c1_s212_use_e1_exclude_c1_s212;
wire [31:0] pipeline_b1_v4182_g0_read_e1_w32s = pipeline_b1_v4182_g0_q;
wire [31:0] pipeline_b1_v4192_g0_read_e1_w32s = pipeline_b1_v4192_g0_q;
wire [31:0] direct_out_b48000001_c1_s213_use_e1_exclude_c1_s213 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4182_g0_read_e1_w32s : pipeline_b1_v4192_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4181_g0_read_e1_w32s = pipeline_b1_v4181_g0_q;
wire [31:0] pipeline_b1_v4191_g0_read_e1_w32s = pipeline_b1_v4191_g0_q;
wire [31:0] direct_out_b48000001_c1_s214_use_e1_exclude_c1_s214 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4181_g0_read_e1_w32s : pipeline_b1_v4191_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4180_g0_read_e1_w32s = pipeline_b1_v4180_g0_q;
wire [31:0] pipeline_b1_v4190_g0_read_e1_w32s = pipeline_b1_v4190_g0_q;
wire [31:0] direct_out_b48000001_c1_s215_use_e1_exclude_c1_s215 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4180_g0_read_e1_w32s : pipeline_b1_v4190_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4179_g0_read_e1_w32s = pipeline_b1_v4179_g0_q;
wire [31:0] pipeline_b1_v4189_g0_read_e1_w32s = pipeline_b1_v4189_g0_q;
wire [31:0] direct_out_b48000001_c1_s216_use_e1_exclude_c1_s216 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4179_g0_read_e1_w32s : pipeline_b1_v4189_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4178_g0_read_e1_w32s = pipeline_b1_v4178_g0_q;
wire [31:0] pipeline_b1_v4188_g0_read_e1_w32s = pipeline_b1_v4188_g0_q;
wire [31:0] direct_out_b48000001_c1_s217_use_e1_exclude_c1_s217 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4178_g0_read_e1_w32s : pipeline_b1_v4188_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4177_g0_read_e1_w32s = pipeline_b1_v4177_g0_q;
wire [31:0] pipeline_b1_v4187_g0_read_e1_w32s = pipeline_b1_v4187_g0_q;
wire [31:0] direct_out_b48000001_c1_s218_use_e1_exclude_c1_s218 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4177_g0_read_e1_w32s : pipeline_b1_v4187_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4176_g0_read_e1_w32s = pipeline_b1_v4176_g0_q;
wire [31:0] pipeline_b1_v4186_g0_read_e1_w32s = pipeline_b1_v4186_g0_q;
wire [31:0] direct_out_b48000001_c1_s219_use_e1_exclude_c1_s219 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4176_g0_read_e1_w32s : pipeline_b1_v4186_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4175_g0_read_e1_w32s = pipeline_b1_v4175_g0_q;
wire [31:0] pipeline_b1_v4185_g0_read_e1_w32s = pipeline_b1_v4185_g0_q;
wire [31:0] direct_out_b48000001_c1_s220_use_e1_exclude_c1_s220 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4175_g0_read_e1_w32s : pipeline_b1_v4185_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4174_g0_read_e1_w32s = pipeline_b1_v4174_g0_q;
wire [31:0] direct_out_b48000001_c1_s221_use_e1_exclude_c1_s221 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4174_g0_read_e1_w32s : pipeline_b1_v4184_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4172_g0_read_e1_w32s = pipeline_b1_v4172_g0_q;
wire [31:0] direct_out_b48000001_c1_s222_use_e1_exclude_c1_s222 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4172_g0_read_e1_w32s : pipeline_b1_v4182_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4171_g0_read_e1_w32s = pipeline_b1_v4171_g0_q;
wire [31:0] direct_out_b48000001_c1_s223_use_e1_exclude_c1_s223 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4171_g0_read_e1_w32s : pipeline_b1_v4181_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4170_g0_read_e1_w32s = pipeline_b1_v4170_g0_q;
wire [31:0] direct_out_b48000001_c1_s224_use_e1_exclude_c1_s224 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4170_g0_read_e1_w32s : pipeline_b1_v4180_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4169_g0_read_e1_w32s = pipeline_b1_v4169_g0_q;
wire [31:0] direct_out_b48000001_c1_s225_use_e1_exclude_c1_s225 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4169_g0_read_e1_w32s : pipeline_b1_v4179_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4168_g0_read_e1_w32s = pipeline_b1_v4168_g0_q;
wire [31:0] direct_out_b48000001_c1_s226_use_e1_exclude_c1_s226 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4168_g0_read_e1_w32s : pipeline_b1_v4178_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4167_g0_read_e1_w32s = pipeline_b1_v4167_g0_q;
wire [31:0] direct_out_b48000001_c1_s227_use_e1_exclude_c1_s227 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4167_g0_read_e1_w32s : pipeline_b1_v4177_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4166_g0_read_e1_w32s = pipeline_b1_v4166_g0_q;
wire [31:0] direct_out_b48000001_c1_s228_use_e1_exclude_c1_s228 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4166_g0_read_e1_w32s : pipeline_b1_v4176_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4165_g0_read_e1_w32s = pipeline_b1_v4165_g0_q;
wire [31:0] direct_out_b48000001_c1_s229_use_e1_exclude_c1_s229 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4165_g0_read_e1_w32s : pipeline_b1_v4175_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4164_g0_read_e1_w32s = pipeline_b1_v4164_g0_q;
wire [31:0] direct_out_b48000001_c1_s230_use_e1_exclude_c1_s230 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4164_g0_read_e1_w32s : pipeline_b1_v4174_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4153_g0_read_e1_w32s = pipeline_b1_v4153_g0_q;
wire [31:0] direct_out_b48000001_c1_s231_use_e1_exclude_c1_s231 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? pipeline_b1_v4153_g0_read_e1_w32s : pipeline_b1_v4143_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4152_g0_read_e1_w32s = pipeline_b1_v4152_g0_q;
wire [31:0] direct_out_b48000001_c1_s232_use_e1_exclude_c1_s232 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? pipeline_b1_v4152_g0_read_e1_w32s : pipeline_b1_v4142_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4151_g0_read_e1_w32s = pipeline_b1_v4151_g0_q;
wire [31:0] direct_out_b48000001_c1_s233_use_e1_exclude_c1_s233 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? pipeline_b1_v4151_g0_read_e1_w32s : pipeline_b1_v4141_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4150_g0_read_e1_w32s = pipeline_b1_v4150_g0_q;
wire [31:0] direct_out_b48000001_c1_s234_use_e1_exclude_c1_s234 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? pipeline_b1_v4150_g0_read_e1_w32s : pipeline_b1_v4140_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4149_g0_read_e1_w32s = pipeline_b1_v4149_g0_q;
wire [31:0] direct_out_b48000001_c1_s235_use_e1_exclude_c1_s235 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? pipeline_b1_v4149_g0_read_e1_w32s : pipeline_b1_v4139_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4148_g0_read_e1_w32s = pipeline_b1_v4148_g0_q;
wire [31:0] direct_out_b48000001_c1_s236_use_e1_exclude_c1_s236 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? pipeline_b1_v4148_g0_read_e1_w32s : pipeline_b1_v4138_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4147_g0_read_e1_w32s = pipeline_b1_v4147_g0_q;
wire [31:0] direct_out_b48000001_c1_s237_use_e1_exclude_c1_s237 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? pipeline_b1_v4147_g0_read_e1_w32s : pipeline_b1_v4137_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4146_g0_read_e1_w32s = pipeline_b1_v4146_g0_q;
wire [31:0] direct_out_b48000001_c1_s238_use_e1_exclude_c1_s238 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? pipeline_b1_v4146_g0_read_e1_w32s : pipeline_b1_v4136_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4145_g0_read_e1_w32s = pipeline_b1_v4145_g0_q;
wire [31:0] direct_out_b48000001_c1_s239_use_e1_exclude_c1_s239 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? pipeline_b1_v4145_g0_read_e1_w32s : pipeline_b1_v4135_g0_read_e1_w32s);
wire pipeline_b1_v4183_g0_read_e1_w1u = pipeline_b1_v4183_g0_q;
wire direct_out_b48000001_c1_s241_use_e1_exclude_c1_s241 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 & pipeline_b1_v4183_g0_read_e1_w1u);
wire [1:0] pipeline_b1_v4173_g0_read_e1_w2u = pipeline_b1_v4173_g0_q;
wire [1:0] direct_out_b48000001_c1_s242_use_e1_exclude_c1_s242 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4173_g0_read_e1_w2u : pipeline_b1_v4183_g0_read_e1_w2u);
wire [1:0] pipeline_b1_v4163_g0_read_e1_w2u = pipeline_b1_v4163_g0_q;
wire [1:0] direct_out_b48000001_c1_s243_use_e1_exclude_c1_s243 = (direct_out_b48000001_c1_s37_use_e1_exclude_c1_s37 ? pipeline_b1_v4163_g0_read_e1_w2u : pipeline_b1_v4173_g0_read_e1_w2u);
wire [1:0] pipeline_b1_v4144_g0_read_e1_w2u = pipeline_b1_v4144_g0_q;
wire [1:0] direct_out_b48000001_c1_s244_use_e1_exclude_c1_s244 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? pipeline_b1_v4144_g0_read_e1_w2u : pipeline_b1_v4162_g0_read_e1_w2u);
wire [7:0] direct_out_b48000001_c1_s245_use_e1_exclude_c1_s245 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s103_use_e1_exclude_c1_s103 : pipeline_b1_v4096_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s246_use_e1_exclude_c1_s246 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s105_use_e1_exclude_c1_s105 : pipeline_b1_v4097_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s247_use_e1_exclude_c1_s247 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s110_use_e1_exclude_c1_s110 : pipeline_b1_v4098_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s248_use_e1_exclude_c1_s248 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s111_use_e1_exclude_c1_s111 : pipeline_b1_v4099_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s249_use_e1_exclude_c1_s249 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s113_use_e1_exclude_c1_s113 : pipeline_b1_v4100_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s250_use_e1_exclude_c1_s250 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s115_use_e1_exclude_c1_s115 : pipeline_b1_v4101_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s251_use_e1_exclude_c1_s251 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s78_use_e1_exclude_c1_s78 : pipeline_b1_v4102_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s252_use_e1_exclude_c1_s252 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s79_use_e1_exclude_c1_s79 : pipeline_b1_v4103_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s253_use_e1_exclude_c1_s253 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s83_use_e1_exclude_c1_s83 : pipeline_b1_v4104_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s254_use_e1_exclude_c1_s254 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s85_use_e1_exclude_c1_s85 : pipeline_b1_v4105_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s255_use_e1_exclude_c1_s255 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s87_use_e1_exclude_c1_s87 : pipeline_b1_v4106_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s256_use_e1_exclude_c1_s256 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s88_use_e1_exclude_c1_s88 : pipeline_b1_v4107_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s257_use_e1_exclude_c1_s257 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s132_use_e1_exclude_c1_s132 : pipeline_b1_v4108_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s258_use_e1_exclude_c1_s258 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s134_use_e1_exclude_c1_s134 : pipeline_b1_v4109_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s259_use_e1_exclude_c1_s259 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s91_use_e1_exclude_c1_s91 : pipeline_b1_v4110_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s260_use_e1_exclude_c1_s260 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s92_use_e1_exclude_c1_s92 : pipeline_b1_v4111_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s261_use_e1_exclude_c1_s261 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s116_use_e1_exclude_c1_s116 : pipeline_b1_v4112_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s262_use_e1_exclude_c1_s262 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s118_use_e1_exclude_c1_s118 : pipeline_b1_v4113_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s263_use_e1_exclude_c1_s263 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s170_use_e1_exclude_c1_s170 : pipeline_b1_v4114_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s264_use_e1_exclude_c1_s264 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s164_use_e1_exclude_c1_s164 : pipeline_b1_v4115_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s265_use_e1_exclude_c1_s265 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s69_use_e1_exclude_c1_s69 : pipeline_b1_v4116_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s266_use_e1_exclude_c1_s266 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s71_use_e1_exclude_c1_s71 : pipeline_b1_v4117_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s267_use_e1_exclude_c1_s267 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s175_use_e1_exclude_c1_s175 : pipeline_b1_v4118_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s268_use_e1_exclude_c1_s268 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s176_use_e1_exclude_c1_s176 : pipeline_b1_v4119_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s269_use_e1_exclude_c1_s269 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s163_use_e1_exclude_c1_s163 : pipeline_b1_v4120_g0_read_e1_w8s);
wire [7:0] direct_out_b48000001_c1_s270_use_e1_exclude_c1_s270 = (direct_out_b48000001_c1_s211_use_e1_exclude_c1_s211 ? direct_out_b48000001_c1_s179_use_e1_exclude_c1_s179 : pipeline_b1_v4121_g0_read_e1_w8s);
wire [31:0] pipeline_b1_v4132_g0_read_e1_w32s = pipeline_b1_v4132_g0_q;
wire [31:0] direct_out_b48000001_c1_s271_use_e1_exclude_c1_s271 = (direct_out_b48000001_c1_s212_use_e1_exclude_c1_s212 ? direct_out_b48000001_c1_s190_use_e1_exclude_c1_s190 : pipeline_b1_v4132_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4133_g0_read_e1_w32s = pipeline_b1_v4133_g0_q;
wire [31:0] direct_out_b48000001_c1_s272_use_e1_exclude_c1_s272 = (direct_out_b48000001_c1_s212_use_e1_exclude_c1_s212 ? direct_out_b48000001_c1_s82_use_e1_exclude_c1_s82 : pipeline_b1_v4133_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4134_g0_read_e1_w32s = pipeline_b1_v4134_g0_q;
wire [31:0] direct_out_b48000001_c1_s273_use_e1_exclude_c1_s273 = (direct_out_b48000001_c1_s212_use_e1_exclude_c1_s212 ? direct_out_b48000001_c1_s102_use_e1_exclude_c1_s102 : pipeline_b1_v4134_g0_read_e1_w32s);
wire [2:0] direct_out_b48000001_c1_s274_use_e1_exclude_c1_s274 = (direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65 ? direct_out_b48000001_c1_s209_use_e1_exclude_c1_s209 : pipeline_b1_v4217_g0_read_e1_w3u);
wire [2:0] direct_out_b48000001_c1_s275_use_e1_exclude_c1_s275 = (direct_out_b48000001_c1_s241_use_e1_exclude_c1_s241 ? 3'd6 : direct_out_b48000001_c1_s3_use_e1_exclude_c1_s3);
wire [31:0] direct_out_b48000001_c2_s1_use_e2_exclude_c2_s1;
wire [31:0] direct_out_b48000001_c2_s2_use_e2_exclude_c2_s2 = (direct_out_b48000001_c2_s1_use_e2_exclude_c2_s1 + 32'd22);
wire [31:0] direct_out_b48000001_c2_s4_use_e2_exclude_c2_s4;
wire [31:0] direct_out_b48000001_c2_s6_use_e2_exclude_c2_s6;
wire [31:0] direct_out_b48000001_c2_s8_use_e2_exclude_c2_s8;
wire [31:0] direct_out_b48000001_c2_s10_use_e2_exclude_c2_s10;
wire [31:0] direct_out_b48000001_c2_s12_use_e2_exclude_c2_s12;
wire [31:0] direct_out_b48000001_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b48000001_c2_s10_use_e2_exclude_c2_s10 ^ 32'd44798);
wire [31:0] direct_out_b48000001_c2_s14_use_e2_exclude_c2_s14 = (direct_out_b48000001_c2_s12_use_e2_exclude_c2_s12 ^ 32'd33024);
wire [31:0] direct_out_b48000001_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b48000001_c2_s14_use_e2_exclude_c2_s14 | direct_out_b48000001_c2_s13_use_e2_exclude_c2_s13);
wire direct_out_b48000001_c2_s16_use_e2_exclude_c2_s16 = ($unsigned(direct_out_b48000001_c2_s2_use_e2_exclude_c2_s2) < $unsigned(direct_out_b48000001_c2_s1_use_e2_exclude_c2_s1));
wire [31:0] direct_out_b48000001_c2_s17_use_e2_exclude_c2_s17;
wire [31:0] direct_out_b48000001_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b48000001_c2_s17_use_e2_exclude_c2_s17 | {{31{1'b0}}, direct_out_b48000001_c2_s16_use_e2_exclude_c2_s16});
wire [31:0] direct_out_b48000001_c2_s20_use_e2_exclude_c2_s20;
wire [7:0] direct_out_b48000001_c2_s21_use_e2_exclude_c2_s21;
wire direct_out_b48000001_c2_s22_use_e2_exclude_c2_s22 = (!(|direct_out_b48000001_c2_s6_use_e2_exclude_c2_s6));
wire [15:0] direct_out_b48000001_c2_s23_use_e2_exclude_c2_s23;
wire [23:0] direct_out_b48000001_c2_s24_use_e2_exclude_c2_s24;
wire direct_out_b48000001_c2_s25_use_e2_exclude_c2_s25;
wire direct_out_b48000001_c2_s26_use_e2_exclude_c2_s26 = (!(|direct_out_b48000001_c2_s15_use_e2_exclude_c2_s15));
wire direct_out_b48000001_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b48000001_c2_s26_use_e2_exclude_c2_s26 & direct_out_b48000001_c2_s25_use_e2_exclude_c2_s25);
wire direct_out_b48000001_c2_s28_use_e2_exclude_c2_s28;
wire direct_out_b48000001_c2_s30_use_e2_exclude_c2_s30;
wire direct_out_b48000001_c2_s31_use_e2_exclude_c2_s31 = (|direct_out_b48000001_c2_s18_use_e2_exclude_c2_s18);
wire direct_out_b48000001_c2_s32_use_e2_exclude_c2_s32;
wire direct_out_b48000001_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b48000001_c2_s32_use_e2_exclude_c2_s32 | direct_out_b48000001_c2_s31_use_e2_exclude_c2_s31);
wire direct_out_b48000001_c2_s34_use_e2_exclude_c2_s34 = (!direct_out_b48000001_c2_s33_use_e2_exclude_c2_s33);
wire direct_out_b48000001_c2_s35_use_e2_exclude_c2_s35 = ($unsigned({{24{1'b0}}, direct_out_b48000001_c2_s21_use_e2_exclude_c2_s21}) == $unsigned(32'd255));
wire pipeline_b1_v4216_g0_read_e2_w1u = pipeline_b1_v4216_g0_q;
wire direct_out_b48000001_c2_s36_use_e2_exclude_c2_s36 = (pipeline_b1_v4216_g0_read_e2_w1u & direct_out_b48000001_c2_s35_use_e2_exclude_c2_s35);
wire direct_out_b48000001_c2_s37_use_e2_exclude_c2_s37;
wire direct_out_b48000001_c2_s39_use_e2_exclude_c2_s39;
wire [3:0] direct_out_b48000001_c2_s40_use_e2_exclude_c2_s40;
wire direct_out_b48000001_c2_s41_use_e2_exclude_c2_s41 = ($unsigned({{16{1'b0}}, direct_out_b48000001_c2_s23_use_e2_exclude_c2_s23}) == $unsigned(32'd65280));
wire direct_out_b48000001_c2_s42_use_e2_exclude_c2_s42;
wire direct_out_b48000001_c2_s43_use_e2_exclude_c2_s43 = (direct_out_b48000001_c2_s41_use_e2_exclude_c2_s41 & direct_out_b48000001_c2_s39_use_e2_exclude_c2_s39);
wire direct_out_b48000001_c2_s44_use_e2_exclude_c2_s44 = (direct_out_b48000001_c2_s42_use_e2_exclude_c2_s42 & direct_out_b48000001_c2_s41_use_e2_exclude_c2_s41);
wire direct_out_b48000001_c2_s45_use_e2_exclude_c2_s45;
wire direct_out_b48000001_c2_s46_use_e2_exclude_c2_s46;
wire direct_out_b48000001_c2_s47_use_e2_exclude_c2_s47;
wire direct_out_b48000001_c2_s48_use_e2_exclude_c2_s48 = (direct_out_b48000001_c2_s47_use_e2_exclude_c2_s47 | direct_out_b48000001_c2_s46_use_e2_exclude_c2_s46);
wire direct_out_b48000001_c2_s49_use_e2_exclude_c2_s49 = ($unsigned({{8{1'b0}}, direct_out_b48000001_c2_s24_use_e2_exclude_c2_s24}) == $unsigned(32'd16711680));
wire direct_out_b48000001_c2_s50_use_e2_exclude_c2_s50 = (direct_out_b48000001_c2_s45_use_e2_exclude_c2_s45 & direct_out_b48000001_c2_s49_use_e2_exclude_c2_s49);
wire direct_out_b48000001_c2_s51_use_e2_exclude_c2_s51;
wire direct_out_b48000001_c2_s52_use_e2_exclude_c2_s52 = (direct_out_b48000001_c2_s49_use_e2_exclude_c2_s49 & direct_out_b48000001_c2_s48_use_e2_exclude_c2_s48);
wire direct_out_b48000001_c2_s53_use_e2_exclude_c2_s53;
wire direct_out_b48000001_c2_s54_use_e2_exclude_c2_s54 = (direct_out_b48000001_c2_s51_use_e2_exclude_c2_s51 & direct_out_b48000001_c2_s53_use_e2_exclude_c2_s53);
wire direct_out_b48000001_c2_s55_use_e2_exclude_c2_s55;
wire direct_out_b48000001_c2_s56_use_e2_exclude_c2_s56;
wire direct_out_b48000001_c2_s57_use_e2_exclude_c2_s57;
wire direct_out_b48000001_c2_s58_use_e2_exclude_c2_s58 = ($unsigned({{28{1'b0}}, direct_out_b48000001_c2_s40_use_e2_exclude_c2_s40}) == $unsigned(32'd15));
wire direct_out_b48000001_c2_s59_use_e2_exclude_c2_s59 = (direct_out_b48000001_c2_s55_use_e2_exclude_c2_s55 & direct_out_b48000001_c2_s58_use_e2_exclude_c2_s58);
wire direct_out_b48000001_c2_s60_use_e2_exclude_c2_s60 = (direct_out_b48000001_c2_s57_use_e2_exclude_c2_s57 | direct_out_b48000001_c2_s56_use_e2_exclude_c2_s56);
wire direct_out_b48000001_c2_s61_use_e2_exclude_c2_s61;
wire direct_out_b48000001_c2_s62_use_e2_exclude_c2_s62 = (direct_out_b48000001_c2_s61_use_e2_exclude_c2_s61 ? direct_out_b48000001_c2_s55_use_e2_exclude_c2_s55 : direct_out_b48000001_c2_s59_use_e2_exclude_c2_s59);
wire direct_out_b48000001_c2_s63_use_e2_exclude_c2_s63 = (direct_out_b48000001_c2_s53_use_e2_exclude_c2_s53 & direct_out_b48000001_c2_s60_use_e2_exclude_c2_s60);
wire direct_out_b48000001_c2_s64_use_e2_exclude_c2_s64;
wire [31:0] pipeline_b1_v4218_g0_read_e2_w32s = pipeline_b1_v4218_g0_q;
wire [31:0] direct_out_b48000001_c2_s65_use_e2_exclude_c2_s65;
wire direct_out_b48000001_c2_s66_use_e2_exclude_c2_s66;
wire direct_out_b48000001_c2_s67_use_e2_exclude_c2_s67;
wire direct_out_b48000001_c2_s68_use_e2_exclude_c2_s68;
wire direct_out_b48000001_c2_s70_use_e2_exclude_c2_s70 = (direct_out_b48000001_c2_s67_use_e2_exclude_c2_s67 | direct_out_b48000001_c2_s66_use_e2_exclude_c2_s66);
wire direct_out_b48000001_c2_s71_use_e2_exclude_c2_s71 = (!direct_out_b48000001_c2_s64_use_e2_exclude_c2_s64);
wire direct_out_b48000001_c2_s72_use_e2_exclude_c2_s72;
wire direct_out_b48000001_c2_s73_use_e2_exclude_c2_s73 = (direct_out_b48000001_c2_s71_use_e2_exclude_c2_s71 & direct_out_b48000001_c2_s68_use_e2_exclude_c2_s68);
wire direct_out_b48000001_c2_s74_use_e2_exclude_c2_s74;
wire direct_out_b48000001_c2_s75_use_e2_exclude_c2_s75 = (direct_out_b48000001_c2_s58_use_e2_exclude_c2_s58 & direct_out_b48000001_c2_s70_use_e2_exclude_c2_s70);
wire direct_out_b48000001_c2_s76_use_e2_exclude_c2_s76 = (direct_out_b48000001_c2_s74_use_e2_exclude_c2_s74 | direct_out_b48000001_c2_s73_use_e2_exclude_c2_s73);
wire direct_out_b48000001_c2_s77_use_e2_exclude_c2_s77;
wire direct_out_b48000001_c2_s79_use_e2_exclude_c2_s79;
wire direct_out_b48000001_c2_s80_use_e2_exclude_c2_s80 = (direct_out_b48000001_c2_s79_use_e2_exclude_c2_s79 | direct_out_b48000001_c2_s77_use_e2_exclude_c2_s77);
wire direct_out_b48000001_c2_s81_use_e2_exclude_c2_s81;
wire direct_out_b48000001_c2_s83_use_e2_exclude_c2_s83 = (!direct_out_b48000001_c2_s81_use_e2_exclude_c2_s81);
wire direct_out_b48000001_c2_s84_use_e2_exclude_c2_s84;
wire direct_out_b48000001_c2_s85_use_e2_exclude_c2_s85 = (direct_out_b48000001_c2_s72_use_e2_exclude_c2_s72 | direct_out_b48000001_c2_s84_use_e2_exclude_c2_s84);
wire direct_out_b48000001_c2_s86_use_e2_exclude_c2_s86;
wire pipeline_b1_v4213_g0_read_e2_w1u = pipeline_b1_v4213_g0_q;
wire pipeline_b1_v4214_g0_read_e2_w1u = pipeline_b1_v4214_g0_q;
wire direct_out_b48000001_c2_s87_use_e2_exclude_c2_s87 = (direct_out_b48000001_c2_s73_use_e2_exclude_c2_s73 ? pipeline_b1_v4213_g0_read_e2_w1u : pipeline_b1_v4214_g0_read_e2_w1u);
wire direct_out_b48000001_c2_s91_use_e2_exclude_c2_s91 = ($unsigned(direct_out_b48000001_c2_s65_use_e2_exclude_c2_s65) == $unsigned(32'd1));
wire direct_out_b48000001_c2_s92_use_e2_exclude_c2_s92 = (!(|direct_out_b48000001_c2_s65_use_e2_exclude_c2_s65));
wire direct_out_b48000001_c2_s97_use_e2_exclude_c2_s97 = (!direct_out_b48000001_c2_s86_use_e2_exclude_c2_s86);
wire [31:0] pipeline_b1_v4172_g0_read_e2_w32s = pipeline_b1_v4172_g0_q;
wire [31:0] pipeline_b1_v4171_g0_read_e2_w32s = pipeline_b1_v4171_g0_q;
wire [31:0] pipeline_b1_v4170_g0_read_e2_w32s = pipeline_b1_v4170_g0_q;
wire [31:0] pipeline_b1_v4169_g0_read_e2_w32s = pipeline_b1_v4169_g0_q;
wire [31:0] pipeline_b1_v4168_g0_read_e2_w32s = pipeline_b1_v4168_g0_q;
wire [31:0] pipeline_b1_v4167_g0_read_e2_w32s = pipeline_b1_v4167_g0_q;
wire [31:0] pipeline_b1_v4166_g0_read_e2_w32s = pipeline_b1_v4166_g0_q;
wire [31:0] pipeline_b1_v4165_g0_read_e2_w32s = pipeline_b1_v4165_g0_q;
wire [31:0] pipeline_b1_v4164_g0_read_e2_w32s = pipeline_b1_v4164_g0_q;
wire [1:0] pipeline_b1_v4163_g0_read_e2_w2u = pipeline_b1_v4163_g0_q;
wire [3:0] pipeline_b1_v4370_g0_read_e2_w4s = pipeline_b1_v4370_g0_q;
wire [3:0] direct_out_b48000001_c2_s135_use_e2_exclude_c2_s135 = (pipeline_b1_v4370_g0_read_e2_w4s & 4'd14);
wire direct_out_b48000001_c2_s136_use_e2_exclude_c2_s136 = ($unsigned({{28{1'b0}}, direct_out_b48000001_c2_s135_use_e2_exclude_c2_s135}) == $unsigned(32'd4));
wire [2:0] direct_out_b48000001_c2_s137_use_e2_exclude_c2_s137 = (direct_out_b48000001_c2_s136_use_e2_exclude_c2_s136 ? 3'd6 : 3'd0);
wire [31:0] pipeline_b1_v4370_g0_read_e2_w32s = pipeline_b1_v4370_g0_q;
wire [31:0] direct_out_b48000001_c2_s140_use_e2_exclude_c2_s140 = ({{29{1'b0}}, direct_out_b48000001_c2_s137_use_e2_exclude_c2_s137} + pipeline_b1_v4370_g0_read_e2_w32s);
wire [7:0] direct_out_b48000001_c2_s141_use_e2_exclude_c2_s141 = direct_out_b48000001_c2_s140_use_e2_exclude_c2_s140[7:0];
wire [2:0] direct_out_b48000001_c2_s142_use_e2_exclude_c2_s142 = direct_out_b48000001_c2_s141_use_e2_exclude_c2_s141[2:0];
wire [31:0] pipeline_b1_v4185_g0_read_e2_w32s = pipeline_b1_v4185_g0_q;
wire [31:0] direct_out_b48000001_c2_s158_use_e2_exclude_c2_s158 = (direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 ? pipeline_b1_v4185_g0_read_e2_w32s : 32'd0);
wire [31:0] pipeline_b1_v4186_g0_read_e2_w32s = pipeline_b1_v4186_g0_q;
wire [31:0] direct_out_b48000001_c2_s159_use_e2_exclude_c2_s159 = (direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 ? pipeline_b1_v4186_g0_read_e2_w32s : 32'd0);
wire [31:0] pipeline_b1_v4187_g0_read_e2_w32s = pipeline_b1_v4187_g0_q;
wire [31:0] direct_out_b48000001_c2_s160_use_e2_exclude_c2_s160 = (direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 ? pipeline_b1_v4187_g0_read_e2_w32s : 32'd0);
wire [31:0] pipeline_b1_v4188_g0_read_e2_w32s = pipeline_b1_v4188_g0_q;
wire [31:0] direct_out_b48000001_c2_s161_use_e2_exclude_c2_s161 = (direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 ? pipeline_b1_v4188_g0_read_e2_w32s : 32'd0);
wire [31:0] pipeline_b1_v4189_g0_read_e2_w32s = pipeline_b1_v4189_g0_q;
wire [31:0] direct_out_b48000001_c2_s162_use_e2_exclude_c2_s162 = (direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 ? pipeline_b1_v4189_g0_read_e2_w32s : 32'd0);
wire [31:0] pipeline_b1_v4190_g0_read_e2_w32s = pipeline_b1_v4190_g0_q;
wire [31:0] direct_out_b48000001_c2_s163_use_e2_exclude_c2_s163 = (direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 ? pipeline_b1_v4190_g0_read_e2_w32s : 32'd0);
wire [31:0] pipeline_b1_v4191_g0_read_e2_w32s = pipeline_b1_v4191_g0_q;
wire [31:0] direct_out_b48000001_c2_s164_use_e2_exclude_c2_s164 = (direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 ? pipeline_b1_v4191_g0_read_e2_w32s : 32'd0);
wire [31:0] pipeline_b1_v4192_g0_read_e2_w32s = pipeline_b1_v4192_g0_q;
wire [31:0] direct_out_b48000001_c2_s165_use_e2_exclude_c2_s165 = (direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 ? pipeline_b1_v4192_g0_read_e2_w32s : 32'd0);
wire [1:0] direct_out_b48000001_c2_s166_use_e2_exclude_c2_s166;
wire [31:0] pipeline_b1_v4184_g0_read_e2_w32s = pipeline_b1_v4184_g0_q;
wire [31:0] direct_out_b48000001_c2_s167_use_e2_exclude_c2_s167 = (direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 ? pipeline_b1_v4184_g0_read_e2_w32s : 32'd0);
wire [31:0] direct_out_b48000001_c2_s176_use_e2_exclude_c2_s176 = (direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 ? pipeline_b1_v4185_g0_read_e2_w32s : 32'd0);
wire [31:0] direct_out_b48000001_c2_s177_use_e2_exclude_c2_s177 = (direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 ? pipeline_b1_v4186_g0_read_e2_w32s : 32'd0);
wire [31:0] direct_out_b48000001_c2_s178_use_e2_exclude_c2_s178 = (direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 ? pipeline_b1_v4187_g0_read_e2_w32s : 32'd0);
wire [31:0] direct_out_b48000001_c2_s179_use_e2_exclude_c2_s179 = (direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 ? pipeline_b1_v4188_g0_read_e2_w32s : 32'd0);
wire [31:0] direct_out_b48000001_c2_s180_use_e2_exclude_c2_s180 = (direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 ? pipeline_b1_v4189_g0_read_e2_w32s : 32'd0);
wire [31:0] direct_out_b48000001_c2_s181_use_e2_exclude_c2_s181 = (direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 ? pipeline_b1_v4190_g0_read_e2_w32s : 32'd0);
wire [31:0] direct_out_b48000001_c2_s182_use_e2_exclude_c2_s182 = (direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 ? pipeline_b1_v4191_g0_read_e2_w32s : 32'd0);
wire [31:0] direct_out_b48000001_c2_s183_use_e2_exclude_c2_s183 = (direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 ? pipeline_b1_v4192_g0_read_e2_w32s : 32'd0);
wire [1:0] direct_out_b48000001_c2_s184_use_e2_exclude_c2_s184;
wire [31:0] direct_out_b48000001_c2_s185_use_e2_exclude_c2_s185 = (direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 ? pipeline_b1_v4184_g0_read_e2_w32s : 32'd0);
wire [31:0] direct_out_b48000001_c2_s196_use_e2_exclude_c2_s196 = (direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 ? 32'd0 : pipeline_b1_v4185_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s197_use_e2_exclude_c2_s197 = (direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 ? 32'd0 : pipeline_b1_v4186_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s198_use_e2_exclude_c2_s198 = (direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 ? 32'd0 : pipeline_b1_v4187_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s199_use_e2_exclude_c2_s199 = (direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 ? 32'd0 : pipeline_b1_v4188_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s200_use_e2_exclude_c2_s200 = (direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 ? 32'd0 : pipeline_b1_v4189_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s201_use_e2_exclude_c2_s201 = (direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 ? 32'd0 : pipeline_b1_v4190_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s202_use_e2_exclude_c2_s202 = (direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 ? 32'd0 : pipeline_b1_v4191_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s203_use_e2_exclude_c2_s203 = (direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 ? 32'd0 : pipeline_b1_v4192_g0_read_e2_w32s);
wire [1:0] direct_out_b48000001_c2_s204_use_e2_exclude_c2_s204;
wire [31:0] direct_out_b48000001_c2_s205_use_e2_exclude_c2_s205 = (direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 ? 32'd0 : pipeline_b1_v4184_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4423_g0_read_e2_w32s = pipeline_b1_v4423_g0_q;
wire [15:0] pipeline_b1_v4373_g0_read_e2_w16s = pipeline_b1_v4373_g0_q;
wire [11:0] pipeline_b1_v4374_g0_read_e2_w12s = pipeline_b1_v4374_g0_q;
wire [15:0] pipeline_b1_v4371_g0_read_e2_w16s = pipeline_b1_v4371_g0_q;
wire [15:0] pipeline_b1_v4200_g0_read_e2_w16u = pipeline_b1_v4200_g0_q;
wire [15:0] direct_out_b48000001_c2_s212_use_e2_exclude_c2_s212 = (direct_out_b48000001_c2_s132_use_e2_exclude_c2_s132 ? pipeline_b1_v4373_g0_read_e2_w16s : pipeline_b1_v4200_g0_read_e2_w16u);
wire [11:0] pipeline_b1_v4196_g0_read_e2_w12u = pipeline_b1_v4196_g0_q;
wire [11:0] direct_out_b48000001_c2_s213_use_e2_exclude_c2_s213 = (direct_out_b48000001_c2_s132_use_e2_exclude_c2_s132 ? pipeline_b1_v4374_g0_read_e2_w12s : pipeline_b1_v4196_g0_read_e2_w12u);
wire [31:0] pipeline_b1_v4372_g0_read_e2_w32s = pipeline_b1_v4372_g0_q;
wire [31:0] pipeline_b1_v4199_g0_read_e2_w32s = pipeline_b1_v4199_g0_q;
wire [31:0] direct_out_b48000001_c2_s214_use_e2_exclude_c2_s214 = (direct_out_b48000001_c2_s132_use_e2_exclude_c2_s132 ? pipeline_b1_v4372_g0_read_e2_w32s : pipeline_b1_v4199_g0_read_e2_w32s);
wire [15:0] pipeline_b1_v4202_g0_read_e2_w16u = pipeline_b1_v4202_g0_q;
wire [15:0] direct_out_b48000001_c2_s215_use_e2_exclude_c2_s215 = (direct_out_b48000001_c2_s132_use_e2_exclude_c2_s132 ? pipeline_b1_v4371_g0_read_e2_w16s : pipeline_b1_v4202_g0_read_e2_w16u);
wire [31:0] pipeline_b1_v4201_g0_read_e2_w32s = pipeline_b1_v4201_g0_q;
wire [31:0] direct_out_b48000001_c2_s216_use_e2_exclude_c2_s216 = (direct_out_b48000001_c2_s132_use_e2_exclude_c2_s132 ? pipeline_b1_v4370_g0_read_e2_w32s : pipeline_b1_v4201_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s217_use_e2_exclude_c2_s217 = (direct_out_b48000001_c2_s4_use_e2_exclude_c2_s4 ^ {{16{1'b0}}, direct_out_b48000001_c2_s212_use_e2_exclude_c2_s212});
wire [31:0] direct_out_b48000001_c2_s218_use_e2_exclude_c2_s218;
wire [31:0] direct_out_b48000001_c2_s219_use_e2_exclude_c2_s219 = (direct_out_b48000001_c2_s6_use_e2_exclude_c2_s6 ^ {{20{1'b0}}, direct_out_b48000001_c2_s213_use_e2_exclude_c2_s213});
wire [31:0] direct_out_b48000001_c2_s221_use_e2_exclude_c2_s221 = (direct_out_b48000001_c2_s8_use_e2_exclude_c2_s8 ^ {{16{1'b0}}, direct_out_b48000001_c2_s215_use_e2_exclude_c2_s215});
wire [31:0] direct_out_b48000001_c2_s222_use_e2_exclude_c2_s222;
wire [31:0] direct_out_b48000001_c2_s223_use_e2_exclude_c2_s223 = (direct_out_b48000001_c2_s218_use_e2_exclude_c2_s218 | direct_out_b48000001_c2_s217_use_e2_exclude_c2_s217);
wire [31:0] direct_out_b48000001_c2_s224_use_e2_exclude_c2_s224 = (direct_out_b48000001_c2_s222_use_e2_exclude_c2_s222 | direct_out_b48000001_c2_s221_use_e2_exclude_c2_s221);
wire direct_out_b48000001_c2_s225_use_e2_exclude_c2_s225 = (|{{28{1'b0}}, pipeline_b1_v4370_g0_read_e2_w4s});
wire [27:0] direct_out_b48000001_c2_s226_use_e2_exclude_c2_s226 = (pipeline_b1_v4370_g0_read_e2_w32s >> 4);
wire direct_out_b48000001_c2_s227_use_e2_exclude_c2_s227 = (!direct_out_b48000001_c2_s134_use_e2_exclude_c2_s134);
wire direct_out_b48000001_c2_s228_use_e2_exclude_c2_s228 = ($unsigned({{28{1'b0}}, pipeline_b1_v4370_g0_read_e2_w4s}) != $unsigned(32'd1));
wire direct_out_b48000001_c2_s229_use_e2_exclude_c2_s229 = (direct_out_b48000001_c2_s225_use_e2_exclude_c2_s225 | direct_out_b48000001_c2_s227_use_e2_exclude_c2_s227);
wire [15:0] direct_out_b48000001_c2_s230_use_e2_exclude_c2_s230 = direct_out_b48000001_c2_s226_use_e2_exclude_c2_s226[15:0];
wire [15:0] pipeline_b1_v4198_g0_read_e2_w16u = pipeline_b1_v4198_g0_q;
wire [15:0] direct_out_b48000001_c2_s231_use_e2_exclude_c2_s231 = (direct_out_b48000001_c2_s229_use_e2_exclude_c2_s229 ? pipeline_b1_v4198_g0_read_e2_w16u : direct_out_b48000001_c2_s230_use_e2_exclude_c2_s230);
wire direct_out_b48000001_c2_s232_use_e2_exclude_c2_s232 = (direct_out_b48000001_c2_s228_use_e2_exclude_c2_s228 | direct_out_b48000001_c2_s227_use_e2_exclude_c2_s227);
wire [15:0] pipeline_b1_v4197_g0_read_e2_w16u = pipeline_b1_v4197_g0_q;
wire [15:0] direct_out_b48000001_c2_s233_use_e2_exclude_c2_s233 = (direct_out_b48000001_c2_s232_use_e2_exclude_c2_s232 ? pipeline_b1_v4197_g0_read_e2_w16u : direct_out_b48000001_c2_s230_use_e2_exclude_c2_s230);
wire [31:0] direct_out_b48000001_c2_s234_use_e2_exclude_c2_s234 = (direct_out_b48000001_c2_s20_use_e2_exclude_c2_s20 ^ {{16{1'b0}}, direct_out_b48000001_c2_s231_use_e2_exclude_c2_s231});
wire [31:0] direct_out_b48000001_c2_s235_use_e2_exclude_c2_s235 = (direct_out_b48000001_c2_s20_use_e2_exclude_c2_s20 ^ {{16{1'b0}}, direct_out_b48000001_c2_s233_use_e2_exclude_c2_s233});
wire direct_out_b48000001_c2_s236_use_e2_exclude_c2_s236 = (!(|direct_out_b48000001_c2_s219_use_e2_exclude_c2_s219));
wire [1:0] pipeline_b1_v4370_g0_read_e2_w2s = pipeline_b1_v4370_g0_q;
wire direct_out_b48000001_c2_s238_use_e2_exclude_c2_s238 = (direct_out_b48000001_c2_s236_use_e2_exclude_c2_s236 | direct_out_b48000001_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b48000001_c2_s239_use_e2_exclude_c2_s239 = (!(|direct_out_b48000001_c2_s223_use_e2_exclude_c2_s223));
wire direct_out_b48000001_c2_s240_use_e2_exclude_c2_s240 = (direct_out_b48000001_c2_s239_use_e2_exclude_c2_s239 & direct_out_b48000001_c2_s238_use_e2_exclude_c2_s238);
wire direct_out_b48000001_c2_s241_use_e2_exclude_c2_s241 = (!(|direct_out_b48000001_c2_s224_use_e2_exclude_c2_s224));
wire direct_out_b48000001_c2_s242_use_e2_exclude_c2_s242 = (!(|{{28{1'b0}}, pipeline_b1_v4370_g0_read_e2_w4s}));
wire direct_out_b48000001_c2_s243_use_e2_exclude_c2_s243 = ($unsigned({{28{1'b0}}, pipeline_b1_v4370_g0_read_e2_w4s}) == $unsigned(32'd1));
wire direct_out_b48000001_c2_s244_use_e2_exclude_c2_s244 = (direct_out_b48000001_c2_s241_use_e2_exclude_c2_s241 & direct_out_b48000001_c2_s240_use_e2_exclude_c2_s240);
wire [8:0] direct_out_b48000001_c2_s245_use_e2_exclude_c2_s245 = (direct_out_b48000001_c2_s243_use_e2_exclude_c2_s243 ? 9'd256 : {{8{1'b0}}, direct_out_b48000001_c2_s242_use_e2_exclude_c2_s242});
wire direct_out_b48000001_c2_s246_use_e2_exclude_c2_s246 = (direct_out_b48000001_c2_s27_use_e2_exclude_c2_s27 & direct_out_b48000001_c2_s244_use_e2_exclude_c2_s244);
wire [8:0] direct_out_b48000001_c2_s247_use_e2_exclude_c2_s247 = (direct_out_b48000001_c2_s134_use_e2_exclude_c2_s134 ? direct_out_b48000001_c2_s245_use_e2_exclude_c2_s245 : 9'd0);
wire direct_out_b48000001_c2_s248_use_e2_exclude_c2_s248 = (direct_out_b48000001_c2_s28_use_e2_exclude_c2_s28 & direct_out_b48000001_c2_s246_use_e2_exclude_c2_s246);
wire direct_out_b48000001_c2_s249_use_e2_exclude_c2_s249 = ($unsigned({{30{1'b0}}, pipeline_b1_v4370_g0_read_e2_w2s}) == $unsigned(32'd3));
wire [8:0] pipeline_b1_v4195_g0_read_e2_w9u = pipeline_b1_v4195_g0_q;
wire [8:0] direct_out_b48000001_c2_s250_use_e2_exclude_c2_s250 = (direct_out_b48000001_c2_s247_use_e2_exclude_c2_s247 | pipeline_b1_v4195_g0_read_e2_w9u);
wire direct_out_b48000001_c2_s251_use_e2_exclude_c2_s251 = direct_out_b48000001_c2_s250_use_e2_exclude_c2_s250[0];
wire direct_out_b48000001_c2_s252_use_e2_exclude_c2_s252 = (!(|direct_out_b48000001_c2_s234_use_e2_exclude_c2_s234));
wire direct_out_b48000001_c2_s253_use_e2_exclude_c2_s253 = (direct_out_b48000001_c2_s30_use_e2_exclude_c2_s30 & direct_out_b48000001_c2_s248_use_e2_exclude_c2_s248);
wire direct_out_b48000001_c2_s254_use_e2_exclude_c2_s254 = (!(|direct_out_b48000001_c2_s235_use_e2_exclude_c2_s235));
wire [23:0] direct_out_b48000001_c2_s256_use_e2_exclude_c2_s256 = ({{15{1'b0}}, direct_out_b48000001_c2_s250_use_e2_exclude_c2_s250} >> 8);
wire direct_out_b48000001_c2_s257_use_e2_exclude_c2_s257 = direct_out_b48000001_c2_s256_use_e2_exclude_c2_s256[0];
wire pipeline_b1_v4194_g0_read_e2_w1u = pipeline_b1_v4194_g0_q;
wire direct_out_b48000001_c2_s258_use_e2_exclude_c2_s258 = (direct_out_b48000001_c2_s139_use_e2_exclude_c2_s139 ? direct_out_b48000001_c2_s249_use_e2_exclude_c2_s249 : pipeline_b1_v4194_g0_read_e2_w1u);
wire direct_out_b48000001_c2_s259_use_e2_exclude_c2_s259 = (direct_out_b48000001_c2_s252_use_e2_exclude_c2_s252 & direct_out_b48000001_c2_s251_use_e2_exclude_c2_s251);
wire direct_out_b48000001_c2_s260_use_e2_exclude_c2_s260 = (direct_out_b48000001_c2_s258_use_e2_exclude_c2_s258 & direct_out_b48000001_c2_s253_use_e2_exclude_c2_s253);
wire direct_out_b48000001_c2_s261_use_e2_exclude_c2_s261 = (!direct_out_b48000001_c2_s259_use_e2_exclude_c2_s259);
wire direct_out_b48000001_c2_s262_use_e2_exclude_c2_s262 = (direct_out_b48000001_c2_s257_use_e2_exclude_c2_s257 & direct_out_b48000001_c2_s254_use_e2_exclude_c2_s254);
wire direct_out_b48000001_c2_s263_use_e2_exclude_c2_s263 = (direct_out_b48000001_c2_s260_use_e2_exclude_c2_s260 & direct_out_b48000001_c2_s34_use_e2_exclude_c2_s34);
wire direct_out_b48000001_c2_s264_use_e2_exclude_c2_s264 = (!direct_out_b48000001_c2_s262_use_e2_exclude_c2_s262);
wire direct_out_b48000001_c2_s265_use_e2_exclude_c2_s265 = (direct_out_b48000001_c2_s263_use_e2_exclude_c2_s263 & direct_out_b48000001_c2_s261_use_e2_exclude_c2_s261);
wire direct_out_b48000001_c2_s266_use_e2_exclude_c2_s266 = (direct_out_b48000001_c2_s265_use_e2_exclude_c2_s265 & direct_out_b48000001_c2_s264_use_e2_exclude_c2_s264);
wire direct_out_b48000001_c2_s267_use_e2_exclude_c2_s267 = (direct_out_b48000001_c2_s262_use_e2_exclude_c2_s262 & direct_out_b48000001_c2_s265_use_e2_exclude_c2_s265);
wire direct_out_b48000001_c2_s268_use_e2_exclude_c2_s268 = (direct_out_b48000001_c2_s37_use_e2_exclude_c2_s37 & direct_out_b48000001_c2_s246_use_e2_exclude_c2_s246);
wire direct_out_b48000001_c2_s269_use_e2_exclude_c2_s269 = (direct_out_b48000001_c2_s260_use_e2_exclude_c2_s260 & direct_out_b48000001_c2_s33_use_e2_exclude_c2_s33);
wire direct_out_b48000001_c2_s270_use_e2_exclude_c2_s270 = (!direct_out_b48000001_c2_s258_use_e2_exclude_c2_s258);
wire direct_out_b48000001_c2_s271_use_e2_exclude_c2_s271 = (direct_out_b48000001_c2_s259_use_e2_exclude_c2_s259 & direct_out_b48000001_c2_s263_use_e2_exclude_c2_s263);
wire direct_out_b48000001_c2_s272_use_e2_exclude_c2_s272 = (direct_out_b48000001_c2_s268_use_e2_exclude_c2_s268 | direct_out_b48000001_c2_s253_use_e2_exclude_c2_s253);
wire direct_out_b48000001_c2_s273_use_e2_exclude_c2_s273 = (direct_out_b48000001_c2_s258_use_e2_exclude_c2_s258 & direct_out_b48000001_c2_s268_use_e2_exclude_c2_s268);
wire direct_out_b48000001_c2_s274_use_e2_exclude_c2_s274 = (direct_out_b48000001_c2_s272_use_e2_exclude_c2_s272 & direct_out_b48000001_c2_s270_use_e2_exclude_c2_s270);
wire [1:0] direct_out_b48000001_c2_s275_use_e2_exclude_c2_s275 = (direct_out_b48000001_c2_s269_use_e2_exclude_c2_s269 ? 2'd2 : 2'd0);
wire [1:0] direct_out_b48000001_c2_s276_use_e2_exclude_c2_s276 = (direct_out_b48000001_c2_s275_use_e2_exclude_c2_s275 | {{1{1'b0}}, direct_out_b48000001_c2_s274_use_e2_exclude_c2_s274});
wire [2:0] direct_out_b48000001_c2_s277_use_e2_exclude_c2_s277 = (direct_out_b48000001_c2_s273_use_e2_exclude_c2_s273 ? 3'd6 : 3'd0);
wire [2:0] direct_out_b48000001_c2_s278_use_e2_exclude_c2_s278 = (direct_out_b48000001_c2_s277_use_e2_exclude_c2_s277 | {{1{1'b0}}, direct_out_b48000001_c2_s276_use_e2_exclude_c2_s276});
wire [31:0] pipeline_b1_v4130_g0_read_e2_w32s = pipeline_b1_v4130_g0_q;
wire [31:0] pipeline_b1_v4375_g0_read_e2_w32s = pipeline_b1_v4375_g0_q;
wire [31:0] pipeline_b1_v4131_g0_read_e2_w32s = pipeline_b1_v4131_g0_q;
wire [31:0] pipeline_b1_v4376_g0_read_e2_w32s = pipeline_b1_v4376_g0_q;
wire [31:0] pipeline_b1_v4203_g0_read_e2_w32s = pipeline_b1_v4203_g0_q;
wire [31:0] pipeline_b1_v4204_g0_read_e2_w32s = pipeline_b1_v4204_g0_q;
wire [31:0] pipeline_b1_v4371_g0_read_e2_w32s = pipeline_b1_v4371_g0_q;
wire [31:0] pipeline_b1_v4205_g0_read_e2_w32s = pipeline_b1_v4205_g0_q;
wire [31:0] pipeline_b1_v4206_g0_read_e2_w32s = pipeline_b1_v4206_g0_q;
wire [31:0] pipeline_b1_v4373_g0_read_e2_w32s = pipeline_b1_v4373_g0_q;
wire [31:0] pipeline_b1_v4207_g0_read_e2_w32s = pipeline_b1_v4207_g0_q;
wire [31:0] pipeline_b1_v4374_g0_read_e2_w32s = pipeline_b1_v4374_g0_q;
wire [31:0] pipeline_b1_v4211_g0_read_e2_w32s = pipeline_b1_v4211_g0_q;
wire direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288;
wire [31:0] pipeline_b1_v4554_g0_read_e2_w32s = pipeline_b1_v4554_g0_q;
wire [31:0] pipeline_b1_v4122_g0_read_e2_w32s = pipeline_b1_v4122_g0_q;
wire [31:0] direct_out_b48000001_c2_s290_use_e2_exclude_c2_s290;
wire [31:0] pipeline_b1_v4361_g0_read_e2_w32s = pipeline_b1_v4361_g0_q;
wire [31:0] pipeline_b1_v4123_g0_read_e2_w32s = pipeline_b1_v4123_g0_q;
wire [31:0] direct_out_b48000001_c2_s291_use_e2_exclude_c2_s291;
wire [31:0] pipeline_b1_v4362_g0_read_e2_w32s = pipeline_b1_v4362_g0_q;
wire [31:0] pipeline_b1_v4124_g0_read_e2_w32s = pipeline_b1_v4124_g0_q;
wire [31:0] direct_out_b48000001_c2_s292_use_e2_exclude_c2_s292;
wire [31:0] pipeline_b1_v4363_g0_read_e2_w32s = pipeline_b1_v4363_g0_q;
wire [31:0] pipeline_b1_v4125_g0_read_e2_w32s = pipeline_b1_v4125_g0_q;
wire [31:0] direct_out_b48000001_c2_s293_use_e2_exclude_c2_s293;
wire [31:0] pipeline_b1_v4364_g0_read_e2_w32s = pipeline_b1_v4364_g0_q;
wire [31:0] pipeline_b1_v4126_g0_read_e2_w32s = pipeline_b1_v4126_g0_q;
wire [31:0] direct_out_b48000001_c2_s294_use_e2_exclude_c2_s294;
wire [31:0] pipeline_b1_v4365_g0_read_e2_w32s = pipeline_b1_v4365_g0_q;
wire [31:0] pipeline_b1_v4127_g0_read_e2_w32s = pipeline_b1_v4127_g0_q;
wire [31:0] direct_out_b48000001_c2_s295_use_e2_exclude_c2_s295;
wire [31:0] pipeline_b1_v4366_g0_read_e2_w32s = pipeline_b1_v4366_g0_q;
wire [31:0] pipeline_b1_v4128_g0_read_e2_w32s = pipeline_b1_v4128_g0_q;
wire [31:0] direct_out_b48000001_c2_s296_use_e2_exclude_c2_s296;
wire [31:0] pipeline_b1_v4367_g0_read_e2_w32s = pipeline_b1_v4367_g0_q;
wire [31:0] pipeline_b1_v4129_g0_read_e2_w32s = pipeline_b1_v4129_g0_q;
wire [31:0] direct_out_b48000001_c2_s297_use_e2_exclude_c2_s297;
wire [31:0] pipeline_b1_v4368_g0_read_e2_w32u = pipeline_b1_v4368_g0_q;
wire [31:0] pipeline_b1_v4212_g0_read_e2_w32s = pipeline_b1_v4212_g0_q;
wire [31:0] direct_out_b48000001_c2_s298_use_e2_exclude_c2_s298;
wire pipeline_b1_v4369_g0_read_e2_w1u = pipeline_b1_v4369_g0_q;
wire [1:0] direct_out_b48000001_c2_s299_use_e2_exclude_c2_s299;
wire [1:0] pipeline_b1_v4144_g0_read_e2_w2u = pipeline_b1_v4144_g0_q;
wire [1:0] direct_out_b48000001_c2_s300_use_e2_exclude_c2_s300 = (direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 ? direct_out_b48000001_c2_s299_use_e2_exclude_c2_s299 : pipeline_b1_v4144_g0_read_e2_w2u);
wire [31:0] pipeline_b1_v4145_g0_read_e2_w32s = pipeline_b1_v4145_g0_q;
wire [31:0] direct_out_b48000001_c2_s301_use_e2_exclude_c2_s301 = (direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 ? direct_out_b48000001_c2_s298_use_e2_exclude_c2_s298 : pipeline_b1_v4145_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4146_g0_read_e2_w32s = pipeline_b1_v4146_g0_q;
wire [31:0] direct_out_b48000001_c2_s302_use_e2_exclude_c2_s302 = (direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 ? direct_out_b48000001_c2_s297_use_e2_exclude_c2_s297 : pipeline_b1_v4146_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4147_g0_read_e2_w32s = pipeline_b1_v4147_g0_q;
wire [31:0] direct_out_b48000001_c2_s303_use_e2_exclude_c2_s303 = (direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 ? direct_out_b48000001_c2_s296_use_e2_exclude_c2_s296 : pipeline_b1_v4147_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4148_g0_read_e2_w32s = pipeline_b1_v4148_g0_q;
wire [31:0] direct_out_b48000001_c2_s304_use_e2_exclude_c2_s304 = (direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 ? direct_out_b48000001_c2_s295_use_e2_exclude_c2_s295 : pipeline_b1_v4148_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4149_g0_read_e2_w32s = pipeline_b1_v4149_g0_q;
wire [31:0] direct_out_b48000001_c2_s305_use_e2_exclude_c2_s305 = (direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 ? direct_out_b48000001_c2_s294_use_e2_exclude_c2_s294 : pipeline_b1_v4149_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4150_g0_read_e2_w32s = pipeline_b1_v4150_g0_q;
wire [31:0] direct_out_b48000001_c2_s306_use_e2_exclude_c2_s306 = (direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 ? direct_out_b48000001_c2_s293_use_e2_exclude_c2_s293 : pipeline_b1_v4150_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4151_g0_read_e2_w32s = pipeline_b1_v4151_g0_q;
wire [31:0] direct_out_b48000001_c2_s307_use_e2_exclude_c2_s307 = (direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 ? direct_out_b48000001_c2_s292_use_e2_exclude_c2_s292 : pipeline_b1_v4151_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4152_g0_read_e2_w32s = pipeline_b1_v4152_g0_q;
wire [31:0] direct_out_b48000001_c2_s308_use_e2_exclude_c2_s308 = (direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 ? direct_out_b48000001_c2_s291_use_e2_exclude_c2_s291 : pipeline_b1_v4152_g0_read_e2_w32s);
wire [31:0] pipeline_b1_v4153_g0_read_e2_w32s = pipeline_b1_v4153_g0_q;
wire [31:0] direct_out_b48000001_c2_s309_use_e2_exclude_c2_s309 = (direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 ? direct_out_b48000001_c2_s290_use_e2_exclude_c2_s290 : pipeline_b1_v4153_g0_read_e2_w32s);
wire [2:0] direct_out_b48000001_c3_s0_use_e3_exclude_c3_s0;
wire [1:0] direct_out_b48000001_c3_s14_use_e3_exclude_c3_s14 = (direct_out_b48000001_c3_s13_use_e3_exclude_c3_s13 ? 2'd2 : 2'd3);
wire [2:0] direct_out_b48000001_c3_s17_use_e3_exclude_c3_s17 = (direct_out_b48000001_c3_s16_use_e3_exclude_c3_s16 ? 3'd4 : direct_out_b48000001_c3_s0_use_e3_exclude_c3_s0);
wire direct_out_b48000001_c3_s20_use_e3_exclude_c3_s20 = (direct_out_b48000001_c3_s18_use_e3_exclude_c3_s18 | direct_out_b48000001_c3_s13_use_e3_exclude_c3_s13);
wire [2:0] direct_out_b48000001_c3_s21_use_e3_exclude_c3_s21 = (direct_out_b48000001_c3_s20_use_e3_exclude_c3_s20 ? {{1{1'b0}}, direct_out_b48000001_c3_s14_use_e3_exclude_c3_s14} : direct_out_b48000001_c3_s17_use_e3_exclude_c3_s17);
wire direct_out_b48000001_c3_s23_use_e3_exclude_c3_s23 = (!(|{{29{1'b0}}, direct_out_b48000001_c3_s6_use_e3_exclude_c3_s6}));
wire [2:0] direct_out_b48000001_c3_s24_use_e3_exclude_c3_s24;
wire direct_out_b48000001_c3_s25_use_e3_exclude_c3_s25 = ($unsigned({{29{1'b0}}, direct_out_b48000001_c3_s6_use_e3_exclude_c3_s6}) == $unsigned(32'd1));
wire direct_out_b48000001_c3_s27_use_e3_exclude_c3_s27;
wire direct_out_b48000001_c3_s28_use_e3_exclude_c3_s28;
wire direct_out_b48000001_c3_s29_use_e3_exclude_c3_s29;
wire [2:0] direct_out_b48000001_c3_s30_use_e3_exclude_c3_s30 = (direct_out_b48000001_c3_s29_use_e3_exclude_c3_s29 ? direct_out_b48000001_c3_s24_use_e3_exclude_c3_s24 : 3'd1);
wire [2:0] direct_out_b48000001_c3_s31_use_e3_exclude_c3_s31 = (direct_out_b48000001_c3_s27_use_e3_exclude_c3_s27 ? 3'd0 : 3'd5);
wire direct_out_b48000001_c3_s32_use_e3_exclude_c3_s32 = (direct_out_b48000001_c3_s28_use_e3_exclude_c3_s28 | direct_out_b48000001_c3_s29_use_e3_exclude_c3_s29);
wire [31:0] direct_out_b48000001_c3_s33_use_e3_exclude_c3_s33 = ({{31{1'b0}}, direct_out_b48000001_c3_s9_use_e3_exclude_c3_s9} | {{31{1'b0}}, direct_out_b48000001_c3_s10_use_e3_exclude_c3_s10});
wire [1:0] direct_out_b48000001_c3_s34_use_e3_exclude_c3_s34 = ({{1{1'b0}}, direct_out_b48000001_c3_s15_use_e3_exclude_c3_s15} << 1);
wire [2:0] direct_out_b48000001_c3_s35_use_e3_exclude_c3_s35 = ({{2{1'b0}}, direct_out_b48000001_c3_s15_use_e3_exclude_c3_s15} << 2);
wire [4:0] direct_out_b48000001_c3_s36_use_e3_exclude_c3_s36 = ({{4{1'b0}}, direct_out_b48000001_c3_s15_use_e3_exclude_c3_s15} << 4);
wire [4:0] direct_out_b48000001_c3_s37_use_e3_exclude_c3_s37 = ({{2{1'b0}}, direct_out_b48000001_c3_s35_use_e3_exclude_c3_s35} | direct_out_b48000001_c3_s36_use_e3_exclude_c3_s36);
wire [4:0] direct_out_b48000001_c3_s38_use_e3_exclude_c3_s38 = ({{3{1'b0}}, direct_out_b48000001_c3_s34_use_e3_exclude_c3_s34} | direct_out_b48000001_c3_s37_use_e3_exclude_c3_s37);
wire direct_out_b48000001_c3_s39_use_e3_exclude_c3_s39;
wire pipeline_b1_v4213_g0_read_e3_w1u = pipeline_b1_v4213_g0_q;
wire direct_out_b48000001_c3_s40_use_e3_exclude_c3_s40;
wire [2:0] direct_out_b48000001_c3_s41_use_e3_exclude_c3_s41 = (direct_out_b48000001_c3_s32_use_e3_exclude_c3_s32 ? direct_out_b48000001_c3_s30_use_e3_exclude_c3_s30 : direct_out_b48000001_c3_s31_use_e3_exclude_c3_s31);
wire direct_out_b48000001_c3_s43_use_e3_exclude_c3_s43;
wire pipeline_b1_v4210_g0_read_e3_w1u = pipeline_b1_v4210_g0_q;
wire direct_out_b48000001_c3_s44_use_e3_exclude_c3_s44 = (direct_out_b48000001_c3_s43_use_e3_exclude_c3_s43 ? direct_out_b48000001_c3_s39_use_e3_exclude_c3_s39 : pipeline_b1_v4210_g0_read_e3_w1u);
wire [7:0] direct_out_b48000001_c3_s45_use_e3_exclude_c3_s45 = (direct_out_b48000001_c3_s13_use_e3_exclude_c3_s13 ? 8'd134 : 8'd135);
wire [7:0] direct_out_b48000001_c3_s46_use_e3_exclude_c3_s46 = (direct_out_b48000001_c3_s16_use_e3_exclude_c3_s16 ? {{3{1'b0}}, direct_out_b48000001_c3_s38_use_e3_exclude_c3_s38} : 8'd143);
wire direct_out_b48000001_c3_s47_use_e3_exclude_c3_s47 = (direct_out_b48000001_c3_s43_use_e3_exclude_c3_s43 ? direct_out_b48000001_c3_s40_use_e3_exclude_c3_s40 : pipeline_b1_v4210_g0_read_e3_w1u);
wire direct_out_b48000001_c3_s49_use_e3_exclude_c3_s49;
wire direct_out_b48000001_c3_s50_use_e3_exclude_c3_s50 = (direct_out_b48000001_c3_s49_use_e3_exclude_c3_s49 ? direct_out_b48000001_c3_s15_use_e3_exclude_c3_s15 : pipeline_b1_v4210_g0_read_e3_w1u);
wire pipeline_b1_v4214_g0_read_e3_w1u = pipeline_b1_v4214_g0_q;
wire [7:0] direct_out_b48000001_c3_s54_use_e3_exclude_c3_s54 = (direct_out_b48000001_c3_s20_use_e3_exclude_c3_s20 ? direct_out_b48000001_c3_s45_use_e3_exclude_c3_s45 : direct_out_b48000001_c3_s46_use_e3_exclude_c3_s46);
wire [1:0] blk48000001_valid_next_use_e2 = (($unsigned(blk48000001_phase_q) == $unsigned(2'd1)) ? (((blk48000001_valid_q & (2'd3 ^ ({{1{1'b0}}, blk48000001_r0_c6_selected} << 1))) << 1) | {{1{1'b0}}, blk48000001_r0_admit}) : (blk48000001_valid_q & (2'd3 ^ ({{1{1'b0}}, blk48000001_r0_c6_selected} << 1))));
wire [1:0] blk48000001_phase_next_use_e2 = ((((blk48000001_r0_c6_selected & blk48000001_c6_token_last) | (!blk48000001_r0_live)) & (!(|blk48000001_valid_next_use_e2))) ? 2'd0 : (($unsigned(blk48000001_phase_q) == $unsigned(2'd2)) ? 2'd0 : (blk48000001_phase_q + 2'd1)));
wire blk48000001_r0_live_next = (blk48000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
wire stream_capture_b1_c1_p0_requested_r0;
wire stream_capture_b1_c1_p0_take_r0;
wire stream_capture_b1_c1_p0_admission_ready_r0 = (((!stream_capture_b1_c1_p0_requested_r0) | (stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0)) & blk48000001_entry_prepare_c0_ready_r0);
wire stream_capture_b1_c1_p0_write = ((blk48000001_r0_admit & (!stream_capture_b1_c1_p0_requested_r0)) | stream_capture_b1_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b1_c1_p5_requested_r0;
wire stream_capture_b1_c1_p5_take_r0;
wire stream_capture_b1_c1_p5_admission_ready_r0 = (((!stream_capture_b1_c1_p5_requested_r0) | (stream_capture_b1_c1_p5_full_r0 | stream_capture_b1_c1_p5_take_r0)) & blk48000001_entry_prepare_c0_ready_r0);
wire stream_capture_b1_c1_p5_write = ((blk48000001_r0_admit & (!stream_capture_b1_c1_p5_requested_r0)) | stream_capture_b1_c1_p5_take_r0);
wire endpoint5_ready = endpoint5_ready_q;
wire endpoint5_handshake = (stream_pin_endpoint5_peer & endpoint5_ready);
wire stream_capture_b1_c1_p1_offer_credit = (blk48000001_r0_c1_selected & stream_pin_endpoint1_offer_credit);
wire stream_capture_b1_c1_p1_credit_return_r0 = (blk48000001_r0_c1_selected & direct_out_b48000001_c1_s22_use_e1_exclude_c1_s22);
wire stream_payload_b1_c1_p1_r0_f9 = pipeline_b1_v4183_g0_read_e1_w2u;
wire stream_offer_b1_c1_p1 = (blk48000001_r0_c1_selected & direct_out_b48000001_c1_s38_use_e1_exclude_c1_s38);
wire endpoint1_release = (stream_capture_b1_c1_p1_credit_return_r0 & (!direct_out_b48000001_c1_s38_use_e1_exclude_c1_s38));
wire stream_payload_b1_c2_p2_r0_f9 = direct_out_b48000001_c2_s166_use_e2_exclude_c2_s166;
wire stream_offer_b1_c2_p2 = (blk48000001_r0_c2_selected & direct_out_b48000001_c2_s157_use_e2_exclude_c2_s157);
wire endpoint2_reserved_next = ((stream_reserved_b1_p2 + blk48000001_r0_admit) - blk48000001_r0_c2_selected);
wire endpoint2_reserved = stream_reserved_b1_p2;
wire endpoint2_release = (blk48000001_r0_c2_selected & (!direct_out_b48000001_c2_s157_use_e2_exclude_c2_s157));
wire stream_payload_b1_c2_p3_r0_f9 = direct_out_b48000001_c2_s184_use_e2_exclude_c2_s184;
wire stream_offer_b1_c2_p3 = (blk48000001_r0_c2_selected & direct_out_b48000001_c2_s175_use_e2_exclude_c2_s175);
wire endpoint3_reserved_next = ((stream_reserved_b1_p3 + blk48000001_r0_admit) - blk48000001_r0_c2_selected);
wire endpoint3_reserved = stream_reserved_b1_p3;
wire endpoint3_release = (blk48000001_r0_c2_selected & (!direct_out_b48000001_c2_s175_use_e2_exclude_c2_s175));
wire stream_payload_b1_c2_p4_r0_f9 = direct_out_b48000001_c2_s204_use_e2_exclude_c2_s204;
wire stream_offer_b1_c2_p4 = (blk48000001_r0_c2_selected & direct_out_b48000001_c2_s195_use_e2_exclude_c2_s195);
wire endpoint4_reserved_next = ((stream_reserved_b1_p4 + blk48000001_r0_admit) - blk48000001_r0_c2_selected);
wire endpoint4_reserved = stream_reserved_b1_p4;
wire endpoint4_release = (blk48000001_r0_c2_selected & (!direct_out_b48000001_c2_s195_use_e2_exclude_c2_s195));
wire stream_offer_b1_c2_p6 = (blk48000001_r0_c2_selected & blk48000001_stream_request_i275_r0);
wire endpoint6_reserved_next = ((stream_reserved_b1_p6 + blk48000001_r0_admit) - blk48000001_r0_c2_selected);
wire endpoint6_reserved = stream_reserved_b1_p6;
wire endpoint6_release = (blk48000001_r0_c2_selected & (!blk48000001_stream_request_i275_r0));
wire stream_offer_b1_c3_p7 = (blk48000001_r0_c3_selected & direct_out_b48000001_c3_s26_use_e3_exclude_c3_s26);
wire endpoint7_reserved_next = ((stream_reserved_b1_p7 + blk48000001_r0_admit) - blk48000001_r0_c3_selected);
wire endpoint7_reserved = stream_reserved_b1_p7;
wire endpoint7_release = (blk48000001_r0_c3_selected & (!direct_out_b48000001_c3_s26_use_e3_exclude_c3_s26));
wire capture_b1_c0_s0_enable_source_r0_next = capture_b1_c0_s0_enable_source_r0_next_q;
wire capture_b1_c0_s0_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s0_enable_source_r0_next : capture_b1_c0_s0_enable_source_r0_pending_q);
wire capture_b1_c0_s0_row_read_e1_age1_pending_r0 = capture_b1_c0_s0_enable_source_r0_pending_q;
wire capture_b1_c0_s0_row_read_e2_age1_r0 = capture_b1_c0_s0_enable_source_r0_age0_q;
wire capture_b1_c0_s0_enable_source_allocated = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s0_enable_source_r0_next : 1'd0);
wire capture_b1_c0_s1_enable_source_r0_next = capture_b1_c0_s1_enable_source_r0_next_q;
wire capture_b1_c0_s1_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s1_enable_source_r0_next : capture_b1_c0_s1_enable_source_r0_pending_q);
wire capture_b1_c0_s1_enable_source_allocated = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s1_enable_source_r0_next : 1'd0);
wire capture_b1_c0_s2_enable_source_r0_next = capture_b1_c0_s2_enable_source_r0_next_q;
wire capture_b1_c0_s2_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s2_enable_source_r0_next : capture_b1_c0_s2_enable_source_r0_pending_q);
wire capture_b1_c0_s2_row_read_e1_age1_pending_r0 = capture_b1_c0_s2_enable_source_r0_pending_q;
wire capture_b1_c0_s2_enable_source_allocated = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s2_enable_source_r0_next : 1'd0);
wire capture_b1_c0_s3_enable_source_r0_next = capture_b1_c0_s3_enable_source_r0_next_q;
wire capture_b1_c0_s3_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s3_enable_source_r0_next : capture_b1_c0_s3_enable_source_r0_pending_q);
wire capture_b1_c0_s3_enable_source_allocated = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s3_enable_source_r0_next : 1'd0);
wire capture_b1_c0_s4_enable_source_r0_next = capture_b1_c0_s4_enable_source_r0_next_q;
wire capture_b1_c0_s4_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s4_enable_source_r0_next : capture_b1_c0_s4_enable_source_r0_pending_q);
wire capture_b1_c0_s4_row_read_e1_age1_pending_r0 = capture_b1_c0_s4_enable_source_r0_pending_q;
wire capture_b1_c0_s4_enable_source_allocated = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s4_enable_source_r0_next : 1'd0);
wire capture_b1_c0_s5_enable_source_r0_next = capture_b1_c0_s5_enable_source_r0_next_q;
wire capture_b1_c0_s5_row_read_e2_age1_r0 = capture_b1_c0_s5_enable_source_r0_age0_q;
wire capture_b1_c0_s5_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s5_enable_source_r0_next : capture_b1_c0_s5_enable_source_r0_pending_q);
wire capture_b1_c0_s5_row_read_e1_age1_pending_r0 = capture_b1_c0_s5_enable_source_r0_pending_q;
wire capture_b1_c0_s5_enable_source_allocated = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s5_enable_source_r0_next : 1'd0);
wire capture_b1_c0_s6_enable_source_r0_next = capture_b1_c0_s6_enable_source_r0_next_q;
wire capture_b1_c0_s6_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s6_enable_source_r0_next : capture_b1_c0_s6_enable_source_r0_pending_q);
wire capture_b1_c0_s6_enable_source_allocated = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s6_enable_source_r0_next : 1'd0);
wire capture_b1_c0_s7_enable_source_r0_next = capture_b1_c0_s7_enable_source_r0_next_q;
wire capture_b1_c0_s7_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s7_enable_source_r0_next : capture_b1_c0_s7_enable_source_r0_pending_q);
wire capture_b1_c0_s7_enable_source_allocated = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s7_enable_source_r0_next : 1'd0);
wire capture_b1_c0_s8_enable_source_r0_next = capture_b1_c0_s8_enable_source_r0_next_q;
wire capture_b1_c0_s8_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s8_enable_source_r0_next : capture_b1_c0_s8_enable_source_r0_pending_q);
wire capture_b1_c0_s8_enable_source_allocated = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s8_enable_source_r0_next : 1'd0);
wire capture_b1_c0_s9_enable_source_r0_next = capture_b1_c0_s9_enable_source_r0_next_q;
wire capture_b1_c0_s9_row_read_e2_age1_r0 = capture_b1_c0_s9_enable_source_r0_age0_q;
wire capture_b1_c0_s9_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s9_enable_source_r0_next : capture_b1_c0_s9_enable_source_r0_pending_q);
wire capture_b1_c0_s9_row_read_e1_age1_pending_r0 = capture_b1_c0_s9_enable_source_r0_pending_q;
wire capture_b1_c0_s9_enable_source_allocated = (blk48000001_entry_prepare_c0 ? capture_b1_c0_s9_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s39_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s42_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s44_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s47_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s48_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s49_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s50_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s51_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s63_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s65_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s66_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s67_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s68_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s74_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s75_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s76_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s81_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s82_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s102_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s106_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s107_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s108_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s120_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s121_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s131_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s145_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s146_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s147_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s148_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s158_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s159_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s160_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s161_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s171_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s180_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s182_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s186_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s187_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s189_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s190_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s191_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s194_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s196_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s197_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s199_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s202_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s203_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s204_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s205_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s206_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s210_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s213_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s214_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s215_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s216_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s217_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s218_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s219_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s220_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s221_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s222_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s223_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s224_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s225_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s226_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s227_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s228_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s229_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s230_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s231_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s232_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s233_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s234_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s235_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s236_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s237_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s238_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s239_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s242_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s243_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c1_s244_enable_source_issue = blk48000001_commit[1];
wire capture_b1_c2_s69_enable_source_issue = blk48000001_commit[2];
wire capture_b1_c2_s73_enable_source_issue = blk48000001_commit[2];
wire capture_b1_c2_s78_enable_source_issue = blk48000001_commit[2];
wire capture_b1_c2_s81_enable_source_issue = blk48000001_commit[2];
wire capture_b1_c2_s82_enable_source_issue = blk48000001_commit[2];
wire capture_b1_c2_s87_enable_source_issue = blk48000001_commit[2];
wire capture_b1_c2_s116_enable_source_issue = blk48000001_commit[2];
wire capture_b1_c2_s266_enable_source_issue = blk48000001_commit[2];
wire capture_b1_c2_s267_enable_source_issue = blk48000001_commit[2];
wire capture_b1_c2_s271_enable_source_issue = blk48000001_commit[2];
wire capture_b1_c2_s278_enable_source_issue = blk48000001_commit[2];
wire [31:0] blk48000001_write_1_1_4423_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress0[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4370_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress1[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4371_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress2[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4372_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress3[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4373_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress4[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4374_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress5[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4375_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress6[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4376_data = (stream_capture_b1_c1_p5_take_r0 ? stream_pin_endpoint5_ingress7[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4554_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4361_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4362_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4363_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4364_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4365_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4366_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4367_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk48000001_write_1_1_4368_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress8[31:0] : 32'd0);
wire blk48000001_write_1_1_4369_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress9 : 1'd0);
wire [7:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_a_drive = (blk48000001_c2_execute ? 8'd2 : 8'd0);
wire [2:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p1_arm0 = {((({{2{1'b0}}, direct_out_b48000001_c2_s142_use_e2_exclude_c2_s142} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, direct_out_b48000001_c2_s142_use_e2_exclude_c2_s142} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, direct_out_b48000001_c2_s142_use_e2_exclude_c2_s142} >> 32'd0) & 1'b1) != 1'b0)};
wire [2:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_b_drive = (blk48000001_c2_execute ? fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p1_arm0 : 3'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).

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
    .ce(blk48000001_c2_execute),
    .sel(2'd0),
    .a(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_a_drive),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_y)
);

// Producer-qualified local completion-value registers
reg lreg_b48000001_c0_s0_0 [0:1];
wire lreg_b48000001_c0_s0_0_read_capture_b1_c0_s0_row_read_e0_age0_pending = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s0_enable_source_allocated == capture_b1_c0_s0_row_read_e0_age0_pending_r0)) ? direct_out_b48000001_c0_s0_use_e0_exclude_c0_s0 : lreg_b48000001_c0_s0_0[capture_b1_c0_s0_row_read_e0_age0_pending_r0];
wire lreg_b48000001_c0_s0_0_read_capture_b1_c0_s0_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s0_enable_source_allocated == capture_b1_c0_s0_row_read_e0_age0_pending_r0)) ? direct_out_b48000001_c0_s0_use_e0_exclude_c0_s0 : lreg_b48000001_c0_s0_0[capture_b1_c0_s0_row_read_e0_age0_pending_r0];
reg lreg_b48000001_c0_s1_1 [0:1];
wire lreg_b48000001_c0_s1_1_read_capture_b1_c0_s1_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s1_enable_source_allocated == capture_b1_c0_s1_row_read_e0_age0_pending_r0)) ? direct_out_b48000001_c0_s1_use_e0_exclude_c0_s1 : lreg_b48000001_c0_s1_1[capture_b1_c0_s1_row_read_e0_age0_pending_r0];
reg lreg_b48000001_c0_s2_2 [0:1];
wire lreg_b48000001_c0_s2_2_read_capture_b1_c0_s2_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s2_enable_source_allocated == capture_b1_c0_s2_row_read_e0_age0_pending_r0)) ? lreg_b48000001_c0_s1_1_read_capture_b1_c0_s1_row_read_e0_age0_pending_r0 : lreg_b48000001_c0_s2_2[capture_b1_c0_s2_row_read_e0_age0_pending_r0];
reg lreg_b48000001_c0_s3_3 [0:1];
wire lreg_b48000001_c0_s3_3_read_capture_b1_c0_s3_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s3_enable_source_allocated == capture_b1_c0_s3_row_read_e0_age0_pending_r0)) ? direct_out_b48000001_c0_s3_use_e0_exclude_c0_s3 : lreg_b48000001_c0_s3_3[capture_b1_c0_s3_row_read_e0_age0_pending_r0];
reg lreg_b48000001_c0_s4_4 [0:1];
wire lreg_b48000001_c0_s4_4_read_capture_b1_c0_s4_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s4_enable_source_allocated == capture_b1_c0_s4_row_read_e0_age0_pending_r0)) ? direct_out_b48000001_c0_s4_use_e0_exclude_c0_s4 : lreg_b48000001_c0_s4_4[capture_b1_c0_s4_row_read_e0_age0_pending_r0];
reg lreg_b48000001_c0_s5_5 [0:1];
wire lreg_b48000001_c0_s5_5_read_capture_b1_c0_s5_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s5_enable_source_allocated == capture_b1_c0_s5_row_read_e0_age0_pending_r0)) ? direct_out_b48000001_c0_s5_use_e0_exclude_c0_s5 : lreg_b48000001_c0_s5_5[capture_b1_c0_s5_row_read_e0_age0_pending_r0];
reg lreg_b48000001_c0_s6_6 [0:1];
wire lreg_b48000001_c0_s6_6_read_capture_b1_c0_s6_row_read_e0_age0_pending = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s6_enable_source_allocated == capture_b1_c0_s6_row_read_e0_age0_pending_r0)) ? direct_out_b48000001_c0_s6_use_e0_exclude_c0_s6 : lreg_b48000001_c0_s6_6[capture_b1_c0_s6_row_read_e0_age0_pending_r0];
wire lreg_b48000001_c0_s6_6_read_capture_b1_c0_s6_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s6_enable_source_allocated == capture_b1_c0_s6_row_read_e0_age0_pending_r0)) ? direct_out_b48000001_c0_s6_use_e0_exclude_c0_s6 : lreg_b48000001_c0_s6_6[capture_b1_c0_s6_row_read_e0_age0_pending_r0];
reg lreg_b48000001_c0_s7_7 [0:1];
wire lreg_b48000001_c0_s7_7_read_capture_b1_c0_s7_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s7_enable_source_allocated == capture_b1_c0_s7_row_read_e0_age0_pending_r0)) ? direct_out_b48000001_c0_s7_use_e0_exclude_c0_s7 : lreg_b48000001_c0_s7_7[capture_b1_c0_s7_row_read_e0_age0_pending_r0];
reg lreg_b48000001_c0_s8_8 [0:1];
wire lreg_b48000001_c0_s8_8_read_capture_b1_c0_s8_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s8_enable_source_allocated == capture_b1_c0_s8_row_read_e0_age0_pending_r0)) ? lreg_b48000001_c0_s7_7_read_capture_b1_c0_s7_row_read_e0_age0_pending_r0 : lreg_b48000001_c0_s8_8[capture_b1_c0_s8_row_read_e0_age0_pending_r0];
reg lreg_b48000001_c0_s9_9 [0:1];
wire lreg_b48000001_c0_s9_9_read_capture_b1_c0_s9_row_read_e0_age0_pending_r0 = (blk48000001_entry_prepare_c0 && (capture_b1_c0_s9_enable_source_allocated == capture_b1_c0_s9_row_read_e0_age0_pending_r0)) ? direct_out_b48000001_c0_s9_use_e0_exclude_c0_s9 : lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e0_age0_pending_r0];
reg [1:0] lreg_b48000001_c1_s39_39;
reg lreg_b48000001_c1_s42_42;
reg lreg_b48000001_c1_s44_44;
reg lreg_b48000001_c1_s47_47;
reg lreg_b48000001_c1_s48_48;
reg [31:0] lreg_b48000001_c1_s49_49;
reg lreg_b48000001_c1_s50_50;
reg [2:0] lreg_b48000001_c1_s51_51;
reg [1:0] lreg_b48000001_c1_s63_63;
reg lreg_b48000001_c1_s65_65;
reg lreg_b48000001_c1_s66_66;
reg lreg_b48000001_c1_s67_67;
reg [31:0] lreg_b48000001_c1_s68_68;
reg [7:0] lreg_b48000001_c1_s74_74;
reg [7:0] lreg_b48000001_c1_s75_75;
reg [31:0] lreg_b48000001_c1_s76_76;
reg [31:0] lreg_b48000001_c1_s81_81;
reg [31:0] lreg_b48000001_c1_s82_82;
reg [31:0] lreg_b48000001_c1_s102_102;
reg [7:0] lreg_b48000001_c1_s106_106;
reg [7:0] lreg_b48000001_c1_s107_107;
reg [31:0] lreg_b48000001_c1_s108_108;
reg [3:0] lreg_b48000001_c1_s120_120;
reg [7:0] lreg_b48000001_c1_s121_121;
reg [31:0] lreg_b48000001_c1_s131_131;
reg [7:0] lreg_b48000001_c1_s145_145;
reg [7:0] lreg_b48000001_c1_s146_146;
reg [7:0] lreg_b48000001_c1_s147_147;
reg [7:0] lreg_b48000001_c1_s148_148;
reg [31:0] lreg_b48000001_c1_s158_158;
reg [7:0] lreg_b48000001_c1_s159_159;
reg [7:0] lreg_b48000001_c1_s160_160;
reg [31:0] lreg_b48000001_c1_s161_161;
reg [15:0] lreg_b48000001_c1_s171_171;
reg [7:0] lreg_b48000001_c1_s180_180;
reg [7:0] lreg_b48000001_c1_s182_182;
reg [7:0] lreg_b48000001_c1_s186_186;
reg [7:0] lreg_b48000001_c1_s187_187;
reg [7:0] lreg_b48000001_c1_s189_189;
reg [31:0] lreg_b48000001_c1_s190_190;
reg [7:0] lreg_b48000001_c1_s191_191;
reg lreg_b48000001_c1_s194_194;
reg lreg_b48000001_c1_s196_196;
reg lreg_b48000001_c1_s197_197;
reg lreg_b48000001_c1_s199_199;
reg lreg_b48000001_c1_s202_202;
reg lreg_b48000001_c1_s203_203;
reg lreg_b48000001_c1_s204_204;
reg [31:0] lreg_b48000001_c1_s205_205;
reg lreg_b48000001_c1_s206_206;
reg [31:0] lreg_b48000001_c1_s210_210;
reg [31:0] lreg_b48000001_c1_s213_213;
reg [31:0] lreg_b48000001_c1_s214_214;
reg [31:0] lreg_b48000001_c1_s215_215;
reg [31:0] lreg_b48000001_c1_s216_216;
reg [31:0] lreg_b48000001_c1_s217_217;
reg [31:0] lreg_b48000001_c1_s218_218;
reg [31:0] lreg_b48000001_c1_s219_219;
reg [31:0] lreg_b48000001_c1_s220_220;
reg [31:0] lreg_b48000001_c1_s221_221;
reg [31:0] lreg_b48000001_c1_s222_222;
reg [31:0] lreg_b48000001_c1_s223_223;
reg [31:0] lreg_b48000001_c1_s224_224;
reg [31:0] lreg_b48000001_c1_s225_225;
reg [31:0] lreg_b48000001_c1_s226_226;
reg [31:0] lreg_b48000001_c1_s227_227;
reg [31:0] lreg_b48000001_c1_s228_228;
reg [31:0] lreg_b48000001_c1_s229_229;
reg [31:0] lreg_b48000001_c1_s230_230;
reg [31:0] lreg_b48000001_c1_s231_231;
reg [31:0] lreg_b48000001_c1_s232_232;
reg [31:0] lreg_b48000001_c1_s233_233;
reg [31:0] lreg_b48000001_c1_s234_234;
reg [31:0] lreg_b48000001_c1_s235_235;
reg [31:0] lreg_b48000001_c1_s236_236;
reg [31:0] lreg_b48000001_c1_s237_237;
reg [31:0] lreg_b48000001_c1_s238_238;
reg [31:0] lreg_b48000001_c1_s239_239;
reg [1:0] lreg_b48000001_c1_s242_242;
reg [1:0] lreg_b48000001_c1_s243_243;
reg [1:0] lreg_b48000001_c1_s244_244;
reg lreg_b48000001_c2_s69_69;
reg lreg_b48000001_c2_s73_73;
reg lreg_b48000001_c2_s78_78;
reg lreg_b48000001_c2_s81_81;
reg lreg_b48000001_c2_s82_82;
reg lreg_b48000001_c2_s87_87;
reg lreg_b48000001_c2_s116_116;
reg lreg_b48000001_c2_s266_266;
reg lreg_b48000001_c2_s267_267;
reg lreg_b48000001_c2_s271_271;
reg [2:0] lreg_b48000001_c2_s278_278;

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
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = 1'd0;
assign stream_pin_endpoint1_quota = 1'd0;
assign stream_pin_endpoint1_enqueue = stream_offer_b1_c1_p1;
assign stream_pin_endpoint1_release = endpoint1_release;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_reserved_next = 1'd0;
assign stream_pin_endpoint1_quota_next = 1'd0;
assign stream_pin_endpoint1_field0 = pipeline_b1_v4192_g0_read_e1_w32s;
assign stream_pin_endpoint1_field1 = pipeline_b1_v4191_g0_read_e1_w32s;
assign stream_pin_endpoint1_field2 = pipeline_b1_v4190_g0_read_e1_w32s;
assign stream_pin_endpoint1_field3 = pipeline_b1_v4189_g0_read_e1_w32s;
assign stream_pin_endpoint1_field4 = pipeline_b1_v4188_g0_read_e1_w32s;
assign stream_pin_endpoint1_field5 = pipeline_b1_v4187_g0_read_e1_w32s;
assign stream_pin_endpoint1_field6 = pipeline_b1_v4186_g0_read_e1_w32s;
assign stream_pin_endpoint1_field7 = pipeline_b1_v4185_g0_read_e1_w32s;
assign stream_pin_endpoint1_field8 = pipeline_b1_v4184_g0_read_e1_w32s;
assign stream_pin_endpoint1_field9 = stream_payload_b1_c1_p1_r0_f9;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = endpoint2_reserved;
assign stream_pin_endpoint2_quota = blk48000001_r0_candidate;
assign stream_pin_endpoint2_enqueue = stream_offer_b1_c2_p2;
assign stream_pin_endpoint2_release = endpoint2_release;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_reserved_next = endpoint2_reserved_next;
assign stream_pin_endpoint2_quota_next = blk48000001_r0_candidate_next;
assign stream_pin_endpoint2_field0 = direct_out_b48000001_c2_s165_use_e2_exclude_c2_s165;
assign stream_pin_endpoint2_field1 = direct_out_b48000001_c2_s164_use_e2_exclude_c2_s164;
assign stream_pin_endpoint2_field2 = direct_out_b48000001_c2_s163_use_e2_exclude_c2_s163;
assign stream_pin_endpoint2_field3 = direct_out_b48000001_c2_s162_use_e2_exclude_c2_s162;
assign stream_pin_endpoint2_field4 = direct_out_b48000001_c2_s161_use_e2_exclude_c2_s161;
assign stream_pin_endpoint2_field5 = direct_out_b48000001_c2_s160_use_e2_exclude_c2_s160;
assign stream_pin_endpoint2_field6 = direct_out_b48000001_c2_s159_use_e2_exclude_c2_s159;
assign stream_pin_endpoint2_field7 = direct_out_b48000001_c2_s158_use_e2_exclude_c2_s158;
assign stream_pin_endpoint2_field8 = direct_out_b48000001_c2_s167_use_e2_exclude_c2_s167;
assign stream_pin_endpoint2_field9 = stream_payload_b1_c2_p2_r0_f9;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = endpoint3_reserved;
assign stream_pin_endpoint3_quota = blk48000001_r0_candidate;
assign stream_pin_endpoint3_enqueue = stream_offer_b1_c2_p3;
assign stream_pin_endpoint3_release = endpoint3_release;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_reserved_next = endpoint3_reserved_next;
assign stream_pin_endpoint3_quota_next = blk48000001_r0_candidate_next;
assign stream_pin_endpoint3_field0 = direct_out_b48000001_c2_s183_use_e2_exclude_c2_s183;
assign stream_pin_endpoint3_field1 = direct_out_b48000001_c2_s182_use_e2_exclude_c2_s182;
assign stream_pin_endpoint3_field2 = direct_out_b48000001_c2_s181_use_e2_exclude_c2_s181;
assign stream_pin_endpoint3_field3 = direct_out_b48000001_c2_s180_use_e2_exclude_c2_s180;
assign stream_pin_endpoint3_field4 = direct_out_b48000001_c2_s179_use_e2_exclude_c2_s179;
assign stream_pin_endpoint3_field5 = direct_out_b48000001_c2_s178_use_e2_exclude_c2_s178;
assign stream_pin_endpoint3_field6 = direct_out_b48000001_c2_s177_use_e2_exclude_c2_s177;
assign stream_pin_endpoint3_field7 = direct_out_b48000001_c2_s176_use_e2_exclude_c2_s176;
assign stream_pin_endpoint3_field8 = direct_out_b48000001_c2_s185_use_e2_exclude_c2_s185;
assign stream_pin_endpoint3_field9 = stream_payload_b1_c2_p3_r0_f9;
assign stream_pin_endpoint4_consume = 1'd0;
assign stream_pin_endpoint4_ready = 1'd0;
assign stream_pin_endpoint4_reserved = endpoint4_reserved;
assign stream_pin_endpoint4_quota = blk48000001_r0_candidate;
assign stream_pin_endpoint4_enqueue = stream_offer_b1_c2_p4;
assign stream_pin_endpoint4_release = endpoint4_release;
assign stream_pin_endpoint4_publication = 1'd1;
assign stream_pin_endpoint4_reserved_next = endpoint4_reserved_next;
assign stream_pin_endpoint4_quota_next = blk48000001_r0_candidate_next;
assign stream_pin_endpoint4_field0 = direct_out_b48000001_c2_s203_use_e2_exclude_c2_s203;
assign stream_pin_endpoint4_field1 = direct_out_b48000001_c2_s202_use_e2_exclude_c2_s202;
assign stream_pin_endpoint4_field2 = direct_out_b48000001_c2_s201_use_e2_exclude_c2_s201;
assign stream_pin_endpoint4_field3 = direct_out_b48000001_c2_s200_use_e2_exclude_c2_s200;
assign stream_pin_endpoint4_field4 = direct_out_b48000001_c2_s199_use_e2_exclude_c2_s199;
assign stream_pin_endpoint4_field5 = direct_out_b48000001_c2_s198_use_e2_exclude_c2_s198;
assign stream_pin_endpoint4_field6 = direct_out_b48000001_c2_s197_use_e2_exclude_c2_s197;
assign stream_pin_endpoint4_field7 = direct_out_b48000001_c2_s196_use_e2_exclude_c2_s196;
assign stream_pin_endpoint4_field8 = direct_out_b48000001_c2_s205_use_e2_exclude_c2_s205;
assign stream_pin_endpoint4_field9 = stream_payload_b1_c2_p4_r0_f9;
assign stream_pin_endpoint6_consume = 1'd0;
assign stream_pin_endpoint6_ready = 1'd0;
assign stream_pin_endpoint6_reserved = endpoint6_reserved;
assign stream_pin_endpoint6_quota = blk48000001_r0_candidate;
assign stream_pin_endpoint6_enqueue = stream_offer_b1_c2_p6;
assign stream_pin_endpoint6_release = endpoint6_release;
assign stream_pin_endpoint6_publication = 1'd1;
assign stream_pin_endpoint6_reserved_next = endpoint6_reserved_next;
assign stream_pin_endpoint6_quota_next = blk48000001_r0_candidate_next;
assign stream_pin_endpoint6_field0 = pipeline_b1_v4423_g0_read_e2_w32s;
assign stream_pin_endpoint6_field1 = pipeline_b1_v4370_g0_read_e2_w32s;
assign stream_pin_endpoint6_field2 = pipeline_b1_v4371_g0_read_e2_w32s;
assign stream_pin_endpoint6_field3 = pipeline_b1_v4372_g0_read_e2_w32s;
assign stream_pin_endpoint6_field4 = pipeline_b1_v4373_g0_read_e2_w32s;
assign stream_pin_endpoint6_field5 = pipeline_b1_v4374_g0_read_e2_w32s;
assign stream_pin_endpoint6_field6 = pipeline_b1_v4375_g0_read_e2_w32s;
assign stream_pin_endpoint6_field7 = pipeline_b1_v4376_g0_read_e2_w32s;
assign stream_pin_endpoint7_consume = 1'd0;
assign stream_pin_endpoint7_ready = 1'd0;
assign stream_pin_endpoint7_reserved = endpoint7_reserved;
assign stream_pin_endpoint7_quota = blk48000001_r0_candidate;
assign stream_pin_endpoint7_enqueue = stream_offer_b1_c3_p7;
assign stream_pin_endpoint7_release = endpoint7_release;
assign stream_pin_endpoint7_publication = 1'd1;
assign stream_pin_endpoint7_reserved_next = endpoint7_reserved_next;
assign stream_pin_endpoint7_quota_next = blk48000001_r0_candidate_next;
assign stream_pin_endpoint7_field0 = direct_out_b48000001_c3_s54_use_e3_exclude_c3_s54;
assign direct_out_b48000001_c1_s22_use_e1_exclude_c1_s22 = (direct_out_b48000001_c1_s12_use_e1_exclude_c1_s12 ? stream_capture_b1_c1_p1_offer_credit : 1'd0);
assign direct_out_b48000001_c2_s132_use_e2_exclude_c2_s132 = (direct_out_b48000001_c2_s131_use_e2_exclude_c2_s131 & lreg_b48000001_c0_s5_5[capture_b1_c0_s5_row_read_e2_age1_r0]);
assign direct_out_b48000001_c2_s139_use_e2_exclude_c2_s139 = (direct_out_b48000001_c2_s138_use_e2_exclude_c2_s138 & lreg_b48000001_c0_s5_5[capture_b1_c0_s5_row_read_e2_age1_r0]);
assign direct_out_b48000001_c2_s144_use_e2_exclude_c2_s144 = (direct_out_b48000001_c2_s143_use_e2_exclude_c2_s143 & lreg_b48000001_c0_s5_5[capture_b1_c0_s5_row_read_e2_age1_r0]);
assign direct_out_b48000001_c2_s134_use_e2_exclude_c2_s134 = (direct_out_b48000001_c2_s133_use_e2_exclude_c2_s133 & lreg_b48000001_c0_s5_5[capture_b1_c0_s5_row_read_e2_age1_r0]);
assign direct_out_b48000001_c2_s148_use_e2_exclude_c2_s148 = (direct_out_b48000001_c2_s145_use_e2_exclude_c2_s145 ? fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_y : 8'd24);
assign direct_out_b48000001_c2_s154_use_e2_exclude_c2_s154 = (lreg_b48000001_c1_s42_42 & direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153);
assign direct_out_b48000001_c2_s172_use_e2_exclude_c2_s172 = (lreg_b48000001_c1_s44_44 & direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171);
assign direct_out_b48000001_c2_s192_use_e2_exclude_c2_s192 = (direct_out_b48000001_c2_s191_use_e2_exclude_c2_s191 & lreg_b48000001_c0_s5_5[capture_b1_c0_s5_row_read_e2_age1_r0]);
assign direct_out_b48000001_c2_s195_use_e2_exclude_c2_s195 = (lreg_b48000001_c1_s50_50 | direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194);
assign blk48000001_stream_request_i275_r0 = lreg_b48000001_c1_s49_49;
assign direct_out_b48000001_c3_s4_use_e3_exclude_c3_s4 = (lreg_b48000001_c2_s271_271 ? 3'd4 : 3'd0);
assign direct_out_b48000001_c3_s2_use_e3_exclude_c3_s2 = (lreg_b48000001_c2_s266_266 ? 2'd3 : 2'd0);
assign direct_out_b48000001_c3_s1_use_e3_exclude_c3_s1 = (lreg_b48000001_c2_s267_267 ? 3'd5 : 3'd0);
assign direct_out_b48000001_c3_s6_use_e3_exclude_c3_s6 = (lreg_b48000001_c2_s278_278 | direct_out_b48000001_c3_s5_use_e3_exclude_c3_s5);
assign direct_out_b48000001_c3_s18_use_e3_exclude_c3_s18 = (direct_out_b48000001_c3_s12_use_e3_exclude_c3_s12 & lreg_b48000001_c2_s69_69);
assign direct_out_b48000001_c3_s13_use_e3_exclude_c3_s13 = (direct_out_b48000001_c3_s8_use_e3_exclude_c3_s8 & lreg_b48000001_c2_s69_69);
assign direct_out_b48000001_c3_s19_use_e3_exclude_c3_s19 = (lreg_b48000001_c2_s78_78 | direct_out_b48000001_c3_s13_use_e3_exclude_c3_s13);
assign direct_out_b48000001_c3_s11_use_e3_exclude_c3_s11 = (direct_out_b48000001_c3_s10_use_e3_exclude_c3_s10 & lreg_b48000001_c2_s69_69);
assign direct_out_b48000001_c3_s15_use_e3_exclude_c3_s15 = (direct_out_b48000001_c3_s9_use_e3_exclude_c3_s9 & lreg_b48000001_c2_s69_69);
assign blk48000001_r0_preparation = (blk48000001_r0_live & blk48000001_r0_pending_q);
assign blk48000001_r0_candidate = ((blk48000001_r0_live & blk48000001_r0_pending_q) & ($unsigned(blk48000001_phase_q) == $unsigned(2'd1)));
assign blk48000001_r0_admit = (((((((((blk48000001_r0_live & blk48000001_r0_pending_q) & ($unsigned(blk48000001_phase_q) == $unsigned(2'd1))) & stream_pin_endpoint2_available) & stream_pin_endpoint3_available) & stream_pin_endpoint4_available) & stream_pin_endpoint6_available) & stream_pin_endpoint7_available) & stream_capture_b1_c1_p0_admission_ready_r0) & stream_capture_b1_c1_p5_admission_ready_r0);
wire blk48000001_r0_preparation_next = (blk48000001_r0_live_next & blk48000001_r0_pending_q);
wire [1:0] blk48000001_valid_next_use_e0 = (($unsigned(blk48000001_phase_q) == $unsigned(2'd1)) ? (((blk48000001_valid_q & (2'd3 ^ ({{1{1'b0}}, blk48000001_r0_c6_selected} << 1))) << 1) | {{1{1'b0}}, blk48000001_r0_admit}) : (blk48000001_valid_q & (2'd3 ^ ({{1{1'b0}}, blk48000001_r0_c6_selected} << 1))));
wire [1:0] blk48000001_phase_next_use_e0 = ((((blk48000001_r0_c6_selected & blk48000001_c6_token_last) | (!blk48000001_r0_live)) & (!(|blk48000001_valid_next_use_e0))) ? 2'd0 : (($unsigned(blk48000001_phase_q) == $unsigned(2'd2)) ? 2'd0 : (blk48000001_phase_q + 2'd1)));
assign blk48000001_r0_candidate_next = ((blk48000001_r0_live_next & (1'd0 ? 1'd1 : blk48000001_r0_pending_q)) & ($unsigned(blk48000001_phase_next_use_e0) == $unsigned(2'd1)));
assign direct_out_b48000001_c0_s1_use_e0_exclude_c0_s1 = (lreg_b48000001_c0_s0_0_read_capture_b1_c0_s0_row_read_e0_age0_pending_r0 ? stream_pin_endpoint5_peer : 1'd0);
assign direct_out_b48000001_c0_s4_use_e0_exclude_c0_s4 = (lreg_b48000001_c0_s3_3_read_capture_b1_c0_s3_row_read_e0_age0_pending_r0 & lreg_b48000001_c0_s2_2_read_capture_b1_c0_s2_row_read_e0_age0_pending_r0);
assign direct_out_b48000001_c0_s5_use_e0_exclude_c0_s5 = (lreg_b48000001_c0_s0_0_read_capture_b1_c0_s0_row_read_e0_age0_pending_r0 & lreg_b48000001_c0_s4_4_read_capture_b1_c0_s4_row_read_e0_age0_pending_r0);
assign direct_out_b48000001_c0_s7_use_e0_exclude_c0_s7 = (lreg_b48000001_c0_s6_6_read_capture_b1_c0_s6_row_read_e0_age0_pending_r0 ? stream_pin_endpoint0_peer : 1'd0);
assign direct_out_b48000001_c0_s9_use_e0_exclude_c0_s9 = (lreg_b48000001_c0_s6_6_read_capture_b1_c0_s6_row_read_e0_age0_pending_r0 & lreg_b48000001_c0_s8_8_read_capture_b1_c0_s8_row_read_e0_age0_pending_r0);
wire direct_out_b48000001_c1_s45_use_e1_exclude_c1_s45 = (!lreg_b48000001_c0_s4_4[capture_b1_c0_s4_row_read_e1_age1_pending_r0]);
assign direct_out_b48000001_c1_s46_use_e1_exclude_c1_s46 = (lreg_b48000001_c0_s0_0[capture_b1_c0_s0_row_read_e1_age1_pending_r0] & direct_out_b48000001_c1_s45_use_e1_exclude_c1_s45);
assign direct_out_b48000001_c1_s52_use_e1_exclude_c1_s52 = (lreg_b48000001_c0_s0_0[capture_b1_c0_s0_row_read_e1_age1_pending_r0] & lreg_b48000001_c0_s2_2[capture_b1_c0_s2_row_read_e1_age1_pending_r0]);
assign direct_out_b48000001_c1_s212_use_e1_exclude_c1_s212 = (lreg_b48000001_c0_s0_0[capture_b1_c0_s0_row_read_e1_age1_pending_r0] & direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65);
wire [15:0] direct_out_b48000001_c2_s0_use_e2_exclude_c2_s0 = ({{8{1'b0}}, lreg_b48000001_c1_s74_74} << 8);
assign direct_out_b48000001_c2_s1_use_e2_exclude_c2_s1 = ({{16{1'b0}}, direct_out_b48000001_c2_s0_use_e2_exclude_c2_s0} | {{24{1'b0}}, lreg_b48000001_c1_s75_75});
wire [15:0] direct_out_b48000001_c2_s3_use_e2_exclude_c2_s3 = ({{8{1'b0}}, lreg_b48000001_c1_s106_106} << 8);
assign direct_out_b48000001_c2_s4_use_e2_exclude_c2_s4 = ({{24{1'b0}}, lreg_b48000001_c1_s107_107} | {{16{1'b0}}, direct_out_b48000001_c2_s3_use_e2_exclude_c2_s3});
wire [11:0] direct_out_b48000001_c2_s5_use_e2_exclude_c2_s5 = ({{8{1'b0}}, lreg_b48000001_c1_s120_120} << 8);
assign direct_out_b48000001_c2_s6_use_e2_exclude_c2_s6 = ({{20{1'b0}}, direct_out_b48000001_c2_s5_use_e2_exclude_c2_s5} | {{24{1'b0}}, lreg_b48000001_c1_s121_121});
wire [15:0] direct_out_b48000001_c2_s7_use_e2_exclude_c2_s7 = ({{8{1'b0}}, lreg_b48000001_c1_s145_145} << 8);
assign direct_out_b48000001_c2_s8_use_e2_exclude_c2_s8 = ({{24{1'b0}}, lreg_b48000001_c1_s146_146} | {{16{1'b0}}, direct_out_b48000001_c2_s7_use_e2_exclude_c2_s7});
wire [15:0] direct_out_b48000001_c2_s9_use_e2_exclude_c2_s9 = ({{8{1'b0}}, lreg_b48000001_c1_s147_147} << 8);
assign direct_out_b48000001_c2_s10_use_e2_exclude_c2_s10 = ({{16{1'b0}}, direct_out_b48000001_c2_s9_use_e2_exclude_c2_s9} | {{24{1'b0}}, lreg_b48000001_c1_s148_148});
wire [15:0] direct_out_b48000001_c2_s11_use_e2_exclude_c2_s11 = ({{8{1'b0}}, lreg_b48000001_c1_s159_159} << 8);
assign direct_out_b48000001_c2_s12_use_e2_exclude_c2_s12 = ({{16{1'b0}}, direct_out_b48000001_c2_s11_use_e2_exclude_c2_s11} | {{24{1'b0}}, lreg_b48000001_c1_s160_160});
assign direct_out_b48000001_c2_s17_use_e2_exclude_c2_s17 = (direct_out_b48000001_c2_s2_use_e2_exclude_c2_s2 ^ {{16{1'b0}}, lreg_b48000001_c1_s171_171});
wire [15:0] direct_out_b48000001_c2_s19_use_e2_exclude_c2_s19 = ({{8{1'b0}}, lreg_b48000001_c1_s186_186} << 8);
assign direct_out_b48000001_c2_s20_use_e2_exclude_c2_s20 = ({{16{1'b0}}, direct_out_b48000001_c2_s19_use_e2_exclude_c2_s19} | {{24{1'b0}}, lreg_b48000001_c1_s187_187});
assign direct_out_b48000001_c2_s21_use_e2_exclude_c2_s21 = lreg_b48000001_c1_s190_190[7:0];
assign direct_out_b48000001_c2_s23_use_e2_exclude_c2_s23 = ({lreg_b48000001_c1_s190_190[15:8], {8{1'b0}}} & 16'd65280);
assign direct_out_b48000001_c2_s24_use_e2_exclude_c2_s24 = ({lreg_b48000001_c1_s190_190[23:16], {16{1'b0}}} & 24'd16711680);
assign direct_out_b48000001_c2_s25_use_e2_exclude_c2_s25 = ($unsigned(32'd35) < $unsigned({{16{1'b0}}, lreg_b48000001_c1_s171_171}));
assign direct_out_b48000001_c2_s28_use_e2_exclude_c2_s28 = (!(|{{24{lreg_b48000001_c1_s180_180[7]}}, lreg_b48000001_c1_s180_180}));
wire direct_out_b48000001_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{lreg_b48000001_c1_s182_182[7]}}, lreg_b48000001_c1_s182_182}) == $unsigned(32'd16));
assign direct_out_b48000001_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b48000001_c2_s29_use_e2_exclude_c2_s29 & lreg_b48000001_c1_s194_194);
assign direct_out_b48000001_c2_s32_use_e2_exclude_c2_s32 = ($unsigned({{24{lreg_b48000001_c1_s189_189[7]}}, lreg_b48000001_c1_s189_189}) != $unsigned(32'd4294967184));
assign direct_out_b48000001_c2_s37_use_e2_exclude_c2_s37 = ($unsigned({{24{lreg_b48000001_c1_s191_191[7]}}, lreg_b48000001_c1_s191_191}) == $unsigned(32'd2));
wire direct_out_b48000001_c2_s38_use_e2_exclude_c2_s38 = (lreg_b48000001_c1_s196_196 & direct_out_b48000001_c2_s36_use_e2_exclude_c2_s36);
assign direct_out_b48000001_c2_s39_use_e2_exclude_c2_s39 = (direct_out_b48000001_c2_s38_use_e2_exclude_c2_s38 | lreg_b48000001_c1_s197_197);
assign direct_out_b48000001_c2_s40_use_e2_exclude_c2_s40 = lreg_b48000001_c1_s190_190[3:0];
assign direct_out_b48000001_c2_s42_use_e2_exclude_c2_s42 = (lreg_b48000001_c1_s67_67 ? pipeline_b1_v4216_g0_read_e2_w1u : direct_out_b48000001_c2_s36_use_e2_exclude_c2_s36);
assign direct_out_b48000001_c2_s45_use_e2_exclude_c2_s45 = (lreg_b48000001_c1_s67_67 ? direct_out_b48000001_c2_s42_use_e2_exclude_c2_s42 : direct_out_b48000001_c2_s44_use_e2_exclude_c2_s44);
assign direct_out_b48000001_c2_s46_use_e2_exclude_c2_s46 = (lreg_b48000001_c1_s66_66 & direct_out_b48000001_c2_s39_use_e2_exclude_c2_s39);
assign direct_out_b48000001_c2_s47_use_e2_exclude_c2_s47 = (lreg_b48000001_c1_s196_196 & direct_out_b48000001_c2_s43_use_e2_exclude_c2_s43);
assign direct_out_b48000001_c2_s51_use_e2_exclude_c2_s51 = (lreg_b48000001_c1_s67_67 ? direct_out_b48000001_c2_s45_use_e2_exclude_c2_s45 : direct_out_b48000001_c2_s50_use_e2_exclude_c2_s50);
assign direct_out_b48000001_c2_s53_use_e2_exclude_c2_s53 = ($unsigned(32'd4278190079) < $unsigned(lreg_b48000001_c1_s190_190));
assign direct_out_b48000001_c2_s55_use_e2_exclude_c2_s55 = (lreg_b48000001_c1_s67_67 ? direct_out_b48000001_c2_s51_use_e2_exclude_c2_s51 : direct_out_b48000001_c2_s54_use_e2_exclude_c2_s54);
assign direct_out_b48000001_c2_s56_use_e2_exclude_c2_s56 = (lreg_b48000001_c1_s66_66 & direct_out_b48000001_c2_s48_use_e2_exclude_c2_s48);
assign direct_out_b48000001_c2_s57_use_e2_exclude_c2_s57 = (lreg_b48000001_c1_s196_196 & direct_out_b48000001_c2_s52_use_e2_exclude_c2_s52);
assign direct_out_b48000001_c2_s61_use_e2_exclude_c2_s61 = (lreg_b48000001_c1_s65_65 & lreg_b48000001_c1_s202_202);
assign direct_out_b48000001_c2_s64_use_e2_exclude_c2_s64 = (lreg_b48000001_c1_s203_203 & direct_out_b48000001_c2_s62_use_e2_exclude_c2_s62);
assign direct_out_b48000001_c2_s65_use_e2_exclude_c2_s65 = (pipeline_b1_v4218_g0_read_e2_w32s - {{31{1'b0}}, lreg_b48000001_c1_s65_65});
assign direct_out_b48000001_c2_s66_use_e2_exclude_c2_s66 = (lreg_b48000001_c1_s66_66 & direct_out_b48000001_c2_s60_use_e2_exclude_c2_s60);
assign direct_out_b48000001_c2_s67_use_e2_exclude_c2_s67 = (lreg_b48000001_c1_s196_196 & direct_out_b48000001_c2_s63_use_e2_exclude_c2_s63);
assign direct_out_b48000001_c2_s68_use_e2_exclude_c2_s68 = (lreg_b48000001_c1_s65_65 & lreg_b48000001_c1_s204_204);
wire direct_out_b48000001_c2_s69_use_e2_exclude_c2_s69 = (lreg_b48000001_c1_s65_65 & direct_out_b48000001_c2_s64_use_e2_exclude_c2_s64);
assign direct_out_b48000001_c2_s72_use_e2_exclude_c2_s72 = (!lreg_b48000001_c1_s204_204);
assign direct_out_b48000001_c2_s74_use_e2_exclude_c2_s74 = (lreg_b48000001_c1_s65_65 & direct_out_b48000001_c2_s72_use_e2_exclude_c2_s72);
assign direct_out_b48000001_c2_s77_use_e2_exclude_c2_s77 = (lreg_b48000001_c1_s202_202 & direct_out_b48000001_c2_s70_use_e2_exclude_c2_s70);
wire direct_out_b48000001_c2_s78_use_e2_exclude_c2_s78 = (lreg_b48000001_c0_s0_0[capture_b1_c0_s0_row_read_e2_age1_r0] & direct_out_b48000001_c2_s76_use_e2_exclude_c2_s76);
assign direct_out_b48000001_c2_s79_use_e2_exclude_c2_s79 = (lreg_b48000001_c1_s206_206 & direct_out_b48000001_c2_s75_use_e2_exclude_c2_s75);
assign direct_out_b48000001_c2_s81_use_e2_exclude_c2_s81 = (lreg_b48000001_c1_s203_203 & direct_out_b48000001_c2_s80_use_e2_exclude_c2_s80);
wire direct_out_b48000001_c2_s82_use_e2_exclude_c2_s82 = (lreg_b48000001_c1_s47_47 & direct_out_b48000001_c2_s76_use_e2_exclude_c2_s76);
assign direct_out_b48000001_c2_s84_use_e2_exclude_c2_s84 = (lreg_b48000001_c1_s204_204 & direct_out_b48000001_c2_s83_use_e2_exclude_c2_s83);
assign direct_out_b48000001_c2_s86_use_e2_exclude_c2_s86 = (lreg_b48000001_c1_s47_47 & direct_out_b48000001_c2_s85_use_e2_exclude_c2_s85);
wire direct_out_b48000001_c2_s88_use_e2_exclude_c2_s88 = ($unsigned(lreg_b48000001_c1_s205_205) == $unsigned(32'd2));
wire direct_out_b48000001_c2_s89_use_e2_exclude_c2_s89 = ($unsigned(lreg_b48000001_c1_s205_205) == $unsigned(32'd1));
wire direct_out_b48000001_c2_s90_use_e2_exclude_c2_s90 = (!(|lreg_b48000001_c1_s205_205));
wire direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 = (lreg_b48000001_c1_s65_65 & direct_out_b48000001_c2_s88_use_e2_exclude_c2_s88);
wire direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 = (lreg_b48000001_c1_s65_65 & direct_out_b48000001_c2_s89_use_e2_exclude_c2_s89);
wire direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 = (lreg_b48000001_c1_s65_65 & direct_out_b48000001_c2_s90_use_e2_exclude_c2_s90);
wire direct_out_b48000001_c2_s96_use_e2_exclude_c2_s96 = (lreg_b48000001_c1_s199_199 | direct_out_b48000001_c2_s62_use_e2_exclude_c2_s62);
wire [31:0] direct_out_b48000001_c2_s98_use_e2_exclude_c2_s98 = (direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 ? lreg_b48000001_c1_s190_190 : lreg_b48000001_c1_s230_230);
wire [31:0] direct_out_b48000001_c2_s99_use_e2_exclude_c2_s99 = (direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 ? lreg_b48000001_c1_s210_210 : lreg_b48000001_c1_s229_229);
wire [31:0] direct_out_b48000001_c2_s100_use_e2_exclude_c2_s100 = (direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 ? lreg_b48000001_c1_s161_161 : lreg_b48000001_c1_s228_228);
wire [31:0] direct_out_b48000001_c2_s101_use_e2_exclude_c2_s101 = (direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 ? lreg_b48000001_c1_s68_68 : lreg_b48000001_c1_s227_227);
wire [31:0] direct_out_b48000001_c2_s102_use_e2_exclude_c2_s102 = (direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 ? lreg_b48000001_c1_s108_108 : lreg_b48000001_c1_s226_226);
wire [31:0] direct_out_b48000001_c2_s103_use_e2_exclude_c2_s103 = (direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 ? lreg_b48000001_c1_s82_82 : lreg_b48000001_c1_s225_225);
wire [31:0] direct_out_b48000001_c2_s104_use_e2_exclude_c2_s104 = (direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 ? lreg_b48000001_c1_s81_81 : lreg_b48000001_c1_s224_224);
wire [31:0] direct_out_b48000001_c2_s105_use_e2_exclude_c2_s105 = (direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 ? lreg_b48000001_c1_s76_76 : lreg_b48000001_c1_s223_223);
wire [31:0] direct_out_b48000001_c2_s106_use_e2_exclude_c2_s106 = (direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 ? lreg_b48000001_c1_s102_102 : lreg_b48000001_c1_s222_222);
wire [31:0] direct_out_b48000001_c2_s107_use_e2_exclude_c2_s107 = (direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 ? lreg_b48000001_c1_s102_102 : lreg_b48000001_c1_s213_213);
wire [31:0] direct_out_b48000001_c2_s108_use_e2_exclude_c2_s108 = (direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 ? lreg_b48000001_c1_s76_76 : lreg_b48000001_c1_s214_214);
wire [31:0] direct_out_b48000001_c2_s109_use_e2_exclude_c2_s109 = (direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 ? lreg_b48000001_c1_s81_81 : lreg_b48000001_c1_s215_215);
wire [31:0] direct_out_b48000001_c2_s110_use_e2_exclude_c2_s110 = (direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 ? lreg_b48000001_c1_s82_82 : lreg_b48000001_c1_s216_216);
wire [31:0] direct_out_b48000001_c2_s111_use_e2_exclude_c2_s111 = (direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 ? lreg_b48000001_c1_s108_108 : lreg_b48000001_c1_s217_217);
wire [31:0] direct_out_b48000001_c2_s112_use_e2_exclude_c2_s112 = (direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 ? lreg_b48000001_c1_s68_68 : lreg_b48000001_c1_s218_218);
wire [31:0] direct_out_b48000001_c2_s113_use_e2_exclude_c2_s113 = (direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 ? lreg_b48000001_c1_s161_161 : lreg_b48000001_c1_s219_219);
wire [31:0] direct_out_b48000001_c2_s114_use_e2_exclude_c2_s114 = (direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 ? lreg_b48000001_c1_s210_210 : lreg_b48000001_c1_s220_220);
wire [31:0] direct_out_b48000001_c2_s115_use_e2_exclude_c2_s115 = (direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 ? lreg_b48000001_c1_s190_190 : lreg_b48000001_c1_s221_221);
wire direct_out_b48000001_c2_s116_use_e2_exclude_c2_s116 = (lreg_b48000001_c1_s65_65 & direct_out_b48000001_c2_s97_use_e2_exclude_c2_s97);
wire [1:0] direct_out_b48000001_c2_s117_use_e2_exclude_c2_s117 = (direct_out_b48000001_c2_s95_use_e2_exclude_c2_s95 ? lreg_b48000001_c1_s63_63 : lreg_b48000001_c1_s242_242);
wire [1:0] direct_out_b48000001_c2_s118_use_e2_exclude_c2_s118 = (direct_out_b48000001_c2_s94_use_e2_exclude_c2_s94 ? lreg_b48000001_c1_s63_63 : lreg_b48000001_c1_s243_243);
wire [31:0] direct_out_b48000001_c2_s119_use_e2_exclude_c2_s119 = (direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 ? lreg_b48000001_c1_s102_102 : pipeline_b1_v4172_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s120_use_e2_exclude_c2_s120 = (direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 ? lreg_b48000001_c1_s76_76 : pipeline_b1_v4171_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s121_use_e2_exclude_c2_s121 = (direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 ? lreg_b48000001_c1_s81_81 : pipeline_b1_v4170_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s122_use_e2_exclude_c2_s122 = (direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 ? lreg_b48000001_c1_s82_82 : pipeline_b1_v4169_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s123_use_e2_exclude_c2_s123 = (direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 ? lreg_b48000001_c1_s108_108 : pipeline_b1_v4168_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s124_use_e2_exclude_c2_s124 = (direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 ? lreg_b48000001_c1_s68_68 : pipeline_b1_v4167_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s125_use_e2_exclude_c2_s125 = (direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 ? lreg_b48000001_c1_s161_161 : pipeline_b1_v4166_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s126_use_e2_exclude_c2_s126 = (direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 ? lreg_b48000001_c1_s210_210 : pipeline_b1_v4165_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s127_use_e2_exclude_c2_s127 = (direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 ? lreg_b48000001_c1_s190_190 : pipeline_b1_v4164_g0_read_e2_w32s);
wire [1:0] direct_out_b48000001_c2_s128_use_e2_exclude_c2_s128 = (direct_out_b48000001_c2_s93_use_e2_exclude_c2_s93 ? lreg_b48000001_c1_s63_63 : pipeline_b1_v4163_g0_read_e2_w2u);
wire direct_out_b48000001_c2_s129_use_e2_exclude_c2_s129 = (lreg_b48000001_c1_s65_65 ? direct_out_b48000001_c2_s96_use_e2_exclude_c2_s96 : pipeline_b1_v4216_g0_read_e2_w1u);
assign direct_out_b48000001_c2_s166_use_e2_exclude_c2_s166 = (direct_out_b48000001_c2_s153_use_e2_exclude_c2_s153 ? lreg_b48000001_c1_s39_39 : 2'd1);
assign direct_out_b48000001_c2_s184_use_e2_exclude_c2_s184 = (direct_out_b48000001_c2_s171_use_e2_exclude_c2_s171 ? lreg_b48000001_c1_s39_39 : 2'd1);
assign direct_out_b48000001_c2_s204_use_e2_exclude_c2_s204 = (direct_out_b48000001_c2_s194_use_e2_exclude_c2_s194 ? 2'd1 : lreg_b48000001_c1_s39_39);
wire [31:0] direct_out_b48000001_c2_s208_use_e2_exclude_c2_s208 = (lreg_b48000001_c1_s205_205 + {{31{1'b0}}, lreg_b48000001_c1_s65_65});
assign direct_out_b48000001_c2_s218_use_e2_exclude_c2_s218 = (lreg_b48000001_c1_s131_131 ^ direct_out_b48000001_c2_s214_use_e2_exclude_c2_s214);
assign direct_out_b48000001_c2_s222_use_e2_exclude_c2_s222 = (lreg_b48000001_c1_s158_158 ^ direct_out_b48000001_c2_s216_use_e2_exclude_c2_s216);
wire [31:0] direct_out_b48000001_c2_s279_use_e2_exclude_c2_s279 = (lreg_b48000001_c1_s48_48 ? pipeline_b1_v4130_g0_read_e2_w32s : pipeline_b1_v4375_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s280_use_e2_exclude_c2_s280 = (lreg_b48000001_c1_s48_48 ? pipeline_b1_v4131_g0_read_e2_w32s : pipeline_b1_v4376_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s281_use_e2_exclude_c2_s281 = (lreg_b48000001_c1_s48_48 ? pipeline_b1_v4203_g0_read_e2_w32s : pipeline_b1_v4370_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s282_use_e2_exclude_c2_s282 = (lreg_b48000001_c1_s48_48 ? pipeline_b1_v4204_g0_read_e2_w32s : pipeline_b1_v4371_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s283_use_e2_exclude_c2_s283 = (lreg_b48000001_c1_s48_48 ? pipeline_b1_v4205_g0_read_e2_w32s : pipeline_b1_v4372_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s284_use_e2_exclude_c2_s284 = (lreg_b48000001_c1_s48_48 ? pipeline_b1_v4206_g0_read_e2_w32s : pipeline_b1_v4373_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s285_use_e2_exclude_c2_s285 = (lreg_b48000001_c1_s48_48 ? pipeline_b1_v4207_g0_read_e2_w32s : pipeline_b1_v4374_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s286_use_e2_exclude_c2_s286 = (lreg_b48000001_c1_s48_48 ? pipeline_b1_v4211_g0_read_e2_w32s : pipeline_b1_v4423_g0_read_e2_w32s);
wire [31:0] direct_out_b48000001_c2_s287_use_e2_exclude_c2_s287 = (direct_out_b48000001_c2_s65_use_e2_exclude_c2_s65 + {{31{1'b0}}, lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0]});
assign direct_out_b48000001_c2_s288_use_e2_exclude_c2_s288 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] & direct_out_b48000001_c2_s91_use_e2_exclude_c2_s91);
wire direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] & direct_out_b48000001_c2_s92_use_e2_exclude_c2_s92);
assign direct_out_b48000001_c2_s290_use_e2_exclude_c2_s290 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] ? pipeline_b1_v4554_g0_read_e2_w32s : pipeline_b1_v4122_g0_read_e2_w32s);
assign direct_out_b48000001_c2_s291_use_e2_exclude_c2_s291 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] ? pipeline_b1_v4361_g0_read_e2_w32s : pipeline_b1_v4123_g0_read_e2_w32s);
assign direct_out_b48000001_c2_s292_use_e2_exclude_c2_s292 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] ? pipeline_b1_v4362_g0_read_e2_w32s : pipeline_b1_v4124_g0_read_e2_w32s);
assign direct_out_b48000001_c2_s293_use_e2_exclude_c2_s293 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] ? pipeline_b1_v4363_g0_read_e2_w32s : pipeline_b1_v4125_g0_read_e2_w32s);
assign direct_out_b48000001_c2_s294_use_e2_exclude_c2_s294 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] ? pipeline_b1_v4364_g0_read_e2_w32s : pipeline_b1_v4126_g0_read_e2_w32s);
assign direct_out_b48000001_c2_s295_use_e2_exclude_c2_s295 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] ? pipeline_b1_v4365_g0_read_e2_w32s : pipeline_b1_v4127_g0_read_e2_w32s);
assign direct_out_b48000001_c2_s296_use_e2_exclude_c2_s296 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] ? pipeline_b1_v4366_g0_read_e2_w32s : pipeline_b1_v4128_g0_read_e2_w32s);
assign direct_out_b48000001_c2_s297_use_e2_exclude_c2_s297 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] ? pipeline_b1_v4367_g0_read_e2_w32s : pipeline_b1_v4129_g0_read_e2_w32s);
assign direct_out_b48000001_c2_s298_use_e2_exclude_c2_s298 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] ? pipeline_b1_v4368_g0_read_e2_w32u : pipeline_b1_v4212_g0_read_e2_w32s);
assign direct_out_b48000001_c2_s299_use_e2_exclude_c2_s299 = (lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e2_age1_r0] ? {{1{1'b0}}, pipeline_b1_v4369_g0_read_e2_w1u} : 2'd2);
wire [1:0] direct_out_b48000001_c2_s310_use_e2_exclude_c2_s310 = (direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 ? direct_out_b48000001_c2_s299_use_e2_exclude_c2_s299 : lreg_b48000001_c1_s244_244);
wire [31:0] direct_out_b48000001_c2_s311_use_e2_exclude_c2_s311 = (direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 ? direct_out_b48000001_c2_s298_use_e2_exclude_c2_s298 : lreg_b48000001_c1_s239_239);
wire [31:0] direct_out_b48000001_c2_s312_use_e2_exclude_c2_s312 = (direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 ? direct_out_b48000001_c2_s297_use_e2_exclude_c2_s297 : lreg_b48000001_c1_s238_238);
wire [31:0] direct_out_b48000001_c2_s313_use_e2_exclude_c2_s313 = (direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 ? direct_out_b48000001_c2_s296_use_e2_exclude_c2_s296 : lreg_b48000001_c1_s237_237);
wire [31:0] direct_out_b48000001_c2_s314_use_e2_exclude_c2_s314 = (direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 ? direct_out_b48000001_c2_s295_use_e2_exclude_c2_s295 : lreg_b48000001_c1_s236_236);
wire [31:0] direct_out_b48000001_c2_s315_use_e2_exclude_c2_s315 = (direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 ? direct_out_b48000001_c2_s294_use_e2_exclude_c2_s294 : lreg_b48000001_c1_s235_235);
wire [31:0] direct_out_b48000001_c2_s316_use_e2_exclude_c2_s316 = (direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 ? direct_out_b48000001_c2_s293_use_e2_exclude_c2_s293 : lreg_b48000001_c1_s234_234);
wire [31:0] direct_out_b48000001_c2_s317_use_e2_exclude_c2_s317 = (direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 ? direct_out_b48000001_c2_s292_use_e2_exclude_c2_s292 : lreg_b48000001_c1_s233_233);
wire [31:0] direct_out_b48000001_c2_s318_use_e2_exclude_c2_s318 = (direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 ? direct_out_b48000001_c2_s291_use_e2_exclude_c2_s291 : lreg_b48000001_c1_s232_232);
wire [31:0] direct_out_b48000001_c2_s319_use_e2_exclude_c2_s319 = (direct_out_b48000001_c2_s289_use_e2_exclude_c2_s289 ? direct_out_b48000001_c2_s290_use_e2_exclude_c2_s290 : lreg_b48000001_c1_s231_231);
assign direct_out_b48000001_c3_s0_use_e3_exclude_c3_s0 = (lreg_b48000001_c2_s73_73 ? 3'd0 : lreg_b48000001_c1_s51_51);
assign direct_out_b48000001_c3_s24_use_e3_exclude_c3_s24 = (lreg_b48000001_c2_s82_82 ? direct_out_b48000001_c3_s0_use_e3_exclude_c3_s0 : direct_out_b48000001_c3_s21_use_e3_exclude_c3_s21);
assign direct_out_b48000001_c3_s27_use_e3_exclude_c3_s27 = (direct_out_b48000001_c3_s23_use_e3_exclude_c3_s23 & lreg_b48000001_c2_s69_69);
assign direct_out_b48000001_c3_s28_use_e3_exclude_c3_s28 = (direct_out_b48000001_c3_s25_use_e3_exclude_c3_s25 & lreg_b48000001_c2_s69_69);
assign direct_out_b48000001_c3_s29_use_e3_exclude_c3_s29 = (direct_out_b48000001_c3_s26_use_e3_exclude_c3_s26 | lreg_b48000001_c2_s82_82);
assign direct_out_b48000001_c3_s39_use_e3_exclude_c3_s39 = (lreg_b48000001_c2_s78_78 ? lreg_b48000001_c2_s87_87 : direct_out_b48000001_c3_s15_use_e3_exclude_c3_s15);
assign direct_out_b48000001_c3_s40_use_e3_exclude_c3_s40 = (lreg_b48000001_c2_s78_78 ? pipeline_b1_v4213_g0_read_e3_w1u : direct_out_b48000001_c3_s15_use_e3_exclude_c3_s15);
wire direct_out_b48000001_c3_s42_use_e3_exclude_c3_s42 = (direct_out_b48000001_c3_s33_use_e3_exclude_c3_s33[0] & lreg_b48000001_c2_s81_81);
assign direct_out_b48000001_c3_s43_use_e3_exclude_c3_s43 = (direct_out_b48000001_c3_s16_use_e3_exclude_c3_s16 | lreg_b48000001_c2_s78_78);
wire direct_out_b48000001_c3_s48_use_e3_exclude_c3_s48 = (lreg_b48000001_c2_s82_82 ? lreg_b48000001_c2_s87_87 : direct_out_b48000001_c3_s44_use_e3_exclude_c3_s44);
assign direct_out_b48000001_c3_s49_use_e3_exclude_c3_s49 = (lreg_b48000001_c1_s65_65 & direct_out_b48000001_c3_s42_use_e3_exclude_c3_s42);
wire direct_out_b48000001_c3_s51_use_e3_exclude_c3_s51 = (lreg_b48000001_c2_s116_116 ? direct_out_b48000001_c3_s47_use_e3_exclude_c3_s47 : pipeline_b1_v4213_g0_read_e3_w1u);
wire direct_out_b48000001_c3_s52_use_e3_exclude_c3_s52 = (lreg_b48000001_c1_s65_65 ? direct_out_b48000001_c3_s48_use_e3_exclude_c3_s48 : pipeline_b1_v4214_g0_read_e3_w1u);
wire [2:0] direct_out_b48000001_c3_s53_use_e3_exclude_c3_s53 = (lreg_b48000001_c1_s65_65 ? direct_out_b48000001_c3_s41_use_e3_exclude_c3_s41 : lreg_b48000001_c1_s51_51);
assign stream_capture_b1_c1_p0_requested_r0 = lreg_b48000001_c0_s9_9[capture_b1_c0_s9_row_read_e1_age1_pending_r0];
assign stream_capture_b1_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = ((((((((((blk48000001_r0_preparation_next & lreg_b48000001_c0_s9_9_read_capture_b1_c0_s9_row_read_e0_age0_pending_r0) & blk48000001_entry_prepare_c0_ready_r0) & ($unsigned(blk48000001_phase_next_use_e0) == $unsigned(2'd1))) & stream_pin_endpoint2_available_next) & stream_pin_endpoint3_available_next) & stream_pin_endpoint4_available_next) & stream_pin_endpoint6_available_next) & stream_pin_endpoint7_available_next) & (!((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk48000001_r0_admit)))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b1_c1_p5_requested_r0 = lreg_b48000001_c0_s5_5[capture_b1_c0_s5_row_read_e1_age1_pending_r0];
assign stream_capture_b1_c1_p5_take_r0 = (endpoint5_handshake & (!input_capture_p5_owner_q));
wire input_capture_p5_next_owner = ((((((((((blk48000001_r0_preparation_next & lreg_b48000001_c0_s5_5_read_capture_b1_c0_s5_row_read_e0_age0_pending_r0) & blk48000001_entry_prepare_c0_ready_r0) & ($unsigned(blk48000001_phase_next_use_e0) == $unsigned(2'd1))) & stream_pin_endpoint2_available_next) & stream_pin_endpoint3_available_next) & stream_pin_endpoint4_available_next) & stream_pin_endpoint6_available_next) & stream_pin_endpoint7_available_next) & (!((stream_capture_b1_c1_p5_full_r0 | stream_capture_b1_c1_p5_take_r0) & (!blk48000001_r0_admit)))) ? 1'd0 : input_capture_p5_owner_q);
always @(posedge clk) begin
    if (!rst_n) blk48000001_admission_first_q <= 1'd1;
    else blk48000001_admission_first_q <= (blk48000001_r0_admit ? 1'd0 : blk48000001_admission_first_q);
    if (!rst_n) blk48000001_token_first_s0 <= 1'd0;
    else blk48000001_token_first_s0 <= (($unsigned(blk48000001_phase_q) == $unsigned(2'd1)) ? blk48000001_admission_first : blk48000001_token_first_s0);
    if (!rst_n) blk48000001_token_first_s1 <= 1'd0;
    else blk48000001_token_first_s1 <= (($unsigned(blk48000001_phase_q) == $unsigned(2'd1)) ? blk48000001_token_first_s0 : blk48000001_token_first_s1);
    if (!rst_n) blk48000001_token_last_token_s0 <= 1'd0;
    else blk48000001_token_last_token_s0 <= (($unsigned(blk48000001_phase_q) == $unsigned(2'd1)) ? 1'd0 : blk48000001_token_last_token_s0);
    if (!rst_n) blk48000001_token_last_token_s1 <= 1'd0;
    else blk48000001_token_last_token_s1 <= (($unsigned(blk48000001_phase_q) == $unsigned(2'd1)) ? blk48000001_token_last_token_s0 : blk48000001_token_last_token_s1);
    if (!rst_n) blk48000001_r0_pending_q <= 1'd1;
    else blk48000001_r0_pending_q <= (1'd0 ? 1'd1 : blk48000001_r0_pending_q);
    if (!rst_n) blk48000001_entry_prepare_c0_done_r0 <= 1'd0;
    else blk48000001_entry_prepare_c0_done_r0 <= ((!blk48000001_r0_admit) & ((blk48000001_r0_preparation & ((!blk48000001_entry_prepare_c0_done_r0) & (!(|blk48000001_phase_q)))) | (blk48000001_entry_prepare_c0_done_r0 & (!1'd0))));
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk48000001_r0_token_q <= 1'd0;
    else blk48000001_r0_token_q <= (blk48000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk48000001_valid_q <= 2'd0;
    else blk48000001_valid_q <= blk48000001_valid_next_use_e2;
    if (!rst_n) blk48000001_phase_q <= 2'd0;
    else blk48000001_phase_q <= blk48000001_phase_next_use_e2;
    if (!rst_n) stream_capture_b1_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p0_full_r0 <= ((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk48000001_r0_admit));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= (((((((((blk48000001_r0_preparation_next & lreg_b48000001_c0_s9_9_read_capture_b1_c0_s9_row_read_e0_age0_pending_r0) & blk48000001_entry_prepare_c0_ready_r0) & ($unsigned(blk48000001_phase_next_use_e0) == $unsigned(2'd1))) & stream_pin_endpoint2_available_next) & stream_pin_endpoint3_available_next) & stream_pin_endpoint4_available_next) & stream_pin_endpoint6_available_next) & stream_pin_endpoint7_available_next) & (!((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk48000001_r0_admit))));
    if (!rst_n) stream_capture_b1_c1_p5_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p5_full_r0 <= ((stream_capture_b1_c1_p5_full_r0 | stream_capture_b1_c1_p5_take_r0) & (!blk48000001_r0_admit));
    if (!rst_n) input_capture_p5_owner_q <= 1'd0;
    else input_capture_p5_owner_q <= input_capture_p5_next_owner;
    if (!rst_n) endpoint5_ready_q <= 1'd0;
    else endpoint5_ready_q <= (((((((((blk48000001_r0_preparation_next & lreg_b48000001_c0_s5_5_read_capture_b1_c0_s5_row_read_e0_age0_pending_r0) & blk48000001_entry_prepare_c0_ready_r0) & ($unsigned(blk48000001_phase_next_use_e0) == $unsigned(2'd1))) & stream_pin_endpoint2_available_next) & stream_pin_endpoint3_available_next) & stream_pin_endpoint4_available_next) & stream_pin_endpoint6_available_next) & stream_pin_endpoint7_available_next) & (!((stream_capture_b1_c1_p5_full_r0 | stream_capture_b1_c1_p5_take_r0) & (!blk48000001_r0_admit))));
    if (!rst_n) stream_reserved_b1_p2 <= 1'd0;
    else stream_reserved_b1_p2 <= ((stream_reserved_b1_p2 + blk48000001_r0_admit) - blk48000001_r0_c2_selected);
    if (!rst_n) stream_reserved_b1_p3 <= 1'd0;
    else stream_reserved_b1_p3 <= ((stream_reserved_b1_p3 + blk48000001_r0_admit) - blk48000001_r0_c2_selected);
    if (!rst_n) stream_reserved_b1_p4 <= 1'd0;
    else stream_reserved_b1_p4 <= ((stream_reserved_b1_p4 + blk48000001_r0_admit) - blk48000001_r0_c2_selected);
    if (!rst_n) stream_reserved_b1_p6 <= 1'd0;
    else stream_reserved_b1_p6 <= ((stream_reserved_b1_p6 + blk48000001_r0_admit) - blk48000001_r0_c2_selected);
    if (!rst_n) stream_reserved_b1_p7 <= 1'd0;
    else stream_reserved_b1_p7 <= ((stream_reserved_b1_p7 + blk48000001_r0_admit) - blk48000001_r0_c3_selected);
    if (!rst_n) capture_b1_c0_s0_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s0_enable_source_r0_next_q <= (blk48000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s0_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s0_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s0_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s0_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s0_enable_source_r0_pending_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s0_enable_source_r0_next : capture_b1_c0_s0_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s0_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c0_s0_enable_source_r0_age0_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s0_enable_source_r0_next : capture_b1_c0_s0_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s1_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s1_enable_source_r0_next_q <= (blk48000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s1_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s1_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s1_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s1_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s1_enable_source_r0_pending_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s1_enable_source_r0_next : capture_b1_c0_s1_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s2_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s2_enable_source_r0_next_q <= (blk48000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s2_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s2_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s2_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s2_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s2_enable_source_r0_pending_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s2_enable_source_r0_next : capture_b1_c0_s2_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s3_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s3_enable_source_r0_next_q <= (blk48000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s3_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s3_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s3_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s3_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s3_enable_source_r0_pending_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s3_enable_source_r0_next : capture_b1_c0_s3_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s4_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s4_enable_source_r0_next_q <= (blk48000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s4_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s4_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s4_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s4_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s4_enable_source_r0_pending_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s4_enable_source_r0_next : capture_b1_c0_s4_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s5_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s5_enable_source_r0_next_q <= (blk48000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s5_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s5_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s5_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s5_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s5_enable_source_r0_pending_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s5_enable_source_r0_next : capture_b1_c0_s5_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s5_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c0_s5_enable_source_r0_age0_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s5_enable_source_r0_next : capture_b1_c0_s5_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s6_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s6_enable_source_r0_next_q <= (blk48000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s6_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s6_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s6_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s6_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s6_enable_source_r0_pending_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s6_enable_source_r0_next : capture_b1_c0_s6_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s7_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s7_enable_source_r0_next_q <= (blk48000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s7_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s7_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s7_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s7_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s7_enable_source_r0_pending_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s7_enable_source_r0_next : capture_b1_c0_s7_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s8_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s8_enable_source_r0_next_q <= (blk48000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s8_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s8_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s8_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s8_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s8_enable_source_r0_pending_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s8_enable_source_r0_next : capture_b1_c0_s8_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s9_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s9_enable_source_r0_next_q <= (blk48000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s9_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s9_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s9_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s9_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s9_enable_source_r0_pending_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s9_enable_source_r0_next : capture_b1_c0_s9_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s9_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c0_s9_enable_source_r0_age0_q <= (blk48000001_entry_prepare_c0 ? capture_b1_c0_s9_enable_source_r0_next : capture_b1_c0_s9_enable_source_r0_pending_q);
    if (!rst_n) pipeline_b1_v4096_g0_q <= 8'd0;
    else pipeline_b1_v4096_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s245_use_e1_exclude_c1_s245 : pipeline_b1_v4096_g0_q);
    if (!rst_n) pipeline_b1_v4097_g0_q <= 8'd0;
    else pipeline_b1_v4097_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s246_use_e1_exclude_c1_s246 : pipeline_b1_v4097_g0_q);
    if (!rst_n) pipeline_b1_v4098_g0_q <= 8'd0;
    else pipeline_b1_v4098_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s247_use_e1_exclude_c1_s247 : pipeline_b1_v4098_g0_q);
    if (!rst_n) pipeline_b1_v4099_g0_q <= 8'd0;
    else pipeline_b1_v4099_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s248_use_e1_exclude_c1_s248 : pipeline_b1_v4099_g0_q);
    if (!rst_n) pipeline_b1_v4100_g0_q <= 8'd0;
    else pipeline_b1_v4100_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s249_use_e1_exclude_c1_s249 : pipeline_b1_v4100_g0_q);
    if (!rst_n) pipeline_b1_v4101_g0_q <= 8'd0;
    else pipeline_b1_v4101_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s250_use_e1_exclude_c1_s250 : pipeline_b1_v4101_g0_q);
    if (!rst_n) pipeline_b1_v4102_g0_q <= 8'd0;
    else pipeline_b1_v4102_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s251_use_e1_exclude_c1_s251 : pipeline_b1_v4102_g0_q);
    if (!rst_n) pipeline_b1_v4103_g0_q <= 8'd0;
    else pipeline_b1_v4103_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s252_use_e1_exclude_c1_s252 : pipeline_b1_v4103_g0_q);
    if (!rst_n) pipeline_b1_v4104_g0_q <= 8'd0;
    else pipeline_b1_v4104_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s253_use_e1_exclude_c1_s253 : pipeline_b1_v4104_g0_q);
    if (!rst_n) pipeline_b1_v4105_g0_q <= 8'd0;
    else pipeline_b1_v4105_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s254_use_e1_exclude_c1_s254 : pipeline_b1_v4105_g0_q);
    if (!rst_n) pipeline_b1_v4106_g0_q <= 8'd0;
    else pipeline_b1_v4106_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s255_use_e1_exclude_c1_s255 : pipeline_b1_v4106_g0_q);
    if (!rst_n) pipeline_b1_v4107_g0_q <= 8'd0;
    else pipeline_b1_v4107_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s256_use_e1_exclude_c1_s256 : pipeline_b1_v4107_g0_q);
    if (!rst_n) pipeline_b1_v4108_g0_q <= 8'd0;
    else pipeline_b1_v4108_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s257_use_e1_exclude_c1_s257 : pipeline_b1_v4108_g0_q);
    if (!rst_n) pipeline_b1_v4109_g0_q <= 8'd0;
    else pipeline_b1_v4109_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s258_use_e1_exclude_c1_s258 : pipeline_b1_v4109_g0_q);
    if (!rst_n) pipeline_b1_v4110_g0_q <= 8'd0;
    else pipeline_b1_v4110_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s259_use_e1_exclude_c1_s259 : pipeline_b1_v4110_g0_q);
    if (!rst_n) pipeline_b1_v4111_g0_q <= 8'd0;
    else pipeline_b1_v4111_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s260_use_e1_exclude_c1_s260 : pipeline_b1_v4111_g0_q);
    if (!rst_n) pipeline_b1_v4112_g0_q <= 8'd0;
    else pipeline_b1_v4112_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s261_use_e1_exclude_c1_s261 : pipeline_b1_v4112_g0_q);
    if (!rst_n) pipeline_b1_v4113_g0_q <= 8'd0;
    else pipeline_b1_v4113_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s262_use_e1_exclude_c1_s262 : pipeline_b1_v4113_g0_q);
    if (!rst_n) pipeline_b1_v4114_g0_q <= 8'd0;
    else pipeline_b1_v4114_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s263_use_e1_exclude_c1_s263 : pipeline_b1_v4114_g0_q);
    if (!rst_n) pipeline_b1_v4115_g0_q <= 8'd0;
    else pipeline_b1_v4115_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s264_use_e1_exclude_c1_s264 : pipeline_b1_v4115_g0_q);
    if (!rst_n) pipeline_b1_v4116_g0_q <= 8'd0;
    else pipeline_b1_v4116_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s265_use_e1_exclude_c1_s265 : pipeline_b1_v4116_g0_q);
    if (!rst_n) pipeline_b1_v4117_g0_q <= 8'd0;
    else pipeline_b1_v4117_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s266_use_e1_exclude_c1_s266 : pipeline_b1_v4117_g0_q);
    if (!rst_n) pipeline_b1_v4118_g0_q <= 8'd0;
    else pipeline_b1_v4118_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s267_use_e1_exclude_c1_s267 : pipeline_b1_v4118_g0_q);
    if (!rst_n) pipeline_b1_v4119_g0_q <= 8'd0;
    else pipeline_b1_v4119_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s268_use_e1_exclude_c1_s268 : pipeline_b1_v4119_g0_q);
    if (!rst_n) pipeline_b1_v4120_g0_q <= 8'd0;
    else pipeline_b1_v4120_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s269_use_e1_exclude_c1_s269 : pipeline_b1_v4120_g0_q);
    if (!rst_n) pipeline_b1_v4121_g0_q <= 8'd0;
    else pipeline_b1_v4121_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s270_use_e1_exclude_c1_s270 : pipeline_b1_v4121_g0_q);
    if (!rst_n) pipeline_b1_v4122_g0_q <= 32'd0;
    else pipeline_b1_v4122_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s290_use_e2_exclude_c2_s290 : pipeline_b1_v4122_g0_q);
    if (!rst_n) pipeline_b1_v4123_g0_q <= 32'd0;
    else pipeline_b1_v4123_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s291_use_e2_exclude_c2_s291 : pipeline_b1_v4123_g0_q);
    if (!rst_n) pipeline_b1_v4124_g0_q <= 32'd0;
    else pipeline_b1_v4124_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s292_use_e2_exclude_c2_s292 : pipeline_b1_v4124_g0_q);
    if (!rst_n) pipeline_b1_v4125_g0_q <= 32'd0;
    else pipeline_b1_v4125_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s293_use_e2_exclude_c2_s293 : pipeline_b1_v4125_g0_q);
    if (!rst_n) pipeline_b1_v4126_g0_q <= 32'd0;
    else pipeline_b1_v4126_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s294_use_e2_exclude_c2_s294 : pipeline_b1_v4126_g0_q);
    if (!rst_n) pipeline_b1_v4127_g0_q <= 32'd0;
    else pipeline_b1_v4127_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s295_use_e2_exclude_c2_s295 : pipeline_b1_v4127_g0_q);
    if (!rst_n) pipeline_b1_v4128_g0_q <= 32'd0;
    else pipeline_b1_v4128_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s296_use_e2_exclude_c2_s296 : pipeline_b1_v4128_g0_q);
    if (!rst_n) pipeline_b1_v4129_g0_q <= 32'd0;
    else pipeline_b1_v4129_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s297_use_e2_exclude_c2_s297 : pipeline_b1_v4129_g0_q);
    if (!rst_n) pipeline_b1_v4130_g0_q <= 32'd0;
    else pipeline_b1_v4130_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s279_use_e2_exclude_c2_s279 : pipeline_b1_v4130_g0_q);
    if (!rst_n) pipeline_b1_v4131_g0_q <= 32'd0;
    else pipeline_b1_v4131_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s280_use_e2_exclude_c2_s280 : pipeline_b1_v4131_g0_q);
    if (!rst_n) pipeline_b1_v4132_g0_q <= 32'd0;
    else pipeline_b1_v4132_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s271_use_e1_exclude_c1_s271 : pipeline_b1_v4132_g0_q);
    if (!rst_n) pipeline_b1_v4133_g0_q <= 32'd0;
    else pipeline_b1_v4133_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s272_use_e1_exclude_c1_s272 : pipeline_b1_v4133_g0_q);
    if (!rst_n) pipeline_b1_v4134_g0_q <= 32'd0;
    else pipeline_b1_v4134_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s273_use_e1_exclude_c1_s273 : pipeline_b1_v4134_g0_q);
    if (!rst_n) pipeline_b1_v4135_g0_q <= 32'd0;
    else pipeline_b1_v4135_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s311_use_e2_exclude_c2_s311 : pipeline_b1_v4135_g0_q);
    if (!rst_n) pipeline_b1_v4136_g0_q <= 32'd0;
    else pipeline_b1_v4136_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s312_use_e2_exclude_c2_s312 : pipeline_b1_v4136_g0_q);
    if (!rst_n) pipeline_b1_v4137_g0_q <= 32'd0;
    else pipeline_b1_v4137_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s313_use_e2_exclude_c2_s313 : pipeline_b1_v4137_g0_q);
    if (!rst_n) pipeline_b1_v4138_g0_q <= 32'd0;
    else pipeline_b1_v4138_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s314_use_e2_exclude_c2_s314 : pipeline_b1_v4138_g0_q);
    if (!rst_n) pipeline_b1_v4139_g0_q <= 32'd0;
    else pipeline_b1_v4139_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s315_use_e2_exclude_c2_s315 : pipeline_b1_v4139_g0_q);
    if (!rst_n) pipeline_b1_v4140_g0_q <= 32'd0;
    else pipeline_b1_v4140_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s316_use_e2_exclude_c2_s316 : pipeline_b1_v4140_g0_q);
    if (!rst_n) pipeline_b1_v4141_g0_q <= 32'd0;
    else pipeline_b1_v4141_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s317_use_e2_exclude_c2_s317 : pipeline_b1_v4141_g0_q);
    if (!rst_n) pipeline_b1_v4142_g0_q <= 32'd0;
    else pipeline_b1_v4142_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s318_use_e2_exclude_c2_s318 : pipeline_b1_v4142_g0_q);
    if (!rst_n) pipeline_b1_v4143_g0_q <= 32'd0;
    else pipeline_b1_v4143_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s319_use_e2_exclude_c2_s319 : pipeline_b1_v4143_g0_q);
    if (!rst_n) pipeline_b1_v4144_g0_q <= 2'd0;
    else pipeline_b1_v4144_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s300_use_e2_exclude_c2_s300 : pipeline_b1_v4144_g0_q);
    if (!rst_n) pipeline_b1_v4145_g0_q <= 32'd0;
    else pipeline_b1_v4145_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s301_use_e2_exclude_c2_s301 : pipeline_b1_v4145_g0_q);
    if (!rst_n) pipeline_b1_v4146_g0_q <= 32'd0;
    else pipeline_b1_v4146_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s302_use_e2_exclude_c2_s302 : pipeline_b1_v4146_g0_q);
    if (!rst_n) pipeline_b1_v4147_g0_q <= 32'd0;
    else pipeline_b1_v4147_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s303_use_e2_exclude_c2_s303 : pipeline_b1_v4147_g0_q);
    if (!rst_n) pipeline_b1_v4148_g0_q <= 32'd0;
    else pipeline_b1_v4148_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s304_use_e2_exclude_c2_s304 : pipeline_b1_v4148_g0_q);
    if (!rst_n) pipeline_b1_v4149_g0_q <= 32'd0;
    else pipeline_b1_v4149_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s305_use_e2_exclude_c2_s305 : pipeline_b1_v4149_g0_q);
    if (!rst_n) pipeline_b1_v4150_g0_q <= 32'd0;
    else pipeline_b1_v4150_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s306_use_e2_exclude_c2_s306 : pipeline_b1_v4150_g0_q);
    if (!rst_n) pipeline_b1_v4151_g0_q <= 32'd0;
    else pipeline_b1_v4151_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s307_use_e2_exclude_c2_s307 : pipeline_b1_v4151_g0_q);
    if (!rst_n) pipeline_b1_v4152_g0_q <= 32'd0;
    else pipeline_b1_v4152_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s308_use_e2_exclude_c2_s308 : pipeline_b1_v4152_g0_q);
    if (!rst_n) pipeline_b1_v4153_g0_q <= 32'd0;
    else pipeline_b1_v4153_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s309_use_e2_exclude_c2_s309 : pipeline_b1_v4153_g0_q);
    if (!rst_n) pipeline_b1_v4154_g0_q <= 32'd0;
    else pipeline_b1_v4154_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s102_use_e1_exclude_c1_s102 : pipeline_b1_v4154_g0_q);
    if (!rst_n) pipeline_b1_v4155_g0_q <= 32'd0;
    else pipeline_b1_v4155_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s76_use_e1_exclude_c1_s76 : pipeline_b1_v4155_g0_q);
    if (!rst_n) pipeline_b1_v4156_g0_q <= 32'd0;
    else pipeline_b1_v4156_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s81_use_e1_exclude_c1_s81 : pipeline_b1_v4156_g0_q);
    if (!rst_n) pipeline_b1_v4157_g0_q <= 32'd0;
    else pipeline_b1_v4157_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s82_use_e1_exclude_c1_s82 : pipeline_b1_v4157_g0_q);
    if (!rst_n) pipeline_b1_v4158_g0_q <= 32'd0;
    else pipeline_b1_v4158_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s108_use_e1_exclude_c1_s108 : pipeline_b1_v4158_g0_q);
    if (!rst_n) pipeline_b1_v4159_g0_q <= 32'd0;
    else pipeline_b1_v4159_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s68_use_e1_exclude_c1_s68 : pipeline_b1_v4159_g0_q);
    if (!rst_n) pipeline_b1_v4160_g0_q <= 32'd0;
    else pipeline_b1_v4160_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s161_use_e1_exclude_c1_s161 : pipeline_b1_v4160_g0_q);
    if (!rst_n) pipeline_b1_v4161_g0_q <= 32'd0;
    else pipeline_b1_v4161_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s210_use_e1_exclude_c1_s210 : pipeline_b1_v4161_g0_q);
    if (!rst_n) pipeline_b1_v4162_g0_q <= 2'd0;
    else pipeline_b1_v4162_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s310_use_e2_exclude_c2_s310 : pipeline_b1_v4162_g0_q);
    if (!rst_n) pipeline_b1_v4163_g0_q <= 2'd0;
    else pipeline_b1_v4163_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s128_use_e2_exclude_c2_s128 : pipeline_b1_v4163_g0_q);
    if (!rst_n) pipeline_b1_v4164_g0_q <= 32'd0;
    else pipeline_b1_v4164_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s127_use_e2_exclude_c2_s127 : pipeline_b1_v4164_g0_q);
    if (!rst_n) pipeline_b1_v4165_g0_q <= 32'd0;
    else pipeline_b1_v4165_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s126_use_e2_exclude_c2_s126 : pipeline_b1_v4165_g0_q);
    if (!rst_n) pipeline_b1_v4166_g0_q <= 32'd0;
    else pipeline_b1_v4166_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s125_use_e2_exclude_c2_s125 : pipeline_b1_v4166_g0_q);
    if (!rst_n) pipeline_b1_v4167_g0_q <= 32'd0;
    else pipeline_b1_v4167_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s124_use_e2_exclude_c2_s124 : pipeline_b1_v4167_g0_q);
    if (!rst_n) pipeline_b1_v4168_g0_q <= 32'd0;
    else pipeline_b1_v4168_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s123_use_e2_exclude_c2_s123 : pipeline_b1_v4168_g0_q);
    if (!rst_n) pipeline_b1_v4169_g0_q <= 32'd0;
    else pipeline_b1_v4169_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s122_use_e2_exclude_c2_s122 : pipeline_b1_v4169_g0_q);
    if (!rst_n) pipeline_b1_v4170_g0_q <= 32'd0;
    else pipeline_b1_v4170_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s121_use_e2_exclude_c2_s121 : pipeline_b1_v4170_g0_q);
    if (!rst_n) pipeline_b1_v4171_g0_q <= 32'd0;
    else pipeline_b1_v4171_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s120_use_e2_exclude_c2_s120 : pipeline_b1_v4171_g0_q);
    if (!rst_n) pipeline_b1_v4172_g0_q <= 32'd0;
    else pipeline_b1_v4172_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s119_use_e2_exclude_c2_s119 : pipeline_b1_v4172_g0_q);
    if (!rst_n) pipeline_b1_v4173_g0_q <= 2'd0;
    else pipeline_b1_v4173_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s118_use_e2_exclude_c2_s118 : pipeline_b1_v4173_g0_q);
    if (!rst_n) pipeline_b1_v4174_g0_q <= 32'd0;
    else pipeline_b1_v4174_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s98_use_e2_exclude_c2_s98 : pipeline_b1_v4174_g0_q);
    if (!rst_n) pipeline_b1_v4175_g0_q <= 32'd0;
    else pipeline_b1_v4175_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s99_use_e2_exclude_c2_s99 : pipeline_b1_v4175_g0_q);
    if (!rst_n) pipeline_b1_v4176_g0_q <= 32'd0;
    else pipeline_b1_v4176_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s100_use_e2_exclude_c2_s100 : pipeline_b1_v4176_g0_q);
    if (!rst_n) pipeline_b1_v4177_g0_q <= 32'd0;
    else pipeline_b1_v4177_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s101_use_e2_exclude_c2_s101 : pipeline_b1_v4177_g0_q);
    if (!rst_n) pipeline_b1_v4178_g0_q <= 32'd0;
    else pipeline_b1_v4178_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s102_use_e2_exclude_c2_s102 : pipeline_b1_v4178_g0_q);
    if (!rst_n) pipeline_b1_v4179_g0_q <= 32'd0;
    else pipeline_b1_v4179_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s103_use_e2_exclude_c2_s103 : pipeline_b1_v4179_g0_q);
    if (!rst_n) pipeline_b1_v4180_g0_q <= 32'd0;
    else pipeline_b1_v4180_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s104_use_e2_exclude_c2_s104 : pipeline_b1_v4180_g0_q);
    if (!rst_n) pipeline_b1_v4181_g0_q <= 32'd0;
    else pipeline_b1_v4181_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s105_use_e2_exclude_c2_s105 : pipeline_b1_v4181_g0_q);
    if (!rst_n) pipeline_b1_v4182_g0_q <= 32'd0;
    else pipeline_b1_v4182_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s106_use_e2_exclude_c2_s106 : pipeline_b1_v4182_g0_q);
    if (!rst_n) pipeline_b1_v4183_g0_q <= 2'd0;
    else pipeline_b1_v4183_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s117_use_e2_exclude_c2_s117 : pipeline_b1_v4183_g0_q);
    if (!rst_n) pipeline_b1_v4184_g0_q <= 32'd0;
    else pipeline_b1_v4184_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s115_use_e2_exclude_c2_s115 : pipeline_b1_v4184_g0_q);
    if (!rst_n) pipeline_b1_v4185_g0_q <= 32'd0;
    else pipeline_b1_v4185_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s114_use_e2_exclude_c2_s114 : pipeline_b1_v4185_g0_q);
    if (!rst_n) pipeline_b1_v4186_g0_q <= 32'd0;
    else pipeline_b1_v4186_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s113_use_e2_exclude_c2_s113 : pipeline_b1_v4186_g0_q);
    if (!rst_n) pipeline_b1_v4187_g0_q <= 32'd0;
    else pipeline_b1_v4187_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s112_use_e2_exclude_c2_s112 : pipeline_b1_v4187_g0_q);
    if (!rst_n) pipeline_b1_v4188_g0_q <= 32'd0;
    else pipeline_b1_v4188_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s111_use_e2_exclude_c2_s111 : pipeline_b1_v4188_g0_q);
    if (!rst_n) pipeline_b1_v4189_g0_q <= 32'd0;
    else pipeline_b1_v4189_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s110_use_e2_exclude_c2_s110 : pipeline_b1_v4189_g0_q);
    if (!rst_n) pipeline_b1_v4190_g0_q <= 32'd0;
    else pipeline_b1_v4190_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s109_use_e2_exclude_c2_s109 : pipeline_b1_v4190_g0_q);
    if (!rst_n) pipeline_b1_v4191_g0_q <= 32'd0;
    else pipeline_b1_v4191_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s108_use_e2_exclude_c2_s108 : pipeline_b1_v4191_g0_q);
    if (!rst_n) pipeline_b1_v4192_g0_q <= 32'd0;
    else pipeline_b1_v4192_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s107_use_e2_exclude_c2_s107 : pipeline_b1_v4192_g0_q);
    if (!rst_n) pipeline_b1_v4193_g0_q <= 32'd0;
    else pipeline_b1_v4193_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s190_use_e1_exclude_c1_s190 : pipeline_b1_v4193_g0_q);
    if (!rst_n) pipeline_b1_v4194_g0_q <= 1'd0;
    else pipeline_b1_v4194_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s258_use_e2_exclude_c2_s258 : pipeline_b1_v4194_g0_q);
    if (!rst_n) pipeline_b1_v4195_g0_q <= 9'd0;
    else pipeline_b1_v4195_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s250_use_e2_exclude_c2_s250 : pipeline_b1_v4195_g0_q);
    if (!rst_n) pipeline_b1_v4196_g0_q <= 12'd0;
    else pipeline_b1_v4196_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s213_use_e2_exclude_c2_s213 : pipeline_b1_v4196_g0_q);
    if (!rst_n) pipeline_b1_v4197_g0_q <= 16'd0;
    else pipeline_b1_v4197_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s233_use_e2_exclude_c2_s233 : pipeline_b1_v4197_g0_q);
    if (!rst_n) pipeline_b1_v4198_g0_q <= 16'd0;
    else pipeline_b1_v4198_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s231_use_e2_exclude_c2_s231 : pipeline_b1_v4198_g0_q);
    if (!rst_n) pipeline_b1_v4199_g0_q <= 32'd0;
    else pipeline_b1_v4199_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s214_use_e2_exclude_c2_s214 : pipeline_b1_v4199_g0_q);
    if (!rst_n) pipeline_b1_v4200_g0_q <= 16'd0;
    else pipeline_b1_v4200_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s212_use_e2_exclude_c2_s212 : pipeline_b1_v4200_g0_q);
    if (!rst_n) pipeline_b1_v4201_g0_q <= 32'd0;
    else pipeline_b1_v4201_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s216_use_e2_exclude_c2_s216 : pipeline_b1_v4201_g0_q);
    if (!rst_n) pipeline_b1_v4202_g0_q <= 16'd0;
    else pipeline_b1_v4202_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s215_use_e2_exclude_c2_s215 : pipeline_b1_v4202_g0_q);
    if (!rst_n) pipeline_b1_v4203_g0_q <= 32'd0;
    else pipeline_b1_v4203_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s281_use_e2_exclude_c2_s281 : pipeline_b1_v4203_g0_q);
    if (!rst_n) pipeline_b1_v4204_g0_q <= 32'd0;
    else pipeline_b1_v4204_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s282_use_e2_exclude_c2_s282 : pipeline_b1_v4204_g0_q);
    if (!rst_n) pipeline_b1_v4205_g0_q <= 32'd0;
    else pipeline_b1_v4205_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s283_use_e2_exclude_c2_s283 : pipeline_b1_v4205_g0_q);
    if (!rst_n) pipeline_b1_v4206_g0_q <= 32'd0;
    else pipeline_b1_v4206_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s284_use_e2_exclude_c2_s284 : pipeline_b1_v4206_g0_q);
    if (!rst_n) pipeline_b1_v4207_g0_q <= 32'd0;
    else pipeline_b1_v4207_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s285_use_e2_exclude_c2_s285 : pipeline_b1_v4207_g0_q);
    if (!rst_n) pipeline_b1_v4208_g0_q <= 3'd6;
    else pipeline_b1_v4208_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s275_use_e1_exclude_c1_s275 : pipeline_b1_v4208_g0_q);
    if (!rst_n) pipeline_b1_v4209_g0_q <= 1'd0;
    else pipeline_b1_v4209_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s13_use_e1_exclude_c1_s13 : pipeline_b1_v4209_g0_q);
    if (!rst_n) pipeline_b1_v4210_g0_q <= 1'd0;
    else pipeline_b1_v4210_g0_q <= (blk48000001_r0_c3_selected ? direct_out_b48000001_c3_s50_use_e3_exclude_c3_s50 : pipeline_b1_v4210_g0_q);
    if (!rst_n) pipeline_b1_v4211_g0_q <= 32'd0;
    else pipeline_b1_v4211_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s286_use_e2_exclude_c2_s286 : pipeline_b1_v4211_g0_q);
    if (!rst_n) pipeline_b1_v4212_g0_q <= 32'd0;
    else pipeline_b1_v4212_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s298_use_e2_exclude_c2_s298 : pipeline_b1_v4212_g0_q);
    if (!rst_n) pipeline_b1_v4213_g0_q <= 1'd0;
    else pipeline_b1_v4213_g0_q <= (blk48000001_r0_c3_selected ? direct_out_b48000001_c3_s51_use_e3_exclude_c3_s51 : pipeline_b1_v4213_g0_q);
    if (!rst_n) pipeline_b1_v4214_g0_q <= 1'd0;
    else pipeline_b1_v4214_g0_q <= (blk48000001_r0_c3_selected ? direct_out_b48000001_c3_s52_use_e3_exclude_c3_s52 : pipeline_b1_v4214_g0_q);
    if (!rst_n) pipeline_b1_v4215_g0_q <= 3'd6;
    else pipeline_b1_v4215_g0_q <= (blk48000001_r0_c3_selected ? direct_out_b48000001_c3_s53_use_e3_exclude_c3_s53 : pipeline_b1_v4215_g0_q);
    if (!rst_n) pipeline_b1_v4216_g0_q <= 1'd1;
    else pipeline_b1_v4216_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s129_use_e2_exclude_c2_s129 : pipeline_b1_v4216_g0_q);
    if (!rst_n) pipeline_b1_v4217_g0_q <= 3'd0;
    else pipeline_b1_v4217_g0_q <= (blk48000001_r0_c1_selected ? direct_out_b48000001_c1_s274_use_e1_exclude_c1_s274 : pipeline_b1_v4217_g0_q);
    if (!rst_n) pipeline_b1_v4218_g0_q <= 32'd0;
    else pipeline_b1_v4218_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s287_use_e2_exclude_c2_s287 : pipeline_b1_v4218_g0_q);
    if (!rst_n) pipeline_b1_v4219_g0_q <= 32'd0;
    else pipeline_b1_v4219_g0_q <= (blk48000001_r0_c2_selected ? direct_out_b48000001_c2_s208_use_e2_exclude_c2_s208 : pipeline_b1_v4219_g0_q);
    pipeline_b1_v4361_g0_q <= (stream_capture_b1_c1_p0_write ? blk48000001_write_1_1_4361_data : pipeline_b1_v4361_g0_q);
    pipeline_b1_v4362_g0_q <= (stream_capture_b1_c1_p0_write ? blk48000001_write_1_1_4362_data : pipeline_b1_v4362_g0_q);
    pipeline_b1_v4363_g0_q <= (stream_capture_b1_c1_p0_write ? blk48000001_write_1_1_4363_data : pipeline_b1_v4363_g0_q);
    pipeline_b1_v4364_g0_q <= (stream_capture_b1_c1_p0_write ? blk48000001_write_1_1_4364_data : pipeline_b1_v4364_g0_q);
    pipeline_b1_v4365_g0_q <= (stream_capture_b1_c1_p0_write ? blk48000001_write_1_1_4365_data : pipeline_b1_v4365_g0_q);
    pipeline_b1_v4366_g0_q <= (stream_capture_b1_c1_p0_write ? blk48000001_write_1_1_4366_data : pipeline_b1_v4366_g0_q);
    pipeline_b1_v4367_g0_q <= (stream_capture_b1_c1_p0_write ? blk48000001_write_1_1_4367_data : pipeline_b1_v4367_g0_q);
    pipeline_b1_v4368_g0_q <= (stream_capture_b1_c1_p0_write ? blk48000001_write_1_1_4368_data : pipeline_b1_v4368_g0_q);
    pipeline_b1_v4369_g0_q <= (stream_capture_b1_c1_p0_write ? blk48000001_write_1_1_4369_data : pipeline_b1_v4369_g0_q);
    pipeline_b1_v4370_g0_q <= (stream_capture_b1_c1_p5_write ? blk48000001_write_1_1_4370_data : pipeline_b1_v4370_g0_q);
    pipeline_b1_v4371_g0_q <= (stream_capture_b1_c1_p5_write ? blk48000001_write_1_1_4371_data : pipeline_b1_v4371_g0_q);
    pipeline_b1_v4372_g0_q <= (stream_capture_b1_c1_p5_write ? blk48000001_write_1_1_4372_data : pipeline_b1_v4372_g0_q);
    pipeline_b1_v4373_g0_q <= (stream_capture_b1_c1_p5_write ? blk48000001_write_1_1_4373_data : pipeline_b1_v4373_g0_q);
    pipeline_b1_v4374_g0_q <= (stream_capture_b1_c1_p5_write ? blk48000001_write_1_1_4374_data : pipeline_b1_v4374_g0_q);
    pipeline_b1_v4375_g0_q <= (stream_capture_b1_c1_p5_write ? blk48000001_write_1_1_4375_data : pipeline_b1_v4375_g0_q);
    pipeline_b1_v4376_g0_q <= (stream_capture_b1_c1_p5_write ? blk48000001_write_1_1_4376_data : pipeline_b1_v4376_g0_q);
    pipeline_b1_v4399_g0_q <= (blk48000001_c1_execute ? direct_out_b48000001_c1_s22_use_e1_exclude_c1_s22 : pipeline_b1_v4399_g0_q);
    pipeline_b1_v4423_g0_q <= (stream_capture_b1_c1_p5_write ? blk48000001_write_1_1_4423_data : pipeline_b1_v4423_g0_q);
    pipeline_b1_v4554_g0_q <= (stream_capture_b1_c1_p0_write ? blk48000001_write_1_1_4554_data : pipeline_b1_v4554_g0_q);
end

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk48000001_entry_prepare_c0 & lreg_b48000001_c0_s0_0_read_capture_b1_c0_s0_row_read_e0_age0_pending))) begin
    if (siderix_stream_config == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned((|stream_pin_endpoint5_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned((|stream_pin_endpoint5_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk48000001_entry_prepare_c0 & lreg_b48000001_c0_s6_6_read_capture_b1_c0_s6_row_read_e0_age0_pending))) begin
    if (siderix_stream_eth_rx == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_eth_rx, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_eth_rx, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk48000001_commit[1] & direct_out_b48000001_c1_s14_use_e1_exclude_c1_s14))) begin
    if (siderix_stream_cp == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_cp, $unsigned(1'd1), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_cp, $unsigned(1'd1), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk48000001_commit[1] & direct_out_b48000001_c1_s12_use_e1_exclude_c1_s12))) begin
    if (siderix_stream_ps_rx == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ps_rx, $unsigned(stream_capture_b1_c1_p1_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ps_rx, $unsigned(stream_capture_b1_c1_p1_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk48000001_commit[1] & direct_out_b48000001_c1_s17_use_e1_exclude_c1_s17))) begin
    if (siderix_stream_dl1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_dl1, $unsigned(1'd1), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_dl1, $unsigned(1'd1), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk48000001_commit[1] & direct_out_b48000001_c1_s26_use_e1_exclude_c1_s26))) begin
    if (siderix_stream_dl0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_dl0, $unsigned(1'd1), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_dl0, $unsigned(1'd1), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk48000001_r0_live) begin
        end
    end
end

always @(posedge clk) begin
    if (blk48000001_entry_prepare_c0) lreg_b48000001_c0_s0_0[capture_b1_c0_s0_enable_source_allocated] <= direct_out_b48000001_c0_s0_use_e0_exclude_c0_s0;
    if (blk48000001_entry_prepare_c0) lreg_b48000001_c0_s1_1[capture_b1_c0_s1_enable_source_allocated] <= direct_out_b48000001_c0_s1_use_e0_exclude_c0_s1;
    if (blk48000001_entry_prepare_c0) lreg_b48000001_c0_s2_2[capture_b1_c0_s2_enable_source_allocated] <= lreg_b48000001_c0_s1_1_read_capture_b1_c0_s1_row_read_e0_age0_pending_r0;
    if (blk48000001_entry_prepare_c0) lreg_b48000001_c0_s3_3[capture_b1_c0_s3_enable_source_allocated] <= direct_out_b48000001_c0_s3_use_e0_exclude_c0_s3;
    if (blk48000001_entry_prepare_c0) lreg_b48000001_c0_s4_4[capture_b1_c0_s4_enable_source_allocated] <= direct_out_b48000001_c0_s4_use_e0_exclude_c0_s4;
    if (blk48000001_entry_prepare_c0) lreg_b48000001_c0_s5_5[capture_b1_c0_s5_enable_source_allocated] <= direct_out_b48000001_c0_s5_use_e0_exclude_c0_s5;
    if (blk48000001_entry_prepare_c0) lreg_b48000001_c0_s6_6[capture_b1_c0_s6_enable_source_allocated] <= direct_out_b48000001_c0_s6_use_e0_exclude_c0_s6;
    if (blk48000001_entry_prepare_c0) lreg_b48000001_c0_s7_7[capture_b1_c0_s7_enable_source_allocated] <= direct_out_b48000001_c0_s7_use_e0_exclude_c0_s7;
    if (blk48000001_entry_prepare_c0) lreg_b48000001_c0_s8_8[capture_b1_c0_s8_enable_source_allocated] <= lreg_b48000001_c0_s7_7_read_capture_b1_c0_s7_row_read_e0_age0_pending_r0;
    if (blk48000001_entry_prepare_c0) lreg_b48000001_c0_s9_9[capture_b1_c0_s9_enable_source_allocated] <= direct_out_b48000001_c0_s9_use_e0_exclude_c0_s9;
    if (capture_b1_c1_s39_enable_source_issue) lreg_b48000001_c1_s39_39 <= pipeline_b1_v4183_g0_read_e1_w2u;
    if (capture_b1_c1_s42_enable_source_issue) lreg_b48000001_c1_s42_42 <= direct_out_b48000001_c1_s42_use_e1_exclude_c1_s42;
    if (capture_b1_c1_s44_enable_source_issue) lreg_b48000001_c1_s44_44 <= direct_out_b48000001_c1_s44_use_e1_exclude_c1_s44;
    if (capture_b1_c1_s47_enable_source_issue) lreg_b48000001_c1_s47_47 <= direct_out_b48000001_c1_s47_use_e1_exclude_c1_s47;
    if (capture_b1_c1_s48_enable_source_issue) lreg_b48000001_c1_s48_48 <= direct_out_b48000001_c1_s48_use_e1_exclude_c1_s48;
    if (capture_b1_c1_s49_enable_source_issue) lreg_b48000001_c1_s49_49 <= direct_out_b48000001_c1_s49_use_e1_exclude_c1_s49;
    if (capture_b1_c1_s50_enable_source_issue) lreg_b48000001_c1_s50_50 <= direct_out_b48000001_c1_s50_use_e1_exclude_c1_s50;
    if (capture_b1_c1_s51_enable_source_issue) lreg_b48000001_c1_s51_51 <= direct_out_b48000001_c1_s51_use_e1_exclude_c1_s51;
    if (capture_b1_c1_s63_enable_source_issue) lreg_b48000001_c1_s63_63 <= direct_out_b48000001_c1_s63_use_e1_exclude_c1_s63;
    if (capture_b1_c1_s65_enable_source_issue) lreg_b48000001_c1_s65_65 <= direct_out_b48000001_c1_s65_use_e1_exclude_c1_s65;
    if (capture_b1_c1_s66_enable_source_issue) lreg_b48000001_c1_s66_66 <= direct_out_b48000001_c1_s66_use_e1_exclude_c1_s66;
    if (capture_b1_c1_s67_enable_source_issue) lreg_b48000001_c1_s67_67 <= direct_out_b48000001_c1_s67_use_e1_exclude_c1_s67;
    if (capture_b1_c1_s68_enable_source_issue) lreg_b48000001_c1_s68_68 <= direct_out_b48000001_c1_s68_use_e1_exclude_c1_s68;
    if (capture_b1_c1_s74_enable_source_issue) lreg_b48000001_c1_s74_74 <= direct_out_b48000001_c1_s72_use_e1_exclude_c1_s72;
    if (capture_b1_c1_s75_enable_source_issue) lreg_b48000001_c1_s75_75 <= direct_out_b48000001_c1_s73_use_e1_exclude_c1_s73;
    if (capture_b1_c1_s76_enable_source_issue) lreg_b48000001_c1_s76_76 <= direct_out_b48000001_c1_s76_use_e1_exclude_c1_s76;
    if (capture_b1_c1_s81_enable_source_issue) lreg_b48000001_c1_s81_81 <= direct_out_b48000001_c1_s81_use_e1_exclude_c1_s81;
    if (capture_b1_c1_s82_enable_source_issue) lreg_b48000001_c1_s82_82 <= direct_out_b48000001_c1_s82_use_e1_exclude_c1_s82;
    if (capture_b1_c1_s102_enable_source_issue) lreg_b48000001_c1_s102_102 <= direct_out_b48000001_c1_s102_use_e1_exclude_c1_s102;
    if (capture_b1_c1_s106_enable_source_issue) lreg_b48000001_c1_s106_106 <= direct_out_b48000001_c1_s94_use_e1_exclude_c1_s94;
    if (capture_b1_c1_s107_enable_source_issue) lreg_b48000001_c1_s107_107 <= direct_out_b48000001_c1_s95_use_e1_exclude_c1_s95;
    if (capture_b1_c1_s108_enable_source_issue) lreg_b48000001_c1_s108_108 <= direct_out_b48000001_c1_s108_use_e1_exclude_c1_s108;
    if (capture_b1_c1_s120_enable_source_issue) lreg_b48000001_c1_s120_120 <= direct_out_b48000001_c1_s119_use_e1_exclude_c1_s119;
    if (capture_b1_c1_s121_enable_source_issue) lreg_b48000001_c1_s121_121 <= direct_out_b48000001_c1_s101_use_e1_exclude_c1_s101;
    if (capture_b1_c1_s131_enable_source_issue) lreg_b48000001_c1_s131_131 <= direct_out_b48000001_c1_s131_use_e1_exclude_c1_s131;
    if (capture_b1_c1_s145_enable_source_issue) lreg_b48000001_c1_s145_145 <= direct_out_b48000001_c1_s135_use_e1_exclude_c1_s135;
    if (capture_b1_c1_s146_enable_source_issue) lreg_b48000001_c1_s146_146 <= direct_out_b48000001_c1_s136_use_e1_exclude_c1_s136;
    if (capture_b1_c1_s147_enable_source_issue) lreg_b48000001_c1_s147_147 <= direct_out_b48000001_c1_s141_use_e1_exclude_c1_s141;
    if (capture_b1_c1_s148_enable_source_issue) lreg_b48000001_c1_s148_148 <= direct_out_b48000001_c1_s142_use_e1_exclude_c1_s142;
    if (capture_b1_c1_s158_enable_source_issue) lreg_b48000001_c1_s158_158 <= direct_out_b48000001_c1_s158_use_e1_exclude_c1_s158;
    if (capture_b1_c1_s159_enable_source_issue) lreg_b48000001_c1_s159_159 <= direct_out_b48000001_c1_s143_use_e1_exclude_c1_s143;
    if (capture_b1_c1_s160_enable_source_issue) lreg_b48000001_c1_s160_160 <= direct_out_b48000001_c1_s144_use_e1_exclude_c1_s144;
    if (capture_b1_c1_s161_enable_source_issue) lreg_b48000001_c1_s161_161 <= direct_out_b48000001_c1_s161_use_e1_exclude_c1_s161;
    if (capture_b1_c1_s171_enable_source_issue) lreg_b48000001_c1_s171_171 <= pipeline_b1_v4134_g0_read_e1_w16s;
    if (capture_b1_c1_s180_enable_source_issue) lreg_b48000001_c1_s180_180 <= direct_out_b48000001_c1_s172_use_e1_exclude_c1_s172;
    if (capture_b1_c1_s182_enable_source_issue) lreg_b48000001_c1_s182_182 <= direct_out_b48000001_c1_s181_use_e1_exclude_c1_s181;
    if (capture_b1_c1_s186_enable_source_issue) lreg_b48000001_c1_s186_186 <= direct_out_b48000001_c1_s183_use_e1_exclude_c1_s183;
    if (capture_b1_c1_s187_enable_source_issue) lreg_b48000001_c1_s187_187 <= direct_out_b48000001_c1_s184_use_e1_exclude_c1_s184;
    if (capture_b1_c1_s189_enable_source_issue) lreg_b48000001_c1_s189_189 <= direct_out_b48000001_c1_s188_use_e1_exclude_c1_s188;
    if (capture_b1_c1_s190_enable_source_issue) lreg_b48000001_c1_s190_190 <= direct_out_b48000001_c1_s190_use_e1_exclude_c1_s190;
    if (capture_b1_c1_s191_enable_source_issue) lreg_b48000001_c1_s191_191 <= direct_out_b48000001_c1_s167_use_e1_exclude_c1_s167;
    if (capture_b1_c1_s194_enable_source_issue) lreg_b48000001_c1_s194_194 <= direct_out_b48000001_c1_s194_use_e1_exclude_c1_s194;
    if (capture_b1_c1_s196_enable_source_issue) lreg_b48000001_c1_s196_196 <= direct_out_b48000001_c1_s196_use_e1_exclude_c1_s196;
    if (capture_b1_c1_s197_enable_source_issue) lreg_b48000001_c1_s197_197 <= direct_out_b48000001_c1_s197_use_e1_exclude_c1_s197;
    if (capture_b1_c1_s199_enable_source_issue) lreg_b48000001_c1_s199_199 <= direct_out_b48000001_c1_s199_use_e1_exclude_c1_s199;
    if (capture_b1_c1_s202_enable_source_issue) lreg_b48000001_c1_s202_202 <= direct_out_b48000001_c1_s202_use_e1_exclude_c1_s202;
    if (capture_b1_c1_s203_enable_source_issue) lreg_b48000001_c1_s203_203 <= direct_out_b48000001_c1_s203_use_e1_exclude_c1_s203;
    if (capture_b1_c1_s204_enable_source_issue) lreg_b48000001_c1_s204_204 <= direct_out_b48000001_c1_s204_use_e1_exclude_c1_s204;
    if (capture_b1_c1_s205_enable_source_issue) lreg_b48000001_c1_s205_205 <= direct_out_b48000001_c1_s205_use_e1_exclude_c1_s205;
    if (capture_b1_c1_s206_enable_source_issue) lreg_b48000001_c1_s206_206 <= direct_out_b48000001_c1_s206_use_e1_exclude_c1_s206;
    if (capture_b1_c1_s210_enable_source_issue) lreg_b48000001_c1_s210_210 <= direct_out_b48000001_c1_s210_use_e1_exclude_c1_s210;
    if (capture_b1_c1_s213_enable_source_issue) lreg_b48000001_c1_s213_213 <= direct_out_b48000001_c1_s213_use_e1_exclude_c1_s213;
    if (capture_b1_c1_s214_enable_source_issue) lreg_b48000001_c1_s214_214 <= direct_out_b48000001_c1_s214_use_e1_exclude_c1_s214;
    if (capture_b1_c1_s215_enable_source_issue) lreg_b48000001_c1_s215_215 <= direct_out_b48000001_c1_s215_use_e1_exclude_c1_s215;
    if (capture_b1_c1_s216_enable_source_issue) lreg_b48000001_c1_s216_216 <= direct_out_b48000001_c1_s216_use_e1_exclude_c1_s216;
    if (capture_b1_c1_s217_enable_source_issue) lreg_b48000001_c1_s217_217 <= direct_out_b48000001_c1_s217_use_e1_exclude_c1_s217;
    if (capture_b1_c1_s218_enable_source_issue) lreg_b48000001_c1_s218_218 <= direct_out_b48000001_c1_s218_use_e1_exclude_c1_s218;
    if (capture_b1_c1_s219_enable_source_issue) lreg_b48000001_c1_s219_219 <= direct_out_b48000001_c1_s219_use_e1_exclude_c1_s219;
    if (capture_b1_c1_s220_enable_source_issue) lreg_b48000001_c1_s220_220 <= direct_out_b48000001_c1_s220_use_e1_exclude_c1_s220;
    if (capture_b1_c1_s221_enable_source_issue) lreg_b48000001_c1_s221_221 <= direct_out_b48000001_c1_s221_use_e1_exclude_c1_s221;
    if (capture_b1_c1_s222_enable_source_issue) lreg_b48000001_c1_s222_222 <= direct_out_b48000001_c1_s222_use_e1_exclude_c1_s222;
    if (capture_b1_c1_s223_enable_source_issue) lreg_b48000001_c1_s223_223 <= direct_out_b48000001_c1_s223_use_e1_exclude_c1_s223;
    if (capture_b1_c1_s224_enable_source_issue) lreg_b48000001_c1_s224_224 <= direct_out_b48000001_c1_s224_use_e1_exclude_c1_s224;
    if (capture_b1_c1_s225_enable_source_issue) lreg_b48000001_c1_s225_225 <= direct_out_b48000001_c1_s225_use_e1_exclude_c1_s225;
    if (capture_b1_c1_s226_enable_source_issue) lreg_b48000001_c1_s226_226 <= direct_out_b48000001_c1_s226_use_e1_exclude_c1_s226;
    if (capture_b1_c1_s227_enable_source_issue) lreg_b48000001_c1_s227_227 <= direct_out_b48000001_c1_s227_use_e1_exclude_c1_s227;
    if (capture_b1_c1_s228_enable_source_issue) lreg_b48000001_c1_s228_228 <= direct_out_b48000001_c1_s228_use_e1_exclude_c1_s228;
    if (capture_b1_c1_s229_enable_source_issue) lreg_b48000001_c1_s229_229 <= direct_out_b48000001_c1_s229_use_e1_exclude_c1_s229;
    if (capture_b1_c1_s230_enable_source_issue) lreg_b48000001_c1_s230_230 <= direct_out_b48000001_c1_s230_use_e1_exclude_c1_s230;
    if (capture_b1_c1_s231_enable_source_issue) lreg_b48000001_c1_s231_231 <= direct_out_b48000001_c1_s231_use_e1_exclude_c1_s231;
    if (capture_b1_c1_s232_enable_source_issue) lreg_b48000001_c1_s232_232 <= direct_out_b48000001_c1_s232_use_e1_exclude_c1_s232;
    if (capture_b1_c1_s233_enable_source_issue) lreg_b48000001_c1_s233_233 <= direct_out_b48000001_c1_s233_use_e1_exclude_c1_s233;
    if (capture_b1_c1_s234_enable_source_issue) lreg_b48000001_c1_s234_234 <= direct_out_b48000001_c1_s234_use_e1_exclude_c1_s234;
    if (capture_b1_c1_s235_enable_source_issue) lreg_b48000001_c1_s235_235 <= direct_out_b48000001_c1_s235_use_e1_exclude_c1_s235;
    if (capture_b1_c1_s236_enable_source_issue) lreg_b48000001_c1_s236_236 <= direct_out_b48000001_c1_s236_use_e1_exclude_c1_s236;
    if (capture_b1_c1_s237_enable_source_issue) lreg_b48000001_c1_s237_237 <= direct_out_b48000001_c1_s237_use_e1_exclude_c1_s237;
    if (capture_b1_c1_s238_enable_source_issue) lreg_b48000001_c1_s238_238 <= direct_out_b48000001_c1_s238_use_e1_exclude_c1_s238;
    if (capture_b1_c1_s239_enable_source_issue) lreg_b48000001_c1_s239_239 <= direct_out_b48000001_c1_s239_use_e1_exclude_c1_s239;
    if (capture_b1_c1_s242_enable_source_issue) lreg_b48000001_c1_s242_242 <= direct_out_b48000001_c1_s242_use_e1_exclude_c1_s242;
    if (capture_b1_c1_s243_enable_source_issue) lreg_b48000001_c1_s243_243 <= direct_out_b48000001_c1_s243_use_e1_exclude_c1_s243;
    if (capture_b1_c1_s244_enable_source_issue) lreg_b48000001_c1_s244_244 <= direct_out_b48000001_c1_s244_use_e1_exclude_c1_s244;
    if (capture_b1_c2_s69_enable_source_issue) lreg_b48000001_c2_s69_69 <= direct_out_b48000001_c2_s69_use_e2_exclude_c2_s69;
    if (capture_b1_c2_s73_enable_source_issue) lreg_b48000001_c2_s73_73 <= direct_out_b48000001_c2_s73_use_e2_exclude_c2_s73;
    if (capture_b1_c2_s78_enable_source_issue) lreg_b48000001_c2_s78_78 <= direct_out_b48000001_c2_s78_use_e2_exclude_c2_s78;
    if (capture_b1_c2_s81_enable_source_issue) lreg_b48000001_c2_s81_81 <= direct_out_b48000001_c2_s81_use_e2_exclude_c2_s81;
    if (capture_b1_c2_s82_enable_source_issue) lreg_b48000001_c2_s82_82 <= direct_out_b48000001_c2_s82_use_e2_exclude_c2_s82;
    if (capture_b1_c2_s87_enable_source_issue) lreg_b48000001_c2_s87_87 <= direct_out_b48000001_c2_s87_use_e2_exclude_c2_s87;
    if (capture_b1_c2_s116_enable_source_issue) lreg_b48000001_c2_s116_116 <= direct_out_b48000001_c2_s116_use_e2_exclude_c2_s116;
    if (capture_b1_c2_s266_enable_source_issue) lreg_b48000001_c2_s266_266 <= direct_out_b48000001_c2_s266_use_e2_exclude_c2_s266;
    if (capture_b1_c2_s267_enable_source_issue) lreg_b48000001_c2_s267_267 <= direct_out_b48000001_c2_s267_use_e2_exclude_c2_s267;
    if (capture_b1_c2_s271_enable_source_issue) lreg_b48000001_c2_s271_271 <= direct_out_b48000001_c2_s271_use_e2_exclude_c2_s271;
    if (capture_b1_c2_s278_enable_source_issue) lreg_b48000001_c2_s278_278 <= direct_out_b48000001_c2_s278_use_e2_exclude_c2_s278;
end

endmodule
