// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000027_service20_start (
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
    output [31:0] stream_pin_endpoint2_field7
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
    string siderix_stream_a;
    string siderix_stream_b;
    string siderix_stream_output;
    `endif
    // M14 kernel interface contract:
//   param `a` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `a`
//   param `b` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `b`
//   param `output` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `output`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg launch_seen_q = 1'd0;
reg blk46000001_r0_token_q = 1'd0;
reg blk46000002_r0_token_q = 1'd0;
reg blk46000004_r0_token_q = 1'd0;
reg blk46000006_r0_token_q = 1'd0;
reg blk46000008_r0_token_q = 1'd0;
reg blk46000009_r0_token_q = 1'd0;
reg blk46000010_r0_token_q = 1'd0;
reg blk46000012_r0_token_q = 1'd0;
reg stream_capture_b6_c1_p0_full_r0 = 1'd0;
reg stream_capture_b9_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b4_c1_p1_full_r0 = 1'd0;
reg stream_capture_b10_c1_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg [1:0] scalar_stage_r0 = 2'd0;
wire blk46000001_r0_live = blk46000001_r0_token_q;
wire [1:0] blk46000001_commit = {1'd0, blk46000001_r0_live};
wire blk46000002_r0_live = blk46000002_r0_token_q;
wire [1:0] blk46000002_commit = {1'd0, blk46000002_r0_live};
wire direct_out_b46000002_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint2_offer_credit);
wire blk46000002_c0_branch_0f_use_e0 = (!direct_out_b46000002_c0_s2_use_e0_exclude_c0_s2);
wire blk46000002_c0_branch_1t_use_e0;
wire blk46000002_c0_branch_1f_use_e0;
wire blk46000004_r0_live = blk46000004_r0_token_q;
wire blk46000004_r0_c0_active = (blk46000004_r0_live & (!(|scalar_stage_r0)));
wire blk46000004_r0_c1_active = (blk46000004_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk46000004_r0_c2_active = (blk46000004_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire [2:0] blk46000004_commit = {blk46000004_r0_c2_active, blk46000004_r0_c1_active, blk46000004_r0_c0_active};
wire blk46000004_c2_branch_use_e2;
wire blk46000006_r0_live = blk46000006_r0_token_q;
wire blk46000006_r0_c0_active = (blk46000006_r0_live & (!(|scalar_stage_r0)));
wire blk46000006_r0_c1_active = (blk46000006_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk46000006_r0_c2_active = (blk46000006_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire [2:0] blk46000006_commit = {blk46000006_r0_c2_active, blk46000006_r0_c1_active, blk46000006_r0_c0_active};
wire blk46000006_c2_branch_use_e2;
wire blk46000008_r0_live = blk46000008_r0_token_q;
wire blk46000008_r0_c0_commit = (blk46000008_r0_live & stream_pin_endpoint2_available);
wire blk46000009_r0_live = blk46000009_r0_token_q;
wire blk46000009_r0_c0_active = (blk46000009_r0_live & (!(|scalar_stage_r0)));
wire blk46000009_r0_c1_active = (blk46000009_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk46000009_r0_c2_active = (blk46000009_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire [2:0] blk46000009_commit = {blk46000009_r0_c2_active, blk46000009_r0_c1_active, blk46000009_r0_c0_active};
wire blk46000009_c2_branch_use_e2;
wire blk46000009_c2_branch_0f_use_e2;
wire blk46000010_r0_live = blk46000010_r0_token_q;
wire blk46000010_r0_c0_active = (blk46000010_r0_live & (!(|scalar_stage_r0)));
wire blk46000010_r0_c1_active = (blk46000010_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk46000010_r0_c2_active = (blk46000010_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire [2:0] blk46000010_commit = {blk46000010_r0_c2_active, blk46000010_r0_c1_active, blk46000010_r0_c0_active};
wire blk46000010_c2_branch_use_e2;
wire blk46000010_c2_branch_0f_use_e2;
wire blk46000012_r0_live = blk46000012_r0_token_q;
wire blk46000002_r0_take_0 = (blk46000002_r0_live & direct_out_b46000002_c0_s2_use_e0_exclude_c0_s2);
wire blk46000002_r0_take_1 = ((blk46000002_r0_live & blk46000002_c0_branch_0f_use_e0) & blk46000002_c0_branch_1t_use_e0);
wire blk46000002_r0_take_2 = ((blk46000002_r0_live & blk46000002_c0_branch_0f_use_e0) & blk46000002_c0_branch_1f_use_e0);
wire blk46000004_r0_take_0 = (blk46000004_r0_c2_active & blk46000004_c2_branch_use_e2);
wire blk46000004_r0_take_1 = (blk46000004_r0_c2_active & (!blk46000004_c2_branch_use_e2));
wire blk46000006_r0_take_0 = (blk46000006_r0_c2_active & blk46000006_c2_branch_use_e2);
wire blk46000006_r0_take_1 = (blk46000006_r0_c2_active & (!blk46000006_c2_branch_use_e2));
wire blk46000009_r0_take_0 = (blk46000009_r0_c2_active & blk46000009_c2_branch_use_e2);
wire blk46000009_r0_take_1 = (blk46000009_r0_c2_active & blk46000009_c2_branch_0f_use_e2);
wire blk46000010_r0_take_0 = (blk46000010_r0_c2_active & blk46000010_c2_branch_use_e2);
wire blk46000010_r0_take_1 = (blk46000010_r0_c2_active & blk46000010_c2_branch_0f_use_e2);
wire blk46000004_r0_reset = (blk46000002_r0_take_2 | (blk46000004_r0_take_0 | blk46000004_r0_take_1));
wire blk46000006_r0_reset = (blk46000002_r0_take_1 | (blk46000006_r0_take_0 | blk46000006_r0_take_1));
wire blk46000009_r0_reset = (blk46000004_r0_take_0 | (blk46000009_r0_take_0 | blk46000009_r0_take_1));
wire blk46000010_r0_reset = (blk46000006_r0_take_0 | (blk46000010_r0_take_0 | blk46000010_r0_take_1));
wire stream_capture_b6_c1_p0_take_r0;
wire stream_capture_b6_c1_p0_present = (blk46000006_r0_c1_active & (stream_capture_b6_c1_p0_full_r0 | stream_capture_b6_c1_p0_take_r0));
wire stream_capture_b6_c1_p0_write = ((blk46000006_r0_c1_active & (!(stream_capture_b6_c1_p0_full_r0 | stream_capture_b6_c1_p0_take_r0))) | stream_capture_b6_c1_p0_take_r0);
wire stream_capture_b9_c1_p0_take_r0;
wire stream_capture_b9_c1_p0_present = (blk46000009_r0_c1_active & (stream_capture_b9_c1_p0_full_r0 | stream_capture_b9_c1_p0_take_r0));
wire stream_capture_b9_c1_p0_write = ((blk46000009_r0_c1_active & (!(stream_capture_b9_c1_p0_full_r0 | stream_capture_b9_c1_p0_take_r0))) | stream_capture_b9_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b4_c1_p1_take_r0;
wire stream_capture_b4_c1_p1_present = (blk46000004_r0_c1_active & (stream_capture_b4_c1_p1_full_r0 | stream_capture_b4_c1_p1_take_r0));
wire stream_capture_b4_c1_p1_write = ((blk46000004_r0_c1_active & (!(stream_capture_b4_c1_p1_full_r0 | stream_capture_b4_c1_p1_take_r0))) | stream_capture_b4_c1_p1_take_r0);
wire stream_capture_b10_c1_p1_take_r0;
wire stream_capture_b10_c1_p1_present = (blk46000010_r0_c1_active & (stream_capture_b10_c1_p1_full_r0 | stream_capture_b10_c1_p1_take_r0));
wire stream_capture_b10_c1_p1_write = ((blk46000010_r0_c1_active & (!(stream_capture_b10_c1_p1_full_r0 | stream_capture_b10_c1_p1_take_r0))) | stream_capture_b10_c1_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire [31:0] stream_payload_b8_c0_p2_r0_f0;
wire [31:0] stream_payload_b8_c0_p2_r0_f1;
wire [31:0] stream_payload_b8_c0_p2_r0_f2;
wire [31:0] stream_payload_b8_c0_p2_r0_f3;
wire [31:0] stream_payload_b8_c0_p2_r0_f4;
wire [31:0] stream_payload_b8_c0_p2_r0_f5;
wire [31:0] stream_payload_b8_c0_p2_r0_f6;
wire [31:0] stream_payload_b8_c0_p2_r0_f7;
wire [31:0] blk46000004_write_1_1_4097_data = (stream_capture_b4_c1_p1_take_r0 ? stream_pin_endpoint1_ingress0[31:0] : 32'd0);
wire [31:0] blk46000004_write_1_1_4180_data = (stream_capture_b4_c1_p1_take_r0 ? stream_pin_endpoint1_ingress1[31:0] : 32'd0);
wire [31:0] blk46000004_write_1_1_4181_data = (stream_capture_b4_c1_p1_take_r0 ? stream_pin_endpoint1_ingress2[31:0] : 32'd0);
wire [31:0] blk46000004_write_1_1_4182_data = (stream_capture_b4_c1_p1_take_r0 ? stream_pin_endpoint1_ingress3[31:0] : 32'd0);
wire [31:0] blk46000004_write_1_1_4183_data = (stream_capture_b4_c1_p1_take_r0 ? stream_pin_endpoint1_ingress4[31:0] : 32'd0);
wire [31:0] blk46000004_write_1_1_4184_data = (stream_capture_b4_c1_p1_take_r0 ? stream_pin_endpoint1_ingress5[31:0] : 32'd0);
wire [31:0] blk46000004_write_1_1_4185_data = (stream_capture_b4_c1_p1_take_r0 ? stream_pin_endpoint1_ingress6[31:0] : 32'd0);
wire [31:0] blk46000004_write_1_1_4186_data = (stream_capture_b4_c1_p1_take_r0 ? stream_pin_endpoint1_ingress7[31:0] : 32'd0);
wire [31:0] blk46000006_write_1_1_4105_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk46000006_write_1_1_4163_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk46000006_write_1_1_4164_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk46000006_write_1_1_4165_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk46000006_write_1_1_4166_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk46000006_write_1_1_4167_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk46000006_write_1_1_4168_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk46000006_write_1_1_4169_data = (stream_capture_b6_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk46000009_write_1_1_4124_data = (stream_capture_b9_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk46000009_write_1_1_4189_data = (stream_capture_b9_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk46000009_write_1_1_4190_data = (stream_capture_b9_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk46000009_write_1_1_4191_data = (stream_capture_b9_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk46000009_write_1_1_4192_data = (stream_capture_b9_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk46000009_write_1_1_4193_data = (stream_capture_b9_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk46000009_write_1_1_4194_data = (stream_capture_b9_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk46000009_write_1_1_4195_data = (stream_capture_b9_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk46000010_write_1_1_4133_data = (stream_capture_b10_c1_p1_take_r0 ? stream_pin_endpoint1_ingress0[31:0] : 32'd0);
wire [31:0] blk46000010_write_1_1_4172_data = (stream_capture_b10_c1_p1_take_r0 ? stream_pin_endpoint1_ingress1[31:0] : 32'd0);
wire [31:0] blk46000010_write_1_1_4173_data = (stream_capture_b10_c1_p1_take_r0 ? stream_pin_endpoint1_ingress2[31:0] : 32'd0);
wire [31:0] blk46000010_write_1_1_4174_data = (stream_capture_b10_c1_p1_take_r0 ? stream_pin_endpoint1_ingress3[31:0] : 32'd0);
wire [31:0] blk46000010_write_1_1_4175_data = (stream_capture_b10_c1_p1_take_r0 ? stream_pin_endpoint1_ingress4[31:0] : 32'd0);
wire [31:0] blk46000010_write_1_1_4176_data = (stream_capture_b10_c1_p1_take_r0 ? stream_pin_endpoint1_ingress5[31:0] : 32'd0);
wire [31:0] blk46000010_write_1_1_4177_data = (stream_capture_b10_c1_p1_take_r0 ? stream_pin_endpoint1_ingress6[31:0] : 32'd0);
wire [31:0] blk46000010_write_1_1_4178_data = (stream_capture_b10_c1_p1_take_r0 ? stream_pin_endpoint1_ingress7[31:0] : 32'd0);
wire [31:0] arch_w_r4113_c0_0_value = (stream_capture_b4_c1_p1_write ? blk46000004_write_1_1_4097_data : blk46000006_write_1_1_4105_data);
wire arch_w_r4113_c0_0_valid = (stream_capture_b4_c1_p1_write | stream_capture_b6_c1_p0_write);
wire [31:0] arch_w_r4113_c0_1_value = (stream_capture_b9_c1_p0_write ? blk46000009_write_1_1_4124_data : blk46000010_write_1_1_4133_data);
wire arch_w_r4113_c0_1_valid = (stream_capture_b9_c1_p0_write | stream_capture_b10_c1_p1_write);
wire [31:0] arch_w_r4113_c0_2_value = (arch_w_r4113_c0_0_valid ? arch_w_r4113_c0_0_value : arch_w_r4113_c0_1_value);
wire arch_w_r4113_c0_2_valid = (arch_w_r4113_c0_0_valid | arch_w_r4113_c0_1_valid);
wire [31:0] arch_w_r4114_c0_0_value = (stream_capture_b4_c1_p1_write ? blk46000004_write_1_1_4180_data : blk46000006_write_1_1_4163_data);
wire arch_w_r4114_c0_0_valid = (stream_capture_b4_c1_p1_write | stream_capture_b6_c1_p0_write);
wire [31:0] arch_w_r4114_c0_1_value = (stream_capture_b9_c1_p0_write ? blk46000009_write_1_1_4189_data : blk46000010_write_1_1_4172_data);
wire arch_w_r4114_c0_1_valid = (stream_capture_b9_c1_p0_write | stream_capture_b10_c1_p1_write);
wire [31:0] arch_w_r4114_c0_2_value = (arch_w_r4114_c0_0_valid ? arch_w_r4114_c0_0_value : arch_w_r4114_c0_1_value);
wire arch_w_r4114_c0_2_valid = (arch_w_r4114_c0_0_valid | arch_w_r4114_c0_1_valid);
wire [31:0] arch_w_r4115_c0_0_value = (stream_capture_b4_c1_p1_write ? blk46000004_write_1_1_4181_data : blk46000006_write_1_1_4164_data);
wire arch_w_r4115_c0_0_valid = (stream_capture_b4_c1_p1_write | stream_capture_b6_c1_p0_write);
wire [31:0] arch_w_r4115_c0_1_value = (stream_capture_b9_c1_p0_write ? blk46000009_write_1_1_4190_data : blk46000010_write_1_1_4173_data);
wire arch_w_r4115_c0_1_valid = (stream_capture_b9_c1_p0_write | stream_capture_b10_c1_p1_write);
wire [31:0] arch_w_r4115_c0_2_value = (arch_w_r4115_c0_0_valid ? arch_w_r4115_c0_0_value : arch_w_r4115_c0_1_value);
wire arch_w_r4115_c0_2_valid = (arch_w_r4115_c0_0_valid | arch_w_r4115_c0_1_valid);
wire [31:0] arch_w_r4116_c0_0_value = (stream_capture_b4_c1_p1_write ? blk46000004_write_1_1_4182_data : blk46000006_write_1_1_4165_data);
wire arch_w_r4116_c0_0_valid = (stream_capture_b4_c1_p1_write | stream_capture_b6_c1_p0_write);
wire [31:0] arch_w_r4116_c0_1_value = (stream_capture_b9_c1_p0_write ? blk46000009_write_1_1_4191_data : blk46000010_write_1_1_4174_data);
wire arch_w_r4116_c0_1_valid = (stream_capture_b9_c1_p0_write | stream_capture_b10_c1_p1_write);
wire [31:0] arch_w_r4116_c0_2_value = (arch_w_r4116_c0_0_valid ? arch_w_r4116_c0_0_value : arch_w_r4116_c0_1_value);
wire arch_w_r4116_c0_2_valid = (arch_w_r4116_c0_0_valid | arch_w_r4116_c0_1_valid);
wire [31:0] arch_w_r4117_c0_0_value = (stream_capture_b4_c1_p1_write ? blk46000004_write_1_1_4183_data : blk46000006_write_1_1_4166_data);
wire arch_w_r4117_c0_0_valid = (stream_capture_b4_c1_p1_write | stream_capture_b6_c1_p0_write);
wire [31:0] arch_w_r4117_c0_1_value = (stream_capture_b9_c1_p0_write ? blk46000009_write_1_1_4192_data : blk46000010_write_1_1_4175_data);
wire arch_w_r4117_c0_1_valid = (stream_capture_b9_c1_p0_write | stream_capture_b10_c1_p1_write);
wire [31:0] arch_w_r4117_c0_2_value = (arch_w_r4117_c0_0_valid ? arch_w_r4117_c0_0_value : arch_w_r4117_c0_1_value);
wire arch_w_r4117_c0_2_valid = (arch_w_r4117_c0_0_valid | arch_w_r4117_c0_1_valid);
wire [31:0] arch_w_r4118_c0_0_value = (stream_capture_b4_c1_p1_write ? blk46000004_write_1_1_4184_data : blk46000006_write_1_1_4167_data);
wire arch_w_r4118_c0_0_valid = (stream_capture_b4_c1_p1_write | stream_capture_b6_c1_p0_write);
wire [31:0] arch_w_r4118_c0_1_value = (stream_capture_b9_c1_p0_write ? blk46000009_write_1_1_4193_data : blk46000010_write_1_1_4176_data);
wire arch_w_r4118_c0_1_valid = (stream_capture_b9_c1_p0_write | stream_capture_b10_c1_p1_write);
wire [31:0] arch_w_r4118_c0_2_value = (arch_w_r4118_c0_0_valid ? arch_w_r4118_c0_0_value : arch_w_r4118_c0_1_value);
wire arch_w_r4118_c0_2_valid = (arch_w_r4118_c0_0_valid | arch_w_r4118_c0_1_valid);
wire [31:0] arch_w_r4119_c0_0_value = (stream_capture_b4_c1_p1_write ? blk46000004_write_1_1_4185_data : blk46000006_write_1_1_4168_data);
wire arch_w_r4119_c0_0_valid = (stream_capture_b4_c1_p1_write | stream_capture_b6_c1_p0_write);
wire [31:0] arch_w_r4119_c0_1_value = (stream_capture_b9_c1_p0_write ? blk46000009_write_1_1_4194_data : blk46000010_write_1_1_4177_data);
wire arch_w_r4119_c0_1_valid = (stream_capture_b9_c1_p0_write | stream_capture_b10_c1_p1_write);
wire [31:0] arch_w_r4119_c0_2_value = (arch_w_r4119_c0_0_valid ? arch_w_r4119_c0_0_value : arch_w_r4119_c0_1_value);
wire arch_w_r4119_c0_2_valid = (arch_w_r4119_c0_0_valid | arch_w_r4119_c0_1_valid);
wire [31:0] arch_w_r4120_c0_0_value = (stream_capture_b4_c1_p1_write ? blk46000004_write_1_1_4186_data : blk46000006_write_1_1_4169_data);
wire arch_w_r4120_c0_0_valid = (stream_capture_b4_c1_p1_write | stream_capture_b6_c1_p0_write);
wire [31:0] arch_w_r4120_c0_1_value = (stream_capture_b9_c1_p0_write ? blk46000009_write_1_1_4195_data : blk46000010_write_1_1_4178_data);
wire arch_w_r4120_c0_1_valid = (stream_capture_b9_c1_p0_write | stream_capture_b10_c1_p1_write);
wire [31:0] arch_w_r4120_c0_2_value = (arch_w_r4120_c0_0_valid ? arch_w_r4120_c0_0_value : arch_w_r4120_c0_1_value);
wire arch_w_r4120_c0_2_valid = (arch_w_r4120_c0_0_valid | arch_w_r4120_c0_1_valid);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg arch_r4096;
initial arch_r4096 = 0;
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
reg [31:0] arch_r4119;
initial arch_r4119 = 0;
reg [31:0] arch_r4120;
initial arch_r4120 = 0;
reg arch_r4121;
initial arch_r4121 = 0;
reg arch_r4123;
initial arch_r4123 = 0;
reg arch_r4132;
initial arch_r4132 = 0;
reg arch_r4160;
initial arch_r4160 = 0;
reg arch_r4170;
initial arch_r4170 = 0;
reg arch_r4187;
initial arch_r4187 = 0;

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
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = blk46000008_r0_live;
assign stream_pin_endpoint2_enqueue = blk46000008_r0_c0_commit;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = stream_payload_b8_c0_p2_r0_f0;
assign stream_pin_endpoint2_field1 = stream_payload_b8_c0_p2_r0_f1;
assign stream_pin_endpoint2_field2 = stream_payload_b8_c0_p2_r0_f2;
assign stream_pin_endpoint2_field3 = stream_payload_b8_c0_p2_r0_f3;
assign stream_pin_endpoint2_field4 = stream_payload_b8_c0_p2_r0_f4;
assign stream_pin_endpoint2_field5 = stream_payload_b8_c0_p2_r0_f5;
assign stream_pin_endpoint2_field6 = stream_payload_b8_c0_p2_r0_f6;
assign stream_pin_endpoint2_field7 = stream_payload_b8_c0_p2_r0_f7;
wire direct_out_b46000001_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{31{1'b0}}, arch_r4096}) != $unsigned(32'd1));
assign blk46000002_c0_branch_1t_use_e0 = arch_r4160;
assign blk46000002_c0_branch_1f_use_e0 = (!arch_r4160);
assign blk46000004_c2_branch_use_e2 = (!arch_r4187);
assign blk46000006_c2_branch_use_e2 = (!arch_r4170);
wire direct_out_b46000008_c0_s0_use_e0_exclude_c0_s0 = (!arch_r4121);
assign blk46000009_c2_branch_use_e2 = arch_r4123;
assign blk46000009_c2_branch_0f_use_e2 = (!arch_r4123);
assign blk46000010_c2_branch_use_e2 = arch_r4132;
assign blk46000010_c2_branch_0f_use_e2 = (!arch_r4132);
assign stream_capture_b6_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_capture_b9_c1_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(1'd1)));
wire input_capture_p0_next_owner = (((!(((!((!input_capture_p0_owner_q) | ($unsigned(input_capture_p0_owner_q) == $unsigned(1'd1)))) & (endpoint0_ready & (!endpoint0_handshake))) | blk46000006_r0_c0_active)) & blk46000009_r0_c0_active) ? 1'd1 : (((!((!((!input_capture_p0_owner_q) | ($unsigned(input_capture_p0_owner_q) == $unsigned(1'd1)))) & (endpoint0_ready & (!endpoint0_handshake)))) & blk46000006_r0_c0_active) ? 1'd0 : input_capture_p0_owner_q));
assign stream_capture_b4_c1_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
assign stream_capture_b10_c1_p1_take_r0 = (endpoint1_handshake & ($unsigned(input_capture_p1_owner_q) == $unsigned(1'd1)));
wire input_capture_p1_next_owner = (((!(((!((!input_capture_p1_owner_q) | ($unsigned(input_capture_p1_owner_q) == $unsigned(1'd1)))) & (endpoint1_ready & (!endpoint1_handshake))) | blk46000004_r0_c0_active)) & blk46000010_r0_c0_active) ? 1'd1 : (((!((!((!input_capture_p1_owner_q) | ($unsigned(input_capture_p1_owner_q) == $unsigned(1'd1)))) & (endpoint1_ready & (!endpoint1_handshake)))) & blk46000004_r0_c0_active) ? 1'd0 : input_capture_p1_owner_q));
assign stream_payload_b8_c0_p2_r0_f0 = arch_r4113;
assign stream_payload_b8_c0_p2_r0_f1 = arch_r4114;
assign stream_payload_b8_c0_p2_r0_f2 = arch_r4115;
assign stream_payload_b8_c0_p2_r0_f3 = arch_r4116;
assign stream_payload_b8_c0_p2_r0_f4 = arch_r4117;
assign stream_payload_b8_c0_p2_r0_f5 = arch_r4118;
assign stream_payload_b8_c0_p2_r0_f6 = arch_r4119;
assign stream_payload_b8_c0_p2_r0_f7 = arch_r4120;
always @(posedge clk) begin
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk46000001_r0_token_q <= 1'd0;
    else blk46000001_r0_token_q <= ((blk46000008_r0_c0_commit | (blk46000001_r0_token_q & (!blk46000001_r0_live))) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk46000002_r0_token_q <= 1'd0;
    else blk46000002_r0_token_q <= ((blk46000001_r0_live | blk46000012_r0_live) | (blk46000002_r0_token_q & (!((blk46000002_r0_take_0 | blk46000002_r0_take_1) | blk46000002_r0_take_2))));
    if (!rst_n) blk46000004_r0_token_q <= 1'd0;
    else blk46000004_r0_token_q <= (blk46000002_r0_take_2 | (blk46000004_r0_token_q & (!(blk46000004_r0_take_0 | blk46000004_r0_take_1))));
    if (!rst_n) blk46000006_r0_token_q <= 1'd0;
    else blk46000006_r0_token_q <= (blk46000002_r0_take_1 | (blk46000006_r0_token_q & (!(blk46000006_r0_take_0 | blk46000006_r0_take_1))));
    if (!rst_n) blk46000008_r0_token_q <= 1'd0;
    else blk46000008_r0_token_q <= ((((blk46000004_r0_take_1 | blk46000006_r0_take_1) | blk46000009_r0_take_0) | blk46000010_r0_take_0) | (blk46000008_r0_token_q & (!blk46000008_r0_c0_commit)));
    if (!rst_n) blk46000009_r0_token_q <= 1'd0;
    else blk46000009_r0_token_q <= (blk46000004_r0_take_0 | (blk46000009_r0_token_q & (!(blk46000009_r0_take_0 | blk46000009_r0_take_1))));
    if (!rst_n) blk46000010_r0_token_q <= 1'd0;
    else blk46000010_r0_token_q <= (blk46000006_r0_take_0 | (blk46000010_r0_token_q & (!(blk46000010_r0_take_0 | blk46000010_r0_take_1))));
    if (!rst_n) blk46000012_r0_token_q <= 1'd0;
    else blk46000012_r0_token_q <= (((blk46000002_r0_take_0 | blk46000009_r0_take_1) | blk46000010_r0_take_1) | (blk46000012_r0_token_q & (!blk46000012_r0_live)));
    if (!rst_n) stream_capture_b6_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b6_c1_p0_full_r0 <= ((stream_capture_b6_c1_p0_full_r0 | stream_capture_b6_c1_p0_take_r0) & (!blk46000006_r0_c1_active));
    if (!rst_n) stream_capture_b9_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b9_c1_p0_full_r0 <= ((stream_capture_b9_c1_p0_full_r0 | stream_capture_b9_c1_p0_take_r0) & (!blk46000009_r0_c1_active));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((((!((!input_capture_p0_owner_q) | ($unsigned(input_capture_p0_owner_q) == $unsigned(1'd1)))) & (endpoint0_ready & (!endpoint0_handshake))) | blk46000006_r0_c0_active) | blk46000009_r0_c0_active);
    if (!rst_n) stream_capture_b4_c1_p1_full_r0 <= 1'd0;
    else stream_capture_b4_c1_p1_full_r0 <= ((stream_capture_b4_c1_p1_full_r0 | stream_capture_b4_c1_p1_take_r0) & (!blk46000004_r0_c1_active));
    if (!rst_n) stream_capture_b10_c1_p1_full_r0 <= 1'd0;
    else stream_capture_b10_c1_p1_full_r0 <= ((stream_capture_b10_c1_p1_full_r0 | stream_capture_b10_c1_p1_take_r0) & (!blk46000010_r0_c1_active));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((((!((!input_capture_p1_owner_q) | ($unsigned(input_capture_p1_owner_q) == $unsigned(1'd1)))) & (endpoint1_ready & (!endpoint1_handshake))) | blk46000004_r0_c0_active) | blk46000010_r0_c0_active);
    if (!rst_n) scalar_stage_r0 <= 2'd0;
    else scalar_stage_r0 <= ((((blk46000004_r0_reset | blk46000006_r0_reset) | blk46000009_r0_reset) | blk46000010_r0_reset) ? 2'd0 : (((((blk46000004_r0_live & (blk46000004_r0_live & (!blk46000004_r0_c2_active))) | (blk46000006_r0_live & (blk46000006_r0_live & (!blk46000006_r0_c2_active)))) | (blk46000009_r0_live & (blk46000009_r0_live & (!blk46000009_r0_c2_active)))) | (blk46000010_r0_live & (blk46000010_r0_live & (!blk46000010_r0_c2_active)))) ? (scalar_stage_r0 + 2'd1) : scalar_stage_r0));
end

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk46000002_commit[0])) begin
    if (siderix_stream_output == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_output, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_output, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk46000004_commit[1])) begin
    if (siderix_stream_b == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_b, $unsigned(stream_capture_b4_c1_p1_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_b, $unsigned(stream_capture_b4_c1_p1_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk46000006_commit[1])) begin
    if (siderix_stream_a == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_a, $unsigned(stream_capture_b6_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_a, $unsigned(stream_capture_b6_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk46000009_commit[1])) begin
    if (siderix_stream_a == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_a, $unsigned(stream_capture_b9_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_a, $unsigned(stream_capture_b9_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk46000010_commit[1])) begin
    if (siderix_stream_b == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_b, $unsigned(stream_capture_b10_c1_p1_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_b, $unsigned(stream_capture_b10_c1_p1_present), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk46000008_r0_live && blk46000008_r0_c0_commit);
wire arch_r4121_c0_we = ((((blk46000004_r0_live && blk46000004_r0_take_1) || (blk46000006_r0_live && blk46000006_r0_take_1)) || (blk46000009_r0_live && blk46000009_commit[0])) || (blk46000010_r0_live && blk46000010_commit[0]));
reg arch_wd_r4121_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk46000004_r0_live && (blk46000004_r0_take_1))): arch_wd_r4121_c0 = (1'd1);
        ((blk46000006_r0_live && (blk46000006_r0_take_1))): arch_wd_r4121_c0 = (1'd0);
        ((blk46000009_r0_live && (blk46000009_commit[0]))): arch_wd_r4121_c0 = (1'd0);
        ((blk46000010_r0_live && (blk46000010_commit[0]))): arch_wd_r4121_c0 = (1'd1);
        default: arch_wd_r4121_c0 = 'bx;
    endcase
end
wire arch_r4123_c0_we = (blk46000009_r0_live && blk46000009_commit[1]);
wire arch_r4132_c0_we = (blk46000010_r0_live && blk46000010_commit[1]);
wire arch_r4160_c0_we = (blk46000001_r0_live && blk46000001_commit[0]);
wire arch_r4170_c0_we = (blk46000006_r0_live && blk46000006_commit[1]);
wire arch_r4187_c0_we = (blk46000004_r0_live && blk46000004_commit[1]);

always @(posedge clk) begin
    if (!rst_n) begin
        arch_r4096 <= 0;
        arch_r4113 <= 0;
        arch_r4114 <= 0;
        arch_r4115 <= 0;
        arch_r4116 <= 0;
        arch_r4117 <= 0;
        arch_r4118 <= 0;
        arch_r4119 <= 0;
        arch_r4120 <= 0;
        arch_r4121 <= 0;
    end else begin
        if (blk46000001_r0_live) begin
        end
        if (blk46000002_r0_live) begin
        end
        if (blk46000004_r0_live) begin
        end
        if (blk46000006_r0_live) begin
        end
        if (blk46000008_r0_live) begin
        end
        if (blk46000009_r0_live) begin
        end
        if (blk46000010_r0_live) begin
        end
        if (blk46000012_r0_live) begin
        end
        if (arch_r4096_c0_we) arch_r4096 <= direct_out_b46000008_c0_s0_use_e0_exclude_c0_s0;
        if (arch_w_r4113_c0_2_valid) arch_r4113 <= arch_w_r4113_c0_2_value;
        if (arch_w_r4114_c0_2_valid) arch_r4114 <= arch_w_r4114_c0_2_value;
        if (arch_w_r4115_c0_2_valid) arch_r4115 <= arch_w_r4115_c0_2_value;
        if (arch_w_r4116_c0_2_valid) arch_r4116 <= arch_w_r4116_c0_2_value;
        if (arch_w_r4117_c0_2_valid) arch_r4117 <= arch_w_r4117_c0_2_value;
        if (arch_w_r4118_c0_2_valid) arch_r4118 <= arch_w_r4118_c0_2_value;
        if (arch_w_r4119_c0_2_valid) arch_r4119 <= arch_w_r4119_c0_2_value;
        if (arch_w_r4120_c0_2_valid) arch_r4120 <= arch_w_r4120_c0_2_value;
        if (arch_r4121_c0_we) arch_r4121 <= arch_wd_r4121_c0;
        if (blk46000001_r0_live) begin
        end
        if (blk46000002_r0_take_0) begin
        end
        if (blk46000002_r0_take_1) begin
        end
        if (blk46000002_r0_take_2) begin
        end
        if (blk46000004_r0_take_0) begin
        end
        if (blk46000004_r0_take_1) begin
        end
        if (blk46000006_r0_take_0) begin
        end
        if (blk46000006_r0_take_1) begin
        end
        if (blk46000008_r0_c0_commit) begin
        end
        if (blk46000009_r0_take_0) begin
        end
        if (blk46000009_r0_take_1) begin
        end
        if (blk46000010_r0_take_0) begin
        end
        if (blk46000010_r0_take_1) begin
        end
        if (blk46000012_r0_live) begin
        end
    end
    if (arch_r4123_c0_we) arch_r4123 <= stream_capture_b9_c1_p0_present;
    if (arch_r4132_c0_we) arch_r4132 <= stream_capture_b10_c1_p1_present;
    if (arch_r4160_c0_we) arch_r4160 <= direct_out_b46000001_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4170_c0_we) arch_r4170 <= stream_capture_b6_c1_p0_present;
    if (arch_r4187_c0_we) arch_r4187 <= stream_capture_b4_c1_p1_present;
end

endmodule
