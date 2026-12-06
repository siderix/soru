// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000014_service15_start (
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
    input stream_pin_endpoint2_available_next,
    output stream_pin_endpoint2_reserved_next,
    output stream_pin_endpoint2_quota_next,
    output [15:0] stream_pin_endpoint2_field0,
    output [15:0] stream_pin_endpoint2_field1,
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
    output [31:0] stream_pin_endpoint3_field0,
    output [31:0] stream_pin_endpoint3_field1,
    output [31:0] stream_pin_endpoint3_field2,
    output [31:0] stream_pin_endpoint3_field3,
    output [31:0] stream_pin_endpoint3_field4,
    output [31:0] stream_pin_endpoint3_field5,
    output [31:0] stream_pin_endpoint3_field6,
    output [31:0] stream_pin_endpoint3_field7,
    output [31:0] stream_pin_endpoint3_field8,
    output [31:0] stream_pin_endpoint3_field9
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
    string siderix_stream_input;
    string siderix_stream_output;
    string siderix_stream_playout;
    `endif
    (* DONT_TOUCH = "TRUE" *)
reg scope_reset_n_q = 1'd0;
reg reset_admission_ready_q = 1'd0;
reg [1:0] reset_admission_q = 2'd0;
(* DONT_TOUCH = "TRUE" *)
reg service0_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service1_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service2_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service3_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service4_launch_q = 1'd0;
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
wire endpoint1_available;
wire endpoint1_handshake;
wire endpoint1_drained;
wire endpoint1_valid;
wire endpoint1_ready;
wire endpoint1_consume;
wire [15:0] endpoint1_field0;
wire [15:0] endpoint1_field1;
wire [15:0] endpoint1_field2;
wire [15:0] endpoint1_field3;
wire [15:0] endpoint1_field4;
wire [15:0] endpoint1_field5;
wire [15:0] endpoint1_field6;
wire [15:0] endpoint1_field7;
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
wire endpoint3_reserved;
wire endpoint3_quota;
wire endpoint3_enqueue;
wire endpoint3_release;
wire endpoint3_publication;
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
wire [31:0] endpoint3_field8;
wire [31:0] endpoint3_field9;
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
assign stream_pin_endpoint1_available = endpoint1_available;
assign stream_pin_endpoint1_handshake = endpoint1_handshake;
assign stream_pin_endpoint1_consume = endpoint1_consume;
assign stream_pin_endpoint1_drained = endpoint1_drained;
assign stream_pin_endpoint1_valid = endpoint1_valid;
assign stream_pin_endpoint1_ready = endpoint1_ready;
assign stream_pin_endpoint1_field0 = endpoint1_field0;
assign stream_pin_endpoint1_field1 = endpoint1_field1;
assign stream_pin_endpoint1_field2 = endpoint1_field2;
assign stream_pin_endpoint1_field3 = endpoint1_field3;
assign stream_pin_endpoint1_field4 = endpoint1_field4;
assign stream_pin_endpoint1_field5 = endpoint1_field5;
assign stream_pin_endpoint1_field6 = endpoint1_field6;
assign stream_pin_endpoint1_field7 = endpoint1_field7;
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
assign stream_pin_endpoint3_consume = endpoint3_consume;
assign stream_pin_endpoint3_ready = endpoint3_ready;
assign stream_pin_endpoint3_reserved = endpoint3_reserved;
assign stream_pin_endpoint3_quota = endpoint3_quota;
assign stream_pin_endpoint3_enqueue = endpoint3_enqueue;
assign stream_pin_endpoint3_release = endpoint3_release;
assign stream_pin_endpoint3_publication = endpoint3_publication;
assign stream_pin_endpoint3_field0 = endpoint3_field0;
assign stream_pin_endpoint3_field1 = endpoint3_field1;
assign stream_pin_endpoint3_field2 = endpoint3_field2;
assign stream_pin_endpoint3_field3 = endpoint3_field3;
assign stream_pin_endpoint3_field4 = endpoint3_field4;
assign stream_pin_endpoint3_field5 = endpoint3_field5;
assign stream_pin_endpoint3_field6 = endpoint3_field6;
assign stream_pin_endpoint3_field7 = endpoint3_field7;
assign stream_pin_endpoint3_field8 = endpoint3_field8;
assign stream_pin_endpoint3_field9 = endpoint3_field9;
wire [1:0] endpoint_i2_p2_c0_producer_reserved;
wire endpoint_i2_p2_c0_producer_quota;
wire endpoint_i2_p2_c0_producer_enqueue;
wire [23:0] endpoint_i2_p2_c0_producer_field0;
wire [23:0] endpoint_i2_p2_c0_producer_field1;
wire [1:0] endpoint_i2_p2_c0_producer_reserved_next;
wire endpoint_i2_p2_c0_producer_quota_next;
wire endpoint_i4_p1_c0_producer_enqueue;
wire [31:0] endpoint_i4_p1_c0_producer_field0;
wire [31:0] endpoint_i4_p1_c0_producer_field1;
wire endpoint_i0_p1_c0_producer_quota;
wire endpoint_i0_p1_c0_producer_enqueue;
wire [31:0] endpoint_i0_p1_c0_producer_field0;
wire [31:0] endpoint_i0_p1_c0_producer_field1;
wire [31:0] endpoint_i0_p1_c0_producer_field2;
wire [31:0] endpoint_i0_p1_c0_producer_field3;
wire [31:0] endpoint_i0_p1_c0_producer_field4;
wire [31:0] endpoint_i0_p1_c0_producer_field5;
wire [31:0] endpoint_i0_p1_c0_producer_field6;
wire [31:0] endpoint_i0_p1_c0_producer_field7;
wire [31:0] endpoint_i0_p1_c0_producer_field8;
wire [31:0] endpoint_i0_p1_c0_producer_field9;
wire endpoint_i0_p2_c0_producer_quota;
wire endpoint_i0_p2_c0_producer_enqueue;
wire [31:0] endpoint_i0_p2_c0_producer_field0;
wire [31:0] endpoint_i0_p2_c0_producer_field1;
wire [31:0] endpoint_i0_p2_c0_producer_field2;
wire endpoint_i1_p2_c0_producer_quota;
wire endpoint_i1_p2_c0_producer_enqueue;
wire [31:0] endpoint_i1_p2_c0_producer_field0;
wire [31:0] endpoint_i1_p2_c0_producer_field1;
wire [31:0] endpoint_i1_p2_c0_producer_field2;
wire endpoint_i1_p3_c0_producer_reserved;
wire endpoint_i1_p3_c0_producer_quota;
wire endpoint_i1_p3_c0_producer_enqueue;
wire [15:0] endpoint_i1_p3_c0_producer_field0;
wire [15:0] endpoint_i1_p3_c0_producer_field1;
wire endpoint_i0_p2_c0_peer;
wire endpoint_i1_p2_c0_peer;
wire endpoint_i1_p3_c0_peer;
wire endpoint_i0_p1_c0_peer;
wire endpoint_i4_p1_c0_peer;
wire endpoint_i2_p2_c0_peer;
wire endpoint_i2_p2_c0_handshake;
wire endpoint_i2_p2_c0_enqueue = endpoint_i2_p2_c0_producer_enqueue;
wire endpoint_i2_p2_c0_drained = (!(|{{12{1'b0}}, endpoint_i2_p2_c0_producer_reserved}));
wire [23:0] endpoint_i2_p2_c0_enqueue_field0 = endpoint_i2_p2_c0_producer_field0;
wire [23:0] endpoint_i2_p2_c0_enqueue_field1 = endpoint_i2_p2_c0_producer_field1;
wire endpoint_i4_p1_c0_handshake;
wire endpoint_i4_p1_c0_enqueue = endpoint_i4_p1_c0_producer_enqueue;
wire [31:0] endpoint_i4_p1_c0_enqueue_field0 = endpoint_i4_p1_c0_producer_field0;
wire [31:0] endpoint_i4_p1_c0_enqueue_field1 = endpoint_i4_p1_c0_producer_field1;
wire endpoint_i0_p1_c0_handshake;
wire endpoint_i0_p1_c0_enqueue = endpoint_i0_p1_c0_producer_enqueue;
wire [31:0] endpoint_i0_p1_c0_enqueue_field0 = endpoint_i0_p1_c0_producer_field0;
wire [31:0] endpoint_i0_p1_c0_enqueue_field1 = endpoint_i0_p1_c0_producer_field1;
wire [31:0] endpoint_i0_p1_c0_enqueue_field2 = endpoint_i0_p1_c0_producer_field2;
wire [31:0] endpoint_i0_p1_c0_enqueue_field3 = endpoint_i0_p1_c0_producer_field3;
wire [31:0] endpoint_i0_p1_c0_enqueue_field4 = endpoint_i0_p1_c0_producer_field4;
wire [31:0] endpoint_i0_p1_c0_enqueue_field5 = endpoint_i0_p1_c0_producer_field5;
wire [31:0] endpoint_i0_p1_c0_enqueue_field6 = endpoint_i0_p1_c0_producer_field6;
wire [31:0] endpoint_i0_p1_c0_enqueue_field7 = endpoint_i0_p1_c0_producer_field7;
wire [31:0] endpoint_i0_p1_c0_enqueue_field8 = endpoint_i0_p1_c0_producer_field8;
wire [31:0] endpoint_i0_p1_c0_enqueue_field9 = endpoint_i0_p1_c0_producer_field9;
wire endpoint_i0_p2_c0_handshake;
wire endpoint_i0_p2_c0_enqueue = endpoint_i0_p2_c0_producer_enqueue;
wire [31:0] endpoint_i0_p2_c0_enqueue_field0 = endpoint_i0_p2_c0_producer_field0;
wire [31:0] endpoint_i0_p2_c0_enqueue_field1 = endpoint_i0_p2_c0_producer_field1;
wire [31:0] endpoint_i0_p2_c0_enqueue_field2 = endpoint_i0_p2_c0_producer_field2;
wire endpoint_i1_p2_c0_handshake;
wire endpoint_i1_p2_c0_enqueue = endpoint_i1_p2_c0_producer_enqueue;
wire [31:0] endpoint_i1_p2_c0_enqueue_field0 = endpoint_i1_p2_c0_producer_field0;
wire [31:0] endpoint_i1_p2_c0_enqueue_field1 = endpoint_i1_p2_c0_producer_field1;
wire [31:0] endpoint_i1_p2_c0_enqueue_field2 = endpoint_i1_p2_c0_producer_field2;
wire endpoint_i1_p3_c0_handshake;
wire endpoint_i1_p3_c0_enqueue = endpoint_i1_p3_c0_producer_enqueue;
wire endpoint_i1_p3_c0_drained = (!endpoint_i1_p3_c0_producer_reserved);
wire [15:0] endpoint_i1_p3_c0_enqueue_field0 = endpoint_i1_p3_c0_producer_field0;
wire [15:0] endpoint_i1_p3_c0_enqueue_field1 = endpoint_i1_p3_c0_producer_field1;
wire [17:0] endpoint_i2_p2_c0_field0_raw;
wire [23:0] endpoint_i2_p2_c0_field0 = {{6{endpoint_i2_p2_c0_field0_raw[17]}}, endpoint_i2_p2_c0_field0_raw};
wire [17:0] endpoint_i2_p2_c0_field1_raw;
wire [23:0] endpoint_i2_p2_c0_field1 = {{6{endpoint_i2_p2_c0_field1_raw[17]}}, endpoint_i2_p2_c0_field1_raw};
wire [12:0] endpoint_i2_p2_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(36),
    .DEPTH(4096),
    .READ_LATENCY(1),
    .RAM_STYLE("block")
) endpoint0_storage (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .initialize(1'b0),
    .push(endpoint_i2_p2_c0_enqueue),
    .pop(endpoint_i2_p2_c0_handshake),
    .din({endpoint_i2_p2_c0_enqueue_field1[17:0], endpoint_i2_p2_c0_enqueue_field0[17:0]}),
    .dout({endpoint_i2_p2_c0_field1_raw, endpoint_i2_p2_c0_field0_raw}),
    .occupancy(endpoint_i2_p2_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i2_p2_c0_enqueue && !endpoint_i2_p2_c0_handshake && endpoint_i2_p2_c0_occupancy >= 4096) $fatal(1, "endpoint endpoint_i2_p2_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i4_p1_c0_field0;
wire [31:0] endpoint_i4_p1_c0_field1;
wire [1:0] endpoint_i4_p1_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(64),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint1_storage (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .initialize(1'b0),
    .push(endpoint_i4_p1_c0_enqueue),
    .pop(endpoint_i4_p1_c0_handshake),
    .din({endpoint_i4_p1_c0_enqueue_field1, endpoint_i4_p1_c0_enqueue_field0}),
    .dout({endpoint_i4_p1_c0_field1, endpoint_i4_p1_c0_field0}),
    .occupancy(endpoint_i4_p1_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i4_p1_c0_enqueue && !endpoint_i4_p1_c0_handshake && endpoint_i4_p1_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i4_p1_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i0_p1_c0_field0;
wire [31:0] endpoint_i0_p1_c0_field1;
wire [31:0] endpoint_i0_p1_c0_field2;
wire [31:0] endpoint_i0_p1_c0_field3;
wire [31:0] endpoint_i0_p1_c0_field4;
wire [31:0] endpoint_i0_p1_c0_field5;
wire [31:0] endpoint_i0_p1_c0_field6;
wire [31:0] endpoint_i0_p1_c0_field7;
wire [31:0] endpoint_i0_p1_c0_field8;
wire [31:0] endpoint_i0_p1_c0_field9;
wire endpoint_i0_p1_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(320),
    .DEPTH(1),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint2_storage (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .initialize(1'b0),
    .push(endpoint_i0_p1_c0_enqueue),
    .pop(endpoint_i0_p1_c0_handshake),
    .din({endpoint_i0_p1_c0_enqueue_field9, endpoint_i0_p1_c0_enqueue_field8, endpoint_i0_p1_c0_enqueue_field7, endpoint_i0_p1_c0_enqueue_field6, endpoint_i0_p1_c0_enqueue_field5, endpoint_i0_p1_c0_enqueue_field4, endpoint_i0_p1_c0_enqueue_field3, endpoint_i0_p1_c0_enqueue_field2, endpoint_i0_p1_c0_enqueue_field1, endpoint_i0_p1_c0_enqueue_field0}),
    .dout({endpoint_i0_p1_c0_field9, endpoint_i0_p1_c0_field8, endpoint_i0_p1_c0_field7, endpoint_i0_p1_c0_field6, endpoint_i0_p1_c0_field5, endpoint_i0_p1_c0_field4, endpoint_i0_p1_c0_field3, endpoint_i0_p1_c0_field2, endpoint_i0_p1_c0_field1, endpoint_i0_p1_c0_field0}),
    .occupancy(endpoint_i0_p1_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p1_c0_enqueue && !endpoint_i0_p1_c0_handshake && endpoint_i0_p1_c0_occupancy >= 1) $fatal(1, "endpoint endpoint_i0_p1_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i0_p2_c0_field0;
wire [31:0] endpoint_i0_p2_c0_field1;
wire [31:0] endpoint_i0_p2_c0_field2;
wire [1:0] endpoint_i0_p2_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(96),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint3_storage (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .initialize(1'b0),
    .push(endpoint_i0_p2_c0_enqueue),
    .pop(endpoint_i0_p2_c0_handshake),
    .din({endpoint_i0_p2_c0_enqueue_field2, endpoint_i0_p2_c0_enqueue_field1, endpoint_i0_p2_c0_enqueue_field0}),
    .dout({endpoint_i0_p2_c0_field2, endpoint_i0_p2_c0_field1, endpoint_i0_p2_c0_field0}),
    .occupancy(endpoint_i0_p2_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p2_c0_enqueue && !endpoint_i0_p2_c0_handshake && endpoint_i0_p2_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i0_p2_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i1_p2_c0_field0;
wire [31:0] endpoint_i1_p2_c0_field1;
wire [31:0] endpoint_i1_p2_c0_field2;
wire endpoint_i1_p2_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(96),
    .DEPTH(1),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint4_storage (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .initialize(1'b0),
    .push(endpoint_i1_p2_c0_enqueue),
    .pop(endpoint_i1_p2_c0_handshake),
    .din({endpoint_i1_p2_c0_enqueue_field2, endpoint_i1_p2_c0_enqueue_field1, endpoint_i1_p2_c0_enqueue_field0}),
    .dout({endpoint_i1_p2_c0_field2, endpoint_i1_p2_c0_field1, endpoint_i1_p2_c0_field0}),
    .occupancy(endpoint_i1_p2_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i1_p2_c0_enqueue && !endpoint_i1_p2_c0_handshake && endpoint_i1_p2_c0_occupancy >= 1) $fatal(1, "endpoint endpoint_i1_p2_c0_occupancy overflow");
`endif
wire [15:0] endpoint_i1_p3_c0_field0;
wire [15:0] endpoint_i1_p3_c0_field1;
wire [12:0] endpoint_i1_p3_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(4096),
    .READ_LATENCY(1),
    .RAM_STYLE("block")
) endpoint5_storage (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .initialize(1'b0),
    .push(endpoint_i1_p3_c0_enqueue),
    .pop(endpoint_i1_p3_c0_handshake),
    .din({endpoint_i1_p3_c0_enqueue_field1, endpoint_i1_p3_c0_enqueue_field0}),
    .dout({endpoint_i1_p3_c0_field1, endpoint_i1_p3_c0_field0}),
    .occupancy(endpoint_i1_p3_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i1_p3_c0_enqueue && !endpoint_i1_p3_c0_handshake && endpoint_i1_p3_c0_occupancy >= 4096) $fatal(1, "endpoint endpoint_i1_p3_c0_occupancy overflow");
`endif
wire endpoint_i2_p2_c0_valid = (|endpoint_i2_p2_c0_occupancy);
wire endpoint_i2_p2_c0_available = (!($unsigned(((14'd4096 - {{1{1'b0}}, endpoint_i2_p2_c0_occupancy}) - {{12{1'b0}}, endpoint_i2_p2_c0_producer_reserved})) < $unsigned({{13{1'b0}}, endpoint_i2_p2_c0_producer_quota})));
wire endpoint_i2_p2_c0_available_next = (!($unsigned(((14'd4096 - (({{1{1'b0}}, endpoint_i2_p2_c0_occupancy} + {{13{1'b0}}, endpoint_i2_p2_c0_producer_enqueue}) - {{13{1'b0}}, endpoint_i2_p2_c0_handshake})) - {{12{1'b0}}, endpoint_i2_p2_c0_producer_reserved_next})) < $unsigned({{13{1'b0}}, endpoint_i2_p2_c0_producer_quota_next})));
assign endpoint_i2_p2_c0_handshake = ((|endpoint_i2_p2_c0_occupancy) & endpoint_i2_p2_c0_peer);
wire endpoint_i4_p1_c0_valid = (|endpoint_i4_p1_c0_occupancy);
wire endpoint_i4_p1_c0_offer_credit = (|(3'd2 - {{1{1'b0}}, endpoint_i4_p1_c0_occupancy}));
assign endpoint_i4_p1_c0_handshake = ((|endpoint_i4_p1_c0_occupancy) & endpoint_i4_p1_c0_peer);
wire endpoint_i0_p1_c0_available = ((!endpoint_i0_p1_c0_producer_quota) | (!endpoint_i0_p1_c0_occupancy));
assign endpoint_i0_p1_c0_handshake = (endpoint_i0_p1_c0_occupancy & endpoint_i0_p1_c0_peer);
wire endpoint_i0_p2_c0_valid = (|endpoint_i0_p2_c0_occupancy);
wire endpoint_i0_p2_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i0_p2_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i0_p2_c0_producer_quota})));
assign endpoint_i0_p2_c0_handshake = ((|endpoint_i0_p2_c0_occupancy) & endpoint_i0_p2_c0_peer);
wire endpoint_i1_p2_c0_available = ((!endpoint_i1_p2_c0_producer_quota) | (!endpoint_i1_p2_c0_occupancy));
assign endpoint_i1_p2_c0_handshake = (endpoint_i1_p2_c0_occupancy & endpoint_i1_p2_c0_peer);
wire endpoint_i1_p3_c0_valid = (|endpoint_i1_p3_c0_occupancy);
wire endpoint_i1_p3_c0_available = (!($unsigned(((14'd4096 - {{1{1'b0}}, endpoint_i1_p3_c0_occupancy}) - {{13{1'b0}}, endpoint_i1_p3_c0_producer_reserved})) < $unsigned({{13{1'b0}}, endpoint_i1_p3_c0_producer_quota})));
assign endpoint_i1_p3_c0_handshake = ((|endpoint_i1_p3_c0_occupancy) & endpoint_i1_p3_c0_peer);
`ifdef SIDERIX_OBSERVE
assign u_rr_f14_i0.siderix_observe = siderix_observe;
assign u_rr_f14_i0.siderix_clock = siderix_clock;
assign u_rr_f14_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f14_i0.siderix_process = {siderix_process, "/0"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f14_i0.siderix_stream_descriptors = siderix_stream_descriptors;
always_comb u_rr_f14_i0.siderix_stream_order = siderix_channel_origin("channel:2", siderix_process);
always_comb u_rr_f14_i0.siderix_stream_commands = siderix_channel_origin("channel:3", siderix_process);
`endif
wire operator0_endpoint0_available;
wire operator0_endpoint0_handshake;
wire operator0_endpoint0_consume;
wire operator0_endpoint0_drained;
wire operator0_endpoint0_valid;
wire operator0_endpoint0_ready;
wire [31:0] operator0_endpoint0_field0;
wire [31:0] operator0_endpoint0_field1;
wire [31:0] operator0_endpoint0_field2;
wire [31:0] operator0_endpoint0_field3;
wire [31:0] operator0_endpoint0_field4;
wire [31:0] operator0_endpoint0_field5;
wire [31:0] operator0_endpoint0_field6;
wire [31:0] operator0_endpoint0_field7;
wire [31:0] operator0_endpoint0_field8;
wire [31:0] operator0_endpoint0_field9;
wire operator0_endpoint1_consume;
wire operator0_endpoint1_ready;
wire operator0_endpoint1_reserved;
wire operator0_endpoint1_quota;
wire operator0_endpoint1_enqueue;
wire operator0_endpoint1_release;
wire operator0_endpoint1_publication;
wire [31:0] operator0_endpoint1_field0;
wire [31:0] operator0_endpoint1_field1;
wire [31:0] operator0_endpoint1_field2;
wire [31:0] operator0_endpoint1_field3;
wire [31:0] operator0_endpoint1_field4;
wire [31:0] operator0_endpoint1_field5;
wire [31:0] operator0_endpoint1_field6;
wire [31:0] operator0_endpoint1_field7;
wire [31:0] operator0_endpoint1_field8;
wire [31:0] operator0_endpoint1_field9;
wire operator0_endpoint2_consume;
wire operator0_endpoint2_ready;
wire operator0_endpoint2_reserved;
wire operator0_endpoint2_quota;
wire operator0_endpoint2_enqueue;
wire operator0_endpoint2_release;
wire operator0_endpoint2_publication;
wire [31:0] operator0_endpoint2_field0;
wire [31:0] operator0_endpoint2_field1;
wire [31:0] operator0_endpoint2_field2;
siderix_kernel__siderix_operator_f14_d1000000010_service0_start u_rr_f14_i0 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service0_launch_q),
    .stream_pin_endpoint0_available(operator0_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator0_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator0_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator0_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator0_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator0_endpoint0_ready),
    .stream_pin_endpoint0_peer(stream_pin_endpoint0_peer),
    .stream_pin_endpoint0_field0(operator0_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator0_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator0_endpoint0_field2),
    .stream_pin_endpoint0_field3(operator0_endpoint0_field3),
    .stream_pin_endpoint0_field4(operator0_endpoint0_field4),
    .stream_pin_endpoint0_field5(operator0_endpoint0_field5),
    .stream_pin_endpoint0_field6(operator0_endpoint0_field6),
    .stream_pin_endpoint0_field7(operator0_endpoint0_field7),
    .stream_pin_endpoint0_field8(operator0_endpoint0_field8),
    .stream_pin_endpoint0_field9(operator0_endpoint0_field9),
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
    .stream_pin_endpoint1_available(endpoint_i0_p1_c0_available),
    .stream_pin_endpoint1_handshake(endpoint_i0_p1_c0_handshake),
    .stream_pin_endpoint1_consume(operator0_endpoint1_consume),
    .stream_pin_endpoint1_drained(1'd1),
    .stream_pin_endpoint1_valid(endpoint_i0_p1_c0_occupancy),
    .stream_pin_endpoint1_ready(operator0_endpoint1_ready),
    .stream_pin_endpoint1_reserved(operator0_endpoint1_reserved),
    .stream_pin_endpoint1_quota(operator0_endpoint1_quota),
    .stream_pin_endpoint1_enqueue(operator0_endpoint1_enqueue),
    .stream_pin_endpoint1_release(operator0_endpoint1_release),
    .stream_pin_endpoint1_publication(operator0_endpoint1_publication),
    .stream_pin_endpoint1_field0(operator0_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator0_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator0_endpoint1_field2),
    .stream_pin_endpoint1_field3(operator0_endpoint1_field3),
    .stream_pin_endpoint1_field4(operator0_endpoint1_field4),
    .stream_pin_endpoint1_field5(operator0_endpoint1_field5),
    .stream_pin_endpoint1_field6(operator0_endpoint1_field6),
    .stream_pin_endpoint1_field7(operator0_endpoint1_field7),
    .stream_pin_endpoint1_field8(operator0_endpoint1_field8),
    .stream_pin_endpoint1_field9(operator0_endpoint1_field9),
    .stream_pin_endpoint2_available(endpoint_i0_p2_c0_available),
    .stream_pin_endpoint2_handshake(endpoint_i0_p2_c0_handshake),
    .stream_pin_endpoint2_consume(operator0_endpoint2_consume),
    .stream_pin_endpoint2_drained(1'd1),
    .stream_pin_endpoint2_valid(endpoint_i0_p2_c0_valid),
    .stream_pin_endpoint2_ready(operator0_endpoint2_ready),
    .stream_pin_endpoint2_reserved(operator0_endpoint2_reserved),
    .stream_pin_endpoint2_quota(operator0_endpoint2_quota),
    .stream_pin_endpoint2_enqueue(operator0_endpoint2_enqueue),
    .stream_pin_endpoint2_release(operator0_endpoint2_release),
    .stream_pin_endpoint2_publication(operator0_endpoint2_publication),
    .stream_pin_endpoint2_field0(operator0_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator0_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator0_endpoint2_field2)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f14_i1.siderix_observe = siderix_observe;
assign u_rr_f14_i1.siderix_clock = siderix_clock;
assign u_rr_f14_i1.siderix_transcript = siderix_transcript;
always_comb u_rr_f14_i1.siderix_process = {siderix_process, "/1"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f14_i1.siderix_stream_commands = siderix_channel_origin("channel:3", siderix_process);
always_comb u_rr_f14_i1.siderix_stream_input = siderix_stream_input;
always_comb u_rr_f14_i1.siderix_stream_work = siderix_channel_origin("channel:4", siderix_process);
always_comb u_rr_f14_i1.siderix_stream_bins = siderix_channel_origin("channel:5", siderix_process);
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
wire [15:0] operator1_endpoint1_field4;
wire [15:0] operator1_endpoint1_field5;
wire [15:0] operator1_endpoint1_field6;
wire [15:0] operator1_endpoint1_field7;
wire operator1_endpoint2_consume;
wire operator1_endpoint2_ready;
wire operator1_endpoint2_reserved;
wire operator1_endpoint2_quota;
wire operator1_endpoint2_enqueue;
wire operator1_endpoint2_release;
wire operator1_endpoint2_publication;
wire [31:0] operator1_endpoint2_field0;
wire [31:0] operator1_endpoint2_field1;
wire [31:0] operator1_endpoint2_field2;
wire operator1_endpoint3_consume;
wire operator1_endpoint3_ready;
wire operator1_endpoint3_reserved;
wire operator1_endpoint3_quota;
wire operator1_endpoint3_enqueue;
wire operator1_endpoint3_release;
wire operator1_endpoint3_publication;
wire [15:0] operator1_endpoint3_field0;
wire [15:0] operator1_endpoint3_field1;
siderix_kernel__siderix_operator_f14_d1000000009_service1_start u_rr_f14_i1 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service1_launch_q),
    .stream_pin_endpoint0_available(operator1_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator1_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator1_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator1_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator1_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator1_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i0_p2_c0_valid),
    .stream_pin_endpoint0_field0(operator1_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator1_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator1_endpoint0_field2),
    .stream_pin_endpoint0_ingress0(endpoint_i0_p2_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i0_p2_c0_field1),
    .stream_pin_endpoint0_ingress2(endpoint_i0_p2_c0_field2),
    .stream_pin_endpoint1_available(operator1_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator1_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator1_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator1_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator1_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator1_endpoint1_ready),
    .stream_pin_endpoint1_peer(stream_pin_endpoint1_peer),
    .stream_pin_endpoint1_field0(operator1_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator1_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator1_endpoint1_field2),
    .stream_pin_endpoint1_field3(operator1_endpoint1_field3),
    .stream_pin_endpoint1_field4(operator1_endpoint1_field4),
    .stream_pin_endpoint1_field5(operator1_endpoint1_field5),
    .stream_pin_endpoint1_field6(operator1_endpoint1_field6),
    .stream_pin_endpoint1_field7(operator1_endpoint1_field7),
    .stream_pin_endpoint1_ingress0(stream_pin_endpoint1_ingress0),
    .stream_pin_endpoint1_ingress1(stream_pin_endpoint1_ingress1),
    .stream_pin_endpoint1_ingress2(stream_pin_endpoint1_ingress2),
    .stream_pin_endpoint1_ingress3(stream_pin_endpoint1_ingress3),
    .stream_pin_endpoint1_ingress4(stream_pin_endpoint1_ingress4),
    .stream_pin_endpoint1_ingress5(stream_pin_endpoint1_ingress5),
    .stream_pin_endpoint1_ingress6(stream_pin_endpoint1_ingress6),
    .stream_pin_endpoint1_ingress7(stream_pin_endpoint1_ingress7),
    .stream_pin_endpoint2_available(endpoint_i1_p2_c0_available),
    .stream_pin_endpoint2_handshake(endpoint_i1_p2_c0_handshake),
    .stream_pin_endpoint2_consume(operator1_endpoint2_consume),
    .stream_pin_endpoint2_drained(1'd1),
    .stream_pin_endpoint2_valid(endpoint_i1_p2_c0_occupancy),
    .stream_pin_endpoint2_ready(operator1_endpoint2_ready),
    .stream_pin_endpoint2_reserved(operator1_endpoint2_reserved),
    .stream_pin_endpoint2_quota(operator1_endpoint2_quota),
    .stream_pin_endpoint2_enqueue(operator1_endpoint2_enqueue),
    .stream_pin_endpoint2_release(operator1_endpoint2_release),
    .stream_pin_endpoint2_publication(operator1_endpoint2_publication),
    .stream_pin_endpoint2_field0(operator1_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator1_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator1_endpoint2_field2),
    .stream_pin_endpoint3_available(endpoint_i1_p3_c0_available),
    .stream_pin_endpoint3_handshake(endpoint_i1_p3_c0_handshake),
    .stream_pin_endpoint3_consume(operator1_endpoint3_consume),
    .stream_pin_endpoint3_drained(endpoint_i1_p3_c0_drained),
    .stream_pin_endpoint3_valid(endpoint_i1_p3_c0_valid),
    .stream_pin_endpoint3_ready(operator1_endpoint3_ready),
    .stream_pin_endpoint3_reserved(operator1_endpoint3_reserved),
    .stream_pin_endpoint3_quota(operator1_endpoint3_quota),
    .stream_pin_endpoint3_enqueue(operator1_endpoint3_enqueue),
    .stream_pin_endpoint3_release(operator1_endpoint3_release),
    .stream_pin_endpoint3_publication(operator1_endpoint3_publication),
    .stream_pin_endpoint3_field0(operator1_endpoint3_field0),
    .stream_pin_endpoint3_field1(operator1_endpoint3_field1)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f14_i2.siderix_observe = siderix_observe;
assign u_rr_f14_i2.siderix_clock = siderix_clock;
assign u_rr_f14_i2.siderix_transcript = siderix_transcript;
always_comb u_rr_f14_i2.siderix_process = {siderix_process, "/2"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f14_i2.siderix_stream_commands = siderix_channel_origin("channel:4", siderix_process);
always_comb u_rr_f14_i2.siderix_stream_input = siderix_channel_origin("channel:5", siderix_process);
always_comb u_rr_f14_i2.siderix_stream_samples = siderix_channel_origin("channel:0", siderix_process);
`endif
wire operator2_endpoint0_available;
wire operator2_endpoint0_handshake;
wire operator2_endpoint0_consume;
wire operator2_endpoint0_drained;
wire operator2_endpoint0_valid;
wire operator2_endpoint0_ready;
wire [31:0] operator2_endpoint0_field0;
wire [31:0] operator2_endpoint0_field1;
wire [31:0] operator2_endpoint0_field2;
wire operator2_endpoint1_available;
wire operator2_endpoint1_handshake;
wire operator2_endpoint1_consume;
wire operator2_endpoint1_drained;
wire operator2_endpoint1_valid;
wire operator2_endpoint1_ready;
wire [15:0] operator2_endpoint1_field0;
wire [15:0] operator2_endpoint1_field1;
wire operator2_endpoint2_consume;
wire operator2_endpoint2_ready;
wire [1:0] operator2_endpoint2_reserved;
wire operator2_endpoint2_quota;
wire operator2_endpoint2_enqueue;
wire [1:0] operator2_endpoint2_release;
wire operator2_endpoint2_publication;
wire [1:0] operator2_endpoint2_reserved_next;
wire operator2_endpoint2_quota_next;
wire [23:0] operator2_endpoint2_field0;
wire [23:0] operator2_endpoint2_field1;
siderix_kernel__siderix_operator_f14_d1000000006_service2_start u_rr_f14_i2 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service2_launch_q),
    .stream_pin_endpoint0_available(operator2_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator2_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator2_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator2_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator2_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator2_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i1_p2_c0_occupancy),
    .stream_pin_endpoint0_field0(operator2_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator2_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator2_endpoint0_field2),
    .stream_pin_endpoint0_ingress0(endpoint_i1_p2_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i1_p2_c0_field1),
    .stream_pin_endpoint0_ingress2(endpoint_i1_p2_c0_field2),
    .stream_pin_endpoint1_available(operator2_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator2_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator2_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator2_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator2_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator2_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i1_p3_c0_valid),
    .stream_pin_endpoint1_field0(operator2_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator2_endpoint1_field1),
    .stream_pin_endpoint1_ingress0(endpoint_i1_p3_c0_field0),
    .stream_pin_endpoint1_ingress1(endpoint_i1_p3_c0_field1),
    .stream_pin_endpoint2_available(endpoint_i2_p2_c0_available),
    .stream_pin_endpoint2_handshake(endpoint_i2_p2_c0_handshake),
    .stream_pin_endpoint2_consume(operator2_endpoint2_consume),
    .stream_pin_endpoint2_drained(endpoint_i2_p2_c0_drained),
    .stream_pin_endpoint2_valid(endpoint_i2_p2_c0_valid),
    .stream_pin_endpoint2_ready(operator2_endpoint2_ready),
    .stream_pin_endpoint2_reserved(operator2_endpoint2_reserved),
    .stream_pin_endpoint2_quota(operator2_endpoint2_quota),
    .stream_pin_endpoint2_enqueue(operator2_endpoint2_enqueue),
    .stream_pin_endpoint2_release(operator2_endpoint2_release),
    .stream_pin_endpoint2_publication(operator2_endpoint2_publication),
    .stream_pin_endpoint2_available_next(endpoint_i2_p2_c0_available_next),
    .stream_pin_endpoint2_reserved_next(operator2_endpoint2_reserved_next),
    .stream_pin_endpoint2_quota_next(operator2_endpoint2_quota_next),
    .stream_pin_endpoint2_field0(operator2_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator2_endpoint2_field1)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f14_i3.siderix_observe = siderix_observe;
assign u_rr_f14_i3.siderix_clock = siderix_clock;
assign u_rr_f14_i3.siderix_transcript = siderix_transcript;
always_comb u_rr_f14_i3.siderix_process = {siderix_process, "/3"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f14_i3.siderix_stream_order = siderix_channel_origin("channel:2", siderix_process);
always_comb u_rr_f14_i3.siderix_stream_bins = siderix_channel_origin("channel:1", siderix_process);
always_comb u_rr_f14_i3.siderix_stream_output = siderix_stream_output;
always_comb u_rr_f14_i3.siderix_stream_playout = siderix_stream_playout;
`endif
wire operator3_endpoint0_available;
wire operator3_endpoint0_handshake;
wire operator3_endpoint0_consume;
wire operator3_endpoint0_drained;
wire operator3_endpoint0_valid;
wire operator3_endpoint0_ready;
wire [31:0] operator3_endpoint0_field0;
wire [31:0] operator3_endpoint0_field1;
wire [31:0] operator3_endpoint0_field2;
wire [31:0] operator3_endpoint0_field3;
wire [31:0] operator3_endpoint0_field4;
wire [31:0] operator3_endpoint0_field5;
wire [31:0] operator3_endpoint0_field6;
wire [31:0] operator3_endpoint0_field7;
wire [31:0] operator3_endpoint0_field8;
wire [31:0] operator3_endpoint0_field9;
wire operator3_endpoint1_available;
wire operator3_endpoint1_handshake;
wire operator3_endpoint1_consume;
wire operator3_endpoint1_drained;
wire operator3_endpoint1_valid;
wire operator3_endpoint1_ready;
wire [23:0] operator3_endpoint1_field0;
wire [23:0] operator3_endpoint1_field1;
wire operator3_endpoint2_consume;
wire operator3_endpoint2_ready;
wire operator3_endpoint2_reserved;
wire operator3_endpoint2_quota;
wire operator3_endpoint2_enqueue;
wire operator3_endpoint2_release;
wire operator3_endpoint2_publication;
wire operator3_endpoint2_reserved_next;
wire operator3_endpoint2_quota_next;
wire [15:0] operator3_endpoint2_field0;
wire [15:0] operator3_endpoint2_field1;
wire operator3_endpoint3_consume;
wire operator3_endpoint3_ready;
wire operator3_endpoint3_reserved;
wire operator3_endpoint3_quota;
wire operator3_endpoint3_enqueue;
wire operator3_endpoint3_release;
wire operator3_endpoint3_publication;
wire [31:0] operator3_endpoint3_field0;
wire [31:0] operator3_endpoint3_field1;
wire [31:0] operator3_endpoint3_field2;
wire [31:0] operator3_endpoint3_field3;
wire [31:0] operator3_endpoint3_field4;
wire [31:0] operator3_endpoint3_field5;
wire [31:0] operator3_endpoint3_field6;
wire [31:0] operator3_endpoint3_field7;
wire [31:0] operator3_endpoint3_field8;
wire [31:0] operator3_endpoint3_field9;
siderix_kernel__siderix_operator_f14_d1000000005_service3_start u_rr_f14_i3 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service3_launch_q),
    .stream_pin_endpoint0_available(operator3_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator3_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator3_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator3_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator3_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator3_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i0_p1_c0_occupancy),
    .stream_pin_endpoint0_field0(operator3_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator3_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator3_endpoint0_field2),
    .stream_pin_endpoint0_field3(operator3_endpoint0_field3),
    .stream_pin_endpoint0_field4(operator3_endpoint0_field4),
    .stream_pin_endpoint0_field5(operator3_endpoint0_field5),
    .stream_pin_endpoint0_field6(operator3_endpoint0_field6),
    .stream_pin_endpoint0_field7(operator3_endpoint0_field7),
    .stream_pin_endpoint0_field8(operator3_endpoint0_field8),
    .stream_pin_endpoint0_field9(operator3_endpoint0_field9),
    .stream_pin_endpoint0_ingress0(endpoint_i0_p1_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i0_p1_c0_field1),
    .stream_pin_endpoint0_ingress2(endpoint_i0_p1_c0_field2),
    .stream_pin_endpoint0_ingress3(endpoint_i0_p1_c0_field3),
    .stream_pin_endpoint0_ingress4(endpoint_i0_p1_c0_field4),
    .stream_pin_endpoint0_ingress5(endpoint_i0_p1_c0_field5),
    .stream_pin_endpoint0_ingress6(endpoint_i0_p1_c0_field6),
    .stream_pin_endpoint0_ingress7(endpoint_i0_p1_c0_field7),
    .stream_pin_endpoint0_ingress8(endpoint_i0_p1_c0_field8),
    .stream_pin_endpoint0_ingress9(endpoint_i0_p1_c0_field9),
    .stream_pin_endpoint1_available(operator3_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator3_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator3_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator3_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator3_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator3_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i4_p1_c0_valid),
    .stream_pin_endpoint1_field0(operator3_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator3_endpoint1_field1),
    .stream_pin_endpoint1_ingress0(endpoint_i4_p1_c0_field0),
    .stream_pin_endpoint1_ingress1(endpoint_i4_p1_c0_field1),
    .stream_pin_endpoint2_available(stream_pin_endpoint2_available),
    .stream_pin_endpoint2_handshake(stream_pin_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator3_endpoint2_consume),
    .stream_pin_endpoint2_drained(stream_pin_endpoint2_drained),
    .stream_pin_endpoint2_valid(stream_pin_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator3_endpoint2_ready),
    .stream_pin_endpoint2_reserved(operator3_endpoint2_reserved),
    .stream_pin_endpoint2_quota(operator3_endpoint2_quota),
    .stream_pin_endpoint2_enqueue(operator3_endpoint2_enqueue),
    .stream_pin_endpoint2_release(operator3_endpoint2_release),
    .stream_pin_endpoint2_publication(operator3_endpoint2_publication),
    .stream_pin_endpoint2_available_next(stream_pin_endpoint2_available_next),
    .stream_pin_endpoint2_reserved_next(operator3_endpoint2_reserved_next),
    .stream_pin_endpoint2_quota_next(operator3_endpoint2_quota_next),
    .stream_pin_endpoint2_field0(operator3_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator3_endpoint2_field1),
    .stream_pin_endpoint3_available(stream_pin_endpoint3_available),
    .stream_pin_endpoint3_handshake(stream_pin_endpoint3_handshake),
    .stream_pin_endpoint3_consume(operator3_endpoint3_consume),
    .stream_pin_endpoint3_drained(stream_pin_endpoint3_drained),
    .stream_pin_endpoint3_valid(stream_pin_endpoint3_valid),
    .stream_pin_endpoint3_ready(operator3_endpoint3_ready),
    .stream_pin_endpoint3_reserved(operator3_endpoint3_reserved),
    .stream_pin_endpoint3_quota(operator3_endpoint3_quota),
    .stream_pin_endpoint3_enqueue(operator3_endpoint3_enqueue),
    .stream_pin_endpoint3_release(operator3_endpoint3_release),
    .stream_pin_endpoint3_publication(operator3_endpoint3_publication),
    .stream_pin_endpoint3_field0(operator3_endpoint3_field0),
    .stream_pin_endpoint3_field1(operator3_endpoint3_field1),
    .stream_pin_endpoint3_field2(operator3_endpoint3_field2),
    .stream_pin_endpoint3_field3(operator3_endpoint3_field3),
    .stream_pin_endpoint3_field4(operator3_endpoint3_field4),
    .stream_pin_endpoint3_field5(operator3_endpoint3_field5),
    .stream_pin_endpoint3_field6(operator3_endpoint3_field6),
    .stream_pin_endpoint3_field7(operator3_endpoint3_field7),
    .stream_pin_endpoint3_field8(operator3_endpoint3_field8),
    .stream_pin_endpoint3_field9(operator3_endpoint3_field9)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f14_i4.siderix_observe = siderix_observe;
assign u_rr_f14_i4.siderix_clock = siderix_clock;
assign u_rr_f14_i4.siderix_transcript = siderix_transcript;
always_comb u_rr_f14_i4.siderix_process = {siderix_process, "/4"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f14_i4.siderix_stream_external_2_input = siderix_channel_origin("channel:0", siderix_process);
always_comb u_rr_f14_i4.siderix_stream_external_2_output = siderix_channel_origin("channel:1", siderix_process);
`endif
wire operator4_endpoint0_available;
wire operator4_endpoint0_handshake;
wire operator4_endpoint0_consume;
wire operator4_endpoint0_drained;
wire operator4_endpoint0_valid;
wire operator4_endpoint0_ready;
wire [31:0] operator4_endpoint0_field0;
wire [31:0] operator4_endpoint0_field1;
wire operator4_endpoint1_consume;
wire operator4_endpoint1_ready;
wire operator4_endpoint1_reserved;
wire operator4_endpoint1_quota;
wire operator4_endpoint1_enqueue;
wire operator4_endpoint1_release;
wire operator4_endpoint1_publication;
wire [31:0] operator4_endpoint1_field0;
wire [31:0] operator4_endpoint1_field1;
siderix_kernel__siderix_operator_f14_d1000000011_service4_start u_rr_f14_i4 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service4_launch_q),
    .stream_pin_endpoint0_available(operator4_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator4_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator4_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator4_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator4_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator4_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i2_p2_c0_valid),
    .stream_pin_endpoint0_field0(operator4_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator4_endpoint0_field1),
    .stream_pin_endpoint0_ingress0(endpoint_i2_p2_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i2_p2_c0_field1),
    .stream_pin_endpoint1_available(1'd1),
    .stream_pin_endpoint1_handshake(endpoint_i4_p1_c0_handshake),
    .stream_pin_endpoint1_consume(operator4_endpoint1_consume),
    .stream_pin_endpoint1_drained(1'd1),
    .stream_pin_endpoint1_valid(endpoint_i4_p1_c0_valid),
    .stream_pin_endpoint1_ready(operator4_endpoint1_ready),
    .stream_pin_endpoint1_reserved(operator4_endpoint1_reserved),
    .stream_pin_endpoint1_quota(operator4_endpoint1_quota),
    .stream_pin_endpoint1_enqueue(operator4_endpoint1_enqueue),
    .stream_pin_endpoint1_release(operator4_endpoint1_release),
    .stream_pin_endpoint1_publication(operator4_endpoint1_publication),
    .stream_pin_endpoint1_offer_credit(endpoint_i4_p1_c0_offer_credit),
    .stream_pin_endpoint1_field0(operator4_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator4_endpoint1_field1)
);
assign endpoint_i2_p2_c0_producer_reserved = operator2_endpoint2_reserved;
assign endpoint_i2_p2_c0_producer_quota = operator2_endpoint2_quota;
assign endpoint_i2_p2_c0_producer_enqueue = operator2_endpoint2_enqueue;
assign endpoint_i2_p2_c0_producer_field0 = operator2_endpoint2_field0;
assign endpoint_i2_p2_c0_producer_field1 = operator2_endpoint2_field1;
assign endpoint_i2_p2_c0_producer_reserved_next = operator2_endpoint2_reserved_next;
assign endpoint_i2_p2_c0_producer_quota_next = operator2_endpoint2_quota_next;
assign endpoint_i4_p1_c0_producer_enqueue = operator4_endpoint1_enqueue;
assign endpoint_i4_p1_c0_producer_field0 = operator4_endpoint1_field0;
assign endpoint_i4_p1_c0_producer_field1 = operator4_endpoint1_field1;
assign endpoint_i0_p1_c0_producer_quota = operator0_endpoint1_quota;
assign endpoint_i0_p1_c0_producer_enqueue = operator0_endpoint1_enqueue;
assign endpoint_i0_p1_c0_producer_field0 = operator0_endpoint1_field0;
assign endpoint_i0_p1_c0_producer_field1 = operator0_endpoint1_field1;
assign endpoint_i0_p1_c0_producer_field2 = operator0_endpoint1_field2;
assign endpoint_i0_p1_c0_producer_field3 = operator0_endpoint1_field3;
assign endpoint_i0_p1_c0_producer_field4 = operator0_endpoint1_field4;
assign endpoint_i0_p1_c0_producer_field5 = operator0_endpoint1_field5;
assign endpoint_i0_p1_c0_producer_field6 = operator0_endpoint1_field6;
assign endpoint_i0_p1_c0_producer_field7 = operator0_endpoint1_field7;
assign endpoint_i0_p1_c0_producer_field8 = operator0_endpoint1_field8;
assign endpoint_i0_p1_c0_producer_field9 = operator0_endpoint1_field9;
assign endpoint_i0_p2_c0_producer_quota = operator0_endpoint2_quota;
assign endpoint_i0_p2_c0_producer_enqueue = operator0_endpoint2_enqueue;
assign endpoint_i0_p2_c0_producer_field0 = operator0_endpoint2_field0;
assign endpoint_i0_p2_c0_producer_field1 = operator0_endpoint2_field1;
assign endpoint_i0_p2_c0_producer_field2 = operator0_endpoint2_field2;
assign endpoint_i1_p2_c0_producer_quota = operator1_endpoint2_quota;
assign endpoint_i1_p2_c0_producer_enqueue = operator1_endpoint2_enqueue;
assign endpoint_i1_p2_c0_producer_field0 = operator1_endpoint2_field0;
assign endpoint_i1_p2_c0_producer_field1 = operator1_endpoint2_field1;
assign endpoint_i1_p2_c0_producer_field2 = operator1_endpoint2_field2;
assign endpoint_i1_p3_c0_producer_reserved = operator1_endpoint3_reserved;
assign endpoint_i1_p3_c0_producer_quota = operator1_endpoint3_quota;
assign endpoint_i1_p3_c0_producer_enqueue = operator1_endpoint3_enqueue;
assign endpoint_i1_p3_c0_producer_field0 = operator1_endpoint3_field0;
assign endpoint_i1_p3_c0_producer_field1 = operator1_endpoint3_field1;
assign endpoint_i0_p2_c0_peer = operator1_endpoint0_ready;
assign endpoint_i1_p2_c0_peer = operator2_endpoint0_ready;
assign endpoint_i1_p3_c0_peer = operator2_endpoint1_ready;
assign endpoint_i0_p1_c0_peer = operator3_endpoint0_ready;
assign endpoint_i4_p1_c0_peer = operator3_endpoint1_ready;
assign endpoint_i2_p2_c0_peer = operator4_endpoint0_ready;
// Architectural write networks (one-hot per context row)

always @(posedge clk) begin
end
assign endpoint0_available = operator0_endpoint0_available;
assign endpoint0_handshake = operator0_endpoint0_handshake;
assign endpoint0_drained = operator0_endpoint0_drained;
assign endpoint0_valid = operator0_endpoint0_valid;
assign endpoint0_ready = operator0_endpoint0_ready;
assign endpoint0_consume = operator0_endpoint0_consume;
assign endpoint0_field0 = operator0_endpoint0_field0;
assign endpoint0_field1 = operator0_endpoint0_field1;
assign endpoint0_field2 = operator0_endpoint0_field2;
assign endpoint0_field3 = operator0_endpoint0_field3;
assign endpoint0_field4 = operator0_endpoint0_field4;
assign endpoint0_field5 = operator0_endpoint0_field5;
assign endpoint0_field6 = operator0_endpoint0_field6;
assign endpoint0_field7 = operator0_endpoint0_field7;
assign endpoint0_field8 = operator0_endpoint0_field8;
assign endpoint0_field9 = operator0_endpoint0_field9;
assign endpoint1_available = operator1_endpoint1_available;
assign endpoint1_handshake = operator1_endpoint1_handshake;
assign endpoint1_drained = operator1_endpoint1_drained;
assign endpoint1_valid = operator1_endpoint1_valid;
assign endpoint1_ready = operator1_endpoint1_ready;
assign endpoint1_consume = operator1_endpoint1_consume;
assign endpoint1_field0 = operator1_endpoint1_field0;
assign endpoint1_field1 = operator1_endpoint1_field1;
assign endpoint1_field2 = operator1_endpoint1_field2;
assign endpoint1_field3 = operator1_endpoint1_field3;
assign endpoint1_field4 = operator1_endpoint1_field4;
assign endpoint1_field5 = operator1_endpoint1_field5;
assign endpoint1_field6 = operator1_endpoint1_field6;
assign endpoint1_field7 = operator1_endpoint1_field7;
assign endpoint2_reserved = operator3_endpoint2_reserved;
assign endpoint2_quota = operator3_endpoint2_quota;
assign endpoint2_enqueue = operator3_endpoint2_enqueue;
assign endpoint2_release = operator3_endpoint2_release;
assign endpoint2_publication = operator3_endpoint2_publication;
assign endpoint2_reserved_next = operator3_endpoint2_reserved_next;
assign endpoint2_quota_next = operator3_endpoint2_quota_next;
assign endpoint2_consume = operator3_endpoint2_consume;
assign endpoint2_ready = operator3_endpoint2_ready;
assign endpoint2_field0 = operator3_endpoint2_field0;
assign endpoint2_field1 = operator3_endpoint2_field1;
assign endpoint3_reserved = operator3_endpoint3_reserved;
assign endpoint3_quota = operator3_endpoint3_quota;
assign endpoint3_enqueue = operator3_endpoint3_enqueue;
assign endpoint3_release = operator3_endpoint3_release;
assign endpoint3_publication = operator3_endpoint3_publication;
assign endpoint3_consume = operator3_endpoint3_consume;
assign endpoint3_ready = operator3_endpoint3_ready;
assign endpoint3_field0 = operator3_endpoint3_field0;
assign endpoint3_field1 = operator3_endpoint3_field1;
assign endpoint3_field2 = operator3_endpoint3_field2;
assign endpoint3_field3 = operator3_endpoint3_field3;
assign endpoint3_field4 = operator3_endpoint3_field4;
assign endpoint3_field5 = operator3_endpoint3_field5;
assign endpoint3_field6 = operator3_endpoint3_field6;
assign endpoint3_field7 = operator3_endpoint3_field7;
assign endpoint3_field8 = operator3_endpoint3_field8;
assign endpoint3_field9 = operator3_endpoint3_field9;
always @(posedge clk) begin
    if (!rst_n) scope_reset_n_q <= 1'd0;
    else scope_reset_n_q <= rst_n;
    if (!scope_reset_n_q) reset_admission_ready_q <= 1'd0;
    else reset_admission_ready_q <= (reset_admission_ready_q | ($unsigned(reset_admission_q) == $unsigned(2'd2)));
    if (!scope_reset_n_q) reset_admission_q <= 2'd0;
    else reset_admission_q <= (reset_admission_ready_q ? reset_admission_q : (reset_admission_q + 2'd1));
    if (!scope_reset_n_q) service0_launch_q <= 1'd0;
    else service0_launch_q <= control_pin_launch_level;
    if (!scope_reset_n_q) service1_launch_q <= 1'd0;
    else service1_launch_q <= control_pin_launch_level;
    if (!scope_reset_n_q) service2_launch_q <= 1'd0;
    else service2_launch_q <= control_pin_launch_level;
    if (!scope_reset_n_q) service3_launch_q <= 1'd0;
    else service3_launch_q <= control_pin_launch_level;
    if (!scope_reset_n_q) service4_launch_q <= 1'd0;
    else service4_launch_q <= control_pin_launch_level;
end

endmodule
