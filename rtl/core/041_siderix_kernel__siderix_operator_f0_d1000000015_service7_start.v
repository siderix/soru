// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000015_service7_start (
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
    output stream_pin_endpoint1_reserved,
    output stream_pin_endpoint1_quota,
    output stream_pin_endpoint1_enqueue,
    output stream_pin_endpoint1_release,
    output stream_pin_endpoint1_publication,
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
    output stream_pin_endpoint1_field9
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
    string siderix_stream_input;
    string siderix_stream_output;
    `endif
    // M14 kernel interface contract:
//   param `input` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `input`
//   param `output` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `output`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk14000001_admission_first_q = 1'd1;
reg blk14000001_token_first_s0 = 1'd0;
reg blk14000001_token_last_token_s0 = 1'd0;
reg blk14000001_r0_pending_q = 1'd1;
reg blk14000001_entry_prepare_c0_done_r0 = 1'd0;
reg launch_seen_q = 1'd0;
reg blk14000001_r0_token_q = 1'd0;
reg blk14000001_valid_q = 1'd0;
reg blk14000001_phase_q = 1'd0;
reg stream_capture_b1_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_reserved_b1_p1 = 1'd0;
reg capture_b1_c0_s0_enable_source_r0_next_q = 1'd0;
reg capture_b1_c0_s0_enable_source_r0_pending_q = 1'd0;
reg [1:0] capture_b1_c0_s1_enable_source_r0_next_q = 2'd0;
reg [1:0] capture_b1_c0_s1_enable_source_r0_pending_q = 2'd0;
reg [1:0] capture_b1_c0_s1_enable_source_r0_age0_q = 2'd0;
reg [31:0] pipeline_b1_v4098_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4099_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4100_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4101_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4102_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4103_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4104_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4105_g0_q = 32'd0;
reg pipeline_b1_v4106_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4109_g0_q = 32'd0;
wire blk14000001_stream_request_i5_r0;
wire blk14000001_admission_first = blk14000001_admission_first_q;
wire blk14000001_r0_preparation;
wire blk14000001_r0_candidate;
wire blk14000001_r0_admit;
wire blk14000001_r0_candidate_next;
wire blk14000001_entry_prepare_c0_ready_r0 = (blk14000001_entry_prepare_c0_done_r0 | (blk14000001_r0_preparation & (!blk14000001_phase_q)));
wire blk14000001_entry_prepare_c0 = (blk14000001_r0_preparation & ((!blk14000001_entry_prepare_c0_done_r0) & (!blk14000001_phase_q)));
wire blk14000001_r0_live = blk14000001_r0_token_q;
wire blk14000001_r0_c2_active = (blk14000001_r0_live & ((!blk14000001_phase_q) & ((blk14000001_valid_q >> 1'd0) != 1'b0)));
wire blk14000001_c2_token_last = blk14000001_token_last_token_s0;
wire blk14000001_r0_c2_selected = (blk14000001_r0_c2_active & blk14000001_r0_live);
wire pipeline_b1_v4106_g0_read_e2_w1u = pipeline_b1_v4106_g0_q;
wire [31:0] pipeline_b1_v4105_g0_read_e2_w32s = pipeline_b1_v4105_g0_q;
wire blk14000001_valid_next_use_e1 = (($unsigned(blk14000001_phase_q) == $unsigned(1'd1)) ? (((blk14000001_valid_q & (!blk14000001_r0_c2_selected)) << 1) | blk14000001_r0_admit) : (blk14000001_valid_q & (!blk14000001_r0_c2_selected)));
wire blk14000001_phase_next_use_e1 = ((((blk14000001_r0_c2_selected & blk14000001_c2_token_last) | (!blk14000001_r0_live)) & (!blk14000001_valid_next_use_e1)) ? 1'd0 : (($unsigned(blk14000001_phase_q) == $unsigned(1'd1)) ? 1'd0 : (blk14000001_phase_q + 1'd1)));
wire [31:0] pipeline_b1_v4109_g0_read_e2_w32s = pipeline_b1_v4109_g0_q;
wire [31:0] pipeline_b1_v4098_g0_read_e2_w32s = pipeline_b1_v4098_g0_q;
wire [31:0] pipeline_b1_v4099_g0_read_e2_w32s = pipeline_b1_v4099_g0_q;
wire [31:0] pipeline_b1_v4100_g0_read_e2_w32s = pipeline_b1_v4100_g0_q;
wire [31:0] pipeline_b1_v4101_g0_read_e2_w32s = pipeline_b1_v4101_g0_q;
wire [31:0] pipeline_b1_v4102_g0_read_e2_w32s = pipeline_b1_v4102_g0_q;
wire [31:0] pipeline_b1_v4103_g0_read_e2_w32s = pipeline_b1_v4103_g0_q;
wire [31:0] pipeline_b1_v4104_g0_read_e2_w32s = pipeline_b1_v4104_g0_q;
wire blk14000001_r0_live_next = (blk14000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
wire stream_capture_b1_c1_p0_requested_r0;
wire stream_capture_b1_c1_p0_take_r0;
wire stream_capture_b1_c1_p0_admission_ready_r0 = (((!stream_capture_b1_c1_p0_requested_r0) | (stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0)) & blk14000001_entry_prepare_c0_ready_r0);
wire stream_capture_b1_c1_p0_write = ((blk14000001_r0_admit & (!stream_capture_b1_c1_p0_requested_r0)) | stream_capture_b1_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_offer_b1_c2_p1 = (blk14000001_r0_c2_selected & blk14000001_stream_request_i5_r0);
wire endpoint1_reserved_next = ((stream_reserved_b1_p1 + blk14000001_r0_admit) - blk14000001_r0_c2_selected);
wire endpoint1_reserved = stream_reserved_b1_p1;
wire endpoint1_release = (blk14000001_r0_c2_selected & (!blk14000001_stream_request_i5_r0));
wire capture_b1_c0_s0_enable_source_r0_next = capture_b1_c0_s0_enable_source_r0_next_q;
wire capture_b1_c0_s0_row_read_e0_age0_pending_r0 = (blk14000001_entry_prepare_c0 ? capture_b1_c0_s0_enable_source_r0_next : capture_b1_c0_s0_enable_source_r0_pending_q);
wire capture_b1_c0_s0_enable_source_allocated = (blk14000001_entry_prepare_c0 ? capture_b1_c0_s0_enable_source_r0_next : 1'd0);
wire [1:0] capture_b1_c0_s1_enable_source_r0_next = capture_b1_c0_s1_enable_source_r0_next_q;
wire [1:0] capture_b1_c0_s1_row_read_e0_age0_pending_r0 = (blk14000001_entry_prepare_c0 ? capture_b1_c0_s1_enable_source_r0_next : capture_b1_c0_s1_enable_source_r0_pending_q);
wire [1:0] capture_b1_c0_s1_row_read_e1_age1_pending_r0 = capture_b1_c0_s1_enable_source_r0_pending_q;
wire [1:0] capture_b1_c0_s1_row_read_e2_age1_r0 = capture_b1_c0_s1_enable_source_r0_age0_q;
wire [1:0] capture_b1_c0_s1_enable_source_allocated = (blk14000001_entry_prepare_c0 ? capture_b1_c0_s1_enable_source_r0_next : 2'd0);
wire [31:0] blk14000001_write_1_1_4109_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk14000001_write_1_1_4098_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk14000001_write_1_1_4099_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk14000001_write_1_1_4100_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk14000001_write_1_1_4101_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk14000001_write_1_1_4102_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk14000001_write_1_1_4103_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk14000001_write_1_1_4104_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk14000001_write_1_1_4105_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress8[31:0] : 32'd0);
wire blk14000001_write_1_1_4106_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress9 : 1'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).

// Producer-qualified local completion-value registers
reg lreg_b14000001_c0_s0_0 [0:1];
wire lreg_b14000001_c0_s0_0_read_capture_b1_c0_s0_row_read_e0_age0_pending_r0 = (blk14000001_entry_prepare_c0 && (capture_b1_c0_s0_enable_source_allocated == capture_b1_c0_s0_row_read_e0_age0_pending_r0)) ? stream_pin_endpoint0_peer : lreg_b14000001_c0_s0_0[capture_b1_c0_s0_row_read_e0_age0_pending_r0];
reg lreg_b14000001_c0_s1_1 [0:2];
wire lreg_b14000001_c0_s1_1_read_capture_b1_c0_s1_row_read_e0_age0_pending_r0 = (blk14000001_entry_prepare_c0 && (capture_b1_c0_s1_enable_source_allocated == capture_b1_c0_s1_row_read_e0_age0_pending_r0)) ? lreg_b14000001_c0_s0_0_read_capture_b1_c0_s0_row_read_e0_age0_pending_r0 : lreg_b14000001_c0_s1_1[capture_b1_c0_s1_row_read_e0_age0_pending_r0];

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
assign stream_pin_endpoint1_quota = blk14000001_r0_candidate;
assign stream_pin_endpoint1_enqueue = stream_offer_b1_c2_p1;
assign stream_pin_endpoint1_release = endpoint1_release;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_reserved_next = endpoint1_reserved_next;
assign stream_pin_endpoint1_quota_next = blk14000001_r0_candidate_next;
assign stream_pin_endpoint1_field0 = pipeline_b1_v4109_g0_read_e2_w32s;
assign stream_pin_endpoint1_field1 = pipeline_b1_v4098_g0_read_e2_w32s;
assign stream_pin_endpoint1_field2 = pipeline_b1_v4099_g0_read_e2_w32s;
assign stream_pin_endpoint1_field3 = pipeline_b1_v4100_g0_read_e2_w32s;
assign stream_pin_endpoint1_field4 = pipeline_b1_v4101_g0_read_e2_w32s;
assign stream_pin_endpoint1_field5 = pipeline_b1_v4102_g0_read_e2_w32s;
assign stream_pin_endpoint1_field6 = pipeline_b1_v4103_g0_read_e2_w32s;
assign stream_pin_endpoint1_field7 = pipeline_b1_v4104_g0_read_e2_w32s;
assign stream_pin_endpoint1_field8 = pipeline_b1_v4105_g0_read_e2_w32s;
assign stream_pin_endpoint1_field9 = pipeline_b1_v4106_g0_read_e2_w1u;
assign blk14000001_stream_request_i5_r0 = lreg_b14000001_c0_s1_1[capture_b1_c0_s1_row_read_e2_age1_r0];
assign blk14000001_r0_preparation = (blk14000001_r0_live & blk14000001_r0_pending_q);
assign blk14000001_r0_candidate = ((blk14000001_r0_live & blk14000001_r0_pending_q) & ($unsigned(blk14000001_phase_q) == $unsigned(1'd1)));
assign blk14000001_r0_admit = ((((blk14000001_r0_live & blk14000001_r0_pending_q) & ($unsigned(blk14000001_phase_q) == $unsigned(1'd1))) & stream_pin_endpoint1_available) & stream_capture_b1_c1_p0_admission_ready_r0);
wire blk14000001_r0_preparation_next = (blk14000001_r0_live_next & blk14000001_r0_pending_q);
wire blk14000001_valid_next_use_e0 = (($unsigned(blk14000001_phase_q) == $unsigned(1'd1)) ? (((blk14000001_valid_q & (!blk14000001_r0_c2_selected)) << 1) | blk14000001_r0_admit) : (blk14000001_valid_q & (!blk14000001_r0_c2_selected)));
wire blk14000001_phase_next_use_e0 = ((((blk14000001_r0_c2_selected & blk14000001_c2_token_last) | (!blk14000001_r0_live)) & (!blk14000001_valid_next_use_e0)) ? 1'd0 : (($unsigned(blk14000001_phase_q) == $unsigned(1'd1)) ? 1'd0 : (blk14000001_phase_q + 1'd1)));
assign blk14000001_r0_candidate_next = ((blk14000001_r0_live_next & (1'd0 ? 1'd1 : blk14000001_r0_pending_q)) & ($unsigned(blk14000001_phase_next_use_e0) == $unsigned(1'd1)));
assign stream_capture_b1_c1_p0_requested_r0 = lreg_b14000001_c0_s1_1[capture_b1_c0_s1_row_read_e1_age1_pending_r0];
assign stream_capture_b1_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = ((((((blk14000001_r0_preparation_next & lreg_b14000001_c0_s1_1_read_capture_b1_c0_s1_row_read_e0_age0_pending_r0) & blk14000001_entry_prepare_c0_ready_r0) & ($unsigned(blk14000001_phase_next_use_e0) == $unsigned(1'd1))) & stream_pin_endpoint1_available_next) & (!((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk14000001_r0_admit)))) ? 1'd0 : input_capture_p0_owner_q);
always @(posedge clk) begin
    if (!rst_n) blk14000001_admission_first_q <= 1'd1;
    else blk14000001_admission_first_q <= (blk14000001_r0_admit ? 1'd0 : blk14000001_admission_first_q);
    if (!rst_n) blk14000001_token_first_s0 <= 1'd0;
    else blk14000001_token_first_s0 <= (($unsigned(blk14000001_phase_q) == $unsigned(1'd1)) ? blk14000001_admission_first : blk14000001_token_first_s0);
    if (!rst_n) blk14000001_token_last_token_s0 <= 1'd0;
    else blk14000001_token_last_token_s0 <= (($unsigned(blk14000001_phase_q) == $unsigned(1'd1)) ? 1'd0 : blk14000001_token_last_token_s0);
    if (!rst_n) blk14000001_r0_pending_q <= 1'd1;
    else blk14000001_r0_pending_q <= (1'd0 ? 1'd1 : blk14000001_r0_pending_q);
    if (!rst_n) blk14000001_entry_prepare_c0_done_r0 <= 1'd0;
    else blk14000001_entry_prepare_c0_done_r0 <= ((!blk14000001_r0_admit) & ((blk14000001_r0_preparation & ((!blk14000001_entry_prepare_c0_done_r0) & (!blk14000001_phase_q))) | (blk14000001_entry_prepare_c0_done_r0 & (!1'd0))));
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk14000001_r0_token_q <= 1'd0;
    else blk14000001_r0_token_q <= (blk14000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk14000001_valid_q <= 1'd0;
    else blk14000001_valid_q <= blk14000001_valid_next_use_e1;
    if (!rst_n) blk14000001_phase_q <= 1'd0;
    else blk14000001_phase_q <= blk14000001_phase_next_use_e1;
    if (!rst_n) stream_capture_b1_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p0_full_r0 <= ((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk14000001_r0_admit));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= (((((blk14000001_r0_preparation_next & lreg_b14000001_c0_s1_1_read_capture_b1_c0_s1_row_read_e0_age0_pending_r0) & blk14000001_entry_prepare_c0_ready_r0) & ($unsigned(blk14000001_phase_next_use_e0) == $unsigned(1'd1))) & stream_pin_endpoint1_available_next) & (!((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk14000001_r0_admit))));
    if (!rst_n) stream_reserved_b1_p1 <= 1'd0;
    else stream_reserved_b1_p1 <= ((stream_reserved_b1_p1 + blk14000001_r0_admit) - blk14000001_r0_c2_selected);
    if (!rst_n) capture_b1_c0_s0_enable_source_r0_next_q <= 1'd0;
    else capture_b1_c0_s0_enable_source_r0_next_q <= (blk14000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s0_enable_source_r0_next_q) == $unsigned(1'd1)) ? 1'd0 : (capture_b1_c0_s0_enable_source_r0_next_q + 1'd1)) : capture_b1_c0_s0_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s0_enable_source_r0_pending_q <= 1'd0;
    else capture_b1_c0_s0_enable_source_r0_pending_q <= (blk14000001_entry_prepare_c0 ? capture_b1_c0_s0_enable_source_r0_next : capture_b1_c0_s0_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s1_enable_source_r0_next_q <= 2'd0;
    else capture_b1_c0_s1_enable_source_r0_next_q <= (blk14000001_entry_prepare_c0 ? (($unsigned(capture_b1_c0_s1_enable_source_r0_next_q) == $unsigned(2'd2)) ? 2'd0 : (capture_b1_c0_s1_enable_source_r0_next_q + 2'd1)) : capture_b1_c0_s1_enable_source_r0_next_q);
    if (!rst_n) capture_b1_c0_s1_enable_source_r0_pending_q <= 2'd0;
    else capture_b1_c0_s1_enable_source_r0_pending_q <= (blk14000001_entry_prepare_c0 ? capture_b1_c0_s1_enable_source_r0_next : capture_b1_c0_s1_enable_source_r0_pending_q);
    if (!rst_n) capture_b1_c0_s1_enable_source_r0_age0_q <= 2'd0;
    else capture_b1_c0_s1_enable_source_r0_age0_q <= (blk14000001_entry_prepare_c0 ? capture_b1_c0_s1_enable_source_r0_next : capture_b1_c0_s1_enable_source_r0_pending_q);
    pipeline_b1_v4098_g0_q <= (stream_capture_b1_c1_p0_write ? blk14000001_write_1_1_4098_data : pipeline_b1_v4098_g0_q);
    pipeline_b1_v4099_g0_q <= (stream_capture_b1_c1_p0_write ? blk14000001_write_1_1_4099_data : pipeline_b1_v4099_g0_q);
    pipeline_b1_v4100_g0_q <= (stream_capture_b1_c1_p0_write ? blk14000001_write_1_1_4100_data : pipeline_b1_v4100_g0_q);
    pipeline_b1_v4101_g0_q <= (stream_capture_b1_c1_p0_write ? blk14000001_write_1_1_4101_data : pipeline_b1_v4101_g0_q);
    pipeline_b1_v4102_g0_q <= (stream_capture_b1_c1_p0_write ? blk14000001_write_1_1_4102_data : pipeline_b1_v4102_g0_q);
    pipeline_b1_v4103_g0_q <= (stream_capture_b1_c1_p0_write ? blk14000001_write_1_1_4103_data : pipeline_b1_v4103_g0_q);
    pipeline_b1_v4104_g0_q <= (stream_capture_b1_c1_p0_write ? blk14000001_write_1_1_4104_data : pipeline_b1_v4104_g0_q);
    pipeline_b1_v4105_g0_q <= (stream_capture_b1_c1_p0_write ? blk14000001_write_1_1_4105_data : pipeline_b1_v4105_g0_q);
    pipeline_b1_v4106_g0_q <= (stream_capture_b1_c1_p0_write ? blk14000001_write_1_1_4106_data : pipeline_b1_v4106_g0_q);
    pipeline_b1_v4109_g0_q <= (stream_capture_b1_c1_p0_write ? blk14000001_write_1_1_4109_data : pipeline_b1_v4109_g0_q);
end

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk14000001_entry_prepare_c0)) begin
    if (siderix_stream_input == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk14000001_r0_live) begin
        end
    end
end

always @(posedge clk) begin
    if (blk14000001_entry_prepare_c0) lreg_b14000001_c0_s0_0[capture_b1_c0_s0_enable_source_allocated] <= stream_pin_endpoint0_peer;
    if (blk14000001_entry_prepare_c0) lreg_b14000001_c0_s1_1[capture_b1_c0_s1_enable_source_allocated] <= lreg_b14000001_c0_s0_0_read_capture_b1_c0_s0_row_read_e0_age0_pending_r0;
end

endmodule
