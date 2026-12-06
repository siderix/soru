// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000033_service29_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    input [31:0] in_param_0,
    input [31:0] in_param_1,
    input in_param_2,
    input in_param_3,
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
    output [31:0] stream_pin_endpoint4_field9,
    input [31:0] stream_pin_endpoint4_ingress0,
    input [31:0] stream_pin_endpoint4_ingress1,
    input [31:0] stream_pin_endpoint4_ingress2,
    input [31:0] stream_pin_endpoint4_ingress3,
    input [31:0] stream_pin_endpoint4_ingress4,
    input [31:0] stream_pin_endpoint4_ingress5,
    input [31:0] stream_pin_endpoint4_ingress6,
    input [31:0] stream_pin_endpoint4_ingress7,
    input [31:0] stream_pin_endpoint4_ingress8,
    input [31:0] stream_pin_endpoint4_ingress9,
    output stream_pin_endpoint7_available,
    output stream_pin_endpoint7_handshake,
    output stream_pin_endpoint7_consume,
    output stream_pin_endpoint7_drained,
    output stream_pin_endpoint7_valid,
    output stream_pin_endpoint7_ready,
    input stream_pin_endpoint7_peer,
    output [31:0] stream_pin_endpoint7_field0,
    output [31:0] stream_pin_endpoint7_field1,
    output [31:0] stream_pin_endpoint7_field2,
    output [31:0] stream_pin_endpoint7_field3,
    output [31:0] stream_pin_endpoint7_field4,
    output [31:0] stream_pin_endpoint7_field5,
    output [31:0] stream_pin_endpoint7_field6,
    output [31:0] stream_pin_endpoint7_field7,
    output [31:0] stream_pin_endpoint7_field8,
    output [31:0] stream_pin_endpoint7_field9,
    input [31:0] stream_pin_endpoint7_ingress0,
    input [31:0] stream_pin_endpoint7_ingress1,
    input [31:0] stream_pin_endpoint7_ingress2,
    input [31:0] stream_pin_endpoint7_ingress3,
    input [31:0] stream_pin_endpoint7_ingress4,
    input [31:0] stream_pin_endpoint7_ingress5,
    input [31:0] stream_pin_endpoint7_ingress6,
    input [31:0] stream_pin_endpoint7_ingress7,
    input [31:0] stream_pin_endpoint7_ingress8,
    input [31:0] stream_pin_endpoint7_ingress9,
    output stream_pin_endpoint9_available,
    output stream_pin_endpoint9_handshake,
    output stream_pin_endpoint9_consume,
    output stream_pin_endpoint9_drained,
    output stream_pin_endpoint9_valid,
    output stream_pin_endpoint9_ready,
    input stream_pin_endpoint9_peer,
    output [7:0] stream_pin_endpoint9_field0,
    input [7:0] stream_pin_endpoint9_ingress0,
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
    output [7:0] stream_pin_endpoint1_field0,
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
    output [31:0] stream_pin_endpoint3_field9,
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
    output [31:0] stream_pin_endpoint6_field8,
    output [31:0] stream_pin_endpoint6_field9,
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
    output [31:0] stream_pin_endpoint8_field8,
    output [31:0] stream_pin_endpoint8_field9,
    output [31:0] stream_pin_endpoint8_field10,
    output [31:0] stream_pin_endpoint8_field11,
    output [31:0] stream_pin_endpoint8_field12,
    output [31:0] stream_pin_endpoint8_field13,
    output [31:0] stream_pin_endpoint8_field14,
    output [31:0] stream_pin_endpoint8_field15,
    output [31:0] stream_pin_endpoint8_field16,
    output [31:0] stream_pin_endpoint8_field17,
    output [31:0] stream_pin_endpoint8_field18,
    output [31:0] stream_pin_endpoint8_field19,
    output [31:0] stream_pin_endpoint8_field20,
    output [31:0] stream_pin_endpoint8_field21,
    output [31:0] stream_pin_endpoint8_field22,
    output [31:0] stream_pin_endpoint8_field23,
    output [31:0] stream_pin_endpoint8_field24,
    input stream_pin_endpoint10_available,
    input stream_pin_endpoint10_handshake,
    output stream_pin_endpoint10_consume,
    input stream_pin_endpoint10_drained,
    input stream_pin_endpoint10_valid,
    output stream_pin_endpoint10_ready,
    output stream_pin_endpoint10_reserved,
    output stream_pin_endpoint10_quota,
    output stream_pin_endpoint10_enqueue,
    output stream_pin_endpoint10_release,
    output stream_pin_endpoint10_publication,
    output [31:0] stream_pin_endpoint10_field0,
    output [31:0] stream_pin_endpoint10_field1,
    output [31:0] stream_pin_endpoint10_field2,
    output [31:0] stream_pin_endpoint10_field3,
    output [31:0] stream_pin_endpoint10_field4,
    output [31:0] stream_pin_endpoint10_field5,
    output [31:0] stream_pin_endpoint10_field6,
    output [31:0] stream_pin_endpoint10_field7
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
    string siderix_stream_config;
    string siderix_stream_applied;
    string siderix_stream_capture_config;
    string siderix_stream_capture_descriptors;
    string siderix_stream_symbols;
    string siderix_stream_prach_capture_config;
    string siderix_stream_prach_capture_descriptors;
    string siderix_stream_prach_symbols;
    string siderix_stream_work;
    string siderix_stream_merge_applied;
    string siderix_stream_events;
    `endif
    // M14 kernel interface contract:
//   param `endpoint` (in, scalar [32 bits], axilite subordinate id=`control`, offset=0x18 (stub))
//   param `config` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `config`
//   param `applied` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `applied`
//   param `capture_config` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `capture_config`
//   param `capture_descriptors` (out, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `capture_descriptors`
//   param `symbols` (in, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `symbols`
//   param `prach_capture_config` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `prach_capture_config`
//   param `prach_capture_descriptors` (out, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `prach_capture_descriptors`
//   param `prach_symbols` (in, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `prach_symbols`
//   param `work` (out, stream [800b, 25 field(s), 100B storage], axis, data=800b) → stream `work`
//   param `merge_applied` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `merge_applied`
//   param `events` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `events`
//   param `time_count` (in, scalar [32 bits], axilite subordinate id=`control`, offset=0x20 (stub))
//   param `time_valid` (in, scalar [1 bits], axilite subordinate id=`control`, offset=0x28 (stub))
//   param `radio_armed` (in, scalar [1 bits], axilite subordinate id=`control`, offset=0x30 (stub))
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

(* DONT_TOUCH = "TRUE" *)
reg scope_reset_n_q = 1'd0;
reg bank97_reset_ready_q = 1'd0;
reg [7:0] bank97_reset_cycle_q = 8'd0;
reg blk40000001_r0_first_q = 1'd1;
reg launch_seen_q = 1'd0;
reg blk40000001_r0_token_q = 1'd0;
reg blk40000002_r0_token_q = 1'd0;
reg blk40000003_r0_first_q = 1'd1;
reg blk40000003_r0_token_q = 1'd0;
reg blk40000004_r0_token_q = 1'd0;
reg blk40000005_r0_token_q = 1'd0;
reg blk40000006_r0_token_q = 1'd0;
reg blk40000009_r0_token_q = 1'd0;
reg blk40000010_r0_token_q = 1'd0;
reg blk40000011_r0_token_q = 1'd0;
reg blk40000012_r0_token_q = 1'd0;
reg blk40000013_r0_token_q = 1'd0;
reg blk40000014_r0_token_q = 1'd0;
reg blk40000015_r0_token_q = 1'd0;
reg blk40000016_r0_token_q = 1'd0;
reg blk40000017_r0_token_q = 1'd0;
reg blk40000018_r0_token_q = 1'd0;
reg blk40000019_r0_token_q = 1'd0;
reg blk40000021_r0_token_q = 1'd0;
reg blk40000022_r0_token_q = 1'd0;
reg blk40000023_r0_token_q = 1'd0;
reg blk40000024_r0_token_q = 1'd0;
reg blk40000025_r0_token_q = 1'd0;
reg blk40000027_r0_token_q = 1'd0;
reg blk40000028_r0_token_q = 1'd0;
reg blk40000029_r0_first_q = 1'd1;
reg blk40000029_r0_token_q = 1'd0;
reg blk40000030_r0_token_q = 1'd0;
reg blk40000031_r0_token_q = 1'd0;
reg blk40000036_r0_token_q = 1'd0;
reg blk40000037_r0_token_q = 1'd0;
reg blk40000038_r0_token_q = 1'd0;
reg blk40000039_r0_token_q = 1'd0;
reg blk40000040_r0_token_q = 1'd0;
reg blk40000041_r0_token_q = 1'd0;
reg blk40000042_r0_token_q = 1'd0;
reg blk40000043_r0_token_q = 1'd0;
reg blk40000044_r0_token_q = 1'd0;
reg blk40000045_r0_token_q = 1'd0;
reg blk40000048_r0_token_q = 1'd0;
reg blk40000049_r0_token_q = 1'd0;
reg blk40000050_r0_token_q = 1'd0;
reg blk40000051_r0_token_q = 1'd0;
reg blk40000052_r0_token_q = 1'd0;
reg blk40000053_r0_token_q = 1'd0;
reg blk40000055_r0_token_q = 1'd0;
reg blk40000056_r0_token_q = 1'd0;
reg blk40000057_r0_token_q = 1'd0;
reg blk40000058_r0_token_q = 1'd0;
reg blk40000060_r0_token_q = 1'd0;
reg blk40000062_r0_token_q = 1'd0;
reg blk40000063_r0_token_q = 1'd0;
reg blk40000066_r0_token_q = 1'd0;
reg blk40000067_r0_token_q = 1'd0;
reg blk40000068_r0_token_q = 1'd0;
reg blk40000069_r0_token_q = 1'd0;
reg blk40000070_r0_token_q = 1'd0;
reg blk40000071_r0_token_q = 1'd0;
reg blk40000072_r0_token_q = 1'd0;
reg blk40000073_r0_token_q = 1'd0;
reg blk40000074_r0_token_q = 1'd0;
reg blk40000075_r0_token_q = 1'd0;
reg blk40000076_r0_token_q = 1'd0;
reg blk40000077_r0_token_q = 1'd0;
reg blk40000078_r0_token_q = 1'd0;
reg blk40000079_r0_token_q = 1'd0;
reg blk40000080_r0_token_q = 1'd0;
reg blk40000081_r0_token_q = 1'd0;
reg blk40000082_r0_token_q = 1'd0;
reg blk40000083_r0_first_q = 1'd1;
reg blk40000083_r0_token_q = 1'd0;
reg blk40000086_r0_token_q = 1'd0;
reg blk40000087_r0_token_q = 1'd0;
reg blk40000089_r0_token_q = 1'd0;
reg blk40000090_r0_token_q = 1'd0;
reg blk40000091_r0_token_q = 1'd0;
reg blk40000092_r0_token_q = 1'd0;
reg blk40000093_r0_token_q = 1'd0;
reg blk40000094_r0_token_q = 1'd0;
reg blk40000095_r0_token_q = 1'd0;
reg blk40000096_r0_token_q = 1'd0;
reg blk40000097_r0_token_q = 1'd0;
reg blk40000098_r0_first_q = 1'd1;
reg blk40000098_r0_token_q = 1'd0;
reg blk40000099_r0_token_q = 1'd0;
reg blk40000101_r0_token_q = 1'd0;
reg blk40000103_r0_token_q = 1'd0;
reg blk40000104_r0_token_q = 1'd0;
reg blk40000106_r0_token_q = 1'd0;
reg blk40000107_r0_token_q = 1'd0;
reg blk40000108_r0_first_q = 1'd1;
reg blk40000108_r0_token_q = 1'd0;
reg blk40000109_r0_token_q = 1'd0;
reg blk40000111_r0_token_q = 1'd0;
reg blk40000113_r0_token_q = 1'd0;
reg blk40000114_r0_token_q = 1'd0;
reg blk40000116_r0_token_q = 1'd0;
reg blk40000117_r0_token_q = 1'd0;
reg blk40000118_r0_token_q = 1'd0;
reg blk40000119_r0_token_q = 1'd0;
reg blk40000120_r0_token_q = 1'd0;
reg blk40000121_r0_token_q = 1'd0;
reg blk40000122_r0_first_q = 1'd1;
reg blk40000122_r0_token_q = 1'd0;
reg blk40000123_r0_token_q = 1'd0;
reg blk40000124_r0_token_q = 1'd0;
reg blk40000126_r0_token_q = 1'd0;
reg blk40000128_r0_token_q = 1'd0;
reg blk40000129_r0_token_q = 1'd0;
reg blk40000130_r0_token_q = 1'd0;
reg blk40000131_r0_token_q = 1'd0;
reg blk40000132_r0_token_q = 1'd0;
reg blk40000133_r0_token_q = 1'd0;
reg blk40000135_r0_token_q = 1'd0;
reg blk40000136_r0_token_q = 1'd0;
reg blk40000137_r0_token_q = 1'd0;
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
reg endpoint0_ready_q = 1'd0;
reg input_home_p4_count = 1'd0;
reg [31:0] input_home_p4_f0_r0 = 32'd0;
reg [31:0] input_home_p4_f1_r0 = 32'd0;
reg [31:0] input_home_p4_f2_r0 = 32'd0;
reg [31:0] input_home_p4_f3_r0 = 32'd0;
reg [31:0] input_home_p4_f4_r0 = 32'd0;
reg [31:0] input_home_p4_f5_r0 = 32'd0;
reg [31:0] input_home_p4_f6_r0 = 32'd0;
reg [31:0] input_home_p4_f7_r0 = 32'd0;
reg [31:0] input_home_p4_f8_r0 = 32'd0;
reg [31:0] input_home_p4_f9_r0 = 32'd0;
reg endpoint4_ready_q = 1'd0;
reg input_home_p7_count = 1'd0;
reg [31:0] input_home_p7_f0_r0 = 32'd0;
reg [31:0] input_home_p7_f1_r0 = 32'd0;
reg [31:0] input_home_p7_f2_r0 = 32'd0;
reg [31:0] input_home_p7_f3_r0 = 32'd0;
reg [31:0] input_home_p7_f4_r0 = 32'd0;
reg [31:0] input_home_p7_f5_r0 = 32'd0;
reg [31:0] input_home_p7_f6_r0 = 32'd0;
reg [31:0] input_home_p7_f7_r0 = 32'd0;
reg [31:0] input_home_p7_f8_r0 = 32'd0;
reg [31:0] input_home_p7_f9_r0 = 32'd0;
reg endpoint7_ready_q = 1'd0;
reg stream_capture_b5_c0_p9_full_r0 = 1'd0;
reg stream_capture_b5_c0_p9_acquired_q = 1'd0;
reg input_capture_p9_owner_q = 1'd0;
reg endpoint9_ready_q = 1'd0;
reg [3:0] scalar_stage_r0 = 4'd0;
reg capture_b36_c1_s2_enable_source_physical0_valid_q = 1'd0;
reg capture_b94_c1_s2_enable_source_physical0_valid_q = 1'd0;
reg [31:0] lreg_shared_w32_0_q = 32'd0;
reg operator0_body_slot0_live_q = 1'd0;
reg [1:0] operator0_body_slot0_age_q = 2'd0;
reg operator0_r0_complete_q = 1'd0;
reg operator1_body_slot0_live_q = 1'd0;
reg [1:0] operator1_body_slot0_age_q = 2'd0;
reg operator1_r0_complete_q = 1'd0;
wire bank97_reset_p0_en = (scope_reset_n_q & ($unsigned(bank97_reset_cycle_q) < $unsigned(8'd128)));
wire [6:0] bank97_reset_p0_addr = bank97_reset_cycle_q;
wire blk40000001_r0_live = blk40000001_r0_token_q;
wire [1:0] blk40000001_commit = {1'd0, blk40000001_r0_live};
wire [11:0] initial_r4096_read;
wire [11:0] direct_out_b40000001_c0_s0_use_e0_exclude_c0_s0 = (initial_r4096_read + 12'd1);
wire [11:0] direct_out_b40000001_c0_s1_use_e0_exclude_c0_s1 = (initial_r4096_read + 12'd2);
wire blk40000001_c0_branch_use_e0 = ($unsigned({{20{1'b0}}, direct_out_b40000001_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd2184));
wire blk40000002_r0_live = blk40000002_r0_token_q;
wire [1:0] blk40000002_commit = {1'd0, blk40000002_r0_live};
wire direct_out_b40000002_c0_s1_use_e0_exclude_c0_s1 = ($unsigned(in_param_0) == $unsigned(32'd3));
wire [31:0] direct_out_b40000002_c0_s2_use_e0_exclude_c0_s2 = ({{31{1'b0}}, direct_out_b40000002_c0_s1_use_e0_exclude_c0_s1} << 31);
wire direct_out_b40000002_c0_s3_use_e0_exclude_c0_s3 = $unsigned($signed(direct_out_b40000002_c0_s2_use_e0_exclude_c0_s2) >>> 31);
wire [6:0] direct_out_b40000002_c0_s4_use_e0_exclude_c0_s4 = ({{6{(($signed(direct_out_b40000002_c0_s3_use_e0_exclude_c0_s3) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b40000002_c0_s3_use_e0_exclude_c0_s3} & 7'd110);
wire [6:0] direct_out_b40000002_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b40000002_c0_s4_use_e0_exclude_c0_s4 ^ 7'd44);
wire [6:0] direct_out_b40000002_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b40000002_c0_s5_use_e0_exclude_c0_s5 + 7'd2);
wire [31:0] direct_out_b40000002_c0_s7_use_e0_exclude_c0_s7 = {{25{1'b0}}, direct_out_b40000002_c0_s6_use_e0_exclude_c0_s6};
wire [2:0] direct_out_b40000002_c0_s9_use_e0_exclude_c0_s9 = (in_param_0[2:0] + 3'd2);
wire blk40000003_r0_live = blk40000003_r0_token_q;
wire [1:0] blk40000003_commit = {1'd0, blk40000003_r0_live};
wire [1:0] initial_r4133_read;
wire [7:0] direct_out_b40000003_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, initial_r4133_read};
wire direct_out_b40000003_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b40000003_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd3));
wire [31:0] direct_out_b40000003_c0_s3_use_e0_exclude_c0_s3 = {{31{1'b0}}, in_param_2};
wire [31:0] direct_out_b40000003_c0_s4_use_e0_exclude_c0_s4 = {{31{1'b0}}, in_param_3};
wire initial_r4139_read;
wire blk40000003_c0_branch_1t_use_e0 = ($unsigned({{31{1'b0}}, initial_r4139_read}) == $unsigned(32'd1));
wire blk40000003_c0_branch_1f_use_e0 = ($unsigned({{31{1'b0}}, initial_r4139_read}) != $unsigned(32'd1));
wire blk40000003_c0_branch_0f_use_e0 = (!direct_out_b40000003_c0_s1_use_e0_exclude_c0_s1);
wire [31:0] initial_r4107_read;
wire [31:0] initial_r4108_read;
wire [31:0] initial_r4109_read;
wire [31:0] initial_r4110_read;
wire [31:0] initial_r4111_read;
wire [31:0] initial_r4112_read;
wire [31:0] initial_r4113_read;
wire [31:0] initial_r4114_read;
wire [31:0] initial_r4115_read;
wire [31:0] initial_r4116_read;
wire [31:0] initial_r4117_read;
wire [31:0] initial_r4118_read;
wire [31:0] initial_r4121_read;
wire [31:0] initial_r4123_read;
wire [9:0] initial_r4136_read;
wire [31:0] initial_r4137_read;
wire [31:0] initial_r4138_read;
wire initial_r4131_read;
wire initial_r4132_read;
wire blk40000004_r0_live = blk40000004_r0_token_q;
wire [1:0] blk40000004_commit = {1'd0, blk40000004_r0_live};
wire direct_out_b40000004_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint9_peer);
wire blk40000004_c0_branch_1t_use_e0 = ($unsigned({{31{1'b0}}, initial_r4139_read}) == $unsigned(32'd1));
wire blk40000004_c0_branch_1f_use_e0 = ($unsigned({{31{1'b0}}, initial_r4139_read}) != $unsigned(32'd1));
wire blk40000004_c0_branch_0f_use_e0 = (!direct_out_b40000004_c0_s2_use_e0_exclude_c0_s2);
wire blk40000005_r0_live = blk40000005_r0_token_q;
wire blk40000005_r0_c0_commit;
wire [1:0] blk40000005_commit = {1'd0, blk40000005_r0_c0_commit};
wire [3:0] direct_out_b40000005_c0_s0_use_e0_exclude_c0_s0 = initial_r4114_read[3:0];
wire blk40000005_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, direct_out_b40000005_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd5));
wire blk40000006_r0_live = blk40000006_r0_token_q;
wire blk40000006_c0_branch_use_e0;
wire blk40000006_c0_branch_0f_use_e0;
wire blk40000006_c0_branch_1t_use_e0;
wire blk40000006_c0_branch_1f_use_e0;
wire blk40000009_r0_live = blk40000009_r0_token_q;
wire [1:0] blk40000009_commit = {1'd0, blk40000009_r0_live};
wire [8:0] direct_out_b40000009_c0_s0_use_e0_exclude_c0_s0 = initial_r4108_read[8:0];
wire [31:0] direct_out_b40000009_c0_s1_use_e0_exclude_c0_s1 = (initial_r4123_read ^ initial_r4113_read);
wire [3:0] direct_out_b40000009_c0_s2_use_e0_exclude_c0_s2 = direct_out_b40000009_c0_s1_use_e0_exclude_c0_s1[3:0];
wire [3:0] direct_out_b40000009_c0_s3_use_e0_exclude_c0_s3 = (initial_r4113_read[3:0] & 4'd12);
wire [31:0] direct_out_b40000009_c0_s4_use_e0_exclude_c0_s4 = ({{28{1'b0}}, direct_out_b40000009_c0_s2_use_e0_exclude_c0_s2} | {{28{1'b0}}, direct_out_b40000009_c0_s3_use_e0_exclude_c0_s3});
wire [31:0] direct_out_b40000009_c0_s5_use_e0_exclude_c0_s5 = (initial_r4121_read ^ initial_r4113_read);
wire [3:0] direct_out_b40000009_c0_s6_use_e0_exclude_c0_s6 = direct_out_b40000009_c0_s5_use_e0_exclude_c0_s5[3:0];
wire direct_out_b40000009_c0_s7_use_e0_exclude_c0_s7 = (!(|{{23{1'b0}}, direct_out_b40000009_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b40000009_c0_s8_use_e0_exclude_c0_s8 = (!(|{{28{1'b0}}, direct_out_b40000009_c0_s2_use_e0_exclude_c0_s2}));
wire [8:0] direct_out_b40000009_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b40000009_c0_s7_use_e0_exclude_c0_s7 ? 9'd273 : direct_out_b40000009_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b40000009_c0_s10_use_e0_exclude_c0_s10 = (|{{28{1'b0}}, direct_out_b40000009_c0_s6_use_e0_exclude_c0_s6});
wire direct_out_b40000009_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b40000009_c0_s8_use_e0_exclude_c0_s8 | direct_out_b40000009_c0_s10_use_e0_exclude_c0_s10);
wire direct_out_b40000009_c0_s12_use_e0_exclude_c0_s12 = (!(|direct_out_b40000009_c0_s4_use_e0_exclude_c0_s4));
wire [9:0] direct_out_b40000009_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b40000009_c0_s12_use_e0_exclude_c0_s12 ? {{1{1'b0}}, direct_out_b40000009_c0_s9_use_e0_exclude_c0_s9} : initial_r4136_read);
wire [31:0] direct_out_b40000009_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b40000009_c0_s11_use_e0_exclude_c0_s11 ? initial_r4115_read : initial_r4109_read);
wire [31:0] direct_out_b40000009_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b40000009_c0_s8_use_e0_exclude_c0_s8 ? initial_r4109_read : initial_r4116_read);
wire [31:0] direct_out_b40000009_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b40000009_c0_s11_use_e0_exclude_c0_s11 ? initial_r4117_read : initial_r4108_read);
wire [31:0] direct_out_b40000009_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b40000009_c0_s8_use_e0_exclude_c0_s8 ? initial_r4108_read : initial_r4118_read);
wire [31:0] direct_out_b40000009_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b40000009_c0_s11_use_e0_exclude_c0_s11 ? initial_r4121_read : initial_r4113_read);
wire [31:0] direct_out_b40000009_c0_s19_use_e0_exclude_c0_s19 = (direct_out_b40000009_c0_s8_use_e0_exclude_c0_s8 ? initial_r4113_read : initial_r4123_read);
wire blk40000009_c0_branch_use_e0 = ($unsigned(initial_r4112_read) < $unsigned(32'd9191));
wire blk40000010_r0_live = blk40000010_r0_token_q;
wire [3:0] direct_out_b40000010_c0_s1_use_e0_exclude_c0_s1 = direct_out_b40000009_c0_s5_use_e0_exclude_c0_s5[3:0];
wire [3:0] direct_out_b40000010_c0_s3_use_e0_exclude_c0_s3 = direct_out_b40000009_c0_s1_use_e0_exclude_c0_s1[3:0];
wire direct_out_b40000010_c0_s4_use_e0_exclude_c0_s4 = (!(|{{28{1'b0}}, direct_out_b40000010_c0_s3_use_e0_exclude_c0_s3}));
wire direct_out_b40000010_c0_s5_use_e0_exclude_c0_s5 = (|{{28{1'b0}}, direct_out_b40000010_c0_s1_use_e0_exclude_c0_s1});
wire direct_out_b40000010_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b40000010_c0_s4_use_e0_exclude_c0_s4 | direct_out_b40000010_c0_s5_use_e0_exclude_c0_s5);
wire [31:0] direct_out_b40000010_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b40000010_c0_s6_use_e0_exclude_c0_s6 ? initial_r4137_read : initial_r4109_read);
wire [31:0] direct_out_b40000010_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b40000010_c0_s4_use_e0_exclude_c0_s4 ? initial_r4109_read : initial_r4138_read);
wire blk40000011_r0_live = blk40000011_r0_token_q;
wire [1:0] direct_out_b40000011_c0_s0_use_e0_exclude_c0_s0 = initial_r4113_read[1:0];
wire direct_out_b40000011_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{30{1'b0}}, direct_out_b40000011_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd3));
wire blk40000012_r0_live = blk40000012_r0_token_q;
wire blk40000012_r0_c0_commit = (blk40000012_r0_live & stream_pin_endpoint10_available);
wire [3:0] direct_out_b40000012_c0_s0_use_e0_exclude_c0_s0 = initial_r4113_read[3:0];
wire direct_out_b40000012_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{28{1'b0}}, direct_out_b40000012_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd15));
wire [2:0] direct_out_b40000012_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b40000012_c0_s1_use_e0_exclude_c0_s1 ? 3'd6 : direct_out_b40000012_c0_s0_use_e0_exclude_c0_s0[2:0]);
wire direct_out_b40000012_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b40000012_c0_s2_use_e0_exclude_c0_s2}) == $unsigned(32'd1));
wire direct_out_b40000012_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{29{1'b0}}, direct_out_b40000012_c0_s2_use_e0_exclude_c0_s2}) == $unsigned(32'd2));
wire [4:0] direct_out_b40000012_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b40000012_c0_s3_use_e0_exclude_c0_s3 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b40000012_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b40000012_c0_s4_use_e0_exclude_c0_s4 ? 6'd44 : {{1{1'b0}}, direct_out_b40000012_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b40000012_c0_s7_use_e0_exclude_c0_s7 = ($unsigned({{29{1'b0}}, direct_out_b40000012_c0_s2_use_e0_exclude_c0_s2}) == $unsigned(32'd3));
wire [6:0] direct_out_b40000012_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b40000012_c0_s7_use_e0_exclude_c0_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b40000012_c0_s6_use_e0_exclude_c0_s6});
wire direct_out_b40000012_c0_s9_use_e0_exclude_c0_s9 = ($unsigned({{29{1'b0}}, direct_out_b40000012_c0_s2_use_e0_exclude_c0_s2}) == $unsigned(32'd4));
wire [6:0] direct_out_b40000012_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b40000012_c0_s9_use_e0_exclude_c0_s9 ? 7'd88 : direct_out_b40000012_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b40000012_c0_s11_use_e0_exclude_c0_s11 = ($unsigned({{29{1'b0}}, direct_out_b40000012_c0_s2_use_e0_exclude_c0_s2}) == $unsigned(32'd5));
wire [6:0] direct_out_b40000012_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b40000012_c0_s11_use_e0_exclude_c0_s11 ? 7'd110 : direct_out_b40000012_c0_s10_use_e0_exclude_c0_s10);
wire direct_out_b40000012_c0_s13_use_e0_exclude_c0_s13 = ($unsigned({{29{1'b0}}, direct_out_b40000012_c0_s2_use_e0_exclude_c0_s2}) == $unsigned(32'd6));
wire [7:0] direct_out_b40000012_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b40000012_c0_s13_use_e0_exclude_c0_s13 ? 8'd132 : {{1{1'b0}}, direct_out_b40000012_c0_s12_use_e0_exclude_c0_s12});
wire [7:0] direct_out_b40000012_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b40000012_c0_s14_use_e0_exclude_c0_s14 + 8'd6);
wire [31:0] direct_out_b40000012_c0_s16_use_e0_exclude_c0_s16 = {{24{1'b0}}, direct_out_b40000012_c0_s15_use_e0_exclude_c0_s15};
wire blk40000013_r0_live = blk40000013_r0_token_q;
wire direct_out_b40000013_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{31{1'b0}}, initial_r4132_read}) != $unsigned(32'd1));
wire blk40000014_r0_live = blk40000014_r0_token_q;
wire blk40000014_r0_c0_commit = (blk40000014_r0_live & stream_pin_endpoint1_available);
wire blk40000015_r0_live = blk40000015_r0_token_q;
wire [1:0] blk40000015_commit = {1'd0, blk40000015_r0_live};
wire direct_out_b40000015_c0_s2_use_e0_exclude_c0_s2;
wire blk40000016_r0_live = blk40000016_r0_token_q;
wire blk40000016_r0_c0_commit;
wire [1:0] blk40000016_commit = {1'd0, blk40000016_r0_c0_commit};
wire [3:0] direct_out_b40000016_c0_s0_use_e0_exclude_c0_s0;
wire blk40000016_c0_branch_use_e0 = ($unsigned(32'd11) < $unsigned({{28{1'b0}}, direct_out_b40000016_c0_s0_use_e0_exclude_c0_s0}));
wire blk40000017_r0_live = blk40000017_r0_token_q;
wire [31:0] direct_out_b40000017_c0_s0_use_e0_exclude_c0_s0;
wire blk40000017_c0_branch_use_e0 = ($unsigned(direct_out_b40000017_c0_s0_use_e0_exclude_c0_s0) < $unsigned(32'd3));
wire blk40000018_r0_live = blk40000018_r0_token_q;
wire [1:0] blk40000018_commit = {1'd0, blk40000018_r0_live};
wire [11:0] direct_out_b40000018_c0_s1_use_e0_exclude_c0_s1;
wire blk40000018_c0_branch_use_e0 = (|{{20{1'b0}}, direct_out_b40000018_c0_s1_use_e0_exclude_c0_s1});
wire blk40000019_r0_live = blk40000019_r0_token_q;
wire blk40000019_c0_branch_use_e0;
wire blk40000019_c0_branch_0f_use_e0;
wire blk40000019_c0_branch_1t_use_e0;
wire blk40000019_c0_branch_1f_use_e0;
wire blk40000021_r0_live = blk40000021_r0_token_q;
wire blk40000021_r0_c0_commit = (blk40000021_r0_live & stream_pin_endpoint10_available);
wire [31:0] initial_r4102_read;
wire [31:0] initial_r4103_read;
wire [31:0] initial_r4104_read;
wire [31:0] initial_r4105_read;
wire [31:0] initial_r4106_read;
wire [31:0] initial_r4122_read;
wire [31:0] initial_r4126_read;
wire [31:0] initial_r4128_read;
wire initial_r4129_read;
wire initial_r4130_read;
wire blk40000022_r0_live = blk40000022_r0_token_q;
wire [1:0] blk40000022_commit = {1'd0, blk40000022_r0_live};
wire [27:0] direct_out_b40000022_c0_s0_use_e0_exclude_c0_s0;
wire [3:0] direct_out_b40000022_c0_s1_use_e0_exclude_c0_s1 = direct_out_b40000022_c0_s0_use_e0_exclude_c0_s0[3:0];
wire direct_out_b40000022_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(32'd3) < $unsigned({{28{1'b0}}, direct_out_b40000022_c0_s1_use_e0_exclude_c0_s1}));
wire [31:0] direct_out_b40000022_c0_s3_use_e0_exclude_c0_s3;
wire [8:0] direct_out_b40000022_c0_s4_use_e0_exclude_c0_s4 = direct_out_b40000022_c0_s3_use_e0_exclude_c0_s3[8:0];
wire [21:0] direct_out_b40000022_c0_s5_use_e0_exclude_c0_s5;
wire [9:0] direct_out_b40000022_c0_s6_use_e0_exclude_c0_s6 = direct_out_b40000022_c0_s5_use_e0_exclude_c0_s5[9:0];
wire direct_out_b40000022_c0_s7_use_e0_exclude_c0_s7 = (!(|{{23{1'b0}}, direct_out_b40000022_c0_s4_use_e0_exclude_c0_s4}));
wire [8:0] direct_out_b40000022_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b40000022_c0_s7_use_e0_exclude_c0_s7 ? 9'd273 : direct_out_b40000022_c0_s4_use_e0_exclude_c0_s4);
wire direct_out_b40000022_c0_s9_use_e0_exclude_c0_s9;
wire [8:0] direct_out_b40000022_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b40000022_c0_s9_use_e0_exclude_c0_s9 ? 9'd12 : direct_out_b40000022_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b40000022_c0_s11_use_e0_exclude_c0_s11 = (!(|{{22{1'b0}}, direct_out_b40000022_c0_s6_use_e0_exclude_c0_s6}));
wire [9:0] direct_out_b40000022_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b40000022_c0_s11_use_e0_exclude_c0_s11 ? {{1{1'b0}}, direct_out_b40000022_c0_s10_use_e0_exclude_c0_s10} : direct_out_b40000022_c0_s6_use_e0_exclude_c0_s6);
wire [10:0] direct_out_b40000022_c0_s13_use_e0_exclude_c0_s13 = ({{1{1'b0}}, direct_out_b40000022_c0_s12_use_e0_exclude_c0_s12} + 11'd2047);
wire [11:0] direct_out_b40000022_c0_s14_use_e0_exclude_c0_s14 = ({{1{(($signed(direct_out_b40000022_c0_s13_use_e0_exclude_c0_s13) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b40000022_c0_s13_use_e0_exclude_c0_s13} << 1);
wire [3:0] direct_out_b40000022_c0_s15_use_e0_exclude_c0_s15;
wire direct_out_b40000022_c0_s16_use_e0_exclude_c0_s16 = direct_out_b40000022_c0_s15_use_e0_exclude_c0_s15[0];
wire [11:0] direct_out_b40000022_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b40000022_c0_s16_use_e0_exclude_c0_s16 ? direct_out_b40000022_c0_s14_use_e0_exclude_c0_s14 : {{1{(($signed(direct_out_b40000022_c0_s13_use_e0_exclude_c0_s13) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b40000022_c0_s13_use_e0_exclude_c0_s13});
wire [9:0] direct_out_b40000022_c0_s18_use_e0_exclude_c0_s18;
wire [31:0] direct_out_b40000022_c0_s19_use_e0_exclude_c0_s19 = ({{20{(($signed(direct_out_b40000022_c0_s17_use_e0_exclude_c0_s17) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b40000022_c0_s17_use_e0_exclude_c0_s17} + {{22{1'b0}}, direct_out_b40000022_c0_s18_use_e0_exclude_c0_s18});
wire blk40000022_c0_branch_use_e0 = ($unsigned(direct_out_b40000022_c0_s19_use_e0_exclude_c0_s19) < $unsigned({{23{1'b0}}, direct_out_b40000022_c0_s10_use_e0_exclude_c0_s10}));
wire blk40000023_r0_live = blk40000023_r0_token_q;
wire blk40000023_r0_c0_commit = (blk40000023_r0_live & stream_pin_endpoint10_available);
wire [2:0] direct_out_b40000023_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b40000023_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b40000023_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b40000023_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b40000023_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b40000023_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b40000023_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b40000023_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b40000023_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b40000023_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b40000023_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b40000023_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b40000023_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b40000023_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b40000023_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b40000023_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b40000023_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b40000023_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b40000023_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b40000023_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b40000023_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b40000023_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b40000023_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b40000023_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b40000023_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b40000023_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b40000023_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b40000023_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b40000023_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b40000023_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b40000023_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b40000023_c0_s13_use_e0_exclude_c0_s13 + 8'd2);
wire [31:0] direct_out_b40000023_c0_s15_use_e0_exclude_c0_s15 = {{24{1'b0}}, direct_out_b40000023_c0_s14_use_e0_exclude_c0_s14};
wire blk40000024_r0_live = blk40000024_r0_token_q;
wire [1:0] direct_out_b40000024_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b40000024_c0_s2_use_e0_exclude_c0_s2 = direct_out_b40000024_c0_s1_use_e0_exclude_c0_s1[0];
wire [31:0] direct_out_b40000024_c0_s3_use_e0_exclude_c0_s3;
wire [7:0] direct_out_b40000024_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b40000024_c0_s3_use_e0_exclude_c0_s3 >> 24);
wire direct_out_b40000024_c0_s5_use_e0_exclude_c0_s5 = direct_out_b40000024_c0_s4_use_e0_exclude_c0_s4[0];
wire blk40000025_r0_live = blk40000025_r0_token_q;
wire blk40000027_r0_live = blk40000027_r0_token_q;
wire blk40000027_r0_c0_active = (blk40000027_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk40000027_r0_c1_active = (blk40000027_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk40000027_r0_c2_active = (blk40000027_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk40000027_r0_c3_active = (blk40000027_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [3:0] blk40000027_commit = {blk40000027_r0_c3_active, blk40000027_r0_c2_active, blk40000027_r0_c1_active, blk40000027_r0_c0_active};
wire [14:0] direct_out_b40000027_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b40000027_c2_s2_use_e2_exclude_c2_s2;
wire direct_out_b40000027_c2_s3_use_e2_exclude_c2_s3 = ($signed(32'd4294967295) < $signed(direct_out_b40000027_c2_s2_use_e2_exclude_c2_s2));
wire direct_out_b40000027_c2_s4_use_e2_exclude_c2_s4;
wire blk40000028_r0_live = blk40000028_r0_token_q;
wire blk40000028_r0_c0_active = (blk40000028_r0_live & (!scalar_stage_r0[0]));
wire blk40000028_r0_c1_active = (blk40000028_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk40000028_r0_c2_active = (blk40000028_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk40000028_commit = {blk40000028_r0_c2_active, blk40000028_r0_c1_active, blk40000028_r0_c0_active};
wire [5:0] direct_out_b40000028_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b40000028_c0_s1_use_e0_exclude_c0_s1 = ({{2{1'b0}}, direct_out_b40000028_c0_s0_use_e0_exclude_c0_s0} << 2);
wire [10:0] direct_out_b40000028_c0_s2_use_e0_exclude_c0_s2 = ({{5{1'b0}}, direct_out_b40000028_c0_s0_use_e0_exclude_c0_s0} << 5);
wire [13:0] direct_out_b40000028_c0_s3_use_e0_exclude_c0_s3 = ({{6{1'b0}}, direct_out_b40000028_c0_s1_use_e0_exclude_c0_s1} + 14'd8072);
wire [10:0] direct_out_b40000028_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b40000028_c0_s2_use_e0_exclude_c0_s2 | 11'd12);
wire blk40000029_r0_live = blk40000029_r0_token_q;
wire blk40000029_r0_c0_active = (blk40000029_r0_live & (!scalar_stage_r0[0]));
wire blk40000029_r0_c1_active = (blk40000029_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk40000029_r0_c2_active = (blk40000029_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk40000029_commit = {blk40000029_r0_c2_active, blk40000029_r0_c1_active, blk40000029_r0_c0_active};
wire [5:0] initial_r4202_read;
wire [6:0] initial_r4203_read;
wire [6:0] direct_out_b40000029_c0_s4_use_e0_exclude_c0_s4 = (initial_r4203_read + 7'd1);
wire [1:0] direct_out_b40000029_c1_s1_use_e1_exclude_c1_s1;
wire direct_out_b40000029_c1_s2_use_e1_exclude_c1_s2 = (!(|{{30{1'b0}}, direct_out_b40000029_c1_s1_use_e1_exclude_c1_s1}));
wire direct_out_b40000029_c1_s3_use_e1_exclude_c1_s3;
wire direct_out_b40000029_c1_s4_use_e1_exclude_c1_s4 = (direct_out_b40000029_c1_s3_use_e1_exclude_c1_s3 | direct_out_b40000029_c1_s2_use_e1_exclude_c1_s2);
wire blk40000030_r0_live = blk40000030_r0_token_q;
wire blk40000030_r0_c0_active = (blk40000030_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk40000030_r0_c1_active = (blk40000030_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk40000030_r0_c2_active = (blk40000030_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk40000030_r0_c3_active = (blk40000030_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [3:0] blk40000030_commit = {blk40000030_r0_c3_active, blk40000030_r0_c2_active, blk40000030_r0_c1_active, blk40000030_r0_c0_active};
wire [11:0] initial_r4209_read;
wire [11:0] direct_out_b40000030_c0_s0_use_e0_exclude_c0_s0 = (initial_r4209_read + 12'd4092);
wire [9:0] direct_out_b40000030_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, initial_r4209_read} >> 2);
wire [9:0] direct_out_b40000030_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b40000030_c0_s0_use_e0_exclude_c0_s0} >> 2);
wire [31:0] direct_out_b40000030_c1_s1_use_e1_exclude_c1_s1;
wire [27:0] direct_out_b40000030_c1_s2_use_e1_exclude_c1_s2 = (direct_out_b40000030_c1_s1_use_e1_exclude_c1_s1[27:0] & 28'd268431360);
wire [31:0] direct_out_b40000030_c2_s0_use_e2_exclude_c2_s0;
wire [7:0] direct_out_b40000030_c2_s1_use_e2_exclude_c2_s1 = direct_out_b40000030_c2_s0_use_e2_exclude_c2_s0[7:0];
wire [27:0] direct_out_b40000030_c2_s2_use_e2_exclude_c2_s2;
wire blk40000030_c2_branch_use_e2 = (!(|{{4{1'b0}}, direct_out_b40000030_c2_s2_use_e2_exclude_c2_s2}));
wire blk40000031_r0_live = blk40000031_r0_token_q;
wire blk40000036_r0_live = blk40000036_r0_token_q;
wire blk40000036_r0_c0_active = (blk40000036_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk40000036_r0_c1_active = (blk40000036_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk40000036_r0_c2_active = (blk40000036_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk40000036_r0_c3_active = (blk40000036_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire blk40000036_r0_c4_active = (blk40000036_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd4)));
wire [4:0] blk40000036_commit = {blk40000036_r0_c4_active, blk40000036_r0_c3_active, blk40000036_r0_c2_active, blk40000036_r0_c1_active, blk40000036_r0_c0_active};
wire [9:0] direct_out_b40000036_c0_s0_use_e0_exclude_c0_s0;
wire [9:0] direct_out_b40000036_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b40000036_c0_s0_use_e0_exclude_c0_s0 | 10'd5);
wire [9:0] direct_out_b40000036_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b40000036_c0_s0_use_e0_exclude_c0_s0 | 10'd6);
wire [14:0] direct_out_b40000036_c1_s0_use_e1_exclude_c1_s0;
wire blk40000036_c3_branch_use_e3;
wire blk40000037_r0_live = blk40000037_r0_token_q;
wire blk40000037_r0_c0_active = (blk40000037_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk40000037_r0_c1_active = (blk40000037_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk40000037_r0_c2_active = (blk40000037_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk40000037_r0_c3_active = (blk40000037_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [3:0] blk40000037_commit = {blk40000037_r0_c3_active, blk40000037_r0_c2_active, blk40000037_r0_c1_active, blk40000037_r0_c0_active};
wire [31:0] direct_out_b40000037_c1_s0_use_e1_exclude_c1_s0;
wire [15:0] direct_out_b40000037_c1_s1_use_e1_exclude_c1_s1 = direct_out_b40000037_c1_s0_use_e1_exclude_c1_s0[15:0];
wire direct_out_b40000037_c1_s2_use_e1_exclude_c1_s2 = (!(|{{16{1'b0}}, direct_out_b40000037_c1_s1_use_e1_exclude_c1_s1}));
wire direct_out_b40000037_c2_s1_use_e2_exclude_c2_s1;
wire direct_out_b40000037_c2_s2_use_e2_exclude_c2_s2 = ($unsigned({{31{1'b0}}, direct_out_b40000037_c2_s1_use_e2_exclude_c2_s1}) != $unsigned(32'd1));
wire blk40000038_r0_live = blk40000038_r0_token_q;
wire blk40000038_r0_c0_active = (blk40000038_r0_live & (!scalar_stage_r0[0]));
wire blk40000038_r0_c1_active = (blk40000038_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk40000038_r0_c2_active = (blk40000038_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk40000038_commit = {blk40000038_r0_c2_active, blk40000038_r0_c1_active, blk40000038_r0_c0_active};
wire [1:0] direct_out_b40000038_c1_s1_use_e1_exclude_c1_s1;
wire direct_out_b40000038_c1_s2_use_e1_exclude_c1_s2 = ($unsigned({{30{1'b0}}, direct_out_b40000038_c1_s1_use_e1_exclude_c1_s1}) == $unsigned(32'd3));
wire direct_out_b40000038_c1_s3_use_e1_exclude_c1_s3;
wire direct_out_b40000038_c1_s4_use_e1_exclude_c1_s4 = (direct_out_b40000038_c1_s3_use_e1_exclude_c1_s3 & direct_out_b40000038_c1_s2_use_e1_exclude_c1_s2);
wire direct_out_b40000038_c1_s5_use_e1_exclude_c1_s5;
wire blk40000038_c1_branch_use_e1 = (!direct_out_b40000038_c1_s5_use_e1_exclude_c1_s5);
wire blk40000039_r0_live = blk40000039_r0_token_q;
wire blk40000040_r0_live = blk40000040_r0_token_q;
wire blk40000040_r0_c0_active = (blk40000040_r0_live & (!scalar_stage_r0[0]));
wire blk40000040_r0_c1_active = (blk40000040_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk40000040_r0_c2_active = (blk40000040_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk40000040_commit = {blk40000040_r0_c2_active, blk40000040_r0_c1_active, blk40000040_r0_c0_active};
wire blk40000041_r0_live = blk40000041_r0_token_q;
wire blk40000041_r0_c0_active = (blk40000041_r0_live & (!scalar_stage_r0[0]));
wire blk40000041_r0_c1_active = (blk40000041_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire [1:0] blk40000041_commit = {blk40000041_r0_c1_active, blk40000041_r0_c0_active};
wire blk40000042_r0_live = blk40000042_r0_token_q;
wire blk40000042_c0_branch_use_e0;
wire blk40000043_r0_live = blk40000043_r0_token_q;
wire [1:0] blk40000043_commit = {1'd0, blk40000043_r0_live};
wire blk40000044_r0_live = blk40000044_r0_token_q;
wire blk40000044_r0_c0_active = (blk40000044_r0_live & (!scalar_stage_r0[0]));
wire blk40000044_r0_c1_active = (blk40000044_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire [1:0] blk40000044_commit = {blk40000044_r0_c1_active, blk40000044_r0_c0_active};
wire blk40000045_r0_live = blk40000045_r0_token_q;
wire blk40000045_c0_branch_use_e0;
wire blk40000045_c0_branch_0f_use_e0;
wire blk40000045_c0_branch_1t_use_e0;
wire blk40000045_c0_branch_1f_use_e0;
wire blk40000048_r0_live = blk40000048_r0_token_q;
wire blk40000048_c0_branch_use_e0 = ($unsigned({{26{1'b0}}, initial_r4202_read}) != $unsigned(32'd41));
wire blk40000049_r0_live = blk40000049_r0_token_q;
wire blk40000049_c0_branch_use_e0;
wire blk40000049_c0_branch_0f_use_e0;
wire blk40000049_c0_branch_1t_use_e0;
wire blk40000049_c0_branch_1f_use_e0;
wire blk40000050_r0_live = blk40000050_r0_token_q;
wire [5:0] direct_out_b40000050_c0_s0_use_e0_exclude_c0_s0 = (initial_r4202_read + 6'd1);
wire [11:0] direct_out_b40000050_c0_s2_use_e0_exclude_c0_s2 = (initial_r4209_read + 12'd32);
wire blk40000051_r0_live = blk40000051_r0_token_q;
wire blk40000051_r0_c0_commit = (blk40000051_r0_live & stream_pin_endpoint10_available);
wire [2:0] direct_out_b40000051_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b40000051_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b40000051_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b40000051_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b40000051_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b40000051_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b40000051_c0_s2_use_e0_exclude_c0_s2 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b40000051_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b40000051_c0_s3_use_e0_exclude_c0_s3 ? 6'd44 : {{1{1'b0}}, direct_out_b40000051_c0_s4_use_e0_exclude_c0_s4});
wire direct_out_b40000051_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, direct_out_b40000051_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b40000051_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b40000051_c0_s6_use_e0_exclude_c0_s6 ? 7'd66 : {{1{1'b0}}, direct_out_b40000051_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b40000051_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b40000051_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b40000051_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b40000051_c0_s8_use_e0_exclude_c0_s8 ? 7'd88 : direct_out_b40000051_c0_s7_use_e0_exclude_c0_s7);
wire direct_out_b40000051_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b40000051_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b40000051_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b40000051_c0_s10_use_e0_exclude_c0_s10 ? 7'd110 : direct_out_b40000051_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b40000051_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b40000051_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b40000051_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b40000051_c0_s12_use_e0_exclude_c0_s12 ? 8'd132 : {{1{1'b0}}, direct_out_b40000051_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b40000051_c0_s14_use_e0_exclude_c0_s14;
wire [31:0] direct_out_b40000051_c0_s15_use_e0_exclude_c0_s15 = {{24{1'b0}}, direct_out_b40000051_c0_s14_use_e0_exclude_c0_s14};
wire blk40000052_r0_live = blk40000052_r0_token_q;
wire [1:0] blk40000052_commit = {1'd0, blk40000052_r0_live};
wire blk40000053_r0_live = blk40000053_r0_token_q;
wire blk40000053_r0_c0_active = (blk40000053_r0_live & (!scalar_stage_r0[0]));
wire blk40000053_r0_c1_active = (blk40000053_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk40000053_r0_c2_active = (blk40000053_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk40000053_commit = {blk40000053_r0_c2_active, blk40000053_r0_c1_active, blk40000053_r0_c0_active};
wire direct_out_b40000053_c1_s1_use_e1_exclude_c1_s1;
wire [1:0] direct_out_b40000053_c1_s2_use_e1_exclude_c1_s2;
wire [1:0] direct_out_b40000053_c1_s3_use_e1_exclude_c1_s3 = (direct_out_b40000053_c1_s1_use_e1_exclude_c1_s1 ? direct_out_b40000053_c1_s2_use_e1_exclude_c1_s2 : 2'd0);
wire blk40000053_c1_branch_use_e1 = (|{{30{1'b0}}, direct_out_b40000053_c1_s3_use_e1_exclude_c1_s3});
wire blk40000055_r0_live = blk40000055_r0_token_q;
wire blk40000055_r0_c0_active = (blk40000055_r0_live & (!scalar_stage_r0[0]));
wire blk40000055_r0_c1_active = (blk40000055_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk40000055_r0_c2_active = (blk40000055_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk40000055_commit = {blk40000055_r0_c2_active, blk40000055_r0_c1_active, blk40000055_r0_c0_active};
wire direct_out_b40000055_c0_s0_use_e0_exclude_c0_s0;
wire [12:0] direct_out_b40000055_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b40000055_c0_s0_use_e0_exclude_c0_s0 ? 13'd5384 : 13'd2696);
wire blk40000056_r0_live = blk40000056_r0_token_q;
wire blk40000056_r0_c0_active = (blk40000056_r0_live & (!(|scalar_stage_r0)));
wire blk40000056_r0_c1_active = (blk40000056_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk40000056_r0_c2_active = (blk40000056_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk40000056_r0_c3_active = (blk40000056_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk40000056_r0_c4_active = (blk40000056_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk40000056_r0_c5_active = (blk40000056_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk40000056_r0_c6_active = (blk40000056_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk40000056_r0_c7_active = (blk40000056_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk40000056_r0_c8_active = (blk40000056_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire blk40000056_r0_c9_active = (blk40000056_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd9)));
wire blk40000056_r0_c10_active = (blk40000056_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd10)));
wire [10:0] blk40000056_commit = {blk40000056_r0_c10_active, blk40000056_r0_c9_active, blk40000056_r0_c8_active, blk40000056_r0_c7_active, blk40000056_r0_c6_active, blk40000056_r0_c5_active, blk40000056_r0_c4_active, blk40000056_r0_c3_active, blk40000056_r0_c2_active, blk40000056_r0_c1_active, blk40000056_r0_c0_active};
wire [12:0] direct_out_b40000056_c0_s1_use_e0_exclude_c0_s1;
wire [10:0] direct_out_b40000056_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, direct_out_b40000056_c0_s1_use_e0_exclude_c0_s1} >> 2);
wire [12:0] direct_out_b40000056_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b40000056_c0_s1_use_e0_exclude_c0_s1 + 13'd4);
wire [10:0] direct_out_b40000056_c0_s5_use_e0_exclude_c0_s5 = ({{1{1'b0}}, direct_out_b40000056_c0_s4_use_e0_exclude_c0_s4} >> 2);
wire [12:0] direct_out_b40000056_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b40000056_c0_s1_use_e0_exclude_c0_s1 + 13'd8);
wire [10:0] direct_out_b40000056_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b40000056_c0_s6_use_e0_exclude_c0_s6} >> 2);
wire [12:0] direct_out_b40000056_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b40000056_c0_s1_use_e0_exclude_c0_s1 + 13'd12);
wire [10:0] direct_out_b40000056_c0_s9_use_e0_exclude_c0_s9 = ({{1{1'b0}}, direct_out_b40000056_c0_s8_use_e0_exclude_c0_s8} >> 2);
wire [12:0] direct_out_b40000056_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b40000056_c0_s1_use_e0_exclude_c0_s1 + 13'd16);
wire [10:0] direct_out_b40000056_c0_s11_use_e0_exclude_c0_s11 = ({{1{1'b0}}, direct_out_b40000056_c0_s10_use_e0_exclude_c0_s10} >> 2);
wire [12:0] direct_out_b40000056_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b40000056_c0_s1_use_e0_exclude_c0_s1 + 13'd20);
wire [10:0] direct_out_b40000056_c0_s13_use_e0_exclude_c0_s13 = ({{1{1'b0}}, direct_out_b40000056_c0_s12_use_e0_exclude_c0_s12} >> 2);
wire [12:0] direct_out_b40000056_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b40000056_c0_s1_use_e0_exclude_c0_s1 + 13'd24);
wire [10:0] direct_out_b40000056_c0_s15_use_e0_exclude_c0_s15 = ({{1{1'b0}}, direct_out_b40000056_c0_s14_use_e0_exclude_c0_s14} >> 2);
wire [12:0] direct_out_b40000056_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b40000056_c0_s1_use_e0_exclude_c0_s1 + 13'd28);
wire [10:0] direct_out_b40000056_c0_s17_use_e0_exclude_c0_s17 = ({{1{1'b0}}, direct_out_b40000056_c0_s16_use_e0_exclude_c0_s16} >> 2);
wire blk40000057_r0_live = blk40000057_r0_token_q;
wire blk40000057_c0_branch_use_e0;
wire blk40000057_c0_branch_1t_use_e0;
wire blk40000057_c0_branch_1f_use_e0;
wire blk40000057_c0_branch_0f_use_e0;
wire blk40000058_r0_live = blk40000058_r0_token_q;
wire [30:0] direct_out_b40000058_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000058_c0_s1_use_e0_exclude_c0_s1 = direct_out_b40000058_c0_s0_use_e0_exclude_c0_s0[0];
wire direct_out_b40000058_c0_s2_use_e0_exclude_c0_s2;
wire blk40000060_r0_live = blk40000060_r0_token_q;
wire blk40000060_r0_c0_commit = (blk40000060_r0_live & stream_pin_endpoint1_available);
wire blk40000062_r0_live = blk40000062_r0_token_q;
wire [1:0] direct_out_b40000062_c0_s0_use_e0_exclude_c0_s0;
wire blk40000062_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, direct_out_b40000062_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd3));
wire blk40000063_r0_live = blk40000063_r0_token_q;
wire [31:0] direct_out_b40000063_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000063_c0_s1_use_e0_exclude_c0_s1 = direct_out_b40000063_c0_s0_use_e0_exclude_c0_s0[0];
wire direct_out_b40000063_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b40000063_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{31{1'b0}}, initial_r4131_read}) == $unsigned({{31{1'b0}}, direct_out_b40000063_c0_s2_use_e0_exclude_c0_s2}));
wire blk40000063_c0_branch_use_e0 = (!direct_out_b40000063_c0_s3_use_e0_exclude_c0_s3);
wire blk40000063_c0_branch_1f_use_e0 = (!direct_out_b40000063_c0_s2_use_e0_exclude_c0_s2);
wire blk40000066_r0_live = blk40000066_r0_token_q;
wire blk40000066_r0_c0_active = (blk40000066_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk40000066_r0_c1_active = (blk40000066_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk40000066_r0_c2_active = (blk40000066_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk40000066_r0_c3_active = (blk40000066_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [3:0] blk40000066_commit = {blk40000066_r0_c3_active, blk40000066_r0_c2_active, blk40000066_r0_c1_active, blk40000066_r0_c0_active};
wire blk40000067_r0_live = blk40000067_r0_token_q;
wire [1:0] direct_out_b40000067_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000067_c0_s1_use_e0_exclude_c0_s1 = direct_out_b40000067_c0_s0_use_e0_exclude_c0_s0[0];
wire blk40000068_r0_live = blk40000068_r0_token_q;
wire [1:0] blk40000068_commit = {1'd0, blk40000068_r0_live};
wire direct_out_b40000068_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint2_offer_credit);
wire blk40000069_r0_live = blk40000069_r0_token_q;
wire blk40000069_r0_c0_commit = (blk40000069_r0_live & stream_pin_endpoint2_available);
wire blk40000070_r0_live = blk40000070_r0_token_q;
wire [1:0] direct_out_b40000070_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000070_c0_s2_use_e0_exclude_c0_s2 = (|{{30{1'b0}}, direct_out_b40000070_c0_s0_use_e0_exclude_c0_s0});
wire blk40000071_r0_live = blk40000071_r0_token_q;
wire [1:0] blk40000071_commit = {1'd0, blk40000071_r0_live};
wire direct_out_b40000071_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint5_offer_credit);
wire blk40000072_r0_live = blk40000072_r0_token_q;
wire blk40000072_r0_c0_commit = (blk40000072_r0_live & stream_pin_endpoint5_available);
wire blk40000073_r0_live = blk40000073_r0_token_q;
wire direct_out_b40000073_c0_s1_use_e0_exclude_c0_s1;
wire blk40000074_r0_live = blk40000074_r0_token_q;
wire [1:0] blk40000074_commit = {1'd0, blk40000074_r0_live};
wire blk40000075_r0_live = blk40000075_r0_token_q;
wire [1:0] direct_out_b40000075_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000075_c0_s2_use_e0_exclude_c0_s2 = (|{{30{1'b0}}, direct_out_b40000075_c0_s0_use_e0_exclude_c0_s0});
wire blk40000076_r0_live = blk40000076_r0_token_q;
wire [1:0] blk40000076_commit = {1'd0, blk40000076_r0_live};
wire direct_out_b40000076_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b40000076_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b40000076_c0_s2_use_e0_exclude_c0_s2 & stream_pin_endpoint8_offer_credit);
wire blk40000077_r0_live = blk40000077_r0_token_q;
wire [1:0] blk40000077_commit = {1'd0, blk40000077_r0_live};
wire direct_out_b40000077_c0_s2_use_e0_exclude_c0_s2;
wire blk40000078_r0_live = blk40000078_r0_token_q;
wire [31:0] direct_out_b40000078_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000078_c0_s1_use_e0_exclude_c0_s1 = direct_out_b40000078_c0_s0_use_e0_exclude_c0_s0[0];
wire direct_out_b40000078_c0_s3_use_e0_exclude_c0_s3;
wire blk40000079_r0_live = blk40000079_r0_token_q;
wire [1:0] blk40000079_commit = {1'd0, blk40000079_r0_live};
wire direct_out_b40000079_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000079_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b40000079_c0_s0_use_e0_exclude_c0_s0 | initial_r4130_read);
wire direct_out_b40000079_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b40000079_c0_s3_use_e0_exclude_c0_s3 = (!direct_out_b40000079_c0_s2_use_e0_exclude_c0_s2);
wire blk40000080_r0_live = blk40000080_r0_token_q;
wire [1:0] blk40000080_commit = {1'd0, blk40000080_r0_live};
wire [5:0] direct_out_b40000080_c0_s0_use_e0_exclude_c0_s0 = (initial_r4129_read ? 6'd42 : 6'd0);
wire [10:0] direct_out_b40000080_c0_s1_use_e0_exclude_c0_s1 = ({{5{1'b0}}, direct_out_b40000080_c0_s0_use_e0_exclude_c0_s0} << 5);
wire [7:0] direct_out_b40000080_c0_s2_use_e0_exclude_c0_s2 = ({{2{1'b0}}, direct_out_b40000080_c0_s0_use_e0_exclude_c0_s0} << 2);
wire [10:0] direct_out_b40000080_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b40000080_c0_s1_use_e0_exclude_c0_s1 | 11'd24);
wire blk40000081_r0_live = blk40000081_r0_token_q;
wire [7:0] initial_r4356_read;
wire [7:0] direct_out_b40000081_c0_s0_use_e0_exclude_c0_s0 = (initial_r4356_read + 8'd4);
wire [6:0] initial_r4355_read;
wire [6:0] direct_out_b40000081_c0_s1_use_e0_exclude_c0_s1 = (initial_r4355_read + 7'd1);
wire [11:0] initial_r4360_read;
wire [11:0] direct_out_b40000081_c0_s2_use_e0_exclude_c0_s2 = (initial_r4360_read + 12'd32);
wire blk40000081_c0_branch_use_e0 = ($unsigned({{24{1'b0}}, direct_out_b40000081_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd168));
wire blk40000082_r0_live = blk40000082_r0_token_q;
wire [1:0] blk40000082_commit = {1'd0, blk40000082_r0_live};
wire direct_out_b40000082_c0_s0_use_e0_exclude_c0_s0 = (!initial_r4129_read);
wire blk40000082_c0_branch_use_e0;
wire initial_r4357_read;
wire blk40000082_c0_branch_1f_use_e0 = (!initial_r4357_read);
wire blk40000082_c0_branch_0f_use_e0;
wire [31:0] initial_r4359_read;
wire [6:0] initial_r4358_read;
wire blk40000083_r0_live = blk40000083_r0_token_q;
wire blk40000083_r0_c0_active = (blk40000083_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk40000083_r0_c1_active = (blk40000083_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk40000083_r0_c2_active = (blk40000083_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk40000083_r0_c3_active = (blk40000083_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [3:0] blk40000083_commit = {blk40000083_r0_c3_active, blk40000083_r0_c2_active, blk40000083_r0_c1_active, blk40000083_r0_c0_active};
wire [31:0] direct_out_b40000083_c0_s0_use_e0_exclude_c0_s0;
wire [13:0] direct_out_b40000083_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b40000083_c0_s0_use_e0_exclude_c0_s0[13:0] + 14'd8072);
wire [11:0] direct_out_b40000083_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b40000083_c0_s1_use_e0_exclude_c0_s1} >> 2);
wire [1:0] direct_out_b40000083_c1_s1_use_e1_exclude_c1_s1;
wire direct_out_b40000083_c1_s2_use_e1_exclude_c1_s2 = (!(|{{30{1'b0}}, direct_out_b40000083_c1_s1_use_e1_exclude_c1_s1}));
wire direct_out_b40000083_c2_s1_use_e2_exclude_c2_s1;
wire blk40000086_r0_live = blk40000086_r0_token_q;
wire direct_out_b40000086_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{31{1'b0}}, initial_r4129_read}) != $unsigned(32'd1));
wire blk40000087_r0_live = blk40000087_r0_token_q;
wire [1:0] blk40000087_commit = {1'd0, blk40000087_r0_live};
wire blk40000089_r0_live = blk40000089_r0_token_q;
wire [1:0] blk40000089_commit = {1'd0, blk40000089_r0_live};
wire direct_out_b40000089_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint3_offer_credit);
wire blk40000090_r0_live = blk40000090_r0_token_q;
wire blk40000090_r0_c0_active = (blk40000090_r0_live & (!(|scalar_stage_r0)));
wire blk40000090_r0_c1_active = (blk40000090_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk40000090_r0_c2_active = (blk40000090_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk40000090_r0_c3_active = (blk40000090_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk40000090_r0_c4_active = (blk40000090_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk40000090_r0_c5_active = (blk40000090_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk40000090_r0_c6_active = (blk40000090_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk40000090_r0_c7_active = (blk40000090_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk40000090_r0_c8_active = (blk40000090_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire blk40000090_r0_c9_active = (blk40000090_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd9)));
wire [9:0] blk40000090_commit = {blk40000090_r0_c9_active, blk40000090_r0_c8_active, blk40000090_r0_c7_active, blk40000090_r0_c6_active, blk40000090_r0_c5_active, blk40000090_r0_c4_active, blk40000090_r0_c3_active, blk40000090_r0_c2_active, blk40000090_r0_c1_active, blk40000090_r0_c0_active};
wire [9:0] direct_out_b40000090_c0_s0_use_e0_exclude_c0_s0;
wire [9:0] direct_out_b40000090_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b40000090_c0_s0_use_e0_exclude_c0_s0 | 10'd5);
wire [9:0] direct_out_b40000090_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b40000090_c0_s0_use_e0_exclude_c0_s0 | 10'd2);
wire [9:0] direct_out_b40000090_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b40000090_c0_s0_use_e0_exclude_c0_s0 | 10'd6);
wire [31:0] direct_out_b40000090_c0_s6_use_e0_exclude_c0_s6;
wire [27:0] direct_out_b40000090_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b40000090_c0_s6_use_e0_exclude_c0_s6 >> 4);
wire [31:0] direct_out_b40000090_c0_s8_use_e0_exclude_c0_s8;
wire [31:0] direct_out_b40000090_c0_s9_use_e0_exclude_c0_s9 = ({{16{(($signed(direct_out_b40000090_c0_s8_use_e0_exclude_c0_s8[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b40000090_c0_s8_use_e0_exclude_c0_s8[15:0]} << 16);
wire [9:0] direct_out_b40000090_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b40000090_c0_s0_use_e0_exclude_c0_s0 | 10'd3);
wire [9:0] direct_out_b40000090_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b40000090_c0_s0_use_e0_exclude_c0_s0 | 10'd4);
wire [9:0] direct_out_b40000090_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b40000090_c0_s0_use_e0_exclude_c0_s0 | 10'd7);
wire [9:0] direct_out_b40000090_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b40000090_c0_s0_use_e0_exclude_c0_s0 + 10'd8);
wire [9:0] direct_out_b40000090_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b40000090_c0_s0_use_e0_exclude_c0_s0 + 10'd9);
wire [15:0] direct_out_b40000090_c0_s15_use_e0_exclude_c0_s15 = direct_out_b40000090_c0_s7_use_e0_exclude_c0_s7[15:0];
wire [24:0] direct_out_b40000090_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b40000090_c0_s9_use_e0_exclude_c0_s9[24:0] & 25'd33488896);
wire [24:0] direct_out_b40000090_c0_s17_use_e0_exclude_c0_s17 = ({{9{1'b0}}, direct_out_b40000090_c0_s15_use_e0_exclude_c0_s15} | direct_out_b40000090_c0_s16_use_e0_exclude_c0_s16);
wire [14:0] direct_out_b40000090_c1_s0_use_e1_exclude_c1_s0;
wire [31:0] direct_out_b40000090_c3_s1_use_e3_exclude_c3_s1;
wire blk40000091_r0_live = blk40000091_r0_token_q;
wire blk40000091_r0_c0_commit = (blk40000091_r0_live & stream_pin_endpoint3_available);
wire [31:0] direct_out_b40000091_c0_s0_use_e0_exclude_c0_s0;
wire blk40000092_r0_live = blk40000092_r0_token_q;
wire blk40000092_r0_c0_commit = (blk40000092_r0_live & stream_pin_endpoint6_available);
wire [31:0] direct_out_b40000092_c0_s0_use_e0_exclude_c0_s0;
wire blk40000093_r0_live = blk40000093_r0_token_q;
wire [1:0] blk40000093_commit = {1'd0, blk40000093_r0_live};
wire blk40000094_r0_live = blk40000094_r0_token_q;
wire blk40000094_r0_c0_active = (blk40000094_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk40000094_r0_c1_active = (blk40000094_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk40000094_r0_c2_active = (blk40000094_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk40000094_r0_c3_active = (blk40000094_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire blk40000094_r0_c4_active = (blk40000094_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd4)));
wire [4:0] blk40000094_commit = {blk40000094_r0_c4_active, blk40000094_r0_c3_active, blk40000094_r0_c2_active, blk40000094_r0_c1_active, blk40000094_r0_c0_active};
wire [11:0] direct_out_b40000094_c0_s0_use_e0_exclude_c0_s0 = (initial_r4360_read + 12'd4092);
wire [9:0] direct_out_b40000094_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, direct_out_b40000094_c0_s0_use_e0_exclude_c0_s0} >> 2);
wire direct_out_b40000094_c0_s3_use_e0_exclude_c0_s3 = ($unsigned(32'd41) < $unsigned({{25{1'b0}}, initial_r4355_read}));
wire [9:0] direct_out_b40000094_c0_s5_use_e0_exclude_c0_s5 = ({{1{1'b0}}, initial_r4360_read} >> 2);
wire [14:0] direct_out_b40000094_c1_s0_use_e1_exclude_c1_s0;
wire [31:0] direct_out_b40000094_c3_s3_use_e3_exclude_c3_s3;
wire blk40000094_c3_branch_use_e3 = ($signed(direct_out_b40000094_c3_s3_use_e3_exclude_c3_s3) < $signed(32'd1));
wire blk40000095_r0_live = blk40000095_r0_token_q;
wire blk40000095_r0_c0_commit = (blk40000095_r0_live & stream_pin_endpoint10_available);
wire [1:0] blk40000095_commit = {1'd0, blk40000095_r0_c0_commit};
wire [31:0] direct_out_b40000095_c0_s0_use_e0_exclude_c0_s0;
wire [3:0] direct_out_b40000095_c0_s1_use_e0_exclude_c0_s1 = direct_out_b40000095_c0_s0_use_e0_exclude_c0_s0[3:0];
wire direct_out_b40000095_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{28{1'b0}}, direct_out_b40000095_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd15));
wire [2:0] direct_out_b40000095_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b40000095_c0_s2_use_e0_exclude_c0_s2 ? 3'd6 : direct_out_b40000095_c0_s1_use_e0_exclude_c0_s1[2:0]);
wire direct_out_b40000095_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{29{1'b0}}, direct_out_b40000095_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd1));
wire direct_out_b40000095_c0_s5_use_e0_exclude_c0_s5 = ($unsigned({{29{1'b0}}, direct_out_b40000095_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd2));
wire [4:0] direct_out_b40000095_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b40000095_c0_s4_use_e0_exclude_c0_s4 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b40000095_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b40000095_c0_s5_use_e0_exclude_c0_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b40000095_c0_s6_use_e0_exclude_c0_s6});
wire direct_out_b40000095_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, direct_out_b40000095_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd3));
wire [6:0] direct_out_b40000095_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b40000095_c0_s8_use_e0_exclude_c0_s8 ? 7'd66 : {{1{1'b0}}, direct_out_b40000095_c0_s7_use_e0_exclude_c0_s7});
wire direct_out_b40000095_c0_s10_use_e0_exclude_c0_s10 = ($unsigned({{29{1'b0}}, direct_out_b40000095_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd4));
wire [6:0] direct_out_b40000095_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b40000095_c0_s10_use_e0_exclude_c0_s10 ? 7'd88 : direct_out_b40000095_c0_s9_use_e0_exclude_c0_s9);
wire direct_out_b40000095_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{29{1'b0}}, direct_out_b40000095_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd5));
wire [6:0] direct_out_b40000095_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b40000095_c0_s12_use_e0_exclude_c0_s12 ? 7'd110 : direct_out_b40000095_c0_s11_use_e0_exclude_c0_s11);
wire direct_out_b40000095_c0_s14_use_e0_exclude_c0_s14 = ($unsigned({{29{1'b0}}, direct_out_b40000095_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd6));
wire [7:0] direct_out_b40000095_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b40000095_c0_s14_use_e0_exclude_c0_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b40000095_c0_s13_use_e0_exclude_c0_s13});
wire [7:0] direct_out_b40000095_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b40000095_c0_s15_use_e0_exclude_c0_s15 + 8'd5);
wire [31:0] direct_out_b40000095_c0_s17_use_e0_exclude_c0_s17 = {{24{1'b0}}, direct_out_b40000095_c0_s16_use_e0_exclude_c0_s16};
wire blk40000096_r0_live = blk40000096_r0_token_q;
wire [1:0] blk40000096_commit = {1'd0, blk40000096_r0_live};
wire [31:0] direct_out_b40000096_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b40000096_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b40000096_c0_s2_use_e0_exclude_c0_s2 = ($signed(32'd4294967295) < $signed(direct_out_b40000096_c0_s1_use_e0_exclude_c0_s1));
wire direct_out_b40000096_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b40000096_c0_s2_use_e0_exclude_c0_s2 & initial_r4357_read);
wire direct_out_b40000096_c0_s5_use_e0_exclude_c0_s5 = ($signed(32'd24576) < $signed(direct_out_b40000096_c0_s0_use_e0_exclude_c0_s0));
wire [31:0] direct_out_b40000096_c0_s6_use_e0_exclude_c0_s6;
wire [6:0] direct_out_b40000096_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b40000096_c0_s4_use_e0_exclude_c0_s4 ? initial_r4358_read : initial_r4355_read);
wire direct_out_b40000096_c0_s9_use_e0_exclude_c0_s9;
wire [6:0] direct_out_b40000096_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b40000096_c0_s9_use_e0_exclude_c0_s9 ? initial_r4358_read : direct_out_b40000096_c0_s7_use_e0_exclude_c0_s7);
wire [31:0] direct_out_b40000096_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b40000096_c0_s9_use_e0_exclude_c0_s9 ? initial_r4359_read : direct_out_b40000096_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b40000096_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b40000096_c0_s9_use_e0_exclude_c0_s9 ? initial_r4357_read : 1'd1);
wire blk40000097_r0_live = blk40000097_r0_token_q;
wire blk40000097_r0_c0_active = (blk40000097_r0_live & (!(|scalar_stage_r0[2:0])));
wire blk40000097_r0_c1_active = (blk40000097_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd1)));
wire blk40000097_r0_c2_active = (blk40000097_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd2)));
wire blk40000097_r0_c3_active = (blk40000097_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd3)));
wire blk40000097_r0_c4_active = (blk40000097_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd4)));
wire blk40000097_r0_c5_active = (blk40000097_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd5)));
wire blk40000097_r0_c6_active = (blk40000097_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd6)));
wire blk40000097_r0_c7_active = (blk40000097_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd7)));
wire blk40000097_r0_c8_active = (blk40000097_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd8)));
wire blk40000097_r0_c0_commit;
wire [8:0] blk40000097_commit = {blk40000097_r0_c8_active, blk40000097_r0_c7_active, blk40000097_r0_c6_active, blk40000097_r0_c5_active, blk40000097_r0_c4_active, blk40000097_r0_c3_active, blk40000097_r0_c2_active, blk40000097_r0_c1_active, blk40000097_r0_c0_commit};
wire blk40000098_r0_live = blk40000098_r0_token_q;
wire [1:0] blk40000098_commit = {1'd0, blk40000098_r0_live};
wire [4:0] initial_r4400_read;
wire [5:0] direct_out_b40000098_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, initial_r4400_read} + 6'd4);
wire [2:0] direct_out_b40000098_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, initial_r4400_read} >> 2);
wire [31:0] direct_out_b40000098_c0_s4_use_e0_exclude_c0_s4;
wire [31:0] initial_r4401_read;
wire [31:0] direct_out_b40000098_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b40000098_c0_s4_use_e0_exclude_c0_s4 | initial_r4401_read);
wire blk40000098_c0_branch_use_e0 = ($unsigned({{26{1'b0}}, direct_out_b40000098_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd32));
wire blk40000099_r0_live = blk40000099_r0_token_q;
wire blk40000099_c0_branch_use_e0;
wire blk40000099_c0_branch_0f_use_e0;
wire blk40000099_c0_branch_1t_use_e0;
wire blk40000099_c0_branch_1f_use_e0;
wire blk40000101_r0_live = blk40000101_r0_token_q;
wire [11:0] direct_out_b40000101_c0_s1_use_e0_exclude_c0_s1;
wire [3:0] direct_out_b40000101_c0_s2_use_e0_exclude_c0_s2;
wire blk40000101_c0_branch_use_e0 = (|{{20{1'b0}}, direct_out_b40000101_c0_s1_use_e0_exclude_c0_s1});
wire blk40000101_c0_branch_0f_use_e0 = (!(|{{20{1'b0}}, direct_out_b40000101_c0_s1_use_e0_exclude_c0_s1}));
wire blk40000101_c0_branch_1t_use_e0 = (|{{28{1'b0}}, direct_out_b40000101_c0_s2_use_e0_exclude_c0_s2});
wire blk40000101_c0_branch_1f_use_e0 = (!(|{{28{1'b0}}, direct_out_b40000101_c0_s2_use_e0_exclude_c0_s2}));
wire blk40000103_r0_live = blk40000103_r0_token_q;
wire [7:0] direct_out_b40000103_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000103_c0_s1_use_e0_exclude_c0_s1 = ($unsigned(32'd95) < $unsigned({{24{1'b0}}, direct_out_b40000103_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b40000103_c0_s2_use_e0_exclude_c0_s2;
wire [31:0] direct_out_b40000103_c0_s3_use_e0_exclude_c0_s3 = ({{31{1'b0}}, direct_out_b40000103_c0_s2_use_e0_exclude_c0_s2} | {{31{1'b0}}, direct_out_b40000103_c0_s1_use_e0_exclude_c0_s1});
wire blk40000103_c0_branch_use_e0 = (|direct_out_b40000103_c0_s3_use_e0_exclude_c0_s3);
wire blk40000104_r0_live = blk40000104_r0_token_q;
wire blk40000106_r0_live = blk40000106_r0_token_q;
wire blk40000107_r0_live = blk40000107_r0_token_q;
wire blk40000107_r0_c0_active = (blk40000107_r0_live & (!(|scalar_stage_r0[2:0])));
wire blk40000107_r0_c1_active = (blk40000107_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd1)));
wire blk40000107_r0_c2_active = (blk40000107_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd2)));
wire blk40000107_r0_c3_active = (blk40000107_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd3)));
wire blk40000107_r0_c4_active = (blk40000107_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd4)));
wire blk40000107_r0_c5_active = (blk40000107_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd5)));
wire blk40000107_r0_c6_active = (blk40000107_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd6)));
wire blk40000107_r0_c7_active = (blk40000107_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd7)));
wire blk40000107_r0_c8_active = (blk40000107_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd8)));
wire blk40000107_r0_c0_commit;
wire [8:0] blk40000107_commit = {blk40000107_r0_c8_active, blk40000107_r0_c7_active, blk40000107_r0_c6_active, blk40000107_r0_c5_active, blk40000107_r0_c4_active, blk40000107_r0_c3_active, blk40000107_r0_c2_active, blk40000107_r0_c1_active, blk40000107_r0_c0_commit};
wire blk40000108_r0_live = blk40000108_r0_token_q;
wire [1:0] blk40000108_commit = {1'd0, blk40000108_r0_live};
wire [4:0] initial_r4435_read;
wire [5:0] direct_out_b40000108_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, initial_r4435_read} + 6'd4);
wire [2:0] direct_out_b40000108_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, initial_r4435_read} >> 2);
wire [31:0] direct_out_b40000108_c0_s4_use_e0_exclude_c0_s4;
wire [31:0] initial_r4436_read;
wire [31:0] direct_out_b40000108_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b40000108_c0_s4_use_e0_exclude_c0_s4 | initial_r4436_read);
wire blk40000108_c0_branch_use_e0 = ($unsigned({{26{1'b0}}, direct_out_b40000108_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd32));
wire blk40000109_r0_live = blk40000109_r0_token_q;
wire blk40000109_c0_branch_use_e0;
wire blk40000109_c0_branch_0f_use_e0;
wire blk40000109_c0_branch_1t_use_e0;
wire blk40000109_c0_branch_1f_use_e0;
wire blk40000111_r0_live = blk40000111_r0_token_q;
wire [11:0] direct_out_b40000111_c0_s1_use_e0_exclude_c0_s1;
wire [3:0] direct_out_b40000111_c0_s2_use_e0_exclude_c0_s2;
wire blk40000111_c0_branch_use_e0 = (|{{20{1'b0}}, direct_out_b40000111_c0_s1_use_e0_exclude_c0_s1});
wire blk40000111_c0_branch_0f_use_e0 = (!(|{{20{1'b0}}, direct_out_b40000111_c0_s1_use_e0_exclude_c0_s1}));
wire blk40000111_c0_branch_1t_use_e0 = (|{{28{1'b0}}, direct_out_b40000111_c0_s2_use_e0_exclude_c0_s2});
wire blk40000111_c0_branch_1f_use_e0 = (!(|{{28{1'b0}}, direct_out_b40000111_c0_s2_use_e0_exclude_c0_s2}));
wire blk40000113_r0_live = blk40000113_r0_token_q;
wire [7:0] direct_out_b40000113_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000113_c0_s1_use_e0_exclude_c0_s1 = ($unsigned(32'd95) < $unsigned({{24{1'b0}}, direct_out_b40000113_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b40000113_c0_s2_use_e0_exclude_c0_s2;
wire [31:0] direct_out_b40000113_c0_s3_use_e0_exclude_c0_s3 = ({{31{1'b0}}, direct_out_b40000113_c0_s2_use_e0_exclude_c0_s2} | {{31{1'b0}}, direct_out_b40000113_c0_s1_use_e0_exclude_c0_s1});
wire blk40000113_c0_branch_use_e0 = (|direct_out_b40000113_c0_s3_use_e0_exclude_c0_s3);
wire blk40000114_r0_live = blk40000114_r0_token_q;
wire blk40000116_r0_live = blk40000116_r0_token_q;
wire blk40000117_r0_live = blk40000117_r0_token_q;
wire blk40000117_c0_branch_use_e0;
wire blk40000118_r0_live = blk40000118_r0_token_q;
wire blk40000118_c0_branch_use_e0;
wire blk40000119_r0_live = blk40000119_r0_token_q;
wire blk40000119_r0_c0_active = (blk40000119_r0_live & (!scalar_stage_r0[0]));
wire blk40000119_r0_c1_active = (blk40000119_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk40000119_r0_c2_active = (blk40000119_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk40000119_commit = {blk40000119_r0_c2_active, blk40000119_r0_c1_active, blk40000119_r0_c0_active};
wire [7:0] direct_out_b40000119_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000119_c0_s1_use_e0_exclude_c0_s1 = (!(|{{24{1'b0}}, direct_out_b40000119_c0_s0_use_e0_exclude_c0_s0}));
wire [5:0] direct_out_b40000119_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b40000119_c0_s1_use_e0_exclude_c0_s1 ? 6'd0 : 6'd42);
wire [10:0] direct_out_b40000119_c0_s3_use_e0_exclude_c0_s3 = ({{5{1'b0}}, direct_out_b40000119_c0_s2_use_e0_exclude_c0_s2} << 5);
wire [7:0] direct_out_b40000119_c0_s4_use_e0_exclude_c0_s4 = ({{2{1'b0}}, direct_out_b40000119_c0_s2_use_e0_exclude_c0_s2} << 2);
wire [10:0] direct_out_b40000119_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b40000119_c0_s3_use_e0_exclude_c0_s3 | 11'd12);
wire blk40000120_r0_live = blk40000120_r0_token_q;
wire [1:0] direct_out_b40000120_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000120_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{30{1'b0}}, direct_out_b40000120_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd3));
wire blk40000121_r0_live = blk40000121_r0_token_q;
wire blk40000121_r0_c0_commit = (blk40000121_r0_live & stream_pin_endpoint10_available);
wire blk40000122_r0_live = blk40000122_r0_token_q;
wire blk40000122_r0_c0_active = (blk40000122_r0_live & (!scalar_stage_r0[0]));
wire blk40000122_r0_c1_active = (blk40000122_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk40000122_r0_c2_active = (blk40000122_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk40000122_commit = {blk40000122_r0_c2_active, blk40000122_r0_c1_active, blk40000122_r0_c0_active};
wire [7:0] initial_r4470_read;
wire [31:0] direct_out_b40000122_c0_s0_use_e0_exclude_c0_s0;
wire [13:0] direct_out_b40000122_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b40000122_c0_s0_use_e0_exclude_c0_s0[13:0] + 14'd8072);
wire [11:0] direct_out_b40000122_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b40000122_c0_s1_use_e0_exclude_c0_s1} >> 2);
wire [1:0] direct_out_b40000122_c1_s1_use_e1_exclude_c1_s1;
wire direct_out_b40000122_c1_s2_use_e1_exclude_c1_s2 = (!(|{{30{1'b0}}, direct_out_b40000122_c1_s1_use_e1_exclude_c1_s1}));
wire direct_out_b40000122_c1_s3_use_e1_exclude_c1_s3;
wire direct_out_b40000122_c1_s4_use_e1_exclude_c1_s4 = (direct_out_b40000122_c1_s3_use_e1_exclude_c1_s3 | direct_out_b40000122_c1_s2_use_e1_exclude_c1_s2);
wire blk40000123_r0_live = blk40000123_r0_token_q;
wire blk40000123_c0_branch_use_e0;
wire blk40000124_r0_live = blk40000124_r0_token_q;
wire blk40000124_r0_c0_active = (blk40000124_r0_live & (!(|scalar_stage_r0[2:0])));
wire blk40000124_r0_c1_active = (blk40000124_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd1)));
wire blk40000124_r0_c2_active = (blk40000124_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd2)));
wire blk40000124_r0_c3_active = (blk40000124_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd3)));
wire blk40000124_r0_c4_active = (blk40000124_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd4)));
wire blk40000124_r0_c5_active = (blk40000124_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0[2:0]}) == $unsigned(64'd5)));
wire [5:0] blk40000124_commit = {blk40000124_r0_c5_active, blk40000124_r0_c4_active, blk40000124_r0_c3_active, blk40000124_r0_c2_active, blk40000124_r0_c1_active, blk40000124_r0_c0_active};
wire [11:0] initial_r4471_read;
wire [11:0] direct_out_b40000124_c0_s0_use_e0_exclude_c0_s0 = (initial_r4471_read + 12'd8);
wire [9:0] direct_out_b40000124_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, direct_out_b40000124_c0_s0_use_e0_exclude_c0_s0} >> 2);
wire [11:0] direct_out_b40000124_c0_s3_use_e0_exclude_c0_s3 = (initial_r4471_read + 12'd4092);
wire [9:0] direct_out_b40000124_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, direct_out_b40000124_c0_s3_use_e0_exclude_c0_s3} >> 2);
wire [9:0] direct_out_b40000124_c0_s5_use_e0_exclude_c0_s5 = ({{1{1'b0}}, initial_r4471_read} >> 2);
wire [11:0] direct_out_b40000124_c0_s6_use_e0_exclude_c0_s6 = (initial_r4471_read + 12'd12);
wire [9:0] direct_out_b40000124_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b40000124_c0_s6_use_e0_exclude_c0_s6} >> 2);
wire [14:0] direct_out_b40000124_c1_s0_use_e1_exclude_c1_s0;
wire [31:0] direct_out_b40000124_c2_s0_use_e2_exclude_c2_s0;
wire [27:0] direct_out_b40000124_c2_s1_use_e2_exclude_c2_s1 = (direct_out_b40000124_c2_s0_use_e2_exclude_c2_s0[27:0] & 28'd268431360);
wire [31:0] direct_out_b40000124_c3_s0_use_e3_exclude_c3_s0;
wire [7:0] direct_out_b40000124_c3_s1_use_e3_exclude_c3_s1 = direct_out_b40000124_c3_s0_use_e3_exclude_c3_s0[7:0];
wire [27:0] direct_out_b40000124_c3_s2_use_e3_exclude_c3_s2;
wire direct_out_b40000124_c3_s3_use_e3_exclude_c3_s3 = (!(|{{4{1'b0}}, direct_out_b40000124_c3_s2_use_e3_exclude_c3_s2}));
wire [31:0] direct_out_b40000124_c3_s5_use_e3_exclude_c3_s5;
wire direct_out_b40000124_c4_s2_use_e4_exclude_c4_s2;
wire blk40000124_c4_branch_use_e4 = (!direct_out_b40000124_c4_s2_use_e4_exclude_c4_s2);
wire [6:0] initial_r4469_read;
wire blk40000126_r0_live = blk40000126_r0_token_q;
wire [7:0] direct_out_b40000126_c0_s0_use_e0_exclude_c0_s0 = (initial_r4470_read + 8'd4);
wire [6:0] direct_out_b40000126_c0_s1_use_e0_exclude_c0_s1 = (initial_r4469_read + 7'd1);
wire [11:0] direct_out_b40000126_c0_s2_use_e0_exclude_c0_s2 = (initial_r4471_read + 12'd32);
wire blk40000126_c0_branch_use_e0 = ($unsigned({{24{1'b0}}, direct_out_b40000126_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd168));
wire blk40000128_r0_live = blk40000128_r0_token_q;
wire [1:0] blk40000128_commit = {1'd0, blk40000128_r0_live};
wire [31:0] direct_out_b40000128_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000128_c0_s1_use_e0_exclude_c0_s1 = direct_out_b40000128_c0_s0_use_e0_exclude_c0_s0[0];
wire direct_out_b40000128_c0_s3_use_e0_exclude_c0_s3;
wire direct_out_b40000128_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{31{1'b0}}, direct_out_b40000128_c0_s3_use_e0_exclude_c0_s3}) != $unsigned(32'd1));
wire blk40000129_r0_live = blk40000129_r0_token_q;
wire blk40000129_r0_c0_active = (blk40000129_r0_live & (!scalar_stage_r0[0]));
wire blk40000129_r0_c1_active = (blk40000129_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk40000129_r0_c2_active = (blk40000129_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk40000129_commit = {blk40000129_r0_c2_active, blk40000129_r0_c1_active, blk40000129_r0_c0_active};
wire direct_out_b40000129_c1_s1_use_e1_exclude_c1_s1;
wire [1:0] direct_out_b40000129_c1_s2_use_e1_exclude_c1_s2;
wire [1:0] direct_out_b40000129_c1_s3_use_e1_exclude_c1_s3 = (direct_out_b40000129_c1_s1_use_e1_exclude_c1_s1 ? direct_out_b40000129_c1_s2_use_e1_exclude_c1_s2 : 2'd0);
wire blk40000129_c1_branch_use_e1 = (|{{30{1'b0}}, direct_out_b40000129_c1_s3_use_e1_exclude_c1_s3});
wire blk40000130_r0_live = blk40000130_r0_token_q;
wire [1:0] blk40000130_commit = {1'd0, blk40000130_r0_live};
wire blk40000131_r0_live = blk40000131_r0_token_q;
wire blk40000131_r0_c0_commit = (blk40000131_r0_live & stream_pin_endpoint8_available);
wire [3:0] direct_out_b40000131_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b40000131_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{28{1'b0}}, direct_out_b40000131_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd3));
wire [2:0] direct_out_b40000131_c0_s2_use_e0_exclude_c0_s2;
wire [31:0] direct_out_b40000131_c0_s3_use_e0_exclude_c0_s3 = {{29{1'b0}}, direct_out_b40000131_c0_s2_use_e0_exclude_c0_s2};
wire blk40000132_r0_live = blk40000132_r0_token_q;
wire blk40000132_r0_c0_active = (blk40000132_r0_live & (!(|scalar_stage_r0)));
wire blk40000132_r0_c1_active = (blk40000132_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk40000132_r0_c2_active = (blk40000132_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk40000132_r0_c3_active = (blk40000132_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk40000132_r0_c4_active = (blk40000132_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk40000132_r0_c5_active = (blk40000132_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk40000132_r0_c6_active = (blk40000132_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk40000132_r0_c7_active = (blk40000132_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk40000132_r0_c8_active = (blk40000132_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire blk40000132_r0_c9_active = (blk40000132_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd9)));
wire [9:0] blk40000132_commit = {blk40000132_r0_c9_active, blk40000132_r0_c8_active, blk40000132_r0_c7_active, blk40000132_r0_c6_active, blk40000132_r0_c5_active, blk40000132_r0_c4_active, blk40000132_r0_c3_active, blk40000132_r0_c2_active, blk40000132_r0_c1_active, blk40000132_r0_c0_active};
wire [9:0] direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0;
wire [9:0] direct_out_b40000132_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0 | 10'd2);
wire [9:0] direct_out_b40000132_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0 | 10'd3);
wire [9:0] direct_out_b40000132_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0 | 10'd4);
wire [9:0] direct_out_b40000132_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0 | 10'd5);
wire [9:0] direct_out_b40000132_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0 | 10'd6);
wire [9:0] direct_out_b40000132_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0 | 10'd7);
wire [9:0] direct_out_b40000132_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0 + 10'd8);
wire [9:0] direct_out_b40000132_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0 + 10'd9);
wire blk40000132_c8_branch_use_e8;
wire blk40000133_r0_live = blk40000133_r0_token_q;
wire blk40000133_r0_c0_active = (blk40000133_r0_live & (!(|scalar_stage_r0)));
wire blk40000133_r0_c1_active = (blk40000133_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk40000133_r0_c2_active = (blk40000133_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk40000133_r0_c3_active = (blk40000133_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk40000133_r0_c4_active = (blk40000133_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk40000133_r0_c5_active = (blk40000133_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk40000133_r0_c6_active = (blk40000133_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk40000133_r0_c7_active = (blk40000133_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk40000133_r0_c8_active = (blk40000133_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire blk40000133_r0_c9_active = (blk40000133_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd9)));
wire [9:0] blk40000133_commit = {blk40000133_r0_c9_active, blk40000133_r0_c8_active, blk40000133_r0_c7_active, blk40000133_r0_c6_active, blk40000133_r0_c5_active, blk40000133_r0_c4_active, blk40000133_r0_c3_active, blk40000133_r0_c2_active, blk40000133_r0_c1_active, blk40000133_r0_c0_active};
wire blk40000133_c8_branch_use_e8;
wire blk40000135_r0_live = blk40000135_r0_token_q;
wire blk40000135_r0_c0_active = (blk40000135_r0_live & (!(|scalar_stage_r0)));
wire blk40000135_r0_c1_active = (blk40000135_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk40000135_r0_c2_active = (blk40000135_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk40000135_r0_c3_active = (blk40000135_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk40000135_r0_c4_active = (blk40000135_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk40000135_r0_c5_active = (blk40000135_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk40000135_r0_c6_active = (blk40000135_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk40000135_r0_c7_active = (blk40000135_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk40000135_r0_c8_active = (blk40000135_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire blk40000135_r0_c9_active = (blk40000135_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd9)));
wire [9:0] blk40000135_commit = {blk40000135_r0_c9_active, blk40000135_r0_c8_active, blk40000135_r0_c7_active, blk40000135_r0_c6_active, blk40000135_r0_c5_active, blk40000135_r0_c4_active, blk40000135_r0_c3_active, blk40000135_r0_c2_active, blk40000135_r0_c1_active, blk40000135_r0_c0_active};
wire blk40000136_r0_live = blk40000136_r0_token_q;
wire blk40000136_r0_c0_commit = (blk40000136_r0_live & stream_pin_endpoint8_available);
wire blk40000137_r0_live = blk40000137_r0_token_q;
wire blk40000001_r0_take_0 = (blk40000001_r0_live & blk40000001_c0_branch_use_e0);
wire blk40000001_r0_take_1 = (blk40000001_r0_live & (!blk40000001_c0_branch_use_e0));
wire blk40000003_r0_take_0 = ((blk40000003_r0_live & direct_out_b40000003_c0_s1_use_e0_exclude_c0_s1) & blk40000003_c0_branch_1t_use_e0);
wire blk40000003_r0_take_1 = ((blk40000003_r0_live & direct_out_b40000003_c0_s1_use_e0_exclude_c0_s1) & blk40000003_c0_branch_1f_use_e0);
wire blk40000003_r0_take_2 = (blk40000003_r0_live & blk40000003_c0_branch_0f_use_e0);
wire blk40000004_r0_take_0 = ((blk40000004_r0_live & direct_out_b40000004_c0_s2_use_e0_exclude_c0_s2) & blk40000004_c0_branch_1t_use_e0);
wire blk40000004_r0_take_1 = ((blk40000004_r0_live & direct_out_b40000004_c0_s2_use_e0_exclude_c0_s2) & blk40000004_c0_branch_1f_use_e0);
wire blk40000004_r0_take_2 = (blk40000004_r0_live & blk40000004_c0_branch_0f_use_e0);
wire blk40000005_r0_take_0 = (blk40000005_r0_c0_commit & blk40000005_c0_branch_use_e0);
wire blk40000005_r0_take_1 = (blk40000005_r0_c0_commit & (!blk40000005_c0_branch_use_e0));
wire blk40000006_r0_take_0 = (blk40000006_r0_live & blk40000006_c0_branch_use_e0);
wire blk40000006_r0_take_1 = ((blk40000006_r0_live & blk40000006_c0_branch_0f_use_e0) & blk40000006_c0_branch_1t_use_e0);
wire blk40000006_r0_take_2 = ((blk40000006_r0_live & blk40000006_c0_branch_0f_use_e0) & blk40000006_c0_branch_1f_use_e0);
wire blk40000009_r0_take_0 = (blk40000009_r0_live & blk40000009_c0_branch_use_e0);
wire blk40000009_r0_take_1 = (blk40000009_r0_live & (!blk40000009_c0_branch_use_e0));
wire blk40000013_r0_take_0 = (blk40000013_r0_live & direct_out_b40000013_c0_s0_use_e0_exclude_c0_s0);
wire blk40000013_r0_take_1 = (blk40000013_r0_live & (!direct_out_b40000013_c0_s0_use_e0_exclude_c0_s0));
wire blk40000015_r0_take_0 = (blk40000015_r0_live & direct_out_b40000015_c0_s2_use_e0_exclude_c0_s2);
wire blk40000015_r0_take_1 = (blk40000015_r0_live & (!direct_out_b40000015_c0_s2_use_e0_exclude_c0_s2));
wire blk40000016_r0_take_0 = (blk40000016_r0_c0_commit & blk40000016_c0_branch_use_e0);
wire blk40000016_r0_take_1 = (blk40000016_r0_c0_commit & (!blk40000016_c0_branch_use_e0));
wire blk40000017_r0_take_0 = (blk40000017_r0_live & blk40000017_c0_branch_use_e0);
wire blk40000017_r0_take_1 = (blk40000017_r0_live & (!blk40000017_c0_branch_use_e0));
wire blk40000018_r0_take_0 = (blk40000018_r0_live & blk40000018_c0_branch_use_e0);
wire blk40000018_r0_take_1 = (blk40000018_r0_live & (!blk40000018_c0_branch_use_e0));
wire blk40000019_r0_take_0 = (blk40000019_r0_live & blk40000019_c0_branch_use_e0);
wire blk40000019_r0_take_1 = ((blk40000019_r0_live & blk40000019_c0_branch_0f_use_e0) & blk40000019_c0_branch_1t_use_e0);
wire blk40000019_r0_take_2 = ((blk40000019_r0_live & blk40000019_c0_branch_0f_use_e0) & blk40000019_c0_branch_1f_use_e0);
wire blk40000022_r0_take_0 = (blk40000022_r0_live & blk40000022_c0_branch_use_e0);
wire blk40000022_r0_take_1 = (blk40000022_r0_live & (!blk40000022_c0_branch_use_e0));
wire blk40000024_r0_take_0 = (blk40000024_r0_live & direct_out_b40000024_c0_s5_use_e0_exclude_c0_s5);
wire blk40000024_r0_take_1 = (blk40000024_r0_live & (!direct_out_b40000024_c0_s5_use_e0_exclude_c0_s5));
wire blk40000027_r0_take_0 = (blk40000027_r0_c2_active & direct_out_b40000027_c2_s4_use_e2_exclude_c2_s4);
wire blk40000027_r0_take_1 = (blk40000027_r0_c2_active & (!direct_out_b40000027_c2_s4_use_e2_exclude_c2_s4));
wire blk40000029_r0_take_0 = (blk40000029_r0_c1_active & direct_out_b40000029_c1_s4_use_e1_exclude_c1_s4);
wire blk40000029_r0_take_1 = (blk40000029_r0_c1_active & (!direct_out_b40000029_c1_s4_use_e1_exclude_c1_s4));
wire blk40000030_r0_take_0 = (blk40000030_r0_c2_active & blk40000030_c2_branch_use_e2);
wire blk40000030_r0_take_1 = (blk40000030_r0_c2_active & (!blk40000030_c2_branch_use_e2));
wire blk40000036_r0_take_0 = (blk40000036_r0_c3_active & blk40000036_c3_branch_use_e3);
wire blk40000036_r0_take_1 = (blk40000036_r0_c3_active & (!blk40000036_c3_branch_use_e3));
wire blk40000037_r0_take_0 = (blk40000037_r0_c2_active & direct_out_b40000037_c2_s2_use_e2_exclude_c2_s2);
wire blk40000037_r0_take_1 = (blk40000037_r0_c2_active & (!direct_out_b40000037_c2_s2_use_e2_exclude_c2_s2));
wire blk40000038_r0_take_0 = (blk40000038_r0_c1_active & blk40000038_c1_branch_use_e1);
wire blk40000038_r0_take_1 = (blk40000038_r0_c1_active & (!blk40000038_c1_branch_use_e1));
wire blk40000042_r0_take_0 = (blk40000042_r0_live & blk40000042_c0_branch_use_e0);
wire blk40000042_r0_take_1 = (blk40000042_r0_live & (!blk40000042_c0_branch_use_e0));
wire blk40000045_r0_take_0 = (blk40000045_r0_live & blk40000045_c0_branch_use_e0);
wire blk40000045_r0_take_1 = ((blk40000045_r0_live & blk40000045_c0_branch_0f_use_e0) & blk40000045_c0_branch_1t_use_e0);
wire blk40000045_r0_take_2 = ((blk40000045_r0_live & blk40000045_c0_branch_0f_use_e0) & blk40000045_c0_branch_1f_use_e0);
wire blk40000048_r0_take_0 = (blk40000048_r0_live & blk40000048_c0_branch_use_e0);
wire blk40000048_r0_take_1 = (blk40000048_r0_live & (!blk40000048_c0_branch_use_e0));
wire blk40000049_r0_take_0 = (blk40000049_r0_live & blk40000049_c0_branch_use_e0);
wire blk40000049_r0_take_1 = ((blk40000049_r0_live & blk40000049_c0_branch_0f_use_e0) & blk40000049_c0_branch_1t_use_e0);
wire blk40000049_r0_take_2 = ((blk40000049_r0_live & blk40000049_c0_branch_0f_use_e0) & blk40000049_c0_branch_1f_use_e0);
wire blk40000053_r0_take_0 = (blk40000053_r0_c1_active & blk40000053_c1_branch_use_e1);
wire blk40000053_r0_take_1 = (blk40000053_r0_c1_active & (!blk40000053_c1_branch_use_e1));
wire blk40000057_r0_take_0 = ((blk40000057_r0_live & blk40000057_c0_branch_use_e0) & blk40000057_c0_branch_1t_use_e0);
wire blk40000057_r0_take_1 = ((blk40000057_r0_live & blk40000057_c0_branch_use_e0) & blk40000057_c0_branch_1f_use_e0);
wire blk40000057_r0_take_2 = (blk40000057_r0_live & blk40000057_c0_branch_0f_use_e0);
wire blk40000058_r0_take_0 = (blk40000058_r0_live & direct_out_b40000058_c0_s2_use_e0_exclude_c0_s2);
wire blk40000058_r0_take_1 = (blk40000058_r0_live & (!direct_out_b40000058_c0_s2_use_e0_exclude_c0_s2));
wire blk40000062_r0_take_0 = (blk40000062_r0_live & blk40000062_c0_branch_use_e0);
wire blk40000062_r0_take_1 = (blk40000062_r0_live & (!blk40000062_c0_branch_use_e0));
wire blk40000063_r0_take_0 = ((blk40000063_r0_live & blk40000063_c0_branch_use_e0) & direct_out_b40000063_c0_s2_use_e0_exclude_c0_s2);
wire blk40000063_r0_take_1 = ((blk40000063_r0_live & blk40000063_c0_branch_use_e0) & blk40000063_c0_branch_1f_use_e0);
wire blk40000063_r0_take_2 = (blk40000063_r0_live & direct_out_b40000063_c0_s3_use_e0_exclude_c0_s3);
wire blk40000067_r0_take_0 = (blk40000067_r0_live & direct_out_b40000067_c0_s1_use_e0_exclude_c0_s1);
wire blk40000067_r0_take_1 = (blk40000067_r0_live & (!direct_out_b40000067_c0_s1_use_e0_exclude_c0_s1));
wire blk40000068_r0_take_0 = (blk40000068_r0_live & direct_out_b40000068_c0_s2_use_e0_exclude_c0_s2);
wire blk40000068_r0_take_1 = (blk40000068_r0_live & (!direct_out_b40000068_c0_s2_use_e0_exclude_c0_s2));
wire blk40000070_r0_take_0 = (blk40000070_r0_live & direct_out_b40000070_c0_s2_use_e0_exclude_c0_s2);
wire blk40000070_r0_take_1 = (blk40000070_r0_live & (!direct_out_b40000070_c0_s2_use_e0_exclude_c0_s2));
wire blk40000071_r0_take_0 = (blk40000071_r0_live & direct_out_b40000071_c0_s2_use_e0_exclude_c0_s2);
wire blk40000071_r0_take_1 = (blk40000071_r0_live & (!direct_out_b40000071_c0_s2_use_e0_exclude_c0_s2));
wire blk40000073_r0_take_0 = (blk40000073_r0_live & direct_out_b40000073_c0_s1_use_e0_exclude_c0_s1);
wire blk40000073_r0_take_1 = (blk40000073_r0_live & (!direct_out_b40000073_c0_s1_use_e0_exclude_c0_s1));
wire blk40000075_r0_take_0 = (blk40000075_r0_live & direct_out_b40000075_c0_s2_use_e0_exclude_c0_s2);
wire blk40000075_r0_take_1 = (blk40000075_r0_live & (!direct_out_b40000075_c0_s2_use_e0_exclude_c0_s2));
wire blk40000076_r0_take_0 = (blk40000076_r0_live & direct_out_b40000076_c0_s5_use_e0_exclude_c0_s5);
wire blk40000076_r0_take_1 = (blk40000076_r0_live & (!direct_out_b40000076_c0_s5_use_e0_exclude_c0_s5));
wire blk40000077_r0_take_0 = (blk40000077_r0_live & direct_out_b40000077_c0_s2_use_e0_exclude_c0_s2);
wire blk40000077_r0_take_1 = (blk40000077_r0_live & (!direct_out_b40000077_c0_s2_use_e0_exclude_c0_s2));
wire blk40000078_r0_take_0 = (blk40000078_r0_live & direct_out_b40000078_c0_s3_use_e0_exclude_c0_s3);
wire blk40000078_r0_take_1 = (blk40000078_r0_live & (!direct_out_b40000078_c0_s3_use_e0_exclude_c0_s3));
wire blk40000079_r0_take_0 = (blk40000079_r0_live & direct_out_b40000079_c0_s2_use_e0_exclude_c0_s2);
wire blk40000079_r0_take_1 = (blk40000079_r0_live & (!direct_out_b40000079_c0_s2_use_e0_exclude_c0_s2));
wire blk40000081_r0_take_0 = (blk40000081_r0_live & blk40000081_c0_branch_use_e0);
wire blk40000081_r0_take_1 = (blk40000081_r0_live & (!blk40000081_c0_branch_use_e0));
wire blk40000082_r0_take_0 = ((blk40000082_r0_live & blk40000082_c0_branch_use_e0) & initial_r4357_read);
wire blk40000082_r0_take_1 = ((blk40000082_r0_live & blk40000082_c0_branch_use_e0) & blk40000082_c0_branch_1f_use_e0);
wire blk40000082_r0_take_2 = (blk40000082_r0_live & blk40000082_c0_branch_0f_use_e0);
wire blk40000083_r0_take_0 = (blk40000083_r0_c2_active & direct_out_b40000083_c2_s1_use_e2_exclude_c2_s1);
wire blk40000083_r0_take_1 = (blk40000083_r0_c2_active & (!direct_out_b40000083_c2_s1_use_e2_exclude_c2_s1));
wire blk40000086_r0_take_0 = (blk40000086_r0_live & direct_out_b40000086_c0_s0_use_e0_exclude_c0_s0);
wire blk40000086_r0_take_1 = (blk40000086_r0_live & (!direct_out_b40000086_c0_s0_use_e0_exclude_c0_s0));
wire blk40000087_r0_take_0 = (blk40000087_r0_live & stream_pin_endpoint6_offer_credit);
wire blk40000087_r0_take_1 = (blk40000087_r0_live & (!stream_pin_endpoint6_offer_credit));
wire blk40000089_r0_take_0 = (blk40000089_r0_live & direct_out_b40000089_c0_s2_use_e0_exclude_c0_s2);
wire blk40000089_r0_take_1 = (blk40000089_r0_live & (!direct_out_b40000089_c0_s2_use_e0_exclude_c0_s2));
wire blk40000090_r0_take_0 = (blk40000090_r0_c8_active & initial_r4129_read);
wire blk40000090_r0_take_1 = (blk40000090_r0_c8_active & (!initial_r4129_read));
wire blk40000094_r0_take_0 = (blk40000094_r0_c3_active & blk40000094_c3_branch_use_e3);
wire blk40000094_r0_take_1 = (blk40000094_r0_c3_active & (!blk40000094_c3_branch_use_e3));
wire blk40000098_r0_take_0 = (blk40000098_r0_live & blk40000098_c0_branch_use_e0);
wire blk40000098_r0_take_1 = (blk40000098_r0_live & (!blk40000098_c0_branch_use_e0));
wire blk40000099_r0_take_0 = (blk40000099_r0_live & blk40000099_c0_branch_use_e0);
wire blk40000099_r0_take_1 = ((blk40000099_r0_live & blk40000099_c0_branch_0f_use_e0) & blk40000099_c0_branch_1t_use_e0);
wire blk40000099_r0_take_2 = ((blk40000099_r0_live & blk40000099_c0_branch_0f_use_e0) & blk40000099_c0_branch_1f_use_e0);
wire blk40000101_r0_take_0 = (blk40000101_r0_live & blk40000101_c0_branch_use_e0);
wire blk40000101_r0_take_1 = ((blk40000101_r0_live & blk40000101_c0_branch_0f_use_e0) & blk40000101_c0_branch_1t_use_e0);
wire blk40000101_r0_take_2 = ((blk40000101_r0_live & blk40000101_c0_branch_0f_use_e0) & blk40000101_c0_branch_1f_use_e0);
wire blk40000103_r0_take_0 = (blk40000103_r0_live & blk40000103_c0_branch_use_e0);
wire blk40000103_r0_take_1 = (blk40000103_r0_live & (!blk40000103_c0_branch_use_e0));
wire blk40000108_r0_take_0 = (blk40000108_r0_live & blk40000108_c0_branch_use_e0);
wire blk40000108_r0_take_1 = (blk40000108_r0_live & (!blk40000108_c0_branch_use_e0));
wire blk40000109_r0_take_0 = (blk40000109_r0_live & blk40000109_c0_branch_use_e0);
wire blk40000109_r0_take_1 = ((blk40000109_r0_live & blk40000109_c0_branch_0f_use_e0) & blk40000109_c0_branch_1t_use_e0);
wire blk40000109_r0_take_2 = ((blk40000109_r0_live & blk40000109_c0_branch_0f_use_e0) & blk40000109_c0_branch_1f_use_e0);
wire blk40000111_r0_take_0 = (blk40000111_r0_live & blk40000111_c0_branch_use_e0);
wire blk40000111_r0_take_1 = ((blk40000111_r0_live & blk40000111_c0_branch_0f_use_e0) & blk40000111_c0_branch_1t_use_e0);
wire blk40000111_r0_take_2 = ((blk40000111_r0_live & blk40000111_c0_branch_0f_use_e0) & blk40000111_c0_branch_1f_use_e0);
wire blk40000113_r0_take_0 = (blk40000113_r0_live & blk40000113_c0_branch_use_e0);
wire blk40000113_r0_take_1 = (blk40000113_r0_live & (!blk40000113_c0_branch_use_e0));
wire blk40000117_r0_take_0 = (blk40000117_r0_live & blk40000117_c0_branch_use_e0);
wire blk40000117_r0_take_1 = (blk40000117_r0_live & (!blk40000117_c0_branch_use_e0));
wire blk40000118_r0_take_0 = (blk40000118_r0_live & blk40000118_c0_branch_use_e0);
wire blk40000118_r0_take_1 = (blk40000118_r0_live & (!blk40000118_c0_branch_use_e0));
wire blk40000120_r0_take_0 = (blk40000120_r0_live & direct_out_b40000120_c0_s2_use_e0_exclude_c0_s2);
wire blk40000120_r0_take_1 = (blk40000120_r0_live & (!direct_out_b40000120_c0_s2_use_e0_exclude_c0_s2));
wire blk40000122_r0_take_0 = (blk40000122_r0_c1_active & direct_out_b40000122_c1_s4_use_e1_exclude_c1_s4);
wire blk40000122_r0_take_1 = (blk40000122_r0_c1_active & (!direct_out_b40000122_c1_s4_use_e1_exclude_c1_s4));
wire blk40000123_r0_take_0 = (blk40000123_r0_live & blk40000123_c0_branch_use_e0);
wire blk40000123_r0_take_1 = (blk40000123_r0_live & (!blk40000123_c0_branch_use_e0));
wire blk40000124_r0_take_0 = (blk40000124_r0_c4_active & blk40000124_c4_branch_use_e4);
wire blk40000124_r0_take_1 = (blk40000124_r0_c4_active & (!blk40000124_c4_branch_use_e4));
wire blk40000126_r0_take_0 = (blk40000126_r0_live & blk40000126_c0_branch_use_e0);
wire blk40000126_r0_take_1 = (blk40000126_r0_live & (!blk40000126_c0_branch_use_e0));
wire blk40000128_r0_take_0 = (blk40000128_r0_live & direct_out_b40000128_c0_s4_use_e0_exclude_c0_s4);
wire blk40000128_r0_take_1 = (blk40000128_r0_live & (!direct_out_b40000128_c0_s4_use_e0_exclude_c0_s4));
wire blk40000129_r0_take_0 = (blk40000129_r0_c1_active & blk40000129_c1_branch_use_e1);
wire blk40000129_r0_take_1 = (blk40000129_r0_c1_active & (!blk40000129_c1_branch_use_e1));
wire blk40000132_r0_take_0 = (blk40000132_r0_c8_active & blk40000132_c8_branch_use_e8);
wire blk40000132_r0_take_1 = (blk40000132_r0_c8_active & (!blk40000132_c8_branch_use_e8));
wire blk40000133_r0_take_0 = (blk40000133_r0_c8_active & blk40000133_c8_branch_use_e8);
wire blk40000133_r0_take_1 = (blk40000133_r0_c8_active & (!blk40000133_c8_branch_use_e8));
wire blk40000001_r0_first = blk40000001_r0_first_q;
wire blk40000003_r0_first = blk40000003_r0_first_q;
wire blk40000027_r0_reset = ((blk40000024_r0_take_0 | blk40000025_r0_live) | (blk40000027_r0_take_0 | blk40000027_r0_take_1));
wire blk40000028_r0_reset = (blk40000027_r0_take_1 | blk40000028_r0_c1_active);
wire blk40000029_r0_first = blk40000029_r0_first_q;
wire blk40000029_r0_reset = ((blk40000028_r0_c1_active | blk40000050_r0_live) | (blk40000029_r0_take_0 | blk40000029_r0_take_1));
wire blk40000030_r0_reset = (blk40000029_r0_take_1 | (blk40000030_r0_take_0 | blk40000030_r0_take_1));
wire blk40000036_r0_reset = ((blk40000049_r0_take_0 | blk40000049_r0_take_2) | (blk40000036_r0_take_0 | blk40000036_r0_take_1));
wire blk40000037_r0_reset = (blk40000036_r0_take_1 | (blk40000037_r0_take_0 | blk40000037_r0_take_1));
wire blk40000038_r0_reset = (blk40000037_r0_take_1 | (blk40000038_r0_take_0 | blk40000038_r0_take_1));
wire blk40000040_r0_reset = (blk40000038_r0_take_0 | blk40000040_r0_c1_active);
wire blk40000041_r0_reset = (blk40000040_r0_c1_active | blk40000041_r0_c1_active);
wire blk40000044_r0_reset = (blk40000043_r0_live | blk40000044_r0_c1_active);
wire blk40000053_r0_reset = ((blk40000042_r0_take_0 | blk40000052_r0_live) | (blk40000053_r0_take_0 | blk40000053_r0_take_1));
wire blk40000055_r0_reset = (blk40000053_r0_take_0 | blk40000055_r0_c1_active);
wire blk40000056_r0_reset = ((blk40000053_r0_take_1 | blk40000055_r0_c1_active) | blk40000056_r0_c9_active);
wire blk40000066_r0_reset = ((((blk40000018_r0_take_0 | blk40000019_r0_take_0) | blk40000062_r0_take_1) | blk40000063_r0_take_1) | blk40000066_r0_c2_active);
wire blk40000083_r0_first = blk40000083_r0_first_q;
wire blk40000083_r0_reset = ((blk40000080_r0_live | blk40000081_r0_take_0) | (blk40000083_r0_take_0 | blk40000083_r0_take_1));
wire blk40000090_r0_reset = ((blk40000087_r0_take_0 | blk40000089_r0_take_1) | (blk40000090_r0_take_0 | blk40000090_r0_take_1));
wire blk40000094_r0_reset = (blk40000083_r0_take_1 | (blk40000094_r0_take_0 | blk40000094_r0_take_1));
wire blk40000097_r0_reset = ((blk40000077_r0_take_0 | blk40000079_r0_take_1) | blk40000097_r0_c7_active);
wire blk40000098_r0_first = blk40000098_r0_first_q;
wire blk40000107_r0_reset = (blk40000079_r0_take_0 | blk40000107_r0_c7_active);
wire blk40000108_r0_first = blk40000108_r0_first_q;
wire blk40000119_r0_reset = (blk40000118_r0_take_1 | blk40000119_r0_c1_active);
wire blk40000122_r0_first = blk40000122_r0_first_q;
wire blk40000122_r0_reset = ((blk40000119_r0_c1_active | blk40000126_r0_take_0) | (blk40000122_r0_take_0 | blk40000122_r0_take_1));
wire blk40000124_r0_reset = (blk40000122_r0_take_1 | (blk40000124_r0_take_0 | blk40000124_r0_take_1));
wire blk40000129_r0_reset = (blk40000128_r0_take_1 | (blk40000129_r0_take_0 | blk40000129_r0_take_1));
wire blk40000132_r0_reset = (blk40000129_r0_take_0 | (blk40000132_r0_take_0 | blk40000132_r0_take_1));
wire blk40000133_r0_reset = (blk40000132_r0_take_1 | (blk40000133_r0_take_0 | blk40000133_r0_take_1));
wire blk40000135_r0_reset = (blk40000133_r0_take_0 | blk40000135_r0_c8_active);
wire input_home_p0_present = (|input_home_p0_count);
wire [1:0] input_home_p0_remaining = (input_home_p0_count - {{1{1'b0}}, blk40000016_r0_c0_commit});
wire [31:0] input_home_p0_head0 = input_home_p0_f0_r0;
wire [31:0] input_home_p0_head1 = input_home_p0_f1_r0;
wire [31:0] input_home_p0_head2 = input_home_p0_f2_r0;
wire [31:0] input_home_p0_head3 = input_home_p0_f3_r0;
wire [31:0] input_home_p0_head4 = input_home_p0_f4_r0;
wire [31:0] input_home_p0_head5 = input_home_p0_f5_r0;
wire [31:0] input_home_p0_head6 = input_home_p0_f6_r0;
wire [31:0] input_home_p0_head7 = input_home_p0_f7_r0;
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_valid = (input_home_p0_present | stream_pin_endpoint0_peer);
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire input_home_p4_present = input_home_p4_count;
wire input_home_p4_remaining = (input_home_p4_count - blk40000097_r0_c0_commit);
wire [31:0] input_home_p4_head0 = input_home_p4_f0_r0;
wire [31:0] input_home_p4_head1 = input_home_p4_f1_r0;
wire [31:0] input_home_p4_head2 = input_home_p4_f2_r0;
wire [31:0] input_home_p4_head3 = input_home_p4_f3_r0;
wire [31:0] input_home_p4_head4 = input_home_p4_f4_r0;
wire [31:0] input_home_p4_head5 = input_home_p4_f5_r0;
wire [31:0] input_home_p4_head6 = input_home_p4_f6_r0;
wire [31:0] input_home_p4_head7 = input_home_p4_f7_r0;
wire [31:0] input_home_p4_head8 = input_home_p4_f8_r0;
wire [31:0] input_home_p4_head9 = input_home_p4_f9_r0;
wire endpoint4_ready = endpoint4_ready_q;
wire endpoint4_valid = (input_home_p4_present | stream_pin_endpoint4_peer);
wire endpoint4_handshake = (stream_pin_endpoint4_peer & endpoint4_ready);
wire input_home_p7_present = input_home_p7_count;
wire input_home_p7_remaining = (input_home_p7_count - blk40000107_r0_c0_commit);
wire [31:0] input_home_p7_head0 = input_home_p7_f0_r0;
wire [31:0] input_home_p7_head1 = input_home_p7_f1_r0;
wire [31:0] input_home_p7_head2 = input_home_p7_f2_r0;
wire [31:0] input_home_p7_head3 = input_home_p7_f3_r0;
wire [31:0] input_home_p7_head4 = input_home_p7_f4_r0;
wire [31:0] input_home_p7_head5 = input_home_p7_f5_r0;
wire [31:0] input_home_p7_head6 = input_home_p7_f6_r0;
wire [31:0] input_home_p7_head7 = input_home_p7_f7_r0;
wire [31:0] input_home_p7_head8 = input_home_p7_f8_r0;
wire [31:0] input_home_p7_head9 = input_home_p7_f9_r0;
wire endpoint7_ready = endpoint7_ready_q;
wire endpoint7_valid = (input_home_p7_present | stream_pin_endpoint7_peer);
wire endpoint7_handshake = (stream_pin_endpoint7_peer & endpoint7_ready);
wire stream_capture_b5_c0_p9_take_r0;
wire stream_capture_b5_c0_p9_ready_r0 = (stream_capture_b5_c0_p9_full_r0 | stream_capture_b5_c0_p9_take_r0);
wire endpoint9_ready = endpoint9_ready_q;
wire endpoint9_handshake = (stream_pin_endpoint9_peer & endpoint9_ready);
wire [7:0] stream_payload_b14_c0_p1_r0_f0;
wire [7:0] stream_payload_b60_c0_p1_r0_f0;
wire [7:0] stream_enqueue_p1_field0 = (blk40000060_r0_c0_commit ? stream_payload_b60_c0_p1_r0_f0 : stream_payload_b14_c0_p1_r0_f0);
wire endpoint1_quota = (blk40000014_r0_live | blk40000060_r0_live);
wire endpoint1_enqueue = (blk40000014_r0_c0_commit | blk40000060_r0_c0_commit);
wire [31:0] stream_payload_b69_c0_p2_r0_f0;
wire [31:0] stream_payload_b69_c0_p2_r0_f1;
wire [31:0] stream_payload_b69_c0_p2_r0_f2;
wire [31:0] stream_payload_b69_c0_p2_r0_f3;
wire [31:0] stream_payload_b69_c0_p2_r0_f4;
wire [31:0] stream_payload_b69_c0_p2_r0_f5;
wire [31:0] stream_payload_b69_c0_p2_r0_f6;
wire [31:0] stream_payload_b69_c0_p2_r0_f7;
wire [31:0] stream_payload_b91_c0_p3_r0_f0;
wire [31:0] stream_payload_b91_c0_p3_r0_f1;
wire [31:0] stream_payload_b91_c0_p3_r0_f2;
wire [31:0] stream_payload_b91_c0_p3_r0_f3;
wire [31:0] stream_payload_b91_c0_p3_r0_f4;
wire [31:0] stream_payload_b91_c0_p3_r0_f5;
wire [31:0] stream_payload_b91_c0_p3_r0_f6;
wire [31:0] stream_payload_b91_c0_p3_r0_f7;
wire [31:0] stream_payload_b91_c0_p3_r0_f9;
wire [31:0] stream_payload_b72_c0_p5_r0_f0;
wire [31:0] stream_payload_b72_c0_p5_r0_f1;
wire [31:0] stream_payload_b72_c0_p5_r0_f2;
wire [31:0] stream_payload_b72_c0_p5_r0_f3;
wire [31:0] stream_payload_b72_c0_p5_r0_f4;
wire [31:0] stream_payload_b72_c0_p5_r0_f5;
wire [31:0] stream_payload_b72_c0_p5_r0_f6;
wire [31:0] stream_payload_b72_c0_p5_r0_f7;
wire [31:0] stream_payload_b92_c0_p6_r0_f0;
wire [31:0] stream_payload_b92_c0_p6_r0_f1;
wire [31:0] stream_payload_b92_c0_p6_r0_f2;
wire [31:0] stream_payload_b92_c0_p6_r0_f3;
wire [31:0] stream_payload_b92_c0_p6_r0_f4;
wire [31:0] stream_payload_b92_c0_p6_r0_f5;
wire [31:0] stream_payload_b92_c0_p6_r0_f6;
wire [31:0] stream_payload_b92_c0_p6_r0_f7;
wire [31:0] stream_payload_b92_c0_p6_r0_f9;
wire [31:0] stream_payload_b131_c0_p8_r0_f9;
wire [31:0] stream_payload_b131_c0_p8_r0_f10;
wire [31:0] stream_payload_b131_c0_p8_r0_f11;
wire [31:0] stream_payload_b131_c0_p8_r0_f12;
wire [31:0] stream_payload_b131_c0_p8_r0_f13;
wire [31:0] stream_payload_b131_c0_p8_r0_f14;
wire [31:0] stream_payload_b131_c0_p8_r0_f15;
wire [31:0] stream_payload_b131_c0_p8_r0_f16;
wire [31:0] stream_payload_b131_c0_p8_r0_f17;
wire [31:0] stream_payload_b131_c0_p8_r0_f18;
wire [31:0] stream_payload_b131_c0_p8_r0_f19;
wire [31:0] stream_payload_b131_c0_p8_r0_f20;
wire [31:0] stream_payload_b131_c0_p8_r0_f21;
wire [31:0] stream_payload_b131_c0_p8_r0_f22;
wire [31:0] stream_payload_b131_c0_p8_r0_f23;
wire [31:0] stream_payload_b131_c0_p8_r0_f24;
wire [31:0] stream_enqueue_p8_field0 = (blk40000136_r0_c0_commit ? 32'd4294967295 : direct_out_b40000131_c0_s3_use_e0_exclude_c0_s3);
wire [31:0] stream_enqueue_p8_field1;
wire [31:0] stream_enqueue_p8_field2;
wire [31:0] stream_enqueue_p8_field3;
wire [31:0] stream_enqueue_p8_field4;
wire [31:0] stream_enqueue_p8_field5;
wire [31:0] stream_enqueue_p8_field6;
wire [31:0] stream_enqueue_p8_field7;
wire [31:0] stream_enqueue_p8_field8;
wire [31:0] stream_enqueue_p8_field9 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f9 : 32'd0);
wire [31:0] stream_enqueue_p8_field10 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f10 : 32'd0);
wire [31:0] stream_enqueue_p8_field11 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f11 : 32'd0);
wire [31:0] stream_enqueue_p8_field12 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f12 : 32'd0);
wire [31:0] stream_enqueue_p8_field13 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f13 : 32'd0);
wire [31:0] stream_enqueue_p8_field14 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f14 : 32'd0);
wire [31:0] stream_enqueue_p8_field15 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f15 : 32'd0);
wire [31:0] stream_enqueue_p8_field16 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f16 : 32'd0);
wire [31:0] stream_enqueue_p8_field17 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f17 : 32'd0);
wire [31:0] stream_enqueue_p8_field18 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f18 : 32'd0);
wire [31:0] stream_enqueue_p8_field19 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f19 : 32'd0);
wire [31:0] stream_enqueue_p8_field20 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f20 : 32'd0);
wire [31:0] stream_enqueue_p8_field21 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f21 : 32'd0);
wire [31:0] stream_enqueue_p8_field22 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f22 : 32'd0);
wire [31:0] stream_enqueue_p8_field23 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f23 : 32'd0);
wire [31:0] stream_enqueue_p8_field24 = (blk40000131_r0_c0_commit ? stream_payload_b131_c0_p8_r0_f24 : 32'd0);
wire endpoint8_quota = (blk40000131_r0_live | blk40000136_r0_live);
wire endpoint8_enqueue = (blk40000131_r0_c0_commit | blk40000136_r0_c0_commit);
wire [31:0] stream_payload_b21_c0_p10_r0_f1;
wire [31:0] stream_payload_b121_c0_p10_r0_f1;
wire [31:0] stream_enqueue_p10_field1 = ((((blk40000012_r0_c0_commit ? direct_out_b40000012_c0_s16_use_e0_exclude_c0_s16 : 32'd0) | (blk40000021_r0_c0_commit ? stream_payload_b21_c0_p10_r0_f1 : 32'd0)) | ((blk40000023_r0_c0_commit ? direct_out_b40000023_c0_s15_use_e0_exclude_c0_s15 : 32'd0) | (blk40000051_r0_c0_commit ? direct_out_b40000051_c0_s15_use_e0_exclude_c0_s15 : 32'd0))) | ((blk40000095_r0_c0_commit ? direct_out_b40000095_c0_s17_use_e0_exclude_c0_s17 : 32'd0) | (blk40000121_r0_c0_commit ? stream_payload_b121_c0_p10_r0_f1 : 32'd0)));
wire endpoint10_quota = (((((blk40000012_r0_live | blk40000021_r0_live) | blk40000023_r0_live) | blk40000051_r0_live) | blk40000095_r0_live) | blk40000121_r0_live);
wire endpoint10_enqueue = (((((blk40000012_r0_c0_commit | blk40000021_r0_c0_commit) | blk40000023_r0_c0_commit) | blk40000051_r0_c0_commit) | blk40000095_r0_c0_commit) | blk40000121_r0_c0_commit);
wire capture_b27_c0_s2_enable_source_issue = blk40000027_commit[0];
wire capture_b30_c0_s1_enable_source_issue = blk40000030_commit[0];
wire capture_b30_c1_s2_enable_source_issue = blk40000030_commit[1];
wire capture_b36_c0_s3_enable_source_issue = blk40000036_commit[0];
wire capture_b36_c1_s2_enable_source_issue = blk40000036_commit[1];
wire capture_b36_c1_s2_enable_source_physical0_valid = capture_b36_c1_s2_enable_source_physical0_valid_q;
wire capture_b37_c0_s2_enable_source_issue = blk40000037_commit[0];
wire capture_b37_c1_s2_enable_source_issue = blk40000037_commit[1];
wire capture_b38_c0_s1_enable_source_issue = blk40000038_commit[0];
wire capture_b56_c0_s2_enable_source_issue = blk40000056_commit[0];
wire capture_b56_c0_s5_enable_source_issue = blk40000056_commit[0];
wire capture_b56_c0_s7_enable_source_issue = blk40000056_commit[0];
wire capture_b56_c0_s9_enable_source_issue = blk40000056_commit[0];
wire capture_b56_c0_s11_enable_source_issue = blk40000056_commit[0];
wire capture_b56_c0_s13_enable_source_issue = blk40000056_commit[0];
wire capture_b56_c0_s15_enable_source_issue = blk40000056_commit[0];
wire capture_b56_c0_s17_enable_source_issue = blk40000056_commit[0];
wire capture_b56_c0_s20_enable_source_issue = blk40000056_commit[0];
wire capture_b56_c1_s2_enable_source_issue = blk40000056_commit[1];
wire capture_b66_c1_s0_enable_source_issue = blk40000066_commit[1];
wire capture_b83_c1_s0_enable_source_issue = blk40000083_commit[1];
wire capture_b83_c1_s2_enable_source_issue = blk40000083_commit[1];
wire capture_b90_c0_s4_enable_source_issue = blk40000090_commit[0];
wire capture_b90_c0_s5_enable_source_issue = blk40000090_commit[0];
wire capture_b90_c0_s10_enable_source_issue = blk40000090_commit[0];
wire capture_b90_c0_s11_enable_source_issue = blk40000090_commit[0];
wire capture_b90_c0_s12_enable_source_issue = blk40000090_commit[0];
wire capture_b90_c0_s13_enable_source_issue = blk40000090_commit[0];
wire capture_b90_c0_s14_enable_source_issue = blk40000090_commit[0];
wire capture_b90_c3_s1_enable_source_issue = blk40000090_commit[3];
wire capture_b94_c0_s4_enable_source_issue = blk40000094_commit[0];
wire capture_b94_c0_s5_enable_source_issue = blk40000094_commit[0];
wire capture_b94_c1_s2_enable_source_issue = blk40000094_commit[1];
wire capture_b94_c1_s2_enable_source_physical0_valid = capture_b94_c1_s2_enable_source_physical0_valid_q;
wire capture_b124_c0_s4_enable_source_issue = blk40000124_commit[0];
wire capture_b124_c0_s5_enable_source_issue = blk40000124_commit[0];
wire capture_b124_c0_s7_enable_source_issue = blk40000124_commit[0];
wire capture_b124_c2_s1_enable_source_issue = blk40000124_commit[2];
wire capture_b124_c3_s3_enable_source_issue = blk40000124_commit[3];
wire capture_b124_c3_s5_enable_source_issue = blk40000124_commit[3];
wire capture_b132_c0_s2_enable_source_issue = blk40000132_commit[0];
wire capture_b132_c0_s3_enable_source_issue = blk40000132_commit[0];
wire capture_b132_c0_s4_enable_source_issue = blk40000132_commit[0];
wire capture_b132_c0_s5_enable_source_issue = blk40000132_commit[0];
wire capture_b132_c0_s6_enable_source_issue = blk40000132_commit[0];
wire capture_b132_c0_s7_enable_source_issue = blk40000132_commit[0];
wire capture_b132_c0_s8_enable_source_issue = blk40000132_commit[0];
wire capture_b133_c0_s3_enable_source_issue = blk40000133_commit[0];
wire capture_b133_c0_s4_enable_source_issue = blk40000133_commit[0];
wire capture_b133_c0_s5_enable_source_issue = blk40000133_commit[0];
wire capture_b133_c0_s6_enable_source_issue = blk40000133_commit[0];
wire capture_b133_c0_s7_enable_source_issue = blk40000133_commit[0];
wire capture_b133_c0_s8_enable_source_issue = blk40000133_commit[0];
wire capture_b133_c0_s9_enable_source_issue = blk40000133_commit[0];
wire capture_b135_c0_s3_enable_source_issue = blk40000135_commit[0];
wire capture_b135_c0_s4_enable_source_issue = blk40000135_commit[0];
wire capture_b135_c0_s5_enable_source_issue = blk40000135_commit[0];
wire capture_b135_c0_s6_enable_source_issue = blk40000135_commit[0];
wire capture_b135_c0_s7_enable_source_issue = blk40000135_commit[0];
wire capture_b135_c0_s8_enable_source_issue = blk40000135_commit[0];
wire capture_b135_c0_s9_enable_source_issue = blk40000135_commit[0];
wire [31:0] lreg_shared_w32_0_mux_0_value = (capture_b90_c3_s1_enable_source_issue ? direct_out_b40000090_c3_s1_use_e3_exclude_c3_s1 : direct_out_b40000124_c3_s5_use_e3_exclude_c3_s5);
wire [31:0] lreg_shared_w32_0_val = lreg_shared_w32_0_q;
wire operator0_request = (blk40000041_r0_live & blk40000041_commit[0]);
wire operator1_request = (blk40000044_r0_live & blk40000044_commit[0]);
wire operator0_body_slot0_live = (operator0_request | operator0_body_slot0_live_q);
wire [1:0] operator0_body_slot0_age = (operator0_request ? 2'd0 : operator0_body_slot0_age_q);
wire [1:0] operator0_body_slot0_age_saved = operator0_body_slot0_age_q;
wire [31:0] operator0_body_slot0_scalar0_owner0;
wire [31:0] operator0_body_slot0_scalar1_owner0;
wire [31:0] operator0_body_slot0_scalar2_owner0;
wire operator0_body_operator0_event1_s0 = (operator0_body_slot0_live_q & ($unsigned({{62{1'b0}}, operator0_body_slot0_age_saved}) == $unsigned(64'd1)));
wire operator1_body_slot0_live = (operator1_request | operator1_body_slot0_live_q);
wire [1:0] operator1_body_slot0_age = (operator1_request ? 2'd0 : operator1_body_slot0_age_q);
wire [1:0] operator1_body_slot0_age_saved = operator1_body_slot0_age_q;
wire [31:0] operator1_body_slot0_scalar0_owner0;
wire [31:0] operator1_body_slot0_scalar1_owner0;
wire operator1_body_operator1_event1_s0 = (operator1_body_slot0_live_q & ($unsigned({{62{1'b0}}, operator1_body_slot0_age_saved}) == $unsigned(64'd1)));
wire [31:0] blk40000016_write_1_0_4175_data = input_home_p0_head0[31:0];
wire [31:0] blk40000016_write_1_0_4684_data = input_home_p0_head1[31:0];
wire [31:0] blk40000016_write_1_0_4685_data = input_home_p0_head2[31:0];
wire [31:0] blk40000016_write_1_0_4686_data = input_home_p0_head3[31:0];
wire [31:0] blk40000016_write_1_0_4687_data = input_home_p0_head4[31:0];
wire [31:0] blk40000016_write_1_0_4688_data = input_home_p0_head5[31:0];
wire [31:0] blk40000016_write_1_0_4689_data = input_home_p0_head6[31:0];
wire [31:0] blk40000016_write_1_0_4690_data = input_home_p0_head7[31:0];
wire [31:0] blk40000097_write_1_0_4382_data = input_home_p4_head0[31:0];
wire [31:0] blk40000097_write_1_0_5042_data = input_home_p4_head1[31:0];
wire [31:0] blk40000097_write_1_0_5043_data = input_home_p4_head2[31:0];
wire [31:0] blk40000097_write_1_0_5044_data = input_home_p4_head3[31:0];
wire [31:0] blk40000097_write_1_0_5045_data = input_home_p4_head4[31:0];
wire [31:0] blk40000097_write_1_0_5046_data = input_home_p4_head5[31:0];
wire [31:0] blk40000097_write_1_0_5047_data = input_home_p4_head6[31:0];
wire [31:0] blk40000097_write_1_0_5048_data = input_home_p4_head7[31:0];
wire [31:0] blk40000097_write_1_0_5049_data = input_home_p4_head8[31:0];
wire [31:0] blk40000097_write_1_0_5050_data = input_home_p4_head9[31:0];
wire [31:0] blk40000107_write_1_0_4417_data = input_home_p7_head0[31:0];
wire [31:0] blk40000107_write_1_0_5076_data = input_home_p7_head1[31:0];
wire [31:0] blk40000107_write_1_0_5077_data = input_home_p7_head2[31:0];
wire [31:0] blk40000107_write_1_0_5078_data = input_home_p7_head3[31:0];
wire [31:0] blk40000107_write_1_0_5079_data = input_home_p7_head4[31:0];
wire [31:0] blk40000107_write_1_0_5080_data = input_home_p7_head5[31:0];
wire [31:0] blk40000107_write_1_0_5081_data = input_home_p7_head6[31:0];
wire [31:0] blk40000107_write_1_0_5082_data = input_home_p7_head7[31:0];
wire [31:0] blk40000107_write_1_0_5083_data = input_home_p7_head8[31:0];
wire [31:0] blk40000107_write_1_0_5084_data = input_home_p7_head9[31:0];
wire blk40000003_write_3_0_4284_enable = (blk40000003_r0_live & blk40000003_r0_take_0);
wire blk40000004_write_3_0_4284_enable = (blk40000004_r0_live & blk40000004_r0_take_0);
wire blk40000063_write_3_0_4284_enable = (blk40000063_r0_live & blk40000063_r0_take_0);
wire blk40000063_write_3_1_4272_enable = (blk40000063_r0_live & blk40000063_r0_take_1);
wire blk40000099_write_3_0_4415_enable = (blk40000099_r0_live & blk40000099_r0_take_0);
wire blk40000099_write_3_1_4408_enable = (blk40000099_r0_live & blk40000099_r0_take_1);
wire blk40000101_write_3_0_4415_enable = (blk40000101_r0_live & blk40000101_r0_take_0);
wire blk40000101_write_3_2_4408_enable = (blk40000101_r0_live & blk40000101_r0_take_2);
wire blk40000103_write_3_0_4408_enable = (blk40000103_r0_live & blk40000103_r0_take_0);
wire blk40000109_write_3_0_4450_enable = (blk40000109_r0_live & blk40000109_r0_take_0);
wire blk40000109_write_3_1_4443_enable = (blk40000109_r0_live & blk40000109_r0_take_1);
wire blk40000111_write_3_0_4450_enable = (blk40000111_r0_live & blk40000111_r0_take_0);
wire blk40000111_write_3_2_4443_enable = (blk40000111_r0_live & blk40000111_r0_take_2);
wire blk40000113_write_3_0_4443_enable = (blk40000113_r0_live & blk40000113_r0_take_0);
wire arch_w_r4290_c0_or0 = (|{blk40000003_write_3_0_4284_enable, blk40000004_write_3_0_4284_enable});
wire arch_w_r4290_c0_or1 = (|{blk40000063_write_3_0_4284_enable, blk40000063_write_3_1_4272_enable});
wire [31:0] arch_w_r4290_c0_2_value = (arch_w_r4290_c0_or0 ? initial_r4113_read : blk40000016_write_1_0_4684_data);
wire arch_w_r4290_c0_2_valid = (arch_w_r4290_c0_or0 | blk40000016_r0_c0_commit);
wire [31:0] arch_w_r4290_c0_3_value = (arch_w_r4290_c0_2_valid ? arch_w_r4290_c0_2_value : 32'd0);
wire arch_w_r4290_c0_3_valid = (arch_w_r4290_c0_2_valid | arch_w_r4290_c0_or1);
wire arch_w_r4289_c0_or0 = (|{blk40000003_write_3_0_4284_enable, blk40000004_write_3_0_4284_enable});
wire arch_w_r4289_c0_or1 = (|{blk40000063_write_3_0_4284_enable, blk40000063_write_3_1_4272_enable});
wire [31:0] arch_w_r4289_c0_2_value = (arch_w_r4289_c0_or0 ? initial_r4112_read : blk40000016_write_1_0_4685_data);
wire arch_w_r4289_c0_2_valid = (arch_w_r4289_c0_or0 | blk40000016_r0_c0_commit);
wire [31:0] arch_w_r4289_c0_3_value = (arch_w_r4289_c0_2_valid ? arch_w_r4289_c0_2_value : 32'd0);
wire arch_w_r4289_c0_3_valid = (arch_w_r4289_c0_2_valid | arch_w_r4289_c0_or1);
wire arch_w_r4288_c0_or0 = (|{blk40000003_write_3_0_4284_enable, blk40000004_write_3_0_4284_enable});
wire arch_w_r4288_c0_or1 = (|{blk40000063_write_3_0_4284_enable, blk40000063_write_3_1_4272_enable});
wire [31:0] arch_w_r4288_c0_2_value = (arch_w_r4288_c0_or0 ? initial_r4111_read : blk40000016_write_1_0_4686_data);
wire arch_w_r4288_c0_2_valid = (arch_w_r4288_c0_or0 | blk40000016_r0_c0_commit);
wire [31:0] arch_w_r4288_c0_3_value = (arch_w_r4288_c0_2_valid ? arch_w_r4288_c0_2_value : 32'd0);
wire arch_w_r4288_c0_3_valid = (arch_w_r4288_c0_2_valid | arch_w_r4288_c0_or1);
wire arch_w_r4287_c0_or0 = (|{blk40000003_write_3_0_4284_enable, blk40000004_write_3_0_4284_enable});
wire arch_w_r4287_c0_or1 = (|{blk40000063_write_3_0_4284_enable, blk40000063_write_3_1_4272_enable});
wire [31:0] arch_w_r4287_c0_2_value = (arch_w_r4287_c0_or0 ? initial_r4110_read : blk40000016_write_1_0_4687_data);
wire arch_w_r4287_c0_2_valid = (arch_w_r4287_c0_or0 | blk40000016_r0_c0_commit);
wire [31:0] arch_w_r4287_c0_3_value = (arch_w_r4287_c0_2_valid ? arch_w_r4287_c0_2_value : 32'd0);
wire arch_w_r4287_c0_3_valid = (arch_w_r4287_c0_2_valid | arch_w_r4287_c0_or1);
wire arch_w_r4286_c0_or0 = (|{blk40000003_write_3_0_4284_enable, blk40000004_write_3_0_4284_enable});
wire arch_w_r4286_c0_or1 = (|{blk40000063_write_3_0_4284_enable, blk40000063_write_3_1_4272_enable});
wire [31:0] arch_w_r4286_c0_2_value = (arch_w_r4286_c0_or0 ? initial_r4109_read : blk40000016_write_1_0_4688_data);
wire arch_w_r4286_c0_2_valid = (arch_w_r4286_c0_or0 | blk40000016_r0_c0_commit);
wire [31:0] arch_w_r4286_c0_3_value = (arch_w_r4286_c0_2_valid ? arch_w_r4286_c0_2_value : 32'd0);
wire arch_w_r4286_c0_3_valid = (arch_w_r4286_c0_2_valid | arch_w_r4286_c0_or1);
wire arch_w_r4285_c0_or0 = (|{blk40000003_write_3_0_4284_enable, blk40000004_write_3_0_4284_enable});
wire arch_w_r4285_c0_or1 = (|{blk40000063_write_3_0_4284_enable, blk40000063_write_3_1_4272_enable});
wire [31:0] arch_w_r4285_c0_2_value = (arch_w_r4285_c0_or0 ? initial_r4108_read : blk40000016_write_1_0_4689_data);
wire arch_w_r4285_c0_2_valid = (arch_w_r4285_c0_or0 | blk40000016_r0_c0_commit);
wire [31:0] arch_w_r4285_c0_3_value = (arch_w_r4285_c0_2_valid ? arch_w_r4285_c0_2_value : 32'd0);
wire arch_w_r4285_c0_3_valid = (arch_w_r4285_c0_2_valid | arch_w_r4285_c0_or1);
wire arch_w_r4284_c0_or0 = (|{blk40000003_write_3_0_4284_enable, blk40000004_write_3_0_4284_enable});
wire arch_w_r4284_c0_or1 = (|{blk40000063_write_3_0_4284_enable, blk40000063_write_3_1_4272_enable});
wire [31:0] arch_w_r4284_c0_2_value = (arch_w_r4284_c0_or0 ? initial_r4107_read : blk40000016_write_1_0_4690_data);
wire arch_w_r4284_c0_2_valid = (arch_w_r4284_c0_or0 | blk40000016_r0_c0_commit);
wire [31:0] arch_w_r4284_c0_3_value = (arch_w_r4284_c0_2_valid ? arch_w_r4284_c0_2_value : 32'd0);
wire arch_w_r4284_c0_3_valid = (arch_w_r4284_c0_2_valid | arch_w_r4284_c0_or1);
wire arch_w_r4414_c0_or0 = (|{blk40000099_write_3_1_4408_enable, blk40000101_write_3_2_4408_enable, blk40000103_write_3_0_4408_enable});
wire [31:0] arch_w_r4414_c0_1_value = (blk40000097_r0_c0_commit ? blk40000097_write_1_0_4382_data : initial_r4126_read);
wire arch_w_r4414_c0_1_valid = (blk40000097_r0_c0_commit | arch_w_r4414_c0_or0);
wire arch_w_r4413_c0_or0 = (|{blk40000099_write_3_1_4408_enable, blk40000101_write_3_2_4408_enable, blk40000103_write_3_0_4408_enable});
wire [31:0] arch_w_r4413_c0_1_value = (blk40000097_r0_c0_commit ? blk40000097_write_1_0_5042_data : initial_r4122_read);
wire arch_w_r4413_c0_1_valid = (blk40000097_r0_c0_commit | arch_w_r4413_c0_or0);
wire arch_w_r4408_c0_or0 = (|{blk40000099_write_3_1_4408_enable, blk40000101_write_3_2_4408_enable, blk40000103_write_3_0_4408_enable});
wire [31:0] arch_w_r4408_c0_1_value = (blk40000097_r0_c0_commit ? blk40000097_write_1_0_5044_data : initial_r4102_read);
wire arch_w_r4408_c0_1_valid = (blk40000097_r0_c0_commit | arch_w_r4408_c0_or0);
wire arch_w_r4409_c0_or0 = (|{blk40000099_write_3_1_4408_enable, blk40000101_write_3_2_4408_enable, blk40000103_write_3_0_4408_enable});
wire [31:0] arch_w_r4409_c0_1_value = (blk40000097_r0_c0_commit ? blk40000097_write_1_0_5045_data : initial_r4103_read);
wire arch_w_r4409_c0_1_valid = (blk40000097_r0_c0_commit | arch_w_r4409_c0_or0);
wire arch_w_r4410_c0_or0 = (|{blk40000099_write_3_1_4408_enable, blk40000101_write_3_2_4408_enable, blk40000103_write_3_0_4408_enable});
wire [31:0] arch_w_r4410_c0_1_value = (blk40000097_r0_c0_commit ? blk40000097_write_1_0_5046_data : initial_r4104_read);
wire arch_w_r4410_c0_1_valid = (blk40000097_r0_c0_commit | arch_w_r4410_c0_or0);
wire arch_w_r4411_c0_or0 = (|{blk40000099_write_3_1_4408_enable, blk40000101_write_3_2_4408_enable, blk40000103_write_3_0_4408_enable});
wire [31:0] arch_w_r4411_c0_1_value = (blk40000097_r0_c0_commit ? blk40000097_write_1_0_5047_data : initial_r4105_read);
wire arch_w_r4411_c0_1_valid = (blk40000097_r0_c0_commit | arch_w_r4411_c0_or0);
wire arch_w_r4412_c0_or0 = (|{blk40000099_write_3_1_4408_enable, blk40000101_write_3_2_4408_enable, blk40000103_write_3_0_4408_enable});
wire [31:0] arch_w_r4412_c0_1_value = (blk40000097_r0_c0_commit ? blk40000097_write_1_0_5048_data : initial_r4106_read);
wire arch_w_r4412_c0_1_valid = (blk40000097_r0_c0_commit | arch_w_r4412_c0_or0);
wire arch_w_r4415_c0_or0 = (|{blk40000099_write_3_0_4415_enable, blk40000099_write_3_1_4408_enable, blk40000101_write_3_0_4415_enable, blk40000101_write_3_2_4408_enable, blk40000103_write_3_0_4408_enable});
wire [31:0] arch_w_r4415_c0_1_value = (blk40000097_r0_c0_commit ? blk40000097_write_1_0_5050_data : initial_r4128_read);
wire arch_w_r4415_c0_1_valid = (blk40000097_r0_c0_commit | arch_w_r4415_c0_or0);
wire arch_w_r4449_c0_or0 = (|{blk40000109_write_3_1_4443_enable, blk40000111_write_3_2_4443_enable, blk40000113_write_3_0_4443_enable});
wire [31:0] arch_w_r4449_c0_1_value = (blk40000107_r0_c0_commit ? blk40000107_write_1_0_4417_data : initial_r4126_read);
wire arch_w_r4449_c0_1_valid = (blk40000107_r0_c0_commit | arch_w_r4449_c0_or0);
wire arch_w_r4448_c0_or0 = (|{blk40000109_write_3_1_4443_enable, blk40000111_write_3_2_4443_enable, blk40000113_write_3_0_4443_enable});
wire [31:0] arch_w_r4448_c0_1_value = (blk40000107_r0_c0_commit ? blk40000107_write_1_0_5076_data : initial_r4122_read);
wire arch_w_r4448_c0_1_valid = (blk40000107_r0_c0_commit | arch_w_r4448_c0_or0);
wire arch_w_r4443_c0_or0 = (|{blk40000109_write_3_1_4443_enable, blk40000111_write_3_2_4443_enable, blk40000113_write_3_0_4443_enable});
wire [31:0] arch_w_r4443_c0_1_value = (blk40000107_r0_c0_commit ? blk40000107_write_1_0_5078_data : initial_r4102_read);
wire arch_w_r4443_c0_1_valid = (blk40000107_r0_c0_commit | arch_w_r4443_c0_or0);
wire arch_w_r4444_c0_or0 = (|{blk40000109_write_3_1_4443_enable, blk40000111_write_3_2_4443_enable, blk40000113_write_3_0_4443_enable});
wire [31:0] arch_w_r4444_c0_1_value = (blk40000107_r0_c0_commit ? blk40000107_write_1_0_5079_data : initial_r4103_read);
wire arch_w_r4444_c0_1_valid = (blk40000107_r0_c0_commit | arch_w_r4444_c0_or0);
wire arch_w_r4445_c0_or0 = (|{blk40000109_write_3_1_4443_enable, blk40000111_write_3_2_4443_enable, blk40000113_write_3_0_4443_enable});
wire [31:0] arch_w_r4445_c0_1_value = (blk40000107_r0_c0_commit ? blk40000107_write_1_0_5080_data : initial_r4104_read);
wire arch_w_r4445_c0_1_valid = (blk40000107_r0_c0_commit | arch_w_r4445_c0_or0);
wire arch_w_r4446_c0_or0 = (|{blk40000109_write_3_1_4443_enable, blk40000111_write_3_2_4443_enable, blk40000113_write_3_0_4443_enable});
wire [31:0] arch_w_r4446_c0_1_value = (blk40000107_r0_c0_commit ? blk40000107_write_1_0_5081_data : initial_r4105_read);
wire arch_w_r4446_c0_1_valid = (blk40000107_r0_c0_commit | arch_w_r4446_c0_or0);
wire arch_w_r4447_c0_or0 = (|{blk40000109_write_3_1_4443_enable, blk40000111_write_3_2_4443_enable, blk40000113_write_3_0_4443_enable});
wire [31:0] arch_w_r4447_c0_1_value = (blk40000107_r0_c0_commit ? blk40000107_write_1_0_5082_data : initial_r4106_read);
wire arch_w_r4447_c0_1_valid = (blk40000107_r0_c0_commit | arch_w_r4447_c0_or0);
wire arch_w_r4450_c0_or0 = (|{blk40000109_write_3_0_4450_enable, blk40000109_write_3_1_4443_enable, blk40000111_write_3_0_4450_enable, blk40000111_write_3_2_4443_enable, blk40000113_write_3_0_4443_enable});
wire [31:0] arch_w_r4450_c0_1_value = (blk40000107_r0_c0_commit ? blk40000107_write_1_0_5084_data : initial_r4128_read);
wire arch_w_r4450_c0_1_valid = (blk40000107_r0_c0_commit | arch_w_r4450_c0_or0);
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_select = (blk40000027_r0_live & blk40000027_r0_c0_active);
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_value = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_select ? direct_out_b40000027_c0_s0_use_e0_exclude_c0_s0 : direct_out_b40000036_c1_s0_use_e1_exclude_c1_s0);
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_valid = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_select | (blk40000036_r0_live & blk40000036_r0_c1_active));
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_select = (blk40000090_r0_live & blk40000090_r0_c1_active);
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_value = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_select ? direct_out_b40000090_c1_s0_use_e1_exclude_c1_s0 : direct_out_b40000094_c1_s0_use_e1_exclude_c1_s0);
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_valid = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_select | (blk40000094_r0_live & blk40000094_r0_c1_active));
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_2_value = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_valid ? fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_value : fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_value);
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_2_valid = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_valid | fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_valid);
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_3_value = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_2_valid ? fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_2_value : direct_out_b40000124_c1_s0_use_e1_exclude_c1_s0);
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_a_drive = ((((((blk40000027_r0_live & blk40000027_r0_c0_active) | (blk40000036_r0_live & blk40000036_r0_c1_active)) | (blk40000090_r0_live & blk40000090_r0_c1_active)) | (blk40000094_r0_live & blk40000094_r0_c1_active)) | (blk40000124_r0_live & blk40000124_r0_c1_active)) ? fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_3_value : 15'd0);
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_ce_drive = ((((blk40000027_r0_live & blk40000027_r0_c0_active) | (blk40000036_r0_live & blk40000036_r0_c1_active)) | ((blk40000090_r0_live & blk40000090_r0_c1_active) | (blk40000094_r0_live & blk40000094_r0_c1_active))) | (blk40000124_r0_live & blk40000124_r0_c1_active));
wire [31:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_a_drive = (((blk40000018_r0_live | blk40000101_r0_live) | blk40000111_r0_live) ? 32'd1 : 32'd0);
wire [3:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm0;
wire [3:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm1;
wire [3:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm2;
wire [3:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_0_value = (blk40000018_r0_live ? fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm0 : fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm1);
wire fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_0_valid = (blk40000018_r0_live | blk40000101_r0_live);
wire [3:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_1_value = (fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_0_valid ? fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_0_value : fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm2);
wire [3:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_b_drive = (((blk40000018_r0_live | blk40000101_r0_live) | blk40000111_r0_live) ? fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_1_value : 4'd0);
wire fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_ce_drive = ((blk40000018_r0_live | blk40000101_r0_live) | blk40000111_r0_live);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [11:0] arch_r4096;
initial arch_r4096 = 0;
reg [2:0] arch_r4098;
initial arch_r4098 = 0;
reg arch_r4099;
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
reg [31:0] arch_r4113;
initial arch_r4113 = 0;
reg [31:0] arch_r4114;
initial arch_r4114 = 0;
reg [31:0] arch_r4115;
initial arch_r4115 = 0;
reg [31:0] arch_r4116;
initial arch_r4116 = 0;
reg [31:0] arch_r4117;
initial arch_r4117 = 0;
reg [31:0] arch_r4118;
initial arch_r4118 = 0;
reg [6:0] arch_r4119;
initial arch_r4119 = 0;
reg [6:0] arch_r4120;
initial arch_r4120 = 0;
reg [31:0] arch_r4121;
initial arch_r4121 = 0;
reg [31:0] arch_r4122;
initial arch_r4122 = 0;
reg [31:0] arch_r4123;
initial arch_r4123 = 0;
reg [31:0] arch_r4124;
initial arch_r4124 = 0;
reg [6:0] arch_r4125;
initial arch_r4125 = 0;
reg [31:0] arch_r4126;
initial arch_r4126 = 0;
reg [6:0] arch_r4127;
initial arch_r4127 = 0;
reg [31:0] arch_r4128;
initial arch_r4128 = 0;
reg arch_r4129;
initial arch_r4129 = 0;
reg arch_r4130;
initial arch_r4130 = 0;
reg arch_r4131;
initial arch_r4131 = 0;
reg arch_r4132;
initial arch_r4132 = 0;
reg [1:0] arch_r4133;
initial arch_r4133 = 0;
reg [1:0] arch_r4134;
initial arch_r4134 = 0;
reg arch_r4135;
initial arch_r4135 = 0;
reg [9:0] arch_r4136;
initial arch_r4136 = 0;
reg [31:0] arch_r4137;
initial arch_r4137 = 0;
reg [31:0] arch_r4138;
initial arch_r4138 = 0;
reg arch_r4139;
initial arch_r4139 = 0;
reg [31:0] arch_r4140;
initial arch_r4140 = 0;
reg [31:0] arch_r4141;
initial arch_r4141 = 0;
reg [31:0] arch_r4142;
initial arch_r4142 = 0;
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
reg arch_r4159;
initial arch_r4159 = 0;
reg [9:0] arch_r4160;
initial arch_r4160 = 0;
reg [31:0] arch_r4161;
initial arch_r4161 = 0;
reg [31:0] arch_r4162;
initial arch_r4162 = 0;
reg [31:0] arch_r4163;
initial arch_r4163 = 0;
reg [31:0] arch_r4164;
initial arch_r4164 = 0;
reg [9:0] arch_r4165;
initial arch_r4165 = 0;
reg arch_r4166;
initial arch_r4166 = 0;
reg [1:0] arch_r4167;
initial arch_r4167 = 0;
reg [1:0] arch_r4168;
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
reg [31:0] arch_r4175;
initial arch_r4175 = 0;
reg [3:0] arch_r4184;
initial arch_r4184 = 0;
reg arch_r4185;
initial arch_r4185 = 0;
reg arch_r4186;
initial arch_r4186 = 0;
reg [9:0] arch_r4187;
initial arch_r4187 = 0;
reg arch_r4188;
initial arch_r4188 = 0;
reg [31:0] arch_r4196;
initial arch_r4196 = 0;
reg [9:0] arch_r4197;
initial arch_r4197 = 0;
reg [5:0] arch_r4198;
initial arch_r4198 = 0;
reg [31:0] arch_r4199;
initial arch_r4199 = 0;
reg [10:0] arch_r4201;
initial arch_r4201 = 0;
reg [5:0] arch_r4202;
initial arch_r4202 = 0;
reg [6:0] arch_r4203;
initial arch_r4203 = 0;
reg [6:0] arch_r4204;
initial arch_r4204 = 0;
reg arch_r4205;
initial arch_r4205 = 0;
reg [6:0] arch_r4206;
initial arch_r4206 = 0;
reg arch_r4207;
initial arch_r4207 = 0;
reg [13:0] arch_r4208;
initial arch_r4208 = 0;
reg [11:0] arch_r4209;
initial arch_r4209 = 0;
reg arch_r4211;
initial arch_r4211 = 0;
reg [6:0] arch_r4212;
initial arch_r4212 = 0;
reg [31:0] arch_r4223;
initial arch_r4223 = 0;
reg [31:0] arch_r4226;
initial arch_r4226 = 0;
reg [31:0] arch_r4227;
initial arch_r4227 = 0;
reg [31:0] arch_r4229;
initial arch_r4229 = 0;
reg arch_r4235;
initial arch_r4235 = 0;
reg [6:0] arch_r4236;
initial arch_r4236 = 0;
reg [6:0] arch_r4237;
initial arch_r4237 = 0;
reg arch_r4238;
initial arch_r4238 = 0;
reg arch_r4241;
initial arch_r4241 = 0;
reg [6:0] arch_r4257;
initial arch_r4257 = 0;
reg [6:0] arch_r4258;
initial arch_r4258 = 0;
reg [2:0] arch_r4259;
initial arch_r4259 = 0;
reg [9:0] arch_r4262;
initial arch_r4262 = 0;
reg [6:0] arch_r4263;
initial arch_r4263 = 0;
reg [1:0] arch_r4264;
initial arch_r4264 = 0;
reg [31:0] arch_r4267;
initial arch_r4267 = 0;
reg [12:0] arch_r4268;
initial arch_r4268 = 0;
reg [6:0] arch_r4269;
initial arch_r4269 = 0;
reg [6:0] arch_r4270;
initial arch_r4270 = 0;
reg [31:0] arch_r4279;
initial arch_r4279 = 0;
reg [6:0] arch_r4280;
initial arch_r4280 = 0;
reg [6:0] arch_r4281;
initial arch_r4281 = 0;
reg arch_r4282;
initial arch_r4282 = 0;
reg arch_r4283;
initial arch_r4283 = 0;
reg [31:0] arch_r4284;
initial arch_r4284 = 0;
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
reg [6:0] arch_r4292;
initial arch_r4292 = 0;
reg [6:0] arch_r4293;
initial arch_r4293 = 0;
reg [31:0] arch_r4294;
initial arch_r4294 = 0;
reg [31:0] arch_r4295;
initial arch_r4295 = 0;
reg [31:0] arch_r4296;
initial arch_r4296 = 0;
reg [31:0] arch_r4297;
initial arch_r4297 = 0;
reg [31:0] arch_r4298;
initial arch_r4298 = 0;
reg [31:0] arch_r4299;
initial arch_r4299 = 0;
reg [1:0] arch_r4300;
initial arch_r4300 = 0;
reg [1:0] arch_r4301;
initial arch_r4301 = 0;
reg arch_r4302;
initial arch_r4302 = 0;
reg [9:0] arch_r4303;
initial arch_r4303 = 0;
reg [31:0] arch_r4304;
initial arch_r4304 = 0;
reg [31:0] arch_r4305;
initial arch_r4305 = 0;
reg arch_r4306;
initial arch_r4306 = 0;
reg arch_r4307;
initial arch_r4307 = 0;
reg [1:0] arch_r4309;
initial arch_r4309 = 0;
reg arch_r4319;
initial arch_r4319 = 0;
reg arch_r4321;
initial arch_r4321 = 0;
reg arch_r4339;
initial arch_r4339 = 0;
reg arch_r4340;
initial arch_r4340 = 0;
reg [5:0] arch_r4342;
initial arch_r4342 = 0;
reg [7:0] arch_r4343;
initial arch_r4343 = 0;
reg [10:0] arch_r4344;
initial arch_r4344 = 0;
reg arch_r4345;
initial arch_r4345 = 0;
reg [6:0] arch_r4346;
initial arch_r4346 = 0;
reg [31:0] arch_r4347;
initial arch_r4347 = 0;
reg arch_r4348;
initial arch_r4348 = 0;
reg [31:0] arch_r4349;
initial arch_r4349 = 0;
reg [6:0] arch_r4350;
initial arch_r4350 = 0;
reg [6:0] arch_r4355;
initial arch_r4355 = 0;
reg [7:0] arch_r4356;
initial arch_r4356 = 0;
reg arch_r4357;
initial arch_r4357 = 0;
reg [6:0] arch_r4358;
initial arch_r4358 = 0;
reg [31:0] arch_r4359;
initial arch_r4359 = 0;
reg [11:0] arch_r4360;
initial arch_r4360 = 0;
reg [31:0] arch_r4363;
initial arch_r4363 = 0;
reg [31:0] arch_r4364;
initial arch_r4364 = 0;
reg [31:0] arch_r4365;
initial arch_r4365 = 0;
reg [24:0] arch_r4366;
initial arch_r4366 = 0;
reg [31:0] arch_r4367;
initial arch_r4367 = 0;
reg [31:0] arch_r4368;
initial arch_r4368 = 0;
reg [31:0] arch_r4369;
initial arch_r4369 = 0;
reg [31:0] arch_r4370;
initial arch_r4370 = 0;
reg [31:0] arch_r4371;
initial arch_r4371 = 0;
reg [31:0] arch_r4372;
initial arch_r4372 = 0;
reg arch_r4373;
initial arch_r4373 = 0;
reg [31:0] arch_r4374;
initial arch_r4374 = 0;
reg [4:0] arch_r4400;
initial arch_r4400 = 0;
reg [31:0] arch_r4401;
initial arch_r4401 = 0;
reg [31:0] arch_r4407;
initial arch_r4407 = 0;
reg [31:0] arch_r4408;
initial arch_r4408 = 0;
reg [31:0] arch_r4409;
initial arch_r4409 = 0;
reg [31:0] arch_r4410;
initial arch_r4410 = 0;
reg [31:0] arch_r4411;
initial arch_r4411 = 0;
reg [31:0] arch_r4412;
initial arch_r4412 = 0;
reg [31:0] arch_r4413;
initial arch_r4413 = 0;
reg [31:0] arch_r4414;
initial arch_r4414 = 0;
reg [31:0] arch_r4415;
initial arch_r4415 = 0;
reg [1:0] arch_r4416;
initial arch_r4416 = 0;
reg [4:0] arch_r4435;
initial arch_r4435 = 0;
reg [31:0] arch_r4436;
initial arch_r4436 = 0;
reg [31:0] arch_r4442;
initial arch_r4442 = 0;
reg [31:0] arch_r4443;
initial arch_r4443 = 0;
reg [31:0] arch_r4444;
initial arch_r4444 = 0;
reg [31:0] arch_r4445;
initial arch_r4445 = 0;
reg [31:0] arch_r4446;
initial arch_r4446 = 0;
reg [31:0] arch_r4447;
initial arch_r4447 = 0;
reg [31:0] arch_r4448;
initial arch_r4448 = 0;
reg [31:0] arch_r4449;
initial arch_r4449 = 0;
reg [31:0] arch_r4450;
initial arch_r4450 = 0;
reg [1:0] arch_r4451;
initial arch_r4451 = 0;
reg [1:0] arch_r4459;
initial arch_r4459 = 0;
reg [1:0] arch_r4463;
initial arch_r4463 = 0;
reg [5:0] arch_r4464;
initial arch_r4464 = 0;
reg [31:0] arch_r4465;
initial arch_r4465 = 0;
reg [7:0] arch_r4466;
initial arch_r4466 = 0;
reg [10:0] arch_r4467;
initial arch_r4467 = 0;
reg [6:0] arch_r4469;
initial arch_r4469 = 0;
reg [7:0] arch_r4470;
initial arch_r4470 = 0;
reg [11:0] arch_r4471;
initial arch_r4471 = 0;
reg arch_r4472;
initial arch_r4472 = 0;
reg [6:0] arch_r4473;
initial arch_r4473 = 0;
reg [1:0] arch_r4480;
initial arch_r4480 = 0;
reg [31:0] arch_r4481;
initial arch_r4481 = 0;
reg [31:0] arch_r4482;
initial arch_r4482 = 0;
reg [31:0] arch_r4483;
initial arch_r4483 = 0;
reg [31:0] arch_r4484;
initial arch_r4484 = 0;
reg [31:0] arch_r4485;
initial arch_r4485 = 0;
reg [31:0] arch_r4486;
initial arch_r4486 = 0;
reg [31:0] arch_r4487;
initial arch_r4487 = 0;
reg [31:0] arch_r4488;
initial arch_r4488 = 0;
reg [31:0] arch_r4489;
initial arch_r4489 = 0;
reg [31:0] arch_r4490;
initial arch_r4490 = 0;
reg [31:0] arch_r4491;
initial arch_r4491 = 0;
reg [31:0] arch_r4492;
initial arch_r4492 = 0;
reg [31:0] arch_r4493;
initial arch_r4493 = 0;
reg [31:0] arch_r4494;
initial arch_r4494 = 0;
reg [31:0] arch_r4495;
initial arch_r4495 = 0;
reg [31:0] arch_r4496;
initial arch_r4496 = 0;
reg [31:0] arch_r4497;
initial arch_r4497 = 0;
reg [31:0] arch_r4498;
initial arch_r4498 = 0;
reg [31:0] arch_r4499;
initial arch_r4499 = 0;
reg [31:0] arch_r4500;
initial arch_r4500 = 0;
reg [31:0] arch_r4501;
initial arch_r4501 = 0;
reg [31:0] arch_r4502;
initial arch_r4502 = 0;
reg [31:0] arch_r4503;
initial arch_r4503 = 0;
reg [31:0] arch_r4504;
initial arch_r4504 = 0;
reg [2:0] arch_r4505;
initial arch_r4505 = 0;
reg [31:0] arch_r4506;
initial arch_r4506 = 0;
reg [31:0] arch_r4507;
initial arch_r4507 = 0;
reg [31:0] arch_r4508;
initial arch_r4508 = 0;
reg [31:0] arch_r4509;
initial arch_r4509 = 0;
reg [31:0] arch_r4510;
initial arch_r4510 = 0;
reg [31:0] arch_r4511;
initial arch_r4511 = 0;
reg [31:0] arch_r4512;
initial arch_r4512 = 0;
reg [31:0] arch_r4513;
initial arch_r4513 = 0;
reg [31:0] arch_r4514;
initial arch_r4514 = 0;
reg [31:0] arch_r4515;
initial arch_r4515 = 0;
reg [31:0] arch_r4516;
initial arch_r4516 = 0;
reg [31:0] arch_r4517;
initial arch_r4517 = 0;
reg [31:0] arch_r4518;
initial arch_r4518 = 0;
reg [31:0] arch_r4519;
initial arch_r4519 = 0;
reg [31:0] arch_r4520;
initial arch_r4520 = 0;
reg [31:0] arch_r4521;
initial arch_r4521 = 0;
reg [31:0] arch_r4522;
initial arch_r4522 = 0;
reg [31:0] arch_r4523;
initial arch_r4523 = 0;
reg [31:0] arch_r4524;
initial arch_r4524 = 0;
reg [31:0] arch_r4525;
initial arch_r4525 = 0;
reg [31:0] arch_r4526;
initial arch_r4526 = 0;
reg [31:0] arch_r4527;
initial arch_r4527 = 0;
reg [31:0] arch_r4528;
initial arch_r4528 = 0;
reg [31:0] arch_r4529;
initial arch_r4529 = 0;
reg [2:0] arch_r4530;
initial arch_r4530 = 0;
reg arch_r4584;
initial arch_r4584 = 0;
reg [3:0] arch_r4633;
initial arch_r4633 = 0;
reg [3:0] arch_r4683;
initial arch_r4683 = 0;
reg arch_r4695;
initial arch_r4695 = 0;
reg [9:0] arch_r4788;
initial arch_r4788 = 0;
reg arch_r4820;
initial arch_r4820 = 0;
reg [11:0] arch_r4827;
initial arch_r4827 = 0;
reg [11:0] arch_r4946;
initial arch_r4946 = 0;
reg [31:0] arch_r5043;
initial arch_r5043 = 0;
reg [31:0] arch_r5049;
initial arch_r5049 = 0;
reg [3:0] arch_r5060;
initial arch_r5060 = 0;
reg [31:0] arch_r5077;
initial arch_r5077 = 0;
reg [31:0] arch_r5083;
initial arch_r5083 = 0;
reg [3:0] arch_r5094;
initial arch_r5094 = 0;
reg [1:0] arch_r5172;
initial arch_r5172 = 0;
reg [9:0] arch_r5173;
initial arch_r5173 = 0;
reg [11:0] arch_r5206;
initial arch_r5206 = 0;
reg [11:0] arch_r5207;
initial arch_r5207 = 0;
wire [31:0] arch_r4453 = arch_r4101;
wire [31:0] arch_r4454 = arch_r4102;
wire [31:0] arch_r4455 = arch_r4103;
wire [31:0] arch_r4456 = arch_r4104;
wire [31:0] arch_r4457 = arch_r4105;
wire [31:0] arch_r4458 = arch_r4106;
wire [31:0] arch_r4332 = arch_r4117;
wire [31:0] arch_r4331 = arch_r4118;
wire [31:0] arch_r4330 = arch_r4121;
wire [31:0] arch_r4460 = arch_r4122;
wire [31:0] arch_r4329 = arch_r4123;
wire [6:0] arch_r4362 = arch_r4125;
wire [31:0] arch_r4461 = arch_r4126;
wire [31:0] arch_r4462 = arch_r4128;
wire [1:0] arch_r4328 = arch_r4133;
wire arch_r4327 = arch_r4135;
wire [31:0] arch_r4325 = arch_r4137;
wire [31:0] arch_r4324 = arch_r4138;
wire [6:0] arch_r4210 = arch_r4212;
wire [6:0] arch_r4222 = arch_r4257;
wire [6:0] arch_r4239 = arch_r4258;
wire [9:0] arch_r4225 = arch_r4262;
wire [9:0] arch_r4228 = arch_r4262;
wire [31:0] arch_r4690 = arch_r4284;
wire [31:0] arch_r4689 = arch_r4285;
wire [31:0] arch_r4688 = arch_r4286;
wire [31:0] arch_r4687 = arch_r4287;
wire [31:0] arch_r4686 = arch_r4288;
wire [31:0] arch_r4685 = arch_r4289;
wire [31:0] arch_r4684 = arch_r4290;
wire [31:0] arch_r4402 = arch_r4401;
wire [31:0] arch_r5044 = arch_r4408;
wire [31:0] arch_r5045 = arch_r4409;
wire [31:0] arch_r5046 = arch_r4410;
wire [31:0] arch_r5047 = arch_r4411;
wire [31:0] arch_r5048 = arch_r4412;
wire [31:0] arch_r5042 = arch_r4413;
wire [31:0] arch_r4382 = arch_r4414;
wire [31:0] arch_r4437 = arch_r4436;
wire [31:0] arch_r5078 = arch_r4443;
wire [31:0] arch_r5079 = arch_r4444;
wire [31:0] arch_r5080 = arch_r4445;
wire [31:0] arch_r5081 = arch_r4446;
wire [31:0] arch_r5082 = arch_r4447;
wire [31:0] arch_r5076 = arch_r4448;
wire [31:0] arch_r4417 = arch_r4449;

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

// FU c0.int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72[0]
wire [31:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(32),
    .SHIFT_W(5),
    .OUT_WIDTH(32),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_ce_drive),
    .sel(2'd0),
    .a(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_y)
);

// bank_3 (2187 words × 32 bits)
wire bank_3_p0_en;
wire [11:0] bank_3_p0_addr;
wire signed [31:0] bank_3_p0_wdata;
wire bank_3_p1_en;
wire [11:0] bank_3_p1_addr;
wire signed [31:0] bank_3_p1_rdata;
wire signed [31:0] bank_3_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(12), .DEPTH(2560), .RAM_STYLE("block"), .READ_LATENCY(1), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_3 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_3_p0_en),
    .w_addr(bank_3_p0_addr[11:0]),
    .w_data(bank_3_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_3_p1_en),
    .r_addr(bank_3_p1_addr[11:0]),
    .r_data(bank_3_p1_rdata), .r_data_native(bank_3_p1_rdata_native)
);

// bank_56 (8 words × 32 bits)
wire [2:0] bank_56_p0_addr = 3'd0;
wire signed [31:0] bank_56_p0_wdata = 32'd0;
wire bank_56_p1_en;
wire [2:0] bank_56_p1_addr;
wire signed [31:0] bank_56_p1_rdata;
wire signed [31:0] bank_56_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(3), .DEPTH(8), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .READ_ONLY(1), .INIT_ENABLE(1), .INIT_WORDS({32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h8})) bank_56 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(1'd0),
    .w_addr(bank_56_p0_addr[2:0]),
    .w_data(bank_56_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_56_p1_en),
    .r_addr(bank_56_p1_addr[2:0]),
    .r_data(bank_56_p1_rdata), .r_data_native(bank_56_p1_rdata_native)
);

// bank_95 (8 words × 32 bits)
wire bank_95_p0_en;
wire [2:0] bank_95_p0_addr;
wire signed [31:0] bank_95_p0_wdata;
wire bank_95_p1_en;
wire signed [31:0] bank_95_p1_rdata;
wire signed [31:0] bank_95_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(3), .DEPTH(8), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_95 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_95_p0_en),
    .w_addr(bank_95_p0_addr[2:0]),
    .w_data(bank_95_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_95_p1_en),
    .r_addr(direct_out_b40000098_c0_s1_use_e0_exclude_c0_s1[2:0]),
    .r_data(bank_95_p1_rdata), .r_data_native(bank_95_p1_rdata_native)
);

// bank_96 (8 words × 32 bits)
wire bank_96_p0_en;
wire [2:0] bank_96_p0_addr;
wire signed [31:0] bank_96_p0_wdata;
wire bank_96_p1_en;
wire signed [31:0] bank_96_p1_rdata;
wire signed [31:0] bank_96_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(3), .DEPTH(8), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_96 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_96_p0_en),
    .w_addr(bank_96_p0_addr[2:0]),
    .w_data(bank_96_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_96_p1_en),
    .r_addr(direct_out_b40000108_c0_s1_use_e0_exclude_c0_s1[2:0]),
    .r_data(bank_96_p1_rdata), .r_data_native(bank_96_p1_rdata_native)
);

// bank_97 (128 words × 1 bits)
wire bank_97_p0_en;
wire [6:0] bank_97_p0_addr;
wire signed bank_97_p0_wdata;
wire bank_97_p1_en;
wire signed bank_97_p1_rdata;
wire signed bank_97_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(1), .ADDR_W(7), .DEPTH(128), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_97 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_97_p0_en),
    .w_addr(bank_97_p0_addr[6:0]),
    .w_data(bank_97_p0_wdata),
    .w_be(1'd1),
    .r_en(bank_97_p1_en),
    .r_addr(initial_r4355_read[6:0]),
    .r_data(bank_97_p1_rdata), .r_data_native(bank_97_p1_rdata_native)
);

// Registered-read memory load pipeline

wire [7:0] mem_ld_k97_p1_w8u = {{7{1'b0}}, bank_97_p1_rdata};
// Producer-qualified local completion-value registers
reg lreg_b40000027_c0_s2_2;
reg [9:0] lreg_b40000030_c0_s1_1;
reg [27:0] lreg_b40000030_c1_s2_2;
reg [9:0] lreg_b40000036_c0_s3_3;
reg [31:0] lreg_b40000036_c1_s2_2;
reg [9:0] lreg_b40000037_c0_s2_2;
reg lreg_b40000037_c1_s2_2;
reg lreg_b40000038_c0_s1_1;
reg [1:0] lreg_b40000056_c0_s2_2;
reg [10:0] lreg_b40000056_c0_s5_5;
reg [10:0] lreg_b40000056_c0_s7_7;
reg [10:0] lreg_b40000056_c0_s9_9;
reg [10:0] lreg_b40000056_c0_s11_11;
reg [10:0] lreg_b40000056_c0_s13_13;
reg [10:0] lreg_b40000056_c0_s15_15;
reg [10:0] lreg_b40000056_c0_s17_17;
reg [31:0] lreg_b40000056_c0_s20_20;
reg [31:0] lreg_b40000056_c1_s2_2;
reg [31:0] lreg_b40000066_c1_s0_0;
reg [29:0] lreg_b40000083_c1_s0_0;
reg lreg_b40000083_c1_s2_2;
reg [9:0] lreg_b40000090_c0_s4_4;
reg [9:0] lreg_b40000090_c0_s5_5;
reg [9:0] lreg_b40000090_c0_s10_10;
reg [9:0] lreg_b40000090_c0_s11_11;
reg [9:0] lreg_b40000090_c0_s12_12;
reg [9:0] lreg_b40000090_c0_s13_13;
reg [9:0] lreg_b40000090_c0_s14_14;
reg [31:0] lreg_b40000094_c0_s4_4;
reg [9:0] lreg_b40000094_c0_s5_5;
reg [31:0] lreg_b40000094_c1_s2_2;
reg [9:0] lreg_b40000124_c0_s4_4;
reg [9:0] lreg_b40000124_c0_s5_5;
reg [9:0] lreg_b40000124_c0_s7_7;
reg [27:0] lreg_b40000124_c2_s1_1;
reg lreg_b40000124_c3_s3_3;
reg [9:0] lreg_b40000132_c0_s2_2;
reg [9:0] lreg_b40000132_c0_s3_3;
reg [9:0] lreg_b40000132_c0_s4_4;
reg [9:0] lreg_b40000132_c0_s5_5;
reg [9:0] lreg_b40000132_c0_s6_6;
reg [9:0] lreg_b40000132_c0_s7_7;
reg [9:0] lreg_b40000132_c0_s8_8;
reg [10:0] lreg_b40000133_c0_s3_3;
reg [10:0] lreg_b40000133_c0_s4_4;
reg [10:0] lreg_b40000133_c0_s5_5;
reg [10:0] lreg_b40000133_c0_s6_6;
reg [10:0] lreg_b40000133_c0_s7_7;
reg [10:0] lreg_b40000133_c0_s8_8;
reg [10:0] lreg_b40000133_c0_s9_9;
reg [10:0] lreg_b40000135_c0_s3_3;
reg [10:0] lreg_b40000135_c0_s4_4;
reg [10:0] lreg_b40000135_c0_s5_5;
reg [10:0] lreg_b40000135_c0_s6_6;
reg [10:0] lreg_b40000135_c0_s7_7;
reg [10:0] lreg_b40000135_c0_s8_8;
reg [10:0] lreg_b40000135_c0_s9_9;

wire rr_f33_i0_done;
wire rr_f33_i0_ready;
wire rr_f33_i0_ret;
wire [31:0] rr_f33_i0_out_scalar_0;
`ifdef SIDERIX_OBSERVE
assign u_rr_f33_i0.siderix_observe = siderix_observe;
assign u_rr_f33_i0.siderix_clock = siderix_clock;
assign u_rr_f33_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f33_i0.siderix_process = siderix_process;
always_comb u_rr_f33_i0.siderix_input_0 = "";
always_comb u_rr_f33_i0.siderix_input_1 = "";
always_comb u_rr_f33_i0.siderix_input_2 = "";
`endif
wire rr_f33_i1_done;
wire rr_f33_i1_ready;
wire rr_f33_i1_ret;
wire [31:0] rr_f33_i1_out_scalar_0;
`ifdef SIDERIX_OBSERVE
assign u_rr_f33_i1.siderix_observe = siderix_observe;
assign u_rr_f33_i1.siderix_clock = siderix_clock;
assign u_rr_f33_i1.siderix_transcript = siderix_transcript;
always_comb u_rr_f33_i1.siderix_process = siderix_process;
always_comb u_rr_f33_i1.siderix_input_0 = "";
always_comb u_rr_f33_i1.siderix_input_1 = "";
always_comb u_rr_f33_i1.siderix_input_2 = "";
`endif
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
assign stream_pin_endpoint4_available = endpoint4_valid;
assign stream_pin_endpoint4_handshake = endpoint4_handshake;
assign stream_pin_endpoint4_consume = endpoint4_handshake;
assign stream_pin_endpoint4_drained = 1'd1;
assign stream_pin_endpoint4_valid = endpoint4_valid;
assign stream_pin_endpoint4_ready = endpoint4_ready;
assign stream_pin_endpoint4_field0 = input_home_p4_head0;
assign stream_pin_endpoint4_field1 = input_home_p4_head1;
assign stream_pin_endpoint4_field2 = input_home_p4_head2;
assign stream_pin_endpoint4_field3 = input_home_p4_head3;
assign stream_pin_endpoint4_field4 = input_home_p4_head4;
assign stream_pin_endpoint4_field5 = input_home_p4_head5;
assign stream_pin_endpoint4_field6 = input_home_p4_head6;
assign stream_pin_endpoint4_field7 = input_home_p4_head7;
assign stream_pin_endpoint4_field8 = input_home_p4_head8;
assign stream_pin_endpoint4_field9 = input_home_p4_head9;
assign stream_pin_endpoint7_available = endpoint7_valid;
assign stream_pin_endpoint7_handshake = endpoint7_handshake;
assign stream_pin_endpoint7_consume = endpoint7_handshake;
assign stream_pin_endpoint7_drained = 1'd1;
assign stream_pin_endpoint7_valid = endpoint7_valid;
assign stream_pin_endpoint7_ready = endpoint7_ready;
assign stream_pin_endpoint7_field0 = input_home_p7_head0;
assign stream_pin_endpoint7_field1 = input_home_p7_head1;
assign stream_pin_endpoint7_field2 = input_home_p7_head2;
assign stream_pin_endpoint7_field3 = input_home_p7_head3;
assign stream_pin_endpoint7_field4 = input_home_p7_head4;
assign stream_pin_endpoint7_field5 = input_home_p7_head5;
assign stream_pin_endpoint7_field6 = input_home_p7_head6;
assign stream_pin_endpoint7_field7 = input_home_p7_head7;
assign stream_pin_endpoint7_field8 = input_home_p7_head8;
assign stream_pin_endpoint7_field9 = input_home_p7_head9;
assign stream_pin_endpoint9_available = stream_pin_endpoint9_peer;
assign stream_pin_endpoint9_handshake = endpoint9_handshake;
assign stream_pin_endpoint9_consume = endpoint9_handshake;
assign stream_pin_endpoint9_drained = 1'd1;
assign stream_pin_endpoint9_valid = stream_pin_endpoint9_peer;
assign stream_pin_endpoint9_ready = endpoint9_ready;
assign stream_pin_endpoint9_field0 = stream_pin_endpoint9_ingress0;
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = 1'd0;
assign stream_pin_endpoint1_quota = endpoint1_quota;
assign stream_pin_endpoint1_enqueue = endpoint1_enqueue;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_enqueue_p1_field0;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = blk40000069_r0_live;
assign stream_pin_endpoint2_enqueue = blk40000069_r0_c0_commit;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = stream_payload_b69_c0_p2_r0_f0;
assign stream_pin_endpoint2_field1 = stream_payload_b69_c0_p2_r0_f1;
assign stream_pin_endpoint2_field2 = stream_payload_b69_c0_p2_r0_f2;
assign stream_pin_endpoint2_field3 = stream_payload_b69_c0_p2_r0_f3;
assign stream_pin_endpoint2_field4 = stream_payload_b69_c0_p2_r0_f4;
assign stream_pin_endpoint2_field5 = stream_payload_b69_c0_p2_r0_f5;
assign stream_pin_endpoint2_field6 = stream_payload_b69_c0_p2_r0_f6;
assign stream_pin_endpoint2_field7 = stream_payload_b69_c0_p2_r0_f7;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = 1'd0;
assign stream_pin_endpoint3_quota = blk40000091_r0_live;
assign stream_pin_endpoint3_enqueue = blk40000091_r0_c0_commit;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_field0 = stream_payload_b91_c0_p3_r0_f0;
assign stream_pin_endpoint3_field1 = stream_payload_b91_c0_p3_r0_f1;
assign stream_pin_endpoint3_field2 = stream_payload_b91_c0_p3_r0_f2;
assign stream_pin_endpoint3_field3 = stream_payload_b91_c0_p3_r0_f3;
assign stream_pin_endpoint3_field4 = stream_payload_b91_c0_p3_r0_f4;
assign stream_pin_endpoint3_field5 = stream_payload_b91_c0_p3_r0_f5;
assign stream_pin_endpoint3_field6 = stream_payload_b91_c0_p3_r0_f6;
assign stream_pin_endpoint3_field7 = stream_payload_b91_c0_p3_r0_f7;
assign stream_pin_endpoint3_field8 = direct_out_b40000091_c0_s0_use_e0_exclude_c0_s0;
assign stream_pin_endpoint3_field9 = stream_payload_b91_c0_p3_r0_f9;
assign stream_pin_endpoint5_consume = 1'd0;
assign stream_pin_endpoint5_ready = 1'd0;
assign stream_pin_endpoint5_reserved = 1'd0;
assign stream_pin_endpoint5_quota = blk40000072_r0_live;
assign stream_pin_endpoint5_enqueue = blk40000072_r0_c0_commit;
assign stream_pin_endpoint5_release = 1'd0;
assign stream_pin_endpoint5_publication = 1'd1;
assign stream_pin_endpoint5_field0 = stream_payload_b72_c0_p5_r0_f0;
assign stream_pin_endpoint5_field1 = stream_payload_b72_c0_p5_r0_f1;
assign stream_pin_endpoint5_field2 = stream_payload_b72_c0_p5_r0_f2;
assign stream_pin_endpoint5_field3 = stream_payload_b72_c0_p5_r0_f3;
assign stream_pin_endpoint5_field4 = stream_payload_b72_c0_p5_r0_f4;
assign stream_pin_endpoint5_field5 = stream_payload_b72_c0_p5_r0_f5;
assign stream_pin_endpoint5_field6 = stream_payload_b72_c0_p5_r0_f6;
assign stream_pin_endpoint5_field7 = stream_payload_b72_c0_p5_r0_f7;
assign stream_pin_endpoint6_consume = 1'd0;
assign stream_pin_endpoint6_ready = 1'd0;
assign stream_pin_endpoint6_reserved = 1'd0;
assign stream_pin_endpoint6_quota = blk40000092_r0_live;
assign stream_pin_endpoint6_enqueue = blk40000092_r0_c0_commit;
assign stream_pin_endpoint6_release = 1'd0;
assign stream_pin_endpoint6_publication = 1'd1;
assign stream_pin_endpoint6_field0 = stream_payload_b92_c0_p6_r0_f0;
assign stream_pin_endpoint6_field1 = stream_payload_b92_c0_p6_r0_f1;
assign stream_pin_endpoint6_field2 = stream_payload_b92_c0_p6_r0_f2;
assign stream_pin_endpoint6_field3 = stream_payload_b92_c0_p6_r0_f3;
assign stream_pin_endpoint6_field4 = stream_payload_b92_c0_p6_r0_f4;
assign stream_pin_endpoint6_field5 = stream_payload_b92_c0_p6_r0_f5;
assign stream_pin_endpoint6_field6 = stream_payload_b92_c0_p6_r0_f6;
assign stream_pin_endpoint6_field7 = stream_payload_b92_c0_p6_r0_f7;
assign stream_pin_endpoint6_field8 = direct_out_b40000092_c0_s0_use_e0_exclude_c0_s0;
assign stream_pin_endpoint6_field9 = stream_payload_b92_c0_p6_r0_f9;
assign stream_pin_endpoint8_consume = 1'd0;
assign stream_pin_endpoint8_ready = 1'd0;
assign stream_pin_endpoint8_reserved = 1'd0;
assign stream_pin_endpoint8_quota = endpoint8_quota;
assign stream_pin_endpoint8_enqueue = endpoint8_enqueue;
assign stream_pin_endpoint8_release = 1'd0;
assign stream_pin_endpoint8_publication = 1'd1;
assign stream_pin_endpoint8_field0 = stream_enqueue_p8_field0;
assign stream_pin_endpoint8_field1 = stream_enqueue_p8_field1;
assign stream_pin_endpoint8_field2 = stream_enqueue_p8_field2;
assign stream_pin_endpoint8_field3 = stream_enqueue_p8_field3;
assign stream_pin_endpoint8_field4 = stream_enqueue_p8_field4;
assign stream_pin_endpoint8_field5 = stream_enqueue_p8_field5;
assign stream_pin_endpoint8_field6 = stream_enqueue_p8_field6;
assign stream_pin_endpoint8_field7 = stream_enqueue_p8_field7;
assign stream_pin_endpoint8_field8 = stream_enqueue_p8_field8;
assign stream_pin_endpoint8_field9 = stream_enqueue_p8_field9;
assign stream_pin_endpoint8_field10 = stream_enqueue_p8_field10;
assign stream_pin_endpoint8_field11 = stream_enqueue_p8_field11;
assign stream_pin_endpoint8_field12 = stream_enqueue_p8_field12;
assign stream_pin_endpoint8_field13 = stream_enqueue_p8_field13;
assign stream_pin_endpoint8_field14 = stream_enqueue_p8_field14;
assign stream_pin_endpoint8_field15 = stream_enqueue_p8_field15;
assign stream_pin_endpoint8_field16 = stream_enqueue_p8_field16;
assign stream_pin_endpoint8_field17 = stream_enqueue_p8_field17;
assign stream_pin_endpoint8_field18 = stream_enqueue_p8_field18;
assign stream_pin_endpoint8_field19 = stream_enqueue_p8_field19;
assign stream_pin_endpoint8_field20 = stream_enqueue_p8_field20;
assign stream_pin_endpoint8_field21 = stream_enqueue_p8_field21;
assign stream_pin_endpoint8_field22 = stream_enqueue_p8_field22;
assign stream_pin_endpoint8_field23 = stream_enqueue_p8_field23;
assign stream_pin_endpoint8_field24 = stream_enqueue_p8_field24;
assign stream_pin_endpoint10_consume = 1'd0;
assign stream_pin_endpoint10_ready = 1'd0;
assign stream_pin_endpoint10_reserved = 1'd0;
assign stream_pin_endpoint10_quota = endpoint10_quota;
assign stream_pin_endpoint10_enqueue = endpoint10_enqueue;
assign stream_pin_endpoint10_release = 1'd0;
assign stream_pin_endpoint10_publication = 1'd1;
assign stream_pin_endpoint10_field0 = 32'd0;
assign stream_pin_endpoint10_field1 = stream_enqueue_p10_field1;
assign stream_pin_endpoint10_field2 = 32'd1;
assign stream_pin_endpoint10_field3 = 32'd0;
assign stream_pin_endpoint10_field4 = 32'd0;
assign stream_pin_endpoint10_field5 = 32'd0;
assign stream_pin_endpoint10_field6 = 32'd0;
assign stream_pin_endpoint10_field7 = 32'd0;
siderix_kernel___RNvNtNtNtCseorQNO7Dpbw_13siderix_forge8wireless4oran4grid24admission_exceeds_budget_f49_component_f33_op1000000049 u_rr_f33_i0 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_reset_level(control_pin_launch_level),
    .start(operator0_request),
    .done(rr_f33_i0_done),
    .ready(rr_f33_i0_ready),
    .ret(rr_f33_i0_ret),
    .out_scalar_0(rr_f33_i0_out_scalar_0),
    .argument_0(operator0_body_slot0_scalar0_owner0),
    .argument_1(operator0_body_slot0_scalar1_owner0),
    .argument_2(operator0_body_slot0_scalar2_owner0)
);
siderix_kernel___RNvNtNtNtCseorQNO7Dpbw_13siderix_forge8wireless4oran4grid24admission_exceeds_budget_f49_component_f33_op1000000049 u_rr_f33_i1 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_reset_level(control_pin_launch_level),
    .start(operator1_request),
    .done(rr_f33_i1_done),
    .ready(rr_f33_i1_ready),
    .ret(rr_f33_i1_ret),
    .out_scalar_0(rr_f33_i1_out_scalar_0),
    .argument_0(operator1_body_slot0_scalar0_owner0),
    .argument_1(operator1_body_slot0_scalar1_owner0),
    .argument_2(32'd0)
);
assign initial_r4096_read = (blk40000001_r0_first ? 12'd0 : arch_r4096);
assign initial_r4133_read = (blk40000003_r0_first ? 2'd0 : arch_r4133);
assign initial_r4139_read = (blk40000003_r0_first ? 1'd0 : arch_r4139);
assign initial_r4107_read = (blk40000003_r0_first ? 32'd0 : arch_r4107);
assign initial_r4108_read = (blk40000003_r0_first ? 32'd0 : arch_r4108);
assign initial_r4109_read = (blk40000003_r0_first ? 32'd0 : arch_r4109);
assign initial_r4110_read = (blk40000003_r0_first ? 32'd0 : arch_r4110);
assign initial_r4111_read = (blk40000003_r0_first ? 32'd0 : arch_r4111);
assign initial_r4112_read = (blk40000003_r0_first ? 32'd0 : arch_r4112);
assign initial_r4113_read = (blk40000003_r0_first ? 32'd0 : arch_r4113);
assign initial_r4114_read = (blk40000003_r0_first ? 32'd0 : arch_r4114);
wire [6:0] initial_r4120_read = (blk40000003_r0_first ? 7'd0 : arch_r4120);
wire [6:0] initial_r4119_read = (blk40000003_r0_first ? 7'd0 : arch_r4119);
assign initial_r4115_read = (blk40000003_r0_first ? 32'd0 : arch_r4115);
assign initial_r4116_read = (blk40000003_r0_first ? 32'd0 : arch_r4116);
assign initial_r4117_read = (blk40000003_r0_first ? 32'd0 : arch_r4117);
assign initial_r4118_read = (blk40000003_r0_first ? 32'd0 : arch_r4118);
assign initial_r4121_read = (blk40000003_r0_first ? {{29{1'b0}}, arch_r4098} : arch_r4121);
assign initial_r4123_read = (blk40000003_r0_first ? in_param_0 : arch_r4123);
wire [1:0] initial_r4134_read = (blk40000003_r0_first ? 2'd0 : arch_r4134);
wire initial_r4135_read = (blk40000003_r0_first ? 1'd0 : arch_r4135);
assign initial_r4136_read = (blk40000003_r0_first ? 10'd273 : arch_r4136);
assign initial_r4137_read = (blk40000003_r0_first ? 32'd0 : arch_r4137);
assign initial_r4138_read = (blk40000003_r0_first ? 32'd0 : arch_r4138);
assign initial_r4131_read = (blk40000003_r0_first ? 1'd0 : arch_r4131);
assign initial_r4132_read = (blk40000003_r0_first ? 1'd0 : arch_r4132);
assign blk40000005_r0_c0_commit = (blk40000005_r0_live & stream_capture_b5_c0_p9_ready_r0);
assign blk40000006_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4633}) == $unsigned(32'd6));
assign blk40000006_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4633}) != $unsigned(32'd6));
assign blk40000006_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r4633}) == $unsigned(32'd7));
assign blk40000006_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4633}) != $unsigned(32'd7));
assign direct_out_b40000015_c0_s2_use_e0_exclude_c0_s2 = (!endpoint0_valid);
assign blk40000016_r0_c0_commit = (blk40000016_r0_live & input_home_p0_present);
assign direct_out_b40000016_c0_s0_use_e0_exclude_c0_s0 = blk40000016_write_1_0_4175_data[3:0];
assign direct_out_b40000017_c0_s0_use_e0_exclude_c0_s0 = ({{28{1'b0}}, arch_r4683} + 32'd4294967295);
assign direct_out_b40000018_c0_s1_use_e0_exclude_c0_s1 = (fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_y[11:0] & 12'd3664);
wire direct_out_b40000018_c0_s3_use_e0_exclude_c0_s3 = arch_r4684[0];
assign blk40000019_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4683}) == $unsigned(32'd5));
assign blk40000019_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4683}) != $unsigned(32'd5));
assign blk40000019_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r4683}) == $unsigned(32'd7));
assign blk40000019_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r4683}) != $unsigned(32'd7));
wire [31:0] initial_r4101_read = (blk40000003_r0_first ? 32'd0 : arch_r4101);
assign initial_r4102_read = (blk40000003_r0_first ? 32'd0 : arch_r4102);
assign initial_r4103_read = (blk40000003_r0_first ? 32'd0 : arch_r4103);
assign initial_r4104_read = (blk40000003_r0_first ? 32'd0 : arch_r4104);
assign initial_r4105_read = (blk40000003_r0_first ? 32'd0 : arch_r4105);
assign initial_r4106_read = (blk40000003_r0_first ? 32'd0 : arch_r4106);
assign initial_r4122_read = (blk40000003_r0_first ? 32'd0 : arch_r4122);
wire [31:0] initial_r4124_read = (blk40000003_r0_first ? 32'd0 : arch_r4124);
wire [6:0] initial_r4125_read = (blk40000003_r0_first ? 7'd0 : arch_r4125);
assign initial_r4126_read = (blk40000003_r0_first ? 32'd0 : arch_r4126);
wire [6:0] initial_r4127_read = (blk40000003_r0_first ? 7'd0 : arch_r4127);
assign initial_r4128_read = (blk40000003_r0_first ? 32'd0 : arch_r4128);
assign initial_r4129_read = (blk40000003_r0_first ? 1'd0 : arch_r4129);
assign initial_r4130_read = (blk40000003_r0_first ? 1'd0 : arch_r4130);
assign direct_out_b40000022_c0_s0_use_e0_exclude_c0_s0 = (arch_r4175 >> 4);
assign direct_out_b40000022_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b40000022_c0_s2_use_e0_exclude_c0_s2 ? arch_r4172 : arch_r4171);
assign direct_out_b40000022_c0_s5_use_e0_exclude_c0_s5 = (arch_r4685 >> 10);
assign direct_out_b40000022_c0_s9_use_e0_exclude_c0_s9 = ($unsigned({{28{1'b0}}, arch_r4683}) == $unsigned(32'd3));
assign direct_out_b40000022_c0_s15_use_e0_exclude_c0_s15 = (arch_r4175 >> 28);
assign direct_out_b40000022_c0_s18_use_e0_exclude_c0_s18 = arch_r4685[9:0];
wire direct_out_b40000023_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4184}) == $unsigned(32'd15));
assign direct_out_b40000023_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b40000023_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4184[2:0]);
wire [31:0] direct_out_b40000024_c0_s0_use_e0_exclude_c0_s0 = (arch_r4185 ? arch_r4170 : arch_r4169);
assign direct_out_b40000024_c0_s1_use_e0_exclude_c0_s1 = (arch_r4175 >> 30);
assign direct_out_b40000024_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b40000024_c0_s2_use_e0_exclude_c0_s2 ? direct_out_b40000024_c0_s0_use_e0_exclude_c0_s0 : arch_r4685);
assign direct_out_b40000027_c0_s0_use_e0_exclude_c0_s0 = arch_r4686[14:0];
wire direct_out_b40000027_c0_s2_use_e0_exclude_c0_s2 = arch_r4141[0];
wire [31:0] direct_out_b40000027_c2_s0_use_e2_exclude_c2_s0 = ({{17{1'b0}}, fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0]} << 17);
wire [31:0] direct_out_b40000027_c2_s1_use_e2_exclude_c2_s1 = (direct_out_b40000027_c2_s0_use_e2_exclude_c2_s0 + arch_r4687);
assign direct_out_b40000027_c2_s2_use_e2_exclude_c2_s2 = (arch_r4140 - direct_out_b40000027_c2_s1_use_e2_exclude_c2_s1);
assign direct_out_b40000027_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b40000027_c2_s3_use_e2_exclude_c2_s3 & lreg_b40000027_c0_s2_2);
assign direct_out_b40000028_c0_s0_use_e0_exclude_c0_s0 = (arch_r4185 ? 6'd42 : 6'd0);
wire [9:0] direct_out_b40000028_c0_s5_use_e0_exclude_c0_s5 = (arch_r4185 ? 10'd12 : arch_r4165);
wire [11:0] direct_out_b40000029_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, arch_r4208} >> 2);
assign initial_r4202_read = (blk40000029_r0_first ? 6'd0 : arch_r4202);
wire [6:0] direct_out_b40000029_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, arch_r4198} + {{1{1'b0}}, initial_r4202_read});
assign initial_r4203_read = (blk40000029_r0_first ? {{1{1'b0}}, arch_r4198} : arch_r4203);
wire [29:0] direct_out_b40000029_c1_s0_use_e1_exclude_c1_s0 = (bank_3_p1_rdata >> 2);
assign direct_out_b40000029_c1_s1_use_e1_exclude_c1_s1 = bank_3_p1_rdata[1:0];
assign direct_out_b40000029_c1_s3_use_e1_exclude_c1_s3 = ($unsigned({{2{1'b0}}, direct_out_b40000029_c1_s0_use_e1_exclude_c1_s0}) != $unsigned(arch_r4199));
assign initial_r4209_read = (blk40000029_r0_first ? {{1{1'b0}}, arch_r4201} : arch_r4209);
assign direct_out_b40000030_c1_s1_use_e1_exclude_c1_s1 = (bank_3_p1_rdata ^ arch_r4175);
assign direct_out_b40000030_c2_s0_use_e2_exclude_c2_s0 = (bank_3_p1_rdata ^ arch_r4684);
assign direct_out_b40000030_c2_s2_use_e2_exclude_c2_s2 = ({{20{1'b0}}, direct_out_b40000030_c2_s1_use_e2_exclude_c2_s1} | lreg_b40000030_c1_s2_2);
wire [6:0] initial_r4204_read = (blk40000029_r0_first ? initial_r4120_read : arch_r4204);
wire initial_r4205_read = (blk40000029_r0_first ? 1'd0 : arch_r4205);
wire [6:0] initial_r4206_read = (blk40000029_r0_first ? initial_r4119_read : arch_r4206);
wire initial_r4207_read = (blk40000029_r0_first ? 1'd0 : arch_r4207);
assign direct_out_b40000036_c0_s0_use_e0_exclude_c0_s0 = ({{3{1'b0}}, arch_r4222} << 3);
assign direct_out_b40000036_c1_s0_use_e1_exclude_c1_s0 = bank_3_p1_rdata[14:0];
wire [31:0] direct_out_b40000036_c3_s0_use_e3_exclude_c3_s0 = ({{17{1'b0}}, fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0]} << 17);
wire [31:0] direct_out_b40000036_c3_s1_use_e3_exclude_c3_s1 = (direct_out_b40000036_c3_s0_use_e3_exclude_c3_s0 + lreg_b40000036_c1_s2_2);
assign blk40000036_c3_branch_use_e3 = ($unsigned(direct_out_b40000036_c3_s1_use_e3_exclude_c3_s1) != $unsigned(arch_r4196));
wire [9:0] direct_out_b40000037_c0_s0_use_e0_exclude_c0_s0 = (arch_r4788 | 10'd7);
wire [9:0] direct_out_b40000037_c0_s2_use_e0_exclude_c0_s2 = (arch_r4788 + 10'd8);
assign direct_out_b40000037_c1_s0_use_e1_exclude_c1_s0 = (bank_3_p1_rdata ^ arch_r4688);
wire direct_out_b40000037_c2_s0_use_e2_exclude_c2_s0 = ($unsigned(bank_3_p1_rdata) == $unsigned(arch_r4689));
assign direct_out_b40000037_c2_s1_use_e2_exclude_c2_s1 = (lreg_b40000037_c1_s2_2 & direct_out_b40000037_c2_s0_use_e2_exclude_c2_s0);
wire direct_out_b40000038_c0_s0_use_e0_exclude_c0_s0 = ($unsigned(32'd65535) < $unsigned(arch_r4223));
wire direct_out_b40000038_c0_s1_use_e0_exclude_c0_s1 = (arch_r4186 & direct_out_b40000038_c0_s0_use_e0_exclude_c0_s0);
wire [11:0] direct_out_b40000038_c0_s2_use_e0_exclude_c0_s2 = ({{5{1'b0}}, arch_r4222} + 12'd2018);
wire [29:0] direct_out_b40000038_c1_s0_use_e1_exclude_c1_s0 = (bank_3_p1_rdata >> 2);
assign direct_out_b40000038_c1_s1_use_e1_exclude_c1_s1 = bank_3_p1_rdata[1:0];
assign direct_out_b40000038_c1_s3_use_e1_exclude_c1_s3 = ($unsigned({{2{1'b0}}, direct_out_b40000038_c1_s0_use_e1_exclude_c1_s0}) == $unsigned(arch_r4199));
assign direct_out_b40000038_c1_s5_use_e1_exclude_c1_s5 = (lreg_b40000038_c0_s1_1 | direct_out_b40000038_c1_s4_use_e1_exclude_c1_s4);
wire [2:0] direct_out_b40000039_c0_s0_use_e0_exclude_c0_s0 = (arch_r4820 ? 3'd5 : 3'd6);
wire [9:0] direct_out_b40000040_c0_s0_use_e0_exclude_c0_s0 = (arch_r4188 ? arch_r4197 : arch_r4187);
wire [11:0] direct_out_b40000040_c0_s1_use_e0_exclude_c0_s1 = ({{5{1'b0}}, arch_r4222} + 12'd2102);
assign blk40000042_c0_branch_use_e0 = (!(|arch_r4227));
wire [9:0] direct_out_b40000043_c0_s0_use_e0_exclude_c0_s0 = (arch_r4188 ? arch_r4197 : arch_r4187);
assign blk40000045_c0_branch_use_e0 = (|arch_r4229);
assign blk40000045_c0_branch_0f_use_e0 = (!(|arch_r4229));
assign blk40000045_c0_branch_1t_use_e0 = arch_r4238;
assign blk40000045_c0_branch_1f_use_e0 = (!arch_r4238);
assign blk40000049_c0_branch_use_e0 = arch_r4235;
assign blk40000049_c0_branch_0f_use_e0 = (!arch_r4235);
assign blk40000049_c0_branch_1t_use_e0 = (!arch_r4241);
assign blk40000049_c0_branch_1f_use_e0 = arch_r4241;
wire [13:0] direct_out_b40000050_c0_s1_use_e0_exclude_c0_s1 = (arch_r4208 + 14'd4);
wire direct_out_b40000051_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4184}) == $unsigned(32'd15));
assign direct_out_b40000051_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b40000051_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4184[2:0]);
assign direct_out_b40000051_c0_s14_use_e0_exclude_c0_s14 = ({{5{1'b0}}, arch_r4259} + direct_out_b40000051_c0_s13_use_e0_exclude_c0_s13);
wire [11:0] direct_out_b40000053_c0_s0_use_e0_exclude_c0_s0 = ({{5{1'b0}}, arch_r4263} + 12'd2018);
wire [11:0] direct_out_b40000053_c0_s2_use_e0_exclude_c0_s2 = ({{5{1'b0}}, arch_r4263} + 12'd2102);
wire [29:0] direct_out_b40000053_c1_s0_use_e1_exclude_c1_s0 = (bank_3_p1_rdata >> 2);
assign direct_out_b40000053_c1_s1_use_e1_exclude_c1_s1 = ($unsigned({{2{1'b0}}, direct_out_b40000053_c1_s0_use_e1_exclude_c1_s0}) == $unsigned(arch_r4199));
assign direct_out_b40000053_c1_s2_use_e1_exclude_c1_s2 = bank_3_p1_rdata[1:0];
assign direct_out_b40000055_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{30{1'b0}}, arch_r4264}) == $unsigned(32'd2));
wire [11:0] direct_out_b40000056_c0_s0_use_e0_exclude_c0_s0 = ({{5{1'b0}}, arch_r4263} << 5);
assign direct_out_b40000056_c0_s1_use_e0_exclude_c0_s1 = (arch_r4268 + {{1{1'b0}}, direct_out_b40000056_c0_s0_use_e0_exclude_c0_s0});
wire [1:0] direct_out_b40000056_c0_s2_use_e0_exclude_c0_s2 = (arch_r4264 + 2'd1);
wire [31:0] store_b56_c0_s18_payload_use_e0 = arch_r4175;
wire [31:0] direct_out_b40000056_c0_s20_use_e0_exclude_c0_s20 = (arch_r4267 + {{22{1'b0}}, arch_r4262});
wire [31:0] direct_out_b40000056_c1_s1_use_e1_exclude_c1_s1 = ({{2{bank_3_p1_rdata[29]}}, bank_3_p1_rdata[29:0]} << 2);
wire [31:0] direct_out_b40000056_c1_s2_use_e1_exclude_c1_s2 = (direct_out_b40000056_c1_s1_use_e1_exclude_c1_s1 | {{30{1'b0}}, lreg_b40000056_c0_s2_2});
wire [31:0] store_b56_c8_s0_payload_use_e8 = lreg_b40000056_c0_s20_20;
wire [31:0] store_b56_c9_s0_payload_use_e9 = lreg_b40000056_c1_s2_2;
assign blk40000057_c0_branch_use_e0 = (!arch_r4695);
assign blk40000057_c0_branch_1t_use_e0 = arch_r4166;
assign blk40000057_c0_branch_1f_use_e0 = (!arch_r4166);
assign blk40000057_c0_branch_0f_use_e0 = arch_r4695;
assign direct_out_b40000058_c0_s0_use_e0_exclude_c0_s0 = (arch_r4684 >> 1);
assign direct_out_b40000058_c0_s2_use_e0_exclude_c0_s2 = (arch_r4166 ^ direct_out_b40000058_c0_s1_use_e0_exclude_c0_s1);
assign direct_out_b40000062_c0_s0_use_e0_exclude_c0_s0 = arch_r4684[1:0];
assign direct_out_b40000063_c0_s0_use_e0_exclude_c0_s0 = (arch_r4142 & arch_r4141);
assign direct_out_b40000063_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b40000063_c0_s1_use_e0_exclude_c0_s1 & arch_r4166);
wire [31:0] direct_out_b40000066_c1_s0_use_e1_exclude_c1_s0 = (bank_3_p1_rdata + 32'd1);
wire [31:0] store_b66_c2_s0_payload_use_e2 = lreg_b40000066_c1_s0_0;
assign direct_out_b40000067_c0_s0_use_e0_exclude_c0_s0 = arch_r4301;
wire [1:0] direct_out_b40000069_c0_s0_use_e0_exclude_c0_s0 = (arch_r4301 | 2'd1);
assign direct_out_b40000070_c0_s0_use_e0_exclude_c0_s0 = (arch_r4309 & 2'd2);
wire [1:0] direct_out_b40000072_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, arch_r4309[0]} | 2'd2);
assign direct_out_b40000073_c0_s1_use_e0_exclude_c0_s1 = arch_r4328[0];
assign direct_out_b40000075_c0_s0_use_e0_exclude_c0_s0 = (arch_r4328 & 2'd2);
assign direct_out_b40000076_c0_s2_use_e0_exclude_c0_s2 = (arch_r4339 | endpoint7_valid);
assign direct_out_b40000077_c0_s2_use_e0_exclude_c0_s2 = (arch_r4339 & stream_pin_endpoint8_offer_credit);
assign direct_out_b40000078_c0_s0_use_e0_exclude_c0_s0 = (arch_r4142 & arch_r4141);
wire direct_out_b40000078_c0_s2_use_e0_exclude_c0_s2 = (arch_r4319 & direct_out_b40000078_c0_s1_use_e0_exclude_c0_s1);
assign direct_out_b40000078_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b40000078_c0_s2_use_e0_exclude_c0_s2 & arch_r4327);
assign direct_out_b40000079_c0_s0_use_e0_exclude_c0_s0 = (!arch_r4339);
assign direct_out_b40000079_c0_s2_use_e0_exclude_c0_s2 = (arch_r4340 & direct_out_b40000079_c0_s1_use_e0_exclude_c0_s1);
wire direct_out_b40000079_c0_s4_use_e0_exclude_c0_s4 = (arch_r4339 & direct_out_b40000079_c0_s3_use_e0_exclude_c0_s3);
assign initial_r4356_read = (blk40000083_r0_first ? 8'd0 : arch_r4356);
assign initial_r4355_read = (blk40000083_r0_first ? {{1{1'b0}}, arch_r4342} : arch_r4355);
assign initial_r4360_read = (blk40000083_r0_first ? {{1{1'b0}}, arch_r4344} : arch_r4360);
assign blk40000082_c0_branch_use_e0 = arch_r4348;
assign initial_r4357_read = (blk40000083_r0_first ? 1'd0 : arch_r4357);
assign blk40000082_c0_branch_0f_use_e0 = (!arch_r4348);
assign initial_r4359_read = (blk40000083_r0_first ? initial_r4124_read : arch_r4359);
assign initial_r4358_read = (blk40000083_r0_first ? initial_r4125_read : arch_r4358);
assign direct_out_b40000083_c0_s0_use_e0_exclude_c0_s0 = ({{24{1'b0}}, arch_r4343} + {{24{1'b0}}, initial_r4356_read});
wire [29:0] direct_out_b40000083_c1_s0_use_e1_exclude_c1_s0 = (bank_3_p1_rdata >> 2);
assign direct_out_b40000083_c1_s1_use_e1_exclude_c1_s1 = bank_3_p1_rdata[1:0];
wire direct_out_b40000083_c2_s0_use_e2_exclude_c2_s0 = ($unsigned({{2{1'b0}}, lreg_b40000083_c1_s0_0}) != $unsigned(bank_3_p1_rdata));
assign direct_out_b40000083_c2_s1_use_e2_exclude_c2_s1 = (direct_out_b40000083_c2_s0_use_e2_exclude_c2_s0 | lreg_b40000083_c1_s2_2);
assign direct_out_b40000090_c0_s0_use_e0_exclude_c0_s0 = ({{3{1'b0}}, arch_r4362} << 3);
wire direct_out_b40000090_c0_s3_use_e0_exclude_c0_s3 = ($unsigned(32'd41) < $unsigned({{25{1'b0}}, arch_r4362}));
assign direct_out_b40000090_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b40000090_c0_s3_use_e0_exclude_c0_s3 ? arch_r4330 : arch_r4329);
assign direct_out_b40000090_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b40000090_c0_s3_use_e0_exclude_c0_s3 ? arch_r4332 : arch_r4331);
assign direct_out_b40000090_c1_s0_use_e1_exclude_c1_s0 = bank_3_p1_rdata[14:0];
assign direct_out_b40000090_c3_s1_use_e3_exclude_c3_s1 = ({{17{1'b0}}, fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0]} << 17);
wire [31:0] direct_out_b40000090_c8_s0_use_e8_exclude_c8_s0 = (lreg_shared_w32_0_val + bank_3_p1_rdata);
assign direct_out_b40000091_c0_s0_use_e0_exclude_c0_s0 = {{7{1'b0}}, arch_r4366};
assign direct_out_b40000092_c0_s0_use_e0_exclude_c0_s0 = {{7{1'b0}}, arch_r4366};
wire [31:0] direct_out_b40000094_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b40000094_c0_s3_use_e0_exclude_c0_s3 ? arch_r4325 : arch_r4324);
assign direct_out_b40000094_c1_s0_use_e1_exclude_c1_s0 = bank_3_p1_rdata[14:0];
wire [31:0] direct_out_b40000094_c3_s0_use_e3_exclude_c3_s0 = ({{17{1'b0}}, fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0]} << 17);
wire [31:0] direct_out_b40000094_c3_s1_use_e3_exclude_c3_s1 = (direct_out_b40000094_c3_s0_use_e3_exclude_c3_s0 + lreg_b40000094_c1_s2_2);
wire [31:0] direct_out_b40000094_c3_s2_use_e3_exclude_c3_s2 = (lreg_b40000094_c0_s4_4 + direct_out_b40000094_c3_s1_use_e3_exclude_c3_s1);
assign direct_out_b40000094_c3_s3_use_e3_exclude_c3_s3 = (arch_r4140 - direct_out_b40000094_c3_s2_use_e3_exclude_c3_s2);
assign direct_out_b40000095_c0_s0_use_e0_exclude_c0_s0 = (arch_r4373 ? arch_r4330 : arch_r4329);
assign direct_out_b40000096_c0_s0_use_e0_exclude_c0_s0 = (arch_r4374 - arch_r4140);
assign direct_out_b40000096_c0_s1_use_e0_exclude_c0_s1 = (arch_r4374 - initial_r4359_read);
assign direct_out_b40000096_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b40000096_c0_s4_use_e0_exclude_c0_s4 ? initial_r4359_read : arch_r4374);
assign direct_out_b40000096_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b40000096_c0_s5_use_e0_exclude_c0_s5 | mem_ld_k97_p1_w8u[0]);
assign blk40000097_r0_c0_commit = (blk40000097_r0_c0_active & input_home_p4_present);
wire blk40000097_r0_step = (blk40000097_r0_live & ((!blk40000097_r0_c0_active) | input_home_p4_present));
assign initial_r4400_read = (blk40000098_r0_first ? 5'd0 : arch_r4400);
assign direct_out_b40000098_c0_s4_use_e0_exclude_c0_s4 = (bank_56_p1_rdata ^ bank_95_p1_rdata);
assign initial_r4401_read = (blk40000098_r0_first ? 32'd0 : arch_r4401);
wire [3:0] direct_out_b40000098_c0_s6_use_e0_exclude_c0_s6 = arch_r4382[3:0];
assign blk40000099_c0_branch_use_e0 = (!(|arch_r4402));
assign blk40000099_c0_branch_0f_use_e0 = (|arch_r4402);
assign blk40000099_c0_branch_1t_use_e0 = ($unsigned(32'd11) < $unsigned({{28{1'b0}}, arch_r5060}));
assign blk40000099_c0_branch_1f_use_e0 = (!($unsigned(32'd11) < $unsigned({{28{1'b0}}, arch_r5060})));
assign direct_out_b40000101_c0_s1_use_e0_exclude_c0_s1 = (fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_y[11:0] & 12'd3824);
assign direct_out_b40000101_c0_s2_use_e0_exclude_c0_s2 = (fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_y[3:0] & 4'd14);
assign direct_out_b40000103_c0_s0_use_e0_exclude_c0_s0 = (arch_r4382[7:0] & 8'd224);
assign direct_out_b40000103_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(32'd33554431) < $unsigned(arch_r5049));
assign blk40000107_r0_c0_commit = (blk40000107_r0_c0_active & input_home_p7_present);
wire blk40000107_r0_step = (blk40000107_r0_live & ((!blk40000107_r0_c0_active) | input_home_p7_present));
assign initial_r4435_read = (blk40000108_r0_first ? 5'd0 : arch_r4435);
assign direct_out_b40000108_c0_s4_use_e0_exclude_c0_s4 = (bank_56_p1_rdata ^ bank_96_p1_rdata);
assign initial_r4436_read = (blk40000108_r0_first ? 32'd0 : arch_r4436);
wire [3:0] direct_out_b40000108_c0_s6_use_e0_exclude_c0_s6 = arch_r4417[3:0];
assign blk40000109_c0_branch_use_e0 = (!(|arch_r4437));
assign blk40000109_c0_branch_0f_use_e0 = (|arch_r4437);
assign blk40000109_c0_branch_1t_use_e0 = ($unsigned(32'd11) < $unsigned({{28{1'b0}}, arch_r5094}));
assign blk40000109_c0_branch_1f_use_e0 = (!($unsigned(32'd11) < $unsigned({{28{1'b0}}, arch_r5094})));
assign direct_out_b40000111_c0_s1_use_e0_exclude_c0_s1 = (fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_y[11:0] & 12'd3824);
assign direct_out_b40000111_c0_s2_use_e0_exclude_c0_s2 = (fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_y[3:0] & 4'd14);
assign direct_out_b40000113_c0_s0_use_e0_exclude_c0_s0 = (arch_r4417[7:0] & 8'd224);
assign direct_out_b40000113_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(32'd33554431) < $unsigned(arch_r5083));
assign blk40000117_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4463}) == $unsigned(32'd1));
assign blk40000118_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4463}) == $unsigned(32'd2));
assign direct_out_b40000119_c0_s0_use_e0_exclude_c0_s0 = (arch_r4461[7:0] & 8'd192);
assign direct_out_b40000120_c0_s0_use_e0_exclude_c0_s0 = (arch_r4459 | arch_r4328);
assign initial_r4470_read = (blk40000122_r0_first ? 8'd0 : arch_r4470);
assign direct_out_b40000122_c0_s0_use_e0_exclude_c0_s0 = ({{24{1'b0}}, arch_r4466} + {{24{1'b0}}, initial_r4470_read});
wire [29:0] direct_out_b40000122_c1_s0_use_e1_exclude_c1_s0 = (bank_3_p1_rdata >> 2);
assign direct_out_b40000122_c1_s1_use_e1_exclude_c1_s1 = bank_3_p1_rdata[1:0];
assign direct_out_b40000122_c1_s3_use_e1_exclude_c1_s3 = ($unsigned({{2{1'b0}}, direct_out_b40000122_c1_s0_use_e1_exclude_c1_s0}) != $unsigned(arch_r4465));
assign blk40000123_c0_branch_use_e0 = arch_r4472;
assign initial_r4471_read = (blk40000122_r0_first ? {{1{1'b0}}, arch_r4467} : arch_r4471);
assign direct_out_b40000124_c1_s0_use_e1_exclude_c1_s0 = bank_3_p1_rdata[14:0];
assign direct_out_b40000124_c2_s0_use_e2_exclude_c2_s0 = (bank_3_p1_rdata ^ arch_r4461);
assign direct_out_b40000124_c3_s0_use_e3_exclude_c3_s0 = (bank_3_p1_rdata ^ arch_r4460);
assign direct_out_b40000124_c3_s2_use_e3_exclude_c3_s2 = ({{20{1'b0}}, direct_out_b40000124_c3_s1_use_e3_exclude_c3_s1} | lreg_b40000124_c2_s1_1);
assign direct_out_b40000124_c3_s5_use_e3_exclude_c3_s5 = ({{17{1'b0}}, fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0]} << 17);
wire [31:0] direct_out_b40000124_c4_s0_use_e4_exclude_c4_s0 = (lreg_shared_w32_0_val + bank_3_p1_rdata);
wire direct_out_b40000124_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b40000124_c4_s0_use_e4_exclude_c4_s0) == $unsigned(arch_r4462));
assign direct_out_b40000124_c4_s2_use_e4_exclude_c4_s2 = (direct_out_b40000124_c4_s1_use_e4_exclude_c4_s1 & lreg_b40000124_c3_s3_3);
assign initial_r4469_read = (blk40000122_r0_first ? {{1{1'b0}}, arch_r4464} : arch_r4469);
assign direct_out_b40000128_c0_s0_use_e0_exclude_c0_s0 = (arch_r4142 & arch_r4141);
wire direct_out_b40000128_c0_s2_use_e0_exclude_c0_s2 = (arch_r4319 & direct_out_b40000128_c0_s1_use_e0_exclude_c0_s1);
assign direct_out_b40000128_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b40000128_c0_s2_use_e0_exclude_c0_s2 & arch_r4327);
wire [11:0] direct_out_b40000128_c0_s6_use_e0_exclude_c0_s6 = ({{5{1'b0}}, arch_r4473} + 12'd2018);
wire [29:0] direct_out_b40000129_c1_s0_use_e1_exclude_c1_s0 = (bank_3_p1_rdata >> 2);
assign direct_out_b40000129_c1_s1_use_e1_exclude_c1_s1 = ($unsigned({{2{1'b0}}, direct_out_b40000129_c1_s0_use_e1_exclude_c1_s0}) == $unsigned(arch_r4465));
assign direct_out_b40000129_c1_s2_use_e1_exclude_c1_s2 = bank_3_p1_rdata[1:0];
assign direct_out_b40000131_c0_s0_use_e0_exclude_c0_s0 = arch_r4461[3:0];
assign direct_out_b40000131_c0_s2_use_e0_exclude_c0_s2 = (arch_r4530 | {{2{1'b0}}, direct_out_b40000131_c0_s1_use_e0_exclude_c0_s1});
assign direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0 = ({{3{1'b0}}, arch_r4473} << 3);
assign blk40000132_c8_branch_use_e8 = ($unsigned({{30{1'b0}}, arch_r4480}) == $unsigned(32'd1));
wire [2:0] direct_out_b40000133_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, arch_r4480} << 1);
wire [10:0] direct_out_b40000133_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, arch_r5173} + 11'd674);
wire [10:0] direct_out_b40000133_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, arch_r5173} + 11'd675);
wire [10:0] direct_out_b40000133_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, arch_r5173} + 11'd676);
wire [10:0] direct_out_b40000133_c0_s5_use_e0_exclude_c0_s5 = ({{1{1'b0}}, arch_r5173} + 11'd677);
wire [10:0] direct_out_b40000133_c0_s6_use_e0_exclude_c0_s6 = ({{1{1'b0}}, arch_r5173} + 11'd678);
wire [10:0] direct_out_b40000133_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, arch_r5173} + 11'd679);
wire [10:0] direct_out_b40000133_c0_s8_use_e0_exclude_c0_s8 = ({{1{1'b0}}, arch_r5173} + 11'd680);
wire [10:0] direct_out_b40000133_c0_s9_use_e0_exclude_c0_s9 = ({{1{1'b0}}, arch_r5173} + 11'd681);
assign blk40000133_c8_branch_use_e8 = ($unsigned({{30{1'b0}}, arch_r4480}) == $unsigned(32'd3));
wire [10:0] direct_out_b40000135_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, arch_r5173} + 11'd1346);
wire [10:0] direct_out_b40000135_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, arch_r5173} + 11'd1347);
wire [10:0] direct_out_b40000135_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, arch_r5173} + 11'd1348);
wire [10:0] direct_out_b40000135_c0_s5_use_e0_exclude_c0_s5 = ({{1{1'b0}}, arch_r5173} + 11'd1349);
wire [10:0] direct_out_b40000135_c0_s6_use_e0_exclude_c0_s6 = ({{1{1'b0}}, arch_r5173} + 11'd1350);
wire [10:0] direct_out_b40000135_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, arch_r5173} + 11'd1351);
wire [10:0] direct_out_b40000135_c0_s8_use_e0_exclude_c0_s8 = ({{1{1'b0}}, arch_r5173} + 11'd1352);
wire [10:0] direct_out_b40000135_c0_s9_use_e0_exclude_c0_s9 = ({{1{1'b0}}, arch_r5173} + 11'd1353);
wire [1:0] input_home_p0_next = ((input_home_p0_count - {{1{1'b0}}, blk40000016_r0_c0_commit}) + {{1{1'b0}}, endpoint0_handshake});
wire input_home_p4_next = ((input_home_p4_count - blk40000097_r0_c0_commit) + endpoint4_handshake);
wire input_home_p7_next = ((input_home_p7_count - blk40000107_r0_c0_commit) + endpoint7_handshake);
assign stream_capture_b5_c0_p9_take_r0 = (endpoint9_handshake & (!input_capture_p9_owner_q));
wire input_capture_p9_next_owner = (((!(endpoint9_ready & (!endpoint9_handshake))) & (((!((stream_capture_b5_c0_p9_acquired_q | stream_capture_b5_c0_p9_take_r0) & (!blk40000004_r0_take_2))) & (blk40000005_r0_live | blk40000004_r0_take_2)) & (!(((stream_capture_b5_c0_p9_full_r0 | stream_capture_b5_c0_p9_take_r0) & (!(blk40000005_r0_take_0 | blk40000005_r0_take_1))) | (stream_capture_b5_c0_p9_full_r0 & stream_capture_b5_c0_p9_take_r0))))) ? 1'd0 : input_capture_p9_owner_q);
assign stream_payload_b14_c0_p1_r0_f0 = {{7{1'b0}}, arch_r4099};
assign stream_payload_b60_c0_p1_r0_f0 = {{7{1'b0}}, arch_r4099};
assign stream_payload_b69_c0_p2_r0_f0 = arch_r4291;
assign stream_payload_b69_c0_p2_r0_f1 = arch_r4290;
assign stream_payload_b69_c0_p2_r0_f2 = arch_r4289;
assign stream_payload_b69_c0_p2_r0_f3 = arch_r4288;
assign stream_payload_b69_c0_p2_r0_f4 = arch_r4287;
assign stream_payload_b69_c0_p2_r0_f5 = arch_r4286;
assign stream_payload_b69_c0_p2_r0_f6 = arch_r4285;
assign stream_payload_b69_c0_p2_r0_f7 = arch_r4284;
assign stream_payload_b91_c0_p3_r0_f0 = arch_r4367;
assign stream_payload_b91_c0_p3_r0_f1 = arch_r4368;
assign stream_payload_b91_c0_p3_r0_f2 = arch_r4369;
assign stream_payload_b91_c0_p3_r0_f3 = arch_r4363;
assign stream_payload_b91_c0_p3_r0_f4 = arch_r4364;
assign stream_payload_b91_c0_p3_r0_f5 = arch_r4370;
assign stream_payload_b91_c0_p3_r0_f6 = arch_r4371;
assign stream_payload_b91_c0_p3_r0_f7 = arch_r4372;
assign stream_payload_b91_c0_p3_r0_f9 = arch_r4365;
assign stream_payload_b72_c0_p5_r0_f0 = arch_r4291;
assign stream_payload_b72_c0_p5_r0_f1 = arch_r4290;
assign stream_payload_b72_c0_p5_r0_f2 = arch_r4289;
assign stream_payload_b72_c0_p5_r0_f3 = arch_r4288;
assign stream_payload_b72_c0_p5_r0_f4 = arch_r4287;
assign stream_payload_b72_c0_p5_r0_f5 = arch_r4286;
assign stream_payload_b72_c0_p5_r0_f6 = arch_r4285;
assign stream_payload_b72_c0_p5_r0_f7 = arch_r4284;
assign stream_payload_b92_c0_p6_r0_f0 = arch_r4367;
assign stream_payload_b92_c0_p6_r0_f1 = arch_r4368;
assign stream_payload_b92_c0_p6_r0_f2 = arch_r4369;
assign stream_payload_b92_c0_p6_r0_f3 = arch_r4363;
assign stream_payload_b92_c0_p6_r0_f4 = arch_r4364;
assign stream_payload_b92_c0_p6_r0_f5 = arch_r4370;
assign stream_payload_b92_c0_p6_r0_f6 = arch_r4371;
assign stream_payload_b92_c0_p6_r0_f7 = arch_r4372;
assign stream_payload_b92_c0_p6_r0_f9 = arch_r4365;
wire [31:0] stream_payload_b131_c0_p8_r0_f1 = arch_r4529;
wire [31:0] stream_payload_b131_c0_p8_r0_f2 = arch_r4528;
wire [31:0] stream_payload_b131_c0_p8_r0_f3 = arch_r4527;
wire [31:0] stream_payload_b131_c0_p8_r0_f4 = arch_r4526;
wire [31:0] stream_payload_b131_c0_p8_r0_f5 = arch_r4525;
wire [31:0] stream_payload_b131_c0_p8_r0_f6 = arch_r4524;
wire [31:0] stream_payload_b131_c0_p8_r0_f7 = arch_r4523;
wire [31:0] stream_payload_b131_c0_p8_r0_f8 = arch_r4522;
assign stream_payload_b131_c0_p8_r0_f9 = arch_r4521;
assign stream_payload_b131_c0_p8_r0_f10 = arch_r4520;
assign stream_payload_b131_c0_p8_r0_f11 = arch_r4519;
assign stream_payload_b131_c0_p8_r0_f12 = arch_r4518;
assign stream_payload_b131_c0_p8_r0_f13 = arch_r4517;
assign stream_payload_b131_c0_p8_r0_f14 = arch_r4516;
assign stream_payload_b131_c0_p8_r0_f15 = arch_r4515;
assign stream_payload_b131_c0_p8_r0_f16 = arch_r4514;
assign stream_payload_b131_c0_p8_r0_f17 = arch_r4513;
assign stream_payload_b131_c0_p8_r0_f18 = arch_r4512;
assign stream_payload_b131_c0_p8_r0_f19 = arch_r4511;
assign stream_payload_b131_c0_p8_r0_f20 = arch_r4510;
assign stream_payload_b131_c0_p8_r0_f21 = arch_r4509;
assign stream_payload_b131_c0_p8_r0_f22 = arch_r4508;
assign stream_payload_b131_c0_p8_r0_f23 = arch_r4507;
assign stream_payload_b131_c0_p8_r0_f24 = arch_r4506;
assign stream_enqueue_p8_field1 = (blk40000136_r0_c0_commit ? arch_r4461 : stream_payload_b131_c0_p8_r0_f1);
assign stream_enqueue_p8_field2 = (blk40000136_r0_c0_commit ? arch_r4460 : stream_payload_b131_c0_p8_r0_f2);
assign stream_enqueue_p8_field3 = (blk40000136_r0_c0_commit ? arch_r4453 : stream_payload_b131_c0_p8_r0_f3);
assign stream_enqueue_p8_field4 = (blk40000136_r0_c0_commit ? arch_r4454 : stream_payload_b131_c0_p8_r0_f4);
assign stream_enqueue_p8_field5 = (blk40000136_r0_c0_commit ? arch_r4455 : stream_payload_b131_c0_p8_r0_f5);
assign stream_enqueue_p8_field6 = (blk40000136_r0_c0_commit ? arch_r4456 : stream_payload_b131_c0_p8_r0_f6);
assign stream_enqueue_p8_field7 = (blk40000136_r0_c0_commit ? arch_r4457 : stream_payload_b131_c0_p8_r0_f7);
assign stream_enqueue_p8_field8 = (blk40000136_r0_c0_commit ? arch_r4458 : stream_payload_b131_c0_p8_r0_f8);
assign stream_payload_b21_c0_p10_r0_f1 = arch_r4100;
assign stream_payload_b121_c0_p10_r0_f1 = arch_r4100;
wire operator0_body_slot0_done = (operator0_body_slot0_live & ($unsigned({{1{1'b0}}, operator0_body_slot0_age}) == $unsigned(2'd1)));
assign operator0_body_slot0_scalar0_owner0 = {{22{1'b0}}, arch_r4225};
assign operator0_body_slot0_scalar1_owner0 = {{22{1'b0}}, arch_r4197};
assign operator0_body_slot0_scalar2_owner0 = arch_r4226;
wire operator1_body_slot0_done = (operator1_body_slot0_live & ($unsigned({{1{1'b0}}, operator1_body_slot0_age}) == $unsigned(2'd1)));
assign operator1_body_slot0_scalar0_owner0 = {{22{1'b0}}, arch_r4228};
assign operator1_body_slot0_scalar1_owner0 = {{22{1'b0}}, arch_r4197};
assign fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm0 = {((({{1{1'b0}}, arch_r4683} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r4683} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r4683} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r4683} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm1 = {((({{1{1'b0}}, arch_r5060} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r5060} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r5060} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r5060} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm2 = {((({{1{1'b0}}, arch_r5094} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r5094} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r5094} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r5094} >> 32'd0) & 1'b1) != 1'b0)};
always @(posedge clk) begin
    if (!rst_n) scope_reset_n_q <= 1'd0;
    else scope_reset_n_q <= rst_n;
    if (!scope_reset_n_q) bank97_reset_ready_q <= 1'd0;
    else bank97_reset_ready_q <= (bank97_reset_ready_q | ($unsigned(bank97_reset_cycle_q) == $unsigned(8'd127)));
    if (!scope_reset_n_q) bank97_reset_cycle_q <= 8'd0;
    else bank97_reset_cycle_q <= (bank97_reset_ready_q ? bank97_reset_cycle_q : (bank97_reset_cycle_q + 8'd1));
    if (!scope_reset_n_q) blk40000001_r0_first_q <= 1'd1;
    else blk40000001_r0_first_q <= (blk40000001_r0_first_q & (!blk40000001_r0_take_0));
    if (!scope_reset_n_q) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!scope_reset_n_q) blk40000001_r0_token_q <= 1'd0;
    else blk40000001_r0_token_q <= ((blk40000001_r0_take_0 | (blk40000001_r0_token_q & (!(blk40000001_r0_take_0 | blk40000001_r0_take_1)))) | (control_pin_launch_level & (!launch_seen_q)));
    if (!scope_reset_n_q) blk40000002_r0_token_q <= 1'd0;
    else blk40000002_r0_token_q <= (blk40000001_r0_take_1 | (blk40000002_r0_token_q & (!blk40000002_r0_live)));
    if (!scope_reset_n_q) blk40000003_r0_first_q <= 1'd1;
    else blk40000003_r0_first_q <= ((blk40000003_r0_first_q | blk40000002_r0_live) & (!blk40000137_r0_live));
    if (!scope_reset_n_q) blk40000003_r0_token_q <= 1'd0;
    else blk40000003_r0_token_q <= ((blk40000002_r0_live | blk40000137_r0_live) | (blk40000003_r0_token_q & (!((blk40000003_r0_take_0 | blk40000003_r0_take_1) | blk40000003_r0_take_2))));
    if (!scope_reset_n_q) blk40000004_r0_token_q <= 1'd0;
    else blk40000004_r0_token_q <= (blk40000003_r0_take_2 | (blk40000004_r0_token_q & (!((blk40000004_r0_take_0 | blk40000004_r0_take_1) | blk40000004_r0_take_2))));
    if (!scope_reset_n_q) blk40000005_r0_token_q <= 1'd0;
    else blk40000005_r0_token_q <= (blk40000004_r0_take_2 | (blk40000005_r0_token_q & (!(blk40000005_r0_take_0 | blk40000005_r0_take_1))));
    if (!scope_reset_n_q) blk40000006_r0_token_q <= 1'd0;
    else blk40000006_r0_token_q <= (blk40000005_r0_take_1 | (blk40000006_r0_token_q & (!((blk40000006_r0_take_0 | blk40000006_r0_take_1) | blk40000006_r0_take_2))));
    if (!scope_reset_n_q) blk40000009_r0_token_q <= 1'd0;
    else blk40000009_r0_token_q <= (blk40000005_r0_take_0 | (blk40000009_r0_token_q & (!(blk40000009_r0_take_0 | blk40000009_r0_take_1))));
    if (!scope_reset_n_q) blk40000010_r0_token_q <= 1'd0;
    else blk40000010_r0_token_q <= (blk40000006_r0_take_0 | (blk40000010_r0_token_q & (!blk40000010_r0_live)));
    if (!scope_reset_n_q) blk40000011_r0_token_q <= 1'd0;
    else blk40000011_r0_token_q <= (blk40000006_r0_take_1 | (blk40000011_r0_token_q & (!blk40000011_r0_live)));
    if (!scope_reset_n_q) blk40000012_r0_token_q <= 1'd0;
    else blk40000012_r0_token_q <= (blk40000009_r0_take_1 | (blk40000012_r0_token_q & (!blk40000012_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000013_r0_token_q <= 1'd0;
    else blk40000013_r0_token_q <= (((((blk40000006_r0_take_2 | blk40000009_r0_take_0) | blk40000010_r0_live) | blk40000011_r0_live) | blk40000012_r0_c0_commit) | (blk40000013_r0_token_q & (!(blk40000013_r0_take_0 | blk40000013_r0_take_1))));
    if (!scope_reset_n_q) blk40000014_r0_token_q <= 1'd0;
    else blk40000014_r0_token_q <= (blk40000013_r0_take_1 | (blk40000014_r0_token_q & (!blk40000014_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000015_r0_token_q <= 1'd0;
    else blk40000015_r0_token_q <= ((((blk40000003_r0_take_1 | blk40000004_r0_take_1) | blk40000013_r0_take_0) | blk40000014_r0_c0_commit) | (blk40000015_r0_token_q & (!(blk40000015_r0_take_0 | blk40000015_r0_take_1))));
    if (!scope_reset_n_q) blk40000016_r0_token_q <= 1'd0;
    else blk40000016_r0_token_q <= (blk40000015_r0_take_1 | (blk40000016_r0_token_q & (!(blk40000016_r0_take_0 | blk40000016_r0_take_1))));
    if (!scope_reset_n_q) blk40000017_r0_token_q <= 1'd0;
    else blk40000017_r0_token_q <= ((blk40000016_r0_take_0 | blk40000019_r0_take_2) | (blk40000017_r0_token_q & (!(blk40000017_r0_take_0 | blk40000017_r0_take_1))));
    if (!scope_reset_n_q) blk40000018_r0_token_q <= 1'd0;
    else blk40000018_r0_token_q <= (blk40000016_r0_take_1 | (blk40000018_r0_token_q & (!(blk40000018_r0_take_0 | blk40000018_r0_take_1))));
    if (!scope_reset_n_q) blk40000019_r0_token_q <= 1'd0;
    else blk40000019_r0_token_q <= (blk40000018_r0_take_1 | (blk40000019_r0_token_q & (!((blk40000019_r0_take_0 | blk40000019_r0_take_1) | blk40000019_r0_take_2))));
    if (!scope_reset_n_q) blk40000021_r0_token_q <= 1'd0;
    else blk40000021_r0_token_q <= (blk40000017_r0_take_1 | (blk40000021_r0_token_q & (!blk40000021_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000022_r0_token_q <= 1'd0;
    else blk40000022_r0_token_q <= (blk40000017_r0_take_0 | (blk40000022_r0_token_q & (!(blk40000022_r0_take_0 | blk40000022_r0_take_1))));
    if (!scope_reset_n_q) blk40000023_r0_token_q <= 1'd0;
    else blk40000023_r0_token_q <= (blk40000022_r0_take_1 | (blk40000023_r0_token_q & (!blk40000023_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000024_r0_token_q <= 1'd0;
    else blk40000024_r0_token_q <= (blk40000022_r0_take_0 | (blk40000024_r0_token_q & (!(blk40000024_r0_take_0 | blk40000024_r0_take_1))));
    if (!scope_reset_n_q) blk40000025_r0_token_q <= 1'd0;
    else blk40000025_r0_token_q <= (blk40000024_r0_take_1 | (blk40000025_r0_token_q & (!blk40000025_r0_live)));
    if (!scope_reset_n_q) blk40000027_r0_token_q <= 1'd0;
    else blk40000027_r0_token_q <= ((blk40000024_r0_take_0 | blk40000025_r0_live) | (blk40000027_r0_token_q & (!(blk40000027_r0_take_0 | blk40000027_r0_take_1))));
    if (!scope_reset_n_q) blk40000028_r0_token_q <= 1'd0;
    else blk40000028_r0_token_q <= (blk40000027_r0_take_1 | (blk40000028_r0_token_q & (!blk40000028_r0_c1_active)));
    if (!scope_reset_n_q) blk40000029_r0_first_q <= 1'd1;
    else blk40000029_r0_first_q <= ((blk40000029_r0_first_q | blk40000028_r0_c1_active) & (!blk40000050_r0_live));
    if (!scope_reset_n_q) blk40000029_r0_token_q <= 1'd0;
    else blk40000029_r0_token_q <= ((blk40000028_r0_c1_active | blk40000050_r0_live) | (blk40000029_r0_token_q & (!(blk40000029_r0_take_0 | blk40000029_r0_take_1))));
    if (!scope_reset_n_q) blk40000030_r0_token_q <= 1'd0;
    else blk40000030_r0_token_q <= (blk40000029_r0_take_1 | (blk40000030_r0_token_q & (!(blk40000030_r0_take_0 | blk40000030_r0_take_1))));
    if (!scope_reset_n_q) blk40000031_r0_token_q <= 1'd0;
    else blk40000031_r0_token_q <= ((blk40000029_r0_take_0 | blk40000030_r0_take_1) | (blk40000031_r0_token_q & (!blk40000031_r0_live)));
    if (!scope_reset_n_q) blk40000036_r0_token_q <= 1'd0;
    else blk40000036_r0_token_q <= ((blk40000049_r0_take_0 | blk40000049_r0_take_2) | (blk40000036_r0_token_q & (!(blk40000036_r0_take_0 | blk40000036_r0_take_1))));
    if (!scope_reset_n_q) blk40000037_r0_token_q <= 1'd0;
    else blk40000037_r0_token_q <= (blk40000036_r0_take_1 | (blk40000037_r0_token_q & (!(blk40000037_r0_take_0 | blk40000037_r0_take_1))));
    if (!scope_reset_n_q) blk40000038_r0_token_q <= 1'd0;
    else blk40000038_r0_token_q <= (blk40000037_r0_take_1 | (blk40000038_r0_token_q & (!(blk40000038_r0_take_0 | blk40000038_r0_take_1))));
    if (!scope_reset_n_q) blk40000039_r0_token_q <= 1'd0;
    else blk40000039_r0_token_q <= (blk40000038_r0_take_1 | (blk40000039_r0_token_q & (!blk40000039_r0_live)));
    if (!scope_reset_n_q) blk40000040_r0_token_q <= 1'd0;
    else blk40000040_r0_token_q <= (blk40000038_r0_take_0 | (blk40000040_r0_token_q & (!blk40000040_r0_c1_active)));
    if (!scope_reset_n_q) blk40000041_r0_token_q <= 1'd0;
    else blk40000041_r0_token_q <= (blk40000040_r0_c1_active | (blk40000041_r0_token_q & (!blk40000041_r0_c1_active)));
    if (!scope_reset_n_q) blk40000042_r0_token_q <= 1'd0;
    else blk40000042_r0_token_q <= (blk40000041_r0_c1_active | (blk40000042_r0_token_q & (!(blk40000042_r0_take_0 | blk40000042_r0_take_1))));
    if (!scope_reset_n_q) blk40000043_r0_token_q <= 1'd0;
    else blk40000043_r0_token_q <= (blk40000049_r0_take_1 | (blk40000043_r0_token_q & (!blk40000043_r0_live)));
    if (!scope_reset_n_q) blk40000044_r0_token_q <= 1'd0;
    else blk40000044_r0_token_q <= (blk40000043_r0_live | (blk40000044_r0_token_q & (!blk40000044_r0_c1_active)));
    if (!scope_reset_n_q) blk40000045_r0_token_q <= 1'd0;
    else blk40000045_r0_token_q <= (blk40000044_r0_c1_active | (blk40000045_r0_token_q & (!((blk40000045_r0_take_0 | blk40000045_r0_take_1) | blk40000045_r0_take_2))));
    if (!scope_reset_n_q) blk40000048_r0_token_q <= 1'd0;
    else blk40000048_r0_token_q <= ((blk40000030_r0_take_0 | blk40000031_r0_live) | (blk40000048_r0_token_q & (!(blk40000048_r0_take_0 | blk40000048_r0_take_1))));
    if (!scope_reset_n_q) blk40000049_r0_token_q <= 1'd0;
    else blk40000049_r0_token_q <= (blk40000048_r0_take_1 | (blk40000049_r0_token_q & (!((blk40000049_r0_take_0 | blk40000049_r0_take_1) | blk40000049_r0_take_2))));
    if (!scope_reset_n_q) blk40000050_r0_token_q <= 1'd0;
    else blk40000050_r0_token_q <= (blk40000048_r0_take_0 | (blk40000050_r0_token_q & (!blk40000050_r0_live)));
    if (!scope_reset_n_q) blk40000051_r0_token_q <= 1'd0;
    else blk40000051_r0_token_q <= (((((((blk40000027_r0_take_0 | blk40000036_r0_take_0) | blk40000037_r0_take_0) | blk40000039_r0_live) | blk40000042_r0_take_1) | blk40000045_r0_take_0) | blk40000045_r0_take_2) | (blk40000051_r0_token_q & (!blk40000051_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000052_r0_token_q <= 1'd0;
    else blk40000052_r0_token_q <= (blk40000045_r0_take_1 | (blk40000052_r0_token_q & (!blk40000052_r0_live)));
    if (!scope_reset_n_q) blk40000053_r0_token_q <= 1'd0;
    else blk40000053_r0_token_q <= ((blk40000042_r0_take_0 | blk40000052_r0_live) | (blk40000053_r0_token_q & (!(blk40000053_r0_take_0 | blk40000053_r0_take_1))));
    if (!scope_reset_n_q) blk40000055_r0_token_q <= 1'd0;
    else blk40000055_r0_token_q <= (blk40000053_r0_take_0 | (blk40000055_r0_token_q & (!blk40000055_r0_c1_active)));
    if (!scope_reset_n_q) blk40000056_r0_token_q <= 1'd0;
    else blk40000056_r0_token_q <= ((blk40000053_r0_take_1 | blk40000055_r0_c1_active) | (blk40000056_r0_token_q & (!blk40000056_r0_c9_active)));
    if (!scope_reset_n_q) blk40000057_r0_token_q <= 1'd0;
    else blk40000057_r0_token_q <= (blk40000019_r0_take_1 | (blk40000057_r0_token_q & (!((blk40000057_r0_take_0 | blk40000057_r0_take_1) | blk40000057_r0_take_2))));
    if (!scope_reset_n_q) blk40000058_r0_token_q <= 1'd0;
    else blk40000058_r0_token_q <= (blk40000057_r0_take_2 | (blk40000058_r0_token_q & (!(blk40000058_r0_take_0 | blk40000058_r0_take_1))));
    if (!scope_reset_n_q) blk40000060_r0_token_q <= 1'd0;
    else blk40000060_r0_token_q <= ((blk40000057_r0_take_1 | blk40000058_r0_take_1) | (blk40000060_r0_token_q & (!blk40000060_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000062_r0_token_q <= 1'd0;
    else blk40000062_r0_token_q <= ((blk40000057_r0_take_0 | blk40000058_r0_take_0) | (blk40000062_r0_token_q & (!(blk40000062_r0_take_0 | blk40000062_r0_take_1))));
    if (!scope_reset_n_q) blk40000063_r0_token_q <= 1'd0;
    else blk40000063_r0_token_q <= ((((blk40000015_r0_take_0 | blk40000051_r0_c0_commit) | blk40000056_r0_c9_active) | blk40000060_r0_c0_commit) | (blk40000063_r0_token_q & (!((blk40000063_r0_take_0 | blk40000063_r0_take_1) | blk40000063_r0_take_2))));
    if (!scope_reset_n_q) blk40000066_r0_token_q <= 1'd0;
    else blk40000066_r0_token_q <= ((((blk40000018_r0_take_0 | blk40000019_r0_take_0) | blk40000062_r0_take_1) | blk40000063_r0_take_1) | (blk40000066_r0_token_q & (!blk40000066_r0_c2_active)));
    if (!scope_reset_n_q) blk40000067_r0_token_q <= 1'd0;
    else blk40000067_r0_token_q <= (((((blk40000003_r0_take_0 | blk40000004_r0_take_0) | blk40000062_r0_take_0) | blk40000063_r0_take_0) | blk40000066_r0_c2_active) | (blk40000067_r0_token_q & (!(blk40000067_r0_take_0 | blk40000067_r0_take_1))));
    if (!scope_reset_n_q) blk40000068_r0_token_q <= 1'd0;
    else blk40000068_r0_token_q <= (blk40000067_r0_take_1 | (blk40000068_r0_token_q & (!(blk40000068_r0_take_0 | blk40000068_r0_take_1))));
    if (!scope_reset_n_q) blk40000069_r0_token_q <= 1'd0;
    else blk40000069_r0_token_q <= (blk40000068_r0_take_1 | (blk40000069_r0_token_q & (!blk40000069_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000070_r0_token_q <= 1'd0;
    else blk40000070_r0_token_q <= (((blk40000067_r0_take_0 | blk40000068_r0_take_0) | blk40000069_r0_c0_commit) | (blk40000070_r0_token_q & (!(blk40000070_r0_take_0 | blk40000070_r0_take_1))));
    if (!scope_reset_n_q) blk40000071_r0_token_q <= 1'd0;
    else blk40000071_r0_token_q <= (blk40000070_r0_take_1 | (blk40000071_r0_token_q & (!(blk40000071_r0_take_0 | blk40000071_r0_take_1))));
    if (!scope_reset_n_q) blk40000072_r0_token_q <= 1'd0;
    else blk40000072_r0_token_q <= (blk40000071_r0_take_1 | (blk40000072_r0_token_q & (!blk40000072_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000073_r0_token_q <= 1'd0;
    else blk40000073_r0_token_q <= ((((blk40000063_r0_take_2 | blk40000070_r0_take_0) | blk40000071_r0_take_0) | blk40000072_r0_c0_commit) | (blk40000073_r0_token_q & (!(blk40000073_r0_take_0 | blk40000073_r0_take_1))));
    if (!scope_reset_n_q) blk40000074_r0_token_q <= 1'd0;
    else blk40000074_r0_token_q <= (blk40000073_r0_take_1 | (blk40000074_r0_token_q & (!blk40000074_r0_live)));
    if (!scope_reset_n_q) blk40000075_r0_token_q <= 1'd0;
    else blk40000075_r0_token_q <= ((blk40000073_r0_take_0 | blk40000074_r0_live) | (blk40000075_r0_token_q & (!(blk40000075_r0_take_0 | blk40000075_r0_take_1))));
    if (!scope_reset_n_q) blk40000076_r0_token_q <= 1'd0;
    else blk40000076_r0_token_q <= (blk40000075_r0_take_1 | (blk40000076_r0_token_q & (!(blk40000076_r0_take_0 | blk40000076_r0_take_1))));
    if (!scope_reset_n_q) blk40000077_r0_token_q <= 1'd0;
    else blk40000077_r0_token_q <= (blk40000075_r0_take_0 | (blk40000077_r0_token_q & (!(blk40000077_r0_take_0 | blk40000077_r0_take_1))));
    if (!scope_reset_n_q) blk40000078_r0_token_q <= 1'd0;
    else blk40000078_r0_token_q <= ((blk40000076_r0_take_1 | blk40000077_r0_take_1) | (blk40000078_r0_token_q & (!(blk40000078_r0_take_0 | blk40000078_r0_take_1))));
    if (!scope_reset_n_q) blk40000079_r0_token_q <= 1'd0;
    else blk40000079_r0_token_q <= (blk40000076_r0_take_0 | (blk40000079_r0_token_q & (!(blk40000079_r0_take_0 | blk40000079_r0_take_1))));
    if (!scope_reset_n_q) blk40000080_r0_token_q <= 1'd0;
    else blk40000080_r0_token_q <= (blk40000078_r0_take_0 | (blk40000080_r0_token_q & (!blk40000080_r0_live)));
    if (!scope_reset_n_q) blk40000081_r0_token_q <= 1'd0;
    else blk40000081_r0_token_q <= (((blk40000083_r0_take_0 | blk40000095_r0_c0_commit) | blk40000096_r0_live) | (blk40000081_r0_token_q & (!(blk40000081_r0_take_0 | blk40000081_r0_take_1))));
    if (!scope_reset_n_q) blk40000082_r0_token_q <= 1'd0;
    else blk40000082_r0_token_q <= (blk40000081_r0_take_1 | (blk40000082_r0_token_q & (!((blk40000082_r0_take_0 | blk40000082_r0_take_1) | blk40000082_r0_take_2))));
    if (!scope_reset_n_q) blk40000083_r0_first_q <= 1'd1;
    else blk40000083_r0_first_q <= ((blk40000083_r0_first_q | blk40000080_r0_live) & (!blk40000081_r0_take_0));
    if (!scope_reset_n_q) blk40000083_r0_token_q <= 1'd0;
    else blk40000083_r0_token_q <= ((blk40000080_r0_live | blk40000081_r0_take_0) | (blk40000083_r0_token_q & (!(blk40000083_r0_take_0 | blk40000083_r0_take_1))));
    if (!scope_reset_n_q) blk40000086_r0_token_q <= 1'd0;
    else blk40000086_r0_token_q <= ((blk40000082_r0_take_0 | blk40000082_r0_take_2) | (blk40000086_r0_token_q & (!(blk40000086_r0_take_0 | blk40000086_r0_take_1))));
    if (!scope_reset_n_q) blk40000087_r0_token_q <= 1'd0;
    else blk40000087_r0_token_q <= (blk40000086_r0_take_1 | (blk40000087_r0_token_q & (!(blk40000087_r0_take_0 | blk40000087_r0_take_1))));
    if (!scope_reset_n_q) blk40000089_r0_token_q <= 1'd0;
    else blk40000089_r0_token_q <= (blk40000086_r0_take_0 | (blk40000089_r0_token_q & (!(blk40000089_r0_take_0 | blk40000089_r0_take_1))));
    if (!scope_reset_n_q) blk40000090_r0_token_q <= 1'd0;
    else blk40000090_r0_token_q <= ((blk40000087_r0_take_0 | blk40000089_r0_take_1) | (blk40000090_r0_token_q & (!(blk40000090_r0_take_0 | blk40000090_r0_take_1))));
    if (!scope_reset_n_q) blk40000091_r0_token_q <= 1'd0;
    else blk40000091_r0_token_q <= (blk40000090_r0_take_1 | (blk40000091_r0_token_q & (!blk40000091_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000092_r0_token_q <= 1'd0;
    else blk40000092_r0_token_q <= (blk40000090_r0_take_0 | (blk40000092_r0_token_q & (!blk40000092_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000093_r0_token_q <= 1'd0;
    else blk40000093_r0_token_q <= ((blk40000091_r0_c0_commit | blk40000092_r0_c0_commit) | (blk40000093_r0_token_q & (!blk40000093_r0_live)));
    if (!scope_reset_n_q) blk40000094_r0_token_q <= 1'd0;
    else blk40000094_r0_token_q <= (blk40000083_r0_take_1 | (blk40000094_r0_token_q & (!(blk40000094_r0_take_0 | blk40000094_r0_take_1))));
    if (!scope_reset_n_q) blk40000095_r0_token_q <= 1'd0;
    else blk40000095_r0_token_q <= (blk40000094_r0_take_1 | (blk40000095_r0_token_q & (!blk40000095_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000096_r0_token_q <= 1'd0;
    else blk40000096_r0_token_q <= (blk40000094_r0_take_0 | (blk40000096_r0_token_q & (!blk40000096_r0_live)));
    if (!scope_reset_n_q) blk40000097_r0_token_q <= 1'd0;
    else blk40000097_r0_token_q <= ((blk40000077_r0_take_0 | blk40000079_r0_take_1) | (blk40000097_r0_token_q & (!blk40000097_r0_c7_active)));
    if (!scope_reset_n_q) blk40000098_r0_first_q <= 1'd1;
    else blk40000098_r0_first_q <= ((blk40000098_r0_first_q | blk40000097_r0_c7_active) & (!blk40000098_r0_take_0));
    if (!scope_reset_n_q) blk40000098_r0_token_q <= 1'd0;
    else blk40000098_r0_token_q <= ((blk40000097_r0_c7_active | blk40000098_r0_take_0) | (blk40000098_r0_token_q & (!(blk40000098_r0_take_0 | blk40000098_r0_take_1))));
    if (!scope_reset_n_q) blk40000099_r0_token_q <= 1'd0;
    else blk40000099_r0_token_q <= (blk40000098_r0_take_1 | (blk40000099_r0_token_q & (!((blk40000099_r0_take_0 | blk40000099_r0_take_1) | blk40000099_r0_take_2))));
    if (!scope_reset_n_q) blk40000101_r0_token_q <= 1'd0;
    else blk40000101_r0_token_q <= (blk40000099_r0_take_2 | (blk40000101_r0_token_q & (!((blk40000101_r0_take_0 | blk40000101_r0_take_1) | blk40000101_r0_take_2))));
    if (!scope_reset_n_q) blk40000103_r0_token_q <= 1'd0;
    else blk40000103_r0_token_q <= (blk40000101_r0_take_1 | (blk40000103_r0_token_q & (!(blk40000103_r0_take_0 | blk40000103_r0_take_1))));
    if (!scope_reset_n_q) blk40000104_r0_token_q <= 1'd0;
    else blk40000104_r0_token_q <= (blk40000103_r0_take_1 | (blk40000104_r0_token_q & (!blk40000104_r0_live)));
    if (!scope_reset_n_q) blk40000106_r0_token_q <= 1'd0;
    else blk40000106_r0_token_q <= ((((((blk40000099_r0_take_0 | blk40000099_r0_take_1) | blk40000101_r0_take_0) | blk40000101_r0_take_2) | blk40000103_r0_take_0) | blk40000104_r0_live) | (blk40000106_r0_token_q & (!blk40000106_r0_live)));
    if (!scope_reset_n_q) blk40000107_r0_token_q <= 1'd0;
    else blk40000107_r0_token_q <= (blk40000079_r0_take_0 | (blk40000107_r0_token_q & (!blk40000107_r0_c7_active)));
    if (!scope_reset_n_q) blk40000108_r0_first_q <= 1'd1;
    else blk40000108_r0_first_q <= ((blk40000108_r0_first_q | blk40000107_r0_c7_active) & (!blk40000108_r0_take_0));
    if (!scope_reset_n_q) blk40000108_r0_token_q <= 1'd0;
    else blk40000108_r0_token_q <= ((blk40000107_r0_c7_active | blk40000108_r0_take_0) | (blk40000108_r0_token_q & (!(blk40000108_r0_take_0 | blk40000108_r0_take_1))));
    if (!scope_reset_n_q) blk40000109_r0_token_q <= 1'd0;
    else blk40000109_r0_token_q <= (blk40000108_r0_take_1 | (blk40000109_r0_token_q & (!((blk40000109_r0_take_0 | blk40000109_r0_take_1) | blk40000109_r0_take_2))));
    if (!scope_reset_n_q) blk40000111_r0_token_q <= 1'd0;
    else blk40000111_r0_token_q <= (blk40000109_r0_take_2 | (blk40000111_r0_token_q & (!((blk40000111_r0_take_0 | blk40000111_r0_take_1) | blk40000111_r0_take_2))));
    if (!scope_reset_n_q) blk40000113_r0_token_q <= 1'd0;
    else blk40000113_r0_token_q <= (blk40000111_r0_take_1 | (blk40000113_r0_token_q & (!(blk40000113_r0_take_0 | blk40000113_r0_take_1))));
    if (!scope_reset_n_q) blk40000114_r0_token_q <= 1'd0;
    else blk40000114_r0_token_q <= (blk40000113_r0_take_1 | (blk40000114_r0_token_q & (!blk40000114_r0_live)));
    if (!scope_reset_n_q) blk40000116_r0_token_q <= 1'd0;
    else blk40000116_r0_token_q <= ((((((blk40000109_r0_take_0 | blk40000109_r0_take_1) | blk40000111_r0_take_0) | blk40000111_r0_take_2) | blk40000113_r0_take_0) | blk40000114_r0_live) | (blk40000116_r0_token_q & (!blk40000116_r0_live)));
    if (!scope_reset_n_q) blk40000117_r0_token_q <= 1'd0;
    else blk40000117_r0_token_q <= ((blk40000106_r0_live | blk40000116_r0_live) | (blk40000117_r0_token_q & (!(blk40000117_r0_take_0 | blk40000117_r0_take_1))));
    if (!scope_reset_n_q) blk40000118_r0_token_q <= 1'd0;
    else blk40000118_r0_token_q <= (blk40000117_r0_take_1 | (blk40000118_r0_token_q & (!(blk40000118_r0_take_0 | blk40000118_r0_take_1))));
    if (!scope_reset_n_q) blk40000119_r0_token_q <= 1'd0;
    else blk40000119_r0_token_q <= (blk40000118_r0_take_1 | (blk40000119_r0_token_q & (!blk40000119_r0_c1_active)));
    if (!scope_reset_n_q) blk40000120_r0_token_q <= 1'd0;
    else blk40000120_r0_token_q <= (blk40000117_r0_take_0 | (blk40000120_r0_token_q & (!(blk40000120_r0_take_0 | blk40000120_r0_take_1))));
    if (!scope_reset_n_q) blk40000121_r0_token_q <= 1'd0;
    else blk40000121_r0_token_q <= (blk40000118_r0_take_0 | (blk40000121_r0_token_q & (!blk40000121_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000122_r0_first_q <= 1'd1;
    else blk40000122_r0_first_q <= ((blk40000122_r0_first_q | blk40000119_r0_c1_active) & (!blk40000126_r0_take_0));
    if (!scope_reset_n_q) blk40000122_r0_token_q <= 1'd0;
    else blk40000122_r0_token_q <= ((blk40000119_r0_c1_active | blk40000126_r0_take_0) | (blk40000122_r0_token_q & (!(blk40000122_r0_take_0 | blk40000122_r0_take_1))));
    if (!scope_reset_n_q) blk40000123_r0_token_q <= 1'd0;
    else blk40000123_r0_token_q <= ((blk40000124_r0_take_1 | blk40000126_r0_take_1) | (blk40000123_r0_token_q & (!(blk40000123_r0_take_0 | blk40000123_r0_take_1))));
    if (!scope_reset_n_q) blk40000124_r0_token_q <= 1'd0;
    else blk40000124_r0_token_q <= (blk40000122_r0_take_1 | (blk40000124_r0_token_q & (!(blk40000124_r0_take_0 | blk40000124_r0_take_1))));
    if (!scope_reset_n_q) blk40000126_r0_token_q <= 1'd0;
    else blk40000126_r0_token_q <= ((blk40000122_r0_take_0 | blk40000124_r0_take_0) | (blk40000126_r0_token_q & (!(blk40000126_r0_take_0 | blk40000126_r0_take_1))));
    if (!scope_reset_n_q) blk40000128_r0_token_q <= 1'd0;
    else blk40000128_r0_token_q <= (blk40000123_r0_take_0 | (blk40000128_r0_token_q & (!(blk40000128_r0_take_0 | blk40000128_r0_take_1))));
    if (!scope_reset_n_q) blk40000129_r0_token_q <= 1'd0;
    else blk40000129_r0_token_q <= (blk40000128_r0_take_1 | (blk40000129_r0_token_q & (!(blk40000129_r0_take_0 | blk40000129_r0_take_1))));
    if (!scope_reset_n_q) blk40000130_r0_token_q <= 1'd0;
    else blk40000130_r0_token_q <= (((((blk40000128_r0_take_0 | blk40000129_r0_take_1) | blk40000132_r0_take_0) | blk40000133_r0_take_1) | blk40000135_r0_c8_active) | (blk40000130_r0_token_q & (!blk40000130_r0_live)));
    if (!scope_reset_n_q) blk40000131_r0_token_q <= 1'd0;
    else blk40000131_r0_token_q <= ((blk40000123_r0_take_1 | blk40000130_r0_live) | (blk40000131_r0_token_q & (!blk40000131_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000132_r0_token_q <= 1'd0;
    else blk40000132_r0_token_q <= (blk40000129_r0_take_0 | (blk40000132_r0_token_q & (!(blk40000132_r0_take_0 | blk40000132_r0_take_1))));
    if (!scope_reset_n_q) blk40000133_r0_token_q <= 1'd0;
    else blk40000133_r0_token_q <= (blk40000132_r0_take_1 | (blk40000133_r0_token_q & (!(blk40000133_r0_take_0 | blk40000133_r0_take_1))));
    if (!scope_reset_n_q) blk40000135_r0_token_q <= 1'd0;
    else blk40000135_r0_token_q <= (blk40000133_r0_take_0 | (blk40000135_r0_token_q & (!blk40000135_r0_c8_active)));
    if (!scope_reset_n_q) blk40000136_r0_token_q <= 1'd0;
    else blk40000136_r0_token_q <= (blk40000120_r0_take_0 | (blk40000136_r0_token_q & (!blk40000136_r0_c0_commit)));
    if (!scope_reset_n_q) blk40000137_r0_token_q <= 1'd0;
    else blk40000137_r0_token_q <= (((((((((((blk40000021_r0_c0_commit | blk40000023_r0_c0_commit) | blk40000078_r0_take_1) | blk40000082_r0_take_1) | blk40000087_r0_take_1) | blk40000089_r0_take_0) | blk40000093_r0_live) | blk40000120_r0_take_1) | blk40000121_r0_c0_commit) | blk40000131_r0_c0_commit) | blk40000136_r0_c0_commit) | (blk40000137_r0_token_q & (!blk40000137_r0_live)));
    if (!scope_reset_n_q) input_home_p0_count <= 2'd0;
    else input_home_p0_count <= ((input_home_p0_count - {{1{1'b0}}, blk40000016_r0_c0_commit}) + {{1{1'b0}}, endpoint0_handshake});
    input_home_p0_f0_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress0 : (blk40000016_r0_c0_commit ? input_home_p0_f0_r1 : input_home_p0_f0_r0));
    input_home_p0_f0_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress0 : input_home_p0_f0_r1);
    input_home_p0_f1_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress1 : (blk40000016_r0_c0_commit ? input_home_p0_f1_r1 : input_home_p0_f1_r0));
    input_home_p0_f1_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress1 : input_home_p0_f1_r1);
    input_home_p0_f2_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress2 : (blk40000016_r0_c0_commit ? input_home_p0_f2_r1 : input_home_p0_f2_r0));
    input_home_p0_f2_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress2 : input_home_p0_f2_r1);
    input_home_p0_f3_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress3 : (blk40000016_r0_c0_commit ? input_home_p0_f3_r1 : input_home_p0_f3_r0));
    input_home_p0_f3_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress3 : input_home_p0_f3_r1);
    input_home_p0_f4_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress4 : (blk40000016_r0_c0_commit ? input_home_p0_f4_r1 : input_home_p0_f4_r0));
    input_home_p0_f4_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress4 : input_home_p0_f4_r1);
    input_home_p0_f5_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress5 : (blk40000016_r0_c0_commit ? input_home_p0_f5_r1 : input_home_p0_f5_r0));
    input_home_p0_f5_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress5 : input_home_p0_f5_r1);
    input_home_p0_f6_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress6 : (blk40000016_r0_c0_commit ? input_home_p0_f6_r1 : input_home_p0_f6_r0));
    input_home_p0_f6_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress6 : input_home_p0_f6_r1);
    input_home_p0_f7_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress7 : (blk40000016_r0_c0_commit ? input_home_p0_f7_r1 : input_home_p0_f7_r0));
    input_home_p0_f7_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress7 : input_home_p0_f7_r1);
    if (!scope_reset_n_q) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ($unsigned(input_home_p0_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) input_home_p4_count <= 1'd0;
    else input_home_p4_count <= ((input_home_p4_count - blk40000097_r0_c0_commit) + endpoint4_handshake);
    input_home_p4_f0_r0 <= ((endpoint4_handshake & (!input_home_p4_remaining)) ? stream_pin_endpoint4_ingress0 : input_home_p4_f0_r0);
    input_home_p4_f1_r0 <= ((endpoint4_handshake & (!input_home_p4_remaining)) ? stream_pin_endpoint4_ingress1 : input_home_p4_f1_r0);
    input_home_p4_f2_r0 <= ((endpoint4_handshake & (!input_home_p4_remaining)) ? stream_pin_endpoint4_ingress2 : input_home_p4_f2_r0);
    input_home_p4_f3_r0 <= ((endpoint4_handshake & (!input_home_p4_remaining)) ? stream_pin_endpoint4_ingress3 : input_home_p4_f3_r0);
    input_home_p4_f4_r0 <= ((endpoint4_handshake & (!input_home_p4_remaining)) ? stream_pin_endpoint4_ingress4 : input_home_p4_f4_r0);
    input_home_p4_f5_r0 <= ((endpoint4_handshake & (!input_home_p4_remaining)) ? stream_pin_endpoint4_ingress5 : input_home_p4_f5_r0);
    input_home_p4_f6_r0 <= ((endpoint4_handshake & (!input_home_p4_remaining)) ? stream_pin_endpoint4_ingress6 : input_home_p4_f6_r0);
    input_home_p4_f7_r0 <= ((endpoint4_handshake & (!input_home_p4_remaining)) ? stream_pin_endpoint4_ingress7 : input_home_p4_f7_r0);
    input_home_p4_f8_r0 <= ((endpoint4_handshake & (!input_home_p4_remaining)) ? stream_pin_endpoint4_ingress8 : input_home_p4_f8_r0);
    input_home_p4_f9_r0 <= ((endpoint4_handshake & (!input_home_p4_remaining)) ? stream_pin_endpoint4_ingress9 : input_home_p4_f9_r0);
    if (!scope_reset_n_q) endpoint4_ready_q <= 1'd0;
    else endpoint4_ready_q <= ($unsigned(input_home_p4_next) < $unsigned(1'd1));
    if (!scope_reset_n_q) input_home_p7_count <= 1'd0;
    else input_home_p7_count <= ((input_home_p7_count - blk40000107_r0_c0_commit) + endpoint7_handshake);
    input_home_p7_f0_r0 <= ((endpoint7_handshake & (!input_home_p7_remaining)) ? stream_pin_endpoint7_ingress0 : input_home_p7_f0_r0);
    input_home_p7_f1_r0 <= ((endpoint7_handshake & (!input_home_p7_remaining)) ? stream_pin_endpoint7_ingress1 : input_home_p7_f1_r0);
    input_home_p7_f2_r0 <= ((endpoint7_handshake & (!input_home_p7_remaining)) ? stream_pin_endpoint7_ingress2 : input_home_p7_f2_r0);
    input_home_p7_f3_r0 <= ((endpoint7_handshake & (!input_home_p7_remaining)) ? stream_pin_endpoint7_ingress3 : input_home_p7_f3_r0);
    input_home_p7_f4_r0 <= ((endpoint7_handshake & (!input_home_p7_remaining)) ? stream_pin_endpoint7_ingress4 : input_home_p7_f4_r0);
    input_home_p7_f5_r0 <= ((endpoint7_handshake & (!input_home_p7_remaining)) ? stream_pin_endpoint7_ingress5 : input_home_p7_f5_r0);
    input_home_p7_f6_r0 <= ((endpoint7_handshake & (!input_home_p7_remaining)) ? stream_pin_endpoint7_ingress6 : input_home_p7_f6_r0);
    input_home_p7_f7_r0 <= ((endpoint7_handshake & (!input_home_p7_remaining)) ? stream_pin_endpoint7_ingress7 : input_home_p7_f7_r0);
    input_home_p7_f8_r0 <= ((endpoint7_handshake & (!input_home_p7_remaining)) ? stream_pin_endpoint7_ingress8 : input_home_p7_f8_r0);
    input_home_p7_f9_r0 <= ((endpoint7_handshake & (!input_home_p7_remaining)) ? stream_pin_endpoint7_ingress9 : input_home_p7_f9_r0);
    if (!scope_reset_n_q) endpoint7_ready_q <= 1'd0;
    else endpoint7_ready_q <= ($unsigned(input_home_p7_next) < $unsigned(1'd1));
    if (!scope_reset_n_q) stream_capture_b5_c0_p9_full_r0 <= 1'd0;
    else stream_capture_b5_c0_p9_full_r0 <= (((stream_capture_b5_c0_p9_full_r0 | stream_capture_b5_c0_p9_take_r0) & (!(blk40000005_r0_take_0 | blk40000005_r0_take_1))) | (stream_capture_b5_c0_p9_full_r0 & stream_capture_b5_c0_p9_take_r0));
    if (!scope_reset_n_q) stream_capture_b5_c0_p9_acquired_q <= 1'd0;
    else stream_capture_b5_c0_p9_acquired_q <= ((stream_capture_b5_c0_p9_acquired_q | stream_capture_b5_c0_p9_take_r0) & (!blk40000004_r0_take_2));
    if (!scope_reset_n_q) input_capture_p9_owner_q <= 1'd0;
    else input_capture_p9_owner_q <= input_capture_p9_next_owner;
    if (!scope_reset_n_q) endpoint9_ready_q <= 1'd0;
    else endpoint9_ready_q <= ((endpoint9_ready & (!endpoint9_handshake)) | (((!((stream_capture_b5_c0_p9_acquired_q | stream_capture_b5_c0_p9_take_r0) & (!blk40000004_r0_take_2))) & (blk40000005_r0_live | blk40000004_r0_take_2)) & (!(((stream_capture_b5_c0_p9_full_r0 | stream_capture_b5_c0_p9_take_r0) & (!(blk40000005_r0_take_0 | blk40000005_r0_take_1))) | (stream_capture_b5_c0_p9_full_r0 & stream_capture_b5_c0_p9_take_r0)))));
    if (!scope_reset_n_q) scalar_stage_r0 <= 4'd0;
    else scalar_stage_r0 <= ((((((((((((((((((((((((((blk40000027_r0_reset | blk40000028_r0_reset) | blk40000029_r0_reset) | blk40000030_r0_reset) | blk40000036_r0_reset) | blk40000037_r0_reset) | blk40000038_r0_reset) | blk40000040_r0_reset) | blk40000041_r0_reset) | blk40000044_r0_reset) | blk40000053_r0_reset) | blk40000055_r0_reset) | blk40000056_r0_reset) | blk40000066_r0_reset) | blk40000083_r0_reset) | blk40000090_r0_reset) | blk40000094_r0_reset) | blk40000097_r0_reset) | blk40000107_r0_reset) | blk40000119_r0_reset) | blk40000122_r0_reset) | blk40000124_r0_reset) | blk40000129_r0_reset) | blk40000132_r0_reset) | blk40000133_r0_reset) | blk40000135_r0_reset) ? 4'd0 : (((((((((((((((((((((((((((blk40000027_r0_live & (blk40000027_r0_live & (!blk40000027_r0_c2_active))) | (blk40000028_r0_live & (blk40000028_r0_live & (!blk40000028_r0_c1_active)))) | (blk40000029_r0_live & (blk40000029_r0_live & (!blk40000029_r0_c1_active)))) | (blk40000030_r0_live & (blk40000030_r0_live & (!blk40000030_r0_c2_active)))) | (blk40000036_r0_live & (blk40000036_r0_live & (!blk40000036_r0_c3_active)))) | (blk40000037_r0_live & (blk40000037_r0_live & (!blk40000037_r0_c2_active)))) | (blk40000038_r0_live & (blk40000038_r0_live & (!blk40000038_r0_c1_active)))) | (blk40000040_r0_live & (blk40000040_r0_live & (!blk40000040_r0_c1_active)))) | (blk40000041_r0_live & (blk40000041_r0_live & (!blk40000041_r0_c1_active)))) | (blk40000044_r0_live & (blk40000044_r0_live & (!blk40000044_r0_c1_active)))) | (blk40000053_r0_live & (blk40000053_r0_live & (!blk40000053_r0_c1_active)))) | (blk40000055_r0_live & (blk40000055_r0_live & (!blk40000055_r0_c1_active)))) | (blk40000056_r0_live & (blk40000056_r0_live & (!blk40000056_r0_c9_active)))) | (blk40000066_r0_live & (blk40000066_r0_live & (!blk40000066_r0_c2_active)))) | (blk40000083_r0_live & (blk40000083_r0_live & (!blk40000083_r0_c2_active)))) | (blk40000090_r0_live & (blk40000090_r0_live & (!blk40000090_r0_c8_active)))) | (blk40000094_r0_live & (blk40000094_r0_live & (!blk40000094_r0_c3_active)))) | (blk40000097_r0_live & (blk40000097_r0_step & (!blk40000097_r0_c7_active)))) | (blk40000107_r0_live & (blk40000107_r0_step & (!blk40000107_r0_c7_active)))) | (blk40000119_r0_live & (blk40000119_r0_live & (!blk40000119_r0_c1_active)))) | (blk40000122_r0_live & (blk40000122_r0_live & (!blk40000122_r0_c1_active)))) | (blk40000124_r0_live & (blk40000124_r0_live & (!blk40000124_r0_c4_active)))) | (blk40000129_r0_live & (blk40000129_r0_live & (!blk40000129_r0_c1_active)))) | (blk40000132_r0_live & (blk40000132_r0_live & (!blk40000132_r0_c8_active)))) | (blk40000133_r0_live & (blk40000133_r0_live & (!blk40000133_r0_c8_active)))) | (blk40000135_r0_live & (blk40000135_r0_live & (!blk40000135_r0_c8_active)))) ? (scalar_stage_r0 + 4'd1) : scalar_stage_r0));
    if (!scope_reset_n_q) capture_b36_c1_s2_enable_source_physical0_valid_q <= 1'd0;
    else capture_b36_c1_s2_enable_source_physical0_valid_q <= capture_b36_c1_s2_enable_source_issue;
    if (!scope_reset_n_q) capture_b94_c1_s2_enable_source_physical0_valid_q <= 1'd0;
    else capture_b94_c1_s2_enable_source_physical0_valid_q <= capture_b94_c1_s2_enable_source_issue;
    lreg_shared_w32_0_q <= ((capture_b90_c3_s1_enable_source_issue | capture_b124_c3_s5_enable_source_issue) ? lreg_shared_w32_0_mux_0_value : lreg_shared_w32_0_q);
    if (!scope_reset_n_q) operator0_body_slot0_live_q <= 1'd0;
    else operator0_body_slot0_live_q <= ((operator0_request | operator0_body_slot0_live_q) & (!operator0_body_slot0_done));
    if (!scope_reset_n_q) operator0_body_slot0_age_q <= 2'd0;
    else operator0_body_slot0_age_q <= (operator0_request ? 2'd1 : ((operator0_body_slot0_live_q & ($unsigned(operator0_body_slot0_age_q) < $unsigned(2'd2))) ? (operator0_body_slot0_age_q + 2'd1) : operator0_body_slot0_age_q));
    if (!scope_reset_n_q) operator0_r0_complete_q <= 1'd0;
    else operator0_r0_complete_q <= (blk40000040_r0_c1_active ? (operator0_request & rr_f33_i0_done) : (rr_f33_i0_done | (operator0_r0_complete_q & (!operator0_request))));
    if (!scope_reset_n_q) operator1_body_slot0_live_q <= 1'd0;
    else operator1_body_slot0_live_q <= ((operator1_request | operator1_body_slot0_live_q) & (!operator1_body_slot0_done));
    if (!scope_reset_n_q) operator1_body_slot0_age_q <= 2'd0;
    else operator1_body_slot0_age_q <= (operator1_request ? 2'd1 : ((operator1_body_slot0_live_q & ($unsigned(operator1_body_slot0_age_q) < $unsigned(2'd2))) ? (operator1_body_slot0_age_q + 2'd1) : operator1_body_slot0_age_q));
    if (!scope_reset_n_q) operator1_r0_complete_q <= 1'd0;
    else operator1_r0_complete_q <= (blk40000043_r0_live ? (operator1_request & rr_f33_i1_done) : (rr_f33_i1_done | (operator1_r0_complete_q & (!operator1_request))));
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(3'd1) < $unsigned(((((({{2{1'b0}}, blk40000012_r0_c0_commit} + {{2{1'b0}}, blk40000021_r0_c0_commit}) + {{2{1'b0}}, blk40000023_r0_c0_commit}) + {{2{1'b0}}, blk40000051_r0_c0_commit}) + {{2{1'b0}}, blk40000095_r0_c0_commit}) + {{2{1'b0}}, blk40000121_r0_c0_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p10_one_writer");
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, blk40000014_r0_c0_commit} + {{1{1'b0}}, blk40000060_r0_c0_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p1_one_writer");
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, blk40000131_r0_c0_commit} + {{1{1'b0}}, blk40000136_r0_c0_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p8_one_writer");
end
`endif
`endif
// Asynchronous local-memory load data

wire [7:0] mem_store_b40000052_c0_s0_source = 8'd0;
wire [0:0] mem_store_b40000052_c0_s0_wdata = mem_store_b40000052_c0_s0_source[0 +: 1];
wire [7:0] mem_store_b40000093_c0_s0_source = 8'd1;
wire [0:0] mem_store_b40000093_c0_s0_wdata = mem_store_b40000093_c0_s0_source[0 +: 1];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk40000001_c0_s2_bank3_en = (blk40000001_r0_live && blk40000001_commit[0]);
wire [0:0] memory_commands_blk40000002_c0_s8_bank3_en = (blk40000002_r0_live && blk40000002_commit[0]);
wire [11:0] memory_commands_blk40000002_c0_s8_bank3_addr = (13'sd2186 & 12'hfff);
wire [0:0] memory_commands_blk40000028_c0_s6_bank3_en = (blk40000028_r0_live && blk40000028_commit[0]);
wire [0:0] memory_commands_blk40000029_c0_s1_bank3_en = (blk40000029_r0_live && blk40000029_commit[0]);
wire [0:0] memory_commands_blk40000030_c0_s3_bank3_en = (blk40000030_r0_live && blk40000030_commit[0]);
wire [11:0] memory_commands_blk40000030_c0_s3_bank3_addr = (direct_out_b40000030_c0_s2_use_e0_exclude_c0_s2 & 12'hfff);
wire [0:0] memory_commands_blk40000030_c1_s0_bank3_en = (blk40000030_r0_live && blk40000030_commit[1]);
wire [11:0] memory_commands_blk40000030_c1_s0_bank3_addr = (lreg_b40000030_c0_s1_1 & 12'hfff);
wire [0:0] memory_commands_blk40000036_c0_s2_bank3_en = (blk40000036_r0_live && blk40000036_commit[0]);
wire [11:0] memory_commands_blk40000036_c0_s2_bank3_addr = (direct_out_b40000036_c0_s1_use_e0_exclude_c0_s1 & 12'hfff);
wire [0:0] memory_commands_blk40000036_c1_s2_bank3_en = (blk40000036_r0_live && blk40000036_commit[1]);
wire [11:0] memory_commands_blk40000036_c1_s2_bank3_addr = (lreg_b40000036_c0_s3_3 & 12'hfff);
wire [0:0] memory_commands_blk40000037_c0_s1_bank3_en = (blk40000037_r0_live && blk40000037_commit[0]);
wire [11:0] memory_commands_blk40000037_c0_s1_bank3_addr = (direct_out_b40000037_c0_s0_use_e0_exclude_c0_s0 & 12'hfff);
wire [0:0] memory_commands_blk40000037_c1_s3_bank3_en = (blk40000037_r0_live && blk40000037_commit[1]);
wire [11:0] memory_commands_blk40000037_c1_s3_bank3_addr = (lreg_b40000037_c0_s2_2 & 12'hfff);
wire [0:0] memory_commands_blk40000038_c0_s3_bank3_en = (blk40000038_r0_live && blk40000038_commit[0]);
wire [0:0] memory_commands_blk40000040_c0_s2_bank3_en = (blk40000040_r0_live && blk40000040_commit[0]);
wire [0:0] memory_commands_blk40000052_c0_s0_bank97_en = (blk40000052_r0_live && blk40000052_commit[0]);
wire [0:0] memory_commands_blk40000053_c0_s1_bank3_en = (blk40000053_r0_live && blk40000053_commit[0]);
wire [0:0] memory_commands_blk40000055_c0_s2_bank3_en = (blk40000055_r0_live && blk40000055_commit[0]);
wire [11:0] memory_commands_blk40000055_c0_s2_bank3_addr = arch_r5207;
wire [0:0] memory_commands_blk40000056_c0_s18_bank3_en = (blk40000056_r0_live && blk40000056_commit[0]);
wire [11:0] memory_commands_blk40000056_c0_s18_bank3_addr = (direct_out_b40000056_c0_s3_use_e0_exclude_c0_s3 & 12'hfff);
wire [0:0] memory_commands_blk40000056_c0_s19_bank3_en = (blk40000056_r0_live && blk40000056_commit[0]);
wire [0:0] memory_commands_blk40000056_c1_s0_bank3_en = (blk40000056_r0_live && blk40000056_commit[1]);
wire [11:0] memory_commands_blk40000056_c1_s0_bank3_addr = (lreg_b40000056_c0_s5_5 & 12'hfff);
wire [0:0] memory_commands_blk40000056_c2_s0_bank3_en = (blk40000056_r0_live && blk40000056_commit[2]);
wire [11:0] memory_commands_blk40000056_c2_s0_bank3_addr = (lreg_b40000056_c0_s7_7 & 12'hfff);
wire [0:0] memory_commands_blk40000056_c3_s0_bank3_en = (blk40000056_r0_live && blk40000056_commit[3]);
wire [11:0] memory_commands_blk40000056_c3_s0_bank3_addr = (lreg_b40000056_c0_s9_9 & 12'hfff);
wire [0:0] memory_commands_blk40000056_c4_s0_bank3_en = (blk40000056_r0_live && blk40000056_commit[4]);
wire [11:0] memory_commands_blk40000056_c4_s0_bank3_addr = (lreg_b40000056_c0_s11_11 & 12'hfff);
wire [0:0] memory_commands_blk40000056_c5_s0_bank3_en = (blk40000056_r0_live && blk40000056_commit[5]);
wire [11:0] memory_commands_blk40000056_c5_s0_bank3_addr = (lreg_b40000056_c0_s13_13 & 12'hfff);
wire [0:0] memory_commands_blk40000056_c6_s0_bank3_en = (blk40000056_r0_live && blk40000056_commit[6]);
wire [11:0] memory_commands_blk40000056_c6_s0_bank3_addr = (lreg_b40000056_c0_s15_15 & 12'hfff);
wire [0:0] memory_commands_blk40000056_c7_s0_bank3_en = (blk40000056_r0_live && blk40000056_commit[7]);
wire [11:0] memory_commands_blk40000056_c7_s0_bank3_addr = (lreg_b40000056_c0_s17_17 & 12'hfff);
wire [0:0] memory_commands_blk40000056_c8_s0_bank3_en = (blk40000056_r0_live && blk40000056_commit[8]);
wire [11:0] memory_commands_blk40000056_c8_s0_bank3_addr = arch_r5207;
wire [0:0] memory_commands_blk40000056_c9_s0_bank3_en = (blk40000056_r0_live && blk40000056_commit[9]);
wire [11:0] memory_commands_blk40000056_c9_s0_bank3_addr = arch_r4827;
wire [0:0] memory_commands_blk40000066_c0_s0_bank3_en = (blk40000066_r0_live && blk40000066_commit[0]);
wire [0:0] memory_commands_blk40000066_c2_s0_bank3_en = (blk40000066_r0_live && blk40000066_commit[2]);
wire [11:0] memory_commands_blk40000066_c2_s0_bank3_addr = (13'sd2186 & 12'hfff);
wire [0:0] memory_commands_blk40000083_c0_s3_bank3_en = (blk40000083_r0_live && blk40000083_commit[0]);
wire [0:0] memory_commands_blk40000083_c1_s3_bank3_en = (blk40000083_r0_live && blk40000083_commit[1]);
wire [0:0] memory_commands_blk40000090_c0_s2_bank3_en = (blk40000090_r0_live && blk40000090_commit[0]);
wire [11:0] memory_commands_blk40000090_c0_s2_bank3_addr = (direct_out_b40000090_c0_s1_use_e0_exclude_c0_s1 & 12'hfff);
wire [0:0] memory_commands_blk40000090_c1_s2_bank3_en = (blk40000090_r0_live && blk40000090_commit[1]);
wire [11:0] memory_commands_blk40000090_c1_s2_bank3_addr = (lreg_b40000090_c0_s4_4 & 12'hfff);
wire [0:0] memory_commands_blk40000090_c2_s0_bank3_en = (blk40000090_r0_live && blk40000090_commit[2]);
wire [11:0] memory_commands_blk40000090_c2_s0_bank3_addr = (lreg_b40000090_c0_s10_10 & 12'hfff);
wire [0:0] memory_commands_blk40000090_c3_s0_bank3_en = (blk40000090_r0_live && blk40000090_commit[3]);
wire [11:0] memory_commands_blk40000090_c3_s0_bank3_addr = (lreg_b40000090_c0_s11_11 & 12'hfff);
wire [0:0] memory_commands_blk40000090_c4_s0_bank3_en = (blk40000090_r0_live && blk40000090_commit[4]);
wire [11:0] memory_commands_blk40000090_c4_s0_bank3_addr = (lreg_b40000090_c0_s12_12 & 12'hfff);
wire [0:0] memory_commands_blk40000090_c5_s0_bank3_en = (blk40000090_r0_live && blk40000090_commit[5]);
wire [11:0] memory_commands_blk40000090_c5_s0_bank3_addr = (lreg_b40000090_c0_s13_13 & 12'hfff);
wire [0:0] memory_commands_blk40000090_c6_s0_bank3_en = (blk40000090_r0_live && blk40000090_commit[6]);
wire [11:0] memory_commands_blk40000090_c6_s0_bank3_addr = (lreg_b40000090_c0_s14_14 & 12'hfff);
wire [0:0] memory_commands_blk40000090_c7_s0_bank3_en = (blk40000090_r0_live && blk40000090_commit[7]);
wire [11:0] memory_commands_blk40000090_c7_s0_bank3_addr = (lreg_b40000090_c0_s5_5 & 12'hfff);
wire [0:0] memory_commands_blk40000093_c0_s0_bank97_en = (blk40000093_r0_live && blk40000093_commit[0]);
wire [0:0] memory_commands_blk40000094_c0_s2_bank3_en = (blk40000094_r0_live && blk40000094_commit[0]);
wire [11:0] memory_commands_blk40000094_c0_s2_bank3_addr = (direct_out_b40000094_c0_s1_use_e0_exclude_c0_s1 & 12'hfff);
wire [0:0] memory_commands_blk40000094_c1_s2_bank3_en = (blk40000094_r0_live && blk40000094_commit[1]);
wire [11:0] memory_commands_blk40000094_c1_s2_bank3_addr = (lreg_b40000094_c0_s5_5 & 12'hfff);
wire [0:0] memory_commands_blk40000095_c0_s18_bank3_en = (blk40000095_r0_live && blk40000095_commit[0]);
wire [11:0] memory_commands_blk40000095_c0_s18_bank3_addr = arch_r4946;
wire [0:0] memory_commands_blk40000096_c0_s8_bank97_en = (blk40000096_r0_live && blk40000096_commit[0]);
wire [0:0] memory_commands_blk40000097_c0_s0_bank95_en = (blk40000097_r0_live && blk40000097_commit[0]);
wire [2:0] memory_commands_blk40000097_c0_s0_bank95_addr = (3'sd2 & 3'h7);
wire [0:0] memory_commands_blk40000097_c1_s0_bank95_en = (blk40000097_r0_live && blk40000097_commit[1]);
wire [2:0] memory_commands_blk40000097_c1_s0_bank95_addr = (3'sd3 & 3'h7);
wire [0:0] memory_commands_blk40000097_c2_s0_bank95_en = (blk40000097_r0_live && blk40000097_commit[2]);
wire [2:0] memory_commands_blk40000097_c2_s0_bank95_addr = (4'sd4 & 3'h7);
wire [0:0] memory_commands_blk40000097_c3_s0_bank95_en = (blk40000097_r0_live && blk40000097_commit[3]);
wire [2:0] memory_commands_blk40000097_c3_s0_bank95_addr = (4'sd5 & 3'h7);
wire [0:0] memory_commands_blk40000097_c4_s0_bank95_en = (blk40000097_r0_live && blk40000097_commit[4]);
wire [2:0] memory_commands_blk40000097_c4_s0_bank95_addr = (4'sd6 & 3'h7);
wire [0:0] memory_commands_blk40000097_c5_s0_bank95_en = (blk40000097_r0_live && blk40000097_commit[5]);
wire [2:0] memory_commands_blk40000097_c5_s0_bank95_addr = (4'sd7 & 3'h7);
wire [0:0] memory_commands_blk40000097_c6_s0_bank95_en = (blk40000097_r0_live && blk40000097_commit[6]);
wire [2:0] memory_commands_blk40000097_c6_s0_bank95_addr = (1'sd0 & 3'h7);
wire [0:0] memory_commands_blk40000097_c7_s0_bank95_en = (blk40000097_r0_live && blk40000097_commit[7]);
wire [2:0] memory_commands_blk40000097_c7_s0_bank95_addr = (2'sd1 & 3'h7);
wire [0:0] memory_commands_blk40000098_c0_s2_bank95_en = (blk40000098_r0_live && blk40000098_commit[0]);
wire [0:0] memory_commands_blk40000098_c0_s3_bank56_en = (blk40000098_r0_live && blk40000098_commit[0]);
wire [0:0] memory_commands_blk40000107_c0_s0_bank96_en = (blk40000107_r0_live && blk40000107_commit[0]);
wire [2:0] memory_commands_blk40000107_c0_s0_bank96_addr = (3'sd2 & 3'h7);
wire [0:0] memory_commands_blk40000107_c1_s0_bank96_en = (blk40000107_r0_live && blk40000107_commit[1]);
wire [2:0] memory_commands_blk40000107_c1_s0_bank96_addr = (3'sd3 & 3'h7);
wire [0:0] memory_commands_blk40000107_c2_s0_bank96_en = (blk40000107_r0_live && blk40000107_commit[2]);
wire [2:0] memory_commands_blk40000107_c2_s0_bank96_addr = (4'sd4 & 3'h7);
wire [0:0] memory_commands_blk40000107_c3_s0_bank96_en = (blk40000107_r0_live && blk40000107_commit[3]);
wire [2:0] memory_commands_blk40000107_c3_s0_bank96_addr = (4'sd5 & 3'h7);
wire [0:0] memory_commands_blk40000107_c4_s0_bank96_en = (blk40000107_r0_live && blk40000107_commit[4]);
wire [2:0] memory_commands_blk40000107_c4_s0_bank96_addr = (4'sd6 & 3'h7);
wire [0:0] memory_commands_blk40000107_c5_s0_bank96_en = (blk40000107_r0_live && blk40000107_commit[5]);
wire [2:0] memory_commands_blk40000107_c5_s0_bank96_addr = (4'sd7 & 3'h7);
wire [0:0] memory_commands_blk40000107_c6_s0_bank96_en = (blk40000107_r0_live && blk40000107_commit[6]);
wire [2:0] memory_commands_blk40000107_c6_s0_bank96_addr = (1'sd0 & 3'h7);
wire [0:0] memory_commands_blk40000107_c7_s0_bank96_en = (blk40000107_r0_live && blk40000107_commit[7]);
wire [2:0] memory_commands_blk40000107_c7_s0_bank96_addr = (2'sd1 & 3'h7);
wire [0:0] memory_commands_blk40000108_c0_s2_bank96_en = (blk40000108_r0_live && blk40000108_commit[0]);
wire [0:0] memory_commands_blk40000108_c0_s3_bank56_en = (blk40000108_r0_live && blk40000108_commit[0]);
wire [0:0] memory_commands_blk40000119_c0_s6_bank3_en = (blk40000119_r0_live && blk40000119_commit[0]);
wire [0:0] memory_commands_blk40000122_c0_s3_bank3_en = (blk40000122_r0_live && blk40000122_commit[0]);
wire [0:0] memory_commands_blk40000124_c0_s2_bank3_en = (blk40000124_r0_live && blk40000124_commit[0]);
wire [11:0] memory_commands_blk40000124_c0_s2_bank3_addr = (direct_out_b40000124_c0_s1_use_e0_exclude_c0_s1 & 12'hfff);
wire [0:0] memory_commands_blk40000124_c1_s2_bank3_en = (blk40000124_r0_live && blk40000124_commit[1]);
wire [11:0] memory_commands_blk40000124_c1_s2_bank3_addr = (lreg_b40000124_c0_s4_4 & 12'hfff);
wire [0:0] memory_commands_blk40000124_c2_s2_bank3_en = (blk40000124_r0_live && blk40000124_commit[2]);
wire [11:0] memory_commands_blk40000124_c2_s2_bank3_addr = (lreg_b40000124_c0_s5_5 & 12'hfff);
wire [0:0] memory_commands_blk40000124_c3_s4_bank3_en = (blk40000124_r0_live && blk40000124_commit[3]);
wire [11:0] memory_commands_blk40000124_c3_s4_bank3_addr = (lreg_b40000124_c0_s7_7 & 12'hfff);
wire [0:0] memory_commands_blk40000129_c0_s0_bank3_en = (blk40000129_r0_live && blk40000129_commit[0]);
wire [11:0] memory_commands_blk40000129_c0_s0_bank3_addr = arch_r5206;
wire [0:0] memory_commands_blk40000130_c0_s0_bank3_en = (blk40000130_r0_live && blk40000130_commit[0]);
wire [11:0] memory_commands_blk40000130_c0_s0_bank3_addr = arch_r5206;
wire [0:0] memory_commands_blk40000132_c0_s9_bank3_en = (blk40000132_r0_live && blk40000132_commit[0]);
wire [11:0] memory_commands_blk40000132_c0_s9_bank3_addr = (direct_out_b40000132_c0_s1_use_e0_exclude_c0_s1 & 12'hfff);
wire [0:0] memory_commands_blk40000132_c1_s0_bank3_en = (blk40000132_r0_live && blk40000132_commit[1]);
wire [11:0] memory_commands_blk40000132_c1_s0_bank3_addr = (lreg_b40000132_c0_s2_2 & 12'hfff);
wire [0:0] memory_commands_blk40000132_c2_s0_bank3_en = (blk40000132_r0_live && blk40000132_commit[2]);
wire [11:0] memory_commands_blk40000132_c2_s0_bank3_addr = (lreg_b40000132_c0_s3_3 & 12'hfff);
wire [0:0] memory_commands_blk40000132_c3_s0_bank3_en = (blk40000132_r0_live && blk40000132_commit[3]);
wire [11:0] memory_commands_blk40000132_c3_s0_bank3_addr = (lreg_b40000132_c0_s4_4 & 12'hfff);
wire [0:0] memory_commands_blk40000132_c4_s0_bank3_en = (blk40000132_r0_live && blk40000132_commit[4]);
wire [11:0] memory_commands_blk40000132_c4_s0_bank3_addr = (lreg_b40000132_c0_s5_5 & 12'hfff);
wire [0:0] memory_commands_blk40000132_c5_s0_bank3_en = (blk40000132_r0_live && blk40000132_commit[5]);
wire [11:0] memory_commands_blk40000132_c5_s0_bank3_addr = (lreg_b40000132_c0_s6_6 & 12'hfff);
wire [0:0] memory_commands_blk40000132_c6_s0_bank3_en = (blk40000132_r0_live && blk40000132_commit[6]);
wire [11:0] memory_commands_blk40000132_c6_s0_bank3_addr = (lreg_b40000132_c0_s7_7 & 12'hfff);
wire [0:0] memory_commands_blk40000132_c7_s0_bank3_en = (blk40000132_r0_live && blk40000132_commit[7]);
wire [11:0] memory_commands_blk40000132_c7_s0_bank3_addr = (lreg_b40000132_c0_s8_8 & 12'hfff);
wire [0:0] memory_commands_blk40000133_c0_s2_bank3_en = (blk40000133_r0_live && blk40000133_commit[0]);
wire [11:0] memory_commands_blk40000133_c0_s2_bank3_addr = (direct_out_b40000133_c0_s1_use_e0_exclude_c0_s1 & 12'hfff);
wire [0:0] memory_commands_blk40000133_c1_s0_bank3_en = (blk40000133_r0_live && blk40000133_commit[1]);
wire [11:0] memory_commands_blk40000133_c1_s0_bank3_addr = (lreg_b40000133_c0_s3_3 & 12'hfff);
wire [0:0] memory_commands_blk40000133_c2_s0_bank3_en = (blk40000133_r0_live && blk40000133_commit[2]);
wire [11:0] memory_commands_blk40000133_c2_s0_bank3_addr = (lreg_b40000133_c0_s4_4 & 12'hfff);
wire [0:0] memory_commands_blk40000133_c3_s0_bank3_en = (blk40000133_r0_live && blk40000133_commit[3]);
wire [11:0] memory_commands_blk40000133_c3_s0_bank3_addr = (lreg_b40000133_c0_s5_5 & 12'hfff);
wire [0:0] memory_commands_blk40000133_c4_s0_bank3_en = (blk40000133_r0_live && blk40000133_commit[4]);
wire [11:0] memory_commands_blk40000133_c4_s0_bank3_addr = (lreg_b40000133_c0_s6_6 & 12'hfff);
wire [0:0] memory_commands_blk40000133_c5_s0_bank3_en = (blk40000133_r0_live && blk40000133_commit[5]);
wire [11:0] memory_commands_blk40000133_c5_s0_bank3_addr = (lreg_b40000133_c0_s7_7 & 12'hfff);
wire [0:0] memory_commands_blk40000133_c6_s0_bank3_en = (blk40000133_r0_live && blk40000133_commit[6]);
wire [11:0] memory_commands_blk40000133_c6_s0_bank3_addr = (lreg_b40000133_c0_s8_8 & 12'hfff);
wire [0:0] memory_commands_blk40000133_c7_s0_bank3_en = (blk40000133_r0_live && blk40000133_commit[7]);
wire [11:0] memory_commands_blk40000133_c7_s0_bank3_addr = (lreg_b40000133_c0_s9_9 & 12'hfff);
wire [0:0] memory_commands_blk40000135_c0_s2_bank3_en = (blk40000135_r0_live && blk40000135_commit[0]);
wire [11:0] memory_commands_blk40000135_c0_s2_bank3_addr = (direct_out_b40000135_c0_s1_use_e0_exclude_c0_s1 & 12'hfff);
wire [0:0] memory_commands_blk40000135_c1_s0_bank3_en = (blk40000135_r0_live && blk40000135_commit[1]);
wire [11:0] memory_commands_blk40000135_c1_s0_bank3_addr = (lreg_b40000135_c0_s3_3 & 12'hfff);
wire [0:0] memory_commands_blk40000135_c2_s0_bank3_en = (blk40000135_r0_live && blk40000135_commit[2]);
wire [11:0] memory_commands_blk40000135_c2_s0_bank3_addr = (lreg_b40000135_c0_s4_4 & 12'hfff);
wire [0:0] memory_commands_blk40000135_c3_s0_bank3_en = (blk40000135_r0_live && blk40000135_commit[3]);
wire [11:0] memory_commands_blk40000135_c3_s0_bank3_addr = (lreg_b40000135_c0_s5_5 & 12'hfff);
wire [0:0] memory_commands_blk40000135_c4_s0_bank3_en = (blk40000135_r0_live && blk40000135_commit[4]);
wire [11:0] memory_commands_blk40000135_c4_s0_bank3_addr = (lreg_b40000135_c0_s6_6 & 12'hfff);
wire [0:0] memory_commands_blk40000135_c5_s0_bank3_en = (blk40000135_r0_live && blk40000135_commit[5]);
wire [11:0] memory_commands_blk40000135_c5_s0_bank3_addr = (lreg_b40000135_c0_s7_7 & 12'hfff);
wire [0:0] memory_commands_blk40000135_c6_s0_bank3_en = (blk40000135_r0_live && blk40000135_commit[6]);
wire [11:0] memory_commands_blk40000135_c6_s0_bank3_addr = (lreg_b40000135_c0_s8_8 & 12'hfff);
wire [0:0] memory_commands_blk40000135_c7_s0_bank3_en = (blk40000135_r0_live && blk40000135_commit[7]);
wire [11:0] memory_commands_blk40000135_c7_s0_bank3_addr = (lreg_b40000135_c0_s9_9 & 12'hfff);
wire [0:0] memory_commands_bank3_p0_address_enc0_0 = (|{blk40000002_r0_live, blk40000056_r0_c1_active, blk40000056_r0_c3_active, blk40000056_r0_c5_active, blk40000056_r0_c7_active, blk40000056_r0_c9_active});
wire [0:0] memory_commands_bank3_p0_address_enc0_1 = (|{memory_commands_bank3_p0_address_enc0_0, blk40000095_r0_live});
wire [0:0] memory_commands_bank3_p0_address_enc1_2 = (|{blk40000056_r0_c0_active, blk40000056_r0_c1_active, blk40000056_r0_c4_active, blk40000056_r0_c5_active, blk40000056_r0_c8_active, blk40000056_r0_c9_active});
wire [0:0] memory_commands_bank3_p0_address_enc1_3 = (|{memory_commands_bank3_p0_address_enc1_2, blk40000130_r0_live});
wire [0:0] memory_commands_bank3_p0_address_enc2_4 = (|{blk40000056_r0_c2_active, blk40000056_r0_c3_active, blk40000056_r0_c4_active, blk40000056_r0_c5_active, blk40000066_r0_c2_active, blk40000095_r0_live});
wire [0:0] memory_commands_bank3_p0_address_enc2_5 = (|{memory_commands_bank3_p0_address_enc2_4, blk40000130_r0_live});
wire [0:0] memory_commands_bank3_p0_address_enc3_6 = (|{blk40000056_r0_c6_active, blk40000056_r0_c7_active, blk40000056_r0_c8_active, blk40000056_r0_c9_active, blk40000066_r0_c2_active, blk40000095_r0_live});
wire [0:0] memory_commands_bank3_p0_address_enc3_7 = (|{memory_commands_bank3_p0_address_enc3_6, blk40000130_r0_live});
wire [11:0] memory_commands_bank3_p0_address_bm8 = (memory_commands_bank3_p0_address_enc0_1 ? memory_commands_blk40000002_c0_s8_bank3_addr : direct_out_b40000001_c0_s1_use_e0_exclude_c0_s1);
wire [11:0] memory_commands_bank3_p0_address_bm9 = (memory_commands_bank3_p0_address_enc0_1 ? memory_commands_blk40000056_c1_s0_bank3_addr : memory_commands_blk40000056_c0_s18_bank3_addr);
wire [11:0] memory_commands_bank3_p0_address_bm10 = (memory_commands_bank3_p0_address_enc0_1 ? memory_commands_blk40000056_c3_s0_bank3_addr : memory_commands_blk40000056_c2_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p0_address_bm11 = (memory_commands_bank3_p0_address_enc0_1 ? memory_commands_blk40000056_c5_s0_bank3_addr : memory_commands_blk40000056_c4_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p0_address_bm12 = (memory_commands_bank3_p0_address_enc0_1 ? memory_commands_blk40000056_c7_s0_bank3_addr : memory_commands_blk40000056_c6_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p0_address_bm13 = (memory_commands_bank3_p0_address_enc0_1 ? memory_commands_blk40000056_c9_s0_bank3_addr : memory_commands_blk40000056_c8_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p0_address_bm14 = (memory_commands_bank3_p0_address_enc0_1 ? memory_commands_blk40000095_c0_s18_bank3_addr : memory_commands_blk40000066_c2_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p0_address_bm15 = (memory_commands_bank3_p0_address_enc1_3 ? memory_commands_bank3_p0_address_bm9 : memory_commands_bank3_p0_address_bm8);
wire [11:0] memory_commands_bank3_p0_address_bm16 = (memory_commands_bank3_p0_address_enc1_3 ? memory_commands_bank3_p0_address_bm11 : memory_commands_bank3_p0_address_bm10);
wire [11:0] memory_commands_bank3_p0_address_bm17 = (memory_commands_bank3_p0_address_enc1_3 ? memory_commands_bank3_p0_address_bm13 : memory_commands_bank3_p0_address_bm12);
wire [11:0] memory_commands_bank3_p0_address_bm18 = (memory_commands_bank3_p0_address_enc1_3 ? memory_commands_blk40000130_c0_s0_bank3_addr : memory_commands_bank3_p0_address_bm14);
wire [11:0] memory_commands_bank3_p0_address_bm19 = (memory_commands_bank3_p0_address_enc2_5 ? memory_commands_bank3_p0_address_bm16 : memory_commands_bank3_p0_address_bm15);
wire [11:0] memory_commands_bank3_p0_address_bm20 = (memory_commands_bank3_p0_address_enc2_5 ? memory_commands_bank3_p0_address_bm18 : memory_commands_bank3_p0_address_bm17);
wire [11:0] memory_commands_bank3_p0_address_bm21 = (memory_commands_bank3_p0_address_enc3_7 ? memory_commands_bank3_p0_address_bm20 : memory_commands_bank3_p0_address_bm19);
wire [0:0] memory_commands_bank3_p0_data_enc0_0 = (|{blk40000002_r0_live, blk40000056_r0_c1_active, blk40000056_r0_c3_active, blk40000056_r0_c5_active, blk40000056_r0_c7_active, blk40000056_r0_c9_active});
wire [0:0] memory_commands_bank3_p0_data_enc0_1 = (|{memory_commands_bank3_p0_data_enc0_0, blk40000095_r0_live});
wire [0:0] memory_commands_bank3_p0_data_enc1_2 = (|{blk40000056_r0_c0_active, blk40000056_r0_c1_active, blk40000056_r0_c4_active, blk40000056_r0_c5_active, blk40000056_r0_c8_active, blk40000056_r0_c9_active});
wire [0:0] memory_commands_bank3_p0_data_enc1_3 = (|{memory_commands_bank3_p0_data_enc1_2, blk40000130_r0_live});
wire [0:0] memory_commands_bank3_p0_data_enc2_4 = (|{blk40000056_r0_c2_active, blk40000056_r0_c3_active, blk40000056_r0_c4_active, blk40000056_r0_c5_active, blk40000066_r0_c2_active, blk40000095_r0_live});
wire [0:0] memory_commands_bank3_p0_data_enc2_5 = (|{memory_commands_bank3_p0_data_enc2_4, blk40000130_r0_live});
wire [0:0] memory_commands_bank3_p0_data_enc3_6 = (|{blk40000056_r0_c6_active, blk40000056_r0_c7_active, blk40000056_r0_c8_active, blk40000056_r0_c9_active, blk40000066_r0_c2_active, blk40000095_r0_live});
wire [0:0] memory_commands_bank3_p0_data_enc3_7 = (|{memory_commands_bank3_p0_data_enc3_6, blk40000130_r0_live});
wire [31:0] memory_commands_bank3_p0_data_bm8 = (memory_commands_bank3_p0_data_enc0_1 ? 32'd1 : 32'd0);
wire [31:0] memory_commands_bank3_p0_data_bm9 = (memory_commands_bank3_p0_data_enc0_1 ? arch_r4684 : store_b56_c0_s18_payload_use_e0);
wire [31:0] memory_commands_bank3_p0_data_bm10 = (memory_commands_bank3_p0_data_enc0_1 ? arch_r4686 : arch_r4685);
wire [31:0] memory_commands_bank3_p0_data_bm11 = (memory_commands_bank3_p0_data_enc0_1 ? arch_r4688 : arch_r4687);
wire [31:0] memory_commands_bank3_p0_data_bm12 = (memory_commands_bank3_p0_data_enc0_1 ? arch_r4690 : arch_r4689);
wire [31:0] memory_commands_bank3_p0_data_bm13 = (memory_commands_bank3_p0_data_enc0_1 ? store_b56_c9_s0_payload_use_e9 : store_b56_c8_s0_payload_use_e8);
wire [31:0] memory_commands_bank3_p0_data_bm14 = (memory_commands_bank3_p0_data_enc0_1 ? 32'd0 : store_b66_c2_s0_payload_use_e2);
wire [31:0] memory_commands_bank3_p0_data_bm15 = (memory_commands_bank3_p0_data_enc1_3 ? memory_commands_bank3_p0_data_bm9 : memory_commands_bank3_p0_data_bm8);
wire [31:0] memory_commands_bank3_p0_data_bm16 = (memory_commands_bank3_p0_data_enc1_3 ? memory_commands_bank3_p0_data_bm11 : memory_commands_bank3_p0_data_bm10);
wire [31:0] memory_commands_bank3_p0_data_bm17 = (memory_commands_bank3_p0_data_enc1_3 ? memory_commands_bank3_p0_data_bm13 : memory_commands_bank3_p0_data_bm12);
wire [31:0] memory_commands_bank3_p0_data_bm18 = (memory_commands_bank3_p0_data_enc1_3 ? 32'd0 : memory_commands_bank3_p0_data_bm14);
wire [31:0] memory_commands_bank3_p0_data_bm19 = (memory_commands_bank3_p0_data_enc2_5 ? memory_commands_bank3_p0_data_bm16 : memory_commands_bank3_p0_data_bm15);
wire [31:0] memory_commands_bank3_p0_data_bm20 = (memory_commands_bank3_p0_data_enc2_5 ? memory_commands_bank3_p0_data_bm18 : memory_commands_bank3_p0_data_bm17);
wire [31:0] memory_commands_bank3_p0_data_bm21 = (memory_commands_bank3_p0_data_enc3_7 ? memory_commands_bank3_p0_data_bm20 : memory_commands_bank3_p0_data_bm19);
wire [0:0] memory_commands_bank3_p0_en = ((((((((((((((memory_commands_blk40000001_c0_s2_bank3_en | memory_commands_blk40000002_c0_s8_bank3_en) | memory_commands_blk40000056_c0_s18_bank3_en) | memory_commands_blk40000056_c1_s0_bank3_en) | memory_commands_blk40000056_c2_s0_bank3_en) | memory_commands_blk40000056_c3_s0_bank3_en) | memory_commands_blk40000056_c4_s0_bank3_en) | memory_commands_blk40000056_c5_s0_bank3_en) | memory_commands_blk40000056_c6_s0_bank3_en) | memory_commands_blk40000056_c7_s0_bank3_en) | memory_commands_blk40000056_c8_s0_bank3_en) | memory_commands_blk40000056_c9_s0_bank3_en) | memory_commands_blk40000066_c2_s0_bank3_en) | memory_commands_blk40000095_c0_s18_bank3_en) | memory_commands_blk40000130_c0_s0_bank3_en);
wire [0:0] memory_commands_bank3_p1_address_enc0_0 = (|{blk40000029_r0_c0_active, blk40000030_r0_c1_active, blk40000036_r0_c1_active, blk40000037_r0_c1_active, blk40000040_r0_c0_active, blk40000055_r0_c0_active});
wire [0:0] memory_commands_bank3_p1_address_enc0_1 = (|{blk40000066_r0_c0_active, blk40000083_r0_c1_active, blk40000090_r0_c1_active, blk40000090_r0_c3_active, blk40000090_r0_c5_active, blk40000090_r0_c7_active});
wire [0:0] memory_commands_bank3_p1_address_enc0_2 = (|{blk40000094_r0_c1_active, blk40000122_r0_c0_active, blk40000124_r0_c1_active, blk40000124_r0_c3_active, blk40000132_r0_c0_active, blk40000132_r0_c2_active});
wire [0:0] memory_commands_bank3_p1_address_enc0_3 = (|{blk40000132_r0_c4_active, blk40000132_r0_c6_active, blk40000133_r0_c0_active, blk40000133_r0_c2_active, blk40000133_r0_c4_active, blk40000133_r0_c6_active});
wire [0:0] memory_commands_bank3_p1_address_enc0_4 = (|{blk40000135_r0_c0_active, blk40000135_r0_c2_active, blk40000135_r0_c4_active, blk40000135_r0_c6_active});
wire [0:0] memory_commands_bank3_p1_address_enc0_5 = (|{memory_commands_bank3_p1_address_enc0_0, memory_commands_bank3_p1_address_enc0_1, memory_commands_bank3_p1_address_enc0_2, memory_commands_bank3_p1_address_enc0_3, memory_commands_bank3_p1_address_enc0_4});
wire [0:0] memory_commands_bank3_p1_address_enc1_6 = (|{blk40000030_r0_c0_active, blk40000030_r0_c1_active, blk40000037_r0_c0_active, blk40000037_r0_c1_active, blk40000053_r0_c0_active, blk40000055_r0_c0_active});
wire [0:0] memory_commands_bank3_p1_address_enc1_7 = (|{blk40000083_r0_c0_active, blk40000083_r0_c1_active, blk40000090_r0_c2_active, blk40000090_r0_c3_active, blk40000090_r0_c6_active, blk40000090_r0_c7_active});
wire [0:0] memory_commands_bank3_p1_address_enc1_8 = (|{blk40000119_r0_c0_active, blk40000122_r0_c0_active, blk40000124_r0_c2_active, blk40000124_r0_c3_active, blk40000132_r0_c1_active, blk40000132_r0_c2_active});
wire [0:0] memory_commands_bank3_p1_address_enc1_9 = (|{blk40000132_r0_c5_active, blk40000132_r0_c6_active, blk40000133_r0_c1_active, blk40000133_r0_c2_active, blk40000133_r0_c5_active, blk40000133_r0_c6_active});
wire [0:0] memory_commands_bank3_p1_address_enc1_10 = (|{blk40000135_r0_c1_active, blk40000135_r0_c2_active, blk40000135_r0_c5_active, blk40000135_r0_c6_active});
wire [0:0] memory_commands_bank3_p1_address_enc1_11 = (|{memory_commands_bank3_p1_address_enc1_6, memory_commands_bank3_p1_address_enc1_7, memory_commands_bank3_p1_address_enc1_8, memory_commands_bank3_p1_address_enc1_9, memory_commands_bank3_p1_address_enc1_10});
wire [0:0] memory_commands_bank3_p1_address_enc2_12 = (|{blk40000036_r0_c0_active, blk40000036_r0_c1_active, blk40000037_r0_c0_active, blk40000037_r0_c1_active, blk40000056_r0_c0_active, blk40000066_r0_c0_active});
wire [0:0] memory_commands_bank3_p1_address_enc2_13 = (|{blk40000083_r0_c0_active, blk40000083_r0_c1_active, blk40000090_r0_c4_active, blk40000090_r0_c5_active, blk40000090_r0_c6_active, blk40000090_r0_c7_active});
wire [0:0] memory_commands_bank3_p1_address_enc2_14 = (|{blk40000124_r0_c0_active, blk40000124_r0_c1_active, blk40000124_r0_c2_active, blk40000124_r0_c3_active, blk40000132_r0_c3_active, blk40000132_r0_c4_active});
wire [0:0] memory_commands_bank3_p1_address_enc2_15 = (|{blk40000132_r0_c5_active, blk40000132_r0_c6_active, blk40000133_r0_c3_active, blk40000133_r0_c4_active, blk40000133_r0_c5_active, blk40000133_r0_c6_active});
wire [0:0] memory_commands_bank3_p1_address_enc2_16 = (|{blk40000135_r0_c3_active, blk40000135_r0_c4_active, blk40000135_r0_c5_active, blk40000135_r0_c6_active});
wire [0:0] memory_commands_bank3_p1_address_enc2_17 = (|{memory_commands_bank3_p1_address_enc2_12, memory_commands_bank3_p1_address_enc2_13, memory_commands_bank3_p1_address_enc2_14, memory_commands_bank3_p1_address_enc2_15, memory_commands_bank3_p1_address_enc2_16});
wire [0:0] memory_commands_bank3_p1_address_enc3_18 = (|{blk40000038_r0_c0_active, blk40000040_r0_c0_active, blk40000053_r0_c0_active, blk40000055_r0_c0_active, blk40000056_r0_c0_active, blk40000066_r0_c0_active});
wire [0:0] memory_commands_bank3_p1_address_enc3_19 = (|{blk40000083_r0_c0_active, blk40000083_r0_c1_active, blk40000094_r0_c0_active, blk40000094_r0_c1_active, blk40000119_r0_c0_active, blk40000122_r0_c0_active});
wire [0:0] memory_commands_bank3_p1_address_enc3_20 = (|{blk40000124_r0_c0_active, blk40000124_r0_c1_active, blk40000124_r0_c2_active, blk40000124_r0_c3_active, blk40000132_r0_c7_active, blk40000133_r0_c0_active});
wire [0:0] memory_commands_bank3_p1_address_enc3_21 = (|{blk40000133_r0_c1_active, blk40000133_r0_c2_active, blk40000133_r0_c3_active, blk40000133_r0_c4_active, blk40000133_r0_c5_active, blk40000133_r0_c6_active});
wire [0:0] memory_commands_bank3_p1_address_enc3_22 = (|{memory_commands_bank3_p1_address_enc3_18, memory_commands_bank3_p1_address_enc3_19, memory_commands_bank3_p1_address_enc3_20, memory_commands_bank3_p1_address_enc3_21, blk40000135_r0_c7_active});
wire [0:0] memory_commands_bank3_p1_address_enc4_23 = (|{blk40000090_r0_c0_active, blk40000090_r0_c1_active, blk40000090_r0_c2_active, blk40000090_r0_c3_active, blk40000090_r0_c4_active, blk40000090_r0_c5_active});
wire [0:0] memory_commands_bank3_p1_address_enc4_24 = (|{blk40000090_r0_c6_active, blk40000090_r0_c7_active, blk40000094_r0_c0_active, blk40000094_r0_c1_active, blk40000119_r0_c0_active, blk40000122_r0_c0_active});
wire [0:0] memory_commands_bank3_p1_address_enc4_25 = (|{blk40000124_r0_c0_active, blk40000124_r0_c1_active, blk40000124_r0_c2_active, blk40000124_r0_c3_active, blk40000133_r0_c7_active, blk40000135_r0_c0_active});
wire [0:0] memory_commands_bank3_p1_address_enc4_26 = (|{blk40000135_r0_c1_active, blk40000135_r0_c2_active, blk40000135_r0_c3_active, blk40000135_r0_c4_active, blk40000135_r0_c5_active, blk40000135_r0_c6_active});
wire [0:0] memory_commands_bank3_p1_address_enc4_27 = (|{memory_commands_bank3_p1_address_enc4_23, memory_commands_bank3_p1_address_enc4_24, memory_commands_bank3_p1_address_enc4_25, memory_commands_bank3_p1_address_enc4_26, blk40000135_r0_c7_active});
wire [0:0] memory_commands_bank3_p1_address_enc5_28 = (|{blk40000129_r0_c0_active, blk40000132_r0_c0_active, blk40000132_r0_c1_active, blk40000132_r0_c2_active, blk40000132_r0_c3_active, blk40000132_r0_c4_active});
wire [0:0] memory_commands_bank3_p1_address_enc5_29 = (|{blk40000132_r0_c5_active, blk40000132_r0_c6_active, blk40000132_r0_c7_active, blk40000133_r0_c0_active, blk40000133_r0_c1_active, blk40000133_r0_c2_active});
wire [0:0] memory_commands_bank3_p1_address_enc5_30 = (|{blk40000133_r0_c3_active, blk40000133_r0_c4_active, blk40000133_r0_c5_active, blk40000133_r0_c6_active, blk40000133_r0_c7_active, blk40000135_r0_c0_active});
wire [0:0] memory_commands_bank3_p1_address_enc5_32 = (|{memory_commands_bank3_p1_address_enc5_28, memory_commands_bank3_p1_address_enc5_29, memory_commands_bank3_p1_address_enc5_30, memory_commands_bank3_p1_address_enc4_26, blk40000135_r0_c7_active});
wire [11:0] memory_commands_bank3_p1_address_bm33 = (memory_commands_bank3_p1_address_enc0_5 ? direct_out_b40000029_c0_s0_use_e0_exclude_c0_s0 : 12'd2186);
wire [11:0] memory_commands_bank3_p1_address_bm34 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000030_c1_s0_bank3_addr : memory_commands_blk40000030_c0_s3_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm35 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000036_c1_s2_bank3_addr : memory_commands_blk40000036_c0_s2_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm36 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000037_c1_s3_bank3_addr : memory_commands_blk40000037_c0_s1_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm37 = (memory_commands_bank3_p1_address_enc0_5 ? direct_out_b40000040_c0_s1_use_e0_exclude_c0_s1 : direct_out_b40000038_c0_s2_use_e0_exclude_c0_s2);
wire [11:0] memory_commands_bank3_p1_address_bm38 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000055_c0_s2_bank3_addr : direct_out_b40000053_c0_s0_use_e0_exclude_c0_s0);
wire [11:0] memory_commands_bank3_p1_address_bm40 = (memory_commands_bank3_p1_address_enc0_5 ? 12'd2186 : direct_out_b40000083_c0_s2_use_e0_exclude_c0_s2);
wire [11:0] memory_commands_bank3_p1_address_bm41 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000090_c1_s2_bank3_addr : memory_commands_blk40000090_c0_s2_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm42 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000090_c3_s0_bank3_addr : memory_commands_blk40000090_c2_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm43 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000090_c5_s0_bank3_addr : memory_commands_blk40000090_c4_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm44 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000090_c7_s0_bank3_addr : memory_commands_blk40000090_c6_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm45 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000094_c1_s2_bank3_addr : memory_commands_blk40000094_c0_s2_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm46 = (memory_commands_bank3_p1_address_enc0_5 ? direct_out_b40000122_c0_s2_use_e0_exclude_c0_s2 : 12'd2186);
wire [11:0] memory_commands_bank3_p1_address_bm47 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000124_c1_s2_bank3_addr : memory_commands_blk40000124_c0_s2_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm48 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000124_c3_s4_bank3_addr : memory_commands_blk40000124_c2_s2_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm49 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000132_c0_s9_bank3_addr : memory_commands_blk40000129_c0_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm50 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000132_c2_s0_bank3_addr : memory_commands_blk40000132_c1_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm51 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000132_c4_s0_bank3_addr : memory_commands_blk40000132_c3_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm52 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000132_c6_s0_bank3_addr : memory_commands_blk40000132_c5_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm53 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000133_c0_s2_bank3_addr : memory_commands_blk40000132_c7_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm54 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000133_c2_s0_bank3_addr : memory_commands_blk40000133_c1_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm55 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000133_c4_s0_bank3_addr : memory_commands_blk40000133_c3_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm56 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000133_c6_s0_bank3_addr : memory_commands_blk40000133_c5_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm57 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000135_c0_s2_bank3_addr : memory_commands_blk40000133_c7_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm58 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000135_c2_s0_bank3_addr : memory_commands_blk40000135_c1_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm59 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000135_c4_s0_bank3_addr : memory_commands_blk40000135_c3_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm60 = (memory_commands_bank3_p1_address_enc0_5 ? memory_commands_blk40000135_c6_s0_bank3_addr : memory_commands_blk40000135_c5_s0_bank3_addr);
wire [11:0] memory_commands_bank3_p1_address_bm61 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm34 : memory_commands_bank3_p1_address_bm33);
wire [11:0] memory_commands_bank3_p1_address_bm62 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm36 : memory_commands_bank3_p1_address_bm35);
wire [11:0] memory_commands_bank3_p1_address_bm63 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm38 : memory_commands_bank3_p1_address_bm37);
wire [11:0] memory_commands_bank3_p1_address_bm64 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm40 : 12'd2186);
wire [11:0] memory_commands_bank3_p1_address_bm65 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm42 : memory_commands_bank3_p1_address_bm41);
wire [11:0] memory_commands_bank3_p1_address_bm66 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm44 : memory_commands_bank3_p1_address_bm43);
wire [11:0] memory_commands_bank3_p1_address_bm67 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm46 : memory_commands_bank3_p1_address_bm45);
wire [11:0] memory_commands_bank3_p1_address_bm68 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm48 : memory_commands_bank3_p1_address_bm47);
wire [11:0] memory_commands_bank3_p1_address_bm69 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm50 : memory_commands_bank3_p1_address_bm49);
wire [11:0] memory_commands_bank3_p1_address_bm70 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm52 : memory_commands_bank3_p1_address_bm51);
wire [11:0] memory_commands_bank3_p1_address_bm71 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm54 : memory_commands_bank3_p1_address_bm53);
wire [11:0] memory_commands_bank3_p1_address_bm72 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm56 : memory_commands_bank3_p1_address_bm55);
wire [11:0] memory_commands_bank3_p1_address_bm73 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm58 : memory_commands_bank3_p1_address_bm57);
wire [11:0] memory_commands_bank3_p1_address_bm74 = (memory_commands_bank3_p1_address_enc1_11 ? memory_commands_bank3_p1_address_bm60 : memory_commands_bank3_p1_address_bm59);
wire [11:0] memory_commands_bank3_p1_address_bm75 = (memory_commands_bank3_p1_address_enc2_17 ? memory_commands_bank3_p1_address_bm62 : memory_commands_bank3_p1_address_bm61);
wire [11:0] memory_commands_bank3_p1_address_bm76 = (memory_commands_bank3_p1_address_enc2_17 ? memory_commands_bank3_p1_address_bm64 : memory_commands_bank3_p1_address_bm63);
wire [11:0] memory_commands_bank3_p1_address_bm77 = (memory_commands_bank3_p1_address_enc2_17 ? memory_commands_bank3_p1_address_bm66 : memory_commands_bank3_p1_address_bm65);
wire [11:0] memory_commands_bank3_p1_address_bm78 = (memory_commands_bank3_p1_address_enc2_17 ? memory_commands_bank3_p1_address_bm68 : memory_commands_bank3_p1_address_bm67);
wire [11:0] memory_commands_bank3_p1_address_bm79 = (memory_commands_bank3_p1_address_enc2_17 ? memory_commands_bank3_p1_address_bm70 : memory_commands_bank3_p1_address_bm69);
wire [11:0] memory_commands_bank3_p1_address_bm80 = (memory_commands_bank3_p1_address_enc2_17 ? memory_commands_bank3_p1_address_bm72 : memory_commands_bank3_p1_address_bm71);
wire [11:0] memory_commands_bank3_p1_address_bm81 = (memory_commands_bank3_p1_address_enc2_17 ? memory_commands_bank3_p1_address_bm74 : memory_commands_bank3_p1_address_bm73);
wire [11:0] memory_commands_bank3_p1_address_bm82 = (memory_commands_bank3_p1_address_enc3_22 ? memory_commands_bank3_p1_address_bm76 : memory_commands_bank3_p1_address_bm75);
wire [11:0] memory_commands_bank3_p1_address_bm83 = (memory_commands_bank3_p1_address_enc3_22 ? memory_commands_bank3_p1_address_bm78 : memory_commands_bank3_p1_address_bm77);
wire [11:0] memory_commands_bank3_p1_address_bm84 = (memory_commands_bank3_p1_address_enc3_22 ? memory_commands_bank3_p1_address_bm80 : memory_commands_bank3_p1_address_bm79);
wire [11:0] memory_commands_bank3_p1_address_bm85 = (memory_commands_bank3_p1_address_enc3_22 ? memory_commands_blk40000135_c7_s0_bank3_addr : memory_commands_bank3_p1_address_bm81);
wire [11:0] memory_commands_bank3_p1_address_bm86 = (memory_commands_bank3_p1_address_enc4_27 ? memory_commands_bank3_p1_address_bm83 : memory_commands_bank3_p1_address_bm82);
wire [11:0] memory_commands_bank3_p1_address_bm87 = (memory_commands_bank3_p1_address_enc4_27 ? memory_commands_bank3_p1_address_bm85 : memory_commands_bank3_p1_address_bm84);
wire [11:0] memory_commands_bank3_p1_address_bm88 = (memory_commands_bank3_p1_address_enc5_32 ? memory_commands_bank3_p1_address_bm87 : memory_commands_bank3_p1_address_bm86);
wire [0:0] memory_commands_bank3_p1_en = ((((((((((((((((((((((((((((((((((((((((((((((((((((((((memory_commands_blk40000028_c0_s6_bank3_en | memory_commands_blk40000029_c0_s1_bank3_en) | memory_commands_blk40000030_c0_s3_bank3_en) | memory_commands_blk40000030_c1_s0_bank3_en) | memory_commands_blk40000036_c0_s2_bank3_en) | memory_commands_blk40000036_c1_s2_bank3_en) | memory_commands_blk40000037_c0_s1_bank3_en) | memory_commands_blk40000037_c1_s3_bank3_en) | memory_commands_blk40000038_c0_s3_bank3_en) | memory_commands_blk40000040_c0_s2_bank3_en) | memory_commands_blk40000053_c0_s1_bank3_en) | memory_commands_blk40000055_c0_s2_bank3_en) | memory_commands_blk40000056_c0_s19_bank3_en) | memory_commands_blk40000066_c0_s0_bank3_en) | memory_commands_blk40000083_c0_s3_bank3_en) | memory_commands_blk40000083_c1_s3_bank3_en) | memory_commands_blk40000090_c0_s2_bank3_en) | memory_commands_blk40000090_c1_s2_bank3_en) | memory_commands_blk40000090_c2_s0_bank3_en) | memory_commands_blk40000090_c3_s0_bank3_en) | memory_commands_blk40000090_c4_s0_bank3_en) | memory_commands_blk40000090_c5_s0_bank3_en) | memory_commands_blk40000090_c6_s0_bank3_en) | memory_commands_blk40000090_c7_s0_bank3_en) | memory_commands_blk40000094_c0_s2_bank3_en) | memory_commands_blk40000094_c1_s2_bank3_en) | memory_commands_blk40000119_c0_s6_bank3_en) | memory_commands_blk40000122_c0_s3_bank3_en) | memory_commands_blk40000124_c0_s2_bank3_en) | memory_commands_blk40000124_c1_s2_bank3_en) | memory_commands_blk40000124_c2_s2_bank3_en) | memory_commands_blk40000124_c3_s4_bank3_en) | memory_commands_blk40000129_c0_s0_bank3_en) | memory_commands_blk40000132_c0_s9_bank3_en) | memory_commands_blk40000132_c1_s0_bank3_en) | memory_commands_blk40000132_c2_s0_bank3_en) | memory_commands_blk40000132_c3_s0_bank3_en) | memory_commands_blk40000132_c4_s0_bank3_en) | memory_commands_blk40000132_c5_s0_bank3_en) | memory_commands_blk40000132_c6_s0_bank3_en) | memory_commands_blk40000132_c7_s0_bank3_en) | memory_commands_blk40000133_c0_s2_bank3_en) | memory_commands_blk40000133_c1_s0_bank3_en) | memory_commands_blk40000133_c2_s0_bank3_en) | memory_commands_blk40000133_c3_s0_bank3_en) | memory_commands_blk40000133_c4_s0_bank3_en) | memory_commands_blk40000133_c5_s0_bank3_en) | memory_commands_blk40000133_c6_s0_bank3_en) | memory_commands_blk40000133_c7_s0_bank3_en) | memory_commands_blk40000135_c0_s2_bank3_en) | memory_commands_blk40000135_c1_s0_bank3_en) | memory_commands_blk40000135_c2_s0_bank3_en) | memory_commands_blk40000135_c3_s0_bank3_en) | memory_commands_blk40000135_c4_s0_bank3_en) | memory_commands_blk40000135_c5_s0_bank3_en) | memory_commands_blk40000135_c6_s0_bank3_en) | memory_commands_blk40000135_c7_s0_bank3_en);
wire [2:0] memory_commands_bank56_p1_address_0_value = (blk40000098_r0_live ? direct_out_b40000098_c0_s1_use_e0_exclude_c0_s1 : direct_out_b40000108_c0_s1_use_e0_exclude_c0_s1);
wire [0:0] memory_commands_bank56_p1_en = (memory_commands_blk40000098_c0_s3_bank56_en | memory_commands_blk40000108_c0_s3_bank56_en);
wire [2:0] memory_commands_bank95_p0_address_0_value = (blk40000097_r0_c0_active ? memory_commands_blk40000097_c0_s0_bank95_addr : memory_commands_blk40000097_c1_s0_bank95_addr);
wire [0:0] memory_commands_bank95_p0_address_0_valid = (blk40000097_r0_c0_active | blk40000097_r0_c1_active);
wire [2:0] memory_commands_bank95_p0_address_1_value = (blk40000097_r0_c2_active ? memory_commands_blk40000097_c2_s0_bank95_addr : memory_commands_blk40000097_c3_s0_bank95_addr);
wire [0:0] memory_commands_bank95_p0_address_1_valid = (blk40000097_r0_c2_active | blk40000097_r0_c3_active);
wire [2:0] memory_commands_bank95_p0_address_2_value = (blk40000097_r0_c4_active ? memory_commands_blk40000097_c4_s0_bank95_addr : memory_commands_blk40000097_c5_s0_bank95_addr);
wire [0:0] memory_commands_bank95_p0_address_2_valid = (blk40000097_r0_c4_active | blk40000097_r0_c5_active);
wire [2:0] memory_commands_bank95_p0_address_3_value = (blk40000097_r0_c6_active ? memory_commands_blk40000097_c6_s0_bank95_addr : memory_commands_blk40000097_c7_s0_bank95_addr);
wire [2:0] memory_commands_bank95_p0_address_4_value = (memory_commands_bank95_p0_address_0_valid ? memory_commands_bank95_p0_address_0_value : memory_commands_bank95_p0_address_1_value);
wire [0:0] memory_commands_bank95_p0_address_4_valid = (memory_commands_bank95_p0_address_0_valid | memory_commands_bank95_p0_address_1_valid);
wire [2:0] memory_commands_bank95_p0_address_5_value = (memory_commands_bank95_p0_address_2_valid ? memory_commands_bank95_p0_address_2_value : memory_commands_bank95_p0_address_3_value);
wire [2:0] memory_commands_bank95_p0_address_6_value = (memory_commands_bank95_p0_address_4_valid ? memory_commands_bank95_p0_address_4_value : memory_commands_bank95_p0_address_5_value);
wire [0:0] memory_commands_bank95_p0_data_enc0_0 = (|{blk40000097_r0_c1_active, blk40000097_r0_c3_active, blk40000097_r0_c5_active, blk40000097_r0_c7_active});
wire [0:0] memory_commands_bank95_p0_data_enc1_1 = (|{blk40000097_r0_c2_active, blk40000097_r0_c3_active, blk40000097_r0_c6_active, blk40000097_r0_c7_active});
wire [0:0] memory_commands_bank95_p0_data_enc2_2 = (|{blk40000097_r0_c4_active, blk40000097_r0_c5_active, blk40000097_r0_c6_active, blk40000097_r0_c7_active});
wire [31:0] memory_commands_bank95_p0_data_bm3 = (memory_commands_bank95_p0_data_enc0_0 ? arch_r5044 : blk40000097_write_1_0_5043_data);
wire [31:0] memory_commands_bank95_p0_data_bm4 = (memory_commands_bank95_p0_data_enc0_0 ? arch_r5046 : arch_r5045);
wire [31:0] memory_commands_bank95_p0_data_bm5 = (memory_commands_bank95_p0_data_enc0_0 ? arch_r5048 : arch_r5047);
wire [31:0] memory_commands_bank95_p0_data_bm6 = (memory_commands_bank95_p0_data_enc0_0 ? arch_r5042 : arch_r4382);
wire [31:0] memory_commands_bank95_p0_data_bm7 = (memory_commands_bank95_p0_data_enc1_1 ? memory_commands_bank95_p0_data_bm4 : memory_commands_bank95_p0_data_bm3);
wire [31:0] memory_commands_bank95_p0_data_bm8 = (memory_commands_bank95_p0_data_enc1_1 ? memory_commands_bank95_p0_data_bm6 : memory_commands_bank95_p0_data_bm5);
wire [31:0] memory_commands_bank95_p0_data_bm9 = (memory_commands_bank95_p0_data_enc2_2 ? memory_commands_bank95_p0_data_bm8 : memory_commands_bank95_p0_data_bm7);
wire [0:0] memory_commands_bank95_p0_en = (((((((memory_commands_blk40000097_c0_s0_bank95_en | memory_commands_blk40000097_c1_s0_bank95_en) | memory_commands_blk40000097_c2_s0_bank95_en) | memory_commands_blk40000097_c3_s0_bank95_en) | memory_commands_blk40000097_c4_s0_bank95_en) | memory_commands_blk40000097_c5_s0_bank95_en) | memory_commands_blk40000097_c6_s0_bank95_en) | memory_commands_blk40000097_c7_s0_bank95_en);
wire [2:0] memory_commands_bank96_p0_address_0_value = (blk40000107_r0_c0_active ? memory_commands_blk40000107_c0_s0_bank96_addr : memory_commands_blk40000107_c1_s0_bank96_addr);
wire [0:0] memory_commands_bank96_p0_address_0_valid = (blk40000107_r0_c0_active | blk40000107_r0_c1_active);
wire [2:0] memory_commands_bank96_p0_address_1_value = (blk40000107_r0_c2_active ? memory_commands_blk40000107_c2_s0_bank96_addr : memory_commands_blk40000107_c3_s0_bank96_addr);
wire [0:0] memory_commands_bank96_p0_address_1_valid = (blk40000107_r0_c2_active | blk40000107_r0_c3_active);
wire [2:0] memory_commands_bank96_p0_address_2_value = (blk40000107_r0_c4_active ? memory_commands_blk40000107_c4_s0_bank96_addr : memory_commands_blk40000107_c5_s0_bank96_addr);
wire [0:0] memory_commands_bank96_p0_address_2_valid = (blk40000107_r0_c4_active | blk40000107_r0_c5_active);
wire [2:0] memory_commands_bank96_p0_address_3_value = (blk40000107_r0_c6_active ? memory_commands_blk40000107_c6_s0_bank96_addr : memory_commands_blk40000107_c7_s0_bank96_addr);
wire [2:0] memory_commands_bank96_p0_address_4_value = (memory_commands_bank96_p0_address_0_valid ? memory_commands_bank96_p0_address_0_value : memory_commands_bank96_p0_address_1_value);
wire [0:0] memory_commands_bank96_p0_address_4_valid = (memory_commands_bank96_p0_address_0_valid | memory_commands_bank96_p0_address_1_valid);
wire [2:0] memory_commands_bank96_p0_address_5_value = (memory_commands_bank96_p0_address_2_valid ? memory_commands_bank96_p0_address_2_value : memory_commands_bank96_p0_address_3_value);
wire [2:0] memory_commands_bank96_p0_address_6_value = (memory_commands_bank96_p0_address_4_valid ? memory_commands_bank96_p0_address_4_value : memory_commands_bank96_p0_address_5_value);
wire [0:0] memory_commands_bank96_p0_data_enc0_0 = (|{blk40000107_r0_c1_active, blk40000107_r0_c3_active, blk40000107_r0_c5_active, blk40000107_r0_c7_active});
wire [0:0] memory_commands_bank96_p0_data_enc1_1 = (|{blk40000107_r0_c2_active, blk40000107_r0_c3_active, blk40000107_r0_c6_active, blk40000107_r0_c7_active});
wire [0:0] memory_commands_bank96_p0_data_enc2_2 = (|{blk40000107_r0_c4_active, blk40000107_r0_c5_active, blk40000107_r0_c6_active, blk40000107_r0_c7_active});
wire [31:0] memory_commands_bank96_p0_data_bm3 = (memory_commands_bank96_p0_data_enc0_0 ? arch_r5078 : blk40000107_write_1_0_5077_data);
wire [31:0] memory_commands_bank96_p0_data_bm4 = (memory_commands_bank96_p0_data_enc0_0 ? arch_r5080 : arch_r5079);
wire [31:0] memory_commands_bank96_p0_data_bm5 = (memory_commands_bank96_p0_data_enc0_0 ? arch_r5082 : arch_r5081);
wire [31:0] memory_commands_bank96_p0_data_bm6 = (memory_commands_bank96_p0_data_enc0_0 ? arch_r5076 : arch_r4417);
wire [31:0] memory_commands_bank96_p0_data_bm7 = (memory_commands_bank96_p0_data_enc1_1 ? memory_commands_bank96_p0_data_bm4 : memory_commands_bank96_p0_data_bm3);
wire [31:0] memory_commands_bank96_p0_data_bm8 = (memory_commands_bank96_p0_data_enc1_1 ? memory_commands_bank96_p0_data_bm6 : memory_commands_bank96_p0_data_bm5);
wire [31:0] memory_commands_bank96_p0_data_bm9 = (memory_commands_bank96_p0_data_enc2_2 ? memory_commands_bank96_p0_data_bm8 : memory_commands_bank96_p0_data_bm7);
wire [0:0] memory_commands_bank96_p0_en = (((((((memory_commands_blk40000107_c0_s0_bank96_en | memory_commands_blk40000107_c1_s0_bank96_en) | memory_commands_blk40000107_c2_s0_bank96_en) | memory_commands_blk40000107_c3_s0_bank96_en) | memory_commands_blk40000107_c4_s0_bank96_en) | memory_commands_blk40000107_c5_s0_bank96_en) | memory_commands_blk40000107_c6_s0_bank96_en) | memory_commands_blk40000107_c7_s0_bank96_en);
wire [6:0] memory_commands_bank97_p0_address_0_value = (blk40000052_r0_live ? arch_r4239 : arch_r4362);
wire [0:0] memory_commands_bank97_p0_address_0_valid = (blk40000052_r0_live | blk40000093_r0_live);
wire [6:0] memory_commands_bank97_p0_address_1_value = (memory_commands_bank97_p0_address_0_valid ? memory_commands_bank97_p0_address_0_value : bank97_reset_p0_addr);
wire [0:0] memory_commands_bank97_p0_data_0_value = (blk40000052_r0_live ? mem_store_b40000052_c0_s0_wdata : mem_store_b40000093_c0_s0_wdata);
wire [0:0] memory_commands_bank97_p0_data_0_valid = (blk40000052_r0_live | blk40000093_r0_live);
wire [0:0] memory_commands_bank97_p0_data_1_value = (memory_commands_bank97_p0_data_0_valid ? memory_commands_bank97_p0_data_0_value : 1'd0);
wire [0:0] memory_commands_bank97_p0_en = ((memory_commands_blk40000052_c0_s0_bank97_en | memory_commands_blk40000093_c0_s0_bank97_en) | bank97_reset_p0_en);
assign bank_3_p0_en = memory_commands_bank3_p0_en;
assign bank_3_p0_addr = memory_commands_bank3_p0_address_bm21;
assign bank_3_p0_wdata = memory_commands_bank3_p0_data_bm21;
assign bank_3_p1_en = memory_commands_bank3_p1_en;
assign bank_3_p1_addr = memory_commands_bank3_p1_address_bm88;
assign bank_56_p1_en = memory_commands_bank56_p1_en;
assign bank_56_p1_addr = memory_commands_bank56_p1_address_0_value;
assign bank_95_p0_en = memory_commands_bank95_p0_en;
assign bank_95_p0_addr = memory_commands_bank95_p0_address_6_value;
assign bank_95_p0_wdata = memory_commands_bank95_p0_data_bm9;
assign bank_95_p1_en = memory_commands_blk40000098_c0_s2_bank95_en;
assign bank_96_p0_en = memory_commands_bank96_p0_en;
assign bank_96_p0_addr = memory_commands_bank96_p0_address_6_value;
assign bank_96_p0_wdata = memory_commands_bank96_p0_data_bm9;
assign bank_96_p1_en = memory_commands_blk40000108_c0_s2_bank96_en;
assign bank_97_p0_en = memory_commands_bank97_p0_en;
assign bank_97_p0_addr = memory_commands_bank97_p0_address_1_value;
assign bank_97_p0_wdata = memory_commands_bank97_p0_data_1_value;
assign bank_97_p1_en = memory_commands_blk40000096_c0_s8_bank97_en;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
wire bank_3_p1_command_conflict_n0 = ((((((((((blk40000028_r0_live) && (blk40000028_commit[0])) && ((((12'd2186) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000029_r0_live) && (blk40000029_commit[0])) && ((((direct_out_b40000029_c0_s0_use_e0_exclude_c0_s0) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000030_r0_live) && (blk40000030_commit[0])) && ((((direct_out_b40000030_c0_s2_use_e0_exclude_c0_s2) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000030_r0_live) && (blk40000030_commit[1])) && ((((lreg_b40000030_c0_s1_1) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk40000036_r0_live) && (blk40000036_commit[0])) && ((((direct_out_b40000036_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000036_r0_live) && (blk40000036_commit[1])) && ((((lreg_b40000036_c0_s3_3) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000037_r0_live) && (blk40000037_commit[0])) && ((((direct_out_b40000037_c0_s0_use_e0_exclude_c0_s0) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000037_r0_live) && (blk40000037_commit[1])) && ((((lreg_b40000037_c0_s2_2) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((((((((blk40000038_r0_live) && (blk40000038_commit[0])) && ((((direct_out_b40000038_c0_s2_use_e0_exclude_c0_s2) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000040_r0_live) && (blk40000040_commit[0])) && ((((direct_out_b40000040_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000053_r0_live) && (blk40000053_commit[0])) && ((((direct_out_b40000053_c0_s0_use_e0_exclude_c0_s0) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000055_r0_live) && (blk40000055_commit[0])) && ((((arch_r5207) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk40000056_r0_live) && (blk40000056_commit[0])) && ((((12'd2186) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000066_r0_live) && (blk40000066_commit[0])) && ((((12'd2186) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000083_r0_live) && (blk40000083_commit[0])) && ((((direct_out_b40000083_c0_s2_use_e0_exclude_c0_s2) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000083_r0_live) && (blk40000083_commit[1])) && ((((12'd2186) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))));
wire bank_3_p1_command_conflict_n1 = ((((((((((blk40000090_r0_live) && (blk40000090_commit[0])) && ((((direct_out_b40000090_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000090_r0_live) && (blk40000090_commit[1])) && ((((lreg_b40000090_c0_s4_4) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000090_r0_live) && (blk40000090_commit[2])) && ((((lreg_b40000090_c0_s10_10) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000090_r0_live) && (blk40000090_commit[3])) && ((((lreg_b40000090_c0_s11_11) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk40000090_r0_live) && (blk40000090_commit[4])) && ((((lreg_b40000090_c0_s12_12) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000090_r0_live) && (blk40000090_commit[5])) && ((((lreg_b40000090_c0_s13_13) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000090_r0_live) && (blk40000090_commit[6])) && ((((lreg_b40000090_c0_s14_14) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000090_r0_live) && (blk40000090_commit[7])) && ((((lreg_b40000090_c0_s5_5) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((((((((blk40000094_r0_live) && (blk40000094_commit[0])) && ((((direct_out_b40000094_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000094_r0_live) && (blk40000094_commit[1])) && ((((lreg_b40000094_c0_s5_5) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000119_r0_live) && (blk40000119_commit[0])) && ((((12'd2186) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000122_r0_live) && (blk40000122_commit[0])) && ((((direct_out_b40000122_c0_s2_use_e0_exclude_c0_s2) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk40000124_r0_live) && (blk40000124_commit[0])) && ((((direct_out_b40000124_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000124_r0_live) && (blk40000124_commit[1])) && ((((lreg_b40000124_c0_s4_4) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000124_r0_live) && (blk40000124_commit[2])) && ((((lreg_b40000124_c0_s5_5) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000124_r0_live) && (blk40000124_commit[3])) && ((((lreg_b40000124_c0_s7_7) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))));
wire bank_3_p1_command_conflict_n2 = ((((((((((blk40000129_r0_live) && (blk40000129_commit[0])) && ((((arch_r5206) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000132_r0_live) && (blk40000132_commit[0])) && ((((direct_out_b40000132_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000132_r0_live) && (blk40000132_commit[1])) && ((((lreg_b40000132_c0_s2_2) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000132_r0_live) && (blk40000132_commit[2])) && ((((lreg_b40000132_c0_s3_3) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk40000132_r0_live) && (blk40000132_commit[3])) && ((((lreg_b40000132_c0_s4_4) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000132_r0_live) && (blk40000132_commit[4])) && ((((lreg_b40000132_c0_s5_5) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000132_r0_live) && (blk40000132_commit[5])) && ((((lreg_b40000132_c0_s6_6) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000132_r0_live) && (blk40000132_commit[6])) && ((((lreg_b40000132_c0_s7_7) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((((((((blk40000132_r0_live) && (blk40000132_commit[7])) && ((((lreg_b40000132_c0_s8_8) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000133_r0_live) && (blk40000133_commit[0])) && ((((direct_out_b40000133_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000133_r0_live) && (blk40000133_commit[1])) && ((((lreg_b40000133_c0_s3_3) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000133_r0_live) && (blk40000133_commit[2])) && ((((lreg_b40000133_c0_s4_4) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk40000133_r0_live) && (blk40000133_commit[3])) && ((((lreg_b40000133_c0_s5_5) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000133_r0_live) && (blk40000133_commit[4])) && ((((lreg_b40000133_c0_s6_6) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000133_r0_live) && (blk40000133_commit[5])) && ((((lreg_b40000133_c0_s7_7) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000133_r0_live) && (blk40000133_commit[6])) && ((((lreg_b40000133_c0_s8_8) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))));
wire bank_3_p1_command_conflict_n3 = ((((((((((blk40000133_r0_live) && (blk40000133_commit[7])) && ((((lreg_b40000133_c0_s9_9) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000135_r0_live) && (blk40000135_commit[0])) && ((((direct_out_b40000135_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000135_r0_live) && (blk40000135_commit[1])) && ((((lreg_b40000135_c0_s3_3) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000135_r0_live) && (blk40000135_commit[2])) && ((((lreg_b40000135_c0_s4_4) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk40000135_r0_live) && (blk40000135_commit[3])) && ((((lreg_b40000135_c0_s5_5) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000135_r0_live) && (blk40000135_commit[4])) && ((((lreg_b40000135_c0_s6_6) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk40000135_r0_live) && (blk40000135_commit[5])) && ((((lreg_b40000135_c0_s7_7) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000135_r0_live) && (blk40000135_commit[6])) && ((((lreg_b40000135_c0_s8_8) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((blk40000135_r0_live) && (blk40000135_commit[7])) && ((((lreg_b40000135_c0_s9_9) & 12'hfff) !== bank_3_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))));
always @(posedge clk) begin
    if (rst_n && (((((((((memory_commands_blk40000001_c0_s2_bank3_en) && (((direct_out_b40000001_c0_s1_use_e0_exclude_c0_s1) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((32'd0) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000002_c0_s8_bank3_en) && (((memory_commands_blk40000002_c0_s8_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((32'd1) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk40000056_c0_s18_bank3_en) && (((memory_commands_blk40000056_c0_s18_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((store_b56_c0_s18_payload_use_e0) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000056_c1_s0_bank3_en) && (((memory_commands_blk40000056_c1_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((arch_r4684) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk40000056_c2_s0_bank3_en) && (((memory_commands_blk40000056_c2_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((arch_r4685) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000056_c3_s0_bank3_en) && (((memory_commands_blk40000056_c3_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((arch_r4686) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk40000056_c4_s0_bank3_en) && (((memory_commands_blk40000056_c4_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((arch_r4687) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000056_c5_s0_bank3_en) && (((memory_commands_blk40000056_c5_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((arch_r4688) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))))))))) | ((((((((memory_commands_blk40000056_c6_s0_bank3_en) && (((memory_commands_blk40000056_c6_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((arch_r4689) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000056_c7_s0_bank3_en) && (((memory_commands_blk40000056_c7_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((arch_r4690) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk40000056_c8_s0_bank3_en) && (((memory_commands_blk40000056_c8_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((store_b56_c8_s0_payload_use_e8) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000056_c9_s0_bank3_en) && (((memory_commands_blk40000056_c9_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((store_b56_c9_s0_payload_use_e9) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk40000066_c2_s0_bank3_en) && (((memory_commands_blk40000066_c2_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((store_b66_c2_s0_payload_use_e2) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000095_c0_s18_bank3_en) && (((memory_commands_blk40000095_c0_s18_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((32'd0) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk40000130_c0_s0_bank3_en) && (((memory_commands_blk40000130_c0_s0_bank3_addr) !== bank_3_p0_addr) || ((1'b1) !== memory_commands_bank3_p0_en) || ((1'b1) && (((32'd0) !== bank_3_p0_wdata) || ((1'd1) !== 1'd1)))))))))))
        $fatal(1, "local-memory bank 3 port 0 received conflicting scheduled commands");
    if (rst_n && ((((bank_3_p1_command_conflict_n0) | (bank_3_p1_command_conflict_n1))) | (((bank_3_p1_command_conflict_n2) | (bank_3_p1_command_conflict_n3)))))
        $fatal(1, "local-memory bank 3 port 1 received conflicting scheduled commands");
    if (rst_n && ((((blk40000098_r0_live) && (blk40000098_commit[0])) && ((((direct_out_b40000098_c0_s1_use_e0_exclude_c0_s1) & 3'h7) !== bank_56_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk40000108_r0_live) && (blk40000108_commit[0])) && ((((direct_out_b40000108_c0_s1_use_e0_exclude_c0_s1) & 3'h7) !== bank_56_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0)))))))
        $fatal(1, "local-memory bank 56 port 1 received conflicting scheduled commands");
    if (rst_n && (((((((memory_commands_blk40000097_c0_s0_bank95_en) && (((memory_commands_blk40000097_c0_s0_bank95_addr) !== bank_95_p0_addr) || ((1'b1) !== memory_commands_bank95_p0_en) || ((1'b1) && (((blk40000097_write_1_0_5043_data) !== bank_95_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000097_c1_s0_bank95_en) && (((memory_commands_blk40000097_c1_s0_bank95_addr) !== bank_95_p0_addr) || ((1'b1) !== memory_commands_bank95_p0_en) || ((1'b1) && (((arch_r5044) !== bank_95_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk40000097_c2_s0_bank95_en) && (((memory_commands_blk40000097_c2_s0_bank95_addr) !== bank_95_p0_addr) || ((1'b1) !== memory_commands_bank95_p0_en) || ((1'b1) && (((arch_r5045) !== bank_95_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000097_c3_s0_bank95_en) && (((memory_commands_blk40000097_c3_s0_bank95_addr) !== bank_95_p0_addr) || ((1'b1) !== memory_commands_bank95_p0_en) || ((1'b1) && (((arch_r5046) !== bank_95_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk40000097_c4_s0_bank95_en) && (((memory_commands_blk40000097_c4_s0_bank95_addr) !== bank_95_p0_addr) || ((1'b1) !== memory_commands_bank95_p0_en) || ((1'b1) && (((arch_r5047) !== bank_95_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000097_c5_s0_bank95_en) && (((memory_commands_blk40000097_c5_s0_bank95_addr) !== bank_95_p0_addr) || ((1'b1) !== memory_commands_bank95_p0_en) || ((1'b1) && (((arch_r5048) !== bank_95_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk40000097_c6_s0_bank95_en) && (((memory_commands_blk40000097_c6_s0_bank95_addr) !== bank_95_p0_addr) || ((1'b1) !== memory_commands_bank95_p0_en) || ((1'b1) && (((arch_r4382) !== bank_95_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000097_c7_s0_bank95_en) && (((memory_commands_blk40000097_c7_s0_bank95_addr) !== bank_95_p0_addr) || ((1'b1) !== memory_commands_bank95_p0_en) || ((1'b1) && (((arch_r5042) !== bank_95_p0_wdata) || ((1'd1) !== 1'd1)))))))))))
        $fatal(1, "local-memory bank 95 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((memory_commands_blk40000107_c0_s0_bank96_en) && (((memory_commands_blk40000107_c0_s0_bank96_addr) !== bank_96_p0_addr) || ((1'b1) !== memory_commands_bank96_p0_en) || ((1'b1) && (((blk40000107_write_1_0_5077_data) !== bank_96_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000107_c1_s0_bank96_en) && (((memory_commands_blk40000107_c1_s0_bank96_addr) !== bank_96_p0_addr) || ((1'b1) !== memory_commands_bank96_p0_en) || ((1'b1) && (((arch_r5078) !== bank_96_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk40000107_c2_s0_bank96_en) && (((memory_commands_blk40000107_c2_s0_bank96_addr) !== bank_96_p0_addr) || ((1'b1) !== memory_commands_bank96_p0_en) || ((1'b1) && (((arch_r5079) !== bank_96_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000107_c3_s0_bank96_en) && (((memory_commands_blk40000107_c3_s0_bank96_addr) !== bank_96_p0_addr) || ((1'b1) !== memory_commands_bank96_p0_en) || ((1'b1) && (((arch_r5080) !== bank_96_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk40000107_c4_s0_bank96_en) && (((memory_commands_blk40000107_c4_s0_bank96_addr) !== bank_96_p0_addr) || ((1'b1) !== memory_commands_bank96_p0_en) || ((1'b1) && (((arch_r5081) !== bank_96_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000107_c5_s0_bank96_en) && (((memory_commands_blk40000107_c5_s0_bank96_addr) !== bank_96_p0_addr) || ((1'b1) !== memory_commands_bank96_p0_en) || ((1'b1) && (((arch_r5082) !== bank_96_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk40000107_c6_s0_bank96_en) && (((memory_commands_blk40000107_c6_s0_bank96_addr) !== bank_96_p0_addr) || ((1'b1) !== memory_commands_bank96_p0_en) || ((1'b1) && (((arch_r4417) !== bank_96_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk40000107_c7_s0_bank96_en) && (((memory_commands_blk40000107_c7_s0_bank96_addr) !== bank_96_p0_addr) || ((1'b1) !== memory_commands_bank96_p0_en) || ((1'b1) && (((arch_r5076) !== bank_96_p0_wdata) || ((1'd1) !== 1'd1)))))))))))
        $fatal(1, "local-memory bank 96 port 0 received conflicting scheduled commands");
    if (rst_n && (((((bank97_reset_p0_en) && (((bank97_reset_p0_addr) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((1'd0) !== bank_97_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk40000052_c0_s0_bank97_en) && (((arch_r4239) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((mem_store_b40000052_c0_s0_wdata) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk40000093_c0_s0_bank97_en) && (((arch_r4362) !== bank_97_p0_addr) || ((1'b1) !== memory_commands_bank97_p0_en) || ((1'b1) && (((mem_store_b40000093_c0_s0_wdata) !== bank_97_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 97 port 0 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000003_commit[0])) begin
    if (siderix_input_1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_1, $signed(in_param_1), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_1, $signed(in_param_1), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000003_commit[0])) begin
    if (siderix_input_2 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_2, $unsigned(in_param_2), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_2, $unsigned(in_param_2), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000003_commit[0])) begin
    if (siderix_input_3 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_3, $unsigned(in_param_3), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_3, $unsigned(in_param_3), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000004_commit[0])) begin
    if (siderix_stream_merge_applied == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_merge_applied, $unsigned((|stream_pin_endpoint9_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_merge_applied, $unsigned((|stream_pin_endpoint9_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000015_commit[0])) begin
    if (siderix_stream_config == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned((|endpoint0_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned((|endpoint0_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000068_commit[0])) begin
    if (siderix_stream_capture_config == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture_config, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture_config, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000071_commit[0])) begin
    if (siderix_stream_prach_capture_config == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_prach_capture_config, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_prach_capture_config, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000074_commit[0])) begin
    if (siderix_stream_symbols == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_symbols, $unsigned((|endpoint4_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_symbols, $unsigned((|endpoint4_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000076_commit[0])) begin
    if (siderix_stream_prach_symbols == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_prach_symbols, $unsigned((|endpoint7_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_prach_symbols, $unsigned((|endpoint7_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000076_commit[0])) begin
    if (siderix_stream_work == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_work, $unsigned(stream_pin_endpoint8_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_work, $unsigned(stream_pin_endpoint8_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000077_commit[0])) begin
    if (siderix_stream_work == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_work, $unsigned(stream_pin_endpoint8_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_work, $unsigned(stream_pin_endpoint8_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000087_commit[0])) begin
    if (siderix_stream_prach_capture_descriptors == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_prach_capture_descriptors, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_prach_capture_descriptors, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk40000089_commit[0])) begin
    if (siderix_stream_capture_descriptors == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture_descriptors, $unsigned(stream_pin_endpoint3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture_descriptors, $unsigned(stream_pin_endpoint3_offer_credit), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk40000001_r0_live && blk40000001_r0_take_0);
wire arch_r4098_c0_we = (blk40000002_r0_live && blk40000002_commit[0]);
wire arch_r4099_c0_we = (blk40000002_r0_live && blk40000002_commit[0]);
wire arch_r4100_c0_we = (blk40000002_r0_live && blk40000002_commit[0]);
wire arch_r4101_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || blk40000106_r0_live) || blk40000116_r0_live);
reg [31:0] arch_wd_r4101_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4101_c0 = (initial_r4101_read);
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4101_c0 = (arch_r4407);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4101_c0 = (arch_r4442);
        default: arch_wd_r4101_c0 = 'bx;
    endcase
end
wire arch_r4102_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || blk40000106_r0_live) || blk40000116_r0_live);
reg [31:0] arch_wd_r4102_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4102_c0 = (initial_r4102_read);
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4102_c0 = (arch_r4408);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4102_c0 = (arch_r4443);
        default: arch_wd_r4102_c0 = 'bx;
    endcase
end
wire arch_r4103_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || blk40000106_r0_live) || blk40000116_r0_live);
reg [31:0] arch_wd_r4103_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4103_c0 = (initial_r4103_read);
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4103_c0 = (arch_r4409);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4103_c0 = (arch_r4444);
        default: arch_wd_r4103_c0 = 'bx;
    endcase
end
wire arch_r4104_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || blk40000106_r0_live) || blk40000116_r0_live);
reg [31:0] arch_wd_r4104_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4104_c0 = (initial_r4104_read);
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4104_c0 = (arch_r4410);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4104_c0 = (arch_r4445);
        default: arch_wd_r4104_c0 = 'bx;
    endcase
end
wire arch_r4105_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || blk40000106_r0_live) || blk40000116_r0_live);
reg [31:0] arch_wd_r4105_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4105_c0 = (initial_r4105_read);
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4105_c0 = (arch_r4411);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4105_c0 = (arch_r4446);
        default: arch_wd_r4105_c0 = 'bx;
    endcase
end
wire arch_r4106_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || blk40000106_r0_live) || blk40000116_r0_live);
reg [31:0] arch_wd_r4106_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4106_c0 = (initial_r4106_read);
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4106_c0 = (arch_r4412);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4106_c0 = (arch_r4447);
        default: arch_wd_r4106_c0 = 'bx;
    endcase
end
wire arch_r4107_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4107_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4107_c0 = (initial_r4107_read);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4107_c0 = (arch_r4284);
        default: arch_wd_r4107_c0 = 'bx;
    endcase
end
wire arch_r4108_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4108_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4108_c0 = (initial_r4108_read);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4108_c0 = (arch_r4285);
        default: arch_wd_r4108_c0 = 'bx;
    endcase
end
wire arch_r4109_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4109_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4109_c0 = (initial_r4109_read);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4109_c0 = (arch_r4286);
        default: arch_wd_r4109_c0 = 'bx;
    endcase
end
wire arch_r4110_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4110_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4110_c0 = (initial_r4110_read);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4110_c0 = (arch_r4287);
        default: arch_wd_r4110_c0 = 'bx;
    endcase
end
wire arch_r4111_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4111_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4111_c0 = (initial_r4111_read);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4111_c0 = (arch_r4288);
        default: arch_wd_r4111_c0 = 'bx;
    endcase
end
wire arch_r4112_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4112_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4112_c0 = (initial_r4112_read);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4112_c0 = (arch_r4289);
        default: arch_wd_r4112_c0 = 'bx;
    endcase
end
wire arch_r4113_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4113_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4113_c0 = (initial_r4113_read);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4113_c0 = (arch_r4290);
        default: arch_wd_r4113_c0 = 'bx;
    endcase
end
wire arch_r4114_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4114_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4114_c0 = (initial_r4114_read);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4114_c0 = (arch_r4291);
        default: arch_wd_r4114_c0 = 'bx;
    endcase
end
wire arch_r4115_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4115_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4115_c0 = (arch_r4174);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4115_c0 = (arch_r4294);
        default: arch_wd_r4115_c0 = 'bx;
    endcase
end
wire arch_r4116_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4116_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4116_c0 = (arch_r4173);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4116_c0 = (arch_r4295);
        default: arch_wd_r4116_c0 = 'bx;
    endcase
end
wire arch_r4117_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4117_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4117_c0 = (arch_r4172);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4117_c0 = (arch_r4296);
        default: arch_wd_r4117_c0 = 'bx;
    endcase
end
wire arch_r4118_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4118_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4118_c0 = (arch_r4171);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4118_c0 = (arch_r4297);
        default: arch_wd_r4118_c0 = 'bx;
    endcase
end
wire arch_r4119_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [6:0] arch_wd_r4119_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit))): arch_wd_r4119_c0 = (initial_r4119_read);
        ((blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4119_c0 = (arch_r4270);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4119_c0 = (arch_r4293);
        default: arch_wd_r4119_c0 = 'bx;
    endcase
end
wire arch_r4120_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [6:0] arch_wd_r4120_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit))): arch_wd_r4120_c0 = (initial_r4120_read);
        ((blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4120_c0 = (arch_r4269);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4120_c0 = (arch_r4292);
        default: arch_wd_r4120_c0 = 'bx;
    endcase
end
wire arch_r4121_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4121_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4121_c0 = (arch_r4170);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4121_c0 = (arch_r4298);
        default: arch_wd_r4121_c0 = 'bx;
    endcase
end
wire arch_r4122_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || blk40000106_r0_live) || blk40000116_r0_live);
reg [31:0] arch_wd_r4122_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4122_c0 = (initial_r4122_read);
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4122_c0 = (arch_r4413);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4122_c0 = (arch_r4448);
        default: arch_wd_r4122_c0 = 'bx;
    endcase
end
wire arch_r4123_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4123_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4123_c0 = (arch_r4169);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4123_c0 = (arch_r4299);
        default: arch_wd_r4123_c0 = 'bx;
    endcase
end
wire arch_r4124_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000120_r0_live && blk40000120_r0_take_1)) || (blk40000121_r0_live && blk40000121_r0_c0_commit)) || (blk40000131_r0_live && blk40000131_r0_c0_commit)) || (blk40000136_r0_live && blk40000136_r0_c0_commit)) || ((blk40000082_r0_live && blk40000082_r0_take_0) || (blk40000082_r0_live && blk40000082_r0_take_1))) || (blk40000082_r0_live && blk40000082_r0_take_2));
reg [31:0] arch_wd_r4124_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000120_r0_live && (blk40000120_r0_take_1)) || (blk40000121_r0_live && (blk40000121_r0_c0_commit)) || (blk40000131_r0_live && (blk40000131_r0_c0_commit)) || (blk40000136_r0_live && (blk40000136_r0_c0_commit))): arch_wd_r4124_c0 = (initial_r4124_read);
        ((blk40000082_r0_live && (blk40000082_r0_take_0)) || (blk40000082_r0_live && (blk40000082_r0_take_1))): arch_wd_r4124_c0 = (initial_r4359_read);
        ((blk40000082_r0_live && (blk40000082_r0_take_2))): arch_wd_r4124_c0 = (arch_r4349);
        default: arch_wd_r4124_c0 = 'bx;
    endcase
end
wire arch_r4125_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000120_r0_live && blk40000120_r0_take_1)) || (blk40000121_r0_live && blk40000121_r0_c0_commit)) || (blk40000131_r0_live && blk40000131_r0_c0_commit)) || (blk40000136_r0_live && blk40000136_r0_c0_commit)) || ((blk40000082_r0_live && blk40000082_r0_take_0) || (blk40000082_r0_live && blk40000082_r0_take_1))) || (blk40000082_r0_live && blk40000082_r0_take_2));
reg [6:0] arch_wd_r4125_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000120_r0_live && (blk40000120_r0_take_1)) || (blk40000121_r0_live && (blk40000121_r0_c0_commit)) || (blk40000131_r0_live && (blk40000131_r0_c0_commit)) || (blk40000136_r0_live && (blk40000136_r0_c0_commit))): arch_wd_r4125_c0 = (initial_r4125_read);
        ((blk40000082_r0_live && (blk40000082_r0_take_0)) || (blk40000082_r0_live && (blk40000082_r0_take_1))): arch_wd_r4125_c0 = (initial_r4358_read);
        ((blk40000082_r0_live && (blk40000082_r0_take_2))): arch_wd_r4125_c0 = (arch_r4350);
        default: arch_wd_r4125_c0 = 'bx;
    endcase
end
wire arch_r4126_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || blk40000106_r0_live) || blk40000116_r0_live);
reg [31:0] arch_wd_r4126_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4126_c0 = (initial_r4126_read);
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4126_c0 = (arch_r4414);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4126_c0 = (arch_r4449);
        default: arch_wd_r4126_c0 = 'bx;
    endcase
end
wire arch_r4127_c0_we = (((((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || (blk40000120_r0_live && blk40000120_r0_take_1)) || (blk40000121_r0_live && blk40000121_r0_c0_commit)) || (blk40000136_r0_live && blk40000136_r0_c0_commit)) || (blk40000131_r0_live && blk40000131_r0_c0_commit));
reg [6:0] arch_wd_r4127_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live)) || (blk40000120_r0_live && (blk40000120_r0_take_1)) || (blk40000121_r0_live && (blk40000121_r0_c0_commit)) || (blk40000136_r0_live && (blk40000136_r0_c0_commit))): arch_wd_r4127_c0 = (initial_r4127_read);
        ((blk40000131_r0_live && (blk40000131_r0_c0_commit))): arch_wd_r4127_c0 = (arch_r4473);
        default: arch_wd_r4127_c0 = 'bx;
    endcase
end
wire arch_r4128_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || blk40000106_r0_live) || blk40000116_r0_live);
reg [31:0] arch_wd_r4128_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4128_c0 = (initial_r4128_read);
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4128_c0 = (arch_r4415);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4128_c0 = (arch_r4450);
        default: arch_wd_r4128_c0 = 'bx;
    endcase
end
wire arch_wd_r4129_c0 = arch_r4584;
wire arch_r4130_c0_we = (((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || (blk40000077_r0_live && blk40000077_r0_take_0)) || (blk40000079_r0_live && blk40000079_commit[0]));
reg arch_wd_r4130_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4130_c0 = (initial_r4130_read);
        ((blk40000077_r0_live && (blk40000077_r0_take_0))): arch_wd_r4130_c0 = (1'd1);
        ((blk40000079_r0_live && (blk40000079_commit[0]))): arch_wd_r4130_c0 = (direct_out_b40000079_c0_s4_use_e0_exclude_c0_s4);
        default: arch_wd_r4130_c0 = 'bx;
    endcase
end
wire arch_r4131_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg arch_wd_r4131_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4131_c0 = (initial_r4131_read);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4131_c0 = (arch_r4306);
        default: arch_wd_r4131_c0 = 'bx;
    endcase
end
wire arch_r4132_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg arch_wd_r4132_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4132_c0 = (initial_r4132_read);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4132_c0 = (arch_r4307);
        default: arch_wd_r4132_c0 = 'bx;
    endcase
end
wire arch_r4133_c0_we = ((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit))) || (blk40000120_r0_live && blk40000120_r0_take_1)) || (blk40000136_r0_live && blk40000136_r0_c0_commit));
reg [1:0] arch_wd_r4133_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4133_c0 = (arch_r4168);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4133_c0 = (arch_r4300);
        ((blk40000120_r0_live && (blk40000120_r0_take_1))): arch_wd_r4133_c0 = (direct_out_b40000120_c0_s0_use_e0_exclude_c0_s0);
        ((blk40000136_r0_live && (blk40000136_r0_c0_commit))): arch_wd_r4133_c0 = (2'd3);
        default: arch_wd_r4133_c0 = 'bx;
    endcase
end
wire arch_r4134_c0_we = (((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || ((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0))) || (blk40000072_r0_live && blk40000072_r0_c0_commit));
reg [1:0] arch_wd_r4134_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4134_c0 = (arch_r4167);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0))): arch_wd_r4134_c0 = (arch_r4309);
        ((blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4134_c0 = (direct_out_b40000072_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4134_c0 = 'bx;
    endcase
end
wire arch_r4135_c0_we = (((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit))) || ((blk40000082_r0_live && blk40000082_r0_take_1) || (blk40000087_r0_live && blk40000087_r0_take_1))) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live);
reg arch_wd_r4135_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4135_c0 = (arch_r4166);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4135_c0 = (arch_r4302);
        ((blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1))): arch_wd_r4135_c0 = (1'd1);
        ((blk40000089_r0_live && (blk40000089_r0_take_0))): arch_wd_r4135_c0 = (1'd1);
        ((blk40000093_r0_live && (blk40000093_r0_live))): arch_wd_r4135_c0 = (1'd1);
        default: arch_wd_r4135_c0 = 'bx;
    endcase
end
wire arch_r4136_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [9:0] arch_wd_r4136_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4136_c0 = (arch_r4165);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4136_c0 = (arch_r4303);
        default: arch_wd_r4136_c0 = 'bx;
    endcase
end
wire arch_r4137_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4137_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4137_c0 = (arch_r4164);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4137_c0 = (arch_r4304);
        default: arch_wd_r4137_c0 = 'bx;
    endcase
end
wire arch_r4138_c0_we = ((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000063_r0_live && blk40000063_r0_take_2)) || (((blk40000070_r0_live && blk40000070_r0_take_0) || (blk40000071_r0_live && blk40000071_r0_take_0)) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg [31:0] arch_wd_r4138_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4138_c0 = (arch_r4163);
        ((blk40000070_r0_live && (blk40000070_r0_take_0)) || (blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4138_c0 = (arch_r4305);
        default: arch_wd_r4138_c0 = 'bx;
    endcase
end
wire arch_r4139_c0_we = (((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (((((((((blk40000078_r0_live && blk40000078_r0_take_1) || (blk40000082_r0_live && blk40000082_r0_take_1)) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0)) || blk40000093_r0_live) || (blk40000120_r0_live && blk40000120_r0_take_1)) || (blk40000121_r0_live && blk40000121_r0_c0_commit)) || (blk40000131_r0_live && blk40000131_r0_c0_commit)) || (blk40000136_r0_live && blk40000136_r0_c0_commit)));
reg arch_wd_r4139_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit))): arch_wd_r4139_c0 = (1'd0);
        ((blk40000023_r0_live && (blk40000023_r0_c0_commit))): arch_wd_r4139_c0 = (1'd0);
        ((blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000082_r0_live && (blk40000082_r0_take_1)) || (blk40000087_r0_live && (blk40000087_r0_take_1)) || (blk40000089_r0_live && (blk40000089_r0_take_0)) || (blk40000093_r0_live && (blk40000093_r0_live)) || (blk40000120_r0_live && (blk40000120_r0_take_1)) || (blk40000121_r0_live && (blk40000121_r0_c0_commit)) || (blk40000131_r0_live && (blk40000131_r0_c0_commit)) || (blk40000136_r0_live && (blk40000136_r0_c0_commit))): arch_wd_r4139_c0 = (arch_r4321);
        default: arch_wd_r4139_c0 = 'bx;
    endcase
end
wire arch_r4140_c0_we = (blk40000003_r0_live && blk40000003_commit[0]);
wire arch_r4141_c0_we = (blk40000003_r0_live && blk40000003_commit[0]);
wire arch_r4142_c0_we = (blk40000003_r0_live && blk40000003_commit[0]);
wire arch_r4153_c0_we = ((((blk40000006_r0_live && blk40000006_r0_take_2) || blk40000010_r0_live) || blk40000011_r0_live) || (blk40000009_r0_live && blk40000009_commit[0]));
reg [31:0] arch_wd_r4153_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000006_r0_live && (blk40000006_r0_take_2)) || (blk40000010_r0_live && (blk40000010_r0_live)) || (blk40000011_r0_live && (blk40000011_r0_live))): arch_wd_r4153_c0 = (initial_r4115_read);
        ((blk40000009_r0_live && (blk40000009_commit[0]))): arch_wd_r4153_c0 = (direct_out_b40000009_c0_s14_use_e0_exclude_c0_s14);
        default: arch_wd_r4153_c0 = 'bx;
    endcase
end
wire arch_r4154_c0_we = ((((blk40000006_r0_live && blk40000006_r0_take_2) || blk40000010_r0_live) || blk40000011_r0_live) || (blk40000009_r0_live && blk40000009_commit[0]));
reg [31:0] arch_wd_r4154_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000006_r0_live && (blk40000006_r0_take_2)) || (blk40000010_r0_live && (blk40000010_r0_live)) || (blk40000011_r0_live && (blk40000011_r0_live))): arch_wd_r4154_c0 = (initial_r4116_read);
        ((blk40000009_r0_live && (blk40000009_commit[0]))): arch_wd_r4154_c0 = (direct_out_b40000009_c0_s15_use_e0_exclude_c0_s15);
        default: arch_wd_r4154_c0 = 'bx;
    endcase
end
wire arch_r4155_c0_we = ((((blk40000006_r0_live && blk40000006_r0_take_2) || blk40000010_r0_live) || blk40000011_r0_live) || (blk40000009_r0_live && blk40000009_commit[0]));
reg [31:0] arch_wd_r4155_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000006_r0_live && (blk40000006_r0_take_2)) || (blk40000010_r0_live && (blk40000010_r0_live)) || (blk40000011_r0_live && (blk40000011_r0_live))): arch_wd_r4155_c0 = (initial_r4117_read);
        ((blk40000009_r0_live && (blk40000009_commit[0]))): arch_wd_r4155_c0 = (direct_out_b40000009_c0_s16_use_e0_exclude_c0_s16);
        default: arch_wd_r4155_c0 = 'bx;
    endcase
end
wire arch_r4156_c0_we = ((((blk40000006_r0_live && blk40000006_r0_take_2) || blk40000010_r0_live) || blk40000011_r0_live) || (blk40000009_r0_live && blk40000009_commit[0]));
reg [31:0] arch_wd_r4156_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000006_r0_live && (blk40000006_r0_take_2)) || (blk40000010_r0_live && (blk40000010_r0_live)) || (blk40000011_r0_live && (blk40000011_r0_live))): arch_wd_r4156_c0 = (initial_r4118_read);
        ((blk40000009_r0_live && (blk40000009_commit[0]))): arch_wd_r4156_c0 = (direct_out_b40000009_c0_s17_use_e0_exclude_c0_s17);
        default: arch_wd_r4156_c0 = 'bx;
    endcase
end
wire arch_r4157_c0_we = ((((blk40000006_r0_live && blk40000006_r0_take_2) || blk40000010_r0_live) || blk40000011_r0_live) || (blk40000009_r0_live && blk40000009_commit[0]));
reg [31:0] arch_wd_r4157_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000006_r0_live && (blk40000006_r0_take_2)) || (blk40000010_r0_live && (blk40000010_r0_live)) || (blk40000011_r0_live && (blk40000011_r0_live))): arch_wd_r4157_c0 = (initial_r4121_read);
        ((blk40000009_r0_live && (blk40000009_commit[0]))): arch_wd_r4157_c0 = (direct_out_b40000009_c0_s18_use_e0_exclude_c0_s18);
        default: arch_wd_r4157_c0 = 'bx;
    endcase
end
wire arch_r4158_c0_we = ((((blk40000006_r0_live && blk40000006_r0_take_2) || blk40000010_r0_live) || blk40000011_r0_live) || (blk40000009_r0_live && blk40000009_commit[0]));
reg [31:0] arch_wd_r4158_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000006_r0_live && (blk40000006_r0_take_2)) || (blk40000010_r0_live && (blk40000010_r0_live)) || (blk40000011_r0_live && (blk40000011_r0_live))): arch_wd_r4158_c0 = (initial_r4123_read);
        ((blk40000009_r0_live && (blk40000009_commit[0]))): arch_wd_r4158_c0 = (direct_out_b40000009_c0_s19_use_e0_exclude_c0_s19);
        default: arch_wd_r4158_c0 = 'bx;
    endcase
end
wire arch_r4159_c0_we = (((((blk40000006_r0_live && blk40000006_r0_take_2) || (blk40000009_r0_live && blk40000009_r0_take_0)) || blk40000010_r0_live) || (blk40000012_r0_live && blk40000012_r0_c0_commit)) || blk40000011_r0_live);
reg arch_wd_r4159_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000006_r0_live && (blk40000006_r0_take_2)) || (blk40000009_r0_live && (blk40000009_r0_take_0)) || (blk40000010_r0_live && (blk40000010_r0_live)) || (blk40000012_r0_live && (blk40000012_r0_c0_commit))): arch_wd_r4159_c0 = (initial_r4135_read);
        ((blk40000011_r0_live && (blk40000011_r0_live))): arch_wd_r4159_c0 = (direct_out_b40000011_c0_s1_use_e0_exclude_c0_s1);
        default: arch_wd_r4159_c0 = 'bx;
    endcase
end
wire arch_r4160_c0_we = ((((blk40000006_r0_live && blk40000006_r0_take_2) || blk40000010_r0_live) || blk40000011_r0_live) || (blk40000009_r0_live && blk40000009_commit[0]));
reg [9:0] arch_wd_r4160_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000006_r0_live && (blk40000006_r0_take_2)) || (blk40000010_r0_live && (blk40000010_r0_live)) || (blk40000011_r0_live && (blk40000011_r0_live))): arch_wd_r4160_c0 = (initial_r4136_read);
        ((blk40000009_r0_live && (blk40000009_commit[0]))): arch_wd_r4160_c0 = (direct_out_b40000009_c0_s13_use_e0_exclude_c0_s13);
        default: arch_wd_r4160_c0 = 'bx;
    endcase
end
wire arch_r4161_c0_we = (((((blk40000006_r0_live && blk40000006_r0_take_2) || (blk40000009_r0_live && blk40000009_r0_take_0)) || blk40000011_r0_live) || (blk40000012_r0_live && blk40000012_r0_c0_commit)) || blk40000010_r0_live);
reg [31:0] arch_wd_r4161_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000006_r0_live && (blk40000006_r0_take_2)) || (blk40000009_r0_live && (blk40000009_r0_take_0)) || (blk40000011_r0_live && (blk40000011_r0_live)) || (blk40000012_r0_live && (blk40000012_r0_c0_commit))): arch_wd_r4161_c0 = (initial_r4137_read);
        ((blk40000010_r0_live && (blk40000010_r0_live))): arch_wd_r4161_c0 = (direct_out_b40000010_c0_s7_use_e0_exclude_c0_s7);
        default: arch_wd_r4161_c0 = 'bx;
    endcase
end
wire arch_r4162_c0_we = (((((blk40000006_r0_live && blk40000006_r0_take_2) || (blk40000009_r0_live && blk40000009_r0_take_0)) || blk40000011_r0_live) || (blk40000012_r0_live && blk40000012_r0_c0_commit)) || blk40000010_r0_live);
reg [31:0] arch_wd_r4162_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000006_r0_live && (blk40000006_r0_take_2)) || (blk40000009_r0_live && (blk40000009_r0_take_0)) || (blk40000011_r0_live && (blk40000011_r0_live)) || (blk40000012_r0_live && (blk40000012_r0_c0_commit))): arch_wd_r4162_c0 = (initial_r4138_read);
        ((blk40000010_r0_live && (blk40000010_r0_live))): arch_wd_r4162_c0 = (direct_out_b40000010_c0_s8_use_e0_exclude_c0_s8);
        default: arch_wd_r4162_c0 = 'bx;
    endcase
end
wire arch_r4163_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || ((blk40000013_r0_live && blk40000013_r0_take_0) || (blk40000014_r0_live && blk40000014_r0_c0_commit)));
reg [31:0] arch_wd_r4163_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4163_c0 = (initial_r4138_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0)) || (blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4163_c0 = (arch_r4162);
        default: arch_wd_r4163_c0 = 'bx;
    endcase
end
wire arch_r4164_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || ((blk40000013_r0_live && blk40000013_r0_take_0) || (blk40000014_r0_live && blk40000014_r0_c0_commit)));
reg [31:0] arch_wd_r4164_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4164_c0 = (initial_r4137_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0)) || (blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4164_c0 = (arch_r4161);
        default: arch_wd_r4164_c0 = 'bx;
    endcase
end
wire arch_r4165_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || ((blk40000013_r0_live && blk40000013_r0_take_0) || (blk40000014_r0_live && blk40000014_r0_c0_commit)));
reg [9:0] arch_wd_r4165_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4165_c0 = (initial_r4136_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0)) || (blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4165_c0 = (arch_r4160);
        default: arch_wd_r4165_c0 = 'bx;
    endcase
end
wire arch_r4166_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || ((blk40000013_r0_live && blk40000013_r0_take_0) || (blk40000014_r0_live && blk40000014_r0_c0_commit)));
reg arch_wd_r4166_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4166_c0 = (initial_r4135_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0)) || (blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4166_c0 = (arch_r4159);
        default: arch_wd_r4166_c0 = 'bx;
    endcase
end
wire arch_r4167_c0_we = ((((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || (blk40000013_r0_live && blk40000013_r0_take_0)) || (blk40000014_r0_live && blk40000014_r0_c0_commit));
reg [1:0] arch_wd_r4167_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4167_c0 = (initial_r4134_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0))): arch_wd_r4167_c0 = (2'd0);
        ((blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4167_c0 = (2'd0);
        default: arch_wd_r4167_c0 = 'bx;
    endcase
end
wire arch_r4168_c0_we = ((((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || (blk40000013_r0_live && blk40000013_r0_take_0)) || (blk40000014_r0_live && blk40000014_r0_c0_commit));
reg [1:0] arch_wd_r4168_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4168_c0 = (initial_r4133_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0))): arch_wd_r4168_c0 = (2'd0);
        ((blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4168_c0 = (2'd0);
        default: arch_wd_r4168_c0 = 'bx;
    endcase
end
wire arch_r4169_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || ((blk40000013_r0_live && blk40000013_r0_take_0) || (blk40000014_r0_live && blk40000014_r0_c0_commit)));
reg [31:0] arch_wd_r4169_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4169_c0 = (initial_r4123_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0)) || (blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4169_c0 = (arch_r4158);
        default: arch_wd_r4169_c0 = 'bx;
    endcase
end
wire arch_r4170_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || ((blk40000013_r0_live && blk40000013_r0_take_0) || (blk40000014_r0_live && blk40000014_r0_c0_commit)));
reg [31:0] arch_wd_r4170_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4170_c0 = (initial_r4121_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0)) || (blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4170_c0 = (arch_r4157);
        default: arch_wd_r4170_c0 = 'bx;
    endcase
end
wire arch_r4171_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || ((blk40000013_r0_live && blk40000013_r0_take_0) || (blk40000014_r0_live && blk40000014_r0_c0_commit)));
reg [31:0] arch_wd_r4171_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4171_c0 = (initial_r4118_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0)) || (blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4171_c0 = (arch_r4156);
        default: arch_wd_r4171_c0 = 'bx;
    endcase
end
wire arch_r4172_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || ((blk40000013_r0_live && blk40000013_r0_take_0) || (blk40000014_r0_live && blk40000014_r0_c0_commit)));
reg [31:0] arch_wd_r4172_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4172_c0 = (initial_r4117_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0)) || (blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4172_c0 = (arch_r4155);
        default: arch_wd_r4172_c0 = 'bx;
    endcase
end
wire arch_r4173_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || ((blk40000013_r0_live && blk40000013_r0_take_0) || (blk40000014_r0_live && blk40000014_r0_c0_commit)));
reg [31:0] arch_wd_r4173_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4173_c0 = (initial_r4116_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0)) || (blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4173_c0 = (arch_r4154);
        default: arch_wd_r4173_c0 = 'bx;
    endcase
end
wire arch_r4174_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_1) || (blk40000004_r0_live && blk40000004_r0_take_1)) || ((blk40000013_r0_live && blk40000013_r0_take_0) || (blk40000014_r0_live && blk40000014_r0_c0_commit)));
reg [31:0] arch_wd_r4174_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_1)) || (blk40000004_r0_live && (blk40000004_r0_take_1))): arch_wd_r4174_c0 = (initial_r4115_read);
        ((blk40000013_r0_live && (blk40000013_r0_take_0)) || (blk40000014_r0_live && (blk40000014_r0_c0_commit))): arch_wd_r4174_c0 = (arch_r4153);
        default: arch_wd_r4174_c0 = 'bx;
    endcase
end
wire arch_r4184_c0_we = (blk40000022_r0_live && blk40000022_commit[0]);
wire arch_r4185_c0_we = (blk40000022_r0_live && blk40000022_commit[0]);
wire arch_r4186_c0_we = (blk40000022_r0_live && blk40000022_commit[0]);
wire arch_r4187_c0_we = (blk40000022_r0_live && blk40000022_commit[0]);
wire arch_r4188_c0_we = (blk40000022_r0_live && blk40000022_commit[0]);
wire arch_r4196_c0_we = (blk40000027_r0_live && blk40000027_commit[2]);
wire arch_r4197_c0_we = (blk40000028_r0_live && blk40000028_commit[0]);
wire arch_r4198_c0_we = (blk40000028_r0_live && blk40000028_commit[0]);
wire arch_r4199_c0_we = (blk40000028_r0_live && blk40000028_commit[1]);
wire [31:0] arch_wd_r4199_c0 = bank_3_p1_rdata;
wire arch_r4201_c0_we = (blk40000028_r0_live && blk40000028_commit[0]);
wire arch_r4203_c0_we = (blk40000029_r0_live && blk40000029_commit[0]);
wire arch_r4204_c0_we = ((blk40000030_r0_live && blk40000030_r0_take_0) || blk40000031_r0_live);
reg [6:0] arch_wd_r4204_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4204_c0 = (initial_r4204_read);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4204_c0 = (arch_r4212);
        default: arch_wd_r4204_c0 = 'bx;
    endcase
end
wire arch_r4205_c0_we = ((blk40000030_r0_live && blk40000030_r0_take_0) || blk40000031_r0_live);
reg arch_wd_r4205_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4205_c0 = (initial_r4205_read);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4205_c0 = (arch_r4211);
        default: arch_wd_r4205_c0 = 'bx;
    endcase
end
wire arch_r4206_c0_we = ((blk40000030_r0_live && blk40000030_r0_take_0) || blk40000031_r0_live);
reg [6:0] arch_wd_r4206_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4206_c0 = (arch_r4210);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4206_c0 = (initial_r4206_read);
        default: arch_wd_r4206_c0 = 'bx;
    endcase
end
wire arch_r4207_c0_we = ((blk40000030_r0_live && blk40000030_r0_take_0) || blk40000031_r0_live);
reg arch_wd_r4207_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4207_c0 = (1'd1);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4207_c0 = (initial_r4207_read);
        default: arch_wd_r4207_c0 = 'bx;
    endcase
end
wire arch_r4208_c0_we = ((blk40000028_r0_live && blk40000028_commit[0]) || blk40000050_r0_live);
reg [13:0] arch_wd_r4208_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000028_r0_live && (blk40000028_commit[0]))): arch_wd_r4208_c0 = (direct_out_b40000028_c0_s3_use_e0_exclude_c0_s3);
        ((blk40000050_r0_live && (blk40000050_r0_live))): arch_wd_r4208_c0 = (direct_out_b40000050_c0_s1_use_e0_exclude_c0_s1);
        default: arch_wd_r4208_c0 = 'bx;
    endcase
end
wire arch_r4211_c0_we = ((blk40000029_r0_live && blk40000029_commit[0]) || (blk40000030_r0_live && blk40000030_r0_take_1));
reg arch_wd_r4211_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000029_r0_live && (blk40000029_commit[0]))): arch_wd_r4211_c0 = (1'd1);
        ((blk40000030_r0_live && (blk40000030_r0_take_1))): arch_wd_r4211_c0 = (initial_r4205_read);
        default: arch_wd_r4211_c0 = 'bx;
    endcase
end
wire arch_r4212_c0_we = ((blk40000029_r0_live && blk40000029_commit[0]) || (blk40000030_r0_live && blk40000030_r0_take_1));
reg [6:0] arch_wd_r4212_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000029_r0_live && (blk40000029_commit[0]))): arch_wd_r4212_c0 = (direct_out_b40000029_c0_s2_use_e0_exclude_c0_s2);
        ((blk40000030_r0_live && (blk40000030_r0_take_1))): arch_wd_r4212_c0 = (initial_r4204_read);
        default: arch_wd_r4212_c0 = 'bx;
    endcase
end
wire arch_r4223_c0_we = (blk40000037_r0_live && blk40000037_commit[1]);
wire arch_r4226_c0_we = (blk40000040_r0_live && blk40000040_commit[1]);
wire [31:0] arch_wd_r4226_c0 = bank_3_p1_rdata;
wire arch_r4235_c0_we = ((blk40000030_r0_live && blk40000030_r0_take_0) || blk40000031_r0_live);
reg arch_wd_r4235_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4235_c0 = (1'd1);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4235_c0 = (1'd0);
        default: arch_wd_r4235_c0 = 'bx;
    endcase
end
wire arch_r4236_c0_we = ((blk40000030_r0_live && blk40000030_r0_take_0) || blk40000031_r0_live);
reg [6:0] arch_wd_r4236_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4236_c0 = (initial_r4204_read);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4236_c0 = (7'd0);
        default: arch_wd_r4236_c0 = 'bx;
    endcase
end
wire arch_r4237_c0_we = ((blk40000030_r0_live && blk40000030_r0_take_0) || blk40000031_r0_live);
reg [6:0] arch_wd_r4237_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4237_c0 = (arch_r4210);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4237_c0 = (7'd0);
        default: arch_wd_r4237_c0 = 'bx;
    endcase
end
wire arch_r4238_c0_we = ((blk40000030_r0_live && blk40000030_r0_take_0) || blk40000031_r0_live);
reg arch_wd_r4238_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4238_c0 = (1'd0);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4238_c0 = (arch_r4211);
        default: arch_wd_r4238_c0 = 'bx;
    endcase
end
wire arch_r4241_c0_we = ((blk40000030_r0_live && blk40000030_r0_take_0) || blk40000031_r0_live);
reg arch_wd_r4241_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4241_c0 = (1'd0);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4241_c0 = (initial_r4207_read);
        default: arch_wd_r4241_c0 = 'bx;
    endcase
end
wire arch_r4257_c0_we = ((((blk40000027_r0_live && blk40000027_r0_take_0) || (blk40000030_r0_live && blk40000030_r0_take_0)) || blk40000031_r0_live) || (blk40000049_r0_live && blk40000049_r0_take_0));
reg [6:0] arch_wd_r4257_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000027_r0_live && (blk40000027_r0_take_0))): arch_wd_r4257_c0 = (initial_r4119_read);
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4257_c0 = (7'd0);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4257_c0 = (initial_r4206_read);
        ((blk40000049_r0_live && (blk40000049_r0_take_0))): arch_wd_r4257_c0 = (arch_r4237);
        default: arch_wd_r4257_c0 = 'bx;
    endcase
end
wire arch_r4258_c0_we = ((((blk40000027_r0_live && blk40000027_r0_take_0) || (blk40000030_r0_live && blk40000030_r0_take_0)) || blk40000031_r0_live) || (blk40000049_r0_live && blk40000049_r0_take_0));
reg [6:0] arch_wd_r4258_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000027_r0_live && (blk40000027_r0_take_0))): arch_wd_r4258_c0 = (initial_r4120_read);
        ((blk40000030_r0_live && (blk40000030_r0_take_0))): arch_wd_r4258_c0 = (7'd0);
        ((blk40000031_r0_live && (blk40000031_r0_live))): arch_wd_r4258_c0 = (arch_r4212);
        ((blk40000049_r0_live && (blk40000049_r0_take_0))): arch_wd_r4258_c0 = (arch_r4236);
        default: arch_wd_r4258_c0 = 'bx;
    endcase
end
wire arch_r4259_c0_we = ((((((blk40000027_r0_live && blk40000027_commit[0]) || ((blk40000036_r0_live && blk40000036_r0_take_0) || (blk40000037_r0_live && blk40000037_r0_take_0))) || blk40000039_r0_live) || (blk40000042_r0_live && blk40000042_r0_take_1)) || (blk40000045_r0_live && blk40000045_r0_take_0)) || (blk40000045_r0_live && blk40000045_r0_take_2));
reg [2:0] arch_wd_r4259_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000027_r0_live && (blk40000027_commit[0]))): arch_wd_r4259_c0 = (3'd5);
        ((blk40000036_r0_live && (blk40000036_r0_take_0)) || (blk40000037_r0_live && (blk40000037_r0_take_0))): arch_wd_r4259_c0 = (3'd5);
        ((blk40000039_r0_live && (blk40000039_r0_live))): arch_wd_r4259_c0 = (direct_out_b40000039_c0_s0_use_e0_exclude_c0_s0);
        ((blk40000042_r0_live && (blk40000042_r0_take_1))): arch_wd_r4259_c0 = (3'd4);
        ((blk40000045_r0_live && (blk40000045_r0_take_0))): arch_wd_r4259_c0 = (3'd4);
        ((blk40000045_r0_live && (blk40000045_r0_take_2))): arch_wd_r4259_c0 = (3'd6);
        default: arch_wd_r4259_c0 = 'bx;
    endcase
end
wire arch_r4262_c0_we = ((blk40000040_r0_live && blk40000040_commit[0]) || (blk40000043_r0_live && blk40000043_commit[0]));
reg [9:0] arch_wd_r4262_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000040_r0_live && (blk40000040_commit[0]))): arch_wd_r4262_c0 = (direct_out_b40000040_c0_s0_use_e0_exclude_c0_s0);
        ((blk40000043_r0_live && (blk40000043_commit[0]))): arch_wd_r4262_c0 = (direct_out_b40000043_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4262_c0 = 'bx;
    endcase
end
wire arch_r4263_c0_we = ((blk40000042_r0_live && blk40000042_r0_take_0) || blk40000052_r0_live);
reg [6:0] arch_wd_r4263_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000042_r0_live && (blk40000042_r0_take_0))): arch_wd_r4263_c0 = (arch_r4222);
        ((blk40000052_r0_live && (blk40000052_r0_live))): arch_wd_r4263_c0 = (arch_r4239);
        default: arch_wd_r4263_c0 = 'bx;
    endcase
end
wire arch_r4264_c0_we = (blk40000053_r0_live && blk40000053_commit[1]);
wire arch_r4267_c0_we = ((blk40000053_r0_live && blk40000053_r0_take_1) || (blk40000055_r0_live && blk40000055_r0_c1_active));
reg [31:0] arch_wd_r4267_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000053_r0_live && (blk40000053_r0_take_1))): arch_wd_r4267_c0 = (32'sd0);
        ((blk40000055_r0_live && (blk40000055_r0_c1_active))): arch_wd_r4267_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4267_c0 = 'bx;
    endcase
end
wire arch_r4268_c0_we = ((blk40000053_r0_live && blk40000053_r0_take_1) || (blk40000055_r0_live && blk40000055_commit[0]));
reg [12:0] arch_wd_r4268_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000053_r0_live && (blk40000053_r0_take_1))): arch_wd_r4268_c0 = (13'd8);
        ((blk40000055_r0_live && (blk40000055_commit[0]))): arch_wd_r4268_c0 = (direct_out_b40000055_c0_s1_use_e0_exclude_c0_s1);
        default: arch_wd_r4268_c0 = 'bx;
    endcase
end
wire arch_r4269_c0_we = (((blk40000015_r0_live && blk40000015_r0_take_0) || (blk40000060_r0_live && blk40000060_r0_c0_commit)) || ((blk40000051_r0_live && blk40000051_r0_c0_commit) || (blk40000056_r0_live && blk40000056_r0_c9_active)));
reg [6:0] arch_wd_r4269_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000015_r0_live && (blk40000015_r0_take_0)) || (blk40000060_r0_live && (blk40000060_r0_c0_commit))): arch_wd_r4269_c0 = (initial_r4120_read);
        ((blk40000051_r0_live && (blk40000051_r0_c0_commit)) || (blk40000056_r0_live && (blk40000056_r0_c9_active))): arch_wd_r4269_c0 = (arch_r4258);
        default: arch_wd_r4269_c0 = 'bx;
    endcase
end
wire arch_r4270_c0_we = (((blk40000015_r0_live && blk40000015_r0_take_0) || (blk40000060_r0_live && blk40000060_r0_c0_commit)) || ((blk40000051_r0_live && blk40000051_r0_c0_commit) || (blk40000056_r0_live && blk40000056_r0_c9_active)));
reg [6:0] arch_wd_r4270_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000015_r0_live && (blk40000015_r0_take_0)) || (blk40000060_r0_live && (blk40000060_r0_c0_commit))): arch_wd_r4270_c0 = (initial_r4119_read);
        ((blk40000051_r0_live && (blk40000051_r0_c0_commit)) || (blk40000056_r0_live && (blk40000056_r0_c9_active))): arch_wd_r4270_c0 = (arch_r4257);
        default: arch_wd_r4270_c0 = 'bx;
    endcase
end
wire arch_r4279_c0_we = ((((blk40000018_r0_live && blk40000018_r0_take_0) || (blk40000019_r0_live && blk40000019_r0_take_0)) || (blk40000062_r0_live && blk40000062_r0_take_1)) || (blk40000063_r0_live && blk40000063_r0_take_1));
reg [31:0] arch_wd_r4279_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000018_r0_live && (blk40000018_r0_take_0)) || (blk40000019_r0_live && (blk40000019_r0_take_0)) || (blk40000062_r0_live && (blk40000062_r0_take_1))): arch_wd_r4279_c0 = (arch_r4175);
        ((blk40000063_r0_live && (blk40000063_r0_take_1))): arch_wd_r4279_c0 = (32'sd8);
        default: arch_wd_r4279_c0 = 'bx;
    endcase
end
wire arch_r4280_c0_we = ((((blk40000018_r0_live && blk40000018_r0_take_0) || (blk40000019_r0_live && blk40000019_r0_take_0)) || (blk40000062_r0_live && blk40000062_r0_take_1)) || (blk40000063_r0_live && blk40000063_r0_take_1));
reg [6:0] arch_wd_r4280_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000018_r0_live && (blk40000018_r0_take_0)) || (blk40000019_r0_live && (blk40000019_r0_take_0)) || (blk40000062_r0_live && (blk40000062_r0_take_1))): arch_wd_r4280_c0 = (initial_r4120_read);
        ((blk40000063_r0_live && (blk40000063_r0_take_1))): arch_wd_r4280_c0 = (arch_r4269);
        default: arch_wd_r4280_c0 = 'bx;
    endcase
end
wire arch_r4281_c0_we = ((((blk40000018_r0_live && blk40000018_r0_take_0) || (blk40000019_r0_live && blk40000019_r0_take_0)) || (blk40000062_r0_live && blk40000062_r0_take_1)) || (blk40000063_r0_live && blk40000063_r0_take_1));
reg [6:0] arch_wd_r4281_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000018_r0_live && (blk40000018_r0_take_0)) || (blk40000019_r0_live && (blk40000019_r0_take_0)) || (blk40000062_r0_live && (blk40000062_r0_take_1))): arch_wd_r4281_c0 = (initial_r4119_read);
        ((blk40000063_r0_live && (blk40000063_r0_take_1))): arch_wd_r4281_c0 = (arch_r4270);
        default: arch_wd_r4281_c0 = 'bx;
    endcase
end
wire arch_r4282_c0_we = ((((blk40000018_r0_live && blk40000018_r0_take_0) || (blk40000019_r0_live && blk40000019_r0_take_0)) || (blk40000062_r0_live && blk40000062_r0_take_1)) || (blk40000063_r0_live && blk40000063_r0_take_1));
reg arch_wd_r4282_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000018_r0_live && (blk40000018_r0_take_0)) || (blk40000019_r0_live && (blk40000019_r0_take_0)) || (blk40000062_r0_live && (blk40000062_r0_take_1))): arch_wd_r4282_c0 = (initial_r4131_read);
        ((blk40000063_r0_live && (blk40000063_r0_take_1))): arch_wd_r4282_c0 = (1'd0);
        default: arch_wd_r4282_c0 = 'bx;
    endcase
end
wire arch_r4283_c0_we = ((((blk40000018_r0_live && blk40000018_r0_take_0) || (blk40000019_r0_live && blk40000019_r0_take_0)) || (blk40000062_r0_live && blk40000062_r0_take_1)) || (blk40000063_r0_live && blk40000063_r0_take_1));
reg arch_wd_r4283_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000018_r0_live && (blk40000018_r0_take_0))): arch_wd_r4283_c0 = (1'd1);
        ((blk40000019_r0_live && (blk40000019_r0_take_0))): arch_wd_r4283_c0 = (1'd1);
        ((blk40000062_r0_live && (blk40000062_r0_take_1))): arch_wd_r4283_c0 = (1'd1);
        ((blk40000063_r0_live && (blk40000063_r0_take_1))): arch_wd_r4283_c0 = (1'd0);
        default: arch_wd_r4283_c0 = 'bx;
    endcase
end
wire arch_r4291_c0_we = (((((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (blk40000062_r0_live && blk40000062_r0_take_0)) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active));
reg [31:0] arch_wd_r4291_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4291_c0 = (initial_r4114_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0))): arch_wd_r4291_c0 = (arch_r4175);
        ((blk40000063_r0_live && (blk40000063_r0_take_0))): arch_wd_r4291_c0 = (32'sd8);
        ((blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4291_c0 = (arch_r4279);
        default: arch_wd_r4291_c0 = 'bx;
    endcase
end
wire arch_r4292_c0_we = (((((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (blk40000062_r0_live && blk40000062_r0_take_0)) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active));
reg [6:0] arch_wd_r4292_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0)) || (blk40000062_r0_live && (blk40000062_r0_take_0))): arch_wd_r4292_c0 = (initial_r4120_read);
        ((blk40000063_r0_live && (blk40000063_r0_take_0))): arch_wd_r4292_c0 = (arch_r4269);
        ((blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4292_c0 = (arch_r4280);
        default: arch_wd_r4292_c0 = 'bx;
    endcase
end
wire arch_r4293_c0_we = (((((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (blk40000062_r0_live && blk40000062_r0_take_0)) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active));
reg [6:0] arch_wd_r4293_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0)) || (blk40000062_r0_live && (blk40000062_r0_take_0))): arch_wd_r4293_c0 = (initial_r4119_read);
        ((blk40000063_r0_live && (blk40000063_r0_take_0))): arch_wd_r4293_c0 = (arch_r4270);
        ((blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4293_c0 = (arch_r4281);
        default: arch_wd_r4293_c0 = 'bx;
    endcase
end
wire arch_r4294_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [31:0] arch_wd_r4294_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4294_c0 = (initial_r4115_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4294_c0 = (arch_r4174);
        default: arch_wd_r4294_c0 = 'bx;
    endcase
end
wire arch_r4295_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [31:0] arch_wd_r4295_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4295_c0 = (initial_r4116_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4295_c0 = (arch_r4173);
        default: arch_wd_r4295_c0 = 'bx;
    endcase
end
wire arch_r4296_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [31:0] arch_wd_r4296_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4296_c0 = (initial_r4117_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4296_c0 = (arch_r4172);
        default: arch_wd_r4296_c0 = 'bx;
    endcase
end
wire arch_r4297_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [31:0] arch_wd_r4297_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4297_c0 = (initial_r4118_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4297_c0 = (arch_r4171);
        default: arch_wd_r4297_c0 = 'bx;
    endcase
end
wire arch_r4298_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [31:0] arch_wd_r4298_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4298_c0 = (initial_r4121_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4298_c0 = (arch_r4170);
        default: arch_wd_r4298_c0 = 'bx;
    endcase
end
wire arch_r4299_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [31:0] arch_wd_r4299_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4299_c0 = (initial_r4123_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4299_c0 = (arch_r4169);
        default: arch_wd_r4299_c0 = 'bx;
    endcase
end
wire arch_r4300_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [1:0] arch_wd_r4300_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4300_c0 = (initial_r4133_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4300_c0 = (arch_r4168);
        default: arch_wd_r4300_c0 = 'bx;
    endcase
end
wire arch_r4301_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [1:0] arch_wd_r4301_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4301_c0 = (initial_r4134_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4301_c0 = (arch_r4167);
        default: arch_wd_r4301_c0 = 'bx;
    endcase
end
wire arch_r4302_c0_we = ((((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || ((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000066_r0_live && blk40000066_r0_c2_active))) || (blk40000063_r0_live && blk40000063_r0_take_0));
reg arch_wd_r4302_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4302_c0 = (initial_r4135_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4302_c0 = (arch_r4166);
        ((blk40000063_r0_live && (blk40000063_r0_take_0))): arch_wd_r4302_c0 = (1'd1);
        default: arch_wd_r4302_c0 = 'bx;
    endcase
end
wire arch_r4303_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [9:0] arch_wd_r4303_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4303_c0 = (initial_r4136_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4303_c0 = (arch_r4165);
        default: arch_wd_r4303_c0 = 'bx;
    endcase
end
wire arch_r4304_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [31:0] arch_wd_r4304_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4304_c0 = (initial_r4137_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4304_c0 = (arch_r4164);
        default: arch_wd_r4304_c0 = 'bx;
    endcase
end
wire arch_r4305_c0_we = (((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (((blk40000062_r0_live && blk40000062_r0_take_0) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active)));
reg [31:0] arch_wd_r4305_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4305_c0 = (initial_r4138_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0)) || (blk40000063_r0_live && (blk40000063_r0_take_0)) || (blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4305_c0 = (arch_r4163);
        default: arch_wd_r4305_c0 = 'bx;
    endcase
end
wire arch_r4306_c0_we = (((((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (blk40000062_r0_live && blk40000062_r0_take_0)) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active));
reg arch_wd_r4306_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0)) || (blk40000062_r0_live && (blk40000062_r0_take_0))): arch_wd_r4306_c0 = (initial_r4131_read);
        ((blk40000063_r0_live && (blk40000063_r0_take_0))): arch_wd_r4306_c0 = (1'd1);
        ((blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4306_c0 = (arch_r4282);
        default: arch_wd_r4306_c0 = 'bx;
    endcase
end
wire arch_r4307_c0_we = (((((blk40000003_r0_live && blk40000003_r0_take_0) || (blk40000004_r0_live && blk40000004_r0_take_0)) || (blk40000062_r0_live && blk40000062_r0_take_0)) || (blk40000063_r0_live && blk40000063_r0_take_0)) || (blk40000066_r0_live && blk40000066_r0_c2_active));
reg arch_wd_r4307_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000003_r0_live && (blk40000003_r0_take_0)) || (blk40000004_r0_live && (blk40000004_r0_take_0))): arch_wd_r4307_c0 = (initial_r4132_read);
        ((blk40000062_r0_live && (blk40000062_r0_take_0))): arch_wd_r4307_c0 = (1'd1);
        ((blk40000063_r0_live && (blk40000063_r0_take_0))): arch_wd_r4307_c0 = (1'd0);
        ((blk40000066_r0_live && (blk40000066_r0_c2_active))): arch_wd_r4307_c0 = (arch_r4283);
        default: arch_wd_r4307_c0 = 'bx;
    endcase
end
wire arch_r4309_c0_we = (((blk40000067_r0_live && blk40000067_r0_take_0) || (blk40000068_r0_live && blk40000068_r0_take_0)) || (blk40000069_r0_live && blk40000069_r0_c0_commit));
reg [1:0] arch_wd_r4309_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000067_r0_live && (blk40000067_r0_take_0)) || (blk40000068_r0_live && (blk40000068_r0_take_0))): arch_wd_r4309_c0 = (arch_r4301);
        ((blk40000069_r0_live && (blk40000069_r0_c0_commit))): arch_wd_r4309_c0 = (direct_out_b40000069_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4309_c0 = 'bx;
    endcase
end
wire arch_r4319_c0_we = (((blk40000063_r0_live && blk40000063_r0_take_2) || (blk40000070_r0_live && blk40000070_r0_take_0)) || ((blk40000071_r0_live && blk40000071_r0_take_0) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg arch_wd_r4319_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4319_c0 = (1'd1);
        ((blk40000070_r0_live && (blk40000070_r0_take_0))): arch_wd_r4319_c0 = (1'd0);
        ((blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4319_c0 = (1'd0);
        default: arch_wd_r4319_c0 = 'bx;
    endcase
end
wire arch_r4321_c0_we = (((blk40000063_r0_live && blk40000063_r0_take_2) || (blk40000070_r0_live && blk40000070_r0_take_0)) || ((blk40000071_r0_live && blk40000071_r0_take_0) || (blk40000072_r0_live && blk40000072_r0_c0_commit)));
reg arch_wd_r4321_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000063_r0_live && (blk40000063_r0_take_2))): arch_wd_r4321_c0 = (1'd0);
        ((blk40000070_r0_live && (blk40000070_r0_take_0))): arch_wd_r4321_c0 = (1'd1);
        ((blk40000071_r0_live && (blk40000071_r0_take_0)) || (blk40000072_r0_live && (blk40000072_r0_c0_commit))): arch_wd_r4321_c0 = (1'd1);
        default: arch_wd_r4321_c0 = 'bx;
    endcase
end
wire arch_r4339_c0_we = ((blk40000073_r0_live && blk40000073_r0_take_0) || blk40000074_r0_live);
reg arch_wd_r4339_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000073_r0_live && (blk40000073_r0_take_0))): arch_wd_r4339_c0 = (1'd0);
        ((blk40000074_r0_live && (blk40000074_r0_live))): arch_wd_r4339_c0 = (endpoint4_valid);
        default: arch_wd_r4339_c0 = 'bx;
    endcase
end
wire arch_r4340_c0_we = (blk40000076_r0_live && blk40000076_commit[0]);
wire arch_r4342_c0_we = (blk40000080_r0_live && blk40000080_commit[0]);
wire arch_r4343_c0_we = (blk40000080_r0_live && blk40000080_commit[0]);
wire arch_r4344_c0_we = (blk40000080_r0_live && blk40000080_commit[0]);
wire arch_r4345_c0_we = (((blk40000083_r0_live && blk40000083_r0_take_0) || (blk40000095_r0_live && blk40000095_r0_c0_commit)) || blk40000096_r0_live);
reg arch_wd_r4345_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000083_r0_live && (blk40000083_r0_take_0)) || (blk40000095_r0_live && (blk40000095_r0_c0_commit))): arch_wd_r4345_c0 = (initial_r4357_read);
        ((blk40000096_r0_live && (blk40000096_r0_live))): arch_wd_r4345_c0 = (direct_out_b40000096_c0_s12_use_e0_exclude_c0_s12);
        default: arch_wd_r4345_c0 = 'bx;
    endcase
end
wire arch_r4346_c0_we = (((blk40000083_r0_live && blk40000083_r0_take_0) || (blk40000095_r0_live && blk40000095_r0_c0_commit)) || blk40000096_r0_live);
reg [6:0] arch_wd_r4346_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000083_r0_live && (blk40000083_r0_take_0)) || (blk40000095_r0_live && (blk40000095_r0_c0_commit))): arch_wd_r4346_c0 = (initial_r4358_read);
        ((blk40000096_r0_live && (blk40000096_r0_live))): arch_wd_r4346_c0 = (direct_out_b40000096_c0_s10_use_e0_exclude_c0_s10);
        default: arch_wd_r4346_c0 = 'bx;
    endcase
end
wire arch_r4347_c0_we = (((blk40000083_r0_live && blk40000083_r0_take_0) || (blk40000095_r0_live && blk40000095_r0_c0_commit)) || blk40000096_r0_live);
reg [31:0] arch_wd_r4347_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000083_r0_live && (blk40000083_r0_take_0)) || (blk40000095_r0_live && (blk40000095_r0_c0_commit))): arch_wd_r4347_c0 = (initial_r4359_read);
        ((blk40000096_r0_live && (blk40000096_r0_live))): arch_wd_r4347_c0 = (direct_out_b40000096_c0_s11_use_e0_exclude_c0_s11);
        default: arch_wd_r4347_c0 = 'bx;
    endcase
end
wire arch_r4348_c0_we = (((blk40000083_r0_live && blk40000083_commit[0]) || (blk40000095_r0_live && blk40000095_r0_c0_commit)) || blk40000096_r0_live);
reg arch_wd_r4348_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000083_r0_live && (blk40000083_commit[0]))): arch_wd_r4348_c0 = (1'd1);
        ((blk40000095_r0_live && (blk40000095_r0_c0_commit))): arch_wd_r4348_c0 = (1'd1);
        ((blk40000096_r0_live && (blk40000096_r0_live))): arch_wd_r4348_c0 = (direct_out_b40000096_c0_s9_use_e0_exclude_c0_s9);
        default: arch_wd_r4348_c0 = 'bx;
    endcase
end
wire arch_r4349_c0_we = (((blk40000083_r0_live && blk40000083_r0_take_0) || (blk40000095_r0_live && blk40000095_r0_c0_commit)) || blk40000096_r0_live);
reg [31:0] arch_wd_r4349_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000083_r0_live && (blk40000083_r0_take_0)) || (blk40000095_r0_live && (blk40000095_r0_c0_commit))): arch_wd_r4349_c0 = (32'sd0);
        ((blk40000096_r0_live && (blk40000096_r0_live))): arch_wd_r4349_c0 = (direct_out_b40000096_c0_s6_use_e0_exclude_c0_s6);
        default: arch_wd_r4349_c0 = 'bx;
    endcase
end
wire arch_r4350_c0_we = (((blk40000083_r0_live && blk40000083_r0_take_0) || (blk40000095_r0_live && blk40000095_r0_c0_commit)) || blk40000096_r0_live);
reg [6:0] arch_wd_r4350_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000083_r0_live && (blk40000083_r0_take_0)) || (blk40000095_r0_live && (blk40000095_r0_c0_commit))): arch_wd_r4350_c0 = (7'd0);
        ((blk40000096_r0_live && (blk40000096_r0_live))): arch_wd_r4350_c0 = (direct_out_b40000096_c0_s7_use_e0_exclude_c0_s7);
        default: arch_wd_r4350_c0 = 'bx;
    endcase
end
wire arch_r4355_c0_we = (blk40000081_r0_live && blk40000081_r0_take_0);
wire arch_r4356_c0_we = (blk40000081_r0_live && blk40000081_r0_take_0);
wire arch_r4357_c0_we = (blk40000081_r0_live && blk40000081_r0_take_0);
wire arch_wd_r4357_c0 = arch_r4345;
wire arch_r4358_c0_we = (blk40000081_r0_live && blk40000081_r0_take_0);
wire [6:0] arch_wd_r4358_c0 = arch_r4346;
wire arch_r4359_c0_we = (blk40000081_r0_live && blk40000081_r0_take_0);
wire [31:0] arch_wd_r4359_c0 = arch_r4347;
wire arch_r4360_c0_we = (blk40000081_r0_live && blk40000081_r0_take_0);
wire arch_r4363_c0_we = (blk40000090_r0_live && blk40000090_commit[1]);
wire [31:0] arch_wd_r4363_c0 = bank_3_p1_rdata;
wire arch_r4364_c0_we = (blk40000090_r0_live && blk40000090_commit[8]);
wire [31:0] arch_wd_r4364_c0 = bank_3_p1_rdata;
wire arch_r4365_c0_we = (blk40000090_r0_live && blk40000090_commit[8]);
wire arch_r4366_c0_we = (blk40000090_r0_live && blk40000090_commit[0]);
wire arch_r4367_c0_we = (blk40000090_r0_live && blk40000090_commit[2]);
wire [31:0] arch_wd_r4367_c0 = bank_3_p1_rdata;
wire arch_r4368_c0_we = (blk40000090_r0_live && blk40000090_commit[3]);
wire [31:0] arch_wd_r4368_c0 = bank_3_p1_rdata;
wire arch_r4369_c0_we = (blk40000090_r0_live && blk40000090_commit[4]);
wire [31:0] arch_wd_r4369_c0 = bank_3_p1_rdata;
wire arch_r4370_c0_we = (blk40000090_r0_live && blk40000090_commit[5]);
wire [31:0] arch_wd_r4370_c0 = bank_3_p1_rdata;
wire arch_r4371_c0_we = (blk40000090_r0_live && blk40000090_commit[6]);
wire [31:0] arch_wd_r4371_c0 = bank_3_p1_rdata;
wire arch_r4372_c0_we = (blk40000090_r0_live && blk40000090_commit[7]);
wire [31:0] arch_wd_r4372_c0 = bank_3_p1_rdata;
wire arch_r4373_c0_we = (blk40000094_r0_live && blk40000094_commit[0]);
wire arch_r4374_c0_we = (blk40000094_r0_live && blk40000094_commit[3]);
wire arch_r4400_c0_we = (blk40000098_r0_live && blk40000098_r0_take_0);
wire [4:0] arch_wd_r4400_c0 = direct_out_b40000098_c0_s0_use_e0_exclude_c0_s0[4:0];
wire arch_r4401_c0_we = (blk40000098_r0_live && blk40000098_commit[0]);
wire arch_r4407_c0_we = ((((blk40000099_r0_live && blk40000099_r0_take_0) || (blk40000101_r0_live && blk40000101_r0_take_0)) || blk40000104_r0_live) || (((blk40000099_r0_live && blk40000099_r0_take_1) || (blk40000101_r0_live && blk40000101_r0_take_2)) || (blk40000103_r0_live && blk40000103_r0_take_0)));
reg [31:0] arch_wd_r4407_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000099_r0_live && (blk40000099_r0_take_0)) || (blk40000101_r0_live && (blk40000101_r0_take_0)) || (blk40000104_r0_live && (blk40000104_r0_live))): arch_wd_r4407_c0 = (arch_r5043);
        ((blk40000099_r0_live && (blk40000099_r0_take_1)) || (blk40000101_r0_live && (blk40000101_r0_take_2)) || (blk40000103_r0_live && (blk40000103_r0_take_0))): arch_wd_r4407_c0 = (initial_r4101_read);
        default: arch_wd_r4407_c0 = 'bx;
    endcase
end
wire arch_r4416_c0_we = ((((blk40000099_r0_live && blk40000099_r0_take_0) || (((blk40000099_r0_live && blk40000099_r0_take_1) || (blk40000101_r0_live && blk40000101_r0_take_2)) || (blk40000103_r0_live && blk40000103_r0_take_0))) || (blk40000101_r0_live && blk40000101_r0_take_0)) || blk40000104_r0_live);
reg [1:0] arch_wd_r4416_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000099_r0_live && (blk40000099_r0_take_0))): arch_wd_r4416_c0 = (2'd1);
        ((blk40000099_r0_live && (blk40000099_r0_take_1)) || (blk40000101_r0_live && (blk40000101_r0_take_2)) || (blk40000103_r0_live && (blk40000103_r0_take_0))): arch_wd_r4416_c0 = (2'd2);
        ((blk40000101_r0_live && (blk40000101_r0_take_0))): arch_wd_r4416_c0 = (2'd1);
        ((blk40000104_r0_live && (blk40000104_r0_live))): arch_wd_r4416_c0 = (2'd0);
        default: arch_wd_r4416_c0 = 'bx;
    endcase
end
wire arch_r4435_c0_we = (blk40000108_r0_live && blk40000108_r0_take_0);
wire [4:0] arch_wd_r4435_c0 = direct_out_b40000108_c0_s0_use_e0_exclude_c0_s0[4:0];
wire arch_r4436_c0_we = (blk40000108_r0_live && blk40000108_commit[0]);
wire arch_r4442_c0_we = ((((blk40000109_r0_live && blk40000109_r0_take_0) || (blk40000111_r0_live && blk40000111_r0_take_0)) || blk40000114_r0_live) || (((blk40000109_r0_live && blk40000109_r0_take_1) || (blk40000111_r0_live && blk40000111_r0_take_2)) || (blk40000113_r0_live && blk40000113_r0_take_0)));
reg [31:0] arch_wd_r4442_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000109_r0_live && (blk40000109_r0_take_0)) || (blk40000111_r0_live && (blk40000111_r0_take_0)) || (blk40000114_r0_live && (blk40000114_r0_live))): arch_wd_r4442_c0 = (arch_r5077);
        ((blk40000109_r0_live && (blk40000109_r0_take_1)) || (blk40000111_r0_live && (blk40000111_r0_take_2)) || (blk40000113_r0_live && (blk40000113_r0_take_0))): arch_wd_r4442_c0 = (initial_r4101_read);
        default: arch_wd_r4442_c0 = 'bx;
    endcase
end
wire arch_r4451_c0_we = ((((blk40000109_r0_live && blk40000109_r0_take_0) || (((blk40000109_r0_live && blk40000109_r0_take_1) || (blk40000111_r0_live && blk40000111_r0_take_2)) || (blk40000113_r0_live && blk40000113_r0_take_0))) || (blk40000111_r0_live && blk40000111_r0_take_0)) || blk40000114_r0_live);
reg [1:0] arch_wd_r4451_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000109_r0_live && (blk40000109_r0_take_0))): arch_wd_r4451_c0 = (2'd1);
        ((blk40000109_r0_live && (blk40000109_r0_take_1)) || (blk40000111_r0_live && (blk40000111_r0_take_2)) || (blk40000113_r0_live && (blk40000113_r0_take_0))): arch_wd_r4451_c0 = (2'd2);
        ((blk40000111_r0_live && (blk40000111_r0_take_0))): arch_wd_r4451_c0 = (2'd1);
        ((blk40000114_r0_live && (blk40000114_r0_live))): arch_wd_r4451_c0 = (2'd0);
        default: arch_wd_r4451_c0 = 'bx;
    endcase
end
wire arch_r4459_c0_we = (blk40000106_r0_live || blk40000116_r0_live);
reg [1:0] arch_wd_r4459_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4459_c0 = (2'd1);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4459_c0 = (2'd2);
        default: arch_wd_r4459_c0 = 'bx;
    endcase
end
wire arch_r4463_c0_we = (blk40000106_r0_live || blk40000116_r0_live);
reg [1:0] arch_wd_r4463_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000106_r0_live && (blk40000106_r0_live))): arch_wd_r4463_c0 = (arch_r4416);
        ((blk40000116_r0_live && (blk40000116_r0_live))): arch_wd_r4463_c0 = (arch_r4451);
        default: arch_wd_r4463_c0 = 'bx;
    endcase
end
wire arch_r4464_c0_we = (blk40000119_r0_live && blk40000119_commit[0]);
wire arch_r4465_c0_we = (blk40000119_r0_live && blk40000119_commit[1]);
wire [31:0] arch_wd_r4465_c0 = bank_3_p1_rdata;
wire arch_r4466_c0_we = (blk40000119_r0_live && blk40000119_commit[0]);
wire arch_r4467_c0_we = (blk40000119_r0_live && blk40000119_commit[0]);
wire arch_r4469_c0_we = (blk40000126_r0_live && blk40000126_r0_take_0);
wire arch_r4470_c0_we = (blk40000126_r0_live && blk40000126_r0_take_0);
wire arch_r4471_c0_we = (blk40000126_r0_live && blk40000126_r0_take_0);
wire arch_r4472_c0_we = ((blk40000124_r0_live && blk40000124_r0_take_1) || (blk40000126_r0_live && blk40000126_r0_take_1));
reg arch_wd_r4472_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000124_r0_live && (blk40000124_r0_take_1))): arch_wd_r4472_c0 = (1'd1);
        ((blk40000126_r0_live && (blk40000126_r0_take_1))): arch_wd_r4472_c0 = (1'd0);
        default: arch_wd_r4472_c0 = 'bx;
    endcase
end
wire arch_r4473_c0_we = ((blk40000124_r0_live && blk40000124_r0_take_1) || (blk40000126_r0_live && blk40000126_r0_take_1));
reg [6:0] arch_wd_r4473_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000124_r0_live && (blk40000124_r0_take_1))): arch_wd_r4473_c0 = (initial_r4469_read);
        ((blk40000126_r0_live && (blk40000126_r0_take_1))): arch_wd_r4473_c0 = (initial_r4127_read);
        default: arch_wd_r4473_c0 = 'bx;
    endcase
end
wire arch_r4480_c0_we = (blk40000129_r0_live && blk40000129_commit[1]);
wire arch_r4481_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0)) || (blk40000133_r0_live && blk40000133_r0_take_1))) || (blk40000135_r0_live && blk40000135_r0_c8_active));
reg [31:0] arch_wd_r4481_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4481_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0)) || (blk40000133_r0_live && (blk40000133_r0_take_1))): arch_wd_r4481_c0 = (32'sd0);
        ((blk40000135_r0_live && (blk40000135_r0_c8_active))): arch_wd_r4481_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4481_c0 = 'bx;
    endcase
end
wire arch_r4482_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0)) || (blk40000133_r0_live && blk40000133_r0_take_1))) || (blk40000135_r0_live && blk40000135_commit[7]));
reg [31:0] arch_wd_r4482_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4482_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0)) || (blk40000133_r0_live && (blk40000133_r0_take_1))): arch_wd_r4482_c0 = (32'sd0);
        ((blk40000135_r0_live && (blk40000135_commit[7]))): arch_wd_r4482_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4482_c0 = 'bx;
    endcase
end
wire arch_r4483_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0)) || (blk40000133_r0_live && blk40000133_r0_take_1))) || (blk40000135_r0_live && blk40000135_commit[6]));
reg [31:0] arch_wd_r4483_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4483_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0)) || (blk40000133_r0_live && (blk40000133_r0_take_1))): arch_wd_r4483_c0 = (32'sd0);
        ((blk40000135_r0_live && (blk40000135_commit[6]))): arch_wd_r4483_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4483_c0 = 'bx;
    endcase
end
wire arch_r4484_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0)) || (blk40000133_r0_live && blk40000133_r0_take_1))) || (blk40000135_r0_live && blk40000135_commit[5]));
reg [31:0] arch_wd_r4484_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4484_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0)) || (blk40000133_r0_live && (blk40000133_r0_take_1))): arch_wd_r4484_c0 = (32'sd0);
        ((blk40000135_r0_live && (blk40000135_commit[5]))): arch_wd_r4484_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4484_c0 = 'bx;
    endcase
end
wire arch_r4485_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0)) || (blk40000133_r0_live && blk40000133_r0_take_1))) || (blk40000135_r0_live && blk40000135_commit[4]));
reg [31:0] arch_wd_r4485_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4485_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0)) || (blk40000133_r0_live && (blk40000133_r0_take_1))): arch_wd_r4485_c0 = (32'sd0);
        ((blk40000135_r0_live && (blk40000135_commit[4]))): arch_wd_r4485_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4485_c0 = 'bx;
    endcase
end
wire arch_r4486_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0)) || (blk40000133_r0_live && blk40000133_r0_take_1))) || (blk40000135_r0_live && blk40000135_commit[3]));
reg [31:0] arch_wd_r4486_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4486_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0)) || (blk40000133_r0_live && (blk40000133_r0_take_1))): arch_wd_r4486_c0 = (32'sd0);
        ((blk40000135_r0_live && (blk40000135_commit[3]))): arch_wd_r4486_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4486_c0 = 'bx;
    endcase
end
wire arch_r4487_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0)) || (blk40000133_r0_live && blk40000133_r0_take_1))) || (blk40000135_r0_live && blk40000135_commit[2]));
reg [31:0] arch_wd_r4487_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4487_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0)) || (blk40000133_r0_live && (blk40000133_r0_take_1))): arch_wd_r4487_c0 = (32'sd0);
        ((blk40000135_r0_live && (blk40000135_commit[2]))): arch_wd_r4487_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4487_c0 = 'bx;
    endcase
end
wire arch_r4488_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0)) || (blk40000133_r0_live && blk40000133_r0_take_1))) || (blk40000135_r0_live && blk40000135_commit[1]));
reg [31:0] arch_wd_r4488_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4488_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0)) || (blk40000133_r0_live && (blk40000133_r0_take_1))): arch_wd_r4488_c0 = (32'sd0);
        ((blk40000135_r0_live && (blk40000135_commit[1]))): arch_wd_r4488_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4488_c0 = 'bx;
    endcase
end
wire arch_r4489_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || ((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0))) || (blk40000133_r0_live && blk40000133_commit[8]));
reg [31:0] arch_wd_r4489_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4489_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0))): arch_wd_r4489_c0 = (32'sd0);
        ((blk40000133_r0_live && (blk40000133_commit[8]))): arch_wd_r4489_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4489_c0 = 'bx;
    endcase
end
wire arch_r4490_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || ((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0))) || (blk40000133_r0_live && blk40000133_commit[7]));
reg [31:0] arch_wd_r4490_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4490_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0))): arch_wd_r4490_c0 = (32'sd0);
        ((blk40000133_r0_live && (blk40000133_commit[7]))): arch_wd_r4490_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4490_c0 = 'bx;
    endcase
end
wire arch_r4491_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || ((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0))) || (blk40000133_r0_live && blk40000133_commit[6]));
reg [31:0] arch_wd_r4491_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4491_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0))): arch_wd_r4491_c0 = (32'sd0);
        ((blk40000133_r0_live && (blk40000133_commit[6]))): arch_wd_r4491_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4491_c0 = 'bx;
    endcase
end
wire arch_r4492_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || ((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0))) || (blk40000133_r0_live && blk40000133_commit[5]));
reg [31:0] arch_wd_r4492_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4492_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0))): arch_wd_r4492_c0 = (32'sd0);
        ((blk40000133_r0_live && (blk40000133_commit[5]))): arch_wd_r4492_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4492_c0 = 'bx;
    endcase
end
wire arch_r4493_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || ((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0))) || (blk40000133_r0_live && blk40000133_commit[4]));
reg [31:0] arch_wd_r4493_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4493_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0))): arch_wd_r4493_c0 = (32'sd0);
        ((blk40000133_r0_live && (blk40000133_commit[4]))): arch_wd_r4493_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4493_c0 = 'bx;
    endcase
end
wire arch_r4494_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || ((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0))) || (blk40000133_r0_live && blk40000133_commit[3]));
reg [31:0] arch_wd_r4494_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4494_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0))): arch_wd_r4494_c0 = (32'sd0);
        ((blk40000133_r0_live && (blk40000133_commit[3]))): arch_wd_r4494_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4494_c0 = 'bx;
    endcase
end
wire arch_r4495_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || ((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0))) || (blk40000133_r0_live && blk40000133_commit[2]));
reg [31:0] arch_wd_r4495_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4495_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0))): arch_wd_r4495_c0 = (32'sd0);
        ((blk40000133_r0_live && (blk40000133_commit[2]))): arch_wd_r4495_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4495_c0 = 'bx;
    endcase
end
wire arch_r4496_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || ((blk40000129_r0_live && blk40000129_r0_take_1) || (blk40000132_r0_live && blk40000132_r0_take_0))) || (blk40000133_r0_live && blk40000133_commit[1]));
reg [31:0] arch_wd_r4496_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4496_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1)) || (blk40000132_r0_live && (blk40000132_r0_take_0))): arch_wd_r4496_c0 = (32'sd0);
        ((blk40000133_r0_live && (blk40000133_commit[1]))): arch_wd_r4496_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4496_c0 = 'bx;
    endcase
end
wire arch_r4497_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (blk40000129_r0_live && blk40000129_r0_take_1)) || (blk40000132_r0_live && blk40000132_commit[8]));
reg [31:0] arch_wd_r4497_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4497_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1))): arch_wd_r4497_c0 = (32'sd0);
        ((blk40000132_r0_live && (blk40000132_commit[8]))): arch_wd_r4497_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4497_c0 = 'bx;
    endcase
end
wire arch_r4498_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (blk40000129_r0_live && blk40000129_r0_take_1)) || (blk40000132_r0_live && blk40000132_commit[7]));
reg [31:0] arch_wd_r4498_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4498_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1))): arch_wd_r4498_c0 = (32'sd0);
        ((blk40000132_r0_live && (blk40000132_commit[7]))): arch_wd_r4498_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4498_c0 = 'bx;
    endcase
end
wire arch_r4499_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (blk40000129_r0_live && blk40000129_r0_take_1)) || (blk40000132_r0_live && blk40000132_commit[6]));
reg [31:0] arch_wd_r4499_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4499_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1))): arch_wd_r4499_c0 = (32'sd0);
        ((blk40000132_r0_live && (blk40000132_commit[6]))): arch_wd_r4499_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4499_c0 = 'bx;
    endcase
end
wire arch_r4500_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (blk40000129_r0_live && blk40000129_r0_take_1)) || (blk40000132_r0_live && blk40000132_commit[5]));
reg [31:0] arch_wd_r4500_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4500_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1))): arch_wd_r4500_c0 = (32'sd0);
        ((blk40000132_r0_live && (blk40000132_commit[5]))): arch_wd_r4500_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4500_c0 = 'bx;
    endcase
end
wire arch_r4501_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (blk40000129_r0_live && blk40000129_r0_take_1)) || (blk40000132_r0_live && blk40000132_commit[4]));
reg [31:0] arch_wd_r4501_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4501_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1))): arch_wd_r4501_c0 = (32'sd0);
        ((blk40000132_r0_live && (blk40000132_commit[4]))): arch_wd_r4501_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4501_c0 = 'bx;
    endcase
end
wire arch_r4502_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (blk40000129_r0_live && blk40000129_r0_take_1)) || (blk40000132_r0_live && blk40000132_commit[3]));
reg [31:0] arch_wd_r4502_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4502_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1))): arch_wd_r4502_c0 = (32'sd0);
        ((blk40000132_r0_live && (blk40000132_commit[3]))): arch_wd_r4502_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4502_c0 = 'bx;
    endcase
end
wire arch_r4503_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (blk40000129_r0_live && blk40000129_r0_take_1)) || (blk40000132_r0_live && blk40000132_commit[2]));
reg [31:0] arch_wd_r4503_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4503_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1))): arch_wd_r4503_c0 = (32'sd0);
        ((blk40000132_r0_live && (blk40000132_commit[2]))): arch_wd_r4503_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4503_c0 = 'bx;
    endcase
end
wire arch_r4504_c0_we = (((blk40000128_r0_live && blk40000128_r0_take_0) || (blk40000129_r0_live && blk40000129_r0_take_1)) || (blk40000132_r0_live && blk40000132_commit[1]));
reg [31:0] arch_wd_r4504_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4504_c0 = (32'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1))): arch_wd_r4504_c0 = (32'sd0);
        ((blk40000132_r0_live && (blk40000132_commit[1]))): arch_wd_r4504_c0 = (bank_3_p1_rdata);
        default: arch_wd_r4504_c0 = 'bx;
    endcase
end
wire arch_r4505_c0_we = (((((blk40000128_r0_live && blk40000128_r0_take_0) || (blk40000129_r0_live && blk40000129_r0_take_1)) || (blk40000132_r0_live && blk40000132_r0_take_0)) || (blk40000133_r0_live && blk40000133_commit[0])) || (blk40000135_r0_live && blk40000135_commit[0]));
reg [2:0] arch_wd_r4505_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000128_r0_live && (blk40000128_r0_take_0))): arch_wd_r4505_c0 = (3'd0);
        ((blk40000129_r0_live && (blk40000129_r0_take_1))): arch_wd_r4505_c0 = (3'd0);
        ((blk40000132_r0_live && (blk40000132_r0_take_0))): arch_wd_r4505_c0 = ({{1{1'b0}}, arch_r5172});
        ((blk40000133_r0_live && (blk40000133_commit[0]))): arch_wd_r4505_c0 = (direct_out_b40000133_c0_s0_use_e0_exclude_c0_s0);
        ((blk40000135_r0_live && (blk40000135_commit[0]))): arch_wd_r4505_c0 = (3'd6);
        default: arch_wd_r4505_c0 = 'bx;
    endcase
end
wire arch_r4506_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4506_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4506_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4506_c0 = (arch_r4481);
        default: arch_wd_r4506_c0 = 'bx;
    endcase
end
wire arch_r4507_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4507_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4507_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4507_c0 = (arch_r4482);
        default: arch_wd_r4507_c0 = 'bx;
    endcase
end
wire arch_r4508_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4508_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4508_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4508_c0 = (arch_r4483);
        default: arch_wd_r4508_c0 = 'bx;
    endcase
end
wire arch_r4509_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4509_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4509_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4509_c0 = (arch_r4484);
        default: arch_wd_r4509_c0 = 'bx;
    endcase
end
wire arch_r4510_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4510_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4510_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4510_c0 = (arch_r4485);
        default: arch_wd_r4510_c0 = 'bx;
    endcase
end
wire arch_r4511_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4511_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4511_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4511_c0 = (arch_r4486);
        default: arch_wd_r4511_c0 = 'bx;
    endcase
end
wire arch_r4512_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4512_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4512_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4512_c0 = (arch_r4487);
        default: arch_wd_r4512_c0 = 'bx;
    endcase
end
wire arch_r4513_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4513_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4513_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4513_c0 = (arch_r4488);
        default: arch_wd_r4513_c0 = 'bx;
    endcase
end
wire arch_r4514_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4514_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4514_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4514_c0 = (arch_r4489);
        default: arch_wd_r4514_c0 = 'bx;
    endcase
end
wire arch_r4515_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4515_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4515_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4515_c0 = (arch_r4490);
        default: arch_wd_r4515_c0 = 'bx;
    endcase
end
wire arch_r4516_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4516_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4516_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4516_c0 = (arch_r4491);
        default: arch_wd_r4516_c0 = 'bx;
    endcase
end
wire arch_r4517_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4517_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4517_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4517_c0 = (arch_r4492);
        default: arch_wd_r4517_c0 = 'bx;
    endcase
end
wire arch_r4518_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4518_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4518_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4518_c0 = (arch_r4493);
        default: arch_wd_r4518_c0 = 'bx;
    endcase
end
wire arch_r4519_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4519_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4519_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4519_c0 = (arch_r4494);
        default: arch_wd_r4519_c0 = 'bx;
    endcase
end
wire arch_r4520_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4520_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4520_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4520_c0 = (arch_r4495);
        default: arch_wd_r4520_c0 = 'bx;
    endcase
end
wire arch_r4521_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4521_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4521_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4521_c0 = (arch_r4496);
        default: arch_wd_r4521_c0 = 'bx;
    endcase
end
wire arch_r4522_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4522_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4522_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4522_c0 = (arch_r4497);
        default: arch_wd_r4522_c0 = 'bx;
    endcase
end
wire arch_r4523_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4523_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4523_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4523_c0 = (arch_r4498);
        default: arch_wd_r4523_c0 = 'bx;
    endcase
end
wire arch_r4524_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4524_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4524_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4524_c0 = (arch_r4499);
        default: arch_wd_r4524_c0 = 'bx;
    endcase
end
wire arch_r4525_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4525_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4525_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4525_c0 = (arch_r4500);
        default: arch_wd_r4525_c0 = 'bx;
    endcase
end
wire arch_r4526_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4526_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4526_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4526_c0 = (arch_r4501);
        default: arch_wd_r4526_c0 = 'bx;
    endcase
end
wire arch_r4527_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4527_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4527_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4527_c0 = (arch_r4502);
        default: arch_wd_r4527_c0 = 'bx;
    endcase
end
wire arch_r4528_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4528_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4528_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4528_c0 = (arch_r4503);
        default: arch_wd_r4528_c0 = 'bx;
    endcase
end
wire arch_r4529_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [31:0] arch_wd_r4529_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4529_c0 = (32'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4529_c0 = (arch_r4504);
        default: arch_wd_r4529_c0 = 'bx;
    endcase
end
wire arch_r4530_c0_we = ((blk40000123_r0_live && blk40000123_r0_take_1) || blk40000130_r0_live);
reg [2:0] arch_wd_r4530_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000123_r0_live && (blk40000123_r0_take_1))): arch_wd_r4530_c0 = (3'd0);
        ((blk40000130_r0_live && (blk40000130_r0_live))): arch_wd_r4530_c0 = (arch_r4505);
        default: arch_wd_r4530_c0 = 'bx;
    endcase
end
wire arch_r4584_c0_we = ((((((((((blk40000021_r0_live && blk40000021_r0_c0_commit) || (blk40000023_r0_live && blk40000023_r0_c0_commit)) || (blk40000078_r0_live && blk40000078_r0_take_1)) || (blk40000120_r0_live && blk40000120_r0_take_1)) || (blk40000121_r0_live && blk40000121_r0_c0_commit)) || (blk40000131_r0_live && blk40000131_r0_c0_commit)) || (blk40000136_r0_live && blk40000136_r0_c0_commit)) || (blk40000082_r0_live && blk40000082_commit[0])) || (blk40000087_r0_live && blk40000087_r0_take_1)) || (blk40000089_r0_live && blk40000089_r0_take_0));
reg arch_wd_r4584_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk40000021_r0_live && (blk40000021_r0_c0_commit)) || (blk40000023_r0_live && (blk40000023_r0_c0_commit)) || (blk40000078_r0_live && (blk40000078_r0_take_1)) || (blk40000120_r0_live && (blk40000120_r0_take_1)) || (blk40000121_r0_live && (blk40000121_r0_c0_commit)) || (blk40000131_r0_live && (blk40000131_r0_c0_commit)) || (blk40000136_r0_live && (blk40000136_r0_c0_commit))): arch_wd_r4584_c0 = (initial_r4129_read);
        ((blk40000082_r0_live && (blk40000082_commit[0]))): arch_wd_r4584_c0 = (direct_out_b40000082_c0_s0_use_e0_exclude_c0_s0);
        ((blk40000087_r0_live && (blk40000087_r0_take_1))): arch_wd_r4584_c0 = (1'd0);
        ((blk40000089_r0_live && (blk40000089_r0_take_0))): arch_wd_r4584_c0 = (1'd1);
        default: arch_wd_r4584_c0 = 'bx;
    endcase
end
wire arch_r4633_c0_we = (blk40000005_r0_live && blk40000005_commit[0]);
wire arch_r4683_c0_we = (blk40000016_r0_live && blk40000016_commit[0]);
wire arch_r4695_c0_we = (blk40000018_r0_live && blk40000018_commit[0]);
wire arch_r4788_c0_we = (blk40000036_r0_live && blk40000036_commit[0]);
wire arch_r4820_c0_we = (blk40000038_r0_live && blk40000038_commit[0]);
wire arch_r4827_c0_we = (blk40000053_r0_live && blk40000053_commit[0]);
wire arch_r4946_c0_we = (blk40000083_r0_live && blk40000083_commit[0]);
wire arch_r5060_c0_we = (blk40000098_r0_live && blk40000098_commit[0]);
wire arch_r5094_c0_we = (blk40000108_r0_live && blk40000108_commit[0]);
wire arch_r5172_c0_we = (blk40000132_r0_live && blk40000132_commit[0]);
wire arch_r5173_c0_we = (blk40000132_r0_live && blk40000132_commit[0]);
wire arch_r5206_c0_we = (blk40000128_r0_live && blk40000128_commit[0]);
wire arch_r5207_c0_we = (blk40000053_r0_live && blk40000053_commit[0]);

// Local completion-value write enables
wire [31:0] lreg_b40000036_c1_s2_2_wd = bank_3_p1_rdata;
wire [31:0] lreg_b40000094_c1_s2_2_wd = bank_3_p1_rdata;

always @(posedge clk) begin
    if (!scope_reset_n_q) begin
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
        arch_r4119 <= 0;
        arch_r4120 <= 0;
        arch_r4121 <= 0;
        arch_r4122 <= 0;
        arch_r4123 <= 0;
        arch_r4124 <= 0;
        arch_r4125 <= 0;
        arch_r4126 <= 0;
        arch_r4127 <= 0;
        arch_r4128 <= 0;
        arch_r4130 <= 0;
        arch_r4131 <= 0;
        arch_r4132 <= 0;
        arch_r4133 <= 0;
        arch_r4134 <= 0;
        arch_r4135 <= 0;
        arch_r4136 <= 0;
        arch_r4137 <= 0;
        arch_r4138 <= 0;
        arch_r4139 <= 0;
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
        arch_r4165 <= 0;
        arch_r4166 <= 0;
        arch_r4167 <= 0;
        arch_r4168 <= 0;
        arch_r4169 <= 0;
        arch_r4170 <= 0;
        arch_r4171 <= 0;
        arch_r4172 <= 0;
        arch_r4173 <= 0;
        arch_r4174 <= 0;
        arch_r4203 <= 0;
        arch_r4204 <= 0;
        arch_r4205 <= 0;
        arch_r4206 <= 0;
        arch_r4207 <= 0;
        arch_r4211 <= 0;
        arch_r4212 <= 0;
        arch_r4235 <= 0;
        arch_r4236 <= 0;
        arch_r4237 <= 0;
        arch_r4238 <= 0;
        arch_r4241 <= 0;
        arch_r4257 <= 0;
        arch_r4258 <= 0;
        arch_r4259 <= 0;
        arch_r4262 <= 0;
        arch_r4263 <= 0;
        arch_r4267 <= 0;
        arch_r4268 <= 0;
        arch_r4269 <= 0;
        arch_r4270 <= 0;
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
        arch_r4296 <= 0;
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
        arch_r4309 <= 0;
        arch_r4319 <= 0;
        arch_r4321 <= 0;
        arch_r4339 <= 0;
        arch_r4345 <= 0;
        arch_r4346 <= 0;
        arch_r4347 <= 0;
        arch_r4348 <= 0;
        arch_r4349 <= 0;
        arch_r4350 <= 0;
        arch_r4407 <= 0;
        arch_r4408 <= 0;
        arch_r4409 <= 0;
        arch_r4410 <= 0;
        arch_r4411 <= 0;
        arch_r4412 <= 0;
        arch_r4413 <= 0;
        arch_r4414 <= 0;
        arch_r4415 <= 0;
        arch_r4416 <= 0;
        arch_r4442 <= 0;
        arch_r4443 <= 0;
        arch_r4444 <= 0;
        arch_r4445 <= 0;
        arch_r4446 <= 0;
        arch_r4447 <= 0;
        arch_r4448 <= 0;
        arch_r4449 <= 0;
        arch_r4450 <= 0;
        arch_r4451 <= 0;
        arch_r4459 <= 0;
        arch_r4463 <= 0;
        arch_r4472 <= 0;
        arch_r4473 <= 0;
        arch_r4481 <= 0;
        arch_r4482 <= 0;
        arch_r4483 <= 0;
        arch_r4484 <= 0;
        arch_r4485 <= 0;
        arch_r4486 <= 0;
        arch_r4487 <= 0;
        arch_r4488 <= 0;
        arch_r4489 <= 0;
        arch_r4490 <= 0;
        arch_r4491 <= 0;
        arch_r4492 <= 0;
        arch_r4493 <= 0;
        arch_r4494 <= 0;
        arch_r4495 <= 0;
        arch_r4496 <= 0;
        arch_r4497 <= 0;
        arch_r4498 <= 0;
        arch_r4499 <= 0;
        arch_r4500 <= 0;
        arch_r4501 <= 0;
        arch_r4502 <= 0;
        arch_r4503 <= 0;
        arch_r4504 <= 0;
        arch_r4505 <= 0;
        arch_r4506 <= 0;
        arch_r4507 <= 0;
        arch_r4508 <= 0;
        arch_r4509 <= 0;
        arch_r4510 <= 0;
        arch_r4511 <= 0;
        arch_r4512 <= 0;
        arch_r4513 <= 0;
        arch_r4514 <= 0;
        arch_r4515 <= 0;
        arch_r4516 <= 0;
        arch_r4517 <= 0;
        arch_r4518 <= 0;
        arch_r4519 <= 0;
        arch_r4520 <= 0;
        arch_r4521 <= 0;
        arch_r4522 <= 0;
        arch_r4523 <= 0;
        arch_r4524 <= 0;
        arch_r4525 <= 0;
        arch_r4526 <= 0;
        arch_r4527 <= 0;
        arch_r4528 <= 0;
        arch_r4529 <= 0;
        arch_r4530 <= 0;
        arch_r4584 <= 0;
    end else begin
        if (blk40000001_r0_live) begin
        end
        if (blk40000002_r0_live) begin
        end
        if (blk40000003_r0_live) begin
        end
        if (blk40000004_r0_live) begin
        end
        if (blk40000005_r0_live) begin
        end
        if (blk40000006_r0_live) begin
        end
        if (blk40000009_r0_live) begin
        end
        if (blk40000010_r0_live) begin
        end
        if (blk40000011_r0_live) begin
        end
        if (blk40000012_r0_live) begin
        end
        if (blk40000013_r0_live) begin
        end
        if (blk40000014_r0_live) begin
        end
        if (blk40000015_r0_live) begin
        end
        if (blk40000016_r0_live) begin
        end
        if (blk40000017_r0_live) begin
        end
        if (blk40000018_r0_live) begin
        end
        if (blk40000019_r0_live) begin
        end
        if (blk40000021_r0_live) begin
        end
        if (blk40000022_r0_live) begin
        end
        if (blk40000023_r0_live) begin
        end
        if (blk40000024_r0_live) begin
        end
        if (blk40000025_r0_live) begin
        end
        if (blk40000027_r0_live) begin
        end
        if (blk40000028_r0_live) begin
        end
        if (blk40000029_r0_live) begin
        end
        if (blk40000030_r0_live) begin
        end
        if (blk40000031_r0_live) begin
        end
        if (blk40000036_r0_live) begin
        end
        if (blk40000037_r0_live) begin
        end
        if (blk40000038_r0_live) begin
        end
        if (blk40000039_r0_live) begin
        end
        if (blk40000040_r0_live) begin
        end
        if (blk40000041_r0_live) begin
        end
        if (blk40000042_r0_live) begin
        end
        if (blk40000043_r0_live) begin
        end
        if (blk40000044_r0_live) begin
        end
        if (blk40000045_r0_live) begin
        end
        if (blk40000048_r0_live) begin
        end
        if (blk40000049_r0_live) begin
        end
        if (blk40000050_r0_live) begin
        end
        if (blk40000051_r0_live) begin
        end
        if (blk40000052_r0_live) begin
        end
        if (blk40000053_r0_live) begin
        end
        if (blk40000055_r0_live) begin
        end
        if (blk40000056_r0_live) begin
        end
        if (blk40000057_r0_live) begin
        end
        if (blk40000058_r0_live) begin
        end
        if (blk40000060_r0_live) begin
        end
        if (blk40000062_r0_live) begin
        end
        if (blk40000063_r0_live) begin
        end
        if (blk40000066_r0_live) begin
        end
        if (blk40000067_r0_live) begin
        end
        if (blk40000068_r0_live) begin
        end
        if (blk40000069_r0_live) begin
        end
        if (blk40000070_r0_live) begin
        end
        if (blk40000071_r0_live) begin
        end
        if (blk40000072_r0_live) begin
        end
        if (blk40000073_r0_live) begin
        end
        if (blk40000074_r0_live) begin
        end
        if (blk40000075_r0_live) begin
        end
        if (blk40000076_r0_live) begin
        end
        if (blk40000077_r0_live) begin
        end
        if (blk40000078_r0_live) begin
        end
        if (blk40000079_r0_live) begin
        end
        if (blk40000080_r0_live) begin
        end
        if (blk40000081_r0_live) begin
        end
        if (blk40000082_r0_live) begin
        end
        if (blk40000083_r0_live) begin
        end
        if (blk40000086_r0_live) begin
        end
        if (blk40000087_r0_live) begin
        end
        if (blk40000089_r0_live) begin
        end
        if (blk40000090_r0_live) begin
        end
        if (blk40000091_r0_live) begin
        end
        if (blk40000092_r0_live) begin
        end
        if (blk40000093_r0_live) begin
        end
        if (blk40000094_r0_live) begin
        end
        if (blk40000095_r0_live) begin
        end
        if (blk40000096_r0_live) begin
        end
        if (blk40000097_r0_live) begin
        end
        if (blk40000098_r0_live) begin
        end
        if (blk40000099_r0_live) begin
        end
        if (blk40000101_r0_live) begin
        end
        if (blk40000103_r0_live) begin
        end
        if (blk40000104_r0_live) begin
        end
        if (blk40000106_r0_live) begin
        end
        if (blk40000107_r0_live) begin
        end
        if (blk40000108_r0_live) begin
        end
        if (blk40000109_r0_live) begin
        end
        if (blk40000111_r0_live) begin
        end
        if (blk40000113_r0_live) begin
        end
        if (blk40000114_r0_live) begin
        end
        if (blk40000116_r0_live) begin
        end
        if (blk40000117_r0_live) begin
        end
        if (blk40000118_r0_live) begin
        end
        if (blk40000119_r0_live) begin
        end
        if (blk40000120_r0_live) begin
        end
        if (blk40000121_r0_live) begin
        end
        if (blk40000122_r0_live) begin
        end
        if (blk40000123_r0_live) begin
        end
        if (blk40000124_r0_live) begin
        end
        if (blk40000126_r0_live) begin
        end
        if (blk40000128_r0_live) begin
        end
        if (blk40000129_r0_live) begin
        end
        if (blk40000130_r0_live) begin
        end
        if (blk40000131_r0_live) begin
        end
        if (blk40000132_r0_live) begin
        end
        if (blk40000133_r0_live) begin
        end
        if (blk40000135_r0_live) begin
        end
        if (blk40000136_r0_live) begin
        end
        if (blk40000137_r0_live) begin
        end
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
        if (arch_r4119_c0_we) arch_r4119 <= arch_wd_r4119_c0;
        if (arch_r4120_c0_we) arch_r4120 <= arch_wd_r4120_c0;
        if (arch_r4121_c0_we) arch_r4121 <= arch_wd_r4121_c0;
        if (arch_r4122_c0_we) arch_r4122 <= arch_wd_r4122_c0;
        if (arch_r4123_c0_we) arch_r4123 <= arch_wd_r4123_c0;
        if (arch_r4124_c0_we) arch_r4124 <= arch_wd_r4124_c0;
        if (arch_r4125_c0_we) arch_r4125 <= arch_wd_r4125_c0;
        if (arch_r4126_c0_we) arch_r4126 <= arch_wd_r4126_c0;
        if (arch_r4127_c0_we) arch_r4127 <= arch_wd_r4127_c0;
        if (arch_r4128_c0_we) arch_r4128 <= arch_wd_r4128_c0;
        if (arch_r4130_c0_we) arch_r4130 <= arch_wd_r4130_c0;
        if (arch_r4131_c0_we) arch_r4131 <= arch_wd_r4131_c0;
        if (arch_r4132_c0_we) arch_r4132 <= arch_wd_r4132_c0;
        if (arch_r4133_c0_we) arch_r4133 <= arch_wd_r4133_c0;
        if (arch_r4134_c0_we) arch_r4134 <= arch_wd_r4134_c0;
        if (arch_r4135_c0_we) arch_r4135 <= arch_wd_r4135_c0;
        if (arch_r4136_c0_we) arch_r4136 <= arch_wd_r4136_c0;
        if (arch_r4137_c0_we) arch_r4137 <= arch_wd_r4137_c0;
        if (arch_r4138_c0_we) arch_r4138 <= arch_wd_r4138_c0;
        if (arch_r4139_c0_we) arch_r4139 <= arch_wd_r4139_c0;
        if (arch_r4153_c0_we) arch_r4153 <= arch_wd_r4153_c0;
        if (arch_r4154_c0_we) arch_r4154 <= arch_wd_r4154_c0;
        if (arch_r4155_c0_we) arch_r4155 <= arch_wd_r4155_c0;
        if (arch_r4156_c0_we) arch_r4156 <= arch_wd_r4156_c0;
        if (arch_r4157_c0_we) arch_r4157 <= arch_wd_r4157_c0;
        if (arch_r4158_c0_we) arch_r4158 <= arch_wd_r4158_c0;
        if (arch_r4159_c0_we) arch_r4159 <= arch_wd_r4159_c0;
        if (arch_r4160_c0_we) arch_r4160 <= arch_wd_r4160_c0;
        if (arch_r4161_c0_we) arch_r4161 <= arch_wd_r4161_c0;
        if (arch_r4162_c0_we) arch_r4162 <= arch_wd_r4162_c0;
        if (arch_r4163_c0_we) arch_r4163 <= arch_wd_r4163_c0;
        if (arch_r4164_c0_we) arch_r4164 <= arch_wd_r4164_c0;
        if (arch_r4165_c0_we) arch_r4165 <= arch_wd_r4165_c0;
        if (arch_r4166_c0_we) arch_r4166 <= arch_wd_r4166_c0;
        if (arch_r4167_c0_we) arch_r4167 <= arch_wd_r4167_c0;
        if (arch_r4168_c0_we) arch_r4168 <= arch_wd_r4168_c0;
        if (arch_r4169_c0_we) arch_r4169 <= arch_wd_r4169_c0;
        if (arch_r4170_c0_we) arch_r4170 <= arch_wd_r4170_c0;
        if (arch_r4171_c0_we) arch_r4171 <= arch_wd_r4171_c0;
        if (arch_r4172_c0_we) arch_r4172 <= arch_wd_r4172_c0;
        if (arch_r4173_c0_we) arch_r4173 <= arch_wd_r4173_c0;
        if (arch_r4174_c0_we) arch_r4174 <= arch_wd_r4174_c0;
        if (arch_r4203_c0_we) arch_r4203 <= direct_out_b40000029_c0_s4_use_e0_exclude_c0_s4;
        if (arch_r4204_c0_we) arch_r4204 <= arch_wd_r4204_c0;
        if (arch_r4205_c0_we) arch_r4205 <= arch_wd_r4205_c0;
        if (arch_r4206_c0_we) arch_r4206 <= arch_wd_r4206_c0;
        if (arch_r4207_c0_we) arch_r4207 <= arch_wd_r4207_c0;
        if (arch_r4211_c0_we) arch_r4211 <= arch_wd_r4211_c0;
        if (arch_r4212_c0_we) arch_r4212 <= arch_wd_r4212_c0;
        if (arch_r4235_c0_we) arch_r4235 <= arch_wd_r4235_c0;
        if (arch_r4236_c0_we) arch_r4236 <= arch_wd_r4236_c0;
        if (arch_r4237_c0_we) arch_r4237 <= arch_wd_r4237_c0;
        if (arch_r4238_c0_we) arch_r4238 <= arch_wd_r4238_c0;
        if (arch_r4241_c0_we) arch_r4241 <= arch_wd_r4241_c0;
        if (arch_r4257_c0_we) arch_r4257 <= arch_wd_r4257_c0;
        if (arch_r4258_c0_we) arch_r4258 <= arch_wd_r4258_c0;
        if (arch_r4259_c0_we) arch_r4259 <= arch_wd_r4259_c0;
        if (arch_r4262_c0_we) arch_r4262 <= arch_wd_r4262_c0;
        if (arch_r4263_c0_we) arch_r4263 <= arch_wd_r4263_c0;
        if (arch_r4267_c0_we) arch_r4267 <= arch_wd_r4267_c0;
        if (arch_r4268_c0_we) arch_r4268 <= arch_wd_r4268_c0;
        if (arch_r4269_c0_we) arch_r4269 <= arch_wd_r4269_c0;
        if (arch_r4270_c0_we) arch_r4270 <= arch_wd_r4270_c0;
        if (arch_r4279_c0_we) arch_r4279 <= arch_wd_r4279_c0;
        if (arch_r4280_c0_we) arch_r4280 <= arch_wd_r4280_c0;
        if (arch_r4281_c0_we) arch_r4281 <= arch_wd_r4281_c0;
        if (arch_r4282_c0_we) arch_r4282 <= arch_wd_r4282_c0;
        if (arch_r4283_c0_we) arch_r4283 <= arch_wd_r4283_c0;
        if (arch_w_r4284_c0_3_valid) arch_r4284 <= arch_w_r4284_c0_3_value;
        if (arch_w_r4285_c0_3_valid) arch_r4285 <= arch_w_r4285_c0_3_value;
        if (arch_w_r4286_c0_3_valid) arch_r4286 <= arch_w_r4286_c0_3_value;
        if (arch_w_r4287_c0_3_valid) arch_r4287 <= arch_w_r4287_c0_3_value;
        if (arch_w_r4288_c0_3_valid) arch_r4288 <= arch_w_r4288_c0_3_value;
        if (arch_w_r4289_c0_3_valid) arch_r4289 <= arch_w_r4289_c0_3_value;
        if (arch_w_r4290_c0_3_valid) arch_r4290 <= arch_w_r4290_c0_3_value;
        if (arch_r4291_c0_we) arch_r4291 <= arch_wd_r4291_c0;
        if (arch_r4292_c0_we) arch_r4292 <= arch_wd_r4292_c0;
        if (arch_r4293_c0_we) arch_r4293 <= arch_wd_r4293_c0;
        if (arch_r4294_c0_we) arch_r4294 <= arch_wd_r4294_c0;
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
        if (arch_r4309_c0_we) arch_r4309 <= arch_wd_r4309_c0;
        if (arch_r4319_c0_we) arch_r4319 <= arch_wd_r4319_c0;
        if (arch_r4321_c0_we) arch_r4321 <= arch_wd_r4321_c0;
        if (arch_r4339_c0_we) arch_r4339 <= arch_wd_r4339_c0;
        if (arch_r4345_c0_we) arch_r4345 <= arch_wd_r4345_c0;
        if (arch_r4346_c0_we) arch_r4346 <= arch_wd_r4346_c0;
        if (arch_r4347_c0_we) arch_r4347 <= arch_wd_r4347_c0;
        if (arch_r4348_c0_we) arch_r4348 <= arch_wd_r4348_c0;
        if (arch_r4349_c0_we) arch_r4349 <= arch_wd_r4349_c0;
        if (arch_r4350_c0_we) arch_r4350 <= arch_wd_r4350_c0;
        if (arch_r4407_c0_we) arch_r4407 <= arch_wd_r4407_c0;
        if (arch_w_r4408_c0_1_valid) arch_r4408 <= arch_w_r4408_c0_1_value;
        if (arch_w_r4409_c0_1_valid) arch_r4409 <= arch_w_r4409_c0_1_value;
        if (arch_w_r4410_c0_1_valid) arch_r4410 <= arch_w_r4410_c0_1_value;
        if (arch_w_r4411_c0_1_valid) arch_r4411 <= arch_w_r4411_c0_1_value;
        if (arch_w_r4412_c0_1_valid) arch_r4412 <= arch_w_r4412_c0_1_value;
        if (arch_w_r4413_c0_1_valid) arch_r4413 <= arch_w_r4413_c0_1_value;
        if (arch_w_r4414_c0_1_valid) arch_r4414 <= arch_w_r4414_c0_1_value;
        if (arch_w_r4415_c0_1_valid) arch_r4415 <= arch_w_r4415_c0_1_value;
        if (arch_r4416_c0_we) arch_r4416 <= arch_wd_r4416_c0;
        if (arch_r4442_c0_we) arch_r4442 <= arch_wd_r4442_c0;
        if (arch_w_r4443_c0_1_valid) arch_r4443 <= arch_w_r4443_c0_1_value;
        if (arch_w_r4444_c0_1_valid) arch_r4444 <= arch_w_r4444_c0_1_value;
        if (arch_w_r4445_c0_1_valid) arch_r4445 <= arch_w_r4445_c0_1_value;
        if (arch_w_r4446_c0_1_valid) arch_r4446 <= arch_w_r4446_c0_1_value;
        if (arch_w_r4447_c0_1_valid) arch_r4447 <= arch_w_r4447_c0_1_value;
        if (arch_w_r4448_c0_1_valid) arch_r4448 <= arch_w_r4448_c0_1_value;
        if (arch_w_r4449_c0_1_valid) arch_r4449 <= arch_w_r4449_c0_1_value;
        if (arch_w_r4450_c0_1_valid) arch_r4450 <= arch_w_r4450_c0_1_value;
        if (arch_r4451_c0_we) arch_r4451 <= arch_wd_r4451_c0;
        if (arch_r4459_c0_we) arch_r4459 <= arch_wd_r4459_c0;
        if (arch_r4463_c0_we) arch_r4463 <= arch_wd_r4463_c0;
        if (arch_r4472_c0_we) arch_r4472 <= arch_wd_r4472_c0;
        if (arch_r4473_c0_we) arch_r4473 <= arch_wd_r4473_c0;
        if (arch_r4481_c0_we) arch_r4481 <= arch_wd_r4481_c0;
        if (arch_r4482_c0_we) arch_r4482 <= arch_wd_r4482_c0;
        if (arch_r4483_c0_we) arch_r4483 <= arch_wd_r4483_c0;
        if (arch_r4484_c0_we) arch_r4484 <= arch_wd_r4484_c0;
        if (arch_r4485_c0_we) arch_r4485 <= arch_wd_r4485_c0;
        if (arch_r4486_c0_we) arch_r4486 <= arch_wd_r4486_c0;
        if (arch_r4487_c0_we) arch_r4487 <= arch_wd_r4487_c0;
        if (arch_r4488_c0_we) arch_r4488 <= arch_wd_r4488_c0;
        if (arch_r4489_c0_we) arch_r4489 <= arch_wd_r4489_c0;
        if (arch_r4490_c0_we) arch_r4490 <= arch_wd_r4490_c0;
        if (arch_r4491_c0_we) arch_r4491 <= arch_wd_r4491_c0;
        if (arch_r4492_c0_we) arch_r4492 <= arch_wd_r4492_c0;
        if (arch_r4493_c0_we) arch_r4493 <= arch_wd_r4493_c0;
        if (arch_r4494_c0_we) arch_r4494 <= arch_wd_r4494_c0;
        if (arch_r4495_c0_we) arch_r4495 <= arch_wd_r4495_c0;
        if (arch_r4496_c0_we) arch_r4496 <= arch_wd_r4496_c0;
        if (arch_r4497_c0_we) arch_r4497 <= arch_wd_r4497_c0;
        if (arch_r4498_c0_we) arch_r4498 <= arch_wd_r4498_c0;
        if (arch_r4499_c0_we) arch_r4499 <= arch_wd_r4499_c0;
        if (arch_r4500_c0_we) arch_r4500 <= arch_wd_r4500_c0;
        if (arch_r4501_c0_we) arch_r4501 <= arch_wd_r4501_c0;
        if (arch_r4502_c0_we) arch_r4502 <= arch_wd_r4502_c0;
        if (arch_r4503_c0_we) arch_r4503 <= arch_wd_r4503_c0;
        if (arch_r4504_c0_we) arch_r4504 <= arch_wd_r4504_c0;
        if (arch_r4505_c0_we) arch_r4505 <= arch_wd_r4505_c0;
        if (arch_r4506_c0_we) arch_r4506 <= arch_wd_r4506_c0;
        if (arch_r4507_c0_we) arch_r4507 <= arch_wd_r4507_c0;
        if (arch_r4508_c0_we) arch_r4508 <= arch_wd_r4508_c0;
        if (arch_r4509_c0_we) arch_r4509 <= arch_wd_r4509_c0;
        if (arch_r4510_c0_we) arch_r4510 <= arch_wd_r4510_c0;
        if (arch_r4511_c0_we) arch_r4511 <= arch_wd_r4511_c0;
        if (arch_r4512_c0_we) arch_r4512 <= arch_wd_r4512_c0;
        if (arch_r4513_c0_we) arch_r4513 <= arch_wd_r4513_c0;
        if (arch_r4514_c0_we) arch_r4514 <= arch_wd_r4514_c0;
        if (arch_r4515_c0_we) arch_r4515 <= arch_wd_r4515_c0;
        if (arch_r4516_c0_we) arch_r4516 <= arch_wd_r4516_c0;
        if (arch_r4517_c0_we) arch_r4517 <= arch_wd_r4517_c0;
        if (arch_r4518_c0_we) arch_r4518 <= arch_wd_r4518_c0;
        if (arch_r4519_c0_we) arch_r4519 <= arch_wd_r4519_c0;
        if (arch_r4520_c0_we) arch_r4520 <= arch_wd_r4520_c0;
        if (arch_r4521_c0_we) arch_r4521 <= arch_wd_r4521_c0;
        if (arch_r4522_c0_we) arch_r4522 <= arch_wd_r4522_c0;
        if (arch_r4523_c0_we) arch_r4523 <= arch_wd_r4523_c0;
        if (arch_r4524_c0_we) arch_r4524 <= arch_wd_r4524_c0;
        if (arch_r4525_c0_we) arch_r4525 <= arch_wd_r4525_c0;
        if (arch_r4526_c0_we) arch_r4526 <= arch_wd_r4526_c0;
        if (arch_r4527_c0_we) arch_r4527 <= arch_wd_r4527_c0;
        if (arch_r4528_c0_we) arch_r4528 <= arch_wd_r4528_c0;
        if (arch_r4529_c0_we) arch_r4529 <= arch_wd_r4529_c0;
        if (arch_r4530_c0_we) arch_r4530 <= arch_wd_r4530_c0;
        if (arch_r4584_c0_we) arch_r4584 <= arch_wd_r4584_c0;
        if (blk40000001_r0_take_0) begin
        end
        if (blk40000001_r0_take_1) begin
        end
        if (blk40000002_r0_live) begin
        end
        if (blk40000003_r0_take_0) begin
        end
        if (blk40000003_r0_take_1) begin
        end
        if (blk40000003_r0_take_2) begin
        end
        if (blk40000004_r0_take_0) begin
        end
        if (blk40000004_r0_take_1) begin
        end
        if (blk40000004_r0_take_2) begin
        end
        if (blk40000005_r0_take_0) begin
        end
        if (blk40000005_r0_take_1) begin
        end
        if (blk40000006_r0_take_0) begin
        end
        if (blk40000006_r0_take_1) begin
        end
        if (blk40000006_r0_take_2) begin
        end
        if (blk40000009_r0_take_0) begin
        end
        if (blk40000009_r0_take_1) begin
        end
        if (blk40000010_r0_live) begin
        end
        if (blk40000011_r0_live) begin
        end
        if (blk40000012_r0_c0_commit) begin
        end
        if (blk40000013_r0_take_0) begin
        end
        if (blk40000013_r0_take_1) begin
        end
        if (blk40000014_r0_c0_commit) begin
        end
        if (blk40000015_r0_take_0) begin
        end
        if (blk40000015_r0_take_1) begin
        end
        if (blk40000016_r0_take_0) begin
        end
        if (blk40000016_r0_take_1) begin
        end
        if (blk40000017_r0_take_0) begin
        end
        if (blk40000017_r0_take_1) begin
        end
        if (blk40000018_r0_take_0) begin
        end
        if (blk40000018_r0_take_1) begin
        end
        if (blk40000019_r0_take_0) begin
        end
        if (blk40000019_r0_take_1) begin
        end
        if (blk40000019_r0_take_2) begin
        end
        if (blk40000021_r0_c0_commit) begin
        end
        if (blk40000022_r0_take_0) begin
        end
        if (blk40000022_r0_take_1) begin
        end
        if (blk40000023_r0_c0_commit) begin
        end
        if (blk40000024_r0_take_0) begin
        end
        if (blk40000024_r0_take_1) begin
        end
        if (blk40000025_r0_live) begin
        end
        if (blk40000027_r0_take_0) begin
        end
        if (blk40000027_r0_take_1) begin
        end
        if (blk40000028_r0_c1_active) begin
        end
        if (blk40000029_r0_take_0) begin
        end
        if (blk40000029_r0_take_1) begin
        end
        if (blk40000030_r0_take_0) begin
        end
        if (blk40000030_r0_take_1) begin
        end
        if (blk40000031_r0_live) begin
        end
        if (blk40000036_r0_take_0) begin
        end
        if (blk40000036_r0_take_1) begin
        end
        if (blk40000037_r0_take_0) begin
        end
        if (blk40000037_r0_take_1) begin
        end
        if (blk40000038_r0_take_0) begin
        end
        if (blk40000038_r0_take_1) begin
        end
        if (blk40000039_r0_live) begin
        end
        if (blk40000040_r0_c1_active) begin
        end
        if (blk40000041_r0_c1_active) begin
        end
        if (blk40000042_r0_take_0) begin
        end
        if (blk40000042_r0_take_1) begin
        end
        if (blk40000043_r0_live) begin
        end
        if (blk40000044_r0_c1_active) begin
        end
        if (blk40000045_r0_take_0) begin
        end
        if (blk40000045_r0_take_1) begin
        end
        if (blk40000045_r0_take_2) begin
        end
        if (blk40000048_r0_take_0) begin
        end
        if (blk40000048_r0_take_1) begin
        end
        if (blk40000049_r0_take_0) begin
        end
        if (blk40000049_r0_take_1) begin
        end
        if (blk40000049_r0_take_2) begin
        end
        if (blk40000050_r0_live) begin
        end
        if (blk40000051_r0_c0_commit) begin
        end
        if (blk40000052_r0_live) begin
        end
        if (blk40000053_r0_take_0) begin
        end
        if (blk40000053_r0_take_1) begin
        end
        if (blk40000055_r0_c1_active) begin
        end
        if (blk40000056_r0_c9_active) begin
        end
        if (blk40000057_r0_take_0) begin
        end
        if (blk40000057_r0_take_1) begin
        end
        if (blk40000057_r0_take_2) begin
        end
        if (blk40000058_r0_take_0) begin
        end
        if (blk40000058_r0_take_1) begin
        end
        if (blk40000060_r0_c0_commit) begin
        end
        if (blk40000062_r0_take_0) begin
        end
        if (blk40000062_r0_take_1) begin
        end
        if (blk40000063_r0_take_0) begin
        end
        if (blk40000063_r0_take_1) begin
        end
        if (blk40000063_r0_take_2) begin
        end
        if (blk40000066_r0_c2_active) begin
        end
        if (blk40000067_r0_take_0) begin
        end
        if (blk40000067_r0_take_1) begin
        end
        if (blk40000068_r0_take_0) begin
        end
        if (blk40000068_r0_take_1) begin
        end
        if (blk40000069_r0_c0_commit) begin
        end
        if (blk40000070_r0_take_0) begin
        end
        if (blk40000070_r0_take_1) begin
        end
        if (blk40000071_r0_take_0) begin
        end
        if (blk40000071_r0_take_1) begin
        end
        if (blk40000072_r0_c0_commit) begin
        end
        if (blk40000073_r0_take_0) begin
        end
        if (blk40000073_r0_take_1) begin
        end
        if (blk40000074_r0_live) begin
        end
        if (blk40000075_r0_take_0) begin
        end
        if (blk40000075_r0_take_1) begin
        end
        if (blk40000076_r0_take_0) begin
        end
        if (blk40000076_r0_take_1) begin
        end
        if (blk40000077_r0_take_0) begin
        end
        if (blk40000077_r0_take_1) begin
        end
        if (blk40000078_r0_take_0) begin
        end
        if (blk40000078_r0_take_1) begin
        end
        if (blk40000079_r0_take_0) begin
        end
        if (blk40000079_r0_take_1) begin
        end
        if (blk40000080_r0_live) begin
        end
        if (blk40000081_r0_take_0) begin
        end
        if (blk40000081_r0_take_1) begin
        end
        if (blk40000082_r0_take_0) begin
        end
        if (blk40000082_r0_take_1) begin
        end
        if (blk40000082_r0_take_2) begin
        end
        if (blk40000083_r0_take_0) begin
        end
        if (blk40000083_r0_take_1) begin
        end
        if (blk40000086_r0_take_0) begin
        end
        if (blk40000086_r0_take_1) begin
        end
        if (blk40000087_r0_take_0) begin
        end
        if (blk40000087_r0_take_1) begin
        end
        if (blk40000089_r0_take_0) begin
        end
        if (blk40000089_r0_take_1) begin
        end
        if (blk40000090_r0_take_0) begin
        end
        if (blk40000090_r0_take_1) begin
        end
        if (blk40000091_r0_c0_commit) begin
        end
        if (blk40000092_r0_c0_commit) begin
        end
        if (blk40000093_r0_live) begin
        end
        if (blk40000094_r0_take_0) begin
        end
        if (blk40000094_r0_take_1) begin
        end
        if (blk40000095_r0_c0_commit) begin
        end
        if (blk40000096_r0_live) begin
        end
        if (blk40000097_r0_c7_active) begin
        end
        if (blk40000098_r0_take_0) begin
        end
        if (blk40000098_r0_take_1) begin
        end
        if (blk40000099_r0_take_0) begin
        end
        if (blk40000099_r0_take_1) begin
        end
        if (blk40000099_r0_take_2) begin
        end
        if (blk40000101_r0_take_0) begin
        end
        if (blk40000101_r0_take_1) begin
        end
        if (blk40000101_r0_take_2) begin
        end
        if (blk40000103_r0_take_0) begin
        end
        if (blk40000103_r0_take_1) begin
        end
        if (blk40000104_r0_live) begin
        end
        if (blk40000106_r0_live) begin
        end
        if (blk40000107_r0_c7_active) begin
        end
        if (blk40000108_r0_take_0) begin
        end
        if (blk40000108_r0_take_1) begin
        end
        if (blk40000109_r0_take_0) begin
        end
        if (blk40000109_r0_take_1) begin
        end
        if (blk40000109_r0_take_2) begin
        end
        if (blk40000111_r0_take_0) begin
        end
        if (blk40000111_r0_take_1) begin
        end
        if (blk40000111_r0_take_2) begin
        end
        if (blk40000113_r0_take_0) begin
        end
        if (blk40000113_r0_take_1) begin
        end
        if (blk40000114_r0_live) begin
        end
        if (blk40000116_r0_live) begin
        end
        if (blk40000117_r0_take_0) begin
        end
        if (blk40000117_r0_take_1) begin
        end
        if (blk40000118_r0_take_0) begin
        end
        if (blk40000118_r0_take_1) begin
        end
        if (blk40000119_r0_c1_active) begin
        end
        if (blk40000120_r0_take_0) begin
        end
        if (blk40000120_r0_take_1) begin
        end
        if (blk40000121_r0_c0_commit) begin
        end
        if (blk40000122_r0_take_0) begin
        end
        if (blk40000122_r0_take_1) begin
        end
        if (blk40000123_r0_take_0) begin
        end
        if (blk40000123_r0_take_1) begin
        end
        if (blk40000124_r0_take_0) begin
        end
        if (blk40000124_r0_take_1) begin
        end
        if (blk40000126_r0_take_0) begin
        end
        if (blk40000126_r0_take_1) begin
        end
        if (blk40000128_r0_take_0) begin
        end
        if (blk40000128_r0_take_1) begin
        end
        if (blk40000129_r0_take_0) begin
        end
        if (blk40000129_r0_take_1) begin
        end
        if (blk40000130_r0_live) begin
        end
        if (blk40000131_r0_c0_commit) begin
        end
        if (blk40000132_r0_take_0) begin
        end
        if (blk40000132_r0_take_1) begin
        end
        if (blk40000133_r0_take_0) begin
        end
        if (blk40000133_r0_take_1) begin
        end
        if (blk40000135_r0_c8_active) begin
        end
        if (blk40000136_r0_c0_commit) begin
        end
        if (blk40000137_r0_live) begin
        end
    end
    if (arch_r4096_c0_we) arch_r4096 <= direct_out_b40000001_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4098_c0_we) arch_r4098 <= direct_out_b40000002_c0_s9_use_e0_exclude_c0_s9;
    if (arch_r4099_c0_we) arch_r4099 <= 1'd1;
    if (arch_r4100_c0_we) arch_r4100 <= direct_out_b40000002_c0_s7_use_e0_exclude_c0_s7;
    if (blk40000137_r0_live) arch_r4129 <= arch_wd_r4129_c0;
    if (arch_r4140_c0_we) arch_r4140 <= in_param_1;
    if (arch_r4141_c0_we) arch_r4141 <= direct_out_b40000003_c0_s3_use_e0_exclude_c0_s3;
    if (arch_r4142_c0_we) arch_r4142 <= direct_out_b40000003_c0_s4_use_e0_exclude_c0_s4;
    if (blk40000016_r0_c0_commit) arch_r4175 <= blk40000016_write_1_0_4175_data;
    if (arch_r4184_c0_we) arch_r4184 <= direct_out_b40000022_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r4185_c0_we) arch_r4185 <= direct_out_b40000022_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4186_c0_we) arch_r4186 <= direct_out_b40000022_c0_s9_use_e0_exclude_c0_s9;
    if (arch_r4187_c0_we) arch_r4187 <= direct_out_b40000022_c0_s6_use_e0_exclude_c0_s6;
    if (arch_r4188_c0_we) arch_r4188 <= direct_out_b40000022_c0_s11_use_e0_exclude_c0_s11;
    if (arch_r4196_c0_we) arch_r4196 <= direct_out_b40000027_c2_s1_use_e2_exclude_c2_s1;
    if (arch_r4197_c0_we) arch_r4197 <= direct_out_b40000028_c0_s5_use_e0_exclude_c0_s5;
    if (arch_r4198_c0_we) arch_r4198 <= direct_out_b40000028_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4199_c0_we) arch_r4199 <= arch_wd_r4199_c0;
    if (arch_r4201_c0_we) arch_r4201 <= direct_out_b40000028_c0_s4_use_e0_exclude_c0_s4;
    if (blk40000050_r0_live) arch_r4202 <= direct_out_b40000050_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4208_c0_we) arch_r4208 <= arch_wd_r4208_c0;
    if (blk40000050_r0_live) arch_r4209 <= direct_out_b40000050_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4223_c0_we) arch_r4223 <= direct_out_b40000037_c1_s0_use_e1_exclude_c1_s0;
    if (arch_r4226_c0_we) arch_r4226 <= arch_wd_r4226_c0;
    if (operator0_body_operator0_event1_s0) arch_r4227 <= rr_f33_i0_out_scalar_0;
    if (operator1_body_operator1_event1_s0) arch_r4229 <= rr_f33_i1_out_scalar_0;
    if (arch_r4264_c0_we) arch_r4264 <= direct_out_b40000053_c1_s3_use_e1_exclude_c1_s3;
    if (arch_r4340_c0_we) arch_r4340 <= endpoint7_valid;
    if (arch_r4342_c0_we) arch_r4342 <= direct_out_b40000080_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4343_c0_we) arch_r4343 <= direct_out_b40000080_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4344_c0_we) arch_r4344 <= direct_out_b40000080_c0_s3_use_e0_exclude_c0_s3;
    if (arch_r4355_c0_we) arch_r4355 <= direct_out_b40000081_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r4356_c0_we) arch_r4356 <= direct_out_b40000081_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4357_c0_we) arch_r4357 <= arch_wd_r4357_c0;
    if (arch_r4358_c0_we) arch_r4358 <= arch_wd_r4358_c0;
    if (arch_r4359_c0_we) arch_r4359 <= arch_wd_r4359_c0;
    if (arch_r4360_c0_we) arch_r4360 <= direct_out_b40000081_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4363_c0_we) arch_r4363 <= arch_wd_r4363_c0;
    if (arch_r4364_c0_we) arch_r4364 <= arch_wd_r4364_c0;
    if (arch_r4365_c0_we) arch_r4365 <= direct_out_b40000090_c8_s0_use_e8_exclude_c8_s0;
    if (arch_r4366_c0_we) arch_r4366 <= direct_out_b40000090_c0_s17_use_e0_exclude_c0_s17;
    if (arch_r4367_c0_we) arch_r4367 <= arch_wd_r4367_c0;
    if (arch_r4368_c0_we) arch_r4368 <= arch_wd_r4368_c0;
    if (arch_r4369_c0_we) arch_r4369 <= arch_wd_r4369_c0;
    if (arch_r4370_c0_we) arch_r4370 <= arch_wd_r4370_c0;
    if (arch_r4371_c0_we) arch_r4371 <= arch_wd_r4371_c0;
    if (arch_r4372_c0_we) arch_r4372 <= arch_wd_r4372_c0;
    if (arch_r4373_c0_we) arch_r4373 <= direct_out_b40000094_c0_s3_use_e0_exclude_c0_s3;
    if (arch_r4374_c0_we) arch_r4374 <= direct_out_b40000094_c3_s1_use_e3_exclude_c3_s1;
    if (arch_r4400_c0_we) arch_r4400 <= arch_wd_r4400_c0;
    if (arch_r4401_c0_we) arch_r4401 <= direct_out_b40000098_c0_s5_use_e0_exclude_c0_s5;
    if (arch_r4435_c0_we) arch_r4435 <= arch_wd_r4435_c0;
    if (arch_r4436_c0_we) arch_r4436 <= direct_out_b40000108_c0_s5_use_e0_exclude_c0_s5;
    if (arch_r4464_c0_we) arch_r4464 <= direct_out_b40000119_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4465_c0_we) arch_r4465 <= arch_wd_r4465_c0;
    if (arch_r4466_c0_we) arch_r4466 <= direct_out_b40000119_c0_s4_use_e0_exclude_c0_s4;
    if (arch_r4467_c0_we) arch_r4467 <= direct_out_b40000119_c0_s5_use_e0_exclude_c0_s5;
    if (arch_r4469_c0_we) arch_r4469 <= direct_out_b40000126_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r4470_c0_we) arch_r4470 <= direct_out_b40000126_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4471_c0_we) arch_r4471 <= direct_out_b40000126_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4480_c0_we) arch_r4480 <= direct_out_b40000129_c1_s3_use_e1_exclude_c1_s3;
    if (arch_r4633_c0_we) arch_r4633 <= direct_out_b40000005_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4683_c0_we) arch_r4683 <= direct_out_b40000016_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4695_c0_we) arch_r4695 <= direct_out_b40000018_c0_s3_use_e0_exclude_c0_s3;
    if (arch_r4788_c0_we) arch_r4788 <= direct_out_b40000036_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4820_c0_we) arch_r4820 <= direct_out_b40000038_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r4827_c0_we) arch_r4827 <= direct_out_b40000053_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4946_c0_we) arch_r4946 <= direct_out_b40000083_c0_s2_use_e0_exclude_c0_s2;
    if (blk40000097_r0_c0_commit) arch_r5043 <= blk40000097_write_1_0_5043_data;
    if (blk40000097_r0_c0_commit) arch_r5049 <= blk40000097_write_1_0_5049_data;
    if (arch_r5060_c0_we) arch_r5060 <= direct_out_b40000098_c0_s6_use_e0_exclude_c0_s6;
    if (blk40000107_r0_c0_commit) arch_r5077 <= blk40000107_write_1_0_5077_data;
    if (blk40000107_r0_c0_commit) arch_r5083 <= blk40000107_write_1_0_5083_data;
    if (arch_r5094_c0_we) arch_r5094 <= direct_out_b40000108_c0_s6_use_e0_exclude_c0_s6;
    if (arch_r5172_c0_we) arch_r5172 <= 2'd2;
    if (arch_r5173_c0_we) arch_r5173 <= direct_out_b40000132_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r5206_c0_we) arch_r5206 <= direct_out_b40000128_c0_s6_use_e0_exclude_c0_s6;
    if (arch_r5207_c0_we) arch_r5207 <= direct_out_b40000053_c0_s2_use_e0_exclude_c0_s2;
end

always @(posedge clk) begin
    if (capture_b27_c0_s2_enable_source_issue) lreg_b40000027_c0_s2_2 <= direct_out_b40000027_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b30_c0_s1_enable_source_issue) lreg_b40000030_c0_s1_1 <= direct_out_b40000030_c0_s1_use_e0_exclude_c0_s1;
    if (capture_b30_c1_s2_enable_source_issue) lreg_b40000030_c1_s2_2 <= direct_out_b40000030_c1_s2_use_e1_exclude_c1_s2;
    if (capture_b36_c0_s3_enable_source_issue) lreg_b40000036_c0_s3_3 <= direct_out_b40000036_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b36_c1_s2_enable_source_physical0_valid) lreg_b40000036_c1_s2_2 <= lreg_b40000036_c1_s2_2_wd;
    if (capture_b37_c0_s2_enable_source_issue) lreg_b40000037_c0_s2_2 <= direct_out_b40000037_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b37_c1_s2_enable_source_issue) lreg_b40000037_c1_s2_2 <= direct_out_b40000037_c1_s2_use_e1_exclude_c1_s2;
    if (capture_b38_c0_s1_enable_source_issue) lreg_b40000038_c0_s1_1 <= direct_out_b40000038_c0_s1_use_e0_exclude_c0_s1;
    if (capture_b56_c0_s2_enable_source_issue) lreg_b40000056_c0_s2_2 <= direct_out_b40000056_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b56_c0_s5_enable_source_issue) lreg_b40000056_c0_s5_5 <= direct_out_b40000056_c0_s5_use_e0_exclude_c0_s5;
    if (capture_b56_c0_s7_enable_source_issue) lreg_b40000056_c0_s7_7 <= direct_out_b40000056_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b56_c0_s9_enable_source_issue) lreg_b40000056_c0_s9_9 <= direct_out_b40000056_c0_s9_use_e0_exclude_c0_s9;
    if (capture_b56_c0_s11_enable_source_issue) lreg_b40000056_c0_s11_11 <= direct_out_b40000056_c0_s11_use_e0_exclude_c0_s11;
    if (capture_b56_c0_s13_enable_source_issue) lreg_b40000056_c0_s13_13 <= direct_out_b40000056_c0_s13_use_e0_exclude_c0_s13;
    if (capture_b56_c0_s15_enable_source_issue) lreg_b40000056_c0_s15_15 <= direct_out_b40000056_c0_s15_use_e0_exclude_c0_s15;
    if (capture_b56_c0_s17_enable_source_issue) lreg_b40000056_c0_s17_17 <= direct_out_b40000056_c0_s17_use_e0_exclude_c0_s17;
    if (capture_b56_c0_s20_enable_source_issue) lreg_b40000056_c0_s20_20 <= direct_out_b40000056_c0_s20_use_e0_exclude_c0_s20;
    if (capture_b56_c1_s2_enable_source_issue) lreg_b40000056_c1_s2_2 <= direct_out_b40000056_c1_s2_use_e1_exclude_c1_s2;
    if (capture_b66_c1_s0_enable_source_issue) lreg_b40000066_c1_s0_0 <= direct_out_b40000066_c1_s0_use_e1_exclude_c1_s0;
    if (capture_b83_c1_s0_enable_source_issue) lreg_b40000083_c1_s0_0 <= direct_out_b40000083_c1_s0_use_e1_exclude_c1_s0;
    if (capture_b83_c1_s2_enable_source_issue) lreg_b40000083_c1_s2_2 <= direct_out_b40000083_c1_s2_use_e1_exclude_c1_s2;
    if (capture_b90_c0_s4_enable_source_issue) lreg_b40000090_c0_s4_4 <= direct_out_b40000090_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b90_c0_s5_enable_source_issue) lreg_b40000090_c0_s5_5 <= direct_out_b40000090_c0_s5_use_e0_exclude_c0_s5;
    if (capture_b90_c0_s10_enable_source_issue) lreg_b40000090_c0_s10_10 <= direct_out_b40000090_c0_s10_use_e0_exclude_c0_s10;
    if (capture_b90_c0_s11_enable_source_issue) lreg_b40000090_c0_s11_11 <= direct_out_b40000090_c0_s11_use_e0_exclude_c0_s11;
    if (capture_b90_c0_s12_enable_source_issue) lreg_b40000090_c0_s12_12 <= direct_out_b40000090_c0_s12_use_e0_exclude_c0_s12;
    if (capture_b90_c0_s13_enable_source_issue) lreg_b40000090_c0_s13_13 <= direct_out_b40000090_c0_s13_use_e0_exclude_c0_s13;
    if (capture_b90_c0_s14_enable_source_issue) lreg_b40000090_c0_s14_14 <= direct_out_b40000090_c0_s14_use_e0_exclude_c0_s14;
    if (capture_b94_c0_s4_enable_source_issue) lreg_b40000094_c0_s4_4 <= direct_out_b40000094_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b94_c0_s5_enable_source_issue) lreg_b40000094_c0_s5_5 <= direct_out_b40000094_c0_s5_use_e0_exclude_c0_s5;
    if (capture_b94_c1_s2_enable_source_physical0_valid) lreg_b40000094_c1_s2_2 <= lreg_b40000094_c1_s2_2_wd;
    if (capture_b124_c0_s4_enable_source_issue) lreg_b40000124_c0_s4_4 <= direct_out_b40000124_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b124_c0_s5_enable_source_issue) lreg_b40000124_c0_s5_5 <= direct_out_b40000124_c0_s5_use_e0_exclude_c0_s5;
    if (capture_b124_c0_s7_enable_source_issue) lreg_b40000124_c0_s7_7 <= direct_out_b40000124_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b124_c2_s1_enable_source_issue) lreg_b40000124_c2_s1_1 <= direct_out_b40000124_c2_s1_use_e2_exclude_c2_s1;
    if (capture_b124_c3_s3_enable_source_issue) lreg_b40000124_c3_s3_3 <= direct_out_b40000124_c3_s3_use_e3_exclude_c3_s3;
    if (capture_b132_c0_s2_enable_source_issue) lreg_b40000132_c0_s2_2 <= direct_out_b40000132_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b132_c0_s3_enable_source_issue) lreg_b40000132_c0_s3_3 <= direct_out_b40000132_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b132_c0_s4_enable_source_issue) lreg_b40000132_c0_s4_4 <= direct_out_b40000132_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b132_c0_s5_enable_source_issue) lreg_b40000132_c0_s5_5 <= direct_out_b40000132_c0_s5_use_e0_exclude_c0_s5;
    if (capture_b132_c0_s6_enable_source_issue) lreg_b40000132_c0_s6_6 <= direct_out_b40000132_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b132_c0_s7_enable_source_issue) lreg_b40000132_c0_s7_7 <= direct_out_b40000132_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b132_c0_s8_enable_source_issue) lreg_b40000132_c0_s8_8 <= direct_out_b40000132_c0_s8_use_e0_exclude_c0_s8;
    if (capture_b133_c0_s3_enable_source_issue) lreg_b40000133_c0_s3_3 <= direct_out_b40000133_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b133_c0_s4_enable_source_issue) lreg_b40000133_c0_s4_4 <= direct_out_b40000133_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b133_c0_s5_enable_source_issue) lreg_b40000133_c0_s5_5 <= direct_out_b40000133_c0_s5_use_e0_exclude_c0_s5;
    if (capture_b133_c0_s6_enable_source_issue) lreg_b40000133_c0_s6_6 <= direct_out_b40000133_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b133_c0_s7_enable_source_issue) lreg_b40000133_c0_s7_7 <= direct_out_b40000133_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b133_c0_s8_enable_source_issue) lreg_b40000133_c0_s8_8 <= direct_out_b40000133_c0_s8_use_e0_exclude_c0_s8;
    if (capture_b133_c0_s9_enable_source_issue) lreg_b40000133_c0_s9_9 <= direct_out_b40000133_c0_s9_use_e0_exclude_c0_s9;
    if (capture_b135_c0_s3_enable_source_issue) lreg_b40000135_c0_s3_3 <= direct_out_b40000135_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b135_c0_s4_enable_source_issue) lreg_b40000135_c0_s4_4 <= direct_out_b40000135_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b135_c0_s5_enable_source_issue) lreg_b40000135_c0_s5_5 <= direct_out_b40000135_c0_s5_use_e0_exclude_c0_s5;
    if (capture_b135_c0_s6_enable_source_issue) lreg_b40000135_c0_s6_6 <= direct_out_b40000135_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b135_c0_s7_enable_source_issue) lreg_b40000135_c0_s7_7 <= direct_out_b40000135_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b135_c0_s8_enable_source_issue) lreg_b40000135_c0_s8_8 <= direct_out_b40000135_c0_s8_use_e0_exclude_c0_s8;
    if (capture_b135_c0_s9_enable_source_issue) lreg_b40000135_c0_s9_9 <= direct_out_b40000135_c0_s9_use_e0_exclude_c0_s9;
end

endmodule
