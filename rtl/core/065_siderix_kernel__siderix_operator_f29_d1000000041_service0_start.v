// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f29_d1000000041_service0_start (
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
    output [23:0] stream_pin_endpoint0_field0,
    output [23:0] stream_pin_endpoint0_field1,
    output [23:0] stream_pin_endpoint0_field2,
    input [23:0] stream_pin_endpoint0_ingress0,
    input [23:0] stream_pin_endpoint0_ingress1,
    input [23:0] stream_pin_endpoint0_ingress2,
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
    output [23:0] stream_pin_endpoint1_field0,
    output [23:0] stream_pin_endpoint1_field1,
    output [23:0] stream_pin_endpoint1_field2,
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
    output [23:0] stream_pin_endpoint2_field0,
    output [23:0] stream_pin_endpoint2_field1,
    output [23:0] stream_pin_endpoint2_field2,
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
    input stream_pin_endpoint3_available_next,
    output stream_pin_endpoint3_reserved_next,
    output stream_pin_endpoint3_quota_next,
    output [7:0] stream_pin_endpoint3_field0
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
    string siderix_stream_transfers;
    string siderix_stream_slot0;
    string siderix_stream_slot1;
    string siderix_stream_order;
    `endif
    // M14 kernel interface contract:
//   param `transfers` (in, stream [72b, 3 field(s), 9B storage], axis, data=72b) → stream `transfers`
//   param `slot0` (out, stream [72b, 3 field(s), 9B storage], axis, data=72b) → stream `slot0`
//   param `slot1` (out, stream [72b, 3 field(s), 9B storage], axis, data=72b) → stream `slot1`
//   param `order` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `order`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk24000001_admission_first_q = 1'd1;
reg blk24000001_token_first_s0 = 1'd0;
reg blk24000001_token_first_s1 = 1'd0;
reg blk24000001_token_last_token_s0 = 1'd0;
reg blk24000001_token_last_token_s1 = 1'd0;
reg blk24000001_r0_pending_q = 1'd1;
reg launch_seen_q = 1'd0;
reg blk24000001_r0_token_q = 1'd0;
reg [1:0] blk24000001_valid_q = 2'd0;
reg stream_capture_b1_c0_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_reserved_b1_p1 = 1'd0;
reg stream_reserved_b1_p2 = 1'd0;
reg stream_reserved_b1_p3 = 1'd0;
reg [16:0] pipeline_b1_v4100_g0_q = 17'd0;
reg [16:0] pipeline_b1_v4101_g0_q = 17'd0;
reg [16:0] pipeline_b1_v4102_g0_q = 17'd0;
wire [16:0] pipeline_b1_v4101_g0_read_e1_w17s = pipeline_b1_v4101_g0_q;
wire [30:0] direct_out_b24000001_c1_s0_use_e1_exclude_c1_s0 = ({{15{(($signed(pipeline_b1_v4101_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4101_g0_read_e1_w17s} >> 1);
wire [2:0] direct_out_b24000001_c1_s1_use_e1_exclude_c1_s1 = ({{1{1'b0}}, direct_out_b24000001_c1_s0_use_e1_exclude_c1_s0[1:0]} & 3'd2);
wire pipeline_b1_v4101_g0_read_e1_w1s = pipeline_b1_v4101_g0_q;
wire [1:0] direct_out_b24000001_c1_s4_use_e1_exclude_c1_s4 = ({{1{(($signed(pipeline_b1_v4101_g0_read_e1_w1s) < 1'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4101_g0_read_e1_w1s} & 2'd1);
wire [29:0] direct_out_b24000001_c1_s2_use_e1_exclude_c1_s2 = ({{15{(($signed(pipeline_b1_v4101_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4101_g0_read_e1_w17s} >> 2);
wire [3:0] direct_out_b24000001_c1_s3_use_e1_exclude_c1_s3 = ({{1{1'b0}}, direct_out_b24000001_c1_s2_use_e1_exclude_c1_s2[2:0]} & 4'd4);
wire [3:0] direct_out_b24000001_c1_s5_use_e1_exclude_c1_s5 = ({{2{(($signed(direct_out_b24000001_c1_s4_use_e1_exclude_c1_s4) < 2'sd0) ? 1'b1 : 1'b0)}}, direct_out_b24000001_c1_s4_use_e1_exclude_c1_s4} | direct_out_b24000001_c1_s3_use_e1_exclude_c1_s3);
wire [3:0] direct_out_b24000001_c1_s6_use_e1_exclude_c1_s6 = ({{1{(($signed(direct_out_b24000001_c1_s1_use_e1_exclude_c1_s1) < 3'sd0) ? 1'b1 : 1'b0)}}, direct_out_b24000001_c1_s1_use_e1_exclude_c1_s1} | direct_out_b24000001_c1_s5_use_e1_exclude_c1_s5);
wire direct_out_b24000001_c1_s7_use_e1_exclude_c1_s7 = (|{{28{(($signed(direct_out_b24000001_c1_s6_use_e1_exclude_c1_s6) < 4'sd0) ? 1'b1 : 1'b0)}}, direct_out_b24000001_c1_s6_use_e1_exclude_c1_s6});
wire [2:0] direct_out_b24000001_c1_s10_use_e1_exclude_c1_s10 = ({{1{1'b0}}, direct_out_b24000001_c1_s2_use_e1_exclude_c1_s2[1:0]} & 3'd2);
wire [1:0] direct_out_b24000001_c1_s9_use_e1_exclude_c1_s9 = ({{1{1'b0}}, direct_out_b24000001_c1_s0_use_e1_exclude_c1_s0[0]} & 2'd1);
wire [28:0] direct_out_b24000001_c1_s11_use_e1_exclude_c1_s11 = ({{15{(($signed(pipeline_b1_v4101_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4101_g0_read_e1_w17s} >> 3);
wire [3:0] direct_out_b24000001_c1_s12_use_e1_exclude_c1_s12 = ({{1{1'b0}}, direct_out_b24000001_c1_s11_use_e1_exclude_c1_s11[2:0]} & 4'd4);
wire [3:0] direct_out_b24000001_c1_s13_use_e1_exclude_c1_s13 = ({{2{(($signed(direct_out_b24000001_c1_s9_use_e1_exclude_c1_s9) < 2'sd0) ? 1'b1 : 1'b0)}}, direct_out_b24000001_c1_s9_use_e1_exclude_c1_s9} | direct_out_b24000001_c1_s12_use_e1_exclude_c1_s12);
wire [3:0] direct_out_b24000001_c1_s14_use_e1_exclude_c1_s14 = ({{1{(($signed(direct_out_b24000001_c1_s10_use_e1_exclude_c1_s10) < 3'sd0) ? 1'b1 : 1'b0)}}, direct_out_b24000001_c1_s10_use_e1_exclude_c1_s10} | direct_out_b24000001_c1_s13_use_e1_exclude_c1_s13);
wire direct_out_b24000001_c1_s15_use_e1_exclude_c1_s15 = (|{{28{(($signed(direct_out_b24000001_c1_s14_use_e1_exclude_c1_s14) < 4'sd0) ? 1'b1 : 1'b0)}}, direct_out_b24000001_c1_s14_use_e1_exclude_c1_s14});
wire direct_out_b24000001_c1_s17_use_e1_exclude_c1_s17 = ($unsigned(32'd15) < $unsigned({{15{(($signed(pipeline_b1_v4101_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4101_g0_read_e1_w17s}));
wire blk24000001_admission_first = blk24000001_admission_first_q;
wire blk24000001_r0_preparation;
wire blk24000001_r0_admit;
wire blk24000001_r0_preparation_next;
wire blk24000001_r0_live = blk24000001_r0_token_q;
wire blk24000001_r0_c1_active = (blk24000001_r0_live & (((blk24000001_valid_q >> 1'd0) & 1'b1) != 1'b0));
wire blk24000001_r0_c1_selected = (blk24000001_r0_c1_active & blk24000001_r0_live);
wire [26:0] direct_out_b24000001_c1_s18_use_e1_exclude_c1_s18 = ({{15{(($signed(pipeline_b1_v4101_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4101_g0_read_e1_w17s} >> 5);
wire [1:0] direct_out_b24000001_c1_s19_use_e1_exclude_c1_s19 = ({{1{1'b0}}, direct_out_b24000001_c1_s18_use_e1_exclude_c1_s18[0]} & 2'd1);
wire direct_out_b24000001_c1_s20_use_e1_exclude_c1_s20 = direct_out_b24000001_c1_s19_use_e1_exclude_c1_s19[0];
wire [1:0] blk24000001_valid_next_use_e0 = (((blk24000001_valid_q & (2'd3 ^ {{1{1'b0}}, blk24000001_r0_c1_selected})) << 1) | {{1{1'b0}}, blk24000001_r0_admit});
wire [16:0] pipeline_b1_v4102_g0_read_e1_w17s = pipeline_b1_v4102_g0_q;
wire [16:0] pipeline_b1_v4100_g0_read_e1_w17s = pipeline_b1_v4100_g0_q;
wire blk24000001_r0_live_next = (blk24000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
wire stream_capture_b1_c0_p0_take_r0;
wire stream_capture_b1_c0_p0_admission_ready_r0 = (stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0);
wire input_capture_p0_next_owner = (((((blk24000001_r0_preparation_next & stream_pin_endpoint1_available_next) & stream_pin_endpoint2_available_next) & stream_pin_endpoint3_available_next) & (!((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk24000001_r0_admit)))) ? 1'd0 : input_capture_p0_owner_q);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire [23:0] stream_payload_b1_c1_p1_r0_f0 = {{7{(($signed(pipeline_b1_v4102_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4102_g0_read_e1_w17s};
wire [23:0] stream_payload_b1_c1_p1_r0_f1 = {{7{(($signed(pipeline_b1_v4100_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4100_g0_read_e1_w17s};
wire [23:0] stream_payload_b1_c1_p1_r0_f2;
wire stream_offer_b1_c1_p1 = (blk24000001_r0_c1_selected & direct_out_b24000001_c1_s7_use_e1_exclude_c1_s7);
wire endpoint1_reserved_next = ((stream_reserved_b1_p1 + blk24000001_r0_admit) - blk24000001_r0_c1_selected);
wire endpoint1_reserved = stream_reserved_b1_p1;
wire endpoint1_release = (blk24000001_r0_c1_selected & (!direct_out_b24000001_c1_s7_use_e1_exclude_c1_s7));
wire [23:0] stream_payload_b1_c1_p2_r0_f0 = {{7{(($signed(pipeline_b1_v4102_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4102_g0_read_e1_w17s};
wire [23:0] stream_payload_b1_c1_p2_r0_f1 = {{7{(($signed(pipeline_b1_v4100_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4100_g0_read_e1_w17s};
wire [23:0] stream_payload_b1_c1_p2_r0_f2;
wire stream_offer_b1_c1_p2 = (blk24000001_r0_c1_selected & direct_out_b24000001_c1_s15_use_e1_exclude_c1_s15);
wire endpoint2_reserved_next = ((stream_reserved_b1_p2 + blk24000001_r0_admit) - blk24000001_r0_c1_selected);
wire endpoint2_reserved = stream_reserved_b1_p2;
wire endpoint2_release = (blk24000001_r0_c1_selected & (!direct_out_b24000001_c1_s15_use_e1_exclude_c1_s15));
wire [7:0] stream_payload_b1_c1_p3_r0_f0 = {{7{1'b0}}, direct_out_b24000001_c1_s20_use_e1_exclude_c1_s20};
wire stream_offer_b1_c1_p3 = (blk24000001_r0_c1_selected & direct_out_b24000001_c1_s17_use_e1_exclude_c1_s17);
wire endpoint3_reserved_next = ((stream_reserved_b1_p3 + blk24000001_r0_admit) - blk24000001_r0_c1_selected);
wire endpoint3_reserved = stream_reserved_b1_p3;
wire endpoint3_release = (blk24000001_r0_c1_selected & (!direct_out_b24000001_c1_s17_use_e1_exclude_c1_s17));
wire [16:0] blk24000001_write_1_0_4102_data = stream_pin_endpoint0_ingress0[16:0];
wire [16:0] blk24000001_write_1_0_4100_data = stream_pin_endpoint0_ingress1[16:0];
wire [16:0] blk24000001_write_1_0_4101_data = stream_pin_endpoint0_ingress2[16:0];
wire [3:0] fu_c0_int_addsub__w4__s4__s4__VLUT4_0_a_drive = (blk24000001_r0_live ? direct_out_b24000001_c1_s6_use_e1_exclude_c1_s6 : 4'd0);
wire [3:0] fu_c0_int_addsub__w4__s4__s4__VLUT4_1_a_drive = (blk24000001_r0_live ? direct_out_b24000001_c1_s14_use_e1_exclude_c1_s14 : 4'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).

// FU c0.int_addsub__w4__s4__s4__VLUT4[0]
wire [3:0] fu_c0_int_addsub__w4__s4__s4__VLUT4_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(4),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w4__s4__s4__VLUT4_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk24000001_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w4__s4__s4__VLUT4_0_a_drive),
    .b(4'd0),
    .y(fu_c0_int_addsub__w4__s4__s4__VLUT4_0_y)
);

// FU c0.int_addsub__w4__s4__s4__VLUT4[1]
wire [3:0] fu_c0_int_addsub__w4__s4__s4__VLUT4_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(4),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w4__s4__s4__VLUT4_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk24000001_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w4__s4__s4__VLUT4_1_a_drive),
    .b(4'd0),
    .y(fu_c0_int_addsub__w4__s4__s4__VLUT4_1_y)
);

wire [16:0] rescaled_b24000001_c1_s8 = $unsigned($signed({{13{fu_c0_int_addsub__w4__s4__s4__VLUT4_0_y[3]}}, fu_c0_int_addsub__w4__s4__s4__VLUT4_0_y}));
wire [16:0] rescaled_b24000001_c1_s16 = $unsigned($signed({{13{fu_c0_int_addsub__w4__s4__s4__VLUT4_1_y[3]}}, fu_c0_int_addsub__w4__s4__s4__VLUT4_1_y}));
assign stream_pin_endpoint0_available = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_handshake;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = stream_pin_endpoint0_ingress0;
assign stream_pin_endpoint0_field1 = stream_pin_endpoint0_ingress1;
assign stream_pin_endpoint0_field2 = stream_pin_endpoint0_ingress2;
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = endpoint1_reserved;
assign stream_pin_endpoint1_quota = blk24000001_r0_preparation;
assign stream_pin_endpoint1_enqueue = stream_offer_b1_c1_p1;
assign stream_pin_endpoint1_release = endpoint1_release;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_reserved_next = endpoint1_reserved_next;
assign stream_pin_endpoint1_quota_next = blk24000001_r0_preparation_next;
assign stream_pin_endpoint1_field0 = stream_payload_b1_c1_p1_r0_f0;
assign stream_pin_endpoint1_field1 = stream_payload_b1_c1_p1_r0_f1;
assign stream_pin_endpoint1_field2 = stream_payload_b1_c1_p1_r0_f2;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = endpoint2_reserved;
assign stream_pin_endpoint2_quota = blk24000001_r0_preparation;
assign stream_pin_endpoint2_enqueue = stream_offer_b1_c1_p2;
assign stream_pin_endpoint2_release = endpoint2_release;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_reserved_next = endpoint2_reserved_next;
assign stream_pin_endpoint2_quota_next = blk24000001_r0_preparation_next;
assign stream_pin_endpoint2_field0 = stream_payload_b1_c1_p2_r0_f0;
assign stream_pin_endpoint2_field1 = stream_payload_b1_c1_p2_r0_f1;
assign stream_pin_endpoint2_field2 = stream_payload_b1_c1_p2_r0_f2;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = endpoint3_reserved;
assign stream_pin_endpoint3_quota = blk24000001_r0_preparation;
assign stream_pin_endpoint3_enqueue = stream_offer_b1_c1_p3;
assign stream_pin_endpoint3_release = endpoint3_release;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_reserved_next = endpoint3_reserved_next;
assign stream_pin_endpoint3_quota_next = blk24000001_r0_preparation_next;
assign stream_pin_endpoint3_field0 = stream_payload_b1_c1_p3_r0_f0;
assign blk24000001_r0_preparation = (blk24000001_r0_live & blk24000001_r0_pending_q);
assign blk24000001_r0_admit = (((((blk24000001_r0_live & blk24000001_r0_pending_q) & stream_pin_endpoint1_available) & stream_pin_endpoint2_available) & stream_pin_endpoint3_available) & stream_capture_b1_c0_p0_admission_ready_r0);
assign blk24000001_r0_preparation_next = (blk24000001_r0_live_next & blk24000001_r0_pending_q);
assign stream_capture_b1_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_payload_b1_c1_p1_r0_f2 = {{7{rescaled_b24000001_c1_s8[16]}}, rescaled_b24000001_c1_s8};
assign stream_payload_b1_c1_p2_r0_f2 = {{7{rescaled_b24000001_c1_s16[16]}}, rescaled_b24000001_c1_s16};
always @(posedge clk) begin
    if (!rst_n) blk24000001_admission_first_q <= 1'd1;
    else blk24000001_admission_first_q <= (blk24000001_r0_admit ? 1'd0 : blk24000001_admission_first_q);
    if (!rst_n) blk24000001_token_first_s0 <= 1'd0;
    else blk24000001_token_first_s0 <= blk24000001_admission_first;
    if (!rst_n) blk24000001_token_first_s1 <= 1'd0;
    else blk24000001_token_first_s1 <= blk24000001_token_first_s0;
    if (!rst_n) blk24000001_token_last_token_s0 <= 1'd0;
    else blk24000001_token_last_token_s0 <= 1'd0;
    if (!rst_n) blk24000001_token_last_token_s1 <= 1'd0;
    else blk24000001_token_last_token_s1 <= blk24000001_token_last_token_s0;
    if (!rst_n) blk24000001_r0_pending_q <= 1'd1;
    else blk24000001_r0_pending_q <= (1'd0 ? 1'd1 : blk24000001_r0_pending_q);
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk24000001_r0_token_q <= 1'd0;
    else blk24000001_r0_token_q <= (blk24000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk24000001_valid_q <= 2'd0;
    else blk24000001_valid_q <= blk24000001_valid_next_use_e0;
    if (!rst_n) stream_capture_b1_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c0_p0_full_r0 <= ((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk24000001_r0_admit));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((((blk24000001_r0_preparation_next & stream_pin_endpoint1_available_next) & stream_pin_endpoint2_available_next) & stream_pin_endpoint3_available_next) & (!((stream_capture_b1_c0_p0_full_r0 | stream_capture_b1_c0_p0_take_r0) & (!blk24000001_r0_admit))));
    if (!rst_n) stream_reserved_b1_p1 <= 1'd0;
    else stream_reserved_b1_p1 <= ((stream_reserved_b1_p1 + blk24000001_r0_admit) - blk24000001_r0_c1_selected);
    if (!rst_n) stream_reserved_b1_p2 <= 1'd0;
    else stream_reserved_b1_p2 <= ((stream_reserved_b1_p2 + blk24000001_r0_admit) - blk24000001_r0_c1_selected);
    if (!rst_n) stream_reserved_b1_p3 <= 1'd0;
    else stream_reserved_b1_p3 <= ((stream_reserved_b1_p3 + blk24000001_r0_admit) - blk24000001_r0_c1_selected);
    pipeline_b1_v4100_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk24000001_write_1_0_4100_data : pipeline_b1_v4100_g0_q);
    pipeline_b1_v4101_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk24000001_write_1_0_4101_data : pipeline_b1_v4101_g0_q);
    pipeline_b1_v4102_g0_q <= (stream_capture_b1_c0_p0_take_r0 ? blk24000001_write_1_0_4102_data : pipeline_b1_v4102_g0_q);
end

// Architectural write networks (one-hot per context row)

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk24000001_r0_live) begin
        end
    end
end

endmodule
