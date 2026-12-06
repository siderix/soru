// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f31_d1000000048_service1_start (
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
    output [15:0] stream_pin_endpoint0_field0,
    output [15:0] stream_pin_endpoint0_field1,
    output [15:0] stream_pin_endpoint0_field2,
    output [15:0] stream_pin_endpoint0_field3,
    output [15:0] stream_pin_endpoint0_field4,
    input [15:0] stream_pin_endpoint0_ingress0,
    input [15:0] stream_pin_endpoint0_ingress1,
    input [15:0] stream_pin_endpoint0_ingress2,
    input [15:0] stream_pin_endpoint0_ingress3,
    input [15:0] stream_pin_endpoint0_ingress4,
    output stream_pin_endpoint1_available,
    output stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    output stream_pin_endpoint1_drained,
    output stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    input stream_pin_endpoint1_peer,
    output [23:0] stream_pin_endpoint1_field0,
    output [23:0] stream_pin_endpoint1_field1,
    input [23:0] stream_pin_endpoint1_ingress0,
    input [23:0] stream_pin_endpoint1_ingress1,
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
    string siderix_stream_bins;
    string siderix_stream_output;
    `endif
    // M14 kernel interface contract:
//   param `commands` (in, stream [80b, 5 field(s), 10B storage], axis, data=80b) → stream `commands`
//   param `bins` (in, stream [48b, 2 field(s), 6B storage], axis, data=48b) → stream `bins`
//   param `output` (out, stream [48b, 2 field(s), 6B storage], axis, data=48b) → stream `output`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk37000001_admission_first_q = 1'd1;
reg blk37000001_token_first_s0 = 1'd0;
reg blk37000001_token_first_s1 = 1'd0;
reg blk37000001_token_first_s2 = 1'd0;
reg blk37000001_token_first_s3 = 1'd0;
reg blk37000001_token_last_token_s0 = 1'd0;
reg blk37000001_token_last_token_s1 = 1'd0;
reg blk37000001_token_last_token_s2 = 1'd0;
reg blk37000001_token_last_token_s3 = 1'd0;
reg blk37000001_r0_pending_q = 1'd1;
reg blk37000004_admission_first_q = 1'd1;
reg blk37000004_token_first_s0 = 1'd0;
reg blk37000004_token_first_s1 = 1'd0;
reg blk37000004_token_last_token_s0 = 1'd0;
reg blk37000004_token_last_token_s1 = 1'd0;
reg blk37000004_r0_pending_q = 1'd1;
reg scalar_egress_pending_q = 1'd0;
reg blk37000000_r0_token_q = 1'd0;
reg blk37000001_r0_token_q = 1'd0;
reg [3:0] blk37000001_valid_q = 4'd0;
reg [31:0] blk37000001_admission_index_q = 32'd0;
reg blk37000001_admission_started_q = 1'd0;
reg [17:0] pipeline_b1_v4123_g1_q = 18'd0;
reg [17:0] pipeline_b1_v4123_g2_q = 18'd0;
reg [17:0] pipeline_b1_v4124_g1_q = 18'd0;
reg [17:0] pipeline_b1_v4124_g2_q = 18'd0;
reg blk37000002_r0_token_q = 1'd0;
reg blk37000003_r0_token_q = 1'd0;
reg blk37000004_r0_token_q = 1'd0;
reg [1:0] blk37000004_valid_q = 2'd0;
reg [31:0] blk37000004_admission_index_q = 32'd0;
reg blk37000004_admission_started_q = 1'd0;
reg blk37000005_r0_token_q = 1'd0;
reg blk37000006_r0_token_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b1_c0_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_reserved_b4_p2 = 1'd0;
reg scalar_stage_r0 = 1'd0;
reg [1:0] capture_b1_c0_s2_enable_source_r0_next_q = 2'd0;
reg [1:0] capture_b1_c0_s2_enable_source_r0_age0_q = 2'd0;
reg [1:0] capture_b1_c0_s2_enable_source_r0_age1_q = 2'd0;
reg [1:0] capture_b1_c0_s2_enable_source_r0_age2_q = 2'd0;
reg capture_b1_c1_s0_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s0_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s0_enable_source_r0_age1_q = 1'd0;
reg capture_b1_c1_s1_enable_source_r0_next_q = 1'd0;
reg capture_b1_c1_s1_enable_source_r0_age0_q = 1'd0;
reg capture_b1_c1_s1_enable_source_r0_age1_q = 1'd0;
reg [11:0] pipeline_b1_v4103_g0_q = 12'd0;
reg [11:0] pipeline_b4_v4105_g0_q = 12'd0;
reg [13:0] pipeline_b4_v4106_g0_q = 14'd0;
reg [13:0] pipeline_b4_v4107_g0_q = 14'd0;
reg [17:0] pipeline_b1_v4123_g0_q = 18'd0;
reg [17:0] pipeline_b1_v4124_g0_q = 18'd0;
wire scalar_entry_available = (!(((((((blk37000000_r0_token_q | blk37000001_r0_token_q) | blk37000002_r0_token_q) | blk37000003_r0_token_q) | blk37000004_r0_token_q) | blk37000005_r0_token_q) | blk37000006_r0_token_q) | scalar_egress_pending_q));
wire blk37000000_r0_live;
wire blk37000000_r0_c0_active = (blk37000000_r0_live & (!scalar_stage_r0));
wire blk37000000_r0_c1_active = (blk37000000_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk37000000_r0_c2_active = (blk37000000_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk37000000_r0_c0_commit;
wire [2:0] blk37000000_commit = {blk37000000_r0_c2_active, blk37000000_r0_c1_active, blk37000000_r0_c0_commit};
wire [31:0] blk37000001_admission_next_use_e0 = ((blk37000001_admission_started_q ? blk37000001_admission_index_q : 32'd0) + 32'd1);
wire blk37000001_admission_last_use_e0 = (!($signed(blk37000001_admission_next_use_e0) < $signed(32'd4096)));
wire blk37000001_admission_first = blk37000001_admission_first_q;
wire blk37000001_r0_admit;
wire blk37000001_r0_preparation_next;
wire blk37000001_r0_drain_last = blk37000001_token_last_token_s2;
wire blk37000001_r0_live = blk37000001_r0_token_q;
wire blk37000001_r0_c1_active = (blk37000001_r0_live & (((blk37000001_valid_q >> 2'd0) & 1'b1) != 1'b0));
wire blk37000001_r0_c2_active = (blk37000001_r0_live & (((blk37000001_valid_q >> 2'd1) & 1'b1) != 1'b0));
wire blk37000001_r0_c3_active = (blk37000001_r0_live & (((blk37000001_valid_q >> 2'd2) & 1'b1) != 1'b0));
wire blk37000001_r0_c4_active = (blk37000001_r0_live & (((blk37000001_valid_q >> 2'd3) & 1'b1) != 1'b0));
wire blk37000001_r0_c0_selected = (blk37000001_r0_admit & blk37000001_r0_live);
wire blk37000001_r0_c1_selected = (blk37000001_r0_c1_active & blk37000001_r0_live);
wire blk37000001_r0_c2_selected = (blk37000001_r0_c2_active & blk37000001_r0_live);
wire blk37000001_c3_token_last = blk37000001_token_last_token_s2;
wire blk37000001_r0_c3_selected = (blk37000001_r0_c3_active & blk37000001_r0_live);
wire blk37000001_r0_c4_selected = (blk37000001_r0_c4_active & blk37000001_r0_live);
wire [4:0] blk37000001_commit = {blk37000001_r0_c4_selected, blk37000001_r0_c3_selected, blk37000001_r0_c2_selected, blk37000001_r0_c1_selected, blk37000001_r0_c0_selected};
wire [11:0] pipeline_b1_v4103_g0_read_e0_w12u = (blk37000001_admission_first ? 12'd0 : pipeline_b1_v4103_g0_q);
wire [12:0] direct_out_b37000001_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, pipeline_b1_v4103_g0_read_e0_w12u} + 13'd1);
wire [12:0] direct_out_b37000001_c0_s1_use_e0_exclude_c0_s1;
wire [12:0] direct_out_b37000001_c0_s2_use_e0_exclude_c0_s2 = ({{1{(($signed(direct_out_b37000001_c0_s1_use_e0_exclude_c0_s1[11:0]) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b37000001_c0_s1_use_e0_exclude_c0_s1[11:0]} & 13'd4095);
wire [17:0] pipeline_b1_v4124_g0_read_e1_w18s = pipeline_b1_v4124_g0_q;
wire [17:0] pipeline_b1_v4123_g0_read_e1_w18s = pipeline_b1_v4123_g0_q;
wire [20:0] direct_out_b37000001_c3_s0_use_e3_exclude_c3_s0;
wire [31:0] store_b1_c3_s2_payload_use_e3 = {{{11{(($signed(direct_out_b37000001_c3_s0_use_e3_exclude_c3_s0) < 21'sd0) ? 1'b1 : 1'b0)}}, direct_out_b37000001_c3_s0_use_e3_exclude_c3_s0}};
wire [20:0] direct_out_b37000001_c3_s3_use_e3_exclude_c3_s3;
wire [31:0] store_b1_c3_s5_payload_use_e3 = {{{11{(($signed(direct_out_b37000001_c3_s3_use_e3_exclude_c3_s3) < 21'sd0) ? 1'b1 : 1'b0)}}, direct_out_b37000001_c3_s3_use_e3_exclude_c3_s3}};
wire [3:0] blk37000001_valid_next_use_e0 = (((blk37000001_valid_q & (4'd15 ^ ({{3{1'b0}}, blk37000001_r0_c3_selected} << 2))) << 1) | {{3{1'b0}}, blk37000001_r0_admit});
wire [11:0] pipeline_b1_v4103_g0_data = direct_out_b37000001_c0_s0_use_e0_exclude_c0_s0[11:0];
wire [17:0] pipeline_b1_v4123_g0_last = pipeline_b1_v4123_g2_q;
wire [17:0] pipeline_b1_v4124_g0_last = pipeline_b1_v4124_g2_q;
wire blk37000002_r0_live = blk37000002_r0_token_q;
wire blk37000002_c0_branch_use_e0;
wire blk37000003_r0_live = blk37000003_r0_token_q;
wire [31:0] blk37000004_admission_next_use_e0;
wire blk37000004_admission_last_use_e0 = (!($signed(32'd0) < $signed(blk37000004_admission_next_use_e0)));
wire blk37000004_admission_first = blk37000004_admission_first_q;
wire blk37000004_r0_preparation;
wire blk37000004_r0_admit;
wire blk37000004_r0_drain_last = blk37000004_token_last_token_s0;
wire blk37000004_r0_live = blk37000004_r0_token_q;
wire blk37000004_r0_c1_active = (blk37000004_r0_live & (((blk37000004_valid_q >> 1'd0) & 1'b1) != 1'b0));
wire blk37000004_r0_c2_active = (blk37000004_r0_live & (((blk37000004_valid_q >> 1'd1) & 1'b1) != 1'b0));
wire blk37000004_r0_c0_selected = (blk37000004_r0_admit & blk37000004_r0_live);
wire blk37000004_r0_c1_selected = (blk37000004_r0_c1_active & blk37000004_r0_live);
wire blk37000004_r0_c2_selected = (blk37000004_r0_c2_active & blk37000004_r0_live);
wire [2:0] blk37000004_commit = {blk37000004_r0_c2_selected, blk37000004_r0_c1_selected, blk37000004_r0_c0_selected};
wire [11:0] pipeline_b4_v4105_g0_read_e0_w12u;
wire [11:0] direct_out_b37000004_c0_s0_use_e0_exclude_c0_s0 = (pipeline_b4_v4105_g0_read_e0_w12u + 12'd4095);
wire [13:0] pipeline_b4_v4106_g0_read_e0_w14u = (blk37000004_admission_first ? 14'd0 : pipeline_b4_v4106_g0_q);
wire [11:0] direct_out_b37000004_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, pipeline_b4_v4106_g0_read_e0_w14u} >> 2);
wire [13:0] pipeline_b4_v4107_g0_read_e0_w14u = (blk37000004_admission_first ? 14'd0 : pipeline_b4_v4107_g0_q);
wire [11:0] direct_out_b37000004_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, pipeline_b4_v4107_g0_read_e0_w14u} >> 2);
wire [13:0] direct_out_b37000004_c0_s5_use_e0_exclude_c0_s5 = (pipeline_b4_v4106_g0_read_e0_w14u + 14'd4);
wire [13:0] direct_out_b37000004_c0_s6_use_e0_exclude_c0_s6 = (pipeline_b4_v4107_g0_read_e0_w14u + 14'd4);
wire [31:0] direct_out_b37000004_c1_s0_use_e1_exclude_c1_s0;
wire [20:0] direct_out_b37000004_c1_s1_use_e1_exclude_c1_s1 = $unsigned($signed(direct_out_b37000004_c1_s0_use_e1_exclude_c1_s0) >>> 11);
wire [31:0] direct_out_b37000004_c1_s2_use_e1_exclude_c1_s2;
wire [20:0] direct_out_b37000004_c1_s3_use_e1_exclude_c1_s3 = $unsigned($signed(direct_out_b37000004_c1_s2_use_e1_exclude_c1_s2) >>> 11);
wire [1:0] blk37000004_valid_next_use_e0 = (((blk37000004_valid_q & (2'd3 ^ {{1{1'b0}}, blk37000004_r0_c1_selected})) << 1) | {{1{1'b0}}, blk37000004_r0_admit});
wire blk37000005_r0_live = blk37000005_r0_token_q;
wire blk37000006_r0_live = blk37000006_r0_token_q;
wire blk37000001_r0_take_0 = (blk37000001_r0_c3_selected & blk37000001_r0_drain_last);
wire blk37000002_r0_take_0 = (blk37000002_r0_live & blk37000002_c0_branch_use_e0);
wire blk37000002_r0_take_1 = (blk37000002_r0_live & (!blk37000002_c0_branch_use_e0));
wire blk37000004_r0_take_0 = (blk37000004_r0_c1_selected & blk37000004_r0_drain_last);
wire service_reissue = (control_pin_launch_level & scalar_entry_available);
wire blk37000001_r0_reset = (blk37000000_r0_c1_active | blk37000001_r0_take_0);
wire blk37000001_r0_live_next = (blk37000000_r0_c1_active | (blk37000001_r0_token_q & (!blk37000001_r0_take_0)));
wire blk37000004_r0_reset = (blk37000003_r0_live | blk37000004_r0_take_0);
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_write = ((blk37000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | stream_capture_b0_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b1_c0_p1_take_r0;
wire stream_capture_b1_c0_p1_admission_ready_r0 = (stream_capture_b1_c0_p1_full_r0 | stream_capture_b1_c0_p1_take_r0);
wire input_capture_p1_next_owner = (((blk37000001_r0_preparation_next | (blk37000000_r0_live | service_reissue)) & (!((stream_capture_b1_c0_p1_full_r0 | stream_capture_b1_c0_p1_take_r0) & (!blk37000001_r0_admit)))) ? 1'd0 : input_capture_p1_owner_q);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire [23:0] stream_payload_b4_c1_p2_r0_f0;
wire [23:0] stream_payload_b4_c1_p2_r0_f1;
wire endpoint2_reserved = stream_reserved_b4_p2;
wire capture_b0_c0_s0_enable_source_issue = blk37000000_commit[0];
wire capture_b1_c0_s2_enable_source_issue = blk37000001_commit[0];
wire [1:0] capture_b1_c0_s2_enable_source_r0_next = capture_b1_c0_s2_enable_source_r0_next_q;
wire [1:0] capture_b1_c0_s2_row_read_e3_age3_r0 = capture_b1_c0_s2_enable_source_r0_age2_q;
wire [1:0] capture_b1_c0_s2_enable_source_allocated = (capture_b1_c0_s2_enable_source_issue ? capture_b1_c0_s2_enable_source_r0_next : 2'd0);
wire capture_b1_c1_s0_enable_source_issue = blk37000001_commit[1];
wire capture_b1_c1_s0_enable_source_r0_next = capture_b1_c1_s0_enable_source_r0_next_q;
wire capture_b1_c1_s0_row_read_e3_age2_r0 = capture_b1_c1_s0_enable_source_r0_age1_q;
wire capture_b1_c1_s0_enable_source_allocated = (capture_b1_c1_s0_enable_source_issue ? capture_b1_c1_s0_enable_source_r0_next : 1'd0);
wire capture_b1_c1_s1_enable_source_issue = blk37000001_commit[1];
wire capture_b1_c1_s1_enable_source_r0_next = capture_b1_c1_s1_enable_source_r0_next_q;
wire capture_b1_c1_s1_row_read_e3_age2_r0 = capture_b1_c1_s1_enable_source_r0_age1_q;
wire capture_b1_c1_s1_enable_source_allocated = (capture_b1_c1_s1_enable_source_issue ? capture_b1_c1_s1_enable_source_r0_next : 1'd0);
wire [15:0] blk37000000_write_1_0_4119_data = stream_pin_endpoint0_ingress0[15:0];
wire [15:0] blk37000000_write_1_0_4115_data = stream_pin_endpoint0_ingress1[15:0];
wire [15:0] blk37000000_write_1_0_4116_data = stream_pin_endpoint0_ingress2[15:0];
wire [15:0] blk37000000_write_1_0_4117_data = stream_pin_endpoint0_ingress3[15:0];
wire [15:0] blk37000000_write_1_0_4118_data = stream_pin_endpoint0_ingress4[15:0];
wire [17:0] blk37000001_write_1_0_4124_data = stream_pin_endpoint1_ingress0[17:0];
wire [17:0] blk37000001_write_1_0_4123_data = stream_pin_endpoint1_ingress1[17:0];
wire arch_r4123_c0_we = (blk37000001_c3_token_last & blk37000001_r0_c3_selected);
wire [20:0] fu_c0_int_addsub__w21__s21__s21__VLUT21_0_a_drive = (blk37000004_r0_live ? direct_out_b37000004_c1_s1_use_e1_exclude_c1_s1 : 21'd0);
wire [20:0] fu_c0_int_addsub__w21__s21__s21__VLUT21_1_a_drive = (blk37000004_r0_live ? direct_out_b37000004_c1_s3_use_e1_exclude_c1_s3 : 21'd0);
wire [15:0] fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_p0_arm0;
wire [15:0] fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_p2_arm0;
wire [15:0] fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_p1_arm0;
wire [15:0] fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_p3_arm0;
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg arch_r4097;
initial arch_r4097 = 0;
reg [15:0] arch_r4098;
initial arch_r4098 = 0;
reg [15:0] arch_r4099;
initial arch_r4099 = 0;
reg [15:0] arch_r4100;
initial arch_r4100 = 0;
reg [15:0] arch_r4101;
initial arch_r4101 = 0;
reg [12:0] arch_r4102;
initial arch_r4102 = 0;
reg [15:0] arch_r4115;
initial arch_r4115 = 0;
reg [15:0] arch_r4116;
initial arch_r4116 = 0;
reg [15:0] arch_r4117;
initial arch_r4117 = 0;
reg [15:0] arch_r4118;
initial arch_r4118 = 0;
reg [15:0] arch_r4119;
initial arch_r4119 = 0;
reg [17:0] arch_r4123;
initial arch_r4123 = 0;
reg [17:0] arch_r4124;
initial arch_r4124 = 0;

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
    .ce(blk37000004_r0_live),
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
    .ce(blk37000004_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w21__s21__s21__VLUT21_1_a_drive),
    .b(21'd0),
    .y(fu_c0_int_addsub__w21__s21__s21__VLUT21_1_y)
);

// FU c0.int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1[0]
wire [34:0] fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_y;
siderix_kernel__siderix_int_mac_pipe #(
    .OUT_WIDTH(35),
    .NEG_MASK(0),
    .PIPE_DEPTH(2),
    .W0(16),
    .S0(1),
    .W1(18),
    .S1(1),
    .W2(16),
    .S2(1),
    .W3(18),
    .S3(1)
) u_fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk37000001_r0_live),
    .din0(fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_p0_arm0),
    .din1(pipeline_b1_v4124_g0_read_e1_w18s),
    .din2(fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_p2_arm0),
    .din3(pipeline_b1_v4123_g0_read_e1_w18s),
    .dout(fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_y)
);

// FU c0.int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1[0]
wire [34:0] fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_y;
siderix_kernel__siderix_int_mac_pipe #(
    .OUT_WIDTH(35),
    .NEG_MASK(2),
    .PIPE_DEPTH(2),
    .W0(18),
    .S0(1),
    .W1(16),
    .S1(1),
    .W2(18),
    .S2(1),
    .W3(16),
    .S3(1)
) u_fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk37000001_r0_live),
    .din0(pipeline_b1_v4124_g0_read_e1_w18s),
    .din1(fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_p1_arm0),
    .din2(pipeline_b1_v4123_g0_read_e1_w18s),
    .din3(fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_p3_arm0),
    .dout(fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_y)
);

wire [20:0] rescaled_b37000001_c1_s4 = $unsigned(35'sd0 | $signed($unsigned(fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_y[34:14] + (fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_y[34] & (1'b0 | (1'b1 & ($unsigned(fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_y[13:0]) > $unsigned(14'h0))))))));
wire [20:0] rescaled_b37000001_c1_s5 = $unsigned(35'sd0 | $signed($unsigned(fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_y[34:14] + (fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_y[34] & (1'b0 | (1'b1 & ($unsigned(fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_y[13:0]) > $unsigned(14'h0))))))));
wire [17:0] rescaled_b37000004_c1_s4 = $unsigned(21'sd0 | $signed(((1'b0 | (1'b1 & ($signed(fu_c0_int_addsub__w21__s21__s21__VLUT21_0_y[20:17]) > $signed(4'h0)))) ? 18'h1ffff : ((1'b0 | (1'b1 & ($signed(4'hf) > $signed(fu_c0_int_addsub__w21__s21__s21__VLUT21_0_y[20:17])))) ? 18'h20000 : fu_c0_int_addsub__w21__s21__s21__VLUT21_0_y[17:0]))));
wire [17:0] rescaled_b37000004_c1_s5 = $unsigned(21'sd0 | $signed(((1'b0 | (1'b1 & ($signed(fu_c0_int_addsub__w21__s21__s21__VLUT21_1_y[20:17]) > $signed(4'h0)))) ? 18'h1ffff : ((1'b0 | (1'b1 & ($signed(4'hf) > $signed(fu_c0_int_addsub__w21__s21__s21__VLUT21_1_y[20:17])))) ? 18'h20000 : fu_c0_int_addsub__w21__s21__s21__VLUT21_1_y[17:0]))));
// bank_0 (4096 words × 21 bits)
wire bank_0_p0_en;
wire bank_0_p0_we;
wire [11:0] bank_0_p0_addr;
wire signed [20:0] bank_0_p0_wdata;
wire signed [20:0] bank_0_p0_rdata;
wire [11:0] bank_0_p1_addr = 12'd0;
wire signed [20:0] bank_0_p1_wdata = 21'd0;
wire signed [20:0] bank_0_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(21), .ADDR_W(12), .DEPTH(4096), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(21), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_0 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_0_p0_en),
    .p0_we(bank_0_p0_we),
    .p0_addr(bank_0_p0_addr[11:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_0_p0_wdata[20:0]),
    .p0_rdata(bank_0_p0_rdata),
    .p1_en(1'd0),
    .p1_we(1'd0),
    .p1_addr(bank_0_p1_addr[11:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_0_p1_wdata[20:0]),
    .p1_rdata(bank_0_p1_rdata)
);

// bank_4 (4096 words × 21 bits)
wire bank_4_p0_en;
wire bank_4_p0_we;
wire [11:0] bank_4_p0_addr;
wire signed [20:0] bank_4_p0_wdata;
wire signed [20:0] bank_4_p0_rdata;
wire [11:0] bank_4_p1_addr = 12'd0;
wire signed [20:0] bank_4_p1_wdata = 21'd0;
wire signed [20:0] bank_4_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(21), .ADDR_W(12), .DEPTH(4096), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(21), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_4 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_4_p0_en),
    .p0_we(bank_4_p0_we),
    .p0_addr(bank_4_p0_addr[11:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_4_p0_wdata[20:0]),
    .p0_rdata(bank_4_p0_rdata),
    .p1_en(1'd0),
    .p1_we(1'd0),
    .p1_addr(bank_4_p1_addr[11:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_4_p1_wdata[20:0]),
    .p1_rdata(bank_4_p1_rdata)
);

// Registered-read memory load pipeline
wire signed [31:0] mem_ld_k0_p0_w32s = {{11{bank_0_p0_rdata[20]}}, bank_0_p0_rdata};
wire signed [31:0] mem_ld_k4_p0_w32s = {{11{bank_4_p0_rdata[20]}}, bank_4_p0_rdata};

// Producer-qualified local completion-value registers
reg lreg_b37000000_c0_s0_0;
reg [12:0] lreg_b37000001_c0_s2_2 [0:2];
reg [17:0] lreg_b37000001_c1_s0_0 [0:1];
reg [17:0] lreg_b37000001_c1_s1_1 [0:1];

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
assign stream_pin_endpoint2_quota = blk37000004_r0_preparation;
assign stream_pin_endpoint2_enqueue = blk37000004_r0_c1_selected;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = stream_payload_b4_c1_p2_r0_f0;
assign stream_pin_endpoint2_field1 = stream_payload_b4_c1_p2_r0_f1;
assign blk37000000_r0_live = (blk37000000_r0_token_q | service_reissue);
assign blk37000000_r0_c0_commit = (blk37000000_r0_c0_active & stream_capture_b0_c0_p0_ready_r0);
wire blk37000000_r0_step = (blk37000000_r0_live & ((!blk37000000_r0_c0_active) | stream_capture_b0_c0_p0_ready_r0));
wire [12:0] direct_out_b37000000_c1_s0_use_e1_exclude_c1_s0 = ({{12{1'b0}}, lreg_b37000000_c0_s0_0} - arch_r4119[12:0]);
wire direct_out_b37000000_c1_s1_use_e1_exclude_c1_s1 = (!(|{{16{arch_r4118[15]}}, arch_r4118}));
wire [15:0] direct_out_b37000000_c1_s2_use_e1_exclude_c1_s2 = (direct_out_b37000000_c1_s1_use_e1_exclude_c1_s1 ? 16'd0 : arch_r4116);
wire [15:0] direct_out_b37000000_c1_s5_use_e1_exclude_c1_s5 = (direct_out_b37000000_c1_s1_use_e1_exclude_c1_s1 ? 16'd0 : arch_r4117);
wire blk37000001_admission_last_token = (blk37000001_r0_admit & blk37000001_admission_last_use_e0);
assign blk37000001_r0_admit = ((blk37000001_r0_live & blk37000001_r0_pending_q) & stream_capture_b1_c0_p1_admission_ready_r0);
assign blk37000001_r0_preparation_next = (blk37000001_r0_live_next & (blk37000001_r0_reset ? 1'd1 : (blk37000001_r0_pending_q & (!(blk37000001_r0_admit & blk37000001_admission_last_use_e0)))));
assign direct_out_b37000001_c0_s1_use_e0_exclude_c0_s1 = (arch_r4102 + {{1{1'b0}}, pipeline_b1_v4103_g0_read_e0_w12u});
assign direct_out_b37000001_c3_s0_use_e3_exclude_c3_s0 = (arch_r4097 ? {{3{lreg_b37000001_c1_s0_0[capture_b1_c1_s0_row_read_e3_age2_r0][17]}}, lreg_b37000001_c1_s0_0[capture_b1_c1_s0_row_read_e3_age2_r0]} : rescaled_b37000001_c1_s4);
assign direct_out_b37000001_c3_s3_use_e3_exclude_c3_s3 = (arch_r4097 ? {{3{lreg_b37000001_c1_s1_1[capture_b1_c1_s1_row_read_e3_age2_r0][17]}}, lreg_b37000001_c1_s1_1[capture_b1_c1_s1_row_read_e3_age2_r0]} : rescaled_b37000001_c1_s5);
assign blk37000002_c0_branch_use_e0 = (!(|{{16{arch_r4115[15]}}, arch_r4115}));
assign blk37000004_admission_next_use_e0 = ((blk37000004_admission_started_q ? blk37000004_admission_index_q : {{16{arch_r4115[15]}}, arch_r4115}) + 32'd4294967295);
wire blk37000004_admission_last_token = (blk37000004_r0_admit & blk37000004_admission_last_use_e0);
assign blk37000004_r0_preparation = (blk37000004_r0_live & blk37000004_r0_pending_q);
assign blk37000004_r0_admit = ((blk37000004_r0_live & blk37000004_r0_pending_q) & stream_pin_endpoint2_available);
assign pipeline_b4_v4105_g0_read_e0_w12u = (blk37000004_admission_first ? arch_r4115 : pipeline_b4_v4105_g0_q);
assign direct_out_b37000004_c1_s0_use_e1_exclude_c1_s0 = ({{11{mem_ld_k0_p0_w32s[20]}}, mem_ld_k0_p0_w32s[20:0]} << 11);
assign direct_out_b37000004_c1_s2_use_e1_exclude_c1_s2 = ({{11{mem_ld_k4_p0_w32s[20]}}, mem_ld_k4_p0_w32s[20:0]} << 11);
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk37000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!(blk37000002_r0_take_0 | blk37000004_r0_take_0))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b1_c0_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
assign stream_payload_b4_c1_p2_r0_f0 = {{6{rescaled_b37000004_c1_s4[17]}}, rescaled_b37000004_c1_s4};
assign stream_payload_b4_c1_p2_r0_f1 = {{6{rescaled_b37000004_c1_s5[17]}}, rescaled_b37000004_c1_s5};
assign fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_p0_arm0 = arch_r4101;
assign fu_c0_int_mac_pipe2__w35__s16__s18__s16__s18__m0__VDSP2_VLUT1_0_p2_arm0 = arch_r4100;
assign fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_p1_arm0 = arch_r4098;
assign fu_c0_int_mac_pipe2__w35__s18__s16__s18__s16__m2__VDSP2_VLUT1_0_p3_arm0 = arch_r4099;
always @(posedge clk) begin
    if (!rst_n) blk37000001_admission_first_q <= 1'd1;
    else blk37000001_admission_first_q <= (blk37000001_r0_admit ? blk37000001_admission_last_token : blk37000001_admission_first_q);
    if (!rst_n) blk37000001_token_first_s0 <= 1'd0;
    else blk37000001_token_first_s0 <= blk37000001_admission_first;
    if (!rst_n) blk37000001_token_first_s1 <= 1'd0;
    else blk37000001_token_first_s1 <= blk37000001_token_first_s0;
    if (!rst_n) blk37000001_token_first_s2 <= 1'd0;
    else blk37000001_token_first_s2 <= blk37000001_token_first_s1;
    if (!rst_n) blk37000001_token_first_s3 <= 1'd0;
    else blk37000001_token_first_s3 <= blk37000001_token_first_s2;
    if (!rst_n) blk37000001_token_last_token_s0 <= 1'd0;
    else blk37000001_token_last_token_s0 <= blk37000001_admission_last_token;
    if (!rst_n) blk37000001_token_last_token_s1 <= 1'd0;
    else blk37000001_token_last_token_s1 <= blk37000001_token_last_token_s0;
    if (!rst_n) blk37000001_token_last_token_s2 <= 1'd0;
    else blk37000001_token_last_token_s2 <= blk37000001_token_last_token_s1;
    if (!rst_n) blk37000001_token_last_token_s3 <= 1'd0;
    else blk37000001_token_last_token_s3 <= blk37000001_token_last_token_s2;
    if (!rst_n) blk37000001_r0_pending_q <= 1'd1;
    else blk37000001_r0_pending_q <= (blk37000001_r0_reset ? 1'd1 : (blk37000001_r0_pending_q & (!(blk37000001_r0_admit & blk37000001_admission_last_use_e0))));
    if (!rst_n) blk37000004_admission_first_q <= 1'd1;
    else blk37000004_admission_first_q <= (blk37000004_r0_admit ? blk37000004_admission_last_token : blk37000004_admission_first_q);
    if (!rst_n) blk37000004_token_first_s0 <= 1'd0;
    else blk37000004_token_first_s0 <= blk37000004_admission_first;
    if (!rst_n) blk37000004_token_first_s1 <= 1'd0;
    else blk37000004_token_first_s1 <= blk37000004_token_first_s0;
    if (!rst_n) blk37000004_token_last_token_s0 <= 1'd0;
    else blk37000004_token_last_token_s0 <= blk37000004_admission_last_token;
    if (!rst_n) blk37000004_token_last_token_s1 <= 1'd0;
    else blk37000004_token_last_token_s1 <= blk37000004_token_last_token_s0;
    if (!rst_n) blk37000004_r0_pending_q <= 1'd1;
    else blk37000004_r0_pending_q <= (blk37000004_r0_reset ? 1'd1 : (blk37000004_r0_pending_q & (!(blk37000004_r0_admit & blk37000004_admission_last_use_e0))));
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk37000006_r0_live) & (!(scalar_egress_pending_q & stream_pin_endpoint2_drained)));
    if (!rst_n) blk37000000_r0_token_q <= 1'd0;
    else blk37000000_r0_token_q <= ((blk37000000_r0_token_q | service_reissue) & (!blk37000000_r0_c1_active));
    if (!rst_n) blk37000001_r0_token_q <= 1'd0;
    else blk37000001_r0_token_q <= (blk37000000_r0_c1_active | (blk37000001_r0_token_q & (!blk37000001_r0_take_0)));
    if (!rst_n) blk37000001_valid_q <= 4'd0;
    else blk37000001_valid_q <= blk37000001_valid_next_use_e0;
    if (!rst_n) blk37000001_admission_index_q <= 32'd0;
    else blk37000001_admission_index_q <= (blk37000001_r0_admit ? blk37000001_admission_next_use_e0 : blk37000001_admission_index_q);
    if (!rst_n) blk37000001_admission_started_q <= 1'd0;
    else blk37000001_admission_started_q <= (blk37000001_r0_admit ? (!blk37000001_admission_last_use_e0) : blk37000001_admission_started_q);
    pipeline_b1_v4123_g1_q <= (blk37000001_r0_c1_selected ? pipeline_b1_v4123_g0_q : pipeline_b1_v4123_g1_q);
    pipeline_b1_v4123_g2_q <= (blk37000001_r0_c2_selected ? pipeline_b1_v4123_g1_q : pipeline_b1_v4123_g2_q);
    pipeline_b1_v4124_g1_q <= (blk37000001_r0_c1_selected ? pipeline_b1_v4124_g0_q : pipeline_b1_v4124_g1_q);
    pipeline_b1_v4124_g2_q <= (blk37000001_r0_c2_selected ? pipeline_b1_v4124_g1_q : pipeline_b1_v4124_g2_q);
    if (!rst_n) blk37000002_r0_token_q <= 1'd0;
    else blk37000002_r0_token_q <= (blk37000001_r0_take_0 | (blk37000002_r0_token_q & (!(blk37000002_r0_take_0 | blk37000002_r0_take_1))));
    if (!rst_n) blk37000003_r0_token_q <= 1'd0;
    else blk37000003_r0_token_q <= (blk37000002_r0_take_1 | (blk37000003_r0_token_q & (!blk37000003_r0_live)));
    if (!rst_n) blk37000004_r0_token_q <= 1'd0;
    else blk37000004_r0_token_q <= (blk37000003_r0_live | (blk37000004_r0_token_q & (!blk37000004_r0_take_0)));
    if (!rst_n) blk37000004_valid_q <= 2'd0;
    else blk37000004_valid_q <= blk37000004_valid_next_use_e0;
    if (!rst_n) blk37000004_admission_index_q <= 32'd0;
    else blk37000004_admission_index_q <= (blk37000004_r0_admit ? blk37000004_admission_next_use_e0 : blk37000004_admission_index_q);
    if (!rst_n) blk37000004_admission_started_q <= 1'd0;
    else blk37000004_admission_started_q <= (blk37000004_r0_admit ? (!blk37000004_admission_last_use_e0) : blk37000004_admission_started_q);
    if (!rst_n) blk37000005_r0_token_q <= 1'd0;
    else blk37000005_r0_token_q <= (blk37000004_r0_take_0 | (blk37000005_r0_token_q & (!blk37000005_r0_live)));
    if (!rst_n) blk37000006_r0_token_q <= 1'd0;
    else blk37000006_r0_token_q <= ((blk37000002_r0_take_0 | blk37000005_r0_live) | (blk37000006_r0_token_q & (!blk37000006_r0_live)));
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= (((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!(blk37000002_r0_take_0 | blk37000004_r0_take_0))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q <= ((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk37000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!(blk37000002_r0_take_0 | blk37000004_r0_take_0))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0)))));
    if (!rst_n) stream_capture_b1_c0_p1_full_r0 <= 1'd0;
    else stream_capture_b1_c0_p1_full_r0 <= ((stream_capture_b1_c0_p1_full_r0 | stream_capture_b1_c0_p1_take_r0) & (!blk37000001_r0_admit));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((blk37000001_r0_preparation_next | (blk37000000_r0_live | service_reissue)) & (!((stream_capture_b1_c0_p1_full_r0 | stream_capture_b1_c0_p1_take_r0) & (!blk37000001_r0_admit))));
    if (!rst_n) stream_reserved_b4_p2 <= 1'd0;
    else stream_reserved_b4_p2 <= ((stream_reserved_b4_p2 + blk37000004_r0_admit) - blk37000004_r0_c1_selected);
    if (!rst_n) scalar_stage_r0 <= 1'd0;
    else scalar_stage_r0 <= (blk37000000_r0_c1_active ? 1'd0 : ((blk37000000_r0_live & (blk37000000_r0_step & (!blk37000000_r0_c1_active))) ? (scalar_stage_r0 + 1'd1) : scalar_stage_r0));
    if (!rst_n) capture_b1_c0_s2_enable_source_r0_next_q <= 2'd0;
    else capture_b1_c0_s2_enable_source_r0_next_q <= (capture_b1_c0_s2_enable_source_issue ? (($unsigned(capture_b1_c0_s2_enable_source_r0_next_q) == $unsigned(2'd2)) ? 2'd0 : (capture_b1_c0_s2_enable_source_r0_next_q + 2'd1)) : capture_b1_c0_s2_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s2_enable_source_r0_age0_q <= 2'd0;
    else capture_b1_c0_s2_enable_source_r0_age0_q <= capture_b1_c0_s2_enable_source_r0_next;
    if (!rst_n) capture_b1_c0_s2_enable_source_r0_age1_q <= 2'd0;
    else capture_b1_c0_s2_enable_source_r0_age1_q <= capture_b1_c0_s2_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c0_s2_enable_source_r0_age2_q <= 2'd0;
    else capture_b1_c0_s2_enable_source_r0_age2_q <= capture_b1_c0_s2_enable_source_r0_age1_q;
    if (!rst_n) capture_b1_c1_s0_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s0_enable_source_r0_next_q <= (capture_b1_c1_s0_enable_source_issue ? (($unsigned(capture_b1_c1_s0_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s0_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s0_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s0_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s0_enable_source_r0_age0_q <= capture_b1_c1_s0_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s0_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s0_enable_source_r0_age1_q <= capture_b1_c1_s0_enable_source_r0_age0_q;
    if (!rst_n) capture_b1_c1_s1_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c1_s1_enable_source_r0_next_q <= (capture_b1_c1_s1_enable_source_issue ? (($unsigned(capture_b1_c1_s1_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c1_s1_enable_source_r0_next_q + 1'd1)) : capture_b1_c1_s1_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c1_s1_enable_source_r0_age0_q <= 1'd0;
    else capture_b1_c1_s1_enable_source_r0_age0_q <= capture_b1_c1_s1_enable_source_r0_next;
    if (!rst_n) capture_b1_c1_s1_enable_source_r0_age1_q <= 1'd0;
    else capture_b1_c1_s1_enable_source_r0_age1_q <= capture_b1_c1_s1_enable_source_r0_age0_q;
    pipeline_b1_v4103_g0_q <= (blk37000001_r0_c0_selected ? pipeline_b1_v4103_g0_data : pipeline_b1_v4103_g0_q);
    pipeline_b4_v4105_g0_q <= (blk37000004_r0_c0_selected ? direct_out_b37000004_c0_s0_use_e0_exclude_c0_s0 : pipeline_b4_v4105_g0_q);
    pipeline_b4_v4106_g0_q <= (blk37000004_r0_c0_selected ? direct_out_b37000004_c0_s5_use_e0_exclude_c0_s5 : pipeline_b4_v4106_g0_q);
    pipeline_b4_v4107_g0_q <= (blk37000004_r0_c0_selected ? direct_out_b37000004_c0_s6_use_e0_exclude_c0_s6 : pipeline_b4_v4107_g0_q);
    pipeline_b1_v4123_g0_q <= (stream_capture_b1_c0_p1_take_r0 ? blk37000001_write_1_0_4123_data : pipeline_b1_v4123_g0_q);
    pipeline_b1_v4124_g0_q <= (stream_capture_b1_c0_p1_take_r0 ? blk37000001_write_1_0_4124_data : pipeline_b1_v4124_g0_q);
end

wire [20:0] mem_store_b37000001_c3_s2_wdata = store_b1_c3_s2_payload_use_e3[0 +: 21];
wire [20:0] mem_store_b37000001_c3_s5_wdata = store_b1_c3_s5_payload_use_e3[0 +: 21];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk37000001_c3_s2_bank0_en = (blk37000001_r0_live && blk37000001_commit[3]);
wire [11:0] memory_commands_blk37000001_c3_s2_bank0_addr = (lreg_b37000001_c0_s2_2[capture_b1_c0_s2_row_read_e3_age3_r0]) & 12'hfff;
wire [0:0] memory_commands_blk37000001_c3_s5_bank4_en = (blk37000001_r0_live && blk37000001_commit[3]);
wire [11:0] memory_commands_blk37000001_c3_s5_bank4_addr = (lreg_b37000001_c0_s2_2[capture_b1_c0_s2_row_read_e3_age3_r0]) & 12'hfff;
wire [0:0] memory_commands_blk37000004_c0_s2_bank0_en = (blk37000004_r0_live && blk37000004_commit[0]);
wire [0:0] memory_commands_blk37000004_c0_s4_bank4_en = (blk37000004_r0_live && blk37000004_commit[0]);
wire [11:0] memory_commands_bank0_p0_address_0_value = (blk37000001_r0_c3_selected ? memory_commands_blk37000001_c3_s2_bank0_addr : direct_out_b37000004_c0_s1_use_e0_exclude_c0_s1);
wire [0:0] memory_commands_bank0_p0_en = (memory_commands_blk37000001_c3_s2_bank0_en | memory_commands_blk37000004_c0_s2_bank0_en);
wire [11:0] memory_commands_bank4_p0_address_0_value = (blk37000001_r0_c3_selected ? memory_commands_blk37000001_c3_s5_bank4_addr : direct_out_b37000004_c0_s3_use_e0_exclude_c0_s3);
wire [0:0] memory_commands_bank4_p0_en = (memory_commands_blk37000001_c3_s5_bank4_en | memory_commands_blk37000004_c0_s4_bank4_en);
assign bank_0_p0_en = memory_commands_bank0_p0_en;
assign bank_0_p0_we = memory_commands_blk37000001_c3_s2_bank0_en;
assign bank_0_p0_addr = memory_commands_bank0_p0_address_0_value;
assign bank_0_p0_wdata = mem_store_b37000001_c3_s2_wdata;
assign bank_4_p0_en = memory_commands_bank4_p0_en;
assign bank_4_p0_we = memory_commands_blk37000001_c3_s5_bank4_en;
assign bank_4_p0_addr = memory_commands_bank4_p0_address_0_value;
assign bank_4_p0_wdata = mem_store_b37000001_c3_s5_wdata;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && ((((blk37000004_r0_live) && (blk37000004_commit[0])) && ((((direct_out_b37000004_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_0_p0_addr) || ((1'b0) !== bank_0_p0_we) || ((1'b0) && (((21'sd0) !== bank_0_p0_wdata))))) | ((memory_commands_blk37000001_c3_s2_bank0_en) && (((memory_commands_blk37000001_c3_s2_bank0_addr) !== bank_0_p0_addr) || ((1'b1) !== bank_0_p0_we) || ((1'b1) && (((mem_store_b37000001_c3_s2_wdata) !== bank_0_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 0 port 0 received conflicting scheduled commands");
    if (rst_n && ((((blk37000004_r0_live) && (blk37000004_commit[0])) && ((((direct_out_b37000004_c0_s3_use_e0_exclude_c0_s3) & 12'hfff) !== bank_4_p0_addr) || ((1'b0) !== bank_4_p0_we) || ((1'b0) && (((21'sd0) !== bank_4_p0_wdata))))) | ((memory_commands_blk37000001_c3_s5_bank4_en) && (((memory_commands_blk37000001_c3_s5_bank4_addr) !== bank_4_p0_addr) || ((1'b1) !== bank_4_p0_we) || ((1'b1) && (((mem_store_b37000001_c3_s5_wdata) !== bank_4_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 4 port 0 received conflicting scheduled commands");
end
`endif
`endif

// Architectural write networks (one-hot per context row)
wire arch_r4097_c0_we = (blk37000000_r0_live && blk37000000_commit[1]);
wire arch_r4098_c0_we = (blk37000000_r0_live && blk37000000_commit[1]);
wire arch_r4099_c0_we = (blk37000000_r0_live && blk37000000_commit[1]);
wire arch_r4100_c0_we = (blk37000000_r0_live && blk37000000_commit[1]);
wire arch_r4101_c0_we = (blk37000000_r0_live && blk37000000_commit[1]);
wire arch_r4102_c0_we = (blk37000000_r0_live && blk37000000_commit[1]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk37000000_r0_live) begin
        end
        if (blk37000001_r0_live) begin
        end
        if (blk37000002_r0_live) begin
        end
        if (blk37000003_r0_live) begin
        end
        if (blk37000004_r0_live) begin
        end
        if (blk37000005_r0_live) begin
        end
        if (blk37000006_r0_live) begin
        end
        if (blk37000000_r0_c1_active) begin
        end
        if (blk37000001_r0_take_0) begin
        end
        if (blk37000002_r0_take_0) begin
        end
        if (blk37000002_r0_take_1) begin
        end
        if (blk37000003_r0_live) begin
        end
        if (blk37000004_r0_take_0) begin
        end
        if (blk37000005_r0_live) begin
        end
        if (blk37000006_r0_live) begin
        end
    end
    if (arch_r4097_c0_we) arch_r4097 <= direct_out_b37000000_c1_s1_use_e1_exclude_c1_s1;
    if (arch_r4098_c0_we) arch_r4098 <= direct_out_b37000000_c1_s2_use_e1_exclude_c1_s2;
    if (arch_r4099_c0_we) arch_r4099 <= direct_out_b37000000_c1_s5_use_e1_exclude_c1_s5;
    if (arch_r4100_c0_we) arch_r4100 <= direct_out_b37000000_c1_s2_use_e1_exclude_c1_s2;
    if (arch_r4101_c0_we) arch_r4101 <= direct_out_b37000000_c1_s5_use_e1_exclude_c1_s5;
    if (arch_r4102_c0_we) arch_r4102 <= direct_out_b37000000_c1_s0_use_e1_exclude_c1_s0;
    if (stream_capture_b0_c0_p0_write) arch_r4115 <= blk37000000_write_1_0_4115_data;
    if (stream_capture_b0_c0_p0_write) arch_r4116 <= blk37000000_write_1_0_4116_data;
    if (stream_capture_b0_c0_p0_write) arch_r4117 <= blk37000000_write_1_0_4117_data;
    if (stream_capture_b0_c0_p0_write) arch_r4118 <= blk37000000_write_1_0_4118_data;
    if (stream_capture_b0_c0_p0_write) arch_r4119 <= blk37000000_write_1_0_4119_data;
    if (arch_r4123_c0_we) arch_r4123 <= pipeline_b1_v4123_g0_last;
    if (arch_r4123_c0_we) arch_r4124 <= pipeline_b1_v4124_g0_last;
end

always @(posedge clk) begin
    if (capture_b0_c0_s0_enable_source_issue) lreg_b37000000_c0_s0_0 <= 1'd0;
    if (capture_b1_c0_s2_enable_source_issue) lreg_b37000001_c0_s2_2[capture_b1_c0_s2_enable_source_allocated] <= direct_out_b37000001_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b1_c1_s0_enable_source_issue) lreg_b37000001_c1_s0_0[capture_b1_c1_s0_enable_source_allocated] <= pipeline_b1_v4124_g0_read_e1_w18s;
    if (capture_b1_c1_s1_enable_source_issue) lreg_b37000001_c1_s1_1[capture_b1_c1_s1_enable_source_allocated] <= pipeline_b1_v4123_g0_read_e1_w18s;
end

endmodule
