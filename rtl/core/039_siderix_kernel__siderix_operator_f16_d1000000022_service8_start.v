// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f16_d1000000022_service8_start (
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
    output [7:0] stream_pin_endpoint2_field0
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
    string siderix_stream_committed;
    `endif
    // M14 kernel interface contract:
//   param `input` (in, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `input`
//   param `output` (out, stream [288b, 9 field(s), 36B storage], axis, data=256b, TLAST, TKEEP) → stream `output`
//   param `committed` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `committed`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg launch_seen_q = 1'd0;
reg blk33000001_r0_token_q = 1'd0;
reg [3:0] blk33000001_tok_r0 = 4'd1;
reg stream_capture_b1_c1_p0_requested_r0 = 1'd0;
reg stream_capture_b1_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg operator0_body_slot0_live_q = 1'd0;
reg [1:0] operator0_body_slot0_age_q = 2'd0;
reg operator0_r0_complete_q = 1'd0;
wire blk33000001_stream_request_i6_r0;
wire captured_output_b1_child0_out0_e3_w1;
wire blk33000001_r0_live = blk33000001_r0_token_q;
wire blk33000001_r0_c0_active = (blk33000001_r0_live & (((blk33000001_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk33000001_r0_c1_active = (blk33000001_r0_live & (((blk33000001_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk33000001_r0_c2_active = (blk33000001_r0_live & (((blk33000001_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk33000001_r0_c3_active = (blk33000001_r0_live & (((blk33000001_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk33000001_r0_c4_active = (blk33000001_r0_live & (((blk33000001_tok_r0 >> 64'd4) & 1'b1) != 1'b0));
wire blk33000001_r0_c1_commit;
wire blk33000001_r0_c2_commit;
wire blk33000001_r0_c3_commit;
wire [4:0] blk33000001_commit = {blk33000001_r0_c4_active, blk33000001_r0_c3_commit, blk33000001_r0_c2_commit, blk33000001_r0_c1_commit, blk33000001_r0_c0_active};
wire direct_out_b33000001_c2_s0_use_e2_exclude_c2_s0;
wire [31:0] direct_out_b33000001_c2_s1_use_e2_exclude_c2_s1;
wire stream_capture_b1_c1_p0_take_r0;
wire stream_capture_b1_c1_p0_ready_r0;
wire stream_capture_b1_c1_p0_write = ((blk33000001_r0_c1_commit & (!(stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0))) | stream_capture_b1_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b1_c2_p1_ready_r0 = ((!blk33000001_stream_request_i6_r0) | stream_pin_endpoint1_available);
wire [31:0] stream_payload_b1_c2_p1_r0_f0;
wire [31:0] stream_payload_b1_c2_p1_r0_f1;
wire [31:0] stream_payload_b1_c2_p1_r0_f2;
wire [31:0] stream_payload_b1_c2_p1_r0_f3;
wire [31:0] stream_payload_b1_c2_p1_r0_f4;
wire [31:0] stream_payload_b1_c2_p1_r0_f5;
wire [31:0] stream_payload_b1_c2_p1_r0_f6;
wire [31:0] stream_payload_b1_c2_p1_r0_f7;
wire stream_offer_b1_c2_p1 = (blk33000001_r0_c2_commit & blk33000001_stream_request_i6_r0);
wire stream_capture_b1_c3_p2_ready_r0 = ((!captured_output_b1_child0_out0_e3_w1) | stream_pin_endpoint2_available);
wire stream_offer_b1_c3_p2 = (blk33000001_r0_c3_commit & captured_output_b1_child0_out0_e3_w1);
wire capture_b1_c0_s1_enable_source_issue = blk33000001_commit[0];
wire operator0_request = (blk33000001_r0_live & blk33000001_commit[2]);
wire operator0_body_slot0_live = (operator0_request | operator0_body_slot0_live_q);
wire [1:0] operator0_body_slot0_age = (operator0_request ? 2'd0 : operator0_body_slot0_age_q);
wire [1:0] operator0_body_slot0_age_saved = operator0_body_slot0_age_q;
wire operator0_body_slot0_scalar0_owner0;
wire operator0_body_slot0_scalar1_owner0;
wire operator0_body_operator0_event1_s0 = (operator0_body_slot0_live_q & ($unsigned({{62{1'b0}}, operator0_body_slot0_age_saved}) == $unsigned(64'd1)));
wire [31:0] blk33000001_write_1_1_4112_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk33000001_write_1_1_4101_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk33000001_write_1_1_4102_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk33000001_write_1_1_4103_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk33000001_write_1_1_4104_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk33000001_write_1_1_4105_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk33000001_write_1_1_4106_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk33000001_write_1_1_4107_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk33000001_write_1_1_4108_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress8[31:0] : 32'd0);
wire blk33000001_write_1_1_4109_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress9 : 1'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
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
reg arch_r4109;
initial arch_r4109 = 0;
reg arch_r4111;
initial arch_r4111 = 0;
reg [31:0] arch_r4112;
initial arch_r4112 = 0;
reg arch_r4116;
initial arch_r4116 = 0;

// Producer-qualified local completion-value registers
reg lreg_b33000001_c0_s1_1;

wire rr_f22_i0_done;
wire rr_f22_i0_ret;
wire rr_f22_i0_out_scalar_0;
`ifdef SIDERIX_OBSERVE
assign u_rr_f22_i0.siderix_observe = siderix_observe;
assign u_rr_f22_i0.siderix_clock = siderix_clock;
assign u_rr_f22_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f22_i0.siderix_process = siderix_process;
always_comb u_rr_f22_i0.siderix_input_0 = "";
always_comb u_rr_f22_i0.siderix_input_1 = "";
`endif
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
assign stream_pin_endpoint1_quota = blk33000001_r0_c2_active;
assign stream_pin_endpoint1_enqueue = stream_offer_b1_c2_p1;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_payload_b1_c2_p1_r0_f0;
assign stream_pin_endpoint1_field1 = stream_payload_b1_c2_p1_r0_f1;
assign stream_pin_endpoint1_field2 = stream_payload_b1_c2_p1_r0_f2;
assign stream_pin_endpoint1_field3 = stream_payload_b1_c2_p1_r0_f3;
assign stream_pin_endpoint1_field4 = stream_payload_b1_c2_p1_r0_f4;
assign stream_pin_endpoint1_field5 = stream_payload_b1_c2_p1_r0_f5;
assign stream_pin_endpoint1_field6 = stream_payload_b1_c2_p1_r0_f6;
assign stream_pin_endpoint1_field7 = stream_payload_b1_c2_p1_r0_f7;
assign stream_pin_endpoint1_field8 = direct_out_b33000001_c2_s1_use_e2_exclude_c2_s1;
assign stream_pin_endpoint1_field9 = direct_out_b33000001_c2_s0_use_e2_exclude_c2_s0;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = blk33000001_r0_c3_active;
assign stream_pin_endpoint2_enqueue = stream_offer_b1_c3_p2;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = 8'd1;
siderix_kernel__tx_release_f22_region_3_op3 u_rr_f22_i0 (
    .clk(clk),
    .rst_n(rst_n),
    .start(operator0_request),
    .done(rr_f22_i0_done),
    .ret(rr_f22_i0_ret),
    .out_scalar_0(rr_f22_i0_out_scalar_0),
    .in_param_0(operator0_body_slot0_scalar0_owner0),
    .in_param_1(operator0_body_slot0_scalar1_owner0)
);
assign blk33000001_stream_request_i6_r0 = lreg_b33000001_c0_s1_1;
assign captured_output_b1_child0_out0_e3_w1 = (operator0_body_operator0_event1_s0 ? rr_f22_i0_out_scalar_0 : arch_r4116);
assign blk33000001_r0_c1_commit = (blk33000001_r0_c1_active & stream_capture_b1_c1_p0_ready_r0);
assign blk33000001_r0_c2_commit = (blk33000001_r0_c2_active & stream_capture_b1_c2_p1_ready_r0);
assign blk33000001_r0_c3_commit = (blk33000001_r0_c3_active & stream_capture_b1_c3_p2_ready_r0);
wire blk33000001_r0_step = (((blk33000001_r0_live & ((!blk33000001_r0_c1_active) | stream_capture_b1_c1_p0_ready_r0)) & ((!blk33000001_r0_c2_active) | stream_capture_b1_c2_p1_ready_r0)) & ((!blk33000001_r0_c3_active) | stream_capture_b1_c3_p2_ready_r0));
assign direct_out_b33000001_c2_s0_use_e2_exclude_c2_s0 = arch_r4109;
assign direct_out_b33000001_c2_s1_use_e2_exclude_c2_s1 = arch_r4108;
assign stream_capture_b1_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_capture_b1_c1_p0_ready_r0 = ((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) | ((!stream_capture_b1_c1_p0_requested_r0) & (!(endpoint0_ready & (!input_capture_p0_owner_q)))));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & ((((blk33000001_r0_c0_active & stream_pin_endpoint0_peer) | (blk33000001_r0_c1_active & stream_capture_b1_c1_p0_requested_r0)) & (!((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk33000001_r0_c1_commit)))) & (!blk33000001_r0_c1_commit))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_payload_b1_c2_p1_r0_f0 = arch_r4112;
assign stream_payload_b1_c2_p1_r0_f1 = arch_r4101;
assign stream_payload_b1_c2_p1_r0_f2 = arch_r4102;
assign stream_payload_b1_c2_p1_r0_f3 = arch_r4103;
assign stream_payload_b1_c2_p1_r0_f4 = arch_r4104;
assign stream_payload_b1_c2_p1_r0_f5 = arch_r4105;
assign stream_payload_b1_c2_p1_r0_f6 = arch_r4106;
assign stream_payload_b1_c2_p1_r0_f7 = arch_r4107;
wire operator0_body_slot0_done = (operator0_body_slot0_live & ($unsigned({{1{1'b0}}, operator0_body_slot0_age}) == $unsigned(2'd1)));
assign operator0_body_slot0_scalar0_owner0 = arch_r4111;
assign operator0_body_slot0_scalar1_owner0 = arch_r4109;
always @(posedge clk) begin
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk33000001_r0_token_q <= 1'd0;
    else blk33000001_r0_token_q <= ((blk33000001_r0_c3_commit | blk33000001_r0_token_q) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk33000001_tok_r0 <= 4'd1;
    else blk33000001_tok_r0 <= (blk33000001_r0_c3_commit ? 4'd1 : ((blk33000001_r0_live & blk33000001_r0_step) ? ((blk33000001_tok_r0 << 1) | blk33000001_r0_c3_active) : blk33000001_tok_r0));
    if (!rst_n) stream_capture_b1_c1_p0_requested_r0 <= 1'd0;
    else stream_capture_b1_c1_p0_requested_r0 <= (blk33000001_r0_c0_active ? stream_pin_endpoint0_peer : stream_capture_b1_c1_p0_requested_r0);
    if (!rst_n) stream_capture_b1_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p0_full_r0 <= ((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk33000001_r0_c1_commit));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | ((((blk33000001_r0_c0_active & stream_pin_endpoint0_peer) | (blk33000001_r0_c1_active & stream_capture_b1_c1_p0_requested_r0)) & (!((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk33000001_r0_c1_commit)))) & (!blk33000001_r0_c1_commit)));
    if (!rst_n) operator0_body_slot0_live_q <= 1'd0;
    else operator0_body_slot0_live_q <= ((operator0_request | operator0_body_slot0_live_q) & (!operator0_body_slot0_done));
    if (!rst_n) operator0_body_slot0_age_q <= 2'd0;
    else operator0_body_slot0_age_q <= (operator0_request ? 2'd1 : ((operator0_body_slot0_live_q & ($unsigned(operator0_body_slot0_age_q) < $unsigned(2'd2))) ? (operator0_body_slot0_age_q + 2'd1) : operator0_body_slot0_age_q));
    if (!rst_n) operator0_r0_complete_q <= 1'd0;
    else operator0_r0_complete_q <= (blk33000001_r0_c3_commit ? (operator0_request & rr_f22_i0_done) : (rr_f22_i0_done | (operator0_r0_complete_q & (!operator0_request))));
end

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk33000001_commit[0])) begin
    if (siderix_stream_input == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_input, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4111_c0_we = (blk33000001_r0_live && blk33000001_commit[0]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk33000001_r0_live) begin
        end
        if (blk33000001_r0_c3_commit) begin
        end
    end
    if (stream_capture_b1_c1_p0_write) arch_r4101 <= blk33000001_write_1_1_4101_data;
    if (stream_capture_b1_c1_p0_write) arch_r4102 <= blk33000001_write_1_1_4102_data;
    if (stream_capture_b1_c1_p0_write) arch_r4103 <= blk33000001_write_1_1_4103_data;
    if (stream_capture_b1_c1_p0_write) arch_r4104 <= blk33000001_write_1_1_4104_data;
    if (stream_capture_b1_c1_p0_write) arch_r4105 <= blk33000001_write_1_1_4105_data;
    if (stream_capture_b1_c1_p0_write) arch_r4106 <= blk33000001_write_1_1_4106_data;
    if (stream_capture_b1_c1_p0_write) arch_r4107 <= blk33000001_write_1_1_4107_data;
    if (stream_capture_b1_c1_p0_write) arch_r4108 <= blk33000001_write_1_1_4108_data;
    if (stream_capture_b1_c1_p0_write) arch_r4109 <= blk33000001_write_1_1_4109_data;
    if (arch_r4111_c0_we) arch_r4111 <= stream_pin_endpoint0_peer;
    if (stream_capture_b1_c1_p0_write) arch_r4112 <= blk33000001_write_1_1_4112_data;
    if (operator0_body_operator0_event1_s0) arch_r4116 <= rr_f22_i0_out_scalar_0;
end

always @(posedge clk) begin
    if (capture_b1_c0_s1_enable_source_issue) lreg_b33000001_c0_s1_1 <= stream_pin_endpoint0_peer;
end

endmodule
