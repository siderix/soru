// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000026_service17_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    input [31:0] in_param_0,
    input in_param_1,
    input in_param_2,
    output stream_pin_endpoint1_available,
    output stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    output stream_pin_endpoint1_drained,
    output stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    input stream_pin_endpoint1_peer,
    output [15:0] stream_pin_endpoint1_field0,
    output [15:0] stream_pin_endpoint1_field1,
    input [15:0] stream_pin_endpoint1_ingress0,
    input [15:0] stream_pin_endpoint1_ingress1,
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
    output [15:0] stream_pin_endpoint2_field0,
    output [15:0] stream_pin_endpoint2_field1,
    output stream_pin_endpoint2_field2,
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
    input stream_pin_endpoint3_available_next,
    output stream_pin_endpoint3_reserved_next,
    output stream_pin_endpoint3_quota_next,
    output [31:0] stream_pin_endpoint3_field0,
    output [31:0] stream_pin_endpoint3_field1,
    output [31:0] stream_pin_endpoint3_field2,
    output [31:0] stream_pin_endpoint3_field3,
    output [31:0] stream_pin_endpoint3_field4,
    output [31:0] stream_pin_endpoint3_field5,
    output [31:0] stream_pin_endpoint3_field6,
    output [31:0] stream_pin_endpoint3_field7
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
    string siderix_input_0;
    string siderix_input_1;
    string siderix_input_2;
    `endif
    `ifdef SIDERIX_OBSERVE
    string siderix_stream_descriptors;
    string siderix_stream_iq;
    string siderix_stream_tx;
    string siderix_stream_events;
    `endif
    (* DONT_TOUCH = "TRUE" *)
reg service0_launch_q = 1'd0;
wire endpoint1_available;
wire endpoint1_handshake;
wire endpoint1_drained;
wire endpoint1_valid;
wire endpoint1_ready;
wire endpoint1_consume;
wire [15:0] endpoint1_field0;
wire [15:0] endpoint1_field1;
wire endpoint0_available;
wire endpoint0_handshake;
wire endpoint0_drained;
wire endpoint0_valid;
wire endpoint0_ready;
wire endpoint0_consume;
wire [31:0] endpoint0_field0;
wire [31:0] endpoint0_field1;
wire [31:0] endpoint0_field2;
wire [31:0] endpoint0_field3;
wire [31:0] endpoint0_field4;
wire [31:0] endpoint0_field5;
wire [31:0] endpoint0_field6;
wire [31:0] endpoint0_field7;
wire [31:0] endpoint0_field8;
wire [31:0] endpoint0_field9;
wire endpoint2_reserved;
wire endpoint2_quota;
wire endpoint2_enqueue;
wire endpoint2_release;
wire endpoint2_publication;
wire endpoint2_reserved_next;
wire endpoint2_quota_next;
wire endpoint2_consume;
wire endpoint2_ready;
wire [15:0] endpoint2_field0;
wire [15:0] endpoint2_field1;
wire endpoint2_field2;
wire endpoint3_reserved;
wire endpoint3_quota;
wire endpoint3_enqueue;
wire endpoint3_release;
wire endpoint3_publication;
wire endpoint3_reserved_next;
wire endpoint3_quota_next;
wire endpoint3_consume;
wire endpoint3_ready;
wire [31:0] endpoint3_field0;
wire [31:0] endpoint3_field1;
wire [31:0] endpoint3_field2;
wire [31:0] endpoint3_field3;
wire [31:0] endpoint3_field4;
wire [31:0] endpoint3_field5;
wire [31:0] endpoint3_field6;
wire [31:0] endpoint3_field7;
assign stream_pin_endpoint1_available = endpoint1_available;
assign stream_pin_endpoint1_handshake = endpoint1_handshake;
assign stream_pin_endpoint1_consume = endpoint1_consume;
assign stream_pin_endpoint1_drained = endpoint1_drained;
assign stream_pin_endpoint1_valid = endpoint1_valid;
assign stream_pin_endpoint1_ready = endpoint1_ready;
assign stream_pin_endpoint1_field0 = endpoint1_field0;
assign stream_pin_endpoint1_field1 = endpoint1_field1;
assign stream_pin_endpoint0_available = endpoint0_available;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_consume;
assign stream_pin_endpoint0_drained = endpoint0_drained;
assign stream_pin_endpoint0_valid = endpoint0_valid;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = endpoint0_field0;
assign stream_pin_endpoint0_field1 = endpoint0_field1;
assign stream_pin_endpoint0_field2 = endpoint0_field2;
assign stream_pin_endpoint0_field3 = endpoint0_field3;
assign stream_pin_endpoint0_field4 = endpoint0_field4;
assign stream_pin_endpoint0_field5 = endpoint0_field5;
assign stream_pin_endpoint0_field6 = endpoint0_field6;
assign stream_pin_endpoint0_field7 = endpoint0_field7;
assign stream_pin_endpoint0_field8 = endpoint0_field8;
assign stream_pin_endpoint0_field9 = endpoint0_field9;
assign stream_pin_endpoint2_consume = endpoint2_consume;
assign stream_pin_endpoint2_ready = endpoint2_ready;
assign stream_pin_endpoint2_reserved = endpoint2_reserved;
assign stream_pin_endpoint2_quota = endpoint2_quota;
assign stream_pin_endpoint2_enqueue = endpoint2_enqueue;
assign stream_pin_endpoint2_release = endpoint2_release;
assign stream_pin_endpoint2_publication = endpoint2_publication;
assign stream_pin_endpoint2_reserved_next = endpoint2_reserved_next;
assign stream_pin_endpoint2_quota_next = endpoint2_quota_next;
assign stream_pin_endpoint2_field0 = endpoint2_field0;
assign stream_pin_endpoint2_field1 = endpoint2_field1;
assign stream_pin_endpoint2_field2 = endpoint2_field2;
assign stream_pin_endpoint3_consume = endpoint3_consume;
assign stream_pin_endpoint3_ready = endpoint3_ready;
assign stream_pin_endpoint3_reserved = endpoint3_reserved;
assign stream_pin_endpoint3_quota = endpoint3_quota;
assign stream_pin_endpoint3_enqueue = endpoint3_enqueue;
assign stream_pin_endpoint3_release = endpoint3_release;
assign stream_pin_endpoint3_publication = endpoint3_publication;
assign stream_pin_endpoint3_reserved_next = endpoint3_reserved_next;
assign stream_pin_endpoint3_quota_next = endpoint3_quota_next;
assign stream_pin_endpoint3_field0 = endpoint3_field0;
assign stream_pin_endpoint3_field1 = endpoint3_field1;
assign stream_pin_endpoint3_field2 = endpoint3_field2;
assign stream_pin_endpoint3_field3 = endpoint3_field3;
assign stream_pin_endpoint3_field4 = endpoint3_field4;
assign stream_pin_endpoint3_field5 = endpoint3_field5;
assign stream_pin_endpoint3_field6 = endpoint3_field6;
assign stream_pin_endpoint3_field7 = endpoint3_field7;
wire endpoint_i0_p1_c0_producer_quota;
wire endpoint_i0_p1_c0_producer_enqueue;
wire endpoint_i0_p1_c0_producer_publication;
wire [15:0] endpoint_i0_p1_c0_producer_field0;
wire [15:0] endpoint_i0_p1_c0_producer_field1;
wire [15:0] endpoint_i0_p1_c0_producer_field2;
wire [15:0] endpoint_i0_p1_c0_producer_field3;
wire endpoint_i0_p1_c1_producer_quota;
wire endpoint_i0_p1_c1_producer_enqueue;
wire endpoint_i0_p1_c1_producer_publication;
wire [15:0] endpoint_i0_p1_c1_producer_field0;
wire [15:0] endpoint_i0_p1_c1_producer_field1;
wire [15:0] endpoint_i0_p1_c1_producer_field2;
wire [15:0] endpoint_i0_p1_c1_producer_field3;
wire [15:0] operator1_endpoint1_ingress0;
wire [15:0] operator1_endpoint1_ingress1;
wire [15:0] operator1_endpoint1_ingress2;
wire [15:0] operator1_endpoint1_ingress3;
wire endpoint_i0_p1_c0_public_peer;
wire endpoint_i0_p1_c0_valid;
wire endpoint_i0_p1_c0_handshake;
wire endpoint_i0_p1_c0_enqueue = endpoint_i0_p1_c0_producer_enqueue;
wire [15:0] endpoint_i0_p1_c0_enqueue_field0 = endpoint_i0_p1_c0_producer_field0;
wire [15:0] endpoint_i0_p1_c0_enqueue_field1 = endpoint_i0_p1_c0_producer_field1;
wire [15:0] endpoint_i0_p1_c0_enqueue_field2 = endpoint_i0_p1_c0_producer_field2;
wire [15:0] endpoint_i0_p1_c0_enqueue_field3 = endpoint_i0_p1_c0_producer_field3;
wire endpoint_i0_p1_c1_valid;
wire endpoint_i0_p1_c1_handshake;
wire endpoint_i0_p1_c1_enqueue = endpoint_i0_p1_c1_producer_enqueue;
wire [15:0] endpoint_i0_p1_c1_enqueue_field0 = endpoint_i0_p1_c1_producer_field0;
wire [15:0] endpoint_i0_p1_c1_enqueue_field1 = endpoint_i0_p1_c1_producer_field1;
wire [15:0] endpoint_i0_p1_c1_enqueue_field2 = endpoint_i0_p1_c1_producer_field2;
wire [15:0] endpoint_i0_p1_c1_enqueue_field3 = endpoint_i0_p1_c1_producer_field3;
wire endpoint_i0_p1_c0_peer = (endpoint_i0_p1_c0_producer_publication & endpoint_i0_p1_c0_public_peer);
wire endpoint_i0_p1_c1_peer = (endpoint_i0_p1_c1_producer_publication & endpoint_i0_p1_c0_public_peer);
wire endpoint_i0_p1_c0_public_valid = (endpoint_i0_p1_c0_valid | endpoint_i0_p1_c1_valid);
wire [15:0] endpoint_i0_p1_c0_field0;
wire [15:0] endpoint_i0_p1_c0_field1;
wire [15:0] endpoint_i0_p1_c0_field2;
wire [15:0] endpoint_i0_p1_c0_field3;
wire [1:0] endpoint_i0_p1_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(64),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint0_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p1_c0_enqueue),
    .pop(endpoint_i0_p1_c0_handshake),
    .din({endpoint_i0_p1_c0_enqueue_field3, endpoint_i0_p1_c0_enqueue_field2, endpoint_i0_p1_c0_enqueue_field1, endpoint_i0_p1_c0_enqueue_field0}),
    .dout({endpoint_i0_p1_c0_field3, endpoint_i0_p1_c0_field2, endpoint_i0_p1_c0_field1, endpoint_i0_p1_c0_field0}),
    .occupancy(endpoint_i0_p1_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p1_c0_enqueue && !endpoint_i0_p1_c0_handshake && endpoint_i0_p1_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i0_p1_c0_occupancy overflow");
`endif
wire [15:0] endpoint_i0_p1_c1_field0;
wire [15:0] endpoint_i0_p1_c1_field1;
wire [15:0] endpoint_i0_p1_c1_field2;
wire [15:0] endpoint_i0_p1_c1_field3;
wire [1:0] endpoint_i0_p1_c1_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(64),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint0_c1_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p1_c1_enqueue),
    .pop(endpoint_i0_p1_c1_handshake),
    .din({endpoint_i0_p1_c1_enqueue_field3, endpoint_i0_p1_c1_enqueue_field2, endpoint_i0_p1_c1_enqueue_field1, endpoint_i0_p1_c1_enqueue_field0}),
    .dout({endpoint_i0_p1_c1_field3, endpoint_i0_p1_c1_field2, endpoint_i0_p1_c1_field1, endpoint_i0_p1_c1_field0}),
    .occupancy(endpoint_i0_p1_c1_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p1_c1_enqueue && !endpoint_i0_p1_c1_handshake && endpoint_i0_p1_c1_occupancy >= 2) $fatal(1, "endpoint endpoint_i0_p1_c1_occupancy overflow");
