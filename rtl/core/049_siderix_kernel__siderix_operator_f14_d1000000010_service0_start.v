// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f14_d1000000010_service0_start (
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
    output [31:0] stream_pin_endpoint2_field0,
    output [31:0] stream_pin_endpoint2_field1,
    output [31:0] stream_pin_endpoint2_field2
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
    string siderix_stream_descriptors;
    string siderix_stream_order;
    string siderix_stream_commands;
    `endif
    // M14 kernel interface contract:
//   param `descriptors` (in, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `descriptors`
//   param `order` (out, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `order`
//   param `commands` (out, stream [96b, 3 field(s), 12B storage], axis, data=96b) → stream `commands`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg scalar_egress_pending_q = 1'd0;
reg blk9000000_r0_token_q = 1'd0;
reg blk9000001_r0_first_q = 1'd1;
reg blk9000001_r0_token_q = 1'd0;
reg blk9000002_r0_token_q = 1'd0;
reg blk9000003_r0_token_q = 1'd0;
reg blk9000005_r0_token_q = 1'd0;
reg blk9000007_r0_token_q = 1'd0;
reg blk9000008_r0_token_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg [3:0] scalar_stage_r0 = 4'd0;
wire scalar_entry_available = (!(((((((blk9000000_r0_token_q | blk9000001_r0_token_q) | blk9000002_r0_token_q) | blk9000003_r0_token_q) | blk9000005_r0_token_q) | blk9000007_r0_token_q) | blk9000008_r0_token_q) | scalar_egress_pending_q));
wire blk9000000_r0_live;
wire blk9000000_r0_c0_active = (blk9000000_r0_live & (!(|scalar_stage_r0)));
wire blk9000000_r0_c1_active = (blk9000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk9000000_r0_c2_active = (blk9000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk9000000_r0_c3_active = (blk9000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk9000000_r0_c4_active = (blk9000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk9000000_r0_c5_active = (blk9000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk9000000_r0_c6_active = (blk9000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk9000000_r0_c7_active = (blk9000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk9000000_r0_c8_active = (blk9000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire blk9000000_r0_c9_active = (blk9000000_r0_live & ($unsigned({{60{1'b0}}, scalar_stage_r0}) == $unsigned(64'd9)));
wire blk9000000_r0_c0_commit;
wire blk9000000_r0_c1_commit = (blk9000000_r0_c1_active & stream_pin_endpoint1_available);
wire [9:0] blk9000000_commit = {blk9000000_r0_c9_active, blk9000000_r0_c8_active, blk9000000_r0_c7_active, blk9000000_r0_c6_active, blk9000000_r0_c5_active, blk9000000_r0_c4_active, blk9000000_r0_c3_active, blk9000000_r0_c2_active, blk9000000_r0_c1_commit, blk9000000_r0_c0_commit};
wire blk9000001_r0_live = blk9000001_r0_token_q;
wire [1:0] blk9000001_commit = {1'd0, blk9000001_r0_live};
wire [4:0] initial_r4100_read;
wire [5:0] direct_out_b9000001_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, initial_r4100_read} + 6'd4);
wire [2:0] direct_out_b9000001_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, initial_r4100_read} >> 2);
wire [31:0] direct_out_b9000001_c0_s4_use_e0_exclude_c0_s4;
wire [31:0] initial_r4101_read;
wire [31:0] direct_out_b9000001_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b9000001_c0_s4_use_e0_exclude_c0_s4 | initial_r4101_read);
wire blk9000001_c0_branch_use_e0 = ($unsigned({{26{1'b0}}, direct_out_b9000001_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd32));
wire blk9000002_r0_live = blk9000002_r0_token_q;
wire blk9000002_c0_branch_use_e0;
wire blk9000003_r0_live = blk9000003_r0_token_q;
wire [3:0] direct_out_b9000003_c0_s0_use_e0_exclude_c0_s0;
wire [4:0] direct_out_b9000003_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, direct_out_b9000003_c0_s0_use_e0_exclude_c0_s0} + 5'd31);
wire blk9000003_c0_branch_use_e0 = ($unsigned({{27{(($signed(direct_out_b9000003_c0_s1_use_e0_exclude_c0_s1) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b9000003_c0_s1_use_e0_exclude_c0_s1}) < $unsigned(32'd3));
wire blk9000005_r0_live = blk9000005_r0_token_q;
wire [7:0] direct_out_b9000005_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b9000005_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b9000005_c0_s0_use_e0_exclude_c0_s0}) < $unsigned(32'd96));
wire direct_out_b9000005_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b9000005_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b9000005_c0_s2_use_e0_exclude_c0_s2 & direct_out_b9000005_c0_s1_use_e0_exclude_c0_s1);
wire blk9000007_r0_live = blk9000007_r0_token_q;
wire blk9000008_r0_live = blk9000008_r0_token_q;
wire blk9000008_r0_c0_commit = (blk9000008_r0_live & stream_pin_endpoint2_available);
wire [15:0] direct_out_b9000008_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b9000008_c0_s1_use_e0_exclude_c0_s1;
wire [15:0] direct_out_b9000008_c0_s2_use_e0_exclude_c0_s2;
wire [15:0] direct_out_b9000008_c0_s3_use_e0_exclude_c0_s3 = $unsigned($signed(direct_out_b9000008_c0_s1_use_e0_exclude_c0_s1) >>> 16);
wire [31:0] direct_out_b9000008_c0_s4_use_e0_exclude_c0_s4 = {{16{1'b0}}, direct_out_b9000008_c0_s0_use_e0_exclude_c0_s0};
wire [31:0] direct_out_b9000008_c0_s5_use_e0_exclude_c0_s5 = {{16{(($signed(direct_out_b9000008_c0_s3_use_e0_exclude_c0_s3) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b9000008_c0_s3_use_e0_exclude_c0_s3};
wire [31:0] direct_out_b9000008_c0_s6_use_e0_exclude_c0_s6 = {{16{(($signed(direct_out_b9000008_c0_s2_use_e0_exclude_c0_s2) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b9000008_c0_s2_use_e0_exclude_c0_s2};
wire blk9000001_r0_take_0 = (blk9000001_r0_live & blk9000001_c0_branch_use_e0);
wire blk9000001_r0_take_1 = (blk9000001_r0_live & (!blk9000001_c0_branch_use_e0));
wire blk9000002_r0_take_0 = (blk9000002_r0_live & blk9000002_c0_branch_use_e0);
wire blk9000002_r0_take_1 = (blk9000002_r0_live & (!blk9000002_c0_branch_use_e0));
wire blk9000003_r0_take_0 = (blk9000003_r0_live & blk9000003_c0_branch_use_e0);
wire blk9000003_r0_take_1 = (blk9000003_r0_live & (!blk9000003_c0_branch_use_e0));
wire blk9000005_r0_take_0 = (blk9000005_r0_live & direct_out_b9000005_c0_s3_use_e0_exclude_c0_s3);
wire blk9000005_r0_take_1 = (blk9000005_r0_live & (!direct_out_b9000005_c0_s3_use_e0_exclude_c0_s3));
wire service_reissue = (control_pin_launch_level & scalar_entry_available);
wire blk9000001_r0_first = blk9000001_r0_first_q;
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_write = ((blk9000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | stream_capture_b0_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire [31:0] stream_payload_b0_c1_p1_r0_f0;
wire [31:0] stream_payload_b0_c1_p1_r0_f1;
wire [31:0] stream_payload_b0_c1_p1_r0_f2;
wire [31:0] stream_payload_b0_c1_p1_r0_f3;
wire [31:0] stream_payload_b0_c1_p1_r0_f4;
wire [31:0] stream_payload_b0_c1_p1_r0_f5;
wire [31:0] stream_payload_b0_c1_p1_r0_f6;
wire [31:0] stream_payload_b0_c1_p1_r0_f7;
wire [31:0] stream_payload_b0_c1_p1_r0_f8;
wire [31:0] stream_payload_b0_c1_p1_r0_f9;
wire [31:0] blk9000000_write_1_0_4096_data = stream_pin_endpoint0_ingress0[31:0];
wire [31:0] blk9000000_write_1_0_4108_data = stream_pin_endpoint0_ingress1[31:0];
wire [31:0] blk9000000_write_1_0_4109_data = stream_pin_endpoint0_ingress2[31:0];
wire [31:0] blk9000000_write_1_0_4110_data = stream_pin_endpoint0_ingress3[31:0];
wire [31:0] blk9000000_write_1_0_4111_data = stream_pin_endpoint0_ingress4[31:0];
wire [31:0] blk9000000_write_1_0_4112_data = stream_pin_endpoint0_ingress5[31:0];
wire [31:0] blk9000000_write_1_0_4113_data = stream_pin_endpoint0_ingress6[31:0];
wire [31:0] blk9000000_write_1_0_4114_data = stream_pin_endpoint0_ingress7[31:0];
wire [31:0] blk9000000_write_1_0_4115_data = stream_pin_endpoint0_ingress8[31:0];
wire [31:0] blk9000000_write_1_0_4116_data = stream_pin_endpoint0_ingress9[31:0];
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [31:0] arch_r4096;
initial arch_r4096 = 0;
reg [4:0] arch_r4100;
initial arch_r4100 = 0;
reg [31:0] arch_r4101;
initial arch_r4101 = 0;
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
wire [31:0] arch_r4102 = arch_r4101;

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
    .r_addr(direct_out_b9000001_c0_s1_use_e0_exclude_c0_s1[2:0]),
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
    .r_addr(direct_out_b9000001_c0_s1_use_e0_exclude_c0_s1[2:0]),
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
assign stream_pin_endpoint1_quota = blk9000000_r0_c1_active;
assign stream_pin_endpoint1_enqueue = blk9000000_r0_c1_commit;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_payload_b0_c1_p1_r0_f0;
assign stream_pin_endpoint1_field1 = stream_payload_b0_c1_p1_r0_f1;
assign stream_pin_endpoint1_field2 = stream_payload_b0_c1_p1_r0_f2;
assign stream_pin_endpoint1_field3 = stream_payload_b0_c1_p1_r0_f3;
assign stream_pin_endpoint1_field4 = stream_payload_b0_c1_p1_r0_f4;
assign stream_pin_endpoint1_field5 = stream_payload_b0_c1_p1_r0_f5;
assign stream_pin_endpoint1_field6 = stream_payload_b0_c1_p1_r0_f6;
assign stream_pin_endpoint1_field7 = stream_payload_b0_c1_p1_r0_f7;
assign stream_pin_endpoint1_field8 = stream_payload_b0_c1_p1_r0_f8;
assign stream_pin_endpoint1_field9 = stream_payload_b0_c1_p1_r0_f9;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = blk9000008_r0_live;
assign stream_pin_endpoint2_enqueue = blk9000008_r0_c0_commit;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = direct_out_b9000008_c0_s4_use_e0_exclude_c0_s4;
assign stream_pin_endpoint2_field1 = direct_out_b9000008_c0_s5_use_e0_exclude_c0_s5;
assign stream_pin_endpoint2_field2 = direct_out_b9000008_c0_s6_use_e0_exclude_c0_s6;
assign blk9000000_r0_live = (blk9000000_r0_token_q | service_reissue);
assign blk9000000_r0_c0_commit = (blk9000000_r0_c0_active & stream_capture_b0_c0_p0_ready_r0);
wire blk9000000_r0_step = ((blk9000000_r0_live & ((!blk9000000_r0_c0_active) | stream_capture_b0_c0_p0_ready_r0)) & ((!blk9000000_r0_c1_active) | stream_pin_endpoint1_available));
wire [31:0] store_b0_c1_s0_payload_use_e1 = arch_r4096;
wire [31:0] store_b0_c2_s0_payload_use_e2 = arch_r4108;
wire [31:0] store_b0_c3_s0_payload_use_e3 = arch_r4109;
wire [31:0] store_b0_c4_s0_payload_use_e4 = arch_r4110;
wire [31:0] store_b0_c5_s0_payload_use_e5 = arch_r4111;
wire [31:0] store_b0_c6_s0_payload_use_e6 = arch_r4112;
wire [31:0] store_b0_c7_s0_payload_use_e7 = arch_r4113;
wire [31:0] store_b0_c8_s0_payload_use_e8 = arch_r4114;
assign initial_r4100_read = (blk9000001_r0_first ? 5'd0 : arch_r4100);
assign direct_out_b9000001_c0_s4_use_e0_exclude_c0_s4 = (bank_39_p1_rdata ^ bank_41_p1_rdata);
assign initial_r4101_read = (blk9000001_r0_first ? 32'd0 : arch_r4101);
assign blk9000002_c0_branch_use_e0 = (!(|arch_r4102));
assign direct_out_b9000003_c0_s0_use_e0_exclude_c0_s0 = arch_r4096[3:0];
assign direct_out_b9000005_c0_s0_use_e0_exclude_c0_s0 = (arch_r4096[7:0] & 8'd224);
assign direct_out_b9000005_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(arch_r4115) < $unsigned(32'd33554432));
assign direct_out_b9000008_c0_s0_use_e0_exclude_c0_s0 = arch_r4112[15:0];
assign direct_out_b9000008_c0_s1_use_e0_exclude_c0_s1 = ({{16{arch_r4113[15]}}, arch_r4113[15:0]} << 16);
assign direct_out_b9000008_c0_s2_use_e0_exclude_c0_s2 = $unsigned($signed(arch_r4113) >>> 16);
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk9000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!(((blk9000002_r0_take_0 | blk9000003_r0_take_1) | blk9000005_r0_take_1) | blk9000008_r0_c0_commit))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_payload_b0_c1_p1_r0_f0 = arch_r4096;
assign stream_payload_b0_c1_p1_r0_f1 = arch_r4108;
assign stream_payload_b0_c1_p1_r0_f2 = arch_r4109;
assign stream_payload_b0_c1_p1_r0_f3 = arch_r4110;
assign stream_payload_b0_c1_p1_r0_f4 = arch_r4111;
assign stream_payload_b0_c1_p1_r0_f5 = arch_r4112;
assign stream_payload_b0_c1_p1_r0_f6 = arch_r4113;
assign stream_payload_b0_c1_p1_r0_f7 = arch_r4114;
assign stream_payload_b0_c1_p1_r0_f8 = arch_r4115;
assign stream_payload_b0_c1_p1_r0_f9 = arch_r4116;
always @(posedge clk) begin
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk9000007_r0_live) & (!(scalar_egress_pending_q & (stream_pin_endpoint1_drained & stream_pin_endpoint2_drained))));
    if (!rst_n) blk9000000_r0_token_q <= 1'd0;
    else blk9000000_r0_token_q <= ((blk9000000_r0_token_q | service_reissue) & (!blk9000000_r0_c8_active));
    if (!rst_n) blk9000001_r0_first_q <= 1'd1;
    else blk9000001_r0_first_q <= ((blk9000001_r0_first_q | blk9000000_r0_c8_active) & (!blk9000001_r0_take_0));
    if (!rst_n) blk9000001_r0_token_q <= 1'd0;
    else blk9000001_r0_token_q <= ((blk9000000_r0_c8_active | blk9000001_r0_take_0) | (blk9000001_r0_token_q & (!(blk9000001_r0_take_0 | blk9000001_r0_take_1))));
    if (!rst_n) blk9000002_r0_token_q <= 1'd0;
    else blk9000002_r0_token_q <= (blk9000001_r0_take_1 | (blk9000002_r0_token_q & (!(blk9000002_r0_take_0 | blk9000002_r0_take_1))));
    if (!rst_n) blk9000003_r0_token_q <= 1'd0;
    else blk9000003_r0_token_q <= (blk9000002_r0_take_1 | (blk9000003_r0_token_q & (!(blk9000003_r0_take_0 | blk9000003_r0_take_1))));
    if (!rst_n) blk9000005_r0_token_q <= 1'd0;
    else blk9000005_r0_token_q <= (blk9000003_r0_take_0 | (blk9000005_r0_token_q & (!(blk9000005_r0_take_0 | blk9000005_r0_take_1))));
    if (!rst_n) blk9000007_r0_token_q <= 1'd0;
    else blk9000007_r0_token_q <= ((((blk9000002_r0_take_0 | blk9000003_r0_take_1) | blk9000005_r0_take_1) | blk9000008_r0_c0_commit) | (blk9000007_r0_token_q & (!blk9000007_r0_live)));
    if (!rst_n) blk9000008_r0_token_q <= 1'd0;
    else blk9000008_r0_token_q <= (blk9000005_r0_take_0 | (blk9000008_r0_token_q & (!blk9000008_r0_c0_commit)));
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= (((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!(((blk9000002_r0_take_0 | blk9000003_r0_take_1) | blk9000005_r0_take_1) | blk9000008_r0_c0_commit))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q <= ((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk9000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!(((blk9000002_r0_take_0 | blk9000003_r0_take_1) | blk9000005_r0_take_1) | blk9000008_r0_c0_commit))) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0)))));
    if (!rst_n) scalar_stage_r0 <= 4'd0;
    else scalar_stage_r0 <= (blk9000000_r0_c8_active ? 4'd0 : ((blk9000000_r0_live & (blk9000000_r0_step & (!blk9000000_r0_c8_active))) ? (scalar_stage_r0 + 4'd1) : scalar_stage_r0));
end
// Asynchronous local-memory load data

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk9000000_c1_s0_bank41_en = (blk9000000_r0_live && blk9000000_commit[1]);
wire [2:0] memory_commands_blk9000000_c1_s0_bank41_addr = (1'sd0 & 3'h7);
wire [0:0] memory_commands_blk9000000_c2_s0_bank41_en = (blk9000000_r0_live && blk9000000_commit[2]);
wire [2:0] memory_commands_blk9000000_c2_s0_bank41_addr = (2'sd1 & 3'h7);
wire [0:0] memory_commands_blk9000000_c3_s0_bank41_en = (blk9000000_r0_live && blk9000000_commit[3]);
wire [2:0] memory_commands_blk9000000_c3_s0_bank41_addr = (3'sd2 & 3'h7);
wire [0:0] memory_commands_blk9000000_c4_s0_bank41_en = (blk9000000_r0_live && blk9000000_commit[4]);
wire [2:0] memory_commands_blk9000000_c4_s0_bank41_addr = (3'sd3 & 3'h7);
wire [0:0] memory_commands_blk9000000_c5_s0_bank41_en = (blk9000000_r0_live && blk9000000_commit[5]);
wire [2:0] memory_commands_blk9000000_c5_s0_bank41_addr = (4'sd4 & 3'h7);
wire [0:0] memory_commands_blk9000000_c6_s0_bank41_en = (blk9000000_r0_live && blk9000000_commit[6]);
wire [2:0] memory_commands_blk9000000_c6_s0_bank41_addr = (4'sd5 & 3'h7);
wire [0:0] memory_commands_blk9000000_c7_s0_bank41_en = (blk9000000_r0_live && blk9000000_commit[7]);
wire [2:0] memory_commands_blk9000000_c7_s0_bank41_addr = (4'sd6 & 3'h7);
wire [0:0] memory_commands_blk9000000_c8_s0_bank41_en = (blk9000000_r0_live && blk9000000_commit[8]);
wire [2:0] memory_commands_blk9000000_c8_s0_bank41_addr = (4'sd7 & 3'h7);
wire [0:0] memory_commands_blk9000001_c0_s2_bank41_en = (blk9000001_r0_live && blk9000001_commit[0]);
wire [0:0] memory_commands_blk9000001_c0_s3_bank39_en = (blk9000001_r0_live && blk9000001_commit[0]);
wire [2:0] memory_commands_bank41_p0_address_0_value = (blk9000000_r0_c1_active ? memory_commands_blk9000000_c1_s0_bank41_addr : memory_commands_blk9000000_c2_s0_bank41_addr);
wire [0:0] memory_commands_bank41_p0_address_0_valid = (blk9000000_r0_c1_active | blk9000000_r0_c2_active);
wire [2:0] memory_commands_bank41_p0_address_1_value = (blk9000000_r0_c3_active ? memory_commands_blk9000000_c3_s0_bank41_addr : memory_commands_blk9000000_c4_s0_bank41_addr);
wire [0:0] memory_commands_bank41_p0_address_1_valid = (blk9000000_r0_c3_active | blk9000000_r0_c4_active);
wire [2:0] memory_commands_bank41_p0_address_2_value = (blk9000000_r0_c5_active ? memory_commands_blk9000000_c5_s0_bank41_addr : memory_commands_blk9000000_c6_s0_bank41_addr);
wire [0:0] memory_commands_bank41_p0_address_2_valid = (blk9000000_r0_c5_active | blk9000000_r0_c6_active);
wire [2:0] memory_commands_bank41_p0_address_3_value = (blk9000000_r0_c7_active ? memory_commands_blk9000000_c7_s0_bank41_addr : memory_commands_blk9000000_c8_s0_bank41_addr);
wire [2:0] memory_commands_bank41_p0_address_4_value = (memory_commands_bank41_p0_address_0_valid ? memory_commands_bank41_p0_address_0_value : memory_commands_bank41_p0_address_1_value);
wire [0:0] memory_commands_bank41_p0_address_4_valid = (memory_commands_bank41_p0_address_0_valid | memory_commands_bank41_p0_address_1_valid);
wire [2:0] memory_commands_bank41_p0_address_5_value = (memory_commands_bank41_p0_address_2_valid ? memory_commands_bank41_p0_address_2_value : memory_commands_bank41_p0_address_3_value);
wire [2:0] memory_commands_bank41_p0_address_6_value = (memory_commands_bank41_p0_address_4_valid ? memory_commands_bank41_p0_address_4_value : memory_commands_bank41_p0_address_5_value);
wire [0:0] memory_commands_bank41_p0_data_enc0_0 = (|{blk9000000_r0_c2_active, blk9000000_r0_c4_active, blk9000000_r0_c6_active, blk9000000_r0_c8_active});
wire [0:0] memory_commands_bank41_p0_data_enc1_1 = (|{blk9000000_r0_c3_active, blk9000000_r0_c4_active, blk9000000_r0_c7_active, blk9000000_r0_c8_active});
wire [0:0] memory_commands_bank41_p0_data_enc2_2 = (|{blk9000000_r0_c5_active, blk9000000_r0_c6_active, blk9000000_r0_c7_active, blk9000000_r0_c8_active});
wire [31:0] memory_commands_bank41_p0_data_bm3 = (memory_commands_bank41_p0_data_enc0_0 ? store_b0_c2_s0_payload_use_e2 : store_b0_c1_s0_payload_use_e1);
wire [31:0] memory_commands_bank41_p0_data_bm4 = (memory_commands_bank41_p0_data_enc0_0 ? store_b0_c4_s0_payload_use_e4 : store_b0_c3_s0_payload_use_e3);
wire [31:0] memory_commands_bank41_p0_data_bm5 = (memory_commands_bank41_p0_data_enc0_0 ? store_b0_c6_s0_payload_use_e6 : store_b0_c5_s0_payload_use_e5);
wire [31:0] memory_commands_bank41_p0_data_bm6 = (memory_commands_bank41_p0_data_enc0_0 ? store_b0_c8_s0_payload_use_e8 : store_b0_c7_s0_payload_use_e7);
wire [31:0] memory_commands_bank41_p0_data_bm7 = (memory_commands_bank41_p0_data_enc1_1 ? memory_commands_bank41_p0_data_bm4 : memory_commands_bank41_p0_data_bm3);
wire [31:0] memory_commands_bank41_p0_data_bm8 = (memory_commands_bank41_p0_data_enc1_1 ? memory_commands_bank41_p0_data_bm6 : memory_commands_bank41_p0_data_bm5);
wire [31:0] memory_commands_bank41_p0_data_bm9 = (memory_commands_bank41_p0_data_enc2_2 ? memory_commands_bank41_p0_data_bm8 : memory_commands_bank41_p0_data_bm7);
wire [0:0] memory_commands_bank41_p0_en = (((((((memory_commands_blk9000000_c1_s0_bank41_en | memory_commands_blk9000000_c2_s0_bank41_en) | memory_commands_blk9000000_c3_s0_bank41_en) | memory_commands_blk9000000_c4_s0_bank41_en) | memory_commands_blk9000000_c5_s0_bank41_en) | memory_commands_blk9000000_c6_s0_bank41_en) | memory_commands_blk9000000_c7_s0_bank41_en) | memory_commands_blk9000000_c8_s0_bank41_en);
assign bank_39_p1_en = memory_commands_blk9000001_c0_s3_bank39_en;
assign bank_41_p0_en = memory_commands_bank41_p0_en;
assign bank_41_p0_addr = memory_commands_bank41_p0_address_6_value;
assign bank_41_p0_wdata = memory_commands_bank41_p0_data_bm9;
assign bank_41_p1_en = memory_commands_blk9000001_c0_s2_bank41_en;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && (((((((memory_commands_blk9000000_c1_s0_bank41_en) && (((memory_commands_blk9000000_c1_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c1_s0_payload_use_e1) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk9000000_c2_s0_bank41_en) && (((memory_commands_blk9000000_c2_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c2_s0_payload_use_e2) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk9000000_c3_s0_bank41_en) && (((memory_commands_blk9000000_c3_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c3_s0_payload_use_e3) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk9000000_c4_s0_bank41_en) && (((memory_commands_blk9000000_c4_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c4_s0_payload_use_e4) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk9000000_c5_s0_bank41_en) && (((memory_commands_blk9000000_c5_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c5_s0_payload_use_e5) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk9000000_c6_s0_bank41_en) && (((memory_commands_blk9000000_c6_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c6_s0_payload_use_e6) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk9000000_c7_s0_bank41_en) && (((memory_commands_blk9000000_c7_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c7_s0_payload_use_e7) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk9000000_c8_s0_bank41_en) && (((memory_commands_blk9000000_c8_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((store_b0_c8_s0_payload_use_e8) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1)))))))))))
        $fatal(1, "local-memory bank 41 port 0 received conflicting scheduled commands");
end
`endif
`endif

// Architectural write networks (one-hot per context row)
wire arch_r4100_c0_we = (blk9000001_r0_live && blk9000001_r0_take_0);
wire [4:0] arch_wd_r4100_c0 = direct_out_b9000001_c0_s0_use_e0_exclude_c0_s0[4:0];
wire arch_r4101_c0_we = (blk9000001_r0_live && blk9000001_commit[0]);

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk9000000_r0_live) begin
        end
        if (blk9000001_r0_live) begin
        end
        if (blk9000002_r0_live) begin
        end
        if (blk9000003_r0_live) begin
        end
        if (blk9000005_r0_live) begin
        end
        if (blk9000007_r0_live) begin
        end
        if (blk9000008_r0_live) begin
        end
        if (blk9000000_r0_c8_active) begin
        end
        if (blk9000001_r0_take_0) begin
        end
        if (blk9000001_r0_take_1) begin
        end
        if (blk9000002_r0_take_0) begin
        end
        if (blk9000002_r0_take_1) begin
        end
        if (blk9000003_r0_take_0) begin
        end
        if (blk9000003_r0_take_1) begin
        end
        if (blk9000005_r0_take_0) begin
        end
        if (blk9000005_r0_take_1) begin
        end
        if (blk9000007_r0_live) begin
        end
        if (blk9000008_r0_c0_commit) begin
        end
    end
    if (stream_capture_b0_c0_p0_write) arch_r4096 <= blk9000000_write_1_0_4096_data;
    if (arch_r4100_c0_we) arch_r4100 <= arch_wd_r4100_c0;
    if (arch_r4101_c0_we) arch_r4101 <= direct_out_b9000001_c0_s5_use_e0_exclude_c0_s5;
    if (stream_capture_b0_c0_p0_write) arch_r4108 <= blk9000000_write_1_0_4108_data;
    if (stream_capture_b0_c0_p0_write) arch_r4109 <= blk9000000_write_1_0_4109_data;
    if (stream_capture_b0_c0_p0_write) arch_r4110 <= blk9000000_write_1_0_4110_data;
    if (stream_capture_b0_c0_p0_write) arch_r4111 <= blk9000000_write_1_0_4111_data;
    if (stream_capture_b0_c0_p0_write) arch_r4112 <= blk9000000_write_1_0_4112_data;
    if (stream_capture_b0_c0_p0_write) arch_r4113 <= blk9000000_write_1_0_4113_data;
    if (stream_capture_b0_c0_p0_write) arch_r4114 <= blk9000000_write_1_0_4114_data;
    if (stream_capture_b0_c0_p0_write) arch_r4115 <= blk9000000_write_1_0_4115_data;
    if (stream_capture_b0_c0_p0_write) arch_r4116 <= blk9000000_write_1_0_4116_data;
end

endmodule
