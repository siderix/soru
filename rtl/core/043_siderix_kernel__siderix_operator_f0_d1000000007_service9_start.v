// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000007_service9_start (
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
    input stream_pin_endpoint1_available,
    input stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    input stream_pin_endpoint1_drained,
    input stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    output [1:0] stream_pin_endpoint1_reserved,
    output stream_pin_endpoint1_quota,
    output stream_pin_endpoint1_enqueue,
    output [1:0] stream_pin_endpoint1_release,
    output stream_pin_endpoint1_publication,
    input stream_pin_endpoint1_available_next,
    output [1:0] stream_pin_endpoint1_reserved_next,
    output stream_pin_endpoint1_quota_next,
    output [31:0] stream_pin_endpoint1_field0,
    output [31:0] stream_pin_endpoint1_field1,
    output [31:0] stream_pin_endpoint1_field2,
    output [31:0] stream_pin_endpoint1_field3,
    output [31:0] stream_pin_endpoint1_field4,
    output [31:0] stream_pin_endpoint1_field5,
    output [31:0] stream_pin_endpoint1_field6,
    output [31:0] stream_pin_endpoint1_field7,
    output [31:0] stream_pin_endpoint1_field8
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
    string siderix_stream_frames;
    string siderix_stream_tokens;
    `endif
    // M14 kernel interface contract:
//   param `frames` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `frames`
//   param `tokens` (out, stream [288b, 9 field(s), 36B storage], axis, data=288b) → stream `tokens`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk6000001_admission_first_q = 1'd1;
reg blk6000001_token_first_s0 = 1'd0;
reg blk6000001_token_first_s1 = 1'd0;
reg blk6000001_token_first_s2 = 1'd0;
reg blk6000001_token_first_s3 = 1'd0;
reg blk6000001_token_last_token_s0 = 1'd0;
reg blk6000001_token_last_token_s1 = 1'd0;
reg blk6000001_token_last_token_s2 = 1'd0;
reg blk6000001_token_last_token_s3 = 1'd0;
reg blk6000001_r0_pending_q = 1'd1;
reg launch_seen_q = 1'd0;
reg blk6000001_r0_token_q = 1'd0;
reg [3:0] blk6000001_valid_q = 4'd0;
reg [1:0] blk6000001_phase_q = 2'd0;
reg [31:0] pipeline_b1_v4105_g1_q = 32'd0;
reg stream_capture_b1_c0_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg [1:0] stream_reserved_b1_p1 = 2'd0;
reg capture_b1_c1_s56_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s56_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s56_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s56_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s56_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s56_enable_source_r0_age4_q = 1'd0;
reg capture_b1_c1_s66_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s66_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s66_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s66_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s66_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s66_enable_source_r0_age4_q = 1'd0;
reg capture_b1_c1_s67_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s67_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s67_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s67_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s67_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s67_enable_source_r0_age4_q = 1'd0;
reg capture_b1_c1_s68_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s68_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s68_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s68_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s68_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s68_enable_source_r0_age4_q = 1'd0;
reg capture_b1_c1_s69_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s69_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s69_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s69_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s69_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s69_enable_source_r0_age4_q = 1'd0;
reg capture_b1_c1_s70_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s70_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s70_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s70_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s70_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s70_enable_source_r0_age4_q = 1'd0;
reg capture_b1_c1_s71_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s71_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s71_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s71_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s71_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s71_enable_source_r0_age4_q = 1'd0;
reg capture_b1_c1_s72_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s72_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s72_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s72_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s72_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s72_enable_source_r0_age4_q = 1'd0;
reg capture_b1_c1_s73_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s73_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s73_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s73_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s73_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s73_enable_source_r0_age4_q = 1'd0;
reg capture_b1_c1_s74_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s74_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s74_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s74_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s74_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s74_enable_source_r0_age4_q = 1'd0;
reg capture_b1_c1_s75_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s75_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s75_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s75_enable_source_r0_age2_q = 1'd0;
reg capture_b1_c1_s75_enable_source_r0_age3_q = 1'd0;
reg capture_b1_c1_s75_enable_source_r0_age4_q = 1'd0;
reg [31:0] pipeline_b1_v4096_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4097_g0_q = 16'd0;
reg [31:0] pipeline_b1_v4098_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4105_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4106_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4107_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4108_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4109_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4110_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4111_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4112_g0_q = 32'd0;
reg pipeline_b1_v4113_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4114_g0_q = 32'd0;
wire blk6000001_stream_request_i125_r0;
wire blk6000001_admission_first = blk6000001_admission_first_q;
wire blk6000001_r0_candidate;
wire blk6000001_r0_admit;
wire blk6000001_r0_preparation_next;
wire [1:0] blk6000001_phase_next_use_e0;
wire blk6000001_r0_candidate_next;
wire blk6000001_r0_live = blk6000001_r0_token_q;
wire blk6000001_r0_c0_active = ((!(|blk6000001_phase_q)) & blk6000001_r0_admit);
wire blk6000001_r0_c1_active = (blk6000001_r0_live & (($unsigned(blk6000001_phase_q) == $unsigned(2'd1)) & (((blk6000001_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk6000001_r0_c2_active = (blk6000001_r0_live & (($unsigned(blk6000001_phase_q) == $unsigned(2'd2)) & (((blk6000001_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk6000001_r0_c3_active = (blk6000001_r0_live & ((!(|blk6000001_phase_q)) & (((blk6000001_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk6000001_r0_c4_active = (blk6000001_r0_live & (($unsigned(blk6000001_phase_q) == $unsigned(2'd1)) & (((blk6000001_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk6000001_r0_c5_active = (blk6000001_r0_live & (($unsigned(blk6000001_phase_q) == $unsigned(2'd2)) & (((blk6000001_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk6000001_r0_c6_active = (blk6000001_r0_live & ((!(|blk6000001_phase_q)) & (((blk6000001_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk6000001_r0_c7_active = (blk6000001_r0_live & (($unsigned(blk6000001_phase_q) == $unsigned(2'd1)) & (((blk6000001_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk6000001_r0_c9_active = (blk6000001_r0_live & ((!(|blk6000001_phase_q)) & (((blk6000001_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk6000001_c0_execute = (blk6000001_r0_live & (!(|blk6000001_phase_q)));
wire blk6000001_r0_c0_selected = (blk6000001_r0_c0_active & blk6000001_r0_live);
wire blk6000001_c1_execute = (blk6000001_r0_live & ($unsigned(blk6000001_phase_q) == $unsigned(2'd1)));
wire blk6000001_r0_c1_selected = (blk6000001_r0_c1_active & blk6000001_r0_live);
wire blk6000001_c2_execute = (blk6000001_r0_live & ($unsigned(blk6000001_phase_q) == $unsigned(2'd2)));
wire blk6000001_r0_c2_selected = (blk6000001_r0_c2_active & blk6000001_r0_live);
wire blk6000001_r0_c3_selected = (blk6000001_r0_c3_active & blk6000001_r0_live);
wire blk6000001_r0_c4_selected = (blk6000001_r0_c4_active & blk6000001_r0_live);
wire blk6000001_r0_c5_selected = (blk6000001_r0_c5_active & blk6000001_r0_live);
wire blk6000001_r0_c6_selected = (blk6000001_r0_c6_active & blk6000001_r0_live);
wire blk6000001_r0_c7_selected = (blk6000001_r0_c7_active & blk6000001_r0_live);
wire blk6000001_c9_token_last = blk6000001_token_last_token_s2;
wire blk6000001_r0_c9_selected = (blk6000001_r0_c9_active & blk6000001_r0_live);
wire [8:0] blk6000001_commit = {blk6000001_r0_c9_selected, blk6000001_r0_c7_selected, blk6000001_r0_c6_selected, blk6000001_r0_c5_selected, blk6000001_r0_c4_selected, blk6000001_r0_c3_selected, blk6000001_r0_c2_selected, blk6000001_r0_c1_selected, blk6000001_r0_c0_selected};
wire [31:0] pipeline_b1_v4098_g0_read_e0_w32s = pipeline_b1_v4098_g0_q;
wire [31:0] direct_out_b6000001_c0_s0_use_e0_exclude_c0_s0 = (pipeline_b1_v4098_g0_read_e0_w32s + 32'd4294967295);
wire [31:0] direct_out_b6000001_c0_s1_use_e0_exclude_c0_s1 = ({{5{(($signed(direct_out_b6000001_c0_s0_use_e0_exclude_c0_s0[26:0]) < 27'sd0) ? 1'b1 : 1'b0)}}, direct_out_b6000001_c0_s0_use_e0_exclude_c0_s0[26:0]} << 5);
wire direct_out_b6000001_c0_s2_use_e0_exclude_c0_s2 = (|pipeline_b1_v4098_g0_read_e0_w32s);
wire direct_out_b6000001_c0_s3_use_e0_exclude_c0_s3 = (|direct_out_b6000001_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b6000001_c0_s4_use_e0_exclude_c0_s4 = (!(|direct_out_b6000001_c0_s0_use_e0_exclude_c0_s0));
wire [31:0] direct_out_b6000001_c0_s5_use_e0_exclude_c0_s5 = (pipeline_b1_v4098_g0_read_e0_w32s + 32'd1);
wire [15:0] pipeline_b1_v4097_g0_read_e1_w16u = pipeline_b1_v4097_g0_q;
wire [31:0] direct_out_b6000001_c1_s0_use_e1_exclude_c1_s0;
wire direct_out_b6000001_c1_s1_use_e1_exclude_c1_s1 = ($unsigned(direct_out_b6000001_c1_s0_use_e1_exclude_c1_s0) < $unsigned(32'd32));
wire [31:0] direct_out_b6000001_c1_s2_use_e1_exclude_c1_s2 = ({{16{1'b0}}, pipeline_b1_v4097_g0_read_e1_w16u} << 16);
wire [29:0] pipeline_b1_v4105_g0_read_e1_w30s = pipeline_b1_v4105_g0_q;
wire [31:0] direct_out_b6000001_c1_s3_use_e1_exclude_c1_s3 = ({{2{(($signed(pipeline_b1_v4105_g0_read_e1_w30s) < 30'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4105_g0_read_e1_w30s} << 2);
wire [31:0] pipeline_b1_v4105_g0_read_e1_w32s = pipeline_b1_v4105_g0_q;
wire [31:0] direct_out_b6000001_c1_s4_use_e1_exclude_c1_s4 = (direct_out_b6000001_c1_s3_use_e1_exclude_c1_s3 - pipeline_b1_v4105_g0_read_e1_w32s);
wire [15:0] pipeline_b1_v4106_g0_read_e1_w16s = pipeline_b1_v4106_g0_q;
wire [17:0] direct_out_b6000001_c1_s6_use_e1_exclude_c1_s6 = ({{2{1'b0}}, pipeline_b1_v4106_g0_read_e1_w16s} << 2);
wire [1:0] direct_out_b6000001_c1_s7_use_e1_exclude_c1_s7 = (pipeline_b1_v4105_g0_read_e1_w32s >> 30);
wire [31:0] direct_out_b6000001_c1_s8_use_e1_exclude_c1_s8 = ({{14{1'b0}}, direct_out_b6000001_c1_s6_use_e1_exclude_c1_s6} | {{30{1'b0}}, direct_out_b6000001_c1_s7_use_e1_exclude_c1_s7});
wire [31:0] direct_out_b6000001_c1_s9_use_e1_exclude_c1_s9 = (direct_out_b6000001_c1_s4_use_e1_exclude_c1_s4 + 32'd400000);
wire [31:0] direct_out_b6000001_c1_s10_use_e1_exclude_c1_s10 = (direct_out_b6000001_c1_s8_use_e1_exclude_c1_s8 - {{16{1'b0}}, pipeline_b1_v4106_g0_read_e1_w16s});
wire direct_out_b6000001_c1_s11_use_e1_exclude_c1_s11 = ($unsigned(direct_out_b6000001_c1_s3_use_e1_exclude_c1_s3) < $unsigned(pipeline_b1_v4105_g0_read_e1_w32s));
wire [31:0] direct_out_b6000001_c1_s12_use_e1_exclude_c1_s12 = (direct_out_b6000001_c1_s10_use_e1_exclude_c1_s10 - {{31{1'b0}}, direct_out_b6000001_c1_s11_use_e1_exclude_c1_s11});
wire direct_out_b6000001_c1_s13_use_e1_exclude_c1_s13 = ($unsigned(direct_out_b6000001_c1_s9_use_e1_exclude_c1_s9) < $unsigned(direct_out_b6000001_c1_s4_use_e1_exclude_c1_s4));
wire [31:0] direct_out_b6000001_c1_s14_use_e1_exclude_c1_s14 = (direct_out_b6000001_c1_s12_use_e1_exclude_c1_s12 + {{31{1'b0}}, direct_out_b6000001_c1_s13_use_e1_exclude_c1_s13});
wire [23:0] direct_out_b6000001_c1_s15_use_e1_exclude_c1_s15 = (direct_out_b6000001_c1_s14_use_e1_exclude_c1_s14 >> 8);
wire [31:0] direct_out_b6000001_c1_s16_use_e1_exclude_c1_s16 = ({{24{(($signed(direct_out_b6000001_c1_s14_use_e1_exclude_c1_s14[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b6000001_c1_s14_use_e1_exclude_c1_s14[7:0]} << 24);
wire [23:0] direct_out_b6000001_c1_s17_use_e1_exclude_c1_s17 = (direct_out_b6000001_c1_s9_use_e1_exclude_c1_s9 >> 8);
wire [31:0] direct_out_b6000001_c1_s18_use_e1_exclude_c1_s18 = ({{8{1'b0}}, direct_out_b6000001_c1_s17_use_e1_exclude_c1_s17} | direct_out_b6000001_c1_s16_use_e1_exclude_c1_s16);
wire [31:0] pipeline_b1_v4106_g0_read_e1_w32s = pipeline_b1_v4106_g0_q;
wire [15:0] direct_out_b6000001_c1_s19_use_e1_exclude_c1_s19 = (pipeline_b1_v4106_g0_read_e1_w32s >> 16);
wire [14:0] direct_out_b6000001_c1_s20_use_e1_exclude_c1_s20 = direct_out_b6000001_c1_s19_use_e1_exclude_c1_s19[14:0];
wire [5:0] direct_out_b6000001_c1_s21_use_e1_exclude_c1_s21 = (direct_out_b6000001_c1_s1_use_e1_exclude_c1_s1 ? direct_out_b6000001_c1_s0_use_e1_exclude_c1_s0[5:0] : 6'd32);
wire [9:0] direct_out_b6000001_c1_s22_use_e1_exclude_c1_s22 = ({{4{1'b0}}, direct_out_b6000001_c1_s21_use_e1_exclude_c1_s21} << 4);
wire [31:0] pipeline_b1_v4114_g0_read_e1_w32s = pipeline_b1_v4114_g0_q;
wire [31:0] direct_out_b6000001_c1_s23_use_e1_exclude_c1_s23 = (pipeline_b1_v4105_g0_read_e1_w32s | pipeline_b1_v4114_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4109_g0_read_e1_w32s = pipeline_b1_v4109_g0_q;
wire [31:0] pipeline_b1_v4108_g0_read_e1_w32s = pipeline_b1_v4108_g0_q;
wire [31:0] direct_out_b6000001_c1_s24_use_e1_exclude_c1_s24 = (pipeline_b1_v4109_g0_read_e1_w32s | pipeline_b1_v4108_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4107_g0_read_e1_w32s = pipeline_b1_v4107_g0_q;
wire [31:0] direct_out_b6000001_c1_s25_use_e1_exclude_c1_s25 = (pipeline_b1_v4107_g0_read_e1_w32s | pipeline_b1_v4106_g0_read_e1_w32s);
wire [31:0] pipeline_b1_v4111_g0_read_e1_w32s = pipeline_b1_v4111_g0_q;
wire [31:0] pipeline_b1_v4110_g0_read_e1_w32s = pipeline_b1_v4110_g0_q;
wire [31:0] direct_out_b6000001_c1_s26_use_e1_exclude_c1_s26 = (pipeline_b1_v4111_g0_read_e1_w32s | pipeline_b1_v4110_g0_read_e1_w32s);
wire [31:0] direct_out_b6000001_c1_s27_use_e1_exclude_c1_s27 = (direct_out_b6000001_c1_s25_use_e1_exclude_c1_s25 | direct_out_b6000001_c1_s23_use_e1_exclude_c1_s23);
wire [31:0] direct_out_b6000001_c1_s28_use_e1_exclude_c1_s28 = (direct_out_b6000001_c1_s26_use_e1_exclude_c1_s26 | direct_out_b6000001_c1_s24_use_e1_exclude_c1_s24);
wire [31:0] direct_out_b6000001_c1_s29_use_e1_exclude_c1_s29 = (direct_out_b6000001_c1_s28_use_e1_exclude_c1_s28 | direct_out_b6000001_c1_s27_use_e1_exclude_c1_s27);
wire [31:0] pipeline_b1_v4112_g0_read_e1_w32s = pipeline_b1_v4112_g0_q;
wire direct_out_b6000001_c1_s30_use_e1_exclude_c1_s30 = (!(|pipeline_b1_v4112_g0_read_e1_w32s));
wire direct_out_b6000001_c1_s31_use_e1_exclude_c1_s31 = (|direct_out_b6000001_c1_s29_use_e1_exclude_c1_s29);
wire pipeline_b1_v4113_g0_read_e1_w1u = pipeline_b1_v4113_g0_q;
wire direct_out_b6000001_c1_s32_use_e1_exclude_c1_s32 = (pipeline_b1_v4113_g0_read_e1_w1u & direct_out_b6000001_c1_s30_use_e1_exclude_c1_s30);
wire direct_out_b6000001_c1_s33_use_e1_exclude_c1_s33 = (!direct_out_b6000001_c1_s32_use_e1_exclude_c1_s32);
wire direct_out_b6000001_c1_s34_use_e1_exclude_c1_s34 = (!(|direct_out_b6000001_c1_s29_use_e1_exclude_c1_s29));
wire direct_out_b6000001_c1_s35_use_e1_exclude_c1_s35 = (direct_out_b6000001_c1_s32_use_e1_exclude_c1_s32 & direct_out_b6000001_c1_s31_use_e1_exclude_c1_s31);
wire direct_out_b6000001_c1_s36_use_e1_exclude_c1_s36;
wire [31:0] direct_out_b6000001_c1_s37_use_e1_exclude_c1_s37 = {pipeline_b1_v4109_g0_read_e1_w32s[7:0], pipeline_b1_v4109_g0_read_e1_w32s[15:8], pipeline_b1_v4109_g0_read_e1_w32s[23:16], pipeline_b1_v4109_g0_read_e1_w32s[31:24]};
wire [23:0] direct_out_b6000001_c1_s38_use_e1_exclude_c1_s38 = (pipeline_b1_v4111_g0_read_e1_w32s >> 8);
wire [15:0] direct_out_b6000001_c1_s39_use_e1_exclude_c1_s39 = (direct_out_b6000001_c1_s38_use_e1_exclude_c1_s38[15:0] & 16'd65280);
wire [7:0] direct_out_b6000001_c1_s40_use_e1_exclude_c1_s40 = (pipeline_b1_v4111_g0_read_e1_w32s >> 24);
wire [31:0] direct_out_b6000001_c1_s41_use_e1_exclude_c1_s41 = ({{16{(($signed(direct_out_b6000001_c1_s37_use_e1_exclude_c1_s37[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b6000001_c1_s37_use_e1_exclude_c1_s37[15:0]} << 16);
wire [31:0] direct_out_b6000001_c1_s42_use_e1_exclude_c1_s42 = {pipeline_b1_v4110_g0_read_e1_w32s[7:0], pipeline_b1_v4110_g0_read_e1_w32s[15:8], pipeline_b1_v4110_g0_read_e1_w32s[23:16], pipeline_b1_v4110_g0_read_e1_w32s[31:24]};
wire [15:0] direct_out_b6000001_c1_s43_use_e1_exclude_c1_s43 = (direct_out_b6000001_c1_s42_use_e1_exclude_c1_s42 >> 16);
wire [15:0] direct_out_b6000001_c1_s44_use_e1_exclude_c1_s44 = (direct_out_b6000001_c1_s43_use_e1_exclude_c1_s43 & 16'd65280);
wire [31:0] direct_out_b6000001_c1_s45_use_e1_exclude_c1_s45 = (direct_out_b6000001_c1_s41_use_e1_exclude_c1_s41 | {{16{1'b0}}, direct_out_b6000001_c1_s44_use_e1_exclude_c1_s44});
wire [31:0] direct_out_b6000001_c1_s46_use_e1_exclude_c1_s46 = (direct_out_b6000001_c1_s45_use_e1_exclude_c1_s45 | 32'd1);
wire [31:0] direct_out_b6000001_c1_s47_use_e1_exclude_c1_s47 = ({{16{1'b0}}, direct_out_b6000001_c1_s39_use_e1_exclude_c1_s39} | direct_out_b6000001_c1_s2_use_e1_exclude_c1_s2);
wire [31:0] direct_out_b6000001_c1_s48_use_e1_exclude_c1_s48 = ({{24{1'b0}}, direct_out_b6000001_c1_s40_use_e1_exclude_c1_s40} | direct_out_b6000001_c1_s47_use_e1_exclude_c1_s47);
wire direct_out_b6000001_c1_s49_use_e1_exclude_c1_s49 = (direct_out_b6000001_c1_s36_use_e1_exclude_c1_s36 | direct_out_b6000001_c1_s35_use_e1_exclude_c1_s35);
wire [31:0] direct_out_b6000001_c1_s50_use_e1_exclude_c1_s50 = {pipeline_b1_v4111_g0_read_e1_w32s[7:0], pipeline_b1_v4111_g0_read_e1_w32s[15:8], pipeline_b1_v4111_g0_read_e1_w32s[23:16], pipeline_b1_v4111_g0_read_e1_w32s[31:24]};
wire [15:0] direct_out_b6000001_c1_s51_use_e1_exclude_c1_s51 = (direct_out_b6000001_c1_s50_use_e1_exclude_c1_s50 >> 16);
wire [31:0] direct_out_b6000001_c1_s52_use_e1_exclude_c1_s52 = ({{16{(($signed(direct_out_b6000001_c1_s42_use_e1_exclude_c1_s42[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b6000001_c1_s42_use_e1_exclude_c1_s42[15:0]} << 16);
wire [27:0] direct_out_b6000001_c1_s53_use_e1_exclude_c1_s53 = (direct_out_b6000001_c1_s52_use_e1_exclude_c1_s52[27:0] & 28'd268369920);
wire [27:0] direct_out_b6000001_c1_s54_use_e1_exclude_c1_s54 = (direct_out_b6000001_c1_s53_use_e1_exclude_c1_s53 | {{12{1'b0}}, direct_out_b6000001_c1_s51_use_e1_exclude_c1_s51});
wire direct_out_b6000001_c1_s55_use_e1_exclude_c1_s55;
wire direct_out_b6000001_c1_s56_use_e1_exclude_c1_s56 = (direct_out_b6000001_c1_s32_use_e1_exclude_c1_s32 & direct_out_b6000001_c1_s34_use_e1_exclude_c1_s34);
wire direct_out_b6000001_c1_s57_use_e1_exclude_c1_s57 = (direct_out_b6000001_c1_s56_use_e1_exclude_c1_s56 | direct_out_b6000001_c1_s55_use_e1_exclude_c1_s55);
wire [31:0] direct_out_b6000001_c1_s58_use_e1_exclude_c1_s58;
wire [31:0] direct_out_b6000001_c1_s59_use_e1_exclude_c1_s59 = (direct_out_b6000001_c1_s56_use_e1_exclude_c1_s56 ? 32'd0 : direct_out_b6000001_c1_s48_use_e1_exclude_c1_s48);
wire [27:0] direct_out_b6000001_c1_s60_use_e1_exclude_c1_s60 = (direct_out_b6000001_c1_s56_use_e1_exclude_c1_s56 ? 28'd0 : direct_out_b6000001_c1_s54_use_e1_exclude_c1_s54);
wire [31:0] direct_out_b6000001_c1_s61_use_e1_exclude_c1_s61 = (direct_out_b6000001_c1_s56_use_e1_exclude_c1_s56 ? 32'd3 : direct_out_b6000001_c1_s46_use_e1_exclude_c1_s46);
wire [15:0] pipeline_b1_v4114_g0_read_e1_w16s = pipeline_b1_v4114_g0_q;
wire [10:0] direct_out_b6000001_c1_s63_use_e1_exclude_c1_s63 = (pipeline_b1_v4113_g0_read_e1_w1u ? 11'd1026 : 11'd2);
wire [10:0] direct_out_b6000001_c1_s64_use_e1_exclude_c1_s64 = ({{1{1'b0}}, direct_out_b6000001_c1_s22_use_e1_exclude_c1_s22} | direct_out_b6000001_c1_s63_use_e1_exclude_c1_s63);
wire direct_out_b6000001_c1_s65_use_e1_exclude_c1_s65;
wire [31:0] direct_out_b6000001_c1_s66_use_e1_exclude_c1_s66 = (direct_out_b6000001_c1_s55_use_e1_exclude_c1_s55 ? pipeline_b1_v4111_g0_read_e1_w32s : 32'd0);
wire [31:0] direct_out_b6000001_c1_s67_use_e1_exclude_c1_s67 = (direct_out_b6000001_c1_s55_use_e1_exclude_c1_s55 ? pipeline_b1_v4110_g0_read_e1_w32s : 32'd0);
wire [31:0] direct_out_b6000001_c1_s68_use_e1_exclude_c1_s68 = (direct_out_b6000001_c1_s55_use_e1_exclude_c1_s55 ? pipeline_b1_v4109_g0_read_e1_w32s : 32'd0);
wire [31:0] direct_out_b6000001_c1_s69_use_e1_exclude_c1_s69 = (direct_out_b6000001_c1_s55_use_e1_exclude_c1_s55 ? pipeline_b1_v4108_g0_read_e1_w32s : 32'd0);
wire [31:0] direct_out_b6000001_c1_s70_use_e1_exclude_c1_s70 = (direct_out_b6000001_c1_s55_use_e1_exclude_c1_s55 ? pipeline_b1_v4107_g0_read_e1_w32s : 32'd0);
wire direct_out_b6000001_c1_s71_use_e1_exclude_c1_s71 = (direct_out_b6000001_c1_s65_use_e1_exclude_c1_s65 | direct_out_b6000001_c1_s56_use_e1_exclude_c1_s56);
wire [31:0] direct_out_b6000001_c1_s72_use_e1_exclude_c1_s72 = (direct_out_b6000001_c1_s71_use_e1_exclude_c1_s71 ? direct_out_b6000001_c1_s59_use_e1_exclude_c1_s59 : pipeline_b1_v4106_g0_read_e1_w32s);
wire [31:0] direct_out_b6000001_c1_s73_use_e1_exclude_c1_s73 = (direct_out_b6000001_c1_s71_use_e1_exclude_c1_s71 ? {{4{1'b0}}, direct_out_b6000001_c1_s60_use_e1_exclude_c1_s60} : pipeline_b1_v4114_g0_read_e1_w32s);
wire [31:0] direct_out_b6000001_c1_s74_use_e1_exclude_c1_s74 = (direct_out_b6000001_c1_s71_use_e1_exclude_c1_s71 ? direct_out_b6000001_c1_s61_use_e1_exclude_c1_s61 : {{21{1'b0}}, direct_out_b6000001_c1_s64_use_e1_exclude_c1_s64});
wire direct_out_b6000001_c1_s75_use_e1_exclude_c1_s75 = (direct_out_b6000001_c1_s65_use_e1_exclude_c1_s65 | direct_out_b6000001_c1_s57_use_e1_exclude_c1_s57);
wire [15:0] direct_out_b6000001_c1_s76_use_e1_exclude_c1_s76 = (direct_out_b6000001_c1_s75_use_e1_exclude_c1_s75 ? pipeline_b1_v4097_g0_read_e1_w16u : pipeline_b1_v4114_g0_read_e1_w16s);
wire [31:0] direct_out_b6000001_c1_s77_use_e1_exclude_c1_s77 = (direct_out_b6000001_c1_s75_use_e1_exclude_c1_s75 ? direct_out_b6000001_c1_s58_use_e1_exclude_c1_s58 : 32'd1);
wire [31:0] product_word_b1_c2_s1_use_e4_exclude_c2_s1;
wire [31:0] product_word_b1_c2_s3_use_e4_exclude_c2_s3;
wire [28:0] direct_out_b6000001_c2_s4_use_e2_exclude_c2_s4;
wire [31:0] product_word_b1_c3_s1_use_e5_exclude_c3_s1;
wire [31:0] direct_out_b6000001_c4_s1_use_e4_exclude_c4_s1;
wire [31:0] direct_out_b6000001_c4_s2_use_e4_exclude_c4_s2 = (direct_out_b6000001_c4_s1_use_e4_exclude_c4_s1 & 32'd4294967288);
wire [31:0] direct_out_b6000001_c4_s3_use_e4_exclude_c4_s3;
wire [31:0] direct_out_b6000001_c4_s4_use_e4_exclude_c4_s4 = (direct_out_b6000001_c4_s2_use_e4_exclude_c4_s2 + direct_out_b6000001_c4_s3_use_e4_exclude_c4_s3);
wire direct_out_b6000001_c4_s5_use_e4_exclude_c4_s5;
wire direct_out_b6000001_c4_s6_use_e4_exclude_c4_s6 = ($unsigned(direct_out_b6000001_c4_s4_use_e4_exclude_c4_s4) < $unsigned(direct_out_b6000001_c4_s2_use_e4_exclude_c4_s2));
wire [31:0] direct_out_b6000001_c4_s7_use_e4_exclude_c4_s7 = (product_word_b1_c2_s1_use_e4_exclude_c2_s1 + {{31{1'b0}}, direct_out_b6000001_c4_s5_use_e4_exclude_c4_s5});
wire [31:0] direct_out_b6000001_c4_s8_use_e4_exclude_c4_s8 = (product_word_b1_c2_s3_use_e4_exclude_c2_s3 + {{31{1'b0}}, direct_out_b6000001_c4_s6_use_e4_exclude_c4_s6});
wire [31:0] direct_out_b6000001_c5_s0_use_e5_exclude_c5_s0;
wire [31:0] direct_out_b6000001_c5_s1_use_e5_exclude_c5_s1;
wire [31:0] direct_out_b6000001_c5_s2_use_e5_exclude_c5_s2 = (direct_out_b6000001_c5_s0_use_e5_exclude_c5_s0 + direct_out_b6000001_c5_s1_use_e5_exclude_c5_s1);
wire direct_out_b6000001_c5_s3_use_e5_exclude_c5_s3;
wire [31:0] direct_out_b6000001_c5_s4_use_e5_exclude_c5_s4 = (product_word_b1_c3_s1_use_e5_exclude_c3_s1 + {{31{1'b0}}, direct_out_b6000001_c5_s3_use_e5_exclude_c5_s3});
wire direct_out_b6000001_c5_s5_use_e5_exclude_c5_s5 = ($unsigned(direct_out_b6000001_c5_s2_use_e5_exclude_c5_s2) < $unsigned(direct_out_b6000001_c5_s0_use_e5_exclude_c5_s0));
wire [31:0] direct_out_b6000001_c5_s6_use_e5_exclude_c5_s6 = (direct_out_b6000001_c5_s4_use_e5_exclude_c5_s4 + {{31{1'b0}}, direct_out_b6000001_c5_s5_use_e5_exclude_c5_s5});
wire [31:0] direct_out_b6000001_c5_s7_use_e5_exclude_c5_s7 = ({{28{(($signed(direct_out_b6000001_c5_s6_use_e5_exclude_c5_s6[3:0]) < 4'sd0) ? 1'b1 : 1'b0)}}, direct_out_b6000001_c5_s6_use_e5_exclude_c5_s6[3:0]} << 28);
wire [27:0] direct_out_b6000001_c5_s8_use_e5_exclude_c5_s8 = (direct_out_b6000001_c5_s2_use_e5_exclude_c5_s2 >> 4);
wire [29:0] direct_out_b6000001_c5_s9_use_e5_exclude_c5_s9 = ({{2{1'b0}}, direct_out_b6000001_c5_s8_use_e5_exclude_c5_s8} | direct_out_b6000001_c5_s7_use_e5_exclude_c5_s7[29:0]);
wire [31:0] pipeline_b1_v4096_g0_read_e6_w32s = pipeline_b1_v4096_g0_q;
wire [31:0] pipeline_b1_v4105_g1_read_e6_w32s = pipeline_b1_v4105_g1_q;
wire [31:0] direct_out_b6000001_c6_s1_use_e6_exclude_c6_s1;
wire [31:0] direct_out_b6000001_c6_s3_use_e6_exclude_c6_s3;
wire [31:0] direct_out_b6000001_c6_s4_use_e6_exclude_c6_s4 = (direct_out_b6000001_c6_s3_use_e6_exclude_c6_s3 + 32'd145620992);
wire [3:0] blk6000001_valid_next_use_e2 = ((!(|blk6000001_phase_q)) ? (((blk6000001_valid_q & (4'd15 ^ ({{3{1'b0}}, blk6000001_r0_c9_selected} << 2))) << 1) | {{3{1'b0}}, blk6000001_r0_admit}) : (blk6000001_valid_q & (4'd15 ^ ({{3{1'b0}}, blk6000001_r0_c9_selected} << 2))));
wire [1:0] blk6000001_phase_next_use_e2 = ((((blk6000001_r0_c9_selected & blk6000001_c9_token_last) | (!blk6000001_r0_live)) & (!(|blk6000001_valid_next_use_e2))) ? 2'd0 : (($unsigned(blk6000001_phase_q) == $unsigned(2'd2)) ? 2'd0 : (blk6000001_phase_q + 2'd1)));
wire blk6000001_r0_live_next = (blk6000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
wire stream_capture_b1_c0_p0_take_r0;
wire stream_capture_b1_c0_p0_admission_ready_r0 = (stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0);
wire input_capture_p0_next_owner = ((((blk6000001_r0_preparation_next & (!(|blk6000001_phase_next_use_e0))) & stream_pin_endpoint1_available_next) & (!((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk6000001_r0_admit)))) ? 1'd0 : input_capture_p0_owner_q);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire [31:0] stream_payload_b1_c6_p1_r0_f0;
wire [31:0] stream_payload_b1_c6_p1_r0_f1;
wire [31:0] stream_payload_b1_c6_p1_r0_f3;
wire [31:0] stream_payload_b1_c6_p1_r0_f4;
wire [31:0] stream_payload_b1_c6_p1_r0_f5;
wire [31:0] stream_payload_b1_c6_p1_r0_f6;
wire [31:0] stream_payload_b1_c6_p1_r0_f7;
wire [31:0] stream_payload_b1_c6_p1_r0_f8;
wire stream_offer_b1_c6_p1 = (blk6000001_r0_c6_selected & blk6000001_stream_request_i125_r0);
wire [1:0] endpoint1_reserved_next = ((stream_reserved_b1_p1 + (blk6000001_r0_admit ? 2'd1 : 2'd0)) - {{1{1'b0}}, blk6000001_r0_c6_selected});
wire [1:0] endpoint1_reserved = stream_reserved_b1_p1;
wire [1:0] endpoint1_release = {{1{1'b0}}, (blk6000001_r0_c6_selected & (!blk6000001_stream_request_i125_r0))};
wire capture_b1_c0_s1_enable_source_issue = blk6000001_commit[0];
wire capture_b1_c0_s2_enable_source_issue = blk6000001_commit[0];
wire capture_b1_c0_s3_enable_source_issue = blk6000001_commit[0];
wire capture_b1_c0_s4_enable_source_issue = blk6000001_commit[0];
wire capture_b1_c0_s5_enable_source_issue = blk6000001_commit[0];
wire capture_b1_c1_s15_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s18_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s20_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s56_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s56_enable_source_r0_next = capture_b1_c1_s56_enable_source_r0_next_q;
wire capture_b1_c1_s56_row_read_e6_age5_r0 = capture_b1_c1_s56_enable_source_r0_age4_q;
wire capture_b1_c1_s56_enable_source_allocated = (capture_b1_c1_s56_enable_source_issue ? capture_b1_c1_s56_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s66_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s66_enable_source_r0_next = capture_b1_c1_s66_enable_source_r0_next_q;
wire capture_b1_c1_s66_row_read_e6_age5_r0 = capture_b1_c1_s66_enable_source_r0_age4_q;
wire capture_b1_c1_s66_enable_source_allocated = (capture_b1_c1_s66_enable_source_issue ? capture_b1_c1_s66_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s67_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s67_enable_source_r0_next = capture_b1_c1_s67_enable_source_r0_next_q;
wire capture_b1_c1_s67_row_read_e6_age5_r0 = capture_b1_c1_s67_enable_source_r0_age4_q;
wire capture_b1_c1_s67_enable_source_allocated = (capture_b1_c1_s67_enable_source_issue ? capture_b1_c1_s67_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s68_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s68_enable_source_r0_next = capture_b1_c1_s68_enable_source_r0_next_q;
wire capture_b1_c1_s68_row_read_e6_age5_r0 = capture_b1_c1_s68_enable_source_r0_age4_q;
wire capture_b1_c1_s68_enable_source_allocated = (capture_b1_c1_s68_enable_source_issue ? capture_b1_c1_s68_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s69_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s69_enable_source_r0_next = capture_b1_c1_s69_enable_source_r0_next_q;
wire capture_b1_c1_s69_row_read_e6_age5_r0 = capture_b1_c1_s69_enable_source_r0_age4_q;
wire capture_b1_c1_s69_enable_source_allocated = (capture_b1_c1_s69_enable_source_issue ? capture_b1_c1_s69_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s70_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s70_enable_source_r0_next = capture_b1_c1_s70_enable_source_r0_next_q;
wire capture_b1_c1_s70_row_read_e6_age5_r0 = capture_b1_c1_s70_enable_source_r0_age4_q;
wire capture_b1_c1_s70_enable_source_allocated = (capture_b1_c1_s70_enable_source_issue ? capture_b1_c1_s70_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s71_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s71_enable_source_r0_next = capture_b1_c1_s71_enable_source_r0_next_q;
wire capture_b1_c1_s71_row_read_e6_age5_r0 = capture_b1_c1_s71_enable_source_r0_age4_q;
wire capture_b1_c1_s71_enable_source_allocated = (capture_b1_c1_s71_enable_source_issue ? capture_b1_c1_s71_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s72_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s72_enable_source_r0_next = capture_b1_c1_s72_enable_source_r0_next_q;
wire capture_b1_c1_s72_row_read_e6_age5_r0 = capture_b1_c1_s72_enable_source_r0_age4_q;
wire capture_b1_c1_s72_enable_source_allocated = (capture_b1_c1_s72_enable_source_issue ? capture_b1_c1_s72_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s73_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s73_enable_source_r0_next = capture_b1_c1_s73_enable_source_r0_next_q;
wire capture_b1_c1_s73_row_read_e6_age5_r0 = capture_b1_c1_s73_enable_source_r0_age4_q;
wire capture_b1_c1_s73_enable_source_allocated = (capture_b1_c1_s73_enable_source_issue ? capture_b1_c1_s73_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s74_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s74_enable_source_r0_next = capture_b1_c1_s74_enable_source_r0_next_q;
wire capture_b1_c1_s74_row_read_e6_age5_r0 = capture_b1_c1_s74_enable_source_r0_age4_q;
wire capture_b1_c1_s74_enable_source_allocated = (capture_b1_c1_s74_enable_source_issue ? capture_b1_c1_s74_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s75_enable_source_issue = blk6000001_commit[1];
wire capture_b1_c1_s75_enable_source_r0_next = capture_b1_c1_s75_enable_source_r0_next_q;
wire capture_b1_c1_s75_row_read_e6_age5_r0 = capture_b1_c1_s75_enable_source_r0_age4_q;
wire capture_b1_c1_s75_enable_source_allocated = (capture_b1_c1_s75_enable_source_issue ? capture_b1_c1_s75_enable_source_r0_next : 1'd0);
wire capture_b1_c4_s7_enable_source_issue = blk6000001_commit[4];
wire capture_b1_c4_s8_enable_source_issue = blk6000001_commit[4];
wire capture_b1_c5_s9_enable_source_issue = blk6000001_commit[5];
wire [31:0] blk6000001_write_1_0_4114_data = stream_pin_endpoint0_ingress0[31:0];
wire [31:0] blk6000001_write_1_0_4105_data = stream_pin_endpoint0_ingress1[31:0];
wire [31:0] blk6000001_write_1_0_4106_data = stream_pin_endpoint0_ingress2[31:0];
wire [31:0] blk6000001_write_1_0_4107_data = stream_pin_endpoint0_ingress3[31:0];
wire [31:0] blk6000001_write_1_0_4108_data = stream_pin_endpoint0_ingress4[31:0];
wire [31:0] blk6000001_write_1_0_4109_data = stream_pin_endpoint0_ingress5[31:0];
wire [31:0] blk6000001_write_1_0_4110_data = stream_pin_endpoint0_ingress6[31:0];
wire [31:0] blk6000001_write_1_0_4111_data = stream_pin_endpoint0_ingress7[31:0];
wire [31:0] blk6000001_write_1_0_4112_data = stream_pin_endpoint0_ingress8[31:0];
wire [23:0] fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_p0_arm0;
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_arm0;
wire [23:0] fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_p0_arm0;
wire [31:0] fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_p0_arm0;
wire [31:0] fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_p0_arm0;
wire [23:0] fu_c0_int_mul__w32__u24__s23__VDSP2_0_p0_arm0;
wire [23:0] fu_c0_int_mul__w32__u24__s32__VDSP2_0_p0_arm0;
// Stationary architectural register homes (one per
// register x invocation context; never per block).

// FU c0.int_mul__w25__o49__u24__u25__VDSP2[0]
wire [48:0] fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(25),
    .A_WIDTH(24),
    .B_WIDTH(25),
    .A_SIGNED(0),
    .B_SIGNED(0),
    .OUT_WIDTH(49),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk6000001_c0_execute),
    .din0(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_p0_arm0),
    .din1(25'd21990232),
    .dout(fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_y)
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
    .ce(blk6000001_c1_execute),
    .din0(fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_arm0),
    .din1(12'd1875),
    .dout(fu_c0_int_mul__w26__u15__s12__VDSP1_0_y)
);

// FU c0.int_mul__w32__o56__u24__u32__VDSP2[0]
wire [55:0] fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(24),
    .B_WIDTH(32),
    .A_SIGNED(0),
    .B_SIGNED(0),
    .OUT_WIDTH(56),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk6000001_c2_execute),
    .din0(fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_p0_arm0),
    .din1(32'd2385940233),
    .dout(fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_y)
);

// FU c0.int_mul__w32__o57__u32__u25__VDSP2[0]
wire [56:0] fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(32),
    .B_WIDTH(25),
    .A_SIGNED(0),
    .B_SIGNED(0),
    .OUT_WIDTH(57),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk6000001_c2_execute),
    .din0(fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_p0_arm0),
    .din1(25'd21990232),
    .dout(fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_y)
);

// FU c0.int_mul__w32__o64__u32__u32__VDSP4[0]
wire [63:0] fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(32),
    .B_WIDTH(32),
    .A_SIGNED(0),
    .B_SIGNED(0),
    .OUT_WIDTH(64),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk6000001_c2_execute),
    .din0(fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_p0_arm0),
    .din1(32'd2385940233),
    .dout(fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_y)
);

// FU c0.int_mul__w32__u24__s23__VDSP2[0]
wire [31:0] fu_c0_int_mul__w32__u24__s23__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(24),
    .B_WIDTH(23),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(32),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__u24__s23__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk6000001_c0_execute),
    .din0(fu_c0_int_mul__w32__u24__s23__VDSP2_0_p0_arm0),
    .din1(23'd2748779),
    .dout(fu_c0_int_mul__w32__u24__s23__VDSP2_0_y)
);

// FU c0.int_mul__w32__u24__s32__VDSP2[0]
wire [31:0] fu_c0_int_mul__w32__u24__s32__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(24),
    .B_WIDTH(32),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(32),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__u24__s32__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk6000001_c2_execute),
    .din0(fu_c0_int_mul__w32__u24__s32__VDSP2_0_p0_arm0),
    .din1(32'd2385940233),
    .dout(fu_c0_int_mul__w32__u24__s32__VDSP2_0_y)
);

// FU c0.int_mul__w32__u29__s23__VDSP2[0]
wire [31:0] fu_c0_int_mul__w32__u29__s23__VDSP2_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(32),
    .A_WIDTH(29),
    .B_WIDTH(23),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(32),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w32__u29__s23__VDSP2_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk6000001_c2_execute),
    .din0(direct_out_b6000001_c2_s4_use_e2_exclude_c2_s4),
    .din1(23'd2748779),
    .dout(fu_c0_int_mul__w32__u29__s23__VDSP2_0_y)
);

// Producer-qualified local completion-value registers
reg [31:0] lreg_b6000001_c0_s1_1;
reg lreg_b6000001_c0_s2_2;
reg lreg_b6000001_c0_s3_3;
reg lreg_b6000001_c0_s4_4;
reg [31:0] lreg_b6000001_c0_s5_5;
reg [23:0] lreg_b6000001_c1_s15_15;
reg [31:0] lreg_b6000001_c1_s18_18;
reg [14:0] lreg_b6000001_c1_s20_20;
reg lreg_b6000001_c1_s56_56 [0:1];
reg [31:0] lreg_b6000001_c1_s66_66 [0:1];
reg [31:0] lreg_b6000001_c1_s67_67 [0:1];
reg [31:0] lreg_b6000001_c1_s68_68 [0:1];
reg [31:0] lreg_b6000001_c1_s69_69 [0:1];
reg [31:0] lreg_b6000001_c1_s70_70 [0:1];
reg lreg_b6000001_c1_s71_71 [0:1];
reg [31:0] lreg_b6000001_c1_s72_72 [0:1];
reg [31:0] lreg_b6000001_c1_s73_73 [0:1];
reg [31:0] lreg_b6000001_c1_s74_74 [0:1];
reg lreg_b6000001_c1_s75_75 [0:1];
reg [31:0] lreg_b6000001_c4_s7_7;
reg [31:0] lreg_b6000001_c4_s8_8;
reg [29:0] lreg_b6000001_c5_s9_9;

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
assign stream_pin_endpoint1_reserved = endpoint1_reserved;
assign stream_pin_endpoint1_quota = blk6000001_r0_candidate;
assign stream_pin_endpoint1_enqueue = stream_offer_b1_c6_p1;
assign stream_pin_endpoint1_release = endpoint1_release;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_reserved_next = endpoint1_reserved_next;
assign stream_pin_endpoint1_quota_next = blk6000001_r0_candidate_next;
assign stream_pin_endpoint1_field0 = stream_payload_b1_c6_p1_r0_f0;
assign stream_pin_endpoint1_field1 = stream_payload_b1_c6_p1_r0_f1;
assign stream_pin_endpoint1_field2 = direct_out_b6000001_c6_s1_use_e6_exclude_c6_s1;
assign stream_pin_endpoint1_field3 = stream_payload_b1_c6_p1_r0_f3;
assign stream_pin_endpoint1_field4 = stream_payload_b1_c6_p1_r0_f4;
assign stream_pin_endpoint1_field5 = stream_payload_b1_c6_p1_r0_f5;
assign stream_pin_endpoint1_field6 = stream_payload_b1_c6_p1_r0_f6;
assign stream_pin_endpoint1_field7 = stream_payload_b1_c6_p1_r0_f7;
assign stream_pin_endpoint1_field8 = stream_payload_b1_c6_p1_r0_f8;
assign blk6000001_stream_request_i125_r0 = lreg_b6000001_c1_s75_75[capture_b1_c1_s75_row_read_e6_age5_r0];
assign blk6000001_r0_candidate = ((blk6000001_r0_live & blk6000001_r0_pending_q) & (!(|blk6000001_phase_q)));
assign blk6000001_r0_admit = ((((blk6000001_r0_live & blk6000001_r0_pending_q) & (!(|blk6000001_phase_q))) & stream_pin_endpoint1_available) & stream_capture_b1_c0_p0_admission_ready_r0);
assign blk6000001_r0_preparation_next = (blk6000001_r0_live_next & blk6000001_r0_pending_q);
wire [3:0] blk6000001_valid_next_use_e0 = ((!(|blk6000001_phase_q)) ? (((blk6000001_valid_q & (4'd15 ^ ({{3{1'b0}}, blk6000001_r0_c9_selected} << 2))) << 1) | {{3{1'b0}}, blk6000001_r0_admit}) : (blk6000001_valid_q & (4'd15 ^ ({{3{1'b0}}, blk6000001_r0_c9_selected} << 2))));
assign blk6000001_phase_next_use_e0 = ((((blk6000001_r0_c9_selected & blk6000001_c9_token_last) | (!blk6000001_r0_live)) & (!(|blk6000001_valid_next_use_e0))) ? 2'd0 : (($unsigned(blk6000001_phase_q) == $unsigned(2'd2)) ? 2'd0 : (blk6000001_phase_q + 2'd1)));
assign blk6000001_r0_candidate_next = ((blk6000001_r0_live_next & blk6000001_r0_pending_q) & (!(|blk6000001_phase_next_use_e0)));
assign direct_out_b6000001_c1_s0_use_e1_exclude_c1_s0 = ({{16{1'b0}}, pipeline_b1_v4097_g0_read_e1_w16u} - lreg_b6000001_c0_s1_1);
assign direct_out_b6000001_c1_s36_use_e1_exclude_c1_s36 = (direct_out_b6000001_c1_s33_use_e1_exclude_c1_s33 & lreg_b6000001_c0_s2_2);
assign direct_out_b6000001_c1_s55_use_e1_exclude_c1_s55 = (lreg_b6000001_c0_s3_3 & direct_out_b6000001_c1_s49_use_e1_exclude_c1_s49);
assign direct_out_b6000001_c1_s58_use_e1_exclude_c1_s58 = (pipeline_b1_v4113_g0_read_e1_w1u ? 32'd0 : lreg_b6000001_c0_s5_5);
assign direct_out_b6000001_c1_s65_use_e1_exclude_c1_s65 = (lreg_b6000001_c0_s4_4 & direct_out_b6000001_c1_s49_use_e1_exclude_c1_s49);
assign product_word_b1_c2_s1_use_e4_exclude_c2_s1 = ({{8{1'b0}}, fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_y} >> 32);
wire [31:0] product_word_b1_c2_s2_use_e4_exclude_c2_s2 = (fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_y >> 32);
assign product_word_b1_c2_s3_use_e4_exclude_c2_s3 = ({{7{1'b0}}, fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_y} >> 32);
assign direct_out_b6000001_c2_s4_use_e2_exclude_c2_s4 = lreg_b6000001_c1_s18_18[28:0];
assign product_word_b1_c3_s1_use_e5_exclude_c3_s1 = ({{15{1'b0}}, fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_y} >> 32);
assign direct_out_b6000001_c4_s1_use_e4_exclude_c4_s1 = (fu_c0_int_mul__w32__u24__s32__VDSP2_0_y + product_word_b1_c2_s2_use_e4_exclude_c2_s2);
assign direct_out_b6000001_c4_s3_use_e4_exclude_c4_s3 = ({{3{fu_c0_int_mul__w32__u29__s23__VDSP2_0_y[28]}}, fu_c0_int_mul__w32__u29__s23__VDSP2_0_y[28:0]} << 3);
assign direct_out_b6000001_c4_s5_use_e4_exclude_c4_s5 = ($unsigned(direct_out_b6000001_c4_s1_use_e4_exclude_c4_s1) < $unsigned(fu_c0_int_mul__w32__u24__s32__VDSP2_0_y));
assign direct_out_b6000001_c5_s0_use_e5_exclude_c5_s0 = ({{3{fu_c0_int_mul__w32__u24__s23__VDSP2_0_y[28]}}, fu_c0_int_mul__w32__u24__s23__VDSP2_0_y[28:0]} << 3);
assign direct_out_b6000001_c5_s1_use_e5_exclude_c5_s1 = (lreg_b6000001_c4_s7_7 + lreg_b6000001_c4_s8_8);
assign direct_out_b6000001_c5_s3_use_e5_exclude_c5_s3 = ($unsigned(direct_out_b6000001_c5_s1_use_e5_exclude_c5_s1) < $unsigned(lreg_b6000001_c4_s7_7));
wire [31:0] direct_out_b6000001_c6_s0_use_e6_exclude_c6_s0 = (lreg_b6000001_c1_s56_56[capture_b1_c1_s56_row_read_e6_age5_r0] ? 32'd0 : pipeline_b1_v4096_g0_read_e6_w32s);
assign direct_out_b6000001_c6_s1_use_e6_exclude_c6_s1 = (lreg_b6000001_c1_s71_71[capture_b1_c1_s71_row_read_e6_age5_r0] ? direct_out_b6000001_c6_s0_use_e6_exclude_c6_s0 : pipeline_b1_v4105_g1_read_e6_w32s);
wire [31:0] direct_out_b6000001_c6_s2_use_e6_exclude_c6_s2 = ({{17{1'b0}}, fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0]} << 17);
assign direct_out_b6000001_c6_s3_use_e6_exclude_c6_s3 = ({{2{1'b0}}, lreg_b6000001_c5_s9_9} + direct_out_b6000001_c6_s2_use_e6_exclude_c6_s2);
wire [31:0] direct_out_b6000001_c6_s5_use_e6_exclude_c6_s5 = (lreg_b6000001_c1_s75_75[capture_b1_c1_s75_row_read_e6_age5_r0] ? pipeline_b1_v4096_g0_read_e6_w32s : direct_out_b6000001_c6_s4_use_e6_exclude_c6_s4);
assign stream_capture_b1_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_payload_b1_c6_p1_r0_f0 = lreg_b6000001_c1_s74_74[capture_b1_c1_s74_row_read_e6_age5_r0];
assign stream_payload_b1_c6_p1_r0_f1 = lreg_b6000001_c1_s73_73[capture_b1_c1_s73_row_read_e6_age5_r0];
assign stream_payload_b1_c6_p1_r0_f3 = lreg_b6000001_c1_s72_72[capture_b1_c1_s72_row_read_e6_age5_r0];
assign stream_payload_b1_c6_p1_r0_f4 = lreg_b6000001_c1_s70_70[capture_b1_c1_s70_row_read_e6_age5_r0];
assign stream_payload_b1_c6_p1_r0_f5 = lreg_b6000001_c1_s69_69[capture_b1_c1_s69_row_read_e6_age5_r0];
assign stream_payload_b1_c6_p1_r0_f6 = lreg_b6000001_c1_s68_68[capture_b1_c1_s68_row_read_e6_age5_r0];
assign stream_payload_b1_c6_p1_r0_f7 = lreg_b6000001_c1_s67_67[capture_b1_c1_s67_row_read_e6_age5_r0];
assign stream_payload_b1_c6_p1_r0_f8 = lreg_b6000001_c1_s66_66[capture_b1_c1_s66_row_read_e6_age5_r0];
assign fu_c0_int_mul__w25__o49__u24__u25__VDSP2_0_p0_arm0 = lreg_b6000001_c1_s15_15;
assign fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_arm0 = lreg_b6000001_c1_s20_20;
assign fu_c0_int_mul__w32__o56__u24__u32__VDSP2_0_p0_arm0 = lreg_b6000001_c1_s15_15;
assign fu_c0_int_mul__w32__o57__u32__u25__VDSP2_0_p0_arm0 = lreg_b6000001_c1_s18_18;
assign fu_c0_int_mul__w32__o64__u32__u32__VDSP4_0_p0_arm0 = lreg_b6000001_c1_s18_18;
assign fu_c0_int_mul__w32__u24__s23__VDSP2_0_p0_arm0 = lreg_b6000001_c1_s15_15;
assign fu_c0_int_mul__w32__u24__s32__VDSP2_0_p0_arm0 = lreg_b6000001_c1_s15_15;
always @(posedge clk) begin
    if (!rst_n) blk6000001_admission_first_q <= 1'd1;
    else blk6000001_admission_first_q <= (blk6000001_r0_admit ? 1'd0 : blk6000001_admission_first_q);
    if (!rst_n) blk6000001_token_first_s0 <= 1'd0;
    else blk6000001_token_first_s0 <= ((!(|blk6000001_phase_q)) ? blk6000001_admission_first : blk6000001_token_first_s0);
    if (!rst_n) blk6000001_token_first_s1 <= 1'd0;
    else blk6000001_token_first_s1 <= ((!(|blk6000001_phase_q)) ? blk6000001_token_first_s0 : blk6000001_token_first_s1);
    if (!rst_n) blk6000001_token_first_s2 <= 1'd0;
    else blk6000001_token_first_s2 <= ((!(|blk6000001_phase_q)) ? blk6000001_token_first_s1 : blk6000001_token_first_s2);
    if (!rst_n) blk6000001_token_first_s3 <= 1'd0;
    else blk6000001_token_first_s3 <= ((!(|blk6000001_phase_q)) ? blk6000001_token_first_s2 : blk6000001_token_first_s3);
    if (!rst_n) blk6000001_token_last_token_s0 <= 1'd0;
    else blk6000001_token_last_token_s0 <= ((!(|blk6000001_phase_q)) ? 1'd0 : blk6000001_token_last_token_s0);
    if (!rst_n) blk6000001_token_last_token_s1 <= 1'd0;
    else blk6000001_token_last_token_s1 <= ((!(|blk6000001_phase_q)) ? blk6000001_token_last_token_s0 : blk6000001_token_last_token_s1);
    if (!rst_n) blk6000001_token_last_token_s2 <= 1'd0;
    else blk6000001_token_last_token_s2 <= ((!(|blk6000001_phase_q)) ? blk6000001_token_last_token_s1 : blk6000001_token_last_token_s2);
    if (!rst_n) blk6000001_token_last_token_s3 <= 1'd0;
    else blk6000001_token_last_token_s3 <= ((!(|blk6000001_phase_q)) ? blk6000001_token_last_token_s2 : blk6000001_token_last_token_s3);
    if (!rst_n) blk6000001_r0_pending_q <= 1'd1;
    else blk6000001_r0_pending_q <= (1'd0 ? 1'd1 : blk6000001_r0_pending_q);
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk6000001_r0_token_q <= 1'd0;
    else blk6000001_r0_token_q <= (blk6000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk6000001_valid_q <= 4'd0;
    else blk6000001_valid_q <= blk6000001_valid_next_use_e2;
    if (!rst_n) blk6000001_phase_q <= 2'd0;
    else blk6000001_phase_q <= blk6000001_phase_next_use_e2;
    pipeline_b1_v4105_g1_q <= (blk6000001_r0_c3_selected ? pipeline_b1_v4105_g0_q : pipeline_b1_v4105_g1_q);
    if (!rst_n) stream_capture_b1_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c0_p0_full_r0 <= ((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk6000001_r0_admit));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= (((blk6000001_r0_preparation_next & (!(|blk6000001_phase_next_use_e0))) & stream_pin_endpoint1_available_next) & (!((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk6000001_r0_admit))));
    if (!rst_n) stream_reserved_b1_p1 <= 2'd0;
    else stream_reserved_b1_p1 <= ((stream_reserved_b1_p1 + (blk6000001_r0_admit ? 2'd1 : 2'd0)) - {{1{1'b0}}, blk6000001_r0_c6_selected});
    if (!rst_n) capture_b1_c1_s56_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s56_enable_source_r0_next_q <= (capture_b1_c1_s56_enable_source_issue ? (($unsigned(capture_b1_c1_s56_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s56_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s56_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s56_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s56_enable_source_r0_age0_q <= capture_b1_c1_s56_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s56_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s56_enable_source_r0_age1_q <= capture_b1_c1_s56_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s56_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s56_enable_source_r0_age2_q <= capture_b1_c1_s56_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s56_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s56_enable_source_r0_age3_q <= capture_b1_c1_s56_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s56_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s56_enable_source_r0_age4_q <= capture_b1_c1_s56_enable_source_r0_age3_q;
    if (!rst_n) capture_b1_c1_s66_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s66_enable_source_r0_next_q <= (capture_b1_c1_s66_enable_source_issue ? (($unsigned(capture_b1_c1_s66_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s66_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s66_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s66_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s66_enable_source_r0_age0_q <= capture_b1_c1_s66_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s66_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s66_enable_source_r0_age1_q <= capture_b1_c1_s66_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s66_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s66_enable_source_r0_age2_q <= capture_b1_c1_s66_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s66_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s66_enable_source_r0_age3_q <= capture_b1_c1_s66_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s66_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s66_enable_source_r0_age4_q <= capture_b1_c1_s66_enable_source_r0_age3_q;
    if (!rst_n) capture_b1_c1_s67_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s67_enable_source_r0_next_q <= (capture_b1_c1_s67_enable_source_issue ? (($unsigned(capture_b1_c1_s67_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s67_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s67_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s67_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s67_enable_source_r0_age0_q <= capture_b1_c1_s67_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s67_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s67_enable_source_r0_age1_q <= capture_b1_c1_s67_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s67_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s67_enable_source_r0_age2_q <= capture_b1_c1_s67_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s67_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s67_enable_source_r0_age3_q <= capture_b1_c1_s67_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s67_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s67_enable_source_r0_age4_q <= capture_b1_c1_s67_enable_source_r0_age3_q;
    if (!rst_n) capture_b1_c1_s68_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s68_enable_source_r0_next_q <= (capture_b1_c1_s68_enable_source_issue ? (($unsigned(capture_b1_c1_s68_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s68_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s68_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s68_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s68_enable_source_r0_age0_q <= capture_b1_c1_s68_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s68_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s68_enable_source_r0_age1_q <= capture_b1_c1_s68_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s68_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s68_enable_source_r0_age2_q <= capture_b1_c1_s68_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s68_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s68_enable_source_r0_age3_q <= capture_b1_c1_s68_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s68_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s68_enable_source_r0_age4_q <= capture_b1_c1_s68_enable_source_r0_age3_q;
    if (!rst_n) capture_b1_c1_s69_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s69_enable_source_r0_next_q <= (capture_b1_c1_s69_enable_source_issue ? (($unsigned(capture_b1_c1_s69_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s69_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s69_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s69_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s69_enable_source_r0_age0_q <= capture_b1_c1_s69_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s69_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s69_enable_source_r0_age1_q <= capture_b1_c1_s69_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s69_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s69_enable_source_r0_age2_q <= capture_b1_c1_s69_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s69_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s69_enable_source_r0_age3_q <= capture_b1_c1_s69_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s69_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s69_enable_source_r0_age4_q <= capture_b1_c1_s69_enable_source_r0_age3_q;
    if (!rst_n) capture_b1_c1_s70_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s70_enable_source_r0_next_q <= (capture_b1_c1_s70_enable_source_issue ? (($unsigned(capture_b1_c1_s70_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s70_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s70_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s70_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s70_enable_source_r0_age0_q <= capture_b1_c1_s70_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s70_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s70_enable_source_r0_age1_q <= capture_b1_c1_s70_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s70_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s70_enable_source_r0_age2_q <= capture_b1_c1_s70_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s70_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s70_enable_source_r0_age3_q <= capture_b1_c1_s70_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s70_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s70_enable_source_r0_age4_q <= capture_b1_c1_s70_enable_source_r0_age3_q;
    if (!rst_n) capture_b1_c1_s71_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s71_enable_source_r0_next_q <= (capture_b1_c1_s71_enable_source_issue ? (($unsigned(capture_b1_c1_s71_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s71_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s71_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s71_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s71_enable_source_r0_age0_q <= capture_b1_c1_s71_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s71_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s71_enable_source_r0_age1_q <= capture_b1_c1_s71_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s71_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s71_enable_source_r0_age2_q <= capture_b1_c1_s71_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s71_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s71_enable_source_r0_age3_q <= capture_b1_c1_s71_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s71_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s71_enable_source_r0_age4_q <= capture_b1_c1_s71_enable_source_r0_age3_q;
    if (!rst_n) capture_b1_c1_s72_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s72_enable_source_r0_next_q <= (capture_b1_c1_s72_enable_source_issue ? (($unsigned(capture_b1_c1_s72_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s72_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s72_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s72_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s72_enable_source_r0_age0_q <= capture_b1_c1_s72_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s72_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s72_enable_source_r0_age1_q <= capture_b1_c1_s72_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s72_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s72_enable_source_r0_age2_q <= capture_b1_c1_s72_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s72_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s72_enable_source_r0_age3_q <= capture_b1_c1_s72_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s72_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s72_enable_source_r0_age4_q <= capture_b1_c1_s72_enable_source_r0_age3_q;
    if (!rst_n) capture_b1_c1_s73_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s73_enable_source_r0_next_q <= (capture_b1_c1_s73_enable_source_issue ? (($unsigned(capture_b1_c1_s73_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s73_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s73_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s73_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s73_enable_source_r0_age0_q <= capture_b1_c1_s73_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s73_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s73_enable_source_r0_age1_q <= capture_b1_c1_s73_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s73_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s73_enable_source_r0_age2_q <= capture_b1_c1_s73_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s73_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s73_enable_source_r0_age3_q <= capture_b1_c1_s73_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s73_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s73_enable_source_r0_age4_q <= capture_b1_c1_s73_enable_source_r0_age3_q;
    if (!rst_n) capture_b1_c1_s74_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s74_enable_source_r0_next_q <= (capture_b1_c1_s74_enable_source_issue ? (($unsigned(capture_b1_c1_s74_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s74_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s74_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s74_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s74_enable_source_r0_age0_q <= capture_b1_c1_s74_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s74_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s74_enable_source_r0_age1_q <= capture_b1_c1_s74_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s74_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s74_enable_source_r0_age2_q <= capture_b1_c1_s74_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s74_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s74_enable_source_r0_age3_q <= capture_b1_c1_s74_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s74_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s74_enable_source_r0_age4_q <= capture_b1_c1_s74_enable_source_r0_age3_q;
    if (!rst_n) capture_b1_c1_s75_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s75_enable_source_r0_next_q <= (capture_b1_c1_s75_enable_source_issue ? (($unsigned(capture_b1_c1_s75_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s75_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s75_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s75_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s75_enable_source_r0_age0_q <= capture_b1_c1_s75_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s75_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s75_enable_source_r0_age1_q <= capture_b1_c1_s75_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s75_enable_source_r0_age2_q <= 1'd0;
    else capture_b1_c1_s75_enable_source_r0_age2_q <= capture_b1_c1_s75_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s75_enable_source_r0_age3_q <= 1'd0;
    else capture_b1_c1_s75_enable_source_r0_age3_q <= capture_b1_c1_s75_enable_source_r0_age2_q;
    if (!rst_n) capture_b1_c1_s75_enable_source_r0_age4_q <= 1'd0;
    else capture_b1_c1_s75_enable_source_r0_age4_q <= capture_b1_c1_s75_enable_source_r0_age3_q;
    if (!rst_n) pipeline_b1_v4096_g0_q <= 32'd0;
    else pipeline_b1_v4096_g0_q <= (blk6000001_r0_c6_selected ? direct_out_b6000001_c6_s5_use_e6_exclude_c6_s5 : pipeline_b1_v4096_g0_q);
    if (!rst_n) pipeline_b1_v4097_g0_q <= 16'd0;
    else pipeline_b1_v4097_g0_q <= (blk6000001_r0_c1_selected ? direct_out_b6000001_c1_s76_use_e1_exclude_c1_s76 : pipeline_b1_v4097_g0_q);
    if (!rst_n) pipeline_b1_v4098_g0_q <= 32'd0;
    else pipeline_b1_v4098_g0_q <= (blk6000001_r0_c1_selected ? direct_out_b6000001_c1_s77_use_e1_exclude_c1_s77 : pipeline_b1_v4098_g0_q);
    pipeline_b1_v4105_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk6000001_write_1_0_4105_data : pipeline_b1_v4105_g0_q);
    pipeline_b1_v4106_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk6000001_write_1_0_4106_data : pipeline_b1_v4106_g0_q);
    pipeline_b1_v4107_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk6000001_write_1_0_4107_data : pipeline_b1_v4107_g0_q);
    pipeline_b1_v4108_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk6000001_write_1_0_4108_data : pipeline_b1_v4108_g0_q);
    pipeline_b1_v4109_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk6000001_write_1_0_4109_data : pipeline_b1_v4109_g0_q);
    pipeline_b1_v4110_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk6000001_write_1_0_4110_data : pipeline_b1_v4110_g0_q);
    pipeline_b1_v4111_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk6000001_write_1_0_4111_data : pipeline_b1_v4111_g0_q);
    pipeline_b1_v4112_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk6000001_write_1_0_4112_data : pipeline_b1_v4112_g0_q);
    pipeline_b1_v4113_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? stream_pin_endpoint0_ingress9 : pipeline_b1_v4113_g0_q);
    pipeline_b1_v4114_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk6000001_write_1_0_4114_data : pipeline_b1_v4114_g0_q);
end

// Architectural write networks (one-hot per context row)

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk6000001_r0_live) begin
        end
    end
end

always @(posedge clk) begin
    if (capture_b1_c0_s1_enable_source_issue) lreg_b6000001_c0_s1_1 <= direct_out_b6000001_c0_s1_use_e0_exclude_c0_s1;
    if (capture_b1_c0_s2_enable_source_issue) lreg_b6000001_c0_s2_2 <= direct_out_b6000001_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b1_c0_s3_enable_source_issue) lreg_b6000001_c0_s3_3 <= direct_out_b6000001_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b1_c0_s4_enable_source_issue) lreg_b6000001_c0_s4_4 <= direct_out_b6000001_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b1_c0_s5_enable_source_issue) lreg_b6000001_c0_s5_5 <= direct_out_b6000001_c0_s5_use_e0_exclude_c0_s5;
    if (capture_b1_c1_s15_enable_source_issue) lreg_b6000001_c1_s15_15 <= direct_out_b6000001_c1_s15_use_e1_exclude_c1_s15;
    if (capture_b1_c1_s18_enable_source_issue) lreg_b6000001_c1_s18_18 <= direct_out_b6000001_c1_s18_use_e1_exclude_c1_s18;
    if (capture_b1_c1_s20_enable_source_issue) lreg_b6000001_c1_s20_20 <= direct_out_b6000001_c1_s20_use_e1_exclude_c1_s20;
    if (capture_b1_c1_s56_enable_source_issue) lreg_b6000001_c1_s56_56[capture_b1_c1_s56_enable_source_allocated] <= direct_out_b6000001_c1_s56_use_e1_exclude_c1_s56;
    if (capture_b1_c1_s66_enable_source_issue) lreg_b6000001_c1_s66_66[capture_b1_c1_s66_enable_source_allocated] <= direct_out_b6000001_c1_s66_use_e1_exclude_c1_s66;
    if (capture_b1_c1_s67_enable_source_issue) lreg_b6000001_c1_s67_67[capture_b1_c1_s67_enable_source_allocated] <= direct_out_b6000001_c1_s67_use_e1_exclude_c1_s67;
    if (capture_b1_c1_s68_enable_source_issue) lreg_b6000001_c1_s68_68[capture_b1_c1_s68_enable_source_allocated] <= direct_out_b6000001_c1_s68_use_e1_exclude_c1_s68;
    if (capture_b1_c1_s69_enable_source_issue) lreg_b6000001_c1_s69_69[capture_b1_c1_s69_enable_source_allocated] <= direct_out_b6000001_c1_s69_use_e1_exclude_c1_s69;
    if (capture_b1_c1_s70_enable_source_issue) lreg_b6000001_c1_s70_70[capture_b1_c1_s70_enable_source_allocated] <= direct_out_b6000001_c1_s70_use_e1_exclude_c1_s70;
    if (capture_b1_c1_s71_enable_source_issue) lreg_b6000001_c1_s71_71[capture_b1_c1_s71_enable_source_allocated] <= direct_out_b6000001_c1_s71_use_e1_exclude_c1_s71;
    if (capture_b1_c1_s72_enable_source_issue) lreg_b6000001_c1_s72_72[capture_b1_c1_s72_enable_source_allocated] <= direct_out_b6000001_c1_s72_use_e1_exclude_c1_s72;
    if (capture_b1_c1_s73_enable_source_issue) lreg_b6000001_c1_s73_73[capture_b1_c1_s73_enable_source_allocated] <= direct_out_b6000001_c1_s73_use_e1_exclude_c1_s73;
    if (capture_b1_c1_s74_enable_source_issue) lreg_b6000001_c1_s74_74[capture_b1_c1_s74_enable_source_allocated] <= direct_out_b6000001_c1_s74_use_e1_exclude_c1_s74;
    if (capture_b1_c1_s75_enable_source_issue) lreg_b6000001_c1_s75_75[capture_b1_c1_s75_enable_source_allocated] <= direct_out_b6000001_c1_s75_use_e1_exclude_c1_s75;
    if (capture_b1_c4_s7_enable_source_issue) lreg_b6000001_c4_s7_7 <= direct_out_b6000001_c4_s7_use_e4_exclude_c4_s7;
    if (capture_b1_c4_s8_enable_source_issue) lreg_b6000001_c4_s8_8 <= direct_out_b6000001_c4_s8_use_e4_exclude_c4_s8;
    if (capture_b1_c5_s9_enable_source_issue) lreg_b6000001_c5_s9_9 <= direct_out_b6000001_c5_s9_use_e5_exclude_c5_s9;
end

endmodule
