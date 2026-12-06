// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f14_d1000000009_service1_start (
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
    output [15:0] stream_pin_endpoint1_field2,
    output [15:0] stream_pin_endpoint1_field3,
    output [15:0] stream_pin_endpoint1_field4,
    output [15:0] stream_pin_endpoint1_field5,
    output [15:0] stream_pin_endpoint1_field6,
    output [15:0] stream_pin_endpoint1_field7,
    input [15:0] stream_pin_endpoint1_ingress0,
    input [15:0] stream_pin_endpoint1_ingress1,
    input [15:0] stream_pin_endpoint1_ingress2,
    input [15:0] stream_pin_endpoint1_ingress3,
    input [15:0] stream_pin_endpoint1_ingress4,
    input [15:0] stream_pin_endpoint1_ingress5,
    input [15:0] stream_pin_endpoint1_ingress6,
    input [15:0] stream_pin_endpoint1_ingress7,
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
    output [15:0] stream_pin_endpoint3_field0,
    output [15:0] stream_pin_endpoint3_field1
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
    string siderix_stream_work;
    string siderix_stream_bins;
    `endif
    // M14 kernel interface contract:
//   param `commands` (in, stream [96b, 3 field(s), 12B storage], axis, data=96b) → stream `commands`
//   param `input` (in, stream [128b, 8 field(s), 16B storage], axis, data=128b) → stream `input`
//   param `work` (out, stream [96b, 3 field(s), 12B storage], axis, data=96b) → stream `work`
//   param `bins` (out, stream [32b, 2 field(s), 4B storage], axis, data=32b) → stream `bins`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk8000004_admission_first_q = 1'd1;
reg blk8000004_token_first_s0 = 1'd0;
reg blk8000004_token_first_s1 = 1'd0;
reg blk8000004_token_last_token_s0 = 1'd0;
reg blk8000004_token_last_token_s1 = 1'd0;
reg blk8000004_r0_pending_q = 1'd1;
reg scalar_egress_pending_q = 1'd0;
reg [12:0] service_reissue_gap_q = 13'd0;
reg blk8000000_r0_token_q = 1'd0;
reg blk8000001_r0_first_q = 1'd1;
reg blk8000001_r0_token_q = 1'd0;
reg [2:0] blk8000001_tok_r0 = 3'd1;
reg blk8000002_r0_token_q = 1'd0;
reg blk8000003_r0_token_q = 1'd0;
reg blk8000004_r0_token_q = 1'd0;
reg [1:0] blk8000004_valid_q = 2'd0;
reg [31:0] blk8000004_admission_index_q = 32'd0;
reg blk8000004_admission_started_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b1_c0_p1_full_r0 = 1'd0;
reg stream_capture_b1_c0_p1_acquired_q = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_reserved_b4_p3 = 1'd0;
reg scalar_stage_r0 = 1'd0;
reg [12:0] pipeline_b4_v4098_g0_q = 13'd0;
wire scalar_entry_available = (!(((((blk8000000_r0_token_q | blk8000001_r0_token_q) | blk8000002_r0_token_q) | blk8000003_r0_token_q) | blk8000004_r0_token_q) | scalar_egress_pending_q));
wire blk8000000_r0_live;
wire blk8000000_r0_c0_active = (blk8000000_r0_live & (!scalar_stage_r0));
wire blk8000000_r0_c1_active = (blk8000000_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk8000000_r0_c0_commit;
wire blk8000000_r0_c1_commit = (blk8000000_r0_c1_active & stream_pin_endpoint2_available);
wire blk8000001_r0_live = blk8000001_r0_token_q;
wire blk8000001_r0_c0_active = (blk8000001_r0_live & (((blk8000001_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk8000001_r0_c1_active = (blk8000001_r0_live & (((blk8000001_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk8000001_r0_c2_active = (blk8000001_r0_live & (((blk8000001_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk8000001_r0_c3_active = (blk8000001_r0_live & (((blk8000001_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk8000001_r0_c0_commit;
wire [3:0] blk8000001_commit = {blk8000001_r0_c3_active, blk8000001_r0_c2_active, blk8000001_r0_c1_active, blk8000001_r0_c0_commit};
wire [13:0] initial_r4096_read;
wire [13:0] direct_out_b8000001_c0_s0_use_e0_exclude_c0_s0 = (initial_r4096_read + 14'd16);
wire [13:0] direct_out_b8000001_c0_s1_use_e0_exclude_c0_s1 = (initial_r4096_read + 14'd4);
wire [11:0] direct_out_b8000001_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b8000001_c0_s1_use_e0_exclude_c0_s1} >> 2);
wire [11:0] direct_out_b8000001_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, initial_r4096_read} >> 2);
wire [13:0] direct_out_b8000001_c0_s4_use_e0_exclude_c0_s4 = (initial_r4096_read + 14'd12);
wire [11:0] direct_out_b8000001_c0_s5_use_e0_exclude_c0_s5 = ({{1{1'b0}}, direct_out_b8000001_c0_s4_use_e0_exclude_c0_s4} >> 2);
wire [13:0] direct_out_b8000001_c0_s6_use_e0_exclude_c0_s6 = (initial_r4096_read + 14'd8);
wire [11:0] direct_out_b8000001_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b8000001_c0_s6_use_e0_exclude_c0_s6} >> 2);
wire blk8000001_c2_branch_use_e2;
wire blk8000002_r0_live = blk8000002_r0_token_q;
wire [1:0] blk8000002_commit = {1'd0, blk8000002_r0_live};
wire blk8000003_r0_live = blk8000003_r0_token_q;
wire [31:0] blk8000004_admission_next_use_e0 = ((blk8000004_admission_started_q ? blk8000004_admission_index_q : 32'd1638) + 32'd1);
wire blk8000004_admission_last_use_e0 = (!($signed(blk8000004_admission_next_use_e0) < $signed(32'd5734)));
wire blk8000004_admission_first = blk8000004_admission_first_q;
wire blk8000004_r0_preparation;
wire blk8000004_r0_admit;
wire blk8000004_r0_drain_last = blk8000004_token_last_token_s0;
wire blk8000004_r0_live = blk8000004_r0_token_q;
wire blk8000004_r0_c1_active = (blk8000004_r0_live & (((blk8000004_valid_q >> 1'd0) & 1'b1) != 1'b0));
wire blk8000004_r0_c2_active = (blk8000004_r0_live & (((blk8000004_valid_q >> 1'd1) & 1'b1) != 1'b0));
wire blk8000004_r0_c0_selected = (blk8000004_r0_admit & blk8000004_r0_live);
wire blk8000004_r0_c1_selected = (blk8000004_r0_c1_active & blk8000004_r0_live);
wire blk8000004_r0_c2_selected = (blk8000004_r0_c2_active & blk8000004_r0_live);
wire [2:0] blk8000004_commit = {blk8000004_r0_c2_selected, blk8000004_r0_c1_selected, blk8000004_r0_c0_selected};
wire [12:0] pipeline_b4_v4098_g0_read_e0_w13u = (blk8000004_admission_first ? 13'd1638 : pipeline_b4_v4098_g0_q);
wire [12:0] direct_out_b8000004_c0_s0_use_e0_exclude_c0_s0 = (pipeline_b4_v4098_g0_read_e0_w13u + 13'd1);
wire [11:0] pipeline_b4_v4098_g0_read_e0_w12u = (blk8000004_admission_first ? 12'd1638 : pipeline_b4_v4098_g0_q);
wire direct_out_b8000004_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{20{1'b0}}, pipeline_b4_v4098_g0_read_e0_w12u}) < $unsigned(32'd3276));
wire [11:0] direct_out_b8000004_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b8000004_c0_s2_use_e0_exclude_c0_s2 ? pipeline_b4_v4098_g0_read_e0_w12u : 12'd3276);
wire [31:0] direct_out_b8000004_c1_s0_use_e1_exclude_c1_s0;
wire [15:0] direct_out_b8000004_c1_s1_use_e1_exclude_c1_s1 = $unsigned($signed(direct_out_b8000004_c1_s0_use_e1_exclude_c1_s0) >>> 16);
wire [31:0] direct_out_b8000004_c1_s2_use_e1_exclude_c1_s2;
wire [15:0] direct_out_b8000004_c1_s3_use_e1_exclude_c1_s3 = $unsigned($signed(direct_out_b8000004_c1_s2_use_e1_exclude_c1_s2) >>> 16);
wire [1:0] blk8000004_valid_next_use_e0 = (((blk8000004_valid_q & (2'd3 ^ {{1{1'b0}}, blk8000004_r0_c1_selected})) << 1) | {{1{1'b0}}, blk8000004_r0_admit});
wire blk8000001_r0_take_0 = (blk8000001_r0_c2_active & blk8000001_c2_branch_use_e2);
wire blk8000001_r0_take_1 = (blk8000001_r0_c2_active & (!blk8000001_c2_branch_use_e2));
wire blk8000004_r0_take_0 = (blk8000004_r0_c1_selected & blk8000004_r0_drain_last);
wire service_reissue = (control_pin_launch_level & (scalar_entry_available & (!(|service_reissue_gap_q))));
wire blk8000001_r0_first = (blk8000001_r0_first_q | blk8000000_r0_c1_commit);
wire blk8000001_r0_arrive = (blk8000000_r0_c1_commit | blk8000001_r0_take_0);
wire blk8000001_r0_reset = ((blk8000000_r0_c1_commit | blk8000001_r0_take_0) | blk8000001_r0_take_1);
wire blk8000004_r0_reset = (blk8000002_r0_live | blk8000004_r0_take_0);
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_write = ((blk8000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | stream_capture_b0_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b1_c0_p1_take_r0;
wire stream_capture_b1_c0_p1_ready_r0 = (stream_capture_b1_c0_p1_full_r0 | stream_capture_b1_c0_p1_take_r0);
wire stream_capture_b1_c0_p1_write = ((blk8000001_r0_c0_commit & (!(stream_capture_b1_c0_p1_full_r0 | stream_capture_b1_c0_p1_take_r0))) | stream_capture_b1_c0_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire [31:0] stream_payload_b0_c1_p2_r0_f0;
wire [31:0] stream_payload_b0_c1_p2_r0_f1;
wire [31:0] stream_payload_b0_c1_p2_r0_f2;
wire endpoint3_reserved = stream_reserved_b4_p3;
wire capture_b1_c0_s2_enable_source_issue = blk8000001_commit[0];
wire capture_b1_c0_s3_enable_source_issue = blk8000001_commit[0];
wire capture_b1_c0_s5_enable_source_issue = blk8000001_commit[0];
wire capture_b1_c0_s7_enable_source_issue = blk8000001_commit[0];
wire [31:0] blk8000000_write_1_0_4107_data = stream_pin_endpoint0_ingress0[31:0];
wire [31:0] blk8000000_write_1_0_4105_data = stream_pin_endpoint0_ingress1[31:0];
wire [31:0] blk8000000_write_1_0_4106_data = stream_pin_endpoint0_ingress2[31:0];
wire [15:0] blk8000001_write_1_0_4115_data = stream_pin_endpoint1_ingress0[15:0];
wire [15:0] blk8000001_write_1_0_4108_data = stream_pin_endpoint1_ingress1[15:0];
wire [15:0] blk8000001_write_1_0_4109_data = stream_pin_endpoint1_ingress2[15:0];
wire [15:0] blk8000001_write_1_0_4110_data = stream_pin_endpoint1_ingress3[15:0];
wire [15:0] blk8000001_write_1_0_4111_data = stream_pin_endpoint1_ingress4[15:0];
wire [15:0] blk8000001_write_1_0_4112_data = stream_pin_endpoint1_ingress5[15:0];
wire [15:0] blk8000001_write_1_0_4113_data = stream_pin_endpoint1_ingress6[15:0];
wire [15:0] blk8000001_write_1_0_4114_data = stream_pin_endpoint1_ingress7[15:0];
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_0_a_drive = (blk8000004_r0_live ? direct_out_b8000004_c1_s1_use_e1_exclude_c1_s1 : 16'd0);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_1_a_drive = (blk8000004_r0_live ? direct_out_b8000004_c1_s3_use_e1_exclude_c1_s3 : 16'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [13:0] arch_r4096;
initial arch_r4096 = 0;
reg [31:0] arch_r4105;
initial arch_r4105 = 0;
reg [31:0] arch_r4106;
initial arch_r4106 = 0;
reg [31:0] arch_r4107;
initial arch_r4107 = 0;
reg [15:0] arch_r4108;
initial arch_r4108 = 0;
reg [15:0] arch_r4109;
initial arch_r4109 = 0;
reg [15:0] arch_r4110;
initial arch_r4110 = 0;
reg [15:0] arch_r4111;
initial arch_r4111 = 0;
reg [15:0] arch_r4112;
initial arch_r4112 = 0;
reg [15:0] arch_r4113;
initial arch_r4113 = 0;
reg [15:0] arch_r4114;
initial arch_r4114 = 0;
reg [15:0] arch_r4115;
initial arch_r4115 = 0;
wire [13:0] arch_r4097 = arch_r4096;

// FU c0.int_addsub__w16__s16__s16__VLUT16[0]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk8000004_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_0_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_0_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[1]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk8000004_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_1_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_1_y)
);

wire [15:0] rescaled_b8000004_c1_s4 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_0_y));
wire [15:0] rescaled_b8000004_c1_s5 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_1_y));
// bank_0 (4096 words × 16 bits)
wire bank_0_p0_en;
wire bank_0_p0_we;
wire [11:0] bank_0_p0_addr;
wire signed [15:0] bank_0_p0_wdata;
wire signed [15:0] bank_0_p0_rdata;
wire bank_0_p1_en;
wire bank_0_p1_we;
wire [11:0] bank_0_p1_addr;
wire signed [15:0] bank_0_p1_wdata;
wire signed [15:0] bank_0_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(16), .ADDR_W(12), .DEPTH(4096), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(16), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_0 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_0_p0_en),
    .p0_we(bank_0_p0_we),
    .p0_addr(bank_0_p0_addr[11:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_0_p0_wdata[15:0]),
    .p0_rdata(bank_0_p0_rdata),
    .p1_en(bank_0_p1_en),
    .p1_we(bank_0_p1_we),
    .p1_addr(bank_0_p1_addr[11:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_0_p1_wdata[15:0]),
    .p1_rdata(bank_0_p1_rdata)
);

// bank_20 (4096 words × 16 bits)
wire bank_20_p0_en;
wire bank_20_p0_we;
wire [11:0] bank_20_p0_addr;
wire signed [15:0] bank_20_p0_wdata;
wire signed [15:0] bank_20_p0_rdata;
wire bank_20_p1_en;
wire bank_20_p1_we;
wire [11:0] bank_20_p1_addr;
wire signed [15:0] bank_20_p1_wdata;
wire signed [15:0] bank_20_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(16), .ADDR_W(12), .DEPTH(4096), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(16), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_20 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_20_p0_en),
    .p0_we(bank_20_p0_we),
    .p0_addr(bank_20_p0_addr[11:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_20_p0_wdata[15:0]),
    .p0_rdata(bank_20_p0_rdata),
    .p1_en(bank_20_p1_en),
    .p1_we(bank_20_p1_we),
    .p1_addr(bank_20_p1_addr[11:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_20_p1_wdata[15:0]),
    .p1_rdata(bank_20_p1_rdata)
);

// Registered-read memory load pipeline
wire [31:0] mem_ld_k0_p0_w32u = {{16{1'b0}}, bank_0_p0_rdata};
wire [31:0] mem_ld_k20_p0_w32u = {{16{1'b0}}, bank_20_p0_rdata};

// Producer-qualified local completion-value registers
reg [11:0] lreg_b8000001_c0_s2_2;
reg [11:0] lreg_b8000001_c0_s3_3;
reg [11:0] lreg_b8000001_c0_s5_5;
reg [11:0] lreg_b8000001_c0_s7_7;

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
assign stream_pin_endpoint1_field2 = stream_pin_endpoint1_ingress2;
assign stream_pin_endpoint1_field3 = stream_pin_endpoint1_ingress3;
assign stream_pin_endpoint1_field4 = stream_pin_endpoint1_ingress4;
assign stream_pin_endpoint1_field5 = stream_pin_endpoint1_ingress5;
assign stream_pin_endpoint1_field6 = stream_pin_endpoint1_ingress6;
assign stream_pin_endpoint1_field7 = stream_pin_endpoint1_ingress7;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = blk8000000_r0_c1_active;
assign stream_pin_endpoint2_enqueue = blk8000000_r0_c1_commit;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = stream_payload_b0_c1_p2_r0_f0;
assign stream_pin_endpoint2_field1 = stream_payload_b0_c1_p2_r0_f1;
assign stream_pin_endpoint2_field2 = stream_payload_b0_c1_p2_r0_f2;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = endpoint3_reserved;
assign stream_pin_endpoint3_quota = blk8000004_r0_preparation;
assign stream_pin_endpoint3_enqueue = blk8000004_r0_c1_selected;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_field0 = rescaled_b8000004_c1_s4;
assign stream_pin_endpoint3_field1 = rescaled_b8000004_c1_s5;
assign blk8000000_r0_live = (blk8000000_r0_token_q | service_reissue);
assign blk8000000_r0_c0_commit = (blk8000000_r0_c0_active & stream_capture_b0_c0_p0_ready_r0);
wire blk8000000_r0_step = ((blk8000000_r0_live & ((!blk8000000_r0_c0_active) | stream_capture_b0_c0_p0_ready_r0)) & ((!blk8000000_r0_c1_active) | stream_pin_endpoint2_available));
assign blk8000001_r0_c0_commit = (blk8000001_r0_c0_active & stream_capture_b1_c0_p1_ready_r0);
wire blk8000001_r0_step = (blk8000001_r0_live & ((!blk8000001_r0_c0_active) | stream_capture_b1_c0_p1_ready_r0));
assign initial_r4096_read = (blk8000001_r0_first ? 14'd0 : arch_r4096);
wire [31:0] store_b1_c1_s0_payload_use_e1 = {{{16{arch_r4109[15]}}, arch_r4109}};
wire [31:0] store_b1_c1_s1_payload_use_e1 = {{{16{arch_r4110[15]}}, arch_r4110}};
wire [31:0] store_b1_c1_s2_payload_use_e1 = {{{16{arch_r4115[15]}}, arch_r4115}};
wire [31:0] store_b1_c1_s3_payload_use_e1 = {{{16{arch_r4108[15]}}, arch_r4108}};
wire [31:0] store_b1_c2_s0_payload_use_e2 = {{{16{arch_r4113[15]}}, arch_r4113}};
wire [31:0] store_b1_c2_s1_payload_use_e2 = {{{16{arch_r4114[15]}}, arch_r4114}};
wire [31:0] store_b1_c2_s2_payload_use_e2 = {{{16{arch_r4111[15]}}, arch_r4111}};
wire [31:0] store_b1_c2_s3_payload_use_e2 = {{{16{arch_r4112[15]}}, arch_r4112}};
assign blk8000001_c2_branch_use_e2 = ($unsigned({{18{1'b0}}, arch_r4097}) != $unsigned(32'd13104));
wire blk8000004_admission_last_token = (blk8000004_r0_admit & blk8000004_admission_last_use_e0);
assign blk8000004_r0_preparation = (blk8000004_r0_live & blk8000004_r0_pending_q);
assign blk8000004_r0_admit = ((blk8000004_r0_live & blk8000004_r0_pending_q) & stream_pin_endpoint3_available);
assign direct_out_b8000004_c1_s0_use_e1_exclude_c1_s0 = ({{16{1'b0}}, mem_ld_k0_p0_w32u[15:0]} << 16);
assign direct_out_b8000004_c1_s2_use_e1_exclude_c1_s2 = ({{16{1'b0}}, mem_ld_k20_p0_w32u[15:0]} << 16);
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk8000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk8000000_r0_c1_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b1_c0_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
wire input_capture_p1_next_owner = (((!(endpoint1_ready & (!endpoint1_handshake))) & ((((!((stream_capture_b1_c0_p1_acquired_q | stream_capture_b1_c0_p1_take_r0) & (!(blk8000001_r0_arrive | service_reissue)))) & (blk8000001_r0_live | blk8000000_r0_c1_commit)) | (blk8000000_r0_live | service_reissue)) & (!(((stream_capture_b1_c0_p1_full_r0 | stream_capture_b1_c0_p1_take_r0) & (!(blk8000001_r0_take_0 | blk8000001_r0_take_1))) | (stream_capture_b1_c0_p1_full_r0 & stream_capture_b1_c0_p1_take_r0))))) ? 1'd0 : input_capture_p1_owner_q);
assign stream_payload_b0_c1_p2_r0_f0 = arch_r4107;
assign stream_payload_b0_c1_p2_r0_f1 = arch_r4105;
assign stream_payload_b0_c1_p2_r0_f2 = arch_r4106;
always @(posedge clk) begin
    if (!rst_n) blk8000004_admission_first_q <= 1'd1;
    else blk8000004_admission_first_q <= (blk8000004_r0_admit ? blk8000004_admission_last_token : blk8000004_admission_first_q);
    if (!rst_n) blk8000004_token_first_s0 <= 1'd0;
    else blk8000004_token_first_s0 <= blk8000004_admission_first;
    if (!rst_n) blk8000004_token_first_s1 <= 1'd0;
    else blk8000004_token_first_s1 <= blk8000004_token_first_s0;
    if (!rst_n) blk8000004_token_last_token_s0 <= 1'd0;
    else blk8000004_token_last_token_s0 <= blk8000004_admission_last_token;
    if (!rst_n) blk8000004_token_last_token_s1 <= 1'd0;
    else blk8000004_token_last_token_s1 <= blk8000004_token_last_token_s0;
    if (!rst_n) blk8000004_r0_pending_q <= 1'd1;
    else blk8000004_r0_pending_q <= (blk8000004_r0_reset ? 1'd1 : (blk8000004_r0_pending_q & (!(blk8000004_r0_admit & blk8000004_admission_last_use_e0))));
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk8000003_r0_live) & (!(scalar_egress_pending_q & (stream_pin_endpoint2_drained & stream_pin_endpoint3_drained))));
    if (!rst_n) service_reissue_gap_q <= 13'd0;
    else service_reissue_gap_q <= (service_reissue ? 13'd6558 : ((!(|service_reissue_gap_q)) ? 13'd0 : (service_reissue_gap_q - 13'd1)));
    if (!rst_n) blk8000000_r0_token_q <= 1'd0;
    else blk8000000_r0_token_q <= ((blk8000000_r0_token_q | service_reissue) & (!blk8000000_r0_c1_commit));
    if (!rst_n) blk8000001_r0_first_q <= 1'd1;
    else blk8000001_r0_first_q <= ((blk8000001_r0_first_q | blk8000000_r0_c1_commit) & (!blk8000001_r0_take_0));
    if (!rst_n) blk8000001_r0_token_q <= 1'd0;
    else blk8000001_r0_token_q <= ((blk8000000_r0_c1_commit | blk8000001_r0_take_0) | (blk8000001_r0_token_q & (!(blk8000001_r0_take_0 | blk8000001_r0_take_1))));
    if (!rst_n) blk8000001_tok_r0 <= 3'd1;
    else blk8000001_tok_r0 <= (blk8000001_r0_reset ? 3'd1 : ((blk8000001_r0_live & blk8000001_r0_step) ? ((blk8000001_tok_r0 << 1) | (blk8000001_r0_c2_active & blk8000001_c2_branch_use_e2)) : blk8000001_tok_r0));
    if (!rst_n) blk8000002_r0_token_q <= 1'd0;
    else blk8000002_r0_token_q <= (blk8000001_r0_take_1 | (blk8000002_r0_token_q & (!blk8000002_r0_live)));
    if (!rst_n) blk8000003_r0_token_q <= 1'd0;
    else blk8000003_r0_token_q <= (blk8000004_r0_take_0 | (blk8000003_r0_token_q & (!blk8000003_r0_live)));
    if (!rst_n) blk8000004_r0_token_q <= 1'd0;
    else blk8000004_r0_token_q <= (blk8000002_r0_live | (blk8000004_r0_token_q & (!blk8000004_r0_take_0)));
    if (!rst_n) blk8000004_valid_q <= 2'd0;
    else blk8000004_valid_q <= blk8000004_valid_next_use_e0;
    if (!rst_n) blk8000004_admission_index_q <= 32'd0;
    else blk8000004_admission_index_q <= (blk8000004_r0_admit ? blk8000004_admission_next_use_e0 : blk8000004_admission_index_q);
    if (!rst_n) blk8000004_admission_started_q <= 1'd0;
    else blk8000004_admission_started_q <= (blk8000004_r0_admit ? (!blk8000004_admission_last_use_e0) : blk8000004_admission_started_q);
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= (((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk8000000_r0_c1_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q <= ((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk8000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk8000000_r0_c1_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0)))));
    if (!rst_n) stream_capture_b1_c0_p1_full_r0 <= 1'd0;
    else stream_capture_b1_c0_p1_full_r0 <= (((stream_capture_b1_c0_p1_full_r0 | stream_capture_b1_c0_p1_take_r0) & (!(blk8000001_r0_take_0 | blk8000001_r0_take_1))) | (stream_capture_b1_c0_p1_full_r0 & stream_capture_b1_c0_p1_take_r0));
    if (!rst_n) stream_capture_b1_c0_p1_acquired_q <= 1'd0;
    else stream_capture_b1_c0_p1_acquired_q <= ((stream_capture_b1_c0_p1_acquired_q | stream_capture_b1_c0_p1_take_r0) & (!(blk8000001_r0_arrive | service_reissue)));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((endpoint1_ready & (!endpoint1_handshake)) | ((((!((stream_capture_b1_c0_p1_acquired_q | stream_capture_b1_c0_p1_take_r0) & (!(blk8000001_r0_arrive | service_reissue)))) & (blk8000001_r0_live | blk8000000_r0_c1_commit)) | (blk8000000_r0_live | service_reissue)) & (!(((stream_capture_b1_c0_p1_full_r0 | stream_capture_b1_c0_p1_take_r0) & (!(blk8000001_r0_take_0 | blk8000001_r0_take_1))) | (stream_capture_b1_c0_p1_full_r0 & stream_capture_b1_c0_p1_take_r0)))));
    if (!rst_n) stream_reserved_b4_p3 <= 1'd0;
    else stream_reserved_b4_p3 <= ((stream_reserved_b4_p3 + blk8000004_r0_admit) - blk8000004_r0_c1_selected);
    if (!rst_n) scalar_stage_r0 <= 1'd0;
    else scalar_stage_r0 <= (blk8000000_r0_c1_commit ? 1'd0 : ((blk8000000_r0_live & (blk8000000_r0_step & (!blk8000000_r0_c1_active))) ? (scalar_stage_r0 + 1'd1) : scalar_stage_r0));
    pipeline_b4_v4098_g0_q <= (blk8000004_r0_c0_selected ? direct_out_b8000004_c0_s0_use_e0_exclude_c0_s0 : pipeline_b4_v4098_g0_q);
end

wire [15:0] mem_store_b8000001_c1_s0_wdata = store_b1_c1_s0_payload_use_e1[0 +: 16];
wire [15:0] mem_store_b8000001_c1_s1_wdata = store_b1_c1_s1_payload_use_e1[0 +: 16];
wire [15:0] mem_store_b8000001_c1_s2_wdata = store_b1_c1_s2_payload_use_e1[0 +: 16];
wire [15:0] mem_store_b8000001_c1_s3_wdata = store_b1_c1_s3_payload_use_e1[0 +: 16];
wire [15:0] mem_store_b8000001_c2_s0_wdata = store_b1_c2_s0_payload_use_e2[0 +: 16];
wire [15:0] mem_store_b8000001_c2_s1_wdata = store_b1_c2_s1_payload_use_e2[0 +: 16];
wire [15:0] mem_store_b8000001_c2_s2_wdata = store_b1_c2_s2_payload_use_e2[0 +: 16];
wire [15:0] mem_store_b8000001_c2_s3_wdata = store_b1_c2_s3_payload_use_e2[0 +: 16];
wire [31:0] mem_store_b8000002_c0_s1_source = 32'd0;
wire [15:0] mem_store_b8000002_c0_s1_wdata = mem_store_b8000002_c0_s1_source[0 +: 16];
wire [31:0] mem_store_b8000002_c0_s2_source = 32'd0;
wire [15:0] mem_store_b8000002_c0_s2_wdata = mem_store_b8000002_c0_s2_source[0 +: 16];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk8000001_c1_s0_bank0_en = (blk8000001_r0_live && blk8000001_commit[1]);
wire [11:0] memory_commands_blk8000001_c1_s0_bank0_addr = lreg_b8000001_c0_s2_2;
wire [0:0] memory_commands_blk8000001_c1_s1_bank20_en = (blk8000001_r0_live && blk8000001_commit[1]);
wire [11:0] memory_commands_blk8000001_c1_s1_bank20_addr = lreg_b8000001_c0_s2_2;
wire [0:0] memory_commands_blk8000001_c1_s2_bank0_en = (blk8000001_r0_live && blk8000001_commit[1]);
wire [11:0] memory_commands_blk8000001_c1_s2_bank0_addr = lreg_b8000001_c0_s3_3;
wire [0:0] memory_commands_blk8000001_c1_s3_bank20_en = (blk8000001_r0_live && blk8000001_commit[1]);
wire [11:0] memory_commands_blk8000001_c1_s3_bank20_addr = lreg_b8000001_c0_s3_3;
wire [0:0] memory_commands_blk8000001_c2_s0_bank0_en = (blk8000001_r0_live && blk8000001_commit[2]);
wire [11:0] memory_commands_blk8000001_c2_s0_bank0_addr = lreg_b8000001_c0_s5_5;
wire [0:0] memory_commands_blk8000001_c2_s1_bank20_en = (blk8000001_r0_live && blk8000001_commit[2]);
wire [11:0] memory_commands_blk8000001_c2_s1_bank20_addr = lreg_b8000001_c0_s5_5;
wire [0:0] memory_commands_blk8000001_c2_s2_bank0_en = (blk8000001_r0_live && blk8000001_commit[2]);
wire [11:0] memory_commands_blk8000001_c2_s2_bank0_addr = lreg_b8000001_c0_s7_7;
wire [0:0] memory_commands_blk8000001_c2_s3_bank20_en = (blk8000001_r0_live && blk8000001_commit[2]);
wire [11:0] memory_commands_blk8000001_c2_s3_bank20_addr = lreg_b8000001_c0_s7_7;
wire [0:0] memory_commands_blk8000002_c0_s1_bank0_en = (blk8000002_r0_live && blk8000002_commit[0]);
wire [11:0] memory_commands_blk8000002_c0_s1_bank0_addr = (13'sd3276 & 12'hfff);
wire [0:0] memory_commands_blk8000002_c0_s2_bank20_en = (blk8000002_r0_live && blk8000002_commit[0]);
wire [11:0] memory_commands_blk8000002_c0_s2_bank20_addr = (13'sd3276 & 12'hfff);
wire [0:0] memory_commands_blk8000004_c0_s4_bank0_en = (blk8000004_r0_live && blk8000004_commit[0]);
wire [0:0] memory_commands_blk8000004_c0_s5_bank20_en = (blk8000004_r0_live && blk8000004_commit[0]);
wire [11:0] memory_commands_bank0_p0_address_0_value = (blk8000001_r0_c1_active ? memory_commands_blk8000001_c1_s0_bank0_addr : memory_commands_blk8000001_c2_s0_bank0_addr);
wire [0:0] memory_commands_bank0_p0_address_0_valid = (blk8000001_r0_c1_active | blk8000001_r0_c2_active);
wire [11:0] memory_commands_bank0_p0_address_1_value = (blk8000002_r0_live ? memory_commands_blk8000002_c0_s1_bank0_addr : direct_out_b8000004_c0_s3_use_e0_exclude_c0_s3);
wire [11:0] memory_commands_bank0_p0_address_2_value = (memory_commands_bank0_p0_address_0_valid ? memory_commands_bank0_p0_address_0_value : memory_commands_bank0_p0_address_1_value);
wire [15:0] memory_commands_bank0_p0_data_0_value = (blk8000001_r0_c1_active ? mem_store_b8000001_c1_s0_wdata : mem_store_b8000001_c2_s0_wdata);
wire [0:0] memory_commands_bank0_p0_data_0_valid = (blk8000001_r0_c1_active | blk8000001_r0_c2_active);
wire [15:0] memory_commands_bank0_p0_data_1_value = (memory_commands_bank0_p0_data_0_valid ? memory_commands_bank0_p0_data_0_value : mem_store_b8000002_c0_s1_wdata);
wire [0:0] memory_commands_bank0_p0_en = (((memory_commands_blk8000001_c1_s0_bank0_en | memory_commands_blk8000001_c2_s0_bank0_en) | memory_commands_blk8000002_c0_s1_bank0_en) | memory_commands_blk8000004_c0_s4_bank0_en);
wire [0:0] memory_commands_bank0_p0_we = ((memory_commands_blk8000001_c1_s0_bank0_en | memory_commands_blk8000001_c2_s0_bank0_en) | memory_commands_blk8000002_c0_s1_bank0_en);
wire [11:0] memory_commands_bank0_p1_address_0_value = (blk8000001_r0_c1_active ? memory_commands_blk8000001_c1_s2_bank0_addr : memory_commands_blk8000001_c2_s2_bank0_addr);
wire [15:0] memory_commands_bank0_p1_data_0_value = (blk8000001_r0_c1_active ? mem_store_b8000001_c1_s2_wdata : mem_store_b8000001_c2_s2_wdata);
wire [0:0] memory_commands_bank0_p1_en = (memory_commands_blk8000001_c1_s2_bank0_en | memory_commands_blk8000001_c2_s2_bank0_en);
wire [11:0] memory_commands_bank20_p0_address_0_value = (blk8000001_r0_c1_active ? memory_commands_blk8000001_c1_s1_bank20_addr : memory_commands_blk8000001_c2_s1_bank20_addr);
wire [0:0] memory_commands_bank20_p0_address_0_valid = (blk8000001_r0_c1_active | blk8000001_r0_c2_active);
wire [11:0] memory_commands_bank20_p0_address_1_value = (blk8000002_r0_live ? memory_commands_blk8000002_c0_s2_bank20_addr : direct_out_b8000004_c0_s3_use_e0_exclude_c0_s3);
wire [11:0] memory_commands_bank20_p0_address_2_value = (memory_commands_bank20_p0_address_0_valid ? memory_commands_bank20_p0_address_0_value : memory_commands_bank20_p0_address_1_value);
wire [15:0] memory_commands_bank20_p0_data_0_value = (blk8000001_r0_c1_active ? mem_store_b8000001_c1_s1_wdata : mem_store_b8000001_c2_s1_wdata);
wire [0:0] memory_commands_bank20_p0_data_0_valid = (blk8000001_r0_c1_active | blk8000001_r0_c2_active);
wire [15:0] memory_commands_bank20_p0_data_1_value = (memory_commands_bank20_p0_data_0_valid ? memory_commands_bank20_p0_data_0_value : mem_store_b8000002_c0_s2_wdata);
wire [0:0] memory_commands_bank20_p0_en = (((memory_commands_blk8000001_c1_s1_bank20_en | memory_commands_blk8000001_c2_s1_bank20_en) | memory_commands_blk8000002_c0_s2_bank20_en) | memory_commands_blk8000004_c0_s5_bank20_en);
wire [0:0] memory_commands_bank20_p0_we = ((memory_commands_blk8000001_c1_s1_bank20_en | memory_commands_blk8000001_c2_s1_bank20_en) | memory_commands_blk8000002_c0_s2_bank20_en);
wire [11:0] memory_commands_bank20_p1_address_0_value = (blk8000001_r0_c1_active ? memory_commands_blk8000001_c1_s3_bank20_addr : memory_commands_blk8000001_c2_s3_bank20_addr);
wire [15:0] memory_commands_bank20_p1_data_0_value = (blk8000001_r0_c1_active ? mem_store_b8000001_c1_s3_wdata : mem_store_b8000001_c2_s3_wdata);
wire [0:0] memory_commands_bank20_p1_en = (memory_commands_blk8000001_c1_s3_bank20_en | memory_commands_blk8000001_c2_s3_bank20_en);
assign bank_0_p0_en = memory_commands_bank0_p0_en;
assign bank_0_p0_we = memory_commands_bank0_p0_we;
assign bank_0_p0_addr = memory_commands_bank0_p0_address_2_value;
assign bank_0_p0_wdata = memory_commands_bank0_p0_data_1_value;
assign bank_0_p1_en = memory_commands_bank0_p1_en;
assign bank_0_p1_we = memory_commands_bank0_p1_en;
assign bank_0_p1_addr = memory_commands_bank0_p1_address_0_value;
assign bank_0_p1_wdata = memory_commands_bank0_p1_data_0_value;
assign bank_20_p0_en = memory_commands_bank20_p0_en;
assign bank_20_p0_we = memory_commands_bank20_p0_we;
assign bank_20_p0_addr = memory_commands_bank20_p0_address_2_value;
assign bank_20_p0_wdata = memory_commands_bank20_p0_data_1_value;
assign bank_20_p1_en = memory_commands_bank20_p1_en;
assign bank_20_p1_we = memory_commands_bank20_p1_en;
assign bank_20_p1_addr = memory_commands_bank20_p1_address_0_value;
assign bank_20_p1_wdata = memory_commands_bank20_p1_data_0_value;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && ((((((blk8000004_r0_live) && (blk8000004_commit[0])) && ((((direct_out_b8000004_c0_s3_use_e0_exclude_c0_s3) & 12'hfff) !== bank_0_p0_addr) || ((1'b0) !== bank_0_p0_we) || ((1'b0) && (((16'sd0) !== bank_0_p0_wdata))))) | ((memory_commands_blk8000001_c1_s0_bank0_en) && (((memory_commands_blk8000001_c1_s0_bank0_addr) !== bank_0_p0_addr) || ((1'b1) !== bank_0_p0_we) || ((1'b1) && (((mem_store_b8000001_c1_s0_wdata) !== bank_0_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk8000001_c2_s0_bank0_en) && (((memory_commands_blk8000001_c2_s0_bank0_addr) !== bank_0_p0_addr) || ((1'b1) !== bank_0_p0_we) || ((1'b1) && (((mem_store_b8000001_c2_s0_wdata) !== bank_0_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk8000002_c0_s1_bank0_en) && (((memory_commands_blk8000002_c0_s1_bank0_addr) !== bank_0_p0_addr) || ((1'b1) !== bank_0_p0_we) || ((1'b1) && (((mem_store_b8000002_c0_s1_wdata) !== bank_0_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 0 port 0 received conflicting scheduled commands");
    if (rst_n && (((memory_commands_blk8000001_c1_s2_bank0_en) && (((memory_commands_blk8000001_c1_s2_bank0_addr) !== bank_0_p1_addr) || ((1'b1) !== bank_0_p1_we) || ((1'b1) && (((mem_store_b8000001_c1_s2_wdata) !== bank_0_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk8000001_c2_s2_bank0_en) && (((memory_commands_blk8000001_c2_s2_bank0_addr) !== bank_0_p1_addr) || ((1'b1) !== bank_0_p1_we) || ((1'b1) && (((mem_store_b8000001_c2_s2_wdata) !== bank_0_p1_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 0 port 1 received conflicting scheduled commands");
    if (rst_n && ((((((blk8000004_r0_live) && (blk8000004_commit[0])) && ((((direct_out_b8000004_c0_s3_use_e0_exclude_c0_s3) & 12'hfff) !== bank_20_p0_addr) || ((1'b0) !== bank_20_p0_we) || ((1'b0) && (((16'sd0) !== bank_20_p0_wdata))))) | ((memory_commands_blk8000001_c1_s1_bank20_en) && (((memory_commands_blk8000001_c1_s1_bank20_addr) !== bank_20_p0_addr) || ((1'b1) !== bank_20_p0_we) || ((1'b1) && (((mem_store_b8000001_c1_s1_wdata) !== bank_20_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk8000001_c2_s1_bank20_en) && (((memory_commands_blk8000001_c2_s1_bank20_addr) !== bank_20_p0_addr) || ((1'b1) !== bank_20_p0_we) || ((1'b1) && (((mem_store_b8000001_c2_s1_wdata) !== bank_20_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk8000002_c0_s2_bank20_en) && (((memory_commands_blk8000002_c0_s2_bank20_addr) !== bank_20_p0_addr) || ((1'b1) !== bank_20_p0_we) || ((1'b1) && (((mem_store_b8000002_c0_s2_wdata) !== bank_20_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 20 port 0 received conflicting scheduled commands");
    if (rst_n && (((memory_commands_blk8000001_c1_s3_bank20_en) && (((memory_commands_blk8000001_c1_s3_bank20_addr) !== bank_20_p1_addr) || ((1'b1) !== bank_20_p1_we) || ((1'b1) && (((mem_store_b8000001_c1_s3_wdata) !== bank_20_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk8000001_c2_s3_bank20_en) && (((memory_commands_blk8000001_c2_s3_bank20_addr) !== bank_20_p1_addr) || ((1'b1) !== bank_20_p1_we) || ((1'b1) && (((mem_store_b8000001_c2_s3_wdata) !== bank_20_p1_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 20 port 1 received conflicting scheduled commands");
end
`endif
`endif

// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk8000001_r0_live && blk8000001_commit[0]);

// Local completion-value write enables

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk8000000_r0_live) begin
        end
        if (blk8000001_r0_live) begin
        end
        if (blk8000002_r0_live) begin
        end
        if (blk8000003_r0_live) begin
        end
        if (blk8000004_r0_live) begin
        end
        if (blk8000000_r0_c1_commit) begin
        end
        if (blk8000001_r0_take_0) begin
        end
        if (blk8000001_r0_take_1) begin
        end
        if (blk8000002_r0_live) begin
        end
        if (blk8000003_r0_live) begin
        end
        if (blk8000004_r0_take_0) begin
        end
    end
    if (arch_r4096_c0_we) arch_r4096 <= direct_out_b8000001_c0_s0_use_e0_exclude_c0_s0;
    if (stream_capture_b0_c0_p0_write) arch_r4105 <= blk8000000_write_1_0_4105_data;
    if (stream_capture_b0_c0_p0_write) arch_r4106 <= blk8000000_write_1_0_4106_data;
    if (stream_capture_b0_c0_p0_write) arch_r4107 <= blk8000000_write_1_0_4107_data;
    if (stream_capture_b1_c0_p1_write) arch_r4108 <= blk8000001_write_1_0_4108_data;
    if (stream_capture_b1_c0_p1_write) arch_r4109 <= blk8000001_write_1_0_4109_data;
    if (stream_capture_b1_c0_p1_write) arch_r4110 <= blk8000001_write_1_0_4110_data;
    if (stream_capture_b1_c0_p1_write) arch_r4111 <= blk8000001_write_1_0_4111_data;
    if (stream_capture_b1_c0_p1_write) arch_r4112 <= blk8000001_write_1_0_4112_data;
    if (stream_capture_b1_c0_p1_write) arch_r4113 <= blk8000001_write_1_0_4113_data;
    if (stream_capture_b1_c0_p1_write) arch_r4114 <= blk8000001_write_1_0_4114_data;
    if (stream_capture_b1_c0_p1_write) arch_r4115 <= blk8000001_write_1_0_4115_data;
end

always @(posedge clk) begin
    if (capture_b1_c0_s2_enable_source_issue) lreg_b8000001_c0_s2_2 <= direct_out_b8000001_c0_s2_use_e0_exclude_c0_s2;
    if (capture_b1_c0_s3_enable_source_issue) lreg_b8000001_c0_s3_3 <= direct_out_b8000001_c0_s3_use_e0_exclude_c0_s3;
    if (capture_b1_c0_s5_enable_source_issue) lreg_b8000001_c0_s5_5 <= direct_out_b8000001_c0_s5_use_e0_exclude_c0_s5;
    if (capture_b1_c0_s7_enable_source_issue) lreg_b8000001_c0_s7_7 <= direct_out_b8000001_c0_s7_use_e0_exclude_c0_s7;
end

endmodule
