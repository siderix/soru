// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000029_service22_start (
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
    output [23:0] stream_pin_endpoint1_field3,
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
    output [7:0] stream_pin_endpoint2_field0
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
    string siderix_stream_iq;
    string siderix_stream_released;
    `endif
    (* DONT_TOUCH = "TRUE" *)
reg service0_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service1_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service2_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service3_launch_q = 1'd0;
wire endpoint0_available;
wire endpoint0_handshake;
wire endpoint0_drained;
wire endpoint0_valid;
wire endpoint0_ready;
wire endpoint0_consume;
wire [23:0] endpoint0_field0;
wire [23:0] endpoint0_field1;
wire [23:0] endpoint0_field2;
wire endpoint1_reserved;
wire endpoint1_quota;
wire endpoint1_enqueue;
wire endpoint1_release;
wire endpoint1_publication;
wire endpoint1_reserved_next;
wire endpoint1_quota_next;
wire endpoint1_consume;
wire endpoint1_ready;
wire [23:0] endpoint1_field0;
wire [23:0] endpoint1_field1;
wire [23:0] endpoint1_field2;
wire [23:0] endpoint1_field3;
wire endpoint2_reserved;
wire endpoint2_quota;
wire endpoint2_enqueue;
wire endpoint2_release;
wire endpoint2_publication;
wire endpoint2_consume;
wire endpoint2_ready;
wire [7:0] endpoint2_field0;
assign stream_pin_endpoint0_available = endpoint0_available;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_consume;
assign stream_pin_endpoint0_drained = endpoint0_drained;
assign stream_pin_endpoint0_valid = endpoint0_valid;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = endpoint0_field0;
assign stream_pin_endpoint0_field1 = endpoint0_field1;
assign stream_pin_endpoint0_field2 = endpoint0_field2;
assign stream_pin_endpoint1_consume = endpoint1_consume;
assign stream_pin_endpoint1_ready = endpoint1_ready;
assign stream_pin_endpoint1_reserved = endpoint1_reserved;
assign stream_pin_endpoint1_quota = endpoint1_quota;
assign stream_pin_endpoint1_enqueue = endpoint1_enqueue;
assign stream_pin_endpoint1_release = endpoint1_release;
assign stream_pin_endpoint1_publication = endpoint1_publication;
assign stream_pin_endpoint1_reserved_next = endpoint1_reserved_next;
assign stream_pin_endpoint1_quota_next = endpoint1_quota_next;
assign stream_pin_endpoint1_field0 = endpoint1_field0;
assign stream_pin_endpoint1_field1 = endpoint1_field1;
assign stream_pin_endpoint1_field2 = endpoint1_field2;
assign stream_pin_endpoint1_field3 = endpoint1_field3;
assign stream_pin_endpoint2_consume = endpoint2_consume;
assign stream_pin_endpoint2_ready = endpoint2_ready;
assign stream_pin_endpoint2_reserved = endpoint2_reserved;
assign stream_pin_endpoint2_quota = endpoint2_quota;
assign stream_pin_endpoint2_enqueue = endpoint2_enqueue;
assign stream_pin_endpoint2_release = endpoint2_release;
assign stream_pin_endpoint2_publication = endpoint2_publication;
assign stream_pin_endpoint2_field0 = endpoint2_field0;
wire endpoint_i0_p1_c0_producer_reserved;
wire endpoint_i0_p1_c0_producer_quota;
wire endpoint_i0_p1_c0_producer_enqueue;
wire [23:0] endpoint_i0_p1_c0_producer_field0;
wire [23:0] endpoint_i0_p1_c0_producer_field1;
wire [23:0] endpoint_i0_p1_c0_producer_field2;
wire endpoint_i0_p1_c0_producer_reserved_next;
wire endpoint_i0_p1_c0_producer_quota_next;
wire endpoint_i0_p2_c0_producer_reserved;
wire endpoint_i0_p2_c0_producer_quota;
wire endpoint_i0_p2_c0_producer_enqueue;
wire [23:0] endpoint_i0_p2_c0_producer_field0;
wire [23:0] endpoint_i0_p2_c0_producer_field1;
wire [23:0] endpoint_i0_p2_c0_producer_field2;
wire endpoint_i0_p2_c0_producer_reserved_next;
wire endpoint_i0_p2_c0_producer_quota_next;
wire endpoint_i0_p3_c0_producer_reserved;
wire endpoint_i0_p3_c0_producer_quota;
wire endpoint_i0_p3_c0_producer_enqueue;
wire [7:0] endpoint_i0_p3_c0_producer_field0;
wire endpoint_i0_p3_c0_producer_reserved_next;
wire endpoint_i0_p3_c0_producer_quota_next;
wire endpoint_i1_p1_c0_producer_reserved;
wire endpoint_i1_p1_c0_producer_quota;
wire endpoint_i1_p1_c0_producer_enqueue;
wire [23:0] endpoint_i1_p1_c0_producer_field0;
wire [23:0] endpoint_i1_p1_c0_producer_field1;
wire [23:0] endpoint_i1_p1_c0_producer_field2;
wire [23:0] endpoint_i1_p1_c0_producer_field3;
wire endpoint_i2_p1_c0_producer_reserved;
wire endpoint_i2_p1_c0_producer_quota;
wire endpoint_i2_p1_c0_producer_enqueue;
wire [23:0] endpoint_i2_p1_c0_producer_field0;
wire [23:0] endpoint_i2_p1_c0_producer_field1;
wire [23:0] endpoint_i2_p1_c0_producer_field2;
wire [23:0] endpoint_i2_p1_c0_producer_field3;
wire endpoint_i0_p1_c0_peer;
wire endpoint_i0_p2_c0_peer;
wire endpoint_i0_p3_c0_peer;
wire endpoint_i1_p1_c0_peer;
wire endpoint_i2_p1_c0_peer;
wire endpoint_i0_p1_c0_handshake;
wire endpoint_i0_p1_c0_enqueue = endpoint_i0_p1_c0_producer_enqueue;
wire endpoint_i0_p1_c0_drained = (!endpoint_i0_p1_c0_producer_reserved);
wire [23:0] endpoint_i0_p1_c0_enqueue_field0 = endpoint_i0_p1_c0_producer_field0;
wire [23:0] endpoint_i0_p1_c0_enqueue_field1 = endpoint_i0_p1_c0_producer_field1;
wire [23:0] endpoint_i0_p1_c0_enqueue_field2 = endpoint_i0_p1_c0_producer_field2;
wire endpoint_i0_p2_c0_handshake;
wire endpoint_i0_p2_c0_enqueue = endpoint_i0_p2_c0_producer_enqueue;
wire endpoint_i0_p2_c0_drained = (!endpoint_i0_p2_c0_producer_reserved);
wire [23:0] endpoint_i0_p2_c0_enqueue_field0 = endpoint_i0_p2_c0_producer_field0;
wire [23:0] endpoint_i0_p2_c0_enqueue_field1 = endpoint_i0_p2_c0_producer_field1;
wire [23:0] endpoint_i0_p2_c0_enqueue_field2 = endpoint_i0_p2_c0_producer_field2;
wire endpoint_i0_p3_c0_handshake;
wire endpoint_i0_p3_c0_enqueue = endpoint_i0_p3_c0_producer_enqueue;
wire endpoint_i0_p3_c0_drained = (!endpoint_i0_p3_c0_producer_reserved);
wire [7:0] endpoint_i0_p3_c0_enqueue_field0 = endpoint_i0_p3_c0_producer_field0;
wire endpoint_i1_p1_c0_handshake;
wire endpoint_i1_p1_c0_enqueue = endpoint_i1_p1_c0_producer_enqueue;
wire endpoint_i1_p1_c0_drained = (!endpoint_i1_p1_c0_producer_reserved);
wire [23:0] endpoint_i1_p1_c0_enqueue_field0 = endpoint_i1_p1_c0_producer_field0;
wire [23:0] endpoint_i1_p1_c0_enqueue_field1 = endpoint_i1_p1_c0_producer_field1;
wire [23:0] endpoint_i1_p1_c0_enqueue_field2 = endpoint_i1_p1_c0_producer_field2;
wire [23:0] endpoint_i1_p1_c0_enqueue_field3 = endpoint_i1_p1_c0_producer_field3;
wire endpoint_i2_p1_c0_handshake;
wire endpoint_i2_p1_c0_enqueue = endpoint_i2_p1_c0_producer_enqueue;
wire endpoint_i2_p1_c0_drained = (!endpoint_i2_p1_c0_producer_reserved);
wire [23:0] endpoint_i2_p1_c0_enqueue_field0 = endpoint_i2_p1_c0_producer_field0;
wire [23:0] endpoint_i2_p1_c0_enqueue_field1 = endpoint_i2_p1_c0_producer_field1;
wire [23:0] endpoint_i2_p1_c0_enqueue_field2 = endpoint_i2_p1_c0_producer_field2;
wire [23:0] endpoint_i2_p1_c0_enqueue_field3 = endpoint_i2_p1_c0_producer_field3;
wire [16:0] endpoint_i0_p1_c0_field0_raw;
wire [23:0] endpoint_i0_p1_c0_field0 = {{7{endpoint_i0_p1_c0_field0_raw[16]}}, endpoint_i0_p1_c0_field0_raw};
wire [16:0] endpoint_i0_p1_c0_field1_raw;
wire [23:0] endpoint_i0_p1_c0_field1 = {{7{endpoint_i0_p1_c0_field1_raw[16]}}, endpoint_i0_p1_c0_field1_raw};
wire [16:0] endpoint_i0_p1_c0_field2_raw;
wire [23:0] endpoint_i0_p1_c0_field2 = {{7{endpoint_i0_p1_c0_field2_raw[16]}}, endpoint_i0_p1_c0_field2_raw};
wire [1:0] endpoint_i0_p1_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(51),
    .DEPTH(3),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint0_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p1_c0_enqueue),
    .pop(endpoint_i0_p1_c0_handshake),
    .din({endpoint_i0_p1_c0_enqueue_field2[16:0], endpoint_i0_p1_c0_enqueue_field1[16:0], endpoint_i0_p1_c0_enqueue_field0[16:0]}),
    .dout({endpoint_i0_p1_c0_field2_raw, endpoint_i0_p1_c0_field1_raw, endpoint_i0_p1_c0_field0_raw}),
    .occupancy(endpoint_i0_p1_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p1_c0_enqueue && !endpoint_i0_p1_c0_handshake && endpoint_i0_p1_c0_occupancy >= 3) $fatal(1, "endpoint endpoint_i0_p1_c0_occupancy overflow");
`endif
wire [16:0] endpoint_i0_p2_c0_field0_raw;
wire [23:0] endpoint_i0_p2_c0_field0 = {{7{endpoint_i0_p2_c0_field0_raw[16]}}, endpoint_i0_p2_c0_field0_raw};
wire [16:0] endpoint_i0_p2_c0_field1_raw;
wire [23:0] endpoint_i0_p2_c0_field1 = {{7{endpoint_i0_p2_c0_field1_raw[16]}}, endpoint_i0_p2_c0_field1_raw};
wire [16:0] endpoint_i0_p2_c0_field2_raw;
wire [23:0] endpoint_i0_p2_c0_field2 = {{7{endpoint_i0_p2_c0_field2_raw[16]}}, endpoint_i0_p2_c0_field2_raw};
wire [1:0] endpoint_i0_p2_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(51),
    .DEPTH(3),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint1_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p2_c0_enqueue),
    .pop(endpoint_i0_p2_c0_handshake),
    .din({endpoint_i0_p2_c0_enqueue_field2[16:0], endpoint_i0_p2_c0_enqueue_field1[16:0], endpoint_i0_p2_c0_enqueue_field0[16:0]}),
    .dout({endpoint_i0_p2_c0_field2_raw, endpoint_i0_p2_c0_field1_raw, endpoint_i0_p2_c0_field0_raw}),
    .occupancy(endpoint_i0_p2_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p2_c0_enqueue && !endpoint_i0_p2_c0_handshake && endpoint_i0_p2_c0_occupancy >= 3) $fatal(1, "endpoint endpoint_i0_p2_c0_occupancy overflow");