`endif
assign endpoint_i0_p1_c0_valid = ((|endpoint_i0_p1_c0_occupancy) & endpoint_i0_p1_c0_producer_publication);
wire endpoint_i0_p1_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i0_p1_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i0_p1_c0_producer_quota})));
assign endpoint_i0_p1_c0_handshake = (((|endpoint_i0_p1_c0_occupancy) & endpoint_i0_p1_c0_producer_publication) & endpoint_i0_p1_c0_peer);
wire endpoint_i0_p1_c0_drained = (!(|endpoint_i0_p1_c0_occupancy));
assign endpoint_i0_p1_c1_valid = ((|endpoint_i0_p1_c1_occupancy) & endpoint_i0_p1_c1_producer_publication);
wire endpoint_i0_p1_c1_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i0_p1_c1_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i0_p1_c1_producer_quota})));
assign endpoint_i0_p1_c1_handshake = (((|endpoint_i0_p1_c1_occupancy) & endpoint_i0_p1_c1_producer_publication) & endpoint_i0_p1_c1_peer);
wire endpoint_i0_p1_c1_drained = (!(|endpoint_i0_p1_c1_occupancy));
wire [63:0] endpoint_i0_p1_c0_public_head = ((endpoint_i0_p1_c0_producer_publication ? {endpoint_i0_p1_c0_field3, endpoint_i0_p1_c0_field2, endpoint_i0_p1_c0_field1, endpoint_i0_p1_c0_field0} : 64'd0) | (endpoint_i0_p1_c1_producer_publication ? {endpoint_i0_p1_c1_field3, endpoint_i0_p1_c1_field2, endpoint_i0_p1_c1_field1, endpoint_i0_p1_c1_field0} : 64'd0));
`ifdef SIDERIX_OBSERVE
assign u_rr_f26_i0.siderix_observe = siderix_observe;
assign u_rr_f26_i0.siderix_clock = siderix_clock;
assign u_rr_f26_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f26_i0.siderix_process = {siderix_process, "/0"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f26_i0.siderix_stream_iq = siderix_stream_iq;
always_comb u_rr_f26_i0.siderix_stream_groups = siderix_channel_origin("channel:0", siderix_process);
`endif
wire operator0_endpoint0_available;
wire operator0_endpoint0_handshake;
wire operator0_endpoint0_consume;
wire operator0_endpoint0_drained;
wire operator0_endpoint0_valid;
wire operator0_endpoint0_ready;
wire [15:0] operator0_endpoint0_field0;
wire [15:0] operator0_endpoint0_field1;
wire operator0_endpoint1_r0_consume;
wire operator0_endpoint1_r0_ready;
wire operator0_endpoint1_r0_reserved;
wire operator0_endpoint1_r0_quota;
wire operator0_endpoint1_r0_enqueue;
wire operator0_endpoint1_r0_release;
wire operator0_endpoint1_r0_publication;
wire [15:0] operator0_endpoint1_r0_field0;
wire [15:0] operator0_endpoint1_r0_field1;
wire [15:0] operator0_endpoint1_r0_field2;
wire [15:0] operator0_endpoint1_r0_field3;
wire operator0_endpoint1_r1_consume;
wire operator0_endpoint1_r1_ready;
wire operator0_endpoint1_r1_reserved;
wire operator0_endpoint1_r1_quota;
wire operator0_endpoint1_r1_enqueue;
wire operator0_endpoint1_r1_release;
wire operator0_endpoint1_r1_publication;
wire [15:0] operator0_endpoint1_r1_field0;
wire [15:0] operator0_endpoint1_r1_field1;
wire [15:0] operator0_endpoint1_r1_field2;
wire [15:0] operator0_endpoint1_r1_field3;
siderix_kernel__siderix_operator_f26_d1000000044_service0_start u_rr_f26_i0 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service0_launch_q),
    .stream_pin_endpoint0_available(operator0_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator0_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator0_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator0_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator0_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator0_endpoint0_ready),
    .stream_pin_endpoint0_peer(stream_pin_endpoint1_peer),
    .stream_pin_endpoint0_field0(operator0_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator0_endpoint0_field1),
    .stream_pin_endpoint0_ingress0(stream_pin_endpoint1_ingress0),
    .stream_pin_endpoint0_ingress1(stream_pin_endpoint1_ingress1),
    .stream_pin_endpoint1_r0_available(endpoint_i0_p1_c0_available),
    .stream_pin_endpoint1_r0_handshake(endpoint_i0_p1_c0_handshake),
    .stream_pin_endpoint1_r0_consume(operator0_endpoint1_r0_consume),
    .stream_pin_endpoint1_r0_drained(endpoint_i0_p1_c0_drained),
    .stream_pin_endpoint1_r0_valid(endpoint_i0_p1_c0_valid),
    .stream_pin_endpoint1_r0_ready(operator0_endpoint1_r0_ready),
    .stream_pin_endpoint1_r0_reserved(operator0_endpoint1_r0_reserved),
    .stream_pin_endpoint1_r0_quota(operator0_endpoint1_r0_quota),
    .stream_pin_endpoint1_r0_enqueue(operator0_endpoint1_r0_enqueue),
    .stream_pin_endpoint1_r0_release(operator0_endpoint1_r0_release),
    .stream_pin_endpoint1_r0_publication(operator0_endpoint1_r0_publication),
    .stream_pin_endpoint1_r0_field0(operator0_endpoint1_r0_field0),
    .stream_pin_endpoint1_r0_field1(operator0_endpoint1_r0_field1),
    .stream_pin_endpoint1_r0_field2(operator0_endpoint1_r0_field2),
    .stream_pin_endpoint1_r0_field3(operator0_endpoint1_r0_field3),
    .stream_pin_endpoint1_r1_available(endpoint_i0_p1_c1_available),
    .stream_pin_endpoint1_r1_handshake(endpoint_i0_p1_c1_handshake),
    .stream_pin_endpoint1_r1_consume(operator0_endpoint1_r1_consume),
    .stream_pin_endpoint1_r1_drained(endpoint_i0_p1_c1_drained),
    .stream_pin_endpoint1_r1_valid(endpoint_i0_p1_c1_valid),
    .stream_pin_endpoint1_r1_ready(operator0_endpoint1_r1_ready),
    .stream_pin_endpoint1_r1_reserved(operator0_endpoint1_r1_reserved),
    .stream_pin_endpoint1_r1_quota(operator0_endpoint1_r1_quota),
    .stream_pin_endpoint1_r1_enqueue(operator0_endpoint1_r1_enqueue),
    .stream_pin_endpoint1_r1_release(operator0_endpoint1_r1_release),
    .stream_pin_endpoint1_r1_publication(operator0_endpoint1_r1_publication),
    .stream_pin_endpoint1_r1_field0(operator0_endpoint1_r1_field0),
    .stream_pin_endpoint1_r1_field1(operator0_endpoint1_r1_field1),
    .stream_pin_endpoint1_r1_field2(operator0_endpoint1_r1_field2),
    .stream_pin_endpoint1_r1_field3(operator0_endpoint1_r1_field3)
);
wire process_1_done;
wire process_1_ready;
wire process_1_ret;
`ifdef SIDERIX_OBSERVE
assign u_rr_f26_i1.siderix_observe = siderix_observe;
assign u_rr_f26_i1.siderix_clock = siderix_clock;
assign u_rr_f26_i1.siderix_transcript = siderix_transcript;
always_comb u_rr_f26_i1.siderix_process = {siderix_process, "/1"};
always_comb u_rr_f26_i1.siderix_input_0 = siderix_input_0;
always_comb u_rr_f26_i1.siderix_input_1 = siderix_input_1;
always_comb u_rr_f26_i1.siderix_input_2 = siderix_input_2;
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f26_i1.siderix_stream_descriptors = siderix_stream_descriptors;
always_comb u_rr_f26_i1.siderix_stream_iq = siderix_channel_origin("channel:0", siderix_process);
always_comb u_rr_f26_i1.siderix_stream_tx = siderix_stream_tx;
always_comb u_rr_f26_i1.siderix_stream_events = siderix_stream_events;
`endif
wire operator1_endpoint0_available;
wire operator1_endpoint0_handshake;
wire operator1_endpoint0_consume;
wire operator1_endpoint0_drained;
wire operator1_endpoint0_valid;
wire operator1_endpoint0_ready;
wire [31:0] operator1_endpoint0_field0;
wire [31:0] operator1_endpoint0_field1;
wire [31:0] operator1_endpoint0_field2;
wire [31:0] operator1_endpoint0_field3;
wire [31:0] operator1_endpoint0_field4;
wire [31:0] operator1_endpoint0_field5;
wire [31:0] operator1_endpoint0_field6;
wire [31:0] operator1_endpoint0_field7;
wire [31:0] operator1_endpoint0_field8;
wire [31:0] operator1_endpoint0_field9;
wire operator1_endpoint1_available;
wire operator1_endpoint1_handshake;
wire operator1_endpoint1_consume;
wire operator1_endpoint1_drained;
wire operator1_endpoint1_valid;
wire operator1_endpoint1_ready;
wire [15:0] operator1_endpoint1_field0;
wire [15:0] operator1_endpoint1_field1;
wire [15:0] operator1_endpoint1_field2;
wire [15:0] operator1_endpoint1_field3;
wire operator1_endpoint2_consume;
wire operator1_endpoint2_ready;
wire operator1_endpoint2_reserved;
wire operator1_endpoint2_quota;
wire operator1_endpoint2_enqueue;
wire operator1_endpoint2_release;
wire operator1_endpoint2_publication;
wire operator1_endpoint2_reserved_next;
wire operator1_endpoint2_quota_next;
wire [15:0] operator1_endpoint2_field0;
wire [15:0] operator1_endpoint2_field1;
wire operator1_endpoint2_field2;
wire operator1_endpoint3_consume;
wire operator1_endpoint3_ready;
wire operator1_endpoint3_reserved;
wire operator1_endpoint3_quota;
wire operator1_endpoint3_enqueue;
wire operator1_endpoint3_release;
wire operator1_endpoint3_publication;
wire operator1_endpoint3_reserved_next;
wire operator1_endpoint3_quota_next;
wire [31:0] operator1_endpoint3_field0;
wire [31:0] operator1_endpoint3_field1;
wire [31:0] operator1_endpoint3_field2;
wire [31:0] operator1_endpoint3_field3;
wire [31:0] operator1_endpoint3_field4;
wire [31:0] operator1_endpoint3_field5;
wire [31:0] operator1_endpoint3_field6;
wire [31:0] operator1_endpoint3_field7;
siderix_kernel__tx_timed_f47_component_f26_op1000000047 u_rr_f26_i1 (
    .clk(clk),
    .rst_n(rst_n),
    .start(1'd0),
    .done(process_1_done),
    .ready(process_1_ready),
    .ret(process_1_ret),
    .time_count_arg4(in_param_0),
    .time_valid_arg5(in_param_1),
    .radio_armed_arg6(in_param_2),
    .stream_pin_endpoint0_available(operator1_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator1_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator1_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator1_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator1_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator1_endpoint0_ready),
    .stream_pin_endpoint0_peer(stream_pin_endpoint0_peer),
    .stream_pin_endpoint0_field0(operator1_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator1_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator1_endpoint0_field2),
    .stream_pin_endpoint0_field3(operator1_endpoint0_field3),
    .stream_pin_endpoint0_field4(operator1_endpoint0_field4),
    .stream_pin_endpoint0_field5(operator1_endpoint0_field5),
    .stream_pin_endpoint0_field6(operator1_endpoint0_field6),
    .stream_pin_endpoint0_field7(operator1_endpoint0_field7),
    .stream_pin_endpoint0_field8(operator1_endpoint0_field8),
    .stream_pin_endpoint0_field9(operator1_endpoint0_field9),
    .stream_pin_endpoint0_ingress0(stream_pin_endpoint0_ingress0),
    .stream_pin_endpoint0_ingress1(stream_pin_endpoint0_ingress1),
    .stream_pin_endpoint0_ingress2(stream_pin_endpoint0_ingress2),
    .stream_pin_endpoint0_ingress3(stream_pin_endpoint0_ingress3),
    .stream_pin_endpoint0_ingress4(stream_pin_endpoint0_ingress4),
    .stream_pin_endpoint0_ingress5(stream_pin_endpoint0_ingress5),
    .stream_pin_endpoint0_ingress6(stream_pin_endpoint0_ingress6),
    .stream_pin_endpoint0_ingress7(stream_pin_endpoint0_ingress7),
    .stream_pin_endpoint0_ingress8(stream_pin_endpoint0_ingress8),
    .stream_pin_endpoint0_ingress9(stream_pin_endpoint0_ingress9),
    .stream_pin_endpoint1_available(operator1_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator1_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator1_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator1_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator1_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator1_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i0_p1_c0_public_valid),
    .stream_pin_endpoint1_field0(operator1_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator1_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator1_endpoint1_field2),
    .stream_pin_endpoint1_field3(operator1_endpoint1_field3),
    .stream_pin_endpoint1_ingress0(operator1_endpoint1_ingress0),
    .stream_pin_endpoint1_ingress1(operator1_endpoint1_ingress1),
    .stream_pin_endpoint1_ingress2(operator1_endpoint1_ingress2),
    .stream_pin_endpoint1_ingress3(operator1_endpoint1_ingress3),
    .stream_pin_endpoint2_available(stream_pin_endpoint2_available),
    .stream_pin_endpoint2_handshake(stream_pin_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator1_endpoint2_consume),
    .stream_pin_endpoint2_drained(stream_pin_endpoint2_drained),
    .stream_pin_endpoint2_valid(stream_pin_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator1_endpoint2_ready),
    .stream_pin_endpoint2_reserved(operator1_endpoint2_reserved),
    .stream_pin_endpoint2_quota(operator1_endpoint2_quota),
    .stream_pin_endpoint2_enqueue(operator1_endpoint2_enqueue),
    .stream_pin_endpoint2_release(operator1_endpoint2_release),
    .stream_pin_endpoint2_publication(operator1_endpoint2_publication),
    .stream_pin_endpoint2_available_next(stream_pin_endpoint2_available_next),
    .stream_pin_endpoint2_reserved_next(operator1_endpoint2_reserved_next),
    .stream_pin_endpoint2_quota_next(operator1_endpoint2_quota_next),
    .stream_pin_endpoint2_field0(operator1_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator1_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator1_endpoint2_field2),
    .stream_pin_endpoint3_available(stream_pin_endpoint3_available),
    .stream_pin_endpoint3_handshake(stream_pin_endpoint3_handshake),
    .stream_pin_endpoint3_consume(operator1_endpoint3_consume),
    .stream_pin_endpoint3_drained(stream_pin_endpoint3_drained),
    .stream_pin_endpoint3_valid(stream_pin_endpoint3_valid),
    .stream_pin_endpoint3_ready(operator1_endpoint3_ready),
    .stream_pin_endpoint3_reserved(operator1_endpoint3_reserved),
    .stream_pin_endpoint3_quota(operator1_endpoint3_quota),
    .stream_pin_endpoint3_enqueue(operator1_endpoint3_enqueue),
    .stream_pin_endpoint3_release(operator1_endpoint3_release),
    .stream_pin_endpoint3_publication(operator1_endpoint3_publication),
    .stream_pin_endpoint3_offer_credit(stream_pin_endpoint3_offer_credit),
    .stream_pin_endpoint3_available_next(stream_pin_endpoint3_available_next),
    .stream_pin_endpoint3_reserved_next(operator1_endpoint3_reserved_next),
    .stream_pin_endpoint3_quota_next(operator1_endpoint3_quota_next),
    .stream_pin_endpoint3_field0(operator1_endpoint3_field0),
    .stream_pin_endpoint3_field1(operator1_endpoint3_field1),
    .stream_pin_endpoint3_field2(operator1_endpoint3_field2),
    .stream_pin_endpoint3_field3(operator1_endpoint3_field3),
    .stream_pin_endpoint3_field4(operator1_endpoint3_field4),
    .stream_pin_endpoint3_field5(operator1_endpoint3_field5),
    .stream_pin_endpoint3_field6(operator1_endpoint3_field6),
    .stream_pin_endpoint3_field7(operator1_endpoint3_field7)
);
assign endpoint_i0_p1_c0_producer_quota = operator0_endpoint1_r0_quota;
assign endpoint_i0_p1_c0_producer_enqueue = operator0_endpoint1_r0_enqueue;
assign endpoint_i0_p1_c0_producer_publication = operator0_endpoint1_r0_publication;
assign endpoint_i0_p1_c0_producer_field0 = operator0_endpoint1_r0_field0;
assign endpoint_i0_p1_c0_producer_field1 = operator0_endpoint1_r0_field1;
assign endpoint_i0_p1_c0_producer_field2 = operator0_endpoint1_r0_field2;
assign endpoint_i0_p1_c0_producer_field3 = operator0_endpoint1_r0_field3;
assign endpoint_i0_p1_c1_producer_quota = operator0_endpoint1_r1_quota;
assign endpoint_i0_p1_c1_producer_enqueue = operator0_endpoint1_r1_enqueue;
assign endpoint_i0_p1_c1_producer_publication = operator0_endpoint1_r1_publication;
assign endpoint_i0_p1_c1_producer_field0 = operator0_endpoint1_r1_field0;
assign endpoint_i0_p1_c1_producer_field1 = operator0_endpoint1_r1_field1;
assign endpoint_i0_p1_c1_producer_field2 = operator0_endpoint1_r1_field2;
assign endpoint_i0_p1_c1_producer_field3 = operator0_endpoint1_r1_field3;
assign operator1_endpoint1_ingress0 = endpoint_i0_p1_c0_public_head[15:0];
assign operator1_endpoint1_ingress1 = endpoint_i0_p1_c0_public_head[31:16];
assign operator1_endpoint1_ingress2 = endpoint_i0_p1_c0_public_head[47:32];
assign operator1_endpoint1_ingress3 = endpoint_i0_p1_c0_public_head[63:48];
assign endpoint_i0_p1_c0_public_peer = operator1_endpoint1_ready;
// Architectural write networks (one-hot per context row)

always @(posedge clk) begin
end
assign endpoint1_available = operator0_endpoint0_available;
assign endpoint1_handshake = operator0_endpoint0_handshake;
assign endpoint1_drained = operator0_endpoint0_drained;
assign endpoint1_valid = operator0_endpoint0_valid;
assign endpoint1_ready = operator0_endpoint0_ready;
assign endpoint1_consume = operator0_endpoint0_consume;
assign endpoint1_field0 = operator0_endpoint0_field0;
assign endpoint1_field1 = operator0_endpoint0_field1;
assign endpoint0_available = operator1_endpoint0_available;
assign endpoint0_handshake = operator1_endpoint0_handshake;
assign endpoint0_drained = operator1_endpoint0_drained;
assign endpoint0_valid = operator1_endpoint0_valid;
assign endpoint0_ready = operator1_endpoint0_ready;
assign endpoint0_consume = operator1_endpoint0_consume;
assign endpoint0_field0 = operator1_endpoint0_field0;
assign endpoint0_field1 = operator1_endpoint0_field1;
assign endpoint0_field2 = operator1_endpoint0_field2;
assign endpoint0_field3 = operator1_endpoint0_field3;
assign endpoint0_field4 = operator1_endpoint0_field4;
assign endpoint0_field5 = operator1_endpoint0_field5;
assign endpoint0_field6 = operator1_endpoint0_field6;
assign endpoint0_field7 = operator1_endpoint0_field7;
assign endpoint0_field8 = operator1_endpoint0_field8;
assign endpoint0_field9 = operator1_endpoint0_field9;
assign endpoint2_reserved = operator1_endpoint2_reserved;
assign endpoint2_quota = operator1_endpoint2_quota;
assign endpoint2_enqueue = operator1_endpoint2_enqueue;
assign endpoint2_release = operator1_endpoint2_release;
assign endpoint2_publication = operator1_endpoint2_publication;
assign endpoint2_reserved_next = operator1_endpoint2_reserved_next;
assign endpoint2_quota_next = operator1_endpoint2_quota_next;
assign endpoint2_consume = operator1_endpoint2_consume;
assign endpoint2_ready = operator1_endpoint2_ready;
assign endpoint2_field0 = operator1_endpoint2_field0;
assign endpoint2_field1 = operator1_endpoint2_field1;
assign endpoint2_field2 = operator1_endpoint2_field2;
assign endpoint3_reserved = operator1_endpoint3_reserved;
assign endpoint3_quota = operator1_endpoint3_quota;
assign endpoint3_enqueue = operator1_endpoint3_enqueue;
assign endpoint3_release = operator1_endpoint3_release;
assign endpoint3_publication = operator1_endpoint3_publication;
assign endpoint3_reserved_next = operator1_endpoint3_reserved_next;
assign endpoint3_quota_next = operator1_endpoint3_quota_next;
assign endpoint3_consume = operator1_endpoint3_consume;
assign endpoint3_ready = operator1_endpoint3_ready;
assign endpoint3_field0 = operator1_endpoint3_field0;
assign endpoint3_field1 = operator1_endpoint3_field1;
assign endpoint3_field2 = operator1_endpoint3_field2;
assign endpoint3_field3 = operator1_endpoint3_field3;
assign endpoint3_field4 = operator1_endpoint3_field4;
assign endpoint3_field5 = operator1_endpoint3_field5;
assign endpoint3_field6 = operator1_endpoint3_field6;
assign endpoint3_field7 = operator1_endpoint3_field7;
always @(posedge clk) begin
    if (!rst_n) service0_launch_q <= 1'd0;
    else service0_launch_q <= control_pin_launch_level;
end

endmodule
