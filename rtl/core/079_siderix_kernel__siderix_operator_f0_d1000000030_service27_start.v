// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000030_service27_start (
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
    output [15:0] stream_pin_endpoint2_field0,
    output [15:0] stream_pin_endpoint2_field1,
    output [15:0] stream_pin_endpoint2_field2,
    output [15:0] stream_pin_endpoint2_field3,
    output [15:0] stream_pin_endpoint2_field4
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
    string siderix_stream_symbols;
    string siderix_stream_descriptors;
    string siderix_stream_commands;
    `endif
    // M14 kernel interface contract:
//   param `symbols` (in, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `symbols`
//   param `descriptors` (out, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `descriptors`
//   param `commands` (out, stream [80b, 5 field(s), 10B storage], axis, data=80b) → stream `commands`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg scalar_egress_pending_q = 1'd0;
reg blk38000000_r0_token_q = 1'd0;
reg blk38000001_r0_first_q = 1'd1;
reg blk38000001_r0_token_q = 1'd0;
reg blk38000002_r0_token_q = 1'd0;
reg blk38000004_r0_token_q = 1'd0;
reg blk38000006_r0_token_q = 1'd0;
reg blk38000007_r0_token_q = 1'd0;
reg blk38000010_r0_token_q = 1'd0;
reg blk38000011_r0_token_q = 1'd0;
reg blk38000012_r0_token_q = 1'd0;
reg blk38000014_r0_token_q = 1'd0;
reg blk38000015_r0_token_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg [3:0] scalar_stage_r0 = 4'd0;
wire scalar_entry_available = (!(((((((((((blk38000000_r0_token_q | blk38000001_r0_token_q) | blk38000002_r0_token_q) | blk38000004_r0_token_q) | blk38000006_r0_token_q) | blk38000007_r0_token_q) | blk38000010_r0_token_q) | blk38000011_r0_token_q) | blk38000012_r0_token_q) | blk38000014_r0_token_q) | blk38000015_r0_token_q) | scalar_egress_pending_q));
wire blk38000000_r0_live;
wire blk38000000_r0_c0_active = (blk38000000_r0_live & (!(|scalar_stage_r0)));
wire blk38000000_r0_c1_active = (blk38000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk38000000_r0_c2_active = (blk38000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk38000000_r0_c3_active = (blk38000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk38000000_r0_c4_active = (blk38000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk38000000_r0_c5_active = (blk38000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk38000000_r0_c6_active = (blk38000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk38000000_r0_c7_active = (blk38000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk38000000_r0_c8_active = (blk38000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire blk38000000_r0_c9_active = (blk38000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd9)));
wire blk38000000_r0_c0_commit;
wire [9:0] blk38000000_commit = {blk38000000_r0_c9_active, blk38000000_r0_c8_active, blk38000000_r0_c7_active, blk38000000_r0_c6_active, blk38000000_r0_c5_active, blk38000000_r0_c4_active, blk38000000_r0_c3_active, blk38000000_r0_c2_active, blk38000000_r0_c1_active, blk38000000_r0_c0_commit};
wire blk38000001_r0_live = blk38000001_r0_token_q;
wire [1:0] blk38000001_commit = {1'd0, blk38000001_r0_live};
wire [4:0] initial_r4114_read;
wire [5:0] direct_out_b38000001_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, initial_r4114_read} + 6'd4);
wire [2:0] direct_out_b38000001_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, initial_r4114_read} >> 2);
wire [31:0] direct_out_b38000001_c0_s4_use_e0_exclude_c0_s4;
wire [31:0] initial_r4115_read;
wire [31:0] direct_out_b38000001_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b38000001_c0_s4_use_e0_exclude_c0_s4 | initial_r4115_read);
wire blk38000001_c0_branch_use_e0 = ($unsigned({{26{1'b0}}, direct_out_b38000001_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd32));
wire blk38000002_r0_live = blk38000002_r0_token_q;
wire blk38000002_c0_branch_use_e0;
wire blk38000002_c0_branch_0f_use_e0;
wire blk38000002_c0_branch_1t_use_e0;
wire blk38000002_c0_branch_1f_use_e0;
wire blk38000004_r0_live = blk38000004_r0_token_q;
wire [11:0] direct_out_b38000004_c0_s2_use_e0_exclude_c0_s2;
wire [3:0] direct_out_b38000004_c0_s3_use_e0_exclude_c0_s3;
wire blk38000004_c0_branch_use_e0 = (|{{20{1'b0}}, direct_out_b38000004_c0_s2_use_e0_exclude_c0_s2});
wire blk38000004_c0_branch_0f_use_e0 = (!(|{{20{1'b0}}, direct_out_b38000004_c0_s2_use_e0_exclude_c0_s2}));
wire blk38000004_c0_branch_1t_use_e0 = (|{{28{1'b0}}, direct_out_b38000004_c0_s3_use_e0_exclude_c0_s3});
wire blk38000004_c0_branch_1f_use_e0 = (!(|{{28{1'b0}}, direct_out_b38000004_c0_s3_use_e0_exclude_c0_s3}));
wire blk38000006_r0_live = blk38000006_r0_token_q;
wire [1:0] blk38000006_commit = {1'd0, blk38000006_r0_live};
wire [7:0] direct_out_b38000006_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b38000006_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b38000006_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(32'd95) < $unsigned({{24{1'b0}}, direct_out_b38000006_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b38000006_c0_s3_use_e0_exclude_c0_s3 = ($unsigned(32'd65535) < $unsigned(direct_out_b38000006_c0_s1_use_e0_exclude_c0_s1));
wire [31:0] direct_out_b38000006_c0_s4_use_e0_exclude_c0_s4 = ({{31{1'b0}}, direct_out_b38000006_c0_s3_use_e0_exclude_c0_s3} | {{31{1'b0}}, direct_out_b38000006_c0_s2_use_e0_exclude_c0_s2});
wire [15:0] direct_out_b38000006_c0_s5_use_e0_exclude_c0_s5;
wire [8:0] direct_out_b38000006_c0_s6_use_e0_exclude_c0_s6 = direct_out_b38000006_c0_s5_use_e0_exclude_c0_s5[8:0];
wire [24:0] direct_out_b38000006_c0_s7_use_e0_exclude_c0_s7 = ({{16{1'b0}}, direct_out_b38000006_c0_s6_use_e0_exclude_c0_s6} << 16);
wire [24:0] direct_out_b38000006_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b38000006_c0_s7_use_e0_exclude_c0_s7 | direct_out_b38000006_c0_s1_use_e0_exclude_c0_s1[24:0]);
wire blk38000006_c0_branch_use_e0 = (|direct_out_b38000006_c0_s4_use_e0_exclude_c0_s4);
wire blk38000007_r0_live = blk38000007_r0_token_q;
wire blk38000010_r0_live = blk38000010_r0_token_q;
wire blk38000010_r0_c0_commit = (blk38000010_r0_live & stream_pin_endpoint1_available);
wire direct_out_b38000010_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b38000010_c0_s1_use_e0_exclude_c0_s1;
wire blk38000011_r0_live = blk38000011_r0_token_q;
wire [1:0] blk38000011_commit = {1'd0, blk38000011_r0_live};
wire blk38000011_c0_branch_use_e0;
wire blk38000012_r0_live = blk38000012_r0_token_q;
wire [12:0] direct_out_b38000012_c0_s0_use_e0_exclude_c0_s0;
wire [10:0] direct_out_b38000012_c0_s1_use_e0_exclude_c0_s1;
wire [13:0] direct_out_b38000012_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b38000012_c0_s0_use_e0_exclude_c0_s0} - {{3{1'b0}}, direct_out_b38000012_c0_s1_use_e0_exclude_c0_s1});
wire direct_out_b38000012_c0_s3_use_e0_exclude_c0_s3;
wire [13:0] direct_out_b38000012_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b38000012_c0_s3_use_e0_exclude_c0_s3 ? 14'd3276 : direct_out_b38000012_c0_s2_use_e0_exclude_c0_s2);
wire [30:0] direct_out_b38000012_c0_s5_use_e0_exclude_c0_s5 = ({{18{(($signed(direct_out_b38000012_c0_s4_use_e0_exclude_c0_s4) < 14'sd0) ? 1'b1 : 1'b0)}}, direct_out_b38000012_c0_s4_use_e0_exclude_c0_s4} >> 1);
wire [12:0] direct_out_b38000012_c0_s7_use_e0_exclude_c0_s7 = (13'd4096 - direct_out_b38000012_c0_s5_use_e0_exclude_c0_s5[12:0]);
wire [15:0] phi_resize_b12_r4140_to_b14_e0_use_e0 = {{3{1'b0}}, direct_out_b38000012_c0_s7_use_e0_exclude_c0_s7};
wire blk38000014_r0_live = blk38000014_r0_token_q;
wire blk38000014_r0_c0_commit = (blk38000014_r0_live & stream_pin_endpoint2_available);
wire [31:0] direct_out_b38000014_c0_s0_use_e0_exclude_c0_s0;
wire [15:0] direct_out_b38000014_c0_s1_use_e0_exclude_c0_s1 = $unsigned($signed(direct_out_b38000014_c0_s0_use_e0_exclude_c0_s0) >>> 16);
wire [15:0] direct_out_b38000014_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b38000014_c0_s3_use_e0_exclude_c0_s3;
wire blk38000015_r0_live = blk38000015_r0_token_q;
wire blk38000001_r0_take_0 = (blk38000001_r0_live & blk38000001_c0_branch_use_e0);
wire blk38000001_r0_take_1 = (blk38000001_r0_live & (!blk38000001_c0_branch_use_e0));
wire blk38000002_r0_take_0 = (blk38000002_r0_live & blk38000002_c0_branch_use_e0);
wire blk38000002_r0_take_1 = ((blk38000002_r0_live & blk38000002_c0_branch_0f_use_e0) & blk38000002_c0_branch_1t_use_e0);
wire blk38000002_r0_take_2 = ((blk38000002_r0_live & blk38000002_c0_branch_0f_use_e0) & blk38000002_c0_branch_1f_use_e0);
wire blk38000004_r0_take_0 = (blk38000004_r0_live & blk38000004_c0_branch_use_e0);
wire blk38000004_r0_take_1 = ((blk38000004_r0_live & blk38000004_c0_branch_0f_use_e0) & blk38000004_c0_branch_1t_use_e0);
wire blk38000004_r0_take_2 = ((blk38000004_r0_live & blk38000004_c0_branch_0f_use_e0) & blk38000004_c0_branch_1f_use_e0);
wire blk38000006_r0_take_0 = (blk38000006_r0_live & blk38000006_c0_branch_use_e0);
wire blk38000006_r0_take_1 = (blk38000006_r0_live & (!blk38000006_c0_branch_use_e0));
wire blk38000010_r0_take_0 = (blk38000010_r0_c0_commit & direct_out_b38000010_c0_s0_use_e0_exclude_c0_s0);
wire blk38000010_r0_take_1 = (blk38000010_r0_c0_commit & (!direct_out_b38000010_c0_s0_use_e0_exclude_c0_s0));
wire blk38000011_r0_take_0 = (blk38000011_r0_live & blk38000011_c0_branch_use_e0);
wire blk38000011_r0_take_1 = (blk38000011_r0_live & (!blk38000011_c0_branch_use_e0));
wire service_reissue = (control_pin_launch_level & scalar_entry_available);
wire blk38000001_r0_first = blk38000001_r0_first_q;
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_write = ((blk38000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | stream_capture_b0_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire [31:0] stream_payload_b10_c0_p1_r0_f0;
wire [31:0] stream_payload_b10_c0_p1_r0_f1;
wire [31:0] stream_payload_b10_c0_p1_r0_f2;
wire [31:0] stream_payload_b10_c0_p1_r0_f3;
wire [31:0] stream_payload_b10_c0_p1_r0_f4;
wire [31:0] stream_payload_b10_c0_p1_r0_f5;
wire [31:0] stream_payload_b10_c0_p1_r0_f6;
wire [31:0] stream_payload_b10_c0_p1_r0_f7;
wire [31:0] stream_payload_b10_c0_p1_r0_f9;
wire [31:0] blk38000000_write_1_0_4096_data = stream_pin_endpoint0_ingress0[31:0];
wire [31:0] blk38000000_write_1_0_4145_data = stream_pin_endpoint0_ingress1[31:0];
wire [31:0] blk38000000_write_1_0_4146_data = stream_pin_endpoint0_ingress2[31:0];
wire [31:0] blk38000000_write_1_0_4147_data = stream_pin_endpoint0_ingress3[31:0];
wire [31:0] blk38000000_write_1_0_4148_data = stream_pin_endpoint0_ingress4[31:0];
wire [31:0] blk38000000_write_1_0_4149_data = stream_pin_endpoint0_ingress5[31:0];
wire [31:0] blk38000000_write_1_0_4150_data = stream_pin_endpoint0_ingress6[31:0];
wire [31:0] blk38000000_write_1_0_4151_data = stream_pin_endpoint0_ingress7[31:0];
wire [31:0] blk38000000_write_1_0_4152_data = stream_pin_endpoint0_ingress8[31:0];
wire [31:0] blk38000000_write_1_0_4153_data = stream_pin_endpoint0_ingress9[31:0];
wire [13:0] fu_c0_int_addsub__w14__s14__s14__VLUT14_0_p0_arm0;
wire [13:0] fu_c0_int_addsub__w14__s14__s14__VLUT14_0_a_drive = (blk38000014_r0_live ? fu_c0_int_addsub__w14__s14__s14__VLUT14_0_p0_arm0 : 14'd0);
wire fu_c0_int_addsub__w14__s14__s14__VLUT14_0_ce_drive = (blk38000014_r0_live & blk38000014_r0_c0_commit);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_0_a_drive = (blk38000014_r0_live ? direct_out_b38000014_c0_s1_use_e0_exclude_c0_s1 : 16'd0);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_1_a_drive = (blk38000014_r0_live ? direct_out_b38000014_c0_s2_use_e0_exclude_c0_s2 : 16'd0);
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_0_p0_arm0;
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_0_a_drive = (blk38000014_r0_live ? fu_c0_int_addsub__w17__s17__s17__VLUT17_0_p0_arm0 : 17'd0);
wire [1:0] fu_c0_int_addsub__w2__s2__s2__VLUT2_0_p0_arm0 = {{1{1'b0}}, direct_out_b38000014_c0_s3_use_e0_exclude_c0_s3};
wire [1:0] fu_c0_int_addsub__w2__s2__s2__VLUT2_0_a_drive = (blk38000014_r0_live ? fu_c0_int_addsub__w2__s2__s2__VLUT2_0_p0_arm0 : 2'd0);
wire [31:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p0_arm0 = {{31{1'b0}}, 1'd1};
wire [31:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_a_drive = (blk38000004_r0_live ? fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p0_arm0 : 32'd0);
wire [3:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm0;
wire [3:0] fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_b_drive = (blk38000004_r0_live ? fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm0 : 4'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [31:0] arch_r4096;
initial arch_r4096 = 0;
reg [4:0] arch_r4114;
initial arch_r4114 = 0;
reg [31:0] arch_r4115;
initial arch_r4115 = 0;
reg [24:0] arch_r4121;
initial arch_r4121 = 0;
reg [31:0] arch_r4123;
initial arch_r4123 = 0;
reg [31:0] arch_r4124;
initial arch_r4124 = 0;
reg [31:0] arch_r4125;
initial arch_r4125 = 0;
reg [31:0] arch_r4126;
initial arch_r4126 = 0;
reg arch_r4127;
initial arch_r4127 = 0;
reg [8:0] arch_r4128;
initial arch_r4128 = 0;
reg [31:0] arch_r4129;
initial arch_r4129 = 0;
reg [31:0] arch_r4130;
initial arch_r4130 = 0;
reg [31:0] arch_r4131;
initial arch_r4131 = 0;
reg [24:0] arch_r4132;
initial arch_r4132 = 0;
reg [31:0] arch_r4133;
initial arch_r4133 = 0;
reg [31:0] arch_r4134;
initial arch_r4134 = 0;
reg arch_r4135;
initial arch_r4135 = 0;
reg [13:0] arch_r4139;
initial arch_r4139 = 0;
reg [15:0] arch_r4140;
initial arch_r4140 = 0;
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
reg [3:0] arch_r4202;
initial arch_r4202 = 0;
wire [31:0] arch_r4116 = arch_r4115;

// FU c0.int_addsub__w14__s14__s14__VLUT14[0]
wire [13:0] fu_c0_int_addsub__w14__s14__s14__VLUT14_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(14),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w14__s14__s14__VLUT14_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w14__s14__s14__VLUT14_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w14__s14__s14__VLUT14_0_a_drive),
    .b(14'd0),
    .y(fu_c0_int_addsub__w14__s14__s14__VLUT14_0_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[0]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w14__s14__s14__VLUT14_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_0_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_0_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[1]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w14__s14__s14__VLUT14_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_1_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_1_y)
);

// FU c0.int_addsub__w17__s17__s17__VLUT17[0]
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w17__s17__s17__VLUT17_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w14__s14__s14__VLUT14_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_a_drive),
    .b(17'd0),
    .y(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y)
);

// FU c0.int_addsub__w2__s2__s2__VLUT2[0]
wire [1:0] fu_c0_int_addsub__w2__s2__s2__VLUT2_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(2),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w2__s2__s2__VLUT2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w14__s14__s14__VLUT14_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w2__s2__s2__VLUT2_0_a_drive),
    .b(2'd0),
    .y(fu_c0_int_addsub__w2__s2__s2__VLUT2_0_y)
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
    .ce(blk38000004_r0_live),
    .sel(2'd0),
    .a(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_y)
);

wire [15:0] rescaled_b38000014_c0_s4 = $unsigned(17'sd0 | $signed(((1'b0 | (1'b1 & ($signed(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y[16:15]) > $signed(2'h0)))) ? 16'h7fff : ((1'b0 | (1'b1 & ($signed(2'h3) > $signed(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y[16:15])))) ? 16'h8000 : fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y[15:0]))));
wire [15:0] rescaled_b38000014_c0_s5 = $unsigned($signed({{2{fu_c0_int_addsub__w14__s14__s14__VLUT14_0_y[13]}}, fu_c0_int_addsub__w14__s14__s14__VLUT14_0_y}));
wire [15:0] rescaled_b38000014_c0_s6 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_0_y));
wire [15:0] rescaled_b38000014_c0_s7 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_1_y));
wire [15:0] rescaled_b38000014_c0_s8 = $unsigned($signed({{14{fu_c0_int_addsub__w2__s2__s2__VLUT2_0_y[1]}}, fu_c0_int_addsub__w2__s2__s2__VLUT2_0_y}));
// bank_39 (8 words × 32 bits)
wire [2:0] bank_39_p0_addr = 3'd0;
wire signed [31:0] bank_39_p0_wdata = 32'd0;
wire bank_39_p1_en;
wire signed [31:0] bank_39_p1_rdata;
wire signed [31:0] bank_39_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(3), .DEPTH(8), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .READ_ONLY(1), .INIT_ENABLE(1), .INIT_WORDS({32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h8})) bank_39 (
    .clk(clk),
    .reset(!rst_n),
    .w_en(1'd0),
    .w_addr(bank_39_p0_addr[2:0]),
    .w_data(bank_39_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_39_p1_en),
    .r_addr(direct_out_b38000001_c0_s1_use_e0_exclude_c0_s1[2:0]),
    .r_data(bank_39_p1_rdata), .r_data_native(bank_39_p1_rdata_native)
);

// bank_41 (8 words × 32 bits)
wire bank_41_p0_en;
wire [2:0] bank_41_p0_addr;
wire signed [31:0] bank_41_p0_wdata;
wire bank_41_p1_en;
wire signed [31:0] bank_41_p1_rdata;
wire signed [31:0] bank_41_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(3), .DEPTH(8), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_41 (
    .clk(clk),
    .reset(!rst_n),
    .w_en(bank_41_p0_en),
    .w_addr(bank_41_p0_addr[2:0]),
    .w_data(bank_41_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_41_p1_en),
    .r_addr(direct_out_b38000001_c0_s1_use_e0_exclude_c0_s1[2:0]),
    .r_data(bank_41_p1_rdata), .r_data_native(bank_41_p1_rdata_native)
);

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
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = 1'd0;
assign stream_pin_endpoint1_quota = blk38000010_r0_live;
assign stream_pin_endpoint1_enqueue = blk38000010_r0_c0_commit;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_payload_b10_c0_p1_r0_f0;
assign stream_pin_endpoint1_field1 = stream_payload_b10_c0_p1_r0_f1;
assign stream_pin_endpoint1_field2 = stream_payload_b10_c0_p1_r0_f2;
assign stream_pin_endpoint1_field3 = stream_payload_b10_c0_p1_r0_f3;
assign stream_pin_endpoint1_field4 = stream_payload_b10_c0_p1_r0_f4;
assign stream_pin_endpoint1_field5 = stream_payload_b10_c0_p1_r0_f5;
assign stream_pin_endpoint1_field6 = stream_payload_b10_c0_p1_r0_f6;
assign stream_pin_endpoint1_field7 = stream_payload_b10_c0_p1_r0_f7;
assign stream_pin_endpoint1_field8 = direct_out_b38000010_c0_s1_use_e0_exclude_c0_s1;
assign stream_pin_endpoint1_field9 = stream_payload_b10_c0_p1_r0_f9;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = blk38000014_r0_live;
assign stream_pin_endpoint2_enqueue = blk38000014_r0_c0_commit;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = rescaled_b38000014_c0_s4;
assign stream_pin_endpoint2_field1 = rescaled_b38000014_c0_s5;
assign stream_pin_endpoint2_field2 = rescaled_b38000014_c0_s6;
assign stream_pin_endpoint2_field3 = rescaled_b38000014_c0_s7;
assign stream_pin_endpoint2_field4 = rescaled_b38000014_c0_s8;
assign blk38000000_r0_live = (blk38000000_r0_token_q | service_reissue);
assign blk38000000_r0_c0_commit = (blk38000000_r0_c0_active & stream_capture_b0_c0_p0_ready_r0);
wire blk38000000_r0_step = (blk38000000_r0_live & ((!blk38000000_r0_c0_active) | stream_capture_b0_c0_p0_ready_r0));
wire [31:0] store_b0_c1_s0_payload_use_e1 = arch_r4096;
wire [31:0] store_b0_c2_s0_payload_use_e2 = arch_r4145;
wire [31:0] store_b0_c3_s0_payload_use_e3 = arch_r4146;
wire [31:0] store_b0_c4_s0_payload_use_e4 = arch_r4147;
wire [31:0] store_b0_c5_s0_payload_use_e5 = arch_r4148;
wire [31:0] store_b0_c6_s0_payload_use_e6 = arch_r4149;
wire [31:0] store_b0_c7_s0_payload_use_e7 = arch_r4150;
wire [31:0] store_b0_c8_s0_payload_use_e8 = arch_r4151;
assign initial_r4114_read = (blk38000001_r0_first ? 5'd0 : arch_r4114);
assign direct_out_b38000001_c0_s4_use_e0_exclude_c0_s4 = (bank_39_p1_rdata ^ bank_41_p1_rdata);
assign initial_r4115_read = (blk38000001_r0_first ? 32'd0 : arch_r4115);
wire [3:0] direct_out_b38000001_c0_s6_use_e0_exclude_c0_s6 = arch_r4096[3:0];
assign blk38000002_c0_branch_use_e0 = (!(|arch_r4116));
assign blk38000002_c0_branch_0f_use_e0 = (|arch_r4116);
assign blk38000002_c0_branch_1t_use_e0 = ($unsigned(32'd11) < $unsigned({{28{1'b0}}, arch_r4202}));
assign blk38000002_c0_branch_1f_use_e0 = (!($unsigned(32'd11) < $unsigned({{28{1'b0}}, arch_r4202})));
assign direct_out_b38000004_c0_s2_use_e0_exclude_c0_s2 = (fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_y[11:0] & 12'd3824);
assign direct_out_b38000004_c0_s3_use_e0_exclude_c0_s3 = (fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_y[3:0] & 4'd14);
assign direct_out_b38000006_c0_s0_use_e0_exclude_c0_s0 = (arch_r4096[7:0] & 8'd224);
assign direct_out_b38000006_c0_s1_use_e0_exclude_c0_s1 = (arch_r4152 & 32'd4261478399);
assign direct_out_b38000006_c0_s5_use_e0_exclude_c0_s5 = (arch_r4152 >> 16);
assign direct_out_b38000010_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{31{1'b0}}, arch_r4127}) != $unsigned(32'd1));
assign direct_out_b38000010_c0_s1_use_e0_exclude_c0_s1 = {{7{1'b0}}, arch_r4132};
wire direct_out_b38000011_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4202}) != $unsigned(32'd3));
wire [15:0] direct_out_b38000011_c0_s1_use_e0_exclude_c0_s1 = (arch_r4149 >> 16);
assign blk38000011_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4202}) == $unsigned(32'd3));
assign direct_out_b38000012_c0_s0_use_e0_exclude_c0_s0 = ({{4{1'b0}}, arch_r4128} << 4);
assign direct_out_b38000012_c0_s1_use_e0_exclude_c0_s1 = ({{2{1'b0}}, arch_r4128} << 2);
assign direct_out_b38000012_c0_s3_use_e0_exclude_c0_s3 = (!(|{{23{1'b0}}, arch_r4128}));
assign direct_out_b38000014_c0_s0_use_e0_exclude_c0_s0 = ({{16{arch_r4150[15]}}, arch_r4150[15:0]} << 16);
assign direct_out_b38000014_c0_s2_use_e0_exclude_c0_s2 = $unsigned($signed(arch_r4150) >>> 16);
assign direct_out_b38000014_c0_s3_use_e0_exclude_c0_s3 = arch_r4135;
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk38000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!(blk38000010_r0_take_0 | blk38000014_r0_c0_commit))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_payload_b10_c0_p1_r0_f0 = arch_r4130;
assign stream_payload_b10_c0_p1_r0_f1 = arch_r4126;
assign stream_payload_b10_c0_p1_r0_f2 = arch_r4125;
assign stream_payload_b10_c0_p1_r0_f3 = arch_r4124;
assign stream_payload_b10_c0_p1_r0_f4 = arch_r4123;
assign stream_payload_b10_c0_p1_r0_f5 = arch_r4129;
assign stream_payload_b10_c0_p1_r0_f6 = arch_r4134;
assign stream_payload_b10_c0_p1_r0_f7 = arch_r4133;
assign stream_payload_b10_c0_p1_r0_f9 = arch_r4131;
assign fu_c0_int_addsub__w14__s14__s14__VLUT14_0_p0_arm0 = arch_r4139;
assign fu_c0_int_addsub__w17__s17__s17__VLUT17_0_p0_arm0 = {{1{1'b0}}, arch_r4140};
assign fu_c0_int_shift__w32__s32__u4__a5f0p0p1p2p3__VLUT72_0_p1_arm0 = {((({{1{1'b0}}, arch_r4202} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r4202} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r4202} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, arch_r4202} >> 32'd0) & 1'b1) != 1'b0)};
always @(posedge clk) begin
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk38000015_r0_live) & (!(scalar_egress_pending_q & (stream_pin_endpoint1_drained & stream_pin_endpoint2_drained))));
    if (!rst_n) blk38000000_r0_token_q <= 1'd0;
    else blk38000000_r0_token_q <= ((blk38000000_r0_token_q | service_reissue) & (!blk38000000_r0_c8_active));
    if (!rst_n) blk38000001_r0_first_q <= 1'd1;
    else blk38000001_r0_first_q <= ((blk38000001_r0_first_q | blk38000000_r0_c8_active) & (!blk38000001_r0_take_0));
    if (!rst_n) blk38000001_r0_token_q <= 1'd0;
    else blk38000001_r0_token_q <= ((blk38000000_r0_c8_active | blk38000001_r0_take_0) | (blk38000001_r0_token_q & (!(blk38000001_r0_take_0 | blk38000001_r0_take_1))));
    if (!rst_n) blk38000002_r0_token_q <= 1'd0;
    else blk38000002_r0_token_q <= (blk38000001_r0_take_1 | (blk38000002_r0_token_q & (!((blk38000002_r0_take_0 | blk38000002_r0_take_1) | blk38000002_r0_take_2))));
    if (!rst_n) blk38000004_r0_token_q <= 1'd0;
    else blk38000004_r0_token_q <= (blk38000002_r0_take_2 | (blk38000004_r0_token_q & (!((blk38000004_r0_take_0 | blk38000004_r0_take_1) | blk38000004_r0_take_2))));
    if (!rst_n) blk38000006_r0_token_q <= 1'd0;
    else blk38000006_r0_token_q <= (blk38000004_r0_take_1 | (blk38000006_r0_token_q & (!(blk38000006_r0_take_0 | blk38000006_r0_take_1))));
    if (!rst_n) blk38000007_r0_token_q <= 1'd0;
    else blk38000007_r0_token_q <= (blk38000006_r0_take_1 | (blk38000007_r0_token_q & (!blk38000007_r0_live)));
    if (!rst_n) blk38000010_r0_token_q <= 1'd0;
    else blk38000010_r0_token_q <= ((((((blk38000002_r0_take_0 | blk38000002_r0_take_1) | blk38000004_r0_take_0) | blk38000004_r0_take_2) | blk38000006_r0_take_0) | blk38000007_r0_live) | (blk38000010_r0_token_q & (!(blk38000010_r0_take_0 | blk38000010_r0_take_1))));
    if (!rst_n) blk38000011_r0_token_q <= 1'd0;
    else blk38000011_r0_token_q <= (blk38000010_r0_take_1 | (blk38000011_r0_token_q & (!(blk38000011_r0_take_0 | blk38000011_r0_take_1))));
    if (!rst_n) blk38000012_r0_token_q <= 1'd0;
    else blk38000012_r0_token_q <= (blk38000011_r0_take_1 | (blk38000012_r0_token_q & (!blk38000012_r0_live)));
    if (!rst_n) blk38000014_r0_token_q <= 1'd0;
    else blk38000014_r0_token_q <= ((blk38000011_r0_take_0 | blk38000012_r0_live) | (blk38000014_r0_token_q & (!blk38000014_r0_c0_commit)));
    if (!rst_n) blk38000015_r0_token_q <= 1'd0;
    else blk38000015_r0_token_q <= ((blk38000010_r0_take_0 | blk38000014_r0_c0_commit) | (blk38000015_r0_token_q & (!blk38000015_r0_live)));
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= (((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!(blk38000010_r0_take_0 | blk38000014_r0_c0_commit))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q <= ((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk38000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!(blk38000010_r0_take_0 | blk38000014_r0_c0_commit))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0)))));
    if (!rst_n) scalar_stage_r0 <= 4'd0;
    else scalar_stage_r0 <= (blk38000000_r0_c8_active ? 4'd0 : ((blk38000000_r0_live & (blk38000000_r0_step & (!blk38000000_r0_c8_active))) ? (scalar_stage_r0 + 4'd1) : scalar_stage_r0));
end
// Asynchronous local-memory load data

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk38000000_c1_s0_bank41_en = (blk38000000_r0_live && blk38000000_commit[1]);
wire [2:0] memory_commands_blk38000000_c1_s0_bank41_addr = (1'sd0 & 3'h7);
wire [0:0] memory_commands_blk38000000_c2_s0_bank41_en = (blk38000000_r0_live && blk38000000_commit[2]);
wire [2:0] memory_commands_blk38000000_c2_s0_bank41_addr = (2'sd1 & 3'h7);
wire [0:0] memory_commands_blk38000000_c3_s0_bank41_en = (blk38000000_r0_live && blk38000000_commit[3]);
wire [2:0] memory_commands_blk38000000_c3_s0_bank41_addr = (3'sd2 & 3'h7);
wire [0:0] memory_commands_blk38000000_c4_s0_bank41_en = (blk38000000_r0_live && blk38000000_commit[4]);
wire [2:0] memory_commands_blk38000000_c4_s0_bank41_addr = (3'sd3 & 3'h7);
wire [0:0] memory_commands_blk38000000_c5_s0_bank41_en = (blk38000000_r0_live && blk38000000_commit[5]);
wire [2:0] memory_commands_blk38000000_c5_s0_bank41_addr = (4'sd4 & 3'h7);
wire [0:0] memory_commands_blk38000000_c6_s0_bank41_en = (blk38000000_r0_live && blk38000000_commit[6]);
wire [2:0] memory_commands_blk38000000_c6_s0_bank41_addr = (4'sd5 & 3'h7);
wire [0:0] memory_commands_blk38000000_c7_s0_bank41_en = (blk38000000_r0_live && blk38000000_commit[7]);
wire [2:0] memory_commands_blk38000000_c7_s0_bank41_addr = (4'sd6 & 3'h7);
wire [0:0] memory_commands_blk38000000_c8_s0_bank41_en = (blk38000000_r0_live && blk38000000_commit[8]);
wire [2:0] memory_commands_blk38000000_c8_s0_bank41_addr = (4'sd7 & 3'h7);
wire [0:0] memory_commands_blk38000001_c0_s2_bank41_en = (blk38000001_r0_live && blk38000001_commit[0]);
wire [0:0] memory_commands_blk38000001_c0_s3_bank39_en = (blk38000001_r0_live && blk38000001_commit[0]);
wire [2:0] memory_commands_bank41_p0_address_0_value = (blk38000000_r0_c1_active ? memory_commands_blk38000000_c1_s0_bank41_addr : memory_commands_blk38000000_c2_s0_bank41_addr);
wire [0:0] memory_commands_bank41_p0_address_0_valid = (blk38000000_r0_c1_active | blk38000000_r0_c2_active);
wire [2:0] memory_commands_bank41_p0_address_1_value = (blk38000000_r0_c3_active ? memory_commands_blk38000000_c3_s0_bank41_addr : memory_commands_blk38000000_c4_s0_bank41_addr);
wire [0:0] memory_commands_bank41_p0_address_1_valid = (blk38000000_r0_c3_active | blk38000000_r0_c4_active);
wire [2:0] memory_commands_bank41_p0_address_2_value = (blk38000000_r0_c5_active ? memory_commands_blk38000000_c5_s0_bank41_addr : memory_commands_blk38000000_c6_s0_bank41_addr);
wire [0:0] memory_commands_bank41_p0_address_2_valid = (blk38000000_r0_c5_active | blk38000000_r0_c6_active);
wire [2:0] memory_commands_bank41_p0_address_3_value = (blk38000000_r0_c7_active ? memory_commands_blk38000000_c7_s0_bank41_addr : memory_commands_blk38000000_c8_s0_bank41_addr);
wire [2:0] memory_commands_bank41_p0_address_4_value = (memory_commands_bank41_p0_address_0_valid ? memory_commands_bank41_p0_address_0_value : memory_commands_bank41_p0_address_1_value);
wire [0:0] memory_commands_bank41_p0_address_4_valid = (memory_commands_bank41_p0_address_0_valid | memory_commands_bank41_p0_address_1_valid);
wire [2:0] memory_commands_bank41_p0_address_5_value = (memory_commands_bank41_p0_address_2_valid ? memory_commands_bank41_p0_address_2_value : memory_commands_bank41_p0_address_3_value);
wire [2:0] memory_commands_bank41_p0_address_6_value = (memory_commands_bank41_p0_address_4_valid ? memory_commands_bank41_p0_address_4_value : memory_commands_bank41_p0_address_5_value);
wire [0:0] memory_commands_bank41_p0_data_enc0_0 = (|{blk38000000_r0_c2_active, blk38000000_r0_c4_active, blk38000000_r0_c6_active, blk38000000_r0_c8_active});
wire [0:0] memory_commands_bank41_p0_data_enc1_1 = (|{blk38000000_r0_c3_active, blk38000000_r0_c4_active, blk38000000_r0_c7_active, blk38000000_r0_c8_active});
wire [0:0] memory_commands_bank41_p0_data_enc2_2 = (|{blk38000000_r0_c5_active, blk38000000_r0_c6_active, blk38000000_r0_c7_active, blk38000000_r0_c8_active});
wire [31:0] memory_commands_bank41_p0_data_bm3 = (memory_commands_bank41_p0_data_enc0_0 ? store_b0_c2_s0_payload_use_e2 : store_b0_c1_s0_payload_use_e1);
wire [31:0] memory_commands_bank41_p0_data_bm4 = (memory_commands_bank41_p0_data_enc0_0 ? store_b0_c4_s0_payload_use_e4 : store_b0_c3_s0_payload_use_e3);
wire [31:0] memory_commands_bank41_p0_data_bm5 = (memory_commands_bank41_p0_data_enc0_0 ? store_b0_c6_s0_payload_use_e6 : store_b0_c5_s0_payload_use_e5);
wire [31:0] memory_commands_bank41_p0_data_bm6 = (memory_commands_bank41_p0_data_enc0_0 ? store_b0_c8_s0_payload_use_e8 : store_b0_c7_s0_payload_use_e7);
wire [31:0] memory_commands_bank41_p0_data_bm7 = (memory_commands_bank41_p0_data_enc1_1 ? memory_commands_bank41_p0_data_bm4 : memory_commands_bank41_p0_data_bm3);
wire [31:0] memory_commands_bank41_p0_data_bm8 = (memory_commands_bank41_p0_data_enc1_1 ? memory_commands_bank41_p0_data_bm6 : memory_commands_bank41_p0_data_bm5);
wire [31:0] memory_commands_bank41_p0_data_bm9 = (memory_commands_bank41_p0_data_enc2_2 ? memory_commands_bank41_p0_data_bm8 : memory_commands_bank41_p0_data_bm7);
wire [0:0] memory_commands_bank41_p0_en = (((((((memory_commands_blk38000000_c1_s0_bank41_en | memory_commands_blk38000000_c2_s0_bank41_en) | memory_commands_blk38000000_c3_s0_bank41_en) | memory_commands_blk38000000_c4_s0_bank41_en) | memory_commands_blk38000000_c5_s0_bank41_en) | memory_commands_blk38000000_c6_s0_bank41_en) | memory_commands_blk38000000_c7_s0_bank41_en) | memory_commands_blk38000000_c8_s0_bank41_en);
assign bank_39_p1_en = memory_commands_blk38000001_c0_s3_bank39_en;
assign bank_41_p0_en = memory_commands_bank41_p0_en;
assign bank_41_p0_addr = memory_commands_bank41_p0_address_6_value;
assign bank_41_p0_wdata = memory_commands_bank41_p0_data_bm9;
assign bank_41_p1_en = memory_commands_blk38000001_c0_s2_bank41_en;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && (((((((memory_commands_blk38000000_c1_s0_bank41_en) && (((memory_commands_blk38000000_c1_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c1_s0_payload_use_e1) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk38000000_c2_s0_bank41_en) && (((memory_commands_blk38000000_c2_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c2_s0_payload_use_e2) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk38000000_c3_s0_bank41_en) && (((memory_commands_blk38000000_c3_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c3_s0_payload_use_e3) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk38000000_c4_s0_bank41_en) && (((memory_commands_blk38000000_c4_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c4_s0_payload_use_e4) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk38000000_c5_s0_bank41_en) && (((memory_commands_blk38000000_c5_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c5_s0_payload_use_e5) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk38000000_c6_s0_bank41_en) && (((memory_commands_blk38000000_c6_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c6_s0_payload_use_e6) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk38000000_c7_s0_bank41_en) && (((memory_commands_blk38000000_c7_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c7_s0_payload_use_e7) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk38000000_c8_s0_bank41_en) && (((memory_commands_blk38000000_c8_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c8_s0_payload_use_e8) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1)))))))))))
        $fatal(1, "local-memory bank 41 port 0 received conflicting scheduled commands");
end
`endif
`endif

// Architectural write networks (one-hot per context row)
wire arch_r4114_c0_we = (blk38000001_r0_live && blk38000001_r0_take_0);
wire [4:0] arch_wd_r4114_c0 = direct_out_b38000001_c0_s0_use_e0_exclude_c0_s0[4:0];
wire arch_r4115_c0_we = (blk38000001_r0_live && blk38000001_commit[0]);
wire arch_r4121_c0_we = (blk38000006_r0_live && blk38000006_commit[0]);
wire arch_r4123_c0_we = ((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000004_r0_live && blk38000004_r0_take_0)) || blk38000007_r0_live) || (((blk38000002_r0_live && blk38000002_r0_take_1) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)));
reg [31:0] arch_wd_r4123_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4123_c0 = (arch_r4148);
        ((blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4123_c0 = (32'sd0);
        default: arch_wd_r4123_c0 = 'bx;
    endcase
end
wire arch_r4124_c0_we = ((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000004_r0_live && blk38000004_r0_take_0)) || blk38000007_r0_live) || (((blk38000002_r0_live && blk38000002_r0_take_1) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)));
reg [31:0] arch_wd_r4124_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4124_c0 = (arch_r4147);
        ((blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4124_c0 = (32'sd0);
        default: arch_wd_r4124_c0 = 'bx;
    endcase
end
wire arch_r4125_c0_we = ((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000004_r0_live && blk38000004_r0_take_0)) || blk38000007_r0_live) || (((blk38000002_r0_live && blk38000002_r0_take_1) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)));
reg [31:0] arch_wd_r4125_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4125_c0 = (arch_r4146);
        ((blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4125_c0 = (32'sd0);
        default: arch_wd_r4125_c0 = 'bx;
    endcase
end
wire arch_r4126_c0_we = ((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000004_r0_live && blk38000004_r0_take_0)) || blk38000007_r0_live) || (((blk38000002_r0_live && blk38000002_r0_take_1) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)));
reg [31:0] arch_wd_r4126_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4126_c0 = (arch_r4145);
        ((blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4126_c0 = (32'sd0);
        default: arch_wd_r4126_c0 = 'bx;
    endcase
end
wire arch_r4127_c0_we = ((((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000002_r0_live && blk38000002_r0_take_1)) || (blk38000004_r0_live && blk38000004_r0_take_0)) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)) || blk38000007_r0_live);
reg arch_wd_r4127_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4127_c0 = (1'd0);
        ((blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4127_c0 = (1'd1);
        default: arch_wd_r4127_c0 = 'bx;
    endcase
end
wire arch_r4128_c0_we = (((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000002_r0_live && blk38000002_r0_take_1)) || (blk38000004_r0_live && blk38000004_r0_take_0)) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_commit[0]));
reg [8:0] arch_wd_r4128_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_2))): arch_wd_r4128_c0 = (9'd0);
        ((blk38000006_r0_live && (blk38000006_commit[0]))): arch_wd_r4128_c0 = (direct_out_b38000006_c0_s6_use_e0_exclude_c0_s6);
        default: arch_wd_r4128_c0 = 'bx;
    endcase
end
wire arch_r4129_c0_we = ((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000004_r0_live && blk38000004_r0_take_0)) || blk38000007_r0_live) || (((blk38000002_r0_live && blk38000002_r0_take_1) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)));
reg [31:0] arch_wd_r4129_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4129_c0 = (arch_r4149);
        ((blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4129_c0 = (32'sd0);
        default: arch_wd_r4129_c0 = 'bx;
    endcase
end
wire arch_r4130_c0_we = ((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000004_r0_live && blk38000004_r0_take_0)) || blk38000007_r0_live) || (((blk38000002_r0_live && blk38000002_r0_take_1) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)));
reg [31:0] arch_wd_r4130_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4130_c0 = (arch_r4096);
        ((blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4130_c0 = (32'sd0);
        default: arch_wd_r4130_c0 = 'bx;
    endcase
end
wire arch_r4131_c0_we = ((((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000002_r0_live && blk38000002_r0_take_1)) || (blk38000004_r0_live && blk38000004_r0_take_0)) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)) || blk38000007_r0_live);
reg [31:0] arch_wd_r4131_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4131_c0 = (32'sd0);
        ((blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4131_c0 = (arch_r4153);
        default: arch_wd_r4131_c0 = 'bx;
    endcase
end
wire arch_r4132_c0_we = ((((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000002_r0_live && blk38000002_r0_take_1)) || (blk38000004_r0_live && blk38000004_r0_take_0)) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)) || blk38000007_r0_live);
reg [24:0] arch_wd_r4132_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4132_c0 = (25'd0);
        ((blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4132_c0 = (arch_r4121);
        default: arch_wd_r4132_c0 = 'bx;
    endcase
end
wire arch_r4133_c0_we = ((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000004_r0_live && blk38000004_r0_take_0)) || blk38000007_r0_live) || (((blk38000002_r0_live && blk38000002_r0_take_1) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)));
reg [31:0] arch_wd_r4133_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4133_c0 = (arch_r4151);
        ((blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4133_c0 = (32'sd0);
        default: arch_wd_r4133_c0 = 'bx;
    endcase
end
wire arch_r4134_c0_we = ((((blk38000002_r0_live && blk38000002_r0_take_0) || (blk38000004_r0_live && blk38000004_r0_take_0)) || blk38000007_r0_live) || (((blk38000002_r0_live && blk38000002_r0_take_1) || (blk38000004_r0_live && blk38000004_r0_take_2)) || (blk38000006_r0_live && blk38000006_r0_take_0)));
reg [31:0] arch_wd_r4134_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000002_r0_live && (blk38000002_r0_take_0)) || (blk38000004_r0_live && (blk38000004_r0_take_0)) || (blk38000007_r0_live && (blk38000007_r0_live))): arch_wd_r4134_c0 = (arch_r4150);
        ((blk38000002_r0_live && (blk38000002_r0_take_1)) || (blk38000004_r0_live && (blk38000004_r0_take_2)) || (blk38000006_r0_live && (blk38000006_r0_take_0))): arch_wd_r4134_c0 = (32'sd0);
        default: arch_wd_r4134_c0 = 'bx;
    endcase
end
wire arch_r4135_c0_we = (blk38000011_r0_live && blk38000011_commit[0]);
wire arch_r4139_c0_we = ((blk38000011_r0_live && blk38000011_r0_take_0) || blk38000012_r0_live);
reg [13:0] arch_wd_r4139_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000011_r0_live && (blk38000011_r0_take_0))): arch_wd_r4139_c0 = (14'sd144);
        ((blk38000012_r0_live && (blk38000012_r0_live))): arch_wd_r4139_c0 = (direct_out_b38000012_c0_s4_use_e0_exclude_c0_s4);
        default: arch_wd_r4139_c0 = 'bx;
    endcase
end
wire arch_r4140_c0_we = ((blk38000011_r0_live && blk38000011_r0_take_0) || blk38000012_r0_live);
reg [15:0] arch_wd_r4140_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk38000011_r0_live && (blk38000011_r0_take_0))): arch_wd_r4140_c0 = (direct_out_b38000011_c0_s1_use_e0_exclude_c0_s1);
        ((blk38000012_r0_live && (blk38000012_r0_live))): arch_wd_r4140_c0 = (phi_resize_b12_r4140_to_b14_e0_use_e0);
        default: arch_wd_r4140_c0 = 'bx;
    endcase
end
wire arch_r4202_c0_we = (blk38000001_r0_live && blk38000001_commit[0]);

always @(posedge clk) begin
    if (!rst_n) begin
        arch_r4123 <= 0;
        arch_r4124 <= 0;
        arch_r4125 <= 0;
        arch_r4126 <= 0;
        arch_r4127 <= 0;
        arch_r4128 <= 0;
        arch_r4129 <= 0;
        arch_r4130 <= 0;
        arch_r4131 <= 0;
        arch_r4132 <= 0;
        arch_r4133 <= 0;
        arch_r4134 <= 0;
        arch_r4139 <= 0;
        arch_r4140 <= 0;
    end else begin
        if (blk38000000_r0_live) begin
        end
        if (blk38000001_r0_live) begin
        end
        if (blk38000002_r0_live) begin
        end
        if (blk38000004_r0_live) begin
        end
        if (blk38000006_r0_live) begin
        end
        if (blk38000007_r0_live) begin
        end
        if (blk38000010_r0_live) begin
        end
        if (blk38000011_r0_live) begin
        end
        if (blk38000012_r0_live) begin
        end
        if (blk38000014_r0_live) begin
        end
        if (blk38000015_r0_live) begin
        end
        if (arch_r4123_c0_we) arch_r4123 <= arch_wd_r4123_c0;
        if (arch_r4124_c0_we) arch_r4124 <= arch_wd_r4124_c0;
        if (arch_r4125_c0_we) arch_r4125 <= arch_wd_r4125_c0;
        if (arch_r4126_c0_we) arch_r4126 <= arch_wd_r4126_c0;
        if (arch_r4127_c0_we) arch_r4127 <= arch_wd_r4127_c0;
        if (arch_r4128_c0_we) arch_r4128 <= arch_wd_r4128_c0;
        if (arch_r4129_c0_we) arch_r4129 <= arch_wd_r4129_c0;
        if (arch_r4130_c0_we) arch_r4130 <= arch_wd_r4130_c0;
        if (arch_r4131_c0_we) arch_r4131 <= arch_wd_r4131_c0;
        if (arch_r4132_c0_we) arch_r4132 <= arch_wd_r4132_c0;
        if (arch_r4133_c0_we) arch_r4133 <= arch_wd_r4133_c0;
        if (arch_r4134_c0_we) arch_r4134 <= arch_wd_r4134_c0;
        if (arch_r4139_c0_we) arch_r4139 <= arch_wd_r4139_c0;
        if (arch_r4140_c0_we) arch_r4140 <= arch_wd_r4140_c0;
        if (blk38000000_r0_c8_active) begin
        end
        if (blk38000001_r0_take_0) begin
        end
        if (blk38000001_r0_take_1) begin
        end
        if (blk38000002_r0_take_0) begin
        end
        if (blk38000002_r0_take_1) begin
        end
        if (blk38000002_r0_take_2) begin
        end
        if (blk38000004_r0_take_0) begin
        end
        if (blk38000004_r0_take_1) begin
        end
        if (blk38000004_r0_take_2) begin
        end
        if (blk38000006_r0_take_0) begin
        end
        if (blk38000006_r0_take_1) begin
        end
        if (blk38000007_r0_live) begin
        end
        if (blk38000010_r0_take_0) begin
        end
        if (blk38000010_r0_take_1) begin
        end
        if (blk38000011_r0_take_0) begin
        end
        if (blk38000011_r0_take_1) begin
        end
        if (blk38000012_r0_live) begin
        end
        if (blk38000014_r0_c0_commit) begin
        end
        if (blk38000015_r0_live) begin
        end
    end
    if (stream_capture_b0_c0_p0_write) arch_r4096 <= blk38000000_write_1_0_4096_data;
    if (arch_r4114_c0_we) arch_r4114 <= arch_wd_r4114_c0;
    if (arch_r4115_c0_we) arch_r4115 <= direct_out_b38000001_c0_s5_use_e0_exclude_c0_s5;
    if (arch_r4121_c0_we) arch_r4121 <= direct_out_b38000006_c0_s8_use_e0_exclude_c0_s8;
    if (arch_r4135_c0_we) arch_r4135 <= direct_out_b38000011_c0_s0_use_e0_exclude_c0_s0;
    if (stream_capture_b0_c0_p0_write) arch_r4145 <= blk38000000_write_1_0_4145_data;
    if (stream_capture_b0_c0_p0_write) arch_r4146 <= blk38000000_write_1_0_4146_data;
    if (stream_capture_b0_c0_p0_write) arch_r4147 <= blk38000000_write_1_0_4147_data;
    if (stream_capture_b0_c0_p0_write) arch_r4148 <= blk38000000_write_1_0_4148_data;
    if (stream_capture_b0_c0_p0_write) arch_r4149 <= blk38000000_write_1_0_4149_data;
    if (stream_capture_b0_c0_p0_write) arch_r4150 <= blk38000000_write_1_0_4150_data;
    if (stream_capture_b0_c0_p0_write) arch_r4151 <= blk38000000_write_1_0_4151_data;
    if (stream_capture_b0_c0_p0_write) arch_r4152 <= blk38000000_write_1_0_4152_data;
    if (stream_capture_b0_c0_p0_write) arch_r4153 <= blk38000000_write_1_0_4153_data;
    if (arch_r4202_c0_we) arch_r4202 <= direct_out_b38000001_c0_s6_use_e0_exclude_c0_s6;
end

endmodule
