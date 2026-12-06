// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000038_service52_start (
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
    output stream_pin_endpoint1_available,
    output stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    output stream_pin_endpoint1_drained,
    output stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    input stream_pin_endpoint1_peer,
    output [23:0] stream_pin_endpoint1_field0,
    output [23:0] stream_pin_endpoint1_field1,
    output [23:0] stream_pin_endpoint1_field2,
    output [23:0] stream_pin_endpoint1_field3,
    output [23:0] stream_pin_endpoint1_field4,
    output [23:0] stream_pin_endpoint1_field5,
    output [23:0] stream_pin_endpoint1_field6,
    output [23:0] stream_pin_endpoint1_field7,
    output [23:0] stream_pin_endpoint1_field8,
    output [23:0] stream_pin_endpoint1_field9,
    output [23:0] stream_pin_endpoint1_field10,
    output [23:0] stream_pin_endpoint1_field11,
    output [23:0] stream_pin_endpoint1_field12,
    output [23:0] stream_pin_endpoint1_field13,
    output [23:0] stream_pin_endpoint1_field14,
    output [23:0] stream_pin_endpoint1_field15,
    output [23:0] stream_pin_endpoint1_field16,
    output [23:0] stream_pin_endpoint1_field17,
    output [23:0] stream_pin_endpoint1_field18,
    output [23:0] stream_pin_endpoint1_field19,
    output [23:0] stream_pin_endpoint1_field20,
    output [23:0] stream_pin_endpoint1_field21,
    output [23:0] stream_pin_endpoint1_field22,
    output [23:0] stream_pin_endpoint1_field23,
    input [23:0] stream_pin_endpoint1_ingress0,
    input [23:0] stream_pin_endpoint1_ingress1,
    input [23:0] stream_pin_endpoint1_ingress2,
    input [23:0] stream_pin_endpoint1_ingress3,
    input [23:0] stream_pin_endpoint1_ingress4,
    input [23:0] stream_pin_endpoint1_ingress5,
    input [23:0] stream_pin_endpoint1_ingress6,
    input [23:0] stream_pin_endpoint1_ingress7,
    input [23:0] stream_pin_endpoint1_ingress8,
    input [23:0] stream_pin_endpoint1_ingress9,
    input [23:0] stream_pin_endpoint1_ingress10,
    input [23:0] stream_pin_endpoint1_ingress11,
    input [23:0] stream_pin_endpoint1_ingress12,
    input [23:0] stream_pin_endpoint1_ingress13,
    input [23:0] stream_pin_endpoint1_ingress14,
    input [23:0] stream_pin_endpoint1_ingress15,
    input [23:0] stream_pin_endpoint1_ingress16,
    input [23:0] stream_pin_endpoint1_ingress17,
    input [23:0] stream_pin_endpoint1_ingress18,
    input [23:0] stream_pin_endpoint1_ingress19,
    input [23:0] stream_pin_endpoint1_ingress20,
    input [23:0] stream_pin_endpoint1_ingress21,
    input [23:0] stream_pin_endpoint1_ingress22,
    input [23:0] stream_pin_endpoint1_ingress23,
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
    output [31:0] stream_pin_endpoint2_field0,
    output [31:0] stream_pin_endpoint2_field1,
    output [31:0] stream_pin_endpoint2_field2,
    output [31:0] stream_pin_endpoint2_field3,
    output [31:0] stream_pin_endpoint2_field4,
    output [31:0] stream_pin_endpoint2_field5,
    output [31:0] stream_pin_endpoint2_field6,
    output [31:0] stream_pin_endpoint2_field7,
    output [31:0] stream_pin_endpoint2_field8,
    output [31:0] stream_pin_endpoint2_field9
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
    string siderix_stream_work;
    string siderix_stream_selected;
    string siderix_stream_encoded;
    `endif
    // M14 kernel interface contract:
//   param `work` (in, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `work`
//   param `selected` (in, stream [576b, 24 field(s), 72B storage], axis, data=576b) → stream `selected`
//   param `encoded` (out, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `encoded`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg scalar_egress_pending_q = 1'd0;
reg blk44000000_r0_token_q = 1'd0;
reg blk44000001_r0_token_q = 1'd0;
reg blk44000002_r0_token_q = 1'd0;
reg blk44000004_r0_token_q = 1'd0;
reg blk44000005_r0_token_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b4_c0_p1_full_r0 = 1'd0;
reg stream_capture_b4_c0_p1_acquired_q = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg [4:0] scalar_stage_r0 = 5'd0;
wire scalar_entry_available = (!(((((blk44000000_r0_token_q | blk44000001_r0_token_q) | blk44000002_r0_token_q) | blk44000004_r0_token_q) | blk44000005_r0_token_q) | scalar_egress_pending_q));
wire blk44000000_r0_live;
wire blk44000000_r0_c0_active = (blk44000000_r0_live & (!scalar_stage_r0[0]));
wire blk44000000_r0_c1_active = (blk44000000_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk44000000_r0_c0_commit;
wire blk44000000_c1_branch_use_e1;
wire blk44000001_r0_live = blk44000001_r0_token_q;
wire blk44000001_r0_c0_commit = (blk44000001_r0_live & stream_pin_endpoint2_available);
wire blk44000002_r0_live = blk44000002_r0_token_q;
wire blk44000004_r0_live = blk44000004_r0_token_q;
wire blk44000004_r0_c0_active = (blk44000004_r0_live & (!(|scalar_stage_r0)));
wire blk44000004_r0_c1_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk44000004_r0_c2_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk44000004_r0_c3_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk44000004_r0_c4_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk44000004_r0_c5_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk44000004_r0_c6_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk44000004_r0_c7_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk44000004_r0_c8_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire blk44000004_r0_c9_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd9)));
wire blk44000004_r0_c10_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd10)));
wire blk44000004_r0_c11_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd11)));
wire blk44000004_r0_c12_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd12)));
wire blk44000004_r0_c13_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd13)));
wire blk44000004_r0_c14_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd14)));
wire blk44000004_r0_c15_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd15)));
wire blk44000004_r0_c16_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd16)));
wire blk44000004_r0_c17_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd17)));
wire blk44000004_r0_c18_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd18)));
wire blk44000004_r0_c19_active = (blk44000004_r0_live & ($unsigned({{59{1'b0}}, scalar_stage_r0}) == $unsigned(64'd19)));
wire blk44000004_r0_c0_commit;
wire blk44000004_r0_c18_commit = (blk44000004_r0_c18_active & stream_pin_endpoint2_available);
wire [19:0] blk44000004_commit = {blk44000004_r0_c19_active, blk44000004_r0_c18_commit, blk44000004_r0_c17_active, blk44000004_r0_c16_active, blk44000004_r0_c15_active, blk44000004_r0_c14_active, blk44000004_r0_c13_active, blk44000004_r0_c12_active, blk44000004_r0_c11_active, blk44000004_r0_c10_active, blk44000004_r0_c9_active, blk44000004_r0_c8_active, blk44000004_r0_c7_active, blk44000004_r0_c6_active, blk44000004_r0_c5_active, blk44000004_r0_c4_active, blk44000004_r0_c3_active, blk44000004_r0_c2_active, blk44000004_r0_c1_active, blk44000004_r0_c0_commit};
wire direct_out_b44000004_c0_s0_use_e0_exclude_c0_s0;
wire [5:0] direct_out_b44000004_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b44000004_c0_s0_use_e0_exclude_c0_s0 ? 6'd28 : 6'd48);
wire direct_out_b44000004_c0_s2_use_e0_exclude_c0_s2;
wire [5:0] direct_out_b44000004_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b44000004_c0_s2_use_e0_exclude_c0_s2 ? 6'd43 : direct_out_b44000004_c0_s1_use_e0_exclude_c0_s1);
wire direct_out_b44000004_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{26{1'b0}}, direct_out_b44000004_c0_s3_use_e0_exclude_c0_s3}) < $unsigned(32'd32));
wire [5:0] direct_out_b44000004_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b44000004_c0_s4_use_e0_exclude_c0_s4 ? direct_out_b44000004_c0_s3_use_e0_exclude_c0_s3 : 6'd32);
wire [31:0] direct_out_b44000004_c0_s6_use_e0_exclude_c0_s6 = {{26{1'b0}}, direct_out_b44000004_c0_s5_use_e0_exclude_c0_s5};
wire [17:0] direct_out_b44000004_c1_s26_use_e1_exclude_c1_s26;
wire [17:0] direct_out_b44000004_c1_s27_use_e1_exclude_c1_s27;
wire [17:0] direct_out_b44000004_c1_s28_use_e1_exclude_c1_s28;
wire [17:0] direct_out_b44000004_c1_s29_use_e1_exclude_c1_s29;
wire [17:0] direct_out_b44000004_c1_s30_use_e1_exclude_c1_s30;
wire [17:0] direct_out_b44000004_c1_s31_use_e1_exclude_c1_s31;
wire [17:0] direct_out_b44000004_c1_s32_use_e1_exclude_c1_s32;
wire [17:0] direct_out_b44000004_c1_s33_use_e1_exclude_c1_s33;
wire [17:0] direct_out_b44000004_c1_s34_use_e1_exclude_c1_s34;
wire [17:0] direct_out_b44000004_c1_s35_use_e1_exclude_c1_s35;
wire [17:0] direct_out_b44000004_c1_s36_use_e1_exclude_c1_s36;
wire [17:0] direct_out_b44000004_c1_s37_use_e1_exclude_c1_s37;
wire [17:0] direct_out_b44000004_c1_s38_use_e1_exclude_c1_s38;
wire [17:0] direct_out_b44000004_c1_s39_use_e1_exclude_c1_s39;
wire [17:0] direct_out_b44000004_c1_s40_use_e1_exclude_c1_s40;
wire [17:0] direct_out_b44000004_c1_s41_use_e1_exclude_c1_s41;
wire direct_out_b44000004_c1_s42_use_e1_exclude_c1_s42 = ($signed({{14{(($signed(direct_out_b44000004_c1_s26_use_e1_exclude_c1_s26) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s26_use_e1_exclude_c1_s26}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s43_use_e1_exclude_c1_s43 = ($signed({{14{(($signed(direct_out_b44000004_c1_s27_use_e1_exclude_c1_s27) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s27_use_e1_exclude_c1_s27}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s44_use_e1_exclude_c1_s44 = ($signed({{14{(($signed(direct_out_b44000004_c1_s28_use_e1_exclude_c1_s28) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s28_use_e1_exclude_c1_s28}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s45_use_e1_exclude_c1_s45 = ($signed({{14{(($signed(direct_out_b44000004_c1_s29_use_e1_exclude_c1_s29) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s29_use_e1_exclude_c1_s29}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s46_use_e1_exclude_c1_s46 = ($signed({{14{(($signed(direct_out_b44000004_c1_s30_use_e1_exclude_c1_s30) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s30_use_e1_exclude_c1_s30}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s47_use_e1_exclude_c1_s47 = ($signed({{14{(($signed(direct_out_b44000004_c1_s31_use_e1_exclude_c1_s31) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s31_use_e1_exclude_c1_s31}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s48_use_e1_exclude_c1_s48 = ($signed({{14{(($signed(direct_out_b44000004_c1_s32_use_e1_exclude_c1_s32) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s32_use_e1_exclude_c1_s32}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s49_use_e1_exclude_c1_s49 = ($signed({{14{(($signed(direct_out_b44000004_c1_s33_use_e1_exclude_c1_s33) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s33_use_e1_exclude_c1_s33}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s50_use_e1_exclude_c1_s50 = ($signed({{14{(($signed(direct_out_b44000004_c1_s34_use_e1_exclude_c1_s34) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s34_use_e1_exclude_c1_s34}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s51_use_e1_exclude_c1_s51 = ($signed({{14{(($signed(direct_out_b44000004_c1_s35_use_e1_exclude_c1_s35) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s35_use_e1_exclude_c1_s35}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s52_use_e1_exclude_c1_s52 = ($signed({{14{(($signed(direct_out_b44000004_c1_s36_use_e1_exclude_c1_s36) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s36_use_e1_exclude_c1_s36}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s53_use_e1_exclude_c1_s53 = ($signed({{14{(($signed(direct_out_b44000004_c1_s37_use_e1_exclude_c1_s37) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s37_use_e1_exclude_c1_s37}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s54_use_e1_exclude_c1_s54 = ($signed({{14{(($signed(direct_out_b44000004_c1_s38_use_e1_exclude_c1_s38) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s38_use_e1_exclude_c1_s38}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s55_use_e1_exclude_c1_s55 = ($signed({{14{(($signed(direct_out_b44000004_c1_s39_use_e1_exclude_c1_s39) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s39_use_e1_exclude_c1_s39}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s56_use_e1_exclude_c1_s56 = ($signed({{14{(($signed(direct_out_b44000004_c1_s40_use_e1_exclude_c1_s40) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s40_use_e1_exclude_c1_s40}) < $signed(32'd32767));
wire direct_out_b44000004_c1_s57_use_e1_exclude_c1_s57 = ($signed({{14{(($signed(direct_out_b44000004_c1_s41_use_e1_exclude_c1_s41) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s41_use_e1_exclude_c1_s41}) < $signed(32'd32767));
wire [15:0] direct_out_b44000004_c1_s58_use_e1_exclude_c1_s58 = (direct_out_b44000004_c1_s42_use_e1_exclude_c1_s42 ? direct_out_b44000004_c1_s26_use_e1_exclude_c1_s26[15:0] : 16'd32767);
wire [16:0] direct_out_b44000004_c1_s59_use_e1_exclude_c1_s59 = ({{1{(($signed(direct_out_b44000004_c1_s58_use_e1_exclude_c1_s58) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s58_use_e1_exclude_c1_s58} & 17'd65535);
wire [15:0] direct_out_b44000004_c1_s60_use_e1_exclude_c1_s60 = (direct_out_b44000004_c1_s43_use_e1_exclude_c1_s43 ? direct_out_b44000004_c1_s27_use_e1_exclude_c1_s27[15:0] : 16'd32767);
wire [31:0] direct_out_b44000004_c1_s61_use_e1_exclude_c1_s61 = ({{16{(($signed(direct_out_b44000004_c1_s60_use_e1_exclude_c1_s60) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s60_use_e1_exclude_c1_s60} << 16);
wire [31:0] direct_out_b44000004_c1_s62_use_e1_exclude_c1_s62 = ({{15{(($signed(direct_out_b44000004_c1_s59_use_e1_exclude_c1_s59) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s59_use_e1_exclude_c1_s59} | direct_out_b44000004_c1_s61_use_e1_exclude_c1_s61);
wire [15:0] direct_out_b44000004_c1_s63_use_e1_exclude_c1_s63 = (direct_out_b44000004_c1_s44_use_e1_exclude_c1_s44 ? direct_out_b44000004_c1_s28_use_e1_exclude_c1_s28[15:0] : 16'd32767);
wire [16:0] direct_out_b44000004_c1_s64_use_e1_exclude_c1_s64 = ({{1{(($signed(direct_out_b44000004_c1_s63_use_e1_exclude_c1_s63) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s63_use_e1_exclude_c1_s63} & 17'd65535);
wire [15:0] direct_out_b44000004_c1_s65_use_e1_exclude_c1_s65 = (direct_out_b44000004_c1_s45_use_e1_exclude_c1_s45 ? direct_out_b44000004_c1_s29_use_e1_exclude_c1_s29[15:0] : 16'd32767);
wire [31:0] direct_out_b44000004_c1_s66_use_e1_exclude_c1_s66 = ({{16{(($signed(direct_out_b44000004_c1_s65_use_e1_exclude_c1_s65) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s65_use_e1_exclude_c1_s65} << 16);
wire [31:0] direct_out_b44000004_c1_s67_use_e1_exclude_c1_s67 = ({{15{(($signed(direct_out_b44000004_c1_s64_use_e1_exclude_c1_s64) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s64_use_e1_exclude_c1_s64} | direct_out_b44000004_c1_s66_use_e1_exclude_c1_s66);
wire [15:0] direct_out_b44000004_c1_s68_use_e1_exclude_c1_s68 = (direct_out_b44000004_c1_s46_use_e1_exclude_c1_s46 ? direct_out_b44000004_c1_s30_use_e1_exclude_c1_s30[15:0] : 16'd32767);
wire [16:0] direct_out_b44000004_c1_s69_use_e1_exclude_c1_s69 = ({{1{(($signed(direct_out_b44000004_c1_s68_use_e1_exclude_c1_s68) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s68_use_e1_exclude_c1_s68} & 17'd65535);
wire [15:0] direct_out_b44000004_c1_s70_use_e1_exclude_c1_s70 = (direct_out_b44000004_c1_s47_use_e1_exclude_c1_s47 ? direct_out_b44000004_c1_s31_use_e1_exclude_c1_s31[15:0] : 16'd32767);
wire [31:0] direct_out_b44000004_c1_s71_use_e1_exclude_c1_s71 = ({{16{(($signed(direct_out_b44000004_c1_s70_use_e1_exclude_c1_s70) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s70_use_e1_exclude_c1_s70} << 16);
wire [31:0] direct_out_b44000004_c1_s72_use_e1_exclude_c1_s72 = ({{15{(($signed(direct_out_b44000004_c1_s69_use_e1_exclude_c1_s69) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s69_use_e1_exclude_c1_s69} | direct_out_b44000004_c1_s71_use_e1_exclude_c1_s71);
wire [15:0] direct_out_b44000004_c1_s73_use_e1_exclude_c1_s73 = (direct_out_b44000004_c1_s48_use_e1_exclude_c1_s48 ? direct_out_b44000004_c1_s32_use_e1_exclude_c1_s32[15:0] : 16'd32767);
wire [16:0] direct_out_b44000004_c1_s74_use_e1_exclude_c1_s74 = ({{1{(($signed(direct_out_b44000004_c1_s73_use_e1_exclude_c1_s73) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s73_use_e1_exclude_c1_s73} & 17'd65535);
wire [15:0] direct_out_b44000004_c1_s75_use_e1_exclude_c1_s75 = (direct_out_b44000004_c1_s49_use_e1_exclude_c1_s49 ? direct_out_b44000004_c1_s33_use_e1_exclude_c1_s33[15:0] : 16'd32767);
wire [31:0] direct_out_b44000004_c1_s76_use_e1_exclude_c1_s76 = ({{16{(($signed(direct_out_b44000004_c1_s75_use_e1_exclude_c1_s75) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s75_use_e1_exclude_c1_s75} << 16);
wire [31:0] direct_out_b44000004_c1_s77_use_e1_exclude_c1_s77 = ({{15{(($signed(direct_out_b44000004_c1_s74_use_e1_exclude_c1_s74) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s74_use_e1_exclude_c1_s74} | direct_out_b44000004_c1_s76_use_e1_exclude_c1_s76);
wire [15:0] direct_out_b44000004_c1_s78_use_e1_exclude_c1_s78 = (direct_out_b44000004_c1_s50_use_e1_exclude_c1_s50 ? direct_out_b44000004_c1_s34_use_e1_exclude_c1_s34[15:0] : 16'd32767);
wire [16:0] direct_out_b44000004_c1_s79_use_e1_exclude_c1_s79 = ({{1{(($signed(direct_out_b44000004_c1_s78_use_e1_exclude_c1_s78) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s78_use_e1_exclude_c1_s78} & 17'd65535);
wire [15:0] direct_out_b44000004_c1_s80_use_e1_exclude_c1_s80 = (direct_out_b44000004_c1_s51_use_e1_exclude_c1_s51 ? direct_out_b44000004_c1_s35_use_e1_exclude_c1_s35[15:0] : 16'd32767);
wire [31:0] direct_out_b44000004_c1_s81_use_e1_exclude_c1_s81 = ({{16{(($signed(direct_out_b44000004_c1_s80_use_e1_exclude_c1_s80) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s80_use_e1_exclude_c1_s80} << 16);
wire [31:0] direct_out_b44000004_c1_s82_use_e1_exclude_c1_s82 = ({{15{(($signed(direct_out_b44000004_c1_s79_use_e1_exclude_c1_s79) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s79_use_e1_exclude_c1_s79} | direct_out_b44000004_c1_s81_use_e1_exclude_c1_s81);
wire [15:0] direct_out_b44000004_c1_s83_use_e1_exclude_c1_s83 = (direct_out_b44000004_c1_s52_use_e1_exclude_c1_s52 ? direct_out_b44000004_c1_s36_use_e1_exclude_c1_s36[15:0] : 16'd32767);
wire [16:0] direct_out_b44000004_c1_s84_use_e1_exclude_c1_s84 = ({{1{(($signed(direct_out_b44000004_c1_s83_use_e1_exclude_c1_s83) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s83_use_e1_exclude_c1_s83} & 17'd65535);
wire [15:0] direct_out_b44000004_c1_s85_use_e1_exclude_c1_s85 = (direct_out_b44000004_c1_s53_use_e1_exclude_c1_s53 ? direct_out_b44000004_c1_s37_use_e1_exclude_c1_s37[15:0] : 16'd32767);
wire [31:0] direct_out_b44000004_c1_s86_use_e1_exclude_c1_s86 = ({{16{(($signed(direct_out_b44000004_c1_s85_use_e1_exclude_c1_s85) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s85_use_e1_exclude_c1_s85} << 16);
wire [31:0] direct_out_b44000004_c1_s87_use_e1_exclude_c1_s87 = ({{15{(($signed(direct_out_b44000004_c1_s84_use_e1_exclude_c1_s84) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s84_use_e1_exclude_c1_s84} | direct_out_b44000004_c1_s86_use_e1_exclude_c1_s86);
wire [15:0] direct_out_b44000004_c1_s88_use_e1_exclude_c1_s88 = (direct_out_b44000004_c1_s54_use_e1_exclude_c1_s54 ? direct_out_b44000004_c1_s38_use_e1_exclude_c1_s38[15:0] : 16'd32767);
wire [16:0] direct_out_b44000004_c1_s89_use_e1_exclude_c1_s89 = ({{1{(($signed(direct_out_b44000004_c1_s88_use_e1_exclude_c1_s88) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s88_use_e1_exclude_c1_s88} & 17'd65535);
wire [15:0] direct_out_b44000004_c1_s90_use_e1_exclude_c1_s90 = (direct_out_b44000004_c1_s55_use_e1_exclude_c1_s55 ? direct_out_b44000004_c1_s39_use_e1_exclude_c1_s39[15:0] : 16'd32767);
wire [31:0] direct_out_b44000004_c1_s91_use_e1_exclude_c1_s91 = ({{16{(($signed(direct_out_b44000004_c1_s90_use_e1_exclude_c1_s90) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s90_use_e1_exclude_c1_s90} << 16);
wire [31:0] direct_out_b44000004_c1_s92_use_e1_exclude_c1_s92 = ({{15{(($signed(direct_out_b44000004_c1_s89_use_e1_exclude_c1_s89) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s89_use_e1_exclude_c1_s89} | direct_out_b44000004_c1_s91_use_e1_exclude_c1_s91);
wire [15:0] direct_out_b44000004_c1_s93_use_e1_exclude_c1_s93 = (direct_out_b44000004_c1_s56_use_e1_exclude_c1_s56 ? direct_out_b44000004_c1_s40_use_e1_exclude_c1_s40[15:0] : 16'd32767);
wire [16:0] direct_out_b44000004_c1_s94_use_e1_exclude_c1_s94 = ({{1{(($signed(direct_out_b44000004_c1_s93_use_e1_exclude_c1_s93) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s93_use_e1_exclude_c1_s93} & 17'd65535);
wire [15:0] direct_out_b44000004_c1_s95_use_e1_exclude_c1_s95 = (direct_out_b44000004_c1_s57_use_e1_exclude_c1_s57 ? direct_out_b44000004_c1_s41_use_e1_exclude_c1_s41[15:0] : 16'd32767);
wire [31:0] direct_out_b44000004_c1_s96_use_e1_exclude_c1_s96 = ({{16{(($signed(direct_out_b44000004_c1_s95_use_e1_exclude_c1_s95) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s95_use_e1_exclude_c1_s95} << 16);
wire [31:0] direct_out_b44000004_c1_s97_use_e1_exclude_c1_s97 = ({{15{(($signed(direct_out_b44000004_c1_s94_use_e1_exclude_c1_s94) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s94_use_e1_exclude_c1_s94} | direct_out_b44000004_c1_s96_use_e1_exclude_c1_s96);
wire [17:0] direct_out_b44000004_c10_s0_use_e10_exclude_c10_s0;
wire [17:0] direct_out_b44000004_c10_s1_use_e10_exclude_c10_s1;
wire direct_out_b44000004_c10_s2_use_e10_exclude_c10_s2 = $unsigned($signed({{14{(($signed(direct_out_b44000004_c10_s0_use_e10_exclude_c10_s0) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c10_s0_use_e10_exclude_c10_s0}) >>> 31);
wire direct_out_b44000004_c10_s3_use_e10_exclude_c10_s3 = $unsigned($signed({{14{(($signed(direct_out_b44000004_c10_s1_use_e10_exclude_c10_s1) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c10_s1_use_e10_exclude_c10_s1}) >>> 31);
wire [31:0] direct_out_b44000004_c10_s4_use_e10_exclude_c10_s4 = ({{14{(($signed(direct_out_b44000004_c10_s0_use_e10_exclude_c10_s0) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c10_s0_use_e10_exclude_c10_s0} ^ {{31{(($signed(direct_out_b44000004_c10_s2_use_e10_exclude_c10_s2) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c10_s2_use_e10_exclude_c10_s2});
wire [17:0] direct_out_b44000004_c10_s5_use_e10_exclude_c10_s5 = (direct_out_b44000004_c10_s1_use_e10_exclude_c10_s1 ^ {{17{(($signed(direct_out_b44000004_c10_s3_use_e10_exclude_c10_s3) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c10_s3_use_e10_exclude_c10_s3});
wire [31:0] direct_out_b44000004_c10_s6_use_e10_exclude_c10_s6 = ({{31{(($signed(direct_out_b44000004_c10_s3_use_e10_exclude_c10_s3) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c10_s3_use_e10_exclude_c10_s3} ^ 32'd4294967295);
wire [17:0] direct_out_b44000004_c10_s7_use_e10_exclude_c10_s7 = (direct_out_b44000004_c10_s4_use_e10_exclude_c10_s4[17:0] - {{17{(($signed(direct_out_b44000004_c10_s2_use_e10_exclude_c10_s2) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c10_s2_use_e10_exclude_c10_s2});
wire [19:0] direct_out_b44000004_c10_s8_use_e10_exclude_c10_s8 = (direct_out_b44000004_c10_s6_use_e10_exclude_c10_s6[19:0] + {{2{1'b0}}, direct_out_b44000004_c10_s5_use_e10_exclude_c10_s5});
wire direct_out_b44000004_c10_s9_use_e10_exclude_c10_s9 = ($signed({{14{1'b0}}, direct_out_b44000004_c10_s7_use_e10_exclude_c10_s7}) < $signed({{12{(($signed(direct_out_b44000004_c10_s8_use_e10_exclude_c10_s8) < 20'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c10_s8_use_e10_exclude_c10_s8}));
wire [18:0] direct_out_b44000004_c10_s10_use_e10_exclude_c10_s10 = (direct_out_b44000004_c10_s9_use_e10_exclude_c10_s9 ? direct_out_b44000004_c10_s8_use_e10_exclude_c10_s8[18:0] : {{1{1'b0}}, direct_out_b44000004_c10_s7_use_e10_exclude_c10_s7});
wire direct_out_b44000004_c10_s11_use_e10_exclude_c10_s11 = ($unsigned(32'd255) < $unsigned({{13{1'b0}}, direct_out_b44000004_c10_s10_use_e10_exclude_c10_s10}));
wire direct_out_b44000004_c10_s12_use_e10_exclude_c10_s12 = ($unsigned({{13{1'b0}}, direct_out_b44000004_c10_s10_use_e10_exclude_c10_s10}) < $unsigned(32'd512));
wire [1:0] direct_out_b44000004_c10_s13_use_e10_exclude_c10_s13 = (direct_out_b44000004_c10_s12_use_e10_exclude_c10_s12 ? {{1{1'b0}}, direct_out_b44000004_c10_s11_use_e10_exclude_c10_s11} : 2'd2);
wire direct_out_b44000004_c10_s14_use_e10_exclude_c10_s14 = ($unsigned({{13{1'b0}}, direct_out_b44000004_c10_s10_use_e10_exclude_c10_s10}) < $unsigned(32'd1024));
wire [1:0] direct_out_b44000004_c10_s15_use_e10_exclude_c10_s15 = (direct_out_b44000004_c10_s14_use_e10_exclude_c10_s14 ? direct_out_b44000004_c10_s13_use_e10_exclude_c10_s13 : 2'd3);
wire direct_out_b44000004_c10_s16_use_e10_exclude_c10_s16 = ($unsigned({{13{1'b0}}, direct_out_b44000004_c10_s10_use_e10_exclude_c10_s10}) < $unsigned(32'd2048));
wire [2:0] direct_out_b44000004_c10_s17_use_e10_exclude_c10_s17 = (direct_out_b44000004_c10_s16_use_e10_exclude_c10_s16 ? {{1{1'b0}}, direct_out_b44000004_c10_s15_use_e10_exclude_c10_s15} : 3'd4);
wire direct_out_b44000004_c10_s18_use_e10_exclude_c10_s18 = ($unsigned({{13{1'b0}}, direct_out_b44000004_c10_s10_use_e10_exclude_c10_s10}) < $unsigned(32'd4096));
wire direct_out_b44000004_c10_s19_use_e10_exclude_c10_s19 = ($unsigned(32'd8191) < $unsigned({{13{1'b0}}, direct_out_b44000004_c10_s10_use_e10_exclude_c10_s10}));
wire direct_out_b44000004_c10_s20_use_e10_exclude_c10_s20 = ($unsigned({{13{1'b0}}, direct_out_b44000004_c10_s10_use_e10_exclude_c10_s10}) < $unsigned(32'd16384));
wire direct_out_b44000004_c10_s21_use_e10_exclude_c10_s21 = ($unsigned({{13{1'b0}}, direct_out_b44000004_c10_s10_use_e10_exclude_c10_s10}) < $unsigned(32'd32768));
wire [1:0] direct_out_b44000004_c10_s22_use_e10_exclude_c10_s22 = (direct_out_b44000004_c10_s20_use_e10_exclude_c10_s20 ? {{1{1'b0}}, direct_out_b44000004_c10_s19_use_e10_exclude_c10_s19} : 2'd2);
wire direct_out_b44000004_c10_s23_use_e10_exclude_c10_s23 = ($unsigned({{13{1'b0}}, direct_out_b44000004_c10_s10_use_e10_exclude_c10_s10}) < $unsigned(32'd65536));
wire [1:0] direct_out_b44000004_c10_s24_use_e10_exclude_c10_s24 = (direct_out_b44000004_c10_s21_use_e10_exclude_c10_s21 ? direct_out_b44000004_c10_s22_use_e10_exclude_c10_s22 : 2'd3);
wire [2:0] direct_out_b44000004_c10_s25_use_e10_exclude_c10_s25 = (direct_out_b44000004_c10_s23_use_e10_exclude_c10_s23 ? {{1{1'b0}}, direct_out_b44000004_c10_s24_use_e10_exclude_c10_s24} : 3'd4);
wire [26:0] direct_out_b44000004_c10_s26_use_e10_exclude_c10_s26 = ({{24{1'b0}}, direct_out_b44000004_c10_s25_use_e10_exclude_c10_s25} << 24);
wire [3:0] direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4;
wire [28:0] direct_out_b44000004_c11_s6_use_e11_exclude_c11_s6;
wire [6:0] direct_out_b44000004_c11_s7_use_e11_exclude_c11_s7 = ({{1{1'b0}}, direct_out_b44000004_c11_s6_use_e11_exclude_c11_s6[5:0]} & 7'd63);
wire [27:0] direct_out_b44000004_c11_s8_use_e11_exclude_c11_s8 = ({{24{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} << 24);
wire [31:0] direct_out_b44000004_c11_s10_use_e11_exclude_c11_s10;
wire [24:0] direct_out_b44000004_c11_s11_use_e11_exclude_c11_s11 = ({{1{(($signed(direct_out_b44000004_c11_s10_use_e11_exclude_c11_s10[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s10_use_e11_exclude_c11_s10[23:0]} & 25'd16744448);
wire [31:0] direct_out_b44000004_c11_s13_use_e11_exclude_c11_s13;
wire [15:0] direct_out_b44000004_c11_s14_use_e11_exclude_c11_s14 = ({{1{(($signed(direct_out_b44000004_c11_s13_use_e11_exclude_c11_s13[14:0]) < 15'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s13_use_e11_exclude_c11_s13[14:0]} & 16'd32704);
wire [27:0] direct_out_b44000004_c11_s15_use_e11_exclude_c11_s15 = ({{3{(($signed(direct_out_b44000004_c11_s11_use_e11_exclude_c11_s11) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s11_use_e11_exclude_c11_s11} | direct_out_b44000004_c11_s8_use_e11_exclude_c11_s8);
wire [14:0] direct_out_b44000004_c11_s16_use_e11_exclude_c11_s16 = (direct_out_b44000004_c11_s14_use_e11_exclude_c11_s14[14:0] | {{8{(($signed(direct_out_b44000004_c11_s7_use_e11_exclude_c11_s7) < 7'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s7_use_e11_exclude_c11_s7});
wire [27:0] direct_out_b44000004_c11_s17_use_e11_exclude_c11_s17 = (direct_out_b44000004_c11_s15_use_e11_exclude_c11_s15 | {{13{1'b0}}, direct_out_b44000004_c11_s16_use_e11_exclude_c11_s16});
wire [31:0] direct_out_b44000004_c11_s21_use_e11_exclude_c11_s21;
wire [24:0] direct_out_b44000004_c11_s22_use_e11_exclude_c11_s22 = ({{1{(($signed(direct_out_b44000004_c11_s21_use_e11_exclude_c11_s21[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s21_use_e11_exclude_c11_s21[23:0]} & 25'd16776192);
wire [31:0] direct_out_b44000004_c11_s24_use_e11_exclude_c11_s24;
wire [27:0] direct_out_b44000004_c11_s25_use_e11_exclude_c11_s25;
wire [10:0] direct_out_b44000004_c11_s26_use_e11_exclude_c11_s26 = ({{1{1'b0}}, direct_out_b44000004_c11_s25_use_e11_exclude_c11_s25[9:0]} & 11'd1023);
wire [31:0] direct_out_b44000004_c11_s27_use_e11_exclude_c11_s27 = (direct_out_b44000004_c11_s24_use_e11_exclude_c11_s24 | {{21{(($signed(direct_out_b44000004_c11_s26_use_e11_exclude_c11_s26) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s26_use_e11_exclude_c11_s26});
wire [31:0] direct_out_b44000004_c11_s28_use_e11_exclude_c11_s28 = ({{7{(($signed(direct_out_b44000004_c11_s22_use_e11_exclude_c11_s22) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s22_use_e11_exclude_c11_s22} | direct_out_b44000004_c11_s27_use_e11_exclude_c11_s27);
wire [31:0] direct_out_b44000004_c11_s30_use_e11_exclude_c11_s30;
wire [20:0] direct_out_b44000004_c11_s31_use_e11_exclude_c11_s31 = ({{1{(($signed(direct_out_b44000004_c11_s30_use_e11_exclude_c11_s30[19:0]) < 20'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s30_use_e11_exclude_c11_s30[19:0]} & 21'd1048512);
wire [31:0] direct_out_b44000004_c11_s33_use_e11_exclude_c11_s33;
wire [23:0] direct_out_b44000004_c11_s34_use_e11_exclude_c11_s34;
wire [6:0] direct_out_b44000004_c11_s35_use_e11_exclude_c11_s35 = ({{1{1'b0}}, direct_out_b44000004_c11_s34_use_e11_exclude_c11_s34[5:0]} & 7'd63);
wire [31:0] direct_out_b44000004_c11_s36_use_e11_exclude_c11_s36 = (direct_out_b44000004_c11_s33_use_e11_exclude_c11_s33 | {{25{(($signed(direct_out_b44000004_c11_s35_use_e11_exclude_c11_s35) < 7'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s35_use_e11_exclude_c11_s35});
wire [31:0] direct_out_b44000004_c11_s37_use_e11_exclude_c11_s37 = ({{11{(($signed(direct_out_b44000004_c11_s31_use_e11_exclude_c11_s31) < 21'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s31_use_e11_exclude_c11_s31} | direct_out_b44000004_c11_s36_use_e11_exclude_c11_s36);
wire [31:0] direct_out_b44000004_c11_s39_use_e11_exclude_c11_s39;
wire [30:0] direct_out_b44000004_c11_s40_use_e11_exclude_c11_s40 = ({{1{(($signed(direct_out_b44000004_c11_s39_use_e11_exclude_c11_s39[29:0]) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s39_use_e11_exclude_c11_s39[29:0]} & 31'd1073676288);
wire [31:0] direct_out_b44000004_c11_s42_use_e11_exclude_c11_s42;
wire [31:0] direct_out_b44000004_c11_s44_use_e11_exclude_c11_s44;
wire [16:0] direct_out_b44000004_c11_s45_use_e11_exclude_c11_s45 = ({{1{(($signed(direct_out_b44000004_c11_s44_use_e11_exclude_c11_s44[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s44_use_e11_exclude_c11_s44[15:0]} & 17'd65532);
wire [19:0] direct_out_b44000004_c11_s46_use_e11_exclude_c11_s46;
wire [2:0] direct_out_b44000004_c11_s47_use_e11_exclude_c11_s47 = ({{1{1'b0}}, direct_out_b44000004_c11_s46_use_e11_exclude_c11_s46[1:0]} & 3'd3);
wire [31:0] direct_out_b44000004_c11_s48_use_e11_exclude_c11_s48 = ({{1{(($signed(direct_out_b44000004_c11_s40_use_e11_exclude_c11_s40) < 31'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s40_use_e11_exclude_c11_s40} | direct_out_b44000004_c11_s42_use_e11_exclude_c11_s42);
wire [15:0] direct_out_b44000004_c11_s49_use_e11_exclude_c11_s49 = (direct_out_b44000004_c11_s45_use_e11_exclude_c11_s45[15:0] | {{13{(($signed(direct_out_b44000004_c11_s47_use_e11_exclude_c11_s47) < 3'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s47_use_e11_exclude_c11_s47});
wire [31:0] direct_out_b44000004_c11_s50_use_e11_exclude_c11_s50 = (direct_out_b44000004_c11_s48_use_e11_exclude_c11_s48 | {{16{1'b0}}, direct_out_b44000004_c11_s49_use_e11_exclude_c11_s49});
wire [31:0] direct_out_b44000004_c11_s52_use_e11_exclude_c11_s52;
wire [26:0] direct_out_b44000004_c11_s53_use_e11_exclude_c11_s53 = ({{1{(($signed(direct_out_b44000004_c11_s52_use_e11_exclude_c11_s52[25:0]) < 26'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s52_use_e11_exclude_c11_s52[25:0]} & 27'd67104768);
wire [31:0] direct_out_b44000004_c11_s55_use_e11_exclude_c11_s55;
wire [29:0] direct_out_b44000004_c11_s56_use_e11_exclude_c11_s56;
wire [12:0] direct_out_b44000004_c11_s57_use_e11_exclude_c11_s57 = ({{1{1'b0}}, direct_out_b44000004_c11_s56_use_e11_exclude_c11_s56[11:0]} & 13'd4095);
wire [31:0] direct_out_b44000004_c11_s58_use_e11_exclude_c11_s58 = (direct_out_b44000004_c11_s55_use_e11_exclude_c11_s55 | {{19{(($signed(direct_out_b44000004_c11_s57_use_e11_exclude_c11_s57) < 13'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s57_use_e11_exclude_c11_s57});
wire [31:0] direct_out_b44000004_c11_s59_use_e11_exclude_c11_s59 = ({{5{(($signed(direct_out_b44000004_c11_s53_use_e11_exclude_c11_s53) < 27'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s53_use_e11_exclude_c11_s53} | direct_out_b44000004_c11_s58_use_e11_exclude_c11_s58);
wire [31:0] direct_out_b44000004_c11_s61_use_e11_exclude_c11_s61;
wire [22:0] direct_out_b44000004_c11_s62_use_e11_exclude_c11_s62 = ({{1{(($signed(direct_out_b44000004_c11_s61_use_e11_exclude_c11_s61[21:0]) < 22'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s61_use_e11_exclude_c11_s61[21:0]} & 23'd4194048);
wire [31:0] direct_out_b44000004_c11_s64_use_e11_exclude_c11_s64;
wire [25:0] direct_out_b44000004_c11_s65_use_e11_exclude_c11_s65;
wire [8:0] direct_out_b44000004_c11_s66_use_e11_exclude_c11_s66 = ({{1{1'b0}}, direct_out_b44000004_c11_s65_use_e11_exclude_c11_s65[7:0]} & 9'd255);
wire [31:0] direct_out_b44000004_c11_s67_use_e11_exclude_c11_s67 = (direct_out_b44000004_c11_s64_use_e11_exclude_c11_s64 | {{23{(($signed(direct_out_b44000004_c11_s66_use_e11_exclude_c11_s66) < 9'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s66_use_e11_exclude_c11_s66});
wire [31:0] direct_out_b44000004_c11_s68_use_e11_exclude_c11_s68 = ({{9{(($signed(direct_out_b44000004_c11_s62_use_e11_exclude_c11_s62) < 23'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s62_use_e11_exclude_c11_s62} | direct_out_b44000004_c11_s67_use_e11_exclude_c11_s67);
wire [31:0] direct_out_b44000004_c11_s70_use_e11_exclude_c11_s70;
wire [18:0] direct_out_b44000004_c11_s71_use_e11_exclude_c11_s71 = ({{1{(($signed(direct_out_b44000004_c11_s70_use_e11_exclude_c11_s70[17:0]) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s70_use_e11_exclude_c11_s70[17:0]} & 19'd262128);
wire [31:0] direct_out_b44000004_c11_s73_use_e11_exclude_c11_s73;
wire [21:0] direct_out_b44000004_c11_s74_use_e11_exclude_c11_s74;
wire [4:0] direct_out_b44000004_c11_s75_use_e11_exclude_c11_s75 = ({{1{1'b0}}, direct_out_b44000004_c11_s74_use_e11_exclude_c11_s74[3:0]} & 5'd15);
wire [31:0] direct_out_b44000004_c11_s76_use_e11_exclude_c11_s76 = (direct_out_b44000004_c11_s73_use_e11_exclude_c11_s73 | {{27{(($signed(direct_out_b44000004_c11_s75_use_e11_exclude_c11_s75) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s75_use_e11_exclude_c11_s75});
wire [31:0] direct_out_b44000004_c11_s77_use_e11_exclude_c11_s77 = ({{13{(($signed(direct_out_b44000004_c11_s71_use_e11_exclude_c11_s71) < 19'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s71_use_e11_exclude_c11_s71} | direct_out_b44000004_c11_s76_use_e11_exclude_c11_s76);
wire [31:0] direct_out_b44000004_c11_s79_use_e11_exclude_c11_s79;
wire [28:0] direct_out_b44000004_c11_s80_use_e11_exclude_c11_s80 = ({{1{(($signed(direct_out_b44000004_c11_s79_use_e11_exclude_c11_s79[27:0]) < 28'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s79_use_e11_exclude_c11_s79[27:0]} & 29'd268419072);
wire [31:0] direct_out_b44000004_c11_s82_use_e11_exclude_c11_s82;
wire [14:0] direct_out_b44000004_c11_s84_use_e11_exclude_c11_s84;
wire [31:0] direct_out_b44000004_c11_s85_use_e11_exclude_c11_s85 = (direct_out_b44000004_c11_s82_use_e11_exclude_c11_s82 | {{17{(($signed(direct_out_b44000004_c11_s84_use_e11_exclude_c11_s84) < 15'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s84_use_e11_exclude_c11_s84});
wire [31:0] direct_out_b44000004_c11_s86_use_e11_exclude_c11_s86 = ({{3{(($signed(direct_out_b44000004_c11_s80_use_e11_exclude_c11_s80) < 29'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s80_use_e11_exclude_c11_s80} | direct_out_b44000004_c11_s85_use_e11_exclude_c11_s85);
wire [31:0] direct_out_b44000004_c11_s88_use_e11_exclude_c11_s88;
wire [24:0] direct_out_b44000004_c11_s89_use_e11_exclude_c11_s89 = ({{1{(($signed(direct_out_b44000004_c11_s88_use_e11_exclude_c11_s88[23:0]) < 24'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s88_use_e11_exclude_c11_s88[23:0]} & 25'd16776192);
wire [27:0] direct_out_b44000004_c11_s90_use_e11_exclude_c11_s90;
wire [10:0] direct_out_b44000004_c11_s91_use_e11_exclude_c11_s91 = ({{1{1'b0}}, direct_out_b44000004_c11_s90_use_e11_exclude_c11_s90[9:0]} & 11'd1023);
wire [26:0] direct_out_b44000004_c11_s92_use_e11_exclude_c11_s92;
wire [26:0] direct_out_b44000004_c11_s93_use_e11_exclude_c11_s93 = ({{2{(($signed(direct_out_b44000004_c11_s89_use_e11_exclude_c11_s89) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s89_use_e11_exclude_c11_s89} | direct_out_b44000004_c11_s92_use_e11_exclude_c11_s92);
wire [31:0] direct_out_b44000004_c11_s95_use_e11_exclude_c11_s95;
wire [31:0] direct_out_b44000004_c11_s96_use_e11_exclude_c11_s96;
wire [31:0] direct_out_b44000004_c11_s97_use_e11_exclude_c11_s97 = {direct_out_b44000004_c11_s95_use_e11_exclude_c11_s95[7:0], direct_out_b44000004_c11_s95_use_e11_exclude_c11_s95[15:8], direct_out_b44000004_c11_s95_use_e11_exclude_c11_s95[23:16], direct_out_b44000004_c11_s95_use_e11_exclude_c11_s95[31:24]};
wire [31:0] direct_out_b44000004_c11_s98_use_e11_exclude_c11_s98 = {direct_out_b44000004_c11_s96_use_e11_exclude_c11_s96[7:0], direct_out_b44000004_c11_s96_use_e11_exclude_c11_s96[15:8], direct_out_b44000004_c11_s96_use_e11_exclude_c11_s96[23:16], direct_out_b44000004_c11_s96_use_e11_exclude_c11_s96[31:24]};
wire [24:0] direct_out_b44000004_c12_s1_use_e12_exclude_c12_s1;
wire [2:0] direct_out_b44000004_c12_s2_use_e12_exclude_c12_s2 = ({{1{1'b0}}, direct_out_b44000004_c12_s1_use_e12_exclude_c12_s1[1:0]} & 3'd3);
wire [31:0] direct_out_b44000004_c12_s4_use_e12_exclude_c12_s4;
wire [29:0] direct_out_b44000004_c12_s5_use_e12_exclude_c12_s5 = ({{1{(($signed(direct_out_b44000004_c12_s4_use_e12_exclude_c12_s4[28:0]) < 29'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c12_s4_use_e12_exclude_c12_s4[28:0]} & 30'd535822336);
wire [31:0] direct_out_b44000004_c12_s7_use_e12_exclude_c12_s7;
wire [20:0] direct_out_b44000004_c12_s8_use_e12_exclude_c12_s8 = ({{1{(($signed(direct_out_b44000004_c12_s7_use_e12_exclude_c12_s7[19:0]) < 20'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c12_s7_use_e12_exclude_c12_s7[19:0]} & 21'd1046528);
wire [31:0] direct_out_b44000004_c13_s1_use_e13_exclude_c13_s1;
wire [11:0] direct_out_b44000004_c13_s2_use_e13_exclude_c13_s2 = ({{1{(($signed(direct_out_b44000004_c13_s1_use_e13_exclude_c13_s1[10:0]) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c13_s1_use_e13_exclude_c13_s1[10:0]} & 12'd2044);
wire [29:0] direct_out_b44000004_c13_s7_use_e13_exclude_c13_s7;
wire [7:0] direct_out_b44000004_c13_s8_use_e13_exclude_c13_s8 = ({{1{1'b0}}, direct_out_b44000004_c13_s7_use_e13_exclude_c13_s7[6:0]} & 8'd127);
wire [31:0] direct_out_b44000004_c13_s10_use_e13_exclude_c13_s10;
wire [25:0] direct_out_b44000004_c13_s11_use_e13_exclude_c13_s11 = ({{1{(($signed(direct_out_b44000004_c13_s10_use_e13_exclude_c13_s10[24:0]) < 25'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c13_s10_use_e13_exclude_c13_s10[24:0]} & 26'd33488896);
wire [31:0] direct_out_b44000004_c13_s15_use_e13_exclude_c13_s15;
wire [31:0] direct_out_b44000004_c13_s16_use_e13_exclude_c13_s16 = {direct_out_b44000004_c13_s15_use_e13_exclude_c13_s15[7:0], direct_out_b44000004_c13_s15_use_e13_exclude_c13_s15[15:8], direct_out_b44000004_c13_s15_use_e13_exclude_c13_s15[23:16], direct_out_b44000004_c13_s15_use_e13_exclude_c13_s15[31:24]};
wire [31:0] direct_out_b44000004_c14_s1_use_e14_exclude_c14_s1;
wire [16:0] direct_out_b44000004_c14_s2_use_e14_exclude_c14_s2 = ({{1{(($signed(direct_out_b44000004_c14_s1_use_e14_exclude_c14_s1[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c14_s1_use_e14_exclude_c14_s1[15:0]} & 17'd65408);
wire [25:0] direct_out_b44000004_c14_s6_use_e14_exclude_c14_s6;
wire [3:0] direct_out_b44000004_c14_s7_use_e14_exclude_c14_s7 = ({{1{1'b0}}, direct_out_b44000004_c14_s6_use_e14_exclude_c14_s6[2:0]} & 4'd7);
wire [31:0] direct_out_b44000004_c14_s9_use_e14_exclude_c14_s9;
wire [30:0] direct_out_b44000004_c14_s10_use_e14_exclude_c14_s10 = ({{1{(($signed(direct_out_b44000004_c14_s9_use_e14_exclude_c14_s9[29:0]) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c14_s9_use_e14_exclude_c14_s9[29:0]} & 31'd1071644672);
wire [31:0] direct_out_b44000004_c14_s14_use_e14_exclude_c14_s14;
wire [31:0] direct_out_b44000004_c14_s15_use_e14_exclude_c14_s15 = {direct_out_b44000004_c14_s14_use_e14_exclude_c14_s14[7:0], direct_out_b44000004_c14_s14_use_e14_exclude_c14_s14[15:8], direct_out_b44000004_c14_s14_use_e14_exclude_c14_s14[23:16], direct_out_b44000004_c14_s14_use_e14_exclude_c14_s14[31:24]};
wire [31:0] direct_out_b44000004_c15_s1_use_e15_exclude_c15_s1;
wire [21:0] direct_out_b44000004_c15_s2_use_e15_exclude_c15_s2 = ({{1{(($signed(direct_out_b44000004_c15_s1_use_e15_exclude_c15_s1[20:0]) < 21'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c15_s1_use_e15_exclude_c15_s1[20:0]} & 22'd2093056);
wire [31:0] direct_out_b44000004_c15_s4_use_e15_exclude_c15_s4;
wire [12:0] direct_out_b44000004_c15_s5_use_e15_exclude_c15_s5 = ({{1{(($signed(direct_out_b44000004_c15_s4_use_e15_exclude_c15_s4[11:0]) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c15_s4_use_e15_exclude_c15_s4[11:0]} & 13'd4088);
wire [11:0] direct_out_b44000004_c15_s6_use_e15_exclude_c15_s6;
wire [20:0] direct_out_b44000004_c15_s7_use_e15_exclude_c15_s7 = (direct_out_b44000004_c15_s2_use_e15_exclude_c15_s2[20:0] | {{9{1'b0}}, direct_out_b44000004_c15_s6_use_e15_exclude_c15_s6});
wire [30:0] direct_out_b44000004_c15_s10_use_e15_exclude_c15_s10;
wire [8:0] direct_out_b44000004_c15_s11_use_e15_exclude_c15_s11 = ({{1{1'b0}}, direct_out_b44000004_c15_s10_use_e15_exclude_c15_s10[7:0]} & 9'd255);
wire [31:0] direct_out_b44000004_c15_s14_use_e15_exclude_c15_s14;
wire [31:0] direct_out_b44000004_c15_s15_use_e15_exclude_c15_s15 = {direct_out_b44000004_c15_s14_use_e15_exclude_c15_s14[7:0], direct_out_b44000004_c15_s14_use_e15_exclude_c15_s14[15:8], direct_out_b44000004_c15_s14_use_e15_exclude_c15_s14[23:16], direct_out_b44000004_c15_s14_use_e15_exclude_c15_s14[31:24]};
wire [31:0] direct_out_b44000004_c16_s1_use_e16_exclude_c16_s1;
wire [26:0] direct_out_b44000004_c16_s2_use_e16_exclude_c16_s2 = ({{1{(($signed(direct_out_b44000004_c16_s1_use_e16_exclude_c16_s1[25:0]) < 26'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c16_s1_use_e16_exclude_c16_s1[25:0]} & 27'd66977792);
wire [31:0] direct_out_b44000004_c16_s4_use_e16_exclude_c16_s4;
wire [17:0] direct_out_b44000004_c16_s5_use_e16_exclude_c16_s5 = ({{1{(($signed(direct_out_b44000004_c16_s4_use_e16_exclude_c16_s4[16:0]) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c16_s4_use_e16_exclude_c16_s4[16:0]} & 18'd130816);
wire [31:0] direct_out_b44000004_c16_s6_use_e16_exclude_c16_s6;
wire [16:0] direct_out_b44000004_c16_s7_use_e16_exclude_c16_s7;
wire [31:0] direct_out_b44000004_c16_s8_use_e16_exclude_c16_s8 = (direct_out_b44000004_c16_s6_use_e16_exclude_c16_s6 | {{15{1'b0}}, direct_out_b44000004_c16_s7_use_e16_exclude_c16_s7});
wire [26:0] direct_out_b44000004_c16_s10_use_e16_exclude_c16_s10;
wire [4:0] direct_out_b44000004_c16_s11_use_e16_exclude_c16_s11 = ({{1{1'b0}}, direct_out_b44000004_c16_s10_use_e16_exclude_c16_s10[3:0]} & 5'd15);
wire [31:0] direct_out_b44000004_c16_s14_use_e16_exclude_c16_s14;
wire [31:0] direct_out_b44000004_c16_s15_use_e16_exclude_c16_s15 = {direct_out_b44000004_c16_s14_use_e16_exclude_c16_s14[7:0], direct_out_b44000004_c16_s14_use_e16_exclude_c16_s14[15:8], direct_out_b44000004_c16_s14_use_e16_exclude_c16_s14[23:16], direct_out_b44000004_c16_s14_use_e16_exclude_c16_s14[31:24]};
wire [31:0] direct_out_b44000004_c17_s1_use_e17_exclude_c17_s1;
wire [30:0] direct_out_b44000004_c17_s2_use_e17_exclude_c17_s2 = (direct_out_b44000004_c17_s1_use_e17_exclude_c17_s1[30:0] & 31'd2143289344);
wire [31:0] direct_out_b44000004_c17_s4_use_e17_exclude_c17_s4;
wire [22:0] direct_out_b44000004_c17_s5_use_e17_exclude_c17_s5 = ({{1{(($signed(direct_out_b44000004_c17_s4_use_e17_exclude_c17_s4[21:0]) < 22'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c17_s4_use_e17_exclude_c17_s4[21:0]} & 23'd4186112);
wire [31:0] direct_out_b44000004_c17_s7_use_e17_exclude_c17_s7;
wire [13:0] direct_out_b44000004_c17_s8_use_e17_exclude_c17_s8 = ({{1{(($signed(direct_out_b44000004_c17_s7_use_e17_exclude_c17_s7[12:0]) < 13'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c17_s7_use_e17_exclude_c17_s7[12:0]} & 14'd8176);
wire [31:0] direct_out_b44000004_c17_s9_use_e17_exclude_c17_s9;
wire [12:0] direct_out_b44000004_c17_s10_use_e17_exclude_c17_s10;
wire [21:0] direct_out_b44000004_c17_s11_use_e17_exclude_c17_s11 = (direct_out_b44000004_c17_s5_use_e17_exclude_c17_s5[21:0] | {{9{1'b0}}, direct_out_b44000004_c17_s10_use_e17_exclude_c17_s10});
wire [31:0] direct_out_b44000004_c17_s12_use_e17_exclude_c17_s12 = (direct_out_b44000004_c17_s9_use_e17_exclude_c17_s9 | {{10{1'b0}}, direct_out_b44000004_c17_s11_use_e17_exclude_c17_s11});
wire [31:0] direct_out_b44000004_c17_s14_use_e17_exclude_c17_s14;
wire [31:0] direct_out_b44000004_c17_s15_use_e17_exclude_c17_s15 = {direct_out_b44000004_c17_s14_use_e17_exclude_c17_s14[7:0], direct_out_b44000004_c17_s14_use_e17_exclude_c17_s14[15:8], direct_out_b44000004_c17_s14_use_e17_exclude_c17_s14[23:16], direct_out_b44000004_c17_s14_use_e17_exclude_c17_s14[31:24]};
wire [31:0] direct_out_b44000004_c18_s1_use_e18_exclude_c18_s1;
wire [27:0] direct_out_b44000004_c18_s2_use_e18_exclude_c18_s2 = ({{1{(($signed(direct_out_b44000004_c18_s1_use_e18_exclude_c18_s1[26:0]) < 27'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c18_s1_use_e18_exclude_c18_s1[26:0]} & 28'd133955584);
wire [31:0] direct_out_b44000004_c18_s4_use_e18_exclude_c18_s4;
wire [18:0] direct_out_b44000004_c18_s5_use_e18_exclude_c18_s5 = ({{1{(($signed(direct_out_b44000004_c18_s4_use_e18_exclude_c18_s4[17:0]) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c18_s4_use_e18_exclude_c18_s4[17:0]} & 19'd261632);
wire [9:0] direct_out_b44000004_c18_s7_use_e18_exclude_c18_s7;
wire [31:0] direct_out_b44000004_c18_s8_use_e18_exclude_c18_s8;
wire [17:0] direct_out_b44000004_c18_s9_use_e18_exclude_c18_s9 = (direct_out_b44000004_c18_s5_use_e18_exclude_c18_s5[17:0] | {{8{(($signed(direct_out_b44000004_c18_s7_use_e18_exclude_c18_s7) < 10'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c18_s7_use_e18_exclude_c18_s7});
wire [31:0] direct_out_b44000004_c18_s10_use_e18_exclude_c18_s10 = (direct_out_b44000004_c18_s8_use_e18_exclude_c18_s8 | {{14{1'b0}}, direct_out_b44000004_c18_s9_use_e18_exclude_c18_s9});
wire [31:0] direct_out_b44000004_c18_s12_use_e18_exclude_c18_s12;
wire [31:0] direct_out_b44000004_c18_s13_use_e18_exclude_c18_s13 = {direct_out_b44000004_c18_s12_use_e18_exclude_c18_s12[7:0], direct_out_b44000004_c18_s12_use_e18_exclude_c18_s12[15:8], direct_out_b44000004_c18_s12_use_e18_exclude_c18_s12[23:16], direct_out_b44000004_c18_s12_use_e18_exclude_c18_s12[31:24]};
wire blk44000004_c18_branch_use_e18;
wire blk44000005_r0_live = blk44000005_r0_token_q;
wire [17:0] direct_out_b44000005_c0_s8_use_e0_exclude_c0_s8;
wire [17:0] direct_out_b44000005_c0_s9_use_e0_exclude_c0_s9;
wire [17:0] direct_out_b44000005_c0_s10_use_e0_exclude_c0_s10;
wire [17:0] direct_out_b44000005_c0_s11_use_e0_exclude_c0_s11;
wire [17:0] direct_out_b44000005_c0_s12_use_e0_exclude_c0_s12;
wire [17:0] direct_out_b44000005_c0_s13_use_e0_exclude_c0_s13;
wire [17:0] direct_out_b44000005_c0_s14_use_e0_exclude_c0_s14;
wire [17:0] direct_out_b44000005_c0_s15_use_e0_exclude_c0_s15;
wire direct_out_b44000005_c0_s16_use_e0_exclude_c0_s16 = ($signed({{14{(($signed(direct_out_b44000005_c0_s8_use_e0_exclude_c0_s8) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s8_use_e0_exclude_c0_s8}) < $signed(32'd32767));
wire direct_out_b44000005_c0_s17_use_e0_exclude_c0_s17 = ($signed({{14{(($signed(direct_out_b44000005_c0_s9_use_e0_exclude_c0_s9) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s9_use_e0_exclude_c0_s9}) < $signed(32'd32767));
wire direct_out_b44000005_c0_s18_use_e0_exclude_c0_s18 = ($signed({{14{(($signed(direct_out_b44000005_c0_s10_use_e0_exclude_c0_s10) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s10_use_e0_exclude_c0_s10}) < $signed(32'd32767));
wire direct_out_b44000005_c0_s19_use_e0_exclude_c0_s19 = ($signed({{14{(($signed(direct_out_b44000005_c0_s11_use_e0_exclude_c0_s11) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s11_use_e0_exclude_c0_s11}) < $signed(32'd32767));
wire direct_out_b44000005_c0_s20_use_e0_exclude_c0_s20 = ($signed({{14{(($signed(direct_out_b44000005_c0_s12_use_e0_exclude_c0_s12) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s12_use_e0_exclude_c0_s12}) < $signed(32'd32767));
wire direct_out_b44000005_c0_s21_use_e0_exclude_c0_s21 = ($signed({{14{(($signed(direct_out_b44000005_c0_s13_use_e0_exclude_c0_s13) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s13_use_e0_exclude_c0_s13}) < $signed(32'd32767));
wire direct_out_b44000005_c0_s22_use_e0_exclude_c0_s22 = ($signed({{14{(($signed(direct_out_b44000005_c0_s14_use_e0_exclude_c0_s14) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s14_use_e0_exclude_c0_s14}) < $signed(32'd32767));
wire direct_out_b44000005_c0_s23_use_e0_exclude_c0_s23 = ($signed({{14{(($signed(direct_out_b44000005_c0_s15_use_e0_exclude_c0_s15) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s15_use_e0_exclude_c0_s15}) < $signed(32'd32767));
wire [15:0] direct_out_b44000005_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b44000005_c0_s16_use_e0_exclude_c0_s16 ? direct_out_b44000005_c0_s8_use_e0_exclude_c0_s8[15:0] : 16'd32767);
wire [15:0] direct_out_b44000005_c0_s25_use_e0_exclude_c0_s25 = (direct_out_b44000005_c0_s17_use_e0_exclude_c0_s17 ? direct_out_b44000005_c0_s9_use_e0_exclude_c0_s9[15:0] : 16'd32767);
wire [15:0] direct_out_b44000005_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b44000005_c0_s18_use_e0_exclude_c0_s18 ? direct_out_b44000005_c0_s10_use_e0_exclude_c0_s10[15:0] : 16'd32767);
wire [15:0] direct_out_b44000005_c0_s27_use_e0_exclude_c0_s27 = (direct_out_b44000005_c0_s19_use_e0_exclude_c0_s19 ? direct_out_b44000005_c0_s11_use_e0_exclude_c0_s11[15:0] : 16'd32767);
wire [15:0] direct_out_b44000005_c0_s28_use_e0_exclude_c0_s28 = (direct_out_b44000005_c0_s20_use_e0_exclude_c0_s20 ? direct_out_b44000005_c0_s12_use_e0_exclude_c0_s12[15:0] : 16'd32767);
wire [15:0] direct_out_b44000005_c0_s29_use_e0_exclude_c0_s29 = (direct_out_b44000005_c0_s21_use_e0_exclude_c0_s21 ? direct_out_b44000005_c0_s13_use_e0_exclude_c0_s13[15:0] : 16'd32767);
wire [15:0] direct_out_b44000005_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b44000005_c0_s22_use_e0_exclude_c0_s22 ? direct_out_b44000005_c0_s14_use_e0_exclude_c0_s14[15:0] : 16'd32767);
wire [15:0] direct_out_b44000005_c0_s31_use_e0_exclude_c0_s31 = (direct_out_b44000005_c0_s23_use_e0_exclude_c0_s23 ? direct_out_b44000005_c0_s15_use_e0_exclude_c0_s15[15:0] : 16'd32767);
wire [16:0] direct_out_b44000005_c0_s32_use_e0_exclude_c0_s32 = ({{1{(($signed(direct_out_b44000005_c0_s24_use_e0_exclude_c0_s24) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s24_use_e0_exclude_c0_s24} & 17'd65535);
wire [31:0] direct_out_b44000005_c0_s33_use_e0_exclude_c0_s33 = ({{16{(($signed(direct_out_b44000005_c0_s25_use_e0_exclude_c0_s25) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s25_use_e0_exclude_c0_s25} << 16);
wire [31:0] direct_out_b44000005_c0_s34_use_e0_exclude_c0_s34 = ({{15{(($signed(direct_out_b44000005_c0_s32_use_e0_exclude_c0_s32) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s32_use_e0_exclude_c0_s32} | direct_out_b44000005_c0_s33_use_e0_exclude_c0_s33);
wire [31:0] direct_out_b44000005_c0_s35_use_e0_exclude_c0_s35 = {direct_out_b44000005_c0_s34_use_e0_exclude_c0_s34[7:0], direct_out_b44000005_c0_s34_use_e0_exclude_c0_s34[15:8], direct_out_b44000005_c0_s34_use_e0_exclude_c0_s34[23:16], direct_out_b44000005_c0_s34_use_e0_exclude_c0_s34[31:24]};
wire [16:0] direct_out_b44000005_c0_s36_use_e0_exclude_c0_s36 = ({{1{(($signed(direct_out_b44000005_c0_s26_use_e0_exclude_c0_s26) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s26_use_e0_exclude_c0_s26} & 17'd65535);
wire [31:0] direct_out_b44000005_c0_s37_use_e0_exclude_c0_s37 = ({{16{(($signed(direct_out_b44000005_c0_s27_use_e0_exclude_c0_s27) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s27_use_e0_exclude_c0_s27} << 16);
wire [31:0] direct_out_b44000005_c0_s38_use_e0_exclude_c0_s38 = ({{15{(($signed(direct_out_b44000005_c0_s36_use_e0_exclude_c0_s36) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s36_use_e0_exclude_c0_s36} | direct_out_b44000005_c0_s37_use_e0_exclude_c0_s37);
wire [16:0] direct_out_b44000005_c0_s39_use_e0_exclude_c0_s39 = ({{1{(($signed(direct_out_b44000005_c0_s28_use_e0_exclude_c0_s28) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s28_use_e0_exclude_c0_s28} & 17'd65535);
wire [31:0] direct_out_b44000005_c0_s40_use_e0_exclude_c0_s40 = ({{16{(($signed(direct_out_b44000005_c0_s29_use_e0_exclude_c0_s29) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s29_use_e0_exclude_c0_s29} << 16);
wire [31:0] direct_out_b44000005_c0_s41_use_e0_exclude_c0_s41 = ({{15{(($signed(direct_out_b44000005_c0_s39_use_e0_exclude_c0_s39) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s39_use_e0_exclude_c0_s39} | direct_out_b44000005_c0_s40_use_e0_exclude_c0_s40);
wire [16:0] direct_out_b44000005_c0_s42_use_e0_exclude_c0_s42 = ({{1{(($signed(direct_out_b44000005_c0_s30_use_e0_exclude_c0_s30) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s30_use_e0_exclude_c0_s30} & 17'd65535);
wire [31:0] direct_out_b44000005_c0_s43_use_e0_exclude_c0_s43 = ({{16{(($signed(direct_out_b44000005_c0_s31_use_e0_exclude_c0_s31) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s31_use_e0_exclude_c0_s31} << 16);
wire [31:0] direct_out_b44000005_c0_s44_use_e0_exclude_c0_s44 = ({{15{(($signed(direct_out_b44000005_c0_s42_use_e0_exclude_c0_s42) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s42_use_e0_exclude_c0_s42} | direct_out_b44000005_c0_s43_use_e0_exclude_c0_s43);
wire [31:0] direct_out_b44000005_c0_s46_use_e0_exclude_c0_s46;
wire [22:0] direct_out_b44000005_c0_s47_use_e0_exclude_c0_s47 = ({{1{(($signed(direct_out_b44000005_c0_s46_use_e0_exclude_c0_s46[21:0]) < 22'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s46_use_e0_exclude_c0_s46[21:0]} & 23'd4194048);
wire [31:0] direct_out_b44000005_c0_s49_use_e0_exclude_c0_s49;
wire [31:0] direct_out_b44000005_c0_s50_use_e0_exclude_c0_s50 = ({{9{(($signed(direct_out_b44000005_c0_s47_use_e0_exclude_c0_s47) < 23'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s47_use_e0_exclude_c0_s47} | direct_out_b44000005_c0_s49_use_e0_exclude_c0_s49);
wire [21:0] direct_out_b44000005_c0_s51_use_e0_exclude_c0_s51;
wire [4:0] direct_out_b44000005_c0_s52_use_e0_exclude_c0_s52 = ({{1{1'b0}}, direct_out_b44000005_c0_s51_use_e0_exclude_c0_s51[3:0]} & 5'd15);
wire [31:0] direct_out_b44000005_c0_s54_use_e0_exclude_c0_s54;
wire [18:0] direct_out_b44000005_c0_s55_use_e0_exclude_c0_s55 = ({{1{(($signed(direct_out_b44000005_c0_s54_use_e0_exclude_c0_s54[17:0]) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s54_use_e0_exclude_c0_s54[17:0]} & 19'd262128);
wire [31:0] direct_out_b44000005_c0_s57_use_e0_exclude_c0_s57;
wire [31:0] direct_out_b44000005_c0_s58_use_e0_exclude_c0_s58 = (direct_out_b44000005_c0_s57_use_e0_exclude_c0_s57 | {{27{(($signed(direct_out_b44000005_c0_s52_use_e0_exclude_c0_s52) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s52_use_e0_exclude_c0_s52});
wire [31:0] direct_out_b44000005_c0_s59_use_e0_exclude_c0_s59 = ({{13{(($signed(direct_out_b44000005_c0_s55_use_e0_exclude_c0_s55) < 19'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s55_use_e0_exclude_c0_s55} | direct_out_b44000005_c0_s58_use_e0_exclude_c0_s58);
wire [31:0] direct_out_b44000005_c0_s61_use_e0_exclude_c0_s61;
wire [28:0] direct_out_b44000005_c0_s62_use_e0_exclude_c0_s62 = ({{1{(($signed(direct_out_b44000005_c0_s61_use_e0_exclude_c0_s61[27:0]) < 28'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s61_use_e0_exclude_c0_s61[27:0]} & 29'd268419072);
wire [31:0] direct_out_b44000005_c0_s63_use_e0_exclude_c0_s63;
wire [14:0] direct_out_b44000005_c0_s65_use_e0_exclude_c0_s65;
wire [31:0] direct_out_b44000005_c0_s66_use_e0_exclude_c0_s66 = (direct_out_b44000005_c0_s63_use_e0_exclude_c0_s63 | {{17{(($signed(direct_out_b44000005_c0_s65_use_e0_exclude_c0_s65) < 15'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s65_use_e0_exclude_c0_s65});
wire [31:0] direct_out_b44000005_c0_s67_use_e0_exclude_c0_s67 = ({{3{(($signed(direct_out_b44000005_c0_s62_use_e0_exclude_c0_s62) < 29'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s62_use_e0_exclude_c0_s62} | direct_out_b44000005_c0_s66_use_e0_exclude_c0_s66);
wire [31:0] direct_out_b44000005_c0_s68_use_e0_exclude_c0_s68;
wire [31:0] direct_out_b44000005_c0_s69_use_e0_exclude_c0_s69;
wire [31:0] direct_out_b44000005_c0_s70_use_e0_exclude_c0_s70;
wire [31:0] direct_out_b44000005_c0_s72_use_e0_exclude_c0_s72 = {direct_out_b44000005_c0_s70_use_e0_exclude_c0_s70[7:0], direct_out_b44000005_c0_s70_use_e0_exclude_c0_s70[15:8], direct_out_b44000005_c0_s70_use_e0_exclude_c0_s70[23:16], direct_out_b44000005_c0_s70_use_e0_exclude_c0_s70[31:24]};
wire [31:0] direct_out_b44000005_c0_s73_use_e0_exclude_c0_s73 = {direct_out_b44000005_c0_s69_use_e0_exclude_c0_s69[7:0], direct_out_b44000005_c0_s69_use_e0_exclude_c0_s69[15:8], direct_out_b44000005_c0_s69_use_e0_exclude_c0_s69[23:16], direct_out_b44000005_c0_s69_use_e0_exclude_c0_s69[31:24]};
wire [31:0] direct_out_b44000005_c0_s74_use_e0_exclude_c0_s74 = {direct_out_b44000005_c0_s68_use_e0_exclude_c0_s68[7:0], direct_out_b44000005_c0_s68_use_e0_exclude_c0_s68[15:8], direct_out_b44000005_c0_s68_use_e0_exclude_c0_s68[23:16], direct_out_b44000005_c0_s68_use_e0_exclude_c0_s68[31:24]};
wire [5:0] direct_out_b44000005_c0_s75_use_e0_exclude_c0_s75;
wire [31:0] phi_resize_b5_r4108_to_b1_e0_use_e0 = {{26{(($signed(direct_out_b44000005_c0_s75_use_e0_exclude_c0_s75) < 6'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000005_c0_s75_use_e0_exclude_c0_s75};
wire blk44000000_r0_take_0 = (blk44000000_r0_c1_active & blk44000000_c1_branch_use_e1);
wire blk44000000_r0_take_1 = (blk44000000_r0_c1_active & (!blk44000000_c1_branch_use_e1));
wire blk44000004_r0_take_0 = (blk44000004_r0_c18_commit & blk44000004_c18_branch_use_e18);
wire blk44000004_r0_take_1 = (blk44000004_r0_c18_commit & (!blk44000004_c18_branch_use_e18));
wire service_reissue = (control_pin_launch_level & scalar_entry_available);
wire blk44000000_r0_reset = (blk44000000_r0_take_0 | blk44000000_r0_take_1);
wire blk44000004_r0_reset = (blk44000000_r0_take_0 | (blk44000004_r0_take_0 | blk44000004_r0_take_1));
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_write = ((blk44000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | stream_capture_b0_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b4_c0_p1_take_r0;
wire stream_capture_b4_c0_p1_ready_r0 = (stream_capture_b4_c0_p1_full_r0 | stream_capture_b4_c0_p1_take_r0);
wire stream_capture_b4_c0_p1_write = ((blk44000004_r0_c0_commit & (!(stream_capture_b4_c0_p1_full_r0 | stream_capture_b4_c0_p1_take_r0))) | stream_capture_b4_c0_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire [31:0] stream_payload_b1_c0_p2_r0_f0;
wire [31:0] stream_payload_b1_c0_p2_r0_f1;
wire [31:0] stream_payload_b1_c0_p2_r0_f2;
wire [31:0] stream_payload_b1_c0_p2_r0_f3;
wire [31:0] stream_payload_b1_c0_p2_r0_f4;
wire [31:0] stream_payload_b1_c0_p2_r0_f5;
wire [31:0] stream_payload_b1_c0_p2_r0_f6;
wire [31:0] stream_payload_b1_c0_p2_r0_f7;
wire [31:0] stream_payload_b1_c0_p2_r0_f8;
wire [31:0] stream_payload_b1_c0_p2_r0_f9;
wire [31:0] stream_payload_b4_c18_p2_r0_f1;
wire [31:0] stream_payload_b4_c18_p2_r0_f2;
wire [31:0] stream_payload_b4_c18_p2_r0_f3;
wire [31:0] stream_payload_b4_c18_p2_r0_f4;
wire [31:0] stream_payload_b4_c18_p2_r0_f5;
wire [31:0] stream_payload_b4_c18_p2_r0_f6;
wire [31:0] stream_payload_b4_c18_p2_r0_f7;
wire [31:0] stream_payload_b4_c18_p2_r0_f9;
wire [31:0] stream_enqueue_p2_field0 = (blk44000004_r0_c18_commit ? 32'd3 : stream_payload_b1_c0_p2_r0_f0);
wire [31:0] stream_enqueue_p2_field1 = (blk44000004_r0_c18_commit ? stream_payload_b4_c18_p2_r0_f1 : stream_payload_b1_c0_p2_r0_f1);
wire [31:0] stream_enqueue_p2_field2 = (blk44000004_r0_c18_commit ? stream_payload_b4_c18_p2_r0_f2 : stream_payload_b1_c0_p2_r0_f2);
wire [31:0] stream_enqueue_p2_field3 = (blk44000004_r0_c18_commit ? stream_payload_b4_c18_p2_r0_f3 : stream_payload_b1_c0_p2_r0_f3);
wire [31:0] stream_enqueue_p2_field4 = (blk44000004_r0_c18_commit ? stream_payload_b4_c18_p2_r0_f4 : stream_payload_b1_c0_p2_r0_f4);
wire [31:0] stream_enqueue_p2_field5 = (blk44000004_r0_c18_commit ? stream_payload_b4_c18_p2_r0_f5 : stream_payload_b1_c0_p2_r0_f5);
wire [31:0] stream_enqueue_p2_field6 = (blk44000004_r0_c18_commit ? stream_payload_b4_c18_p2_r0_f6 : stream_payload_b1_c0_p2_r0_f6);
wire [31:0] stream_enqueue_p2_field7 = (blk44000004_r0_c18_commit ? stream_payload_b4_c18_p2_r0_f7 : stream_payload_b1_c0_p2_r0_f7);
wire [31:0] stream_enqueue_p2_field8 = (blk44000004_r0_c18_commit ? direct_out_b44000004_c18_s13_use_e18_exclude_c18_s13 : stream_payload_b1_c0_p2_r0_f8);
wire [31:0] stream_enqueue_p2_field9 = (blk44000004_r0_c18_commit ? stream_payload_b4_c18_p2_r0_f9 : stream_payload_b1_c0_p2_r0_f9);
wire endpoint2_quota = (blk44000001_r0_live | blk44000004_r0_c18_active);
wire endpoint2_enqueue = (blk44000001_r0_c0_commit | blk44000004_r0_c18_commit);
wire capture_b4_c0_s0_enable_source_issue = blk44000004_commit[0];
wire capture_b4_c0_s2_enable_source_issue = blk44000004_commit[0];
wire capture_b4_c0_s6_enable_source_issue = blk44000004_commit[0];
wire capture_b4_c1_s6_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s7_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s8_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s9_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s67_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s72_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s77_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s82_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s87_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s92_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s97_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c1_s98_enable_source_issue = blk44000004_commit[1];
wire capture_b4_c2_s8_enable_source_issue = blk44000004_commit[2];
wire capture_b4_c2_s9_enable_source_issue = blk44000004_commit[2];
wire capture_b4_c3_s6_enable_source_issue = blk44000004_commit[3];
wire capture_b4_c3_s7_enable_source_issue = blk44000004_commit[3];
wire capture_b4_c3_s8_enable_source_issue = blk44000004_commit[3];
wire capture_b4_c3_s9_enable_source_issue = blk44000004_commit[3];
wire capture_b4_c4_s8_enable_source_issue = blk44000004_commit[4];
wire capture_b4_c4_s9_enable_source_issue = blk44000004_commit[4];
wire capture_b4_c5_s6_enable_source_issue = blk44000004_commit[5];
wire capture_b4_c5_s7_enable_source_issue = blk44000004_commit[5];
wire capture_b4_c5_s8_enable_source_issue = blk44000004_commit[5];
wire capture_b4_c5_s9_enable_source_issue = blk44000004_commit[5];
wire capture_b4_c6_s8_enable_source_issue = blk44000004_commit[6];
wire capture_b4_c6_s9_enable_source_issue = blk44000004_commit[6];
wire capture_b4_c7_s6_enable_source_issue = blk44000004_commit[7];
wire capture_b4_c7_s7_enable_source_issue = blk44000004_commit[7];
wire capture_b4_c7_s8_enable_source_issue = blk44000004_commit[7];
wire capture_b4_c7_s9_enable_source_issue = blk44000004_commit[7];
wire capture_b4_c8_s8_enable_source_issue = blk44000004_commit[8];
wire capture_b4_c8_s9_enable_source_issue = blk44000004_commit[8];
wire capture_b4_c9_s6_enable_source_issue = blk44000004_commit[9];
wire capture_b4_c9_s7_enable_source_issue = blk44000004_commit[9];
wire capture_b4_c9_s8_enable_source_issue = blk44000004_commit[9];
wire capture_b4_c9_s9_enable_source_issue = blk44000004_commit[9];
wire capture_b4_c10_s17_enable_source_issue = blk44000004_commit[10];
wire capture_b4_c10_s18_enable_source_issue = blk44000004_commit[10];
wire capture_b4_c10_s19_enable_source_issue = blk44000004_commit[10];
wire capture_b4_c10_s20_enable_source_issue = blk44000004_commit[10];
wire capture_b4_c10_s21_enable_source_issue = blk44000004_commit[10];
wire capture_b4_c10_s23_enable_source_issue = blk44000004_commit[10];
wire capture_b4_c10_s25_enable_source_issue = blk44000004_commit[10];
wire capture_b4_c10_s26_enable_source_issue = blk44000004_commit[10];
wire capture_b4_c11_s4_enable_source_issue = blk44000004_commit[11];
wire capture_b4_c11_s18_enable_source_issue = blk44000004_commit[11];
wire capture_b4_c11_s37_enable_source_issue = blk44000004_commit[11];
wire capture_b4_c11_s50_enable_source_issue = blk44000004_commit[11];
wire capture_b4_c11_s59_enable_source_issue = blk44000004_commit[11];
wire capture_b4_c11_s68_enable_source_issue = blk44000004_commit[11];
wire capture_b4_c11_s77_enable_source_issue = blk44000004_commit[11];
wire capture_b4_c11_s86_enable_source_issue = blk44000004_commit[11];
wire capture_b4_c11_s97_enable_source_issue = blk44000004_commit[11];
wire capture_b4_c11_s98_enable_source_issue = blk44000004_commit[11];
wire capture_b4_c12_s2_enable_source_issue = blk44000004_commit[12];
wire capture_b4_c12_s8_enable_source_issue = blk44000004_commit[12];
wire capture_b4_c12_s9_enable_source_issue = blk44000004_commit[12];
wire capture_b4_c12_s10_enable_source_issue = blk44000004_commit[12];
wire capture_b4_c13_s8_enable_source_issue = blk44000004_commit[13];
wire capture_b4_c13_s12_enable_source_issue = blk44000004_commit[13];
wire capture_b4_c13_s13_enable_source_issue = blk44000004_commit[13];
wire capture_b4_c13_s16_enable_source_issue = blk44000004_commit[13];
wire capture_b4_c14_s7_enable_source_issue = blk44000004_commit[14];
wire capture_b4_c14_s11_enable_source_issue = blk44000004_commit[14];
wire capture_b4_c14_s12_enable_source_issue = blk44000004_commit[14];
wire capture_b4_c14_s15_enable_source_issue = blk44000004_commit[14];
wire capture_b4_c15_s11_enable_source_issue = blk44000004_commit[15];
wire capture_b4_c15_s12_enable_source_issue = blk44000004_commit[15];
wire capture_b4_c15_s15_enable_source_issue = blk44000004_commit[15];
wire capture_b4_c16_s11_enable_source_issue = blk44000004_commit[16];
wire capture_b4_c16_s12_enable_source_issue = blk44000004_commit[16];
wire capture_b4_c16_s15_enable_source_issue = blk44000004_commit[16];
wire capture_b4_c17_s15_enable_source_issue = blk44000004_commit[17];
wire [31:0] blk44000000_write_1_0_4096_data = stream_pin_endpoint0_ingress0[31:0];
wire [31:0] blk44000000_write_1_0_4146_data = stream_pin_endpoint0_ingress1[31:0];
wire [31:0] blk44000000_write_1_0_4147_data = stream_pin_endpoint0_ingress2[31:0];
wire [31:0] blk44000000_write_1_0_4148_data = stream_pin_endpoint0_ingress3[31:0];
wire [31:0] blk44000000_write_1_0_4149_data = stream_pin_endpoint0_ingress4[31:0];
wire [31:0] blk44000000_write_1_0_4150_data = stream_pin_endpoint0_ingress5[31:0];
wire [31:0] blk44000000_write_1_0_4151_data = stream_pin_endpoint0_ingress6[31:0];
wire [31:0] blk44000000_write_1_0_4152_data = stream_pin_endpoint0_ingress7[31:0];
wire [31:0] blk44000000_write_1_0_4153_data = stream_pin_endpoint0_ingress8[31:0];
wire [31:0] blk44000000_write_1_0_4154_data = stream_pin_endpoint0_ingress9[31:0];
wire [17:0] blk44000004_write_1_0_4178_data = stream_pin_endpoint1_ingress0[17:0];
wire [17:0] blk44000004_write_1_0_4155_data = stream_pin_endpoint1_ingress1[17:0];
wire [17:0] blk44000004_write_1_0_4156_data = stream_pin_endpoint1_ingress2[17:0];
wire [17:0] blk44000004_write_1_0_4157_data = stream_pin_endpoint1_ingress3[17:0];
wire [17:0] blk44000004_write_1_0_4158_data = stream_pin_endpoint1_ingress4[17:0];
wire [17:0] blk44000004_write_1_0_4159_data = stream_pin_endpoint1_ingress5[17:0];
wire [17:0] blk44000004_write_1_0_4160_data = stream_pin_endpoint1_ingress6[17:0];
wire [17:0] blk44000004_write_1_0_4161_data = stream_pin_endpoint1_ingress7[17:0];
wire [17:0] blk44000004_write_1_0_4162_data = stream_pin_endpoint1_ingress8[17:0];
wire [17:0] blk44000004_write_1_0_4163_data = stream_pin_endpoint1_ingress9[17:0];
wire [17:0] blk44000004_write_1_0_4164_data = stream_pin_endpoint1_ingress10[17:0];
wire [17:0] blk44000004_write_1_0_4165_data = stream_pin_endpoint1_ingress11[17:0];
wire [17:0] blk44000004_write_1_0_4166_data = stream_pin_endpoint1_ingress12[17:0];
wire [17:0] blk44000004_write_1_0_4167_data = stream_pin_endpoint1_ingress13[17:0];
wire [17:0] blk44000004_write_1_0_4168_data = stream_pin_endpoint1_ingress14[17:0];
wire [17:0] blk44000004_write_1_0_4169_data = stream_pin_endpoint1_ingress15[17:0];
wire [17:0] blk44000004_write_1_0_4170_data = stream_pin_endpoint1_ingress16[17:0];
wire [17:0] blk44000004_write_1_0_4171_data = stream_pin_endpoint1_ingress17[17:0];
wire [17:0] blk44000004_write_1_0_4172_data = stream_pin_endpoint1_ingress18[17:0];
wire [17:0] blk44000004_write_1_0_4173_data = stream_pin_endpoint1_ingress19[17:0];
wire [17:0] blk44000004_write_1_0_4174_data = stream_pin_endpoint1_ingress20[17:0];
wire [17:0] blk44000004_write_1_0_4175_data = stream_pin_endpoint1_ingress21[17:0];
wire [17:0] blk44000004_write_1_0_4176_data = stream_pin_endpoint1_ingress22[17:0];
wire [17:0] blk44000004_write_1_0_4177_data = stream_pin_endpoint1_ingress23[17:0];
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_p1_arm0;
wire fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive = (blk44000004_r0_live & blk44000004_r0_c11_active);
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_p0_arm0;
wire [2:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_p1_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm1;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm2;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm3;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm4;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm5;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm6;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm7;
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en1 = (blk44000004_r0_live & blk44000004_r0_c12_active);
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en2 = (blk44000004_r0_live & blk44000004_r0_c13_active);
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en3 = (blk44000004_r0_live & blk44000004_r0_c14_active);
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en4 = (blk44000004_r0_live & blk44000004_r0_c15_active);
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en5 = (blk44000004_r0_live & blk44000004_r0_c16_active);
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en6 = (blk44000004_r0_live & blk44000004_r0_c17_active);
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en7 = (blk44000004_r0_live & blk44000004_r0_c18_active);
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 = (|{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en1, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en3, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en5, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en7});
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 = (|{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en2, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en3, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en6, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en7});
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc2_2 = (|{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en4, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en5, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en6, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_en7});
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm3 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm1 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm0);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm4 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm3 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm2);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm5 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm5 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm4);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm6 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm7 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm6);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm7 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm4 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm3);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm8 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm6 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm5);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm9 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc2_2 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm8 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm7);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_a_drive = (((((((((blk44000004_r0_live & blk44000004_r0_c11_active) | (blk44000004_r0_live & blk44000004_r0_c12_active)) | (blk44000004_r0_live & blk44000004_r0_c13_active)) | (blk44000004_r0_live & blk44000004_r0_c14_active)) | (blk44000004_r0_live & blk44000004_r0_c15_active)) | (blk44000004_r0_live & blk44000004_r0_c16_active)) | (blk44000004_r0_live & blk44000004_r0_c17_active)) | (blk44000004_r0_live & blk44000004_r0_c18_active)) ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_bm9 : 18'd0);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm0 = {((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm1;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm2;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm3;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm4;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm5;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm6;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm7;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm3 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm1 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm0);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm4 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm3 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm2);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm5 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm5 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm4);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm6 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm7 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm6);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm7 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm4 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm3);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm8 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm6 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm5);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm9 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc2_2 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm8 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm7);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_b_drive = (((((((((blk44000004_r0_live & blk44000004_r0_c11_active) | (blk44000004_r0_live & blk44000004_r0_c12_active)) | (blk44000004_r0_live & blk44000004_r0_c13_active)) | (blk44000004_r0_live & blk44000004_r0_c14_active)) | (blk44000004_r0_live & blk44000004_r0_c15_active)) | (blk44000004_r0_live & blk44000004_r0_c16_active)) | (blk44000004_r0_live & blk44000004_r0_c17_active)) | (blk44000004_r0_live & blk44000004_r0_c18_active)) ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_bm9 : 4'd0);
wire fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_ce_drive = ((((blk44000004_r0_live & blk44000004_r0_c11_active) | (blk44000004_r0_live & blk44000004_r0_c12_active)) | ((blk44000004_r0_live & blk44000004_r0_c13_active) | (blk44000004_r0_live & blk44000004_r0_c14_active))) | (((blk44000004_r0_live & blk44000004_r0_c15_active) | (blk44000004_r0_live & blk44000004_r0_c16_active)) | ((blk44000004_r0_live & blk44000004_r0_c17_active) | (blk44000004_r0_live & blk44000004_r0_c18_commit))));
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm1;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm2;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm3;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm4;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm5;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm6;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm7;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm3 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm1 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm0);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm4 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm3 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm2);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm5 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm5 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm4);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm6 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm7 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm6);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm7 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm4 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm3);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm8 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm6 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm5);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm9 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc2_2 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm8 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm7);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_a_drive = (((((((((blk44000004_r0_live & blk44000004_r0_c11_active) | (blk44000004_r0_live & blk44000004_r0_c12_active)) | (blk44000004_r0_live & blk44000004_r0_c13_active)) | (blk44000004_r0_live & blk44000004_r0_c14_active)) | (blk44000004_r0_live & blk44000004_r0_c15_active)) | (blk44000004_r0_live & blk44000004_r0_c16_active)) | (blk44000004_r0_live & blk44000004_r0_c17_active)) | (blk44000004_r0_live & blk44000004_r0_c18_active)) ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_bm9 : 18'd0);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm0 = {((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm1;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm2;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm3;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm4;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm5;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm6;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm7;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm3 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm1 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm0);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm4 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm3 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm2);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm5 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm5 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm4);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm6 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm7 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm6);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm7 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm4 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm3);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm8 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm6 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm5);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm9 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc2_2 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm8 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm7);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_b_drive = (((((((((blk44000004_r0_live & blk44000004_r0_c11_active) | (blk44000004_r0_live & blk44000004_r0_c12_active)) | (blk44000004_r0_live & blk44000004_r0_c13_active)) | (blk44000004_r0_live & blk44000004_r0_c14_active)) | (blk44000004_r0_live & blk44000004_r0_c15_active)) | (blk44000004_r0_live & blk44000004_r0_c16_active)) | (blk44000004_r0_live & blk44000004_r0_c17_active)) | (blk44000004_r0_live & blk44000004_r0_c18_active)) ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_bm9 : 4'd0);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm0;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm1;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm2;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm3;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm4;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm5;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm6;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm7;
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm3 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm1 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm0);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm4 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm3 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm2);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm5 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm5 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm4);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm6 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm7 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm6);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm7 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm4 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm3);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm8 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm6 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm5);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm9 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc2_2 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm8 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm7);
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_a_drive = (((((((((blk44000004_r0_live & blk44000004_r0_c11_active) | (blk44000004_r0_live & blk44000004_r0_c12_active)) | (blk44000004_r0_live & blk44000004_r0_c13_active)) | (blk44000004_r0_live & blk44000004_r0_c14_active)) | (blk44000004_r0_live & blk44000004_r0_c15_active)) | (blk44000004_r0_live & blk44000004_r0_c16_active)) | (blk44000004_r0_live & blk44000004_r0_c17_active)) | (blk44000004_r0_live & blk44000004_r0_c18_active)) ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_bm9 : 18'd0);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm0 = {((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4} >> 32'd0) & 1'b1) != 1'b0)};
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm1;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm2;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm3;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm4;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm5;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm6;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm7;
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm3 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm1 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm0);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm4 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm3 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm2);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm5 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm5 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm4);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm6 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc0_0 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm7 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm6);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm7 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm4 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm3);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm8 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc1_1 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm6 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm5);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm9 = (fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_enc2_2 ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm8 : fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm7);
wire [3:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_b_drive = (((((((((blk44000004_r0_live & blk44000004_r0_c11_active) | (blk44000004_r0_live & blk44000004_r0_c12_active)) | (blk44000004_r0_live & blk44000004_r0_c13_active)) | (blk44000004_r0_live & blk44000004_r0_c14_active)) | (blk44000004_r0_live & blk44000004_r0_c15_active)) | (blk44000004_r0_live & blk44000004_r0_c16_active)) | (blk44000004_r0_live & blk44000004_r0_c17_active)) | (blk44000004_r0_live & blk44000004_r0_c18_active)) ? fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_bm9 : 4'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [31:0] arch_r4096;
initial arch_r4096 = 0;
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
reg [2:0] arch_r4134;
initial arch_r4134 = 0;
reg [31:0] arch_r4135;
initial arch_r4135 = 0;
reg arch_r4136;
initial arch_r4136 = 0;
reg [5:0] arch_r4137;
initial arch_r4137 = 0;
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
reg [31:0] arch_r4154;
initial arch_r4154 = 0;
reg [17:0] arch_r4155;
initial arch_r4155 = 0;
reg [17:0] arch_r4156;
initial arch_r4156 = 0;
reg [17:0] arch_r4157;
initial arch_r4157 = 0;
reg [17:0] arch_r4158;
initial arch_r4158 = 0;
reg [17:0] arch_r4159;
initial arch_r4159 = 0;
reg [17:0] arch_r4160;
initial arch_r4160 = 0;
reg [17:0] arch_r4161;
initial arch_r4161 = 0;
reg [17:0] arch_r4162;
initial arch_r4162 = 0;
reg [17:0] arch_r4163;
initial arch_r4163 = 0;
reg [17:0] arch_r4164;
initial arch_r4164 = 0;
reg [17:0] arch_r4165;
initial arch_r4165 = 0;
reg [17:0] arch_r4166;
initial arch_r4166 = 0;
reg [17:0] arch_r4167;
initial arch_r4167 = 0;
reg [17:0] arch_r4168;
initial arch_r4168 = 0;
reg [17:0] arch_r4169;
initial arch_r4169 = 0;
reg [17:0] arch_r4170;
initial arch_r4170 = 0;
reg [17:0] arch_r4171;
initial arch_r4171 = 0;
reg [17:0] arch_r4172;
initial arch_r4172 = 0;
reg [17:0] arch_r4173;
initial arch_r4173 = 0;
reg [17:0] arch_r4174;
initial arch_r4174 = 0;
reg [17:0] arch_r4175;
initial arch_r4175 = 0;
reg [17:0] arch_r4176;
initial arch_r4176 = 0;
reg [17:0] arch_r4177;
initial arch_r4177 = 0;
reg [17:0] arch_r4178;
initial arch_r4178 = 0;

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[0]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[1]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[2]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[3]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[4]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[5]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[6]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[7]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[8]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[9]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[10]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[11]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[12]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[13]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[14]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[15]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[16]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[17]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[18]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk44000005_r0_live),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[19]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk44000005_r0_live),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[20]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk44000005_r0_live),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[21]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk44000005_r0_live),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[22]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk44000005_r0_live),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_y)
);

// FU c0.int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41[23]
wire [17:0] fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk44000005_r0_live),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_p0_arm0),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_y)
);

// FU c0.int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41[0]
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y)
);

// FU c0.int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41[1]
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y)
);

// FU c0.int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41[2]
wire [17:0] fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(18),
    .SHIFT_W(5),
    .OUT_WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(4),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_ce_drive),
    .sel(2'd2),
    .a(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_a_drive),
    .shamt({1'b0, 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_b_drive) >> 3), 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_b_drive) >> 2), 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_b_drive) >> 1), 1'($unsigned(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_b_drive) >> 0)}),
    .y(fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y)
);

// Producer-qualified local completion-value registers
reg lreg_b44000004_c0_s0_0;
reg lreg_b44000004_c0_s2_2;
reg [31:0] lreg_b44000004_c0_s6_6;
reg [17:0] lreg_b44000004_c1_s6_6;
reg [17:0] lreg_b44000004_c1_s7_7;
reg lreg_b44000004_c1_s8_8;
reg lreg_b44000004_c1_s9_9;
reg [31:0] lreg_b44000004_c1_s67_67;
reg [31:0] lreg_b44000004_c1_s72_72;
reg [31:0] lreg_b44000004_c1_s77_77;
reg [31:0] lreg_b44000004_c1_s82_82;
reg [31:0] lreg_b44000004_c1_s87_87;
reg [31:0] lreg_b44000004_c1_s92_92;
reg [31:0] lreg_b44000004_c1_s97_97;
reg [31:0] lreg_b44000004_c1_s98_98;
reg [17:0] lreg_b44000004_c2_s8_8;
reg [17:0] lreg_b44000004_c2_s9_9;
reg [17:0] lreg_b44000004_c3_s6_6;
reg [17:0] lreg_b44000004_c3_s7_7;
reg lreg_b44000004_c3_s8_8;
reg lreg_b44000004_c3_s9_9;
reg [17:0] lreg_b44000004_c4_s8_8;
reg [17:0] lreg_b44000004_c4_s9_9;
reg [17:0] lreg_b44000004_c5_s6_6;
reg [17:0] lreg_b44000004_c5_s7_7;
reg lreg_b44000004_c5_s8_8;
reg lreg_b44000004_c5_s9_9;
reg [17:0] lreg_b44000004_c6_s8_8;
reg [17:0] lreg_b44000004_c6_s9_9;
reg [17:0] lreg_b44000004_c7_s6_6;
reg [17:0] lreg_b44000004_c7_s7_7;
reg lreg_b44000004_c7_s8_8;
reg lreg_b44000004_c7_s9_9;
reg [17:0] lreg_b44000004_c8_s8_8;
reg [17:0] lreg_b44000004_c8_s9_9;
reg [17:0] lreg_b44000004_c9_s6_6;
reg [17:0] lreg_b44000004_c9_s7_7;
reg lreg_b44000004_c9_s8_8;
reg lreg_b44000004_c9_s9_9;
reg [2:0] lreg_b44000004_c10_s17_17;
reg lreg_b44000004_c10_s18_18;
reg lreg_b44000004_c10_s19_19;
reg lreg_b44000004_c10_s20_20;
reg lreg_b44000004_c10_s21_21;
reg lreg_b44000004_c10_s23_23;
reg [2:0] lreg_b44000004_c10_s25_25;
reg [26:0] lreg_b44000004_c10_s26_26;
reg [3:0] lreg_b44000004_c11_s4_4;
reg [31:0] lreg_b44000004_c11_s18_18;
reg [31:0] lreg_b44000004_c11_s37_37;
reg [31:0] lreg_b44000004_c11_s50_50;
reg [31:0] lreg_b44000004_c11_s59_59;
reg [31:0] lreg_b44000004_c11_s68_68;
reg [31:0] lreg_b44000004_c11_s77_77;
reg [31:0] lreg_b44000004_c11_s86_86;
reg [31:0] lreg_b44000004_c11_s97_97;
reg [31:0] lreg_b44000004_c11_s98_98;
reg [2:0] lreg_b44000004_c12_s2_2;
// Packed logical bits, high-to-low:
//   [19:0]
reg [19:0] lreg_b44000004_c12_s8_8;
reg [31:0] lreg_b44000004_c12_s9_9;
reg [31:0] lreg_b44000004_c12_s10_10;
reg [7:0] lreg_b44000004_c13_s8_8;
reg [31:0] lreg_b44000004_c13_s12_12;
reg [31:0] lreg_b44000004_c13_s13_13;
reg [31:0] lreg_b44000004_c13_s16_16;
reg [3:0] lreg_b44000004_c14_s7_7;
reg [31:0] lreg_b44000004_c14_s11_11;
reg [31:0] lreg_b44000004_c14_s12_12;
reg [31:0] lreg_b44000004_c14_s15_15;
reg [8:0] lreg_b44000004_c15_s11_11;
reg [31:0] lreg_b44000004_c15_s12_12;
reg [31:0] lreg_b44000004_c15_s15_15;
reg [4:0] lreg_b44000004_c16_s11_11;
reg [31:0] lreg_b44000004_c16_s12_12;
reg [31:0] lreg_b44000004_c16_s15_15;
reg [31:0] lreg_b44000004_c17_s15_15;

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
assign stream_pin_endpoint1_field8 = stream_pin_endpoint1_ingress8;
assign stream_pin_endpoint1_field9 = stream_pin_endpoint1_ingress9;
assign stream_pin_endpoint1_field10 = stream_pin_endpoint1_ingress10;
assign stream_pin_endpoint1_field11 = stream_pin_endpoint1_ingress11;
assign stream_pin_endpoint1_field12 = stream_pin_endpoint1_ingress12;
assign stream_pin_endpoint1_field13 = stream_pin_endpoint1_ingress13;
assign stream_pin_endpoint1_field14 = stream_pin_endpoint1_ingress14;
assign stream_pin_endpoint1_field15 = stream_pin_endpoint1_ingress15;
assign stream_pin_endpoint1_field16 = stream_pin_endpoint1_ingress16;
assign stream_pin_endpoint1_field17 = stream_pin_endpoint1_ingress17;
assign stream_pin_endpoint1_field18 = stream_pin_endpoint1_ingress18;
assign stream_pin_endpoint1_field19 = stream_pin_endpoint1_ingress19;
assign stream_pin_endpoint1_field20 = stream_pin_endpoint1_ingress20;
assign stream_pin_endpoint1_field21 = stream_pin_endpoint1_ingress21;
assign stream_pin_endpoint1_field22 = stream_pin_endpoint1_ingress22;
assign stream_pin_endpoint1_field23 = stream_pin_endpoint1_ingress23;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = endpoint2_quota;
assign stream_pin_endpoint2_enqueue = endpoint2_enqueue;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = stream_enqueue_p2_field0;
assign stream_pin_endpoint2_field1 = stream_enqueue_p2_field1;
assign stream_pin_endpoint2_field2 = stream_enqueue_p2_field2;
assign stream_pin_endpoint2_field3 = stream_enqueue_p2_field3;
assign stream_pin_endpoint2_field4 = stream_enqueue_p2_field4;
assign stream_pin_endpoint2_field5 = stream_enqueue_p2_field5;
assign stream_pin_endpoint2_field6 = stream_enqueue_p2_field6;
assign stream_pin_endpoint2_field7 = stream_enqueue_p2_field7;
assign stream_pin_endpoint2_field8 = stream_enqueue_p2_field8;
assign stream_pin_endpoint2_field9 = stream_enqueue_p2_field9;
assign blk44000000_r0_live = (blk44000000_r0_token_q | service_reissue);
assign blk44000000_r0_c0_commit = (blk44000000_r0_c0_active & stream_capture_b0_c0_p0_ready_r0);
wire blk44000000_r0_step = (blk44000000_r0_live & ((!blk44000000_r0_c0_active) | stream_capture_b0_c0_p0_ready_r0));
assign blk44000000_c1_branch_use_e1 = ($unsigned(arch_r4096) == $unsigned(32'd5));
assign blk44000004_r0_c0_commit = (blk44000004_r0_c0_active & stream_capture_b4_c0_p1_ready_r0);
wire blk44000004_r0_step = ((blk44000004_r0_live & ((!blk44000004_r0_c0_active) | stream_capture_b4_c0_p1_ready_r0)) & ((!blk44000004_r0_c18_active) | stream_pin_endpoint2_available));
assign direct_out_b44000004_c0_s0_use_e0_exclude_c0_s0 = ($unsigned(arch_r4146) == $unsigned(32'd1));
assign direct_out_b44000004_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(arch_r4146) == $unsigned(32'd2));
wire direct_out_b44000004_c1_s0_use_e1_exclude_c1_s0 = ($signed({{14{arch_r4178[17]}}, arch_r4178}) < $signed({{14{arch_r4155[17]}}, arch_r4155}));
wire direct_out_b44000004_c1_s1_use_e1_exclude_c1_s1 = ($signed({{14{arch_r4155[17]}}, arch_r4155}) < $signed({{14{arch_r4178[17]}}, arch_r4178}));
wire [17:0] direct_out_b44000004_c1_s2_use_e1_exclude_c1_s2 = (direct_out_b44000004_c1_s0_use_e1_exclude_c1_s0 ? arch_r4155 : arch_r4178);
wire [17:0] direct_out_b44000004_c1_s3_use_e1_exclude_c1_s3 = (direct_out_b44000004_c1_s1_use_e1_exclude_c1_s1 ? arch_r4155 : arch_r4178);
wire direct_out_b44000004_c1_s4_use_e1_exclude_c1_s4 = ($signed({{14{(($signed(direct_out_b44000004_c1_s2_use_e1_exclude_c1_s2) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s2_use_e1_exclude_c1_s2}) < $signed({{14{arch_r4156[17]}}, arch_r4156}));
wire direct_out_b44000004_c1_s5_use_e1_exclude_c1_s5 = ($signed({{14{arch_r4156[17]}}, arch_r4156}) < $signed({{14{(($signed(direct_out_b44000004_c1_s3_use_e1_exclude_c1_s3) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s3_use_e1_exclude_c1_s3}));
wire [17:0] direct_out_b44000004_c1_s6_use_e1_exclude_c1_s6 = (direct_out_b44000004_c1_s4_use_e1_exclude_c1_s4 ? arch_r4156 : direct_out_b44000004_c1_s2_use_e1_exclude_c1_s2);
wire [17:0] direct_out_b44000004_c1_s7_use_e1_exclude_c1_s7 = (direct_out_b44000004_c1_s5_use_e1_exclude_c1_s5 ? arch_r4156 : direct_out_b44000004_c1_s3_use_e1_exclude_c1_s3);
wire direct_out_b44000004_c1_s8_use_e1_exclude_c1_s8 = ($signed({{14{(($signed(direct_out_b44000004_c1_s6_use_e1_exclude_c1_s6) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s6_use_e1_exclude_c1_s6}) < $signed({{14{arch_r4157[17]}}, arch_r4157}));
wire direct_out_b44000004_c1_s9_use_e1_exclude_c1_s9 = ($signed({{14{arch_r4157[17]}}, arch_r4157}) < $signed({{14{(($signed(direct_out_b44000004_c1_s7_use_e1_exclude_c1_s7) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c1_s7_use_e1_exclude_c1_s7}));
wire direct_out_b44000004_c1_s10_use_e1_exclude_c1_s10 = ($signed(32'd4294934528) < $signed({{14{arch_r4169[17]}}, arch_r4169}));
wire direct_out_b44000004_c1_s11_use_e1_exclude_c1_s11 = ($signed(32'd4294934528) < $signed({{14{arch_r4168[17]}}, arch_r4168}));
wire direct_out_b44000004_c1_s12_use_e1_exclude_c1_s12 = ($signed(32'd4294934528) < $signed({{14{arch_r4167[17]}}, arch_r4167}));
wire direct_out_b44000004_c1_s13_use_e1_exclude_c1_s13 = ($signed(32'd4294934528) < $signed({{14{arch_r4166[17]}}, arch_r4166}));
wire direct_out_b44000004_c1_s14_use_e1_exclude_c1_s14 = ($signed(32'd4294934528) < $signed({{14{arch_r4165[17]}}, arch_r4165}));
wire direct_out_b44000004_c1_s15_use_e1_exclude_c1_s15 = ($signed(32'd4294934528) < $signed({{14{arch_r4164[17]}}, arch_r4164}));
wire direct_out_b44000004_c1_s16_use_e1_exclude_c1_s16 = ($signed(32'd4294934528) < $signed({{14{arch_r4163[17]}}, arch_r4163}));
wire direct_out_b44000004_c1_s17_use_e1_exclude_c1_s17 = ($signed(32'd4294934528) < $signed({{14{arch_r4162[17]}}, arch_r4162}));
wire direct_out_b44000004_c1_s18_use_e1_exclude_c1_s18 = ($signed(32'd4294934528) < $signed({{14{arch_r4161[17]}}, arch_r4161}));
wire direct_out_b44000004_c1_s19_use_e1_exclude_c1_s19 = ($signed(32'd4294934528) < $signed({{14{arch_r4160[17]}}, arch_r4160}));
wire direct_out_b44000004_c1_s20_use_e1_exclude_c1_s20 = ($signed(32'd4294934528) < $signed({{14{arch_r4159[17]}}, arch_r4159}));
wire direct_out_b44000004_c1_s21_use_e1_exclude_c1_s21 = ($signed(32'd4294934528) < $signed({{14{arch_r4158[17]}}, arch_r4158}));
wire direct_out_b44000004_c1_s22_use_e1_exclude_c1_s22 = ($signed(32'd4294934528) < $signed({{14{arch_r4157[17]}}, arch_r4157}));
wire direct_out_b44000004_c1_s23_use_e1_exclude_c1_s23 = ($signed(32'd4294934528) < $signed({{14{arch_r4156[17]}}, arch_r4156}));
wire direct_out_b44000004_c1_s24_use_e1_exclude_c1_s24 = ($signed(32'd4294934528) < $signed({{14{arch_r4155[17]}}, arch_r4155}));
wire direct_out_b44000004_c1_s25_use_e1_exclude_c1_s25 = ($signed(32'd4294934528) < $signed({{14{arch_r4178[17]}}, arch_r4178}));
assign direct_out_b44000004_c1_s26_use_e1_exclude_c1_s26 = (direct_out_b44000004_c1_s10_use_e1_exclude_c1_s10 ? arch_r4169 : 18'd229376);
assign direct_out_b44000004_c1_s27_use_e1_exclude_c1_s27 = (direct_out_b44000004_c1_s11_use_e1_exclude_c1_s11 ? arch_r4168 : 18'd229376);
assign direct_out_b44000004_c1_s28_use_e1_exclude_c1_s28 = (direct_out_b44000004_c1_s12_use_e1_exclude_c1_s12 ? arch_r4167 : 18'd229376);
assign direct_out_b44000004_c1_s29_use_e1_exclude_c1_s29 = (direct_out_b44000004_c1_s13_use_e1_exclude_c1_s13 ? arch_r4166 : 18'd229376);
assign direct_out_b44000004_c1_s30_use_e1_exclude_c1_s30 = (direct_out_b44000004_c1_s14_use_e1_exclude_c1_s14 ? arch_r4165 : 18'd229376);
assign direct_out_b44000004_c1_s31_use_e1_exclude_c1_s31 = (direct_out_b44000004_c1_s15_use_e1_exclude_c1_s15 ? arch_r4164 : 18'd229376);
assign direct_out_b44000004_c1_s32_use_e1_exclude_c1_s32 = (direct_out_b44000004_c1_s16_use_e1_exclude_c1_s16 ? arch_r4163 : 18'd229376);
assign direct_out_b44000004_c1_s33_use_e1_exclude_c1_s33 = (direct_out_b44000004_c1_s17_use_e1_exclude_c1_s17 ? arch_r4162 : 18'd229376);
assign direct_out_b44000004_c1_s34_use_e1_exclude_c1_s34 = (direct_out_b44000004_c1_s18_use_e1_exclude_c1_s18 ? arch_r4161 : 18'd229376);
assign direct_out_b44000004_c1_s35_use_e1_exclude_c1_s35 = (direct_out_b44000004_c1_s19_use_e1_exclude_c1_s19 ? arch_r4160 : 18'd229376);
assign direct_out_b44000004_c1_s36_use_e1_exclude_c1_s36 = (direct_out_b44000004_c1_s20_use_e1_exclude_c1_s20 ? arch_r4159 : 18'd229376);
assign direct_out_b44000004_c1_s37_use_e1_exclude_c1_s37 = (direct_out_b44000004_c1_s21_use_e1_exclude_c1_s21 ? arch_r4158 : 18'd229376);
assign direct_out_b44000004_c1_s38_use_e1_exclude_c1_s38 = (direct_out_b44000004_c1_s22_use_e1_exclude_c1_s22 ? arch_r4157 : 18'd229376);
assign direct_out_b44000004_c1_s39_use_e1_exclude_c1_s39 = (direct_out_b44000004_c1_s23_use_e1_exclude_c1_s23 ? arch_r4156 : 18'd229376);
assign direct_out_b44000004_c1_s40_use_e1_exclude_c1_s40 = (direct_out_b44000004_c1_s24_use_e1_exclude_c1_s24 ? arch_r4155 : 18'd229376);
assign direct_out_b44000004_c1_s41_use_e1_exclude_c1_s41 = (direct_out_b44000004_c1_s25_use_e1_exclude_c1_s25 ? arch_r4178 : 18'd229376);
wire [31:0] direct_out_b44000004_c1_s98_use_e1_exclude_c1_s98 = (lreg_b44000004_c0_s0_0 ? 32'd0 : direct_out_b44000004_c1_s62_use_e1_exclude_c1_s62);
wire [17:0] direct_out_b44000004_c2_s0_use_e2_exclude_c2_s0 = (lreg_b44000004_c1_s8_8 ? arch_r4157 : lreg_b44000004_c1_s6_6);
wire [17:0] direct_out_b44000004_c2_s1_use_e2_exclude_c2_s1 = (lreg_b44000004_c1_s9_9 ? arch_r4157 : lreg_b44000004_c1_s7_7);
wire direct_out_b44000004_c2_s2_use_e2_exclude_c2_s2 = ($signed({{14{(($signed(direct_out_b44000004_c2_s0_use_e2_exclude_c2_s0) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c2_s0_use_e2_exclude_c2_s0}) < $signed({{14{arch_r4158[17]}}, arch_r4158}));
wire direct_out_b44000004_c2_s3_use_e2_exclude_c2_s3 = ($signed({{14{arch_r4158[17]}}, arch_r4158}) < $signed({{14{(($signed(direct_out_b44000004_c2_s1_use_e2_exclude_c2_s1) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c2_s1_use_e2_exclude_c2_s1}));
wire [17:0] direct_out_b44000004_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b44000004_c2_s2_use_e2_exclude_c2_s2 ? arch_r4158 : direct_out_b44000004_c2_s0_use_e2_exclude_c2_s0);
wire [17:0] direct_out_b44000004_c2_s5_use_e2_exclude_c2_s5 = (direct_out_b44000004_c2_s3_use_e2_exclude_c2_s3 ? arch_r4158 : direct_out_b44000004_c2_s1_use_e2_exclude_c2_s1);
wire direct_out_b44000004_c2_s6_use_e2_exclude_c2_s6 = ($signed({{14{(($signed(direct_out_b44000004_c2_s4_use_e2_exclude_c2_s4) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c2_s4_use_e2_exclude_c2_s4}) < $signed({{14{arch_r4159[17]}}, arch_r4159}));
wire direct_out_b44000004_c2_s7_use_e2_exclude_c2_s7 = ($signed({{14{arch_r4159[17]}}, arch_r4159}) < $signed({{14{(($signed(direct_out_b44000004_c2_s5_use_e2_exclude_c2_s5) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c2_s5_use_e2_exclude_c2_s5}));
wire [17:0] direct_out_b44000004_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b44000004_c2_s6_use_e2_exclude_c2_s6 ? arch_r4159 : direct_out_b44000004_c2_s4_use_e2_exclude_c2_s4);
wire [17:0] direct_out_b44000004_c2_s9_use_e2_exclude_c2_s9 = (direct_out_b44000004_c2_s7_use_e2_exclude_c2_s7 ? arch_r4159 : direct_out_b44000004_c2_s5_use_e2_exclude_c2_s5);
wire direct_out_b44000004_c3_s0_use_e3_exclude_c3_s0 = ($signed({{14{lreg_b44000004_c2_s8_8[17]}}, lreg_b44000004_c2_s8_8}) < $signed({{14{arch_r4160[17]}}, arch_r4160}));
wire direct_out_b44000004_c3_s1_use_e3_exclude_c3_s1 = ($signed({{14{arch_r4160[17]}}, arch_r4160}) < $signed({{14{lreg_b44000004_c2_s9_9[17]}}, lreg_b44000004_c2_s9_9}));
wire [17:0] direct_out_b44000004_c3_s2_use_e3_exclude_c3_s2 = (direct_out_b44000004_c3_s0_use_e3_exclude_c3_s0 ? arch_r4160 : lreg_b44000004_c2_s8_8);
wire [17:0] direct_out_b44000004_c3_s3_use_e3_exclude_c3_s3 = (direct_out_b44000004_c3_s1_use_e3_exclude_c3_s1 ? arch_r4160 : lreg_b44000004_c2_s9_9);
wire direct_out_b44000004_c3_s4_use_e3_exclude_c3_s4 = ($signed({{14{(($signed(direct_out_b44000004_c3_s2_use_e3_exclude_c3_s2) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c3_s2_use_e3_exclude_c3_s2}) < $signed({{14{arch_r4161[17]}}, arch_r4161}));
wire direct_out_b44000004_c3_s5_use_e3_exclude_c3_s5 = ($signed({{14{arch_r4161[17]}}, arch_r4161}) < $signed({{14{(($signed(direct_out_b44000004_c3_s3_use_e3_exclude_c3_s3) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c3_s3_use_e3_exclude_c3_s3}));
wire [17:0] direct_out_b44000004_c3_s6_use_e3_exclude_c3_s6 = (direct_out_b44000004_c3_s4_use_e3_exclude_c3_s4 ? arch_r4161 : direct_out_b44000004_c3_s2_use_e3_exclude_c3_s2);
wire [17:0] direct_out_b44000004_c3_s7_use_e3_exclude_c3_s7 = (direct_out_b44000004_c3_s5_use_e3_exclude_c3_s5 ? arch_r4161 : direct_out_b44000004_c3_s3_use_e3_exclude_c3_s3);
wire direct_out_b44000004_c3_s8_use_e3_exclude_c3_s8 = ($signed({{14{(($signed(direct_out_b44000004_c3_s6_use_e3_exclude_c3_s6) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c3_s6_use_e3_exclude_c3_s6}) < $signed({{14{arch_r4162[17]}}, arch_r4162}));
wire direct_out_b44000004_c3_s9_use_e3_exclude_c3_s9 = ($signed({{14{arch_r4162[17]}}, arch_r4162}) < $signed({{14{(($signed(direct_out_b44000004_c3_s7_use_e3_exclude_c3_s7) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c3_s7_use_e3_exclude_c3_s7}));
wire [17:0] direct_out_b44000004_c4_s0_use_e4_exclude_c4_s0 = (lreg_b44000004_c3_s8_8 ? arch_r4162 : lreg_b44000004_c3_s6_6);
wire [17:0] direct_out_b44000004_c4_s1_use_e4_exclude_c4_s1 = (lreg_b44000004_c3_s9_9 ? arch_r4162 : lreg_b44000004_c3_s7_7);
wire direct_out_b44000004_c4_s2_use_e4_exclude_c4_s2 = ($signed({{14{(($signed(direct_out_b44000004_c4_s0_use_e4_exclude_c4_s0) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c4_s0_use_e4_exclude_c4_s0}) < $signed({{14{arch_r4163[17]}}, arch_r4163}));
wire direct_out_b44000004_c4_s3_use_e4_exclude_c4_s3 = ($signed({{14{arch_r4163[17]}}, arch_r4163}) < $signed({{14{(($signed(direct_out_b44000004_c4_s1_use_e4_exclude_c4_s1) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c4_s1_use_e4_exclude_c4_s1}));
wire [17:0] direct_out_b44000004_c4_s4_use_e4_exclude_c4_s4 = (direct_out_b44000004_c4_s2_use_e4_exclude_c4_s2 ? arch_r4163 : direct_out_b44000004_c4_s0_use_e4_exclude_c4_s0);
wire [17:0] direct_out_b44000004_c4_s5_use_e4_exclude_c4_s5 = (direct_out_b44000004_c4_s3_use_e4_exclude_c4_s3 ? arch_r4163 : direct_out_b44000004_c4_s1_use_e4_exclude_c4_s1);
wire direct_out_b44000004_c4_s6_use_e4_exclude_c4_s6 = ($signed({{14{(($signed(direct_out_b44000004_c4_s4_use_e4_exclude_c4_s4) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c4_s4_use_e4_exclude_c4_s4}) < $signed({{14{arch_r4164[17]}}, arch_r4164}));
wire direct_out_b44000004_c4_s7_use_e4_exclude_c4_s7 = ($signed({{14{arch_r4164[17]}}, arch_r4164}) < $signed({{14{(($signed(direct_out_b44000004_c4_s5_use_e4_exclude_c4_s5) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c4_s5_use_e4_exclude_c4_s5}));
wire [17:0] direct_out_b44000004_c4_s8_use_e4_exclude_c4_s8 = (direct_out_b44000004_c4_s6_use_e4_exclude_c4_s6 ? arch_r4164 : direct_out_b44000004_c4_s4_use_e4_exclude_c4_s4);
wire [17:0] direct_out_b44000004_c4_s9_use_e4_exclude_c4_s9 = (direct_out_b44000004_c4_s7_use_e4_exclude_c4_s7 ? arch_r4164 : direct_out_b44000004_c4_s5_use_e4_exclude_c4_s5);
wire direct_out_b44000004_c5_s0_use_e5_exclude_c5_s0 = ($signed({{14{lreg_b44000004_c4_s8_8[17]}}, lreg_b44000004_c4_s8_8}) < $signed({{14{arch_r4165[17]}}, arch_r4165}));
wire direct_out_b44000004_c5_s1_use_e5_exclude_c5_s1 = ($signed({{14{arch_r4165[17]}}, arch_r4165}) < $signed({{14{lreg_b44000004_c4_s9_9[17]}}, lreg_b44000004_c4_s9_9}));
wire [17:0] direct_out_b44000004_c5_s2_use_e5_exclude_c5_s2 = (direct_out_b44000004_c5_s0_use_e5_exclude_c5_s0 ? arch_r4165 : lreg_b44000004_c4_s8_8);
wire [17:0] direct_out_b44000004_c5_s3_use_e5_exclude_c5_s3 = (direct_out_b44000004_c5_s1_use_e5_exclude_c5_s1 ? arch_r4165 : lreg_b44000004_c4_s9_9);
wire direct_out_b44000004_c5_s4_use_e5_exclude_c5_s4 = ($signed({{14{(($signed(direct_out_b44000004_c5_s2_use_e5_exclude_c5_s2) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c5_s2_use_e5_exclude_c5_s2}) < $signed({{14{arch_r4166[17]}}, arch_r4166}));
wire direct_out_b44000004_c5_s5_use_e5_exclude_c5_s5 = ($signed({{14{arch_r4166[17]}}, arch_r4166}) < $signed({{14{(($signed(direct_out_b44000004_c5_s3_use_e5_exclude_c5_s3) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c5_s3_use_e5_exclude_c5_s3}));
wire [17:0] direct_out_b44000004_c5_s6_use_e5_exclude_c5_s6 = (direct_out_b44000004_c5_s4_use_e5_exclude_c5_s4 ? arch_r4166 : direct_out_b44000004_c5_s2_use_e5_exclude_c5_s2);
wire [17:0] direct_out_b44000004_c5_s7_use_e5_exclude_c5_s7 = (direct_out_b44000004_c5_s5_use_e5_exclude_c5_s5 ? arch_r4166 : direct_out_b44000004_c5_s3_use_e5_exclude_c5_s3);
wire direct_out_b44000004_c5_s8_use_e5_exclude_c5_s8 = ($signed({{14{(($signed(direct_out_b44000004_c5_s6_use_e5_exclude_c5_s6) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c5_s6_use_e5_exclude_c5_s6}) < $signed({{14{arch_r4167[17]}}, arch_r4167}));
wire direct_out_b44000004_c5_s9_use_e5_exclude_c5_s9 = ($signed({{14{arch_r4167[17]}}, arch_r4167}) < $signed({{14{(($signed(direct_out_b44000004_c5_s7_use_e5_exclude_c5_s7) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c5_s7_use_e5_exclude_c5_s7}));
wire [17:0] direct_out_b44000004_c6_s0_use_e6_exclude_c6_s0 = (lreg_b44000004_c5_s8_8 ? arch_r4167 : lreg_b44000004_c5_s6_6);
wire [17:0] direct_out_b44000004_c6_s1_use_e6_exclude_c6_s1 = (lreg_b44000004_c5_s9_9 ? arch_r4167 : lreg_b44000004_c5_s7_7);
wire direct_out_b44000004_c6_s2_use_e6_exclude_c6_s2 = ($signed({{14{(($signed(direct_out_b44000004_c6_s0_use_e6_exclude_c6_s0) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c6_s0_use_e6_exclude_c6_s0}) < $signed({{14{arch_r4168[17]}}, arch_r4168}));
wire direct_out_b44000004_c6_s3_use_e6_exclude_c6_s3 = ($signed({{14{arch_r4168[17]}}, arch_r4168}) < $signed({{14{(($signed(direct_out_b44000004_c6_s1_use_e6_exclude_c6_s1) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c6_s1_use_e6_exclude_c6_s1}));
wire [17:0] direct_out_b44000004_c6_s4_use_e6_exclude_c6_s4 = (direct_out_b44000004_c6_s2_use_e6_exclude_c6_s2 ? arch_r4168 : direct_out_b44000004_c6_s0_use_e6_exclude_c6_s0);
wire [17:0] direct_out_b44000004_c6_s5_use_e6_exclude_c6_s5 = (direct_out_b44000004_c6_s3_use_e6_exclude_c6_s3 ? arch_r4168 : direct_out_b44000004_c6_s1_use_e6_exclude_c6_s1);
wire direct_out_b44000004_c6_s6_use_e6_exclude_c6_s6 = ($signed({{14{(($signed(direct_out_b44000004_c6_s4_use_e6_exclude_c6_s4) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c6_s4_use_e6_exclude_c6_s4}) < $signed({{14{arch_r4169[17]}}, arch_r4169}));
wire direct_out_b44000004_c6_s7_use_e6_exclude_c6_s7 = ($signed({{14{arch_r4169[17]}}, arch_r4169}) < $signed({{14{(($signed(direct_out_b44000004_c6_s5_use_e6_exclude_c6_s5) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c6_s5_use_e6_exclude_c6_s5}));
wire [17:0] direct_out_b44000004_c6_s8_use_e6_exclude_c6_s8 = (direct_out_b44000004_c6_s6_use_e6_exclude_c6_s6 ? arch_r4169 : direct_out_b44000004_c6_s4_use_e6_exclude_c6_s4);
wire [17:0] direct_out_b44000004_c6_s9_use_e6_exclude_c6_s9 = (direct_out_b44000004_c6_s7_use_e6_exclude_c6_s7 ? arch_r4169 : direct_out_b44000004_c6_s5_use_e6_exclude_c6_s5);
wire direct_out_b44000004_c7_s0_use_e7_exclude_c7_s0 = ($signed({{14{lreg_b44000004_c6_s8_8[17]}}, lreg_b44000004_c6_s8_8}) < $signed({{14{arch_r4170[17]}}, arch_r4170}));
wire direct_out_b44000004_c7_s1_use_e7_exclude_c7_s1 = ($signed({{14{arch_r4170[17]}}, arch_r4170}) < $signed({{14{lreg_b44000004_c6_s9_9[17]}}, lreg_b44000004_c6_s9_9}));
wire [17:0] direct_out_b44000004_c7_s2_use_e7_exclude_c7_s2 = (direct_out_b44000004_c7_s0_use_e7_exclude_c7_s0 ? arch_r4170 : lreg_b44000004_c6_s8_8);
wire [17:0] direct_out_b44000004_c7_s3_use_e7_exclude_c7_s3 = (direct_out_b44000004_c7_s1_use_e7_exclude_c7_s1 ? arch_r4170 : lreg_b44000004_c6_s9_9);
wire direct_out_b44000004_c7_s4_use_e7_exclude_c7_s4 = ($signed({{14{(($signed(direct_out_b44000004_c7_s2_use_e7_exclude_c7_s2) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c7_s2_use_e7_exclude_c7_s2}) < $signed({{14{arch_r4171[17]}}, arch_r4171}));
wire direct_out_b44000004_c7_s5_use_e7_exclude_c7_s5 = ($signed({{14{arch_r4171[17]}}, arch_r4171}) < $signed({{14{(($signed(direct_out_b44000004_c7_s3_use_e7_exclude_c7_s3) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c7_s3_use_e7_exclude_c7_s3}));
wire [17:0] direct_out_b44000004_c7_s6_use_e7_exclude_c7_s6 = (direct_out_b44000004_c7_s4_use_e7_exclude_c7_s4 ? arch_r4171 : direct_out_b44000004_c7_s2_use_e7_exclude_c7_s2);
wire [17:0] direct_out_b44000004_c7_s7_use_e7_exclude_c7_s7 = (direct_out_b44000004_c7_s5_use_e7_exclude_c7_s5 ? arch_r4171 : direct_out_b44000004_c7_s3_use_e7_exclude_c7_s3);
wire direct_out_b44000004_c7_s8_use_e7_exclude_c7_s8 = ($signed({{14{(($signed(direct_out_b44000004_c7_s6_use_e7_exclude_c7_s6) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c7_s6_use_e7_exclude_c7_s6}) < $signed({{14{arch_r4172[17]}}, arch_r4172}));
wire direct_out_b44000004_c7_s9_use_e7_exclude_c7_s9 = ($signed({{14{arch_r4172[17]}}, arch_r4172}) < $signed({{14{(($signed(direct_out_b44000004_c7_s7_use_e7_exclude_c7_s7) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c7_s7_use_e7_exclude_c7_s7}));
wire [17:0] direct_out_b44000004_c8_s0_use_e8_exclude_c8_s0 = (lreg_b44000004_c7_s8_8 ? arch_r4172 : lreg_b44000004_c7_s6_6);
wire [17:0] direct_out_b44000004_c8_s1_use_e8_exclude_c8_s1 = (lreg_b44000004_c7_s9_9 ? arch_r4172 : lreg_b44000004_c7_s7_7);
wire direct_out_b44000004_c8_s2_use_e8_exclude_c8_s2 = ($signed({{14{(($signed(direct_out_b44000004_c8_s0_use_e8_exclude_c8_s0) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c8_s0_use_e8_exclude_c8_s0}) < $signed({{14{arch_r4173[17]}}, arch_r4173}));
wire direct_out_b44000004_c8_s3_use_e8_exclude_c8_s3 = ($signed({{14{arch_r4173[17]}}, arch_r4173}) < $signed({{14{(($signed(direct_out_b44000004_c8_s1_use_e8_exclude_c8_s1) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c8_s1_use_e8_exclude_c8_s1}));
wire [17:0] direct_out_b44000004_c8_s4_use_e8_exclude_c8_s4 = (direct_out_b44000004_c8_s2_use_e8_exclude_c8_s2 ? arch_r4173 : direct_out_b44000004_c8_s0_use_e8_exclude_c8_s0);
wire [17:0] direct_out_b44000004_c8_s5_use_e8_exclude_c8_s5 = (direct_out_b44000004_c8_s3_use_e8_exclude_c8_s3 ? arch_r4173 : direct_out_b44000004_c8_s1_use_e8_exclude_c8_s1);
wire direct_out_b44000004_c8_s6_use_e8_exclude_c8_s6 = ($signed({{14{(($signed(direct_out_b44000004_c8_s4_use_e8_exclude_c8_s4) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c8_s4_use_e8_exclude_c8_s4}) < $signed({{14{arch_r4174[17]}}, arch_r4174}));
wire direct_out_b44000004_c8_s7_use_e8_exclude_c8_s7 = ($signed({{14{arch_r4174[17]}}, arch_r4174}) < $signed({{14{(($signed(direct_out_b44000004_c8_s5_use_e8_exclude_c8_s5) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c8_s5_use_e8_exclude_c8_s5}));
wire [17:0] direct_out_b44000004_c8_s8_use_e8_exclude_c8_s8 = (direct_out_b44000004_c8_s6_use_e8_exclude_c8_s6 ? arch_r4174 : direct_out_b44000004_c8_s4_use_e8_exclude_c8_s4);
wire [17:0] direct_out_b44000004_c8_s9_use_e8_exclude_c8_s9 = (direct_out_b44000004_c8_s7_use_e8_exclude_c8_s7 ? arch_r4174 : direct_out_b44000004_c8_s5_use_e8_exclude_c8_s5);
wire direct_out_b44000004_c9_s0_use_e9_exclude_c9_s0 = ($signed({{14{lreg_b44000004_c8_s8_8[17]}}, lreg_b44000004_c8_s8_8}) < $signed({{14{arch_r4175[17]}}, arch_r4175}));
wire direct_out_b44000004_c9_s1_use_e9_exclude_c9_s1 = ($signed({{14{arch_r4175[17]}}, arch_r4175}) < $signed({{14{lreg_b44000004_c8_s9_9[17]}}, lreg_b44000004_c8_s9_9}));
wire [17:0] direct_out_b44000004_c9_s2_use_e9_exclude_c9_s2 = (direct_out_b44000004_c9_s0_use_e9_exclude_c9_s0 ? arch_r4175 : lreg_b44000004_c8_s8_8);
wire [17:0] direct_out_b44000004_c9_s3_use_e9_exclude_c9_s3 = (direct_out_b44000004_c9_s1_use_e9_exclude_c9_s1 ? arch_r4175 : lreg_b44000004_c8_s9_9);
wire direct_out_b44000004_c9_s4_use_e9_exclude_c9_s4 = ($signed({{14{(($signed(direct_out_b44000004_c9_s2_use_e9_exclude_c9_s2) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c9_s2_use_e9_exclude_c9_s2}) < $signed({{14{arch_r4176[17]}}, arch_r4176}));
wire direct_out_b44000004_c9_s5_use_e9_exclude_c9_s5 = ($signed({{14{arch_r4176[17]}}, arch_r4176}) < $signed({{14{(($signed(direct_out_b44000004_c9_s3_use_e9_exclude_c9_s3) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c9_s3_use_e9_exclude_c9_s3}));
wire [17:0] direct_out_b44000004_c9_s6_use_e9_exclude_c9_s6 = (direct_out_b44000004_c9_s4_use_e9_exclude_c9_s4 ? arch_r4176 : direct_out_b44000004_c9_s2_use_e9_exclude_c9_s2);
wire [17:0] direct_out_b44000004_c9_s7_use_e9_exclude_c9_s7 = (direct_out_b44000004_c9_s5_use_e9_exclude_c9_s5 ? arch_r4176 : direct_out_b44000004_c9_s3_use_e9_exclude_c9_s3);
wire direct_out_b44000004_c9_s8_use_e9_exclude_c9_s8 = ($signed({{14{(($signed(direct_out_b44000004_c9_s6_use_e9_exclude_c9_s6) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c9_s6_use_e9_exclude_c9_s6}) < $signed({{14{arch_r4177[17]}}, arch_r4177}));
wire direct_out_b44000004_c9_s9_use_e9_exclude_c9_s9 = ($signed({{14{arch_r4177[17]}}, arch_r4177}) < $signed({{14{(($signed(direct_out_b44000004_c9_s7_use_e9_exclude_c9_s7) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c9_s7_use_e9_exclude_c9_s7}));
assign direct_out_b44000004_c10_s0_use_e10_exclude_c10_s0 = (lreg_b44000004_c9_s8_8 ? arch_r4177 : lreg_b44000004_c9_s6_6);
assign direct_out_b44000004_c10_s1_use_e10_exclude_c10_s1 = (lreg_b44000004_c9_s9_9 ? arch_r4177 : lreg_b44000004_c9_s7_7);
wire [2:0] direct_out_b44000004_c11_s0_use_e11_exclude_c11_s0 = (lreg_b44000004_c10_s18_18 ? lreg_b44000004_c10_s17_17 : 3'd5);
wire [2:0] direct_out_b44000004_c11_s1_use_e11_exclude_c11_s1 = (lreg_b44000004_c10_s19_19 ? 3'd6 : direct_out_b44000004_c11_s0_use_e11_exclude_c11_s0);
wire [2:0] direct_out_b44000004_c11_s2_use_e11_exclude_c11_s2 = (lreg_b44000004_c10_s20_20 ? direct_out_b44000004_c11_s1_use_e11_exclude_c11_s1 : 3'd7);
wire [3:0] direct_out_b44000004_c11_s3_use_e11_exclude_c11_s3 = (lreg_b44000004_c10_s21_21 ? {{1{1'b0}}, direct_out_b44000004_c11_s2_use_e11_exclude_c11_s2} : 4'd8);
assign direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4 = (lreg_b44000004_c10_s23_23 ? direct_out_b44000004_c11_s3_use_e11_exclude_c11_s3 : 4'd9);
assign direct_out_b44000004_c11_s6_use_e11_exclude_c11_s6 = ({{14{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y} >> 3);
assign direct_out_b44000004_c11_s10_use_e11_exclude_c11_s10 = ({{15{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[16]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[16:0]} << 15);
assign direct_out_b44000004_c11_s13_use_e11_exclude_c11_s13 = ({{6{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[17]}}, {{8{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y}} << 6);
wire [31:0] direct_out_b44000004_c11_s18_use_e11_exclude_c11_s18 = ({{29{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[2]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[2:0]} << 29);
assign direct_out_b44000004_c11_s21_use_e11_exclude_c11_s21 = ({{10{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_y[17]}}, {{4{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_y}} << 10);
assign direct_out_b44000004_c11_s24_use_e11_exclude_c11_s24 = ({{24{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_y[7]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_y[7:0]} << 24);
assign direct_out_b44000004_c11_s25_use_e11_exclude_c11_s25 = ({{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_y} >> 4);
assign direct_out_b44000004_c11_s30_use_e11_exclude_c11_s30 = ({{6{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_y[17]}}, {{8{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_y}} << 6);
assign direct_out_b44000004_c11_s33_use_e11_exclude_c11_s33 = ({{20{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_y[11]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_y[11:0]} << 20);
assign direct_out_b44000004_c11_s34_use_e11_exclude_c11_s34 = ({{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_y} >> 8);
assign direct_out_b44000004_c11_s39_use_e11_exclude_c11_s39 = ({{16{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_y[15]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_y[15:0]} << 16);
assign direct_out_b44000004_c11_s42_use_e11_exclude_c11_s42 = ({{30{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_y[1]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_y[1:0]} << 30);
assign direct_out_b44000004_c11_s44_use_e11_exclude_c11_s44 = ({{2{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_y[17]}}, {{12{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_y}} << 2);
assign direct_out_b44000004_c11_s46_use_e11_exclude_c11_s46 = ({{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_y} >> 12);
assign direct_out_b44000004_c11_s52_use_e11_exclude_c11_s52 = ({{12{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_y[17]}}, {{2{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_y}} << 12);
assign direct_out_b44000004_c11_s55_use_e11_exclude_c11_s55 = ({{26{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_y[5]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_y[5:0]} << 26);
assign direct_out_b44000004_c11_s56_use_e11_exclude_c11_s56 = ({{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_y} >> 2);
assign direct_out_b44000004_c11_s61_use_e11_exclude_c11_s61 = ({{8{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_y[17]}}, {{6{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_y}} << 8);
assign direct_out_b44000004_c11_s64_use_e11_exclude_c11_s64 = ({{22{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_y[9]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_y[9:0]} << 22);
assign direct_out_b44000004_c11_s65_use_e11_exclude_c11_s65 = ({{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_y} >> 6);
assign direct_out_b44000004_c11_s70_use_e11_exclude_c11_s70 = ({{4{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_y[17]}}, {{10{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_y}} << 4);
assign direct_out_b44000004_c11_s73_use_e11_exclude_c11_s73 = ({{18{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_y[13]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_y[13:0]} << 18);
assign direct_out_b44000004_c11_s74_use_e11_exclude_c11_s74 = ({{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_y} >> 10);
assign direct_out_b44000004_c11_s79_use_e11_exclude_c11_s79 = ({{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_y} << 14);
assign direct_out_b44000004_c11_s82_use_e11_exclude_c11_s82 = ({{28{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_y[3]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_y[3:0]} << 28);
assign direct_out_b44000004_c11_s84_use_e11_exclude_c11_s84 = ({{1{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_y[13]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_y[13:0]} & 15'd16383);
assign direct_out_b44000004_c11_s88_use_e11_exclude_c11_s88 = ({{10{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_y[17]}}, {{4{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_y}} << 10);
assign direct_out_b44000004_c11_s90_use_e11_exclude_c11_s90 = ({{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_y} >> 4);
assign direct_out_b44000004_c11_s92_use_e11_exclude_c11_s92 = (lreg_b44000004_c10_s26_26 | {{16{(($signed(direct_out_b44000004_c11_s91_use_e11_exclude_c11_s91) < 11'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c11_s91_use_e11_exclude_c11_s91});
wire [31:0] direct_out_b44000004_c11_s94_use_e11_exclude_c11_s94 = (lreg_b44000004_c0_s0_0 ? {{4{1'b0}}, direct_out_b44000004_c11_s17_use_e11_exclude_c11_s17} : lreg_b44000004_c1_s97_97);
assign direct_out_b44000004_c11_s95_use_e11_exclude_c11_s95 = (lreg_b44000004_c0_s2_2 ? {{5{1'b0}}, direct_out_b44000004_c11_s93_use_e11_exclude_c11_s93} : direct_out_b44000004_c11_s94_use_e11_exclude_c11_s94);
assign direct_out_b44000004_c11_s96_use_e11_exclude_c11_s96 = (lreg_b44000004_c0_s2_2 ? direct_out_b44000004_c11_s28_use_e11_exclude_c11_s28 : lreg_b44000004_c1_s98_98);
assign direct_out_b44000004_c12_s1_use_e12_exclude_c12_s1 = ({{14{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y} >> 7);
assign direct_out_b44000004_c12_s4_use_e12_exclude_c12_s4 = ({{20{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[11]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[11:0]} << 20);
assign direct_out_b44000004_c12_s7_use_e12_exclude_c12_s7 = ({{11{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[17]}}, {{3{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y}} << 11);
wire [31:0] direct_out_b44000004_c12_s9_use_e12_exclude_c12_s9 = ({{2{(($signed(direct_out_b44000004_c12_s5_use_e12_exclude_c12_s5) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c12_s5_use_e12_exclude_c12_s5} | lreg_b44000004_c11_s18_18);
wire [31:0] direct_out_b44000004_c12_s10_use_e12_exclude_c12_s10 = ({{25{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[6]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[6:0]} << 25);
assign direct_out_b44000004_c13_s1_use_e13_exclude_c13_s1 = ({{2{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[17]}}, {{12{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y}} << 2);
wire [10:0] direct_out_b44000004_c13_s3_use_e13_exclude_c13_s3 = (direct_out_b44000004_c13_s2_use_e13_exclude_c13_s2[10:0] | {{8{lreg_b44000004_c12_s2_2[2]}}, lreg_b44000004_c12_s2_2});
wire [19:0] direct_out_b44000004_c13_s4_use_e13_exclude_c13_s4 = (lreg_b44000004_c12_s8_8 | {{9{1'b0}}, direct_out_b44000004_c13_s3_use_e13_exclude_c13_s3});
wire [31:0] direct_out_b44000004_c13_s5_use_e13_exclude_c13_s5 = (lreg_b44000004_c12_s9_9 | {{12{1'b0}}, direct_out_b44000004_c13_s4_use_e13_exclude_c13_s4});
assign direct_out_b44000004_c13_s7_use_e13_exclude_c13_s7 = ({{14{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y} >> 2);
assign direct_out_b44000004_c13_s10_use_e13_exclude_c13_s10 = ({{16{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[15]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[15:0]} << 16);
wire [31:0] direct_out_b44000004_c13_s12_use_e13_exclude_c13_s12 = ({{6{(($signed(direct_out_b44000004_c13_s11_use_e13_exclude_c13_s11) < 26'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c13_s11_use_e13_exclude_c13_s11} | lreg_b44000004_c12_s10_10);
wire [31:0] direct_out_b44000004_c13_s13_use_e13_exclude_c13_s13 = ({{30{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[1]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[1:0]} << 30);
wire [31:0] direct_out_b44000004_c13_s14_use_e13_exclude_c13_s14 = (lreg_b44000004_c0_s0_0 ? direct_out_b44000004_c13_s5_use_e13_exclude_c13_s5 : lreg_b44000004_c1_s92_92);
assign direct_out_b44000004_c13_s15_use_e13_exclude_c13_s15 = (lreg_b44000004_c0_s2_2 ? lreg_b44000004_c11_s86_86 : direct_out_b44000004_c13_s14_use_e13_exclude_c13_s14);
assign direct_out_b44000004_c14_s1_use_e14_exclude_c14_s1 = ({{7{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[17]}}, {{7{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y}} << 7);
wire [15:0] direct_out_b44000004_c14_s3_use_e14_exclude_c14_s3 = (direct_out_b44000004_c14_s2_use_e14_exclude_c14_s2[15:0] | {{8{lreg_b44000004_c13_s8_8[7]}}, lreg_b44000004_c13_s8_8});
wire [31:0] direct_out_b44000004_c14_s4_use_e14_exclude_c14_s4 = (lreg_b44000004_c13_s12_12 | {{16{1'b0}}, direct_out_b44000004_c14_s3_use_e14_exclude_c14_s3});
assign direct_out_b44000004_c14_s6_use_e14_exclude_c14_s6 = ({{14{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y} >> 6);
assign direct_out_b44000004_c14_s9_use_e14_exclude_c14_s9 = ({{21{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[10]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[10:0]} << 21);
wire [31:0] direct_out_b44000004_c14_s11_use_e14_exclude_c14_s11 = ({{1{(($signed(direct_out_b44000004_c14_s10_use_e14_exclude_c14_s10) < 31'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c14_s10_use_e14_exclude_c14_s10} | lreg_b44000004_c13_s13_13);
wire [31:0] direct_out_b44000004_c14_s12_use_e14_exclude_c14_s12 = ({{26{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[5]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[5:0]} << 26);
wire [31:0] direct_out_b44000004_c14_s13_use_e14_exclude_c14_s13 = (lreg_b44000004_c0_s0_0 ? direct_out_b44000004_c14_s4_use_e14_exclude_c14_s4 : lreg_b44000004_c1_s87_87);
assign direct_out_b44000004_c14_s14_use_e14_exclude_c14_s14 = (lreg_b44000004_c0_s2_2 ? lreg_b44000004_c11_s77_77 : direct_out_b44000004_c14_s13_use_e14_exclude_c14_s13);
assign direct_out_b44000004_c15_s1_use_e15_exclude_c15_s1 = ({{12{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[17]}}, {{2{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y}} << 12);
assign direct_out_b44000004_c15_s4_use_e15_exclude_c15_s4 = ({{3{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[17]}}, {{11{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y}} << 3);
assign direct_out_b44000004_c15_s6_use_e15_exclude_c15_s6 = (direct_out_b44000004_c15_s5_use_e15_exclude_c15_s5[11:0] | {{8{lreg_b44000004_c14_s7_7[3]}}, lreg_b44000004_c14_s7_7});
wire [31:0] direct_out_b44000004_c15_s8_use_e15_exclude_c15_s8 = (lreg_b44000004_c14_s11_11 | {{11{1'b0}}, direct_out_b44000004_c15_s7_use_e15_exclude_c15_s7});
assign direct_out_b44000004_c15_s10_use_e15_exclude_c15_s10 = ({{14{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y} >> 1);
wire [31:0] direct_out_b44000004_c15_s12_use_e15_exclude_c15_s12 = ({{31{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[0]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[0]} << 31);
wire [31:0] direct_out_b44000004_c15_s13_use_e15_exclude_c15_s13 = (lreg_b44000004_c0_s0_0 ? direct_out_b44000004_c15_s8_use_e15_exclude_c15_s8 : lreg_b44000004_c1_s82_82);
assign direct_out_b44000004_c15_s14_use_e15_exclude_c15_s14 = (lreg_b44000004_c0_s2_2 ? lreg_b44000004_c11_s68_68 : direct_out_b44000004_c15_s13_use_e15_exclude_c15_s13);
assign direct_out_b44000004_c16_s1_use_e16_exclude_c16_s1 = ({{17{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[14]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[14:0]} << 17);
assign direct_out_b44000004_c16_s4_use_e16_exclude_c16_s4 = ({{8{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[17]}}, {{6{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y}} << 8);
assign direct_out_b44000004_c16_s6_use_e16_exclude_c16_s6 = ({{5{(($signed(direct_out_b44000004_c16_s2_use_e16_exclude_c16_s2) < 27'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c16_s2_use_e16_exclude_c16_s2} | lreg_b44000004_c14_s12_12);
assign direct_out_b44000004_c16_s7_use_e16_exclude_c16_s7 = (direct_out_b44000004_c16_s5_use_e16_exclude_c16_s5[16:0] | {{8{lreg_b44000004_c15_s11_11[8]}}, lreg_b44000004_c15_s11_11});
assign direct_out_b44000004_c16_s10_use_e16_exclude_c16_s10 = ({{14{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y} >> 5);
wire [31:0] direct_out_b44000004_c16_s12_use_e16_exclude_c16_s12 = ({{27{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[4]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[4:0]} << 27);
wire [31:0] direct_out_b44000004_c16_s13_use_e16_exclude_c16_s13 = (lreg_b44000004_c0_s0_0 ? direct_out_b44000004_c16_s8_use_e16_exclude_c16_s8 : lreg_b44000004_c1_s77_77);
assign direct_out_b44000004_c16_s14_use_e16_exclude_c16_s14 = (lreg_b44000004_c0_s2_2 ? lreg_b44000004_c11_s59_59 : direct_out_b44000004_c16_s13_use_e16_exclude_c16_s13);
assign direct_out_b44000004_c17_s1_use_e17_exclude_c17_s1 = ({{22{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[9]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[9:0]} << 22);
assign direct_out_b44000004_c17_s4_use_e17_exclude_c17_s4 = ({{13{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[17]}}, {{1{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y}} << 13);
assign direct_out_b44000004_c17_s7_use_e17_exclude_c17_s7 = ({{4{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[17]}}, {{10{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y}} << 4);
assign direct_out_b44000004_c17_s9_use_e17_exclude_c17_s9 = ({{1{1'b0}}, direct_out_b44000004_c17_s2_use_e17_exclude_c17_s2} | lreg_b44000004_c15_s12_12);
assign direct_out_b44000004_c17_s10_use_e17_exclude_c17_s10 = (direct_out_b44000004_c17_s8_use_e17_exclude_c17_s8[12:0] | {{8{lreg_b44000004_c16_s11_11[4]}}, lreg_b44000004_c16_s11_11});
wire [31:0] direct_out_b44000004_c17_s13_use_e17_exclude_c17_s13 = (lreg_b44000004_c0_s0_0 ? direct_out_b44000004_c17_s12_use_e17_exclude_c17_s12 : lreg_b44000004_c1_s72_72);
assign direct_out_b44000004_c17_s14_use_e17_exclude_c17_s14 = (lreg_b44000004_c0_s2_2 ? lreg_b44000004_c11_s50_50 : direct_out_b44000004_c17_s13_use_e17_exclude_c17_s13);
assign direct_out_b44000004_c18_s1_use_e18_exclude_c18_s1 = ({{18{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[13]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_y[13:0]} << 18);
assign direct_out_b44000004_c18_s4_use_e18_exclude_c18_s4 = ({{9{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[17]}}, {{5{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y[17]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_y}} << 9);
assign direct_out_b44000004_c18_s7_use_e18_exclude_c18_s7 = ({{1{fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[8]}}, fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_y[8:0]} & 10'd511);
assign direct_out_b44000004_c18_s8_use_e18_exclude_c18_s8 = ({{4{(($signed(direct_out_b44000004_c18_s2_use_e18_exclude_c18_s2) < 28'sd0) ? 1'b1 : 1'b0)}}, direct_out_b44000004_c18_s2_use_e18_exclude_c18_s2} | lreg_b44000004_c16_s12_12);
wire [31:0] direct_out_b44000004_c18_s11_use_e18_exclude_c18_s11 = (lreg_b44000004_c0_s0_0 ? direct_out_b44000004_c18_s10_use_e18_exclude_c18_s10 : lreg_b44000004_c1_s67_67);
assign direct_out_b44000004_c18_s12_use_e18_exclude_c18_s12 = (lreg_b44000004_c0_s2_2 ? lreg_b44000004_c11_s37_37 : direct_out_b44000004_c18_s11_use_e18_exclude_c18_s11);
assign blk44000004_c18_branch_use_e18 = ($unsigned(arch_r4146) == $unsigned(32'd1));
wire direct_out_b44000005_c0_s0_use_e0_exclude_c0_s0 = ($signed(32'd4294934528) < $signed({{14{arch_r4177[17]}}, arch_r4177}));
wire direct_out_b44000005_c0_s1_use_e0_exclude_c0_s1 = ($signed(32'd4294934528) < $signed({{14{arch_r4176[17]}}, arch_r4176}));
wire direct_out_b44000005_c0_s2_use_e0_exclude_c0_s2 = ($signed(32'd4294934528) < $signed({{14{arch_r4175[17]}}, arch_r4175}));
wire direct_out_b44000005_c0_s3_use_e0_exclude_c0_s3 = ($signed(32'd4294934528) < $signed({{14{arch_r4174[17]}}, arch_r4174}));
wire direct_out_b44000005_c0_s4_use_e0_exclude_c0_s4 = ($signed(32'd4294934528) < $signed({{14{arch_r4173[17]}}, arch_r4173}));
wire direct_out_b44000005_c0_s5_use_e0_exclude_c0_s5 = ($signed(32'd4294934528) < $signed({{14{arch_r4172[17]}}, arch_r4172}));
wire direct_out_b44000005_c0_s6_use_e0_exclude_c0_s6 = ($signed(32'd4294934528) < $signed({{14{arch_r4171[17]}}, arch_r4171}));
wire direct_out_b44000005_c0_s7_use_e0_exclude_c0_s7 = ($signed(32'd4294934528) < $signed({{14{arch_r4170[17]}}, arch_r4170}));
assign direct_out_b44000005_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b44000005_c0_s0_use_e0_exclude_c0_s0 ? arch_r4177 : 18'd229376);
assign direct_out_b44000005_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b44000005_c0_s1_use_e0_exclude_c0_s1 ? arch_r4176 : 18'd229376);
assign direct_out_b44000005_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b44000005_c0_s2_use_e0_exclude_c0_s2 ? arch_r4175 : 18'd229376);
assign direct_out_b44000005_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b44000005_c0_s3_use_e0_exclude_c0_s3 ? arch_r4174 : 18'd229376);
assign direct_out_b44000005_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b44000005_c0_s4_use_e0_exclude_c0_s4 ? arch_r4173 : 18'd229376);
assign direct_out_b44000005_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b44000005_c0_s5_use_e0_exclude_c0_s5 ? arch_r4172 : 18'd229376);
assign direct_out_b44000005_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b44000005_c0_s6_use_e0_exclude_c0_s6 ? arch_r4171 : 18'd229376);
assign direct_out_b44000005_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b44000005_c0_s7_use_e0_exclude_c0_s7 ? arch_r4170 : 18'd229376);
assign direct_out_b44000005_c0_s46_use_e0_exclude_c0_s46 = ({{8{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_y[17]}}, {{6{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_y}} << 8);
assign direct_out_b44000005_c0_s49_use_e0_exclude_c0_s49 = ({{22{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_y[9]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_y[9:0]} << 22);
assign direct_out_b44000005_c0_s51_use_e0_exclude_c0_s51 = ({{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_y} >> 10);
assign direct_out_b44000005_c0_s54_use_e0_exclude_c0_s54 = ({{4{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_y[17]}}, {{10{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_y}} << 4);
assign direct_out_b44000005_c0_s57_use_e0_exclude_c0_s57 = ({{18{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_y[13]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_y[13:0]} << 18);
assign direct_out_b44000005_c0_s61_use_e0_exclude_c0_s61 = ({{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_y} << 14);
assign direct_out_b44000005_c0_s63_use_e0_exclude_c0_s63 = ({{28{arch_r4135[3]}}, arch_r4135[3:0]} << 28);
assign direct_out_b44000005_c0_s65_use_e0_exclude_c0_s65 = ({{1{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_y[13]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_y[13:0]} & 15'd16383);
assign direct_out_b44000005_c0_s68_use_e0_exclude_c0_s68 = (arch_r4136 ? direct_out_b44000005_c0_s50_use_e0_exclude_c0_s50 : direct_out_b44000005_c0_s38_use_e0_exclude_c0_s38);
assign direct_out_b44000005_c0_s69_use_e0_exclude_c0_s69 = (arch_r4136 ? direct_out_b44000005_c0_s59_use_e0_exclude_c0_s59 : direct_out_b44000005_c0_s41_use_e0_exclude_c0_s41);
assign direct_out_b44000005_c0_s70_use_e0_exclude_c0_s70 = (arch_r4136 ? direct_out_b44000005_c0_s67_use_e0_exclude_c0_s67 : direct_out_b44000005_c0_s44_use_e0_exclude_c0_s44);
wire [31:0] direct_out_b44000005_c0_s71_use_e0_exclude_c0_s71 = (arch_r4136 ? 32'd0 : direct_out_b44000005_c0_s35_use_e0_exclude_c0_s35);
assign direct_out_b44000005_c0_s75_use_e0_exclude_c0_s75 = (arch_r4137 + 6'd32);
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk44000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!((blk44000000_r0_take_1 | blk44000004_r0_take_0) | blk44000004_r0_take_1))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b4_c0_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
wire input_capture_p1_next_owner = (((!(endpoint1_ready & (!endpoint1_handshake))) & (((!((stream_capture_b4_c0_p1_acquired_q | stream_capture_b4_c0_p1_take_r0) & (!blk44000000_r0_take_0))) & (blk44000004_r0_live | blk44000000_r0_take_0)) & (!(((stream_capture_b4_c0_p1_full_r0 | stream_capture_b4_c0_p1_take_r0) & (!(blk44000004_r0_take_0 | blk44000005_r0_live))) | (stream_capture_b4_c0_p1_full_r0 & stream_capture_b4_c0_p1_take_r0))))) ? 1'd0 : input_capture_p1_owner_q);
assign stream_payload_b1_c0_p2_r0_f0 = arch_r4117;
assign stream_payload_b1_c0_p2_r0_f1 = arch_r4108;
assign stream_payload_b1_c0_p2_r0_f2 = arch_r4109;
assign stream_payload_b1_c0_p2_r0_f3 = arch_r4110;
assign stream_payload_b1_c0_p2_r0_f4 = arch_r4111;
assign stream_payload_b1_c0_p2_r0_f5 = arch_r4112;
assign stream_payload_b1_c0_p2_r0_f6 = arch_r4113;
assign stream_payload_b1_c0_p2_r0_f7 = arch_r4114;
assign stream_payload_b1_c0_p2_r0_f8 = arch_r4115;
assign stream_payload_b1_c0_p2_r0_f9 = arch_r4116;
assign stream_payload_b4_c18_p2_r0_f1 = lreg_b44000004_c0_s6_6;
assign stream_payload_b4_c18_p2_r0_f2 = lreg_b44000004_c11_s97_97;
assign stream_payload_b4_c18_p2_r0_f3 = lreg_b44000004_c13_s16_16;
assign stream_payload_b4_c18_p2_r0_f4 = lreg_b44000004_c14_s15_15;
assign stream_payload_b4_c18_p2_r0_f5 = lreg_b44000004_c15_s15_15;
assign stream_payload_b4_c18_p2_r0_f6 = lreg_b44000004_c16_s15_15;
assign stream_payload_b4_c18_p2_r0_f7 = lreg_b44000004_c17_s15_15;
assign stream_payload_b4_c18_p2_r0_f9 = lreg_b44000004_c11_s98_98;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_p0_arm0 = arch_r4171;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_p0_arm0 = arch_r4170;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_1_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_p0_arm0 = arch_r4169;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_2_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_p0_arm0 = arch_r4168;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_3_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_p0_arm0 = arch_r4167;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_4_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_p0_arm0 = arch_r4165;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_5_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_p0_arm0 = arch_r4164;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_6_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_p0_arm0 = arch_r4166;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_7_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_p0_arm0 = arch_r4163;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_8_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_p0_arm0 = arch_r4162;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_9_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_p0_arm0 = arch_r4161;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_10_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_p0_arm0 = arch_r4160;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_11_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_p0_arm0 = arch_r4159;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_12_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_p0_arm0 = arch_r4158;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_13_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_p0_arm0 = arch_r4156;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_14_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_p0_arm0 = arch_r4155;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_15_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_p0_arm0 = arch_r4157;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_16_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_p0_arm0 = arch_r4178;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_17_p1_arm0 = {((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, lreg_b44000004_c10_s25_25} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_p0_arm0 = arch_r4177;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_18_p1_arm0 = {((({{2{1'b0}}, arch_r4134} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_p0_arm0 = arch_r4176;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_19_p1_arm0 = {((({{2{1'b0}}, arch_r4134} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_p0_arm0 = arch_r4175;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_20_p1_arm0 = {((({{2{1'b0}}, arch_r4134} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_p0_arm0 = arch_r4174;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_21_p1_arm0 = {((({{2{1'b0}}, arch_r4134} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_p0_arm0 = arch_r4172;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_22_p1_arm0 = {((({{2{1'b0}}, arch_r4134} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_p0_arm0 = arch_r4173;
assign fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_23_p1_arm0 = {((({{2{1'b0}}, arch_r4134} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, arch_r4134} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm0 = arch_r4156;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm1 = arch_r4160;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm2 = arch_r4159;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm3 = arch_r4162;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm4 = arch_r4165;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm5 = arch_r4168;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm6 = arch_r4171;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p0_arm7 = arch_r4175;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm1 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm2 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm3 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm4 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm5 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm6 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_0_p1_arm7 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm0 = arch_r4178;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm1 = arch_r4157;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm2 = arch_r4163;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm3 = arch_r4167;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm4 = arch_r4166;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm5 = arch_r4169;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm6 = arch_r4172;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p0_arm7 = arch_r4176;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm1 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm2 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm3 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm4 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm5 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm6 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_1_p1_arm7 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm0 = arch_r4155;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm1 = arch_r4158;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm2 = arch_r4161;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm3 = arch_r4164;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm4 = arch_r4170;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm5 = arch_r4174;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm6 = arch_r4173;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p0_arm7 = arch_r4177;
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm1 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm2 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm3 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm4 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm5 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm6 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
assign fu_c0_int_shift__w18__s18__u4__a5f0p0p1p2p3__VLUT41_2_p1_arm7 = {((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd3) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd2) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd1) & 1'b1) != 1'b0), ((({{1{1'b0}}, lreg_b44000004_c11_s4_4} >> 32'd0) & 1'b1) != 1'b0)};
always @(posedge clk) begin
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk44000002_r0_live) & (!(scalar_egress_pending_q & stream_pin_endpoint2_drained)));
    if (!rst_n) blk44000000_r0_token_q <= 1'd0;
    else blk44000000_r0_token_q <= ((blk44000000_r0_token_q | service_reissue) & (!(blk44000000_r0_take_0 | blk44000000_r0_take_1)));
    if (!rst_n) blk44000001_r0_token_q <= 1'd0;
    else blk44000001_r0_token_q <= ((blk44000000_r0_take_1 | blk44000005_r0_live) | (blk44000001_r0_token_q & (!blk44000001_r0_c0_commit)));
    if (!rst_n) blk44000002_r0_token_q <= 1'd0;
    else blk44000002_r0_token_q <= ((blk44000001_r0_c0_commit | blk44000004_r0_take_0) | (blk44000002_r0_token_q & (!blk44000002_r0_live)));
    if (!rst_n) blk44000004_r0_token_q <= 1'd0;
    else blk44000004_r0_token_q <= (blk44000000_r0_take_0 | (blk44000004_r0_token_q & (!(blk44000004_r0_take_0 | blk44000004_r0_take_1))));
    if (!rst_n) blk44000005_r0_token_q <= 1'd0;
    else blk44000005_r0_token_q <= (blk44000004_r0_take_1 | (blk44000005_r0_token_q & (!blk44000005_r0_live)));
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= (((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!((blk44000000_r0_take_1 | blk44000004_r0_take_0) | blk44000004_r0_take_1))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q <= ((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk44000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!((blk44000000_r0_take_1 | blk44000004_r0_take_0) | blk44000004_r0_take_1))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0)))));
    if (!rst_n) stream_capture_b4_c0_p1_full_r0 <= 1'd0;
    else stream_capture_b4_c0_p1_full_r0 <= (((stream_capture_b4_c0_p1_full_r0 | stream_capture_b4_c0_p1_take_r0) & (!(blk44000004_r0_take_0 | blk44000005_r0_live))) | (stream_capture_b4_c0_p1_full_r0 & stream_capture_b4_c0_p1_take_r0));
    if (!rst_n) stream_capture_b4_c0_p1_acquired_q <= 1'd0;
    else stream_capture_b4_c0_p1_acquired_q <= ((stream_capture_b4_c0_p1_acquired_q | stream_capture_b4_c0_p1_take_r0) & (!blk44000000_r0_take_0));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((endpoint1_ready & (!endpoint1_handshake)) | (((!((stream_capture_b4_c0_p1_acquired_q | stream_capture_b4_c0_p1_take_r0) & (!blk44000000_r0_take_0))) & (blk44000004_r0_live | blk44000000_r0_take_0)) & (!(((stream_capture_b4_c0_p1_full_r0 | stream_capture_b4_c0_p1_take_r0) & (!(blk44000004_r0_take_0 | blk44000005_r0_live))) | (stream_capture_b4_c0_p1_full_r0 & stream_capture_b4_c0_p1_take_r0)))));
    if (!rst_n) scalar_stage_r0 <= 5'd0;
    else scalar_stage_r0 <= ((blk44000000_r0_reset | blk44000004_r0_reset) ? 5'd0 : (((blk44000000_r0_live & (blk44000000_r0_step & (!blk44000000_r0_c1_active))) | (blk44000004_r0_live & (blk44000004_r0_step & (!blk44000004_r0_c18_active)))) ? (scalar_stage_r0 + 5'd1) : scalar_stage_r0));
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, blk44000001_r0_c0_commit} + {{1{1'b0}}, blk44000004_r0_c18_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p2_one_writer");
end
`endif
`endif

// Architectural write networks (one-hot per context row)
wire arch_r4108_c0_we = ((blk44000000_r0_live && blk44000000_r0_take_1) || blk44000005_r0_live);
reg [31:0] arch_wd_r4108_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk44000000_r0_live && (blk44000000_r0_take_1))): arch_wd_r4108_c0 = (arch_r4146);
        ((blk44000005_r0_live && (blk44000005_r0_live))): arch_wd_r4108_c0 = (phi_resize_b5_r4108_to_b1_e0_use_e0);
        default: arch_wd_r4108_c0 = 'bx;
    endcase
end
wire arch_r4109_c0_we = ((blk44000000_r0_live && blk44000000_r0_take_1) || blk44000005_r0_live);
reg [31:0] arch_wd_r4109_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk44000000_r0_live && (blk44000000_r0_take_1))): arch_wd_r4109_c0 = (arch_r4147);
        ((blk44000005_r0_live && (blk44000005_r0_live))): arch_wd_r4109_c0 = (direct_out_b44000005_c0_s72_use_e0_exclude_c0_s72);
        default: arch_wd_r4109_c0 = 'bx;
    endcase
end
wire arch_r4110_c0_we = ((blk44000000_r0_live && blk44000000_r0_take_1) || blk44000005_r0_live);
reg [31:0] arch_wd_r4110_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk44000000_r0_live && (blk44000000_r0_take_1))): arch_wd_r4110_c0 = (arch_r4148);
        ((blk44000005_r0_live && (blk44000005_r0_live))): arch_wd_r4110_c0 = (direct_out_b44000005_c0_s73_use_e0_exclude_c0_s73);
        default: arch_wd_r4110_c0 = 'bx;
    endcase
end
wire arch_r4111_c0_we = ((blk44000000_r0_live && blk44000000_r0_take_1) || blk44000005_r0_live);
reg [31:0] arch_wd_r4111_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk44000000_r0_live && (blk44000000_r0_take_1))): arch_wd_r4111_c0 = (arch_r4149);
        ((blk44000005_r0_live && (blk44000005_r0_live))): arch_wd_r4111_c0 = (direct_out_b44000005_c0_s74_use_e0_exclude_c0_s74);
        default: arch_wd_r4111_c0 = 'bx;
    endcase
end
wire arch_r4112_c0_we = ((blk44000000_r0_live && blk44000000_r0_take_1) || blk44000005_r0_live);
reg [31:0] arch_wd_r4112_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk44000000_r0_live && (blk44000000_r0_take_1))): arch_wd_r4112_c0 = (arch_r4150);
        ((blk44000005_r0_live && (blk44000005_r0_live))): arch_wd_r4112_c0 = (direct_out_b44000005_c0_s71_use_e0_exclude_c0_s71);
        default: arch_wd_r4112_c0 = 'bx;
    endcase
end
wire arch_r4113_c0_we = ((blk44000000_r0_live && blk44000000_r0_take_1) || blk44000005_r0_live);
reg [31:0] arch_wd_r4113_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk44000000_r0_live && (blk44000000_r0_take_1))): arch_wd_r4113_c0 = (arch_r4151);
        ((blk44000005_r0_live && (blk44000005_r0_live))): arch_wd_r4113_c0 = (32'd0);
        default: arch_wd_r4113_c0 = 'bx;
    endcase
end
wire arch_r4114_c0_we = ((blk44000000_r0_live && blk44000000_r0_take_1) || blk44000005_r0_live);
reg [31:0] arch_wd_r4114_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk44000000_r0_live && (blk44000000_r0_take_1))): arch_wd_r4114_c0 = (arch_r4152);
        ((blk44000005_r0_live && (blk44000005_r0_live))): arch_wd_r4114_c0 = (32'd0);
        default: arch_wd_r4114_c0 = 'bx;
    endcase
end
wire arch_r4115_c0_we = ((blk44000000_r0_live && blk44000000_r0_take_1) || blk44000005_r0_live);
reg [31:0] arch_wd_r4115_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk44000000_r0_live && (blk44000000_r0_take_1))): arch_wd_r4115_c0 = (arch_r4153);
        ((blk44000005_r0_live && (blk44000005_r0_live))): arch_wd_r4115_c0 = (32'd0);
        default: arch_wd_r4115_c0 = 'bx;
    endcase
end
wire arch_r4116_c0_we = ((blk44000000_r0_live && blk44000000_r0_take_1) || blk44000005_r0_live);
reg [31:0] arch_wd_r4116_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk44000000_r0_live && (blk44000000_r0_take_1))): arch_wd_r4116_c0 = (arch_r4154);
        ((blk44000005_r0_live && (blk44000005_r0_live))): arch_wd_r4116_c0 = (32'd0);
        default: arch_wd_r4116_c0 = 'bx;
    endcase
end
wire arch_r4117_c0_we = ((blk44000000_r0_live && blk44000000_r0_take_1) || blk44000005_r0_live);
reg [31:0] arch_wd_r4117_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk44000000_r0_live && (blk44000000_r0_take_1))): arch_wd_r4117_c0 = (arch_r4096);
        ((blk44000005_r0_live && (blk44000005_r0_live))): arch_wd_r4117_c0 = (32'd3);
        default: arch_wd_r4117_c0 = 'bx;
    endcase
end
wire arch_r4134_c0_we = (blk44000004_r0_live && blk44000004_commit[10]);
wire arch_r4135_c0_we = (blk44000004_r0_live && blk44000004_commit[11]);
wire [31:0] arch_wd_r4135_c0 = {{14{fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_y[17]}}, fu_c0_int_shift__w18__s18__u3__a5f0p0p1p2__VLUT41_0_y};
wire arch_r4136_c0_we = (blk44000004_r0_live && blk44000004_commit[0]);
wire arch_r4137_c0_we = (blk44000004_r0_live && blk44000004_commit[0]);

// Local completion-value write enables
wire [19:0] lreg_b44000004_c12_s8_8_wd = direct_out_b44000004_c12_s8_use_e12_exclude_c12_s8[19:0];

always @(posedge clk) begin
    if (!rst_n) begin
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
    end else begin
        if (blk44000000_r0_live) begin
        end
        if (blk44000001_r0_live) begin
        end
        if (blk44000002_r0_live) begin
        end
        if (blk44000004_r0_live) begin
        end
        if (blk44000005_r0_live) begin
        end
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
        if (blk44000000_r0_take_0) begin
        end
        if (blk44000000_r0_take_1) begin
        end
        if (blk44000001_r0_c0_commit) begin
        end
        if (blk44000002_r0_live) begin
        end
        if (blk44000004_r0_take_0) begin
        end
        if (blk44000004_r0_take_1) begin
        end
        if (blk44000005_r0_live) begin
        end
    end
    if (stream_capture_b0_c0_p0_write) arch_r4096 <= blk44000000_write_1_0_4096_data;
    if (arch_r4134_c0_we) arch_r4134 <= direct_out_b44000004_c10_s25_use_e10_exclude_c10_s25;
    if (arch_r4135_c0_we) arch_r4135 <= arch_wd_r4135_c0;
    if (arch_r4136_c0_we) arch_r4136 <= direct_out_b44000004_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4137_c0_we) arch_r4137 <= direct_out_b44000004_c0_s3_use_e0_exclude_c0_s3;
    if (stream_capture_b0_c0_p0_write) arch_r4146 <= blk44000000_write_1_0_4146_data;
    if (stream_capture_b0_c0_p0_write) arch_r4147 <= blk44000000_write_1_0_4147_data;
    if (stream_capture_b0_c0_p0_write) arch_r4148 <= blk44000000_write_1_0_4148_data;
    if (stream_capture_b0_c0_p0_write) arch_r4149 <= blk44000000_write_1_0_4149_data;
    if (stream_capture_b0_c0_p0_write) arch_r4150 <= blk44000000_write_1_0_4150_data;
    if (stream_capture_b0_c0_p0_write) arch_r4151 <= blk44000000_write_1_0_4151_data;
    if (stream_capture_b0_c0_p0_write) arch_r4152 <= blk44000000_write_1_0_4152_data;
    if (stream_capture_b0_c0_p0_write) arch_r4153 <= blk44000000_write_1_0_4153_data;
    if (stream_capture_b0_c0_p0_write) arch_r4154 <= blk44000000_write_1_0_4154_data;
    if (stream_capture_b4_c0_p1_write) arch_r4155 <= blk44000004_write_1_0_4155_data;
    if (stream_capture_b4_c0_p1_write) arch_r4156 <= blk44000004_write_1_0_4156_data;
    if (stream_capture_b4_c0_p1_write) arch_r4157 <= blk44000004_write_1_0_4157_data;
    if (stream_capture_b4_c0_p1_write) arch_r4158 <= blk44000004_write_1_0_4158_data;
    if (stream_capture_b4_c0_p1_write) arch_r4159 <= blk44000004_write_1_0_4159_data;
    if (stream_capture_b4_c0_p1_write) arch_r4160 <= blk44000004_write_1_0_4160_data;
    if (stream_capture_b4_c0_p1_write) arch_r4161 <= blk44000004_write_1_0_4161_data;
    if (stream_capture_b4_c0_p1_write) arch_r4162 <= blk44000004_write_1_0_4162_data;
    if (stream_capture_b4_c0_p1_write) arch_r4163 <= blk44000004_write_1_0_4163_data;
    if (stream_capture_b4_c0_p1_write) arch_r4164 <= blk44000004_write_1_0_4164_data;
    if (stream_capture_b4_c0_p1_write) arch_r4165 <= blk44000004_write_1_0_4165_data;
    if (stream_capture_b4_c0_p1_write) arch_r4166 <= blk44000004_write_1_0_4166_data;
    if (stream_capture_b4_c0_p1_write) arch_r4167 <= blk44000004_write_1_0_4167_data;
    if (stream_capture_b4_c0_p1_write) arch_r4168 <= blk44000004_write_1_0_4168_data;
    if (stream_capture_b4_c0_p1_write) arch_r4169 <= blk44000004_write_1_0_4169_data;
    if (stream_capture_b4_c0_p1_write) arch_r4170 <= blk44000004_write_1_0_4170_data;
    if (stream_capture_b4_c0_p1_write) arch_r4171 <= blk44000004_write_1_0_4171_data;
    if (stream_capture_b4_c0_p1_write) arch_r4172 <= blk44000004_write_1_0_4172_data;
    if (stream_capture_b4_c0_p1_write) arch_r4173 <= blk44000004_write_1_0_4173_data;
    if (stream_capture_b4_c0_p1_write) arch_r4174 <= blk44000004_write_1_0_4174_data;
    if (stream_capture_b4_c0_p1_write) arch_r4175 <= blk44000004_write_1_0_4175_data;
    if (stream_capture_b4_c0_p1_write) arch_r4176 <= blk44000004_write_1_0_4176_data;
    if (stream_capture_b4_c0_p1_write) arch_r4177 <= blk44000004_write_1_0_4177_data;
    if (stream_capture_b4_c0_p1_write) arch_r4178 <= blk44000004_write_1_0_4178_data;
end

always @(posedge clk) begin
    if (capture_b4_c0_s0_enable_source_issue) lreg_b44000004_c0_s0_0 <= direct_out_b44000004_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b4_c0_s2_enable_source_issue) lreg_b44000004_c0_s2_2 <= direct_out_b44000004_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b4_c0_s6_enable_source_issue) lreg_b44000004_c0_s6_6 <= direct_out_b44000004_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b4_c1_s6_enable_source_issue) lreg_b44000004_c1_s6_6 <= direct_out_b44000004_c1_s6_use_e1_exclude_c1_s6;
    if (capture_b4_c1_s7_enable_source_issue) lreg_b44000004_c1_s7_7 <= direct_out_b44000004_c1_s7_use_e1_exclude_c1_s7;
    if (capture_b4_c1_s8_enable_source_issue) lreg_b44000004_c1_s8_8 <= direct_out_b44000004_c1_s8_use_e1_exclude_c1_s8;
    if (capture_b4_c1_s9_enable_source_issue) lreg_b44000004_c1_s9_9 <= direct_out_b44000004_c1_s9_use_e1_exclude_c1_s9;
    if (capture_b4_c1_s67_enable_source_issue) lreg_b44000004_c1_s67_67 <= direct_out_b44000004_c1_s67_use_e1_exclude_c1_s67;
    if (capture_b4_c1_s72_enable_source_issue) lreg_b44000004_c1_s72_72 <= direct_out_b44000004_c1_s72_use_e1_exclude_c1_s72;
    if (capture_b4_c1_s77_enable_source_issue) lreg_b44000004_c1_s77_77 <= direct_out_b44000004_c1_s77_use_e1_exclude_c1_s77;
    if (capture_b4_c1_s82_enable_source_issue) lreg_b44000004_c1_s82_82 <= direct_out_b44000004_c1_s82_use_e1_exclude_c1_s82;
    if (capture_b4_c1_s87_enable_source_issue) lreg_b44000004_c1_s87_87 <= direct_out_b44000004_c1_s87_use_e1_exclude_c1_s87;
    if (capture_b4_c1_s92_enable_source_issue) lreg_b44000004_c1_s92_92 <= direct_out_b44000004_c1_s92_use_e1_exclude_c1_s92;
    if (capture_b4_c1_s97_enable_source_issue) lreg_b44000004_c1_s97_97 <= direct_out_b44000004_c1_s97_use_e1_exclude_c1_s97;
    if (capture_b4_c1_s98_enable_source_issue) lreg_b44000004_c1_s98_98 <= direct_out_b44000004_c1_s98_use_e1_exclude_c1_s98;
    if (capture_b4_c2_s8_enable_source_issue) lreg_b44000004_c2_s8_8 <= direct_out_b44000004_c2_s8_use_e2_exclude_c2_s8;
    if (capture_b4_c2_s9_enable_source_issue) lreg_b44000004_c2_s9_9 <= direct_out_b44000004_c2_s9_use_e2_exclude_c2_s9;
    if (capture_b4_c3_s6_enable_source_issue) lreg_b44000004_c3_s6_6 <= direct_out_b44000004_c3_s6_use_e3_exclude_c3_s6;
    if (capture_b4_c3_s7_enable_source_issue) lreg_b44000004_c3_s7_7 <= direct_out_b44000004_c3_s7_use_e3_exclude_c3_s7;
    if (capture_b4_c3_s8_enable_source_issue) lreg_b44000004_c3_s8_8 <= direct_out_b44000004_c3_s8_use_e3_exclude_c3_s8;
    if (capture_b4_c3_s9_enable_source_issue) lreg_b44000004_c3_s9_9 <= direct_out_b44000004_c3_s9_use_e3_exclude_c3_s9;
    if (capture_b4_c4_s8_enable_source_issue) lreg_b44000004_c4_s8_8 <= direct_out_b44000004_c4_s8_use_e4_exclude_c4_s8;
    if (capture_b4_c4_s9_enable_source_issue) lreg_b44000004_c4_s9_9 <= direct_out_b44000004_c4_s9_use_e4_exclude_c4_s9;
    if (capture_b4_c5_s6_enable_source_issue) lreg_b44000004_c5_s6_6 <= direct_out_b44000004_c5_s6_use_e5_exclude_c5_s6;
    if (capture_b4_c5_s7_enable_source_issue) lreg_b44000004_c5_s7_7 <= direct_out_b44000004_c5_s7_use_e5_exclude_c5_s7;
    if (capture_b4_c5_s8_enable_source_issue) lreg_b44000004_c5_s8_8 <= direct_out_b44000004_c5_s8_use_e5_exclude_c5_s8;
    if (capture_b4_c5_s9_enable_source_issue) lreg_b44000004_c5_s9_9 <= direct_out_b44000004_c5_s9_use_e5_exclude_c5_s9;
    if (capture_b4_c6_s8_enable_source_issue) lreg_b44000004_c6_s8_8 <= direct_out_b44000004_c6_s8_use_e6_exclude_c6_s8;
    if (capture_b4_c6_s9_enable_source_issue) lreg_b44000004_c6_s9_9 <= direct_out_b44000004_c6_s9_use_e6_exclude_c6_s9;
    if (capture_b4_c7_s6_enable_source_issue) lreg_b44000004_c7_s6_6 <= direct_out_b44000004_c7_s6_use_e7_exclude_c7_s6;
    if (capture_b4_c7_s7_enable_source_issue) lreg_b44000004_c7_s7_7 <= direct_out_b44000004_c7_s7_use_e7_exclude_c7_s7;
    if (capture_b4_c7_s8_enable_source_issue) lreg_b44000004_c7_s8_8 <= direct_out_b44000004_c7_s8_use_e7_exclude_c7_s8;
    if (capture_b4_c7_s9_enable_source_issue) lreg_b44000004_c7_s9_9 <= direct_out_b44000004_c7_s9_use_e7_exclude_c7_s9;
    if (capture_b4_c8_s8_enable_source_issue) lreg_b44000004_c8_s8_8 <= direct_out_b44000004_c8_s8_use_e8_exclude_c8_s8;
    if (capture_b4_c8_s9_enable_source_issue) lreg_b44000004_c8_s9_9 <= direct_out_b44000004_c8_s9_use_e8_exclude_c8_s9;
    if (capture_b4_c9_s6_enable_source_issue) lreg_b44000004_c9_s6_6 <= direct_out_b44000004_c9_s6_use_e9_exclude_c9_s6;
    if (capture_b4_c9_s7_enable_source_issue) lreg_b44000004_c9_s7_7 <= direct_out_b44000004_c9_s7_use_e9_exclude_c9_s7;
    if (capture_b4_c9_s8_enable_source_issue) lreg_b44000004_c9_s8_8 <= direct_out_b44000004_c9_s8_use_e9_exclude_c9_s8;
    if (capture_b4_c9_s9_enable_source_issue) lreg_b44000004_c9_s9_9 <= direct_out_b44000004_c9_s9_use_e9_exclude_c9_s9;
    if (capture_b4_c10_s17_enable_source_issue) lreg_b44000004_c10_s17_17 <= direct_out_b44000004_c10_s17_use_e10_exclude_c10_s17;
    if (capture_b4_c10_s18_enable_source_issue) lreg_b44000004_c10_s18_18 <= direct_out_b44000004_c10_s18_use_e10_exclude_c10_s18;
    if (capture_b4_c10_s19_enable_source_issue) lreg_b44000004_c10_s19_19 <= direct_out_b44000004_c10_s19_use_e10_exclude_c10_s19;
    if (capture_b4_c10_s20_enable_source_issue) lreg_b44000004_c10_s20_20 <= direct_out_b44000004_c10_s20_use_e10_exclude_c10_s20;
    if (capture_b4_c10_s21_enable_source_issue) lreg_b44000004_c10_s21_21 <= direct_out_b44000004_c10_s21_use_e10_exclude_c10_s21;
    if (capture_b4_c10_s23_enable_source_issue) lreg_b44000004_c10_s23_23 <= direct_out_b44000004_c10_s23_use_e10_exclude_c10_s23;
    if (capture_b4_c10_s25_enable_source_issue) lreg_b44000004_c10_s25_25 <= direct_out_b44000004_c10_s25_use_e10_exclude_c10_s25;
    if (capture_b4_c10_s26_enable_source_issue) lreg_b44000004_c10_s26_26 <= direct_out_b44000004_c10_s26_use_e10_exclude_c10_s26;
    if (capture_b4_c11_s4_enable_source_issue) lreg_b44000004_c11_s4_4 <= direct_out_b44000004_c11_s4_use_e11_exclude_c11_s4;
    if (capture_b4_c11_s18_enable_source_issue) lreg_b44000004_c11_s18_18 <= direct_out_b44000004_c11_s18_use_e11_exclude_c11_s18;
    if (capture_b4_c11_s37_enable_source_issue) lreg_b44000004_c11_s37_37 <= direct_out_b44000004_c11_s37_use_e11_exclude_c11_s37;
    if (capture_b4_c11_s50_enable_source_issue) lreg_b44000004_c11_s50_50 <= direct_out_b44000004_c11_s50_use_e11_exclude_c11_s50;
    if (capture_b4_c11_s59_enable_source_issue) lreg_b44000004_c11_s59_59 <= direct_out_b44000004_c11_s59_use_e11_exclude_c11_s59;
    if (capture_b4_c11_s68_enable_source_issue) lreg_b44000004_c11_s68_68 <= direct_out_b44000004_c11_s68_use_e11_exclude_c11_s68;
    if (capture_b4_c11_s77_enable_source_issue) lreg_b44000004_c11_s77_77 <= direct_out_b44000004_c11_s77_use_e11_exclude_c11_s77;
    if (capture_b4_c11_s86_enable_source_issue) lreg_b44000004_c11_s86_86 <= direct_out_b44000004_c11_s86_use_e11_exclude_c11_s86;
    if (capture_b4_c11_s97_enable_source_issue) lreg_b44000004_c11_s97_97 <= direct_out_b44000004_c11_s97_use_e11_exclude_c11_s97;
    if (capture_b4_c11_s98_enable_source_issue) lreg_b44000004_c11_s98_98 <= direct_out_b44000004_c11_s98_use_e11_exclude_c11_s98;
    if (capture_b4_c12_s2_enable_source_issue) lreg_b44000004_c12_s2_2 <= direct_out_b44000004_c12_s2_use_e12_exclude_c12_s2;
    if (capture_b4_c12_s8_enable_source_issue) lreg_b44000004_c12_s8_8 <= lreg_b44000004_c12_s8_8_wd;
    if (capture_b4_c12_s9_enable_source_issue) lreg_b44000004_c12_s9_9 <= direct_out_b44000004_c12_s9_use_e12_exclude_c12_s9;
    if (capture_b4_c12_s10_enable_source_issue) lreg_b44000004_c12_s10_10 <= direct_out_b44000004_c12_s10_use_e12_exclude_c12_s10;
    if (capture_b4_c13_s8_enable_source_issue) lreg_b44000004_c13_s8_8 <= direct_out_b44000004_c13_s8_use_e13_exclude_c13_s8;
    if (capture_b4_c13_s12_enable_source_issue) lreg_b44000004_c13_s12_12 <= direct_out_b44000004_c13_s12_use_e13_exclude_c13_s12;
    if (capture_b4_c13_s13_enable_source_issue) lreg_b44000004_c13_s13_13 <= direct_out_b44000004_c13_s13_use_e13_exclude_c13_s13;
    if (capture_b4_c13_s16_enable_source_issue) lreg_b44000004_c13_s16_16 <= direct_out_b44000004_c13_s16_use_e13_exclude_c13_s16;
    if (capture_b4_c14_s7_enable_source_issue) lreg_b44000004_c14_s7_7 <= direct_out_b44000004_c14_s7_use_e14_exclude_c14_s7;
    if (capture_b4_c14_s11_enable_source_issue) lreg_b44000004_c14_s11_11 <= direct_out_b44000004_c14_s11_use_e14_exclude_c14_s11;
    if (capture_b4_c14_s12_enable_source_issue) lreg_b44000004_c14_s12_12 <= direct_out_b44000004_c14_s12_use_e14_exclude_c14_s12;
    if (capture_b4_c14_s15_enable_source_issue) lreg_b44000004_c14_s15_15 <= direct_out_b44000004_c14_s15_use_e14_exclude_c14_s15;
    if (capture_b4_c15_s11_enable_source_issue) lreg_b44000004_c15_s11_11 <= direct_out_b44000004_c15_s11_use_e15_exclude_c15_s11;
    if (capture_b4_c15_s12_enable_source_issue) lreg_b44000004_c15_s12_12 <= direct_out_b44000004_c15_s12_use_e15_exclude_c15_s12;
    if (capture_b4_c15_s15_enable_source_issue) lreg_b44000004_c15_s15_15 <= direct_out_b44000004_c15_s15_use_e15_exclude_c15_s15;
    if (capture_b4_c16_s11_enable_source_issue) lreg_b44000004_c16_s11_11 <= direct_out_b44000004_c16_s11_use_e16_exclude_c16_s11;
    if (capture_b4_c16_s12_enable_source_issue) lreg_b44000004_c16_s12_12 <= direct_out_b44000004_c16_s12_use_e16_exclude_c16_s12;
    if (capture_b4_c16_s15_enable_source_issue) lreg_b44000004_c16_s15_15 <= direct_out_b44000004_c16_s15_use_e16_exclude_c16_s15;
    if (capture_b4_c17_s15_enable_source_issue) lreg_b44000004_c17_s15_15 <= direct_out_b44000004_c17_s15_use_e17_exclude_c17_s15;
end

endmodule