`endif
wire endpoint_i0_p3_c0_field0_raw;
wire [7:0] endpoint_i0_p3_c0_field0 = {7'd0, endpoint_i0_p3_c0_field0_raw};
wire [1:0] endpoint_i0_p3_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(3),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint2_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p3_c0_enqueue),
    .pop(endpoint_i0_p3_c0_handshake),
    .din({endpoint_i0_p3_c0_enqueue_field0[0]}),
    .dout({endpoint_i0_p3_c0_field0_raw}),
    .occupancy(endpoint_i0_p3_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p3_c0_enqueue && !endpoint_i0_p3_c0_handshake && endpoint_i0_p3_c0_occupancy >= 3) $fatal(1, "endpoint endpoint_i0_p3_c0_occupancy overflow");
`endif
wire [16:0] endpoint_i1_p1_c0_field0_raw;
wire [23:0] endpoint_i1_p1_c0_field0 = {{7{endpoint_i1_p1_c0_field0_raw[16]}}, endpoint_i1_p1_c0_field0_raw};
wire [16:0] endpoint_i1_p1_c0_field1_raw;
wire [23:0] endpoint_i1_p1_c0_field1 = {{7{endpoint_i1_p1_c0_field1_raw[16]}}, endpoint_i1_p1_c0_field1_raw};
wire [16:0] endpoint_i1_p1_c0_field2_raw;
wire [23:0] endpoint_i1_p1_c0_field2 = {{7{endpoint_i1_p1_c0_field2_raw[16]}}, endpoint_i1_p1_c0_field2_raw};
wire [16:0] endpoint_i1_p1_c0_field3_raw;
wire [23:0] endpoint_i1_p1_c0_field3 = {{7{endpoint_i1_p1_c0_field3_raw[16]}}, endpoint_i1_p1_c0_field3_raw};
wire [1:0] endpoint_i1_p1_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(68),
    .DEPTH(3),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint3_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i1_p1_c0_enqueue),
    .pop(endpoint_i1_p1_c0_handshake),
    .din({endpoint_i1_p1_c0_enqueue_field3[16:0], endpoint_i1_p1_c0_enqueue_field2[16:0], endpoint_i1_p1_c0_enqueue_field1[16:0], endpoint_i1_p1_c0_enqueue_field0[16:0]}),
    .dout({endpoint_i1_p1_c0_field3_raw, endpoint_i1_p1_c0_field2_raw, endpoint_i1_p1_c0_field1_raw, endpoint_i1_p1_c0_field0_raw}),
    .occupancy(endpoint_i1_p1_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i1_p1_c0_enqueue && !endpoint_i1_p1_c0_handshake && endpoint_i1_p1_c0_occupancy >= 3) $fatal(1, "endpoint endpoint_i1_p1_c0_occupancy overflow");
