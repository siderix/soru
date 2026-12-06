// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f26_d1000000044_service0_start (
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
    input [15:0] stream_pin_endpoint0_ingress0,
    input [15:0] stream_pin_endpoint0_ingress1,
    input stream_pin_endpoint1_r0_available,
    input stream_pin_endpoint1_r0_handshake,
    output stream_pin_endpoint1_r0_consume,
    input stream_pin_endpoint1_r0_drained,
    input stream_pin_endpoint1_r0_valid,
    output stream_pin_endpoint1_r0_ready,
    output stream_pin_endpoint1_r0_reserved,
    output stream_pin_endpoint1_r0_quota,
    output stream_pin_endpoint1_r0_enqueue,
    output stream_pin_endpoint1_r0_release,
    output stream_pin_endpoint1_r0_publication,
    output [15:0] stream_pin_endpoint1_r0_field0,
    output [15:0] stream_pin_endpoint1_r0_field1,
    output [15:0] stream_pin_endpoint1_r0_field2,
    output [15:0] stream_pin_endpoint1_r0_field3,
    input stream_pin_endpoint1_r1_available,
    input stream_pin_endpoint1_r1_handshake,
    output stream_pin_endpoint1_r1_consume,
    input stream_pin_endpoint1_r1_drained,
    input stream_pin_endpoint1_r1_valid,
    output stream_pin_endpoint1_r1_ready,
    output stream_pin_endpoint1_r1_reserved,
    output stream_pin_endpoint1_r1_quota,
    output stream_pin_endpoint1_r1_enqueue,
    output stream_pin_endpoint1_r1_release,
    output stream_pin_endpoint1_r1_publication,
    output [15:0] stream_pin_endpoint1_r1_field0,
    output [15:0] stream_pin_endpoint1_r1_field1,
    output [15:0] stream_pin_endpoint1_r1_field2,
    output [15:0] stream_pin_endpoint1_r1_field3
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
    string siderix_stream_iq;
    string siderix_stream_groups;
    `endif
    // M14 kernel interface contract:
//   param `iq` (in, stream [32b, 2 field(s), 4B storage], axis, data=32b) → stream `iq`
//   param `groups` (out, stream [64b, 4 field(s), 8B storage], axis, data=64b) → stream `groups`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg scalar_stream0_ordinal_q = 1'd0;
reg scalar_stream0_context_q = 1'd0;
reg scalar_stream1_context_q = 1'd0;
reg scalar_egress_pending_q_r0 = 1'd0;
reg scalar_egress_pending_q_r1 = 1'd0;
reg stream_publication_p1_context_q = 1'd0;
reg launch_ctx_q_q = 1'd0;
reg service_reissue_gap_q = 1'd0;
reg scalar_retire_ctx_q = 1'd0;
reg blk27000000_r0_token_q = 1'd0;
reg blk27000000_r1_token_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q_r0 = 1'd0;
reg stream_capture_b0_c0_p0_full_r1 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q_r1 = 1'd0;
reg stream_capture_b0_c1_p0_full_r0 = 1'd0;
reg stream_capture_b0_c1_p0_acquired_q_r0 = 1'd0;
reg stream_capture_b0_c1_p0_full_r1 = 1'd0;
reg stream_capture_b0_c1_p0_acquired_q_r1 = 1'd0;
reg [1:0] input_capture_p0_owner_q = 2'd0;
reg endpoint0_ready_q = 1'd0;
reg [1:0] scalar_stage_r0 = 2'd0;
reg [1:0] scalar_stage_r1 = 2'd0;
wire scalar_stream0_transfer;
wire scalar_stream0_ordinal = scalar_stream0_ordinal_q;
wire scalar_stream0_last = (scalar_stream0_transfer & ($unsigned(scalar_stream0_ordinal) == $unsigned(1'd1)));
wire scalar_stream1_context = scalar_stream1_context_q;
wire scalar_entry_available;
wire scalar_accept_0;
wire scalar_accept_1;
wire blk27000000_r0_live = (blk27000000_r0_token_q | scalar_accept_0);
wire blk27000000_r0_c0_active = (blk27000000_r0_live & (!(|scalar_stage_r0)));
wire blk27000000_r0_c1_active = (blk27000000_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk27000000_r0_c2_active = (blk27000000_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk27000000_r0_c3_active = (blk27000000_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk27000000_r1_live = (blk27000000_r1_token_q | scalar_accept_1);
wire blk27000000_r1_c0_active = (blk27000000_r1_live & (!(|scalar_stage_r1)));
wire blk27000000_r1_c1_active = (blk27000000_r1_live & ($unsigned({{62{1'b0}}, scalar_stage_r1}) == $unsigned(64'd1)));
wire blk27000000_r1_c2_active = (blk27000000_r1_live & ($unsigned({{62{1'b0}}, scalar_stage_r1}) == $unsigned(64'd2)));
wire blk27000000_r1_c3_active = (blk27000000_r1_live & ($unsigned({{62{1'b0}}, scalar_stage_r1}) == $unsigned(64'd3)));
wire blk27000000_r0_c0_preferred = (blk27000000_r0_c0_active & (!(((!($unsigned(1'd1) < $unsigned(scalar_retire_ctx_q))) & scalar_retire_ctx_q) & blk27000000_r1_c0_active)));
wire blk27000000_r1_c0_preferred = (blk27000000_r1_c0_active & (!(((!scalar_retire_ctx_q) | ($unsigned(1'd1) < $unsigned(scalar_retire_ctx_q))) & blk27000000_r0_c0_active)));
wire blk27000000_r1_c0_selected;
wire blk27000000_r0_c1_preferred = (blk27000000_r0_c1_active & (!(((!($unsigned(1'd1) < $unsigned(scalar_retire_ctx_q))) & scalar_retire_ctx_q) & blk27000000_r1_c1_active)));
wire blk27000000_r1_c1_preferred = (blk27000000_r1_c1_active & (!(((!scalar_retire_ctx_q) | ($unsigned(1'd1) < $unsigned(scalar_retire_ctx_q))) & blk27000000_r0_c1_active)));
wire blk27000000_r1_c1_selected;
wire blk27000000_r0_c2_preferred = ((blk27000000_r0_c2_active & ((!scalar_retire_ctx_q) & (!scalar_stream1_context))) & (!(((!($unsigned(1'd1) < $unsigned(scalar_retire_ctx_q))) & scalar_retire_ctx_q) & (blk27000000_r1_c2_active & (($unsigned(scalar_retire_ctx_q) == $unsigned(1'd1)) & ($unsigned(scalar_stream1_context) == $unsigned(1'd1)))))));
wire blk27000000_r0_c2_ready = (stream_pin_endpoint1_r0_available & ((!scalar_retire_ctx_q) & (!scalar_stream1_context)));
wire blk27000000_r1_c2_preferred = ((blk27000000_r1_c2_active & (($unsigned(scalar_retire_ctx_q) == $unsigned(1'd1)) & ($unsigned(scalar_stream1_context) == $unsigned(1'd1)))) & (!((blk27000000_r0_c2_active & (!scalar_retire_ctx_q)) & (!scalar_stream1_context))));
wire blk27000000_r1_c2_selected;
wire blk27000000_r1_c2_ready = (stream_pin_endpoint1_r1_available & (($unsigned(scalar_retire_ctx_q) == $unsigned(1'd1)) & ($unsigned(scalar_stream1_context) == $unsigned(1'd1))));
wire blk27000000_r0_c3_preferred = (blk27000000_r0_c3_active & (!(((!($unsigned(1'd1) < $unsigned(scalar_retire_ctx_q))) & scalar_retire_ctx_q) & blk27000000_r1_c3_active)));
wire blk27000000_r1_c3_preferred = (blk27000000_r1_c3_active & (!(((!scalar_retire_ctx_q) | ($unsigned(1'd1) < $unsigned(scalar_retire_ctx_q))) & blk27000000_r0_c3_active)));
wire blk27000000_r0_c0_commit;
wire blk27000000_r1_c0_commit;
wire blk27000000_r0_c1_commit;
wire blk27000000_r1_c1_commit;
wire blk27000000_r0_c2_commit = (blk27000000_r0_c2_preferred & blk27000000_r0_c2_ready);
wire blk27000000_r1_c2_commit = (blk27000000_r1_c2_selected & blk27000000_r1_c2_ready);
wire blk27000000_c2_commit = (blk27000000_r0_c2_commit | blk27000000_r1_c2_commit);
wire blk27000000_live = (blk27000000_r0_live | blk27000000_r1_live);
wire blk27000000_r0_grant = ((((blk27000000_r0_live & ((!blk27000000_r0_c0_active) | blk27000000_r0_c0_preferred)) & ((!blk27000000_r0_c1_active) | blk27000000_r0_c1_preferred)) & ((!blk27000000_r0_c2_active) | blk27000000_r0_c2_preferred)) & ((!blk27000000_r0_c3_active) | blk27000000_r0_c3_preferred));
wire blk27000000_r1_c0_grant = (!blk27000000_r0_c0_preferred);
wire blk27000000_r1_c1_grant = (!blk27000000_r0_c1_preferred);
wire blk27000000_r1_c2_grant = (!blk27000000_r0_c2_preferred);
wire blk27000000_r1_c3_grant = (!blk27000000_r0_c3_preferred);
wire blk27000000_r1_grant = ((((blk27000000_r1_live & ((!blk27000000_r1_c0_active) | (blk27000000_r1_c0_grant & blk27000000_r1_c0_preferred))) & ((!blk27000000_r1_c1_active) | (blk27000000_r1_c1_grant & blk27000000_r1_c1_preferred))) & ((!blk27000000_r1_c2_active) | (blk27000000_r1_c2_grant & blk27000000_r1_c2_preferred))) & ((!blk27000000_r1_c3_active) | (blk27000000_r1_c3_grant & blk27000000_r1_c3_preferred)));
wire blk27000000_r1_take_0 = (blk27000000_r1_c2_commit & ($unsigned(scalar_retire_ctx_q) == $unsigned(1'd1)));
wire blk27000000_take_0 = (blk27000000_r0_c2_commit | blk27000000_r1_take_0);
wire scalar_return = ((scalar_egress_pending_q_r0 & stream_pin_endpoint1_r0_drained) | (scalar_egress_pending_q_r1 & stream_pin_endpoint1_r1_drained));
wire launch_ctx_q = launch_ctx_q_q;
wire service_reissue = (control_pin_launch_level & (scalar_entry_available & (!service_reissue_gap_q)));
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_take_r1;
wire stream_capture_b0_c0_p0_ready_r1 = (stream_capture_b0_c0_p0_full_r1 | stream_capture_b0_c0_p0_take_r1);
wire blk27000000_pop_4100_accept = (stream_capture_b0_c0_p0_take_r0 | stream_capture_b0_c0_p0_take_r1);
wire stream_capture_b0_c0_p0_write = (((blk27000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | (blk27000000_r1_c0_commit & (!(stream_capture_b0_c0_p0_full_r1 | stream_capture_b0_c0_p0_take_r1)))) | (stream_capture_b0_c0_p0_take_r0 | stream_capture_b0_c0_p0_take_r1));
wire stream_capture_b0_c0_p0_context = ((stream_capture_b0_c0_p0_take_r0 | stream_capture_b0_c0_p0_take_r1) ? stream_capture_b0_c0_p0_take_r1 : blk27000000_r1_c0_selected);
wire stream_capture_b0_c1_p0_take_r0;
wire stream_capture_b0_c1_p0_ready_r0 = (stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0);
wire stream_capture_b0_c1_p0_take_r1;
wire stream_capture_b0_c1_p0_ready_r1 = (stream_capture_b0_c1_p0_full_r1 | stream_capture_b0_c1_p0_take_r1);
wire blk27000000_pop_4101_accept = (stream_capture_b0_c1_p0_take_r0 | stream_capture_b0_c1_p0_take_r1);
wire stream_capture_b0_c1_p0_write = (((blk27000000_r0_c1_commit & (!(stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0))) | (blk27000000_r1_c1_commit & (!(stream_capture_b0_c1_p0_full_r1 | stream_capture_b0_c1_p0_take_r1)))) | (stream_capture_b0_c1_p0_take_r0 | stream_capture_b0_c1_p0_take_r1));
wire stream_capture_b0_c1_p0_context = ((stream_capture_b0_c1_p0_take_r0 | stream_capture_b0_c1_p0_take_r1) ? stream_capture_b0_c1_p0_take_r1 : blk27000000_r1_c1_selected);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire [15:0] stream_payload_b0_c2_p1_r0_f0;
wire [15:0] stream_payload_b0_c2_p1_r0_f1;
wire [15:0] stream_payload_b0_c2_p1_r0_f2;
wire [15:0] stream_payload_b0_c2_p1_r0_f3;
wire endpoint1_r0_publication = (!stream_publication_p1_context_q);
wire [15:0] stream_payload_b0_c2_p1_r1_f0;
wire [15:0] stream_payload_b0_c2_p1_r1_f1;
wire [15:0] stream_payload_b0_c2_p1_r1_f2;
wire [15:0] stream_payload_b0_c2_p1_r1_f3;
wire endpoint1_r1_publication = ($unsigned(stream_publication_p1_context_q) == $unsigned(1'd1));
wire [15:0] blk27000000_write_1_0_4100_data = stream_pin_endpoint0_ingress0[15:0];
wire [15:0] blk27000000_write_1_0_4099_data = stream_pin_endpoint0_ingress1[15:0];
wire [15:0] blk27000000_write_1_1_4101_data = stream_pin_endpoint0_ingress0[15:0];
wire [15:0] blk27000000_write_1_1_4098_data = stream_pin_endpoint0_ingress1[15:0];
wire arch_r4100_c0_we = (stream_capture_b0_c0_p0_write & (!stream_capture_b0_c0_p0_context));
wire arch_r4100_c1_we = (stream_capture_b0_c0_p0_write & ($unsigned(stream_capture_b0_c0_p0_context) == $unsigned(1'd1)));
wire arch_r4099_c0_we = (stream_capture_b0_c0_p0_write & (!stream_capture_b0_c0_p0_context));
wire arch_r4099_c1_we = (stream_capture_b0_c0_p0_write & ($unsigned(stream_capture_b0_c0_p0_context) == $unsigned(1'd1)));
wire arch_r4101_c0_we = (stream_capture_b0_c1_p0_write & (!stream_capture_b0_c1_p0_context));
wire arch_r4101_c1_we = (stream_capture_b0_c1_p0_write & ($unsigned(stream_capture_b0_c1_p0_context) == $unsigned(1'd1)));
wire arch_r4098_c0_we = (stream_capture_b0_c1_p0_write & (!stream_capture_b0_c1_p0_context));
wire arch_r4098_c1_we = (stream_capture_b0_c1_p0_write & ($unsigned(stream_capture_b0_c1_p0_context) == $unsigned(1'd1)));
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [15:0] arch_r4098 [0:1];
initial arch_r4098[0] = 0;
initial arch_r4098[1] = 0;
reg [15:0] arch_r4099 [0:1];
initial arch_r4099[0] = 0;
initial arch_r4099[1] = 0;
reg [15:0] arch_r4100 [0:1];
initial arch_r4100[0] = 0;
initial arch_r4100[1] = 0;
reg [15:0] arch_r4101 [0:1];
initial arch_r4101[0] = 0;
initial arch_r4101[1] = 0;

assign stream_pin_endpoint0_available = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_handshake;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = stream_pin_endpoint0_ingress0;
assign stream_pin_endpoint0_field1 = stream_pin_endpoint0_ingress1;
assign stream_pin_endpoint1_r0_consume = 1'd0;
assign stream_pin_endpoint1_r0_ready = 1'd0;
assign stream_pin_endpoint1_r0_reserved = 1'd0;
assign stream_pin_endpoint1_r0_quota = blk27000000_r0_c2_preferred;
assign stream_pin_endpoint1_r0_enqueue = blk27000000_r0_c2_commit;
assign stream_pin_endpoint1_r0_release = 1'd0;
assign stream_pin_endpoint1_r0_publication = endpoint1_r0_publication;
assign stream_pin_endpoint1_r0_field0 = stream_payload_b0_c2_p1_r0_f0;
assign stream_pin_endpoint1_r0_field1 = stream_payload_b0_c2_p1_r0_f1;
assign stream_pin_endpoint1_r0_field2 = stream_payload_b0_c2_p1_r0_f2;
assign stream_pin_endpoint1_r0_field3 = stream_payload_b0_c2_p1_r0_f3;
assign stream_pin_endpoint1_r1_consume = 1'd0;
assign stream_pin_endpoint1_r1_ready = 1'd0;
assign stream_pin_endpoint1_r1_reserved = 1'd0;
assign stream_pin_endpoint1_r1_quota = blk27000000_r1_c2_selected;
assign stream_pin_endpoint1_r1_enqueue = blk27000000_r1_c2_commit;
assign stream_pin_endpoint1_r1_release = 1'd0;
assign stream_pin_endpoint1_r1_publication = endpoint1_r1_publication;
assign stream_pin_endpoint1_r1_field0 = stream_payload_b0_c2_p1_r1_f0;
assign stream_pin_endpoint1_r1_field1 = stream_payload_b0_c2_p1_r1_f1;
assign stream_pin_endpoint1_r1_field2 = stream_payload_b0_c2_p1_r1_f2;
assign stream_pin_endpoint1_r1_field3 = stream_payload_b0_c2_p1_r1_f3;
assign scalar_stream0_transfer = (blk27000000_pop_4100_accept | blk27000000_pop_4101_accept);
assign scalar_entry_available = (!(((blk27000000_r0_token_q | scalar_egress_pending_q_r0) & (!launch_ctx_q)) | ((blk27000000_r1_token_q | scalar_egress_pending_q_r1) & ($unsigned(launch_ctx_q) == $unsigned(1'd1)))));
assign scalar_accept_0 = (service_reissue & (!launch_ctx_q));
assign scalar_accept_1 = (service_reissue & ($unsigned(launch_ctx_q) == $unsigned(1'd1)));
assign blk27000000_r1_c0_selected = (blk27000000_r1_c0_preferred & blk27000000_r1_c0_grant);
assign blk27000000_r1_c1_selected = (blk27000000_r1_c1_preferred & blk27000000_r1_c1_grant);
assign blk27000000_r1_c2_selected = (blk27000000_r1_c2_preferred & blk27000000_r1_c2_grant);
assign blk27000000_r0_c0_commit = (blk27000000_r0_c0_preferred & stream_capture_b0_c0_p0_ready_r0);
assign blk27000000_r1_c0_commit = (blk27000000_r1_c0_selected & stream_capture_b0_c0_p0_ready_r1);
assign blk27000000_r0_c1_commit = (blk27000000_r0_c1_preferred & stream_capture_b0_c1_p0_ready_r0);
assign blk27000000_r1_c1_commit = (blk27000000_r1_c1_selected & stream_capture_b0_c1_p0_ready_r1);
wire blk27000000_r0_step = ((((blk27000000_r0_grant & ((!blk27000000_r0_c0_active) | (blk27000000_r0_c0_preferred & stream_capture_b0_c0_p0_ready_r0))) & ((!blk27000000_r0_c1_active) | (blk27000000_r0_c1_preferred & stream_capture_b0_c1_p0_ready_r0))) & ((!blk27000000_r0_c2_active) | (blk27000000_r0_c2_preferred & blk27000000_r0_c2_ready))) & ((!blk27000000_r0_c3_active) | blk27000000_r0_c3_preferred));
wire blk27000000_r1_step = ((((blk27000000_r1_grant & ((!blk27000000_r1_c0_active) | (blk27000000_r1_c0_preferred & stream_capture_b0_c0_p0_ready_r1))) & ((!blk27000000_r1_c1_active) | (blk27000000_r1_c1_preferred & stream_capture_b0_c1_p0_ready_r1))) & ((!blk27000000_r1_c2_active) | (blk27000000_r1_c2_preferred & blk27000000_r1_c2_ready))) & ((!blk27000000_r1_c3_active) | blk27000000_r1_c3_preferred));
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!(|input_capture_p0_owner_q)));
assign stream_capture_b0_c0_p0_take_r1 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd1)));
assign stream_capture_b0_c1_p0_take_r0 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd2)));
assign stream_capture_b0_c1_p0_take_r1 = (endpoint0_handshake & ($unsigned(input_capture_p0_owner_q) == $unsigned(2'd3)));
wire [1:0] input_capture_p0_next_owner = (((!((((endpoint0_ready & (!endpoint0_handshake)) | ((((!((stream_capture_b0_c0_p0_acquired_q_r0 | stream_capture_b0_c0_p0_take_r0) & (!scalar_accept_0))) & (blk27000000_r0_live | scalar_accept_0)) & (!(scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q))) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk27000000_r0_c2_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) | ((((!((stream_capture_b0_c0_p0_acquired_q_r1 | stream_capture_b0_c0_p0_take_r1) & (!scalar_accept_1))) & (blk27000000_r1_live | scalar_accept_1)) & ($unsigned((scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q)) == $unsigned(1'd1))) & (!(((stream_capture_b0_c0_p0_full_r1 | stream_capture_b0_c0_p0_take_r1) & (!blk27000000_r1_take_0)) | (stream_capture_b0_c0_p0_full_r1 & stream_capture_b0_c0_p0_take_r1))))) | ((((!((stream_capture_b0_c1_p0_acquired_q_r0 | stream_capture_b0_c1_p0_take_r0) & (!scalar_accept_0))) & (blk27000000_r0_live | scalar_accept_0)) & (!(scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q))) & (!(((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk27000000_r0_c2_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0)))))) & ((((!((stream_capture_b0_c1_p0_acquired_q_r1 | stream_capture_b0_c1_p0_take_r1) & (!scalar_accept_1))) & (blk27000000_r1_live | scalar_accept_1)) & ($unsigned((scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q)) == $unsigned(1'd1))) & (!(((stream_capture_b0_c1_p0_full_r1 | stream_capture_b0_c1_p0_take_r1) & (!blk27000000_r1_take_0)) | (stream_capture_b0_c1_p0_full_r1 & stream_capture_b0_c1_p0_take_r1))))) ? 2'd3 : (((!(((endpoint0_ready & (!endpoint0_handshake)) | ((((!((stream_capture_b0_c0_p0_acquired_q_r0 | stream_capture_b0_c0_p0_take_r0) & (!scalar_accept_0))) & (blk27000000_r0_live | scalar_accept_0)) & (!(scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q))) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk27000000_r0_c2_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) | ((((!((stream_capture_b0_c0_p0_acquired_q_r1 | stream_capture_b0_c0_p0_take_r1) & (!scalar_accept_1))) & (blk27000000_r1_live | scalar_accept_1)) & ($unsigned((scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q)) == $unsigned(1'd1))) & (!(((stream_capture_b0_c0_p0_full_r1 | stream_capture_b0_c0_p0_take_r1) & (!blk27000000_r1_take_0)) | (stream_capture_b0_c0_p0_full_r1 & stream_capture_b0_c0_p0_take_r1)))))) & ((((!((stream_capture_b0_c1_p0_acquired_q_r0 | stream_capture_b0_c1_p0_take_r0) & (!scalar_accept_0))) & (blk27000000_r0_live | scalar_accept_0)) & (!(scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q))) & (!(((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk27000000_r0_c2_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0))))) ? 2'd2 : (((!((endpoint0_ready & (!endpoint0_handshake)) | ((((!((stream_capture_b0_c0_p0_acquired_q_r0 | stream_capture_b0_c0_p0_take_r0) & (!scalar_accept_0))) & (blk27000000_r0_live | scalar_accept_0)) & (!(scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q))) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk27000000_r0_c2_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0)))))) & ((((!((stream_capture_b0_c0_p0_acquired_q_r1 | stream_capture_b0_c0_p0_take_r1) & (!scalar_accept_1))) & (blk27000000_r1_live | scalar_accept_1)) & ($unsigned((scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q)) == $unsigned(1'd1))) & (!(((stream_capture_b0_c0_p0_full_r1 | stream_capture_b0_c0_p0_take_r1) & (!blk27000000_r1_take_0)) | (stream_capture_b0_c0_p0_full_r1 & stream_capture_b0_c0_p0_take_r1))))) ? 2'd1 : (((!(endpoint0_ready & (!endpoint0_handshake))) & ((((!((stream_capture_b0_c0_p0_acquired_q_r0 | stream_capture_b0_c0_p0_take_r0) & (!scalar_accept_0))) & (blk27000000_r0_live | scalar_accept_0)) & (!(scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q))) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk27000000_r0_c2_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) ? 2'd0 : input_capture_p0_owner_q))));
assign stream_payload_b0_c2_p1_r0_f0 = arch_r4100[1'd0];
assign stream_payload_b0_c2_p1_r0_f1 = arch_r4099[1'd0];
assign stream_payload_b0_c2_p1_r0_f2 = arch_r4101[1'd0];
assign stream_payload_b0_c2_p1_r0_f3 = arch_r4098[1'd0];
assign stream_payload_b0_c2_p1_r1_f0 = arch_r4100[1'd1];
assign stream_payload_b0_c2_p1_r1_f1 = arch_r4099[1'd1];
assign stream_payload_b0_c2_p1_r1_f2 = arch_r4101[1'd1];
assign stream_payload_b0_c2_p1_r1_f3 = arch_r4098[1'd1];
always @(posedge clk) begin
    if (!rst_n) scalar_stream0_ordinal_q <= 1'd0;
    else scalar_stream0_ordinal_q <= (scalar_stream0_transfer ? (scalar_stream0_last ? 1'd0 : (scalar_stream0_ordinal_q + 1'd1)) : scalar_stream0_ordinal_q);
    if (!rst_n) scalar_stream0_context_q <= 1'd0;
    else scalar_stream0_context_q <= (scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q);
    if (!rst_n) scalar_stream1_context_q <= 1'd0;
    else scalar_stream1_context_q <= (blk27000000_c2_commit ? (($unsigned(scalar_stream1_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream1_context_q + 1'd1)) : scalar_stream1_context_q);
    if (!rst_n) scalar_egress_pending_q_r0 <= 1'd0;
    else scalar_egress_pending_q_r0 <= ((scalar_egress_pending_q_r0 | blk27000000_r0_c2_commit) & (!(scalar_egress_pending_q_r0 & stream_pin_endpoint1_r0_drained)));
    if (!rst_n) scalar_egress_pending_q_r1 <= 1'd0;
    else scalar_egress_pending_q_r1 <= ((scalar_egress_pending_q_r1 | blk27000000_r1_take_0) & (!(scalar_egress_pending_q_r1 & stream_pin_endpoint1_r1_drained)));
    if (!rst_n) stream_publication_p1_context_q <= 1'd0;
    else stream_publication_p1_context_q <= ((((!stream_publication_p1_context_q) & (scalar_egress_pending_q_r0 & stream_pin_endpoint1_r0_drained)) | (($unsigned(stream_publication_p1_context_q) == $unsigned(1'd1)) & (scalar_egress_pending_q_r1 & stream_pin_endpoint1_r1_drained))) ? (($unsigned(stream_publication_p1_context_q) == $unsigned(1'd1)) ? 1'd0 : (stream_publication_p1_context_q + 1'd1)) : stream_publication_p1_context_q);
    if (!rst_n) launch_ctx_q_q <= 1'd0;
    else launch_ctx_q_q <= (service_reissue ? (($unsigned(launch_ctx_q_q) == $unsigned(1'd1)) ? 1'd0 : (launch_ctx_q_q + 1'd1)) : launch_ctx_q_q);
    if (!rst_n) service_reissue_gap_q <= 1'd0;
    else service_reissue_gap_q <= (service_reissue ? 1'd1 : ((!service_reissue_gap_q) ? 1'd0 : (service_reissue_gap_q - 1'd1)));
    if (!rst_n) scalar_retire_ctx_q <= 1'd0;
    else scalar_retire_ctx_q <= (scalar_return ? (($unsigned(scalar_retire_ctx_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_retire_ctx_q + 1'd1)) : scalar_retire_ctx_q);
    if (!rst_n) blk27000000_r0_token_q <= 1'd0;
    else blk27000000_r0_token_q <= ((blk27000000_r0_token_q | scalar_accept_0) & (!blk27000000_r0_c2_commit));
    if (!rst_n) blk27000000_r1_token_q <= 1'd0;
    else blk27000000_r1_token_q <= ((blk27000000_r1_token_q | scalar_accept_1) & (!blk27000000_r1_take_0));
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= (((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk27000000_r0_c2_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q_r0 <= ((stream_capture_b0_c0_p0_acquired_q_r0 | stream_capture_b0_c0_p0_take_r0) & (!scalar_accept_0));
    if (!rst_n) stream_capture_b0_c0_p0_full_r1 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r1 <= (((stream_capture_b0_c0_p0_full_r1 | stream_capture_b0_c0_p0_take_r1) & (!blk27000000_r1_take_0)) | (stream_capture_b0_c0_p0_full_r1 & stream_capture_b0_c0_p0_take_r1));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q_r1 <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q_r1 <= ((stream_capture_b0_c0_p0_acquired_q_r1 | stream_capture_b0_c0_p0_take_r1) & (!scalar_accept_1));
    if (!rst_n) stream_capture_b0_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c1_p0_full_r0 <= (((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk27000000_r0_c2_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0));
    if (!rst_n) stream_capture_b0_c1_p0_acquired_q_r0 <= 1'd0;
    else stream_capture_b0_c1_p0_acquired_q_r0 <= ((stream_capture_b0_c1_p0_acquired_q_r0 | stream_capture_b0_c1_p0_take_r0) & (!scalar_accept_0));
    if (!rst_n) stream_capture_b0_c1_p0_full_r1 <= 1'd0;
    else stream_capture_b0_c1_p0_full_r1 <= (((stream_capture_b0_c1_p0_full_r1 | stream_capture_b0_c1_p0_take_r1) & (!blk27000000_r1_take_0)) | (stream_capture_b0_c1_p0_full_r1 & stream_capture_b0_c1_p0_take_r1));
    if (!rst_n) stream_capture_b0_c1_p0_acquired_q_r1 <= 1'd0;
    else stream_capture_b0_c1_p0_acquired_q_r1 <= ((stream_capture_b0_c1_p0_acquired_q_r1 | stream_capture_b0_c1_p0_take_r1) & (!scalar_accept_1));
    if (!rst_n) input_capture_p0_owner_q <= 2'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= (((((endpoint0_ready & (!endpoint0_handshake)) | ((((!((stream_capture_b0_c0_p0_acquired_q_r0 | stream_capture_b0_c0_p0_take_r0) & (!scalar_accept_0))) & (blk27000000_r0_live | scalar_accept_0)) & (!(scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q))) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk27000000_r0_c2_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) | ((((!((stream_capture_b0_c0_p0_acquired_q_r1 | stream_capture_b0_c0_p0_take_r1) & (!scalar_accept_1))) & (blk27000000_r1_live | scalar_accept_1)) & ($unsigned((scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q)) == $unsigned(1'd1))) & (!(((stream_capture_b0_c0_p0_full_r1 | stream_capture_b0_c0_p0_take_r1) & (!blk27000000_r1_take_0)) | (stream_capture_b0_c0_p0_full_r1 & stream_capture_b0_c0_p0_take_r1))))) | ((((!((stream_capture_b0_c1_p0_acquired_q_r0 | stream_capture_b0_c1_p0_take_r0) & (!scalar_accept_0))) & (blk27000000_r0_live | scalar_accept_0)) & (!(scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q))) & (!(((stream_capture_b0_c1_p0_full_r0 | stream_capture_b0_c1_p0_take_r0) & (!blk27000000_r0_c2_commit)) | (stream_capture_b0_c1_p0_full_r0 & stream_capture_b0_c1_p0_take_r0))))) | ((((!((stream_capture_b0_c1_p0_acquired_q_r1 | stream_capture_b0_c1_p0_take_r1) & (!scalar_accept_1))) & (blk27000000_r1_live | scalar_accept_1)) & ($unsigned((scalar_stream0_last ? (($unsigned(scalar_stream0_context_q) == $unsigned(1'd1)) ? 1'd0 : (scalar_stream0_context_q + 1'd1)) : scalar_stream0_context_q)) == $unsigned(1'd1))) & (!(((stream_capture_b0_c1_p0_full_r1 | stream_capture_b0_c1_p0_take_r1) & (!blk27000000_r1_take_0)) | (stream_capture_b0_c1_p0_full_r1 & stream_capture_b0_c1_p0_take_r1)))));
    if (!rst_n) scalar_stage_r0 <= 2'd0;
    else scalar_stage_r0 <= (blk27000000_r0_c2_commit ? 2'd0 : ((blk27000000_r0_live & (blk27000000_r0_step & (!blk27000000_r0_c2_preferred))) ? (scalar_stage_r0 + 2'd1) : scalar_stage_r0));
    if (!rst_n) scalar_stage_r1 <= 2'd0;
    else scalar_stage_r1 <= (blk27000000_r1_take_0 ? 2'd0 : ((blk27000000_r1_live & (blk27000000_r1_step & (!blk27000000_r1_c2_selected))) ? (scalar_stage_r1 + 2'd1) : scalar_stage_r1));
end

// Architectural write networks (one-hot per context row)

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk27000000_live) begin
        end
        if (blk27000000_take_0) begin
        end
    end
    if (arch_r4098_c0_we) arch_r4098[0] <= blk27000000_write_1_1_4098_data;
    if (arch_r4098_c1_we) arch_r4098[1] <= blk27000000_write_1_1_4098_data;
    if (arch_r4099_c0_we) arch_r4099[0] <= blk27000000_write_1_0_4099_data;
    if (arch_r4099_c1_we) arch_r4099[1] <= blk27000000_write_1_0_4099_data;
    if (arch_r4100_c0_we) arch_r4100[0] <= blk27000000_write_1_0_4100_data;
    if (arch_r4100_c1_we) arch_r4100[1] <= blk27000000_write_1_0_4100_data;
    if (arch_r4101_c0_we) arch_r4101[0] <= blk27000000_write_1_1_4101_data;
    if (arch_r4101_c1_we) arch_r4101[1] <= blk27000000_write_1_1_4101_data;
end

endmodule
