// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000011_service10_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    input [31:0] in_param_0,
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
    input [31:0] stream_pin_endpoint0_ingress0,
    input [31:0] stream_pin_endpoint0_ingress1,
    input [31:0] stream_pin_endpoint0_ingress2,
    input [31:0] stream_pin_endpoint0_ingress3,
    input [31:0] stream_pin_endpoint0_ingress4,
    input [31:0] stream_pin_endpoint0_ingress5,
    input [31:0] stream_pin_endpoint0_ingress6,
    input [31:0] stream_pin_endpoint0_ingress7,
    input [31:0] stream_pin_endpoint0_ingress8,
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
    output [31:0] stream_pin_endpoint2_field11,
    output [31:0] stream_pin_endpoint2_field12,
    output [31:0] stream_pin_endpoint2_field13,
    output [31:0] stream_pin_endpoint2_field14,
    output [31:0] stream_pin_endpoint2_field15,
    output [31:0] stream_pin_endpoint2_field16,
    output [31:0] stream_pin_endpoint2_field17,
    output [31:0] stream_pin_endpoint2_field18,
    output [31:0] stream_pin_endpoint2_field19,
    output [31:0] stream_pin_endpoint2_field20,
    output [31:0] stream_pin_endpoint2_field21,
    output [31:0] stream_pin_endpoint2_field22,
    output [31:0] stream_pin_endpoint2_field23,
    output [31:0] stream_pin_endpoint2_field24,
    output [31:0] stream_pin_endpoint2_field25,
    output [31:0] stream_pin_endpoint2_field26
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
    `endif
    `ifdef SIDERIX_OBSERVE
    string siderix_stream_tokens;
    string siderix_stream_publications;
    string siderix_stream_classified;
    `endif
    // M14 kernel interface contract:
//   param `endpoint` (in, scalar [32 bits], axilite subordinate id=`control`, offset=0x18 (stub))
//   param `tokens` (in, stream [288b, 9 field(s), 36B storage], axis, data=288b) → stream `tokens`
//   param `publications` (in, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `publications`
//   param `classified` (out, stream [864b, 27 field(s), 108B storage], axis, data=864b) → stream `classified`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

(* DONT_TOUCH = "TRUE" *)
reg scope_reset_n_q = 1'd0;
reg bank2_reset_ready_q = 1'd0;
reg [6:0] bank2_reset_cycle_q = 7'd0;
reg bank6_reset_ready_q = 1'd0;
reg [5:0] bank6_reset_cycle_q = 6'd0;
reg bank11_reset_ready_q = 1'd0;
reg [5:0] bank11_reset_cycle_q = 6'd0;
reg blk10000170_admission_first_q = 1'd1;
reg blk10000170_token_first_s0 = 1'd0;
reg blk10000170_token_first_s1 = 1'd0;
reg blk10000170_token_last_token_s0 = 1'd0;
reg blk10000170_token_last_token_s1 = 1'd0;
reg blk10000170_r0_pending_q = 1'd1;
reg blk10000002_r0_token_q = 1'd0;
reg blk10000004_r0_token_q = 1'd0;
reg blk10000008_r0_token_q = 1'd0;
reg blk10000011_r0_token_q = 1'd0;
reg blk10000015_r0_token_q = 1'd0;
reg blk10000022_r0_token_q = 1'd0;
reg blk10000023_r0_token_q = 1'd0;
reg blk10000024_r0_token_q = 1'd0;
reg blk10000025_r0_token_q = 1'd0;
reg launch_seen_q = 1'd0;
reg blk10000026_r0_token_q = 1'd0;
reg blk10000027_r0_token_q = 1'd0;
reg blk10000028_r0_token_q = 1'd0;
reg blk10000029_r0_first_q = 1'd1;
reg blk10000029_r0_token_q = 1'd0;
reg blk10000031_r0_token_q = 1'd0;
reg blk10000032_r0_token_q = 1'd0;
reg blk10000033_r0_token_q = 1'd0;
reg blk10000034_r0_token_q = 1'd0;
reg blk10000035_r0_token_q = 1'd0;
reg blk10000036_r0_token_q = 1'd0;
reg blk10000037_r0_token_q = 1'd0;
reg blk10000039_r0_token_q = 1'd0;
reg blk10000040_r0_token_q = 1'd0;
reg blk10000041_r0_token_q = 1'd0;
reg blk10000043_r0_token_q = 1'd0;
reg blk10000045_r0_token_q = 1'd0;
reg blk10000046_r0_token_q = 1'd0;
reg blk10000047_r0_token_q = 1'd0;
reg blk10000048_r0_token_q = 1'd0;
reg blk10000049_r0_token_q = 1'd0;
reg blk10000050_r0_token_q = 1'd0;
reg blk10000052_r0_token_q = 1'd0;
reg blk10000053_r0_token_q = 1'd0;
reg blk10000054_r0_token_q = 1'd0;
reg blk10000055_r0_token_q = 1'd0;
reg blk10000056_r0_token_q = 1'd0;
reg blk10000058_r0_token_q = 1'd0;
reg blk10000059_r0_token_q = 1'd0;
reg blk10000060_r0_token_q = 1'd0;
reg blk10000061_r0_token_q = 1'd0;
reg blk10000062_r0_token_q = 1'd0;
reg blk10000063_r0_token_q = 1'd0;
reg blk10000064_r0_token_q = 1'd0;
reg blk10000066_r0_token_q = 1'd0;
reg blk10000067_r0_token_q = 1'd0;
reg blk10000068_r0_token_q = 1'd0;
reg blk10000069_r0_token_q = 1'd0;
reg blk10000070_r0_token_q = 1'd0;
reg blk10000071_r0_token_q = 1'd0;
reg blk10000072_r0_token_q = 1'd0;
reg blk10000073_r0_token_q = 1'd0;
reg blk10000075_r0_token_q = 1'd0;
reg blk10000077_r0_token_q = 1'd0;
reg blk10000080_r0_token_q = 1'd0;
reg blk10000081_r0_token_q = 1'd0;
reg blk10000083_r0_token_q = 1'd0;
reg blk10000084_r0_token_q = 1'd0;
reg blk10000086_r0_token_q = 1'd0;
reg blk10000087_r0_token_q = 1'd0;
reg blk10000088_r0_token_q = 1'd0;
reg blk10000089_r0_token_q = 1'd0;
reg blk10000090_r0_token_q = 1'd0;
reg blk10000092_r0_token_q = 1'd0;
reg blk10000093_r0_token_q = 1'd0;
reg blk10000098_r0_token_q = 1'd0;
reg blk10000099_r0_token_q = 1'd0;
reg blk10000101_r0_token_q = 1'd0;
reg blk10000102_r0_token_q = 1'd0;
reg blk10000104_r0_token_q = 1'd0;
reg blk10000106_r0_token_q = 1'd0;
reg blk10000108_r0_token_q = 1'd0;
reg blk10000109_r0_token_q = 1'd0;
reg blk10000111_r0_token_q = 1'd0;
reg blk10000112_r0_token_q = 1'd0;
reg blk10000114_r0_token_q = 1'd0;
reg blk10000115_r0_token_q = 1'd0;
reg blk10000116_r0_token_q = 1'd0;
reg blk10000117_r0_token_q = 1'd0;
reg blk10000118_r0_token_q = 1'd0;
reg blk10000119_r0_token_q = 1'd0;
reg blk10000120_r0_token_q = 1'd0;
reg blk10000121_r0_token_q = 1'd0;
reg blk10000122_r0_token_q = 1'd0;
reg blk10000123_r0_token_q = 1'd0;
reg blk10000124_r0_token_q = 1'd0;
reg blk10000126_r0_token_q = 1'd0;
reg blk10000127_r0_token_q = 1'd0;
reg blk10000128_r0_token_q = 1'd0;
reg blk10000129_r0_token_q = 1'd0;
reg blk10000130_r0_token_q = 1'd0;
reg blk10000131_r0_token_q = 1'd0;
reg blk10000132_r0_token_q = 1'd0;
reg blk10000133_r0_token_q = 1'd0;
reg blk10000134_r0_token_q = 1'd0;
reg blk10000136_r0_token_q = 1'd0;
reg blk10000137_r0_token_q = 1'd0;
reg blk10000138_r0_token_q = 1'd0;
reg blk10000139_r0_token_q = 1'd0;
reg blk10000142_r0_token_q = 1'd0;
reg blk10000145_r0_token_q = 1'd0;
reg blk10000150_r0_token_q = 1'd0;
reg blk10000153_r0_token_q = 1'd0;
reg blk10000154_r0_token_q = 1'd0;
reg blk10000156_r0_token_q = 1'd0;
reg blk10000157_r0_token_q = 1'd0;
reg blk10000158_r0_token_q = 1'd0;
reg blk10000159_r0_token_q = 1'd0;
reg blk10000160_r0_token_q = 1'd0;
reg blk10000161_r0_token_q = 1'd0;
reg blk10000162_r0_token_q = 1'd0;
reg blk10000163_r0_token_q = 1'd0;
reg blk10000164_r0_token_q = 1'd0;
reg blk10000165_r0_token_q = 1'd0;
reg blk10000166_r0_token_q = 1'd0;
reg blk10000167_r0_token_q = 1'd0;
reg blk10000168_r0_token_q = 1'd0;
reg blk10000169_r0_token_q = 1'd0;
reg blk10000170_r0_token_q = 1'd0;
reg [1:0] blk10000170_valid_q = 2'd0;
reg blk10000170_phase_q = 1'd0;
reg [1:0] input_home_p0_count = 2'd0;
reg [31:0] input_home_p0_f0_r0 = 32'd0;
reg [31:0] input_home_p0_f0_r1 = 32'd0;
reg [31:0] input_home_p0_f1_r0 = 32'd0;
reg [31:0] input_home_p0_f1_r1 = 32'd0;
reg [31:0] input_home_p0_f2_r0 = 32'd0;
reg [31:0] input_home_p0_f2_r1 = 32'd0;
reg [31:0] input_home_p0_f3_r0 = 32'd0;
reg [31:0] input_home_p0_f3_r1 = 32'd0;
reg [31:0] input_home_p0_f4_r0 = 32'd0;
reg [31:0] input_home_p0_f4_r1 = 32'd0;
reg [31:0] input_home_p0_f5_r0 = 32'd0;
reg [31:0] input_home_p0_f5_r1 = 32'd0;
reg [31:0] input_home_p0_f6_r0 = 32'd0;
reg [31:0] input_home_p0_f6_r1 = 32'd0;
reg [31:0] input_home_p0_f7_r0 = 32'd0;
reg [31:0] input_home_p0_f7_r1 = 32'd0;
reg [31:0] input_home_p0_f8_r0 = 32'd0;
reg [31:0] input_home_p0_f8_r1 = 32'd0;
reg endpoint0_ready_q = 1'd0;
reg [1:0] input_home_p1_count = 2'd0;
reg [31:0] input_home_p1_f0_r0 = 32'd0;
reg [31:0] input_home_p1_f0_r1 = 32'd0;
reg [31:0] input_home_p1_f1_r0 = 32'd0;
reg [31:0] input_home_p1_f1_r1 = 32'd0;
reg [31:0] input_home_p1_f2_r0 = 32'd0;
reg [31:0] input_home_p1_f2_r1 = 32'd0;
reg [31:0] input_home_p1_f3_r0 = 32'd0;
reg [31:0] input_home_p1_f3_r1 = 32'd0;
reg [31:0] input_home_p1_f4_r0 = 32'd0;
reg [31:0] input_home_p1_f4_r1 = 32'd0;
reg [31:0] input_home_p1_f5_r0 = 32'd0;
reg [31:0] input_home_p1_f5_r1 = 32'd0;
reg [31:0] input_home_p1_f6_r0 = 32'd0;
reg [31:0] input_home_p1_f6_r1 = 32'd0;
reg [31:0] input_home_p1_f7_r0 = 32'd0;
reg [31:0] input_home_p1_f7_r1 = 32'd0;
reg [31:0] input_home_p1_f8_r0 = 32'd0;
reg [31:0] input_home_p1_f8_r1 = 32'd0;
reg [31:0] input_home_p1_f9_r0 = 32'd0;
reg [31:0] input_home_p1_f9_r1 = 32'd0;
reg endpoint1_ready_q = 1'd0;
reg [1:0] scalar_stage_r0 = 2'd0;
reg [31:0] lreg_shared_w32_0_q = 32'd0;
reg [31:0] lreg_shared_w32_1_q = 32'd0;
reg [31:0] lreg_shared_w32_2_q = 32'd0;
reg [31:0] lreg_shared_w32_3_q = 32'd0;
reg [31:0] lreg_shared_w32_4_q = 32'd0;
reg [31:0] lreg_shared_w32_5_q = 32'd0;
reg [31:0] lreg_shared_w32_6_q = 32'd0;
reg [31:0] lreg_shared_w32_7_q = 32'd0;
reg [31:0] lreg_shared_w32_8_q = 32'd0;
reg [31:0] lreg_shared_w32_9_q = 32'd0;
reg [31:0] lreg_shared_w32_10_q = 32'd0;
reg [31:0] lreg_shared_w32_11_q = 32'd0;
reg [31:0] lreg_shared_w32_12_q = 32'd0;
reg [31:0] pipeline_b170_v4587_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4588_g0_q = 32'd0;
reg [4:0] pipeline_b170_v4589_g0_q = 5'd0;
reg [31:0] pipeline_b170_v4590_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4591_g0_q = 32'd0;
reg [7:0] pipeline_b170_v4592_g0_q = 8'd0;
reg [31:0] pipeline_b170_v4593_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4594_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4595_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4596_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4597_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4598_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4599_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4600_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4601_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4602_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4603_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4604_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4605_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4606_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4607_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4608_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4609_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4610_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4611_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4612_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4613_g0_q = 32'd0;
reg [31:0] pipeline_b170_v4614_g0_q = 32'd0;
reg [31:0] pipeline_b170_v5454_g0_q = 32'd0;
reg [31:0] pipeline_b170_v5455_g0_q = 32'd0;
reg [31:0] pipeline_b170_v5456_g0_q = 32'd0;
reg [31:0] pipeline_b170_v5457_g0_q = 32'd0;
reg [31:0] pipeline_b170_v5458_g0_q = 32'd0;
reg [31:0] pipeline_b170_v5459_g0_q = 32'd0;
reg [31:0] pipeline_b170_v5460_g0_q = 32'd0;
reg [31:0] pipeline_b170_v5461_g0_q = 32'd0;
reg [31:0] pipeline_b170_v5467_g0_q = 32'd0;
wire bank2_reset_p0_en = (scope_reset_n_q & ($unsigned(bank2_reset_cycle_q) < $unsigned(7'd96)));
wire [6:0] bank2_reset_p0_addr = bank2_reset_cycle_q;
wire bank6_reset_p0_en = (scope_reset_n_q & ($unsigned(bank6_reset_cycle_q) < $unsigned(6'd32)));
wire [4:0] bank6_reset_p0_addr = bank6_reset_cycle_q;
wire bank11_reset_p0_en = (scope_reset_n_q & ($unsigned(bank11_reset_cycle_q) < $unsigned(6'd32)));
wire [4:0] bank11_reset_p0_addr = bank11_reset_cycle_q;
wire [31:0] pipeline_b170_v4591_g0_read_e0_w32s;
wire [4:0] pipeline_b170_v4589_g0_read_e0_w5u;
wire direct_out_b10000170_c0_s8_use_e0_exclude_c0_s8 = (!($unsigned(pipeline_b170_v4591_g0_read_e0_w32s) < $unsigned({{27{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u})));
wire [31:0] pipeline_b170_v4593_g0_read_e0_w32s;
wire direct_out_b10000170_c0_s7_use_e0_exclude_c0_s7 = ($unsigned(pipeline_b170_v4593_g0_read_e0_w32s) < $unsigned({{27{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u}));
wire direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b10000170_c0_s8_use_e0_exclude_c0_s8 & direct_out_b10000170_c0_s7_use_e0_exclude_c0_s7);
wire blk10000002_r0_live = blk10000002_r0_token_q;
wire [7:0] direct_out_b10000002_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000002_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b10000002_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000002_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd5));
wire direct_out_b10000002_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b10000002_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000002_c0_s1_use_e0_exclude_c0_s1 & direct_out_b10000002_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b10000002_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b10000002_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000002_c0_s3_use_e0_exclude_c0_s3 & direct_out_b10000002_c0_s4_use_e0_exclude_c0_s4);
wire [31:0] initial_r4291_read;
wire blk10000004_r0_live = blk10000004_r0_token_q;
wire [7:0] direct_out_b10000004_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b10000004_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b10000004_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b10000004_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000004_c0_s2_use_e0_exclude_c0_s2 & direct_out_b10000004_c0_s1_use_e0_exclude_c0_s1[0]);
wire direct_out_b10000004_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{24{(($signed(direct_out_b10000004_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000004_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd5));
wire direct_out_b10000004_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000004_c0_s4_use_e0_exclude_c0_s4 & direct_out_b10000004_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b10000004_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b10000004_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b10000004_c0_s5_use_e0_exclude_c0_s5 & direct_out_b10000004_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b10000004_c0_s8_use_e0_exclude_c0_s8;
wire direct_out_b10000004_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b10000004_c0_s7_use_e0_exclude_c0_s7 & direct_out_b10000004_c0_s8_use_e0_exclude_c0_s8);
wire blk10000008_r0_live = blk10000008_r0_token_q;
wire [7:0] direct_out_b10000008_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000008_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b10000008_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000008_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd5));
wire direct_out_b10000008_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b10000008_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000008_c0_s1_use_e0_exclude_c0_s1 & direct_out_b10000008_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b10000008_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b10000008_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000008_c0_s3_use_e0_exclude_c0_s3 & direct_out_b10000008_c0_s4_use_e0_exclude_c0_s4);
wire blk10000011_r0_live = blk10000011_r0_token_q;
wire direct_out_b10000011_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000011_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b10000011_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b10000011_c0_s1_use_e0_exclude_c0_s1 & direct_out_b10000011_c0_s0_use_e0_exclude_c0_s0);
wire blk10000015_r0_live = blk10000015_r0_token_q;
wire [7:0] direct_out_b10000015_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b10000015_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b10000015_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b10000015_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000015_c0_s2_use_e0_exclude_c0_s2 & direct_out_b10000015_c0_s1_use_e0_exclude_c0_s1[0]);
wire direct_out_b10000015_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{24{(($signed(direct_out_b10000015_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000015_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd5));
wire direct_out_b10000015_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000015_c0_s4_use_e0_exclude_c0_s4 & direct_out_b10000015_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b10000015_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b10000015_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b10000015_c0_s5_use_e0_exclude_c0_s5 & direct_out_b10000015_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b10000015_c0_s8_use_e0_exclude_c0_s8;
wire direct_out_b10000015_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b10000015_c0_s7_use_e0_exclude_c0_s7 & direct_out_b10000015_c0_s8_use_e0_exclude_c0_s8);
wire blk10000022_r0_live = blk10000022_r0_token_q;
wire [7:0] direct_out_b10000022_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000022_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b10000022_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000022_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd5));
wire direct_out_b10000022_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b10000022_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000022_c0_s1_use_e0_exclude_c0_s1 & direct_out_b10000022_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b10000022_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b10000022_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000022_c0_s3_use_e0_exclude_c0_s3 & direct_out_b10000022_c0_s4_use_e0_exclude_c0_s4);
wire direct_out_b10000022_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b10000022_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b10000022_c0_s5_use_e0_exclude_c0_s5 & direct_out_b10000022_c0_s6_use_e0_exclude_c0_s6);
wire blk10000023_r0_live = blk10000023_r0_token_q;
wire [7:0] direct_out_b10000023_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000023_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b10000023_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000023_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd5));
wire direct_out_b10000023_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b10000023_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000023_c0_s1_use_e0_exclude_c0_s1 & direct_out_b10000023_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b10000023_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b10000023_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000023_c0_s3_use_e0_exclude_c0_s3 & direct_out_b10000023_c0_s4_use_e0_exclude_c0_s4);
wire direct_out_b10000023_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b10000023_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b10000023_c0_s5_use_e0_exclude_c0_s5 & direct_out_b10000023_c0_s6_use_e0_exclude_c0_s6);
wire blk10000024_r0_live = blk10000024_r0_token_q;
wire [7:0] direct_out_b10000024_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000024_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b10000024_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000024_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd5));
wire direct_out_b10000024_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b10000024_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000024_c0_s1_use_e0_exclude_c0_s1 & direct_out_b10000024_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b10000024_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b10000024_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000024_c0_s3_use_e0_exclude_c0_s3 & direct_out_b10000024_c0_s4_use_e0_exclude_c0_s4);
wire direct_out_b10000024_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b10000024_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b10000024_c0_s5_use_e0_exclude_c0_s5 & direct_out_b10000024_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b10000024_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{31{1'b0}}, direct_out_b10000024_c0_s7_use_e0_exclude_c0_s7}) != $unsigned(32'd1));
wire blk10000025_r0_live = blk10000025_r0_token_q;
wire [1:0] blk10000025_commit = {1'd0, blk10000025_r0_live};
wire direct_out_b10000025_c0_s0_use_e0_exclude_c0_s0;
wire [5:0] direct_out_b10000025_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b10000025_c0_s0_use_e0_exclude_c0_s0 ? 6'd43 : 6'd28);
wire blk10000026_r0_live = blk10000026_r0_token_q;
wire blk10000027_r0_live = blk10000027_r0_token_q;
wire blk10000028_r0_live = blk10000028_r0_token_q;
wire blk10000029_r0_live = blk10000029_r0_token_q;
wire [1:0] blk10000029_commit = {1'd0, blk10000029_r0_live};
wire [7:0] direct_out_b10000029_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000029_c0_s1_use_e0_exclude_c0_s1 = ($unsigned(32'd1) < $unsigned({{24{1'b0}}, direct_out_b10000029_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b10000029_c0_s2_use_e0_exclude_c0_s2;
wire [31:0] direct_out_b10000029_c0_s3_use_e0_exclude_c0_s3 = ({{31{1'b0}}, direct_out_b10000029_c0_s1_use_e0_exclude_c0_s1} | {{31{1'b0}}, direct_out_b10000029_c0_s2_use_e0_exclude_c0_s2});
wire blk10000029_c0_branch_use_e0 = (|direct_out_b10000029_c0_s3_use_e0_exclude_c0_s3);
wire blk10000029_c0_branch_0f_use_e0 = (!(|direct_out_b10000029_c0_s3_use_e0_exclude_c0_s3));
wire blk10000029_c0_branch_1f_use_e0;
wire blk10000031_r0_live = blk10000031_r0_token_q;
wire direct_out_b10000031_c0_s1_use_e0_exclude_c0_s1;
wire blk10000032_r0_live = blk10000032_r0_token_q;
wire [31:0] direct_out_b10000032_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b10000032_c0_s1_use_e0_exclude_c0_s1 = $unsigned($signed(direct_out_b10000032_c0_s0_use_e0_exclude_c0_s0) >>> 24);
wire direct_out_b10000032_c0_s2_use_e0_exclude_c0_s2 = ($signed(32'd2) < $signed({{24{(($signed(direct_out_b10000032_c0_s1_use_e0_exclude_c0_s1) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000032_c0_s1_use_e0_exclude_c0_s1}));
wire blk10000033_r0_live = blk10000033_r0_token_q;
wire [1:0] blk10000033_commit = {1'd0, blk10000033_r0_live};
wire [7:0] direct_out_b10000033_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000033_c0_s1_use_e0_exclude_c0_s1 = (!(|{{24{1'b0}}, direct_out_b10000033_c0_s0_use_e0_exclude_c0_s0}));
wire blk10000034_r0_live = blk10000034_r0_token_q;
wire direct_out_b10000034_c0_s0_use_e0_exclude_c0_s0;
wire blk10000035_r0_live = blk10000035_r0_token_q;
wire [1:0] blk10000035_commit = {1'd0, blk10000035_r0_live};
wire [7:0] direct_out_b10000035_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000035_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b10000035_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd3));
wire blk10000036_r0_live = blk10000036_r0_token_q;
wire direct_out_b10000036_c0_s0_use_e0_exclude_c0_s0;
wire blk10000036_c0_branch_1t_use_e0;
wire blk10000036_c0_branch_1f_use_e0;
wire blk10000036_c0_branch_0f_use_e0 = (!direct_out_b10000036_c0_s0_use_e0_exclude_c0_s0);
wire blk10000037_r0_live = blk10000037_r0_token_q;
wire direct_out_b10000037_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000037_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b10000037_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b10000037_c0_s1_use_e0_exclude_c0_s1 & direct_out_b10000037_c0_s0_use_e0_exclude_c0_s0);
wire blk10000039_r0_live = blk10000039_r0_token_q;
wire direct_out_b10000039_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000039_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b10000039_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b10000039_c0_s1_use_e0_exclude_c0_s1 & direct_out_b10000039_c0_s0_use_e0_exclude_c0_s0);
wire blk10000040_r0_live = blk10000040_r0_token_q;
wire blk10000040_r0_c0_commit;
wire [1:0] blk10000040_commit = {1'd0, blk10000040_r0_c0_commit};
wire [3:0] direct_out_b10000040_c0_s0_use_e0_exclude_c0_s0;
wire [4:0] direct_out_b10000040_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, direct_out_b10000040_c0_s0_use_e0_exclude_c0_s0} + 5'd31);
wire blk10000040_c0_branch_use_e0 = ($unsigned({{27{(($signed(direct_out_b10000040_c0_s1_use_e0_exclude_c0_s1) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000040_c0_s1_use_e0_exclude_c0_s1}) < $unsigned(32'd3));
wire blk10000041_r0_live = blk10000041_r0_token_q;
wire blk10000041_c0_branch_use_e0;
wire blk10000041_c0_branch_0f_use_e0;
wire blk10000041_c0_branch_1t_use_e0;
wire blk10000041_c0_branch_1f_use_e0;
wire blk10000043_r0_live = blk10000043_r0_token_q;
wire [1:0] blk10000043_commit = {1'd0, blk10000043_r0_live};
wire [2:0] direct_out_b10000043_c0_s0_use_e0_exclude_c0_s0;
wire [1:0] direct_out_b10000043_c0_s1_use_e0_exclude_c0_s1 = direct_out_b10000043_c0_s0_use_e0_exclude_c0_s0[1:0];
wire direct_out_b10000043_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{30{1'b0}}, direct_out_b10000043_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b10000043_c0_s3_use_e0_exclude_c0_s3 = (!(|{{30{1'b0}}, direct_out_b10000043_c0_s1_use_e0_exclude_c0_s1}));
wire [11:0] direct_out_b10000043_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b10000043_c0_s2_use_e0_exclude_c0_s2 ? 12'd1024 : 12'd2048);
wire [11:0] direct_out_b10000043_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000043_c0_s3_use_e0_exclude_c0_s3 ? 12'd0 : direct_out_b10000043_c0_s4_use_e0_exclude_c0_s4);
wire [9:0] direct_out_b10000043_c0_s6_use_e0_exclude_c0_s6;
wire [1:0] direct_out_b10000043_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b10000043_c0_s1_use_e0_exclude_c0_s1 + 2'd1);
wire [11:0] direct_out_b10000043_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b10000043_c0_s5_use_e0_exclude_c0_s5 + {{2{1'b0}}, direct_out_b10000043_c0_s6_use_e0_exclude_c0_s6});
wire [31:0] direct_out_b10000043_c0_s9_use_e0_exclude_c0_s9;
wire [31:0] direct_out_b10000043_c0_s10_use_e0_exclude_c0_s10 = ({{30{1'b0}}, direct_out_b10000043_c0_s7_use_e0_exclude_c0_s7} | direct_out_b10000043_c0_s9_use_e0_exclude_c0_s9);
wire [6:0] direct_out_b10000043_c0_s11_use_e0_exclude_c0_s11 = ({{1{1'b0}}, direct_out_b10000043_c0_s8_use_e0_exclude_c0_s8} >> 5);
wire [255:0] store_b43_c0_s12_enable_use_e0 = {32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295};
wire blk10000045_r0_live = blk10000045_r0_token_q;
wire direct_out_b10000045_c0_s0_use_e0_exclude_c0_s0;
wire blk10000046_r0_live = blk10000046_r0_token_q;
wire blk10000047_r0_live = blk10000047_r0_token_q;
wire blk10000047_r0_c0_commit = (blk10000047_r0_live & stream_pin_endpoint2_available);
wire blk10000048_r0_live = blk10000048_r0_token_q;
wire blk10000048_r0_c0_active = (blk10000048_r0_live & (!scalar_stage_r0[0]));
wire blk10000048_r0_c1_active = (blk10000048_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk10000048_r0_c0_commit;
wire [1:0] blk10000048_commit = {blk10000048_r0_c1_active, blk10000048_r0_c0_commit};
wire blk10000049_r0_live = blk10000049_r0_token_q;
wire blk10000050_r0_live = blk10000050_r0_token_q;
wire direct_out_b10000050_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000050_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{31{1'b0}}, direct_out_b10000050_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd1));
wire direct_out_b10000050_c0_s2_use_e0_exclude_c0_s2;
wire blk10000050_c0_branch_0f_use_e0 = (!direct_out_b10000050_c0_s1_use_e0_exclude_c0_s1);
wire blk10000050_c0_branch_1f_use_e0 = (!direct_out_b10000050_c0_s2_use_e0_exclude_c0_s2);
wire blk10000052_r0_live = blk10000052_r0_token_q;
wire blk10000052_r0_c0_commit = (blk10000052_r0_live & stream_pin_endpoint2_available);
wire [1:0] blk10000052_commit = {1'd0, blk10000052_r0_c0_commit};
wire [31:0] direct_out_b10000052_c0_s1_use_e0_exclude_c0_s1;
wire blk10000053_r0_live = blk10000053_r0_token_q;
wire [1:0] blk10000053_commit = {1'd0, blk10000053_r0_live};
wire [7:0] direct_out_b10000053_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000053_c0_s1_use_e0_exclude_c0_s1 = (!(|{{24{1'b0}}, direct_out_b10000053_c0_s0_use_e0_exclude_c0_s0}));
wire blk10000054_r0_live = blk10000054_r0_token_q;
wire direct_out_b10000054_c0_s0_use_e0_exclude_c0_s0;
wire blk10000055_r0_live = blk10000055_r0_token_q;
wire blk10000055_c0_branch_use_e0;
wire blk10000056_r0_live = blk10000056_r0_token_q;
wire direct_out_b10000056_c0_s0_use_e0_exclude_c0_s0;
wire [5:0] direct_out_b10000056_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b10000056_c0_s0_use_e0_exclude_c0_s0 ? 6'd43 : 6'd28);
wire blk10000058_r0_live = blk10000058_r0_token_q;
wire blk10000058_r0_c0_active = (blk10000058_r0_live & (!(|scalar_stage_r0)));
wire blk10000058_r0_c1_active = (blk10000058_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk10000058_r0_c2_active = (blk10000058_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk10000058_r0_c3_active = (blk10000058_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk10000058_r0_c4_active = (blk10000058_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk10000058_r0_c3_commit = (blk10000058_r0_c3_active & stream_pin_endpoint2_available);
wire [4:0] blk10000058_commit = {blk10000058_r0_c4_active, blk10000058_r0_c3_commit, blk10000058_r0_c2_active, blk10000058_r0_c1_active, blk10000058_r0_c0_active};
wire blk10000058_r0_step = (blk10000058_r0_live & ((!blk10000058_r0_c3_active) | stream_pin_endpoint2_available));
wire direct_out_b10000058_c0_s1_use_e0_exclude_c0_s1;
wire [31:0] direct_out_b10000058_c0_s3_use_e0_exclude_c0_s3;
wire [31:0] direct_out_b10000058_c0_s4_use_e0_exclude_c0_s4;
wire [31:0] direct_out_b10000058_c0_s5_use_e0_exclude_c0_s5;
wire [31:0] direct_out_b10000058_c0_s6_use_e0_exclude_c0_s6;
wire [31:0] direct_out_b10000058_c0_s7_use_e0_exclude_c0_s7;
wire [31:0] direct_out_b10000058_c0_s8_use_e0_exclude_c0_s8;
wire [31:0] direct_out_b10000058_c0_s9_use_e0_exclude_c0_s9;
wire [31:0] direct_out_b10000058_c0_s10_use_e0_exclude_c0_s10;
wire [31:0] direct_out_b10000058_c0_s11_use_e0_exclude_c0_s11;
wire [31:0] direct_out_b10000058_c0_s12_use_e0_exclude_c0_s12;
wire [31:0] direct_out_b10000058_c0_s13_use_e0_exclude_c0_s13;
wire [31:0] direct_out_b10000058_c0_s14_use_e0_exclude_c0_s14;
wire [31:0] direct_out_b10000058_c0_s15_use_e0_exclude_c0_s15 = {{31{1'b0}}, direct_out_b10000058_c0_s1_use_e0_exclude_c0_s1};
wire [31:0] direct_out_b10000058_c2_s0_use_e2_exclude_c2_s0;
wire blk10000059_r0_live = blk10000059_r0_token_q;
wire direct_out_b10000059_c0_s0_use_e0_exclude_c0_s0;
wire blk10000060_r0_live = blk10000060_r0_token_q;
wire [1:0] blk10000060_commit = {1'd0, blk10000060_r0_live};
wire [7:0] direct_out_b10000060_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000060_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b10000060_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000060_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd6));
wire [27:0] direct_out_b10000060_c0_s2_use_e0_exclude_c0_s2;
wire [5:0] direct_out_b10000060_c0_s3_use_e0_exclude_c0_s3 = direct_out_b10000060_c0_s2_use_e0_exclude_c0_s2[5:0];
wire blk10000061_r0_live = blk10000061_r0_token_q;
wire [3:0] direct_out_b10000061_c0_s0_use_e0_exclude_c0_s0;
wire [4:0] direct_out_b10000061_c0_s1_use_e0_exclude_c0_s1 = (5'd16 - {{1{1'b0}}, direct_out_b10000061_c0_s0_use_e0_exclude_c0_s0});
wire [6:0] direct_out_b10000061_c0_s10_use_e0_exclude_c0_s10;
wire [7:0] phi_resize_b61_r4410_to_b62_e0_use_e0 = {{3{1'b0}}, direct_out_b10000061_c0_s1_use_e0_exclude_c0_s1};
wire [31:0] phi_resize_b61_r4411_to_b62_e0_use_e0 = {{25{1'b0}}, direct_out_b10000061_c0_s10_use_e0_exclude_c0_s10};
wire blk10000062_r0_live = blk10000062_r0_token_q;
wire [1:0] blk10000062_commit = {1'd0, blk10000062_r0_live};
wire [7:0] direct_out_b10000062_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000062_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b10000062_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000062_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd6));
wire [31:0] direct_out_b10000062_c0_s2_use_e0_exclude_c0_s2;
wire blk10000062_c0_branch_use_e0 = (!(|direct_out_b10000062_c0_s2_use_e0_exclude_c0_s2));
wire blk10000063_r0_live = blk10000063_r0_token_q;
wire blk10000063_c0_branch_use_e0;
wire blk10000063_c0_branch_0f_use_e0;
wire blk10000063_c0_branch_1t_use_e0;
wire blk10000063_c0_branch_1f_use_e0;
wire blk10000064_r0_live = blk10000064_r0_token_q;
wire blk10000064_r0_c0_commit = (blk10000064_r0_live & stream_pin_endpoint2_available);
wire blk10000066_r0_live = blk10000066_r0_token_q;
wire blk10000066_r0_c0_commit = (blk10000066_r0_live & stream_pin_endpoint2_available);
wire blk10000067_r0_live = blk10000067_r0_token_q;
wire [1:0] blk10000067_commit = {1'd0, blk10000067_r0_live};
wire [4:0] direct_out_b10000067_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b10000067_c0_s3_use_e0_exclude_c0_s3 = ($signed(32'd2) < $signed({{27{1'b0}}, direct_out_b10000067_c0_s1_use_e0_exclude_c0_s1}));
wire blk10000068_r0_live = blk10000068_r0_token_q;
wire [1:0] blk10000068_commit = {1'd0, blk10000068_r0_live};
wire [4:0] direct_out_b10000068_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000068_c0_s1_use_e0_exclude_c0_s1 = (!(|{{27{1'b0}}, direct_out_b10000068_c0_s0_use_e0_exclude_c0_s0}));
wire blk10000069_r0_live = blk10000069_r0_token_q;
wire direct_out_b10000069_c0_s0_use_e0_exclude_c0_s0;
wire blk10000070_r0_live = blk10000070_r0_token_q;
wire direct_out_b10000070_c0_s0_use_e0_exclude_c0_s0;
wire blk10000071_r0_live = blk10000071_r0_token_q;
wire [1:0] blk10000071_commit = {1'd0, blk10000071_r0_live};
wire [4:0] direct_out_b10000071_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000071_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{27{1'b0}}, direct_out_b10000071_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd3));
wire blk10000072_r0_live = blk10000072_r0_token_q;
wire direct_out_b10000072_c0_s0_use_e0_exclude_c0_s0;
wire blk10000073_r0_live = blk10000073_r0_token_q;
wire direct_out_b10000073_c0_s0_use_e0_exclude_c0_s0;
wire blk10000075_r0_live = blk10000075_r0_token_q;
wire blk10000077_r0_live = blk10000077_r0_token_q;
wire blk10000080_r0_live = blk10000080_r0_token_q;
wire blk10000081_r0_live = blk10000081_r0_token_q;
wire blk10000081_c0_branch_use_e0;
wire blk10000083_r0_live = blk10000083_r0_token_q;
wire [1:0] blk10000083_commit = {1'd0, blk10000083_r0_live};
wire [7:0] direct_out_b10000083_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000083_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b10000083_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire [2:0] direct_out_b10000083_c0_s2_use_e0_exclude_c0_s2;
wire [5:0] direct_out_b10000083_c0_s3_use_e0_exclude_c0_s3 = ({{3{1'b0}}, direct_out_b10000083_c0_s2_use_e0_exclude_c0_s2} << 3);
wire [6:0] direct_out_b10000083_c0_s6_use_e0_exclude_c0_s6 = (7'd0 - {{1{1'b0}}, direct_out_b10000083_c0_s3_use_e0_exclude_c0_s3});
wire [28:0] direct_out_b10000083_c0_s8_use_e0_exclude_c0_s8 = ({{23{1'b0}}, direct_out_b10000083_c0_s3_use_e0_exclude_c0_s3} >> 3);
wire direct_out_b10000083_c0_s9_use_e0_exclude_c0_s9 = direct_out_b10000083_c0_s8_use_e0_exclude_c0_s8[0];
wire [31:0] direct_out_b10000083_c0_s10_use_e0_exclude_c0_s10;
wire [28:0] direct_out_b10000083_c0_s12_use_e0_exclude_c0_s12 = ({{25{(($signed(direct_out_b10000083_c0_s6_use_e0_exclude_c0_s6) < 7'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000083_c0_s6_use_e0_exclude_c0_s6} >> 3);
wire direct_out_b10000083_c0_s13_use_e0_exclude_c0_s13 = direct_out_b10000083_c0_s12_use_e0_exclude_c0_s12[0];
wire [31:0] direct_out_b10000083_c0_s14_use_e0_exclude_c0_s14;
wire [7:0] direct_out_b10000083_c0_s15_use_e0_exclude_c0_s15;
wire [31:0] direct_out_b10000083_c0_s16_use_e0_exclude_c0_s16;
wire [31:0] direct_out_b10000083_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b10000083_c0_s16_use_e0_exclude_c0_s16 | {{24{1'b0}}, direct_out_b10000083_c0_s15_use_e0_exclude_c0_s15});
wire [31:0] direct_out_b10000083_c0_s18_use_e0_exclude_c0_s18;
wire [31:0] direct_out_b10000083_c0_s19_use_e0_exclude_c0_s19 = ({{16{(($signed(direct_out_b10000083_c0_s10_use_e0_exclude_c0_s10[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000083_c0_s10_use_e0_exclude_c0_s10[15:0]} << 16);
wire [15:0] direct_out_b10000083_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b10000083_c0_s14_use_e0_exclude_c0_s14 >> 16);
wire [15:0] direct_out_b10000083_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b10000083_c0_s10_use_e0_exclude_c0_s10 >> 16);
wire [31:0] direct_out_b10000083_c0_s23_use_e0_exclude_c0_s23 = ({{16{(($signed(direct_out_b10000083_c0_s18_use_e0_exclude_c0_s18[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000083_c0_s18_use_e0_exclude_c0_s18[15:0]} << 16);
wire [31:0] direct_out_b10000083_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b10000083_c0_s23_use_e0_exclude_c0_s23 | {{16{1'b0}}, direct_out_b10000083_c0_s22_use_e0_exclude_c0_s22});
wire [27:0] direct_out_b10000083_c0_s25_use_e0_exclude_c0_s25 = ({{22{1'b0}}, direct_out_b10000083_c0_s3_use_e0_exclude_c0_s3} >> 4);
wire direct_out_b10000083_c0_s26_use_e0_exclude_c0_s26 = direct_out_b10000083_c0_s25_use_e0_exclude_c0_s25[0];
wire [31:0] direct_out_b10000083_c0_s27_use_e0_exclude_c0_s27 = (direct_out_b10000083_c0_s26_use_e0_exclude_c0_s26 ? direct_out_b10000083_c0_s19_use_e0_exclude_c0_s19 : direct_out_b10000083_c0_s10_use_e0_exclude_c0_s10);
wire [31:0] direct_out_b10000083_c0_s28_use_e0_exclude_c0_s28 = (direct_out_b10000083_c0_s26_use_e0_exclude_c0_s26 ? direct_out_b10000083_c0_s24_use_e0_exclude_c0_s24 : direct_out_b10000083_c0_s18_use_e0_exclude_c0_s18);
wire [27:0] direct_out_b10000083_c0_s29_use_e0_exclude_c0_s29 = ({{25{(($signed(direct_out_b10000083_c0_s6_use_e0_exclude_c0_s6) < 7'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000083_c0_s6_use_e0_exclude_c0_s6} >> 4);
wire direct_out_b10000083_c0_s30_use_e0_exclude_c0_s30 = direct_out_b10000083_c0_s29_use_e0_exclude_c0_s29[0];
wire [31:0] direct_out_b10000083_c0_s31_use_e0_exclude_c0_s31 = (direct_out_b10000083_c0_s30_use_e0_exclude_c0_s30 ? {{16{1'b0}}, direct_out_b10000083_c0_s21_use_e0_exclude_c0_s21} : direct_out_b10000083_c0_s14_use_e0_exclude_c0_s14);
wire [26:0] direct_out_b10000083_c0_s33_use_e0_exclude_c0_s33 = ({{25{(($signed(direct_out_b10000083_c0_s6_use_e0_exclude_c0_s6) < 7'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000083_c0_s6_use_e0_exclude_c0_s6} >> 5);
wire direct_out_b10000083_c0_s34_use_e0_exclude_c0_s34 = direct_out_b10000083_c0_s33_use_e0_exclude_c0_s33[0];
wire [26:0] direct_out_b10000083_c0_s35_use_e0_exclude_c0_s35 = ({{21{1'b0}}, direct_out_b10000083_c0_s3_use_e0_exclude_c0_s3} >> 5);
wire direct_out_b10000083_c0_s36_use_e0_exclude_c0_s36 = direct_out_b10000083_c0_s35_use_e0_exclude_c0_s35[0];
wire [31:0] direct_out_b10000083_c0_s37_use_e0_exclude_c0_s37 = (direct_out_b10000083_c0_s36_use_e0_exclude_c0_s36 ? direct_out_b10000083_c0_s27_use_e0_exclude_c0_s27 : direct_out_b10000083_c0_s28_use_e0_exclude_c0_s28);
wire [31:0] direct_out_b10000083_c0_s38_use_e0_exclude_c0_s38 = (direct_out_b10000083_c0_s34_use_e0_exclude_c0_s34 ? 32'd0 : direct_out_b10000083_c0_s31_use_e0_exclude_c0_s31);
wire [31:0] direct_out_b10000083_c0_s39_use_e0_exclude_c0_s39 = (direct_out_b10000083_c0_s37_use_e0_exclude_c0_s37 | direct_out_b10000083_c0_s38_use_e0_exclude_c0_s38);
wire direct_out_b10000083_c0_s40_use_e0_exclude_c0_s40 = (!(|{{29{1'b0}}, direct_out_b10000083_c0_s2_use_e0_exclude_c0_s2}));
wire blk10000084_r0_live = blk10000084_r0_token_q;
wire [1:0] blk10000084_commit = {1'd0, blk10000084_r0_live};
wire direct_out_b10000084_c0_s0_use_e0_exclude_c0_s0;
wire blk10000086_r0_live = blk10000086_r0_token_q;
wire [3:0] direct_out_b10000086_c0_s1_use_e0_exclude_c0_s1;
wire [6:0] direct_out_b10000086_c0_s2_use_e0_exclude_c0_s2 = ({{3{1'b0}}, direct_out_b10000086_c0_s1_use_e0_exclude_c0_s1} << 3);
wire [8:0] direct_out_b10000086_c0_s3_use_e0_exclude_c0_s3 = (9'd0 - {{2{1'b0}}, direct_out_b10000086_c0_s2_use_e0_exclude_c0_s2});
wire [28:0] direct_out_b10000086_c0_s4_use_e0_exclude_c0_s4 = ({{20{1'b0}}, direct_out_b10000086_c0_s3_use_e0_exclude_c0_s3} >> 3);
wire direct_out_b10000086_c0_s5_use_e0_exclude_c0_s5 = direct_out_b10000086_c0_s4_use_e0_exclude_c0_s4[0];
wire [8:0] direct_out_b10000086_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b10000086_c0_s5_use_e0_exclude_c0_s5 ? 9'd256 : 9'd511);
wire [31:0] direct_out_b10000086_c0_s7_use_e0_exclude_c0_s7 = ({{23{(($signed(direct_out_b10000086_c0_s6_use_e0_exclude_c0_s6) < 9'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000086_c0_s6_use_e0_exclude_c0_s6} << 16);
wire [27:0] direct_out_b10000086_c0_s8_use_e0_exclude_c0_s8 = ({{19{1'b0}}, direct_out_b10000086_c0_s3_use_e0_exclude_c0_s3} >> 4);
wire direct_out_b10000086_c0_s9_use_e0_exclude_c0_s9 = direct_out_b10000086_c0_s8_use_e0_exclude_c0_s8[0];
wire [31:0] direct_out_b10000086_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b10000086_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000086_c0_s7_use_e0_exclude_c0_s7 : {{23{(($signed(direct_out_b10000086_c0_s6_use_e0_exclude_c0_s6) < 9'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000086_c0_s6_use_e0_exclude_c0_s6});
wire [26:0] direct_out_b10000086_c0_s11_use_e0_exclude_c0_s11 = ({{18{1'b0}}, direct_out_b10000086_c0_s3_use_e0_exclude_c0_s3} >> 5);
wire direct_out_b10000086_c0_s12_use_e0_exclude_c0_s12 = direct_out_b10000086_c0_s11_use_e0_exclude_c0_s11[0];
wire [31:0] direct_out_b10000086_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b10000086_c0_s12_use_e0_exclude_c0_s12 ? direct_out_b10000086_c0_s10_use_e0_exclude_c0_s10 : 32'd4294967295);
wire [8:0] direct_out_b10000086_c0_s14_use_e0_exclude_c0_s14;
wire [31:0] direct_out_b10000086_c0_s15_use_e0_exclude_c0_s15;
wire [31:0] direct_out_b10000086_c0_s16_use_e0_exclude_c0_s16 = {direct_out_b10000086_c0_s15_use_e0_exclude_c0_s15[7:0], direct_out_b10000086_c0_s15_use_e0_exclude_c0_s15[15:8], direct_out_b10000086_c0_s15_use_e0_exclude_c0_s15[23:16], direct_out_b10000086_c0_s15_use_e0_exclude_c0_s15[31:24]};
wire [7:0] direct_out_b10000086_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b10000086_c0_s16_use_e0_exclude_c0_s16 >> 24);
wire direct_out_b10000086_c0_s18_use_e0_exclude_c0_s18 = (!(|{{23{1'b0}}, direct_out_b10000086_c0_s14_use_e0_exclude_c0_s14}));
wire [8:0] direct_out_b10000086_c0_s19_use_e0_exclude_c0_s19 = (direct_out_b10000086_c0_s18_use_e0_exclude_c0_s18 ? 9'd273 : direct_out_b10000086_c0_s14_use_e0_exclude_c0_s14);
wire direct_out_b10000086_c0_s20_use_e0_exclude_c0_s20 = (!(|{{24{1'b0}}, direct_out_b10000086_c0_s17_use_e0_exclude_c0_s17}));
wire [8:0] direct_out_b10000086_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b10000086_c0_s20_use_e0_exclude_c0_s20 ? direct_out_b10000086_c0_s19_use_e0_exclude_c0_s19 : {{1{1'b0}}, direct_out_b10000086_c0_s17_use_e0_exclude_c0_s17});
wire [15:0] direct_out_b10000086_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b10000086_c0_s16_use_e0_exclude_c0_s16 >> 16);
wire [19:0] direct_out_b10000086_c0_s23_use_e0_exclude_c0_s23 = (direct_out_b10000086_c0_s16_use_e0_exclude_c0_s16 >> 12);
wire [31:0] direct_out_b10000086_c0_s24_use_e0_exclude_c0_s24 = ({{4{(($signed(direct_out_b10000086_c0_s16_use_e0_exclude_c0_s16[27:0]) < 28'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000086_c0_s16_use_e0_exclude_c0_s16[27:0]} << 4);
wire [20:0] direct_out_b10000086_c0_s25_use_e0_exclude_c0_s25 = (direct_out_b10000086_c0_s16_use_e0_exclude_c0_s16 >> 11);
wire [21:0] direct_out_b10000086_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b10000086_c0_s16_use_e0_exclude_c0_s16 >> 10);
wire [9:0] direct_out_b10000086_c0_s27_use_e0_exclude_c0_s27 = (direct_out_b10000086_c0_s16_use_e0_exclude_c0_s16[9:0] & 10'd768);
wire [7:0] direct_out_b10000086_c0_s28_use_e0_exclude_c0_s28 = direct_out_b10000086_c0_s22_use_e0_exclude_c0_s22[7:0];
wire [9:0] direct_out_b10000086_c0_s29_use_e0_exclude_c0_s29 = ({{2{1'b0}}, direct_out_b10000086_c0_s28_use_e0_exclude_c0_s28} | direct_out_b10000086_c0_s27_use_e0_exclude_c0_s27);
wire [11:0] direct_out_b10000086_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b10000086_c0_s24_use_e0_exclude_c0_s24[11:0] & 12'd4080);
wire [3:0] direct_out_b10000086_c0_s31_use_e0_exclude_c0_s31 = direct_out_b10000086_c0_s23_use_e0_exclude_c0_s23[3:0];
wire [11:0] direct_out_b10000086_c0_s32_use_e0_exclude_c0_s32 = (direct_out_b10000086_c0_s30_use_e0_exclude_c0_s30 | {{8{1'b0}}, direct_out_b10000086_c0_s31_use_e0_exclude_c0_s31});
wire direct_out_b10000086_c0_s33_use_e0_exclude_c0_s33 = direct_out_b10000086_c0_s25_use_e0_exclude_c0_s25[0];
wire direct_out_b10000086_c0_s34_use_e0_exclude_c0_s34 = direct_out_b10000086_c0_s26_use_e0_exclude_c0_s26[0];
wire blk10000087_r0_live = blk10000087_r0_token_q;
wire blk10000087_c0_branch_use_e0;
wire blk10000088_r0_live = blk10000088_r0_token_q;
wire [3:0] direct_out_b10000088_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000088_c0_s1_use_e0_exclude_c0_s1 = (!(|{{28{1'b0}}, direct_out_b10000088_c0_s0_use_e0_exclude_c0_s0}));
wire [4:0] direct_out_b10000088_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000088_c0_s1_use_e0_exclude_c0_s1 ? 5'd16 : {{1{1'b0}}, direct_out_b10000088_c0_s0_use_e0_exclude_c0_s0});
wire [7:0] direct_out_b10000088_c0_s5_use_e0_exclude_c0_s5;
wire [3:0] direct_out_b10000088_c0_s6_use_e0_exclude_c0_s6 = direct_out_b10000088_c0_s5_use_e0_exclude_c0_s5[3:0];
wire blk10000089_r0_live = blk10000089_r0_token_q;
wire [1:0] blk10000089_commit = {1'd0, blk10000089_r0_live};
wire blk10000089_c0_branch_use_e0;
wire blk10000090_r0_live = blk10000090_r0_token_q;
wire blk10000090_c0_branch_use_e0;
wire blk10000090_c0_branch_0f_use_e0;
wire blk10000090_c0_branch_1t_use_e0;
wire blk10000090_c0_branch_1f_use_e0;
wire blk10000092_r0_live = blk10000092_r0_token_q;
wire direct_out_b10000092_c0_s0_use_e0_exclude_c0_s0;
wire [1:0] direct_out_b10000092_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b10000092_c0_s0_use_e0_exclude_c0_s0 ? 2'd3 : 2'd0);
wire blk10000093_r0_live = blk10000093_r0_token_q;
wire blk10000093_c0_branch_use_e0;
wire blk10000093_c0_branch_1t_use_e0;
wire blk10000093_c0_branch_1f_use_e0;
wire blk10000093_c0_branch_0f_use_e0;
wire blk10000098_r0_live = blk10000098_r0_token_q;
wire [2:0] direct_out_b10000098_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000098_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b10000098_c0_s3_use_e0_exclude_c0_s3 = (!direct_out_b10000098_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b10000098_c0_s4_use_e0_exclude_c0_s4 = (|{{29{1'b0}}, direct_out_b10000098_c0_s0_use_e0_exclude_c0_s0});
wire direct_out_b10000098_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000098_c0_s4_use_e0_exclude_c0_s4 & direct_out_b10000098_c0_s3_use_e0_exclude_c0_s3);
wire blk10000099_r0_live = blk10000099_r0_token_q;
wire [1:0] blk10000099_commit = {1'd0, blk10000099_r0_live};
wire blk10000099_c0_branch_use_e0;
wire blk10000099_c0_branch_0f_use_e0;
wire blk10000099_c0_branch_1t_use_e0;
wire blk10000099_c0_branch_1f_use_e0;
wire blk10000101_r0_live = blk10000101_r0_token_q;
wire direct_out_b10000101_c0_s1_use_e0_exclude_c0_s1;
wire blk10000102_r0_live = blk10000102_r0_token_q;
wire blk10000102_c0_branch_use_e0;
wire blk10000102_c0_branch_0f_use_e0;
wire blk10000102_c0_branch_1t_use_e0;
wire blk10000102_c0_branch_1f_use_e0;
wire blk10000104_r0_live = blk10000104_r0_token_q;
wire direct_out_b10000104_c0_s0_use_e0_exclude_c0_s0;
wire blk10000104_c0_branch_use_e0 = (!direct_out_b10000104_c0_s0_use_e0_exclude_c0_s0);
wire blk10000106_r0_live = blk10000106_r0_token_q;
wire direct_out_b10000106_c0_s0_use_e0_exclude_c0_s0;
wire blk10000108_r0_live = blk10000108_r0_token_q;
wire [1:0] blk10000108_commit = {1'd0, blk10000108_r0_live};
wire [10:0] direct_out_b10000108_c0_s0_use_e0_exclude_c0_s0;
wire [12:0] direct_out_b10000108_c0_s1_use_e0_exclude_c0_s1;
wire [13:0] direct_out_b10000108_c0_s2_use_e0_exclude_c0_s2 = ({{3{1'b0}}, direct_out_b10000108_c0_s0_use_e0_exclude_c0_s0} + {{1{1'b0}}, direct_out_b10000108_c0_s1_use_e0_exclude_c0_s1});
wire [14:0] direct_out_b10000108_c0_s3_use_e0_exclude_c0_s3;
wire [13:0] direct_out_b10000108_c0_s4_use_e0_exclude_c0_s4;
wire [13:0] direct_out_b10000108_c0_s5_use_e0_exclude_c0_s5;
wire [15:0] direct_out_b10000108_c0_s6_use_e0_exclude_c0_s6 = ({{1{1'b0}}, direct_out_b10000108_c0_s3_use_e0_exclude_c0_s3} - {{2{1'b0}}, direct_out_b10000108_c0_s5_use_e0_exclude_c0_s5});
wire [14:0] direct_out_b10000108_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b10000108_c0_s4_use_e0_exclude_c0_s4} - {{4{1'b0}}, direct_out_b10000108_c0_s0_use_e0_exclude_c0_s0});
wire [15:0] direct_out_b10000108_c0_s8_use_e0_exclude_c0_s8 = ({{1{1'b0}}, direct_out_b10000108_c0_s3_use_e0_exclude_c0_s3} - {{3{1'b0}}, direct_out_b10000108_c0_s1_use_e0_exclude_c0_s1});
wire direct_out_b10000108_c0_s9_use_e0_exclude_c0_s9;
wire [15:0] direct_out_b10000108_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b10000108_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000108_c0_s6_use_e0_exclude_c0_s6 : {{1{(($signed(direct_out_b10000108_c0_s7_use_e0_exclude_c0_s7) < 15'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000108_c0_s7_use_e0_exclude_c0_s7});
wire direct_out_b10000108_c0_s11_use_e0_exclude_c0_s11;
wire [15:0] direct_out_b10000108_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b10000108_c0_s11_use_e0_exclude_c0_s11 ? direct_out_b10000108_c0_s8_use_e0_exclude_c0_s8 : direct_out_b10000108_c0_s10_use_e0_exclude_c0_s10);
wire blk10000108_c0_branch_use_e0;
wire [31:0] phi_resize_b108_r4159_to_b28_e0_w18_use_e0 = {{16{(($signed(direct_out_b10000108_c0_s12_use_e0_exclude_c0_s12) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000108_c0_s12_use_e0_exclude_c0_s12};
wire blk10000108_c0_branch_1f_use_e0;
wire blk10000108_c0_branch_0f_use_e0;
wire blk10000109_r0_live = blk10000109_r0_token_q;
wire blk10000111_r0_live = blk10000111_r0_token_q;
wire blk10000111_c0_branch_use_e0;
wire blk10000112_r0_live = blk10000112_r0_token_q;
wire direct_out_b10000112_c0_s0_use_e0_exclude_c0_s0;
wire [5:0] direct_out_b10000112_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b10000112_c0_s0_use_e0_exclude_c0_s0 ? 6'd43 : 6'd28);
wire blk10000114_r0_live = blk10000114_r0_token_q;
wire blk10000114_r0_c0_active = (blk10000114_r0_live & (!(|scalar_stage_r0)));
wire blk10000114_r0_c1_active = (blk10000114_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk10000114_r0_c2_active = (blk10000114_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk10000114_r0_c3_active = (blk10000114_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk10000114_r0_c4_active = (blk10000114_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk10000114_r0_c3_commit = (blk10000114_r0_c3_active & stream_pin_endpoint2_available);
wire [4:0] blk10000114_commit = {blk10000114_r0_c4_active, blk10000114_r0_c3_commit, blk10000114_r0_c2_active, blk10000114_r0_c1_active, blk10000114_r0_c0_active};
wire blk10000114_r0_step = (blk10000114_r0_live & ((!blk10000114_r0_c3_active) | stream_pin_endpoint2_available));
wire direct_out_b10000114_c0_s1_use_e0_exclude_c0_s1;
wire [31:0] direct_out_b10000114_c0_s4_use_e0_exclude_c0_s4;
wire [31:0] direct_out_b10000114_c0_s5_use_e0_exclude_c0_s5;
wire [31:0] direct_out_b10000114_c0_s6_use_e0_exclude_c0_s6;
wire [31:0] direct_out_b10000114_c0_s7_use_e0_exclude_c0_s7;
wire [31:0] direct_out_b10000114_c0_s8_use_e0_exclude_c0_s8;
wire [31:0] direct_out_b10000114_c0_s9_use_e0_exclude_c0_s9;
wire [31:0] direct_out_b10000114_c0_s10_use_e0_exclude_c0_s10;
wire [31:0] direct_out_b10000114_c0_s11_use_e0_exclude_c0_s11;
wire [31:0] direct_out_b10000114_c0_s12_use_e0_exclude_c0_s12;
wire [31:0] direct_out_b10000114_c0_s13_use_e0_exclude_c0_s13;
wire [31:0] direct_out_b10000114_c0_s14_use_e0_exclude_c0_s14;
wire [31:0] direct_out_b10000114_c0_s15_use_e0_exclude_c0_s15;
wire [31:0] direct_out_b10000114_c0_s16_use_e0_exclude_c0_s16 = {{31{1'b0}}, direct_out_b10000114_c0_s1_use_e0_exclude_c0_s1};
wire [31:0] direct_out_b10000114_c2_s0_use_e2_exclude_c2_s0;
wire blk10000115_r0_live = blk10000115_r0_token_q;
wire blk10000115_c0_branch_use_e0;
wire blk10000116_r0_live = blk10000116_r0_token_q;
wire [1:0] blk10000116_commit = {1'd0, blk10000116_r0_live};
wire [8:0] direct_out_b10000116_c0_s0_use_e0_exclude_c0_s0;
wire [9:0] direct_out_b10000116_c0_s1_use_e0_exclude_c0_s1;
wire [10:0] direct_out_b10000116_c0_s2_use_e0_exclude_c0_s2 = ({{1{(($signed(direct_out_b10000116_c0_s1_use_e0_exclude_c0_s1) < 10'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000116_c0_s1_use_e0_exclude_c0_s1} << 1);
wire direct_out_b10000116_c0_s3_use_e0_exclude_c0_s3;
wire [10:0] direct_out_b10000116_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b10000116_c0_s3_use_e0_exclude_c0_s3 ? direct_out_b10000116_c0_s2_use_e0_exclude_c0_s2 : {{1{(($signed(direct_out_b10000116_c0_s1_use_e0_exclude_c0_s1) < 10'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000116_c0_s1_use_e0_exclude_c0_s1});
wire direct_out_b10000116_c0_s5_use_e0_exclude_c0_s5 = (!(|{{23{1'b0}}, direct_out_b10000116_c0_s0_use_e0_exclude_c0_s0}));
wire [8:0] direct_out_b10000116_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b10000116_c0_s5_use_e0_exclude_c0_s5 ? 9'd273 : direct_out_b10000116_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b10000116_c0_s7_use_e0_exclude_c0_s7;
wire direct_out_b10000116_c0_s8_use_e0_exclude_c0_s8;
wire direct_out_b10000116_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b10000116_c0_s8_use_e0_exclude_c0_s8 & direct_out_b10000116_c0_s7_use_e0_exclude_c0_s7);
wire blk10000116_c0_branch_use_e0;
wire blk10000117_r0_live = blk10000117_r0_token_q;
wire blk10000117_r0_c0_active = (blk10000117_r0_live & (!scalar_stage_r0[0]));
wire blk10000117_r0_c1_active = (blk10000117_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk10000117_r0_c2_active = (blk10000117_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk10000117_commit = {blk10000117_r0_c2_active, blk10000117_r0_c1_active, blk10000117_r0_c0_active};
wire [21:0] direct_out_b10000117_c0_s0_use_e0_exclude_c0_s0;
wire [9:0] direct_out_b10000117_c0_s1_use_e0_exclude_c0_s1 = direct_out_b10000117_c0_s0_use_e0_exclude_c0_s0[9:0];
wire direct_out_b10000117_c0_s2_use_e0_exclude_c0_s2 = (!(|{{22{1'b0}}, direct_out_b10000117_c0_s1_use_e0_exclude_c0_s1}));
wire [9:0] direct_out_b10000117_c0_s3_use_e0_exclude_c0_s3;
wire [10:0] direct_out_b10000117_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, direct_out_b10000117_c0_s3_use_e0_exclude_c0_s3} + 11'd2047);
wire [11:0] direct_out_b10000117_c0_s5_use_e0_exclude_c0_s5 = ({{1{(($signed(direct_out_b10000117_c0_s4_use_e0_exclude_c0_s4) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000117_c0_s4_use_e0_exclude_c0_s4} << 1);
wire [3:0] direct_out_b10000117_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b10000117_c0_s7_use_e0_exclude_c0_s7 = direct_out_b10000117_c0_s6_use_e0_exclude_c0_s6[0];
wire [11:0] direct_out_b10000117_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b10000117_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b10000117_c0_s5_use_e0_exclude_c0_s5 : {{1{(($signed(direct_out_b10000117_c0_s4_use_e0_exclude_c0_s4) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000117_c0_s4_use_e0_exclude_c0_s4});
wire [23:0] direct_out_b10000117_c0_s10_use_e0_exclude_c0_s10;
wire [3:0] direct_out_b10000117_c0_s11_use_e0_exclude_c0_s11 = direct_out_b10000117_c0_s10_use_e0_exclude_c0_s10[3:0];
wire [13:0] direct_out_b10000117_c0_s12_use_e0_exclude_c0_s12;
wire [5:0] direct_out_b10000117_c0_s13_use_e0_exclude_c0_s13 = direct_out_b10000117_c0_s12_use_e0_exclude_c0_s12[5:0];
wire [9:0] direct_out_b10000117_c0_s14_use_e0_exclude_c0_s14;
wire [19:0] direct_out_b10000117_c0_s15_use_e0_exclude_c0_s15;
wire [5:0] direct_out_b10000117_c0_s16_use_e0_exclude_c0_s16 = direct_out_b10000117_c0_s15_use_e0_exclude_c0_s15[5:0];
wire [23:0] direct_out_b10000117_c0_s17_use_e0_exclude_c0_s17;
wire [11:0] direct_out_b10000117_c0_s18_use_e0_exclude_c0_s18 = direct_out_b10000117_c0_s17_use_e0_exclude_c0_s17[11:0];
wire [31:0] direct_out_b10000117_c0_s19_use_e0_exclude_c0_s19 = ({{20{(($signed(direct_out_b10000117_c0_s8_use_e0_exclude_c0_s8) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000117_c0_s8_use_e0_exclude_c0_s8} + {{22{1'b0}}, direct_out_b10000117_c0_s14_use_e0_exclude_c0_s14});
wire [7:0] direct_out_b10000117_c0_s20_use_e0_exclude_c0_s20;
wire [3:0] direct_out_b10000117_c0_s21_use_e0_exclude_c0_s21 = direct_out_b10000117_c0_s20_use_e0_exclude_c0_s20[3:0];
wire direct_out_b10000117_c0_s22_use_e0_exclude_c0_s22;
wire direct_out_b10000117_c0_s23_use_e0_exclude_c0_s23;
wire direct_out_b10000117_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b10000117_c0_s23_use_e0_exclude_c0_s23 & direct_out_b10000117_c0_s22_use_e0_exclude_c0_s22);
wire direct_out_b10000117_c0_s25_use_e0_exclude_c0_s25;
wire direct_out_b10000117_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b10000117_c0_s24_use_e0_exclude_c0_s24 & direct_out_b10000117_c0_s25_use_e0_exclude_c0_s25);
wire direct_out_b10000117_c0_s27_use_e0_exclude_c0_s27;
wire direct_out_b10000117_c0_s28_use_e0_exclude_c0_s28 = (direct_out_b10000117_c0_s26_use_e0_exclude_c0_s26 & direct_out_b10000117_c0_s27_use_e0_exclude_c0_s27);
wire direct_out_b10000117_c0_s29_use_e0_exclude_c0_s29;
wire direct_out_b10000117_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b10000117_c0_s28_use_e0_exclude_c0_s28 & direct_out_b10000117_c0_s29_use_e0_exclude_c0_s29);
wire direct_out_b10000117_c0_s31_use_e0_exclude_c0_s31;
wire direct_out_b10000117_c0_s32_use_e0_exclude_c0_s32 = (direct_out_b10000117_c0_s30_use_e0_exclude_c0_s30 & direct_out_b10000117_c0_s31_use_e0_exclude_c0_s31);
wire direct_out_b10000117_c0_s33_use_e0_exclude_c0_s33;
wire direct_out_b10000117_c0_s34_use_e0_exclude_c0_s34;
wire direct_out_b10000117_c0_s35_use_e0_exclude_c0_s35 = (!direct_out_b10000117_c0_s33_use_e0_exclude_c0_s33);
wire direct_out_b10000117_c0_s36_use_e0_exclude_c0_s36 = (direct_out_b10000117_c0_s35_use_e0_exclude_c0_s35 | direct_out_b10000117_c0_s34_use_e0_exclude_c0_s34);
wire direct_out_b10000117_c1_s1_use_e1_exclude_c1_s1;
wire blk10000118_r0_live = blk10000118_r0_token_q;
wire blk10000118_c0_branch_use_e0;
wire blk10000119_r0_live = blk10000119_r0_token_q;
wire [31:0] direct_out_b10000119_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000119_c0_s1_use_e0_exclude_c0_s1 = direct_out_b10000119_c0_s0_use_e0_exclude_c0_s0[0];
wire blk10000120_r0_live = blk10000120_r0_token_q;
wire direct_out_b10000120_c0_s0_use_e0_exclude_c0_s0;
wire blk10000121_r0_live = blk10000121_r0_token_q;
wire blk10000121_c0_branch_use_e0;
wire blk10000122_r0_live = blk10000122_r0_token_q;
wire blk10000122_r0_c0_active = (blk10000122_r0_live & (!scalar_stage_r0[0]));
wire blk10000122_r0_c1_active = (blk10000122_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk10000122_r0_c2_active = (blk10000122_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk10000122_commit = {blk10000122_r0_c2_active, blk10000122_r0_c1_active, blk10000122_r0_c0_active};
wire [21:0] direct_out_b10000122_c0_s0_use_e0_exclude_c0_s0;
wire [9:0] direct_out_b10000122_c0_s1_use_e0_exclude_c0_s1 = direct_out_b10000122_c0_s0_use_e0_exclude_c0_s0[9:0];
wire direct_out_b10000122_c0_s2_use_e0_exclude_c0_s2 = (!(|{{22{1'b0}}, direct_out_b10000122_c0_s1_use_e0_exclude_c0_s1}));
wire [9:0] direct_out_b10000122_c0_s3_use_e0_exclude_c0_s3;
wire [10:0] direct_out_b10000122_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, direct_out_b10000122_c0_s3_use_e0_exclude_c0_s3} + 11'd2047);
wire [11:0] direct_out_b10000122_c0_s5_use_e0_exclude_c0_s5 = ({{1{(($signed(direct_out_b10000122_c0_s4_use_e0_exclude_c0_s4) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000122_c0_s4_use_e0_exclude_c0_s4} << 1);
wire [3:0] direct_out_b10000122_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b10000122_c0_s7_use_e0_exclude_c0_s7 = direct_out_b10000122_c0_s6_use_e0_exclude_c0_s6[0];
wire [11:0] direct_out_b10000122_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b10000122_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b10000122_c0_s5_use_e0_exclude_c0_s5 : {{1{(($signed(direct_out_b10000122_c0_s4_use_e0_exclude_c0_s4) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000122_c0_s4_use_e0_exclude_c0_s4});
wire [23:0] direct_out_b10000122_c0_s10_use_e0_exclude_c0_s10;
wire [3:0] direct_out_b10000122_c0_s11_use_e0_exclude_c0_s11 = direct_out_b10000122_c0_s10_use_e0_exclude_c0_s10[3:0];
wire [13:0] direct_out_b10000122_c0_s12_use_e0_exclude_c0_s12;
wire [5:0] direct_out_b10000122_c0_s13_use_e0_exclude_c0_s13 = direct_out_b10000122_c0_s12_use_e0_exclude_c0_s12[5:0];
wire [9:0] direct_out_b10000122_c0_s14_use_e0_exclude_c0_s14;
wire [19:0] direct_out_b10000122_c0_s15_use_e0_exclude_c0_s15;
wire [5:0] direct_out_b10000122_c0_s16_use_e0_exclude_c0_s16 = direct_out_b10000122_c0_s15_use_e0_exclude_c0_s15[5:0];
wire [23:0] direct_out_b10000122_c0_s17_use_e0_exclude_c0_s17;
wire [11:0] direct_out_b10000122_c0_s18_use_e0_exclude_c0_s18 = direct_out_b10000122_c0_s17_use_e0_exclude_c0_s17[11:0];
wire [31:0] direct_out_b10000122_c0_s19_use_e0_exclude_c0_s19 = ({{20{(($signed(direct_out_b10000122_c0_s8_use_e0_exclude_c0_s8) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000122_c0_s8_use_e0_exclude_c0_s8} + {{22{1'b0}}, direct_out_b10000122_c0_s14_use_e0_exclude_c0_s14});
wire [7:0] direct_out_b10000122_c0_s20_use_e0_exclude_c0_s20;
wire [3:0] direct_out_b10000122_c0_s21_use_e0_exclude_c0_s21 = direct_out_b10000122_c0_s20_use_e0_exclude_c0_s20[3:0];
wire direct_out_b10000122_c0_s22_use_e0_exclude_c0_s22;
wire direct_out_b10000122_c0_s23_use_e0_exclude_c0_s23;
wire direct_out_b10000122_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b10000122_c0_s23_use_e0_exclude_c0_s23 & direct_out_b10000122_c0_s22_use_e0_exclude_c0_s22);
wire direct_out_b10000122_c0_s25_use_e0_exclude_c0_s25;
wire direct_out_b10000122_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b10000122_c0_s24_use_e0_exclude_c0_s24 & direct_out_b10000122_c0_s25_use_e0_exclude_c0_s25);
wire direct_out_b10000122_c0_s27_use_e0_exclude_c0_s27;
wire direct_out_b10000122_c0_s28_use_e0_exclude_c0_s28 = (direct_out_b10000122_c0_s26_use_e0_exclude_c0_s26 & direct_out_b10000122_c0_s27_use_e0_exclude_c0_s27);
wire direct_out_b10000122_c0_s29_use_e0_exclude_c0_s29;
wire direct_out_b10000122_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b10000122_c0_s28_use_e0_exclude_c0_s28 & direct_out_b10000122_c0_s29_use_e0_exclude_c0_s29);
wire direct_out_b10000122_c0_s31_use_e0_exclude_c0_s31;
wire direct_out_b10000122_c0_s32_use_e0_exclude_c0_s32 = (direct_out_b10000122_c0_s30_use_e0_exclude_c0_s30 & direct_out_b10000122_c0_s31_use_e0_exclude_c0_s31);
wire direct_out_b10000122_c0_s33_use_e0_exclude_c0_s33;
wire direct_out_b10000122_c0_s34_use_e0_exclude_c0_s34;
wire direct_out_b10000122_c0_s35_use_e0_exclude_c0_s35 = (!direct_out_b10000122_c0_s33_use_e0_exclude_c0_s33);
wire direct_out_b10000122_c0_s36_use_e0_exclude_c0_s36 = (direct_out_b10000122_c0_s35_use_e0_exclude_c0_s35 | direct_out_b10000122_c0_s34_use_e0_exclude_c0_s34);
wire direct_out_b10000122_c1_s1_use_e1_exclude_c1_s1;
wire blk10000123_r0_live = blk10000123_r0_token_q;
wire blk10000123_c0_branch_use_e0;
wire blk10000124_r0_live = blk10000124_r0_token_q;
wire [31:0] direct_out_b10000124_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000124_c0_s1_use_e0_exclude_c0_s1 = direct_out_b10000124_c0_s0_use_e0_exclude_c0_s0[0];
wire blk10000124_c0_branch_0f_use_e0 = (!direct_out_b10000124_c0_s1_use_e0_exclude_c0_s1);
wire blk10000124_c0_branch_1t_use_e0;
wire blk10000124_c0_branch_1f_use_e0;
wire blk10000126_r0_live = blk10000126_r0_token_q;
wire [1:0] blk10000126_commit = {1'd0, blk10000126_r0_live};
wire [7:0] direct_out_b10000126_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000126_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b10000126_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000126_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire [11:0] direct_out_b10000126_c0_s2_use_e0_exclude_c0_s2 = (initial_r4291_read >> 20);
wire [3:0] direct_out_b10000126_c0_s3_use_e0_exclude_c0_s3 = direct_out_b10000126_c0_s2_use_e0_exclude_c0_s2[3:0];
wire direct_out_b10000126_c0_s4_use_e0_exclude_c0_s4 = (!(|{{28{1'b0}}, direct_out_b10000126_c0_s3_use_e0_exclude_c0_s3}));
wire [4:0] direct_out_b10000126_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000126_c0_s4_use_e0_exclude_c0_s4 ? 5'd16 : {{1{1'b0}}, direct_out_b10000126_c0_s3_use_e0_exclude_c0_s3});
wire [7:0] direct_out_b10000126_c0_s6_use_e0_exclude_c0_s6 = (initial_r4291_read >> 24);
wire [3:0] direct_out_b10000126_c0_s7_use_e0_exclude_c0_s7 = direct_out_b10000126_c0_s6_use_e0_exclude_c0_s6[3:0];
wire blk10000127_r0_live = blk10000127_r0_token_q;
wire blk10000128_r0_live = blk10000128_r0_token_q;
wire blk10000128_r0_c0_active = (blk10000128_r0_live & (!(|scalar_stage_r0)));
wire blk10000128_r0_c1_active = (blk10000128_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk10000128_r0_c2_active = (blk10000128_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk10000128_r0_c3_active = (blk10000128_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [3:0] blk10000128_commit = {blk10000128_r0_c3_active, blk10000128_r0_c2_active, blk10000128_r0_c1_active, blk10000128_r0_c0_active};
wire [14:0] direct_out_b10000128_c0_s0_use_e0_exclude_c0_s0;
wire [30:0] direct_out_b10000128_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b10000128_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, direct_out_b10000128_c0_s3_use_e0_exclude_c0_s3} >> 30);
wire blk10000129_r0_live = blk10000129_r0_token_q;
wire blk10000129_c0_branch_use_e0;
wire blk10000130_r0_live = blk10000130_r0_token_q;
wire blk10000130_r0_c0_active = (blk10000130_r0_live & (!scalar_stage_r0[0]));
wire blk10000130_r0_c1_active = (blk10000130_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk10000130_r0_c2_active = (blk10000130_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk10000130_commit = {blk10000130_r0_c2_active, blk10000130_r0_c1_active, blk10000130_r0_c0_active};
wire [21:0] direct_out_b10000130_c0_s0_use_e0_exclude_c0_s0;
wire [9:0] direct_out_b10000130_c0_s1_use_e0_exclude_c0_s1 = direct_out_b10000130_c0_s0_use_e0_exclude_c0_s0[9:0];
wire direct_out_b10000130_c0_s2_use_e0_exclude_c0_s2 = (!(|{{22{1'b0}}, direct_out_b10000130_c0_s1_use_e0_exclude_c0_s1}));
wire [9:0] direct_out_b10000130_c0_s3_use_e0_exclude_c0_s3;
wire [10:0] direct_out_b10000130_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, direct_out_b10000130_c0_s3_use_e0_exclude_c0_s3} + 11'd2047);
wire [11:0] direct_out_b10000130_c0_s5_use_e0_exclude_c0_s5 = ({{1{(($signed(direct_out_b10000130_c0_s4_use_e0_exclude_c0_s4) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000130_c0_s4_use_e0_exclude_c0_s4} << 1);
wire [3:0] direct_out_b10000130_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b10000130_c0_s7_use_e0_exclude_c0_s7 = direct_out_b10000130_c0_s6_use_e0_exclude_c0_s6[0];
wire [11:0] direct_out_b10000130_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b10000130_c0_s7_use_e0_exclude_c0_s7 ? direct_out_b10000130_c0_s5_use_e0_exclude_c0_s5 : {{1{(($signed(direct_out_b10000130_c0_s4_use_e0_exclude_c0_s4) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000130_c0_s4_use_e0_exclude_c0_s4});
wire [23:0] direct_out_b10000130_c0_s10_use_e0_exclude_c0_s10;
wire [3:0] direct_out_b10000130_c0_s11_use_e0_exclude_c0_s11 = direct_out_b10000130_c0_s10_use_e0_exclude_c0_s10[3:0];
wire [13:0] direct_out_b10000130_c0_s12_use_e0_exclude_c0_s12;
wire [5:0] direct_out_b10000130_c0_s13_use_e0_exclude_c0_s13 = direct_out_b10000130_c0_s12_use_e0_exclude_c0_s12[5:0];
wire [9:0] direct_out_b10000130_c0_s14_use_e0_exclude_c0_s14;
wire [19:0] direct_out_b10000130_c0_s15_use_e0_exclude_c0_s15;
wire [5:0] direct_out_b10000130_c0_s16_use_e0_exclude_c0_s16 = direct_out_b10000130_c0_s15_use_e0_exclude_c0_s15[5:0];
wire [23:0] direct_out_b10000130_c0_s17_use_e0_exclude_c0_s17;
wire [11:0] direct_out_b10000130_c0_s18_use_e0_exclude_c0_s18 = direct_out_b10000130_c0_s17_use_e0_exclude_c0_s17[11:0];
wire [31:0] direct_out_b10000130_c0_s19_use_e0_exclude_c0_s19 = ({{20{(($signed(direct_out_b10000130_c0_s8_use_e0_exclude_c0_s8) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000130_c0_s8_use_e0_exclude_c0_s8} + {{22{1'b0}}, direct_out_b10000130_c0_s14_use_e0_exclude_c0_s14});
wire [7:0] direct_out_b10000130_c0_s20_use_e0_exclude_c0_s20;
wire [3:0] direct_out_b10000130_c0_s21_use_e0_exclude_c0_s21 = direct_out_b10000130_c0_s20_use_e0_exclude_c0_s20[3:0];
wire direct_out_b10000130_c0_s22_use_e0_exclude_c0_s22;
wire direct_out_b10000130_c0_s23_use_e0_exclude_c0_s23;
wire direct_out_b10000130_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b10000130_c0_s23_use_e0_exclude_c0_s23 & direct_out_b10000130_c0_s22_use_e0_exclude_c0_s22);
wire direct_out_b10000130_c0_s25_use_e0_exclude_c0_s25;
wire direct_out_b10000130_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b10000130_c0_s24_use_e0_exclude_c0_s24 & direct_out_b10000130_c0_s25_use_e0_exclude_c0_s25);
wire direct_out_b10000130_c0_s27_use_e0_exclude_c0_s27;
wire direct_out_b10000130_c0_s28_use_e0_exclude_c0_s28 = (direct_out_b10000130_c0_s26_use_e0_exclude_c0_s26 & direct_out_b10000130_c0_s27_use_e0_exclude_c0_s27);
wire direct_out_b10000130_c0_s29_use_e0_exclude_c0_s29;
wire direct_out_b10000130_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b10000130_c0_s28_use_e0_exclude_c0_s28 & direct_out_b10000130_c0_s29_use_e0_exclude_c0_s29);
wire direct_out_b10000130_c0_s31_use_e0_exclude_c0_s31;
wire direct_out_b10000130_c0_s32_use_e0_exclude_c0_s32 = (direct_out_b10000130_c0_s30_use_e0_exclude_c0_s30 & direct_out_b10000130_c0_s31_use_e0_exclude_c0_s31);
wire direct_out_b10000130_c0_s33_use_e0_exclude_c0_s33;
wire direct_out_b10000130_c0_s34_use_e0_exclude_c0_s34;
wire direct_out_b10000130_c0_s35_use_e0_exclude_c0_s35 = (!direct_out_b10000130_c0_s33_use_e0_exclude_c0_s33);
wire direct_out_b10000130_c0_s36_use_e0_exclude_c0_s36 = (direct_out_b10000130_c0_s35_use_e0_exclude_c0_s35 | direct_out_b10000130_c0_s34_use_e0_exclude_c0_s34);
wire [31:0] direct_out_b10000130_c0_s37_use_e0_exclude_c0_s37;
wire direct_out_b10000130_c0_s38_use_e0_exclude_c0_s38 = direct_out_b10000130_c0_s37_use_e0_exclude_c0_s37[0];
wire direct_out_b10000130_c0_s39_use_e0_exclude_c0_s39;
wire direct_out_b10000130_c0_s40_use_e0_exclude_c0_s40 = (direct_out_b10000130_c0_s7_use_e0_exclude_c0_s7 & direct_out_b10000130_c0_s39_use_e0_exclude_c0_s39);
wire direct_out_b10000130_c1_s2_use_e1_exclude_c1_s2;
wire blk10000131_r0_live = blk10000131_r0_token_q;
wire [1:0] blk10000131_commit = {1'd0, blk10000131_r0_live};
wire [7:0] direct_out_b10000131_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000131_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b10000131_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000131_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire [11:0] direct_out_b10000131_c0_s2_use_e0_exclude_c0_s2 = (initial_r4291_read >> 20);
wire [3:0] direct_out_b10000131_c0_s3_use_e0_exclude_c0_s3 = direct_out_b10000131_c0_s2_use_e0_exclude_c0_s2[3:0];
wire direct_out_b10000131_c0_s4_use_e0_exclude_c0_s4 = (!(|{{28{1'b0}}, direct_out_b10000131_c0_s3_use_e0_exclude_c0_s3}));
wire [4:0] direct_out_b10000131_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000131_c0_s4_use_e0_exclude_c0_s4 ? 5'd16 : {{1{1'b0}}, direct_out_b10000131_c0_s3_use_e0_exclude_c0_s3});
wire [7:0] direct_out_b10000131_c0_s6_use_e0_exclude_c0_s6 = (initial_r4291_read >> 24);
wire [3:0] direct_out_b10000131_c0_s7_use_e0_exclude_c0_s7 = direct_out_b10000131_c0_s6_use_e0_exclude_c0_s6[3:0];
wire blk10000132_r0_live = blk10000132_r0_token_q;
wire blk10000133_r0_live = blk10000133_r0_token_q;
wire blk10000133_r0_c0_active = (blk10000133_r0_live & (!(|scalar_stage_r0)));
wire blk10000133_r0_c1_active = (blk10000133_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk10000133_r0_c2_active = (blk10000133_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk10000133_r0_c3_active = (blk10000133_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [3:0] blk10000133_commit = {blk10000133_r0_c3_active, blk10000133_r0_c2_active, blk10000133_r0_c1_active, blk10000133_r0_c0_active};
wire [14:0] direct_out_b10000133_c0_s0_use_e0_exclude_c0_s0;
wire [1:0] direct_out_b10000133_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b10000133_c0_s4_use_e0_exclude_c0_s4 = direct_out_b10000133_c0_s3_use_e0_exclude_c0_s3[0];
wire blk10000134_r0_live = blk10000134_r0_token_q;
wire [7:0] direct_out_b10000134_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000134_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b10000134_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000134_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire blk10000136_r0_live = blk10000136_r0_token_q;
wire blk10000136_r0_c0_active = (blk10000136_r0_live & (!(|scalar_stage_r0)));
wire blk10000136_r0_c1_active = (blk10000136_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk10000136_r0_c2_active = (blk10000136_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk10000136_r0_c3_active = (blk10000136_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [3:0] blk10000136_commit = {blk10000136_r0_c3_active, blk10000136_r0_c2_active, blk10000136_r0_c1_active, blk10000136_r0_c0_active};
wire [14:0] direct_out_b10000136_c0_s0_use_e0_exclude_c0_s0;
wire [11:0] direct_out_b10000136_c0_s2_use_e0_exclude_c0_s2 = (initial_r4291_read >> 20);
wire [3:0] direct_out_b10000136_c0_s3_use_e0_exclude_c0_s3 = direct_out_b10000136_c0_s2_use_e0_exclude_c0_s2[3:0];
wire direct_out_b10000136_c0_s4_use_e0_exclude_c0_s4 = (!(|{{28{1'b0}}, direct_out_b10000136_c0_s3_use_e0_exclude_c0_s3}));
wire [4:0] direct_out_b10000136_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000136_c0_s4_use_e0_exclude_c0_s4 ? 5'd16 : {{1{1'b0}}, direct_out_b10000136_c0_s3_use_e0_exclude_c0_s3});
wire [1:0] direct_out_b10000136_c0_s7_use_e0_exclude_c0_s7;
wire direct_out_b10000136_c0_s9_use_e0_exclude_c0_s9 = direct_out_b10000136_c0_s7_use_e0_exclude_c0_s7[0];
wire [7:0] direct_out_b10000136_c0_s10_use_e0_exclude_c0_s10 = (initial_r4291_read >> 24);
wire [3:0] direct_out_b10000136_c0_s11_use_e0_exclude_c0_s11 = direct_out_b10000136_c0_s10_use_e0_exclude_c0_s10[3:0];
wire blk10000137_r0_live = blk10000137_r0_token_q;
wire blk10000137_r0_c0_commit = (blk10000137_r0_live & stream_pin_endpoint2_available);
wire [1:0] blk10000137_commit = {1'd0, blk10000137_r0_c0_commit};
wire [31:0] direct_out_b10000137_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b10000137_c0_s2_use_e0_exclude_c0_s2 = ($signed(32'd4294967295) < $signed(direct_out_b10000137_c0_s1_use_e0_exclude_c0_s1));
wire [31:0] direct_out_b10000137_c0_s5_use_e0_exclude_c0_s5;
wire [31:0] direct_out_b10000137_c0_s13_use_e0_exclude_c0_s13 = {{31{1'b0}}, direct_out_b10000137_c0_s2_use_e0_exclude_c0_s2};
wire blk10000137_c0_branch_use_e0;
wire blk10000138_r0_live = blk10000138_r0_token_q;
wire blk10000138_c0_branch_use_e0;
wire blk10000139_r0_live = blk10000139_r0_token_q;
wire [1:0] blk10000139_commit = {1'd0, blk10000139_r0_live};
wire blk10000139_c0_branch_use_e0;
wire blk10000139_c0_branch_1t_use_e0;
wire blk10000139_c0_branch_1f_use_e0;
wire blk10000139_c0_branch_0f_use_e0;
wire blk10000139_c0_branch_2t_use_e0;
wire blk10000139_c0_branch_2f_use_e0;
wire blk10000142_r0_live = blk10000142_r0_token_q;
wire direct_out_b10000142_c0_s1_use_e0_exclude_c0_s1;
wire blk10000145_r0_live = blk10000145_r0_token_q;
wire blk10000145_c0_branch_use_e0;
wire blk10000145_c0_branch_1t_use_e0;
wire blk10000145_c0_branch_1f_use_e0;
wire blk10000145_c0_branch_0f_use_e0;
wire blk10000150_r0_live = blk10000150_r0_token_q;
wire direct_out_b10000150_c0_s0_use_e0_exclude_c0_s0;
wire blk10000150_c0_branch_use_e0 = (!direct_out_b10000150_c0_s0_use_e0_exclude_c0_s0);
wire blk10000153_r0_live = blk10000153_r0_token_q;
wire [10:0] direct_out_b10000153_c0_s0_use_e0_exclude_c0_s0;
wire [12:0] direct_out_b10000153_c0_s1_use_e0_exclude_c0_s1;
wire [13:0] direct_out_b10000153_c0_s2_use_e0_exclude_c0_s2 = ({{3{1'b0}}, direct_out_b10000153_c0_s0_use_e0_exclude_c0_s0} + {{1{1'b0}}, direct_out_b10000153_c0_s1_use_e0_exclude_c0_s1});
wire [14:0] direct_out_b10000153_c0_s3_use_e0_exclude_c0_s3;
wire [13:0] direct_out_b10000153_c0_s4_use_e0_exclude_c0_s4;
wire [13:0] direct_out_b10000153_c0_s5_use_e0_exclude_c0_s5;
wire [15:0] direct_out_b10000153_c0_s6_use_e0_exclude_c0_s6 = ({{1{1'b0}}, direct_out_b10000153_c0_s3_use_e0_exclude_c0_s3} - {{2{1'b0}}, direct_out_b10000153_c0_s5_use_e0_exclude_c0_s5});
wire [14:0] direct_out_b10000153_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b10000153_c0_s4_use_e0_exclude_c0_s4} - {{4{1'b0}}, direct_out_b10000153_c0_s0_use_e0_exclude_c0_s0});
wire [15:0] direct_out_b10000153_c0_s8_use_e0_exclude_c0_s8 = ({{1{1'b0}}, direct_out_b10000153_c0_s3_use_e0_exclude_c0_s3} - {{3{1'b0}}, direct_out_b10000153_c0_s1_use_e0_exclude_c0_s1});
wire direct_out_b10000153_c0_s9_use_e0_exclude_c0_s9;
wire [15:0] direct_out_b10000153_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b10000153_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000153_c0_s6_use_e0_exclude_c0_s6 : {{1{(($signed(direct_out_b10000153_c0_s7_use_e0_exclude_c0_s7) < 15'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000153_c0_s7_use_e0_exclude_c0_s7});
wire direct_out_b10000153_c0_s11_use_e0_exclude_c0_s11;
wire [15:0] direct_out_b10000153_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b10000153_c0_s11_use_e0_exclude_c0_s11 ? direct_out_b10000153_c0_s8_use_e0_exclude_c0_s8 : direct_out_b10000153_c0_s10_use_e0_exclude_c0_s10);
wire blk10000153_c0_branch_use_e0;
wire [31:0] phi_resize_b153_r4526_to_b156_e0_use_e0 = {{16{(($signed(direct_out_b10000153_c0_s12_use_e0_exclude_c0_s12) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000153_c0_s12_use_e0_exclude_c0_s12};
wire blk10000154_r0_live = blk10000154_r0_token_q;
wire blk10000156_r0_live = blk10000156_r0_token_q;
wire [1:0] blk10000156_commit = {1'd0, blk10000156_r0_live};
wire direct_out_b10000156_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000156_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b10000156_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b10000156_c0_s1_use_e0_exclude_c0_s1 & direct_out_b10000156_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b10000156_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b10000156_c0_s4_use_e0_exclude_c0_s4;
wire direct_out_b10000156_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b10000156_c0_s4_use_e0_exclude_c0_s4 | direct_out_b10000156_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b10000156_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b10000156_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b10000156_c0_s6_use_e0_exclude_c0_s6 ? direct_out_b10000156_c0_s2_use_e0_exclude_c0_s2 : direct_out_b10000156_c0_s5_use_e0_exclude_c0_s5);
wire direct_out_b10000156_c0_s8_use_e0_exclude_c0_s8;
wire direct_out_b10000156_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b10000156_c0_s8_use_e0_exclude_c0_s8 | direct_out_b10000156_c0_s7_use_e0_exclude_c0_s7);
wire blk10000157_r0_live = blk10000157_r0_token_q;
wire blk10000157_r0_c0_commit = (blk10000157_r0_live & stream_pin_endpoint2_available);
wire blk10000158_r0_live = blk10000158_r0_token_q;
wire blk10000158_r0_c0_commit = (blk10000158_r0_live & stream_pin_endpoint2_available);
wire blk10000159_r0_live = blk10000159_r0_token_q;
wire blk10000159_r0_c0_commit = (blk10000159_r0_live & stream_pin_endpoint2_available);
wire blk10000160_r0_live = blk10000160_r0_token_q;
wire blk10000160_r0_c0_active = (blk10000160_r0_live & (!scalar_stage_r0[0]));
wire blk10000160_r0_c1_active = (blk10000160_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk10000160_r0_c2_active = (blk10000160_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire blk10000160_r0_c1_commit = (blk10000160_r0_c1_active & stream_pin_endpoint2_available);
wire [2:0] blk10000160_commit = {blk10000160_r0_c2_active, blk10000160_r0_c1_commit, blk10000160_r0_c0_active};
wire blk10000160_r0_step = (blk10000160_r0_live & ((!blk10000160_r0_c1_active) | stream_pin_endpoint2_available));
wire [15:0] direct_out_b10000160_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b10000160_c0_s1_use_e0_exclude_c0_s1 = direct_out_b10000160_c0_s0_use_e0_exclude_c0_s0[7:0];
wire [8:0] direct_out_b10000160_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b10000160_c0_s1_use_e0_exclude_c0_s1} << 1);
wire [10:0] direct_out_b10000160_c0_s3_use_e0_exclude_c0_s3 = ({{3{1'b0}}, direct_out_b10000160_c0_s1_use_e0_exclude_c0_s1} << 3);
wire [11:0] direct_out_b10000160_c0_s4_use_e0_exclude_c0_s4 = ({{3{1'b0}}, direct_out_b10000160_c0_s2_use_e0_exclude_c0_s2} + {{1{1'b0}}, direct_out_b10000160_c0_s3_use_e0_exclude_c0_s3});
wire [19:0] direct_out_b10000160_c0_s5_use_e0_exclude_c0_s5;
wire [3:0] direct_out_b10000160_c0_s6_use_e0_exclude_c0_s6 = direct_out_b10000160_c0_s5_use_e0_exclude_c0_s5[3:0];
wire [11:0] direct_out_b10000160_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b10000160_c0_s4_use_e0_exclude_c0_s4 + {{8{1'b0}}, direct_out_b10000160_c0_s6_use_e0_exclude_c0_s6});
wire [12:0] direct_out_b10000160_c0_s8_use_e0_exclude_c0_s8 = ({{1{1'b0}}, direct_out_b10000160_c0_s7_use_e0_exclude_c0_s7} << 1);
wire [25:0] direct_out_b10000160_c0_s9_use_e0_exclude_c0_s9;
wire [26:0] direct_out_b10000160_c0_s10_use_e0_exclude_c0_s10 = ({{14{1'b0}}, direct_out_b10000160_c0_s8_use_e0_exclude_c0_s8} + {{1{1'b0}}, direct_out_b10000160_c0_s9_use_e0_exclude_c0_s9});
wire [30:0] direct_out_b10000160_c0_s11_use_e0_exclude_c0_s11 = ({{4{1'b0}}, direct_out_b10000160_c0_s10_use_e0_exclude_c0_s10} << 4);
wire [27:0] direct_out_b10000160_c0_s12_use_e0_exclude_c0_s12 = ({{1{1'b0}}, direct_out_b10000160_c0_s10_use_e0_exclude_c0_s10} << 1);
wire [29:0] direct_out_b10000160_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b10000160_c0_s11_use_e0_exclude_c0_s11[29:0] - {{2{1'b0}}, direct_out_b10000160_c0_s12_use_e0_exclude_c0_s12});
wire [5:0] direct_out_b10000160_c0_s14_use_e0_exclude_c0_s14 = direct_out_b10000160_c0_s9_use_e0_exclude_c0_s9[5:0];
wire [31:0] direct_out_b10000160_c1_s0_use_e1_exclude_c1_s0;
wire [4:0] direct_out_b10000160_c1_s1_use_e1_exclude_c1_s1 = direct_out_b10000160_c1_s0_use_e1_exclude_c1_s0[4:0];
wire [1:0] direct_out_b10000160_c1_s4_use_e1_exclude_c1_s4;
wire direct_out_b10000160_c1_s5_use_e1_exclude_c1_s5 = (!(|{{30{1'b0}}, direct_out_b10000160_c1_s4_use_e1_exclude_c1_s4}));
wire direct_out_b10000160_c1_s6_use_e1_exclude_c1_s6;
wire direct_out_b10000160_c1_s7_use_e1_exclude_c1_s7 = (direct_out_b10000160_c1_s6_use_e1_exclude_c1_s6 | direct_out_b10000160_c1_s5_use_e1_exclude_c1_s5);
wire blk10000161_r0_live = blk10000161_r0_token_q;
wire [1:0] blk10000161_commit = {1'd0, blk10000161_r0_live};
wire [31:0] memory_piece_b161_s0_c0_r0_use_e0_exclude_c0_s1;
wire [13:0] direct_out_b10000161_c0_s1_use_e0_exclude_c0_s1 = (memory_piece_b161_s0_c0_r0_use_e0_exclude_c0_s1 >> 18);
wire [5:0] direct_out_b10000161_c0_s2_use_e0_exclude_c0_s2 = direct_out_b10000161_c0_s1_use_e0_exclude_c0_s1[5:0];
wire [31:0] memory_piece_b161_s0_c0_r0_use_e0_exclude_c0_s3;
wire [19:0] direct_out_b10000161_c0_s3_use_e0_exclude_c0_s3 = (memory_piece_b161_s0_c0_r0_use_e0_exclude_c0_s3 >> 12);
wire [5:0] direct_out_b10000161_c0_s4_use_e0_exclude_c0_s4 = direct_out_b10000161_c0_s3_use_e0_exclude_c0_s3[5:0];
wire [31:0] memory_piece_b161_s0_c0_r1_use_e0_exclude_c0_s5;
wire [7:0] direct_out_b10000161_c0_s5_use_e0_exclude_c0_s5 = memory_piece_b161_s0_c0_r1_use_e0_exclude_c0_s5[7:0];
wire [31:0] memory_piece_b161_s0_c0_r0_use_e0_exclude_c0_s6;
wire [7:0] direct_out_b10000161_c0_s6_use_e0_exclude_c0_s6 = (memory_piece_b161_s0_c0_r0_use_e0_exclude_c0_s6 >> 24);
wire [3:0] direct_out_b10000161_c0_s7_use_e0_exclude_c0_s7 = direct_out_b10000161_c0_s6_use_e0_exclude_c0_s6[3:0];
wire direct_out_b10000161_c0_s8_use_e0_exclude_c0_s8;
wire direct_out_b10000161_c0_s9_use_e0_exclude_c0_s9;
wire direct_out_b10000161_c0_s10_use_e0_exclude_c0_s10;
wire direct_out_b10000161_c0_s11_use_e0_exclude_c0_s11;
wire direct_out_b10000161_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b10000161_c0_s9_use_e0_exclude_c0_s9 | direct_out_b10000161_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b10000161_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b10000161_c0_s11_use_e0_exclude_c0_s11 | direct_out_b10000161_c0_s10_use_e0_exclude_c0_s10);
wire direct_out_b10000161_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b10000161_c0_s13_use_e0_exclude_c0_s13 | direct_out_b10000161_c0_s12_use_e0_exclude_c0_s12);
wire blk10000162_r0_live = blk10000162_r0_token_q;
wire [1:0] blk10000162_commit = {1'd0, blk10000162_r0_live};
wire direct_out_b10000162_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b10000162_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b10000162_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b10000162_c0_s1_use_e0_exclude_c0_s1 | direct_out_b10000162_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b10000162_c0_s3_use_e0_exclude_c0_s3;
wire blk10000163_r0_live = blk10000163_r0_token_q;
wire [1:0] blk10000163_commit = {1'd0, blk10000163_r0_live};
wire blk10000164_r0_live = blk10000164_r0_token_q;
wire [1:0] blk10000164_commit = {1'd0, blk10000164_r0_live};
wire direct_out_b10000164_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b10000164_c0_s1_use_e0_exclude_c0_s1 = ({{31{1'b0}}, direct_out_b10000164_c0_s0_use_e0_exclude_c0_s0} ^ 32'd1);
wire direct_out_b10000164_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b10000164_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000164_c0_s1_use_e0_exclude_c0_s1[0] | direct_out_b10000164_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b10000164_c0_s4_use_e0_exclude_c0_s4;
wire blk10000165_r0_live = blk10000165_r0_token_q;
wire [1:0] blk10000165_commit = {1'd0, blk10000165_r0_live};
wire blk10000166_r0_live = blk10000166_r0_token_q;
wire direct_out_b10000166_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b10000166_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b10000166_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b10000166_c0_s1_use_e0_exclude_c0_s1[0] | direct_out_b10000166_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b10000166_c0_s3_use_e0_exclude_c0_s3;
wire blk10000167_r0_live = blk10000167_r0_token_q;
wire [1:0] blk10000167_commit = {1'd0, blk10000167_r0_live};
wire blk10000168_r0_live = blk10000168_r0_token_q;
wire [1:0] blk10000168_commit = {1'd0, blk10000168_r0_live};
wire [27:0] direct_out_b10000168_c0_s0_use_e0_exclude_c0_s0 = (initial_r4291_read >> 4);
wire [15:0] direct_out_b10000168_c0_s1_use_e0_exclude_c0_s1 = direct_out_b10000168_c0_s0_use_e0_exclude_c0_s0[15:0];
wire [15:0] direct_out_b10000168_c0_s2_use_e0_exclude_c0_s2;
wire [15:0] direct_out_b10000168_c0_s3_use_e0_exclude_c0_s3;
wire [16:0] direct_out_b10000168_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, direct_out_b10000168_c0_s3_use_e0_exclude_c0_s3} + 17'd131042);
wire [16:0] direct_out_b10000168_c0_s5_use_e0_exclude_c0_s5 = ({{1{1'b0}}, direct_out_b10000168_c0_s3_use_e0_exclude_c0_s3} + 17'd131040);
wire [15:0] direct_out_b10000168_c0_s7_use_e0_exclude_c0_s7;
wire blk10000168_c0_branch_use_e0 = ($unsigned({{16{1'b0}}, direct_out_b10000168_c0_s2_use_e0_exclude_c0_s2}) != $unsigned({{16{1'b0}}, direct_out_b10000168_c0_s1_use_e0_exclude_c0_s1}));
wire [31:0] phi_resize_b168_r4163_to_b28_e0_use_e0 = {{15{(($signed(direct_out_b10000168_c0_s5_use_e0_exclude_c0_s5) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000168_c0_s5_use_e0_exclude_c0_s5};
wire [31:0] phi_resize_b168_r4164_to_b28_e0_use_e0 = {{15{(($signed(direct_out_b10000168_c0_s4_use_e0_exclude_c0_s4) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000168_c0_s4_use_e0_exclude_c0_s4};
wire [31:0] phi_resize_b168_r4177_to_b28_e0_use_e0 = {{16{1'b0}}, direct_out_b10000168_c0_s7_use_e0_exclude_c0_s7};
wire blk10000169_r0_live = blk10000169_r0_token_q;
wire [23:0] direct_out_b10000169_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b10000169_c0_s1_use_e0_exclude_c0_s1 = direct_out_b10000169_c0_s0_use_e0_exclude_c0_s0[7:0];
wire [7:0] direct_out_b10000169_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b10000169_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{24{(($signed(direct_out_b10000169_c0_s2_use_e0_exclude_c0_s2) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000169_c0_s2_use_e0_exclude_c0_s2}) != $unsigned({{24{(($signed(direct_out_b10000169_c0_s1_use_e0_exclude_c0_s1) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000169_c0_s1_use_e0_exclude_c0_s1}));
wire direct_out_b10000169_c0_s5_use_e0_exclude_c0_s5;
wire [7:0] direct_out_b10000169_c0_s6_use_e0_exclude_c0_s6 = direct_out_b10000169_c0_s0_use_e0_exclude_c0_s0[7:0];
wire [1:0] phi_resize_b169_r4161_to_b28_e0_use_e0 = {{1{1'b0}}, direct_out_b10000169_c0_s5_use_e0_exclude_c0_s5};
wire blk10000170_decision_last_active;
wire blk10000170_admission_first = blk10000170_admission_first_q;
wire blk10000170_token_last_token_s0_value = (blk10000170_token_last_token_s0 | blk10000170_decision_last_active);
wire blk10000170_r0_candidate;
wire blk10000170_r0_admit;
wire blk10000170_r0_candidate_next;
wire blk10000170_r0_live = blk10000170_r0_token_q;
wire blk10000170_r0_c1_active = (blk10000170_r0_live & (($unsigned(blk10000170_phase_q) == $unsigned(1'd1)) & (((blk10000170_valid_q >> 1'd0) & 1'b1) != 1'b0)));
wire blk10000170_r0_c2_active = (blk10000170_r0_live & ((!blk10000170_phase_q) & (((blk10000170_valid_q >> 1'd0) & 1'b1) != 1'b0)));
wire blk10000170_r0_c0_selected = (blk10000170_r0_admit & blk10000170_r0_live);
wire blk10000170_r0_c1_selected = (blk10000170_r0_c1_active & blk10000170_r0_live);
wire blk10000170_r0_c2_selected = (blk10000170_r0_c2_active & blk10000170_r0_live);
wire [2:0] blk10000170_commit = {blk10000170_r0_c2_selected, blk10000170_r0_c1_selected, blk10000170_r0_c0_selected};
wire [31:0] pipeline_b170_v4588_g0_read_e0_w32s;
wire direct_out_b10000170_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(pipeline_b170_v4588_g0_read_e0_w32s) == $unsigned({{27{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u}));
wire [5:0] direct_out_b10000170_c0_s4_use_e0_exclude_c0_s4;
wire [31:0] direct_out_b10000170_c0_s5_use_e0_exclude_c0_s5 = (pipeline_b170_v4588_g0_read_e0_w32s - {{27{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u});
wire [31:0] direct_out_b10000170_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b10000170_c0_s2_use_e0_exclude_c0_s2 ? {{26{1'b0}}, direct_out_b10000170_c0_s4_use_e0_exclude_c0_s4} : direct_out_b10000170_c0_s5_use_e0_exclude_c0_s5);
wire direct_out_b10000170_c0_s10_use_e0_exclude_c0_s10 = ($unsigned(direct_out_b10000170_c0_s6_use_e0_exclude_c0_s6) < $unsigned(32'd16));
wire [4:0] direct_out_b10000170_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b10000170_c0_s10_use_e0_exclude_c0_s10 ? direct_out_b10000170_c0_s6_use_e0_exclude_c0_s6[4:0] : 5'd16);
wire [31:0] pipeline_b170_v4587_g0_read_e0_w32s;
wire direct_out_b10000170_c0_s12_use_e0_exclude_c0_s12 = ($unsigned(pipeline_b170_v4587_g0_read_e0_w32s) == $unsigned({{27{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u}));
wire [4:0] direct_out_b10000170_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b10000170_c0_s12_use_e0_exclude_c0_s12 ? 5'd4 : direct_out_b10000170_c0_s11_use_e0_exclude_c0_s11);
wire [31:0] direct_out_b10000170_c0_s14_use_e0_exclude_c0_s14 = (pipeline_b170_v4591_g0_read_e0_w32s - {{27{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u});
wire [2:0] direct_out_b10000170_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b10000170_c0_s12_use_e0_exclude_c0_s12 ? 3'd2 : 3'd5);
wire direct_out_b10000170_c0_s16_use_e0_exclude_c0_s16 = ($unsigned({{29{1'b0}}, direct_out_b10000170_c0_s15_use_e0_exclude_c0_s15}) == $unsigned(32'd5));
wire [7:0] pipeline_b170_v4593_g0_read_e0_w8s;
wire [7:0] direct_out_b10000170_c0_s18_use_e0_exclude_c0_s18 = (8'd16 - pipeline_b170_v4593_g0_read_e0_w8s);
wire [7:0] pipeline_b170_v4592_g0_read_e0_w8s;
wire [7:0] direct_out_b10000170_c0_s19_use_e0_exclude_c0_s19 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s18_use_e0_exclude_c0_s18 : pipeline_b170_v4592_g0_read_e0_w8s);
wire [4:0] direct_out_b10000170_c0_s21_use_e0_exclude_c0_s21 = ({{1{1'b0}}, direct_out_b10000170_c0_s19_use_e0_exclude_c0_s19} >> 3);
wire [2:0] direct_out_b10000170_c0_s23_use_e0_exclude_c0_s23 = direct_out_b10000170_c0_s19_use_e0_exclude_c0_s19[2:0];
wire [5:0] direct_out_b10000170_c0_s24_use_e0_exclude_c0_s24 = ({{3{1'b0}}, direct_out_b10000170_c0_s23_use_e0_exclude_c0_s23} << 3);
wire [31:0] pipeline_b170_v4594_g0_read_e0_w32s;
wire [31:0] pipeline_b170_v4602_g0_read_e0_w32s;
wire [31:0] direct_out_b10000170_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? pipeline_b170_v4594_g0_read_e0_w32s : pipeline_b170_v4602_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4595_g0_read_e0_w32s;
wire [31:0] pipeline_b170_v4603_g0_read_e0_w32s;
wire [31:0] direct_out_b10000170_c0_s27_use_e0_exclude_c0_s27 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? pipeline_b170_v4595_g0_read_e0_w32s : pipeline_b170_v4603_g0_read_e0_w32s);
wire direct_out_b10000170_c0_s28_use_e0_exclude_c0_s28 = ($unsigned({{27{1'b0}}, direct_out_b10000170_c0_s21_use_e0_exclude_c0_s21}) == $unsigned(32'd1));
wire direct_out_b10000170_c0_s29_use_e0_exclude_c0_s29 = ($unsigned({{27{1'b0}}, direct_out_b10000170_c0_s21_use_e0_exclude_c0_s21}) == $unsigned(32'd3));
wire direct_out_b10000170_c0_s30_use_e0_exclude_c0_s30 = (!(|{{27{1'b0}}, direct_out_b10000170_c0_s21_use_e0_exclude_c0_s21}));
wire direct_out_b10000170_c0_s31_use_e0_exclude_c0_s31 = (direct_out_b10000170_c0_s30_use_e0_exclude_c0_s30 | direct_out_b10000170_c0_s28_use_e0_exclude_c0_s28);
wire direct_out_b10000170_c0_s32_use_e0_exclude_c0_s32 = ($unsigned({{27{1'b0}}, direct_out_b10000170_c0_s21_use_e0_exclude_c0_s21}) == $unsigned(32'd4));
wire [31:0] pipeline_b170_v4596_g0_read_e0_w32s;
wire [31:0] pipeline_b170_v4604_g0_read_e0_w32s;
wire [31:0] direct_out_b10000170_c0_s33_use_e0_exclude_c0_s33 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? pipeline_b170_v4596_g0_read_e0_w32s : pipeline_b170_v4604_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s34_use_e0_exclude_c0_s34 = (direct_out_b10000170_c0_s28_use_e0_exclude_c0_s28 ? direct_out_b10000170_c0_s26_use_e0_exclude_c0_s26 : direct_out_b10000170_c0_s33_use_e0_exclude_c0_s33);
wire direct_out_b10000170_c0_s35_use_e0_exclude_c0_s35 = (direct_out_b10000170_c0_s32_use_e0_exclude_c0_s32 | direct_out_b10000170_c0_s29_use_e0_exclude_c0_s29);
wire [31:0] pipeline_b170_v4597_g0_read_e0_w32s;
wire [31:0] pipeline_b170_v4605_g0_read_e0_w32s;
wire [31:0] direct_out_b10000170_c0_s36_use_e0_exclude_c0_s36 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? pipeline_b170_v4597_g0_read_e0_w32s : pipeline_b170_v4605_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s37_use_e0_exclude_c0_s37 = (direct_out_b10000170_c0_s28_use_e0_exclude_c0_s28 ? direct_out_b10000170_c0_s27_use_e0_exclude_c0_s27 : direct_out_b10000170_c0_s36_use_e0_exclude_c0_s36);
wire direct_out_b10000170_c0_s38_use_e0_exclude_c0_s38 = ($unsigned({{27{1'b0}}, direct_out_b10000170_c0_s21_use_e0_exclude_c0_s21}) == $unsigned(32'd2));
wire direct_out_b10000170_c0_s39_use_e0_exclude_c0_s39 = (direct_out_b10000170_c0_s38_use_e0_exclude_c0_s38 | direct_out_b10000170_c0_s31_use_e0_exclude_c0_s31);
wire direct_out_b10000170_c0_s40_use_e0_exclude_c0_s40 = ($unsigned({{27{1'b0}}, direct_out_b10000170_c0_s21_use_e0_exclude_c0_s21}) == $unsigned(32'd5));
wire direct_out_b10000170_c0_s41_use_e0_exclude_c0_s41 = (direct_out_b10000170_c0_s40_use_e0_exclude_c0_s40 | direct_out_b10000170_c0_s32_use_e0_exclude_c0_s32);
wire [7:0] direct_out_b10000170_c0_s42_use_e0_exclude_c0_s42 = ({{3{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u} << 3);
wire direct_out_b10000170_c0_s43_use_e0_exclude_c0_s43 = ($unsigned({{27{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u}) < $unsigned(32'd8));
wire [3:0] pipeline_b170_v4589_g0_read_e0_w4u;
wire [3:0] direct_out_b10000170_c0_s44_use_e0_exclude_c0_s44 = (direct_out_b10000170_c0_s43_use_e0_exclude_c0_s43 ? pipeline_b170_v4589_g0_read_e0_w4u : 4'd8);
wire [6:0] direct_out_b10000170_c0_s45_use_e0_exclude_c0_s45 = ({{3{1'b0}}, direct_out_b10000170_c0_s44_use_e0_exclude_c0_s44} << 3);
wire direct_out_b10000170_c0_s46_use_e0_exclude_c0_s46 = (direct_out_b10000170_c0_s29_use_e0_exclude_c0_s29 | direct_out_b10000170_c0_s39_use_e0_exclude_c0_s39);
wire [28:0] direct_out_b10000170_c0_s47_use_e0_exclude_c0_s47 = ({{23{1'b0}}, direct_out_b10000170_c0_s24_use_e0_exclude_c0_s24} >> 3);
wire direct_out_b10000170_c0_s48_use_e0_exclude_c0_s48 = direct_out_b10000170_c0_s47_use_e0_exclude_c0_s47[0];
wire [6:0] direct_out_b10000170_c0_s49_use_e0_exclude_c0_s49 = (7'd64 - {{1{1'b0}}, direct_out_b10000170_c0_s24_use_e0_exclude_c0_s24});
wire [28:0] direct_out_b10000170_c0_s50_use_e0_exclude_c0_s50 = ({{22{1'b0}}, direct_out_b10000170_c0_s49_use_e0_exclude_c0_s49} >> 3);
wire direct_out_b10000170_c0_s51_use_e0_exclude_c0_s51 = direct_out_b10000170_c0_s50_use_e0_exclude_c0_s50[0];
wire [27:0] direct_out_b10000170_c0_s53_use_e0_exclude_c0_s53 = ({{22{1'b0}}, direct_out_b10000170_c0_s24_use_e0_exclude_c0_s24} >> 4);
wire direct_out_b10000170_c0_s54_use_e0_exclude_c0_s54 = direct_out_b10000170_c0_s53_use_e0_exclude_c0_s53[0];
wire [6:0] direct_out_b10000170_c0_s55_use_e0_exclude_c0_s55 = (7'd0 - {{1{1'b0}}, direct_out_b10000170_c0_s24_use_e0_exclude_c0_s24});
wire [28:0] direct_out_b10000170_c0_s56_use_e0_exclude_c0_s56 = ({{25{(($signed(direct_out_b10000170_c0_s55_use_e0_exclude_c0_s55) < 7'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s55_use_e0_exclude_c0_s55} >> 3);
wire direct_out_b10000170_c0_s57_use_e0_exclude_c0_s57 = direct_out_b10000170_c0_s56_use_e0_exclude_c0_s56[0];
wire [27:0] direct_out_b10000170_c0_s58_use_e0_exclude_c0_s58 = ({{21{1'b0}}, direct_out_b10000170_c0_s49_use_e0_exclude_c0_s49} >> 4);
wire direct_out_b10000170_c0_s59_use_e0_exclude_c0_s59 = direct_out_b10000170_c0_s58_use_e0_exclude_c0_s58[0];
wire [11:0] direct_out_b10000170_c0_s60_use_e0_exclude_c0_s60 = (12'd0 - {{4{1'b0}}, direct_out_b10000170_c0_s42_use_e0_exclude_c0_s42});
wire [28:0] direct_out_b10000170_c0_s61_use_e0_exclude_c0_s61 = ({{20{(($signed(direct_out_b10000170_c0_s60_use_e0_exclude_c0_s60) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s60_use_e0_exclude_c0_s60} >> 3);
wire direct_out_b10000170_c0_s62_use_e0_exclude_c0_s62 = direct_out_b10000170_c0_s61_use_e0_exclude_c0_s61[0];
wire [8:0] direct_out_b10000170_c0_s63_use_e0_exclude_c0_s63 = (direct_out_b10000170_c0_s62_use_e0_exclude_c0_s62 ? 9'd256 : 9'd511);
wire [31:0] direct_out_b10000170_c0_s64_use_e0_exclude_c0_s64 = ({{23{(($signed(direct_out_b10000170_c0_s63_use_e0_exclude_c0_s63) < 9'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s63_use_e0_exclude_c0_s63} << 16);
wire [26:0] direct_out_b10000170_c0_s65_use_e0_exclude_c0_s65 = ({{21{1'b0}}, direct_out_b10000170_c0_s24_use_e0_exclude_c0_s24} >> 5);
wire direct_out_b10000170_c0_s66_use_e0_exclude_c0_s66 = direct_out_b10000170_c0_s65_use_e0_exclude_c0_s65[0];
wire [27:0] direct_out_b10000170_c0_s67_use_e0_exclude_c0_s67 = ({{25{(($signed(direct_out_b10000170_c0_s55_use_e0_exclude_c0_s55) < 7'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s55_use_e0_exclude_c0_s55} >> 4);
wire direct_out_b10000170_c0_s68_use_e0_exclude_c0_s68 = direct_out_b10000170_c0_s67_use_e0_exclude_c0_s67[0];
wire [26:0] direct_out_b10000170_c0_s69_use_e0_exclude_c0_s69 = ({{20{1'b0}}, direct_out_b10000170_c0_s49_use_e0_exclude_c0_s49} >> 5);
wire direct_out_b10000170_c0_s70_use_e0_exclude_c0_s70 = direct_out_b10000170_c0_s69_use_e0_exclude_c0_s69[0];
wire [27:0] direct_out_b10000170_c0_s71_use_e0_exclude_c0_s71 = ({{20{(($signed(direct_out_b10000170_c0_s60_use_e0_exclude_c0_s60) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s60_use_e0_exclude_c0_s60} >> 4);
wire direct_out_b10000170_c0_s72_use_e0_exclude_c0_s72 = direct_out_b10000170_c0_s71_use_e0_exclude_c0_s71[0];
wire [31:0] direct_out_b10000170_c0_s73_use_e0_exclude_c0_s73 = (direct_out_b10000170_c0_s72_use_e0_exclude_c0_s72 ? direct_out_b10000170_c0_s64_use_e0_exclude_c0_s64 : {{23{(($signed(direct_out_b10000170_c0_s63_use_e0_exclude_c0_s63) < 9'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s63_use_e0_exclude_c0_s63});
wire [8:0] direct_out_b10000170_c0_s74_use_e0_exclude_c0_s74 = (9'd0 - {{2{1'b0}}, direct_out_b10000170_c0_s45_use_e0_exclude_c0_s45});
wire [28:0] direct_out_b10000170_c0_s75_use_e0_exclude_c0_s75 = ({{20{1'b0}}, direct_out_b10000170_c0_s74_use_e0_exclude_c0_s74} >> 3);
wire direct_out_b10000170_c0_s76_use_e0_exclude_c0_s76 = direct_out_b10000170_c0_s75_use_e0_exclude_c0_s75[0];
wire [8:0] direct_out_b10000170_c0_s77_use_e0_exclude_c0_s77 = (direct_out_b10000170_c0_s76_use_e0_exclude_c0_s76 ? 9'd256 : 9'd511);
wire [31:0] direct_out_b10000170_c0_s78_use_e0_exclude_c0_s78 = ({{23{(($signed(direct_out_b10000170_c0_s77_use_e0_exclude_c0_s77) < 9'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s77_use_e0_exclude_c0_s77} << 16);
wire [26:0] direct_out_b10000170_c0_s79_use_e0_exclude_c0_s79 = ({{25{(($signed(direct_out_b10000170_c0_s55_use_e0_exclude_c0_s55) < 7'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s55_use_e0_exclude_c0_s55} >> 5);
wire direct_out_b10000170_c0_s80_use_e0_exclude_c0_s80 = direct_out_b10000170_c0_s79_use_e0_exclude_c0_s79[0];
wire [26:0] direct_out_b10000170_c0_s82_use_e0_exclude_c0_s82 = ({{20{(($signed(direct_out_b10000170_c0_s60_use_e0_exclude_c0_s60) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s60_use_e0_exclude_c0_s60} >> 5);
wire direct_out_b10000170_c0_s83_use_e0_exclude_c0_s83 = direct_out_b10000170_c0_s82_use_e0_exclude_c0_s82[0];
wire [27:0] direct_out_b10000170_c0_s84_use_e0_exclude_c0_s84 = ({{19{1'b0}}, direct_out_b10000170_c0_s74_use_e0_exclude_c0_s74} >> 4);
wire direct_out_b10000170_c0_s85_use_e0_exclude_c0_s85 = direct_out_b10000170_c0_s84_use_e0_exclude_c0_s84[0];
wire [31:0] direct_out_b10000170_c0_s86_use_e0_exclude_c0_s86 = (direct_out_b10000170_c0_s85_use_e0_exclude_c0_s85 ? direct_out_b10000170_c0_s78_use_e0_exclude_c0_s78 : {{23{(($signed(direct_out_b10000170_c0_s77_use_e0_exclude_c0_s77) < 9'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s77_use_e0_exclude_c0_s77});
wire [31:0] direct_out_b10000170_c0_s87_use_e0_exclude_c0_s87 = (direct_out_b10000170_c0_s83_use_e0_exclude_c0_s83 ? 32'd0 : direct_out_b10000170_c0_s73_use_e0_exclude_c0_s73);
wire [31:0] direct_out_b10000170_c0_s88_use_e0_exclude_c0_s88 = (direct_out_b10000170_c0_s83_use_e0_exclude_c0_s83 ? direct_out_b10000170_c0_s73_use_e0_exclude_c0_s73 : 32'd4294967295);
wire direct_out_b10000170_c0_s89_use_e0_exclude_c0_s89 = (!(|{{29{1'b0}}, direct_out_b10000170_c0_s23_use_e0_exclude_c0_s23}));
wire [6:0] direct_out_b10000170_c0_s90_use_e0_exclude_c0_s90 = (direct_out_b10000170_c0_s12_use_e0_exclude_c0_s12 ? 7'd64 : 7'd0);
wire [26:0] direct_out_b10000170_c0_s91_use_e0_exclude_c0_s91 = ({{18{1'b0}}, direct_out_b10000170_c0_s74_use_e0_exclude_c0_s74} >> 5);
wire direct_out_b10000170_c0_s92_use_e0_exclude_c0_s92 = direct_out_b10000170_c0_s91_use_e0_exclude_c0_s91[0];
wire [31:0] direct_out_b10000170_c0_s93_use_e0_exclude_c0_s93 = (direct_out_b10000170_c0_s92_use_e0_exclude_c0_s92 ? direct_out_b10000170_c0_s86_use_e0_exclude_c0_s86 : 32'd4294967295);
wire [31:0] direct_out_b10000170_c0_s94_use_e0_exclude_c0_s94 = (direct_out_b10000170_c0_s92_use_e0_exclude_c0_s92 ? 32'd0 : direct_out_b10000170_c0_s86_use_e0_exclude_c0_s86);
wire [6:0] direct_out_b10000170_c0_s95_use_e0_exclude_c0_s95 = (direct_out_b10000170_c0_s90_use_e0_exclude_c0_s90 | {{2{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u});
wire [5:0] direct_out_b10000170_c0_s96_use_e0_exclude_c0_s96 = (direct_out_b10000170_c0_s2_use_e0_exclude_c0_s2 ? 6'd32 : 6'd0);
wire [7:0] direct_out_b10000170_c0_s97_use_e0_exclude_c0_s97 = (direct_out_b10000170_c0_s19_use_e0_exclude_c0_s19 + {{3{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u});
wire [6:0] direct_out_b10000170_c0_s98_use_e0_exclude_c0_s98 = ({{1{1'b0}}, direct_out_b10000170_c0_s96_use_e0_exclude_c0_s96} | direct_out_b10000170_c0_s95_use_e0_exclude_c0_s95);
wire direct_out_b10000170_c0_s99_use_e0_exclude_c0_s99 = ($unsigned(32'd8) < $unsigned({{27{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u}));
wire [31:0] direct_out_b10000170_c0_s100_use_e0_exclude_c0_s100 = (pipeline_b170_v4587_g0_read_e0_w32s - {{27{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u});
wire [31:0] direct_out_b10000170_c0_s101_use_e0_exclude_c0_s101 = {{25{1'b0}}, direct_out_b10000170_c0_s98_use_e0_exclude_c0_s98};
wire [31:0] direct_out_b10000170_c0_s102_use_e0_exclude_c0_s102;
wire [31:0] direct_out_b10000170_c0_s103_use_e0_exclude_c0_s103 = {direct_out_b10000170_c0_s102_use_e0_exclude_c0_s102[7:0], direct_out_b10000170_c0_s102_use_e0_exclude_c0_s102[15:8], direct_out_b10000170_c0_s102_use_e0_exclude_c0_s102[23:16], direct_out_b10000170_c0_s102_use_e0_exclude_c0_s102[31:24]};
wire [31:0] direct_out_b10000170_c0_s104_use_e0_exclude_c0_s104;
wire [31:0] direct_out_b10000170_c0_s105_use_e0_exclude_c0_s105 = {direct_out_b10000170_c0_s104_use_e0_exclude_c0_s104[7:0], direct_out_b10000170_c0_s104_use_e0_exclude_c0_s104[15:8], direct_out_b10000170_c0_s104_use_e0_exclude_c0_s104[23:16], direct_out_b10000170_c0_s104_use_e0_exclude_c0_s104[31:24]};
wire [31:0] direct_out_b10000170_c0_s106_use_e0_exclude_c0_s106;
wire [31:0] direct_out_b10000170_c0_s107_use_e0_exclude_c0_s107;
wire [31:0] direct_out_b10000170_c0_s108_use_e0_exclude_c0_s108 = {direct_out_b10000170_c0_s106_use_e0_exclude_c0_s106[7:0], direct_out_b10000170_c0_s106_use_e0_exclude_c0_s106[15:8], direct_out_b10000170_c0_s106_use_e0_exclude_c0_s106[23:16], direct_out_b10000170_c0_s106_use_e0_exclude_c0_s106[31:24]};
wire [31:0] direct_out_b10000170_c0_s109_use_e0_exclude_c0_s109 = {direct_out_b10000170_c0_s107_use_e0_exclude_c0_s107[7:0], direct_out_b10000170_c0_s107_use_e0_exclude_c0_s107[15:8], direct_out_b10000170_c0_s107_use_e0_exclude_c0_s107[23:16], direct_out_b10000170_c0_s107_use_e0_exclude_c0_s107[31:24]};
wire [31:0] direct_out_b10000170_c0_s110_use_e0_exclude_c0_s110;
wire [31:0] direct_out_b10000170_c0_s111_use_e0_exclude_c0_s111 = {direct_out_b10000170_c0_s110_use_e0_exclude_c0_s110[7:0], direct_out_b10000170_c0_s110_use_e0_exclude_c0_s110[15:8], direct_out_b10000170_c0_s110_use_e0_exclude_c0_s110[23:16], direct_out_b10000170_c0_s110_use_e0_exclude_c0_s110[31:24]};
wire [31:0] direct_out_b10000170_c0_s112_use_e0_exclude_c0_s112;
wire [31:0] direct_out_b10000170_c0_s113_use_e0_exclude_c0_s113;
wire [31:0] direct_out_b10000170_c0_s114_use_e0_exclude_c0_s114 = {direct_out_b10000170_c0_s113_use_e0_exclude_c0_s113[7:0], direct_out_b10000170_c0_s113_use_e0_exclude_c0_s113[15:8], direct_out_b10000170_c0_s113_use_e0_exclude_c0_s113[23:16], direct_out_b10000170_c0_s113_use_e0_exclude_c0_s113[31:24]};
wire [31:0] direct_out_b10000170_c0_s115_use_e0_exclude_c0_s115 = {direct_out_b10000170_c0_s112_use_e0_exclude_c0_s112[7:0], direct_out_b10000170_c0_s112_use_e0_exclude_c0_s112[15:8], direct_out_b10000170_c0_s112_use_e0_exclude_c0_s112[23:16], direct_out_b10000170_c0_s112_use_e0_exclude_c0_s112[31:24]};
wire [31:0] direct_out_b10000170_c0_s116_use_e0_exclude_c0_s116;
wire [31:0] direct_out_b10000170_c0_s117_use_e0_exclude_c0_s117 = {direct_out_b10000170_c0_s116_use_e0_exclude_c0_s116[7:0], direct_out_b10000170_c0_s116_use_e0_exclude_c0_s116[15:8], direct_out_b10000170_c0_s116_use_e0_exclude_c0_s116[23:16], direct_out_b10000170_c0_s116_use_e0_exclude_c0_s116[31:24]};
wire [31:0] direct_out_b10000170_c0_s118_use_e0_exclude_c0_s118;
wire [27:0] direct_out_b10000170_c0_s119_use_e0_exclude_c0_s119 = (direct_out_b10000170_c0_s118_use_e0_exclude_c0_s118 >> 4);
wire [5:0] direct_out_b10000170_c0_s120_use_e0_exclude_c0_s120 = direct_out_b10000170_c0_s119_use_e0_exclude_c0_s119[5:0];
wire [31:0] pipeline_b170_v4600_g0_read_e0_w32s;
wire [31:0] direct_out_b10000170_c0_s121_use_e0_exclude_c0_s121 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s103_use_e0_exclude_c0_s103 : pipeline_b170_v4600_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4599_g0_read_e0_w32s;
wire [31:0] direct_out_b10000170_c0_s122_use_e0_exclude_c0_s122 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s105_use_e0_exclude_c0_s105 : pipeline_b170_v4599_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s123_use_e0_exclude_c0_s123 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s108_use_e0_exclude_c0_s108 : pipeline_b170_v4596_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4601_g0_read_e0_w32s;
wire [31:0] direct_out_b10000170_c0_s124_use_e0_exclude_c0_s124 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s109_use_e0_exclude_c0_s109 : pipeline_b170_v4601_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s125_use_e0_exclude_c0_s125 = (direct_out_b10000170_c0_s28_use_e0_exclude_c0_s28 ? direct_out_b10000170_c0_s121_use_e0_exclude_c0_s121 : direct_out_b10000170_c0_s26_use_e0_exclude_c0_s26);
wire [31:0] pipeline_b170_v4598_g0_read_e0_w32s;
wire [31:0] direct_out_b10000170_c0_s126_use_e0_exclude_c0_s126 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s111_use_e0_exclude_c0_s111 : pipeline_b170_v4598_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s127_use_e0_exclude_c0_s127 = (direct_out_b10000170_c0_s28_use_e0_exclude_c0_s28 ? direct_out_b10000170_c0_s122_use_e0_exclude_c0_s122 : direct_out_b10000170_c0_s124_use_e0_exclude_c0_s124);
wire [31:0] direct_out_b10000170_c0_s128_use_e0_exclude_c0_s128 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s114_use_e0_exclude_c0_s114 : pipeline_b170_v4594_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s129_use_e0_exclude_c0_s129 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s115_use_e0_exclude_c0_s115 : pipeline_b170_v4597_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s130_use_e0_exclude_c0_s130 = (direct_out_b10000170_c0_s29_use_e0_exclude_c0_s29 ? direct_out_b10000170_c0_s123_use_e0_exclude_c0_s123 : direct_out_b10000170_c0_s128_use_e0_exclude_c0_s128);
wire [31:0] direct_out_b10000170_c0_s131_use_e0_exclude_c0_s131 = (direct_out_b10000170_c0_s28_use_e0_exclude_c0_s28 ? direct_out_b10000170_c0_s124_use_e0_exclude_c0_s124 : direct_out_b10000170_c0_s27_use_e0_exclude_c0_s27);
wire [31:0] direct_out_b10000170_c0_s132_use_e0_exclude_c0_s132 = (direct_out_b10000170_c0_s28_use_e0_exclude_c0_s28 ? direct_out_b10000170_c0_s126_use_e0_exclude_c0_s126 : direct_out_b10000170_c0_s121_use_e0_exclude_c0_s121);
wire [31:0] direct_out_b10000170_c0_s133_use_e0_exclude_c0_s133 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s117_use_e0_exclude_c0_s117 : pipeline_b170_v4595_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s134_use_e0_exclude_c0_s134 = (direct_out_b10000170_c0_s29_use_e0_exclude_c0_s29 ? direct_out_b10000170_c0_s129_use_e0_exclude_c0_s129 : direct_out_b10000170_c0_s133_use_e0_exclude_c0_s133);
wire [31:0] direct_out_b10000170_c0_s135_use_e0_exclude_c0_s135 = (direct_out_b10000170_c0_s31_use_e0_exclude_c0_s31 ? direct_out_b10000170_c0_s125_use_e0_exclude_c0_s125 : direct_out_b10000170_c0_s126_use_e0_exclude_c0_s126);
wire [31:0] direct_out_b10000170_c0_s136_use_e0_exclude_c0_s136 = (direct_out_b10000170_c0_s31_use_e0_exclude_c0_s31 ? direct_out_b10000170_c0_s127_use_e0_exclude_c0_s127 : direct_out_b10000170_c0_s129_use_e0_exclude_c0_s129);
wire [31:0] direct_out_b10000170_c0_s137_use_e0_exclude_c0_s137 = (direct_out_b10000170_c0_s35_use_e0_exclude_c0_s35 ? direct_out_b10000170_c0_s130_use_e0_exclude_c0_s130 : 32'd0);
wire [31:0] direct_out_b10000170_c0_s138_use_e0_exclude_c0_s138 = (direct_out_b10000170_c0_s31_use_e0_exclude_c0_s31 ? direct_out_b10000170_c0_s131_use_e0_exclude_c0_s131 : direct_out_b10000170_c0_s122_use_e0_exclude_c0_s122);
wire [31:0] direct_out_b10000170_c0_s139_use_e0_exclude_c0_s139 = (direct_out_b10000170_c0_s29_use_e0_exclude_c0_s29 ? direct_out_b10000170_c0_s133_use_e0_exclude_c0_s133 : 32'd0);
wire [31:0] direct_out_b10000170_c0_s140_use_e0_exclude_c0_s140 = (direct_out_b10000170_c0_s31_use_e0_exclude_c0_s31 ? direct_out_b10000170_c0_s132_use_e0_exclude_c0_s132 : direct_out_b10000170_c0_s123_use_e0_exclude_c0_s123);
wire [31:0] direct_out_b10000170_c0_s141_use_e0_exclude_c0_s141 = (direct_out_b10000170_c0_s32_use_e0_exclude_c0_s32 ? direct_out_b10000170_c0_s123_use_e0_exclude_c0_s123 : direct_out_b10000170_c0_s128_use_e0_exclude_c0_s128);
wire [31:0] direct_out_b10000170_c0_s142_use_e0_exclude_c0_s142 = (direct_out_b10000170_c0_s38_use_e0_exclude_c0_s38 ? direct_out_b10000170_c0_s121_use_e0_exclude_c0_s121 : direct_out_b10000170_c0_s126_use_e0_exclude_c0_s126);
wire [31:0] direct_out_b10000170_c0_s143_use_e0_exclude_c0_s143 = (direct_out_b10000170_c0_s35_use_e0_exclude_c0_s35 ? direct_out_b10000170_c0_s134_use_e0_exclude_c0_s134 : 32'd0);
wire [31:0] direct_out_b10000170_c0_s144_use_e0_exclude_c0_s144 = (direct_out_b10000170_c0_s29_use_e0_exclude_c0_s29 ? direct_out_b10000170_c0_s128_use_e0_exclude_c0_s128 : 32'd0);
wire [31:0] direct_out_b10000170_c0_s145_use_e0_exclude_c0_s145 = (direct_out_b10000170_c0_s32_use_e0_exclude_c0_s32 ? direct_out_b10000170_c0_s129_use_e0_exclude_c0_s129 : direct_out_b10000170_c0_s133_use_e0_exclude_c0_s133);
wire [31:0] direct_out_b10000170_c0_s146_use_e0_exclude_c0_s146 = (direct_out_b10000170_c0_s38_use_e0_exclude_c0_s38 ? direct_out_b10000170_c0_s124_use_e0_exclude_c0_s124 : direct_out_b10000170_c0_s122_use_e0_exclude_c0_s122);
wire [31:0] direct_out_b10000170_c0_s147_use_e0_exclude_c0_s147 = (direct_out_b10000170_c0_s39_use_e0_exclude_c0_s39 ? direct_out_b10000170_c0_s135_use_e0_exclude_c0_s135 : direct_out_b10000170_c0_s137_use_e0_exclude_c0_s137);
wire [31:0] direct_out_b10000170_c0_s148_use_e0_exclude_c0_s148 = ({{8{(($signed(direct_out_b10000170_c0_s147_use_e0_exclude_c0_s147[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s147_use_e0_exclude_c0_s147[23:0]} << 8);
wire [31:0] direct_out_b10000170_c0_s149_use_e0_exclude_c0_s149 = (direct_out_b10000170_c0_s31_use_e0_exclude_c0_s31 ? direct_out_b10000170_c0_s34_use_e0_exclude_c0_s34 : direct_out_b10000170_c0_s142_use_e0_exclude_c0_s142);
wire [31:0] direct_out_b10000170_c0_s150_use_e0_exclude_c0_s150 = (direct_out_b10000170_c0_s39_use_e0_exclude_c0_s39 ? direct_out_b10000170_c0_s136_use_e0_exclude_c0_s136 : direct_out_b10000170_c0_s139_use_e0_exclude_c0_s139);
wire [23:0] direct_out_b10000170_c0_s151_use_e0_exclude_c0_s151 = (direct_out_b10000170_c0_s150_use_e0_exclude_c0_s150 >> 8);
wire [31:0] direct_out_b10000170_c0_s152_use_e0_exclude_c0_s152 = (direct_out_b10000170_c0_s39_use_e0_exclude_c0_s39 ? direct_out_b10000170_c0_s138_use_e0_exclude_c0_s138 : direct_out_b10000170_c0_s143_use_e0_exclude_c0_s143);
wire [31:0] direct_out_b10000170_c0_s153_use_e0_exclude_c0_s153 = ({{8{(($signed(direct_out_b10000170_c0_s152_use_e0_exclude_c0_s152[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s152_use_e0_exclude_c0_s152[23:0]} << 8);
wire [7:0] direct_out_b10000170_c0_s154_use_e0_exclude_c0_s154 = (direct_out_b10000170_c0_s147_use_e0_exclude_c0_s147 >> 24);
wire [31:0] direct_out_b10000170_c0_s155_use_e0_exclude_c0_s155 = (direct_out_b10000170_c0_s153_use_e0_exclude_c0_s153 | {{24{1'b0}}, direct_out_b10000170_c0_s154_use_e0_exclude_c0_s154});
wire [31:0] direct_out_b10000170_c0_s156_use_e0_exclude_c0_s156 = (direct_out_b10000170_c0_s41_use_e0_exclude_c0_s41 ? direct_out_b10000170_c0_s141_use_e0_exclude_c0_s141 : 32'd0);
wire [31:0] direct_out_b10000170_c0_s157_use_e0_exclude_c0_s157 = (direct_out_b10000170_c0_s31_use_e0_exclude_c0_s31 ? direct_out_b10000170_c0_s37_use_e0_exclude_c0_s37 : direct_out_b10000170_c0_s146_use_e0_exclude_c0_s146);
wire [31:0] direct_out_b10000170_c0_s158_use_e0_exclude_c0_s158 = ({{24{(($signed(direct_out_b10000170_c0_s150_use_e0_exclude_c0_s150[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s150_use_e0_exclude_c0_s150[7:0]} << 24);
wire [31:0] direct_out_b10000170_c0_s159_use_e0_exclude_c0_s159 = (direct_out_b10000170_c0_s39_use_e0_exclude_c0_s39 ? direct_out_b10000170_c0_s140_use_e0_exclude_c0_s140 : direct_out_b10000170_c0_s144_use_e0_exclude_c0_s144);
wire [23:0] direct_out_b10000170_c0_s160_use_e0_exclude_c0_s160 = (direct_out_b10000170_c0_s159_use_e0_exclude_c0_s159 >> 8);
wire [31:0] direct_out_b10000170_c0_s161_use_e0_exclude_c0_s161 = ({{8{1'b0}}, direct_out_b10000170_c0_s160_use_e0_exclude_c0_s160} | direct_out_b10000170_c0_s158_use_e0_exclude_c0_s158);
wire [31:0] direct_out_b10000170_c0_s162_use_e0_exclude_c0_s162 = (direct_out_b10000170_c0_s41_use_e0_exclude_c0_s41 ? direct_out_b10000170_c0_s145_use_e0_exclude_c0_s145 : 32'd0);
wire [31:0] direct_out_b10000170_c0_s163_use_e0_exclude_c0_s163 = ({{26{1'b0}}, direct_out_b10000170_c0_s120_use_e0_exclude_c0_s120} + pipeline_b170_v4593_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s164_use_e0_exclude_c0_s164 = (direct_out_b10000170_c0_s48_use_e0_exclude_c0_s48 ? direct_out_b10000170_c0_s148_use_e0_exclude_c0_s148 : direct_out_b10000170_c0_s147_use_e0_exclude_c0_s147);
wire [31:0] direct_out_b10000170_c0_s165_use_e0_exclude_c0_s165 = ({{16{(($signed(direct_out_b10000170_c0_s164_use_e0_exclude_c0_s164[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s164_use_e0_exclude_c0_s164[15:0]} << 16);
wire [23:0] direct_out_b10000170_c0_s166_use_e0_exclude_c0_s166 = (direct_out_b10000170_c0_s152_use_e0_exclude_c0_s152 >> 8);
wire [31:0] direct_out_b10000170_c0_s167_use_e0_exclude_c0_s167 = (direct_out_b10000170_c0_s51_use_e0_exclude_c0_s51 ? {{8{1'b0}}, direct_out_b10000170_c0_s151_use_e0_exclude_c0_s151} : direct_out_b10000170_c0_s150_use_e0_exclude_c0_s150);
wire [15:0] direct_out_b10000170_c0_s168_use_e0_exclude_c0_s168 = (direct_out_b10000170_c0_s167_use_e0_exclude_c0_s167 >> 16);
wire [31:0] direct_out_b10000170_c0_s169_use_e0_exclude_c0_s169 = (direct_out_b10000170_c0_s46_use_e0_exclude_c0_s46 ? direct_out_b10000170_c0_s149_use_e0_exclude_c0_s149 : direct_out_b10000170_c0_s156_use_e0_exclude_c0_s156);
wire [31:0] direct_out_b10000170_c0_s170_use_e0_exclude_c0_s170 = ({{8{(($signed(direct_out_b10000170_c0_s169_use_e0_exclude_c0_s169[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s169_use_e0_exclude_c0_s169[23:0]} << 8);
wire [15:0] direct_out_b10000170_c0_s171_use_e0_exclude_c0_s171 = (direct_out_b10000170_c0_s164_use_e0_exclude_c0_s164 >> 16);
wire [31:0] direct_out_b10000170_c0_s172_use_e0_exclude_c0_s172 = (direct_out_b10000170_c0_s48_use_e0_exclude_c0_s48 ? direct_out_b10000170_c0_s155_use_e0_exclude_c0_s155 : direct_out_b10000170_c0_s152_use_e0_exclude_c0_s152);
wire [31:0] direct_out_b10000170_c0_s173_use_e0_exclude_c0_s173 = ({{16{(($signed(direct_out_b10000170_c0_s172_use_e0_exclude_c0_s172[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s172_use_e0_exclude_c0_s172[15:0]} << 16);
wire [31:0] direct_out_b10000170_c0_s174_use_e0_exclude_c0_s174 = (direct_out_b10000170_c0_s173_use_e0_exclude_c0_s173 | {{16{1'b0}}, direct_out_b10000170_c0_s171_use_e0_exclude_c0_s171});
wire [31:0] direct_out_b10000170_c0_s175_use_e0_exclude_c0_s175 = ({{24{(($signed(direct_out_b10000170_c0_s152_use_e0_exclude_c0_s152[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s152_use_e0_exclude_c0_s152[7:0]} << 24);
wire [23:0] direct_out_b10000170_c0_s176_use_e0_exclude_c0_s176 = (direct_out_b10000170_c0_s147_use_e0_exclude_c0_s147 >> 8);
wire [31:0] direct_out_b10000170_c0_s177_use_e0_exclude_c0_s177 = ({{8{1'b0}}, direct_out_b10000170_c0_s176_use_e0_exclude_c0_s176} | direct_out_b10000170_c0_s175_use_e0_exclude_c0_s175);
wire [31:0] direct_out_b10000170_c0_s178_use_e0_exclude_c0_s178 = ({{16{(($signed(direct_out_b10000170_c0_s167_use_e0_exclude_c0_s167[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s167_use_e0_exclude_c0_s167[15:0]} << 16);
wire [31:0] direct_out_b10000170_c0_s179_use_e0_exclude_c0_s179 = (direct_out_b10000170_c0_s51_use_e0_exclude_c0_s51 ? direct_out_b10000170_c0_s161_use_e0_exclude_c0_s161 : direct_out_b10000170_c0_s159_use_e0_exclude_c0_s159);
wire [15:0] direct_out_b10000170_c0_s180_use_e0_exclude_c0_s180 = (direct_out_b10000170_c0_s179_use_e0_exclude_c0_s179 >> 16);
wire [31:0] direct_out_b10000170_c0_s181_use_e0_exclude_c0_s181 = ({{16{1'b0}}, direct_out_b10000170_c0_s180_use_e0_exclude_c0_s180} | direct_out_b10000170_c0_s178_use_e0_exclude_c0_s178);
wire [31:0] direct_out_b10000170_c0_s182_use_e0_exclude_c0_s182 = (direct_out_b10000170_c0_s46_use_e0_exclude_c0_s46 ? direct_out_b10000170_c0_s157_use_e0_exclude_c0_s157 : direct_out_b10000170_c0_s162_use_e0_exclude_c0_s162);
wire [31:0] direct_out_b10000170_c0_s183_use_e0_exclude_c0_s183 = ({{8{(($signed(direct_out_b10000170_c0_s182_use_e0_exclude_c0_s182[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s182_use_e0_exclude_c0_s182[23:0]} << 8);
wire [7:0] direct_out_b10000170_c0_s184_use_e0_exclude_c0_s184 = (direct_out_b10000170_c0_s169_use_e0_exclude_c0_s169 >> 24);
wire [31:0] direct_out_b10000170_c0_s185_use_e0_exclude_c0_s185 = (direct_out_b10000170_c0_s183_use_e0_exclude_c0_s183 | {{24{1'b0}}, direct_out_b10000170_c0_s184_use_e0_exclude_c0_s184});
wire [31:0] direct_out_b10000170_c0_s186_use_e0_exclude_c0_s186 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s163_use_e0_exclude_c0_s163 : pipeline_b170_v4593_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s187_use_e0_exclude_c0_s187 = (direct_out_b10000170_c0_s57_use_e0_exclude_c0_s57 ? {{8{1'b0}}, direct_out_b10000170_c0_s166_use_e0_exclude_c0_s166} : direct_out_b10000170_c0_s152_use_e0_exclude_c0_s152);
wire [15:0] direct_out_b10000170_c0_s188_use_e0_exclude_c0_s188 = (direct_out_b10000170_c0_s187_use_e0_exclude_c0_s187 >> 16);
wire [31:0] direct_out_b10000170_c0_s189_use_e0_exclude_c0_s189 = (direct_out_b10000170_c0_s48_use_e0_exclude_c0_s48 ? direct_out_b10000170_c0_s170_use_e0_exclude_c0_s170 : direct_out_b10000170_c0_s169_use_e0_exclude_c0_s169);
wire [31:0] direct_out_b10000170_c0_s190_use_e0_exclude_c0_s190 = ({{16{(($signed(direct_out_b10000170_c0_s189_use_e0_exclude_c0_s189[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s189_use_e0_exclude_c0_s189[15:0]} << 16);
wire [31:0] direct_out_b10000170_c0_s191_use_e0_exclude_c0_s191 = (direct_out_b10000170_c0_s54_use_e0_exclude_c0_s54 ? direct_out_b10000170_c0_s174_use_e0_exclude_c0_s174 : direct_out_b10000170_c0_s172_use_e0_exclude_c0_s172);
wire [31:0] direct_out_b10000170_c0_s192_use_e0_exclude_c0_s192 = ({{16{(($signed(direct_out_b10000170_c0_s187_use_e0_exclude_c0_s187[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s187_use_e0_exclude_c0_s187[15:0]} << 16);
wire [31:0] direct_out_b10000170_c0_s193_use_e0_exclude_c0_s193 = (direct_out_b10000170_c0_s57_use_e0_exclude_c0_s57 ? direct_out_b10000170_c0_s177_use_e0_exclude_c0_s177 : direct_out_b10000170_c0_s147_use_e0_exclude_c0_s147);
wire [15:0] direct_out_b10000170_c0_s194_use_e0_exclude_c0_s194 = (direct_out_b10000170_c0_s193_use_e0_exclude_c0_s193 >> 16);
wire [31:0] direct_out_b10000170_c0_s195_use_e0_exclude_c0_s195 = ({{16{1'b0}}, direct_out_b10000170_c0_s194_use_e0_exclude_c0_s194} | direct_out_b10000170_c0_s192_use_e0_exclude_c0_s192);
wire [31:0] direct_out_b10000170_c0_s196_use_e0_exclude_c0_s196 = (direct_out_b10000170_c0_s59_use_e0_exclude_c0_s59 ? direct_out_b10000170_c0_s181_use_e0_exclude_c0_s181 : direct_out_b10000170_c0_s179_use_e0_exclude_c0_s179);
wire [15:0] direct_out_b10000170_c0_s197_use_e0_exclude_c0_s197 = (direct_out_b10000170_c0_s189_use_e0_exclude_c0_s189 >> 16);
wire [31:0] direct_out_b10000170_c0_s198_use_e0_exclude_c0_s198 = (direct_out_b10000170_c0_s48_use_e0_exclude_c0_s48 ? direct_out_b10000170_c0_s185_use_e0_exclude_c0_s185 : direct_out_b10000170_c0_s182_use_e0_exclude_c0_s182);
wire [31:0] direct_out_b10000170_c0_s199_use_e0_exclude_c0_s199 = ({{16{(($signed(direct_out_b10000170_c0_s198_use_e0_exclude_c0_s198[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000170_c0_s198_use_e0_exclude_c0_s198[15:0]} << 16);
wire [31:0] direct_out_b10000170_c0_s200_use_e0_exclude_c0_s200 = (direct_out_b10000170_c0_s199_use_e0_exclude_c0_s199 | {{16{1'b0}}, direct_out_b10000170_c0_s197_use_e0_exclude_c0_s197});
wire [31:0] direct_out_b10000170_c0_s201_use_e0_exclude_c0_s201 = (direct_out_b10000170_c0_s54_use_e0_exclude_c0_s54 ? direct_out_b10000170_c0_s165_use_e0_exclude_c0_s165 : direct_out_b10000170_c0_s164_use_e0_exclude_c0_s164);
wire [31:0] direct_out_b10000170_c0_s202_use_e0_exclude_c0_s202 = (direct_out_b10000170_c0_s59_use_e0_exclude_c0_s59 ? {{16{1'b0}}, direct_out_b10000170_c0_s168_use_e0_exclude_c0_s168} : direct_out_b10000170_c0_s167_use_e0_exclude_c0_s167);
wire [31:0] direct_out_b10000170_c0_s203_use_e0_exclude_c0_s203 = (direct_out_b10000170_c0_s66_use_e0_exclude_c0_s66 ? direct_out_b10000170_c0_s201_use_e0_exclude_c0_s201 : direct_out_b10000170_c0_s191_use_e0_exclude_c0_s191);
wire [31:0] direct_out_b10000170_c0_s204_use_e0_exclude_c0_s204 = (direct_out_b10000170_c0_s66_use_e0_exclude_c0_s66 ? 32'd0 : direct_out_b10000170_c0_s201_use_e0_exclude_c0_s201);
wire [31:0] direct_out_b10000170_c0_s205_use_e0_exclude_c0_s205 = (direct_out_b10000170_c0_s70_use_e0_exclude_c0_s70 ? direct_out_b10000170_c0_s202_use_e0_exclude_c0_s202 : direct_out_b10000170_c0_s196_use_e0_exclude_c0_s196);
wire [31:0] direct_out_b10000170_c0_s206_use_e0_exclude_c0_s206 = (direct_out_b10000170_c0_s70_use_e0_exclude_c0_s70 ? 32'd0 : direct_out_b10000170_c0_s202_use_e0_exclude_c0_s202);
wire [31:0] direct_out_b10000170_c0_s207_use_e0_exclude_c0_s207 = (direct_out_b10000170_c0_s68_use_e0_exclude_c0_s68 ? direct_out_b10000170_c0_s195_use_e0_exclude_c0_s195 : direct_out_b10000170_c0_s193_use_e0_exclude_c0_s193);
wire [31:0] direct_out_b10000170_c0_s208_use_e0_exclude_c0_s208 = (direct_out_b10000170_c0_s54_use_e0_exclude_c0_s54 ? direct_out_b10000170_c0_s200_use_e0_exclude_c0_s200 : direct_out_b10000170_c0_s198_use_e0_exclude_c0_s198);
wire [31:0] direct_out_b10000170_c0_s209_use_e0_exclude_c0_s209 = (direct_out_b10000170_c0_s68_use_e0_exclude_c0_s68 ? {{16{1'b0}}, direct_out_b10000170_c0_s188_use_e0_exclude_c0_s188} : direct_out_b10000170_c0_s187_use_e0_exclude_c0_s187);
wire [31:0] direct_out_b10000170_c0_s210_use_e0_exclude_c0_s210 = (direct_out_b10000170_c0_s54_use_e0_exclude_c0_s54 ? direct_out_b10000170_c0_s190_use_e0_exclude_c0_s190 : direct_out_b10000170_c0_s189_use_e0_exclude_c0_s189);
wire [31:0] direct_out_b10000170_c0_s211_use_e0_exclude_c0_s211 = (direct_out_b10000170_c0_s206_use_e0_exclude_c0_s206 | direct_out_b10000170_c0_s203_use_e0_exclude_c0_s203);
wire [31:0] direct_out_b10000170_c0_s212_use_e0_exclude_c0_s212 = (direct_out_b10000170_c0_s205_use_e0_exclude_c0_s205 | direct_out_b10000170_c0_s204_use_e0_exclude_c0_s204);
wire [31:0] direct_out_b10000170_c0_s213_use_e0_exclude_c0_s213 = (direct_out_b10000170_c0_s80_use_e0_exclude_c0_s80 ? direct_out_b10000170_c0_s209_use_e0_exclude_c0_s209 : direct_out_b10000170_c0_s207_use_e0_exclude_c0_s207);
wire [31:0] direct_out_b10000170_c0_s214_use_e0_exclude_c0_s214 = (direct_out_b10000170_c0_s80_use_e0_exclude_c0_s80 ? 32'd0 : direct_out_b10000170_c0_s209_use_e0_exclude_c0_s209);
wire [31:0] direct_out_b10000170_c0_s215_use_e0_exclude_c0_s215 = (direct_out_b10000170_c0_s66_use_e0_exclude_c0_s66 ? direct_out_b10000170_c0_s210_use_e0_exclude_c0_s210 : direct_out_b10000170_c0_s208_use_e0_exclude_c0_s208);
wire [31:0] direct_out_b10000170_c0_s216_use_e0_exclude_c0_s216 = (direct_out_b10000170_c0_s66_use_e0_exclude_c0_s66 ? 32'd0 : direct_out_b10000170_c0_s210_use_e0_exclude_c0_s210);
wire [31:0] direct_out_b10000170_c0_s217_use_e0_exclude_c0_s217 = (direct_out_b10000170_c0_s89_use_e0_exclude_c0_s89 ? direct_out_b10000170_c0_s147_use_e0_exclude_c0_s147 : direct_out_b10000170_c0_s212_use_e0_exclude_c0_s212);
wire [31:0] direct_out_b10000170_c0_s218_use_e0_exclude_c0_s218 = (direct_out_b10000170_c0_s89_use_e0_exclude_c0_s89 ? direct_out_b10000170_c0_s152_use_e0_exclude_c0_s152 : direct_out_b10000170_c0_s211_use_e0_exclude_c0_s211);
wire [31:0] direct_out_b10000170_c0_s219_use_e0_exclude_c0_s219 = (direct_out_b10000170_c0_s216_use_e0_exclude_c0_s216 | direct_out_b10000170_c0_s213_use_e0_exclude_c0_s213);
wire [31:0] direct_out_b10000170_c0_s220_use_e0_exclude_c0_s220 = (direct_out_b10000170_c0_s215_use_e0_exclude_c0_s215 | direct_out_b10000170_c0_s214_use_e0_exclude_c0_s214);
wire [31:0] pipeline_b170_v4590_g0_read_e0_w32s;
wire [31:0] direct_out_b10000170_c0_s221_use_e0_exclude_c0_s221 = (pipeline_b170_v4590_g0_read_e0_w32s - {{26{1'b0}}, direct_out_b10000170_c0_s120_use_e0_exclude_c0_s120});
wire [31:0] direct_out_b10000170_c0_s222_use_e0_exclude_c0_s222 = (direct_out_b10000170_c0_s218_use_e0_exclude_c0_s218 & direct_out_b10000170_c0_s88_use_e0_exclude_c0_s88);
wire [31:0] direct_out_b10000170_c0_s223_use_e0_exclude_c0_s223 = (direct_out_b10000170_c0_s217_use_e0_exclude_c0_s217 & direct_out_b10000170_c0_s87_use_e0_exclude_c0_s87);
wire [31:0] direct_out_b10000170_c0_s224_use_e0_exclude_c0_s224 = (direct_out_b10000170_c0_s89_use_e0_exclude_c0_s89 ? direct_out_b10000170_c0_s182_use_e0_exclude_c0_s182 : direct_out_b10000170_c0_s220_use_e0_exclude_c0_s220);
wire [31:0] direct_out_b10000170_c0_s225_use_e0_exclude_c0_s225 = (direct_out_b10000170_c0_s89_use_e0_exclude_c0_s89 ? direct_out_b10000170_c0_s169_use_e0_exclude_c0_s169 : direct_out_b10000170_c0_s219_use_e0_exclude_c0_s219);
wire [31:0] direct_out_b10000170_c0_s226_use_e0_exclude_c0_s226 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000170_c0_s221_use_e0_exclude_c0_s221 : pipeline_b170_v4590_g0_read_e0_w32s);
wire [31:0] direct_out_b10000170_c0_s227_use_e0_exclude_c0_s227 = (direct_out_b10000170_c0_s186_use_e0_exclude_c0_s186 - {{27{1'b0}}, pipeline_b170_v4589_g0_read_e0_w5u});
wire [31:0] direct_out_b10000170_c0_s228_use_e0_exclude_c0_s228 = (direct_out_b10000170_c0_s99_use_e0_exclude_c0_s99 ? direct_out_b10000170_c0_s223_use_e0_exclude_c0_s223 : 32'd0);
wire [31:0] direct_out_b10000170_c0_s229_use_e0_exclude_c0_s229 = (direct_out_b10000170_c0_s99_use_e0_exclude_c0_s99 ? direct_out_b10000170_c0_s222_use_e0_exclude_c0_s222 : 32'd0);
wire [31:0] direct_out_b10000170_c0_s230_use_e0_exclude_c0_s230 = (direct_out_b10000170_c0_s225_use_e0_exclude_c0_s225 & direct_out_b10000170_c0_s94_use_e0_exclude_c0_s94);
wire [31:0] direct_out_b10000170_c0_s231_use_e0_exclude_c0_s231 = (direct_out_b10000170_c0_s224_use_e0_exclude_c0_s224 & direct_out_b10000170_c0_s93_use_e0_exclude_c0_s93);
wire [1:0] blk10000170_valid_next_use_e1 = ((!blk10000170_phase_q) ? (((blk10000170_valid_q & (2'd3 ^ {{1{1'b0}}, blk10000170_r0_c2_selected})) << 1) | {{1{1'b0}}, blk10000170_r0_admit}) : (blk10000170_valid_q & (2'd3 ^ {{1{1'b0}}, blk10000170_r0_c2_selected})));
wire blk10000170_phase_next_use_e1 = ((((blk10000170_r0_c2_selected & blk10000170_token_last_token_s0_value) | (!blk10000170_r0_live)) & (!(|blk10000170_valid_next_use_e1))) ? 1'd0 : (($unsigned(blk10000170_phase_q) == $unsigned(1'd1)) ? 1'd0 : (blk10000170_phase_q + 1'd1)));
wire [31:0] pipeline_b170_v5454_g0_last = pipeline_b170_v5454_g0_q;
wire [31:0] pipeline_b170_v5455_g0_last = pipeline_b170_v5455_g0_q;
wire [31:0] pipeline_b170_v5456_g0_last = pipeline_b170_v5456_g0_q;
wire [31:0] pipeline_b170_v5457_g0_last = pipeline_b170_v5457_g0_q;
wire [31:0] pipeline_b170_v5458_g0_last = pipeline_b170_v5458_g0_q;
wire [31:0] pipeline_b170_v5459_g0_last = pipeline_b170_v5459_g0_q;
wire [31:0] pipeline_b170_v5460_g0_last = pipeline_b170_v5460_g0_q;
wire [31:0] pipeline_b170_v5461_g0_last = pipeline_b170_v5461_g0_q;
wire [31:0] pipeline_b170_v5467_g0_last = pipeline_b170_v5467_g0_q;
wire blk10000002_r0_take_0 = (blk10000002_r0_live & direct_out_b10000002_c0_s5_use_e0_exclude_c0_s5);
wire blk10000002_r0_take_1 = (blk10000002_r0_live & (!direct_out_b10000002_c0_s5_use_e0_exclude_c0_s5));
wire blk10000004_r0_take_0 = (blk10000004_r0_live & direct_out_b10000004_c0_s9_use_e0_exclude_c0_s9);
wire blk10000004_r0_take_1 = (blk10000004_r0_live & (!direct_out_b10000004_c0_s9_use_e0_exclude_c0_s9));
wire blk10000008_r0_take_0 = (blk10000008_r0_live & direct_out_b10000008_c0_s5_use_e0_exclude_c0_s5);
wire blk10000008_r0_take_1 = (blk10000008_r0_live & (!direct_out_b10000008_c0_s5_use_e0_exclude_c0_s5));
wire blk10000011_r0_take_0 = (blk10000011_r0_live & direct_out_b10000011_c0_s2_use_e0_exclude_c0_s2);
wire blk10000011_r0_take_1 = (blk10000011_r0_live & (!direct_out_b10000011_c0_s2_use_e0_exclude_c0_s2));
wire blk10000015_r0_take_0 = (blk10000015_r0_live & direct_out_b10000015_c0_s9_use_e0_exclude_c0_s9);
wire blk10000015_r0_take_1 = (blk10000015_r0_live & (!direct_out_b10000015_c0_s9_use_e0_exclude_c0_s9));
wire blk10000022_r0_take_0 = (blk10000022_r0_live & direct_out_b10000022_c0_s7_use_e0_exclude_c0_s7);
wire blk10000022_r0_take_1 = (blk10000022_r0_live & (!direct_out_b10000022_c0_s7_use_e0_exclude_c0_s7));
wire blk10000023_r0_take_0 = (blk10000023_r0_live & direct_out_b10000023_c0_s7_use_e0_exclude_c0_s7);
wire blk10000023_r0_take_1 = (blk10000023_r0_live & (!direct_out_b10000023_c0_s7_use_e0_exclude_c0_s7));
wire blk10000024_r0_take_0 = (blk10000024_r0_live & direct_out_b10000024_c0_s8_use_e0_exclude_c0_s8);
wire blk10000024_r0_take_1 = (blk10000024_r0_live & (!direct_out_b10000024_c0_s8_use_e0_exclude_c0_s8));
wire blk10000029_r0_take_0 = (blk10000029_r0_live & blk10000029_c0_branch_use_e0);
wire blk10000029_r0_take_2 = ((blk10000029_r0_live & blk10000029_c0_branch_0f_use_e0) & blk10000029_c0_branch_1f_use_e0);
wire blk10000031_r0_take_0 = (blk10000031_r0_live & direct_out_b10000031_c0_s1_use_e0_exclude_c0_s1);
wire blk10000031_r0_take_1 = (blk10000031_r0_live & (!direct_out_b10000031_c0_s1_use_e0_exclude_c0_s1));
wire blk10000032_r0_take_0 = (blk10000032_r0_live & direct_out_b10000032_c0_s2_use_e0_exclude_c0_s2);
wire blk10000032_r0_take_1 = (blk10000032_r0_live & (!direct_out_b10000032_c0_s2_use_e0_exclude_c0_s2));
wire blk10000033_r0_take_0 = (blk10000033_r0_live & direct_out_b10000033_c0_s1_use_e0_exclude_c0_s1);
wire blk10000033_r0_take_1 = (blk10000033_r0_live & (!direct_out_b10000033_c0_s1_use_e0_exclude_c0_s1));
wire blk10000034_r0_take_0 = (blk10000034_r0_live & direct_out_b10000034_c0_s0_use_e0_exclude_c0_s0);
wire blk10000034_r0_take_1 = (blk10000034_r0_live & (!direct_out_b10000034_c0_s0_use_e0_exclude_c0_s0));
wire blk10000035_r0_take_0 = (blk10000035_r0_live & direct_out_b10000035_c0_s1_use_e0_exclude_c0_s1);
wire blk10000035_r0_take_1 = (blk10000035_r0_live & (!direct_out_b10000035_c0_s1_use_e0_exclude_c0_s1));
wire blk10000036_r0_take_0 = ((blk10000036_r0_live & direct_out_b10000036_c0_s0_use_e0_exclude_c0_s0) & blk10000036_c0_branch_1t_use_e0);
wire blk10000036_r0_take_1 = ((blk10000036_r0_live & direct_out_b10000036_c0_s0_use_e0_exclude_c0_s0) & blk10000036_c0_branch_1f_use_e0);
wire blk10000036_r0_take_2 = (blk10000036_r0_live & blk10000036_c0_branch_0f_use_e0);
wire blk10000037_r0_take_0 = (blk10000037_r0_live & direct_out_b10000037_c0_s2_use_e0_exclude_c0_s2);
wire blk10000037_r0_take_1 = (blk10000037_r0_live & (!direct_out_b10000037_c0_s2_use_e0_exclude_c0_s2));
wire blk10000039_r0_take_0 = (blk10000039_r0_live & direct_out_b10000039_c0_s2_use_e0_exclude_c0_s2);
wire blk10000039_r0_take_1 = (blk10000039_r0_live & (!direct_out_b10000039_c0_s2_use_e0_exclude_c0_s2));
wire blk10000040_r0_take_0 = (blk10000040_r0_c0_commit & blk10000040_c0_branch_use_e0);
wire blk10000040_r0_take_1 = (blk10000040_r0_c0_commit & (!blk10000040_c0_branch_use_e0));
wire blk10000041_r0_take_0 = (blk10000041_r0_live & blk10000041_c0_branch_use_e0);
wire blk10000041_r0_take_1 = ((blk10000041_r0_live & blk10000041_c0_branch_0f_use_e0) & blk10000041_c0_branch_1t_use_e0);
wire blk10000041_r0_take_2 = ((blk10000041_r0_live & blk10000041_c0_branch_0f_use_e0) & blk10000041_c0_branch_1f_use_e0);
wire blk10000045_r0_take_0 = (blk10000045_r0_live & direct_out_b10000045_c0_s0_use_e0_exclude_c0_s0);
wire blk10000045_r0_take_1 = (blk10000045_r0_live & (!direct_out_b10000045_c0_s0_use_e0_exclude_c0_s0));
wire blk10000050_r0_take_0 = (blk10000050_r0_live & direct_out_b10000050_c0_s1_use_e0_exclude_c0_s1);
wire blk10000050_r0_take_1 = ((blk10000050_r0_live & blk10000050_c0_branch_0f_use_e0) & direct_out_b10000050_c0_s2_use_e0_exclude_c0_s2);
wire blk10000050_r0_take_2 = ((blk10000050_r0_live & blk10000050_c0_branch_0f_use_e0) & blk10000050_c0_branch_1f_use_e0);
wire blk10000053_r0_take_0 = (blk10000053_r0_live & direct_out_b10000053_c0_s1_use_e0_exclude_c0_s1);
wire blk10000053_r0_take_1 = (blk10000053_r0_live & (!direct_out_b10000053_c0_s1_use_e0_exclude_c0_s1));
wire blk10000054_r0_take_0 = (blk10000054_r0_live & direct_out_b10000054_c0_s0_use_e0_exclude_c0_s0);
wire blk10000054_r0_take_1 = (blk10000054_r0_live & (!direct_out_b10000054_c0_s0_use_e0_exclude_c0_s0));
wire blk10000055_r0_take_0 = (blk10000055_r0_live & blk10000055_c0_branch_use_e0);
wire blk10000055_r0_take_1 = (blk10000055_r0_live & (!blk10000055_c0_branch_use_e0));
wire blk10000059_r0_take_0 = (blk10000059_r0_live & direct_out_b10000059_c0_s0_use_e0_exclude_c0_s0);
wire blk10000059_r0_take_1 = (blk10000059_r0_live & (!direct_out_b10000059_c0_s0_use_e0_exclude_c0_s0));
wire blk10000060_r0_take_0 = (blk10000060_r0_live & direct_out_b10000060_c0_s1_use_e0_exclude_c0_s1);
wire blk10000060_r0_take_1 = (blk10000060_r0_live & (!direct_out_b10000060_c0_s1_use_e0_exclude_c0_s1));
wire blk10000062_r0_take_0 = (blk10000062_r0_live & blk10000062_c0_branch_use_e0);
wire blk10000062_r0_take_1 = (blk10000062_r0_live & (!blk10000062_c0_branch_use_e0));
wire blk10000063_r0_take_0 = (blk10000063_r0_live & blk10000063_c0_branch_use_e0);
wire blk10000063_r0_take_1 = ((blk10000063_r0_live & blk10000063_c0_branch_0f_use_e0) & blk10000063_c0_branch_1t_use_e0);
wire blk10000063_r0_take_2 = ((blk10000063_r0_live & blk10000063_c0_branch_0f_use_e0) & blk10000063_c0_branch_1f_use_e0);
wire blk10000067_r0_take_0 = (blk10000067_r0_live & direct_out_b10000067_c0_s3_use_e0_exclude_c0_s3);
wire blk10000067_r0_take_1 = (blk10000067_r0_live & (!direct_out_b10000067_c0_s3_use_e0_exclude_c0_s3));
wire blk10000068_r0_take_0 = (blk10000068_r0_live & direct_out_b10000068_c0_s1_use_e0_exclude_c0_s1);
wire blk10000068_r0_take_1 = (blk10000068_r0_live & (!direct_out_b10000068_c0_s1_use_e0_exclude_c0_s1));
wire blk10000069_r0_take_0 = (blk10000069_r0_live & direct_out_b10000069_c0_s0_use_e0_exclude_c0_s0);
wire blk10000069_r0_take_1 = (blk10000069_r0_live & (!direct_out_b10000069_c0_s0_use_e0_exclude_c0_s0));
wire blk10000070_r0_take_0 = (blk10000070_r0_live & direct_out_b10000070_c0_s0_use_e0_exclude_c0_s0);
wire blk10000070_r0_take_1 = (blk10000070_r0_live & (!direct_out_b10000070_c0_s0_use_e0_exclude_c0_s0));
wire blk10000071_r0_take_0 = (blk10000071_r0_live & direct_out_b10000071_c0_s1_use_e0_exclude_c0_s1);
wire blk10000071_r0_take_1 = (blk10000071_r0_live & (!direct_out_b10000071_c0_s1_use_e0_exclude_c0_s1));
wire blk10000072_r0_take_0 = (blk10000072_r0_live & direct_out_b10000072_c0_s0_use_e0_exclude_c0_s0);
wire blk10000072_r0_take_1 = (blk10000072_r0_live & (!direct_out_b10000072_c0_s0_use_e0_exclude_c0_s0));
wire blk10000073_r0_take_0 = (blk10000073_r0_live & direct_out_b10000073_c0_s0_use_e0_exclude_c0_s0);
wire blk10000073_r0_take_1 = (blk10000073_r0_live & (!direct_out_b10000073_c0_s0_use_e0_exclude_c0_s0));
wire blk10000081_r0_take_0 = (blk10000081_r0_live & blk10000081_c0_branch_use_e0);
wire blk10000081_r0_take_1 = (blk10000081_r0_live & (!blk10000081_c0_branch_use_e0));
wire blk10000083_r0_take_0 = (blk10000083_r0_live & direct_out_b10000083_c0_s1_use_e0_exclude_c0_s1);
wire blk10000083_r0_take_1 = (blk10000083_r0_live & (!direct_out_b10000083_c0_s1_use_e0_exclude_c0_s1));
wire blk10000084_r0_take_0 = (blk10000084_r0_live & direct_out_b10000084_c0_s0_use_e0_exclude_c0_s0);
wire blk10000084_r0_take_1 = (blk10000084_r0_live & (!direct_out_b10000084_c0_s0_use_e0_exclude_c0_s0));
wire blk10000087_r0_take_0 = (blk10000087_r0_live & blk10000087_c0_branch_use_e0);
wire blk10000087_r0_take_1 = (blk10000087_r0_live & (!blk10000087_c0_branch_use_e0));
wire blk10000089_r0_take_0 = (blk10000089_r0_live & blk10000089_c0_branch_use_e0);
wire blk10000089_r0_take_1 = (blk10000089_r0_live & (!blk10000089_c0_branch_use_e0));
wire blk10000090_r0_take_0 = (blk10000090_r0_live & blk10000090_c0_branch_use_e0);
wire blk10000090_r0_take_1 = ((blk10000090_r0_live & blk10000090_c0_branch_0f_use_e0) & blk10000090_c0_branch_1t_use_e0);
wire blk10000090_r0_take_2 = ((blk10000090_r0_live & blk10000090_c0_branch_0f_use_e0) & blk10000090_c0_branch_1f_use_e0);
wire blk10000093_r0_take_0 = ((blk10000093_r0_live & blk10000093_c0_branch_use_e0) & blk10000093_c0_branch_1t_use_e0);
wire blk10000093_r0_take_1 = ((blk10000093_r0_live & blk10000093_c0_branch_use_e0) & blk10000093_c0_branch_1f_use_e0);
wire blk10000093_r0_take_2 = (blk10000093_r0_live & blk10000093_c0_branch_0f_use_e0);
wire blk10000099_r0_take_0 = (blk10000099_r0_live & blk10000099_c0_branch_use_e0);
wire blk10000099_r0_take_1 = ((blk10000099_r0_live & blk10000099_c0_branch_0f_use_e0) & blk10000099_c0_branch_1t_use_e0);
wire blk10000099_r0_take_2 = ((blk10000099_r0_live & blk10000099_c0_branch_0f_use_e0) & blk10000099_c0_branch_1f_use_e0);
wire blk10000101_r0_take_0 = (blk10000101_r0_live & direct_out_b10000101_c0_s1_use_e0_exclude_c0_s1);
wire blk10000101_r0_take_1 = (blk10000101_r0_live & (!direct_out_b10000101_c0_s1_use_e0_exclude_c0_s1));
wire blk10000102_r0_take_0 = (blk10000102_r0_live & blk10000102_c0_branch_use_e0);
wire blk10000102_r0_take_1 = ((blk10000102_r0_live & blk10000102_c0_branch_0f_use_e0) & blk10000102_c0_branch_1t_use_e0);
wire blk10000102_r0_take_2 = ((blk10000102_r0_live & blk10000102_c0_branch_0f_use_e0) & blk10000102_c0_branch_1f_use_e0);
wire blk10000104_r0_take_0 = (blk10000104_r0_live & blk10000104_c0_branch_use_e0);
wire blk10000104_r0_take_1 = (blk10000104_r0_live & (!blk10000104_c0_branch_use_e0));
wire blk10000106_r0_take_0 = (blk10000106_r0_live & direct_out_b10000106_c0_s0_use_e0_exclude_c0_s0);
wire blk10000106_r0_take_1 = (blk10000106_r0_live & (!direct_out_b10000106_c0_s0_use_e0_exclude_c0_s0));
wire blk10000108_r0_take_1 = ((blk10000108_r0_live & blk10000108_c0_branch_use_e0) & blk10000108_c0_branch_1f_use_e0);
wire blk10000108_r0_take_2 = (blk10000108_r0_live & blk10000108_c0_branch_0f_use_e0);
wire blk10000111_r0_take_0 = (blk10000111_r0_live & blk10000111_c0_branch_use_e0);
wire blk10000111_r0_take_1 = (blk10000111_r0_live & (!blk10000111_c0_branch_use_e0));
wire blk10000115_r0_take_0 = (blk10000115_r0_live & blk10000115_c0_branch_use_e0);
wire blk10000115_r0_take_1 = (blk10000115_r0_live & (!blk10000115_c0_branch_use_e0));
wire blk10000116_r0_take_0 = (blk10000116_r0_live & blk10000116_c0_branch_use_e0);
wire blk10000116_r0_take_1 = (blk10000116_r0_live & (!blk10000116_c0_branch_use_e0));
wire blk10000117_r0_take_0 = (blk10000117_r0_c1_active & direct_out_b10000117_c1_s1_use_e1_exclude_c1_s1);
wire blk10000117_r0_take_1 = (blk10000117_r0_c1_active & (!direct_out_b10000117_c1_s1_use_e1_exclude_c1_s1));
wire blk10000118_r0_take_0 = (blk10000118_r0_live & blk10000118_c0_branch_use_e0);
wire blk10000118_r0_take_1 = (blk10000118_r0_live & (!blk10000118_c0_branch_use_e0));
wire blk10000119_r0_take_0 = (blk10000119_r0_live & direct_out_b10000119_c0_s1_use_e0_exclude_c0_s1);
wire blk10000119_r0_take_1 = (blk10000119_r0_live & (!direct_out_b10000119_c0_s1_use_e0_exclude_c0_s1));
wire blk10000120_r0_take_0 = (blk10000120_r0_live & direct_out_b10000120_c0_s0_use_e0_exclude_c0_s0);
wire blk10000120_r0_take_1 = (blk10000120_r0_live & (!direct_out_b10000120_c0_s0_use_e0_exclude_c0_s0));
wire blk10000121_r0_take_0 = (blk10000121_r0_live & blk10000121_c0_branch_use_e0);
wire blk10000121_r0_take_1 = (blk10000121_r0_live & (!blk10000121_c0_branch_use_e0));
wire blk10000122_r0_take_0 = (blk10000122_r0_c1_active & direct_out_b10000122_c1_s1_use_e1_exclude_c1_s1);
wire blk10000122_r0_take_1 = (blk10000122_r0_c1_active & (!direct_out_b10000122_c1_s1_use_e1_exclude_c1_s1));
wire blk10000123_r0_take_0 = (blk10000123_r0_live & blk10000123_c0_branch_use_e0);
wire blk10000123_r0_take_1 = (blk10000123_r0_live & (!blk10000123_c0_branch_use_e0));
wire blk10000124_r0_take_0 = (blk10000124_r0_live & direct_out_b10000124_c0_s1_use_e0_exclude_c0_s1);
wire blk10000124_r0_take_1 = ((blk10000124_r0_live & blk10000124_c0_branch_0f_use_e0) & blk10000124_c0_branch_1t_use_e0);
wire blk10000124_r0_take_2 = ((blk10000124_r0_live & blk10000124_c0_branch_0f_use_e0) & blk10000124_c0_branch_1f_use_e0);
wire blk10000126_r0_take_0 = (blk10000126_r0_live & direct_out_b10000126_c0_s1_use_e0_exclude_c0_s1);
wire blk10000126_r0_take_1 = (blk10000126_r0_live & (!direct_out_b10000126_c0_s1_use_e0_exclude_c0_s1));
wire blk10000129_r0_take_0 = (blk10000129_r0_live & blk10000129_c0_branch_use_e0);
wire blk10000129_r0_take_1 = (blk10000129_r0_live & (!blk10000129_c0_branch_use_e0));
wire blk10000130_r0_take_0 = (blk10000130_r0_c1_active & direct_out_b10000130_c1_s2_use_e1_exclude_c1_s2);
wire blk10000130_r0_take_1 = (blk10000130_r0_c1_active & (!direct_out_b10000130_c1_s2_use_e1_exclude_c1_s2));
wire blk10000131_r0_take_0 = (blk10000131_r0_live & direct_out_b10000131_c0_s1_use_e0_exclude_c0_s1);
wire blk10000131_r0_take_1 = (blk10000131_r0_live & (!direct_out_b10000131_c0_s1_use_e0_exclude_c0_s1));
wire blk10000134_r0_take_0 = (blk10000134_r0_live & direct_out_b10000134_c0_s1_use_e0_exclude_c0_s1);
wire blk10000134_r0_take_1 = (blk10000134_r0_live & (!direct_out_b10000134_c0_s1_use_e0_exclude_c0_s1));
wire blk10000137_r0_take_0 = (blk10000137_r0_c0_commit & blk10000137_c0_branch_use_e0);
wire blk10000137_r0_take_1 = (blk10000137_r0_c0_commit & (!blk10000137_c0_branch_use_e0));
wire blk10000138_r0_take_0 = (blk10000138_r0_live & blk10000138_c0_branch_use_e0);
wire blk10000138_r0_take_1 = (blk10000138_r0_live & (!blk10000138_c0_branch_use_e0));
wire blk10000139_r0_take_0 = ((blk10000139_r0_live & blk10000139_c0_branch_use_e0) & blk10000139_c0_branch_1t_use_e0);
wire blk10000139_r0_take_1 = ((blk10000139_r0_live & blk10000139_c0_branch_use_e0) & blk10000139_c0_branch_1f_use_e0);
wire blk10000139_r0_take_2 = ((blk10000139_r0_live & blk10000139_c0_branch_0f_use_e0) & blk10000139_c0_branch_2t_use_e0);
wire blk10000139_r0_take_3 = ((blk10000139_r0_live & blk10000139_c0_branch_0f_use_e0) & blk10000139_c0_branch_2f_use_e0);
wire blk10000142_r0_take_0 = (blk10000142_r0_live & direct_out_b10000142_c0_s1_use_e0_exclude_c0_s1);
wire blk10000142_r0_take_1 = (blk10000142_r0_live & (!direct_out_b10000142_c0_s1_use_e0_exclude_c0_s1));
wire blk10000145_r0_take_0 = ((blk10000145_r0_live & blk10000145_c0_branch_use_e0) & blk10000145_c0_branch_1t_use_e0);
wire blk10000145_r0_take_1 = ((blk10000145_r0_live & blk10000145_c0_branch_use_e0) & blk10000145_c0_branch_1f_use_e0);
wire blk10000145_r0_take_2 = (blk10000145_r0_live & blk10000145_c0_branch_0f_use_e0);
wire blk10000150_r0_take_0 = (blk10000150_r0_live & blk10000150_c0_branch_use_e0);
wire blk10000150_r0_take_1 = (blk10000150_r0_live & (!blk10000150_c0_branch_use_e0));
wire blk10000153_r0_take_0 = (blk10000153_r0_live & blk10000153_c0_branch_use_e0);
wire blk10000153_r0_take_1 = (blk10000153_r0_live & (!blk10000153_c0_branch_use_e0));
wire blk10000160_r0_take_0 = (blk10000160_r0_c1_commit & direct_out_b10000160_c1_s7_use_e1_exclude_c1_s7);
wire blk10000160_r0_take_1 = (blk10000160_r0_c1_commit & (!direct_out_b10000160_c1_s7_use_e1_exclude_c1_s7));
wire blk10000162_r0_take_0 = (blk10000162_r0_live & direct_out_b10000162_c0_s3_use_e0_exclude_c0_s3);
wire blk10000162_r0_take_1 = (blk10000162_r0_live & (!direct_out_b10000162_c0_s3_use_e0_exclude_c0_s3));
wire blk10000164_r0_take_0 = (blk10000164_r0_live & direct_out_b10000164_c0_s4_use_e0_exclude_c0_s4);
wire blk10000164_r0_take_1 = (blk10000164_r0_live & (!direct_out_b10000164_c0_s4_use_e0_exclude_c0_s4));
wire blk10000166_r0_take_0 = (blk10000166_r0_live & direct_out_b10000166_c0_s3_use_e0_exclude_c0_s3);
wire blk10000166_r0_take_1 = (blk10000166_r0_live & (!direct_out_b10000166_c0_s3_use_e0_exclude_c0_s3));
wire blk10000168_r0_take_0 = (blk10000168_r0_live & blk10000168_c0_branch_use_e0);
wire blk10000168_r0_take_1 = (blk10000168_r0_live & (!blk10000168_c0_branch_use_e0));
wire blk10000170_r0_take_0 = (blk10000170_r0_c2_selected & blk10000170_token_last_token_s0_value);
wire blk10000029_r0_first = blk10000029_r0_first_q;
wire blk10000048_r0_reset = (((blk10000033_r0_take_0 | blk10000036_r0_take_1) | blk10000037_r0_take_0) | blk10000048_r0_c1_active);
wire blk10000058_r0_reset = ((blk10000055_r0_take_0 | blk10000056_r0_live) | blk10000058_r0_c3_commit);
wire blk10000114_r0_reset = ((blk10000111_r0_take_0 | blk10000112_r0_live) | blk10000114_r0_c3_commit);
wire blk10000117_r0_reset = (blk10000116_r0_take_1 | (blk10000117_r0_take_0 | blk10000117_r0_take_1));
wire blk10000122_r0_reset = (blk10000121_r0_take_1 | (blk10000122_r0_take_0 | blk10000122_r0_take_1));
wire blk10000128_r0_reset = (blk10000126_r0_take_0 | blk10000128_r0_c2_active);
wire blk10000130_r0_reset = (blk10000129_r0_take_1 | (blk10000130_r0_take_0 | blk10000130_r0_take_1));
wire blk10000133_r0_reset = (blk10000131_r0_take_0 | blk10000133_r0_c2_active);
wire blk10000136_r0_reset = ((blk10000118_r0_take_0 | blk10000120_r0_take_0) | blk10000136_r0_c2_active);
wire blk10000160_r0_reset = (blk10000115_r0_take_0 | (blk10000160_r0_take_0 | blk10000160_r0_take_1));
wire blk10000170_r0_reset = (blk10000025_r0_live | blk10000170_r0_take_0);
wire blk10000170_r0_live_next = (blk10000025_r0_live | (blk10000170_r0_token_q & (!blk10000170_r0_take_0)));
wire stream_capture_b170_c0_p0_ready_r0;
wire input_home_p0_pop = (blk10000048_r0_c0_commit | (blk10000170_r0_c0_selected & direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9));
wire input_home_p0_present = (|input_home_p0_count);
wire [1:0] input_home_p0_remaining = (input_home_p0_count - {{1{1'b0}}, input_home_p0_pop});
wire [31:0] input_home_p0_head0 = input_home_p0_f0_r0;
wire [31:0] input_home_p0_head1 = input_home_p0_f1_r0;
wire [31:0] input_home_p0_head2 = input_home_p0_f2_r0;
wire [31:0] input_home_p0_head3 = input_home_p0_f3_r0;
wire [31:0] input_home_p0_head4 = input_home_p0_f4_r0;
wire [31:0] input_home_p0_head5 = input_home_p0_f5_r0;
wire [31:0] input_home_p0_head6 = input_home_p0_f6_r0;
wire [31:0] input_home_p0_head7 = input_home_p0_f7_r0;
wire [31:0] input_home_p0_head8 = input_home_p0_f8_r0;
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_valid = (input_home_p0_present | stream_pin_endpoint0_peer);
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire input_home_p1_present = (|input_home_p1_count);
wire [1:0] input_home_p1_remaining = (input_home_p1_count - {{1{1'b0}}, blk10000040_r0_c0_commit});
wire [31:0] input_home_p1_head0 = input_home_p1_f0_r0;
wire [31:0] input_home_p1_head1 = input_home_p1_f1_r0;
wire [31:0] input_home_p1_head2 = input_home_p1_f2_r0;
wire [31:0] input_home_p1_head3 = input_home_p1_f3_r0;
wire [31:0] input_home_p1_head4 = input_home_p1_f4_r0;
wire [31:0] input_home_p1_head5 = input_home_p1_f5_r0;
wire [31:0] input_home_p1_head6 = input_home_p1_f6_r0;
wire [31:0] input_home_p1_head7 = input_home_p1_f7_r0;
wire [31:0] input_home_p1_head8 = input_home_p1_f8_r0;
wire [31:0] input_home_p1_head9 = input_home_p1_f9_r0;
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_valid = (input_home_p1_present | stream_pin_endpoint1_peer);
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire [31:0] stream_payload_b58_c3_p2_r0_f0;
wire [31:0] stream_payload_b58_c3_p2_r0_f1;
wire [31:0] stream_payload_b58_c3_p2_r0_f2;
wire [31:0] stream_payload_b58_c3_p2_r0_f26;
wire [31:0] stream_payload_b114_c3_p2_r0_f0;
wire [31:0] stream_payload_b114_c3_p2_r0_f1;
wire [31:0] stream_payload_b114_c3_p2_r0_f2;
wire [31:0] stream_payload_b114_c3_p2_r0_f26;
wire [31:0] stream_payload_b137_c0_p2_r0_f26;
wire [31:0] stream_payload_b157_c0_p2_r0_f26;
wire [31:0] stream_enqueue_p2_field0 = ((((blk10000052_r0_c0_commit ? direct_out_b10000052_c0_s1_use_e0_exclude_c0_s1 : 32'd0) | (blk10000058_r0_c3_commit ? stream_payload_b58_c3_p2_r0_f0 : 32'd0)) | (((blk10000066_r0_c0_commit | blk10000158_r0_c0_commit) ? 32'd2 : 32'd0) | (blk10000114_r0_c3_commit ? stream_payload_b114_c3_p2_r0_f0 : 32'd0))) | ((blk10000137_r0_c0_commit ? direct_out_b10000137_c0_s5_use_e0_exclude_c0_s5 : 32'd0) | (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s231_use_e0_exclude_c0_s231 : 32'd0)));
wire [31:0] stream_enqueue_p2_field1 = (((blk10000058_r0_c3_commit ? stream_payload_b58_c3_p2_r0_f1 : 32'd0) | (blk10000114_r0_c3_commit ? stream_payload_b114_c3_p2_r0_f1 : 32'd0)) | ((blk10000137_r0_c0_commit ? direct_out_b10000137_c0_s13_use_e0_exclude_c0_s13 : 32'd0) | (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s230_use_e0_exclude_c0_s230 : 32'd0)));
wire [31:0] stream_enqueue_p2_field2 = (((blk10000058_r0_c3_commit ? stream_payload_b58_c3_p2_r0_f2 : 32'd0) | (blk10000114_r0_c3_commit ? stream_payload_b114_c3_p2_r0_f2 : 32'd0)) | (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s229_use_e0_exclude_c0_s229 : 32'd0));
wire [31:0] stream_enqueue_p2_field3;
wire [31:0] stream_enqueue_p2_field4;
wire [31:0] stream_enqueue_p2_field12;
wire [31:0] stream_enqueue_p2_field13;
wire [31:0] stream_enqueue_p2_field14;
wire [31:0] stream_enqueue_p2_field15;
wire [31:0] stream_enqueue_p2_field16;
wire [31:0] stream_enqueue_p2_field17;
wire [31:0] stream_enqueue_p2_field18 = (((((blk10000047_r0_c0_commit ? 32'd2 : 32'd0) | (((blk10000052_r0_c0_commit | blk10000066_r0_c0_commit) | blk10000158_r0_c0_commit) ? 32'd7 : 32'd0)) | (((blk10000058_r0_c3_commit | blk10000114_r0_c3_commit) ? 32'd8 : 32'd0) | (blk10000064_r0_c0_commit ? 32'd6 : 32'd0))) | (((blk10000137_r0_c0_commit ? 32'd3 : 32'd0) | (blk10000157_r0_c0_commit ? 32'd4 : 32'd0)) | ((blk10000159_r0_c0_commit ? 32'd1 : 32'd0) | (blk10000160_r0_c1_commit ? 32'd5 : 32'd0)))) | (blk10000170_r0_c0_selected ? 32'd9 : 32'd0));
wire [31:0] stream_enqueue_p2_field19;
wire [31:0] stream_enqueue_p2_field20;
wire [31:0] stream_enqueue_p2_field21;
wire [31:0] stream_enqueue_p2_field22;
wire [31:0] stream_enqueue_p2_field23;
wire [31:0] stream_enqueue_p2_field24;
wire [31:0] stream_enqueue_p2_field25;
wire [31:0] stream_enqueue_p2_field26 = (((blk10000058_r0_c3_commit ? stream_payload_b58_c3_p2_r0_f26 : 32'd0) | (blk10000114_r0_c3_commit ? stream_payload_b114_c3_p2_r0_f26 : 32'd0)) | ((blk10000137_r0_c0_commit ? stream_payload_b137_c0_p2_r0_f26 : 32'd0) | (blk10000157_r0_c0_commit ? stream_payload_b157_c0_p2_r0_f26 : 32'd0)));
wire endpoint2_quota = (((((((((((blk10000170_r0_candidate | blk10000047_r0_live) | blk10000052_r0_live) | blk10000058_r0_c3_active) | blk10000064_r0_live) | blk10000066_r0_live) | blk10000114_r0_c3_active) | blk10000137_r0_live) | blk10000157_r0_live) | blk10000158_r0_live) | blk10000159_r0_live) | blk10000160_r0_c1_active);
wire endpoint2_enqueue = (((((((((((blk10000047_r0_c0_commit | blk10000052_r0_c0_commit) | blk10000058_r0_c3_commit) | blk10000064_r0_c0_commit) | blk10000066_r0_c0_commit) | blk10000114_r0_c3_commit) | blk10000137_r0_c0_commit) | blk10000157_r0_c0_commit) | blk10000158_r0_c0_commit) | blk10000159_r0_c0_commit) | blk10000160_r0_c1_commit) | blk10000170_r0_c0_selected);
wire capture_b58_c0_s2_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s3_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s4_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s5_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s6_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s7_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s8_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s9_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s10_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s11_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s12_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s13_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s14_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c0_s15_enable_source_issue = blk10000058_commit[0];
wire capture_b58_c2_s0_enable_source_issue = blk10000058_commit[2];
wire capture_b114_c0_s2_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s3_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s4_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s5_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s6_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s7_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s8_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s9_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s10_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s11_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s12_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s13_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s14_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s15_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c0_s16_enable_source_issue = blk10000114_commit[0];
wire capture_b114_c2_s0_enable_source_issue = blk10000114_commit[2];
wire capture_b117_c0_s19_enable_source_issue = blk10000117_commit[0];
wire capture_b117_c0_s36_enable_source_issue = blk10000117_commit[0];
wire capture_b122_c0_s19_enable_source_issue = blk10000122_commit[0];
wire capture_b122_c0_s36_enable_source_issue = blk10000122_commit[0];
wire capture_b130_c0_s19_enable_source_issue = blk10000130_commit[0];
wire capture_b130_c0_s36_enable_source_issue = blk10000130_commit[0];
wire capture_b130_c0_s40_enable_source_issue = blk10000130_commit[0];
wire capture_b160_c0_s13_enable_source_issue = blk10000160_commit[0];
wire capture_b170_c0_s13_enable_source_issue = blk10000170_commit[0];
wire capture_b170_c0_s14_enable_source_issue = blk10000170_commit[0];
wire capture_b170_c0_s16_enable_source_issue = blk10000170_commit[0];
wire [31:0] lreg_shared_w32_0_mux_0_value = (capture_b58_c2_s0_enable_source_issue ? direct_out_b10000058_c2_s0_use_e2_exclude_c2_s0 : direct_out_b10000114_c2_s0_use_e2_exclude_c2_s0);
wire [31:0] lreg_shared_w32_0_val = lreg_shared_w32_0_q;
wire [31:0] lreg_shared_w32_1_mux_0_value = (capture_b58_c0_s8_enable_source_issue ? direct_out_b10000058_c0_s8_use_e0_exclude_c0_s8 : direct_out_b10000114_c0_s9_use_e0_exclude_c0_s9);
wire [31:0] lreg_shared_w32_1_val = lreg_shared_w32_1_q;
wire [31:0] lreg_shared_w32_2_mux_0_value = (capture_b58_c0_s6_enable_source_issue ? direct_out_b10000058_c0_s6_use_e0_exclude_c0_s6 : direct_out_b10000114_c0_s7_use_e0_exclude_c0_s7);
wire [31:0] lreg_shared_w32_2_val = lreg_shared_w32_2_q;
wire [31:0] lreg_shared_w32_3_mux_0_value = (capture_b58_c0_s7_enable_source_issue ? direct_out_b10000058_c0_s7_use_e0_exclude_c0_s7 : direct_out_b10000114_c0_s8_use_e0_exclude_c0_s8);
wire [31:0] lreg_shared_w32_3_val = lreg_shared_w32_3_q;
wire [31:0] lreg_shared_w32_4_mux_0_value = (capture_b58_c0_s3_enable_source_issue ? direct_out_b10000058_c0_s3_use_e0_exclude_c0_s3 : direct_out_b10000114_c0_s4_use_e0_exclude_c0_s4);
wire [31:0] lreg_shared_w32_4_val = lreg_shared_w32_4_q;
wire [31:0] lreg_shared_w32_5_mux_0_value = (capture_b58_c0_s14_enable_source_issue ? direct_out_b10000058_c0_s14_use_e0_exclude_c0_s14 : direct_out_b10000114_c0_s15_use_e0_exclude_c0_s15);
wire [31:0] lreg_shared_w32_5_val = lreg_shared_w32_5_q;
wire [31:0] lreg_shared_w32_6_mux_0_value = (capture_b58_c0_s13_enable_source_issue ? direct_out_b10000058_c0_s13_use_e0_exclude_c0_s13 : direct_out_b10000114_c0_s14_use_e0_exclude_c0_s14);
wire [31:0] lreg_shared_w32_6_val = lreg_shared_w32_6_q;
wire [31:0] lreg_shared_w32_7_mux_0_value = (capture_b58_c0_s12_enable_source_issue ? direct_out_b10000058_c0_s12_use_e0_exclude_c0_s12 : direct_out_b10000114_c0_s13_use_e0_exclude_c0_s13);
wire [31:0] lreg_shared_w32_7_val = lreg_shared_w32_7_q;
wire [31:0] lreg_shared_w32_8_mux_0_value = (capture_b58_c0_s11_enable_source_issue ? direct_out_b10000058_c0_s11_use_e0_exclude_c0_s11 : direct_out_b10000114_c0_s12_use_e0_exclude_c0_s12);
wire [31:0] lreg_shared_w32_8_val = lreg_shared_w32_8_q;
wire [31:0] lreg_shared_w32_9_mux_0_value = (capture_b58_c0_s10_enable_source_issue ? direct_out_b10000058_c0_s10_use_e0_exclude_c0_s10 : direct_out_b10000114_c0_s11_use_e0_exclude_c0_s11);
wire [31:0] lreg_shared_w32_9_val = lreg_shared_w32_9_q;
wire [31:0] lreg_shared_w32_10_mux_0_value = (capture_b58_c0_s9_enable_source_issue ? direct_out_b10000058_c0_s9_use_e0_exclude_c0_s9 : direct_out_b10000114_c0_s10_use_e0_exclude_c0_s10);
wire [31:0] lreg_shared_w32_10_val = lreg_shared_w32_10_q;
wire [31:0] lreg_shared_w32_11_mux_0_value = (capture_b58_c0_s4_enable_source_issue ? direct_out_b10000058_c0_s4_use_e0_exclude_c0_s4 : direct_out_b10000114_c0_s5_use_e0_exclude_c0_s5);
wire [31:0] lreg_shared_w32_11_val = lreg_shared_w32_11_q;
wire [31:0] lreg_shared_w32_12_mux_0_value = (capture_b58_c0_s5_enable_source_issue ? direct_out_b10000058_c0_s5_use_e0_exclude_c0_s5 : direct_out_b10000114_c0_s6_use_e0_exclude_c0_s6);
wire [31:0] lreg_shared_w32_12_val = lreg_shared_w32_12_q;
wire [31:0] blk10000040_write_1_0_4339_data = input_home_p1_head0[31:0];
wire [31:0] blk10000040_write_1_0_5407_data = input_home_p1_head1[31:0];
wire [31:0] blk10000040_write_1_0_5408_data = input_home_p1_head2[31:0];
wire [31:0] blk10000040_write_1_0_5409_data = input_home_p1_head3[31:0];
wire [31:0] blk10000040_write_1_0_5410_data = input_home_p1_head4[31:0];
wire [31:0] blk10000040_write_1_0_5411_data = input_home_p1_head5[31:0];
wire [31:0] blk10000040_write_1_0_5412_data = input_home_p1_head6[31:0];
wire [31:0] blk10000040_write_1_0_5413_data = input_home_p1_head7[31:0];
wire [31:0] blk10000040_write_1_0_5414_data = input_home_p1_head8[31:0];
wire [31:0] blk10000040_write_1_0_5415_data = input_home_p1_head9[31:0];
wire [31:0] blk10000048_write_1_0_4365_data = input_home_p0_head0[31:0];
wire [31:0] blk10000048_write_1_0_4706_data = input_home_p0_head1[31:0];
wire [31:0] blk10000048_write_1_0_4707_data = input_home_p0_head2[31:0];
wire [31:0] blk10000048_write_1_0_4708_data = input_home_p0_head3[31:0];
wire [31:0] blk10000048_write_1_0_4709_data = input_home_p0_head4[31:0];
wire [31:0] blk10000048_write_1_0_4710_data = input_home_p0_head5[31:0];
wire [31:0] blk10000048_write_1_0_4711_data = input_home_p0_head6[31:0];
wire [31:0] blk10000048_write_1_0_4712_data = input_home_p0_head7[31:0];
wire [31:0] blk10000048_write_1_0_4713_data = input_home_p0_head8[31:0];
wire [31:0] blk10000170_write_1_0_5467_data = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? input_home_p0_head0[31:0] : 32'd0);
wire [31:0] blk10000170_write_1_0_5454_data = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? input_home_p0_head1[31:0] : 32'd0);
wire [31:0] blk10000170_write_1_0_5455_data = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? input_home_p0_head2[31:0] : 32'd0);
wire [31:0] blk10000170_write_1_0_5456_data = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? input_home_p0_head3[31:0] : 32'd0);
wire [31:0] blk10000170_write_1_0_5457_data = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? input_home_p0_head4[31:0] : 32'd0);
wire [31:0] blk10000170_write_1_0_5458_data = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? input_home_p0_head5[31:0] : 32'd0);
wire [31:0] blk10000170_write_1_0_5459_data = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? input_home_p0_head6[31:0] : 32'd0);
wire [31:0] blk10000170_write_1_0_5460_data = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? input_home_p0_head7[31:0] : 32'd0);
wire [31:0] blk10000170_write_1_0_5461_data = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? input_home_p0_head8[31:0] : 32'd0);
wire [31:0] blk10000027_write_3_0_4224_data;
wire [31:0] blk10000027_write_3_0_4225_data;
wire [31:0] blk10000027_write_3_0_4226_data;
wire [31:0] blk10000027_write_3_0_4227_data;
wire [31:0] blk10000027_write_3_0_4228_data;
wire [31:0] blk10000027_write_3_0_4229_data;
wire [31:0] blk10000027_write_3_0_4230_data;
wire [31:0] blk10000027_write_3_0_4231_data;
wire [31:0] blk10000027_write_3_0_4232_data;
wire [31:0] blk10000041_write_3_1_4354_data;
wire blk10000041_write_3_1_4354_enable = (blk10000041_r0_live & blk10000041_r0_take_1);
wire [31:0] blk10000041_write_3_1_4355_data;
wire [31:0] arch_w_r4357_c0_0_value = (blk10000040_r0_c0_commit ? blk10000040_write_1_0_5407_data : initial_r4291_read);
wire arch_w_r4357_c0_0_valid = (blk10000040_r0_c0_commit | blk10000041_write_3_1_4354_enable);
wire [31:0] arch_w_r4354_c0_0_value = (blk10000040_r0_c0_commit ? blk10000040_write_1_0_5411_data : blk10000041_write_3_1_4354_data);
wire arch_w_r4354_c0_0_valid = (blk10000040_r0_c0_commit | blk10000041_write_3_1_4354_enable);
wire [31:0] arch_w_r4355_c0_0_value = (blk10000040_r0_c0_commit ? blk10000040_write_1_0_5412_data : blk10000041_write_3_1_4355_data);
wire arch_w_r4355_c0_0_valid = (blk10000040_r0_c0_commit | blk10000041_write_3_1_4354_enable);
wire [31:0] arch_w_r4325_c0_0_value = (blk10000027_r0_live ? blk10000027_write_3_0_4229_data : blk10000048_write_1_0_4365_data);
wire arch_w_r4325_c0_0_valid = (blk10000027_r0_live | blk10000048_r0_c0_commit);
wire [31:0] arch_w_r4326_c0_0_value = (blk10000027_r0_live ? blk10000027_write_3_0_4230_data : blk10000048_write_1_0_4706_data);
wire arch_w_r4326_c0_0_valid = (blk10000027_r0_live | blk10000048_r0_c0_commit);
wire [31:0] arch_w_r4327_c0_0_value = (blk10000027_r0_live ? blk10000027_write_3_0_4231_data : blk10000048_write_1_0_4707_data);
wire arch_w_r4327_c0_0_valid = (blk10000027_r0_live | blk10000048_r0_c0_commit);
wire [31:0] arch_w_r4328_c0_0_value = (blk10000027_r0_live ? blk10000027_write_3_0_4232_data : blk10000048_write_1_0_4708_data);
wire arch_w_r4328_c0_0_valid = (blk10000027_r0_live | blk10000048_r0_c0_commit);
wire [31:0] arch_w_r4320_c0_0_value = (blk10000027_r0_live ? blk10000027_write_3_0_4224_data : blk10000048_write_1_0_4709_data);
wire arch_w_r4320_c0_0_valid = (blk10000027_r0_live | blk10000048_r0_c0_commit);
wire [31:0] arch_w_r4321_c0_0_value = (blk10000027_r0_live ? blk10000027_write_3_0_4225_data : blk10000048_write_1_0_4710_data);
wire arch_w_r4321_c0_0_valid = (blk10000027_r0_live | blk10000048_r0_c0_commit);
wire [31:0] arch_w_r4322_c0_0_value = (blk10000027_r0_live ? blk10000027_write_3_0_4226_data : blk10000048_write_1_0_4711_data);
wire arch_w_r4322_c0_0_valid = (blk10000027_r0_live | blk10000048_r0_c0_commit);
wire [31:0] arch_w_r4323_c0_0_value = (blk10000027_r0_live ? blk10000027_write_3_0_4227_data : blk10000048_write_1_0_4712_data);
wire arch_w_r4323_c0_0_valid = (blk10000027_r0_live | blk10000048_r0_c0_commit);
wire [31:0] arch_w_r4324_c0_0_value = (blk10000027_r0_live ? blk10000027_write_3_0_4228_data : blk10000048_write_1_0_4713_data);
wire arch_w_r4324_c0_0_valid = (blk10000027_r0_live | blk10000048_r0_c0_commit);
wire arch_r5454_c0_we = (blk10000170_token_last_token_s0_value & blk10000170_r0_c2_selected);
wire [4:0] fu_c0_int_mul__w14__u5__s10__VDSP1_0_p0_arm0;
wire fu_c0_int_mul__w14__u5__s10__VDSP1_0_ce_drive = ((blk10000058_r0_live & blk10000058_r0_c0_active) | (blk10000114_r0_live & blk10000114_r0_c0_active));
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_select = (blk10000128_r0_live & blk10000128_r0_c0_active);
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_value = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_select ? direct_out_b10000128_c0_s0_use_e0_exclude_c0_s0 : direct_out_b10000133_c0_s0_use_e0_exclude_c0_s0);
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_valid = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_select | (blk10000133_r0_live & blk10000133_r0_c0_active));
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_value = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_valid ? fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_value : direct_out_b10000136_c0_s0_use_e0_exclude_c0_s0);
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_a_drive = ((((blk10000128_r0_live & blk10000128_r0_c0_active) | (blk10000133_r0_live & blk10000133_r0_c0_active)) | (blk10000136_r0_live & blk10000136_r0_c0_active)) ? fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_value : 15'd0);
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_ce_drive = (((blk10000128_r0_live & blk10000128_r0_c0_active) | (blk10000133_r0_live & blk10000133_r0_c0_active)) | (blk10000136_r0_live & blk10000136_r0_c0_active));
wire [3:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p0_arm0 = {{1{1'b0}}, direct_out_b10000098_c0_s0_use_e0_exclude_c0_s0};
wire [1:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p1_arm0;
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [4:0] arch_r4108;
initial arch_r4108 = 0;
reg arch_r4239;
initial arch_r4239 = 0;
reg arch_r4240;
initial arch_r4240 = 0;
reg [2:0] arch_r4241;
initial arch_r4241 = 0;
reg arch_r4242;
initial arch_r4242 = 0;
reg [7:0] arch_r4243;
initial arch_r4243 = 0;
reg [4:0] arch_r4244;
initial arch_r4244 = 0;
reg [31:0] arch_r4245;
initial arch_r4245 = 0;
reg [29:0] arch_r4246;
initial arch_r4246 = 30'h1;
reg [2:0] arch_r4247;
initial arch_r4247 = 3'h2;
reg [11:0] arch_r4248;
initial arch_r4248 = 0;
reg [3:0] arch_r4249;
initial arch_r4249 = 0;
reg [4:0] arch_r4250;
initial arch_r4250 = 5'h10;
reg arch_r4251;
initial arch_r4251 = 0;
reg [31:0] arch_r4252;
initial arch_r4252 = 0;
reg [4:0] arch_r4253;
initial arch_r4253 = 0;
reg [31:0] arch_r4254;
initial arch_r4254 = 0;
reg [31:0] arch_r4255;
initial arch_r4255 = 0;
reg [31:0] arch_r4256;
initial arch_r4256 = 0;
reg [1:0] arch_r4257;
initial arch_r4257 = 0;
reg [4:0] arch_r4258;
initial arch_r4258 = 0;
reg [31:0] arch_r4259;
initial arch_r4259 = 0;
reg [31:0] arch_r4260;
initial arch_r4260 = 0;
reg [8:0] arch_r4261;
initial arch_r4261 = 0;
reg [9:0] arch_r4262;
initial arch_r4262 = 0;
reg arch_r4263;
initial arch_r4263 = 0;
reg arch_r4264;
initial arch_r4264 = 0;
reg [11:0] arch_r4265;
initial arch_r4265 = 0;
reg [5:0] arch_r4266;
initial arch_r4266 = 0;
reg [5:0] arch_r4267;
initial arch_r4267 = 0;
reg [3:0] arch_r4268;
initial arch_r4268 = 0;
reg [7:0] arch_r4269;
initial arch_r4269 = 0;
reg [7:0] arch_r4270;
initial arch_r4270 = 0;
reg [7:0] arch_r4271;
initial arch_r4271 = 0;
reg [31:0] arch_r4272;
initial arch_r4272 = 0;
reg [31:0] arch_r4273;
initial arch_r4273 = 0;
reg [31:0] arch_r4274;
initial arch_r4274 = 0;
reg [31:0] arch_r4275;
initial arch_r4275 = 0;
reg [31:0] arch_r4276;
initial arch_r4276 = 0;
reg [31:0] arch_r4277;
initial arch_r4277 = 0;
reg [31:0] arch_r4278;
initial arch_r4278 = 0;
reg [31:0] arch_r4279;
initial arch_r4279 = 0;
reg [31:0] arch_r4280;
initial arch_r4280 = 0;
reg [31:0] arch_r4281;
initial arch_r4281 = 0;
reg [31:0] arch_r4282;
initial arch_r4282 = 0;
reg [31:0] arch_r4283;
initial arch_r4283 = 0;
reg [31:0] arch_r4284;
initial arch_r4284 = 0;
reg [31:0] arch_r4285;
initial arch_r4285 = 0;
reg [5:0] arch_r4286;
initial arch_r4286 = 0;
reg [5:0] arch_r4287;
initial arch_r4287 = 0;
reg [3:0] arch_r4288;
initial arch_r4288 = 0;
reg [7:0] arch_r4289;
initial arch_r4289 = 0;
reg [7:0] arch_r4290;
initial arch_r4290 = 0;
reg [31:0] arch_r4291;
initial arch_r4291 = 0;
reg [31:0] arch_r4292;
initial arch_r4292 = 0;
reg [31:0] arch_r4293;
initial arch_r4293 = 0;
reg [31:0] arch_r4294;
initial arch_r4294 = 0;
reg [3:0] arch_r4295;
initial arch_r4295 = 0;
reg [4:0] arch_r4296;
initial arch_r4296 = 5'h10;
reg arch_r4297;
initial arch_r4297 = 0;
reg [31:0] arch_r4298;
initial arch_r4298 = 0;
reg [31:0] arch_r4299;
initial arch_r4299 = 0;
reg [31:0] arch_r4300;
initial arch_r4300 = 0;
reg [31:0] arch_r4301;
initial arch_r4301 = 0;
reg [31:0] arch_r4302;
initial arch_r4302 = 0;
reg arch_r4303;
initial arch_r4303 = 0;
reg [31:0] arch_r4304;
initial arch_r4304 = 0;
reg [31:0] arch_r4305;
initial arch_r4305 = 0;
reg [31:0] arch_r4306;
initial arch_r4306 = 0;
reg [31:0] arch_r4307;
initial arch_r4307 = 0;
reg [31:0] arch_r4308;
initial arch_r4308 = 0;
reg arch_r4309;
initial arch_r4309 = 0;
reg [31:0] arch_r4310;
initial arch_r4310 = 0;
reg [31:0] arch_r4311;
initial arch_r4311 = 0;
reg [31:0] arch_r4312;
initial arch_r4312 = 0;
reg [31:0] arch_r4313;
initial arch_r4313 = 0;
reg [31:0] arch_r4314;
initial arch_r4314 = 0;
reg [31:0] arch_r4315;
initial arch_r4315 = 0;
reg [31:0] arch_r4316;
initial arch_r4316 = 0;
reg [31:0] arch_r4317;
initial arch_r4317 = 0;
reg [31:0] arch_r4318;
initial arch_r4318 = 0;
reg [31:0] arch_r4319;
initial arch_r4319 = 0;
reg [31:0] arch_r4320;
initial arch_r4320 = 0;
reg [31:0] arch_r4321;
initial arch_r4321 = 0;
reg [31:0] arch_r4322;
initial arch_r4322 = 0;
reg [31:0] arch_r4323;
initial arch_r4323 = 0;
reg [31:0] arch_r4324;
initial arch_r4324 = 0;
reg [31:0] arch_r4325;
initial arch_r4325 = 0;
reg [31:0] arch_r4326;
initial arch_r4326 = 0;
reg [31:0] arch_r4327;
initial arch_r4327 = 0;
reg [31:0] arch_r4328;
initial arch_r4328 = 0;
reg [31:0] arch_r4329;
initial arch_r4329 = 0;
reg [4:0] arch_r4330;
initial arch_r4330 = 0;
reg [31:0] arch_r4331;
initial arch_r4331 = 0;
reg [11:0] arch_r4332;
initial arch_r4332 = 0;
reg [3:0] arch_r4333;
initial arch_r4333 = 0;
reg [4:0] arch_r4334;
initial arch_r4334 = 0;
reg arch_r4336;
initial arch_r4336 = 0;
reg [31:0] arch_r4339;
initial arch_r4339 = 0;
reg [31:0] arch_r4354;
initial arch_r4354 = 0;
reg [31:0] arch_r4355;
initial arch_r4355 = 0;
reg [31:0] arch_r4357;
initial arch_r4357 = 0;
reg [31:0] arch_r4362;
initial arch_r4362 = 0;
reg arch_r4379;
initial arch_r4379 = 0;
reg arch_r4384;
initial arch_r4384 = 0;
reg arch_r4390;
initial arch_r4390 = 0;
reg [5:0] arch_r4396;
initial arch_r4396 = 0;
reg [5:0] arch_r4397;
initial arch_r4397 = 0;
reg arch_r4424;
initial arch_r4424 = 0;
reg [31:0] arch_r4425;
initial arch_r4425 = 0;
reg [31:0] arch_r4427;
initial arch_r4427 = 0;
reg [31:0] arch_r4428;
initial arch_r4428 = 0;
reg [31:0] arch_r4429;
initial arch_r4429 = 0;
reg [31:0] arch_r4434;
initial arch_r4434 = 0;
reg arch_r4449;
initial arch_r4449 = 0;
reg arch_r4452;
initial arch_r4452 = 0;
reg [1:0] arch_r4453;
initial arch_r4453 = 0;
reg [5:0] arch_r4462;
initial arch_r4462 = 0;
reg arch_r4463;
initial arch_r4463 = 0;
reg [15:0] arch_r4465;
initial arch_r4465 = 0;
reg arch_r4468;
initial arch_r4468 = 0;
reg arch_r4469;
initial arch_r4469 = 0;
reg [5:0] arch_r4472;
initial arch_r4472 = 0;
reg [8:0] arch_r4473;
initial arch_r4473 = 0;
reg arch_r4474;
initial arch_r4474 = 0;
reg [31:0] arch_r4475;
initial arch_r4475 = 0;
reg arch_r4476;
initial arch_r4476 = 0;
reg arch_r4477;
initial arch_r4477 = 0;
reg [11:0] arch_r4481;
initial arch_r4481 = 0;
reg [4:0] arch_r4483;
initial arch_r4483 = 0;
reg arch_r4485;
initial arch_r4485 = 0;
reg arch_r4490;
initial arch_r4490 = 0;
reg [11:0] arch_r4496;
initial arch_r4496 = 0;
reg [4:0] arch_r4498;
initial arch_r4498 = 0;
reg [1:0] arch_r4499;
initial arch_r4499 = 0;
reg arch_r4508;
initial arch_r4508 = 0;
reg arch_r4513;
initial arch_r4513 = 0;
reg arch_r4520;
initial arch_r4520 = 0;
reg arch_r4522;
initial arch_r4522 = 0;
reg [5:0] arch_r4523;
initial arch_r4523 = 0;
reg arch_r4525;
initial arch_r4525 = 0;
reg [4:0] arch_r4528;
initial arch_r4528 = 0;
reg [2:0] arch_r4529;
initial arch_r4529 = 0;
reg arch_r4530;
initial arch_r4530 = 0;
reg [4:0] arch_r4531;
initial arch_r4531 = 0;
reg [29:0] arch_r4539;
initial arch_r4539 = 0;
reg [1:0] arch_r4540;
initial arch_r4540 = 0;
reg arch_r4542;
initial arch_r4542 = 0;
reg arch_r4544;
initial arch_r4544 = 0;
reg [15:0] arch_r4579;
initial arch_r4579 = 0;
reg [16:0] arch_r4581;
initial arch_r4581 = 0;
reg [16:0] arch_r4582;
initial arch_r4582 = 0;
reg [31:0] arch_r4615;
initial arch_r4615 = 0;
reg [31:0] arch_r4616;
initial arch_r4616 = 0;
reg [31:0] arch_r4617;
initial arch_r4617 = 0;
reg [31:0] arch_r4618;
initial arch_r4618 = 0;
reg [31:0] arch_r4619;
initial arch_r4619 = 0;
reg [31:0] arch_r4620;
initial arch_r4620 = 0;
reg [31:0] arch_r4621;
initial arch_r4621 = 0;
reg [31:0] arch_r4622;
initial arch_r4622 = 0;
reg [31:0] arch_r4623;
initial arch_r4623 = 0;
reg [31:0] arch_r4624;
initial arch_r4624 = 0;
reg [31:0] arch_r4625;
initial arch_r4625 = 0;
reg [31:0] arch_r4626;
initial arch_r4626 = 0;
reg [31:0] arch_r4627;
initial arch_r4627 = 0;
reg [31:0] arch_r4628;
initial arch_r4628 = 0;
reg [31:0] arch_r4629;
initial arch_r4629 = 0;
reg [31:0] arch_r4630;
initial arch_r4630 = 0;
reg [31:0] arch_r4631;
initial arch_r4631 = 0;
reg [31:0] arch_r4632;
initial arch_r4632 = 0;
reg [31:0] arch_r4633;
initial arch_r4633 = 0;
reg [31:0] arch_r4634;
initial arch_r4634 = 0;
reg [31:0] arch_r4635;
initial arch_r4635 = 0;
reg [31:0] arch_r4636;
initial arch_r4636 = 0;
reg [31:0] arch_r4637;
initial arch_r4637 = 0;
reg [7:0] arch_r4638;
initial arch_r4638 = 0;
reg [31:0] arch_r4639;
initial arch_r4639 = 0;
reg [31:0] arch_r4640;
initial arch_r4640 = 0;
reg [31:0] arch_r4641;
initial arch_r4641 = 0;
reg [7:0] arch_r4658;
initial arch_r4658 = 0;
reg [7:0] arch_r4687;
initial arch_r4687 = 0;
reg [7:0] arch_r4693;
initial arch_r4693 = 0;
reg [7:0] arch_r4731;
initial arch_r4731 = 0;
reg arch_r4949;
initial arch_r4949 = 0;
reg [1:0] arch_r5025;
initial arch_r5025 = 0;
reg [4:0] arch_r5155;
initial arch_r5155 = 0;
reg [4:0] arch_r5160;
initial arch_r5160 = 0;
reg [4:0] arch_r5169;
initial arch_r5169 = 0;
reg [7:0] arch_r5245;
initial arch_r5245 = 0;
reg arch_r5251;
initial arch_r5251 = 0;
reg [3:0] arch_r5406;
initial arch_r5406 = 0;
reg [31:0] arch_r5408;
initial arch_r5408 = 0;
reg [31:0] arch_r5409;
initial arch_r5409 = 0;
reg [31:0] arch_r5410;
initial arch_r5410 = 0;
reg [31:0] arch_r5413;
initial arch_r5413 = 0;
reg [31:0] arch_r5414;
initial arch_r5414 = 0;
reg [31:0] arch_r5415;
initial arch_r5415 = 0;
reg [4:0] arch_r5416;
initial arch_r5416 = 0;
reg [31:0] arch_r5454;
initial arch_r5454 = 0;
reg [31:0] arch_r5455;
initial arch_r5455 = 0;
reg [31:0] arch_r5456;
initial arch_r5456 = 0;
reg [31:0] arch_r5457;
initial arch_r5457 = 0;
reg [31:0] arch_r5458;
initial arch_r5458 = 0;
reg [31:0] arch_r5459;
initial arch_r5459 = 0;
reg [31:0] arch_r5460;
initial arch_r5460 = 0;
reg [31:0] arch_r5461;
initial arch_r5461 = 0;
reg [31:0] arch_r5467;
initial arch_r5467 = 0;
reg arch_r5664;
initial arch_r5664 = 0;
reg arch_r5670;
initial arch_r5670 = 0;
reg [5:0] arch_r5673;
initial arch_r5673 = 0;
wire [4:0] arch_r4538 = arch_r4244;
wire [11:0] arch_r4516 = arch_r4248;
wire [4:0] arch_r4514 = arch_r4250;
wire [31:0] arch_r4106 = arch_r4255;
wire [31:0] arch_r4107 = arch_r4256;
wire [1:0] arch_r4533 = arch_r4257;
wire [31:0] arch_r4109 = arch_r4259;
wire [31:0] arch_r4409 = arch_r4259;
wire [31:0] arch_r4110 = arch_r4260;
wire [31:0] arch_r4437 = arch_r4260;
wire [7:0] arch_r4112 = arch_r4271;
wire [7:0] arch_r4410 = arch_r4271;
wire [31:0] arch_r4113 = arch_r4272;
wire [31:0] arch_r4411 = arch_r4272;
wire [31:0] arch_r4114 = arch_r4273;
wire [31:0] arch_r4412 = arch_r4273;
wire [31:0] arch_r4115 = arch_r4274;
wire [31:0] arch_r4413 = arch_r4274;
wire [31:0] arch_r4116 = arch_r4275;
wire [31:0] arch_r4414 = arch_r4275;
wire [31:0] arch_r4117 = arch_r4276;
wire [31:0] arch_r4415 = arch_r4276;
wire [31:0] arch_r4118 = arch_r4277;
wire [31:0] arch_r4416 = arch_r4277;
wire [31:0] arch_r4119 = arch_r4278;
wire [31:0] arch_r4417 = arch_r4278;
wire [31:0] arch_r4120 = arch_r4279;
wire [31:0] arch_r4418 = arch_r4279;
wire [31:0] arch_r4121 = arch_r4280;
wire [31:0] arch_r4419 = arch_r4280;
wire [31:0] arch_r4122 = arch_r4281;
wire [31:0] arch_r4420 = arch_r4281;
wire [31:0] arch_r4123 = arch_r4282;
wire [31:0] arch_r4421 = arch_r4282;
wire [31:0] arch_r4124 = arch_r4283;
wire [31:0] arch_r4422 = arch_r4283;
wire [31:0] arch_r4125 = arch_r4284;
wire [31:0] arch_r4423 = arch_r4284;
wire [5:0] arch_r4537 = arch_r4286;
wire [5:0] arch_r4536 = arch_r4287;
wire [3:0] arch_r4535 = arch_r4288;
wire [7:0] arch_r4534 = arch_r4289;
wire [3:0] arch_r4126 = arch_r4295;
wire [3:0] arch_r4447 = arch_r4295;
wire [4:0] arch_r4127 = arch_r4296;
wire [4:0] arch_r4448 = arch_r4296;
wire [31:0] arch_r4550 = arch_r4298;
wire [31:0] arch_r4551 = arch_r4299;
wire [31:0] arch_r4552 = arch_r4300;
wire [31:0] arch_r4553 = arch_r4301;
wire [31:0] arch_r4554 = arch_r4302;
wire [31:0] arch_r4561 = arch_r4304;
wire [31:0] arch_r4562 = arch_r4305;
wire [31:0] arch_r4563 = arch_r4306;
wire [31:0] arch_r4564 = arch_r4307;
wire [31:0] arch_r4565 = arch_r4308;
wire [31:0] arch_r4572 = arch_r4310;
wire [31:0] arch_r4573 = arch_r4311;
wire [31:0] arch_r4574 = arch_r4312;
wire [31:0] arch_r4575 = arch_r4313;
wire [31:0] arch_r4576 = arch_r4314;
wire [31:0] arch_r4128 = arch_r4320;
wire [31:0] arch_r4385 = arch_r4320;
wire [31:0] arch_r4129 = arch_r4321;
wire [31:0] arch_r4386 = arch_r4321;
wire [31:0] arch_r4130 = arch_r4322;
wire [31:0] arch_r4387 = arch_r4322;
wire [31:0] arch_r4131 = arch_r4323;
wire [31:0] arch_r4388 = arch_r4323;
wire [31:0] arch_r4132 = arch_r4324;
wire [31:0] arch_r4389 = arch_r4324;
wire [31:0] arch_r4133 = arch_r4325;
wire [31:0] arch_r4391 = arch_r4325;
wire [31:0] arch_r4134 = arch_r4326;
wire [31:0] arch_r4392 = arch_r4326;
wire [31:0] arch_r4135 = arch_r4327;
wire [31:0] arch_r4393 = arch_r4327;
wire [31:0] arch_r4136 = arch_r4328;
wire [31:0] arch_r4394 = arch_r4328;
wire [31:0] arch_r4519 = arch_r4329;
wire [4:0] arch_r4518 = arch_r4330;
wire [31:0] arch_r4517 = arch_r4331;
wire [3:0] arch_r4515 = arch_r4333;
wire [31:0] arch_r5411 = arch_r4354;
wire [31:0] arch_r5412 = arch_r4355;
wire [31:0] arch_r5407 = arch_r4357;
wire arch_r4455 = arch_r4468;
wire arch_r4464 = arch_r4468;
wire [1:0] arch_r4484 = arch_r4499;

// FU c0.int_mul__w14__u5__s10__VDSP1[0]
wire [13:0] fu_c0_int_mul__w14__u5__s10__VDSP1_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(14),
    .A_WIDTH(5),
    .B_WIDTH(10),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(14),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w14__u5__s10__VDSP1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w14__u5__s10__VDSP1_0_ce_drive),
    .din0(fu_c0_int_mul__w14__u5__s10__VDSP1_0_p0_arm0),
    .din1(10'd273),
    .dout(fu_c0_int_mul__w14__u5__s10__VDSP1_0_y)
);

// FU c0.int_mul__w26__u15__s12__VDSP1[0]
wire [25:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(26),
    .A_WIDTH(15),
    .B_WIDTH(12),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(26),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w26__u15__s12__VDSP1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w26__u15__s12__VDSP1_0_ce_drive),
    .din0(fu_c0_int_mul__w26__u15__s12__VDSP1_0_a_drive),
    .din1(12'd1875),
    .dout(fu_c0_int_mul__w26__u15__s12__VDSP1_0_y)
);

// FU c0.int_shift__w4__s4__u2__a5f0p0p1__VLUT4[0]
wire [3:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(4),
    .SHIFT_W(5),
    .OUT_WIDTH(4),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(2),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk10000098_r0_live),
    .sel(2'd1),
    .a(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p0_arm0),
    .shamt({1'b0, 1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_y)
);

// bank_2 (96 words × 256 bits)
wire bank_2_p0_en;
wire [6:0] bank_2_p0_addr;
wire signed [255:0] bank_2_p0_wdata;
wire bank_2_p1_en;
wire [6:0] bank_2_p1_addr;
wire signed [255:0] bank_2_p1_rdata;
wire signed [255:0] bank_2_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(256), .ADDR_W(7), .DEPTH(96), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(256), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_2 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_2_p0_en),
    .w_addr(bank_2_p0_addr[6:0]),
    .w_data(bank_2_p0_wdata[255:0]),
    .w_be(1'd1),
    .r_en(bank_2_p1_en),
    .r_addr(bank_2_p1_addr[6:0]),
    .r_data(bank_2_p1_rdata), .r_data_native(bank_2_p1_rdata_native)
);

// bank_6 (32 words × 32 bits)
wire bank_6_p0_en;
wire [4:0] bank_6_p0_addr;
wire signed [31:0] bank_6_p0_wdata;
wire bank_6_p1_en;
wire signed [31:0] bank_6_p1_rdata;
wire signed [31:0] bank_6_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(5), .DEPTH(32), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_6 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_6_p0_en),
    .w_addr(bank_6_p0_addr[4:0]),
    .w_data(bank_6_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_6_p1_en),
    .r_addr(direct_out_b10000160_c1_s1_use_e1_exclude_c1_s1[4:0]),
    .r_data(bank_6_p1_rdata), .r_data_native(bank_6_p1_rdata_native)
);

// bank_11 (32 words × 32 bits)
wire bank_11_p0_en;
wire [4:0] bank_11_p0_addr;
wire signed [31:0] bank_11_p0_wdata;
wire bank_11_p1_en;
wire signed [31:0] bank_11_p1_rdata;
wire signed [31:0] bank_11_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(5), .DEPTH(32), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_11 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_11_p0_en),
    .w_addr(bank_11_p0_addr[4:0]),
    .w_data(bank_11_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_11_p1_en),
    .r_addr(arch_r4538[4:0]),
    .r_data(bank_11_p1_rdata), .r_data_native(bank_11_p1_rdata_native)
);

wire [255:0] mem_ld_k2_p1_w256u = bank_2_p1_rdata;
// Producer-qualified local completion-value registers
reg [31:0] lreg_b10000058_c0_s2_2;
reg [31:0] lreg_b10000058_c0_s15_15;
reg [31:0] lreg_b10000114_c0_s2_2;
reg [31:0] lreg_b10000114_c0_s3_3;
reg [31:0] lreg_b10000114_c0_s16_16;
reg [31:0] lreg_b10000117_c0_s19_19;
reg lreg_b10000117_c0_s36_36;
reg [31:0] lreg_b10000122_c0_s19_19;
reg lreg_b10000122_c0_s36_36;
reg [31:0] lreg_b10000130_c0_s19_19;
reg lreg_b10000130_c0_s36_36;
reg lreg_b10000130_c0_s40_40;
reg [29:0] lreg_b10000160_c0_s13_13;
reg [4:0] lreg_b10000170_c0_s13_13;
reg [31:0] lreg_b10000170_c0_s14_14;
reg lreg_b10000170_c0_s16_16;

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
assign stream_pin_endpoint1_field4 = input_home_p1_head4;
assign stream_pin_endpoint1_field5 = input_home_p1_head5;
assign stream_pin_endpoint1_field6 = input_home_p1_head6;
assign stream_pin_endpoint1_field7 = input_home_p1_head7;
assign stream_pin_endpoint1_field8 = input_home_p1_head8;
assign stream_pin_endpoint1_field9 = input_home_p1_head9;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = endpoint2_quota;
assign stream_pin_endpoint2_enqueue = endpoint2_enqueue;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_reserved_next = 1'd0;
assign stream_pin_endpoint2_quota_next = blk10000170_r0_candidate_next;
assign stream_pin_endpoint2_field0 = stream_enqueue_p2_field0;
assign stream_pin_endpoint2_field1 = stream_enqueue_p2_field1;
assign stream_pin_endpoint2_field2 = stream_enqueue_p2_field2;
assign stream_pin_endpoint2_field3 = stream_enqueue_p2_field3;
assign stream_pin_endpoint2_field4 = stream_enqueue_p2_field4;
assign stream_pin_endpoint2_field5 = 32'd0;
assign stream_pin_endpoint2_field6 = 32'd0;
assign stream_pin_endpoint2_field7 = 32'd0;
assign stream_pin_endpoint2_field8 = 32'd0;
assign stream_pin_endpoint2_field9 = 32'd0;
assign stream_pin_endpoint2_field10 = 32'd0;
assign stream_pin_endpoint2_field11 = 32'd0;
assign stream_pin_endpoint2_field12 = stream_enqueue_p2_field12;
assign stream_pin_endpoint2_field13 = stream_enqueue_p2_field13;
assign stream_pin_endpoint2_field14 = stream_enqueue_p2_field14;
assign stream_pin_endpoint2_field15 = stream_enqueue_p2_field15;
assign stream_pin_endpoint2_field16 = stream_enqueue_p2_field16;
assign stream_pin_endpoint2_field17 = stream_enqueue_p2_field17;
assign stream_pin_endpoint2_field18 = stream_enqueue_p2_field18;
assign stream_pin_endpoint2_field19 = stream_enqueue_p2_field19;
assign stream_pin_endpoint2_field20 = stream_enqueue_p2_field20;
assign stream_pin_endpoint2_field21 = stream_enqueue_p2_field21;
assign stream_pin_endpoint2_field22 = stream_enqueue_p2_field22;
assign stream_pin_endpoint2_field23 = stream_enqueue_p2_field23;
assign stream_pin_endpoint2_field24 = stream_enqueue_p2_field24;
assign stream_pin_endpoint2_field25 = stream_enqueue_p2_field25;
assign stream_pin_endpoint2_field26 = stream_enqueue_p2_field26;
assign pipeline_b170_v4591_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4110 : pipeline_b170_v4591_g0_q);
assign pipeline_b170_v4589_g0_read_e0_w5u = (blk10000170_admission_first ? arch_r4108 : pipeline_b170_v4589_g0_q);
assign pipeline_b170_v4593_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4113 : pipeline_b170_v4593_g0_q);
assign direct_out_b10000002_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000002_c0_s2_use_e0_exclude_c0_s2 = (|arch_r4260);
assign direct_out_b10000002_c0_s4_use_e0_exclude_c0_s4 = (!($unsigned(arch_r4260) < $unsigned({{27{1'b0}}, arch_r4258})));
assign initial_r4291_read = (blk10000029_r0_first ? in_param_0 : arch_r4291);
assign direct_out_b10000004_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000004_c0_s1_use_e0_exclude_c0_s1 = ({{31{1'b0}}, arch_r4239} ^ 32'd1);
assign direct_out_b10000004_c0_s2_use_e0_exclude_c0_s2 = (!arch_r4384);
assign direct_out_b10000004_c0_s6_use_e0_exclude_c0_s6 = (|arch_r4260);
assign direct_out_b10000004_c0_s8_use_e0_exclude_c0_s8 = (!($unsigned(arch_r4260) < $unsigned({{27{1'b0}}, arch_r4258})));
assign direct_out_b10000008_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000008_c0_s2_use_e0_exclude_c0_s2 = (|arch_r4437);
assign direct_out_b10000008_c0_s4_use_e0_exclude_c0_s4 = (!($unsigned(arch_r4437) < $unsigned({{27{1'b0}}, arch_r4258})));
assign direct_out_b10000011_c0_s0_use_e0_exclude_c0_s0 = ($unsigned(32'd15) < $unsigned(arch_r4437));
assign direct_out_b10000011_c0_s1_use_e0_exclude_c0_s1 = (|arch_r4437);
assign direct_out_b10000015_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4529};
assign direct_out_b10000015_c0_s1_use_e0_exclude_c0_s1 = ({{31{1'b0}}, arch_r4525} ^ 32'd1);
assign direct_out_b10000015_c0_s2_use_e0_exclude_c0_s2 = (!(|{{30{1'b0}}, arch_r4533}));
assign direct_out_b10000015_c0_s6_use_e0_exclude_c0_s6 = (|arch_r4260);
assign direct_out_b10000015_c0_s8_use_e0_exclude_c0_s8 = (!($unsigned(arch_r4260) < $unsigned({{27{1'b0}}, arch_r4531})));
assign direct_out_b10000022_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000022_c0_s2_use_e0_exclude_c0_s2 = (!arch_r4239);
assign direct_out_b10000022_c0_s4_use_e0_exclude_c0_s4 = (|arch_r4260);
assign direct_out_b10000022_c0_s6_use_e0_exclude_c0_s6 = (!($unsigned(arch_r4260) < $unsigned({{27{1'b0}}, arch_r4258})));
assign direct_out_b10000023_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000023_c0_s2_use_e0_exclude_c0_s2 = (!arch_r4239);
assign direct_out_b10000023_c0_s4_use_e0_exclude_c0_s4 = (|arch_r4260);
assign direct_out_b10000023_c0_s6_use_e0_exclude_c0_s6 = (!($unsigned(arch_r4260) < $unsigned({{27{1'b0}}, arch_r4258})));
assign direct_out_b10000024_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000024_c0_s2_use_e0_exclude_c0_s2 = (!arch_r4239);
assign direct_out_b10000024_c0_s4_use_e0_exclude_c0_s4 = (|arch_r4260);
assign direct_out_b10000024_c0_s6_use_e0_exclude_c0_s6 = (!($unsigned(arch_r4260) < $unsigned({{27{1'b0}}, arch_r4258})));
assign direct_out_b10000025_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r4127}) == $unsigned(32'd14));
wire direct_out_b10000025_c0_s2_use_e0_exclude_c0_s2 = (|{{28{1'b0}}, arch_r4126});
wire [2:0] direct_out_b10000027_c0_s0_use_e0_exclude_c0_s0 = (arch_r5664 ? 3'd2 : 3'd5);
assign direct_out_b10000029_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000029_c0_s2_use_e0_exclude_c0_s2 = (|{{30{1'b0}}, arch_r4257});
assign blk10000029_c0_branch_1f_use_e0 = (!endpoint1_valid);
wire direct_out_b10000031_c0_s0_use_e0_exclude_c0_s0 = (|{{30{1'b0}}, arch_r4257});
assign direct_out_b10000031_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b10000031_c0_s0_use_e0_exclude_c0_s0 | arch_r4239);
assign direct_out_b10000032_c0_s0_use_e0_exclude_c0_s0 = ({{29{1'b0}}, arch_r4241} << 24);
assign direct_out_b10000033_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000034_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r4693}) == $unsigned(32'd1));
assign direct_out_b10000035_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000036_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r4687}) == $unsigned(32'd6));
assign blk10000036_c0_branch_1t_use_e0 = (!(|arch_r4259));
assign blk10000036_c0_branch_1f_use_e0 = (|arch_r4259);
assign direct_out_b10000037_c0_s0_use_e0_exclude_c0_s0 = ($unsigned(arch_r4272) < $unsigned({{27{1'b0}}, arch_r4258}));
assign direct_out_b10000037_c0_s1_use_e0_exclude_c0_s1 = (!($unsigned(arch_r4260) < $unsigned({{27{1'b0}}, arch_r4258})));
assign direct_out_b10000039_c0_s0_use_e0_exclude_c0_s0 = arch_r4336;
assign direct_out_b10000039_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{arch_r4658[7]}}, arch_r4658}) != $unsigned(32'd1));
assign blk10000040_r0_c0_commit = (blk10000040_r0_live & input_home_p1_present);
assign direct_out_b10000040_c0_s0_use_e0_exclude_c0_s0 = blk10000040_write_1_0_4339_data[3:0];
assign blk10000041_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r5406}) == $unsigned(32'd5));
assign blk10000041_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5406}) != $unsigned(32'd5));
assign blk10000041_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5406}) == $unsigned(32'd6));
assign blk10000041_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5406}) != $unsigned(32'd6));
assign direct_out_b10000043_c0_s0_use_e0_exclude_c0_s0 = (arch_r5414 >> 29);
assign direct_out_b10000043_c0_s6_use_e0_exclude_c0_s6 = ({{5{arch_r5414[4]}}, arch_r5414[4:0]} << 5);
assign direct_out_b10000043_c0_s9_use_e0_exclude_c0_s9 = ({{2{1'b0}}, arch_r4246} << 2);
wire [255:0] store_b43_c0_s12_payload_use_e0 = {arch_r5413, arch_r5412, arch_r5411, arch_r5410, arch_r5409, arch_r5408, arch_r5407, arch_r4339};
wire [4:0] direct_out_b10000043_c0_s13_use_e0_exclude_c0_s13 = arch_r5414[4:0];
wire [31:0] store_b43_c0_s15_payload_use_e0 = arch_r5415;
assign direct_out_b10000045_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{arch_r5416[4]}}, arch_r5416}) < $unsigned(32'd3));
wire [29:0] direct_out_b10000046_c0_s0_use_e0_exclude_c0_s0 = (arch_r4246 + 30'd1);
assign blk10000048_r0_c0_commit = (blk10000048_r0_c0_active & input_home_p0_present);
wire blk10000048_r0_step = (blk10000048_r0_live & ((!blk10000048_r0_c0_active) | input_home_p0_present));
assign direct_out_b10000050_c0_s0_use_e0_exclude_c0_s0 = (!(|{{30{1'b0}}, arch_r4257}));
assign direct_out_b10000050_c0_s2_use_e0_exclude_c0_s2 = arch_r4239;
wire direct_out_b10000052_c0_s0_use_e0_exclude_c0_s0 = (arch_r4257[0] + 1'd1);
assign direct_out_b10000052_c0_s1_use_e0_exclude_c0_s1 = {{29{1'b0}}, arch_r4247};
assign direct_out_b10000053_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
wire [1:0] direct_out_b10000053_c0_s2_use_e0_exclude_c0_s2 = arch_r4391[1:0];
assign direct_out_b10000054_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r4731}) == $unsigned(32'd3));
assign blk10000055_c0_branch_use_e0 = (!(|{{28{1'b0}}, arch_r4295}));
assign direct_out_b10000056_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r4296}) == $unsigned(32'd14));
assign direct_out_b10000058_c0_s1_use_e0_exclude_c0_s1 = arch_r4240;
wire [31:0] direct_out_b10000058_c0_s2_use_e0_exclude_c0_s2 = {{26{1'b0}}, arch_r4396};
assign direct_out_b10000058_c0_s3_use_e0_exclude_c0_s3 = {{31{1'b0}}, arch_r4264};
assign direct_out_b10000058_c0_s4_use_e0_exclude_c0_s4 = {{28{1'b0}}, arch_r4295};
assign direct_out_b10000058_c0_s5_use_e0_exclude_c0_s5 = {{27{1'b0}}, arch_r4296};
assign direct_out_b10000058_c0_s6_use_e0_exclude_c0_s6 = {{27{1'b0}}, arch_r4253};
assign direct_out_b10000058_c0_s7_use_e0_exclude_c0_s7 = {{22{1'b0}}, arch_r4262};
assign direct_out_b10000058_c0_s8_use_e0_exclude_c0_s8 = {{20{1'b0}}, arch_r4248};
assign direct_out_b10000058_c0_s9_use_e0_exclude_c0_s9 = {{24{1'b0}}, arch_r4270};
assign direct_out_b10000058_c0_s10_use_e0_exclude_c0_s10 = {{24{1'b0}}, arch_r4269};
assign direct_out_b10000058_c0_s11_use_e0_exclude_c0_s11 = {{28{1'b0}}, arch_r4268};
assign direct_out_b10000058_c0_s12_use_e0_exclude_c0_s12 = {{26{1'b0}}, arch_r4267};
assign direct_out_b10000058_c0_s13_use_e0_exclude_c0_s13 = {{26{1'b0}}, arch_r4266};
assign direct_out_b10000058_c0_s14_use_e0_exclude_c0_s14 = {{20{1'b0}}, arch_r4265};
assign direct_out_b10000058_c2_s0_use_e2_exclude_c2_s0 = {{18{1'b0}}, fu_c0_int_mul__w14__u5__s10__VDSP1_0_y};
assign direct_out_b10000059_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{31{1'b0}}, arch_r4390}) != $unsigned(32'd1));
assign direct_out_b10000060_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000060_c0_s2_use_e0_exclude_c0_s2 = (arch_r4391 >> 4);
wire [31:0] direct_out_b10000060_c0_s4_use_e0_exclude_c0_s4 = (arch_r4259 - {{26{1'b0}}, direct_out_b10000060_c0_s3_use_e0_exclude_c0_s3});
assign direct_out_b10000061_c0_s0_use_e0_exclude_c0_s0 = arch_r4272[3:0];
wire [31:0] direct_out_b10000061_c0_s2_use_e0_exclude_c0_s2 = {arch_r4388[7:0], arch_r4388[15:8], arch_r4388[23:16], arch_r4388[31:24]};
wire [31:0] direct_out_b10000061_c0_s3_use_e0_exclude_c0_s3 = {arch_r4389[7:0], arch_r4389[15:8], arch_r4389[23:16], arch_r4389[31:24]};
wire [31:0] direct_out_b10000061_c0_s4_use_e0_exclude_c0_s4 = {arch_r4386[7:0], arch_r4386[15:8], arch_r4386[23:16], arch_r4386[31:24]};
wire [31:0] direct_out_b10000061_c0_s5_use_e0_exclude_c0_s5 = {arch_r4387[7:0], arch_r4387[15:8], arch_r4387[23:16], arch_r4387[31:24]};
wire [31:0] direct_out_b10000061_c0_s6_use_e0_exclude_c0_s6 = {arch_r4394[7:0], arch_r4394[15:8], arch_r4394[23:16], arch_r4394[31:24]};
wire [31:0] direct_out_b10000061_c0_s7_use_e0_exclude_c0_s7 = {arch_r4385[7:0], arch_r4385[15:8], arch_r4385[23:16], arch_r4385[31:24]};
wire [31:0] direct_out_b10000061_c0_s8_use_e0_exclude_c0_s8 = {arch_r4392[7:0], arch_r4392[15:8], arch_r4392[23:16], arch_r4392[31:24]};
wire [31:0] direct_out_b10000061_c0_s9_use_e0_exclude_c0_s9 = {arch_r4393[7:0], arch_r4393[15:8], arch_r4393[23:16], arch_r4393[31:24]};
assign direct_out_b10000061_c0_s10_use_e0_exclude_c0_s10 = ({{1{1'b0}}, arch_r4397} + arch_r4272[6:0]);
assign direct_out_b10000062_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000062_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b10000062_c0_s1_use_e0_exclude_c0_s1 ? arch_r4409 : arch_r4260);
assign blk10000063_c0_branch_use_e0 = ($unsigned(arch_r4425) < $unsigned({{27{1'b0}}, arch_r4258}));
assign blk10000063_c0_branch_0f_use_e0 = (!($unsigned(arch_r4425) < $unsigned({{27{1'b0}}, arch_r4258})));
assign blk10000063_c0_branch_1t_use_e0 = arch_r4424;
assign blk10000063_c0_branch_1f_use_e0 = (!arch_r4424);
assign direct_out_b10000067_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, arch_r4410} >> 3);
assign direct_out_b10000068_c0_s0_use_e0_exclude_c0_s0 = arch_r5155;
assign direct_out_b10000069_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r5169}) == $unsigned(32'd1));
assign direct_out_b10000070_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r5169}) == $unsigned(32'd2));
assign direct_out_b10000071_c0_s0_use_e0_exclude_c0_s0 = arch_r5155;
assign direct_out_b10000072_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r5160}) == $unsigned(32'd4));
assign direct_out_b10000073_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r5160}) == $unsigned(32'd5));
assign blk10000081_c0_branch_use_e0 = ($unsigned(32'd8) < $unsigned({{27{1'b0}}, arch_r4258}));
assign direct_out_b10000083_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4241};
assign direct_out_b10000083_c0_s2_use_e0_exclude_c0_s2 = arch_r4410[2:0];
wire [31:0] direct_out_b10000083_c0_s7_use_e0_exclude_c0_s7 = ({{8{arch_r4428[23]}}, arch_r4428[23:0]} << 8);
assign direct_out_b10000083_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b10000083_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000083_c0_s7_use_e0_exclude_c0_s7 : arch_r4428);
wire [23:0] direct_out_b10000083_c0_s11_use_e0_exclude_c0_s11 = (arch_r4427 >> 8);
assign direct_out_b10000083_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b10000083_c0_s13_use_e0_exclude_c0_s13 ? {{8{1'b0}}, direct_out_b10000083_c0_s11_use_e0_exclude_c0_s11} : arch_r4427);
assign direct_out_b10000083_c0_s15_use_e0_exclude_c0_s15 = (arch_r4428 >> 24);
assign direct_out_b10000083_c0_s16_use_e0_exclude_c0_s16 = ({{8{arch_r4429[23]}}, arch_r4429[23:0]} << 8);
assign direct_out_b10000083_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b10000083_c0_s9_use_e0_exclude_c0_s9 ? direct_out_b10000083_c0_s17_use_e0_exclude_c0_s17 : arch_r4429);
wire [4:0] direct_out_b10000083_c0_s32_use_e0_exclude_c0_s32 = arch_r4258;
wire [31:0] direct_out_b10000083_c0_s41_use_e0_exclude_c0_s41 = (direct_out_b10000083_c0_s40_use_e0_exclude_c0_s40 ? arch_r4429 : direct_out_b10000083_c0_s39_use_e0_exclude_c0_s39);
wire [7:0] direct_out_b10000083_c0_s42_use_e0_exclude_c0_s42 = (arch_r4410 + {{3{1'b0}}, direct_out_b10000083_c0_s32_use_e0_exclude_c0_s32});
wire [31:0] direct_out_b10000083_c0_s43_use_e0_exclude_c0_s43 = (arch_r4260 - {{27{1'b0}}, arch_r4258});
wire [31:0] direct_out_b10000083_c0_s44_use_e0_exclude_c0_s44 = (arch_r4411 - {{27{1'b0}}, arch_r4258});
assign direct_out_b10000084_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r5245}) == $unsigned(32'd4));
wire direct_out_b10000084_c0_s1_use_e0_exclude_c0_s1 = arch_r4251;
wire direct_out_b10000086_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r4258}) < $unsigned(32'd8));
assign direct_out_b10000086_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b10000086_c0_s0_use_e0_exclude_c0_s0 ? arch_r4258[3:0] : 4'd8);
assign direct_out_b10000086_c0_s14_use_e0_exclude_c0_s14 = arch_r4293[8:0];
assign direct_out_b10000086_c0_s15_use_e0_exclude_c0_s15 = (arch_r4434 & direct_out_b10000086_c0_s13_use_e0_exclude_c0_s13);
assign blk10000087_c0_branch_use_e0 = arch_r5251;
assign direct_out_b10000088_c0_s0_use_e0_exclude_c0_s0 = (arch_r4434 >> 28);
assign direct_out_b10000088_c0_s5_use_e0_exclude_c0_s5 = (arch_r4434 >> 24);
wire direct_out_b10000089_c0_s0_use_e0_exclude_c0_s0 = (!arch_r4263);
assign blk10000089_c0_branch_use_e0 = arch_r4263;
assign blk10000090_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4447}) == $unsigned(32'd1));
assign blk10000090_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4447}) != $unsigned(32'd1));
assign blk10000090_c0_branch_1t_use_e0 = (|{{28{1'b0}}, arch_r4447});
assign blk10000090_c0_branch_1f_use_e0 = (!(|{{28{1'b0}}, arch_r4447}));
assign direct_out_b10000092_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r4448}) != $unsigned(32'd16));
assign blk10000093_c0_branch_use_e0 = ($unsigned({{27{1'b0}}, arch_r4448}) != $unsigned(32'd9));
assign blk10000093_c0_branch_1t_use_e0 = ($unsigned({{27{1'b0}}, arch_r4448}) == $unsigned(32'd14));
assign blk10000093_c0_branch_1f_use_e0 = ($unsigned({{27{1'b0}}, arch_r4448}) != $unsigned(32'd14));
assign blk10000093_c0_branch_0f_use_e0 = ($unsigned({{27{1'b0}}, arch_r4448}) == $unsigned(32'd9));
assign direct_out_b10000098_c0_s0_use_e0_exclude_c0_s0 = arch_r4294[2:0];
assign direct_out_b10000098_c0_s2_use_e0_exclude_c0_s2 = fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_y[0];
wire direct_out_b10000098_c0_s6_use_e0_exclude_c0_s6 = (arch_r4251 | arch_r4452);
wire direct_out_b10000098_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b10000098_c0_s6_use_e0_exclude_c0_s6 ? arch_r4452 : direct_out_b10000098_c0_s5_use_e0_exclude_c0_s5);
wire direct_out_b10000099_c0_s0_use_e0_exclude_c0_s0 = arch_r4240;
wire direct_out_b10000099_c0_s1_use_e0_exclude_c0_s1 = (arch_r4455 | direct_out_b10000099_c0_s0_use_e0_exclude_c0_s0);
assign blk10000099_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4447}) == $unsigned(32'd1));
assign blk10000099_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4447}) != $unsigned(32'd1));
assign blk10000099_c0_branch_1t_use_e0 = (|{{28{1'b0}}, arch_r4447});
assign blk10000099_c0_branch_1f_use_e0 = (!(|{{28{1'b0}}, arch_r4447}));
wire direct_out_b10000101_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r4448}) == $unsigned(32'd16));
assign direct_out_b10000101_c0_s1_use_e0_exclude_c0_s1 = (arch_r4449 & direct_out_b10000101_c0_s0_use_e0_exclude_c0_s0);
assign blk10000102_c0_branch_use_e0 = ($unsigned({{27{1'b0}}, arch_r4448}) == $unsigned(32'd9));
assign blk10000102_c0_branch_0f_use_e0 = ($unsigned({{27{1'b0}}, arch_r4448}) != $unsigned(32'd9));
assign blk10000102_c0_branch_1t_use_e0 = ($unsigned({{27{1'b0}}, arch_r4448}) != $unsigned(32'd14));
assign blk10000102_c0_branch_1f_use_e0 = ($unsigned({{27{1'b0}}, arch_r4448}) == $unsigned(32'd14));
assign direct_out_b10000104_c0_s0_use_e0_exclude_c0_s0 = arch_r4449;
assign direct_out_b10000106_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{31{1'b0}}, arch_r4449}) != $unsigned(32'd1));
assign direct_out_b10000108_c0_s0_use_e0_exclude_c0_s0 = ({{2{1'b0}}, arch_r4261} << 2);
assign direct_out_b10000108_c0_s1_use_e0_exclude_c0_s1 = ({{4{1'b0}}, arch_r4261} << 4);
assign direct_out_b10000108_c0_s3_use_e0_exclude_c0_s3 = ({{6{1'b0}}, arch_r4261} << 6);
assign direct_out_b10000108_c0_s4_use_e0_exclude_c0_s4 = ({{5{1'b0}}, arch_r4261} << 5);
assign direct_out_b10000108_c0_s5_use_e0_exclude_c0_s5 = ({{5{1'b0}}, arch_r4261} + direct_out_b10000108_c0_s2_use_e0_exclude_c0_s2);
assign direct_out_b10000108_c0_s9_use_e0_exclude_c0_s9 = ($unsigned({{26{1'b0}}, arch_r4462}) == $unsigned(32'd43));
assign direct_out_b10000108_c0_s11_use_e0_exclude_c0_s11 = ($unsigned({{26{1'b0}}, arch_r4462}) == $unsigned(32'd48));
assign blk10000108_c0_branch_use_e0 = (!($unsigned(arch_r4437) < $unsigned({{16{(($signed(direct_out_b10000108_c0_s12_use_e0_exclude_c0_s12) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000108_c0_s12_use_e0_exclude_c0_s12})));
assign blk10000108_c0_branch_1f_use_e0 = (!arch_r4464);
assign blk10000108_c0_branch_0f_use_e0 = ($unsigned(arch_r4437) < $unsigned({{16{(($signed(direct_out_b10000108_c0_s12_use_e0_exclude_c0_s12) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000108_c0_s12_use_e0_exclude_c0_s12}));
wire [1:0] direct_out_b10000109_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, arch_r4469} + {{1{1'b0}}, arch_r4468});
assign blk10000111_c0_branch_use_e0 = (!(|{{28{1'b0}}, arch_r4447}));
assign direct_out_b10000112_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r4448}) == $unsigned(32'd14));
assign direct_out_b10000114_c0_s1_use_e0_exclude_c0_s1 = arch_r4463;
wire [31:0] direct_out_b10000114_c0_s2_use_e0_exclude_c0_s2 = {{16{arch_r4465[15]}}, arch_r4465};
wire [31:0] direct_out_b10000114_c0_s3_use_e0_exclude_c0_s3 = {{26{1'b0}}, arch_r4472};
assign direct_out_b10000114_c0_s4_use_e0_exclude_c0_s4 = {{31{1'b0}}, arch_r4264};
assign direct_out_b10000114_c0_s5_use_e0_exclude_c0_s5 = {{28{1'b0}}, arch_r4447};
assign direct_out_b10000114_c0_s6_use_e0_exclude_c0_s6 = {{27{1'b0}}, arch_r4448};
assign direct_out_b10000114_c0_s7_use_e0_exclude_c0_s7 = {{27{1'b0}}, arch_r4253};
assign direct_out_b10000114_c0_s8_use_e0_exclude_c0_s8 = {{22{1'b0}}, arch_r4262};
assign direct_out_b10000114_c0_s9_use_e0_exclude_c0_s9 = {{20{1'b0}}, arch_r4248};
assign direct_out_b10000114_c0_s10_use_e0_exclude_c0_s10 = {{24{1'b0}}, arch_r4270};
assign direct_out_b10000114_c0_s11_use_e0_exclude_c0_s11 = {{24{1'b0}}, arch_r4269};
assign direct_out_b10000114_c0_s12_use_e0_exclude_c0_s12 = {{28{1'b0}}, arch_r4268};
assign direct_out_b10000114_c0_s13_use_e0_exclude_c0_s13 = {{26{1'b0}}, arch_r4267};
assign direct_out_b10000114_c0_s14_use_e0_exclude_c0_s14 = {{26{1'b0}}, arch_r4266};
assign direct_out_b10000114_c0_s15_use_e0_exclude_c0_s15 = {{20{1'b0}}, arch_r4265};
assign direct_out_b10000114_c2_s0_use_e2_exclude_c2_s0 = {{18{1'b0}}, fu_c0_int_mul__w14__u5__s10__VDSP1_0_y};
assign blk10000115_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r5025}) == $unsigned(32'd1));
assign direct_out_b10000116_c0_s0_use_e0_exclude_c0_s0 = arch_r4293[8:0];
assign direct_out_b10000116_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, arch_r4261} + 10'd1023);
assign direct_out_b10000116_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{31{1'b0}}, arch_r4264}) == $unsigned(32'd1));
assign direct_out_b10000116_c0_s7_use_e0_exclude_c0_s7 = ($unsigned({{23{1'b0}}, arch_r4261}) != $unsigned(32'd1));
assign direct_out_b10000116_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{31{1'b0}}, arch_r4264}) != $unsigned(32'd1));
wire [31:0] direct_out_b10000116_c0_s10_use_e0_exclude_c0_s10 = ({{21{(($signed(direct_out_b10000116_c0_s4_use_e0_exclude_c0_s4) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000116_c0_s4_use_e0_exclude_c0_s4} + {{22{1'b0}}, arch_r4262});
wire direct_out_b10000116_c0_s11_use_e0_exclude_c0_s11 = (|{{23{1'b0}}, arch_r4261});
assign blk10000116_c0_branch_use_e0 = (!arch_r4297);
assign direct_out_b10000117_c0_s0_use_e0_exclude_c0_s0 = (arch_r4300 >> 10);
assign direct_out_b10000117_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000117_c0_s2_use_e0_exclude_c0_s2 ? {{1{1'b0}}, arch_r4473} : direct_out_b10000117_c0_s1_use_e0_exclude_c0_s1);
assign direct_out_b10000117_c0_s6_use_e0_exclude_c0_s6 = (arch_r4298 >> 28);
wire [7:0] direct_out_b10000117_c0_s9_use_e0_exclude_c0_s9 = arch_r4299[7:0];
assign direct_out_b10000117_c0_s10_use_e0_exclude_c0_s10 = (arch_r4298 >> 8);
assign direct_out_b10000117_c0_s12_use_e0_exclude_c0_s12 = (arch_r4298 >> 18);
assign direct_out_b10000117_c0_s14_use_e0_exclude_c0_s14 = arch_r4300[9:0];
assign direct_out_b10000117_c0_s15_use_e0_exclude_c0_s15 = (arch_r4298 >> 12);
assign direct_out_b10000117_c0_s17_use_e0_exclude_c0_s17 = (arch_r4299 >> 8);
assign direct_out_b10000117_c0_s20_use_e0_exclude_c0_s20 = (arch_r4298 >> 24);
assign direct_out_b10000117_c0_s22_use_e0_exclude_c0_s22 = ($unsigned({{24{1'b0}}, direct_out_b10000117_c0_s9_use_e0_exclude_c0_s9}) == $unsigned({{24{1'b0}}, arch_r4269}));
assign direct_out_b10000117_c0_s23_use_e0_exclude_c0_s23 = ($unsigned({{28{1'b0}}, direct_out_b10000117_c0_s11_use_e0_exclude_c0_s11}) == $unsigned({{24{1'b0}}, arch_r4270}));
assign direct_out_b10000117_c0_s25_use_e0_exclude_c0_s25 = ($unsigned({{28{1'b0}}, direct_out_b10000117_c0_s21_use_e0_exclude_c0_s21}) == $unsigned({{28{1'b0}}, arch_r4268}));
assign direct_out_b10000117_c0_s27_use_e0_exclude_c0_s27 = ($unsigned({{26{1'b0}}, direct_out_b10000117_c0_s13_use_e0_exclude_c0_s13}) == $unsigned({{26{1'b0}}, arch_r4267}));
assign direct_out_b10000117_c0_s29_use_e0_exclude_c0_s29 = ($unsigned({{26{1'b0}}, direct_out_b10000117_c0_s16_use_e0_exclude_c0_s16}) == $unsigned({{26{1'b0}}, arch_r4266}));
assign direct_out_b10000117_c0_s31_use_e0_exclude_c0_s31 = ($unsigned({{20{1'b0}}, direct_out_b10000117_c0_s18_use_e0_exclude_c0_s18}) == $unsigned({{20{1'b0}}, arch_r4265}));
assign direct_out_b10000117_c0_s33_use_e0_exclude_c0_s33 = (direct_out_b10000117_c0_s32_use_e0_exclude_c0_s32 & arch_r4474);
assign direct_out_b10000117_c0_s34_use_e0_exclude_c0_s34 = ($unsigned({{22{1'b0}}, arch_r4262}) < $unsigned({{22{1'b0}}, direct_out_b10000117_c0_s14_use_e0_exclude_c0_s14}));
wire direct_out_b10000117_c1_s0_use_e1_exclude_c1_s0 = ($unsigned(lreg_b10000117_c0_s19_19) < $unsigned(arch_r4475));
assign direct_out_b10000117_c1_s1_use_e1_exclude_c1_s1 = (lreg_b10000117_c0_s36_36 | direct_out_b10000117_c1_s0_use_e1_exclude_c1_s0);
assign blk10000118_c0_branch_use_e0 = (!arch_r4477);
assign direct_out_b10000119_c0_s0_use_e0_exclude_c0_s0 = ({{22{1'b0}}, arch_r4262} - arch_r4300);
assign direct_out_b10000120_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{31{1'b0}}, arch_r4476}) != $unsigned(32'd1));
assign blk10000121_c0_branch_use_e0 = (!arch_r4303);
assign direct_out_b10000122_c0_s0_use_e0_exclude_c0_s0 = (arch_r4306 >> 10);
assign direct_out_b10000122_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000122_c0_s2_use_e0_exclude_c0_s2 ? {{1{1'b0}}, arch_r4473} : direct_out_b10000122_c0_s1_use_e0_exclude_c0_s1);
assign direct_out_b10000122_c0_s6_use_e0_exclude_c0_s6 = (arch_r4304 >> 28);
wire [7:0] direct_out_b10000122_c0_s9_use_e0_exclude_c0_s9 = arch_r4305[7:0];
assign direct_out_b10000122_c0_s10_use_e0_exclude_c0_s10 = (arch_r4304 >> 8);
assign direct_out_b10000122_c0_s12_use_e0_exclude_c0_s12 = (arch_r4304 >> 18);
assign direct_out_b10000122_c0_s14_use_e0_exclude_c0_s14 = arch_r4306[9:0];
assign direct_out_b10000122_c0_s15_use_e0_exclude_c0_s15 = (arch_r4304 >> 12);
assign direct_out_b10000122_c0_s17_use_e0_exclude_c0_s17 = (arch_r4305 >> 8);
assign direct_out_b10000122_c0_s20_use_e0_exclude_c0_s20 = (arch_r4304 >> 24);
assign direct_out_b10000122_c0_s22_use_e0_exclude_c0_s22 = ($unsigned({{24{1'b0}}, direct_out_b10000122_c0_s9_use_e0_exclude_c0_s9}) == $unsigned({{24{1'b0}}, arch_r4269}));
assign direct_out_b10000122_c0_s23_use_e0_exclude_c0_s23 = ($unsigned({{28{1'b0}}, direct_out_b10000122_c0_s11_use_e0_exclude_c0_s11}) == $unsigned({{24{1'b0}}, arch_r4270}));
assign direct_out_b10000122_c0_s25_use_e0_exclude_c0_s25 = ($unsigned({{28{1'b0}}, direct_out_b10000122_c0_s21_use_e0_exclude_c0_s21}) == $unsigned({{28{1'b0}}, arch_r4268}));
assign direct_out_b10000122_c0_s27_use_e0_exclude_c0_s27 = ($unsigned({{26{1'b0}}, direct_out_b10000122_c0_s13_use_e0_exclude_c0_s13}) == $unsigned({{26{1'b0}}, arch_r4267}));
assign direct_out_b10000122_c0_s29_use_e0_exclude_c0_s29 = ($unsigned({{26{1'b0}}, direct_out_b10000122_c0_s16_use_e0_exclude_c0_s16}) == $unsigned({{26{1'b0}}, arch_r4266}));
assign direct_out_b10000122_c0_s31_use_e0_exclude_c0_s31 = ($unsigned({{20{1'b0}}, direct_out_b10000122_c0_s18_use_e0_exclude_c0_s18}) == $unsigned({{20{1'b0}}, arch_r4265}));
assign direct_out_b10000122_c0_s33_use_e0_exclude_c0_s33 = (direct_out_b10000122_c0_s32_use_e0_exclude_c0_s32 & arch_r4474);
assign direct_out_b10000122_c0_s34_use_e0_exclude_c0_s34 = ($unsigned({{22{1'b0}}, arch_r4262}) < $unsigned({{22{1'b0}}, direct_out_b10000122_c0_s14_use_e0_exclude_c0_s14}));
wire direct_out_b10000122_c1_s0_use_e1_exclude_c1_s0 = ($unsigned(lreg_b10000122_c0_s19_19) < $unsigned(arch_r4475));
assign direct_out_b10000122_c1_s1_use_e1_exclude_c1_s1 = (lreg_b10000122_c0_s36_36 | direct_out_b10000122_c1_s0_use_e1_exclude_c1_s0);
assign blk10000123_c0_branch_use_e0 = (!arch_r4485);
assign direct_out_b10000124_c0_s0_use_e0_exclude_c0_s0 = ({{22{1'b0}}, arch_r4262} - arch_r4306);
assign blk10000124_c0_branch_1t_use_e0 = arch_r4476;
assign blk10000124_c0_branch_1f_use_e0 = (!arch_r4476);
assign direct_out_b10000126_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4484};
wire [11:0] direct_out_b10000127_c0_s0_use_e0_exclude_c0_s0 = (arch_r4305 >> 20);
wire [11:0] direct_out_b10000127_c0_s1_use_e0_exclude_c0_s1 = (arch_r4481 | direct_out_b10000127_c0_s0_use_e0_exclude_c0_s0);
assign direct_out_b10000128_c0_s0_use_e0_exclude_c0_s0 = arch_r4307[14:0];
wire [11:0] direct_out_b10000128_c0_s2_use_e0_exclude_c0_s2 = (arch_r4305 >> 20);
assign direct_out_b10000128_c0_s3_use_e0_exclude_c0_s3 = (arch_r4304[30:0] & 31'd1073741824);
wire [31:0] direct_out_b10000128_c2_s0_use_e2_exclude_c2_s0 = ({{17{1'b0}}, fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0]} << 17);
wire [31:0] direct_out_b10000128_c2_s1_use_e2_exclude_c2_s1 = (direct_out_b10000128_c2_s0_use_e2_exclude_c2_s0 + arch_r4308);
assign blk10000129_c0_branch_use_e0 = (!arch_r4309);
assign direct_out_b10000130_c0_s0_use_e0_exclude_c0_s0 = (arch_r4312 >> 10);
assign direct_out_b10000130_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000130_c0_s2_use_e0_exclude_c0_s2 ? {{1{1'b0}}, arch_r4473} : direct_out_b10000130_c0_s1_use_e0_exclude_c0_s1);
assign direct_out_b10000130_c0_s6_use_e0_exclude_c0_s6 = (arch_r4310 >> 28);
wire [7:0] direct_out_b10000130_c0_s9_use_e0_exclude_c0_s9 = arch_r4311[7:0];
assign direct_out_b10000130_c0_s10_use_e0_exclude_c0_s10 = (arch_r4310 >> 8);
assign direct_out_b10000130_c0_s12_use_e0_exclude_c0_s12 = (arch_r4310 >> 18);
assign direct_out_b10000130_c0_s14_use_e0_exclude_c0_s14 = arch_r4312[9:0];
assign direct_out_b10000130_c0_s15_use_e0_exclude_c0_s15 = (arch_r4310 >> 12);
assign direct_out_b10000130_c0_s17_use_e0_exclude_c0_s17 = (arch_r4311 >> 8);
assign direct_out_b10000130_c0_s20_use_e0_exclude_c0_s20 = (arch_r4310 >> 24);
assign direct_out_b10000130_c0_s22_use_e0_exclude_c0_s22 = ($unsigned({{24{1'b0}}, direct_out_b10000130_c0_s9_use_e0_exclude_c0_s9}) == $unsigned({{24{1'b0}}, arch_r4269}));
assign direct_out_b10000130_c0_s23_use_e0_exclude_c0_s23 = ($unsigned({{28{1'b0}}, direct_out_b10000130_c0_s11_use_e0_exclude_c0_s11}) == $unsigned({{24{1'b0}}, arch_r4270}));
assign direct_out_b10000130_c0_s25_use_e0_exclude_c0_s25 = ($unsigned({{28{1'b0}}, direct_out_b10000130_c0_s21_use_e0_exclude_c0_s21}) == $unsigned({{28{1'b0}}, arch_r4268}));
assign direct_out_b10000130_c0_s27_use_e0_exclude_c0_s27 = ($unsigned({{26{1'b0}}, direct_out_b10000130_c0_s13_use_e0_exclude_c0_s13}) == $unsigned({{26{1'b0}}, arch_r4267}));
assign direct_out_b10000130_c0_s29_use_e0_exclude_c0_s29 = ($unsigned({{26{1'b0}}, direct_out_b10000130_c0_s16_use_e0_exclude_c0_s16}) == $unsigned({{26{1'b0}}, arch_r4266}));
assign direct_out_b10000130_c0_s31_use_e0_exclude_c0_s31 = ($unsigned({{20{1'b0}}, direct_out_b10000130_c0_s18_use_e0_exclude_c0_s18}) == $unsigned({{20{1'b0}}, arch_r4265}));
assign direct_out_b10000130_c0_s33_use_e0_exclude_c0_s33 = (direct_out_b10000130_c0_s32_use_e0_exclude_c0_s32 & arch_r4474);
assign direct_out_b10000130_c0_s34_use_e0_exclude_c0_s34 = ($unsigned({{22{1'b0}}, arch_r4262}) < $unsigned({{22{1'b0}}, direct_out_b10000130_c0_s14_use_e0_exclude_c0_s14}));
assign direct_out_b10000130_c0_s37_use_e0_exclude_c0_s37 = ({{22{1'b0}}, arch_r4262} - arch_r4312);
assign direct_out_b10000130_c0_s39_use_e0_exclude_c0_s39 = (direct_out_b10000130_c0_s38_use_e0_exclude_c0_s38 | arch_r4476);
wire direct_out_b10000130_c1_s0_use_e1_exclude_c1_s0 = ($unsigned(lreg_b10000130_c0_s19_19) < $unsigned(arch_r4475));
wire direct_out_b10000130_c1_s1_use_e1_exclude_c1_s1 = (lreg_b10000130_c0_s36_36 | direct_out_b10000130_c1_s0_use_e1_exclude_c1_s0);
assign direct_out_b10000130_c1_s2_use_e1_exclude_c1_s2 = (direct_out_b10000130_c1_s1_use_e1_exclude_c1_s1 | lreg_b10000130_c0_s40_40);
assign direct_out_b10000131_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4499};
wire [11:0] direct_out_b10000132_c0_s0_use_e0_exclude_c0_s0 = (arch_r4311 >> 20);
wire [11:0] direct_out_b10000132_c0_s1_use_e0_exclude_c0_s1 = (arch_r4496 | direct_out_b10000132_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b10000132_c0_s2_use_e0_exclude_c0_s2 = arch_r4499[0];
assign direct_out_b10000133_c0_s0_use_e0_exclude_c0_s0 = arch_r4313[14:0];
wire [11:0] direct_out_b10000133_c0_s2_use_e0_exclude_c0_s2 = (arch_r4311 >> 20);
assign direct_out_b10000133_c0_s3_use_e0_exclude_c0_s3 = (arch_r4310 >> 30);
wire [31:0] direct_out_b10000133_c2_s0_use_e2_exclude_c2_s0 = ({{17{1'b0}}, fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0]} << 17);
wire [31:0] direct_out_b10000133_c2_s1_use_e2_exclude_c2_s1 = (direct_out_b10000133_c2_s0_use_e2_exclude_c2_s0 + arch_r4314);
assign direct_out_b10000134_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4499};
wire direct_out_b10000134_c0_s2_use_e0_exclude_c0_s2 = arch_r4499[0];
assign direct_out_b10000136_c0_s0_use_e0_exclude_c0_s0 = arch_r4301[14:0];
wire [11:0] direct_out_b10000136_c0_s6_use_e0_exclude_c0_s6 = (arch_r4299 >> 20);
assign direct_out_b10000136_c0_s7_use_e0_exclude_c0_s7 = (arch_r4298 >> 30);
wire [31:0] direct_out_b10000136_c2_s0_use_e2_exclude_c2_s0 = ({{17{1'b0}}, fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0]} << 17);
wire [31:0] direct_out_b10000136_c2_s1_use_e2_exclude_c2_s1 = (direct_out_b10000136_c2_s0_use_e2_exclude_c2_s0 + arch_r4302);
wire [31:0] direct_out_b10000137_c0_s0_use_e0_exclude_c0_s0 = (arch_r4292 + arch_r4285);
assign direct_out_b10000137_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b10000137_c0_s0_use_e0_exclude_c0_s0 - arch_r4519);
assign direct_out_b10000137_c0_s5_use_e0_exclude_c0_s5 = {{23{1'b0}}, arch_r4261};
wire [31:0] direct_out_b10000137_c0_s6_use_e0_exclude_c0_s6 = {{27{1'b0}}, arch_r4518};
wire [31:0] direct_out_b10000137_c0_s7_use_e0_exclude_c0_s7 = {{24{1'b0}}, arch_r4270};
wire [31:0] direct_out_b10000137_c0_s8_use_e0_exclude_c0_s8 = {{24{1'b0}}, arch_r4269};
wire [31:0] direct_out_b10000137_c0_s9_use_e0_exclude_c0_s9 = {{28{1'b0}}, arch_r4268};
wire [31:0] direct_out_b10000137_c0_s10_use_e0_exclude_c0_s10 = {{26{1'b0}}, arch_r4267};
wire [31:0] direct_out_b10000137_c0_s11_use_e0_exclude_c0_s11 = {{26{1'b0}}, arch_r4266};
wire [31:0] direct_out_b10000137_c0_s12_use_e0_exclude_c0_s12 = {{20{1'b0}}, arch_r4265};
assign blk10000137_c0_branch_use_e0 = arch_r4513;
assign blk10000138_c0_branch_use_e0 = (!arch_r4263);
wire direct_out_b10000139_c0_s0_use_e0_exclude_c0_s0 = (!arch_r4263);
assign blk10000139_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4515}) == $unsigned(32'd1));
assign blk10000139_c0_branch_1t_use_e0 = ($unsigned({{27{1'b0}}, arch_r4514}) == $unsigned(32'd9));
assign blk10000139_c0_branch_1f_use_e0 = ($unsigned({{27{1'b0}}, arch_r4514}) != $unsigned(32'd9));
assign blk10000139_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4515}) != $unsigned(32'd1));
assign blk10000139_c0_branch_2t_use_e0 = (!(|{{28{1'b0}}, arch_r4515}));
assign blk10000139_c0_branch_2f_use_e0 = (|{{28{1'b0}}, arch_r4515});
wire direct_out_b10000142_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r4514}) == $unsigned(32'd16));
assign direct_out_b10000142_c0_s1_use_e0_exclude_c0_s1 = (arch_r4522 & direct_out_b10000142_c0_s0_use_e0_exclude_c0_s0);
assign blk10000145_c0_branch_use_e0 = ($unsigned({{27{1'b0}}, arch_r4514}) == $unsigned(32'd14));
assign blk10000145_c0_branch_1t_use_e0 = arch_r4949;
assign blk10000145_c0_branch_1f_use_e0 = (!arch_r4949);
assign blk10000145_c0_branch_0f_use_e0 = ($unsigned({{27{1'b0}}, arch_r4514}) != $unsigned(32'd14));
assign direct_out_b10000150_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{31{1'b0}}, arch_r4522}) != $unsigned(32'd1));
assign direct_out_b10000153_c0_s0_use_e0_exclude_c0_s0 = ({{2{1'b0}}, arch_r4261} << 2);
assign direct_out_b10000153_c0_s1_use_e0_exclude_c0_s1 = ({{4{1'b0}}, arch_r4261} << 4);
assign direct_out_b10000153_c0_s3_use_e0_exclude_c0_s3 = ({{6{1'b0}}, arch_r4261} << 6);
assign direct_out_b10000153_c0_s4_use_e0_exclude_c0_s4 = ({{5{1'b0}}, arch_r4261} << 5);
assign direct_out_b10000153_c0_s5_use_e0_exclude_c0_s5 = ({{5{1'b0}}, arch_r4261} + direct_out_b10000153_c0_s2_use_e0_exclude_c0_s2);
assign direct_out_b10000153_c0_s9_use_e0_exclude_c0_s9 = ($unsigned({{26{1'b0}}, arch_r4523}) == $unsigned(32'd43));
assign direct_out_b10000153_c0_s11_use_e0_exclude_c0_s11 = ($unsigned({{26{1'b0}}, arch_r4523}) == $unsigned(32'd48));
assign blk10000153_c0_branch_use_e0 = (!($unsigned(arch_r4260) < $unsigned({{16{(($signed(direct_out_b10000153_c0_s12_use_e0_exclude_c0_s12) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b10000153_c0_s12_use_e0_exclude_c0_s12})));
assign direct_out_b10000156_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{27{1'b0}}, arch_r4514}) != $unsigned(32'd14));
assign direct_out_b10000156_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{27{1'b0}}, arch_r4514}) != $unsigned(32'd9));
assign direct_out_b10000156_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{27{1'b0}}, arch_r4514}) != $unsigned(32'd16));
assign direct_out_b10000156_c0_s4_use_e0_exclude_c0_s4 = (|{{28{1'b0}}, arch_r4515});
assign direct_out_b10000156_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{28{1'b0}}, arch_r4515}) == $unsigned(32'd1));
assign direct_out_b10000156_c0_s8_use_e0_exclude_c0_s8 = (!arch_r4522);
wire direct_out_b10000156_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b10000156_c0_s9_use_e0_exclude_c0_s9 | arch_r4520);
wire [1:0] direct_out_b10000156_c0_s12_use_e0_exclude_c0_s12 = ({{1{1'b0}}, arch_r4530} + {{1{1'b0}}, direct_out_b10000156_c0_s9_use_e0_exclude_c0_s9});
wire [31:0] direct_out_b10000157_c0_s0_use_e0_exclude_c0_s0 = {{24{1'b0}}, arch_r4270};
wire [31:0] direct_out_b10000157_c0_s1_use_e0_exclude_c0_s1 = {{24{1'b0}}, arch_r4269};
wire [31:0] direct_out_b10000157_c0_s2_use_e0_exclude_c0_s2 = {{28{1'b0}}, arch_r4268};
wire [31:0] direct_out_b10000157_c0_s3_use_e0_exclude_c0_s3 = {{26{1'b0}}, arch_r4267};
wire [31:0] direct_out_b10000157_c0_s4_use_e0_exclude_c0_s4 = {{26{1'b0}}, arch_r4266};
wire [31:0] direct_out_b10000157_c0_s5_use_e0_exclude_c0_s5 = {{20{1'b0}}, arch_r4265};
assign direct_out_b10000160_c0_s0_use_e0_exclude_c0_s0 = (arch_r4392 >> 16);
assign direct_out_b10000160_c0_s5_use_e0_exclude_c0_s5 = (arch_r4392 >> 12);
assign direct_out_b10000160_c0_s9_use_e0_exclude_c0_s9 = (arch_r4392 >> 6);
wire [5:0] direct_out_b10000160_c0_s15_use_e0_exclude_c0_s15 = arch_r4392[5:0];
assign direct_out_b10000160_c1_s0_use_e1_exclude_c1_s0 = ({{2{1'b0}}, lreg_b10000160_c0_s13_13} + arch_r4392);
wire [29:0] direct_out_b10000160_c1_s3_use_e1_exclude_c1_s3 = (bank_6_p1_rdata >> 2);
assign direct_out_b10000160_c1_s4_use_e1_exclude_c1_s4 = bank_6_p1_rdata[1:0];
assign direct_out_b10000160_c1_s6_use_e1_exclude_c1_s6 = ($unsigned({{2{1'b0}}, direct_out_b10000160_c1_s3_use_e1_exclude_c1_s3}) != $unsigned({{2{1'b0}}, arch_r4246}));
assign memory_piece_b161_s0_c0_r0_use_e0_exclude_c0_s1 = mem_ld_k2_p1_w256u;
assign memory_piece_b161_s0_c0_r0_use_e0_exclude_c0_s3 = mem_ld_k2_p1_w256u;
assign memory_piece_b161_s0_c0_r1_use_e0_exclude_c0_s5 = (mem_ld_k2_p1_w256u >> 32);
assign memory_piece_b161_s0_c0_r0_use_e0_exclude_c0_s6 = mem_ld_k2_p1_w256u;
assign direct_out_b10000161_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{28{1'b0}}, direct_out_b10000161_c0_s7_use_e0_exclude_c0_s7}) != $unsigned({{28{1'b0}}, arch_r4535}));
assign direct_out_b10000161_c0_s9_use_e0_exclude_c0_s9 = ($unsigned({{24{1'b0}}, direct_out_b10000161_c0_s5_use_e0_exclude_c0_s5}) != $unsigned({{24{1'b0}}, arch_r4534}));
assign direct_out_b10000161_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{26{1'b0}}, direct_out_b10000161_c0_s2_use_e0_exclude_c0_s2}) != $unsigned({{26{1'b0}}, arch_r4536}));
assign direct_out_b10000161_c0_s11_use_e0_exclude_c0_s11 = ($unsigned({{26{1'b0}}, direct_out_b10000161_c0_s4_use_e0_exclude_c0_s4}) != $unsigned({{26{1'b0}}, arch_r4537}));
assign direct_out_b10000162_c0_s0_use_e0_exclude_c0_s0 = (!(|{{30{1'b0}}, arch_r4540}));
assign direct_out_b10000162_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{2{1'b0}}, arch_r4539}) != $unsigned({{2{1'b0}}, arch_r4246}));
assign direct_out_b10000162_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000162_c0_s2_use_e0_exclude_c0_s2 | arch_r4542);
wire [31:0] memory_piece_b163_s0_c0_r0_use_e0 = mem_ld_k2_p1_w256u;
wire [31:0] memory_piece_b163_s0_c0_r1_use_e0 = (mem_ld_k2_p1_w256u >> 32);
wire [31:0] memory_piece_b163_s0_c0_r2_use_e0 = (mem_ld_k2_p1_w256u >> 64);
wire [31:0] memory_piece_b163_s0_c0_r3_use_e0 = (mem_ld_k2_p1_w256u >> 96);
wire [31:0] memory_piece_b163_s0_c0_r4_use_e0 = (mem_ld_k2_p1_w256u >> 128);
assign direct_out_b10000164_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{2{1'b0}}, arch_r4539}) == $unsigned({{2{1'b0}}, arch_r4246}));
assign direct_out_b10000164_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{30{1'b0}}, arch_r4540}) < $unsigned(32'd2));
assign direct_out_b10000164_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b10000164_c0_s3_use_e0_exclude_c0_s3 | arch_r4542);
wire [5:0] direct_out_b10000165_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, arch_r4538} | 6'd32);
wire [31:0] memory_piece_b165_s2_c0_r0_use_e0 = mem_ld_k2_p1_w256u;
wire [31:0] memory_piece_b165_s2_c0_r1_use_e0 = (mem_ld_k2_p1_w256u >> 32);
wire [31:0] memory_piece_b165_s2_c0_r2_use_e0 = (mem_ld_k2_p1_w256u >> 64);
wire [31:0] memory_piece_b165_s2_c0_r3_use_e0 = (mem_ld_k2_p1_w256u >> 96);
wire [31:0] memory_piece_b165_s2_c0_r4_use_e0 = (mem_ld_k2_p1_w256u >> 128);
assign direct_out_b10000166_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{30{1'b0}}, arch_r4540}) != $unsigned(32'd3));
assign direct_out_b10000166_c0_s1_use_e0_exclude_c0_s1 = ({{31{1'b0}}, arch_r4544} ^ 32'd1);
assign direct_out_b10000166_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000166_c0_s2_use_e0_exclude_c0_s2 | arch_r4542);
wire [6:0] direct_out_b10000167_c0_s1_use_e0_exclude_c0_s1 = ({{2{1'b0}}, arch_r4538} | 7'd64);
wire [31:0] memory_piece_b167_s2_c0_r0_use_e0 = mem_ld_k2_p1_w256u;
wire [31:0] memory_piece_b167_s2_c0_r1_use_e0 = (mem_ld_k2_p1_w256u >> 32);
wire [31:0] memory_piece_b167_s2_c0_r2_use_e0 = (mem_ld_k2_p1_w256u >> 64);
wire [31:0] memory_piece_b167_s2_c0_r3_use_e0 = (mem_ld_k2_p1_w256u >> 96);
wire [31:0] memory_piece_b167_s2_c0_r4_use_e0 = (mem_ld_k2_p1_w256u >> 128);
assign direct_out_b10000168_c0_s2_use_e0_exclude_c0_s2 = (arch_r4391 >> 16);
assign direct_out_b10000168_c0_s3_use_e0_exclude_c0_s3 = (arch_r4394 >> 16);
wire [7:0] direct_out_b10000168_c0_s6_use_e0_exclude_c0_s6 = (arch_r4392 >> 24);
assign direct_out_b10000168_c0_s7_use_e0_exclude_c0_s7 = arch_r4394[15:0];
assign direct_out_b10000169_c0_s0_use_e0_exclude_c0_s0 = (arch_r4391 >> 8);
assign direct_out_b10000169_c0_s2_use_e0_exclude_c0_s2 = (arch_r4243 + 8'd1);
assign direct_out_b10000169_c0_s5_use_e0_exclude_c0_s5 = (arch_r4242 & direct_out_b10000169_c0_s4_use_e0_exclude_c0_s4);
wire [2:0] direct_out_b10000169_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b10000169_c0_s5_use_e0_exclude_c0_s5 ? 3'd7 : arch_r4247);
wire direct_out_b10000170_c1_s0_use_e1_exclude_c1_s0 = (!($unsigned(lreg_b10000170_c0_s14_14) < $unsigned({{27{1'b0}}, lreg_b10000170_c0_s13_13})));
wire direct_out_b10000170_c1_s1_use_e1_exclude_c1_s1 = (lreg_b10000170_c0_s16_16 & direct_out_b10000170_c1_s0_use_e1_exclude_c1_s0);
wire blk10000170_decision_last = (blk10000170_r0_c1_selected & (!direct_out_b10000170_c1_s1_use_e1_exclude_c1_s1));
assign blk10000170_decision_last_active = (blk10000170_r0_c1_active & (!direct_out_b10000170_c1_s1_use_e1_exclude_c1_s1));
assign blk10000170_r0_candidate = ((blk10000170_r0_live & blk10000170_r0_pending_q) & (!blk10000170_phase_q));
assign blk10000170_r0_admit = ((((blk10000170_r0_live & blk10000170_r0_pending_q) & (!blk10000170_phase_q)) & stream_pin_endpoint2_available) & stream_capture_b170_c0_p0_ready_r0);
wire [1:0] blk10000170_valid_next_use_e0 = ((!blk10000170_phase_q) ? (((blk10000170_valid_q & (2'd3 ^ {{1{1'b0}}, blk10000170_r0_c2_selected})) << 1) | {{1{1'b0}}, blk10000170_r0_admit}) : (blk10000170_valid_q & (2'd3 ^ {{1{1'b0}}, blk10000170_r0_c2_selected})));
wire blk10000170_phase_next_use_e0 = ((((blk10000170_r0_c2_selected & blk10000170_token_last_token_s0_value) | (!blk10000170_r0_live)) & (!(|blk10000170_valid_next_use_e0))) ? 1'd0 : (($unsigned(blk10000170_phase_q) == $unsigned(1'd1)) ? 1'd0 : (blk10000170_phase_q + 1'd1)));
assign blk10000170_r0_candidate_next = ((blk10000170_r0_live_next & (blk10000170_r0_reset ? 1'd1 : ((blk10000170_r0_pending_q & (!blk10000170_r0_admit)) | (blk10000170_r0_c1_selected & direct_out_b10000170_c1_s1_use_e1_exclude_c1_s1)))) & (!blk10000170_phase_next_use_e0));
assign pipeline_b170_v4588_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4107 : pipeline_b170_v4588_g0_q);
wire direct_out_b10000170_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b10000170_c0_s2_use_e0_exclude_c0_s2 & arch_r5670);
assign direct_out_b10000170_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b10000170_c0_s3_use_e0_exclude_c0_s3 ? arch_r5673 : 6'd48);
assign pipeline_b170_v4587_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4106 : pipeline_b170_v4587_g0_q);
assign pipeline_b170_v4593_g0_read_e0_w8s = (blk10000170_admission_first ? arch_r4113 : pipeline_b170_v4593_g0_q);
assign pipeline_b170_v4592_g0_read_e0_w8s = (blk10000170_admission_first ? arch_r4112 : pipeline_b170_v4592_g0_q);
assign pipeline_b170_v4594_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4114 : pipeline_b170_v4594_g0_q);
assign pipeline_b170_v4602_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4122 : pipeline_b170_v4602_g0_q);
assign pipeline_b170_v4595_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4115 : pipeline_b170_v4595_g0_q);
assign pipeline_b170_v4603_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4123 : pipeline_b170_v4603_g0_q);
assign pipeline_b170_v4596_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4116 : pipeline_b170_v4596_g0_q);
assign pipeline_b170_v4604_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4124 : pipeline_b170_v4604_g0_q);
assign pipeline_b170_v4597_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4117 : pipeline_b170_v4597_g0_q);
assign pipeline_b170_v4605_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4125 : pipeline_b170_v4605_g0_q);
assign pipeline_b170_v4589_g0_read_e0_w4u = (blk10000170_admission_first ? arch_r4108 : pipeline_b170_v4589_g0_q);
wire [31:0] pipeline_b170_v4613_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4135 : pipeline_b170_v4613_g0_q);
assign direct_out_b10000170_c0_s102_use_e0_exclude_c0_s102 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? blk10000170_write_1_0_5455_data : pipeline_b170_v4613_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4614_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4136 : pipeline_b170_v4614_g0_q);
assign direct_out_b10000170_c0_s104_use_e0_exclude_c0_s104 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? blk10000170_write_1_0_5456_data : pipeline_b170_v4614_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4608_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4130 : pipeline_b170_v4608_g0_q);
assign direct_out_b10000170_c0_s106_use_e0_exclude_c0_s106 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? blk10000170_write_1_0_5459_data : pipeline_b170_v4608_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4612_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4134 : pipeline_b170_v4612_g0_q);
assign direct_out_b10000170_c0_s107_use_e0_exclude_c0_s107 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? blk10000170_write_1_0_5454_data : pipeline_b170_v4612_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4606_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4128 : pipeline_b170_v4606_g0_q);
assign direct_out_b10000170_c0_s110_use_e0_exclude_c0_s110 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? blk10000170_write_1_0_5457_data : pipeline_b170_v4606_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4607_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4129 : pipeline_b170_v4607_g0_q);
assign direct_out_b10000170_c0_s112_use_e0_exclude_c0_s112 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? blk10000170_write_1_0_5458_data : pipeline_b170_v4607_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4610_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4132 : pipeline_b170_v4610_g0_q);
assign direct_out_b10000170_c0_s113_use_e0_exclude_c0_s113 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? blk10000170_write_1_0_5461_data : pipeline_b170_v4610_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4609_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4131 : pipeline_b170_v4609_g0_q);
assign direct_out_b10000170_c0_s116_use_e0_exclude_c0_s116 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? blk10000170_write_1_0_5460_data : pipeline_b170_v4609_g0_read_e0_w32s);
wire [31:0] pipeline_b170_v4611_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4133 : pipeline_b170_v4611_g0_q);
assign direct_out_b10000170_c0_s118_use_e0_exclude_c0_s118 = (direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9 ? blk10000170_write_1_0_5467_data : pipeline_b170_v4611_g0_read_e0_w32s);
assign pipeline_b170_v4600_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4120 : pipeline_b170_v4600_g0_q);
assign pipeline_b170_v4599_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4119 : pipeline_b170_v4599_g0_q);
assign pipeline_b170_v4601_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4121 : pipeline_b170_v4601_g0_q);
assign pipeline_b170_v4598_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4118 : pipeline_b170_v4598_g0_q);
assign pipeline_b170_v4590_g0_read_e0_w32s = (blk10000170_admission_first ? arch_r4109 : pipeline_b170_v4590_g0_q);
wire blk10000029_r0_take_1 = ((blk10000029_r0_live & blk10000029_c0_branch_0f_use_e0) & endpoint1_valid);
wire blk10000108_r0_take_0 = ((blk10000108_r0_live & blk10000108_c0_branch_use_e0) & arch_r4464);
assign stream_capture_b170_c0_p0_ready_r0 = ((!direct_out_b10000170_c0_s9_use_e0_exclude_c0_s9) | input_home_p0_present);
wire [1:0] input_home_p0_next = ((input_home_p0_count - {{1{1'b0}}, input_home_p0_pop}) + {{1{1'b0}}, endpoint0_handshake});
wire [1:0] input_home_p1_next = ((input_home_p1_count - {{1{1'b0}}, blk10000040_r0_c0_commit}) + {{1{1'b0}}, endpoint1_handshake});
assign stream_payload_b58_c3_p2_r0_f0 = arch_r4255;
assign stream_payload_b58_c3_p2_r0_f1 = lreg_b10000058_c0_s15_15;
assign stream_payload_b58_c3_p2_r0_f2 = lreg_b10000058_c0_s2_2;
wire [31:0] stream_payload_b58_c3_p2_r0_f15 = arch_r4252;
wire [31:0] stream_payload_b58_c3_p2_r0_f25 = arch_r4254;
assign stream_payload_b58_c3_p2_r0_f26 = arch_r4285;
assign stream_payload_b114_c3_p2_r0_f0 = lreg_b10000114_c0_s2_2;
assign stream_payload_b114_c3_p2_r0_f1 = lreg_b10000114_c0_s16_16;
assign stream_payload_b114_c3_p2_r0_f2 = lreg_b10000114_c0_s3_3;
wire [31:0] stream_payload_b114_c3_p2_r0_f15 = arch_r4252;
wire [31:0] stream_payload_b114_c3_p2_r0_f25 = arch_r4254;
assign stream_payload_b114_c3_p2_r0_f26 = arch_r4285;
assign stream_payload_b137_c0_p2_r0_f26 = arch_r4285;
assign stream_payload_b157_c0_p2_r0_f26 = arch_r4285;
assign stream_enqueue_p2_field3 = (((blk10000058_r0_c3_commit ? lreg_shared_w32_4_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_4_val : 32'd0)) | (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s228_use_e0_exclude_c0_s228 : 32'd0));
assign stream_enqueue_p2_field4 = (((blk10000058_r0_c3_commit ? lreg_shared_w32_0_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_0_val : 32'd0)) | (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s101_use_e0_exclude_c0_s101 : 32'd0));
assign stream_enqueue_p2_field12 = ((blk10000058_r0_c3_commit ? lreg_shared_w32_11_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_11_val : 32'd0));
assign stream_enqueue_p2_field13 = ((blk10000058_r0_c3_commit ? lreg_shared_w32_12_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_12_val : 32'd0));
assign stream_enqueue_p2_field14 = (((blk10000058_r0_c3_commit ? lreg_shared_w32_2_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_2_val : 32'd0)) | (blk10000137_r0_c0_commit ? direct_out_b10000137_c0_s6_use_e0_exclude_c0_s6 : 32'd0));
assign stream_enqueue_p2_field15 = (((blk10000058_r0_c3_commit ? stream_payload_b58_c3_p2_r0_f15 : 32'd0) | (blk10000114_r0_c3_commit ? stream_payload_b114_c3_p2_r0_f15 : 32'd0)) | (blk10000137_r0_c0_commit ? arch_r4517 : 32'd0));
assign stream_enqueue_p2_field16 = ((blk10000058_r0_c3_commit ? lreg_shared_w32_3_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_3_val : 32'd0));
assign stream_enqueue_p2_field17 = ((blk10000058_r0_c3_commit ? lreg_shared_w32_1_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_1_val : 32'd0));
assign stream_enqueue_p2_field19 = (((blk10000058_r0_c3_commit ? lreg_shared_w32_10_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_10_val : 32'd0)) | ((blk10000137_r0_c0_commit ? direct_out_b10000137_c0_s7_use_e0_exclude_c0_s7 : 32'd0) | (blk10000157_r0_c0_commit ? direct_out_b10000157_c0_s0_use_e0_exclude_c0_s0 : 32'd0)));
assign stream_enqueue_p2_field20 = (((blk10000058_r0_c3_commit ? lreg_shared_w32_9_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_9_val : 32'd0)) | ((blk10000137_r0_c0_commit ? direct_out_b10000137_c0_s8_use_e0_exclude_c0_s8 : 32'd0) | (blk10000157_r0_c0_commit ? direct_out_b10000157_c0_s1_use_e0_exclude_c0_s1 : 32'd0)));
assign stream_enqueue_p2_field21 = (((blk10000058_r0_c3_commit ? lreg_shared_w32_8_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_8_val : 32'd0)) | ((blk10000137_r0_c0_commit ? direct_out_b10000137_c0_s9_use_e0_exclude_c0_s9 : 32'd0) | (blk10000157_r0_c0_commit ? direct_out_b10000157_c0_s2_use_e0_exclude_c0_s2 : 32'd0)));
assign stream_enqueue_p2_field22 = (((blk10000058_r0_c3_commit ? lreg_shared_w32_7_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_7_val : 32'd0)) | ((blk10000137_r0_c0_commit ? direct_out_b10000137_c0_s10_use_e0_exclude_c0_s10 : 32'd0) | (blk10000157_r0_c0_commit ? direct_out_b10000157_c0_s3_use_e0_exclude_c0_s3 : 32'd0)));
assign stream_enqueue_p2_field23 = (((blk10000058_r0_c3_commit ? lreg_shared_w32_6_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_6_val : 32'd0)) | ((blk10000137_r0_c0_commit ? direct_out_b10000137_c0_s11_use_e0_exclude_c0_s11 : 32'd0) | (blk10000157_r0_c0_commit ? direct_out_b10000157_c0_s4_use_e0_exclude_c0_s4 : 32'd0)));
assign stream_enqueue_p2_field24 = (((blk10000058_r0_c3_commit ? lreg_shared_w32_5_val : 32'd0) | (blk10000114_r0_c3_commit ? lreg_shared_w32_5_val : 32'd0)) | ((blk10000137_r0_c0_commit ? direct_out_b10000137_c0_s12_use_e0_exclude_c0_s12 : 32'd0) | (blk10000157_r0_c0_commit ? direct_out_b10000157_c0_s5_use_e0_exclude_c0_s5 : 32'd0)));
assign stream_enqueue_p2_field25 = (((blk10000058_r0_c3_commit ? stream_payload_b58_c3_p2_r0_f25 : 32'd0) | (blk10000114_r0_c3_commit ? stream_payload_b114_c3_p2_r0_f25 : 32'd0)) | (blk10000137_r0_c0_commit ? arch_r4519 : 32'd0));
assign blk10000027_write_3_0_4224_data = arch_r4615;
assign blk10000027_write_3_0_4225_data = arch_r4616;
assign blk10000027_write_3_0_4226_data = arch_r4617;
assign blk10000027_write_3_0_4227_data = arch_r4618;
assign blk10000027_write_3_0_4228_data = arch_r4619;
assign blk10000027_write_3_0_4229_data = arch_r4620;
assign blk10000027_write_3_0_4230_data = arch_r4621;
assign blk10000027_write_3_0_4231_data = arch_r4622;
assign blk10000027_write_3_0_4232_data = arch_r4623;
assign blk10000041_write_3_1_4354_data = arch_r4294;
assign blk10000041_write_3_1_4355_data = arch_r4293;
assign fu_c0_int_mul__w14__u5__s10__VDSP1_0_p0_arm0 = arch_r4253;
assign fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p1_arm0 = {((({{3{1'b0}}, arch_r4453} >> 32'd1) & 1'b1) != 1'b0), ((({{3{1'b0}}, arch_r4453} >> 32'd0) & 1'b1) != 1'b0)};
always @(posedge clk) begin
    if (!rst_n) scope_reset_n_q <= 1'd0;
    else scope_reset_n_q <= rst_n;
    if (!scope_reset_n_q) bank2_reset_ready_q <= 1'd0;
    else bank2_reset_ready_q <= (bank2_reset_ready_q | ($unsigned(bank2_reset_cycle_q) == $unsigned(7'd95)));
    if (!scope_reset_n_q) bank2_reset_cycle_q <= 7'd0;
    else bank2_reset_cycle_q <= (bank2_reset_ready_q ? bank2_reset_cycle_q : (bank2_reset_cycle_q + 7'd1));
    if (!scope_reset_n_q) bank6_reset_ready_q <= 1'd0;
    else bank6_reset_ready_q <= (bank6_reset_ready_q | ($unsigned(bank6_reset_cycle_q) == $unsigned(6'd31)));
    if (!scope_reset_n_q) bank6_reset_cycle_q <= 6'd0;
    else bank6_reset_cycle_q <= (bank6_reset_ready_q ? bank6_reset_cycle_q : (bank6_reset_cycle_q + 6'd1));
    if (!scope_reset_n_q) bank11_reset_ready_q <= 1'd0;
    else bank11_reset_ready_q <= (bank11_reset_ready_q | ($unsigned(bank11_reset_cycle_q) == $unsigned(6'd31)));
    if (!scope_reset_n_q) bank11_reset_cycle_q <= 6'd0;
    else bank11_reset_cycle_q <= (bank11_reset_ready_q ? bank11_reset_cycle_q : (bank11_reset_cycle_q + 6'd1));
    if (!scope_reset_n_q) blk10000170_admission_first_q <= 1'd1;
    else blk10000170_admission_first_q <= (blk10000170_decision_last | (blk10000170_r0_admit ? 1'd0 : blk10000170_admission_first_q));
    if (!scope_reset_n_q) blk10000170_token_first_s0 <= 1'd0;
    else blk10000170_token_first_s0 <= ((!blk10000170_phase_q) ? blk10000170_admission_first : blk10000170_token_first_s0);
    if (!scope_reset_n_q) blk10000170_token_first_s1 <= 1'd0;
    else blk10000170_token_first_s1 <= ((!blk10000170_phase_q) ? blk10000170_token_first_s0 : blk10000170_token_first_s1);
    if (!scope_reset_n_q) blk10000170_token_last_token_s0 <= 1'd0;
    else blk10000170_token_last_token_s0 <= (blk10000170_decision_last | ((!blk10000170_phase_q) ? 1'd0 : blk10000170_token_last_token_s0));
    if (!scope_reset_n_q) blk10000170_token_last_token_s1 <= 1'd0;
    else blk10000170_token_last_token_s1 <= ((!blk10000170_phase_q) ? blk10000170_token_last_token_s0_value : blk10000170_token_last_token_s1);
    if (!scope_reset_n_q) blk10000170_r0_pending_q <= 1'd1;
    else blk10000170_r0_pending_q <= (blk10000170_r0_reset ? 1'd1 : ((blk10000170_r0_pending_q & (!blk10000170_r0_admit)) | (blk10000170_r0_c1_selected & direct_out_b10000170_c1_s1_use_e1_exclude_c1_s1)));
    if (!scope_reset_n_q) blk10000002_r0_token_q <= 1'd0;
    else blk10000002_r0_token_q <= (blk10000058_r0_c3_commit | (blk10000002_r0_token_q & (!(blk10000002_r0_take_0 | blk10000002_r0_take_1))));
    if (!scope_reset_n_q) blk10000004_r0_token_q <= 1'd0;
    else blk10000004_r0_token_q <= (blk10000052_r0_c0_commit | (blk10000004_r0_token_q & (!(blk10000004_r0_take_0 | blk10000004_r0_take_1))));
    if (!scope_reset_n_q) blk10000008_r0_token_q <= 1'd0;
    else blk10000008_r0_token_q <= (blk10000084_r0_take_1 | (blk10000008_r0_token_q & (!(blk10000008_r0_take_0 | blk10000008_r0_take_1))));
    if (!scope_reset_n_q) blk10000011_r0_token_q <= 1'd0;
    else blk10000011_r0_token_q <= (blk10000114_r0_c3_commit | (blk10000011_r0_token_q & (!(blk10000011_r0_take_0 | blk10000011_r0_take_1))));
    if (!scope_reset_n_q) blk10000015_r0_token_q <= 1'd0;
    else blk10000015_r0_token_q <= (blk10000156_r0_live | (blk10000015_r0_token_q & (!(blk10000015_r0_take_0 | blk10000015_r0_take_1))));
    if (!scope_reset_n_q) blk10000022_r0_token_q <= 1'd0;
    else blk10000022_r0_token_q <= (blk10000045_r0_take_0 | (blk10000022_r0_token_q & (!(blk10000022_r0_take_0 | blk10000022_r0_take_1))));
    if (!scope_reset_n_q) blk10000023_r0_token_q <= 1'd0;
    else blk10000023_r0_token_q <= (blk10000043_r0_live | (blk10000023_r0_token_q & (!(blk10000023_r0_take_0 | blk10000023_r0_take_1))));
    if (!scope_reset_n_q) blk10000024_r0_token_q <= 1'd0;
    else blk10000024_r0_token_q <= (blk10000039_r0_take_1 | (blk10000024_r0_token_q & (!(blk10000024_r0_take_0 | blk10000024_r0_take_1))));
    if (!scope_reset_n_q) blk10000025_r0_token_q <= 1'd0;
    else blk10000025_r0_token_q <= ((((((((blk10000002_r0_take_0 | blk10000004_r0_take_0) | blk10000008_r0_take_0) | blk10000011_r0_take_0) | blk10000015_r0_take_0) | blk10000022_r0_take_0) | blk10000023_r0_take_0) | blk10000024_r0_take_1) | (blk10000025_r0_token_q & (!blk10000025_r0_live)));
    if (!scope_reset_n_q) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!scope_reset_n_q) blk10000026_r0_token_q <= 1'd0;
    else blk10000026_r0_token_q <= ((blk10000026_r0_token_q & (!blk10000026_r0_live)) | (control_pin_launch_level & (!launch_seen_q)));
    if (!scope_reset_n_q) blk10000027_r0_token_q <= 1'd0;
    else blk10000027_r0_token_q <= (blk10000170_r0_take_0 | (blk10000027_r0_token_q & (!blk10000027_r0_live)));
    if (!scope_reset_n_q) blk10000028_r0_token_q <= 1'd0;
    else blk10000028_r0_token_q <= ((((((((((((((((((((((blk10000002_r0_take_1 | blk10000004_r0_take_1) | blk10000008_r0_take_1) | blk10000011_r0_take_1) | blk10000015_r0_take_1) | blk10000022_r0_take_1) | blk10000023_r0_take_1) | blk10000024_r0_take_0) | blk10000027_r0_live) | blk10000047_r0_c0_commit) | blk10000063_r0_take_1) | blk10000064_r0_c0_commit) | blk10000066_r0_c0_commit) | blk10000086_r0_live) | blk10000108_r0_take_0) | blk10000109_r0_live) | blk10000137_r0_take_1) | blk10000157_r0_c0_commit) | blk10000158_r0_c0_commit) | blk10000159_r0_c0_commit) | blk10000168_r0_take_0) | blk10000169_r0_live) | (blk10000028_r0_token_q & (!blk10000028_r0_live)));
    if (!scope_reset_n_q) blk10000029_r0_first_q <= 1'd1;
    else blk10000029_r0_first_q <= ((blk10000029_r0_first_q | blk10000026_r0_live) & (!blk10000028_r0_live));
    if (!scope_reset_n_q) blk10000029_r0_token_q <= 1'd0;
    else blk10000029_r0_token_q <= ((blk10000026_r0_live | blk10000028_r0_live) | (blk10000029_r0_token_q & (!((blk10000029_r0_take_0 | blk10000029_r0_take_1) | blk10000029_r0_take_2))));
    if (!scope_reset_n_q) blk10000031_r0_token_q <= 1'd0;
    else blk10000031_r0_token_q <= ((blk10000029_r0_take_0 | blk10000039_r0_take_0) | (blk10000031_r0_token_q & (!(blk10000031_r0_take_0 | blk10000031_r0_take_1))));
    if (!scope_reset_n_q) blk10000032_r0_token_q <= 1'd0;
    else blk10000032_r0_token_q <= (blk10000031_r0_take_1 | (blk10000032_r0_token_q & (!(blk10000032_r0_take_0 | blk10000032_r0_take_1))));
    if (!scope_reset_n_q) blk10000033_r0_token_q <= 1'd0;
    else blk10000033_r0_token_q <= (blk10000032_r0_take_1 | (blk10000033_r0_token_q & (!(blk10000033_r0_take_0 | blk10000033_r0_take_1))));
    if (!scope_reset_n_q) blk10000034_r0_token_q <= 1'd0;
    else blk10000034_r0_token_q <= (blk10000033_r0_take_1 | (blk10000034_r0_token_q & (!(blk10000034_r0_take_0 | blk10000034_r0_take_1))));
    if (!scope_reset_n_q) blk10000035_r0_token_q <= 1'd0;
    else blk10000035_r0_token_q <= (blk10000032_r0_take_0 | (blk10000035_r0_token_q & (!(blk10000035_r0_take_0 | blk10000035_r0_take_1))));
    if (!scope_reset_n_q) blk10000036_r0_token_q <= 1'd0;
    else blk10000036_r0_token_q <= (blk10000035_r0_take_1 | (blk10000036_r0_token_q & (!((blk10000036_r0_take_0 | blk10000036_r0_take_1) | blk10000036_r0_take_2))));
    if (!scope_reset_n_q) blk10000037_r0_token_q <= 1'd0;
    else blk10000037_r0_token_q <= ((blk10000034_r0_take_1 | blk10000036_r0_take_2) | (blk10000037_r0_token_q & (!(blk10000037_r0_take_0 | blk10000037_r0_take_1))));
    if (!scope_reset_n_q) blk10000039_r0_token_q <= 1'd0;
    else blk10000039_r0_token_q <= (blk10000029_r0_take_2 | (blk10000039_r0_token_q & (!(blk10000039_r0_take_0 | blk10000039_r0_take_1))));
    if (!scope_reset_n_q) blk10000040_r0_token_q <= 1'd0;
    else blk10000040_r0_token_q <= (blk10000029_r0_take_1 | (blk10000040_r0_token_q & (!(blk10000040_r0_take_0 | blk10000040_r0_take_1))));
    if (!scope_reset_n_q) blk10000041_r0_token_q <= 1'd0;
    else blk10000041_r0_token_q <= (blk10000040_r0_take_1 | (blk10000041_r0_token_q & (!((blk10000041_r0_take_0 | blk10000041_r0_take_1) | blk10000041_r0_take_2))));
    if (!scope_reset_n_q) blk10000043_r0_token_q <= 1'd0;
    else blk10000043_r0_token_q <= (blk10000040_r0_take_0 | (blk10000043_r0_token_q & (!blk10000043_r0_live)));
    if (!scope_reset_n_q) blk10000045_r0_token_q <= 1'd0;
    else blk10000045_r0_token_q <= (blk10000041_r0_take_2 | (blk10000045_r0_token_q & (!(blk10000045_r0_take_0 | blk10000045_r0_take_1))));
    if (!scope_reset_n_q) blk10000046_r0_token_q <= 1'd0;
    else blk10000046_r0_token_q <= ((blk10000041_r0_take_0 | blk10000041_r0_take_1) | (blk10000046_r0_token_q & (!blk10000046_r0_live)));
    if (!scope_reset_n_q) blk10000047_r0_token_q <= 1'd0;
    else blk10000047_r0_token_q <= ((blk10000045_r0_take_1 | blk10000046_r0_live) | (blk10000047_r0_token_q & (!blk10000047_r0_c0_commit)));
    if (!scope_reset_n_q) blk10000048_r0_token_q <= 1'd0;
    else blk10000048_r0_token_q <= (((blk10000033_r0_take_0 | blk10000036_r0_take_1) | blk10000037_r0_take_0) | (blk10000048_r0_token_q & (!blk10000048_r0_c1_active)));
    if (!scope_reset_n_q) blk10000049_r0_token_q <= 1'd0;
    else blk10000049_r0_token_q <= (((((blk10000034_r0_take_0 | blk10000035_r0_take_0) | blk10000036_r0_take_0) | blk10000037_r0_take_1) | blk10000048_r0_c1_active) | (blk10000049_r0_token_q & (!blk10000049_r0_live)));
    if (!scope_reset_n_q) blk10000050_r0_token_q <= 1'd0;
    else blk10000050_r0_token_q <= (blk10000031_r0_take_0 | (blk10000050_r0_token_q & (!((blk10000050_r0_take_0 | blk10000050_r0_take_1) | blk10000050_r0_take_2))));
    if (!scope_reset_n_q) blk10000052_r0_token_q <= 1'd0;
    else blk10000052_r0_token_q <= (blk10000050_r0_take_0 | (blk10000052_r0_token_q & (!blk10000052_r0_c0_commit)));
    if (!scope_reset_n_q) blk10000053_r0_token_q <= 1'd0;
    else blk10000053_r0_token_q <= ((blk10000049_r0_live | blk10000050_r0_take_2) | (blk10000053_r0_token_q & (!(blk10000053_r0_take_0 | blk10000053_r0_take_1))));
    if (!scope_reset_n_q) blk10000054_r0_token_q <= 1'd0;
    else blk10000054_r0_token_q <= (blk10000053_r0_take_1 | (blk10000054_r0_token_q & (!(blk10000054_r0_take_0 | blk10000054_r0_take_1))));
    if (!scope_reset_n_q) blk10000055_r0_token_q <= 1'd0;
    else blk10000055_r0_token_q <= (blk10000050_r0_take_1 | (blk10000055_r0_token_q & (!(blk10000055_r0_take_0 | blk10000055_r0_take_1))));
    if (!scope_reset_n_q) blk10000056_r0_token_q <= 1'd0;
    else blk10000056_r0_token_q <= (blk10000055_r0_take_1 | (blk10000056_r0_token_q & (!blk10000056_r0_live)));
    if (!scope_reset_n_q) blk10000058_r0_token_q <= 1'd0;
    else blk10000058_r0_token_q <= ((blk10000055_r0_take_0 | blk10000056_r0_live) | (blk10000058_r0_token_q & (!blk10000058_r0_c3_commit)));
    if (!scope_reset_n_q) blk10000059_r0_token_q <= 1'd0;
    else blk10000059_r0_token_q <= (blk10000054_r0_take_1 | (blk10000059_r0_token_q & (!(blk10000059_r0_take_0 | blk10000059_r0_take_1))));
    if (!scope_reset_n_q) blk10000060_r0_token_q <= 1'd0;
    else blk10000060_r0_token_q <= (blk10000059_r0_take_1 | (blk10000060_r0_token_q & (!(blk10000060_r0_take_0 | blk10000060_r0_take_1))));
    if (!scope_reset_n_q) blk10000061_r0_token_q <= 1'd0;
    else blk10000061_r0_token_q <= (blk10000060_r0_take_1 | (blk10000061_r0_token_q & (!blk10000061_r0_live)));
    if (!scope_reset_n_q) blk10000062_r0_token_q <= 1'd0;
    else blk10000062_r0_token_q <= (((blk10000059_r0_take_0 | blk10000060_r0_take_0) | blk10000061_r0_live) | (blk10000062_r0_token_q & (!(blk10000062_r0_take_0 | blk10000062_r0_take_1))));
    if (!scope_reset_n_q) blk10000063_r0_token_q <= 1'd0;
    else blk10000063_r0_token_q <= (blk10000062_r0_take_1 | (blk10000063_r0_token_q & (!((blk10000063_r0_take_0 | blk10000063_r0_take_1) | blk10000063_r0_take_2))));
    if (!scope_reset_n_q) blk10000064_r0_token_q <= 1'd0;
    else blk10000064_r0_token_q <= (blk10000062_r0_take_0 | (blk10000064_r0_token_q & (!blk10000064_r0_c0_commit)));
    if (!scope_reset_n_q) blk10000066_r0_token_q <= 1'd0;
    else blk10000066_r0_token_q <= (blk10000063_r0_take_0 | (blk10000066_r0_token_q & (!blk10000066_r0_c0_commit)));
    if (!scope_reset_n_q) blk10000067_r0_token_q <= 1'd0;
    else blk10000067_r0_token_q <= (blk10000063_r0_take_2 | (blk10000067_r0_token_q & (!(blk10000067_r0_take_0 | blk10000067_r0_take_1))));
    if (!scope_reset_n_q) blk10000068_r0_token_q <= 1'd0;
    else blk10000068_r0_token_q <= (blk10000067_r0_take_1 | (blk10000068_r0_token_q & (!(blk10000068_r0_take_0 | blk10000068_r0_take_1))));
    if (!scope_reset_n_q) blk10000069_r0_token_q <= 1'd0;
    else blk10000069_r0_token_q <= (blk10000068_r0_take_1 | (blk10000069_r0_token_q & (!(blk10000069_r0_take_0 | blk10000069_r0_take_1))));
    if (!scope_reset_n_q) blk10000070_r0_token_q <= 1'd0;
    else blk10000070_r0_token_q <= (blk10000069_r0_take_1 | (blk10000070_r0_token_q & (!(blk10000070_r0_take_0 | blk10000070_r0_take_1))));
    if (!scope_reset_n_q) blk10000071_r0_token_q <= 1'd0;
    else blk10000071_r0_token_q <= (blk10000067_r0_take_0 | (blk10000071_r0_token_q & (!(blk10000071_r0_take_0 | blk10000071_r0_take_1))));
    if (!scope_reset_n_q) blk10000072_r0_token_q <= 1'd0;
    else blk10000072_r0_token_q <= (blk10000071_r0_take_1 | (blk10000072_r0_token_q & (!(blk10000072_r0_take_0 | blk10000072_r0_take_1))));
    if (!scope_reset_n_q) blk10000073_r0_token_q <= 1'd0;
    else blk10000073_r0_token_q <= (blk10000072_r0_take_1 | (blk10000073_r0_token_q & (!(blk10000073_r0_take_0 | blk10000073_r0_take_1))));
    if (!scope_reset_n_q) blk10000075_r0_token_q <= 1'd0;
    else blk10000075_r0_token_q <= (blk10000081_r0_take_0 | (blk10000075_r0_token_q & (!blk10000075_r0_live)));
    if (!scope_reset_n_q) blk10000077_r0_token_q <= 1'd0;
    else blk10000077_r0_token_q <= (blk10000070_r0_take_0 | (blk10000077_r0_token_q & (!blk10000077_r0_live)));
    if (!scope_reset_n_q) blk10000080_r0_token_q <= 1'd0;
    else blk10000080_r0_token_q <= (blk10000073_r0_take_0 | (blk10000080_r0_token_q & (!blk10000080_r0_live)));
    if (!scope_reset_n_q) blk10000081_r0_token_q <= 1'd0;
    else blk10000081_r0_token_q <= ((((((((blk10000068_r0_take_0 | blk10000069_r0_take_0) | blk10000070_r0_take_1) | blk10000071_r0_take_0) | blk10000072_r0_take_0) | blk10000073_r0_take_1) | blk10000077_r0_live) | blk10000080_r0_live) | (blk10000081_r0_token_q & (!(blk10000081_r0_take_0 | blk10000081_r0_take_1))));
    if (!scope_reset_n_q) blk10000083_r0_token_q <= 1'd0;
    else blk10000083_r0_token_q <= ((blk10000075_r0_live | blk10000081_r0_take_1) | (blk10000083_r0_token_q & (!(blk10000083_r0_take_0 | blk10000083_r0_take_1))));
    if (!scope_reset_n_q) blk10000084_r0_token_q <= 1'd0;
    else blk10000084_r0_token_q <= (blk10000083_r0_take_1 | (blk10000084_r0_token_q & (!(blk10000084_r0_take_0 | blk10000084_r0_take_1))));
    if (!scope_reset_n_q) blk10000086_r0_token_q <= 1'd0;
    else blk10000086_r0_token_q <= (blk10000083_r0_take_0 | (blk10000086_r0_token_q & (!blk10000086_r0_live)));
    if (!scope_reset_n_q) blk10000087_r0_token_q <= 1'd0;
    else blk10000087_r0_token_q <= (blk10000084_r0_take_0 | (blk10000087_r0_token_q & (!(blk10000087_r0_take_0 | blk10000087_r0_take_1))));
    if (!scope_reset_n_q) blk10000088_r0_token_q <= 1'd0;
    else blk10000088_r0_token_q <= (blk10000087_r0_take_1 | (blk10000088_r0_token_q & (!blk10000088_r0_live)));
    if (!scope_reset_n_q) blk10000089_r0_token_q <= 1'd0;
    else blk10000089_r0_token_q <= ((blk10000087_r0_take_0 | blk10000088_r0_live) | (blk10000089_r0_token_q & (!(blk10000089_r0_take_0 | blk10000089_r0_take_1))));
    if (!scope_reset_n_q) blk10000090_r0_token_q <= 1'd0;
    else blk10000090_r0_token_q <= (blk10000089_r0_take_1 | (blk10000090_r0_token_q & (!((blk10000090_r0_take_0 | blk10000090_r0_take_1) | blk10000090_r0_take_2))));
    if (!scope_reset_n_q) blk10000092_r0_token_q <= 1'd0;
    else blk10000092_r0_token_q <= (blk10000090_r0_take_2 | (blk10000092_r0_token_q & (!blk10000092_r0_live)));
    if (!scope_reset_n_q) blk10000093_r0_token_q <= 1'd0;
    else blk10000093_r0_token_q <= (blk10000090_r0_take_0 | (blk10000093_r0_token_q & (!((blk10000093_r0_take_0 | blk10000093_r0_take_1) | blk10000093_r0_take_2))));
    if (!scope_reset_n_q) blk10000098_r0_token_q <= 1'd0;
    else blk10000098_r0_token_q <= (((blk10000092_r0_live | blk10000093_r0_take_0) | blk10000093_r0_take_2) | (blk10000098_r0_token_q & (!blk10000098_r0_live)));
    if (!scope_reset_n_q) blk10000099_r0_token_q <= 1'd0;
    else blk10000099_r0_token_q <= (((blk10000089_r0_take_0 | blk10000090_r0_take_1) | blk10000098_r0_live) | (blk10000099_r0_token_q & (!((blk10000099_r0_take_0 | blk10000099_r0_take_1) | blk10000099_r0_take_2))));
    if (!scope_reset_n_q) blk10000101_r0_token_q <= 1'd0;
    else blk10000101_r0_token_q <= (blk10000099_r0_take_2 | (blk10000101_r0_token_q & (!(blk10000101_r0_take_0 | blk10000101_r0_take_1))));
    if (!scope_reset_n_q) blk10000102_r0_token_q <= 1'd0;
    else blk10000102_r0_token_q <= ((blk10000093_r0_take_1 | blk10000099_r0_take_0) | (blk10000102_r0_token_q & (!((blk10000102_r0_take_0 | blk10000102_r0_take_1) | blk10000102_r0_take_2))));
    if (!scope_reset_n_q) blk10000104_r0_token_q <= 1'd0;
    else blk10000104_r0_token_q <= (blk10000102_r0_take_2 | (blk10000104_r0_token_q & (!(blk10000104_r0_take_0 | blk10000104_r0_take_1))));
    if (!scope_reset_n_q) blk10000106_r0_token_q <= 1'd0;
    else blk10000106_r0_token_q <= (blk10000102_r0_take_0 | (blk10000106_r0_token_q & (!(blk10000106_r0_take_0 | blk10000106_r0_take_1))));
    if (!scope_reset_n_q) blk10000108_r0_token_q <= 1'd0;
    else blk10000108_r0_token_q <= (((blk10000101_r0_take_0 | blk10000104_r0_take_1) | blk10000106_r0_take_1) | (blk10000108_r0_token_q & (!((blk10000108_r0_take_0 | blk10000108_r0_take_1) | blk10000108_r0_take_2))));
    if (!scope_reset_n_q) blk10000109_r0_token_q <= 1'd0;
    else blk10000109_r0_token_q <= ((((((blk10000099_r0_take_1 | blk10000101_r0_take_1) | blk10000102_r0_take_1) | blk10000104_r0_take_0) | blk10000106_r0_take_0) | blk10000108_r0_take_2) | (blk10000109_r0_token_q & (!blk10000109_r0_live)));
    if (!scope_reset_n_q) blk10000111_r0_token_q <= 1'd0;
    else blk10000111_r0_token_q <= (blk10000108_r0_take_1 | (blk10000111_r0_token_q & (!(blk10000111_r0_take_0 | blk10000111_r0_take_1))));
    if (!scope_reset_n_q) blk10000112_r0_token_q <= 1'd0;
    else blk10000112_r0_token_q <= (blk10000111_r0_take_1 | (blk10000112_r0_token_q & (!blk10000112_r0_live)));
    if (!scope_reset_n_q) blk10000114_r0_token_q <= 1'd0;
    else blk10000114_r0_token_q <= ((blk10000111_r0_take_0 | blk10000112_r0_live) | (blk10000114_r0_token_q & (!blk10000114_r0_c3_commit)));
    if (!scope_reset_n_q) blk10000115_r0_token_q <= 1'd0;
    else blk10000115_r0_token_q <= (blk10000053_r0_take_0 | (blk10000115_r0_token_q & (!(blk10000115_r0_take_0 | blk10000115_r0_take_1))));
    if (!scope_reset_n_q) blk10000116_r0_token_q <= 1'd0;
    else blk10000116_r0_token_q <= (blk10000054_r0_take_0 | (blk10000116_r0_token_q & (!(blk10000116_r0_take_0 | blk10000116_r0_take_1))));
    if (!scope_reset_n_q) blk10000117_r0_token_q <= 1'd0;
    else blk10000117_r0_token_q <= (blk10000116_r0_take_1 | (blk10000117_r0_token_q & (!(blk10000117_r0_take_0 | blk10000117_r0_take_1))));
    if (!scope_reset_n_q) blk10000118_r0_token_q <= 1'd0;
    else blk10000118_r0_token_q <= (blk10000117_r0_take_1 | (blk10000118_r0_token_q & (!(blk10000118_r0_take_0 | blk10000118_r0_take_1))));
    if (!scope_reset_n_q) blk10000119_r0_token_q <= 1'd0;
    else blk10000119_r0_token_q <= (blk10000118_r0_take_1 | (blk10000119_r0_token_q & (!(blk10000119_r0_take_0 | blk10000119_r0_take_1))));
    if (!scope_reset_n_q) blk10000120_r0_token_q <= 1'd0;
    else blk10000120_r0_token_q <= (blk10000119_r0_take_1 | (blk10000120_r0_token_q & (!(blk10000120_r0_take_0 | blk10000120_r0_take_1))));
    if (!scope_reset_n_q) blk10000121_r0_token_q <= 1'd0;
    else blk10000121_r0_token_q <= (((((blk10000116_r0_take_0 | blk10000117_r0_take_0) | blk10000119_r0_take_0) | blk10000120_r0_take_1) | blk10000136_r0_c2_active) | (blk10000121_r0_token_q & (!(blk10000121_r0_take_0 | blk10000121_r0_take_1))));
    if (!scope_reset_n_q) blk10000122_r0_token_q <= 1'd0;
    else blk10000122_r0_token_q <= (blk10000121_r0_take_1 | (blk10000122_r0_token_q & (!(blk10000122_r0_take_0 | blk10000122_r0_take_1))));
    if (!scope_reset_n_q) blk10000123_r0_token_q <= 1'd0;
    else blk10000123_r0_token_q <= (blk10000122_r0_take_1 | (blk10000123_r0_token_q & (!(blk10000123_r0_take_0 | blk10000123_r0_take_1))));
    if (!scope_reset_n_q) blk10000124_r0_token_q <= 1'd0;
    else blk10000124_r0_token_q <= (blk10000123_r0_take_1 | (blk10000124_r0_token_q & (!((blk10000124_r0_take_0 | blk10000124_r0_take_1) | blk10000124_r0_take_2))));
    if (!scope_reset_n_q) blk10000126_r0_token_q <= 1'd0;
    else blk10000126_r0_token_q <= ((blk10000123_r0_take_0 | blk10000124_r0_take_2) | (blk10000126_r0_token_q & (!(blk10000126_r0_take_0 | blk10000126_r0_take_1))));
    if (!scope_reset_n_q) blk10000127_r0_token_q <= 1'd0;
    else blk10000127_r0_token_q <= (blk10000126_r0_take_1 | (blk10000127_r0_token_q & (!blk10000127_r0_live)));
    if (!scope_reset_n_q) blk10000128_r0_token_q <= 1'd0;
    else blk10000128_r0_token_q <= (blk10000126_r0_take_0 | (blk10000128_r0_token_q & (!blk10000128_r0_c2_active)));
    if (!scope_reset_n_q) blk10000129_r0_token_q <= 1'd0;
    else blk10000129_r0_token_q <= ((((((blk10000121_r0_take_0 | blk10000122_r0_take_0) | blk10000124_r0_take_0) | blk10000124_r0_take_1) | blk10000127_r0_live) | blk10000128_r0_c2_active) | (blk10000129_r0_token_q & (!(blk10000129_r0_take_0 | blk10000129_r0_take_1))));
    if (!scope_reset_n_q) blk10000130_r0_token_q <= 1'd0;
    else blk10000130_r0_token_q <= (blk10000129_r0_take_1 | (blk10000130_r0_token_q & (!(blk10000130_r0_take_0 | blk10000130_r0_take_1))));
    if (!scope_reset_n_q) blk10000131_r0_token_q <= 1'd0;
    else blk10000131_r0_token_q <= (blk10000130_r0_take_1 | (blk10000131_r0_token_q & (!(blk10000131_r0_take_0 | blk10000131_r0_take_1))));
    if (!scope_reset_n_q) blk10000132_r0_token_q <= 1'd0;
    else blk10000132_r0_token_q <= (blk10000131_r0_take_1 | (blk10000132_r0_token_q & (!blk10000132_r0_live)));
    if (!scope_reset_n_q) blk10000133_r0_token_q <= 1'd0;
    else blk10000133_r0_token_q <= (blk10000131_r0_take_0 | (blk10000133_r0_token_q & (!blk10000133_r0_c2_active)));
    if (!scope_reset_n_q) blk10000134_r0_token_q <= 1'd0;
    else blk10000134_r0_token_q <= ((blk10000129_r0_take_0 | blk10000130_r0_take_0) | (blk10000134_r0_token_q & (!(blk10000134_r0_take_0 | blk10000134_r0_take_1))));
    if (!scope_reset_n_q) blk10000136_r0_token_q <= 1'd0;
    else blk10000136_r0_token_q <= ((blk10000118_r0_take_0 | blk10000120_r0_take_0) | (blk10000136_r0_token_q & (!blk10000136_r0_c2_active)));
    if (!scope_reset_n_q) blk10000137_r0_token_q <= 1'd0;
    else blk10000137_r0_token_q <= (((blk10000132_r0_live | blk10000133_r0_c2_active) | blk10000134_r0_take_1) | (blk10000137_r0_token_q & (!(blk10000137_r0_take_0 | blk10000137_r0_take_1))));
    if (!scope_reset_n_q) blk10000138_r0_token_q <= 1'd0;
    else blk10000138_r0_token_q <= (blk10000134_r0_take_0 | (blk10000138_r0_token_q & (!(blk10000138_r0_take_0 | blk10000138_r0_take_1))));
    if (!scope_reset_n_q) blk10000139_r0_token_q <= 1'd0;
    else blk10000139_r0_token_q <= (blk10000137_r0_take_0 | (blk10000139_r0_token_q & (!(((blk10000139_r0_take_0 | blk10000139_r0_take_1) | blk10000139_r0_take_2) | blk10000139_r0_take_3))));
    if (!scope_reset_n_q) blk10000142_r0_token_q <= 1'd0;
    else blk10000142_r0_token_q <= (blk10000139_r0_take_2 | (blk10000142_r0_token_q & (!(blk10000142_r0_take_0 | blk10000142_r0_take_1))));
    if (!scope_reset_n_q) blk10000145_r0_token_q <= 1'd0;
    else blk10000145_r0_token_q <= (blk10000139_r0_take_1 | (blk10000145_r0_token_q & (!((blk10000145_r0_take_0 | blk10000145_r0_take_1) | blk10000145_r0_take_2))));
    if (!scope_reset_n_q) blk10000150_r0_token_q <= 1'd0;
    else blk10000150_r0_token_q <= (blk10000139_r0_take_0 | (blk10000150_r0_token_q & (!(blk10000150_r0_take_0 | blk10000150_r0_take_1))));
    if (!scope_reset_n_q) blk10000153_r0_token_q <= 1'd0;
    else blk10000153_r0_token_q <= (((blk10000142_r0_take_0 | blk10000145_r0_take_0) | blk10000150_r0_take_0) | (blk10000153_r0_token_q & (!(blk10000153_r0_take_0 | blk10000153_r0_take_1))));
    if (!scope_reset_n_q) blk10000154_r0_token_q <= 1'd0;
    else blk10000154_r0_token_q <= (blk10000153_r0_take_1 | (blk10000154_r0_token_q & (!blk10000154_r0_live)));
    if (!scope_reset_n_q) blk10000156_r0_token_q <= 1'd0;
    else blk10000156_r0_token_q <= (((((((blk10000139_r0_take_3 | blk10000142_r0_take_1) | blk10000145_r0_take_1) | blk10000145_r0_take_2) | blk10000150_r0_take_1) | blk10000153_r0_take_0) | blk10000154_r0_live) | (blk10000156_r0_token_q & (!blk10000156_r0_live)));
    if (!scope_reset_n_q) blk10000157_r0_token_q <= 1'd0;
    else blk10000157_r0_token_q <= (blk10000138_r0_take_0 | (blk10000157_r0_token_q & (!blk10000157_r0_c0_commit)));
    if (!scope_reset_n_q) blk10000158_r0_token_q <= 1'd0;
    else blk10000158_r0_token_q <= (blk10000138_r0_take_1 | (blk10000158_r0_token_q & (!blk10000158_r0_c0_commit)));
    if (!scope_reset_n_q) blk10000159_r0_token_q <= 1'd0;
    else blk10000159_r0_token_q <= (blk10000115_r0_take_1 | (blk10000159_r0_token_q & (!blk10000159_r0_c0_commit)));
    if (!scope_reset_n_q) blk10000160_r0_token_q <= 1'd0;
    else blk10000160_r0_token_q <= (blk10000115_r0_take_0 | (blk10000160_r0_token_q & (!(blk10000160_r0_take_0 | blk10000160_r0_take_1))));
    if (!scope_reset_n_q) blk10000161_r0_token_q <= 1'd0;
    else blk10000161_r0_token_q <= (blk10000160_r0_take_1 | (blk10000161_r0_token_q & (!blk10000161_r0_live)));
    if (!scope_reset_n_q) blk10000162_r0_token_q <= 1'd0;
    else blk10000162_r0_token_q <= ((blk10000160_r0_take_0 | blk10000161_r0_live) | (blk10000162_r0_token_q & (!(blk10000162_r0_take_0 | blk10000162_r0_take_1))));
    if (!scope_reset_n_q) blk10000163_r0_token_q <= 1'd0;
    else blk10000163_r0_token_q <= (blk10000162_r0_take_1 | (blk10000163_r0_token_q & (!blk10000163_r0_live)));
    if (!scope_reset_n_q) blk10000164_r0_token_q <= 1'd0;
    else blk10000164_r0_token_q <= ((blk10000162_r0_take_0 | blk10000163_r0_live) | (blk10000164_r0_token_q & (!(blk10000164_r0_take_0 | blk10000164_r0_take_1))));
    if (!scope_reset_n_q) blk10000165_r0_token_q <= 1'd0;
    else blk10000165_r0_token_q <= (blk10000164_r0_take_1 | (blk10000165_r0_token_q & (!blk10000165_r0_live)));
    if (!scope_reset_n_q) blk10000166_r0_token_q <= 1'd0;
    else blk10000166_r0_token_q <= ((blk10000164_r0_take_0 | blk10000165_r0_live) | (blk10000166_r0_token_q & (!(blk10000166_r0_take_0 | blk10000166_r0_take_1))));
    if (!scope_reset_n_q) blk10000167_r0_token_q <= 1'd0;
    else blk10000167_r0_token_q <= (blk10000166_r0_take_1 | (blk10000167_r0_token_q & (!blk10000167_r0_live)));
    if (!scope_reset_n_q) blk10000168_r0_token_q <= 1'd0;
    else blk10000168_r0_token_q <= ((blk10000166_r0_take_0 | blk10000167_r0_live) | (blk10000168_r0_token_q & (!(blk10000168_r0_take_0 | blk10000168_r0_take_1))));
    if (!scope_reset_n_q) blk10000169_r0_token_q <= 1'd0;
    else blk10000169_r0_token_q <= (blk10000168_r0_take_1 | (blk10000169_r0_token_q & (!blk10000169_r0_live)));
    if (!scope_reset_n_q) blk10000170_r0_token_q <= 1'd0;
    else blk10000170_r0_token_q <= (blk10000025_r0_live | (blk10000170_r0_token_q & (!blk10000170_r0_take_0)));
    if (!scope_reset_n_q) blk10000170_valid_q <= 2'd0;
    else blk10000170_valid_q <= blk10000170_valid_next_use_e1;
    if (!scope_reset_n_q) blk10000170_phase_q <= 1'd0;
    else blk10000170_phase_q <= blk10000170_phase_next_use_e1;
    if (!scope_reset_n_q) input_home_p0_count <= 2'd0;
    else input_home_p0_count <= ((input_home_p0_count - {{1{1'b0}}, input_home_p0_pop}) + {{1{1'b0}}, endpoint0_handshake});
    input_home_p0_f0_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress0 : (input_home_p0_pop ? input_home_p0_f0_r1 : input_home_p0_f0_r0));
    input_home_p0_f0_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress0 : input_home_p0_f0_r1);
    input_home_p0_f1_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress1 : (input_home_p0_pop ? input_home_p0_f1_r1 : input_home_p0_f1_r0));
    input_home_p0_f1_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress1 : input_home_p0_f1_r1);
    input_home_p0_f2_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress2 : (input_home_p0_pop ? input_home_p0_f2_r1 : input_home_p0_f2_r0));
    input_home_p0_f2_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress2 : input_home_p0_f2_r1);
    input_home_p0_f3_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress3 : (input_home_p0_pop ? input_home_p0_f3_r1 : input_home_p0_f3_r0));
    input_home_p0_f3_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress3 : input_home_p0_f3_r1);
    input_home_p0_f4_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress4 : (input_home_p0_pop ? input_home_p0_f4_r1 : input_home_p0_f4_r0));
    input_home_p0_f4_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress4 : input_home_p0_f4_r1);
    input_home_p0_f5_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress5 : (input_home_p0_pop ? input_home_p0_f5_r1 : input_home_p0_f5_r0));
    input_home_p0_f5_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress5 : input_home_p0_f5_r1);
    input_home_p0_f6_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress6 : (input_home_p0_pop ? input_home_p0_f6_r1 : input_home_p0_f6_r0));
    input_home_p0_f6_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress6 : input_home_p0_f6_r1);
    input_home_p0_f7_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress7 : (input_home_p0_pop ? input_home_p0_f7_r1 : input_home_p0_f7_r0));
    input_home_p0_f7_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress7 : input_home_p0_f7_r1);
    input_home_p0_f8_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress8 : (input_home_p0_pop ? input_home_p0_f8_r1 : input_home_p0_f8_r0));
    input_home_p0_f8_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress8 : input_home_p0_f8_r1);
    if (!scope_reset_n_q) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ($unsigned(input_home_p0_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) input_home_p1_count <= 2'd0;
    else input_home_p1_count <= ((input_home_p1_count - {{1{1'b0}}, blk10000040_r0_c0_commit}) + {{1{1'b0}}, endpoint1_handshake});
    input_home_p1_f0_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress0 : (blk10000040_r0_c0_commit ? input_home_p1_f0_r1 : input_home_p1_f0_r0));
    input_home_p1_f0_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress0 : input_home_p1_f0_r1);
    input_home_p1_f1_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress1 : (blk10000040_r0_c0_commit ? input_home_p1_f1_r1 : input_home_p1_f1_r0));
    input_home_p1_f1_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress1 : input_home_p1_f1_r1);
    input_home_p1_f2_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress2 : (blk10000040_r0_c0_commit ? input_home_p1_f2_r1 : input_home_p1_f2_r0));
    input_home_p1_f2_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress2 : input_home_p1_f2_r1);
    input_home_p1_f3_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress3 : (blk10000040_r0_c0_commit ? input_home_p1_f3_r1 : input_home_p1_f3_r0));
    input_home_p1_f3_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress3 : input_home_p1_f3_r1);
    input_home_p1_f4_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress4 : (blk10000040_r0_c0_commit ? input_home_p1_f4_r1 : input_home_p1_f4_r0));
    input_home_p1_f4_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress4 : input_home_p1_f4_r1);
    input_home_p1_f5_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress5 : (blk10000040_r0_c0_commit ? input_home_p1_f5_r1 : input_home_p1_f5_r0));
    input_home_p1_f5_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress5 : input_home_p1_f5_r1);
    input_home_p1_f6_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress6 : (blk10000040_r0_c0_commit ? input_home_p1_f6_r1 : input_home_p1_f6_r0));
    input_home_p1_f6_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress6 : input_home_p1_f6_r1);
    input_home_p1_f7_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress7 : (blk10000040_r0_c0_commit ? input_home_p1_f7_r1 : input_home_p1_f7_r0));
    input_home_p1_f7_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress7 : input_home_p1_f7_r1);
    input_home_p1_f8_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress8 : (blk10000040_r0_c0_commit ? input_home_p1_f8_r1 : input_home_p1_f8_r0));
    input_home_p1_f8_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress8 : input_home_p1_f8_r1);
    input_home_p1_f9_r0 <= ((endpoint1_handshake & (!(|input_home_p1_remaining))) ? stream_pin_endpoint1_ingress9 : (blk10000040_r0_c0_commit ? input_home_p1_f9_r1 : input_home_p1_f9_r0));
    input_home_p1_f9_r1 <= ((endpoint1_handshake & ($unsigned(input_home_p1_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint1_ingress9 : input_home_p1_f9_r1);
    if (!scope_reset_n_q) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ($unsigned(input_home_p1_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) scalar_stage_r0 <= 2'd0;
    else scalar_stage_r0 <= ((((((((((blk10000048_r0_reset | blk10000058_r0_reset) | blk10000114_r0_reset) | blk10000117_r0_reset) | blk10000122_r0_reset) | blk10000128_r0_reset) | blk10000130_r0_reset) | blk10000133_r0_reset) | blk10000136_r0_reset) | blk10000160_r0_reset) ? 2'd0 : (((((((((((blk10000048_r0_live & (blk10000048_r0_step & (!blk10000048_r0_c1_active))) | (blk10000058_r0_live & (blk10000058_r0_step & (!blk10000058_r0_c3_active)))) | (blk10000114_r0_live & (blk10000114_r0_step & (!blk10000114_r0_c3_active)))) | (blk10000117_r0_live & (blk10000117_r0_live & (!blk10000117_r0_c1_active)))) | (blk10000122_r0_live & (blk10000122_r0_live & (!blk10000122_r0_c1_active)))) | (blk10000128_r0_live & (blk10000128_r0_live & (!blk10000128_r0_c2_active)))) | (blk10000130_r0_live & (blk10000130_r0_live & (!blk10000130_r0_c1_active)))) | (blk10000133_r0_live & (blk10000133_r0_live & (!blk10000133_r0_c2_active)))) | (blk10000136_r0_live & (blk10000136_r0_live & (!blk10000136_r0_c2_active)))) | (blk10000160_r0_live & (blk10000160_r0_step & (!blk10000160_r0_c1_active)))) ? (scalar_stage_r0 + 2'd1) : scalar_stage_r0));
    lreg_shared_w32_0_q <= ((capture_b58_c2_s0_enable_source_issue | capture_b114_c2_s0_enable_source_issue) ? lreg_shared_w32_0_mux_0_value : lreg_shared_w32_0_q);
    lreg_shared_w32_1_q <= ((capture_b58_c0_s8_enable_source_issue | capture_b114_c0_s9_enable_source_issue) ? lreg_shared_w32_1_mux_0_value : lreg_shared_w32_1_q);
    lreg_shared_w32_2_q <= ((capture_b58_c0_s6_enable_source_issue | capture_b114_c0_s7_enable_source_issue) ? lreg_shared_w32_2_mux_0_value : lreg_shared_w32_2_q);
    lreg_shared_w32_3_q <= ((capture_b58_c0_s7_enable_source_issue | capture_b114_c0_s8_enable_source_issue) ? lreg_shared_w32_3_mux_0_value : lreg_shared_w32_3_q);
    lreg_shared_w32_4_q <= ((capture_b58_c0_s3_enable_source_issue | capture_b114_c0_s4_enable_source_issue) ? lreg_shared_w32_4_mux_0_value : lreg_shared_w32_4_q);
    lreg_shared_w32_5_q <= ((capture_b58_c0_s14_enable_source_issue | capture_b114_c0_s15_enable_source_issue) ? lreg_shared_w32_5_mux_0_value : lreg_shared_w32_5_q);
    lreg_shared_w32_6_q <= ((capture_b58_c0_s13_enable_source_issue | capture_b114_c0_s14_enable_source_issue) ? lreg_shared_w32_6_mux_0_value : lreg_shared_w32_6_q);
    lreg_shared_w32_7_q <= ((capture_b58_c0_s12_enable_source_issue | capture_b114_c0_s13_enable_source_issue) ? lreg_shared_w32_7_mux_0_value : lreg_shared_w32_7_q);
    lreg_shared_w32_8_q <= ((capture_b58_c0_s11_enable_source_issue | capture_b114_c0_s12_enable_source_issue) ? lreg_shared_w32_8_mux_0_value : lreg_shared_w32_8_q);
    lreg_shared_w32_9_q <= ((capture_b58_c0_s10_enable_source_issue | capture_b114_c0_s11_enable_source_issue) ? lreg_shared_w32_9_mux_0_value : lreg_shared_w32_9_q);
    lreg_shared_w32_10_q <= ((capture_b58_c0_s9_enable_source_issue | capture_b114_c0_s10_enable_source_issue) ? lreg_shared_w32_10_mux_0_value : lreg_shared_w32_10_q);
    lreg_shared_w32_11_q <= ((capture_b58_c0_s4_enable_source_issue | capture_b114_c0_s5_enable_source_issue) ? lreg_shared_w32_11_mux_0_value : lreg_shared_w32_11_q);
    lreg_shared_w32_12_q <= ((capture_b58_c0_s5_enable_source_issue | capture_b114_c0_s6_enable_source_issue) ? lreg_shared_w32_12_mux_0_value : lreg_shared_w32_12_q);
    pipeline_b170_v4587_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s100_use_e0_exclude_c0_s100 : pipeline_b170_v4587_g0_q);
    pipeline_b170_v4588_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s6_use_e0_exclude_c0_s6 : pipeline_b170_v4588_g0_q);
    pipeline_b170_v4589_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s13_use_e0_exclude_c0_s13 : pipeline_b170_v4589_g0_q);
    pipeline_b170_v4590_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s226_use_e0_exclude_c0_s226 : pipeline_b170_v4590_g0_q);
    pipeline_b170_v4591_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s14_use_e0_exclude_c0_s14 : pipeline_b170_v4591_g0_q);
    pipeline_b170_v4592_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s97_use_e0_exclude_c0_s97 : pipeline_b170_v4592_g0_q);
    pipeline_b170_v4593_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s227_use_e0_exclude_c0_s227 : pipeline_b170_v4593_g0_q);
    pipeline_b170_v4594_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s128_use_e0_exclude_c0_s128 : pipeline_b170_v4594_g0_q);
    pipeline_b170_v4595_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s133_use_e0_exclude_c0_s133 : pipeline_b170_v4595_g0_q);
    pipeline_b170_v4596_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s123_use_e0_exclude_c0_s123 : pipeline_b170_v4596_g0_q);
    pipeline_b170_v4597_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s129_use_e0_exclude_c0_s129 : pipeline_b170_v4597_g0_q);
    pipeline_b170_v4598_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s126_use_e0_exclude_c0_s126 : pipeline_b170_v4598_g0_q);
    pipeline_b170_v4599_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s122_use_e0_exclude_c0_s122 : pipeline_b170_v4599_g0_q);
    pipeline_b170_v4600_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s121_use_e0_exclude_c0_s121 : pipeline_b170_v4600_g0_q);
    pipeline_b170_v4601_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s124_use_e0_exclude_c0_s124 : pipeline_b170_v4601_g0_q);
    pipeline_b170_v4602_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s26_use_e0_exclude_c0_s26 : pipeline_b170_v4602_g0_q);
    pipeline_b170_v4603_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s27_use_e0_exclude_c0_s27 : pipeline_b170_v4603_g0_q);
    pipeline_b170_v4604_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s33_use_e0_exclude_c0_s33 : pipeline_b170_v4604_g0_q);
    pipeline_b170_v4605_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s36_use_e0_exclude_c0_s36 : pipeline_b170_v4605_g0_q);
    pipeline_b170_v4606_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s110_use_e0_exclude_c0_s110 : pipeline_b170_v4606_g0_q);
    pipeline_b170_v4607_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s112_use_e0_exclude_c0_s112 : pipeline_b170_v4607_g0_q);
    pipeline_b170_v4608_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s106_use_e0_exclude_c0_s106 : pipeline_b170_v4608_g0_q);
    pipeline_b170_v4609_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s116_use_e0_exclude_c0_s116 : pipeline_b170_v4609_g0_q);
    pipeline_b170_v4610_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s113_use_e0_exclude_c0_s113 : pipeline_b170_v4610_g0_q);
    pipeline_b170_v4611_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s118_use_e0_exclude_c0_s118 : pipeline_b170_v4611_g0_q);
    pipeline_b170_v4612_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s107_use_e0_exclude_c0_s107 : pipeline_b170_v4612_g0_q);
    pipeline_b170_v4613_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s102_use_e0_exclude_c0_s102 : pipeline_b170_v4613_g0_q);
    pipeline_b170_v4614_g0_q <= (blk10000170_r0_c0_selected ? direct_out_b10000170_c0_s104_use_e0_exclude_c0_s104 : pipeline_b170_v4614_g0_q);
    pipeline_b170_v5454_g0_q <= (blk10000170_r0_c0_selected ? blk10000170_write_1_0_5454_data : pipeline_b170_v5454_g0_q);
    pipeline_b170_v5455_g0_q <= (blk10000170_r0_c0_selected ? blk10000170_write_1_0_5455_data : pipeline_b170_v5455_g0_q);
    pipeline_b170_v5456_g0_q <= (blk10000170_r0_c0_selected ? blk10000170_write_1_0_5456_data : pipeline_b170_v5456_g0_q);
    pipeline_b170_v5457_g0_q <= (blk10000170_r0_c0_selected ? blk10000170_write_1_0_5457_data : pipeline_b170_v5457_g0_q);
    pipeline_b170_v5458_g0_q <= (blk10000170_r0_c0_selected ? blk10000170_write_1_0_5458_data : pipeline_b170_v5458_g0_q);
    pipeline_b170_v5459_g0_q <= (blk10000170_r0_c0_selected ? blk10000170_write_1_0_5459_data : pipeline_b170_v5459_g0_q);
    pipeline_b170_v5460_g0_q <= (blk10000170_r0_c0_selected ? blk10000170_write_1_0_5460_data : pipeline_b170_v5460_g0_q);
    pipeline_b170_v5461_g0_q <= (blk10000170_r0_c0_selected ? blk10000170_write_1_0_5461_data : pipeline_b170_v5461_g0_q);
    pipeline_b170_v5467_g0_q <= (blk10000170_r0_c0_selected ? blk10000170_write_1_0_5467_data : pipeline_b170_v5467_g0_q);
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(4'd1) < $unsigned(((((((((((({{3{1'b0}}, blk10000047_r0_c0_commit} + {{3{1'b0}}, blk10000052_r0_c0_commit}) + {{3{1'b0}}, blk10000058_r0_c3_commit}) + {{3{1'b0}}, blk10000064_r0_c0_commit}) + {{3{1'b0}}, blk10000066_r0_c0_commit}) + {{3{1'b0}}, blk10000114_r0_c3_commit}) + {{3{1'b0}}, blk10000137_r0_c0_commit}) + {{3{1'b0}}, blk10000157_r0_c0_commit}) + {{3{1'b0}}, blk10000158_r0_c0_commit}) + {{3{1'b0}}, blk10000159_r0_c0_commit}) + {{3{1'b0}}, blk10000160_r0_c1_commit}) + {{3{1'b0}}, blk10000170_r0_c0_selected})))))) $fatal(1, "schedule assertion: stream_enqueue_p2_one_writer");
end
`endif
`endif
// Asynchronous local-memory load data

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk10000043_c0_s12_bank2_en = (blk10000043_r0_live && blk10000043_commit[0]);
wire [0:0] memory_commands_blk10000043_c0_s14_bank6_en = (blk10000043_r0_live && blk10000043_commit[0]);
wire [0:0] memory_commands_blk10000043_c0_s15_bank11_en = (blk10000043_r0_live && blk10000043_commit[0]);
wire [0:0] memory_commands_blk10000160_c1_s2_bank6_en = (blk10000160_r0_live && blk10000160_commit[1]);
wire [0:0] memory_commands_blk10000161_c0_s0_bank2_en = (blk10000161_r0_live && blk10000161_commit[0]);
wire [6:0] memory_commands_blk10000161_c0_s0_bank2_addr = (arch_r4538 & 7'h7f);
wire [0:0] memory_commands_blk10000162_c0_s4_bank11_en = (blk10000162_r0_live && blk10000162_commit[0]);
wire [0:0] memory_commands_blk10000163_c0_s0_bank2_en = (blk10000163_r0_live && blk10000163_commit[0]);
wire [6:0] memory_commands_blk10000163_c0_s0_bank2_addr = (arch_r4538 & 7'h7f);
wire [0:0] memory_commands_blk10000165_c0_s2_bank2_en = (blk10000165_r0_live && blk10000165_commit[0]);
wire [6:0] memory_commands_blk10000165_c0_s2_bank2_addr = (direct_out_b10000165_c0_s1_use_e0_exclude_c0_s1 & 7'h7f);
wire [0:0] memory_commands_blk10000167_c0_s2_bank2_en = (blk10000167_r0_live && blk10000167_commit[0]);
wire [255:0] memory_commands_bank2_reset_p0_wdata = 256'd0;
wire [0:0] memory_commands_blk10000043_c0_s12_bank2_program_write_mask = {(((store_b43_c0_s12_enable_use_e0 >> 32'd0) & 1'b1) != 1'b0)};
wire [6:0] memory_commands_bank2_p0_address_0_value = (blk10000043_r0_live ? direct_out_b10000043_c0_s11_use_e0_exclude_c0_s11 : bank2_reset_p0_addr);
wire [255:0] memory_commands_bank2_p0_data_0_value = (blk10000043_r0_live ? store_b43_c0_s12_payload_use_e0 : memory_commands_bank2_reset_p0_wdata);
wire [0:0] memory_commands_bank2_p0_en = (memory_commands_blk10000043_c0_s12_bank2_en | bank2_reset_p0_en);
wire [6:0] memory_commands_bank2_p1_address_0_value = (blk10000161_r0_live ? memory_commands_blk10000161_c0_s0_bank2_addr : memory_commands_blk10000163_c0_s0_bank2_addr);
wire [0:0] memory_commands_bank2_p1_address_0_valid = (blk10000161_r0_live | blk10000163_r0_live);
wire [6:0] memory_commands_bank2_p1_address_1_value = (blk10000165_r0_live ? memory_commands_blk10000165_c0_s2_bank2_addr : direct_out_b10000167_c0_s1_use_e0_exclude_c0_s1);
wire [6:0] memory_commands_bank2_p1_address_2_value = (memory_commands_bank2_p1_address_0_valid ? memory_commands_bank2_p1_address_0_value : memory_commands_bank2_p1_address_1_value);
wire [0:0] memory_commands_bank2_p1_en = (((memory_commands_blk10000161_c0_s0_bank2_en | memory_commands_blk10000163_c0_s0_bank2_en) | memory_commands_blk10000165_c0_s2_bank2_en) | memory_commands_blk10000167_c0_s2_bank2_en);
wire [255:0] memory_commands_bank2_p1_wdata = 256'd0;
wire [4:0] memory_commands_bank6_p0_address_0_value = (blk10000043_r0_live ? direct_out_b10000043_c0_s13_use_e0_exclude_c0_s13 : bank6_reset_p0_addr);
wire [31:0] memory_commands_bank6_p0_data_0_value = (blk10000043_r0_live ? direct_out_b10000043_c0_s10_use_e0_exclude_c0_s10 : 32'd0);
wire [0:0] memory_commands_bank6_p0_en = (memory_commands_blk10000043_c0_s14_bank6_en | bank6_reset_p0_en);
wire [4:0] memory_commands_bank11_p0_address_0_value = (blk10000043_r0_live ? direct_out_b10000043_c0_s13_use_e0_exclude_c0_s13 : bank11_reset_p0_addr);
wire [31:0] memory_commands_bank11_p0_data_0_value = (blk10000043_r0_live ? store_b43_c0_s15_payload_use_e0 : 32'd0);
wire [0:0] memory_commands_bank11_p0_en = (memory_commands_blk10000043_c0_s15_bank11_en | bank11_reset_p0_en);
assign bank_2_p0_en = memory_commands_bank2_p0_en;
assign bank_2_p0_addr = memory_commands_bank2_p0_address_0_value;
assign bank_2_p0_wdata = memory_commands_bank2_p0_data_0_value;
assign bank_2_p1_en = memory_commands_bank2_p1_en;
assign bank_2_p1_addr = memory_commands_bank2_p1_address_2_value;
wire signed [255:0] bank_2_p1_wdata = memory_commands_bank2_p1_wdata;
assign bank_6_p0_en = memory_commands_bank6_p0_en;
assign bank_6_p0_addr = memory_commands_bank6_p0_address_0_value;
assign bank_6_p0_wdata = memory_commands_bank6_p0_data_0_value;
assign bank_6_p1_en = memory_commands_blk10000160_c1_s2_bank6_en;
assign bank_11_p0_en = memory_commands_bank11_p0_en;
assign bank_11_p0_addr = memory_commands_bank11_p0_address_0_value;
assign bank_11_p0_wdata = memory_commands_bank11_p0_data_0_value;
assign bank_11_p1_en = memory_commands_blk10000162_c0_s4_bank11_en;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && (((bank2_reset_p0_en) && (((bank2_reset_p0_addr) !== bank_2_p0_addr) || ((1'b1) !== memory_commands_bank2_p0_en) || ((1'b1) && (((256'd0) !== bank_2_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk10000043_c0_s12_bank2_en) && (((direct_out_b10000043_c0_s11_use_e0_exclude_c0_s11) !== bank_2_p0_addr) || ((1'b1) !== memory_commands_bank2_p0_en) || ((1'b1) && (((store_b43_c0_s12_payload_use_e0) !== bank_2_p0_wdata) || ((memory_commands_blk10000043_c0_s12_bank2_program_write_mask) !== 1'd1)))))))
        $fatal(1, "local-memory bank 2 port 0 received conflicting scheduled commands");
    if (rst_n && ((((((blk10000161_r0_live) && (blk10000161_commit[0])) && ((((arch_r4538) & 7'h7f) !== bank_2_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((256'sd0) !== bank_2_p1_wdata))))) | (((blk10000163_r0_live) && (blk10000163_commit[0])) && ((((arch_r4538) & 7'h7f) !== bank_2_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((256'sd0) !== bank_2_p1_wdata))))))) | (((((blk10000165_r0_live) && (blk10000165_commit[0])) && ((((direct_out_b10000165_c0_s1_use_e0_exclude_c0_s1) & 7'h7f) !== bank_2_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((256'sd0) !== bank_2_p1_wdata))))) | (((blk10000167_r0_live) && (blk10000167_commit[0])) && ((((direct_out_b10000167_c0_s1_use_e0_exclude_c0_s1) & 7'h7f) !== bank_2_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((256'sd0) !== bank_2_p1_wdata)))))))))
        $fatal(1, "local-memory bank 2 port 1 received conflicting scheduled commands");
    if (rst_n && (((bank6_reset_p0_en) && (((bank6_reset_p0_addr) !== bank_6_p0_addr) || ((1'b1) !== memory_commands_bank6_p0_en) || ((1'b1) && (((32'd0) !== bank_6_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk10000043_c0_s14_bank6_en) && (((direct_out_b10000043_c0_s13_use_e0_exclude_c0_s13) !== bank_6_p0_addr) || ((1'b1) !== memory_commands_bank6_p0_en) || ((1'b1) && (((direct_out_b10000043_c0_s10_use_e0_exclude_c0_s10) !== bank_6_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 6 port 0 received conflicting scheduled commands");
    if (rst_n && (((bank11_reset_p0_en) && (((bank11_reset_p0_addr) !== bank_11_p0_addr) || ((1'b1) !== memory_commands_bank11_p0_en) || ((1'b1) && (((32'd0) !== bank_11_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk10000043_c0_s15_bank11_en) && (((direct_out_b10000043_c0_s13_use_e0_exclude_c0_s13) !== bank_11_p0_addr) || ((1'b1) !== memory_commands_bank11_p0_en) || ((1'b1) && (((store_b43_c0_s15_payload_use_e0) !== bank_11_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 11 port 0 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk10000029_commit[0])) begin
    if (siderix_stream_tokens == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tokens, $unsigned((|endpoint0_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tokens, $unsigned((|endpoint0_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk10000029_commit[0])) begin
    if (siderix_stream_publications == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_publications, $unsigned((|endpoint1_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_publications, $unsigned((|endpoint1_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk10000170_commit[0])) begin
    if (siderix_stream_publications == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_publications, $unsigned((|endpoint1_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_publications, $unsigned((|endpoint1_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk10000170_commit[0])) begin
    if (siderix_stream_tokens == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tokens, $unsigned((|endpoint0_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tokens, $unsigned((|endpoint0_valid)), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4108_c0_we = ((((((((blk10000002_r0_live && blk10000002_r0_take_0) || (blk10000004_r0_live && blk10000004_r0_take_0)) || (blk10000008_r0_live && blk10000008_r0_take_0)) || (blk10000022_r0_live && blk10000022_r0_take_0)) || (blk10000023_r0_live && blk10000023_r0_take_0)) || (blk10000024_r0_live && blk10000024_r0_take_1)) || (blk10000011_r0_live && blk10000011_r0_take_0)) || (blk10000015_r0_live && blk10000015_r0_take_0));
reg [4:0] arch_wd_r4108_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000002_r0_live && (blk10000002_r0_take_0)) || (blk10000004_r0_live && (blk10000004_r0_take_0)) || (blk10000008_r0_live && (blk10000008_r0_take_0)) || (blk10000022_r0_live && (blk10000022_r0_take_0)) || (blk10000023_r0_live && (blk10000023_r0_take_0)) || (blk10000024_r0_live && (blk10000024_r0_take_1))): arch_wd_r4108_c0 = (arch_r4258);
        ((blk10000011_r0_live && (blk10000011_r0_take_0))): arch_wd_r4108_c0 = (5'd16);
        ((blk10000015_r0_live && (blk10000015_r0_take_0))): arch_wd_r4108_c0 = (arch_r4531);
        default: arch_wd_r4108_c0 = 'bx;
    endcase
end
wire arch_r4239_c0_we = (((((((((((((((((blk10000002_r0_live && blk10000002_r0_take_1) || (blk10000008_r0_live && blk10000008_r0_take_1)) || (blk10000011_r0_live && blk10000011_r0_take_1)) || (blk10000063_r0_live && blk10000063_r0_take_1)) || (blk10000064_r0_live && blk10000064_r0_c0_commit)) || (blk10000066_r0_live && blk10000066_r0_c0_commit)) || blk10000086_r0_live) || blk10000109_r0_live) || (blk10000137_r0_live && blk10000137_r0_take_1)) || (blk10000157_r0_live && blk10000157_r0_c0_commit)) || (blk10000158_r0_live && blk10000158_r0_c0_commit)) || (blk10000159_r0_live && blk10000159_r0_c0_commit)) || (blk10000168_r0_live && blk10000168_r0_take_0)) || blk10000169_r0_live) || (blk10000015_r0_live && blk10000015_r0_take_1)) || blk10000027_r0_live) || (blk10000108_r0_live && blk10000108_r0_take_0));
reg arch_wd_r4239_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000002_r0_live && (blk10000002_r0_take_1)) || (blk10000008_r0_live && (blk10000008_r0_take_1)) || (blk10000011_r0_live && (blk10000011_r0_take_1)) || (blk10000063_r0_live && (blk10000063_r0_take_1)) || (blk10000064_r0_live && (blk10000064_r0_c0_commit)) || (blk10000066_r0_live && (blk10000066_r0_c0_commit)) || (blk10000086_r0_live && (blk10000086_r0_live)) || (blk10000109_r0_live && (blk10000109_r0_live)) || (blk10000137_r0_live && (blk10000137_r0_take_1)) || (blk10000157_r0_live && (blk10000157_r0_c0_commit)) || (blk10000158_r0_live && (blk10000158_r0_c0_commit)) || (blk10000159_r0_live && (blk10000159_r0_c0_commit)) || (blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4239_c0 = (1'd0);
        ((blk10000015_r0_live && (blk10000015_r0_take_1))): arch_wd_r4239_c0 = (arch_r4525);
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4239_c0 = (1'd0);
        ((blk10000108_r0_live && (blk10000108_r0_take_0))): arch_wd_r4239_c0 = (1'd1);
        default: arch_wd_r4239_c0 = 'bx;
    endcase
end
wire arch_r4240_c0_we = (((((blk10000093_r0_live && blk10000093_r0_take_1) || (blk10000099_r0_live && blk10000099_commit[0])) || (blk10000137_r0_live && blk10000137_r0_take_1)) || (blk10000156_r0_live && blk10000156_commit[0])) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg arch_wd_r4240_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000093_r0_live && (blk10000093_r0_take_1))): arch_wd_r4240_c0 = (1'd1);
        ((blk10000099_r0_live && (blk10000099_commit[0]))): arch_wd_r4240_c0 = (direct_out_b10000099_c0_s1_use_e0_exclude_c0_s1);
        ((blk10000137_r0_live && (blk10000137_r0_take_1))): arch_wd_r4240_c0 = (direct_out_b10000137_c0_s2_use_e0_exclude_c0_s2);
        ((blk10000156_r0_live && (blk10000156_commit[0]))): arch_wd_r4240_c0 = (direct_out_b10000156_c0_s10_use_e0_exclude_c0_s10);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4240_c0 = (1'd0);
        default: arch_wd_r4240_c0 = 'bx;
    endcase
end
wire arch_r4241_c0_we = ((((((((((blk10000011_r0_live && blk10000011_r0_take_1) || (blk10000108_r0_live && blk10000108_r0_take_0)) || (blk10000015_r0_live && blk10000015_r0_take_1)) || blk10000027_r0_live) || ((blk10000047_r0_live && blk10000047_r0_c0_commit) || (blk10000064_r0_live && blk10000064_r0_c0_commit))) || ((((((blk10000063_r0_live && blk10000063_r0_take_1) || (blk10000066_r0_live && blk10000066_r0_c0_commit)) || blk10000109_r0_live) || (blk10000157_r0_live && blk10000157_r0_c0_commit)) || (blk10000158_r0_live && blk10000158_r0_c0_commit)) || (blk10000168_r0_live && blk10000168_r0_take_0))) || blk10000086_r0_live) || (blk10000137_r0_live && blk10000137_r0_take_1)) || (blk10000159_r0_live && blk10000159_r0_c0_commit)) || blk10000169_r0_live);
reg [2:0] arch_wd_r4241_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000011_r0_live && (blk10000011_r0_take_1)) || (blk10000108_r0_live && (blk10000108_r0_take_0))): arch_wd_r4241_c0 = (3'd5);
        ((blk10000015_r0_live && (blk10000015_r0_take_1))): arch_wd_r4241_c0 = (arch_r4529);
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4241_c0 = (direct_out_b10000027_c0_s0_use_e0_exclude_c0_s0);
        ((blk10000047_r0_live && (blk10000047_r0_c0_commit)) || (blk10000064_r0_live && (blk10000064_r0_c0_commit))): arch_wd_r4241_c0 = (3'd0);
        ((blk10000063_r0_live && (blk10000063_r0_take_1)) || (blk10000066_r0_live && (blk10000066_r0_c0_commit)) || (blk10000109_r0_live && (blk10000109_r0_live)) || (blk10000157_r0_live && (blk10000157_r0_c0_commit)) || (blk10000158_r0_live && (blk10000158_r0_c0_commit)) || (blk10000168_r0_live && (blk10000168_r0_take_0))): arch_wd_r4241_c0 = (3'd6);
        ((blk10000086_r0_live && (blk10000086_r0_live))): arch_wd_r4241_c0 = (3'd3);
        ((blk10000137_r0_live && (blk10000137_r0_take_1))): arch_wd_r4241_c0 = (3'd4);
        ((blk10000159_r0_live && (blk10000159_r0_c0_commit))): arch_wd_r4241_c0 = (3'd1);
        ((blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4241_c0 = (3'd2);
        default: arch_wd_r4241_c0 = 'bx;
    endcase
end
wire arch_r4242_c0_we = (blk10000046_r0_live || blk10000169_r0_live);
reg arch_wd_r4242_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000046_r0_live && (blk10000046_r0_live))): arch_wd_r4242_c0 = (1'd0);
        ((blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4242_c0 = (1'd1);
        default: arch_wd_r4242_c0 = 'bx;
    endcase
end
wire arch_r4244_c0_we = (blk10000160_r0_live && blk10000160_commit[1]);
wire arch_r4245_c0_we = (blk10000162_r0_live && blk10000162_commit[0]);
wire [31:0] arch_wd_r4245_c0 = bank_11_p1_rdata;
wire arch_r4247_c0_we = (((((((blk10000011_r0_live && blk10000011_r0_take_0) || (blk10000011_r0_live && blk10000011_r0_take_1)) || (blk10000015_r0_live && blk10000015_r0_take_0)) || (blk10000015_r0_live && blk10000015_r0_take_1)) || ((blk10000108_r0_live && blk10000108_r0_take_0) || blk10000109_r0_live)) || (blk10000168_r0_live && blk10000168_r0_take_0)) || blk10000169_r0_live);
reg [2:0] arch_wd_r4247_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000011_r0_live && (blk10000011_r0_take_0))): arch_wd_r4247_c0 = (3'd2);
        ((blk10000011_r0_live && (blk10000011_r0_take_1))): arch_wd_r4247_c0 = (3'd2);
        ((blk10000015_r0_live && (blk10000015_r0_take_0))): arch_wd_r4247_c0 = (3'd2);
        ((blk10000015_r0_live && (blk10000015_r0_take_1))): arch_wd_r4247_c0 = (3'd2);
        ((blk10000108_r0_live && (blk10000108_r0_take_0)) || (blk10000109_r0_live && (blk10000109_r0_live))): arch_wd_r4247_c0 = (3'd2);
        ((blk10000168_r0_live && (blk10000168_r0_take_0))): arch_wd_r4247_c0 = (3'd3);
        ((blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4247_c0 = (direct_out_b10000169_c0_s7_use_e0_exclude_c0_s7);
        default: arch_wd_r4247_c0 = 'bx;
    endcase
end
wire arch_r4248_c0_we = ((blk10000132_r0_live || (blk10000133_r0_live && blk10000133_commit[0])) || (blk10000134_r0_live && blk10000134_r0_take_1));
reg [11:0] arch_wd_r4248_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000132_r0_live && (blk10000132_r0_live))): arch_wd_r4248_c0 = (direct_out_b10000132_c0_s1_use_e0_exclude_c0_s1);
        ((blk10000133_r0_live && (blk10000133_commit[0]))): arch_wd_r4248_c0 = (direct_out_b10000133_c0_s2_use_e0_exclude_c0_s2);
        ((blk10000134_r0_live && (blk10000134_r0_take_1))): arch_wd_r4248_c0 = (arch_r4496);
        default: arch_wd_r4248_c0 = 'bx;
    endcase
end
wire arch_r4249_c0_we = (((blk10000015_r0_live && blk10000015_r0_take_0) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (blk10000137_r0_live && blk10000137_r0_take_1));
wire arch_r4250_c0_we = ((blk10000131_r0_live && blk10000131_commit[0]) || (blk10000134_r0_live && blk10000134_r0_take_1));
reg [4:0] arch_wd_r4250_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000131_r0_live && (blk10000131_commit[0]))): arch_wd_r4250_c0 = (direct_out_b10000131_c0_s5_use_e0_exclude_c0_s5);
        ((blk10000134_r0_live && (blk10000134_r0_take_1))): arch_wd_r4250_c0 = (arch_r4498);
        default: arch_wd_r4250_c0 = 'bx;
    endcase
end
wire arch_r4251_c0_we = (((blk10000015_r0_live && blk10000015_r0_take_0) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (blk10000137_r0_live && blk10000137_r0_take_1));
reg arch_wd_r4251_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000015_r0_live && (blk10000015_r0_take_0)) || (blk10000015_r0_live && (blk10000015_r0_take_1))): arch_wd_r4251_c0 = (1'd1);
        ((blk10000137_r0_live && (blk10000137_r0_take_1))): arch_wd_r4251_c0 = (1'd0);
        default: arch_wd_r4251_c0 = 'bx;
    endcase
end
wire arch_r4252_c0_we = (((blk10000015_r0_live && blk10000015_r0_take_0) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (blk10000137_r0_live && blk10000137_r0_take_1));
wire arch_r4253_c0_we = (((blk10000015_r0_live && blk10000015_r0_take_0) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (blk10000137_r0_live && blk10000137_r0_take_1));
wire arch_r4254_c0_we = (((blk10000015_r0_live && blk10000015_r0_take_0) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (blk10000137_r0_live && blk10000137_r0_take_1));
wire arch_r4255_c0_we = (((((blk10000011_r0_live && blk10000011_r0_take_0) || (blk10000011_r0_live && blk10000011_r0_take_1)) || blk10000027_r0_live) || (blk10000108_r0_live && blk10000108_r0_take_0)) || (blk10000153_r0_live && blk10000153_r0_take_0));
reg [31:0] arch_wd_r4255_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000011_r0_live && (blk10000011_r0_take_0)) || (blk10000011_r0_live && (blk10000011_r0_take_1))): arch_wd_r4255_c0 = ({{16{arch_r4465[15]}}, arch_r4465});
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4255_c0 = (arch_r4641);
        ((blk10000108_r0_live && (blk10000108_r0_take_0))): arch_wd_r4255_c0 = (phi_resize_b108_r4159_to_b28_e0_w18_use_e0);
        ((blk10000153_r0_live && (blk10000153_r0_take_0))): arch_wd_r4255_c0 = (phi_resize_b153_r4526_to_b156_e0_use_e0);
        default: arch_wd_r4255_c0 = 'bx;
    endcase
end
wire arch_r4256_c0_we = ((((((blk10000011_r0_live && blk10000011_r0_take_0) || (blk10000011_r0_live && blk10000011_r0_take_1)) || (blk10000108_r0_live && blk10000108_r0_take_0)) || (blk10000108_r0_live && blk10000108_r0_take_2)) || blk10000027_r0_live) || ((blk10000153_r0_live && blk10000153_r0_take_0) || blk10000154_r0_live));
reg [31:0] arch_wd_r4256_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000011_r0_live && (blk10000011_r0_take_0)) || (blk10000011_r0_live && (blk10000011_r0_take_1)) || (blk10000108_r0_live && (blk10000108_r0_take_0)) || (blk10000108_r0_live && (blk10000108_r0_take_2))): arch_wd_r4256_c0 = ({{26{1'b0}}, arch_r4462});
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4256_c0 = (arch_r4640);
        ((blk10000153_r0_live && (blk10000153_r0_take_0)) || (blk10000154_r0_live && (blk10000154_r0_live))): arch_wd_r4256_c0 = ({{26{1'b0}}, arch_r4523});
        default: arch_wd_r4256_c0 = 'bx;
    endcase
end
wire arch_r4257_c0_we = (((((((((((((((((((((blk10000002_r0_live && blk10000002_r0_take_1) || (blk10000008_r0_live && blk10000008_r0_take_1)) || (blk10000047_r0_live && blk10000047_r0_c0_commit)) || (blk10000063_r0_live && blk10000063_r0_take_1)) || (blk10000064_r0_live && blk10000064_r0_c0_commit)) || (blk10000066_r0_live && blk10000066_r0_c0_commit)) || blk10000086_r0_live) || (blk10000137_r0_live && blk10000137_r0_take_1)) || (blk10000157_r0_live && blk10000157_r0_c0_commit)) || (blk10000158_r0_live && blk10000158_r0_c0_commit)) || (blk10000159_r0_live && blk10000159_r0_c0_commit)) || (blk10000004_r0_live && blk10000004_r0_take_1)) || (blk10000011_r0_live && blk10000011_r0_take_1)) || (blk10000022_r0_live && blk10000022_r0_take_1)) || (blk10000023_r0_live && blk10000023_r0_take_1)) || (blk10000024_r0_live && blk10000024_r0_take_0)) || blk10000027_r0_live) || ((blk10000108_r0_live && blk10000108_r0_take_0) || (blk10000168_r0_live && blk10000168_r0_take_0))) || blk10000109_r0_live) || (blk10000156_r0_live && blk10000156_commit[0])) || blk10000169_r0_live);
reg [1:0] arch_wd_r4257_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000002_r0_live && (blk10000002_r0_take_1)) || (blk10000008_r0_live && (blk10000008_r0_take_1)) || (blk10000047_r0_live && (blk10000047_r0_c0_commit)) || (blk10000063_r0_live && (blk10000063_r0_take_1)) || (blk10000064_r0_live && (blk10000064_r0_c0_commit)) || (blk10000066_r0_live && (blk10000066_r0_c0_commit)) || (blk10000086_r0_live && (blk10000086_r0_live)) || (blk10000137_r0_live && (blk10000137_r0_take_1)) || (blk10000157_r0_live && (blk10000157_r0_c0_commit)) || (blk10000158_r0_live && (blk10000158_r0_c0_commit)) || (blk10000159_r0_live && (blk10000159_r0_c0_commit))): arch_wd_r4257_c0 = (2'd0);
        ((blk10000004_r0_live && (blk10000004_r0_take_1))): arch_wd_r4257_c0 = ({{1{1'b0}}, arch_r4384});
        ((blk10000011_r0_live && (blk10000011_r0_take_1))): arch_wd_r4257_c0 = (2'd0);
        ((blk10000022_r0_live && (blk10000022_r0_take_1))): arch_wd_r4257_c0 = (2'd0);
        ((blk10000023_r0_live && (blk10000023_r0_take_1))): arch_wd_r4257_c0 = (2'd0);
        ((blk10000024_r0_live && (blk10000024_r0_take_0))): arch_wd_r4257_c0 = (2'd0);
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4257_c0 = (2'd0);
        ((blk10000108_r0_live && (blk10000108_r0_take_0)) || (blk10000168_r0_live && (blk10000168_r0_take_0))): arch_wd_r4257_c0 = (2'd1);
        ((blk10000109_r0_live && (blk10000109_r0_live))): arch_wd_r4257_c0 = (direct_out_b10000109_c0_s0_use_e0_exclude_c0_s0);
        ((blk10000156_r0_live && (blk10000156_commit[0]))): arch_wd_r4257_c0 = (direct_out_b10000156_c0_s12_use_e0_exclude_c0_s12);
        ((blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4257_c0 = (phi_resize_b169_r4161_to_b28_e0_use_e0);
        default: arch_wd_r4257_c0 = 'bx;
    endcase
end
wire arch_r4258_c0_we = (((((((blk10000011_r0_live && blk10000011_r0_take_1) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (((((((((blk10000047_r0_live && blk10000047_r0_c0_commit) || (blk10000064_r0_live && blk10000064_r0_c0_commit)) || (blk10000066_r0_live && blk10000066_r0_c0_commit)) || blk10000086_r0_live) || blk10000109_r0_live) || (blk10000157_r0_live && blk10000157_r0_c0_commit)) || (blk10000158_r0_live && blk10000158_r0_c0_commit)) || (blk10000159_r0_live && blk10000159_r0_c0_commit)) || (blk10000168_r0_live && blk10000168_r0_take_0))) || (blk10000108_r0_live && blk10000108_r0_take_0)) || (blk10000137_r0_live && blk10000137_r0_take_1)) || blk10000169_r0_live) || (blk10000170_r0_live && blk10000170_commit[0]));
reg [4:0] arch_wd_r4258_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000011_r0_live && (blk10000011_r0_take_1))): arch_wd_r4258_c0 = (5'd16);
        ((blk10000015_r0_live && (blk10000015_r0_take_1))): arch_wd_r4258_c0 = (arch_r4531);
        ((blk10000047_r0_live && (blk10000047_r0_c0_commit)) || (blk10000064_r0_live && (blk10000064_r0_c0_commit)) || (blk10000066_r0_live && (blk10000066_r0_c0_commit)) || (blk10000086_r0_live && (blk10000086_r0_live)) || (blk10000109_r0_live && (blk10000109_r0_live)) || (blk10000157_r0_live && (blk10000157_r0_c0_commit)) || (blk10000158_r0_live && (blk10000158_r0_c0_commit)) || (blk10000159_r0_live && (blk10000159_r0_c0_commit)) || (blk10000168_r0_live && (blk10000168_r0_take_0))): arch_wd_r4258_c0 = (5'd0);
        ((blk10000108_r0_live && (blk10000108_r0_take_0))): arch_wd_r4258_c0 = (5'd16);
        ((blk10000137_r0_live && (blk10000137_r0_take_1))): arch_wd_r4258_c0 = (5'd2);
        ((blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4258_c0 = (5'd4);
        ((blk10000170_r0_live && (blk10000170_commit[0]))): arch_wd_r4258_c0 = (direct_out_b10000170_c0_s13_use_e0_exclude_c0_s13);
        default: arch_wd_r4258_c0 = 'bx;
    endcase
end
wire arch_r4259_c0_we = (((blk10000027_r0_live || (blk10000060_r0_live && blk10000060_commit[0])) || (blk10000168_r0_live && blk10000168_r0_take_0)) || blk10000169_r0_live);
reg [31:0] arch_wd_r4259_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4259_c0 = (arch_r4624);
        ((blk10000060_r0_live && (blk10000060_commit[0]))): arch_wd_r4259_c0 = (direct_out_b10000060_c0_s4_use_e0_exclude_c0_s4);
        ((blk10000168_r0_live && (blk10000168_r0_take_0))): arch_wd_r4259_c0 = (phi_resize_b168_r4163_to_b28_e0_use_e0);
        ((blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4259_c0 = ({{15{arch_r4582[16]}}, arch_r4582});
        default: arch_wd_r4259_c0 = 'bx;
    endcase
end
wire arch_r4260_c0_we = (((blk10000027_r0_live || (blk10000083_r0_live && blk10000083_commit[0])) || (blk10000168_r0_live && blk10000168_r0_take_0)) || blk10000169_r0_live);
reg [31:0] arch_wd_r4260_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4260_c0 = (arch_r4637);
        ((blk10000083_r0_live && (blk10000083_commit[0]))): arch_wd_r4260_c0 = (direct_out_b10000083_c0_s43_use_e0_exclude_c0_s43);
        ((blk10000168_r0_live && (blk10000168_r0_take_0))): arch_wd_r4260_c0 = (phi_resize_b168_r4164_to_b28_e0_use_e0);
        ((blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4260_c0 = ({{15{arch_r4581[16]}}, arch_r4581});
        default: arch_wd_r4260_c0 = 'bx;
    endcase
end
wire arch_r4263_c0_we = (((((blk10000011_r0_live && blk10000011_r0_take_0) || (blk10000011_r0_live && blk10000011_r0_take_1)) || blk10000086_r0_live) || ((blk10000108_r0_live && blk10000108_r0_take_0) || (blk10000157_r0_live && blk10000157_r0_c0_commit))) || (blk10000158_r0_live && blk10000158_r0_c0_commit));
reg arch_wd_r4263_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000011_r0_live && (blk10000011_r0_take_0)) || (blk10000011_r0_live && (blk10000011_r0_take_1))): arch_wd_r4263_c0 = (1'd0);
        ((blk10000086_r0_live && (blk10000086_r0_live))): arch_wd_r4263_c0 = (direct_out_b10000086_c0_s34_use_e0_exclude_c0_s34);
        ((blk10000108_r0_live && (blk10000108_r0_take_0)) || (blk10000157_r0_live && (blk10000157_r0_c0_commit))): arch_wd_r4263_c0 = (1'd0);
        ((blk10000158_r0_live && (blk10000158_r0_c0_commit))): arch_wd_r4263_c0 = (1'd1);
        default: arch_wd_r4263_c0 = 'bx;
    endcase
end
wire [5:0] arch_wd_r4266_c0 = arch_r4286;
wire [5:0] arch_wd_r4267_c0 = arch_r4287;
wire [3:0] arch_wd_r4268_c0 = arch_r4288;
wire [7:0] arch_wd_r4269_c0 = arch_r4289;
wire [7:0] arch_wd_r4270_c0 = arch_r4290;
wire arch_r4271_c0_we = (((blk10000027_r0_live || blk10000061_r0_live) || (blk10000083_r0_live && blk10000083_commit[0])) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [7:0] arch_wd_r4271_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4271_c0 = (arch_r4638);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4271_c0 = (phi_resize_b61_r4410_to_b62_e0_use_e0);
        ((blk10000083_r0_live && (blk10000083_commit[0]))): arch_wd_r4271_c0 = (direct_out_b10000083_c0_s42_use_e0_exclude_c0_s42);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4271_c0 = (8'sd46);
        default: arch_wd_r4271_c0 = 'bx;
    endcase
end
wire arch_r4272_c0_we = (((blk10000027_r0_live || blk10000061_r0_live) || (blk10000083_r0_live && blk10000083_commit[0])) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4272_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4272_c0 = (arch_r4639);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4272_c0 = (phi_resize_b61_r4411_to_b62_e0_use_e0);
        ((blk10000083_r0_live && (blk10000083_commit[0]))): arch_wd_r4272_c0 = (direct_out_b10000083_c0_s44_use_e0_exclude_c0_s44);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4272_c0 = (32'sd2);
        default: arch_wd_r4272_c0 = 'bx;
    endcase
end
wire arch_r4273_c0_we = (((blk10000027_r0_live || blk10000061_r0_live) || (blk10000168_r0_live && blk10000168_r0_take_0)) || blk10000169_r0_live);
reg [31:0] arch_wd_r4273_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4273_c0 = (arch_r4625);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4273_c0 = (direct_out_b10000061_c0_s3_use_e0_exclude_c0_s3);
        ((blk10000168_r0_live && (blk10000168_r0_take_0))): arch_wd_r4273_c0 = (phi_resize_b168_r4177_to_b28_e0_use_e0);
        ((blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4273_c0 = ({{16{1'b0}}, arch_r4579});
        default: arch_wd_r4273_c0 = 'bx;
    endcase
end
wire arch_r4274_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4274_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4274_c0 = (arch_r4626);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4274_c0 = (direct_out_b10000061_c0_s2_use_e0_exclude_c0_s2);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4274_c0 = (32'sd0);
        default: arch_wd_r4274_c0 = 'bx;
    endcase
end
wire arch_r4275_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4275_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4275_c0 = (arch_r4627);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4275_c0 = (direct_out_b10000061_c0_s5_use_e0_exclude_c0_s5);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4275_c0 = (32'sd0);
        default: arch_wd_r4275_c0 = 'bx;
    endcase
end
wire arch_r4276_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4276_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4276_c0 = (arch_r4628);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4276_c0 = (direct_out_b10000061_c0_s4_use_e0_exclude_c0_s4);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4276_c0 = (32'sd0);
        default: arch_wd_r4276_c0 = 'bx;
    endcase
end
wire arch_r4277_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4277_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4277_c0 = (arch_r4629);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4277_c0 = (direct_out_b10000061_c0_s7_use_e0_exclude_c0_s7);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4277_c0 = (32'sd0);
        default: arch_wd_r4277_c0 = 'bx;
    endcase
end
wire arch_r4278_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4278_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4278_c0 = (arch_r4630);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4278_c0 = (direct_out_b10000061_c0_s6_use_e0_exclude_c0_s6);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4278_c0 = (32'sd0);
        default: arch_wd_r4278_c0 = 'bx;
    endcase
end
wire arch_r4279_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4279_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4279_c0 = (arch_r4631);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4279_c0 = (direct_out_b10000061_c0_s9_use_e0_exclude_c0_s9);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4279_c0 = (32'sd0);
        default: arch_wd_r4279_c0 = 'bx;
    endcase
end
wire arch_r4280_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4280_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4280_c0 = (arch_r4632);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4280_c0 = (direct_out_b10000061_c0_s8_use_e0_exclude_c0_s8);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4280_c0 = (32'sd0);
        default: arch_wd_r4280_c0 = 'bx;
    endcase
end
wire arch_r4281_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4281_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4281_c0 = (arch_r4633);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4281_c0 = (arch_r4273);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4281_c0 = (32'sd0);
        default: arch_wd_r4281_c0 = 'bx;
    endcase
end
wire arch_r4282_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4282_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4282_c0 = (arch_r4634);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4282_c0 = (arch_r4274);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4282_c0 = (32'sd0);
        default: arch_wd_r4282_c0 = 'bx;
    endcase
end
wire arch_r4283_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4283_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4283_c0 = (arch_r4635);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4283_c0 = (arch_r4275);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4283_c0 = (32'sd0);
        default: arch_wd_r4283_c0 = 'bx;
    endcase
end
wire arch_r4284_c0_we = ((blk10000027_r0_live || blk10000061_r0_live) || ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live));
reg [31:0] arch_wd_r4284_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000027_r0_live && (blk10000027_r0_live))): arch_wd_r4284_c0 = (arch_r4636);
        ((blk10000061_r0_live && (blk10000061_r0_live))): arch_wd_r4284_c0 = (arch_r4276);
        ((blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4284_c0 = (32'sd0);
        default: arch_wd_r4284_c0 = 'bx;
    endcase
end
wire arch_r4285_c0_we = ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live);
wire arch_r4286_c0_we = (blk10000160_r0_live && blk10000160_commit[0]);
wire arch_r4287_c0_we = (blk10000160_r0_live && blk10000160_commit[0]);
wire arch_r4288_c0_we = (blk10000160_r0_live && blk10000160_commit[0]);
wire arch_r4289_c0_we = (blk10000160_r0_live && blk10000160_commit[0]);
wire arch_r4290_c0_we = (blk10000168_r0_live && blk10000168_commit[0]);
wire arch_r4291_c0_we = ((((((((((((((((((((((blk10000002_r0_live && blk10000002_r0_take_1) || (blk10000004_r0_live && blk10000004_r0_take_1)) || (blk10000008_r0_live && blk10000008_r0_take_1)) || (blk10000011_r0_live && blk10000011_r0_take_1)) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (blk10000022_r0_live && blk10000022_r0_take_1)) || (blk10000023_r0_live && blk10000023_r0_take_1)) || (blk10000024_r0_live && blk10000024_r0_take_0)) || blk10000027_r0_live) || (blk10000063_r0_live && blk10000063_r0_take_1)) || (blk10000064_r0_live && blk10000064_r0_c0_commit)) || (blk10000066_r0_live && blk10000066_r0_c0_commit)) || blk10000086_r0_live) || (blk10000108_r0_live && blk10000108_r0_take_0)) || blk10000109_r0_live) || (blk10000137_r0_live && blk10000137_r0_take_1)) || (blk10000157_r0_live && blk10000157_r0_c0_commit)) || (blk10000158_r0_live && blk10000158_r0_c0_commit)) || (blk10000159_r0_live && blk10000159_r0_c0_commit)) || (blk10000168_r0_live && blk10000168_r0_take_0)) || blk10000169_r0_live) || (blk10000047_r0_live && blk10000047_r0_c0_commit));
reg [31:0] arch_wd_r4291_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000002_r0_live && (blk10000002_r0_take_1)) || (blk10000004_r0_live && (blk10000004_r0_take_1)) || (blk10000008_r0_live && (blk10000008_r0_take_1)) || (blk10000011_r0_live && (blk10000011_r0_take_1)) || (blk10000015_r0_live && (blk10000015_r0_take_1)) || (blk10000022_r0_live && (blk10000022_r0_take_1)) || (blk10000023_r0_live && (blk10000023_r0_take_1)) || (blk10000024_r0_live && (blk10000024_r0_take_0)) || (blk10000027_r0_live && (blk10000027_r0_live)) || (blk10000063_r0_live && (blk10000063_r0_take_1)) || (blk10000064_r0_live && (blk10000064_r0_c0_commit)) || (blk10000066_r0_live && (blk10000066_r0_c0_commit)) || (blk10000086_r0_live && (blk10000086_r0_live)) || (blk10000108_r0_live && (blk10000108_r0_take_0)) || (blk10000109_r0_live && (blk10000109_r0_live)) || (blk10000137_r0_live && (blk10000137_r0_take_1)) || (blk10000157_r0_live && (blk10000157_r0_c0_commit)) || (blk10000158_r0_live && (blk10000158_r0_c0_commit)) || (blk10000159_r0_live && (blk10000159_r0_c0_commit)) || (blk10000168_r0_live && (blk10000168_r0_take_0)) || (blk10000169_r0_live && (blk10000169_r0_live))): arch_wd_r4291_c0 = (initial_r4291_read);
        ((blk10000047_r0_live && (blk10000047_r0_c0_commit))): arch_wd_r4291_c0 = (arch_r4362);
        default: arch_wd_r4291_c0 = 'bx;
    endcase
end
wire arch_r4292_c0_we = (blk10000041_r0_live && blk10000041_r0_take_1);
wire [31:0] arch_wd_r4293_c0 = arch_r4355;
wire [31:0] arch_wd_r4294_c0 = arch_r4354;
wire arch_r4295_c0_we = ((((blk10000015_r0_live && blk10000015_r0_take_0) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (blk10000087_r0_live && blk10000087_r0_take_0)) || blk10000088_r0_live);
reg [3:0] arch_wd_r4295_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000015_r0_live && (blk10000015_r0_take_0)) || (blk10000015_r0_live && (blk10000015_r0_take_1))): arch_wd_r4295_c0 = (arch_r4515);
        ((blk10000087_r0_live && (blk10000087_r0_take_0))): arch_wd_r4295_c0 = (arch_r4249);
        ((blk10000088_r0_live && (blk10000088_r0_live))): arch_wd_r4295_c0 = (direct_out_b10000088_c0_s6_use_e0_exclude_c0_s6);
        default: arch_wd_r4295_c0 = 'bx;
    endcase
end
wire arch_r4296_c0_we = ((((blk10000015_r0_live && blk10000015_r0_take_0) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (blk10000087_r0_live && blk10000087_r0_take_0)) || blk10000088_r0_live);
reg [4:0] arch_wd_r4296_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000015_r0_live && (blk10000015_r0_take_0)) || (blk10000015_r0_live && (blk10000015_r0_take_1)) || (blk10000087_r0_live && (blk10000087_r0_take_0))): arch_wd_r4296_c0 = (arch_r4514);
        ((blk10000088_r0_live && (blk10000088_r0_live))): arch_wd_r4296_c0 = (direct_out_b10000088_c0_s3_use_e0_exclude_c0_s3);
        default: arch_wd_r4296_c0 = 'bx;
    endcase
end
wire arch_r4297_c0_we = ((blk10000162_r0_live && blk10000162_r0_take_0) || blk10000163_r0_live);
reg arch_wd_r4297_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000162_r0_live && (blk10000162_r0_take_0))): arch_wd_r4297_c0 = (1'd0);
        ((blk10000163_r0_live && (blk10000163_r0_live))): arch_wd_r4297_c0 = (1'd1);
        default: arch_wd_r4297_c0 = 'bx;
    endcase
end
wire arch_r4298_c0_we = ((blk10000162_r0_live && blk10000162_r0_take_0) || blk10000163_r0_live);
reg [31:0] arch_wd_r4298_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000162_r0_live && (blk10000162_r0_take_0))): arch_wd_r4298_c0 = (arch_r4315);
        ((blk10000163_r0_live && (blk10000163_r0_live))): arch_wd_r4298_c0 = (memory_piece_b163_s0_c0_r0_use_e0);
        default: arch_wd_r4298_c0 = 'bx;
    endcase
end
wire arch_r4299_c0_we = ((blk10000162_r0_live && blk10000162_r0_take_0) || blk10000163_r0_live);
reg [31:0] arch_wd_r4299_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000162_r0_live && (blk10000162_r0_take_0))): arch_wd_r4299_c0 = (arch_r4316);
        ((blk10000163_r0_live && (blk10000163_r0_live))): arch_wd_r4299_c0 = (memory_piece_b163_s0_c0_r1_use_e0);
        default: arch_wd_r4299_c0 = 'bx;
    endcase
end
wire arch_r4300_c0_we = ((blk10000162_r0_live && blk10000162_r0_take_0) || blk10000163_r0_live);
reg [31:0] arch_wd_r4300_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000162_r0_live && (blk10000162_r0_take_0))): arch_wd_r4300_c0 = (arch_r4317);
        ((blk10000163_r0_live && (blk10000163_r0_live))): arch_wd_r4300_c0 = (memory_piece_b163_s0_c0_r2_use_e0);
        default: arch_wd_r4300_c0 = 'bx;
    endcase
end
wire arch_r4301_c0_we = ((blk10000162_r0_live && blk10000162_r0_take_0) || blk10000163_r0_live);
reg [31:0] arch_wd_r4301_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000162_r0_live && (blk10000162_r0_take_0))): arch_wd_r4301_c0 = (arch_r4318);
        ((blk10000163_r0_live && (blk10000163_r0_live))): arch_wd_r4301_c0 = (memory_piece_b163_s0_c0_r3_use_e0);
        default: arch_wd_r4301_c0 = 'bx;
    endcase
end
wire arch_r4302_c0_we = ((blk10000162_r0_live && blk10000162_r0_take_0) || blk10000163_r0_live);
reg [31:0] arch_wd_r4302_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000162_r0_live && (blk10000162_r0_take_0))): arch_wd_r4302_c0 = (arch_r4319);
        ((blk10000163_r0_live && (blk10000163_r0_live))): arch_wd_r4302_c0 = (memory_piece_b163_s0_c0_r4_use_e0);
        default: arch_wd_r4302_c0 = 'bx;
    endcase
end
wire arch_r4303_c0_we = ((blk10000164_r0_live && blk10000164_r0_take_0) || blk10000165_r0_live);
reg arch_wd_r4303_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000164_r0_live && (blk10000164_r0_take_0))): arch_wd_r4303_c0 = (1'd0);
        ((blk10000165_r0_live && (blk10000165_r0_live))): arch_wd_r4303_c0 = (1'd1);
        default: arch_wd_r4303_c0 = 'bx;
    endcase
end
wire arch_r4304_c0_we = ((blk10000164_r0_live && blk10000164_r0_take_0) || blk10000165_r0_live);
reg [31:0] arch_wd_r4304_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000164_r0_live && (blk10000164_r0_take_0))): arch_wd_r4304_c0 = (arch_r4550);
        ((blk10000165_r0_live && (blk10000165_r0_live))): arch_wd_r4304_c0 = (memory_piece_b165_s2_c0_r0_use_e0);
        default: arch_wd_r4304_c0 = 'bx;
    endcase
end
wire arch_r4305_c0_we = ((blk10000164_r0_live && blk10000164_r0_take_0) || blk10000165_r0_live);
reg [31:0] arch_wd_r4305_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000164_r0_live && (blk10000164_r0_take_0))): arch_wd_r4305_c0 = (arch_r4551);
        ((blk10000165_r0_live && (blk10000165_r0_live))): arch_wd_r4305_c0 = (memory_piece_b165_s2_c0_r1_use_e0);
        default: arch_wd_r4305_c0 = 'bx;
    endcase
end
wire arch_r4306_c0_we = ((blk10000164_r0_live && blk10000164_r0_take_0) || blk10000165_r0_live);
reg [31:0] arch_wd_r4306_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000164_r0_live && (blk10000164_r0_take_0))): arch_wd_r4306_c0 = (arch_r4552);
        ((blk10000165_r0_live && (blk10000165_r0_live))): arch_wd_r4306_c0 = (memory_piece_b165_s2_c0_r2_use_e0);
        default: arch_wd_r4306_c0 = 'bx;
    endcase
end
wire arch_r4307_c0_we = ((blk10000164_r0_live && blk10000164_r0_take_0) || blk10000165_r0_live);
reg [31:0] arch_wd_r4307_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000164_r0_live && (blk10000164_r0_take_0))): arch_wd_r4307_c0 = (arch_r4553);
        ((blk10000165_r0_live && (blk10000165_r0_live))): arch_wd_r4307_c0 = (memory_piece_b165_s2_c0_r3_use_e0);
        default: arch_wd_r4307_c0 = 'bx;
    endcase
end
wire arch_r4308_c0_we = ((blk10000164_r0_live && blk10000164_r0_take_0) || blk10000165_r0_live);
reg [31:0] arch_wd_r4308_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000164_r0_live && (blk10000164_r0_take_0))): arch_wd_r4308_c0 = (arch_r4554);
        ((blk10000165_r0_live && (blk10000165_r0_live))): arch_wd_r4308_c0 = (memory_piece_b165_s2_c0_r4_use_e0);
        default: arch_wd_r4308_c0 = 'bx;
    endcase
end
wire arch_r4309_c0_we = ((blk10000166_r0_live && blk10000166_r0_take_0) || blk10000167_r0_live);
reg arch_wd_r4309_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000166_r0_live && (blk10000166_r0_take_0))): arch_wd_r4309_c0 = (1'd0);
        ((blk10000167_r0_live && (blk10000167_r0_live))): arch_wd_r4309_c0 = (1'd1);
        default: arch_wd_r4309_c0 = 'bx;
    endcase
end
wire arch_r4310_c0_we = ((blk10000166_r0_live && blk10000166_r0_take_0) || blk10000167_r0_live);
reg [31:0] arch_wd_r4310_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000166_r0_live && (blk10000166_r0_take_0))): arch_wd_r4310_c0 = (arch_r4561);
        ((blk10000167_r0_live && (blk10000167_r0_live))): arch_wd_r4310_c0 = (memory_piece_b167_s2_c0_r0_use_e0);
        default: arch_wd_r4310_c0 = 'bx;
    endcase
end
wire arch_r4311_c0_we = ((blk10000166_r0_live && blk10000166_r0_take_0) || blk10000167_r0_live);
reg [31:0] arch_wd_r4311_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000166_r0_live && (blk10000166_r0_take_0))): arch_wd_r4311_c0 = (arch_r4562);
        ((blk10000167_r0_live && (blk10000167_r0_live))): arch_wd_r4311_c0 = (memory_piece_b167_s2_c0_r1_use_e0);
        default: arch_wd_r4311_c0 = 'bx;
    endcase
end
wire arch_r4312_c0_we = ((blk10000166_r0_live && blk10000166_r0_take_0) || blk10000167_r0_live);
reg [31:0] arch_wd_r4312_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000166_r0_live && (blk10000166_r0_take_0))): arch_wd_r4312_c0 = (arch_r4563);
        ((blk10000167_r0_live && (blk10000167_r0_live))): arch_wd_r4312_c0 = (memory_piece_b167_s2_c0_r2_use_e0);
        default: arch_wd_r4312_c0 = 'bx;
    endcase
end
wire arch_r4313_c0_we = ((blk10000166_r0_live && blk10000166_r0_take_0) || blk10000167_r0_live);
reg [31:0] arch_wd_r4313_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000166_r0_live && (blk10000166_r0_take_0))): arch_wd_r4313_c0 = (arch_r4564);
        ((blk10000167_r0_live && (blk10000167_r0_live))): arch_wd_r4313_c0 = (memory_piece_b167_s2_c0_r3_use_e0);
        default: arch_wd_r4313_c0 = 'bx;
    endcase
end
wire arch_r4314_c0_we = ((blk10000166_r0_live && blk10000166_r0_take_0) || blk10000167_r0_live);
reg [31:0] arch_wd_r4314_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000166_r0_live && (blk10000166_r0_take_0))): arch_wd_r4314_c0 = (arch_r4565);
        ((blk10000167_r0_live && (blk10000167_r0_live))): arch_wd_r4314_c0 = (memory_piece_b167_s2_c0_r4_use_e0);
        default: arch_wd_r4314_c0 = 'bx;
    endcase
end
wire arch_r4315_c0_we = ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live);
wire arch_r4316_c0_we = ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live);
wire arch_r4317_c0_we = ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live);
wire arch_r4318_c0_we = ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live);
wire arch_r4319_c0_we = ((blk10000168_r0_live && blk10000168_r0_take_0) || blk10000169_r0_live);
wire arch_r4329_c0_we = (((blk10000128_r0_live && blk10000128_r0_c2_active) || (blk10000133_r0_live && blk10000133_r0_c2_active)) || (blk10000136_r0_live && blk10000136_r0_c2_active));
reg [31:0] arch_wd_r4329_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000128_r0_live && (blk10000128_r0_c2_active))): arch_wd_r4329_c0 = (direct_out_b10000128_c2_s1_use_e2_exclude_c2_s1);
        ((blk10000133_r0_live && (blk10000133_r0_c2_active))): arch_wd_r4329_c0 = (direct_out_b10000133_c2_s1_use_e2_exclude_c2_s1);
        ((blk10000136_r0_live && (blk10000136_r0_c2_active))): arch_wd_r4329_c0 = (direct_out_b10000136_c2_s1_use_e2_exclude_c2_s1);
        default: arch_wd_r4329_c0 = 'bx;
    endcase
end
wire arch_r4330_c0_we = (((blk10000128_r0_live && blk10000128_r0_c2_active) || (blk10000133_r0_live && blk10000133_r0_c2_active)) || (blk10000136_r0_live && blk10000136_r0_c2_active));
wire [4:0] arch_wd_r4330_c0 = arch_r4244;
wire arch_r4331_c0_we = (((blk10000128_r0_live && blk10000128_r0_c2_active) || (blk10000133_r0_live && blk10000133_r0_c2_active)) || (blk10000136_r0_live && blk10000136_r0_c2_active));
wire [31:0] arch_wd_r4331_c0 = arch_r4245;
wire arch_r4332_c0_we = ((((blk10000015_r0_live && blk10000015_r0_take_0) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (blk10000137_r0_live && blk10000137_r0_take_1)) || ((blk10000157_r0_live && blk10000157_r0_c0_commit) || (blk10000158_r0_live && blk10000158_r0_c0_commit)));
reg [11:0] arch_wd_r4332_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000015_r0_live && (blk10000015_r0_take_0)) || (blk10000015_r0_live && (blk10000015_r0_take_1)) || (blk10000137_r0_live && (blk10000137_r0_take_1))): arch_wd_r4332_c0 = (arch_r4516);
        ((blk10000157_r0_live && (blk10000157_r0_c0_commit)) || (blk10000158_r0_live && (blk10000158_r0_c0_commit))): arch_wd_r4332_c0 = (arch_r4496);
        default: arch_wd_r4332_c0 = 'bx;
    endcase
end
wire arch_r4333_c0_we = (((blk10000126_r0_live && blk10000126_commit[0]) || (blk10000131_r0_live && blk10000131_commit[0])) || (blk10000136_r0_live && blk10000136_commit[0]));
reg [3:0] arch_wd_r4333_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000126_r0_live && (blk10000126_commit[0]))): arch_wd_r4333_c0 = (direct_out_b10000126_c0_s7_use_e0_exclude_c0_s7);
        ((blk10000131_r0_live && (blk10000131_commit[0]))): arch_wd_r4333_c0 = (direct_out_b10000131_c0_s7_use_e0_exclude_c0_s7);
        ((blk10000136_r0_live && (blk10000136_commit[0]))): arch_wd_r4333_c0 = (direct_out_b10000136_c0_s11_use_e0_exclude_c0_s11);
        default: arch_wd_r4333_c0 = 'bx;
    endcase
end
wire arch_r4334_c0_we = ((((blk10000015_r0_live && blk10000015_r0_take_0) || (blk10000015_r0_live && blk10000015_r0_take_1)) || (blk10000137_r0_live && blk10000137_r0_take_1)) || ((blk10000157_r0_live && blk10000157_r0_c0_commit) || (blk10000158_r0_live && blk10000158_r0_c0_commit)));
reg [4:0] arch_wd_r4334_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000015_r0_live && (blk10000015_r0_take_0)) || (blk10000015_r0_live && (blk10000015_r0_take_1))): arch_wd_r4334_c0 = (arch_r4528);
        ((blk10000137_r0_live && (blk10000137_r0_take_1))): arch_wd_r4334_c0 = (arch_r4514);
        ((blk10000157_r0_live && (blk10000157_r0_c0_commit)) || (blk10000158_r0_live && (blk10000158_r0_c0_commit))): arch_wd_r4334_c0 = (arch_r4498);
        default: arch_wd_r4334_c0 = 'bx;
    endcase
end
wire arch_r4336_c0_we = (blk10000029_r0_live && blk10000029_commit[0]);
wire arch_r4362_c0_we = ((blk10000045_r0_live && blk10000045_r0_take_1) || blk10000046_r0_live);
reg [31:0] arch_wd_r4362_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000045_r0_live && (blk10000045_r0_take_1))): arch_wd_r4362_c0 = (initial_r4291_read);
        ((blk10000046_r0_live && (blk10000046_r0_live))): arch_wd_r4362_c0 = (arch_r4357);
        default: arch_wd_r4362_c0 = 'bx;
    endcase
end
wire arch_r4379_c0_we = (((((blk10000034_r0_live && blk10000034_r0_take_0) || (blk10000035_r0_live && blk10000035_r0_take_0)) || (blk10000036_r0_live && blk10000036_r0_take_0)) || (blk10000037_r0_live && blk10000037_r0_take_1)) || (blk10000048_r0_live && blk10000048_commit[0]));
reg arch_wd_r4379_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000034_r0_live && (blk10000034_r0_take_0)) || (blk10000035_r0_live && (blk10000035_r0_take_0)) || (blk10000036_r0_live && (blk10000036_r0_take_0)) || (blk10000037_r0_live && (blk10000037_r0_take_1))): arch_wd_r4379_c0 = (1'd0);
        ((blk10000048_r0_live && (blk10000048_commit[0]))): arch_wd_r4379_c0 = (1'd1);
        default: arch_wd_r4379_c0 = 'bx;
    endcase
end
wire arch_r4384_c0_we = (blk10000052_r0_live && blk10000052_commit[0]);
wire arch_r4390_c0_we = (blk10000049_r0_live || (blk10000050_r0_live && blk10000050_r0_take_2));
reg arch_wd_r4390_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000049_r0_live && (blk10000049_r0_live))): arch_wd_r4390_c0 = (arch_r4379);
        ((blk10000050_r0_live && (blk10000050_r0_take_2))): arch_wd_r4390_c0 = (1'd0);
        default: arch_wd_r4390_c0 = 'bx;
    endcase
end
wire arch_r4396_c0_we = ((blk10000055_r0_live && blk10000055_r0_take_0) || blk10000056_r0_live);
reg [5:0] arch_wd_r4396_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000055_r0_live && (blk10000055_r0_take_0))): arch_wd_r4396_c0 = (6'd48);
        ((blk10000056_r0_live && (blk10000056_r0_live))): arch_wd_r4396_c0 = (direct_out_b10000056_c0_s1_use_e0_exclude_c0_s1);
        default: arch_wd_r4396_c0 = 'bx;
    endcase
end
wire arch_r4397_c0_we = (blk10000060_r0_live && blk10000060_commit[0]);
wire arch_r4424_c0_we = (blk10000062_r0_live && blk10000062_commit[0]);
wire arch_r4425_c0_we = (blk10000062_r0_live && blk10000062_commit[0]);
wire arch_r4427_c0_we = ((((((blk10000068_r0_live && blk10000068_r0_take_0) || (blk10000069_r0_live && blk10000069_r0_take_0)) || (((blk10000070_r0_live && blk10000070_r0_take_1) || (blk10000073_r0_live && blk10000073_r0_take_1)) || blk10000080_r0_live)) || (blk10000071_r0_live && blk10000071_r0_take_0)) || (blk10000072_r0_live && blk10000072_r0_take_0)) || blk10000077_r0_live);
reg [31:0] arch_wd_r4427_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000068_r0_live && (blk10000068_r0_take_0))): arch_wd_r4427_c0 = (arch_r4421);
        ((blk10000069_r0_live && (blk10000069_r0_take_0))): arch_wd_r4427_c0 = (arch_r4419);
        ((blk10000070_r0_live && (blk10000070_r0_take_1)) || (blk10000073_r0_live && (blk10000073_r0_take_1)) || (blk10000080_r0_live && (blk10000080_r0_live))): arch_wd_r4427_c0 = (32'sd0);
        ((blk10000071_r0_live && (blk10000071_r0_take_0))): arch_wd_r4427_c0 = (arch_r4415);
        ((blk10000072_r0_live && (blk10000072_r0_take_0))): arch_wd_r4427_c0 = (arch_r4413);
        ((blk10000077_r0_live && (blk10000077_r0_live))): arch_wd_r4427_c0 = (arch_r4417);
        default: arch_wd_r4427_c0 = 'bx;
    endcase
end
wire arch_r4428_c0_we = (((((((blk10000068_r0_live && blk10000068_r0_take_0) || (blk10000069_r0_live && blk10000069_r0_take_0)) || ((blk10000070_r0_live && blk10000070_r0_take_1) || (blk10000073_r0_live && blk10000073_r0_take_1))) || (blk10000071_r0_live && blk10000071_r0_take_0)) || (blk10000072_r0_live && blk10000072_r0_take_0)) || blk10000077_r0_live) || blk10000080_r0_live);
wire [2:0] arch_wsel_0;
assign arch_wsel_0[0] = ((blk10000069_r0_live && (blk10000069_r0_take_0))) || ((blk10000071_r0_live && (blk10000071_r0_take_0))) || ((blk10000077_r0_live && (blk10000077_r0_live)));
assign arch_wsel_0[1] = ((blk10000070_r0_live && (blk10000070_r0_take_1)) || (blk10000073_r0_live && (blk10000073_r0_take_1))) || ((blk10000071_r0_live && (blk10000071_r0_take_0))) || ((blk10000080_r0_live && (blk10000080_r0_live)));
assign arch_wsel_0[2] = ((blk10000072_r0_live && (blk10000072_r0_take_0))) || ((blk10000077_r0_live && (blk10000077_r0_live))) || ((blk10000080_r0_live && (blk10000080_r0_live)));
reg [31:0] arch_wd_r4428_c0;
always @* begin
    case (arch_wsel_0)
        3'd0: arch_wd_r4428_c0 = (arch_r4422);
        3'd1: arch_wd_r4428_c0 = (arch_r4420);
        3'd2: arch_wd_r4428_c0 = (32'sd0);
        3'd3: arch_wd_r4428_c0 = (arch_r4416);
        3'd4: arch_wd_r4428_c0 = (arch_r4414);
        3'd5: arch_wd_r4428_c0 = (arch_r4418);
        3'd6: arch_wd_r4428_c0 = (arch_r4412);
        default: arch_wd_r4428_c0 = 'bx;
    endcase
end
wire arch_r4429_c0_we = (((((((blk10000068_r0_live && blk10000068_r0_take_0) || (blk10000069_r0_live && blk10000069_r0_take_0)) || ((blk10000070_r0_live && blk10000070_r0_take_1) || (blk10000073_r0_live && blk10000073_r0_take_1))) || (blk10000071_r0_live && blk10000071_r0_take_0)) || (blk10000072_r0_live && blk10000072_r0_take_0)) || blk10000077_r0_live) || blk10000080_r0_live);
reg [31:0] arch_wd_r4429_c0;
always @* begin
    case (arch_wsel_0)
        3'd0: arch_wd_r4429_c0 = (arch_r4423);
        3'd1: arch_wd_r4429_c0 = (arch_r4421);
        3'd2: arch_wd_r4429_c0 = (32'sd0);
        3'd3: arch_wd_r4429_c0 = (arch_r4417);
        3'd4: arch_wd_r4429_c0 = (arch_r4415);
        3'd5: arch_wd_r4429_c0 = (arch_r4419);
        3'd6: arch_wd_r4429_c0 = (arch_r4413);
        default: arch_wd_r4429_c0 = 'bx;
    endcase
end
wire arch_r4434_c0_we = (blk10000083_r0_live && blk10000083_commit[0]);
wire arch_r4449_c0_we = (blk10000089_r0_live && blk10000089_commit[0]);
wire arch_r4452_c0_we = (blk10000092_r0_live || ((blk10000093_r0_live && blk10000093_r0_take_0) || (blk10000093_r0_live && blk10000093_r0_take_2)));
reg arch_wd_r4452_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000092_r0_live && (blk10000092_r0_live))): arch_wd_r4452_c0 = (direct_out_b10000092_c0_s0_use_e0_exclude_c0_s0);
        ((blk10000093_r0_live && (blk10000093_r0_take_0)) || (blk10000093_r0_live && (blk10000093_r0_take_2))): arch_wd_r4452_c0 = (1'd0);
        default: arch_wd_r4452_c0 = 'bx;
    endcase
end
wire arch_r4453_c0_we = ((blk10000092_r0_live || (blk10000093_r0_live && blk10000093_r0_take_0)) || (blk10000093_r0_live && blk10000093_r0_take_2));
reg [1:0] arch_wd_r4453_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000092_r0_live && (blk10000092_r0_live))): arch_wd_r4453_c0 = (direct_out_b10000092_c0_s1_use_e0_exclude_c0_s1);
        ((blk10000093_r0_live && (blk10000093_r0_take_0))): arch_wd_r4453_c0 = (2'd2);
        ((blk10000093_r0_live && (blk10000093_r0_take_2))): arch_wd_r4453_c0 = (2'd1);
        default: arch_wd_r4453_c0 = 'bx;
    endcase
end
wire arch_r4462_c0_we = (((blk10000101_r0_live && blk10000101_r0_take_0) || (blk10000104_r0_live && blk10000104_r0_take_1)) || (blk10000106_r0_live && blk10000106_r0_take_1));
reg [5:0] arch_wd_r4462_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000101_r0_live && (blk10000101_r0_take_0))): arch_wd_r4462_c0 = (6'd48);
        ((blk10000104_r0_live && (blk10000104_r0_take_1))): arch_wd_r4462_c0 = (6'd43);
        ((blk10000106_r0_live && (blk10000106_r0_take_1))): arch_wd_r4462_c0 = (6'd28);
        default: arch_wd_r4462_c0 = 'bx;
    endcase
end
wire arch_r4463_c0_we = ((blk10000093_r0_live && blk10000093_r0_take_1) || (blk10000099_r0_live && blk10000099_commit[0]));
reg arch_wd_r4463_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000093_r0_live && (blk10000093_r0_take_1))): arch_wd_r4463_c0 = (1'd1);
        ((blk10000099_r0_live && (blk10000099_commit[0]))): arch_wd_r4463_c0 = (direct_out_b10000099_c0_s1_use_e0_exclude_c0_s1);
        default: arch_wd_r4463_c0 = 'bx;
    endcase
end
wire arch_r4465_c0_we = (blk10000108_r0_live && blk10000108_commit[0]);
wire arch_r4468_c0_we = (((blk10000089_r0_live && blk10000089_r0_take_0) || ((blk10000090_r0_live && blk10000090_r0_take_1) || (blk10000093_r0_live && blk10000093_r0_take_1))) || blk10000098_r0_live);
reg arch_wd_r4468_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000089_r0_live && (blk10000089_r0_take_0))): arch_wd_r4468_c0 = (1'd1);
        ((blk10000090_r0_live && (blk10000090_r0_take_1)) || (blk10000093_r0_live && (blk10000093_r0_take_1))): arch_wd_r4468_c0 = (1'd1);
        ((blk10000098_r0_live && (blk10000098_r0_live))): arch_wd_r4468_c0 = (direct_out_b10000098_c0_s7_use_e0_exclude_c0_s7);
        default: arch_wd_r4468_c0 = 'bx;
    endcase
end
wire arch_r4469_c0_we = ((((((blk10000099_r0_live && blk10000099_r0_take_1) || (blk10000101_r0_live && blk10000101_r0_take_1)) || (blk10000104_r0_live && blk10000104_r0_take_0)) || (blk10000106_r0_live && blk10000106_r0_take_0)) || (blk10000102_r0_live && blk10000102_r0_take_1)) || (blk10000108_r0_live && blk10000108_r0_take_2));
reg arch_wd_r4469_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000099_r0_live && (blk10000099_r0_take_1)) || (blk10000101_r0_live && (blk10000101_r0_take_1)) || (blk10000104_r0_live && (blk10000104_r0_take_0)) || (blk10000106_r0_live && (blk10000106_r0_take_0))): arch_wd_r4469_c0 = (1'd0);
        ((blk10000102_r0_live && (blk10000102_r0_take_1))): arch_wd_r4469_c0 = (1'd0);
        ((blk10000108_r0_live && (blk10000108_r0_take_2))): arch_wd_r4469_c0 = (1'd1);
        default: arch_wd_r4469_c0 = 'bx;
    endcase
end
wire arch_r4472_c0_we = ((blk10000111_r0_live && blk10000111_r0_take_0) || blk10000112_r0_live);
reg [5:0] arch_wd_r4472_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000111_r0_live && (blk10000111_r0_take_0))): arch_wd_r4472_c0 = (6'd48);
        ((blk10000112_r0_live && (blk10000112_r0_live))): arch_wd_r4472_c0 = (direct_out_b10000112_c0_s1_use_e0_exclude_c0_s1);
        default: arch_wd_r4472_c0 = 'bx;
    endcase
end
wire arch_r4473_c0_we = (blk10000116_r0_live && blk10000116_commit[0]);
wire arch_r4474_c0_we = (blk10000116_r0_live && blk10000116_commit[0]);
wire arch_r4475_c0_we = (blk10000116_r0_live && blk10000116_commit[0]);
wire arch_r4476_c0_we = (blk10000116_r0_live && blk10000116_commit[0]);
wire arch_r4477_c0_we = (blk10000117_r0_live && blk10000117_commit[0]);
wire arch_r4481_c0_we = (((((blk10000116_r0_live && blk10000116_r0_take_0) || (blk10000117_r0_live && blk10000117_r0_take_0)) || (blk10000119_r0_live && blk10000119_r0_take_0)) || (blk10000120_r0_live && blk10000120_r0_take_1)) || (blk10000136_r0_live && blk10000136_commit[0]));
reg [11:0] arch_wd_r4481_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000116_r0_live && (blk10000116_r0_take_0)) || (blk10000117_r0_live && (blk10000117_r0_take_0)) || (blk10000119_r0_live && (blk10000119_r0_take_0)) || (blk10000120_r0_live && (blk10000120_r0_take_1))): arch_wd_r4481_c0 = (arch_r4332);
        ((blk10000136_r0_live && (blk10000136_commit[0]))): arch_wd_r4481_c0 = (direct_out_b10000136_c0_s6_use_e0_exclude_c0_s6);
        default: arch_wd_r4481_c0 = 'bx;
    endcase
end
wire arch_r4483_c0_we = (((((blk10000116_r0_live && blk10000116_r0_take_0) || (blk10000117_r0_live && blk10000117_r0_take_0)) || (blk10000119_r0_live && blk10000119_r0_take_0)) || (blk10000120_r0_live && blk10000120_r0_take_1)) || (blk10000136_r0_live && blk10000136_commit[0]));
reg [4:0] arch_wd_r4483_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000116_r0_live && (blk10000116_r0_take_0)) || (blk10000117_r0_live && (blk10000117_r0_take_0)) || (blk10000119_r0_live && (blk10000119_r0_take_0)) || (blk10000120_r0_live && (blk10000120_r0_take_1))): arch_wd_r4483_c0 = (arch_r4334);
        ((blk10000136_r0_live && (blk10000136_commit[0]))): arch_wd_r4483_c0 = (direct_out_b10000136_c0_s5_use_e0_exclude_c0_s5);
        default: arch_wd_r4483_c0 = 'bx;
    endcase
end
wire arch_r4485_c0_we = (blk10000122_r0_live && blk10000122_commit[0]);
wire arch_r4490_c0_we = (blk10000128_r0_live && blk10000128_commit[0]);
wire arch_r4496_c0_we = ((((((blk10000121_r0_live && blk10000121_r0_take_0) || (blk10000122_r0_live && blk10000122_r0_take_0)) || (blk10000124_r0_live && blk10000124_r0_take_0)) || (blk10000124_r0_live && blk10000124_r0_take_1)) || blk10000127_r0_live) || (blk10000128_r0_live && blk10000128_commit[0]));
reg [11:0] arch_wd_r4496_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000121_r0_live && (blk10000121_r0_take_0)) || (blk10000122_r0_live && (blk10000122_r0_take_0)) || (blk10000124_r0_live && (blk10000124_r0_take_0)) || (blk10000124_r0_live && (blk10000124_r0_take_1))): arch_wd_r4496_c0 = (arch_r4481);
        ((blk10000127_r0_live && (blk10000127_r0_live))): arch_wd_r4496_c0 = (direct_out_b10000127_c0_s1_use_e0_exclude_c0_s1);
        ((blk10000128_r0_live && (blk10000128_commit[0]))): arch_wd_r4496_c0 = (direct_out_b10000128_c0_s2_use_e0_exclude_c0_s2);
        default: arch_wd_r4496_c0 = 'bx;
    endcase
end
wire arch_r4498_c0_we = (((((blk10000121_r0_live && blk10000121_r0_take_0) || (blk10000122_r0_live && blk10000122_r0_take_0)) || (blk10000124_r0_live && blk10000124_r0_take_0)) || (blk10000124_r0_live && blk10000124_r0_take_1)) || (blk10000126_r0_live && blk10000126_commit[0]));
reg [4:0] arch_wd_r4498_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000121_r0_live && (blk10000121_r0_take_0)) || (blk10000122_r0_live && (blk10000122_r0_take_0)) || (blk10000124_r0_live && (blk10000124_r0_take_0)) || (blk10000124_r0_live && (blk10000124_r0_take_1))): arch_wd_r4498_c0 = (arch_r4483);
        ((blk10000126_r0_live && (blk10000126_commit[0]))): arch_wd_r4498_c0 = (direct_out_b10000126_c0_s5_use_e0_exclude_c0_s5);
        default: arch_wd_r4498_c0 = 'bx;
    endcase
end
wire arch_r4499_c0_we = ((((blk10000116_r0_live && blk10000116_r0_take_0) || (((blk10000117_r0_live && blk10000117_r0_take_0) || (blk10000119_r0_live && blk10000119_r0_take_0)) || (blk10000120_r0_live && blk10000120_r0_take_1))) || (blk10000128_r0_live && blk10000128_r0_c2_active)) || (blk10000136_r0_live && blk10000136_r0_c2_active));
reg [1:0] arch_wd_r4499_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000116_r0_live && (blk10000116_r0_take_0))): arch_wd_r4499_c0 = (2'd2);
        ((blk10000117_r0_live && (blk10000117_r0_take_0)) || (blk10000119_r0_live && (blk10000119_r0_take_0)) || (blk10000120_r0_live && (blk10000120_r0_take_1))): arch_wd_r4499_c0 = (2'd2);
        ((blk10000128_r0_live && (blk10000128_r0_c2_active))): arch_wd_r4499_c0 = ({{1{1'b0}}, arch_r4490});
        ((blk10000136_r0_live && (blk10000136_r0_c2_active))): arch_wd_r4499_c0 = ({{1{1'b0}}, arch_r4508});
        default: arch_wd_r4499_c0 = 'bx;
    endcase
end
wire arch_r4508_c0_we = (blk10000136_r0_live && blk10000136_commit[0]);
wire arch_r4513_c0_we = ((blk10000132_r0_live || (blk10000133_r0_live && blk10000133_commit[0])) || (blk10000134_r0_live && blk10000134_r0_take_1));
reg arch_wd_r4513_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000132_r0_live && (blk10000132_r0_live))): arch_wd_r4513_c0 = (direct_out_b10000132_c0_s2_use_e0_exclude_c0_s2);
        ((blk10000133_r0_live && (blk10000133_commit[0]))): arch_wd_r4513_c0 = (direct_out_b10000133_c0_s4_use_e0_exclude_c0_s4);
        ((blk10000134_r0_live && (blk10000134_r0_take_1))): arch_wd_r4513_c0 = (direct_out_b10000134_c0_s2_use_e0_exclude_c0_s2);
        default: arch_wd_r4513_c0 = 'bx;
    endcase
end
wire arch_r4520_c0_we = (blk10000137_r0_live && blk10000137_commit[0]);
wire arch_r4522_c0_we = (blk10000139_r0_live && blk10000139_commit[0]);
wire arch_r4523_c0_we = (((blk10000142_r0_live && blk10000142_r0_take_0) || (blk10000145_r0_live && blk10000145_r0_take_0)) || (blk10000150_r0_live && blk10000150_r0_take_0));
reg [5:0] arch_wd_r4523_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000142_r0_live && (blk10000142_r0_take_0))): arch_wd_r4523_c0 = (6'd48);
        ((blk10000145_r0_live && (blk10000145_r0_take_0))): arch_wd_r4523_c0 = (6'd43);
        ((blk10000150_r0_live && (blk10000150_r0_take_0))): arch_wd_r4523_c0 = (6'd28);
        default: arch_wd_r4523_c0 = 'bx;
    endcase
end
wire arch_r4525_c0_we = (((((((blk10000139_r0_live && blk10000139_r0_take_3) || (blk10000142_r0_live && blk10000142_r0_take_1)) || (blk10000145_r0_live && blk10000145_r0_take_1)) || (blk10000145_r0_live && blk10000145_r0_take_2)) || (blk10000150_r0_live && blk10000150_r0_take_1)) || (blk10000153_r0_live && blk10000153_r0_take_0)) || blk10000154_r0_live);
reg arch_wd_r4525_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000139_r0_live && (blk10000139_r0_take_3)) || (blk10000142_r0_live && (blk10000142_r0_take_1)) || (blk10000145_r0_live && (blk10000145_r0_take_1)) || (blk10000145_r0_live && (blk10000145_r0_take_2)) || (blk10000150_r0_live && (blk10000150_r0_take_1))): arch_wd_r4525_c0 = (1'd0);
        ((blk10000153_r0_live && (blk10000153_r0_take_0))): arch_wd_r4525_c0 = (1'd1);
        ((blk10000154_r0_live && (blk10000154_r0_live))): arch_wd_r4525_c0 = (1'd0);
        default: arch_wd_r4525_c0 = 'bx;
    endcase
end
wire arch_r4528_c0_we = (((((((blk10000139_r0_live && blk10000139_r0_take_3) || (blk10000142_r0_live && blk10000142_r0_take_1)) || (blk10000145_r0_live && blk10000145_r0_take_2)) || (blk10000153_r0_live && blk10000153_r0_take_0)) || blk10000154_r0_live) || (blk10000145_r0_live && blk10000145_r0_take_1)) || (blk10000150_r0_live && blk10000150_r0_take_1));
reg [4:0] arch_wd_r4528_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000139_r0_live && (blk10000139_r0_take_3)) || (blk10000142_r0_live && (blk10000142_r0_take_1)) || (blk10000145_r0_live && (blk10000145_r0_take_2)) || (blk10000153_r0_live && (blk10000153_r0_take_0)) || (blk10000154_r0_live && (blk10000154_r0_live))): arch_wd_r4528_c0 = (arch_r4514);
        ((blk10000145_r0_live && (blk10000145_r0_take_1))): arch_wd_r4528_c0 = (5'd14);
        ((blk10000150_r0_live && (blk10000150_r0_take_1))): arch_wd_r4528_c0 = (5'd9);
        default: arch_wd_r4528_c0 = 'bx;
    endcase
end
wire arch_r4529_c0_we = (((blk10000139_r0_live && blk10000139_r0_take_3) || (((((blk10000142_r0_live && blk10000142_r0_take_1) || (blk10000145_r0_live && blk10000145_r0_take_1)) || (blk10000145_r0_live && blk10000145_r0_take_2)) || (blk10000150_r0_live && blk10000150_r0_take_1)) || blk10000154_r0_live)) || (blk10000153_r0_live && blk10000153_r0_take_0));
reg [2:0] arch_wd_r4529_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000139_r0_live && (blk10000139_r0_take_3))): arch_wd_r4529_c0 = (3'd6);
        ((blk10000142_r0_live && (blk10000142_r0_take_1)) || (blk10000145_r0_live && (blk10000145_r0_take_1)) || (blk10000145_r0_live && (blk10000145_r0_take_2)) || (blk10000150_r0_live && (blk10000150_r0_take_1)) || (blk10000154_r0_live && (blk10000154_r0_live))): arch_wd_r4529_c0 = (3'd6);
        ((blk10000153_r0_live && (blk10000153_r0_take_0))): arch_wd_r4529_c0 = (3'd5);
        default: arch_wd_r4529_c0 = 'bx;
    endcase
end
wire arch_r4530_c0_we = (((((((blk10000139_r0_live && blk10000139_r0_take_3) || (blk10000142_r0_live && blk10000142_r0_take_1)) || (blk10000145_r0_live && blk10000145_r0_take_1)) || (blk10000145_r0_live && blk10000145_r0_take_2)) || (blk10000150_r0_live && blk10000150_r0_take_1)) || (blk10000153_r0_live && blk10000153_r0_take_0)) || blk10000154_r0_live);
reg arch_wd_r4530_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000139_r0_live && (blk10000139_r0_take_3)) || (blk10000142_r0_live && (blk10000142_r0_take_1)) || (blk10000145_r0_live && (blk10000145_r0_take_1)) || (blk10000145_r0_live && (blk10000145_r0_take_2)) || (blk10000150_r0_live && (blk10000150_r0_take_1)) || (blk10000153_r0_live && (blk10000153_r0_take_0))): arch_wd_r4530_c0 = (1'd0);
        ((blk10000154_r0_live && (blk10000154_r0_live))): arch_wd_r4530_c0 = (1'd1);
        default: arch_wd_r4530_c0 = 'bx;
    endcase
end
wire arch_r4531_c0_we = (((((((blk10000139_r0_live && blk10000139_r0_take_3) || (blk10000142_r0_live && blk10000142_r0_take_1)) || (blk10000145_r0_live && blk10000145_r0_take_1)) || (blk10000145_r0_live && blk10000145_r0_take_2)) || (blk10000150_r0_live && blk10000150_r0_take_1)) || (blk10000153_r0_live && blk10000153_r0_take_0)) || blk10000154_r0_live);
reg [4:0] arch_wd_r4531_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000139_r0_live && (blk10000139_r0_take_3)) || (blk10000142_r0_live && (blk10000142_r0_take_1)) || (blk10000145_r0_live && (blk10000145_r0_take_1)) || (blk10000145_r0_live && (blk10000145_r0_take_2)) || (blk10000150_r0_live && (blk10000150_r0_take_1))): arch_wd_r4531_c0 = (5'd0);
        ((blk10000153_r0_live && (blk10000153_r0_take_0))): arch_wd_r4531_c0 = (5'd16);
        ((blk10000154_r0_live && (blk10000154_r0_live))): arch_wd_r4531_c0 = (5'd0);
        default: arch_wd_r4531_c0 = 'bx;
    endcase
end
wire arch_r4539_c0_we = (blk10000160_r0_live && blk10000160_commit[1]);
wire arch_r4540_c0_we = (blk10000160_r0_live && blk10000160_commit[1]);
wire arch_r4542_c0_we = ((blk10000160_r0_live && blk10000160_commit[0]) || blk10000161_r0_live);
reg arch_wd_r4542_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk10000160_r0_live && (blk10000160_commit[0]))): arch_wd_r4542_c0 = (1'd1);
        ((blk10000161_r0_live && (blk10000161_r0_live))): arch_wd_r4542_c0 = (direct_out_b10000161_c0_s14_use_e0_exclude_c0_s14);
        default: arch_wd_r4542_c0 = 'bx;
    endcase
end
wire arch_r4544_c0_we = (blk10000164_r0_live && blk10000164_commit[0]);
wire arch_r4579_c0_we = (blk10000168_r0_live && blk10000168_commit[0]);
wire arch_r4581_c0_we = (blk10000168_r0_live && blk10000168_commit[0]);
wire arch_r4582_c0_we = (blk10000168_r0_live && blk10000168_commit[0]);
wire arch_r4615_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4616_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4617_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4618_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4619_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4620_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4621_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4622_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4623_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4624_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4625_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4626_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4627_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4628_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4629_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4630_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4631_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4632_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4633_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4634_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4635_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4636_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4637_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4638_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4639_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4640_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4641_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r4658_c0_we = (blk10000029_r0_live && blk10000029_commit[0]);
wire arch_r4687_c0_we = (blk10000035_r0_live && blk10000035_commit[0]);
wire arch_r4693_c0_we = (blk10000033_r0_live && blk10000033_commit[0]);
wire arch_r4731_c0_we = (blk10000053_r0_live && blk10000053_commit[0]);
wire arch_r4949_c0_we = (blk10000139_r0_live && blk10000139_commit[0]);
wire arch_r5025_c0_we = (blk10000053_r0_live && blk10000053_commit[0]);
wire arch_r5155_c0_we = (blk10000067_r0_live && blk10000067_commit[0]);
wire arch_r5160_c0_we = (blk10000071_r0_live && blk10000071_commit[0]);
wire arch_r5169_c0_we = (blk10000068_r0_live && blk10000068_commit[0]);
wire arch_r5245_c0_we = (blk10000083_r0_live && blk10000083_commit[0]);
wire arch_r5251_c0_we = (blk10000084_r0_live && blk10000084_commit[0]);
wire arch_r5406_c0_we = (blk10000040_r0_live && blk10000040_commit[0]);
wire arch_r5416_c0_we = (blk10000040_r0_live && blk10000040_commit[0]);
wire arch_r5664_c0_we = (blk10000170_r0_live && blk10000170_commit[0]);
wire arch_r5670_c0_we = (blk10000025_r0_live && blk10000025_commit[0]);
wire arch_r5673_c0_we = (blk10000025_r0_live && blk10000025_commit[0]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!scope_reset_n_q) begin
        arch_r4108 <= 0;
        arch_r4239 <= 0;
        arch_r4240 <= 0;
        arch_r4241 <= 0;
        arch_r4242 <= 0;
        arch_r4243 <= 0;
        arch_r4244 <= 0;
        arch_r4245 <= 0;
        arch_r4246 <= 30'h1;
        arch_r4247 <= 3'h2;
        arch_r4248 <= 0;
        arch_r4249 <= 0;
        arch_r4250 <= 5'h10;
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
        arch_r4262 <= 0;
        arch_r4263 <= 0;
        arch_r4264 <= 0;
        arch_r4265 <= 0;
        arch_r4266 <= 0;
        arch_r4267 <= 0;
        arch_r4268 <= 0;
        arch_r4269 <= 0;
        arch_r4270 <= 0;
        arch_r4271 <= 0;
        arch_r4272 <= 0;
        arch_r4273 <= 0;
        arch_r4274 <= 0;
        arch_r4275 <= 0;
        arch_r4276 <= 0;
        arch_r4277 <= 0;
        arch_r4278 <= 0;
        arch_r4279 <= 0;
        arch_r4280 <= 0;
        arch_r4281 <= 0;
        arch_r4282 <= 0;
        arch_r4283 <= 0;
        arch_r4284 <= 0;
        arch_r4285 <= 0;
        arch_r4286 <= 0;
        arch_r4287 <= 0;
        arch_r4288 <= 0;
        arch_r4289 <= 0;
        arch_r4290 <= 0;
        arch_r4291 <= 0;
        arch_r4292 <= 0;
        arch_r4293 <= 0;
        arch_r4294 <= 0;
        arch_r4295 <= 0;
        arch_r4296 <= 5'h10;
        arch_r4297 <= 0;
        arch_r4298 <= 0;
        arch_r4299 <= 0;
        arch_r4300 <= 0;
        arch_r4301 <= 0;
        arch_r4302 <= 0;
        arch_r4303 <= 0;
        arch_r4304 <= 0;
        arch_r4305 <= 0;
        arch_r4306 <= 0;
        arch_r4307 <= 0;
        arch_r4308 <= 0;
        arch_r4309 <= 0;
        arch_r4310 <= 0;
        arch_r4311 <= 0;
        arch_r4312 <= 0;
        arch_r4313 <= 0;
        arch_r4314 <= 0;
        arch_r4315 <= 0;
        arch_r4316 <= 0;
        arch_r4317 <= 0;
        arch_r4318 <= 0;
        arch_r4319 <= 0;
        arch_r4320 <= 0;
        arch_r4321 <= 0;
        arch_r4322 <= 0;
        arch_r4323 <= 0;
        arch_r4324 <= 0;
        arch_r4325 <= 0;
        arch_r4326 <= 0;
        arch_r4327 <= 0;
        arch_r4328 <= 0;
        arch_r4329 <= 0;
        arch_r4330 <= 0;
        arch_r4331 <= 0;
        arch_r4332 <= 0;
        arch_r4333 <= 0;
        arch_r4334 <= 0;
        arch_r4354 <= 0;
        arch_r4355 <= 0;
        arch_r4357 <= 0;
        arch_r4362 <= 0;
        arch_r4379 <= 0;
        arch_r4390 <= 0;
        arch_r4396 <= 0;
        arch_r4427 <= 0;
        arch_r4428 <= 0;
        arch_r4429 <= 0;
        arch_r4452 <= 0;
        arch_r4453 <= 0;
        arch_r4462 <= 0;
        arch_r4463 <= 0;
        arch_r4468 <= 0;
        arch_r4469 <= 0;
        arch_r4472 <= 0;
        arch_r4481 <= 0;
        arch_r4483 <= 0;
        arch_r4496 <= 0;
        arch_r4498 <= 0;
        arch_r4499 <= 0;
        arch_r4513 <= 0;
        arch_r4523 <= 0;
        arch_r4525 <= 0;
        arch_r4528 <= 0;
        arch_r4529 <= 0;
        arch_r4530 <= 0;
        arch_r4531 <= 0;
        arch_r4542 <= 0;
    end else begin
        if (blk10000002_r0_live) begin
        end
        if (blk10000004_r0_live) begin
        end
        if (blk10000008_r0_live) begin
        end
        if (blk10000011_r0_live) begin
        end
        if (blk10000015_r0_live) begin
        end
        if (blk10000022_r0_live) begin
        end
        if (blk10000023_r0_live) begin
        end
        if (blk10000024_r0_live) begin
        end
        if (blk10000025_r0_live) begin
        end
        if (blk10000026_r0_live) begin
        end
        if (blk10000027_r0_live) begin
        end
        if (blk10000028_r0_live) begin
        end
        if (blk10000029_r0_live) begin
        end
        if (blk10000031_r0_live) begin
        end
        if (blk10000032_r0_live) begin
        end
        if (blk10000033_r0_live) begin
        end
        if (blk10000034_r0_live) begin
        end
        if (blk10000035_r0_live) begin
        end
        if (blk10000036_r0_live) begin
        end
        if (blk10000037_r0_live) begin
        end
        if (blk10000039_r0_live) begin
        end
        if (blk10000040_r0_live) begin
        end
        if (blk10000041_r0_live) begin
        end
        if (blk10000043_r0_live) begin
        end
        if (blk10000045_r0_live) begin
        end
        if (blk10000046_r0_live) begin
        end
        if (blk10000047_r0_live) begin
        end
        if (blk10000048_r0_live) begin
        end
        if (blk10000049_r0_live) begin
        end
        if (blk10000050_r0_live) begin
        end
        if (blk10000052_r0_live) begin
        end
        if (blk10000053_r0_live) begin
        end
        if (blk10000054_r0_live) begin
        end
        if (blk10000055_r0_live) begin
        end
        if (blk10000056_r0_live) begin
        end
        if (blk10000058_r0_live) begin
        end
        if (blk10000059_r0_live) begin
        end
        if (blk10000060_r0_live) begin
        end
        if (blk10000061_r0_live) begin
        end
        if (blk10000062_r0_live) begin
        end
        if (blk10000063_r0_live) begin
        end
        if (blk10000064_r0_live) begin
        end
        if (blk10000066_r0_live) begin
        end
        if (blk10000067_r0_live) begin
        end
        if (blk10000068_r0_live) begin
        end
        if (blk10000069_r0_live) begin
        end
        if (blk10000070_r0_live) begin
        end
        if (blk10000071_r0_live) begin
        end
        if (blk10000072_r0_live) begin
        end
        if (blk10000073_r0_live) begin
        end
        if (blk10000075_r0_live) begin
        end
        if (blk10000077_r0_live) begin
        end
        if (blk10000080_r0_live) begin
        end
        if (blk10000081_r0_live) begin
        end
        if (blk10000083_r0_live) begin
        end
        if (blk10000084_r0_live) begin
        end
        if (blk10000086_r0_live) begin
        end
        if (blk10000087_r0_live) begin
        end
        if (blk10000088_r0_live) begin
        end
        if (blk10000089_r0_live) begin
        end
        if (blk10000090_r0_live) begin
        end
        if (blk10000092_r0_live) begin
        end
        if (blk10000093_r0_live) begin
        end
        if (blk10000098_r0_live) begin
        end
        if (blk10000099_r0_live) begin
        end
        if (blk10000101_r0_live) begin
        end
        if (blk10000102_r0_live) begin
        end
        if (blk10000104_r0_live) begin
        end
        if (blk10000106_r0_live) begin
        end
        if (blk10000108_r0_live) begin
        end
        if (blk10000109_r0_live) begin
        end
        if (blk10000111_r0_live) begin
        end
        if (blk10000112_r0_live) begin
        end
        if (blk10000114_r0_live) begin
        end
        if (blk10000115_r0_live) begin
        end
        if (blk10000116_r0_live) begin
        end
        if (blk10000117_r0_live) begin
        end
        if (blk10000118_r0_live) begin
        end
        if (blk10000119_r0_live) begin
        end
        if (blk10000120_r0_live) begin
        end
        if (blk10000121_r0_live) begin
        end
        if (blk10000122_r0_live) begin
        end
        if (blk10000123_r0_live) begin
        end
        if (blk10000124_r0_live) begin
        end
        if (blk10000126_r0_live) begin
        end
        if (blk10000127_r0_live) begin
        end
        if (blk10000128_r0_live) begin
        end
        if (blk10000129_r0_live) begin
        end
        if (blk10000130_r0_live) begin
        end
        if (blk10000131_r0_live) begin
        end
        if (blk10000132_r0_live) begin
        end
        if (blk10000133_r0_live) begin
        end
        if (blk10000134_r0_live) begin
        end
        if (blk10000136_r0_live) begin
        end
        if (blk10000137_r0_live) begin
        end
        if (blk10000138_r0_live) begin
        end
        if (blk10000139_r0_live) begin
        end
        if (blk10000142_r0_live) begin
        end
        if (blk10000145_r0_live) begin
        end
        if (blk10000150_r0_live) begin
        end
        if (blk10000153_r0_live) begin
        end
        if (blk10000154_r0_live) begin
        end
        if (blk10000156_r0_live) begin
        end
        if (blk10000157_r0_live) begin
        end
        if (blk10000158_r0_live) begin
        end
        if (blk10000159_r0_live) begin
        end
        if (blk10000160_r0_live) begin
        end
        if (blk10000161_r0_live) begin
        end
        if (blk10000162_r0_live) begin
        end
        if (blk10000163_r0_live) begin
        end
        if (blk10000164_r0_live) begin
        end
        if (blk10000165_r0_live) begin
        end
        if (blk10000166_r0_live) begin
        end
        if (blk10000167_r0_live) begin
        end
        if (blk10000168_r0_live) begin
        end
        if (blk10000169_r0_live) begin
        end
        if (blk10000170_r0_live) begin
        end
        if (arch_r4108_c0_we) arch_r4108 <= arch_wd_r4108_c0;
        if (arch_r4239_c0_we) arch_r4239 <= arch_wd_r4239_c0;
        if (arch_r4240_c0_we) arch_r4240 <= arch_wd_r4240_c0;
        if (arch_r4241_c0_we) arch_r4241 <= arch_wd_r4241_c0;
        if (arch_r4242_c0_we) arch_r4242 <= arch_wd_r4242_c0;
        if (blk10000169_r0_live) arch_r4243 <= direct_out_b10000169_c0_s6_use_e0_exclude_c0_s6;
        if (arch_r4244_c0_we) arch_r4244 <= direct_out_b10000160_c1_s1_use_e1_exclude_c1_s1;
        if (arch_r4245_c0_we) arch_r4245 <= arch_wd_r4245_c0;
        if (blk10000046_r0_live) arch_r4246 <= direct_out_b10000046_c0_s0_use_e0_exclude_c0_s0;
        if (arch_r4247_c0_we) arch_r4247 <= arch_wd_r4247_c0;
        if (arch_r4248_c0_we) arch_r4248 <= arch_wd_r4248_c0;
        if (arch_r4249_c0_we) arch_r4249 <= arch_r4515;
        if (arch_r4250_c0_we) arch_r4250 <= arch_wd_r4250_c0;
        if (arch_r4251_c0_we) arch_r4251 <= arch_wd_r4251_c0;
        if (arch_r4252_c0_we) arch_r4252 <= arch_r4517;
        if (arch_r4253_c0_we) arch_r4253 <= arch_r4518;
        if (arch_r4254_c0_we) arch_r4254 <= arch_r4519;
        if (arch_r4255_c0_we) arch_r4255 <= arch_wd_r4255_c0;
        if (arch_r4256_c0_we) arch_r4256 <= arch_wd_r4256_c0;
        if (arch_r4257_c0_we) arch_r4257 <= arch_wd_r4257_c0;
        if (arch_r4258_c0_we) arch_r4258 <= arch_wd_r4258_c0;
        if (arch_r4259_c0_we) arch_r4259 <= arch_wd_r4259_c0;
        if (arch_r4260_c0_we) arch_r4260 <= arch_wd_r4260_c0;
        if (blk10000086_r0_live) arch_r4261 <= direct_out_b10000086_c0_s21_use_e0_exclude_c0_s21;
        if (blk10000086_r0_live) arch_r4262 <= direct_out_b10000086_c0_s29_use_e0_exclude_c0_s29;
        if (arch_r4263_c0_we) arch_r4263 <= arch_wd_r4263_c0;
        if (blk10000086_r0_live) arch_r4264 <= direct_out_b10000086_c0_s33_use_e0_exclude_c0_s33;
        if (blk10000086_r0_live) arch_r4265 <= direct_out_b10000086_c0_s32_use_e0_exclude_c0_s32;
        if (blk10000086_r0_live) arch_r4266 <= arch_wd_r4266_c0;
        if (blk10000086_r0_live) arch_r4267 <= arch_wd_r4267_c0;
        if (blk10000086_r0_live) arch_r4268 <= arch_wd_r4268_c0;
        if (blk10000086_r0_live) arch_r4269 <= arch_wd_r4269_c0;
        if (blk10000086_r0_live) arch_r4270 <= arch_wd_r4270_c0;
        if (arch_r4271_c0_we) arch_r4271 <= arch_wd_r4271_c0;
        if (arch_r4272_c0_we) arch_r4272 <= arch_wd_r4272_c0;
        if (arch_r4273_c0_we) arch_r4273 <= arch_wd_r4273_c0;
        if (arch_r4274_c0_we) arch_r4274 <= arch_wd_r4274_c0;
        if (arch_r4275_c0_we) arch_r4275 <= arch_wd_r4275_c0;
        if (arch_r4276_c0_we) arch_r4276 <= arch_wd_r4276_c0;
        if (arch_r4277_c0_we) arch_r4277 <= arch_wd_r4277_c0;
        if (arch_r4278_c0_we) arch_r4278 <= arch_wd_r4278_c0;
        if (arch_r4279_c0_we) arch_r4279 <= arch_wd_r4279_c0;
        if (arch_r4280_c0_we) arch_r4280 <= arch_wd_r4280_c0;
        if (arch_r4281_c0_we) arch_r4281 <= arch_wd_r4281_c0;
        if (arch_r4282_c0_we) arch_r4282 <= arch_wd_r4282_c0;
        if (arch_r4283_c0_we) arch_r4283 <= arch_wd_r4283_c0;
        if (arch_r4284_c0_we) arch_r4284 <= arch_wd_r4284_c0;
        if (arch_r4285_c0_we) arch_r4285 <= arch_r4393;
        if (arch_r4286_c0_we) arch_r4286 <= direct_out_b10000160_c0_s15_use_e0_exclude_c0_s15;
        if (arch_r4287_c0_we) arch_r4287 <= direct_out_b10000160_c0_s14_use_e0_exclude_c0_s14;
        if (arch_r4288_c0_we) arch_r4288 <= direct_out_b10000160_c0_s6_use_e0_exclude_c0_s6;
        if (arch_r4289_c0_we) arch_r4289 <= direct_out_b10000160_c0_s1_use_e0_exclude_c0_s1;
        if (arch_r4290_c0_we) arch_r4290 <= direct_out_b10000168_c0_s6_use_e0_exclude_c0_s6;
        if (arch_r4291_c0_we) arch_r4291 <= arch_wd_r4291_c0;
        if (arch_r4292_c0_we) arch_r4292 <= arch_r5412;
        if (blk10000046_r0_live) arch_r4293 <= arch_wd_r4293_c0;
        if (blk10000046_r0_live) arch_r4294 <= arch_wd_r4294_c0;
        if (arch_r4295_c0_we) arch_r4295 <= arch_wd_r4295_c0;
        if (arch_r4296_c0_we) arch_r4296 <= arch_wd_r4296_c0;
        if (arch_r4297_c0_we) arch_r4297 <= arch_wd_r4297_c0;
        if (arch_r4298_c0_we) arch_r4298 <= arch_wd_r4298_c0;
        if (arch_r4299_c0_we) arch_r4299 <= arch_wd_r4299_c0;
        if (arch_r4300_c0_we) arch_r4300 <= arch_wd_r4300_c0;
        if (arch_r4301_c0_we) arch_r4301 <= arch_wd_r4301_c0;
        if (arch_r4302_c0_we) arch_r4302 <= arch_wd_r4302_c0;
        if (arch_r4303_c0_we) arch_r4303 <= arch_wd_r4303_c0;
        if (arch_r4304_c0_we) arch_r4304 <= arch_wd_r4304_c0;
        if (arch_r4305_c0_we) arch_r4305 <= arch_wd_r4305_c0;
        if (arch_r4306_c0_we) arch_r4306 <= arch_wd_r4306_c0;
        if (arch_r4307_c0_we) arch_r4307 <= arch_wd_r4307_c0;
        if (arch_r4308_c0_we) arch_r4308 <= arch_wd_r4308_c0;
        if (arch_r4309_c0_we) arch_r4309 <= arch_wd_r4309_c0;
        if (arch_r4310_c0_we) arch_r4310 <= arch_wd_r4310_c0;
        if (arch_r4311_c0_we) arch_r4311 <= arch_wd_r4311_c0;
        if (arch_r4312_c0_we) arch_r4312 <= arch_wd_r4312_c0;
        if (arch_r4313_c0_we) arch_r4313 <= arch_wd_r4313_c0;
        if (arch_r4314_c0_we) arch_r4314 <= arch_wd_r4314_c0;
        if (arch_r4315_c0_we) arch_r4315 <= arch_r4572;
        if (arch_r4316_c0_we) arch_r4316 <= arch_r4573;
        if (arch_r4317_c0_we) arch_r4317 <= arch_r4574;
        if (arch_r4318_c0_we) arch_r4318 <= arch_r4575;
        if (arch_r4319_c0_we) arch_r4319 <= arch_r4576;
        if (arch_w_r4320_c0_0_valid) arch_r4320 <= arch_w_r4320_c0_0_value;
        if (arch_w_r4321_c0_0_valid) arch_r4321 <= arch_w_r4321_c0_0_value;
        if (arch_w_r4322_c0_0_valid) arch_r4322 <= arch_w_r4322_c0_0_value;
        if (arch_w_r4323_c0_0_valid) arch_r4323 <= arch_w_r4323_c0_0_value;
        if (arch_w_r4324_c0_0_valid) arch_r4324 <= arch_w_r4324_c0_0_value;
        if (arch_w_r4325_c0_0_valid) arch_r4325 <= arch_w_r4325_c0_0_value;
        if (arch_w_r4326_c0_0_valid) arch_r4326 <= arch_w_r4326_c0_0_value;
        if (arch_w_r4327_c0_0_valid) arch_r4327 <= arch_w_r4327_c0_0_value;
        if (arch_w_r4328_c0_0_valid) arch_r4328 <= arch_w_r4328_c0_0_value;
        if (arch_r4329_c0_we) arch_r4329 <= arch_wd_r4329_c0;
        if (arch_r4330_c0_we) arch_r4330 <= arch_wd_r4330_c0;
        if (arch_r4331_c0_we) arch_r4331 <= arch_wd_r4331_c0;
        if (arch_r4332_c0_we) arch_r4332 <= arch_wd_r4332_c0;
        if (arch_r4333_c0_we) arch_r4333 <= arch_wd_r4333_c0;
        if (arch_r4334_c0_we) arch_r4334 <= arch_wd_r4334_c0;
        if (arch_w_r4354_c0_0_valid) arch_r4354 <= arch_w_r4354_c0_0_value;
        if (arch_w_r4355_c0_0_valid) arch_r4355 <= arch_w_r4355_c0_0_value;
        if (arch_w_r4357_c0_0_valid) arch_r4357 <= arch_w_r4357_c0_0_value;
        if (arch_r4362_c0_we) arch_r4362 <= arch_wd_r4362_c0;
        if (arch_r4379_c0_we) arch_r4379 <= arch_wd_r4379_c0;
        if (arch_r4390_c0_we) arch_r4390 <= arch_wd_r4390_c0;
        if (arch_r4396_c0_we) arch_r4396 <= arch_wd_r4396_c0;
        if (arch_r4427_c0_we) arch_r4427 <= arch_wd_r4427_c0;
        if (arch_r4428_c0_we) arch_r4428 <= arch_wd_r4428_c0;
        if (arch_r4429_c0_we) arch_r4429 <= arch_wd_r4429_c0;
        if (arch_r4452_c0_we) arch_r4452 <= arch_wd_r4452_c0;
        if (arch_r4453_c0_we) arch_r4453 <= arch_wd_r4453_c0;
        if (arch_r4462_c0_we) arch_r4462 <= arch_wd_r4462_c0;
        if (arch_r4463_c0_we) arch_r4463 <= arch_wd_r4463_c0;
        if (arch_r4468_c0_we) arch_r4468 <= arch_wd_r4468_c0;
        if (arch_r4469_c0_we) arch_r4469 <= arch_wd_r4469_c0;
        if (arch_r4472_c0_we) arch_r4472 <= arch_wd_r4472_c0;
        if (arch_r4481_c0_we) arch_r4481 <= arch_wd_r4481_c0;
        if (arch_r4483_c0_we) arch_r4483 <= arch_wd_r4483_c0;
        if (arch_r4496_c0_we) arch_r4496 <= arch_wd_r4496_c0;
        if (arch_r4498_c0_we) arch_r4498 <= arch_wd_r4498_c0;
        if (arch_r4499_c0_we) arch_r4499 <= arch_wd_r4499_c0;
        if (arch_r4513_c0_we) arch_r4513 <= arch_wd_r4513_c0;
        if (arch_r4523_c0_we) arch_r4523 <= arch_wd_r4523_c0;
        if (arch_r4525_c0_we) arch_r4525 <= arch_wd_r4525_c0;
        if (arch_r4528_c0_we) arch_r4528 <= arch_wd_r4528_c0;
        if (arch_r4529_c0_we) arch_r4529 <= arch_wd_r4529_c0;
        if (arch_r4530_c0_we) arch_r4530 <= arch_wd_r4530_c0;
        if (arch_r4531_c0_we) arch_r4531 <= arch_wd_r4531_c0;
        if (arch_r4542_c0_we) arch_r4542 <= arch_wd_r4542_c0;
        if (blk10000002_r0_take_0) begin
        end
        if (blk10000002_r0_take_1) begin
        end
        if (blk10000004_r0_take_0) begin
        end
        if (blk10000004_r0_take_1) begin
        end
        if (blk10000008_r0_take_0) begin
        end
        if (blk10000008_r0_take_1) begin
        end
        if (blk10000011_r0_take_0) begin
        end
        if (blk10000011_r0_take_1) begin
        end
        if (blk10000015_r0_take_0) begin
        end
        if (blk10000015_r0_take_1) begin
        end
        if (blk10000022_r0_take_0) begin
        end
        if (blk10000022_r0_take_1) begin
        end
        if (blk10000023_r0_take_0) begin
        end
        if (blk10000023_r0_take_1) begin
        end
        if (blk10000024_r0_take_0) begin
        end
        if (blk10000024_r0_take_1) begin
        end
        if (blk10000025_r0_live) begin
        end
        if (blk10000026_r0_live) begin
        end
        if (blk10000027_r0_live) begin
        end
        if (blk10000028_r0_live) begin
        end
        if (blk10000029_r0_take_0) begin
        end
        if (blk10000029_r0_take_1) begin
        end
        if (blk10000029_r0_take_2) begin
        end
        if (blk10000031_r0_take_0) begin
        end
        if (blk10000031_r0_take_1) begin
        end
        if (blk10000032_r0_take_0) begin
        end
        if (blk10000032_r0_take_1) begin
        end
        if (blk10000033_r0_take_0) begin
        end
        if (blk10000033_r0_take_1) begin
        end
        if (blk10000034_r0_take_0) begin
        end
        if (blk10000034_r0_take_1) begin
        end
        if (blk10000035_r0_take_0) begin
        end
        if (blk10000035_r0_take_1) begin
        end
        if (blk10000036_r0_take_0) begin
        end
        if (blk10000036_r0_take_1) begin
        end
        if (blk10000036_r0_take_2) begin
        end
        if (blk10000037_r0_take_0) begin
        end
        if (blk10000037_r0_take_1) begin
        end
        if (blk10000039_r0_take_0) begin
        end
        if (blk10000039_r0_take_1) begin
        end
        if (blk10000040_r0_take_0) begin
        end
        if (blk10000040_r0_take_1) begin
        end
        if (blk10000041_r0_take_0) begin
        end
        if (blk10000041_r0_take_1) begin
        end
        if (blk10000041_r0_take_2) begin
        end
        if (blk10000043_r0_live) begin
        end
        if (blk10000045_r0_take_0) begin
        end
        if (blk10000045_r0_take_1) begin
        end
        if (blk10000046_r0_live) begin
        end
        if (blk10000047_r0_c0_commit) begin
        end
        if (blk10000048_r0_c1_active) begin
        end
        if (blk10000049_r0_live) begin
        end
        if (blk10000050_r0_take_0) begin
        end
        if (blk10000050_r0_take_1) begin
        end
        if (blk10000050_r0_take_2) begin
        end
        if (blk10000052_r0_c0_commit) begin
        end
        if (blk10000053_r0_take_0) begin
        end
        if (blk10000053_r0_take_1) begin
        end
        if (blk10000054_r0_take_0) begin
        end
        if (blk10000054_r0_take_1) begin
        end
        if (blk10000055_r0_take_0) begin
        end
        if (blk10000055_r0_take_1) begin
        end
        if (blk10000056_r0_live) begin
        end
        if (blk10000058_r0_c3_commit) begin
        end
        if (blk10000059_r0_take_0) begin
        end
        if (blk10000059_r0_take_1) begin
        end
        if (blk10000060_r0_take_0) begin
        end
        if (blk10000060_r0_take_1) begin
        end
        if (blk10000061_r0_live) begin
        end
        if (blk10000062_r0_take_0) begin
        end
        if (blk10000062_r0_take_1) begin
        end
        if (blk10000063_r0_take_0) begin
        end
        if (blk10000063_r0_take_1) begin
        end
        if (blk10000063_r0_take_2) begin
        end
        if (blk10000064_r0_c0_commit) begin
        end
        if (blk10000066_r0_c0_commit) begin
        end
        if (blk10000067_r0_take_0) begin
        end
        if (blk10000067_r0_take_1) begin
        end
        if (blk10000068_r0_take_0) begin
        end
        if (blk10000068_r0_take_1) begin
        end
        if (blk10000069_r0_take_0) begin
        end
        if (blk10000069_r0_take_1) begin
        end
        if (blk10000070_r0_take_0) begin
        end
        if (blk10000070_r0_take_1) begin
        end
        if (blk10000071_r0_take_0) begin
        end
        if (blk10000071_r0_take_1) begin
        end
        if (blk10000072_r0_take_0) begin
        end
        if (blk10000072_r0_take_1) begin
        end
        if (blk10000073_r0_take_0) begin
        end
        if (blk10000073_r0_take_1) begin
        end
        if (blk10000075_r0_live) begin
        end
        if (blk10000077_r0_live) begin
        end
        if (blk10000080_r0_live) begin
        end
        if (blk10000081_r0_take_0) begin
        end
        if (blk10000081_r0_take_1) begin
        end
        if (blk10000083_r0_take_0) begin
        end
        if (blk10000083_r0_take_1) begin
        end
        if (blk10000084_r0_take_0) begin
        end
        if (blk10000084_r0_take_1) begin
        end
        if (blk10000086_r0_live) begin
        end
        if (blk10000087_r0_take_0) begin
        end
        if (blk10000087_r0_take_1) begin
        end
        if (blk10000088_r0_live) begin
        end
        if (blk10000089_r0_take_0) begin
        end
        if (blk10000089_r0_take_1) begin
        end
        if (blk10000090_r0_take_0) begin
        end
        if (blk10000090_r0_take_1) begin
        end
        if (blk10000090_r0_take_2) begin
        end
        if (blk10000092_r0_live) begin
        end
        if (blk10000093_r0_take_0) begin
        end
        if (blk10000093_r0_take_1) begin
        end
        if (blk10000093_r0_take_2) begin
        end
        if (blk10000098_r0_live) begin
        end
        if (blk10000099_r0_take_0) begin
        end
        if (blk10000099_r0_take_1) begin
        end
        if (blk10000099_r0_take_2) begin
        end
        if (blk10000101_r0_take_0) begin
        end
        if (blk10000101_r0_take_1) begin
        end
        if (blk10000102_r0_take_0) begin
        end
        if (blk10000102_r0_take_1) begin
        end
        if (blk10000102_r0_take_2) begin
        end
        if (blk10000104_r0_take_0) begin
        end
        if (blk10000104_r0_take_1) begin
        end
        if (blk10000106_r0_take_0) begin
        end
        if (blk10000106_r0_take_1) begin
        end
        if (blk10000108_r0_take_0) begin
        end
        if (blk10000108_r0_take_1) begin
        end
        if (blk10000108_r0_take_2) begin
        end
        if (blk10000109_r0_live) begin
        end
        if (blk10000111_r0_take_0) begin
        end
        if (blk10000111_r0_take_1) begin
        end
        if (blk10000112_r0_live) begin
        end
        if (blk10000114_r0_c3_commit) begin
        end
        if (blk10000115_r0_take_0) begin
        end
        if (blk10000115_r0_take_1) begin
        end
        if (blk10000116_r0_take_0) begin
        end
        if (blk10000116_r0_take_1) begin
        end
        if (blk10000117_r0_take_0) begin
        end
        if (blk10000117_r0_take_1) begin
        end
        if (blk10000118_r0_take_0) begin
        end
        if (blk10000118_r0_take_1) begin
        end
        if (blk10000119_r0_take_0) begin
        end
        if (blk10000119_r0_take_1) begin
        end
        if (blk10000120_r0_take_0) begin
        end
        if (blk10000120_r0_take_1) begin
        end
        if (blk10000121_r0_take_0) begin
        end
        if (blk10000121_r0_take_1) begin
        end
        if (blk10000122_r0_take_0) begin
        end
        if (blk10000122_r0_take_1) begin
        end
        if (blk10000123_r0_take_0) begin
        end
        if (blk10000123_r0_take_1) begin
        end
        if (blk10000124_r0_take_0) begin
        end
        if (blk10000124_r0_take_1) begin
        end
        if (blk10000124_r0_take_2) begin
        end
        if (blk10000126_r0_take_0) begin
        end
        if (blk10000126_r0_take_1) begin
        end
        if (blk10000127_r0_live) begin
        end
        if (blk10000128_r0_c2_active) begin
        end
        if (blk10000129_r0_take_0) begin
        end
        if (blk10000129_r0_take_1) begin
        end
        if (blk10000130_r0_take_0) begin
        end
        if (blk10000130_r0_take_1) begin
        end
        if (blk10000131_r0_take_0) begin
        end
        if (blk10000131_r0_take_1) begin
        end
        if (blk10000132_r0_live) begin
        end
        if (blk10000133_r0_c2_active) begin
        end
        if (blk10000134_r0_take_0) begin
        end
        if (blk10000134_r0_take_1) begin
        end
        if (blk10000136_r0_c2_active) begin
        end
        if (blk10000137_r0_take_0) begin
        end
        if (blk10000137_r0_take_1) begin
        end
        if (blk10000138_r0_take_0) begin
        end
        if (blk10000138_r0_take_1) begin
        end
        if (blk10000139_r0_take_0) begin
        end
        if (blk10000139_r0_take_1) begin
        end
        if (blk10000139_r0_take_2) begin
        end
        if (blk10000139_r0_take_3) begin
        end
        if (blk10000142_r0_take_0) begin
        end
        if (blk10000142_r0_take_1) begin
        end
        if (blk10000145_r0_take_0) begin
        end
        if (blk10000145_r0_take_1) begin
        end
        if (blk10000145_r0_take_2) begin
        end
        if (blk10000150_r0_take_0) begin
        end
        if (blk10000150_r0_take_1) begin
        end
        if (blk10000153_r0_take_0) begin
        end
        if (blk10000153_r0_take_1) begin
        end
        if (blk10000154_r0_live) begin
        end
        if (blk10000156_r0_live) begin
        end
        if (blk10000157_r0_c0_commit) begin
        end
        if (blk10000158_r0_c0_commit) begin
        end
        if (blk10000159_r0_c0_commit) begin
        end
        if (blk10000160_r0_take_0) begin
        end
        if (blk10000160_r0_take_1) begin
        end
        if (blk10000161_r0_live) begin
        end
        if (blk10000162_r0_take_0) begin
        end
        if (blk10000162_r0_take_1) begin
        end
        if (blk10000163_r0_live) begin
        end
        if (blk10000164_r0_take_0) begin
        end
        if (blk10000164_r0_take_1) begin
        end
        if (blk10000165_r0_live) begin
        end
        if (blk10000166_r0_take_0) begin
        end
        if (blk10000166_r0_take_1) begin
        end
        if (blk10000167_r0_live) begin
        end
        if (blk10000168_r0_take_0) begin
        end
        if (blk10000168_r0_take_1) begin
        end
        if (blk10000169_r0_live) begin
        end
        if (blk10000170_r0_take_0) begin
        end
    end
    if (arch_r4336_c0_we) arch_r4336 <= endpoint0_valid;
    if (blk10000040_r0_c0_commit) arch_r4339 <= blk10000040_write_1_0_4339_data;
    if (arch_r4384_c0_we) arch_r4384 <= direct_out_b10000052_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4397_c0_we) arch_r4397 <= direct_out_b10000060_c0_s3_use_e0_exclude_c0_s3;
    if (arch_r4424_c0_we) arch_r4424 <= direct_out_b10000062_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r4425_c0_we) arch_r4425 <= direct_out_b10000062_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4434_c0_we) arch_r4434 <= direct_out_b10000083_c0_s41_use_e0_exclude_c0_s41;
    if (arch_r4449_c0_we) arch_r4449 <= direct_out_b10000089_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4465_c0_we) arch_r4465 <= direct_out_b10000108_c0_s12_use_e0_exclude_c0_s12;
    if (arch_r4473_c0_we) arch_r4473 <= direct_out_b10000116_c0_s6_use_e0_exclude_c0_s6;
    if (arch_r4474_c0_we) arch_r4474 <= direct_out_b10000116_c0_s11_use_e0_exclude_c0_s11;
    if (arch_r4475_c0_we) arch_r4475 <= direct_out_b10000116_c0_s10_use_e0_exclude_c0_s10;
    if (arch_r4476_c0_we) arch_r4476 <= direct_out_b10000116_c0_s9_use_e0_exclude_c0_s9;
    if (arch_r4477_c0_we) arch_r4477 <= direct_out_b10000117_c0_s7_use_e0_exclude_c0_s7;
    if (arch_r4485_c0_we) arch_r4485 <= direct_out_b10000122_c0_s7_use_e0_exclude_c0_s7;
    if (arch_r4490_c0_we) arch_r4490 <= direct_out_b10000128_c0_s4_use_e0_exclude_c0_s4;
    if (arch_r4508_c0_we) arch_r4508 <= direct_out_b10000136_c0_s9_use_e0_exclude_c0_s9;
    if (arch_r4520_c0_we) arch_r4520 <= direct_out_b10000137_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4522_c0_we) arch_r4522 <= direct_out_b10000139_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4539_c0_we) arch_r4539 <= direct_out_b10000160_c1_s3_use_e1_exclude_c1_s3;
    if (arch_r4540_c0_we) arch_r4540 <= direct_out_b10000160_c1_s4_use_e1_exclude_c1_s4;
    if (arch_r4544_c0_we) arch_r4544 <= direct_out_b10000164_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4579_c0_we) arch_r4579 <= direct_out_b10000168_c0_s7_use_e0_exclude_c0_s7;
    if (arch_r4581_c0_we) arch_r4581 <= direct_out_b10000168_c0_s4_use_e0_exclude_c0_s4;
    if (arch_r4582_c0_we) arch_r4582 <= direct_out_b10000168_c0_s5_use_e0_exclude_c0_s5;
    if (arch_r4615_c0_we) arch_r4615 <= direct_out_b10000170_c0_s110_use_e0_exclude_c0_s110;
    if (arch_r4616_c0_we) arch_r4616 <= direct_out_b10000170_c0_s112_use_e0_exclude_c0_s112;
    if (arch_r4617_c0_we) arch_r4617 <= direct_out_b10000170_c0_s106_use_e0_exclude_c0_s106;
    if (arch_r4618_c0_we) arch_r4618 <= direct_out_b10000170_c0_s116_use_e0_exclude_c0_s116;
    if (arch_r4619_c0_we) arch_r4619 <= direct_out_b10000170_c0_s113_use_e0_exclude_c0_s113;
    if (arch_r4620_c0_we) arch_r4620 <= direct_out_b10000170_c0_s118_use_e0_exclude_c0_s118;
    if (arch_r4621_c0_we) arch_r4621 <= direct_out_b10000170_c0_s107_use_e0_exclude_c0_s107;
    if (arch_r4622_c0_we) arch_r4622 <= direct_out_b10000170_c0_s102_use_e0_exclude_c0_s102;
    if (arch_r4623_c0_we) arch_r4623 <= direct_out_b10000170_c0_s104_use_e0_exclude_c0_s104;
    if (arch_r4624_c0_we) arch_r4624 <= direct_out_b10000170_c0_s226_use_e0_exclude_c0_s226;
    if (arch_r4625_c0_we) arch_r4625 <= direct_out_b10000170_c0_s128_use_e0_exclude_c0_s128;
    if (arch_r4626_c0_we) arch_r4626 <= direct_out_b10000170_c0_s133_use_e0_exclude_c0_s133;
    if (arch_r4627_c0_we) arch_r4627 <= direct_out_b10000170_c0_s123_use_e0_exclude_c0_s123;
    if (arch_r4628_c0_we) arch_r4628 <= direct_out_b10000170_c0_s129_use_e0_exclude_c0_s129;
    if (arch_r4629_c0_we) arch_r4629 <= direct_out_b10000170_c0_s126_use_e0_exclude_c0_s126;
    if (arch_r4630_c0_we) arch_r4630 <= direct_out_b10000170_c0_s122_use_e0_exclude_c0_s122;
    if (arch_r4631_c0_we) arch_r4631 <= direct_out_b10000170_c0_s121_use_e0_exclude_c0_s121;
    if (arch_r4632_c0_we) arch_r4632 <= direct_out_b10000170_c0_s124_use_e0_exclude_c0_s124;
    if (arch_r4633_c0_we) arch_r4633 <= direct_out_b10000170_c0_s26_use_e0_exclude_c0_s26;
    if (arch_r4634_c0_we) arch_r4634 <= direct_out_b10000170_c0_s27_use_e0_exclude_c0_s27;
    if (arch_r4635_c0_we) arch_r4635 <= direct_out_b10000170_c0_s33_use_e0_exclude_c0_s33;
    if (arch_r4636_c0_we) arch_r4636 <= direct_out_b10000170_c0_s36_use_e0_exclude_c0_s36;
    if (arch_r4637_c0_we) arch_r4637 <= direct_out_b10000170_c0_s14_use_e0_exclude_c0_s14;
    if (arch_r4638_c0_we) arch_r4638 <= direct_out_b10000170_c0_s97_use_e0_exclude_c0_s97;
    if (arch_r4639_c0_we) arch_r4639 <= direct_out_b10000170_c0_s227_use_e0_exclude_c0_s227;
    if (arch_r4640_c0_we) arch_r4640 <= direct_out_b10000170_c0_s6_use_e0_exclude_c0_s6;
    if (arch_r4641_c0_we) arch_r4641 <= direct_out_b10000170_c0_s100_use_e0_exclude_c0_s100;
    if (arch_r4658_c0_we) arch_r4658 <= direct_out_b10000029_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4687_c0_we) arch_r4687 <= direct_out_b10000035_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4693_c0_we) arch_r4693 <= direct_out_b10000033_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4731_c0_we) arch_r4731 <= direct_out_b10000053_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4949_c0_we) arch_r4949 <= direct_out_b10000139_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r5025_c0_we) arch_r5025 <= direct_out_b10000053_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r5155_c0_we) arch_r5155 <= direct_out_b10000067_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r5160_c0_we) arch_r5160 <= direct_out_b10000071_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r5169_c0_we) arch_r5169 <= direct_out_b10000068_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r5245_c0_we) arch_r5245 <= direct_out_b10000083_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r5251_c0_we) arch_r5251 <= direct_out_b10000084_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r5406_c0_we) arch_r5406 <= direct_out_b10000040_c0_s0_use_e0_exclude_c0_s0;
    if (blk10000040_r0_c0_commit) arch_r5408 <= blk10000040_write_1_0_5408_data;
    if (blk10000040_r0_c0_commit) arch_r5409 <= blk10000040_write_1_0_5409_data;
    if (blk10000040_r0_c0_commit) arch_r5410 <= blk10000040_write_1_0_5410_data;
    if (blk10000040_r0_c0_commit) arch_r5413 <= blk10000040_write_1_0_5413_data;
    if (blk10000040_r0_c0_commit) arch_r5414 <= blk10000040_write_1_0_5414_data;
    if (blk10000040_r0_c0_commit) arch_r5415 <= blk10000040_write_1_0_5415_data;
    if (arch_r5416_c0_we) arch_r5416 <= direct_out_b10000040_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r5454_c0_we) arch_r5454 <= pipeline_b170_v5454_g0_last;
    if (arch_r5454_c0_we) arch_r5455 <= pipeline_b170_v5455_g0_last;
    if (arch_r5454_c0_we) arch_r5456 <= pipeline_b170_v5456_g0_last;
    if (arch_r5454_c0_we) arch_r5457 <= pipeline_b170_v5457_g0_last;
    if (arch_r5454_c0_we) arch_r5458 <= pipeline_b170_v5458_g0_last;
    if (arch_r5454_c0_we) arch_r5459 <= pipeline_b170_v5459_g0_last;
    if (arch_r5454_c0_we) arch_r5460 <= pipeline_b170_v5460_g0_last;
    if (arch_r5454_c0_we) arch_r5461 <= pipeline_b170_v5461_g0_last;
    if (arch_r5454_c0_we) arch_r5467 <= pipeline_b170_v5467_g0_last;
    if (arch_r5664_c0_we) arch_r5664 <= direct_out_b10000170_c0_s12_use_e0_exclude_c0_s12;
    if (arch_r5670_c0_we) arch_r5670 <= direct_out_b10000025_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r5673_c0_we) arch_r5673 <= direct_out_b10000025_c0_s1_use_e0_exclude_c0_s1;
end

always @(posedge clk) begin
    if (capture_b58_c0_s2_enable_source_issue) lreg_b10000058_c0_s2_2 <= direct_out_b10000058_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b58_c0_s15_enable_source_issue) lreg_b10000058_c0_s15_15 <= direct_out_b10000058_c0_s15_use_e0_exclude_c0_s15;
    if (capture_b114_c0_s2_enable_source_issue) lreg_b10000114_c0_s2_2 <= direct_out_b10000114_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b114_c0_s3_enable_source_issue) lreg_b10000114_c0_s3_3 <= direct_out_b10000114_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b114_c0_s16_enable_source_issue) lreg_b10000114_c0_s16_16 <= direct_out_b10000114_c0_s16_use_e0_exclude_c0_s16;
    if (capture_b117_c0_s19_enable_source_issue) lreg_b10000117_c0_s19_19 <= direct_out_b10000117_c0_s19_use_e0_exclude_c0_s19;
    if (capture_b117_c0_s36_enable_source_issue) lreg_b10000117_c0_s36_36 <= direct_out_b10000117_c0_s36_use_e0_exclude_c0_s36;
    if (capture_b122_c0_s19_enable_source_issue) lreg_b10000122_c0_s19_19 <= direct_out_b10000122_c0_s19_use_e0_exclude_c0_s19;
    if (capture_b122_c0_s36_enable_source_issue) lreg_b10000122_c0_s36_36 <= direct_out_b10000122_c0_s36_use_e0_exclude_c0_s36;
    if (capture_b130_c0_s19_enable_source_issue) lreg_b10000130_c0_s19_19 <= direct_out_b10000130_c0_s19_use_e0_exclude_c0_s19;
    if (capture_b130_c0_s36_enable_source_issue) lreg_b10000130_c0_s36_36 <= direct_out_b10000130_c0_s36_use_e0_exclude_c0_s36;
    if (capture_b130_c0_s40_enable_source_issue) lreg_b10000130_c0_s40_40 <= direct_out_b10000130_c0_s40_use_e0_exclude_c0_s40;
    if (capture_b160_c0_s13_enable_source_issue) lreg_b10000160_c0_s13_13 <= direct_out_b10000160_c0_s13_use_e0_exclude_c0_s13;
    if (capture_b170_c0_s13_enable_source_issue) lreg_b10000170_c0_s13_13 <= direct_out_b10000170_c0_s13_use_e0_exclude_c0_s13;
    if (capture_b170_c0_s14_enable_source_issue) lreg_b10000170_c0_s14_14 <= direct_out_b10000170_c0_s14_use_e0_exclude_c0_s14;
    if (capture_b170_c0_s16_enable_source_issue) lreg_b10000170_c0_s16_16 <= direct_out_b10000170_c0_s16_use_e0_exclude_c0_s16;
end

endmodule
