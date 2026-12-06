// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000037_service48_start (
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
    output [23:0] stream_pin_endpoint0_field3,
    input [23:0] stream_pin_endpoint0_ingress0,
    input [23:0] stream_pin_endpoint0_ingress1,
    input [23:0] stream_pin_endpoint0_ingress2,
    input [23:0] stream_pin_endpoint0_ingress3,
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
    output [23:0] stream_pin_endpoint1_field23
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
    string siderix_stream_rows;
    `endif
    // M14 kernel interface contract:
//   param `input` (in, stream [96b, 4 field(s), 12B storage], axis, data=96b) → stream `input`
//   param `rows` (out, stream [576b, 24 field(s), 72B storage], axis, data=576b) → stream `rows`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg scalar_egress_pending_q = 1'd0;
reg [2:0] service_reissue_gap_q = 3'd0;
reg blk45000000_r0_token_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q = 1'd0;
reg stream_capture_b0_c1_p0_full_r0 = 1'd0;
reg stream_capture_b0_c1_p0_acquired_q = 1'd0;
reg stream_capture_b0_c2_p0_full_r0 = 1'd0;
reg stream_capture_b0_c2_p0_acquired_q = 1'd0;
reg stream_capture_b0_c3_p0_full_r0 = 1'd0;
reg stream_capture_b0_c3_p0_acquired_q = 1'd0;
reg stream_capture_b0_c4_p0_full_r0 = 1'd0;
reg stream_capture_b0_c4_p0_acquired_q = 1'd0;
reg stream_capture_b0_c5_p0_full_r0 = 1'd0;
reg stream_capture_b0_c5_p0_acquired_q = 1'd0;
reg [2:0] input_capture_p0_owner_q = 3'd0;
reg endpoint0_ready_q = 1'd0;
reg [2:0] scalar_stage_r0 = 3'd0;
wire scalar_entry_available = (!(blk45000000_r0_token_q | scalar_egress_pending_q));
wire blk45000000_r0_live;
wire blk45000000_r0_c0_active = (blk45000000_r0_live & (!(|scalar_stage_r0)));
wire blk45000000_r0_c1_active = (blk45000000_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk45000000_r0_c2_active = (blk45000000_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk45000000_r0_c3_active = (blk45000000_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk45000000_r0_c4_active = (blk45000000_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk45000000_r0_c5_active = (blk45000000_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk45000000_r0_c6_active = (blk45000000_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk45000000_r0_c0_commit;
wire blk45000000_r0_c1_commit;
wire blk45000000_r0_c2_commit;
wire blk45000000_r0_c3_commit;
wire blk45000000_r0_c4_commit;
wire blk45000000_r0_c5_commit;
wire blk45000000_r0_c6_commit = (blk45000000_r0_c6_active & stream_pin_endpoint1_available);
wire service_reissue = (control_pin_launch_level & (scalar_entry_available & (!(|service_reissue_gap_q))));
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_write = ((blk45000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c1_p0_take_r0;
wire stream_capture_b0_c1_p0_ready_r0 = (stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0);
wire stream_capture_b0_c1_p0_write = ((blk45000000_r0_c1_commit & (!(stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0))) | stream_capture_b0_c1_p0_take_r0);
wire stream_capture_b0_c2_p0_take_r0;
wire stream_capture_b0_c2_p0_ready_r0 = (stream_capture_b0_c2_p0_full_r0 | stream_capture_b0_c2_p0_take_r0);
wire stream_capture_b0_c2_p0_write = ((blk45000000_r0_c2_commit & (!(stream_capture_b0_c2_p0_full_r0 | stream_capture_b0_c2_p0_take_r0))) | stream_capture_b0_c2_p0_take_r0);
wire stream_capture_b0_c3_p0_take_r0;
wire stream_capture_b0_c3_p0_ready_r0 = (stream_capture_b0_c3_p0_full_r0 | stream_capture_b0_c3_p0_take_r0);
wire stream_capture_b0_c3_p0_write = ((blk45000000_r0_c3_commit & (!(stream_capture_b0_c3_p0_full_r0 | stream_capture_b0_c3_p0_take_r0))) | stream_capture_b0_c3_p0_take_r0);
wire stream_capture_b0_c4_p0_take_r0;
wire stream_capture_b0_c4_p0_ready_r0 = (stream_capture_b0_c4_p0_full_r0 | stream_capture_b0_c4_p0_take_r0);
wire stream_capture_b0_c4_p0_write = ((blk45000000_r0_c4_commit & (!(stream_capture_b0_c4_p0_full_r0 | stream_capture_b0_c4_p0_take_r0))) | stream_capture_b0_c4_p0_take_r0);
wire stream_capture_b0_c5_p0_take_r0;
wire stream_capture_b0_c5_p0_ready_r0 = (stream_capture_b0_c5_p0_full_r0 | stream_capture_b0_c5_p0_take_r0);
wire stream_capture_b0_c5_p0_write = ((blk45000000_r0_c5_commit & (!(stream_capture_b0_c5_p0_full_r0 | stream_capture_b0_c5_p0_take_r0))) | stream_capture_b0_c5_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire [23:0] stream_payload_b0_c6_p1_r0_f0;
wire [23:0] stream_payload_b0_c6_p1_r0_f1;
wire [23:0] stream_payload_b0_c6_p1_r0_f2;
wire [23:0] stream_payload_b0_c6_p1_r0_f3;
wire [23:0] stream_payload_b0_c6_p1_r0_f4;
wire [23:0] stream_payload_b0_c6_p1_r0_f5;
wire [23:0] stream_payload_b0_c6_p1_r0_f6;
wire [23:0] stream_payload_b0_c6_p1_r0_f7;
wire [23:0] stream_payload_b0_c6_p1_r0_f8;
wire [23:0] stream_payload_b0_c6_p1_r0_f9;
wire [23:0] stream_payload_b0_c6_p1_r0_f10;
wire [23:0] stream_payload_b0_c6_p1_r0_f11;
wire [23:0] stream_payload_b0_c6_p1_r0_f12;
wire [23:0] stream_payload_b0_c6_p1_r0_f13;
wire [23:0] stream_payload_b0_c6_p1_r0_f14;
wire [23:0] stream_payload_b0_c6_p1_r0_f15;
wire [23:0] stream_payload_b0_c6_p1_r0_f16;
wire [23:0] stream_payload_b0_c6_p1_r0_f17;
wire [23:0] stream_payload_b0_c6_p1_r0_f18;
wire [23:0] stream_payload_b0_c6_p1_r0_f19;
wire [23:0] stream_payload_b0_c6_p1_r0_f20;
wire [23:0] stream_payload_b0_c6_p1_r0_f21;
wire [23:0] stream_payload_b0_c6_p1_r0_f22;
wire [23:0] stream_payload_b0_c6_p1_r0_f23;
wire [17:0] blk45000000_write_1_0_4116_data = stream_pin_endpoint0_ingress0[17:0];
wire [17:0] blk45000000_write_1_0_4113_data = stream_pin_endpoint0_ingress1[17:0];
wire [17:0] blk45000000_write_1_0_4114_data = stream_pin_endpoint0_ingress2[17:0];
wire [17:0] blk45000000_write_1_0_4115_data = stream_pin_endpoint0_ingress3[17:0];
wire [17:0] blk45000000_write_1_1_4117_data = stream_pin_endpoint0_ingress0[17:0];
wire [17:0] blk45000000_write_1_1_4110_data = stream_pin_endpoint0_ingress1[17:0];
wire [17:0] blk45000000_write_1_1_4111_data = stream_pin_endpoint0_ingress2[17:0];
wire [17:0] blk45000000_write_1_1_4112_data = stream_pin_endpoint0_ingress3[17:0];
wire [17:0] blk45000000_write_1_2_4118_data = stream_pin_endpoint0_ingress0[17:0];
wire [17:0] blk45000000_write_1_2_4107_data = stream_pin_endpoint0_ingress1[17:0];
wire [17:0] blk45000000_write_1_2_4108_data = stream_pin_endpoint0_ingress2[17:0];
wire [17:0] blk45000000_write_1_2_4109_data = stream_pin_endpoint0_ingress3[17:0];
wire [17:0] blk45000000_write_1_3_4119_data = stream_pin_endpoint0_ingress0[17:0];
wire [17:0] blk45000000_write_1_3_4104_data = stream_pin_endpoint0_ingress1[17:0];
wire [17:0] blk45000000_write_1_3_4105_data = stream_pin_endpoint0_ingress2[17:0];
wire [17:0] blk45000000_write_1_3_4106_data = stream_pin_endpoint0_ingress3[17:0];
wire [17:0] blk45000000_write_1_4_4120_data = stream_pin_endpoint0_ingress0[17:0];
wire [17:0] blk45000000_write_1_4_4101_data = stream_pin_endpoint0_ingress1[17:0];
wire [17:0] blk45000000_write_1_4_4102_data = stream_pin_endpoint0_ingress2[17:0];
wire [17:0] blk45000000_write_1_4_4103_data = stream_pin_endpoint0_ingress3[17:0];
wire [17:0] blk45000000_write_1_5_4121_data = stream_pin_endpoint0_ingress0[17:0];
wire [17:0] blk45000000_write_1_5_4098_data = stream_pin_endpoint0_ingress1[17:0];
wire [17:0] blk45000000_write_1_5_4099_data = stream_pin_endpoint0_ingress2[17:0];
wire [17:0] blk45000000_write_1_5_4100_data = stream_pin_endpoint0_ingress3[17:0];
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [17:0] arch_r4098;
initial arch_r4098 = 0;
reg [17:0] arch_r4099;
initial arch_r4099 = 0;
reg [17:0] arch_r4100;
initial arch_r4100 = 0;
reg [17:0] arch_r4101;
initial arch_r4101 = 0;
reg [17:0] arch_r4102;
initial arch_r4102 = 0;
reg [17:0] arch_r4103;
initial arch_r4103 = 0;
reg [17:0] arch_r4104;
initial arch_r4104 = 0;
reg [17:0] arch_r4105;
initial arch_r4105 = 0;
reg [17:0] arch_r4106;
initial arch_r4106 = 0;
reg [17:0] arch_r4107;
initial arch_r4107 = 0;
reg [17:0] arch_r4108;
initial arch_r4108 = 0;
reg [17:0] arch_r4109;
initial arch_r4109 = 0;
reg [17:0] arch_r4110;
initial arch_r4110 = 0;
reg [17:0] arch_r4111;
initial arch_r4111 = 0;
reg [17:0] arch_r4112;
initial arch_r4112 = 0;
reg [17:0] arch_r4113;
initial arch_r4113 = 0;
reg [17:0] arch_r4114;
initial arch_r4114 = 0;
reg [17:0] arch_r4115;
initial arch_r4115 = 0;
reg [17:0] arch_r4116;
initial arch_r4116 = 0;
reg [17:0] arch_r4117;
initial arch_r4117 = 0;
reg [17:0] arch_r4118;
initial arch_r4118 = 0;
reg [17:0] arch_r4119;
initial arch_r4119 = 0;
reg [17:0] arch_r4120;
initial arch_r4120 = 0;
reg [17:0] arch_r4121;
initial arch_r4121 = 0;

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
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = 1'd0;
assign stream_pin_endpoint1_quota = blk45000000_r0_c6_active;
assign stream_pin_endpoint1_enqueue = blk45000000_r0_c6_commit;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_payload_b0_c6_p1_r0_f0;
assign stream_pin_endpoint1_field1 = stream_payload_b0_c6_p1_r0_f1;
assign stream_pin_endpoint1_field2 = stream_payload_b0_c6_p1_r0_f2;
assign stream_pin_endpoint1_field3 = stream_payload_b0_c6_p1_r0_f3;
assign stream_pin_endpoint1_field4 = stream_payload_b0_c6_p1_r0_f4;
assign stream_pin_endpoint1_field5 = stream_payload_b0_c6_p1_r0_f5;
assign stream_pin_endpoint1_field6 = stream_payload_b0_c6_p1_r0_f6;
assign stream_pin_endpoint1_field7 = stream_payload_b0_c6_p1_r0_f7;
assign stream_pin_endpoint1_field8 = stream_payload_b0_c6_p1_r0_f8;
assign stream_pin_endpoint1_field9 = stream_payload_b0_c6_p1_r0_f9;
assign stream_pin_endpoint1_field10 = stream_payload_b0_c6_p1_r0_f10;
assign stream_pin_endpoint1_field11 = stream_payload_b0_c6_p1_r0_f11;
assign stream_pin_endpoint1_field12 = stream_payload_b0_c6_p1_r0_f12;
assign stream_pin_endpoint1_field13 = stream_payload_b0_c6_p1_r0_f13;
assign stream_pin_endpoint1_field14 = stream_payload_b0_c6_p1_r0_f14;
assign stream_pin_endpoint1_field15 = stream_payload_b0_c6_p1_r0_f15;
assign stream_pin_endpoint1_field16 = stream_payload_b0_c6_p1_r0_f16;
assign stream_pin_endpoint1_field17 = stream_payload_b0_c6_p1_r0_f17;
assign stream_pin_endpoint1_field18 = stream_payload_b0_c6_p1_r0_f18;
assign stream_pin_endpoint1_field19 = stream_payload_b0_c6_p1_r0_f19;
assign stream_pin_endpoint1_field20 = stream_payload_b0_c6_p1_r0_f20;
assign stream_pin_endpoint1_field21 = stream_payload_b0_c6_p1_r0_f21;
assign stream_pin_endpoint1_field22 = stream_payload_b0_c6_p1_r0_f22;
assign stream_pin_endpoint1_field23 = stream_payload_b0_c6_p1_r0_f23;
assign blk45000000_r0_live = (blk45000000_r0_token_q | service_reissue);
assign blk45000000_r0_c0_commit = (blk45000000_r0_c0_active & stream_capture_b0_c0_p0_ready_r0);
assign blk45000000_r0_c1_commit = (blk45000000_r0_c1_active & stream_capture_b0_c1_p0_ready_r0);
assign blk45000000_r0_c2_commit = (blk45000000_r0_c2_active & stream_capture_b0_c2_p0_ready_r0);
assign blk45000000_r0_c3_commit = (blk45000000_r0_c3_active & stream_capture_b0_c3_p0_ready_r0);
assign blk45000000_r0_c4_commit = (blk45000000_r0_c4_active & stream_capture_b0_c4_p0_ready_r0);
assign blk45000000_r0_c5_commit = (blk45000000_r0_c5_active & stream_capture_b0_c5_p0_ready_r0);
wire blk45000000_r0_step = (((((((blk45000000_r0_live & ((!blk45000000_r0_c0_active) | stream_capture_b0_c0_p0_ready_r0)) & ((!blk45000000_r0_c1_active) | stream_capture_b0_c1_p0_ready_r0)) & ((!blk45000000_r0_c2_active) | stream_capture_b0_c2_p0_ready_r0)) & ((!blk45000000_r0_c3_active) | stream_capture_b0_c3_p0_ready_r0)) & ((!blk45000000_r0_c4_active) | stream_capture_b0_c4_p0_ready_r0)) & ((!blk45000000_r0_c5_active) | stream_capture_b0_c5_p0_ready_r0)) & ((!blk45000000_r0_c6_active) | stream_pin_endpoint1_available));
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!(|input_capture_p0_owner_q)));
assign stream_capture_b0_c1_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(3'd1)));
assign stream_capture_b0_c2_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(3'd2)));
assign stream_capture_b0_c3_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(3'd3)));
assign stream_capture_b0_c4_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(3'd4)));
assign stream_capture_b0_c5_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(3'd5)));
wire [2:0] input_capture_p0_next_owner = (((!((((((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) | (((!((stream_capture_b0_c1_p0_acquired_q | stream_capture_b0_c1_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0))))) | (((!((stream_capture_b0_c2_p0_acquired_q | stream_capture_b0_c2_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c2_p0_full_r0 | stream_capture_b0_c2_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c2_p0_full_r0 & stream_capture_b0_c2_p0_take_r0))))) | (((!((stream_capture_b0_c3_p0_acquired_q | stream_capture_b0_c3_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c3_p0_full_r0 | stream_capture_b0_c3_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c3_p0_full_r0 & stream_capture_b0_c3_p0_take_r0))))) | (((!((stream_capture_b0_c4_p0_acquired_q | stream_capture_b0_c4_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c4_p0_full_r0 | stream_capture_b0_c4_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c4_p0_full_r0 & stream_capture_b0_c4_p0_take_r0)))))) & (((!((stream_capture_b0_c5_p0_acquired_q | stream_capture_b0_c5_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c5_p0_full_r0 | stream_capture_b0_c5_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c5_p0_full_r0 & stream_capture_b0_c5_p0_take_r0))))) ? 3'd5 : (((!(((((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) | (((!((stream_capture_b0_c1_p0_acquired_q | stream_capture_b0_c1_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0))))) | (((!((stream_capture_b0_c2_p0_acquired_q | stream_capture_b0_c2_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c2_p0_full_r0 | stream_capture_b0_c2_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c2_p0_full_r0 & stream_capture_b0_c2_p0_take_r0))))) | (((!((stream_capture_b0_c3_p0_acquired_q | stream_capture_b0_c3_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c3_p0_full_r0 | stream_capture_b0_c3_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c3_p0_full_r0 & stream_capture_b0_c3_p0_take_r0)))))) & (((!((stream_capture_b0_c4_p0_acquired_q | stream_capture_b0_c4_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c4_p0_full_r0 | stream_capture_b0_c4_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c4_p0_full_r0 & stream_capture_b0_c4_p0_take_r0))))) ? 3'd4 : (((!((((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) | (((!((stream_capture_b0_c1_p0_acquired_q | stream_capture_b0_c1_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0))))) | (((!((stream_capture_b0_c2_p0_acquired_q | stream_capture_b0_c2_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c2_p0_full_r0 | stream_capture_b0_c2_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c2_p0_full_r0 & stream_capture_b0_c2_p0_take_r0)))))) & (((!((stream_capture_b0_c3_p0_acquired_q | stream_capture_b0_c3_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c3_p0_full_r0 | stream_capture_b0_c3_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c3_p0_full_r0 & stream_capture_b0_c3_p0_take_r0))))) ? 3'd3 : (((!(((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) | (((!((stream_capture_b0_c1_p0_acquired_q | stream_capture_b0_c1_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0)))))) & (((!((stream_capture_b0_c2_p0_acquired_q | stream_capture_b0_c2_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c2_p0_full_r0 | stream_capture_b0_c2_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c2_p0_full_r0 & stream_capture_b0_c2_p0_take_r0))))) ? 3'd2 : (((!((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0)))))) & (((!((stream_capture_b0_c1_p0_acquired_q | stream_capture_b0_c1_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0))))) ? 3'd1 : (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) ? 3'd0 : input_capture_p0_owner_q))))));
assign stream_payload_b0_c6_p1_r0_f0 = {{6{arch_r4116[17]}}, arch_r4116};
assign stream_payload_b0_c6_p1_r0_f1 = {{6{arch_r4113[17]}}, arch_r4113};
assign stream_payload_b0_c6_p1_r0_f2 = {{6{arch_r4114[17]}}, arch_r4114};
assign stream_payload_b0_c6_p1_r0_f3 = {{6{arch_r4115[17]}}, arch_r4115};
assign stream_payload_b0_c6_p1_r0_f4 = {{6{arch_r4117[17]}}, arch_r4117};
assign stream_payload_b0_c6_p1_r0_f5 = {{6{arch_r4110[17]}}, arch_r4110};
assign stream_payload_b0_c6_p1_r0_f6 = {{6{arch_r4111[17]}}, arch_r4111};
assign stream_payload_b0_c6_p1_r0_f7 = {{6{arch_r4112[17]}}, arch_r4112};
assign stream_payload_b0_c6_p1_r0_f8 = {{6{arch_r4118[17]}}, arch_r4118};
assign stream_payload_b0_c6_p1_r0_f9 = {{6{arch_r4107[17]}}, arch_r4107};
assign stream_payload_b0_c6_p1_r0_f10 = {{6{arch_r4108[17]}}, arch_r4108};
assign stream_payload_b0_c6_p1_r0_f11 = {{6{arch_r4109[17]}}, arch_r4109};
assign stream_payload_b0_c6_p1_r0_f12 = {{6{arch_r4119[17]}}, arch_r4119};
assign stream_payload_b0_c6_p1_r0_f13 = {{6{arch_r4104[17]}}, arch_r4104};
assign stream_payload_b0_c6_p1_r0_f14 = {{6{arch_r4105[17]}}, arch_r4105};
assign stream_payload_b0_c6_p1_r0_f15 = {{6{arch_r4106[17]}}, arch_r4106};
assign stream_payload_b0_c6_p1_r0_f16 = {{6{arch_r4120[17]}}, arch_r4120};
assign stream_payload_b0_c6_p1_r0_f17 = {{6{arch_r4101[17]}}, arch_r4101};
assign stream_payload_b0_c6_p1_r0_f18 = {{6{arch_r4102[17]}}, arch_r4102};
assign stream_payload_b0_c6_p1_r0_f19 = {{6{arch_r4103[17]}}, arch_r4103};
assign stream_payload_b0_c6_p1_r0_f20 = {{6{arch_r4121[17]}}, arch_r4121};
assign stream_payload_b0_c6_p1_r0_f21 = {{6{arch_r4098[17]}}, arch_r4098};
assign stream_payload_b0_c6_p1_r0_f22 = {{6{arch_r4099[17]}}, arch_r4099};
assign stream_payload_b0_c6_p1_r0_f23 = {{6{arch_r4100[17]}}, arch_r4100};
always @(posedge clk) begin
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk45000000_r0_c6_commit) & (!(scalar_egress_pending_q & stream_pin_endpoint1_drained)));
    if (!rst_n) service_reissue_gap_q <= 3'd0;
    else service_reissue_gap_q <= (service_reissue ? 3'd7 : ((!(|service_reissue_gap_q)) ? 3'd0 : (service_reissue_gap_q - 3'd1)));
    if (!rst_n) blk45000000_r0_token_q <= 1'd0;
    else blk45000000_r0_token_q <= ((blk45000000_r0_token_q | service_reissue) & (!blk45000000_r0_c6_commit));
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= (((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q <= ((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue));
    if (!rst_n) stream_capture_b0_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c1_p0_full_r0 <= (((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0));
    if (!rst_n) stream_capture_b0_c1_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c1_p0_acquired_q <= ((stream_capture_b0_c1_p0_acquired_q | stream_capture_b0_c1_p0_take_r0) & (!service_reissue));
    if (!rst_n) stream_capture_b0_c2_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c2_p0_full_r0 <= (((stream_capture_b0_c2_p0_full_r0 | stream_capture_b0_c2_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c2_p0_full_r0 & stream_capture_b0_c2_p0_take_r0));
    if (!rst_n) stream_capture_b0_c2_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c2_p0_acquired_q <= ((stream_capture_b0_c2_p0_acquired_q | stream_capture_b0_c2_p0_take_r0) & (!service_reissue));
    if (!rst_n) stream_capture_b0_c3_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c3_p0_full_r0 <= (((stream_capture_b0_c3_p0_full_r0 | stream_capture_b0_c3_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c3_p0_full_r0 & stream_capture_b0_c3_p0_take_r0));
    if (!rst_n) stream_capture_b0_c3_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c3_p0_acquired_q <= ((stream_capture_b0_c3_p0_acquired_q | stream_capture_b0_c3_p0_take_r0) & (!service_reissue));
    if (!rst_n) stream_capture_b0_c4_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c4_p0_full_r0 <= (((stream_capture_b0_c4_p0_full_r0 | stream_capture_b0_c4_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c4_p0_full_r0 & stream_capture_b0_c4_p0_take_r0));
    if (!rst_n) stream_capture_b0_c4_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c4_p0_acquired_q <= ((stream_capture_b0_c4_p0_acquired_q | stream_capture_b0_c4_p0_take_r0) & (!service_reissue));
    if (!rst_n) stream_capture_b0_c5_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c5_p0_full_r0 <= (((stream_capture_b0_c5_p0_full_r0 | stream_capture_b0_c5_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c5_p0_full_r0 & stream_capture_b0_c5_p0_take_r0));
    if (!rst_n) stream_capture_b0_c5_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c5_p0_acquired_q <= ((stream_capture_b0_c5_p0_acquired_q | stream_capture_b0_c5_p0_take_r0) & (!service_reissue));
    if (!rst_n) input_capture_p0_owner_q <= 3'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= (((((((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) | (((!((stream_capture_b0_c1_p0_acquired_q | stream_capture_b0_c1_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0))))) | (((!((stream_capture_b0_c2_p0_acquired_q | stream_capture_b0_c2_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c2_p0_full_r0 | stream_capture_b0_c2_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c2_p0_full_r0 & stream_capture_b0_c2_p0_take_r0))))) | (((!((stream_capture_b0_c3_p0_acquired_q | stream_capture_b0_c3_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c3_p0_full_r0 | stream_capture_b0_c3_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c3_p0_full_r0 & stream_capture_b0_c3_p0_take_r0))))) | (((!((stream_capture_b0_c4_p0_acquired_q | stream_capture_b0_c4_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c4_p0_full_r0 | stream_capture_b0_c4_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c4_p0_full_r0 & stream_capture_b0_c4_p0_take_r0))))) | (((!((stream_capture_b0_c5_p0_acquired_q | stream_capture_b0_c5_p0_take_r0) & (!service_reissue))) & (blk45000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c5_p0_full_r0 | stream_capture_b0_c5_p0_take_r0) & (!blk45000000_r0_c6_commit)) | (stream_capture_b0_c5_p0_full_r0 & stream_capture_b0_c5_p0_take_r0)))));
    if (!rst_n) scalar_stage_r0 <= 3'd0;
    else scalar_stage_r0 <= (blk45000000_r0_c6_commit ? 3'd0 : ((blk45000000_r0_live & (blk45000000_r0_step & (!blk45000000_r0_c6_active))) ? (scalar_stage_r0 + 3'd1) : scalar_stage_r0));
end

// Architectural write networks (one-hot per context row)

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk45000000_r0_live) begin
        end
        if (blk45000000_r0_c6_commit) begin
        end
    end
    if (stream_capture_b0_c5_p0_write) arch_r4098 <= blk45000000_write_1_5_4098_data;
    if (stream_capture_b0_c5_p0_write) arch_r4099 <= blk45000000_write_1_5_4099_data;
    if (stream_capture_b0_c5_p0_write) arch_r4100 <= blk45000000_write_1_5_4100_data;
    if (stream_capture_b0_c4_p0_write) arch_r4101 <= blk45000000_write_1_4_4101_data;
    if (stream_capture_b0_c4_p0_write) arch_r4102 <= blk45000000_write_1_4_4102_data;
    if (stream_capture_b0_c4_p0_write) arch_r4103 <= blk45000000_write_1_4_4103_data;
    if (stream_capture_b0_c3_p0_write) arch_r4104 <= blk45000000_write_1_3_4104_data;
    if (stream_capture_b0_c3_p0_write) arch_r4105 <= blk45000000_write_1_3_4105_data;
    if (stream_capture_b0_c3_p0_write) arch_r4106 <= blk45000000_write_1_3_4106_data;
    if (stream_capture_b0_c2_p0_write) arch_r4107 <= blk45000000_write_1_2_4107_data;
    if (stream_capture_b0_c2_p0_write) arch_r4108 <= blk45000000_write_1_2_4108_data;
    if (stream_capture_b0_c2_p0_write) arch_r4109 <= blk45000000_write_1_2_4109_data;
    if (stream_capture_b0_c1_p0_write) arch_r4110 <= blk45000000_write_1_1_4110_data;
    if (stream_capture_b0_c1_p0_write) arch_r4111 <= blk45000000_write_1_1_4111_data;
    if (stream_capture_b0_c1_p0_write) arch_r4112 <= blk45000000_write_1_1_4112_data;
    if (stream_capture_b0_c0_p0_write) arch_r4113 <= blk45000000_write_1_0_4113_data;
    if (stream_capture_b0_c0_p0_write) arch_r4114 <= blk45000000_write_1_0_4114_data;
    if (stream_capture_b0_c0_p0_write) arch_r4115 <= blk45000000_write_1_0_4115_data;
    if (stream_capture_b0_c0_p0_write) arch_r4116 <= blk45000000_write_1_0_4116_data;
    if (stream_capture_b0_c1_p0_write) arch_r4117 <= blk45000000_write_1_1_4117_data;
    if (stream_capture_b0_c2_p0_write) arch_r4118 <= blk45000000_write_1_2_4118_data;
    if (stream_capture_b0_c3_p0_write) arch_r4119 <= blk45000000_write_1_3_4119_data;
    if (stream_capture_b0_c4_p0_write) arch_r4120 <= blk45000000_write_1_4_4120_data;
    if (stream_capture_b0_c5_p0_write) arch_r4121 <= blk45000000_write_1_5_4121_data;
end

endmodule
