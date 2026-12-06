// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f32_d1000000039_service1_start (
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

reg blk19000002_admission_first_q = 1'd1;
reg blk19000002_token_first_s0 = 1'd0;
reg blk19000002_token_first_s1 = 1'd0;
reg blk19000002_token_last_token_s0 = 1'd0;
reg blk19000002_token_last_token_s1 = 1'd0;
reg blk19000002_r0_pending_q = 1'd1;
reg blk19000004_admission_first_q = 1'd1;
reg blk19000004_token_first_s0 = 1'd0;
reg blk19000004_token_first_s1 = 1'd0;
reg blk19000004_token_last_token_s0 = 1'd0;
reg blk19000004_token_last_token_s1 = 1'd0;
reg blk19000004_r0_pending_q = 1'd1;
reg scalar_egress_pending_q = 1'd0;
reg [12:0] service_reissue_gap_q = 13'd0;
reg blk19000000_r0_token_q = 1'd0;
reg blk19000001_r0_token_q = 1'd0;
reg blk19000002_r0_token_q = 1'd0;
reg [1:0] blk19000002_valid_q = 2'd0;
reg [31:0] blk19000002_admission_index_q = 32'd0;
reg blk19000002_admission_started_q = 1'd0;
reg blk19000003_r0_token_q = 1'd0;
reg blk19000004_r0_token_q = 1'd0;
reg [1:0] blk19000004_valid_q = 2'd0;
reg [31:0] blk19000004_admission_index_q = 32'd0;
reg blk19000004_admission_started_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b2_c0_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_reserved_b4_p2 = 1'd0;
reg scalar_stage_r0 = 1'd0;
reg [11:0] pipeline_b2_v4097_g0_q = 12'd0;
reg [9:0] pipeline_b4_v4099_g0_q = 10'd0;
reg [17:0] pipeline_b2_v4110_g0_q = 18'd0;
reg [17:0] pipeline_b2_v4111_g0_q = 18'd0;
wire scalar_entry_available = (!(((((blk19000000_r0_token_q | blk19000001_r0_token_q) | blk19000002_r0_token_q) | blk19000003_r0_token_q) | blk19000004_r0_token_q) | scalar_egress_pending_q));
wire blk19000000_r0_live;
wire blk19000000_r0_c0_active = (blk19000000_r0_live & (!scalar_stage_r0));
wire blk19000000_r0_c1_active = (blk19000000_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk19000000_r0_c2_active = (blk19000000_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk19000000_r0_c0_commit;
wire [2:0] blk19000000_commit = {blk19000000_r0_c2_active, blk19000000_r0_c1_active, blk19000000_r0_c0_commit};
wire blk19000001_r0_live = blk19000001_r0_token_q;
wire [31:0] blk19000002_admission_next_use_e0 = ((blk19000002_admission_started_q ? blk19000002_admission_index_q : 32'd0) + 32'd1);
wire blk19000002_admission_last_use_e0 = (!($signed(blk19000002_admission_next_use_e0) < $signed(32'd4096)));
wire blk19000002_admission_first = blk19000002_admission_first_q;
wire blk19000002_r0_admit;
wire blk19000002_r0_preparation_next;
wire blk19000002_r0_drain_last = blk19000002_token_last_token_s0;
wire blk19000002_r0_live = blk19000002_r0_token_q;
wire blk19000002_r0_c1_active = (blk19000002_r0_live & (((blk19000002_valid_q >> 1'd0) & 1'b1) != 1'b0));
wire blk19000002_r0_c2_active = (blk19000002_r0_live & (((blk19000002_valid_q >> 1'd1) & 1'b1) != 1'b0));
wire blk19000002_r0_c0_selected = (blk19000002_r0_admit & blk19000002_r0_live);
wire blk19000002_c1_token_last = blk19000002_token_last_token_s0;
wire blk19000002_r0_c1_selected = (blk19000002_r0_c1_active & blk19000002_r0_live);
wire blk19000002_r0_c2_selected = (blk19000002_r0_c2_active & blk19000002_r0_live);
wire [2:0] blk19000002_commit = {blk19000002_r0_c2_selected, blk19000002_r0_c1_selected, blk19000002_r0_c0_selected};
wire [11:0] pipeline_b2_v4097_g0_read_e0_w12u = (blk19000002_admission_first ? 12'd0 : pipeline_b2_v4097_g0_q);
wire [12:0] direct_out_b19000002_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, pipeline_b2_v4097_g0_read_e0_w12u} + 13'd1);
wire [12:0] direct_out_b19000002_c0_s1_use_e0_exclude_c0_s1;
wire [12:0] direct_out_b19000002_c0_s2_use_e0_exclude_c0_s2 = ({{1{(($signed(direct_out_b19000002_c0_s1_use_e0_exclude_c0_s1[11:0]) < 12'sd0) ? 1'b1 : 1'b0)}}, direct_out_b19000002_c0_s1_use_e0_exclude_c0_s1[11:0]} & 13'd4095);
wire [17:0] pipeline_b2_v4111_g0_read_e1_w18s = pipeline_b2_v4111_g0_q;
wire [31:0] store_b2_c1_s0_payload_use_e1 = {{{14{(($signed(pipeline_b2_v4111_g0_read_e1_w18s) < 18'sd0) ? 1'b1 : 1'b0)}}, pipeline_b2_v4111_g0_read_e1_w18s}};
wire [17:0] pipeline_b2_v4110_g0_read_e1_w18s = pipeline_b2_v4110_g0_q;
wire [31:0] store_b2_c1_s1_payload_use_e1 = {{{14{(($signed(pipeline_b2_v4110_g0_read_e1_w18s) < 18'sd0) ? 1'b1 : 1'b0)}}, pipeline_b2_v4110_g0_read_e1_w18s}};
wire [1:0] blk19000002_valid_next_use_e0 = (((blk19000002_valid_q & (2'd3 ^ {{1{1'b0}}, blk19000002_r0_c1_selected})) << 1) | {{1{1'b0}}, blk19000002_r0_admit});
wire [11:0] pipeline_b2_v4097_g0_data = direct_out_b19000002_c0_s0_use_e0_exclude_c0_s0[11:0];
wire [17:0] pipeline_b2_v4110_g0_last = pipeline_b2_v4110_g0_q;
wire [17:0] pipeline_b2_v4111_g0_last = pipeline_b2_v4111_g0_q;
wire blk19000003_r0_live = blk19000003_r0_token_q;
wire [31:0] blk19000004_admission_next_use_e0 = ((blk19000004_admission_started_q ? blk19000004_admission_index_q : 32'd0) + 32'd4);
wire blk19000004_admission_last_use_e0 = (!($signed(blk19000004_admission_next_use_e0) < $signed(32'd576)));
wire blk19000004_admission_first = blk19000004_admission_first_q;
wire blk19000004_r0_preparation;
wire blk19000004_r0_admit;
wire blk19000004_r0_drain_last = blk19000004_token_last_token_s0;
wire blk19000004_r0_live = blk19000004_r0_token_q;
wire blk19000004_r0_c1_active = (blk19000004_r0_live & (((blk19000004_valid_q >> 1'd0) & 1'b1) != 1'b0));
wire blk19000004_r0_c2_active = (blk19000004_r0_live & (((blk19000004_valid_q >> 1'd1) & 1'b1) != 1'b0));
wire blk19000004_r0_c0_selected = (blk19000004_r0_admit & blk19000004_r0_live);
wire blk19000004_r0_c1_selected = (blk19000004_r0_c1_active & blk19000004_r0_live);
wire blk19000004_r0_c2_selected = (blk19000004_r0_c2_active & blk19000004_r0_live);
wire [2:0] blk19000004_commit = {blk19000004_r0_c2_selected, blk19000004_r0_c1_selected, blk19000004_r0_c0_selected};
wire [9:0] pipeline_b4_v4099_g0_read_e0_w10u = (blk19000004_admission_first ? 10'd0 : pipeline_b4_v4099_g0_q);
wire [9:0] direct_out_b19000004_c0_s0_use_e0_exclude_c0_s0 = (pipeline_b4_v4099_g0_read_e0_w10u + 10'd4);
wire [7:0] direct_out_b19000004_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, pipeline_b4_v4099_g0_read_e0_w10u} >> 2);
wire [31:0] direct_out_b19000004_c1_s0_use_e1_exclude_c1_s0;
wire [17:0] direct_out_b19000004_c1_s1_use_e1_exclude_c1_s1 = $unsigned($signed(direct_out_b19000004_c1_s0_use_e1_exclude_c1_s0) >>> 14);
wire [31:0] direct_out_b19000004_c1_s2_use_e1_exclude_c1_s2;
wire [17:0] direct_out_b19000004_c1_s3_use_e1_exclude_c1_s3 = $unsigned($signed(direct_out_b19000004_c1_s2_use_e1_exclude_c1_s2) >>> 14);
wire [1:0] blk19000004_valid_next_use_e0 = (((blk19000004_valid_q & (2'd3 ^ {{1{1'b0}}, blk19000004_r0_c1_selected})) << 1) | {{1{1'b0}}, blk19000004_r0_admit});
wire blk19000002_r0_take_0 = (blk19000002_r0_c1_selected & blk19000002_r0_drain_last);
wire blk19000004_r0_take_0 = (blk19000004_r0_c1_selected & blk19000004_r0_drain_last);
wire service_reissue = (control_pin_launch_level & (scalar_entry_available & (!(|service_reissue_gap_q))));
wire blk19000002_r0_reset = (blk19000000_r0_c1_active | blk19000002_r0_take_0);
wire blk19000002_r0_live_next = (blk19000000_r0_c1_active | (blk19000002_r0_token_q & (!blk19000002_r0_take_0)));
wire blk19000004_r0_reset = (blk19000003_r0_live | blk19000004_r0_take_0);
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_write = ((blk19000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | stream_capture_b0_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b2_c0_p1_take_r0;
wire stream_capture_b2_c0_p1_admission_ready_r0 = (stream_capture_b2_c0_p1_full_r0 | stream_capture_b2_c0_p1_take_r0);
wire input_capture_p1_next_owner = (((blk19000002_r0_preparation_next | (blk19000000_r0_live | service_reissue)) & (!((stream_capture_b2_c0_p1_full_r0 | stream_capture_b2_c0_p1_take_r0) & (!blk19000002_r0_admit)))) ? 1'd0 : input_capture_p1_owner_q);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire [23:0] stream_payload_b4_c1_p2_r0_f0;
wire [23:0] stream_payload_b4_c1_p2_r0_f1;
wire endpoint2_reserved = stream_reserved_b4_p2;
wire capture_b0_c0_s0_enable_source_issue = blk19000000_commit[0];
wire capture_b2_c0_s2_enable_source_issue = blk19000002_commit[0];
wire [15:0] blk19000000_write_1_0_4109_data = stream_pin_endpoint0_ingress0[15:0];
wire [17:0] blk19000002_write_1_0_4111_data = stream_pin_endpoint1_ingress0[17:0];
wire [17:0] blk19000002_write_1_0_4110_data = stream_pin_endpoint1_ingress1[17:0];
wire arch_r4110_c0_we = (blk19000002_c1_token_last & blk19000002_r0_c1_selected);
wire [17:0] fu_c0_int_addsub__w18__s18__s18__VLUT18_0_a_drive = (blk19000004_r0_live ? direct_out_b19000004_c1_s1_use_e1_exclude_c1_s1 : 18'd0);
wire [17:0] fu_c0_int_addsub__w18__s18__s18__VLUT18_1_a_drive = (blk19000004_r0_live ? direct_out_b19000004_c1_s3_use_e1_exclude_c1_s3 : 18'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [12:0] arch_r4096;
initial arch_r4096 = 0;
reg [15:0] arch_r4109;
initial arch_r4109 = 0;
reg [17:0] arch_r4110;
initial arch_r4110 = 0;
reg [17:0] arch_r4111;
initial arch_r4111 = 0;

// FU c0.int_addsub__w18__s18__s18__VLUT18[0]
wire [17:0] fu_c0_int_addsub__w18__s18__s18__VLUT18_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w18__s18__s18__VLUT18_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk19000004_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w18__s18__s18__VLUT18_0_a_drive),
    .b(18'd0),
    .y(fu_c0_int_addsub__w18__s18__s18__VLUT18_0_y)
);

// FU c0.int_addsub__w18__s18__s18__VLUT18[1]
wire [17:0] fu_c0_int_addsub__w18__s18__s18__VLUT18_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(18),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w18__s18__s18__VLUT18_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk19000004_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w18__s18__s18__VLUT18_1_a_drive),
    .b(18'd0),
    .y(fu_c0_int_addsub__w18__s18__s18__VLUT18_1_y)
);

wire [17:0] rescaled_b19000004_c1_s4 = $unsigned($signed(fu_c0_int_addsub__w18__s18__s18__VLUT18_0_y));
wire [17:0] rescaled_b19000004_c1_s5 = $unsigned($signed(fu_c0_int_addsub__w18__s18__s18__VLUT18_1_y));
// bank_0 (4096 words × 18 bits)
wire bank_0_p0_en;
wire bank_0_p0_we;
wire [11:0] bank_0_p0_addr;
wire signed [17:0] bank_0_p0_wdata;
wire signed [17:0] bank_0_p0_rdata;
wire [11:0] bank_0_p1_addr = 12'd0;
wire signed [17:0] bank_0_p1_wdata = 18'd0;
wire signed [17:0] bank_0_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(18), .ADDR_W(12), .DEPTH(4096), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(18), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_0 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_0_p0_en),
    .p0_we(bank_0_p0_we),
    .p0_addr(bank_0_p0_addr[11:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_0_p0_wdata[17:0]),
    .p0_rdata(bank_0_p0_rdata),
    .p1_en(1'd0),
    .p1_we(1'd0),
    .p1_addr(bank_0_p1_addr[11:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_0_p1_wdata[17:0]),
    .p1_rdata(bank_0_p1_rdata)
);

// bank_4 (4096 words × 18 bits)
wire bank_4_p0_en;
wire bank_4_p0_we;
wire [11:0] bank_4_p0_addr;
wire signed [17:0] bank_4_p0_wdata;
wire signed [17:0] bank_4_p0_rdata;
wire [11:0] bank_4_p1_addr = 12'd0;
wire signed [17:0] bank_4_p1_wdata = 18'd0;
wire signed [17:0] bank_4_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(18), .ADDR_W(12), .DEPTH(4096), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(18), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_4 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_4_p0_en),
    .p0_we(bank_4_p0_we),
    .p0_addr(bank_4_p0_addr[11:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_4_p0_wdata[17:0]),
    .p0_rdata(bank_4_p0_rdata),
    .p1_en(1'd0),
    .p1_we(1'd0),
    .p1_addr(bank_4_p1_addr[11:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_4_p1_wdata[17:0]),
    .p1_rdata(bank_4_p1_rdata)
);

// Registered-read memory load pipeline
wire signed [31:0] mem_ld_k0_p0_w32s = {{14{bank_0_p0_rdata[17]}}, bank_0_p0_rdata};
wire signed [31:0] mem_ld_k4_p0_w32s = {{14{bank_4_p0_rdata[17]}}, bank_4_p0_rdata};

// Producer-qualified local completion-value registers
reg lreg_b19000000_c0_s0_0;
reg [12:0] lreg_b19000002_c0_s2_2;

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
assign stream_pin_endpoint2_quota = blk19000004_r0_preparation;
assign stream_pin_endpoint2_enqueue = blk19000004_r0_c1_selected;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = stream_payload_b4_c1_p2_r0_f0;
assign stream_pin_endpoint2_field1 = stream_payload_b4_c1_p2_r0_f1;
assign blk19000000_r0_live = (blk19000000_r0_token_q | service_reissue);
assign blk19000000_r0_c0_commit = (blk19000000_r0_c0_active & stream_capture_b0_c0_p0_ready_r0);
wire blk19000000_r0_step = (blk19000000_r0_live & ((!blk19000000_r0_c0_active) | stream_capture_b0_c0_p0_ready_r0));
wire [12:0] direct_out_b19000000_c1_s0_use_e1_exclude_c1_s0 = ({{12{1'b0}}, lreg_b19000000_c0_s0_0} - arch_r4109[12:0]);
wire blk19000002_admission_last_token = (blk19000002_r0_admit & blk19000002_admission_last_use_e0);
assign blk19000002_r0_admit = ((blk19000002_r0_live & blk19000002_r0_pending_q) & stream_capture_b2_c0_p1_admission_ready_r0);
assign blk19000002_r0_preparation_next = (blk19000002_r0_live_next & (blk19000002_r0_reset ? 1'd1 : (blk19000002_r0_pending_q & (!(blk19000002_r0_admit & blk19000002_admission_last_use_e0)))));
assign direct_out_b19000002_c0_s1_use_e0_exclude_c0_s1 = (arch_r4096 + {{1{1'b0}}, pipeline_b2_v4097_g0_read_e0_w12u});
wire blk19000004_admission_last_token = (blk19000004_r0_admit & blk19000004_admission_last_use_e0);
assign blk19000004_r0_preparation = (blk19000004_r0_live & blk19000004_r0_pending_q);
assign blk19000004_r0_admit = ((blk19000004_r0_live & blk19000004_r0_pending_q) & stream_pin_endpoint2_available);
assign direct_out_b19000004_c1_s0_use_e1_exclude_c1_s0 = ({{14{mem_ld_k0_p0_w32s[17]}}, mem_ld_k0_p0_w32s[17:0]} << 14);
assign direct_out_b19000004_c1_s2_use_e1_exclude_c1_s2 = ({{14{mem_ld_k4_p0_w32s[17]}}, mem_ld_k4_p0_w32s[17:0]} << 14);
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk19000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk19000000_r0_c1_active)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b2_c0_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
assign stream_payload_b4_c1_p2_r0_f0 = {{6{rescaled_b19000004_c1_s4[17]}}, rescaled_b19000004_c1_s4};
assign stream_payload_b4_c1_p2_r0_f1 = {{6{rescaled_b19000004_c1_s5[17]}}, rescaled_b19000004_c1_s5};
always @(posedge clk) begin
    if (!rst_n) blk19000002_admission_first_q <= 1'd1;
    else blk19000002_admission_first_q <= (blk19000002_r0_admit ? blk19000002_admission_last_token : blk19000002_admission_first_q);
    if (!rst_n) blk19000002_token_first_s0 <= 1'd0;
    else blk19000002_token_first_s0 <= blk19000002_admission_first;
    if (!rst_n) blk19000002_token_first_s1 <= 1'd0;
    else blk19000002_token_first_s1 <= blk19000002_token_first_s0;
    if (!rst_n) blk19000002_token_last_token_s0 <= 1'd0;
    else blk19000002_token_last_token_s0 <= blk19000002_admission_last_token;
    if (!rst_n) blk19000002_token_last_token_s1 <= 1'd0;
    else blk19000002_token_last_token_s1 <= blk19000002_token_last_token_s0;
    if (!rst_n) blk19000002_r0_pending_q <= 1'd1;
    else blk19000002_r0_pending_q <= (blk19000002_r0_reset ? 1'd1 : (blk19000002_r0_pending_q & (!(blk19000002_r0_admit & blk19000002_admission_last_use_e0))));
    if (!rst_n) blk19000004_admission_first_q <= 1'd1;
    else blk19000004_admission_first_q <= (blk19000004_r0_admit ? blk19000004_admission_last_token : blk19000004_admission_first_q);
    if (!rst_n) blk19000004_token_first_s0 <= 1'd0;
    else blk19000004_token_first_s0 <= blk19000004_admission_first;
    if (!rst_n) blk19000004_token_first_s1 <= 1'd0;
    else blk19000004_token_first_s1 <= blk19000004_token_first_s0;
    if (!rst_n) blk19000004_token_last_token_s0 <= 1'd0;
    else blk19000004_token_last_token_s0 <= blk19000004_admission_last_token;
    if (!rst_n) blk19000004_token_last_token_s1 <= 1'd0;
    else blk19000004_token_last_token_s1 <= blk19000004_token_last_token_s0;
    if (!rst_n) blk19000004_r0_pending_q <= 1'd1;
    else blk19000004_r0_pending_q <= (blk19000004_r0_reset ? 1'd1 : (blk19000004_r0_pending_q & (!(blk19000004_r0_admit & blk19000004_admission_last_use_e0))));
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk19000001_r0_live) & (!(scalar_egress_pending_q & stream_pin_endpoint2_drained)));
    if (!rst_n) service_reissue_gap_q <= 13'd0;
    else service_reissue_gap_q <= (service_reissue ? 13'd4246 : ((!(|service_reissue_gap_q)) ? 13'd0 : (service_reissue_gap_q - 13'd1)));
    if (!rst_n) blk19000000_r0_token_q <= 1'd0;
    else blk19000000_r0_token_q <= ((blk19000000_r0_token_q | service_reissue) & (!blk19000000_r0_c1_active));
    if (!rst_n) blk19000001_r0_token_q <= 1'd0;
    else blk19000001_r0_token_q <= (blk19000004_r0_take_0 | (blk19000001_r0_token_q & (!blk19000001_r0_live)));
    if (!rst_n) blk19000002_r0_token_q <= 1'd0;
    else blk19000002_r0_token_q <= (blk19000000_r0_c1_active | (blk19000002_r0_token_q & (!blk19000002_r0_take_0)));
    if (!rst_n) blk19000002_valid_q <= 2'd0;
    else blk19000002_valid_q <= blk19000002_valid_next_use_e0;
    if (!rst_n) blk19000002_admission_index_q <= 32'd0;
    else blk19000002_admission_index_q <= (blk19000002_r0_admit ? blk19000002_admission_next_use_e0 : blk19000002_admission_index_q);
    if (!rst_n) blk19000002_admission_started_q <= 1'd0;
    else blk19000002_admission_started_q <= (blk19000002_r0_admit ? (!blk19000002_admission_last_use_e0) : blk19000002_admission_started_q);
    if (!rst_n) blk19000003_r0_token_q <= 1'd0;
    else blk19000003_r0_token_q <= (blk19000002_r0_take_0 | (blk19000003_r0_token_q & (!blk19000003_r0_live)));
    if (!rst_n) blk19000004_r0_token_q <= 1'd0;
    else blk19000004_r0_token_q <= (blk19000003_r0_live | (blk19000004_r0_token_q & (!blk19000004_r0_take_0)));
    if (!rst_n) blk19000004_valid_q <= 2'd0;
    else blk19000004_valid_q <= blk19000004_valid_next_use_e0;
    if (!rst_n) blk19000004_admission_index_q <= 32'd0;
    else blk19000004_admission_index_q <= (blk19000004_r0_admit ? blk19000004_admission_next_use_e0 : blk19000004_admission_index_q);
    if (!rst_n) blk19000004_admission_started_q <= 1'd0;
    else blk19000004_admission_started_q <= (blk19000004_r0_admit ? (!blk19000004_admission_last_use_e0) : blk19000004_admission_started_q);
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= (((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk19000000_r0_c1_active)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q <= ((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk19000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk19000000_r0_c1_active)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0)))));
    if (!rst_n) stream_capture_b2_c0_p1_full_r0 <= 1'd0;
    else stream_capture_b2_c0_p1_full_r0 <= ((stream_capture_b2_c0_p1_full_r0 | stream_capture_b2_c0_p1_take_r0) & (!blk19000002_r0_admit));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((blk19000002_r0_preparation_next | (blk19000000_r0_live | service_reissue)) & (!((stream_capture_b2_c0_p1_full_r0 | stream_capture_b2_c0_p1_take_r0) & (!blk19000002_r0_admit))));
    if (!rst_n) stream_reserved_b4_p2 <= 1'd0;
    else stream_reserved_b4_p2 <= ((stream_reserved_b4_p2 + blk19000004_r0_admit) - blk19000004_r0_c1_selected);
    if (!rst_n) scalar_stage_r0 <= 1'd0;
    else scalar_stage_r0 <= (blk19000000_r0_c1_active ? 1'd0 : ((blk19000000_r0_live & (blk19000000_r0_step & (!blk19000000_r0_c1_active))) ? (scalar_stage_r0 + 1'd1) : scalar_stage_r0));
    pipeline_b2_v4097_g0_q <= (blk19000002_r0_c0_selected ? pipeline_b2_v4097_g0_data : pipeline_b2_v4097_g0_q);
    pipeline_b4_v4099_g0_q <= (blk19000004_r0_c0_selected ? direct_out_b19000004_c0_s0_use_e0_exclude_c0_s0 : pipeline_b4_v4099_g0_q);
    pipeline_b2_v4110_g0_q <= (stream_capture_b2_c0_p1_take_r0 ? blk19000002_write_1_0_4110_data : pipeline_b2_v4110_g0_q);
    pipeline_b2_v4111_g0_q <= (stream_capture_b2_c0_p1_take_r0 ? blk19000002_write_1_0_4111_data : pipeline_b2_v4111_g0_q);
end

wire [17:0] mem_store_b19000002_c1_s0_wdata = store_b2_c1_s0_payload_use_e1[0 +: 18];
wire [17:0] mem_store_b19000002_c1_s1_wdata = store_b2_c1_s1_payload_use_e1[0 +: 18];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk19000002_c1_s0_bank0_en = (blk19000002_r0_live && blk19000002_commit[1]);
wire [11:0] memory_commands_blk19000002_c1_s0_bank0_addr = (lreg_b19000002_c0_s2_2 & 12'hfff);
wire [0:0] memory_commands_blk19000002_c1_s1_bank4_en = (blk19000002_r0_live && blk19000002_commit[1]);
wire [11:0] memory_commands_blk19000002_c1_s1_bank4_addr = (lreg_b19000002_c0_s2_2 & 12'hfff);
wire [0:0] memory_commands_blk19000004_c0_s2_bank0_en = (blk19000004_r0_live && blk19000004_commit[0]);
wire [11:0] memory_commands_blk19000004_c0_s2_bank0_addr = (direct_out_b19000004_c0_s1_use_e0_exclude_c0_s1 & 12'hfff);
wire [0:0] memory_commands_blk19000004_c0_s3_bank4_en = (blk19000004_r0_live && blk19000004_commit[0]);
wire [11:0] memory_commands_blk19000004_c0_s3_bank4_addr = (direct_out_b19000004_c0_s1_use_e0_exclude_c0_s1 & 12'hfff);
wire [11:0] memory_commands_bank0_p0_address_0_value = (blk19000002_r0_c1_selected ? memory_commands_blk19000002_c1_s0_bank0_addr : memory_commands_blk19000004_c0_s2_bank0_addr);
wire [0:0] memory_commands_bank0_p0_en = (memory_commands_blk19000002_c1_s0_bank0_en | memory_commands_blk19000004_c0_s2_bank0_en);
wire [11:0] memory_commands_bank4_p0_address_0_value = (blk19000002_r0_c1_selected ? memory_commands_blk19000002_c1_s1_bank4_addr : memory_commands_blk19000004_c0_s3_bank4_addr);
wire [0:0] memory_commands_bank4_p0_en = (memory_commands_blk19000002_c1_s1_bank4_en | memory_commands_blk19000004_c0_s3_bank4_en);
assign bank_0_p0_en = memory_commands_bank0_p0_en;
assign bank_0_p0_we = memory_commands_blk19000002_c1_s0_bank0_en;
assign bank_0_p0_addr = memory_commands_bank0_p0_address_0_value;
assign bank_0_p0_wdata = mem_store_b19000002_c1_s0_wdata;
assign bank_4_p0_en = memory_commands_bank4_p0_en;
assign bank_4_p0_we = memory_commands_blk19000002_c1_s1_bank4_en;
assign bank_4_p0_addr = memory_commands_bank4_p0_address_0_value;
assign bank_4_p0_wdata = mem_store_b19000002_c1_s1_wdata;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && ((((blk19000004_r0_live) && (blk19000004_commit[0])) && ((((direct_out_b19000004_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_0_p0_addr) || ((1'b0) !== bank_0_p0_we) || ((1'b0) && (((18'sd0) !== bank_0_p0_wdata))))) | ((memory_commands_blk19000002_c1_s0_bank0_en) && (((memory_commands_blk19000002_c1_s0_bank0_addr) !== bank_0_p0_addr) || ((1'b1) !== bank_0_p0_we) || ((1'b1) && (((mem_store_b19000002_c1_s0_wdata) !== bank_0_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 0 port 0 received conflicting scheduled commands");
    if (rst_n && ((((blk19000004_r0_live) && (blk19000004_commit[0])) && ((((direct_out_b19000004_c0_s1_use_e0_exclude_c0_s1) & 12'hfff) !== bank_4_p0_addr) || ((1'b0) !== bank_4_p0_we) || ((1'b0) && (((18'sd0) !== bank_4_p0_wdata))))) | ((memory_commands_blk19000002_c1_s1_bank4_en) && (((memory_commands_blk19000002_c1_s1_bank4_addr) !== bank_4_p0_addr) || ((1'b1) !== bank_4_p0_we) || ((1'b1) && (((mem_store_b19000002_c1_s1_wdata) !== bank_4_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 4 port 0 received conflicting scheduled commands");
end
`endif
`endif

// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk19000000_r0_live && blk19000000_commit[1]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk19000000_r0_live) begin
        end
        if (blk19000001_r0_live) begin
        end
        if (blk19000002_r0_live) begin
        end
        if (blk19000003_r0_live) begin
        end
        if (blk19000004_r0_live) begin
        end
        if (blk19000000_r0_c1_active) begin
        end
        if (blk19000001_r0_live) begin
        end
        if (blk19000002_r0_take_0) begin
        end
        if (blk19000003_r0_live) begin
        end
        if (blk19000004_r0_take_0) begin
        end
    end
    if (arch_r4096_c0_we) arch_r4096 <= direct_out_b19000000_c1_s0_use_e1_exclude_c1_s0;
    if (stream_capture_b0_c0_p0_write) arch_r4109 <= blk19000000_write_1_0_4109_data;
    if (arch_r4110_c0_we) arch_r4110 <= pipeline_b2_v4110_g0_last;
    if (arch_r4110_c0_we) arch_r4111 <= pipeline_b2_v4111_g0_last;
end

always @(posedge clk) begin
    if (capture_b0_c0_s0_enable_source_issue) lreg_b19000000_c0_s0_0 <= 1'd0;
    if (capture_b2_c0_s2_enable_source_issue) lreg_b19000002_c0_s2_2 <= direct_out_b19000002_c0_s2_use_e0_exclude_c0_s2;
end

endmodule