`endif
wire [16:0] endpoint_i2_p1_c0_field0_raw;
wire [23:0] endpoint_i2_p1_c0_field0 = {{7{endpoint_i2_p1_c0_field0_raw[16]}}, endpoint_i2_p1_c0_field0_raw};
wire [16:0] endpoint_i2_p1_c0_field1_raw;
wire [23:0] endpoint_i2_p1_c0_field1 = {{7{endpoint_i2_p1_c0_field1_raw[16]}}, endpoint_i2_p1_c0_field1_raw};
wire [16:0] endpoint_i2_p1_c0_field2_raw;
wire [23:0] endpoint_i2_p1_c0_field2 = {{7{endpoint_i2_p1_c0_field2_raw[16]}}, endpoint_i2_p1_c0_field2_raw};
wire [16:0] endpoint_i2_p1_c0_field3_raw;
wire [23:0] endpoint_i2_p1_c0_field3 = {{7{endpoint_i2_p1_c0_field3_raw[16]}}, endpoint_i2_p1_c0_field3_raw};
wire [1:0] endpoint_i2_p1_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(68),
    .DEPTH(3),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint4_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i2_p1_c0_enqueue),
    .pop(endpoint_i2_p1_c0_handshake),
    .din({endpoint_i2_p1_c0_enqueue_field3[16:0], endpoint_i2_p1_c0_enqueue_field2[16:0], endpoint_i2_p1_c0_enqueue_field1[16:0], endpoint_i2_p1_c0_enqueue_field0[16:0]}),
    .dout({endpoint_i2_p1_c0_field3_raw, endpoint_i2_p1_c0_field2_raw, endpoint_i2_p1_c0_field1_raw, endpoint_i2_p1_c0_field0_raw}),
    .occupancy(endpoint_i2_p1_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i2_p1_c0_enqueue && !endpoint_i2_p1_c0_handshake && endpoint_i2_p1_c0_occupancy >= 3) $fatal(1, "endpoint endpoint_i2_p1_c0_occupancy overflow");
`endif
wire endpoint_i0_p1_c0_valid = (|endpoint_i0_p1_c0_occupancy);
wire endpoint_i0_p1_c0_available = (!($unsigned(((3'd3 - {{1{1'b0}}, endpoint_i0_p1_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p1_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i0_p1_c0_producer_quota})));
wire endpoint_i0_p1_c0_available_next = (!($unsigned(((3'd3 - (({{1{1'b0}}, endpoint_i0_p1_c0_occupancy} + {{2{1'b0}}, endpoint_i0_p1_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i0_p1_c0_handshake})) - {{2{1'b0}}, endpoint_i0_p1_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i0_p1_c0_producer_quota_next})));
assign endpoint_i0_p1_c0_handshake = ((|endpoint_i0_p1_c0_occupancy) & endpoint_i0_p1_c0_peer);
wire endpoint_i0_p2_c0_valid = (|endpoint_i0_p2_c0_occupancy);
wire endpoint_i0_p2_c0_available = (!($unsigned(((3'd3 - {{1{1'b0}}, endpoint_i0_p2_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p2_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i0_p2_c0_producer_quota})));
wire endpoint_i0_p2_c0_available_next = (!($unsigned(((3'd3 - (({{1{1'b0}}, endpoint_i0_p2_c0_occupancy} + {{2{1'b0}}, endpoint_i0_p2_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i0_p2_c0_handshake})) - {{2{1'b0}}, endpoint_i0_p2_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i0_p2_c0_producer_quota_next})));
assign endpoint_i0_p2_c0_handshake = ((|endpoint_i0_p2_c0_occupancy) & endpoint_i0_p2_c0_peer);
wire endpoint_i0_p3_c0_valid = (|endpoint_i0_p3_c0_occupancy);
wire endpoint_i0_p3_c0_available = (!($unsigned(((3'd3 - {{1{1'b0}}, endpoint_i0_p3_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p3_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i0_p3_c0_producer_quota})));
wire endpoint_i0_p3_c0_available_next = (!($unsigned(((3'd3 - (({{1{1'b0}}, endpoint_i0_p3_c0_occupancy} + {{2{1'b0}}, endpoint_i0_p3_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i0_p3_c0_handshake})) - {{2{1'b0}}, endpoint_i0_p3_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i0_p3_c0_producer_quota_next})));
assign endpoint_i0_p3_c0_handshake = ((|endpoint_i0_p3_c0_occupancy) & endpoint_i0_p3_c0_peer);
wire endpoint_i1_p1_c0_valid = (|endpoint_i1_p1_c0_occupancy);
wire endpoint_i1_p1_c0_available = (!($unsigned(((3'd3 - {{1{1'b0}}, endpoint_i1_p1_c0_occupancy}) - {{2{1'b0}}, endpoint_i1_p1_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i1_p1_c0_producer_quota})));
assign endpoint_i1_p1_c0_handshake = ((|endpoint_i1_p1_c0_occupancy) & endpoint_i1_p1_c0_peer);
wire endpoint_i2_p1_c0_valid = (|endpoint_i2_p1_c0_occupancy);
wire endpoint_i2_p1_c0_available = (!($unsigned(((3'd3 - {{1{1'b0}}, endpoint_i2_p1_c0_occupancy}) - {{2{1'b0}}, endpoint_i2_p1_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i2_p1_c0_producer_quota})));
assign endpoint_i2_p1_c0_handshake = ((|endpoint_i2_p1_c0_occupancy) & endpoint_i2_p1_c0_peer);
`ifdef SIDERIX_OBSERVE
assign u_rr_f29_i0.siderix_observe = siderix_observe;
assign u_rr_f29_i0.siderix_clock = siderix_clock;
assign u_rr_f29_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f29_i0.siderix_process = {siderix_process, "/0"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f29_i0.siderix_stream_transfers = siderix_stream_transfers;
always_comb u_rr_f29_i0.siderix_stream_slot0 = siderix_channel_origin("channel:0", siderix_process);
always_comb u_rr_f29_i0.siderix_stream_slot1 = siderix_channel_origin("channel:1", siderix_process);
always_comb u_rr_f29_i0.siderix_stream_order = siderix_channel_origin("channel:2", siderix_process);
`endif
wire operator0_endpoint0_available;
wire operator0_endpoint0_handshake;
wire operator0_endpoint0_consume;
wire operator0_endpoint0_drained;
wire operator0_endpoint0_valid;
wire operator0_endpoint0_ready;
wire [23:0] operator0_endpoint0_field0;
wire [23:0] operator0_endpoint0_field1;
wire [23:0] operator0_endpoint0_field2;
wire operator0_endpoint1_consume;
wire operator0_endpoint1_ready;
wire operator0_endpoint1_reserved;
wire operator0_endpoint1_quota;
wire operator0_endpoint1_enqueue;
wire operator0_endpoint1_release;
wire operator0_endpoint1_publication;
wire operator0_endpoint1_reserved_next;
wire operator0_endpoint1_quota_next;
wire [23:0] operator0_endpoint1_field0;
wire [23:0] operator0_endpoint1_field1;
wire [23:0] operator0_endpoint1_field2;
wire operator0_endpoint2_consume;
wire operator0_endpoint2_ready;
wire operator0_endpoint2_reserved;
wire operator0_endpoint2_quota;
wire operator0_endpoint2_enqueue;
wire operator0_endpoint2_release;
wire operator0_endpoint2_publication;
wire operator0_endpoint2_reserved_next;
wire operator0_endpoint2_quota_next;
wire [23:0] operator0_endpoint2_field0;
wire [23:0] operator0_endpoint2_field1;
wire [23:0] operator0_endpoint2_field2;
wire operator0_endpoint3_consume;
wire operator0_endpoint3_ready;
wire operator0_endpoint3_reserved;
wire operator0_endpoint3_quota;
wire operator0_endpoint3_enqueue;
wire operator0_endpoint3_release;
wire operator0_endpoint3_publication;
wire operator0_endpoint3_reserved_next;
wire operator0_endpoint3_quota_next;
wire [7:0] operator0_endpoint3_field0;
siderix_kernel__siderix_operator_f29_d1000000041_service0_start u_rr_f29_i0 (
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
    .stream_pin_endpoint0_ingress0(stream_pin_endpoint0_ingress0),
    .stream_pin_endpoint0_ingress1(stream_pin_endpoint0_ingress1),
    .stream_pin_endpoint0_ingress2(stream_pin_endpoint0_ingress2),
    .stream_pin_endpoint1_available(endpoint_i0_p1_c0_available),
    .stream_pin_endpoint1_handshake(endpoint_i0_p1_c0_handshake),
    .stream_pin_endpoint1_consume(operator0_endpoint1_consume),
    .stream_pin_endpoint1_drained(endpoint_i0_p1_c0_drained),
    .stream_pin_endpoint1_valid(endpoint_i0_p1_c0_valid),
    .stream_pin_endpoint1_ready(operator0_endpoint1_ready),
    .stream_pin_endpoint1_reserved(operator0_endpoint1_reserved),
    .stream_pin_endpoint1_quota(operator0_endpoint1_quota),
    .stream_pin_endpoint1_enqueue(operator0_endpoint1_enqueue),
    .stream_pin_endpoint1_release(operator0_endpoint1_release),
    .stream_pin_endpoint1_publication(operator0_endpoint1_publication),
    .stream_pin_endpoint1_available_next(endpoint_i0_p1_c0_available_next),
    .stream_pin_endpoint1_reserved_next(operator0_endpoint1_reserved_next),
    .stream_pin_endpoint1_quota_next(operator0_endpoint1_quota_next),
    .stream_pin_endpoint1_field0(operator0_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator0_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator0_endpoint1_field2),
    .stream_pin_endpoint2_available(endpoint_i0_p2_c0_available),
    .stream_pin_endpoint2_handshake(endpoint_i0_p2_c0_handshake),
    .stream_pin_endpoint2_consume(operator0_endpoint2_consume),
    .stream_pin_endpoint2_drained(endpoint_i0_p2_c0_drained),
    .stream_pin_endpoint2_valid(endpoint_i0_p2_c0_valid),
    .stream_pin_endpoint2_ready(operator0_endpoint2_ready),
    .stream_pin_endpoint2_reserved(operator0_endpoint2_reserved),
    .stream_pin_endpoint2_quota(operator0_endpoint2_quota),
    .stream_pin_endpoint2_enqueue(operator0_endpoint2_enqueue),
    .stream_pin_endpoint2_release(operator0_endpoint2_release),
    .stream_pin_endpoint2_publication(operator0_endpoint2_publication),
    .stream_pin_endpoint2_available_next(endpoint_i0_p2_c0_available_next),
    .stream_pin_endpoint2_reserved_next(operator0_endpoint2_reserved_next),
    .stream_pin_endpoint2_quota_next(operator0_endpoint2_quota_next),
    .stream_pin_endpoint2_field0(operator0_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator0_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator0_endpoint2_field2),
    .stream_pin_endpoint3_available(endpoint_i0_p3_c0_available),
    .stream_pin_endpoint3_handshake(endpoint_i0_p3_c0_handshake),
    .stream_pin_endpoint3_consume(operator0_endpoint3_consume),
    .stream_pin_endpoint3_drained(endpoint_i0_p3_c0_drained),
    .stream_pin_endpoint3_valid(endpoint_i0_p3_c0_valid),
    .stream_pin_endpoint3_ready(operator0_endpoint3_ready),
    .stream_pin_endpoint3_reserved(operator0_endpoint3_reserved),
    .stream_pin_endpoint3_quota(operator0_endpoint3_quota),
    .stream_pin_endpoint3_enqueue(operator0_endpoint3_enqueue),
    .stream_pin_endpoint3_release(operator0_endpoint3_release),
    .stream_pin_endpoint3_publication(operator0_endpoint3_publication),
    .stream_pin_endpoint3_available_next(endpoint_i0_p3_c0_available_next),
    .stream_pin_endpoint3_reserved_next(operator0_endpoint3_reserved_next),
    .stream_pin_endpoint3_quota_next(operator0_endpoint3_quota_next),
    .stream_pin_endpoint3_field0(operator0_endpoint3_field0)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f29_i1.siderix_observe = siderix_observe;
assign u_rr_f29_i1.siderix_clock = siderix_clock;
assign u_rr_f29_i1.siderix_transcript = siderix_transcript;
always_comb u_rr_f29_i1.siderix_process = {siderix_process, "/1"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f29_i1.siderix_stream_events = siderix_channel_origin("channel:0", siderix_process);
always_comb u_rr_f29_i1.siderix_stream_groups = siderix_channel_origin("channel:3", siderix_process);
`endif
wire operator1_endpoint0_available;
wire operator1_endpoint0_handshake;
wire operator1_endpoint0_consume;
wire operator1_endpoint0_drained;
wire operator1_endpoint0_valid;
wire operator1_endpoint0_ready;
wire [23:0] operator1_endpoint0_field0;
wire [23:0] operator1_endpoint0_field1;
wire [23:0] operator1_endpoint0_field2;
wire operator1_endpoint1_consume;
wire operator1_endpoint1_ready;
wire operator1_endpoint1_reserved;
wire operator1_endpoint1_quota;
wire operator1_endpoint1_enqueue;
wire operator1_endpoint1_release;
wire operator1_endpoint1_publication;
wire [23:0] operator1_endpoint1_field0;
wire [23:0] operator1_endpoint1_field1;
wire [23:0] operator1_endpoint1_field2;
wire [23:0] operator1_endpoint1_field3;
siderix_kernel__siderix_operator_f29_d1000000042_service1_start u_rr_f29_i1 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service1_launch_q),
    .stream_pin_endpoint0_available(operator1_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator1_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator1_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator1_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator1_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator1_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i0_p1_c0_valid),
    .stream_pin_endpoint0_field0(operator1_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator1_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator1_endpoint0_field2),
    .stream_pin_endpoint0_ingress0(endpoint_i0_p1_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i0_p1_c0_field1),
    .stream_pin_endpoint0_ingress2(endpoint_i0_p1_c0_field2),
    .stream_pin_endpoint1_available(endpoint_i1_p1_c0_available),
    .stream_pin_endpoint1_handshake(endpoint_i1_p1_c0_handshake),
    .stream_pin_endpoint1_consume(operator1_endpoint1_consume),
    .stream_pin_endpoint1_drained(endpoint_i1_p1_c0_drained),
    .stream_pin_endpoint1_valid(endpoint_i1_p1_c0_valid),
    .stream_pin_endpoint1_ready(operator1_endpoint1_ready),
    .stream_pin_endpoint1_reserved(operator1_endpoint1_reserved),
    .stream_pin_endpoint1_quota(operator1_endpoint1_quota),
    .stream_pin_endpoint1_enqueue(operator1_endpoint1_enqueue),
    .stream_pin_endpoint1_release(operator1_endpoint1_release),
    .stream_pin_endpoint1_publication(operator1_endpoint1_publication),
    .stream_pin_endpoint1_field0(operator1_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator1_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator1_endpoint1_field2),
    .stream_pin_endpoint1_field3(operator1_endpoint1_field3)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f29_i2.siderix_observe = siderix_observe;
assign u_rr_f29_i2.siderix_clock = siderix_clock;
assign u_rr_f29_i2.siderix_transcript = siderix_transcript;
always_comb u_rr_f29_i2.siderix_process = {siderix_process, "/2"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f29_i2.siderix_stream_events = siderix_channel_origin("channel:1", siderix_process);
always_comb u_rr_f29_i2.siderix_stream_groups = siderix_channel_origin("channel:4", siderix_process);
`endif
wire operator2_endpoint0_available;
wire operator2_endpoint0_handshake;
wire operator2_endpoint0_consume;
wire operator2_endpoint0_drained;
wire operator2_endpoint0_valid;
wire operator2_endpoint0_ready;
wire [23:0] operator2_endpoint0_field0;
wire [23:0] operator2_endpoint0_field1;
wire [23:0] operator2_endpoint0_field2;
wire operator2_endpoint1_consume;
wire operator2_endpoint1_ready;
wire operator2_endpoint1_reserved;
wire operator2_endpoint1_quota;
wire operator2_endpoint1_enqueue;
wire operator2_endpoint1_release;
wire operator2_endpoint1_publication;
wire [23:0] operator2_endpoint1_field0;
wire [23:0] operator2_endpoint1_field1;
wire [23:0] operator2_endpoint1_field2;
wire [23:0] operator2_endpoint1_field3;
siderix_kernel__siderix_operator_f29_d1000000042_service2_start u_rr_f29_i2 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service2_launch_q),
    .stream_pin_endpoint0_available(operator2_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator2_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator2_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator2_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator2_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator2_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i0_p2_c0_valid),
    .stream_pin_endpoint0_field0(operator2_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator2_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator2_endpoint0_field2),
    .stream_pin_endpoint0_ingress0(endpoint_i0_p2_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i0_p2_c0_field1),
    .stream_pin_endpoint0_ingress2(endpoint_i0_p2_c0_field2),
    .stream_pin_endpoint1_available(endpoint_i2_p1_c0_available),
    .stream_pin_endpoint1_handshake(endpoint_i2_p1_c0_handshake),
    .stream_pin_endpoint1_consume(operator2_endpoint1_consume),
    .stream_pin_endpoint1_drained(endpoint_i2_p1_c0_drained),
    .stream_pin_endpoint1_valid(endpoint_i2_p1_c0_valid),
    .stream_pin_endpoint1_ready(operator2_endpoint1_ready),
    .stream_pin_endpoint1_reserved(operator2_endpoint1_reserved),
    .stream_pin_endpoint1_quota(operator2_endpoint1_quota),
    .stream_pin_endpoint1_enqueue(operator2_endpoint1_enqueue),
    .stream_pin_endpoint1_release(operator2_endpoint1_release),
    .stream_pin_endpoint1_publication(operator2_endpoint1_publication),
    .stream_pin_endpoint1_field0(operator2_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator2_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator2_endpoint1_field2),
    .stream_pin_endpoint1_field3(operator2_endpoint1_field3)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f29_i3.siderix_observe = siderix_observe;
assign u_rr_f29_i3.siderix_clock = siderix_clock;
assign u_rr_f29_i3.siderix_transcript = siderix_transcript;
always_comb u_rr_f29_i3.siderix_process = {siderix_process, "/3"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f29_i3.siderix_stream_order = siderix_channel_origin("channel:2", siderix_process);
always_comb u_rr_f29_i3.siderix_stream_slot0 = siderix_channel_origin("channel:3", siderix_process);
always_comb u_rr_f29_i3.siderix_stream_slot1 = siderix_channel_origin("channel:4", siderix_process);
always_comb u_rr_f29_i3.siderix_stream_iq = siderix_stream_iq;
always_comb u_rr_f29_i3.siderix_stream_released = siderix_stream_released;
`endif
wire operator3_endpoint0_available;
wire operator3_endpoint0_handshake;
wire operator3_endpoint0_consume;
wire operator3_endpoint0_drained;
wire operator3_endpoint0_valid;
wire operator3_endpoint0_ready;
wire [7:0] operator3_endpoint0_field0;
wire operator3_endpoint1_available;
wire operator3_endpoint1_handshake;
wire operator3_endpoint1_consume;
wire operator3_endpoint1_drained;
wire operator3_endpoint1_valid;
wire operator3_endpoint1_ready;
wire [23:0] operator3_endpoint1_field0;
wire [23:0] operator3_endpoint1_field1;
wire [23:0] operator3_endpoint1_field2;
wire [23:0] operator3_endpoint1_field3;
wire operator3_endpoint2_available;
wire operator3_endpoint2_handshake;
wire operator3_endpoint2_consume;
wire operator3_endpoint2_drained;
wire operator3_endpoint2_valid;
wire operator3_endpoint2_ready;
wire [23:0] operator3_endpoint2_field0;
wire [23:0] operator3_endpoint2_field1;
wire [23:0] operator3_endpoint2_field2;
wire [23:0] operator3_endpoint2_field3;
wire operator3_endpoint3_consume;
wire operator3_endpoint3_ready;
wire operator3_endpoint3_reserved;
wire operator3_endpoint3_quota;
wire operator3_endpoint3_enqueue;
wire operator3_endpoint3_release;
wire operator3_endpoint3_publication;
wire operator3_endpoint3_reserved_next;
wire operator3_endpoint3_quota_next;
wire [23:0] operator3_endpoint3_field0;
wire [23:0] operator3_endpoint3_field1;
wire [23:0] operator3_endpoint3_field2;
wire [23:0] operator3_endpoint3_field3;
wire operator3_endpoint4_consume;
wire operator3_endpoint4_ready;
wire operator3_endpoint4_reserved;
wire operator3_endpoint4_quota;
wire operator3_endpoint4_enqueue;
wire operator3_endpoint4_release;
wire operator3_endpoint4_publication;
wire [7:0] operator3_endpoint4_field0;
siderix_kernel__siderix_operator_f29_d1000000043_service3_start u_rr_f29_i3 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service3_launch_q),
    .stream_pin_endpoint0_available(operator3_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator3_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator3_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator3_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator3_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator3_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i0_p3_c0_valid),
    .stream_pin_endpoint0_field0(operator3_endpoint0_field0),
    .stream_pin_endpoint0_ingress0(endpoint_i0_p3_c0_field0),
    .stream_pin_endpoint1_available(operator3_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator3_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator3_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator3_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator3_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator3_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i1_p1_c0_valid),
    .stream_pin_endpoint1_field0(operator3_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator3_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator3_endpoint1_field2),
    .stream_pin_endpoint1_field3(operator3_endpoint1_field3),
    .stream_pin_endpoint1_ingress0(endpoint_i1_p1_c0_field0),
    .stream_pin_endpoint1_ingress1(endpoint_i1_p1_c0_field1),
    .stream_pin_endpoint1_ingress2(endpoint_i1_p1_c0_field2),
    .stream_pin_endpoint1_ingress3(endpoint_i1_p1_c0_field3),
    .stream_pin_endpoint2_available(operator3_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator3_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator3_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator3_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator3_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator3_endpoint2_ready),
    .stream_pin_endpoint2_peer(endpoint_i2_p1_c0_valid),
    .stream_pin_endpoint2_field0(operator3_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator3_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator3_endpoint2_field2),
    .stream_pin_endpoint2_field3(operator3_endpoint2_field3),
    .stream_pin_endpoint2_ingress0(endpoint_i2_p1_c0_field0),
    .stream_pin_endpoint2_ingress1(endpoint_i2_p1_c0_field1),
    .stream_pin_endpoint2_ingress2(endpoint_i2_p1_c0_field2),
    .stream_pin_endpoint2_ingress3(endpoint_i2_p1_c0_field3),
    .stream_pin_endpoint3_available(stream_pin_endpoint1_available),
    .stream_pin_endpoint3_handshake(stream_pin_endpoint1_handshake),
    .stream_pin_endpoint3_consume(operator3_endpoint3_consume),
    .stream_pin_endpoint3_drained(stream_pin_endpoint1_drained),
    .stream_pin_endpoint3_valid(stream_pin_endpoint1_valid),
    .stream_pin_endpoint3_ready(operator3_endpoint3_ready),
    .stream_pin_endpoint3_reserved(operator3_endpoint3_reserved),
    .stream_pin_endpoint3_quota(operator3_endpoint3_quota),
    .stream_pin_endpoint3_enqueue(operator3_endpoint3_enqueue),
    .stream_pin_endpoint3_release(operator3_endpoint3_release),
    .stream_pin_endpoint3_publication(operator3_endpoint3_publication),
    .stream_pin_endpoint3_available_next(stream_pin_endpoint1_available_next),
    .stream_pin_endpoint3_reserved_next(operator3_endpoint3_reserved_next),
    .stream_pin_endpoint3_quota_next(operator3_endpoint3_quota_next),
    .stream_pin_endpoint3_field0(operator3_endpoint3_field0),
    .stream_pin_endpoint3_field1(operator3_endpoint3_field1),
    .stream_pin_endpoint3_field2(operator3_endpoint3_field2),
    .stream_pin_endpoint3_field3(operator3_endpoint3_field3),
    .stream_pin_endpoint4_available(stream_pin_endpoint2_available),
    .stream_pin_endpoint4_handshake(stream_pin_endpoint2_handshake),
    .stream_pin_endpoint4_consume(operator3_endpoint4_consume),
    .stream_pin_endpoint4_drained(stream_pin_endpoint2_drained),
    .stream_pin_endpoint4_valid(stream_pin_endpoint2_valid),
    .stream_pin_endpoint4_ready(operator3_endpoint4_ready),
    .stream_pin_endpoint4_reserved(operator3_endpoint4_reserved),
    .stream_pin_endpoint4_quota(operator3_endpoint4_quota),
    .stream_pin_endpoint4_enqueue(operator3_endpoint4_enqueue),
    .stream_pin_endpoint4_release(operator3_endpoint4_release),
    .stream_pin_endpoint4_publication(operator3_endpoint4_publication),
    .stream_pin_endpoint4_field0(operator3_endpoint4_field0)
);
assign endpoint_i0_p1_c0_producer_reserved = operator0_endpoint1_reserved;
assign endpoint_i0_p1_c0_producer_quota = operator0_endpoint1_quota;
assign endpoint_i0_p1_c0_producer_enqueue = operator0_endpoint1_enqueue;
assign endpoint_i0_p1_c0_producer_field0 = operator0_endpoint1_field0;
assign endpoint_i0_p1_c0_producer_field1 = operator0_endpoint1_field1;
assign endpoint_i0_p1_c0_producer_field2 = operator0_endpoint1_field2;
assign endpoint_i0_p1_c0_producer_reserved_next = operator0_endpoint1_reserved_next;
assign endpoint_i0_p1_c0_producer_quota_next = operator0_endpoint1_quota_next;
assign endpoint_i0_p2_c0_producer_reserved = operator0_endpoint2_reserved;
assign endpoint_i0_p2_c0_producer_quota = operator0_endpoint2_quota;
assign endpoint_i0_p2_c0_producer_enqueue = operator0_endpoint2_enqueue;
assign endpoint_i0_p2_c0_producer_field0 = operator0_endpoint2_field0;
assign endpoint_i0_p2_c0_producer_field1 = operator0_endpoint2_field1;
assign endpoint_i0_p2_c0_producer_field2 = operator0_endpoint2_field2;
assign endpoint_i0_p2_c0_producer_reserved_next = operator0_endpoint2_reserved_next;
assign endpoint_i0_p2_c0_producer_quota_next = operator0_endpoint2_quota_next;
assign endpoint_i0_p3_c0_producer_reserved = operator0_endpoint3_reserved;
assign endpoint_i0_p3_c0_producer_quota = operator0_endpoint3_quota;
assign endpoint_i0_p3_c0_producer_enqueue = operator0_endpoint3_enqueue;
assign endpoint_i0_p3_c0_producer_field0 = operator0_endpoint3_field0;
assign endpoint_i0_p3_c0_producer_reserved_next = operator0_endpoint3_reserved_next;
assign endpoint_i0_p3_c0_producer_quota_next = operator0_endpoint3_quota_next;
assign endpoint_i1_p1_c0_producer_reserved = operator1_endpoint1_reserved;
assign endpoint_i1_p1_c0_producer_quota = operator1_endpoint1_quota;
assign endpoint_i1_p1_c0_producer_enqueue = operator1_endpoint1_enqueue;
assign endpoint_i1_p1_c0_producer_field0 = operator1_endpoint1_field0;
assign endpoint_i1_p1_c0_producer_field1 = operator1_endpoint1_field1;
assign endpoint_i1_p1_c0_producer_field2 = operator1_endpoint1_field2;
assign endpoint_i1_p1_c0_producer_field3 = operator1_endpoint1_field3;
assign endpoint_i2_p1_c0_producer_reserved = operator2_endpoint1_reserved;
assign endpoint_i2_p1_c0_producer_quota = operator2_endpoint1_quota;
assign endpoint_i2_p1_c0_producer_enqueue = operator2_endpoint1_enqueue;
assign endpoint_i2_p1_c0_producer_field0 = operator2_endpoint1_field0;
assign endpoint_i2_p1_c0_producer_field1 = operator2_endpoint1_field1;
assign endpoint_i2_p1_c0_producer_field2 = operator2_endpoint1_field2;
assign endpoint_i2_p1_c0_producer_field3 = operator2_endpoint1_field3;
assign endpoint_i0_p1_c0_peer = operator1_endpoint0_ready;
assign endpoint_i0_p2_c0_peer = operator2_endpoint0_ready;
assign endpoint_i0_p3_c0_peer = operator3_endpoint0_ready;
assign endpoint_i1_p1_c0_peer = operator3_endpoint1_ready;
assign endpoint_i2_p1_c0_peer = operator3_endpoint2_ready;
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
assign endpoint1_reserved = operator3_endpoint3_reserved;
assign endpoint1_quota = operator3_endpoint3_quota;
assign endpoint1_enqueue = operator3_endpoint3_enqueue;
assign endpoint1_release = operator3_endpoint3_release;
assign endpoint1_publication = operator3_endpoint3_publication;
assign endpoint1_reserved_next = operator3_endpoint3_reserved_next;
assign endpoint1_quota_next = operator3_endpoint3_quota_next;
assign endpoint1_consume = operator3_endpoint3_consume;
assign endpoint1_ready = operator3_endpoint3_ready;
assign endpoint1_field0 = operator3_endpoint3_field0;
assign endpoint1_field1 = operator3_endpoint3_field1;
assign endpoint1_field2 = operator3_endpoint3_field2;
assign endpoint1_field3 = operator3_endpoint3_field3;
assign endpoint2_reserved = operator3_endpoint4_reserved;
assign endpoint2_quota = operator3_endpoint4_quota;
assign endpoint2_enqueue = operator3_endpoint4_enqueue;
assign endpoint2_release = operator3_endpoint4_release;
assign endpoint2_publication = operator3_endpoint4_publication;
assign endpoint2_consume = operator3_endpoint4_consume;
assign endpoint2_ready = operator3_endpoint4_ready;
assign endpoint2_field0 = operator3_endpoint4_field0;
always @(posedge clk) begin
    if (!rst_n) service0_launch_q <= 1'd0;
    else service0_launch_q <= control_pin_launch_level;
    if (!rst_n) service1_launch_q <= 1'd0;
    else service1_launch_q <= control_pin_launch_level;
    if (!rst_n) service2_launch_q <= 1'd0;
    else service2_launch_q <= control_pin_launch_level;
    if (!rst_n) service3_launch_q <= 1'd0;
    else service3_launch_q <= control_pin_launch_level;
end

endmodule
