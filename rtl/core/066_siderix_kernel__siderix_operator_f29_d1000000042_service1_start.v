// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f29_d1000000042_service1_start (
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
    output [23:0] stream_pin_endpoint1_field0,
    output [23:0] stream_pin_endpoint1_field1,
    output [23:0] stream_pin_endpoint1_field2,
    output [23:0] stream_pin_endpoint1_field3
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
    string siderix_stream_events;
    string siderix_stream_groups;
    `endif
    // M14 kernel interface contract:
//   param `events` (in, stream [72b, 3 field(s), 9B storage], axis, data=72b) → stream `events`
//   param `groups` (out, stream [96b, 4 field(s), 12B storage], axis, data=96b) → stream `groups`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk25000002_admission_first_q = 1'd1;
reg blk25000002_token_first_s0 = 1'd0;
reg blk25000002_token_first_s1 = 1'd0;
reg blk25000002_token_last_token_s0 = 1'd0;
reg blk25000002_token_last_token_s1 = 1'd0;
reg blk25000002_r0_pending_q = 1'd1;
reg blk25000003_admission_first_q = 1'd1;
reg blk25000003_token_first_s0 = 1'd0;
reg blk25000003_token_first_s1 = 1'd0;
reg blk25000003_token_last_token_s0 = 1'd0;
reg blk25000003_token_last_token_s1 = 1'd0;
reg blk25000003_r0_pending_q = 1'd1;
reg scalar_egress_pending_q = 1'd0;
reg blk25000000_r0_token_q = 1'd0;
reg blk25000001_r0_token_q = 1'd0;
reg blk25000002_r0_token_q = 1'd0;
reg [1:0] blk25000002_valid_q = 2'd0;
reg blk25000002_phase_q = 1'd0;
reg blk25000003_r0_token_q = 1'd0;
reg [1:0] blk25000003_valid_q = 2'd0;
reg [31:0] blk25000003_admission_index_q = 32'd0;
reg blk25000003_admission_started_q = 1'd0;
reg blk25000004_r0_token_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b2_c0_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_reserved_b3_p1 = 1'd0;
reg scalar_stage_r0 = 1'd0;
reg [12:0] pipeline_b2_v4099_g0_q = 13'd0;
reg [16:0] pipeline_b2_v4100_g0_q = 17'd0;
reg [16:0] pipeline_b2_v4101_g0_q = 17'd0;
reg [16:0] pipeline_b2_v4102_g0_q = 17'd0;
reg [16:0] pipeline_b2_v4104_g0_q = 17'd0;
reg [14:0] pipeline_b3_v4107_g0_q = 15'd0;
reg [16:0] pipeline_b2_v4114_g0_q = 17'd0;
reg [16:0] pipeline_b2_v4115_g0_q = 17'd0;
wire scalar_entry_available = (!(((((blk25000000_r0_token_q | blk25000001_r0_token_q) | blk25000002_r0_token_q) | blk25000003_r0_token_q) | blk25000004_r0_token_q) | scalar_egress_pending_q));
wire blk25000000_r0_live;
wire blk25000000_r0_c0_active = (blk25000000_r0_live & (!scalar_stage_r0));
wire blk25000000_r0_c1_active = (blk25000000_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk25000000_r0_c0_commit;
wire blk25000001_r0_live = blk25000001_r0_token_q;
wire [2:0] pipeline_b2_v4115_g0_read_e1_w3s = pipeline_b2_v4115_g0_q;
wire [3:0] direct_out_b25000002_c1_s0_use_e1_exclude_c1_s0 = ({{1{(($signed(pipeline_b2_v4115_g0_read_e1_w3s) < 3'sd0) ? 1'b1 : 1'b0)}}, pipeline_b2_v4115_g0_read_e1_w3s} & 4'd4);
wire blk25000002_c1_branch_use_e1 = (!(|{{28{(($signed(direct_out_b25000002_c1_s0_use_e1_exclude_c1_s0) < 4'sd0) ? 1'b1 : 1'b0)}}, direct_out_b25000002_c1_s0_use_e1_exclude_c1_s0}));
wire blk25000002_decision_last_active;
wire blk25000002_admission_first = blk25000002_admission_first_q;
wire blk25000002_token_last_token_s0_value = (blk25000002_token_last_token_s0 | blk25000002_decision_last_active);
wire blk25000002_r0_admit;
wire blk25000002_r0_live = blk25000002_r0_token_q;
wire blk25000002_r0_c1_active = (blk25000002_r0_live & (($unsigned(blk25000002_phase_q) == $unsigned(1'd1)) & (((blk25000002_valid_q >> 1'd0) & 1'b1) != 1'b0)));
wire blk25000002_r0_c2_active = (blk25000002_r0_live & ((!blk25000002_phase_q) & (((blk25000002_valid_q >> 1'd0) & 1'b1) != 1'b0)));
wire blk25000002_r0_c0_selected = (blk25000002_r0_admit & blk25000002_r0_live);
wire blk25000002_r0_c1_selected = (blk25000002_r0_c1_active & blk25000002_r0_live);
wire blk25000002_r0_c2_selected = (blk25000002_r0_c2_active & blk25000002_r0_live);
wire [2:0] blk25000002_commit = {blk25000002_r0_c2_selected, blk25000002_r0_c1_selected, blk25000002_r0_c0_selected};
wire [1:0] pipeline_b2_v4102_g0_read_e0_w2s;
wire [2:0] direct_out_b25000002_c0_s0_use_e0_exclude_c0_s0 = ({{1{(($signed(pipeline_b2_v4102_g0_read_e0_w2s) < 2'sd0) ? 1'b1 : 1'b0)}}, pipeline_b2_v4102_g0_read_e0_w2s} & 3'd2);
wire direct_out_b25000002_c0_s1_use_e0_exclude_c0_s1 = (!(|{{29{(($signed(direct_out_b25000002_c0_s0_use_e0_exclude_c0_s0) < 3'sd0) ? 1'b1 : 1'b0)}}, direct_out_b25000002_c0_s0_use_e0_exclude_c0_s0}));
wire [11:0] pipeline_b2_v4099_g0_read_e0_w12u = (blk25000002_admission_first ? 12'd0 : pipeline_b2_v4099_g0_q);
wire [11:0] direct_out_b25000002_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b25000002_c0_s1_use_e0_exclude_c0_s1 ? pipeline_b2_v4099_g0_read_e0_w12u : 12'd0);
wire [12:0] direct_out_b25000002_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, direct_out_b25000002_c0_s2_use_e0_exclude_c0_s2} << 1);
wire [12:0] direct_out_b25000002_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b25000002_c0_s3_use_e0_exclude_c0_s3 | 13'd1);
wire [16:0] pipeline_b2_v4100_g0_read_e0_w17s;
wire [31:0] store_b2_c0_s5_payload_use_e0 = {{{15{(($signed(pipeline_b2_v4100_g0_read_e0_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b2_v4100_g0_read_e0_w17s}};
wire [16:0] pipeline_b2_v4101_g0_read_e0_w17s;
wire [31:0] store_b2_c0_s6_payload_use_e0 = {{{15{(($signed(pipeline_b2_v4101_g0_read_e0_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b2_v4101_g0_read_e0_w17s}};
wire [12:0] direct_out_b25000002_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b25000002_c0_s2_use_e0_exclude_c0_s2} + 13'd1);
wire [1:0] blk25000002_valid_next_use_e1 = ((!blk25000002_phase_q) ? (((blk25000002_valid_q & (2'd3 ^ {{1{1'b0}}, blk25000002_r0_c2_selected})) << 1) | {{1{1'b0}}, blk25000002_r0_admit}) : (blk25000002_valid_q & (2'd3 ^ {{1{1'b0}}, blk25000002_r0_c2_selected})));
wire blk25000002_phase_next_use_e1 = ((((blk25000002_r0_c2_selected & blk25000002_token_last_token_s0_value) | (!blk25000002_r0_live)) & (!(|blk25000002_valid_next_use_e1))) ? 1'd0 : (($unsigned(blk25000002_phase_q) == $unsigned(1'd1)) ? 1'd0 : (blk25000002_phase_q + 1'd1)));
wire [16:0] pipeline_b2_v4104_g0_read_e1_w17s = pipeline_b2_v4104_g0_q;
wire [16:0] pipeline_b2_v4114_g0_read_e1_w17s = pipeline_b2_v4114_g0_q;
wire [16:0] pipeline_b2_v4115_g0_read_e1_w17s = pipeline_b2_v4115_g0_q;
wire [31:0] blk25000003_admission_next_use_e0 = ((blk25000003_admission_started_q ? blk25000003_admission_index_q : 32'd0) + 32'd16);
wire blk25000003_admission_last_use_e0 = (!($signed(blk25000003_admission_next_use_e0) < $signed(32'd32768)));
wire blk25000003_admission_first = blk25000003_admission_first_q;
wire blk25000003_r0_preparation;
wire blk25000003_r0_admit;
wire blk25000003_r0_drain_last = blk25000003_token_last_token_s0;
wire blk25000003_r0_live = blk25000003_r0_token_q;
wire blk25000003_r0_c1_active = (blk25000003_r0_live & (((blk25000003_valid_q >> 1'd0) & 1'b1) != 1'b0));
wire blk25000003_r0_c2_active = (blk25000003_r0_live & (((blk25000003_valid_q >> 1'd1) & 1'b1) != 1'b0));
wire blk25000003_r0_c0_selected = (blk25000003_r0_admit & blk25000003_r0_live);
wire blk25000003_r0_c1_selected = (blk25000003_r0_c1_active & blk25000003_r0_live);
wire blk25000003_r0_c2_selected = (blk25000003_r0_c2_active & blk25000003_r0_live);
wire [2:0] blk25000003_commit = {blk25000003_r0_c2_selected, blk25000003_r0_c1_selected, blk25000003_r0_c0_selected};
wire [14:0] pipeline_b3_v4107_g0_read_e0_w15u = (blk25000003_admission_first ? 15'd0 : pipeline_b3_v4107_g0_q);
wire [15:0] direct_out_b25000003_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, pipeline_b3_v4107_g0_read_e0_w15u} + 16'd16);
wire [12:0] direct_out_b25000003_c0_s1_use_e0_exclude_c0_s1 = ({{1{1'b0}}, pipeline_b3_v4107_g0_read_e0_w15u} >> 2);
wire [14:0] direct_out_b25000003_c0_s3_use_e0_exclude_c0_s3 = (pipeline_b3_v4107_g0_read_e0_w15u + 15'd4);
wire [12:0] direct_out_b25000003_c0_s4_use_e0_exclude_c0_s4 = ({{1{1'b0}}, direct_out_b25000003_c0_s3_use_e0_exclude_c0_s3} >> 2);
wire [14:0] direct_out_b25000003_c0_s6_use_e0_exclude_c0_s6 = (pipeline_b3_v4107_g0_read_e0_w15u + 15'd8);
wire [12:0] direct_out_b25000003_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, direct_out_b25000003_c0_s6_use_e0_exclude_c0_s6} >> 2);
wire [14:0] direct_out_b25000003_c0_s9_use_e0_exclude_c0_s9 = (pipeline_b3_v4107_g0_read_e0_w15u + 15'd12);
wire [12:0] direct_out_b25000003_c0_s10_use_e0_exclude_c0_s10 = ({{1{1'b0}}, direct_out_b25000003_c0_s9_use_e0_exclude_c0_s9} >> 2);
wire [31:0] direct_out_b25000003_c1_s0_use_e1_exclude_c1_s0;
wire [16:0] direct_out_b25000003_c1_s1_use_e1_exclude_c1_s1 = $unsigned($signed(direct_out_b25000003_c1_s0_use_e1_exclude_c1_s0) >>> 15);
wire [31:0] direct_out_b25000003_c1_s2_use_e1_exclude_c1_s2;
wire [16:0] direct_out_b25000003_c1_s3_use_e1_exclude_c1_s3 = $unsigned($signed(direct_out_b25000003_c1_s2_use_e1_exclude_c1_s2) >>> 15);
wire [31:0] direct_out_b25000003_c1_s4_use_e1_exclude_c1_s4;
wire [16:0] direct_out_b25000003_c1_s5_use_e1_exclude_c1_s5 = $unsigned($signed(direct_out_b25000003_c1_s4_use_e1_exclude_c1_s4) >>> 15);
wire [31:0] direct_out_b25000003_c1_s6_use_e1_exclude_c1_s6;
wire [16:0] direct_out_b25000003_c1_s7_use_e1_exclude_c1_s7 = $unsigned($signed(direct_out_b25000003_c1_s6_use_e1_exclude_c1_s6) >>> 15);
wire [1:0] blk25000003_valid_next_use_e0 = (((blk25000003_valid_q & (2'd3 ^ {{1{1'b0}}, blk25000003_r0_c1_selected})) << 1) | {{1{1'b0}}, blk25000003_r0_admit});
wire [14:0] pipeline_b3_v4107_g0_data = direct_out_b25000003_c0_s0_use_e0_exclude_c0_s0[14:0];
wire blk25000004_r0_live = blk25000004_r0_token_q;
wire blk25000002_r0_take_0 = (blk25000002_r0_c2_selected & blk25000002_token_last_token_s0_value);
wire blk25000003_r0_take_0 = (blk25000003_r0_c1_selected & blk25000003_r0_drain_last);
wire service_reissue = (control_pin_launch_level & scalar_entry_available);
wire blk25000002_r0_reset = (blk25000000_r0_c1_active | blk25000002_r0_take_0);
wire blk25000002_r0_live_next = (blk25000000_r0_c1_active | (blk25000002_r0_token_q & (!blk25000002_r0_take_0)));
wire blk25000003_r0_reset = (blk25000001_r0_live | blk25000003_r0_take_0);
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_write = ((blk25000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b2_c0_p0_take_r0;
wire stream_capture_b2_c0_p0_admission_ready_r0 = (stream_capture_b2_c0_p0_full_r0 | stream_capture_b2_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire [23:0] stream_payload_b3_c1_p1_r0_f0;
wire [23:0] stream_payload_b3_c1_p1_r0_f1;
wire [23:0] stream_payload_b3_c1_p1_r0_f2;
wire [23:0] stream_payload_b3_c1_p1_r0_f3;
wire endpoint1_reserved = stream_reserved_b3_p1;
wire [16:0] blk25000000_write_1_0_4096_data = stream_pin_endpoint0_ingress0[16:0];
wire [16:0] blk25000000_write_1_0_4112_data = stream_pin_endpoint0_ingress1[16:0];
wire [16:0] blk25000000_write_1_0_4113_data = stream_pin_endpoint0_ingress2[16:0];
wire [16:0] blk25000002_write_1_0_4104_data = stream_pin_endpoint0_ingress0[16:0];
wire [16:0] blk25000002_write_1_0_4114_data = stream_pin_endpoint0_ingress1[16:0];
wire [16:0] blk25000002_write_1_0_4115_data = stream_pin_endpoint0_ingress2[16:0];
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_0_a_drive = (blk25000003_r0_live ? direct_out_b25000003_c1_s1_use_e1_exclude_c1_s1 : 17'd0);
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_1_a_drive = (blk25000003_r0_live ? direct_out_b25000003_c1_s3_use_e1_exclude_c1_s3 : 17'd0);
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_2_a_drive = (blk25000003_r0_live ? direct_out_b25000003_c1_s5_use_e1_exclude_c1_s5 : 17'd0);
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_3_a_drive = (blk25000003_r0_live ? direct_out_b25000003_c1_s7_use_e1_exclude_c1_s7 : 17'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [16:0] arch_r4096;
initial arch_r4096 = 0;
reg [16:0] arch_r4112;
initial arch_r4112 = 0;
reg [16:0] arch_r4113;
initial arch_r4113 = 0;

// FU c0.int_addsub__w17__s17__s17__VLUT17[0]
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w17__s17__s17__VLUT17_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk25000003_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_a_drive),
    .b(17'd0),
    .y(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y)
);

// FU c0.int_addsub__w17__s17__s17__VLUT17[1]
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w17__s17__s17__VLUT17_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk25000003_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w17__s17__s17__VLUT17_1_a_drive),
    .b(17'd0),
    .y(fu_c0_int_addsub__w17__s17__s17__VLUT17_1_y)
);

// FU c0.int_addsub__w17__s17__s17__VLUT17[2]
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_2_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w17__s17__s17__VLUT17_2 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk25000003_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w17__s17__s17__VLUT17_2_a_drive),
    .b(17'd0),
    .y(fu_c0_int_addsub__w17__s17__s17__VLUT17_2_y)
);

// FU c0.int_addsub__w17__s17__s17__VLUT17[3]
wire [16:0] fu_c0_int_addsub__w17__s17__s17__VLUT17_3_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(17),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w17__s17__s17__VLUT17_3 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk25000003_r0_live),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w17__s17__s17__VLUT17_3_a_drive),
    .b(17'd0),
    .y(fu_c0_int_addsub__w17__s17__s17__VLUT17_3_y)
);

wire [16:0] rescaled_b25000003_c1_s8 = $unsigned($signed(fu_c0_int_addsub__w17__s17__s17__VLUT17_0_y));
wire [16:0] rescaled_b25000003_c1_s9 = $unsigned($signed(fu_c0_int_addsub__w17__s17__s17__VLUT17_1_y));
wire [16:0] rescaled_b25000003_c1_s10 = $unsigned($signed(fu_c0_int_addsub__w17__s17__s17__VLUT17_2_y));
wire [16:0] rescaled_b25000003_c1_s11 = $unsigned($signed(fu_c0_int_addsub__w17__s17__s17__VLUT17_3_y));
// bank_16 (2048 words × 17 bits)
wire bank_16_p0_en;
wire bank_16_p0_we;
wire [10:0] bank_16_p0_addr;
wire signed [16:0] bank_16_p0_wdata;
wire signed [16:0] bank_16_p0_rdata;
wire bank_16_p1_en;
wire bank_16_p1_we;
wire [10:0] bank_16_p1_addr;
wire signed [16:0] bank_16_p1_wdata;
wire signed [16:0] bank_16_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(17), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(17), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_16 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_16_p0_en),
    .p0_we(bank_16_p0_we),
    .p0_addr(bank_16_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_16_p0_wdata[16:0]),
    .p0_rdata(bank_16_p0_rdata),
    .p1_en(bank_16_p1_en),
    .p1_we(bank_16_p1_we),
    .p1_addr(bank_16_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_16_p1_wdata[16:0]),
    .p1_rdata(bank_16_p1_rdata)
);

// bank_17 (2048 words × 17 bits)
wire bank_17_p0_en;
wire bank_17_p0_we;
wire [10:0] bank_17_p0_addr;
wire signed [16:0] bank_17_p0_wdata;
wire signed [16:0] bank_17_p0_rdata;
wire bank_17_p1_en;
wire bank_17_p1_we;
wire [10:0] bank_17_p1_addr;
wire signed [16:0] bank_17_p1_wdata;
wire signed [16:0] bank_17_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(17), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(17), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_17 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_17_p0_en),
    .p0_we(bank_17_p0_we),
    .p0_addr(bank_17_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_17_p0_wdata[16:0]),
    .p0_rdata(bank_17_p0_rdata),
    .p1_en(bank_17_p1_en),
    .p1_we(bank_17_p1_we),
    .p1_addr(bank_17_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_17_p1_wdata[16:0]),
    .p1_rdata(bank_17_p1_rdata)
);

// bank_18 (2048 words × 17 bits)
wire bank_18_p0_en;
wire bank_18_p0_we;
wire [10:0] bank_18_p0_addr;
wire signed [16:0] bank_18_p0_wdata;
wire signed [16:0] bank_18_p0_rdata;
wire bank_18_p1_en;
wire bank_18_p1_we;
wire [10:0] bank_18_p1_addr;
wire signed [16:0] bank_18_p1_wdata;
wire signed [16:0] bank_18_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(17), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(17), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_18 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_18_p0_en),
    .p0_we(bank_18_p0_we),
    .p0_addr(bank_18_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_18_p0_wdata[16:0]),
    .p0_rdata(bank_18_p0_rdata),
    .p1_en(bank_18_p1_en),
    .p1_we(bank_18_p1_we),
    .p1_addr(bank_18_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_18_p1_wdata[16:0]),
    .p1_rdata(bank_18_p1_rdata)
);

// bank_19 (2048 words × 17 bits)
wire bank_19_p0_en;
wire bank_19_p0_we;
wire [10:0] bank_19_p0_addr;
wire signed [16:0] bank_19_p0_wdata;
wire signed [16:0] bank_19_p0_rdata;
wire bank_19_p1_en;
wire bank_19_p1_we;
wire [10:0] bank_19_p1_addr;
wire signed [16:0] bank_19_p1_wdata;
wire signed [16:0] bank_19_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(17), .ADDR_W(11), .DEPTH(2048), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(17), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_19 (
    .clk(clk),
    .reset(!rst_n),
    .p0_en(bank_19_p0_en),
    .p0_we(bank_19_p0_we),
    .p0_addr(bank_19_p0_addr[10:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_19_p0_wdata[16:0]),
    .p0_rdata(bank_19_p0_rdata),
    .p1_en(bank_19_p1_en),
    .p1_we(bank_19_p1_we),
    .p1_addr(bank_19_p1_addr[10:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_19_p1_wdata[16:0]),
    .p1_rdata(bank_19_p1_rdata)
);

wire [1:0] decode_b25000002_c0_s5_position = (direct_out_b25000002_c0_s3_use_e0_exclude_c0_s3 & 3);
wire [1:0] decode_b25000002_c0_s6_position = (direct_out_b25000002_c0_s4_use_e0_exclude_c0_s4 & 3);
// Registered-read memory load pipeline
wire signed [31:0] mem_ld_k16_p0_w32s = {{15{bank_16_p0_rdata[16]}}, bank_16_p0_rdata};
wire signed [31:0] mem_ld_k17_p0_w32s = {{15{bank_17_p0_rdata[16]}}, bank_17_p0_rdata};
wire signed [31:0] mem_ld_k18_p0_w32s = {{15{bank_18_p0_rdata[16]}}, bank_18_p0_rdata};
wire signed [31:0] mem_ld_k19_p0_w32s = {{15{bank_19_p0_rdata[16]}}, bank_19_p0_rdata};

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
assign stream_pin_endpoint1_quota = blk25000003_r0_preparation;
assign stream_pin_endpoint1_enqueue = blk25000003_r0_c1_selected;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_payload_b3_c1_p1_r0_f0;
assign stream_pin_endpoint1_field1 = stream_payload_b3_c1_p1_r0_f1;
assign stream_pin_endpoint1_field2 = stream_payload_b3_c1_p1_r0_f2;
assign stream_pin_endpoint1_field3 = stream_payload_b3_c1_p1_r0_f3;
assign blk25000000_r0_live = (blk25000000_r0_token_q | service_reissue);
assign blk25000000_r0_c0_commit = (blk25000000_r0_c0_active & stream_capture_b0_c0_p0_ready_r0);
wire blk25000000_r0_step = (blk25000000_r0_live & ((!blk25000000_r0_c0_active) | stream_capture_b0_c0_p0_ready_r0));
wire blk25000002_decision_last = (blk25000002_r0_c1_selected & (!blk25000002_c1_branch_use_e1));
assign blk25000002_decision_last_active = (blk25000002_r0_c1_active & (!blk25000002_c1_branch_use_e1));
assign blk25000002_r0_admit = (((blk25000002_r0_live & blk25000002_r0_pending_q) & (!blk25000002_phase_q)) & stream_capture_b2_c0_p0_admission_ready_r0);
wire blk25000002_r0_preparation_next = (blk25000002_r0_live_next & (blk25000002_r0_reset ? 1'd1 : ((blk25000002_r0_pending_q & (!blk25000002_r0_admit)) | (blk25000002_r0_c1_selected & blk25000002_c1_branch_use_e1))));
wire [1:0] blk25000002_valid_next_use_e0 = ((!blk25000002_phase_q) ? (((blk25000002_valid_q & (2'd3 ^ {{1{1'b0}}, blk25000002_r0_c2_selected})) << 1) | {{1{1'b0}}, blk25000002_r0_admit}) : (blk25000002_valid_q & (2'd3 ^ {{1{1'b0}}, blk25000002_r0_c2_selected})));
wire blk25000002_phase_next_use_e0 = ((((blk25000002_r0_c2_selected & blk25000002_token_last_token_s0_value) | (!blk25000002_r0_live)) & (!(|blk25000002_valid_next_use_e0))) ? 1'd0 : (($unsigned(blk25000002_phase_q) == $unsigned(1'd1)) ? 1'd0 : (blk25000002_phase_q + 1'd1)));
assign pipeline_b2_v4102_g0_read_e0_w2s = (blk25000002_admission_first ? arch_r4113 : pipeline_b2_v4102_g0_q);
assign pipeline_b2_v4100_g0_read_e0_w17s = (blk25000002_admission_first ? arch_r4096 : pipeline_b2_v4100_g0_q);
assign pipeline_b2_v4101_g0_read_e0_w17s = (blk25000002_admission_first ? arch_r4112 : pipeline_b2_v4101_g0_q);
wire blk25000003_admission_last_token = (blk25000003_r0_admit & blk25000003_admission_last_use_e0);
assign blk25000003_r0_preparation = (blk25000003_r0_live & blk25000003_r0_pending_q);
assign blk25000003_r0_admit = ((blk25000003_r0_live & blk25000003_r0_pending_q) & stream_pin_endpoint1_available);
assign direct_out_b25000003_c1_s0_use_e1_exclude_c1_s0 = ({{15{mem_ld_k16_p0_w32s[16]}}, mem_ld_k16_p0_w32s[16:0]} << 15);
assign direct_out_b25000003_c1_s2_use_e1_exclude_c1_s2 = ({{15{mem_ld_k17_p0_w32s[16]}}, mem_ld_k17_p0_w32s[16:0]} << 15);
assign direct_out_b25000003_c1_s4_use_e1_exclude_c1_s4 = ({{15{mem_ld_k18_p0_w32s[16]}}, mem_ld_k18_p0_w32s[16:0]} << 15);
assign direct_out_b25000003_c1_s6_use_e1_exclude_c1_s6 = ({{15{mem_ld_k19_p0_w32s[16]}}, mem_ld_k19_p0_w32s[16:0]} << 15);
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_capture_b2_c0_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(1'd1)));
wire input_capture_p0_next_owner = (((!((endpoint0_ready & (!endpoint0_handshake)) | ((blk25000000_r0_c0_active & (!((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk25000000_r0_c0_commit)))) & (!blk25000000_r0_c0_commit)))) & ((blk25000002_r0_preparation_next & (!blk25000002_phase_next_use_e0)) & (!((stream_capture_b2_c0_p0_full_r0 | stream_capture_b2_c0_p0_take_r0) & (!blk25000002_r0_admit))))) ? 1'd1 : (((!(endpoint0_ready & (!endpoint0_handshake))) & ((blk25000000_r0_c0_active & (!((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk25000000_r0_c0_commit)))) & (!blk25000000_r0_c0_commit))) ? 1'd0 : input_capture_p0_owner_q));
assign stream_payload_b3_c1_p1_r0_f0 = {{7{rescaled_b25000003_c1_s8[16]}}, rescaled_b25000003_c1_s8};
assign stream_payload_b3_c1_p1_r0_f1 = {{7{rescaled_b25000003_c1_s9[16]}}, rescaled_b25000003_c1_s9};
assign stream_payload_b3_c1_p1_r0_f2 = {{7{rescaled_b25000003_c1_s10[16]}}, rescaled_b25000003_c1_s10};
assign stream_payload_b3_c1_p1_r0_f3 = {{7{rescaled_b25000003_c1_s11[16]}}, rescaled_b25000003_c1_s11};
always @(posedge clk) begin
    if (!rst_n) blk25000002_admission_first_q <= 1'd1;
    else blk25000002_admission_first_q <= (blk25000002_decision_last | (blk25000002_r0_admit ? 1'd0 : blk25000002_admission_first_q));
    if (!rst_n) blk25000002_token_first_s0 <= 1'd0;
    else blk25000002_token_first_s0 <= ((!blk25000002_phase_q) ? blk25000002_admission_first : blk25000002_token_first_s0);
    if (!rst_n) blk25000002_token_first_s1 <= 1'd0;
    else blk25000002_token_first_s1 <= ((!blk25000002_phase_q) ? blk25000002_token_first_s0 : blk25000002_token_first_s1);
    if (!rst_n) blk25000002_token_last_token_s0 <= 1'd0;
    else blk25000002_token_last_token_s0 <= (blk25000002_decision_last | ((!blk25000002_phase_q) ? 1'd0 : blk25000002_token_last_token_s0));
    if (!rst_n) blk25000002_token_last_token_s1 <= 1'd0;
    else blk25000002_token_last_token_s1 <= ((!blk25000002_phase_q) ? blk25000002_token_last_token_s0_value : blk25000002_token_last_token_s1);
    if (!rst_n) blk25000002_r0_pending_q <= 1'd1;
    else blk25000002_r0_pending_q <= (blk25000002_r0_reset ? 1'd1 : ((blk25000002_r0_pending_q & (!blk25000002_r0_admit)) | (blk25000002_r0_c1_selected & blk25000002_c1_branch_use_e1)));
    if (!rst_n) blk25000003_admission_first_q <= 1'd1;
    else blk25000003_admission_first_q <= (blk25000003_r0_admit ? blk25000003_admission_last_token : blk25000003_admission_first_q);
    if (!rst_n) blk25000003_token_first_s0 <= 1'd0;
    else blk25000003_token_first_s0 <= blk25000003_admission_first;
    if (!rst_n) blk25000003_token_first_s1 <= 1'd0;
    else blk25000003_token_first_s1 <= blk25000003_token_first_s0;
    if (!rst_n) blk25000003_token_last_token_s0 <= 1'd0;
    else blk25000003_token_last_token_s0 <= blk25000003_admission_last_token;
    if (!rst_n) blk25000003_token_last_token_s1 <= 1'd0;
    else blk25000003_token_last_token_s1 <= blk25000003_token_last_token_s0;
    if (!rst_n) blk25000003_r0_pending_q <= 1'd1;
    else blk25000003_r0_pending_q <= (blk25000003_r0_reset ? 1'd1 : (blk25000003_r0_pending_q & (!(blk25000003_r0_admit & blk25000003_admission_last_use_e0))));
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk25000004_r0_live) & (!(scalar_egress_pending_q & stream_pin_endpoint1_drained)));
    if (!rst_n) blk25000000_r0_token_q <= 1'd0;
    else blk25000000_r0_token_q <= ((blk25000000_r0_token_q | service_reissue) & (!blk25000000_r0_c1_active));
    if (!rst_n) blk25000001_r0_token_q <= 1'd0;
    else blk25000001_r0_token_q <= (blk25000002_r0_take_0 | (blk25000001_r0_token_q & (!blk25000001_r0_live)));
    if (!rst_n) blk25000002_r0_token_q <= 1'd0;
    else blk25000002_r0_token_q <= (blk25000000_r0_c1_active | (blk25000002_r0_token_q & (!blk25000002_r0_take_0)));
    if (!rst_n) blk25000002_valid_q <= 2'd0;
    else blk25000002_valid_q <= blk25000002_valid_next_use_e1;
    if (!rst_n) blk25000002_phase_q <= 1'd0;
    else blk25000002_phase_q <= blk25000002_phase_next_use_e1;
    if (!rst_n) blk25000003_r0_token_q <= 1'd0;
    else blk25000003_r0_token_q <= (blk25000001_r0_live | (blk25000003_r0_token_q & (!blk25000003_r0_take_0)));
    if (!rst_n) blk25000003_valid_q <= 2'd0;
    else blk25000003_valid_q <= blk25000003_valid_next_use_e0;
    if (!rst_n) blk25000003_admission_index_q <= 32'd0;
    else blk25000003_admission_index_q <= (blk25000003_r0_admit ? blk25000003_admission_next_use_e0 : blk25000003_admission_index_q);
    if (!rst_n) blk25000003_admission_started_q <= 1'd0;
    else blk25000003_admission_started_q <= (blk25000003_r0_admit ? (!blk25000003_admission_last_use_e0) : blk25000003_admission_started_q);
    if (!rst_n) blk25000004_r0_token_q <= 1'd0;
    else blk25000004_r0_token_q <= (blk25000003_r0_take_0 | (blk25000004_r0_token_q & (!blk25000004_r0_live)));
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= ((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk25000000_r0_c0_commit));
    if (!rst_n) stream_capture_b2_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b2_c0_p0_full_r0 <= ((stream_capture_b2_c0_p0_full_r0 | stream_capture_b2_c0_p0_take_r0) & (!blk25000002_r0_admit));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= (((endpoint0_ready & (!endpoint0_handshake)) | ((blk25000000_r0_c0_active & (!((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk25000000_r0_c0_commit)))) & (!blk25000000_r0_c0_commit))) | ((blk25000002_r0_preparation_next & (!blk25000002_phase_next_use_e0)) & (!((stream_capture_b2_c0_p0_full_r0 | stream_capture_b2_c0_p0_take_r0) & (!blk25000002_r0_admit)))));
    if (!rst_n) stream_reserved_b3_p1 <= 1'd0;
    else stream_reserved_b3_p1 <= ((stream_reserved_b3_p1 + blk25000003_r0_admit) - blk25000003_r0_c1_selected);
    if (!rst_n) scalar_stage_r0 <= 1'd0;
    else scalar_stage_r0 <= (blk25000000_r0_c1_active ? 1'd0 : ((blk25000000_r0_live & (blk25000000_r0_step & (!blk25000000_r0_c1_active))) ? (scalar_stage_r0 + 1'd1) : scalar_stage_r0));
    pipeline_b2_v4099_g0_q <= (blk25000002_r0_c0_selected ? direct_out_b25000002_c0_s7_use_e0_exclude_c0_s7 : pipeline_b2_v4099_g0_q);
    pipeline_b2_v4100_g0_q <= (blk25000002_r0_c1_selected ? pipeline_b2_v4104_g0_read_e1_w17s : pipeline_b2_v4100_g0_q);
    pipeline_b2_v4101_g0_q <= (blk25000002_r0_c1_selected ? pipeline_b2_v4114_g0_read_e1_w17s : pipeline_b2_v4101_g0_q);
    pipeline_b2_v4102_g0_q <= (blk25000002_r0_c1_selected ? pipeline_b2_v4115_g0_read_e1_w17s : pipeline_b2_v4102_g0_q);
    pipeline_b2_v4104_g0_q <= (stream_capture_b2_c0_p0_take_r0 ? blk25000002_write_1_0_4104_data : pipeline_b2_v4104_g0_q);
    pipeline_b3_v4107_g0_q <= (blk25000003_r0_c0_selected ? pipeline_b3_v4107_g0_data : pipeline_b3_v4107_g0_q);
    pipeline_b2_v4114_g0_q <= (stream_capture_b2_c0_p0_take_r0 ? blk25000002_write_1_0_4114_data : pipeline_b2_v4114_g0_q);
    pipeline_b2_v4115_g0_q <= (stream_capture_b2_c0_p0_take_r0 ? blk25000002_write_1_0_4115_data : pipeline_b2_v4115_g0_q);
end

wire [16:0] mem_store_b25000002_c0_s5_wdata = store_b2_c0_s5_payload_use_e0[0 +: 17];
wire [16:0] mem_store_b25000002_c0_s6_wdata = store_b2_c0_s6_payload_use_e0[0 +: 17];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk25000002_c0_s5_bank16_en = ((blk25000002_r0_live && blk25000002_commit[0]) && (!(|{decode_b25000002_c0_s5_position[1:1], decode_b25000002_c0_s5_position[0:0]})));
wire [10:0] memory_commands_blk25000002_c0_s5_bank16_addr = ((direct_out_b25000002_c0_s3_use_e0_exclude_c0_s3 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000002_c0_s5_bank17_en = ((blk25000002_r0_live) && (blk25000002_commit[0])) && (($unsigned({decode_b25000002_c0_s5_position[1:1], decode_b25000002_c0_s5_position[0:0]}) == $unsigned(2'd1)));
wire [10:0] memory_commands_blk25000002_c0_s5_bank17_addr = ((direct_out_b25000002_c0_s3_use_e0_exclude_c0_s3 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000002_c0_s5_bank18_en = ((blk25000002_r0_live) && (blk25000002_commit[0])) && (($unsigned({decode_b25000002_c0_s5_position[1:1], decode_b25000002_c0_s5_position[0:0]}) == $unsigned(2'd2)));
wire [10:0] memory_commands_blk25000002_c0_s5_bank18_addr = ((direct_out_b25000002_c0_s3_use_e0_exclude_c0_s3 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000002_c0_s5_bank19_en = ((blk25000002_r0_live) && (blk25000002_commit[0])) && (($unsigned({decode_b25000002_c0_s5_position[1:1], decode_b25000002_c0_s5_position[0:0]}) == $unsigned(2'd3)));
wire [10:0] memory_commands_blk25000002_c0_s5_bank19_addr = ((direct_out_b25000002_c0_s3_use_e0_exclude_c0_s3 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000002_c0_s6_bank16_en = ((blk25000002_r0_live && blk25000002_commit[0]) && (!(|{decode_b25000002_c0_s6_position[1:1], decode_b25000002_c0_s6_position[0:0]})));
wire [10:0] memory_commands_blk25000002_c0_s6_bank16_addr = ((direct_out_b25000002_c0_s4_use_e0_exclude_c0_s4 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000002_c0_s6_bank17_en = ((blk25000002_r0_live) && (blk25000002_commit[0])) && (($unsigned({decode_b25000002_c0_s6_position[1:1], decode_b25000002_c0_s6_position[0:0]}) == $unsigned(2'd1)));
wire [10:0] memory_commands_blk25000002_c0_s6_bank17_addr = ((direct_out_b25000002_c0_s4_use_e0_exclude_c0_s4 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000002_c0_s6_bank18_en = ((blk25000002_r0_live) && (blk25000002_commit[0])) && (($unsigned({decode_b25000002_c0_s6_position[1:1], decode_b25000002_c0_s6_position[0:0]}) == $unsigned(2'd2)));
wire [10:0] memory_commands_blk25000002_c0_s6_bank18_addr = ((direct_out_b25000002_c0_s4_use_e0_exclude_c0_s4 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000002_c0_s6_bank19_en = ((blk25000002_r0_live) && (blk25000002_commit[0])) && (($unsigned({decode_b25000002_c0_s6_position[1:1], decode_b25000002_c0_s6_position[0:0]}) == $unsigned(2'd3)));
wire [10:0] memory_commands_blk25000002_c0_s6_bank19_addr = ((direct_out_b25000002_c0_s4_use_e0_exclude_c0_s4 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000003_c0_s2_bank16_en = (blk25000003_r0_live && blk25000003_commit[0]);
wire [10:0] memory_commands_blk25000003_c0_s2_bank16_addr = ((direct_out_b25000003_c0_s1_use_e0_exclude_c0_s1 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000003_c0_s5_bank17_en = (blk25000003_r0_live && blk25000003_commit[0]);
wire [10:0] memory_commands_blk25000003_c0_s5_bank17_addr = ((direct_out_b25000003_c0_s4_use_e0_exclude_c0_s4 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000003_c0_s8_bank18_en = (blk25000003_r0_live && blk25000003_commit[0]);
wire [10:0] memory_commands_blk25000003_c0_s8_bank18_addr = ((direct_out_b25000003_c0_s7_use_e0_exclude_c0_s7 >> 2)) & 11'h7ff;
wire [0:0] memory_commands_blk25000003_c0_s11_bank19_en = (blk25000003_r0_live && blk25000003_commit[0]);
wire [10:0] memory_commands_blk25000003_c0_s11_bank19_addr = ((direct_out_b25000003_c0_s10_use_e0_exclude_c0_s10 >> 2)) & 11'h7ff;
wire [10:0] memory_commands_bank16_p0_address_0_value = (blk25000002_r0_c0_selected ? memory_commands_blk25000002_c0_s5_bank16_addr : memory_commands_blk25000003_c0_s2_bank16_addr);
wire [0:0] memory_commands_bank16_p0_en = (memory_commands_blk25000002_c0_s5_bank16_en | memory_commands_blk25000003_c0_s2_bank16_en);
wire [10:0] memory_commands_bank17_p0_address_0_value = (blk25000002_r0_c0_selected ? memory_commands_blk25000002_c0_s5_bank17_addr : memory_commands_blk25000003_c0_s5_bank17_addr);
wire [0:0] memory_commands_bank17_p0_en = (memory_commands_blk25000002_c0_s5_bank17_en | memory_commands_blk25000003_c0_s5_bank17_en);
wire [10:0] memory_commands_bank18_p0_address_0_value = (blk25000002_r0_c0_selected ? memory_commands_blk25000002_c0_s5_bank18_addr : memory_commands_blk25000003_c0_s8_bank18_addr);
wire [0:0] memory_commands_bank18_p0_en = (memory_commands_blk25000002_c0_s5_bank18_en | memory_commands_blk25000003_c0_s8_bank18_en);
wire [10:0] memory_commands_bank19_p0_address_0_value = (blk25000002_r0_c0_selected ? memory_commands_blk25000002_c0_s5_bank19_addr : memory_commands_blk25000003_c0_s11_bank19_addr);
wire [0:0] memory_commands_bank19_p0_en = (memory_commands_blk25000002_c0_s5_bank19_en | memory_commands_blk25000003_c0_s11_bank19_en);
assign bank_16_p0_en = memory_commands_bank16_p0_en;
assign bank_16_p0_we = memory_commands_blk25000002_c0_s5_bank16_en;
assign bank_16_p0_addr = memory_commands_bank16_p0_address_0_value;
assign bank_16_p0_wdata = mem_store_b25000002_c0_s5_wdata;
assign bank_16_p1_en = memory_commands_blk25000002_c0_s6_bank16_en;
assign bank_16_p1_we = memory_commands_blk25000002_c0_s6_bank16_en;
assign bank_16_p1_addr = memory_commands_blk25000002_c0_s6_bank16_addr;
assign bank_16_p1_wdata = mem_store_b25000002_c0_s6_wdata;
assign bank_17_p0_en = memory_commands_bank17_p0_en;
assign bank_17_p0_we = memory_commands_blk25000002_c0_s5_bank17_en;
assign bank_17_p0_addr = memory_commands_bank17_p0_address_0_value;
assign bank_17_p0_wdata = mem_store_b25000002_c0_s5_wdata;
assign bank_17_p1_en = memory_commands_blk25000002_c0_s6_bank17_en;
assign bank_17_p1_we = memory_commands_blk25000002_c0_s6_bank17_en;
assign bank_17_p1_addr = memory_commands_blk25000002_c0_s6_bank17_addr;
assign bank_17_p1_wdata = mem_store_b25000002_c0_s6_wdata;
assign bank_18_p0_en = memory_commands_bank18_p0_en;
assign bank_18_p0_we = memory_commands_blk25000002_c0_s5_bank18_en;
assign bank_18_p0_addr = memory_commands_bank18_p0_address_0_value;
assign bank_18_p0_wdata = mem_store_b25000002_c0_s5_wdata;
assign bank_18_p1_en = memory_commands_blk25000002_c0_s6_bank18_en;
assign bank_18_p1_we = memory_commands_blk25000002_c0_s6_bank18_en;
assign bank_18_p1_addr = memory_commands_blk25000002_c0_s6_bank18_addr;
assign bank_18_p1_wdata = mem_store_b25000002_c0_s6_wdata;
assign bank_19_p0_en = memory_commands_bank19_p0_en;
assign bank_19_p0_we = memory_commands_blk25000002_c0_s5_bank19_en;
assign bank_19_p0_addr = memory_commands_bank19_p0_address_0_value;
assign bank_19_p0_wdata = mem_store_b25000002_c0_s5_wdata;
assign bank_19_p1_en = memory_commands_blk25000002_c0_s6_bank19_en;
assign bank_19_p1_we = memory_commands_blk25000002_c0_s6_bank19_en;
assign bank_19_p1_addr = memory_commands_blk25000002_c0_s6_bank19_addr;
assign bank_19_p1_wdata = mem_store_b25000002_c0_s6_wdata;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && ((((blk25000003_r0_live) && (blk25000003_commit[0])) && (((((direct_out_b25000003_c0_s1_use_e0_exclude_c0_s1 >> 2)) & 11'h7ff) !== bank_16_p0_addr) || ((1'b0) !== bank_16_p0_we) || ((1'b0) && (((17'sd0) !== bank_16_p0_wdata))))) | ((memory_commands_blk25000002_c0_s5_bank16_en) && (((memory_commands_blk25000002_c0_s5_bank16_addr) !== bank_16_p0_addr) || ((1'b1) !== bank_16_p0_we) || ((1'b1) && (((mem_store_b25000002_c0_s5_wdata) !== bank_16_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 16 port 0 received conflicting scheduled commands");
    if (rst_n && ((((blk25000003_r0_live) && (blk25000003_commit[0])) && (((((direct_out_b25000003_c0_s4_use_e0_exclude_c0_s4 >> 2)) & 11'h7ff) !== bank_17_p0_addr) || ((1'b0) !== bank_17_p0_we) || ((1'b0) && (((17'sd0) !== bank_17_p0_wdata))))) | ((memory_commands_blk25000002_c0_s5_bank17_en) && (((memory_commands_blk25000002_c0_s5_bank17_addr) !== bank_17_p0_addr) || ((1'b1) !== bank_17_p0_we) || ((1'b1) && (((mem_store_b25000002_c0_s5_wdata) !== bank_17_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 17 port 0 received conflicting scheduled commands");
    if (rst_n && ((((blk25000003_r0_live) && (blk25000003_commit[0])) && (((((direct_out_b25000003_c0_s7_use_e0_exclude_c0_s7 >> 2)) & 11'h7ff) !== bank_18_p0_addr) || ((1'b0) !== bank_18_p0_we) || ((1'b0) && (((17'sd0) !== bank_18_p0_wdata))))) | ((memory_commands_blk25000002_c0_s5_bank18_en) && (((memory_commands_blk25000002_c0_s5_bank18_addr) !== bank_18_p0_addr) || ((1'b1) !== bank_18_p0_we) || ((1'b1) && (((mem_store_b25000002_c0_s5_wdata) !== bank_18_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 18 port 0 received conflicting scheduled commands");
    if (rst_n && ((((blk25000003_r0_live) && (blk25000003_commit[0])) && (((((direct_out_b25000003_c0_s10_use_e0_exclude_c0_s10 >> 2)) & 11'h7ff) !== bank_19_p0_addr) || ((1'b0) !== bank_19_p0_we) || ((1'b0) && (((17'sd0) !== bank_19_p0_wdata))))) | ((memory_commands_blk25000002_c0_s5_bank19_en) && (((memory_commands_blk25000002_c0_s5_bank19_addr) !== bank_19_p0_addr) || ((1'b1) !== bank_19_p0_we) || ((1'b1) && (((mem_store_b25000002_c0_s5_wdata) !== bank_19_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 19 port 0 received conflicting scheduled commands");
end
`endif
`endif

// Architectural write networks (one-hot per context row)

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk25000000_r0_live) begin
        end
        if (blk25000001_r0_live) begin
        end
        if (blk25000002_r0_live) begin
        end
        if (blk25000003_r0_live) begin
        end
        if (blk25000004_r0_live) begin
        end
        if (blk25000000_r0_c1_active) begin
        end
        if (blk25000001_r0_live) begin
        end
        if (blk25000002_r0_take_0) begin
        end
        if (blk25000003_r0_take_0) begin
        end
        if (blk25000004_r0_live) begin
        end
    end
    if (stream_capture_b0_c0_p0_write) arch_r4096 <= blk25000000_write_1_0_4096_data;
    if (stream_capture_b0_c0_p0_write) arch_r4112 <= blk25000000_write_1_0_4112_data;
    if (stream_capture_b0_c0_p0_write) arch_r4113 <= blk25000000_write_1_0_4113_data;
end

endmodule
