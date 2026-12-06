// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f14_d1000000006_service2_start (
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
    input [31:0] stream_pin_endpoint0_ingress0,
    input [31:0] stream_pin_endpoint0_ingress1,
    input [31:0] stream_pin_endpoint0_ingress2,
    output stream_pin_endpoint1_available,
    output stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    output stream_pin_endpoint1_drained,
    output stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    input stream_pin_endpoint1_peer,
    output [15:0] stream_pin_endpoint1_field0,
    output [15:0] stream_pin_endpoint1_field1,
    input [15:0] stream_pin_endpoint1_ingress0,
    input [15:0] stream_pin_endpoint1_ingress1,
    input stream_pin_endpoint2_available,
    input stream_pin_endpoint2_handshake,
    output stream_pin_endpoint2_consume,
    input stream_pin_endpoint2_drained,
    input stream_pin_endpoint2_valid,
    output stream_pin_endpoint2_ready,
    output [1:0] stream_pin_endpoint2_reserved,
    output stream_pin_endpoint2_quota,
    output stream_pin_endpoint2_enqueue,
    output [1:0] stream_pin_endpoint2_release,
    output stream_pin_endpoint2_publication,
    input stream_pin_endpoint2_available_next,
    output [1:0] stream_pin_endpoint2_reserved_next,
    output stream_pin_endpoint2_quota_next,
    output [23:0] stream_pin_endpoint2_field0,
    output [23:0] stream_pin_endpoint2_field1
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
    string siderix_stream_commands;
    string siderix_stream_input;
    string siderix_stream_samples;
    `endif
    // M14 kernel interface contract:
//   param `commands` (in, stream [96b, 3 field(s), 12B storage], axis, data=96b) → stream `commands`
//   param `input` (in, stream [32b, 2 field(s), 4B storage], axis, data=32b) → stream `input`
//   param `samples` (out, stream [48b, 2 field(s), 6B storage], axis, data=48b) → stream `samples`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk5000007_admission_first_q = 1'd1;
reg blk5000007_token_first_s0 = 1'd0;
reg blk5000007_token_first_s1 = 1'd0;
reg blk5000007_token_first_s2 = 1'd0;
reg blk5000007_token_first_s3 = 1'd0;
reg blk5000007_token_last_token_s0 = 1'd0;
reg blk5000007_token_last_token_s1 = 1'd0;
reg blk5000007_token_last_token_s2 = 1'd0;
reg blk5000007_token_last_token_s3 = 1'd0;
reg blk5000007_r0_pending_q = 1'd1;
reg scalar_egress_pending_q = 1'd0;
reg blk5000000_r0_token_q = 1'd0;
reg blk5000001_r0_token_q = 1'd0;
reg blk5000002_r0_token_q = 1'd0;
reg blk5000003_r0_first_q = 1'd1;
reg blk5000003_r0_token_q = 1'd0;
reg [4:0] blk5000003_tok_r0 = 5'd1;
reg blk5000004_r0_token_q = 1'd0;
reg blk5000005_r0_token_q = 1'd0;
reg blk5000006_r0_token_q = 1'd0;
reg blk5000007_r0_token_q = 1'd0;
reg [3:0] blk5000007_valid_q = 4'd0;
reg [31:0] blk5000007_admission_index_q = 32'd0;
reg blk5000007_admission_started_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b7_c0_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg [1:0] stream_reserved_b7_p2 = 2'd0;
reg scalar_stage_r0 = 1'd0;
reg [18:0] pipeline_b7_v4108_g0_q = 19'd0;
reg [12:0] pipeline_b7_v4109_g0_q = 13'd0;
reg [15:0] pipeline_b7_v4144_g0_q = 16'd0;
reg [15:0] pipeline_b7_v4145_g0_q = 16'd0;
wire scalar_entry_available = (!((((((((blk5000000_r0_token_q | blk5000001_r0_token_q) | blk5000002_r0_token_q) | blk5000003_r0_token_q) | blk5000004_r0_token_q) | blk5000005_r0_token_q) | blk5000006_r0_token_q) | blk5000007_r0_token_q) | scalar_egress_pending_q));
wire blk5000000_r0_live;
wire blk5000000_r0_c0_active = (blk5000000_r0_live & (!scalar_stage_r0));
wire blk5000000_r0_c1_active = (blk5000000_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk5000000_r0_c2_active = (blk5000000_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk5000000_r0_c0_commit;
wire [2:0] blk5000000_commit = {blk5000000_r0_c2_active, blk5000000_r0_c1_active, blk5000000_r0_c0_commit};
wire blk5000000_c1_branch_use_e1;
wire blk5000001_r0_live = blk5000001_r0_token_q;
wire blk5000002_r0_live = blk5000002_r0_token_q;
wire [1:0] blk5000002_commit = {1'd0, blk5000002_r0_live};
wire blk5000003_r0_live = blk5000003_r0_token_q;
wire blk5000003_r0_c0_active = (blk5000003_r0_live & (((blk5000003_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk5000003_r0_c1_active = (blk5000003_r0_live & (((blk5000003_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk5000003_r0_c3_active = (blk5000003_r0_live & (((blk5000003_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk5000003_r0_c4_active = (blk5000003_r0_live & (((blk5000003_tok_r0 >> 64'd4) & 1'b1) != 1'b0));
wire blk5000003_r0_c5_active = (blk5000003_r0_live & (((blk5000003_tok_r0 >> 64'd5) & 1'b1) != 1'b0));
wire [4:0] blk5000003_commit = {blk5000003_r0_c5_active, blk5000003_r0_c4_active, blk5000003_r0_c3_active, blk5000003_r0_c1_active, blk5000003_r0_c0_active};
wire [6:0] initial_r4101_read;
wire direct_out_b5000003_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{25{1'b0}}, initial_r4101_read}) < $unsigned(32'd64));
wire [5:0] direct_out_b5000003_c0_s1_use_e0_exclude_c0_s1 = initial_r4101_read[5:0];
wire [31:0] direct_out_b5000003_c0_s3_use_e0_exclude_c0_s3;
wire [25:0] direct_out_b5000003_c0_s4_use_e0_exclude_c0_s4 = $unsigned($signed(direct_out_b5000003_c0_s3_use_e0_exclude_c0_s3) >>> 6);
wire [31:0] direct_out_b5000003_c0_s10_use_e0_exclude_c0_s10;
wire [25:0] direct_out_b5000003_c0_s11_use_e0_exclude_c0_s11 = $unsigned($signed(direct_out_b5000003_c0_s10_use_e0_exclude_c0_s10) >>> 6);
wire [7:0] direct_out_b5000003_c0_s16_use_e0_exclude_c0_s16 = ({{1{1'b0}}, initial_r4101_read} + 8'd1);
wire [8:0] initial_r4102_read;
wire [6:0] direct_out_b5000003_c0_s17_use_e0_exclude_c0_s17 = ({{1{1'b0}}, initial_r4102_read} >> 2);
wire [8:0] initial_r4103_read;
wire [6:0] direct_out_b5000003_c0_s18_use_e0_exclude_c0_s18 = ({{1{1'b0}}, initial_r4103_read} >> 2);
wire [9:0] direct_out_b5000003_c0_s19_use_e0_exclude_c0_s19 = ({{1{1'b0}}, initial_r4102_read} + 10'd4);
wire [9:0] direct_out_b5000003_c0_s20_use_e0_exclude_c0_s20 = ({{1{1'b0}}, initial_r4103_read} + 10'd4);
wire blk5000003_c4_branch_use_e4;
wire blk5000004_r0_live = blk5000004_r0_token_q;
wire blk5000005_r0_live = blk5000005_r0_token_q;
wire [1:0] blk5000005_commit = {1'd0, blk5000005_r0_live};
wire blk5000006_r0_live = blk5000006_r0_token_q;
wire [31:0] blk5000007_admission_next_use_e0 = ((blk5000007_admission_started_q ? blk5000007_admission_index_q : 32'd4096) + 32'd4294967295);
wire blk5000007_admission_last_use_e0 = (!($signed(32'd0) < $signed(blk5000007_admission_next_use_e0)));
wire blk5000007_admission_first = blk5000007_admission_first_q;
wire blk5000007_r0_preparation;
wire blk5000007_r0_admit;
wire blk5000007_r0_preparation_next;
wire blk5000007_r0_drain_last = blk5000007_token_last_token_s2;
wire blk5000007_r0_live = blk5000007_r0_token_q;
wire blk5000007_r0_c1_active = (blk5000007_r0_live & (((blk5000007_valid_q >> 2'd0) & 1'b1) != 1'b0));
wire blk5000007_r0_c2_active = (blk5000007_r0_live & (((blk5000007_valid_q >> 2'd1) & 1'b1) != 1'b0));
wire blk5000007_r0_c3_active = (blk5000007_r0_live & (((blk5000007_valid_q >> 2'd2) & 1'b1) != 1'b0));
wire blk5000007_r0_c4_active = (blk5000007_r0_live & (((blk5000007_valid_q >> 2'd3) & 1'b1) != 1'b0));
wire blk5000007_r0_c0_selected = (blk5000007_r0_admit & blk5000007_r0_live);
wire blk5000007_r0_c1_selected = (blk5000007_r0_c1_active & blk5000007_r0_live);
wire blk5000007_r0_c2_selected = (blk5000007_r0_c2_active & blk5000007_r0_live);
wire blk5000007_r0_c3_selected = (blk5000007_r0_c3_active & blk5000007_r0_live);
wire blk5000007_r0_c4_selected = (blk5000007_r0_c4_active & blk5000007_r0_live);
wire [4:0] blk5000007_commit = {blk5000007_r0_c4_selected, blk5000007_r0_c3_selected, blk5000007_r0_c2_selected, blk5000007_r0_c1_selected, blk5000007_r0_c0_selected};
wire [6:0] pipeline_b7_v4108_g0_read_e0_w7u = (blk5000007_admission_first ? 7'd0 : pipeline_b7_v4108_g0_q);
wire [11:0] pipeline_b7_v4109_g0_read_e0_w12u = (blk5000007_admission_first ? 12'd0 : pipeline_b7_v4109_g0_q);
wire [11:0] direct_out_b5000007_c0_s1_use_e0_exclude_c0_s1 = (pipeline_b7_v4109_g0_read_e0_w12u + 12'd4095);
wire [18:0] pipeline_b7_v4108_g0_read_e0_w19u = (blk5000007_admission_first ? 19'd0 : pipeline_b7_v4108_g0_q);
wire [12:0] phi_resize_b7_r4109_to_b7_e0_use_e0 = {{1{1'b0}}, direct_out_b5000007_c0_s1_use_e0_exclude_c0_s1};
wire [31:0] direct_out_b5000007_c1_s1_use_e1_exclude_c1_s1;
wire [15:0] direct_out_b5000007_c1_s2_use_e1_exclude_c1_s2 = $unsigned($signed(direct_out_b5000007_c1_s1_use_e1_exclude_c1_s1) >>> 16);
wire [31:0] direct_out_b5000007_c1_s4_use_e1_exclude_c1_s4;
wire [15:0] direct_out_b5000007_c1_s5_use_e1_exclude_c1_s5 = $unsigned($signed(direct_out_b5000007_c1_s4_use_e1_exclude_c1_s4) >>> 16);
wire [15:0] pipeline_b7_v4145_g0_read_e1_w16s = pipeline_b7_v4145_g0_q;
wire [15:0] pipeline_b7_v4144_g0_read_e1_w16s = pipeline_b7_v4144_g0_q;
wire [3:0] blk5000007_valid_next_use_e0 = (((blk5000007_valid_q & (4'd15 ^ ({{3{1'b0}}, blk5000007_r0_c3_selected} << 2))) << 1) | {{3{1'b0}}, blk5000007_r0_admit});
wire blk5000000_r0_take_0 = (blk5000000_r0_c1_active & blk5000000_c1_branch_use_e1);
wire blk5000000_r0_take_1 = (blk5000000_r0_c1_active & (!blk5000000_c1_branch_use_e1));
wire blk5000003_r0_take_0 = (blk5000003_r0_c4_active & blk5000003_c4_branch_use_e4);
wire blk5000003_r0_take_1 = (blk5000003_r0_c4_active & (!blk5000003_c4_branch_use_e4));
wire blk5000007_r0_take_0 = (blk5000007_r0_c3_selected & blk5000007_r0_drain_last);
wire service_reissue = (control_pin_launch_level & scalar_entry_available);
wire blk5000000_r0_reset = (blk5000000_r0_take_0 | blk5000000_r0_take_1);
wire blk5000003_r0_first = blk5000003_r0_first_q;
wire blk5000003_r0_reset = ((blk5000001_r0_live | blk5000003_r0_take_0) | blk5000003_r0_take_1);
wire blk5000007_r0_reset = (blk5000005_r0_live | blk5000007_r0_take_0);
wire blk5000007_r0_live_next = (blk5000005_r0_live | (blk5000007_r0_token_q & (!blk5000007_r0_take_0)));
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_write = ((blk5000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | stream_capture_b0_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b7_c0_p1_take_r0;
wire stream_capture_b7_c0_p1_admission_ready_r0 = (stream_capture_b7_c0_p1_full_r0 | stream_capture_b7_c0_p1_take_r0);
wire input_capture_p1_next_owner = (((blk5000007_r0_preparation_next & stream_pin_endpoint2_available_next) & (!((stream_capture_b7_c0_p1_full_r0 | stream_capture_b7_c0_p1_take_r0) & (!blk5000007_r0_admit)))) ? 1'd0 : input_capture_p1_owner_q);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire [23:0] stream_payload_b7_c3_p2_r0_f0;
wire [23:0] stream_payload_b7_c3_p2_r0_f1;
wire [1:0] endpoint2_reserved_next = ((stream_reserved_b7_p2 + (blk5000007_r0_admit ? 2'd1 : 2'd0)) - {{1{1'b0}}, blk5000007_r0_c3_selected});
wire [1:0] endpoint2_reserved = stream_reserved_b7_p2;
wire capture_b3_c0_s8_enable_source_issue = blk5000003_commit[0];
wire capture_b3_c0_s15_enable_source_issue = blk5000003_commit[0];
wire capture_b3_c0_s17_enable_source_issue = blk5000003_commit[0];
wire capture_b3_c0_s18_enable_source_issue = blk5000003_commit[0];
wire capture_b7_c0_s0_enable_source_issue = blk5000007_commit[0];
wire [31:0] blk5000000_write_1_0_4096_data = stream_pin_endpoint0_ingress0[31:0];
wire [31:0] blk5000000_write_1_0_4115_data = stream_pin_endpoint0_ingress1[31:0];
wire [31:0] blk5000000_write_1_0_4116_data = stream_pin_endpoint0_ingress2[31:0];
wire [15:0] blk5000007_write_1_0_4145_data = stream_pin_endpoint1_ingress0[15:0];
wire [15:0] blk5000007_write_1_0_4144_data = stream_pin_endpoint1_ingress1[15:0];
wire [20:0] fu_c0_int_addsub__w21__s21__s21__VLUT21_0_a_drive;
wire [20:0] fu_c0_int_addsub__w21__s21__s21__VLUT21_1_a_drive;
wire [26:0] fu_c0_int_addsub__w27__s27__s27__VLUT27_0_p1_arm0 = {{1{direct_out_b5000003_c0_s4_use_e0_exclude_c0_s4[25]}}, direct_out_b5000003_c0_s4_use_e0_exclude_c0_s4};
wire fu_c0_int_addsub__w27__s27__s27__VLUT27_0_ce_drive = (blk5000003_r0_live & blk5000003_r0_c0_active);
wire [26:0] fu_c0_int_addsub__w27__s27__s27__VLUT27_1_p1_arm0 = {{1{direct_out_b5000003_c0_s11_use_e0_exclude_c0_s11[25]}}, direct_out_b5000003_c0_s11_use_e0_exclude_c0_s11};
wire [31:0] fu_c0_int_addsub__w32__s32__s32__VLUT32_0_p0_arm0;
wire fu_c0_int_addsub__w32__s32__s32__VLUT32_0_ce_drive = (blk5000000_r0_live & blk5000000_r0_c1_active);
wire [31:0] fu_c0_int_addsub__w32__s32__s32__VLUT32_1_p0_arm0;
wire [26:0] fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p0_arm0;
wire [15:0] fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p1_arm0;
wire [26:0] fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p2_arm0;
wire [15:0] fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p3_arm0;
wire fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_ce_drive = (blk5000003_r0_live & blk5000003_r0_c1_active);
wire [26:0] fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p0_arm0;
wire [15:0] fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p1_arm0;
wire [26:0] fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p2_arm0;
wire [15:0] fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p3_arm0;
wire [26:0] fu_c0_int_select__w27__s27__s27__u1__VLUT14_0_p0_arm0 = {{1{direct_out_b5000003_c0_s4_use_e0_exclude_c0_s4[25]}}, direct_out_b5000003_c0_s4_use_e0_exclude_c0_s4};
wire [26:0] fu_c0_int_select__w27__s27__s27__u1__VLUT14_1_p0_arm0 = {{1{direct_out_b5000003_c0_s11_use_e0_exclude_c0_s11[25]}}, direct_out_b5000003_c0_s11_use_e0_exclude_c0_s11};
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [31:0] arch_r4096;
initial arch_r4096 = 0;
reg [15:0] arch_r4097;
initial arch_r4097 = 0;
reg [15:0] arch_r4098;
initial arch_r4098 = 0;
reg [15:0] arch_r4099;
initial arch_r4099 = 0;
reg [15:0] arch_r4100;
initial arch_r4100 = 0;
reg [7:0] arch_r4101;
initial arch_r4101 = 0;
reg [9:0] arch_r4102;
initial arch_r4102 = 0;
reg [9:0] arch_r4103;
initial arch_r4103 = 0;
reg [6:0] arch_r4107;
initial arch_r4107 = 0;
reg [31:0] arch_r4115;
initial arch_r4115 = 0;
reg [31:0] arch_r4116;
initial arch_r4116 = 0;
wire [7:0] arch_r4104 = arch_r4101;

// FU c0.int_addsub__w21__s21__s21__VLUT21[0]
wire [20:0] fu_c0_int_addsub__w21__s21__s21__VLUT21_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(21),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w21__s21__s21__VLUT21_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk5000007_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w21__s21__s21__VLUT21_0_a_drive),
    .b(21'd0),
    .y(fu_c0_int_addsub__w21__s21__s21__VLUT21_0_y)
);

// FU c0.int_addsub__w21__s21__s21__VLUT21[1]
wire [20:0] fu_c0_int_addsub__w21__s21__s21__VLUT21_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(21),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w21__s21__s21__VLUT21_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk5000007_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w21__s21__s21__VLUT21_1_a_drive),
    .b(21'd0),
    .y(fu_c0_int_addsub__w21__s21__s21__VLUT21_1_y)
);

// FU c0.int_addsub__w27__s27__s27__VLUT27[0]
wire [26:0] fu_c0_int_addsub__w27__s27__s27__VLUT27_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(27),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(2),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w27__s27__s27__VLUT27_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w27__s27__s27__VLUT27_0_ce_drive),
    .sel(2'd1),
    .a(27'd0),
    .b(fu_c0_int_addsub__w27__s27__s27__VLUT27_0_p1_arm0),
    .y(fu_c0_int_addsub__w27__s27__s27__VLUT27_0_y)
);

// FU c0.int_addsub__w27__s27__s27__VLUT27[1]
wire [26:0] fu_c0_int_addsub__w27__s27__s27__VLUT27_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(27),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(2),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w27__s27__s27__VLUT27_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w27__s27__s27__VLUT27_0_ce_drive),
    .sel(2'd1),
    .a(27'd0),
    .b(fu_c0_int_addsub__w27__s27__s27__VLUT27_1_p1_arm0),
    .y(fu_c0_int_addsub__w27__s27__s27__VLUT27_1_y)
);

// FU c0.int_addsub__w32__s32__s32__VLUT32[0]
wire [31:0] fu_c0_int_addsub__w32__s32__s32__VLUT32_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(32),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w32__s32__s32__VLUT32_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w32__s32__s32__VLUT32_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w32__s32__s32__VLUT32_0_p0_arm0),
    .b(32'd0),
    .y(fu_c0_int_addsub__w32__s32__s32__VLUT32_0_y)
);

// FU c0.int_addsub__w32__s32__s32__VLUT32[1]
wire [31:0] fu_c0_int_addsub__w32__s32__s32__VLUT32_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(32),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w32__s32__s32__VLUT32_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w32__s32__s32__VLUT32_0_ce_drive),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w32__s32__s32__VLUT32_1_p0_arm0),
    .b(32'd0),
    .y(fu_c0_int_addsub__w32__s32__s32__VLUT32_1_y)
);

// FU c0.int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1[0]
wire [43:0] fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_y;
siderix_kernel__siderix_int_mac_pipe #(
    .OUT_WIDTH(44),
    .NEG_MASK(0),
    .PIPE_DEPTH(3),
    .W0(27),
    .S0(1),
    .W1(16),
    .S1(1),
    .W2(27),
    .S2(1),
    .W3(16),
    .S3(1)
) u_fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_ce_drive),
    .din0(fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p0_arm0),
    .din1(fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p1_arm0),
    .din2(fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p2_arm0),
    .din3(fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p3_arm0),
    .dout(fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_y)
);

// FU c0.int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1[0]
wire [43:0] fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_y;
siderix_kernel__siderix_int_mac_pipe #(
    .OUT_WIDTH(44),
    .NEG_MASK(2),
    .PIPE_DEPTH(3),
    .W0(27),
    .S0(1),
    .W1(16),
    .S1(1),
    .W2(27),
    .S2(1),
    .W3(16),
    .S3(1)
) u_fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_ce_drive),
    .din0(fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p0_arm0),
    .din1(fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p1_arm0),
    .din2(fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p2_arm0),
    .din3(fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p3_arm0),
    .dout(fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_y)
);

// FU c0.int_mac_pipe2__w33__s16__s16__s16__s16__m0__VDSP2_VLUT1[0]
wire [32:0] fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m0__VDSP2_VLUT1_0_y;
siderix_kernel__siderix_int_mac_pipe #(
    .OUT_WIDTH(33),
    .NEG_MASK(0),
    .PIPE_DEPTH(2),
    .W0(16),
    .S0(1),
    .W1(16),
    .S1(1),
    .W2(16),
    .S2(1),
    .W3(16),
    .S3(1)
) u_fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m0__VDSP2_VLUT1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk5000007_r0_live),
    .din0(pipeline_b7_v4144_g0_read_e1_w16s),
    .din1(direct_out_b5000007_c1_s2_use_e1_exclude_c1_s2),
    .din2(pipeline_b7_v4145_g0_read_e1_w16s),
    .din3(direct_out_b5000007_c1_s5_use_e1_exclude_c1_s5),
    .dout(fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m0__VDSP2_VLUT1_0_y)
);

// FU c0.int_mac_pipe2__w33__s16__s16__s16__s16__m2__VDSP2_VLUT1[0]
wire [32:0] fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m2__VDSP2_VLUT1_0_y;
siderix_kernel__siderix_int_mac_pipe #(
    .OUT_WIDTH(33),
    .NEG_MASK(2),
    .PIPE_DEPTH(2),
    .W0(16),
    .S0(1),
    .W1(16),
    .S1(1),
    .W2(16),
    .S2(1),
    .W3(16),
    .S3(1)
) u_fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m2__VDSP2_VLUT1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk5000007_r0_live),
    .din0(pipeline_b7_v4145_g0_read_e1_w16s),
    .din1(direct_out_b5000007_c1_s2_use_e1_exclude_c1_s2),
    .din2(pipeline_b7_v4144_g0_read_e1_w16s),
    .din3(direct_out_b5000007_c1_s5_use_e1_exclude_c1_s5),
    .dout(fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m2__VDSP2_VLUT1_0_y)
);

// FU c0.int_select__w27__s27__s27__u1__VLUT14[0]
wire [26:0] fu_c0_int_select__w27__s27__s27__u1__VLUT14_0_y;
siderix_kernel__siderix_alu_select #(
    .WIDTH(27),
    .OUTPUT_LATENCY(0),
    .POISON_IDLE(1)
) u_fu_c0_int_select__w27__s27__s27__u1__VLUT14_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w27__s27__s27__VLUT27_0_ce_drive),
    .a(fu_c0_int_select__w27__s27__s27__u1__VLUT14_0_p0_arm0),
    .b(fu_c0_int_addsub__w27__s27__s27__VLUT27_0_y),
    .c(direct_out_b5000003_c0_s0_use_e0_exclude_c0_s0),
    .y(fu_c0_int_select__w27__s27__s27__u1__VLUT14_0_y)
);

// FU c0.int_select__w27__s27__s27__u1__VLUT14[1]
wire [26:0] fu_c0_int_select__w27__s27__s27__u1__VLUT14_1_y;
siderix_kernel__siderix_alu_select #(
    .WIDTH(27),
    .OUTPUT_LATENCY(0),
    .POISON_IDLE(1)
) u_fu_c0_int_select__w27__s27__s27__u1__VLUT14_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_addsub__w27__s27__s27__VLUT27_0_ce_drive),
    .a(fu_c0_int_select__w27__s27__s27__u1__VLUT14_1_p0_arm0),
    .b(fu_c0_int_addsub__w27__s27__s27__VLUT27_1_y),
    .c(direct_out_b5000003_c0_s0_use_e0_exclude_c0_s0),
    .y(fu_c0_int_select__w27__s27__s27__u1__VLUT14_1_y)
);

wire [15:0] rescaled_b5000000_c1_s0 = $unsigned(32'sd0 | $signed(((1'b0 | (1'b1 & ($signed(fu_c0_int_addsub__w32__s32__s32__VLUT32_0_y[31:15]) > $signed(17'h0)))) ? 16'h7fff : ((1'b0 | (1'b1 & ($signed(17'h1ffff) > $signed(fu_c0_int_addsub__w32__s32__s32__VLUT32_0_y[31:15])))) ? 16'h8000 : fu_c0_int_addsub__w32__s32__s32__VLUT32_0_y[15:0]))));
wire [15:0] rescaled_b5000000_c1_s2 = $unsigned(32'sd0 | $signed(((1'b0 | (1'b1 & ($signed(fu_c0_int_addsub__w32__s32__s32__VLUT32_1_y[31:15]) > $signed(17'h0)))) ? 16'h7fff : ((1'b0 | (1'b1 & ($signed(17'h1ffff) > $signed(fu_c0_int_addsub__w32__s32__s32__VLUT32_1_y[31:15])))) ? 16'h8000 : fu_c0_int_addsub__w32__s32__s32__VLUT32_1_y[15:0]))));
wire [15:0] rescaled_b5000003_c1_s0 = $unsigned(44'sd0 | $signed(((1'b0 | (1'b1 & ($signed(fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_y[43:24]) > $signed(20'h7ffe)))) ? 16'h7fff : ((1'b0 | (1'b1 & ($signed(5'h1f) > $signed(fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_y[43:39])))) ? 16'h8000 : $unsigned(fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_y[39:24] + fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_y[23])))));
wire [15:0] rescaled_b5000003_c1_s1 = $unsigned(44'sd0 | $signed(((1'b0 | (1'b1 & ($signed(fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_y[43:24]) > $signed(20'h7ffe)))) ? 16'h7fff : ((1'b0 | (1'b1 & ($signed(5'h1f) > $signed(fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_y[43:39])))) ? 16'h8000 : $unsigned(fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_y[39:24] + fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_y[23])))));
wire [20:0] rescaled_b5000007_c1_s12 = $unsigned(33'sd0 | $signed($unsigned({{2{fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m2__VDSP2_VLUT1_0_y[32]}}, fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m2__VDSP2_VLUT1_0_y[32:14]} + fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m2__VDSP2_VLUT1_0_y[13])));
wire [20:0] rescaled_b5000007_c1_s13 = $unsigned(33'sd0 | $signed($unsigned({{2{fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m0__VDSP2_VLUT1_0_y[32]}}, fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m0__VDSP2_VLUT1_0_y[32:14]} + fu_c0_int_mac_pipe2__w33__s16__s16__s16__s16__m0__VDSP2_VLUT1_0_y[13])));
wire [17:0] rescaled_b5000007_c3_s2 = $unsigned(21'sd0 | $signed(((1'b0 | (1'b1 & ($signed(fu_c0_int_addsub__w21__s21__s21__VLUT21_0_y[20:17]) > $signed(4'h0)))) ? 18'h1ffff : ((1'b0 | (1'b1 & ($signed(4'hf) > $signed(fu_c0_int_addsub__w21__s21__s21__VLUT21_0_y[20:17])))) ? 18'h20000 : fu_c0_int_addsub__w21__s21__s21__VLUT21_0_y[17:0]))));
wire [17:0] rescaled_b5000007_c3_s3 = $unsigned(21'sd0 | $signed(((1'b0 | (1'b1 & ($signed(fu_c0_int_addsub__w21__s21__s21__VLUT21_1_y[20:17]) > $signed(4'h0)))) ? 18'h1ffff : ((1'b0 | (1'b1 & ($signed(4'hf) > $signed(fu_c0_int_addsub__w21__s21__s21__VLUT21_1_y[20:17])))) ? 18'h20000 : fu_c0_int_addsub__w21__s21__s21__VLUT21_1_y[17:0]))));
// bank_1164 (64 words × 26 bits)
wire [5:0] bank_1164_p0_addr = 6'd0;
wire signed [25:0] bank_1164_p0_wdata = 26'd0;
wire bank_1164_p1_en;
wire signed [25:0] bank_1164_p1_rdata;
wire signed [25:0] bank_1164_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(26), .ADDR_W(6), .DEPTH(64), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(26), .CLEAR_ON_RESET(0), .READ_ONLY(1), .INIT_ENABLE(1), .INIT_WORDS({26'h3004ef1, 26'h3013b93, 26'h302c554, 26'h304eb42, 26'h307ac08, 26'h30b05f5, 26'h30ef6f8, 26'h3137ca2, 26'h3189428, 26'h31e3a68, 26'h3246be6, 26'h32b24cf, 26'h33260fe, 26'h33a1bfd, 26'h3425107, 26'h34afb0d, 26'h35414b6, 26'h35d9867, 26'h3678040, 26'h371c626, 26'h37c63c3, 26'h387528b, 26'h3928bc0, 26'h39e0875, 26'h3a9c196, 26'h3b5afe7, 26'h3c1cc0d, 26'h3ce0e90, 26'h3da6fdf, 26'h3e6e859, 26'h3f3704d, 26'h0, 26'hc8fb3, 26'h1917a7, 26'h259021, 26'h31f170, 26'h3e33f3, 26'h4a5019, 26'h563e6a, 26'h61f78b, 26'h6d7440, 26'h78ad75, 26'h839c3d, 26'h8e39da, 26'h987fc0, 26'ha26799, 26'habeb4a, 26'hb504f3, 26'hbdaef9, 26'hc5e403, 26'hcd9f02, 26'hd4db31, 26'hdb941a, 26'he1c598, 26'he76bd8, 26'hec835e, 26'hf10908, 26'hf4fa0b, 26'hf853f8, 26'hfb14be, 26'hfd3aac, 26'hfec46d, 26'hffb10f, 26'h1000000})) bank_1164 (
    .clk(clk),
    .reset(!rst_n),
    .w_en(1'd0),
    .w_addr(bank_1164_p0_addr[5:0]),
    .w_data(bank_1164_p0_wdata[25:0]),
    .w_be(1'd1),
    .r_en(bank_1164_p1_en),
    .r_addr(direct_out_b5000003_c0_s1_use_e0_exclude_c0_s1[5:0]),
    .r_data(bank_1164_p1_rdata), .r_data_native(bank_1164_p1_rdata_native)
);

// bank_1168 (64 words × 26 bits)
wire [5:0] bank_1168_p0_addr = 6'd0;
wire signed [25:0] bank_1168_p0_wdata = 26'd0;
wire bank_1168_p1_en;
wire signed [25:0] bank_1168_p1_rdata;
wire signed [25:0] bank_1168_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(26), .ADDR_W(6), .DEPTH(64), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(26), .CLEAR_ON_RESET(0), .READ_ONLY(1), .INIT_ENABLE(1), .INIT_WORDS({26'h3f3704d, 26'h3e6e859, 26'h3da6fdf, 26'h3ce0e90, 26'h3c1cc0d, 26'h3b5afe7, 26'h3a9c196, 26'h39e0875, 26'h3928bc0, 26'h387528b, 26'h37c63c3, 26'h371c626, 26'h3678040, 26'h35d9867, 26'h35414b6, 26'h34afb0d, 26'h3425107, 26'h33a1bfd, 26'h33260fe, 26'h32b24cf, 26'h3246be6, 26'h31e3a68, 26'h3189428, 26'h3137ca2, 26'h30ef6f8, 26'h30b05f5, 26'h307ac08, 26'h304eb42, 26'h302c554, 26'h3013b93, 26'h3004ef1, 26'h3000000, 26'h3004ef1, 26'h3013b93, 26'h302c554, 26'h304eb42, 26'h307ac08, 26'h30b05f5, 26'h30ef6f8, 26'h3137ca2, 26'h3189428, 26'h31e3a68, 26'h3246be6, 26'h32b24cf, 26'h33260fe, 26'h33a1bfd, 26'h3425107, 26'h34afb0d, 26'h35414b6, 26'h35d9867, 26'h3678040, 26'h371c626, 26'h37c63c3, 26'h387528b, 26'h3928bc0, 26'h39e0875, 26'h3a9c196, 26'h3b5afe7, 26'h3c1cc0d, 26'h3ce0e90, 26'h3da6fdf, 26'h3e6e859, 26'h3f3704d, 26'h0})) bank_1168 (
    .clk(clk),
    .reset(!rst_n),
    .w_en(1'd0),
    .w_addr(bank_1168_p0_addr[5:0]),
    .w_data(bank_1168_p0_wdata[25:0]),
    .w_be(1'd1),
    .r_en(bank_1168_p1_en),
    .r_addr(direct_out_b5000003_c0_s1_use_e0_exclude_c0_s1[5:0]),
    .r_data(bank_1168_p1_rdata), .r_data_native(bank_1168_p1_rdata_native)
);

// bank_1170 (128 words × 16 bits)
wire bank_1170_p0_en;
wire [6:0] bank_1170_p0_addr;
wire signed [15:0] bank_1170_p0_wdata;
wire bank_1170_p1_en;
wire [6:0] bank_1170_p1_addr;
wire signed [15:0] bank_1170_p1_rdata;
wire signed [15:0] bank_1170_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(16), .ADDR_W(7), .DEPTH(128), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(16), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_1170 (
    .clk(clk),
    .reset(!rst_n),
    .w_en(bank_1170_p0_en),
    .w_addr(bank_1170_p0_addr[6:0]),
    .w_data(bank_1170_p0_wdata[15:0]),
    .w_be(1'd1),
    .r_en(bank_1170_p1_en),
    .r_addr(bank_1170_p1_addr[6:0]),
    .r_data(bank_1170_p1_rdata), .r_data_native(bank_1170_p1_rdata_native)
);

// bank_1171 (128 words × 16 bits)
wire bank_1171_p0_en;
wire [6:0] bank_1171_p0_addr;
wire signed [15:0] bank_1171_p0_wdata;
wire bank_1171_p1_en;
wire [6:0] bank_1171_p1_addr;
wire signed [15:0] bank_1171_p1_rdata;
wire signed [15:0] bank_1171_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(16), .ADDR_W(7), .DEPTH(128), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(16), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_1171 (
    .clk(clk),
    .reset(!rst_n),
    .w_en(bank_1171_p0_en),
    .w_addr(bank_1171_p0_addr[6:0]),
    .w_data(bank_1171_p0_wdata[15:0]),
    .w_be(1'd1),
    .r_en(bank_1171_p1_en),
    .r_addr(bank_1171_p1_addr[6:0]),
    .r_data(bank_1171_p1_rdata), .r_data_native(bank_1171_p1_rdata_native)
);

wire signed [31:0] mem_ld_k1164_p1_w32s = {{6{bank_1164_p1_rdata[25]}}, bank_1164_p1_rdata};
wire signed [31:0] mem_ld_k1168_p1_w32s = {{6{bank_1168_p1_rdata[25]}}, bank_1168_p1_rdata};
wire [31:0] mem_ld_k1170_p1_w32u = {{16{1'b0}}, bank_1170_p1_rdata};
wire [31:0] mem_ld_k1171_p1_w32u = {{16{1'b0}}, bank_1171_p1_rdata};
// Producer-qualified local completion-value registers
reg [26:0] lreg_b5000003_c0_s8_8;
reg [26:0] lreg_b5000003_c0_s15_15;
reg [6:0] lreg_b5000003_c0_s17_17;
reg [6:0] lreg_b5000003_c0_s18_18;
reg [6:0] lreg_b5000007_c0_s0_0;

assign stream_pin_endpoint0_available = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_handshake;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = stream_pin_endpoint0_ingress0;
assign stream_pin_endpoint0_field1 = stream_pin_endpoint0_ingress1;
assign stream_pin_endpoint0_field2 = stream_pin_endpoint0_ingress2;
assign stream_pin_endpoint1_available = stream_pin_endpoint1_peer;
assign stream_pin_endpoint1_handshake = endpoint1_handshake;
assign stream_pin_endpoint1_consume = endpoint1_handshake;
assign stream_pin_endpoint1_drained = 1'd1;
assign stream_pin_endpoint1_valid = stream_pin_endpoint1_peer;
assign stream_pin_endpoint1_ready = endpoint1_ready;
assign stream_pin_endpoint1_field0 = stream_pin_endpoint1_ingress0;
assign stream_pin_endpoint1_field1 = stream_pin_endpoint1_ingress1;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = endpoint2_reserved;
assign stream_pin_endpoint2_quota = blk5000007_r0_preparation;
assign stream_pin_endpoint2_enqueue = blk5000007_r0_c3_selected;
assign stream_pin_endpoint2_release = 2'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_reserved_next = endpoint2_reserved_next;
assign stream_pin_endpoint2_quota_next = blk5000007_r0_preparation_next;
assign stream_pin_endpoint2_field0 = stream_payload_b7_c3_p2_r0_f0;
assign stream_pin_endpoint2_field1 = stream_payload_b7_c3_p2_r0_f1;
assign blk5000000_r0_live = (blk5000000_r0_token_q | service_reissue);
assign blk5000000_r0_c0_commit = (blk5000000_r0_c0_active & stream_capture_b0_c0_p0_ready_r0);
wire blk5000000_r0_step = (blk5000000_r0_live & ((!blk5000000_r0_c0_active) | stream_capture_b0_c0_p0_ready_r0));
assign blk5000000_c1_branch_use_e1 = (!(|arch_r4096));
wire [31:0] store_b2_c0_s0_payload_use_e0 = {{{16{arch_r4097[15]}}, arch_r4097}};
wire [31:0] store_b2_c0_s1_payload_use_e0 = {{{16{arch_r4098[15]}}, arch_r4098}};
assign initial_r4101_read = (blk5000003_r0_first ? 7'd0 : arch_r4101[6:0]);
assign direct_out_b5000003_c0_s3_use_e0_exclude_c0_s3 = ({{6{mem_ld_k1164_p1_w32s[25]}}, mem_ld_k1164_p1_w32s[25:0]} << 6);
assign direct_out_b5000003_c0_s10_use_e0_exclude_c0_s10 = ({{6{mem_ld_k1168_p1_w32s[25]}}, mem_ld_k1168_p1_w32s[25:0]} << 6);
assign initial_r4102_read = (blk5000003_r0_first ? 9'd0 : arch_r4102[8:0]);
assign initial_r4103_read = (blk5000003_r0_first ? 9'd0 : arch_r4103[8:0]);
wire [31:0] store_b3_c4_s1_payload_use_e4 = {{{16{(($signed(rescaled_b5000003_c1_s1) < 16'sd0) ? 1'b1 : 1'b0)}}, rescaled_b5000003_c1_s1}};
wire [31:0] store_b3_c4_s3_payload_use_e4 = {{{16{(($signed(rescaled_b5000003_c1_s0) < 16'sd0) ? 1'b1 : 1'b0)}}, rescaled_b5000003_c1_s0}};
assign blk5000003_c4_branch_use_e4 = ($unsigned({{24{1'b0}}, arch_r4104}) != $unsigned(32'd128));
wire [6:0] direct_out_b5000005_c0_s1_use_e0_exclude_c0_s1 = ({{20{arch_r4096[11]}}, arch_r4096[11:0]} >> 5);
wire blk5000007_admission_last_token = (blk5000007_r0_admit & blk5000007_admission_last_use_e0);
assign blk5000007_r0_preparation = (blk5000007_r0_live & blk5000007_r0_pending_q);
assign blk5000007_r0_admit = (((blk5000007_r0_live & blk5000007_r0_pending_q) & stream_pin_endpoint2_available) & stream_capture_b7_c0_p1_admission_ready_r0);
assign blk5000007_r0_preparation_next = (blk5000007_r0_live_next & (blk5000007_r0_reset ? 1'd1 : (blk5000007_r0_pending_q & (!(blk5000007_r0_admit & blk5000007_admission_last_use_e0)))));
wire [18:0] direct_out_b5000007_c0_s2_use_e0_exclude_c0_s2 = (pipeline_b7_v4108_g0_read_e0_w19u + {{12{1'b0}}, arch_r4107});
assign direct_out_b5000007_c1_s1_use_e1_exclude_c1_s1 = ({{16{1'b0}}, mem_ld_k1170_p1_w32u[15:0]} << 16);
assign direct_out_b5000007_c1_s4_use_e1_exclude_c1_s4 = ({{16{1'b0}}, mem_ld_k1171_p1_w32u[15:0]} << 16);
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk5000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk5000005_r0_live)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b7_c0_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
assign stream_payload_b7_c3_p2_r0_f0 = {{6{rescaled_b5000007_c3_s2[17]}}, rescaled_b5000007_c3_s2};
assign stream_payload_b7_c3_p2_r0_f1 = {{6{rescaled_b5000007_c3_s3[17]}}, rescaled_b5000007_c3_s3};
assign fu_c0_int_addsub__w21__s21__s21__VLUT21_0_a_drive = (blk5000007_r0_live ? rescaled_b5000007_c1_s12 : 21'd0);
assign fu_c0_int_addsub__w21__s21__s21__VLUT21_1_a_drive = (blk5000007_r0_live ? rescaled_b5000007_c1_s13 : 21'd0);
assign fu_c0_int_addsub__w32__s32__s32__VLUT32_0_p0_arm0 = arch_r4115;
assign fu_c0_int_addsub__w32__s32__s32__VLUT32_1_p0_arm0 = arch_r4116;
assign fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p0_arm0 = lreg_b5000003_c0_s15_15;
assign fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p1_arm0 = arch_r4099;
assign fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p2_arm0 = lreg_b5000003_c0_s8_8;
assign fu_c0_int_mac__w44__s27__s16__s27__s16__m0__VDSP2_VFF44_VLUT1_0_p3_arm0 = arch_r4100;
assign fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p0_arm0 = lreg_b5000003_c0_s8_8;
assign fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p1_arm0 = arch_r4099;
assign fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p2_arm0 = lreg_b5000003_c0_s15_15;
assign fu_c0_int_mac__w44__s27__s16__s27__s16__m2__VDSP2_VFF44_VLUT1_0_p3_arm0 = arch_r4100;
always @(posedge clk) begin
    if (!rst_n) blk5000007_admission_first_q <= 1'd1;
    else blk5000007_admission_first_q <= (blk5000007_r0_admit ? blk5000007_admission_last_token : blk5000007_admission_first_q);
    if (!rst_n) blk5000007_token_first_s0 <= 1'd0;
    else blk5000007_token_first_s0 <= blk5000007_admission_first;
    if (!rst_n) blk5000007_token_first_s1 <= 1'd0;
    else blk5000007_token_first_s1 <= blk5000007_token_first_s0;
    if (!rst_n) blk5000007_token_first_s2 <= 1'd0;
    else blk5000007_token_first_s2 <= blk5000007_token_first_s1;
    if (!rst_n) blk5000007_token_first_s3 <= 1'd0;
    else blk5000007_token_first_s3 <= blk5000007_token_first_s2;
    if (!rst_n) blk5000007_token_last_token_s0 <= 1'd0;
    else blk5000007_token_last_token_s0 <= blk5000007_admission_last_token;
    if (!rst_n) blk5000007_token_last_token_s1 <= 1'd0;
    else blk5000007_token_last_token_s1 <= blk5000007_token_last_token_s0;
    if (!rst_n) blk5000007_token_last_token_s2 <= 1'd0;
    else blk5000007_token_last_token_s2 <= blk5000007_token_last_token_s1;
    if (!rst_n) blk5000007_token_last_token_s3 <= 1'd0;
    else blk5000007_token_last_token_s3 <= blk5000007_token_last_token_s2;
    if (!rst_n) blk5000007_r0_pending_q <= 1'd1;
    else blk5000007_r0_pending_q <= (blk5000007_r0_reset ? 1'd1 : (blk5000007_r0_pending_q & (!(blk5000007_r0_admit & blk5000007_admission_last_use_e0))));
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk5000006_r0_live) & (!(scalar_egress_pending_q & stream_pin_endpoint2_drained)));
    if (!rst_n) blk5000000_r0_token_q <= 1'd0;
    else blk5000000_r0_token_q <= ((blk5000000_r0_token_q | service_reissue) & (!(blk5000000_r0_take_0 | blk5000000_r0_take_1)));
    if (!rst_n) blk5000001_r0_token_q <= 1'd0;
    else blk5000001_r0_token_q <= (blk5000000_r0_take_1 | (blk5000001_r0_token_q & (!blk5000001_r0_live)));
    if (!rst_n) blk5000002_r0_token_q <= 1'd0;
    else blk5000002_r0_token_q <= (blk5000000_r0_take_0 | (blk5000002_r0_token_q & (!blk5000002_r0_live)));
    if (!rst_n) blk5000003_r0_first_q <= 1'd1;
    else blk5000003_r0_first_q <= ((blk5000003_r0_first_q | blk5000001_r0_live) & (!blk5000003_r0_take_0));
    if (!rst_n) blk5000003_r0_token_q <= 1'd0;
    else blk5000003_r0_token_q <= ((blk5000001_r0_live | blk5000003_r0_take_0) | (blk5000003_r0_token_q & (!(blk5000003_r0_take_0 | blk5000003_r0_take_1))));
    if (!rst_n) blk5000003_tok_r0 <= 5'd1;
    else blk5000003_tok_r0 <= (blk5000003_r0_reset ? 5'd1 : ((blk5000003_r0_live & blk5000003_r0_live) ? ((blk5000003_tok_r0 << 1) | (blk5000003_r0_c4_active & blk5000003_c4_branch_use_e4)) : blk5000003_tok_r0));
    if (!rst_n) blk5000004_r0_token_q <= 1'd0;
    else blk5000004_r0_token_q <= (blk5000003_r0_take_1 | (blk5000004_r0_token_q & (!blk5000004_r0_live)));
    if (!rst_n) blk5000005_r0_token_q <= 1'd0;
    else blk5000005_r0_token_q <= ((blk5000002_r0_live | blk5000004_r0_live) | (blk5000005_r0_token_q & (!blk5000005_r0_live)));
    if (!rst_n) blk5000006_r0_token_q <= 1'd0;
    else blk5000006_r0_token_q <= (blk5000007_r0_take_0 | (blk5000006_r0_token_q & (!blk5000006_r0_live)));
    if (!rst_n) blk5000007_r0_token_q <= 1'd0;
    else blk5000007_r0_token_q <= (blk5000005_r0_live | (blk5000007_r0_token_q & (!blk5000007_r0_take_0)));
    if (!rst_n) blk5000007_valid_q <= 4'd0;
    else blk5000007_valid_q <= blk5000007_valid_next_use_e0;
    if (!rst_n) blk5000007_admission_index_q <= 32'd0;
    else blk5000007_admission_index_q <= (blk5000007_r0_admit ? blk5000007_admission_next_use_e0 : blk5000007_admission_index_q);
    if (!rst_n) blk5000007_admission_started_q <= 1'd0;
    else blk5000007_admission_started_q <= (blk5000007_r0_admit ? (!blk5000007_admission_last_use_e0) : blk5000007_admission_started_q);
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= (((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk5000005_r0_live)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q <= ((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk5000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk5000005_r0_live)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0)))));
    if (!rst_n) stream_capture_b7_c0_p1_full_r0 <= 1'd0;
    else stream_capture_b7_c0_p1_full_r0 <= ((stream_capture_b7_c0_p1_full_r0 | stream_capture_b7_c0_p1_take_r0) & (!blk5000007_r0_admit));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((blk5000007_r0_preparation_next & stream_pin_endpoint2_available_next) & (!((stream_capture_b7_c0_p1_full_r0 | stream_capture_b7_c0_p1_take_r0) & (!blk5000007_r0_admit))));
    if (!rst_n) stream_reserved_b7_p2 <= 2'd0;
    else stream_reserved_b7_p2 <= ((stream_reserved_b7_p2 + (blk5000007_r0_admit ? 2'd1 : 2'd0)) - {{1{1'b0}}, blk5000007_r0_c3_selected});
    if (!rst_n) scalar_stage_r0 <= 1'd0;
    else scalar_stage_r0 <= (blk5000000_r0_reset ? 1'd0 : ((blk5000000_r0_live & (blk5000000_r0_step & (!blk5000000_r0_c1_active))) ? (scalar_stage_r0 + 1'd1) : scalar_stage_r0));
    pipeline_b7_v4108_g0_q <= (blk5000007_r0_c0_selected ? direct_out_b5000007_c0_s2_use_e0_exclude_c0_s2 : pipeline_b7_v4108_g0_q);
    pipeline_b7_v4109_g0_q <= (blk5000007_r0_c0_selected ? phi_resize_b7_r4109_to_b7_e0_use_e0 : pipeline_b7_v4109_g0_q);
    pipeline_b7_v4144_g0_q <= (stream_capture_b7_c0_p1_take_r0 ? blk5000007_write_1_0_4144_data : pipeline_b7_v4144_g0_q);
    pipeline_b7_v4145_g0_q <= (stream_capture_b7_c0_p1_take_r0 ? blk5000007_write_1_0_4145_data : pipeline_b7_v4145_g0_q);
end
// Asynchronous local-memory load data

wire signed [31:0] mem_store_b5000002_c0_s0_source = store_b2_c0_s0_payload_use_e0;
wire signed [15:0] mem_store_b5000002_c0_s0_converted = $unsigned(32'sd0 | $signed(((1'b0 | (1'b1 & ($signed(mem_store_b5000002_c0_s0_source[31:15]) > $signed(17'h0)))) ? 16'h7fff : ((1'b0 | (1'b1 & ($signed(17'h1ffff) > $signed(mem_store_b5000002_c0_s0_source[31:15])))) ? 16'h8000 : mem_store_b5000002_c0_s0_source[15:0]))));
wire [15:0] mem_store_b5000002_c0_s0_wdata = mem_store_b5000002_c0_s0_converted;
wire signed [31:0] mem_store_b5000002_c0_s1_source = store_b2_c0_s1_payload_use_e0;
wire signed [15:0] mem_store_b5000002_c0_s1_converted = $unsigned(32'sd0 | $signed(((1'b0 | (1'b1 & ($signed(mem_store_b5000002_c0_s1_source[31:15]) > $signed(17'h0)))) ? 16'h7fff : ((1'b0 | (1'b1 & ($signed(17'h1ffff) > $signed(mem_store_b5000002_c0_s1_source[31:15])))) ? 16'h8000 : mem_store_b5000002_c0_s1_source[15:0]))));
wire [15:0] mem_store_b5000002_c0_s1_wdata = mem_store_b5000002_c0_s1_converted;
wire signed [31:0] mem_store_b5000003_c4_s1_source = store_b3_c4_s1_payload_use_e4;
wire signed [15:0] mem_store_b5000003_c4_s1_converted = $unsigned(32'sd0 | $signed(((1'b0 | (1'b1 & ($signed(mem_store_b5000003_c4_s1_source[31:15]) > $signed(17'h0)))) ? 16'h7fff : ((1'b0 | (1'b1 & ($signed(17'h1ffff) > $signed(mem_store_b5000003_c4_s1_source[31:15])))) ? 16'h8000 : mem_store_b5000003_c4_s1_source[15:0]))));
wire [15:0] mem_store_b5000003_c4_s1_wdata = mem_store_b5000003_c4_s1_converted;
wire signed [31:0] mem_store_b5000003_c4_s3_source = store_b3_c4_s3_payload_use_e4;
wire signed [15:0] mem_store_b5000003_c4_s3_converted = $unsigned(32'sd0 | $signed(((1'b0 | (1'b1 & ($signed(mem_store_b5000003_c4_s3_source[31:15]) > $signed(17'h0)))) ? 16'h7fff : ((1'b0 | (1'b1 & ($signed(17'h1ffff) > $signed(mem_store_b5000003_c4_s3_source[31:15])))) ? 16'h8000 : mem_store_b5000003_c4_s3_source[15:0]))));
wire [15:0] mem_store_b5000003_c4_s3_wdata = mem_store_b5000003_c4_s3_converted;

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk5000002_c0_s0_bank1170_en = (blk5000002_r0_live && blk5000002_commit[0]);
wire [6:0] memory_commands_blk5000002_c0_s0_bank1170_addr = (1'sd0 & 7'h7f);
wire [0:0] memory_commands_blk5000002_c0_s1_bank1171_en = (blk5000002_r0_live && blk5000002_commit[0]);
wire [6:0] memory_commands_blk5000002_c0_s1_bank1171_addr = (1'sd0 & 7'h7f);
wire [0:0] memory_commands_blk5000003_c0_s2_bank1164_en = (blk5000003_r0_live && blk5000003_commit[0]);
wire [0:0] memory_commands_blk5000003_c0_s9_bank1168_en = (blk5000003_r0_live && blk5000003_commit[0]);
wire [0:0] memory_commands_blk5000003_c4_s1_bank1170_en = (blk5000003_r0_live && blk5000003_commit[3]);
wire [6:0] memory_commands_blk5000003_c4_s1_bank1170_addr = lreg_b5000003_c0_s17_17;
wire [0:0] memory_commands_blk5000003_c4_s3_bank1171_en = (blk5000003_r0_live && blk5000003_commit[3]);
wire [6:0] memory_commands_blk5000003_c4_s3_bank1171_addr = lreg_b5000003_c0_s18_18;
wire [0:0] memory_commands_blk5000007_c1_s0_bank1170_en = (blk5000007_r0_live && blk5000007_commit[1]);
wire [6:0] memory_commands_blk5000007_c1_s0_bank1170_addr = lreg_b5000007_c0_s0_0;
wire [0:0] memory_commands_blk5000007_c1_s3_bank1171_en = (blk5000007_r0_live && blk5000007_commit[1]);
wire [6:0] memory_commands_blk5000007_c1_s3_bank1171_addr = lreg_b5000007_c0_s0_0;
wire [6:0] memory_commands_bank1170_p0_address_0_value = (blk5000002_r0_live ? memory_commands_blk5000002_c0_s0_bank1170_addr : memory_commands_blk5000003_c4_s1_bank1170_addr);
wire [15:0] memory_commands_bank1170_p0_data_0_value = (blk5000002_r0_live ? mem_store_b5000002_c0_s0_wdata : mem_store_b5000003_c4_s1_wdata);
wire [0:0] memory_commands_bank1170_p0_en = (memory_commands_blk5000002_c0_s0_bank1170_en | memory_commands_blk5000003_c4_s1_bank1170_en);
wire [6:0] memory_commands_bank1171_p0_address_0_value = (blk5000002_r0_live ? memory_commands_blk5000002_c0_s1_bank1171_addr : memory_commands_blk5000003_c4_s3_bank1171_addr);
wire [15:0] memory_commands_bank1171_p0_data_0_value = (blk5000002_r0_live ? mem_store_b5000002_c0_s1_wdata : mem_store_b5000003_c4_s3_wdata);
wire [0:0] memory_commands_bank1171_p0_en = (memory_commands_blk5000002_c0_s1_bank1171_en | memory_commands_blk5000003_c4_s3_bank1171_en);
assign bank_1164_p1_en = memory_commands_blk5000003_c0_s2_bank1164_en;
assign bank_1168_p1_en = memory_commands_blk5000003_c0_s9_bank1168_en;
assign bank_1170_p0_en = memory_commands_bank1170_p0_en;
assign bank_1170_p0_addr = memory_commands_bank1170_p0_address_0_value;
assign bank_1170_p0_wdata = memory_commands_bank1170_p0_data_0_value;
assign bank_1170_p1_en = memory_commands_blk5000007_c1_s0_bank1170_en;
assign bank_1170_p1_addr = memory_commands_blk5000007_c1_s0_bank1170_addr;
assign bank_1171_p0_en = memory_commands_bank1171_p0_en;
assign bank_1171_p0_addr = memory_commands_bank1171_p0_address_0_value;
assign bank_1171_p0_wdata = memory_commands_bank1171_p0_data_0_value;
assign bank_1171_p1_en = memory_commands_blk5000007_c1_s3_bank1171_en;
assign bank_1171_p1_addr = memory_commands_blk5000007_c1_s3_bank1171_addr;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && (((memory_commands_blk5000002_c0_s0_bank1170_en) && (((memory_commands_blk5000002_c0_s0_bank1170_addr) !== bank_1170_p0_addr) || ((1'b1) !== memory_commands_bank1170_p0_en) || ((1'b1) && (((mem_store_b5000002_c0_s0_wdata) !== bank_1170_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk5000003_c4_s1_bank1170_en) && (((memory_commands_blk5000003_c4_s1_bank1170_addr) !== bank_1170_p0_addr) || ((1'b1) !== memory_commands_bank1170_p0_en) || ((1'b1) && (((mem_store_b5000003_c4_s1_wdata) !== bank_1170_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 1170 port 0 received conflicting scheduled commands");
    if (rst_n && (((memory_commands_blk5000002_c0_s1_bank1171_en) && (((memory_commands_blk5000002_c0_s1_bank1171_addr) !== bank_1171_p0_addr) || ((1'b1) !== memory_commands_bank1171_p0_en) || ((1'b1) && (((mem_store_b5000002_c0_s1_wdata) !== bank_1171_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk5000003_c4_s3_bank1171_en) && (((memory_commands_blk5000003_c4_s3_bank1171_addr) !== bank_1171_p0_addr) || ((1'b1) !== memory_commands_bank1171_p0_en) || ((1'b1) && (((mem_store_b5000003_c4_s3_wdata) !== bank_1171_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 1171 port 0 received conflicting scheduled commands");
end
`endif
`endif

// Architectural write networks (one-hot per context row)
wire arch_r4097_c0_we = (blk5000000_r0_live && blk5000000_commit[1]);
wire arch_r4098_c0_we = (blk5000000_r0_live && blk5000000_commit[1]);
wire arch_r4099_c0_we = (blk5000000_r0_live && blk5000000_commit[1]);
wire arch_r4100_c0_we = (blk5000000_r0_live && blk5000000_commit[1]);
wire arch_r4101_c0_we = (blk5000003_r0_live && blk5000003_commit[0]);
wire arch_r4102_c0_we = (blk5000003_r0_live && blk5000003_commit[0]);
wire arch_r4103_c0_we = (blk5000003_r0_live && blk5000003_commit[0]);
wire arch_r4107_c0_we = (blk5000005_r0_live && blk5000005_commit[0]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk5000000_r0_live) begin
        end
        if (blk5000001_r0_live) begin
        end
        if (blk5000002_r0_live) begin
        end
        if (blk5000003_r0_live) begin
        end
        if (blk5000004_r0_live) begin
        end
        if (blk5000005_r0_live) begin
        end
        if (blk5000006_r0_live) begin
        end
        if (blk5000007_r0_live) begin
        end
        if (blk5000000_r0_take_0) begin
        end
        if (blk5000000_r0_take_1) begin
        end
        if (blk5000001_r0_live) begin
        end
        if (blk5000002_r0_live) begin
        end
        if (blk5000003_r0_take_0) begin
        end
        if (blk5000003_r0_take_1) begin
        end
        if (blk5000004_r0_live) begin
        end
        if (blk5000005_r0_live) begin
        end
        if (blk5000006_r0_live) begin
        end
        if (blk5000007_r0_take_0) begin
        end
    end
    if (stream_capture_b0_c0_p0_write) arch_r4096 <= blk5000000_write_1_0_4096_data;
    if (arch_r4097_c0_we) arch_r4097 <= rescaled_b5000000_c1_s0;
    if (arch_r4098_c0_we) arch_r4098 <= rescaled_b5000000_c1_s2;
    if (arch_r4099_c0_we) arch_r4099 <= rescaled_b5000000_c1_s0;
    if (arch_r4100_c0_we) arch_r4100 <= rescaled_b5000000_c1_s2;
    if (arch_r4101_c0_we) arch_r4101 <= direct_out_b5000003_c0_s16_use_e0_exclude_c0_s16;
    if (arch_r4102_c0_we) arch_r4102 <= direct_out_b5000003_c0_s19_use_e0_exclude_c0_s19;
    if (arch_r4103_c0_we) arch_r4103 <= direct_out_b5000003_c0_s20_use_e0_exclude_c0_s20;
    if (arch_r4107_c0_we) arch_r4107 <= direct_out_b5000005_c0_s1_use_e0_exclude_c0_s1;
    if (stream_capture_b0_c0_p0_write) arch_r4115 <= blk5000000_write_1_0_4115_data;
    if (stream_capture_b0_c0_p0_write) arch_r4116 <= blk5000000_write_1_0_4116_data;
end

always @(posedge clk) begin
    if (capture_b3_c0_s8_enable_source_issue) lreg_b5000003_c0_s8_8 <= fu_c0_int_select__w27__s27__s27__u1__VLUT14_0_y;
    if (capture_b3_c0_s15_enable_source_issue) lreg_b5000003_c0_s15_15 <= fu_c0_int_select__w27__s27__s27__u1__VLUT14_1_y;
    if (capture_b3_c0_s17_enable_source_issue) lreg_b5000003_c0_s17_17 <= direct_out_b5000003_c0_s17_use_e0_exclude_c0_s17;
    if (capture_b3_c0_s18_enable_source_issue) lreg_b5000003_c0_s18_18 <= direct_out_b5000003_c0_s18_use_e0_exclude_c0_s18;
    if (capture_b7_c0_s0_enable_source_issue) lreg_b5000007_c0_s0_0 <= pipeline_b7_v4108_g0_read_e0_w7u;
end

endmodule
