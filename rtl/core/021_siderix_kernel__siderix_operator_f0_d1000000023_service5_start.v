// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000023_service5_start (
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
    output [7:0] stream_pin_endpoint0_field0,
    input [7:0] stream_pin_endpoint0_ingress0,
    output stream_pin_endpoint1_available,
    output stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    output stream_pin_endpoint1_drained,
    output stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    input stream_pin_endpoint1_peer,
    output [7:0] stream_pin_endpoint1_field0,
    input [7:0] stream_pin_endpoint1_ingress0,
    output stream_pin_endpoint2_available,
    output stream_pin_endpoint2_handshake,
    output stream_pin_endpoint2_consume,
    output stream_pin_endpoint2_drained,
    output stream_pin_endpoint2_valid,
    output stream_pin_endpoint2_ready,
    input stream_pin_endpoint2_peer,
    output [7:0] stream_pin_endpoint2_field0,
    input [7:0] stream_pin_endpoint2_ingress0,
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
    input stream_pin_endpoint3_offer_credit,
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
    string siderix_stream_a;
    string siderix_stream_b;
    string siderix_stream_c;
    string siderix_stream_out;
    `endif
    // M14 kernel interface contract:
//   param `a` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `a`
//   param `b` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `b`
//   param `c` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `c`
//   param `out` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `out`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk16000001_r0_token_q = 1'd0;
reg launch_seen_q = 1'd0;
reg blk16000002_r0_token_q = 1'd0;
reg blk16000003_r0_token_q = 1'd0;
reg blk16000004_r0_token_q = 1'd0;
reg blk16000009_r0_token_q = 1'd0;
reg blk16000010_r0_token_q = 1'd0;
reg blk16000011_r0_token_q = 1'd0;
reg blk16000015_r0_token_q = 1'd0;
reg blk16000017_r0_token_q = 1'd0;
reg blk16000020_r0_token_q = 1'd0;
reg blk16000022_r0_token_q = 1'd0;
reg stream_capture_b17_c0_p0_full_r0 = 1'd0;
reg stream_capture_b17_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b20_c0_p1_full_r0 = 1'd0;
reg stream_capture_b20_c0_p1_acquired_q = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_capture_b22_c0_p2_full_r0 = 1'd0;
reg stream_capture_b22_c0_p2_acquired_q = 1'd0;
reg input_capture_p2_owner_q = 1'd0;
reg endpoint2_ready_q = 1'd0;
reg scalar_stage_r0 = 1'd0;
wire blk16000001_r0_live = blk16000001_r0_token_q;
wire blk16000001_r0_c0_commit = (blk16000001_r0_live & stream_pin_endpoint3_available);
wire [8:0] direct_out_b16000001_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b16000001_c0_s1_use_e0_exclude_c0_s1 = direct_out_b16000001_c0_s0_use_e0_exclude_c0_s0[7:0];
wire blk16000002_r0_live = blk16000002_r0_token_q;
wire blk16000003_r0_live = blk16000003_r0_token_q;
wire [1:0] blk16000003_commit = {1'd0, blk16000003_r0_live};
wire direct_out_b16000003_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint3_offer_credit);
wire blk16000004_r0_live = blk16000004_r0_token_q;
wire [1:0] blk16000004_commit = {1'd0, blk16000004_r0_live};
wire blk16000004_c0_branch_use_e0;
wire blk16000004_c0_branch_1f_use_e0 = (!stream_pin_endpoint1_peer);
wire blk16000004_c0_branch_0f_use_e0;
wire blk16000004_c0_branch_2t_use_e0;
wire blk16000004_c0_branch_4f_use_e0 = (!stream_pin_endpoint2_peer);
wire blk16000004_c0_branch_2f_use_e0;
wire blk16000004_c0_branch_3f_use_e0 = (!stream_pin_endpoint0_peer);
wire blk16000009_r0_live = blk16000009_r0_token_q;
wire blk16000009_c0_branch_use_e0;
wire blk16000009_c0_branch_0f_use_e0;
wire blk16000009_c0_branch_1t_use_e0;
wire blk16000009_c0_branch_1f_use_e0;
wire blk16000010_r0_live = blk16000010_r0_token_q;
wire blk16000010_c0_branch_use_e0;
wire blk16000010_c0_branch_0f_use_e0;
wire blk16000010_c0_branch_1t_use_e0;
wire blk16000010_c0_branch_1f_use_e0;
wire blk16000011_r0_live = blk16000011_r0_token_q;
wire direct_out_b16000011_c0_s1_use_e0_exclude_c0_s1;
wire blk16000011_c0_branch_0f_use_e0 = (!direct_out_b16000011_c0_s1_use_e0_exclude_c0_s1);
wire blk16000011_c0_branch_1t_use_e0;
wire blk16000011_c0_branch_1f_use_e0;
wire blk16000015_r0_live = blk16000015_r0_token_q;
wire blk16000017_r0_live = blk16000017_r0_token_q;
wire blk16000017_r0_c0_active = (blk16000017_r0_live & (!scalar_stage_r0));
wire blk16000017_r0_c1_active = (blk16000017_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk16000017_r0_c0_commit;
wire [1:0] blk16000017_commit = {blk16000017_r0_c1_active, blk16000017_r0_c0_commit};
wire blk16000020_r0_live = blk16000020_r0_token_q;
wire blk16000020_r0_c0_active = (blk16000020_r0_live & (!scalar_stage_r0));
wire blk16000020_r0_c1_active = (blk16000020_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk16000020_r0_c0_commit;
wire [1:0] blk16000020_commit = {blk16000020_r0_c1_active, blk16000020_r0_c0_commit};
wire blk16000022_r0_live = blk16000022_r0_token_q;
wire blk16000022_r0_c0_active = (blk16000022_r0_live & (!scalar_stage_r0));
wire blk16000022_r0_c1_active = (blk16000022_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk16000022_r0_c0_commit;
wire [1:0] blk16000022_commit = {blk16000022_r0_c1_active, blk16000022_r0_c0_commit};
wire blk16000003_r0_take_0 = (blk16000003_r0_live & direct_out_b16000003_c0_s2_use_e0_exclude_c0_s2);
wire blk16000003_r0_take_1 = (blk16000003_r0_live & (!direct_out_b16000003_c0_s2_use_e0_exclude_c0_s2));
wire blk16000004_r0_take_0 = ((blk16000004_r0_live & blk16000004_c0_branch_use_e0) & stream_pin_endpoint1_peer);
wire blk16000004_r0_take_1 = ((blk16000004_r0_live & blk16000004_c0_branch_use_e0) & blk16000004_c0_branch_1f_use_e0);
wire blk16000004_r0_take_2 = (((blk16000004_r0_live & blk16000004_c0_branch_0f_use_e0) & blk16000004_c0_branch_2t_use_e0) & stream_pin_endpoint2_peer);
wire blk16000004_r0_take_3 = (((blk16000004_r0_live & blk16000004_c0_branch_0f_use_e0) & blk16000004_c0_branch_2t_use_e0) & blk16000004_c0_branch_4f_use_e0);
wire blk16000004_r0_take_4 = (((blk16000004_r0_live & blk16000004_c0_branch_0f_use_e0) & blk16000004_c0_branch_2f_use_e0) & stream_pin_endpoint0_peer);
wire blk16000004_r0_take_5 = (((blk16000004_r0_live & blk16000004_c0_branch_0f_use_e0) & blk16000004_c0_branch_2f_use_e0) & blk16000004_c0_branch_3f_use_e0);
wire blk16000009_r0_take_0 = (blk16000009_r0_live & blk16000009_c0_branch_use_e0);
wire blk16000009_r0_take_1 = ((blk16000009_r0_live & blk16000009_c0_branch_0f_use_e0) & blk16000009_c0_branch_1t_use_e0);
wire blk16000009_r0_take_2 = ((blk16000009_r0_live & blk16000009_c0_branch_0f_use_e0) & blk16000009_c0_branch_1f_use_e0);
wire blk16000010_r0_take_0 = (blk16000010_r0_live & blk16000010_c0_branch_use_e0);
wire blk16000010_r0_take_1 = ((blk16000010_r0_live & blk16000010_c0_branch_0f_use_e0) & blk16000010_c0_branch_1t_use_e0);
wire blk16000010_r0_take_2 = ((blk16000010_r0_live & blk16000010_c0_branch_0f_use_e0) & blk16000010_c0_branch_1f_use_e0);
wire blk16000011_r0_take_0 = (blk16000011_r0_live & direct_out_b16000011_c0_s1_use_e0_exclude_c0_s1);
wire blk16000011_r0_take_1 = ((blk16000011_r0_live & blk16000011_c0_branch_0f_use_e0) & blk16000011_c0_branch_1t_use_e0);
wire blk16000011_r0_take_2 = ((blk16000011_r0_live & blk16000011_c0_branch_0f_use_e0) & blk16000011_c0_branch_1f_use_e0);
wire blk16000017_r0_arrive = ((blk16000004_r0_take_4 | blk16000009_r0_take_0) | blk16000011_r0_take_0);
wire blk16000017_r0_reset = (((blk16000004_r0_take_4 | blk16000009_r0_take_0) | blk16000011_r0_take_0) | blk16000017_r0_c1_active);
wire blk16000020_r0_arrive = ((blk16000004_r0_take_0 | blk16000009_r0_take_1) | blk16000010_r0_take_0);
wire blk16000020_r0_reset = (((blk16000004_r0_take_0 | blk16000009_r0_take_1) | blk16000010_r0_take_0) | blk16000020_r0_c1_active);
wire blk16000022_r0_arrive = ((blk16000004_r0_take_2 | blk16000010_r0_take_1) | blk16000011_r0_take_1);
wire blk16000022_r0_reset = (((blk16000004_r0_take_2 | blk16000010_r0_take_1) | blk16000011_r0_take_1) | blk16000022_r0_c1_active);
wire stream_capture_b17_c0_p0_take_r0;
wire stream_capture_b17_c0_p0_ready_r0 = (stream_capture_b17_c0_p0_full_r0 | stream_capture_b17_c0_p0_take_r0);
wire stream_capture_b17_c0_p0_write = ((blk16000017_r0_c0_commit & (!(stream_capture_b17_c0_p0_full_r0 | stream_capture_b17_c0_p0_take_r0))) | stream_capture_b17_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b20_c0_p1_take_r0;
wire stream_capture_b20_c0_p1_ready_r0 = (stream_capture_b20_c0_p1_full_r0 | stream_capture_b20_c0_p1_take_r0);
wire stream_capture_b20_c0_p1_write = ((blk16000020_r0_c0_commit & (!(stream_capture_b20_c0_p1_full_r0 | stream_capture_b20_c0_p1_take_r0))) | stream_capture_b20_c0_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b22_c0_p2_take_r0;
wire stream_capture_b22_c0_p2_ready_r0 = (stream_capture_b22_c0_p2_full_r0 | stream_capture_b22_c0_p2_take_r0);
wire stream_capture_b22_c0_p2_write = ((blk16000022_r0_c0_commit & (!(stream_capture_b22_c0_p2_full_r0 | stream_capture_b22_c0_p2_take_r0))) | stream_capture_b22_c0_p2_take_r0);
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire [7:0] blk16000017_write_1_0_4103_data = stream_pin_endpoint0_ingress0[7:0];
wire [7:0] blk16000020_write_1_0_4104_data = stream_pin_endpoint1_ingress0[7:0];
wire [7:0] blk16000022_write_1_0_4105_data = stream_pin_endpoint2_ingress0[7:0];
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [7:0] arch_r4096;
initial arch_r4096 = 0;
reg [1:0] arch_r4097;
initial arch_r4097 = 0;
reg [1:0] arch_r4098;
initial arch_r4098 = 0;
reg arch_r4099;
initial arch_r4099 = 0;
reg arch_r4100;
initial arch_r4100 = 0;
reg arch_r4101;
initial arch_r4101 = 0;
reg [7:0] arch_r4103;
initial arch_r4103 = 0;
reg [7:0] arch_r4104;
initial arch_r4104 = 0;
reg [7:0] arch_r4105;
initial arch_r4105 = 0;
reg arch_r4132;
initial arch_r4132 = 0;
reg arch_r4133;
initial arch_r4133 = 0;

assign stream_pin_endpoint0_available = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_handshake;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = stream_pin_endpoint0_ingress0;
assign stream_pin_endpoint1_available = stream_pin_endpoint1_peer;
assign stream_pin_endpoint1_handshake = endpoint1_handshake;
assign stream_pin_endpoint1_consume = endpoint1_handshake;
assign stream_pin_endpoint1_drained = 1'd1;
assign stream_pin_endpoint1_valid = stream_pin_endpoint1_peer;
assign stream_pin_endpoint1_ready = endpoint1_ready;
assign stream_pin_endpoint1_field0 = stream_pin_endpoint1_ingress0;
assign stream_pin_endpoint2_available = stream_pin_endpoint2_peer;
assign stream_pin_endpoint2_handshake = endpoint2_handshake;
assign stream_pin_endpoint2_consume = endpoint2_handshake;
assign stream_pin_endpoint2_drained = 1'd1;
assign stream_pin_endpoint2_valid = stream_pin_endpoint2_peer;
assign stream_pin_endpoint2_ready = endpoint2_ready;
assign stream_pin_endpoint2_field0 = stream_pin_endpoint2_ingress0;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = 1'd0;
assign stream_pin_endpoint3_quota = blk16000001_r0_live;
assign stream_pin_endpoint3_enqueue = blk16000001_r0_c0_commit;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_field0 = direct_out_b16000001_c0_s1_use_e0_exclude_c0_s1;
assign direct_out_b16000001_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, arch_r4096} & 9'd255);
assign blk16000004_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4098}) == $unsigned(32'd1));
assign blk16000004_c0_branch_0f_use_e0 = ($unsigned({{30{1'b0}}, arch_r4098}) != $unsigned(32'd1));
assign blk16000004_c0_branch_2t_use_e0 = (|{{30{1'b0}}, arch_r4098});
assign blk16000004_c0_branch_2f_use_e0 = (!(|{{30{1'b0}}, arch_r4098}));
assign blk16000009_c0_branch_use_e0 = arch_r4099;
assign blk16000009_c0_branch_0f_use_e0 = (!arch_r4099);
assign blk16000009_c0_branch_1t_use_e0 = arch_r4100;
assign blk16000009_c0_branch_1f_use_e0 = (!arch_r4100);
assign blk16000010_c0_branch_use_e0 = arch_r4100;
assign blk16000010_c0_branch_0f_use_e0 = (!arch_r4100);
assign blk16000010_c0_branch_1t_use_e0 = arch_r4101;
assign blk16000010_c0_branch_1f_use_e0 = (!arch_r4101);
wire direct_out_b16000011_c0_s0_use_e0_exclude_c0_s0 = (!arch_r4101);
assign direct_out_b16000011_c0_s1_use_e0_exclude_c0_s1 = (arch_r4099 & direct_out_b16000011_c0_s0_use_e0_exclude_c0_s0);
assign blk16000011_c0_branch_1t_use_e0 = arch_r4101;
assign blk16000011_c0_branch_1f_use_e0 = (!arch_r4101);
assign blk16000017_r0_c0_commit = (blk16000017_r0_c0_active & stream_capture_b17_c0_p0_ready_r0);
wire blk16000017_r0_step = (blk16000017_r0_live & ((!blk16000017_r0_c0_active) | stream_capture_b17_c0_p0_ready_r0));
assign blk16000020_r0_c0_commit = (blk16000020_r0_c0_active & stream_capture_b20_c0_p1_ready_r0);
wire blk16000020_r0_step = (blk16000020_r0_live & ((!blk16000020_r0_c0_active) | stream_capture_b20_c0_p1_ready_r0));
assign blk16000022_r0_c0_commit = (blk16000022_r0_c0_active & stream_capture_b22_c0_p2_ready_r0);
wire blk16000022_r0_step = (blk16000022_r0_live & ((!blk16000022_r0_c0_active) | stream_capture_b22_c0_p2_ready_r0));
assign stream_capture_b17_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b17_c0_p0_acquired_q | stream_capture_b17_c0_p0_take_r0) & (!blk16000017_r0_arrive))) & (blk16000017_r0_live | blk16000017_r0_arrive)) & (!(((stream_capture_b17_c0_p0_full_r0 | stream_capture_b17_c0_p0_take_r0) & (!blk16000017_r0_c1_active)) | (stream_capture_b17_c0_p0_full_r0 & stream_capture_b17_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b20_c0_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
wire input_capture_p1_next_owner = (((!(endpoint1_ready & (!endpoint1_handshake))) & (((!((stream_capture_b20_c0_p1_acquired_q | stream_capture_b20_c0_p1_take_r0) & (!blk16000020_r0_arrive))) & (blk16000020_r0_live | blk16000020_r0_arrive)) & (!(((stream_capture_b20_c0_p1_full_r0 | stream_capture_b20_c0_p1_take_r0) & (!blk16000020_r0_c1_active)) | (stream_capture_b20_c0_p1_full_r0 & stream_capture_b20_c0_p1_take_r0))))) ? 1'd0 : input_capture_p1_owner_q);
assign stream_capture_b22_c0_p2_take_r0 = (endpoint2_handshake & (!input_capture_p2_owner_q));
wire input_capture_p2_next_owner = (((!(endpoint2_ready & (!endpoint2_handshake))) & (((!((stream_capture_b22_c0_p2_acquired_q | stream_capture_b22_c0_p2_take_r0) & (!blk16000022_r0_arrive))) & (blk16000022_r0_live | blk16000022_r0_arrive)) & (!(((stream_capture_b22_c0_p2_full_r0 | stream_capture_b22_c0_p2_take_r0) & (!blk16000022_r0_c1_active)) | (stream_capture_b22_c0_p2_full_r0 & stream_capture_b22_c0_p2_take_r0))))) ? 1'd0 : input_capture_p2_owner_q);
always @(posedge clk) begin
    if (!rst_n) blk16000001_r0_token_q <= 1'd0;
    else blk16000001_r0_token_q <= (((blk16000017_r0_c1_active | blk16000020_r0_c1_active) | blk16000022_r0_c1_active) | (blk16000001_r0_token_q & (!blk16000001_r0_c0_commit)));
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk16000002_r0_token_q <= 1'd0;
    else blk16000002_r0_token_q <= ((((blk16000001_r0_c0_commit | blk16000010_r0_take_2) | blk16000011_r0_take_2) | (blk16000002_r0_token_q & (!blk16000002_r0_live))) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk16000003_r0_token_q <= 1'd0;
    else blk16000003_r0_token_q <= ((blk16000002_r0_live | blk16000015_r0_live) | (blk16000003_r0_token_q & (!(blk16000003_r0_take_0 | blk16000003_r0_take_1))));
    if (!rst_n) blk16000004_r0_token_q <= 1'd0;
    else blk16000004_r0_token_q <= (blk16000003_r0_take_1 | (blk16000004_r0_token_q & (!(((((blk16000004_r0_take_0 | blk16000004_r0_take_1) | blk16000004_r0_take_2) | blk16000004_r0_take_3) | blk16000004_r0_take_4) | blk16000004_r0_take_5))));
    if (!rst_n) blk16000009_r0_token_q <= 1'd0;
    else blk16000009_r0_token_q <= (blk16000004_r0_take_3 | (blk16000009_r0_token_q & (!((blk16000009_r0_take_0 | blk16000009_r0_take_1) | blk16000009_r0_take_2))));
    if (!rst_n) blk16000010_r0_token_q <= 1'd0;
    else blk16000010_r0_token_q <= (blk16000004_r0_take_5 | (blk16000010_r0_token_q & (!((blk16000010_r0_take_0 | blk16000010_r0_take_1) | blk16000010_r0_take_2))));
    if (!rst_n) blk16000011_r0_token_q <= 1'd0;
    else blk16000011_r0_token_q <= (blk16000004_r0_take_1 | (blk16000011_r0_token_q & (!((blk16000011_r0_take_0 | blk16000011_r0_take_1) | blk16000011_r0_take_2))));
    if (!rst_n) blk16000015_r0_token_q <= 1'd0;
    else blk16000015_r0_token_q <= ((blk16000003_r0_take_0 | blk16000009_r0_take_2) | (blk16000015_r0_token_q & (!blk16000015_r0_live)));
    if (!rst_n) blk16000017_r0_token_q <= 1'd0;
    else blk16000017_r0_token_q <= (((blk16000004_r0_take_4 | blk16000009_r0_take_0) | blk16000011_r0_take_0) | (blk16000017_r0_token_q & (!blk16000017_r0_c1_active)));
    if (!rst_n) blk16000020_r0_token_q <= 1'd0;
    else blk16000020_r0_token_q <= (((blk16000004_r0_take_0 | blk16000009_r0_take_1) | blk16000010_r0_take_0) | (blk16000020_r0_token_q & (!blk16000020_r0_c1_active)));
    if (!rst_n) blk16000022_r0_token_q <= 1'd0;
    else blk16000022_r0_token_q <= (((blk16000004_r0_take_2 | blk16000010_r0_take_1) | blk16000011_r0_take_1) | (blk16000022_r0_token_q & (!blk16000022_r0_c1_active)));
    if (!rst_n) stream_capture_b17_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b17_c0_p0_full_r0 <= (((stream_capture_b17_c0_p0_full_r0 | stream_capture_b17_c0_p0_take_r0) & (!blk16000017_r0_c1_active)) | (stream_capture_b17_c0_p0_full_r0 & stream_capture_b17_c0_p0_take_r0));
    if (!rst_n) stream_capture_b17_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b17_c0_p0_acquired_q <= ((stream_capture_b17_c0_p0_acquired_q | stream_capture_b17_c0_p0_take_r0) & (!blk16000017_r0_arrive));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b17_c0_p0_acquired_q | stream_capture_b17_c0_p0_take_r0) & (!blk16000017_r0_arrive))) & (blk16000017_r0_live | blk16000017_r0_arrive)) & (!(((stream_capture_b17_c0_p0_full_r0 | stream_capture_b17_c0_p0_take_r0) & (!blk16000017_r0_c1_active)) | (stream_capture_b17_c0_p0_full_r0 & stream_capture_b17_c0_p0_take_r0)))));
    if (!rst_n) stream_capture_b20_c0_p1_full_r0 <= 1'd0;
    else stream_capture_b20_c0_p1_full_r0 <= (((stream_capture_b20_c0_p1_full_r0 | stream_capture_b20_c0_p1_take_r0) & (!blk16000020_r0_c1_active)) | (stream_capture_b20_c0_p1_full_r0 & stream_capture_b20_c0_p1_take_r0));
    if (!rst_n) stream_capture_b20_c0_p1_acquired_q <= 1'd0;
    else stream_capture_b20_c0_p1_acquired_q <= ((stream_capture_b20_c0_p1_acquired_q | stream_capture_b20_c0_p1_take_r0) & (!blk16000020_r0_arrive));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((endpoint1_ready & (!endpoint1_handshake)) | (((!((stream_capture_b20_c0_p1_acquired_q | stream_capture_b20_c0_p1_take_r0) & (!blk16000020_r0_arrive))) & (blk16000020_r0_live | blk16000020_r0_arrive)) & (!(((stream_capture_b20_c0_p1_full_r0 | stream_capture_b20_c0_p1_take_r0) & (!blk16000020_r0_c1_active)) | (stream_capture_b20_c0_p1_full_r0 & stream_capture_b20_c0_p1_take_r0)))));
    if (!rst_n) stream_capture_b22_c0_p2_full_r0 <= 1'd0;
    else stream_capture_b22_c0_p2_full_r0 <= (((stream_capture_b22_c0_p2_full_r0 | stream_capture_b22_c0_p2_take_r0) & (!blk16000022_r0_c1_active)) | (stream_capture_b22_c0_p2_full_r0 & stream_capture_b22_c0_p2_take_r0));
    if (!rst_n) stream_capture_b22_c0_p2_acquired_q <= 1'd0;
    else stream_capture_b22_c0_p2_acquired_q <= ((stream_capture_b22_c0_p2_acquired_q | stream_capture_b22_c0_p2_take_r0) & (!blk16000022_r0_arrive));
    if (!rst_n) input_capture_p2_owner_q <= 1'd0;
    else input_capture_p2_owner_q <= input_capture_p2_next_owner;
    if (!rst_n) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ((endpoint2_ready & (!endpoint2_handshake)) | (((!((stream_capture_b22_c0_p2_acquired_q | stream_capture_b22_c0_p2_take_r0) & (!blk16000022_r0_arrive))) & (blk16000022_r0_live | blk16000022_r0_arrive)) & (!(((stream_capture_b22_c0_p2_full_r0 | stream_capture_b22_c0_p2_take_r0) & (!blk16000022_r0_c1_active)) | (stream_capture_b22_c0_p2_full_r0 & stream_capture_b22_c0_p2_take_r0)))));
    if (!rst_n) scalar_stage_r0 <= 1'd0;
    else scalar_stage_r0 <= (((blk16000017_r0_reset | blk16000020_r0_reset) | blk16000022_r0_reset) ? 1'd0 : ((((blk16000017_r0_live & (blk16000017_r0_step & (!blk16000017_r0_c1_active))) | (blk16000020_r0_live & (blk16000020_r0_step & (!blk16000020_r0_c1_active)))) | (blk16000022_r0_live & (blk16000022_r0_step & (!blk16000022_r0_c1_active)))) ? (scalar_stage_r0 + 1'd1) : scalar_stage_r0));
end

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk16000003_commit[0])) begin
    if (siderix_stream_out == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_out, $unsigned(stream_pin_endpoint3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_out, $unsigned(stream_pin_endpoint3_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk16000004_commit[0])) begin
    if (siderix_stream_a == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_a, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_a, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk16000004_commit[0])) begin
    if (siderix_stream_b == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_b, $unsigned((|stream_pin_endpoint1_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_b, $unsigned((|stream_pin_endpoint1_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk16000004_commit[0])) begin
    if (siderix_stream_c == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_c, $unsigned((|stream_pin_endpoint2_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_c, $unsigned((|stream_pin_endpoint2_peer)), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (((blk16000017_r0_live && blk16000017_r0_c1_active) || (blk16000020_r0_live && blk16000020_r0_c1_active)) || (blk16000022_r0_live && blk16000022_r0_c1_active));
reg [7:0] arch_wd_r4096_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk16000017_r0_live && (blk16000017_r0_c1_active))): arch_wd_r4096_c0 = (arch_r4103);
        ((blk16000020_r0_live && (blk16000020_r0_c1_active))): arch_wd_r4096_c0 = (arch_r4104);
        ((blk16000022_r0_live && (blk16000022_r0_c1_active))): arch_wd_r4096_c0 = (arch_r4105);
        default: arch_wd_r4096_c0 = 'bx;
    endcase
end
wire arch_r4097_c0_we = (((blk16000017_r0_live && blk16000017_r0_c1_active) || (blk16000020_r0_live && blk16000020_commit[0])) || (blk16000022_r0_live && blk16000022_r0_c1_active));
reg [1:0] arch_wd_r4097_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk16000017_r0_live && (blk16000017_r0_c1_active))): arch_wd_r4097_c0 = ({{1{1'b0}}, arch_r4132});
        ((blk16000020_r0_live && (blk16000020_commit[0]))): arch_wd_r4097_c0 = (2'd2);
        ((blk16000022_r0_live && (blk16000022_r0_c1_active))): arch_wd_r4097_c0 = ({{1{1'b0}}, arch_r4133});
        default: arch_wd_r4097_c0 = 'bx;
    endcase
end
wire arch_r4098_c0_we = (((blk16000001_r0_live && blk16000001_r0_c0_commit) || (blk16000010_r0_live && blk16000010_r0_take_2)) || (blk16000011_r0_live && blk16000011_r0_take_2));
reg [1:0] arch_wd_r4098_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk16000001_r0_live && (blk16000001_r0_c0_commit))): arch_wd_r4098_c0 = (arch_r4097);
        ((blk16000010_r0_live && (blk16000010_r0_take_2))): arch_wd_r4098_c0 = (2'd0);
        ((blk16000011_r0_live && (blk16000011_r0_take_2))): arch_wd_r4098_c0 = (2'd1);
        default: arch_wd_r4098_c0 = 'bx;
    endcase
end
wire arch_r4099_c0_we = (blk16000004_r0_live && blk16000004_commit[0]);
wire arch_r4100_c0_we = (blk16000004_r0_live && blk16000004_commit[0]);
wire arch_r4101_c0_we = (blk16000004_r0_live && blk16000004_commit[0]);
wire arch_r4132_c0_we = (blk16000017_r0_live && blk16000017_commit[0]);
wire arch_r4133_c0_we = (blk16000022_r0_live && blk16000022_commit[0]);

always @(posedge clk) begin
    if (!rst_n) begin
        arch_r4096 <= 0;
        arch_r4097 <= 0;
        arch_r4098 <= 0;
    end else begin
        if (blk16000001_r0_live) begin
        end
        if (blk16000002_r0_live) begin
        end
        if (blk16000003_r0_live) begin
        end
        if (blk16000004_r0_live) begin
        end
        if (blk16000009_r0_live) begin
        end
        if (blk16000010_r0_live) begin
        end
        if (blk16000011_r0_live) begin
        end
        if (blk16000015_r0_live) begin
        end
        if (blk16000017_r0_live) begin
        end
        if (blk16000020_r0_live) begin
        end
        if (blk16000022_r0_live) begin
        end
        if (arch_r4096_c0_we) arch_r4096 <= arch_wd_r4096_c0;
        if (arch_r4097_c0_we) arch_r4097 <= arch_wd_r4097_c0;
        if (arch_r4098_c0_we) arch_r4098 <= arch_wd_r4098_c0;
        if (blk16000001_r0_c0_commit) begin
        end
        if (blk16000002_r0_live) begin
        end
        if (blk16000003_r0_take_0) begin
        end
        if (blk16000003_r0_take_1) begin
        end
        if (blk16000004_r0_take_0) begin
        end
        if (blk16000004_r0_take_1) begin
        end
        if (blk16000004_r0_take_2) begin
        end
        if (blk16000004_r0_take_3) begin
        end
        if (blk16000004_r0_take_4) begin
        end
        if (blk16000004_r0_take_5) begin
        end
        if (blk16000009_r0_take_0) begin
        end
        if (blk16000009_r0_take_1) begin
        end
        if (blk16000009_r0_take_2) begin
        end
        if (blk16000010_r0_take_0) begin
        end
        if (blk16000010_r0_take_1) begin
        end
        if (blk16000010_r0_take_2) begin
        end
        if (blk16000011_r0_take_0) begin
        end
        if (blk16000011_r0_take_1) begin
        end
        if (blk16000011_r0_take_2) begin
        end
        if (blk16000015_r0_live) begin
        end
        if (blk16000017_r0_c1_active) begin
        end
        if (blk16000020_r0_c1_active) begin
        end
        if (blk16000022_r0_c1_active) begin
        end
    end
    if (arch_r4099_c0_we) arch_r4099 <= stream_pin_endpoint0_peer;
    if (arch_r4100_c0_we) arch_r4100 <= stream_pin_endpoint1_peer;
    if (arch_r4101_c0_we) arch_r4101 <= stream_pin_endpoint2_peer;
    if (stream_capture_b17_c0_p0_write) arch_r4103 <= blk16000017_write_1_0_4103_data;
    if (stream_capture_b20_c0_p1_write) arch_r4104 <= blk16000020_write_1_0_4104_data;
    if (stream_capture_b22_c0_p2_write) arch_r4105 <= blk16000022_write_1_0_4105_data;
    if (arch_r4132_c0_we) arch_r4132 <= 1'd1;
    if (arch_r4133_c0_we) arch_r4133 <= 1'd0;
end

endmodule
