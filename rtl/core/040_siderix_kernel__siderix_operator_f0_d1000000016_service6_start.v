// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000016_service6_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    input [31:0] in_param_0,
    output stream_pin_endpoint1_available,
    output stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    output stream_pin_endpoint1_drained,
    output stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    input stream_pin_endpoint1_peer,
    output [31:0] stream_pin_endpoint1_field0,
    output [31:0] stream_pin_endpoint1_field1,
    output [31:0] stream_pin_endpoint1_field2,
    output [31:0] stream_pin_endpoint1_field3,
    output [31:0] stream_pin_endpoint1_field4,
    output [31:0] stream_pin_endpoint1_field5,
    output [31:0] stream_pin_endpoint1_field6,
    output [31:0] stream_pin_endpoint1_field7,
    output [31:0] stream_pin_endpoint1_field8,
    output stream_pin_endpoint1_field9,
    input [31:0] stream_pin_endpoint1_ingress0,
    input [31:0] stream_pin_endpoint1_ingress1,
    input [31:0] stream_pin_endpoint1_ingress2,
    input [31:0] stream_pin_endpoint1_ingress3,
    input [31:0] stream_pin_endpoint1_ingress4,
    input [31:0] stream_pin_endpoint1_ingress5,
    input [31:0] stream_pin_endpoint1_ingress6,
    input [31:0] stream_pin_endpoint1_ingress7,
    input [31:0] stream_pin_endpoint1_ingress8,
    input stream_pin_endpoint1_ingress9,
    output stream_pin_endpoint2_available,
    output stream_pin_endpoint2_handshake,
    output stream_pin_endpoint2_consume,
    output stream_pin_endpoint2_drained,
    output stream_pin_endpoint2_valid,
    output stream_pin_endpoint2_ready,
    input stream_pin_endpoint2_peer,
    output [31:0] stream_pin_endpoint2_field0,
    output [31:0] stream_pin_endpoint2_field1,
    output [31:0] stream_pin_endpoint2_field2,
    output [31:0] stream_pin_endpoint2_field3,
    output [31:0] stream_pin_endpoint2_field4,
    output [31:0] stream_pin_endpoint2_field5,
    output [31:0] stream_pin_endpoint2_field6,
    output [31:0] stream_pin_endpoint2_field7,
    output [31:0] stream_pin_endpoint2_field8,
    output stream_pin_endpoint2_field9,
    input [31:0] stream_pin_endpoint2_ingress0,
    input [31:0] stream_pin_endpoint2_ingress1,
    input [31:0] stream_pin_endpoint2_ingress2,
    input [31:0] stream_pin_endpoint2_ingress3,
    input [31:0] stream_pin_endpoint2_ingress4,
    input [31:0] stream_pin_endpoint2_ingress5,
    input [31:0] stream_pin_endpoint2_ingress6,
    input [31:0] stream_pin_endpoint2_ingress7,
    input [31:0] stream_pin_endpoint2_ingress8,
    input stream_pin_endpoint2_ingress9,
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
    output stream_pin_endpoint0_field9,
    input [31:0] stream_pin_endpoint0_ingress0,
    input [31:0] stream_pin_endpoint0_ingress1,
    input [31:0] stream_pin_endpoint0_ingress2,
    input [31:0] stream_pin_endpoint0_ingress3,
    input [31:0] stream_pin_endpoint0_ingress4,
    input [31:0] stream_pin_endpoint0_ingress5,
    input [31:0] stream_pin_endpoint0_ingress6,
    input [31:0] stream_pin_endpoint0_ingress7,
    input [31:0] stream_pin_endpoint0_ingress8,
    input stream_pin_endpoint0_ingress9,
    output stream_pin_endpoint3_available,
    output stream_pin_endpoint3_handshake,
    output stream_pin_endpoint3_consume,
    output stream_pin_endpoint3_drained,
    output stream_pin_endpoint3_valid,
    output stream_pin_endpoint3_ready,
    input stream_pin_endpoint3_peer,
    output [31:0] stream_pin_endpoint3_field0,
    output [31:0] stream_pin_endpoint3_field1,
    output [31:0] stream_pin_endpoint3_field2,
    output [31:0] stream_pin_endpoint3_field3,
    output [31:0] stream_pin_endpoint3_field4,
    output [31:0] stream_pin_endpoint3_field5,
    output [31:0] stream_pin_endpoint3_field6,
    output [31:0] stream_pin_endpoint3_field7,
    input [31:0] stream_pin_endpoint3_ingress0,
    input [31:0] stream_pin_endpoint3_ingress1,
    input [31:0] stream_pin_endpoint3_ingress2,
    input [31:0] stream_pin_endpoint3_ingress3,
    input [31:0] stream_pin_endpoint3_ingress4,
    input [31:0] stream_pin_endpoint3_ingress5,
    input [31:0] stream_pin_endpoint3_ingress6,
    input [31:0] stream_pin_endpoint3_ingress7,
    output stream_pin_endpoint4_available,
    output stream_pin_endpoint4_handshake,
    output stream_pin_endpoint4_consume,
    output stream_pin_endpoint4_drained,
    output stream_pin_endpoint4_valid,
    output stream_pin_endpoint4_ready,
    input stream_pin_endpoint4_peer,
    output [31:0] stream_pin_endpoint4_field0,
    output [31:0] stream_pin_endpoint4_field1,
    output [31:0] stream_pin_endpoint4_field2,
    output [31:0] stream_pin_endpoint4_field3,
    output [31:0] stream_pin_endpoint4_field4,
    output [31:0] stream_pin_endpoint4_field5,
    output [31:0] stream_pin_endpoint4_field6,
    output [31:0] stream_pin_endpoint4_field7,
    input [31:0] stream_pin_endpoint4_ingress0,
    input [31:0] stream_pin_endpoint4_ingress1,
    input [31:0] stream_pin_endpoint4_ingress2,
    input [31:0] stream_pin_endpoint4_ingress3,
    input [31:0] stream_pin_endpoint4_ingress4,
    input [31:0] stream_pin_endpoint4_ingress5,
    input [31:0] stream_pin_endpoint4_ingress6,
    input [31:0] stream_pin_endpoint4_ingress7,
    input stream_pin_endpoint5_available,
    input stream_pin_endpoint5_handshake,
    output stream_pin_endpoint5_consume,
    input stream_pin_endpoint5_drained,
    input stream_pin_endpoint5_valid,
    output stream_pin_endpoint5_ready,
    output stream_pin_endpoint5_reserved,
    output stream_pin_endpoint5_quota,
    output stream_pin_endpoint5_enqueue,
    output stream_pin_endpoint5_release,
    output stream_pin_endpoint5_publication,
    input stream_pin_endpoint5_offer_credit,
    output [7:0] stream_pin_endpoint5_field0,
    input stream_pin_endpoint6_available,
    input stream_pin_endpoint6_handshake,
    output stream_pin_endpoint6_consume,
    input stream_pin_endpoint6_drained,
    input stream_pin_endpoint6_valid,
    output stream_pin_endpoint6_ready,
    output stream_pin_endpoint6_reserved,
    output stream_pin_endpoint6_quota,
    output stream_pin_endpoint6_enqueue,
    output stream_pin_endpoint6_release,
    output stream_pin_endpoint6_publication,
    input stream_pin_endpoint6_offer_credit,
    output [7:0] stream_pin_endpoint6_field0,
    input stream_pin_endpoint8_available,
    input stream_pin_endpoint8_handshake,
    output stream_pin_endpoint8_consume,
    input stream_pin_endpoint8_drained,
    input stream_pin_endpoint8_valid,
    output stream_pin_endpoint8_ready,
    output stream_pin_endpoint8_reserved,
    output stream_pin_endpoint8_quota,
    output stream_pin_endpoint8_enqueue,
    output stream_pin_endpoint8_release,
    output stream_pin_endpoint8_publication,
    input stream_pin_endpoint8_offer_credit,
    output [7:0] stream_pin_endpoint8_field0,
    input stream_pin_endpoint7_available,
    input stream_pin_endpoint7_handshake,
    output stream_pin_endpoint7_consume,
    input stream_pin_endpoint7_drained,
    input stream_pin_endpoint7_valid,
    output stream_pin_endpoint7_ready,
    output stream_pin_endpoint7_reserved,
    output stream_pin_endpoint7_quota,
    output stream_pin_endpoint7_enqueue,
    output stream_pin_endpoint7_release,
    output stream_pin_endpoint7_publication,
    output [31:0] stream_pin_endpoint7_field0,
    output [31:0] stream_pin_endpoint7_field1,
    output [31:0] stream_pin_endpoint7_field2,
    output [31:0] stream_pin_endpoint7_field3,
    output [31:0] stream_pin_endpoint7_field4,
    output [31:0] stream_pin_endpoint7_field5,
    output [31:0] stream_pin_endpoint7_field6,
    output [31:0] stream_pin_endpoint7_field7,
    output [31:0] stream_pin_endpoint7_field8,
    output stream_pin_endpoint7_field9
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
    `endif
    `ifdef SIDERIX_OBSERVE
    string siderix_stream_ps_tx;
    string siderix_stream_ul0;
    string siderix_stream_ul1;
    string siderix_stream_headers0;
    string siderix_stream_headers1;
    string siderix_stream_applied0;
    string siderix_stream_applied1;
    string siderix_stream_eth_tx;
    string siderix_stream_events;
    `endif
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
(* DONT_TOUCH = "TRUE" *)
reg service5_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service6_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service7_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service8_launch_q = 1'd0;
wire endpoint1_available;
wire endpoint1_handshake;
wire endpoint1_drained;
wire endpoint1_valid;
wire endpoint1_ready;
wire endpoint1_consume;
wire [31:0] endpoint1_field0;
wire [31:0] endpoint1_field1;
wire [31:0] endpoint1_field2;
wire [31:0] endpoint1_field3;
wire [31:0] endpoint1_field4;
wire [31:0] endpoint1_field5;
wire [31:0] endpoint1_field6;
wire [31:0] endpoint1_field7;
wire [31:0] endpoint1_field8;
wire endpoint1_field9;
wire endpoint2_available;
wire endpoint2_handshake;
wire endpoint2_drained;
wire endpoint2_valid;
wire endpoint2_ready;
wire endpoint2_consume;
wire [31:0] endpoint2_field0;
wire [31:0] endpoint2_field1;
wire [31:0] endpoint2_field2;
wire [31:0] endpoint2_field3;
wire [31:0] endpoint2_field4;
wire [31:0] endpoint2_field5;
wire [31:0] endpoint2_field6;
wire [31:0] endpoint2_field7;
wire [31:0] endpoint2_field8;
wire endpoint2_field9;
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
wire endpoint0_field9;
wire endpoint3_available;
wire endpoint3_handshake;
wire endpoint3_drained;
wire endpoint3_valid;
wire endpoint3_ready;
wire endpoint3_consume;
wire [31:0] endpoint3_field0;
wire [31:0] endpoint3_field1;
wire [31:0] endpoint3_field2;
wire [31:0] endpoint3_field3;
wire [31:0] endpoint3_field4;
wire [31:0] endpoint3_field5;
wire [31:0] endpoint3_field6;
wire [31:0] endpoint3_field7;
wire endpoint4_available;
wire endpoint4_handshake;
wire endpoint4_drained;
wire endpoint4_valid;
wire endpoint4_ready;
wire endpoint4_consume;
wire [31:0] endpoint4_field0;
wire [31:0] endpoint4_field1;
wire [31:0] endpoint4_field2;
wire [31:0] endpoint4_field3;
wire [31:0] endpoint4_field4;
wire [31:0] endpoint4_field5;
wire [31:0] endpoint4_field6;
wire [31:0] endpoint4_field7;
wire endpoint5_reserved;
wire endpoint5_quota;
wire endpoint5_enqueue;
wire endpoint5_release;
wire endpoint5_publication;
wire endpoint5_consume;
wire endpoint5_ready;
wire [7:0] endpoint5_field0;
wire endpoint6_reserved;
wire endpoint6_quota;
wire endpoint6_enqueue;
wire endpoint6_release;
wire endpoint6_publication;
wire endpoint6_consume;
wire endpoint6_ready;
wire [7:0] endpoint6_field0;
wire endpoint8_reserved;
wire endpoint8_quota;
wire endpoint8_enqueue;
wire endpoint8_release;
wire endpoint8_publication;
wire endpoint8_consume;
wire endpoint8_ready;
wire [7:0] endpoint8_field0;
wire endpoint7_reserved;
wire endpoint7_quota;
wire endpoint7_enqueue;
wire endpoint7_release;
wire endpoint7_publication;
wire endpoint7_consume;
wire endpoint7_ready;
wire [31:0] endpoint7_field0;
wire [31:0] endpoint7_field1;
wire [31:0] endpoint7_field2;
wire [31:0] endpoint7_field3;
wire [31:0] endpoint7_field4;
wire [31:0] endpoint7_field5;
wire [31:0] endpoint7_field6;
wire [31:0] endpoint7_field7;
wire [31:0] endpoint7_field8;
wire endpoint7_field9;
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
assign stream_pin_endpoint1_field8 = endpoint1_field8;
assign stream_pin_endpoint1_field9 = endpoint1_field9;
assign stream_pin_endpoint2_available = endpoint2_available;
assign stream_pin_endpoint2_handshake = endpoint2_handshake;
assign stream_pin_endpoint2_consume = endpoint2_consume;
assign stream_pin_endpoint2_drained = endpoint2_drained;
assign stream_pin_endpoint2_valid = endpoint2_valid;
assign stream_pin_endpoint2_ready = endpoint2_ready;
assign stream_pin_endpoint2_field0 = endpoint2_field0;
assign stream_pin_endpoint2_field1 = endpoint2_field1;
assign stream_pin_endpoint2_field2 = endpoint2_field2;
assign stream_pin_endpoint2_field3 = endpoint2_field3;
assign stream_pin_endpoint2_field4 = endpoint2_field4;
assign stream_pin_endpoint2_field5 = endpoint2_field5;
assign stream_pin_endpoint2_field6 = endpoint2_field6;
assign stream_pin_endpoint2_field7 = endpoint2_field7;
assign stream_pin_endpoint2_field8 = endpoint2_field8;
assign stream_pin_endpoint2_field9 = endpoint2_field9;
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
assign stream_pin_endpoint3_available = endpoint3_available;
assign stream_pin_endpoint3_handshake = endpoint3_handshake;
assign stream_pin_endpoint3_consume = endpoint3_consume;
assign stream_pin_endpoint3_drained = endpoint3_drained;
assign stream_pin_endpoint3_valid = endpoint3_valid;
assign stream_pin_endpoint3_ready = endpoint3_ready;
assign stream_pin_endpoint3_field0 = endpoint3_field0;
assign stream_pin_endpoint3_field1 = endpoint3_field1;
assign stream_pin_endpoint3_field2 = endpoint3_field2;
assign stream_pin_endpoint3_field3 = endpoint3_field3;
assign stream_pin_endpoint3_field4 = endpoint3_field4;
assign stream_pin_endpoint3_field5 = endpoint3_field5;
assign stream_pin_endpoint3_field6 = endpoint3_field6;
assign stream_pin_endpoint3_field7 = endpoint3_field7;
assign stream_pin_endpoint4_available = endpoint4_available;
assign stream_pin_endpoint4_handshake = endpoint4_handshake;
assign stream_pin_endpoint4_consume = endpoint4_consume;
assign stream_pin_endpoint4_drained = endpoint4_drained;
assign stream_pin_endpoint4_valid = endpoint4_valid;
assign stream_pin_endpoint4_ready = endpoint4_ready;
assign stream_pin_endpoint4_field0 = endpoint4_field0;
assign stream_pin_endpoint4_field1 = endpoint4_field1;
assign stream_pin_endpoint4_field2 = endpoint4_field2;
assign stream_pin_endpoint4_field3 = endpoint4_field3;
assign stream_pin_endpoint4_field4 = endpoint4_field4;
assign stream_pin_endpoint4_field5 = endpoint4_field5;
assign stream_pin_endpoint4_field6 = endpoint4_field6;
assign stream_pin_endpoint4_field7 = endpoint4_field7;
assign stream_pin_endpoint5_consume = endpoint5_consume;
assign stream_pin_endpoint5_ready = endpoint5_ready;
assign stream_pin_endpoint5_reserved = endpoint5_reserved;
assign stream_pin_endpoint5_quota = endpoint5_quota;
assign stream_pin_endpoint5_enqueue = endpoint5_enqueue;
assign stream_pin_endpoint5_release = endpoint5_release;
assign stream_pin_endpoint5_publication = endpoint5_publication;
assign stream_pin_endpoint5_field0 = endpoint5_field0;
assign stream_pin_endpoint6_consume = endpoint6_consume;
assign stream_pin_endpoint6_ready = endpoint6_ready;
assign stream_pin_endpoint6_reserved = endpoint6_reserved;
assign stream_pin_endpoint6_quota = endpoint6_quota;
assign stream_pin_endpoint6_enqueue = endpoint6_enqueue;
assign stream_pin_endpoint6_release = endpoint6_release;
assign stream_pin_endpoint6_publication = endpoint6_publication;
assign stream_pin_endpoint6_field0 = endpoint6_field0;
assign stream_pin_endpoint8_consume = endpoint8_consume;
assign stream_pin_endpoint8_ready = endpoint8_ready;
assign stream_pin_endpoint8_reserved = endpoint8_reserved;
assign stream_pin_endpoint8_quota = endpoint8_quota;
assign stream_pin_endpoint8_enqueue = endpoint8_enqueue;
assign stream_pin_endpoint8_release = endpoint8_release;
assign stream_pin_endpoint8_publication = endpoint8_publication;
assign stream_pin_endpoint8_field0 = endpoint8_field0;
assign stream_pin_endpoint7_consume = endpoint7_consume;
assign stream_pin_endpoint7_ready = endpoint7_ready;
assign stream_pin_endpoint7_reserved = endpoint7_reserved;
assign stream_pin_endpoint7_quota = endpoint7_quota;
assign stream_pin_endpoint7_enqueue = endpoint7_enqueue;
assign stream_pin_endpoint7_release = endpoint7_release;
assign stream_pin_endpoint7_publication = endpoint7_publication;
assign stream_pin_endpoint7_field0 = endpoint7_field0;
assign stream_pin_endpoint7_field1 = endpoint7_field1;
assign stream_pin_endpoint7_field2 = endpoint7_field2;
assign stream_pin_endpoint7_field3 = endpoint7_field3;
assign stream_pin_endpoint7_field4 = endpoint7_field4;
assign stream_pin_endpoint7_field5 = endpoint7_field5;
assign stream_pin_endpoint7_field6 = endpoint7_field6;
assign stream_pin_endpoint7_field7 = endpoint7_field7;
assign stream_pin_endpoint7_field8 = endpoint7_field8;
assign stream_pin_endpoint7_field9 = endpoint7_field9;
wire endpoint_i6_p5_c0_producer_quota;
wire endpoint_i6_p5_c0_producer_enqueue;
wire [31:0] endpoint_i6_p5_c0_producer_field0;
wire endpoint_i3_p4_c0_producer_enqueue;
wire [31:0] endpoint_i3_p4_c0_producer_field0;
wire endpoint_i6_p8_c0_producer_quota;
wire endpoint_i6_p8_c0_producer_enqueue;
wire [7:0] endpoint_i6_p8_c0_producer_field0;
wire endpoint_i6_p9_c0_producer_quota;
wire endpoint_i6_p9_c0_producer_enqueue;
wire [7:0] endpoint_i6_p9_c0_producer_field0;
wire endpoint_i3_p5_c0_producer_quota;
wire endpoint_i3_p5_c0_producer_enqueue;
wire [31:0] endpoint_i3_p5_c0_producer_field0;
wire endpoint_i3_p6_c0_producer_reserved;
wire [1:0] endpoint_i3_p6_c0_producer_quota;
wire endpoint_i3_p6_c0_producer_enqueue;
wire [31:0] endpoint_i3_p6_c0_producer_field0;
wire endpoint_i0_p6_c0_producer_reserved;
wire endpoint_i0_p6_c0_producer_quota;
wire endpoint_i0_p6_c0_producer_enqueue;
wire endpoint_i0_p6_c0_producer_publication;
wire [31:0] endpoint_i0_p6_c0_producer_field0;
wire [31:0] endpoint_i0_p6_c0_producer_field1;
wire [31:0] endpoint_i0_p6_c0_producer_field2;
wire [31:0] endpoint_i0_p6_c0_producer_field3;
wire [31:0] endpoint_i0_p6_c0_producer_field4;
wire [31:0] endpoint_i0_p6_c0_producer_field5;
wire [31:0] endpoint_i0_p6_c0_producer_field6;
wire [31:0] endpoint_i0_p6_c0_producer_field7;
wire [31:0] endpoint_i0_p6_c0_producer_field8;
wire [31:0] endpoint_i0_p6_c0_producer_field9;
wire [31:0] endpoint_i0_p6_c0_producer_field10;
wire endpoint_i0_p6_c0_producer_reserved_next;
wire endpoint_i0_p6_c0_producer_quota_next;
wire endpoint_i0_p7_c0_producer_reserved;
wire endpoint_i0_p7_c0_producer_quota;
wire endpoint_i0_p7_c0_producer_enqueue;
wire endpoint_i0_p7_c0_producer_publication;
wire [31:0] endpoint_i0_p7_c0_producer_field0;
wire [31:0] endpoint_i0_p7_c0_producer_field1;
wire [31:0] endpoint_i0_p7_c0_producer_field2;
wire [31:0] endpoint_i0_p7_c0_producer_field3;
wire [31:0] endpoint_i0_p7_c0_producer_field4;
wire [31:0] endpoint_i0_p7_c0_producer_field5;
wire [31:0] endpoint_i0_p7_c0_producer_field6;
wire [31:0] endpoint_i0_p7_c0_producer_field7;
wire [31:0] endpoint_i0_p7_c0_producer_field8;
wire [31:0] endpoint_i0_p7_c0_producer_field9;
wire [31:0] endpoint_i0_p7_c0_producer_field10;
wire endpoint_i0_p7_c0_producer_reserved_next;
wire endpoint_i0_p7_c0_producer_quota_next;
wire endpoint_i0_p8_c0_producer_reserved;
wire endpoint_i0_p8_c0_producer_quota;
wire endpoint_i0_p8_c0_producer_enqueue;
wire endpoint_i0_p8_c0_producer_publication;
wire [31:0] endpoint_i0_p8_c0_producer_field0;
wire [31:0] endpoint_i0_p8_c0_producer_field1;
wire [31:0] endpoint_i0_p8_c0_producer_field2;
wire [31:0] endpoint_i0_p8_c0_producer_field3;
wire [31:0] endpoint_i0_p8_c0_producer_field4;
wire [31:0] endpoint_i0_p8_c0_producer_field5;
wire [31:0] endpoint_i0_p8_c0_producer_field6;
wire [31:0] endpoint_i0_p8_c0_producer_field7;
wire [31:0] endpoint_i0_p8_c0_producer_field8;
wire endpoint_i0_p8_c0_producer_field9;
wire endpoint_i0_p8_c0_producer_reserved_next;
wire endpoint_i0_p8_c0_producer_quota_next;
wire endpoint_i0_p9_c0_producer_reserved;
wire endpoint_i0_p9_c0_producer_quota;
wire endpoint_i0_p9_c0_producer_enqueue;
wire endpoint_i0_p9_c0_producer_publication;
wire [31:0] endpoint_i0_p9_c0_producer_field0;
wire [31:0] endpoint_i0_p9_c0_producer_field1;
wire [31:0] endpoint_i0_p9_c0_producer_field2;
wire [31:0] endpoint_i0_p9_c0_producer_field3;
wire [31:0] endpoint_i0_p9_c0_producer_field4;
wire [31:0] endpoint_i0_p9_c0_producer_field5;
wire [31:0] endpoint_i0_p9_c0_producer_field6;
wire [31:0] endpoint_i0_p9_c0_producer_field7;
wire [31:0] endpoint_i0_p9_c0_producer_field8;
wire endpoint_i0_p9_c0_producer_field9;
wire endpoint_i0_p9_c0_producer_reserved_next;
wire endpoint_i0_p9_c0_producer_quota_next;
wire endpoint_i3_p8_c0_producer_enqueue;
wire [31:0] endpoint_i3_p8_c0_producer_field0;
wire [31:0] endpoint_i3_p8_c0_producer_field1;
wire [31:0] endpoint_i3_p8_c0_producer_field2;
wire [31:0] endpoint_i3_p8_c0_producer_field3;
wire [31:0] endpoint_i3_p8_c0_producer_field4;
wire [31:0] endpoint_i3_p8_c0_producer_field5;
wire [31:0] endpoint_i3_p8_c0_producer_field6;
wire [31:0] endpoint_i3_p8_c0_producer_field7;
wire [31:0] endpoint_i3_p8_c0_producer_field8;
wire [31:0] endpoint_i3_p8_c0_producer_field9;
wire [31:0] endpoint_i3_p8_c0_producer_field10;
wire [31:0] endpoint_i3_p8_c0_producer_field11;
wire [31:0] endpoint_i3_p8_c0_producer_field12;
wire [31:0] endpoint_i3_p8_c0_producer_field13;
wire [31:0] endpoint_i3_p8_c0_producer_field14;
wire endpoint_i6_p6_c0_producer_quota;
wire endpoint_i6_p6_c0_producer_enqueue;
wire [31:0] endpoint_i6_p6_c0_producer_field0;
wire endpoint_i4_p4_c0_producer_enqueue;
wire [31:0] endpoint_i4_p4_c0_producer_field0;
wire endpoint_i6_p10_c0_producer_quota;
wire endpoint_i6_p10_c0_producer_enqueue;
wire [7:0] endpoint_i6_p10_c0_producer_field0;
wire endpoint_i6_p11_c0_producer_quota;
wire endpoint_i6_p11_c0_producer_enqueue;
wire [7:0] endpoint_i6_p11_c0_producer_field0;
wire endpoint_i4_p5_c0_producer_quota;
wire endpoint_i4_p5_c0_producer_enqueue;
wire [31:0] endpoint_i4_p5_c0_producer_field0;
wire endpoint_i4_p6_c0_producer_reserved;
wire [1:0] endpoint_i4_p6_c0_producer_quota;
wire endpoint_i4_p6_c0_producer_enqueue;
wire [31:0] endpoint_i4_p6_c0_producer_field0;
wire endpoint_i1_p6_c0_producer_reserved;
wire endpoint_i1_p6_c0_producer_quota;
wire endpoint_i1_p6_c0_producer_enqueue;
wire endpoint_i1_p6_c0_producer_publication;
wire [31:0] endpoint_i1_p6_c0_producer_field0;
wire [31:0] endpoint_i1_p6_c0_producer_field1;
wire [31:0] endpoint_i1_p6_c0_producer_field2;
wire [31:0] endpoint_i1_p6_c0_producer_field3;
wire [31:0] endpoint_i1_p6_c0_producer_field4;
wire [31:0] endpoint_i1_p6_c0_producer_field5;
wire [31:0] endpoint_i1_p6_c0_producer_field6;
wire [31:0] endpoint_i1_p6_c0_producer_field7;
wire [31:0] endpoint_i1_p6_c0_producer_field8;
wire [31:0] endpoint_i1_p6_c0_producer_field9;
wire [31:0] endpoint_i1_p6_c0_producer_field10;
wire endpoint_i1_p6_c0_producer_reserved_next;
wire endpoint_i1_p6_c0_producer_quota_next;
wire endpoint_i1_p7_c0_producer_reserved;
wire endpoint_i1_p7_c0_producer_quota;
wire endpoint_i1_p7_c0_producer_enqueue;
wire endpoint_i1_p7_c0_producer_publication;
wire [31:0] endpoint_i1_p7_c0_producer_field0;
wire [31:0] endpoint_i1_p7_c0_producer_field1;
wire [31:0] endpoint_i1_p7_c0_producer_field2;
wire [31:0] endpoint_i1_p7_c0_producer_field3;
wire [31:0] endpoint_i1_p7_c0_producer_field4;
wire [31:0] endpoint_i1_p7_c0_producer_field5;
wire [31:0] endpoint_i1_p7_c0_producer_field6;
wire [31:0] endpoint_i1_p7_c0_producer_field7;
wire [31:0] endpoint_i1_p7_c0_producer_field8;
wire [31:0] endpoint_i1_p7_c0_producer_field9;
wire [31:0] endpoint_i1_p7_c0_producer_field10;
wire endpoint_i1_p7_c0_producer_reserved_next;
wire endpoint_i1_p7_c0_producer_quota_next;
wire endpoint_i1_p8_c0_producer_reserved;
wire endpoint_i1_p8_c0_producer_quota;
wire endpoint_i1_p8_c0_producer_enqueue;
wire endpoint_i1_p8_c0_producer_publication;
wire [31:0] endpoint_i1_p8_c0_producer_field0;
wire [31:0] endpoint_i1_p8_c0_producer_field1;
wire [31:0] endpoint_i1_p8_c0_producer_field2;
wire [31:0] endpoint_i1_p8_c0_producer_field3;
wire [31:0] endpoint_i1_p8_c0_producer_field4;
wire [31:0] endpoint_i1_p8_c0_producer_field5;
wire [31:0] endpoint_i1_p8_c0_producer_field6;
wire [31:0] endpoint_i1_p8_c0_producer_field7;
wire [31:0] endpoint_i1_p8_c0_producer_field8;
wire endpoint_i1_p8_c0_producer_field9;
wire endpoint_i1_p8_c0_producer_reserved_next;
wire endpoint_i1_p8_c0_producer_quota_next;
wire endpoint_i1_p9_c0_producer_reserved;
wire endpoint_i1_p9_c0_producer_quota;
wire endpoint_i1_p9_c0_producer_enqueue;
wire endpoint_i1_p9_c0_producer_publication;
wire [31:0] endpoint_i1_p9_c0_producer_field0;
wire [31:0] endpoint_i1_p9_c0_producer_field1;
wire [31:0] endpoint_i1_p9_c0_producer_field2;
wire [31:0] endpoint_i1_p9_c0_producer_field3;
wire [31:0] endpoint_i1_p9_c0_producer_field4;
wire [31:0] endpoint_i1_p9_c0_producer_field5;
wire [31:0] endpoint_i1_p9_c0_producer_field6;
wire [31:0] endpoint_i1_p9_c0_producer_field7;
wire [31:0] endpoint_i1_p9_c0_producer_field8;
wire endpoint_i1_p9_c0_producer_field9;
wire endpoint_i1_p9_c0_producer_reserved_next;
wire endpoint_i1_p9_c0_producer_quota_next;
wire endpoint_i4_p8_c0_producer_enqueue;
wire [31:0] endpoint_i4_p8_c0_producer_field0;
wire [31:0] endpoint_i4_p8_c0_producer_field1;
wire [31:0] endpoint_i4_p8_c0_producer_field2;
wire [31:0] endpoint_i4_p8_c0_producer_field3;
wire [31:0] endpoint_i4_p8_c0_producer_field4;
wire [31:0] endpoint_i4_p8_c0_producer_field5;
wire [31:0] endpoint_i4_p8_c0_producer_field6;
wire [31:0] endpoint_i4_p8_c0_producer_field7;
wire [31:0] endpoint_i4_p8_c0_producer_field8;
wire [31:0] endpoint_i4_p8_c0_producer_field9;
wire [31:0] endpoint_i4_p8_c0_producer_field10;
wire [31:0] endpoint_i4_p8_c0_producer_field11;
wire [31:0] endpoint_i4_p8_c0_producer_field12;
wire [31:0] endpoint_i4_p8_c0_producer_field13;
wire [31:0] endpoint_i4_p8_c0_producer_field14;
wire endpoint_i6_p7_c0_producer_quota;
wire endpoint_i6_p7_c0_producer_enqueue;
wire [31:0] endpoint_i6_p7_c0_producer_field0;
wire endpoint_i5_p3_c0_producer_enqueue;
wire [31:0] endpoint_i5_p3_c0_producer_field0;
wire endpoint_i6_p12_c0_producer_quota;
wire endpoint_i6_p12_c0_producer_enqueue;
wire [7:0] endpoint_i6_p12_c0_producer_field0;
wire endpoint_i6_p13_c0_producer_quota;
wire endpoint_i6_p13_c0_producer_enqueue;
wire [7:0] endpoint_i6_p13_c0_producer_field0;
wire endpoint_i5_p4_c0_producer_quota;
wire endpoint_i5_p4_c0_producer_enqueue;
wire [31:0] endpoint_i5_p4_c0_producer_field0;
wire endpoint_i5_p5_c0_producer_reserved;
wire [1:0] endpoint_i5_p5_c0_producer_quota;
wire endpoint_i5_p5_c0_producer_enqueue;
wire [31:0] endpoint_i5_p5_c0_producer_field0;
wire endpoint_i2_p6_c0_producer_reserved;
wire endpoint_i2_p6_c0_producer_quota;
wire endpoint_i2_p6_c0_producer_enqueue;
wire endpoint_i2_p6_c0_producer_publication;
wire [31:0] endpoint_i2_p6_c0_producer_field0;
wire [31:0] endpoint_i2_p6_c0_producer_field1;
wire [31:0] endpoint_i2_p6_c0_producer_field2;
wire [31:0] endpoint_i2_p6_c0_producer_field3;
wire [31:0] endpoint_i2_p6_c0_producer_field4;
wire [31:0] endpoint_i2_p6_c0_producer_field5;
wire [31:0] endpoint_i2_p6_c0_producer_field6;
wire [31:0] endpoint_i2_p6_c0_producer_field7;
wire [31:0] endpoint_i2_p6_c0_producer_field8;
wire [31:0] endpoint_i2_p6_c0_producer_field9;
wire [31:0] endpoint_i2_p6_c0_producer_field10;
wire endpoint_i2_p6_c0_producer_reserved_next;
wire endpoint_i2_p6_c0_producer_quota_next;
wire endpoint_i2_p7_c0_producer_reserved;
wire endpoint_i2_p7_c0_producer_quota;
wire endpoint_i2_p7_c0_producer_enqueue;
wire endpoint_i2_p7_c0_producer_publication;
wire [31:0] endpoint_i2_p7_c0_producer_field0;
wire [31:0] endpoint_i2_p7_c0_producer_field1;
wire [31:0] endpoint_i2_p7_c0_producer_field2;
wire [31:0] endpoint_i2_p7_c0_producer_field3;
wire [31:0] endpoint_i2_p7_c0_producer_field4;
wire [31:0] endpoint_i2_p7_c0_producer_field5;
wire [31:0] endpoint_i2_p7_c0_producer_field6;
wire [31:0] endpoint_i2_p7_c0_producer_field7;
wire [31:0] endpoint_i2_p7_c0_producer_field8;
wire [31:0] endpoint_i2_p7_c0_producer_field9;
wire [31:0] endpoint_i2_p7_c0_producer_field10;
wire endpoint_i2_p7_c0_producer_reserved_next;
wire endpoint_i2_p7_c0_producer_quota_next;
wire endpoint_i2_p8_c0_producer_reserved;
wire endpoint_i2_p8_c0_producer_quota;
wire endpoint_i2_p8_c0_producer_enqueue;
wire endpoint_i2_p8_c0_producer_publication;
wire [31:0] endpoint_i2_p8_c0_producer_field0;
wire [31:0] endpoint_i2_p8_c0_producer_field1;
wire [31:0] endpoint_i2_p8_c0_producer_field2;
wire [31:0] endpoint_i2_p8_c0_producer_field3;
wire [31:0] endpoint_i2_p8_c0_producer_field4;
wire [31:0] endpoint_i2_p8_c0_producer_field5;
wire [31:0] endpoint_i2_p8_c0_producer_field6;
wire [31:0] endpoint_i2_p8_c0_producer_field7;
wire [31:0] endpoint_i2_p8_c0_producer_field8;
wire endpoint_i2_p8_c0_producer_field9;
wire endpoint_i2_p8_c0_producer_reserved_next;
wire endpoint_i2_p8_c0_producer_quota_next;
wire endpoint_i2_p9_c0_producer_reserved;
wire endpoint_i2_p9_c0_producer_quota;
wire endpoint_i2_p9_c0_producer_enqueue;
wire endpoint_i2_p9_c0_producer_publication;
wire [31:0] endpoint_i2_p9_c0_producer_field0;
wire [31:0] endpoint_i2_p9_c0_producer_field1;
wire [31:0] endpoint_i2_p9_c0_producer_field2;
wire [31:0] endpoint_i2_p9_c0_producer_field3;
wire [31:0] endpoint_i2_p9_c0_producer_field4;
wire [31:0] endpoint_i2_p9_c0_producer_field5;
wire [31:0] endpoint_i2_p9_c0_producer_field6;
wire [31:0] endpoint_i2_p9_c0_producer_field7;
wire [31:0] endpoint_i2_p9_c0_producer_field8;
wire endpoint_i2_p9_c0_producer_field9;
wire endpoint_i2_p9_c0_producer_reserved_next;
wire endpoint_i2_p9_c0_producer_quota_next;
wire endpoint_i5_p6_c0_producer_enqueue;
wire [31:0] endpoint_i5_p6_c0_producer_field0;
wire [31:0] endpoint_i5_p6_c0_producer_field1;
wire [31:0] endpoint_i5_p6_c0_producer_field2;
wire [31:0] endpoint_i5_p6_c0_producer_field3;
wire [31:0] endpoint_i5_p6_c0_producer_field4;
wire [31:0] endpoint_i5_p6_c0_producer_field5;
wire [31:0] endpoint_i5_p6_c0_producer_field6;
wire [31:0] endpoint_i5_p6_c0_producer_field7;
wire [31:0] endpoint_i5_p6_c0_producer_field8;
wire [31:0] endpoint_i5_p6_c0_producer_field9;
wire [31:0] endpoint_i5_p6_c0_producer_field10;
wire [31:0] endpoint_i5_p6_c0_producer_field11;
wire [31:0] endpoint_i5_p6_c0_producer_field12;
wire [31:0] endpoint_i5_p6_c0_producer_field13;
wire [31:0] endpoint_i5_p6_c0_producer_field14;
wire endpoint_i3_p7_c0_producer_quota;
wire endpoint_i3_p7_c0_producer_enqueue;
wire [7:0] endpoint_i3_p7_c0_producer_field0;
wire endpoint_i4_p7_c0_producer_quota;
wire endpoint_i4_p7_c0_producer_enqueue;
wire [7:0] endpoint_i4_p7_c0_producer_field0;
wire endpoint_i6_p16_c0_producer_quota;
wire endpoint_i6_p16_c0_producer_enqueue;
wire [31:0] endpoint_i6_p16_c0_producer_field0;
wire [31:0] endpoint_i6_p16_c0_producer_field1;
wire [31:0] endpoint_i6_p16_c0_producer_field2;
wire [31:0] endpoint_i6_p16_c0_producer_field3;
wire [31:0] endpoint_i6_p16_c0_producer_field4;
wire [31:0] endpoint_i6_p16_c0_producer_field5;
wire [31:0] endpoint_i6_p16_c0_producer_field6;
wire [31:0] endpoint_i6_p16_c0_producer_field7;
wire [31:0] endpoint_i6_p16_c0_producer_field8;
wire [31:0] endpoint_i6_p16_c0_producer_field9;
wire [31:0] endpoint_i6_p16_c0_producer_field10;
wire [31:0] endpoint_i6_p16_c0_producer_field11;
wire endpoint_i7_p7_c0_producer_enqueue;
wire [7:0] endpoint_i7_p7_c0_producer_field0;
wire endpoint_i6_p18_c0_producer_quota;
wire endpoint_i6_p18_c0_producer_enqueue;
wire [7:0] endpoint_i6_p18_c0_producer_field0;
wire endpoint_i8_p2_c0_producer_quota;
wire endpoint_i8_p2_c0_producer_enqueue;
wire [7:0] endpoint_i8_p2_c0_producer_field0;
wire endpoint_i7_p9_c0_producer_quota;
wire endpoint_i7_p9_c0_producer_enqueue;
wire [31:0] endpoint_i7_p9_c0_producer_field0;
wire [31:0] endpoint_i7_p9_c0_producer_field1;
wire [31:0] endpoint_i7_p9_c0_producer_field2;
wire [31:0] endpoint_i7_p9_c0_producer_field3;
wire [31:0] endpoint_i7_p9_c0_producer_field4;
wire [31:0] endpoint_i7_p9_c0_producer_field5;
wire [31:0] endpoint_i7_p9_c0_producer_field6;
wire [31:0] endpoint_i7_p9_c0_producer_field7;
wire [31:0] endpoint_i7_p9_c0_producer_field8;
wire endpoint_i7_p9_c0_producer_field9;
wire endpoint_i3_p4_c0_peer;
wire endpoint_i6_p8_c0_peer;
wire endpoint_i6_p9_c0_peer;
wire endpoint_i3_p5_c0_peer;
wire endpoint_i3_p6_c0_peer;
wire endpoint_i4_p4_c0_peer;
wire endpoint_i6_p10_c0_peer;
wire endpoint_i6_p11_c0_peer;
wire endpoint_i4_p5_c0_peer;
wire endpoint_i4_p6_c0_peer;
wire endpoint_i5_p3_c0_peer;
wire endpoint_i6_p12_c0_peer;
wire endpoint_i6_p13_c0_peer;
wire endpoint_i5_p4_c0_peer;
wire endpoint_i5_p5_c0_peer;
wire endpoint_i6_p5_c0_peer;
wire endpoint_i0_p6_c0_peer;
wire endpoint_i0_p7_c0_peer;
wire endpoint_i6_p6_c0_peer;
wire endpoint_i1_p6_c0_peer;
wire endpoint_i1_p7_c0_peer;
wire endpoint_i6_p7_c0_peer;
wire endpoint_i2_p6_c0_peer;
wire endpoint_i2_p7_c0_peer;
wire endpoint_i3_p8_c0_peer;
wire endpoint_i4_p8_c0_peer;
wire endpoint_i5_p6_c0_peer;
wire endpoint_i3_p7_c0_peer;
wire endpoint_i4_p7_c0_peer;
wire endpoint_i7_p7_c0_peer;
wire endpoint_i8_p2_c0_peer;
wire endpoint_i6_p16_c0_peer;
wire endpoint_i0_p8_c0_peer;
wire endpoint_i0_p9_c0_peer;
wire endpoint_i1_p8_c0_peer;
wire endpoint_i1_p9_c0_peer;
wire endpoint_i2_p8_c0_peer;
wire endpoint_i2_p9_c0_peer;
wire endpoint_i6_p18_c0_peer;
wire endpoint_i7_p9_c0_peer;
wire endpoint_i6_p5_c0_handshake;
wire endpoint_i6_p5_c0_enqueue = endpoint_i6_p5_c0_producer_enqueue;
wire [31:0] endpoint_i6_p5_c0_enqueue_field0 = endpoint_i6_p5_c0_producer_field0;
wire endpoint_i3_p4_c0_handshake;
wire endpoint_i3_p4_c0_enqueue = endpoint_i3_p4_c0_producer_enqueue;
wire [31:0] endpoint_i3_p4_c0_enqueue_field0 = endpoint_i3_p4_c0_producer_field0;
wire endpoint_i6_p8_c0_handshake;
wire endpoint_i6_p8_c0_enqueue = endpoint_i6_p8_c0_producer_enqueue;
wire [7:0] endpoint_i6_p8_c0_enqueue_field0 = endpoint_i6_p8_c0_producer_field0;
wire endpoint_i6_p9_c0_handshake;
wire endpoint_i6_p9_c0_enqueue = endpoint_i6_p9_c0_producer_enqueue;
wire [7:0] endpoint_i6_p9_c0_enqueue_field0 = endpoint_i6_p9_c0_producer_field0;
wire endpoint_i3_p5_c0_handshake;
wire endpoint_i3_p5_c0_enqueue = endpoint_i3_p5_c0_producer_enqueue;
wire [31:0] endpoint_i3_p5_c0_enqueue_field0 = endpoint_i3_p5_c0_producer_field0;
wire endpoint_i3_p6_c0_handshake;
wire endpoint_i3_p6_c0_enqueue = endpoint_i3_p6_c0_producer_enqueue;
wire endpoint_i3_p6_c0_drained = (!endpoint_i3_p6_c0_producer_reserved);
wire [31:0] endpoint_i3_p6_c0_enqueue_field0 = endpoint_i3_p6_c0_producer_field0;
wire endpoint_i0_p6_c0_handshake;
wire endpoint_i0_p6_c0_enqueue = endpoint_i0_p6_c0_producer_enqueue;
wire endpoint_i0_p6_c0_drained = (!endpoint_i0_p6_c0_producer_reserved);
wire [31:0] endpoint_i0_p6_c0_enqueue_field0 = endpoint_i0_p6_c0_producer_field0;
wire [31:0] endpoint_i0_p6_c0_enqueue_field1 = endpoint_i0_p6_c0_producer_field1;
wire [31:0] endpoint_i0_p6_c0_enqueue_field2 = endpoint_i0_p6_c0_producer_field2;
wire [31:0] endpoint_i0_p6_c0_enqueue_field3 = endpoint_i0_p6_c0_producer_field3;
wire [31:0] endpoint_i0_p6_c0_enqueue_field4 = endpoint_i0_p6_c0_producer_field4;
wire [31:0] endpoint_i0_p6_c0_enqueue_field5 = endpoint_i0_p6_c0_producer_field5;
wire [31:0] endpoint_i0_p6_c0_enqueue_field6 = endpoint_i0_p6_c0_producer_field6;
wire [31:0] endpoint_i0_p6_c0_enqueue_field7 = endpoint_i0_p6_c0_producer_field7;
wire [31:0] endpoint_i0_p6_c0_enqueue_field8 = endpoint_i0_p6_c0_producer_field8;
wire [31:0] endpoint_i0_p6_c0_enqueue_field9 = endpoint_i0_p6_c0_producer_field9;
wire [31:0] endpoint_i0_p6_c0_enqueue_field10 = endpoint_i0_p6_c0_producer_field10;
wire endpoint_i0_p7_c0_handshake;
wire endpoint_i0_p7_c0_enqueue = endpoint_i0_p7_c0_producer_enqueue;
wire endpoint_i0_p7_c0_drained = (!endpoint_i0_p7_c0_producer_reserved);
wire [31:0] endpoint_i0_p7_c0_enqueue_field0 = endpoint_i0_p7_c0_producer_field0;
wire [31:0] endpoint_i0_p7_c0_enqueue_field1 = endpoint_i0_p7_c0_producer_field1;
wire [31:0] endpoint_i0_p7_c0_enqueue_field2 = endpoint_i0_p7_c0_producer_field2;
wire [31:0] endpoint_i0_p7_c0_enqueue_field3 = endpoint_i0_p7_c0_producer_field3;
wire [31:0] endpoint_i0_p7_c0_enqueue_field4 = endpoint_i0_p7_c0_producer_field4;
wire [31:0] endpoint_i0_p7_c0_enqueue_field5 = endpoint_i0_p7_c0_producer_field5;
wire [31:0] endpoint_i0_p7_c0_enqueue_field6 = endpoint_i0_p7_c0_producer_field6;
wire [31:0] endpoint_i0_p7_c0_enqueue_field7 = endpoint_i0_p7_c0_producer_field7;
wire [31:0] endpoint_i0_p7_c0_enqueue_field8 = endpoint_i0_p7_c0_producer_field8;
wire [31:0] endpoint_i0_p7_c0_enqueue_field9 = endpoint_i0_p7_c0_producer_field9;
wire [31:0] endpoint_i0_p7_c0_enqueue_field10 = endpoint_i0_p7_c0_producer_field10;
wire endpoint_i0_p8_c0_handshake;
wire endpoint_i0_p8_c0_enqueue = endpoint_i0_p8_c0_producer_enqueue;
wire endpoint_i0_p8_c0_drained = (!endpoint_i0_p8_c0_producer_reserved);
wire [31:0] endpoint_i0_p8_c0_enqueue_field0 = endpoint_i0_p8_c0_producer_field0;
wire [31:0] endpoint_i0_p8_c0_enqueue_field1 = endpoint_i0_p8_c0_producer_field1;
wire [31:0] endpoint_i0_p8_c0_enqueue_field2 = endpoint_i0_p8_c0_producer_field2;
wire [31:0] endpoint_i0_p8_c0_enqueue_field3 = endpoint_i0_p8_c0_producer_field3;
wire [31:0] endpoint_i0_p8_c0_enqueue_field4 = endpoint_i0_p8_c0_producer_field4;
wire [31:0] endpoint_i0_p8_c0_enqueue_field5 = endpoint_i0_p8_c0_producer_field5;
wire [31:0] endpoint_i0_p8_c0_enqueue_field6 = endpoint_i0_p8_c0_producer_field6;
wire [31:0] endpoint_i0_p8_c0_enqueue_field7 = endpoint_i0_p8_c0_producer_field7;
wire [31:0] endpoint_i0_p8_c0_enqueue_field8 = endpoint_i0_p8_c0_producer_field8;
wire endpoint_i0_p8_c0_enqueue_field9 = endpoint_i0_p8_c0_producer_field9;
wire endpoint_i0_p9_c0_handshake;
wire endpoint_i0_p9_c0_enqueue = endpoint_i0_p9_c0_producer_enqueue;
wire endpoint_i0_p9_c0_drained = (!endpoint_i0_p9_c0_producer_reserved);
wire [31:0] endpoint_i0_p9_c0_enqueue_field0 = endpoint_i0_p9_c0_producer_field0;
wire [31:0] endpoint_i0_p9_c0_enqueue_field1 = endpoint_i0_p9_c0_producer_field1;
wire [31:0] endpoint_i0_p9_c0_enqueue_field2 = endpoint_i0_p9_c0_producer_field2;
wire [31:0] endpoint_i0_p9_c0_enqueue_field3 = endpoint_i0_p9_c0_producer_field3;
wire [31:0] endpoint_i0_p9_c0_enqueue_field4 = endpoint_i0_p9_c0_producer_field4;
wire [31:0] endpoint_i0_p9_c0_enqueue_field5 = endpoint_i0_p9_c0_producer_field5;
wire [31:0] endpoint_i0_p9_c0_enqueue_field6 = endpoint_i0_p9_c0_producer_field6;
wire [31:0] endpoint_i0_p9_c0_enqueue_field7 = endpoint_i0_p9_c0_producer_field7;
wire [31:0] endpoint_i0_p9_c0_enqueue_field8 = endpoint_i0_p9_c0_producer_field8;
wire endpoint_i0_p9_c0_enqueue_field9 = endpoint_i0_p9_c0_producer_field9;
wire endpoint_i3_p8_c0_handshake;
wire endpoint_i3_p8_c0_enqueue = endpoint_i3_p8_c0_producer_enqueue;
wire [31:0] endpoint_i3_p8_c0_enqueue_field0 = endpoint_i3_p8_c0_producer_field0;
wire [31:0] endpoint_i3_p8_c0_enqueue_field1 = endpoint_i3_p8_c0_producer_field1;
wire [31:0] endpoint_i3_p8_c0_enqueue_field2 = endpoint_i3_p8_c0_producer_field2;
wire [31:0] endpoint_i3_p8_c0_enqueue_field3 = endpoint_i3_p8_c0_producer_field3;
wire [31:0] endpoint_i3_p8_c0_enqueue_field4 = endpoint_i3_p8_c0_producer_field4;
wire [31:0] endpoint_i3_p8_c0_enqueue_field5 = endpoint_i3_p8_c0_producer_field5;
wire [31:0] endpoint_i3_p8_c0_enqueue_field6 = endpoint_i3_p8_c0_producer_field6;
wire [31:0] endpoint_i3_p8_c0_enqueue_field7 = endpoint_i3_p8_c0_producer_field7;
wire [31:0] endpoint_i3_p8_c0_enqueue_field8 = endpoint_i3_p8_c0_producer_field8;
wire [31:0] endpoint_i3_p8_c0_enqueue_field9 = endpoint_i3_p8_c0_producer_field9;
wire [31:0] endpoint_i3_p8_c0_enqueue_field10 = endpoint_i3_p8_c0_producer_field10;
wire [31:0] endpoint_i3_p8_c0_enqueue_field11 = endpoint_i3_p8_c0_producer_field11;
wire [31:0] endpoint_i3_p8_c0_enqueue_field12 = endpoint_i3_p8_c0_producer_field12;
wire [31:0] endpoint_i3_p8_c0_enqueue_field13 = endpoint_i3_p8_c0_producer_field13;
wire [31:0] endpoint_i3_p8_c0_enqueue_field14 = endpoint_i3_p8_c0_producer_field14;
wire endpoint_i6_p6_c0_handshake;
wire endpoint_i6_p6_c0_enqueue = endpoint_i6_p6_c0_producer_enqueue;
wire [31:0] endpoint_i6_p6_c0_enqueue_field0 = endpoint_i6_p6_c0_producer_field0;
wire endpoint_i4_p4_c0_handshake;
wire endpoint_i4_p4_c0_enqueue = endpoint_i4_p4_c0_producer_enqueue;
wire [31:0] endpoint_i4_p4_c0_enqueue_field0 = endpoint_i4_p4_c0_producer_field0;
wire endpoint_i6_p10_c0_handshake;
wire endpoint_i6_p10_c0_enqueue = endpoint_i6_p10_c0_producer_enqueue;
wire [7:0] endpoint_i6_p10_c0_enqueue_field0 = endpoint_i6_p10_c0_producer_field0;
wire endpoint_i6_p11_c0_handshake;
wire endpoint_i6_p11_c0_enqueue = endpoint_i6_p11_c0_producer_enqueue;
wire [7:0] endpoint_i6_p11_c0_enqueue_field0 = endpoint_i6_p11_c0_producer_field0;
wire endpoint_i4_p5_c0_handshake;
wire endpoint_i4_p5_c0_enqueue = endpoint_i4_p5_c0_producer_enqueue;
wire [31:0] endpoint_i4_p5_c0_enqueue_field0 = endpoint_i4_p5_c0_producer_field0;
wire endpoint_i4_p6_c0_handshake;
wire endpoint_i4_p6_c0_enqueue = endpoint_i4_p6_c0_producer_enqueue;
wire endpoint_i4_p6_c0_drained = (!endpoint_i4_p6_c0_producer_reserved);
wire [31:0] endpoint_i4_p6_c0_enqueue_field0 = endpoint_i4_p6_c0_producer_field0;
wire endpoint_i1_p6_c0_handshake;
wire endpoint_i1_p6_c0_enqueue = endpoint_i1_p6_c0_producer_enqueue;
wire endpoint_i1_p6_c0_drained = (!endpoint_i1_p6_c0_producer_reserved);
wire [31:0] endpoint_i1_p6_c0_enqueue_field0 = endpoint_i1_p6_c0_producer_field0;
wire [31:0] endpoint_i1_p6_c0_enqueue_field1 = endpoint_i1_p6_c0_producer_field1;
wire [31:0] endpoint_i1_p6_c0_enqueue_field2 = endpoint_i1_p6_c0_producer_field2;
wire [31:0] endpoint_i1_p6_c0_enqueue_field3 = endpoint_i1_p6_c0_producer_field3;
wire [31:0] endpoint_i1_p6_c0_enqueue_field4 = endpoint_i1_p6_c0_producer_field4;
wire [31:0] endpoint_i1_p6_c0_enqueue_field5 = endpoint_i1_p6_c0_producer_field5;
wire [31:0] endpoint_i1_p6_c0_enqueue_field6 = endpoint_i1_p6_c0_producer_field6;
wire [31:0] endpoint_i1_p6_c0_enqueue_field7 = endpoint_i1_p6_c0_producer_field7;
wire [31:0] endpoint_i1_p6_c0_enqueue_field8 = endpoint_i1_p6_c0_producer_field8;
wire [31:0] endpoint_i1_p6_c0_enqueue_field9 = endpoint_i1_p6_c0_producer_field9;
wire [31:0] endpoint_i1_p6_c0_enqueue_field10 = endpoint_i1_p6_c0_producer_field10;
wire endpoint_i1_p7_c0_handshake;
wire endpoint_i1_p7_c0_enqueue = endpoint_i1_p7_c0_producer_enqueue;
wire endpoint_i1_p7_c0_drained = (!endpoint_i1_p7_c0_producer_reserved);
wire [31:0] endpoint_i1_p7_c0_enqueue_field0 = endpoint_i1_p7_c0_producer_field0;
wire [31:0] endpoint_i1_p7_c0_enqueue_field1 = endpoint_i1_p7_c0_producer_field1;
wire [31:0] endpoint_i1_p7_c0_enqueue_field2 = endpoint_i1_p7_c0_producer_field2;
wire [31:0] endpoint_i1_p7_c0_enqueue_field3 = endpoint_i1_p7_c0_producer_field3;
wire [31:0] endpoint_i1_p7_c0_enqueue_field4 = endpoint_i1_p7_c0_producer_field4;
wire [31:0] endpoint_i1_p7_c0_enqueue_field5 = endpoint_i1_p7_c0_producer_field5;
wire [31:0] endpoint_i1_p7_c0_enqueue_field6 = endpoint_i1_p7_c0_producer_field6;
wire [31:0] endpoint_i1_p7_c0_enqueue_field7 = endpoint_i1_p7_c0_producer_field7;
wire [31:0] endpoint_i1_p7_c0_enqueue_field8 = endpoint_i1_p7_c0_producer_field8;
wire [31:0] endpoint_i1_p7_c0_enqueue_field9 = endpoint_i1_p7_c0_producer_field9;
wire [31:0] endpoint_i1_p7_c0_enqueue_field10 = endpoint_i1_p7_c0_producer_field10;
wire endpoint_i1_p8_c0_handshake;
wire endpoint_i1_p8_c0_enqueue = endpoint_i1_p8_c0_producer_enqueue;
wire endpoint_i1_p8_c0_drained = (!endpoint_i1_p8_c0_producer_reserved);
wire [31:0] endpoint_i1_p8_c0_enqueue_field0 = endpoint_i1_p8_c0_producer_field0;
wire [31:0] endpoint_i1_p8_c0_enqueue_field1 = endpoint_i1_p8_c0_producer_field1;
wire [31:0] endpoint_i1_p8_c0_enqueue_field2 = endpoint_i1_p8_c0_producer_field2;
wire [31:0] endpoint_i1_p8_c0_enqueue_field3 = endpoint_i1_p8_c0_producer_field3;
wire [31:0] endpoint_i1_p8_c0_enqueue_field4 = endpoint_i1_p8_c0_producer_field4;
wire [31:0] endpoint_i1_p8_c0_enqueue_field5 = endpoint_i1_p8_c0_producer_field5;
wire [31:0] endpoint_i1_p8_c0_enqueue_field6 = endpoint_i1_p8_c0_producer_field6;
wire [31:0] endpoint_i1_p8_c0_enqueue_field7 = endpoint_i1_p8_c0_producer_field7;
wire [31:0] endpoint_i1_p8_c0_enqueue_field8 = endpoint_i1_p8_c0_producer_field8;
wire endpoint_i1_p8_c0_enqueue_field9 = endpoint_i1_p8_c0_producer_field9;
wire endpoint_i1_p9_c0_handshake;
wire endpoint_i1_p9_c0_enqueue = endpoint_i1_p9_c0_producer_enqueue;
wire endpoint_i1_p9_c0_drained = (!endpoint_i1_p9_c0_producer_reserved);
wire [31:0] endpoint_i1_p9_c0_enqueue_field0 = endpoint_i1_p9_c0_producer_field0;
wire [31:0] endpoint_i1_p9_c0_enqueue_field1 = endpoint_i1_p9_c0_producer_field1;
wire [31:0] endpoint_i1_p9_c0_enqueue_field2 = endpoint_i1_p9_c0_producer_field2;
wire [31:0] endpoint_i1_p9_c0_enqueue_field3 = endpoint_i1_p9_c0_producer_field3;
wire [31:0] endpoint_i1_p9_c0_enqueue_field4 = endpoint_i1_p9_c0_producer_field4;
wire [31:0] endpoint_i1_p9_c0_enqueue_field5 = endpoint_i1_p9_c0_producer_field5;
wire [31:0] endpoint_i1_p9_c0_enqueue_field6 = endpoint_i1_p9_c0_producer_field6;
wire [31:0] endpoint_i1_p9_c0_enqueue_field7 = endpoint_i1_p9_c0_producer_field7;
wire [31:0] endpoint_i1_p9_c0_enqueue_field8 = endpoint_i1_p9_c0_producer_field8;
wire endpoint_i1_p9_c0_enqueue_field9 = endpoint_i1_p9_c0_producer_field9;
wire endpoint_i4_p8_c0_handshake;
wire endpoint_i4_p8_c0_enqueue = endpoint_i4_p8_c0_producer_enqueue;
wire [31:0] endpoint_i4_p8_c0_enqueue_field0 = endpoint_i4_p8_c0_producer_field0;
wire [31:0] endpoint_i4_p8_c0_enqueue_field1 = endpoint_i4_p8_c0_producer_field1;
wire [31:0] endpoint_i4_p8_c0_enqueue_field2 = endpoint_i4_p8_c0_producer_field2;
wire [31:0] endpoint_i4_p8_c0_enqueue_field3 = endpoint_i4_p8_c0_producer_field3;
wire [31:0] endpoint_i4_p8_c0_enqueue_field4 = endpoint_i4_p8_c0_producer_field4;
wire [31:0] endpoint_i4_p8_c0_enqueue_field5 = endpoint_i4_p8_c0_producer_field5;
wire [31:0] endpoint_i4_p8_c0_enqueue_field6 = endpoint_i4_p8_c0_producer_field6;
wire [31:0] endpoint_i4_p8_c0_enqueue_field7 = endpoint_i4_p8_c0_producer_field7;
wire [31:0] endpoint_i4_p8_c0_enqueue_field8 = endpoint_i4_p8_c0_producer_field8;
wire [31:0] endpoint_i4_p8_c0_enqueue_field9 = endpoint_i4_p8_c0_producer_field9;
wire [31:0] endpoint_i4_p8_c0_enqueue_field10 = endpoint_i4_p8_c0_producer_field10;
wire [31:0] endpoint_i4_p8_c0_enqueue_field11 = endpoint_i4_p8_c0_producer_field11;
wire [31:0] endpoint_i4_p8_c0_enqueue_field12 = endpoint_i4_p8_c0_producer_field12;
wire [31:0] endpoint_i4_p8_c0_enqueue_field13 = endpoint_i4_p8_c0_producer_field13;
wire [31:0] endpoint_i4_p8_c0_enqueue_field14 = endpoint_i4_p8_c0_producer_field14;
wire endpoint_i6_p7_c0_handshake;
wire endpoint_i6_p7_c0_enqueue = endpoint_i6_p7_c0_producer_enqueue;
wire [31:0] endpoint_i6_p7_c0_enqueue_field0 = endpoint_i6_p7_c0_producer_field0;
wire endpoint_i5_p3_c0_handshake;
wire endpoint_i5_p3_c0_enqueue = endpoint_i5_p3_c0_producer_enqueue;
wire [31:0] endpoint_i5_p3_c0_enqueue_field0 = endpoint_i5_p3_c0_producer_field0;
wire endpoint_i6_p12_c0_handshake;
wire endpoint_i6_p12_c0_enqueue = endpoint_i6_p12_c0_producer_enqueue;
wire [7:0] endpoint_i6_p12_c0_enqueue_field0 = endpoint_i6_p12_c0_producer_field0;
wire endpoint_i6_p13_c0_handshake;
wire endpoint_i6_p13_c0_enqueue = endpoint_i6_p13_c0_producer_enqueue;
wire [7:0] endpoint_i6_p13_c0_enqueue_field0 = endpoint_i6_p13_c0_producer_field0;
wire endpoint_i5_p4_c0_handshake;
wire endpoint_i5_p4_c0_enqueue = endpoint_i5_p4_c0_producer_enqueue;
wire [31:0] endpoint_i5_p4_c0_enqueue_field0 = endpoint_i5_p4_c0_producer_field0;
wire endpoint_i5_p5_c0_handshake;
wire endpoint_i5_p5_c0_enqueue = endpoint_i5_p5_c0_producer_enqueue;
wire endpoint_i5_p5_c0_drained = (!endpoint_i5_p5_c0_producer_reserved);
wire [31:0] endpoint_i5_p5_c0_enqueue_field0 = endpoint_i5_p5_c0_producer_field0;
wire endpoint_i2_p6_c0_handshake;
wire endpoint_i2_p6_c0_enqueue = endpoint_i2_p6_c0_producer_enqueue;
wire endpoint_i2_p6_c0_drained = (!endpoint_i2_p6_c0_producer_reserved);
wire [31:0] endpoint_i2_p6_c0_enqueue_field0 = endpoint_i2_p6_c0_producer_field0;
wire [31:0] endpoint_i2_p6_c0_enqueue_field1 = endpoint_i2_p6_c0_producer_field1;
wire [31:0] endpoint_i2_p6_c0_enqueue_field2 = endpoint_i2_p6_c0_producer_field2;
wire [31:0] endpoint_i2_p6_c0_enqueue_field3 = endpoint_i2_p6_c0_producer_field3;
wire [31:0] endpoint_i2_p6_c0_enqueue_field4 = endpoint_i2_p6_c0_producer_field4;
wire [31:0] endpoint_i2_p6_c0_enqueue_field5 = endpoint_i2_p6_c0_producer_field5;
wire [31:0] endpoint_i2_p6_c0_enqueue_field6 = endpoint_i2_p6_c0_producer_field6;
wire [31:0] endpoint_i2_p6_c0_enqueue_field7 = endpoint_i2_p6_c0_producer_field7;
wire [31:0] endpoint_i2_p6_c0_enqueue_field8 = endpoint_i2_p6_c0_producer_field8;
wire [31:0] endpoint_i2_p6_c0_enqueue_field9 = endpoint_i2_p6_c0_producer_field9;
wire [31:0] endpoint_i2_p6_c0_enqueue_field10 = endpoint_i2_p6_c0_producer_field10;
wire endpoint_i2_p7_c0_handshake;
wire endpoint_i2_p7_c0_enqueue = endpoint_i2_p7_c0_producer_enqueue;
wire endpoint_i2_p7_c0_drained = (!endpoint_i2_p7_c0_producer_reserved);
wire [31:0] endpoint_i2_p7_c0_enqueue_field0 = endpoint_i2_p7_c0_producer_field0;
wire [31:0] endpoint_i2_p7_c0_enqueue_field1 = endpoint_i2_p7_c0_producer_field1;
wire [31:0] endpoint_i2_p7_c0_enqueue_field2 = endpoint_i2_p7_c0_producer_field2;
wire [31:0] endpoint_i2_p7_c0_enqueue_field3 = endpoint_i2_p7_c0_producer_field3;
wire [31:0] endpoint_i2_p7_c0_enqueue_field4 = endpoint_i2_p7_c0_producer_field4;
wire [31:0] endpoint_i2_p7_c0_enqueue_field5 = endpoint_i2_p7_c0_producer_field5;
wire [31:0] endpoint_i2_p7_c0_enqueue_field6 = endpoint_i2_p7_c0_producer_field6;
wire [31:0] endpoint_i2_p7_c0_enqueue_field7 = endpoint_i2_p7_c0_producer_field7;
wire [31:0] endpoint_i2_p7_c0_enqueue_field8 = endpoint_i2_p7_c0_producer_field8;
wire [31:0] endpoint_i2_p7_c0_enqueue_field9 = endpoint_i2_p7_c0_producer_field9;
wire [31:0] endpoint_i2_p7_c0_enqueue_field10 = endpoint_i2_p7_c0_producer_field10;
wire endpoint_i2_p8_c0_handshake;
wire endpoint_i2_p8_c0_enqueue = endpoint_i2_p8_c0_producer_enqueue;
wire endpoint_i2_p8_c0_drained = (!endpoint_i2_p8_c0_producer_reserved);
wire [31:0] endpoint_i2_p8_c0_enqueue_field0 = endpoint_i2_p8_c0_producer_field0;
wire [31:0] endpoint_i2_p8_c0_enqueue_field1 = endpoint_i2_p8_c0_producer_field1;
wire [31:0] endpoint_i2_p8_c0_enqueue_field2 = endpoint_i2_p8_c0_producer_field2;
wire [31:0] endpoint_i2_p8_c0_enqueue_field3 = endpoint_i2_p8_c0_producer_field3;
wire [31:0] endpoint_i2_p8_c0_enqueue_field4 = endpoint_i2_p8_c0_producer_field4;
wire [31:0] endpoint_i2_p8_c0_enqueue_field5 = endpoint_i2_p8_c0_producer_field5;
wire [31:0] endpoint_i2_p8_c0_enqueue_field6 = endpoint_i2_p8_c0_producer_field6;
wire [31:0] endpoint_i2_p8_c0_enqueue_field7 = endpoint_i2_p8_c0_producer_field7;
wire [31:0] endpoint_i2_p8_c0_enqueue_field8 = endpoint_i2_p8_c0_producer_field8;
wire endpoint_i2_p8_c0_enqueue_field9 = endpoint_i2_p8_c0_producer_field9;
wire endpoint_i2_p9_c0_handshake;
wire endpoint_i2_p9_c0_enqueue = endpoint_i2_p9_c0_producer_enqueue;
wire endpoint_i2_p9_c0_drained = (!endpoint_i2_p9_c0_producer_reserved);
wire [31:0] endpoint_i2_p9_c0_enqueue_field0 = endpoint_i2_p9_c0_producer_field0;
wire [31:0] endpoint_i2_p9_c0_enqueue_field1 = endpoint_i2_p9_c0_producer_field1;
wire [31:0] endpoint_i2_p9_c0_enqueue_field2 = endpoint_i2_p9_c0_producer_field2;
wire [31:0] endpoint_i2_p9_c0_enqueue_field3 = endpoint_i2_p9_c0_producer_field3;
wire [31:0] endpoint_i2_p9_c0_enqueue_field4 = endpoint_i2_p9_c0_producer_field4;
wire [31:0] endpoint_i2_p9_c0_enqueue_field5 = endpoint_i2_p9_c0_producer_field5;
wire [31:0] endpoint_i2_p9_c0_enqueue_field6 = endpoint_i2_p9_c0_producer_field6;
wire [31:0] endpoint_i2_p9_c0_enqueue_field7 = endpoint_i2_p9_c0_producer_field7;
wire [31:0] endpoint_i2_p9_c0_enqueue_field8 = endpoint_i2_p9_c0_producer_field8;
wire endpoint_i2_p9_c0_enqueue_field9 = endpoint_i2_p9_c0_producer_field9;
wire endpoint_i5_p6_c0_handshake;
wire endpoint_i5_p6_c0_enqueue = endpoint_i5_p6_c0_producer_enqueue;
wire [31:0] endpoint_i5_p6_c0_enqueue_field0 = endpoint_i5_p6_c0_producer_field0;
wire [31:0] endpoint_i5_p6_c0_enqueue_field1 = endpoint_i5_p6_c0_producer_field1;
wire [31:0] endpoint_i5_p6_c0_enqueue_field2 = endpoint_i5_p6_c0_producer_field2;
wire [31:0] endpoint_i5_p6_c0_enqueue_field3 = endpoint_i5_p6_c0_producer_field3;
wire [31:0] endpoint_i5_p6_c0_enqueue_field4 = endpoint_i5_p6_c0_producer_field4;
wire [31:0] endpoint_i5_p6_c0_enqueue_field5 = endpoint_i5_p6_c0_producer_field5;
wire [31:0] endpoint_i5_p6_c0_enqueue_field6 = endpoint_i5_p6_c0_producer_field6;
wire [31:0] endpoint_i5_p6_c0_enqueue_field7 = endpoint_i5_p6_c0_producer_field7;
wire [31:0] endpoint_i5_p6_c0_enqueue_field8 = endpoint_i5_p6_c0_producer_field8;
wire [31:0] endpoint_i5_p6_c0_enqueue_field9 = endpoint_i5_p6_c0_producer_field9;
wire [31:0] endpoint_i5_p6_c0_enqueue_field10 = endpoint_i5_p6_c0_producer_field10;
wire [31:0] endpoint_i5_p6_c0_enqueue_field11 = endpoint_i5_p6_c0_producer_field11;
wire [31:0] endpoint_i5_p6_c0_enqueue_field12 = endpoint_i5_p6_c0_producer_field12;
wire [31:0] endpoint_i5_p6_c0_enqueue_field13 = endpoint_i5_p6_c0_producer_field13;
wire [31:0] endpoint_i5_p6_c0_enqueue_field14 = endpoint_i5_p6_c0_producer_field14;
wire endpoint_i3_p7_c0_handshake;
wire endpoint_i3_p7_c0_enqueue = endpoint_i3_p7_c0_producer_enqueue;
wire [7:0] endpoint_i3_p7_c0_enqueue_field0 = endpoint_i3_p7_c0_producer_field0;
wire endpoint_i4_p7_c0_handshake;
wire endpoint_i4_p7_c0_enqueue = endpoint_i4_p7_c0_producer_enqueue;
wire [7:0] endpoint_i4_p7_c0_enqueue_field0 = endpoint_i4_p7_c0_producer_field0;
wire endpoint_i6_p16_c0_handshake;
wire endpoint_i6_p16_c0_enqueue = endpoint_i6_p16_c0_producer_enqueue;
wire [31:0] endpoint_i6_p16_c0_enqueue_field0 = endpoint_i6_p16_c0_producer_field0;
wire [31:0] endpoint_i6_p16_c0_enqueue_field1 = endpoint_i6_p16_c0_producer_field1;
wire [31:0] endpoint_i6_p16_c0_enqueue_field2 = endpoint_i6_p16_c0_producer_field2;
wire [31:0] endpoint_i6_p16_c0_enqueue_field3 = endpoint_i6_p16_c0_producer_field3;
wire [31:0] endpoint_i6_p16_c0_enqueue_field4 = endpoint_i6_p16_c0_producer_field4;
wire [31:0] endpoint_i6_p16_c0_enqueue_field5 = endpoint_i6_p16_c0_producer_field5;
wire [31:0] endpoint_i6_p16_c0_enqueue_field6 = endpoint_i6_p16_c0_producer_field6;
wire [31:0] endpoint_i6_p16_c0_enqueue_field7 = endpoint_i6_p16_c0_producer_field7;
wire [31:0] endpoint_i6_p16_c0_enqueue_field8 = endpoint_i6_p16_c0_producer_field8;
wire [31:0] endpoint_i6_p16_c0_enqueue_field9 = endpoint_i6_p16_c0_producer_field9;
wire [31:0] endpoint_i6_p16_c0_enqueue_field10 = endpoint_i6_p16_c0_producer_field10;
wire [31:0] endpoint_i6_p16_c0_enqueue_field11 = endpoint_i6_p16_c0_producer_field11;
wire endpoint_i7_p7_c0_handshake;
wire endpoint_i7_p7_c0_enqueue = endpoint_i7_p7_c0_producer_enqueue;
wire [7:0] endpoint_i7_p7_c0_enqueue_field0 = endpoint_i7_p7_c0_producer_field0;
wire endpoint_i6_p18_c0_handshake;
wire endpoint_i6_p18_c0_enqueue = endpoint_i6_p18_c0_producer_enqueue;
wire [7:0] endpoint_i6_p18_c0_enqueue_field0 = endpoint_i6_p18_c0_producer_field0;
wire endpoint_i8_p2_c0_handshake;
wire endpoint_i8_p2_c0_enqueue = endpoint_i8_p2_c0_producer_enqueue;
wire [7:0] endpoint_i8_p2_c0_enqueue_field0 = endpoint_i8_p2_c0_producer_field0;
wire endpoint_i7_p9_c0_handshake;
wire endpoint_i7_p9_c0_enqueue = endpoint_i7_p9_c0_producer_enqueue;
wire [31:0] endpoint_i7_p9_c0_enqueue_field0 = endpoint_i7_p9_c0_producer_field0;
wire [31:0] endpoint_i7_p9_c0_enqueue_field1 = endpoint_i7_p9_c0_producer_field1;
wire [31:0] endpoint_i7_p9_c0_enqueue_field2 = endpoint_i7_p9_c0_producer_field2;
wire [31:0] endpoint_i7_p9_c0_enqueue_field3 = endpoint_i7_p9_c0_producer_field3;
wire [31:0] endpoint_i7_p9_c0_enqueue_field4 = endpoint_i7_p9_c0_producer_field4;
wire [31:0] endpoint_i7_p9_c0_enqueue_field5 = endpoint_i7_p9_c0_producer_field5;
wire [31:0] endpoint_i7_p9_c0_enqueue_field6 = endpoint_i7_p9_c0_producer_field6;
wire [31:0] endpoint_i7_p9_c0_enqueue_field7 = endpoint_i7_p9_c0_producer_field7;
wire [31:0] endpoint_i7_p9_c0_enqueue_field8 = endpoint_i7_p9_c0_producer_field8;
wire endpoint_i7_p9_c0_enqueue_field9 = endpoint_i7_p9_c0_producer_field9;
wire [31:0] endpoint_i6_p5_c0_field0;
wire [1:0] endpoint_i6_p5_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint0_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p5_c0_enqueue),
    .pop(endpoint_i6_p5_c0_handshake),
    .din({endpoint_i6_p5_c0_enqueue_field0}),
    .dout({endpoint_i6_p5_c0_field0}),
    .occupancy(endpoint_i6_p5_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p5_c0_enqueue && !endpoint_i6_p5_c0_handshake && endpoint_i6_p5_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p5_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i3_p4_c0_field0;
wire [1:0] endpoint_i3_p4_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint1_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i3_p4_c0_enqueue),
    .pop(endpoint_i3_p4_c0_handshake),
    .din({endpoint_i3_p4_c0_enqueue_field0}),
    .dout({endpoint_i3_p4_c0_field0}),
    .occupancy(endpoint_i3_p4_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i3_p4_c0_enqueue && !endpoint_i3_p4_c0_handshake && endpoint_i3_p4_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i3_p4_c0_occupancy overflow");
`endif
wire endpoint_i6_p8_c0_field0_raw;
wire [7:0] endpoint_i6_p8_c0_field0 = {7'd0, endpoint_i6_p8_c0_field0_raw};
wire [1:0] endpoint_i6_p8_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(2),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint2_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p8_c0_enqueue),
    .pop(endpoint_i6_p8_c0_handshake),
    .din({endpoint_i6_p8_c0_enqueue_field0[0]}),
    .dout({endpoint_i6_p8_c0_field0_raw}),
    .occupancy(endpoint_i6_p8_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p8_c0_enqueue && !endpoint_i6_p8_c0_handshake && endpoint_i6_p8_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p8_c0_occupancy overflow");
`endif
wire endpoint_i6_p9_c0_field0_raw;
wire [7:0] endpoint_i6_p9_c0_field0 = {7'd0, endpoint_i6_p9_c0_field0_raw};
wire [1:0] endpoint_i6_p9_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(2),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint3_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p9_c0_enqueue),
    .pop(endpoint_i6_p9_c0_handshake),
    .din({endpoint_i6_p9_c0_enqueue_field0[0]}),
    .dout({endpoint_i6_p9_c0_field0_raw}),
    .occupancy(endpoint_i6_p9_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p9_c0_enqueue && !endpoint_i6_p9_c0_handshake && endpoint_i6_p9_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p9_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i3_p5_c0_field0;
wire [1:0] endpoint_i3_p5_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint4_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i3_p5_c0_enqueue),
    .pop(endpoint_i3_p5_c0_handshake),
    .din({endpoint_i3_p5_c0_enqueue_field0}),
    .dout({endpoint_i3_p5_c0_field0}),
    .occupancy(endpoint_i3_p5_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i3_p5_c0_enqueue && !endpoint_i3_p5_c0_handshake && endpoint_i3_p5_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i3_p5_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i3_p6_c0_field0;
wire [1:0] endpoint_i3_p6_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint5_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i3_p6_c0_enqueue),
    .pop(endpoint_i3_p6_c0_handshake),
    .din({endpoint_i3_p6_c0_enqueue_field0}),
    .dout({endpoint_i3_p6_c0_field0}),
    .occupancy(endpoint_i3_p6_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i3_p6_c0_enqueue && !endpoint_i3_p6_c0_handshake && endpoint_i3_p6_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i3_p6_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i0_p6_c0_field0;
wire [31:0] endpoint_i0_p6_c0_field1;
wire [31:0] endpoint_i0_p6_c0_field2;
wire [31:0] endpoint_i0_p6_c0_field3;
wire [31:0] endpoint_i0_p6_c0_field4;
wire [31:0] endpoint_i0_p6_c0_field5;
wire [31:0] endpoint_i0_p6_c0_field6;
wire [31:0] endpoint_i0_p6_c0_field7;
wire [31:0] endpoint_i0_p6_c0_field8;
wire [31:0] endpoint_i0_p6_c0_field9;
wire [31:0] endpoint_i0_p6_c0_field10;
wire [1:0] endpoint_i0_p6_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(352),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint6_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p6_c0_enqueue),
    .pop(endpoint_i0_p6_c0_handshake),
    .din({endpoint_i0_p6_c0_enqueue_field10, endpoint_i0_p6_c0_enqueue_field9, endpoint_i0_p6_c0_enqueue_field8, endpoint_i0_p6_c0_enqueue_field7, endpoint_i0_p6_c0_enqueue_field6, endpoint_i0_p6_c0_enqueue_field5, endpoint_i0_p6_c0_enqueue_field4, endpoint_i0_p6_c0_enqueue_field3, endpoint_i0_p6_c0_enqueue_field2, endpoint_i0_p6_c0_enqueue_field1, endpoint_i0_p6_c0_enqueue_field0}),
    .dout({endpoint_i0_p6_c0_field10, endpoint_i0_p6_c0_field9, endpoint_i0_p6_c0_field8, endpoint_i0_p6_c0_field7, endpoint_i0_p6_c0_field6, endpoint_i0_p6_c0_field5, endpoint_i0_p6_c0_field4, endpoint_i0_p6_c0_field3, endpoint_i0_p6_c0_field2, endpoint_i0_p6_c0_field1, endpoint_i0_p6_c0_field0}),
    .occupancy(endpoint_i0_p6_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p6_c0_enqueue && !endpoint_i0_p6_c0_handshake && endpoint_i0_p6_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i0_p6_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i0_p7_c0_field0;
wire [31:0] endpoint_i0_p7_c0_field1;
wire [31:0] endpoint_i0_p7_c0_field2;
wire [31:0] endpoint_i0_p7_c0_field3;
wire [31:0] endpoint_i0_p7_c0_field4;
wire [31:0] endpoint_i0_p7_c0_field5;
wire [31:0] endpoint_i0_p7_c0_field6;
wire [31:0] endpoint_i0_p7_c0_field7;
wire [31:0] endpoint_i0_p7_c0_field8;
wire [31:0] endpoint_i0_p7_c0_field9;
wire [31:0] endpoint_i0_p7_c0_field10;
wire [1:0] endpoint_i0_p7_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(352),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint7_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p7_c0_enqueue),
    .pop(endpoint_i0_p7_c0_handshake),
    .din({endpoint_i0_p7_c0_enqueue_field10, endpoint_i0_p7_c0_enqueue_field9, endpoint_i0_p7_c0_enqueue_field8, endpoint_i0_p7_c0_enqueue_field7, endpoint_i0_p7_c0_enqueue_field6, endpoint_i0_p7_c0_enqueue_field5, endpoint_i0_p7_c0_enqueue_field4, endpoint_i0_p7_c0_enqueue_field3, endpoint_i0_p7_c0_enqueue_field2, endpoint_i0_p7_c0_enqueue_field1, endpoint_i0_p7_c0_enqueue_field0}),
    .dout({endpoint_i0_p7_c0_field10, endpoint_i0_p7_c0_field9, endpoint_i0_p7_c0_field8, endpoint_i0_p7_c0_field7, endpoint_i0_p7_c0_field6, endpoint_i0_p7_c0_field5, endpoint_i0_p7_c0_field4, endpoint_i0_p7_c0_field3, endpoint_i0_p7_c0_field2, endpoint_i0_p7_c0_field1, endpoint_i0_p7_c0_field0}),
    .occupancy(endpoint_i0_p7_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p7_c0_enqueue && !endpoint_i0_p7_c0_handshake && endpoint_i0_p7_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i0_p7_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i0_p8_c0_field0;
wire [31:0] endpoint_i0_p8_c0_field1;
wire [31:0] endpoint_i0_p8_c0_field2;
wire [31:0] endpoint_i0_p8_c0_field3;
wire [31:0] endpoint_i0_p8_c0_field4;
wire [31:0] endpoint_i0_p8_c0_field5;
wire [31:0] endpoint_i0_p8_c0_field6;
wire [31:0] endpoint_i0_p8_c0_field7;
wire [31:0] endpoint_i0_p8_c0_field8;
wire endpoint_i0_p8_c0_field9;
wire [1:0] endpoint_i0_p8_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(289),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint8_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p8_c0_enqueue),
    .pop(endpoint_i0_p8_c0_handshake),
    .din({endpoint_i0_p8_c0_enqueue_field9, endpoint_i0_p8_c0_enqueue_field8, endpoint_i0_p8_c0_enqueue_field7, endpoint_i0_p8_c0_enqueue_field6, endpoint_i0_p8_c0_enqueue_field5, endpoint_i0_p8_c0_enqueue_field4, endpoint_i0_p8_c0_enqueue_field3, endpoint_i0_p8_c0_enqueue_field2, endpoint_i0_p8_c0_enqueue_field1, endpoint_i0_p8_c0_enqueue_field0}),
    .dout({endpoint_i0_p8_c0_field9, endpoint_i0_p8_c0_field8, endpoint_i0_p8_c0_field7, endpoint_i0_p8_c0_field6, endpoint_i0_p8_c0_field5, endpoint_i0_p8_c0_field4, endpoint_i0_p8_c0_field3, endpoint_i0_p8_c0_field2, endpoint_i0_p8_c0_field1, endpoint_i0_p8_c0_field0}),
    .occupancy(endpoint_i0_p8_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p8_c0_enqueue && !endpoint_i0_p8_c0_handshake && endpoint_i0_p8_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i0_p8_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i0_p9_c0_field0;
wire [31:0] endpoint_i0_p9_c0_field1;
wire [31:0] endpoint_i0_p9_c0_field2;
wire [31:0] endpoint_i0_p9_c0_field3;
wire [31:0] endpoint_i0_p9_c0_field4;
wire [31:0] endpoint_i0_p9_c0_field5;
wire [31:0] endpoint_i0_p9_c0_field6;
wire [31:0] endpoint_i0_p9_c0_field7;
wire [31:0] endpoint_i0_p9_c0_field8;
wire endpoint_i0_p9_c0_field9;
wire [1:0] endpoint_i0_p9_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(289),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint9_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p9_c0_enqueue),
    .pop(endpoint_i0_p9_c0_handshake),
    .din({endpoint_i0_p9_c0_enqueue_field9, endpoint_i0_p9_c0_enqueue_field8, endpoint_i0_p9_c0_enqueue_field7, endpoint_i0_p9_c0_enqueue_field6, endpoint_i0_p9_c0_enqueue_field5, endpoint_i0_p9_c0_enqueue_field4, endpoint_i0_p9_c0_enqueue_field3, endpoint_i0_p9_c0_enqueue_field2, endpoint_i0_p9_c0_enqueue_field1, endpoint_i0_p9_c0_enqueue_field0}),
    .dout({endpoint_i0_p9_c0_field9, endpoint_i0_p9_c0_field8, endpoint_i0_p9_c0_field7, endpoint_i0_p9_c0_field6, endpoint_i0_p9_c0_field5, endpoint_i0_p9_c0_field4, endpoint_i0_p9_c0_field3, endpoint_i0_p9_c0_field2, endpoint_i0_p9_c0_field1, endpoint_i0_p9_c0_field0}),
    .occupancy(endpoint_i0_p9_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p9_c0_enqueue && !endpoint_i0_p9_c0_handshake && endpoint_i0_p9_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i0_p9_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i3_p8_c0_field0;
wire [31:0] endpoint_i3_p8_c0_field1;
wire [31:0] endpoint_i3_p8_c0_field2;
wire [31:0] endpoint_i3_p8_c0_field3;
wire [31:0] endpoint_i3_p8_c0_field4;
wire [31:0] endpoint_i3_p8_c0_field5;
wire [31:0] endpoint_i3_p8_c0_field6;
wire [31:0] endpoint_i3_p8_c0_field7;
wire [31:0] endpoint_i3_p8_c0_field8;
wire [31:0] endpoint_i3_p8_c0_field9;
wire [31:0] endpoint_i3_p8_c0_field10;
wire [31:0] endpoint_i3_p8_c0_field11;
wire [31:0] endpoint_i3_p8_c0_field12;
wire [31:0] endpoint_i3_p8_c0_field13;
wire [31:0] endpoint_i3_p8_c0_field14;
wire [1:0] endpoint_i3_p8_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(480),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint10_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i3_p8_c0_enqueue),
    .pop(endpoint_i3_p8_c0_handshake),
    .din({endpoint_i3_p8_c0_enqueue_field14, endpoint_i3_p8_c0_enqueue_field13, endpoint_i3_p8_c0_enqueue_field12, endpoint_i3_p8_c0_enqueue_field11, endpoint_i3_p8_c0_enqueue_field10, endpoint_i3_p8_c0_enqueue_field9, endpoint_i3_p8_c0_enqueue_field8, endpoint_i3_p8_c0_enqueue_field7, endpoint_i3_p8_c0_enqueue_field6, endpoint_i3_p8_c0_enqueue_field5, endpoint_i3_p8_c0_enqueue_field4, endpoint_i3_p8_c0_enqueue_field3, endpoint_i3_p8_c0_enqueue_field2, endpoint_i3_p8_c0_enqueue_field1, endpoint_i3_p8_c0_enqueue_field0}),
    .dout({endpoint_i3_p8_c0_field14, endpoint_i3_p8_c0_field13, endpoint_i3_p8_c0_field12, endpoint_i3_p8_c0_field11, endpoint_i3_p8_c0_field10, endpoint_i3_p8_c0_field9, endpoint_i3_p8_c0_field8, endpoint_i3_p8_c0_field7, endpoint_i3_p8_c0_field6, endpoint_i3_p8_c0_field5, endpoint_i3_p8_c0_field4, endpoint_i3_p8_c0_field3, endpoint_i3_p8_c0_field2, endpoint_i3_p8_c0_field1, endpoint_i3_p8_c0_field0}),
    .occupancy(endpoint_i3_p8_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i3_p8_c0_enqueue && !endpoint_i3_p8_c0_handshake && endpoint_i3_p8_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i3_p8_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i6_p6_c0_field0;
wire [1:0] endpoint_i6_p6_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint11_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p6_c0_enqueue),
    .pop(endpoint_i6_p6_c0_handshake),
    .din({endpoint_i6_p6_c0_enqueue_field0}),
    .dout({endpoint_i6_p6_c0_field0}),
    .occupancy(endpoint_i6_p6_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p6_c0_enqueue && !endpoint_i6_p6_c0_handshake && endpoint_i6_p6_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p6_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i4_p4_c0_field0;
wire [1:0] endpoint_i4_p4_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint12_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i4_p4_c0_enqueue),
    .pop(endpoint_i4_p4_c0_handshake),
    .din({endpoint_i4_p4_c0_enqueue_field0}),
    .dout({endpoint_i4_p4_c0_field0}),
    .occupancy(endpoint_i4_p4_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i4_p4_c0_enqueue && !endpoint_i4_p4_c0_handshake && endpoint_i4_p4_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i4_p4_c0_occupancy overflow");
`endif
wire endpoint_i6_p10_c0_field0_raw;
wire [7:0] endpoint_i6_p10_c0_field0 = {7'd0, endpoint_i6_p10_c0_field0_raw};
wire [1:0] endpoint_i6_p10_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(2),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint13_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p10_c0_enqueue),
    .pop(endpoint_i6_p10_c0_handshake),
    .din({endpoint_i6_p10_c0_enqueue_field0[0]}),
    .dout({endpoint_i6_p10_c0_field0_raw}),
    .occupancy(endpoint_i6_p10_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p10_c0_enqueue && !endpoint_i6_p10_c0_handshake && endpoint_i6_p10_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p10_c0_occupancy overflow");
`endif
wire endpoint_i6_p11_c0_field0_raw;
wire [7:0] endpoint_i6_p11_c0_field0 = {7'd0, endpoint_i6_p11_c0_field0_raw};
wire [1:0] endpoint_i6_p11_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(2),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint14_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p11_c0_enqueue),
    .pop(endpoint_i6_p11_c0_handshake),
    .din({endpoint_i6_p11_c0_enqueue_field0[0]}),
    .dout({endpoint_i6_p11_c0_field0_raw}),
    .occupancy(endpoint_i6_p11_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p11_c0_enqueue && !endpoint_i6_p11_c0_handshake && endpoint_i6_p11_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p11_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i4_p5_c0_field0;
wire [1:0] endpoint_i4_p5_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint15_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i4_p5_c0_enqueue),
    .pop(endpoint_i4_p5_c0_handshake),
    .din({endpoint_i4_p5_c0_enqueue_field0}),
    .dout({endpoint_i4_p5_c0_field0}),
    .occupancy(endpoint_i4_p5_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i4_p5_c0_enqueue && !endpoint_i4_p5_c0_handshake && endpoint_i4_p5_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i4_p5_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i4_p6_c0_field0;
wire [1:0] endpoint_i4_p6_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint16_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i4_p6_c0_enqueue),
    .pop(endpoint_i4_p6_c0_handshake),
    .din({endpoint_i4_p6_c0_enqueue_field0}),
    .dout({endpoint_i4_p6_c0_field0}),
    .occupancy(endpoint_i4_p6_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i4_p6_c0_enqueue && !endpoint_i4_p6_c0_handshake && endpoint_i4_p6_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i4_p6_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i1_p6_c0_field0;
wire [31:0] endpoint_i1_p6_c0_field1;
wire [31:0] endpoint_i1_p6_c0_field2;
wire [31:0] endpoint_i1_p6_c0_field3;
wire [31:0] endpoint_i1_p6_c0_field4;
wire [31:0] endpoint_i1_p6_c0_field5;
wire [31:0] endpoint_i1_p6_c0_field6;
wire [31:0] endpoint_i1_p6_c0_field7;
wire [31:0] endpoint_i1_p6_c0_field8;
wire [31:0] endpoint_i1_p6_c0_field9;
wire [31:0] endpoint_i1_p6_c0_field10;
wire [1:0] endpoint_i1_p6_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(352),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint17_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i1_p6_c0_enqueue),
    .pop(endpoint_i1_p6_c0_handshake),
    .din({endpoint_i1_p6_c0_enqueue_field10, endpoint_i1_p6_c0_enqueue_field9, endpoint_i1_p6_c0_enqueue_field8, endpoint_i1_p6_c0_enqueue_field7, endpoint_i1_p6_c0_enqueue_field6, endpoint_i1_p6_c0_enqueue_field5, endpoint_i1_p6_c0_enqueue_field4, endpoint_i1_p6_c0_enqueue_field3, endpoint_i1_p6_c0_enqueue_field2, endpoint_i1_p6_c0_enqueue_field1, endpoint_i1_p6_c0_enqueue_field0}),
    .dout({endpoint_i1_p6_c0_field10, endpoint_i1_p6_c0_field9, endpoint_i1_p6_c0_field8, endpoint_i1_p6_c0_field7, endpoint_i1_p6_c0_field6, endpoint_i1_p6_c0_field5, endpoint_i1_p6_c0_field4, endpoint_i1_p6_c0_field3, endpoint_i1_p6_c0_field2, endpoint_i1_p6_c0_field1, endpoint_i1_p6_c0_field0}),
    .occupancy(endpoint_i1_p6_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i1_p6_c0_enqueue && !endpoint_i1_p6_c0_handshake && endpoint_i1_p6_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i1_p6_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i1_p7_c0_field0;
wire [31:0] endpoint_i1_p7_c0_field1;
wire [31:0] endpoint_i1_p7_c0_field2;
wire [31:0] endpoint_i1_p7_c0_field3;
wire [31:0] endpoint_i1_p7_c0_field4;
wire [31:0] endpoint_i1_p7_c0_field5;
wire [31:0] endpoint_i1_p7_c0_field6;
wire [31:0] endpoint_i1_p7_c0_field7;
wire [31:0] endpoint_i1_p7_c0_field8;
wire [31:0] endpoint_i1_p7_c0_field9;
wire [31:0] endpoint_i1_p7_c0_field10;
wire [1:0] endpoint_i1_p7_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(352),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint18_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i1_p7_c0_enqueue),
    .pop(endpoint_i1_p7_c0_handshake),
    .din({endpoint_i1_p7_c0_enqueue_field10, endpoint_i1_p7_c0_enqueue_field9, endpoint_i1_p7_c0_enqueue_field8, endpoint_i1_p7_c0_enqueue_field7, endpoint_i1_p7_c0_enqueue_field6, endpoint_i1_p7_c0_enqueue_field5, endpoint_i1_p7_c0_enqueue_field4, endpoint_i1_p7_c0_enqueue_field3, endpoint_i1_p7_c0_enqueue_field2, endpoint_i1_p7_c0_enqueue_field1, endpoint_i1_p7_c0_enqueue_field0}),
    .dout({endpoint_i1_p7_c0_field10, endpoint_i1_p7_c0_field9, endpoint_i1_p7_c0_field8, endpoint_i1_p7_c0_field7, endpoint_i1_p7_c0_field6, endpoint_i1_p7_c0_field5, endpoint_i1_p7_c0_field4, endpoint_i1_p7_c0_field3, endpoint_i1_p7_c0_field2, endpoint_i1_p7_c0_field1, endpoint_i1_p7_c0_field0}),
    .occupancy(endpoint_i1_p7_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i1_p7_c0_enqueue && !endpoint_i1_p7_c0_handshake && endpoint_i1_p7_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i1_p7_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i1_p8_c0_field0;
wire [31:0] endpoint_i1_p8_c0_field1;
wire [31:0] endpoint_i1_p8_c0_field2;
wire [31:0] endpoint_i1_p8_c0_field3;
wire [31:0] endpoint_i1_p8_c0_field4;
wire [31:0] endpoint_i1_p8_c0_field5;
wire [31:0] endpoint_i1_p8_c0_field6;
wire [31:0] endpoint_i1_p8_c0_field7;
wire [31:0] endpoint_i1_p8_c0_field8;
wire endpoint_i1_p8_c0_field9;
wire [1:0] endpoint_i1_p8_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(289),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint19_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i1_p8_c0_enqueue),
    .pop(endpoint_i1_p8_c0_handshake),
    .din({endpoint_i1_p8_c0_enqueue_field9, endpoint_i1_p8_c0_enqueue_field8, endpoint_i1_p8_c0_enqueue_field7, endpoint_i1_p8_c0_enqueue_field6, endpoint_i1_p8_c0_enqueue_field5, endpoint_i1_p8_c0_enqueue_field4, endpoint_i1_p8_c0_enqueue_field3, endpoint_i1_p8_c0_enqueue_field2, endpoint_i1_p8_c0_enqueue_field1, endpoint_i1_p8_c0_enqueue_field0}),
    .dout({endpoint_i1_p8_c0_field9, endpoint_i1_p8_c0_field8, endpoint_i1_p8_c0_field7, endpoint_i1_p8_c0_field6, endpoint_i1_p8_c0_field5, endpoint_i1_p8_c0_field4, endpoint_i1_p8_c0_field3, endpoint_i1_p8_c0_field2, endpoint_i1_p8_c0_field1, endpoint_i1_p8_c0_field0}),
    .occupancy(endpoint_i1_p8_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i1_p8_c0_enqueue && !endpoint_i1_p8_c0_handshake && endpoint_i1_p8_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i1_p8_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i1_p9_c0_field0;
wire [31:0] endpoint_i1_p9_c0_field1;
wire [31:0] endpoint_i1_p9_c0_field2;
wire [31:0] endpoint_i1_p9_c0_field3;
wire [31:0] endpoint_i1_p9_c0_field4;
wire [31:0] endpoint_i1_p9_c0_field5;
wire [31:0] endpoint_i1_p9_c0_field6;
wire [31:0] endpoint_i1_p9_c0_field7;
wire [31:0] endpoint_i1_p9_c0_field8;
wire endpoint_i1_p9_c0_field9;
wire [1:0] endpoint_i1_p9_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(289),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint20_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i1_p9_c0_enqueue),
    .pop(endpoint_i1_p9_c0_handshake),
    .din({endpoint_i1_p9_c0_enqueue_field9, endpoint_i1_p9_c0_enqueue_field8, endpoint_i1_p9_c0_enqueue_field7, endpoint_i1_p9_c0_enqueue_field6, endpoint_i1_p9_c0_enqueue_field5, endpoint_i1_p9_c0_enqueue_field4, endpoint_i1_p9_c0_enqueue_field3, endpoint_i1_p9_c0_enqueue_field2, endpoint_i1_p9_c0_enqueue_field1, endpoint_i1_p9_c0_enqueue_field0}),
    .dout({endpoint_i1_p9_c0_field9, endpoint_i1_p9_c0_field8, endpoint_i1_p9_c0_field7, endpoint_i1_p9_c0_field6, endpoint_i1_p9_c0_field5, endpoint_i1_p9_c0_field4, endpoint_i1_p9_c0_field3, endpoint_i1_p9_c0_field2, endpoint_i1_p9_c0_field1, endpoint_i1_p9_c0_field0}),
    .occupancy(endpoint_i1_p9_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i1_p9_c0_enqueue && !endpoint_i1_p9_c0_handshake && endpoint_i1_p9_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i1_p9_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i4_p8_c0_field0;
wire [31:0] endpoint_i4_p8_c0_field1;
wire [31:0] endpoint_i4_p8_c0_field2;
wire [31:0] endpoint_i4_p8_c0_field3;
wire [31:0] endpoint_i4_p8_c0_field4;
wire [31:0] endpoint_i4_p8_c0_field5;
wire [31:0] endpoint_i4_p8_c0_field6;
wire [31:0] endpoint_i4_p8_c0_field7;
wire [31:0] endpoint_i4_p8_c0_field8;
wire [31:0] endpoint_i4_p8_c0_field9;
wire [31:0] endpoint_i4_p8_c0_field10;
wire [31:0] endpoint_i4_p8_c0_field11;
wire [31:0] endpoint_i4_p8_c0_field12;
wire [31:0] endpoint_i4_p8_c0_field13;
wire [31:0] endpoint_i4_p8_c0_field14;
wire [1:0] endpoint_i4_p8_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(480),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint21_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i4_p8_c0_enqueue),
    .pop(endpoint_i4_p8_c0_handshake),
    .din({endpoint_i4_p8_c0_enqueue_field14, endpoint_i4_p8_c0_enqueue_field13, endpoint_i4_p8_c0_enqueue_field12, endpoint_i4_p8_c0_enqueue_field11, endpoint_i4_p8_c0_enqueue_field10, endpoint_i4_p8_c0_enqueue_field9, endpoint_i4_p8_c0_enqueue_field8, endpoint_i4_p8_c0_enqueue_field7, endpoint_i4_p8_c0_enqueue_field6, endpoint_i4_p8_c0_enqueue_field5, endpoint_i4_p8_c0_enqueue_field4, endpoint_i4_p8_c0_enqueue_field3, endpoint_i4_p8_c0_enqueue_field2, endpoint_i4_p8_c0_enqueue_field1, endpoint_i4_p8_c0_enqueue_field0}),
    .dout({endpoint_i4_p8_c0_field14, endpoint_i4_p8_c0_field13, endpoint_i4_p8_c0_field12, endpoint_i4_p8_c0_field11, endpoint_i4_p8_c0_field10, endpoint_i4_p8_c0_field9, endpoint_i4_p8_c0_field8, endpoint_i4_p8_c0_field7, endpoint_i4_p8_c0_field6, endpoint_i4_p8_c0_field5, endpoint_i4_p8_c0_field4, endpoint_i4_p8_c0_field3, endpoint_i4_p8_c0_field2, endpoint_i4_p8_c0_field1, endpoint_i4_p8_c0_field0}),
    .occupancy(endpoint_i4_p8_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i4_p8_c0_enqueue && !endpoint_i4_p8_c0_handshake && endpoint_i4_p8_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i4_p8_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i6_p7_c0_field0;
wire [1:0] endpoint_i6_p7_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint22_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p7_c0_enqueue),
    .pop(endpoint_i6_p7_c0_handshake),
    .din({endpoint_i6_p7_c0_enqueue_field0}),
    .dout({endpoint_i6_p7_c0_field0}),
    .occupancy(endpoint_i6_p7_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p7_c0_enqueue && !endpoint_i6_p7_c0_handshake && endpoint_i6_p7_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p7_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i5_p3_c0_field0;
wire [1:0] endpoint_i5_p3_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint23_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i5_p3_c0_enqueue),
    .pop(endpoint_i5_p3_c0_handshake),
    .din({endpoint_i5_p3_c0_enqueue_field0}),
    .dout({endpoint_i5_p3_c0_field0}),
    .occupancy(endpoint_i5_p3_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i5_p3_c0_enqueue && !endpoint_i5_p3_c0_handshake && endpoint_i5_p3_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i5_p3_c0_occupancy overflow");
`endif
wire endpoint_i6_p12_c0_field0_raw;
wire [7:0] endpoint_i6_p12_c0_field0 = {7'd0, endpoint_i6_p12_c0_field0_raw};
wire [1:0] endpoint_i6_p12_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(2),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint24_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p12_c0_enqueue),
    .pop(endpoint_i6_p12_c0_handshake),
    .din({endpoint_i6_p12_c0_enqueue_field0[0]}),
    .dout({endpoint_i6_p12_c0_field0_raw}),
    .occupancy(endpoint_i6_p12_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p12_c0_enqueue && !endpoint_i6_p12_c0_handshake && endpoint_i6_p12_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p12_c0_occupancy overflow");
`endif
wire endpoint_i6_p13_c0_field0_raw;
wire [7:0] endpoint_i6_p13_c0_field0 = {7'd0, endpoint_i6_p13_c0_field0_raw};
wire [1:0] endpoint_i6_p13_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(2),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint25_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p13_c0_enqueue),
    .pop(endpoint_i6_p13_c0_handshake),
    .din({endpoint_i6_p13_c0_enqueue_field0[0]}),
    .dout({endpoint_i6_p13_c0_field0_raw}),
    .occupancy(endpoint_i6_p13_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p13_c0_enqueue && !endpoint_i6_p13_c0_handshake && endpoint_i6_p13_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p13_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i5_p4_c0_field0;
wire [1:0] endpoint_i5_p4_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint26_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i5_p4_c0_enqueue),
    .pop(endpoint_i5_p4_c0_handshake),
    .din({endpoint_i5_p4_c0_enqueue_field0}),
    .dout({endpoint_i5_p4_c0_field0}),
    .occupancy(endpoint_i5_p4_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i5_p4_c0_enqueue && !endpoint_i5_p4_c0_handshake && endpoint_i5_p4_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i5_p4_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i5_p5_c0_field0;
wire [1:0] endpoint_i5_p5_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(32),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint27_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i5_p5_c0_enqueue),
    .pop(endpoint_i5_p5_c0_handshake),
    .din({endpoint_i5_p5_c0_enqueue_field0}),
    .dout({endpoint_i5_p5_c0_field0}),
    .occupancy(endpoint_i5_p5_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i5_p5_c0_enqueue && !endpoint_i5_p5_c0_handshake && endpoint_i5_p5_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i5_p5_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i2_p6_c0_field0;
wire [31:0] endpoint_i2_p6_c0_field1;
wire [31:0] endpoint_i2_p6_c0_field2;
wire [31:0] endpoint_i2_p6_c0_field3;
wire [31:0] endpoint_i2_p6_c0_field4;
wire [31:0] endpoint_i2_p6_c0_field5;
wire [31:0] endpoint_i2_p6_c0_field6;
wire [31:0] endpoint_i2_p6_c0_field7;
wire [31:0] endpoint_i2_p6_c0_field8;
wire [31:0] endpoint_i2_p6_c0_field9;
wire [31:0] endpoint_i2_p6_c0_field10;
wire [1:0] endpoint_i2_p6_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(352),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint28_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i2_p6_c0_enqueue),
    .pop(endpoint_i2_p6_c0_handshake),
    .din({endpoint_i2_p6_c0_enqueue_field10, endpoint_i2_p6_c0_enqueue_field9, endpoint_i2_p6_c0_enqueue_field8, endpoint_i2_p6_c0_enqueue_field7, endpoint_i2_p6_c0_enqueue_field6, endpoint_i2_p6_c0_enqueue_field5, endpoint_i2_p6_c0_enqueue_field4, endpoint_i2_p6_c0_enqueue_field3, endpoint_i2_p6_c0_enqueue_field2, endpoint_i2_p6_c0_enqueue_field1, endpoint_i2_p6_c0_enqueue_field0}),
    .dout({endpoint_i2_p6_c0_field10, endpoint_i2_p6_c0_field9, endpoint_i2_p6_c0_field8, endpoint_i2_p6_c0_field7, endpoint_i2_p6_c0_field6, endpoint_i2_p6_c0_field5, endpoint_i2_p6_c0_field4, endpoint_i2_p6_c0_field3, endpoint_i2_p6_c0_field2, endpoint_i2_p6_c0_field1, endpoint_i2_p6_c0_field0}),
    .occupancy(endpoint_i2_p6_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i2_p6_c0_enqueue && !endpoint_i2_p6_c0_handshake && endpoint_i2_p6_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i2_p6_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i2_p7_c0_field0;
wire [31:0] endpoint_i2_p7_c0_field1;
wire [31:0] endpoint_i2_p7_c0_field2;
wire [31:0] endpoint_i2_p7_c0_field3;
wire [31:0] endpoint_i2_p7_c0_field4;
wire [31:0] endpoint_i2_p7_c0_field5;
wire [31:0] endpoint_i2_p7_c0_field6;
wire [31:0] endpoint_i2_p7_c0_field7;
wire [31:0] endpoint_i2_p7_c0_field8;
wire [31:0] endpoint_i2_p7_c0_field9;
wire [31:0] endpoint_i2_p7_c0_field10;
wire [1:0] endpoint_i2_p7_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(352),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint29_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i2_p7_c0_enqueue),
    .pop(endpoint_i2_p7_c0_handshake),
    .din({endpoint_i2_p7_c0_enqueue_field10, endpoint_i2_p7_c0_enqueue_field9, endpoint_i2_p7_c0_enqueue_field8, endpoint_i2_p7_c0_enqueue_field7, endpoint_i2_p7_c0_enqueue_field6, endpoint_i2_p7_c0_enqueue_field5, endpoint_i2_p7_c0_enqueue_field4, endpoint_i2_p7_c0_enqueue_field3, endpoint_i2_p7_c0_enqueue_field2, endpoint_i2_p7_c0_enqueue_field1, endpoint_i2_p7_c0_enqueue_field0}),
    .dout({endpoint_i2_p7_c0_field10, endpoint_i2_p7_c0_field9, endpoint_i2_p7_c0_field8, endpoint_i2_p7_c0_field7, endpoint_i2_p7_c0_field6, endpoint_i2_p7_c0_field5, endpoint_i2_p7_c0_field4, endpoint_i2_p7_c0_field3, endpoint_i2_p7_c0_field2, endpoint_i2_p7_c0_field1, endpoint_i2_p7_c0_field0}),
    .occupancy(endpoint_i2_p7_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i2_p7_c0_enqueue && !endpoint_i2_p7_c0_handshake && endpoint_i2_p7_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i2_p7_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i2_p8_c0_field0;
wire [31:0] endpoint_i2_p8_c0_field1;
wire [31:0] endpoint_i2_p8_c0_field2;
wire [31:0] endpoint_i2_p8_c0_field3;
wire [31:0] endpoint_i2_p8_c0_field4;
wire [31:0] endpoint_i2_p8_c0_field5;
wire [31:0] endpoint_i2_p8_c0_field6;
wire [31:0] endpoint_i2_p8_c0_field7;
wire [31:0] endpoint_i2_p8_c0_field8;
wire endpoint_i2_p8_c0_field9;
wire [1:0] endpoint_i2_p8_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(289),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint30_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i2_p8_c0_enqueue),
    .pop(endpoint_i2_p8_c0_handshake),
    .din({endpoint_i2_p8_c0_enqueue_field9, endpoint_i2_p8_c0_enqueue_field8, endpoint_i2_p8_c0_enqueue_field7, endpoint_i2_p8_c0_enqueue_field6, endpoint_i2_p8_c0_enqueue_field5, endpoint_i2_p8_c0_enqueue_field4, endpoint_i2_p8_c0_enqueue_field3, endpoint_i2_p8_c0_enqueue_field2, endpoint_i2_p8_c0_enqueue_field1, endpoint_i2_p8_c0_enqueue_field0}),
    .dout({endpoint_i2_p8_c0_field9, endpoint_i2_p8_c0_field8, endpoint_i2_p8_c0_field7, endpoint_i2_p8_c0_field6, endpoint_i2_p8_c0_field5, endpoint_i2_p8_c0_field4, endpoint_i2_p8_c0_field3, endpoint_i2_p8_c0_field2, endpoint_i2_p8_c0_field1, endpoint_i2_p8_c0_field0}),
    .occupancy(endpoint_i2_p8_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i2_p8_c0_enqueue && !endpoint_i2_p8_c0_handshake && endpoint_i2_p8_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i2_p8_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i2_p9_c0_field0;
wire [31:0] endpoint_i2_p9_c0_field1;
wire [31:0] endpoint_i2_p9_c0_field2;
wire [31:0] endpoint_i2_p9_c0_field3;
wire [31:0] endpoint_i2_p9_c0_field4;
wire [31:0] endpoint_i2_p9_c0_field5;
wire [31:0] endpoint_i2_p9_c0_field6;
wire [31:0] endpoint_i2_p9_c0_field7;
wire [31:0] endpoint_i2_p9_c0_field8;
wire endpoint_i2_p9_c0_field9;
wire [1:0] endpoint_i2_p9_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(289),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint31_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i2_p9_c0_enqueue),
    .pop(endpoint_i2_p9_c0_handshake),
    .din({endpoint_i2_p9_c0_enqueue_field9, endpoint_i2_p9_c0_enqueue_field8, endpoint_i2_p9_c0_enqueue_field7, endpoint_i2_p9_c0_enqueue_field6, endpoint_i2_p9_c0_enqueue_field5, endpoint_i2_p9_c0_enqueue_field4, endpoint_i2_p9_c0_enqueue_field3, endpoint_i2_p9_c0_enqueue_field2, endpoint_i2_p9_c0_enqueue_field1, endpoint_i2_p9_c0_enqueue_field0}),
    .dout({endpoint_i2_p9_c0_field9, endpoint_i2_p9_c0_field8, endpoint_i2_p9_c0_field7, endpoint_i2_p9_c0_field6, endpoint_i2_p9_c0_field5, endpoint_i2_p9_c0_field4, endpoint_i2_p9_c0_field3, endpoint_i2_p9_c0_field2, endpoint_i2_p9_c0_field1, endpoint_i2_p9_c0_field0}),
    .occupancy(endpoint_i2_p9_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i2_p9_c0_enqueue && !endpoint_i2_p9_c0_handshake && endpoint_i2_p9_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i2_p9_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i5_p6_c0_field0;
wire [31:0] endpoint_i5_p6_c0_field1;
wire [31:0] endpoint_i5_p6_c0_field2;
wire [31:0] endpoint_i5_p6_c0_field3;
wire [31:0] endpoint_i5_p6_c0_field4;
wire [31:0] endpoint_i5_p6_c0_field5;
wire [31:0] endpoint_i5_p6_c0_field6;
wire [31:0] endpoint_i5_p6_c0_field7;
wire [31:0] endpoint_i5_p6_c0_field8;
wire [31:0] endpoint_i5_p6_c0_field9;
wire [31:0] endpoint_i5_p6_c0_field10;
wire [31:0] endpoint_i5_p6_c0_field11;
wire [31:0] endpoint_i5_p6_c0_field12;
wire [31:0] endpoint_i5_p6_c0_field13;
wire [31:0] endpoint_i5_p6_c0_field14;
wire [1:0] endpoint_i5_p6_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(480),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint32_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i5_p6_c0_enqueue),
    .pop(endpoint_i5_p6_c0_handshake),
    .din({endpoint_i5_p6_c0_enqueue_field14, endpoint_i5_p6_c0_enqueue_field13, endpoint_i5_p6_c0_enqueue_field12, endpoint_i5_p6_c0_enqueue_field11, endpoint_i5_p6_c0_enqueue_field10, endpoint_i5_p6_c0_enqueue_field9, endpoint_i5_p6_c0_enqueue_field8, endpoint_i5_p6_c0_enqueue_field7, endpoint_i5_p6_c0_enqueue_field6, endpoint_i5_p6_c0_enqueue_field5, endpoint_i5_p6_c0_enqueue_field4, endpoint_i5_p6_c0_enqueue_field3, endpoint_i5_p6_c0_enqueue_field2, endpoint_i5_p6_c0_enqueue_field1, endpoint_i5_p6_c0_enqueue_field0}),
    .dout({endpoint_i5_p6_c0_field14, endpoint_i5_p6_c0_field13, endpoint_i5_p6_c0_field12, endpoint_i5_p6_c0_field11, endpoint_i5_p6_c0_field10, endpoint_i5_p6_c0_field9, endpoint_i5_p6_c0_field8, endpoint_i5_p6_c0_field7, endpoint_i5_p6_c0_field6, endpoint_i5_p6_c0_field5, endpoint_i5_p6_c0_field4, endpoint_i5_p6_c0_field3, endpoint_i5_p6_c0_field2, endpoint_i5_p6_c0_field1, endpoint_i5_p6_c0_field0}),
    .occupancy(endpoint_i5_p6_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i5_p6_c0_enqueue && !endpoint_i5_p6_c0_handshake && endpoint_i5_p6_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i5_p6_c0_occupancy overflow");
`endif
wire endpoint_i3_p7_c0_field0_raw;
wire [7:0] endpoint_i3_p7_c0_field0 = {7'd0, endpoint_i3_p7_c0_field0_raw};
wire [1:0] endpoint_i3_p7_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(2),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint33_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i3_p7_c0_enqueue),
    .pop(endpoint_i3_p7_c0_handshake),
    .din({endpoint_i3_p7_c0_enqueue_field0[0]}),
    .dout({endpoint_i3_p7_c0_field0_raw}),
    .occupancy(endpoint_i3_p7_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i3_p7_c0_enqueue && !endpoint_i3_p7_c0_handshake && endpoint_i3_p7_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i3_p7_c0_occupancy overflow");
`endif
wire endpoint_i4_p7_c0_field0_raw;
wire [7:0] endpoint_i4_p7_c0_field0 = {7'd0, endpoint_i4_p7_c0_field0_raw};
wire [1:0] endpoint_i4_p7_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(2),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint34_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i4_p7_c0_enqueue),
    .pop(endpoint_i4_p7_c0_handshake),
    .din({endpoint_i4_p7_c0_enqueue_field0[0]}),
    .dout({endpoint_i4_p7_c0_field0_raw}),
    .occupancy(endpoint_i4_p7_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i4_p7_c0_enqueue && !endpoint_i4_p7_c0_handshake && endpoint_i4_p7_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i4_p7_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i6_p16_c0_field0;
wire [31:0] endpoint_i6_p16_c0_field1;
wire [31:0] endpoint_i6_p16_c0_field2;
wire [31:0] endpoint_i6_p16_c0_field3;
wire [31:0] endpoint_i6_p16_c0_field4;
wire [31:0] endpoint_i6_p16_c0_field5;
wire [31:0] endpoint_i6_p16_c0_field6;
wire [31:0] endpoint_i6_p16_c0_field7;
wire [31:0] endpoint_i6_p16_c0_field8;
wire [31:0] endpoint_i6_p16_c0_field9;
wire [31:0] endpoint_i6_p16_c0_field10;
wire [31:0] endpoint_i6_p16_c0_field11;
wire [1:0] endpoint_i6_p16_c0_occupancy;
siderix_kernel__siderix_fifo_ram #(
    .DATA_W(384),
    .DEPTH(2),
    .READ_LATENCY(0),
    .RAM_STYLE("distributed")
) endpoint35_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p16_c0_enqueue),
    .pop(endpoint_i6_p16_c0_handshake),
    .din({endpoint_i6_p16_c0_enqueue_field11, endpoint_i6_p16_c0_enqueue_field10, endpoint_i6_p16_c0_enqueue_field9, endpoint_i6_p16_c0_enqueue_field8, endpoint_i6_p16_c0_enqueue_field7, endpoint_i6_p16_c0_enqueue_field6, endpoint_i6_p16_c0_enqueue_field5, endpoint_i6_p16_c0_enqueue_field4, endpoint_i6_p16_c0_enqueue_field3, endpoint_i6_p16_c0_enqueue_field2, endpoint_i6_p16_c0_enqueue_field1, endpoint_i6_p16_c0_enqueue_field0}),
    .dout({endpoint_i6_p16_c0_field11, endpoint_i6_p16_c0_field10, endpoint_i6_p16_c0_field9, endpoint_i6_p16_c0_field8, endpoint_i6_p16_c0_field7, endpoint_i6_p16_c0_field6, endpoint_i6_p16_c0_field5, endpoint_i6_p16_c0_field4, endpoint_i6_p16_c0_field3, endpoint_i6_p16_c0_field2, endpoint_i6_p16_c0_field1, endpoint_i6_p16_c0_field0}),
    .occupancy(endpoint_i6_p16_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p16_c0_enqueue && !endpoint_i6_p16_c0_handshake && endpoint_i6_p16_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p16_c0_occupancy overflow");
`endif
wire endpoint_i7_p7_c0_field0_raw;
wire [7:0] endpoint_i7_p7_c0_field0 = {7'd0, endpoint_i7_p7_c0_field0_raw};
wire endpoint_i7_p7_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(1),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint36_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i7_p7_c0_enqueue),
    .pop(endpoint_i7_p7_c0_handshake),
    .din({endpoint_i7_p7_c0_enqueue_field0[0]}),
    .dout({endpoint_i7_p7_c0_field0_raw}),
    .occupancy(endpoint_i7_p7_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i7_p7_c0_enqueue && !endpoint_i7_p7_c0_handshake && endpoint_i7_p7_c0_occupancy >= 1) $fatal(1, "endpoint endpoint_i7_p7_c0_occupancy overflow");
`endif
wire endpoint_i6_p18_c0_field0_raw;
wire [7:0] endpoint_i6_p18_c0_field0 = {7'd0, endpoint_i6_p18_c0_field0_raw};
wire [1:0] endpoint_i6_p18_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(2),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint37_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i6_p18_c0_enqueue),
    .pop(endpoint_i6_p18_c0_handshake),
    .din({endpoint_i6_p18_c0_enqueue_field0[0]}),
    .dout({endpoint_i6_p18_c0_field0_raw}),
    .occupancy(endpoint_i6_p18_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i6_p18_c0_enqueue && !endpoint_i6_p18_c0_handshake && endpoint_i6_p18_c0_occupancy >= 2) $fatal(1, "endpoint endpoint_i6_p18_c0_occupancy overflow");
`endif
wire endpoint_i8_p2_c0_field0_raw;
wire [7:0] endpoint_i8_p2_c0_field0 = {7'd0, endpoint_i8_p2_c0_field0_raw};
wire endpoint_i8_p2_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(1),
    .DEPTH(1),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint38_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i8_p2_c0_enqueue),
    .pop(endpoint_i8_p2_c0_handshake),
    .din({endpoint_i8_p2_c0_enqueue_field0[0]}),
    .dout({endpoint_i8_p2_c0_field0_raw}),
    .occupancy(endpoint_i8_p2_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i8_p2_c0_enqueue && !endpoint_i8_p2_c0_handshake && endpoint_i8_p2_c0_occupancy >= 1) $fatal(1, "endpoint endpoint_i8_p2_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i7_p9_c0_field0;
wire [31:0] endpoint_i7_p9_c0_field1;
wire [31:0] endpoint_i7_p9_c0_field2;
wire [31:0] endpoint_i7_p9_c0_field3;
wire [31:0] endpoint_i7_p9_c0_field4;
wire [31:0] endpoint_i7_p9_c0_field5;
wire [31:0] endpoint_i7_p9_c0_field6;
wire [31:0] endpoint_i7_p9_c0_field7;
wire [31:0] endpoint_i7_p9_c0_field8;
wire endpoint_i7_p9_c0_field9;
wire endpoint_i7_p9_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(289),
    .DEPTH(1),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint39_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i7_p9_c0_enqueue),
    .pop(endpoint_i7_p9_c0_handshake),
    .din({endpoint_i7_p9_c0_enqueue_field9, endpoint_i7_p9_c0_enqueue_field8, endpoint_i7_p9_c0_enqueue_field7, endpoint_i7_p9_c0_enqueue_field6, endpoint_i7_p9_c0_enqueue_field5, endpoint_i7_p9_c0_enqueue_field4, endpoint_i7_p9_c0_enqueue_field3, endpoint_i7_p9_c0_enqueue_field2, endpoint_i7_p9_c0_enqueue_field1, endpoint_i7_p9_c0_enqueue_field0}),
    .dout({endpoint_i7_p9_c0_field9, endpoint_i7_p9_c0_field8, endpoint_i7_p9_c0_field7, endpoint_i7_p9_c0_field6, endpoint_i7_p9_c0_field5, endpoint_i7_p9_c0_field4, endpoint_i7_p9_c0_field3, endpoint_i7_p9_c0_field2, endpoint_i7_p9_c0_field1, endpoint_i7_p9_c0_field0}),
    .occupancy(endpoint_i7_p9_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i7_p9_c0_enqueue && !endpoint_i7_p9_c0_handshake && endpoint_i7_p9_c0_occupancy >= 1) $fatal(1, "endpoint endpoint_i7_p9_c0_occupancy overflow");
`endif
wire endpoint_i6_p5_c0_valid = (|endpoint_i6_p5_c0_occupancy);
wire endpoint_i6_p5_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p5_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p5_c0_occupancy})));
wire endpoint_i6_p5_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p5_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p5_c0_producer_quota})));
assign endpoint_i6_p5_c0_handshake = ((|endpoint_i6_p5_c0_occupancy) & endpoint_i6_p5_c0_peer);
wire endpoint_i3_p4_c0_valid = (|endpoint_i3_p4_c0_occupancy);
wire endpoint_i3_p4_c0_offer_credit = (|(3'd2 - {{1{1'b0}}, endpoint_i3_p4_c0_occupancy}));
assign endpoint_i3_p4_c0_handshake = ((|endpoint_i3_p4_c0_occupancy) & endpoint_i3_p4_c0_peer);
wire endpoint_i6_p8_c0_valid = (|endpoint_i6_p8_c0_occupancy);
wire endpoint_i6_p8_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p8_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p8_c0_occupancy})));
wire endpoint_i6_p8_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p8_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p8_c0_producer_quota})));
assign endpoint_i6_p8_c0_handshake = ((|endpoint_i6_p8_c0_occupancy) & endpoint_i6_p8_c0_peer);
wire endpoint_i6_p9_c0_valid = (|endpoint_i6_p9_c0_occupancy);
wire endpoint_i6_p9_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p9_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p9_c0_occupancy})));
wire endpoint_i6_p9_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p9_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p9_c0_producer_quota})));
assign endpoint_i6_p9_c0_handshake = ((|endpoint_i6_p9_c0_occupancy) & endpoint_i6_p9_c0_peer);
wire endpoint_i3_p5_c0_valid = (|endpoint_i3_p5_c0_occupancy);
wire endpoint_i3_p5_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i3_p5_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i3_p5_c0_producer_quota})));
assign endpoint_i3_p5_c0_handshake = ((|endpoint_i3_p5_c0_occupancy) & endpoint_i3_p5_c0_peer);
wire endpoint_i3_p6_c0_valid = (|endpoint_i3_p6_c0_occupancy);
wire endpoint_i3_p6_c0_offer_credit = ($unsigned({{1{1'b0}}, endpoint_i3_p6_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i3_p6_c0_occupancy}) - {{2{1'b0}}, endpoint_i3_p6_c0_producer_reserved})));
wire endpoint_i3_p6_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i3_p6_c0_occupancy}) - {{2{1'b0}}, endpoint_i3_p6_c0_producer_reserved})) < $unsigned({{1{1'b0}}, endpoint_i3_p6_c0_producer_quota})));
assign endpoint_i3_p6_c0_handshake = ((|endpoint_i3_p6_c0_occupancy) & endpoint_i3_p6_c0_peer);
wire endpoint_i0_p6_c0_valid = ((|endpoint_i0_p6_c0_occupancy) & endpoint_i0_p6_c0_producer_publication);
wire endpoint_i0_p6_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i0_p6_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i0_p6_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p6_c0_producer_reserved})));
wire endpoint_i0_p6_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i0_p6_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p6_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i0_p6_c0_producer_quota})));
wire endpoint_i0_p6_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i0_p6_c0_occupancy} + {{2{1'b0}}, endpoint_i0_p6_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i0_p6_c0_handshake})) - {{2{1'b0}}, endpoint_i0_p6_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i0_p6_c0_producer_quota_next})));
assign endpoint_i0_p6_c0_handshake = (((|endpoint_i0_p6_c0_occupancy) & endpoint_i0_p6_c0_producer_publication) & endpoint_i0_p6_c0_peer);
wire endpoint_i0_p7_c0_valid = ((|endpoint_i0_p7_c0_occupancy) & endpoint_i0_p7_c0_producer_publication);
wire endpoint_i0_p7_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i0_p7_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i0_p7_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p7_c0_producer_reserved})));
wire endpoint_i0_p7_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i0_p7_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p7_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i0_p7_c0_producer_quota})));
wire endpoint_i0_p7_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i0_p7_c0_occupancy} + {{2{1'b0}}, endpoint_i0_p7_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i0_p7_c0_handshake})) - {{2{1'b0}}, endpoint_i0_p7_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i0_p7_c0_producer_quota_next})));
assign endpoint_i0_p7_c0_handshake = (((|endpoint_i0_p7_c0_occupancy) & endpoint_i0_p7_c0_producer_publication) & endpoint_i0_p7_c0_peer);
wire endpoint_i0_p8_c0_valid = ((|endpoint_i0_p8_c0_occupancy) & endpoint_i0_p8_c0_producer_publication);
wire endpoint_i0_p8_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i0_p8_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i0_p8_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p8_c0_producer_reserved})));
wire endpoint_i0_p8_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i0_p8_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p8_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i0_p8_c0_producer_quota})));
wire endpoint_i0_p8_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i0_p8_c0_occupancy} + {{2{1'b0}}, endpoint_i0_p8_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i0_p8_c0_handshake})) - {{2{1'b0}}, endpoint_i0_p8_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i0_p8_c0_producer_quota_next})));
assign endpoint_i0_p8_c0_handshake = (((|endpoint_i0_p8_c0_occupancy) & endpoint_i0_p8_c0_producer_publication) & endpoint_i0_p8_c0_peer);
wire endpoint_i0_p9_c0_valid = ((|endpoint_i0_p9_c0_occupancy) & endpoint_i0_p9_c0_producer_publication);
wire endpoint_i0_p9_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i0_p9_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i0_p9_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p9_c0_producer_reserved})));
wire endpoint_i0_p9_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i0_p9_c0_occupancy}) - {{2{1'b0}}, endpoint_i0_p9_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i0_p9_c0_producer_quota})));
wire endpoint_i0_p9_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i0_p9_c0_occupancy} + {{2{1'b0}}, endpoint_i0_p9_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i0_p9_c0_handshake})) - {{2{1'b0}}, endpoint_i0_p9_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i0_p9_c0_producer_quota_next})));
assign endpoint_i0_p9_c0_handshake = (((|endpoint_i0_p9_c0_occupancy) & endpoint_i0_p9_c0_producer_publication) & endpoint_i0_p9_c0_peer);
wire endpoint_i3_p8_c0_valid = (|endpoint_i3_p8_c0_occupancy);
wire endpoint_i3_p8_c0_offer_credit = (|(3'd2 - {{1{1'b0}}, endpoint_i3_p8_c0_occupancy}));
assign endpoint_i3_p8_c0_handshake = ((|endpoint_i3_p8_c0_occupancy) & endpoint_i3_p8_c0_peer);
wire endpoint_i6_p6_c0_valid = (|endpoint_i6_p6_c0_occupancy);
wire endpoint_i6_p6_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p6_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p6_c0_occupancy})));
wire endpoint_i6_p6_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p6_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p6_c0_producer_quota})));
assign endpoint_i6_p6_c0_handshake = ((|endpoint_i6_p6_c0_occupancy) & endpoint_i6_p6_c0_peer);
wire endpoint_i4_p4_c0_valid = (|endpoint_i4_p4_c0_occupancy);
wire endpoint_i4_p4_c0_offer_credit = (|(3'd2 - {{1{1'b0}}, endpoint_i4_p4_c0_occupancy}));
assign endpoint_i4_p4_c0_handshake = ((|endpoint_i4_p4_c0_occupancy) & endpoint_i4_p4_c0_peer);
wire endpoint_i6_p10_c0_valid = (|endpoint_i6_p10_c0_occupancy);
wire endpoint_i6_p10_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p10_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p10_c0_occupancy})));
wire endpoint_i6_p10_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p10_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p10_c0_producer_quota})));
assign endpoint_i6_p10_c0_handshake = ((|endpoint_i6_p10_c0_occupancy) & endpoint_i6_p10_c0_peer);
wire endpoint_i6_p11_c0_valid = (|endpoint_i6_p11_c0_occupancy);
wire endpoint_i6_p11_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p11_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p11_c0_occupancy})));
wire endpoint_i6_p11_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p11_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p11_c0_producer_quota})));
assign endpoint_i6_p11_c0_handshake = ((|endpoint_i6_p11_c0_occupancy) & endpoint_i6_p11_c0_peer);
wire endpoint_i4_p5_c0_valid = (|endpoint_i4_p5_c0_occupancy);
wire endpoint_i4_p5_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i4_p5_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i4_p5_c0_producer_quota})));
assign endpoint_i4_p5_c0_handshake = ((|endpoint_i4_p5_c0_occupancy) & endpoint_i4_p5_c0_peer);
wire endpoint_i4_p6_c0_valid = (|endpoint_i4_p6_c0_occupancy);
wire endpoint_i4_p6_c0_offer_credit = ($unsigned({{1{1'b0}}, endpoint_i4_p6_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i4_p6_c0_occupancy}) - {{2{1'b0}}, endpoint_i4_p6_c0_producer_reserved})));
wire endpoint_i4_p6_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i4_p6_c0_occupancy}) - {{2{1'b0}}, endpoint_i4_p6_c0_producer_reserved})) < $unsigned({{1{1'b0}}, endpoint_i4_p6_c0_producer_quota})));
assign endpoint_i4_p6_c0_handshake = ((|endpoint_i4_p6_c0_occupancy) & endpoint_i4_p6_c0_peer);
wire endpoint_i1_p6_c0_valid = ((|endpoint_i1_p6_c0_occupancy) & endpoint_i1_p6_c0_producer_publication);
wire endpoint_i1_p6_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i1_p6_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i1_p6_c0_occupancy}) - {{2{1'b0}}, endpoint_i1_p6_c0_producer_reserved})));
wire endpoint_i1_p6_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i1_p6_c0_occupancy}) - {{2{1'b0}}, endpoint_i1_p6_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i1_p6_c0_producer_quota})));
wire endpoint_i1_p6_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i1_p6_c0_occupancy} + {{2{1'b0}}, endpoint_i1_p6_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i1_p6_c0_handshake})) - {{2{1'b0}}, endpoint_i1_p6_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i1_p6_c0_producer_quota_next})));
assign endpoint_i1_p6_c0_handshake = (((|endpoint_i1_p6_c0_occupancy) & endpoint_i1_p6_c0_producer_publication) & endpoint_i1_p6_c0_peer);
wire endpoint_i1_p7_c0_valid = ((|endpoint_i1_p7_c0_occupancy) & endpoint_i1_p7_c0_producer_publication);
wire endpoint_i1_p7_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i1_p7_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i1_p7_c0_occupancy}) - {{2{1'b0}}, endpoint_i1_p7_c0_producer_reserved})));
wire endpoint_i1_p7_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i1_p7_c0_occupancy}) - {{2{1'b0}}, endpoint_i1_p7_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i1_p7_c0_producer_quota})));
wire endpoint_i1_p7_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i1_p7_c0_occupancy} + {{2{1'b0}}, endpoint_i1_p7_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i1_p7_c0_handshake})) - {{2{1'b0}}, endpoint_i1_p7_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i1_p7_c0_producer_quota_next})));
assign endpoint_i1_p7_c0_handshake = (((|endpoint_i1_p7_c0_occupancy) & endpoint_i1_p7_c0_producer_publication) & endpoint_i1_p7_c0_peer);
wire endpoint_i1_p8_c0_valid = ((|endpoint_i1_p8_c0_occupancy) & endpoint_i1_p8_c0_producer_publication);
wire endpoint_i1_p8_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i1_p8_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i1_p8_c0_occupancy}) - {{2{1'b0}}, endpoint_i1_p8_c0_producer_reserved})));
wire endpoint_i1_p8_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i1_p8_c0_occupancy}) - {{2{1'b0}}, endpoint_i1_p8_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i1_p8_c0_producer_quota})));
wire endpoint_i1_p8_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i1_p8_c0_occupancy} + {{2{1'b0}}, endpoint_i1_p8_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i1_p8_c0_handshake})) - {{2{1'b0}}, endpoint_i1_p8_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i1_p8_c0_producer_quota_next})));
assign endpoint_i1_p8_c0_handshake = (((|endpoint_i1_p8_c0_occupancy) & endpoint_i1_p8_c0_producer_publication) & endpoint_i1_p8_c0_peer);
wire endpoint_i1_p9_c0_valid = ((|endpoint_i1_p9_c0_occupancy) & endpoint_i1_p9_c0_producer_publication);
wire endpoint_i1_p9_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i1_p9_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i1_p9_c0_occupancy}) - {{2{1'b0}}, endpoint_i1_p9_c0_producer_reserved})));
wire endpoint_i1_p9_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i1_p9_c0_occupancy}) - {{2{1'b0}}, endpoint_i1_p9_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i1_p9_c0_producer_quota})));
wire endpoint_i1_p9_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i1_p9_c0_occupancy} + {{2{1'b0}}, endpoint_i1_p9_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i1_p9_c0_handshake})) - {{2{1'b0}}, endpoint_i1_p9_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i1_p9_c0_producer_quota_next})));
assign endpoint_i1_p9_c0_handshake = (((|endpoint_i1_p9_c0_occupancy) & endpoint_i1_p9_c0_producer_publication) & endpoint_i1_p9_c0_peer);
wire endpoint_i4_p8_c0_valid = (|endpoint_i4_p8_c0_occupancy);
wire endpoint_i4_p8_c0_offer_credit = (|(3'd2 - {{1{1'b0}}, endpoint_i4_p8_c0_occupancy}));
assign endpoint_i4_p8_c0_handshake = ((|endpoint_i4_p8_c0_occupancy) & endpoint_i4_p8_c0_peer);
wire endpoint_i6_p7_c0_valid = (|endpoint_i6_p7_c0_occupancy);
wire endpoint_i6_p7_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p7_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p7_c0_occupancy})));
wire endpoint_i6_p7_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p7_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p7_c0_producer_quota})));
assign endpoint_i6_p7_c0_handshake = ((|endpoint_i6_p7_c0_occupancy) & endpoint_i6_p7_c0_peer);
wire endpoint_i5_p3_c0_valid = (|endpoint_i5_p3_c0_occupancy);
wire endpoint_i5_p3_c0_offer_credit = (|(3'd2 - {{1{1'b0}}, endpoint_i5_p3_c0_occupancy}));
assign endpoint_i5_p3_c0_handshake = ((|endpoint_i5_p3_c0_occupancy) & endpoint_i5_p3_c0_peer);
wire endpoint_i6_p12_c0_valid = (|endpoint_i6_p12_c0_occupancy);
wire endpoint_i6_p12_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p12_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p12_c0_occupancy})));
wire endpoint_i6_p12_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p12_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p12_c0_producer_quota})));
assign endpoint_i6_p12_c0_handshake = ((|endpoint_i6_p12_c0_occupancy) & endpoint_i6_p12_c0_peer);
wire endpoint_i6_p13_c0_valid = (|endpoint_i6_p13_c0_occupancy);
wire endpoint_i6_p13_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p13_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p13_c0_occupancy})));
wire endpoint_i6_p13_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p13_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p13_c0_producer_quota})));
assign endpoint_i6_p13_c0_handshake = ((|endpoint_i6_p13_c0_occupancy) & endpoint_i6_p13_c0_peer);
wire endpoint_i5_p4_c0_valid = (|endpoint_i5_p4_c0_occupancy);
wire endpoint_i5_p4_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i5_p4_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i5_p4_c0_producer_quota})));
assign endpoint_i5_p4_c0_handshake = ((|endpoint_i5_p4_c0_occupancy) & endpoint_i5_p4_c0_peer);
wire endpoint_i5_p5_c0_valid = (|endpoint_i5_p5_c0_occupancy);
wire endpoint_i5_p5_c0_offer_credit = ($unsigned({{1{1'b0}}, endpoint_i5_p5_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i5_p5_c0_occupancy}) - {{2{1'b0}}, endpoint_i5_p5_c0_producer_reserved})));
wire endpoint_i5_p5_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i5_p5_c0_occupancy}) - {{2{1'b0}}, endpoint_i5_p5_c0_producer_reserved})) < $unsigned({{1{1'b0}}, endpoint_i5_p5_c0_producer_quota})));
assign endpoint_i5_p5_c0_handshake = ((|endpoint_i5_p5_c0_occupancy) & endpoint_i5_p5_c0_peer);
wire endpoint_i2_p6_c0_valid = ((|endpoint_i2_p6_c0_occupancy) & endpoint_i2_p6_c0_producer_publication);
wire endpoint_i2_p6_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i2_p6_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i2_p6_c0_occupancy}) - {{2{1'b0}}, endpoint_i2_p6_c0_producer_reserved})));
wire endpoint_i2_p6_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i2_p6_c0_occupancy}) - {{2{1'b0}}, endpoint_i2_p6_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i2_p6_c0_producer_quota})));
wire endpoint_i2_p6_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i2_p6_c0_occupancy} + {{2{1'b0}}, endpoint_i2_p6_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i2_p6_c0_handshake})) - {{2{1'b0}}, endpoint_i2_p6_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i2_p6_c0_producer_quota_next})));
assign endpoint_i2_p6_c0_handshake = (((|endpoint_i2_p6_c0_occupancy) & endpoint_i2_p6_c0_producer_publication) & endpoint_i2_p6_c0_peer);
wire endpoint_i2_p7_c0_valid = ((|endpoint_i2_p7_c0_occupancy) & endpoint_i2_p7_c0_producer_publication);
wire endpoint_i2_p7_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i2_p7_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i2_p7_c0_occupancy}) - {{2{1'b0}}, endpoint_i2_p7_c0_producer_reserved})));
wire endpoint_i2_p7_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i2_p7_c0_occupancy}) - {{2{1'b0}}, endpoint_i2_p7_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i2_p7_c0_producer_quota})));
wire endpoint_i2_p7_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i2_p7_c0_occupancy} + {{2{1'b0}}, endpoint_i2_p7_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i2_p7_c0_handshake})) - {{2{1'b0}}, endpoint_i2_p7_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i2_p7_c0_producer_quota_next})));
assign endpoint_i2_p7_c0_handshake = (((|endpoint_i2_p7_c0_occupancy) & endpoint_i2_p7_c0_producer_publication) & endpoint_i2_p7_c0_peer);
wire endpoint_i2_p8_c0_valid = ((|endpoint_i2_p8_c0_occupancy) & endpoint_i2_p8_c0_producer_publication);
wire endpoint_i2_p8_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i2_p8_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i2_p8_c0_occupancy}) - {{2{1'b0}}, endpoint_i2_p8_c0_producer_reserved})));
wire endpoint_i2_p8_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i2_p8_c0_occupancy}) - {{2{1'b0}}, endpoint_i2_p8_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i2_p8_c0_producer_quota})));
wire endpoint_i2_p8_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i2_p8_c0_occupancy} + {{2{1'b0}}, endpoint_i2_p8_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i2_p8_c0_handshake})) - {{2{1'b0}}, endpoint_i2_p8_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i2_p8_c0_producer_quota_next})));
assign endpoint_i2_p8_c0_handshake = (((|endpoint_i2_p8_c0_occupancy) & endpoint_i2_p8_c0_producer_publication) & endpoint_i2_p8_c0_peer);
wire endpoint_i2_p9_c0_valid = ((|endpoint_i2_p9_c0_occupancy) & endpoint_i2_p9_c0_producer_publication);
wire endpoint_i2_p9_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i2_p9_c0_producer_quota}) < $unsigned(((3'd2 - {{1{1'b0}}, endpoint_i2_p9_c0_occupancy}) - {{2{1'b0}}, endpoint_i2_p9_c0_producer_reserved})));
wire endpoint_i2_p9_c0_available = (!($unsigned(((3'd2 - {{1{1'b0}}, endpoint_i2_p9_c0_occupancy}) - {{2{1'b0}}, endpoint_i2_p9_c0_producer_reserved})) < $unsigned({{2{1'b0}}, endpoint_i2_p9_c0_producer_quota})));
wire endpoint_i2_p9_c0_available_next = (!($unsigned(((3'd2 - (({{1{1'b0}}, endpoint_i2_p9_c0_occupancy} + {{2{1'b0}}, endpoint_i2_p9_c0_producer_enqueue}) - {{2{1'b0}}, endpoint_i2_p9_c0_handshake})) - {{2{1'b0}}, endpoint_i2_p9_c0_producer_reserved_next})) < $unsigned({{2{1'b0}}, endpoint_i2_p9_c0_producer_quota_next})));
assign endpoint_i2_p9_c0_handshake = (((|endpoint_i2_p9_c0_occupancy) & endpoint_i2_p9_c0_producer_publication) & endpoint_i2_p9_c0_peer);
wire endpoint_i5_p6_c0_valid = (|endpoint_i5_p6_c0_occupancy);
wire endpoint_i5_p6_c0_offer_credit = (|(3'd2 - {{1{1'b0}}, endpoint_i5_p6_c0_occupancy}));
assign endpoint_i5_p6_c0_handshake = ((|endpoint_i5_p6_c0_occupancy) & endpoint_i5_p6_c0_peer);
wire endpoint_i3_p7_c0_valid = (|endpoint_i3_p7_c0_occupancy);
wire endpoint_i3_p7_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i3_p7_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i3_p7_c0_occupancy})));
wire endpoint_i3_p7_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i3_p7_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i3_p7_c0_producer_quota})));
assign endpoint_i3_p7_c0_handshake = ((|endpoint_i3_p7_c0_occupancy) & endpoint_i3_p7_c0_peer);
wire endpoint_i4_p7_c0_valid = (|endpoint_i4_p7_c0_occupancy);
wire endpoint_i4_p7_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i4_p7_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i4_p7_c0_occupancy})));
wire endpoint_i4_p7_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i4_p7_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i4_p7_c0_producer_quota})));
assign endpoint_i4_p7_c0_handshake = ((|endpoint_i4_p7_c0_occupancy) & endpoint_i4_p7_c0_peer);
wire endpoint_i6_p16_c0_valid = (|endpoint_i6_p16_c0_occupancy);
wire endpoint_i6_p16_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p16_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p16_c0_occupancy})));
wire endpoint_i6_p16_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p16_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p16_c0_producer_quota})));
assign endpoint_i6_p16_c0_handshake = ((|endpoint_i6_p16_c0_occupancy) & endpoint_i6_p16_c0_peer);
wire endpoint_i7_p7_c0_offer_credit = (|(2'd1 - {{1{1'b0}}, endpoint_i7_p7_c0_occupancy}));
assign endpoint_i7_p7_c0_handshake = (endpoint_i7_p7_c0_occupancy & endpoint_i7_p7_c0_peer);
wire endpoint_i6_p18_c0_valid = (|endpoint_i6_p18_c0_occupancy);
wire endpoint_i6_p18_c0_offer_credit = ($unsigned({{2{1'b0}}, endpoint_i6_p18_c0_producer_quota}) < $unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p18_c0_occupancy})));
wire endpoint_i6_p18_c0_available = (!($unsigned((3'd2 - {{1{1'b0}}, endpoint_i6_p18_c0_occupancy})) < $unsigned({{2{1'b0}}, endpoint_i6_p18_c0_producer_quota})));
assign endpoint_i6_p18_c0_handshake = ((|endpoint_i6_p18_c0_occupancy) & endpoint_i6_p18_c0_peer);
wire endpoint_i8_p2_c0_available = ((!endpoint_i8_p2_c0_producer_quota) | (!endpoint_i8_p2_c0_occupancy));
assign endpoint_i8_p2_c0_handshake = (endpoint_i8_p2_c0_occupancy & endpoint_i8_p2_c0_peer);
wire endpoint_i7_p9_c0_offer_credit = ($unsigned({{1{1'b0}}, endpoint_i7_p9_c0_producer_quota}) < $unsigned((2'd1 - {{1{1'b0}}, endpoint_i7_p9_c0_occupancy})));
wire endpoint_i7_p9_c0_available = ((!endpoint_i7_p9_c0_producer_quota) | (!endpoint_i7_p9_c0_occupancy));
assign endpoint_i7_p9_c0_handshake = (endpoint_i7_p9_c0_occupancy & endpoint_i7_p9_c0_peer);
`ifdef SIDERIX_OBSERVE
assign u_rr_f16_i0.siderix_observe = siderix_observe;
assign u_rr_f16_i0.siderix_clock = siderix_clock;
assign u_rr_f16_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f16_i0.siderix_process = {siderix_process, "/0"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f16_i0.siderix_stream_input = siderix_stream_ul0;
always_comb u_rr_f16_i0.siderix_stream_assignment = siderix_channel_origin("channel:1", siderix_process);
always_comb u_rr_f16_i0.siderix_stream_start0 = siderix_channel_origin("channel:2", siderix_process);
always_comb u_rr_f16_i0.siderix_stream_start1 = siderix_channel_origin("channel:3", siderix_process);
always_comb u_rr_f16_i0.siderix_stream_commands0 = siderix_channel_origin("channel:4", siderix_process);
always_comb u_rr_f16_i0.siderix_stream_commands1 = siderix_channel_origin("channel:5", siderix_process);
always_comb u_rr_f16_i0.siderix_stream_status0 = siderix_channel_origin("channel:6", siderix_process);
always_comb u_rr_f16_i0.siderix_stream_status1 = siderix_channel_origin("channel:7", siderix_process);
always_comb u_rr_f16_i0.siderix_stream_output0 = siderix_channel_origin("channel:8", siderix_process);
always_comb u_rr_f16_i0.siderix_stream_output1 = siderix_channel_origin("channel:9", siderix_process);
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
wire operator0_endpoint0_field9;
wire operator0_endpoint1_available;
wire operator0_endpoint1_handshake;
wire operator0_endpoint1_consume;
wire operator0_endpoint1_drained;
wire operator0_endpoint1_valid;
wire operator0_endpoint1_ready;
wire [31:0] operator0_endpoint1_field0;
wire operator0_endpoint2_available;
wire operator0_endpoint2_handshake;
wire operator0_endpoint2_consume;
wire operator0_endpoint2_drained;
wire operator0_endpoint2_valid;
wire operator0_endpoint2_ready;
wire [7:0] operator0_endpoint2_field0;
wire operator0_endpoint4_available;
wire operator0_endpoint4_handshake;
wire operator0_endpoint4_consume;
wire operator0_endpoint4_drained;
wire operator0_endpoint4_valid;
wire operator0_endpoint4_ready;
wire [31:0] operator0_endpoint4_field0;
wire operator0_endpoint6_consume;
wire operator0_endpoint6_ready;
wire operator0_endpoint6_reserved;
wire operator0_endpoint6_quota;
wire operator0_endpoint6_enqueue;
wire operator0_endpoint6_release;
wire operator0_endpoint6_publication;
wire operator0_endpoint6_reserved_next;
wire operator0_endpoint6_quota_next;
wire [31:0] operator0_endpoint6_field0;
wire [31:0] operator0_endpoint6_field1;
wire [31:0] operator0_endpoint6_field2;
wire [31:0] operator0_endpoint6_field3;
wire [31:0] operator0_endpoint6_field4;
wire [31:0] operator0_endpoint6_field5;
wire [31:0] operator0_endpoint6_field6;
wire [31:0] operator0_endpoint6_field7;
wire [31:0] operator0_endpoint6_field8;
wire [31:0] operator0_endpoint6_field9;
wire [31:0] operator0_endpoint6_field10;
wire operator0_endpoint8_consume;
wire operator0_endpoint8_ready;
wire operator0_endpoint8_reserved;
wire operator0_endpoint8_quota;
wire operator0_endpoint8_enqueue;
wire operator0_endpoint8_release;
wire operator0_endpoint8_publication;
wire operator0_endpoint8_reserved_next;
wire operator0_endpoint8_quota_next;
wire [31:0] operator0_endpoint8_field0;
wire [31:0] operator0_endpoint8_field1;
wire [31:0] operator0_endpoint8_field2;
wire [31:0] operator0_endpoint8_field3;
wire [31:0] operator0_endpoint8_field4;
wire [31:0] operator0_endpoint8_field5;
wire [31:0] operator0_endpoint8_field6;
wire [31:0] operator0_endpoint8_field7;
wire [31:0] operator0_endpoint8_field8;
wire operator0_endpoint8_field9;
wire operator0_endpoint3_available;
wire operator0_endpoint3_handshake;
wire operator0_endpoint3_consume;
wire operator0_endpoint3_drained;
wire operator0_endpoint3_valid;
wire operator0_endpoint3_ready;
wire [7:0] operator0_endpoint3_field0;
wire operator0_endpoint5_available;
wire operator0_endpoint5_handshake;
wire operator0_endpoint5_consume;
wire operator0_endpoint5_drained;
wire operator0_endpoint5_valid;
wire operator0_endpoint5_ready;
wire [31:0] operator0_endpoint5_field0;
wire operator0_endpoint7_consume;
wire operator0_endpoint7_ready;
wire operator0_endpoint7_reserved;
wire operator0_endpoint7_quota;
wire operator0_endpoint7_enqueue;
wire operator0_endpoint7_release;
wire operator0_endpoint7_publication;
wire operator0_endpoint7_reserved_next;
wire operator0_endpoint7_quota_next;
wire [31:0] operator0_endpoint7_field0;
wire [31:0] operator0_endpoint7_field1;
wire [31:0] operator0_endpoint7_field2;
wire [31:0] operator0_endpoint7_field3;
wire [31:0] operator0_endpoint7_field4;
wire [31:0] operator0_endpoint7_field5;
wire [31:0] operator0_endpoint7_field6;
wire [31:0] operator0_endpoint7_field7;
wire [31:0] operator0_endpoint7_field8;
wire [31:0] operator0_endpoint7_field9;
wire [31:0] operator0_endpoint7_field10;
wire operator0_endpoint9_consume;
wire operator0_endpoint9_ready;
wire operator0_endpoint9_reserved;
wire operator0_endpoint9_quota;
wire operator0_endpoint9_enqueue;
wire operator0_endpoint9_release;
wire operator0_endpoint9_publication;
wire operator0_endpoint9_reserved_next;
wire operator0_endpoint9_quota_next;
wire [31:0] operator0_endpoint9_field0;
wire [31:0] operator0_endpoint9_field1;
wire [31:0] operator0_endpoint9_field2;
wire [31:0] operator0_endpoint9_field3;
wire [31:0] operator0_endpoint9_field4;
wire [31:0] operator0_endpoint9_field5;
wire [31:0] operator0_endpoint9_field6;
wire [31:0] operator0_endpoint9_field7;
wire [31:0] operator0_endpoint9_field8;
wire operator0_endpoint9_field9;
siderix_kernel__siderix_operator_f16_d1000000017_service0_start u_rr_f16_i0 (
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
    .stream_pin_endpoint0_field2(operator0_endpoint0_field2),
    .stream_pin_endpoint0_field3(operator0_endpoint0_field3),
    .stream_pin_endpoint0_field4(operator0_endpoint0_field4),
    .stream_pin_endpoint0_field5(operator0_endpoint0_field5),
    .stream_pin_endpoint0_field6(operator0_endpoint0_field6),
    .stream_pin_endpoint0_field7(operator0_endpoint0_field7),
    .stream_pin_endpoint0_field8(operator0_endpoint0_field8),
    .stream_pin_endpoint0_field9(operator0_endpoint0_field9),
    .stream_pin_endpoint0_ingress0(stream_pin_endpoint1_ingress0),
    .stream_pin_endpoint0_ingress1(stream_pin_endpoint1_ingress1),
    .stream_pin_endpoint0_ingress2(stream_pin_endpoint1_ingress2),
    .stream_pin_endpoint0_ingress3(stream_pin_endpoint1_ingress3),
    .stream_pin_endpoint0_ingress4(stream_pin_endpoint1_ingress4),
    .stream_pin_endpoint0_ingress5(stream_pin_endpoint1_ingress5),
    .stream_pin_endpoint0_ingress6(stream_pin_endpoint1_ingress6),
    .stream_pin_endpoint0_ingress7(stream_pin_endpoint1_ingress7),
    .stream_pin_endpoint0_ingress8(stream_pin_endpoint1_ingress8),
    .stream_pin_endpoint0_ingress9(stream_pin_endpoint1_ingress9),
    .stream_pin_endpoint1_available(operator0_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator0_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator0_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator0_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator0_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator0_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i3_p4_c0_valid),
    .stream_pin_endpoint1_field0(operator0_endpoint1_field0),
    .stream_pin_endpoint1_ingress0(endpoint_i3_p4_c0_field0),
    .stream_pin_endpoint2_available(operator0_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator0_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator0_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator0_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator0_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator0_endpoint2_ready),
    .stream_pin_endpoint2_peer(endpoint_i6_p8_c0_valid),
    .stream_pin_endpoint2_field0(operator0_endpoint2_field0),
    .stream_pin_endpoint2_ingress0(endpoint_i6_p8_c0_field0),
    .stream_pin_endpoint4_available(operator0_endpoint4_available),
    .stream_pin_endpoint4_handshake(operator0_endpoint4_handshake),
    .stream_pin_endpoint4_consume(operator0_endpoint4_consume),
    .stream_pin_endpoint4_drained(operator0_endpoint4_drained),
    .stream_pin_endpoint4_valid(operator0_endpoint4_valid),
    .stream_pin_endpoint4_ready(operator0_endpoint4_ready),
    .stream_pin_endpoint4_peer(endpoint_i3_p5_c0_valid),
    .stream_pin_endpoint4_field0(operator0_endpoint4_field0),
    .stream_pin_endpoint4_ingress0(endpoint_i3_p5_c0_field0),
    .stream_pin_endpoint6_available(endpoint_i0_p6_c0_available),
    .stream_pin_endpoint6_handshake(endpoint_i0_p6_c0_handshake),
    .stream_pin_endpoint6_consume(operator0_endpoint6_consume),
    .stream_pin_endpoint6_drained(endpoint_i0_p6_c0_drained),
    .stream_pin_endpoint6_valid(endpoint_i0_p6_c0_valid),
    .stream_pin_endpoint6_ready(operator0_endpoint6_ready),
    .stream_pin_endpoint6_reserved(operator0_endpoint6_reserved),
    .stream_pin_endpoint6_quota(operator0_endpoint6_quota),
    .stream_pin_endpoint6_enqueue(operator0_endpoint6_enqueue),
    .stream_pin_endpoint6_release(operator0_endpoint6_release),
    .stream_pin_endpoint6_publication(operator0_endpoint6_publication),
    .stream_pin_endpoint6_offer_credit(endpoint_i0_p6_c0_offer_credit),
    .stream_pin_endpoint6_available_next(endpoint_i0_p6_c0_available_next),
    .stream_pin_endpoint6_reserved_next(operator0_endpoint6_reserved_next),
    .stream_pin_endpoint6_quota_next(operator0_endpoint6_quota_next),
    .stream_pin_endpoint6_field0(operator0_endpoint6_field0),
    .stream_pin_endpoint6_field1(operator0_endpoint6_field1),
    .stream_pin_endpoint6_field2(operator0_endpoint6_field2),
    .stream_pin_endpoint6_field3(operator0_endpoint6_field3),
    .stream_pin_endpoint6_field4(operator0_endpoint6_field4),
    .stream_pin_endpoint6_field5(operator0_endpoint6_field5),
    .stream_pin_endpoint6_field6(operator0_endpoint6_field6),
    .stream_pin_endpoint6_field7(operator0_endpoint6_field7),
    .stream_pin_endpoint6_field8(operator0_endpoint6_field8),
    .stream_pin_endpoint6_field9(operator0_endpoint6_field9),
    .stream_pin_endpoint6_field10(operator0_endpoint6_field10),
    .stream_pin_endpoint8_available(endpoint_i0_p8_c0_available),
    .stream_pin_endpoint8_handshake(endpoint_i0_p8_c0_handshake),
    .stream_pin_endpoint8_consume(operator0_endpoint8_consume),
    .stream_pin_endpoint8_drained(endpoint_i0_p8_c0_drained),
    .stream_pin_endpoint8_valid(endpoint_i0_p8_c0_valid),
    .stream_pin_endpoint8_ready(operator0_endpoint8_ready),
    .stream_pin_endpoint8_reserved(operator0_endpoint8_reserved),
    .stream_pin_endpoint8_quota(operator0_endpoint8_quota),
    .stream_pin_endpoint8_enqueue(operator0_endpoint8_enqueue),
    .stream_pin_endpoint8_release(operator0_endpoint8_release),
    .stream_pin_endpoint8_publication(operator0_endpoint8_publication),
    .stream_pin_endpoint8_offer_credit(endpoint_i0_p8_c0_offer_credit),
    .stream_pin_endpoint8_available_next(endpoint_i0_p8_c0_available_next),
    .stream_pin_endpoint8_reserved_next(operator0_endpoint8_reserved_next),
    .stream_pin_endpoint8_quota_next(operator0_endpoint8_quota_next),
    .stream_pin_endpoint8_field0(operator0_endpoint8_field0),
    .stream_pin_endpoint8_field1(operator0_endpoint8_field1),
    .stream_pin_endpoint8_field2(operator0_endpoint8_field2),
    .stream_pin_endpoint8_field3(operator0_endpoint8_field3),
    .stream_pin_endpoint8_field4(operator0_endpoint8_field4),
    .stream_pin_endpoint8_field5(operator0_endpoint8_field5),
    .stream_pin_endpoint8_field6(operator0_endpoint8_field6),
    .stream_pin_endpoint8_field7(operator0_endpoint8_field7),
    .stream_pin_endpoint8_field8(operator0_endpoint8_field8),
    .stream_pin_endpoint8_field9(operator0_endpoint8_field9),
    .stream_pin_endpoint3_available(operator0_endpoint3_available),
    .stream_pin_endpoint3_handshake(operator0_endpoint3_handshake),
    .stream_pin_endpoint3_consume(operator0_endpoint3_consume),
    .stream_pin_endpoint3_drained(operator0_endpoint3_drained),
    .stream_pin_endpoint3_valid(operator0_endpoint3_valid),
    .stream_pin_endpoint3_ready(operator0_endpoint3_ready),
    .stream_pin_endpoint3_peer(endpoint_i6_p9_c0_valid),
    .stream_pin_endpoint3_field0(operator0_endpoint3_field0),
    .stream_pin_endpoint3_ingress0(endpoint_i6_p9_c0_field0),
    .stream_pin_endpoint5_available(operator0_endpoint5_available),
    .stream_pin_endpoint5_handshake(operator0_endpoint5_handshake),
    .stream_pin_endpoint5_consume(operator0_endpoint5_consume),
    .stream_pin_endpoint5_drained(operator0_endpoint5_drained),
    .stream_pin_endpoint5_valid(operator0_endpoint5_valid),
    .stream_pin_endpoint5_ready(operator0_endpoint5_ready),
    .stream_pin_endpoint5_peer(endpoint_i3_p6_c0_valid),
    .stream_pin_endpoint5_field0(operator0_endpoint5_field0),
    .stream_pin_endpoint5_ingress0(endpoint_i3_p6_c0_field0),
    .stream_pin_endpoint7_available(endpoint_i0_p7_c0_available),
    .stream_pin_endpoint7_handshake(endpoint_i0_p7_c0_handshake),
    .stream_pin_endpoint7_consume(operator0_endpoint7_consume),
    .stream_pin_endpoint7_drained(endpoint_i0_p7_c0_drained),
    .stream_pin_endpoint7_valid(endpoint_i0_p7_c0_valid),
    .stream_pin_endpoint7_ready(operator0_endpoint7_ready),
    .stream_pin_endpoint7_reserved(operator0_endpoint7_reserved),
    .stream_pin_endpoint7_quota(operator0_endpoint7_quota),
    .stream_pin_endpoint7_enqueue(operator0_endpoint7_enqueue),
    .stream_pin_endpoint7_release(operator0_endpoint7_release),
    .stream_pin_endpoint7_publication(operator0_endpoint7_publication),
    .stream_pin_endpoint7_offer_credit(endpoint_i0_p7_c0_offer_credit),
    .stream_pin_endpoint7_available_next(endpoint_i0_p7_c0_available_next),
    .stream_pin_endpoint7_reserved_next(operator0_endpoint7_reserved_next),
    .stream_pin_endpoint7_quota_next(operator0_endpoint7_quota_next),
    .stream_pin_endpoint7_field0(operator0_endpoint7_field0),
    .stream_pin_endpoint7_field1(operator0_endpoint7_field1),
    .stream_pin_endpoint7_field2(operator0_endpoint7_field2),
    .stream_pin_endpoint7_field3(operator0_endpoint7_field3),
    .stream_pin_endpoint7_field4(operator0_endpoint7_field4),
    .stream_pin_endpoint7_field5(operator0_endpoint7_field5),
    .stream_pin_endpoint7_field6(operator0_endpoint7_field6),
    .stream_pin_endpoint7_field7(operator0_endpoint7_field7),
    .stream_pin_endpoint7_field8(operator0_endpoint7_field8),
    .stream_pin_endpoint7_field9(operator0_endpoint7_field9),
    .stream_pin_endpoint7_field10(operator0_endpoint7_field10),
    .stream_pin_endpoint9_available(endpoint_i0_p9_c0_available),
    .stream_pin_endpoint9_handshake(endpoint_i0_p9_c0_handshake),
    .stream_pin_endpoint9_consume(operator0_endpoint9_consume),
    .stream_pin_endpoint9_drained(endpoint_i0_p9_c0_drained),
    .stream_pin_endpoint9_valid(endpoint_i0_p9_c0_valid),
    .stream_pin_endpoint9_ready(operator0_endpoint9_ready),
    .stream_pin_endpoint9_reserved(operator0_endpoint9_reserved),
    .stream_pin_endpoint9_quota(operator0_endpoint9_quota),
    .stream_pin_endpoint9_enqueue(operator0_endpoint9_enqueue),
    .stream_pin_endpoint9_release(operator0_endpoint9_release),
    .stream_pin_endpoint9_publication(operator0_endpoint9_publication),
    .stream_pin_endpoint9_offer_credit(endpoint_i0_p9_c0_offer_credit),
    .stream_pin_endpoint9_available_next(endpoint_i0_p9_c0_available_next),
    .stream_pin_endpoint9_reserved_next(operator0_endpoint9_reserved_next),
    .stream_pin_endpoint9_quota_next(operator0_endpoint9_quota_next),
    .stream_pin_endpoint9_field0(operator0_endpoint9_field0),
    .stream_pin_endpoint9_field1(operator0_endpoint9_field1),
    .stream_pin_endpoint9_field2(operator0_endpoint9_field2),
    .stream_pin_endpoint9_field3(operator0_endpoint9_field3),
    .stream_pin_endpoint9_field4(operator0_endpoint9_field4),
    .stream_pin_endpoint9_field5(operator0_endpoint9_field5),
    .stream_pin_endpoint9_field6(operator0_endpoint9_field6),
    .stream_pin_endpoint9_field7(operator0_endpoint9_field7),
    .stream_pin_endpoint9_field8(operator0_endpoint9_field8),
    .stream_pin_endpoint9_field9(operator0_endpoint9_field9)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f16_i1.siderix_observe = siderix_observe;
assign u_rr_f16_i1.siderix_clock = siderix_clock;
assign u_rr_f16_i1.siderix_transcript = siderix_transcript;
always_comb u_rr_f16_i1.siderix_process = {siderix_process, "/1"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f16_i1.siderix_stream_input = siderix_stream_ul1;
always_comb u_rr_f16_i1.siderix_stream_assignment = siderix_channel_origin("channel:12", siderix_process);
always_comb u_rr_f16_i1.siderix_stream_start0 = siderix_channel_origin("channel:13", siderix_process);
always_comb u_rr_f16_i1.siderix_stream_start1 = siderix_channel_origin("channel:14", siderix_process);
always_comb u_rr_f16_i1.siderix_stream_commands0 = siderix_channel_origin("channel:15", siderix_process);
always_comb u_rr_f16_i1.siderix_stream_commands1 = siderix_channel_origin("channel:16", siderix_process);
always_comb u_rr_f16_i1.siderix_stream_status0 = siderix_channel_origin("channel:17", siderix_process);
always_comb u_rr_f16_i1.siderix_stream_status1 = siderix_channel_origin("channel:18", siderix_process);
always_comb u_rr_f16_i1.siderix_stream_output0 = siderix_channel_origin("channel:19", siderix_process);
always_comb u_rr_f16_i1.siderix_stream_output1 = siderix_channel_origin("channel:20", siderix_process);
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
wire operator1_endpoint0_field9;
wire operator1_endpoint1_available;
wire operator1_endpoint1_handshake;
wire operator1_endpoint1_consume;
wire operator1_endpoint1_drained;
wire operator1_endpoint1_valid;
wire operator1_endpoint1_ready;
wire [31:0] operator1_endpoint1_field0;
wire operator1_endpoint2_available;
wire operator1_endpoint2_handshake;
wire operator1_endpoint2_consume;
wire operator1_endpoint2_drained;
wire operator1_endpoint2_valid;
wire operator1_endpoint2_ready;
wire [7:0] operator1_endpoint2_field0;
wire operator1_endpoint4_available;
wire operator1_endpoint4_handshake;
wire operator1_endpoint4_consume;
wire operator1_endpoint4_drained;
wire operator1_endpoint4_valid;
wire operator1_endpoint4_ready;
wire [31:0] operator1_endpoint4_field0;
wire operator1_endpoint6_consume;
wire operator1_endpoint6_ready;
wire operator1_endpoint6_reserved;
wire operator1_endpoint6_quota;
wire operator1_endpoint6_enqueue;
wire operator1_endpoint6_release;
wire operator1_endpoint6_publication;
wire operator1_endpoint6_reserved_next;
wire operator1_endpoint6_quota_next;
wire [31:0] operator1_endpoint6_field0;
wire [31:0] operator1_endpoint6_field1;
wire [31:0] operator1_endpoint6_field2;
wire [31:0] operator1_endpoint6_field3;
wire [31:0] operator1_endpoint6_field4;
wire [31:0] operator1_endpoint6_field5;
wire [31:0] operator1_endpoint6_field6;
wire [31:0] operator1_endpoint6_field7;
wire [31:0] operator1_endpoint6_field8;
wire [31:0] operator1_endpoint6_field9;
wire [31:0] operator1_endpoint6_field10;
wire operator1_endpoint8_consume;
wire operator1_endpoint8_ready;
wire operator1_endpoint8_reserved;
wire operator1_endpoint8_quota;
wire operator1_endpoint8_enqueue;
wire operator1_endpoint8_release;
wire operator1_endpoint8_publication;
wire operator1_endpoint8_reserved_next;
wire operator1_endpoint8_quota_next;
wire [31:0] operator1_endpoint8_field0;
wire [31:0] operator1_endpoint8_field1;
wire [31:0] operator1_endpoint8_field2;
wire [31:0] operator1_endpoint8_field3;
wire [31:0] operator1_endpoint8_field4;
wire [31:0] operator1_endpoint8_field5;
wire [31:0] operator1_endpoint8_field6;
wire [31:0] operator1_endpoint8_field7;
wire [31:0] operator1_endpoint8_field8;
wire operator1_endpoint8_field9;
wire operator1_endpoint3_available;
wire operator1_endpoint3_handshake;
wire operator1_endpoint3_consume;
wire operator1_endpoint3_drained;
wire operator1_endpoint3_valid;
wire operator1_endpoint3_ready;
wire [7:0] operator1_endpoint3_field0;
wire operator1_endpoint5_available;
wire operator1_endpoint5_handshake;
wire operator1_endpoint5_consume;
wire operator1_endpoint5_drained;
wire operator1_endpoint5_valid;
wire operator1_endpoint5_ready;
wire [31:0] operator1_endpoint5_field0;
wire operator1_endpoint7_consume;
wire operator1_endpoint7_ready;
wire operator1_endpoint7_reserved;
wire operator1_endpoint7_quota;
wire operator1_endpoint7_enqueue;
wire operator1_endpoint7_release;
wire operator1_endpoint7_publication;
wire operator1_endpoint7_reserved_next;
wire operator1_endpoint7_quota_next;
wire [31:0] operator1_endpoint7_field0;
wire [31:0] operator1_endpoint7_field1;
wire [31:0] operator1_endpoint7_field2;
wire [31:0] operator1_endpoint7_field3;
wire [31:0] operator1_endpoint7_field4;
wire [31:0] operator1_endpoint7_field5;
wire [31:0] operator1_endpoint7_field6;
wire [31:0] operator1_endpoint7_field7;
wire [31:0] operator1_endpoint7_field8;
wire [31:0] operator1_endpoint7_field9;
wire [31:0] operator1_endpoint7_field10;
wire operator1_endpoint9_consume;
wire operator1_endpoint9_ready;
wire operator1_endpoint9_reserved;
wire operator1_endpoint9_quota;
wire operator1_endpoint9_enqueue;
wire operator1_endpoint9_release;
wire operator1_endpoint9_publication;
wire operator1_endpoint9_reserved_next;
wire operator1_endpoint9_quota_next;
wire [31:0] operator1_endpoint9_field0;
wire [31:0] operator1_endpoint9_field1;
wire [31:0] operator1_endpoint9_field2;
wire [31:0] operator1_endpoint9_field3;
wire [31:0] operator1_endpoint9_field4;
wire [31:0] operator1_endpoint9_field5;
wire [31:0] operator1_endpoint9_field6;
wire [31:0] operator1_endpoint9_field7;
wire [31:0] operator1_endpoint9_field8;
wire operator1_endpoint9_field9;
siderix_kernel__siderix_operator_f16_d1000000017_service1_start u_rr_f16_i1 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service1_launch_q),
    .stream_pin_endpoint0_available(operator1_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator1_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator1_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator1_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator1_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator1_endpoint0_ready),
    .stream_pin_endpoint0_peer(stream_pin_endpoint2_peer),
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
    .stream_pin_endpoint0_ingress0(stream_pin_endpoint2_ingress0),
    .stream_pin_endpoint0_ingress1(stream_pin_endpoint2_ingress1),
    .stream_pin_endpoint0_ingress2(stream_pin_endpoint2_ingress2),
    .stream_pin_endpoint0_ingress3(stream_pin_endpoint2_ingress3),
    .stream_pin_endpoint0_ingress4(stream_pin_endpoint2_ingress4),
    .stream_pin_endpoint0_ingress5(stream_pin_endpoint2_ingress5),
    .stream_pin_endpoint0_ingress6(stream_pin_endpoint2_ingress6),
    .stream_pin_endpoint0_ingress7(stream_pin_endpoint2_ingress7),
    .stream_pin_endpoint0_ingress8(stream_pin_endpoint2_ingress8),
    .stream_pin_endpoint0_ingress9(stream_pin_endpoint2_ingress9),
    .stream_pin_endpoint1_available(operator1_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator1_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator1_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator1_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator1_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator1_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i4_p4_c0_valid),
    .stream_pin_endpoint1_field0(operator1_endpoint1_field0),
    .stream_pin_endpoint1_ingress0(endpoint_i4_p4_c0_field0),
    .stream_pin_endpoint2_available(operator1_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator1_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator1_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator1_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator1_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator1_endpoint2_ready),
    .stream_pin_endpoint2_peer(endpoint_i6_p10_c0_valid),
    .stream_pin_endpoint2_field0(operator1_endpoint2_field0),
    .stream_pin_endpoint2_ingress0(endpoint_i6_p10_c0_field0),
    .stream_pin_endpoint4_available(operator1_endpoint4_available),
    .stream_pin_endpoint4_handshake(operator1_endpoint4_handshake),
    .stream_pin_endpoint4_consume(operator1_endpoint4_consume),
    .stream_pin_endpoint4_drained(operator1_endpoint4_drained),
    .stream_pin_endpoint4_valid(operator1_endpoint4_valid),
    .stream_pin_endpoint4_ready(operator1_endpoint4_ready),
    .stream_pin_endpoint4_peer(endpoint_i4_p5_c0_valid),
    .stream_pin_endpoint4_field0(operator1_endpoint4_field0),
    .stream_pin_endpoint4_ingress0(endpoint_i4_p5_c0_field0),
    .stream_pin_endpoint6_available(endpoint_i1_p6_c0_available),
    .stream_pin_endpoint6_handshake(endpoint_i1_p6_c0_handshake),
    .stream_pin_endpoint6_consume(operator1_endpoint6_consume),
    .stream_pin_endpoint6_drained(endpoint_i1_p6_c0_drained),
    .stream_pin_endpoint6_valid(endpoint_i1_p6_c0_valid),
    .stream_pin_endpoint6_ready(operator1_endpoint6_ready),
    .stream_pin_endpoint6_reserved(operator1_endpoint6_reserved),
    .stream_pin_endpoint6_quota(operator1_endpoint6_quota),
    .stream_pin_endpoint6_enqueue(operator1_endpoint6_enqueue),
    .stream_pin_endpoint6_release(operator1_endpoint6_release),
    .stream_pin_endpoint6_publication(operator1_endpoint6_publication),
    .stream_pin_endpoint6_offer_credit(endpoint_i1_p6_c0_offer_credit),
    .stream_pin_endpoint6_available_next(endpoint_i1_p6_c0_available_next),
    .stream_pin_endpoint6_reserved_next(operator1_endpoint6_reserved_next),
    .stream_pin_endpoint6_quota_next(operator1_endpoint6_quota_next),
    .stream_pin_endpoint6_field0(operator1_endpoint6_field0),
    .stream_pin_endpoint6_field1(operator1_endpoint6_field1),
    .stream_pin_endpoint6_field2(operator1_endpoint6_field2),
    .stream_pin_endpoint6_field3(operator1_endpoint6_field3),
    .stream_pin_endpoint6_field4(operator1_endpoint6_field4),
    .stream_pin_endpoint6_field5(operator1_endpoint6_field5),
    .stream_pin_endpoint6_field6(operator1_endpoint6_field6),
    .stream_pin_endpoint6_field7(operator1_endpoint6_field7),
    .stream_pin_endpoint6_field8(operator1_endpoint6_field8),
    .stream_pin_endpoint6_field9(operator1_endpoint6_field9),
    .stream_pin_endpoint6_field10(operator1_endpoint6_field10),
    .stream_pin_endpoint8_available(endpoint_i1_p8_c0_available),
    .stream_pin_endpoint8_handshake(endpoint_i1_p8_c0_handshake),
    .stream_pin_endpoint8_consume(operator1_endpoint8_consume),
    .stream_pin_endpoint8_drained(endpoint_i1_p8_c0_drained),
    .stream_pin_endpoint8_valid(endpoint_i1_p8_c0_valid),
    .stream_pin_endpoint8_ready(operator1_endpoint8_ready),
    .stream_pin_endpoint8_reserved(operator1_endpoint8_reserved),
    .stream_pin_endpoint8_quota(operator1_endpoint8_quota),
    .stream_pin_endpoint8_enqueue(operator1_endpoint8_enqueue),
    .stream_pin_endpoint8_release(operator1_endpoint8_release),
    .stream_pin_endpoint8_publication(operator1_endpoint8_publication),
    .stream_pin_endpoint8_offer_credit(endpoint_i1_p8_c0_offer_credit),
    .stream_pin_endpoint8_available_next(endpoint_i1_p8_c0_available_next),
    .stream_pin_endpoint8_reserved_next(operator1_endpoint8_reserved_next),
    .stream_pin_endpoint8_quota_next(operator1_endpoint8_quota_next),
    .stream_pin_endpoint8_field0(operator1_endpoint8_field0),
    .stream_pin_endpoint8_field1(operator1_endpoint8_field1),
    .stream_pin_endpoint8_field2(operator1_endpoint8_field2),
    .stream_pin_endpoint8_field3(operator1_endpoint8_field3),
    .stream_pin_endpoint8_field4(operator1_endpoint8_field4),
    .stream_pin_endpoint8_field5(operator1_endpoint8_field5),
    .stream_pin_endpoint8_field6(operator1_endpoint8_field6),
    .stream_pin_endpoint8_field7(operator1_endpoint8_field7),
    .stream_pin_endpoint8_field8(operator1_endpoint8_field8),
    .stream_pin_endpoint8_field9(operator1_endpoint8_field9),
    .stream_pin_endpoint3_available(operator1_endpoint3_available),
    .stream_pin_endpoint3_handshake(operator1_endpoint3_handshake),
    .stream_pin_endpoint3_consume(operator1_endpoint3_consume),
    .stream_pin_endpoint3_drained(operator1_endpoint3_drained),
    .stream_pin_endpoint3_valid(operator1_endpoint3_valid),
    .stream_pin_endpoint3_ready(operator1_endpoint3_ready),
    .stream_pin_endpoint3_peer(endpoint_i6_p11_c0_valid),
    .stream_pin_endpoint3_field0(operator1_endpoint3_field0),
    .stream_pin_endpoint3_ingress0(endpoint_i6_p11_c0_field0),
    .stream_pin_endpoint5_available(operator1_endpoint5_available),
    .stream_pin_endpoint5_handshake(operator1_endpoint5_handshake),
    .stream_pin_endpoint5_consume(operator1_endpoint5_consume),
    .stream_pin_endpoint5_drained(operator1_endpoint5_drained),
    .stream_pin_endpoint5_valid(operator1_endpoint5_valid),
    .stream_pin_endpoint5_ready(operator1_endpoint5_ready),
    .stream_pin_endpoint5_peer(endpoint_i4_p6_c0_valid),
    .stream_pin_endpoint5_field0(operator1_endpoint5_field0),
    .stream_pin_endpoint5_ingress0(endpoint_i4_p6_c0_field0),
    .stream_pin_endpoint7_available(endpoint_i1_p7_c0_available),
    .stream_pin_endpoint7_handshake(endpoint_i1_p7_c0_handshake),
    .stream_pin_endpoint7_consume(operator1_endpoint7_consume),
    .stream_pin_endpoint7_drained(endpoint_i1_p7_c0_drained),
    .stream_pin_endpoint7_valid(endpoint_i1_p7_c0_valid),
    .stream_pin_endpoint7_ready(operator1_endpoint7_ready),
    .stream_pin_endpoint7_reserved(operator1_endpoint7_reserved),
    .stream_pin_endpoint7_quota(operator1_endpoint7_quota),
    .stream_pin_endpoint7_enqueue(operator1_endpoint7_enqueue),
    .stream_pin_endpoint7_release(operator1_endpoint7_release),
    .stream_pin_endpoint7_publication(operator1_endpoint7_publication),
    .stream_pin_endpoint7_offer_credit(endpoint_i1_p7_c0_offer_credit),
    .stream_pin_endpoint7_available_next(endpoint_i1_p7_c0_available_next),
    .stream_pin_endpoint7_reserved_next(operator1_endpoint7_reserved_next),
    .stream_pin_endpoint7_quota_next(operator1_endpoint7_quota_next),
    .stream_pin_endpoint7_field0(operator1_endpoint7_field0),
    .stream_pin_endpoint7_field1(operator1_endpoint7_field1),
    .stream_pin_endpoint7_field2(operator1_endpoint7_field2),
    .stream_pin_endpoint7_field3(operator1_endpoint7_field3),
    .stream_pin_endpoint7_field4(operator1_endpoint7_field4),
    .stream_pin_endpoint7_field5(operator1_endpoint7_field5),
    .stream_pin_endpoint7_field6(operator1_endpoint7_field6),
    .stream_pin_endpoint7_field7(operator1_endpoint7_field7),
    .stream_pin_endpoint7_field8(operator1_endpoint7_field8),
    .stream_pin_endpoint7_field9(operator1_endpoint7_field9),
    .stream_pin_endpoint7_field10(operator1_endpoint7_field10),
    .stream_pin_endpoint9_available(endpoint_i1_p9_c0_available),
    .stream_pin_endpoint9_handshake(endpoint_i1_p9_c0_handshake),
    .stream_pin_endpoint9_consume(operator1_endpoint9_consume),
    .stream_pin_endpoint9_drained(endpoint_i1_p9_c0_drained),
    .stream_pin_endpoint9_valid(endpoint_i1_p9_c0_valid),
    .stream_pin_endpoint9_ready(operator1_endpoint9_ready),
    .stream_pin_endpoint9_reserved(operator1_endpoint9_reserved),
    .stream_pin_endpoint9_quota(operator1_endpoint9_quota),
    .stream_pin_endpoint9_enqueue(operator1_endpoint9_enqueue),
    .stream_pin_endpoint9_release(operator1_endpoint9_release),
    .stream_pin_endpoint9_publication(operator1_endpoint9_publication),
    .stream_pin_endpoint9_offer_credit(endpoint_i1_p9_c0_offer_credit),
    .stream_pin_endpoint9_available_next(endpoint_i1_p9_c0_available_next),
    .stream_pin_endpoint9_reserved_next(operator1_endpoint9_reserved_next),
    .stream_pin_endpoint9_quota_next(operator1_endpoint9_quota_next),
    .stream_pin_endpoint9_field0(operator1_endpoint9_field0),
    .stream_pin_endpoint9_field1(operator1_endpoint9_field1),
    .stream_pin_endpoint9_field2(operator1_endpoint9_field2),
    .stream_pin_endpoint9_field3(operator1_endpoint9_field3),
    .stream_pin_endpoint9_field4(operator1_endpoint9_field4),
    .stream_pin_endpoint9_field5(operator1_endpoint9_field5),
    .stream_pin_endpoint9_field6(operator1_endpoint9_field6),
    .stream_pin_endpoint9_field7(operator1_endpoint9_field7),
    .stream_pin_endpoint9_field8(operator1_endpoint9_field8),
    .stream_pin_endpoint9_field9(operator1_endpoint9_field9)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f16_i2.siderix_observe = siderix_observe;
assign u_rr_f16_i2.siderix_clock = siderix_clock;
assign u_rr_f16_i2.siderix_transcript = siderix_transcript;
always_comb u_rr_f16_i2.siderix_process = {siderix_process, "/2"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f16_i2.siderix_stream_input = siderix_stream_ps_tx;
always_comb u_rr_f16_i2.siderix_stream_assignment = siderix_channel_origin("channel:23", siderix_process);
always_comb u_rr_f16_i2.siderix_stream_start0 = siderix_channel_origin("channel:24", siderix_process);
always_comb u_rr_f16_i2.siderix_stream_start1 = siderix_channel_origin("channel:25", siderix_process);
always_comb u_rr_f16_i2.siderix_stream_commands0 = siderix_channel_origin("channel:26", siderix_process);
always_comb u_rr_f16_i2.siderix_stream_commands1 = siderix_channel_origin("channel:27", siderix_process);
always_comb u_rr_f16_i2.siderix_stream_status0 = siderix_channel_origin("channel:28", siderix_process);
always_comb u_rr_f16_i2.siderix_stream_status1 = siderix_channel_origin("channel:29", siderix_process);
always_comb u_rr_f16_i2.siderix_stream_output0 = siderix_channel_origin("channel:30", siderix_process);
always_comb u_rr_f16_i2.siderix_stream_output1 = siderix_channel_origin("channel:31", siderix_process);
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
wire [31:0] operator2_endpoint0_field3;
wire [31:0] operator2_endpoint0_field4;
wire [31:0] operator2_endpoint0_field5;
wire [31:0] operator2_endpoint0_field6;
wire [31:0] operator2_endpoint0_field7;
wire [31:0] operator2_endpoint0_field8;
wire operator2_endpoint0_field9;
wire operator2_endpoint1_available;
wire operator2_endpoint1_handshake;
wire operator2_endpoint1_consume;
wire operator2_endpoint1_drained;
wire operator2_endpoint1_valid;
wire operator2_endpoint1_ready;
wire [31:0] operator2_endpoint1_field0;
wire operator2_endpoint2_available;
wire operator2_endpoint2_handshake;
wire operator2_endpoint2_consume;
wire operator2_endpoint2_drained;
wire operator2_endpoint2_valid;
wire operator2_endpoint2_ready;
wire [7:0] operator2_endpoint2_field0;
wire operator2_endpoint4_available;
wire operator2_endpoint4_handshake;
wire operator2_endpoint4_consume;
wire operator2_endpoint4_drained;
wire operator2_endpoint4_valid;
wire operator2_endpoint4_ready;
wire [31:0] operator2_endpoint4_field0;
wire operator2_endpoint6_consume;
wire operator2_endpoint6_ready;
wire operator2_endpoint6_reserved;
wire operator2_endpoint6_quota;
wire operator2_endpoint6_enqueue;
wire operator2_endpoint6_release;
wire operator2_endpoint6_publication;
wire operator2_endpoint6_reserved_next;
wire operator2_endpoint6_quota_next;
wire [31:0] operator2_endpoint6_field0;
wire [31:0] operator2_endpoint6_field1;
wire [31:0] operator2_endpoint6_field2;
wire [31:0] operator2_endpoint6_field3;
wire [31:0] operator2_endpoint6_field4;
wire [31:0] operator2_endpoint6_field5;
wire [31:0] operator2_endpoint6_field6;
wire [31:0] operator2_endpoint6_field7;
wire [31:0] operator2_endpoint6_field8;
wire [31:0] operator2_endpoint6_field9;
wire [31:0] operator2_endpoint6_field10;
wire operator2_endpoint8_consume;
wire operator2_endpoint8_ready;
wire operator2_endpoint8_reserved;
wire operator2_endpoint8_quota;
wire operator2_endpoint8_enqueue;
wire operator2_endpoint8_release;
wire operator2_endpoint8_publication;
wire operator2_endpoint8_reserved_next;
wire operator2_endpoint8_quota_next;
wire [31:0] operator2_endpoint8_field0;
wire [31:0] operator2_endpoint8_field1;
wire [31:0] operator2_endpoint8_field2;
wire [31:0] operator2_endpoint8_field3;
wire [31:0] operator2_endpoint8_field4;
wire [31:0] operator2_endpoint8_field5;
wire [31:0] operator2_endpoint8_field6;
wire [31:0] operator2_endpoint8_field7;
wire [31:0] operator2_endpoint8_field8;
wire operator2_endpoint8_field9;
wire operator2_endpoint3_available;
wire operator2_endpoint3_handshake;
wire operator2_endpoint3_consume;
wire operator2_endpoint3_drained;
wire operator2_endpoint3_valid;
wire operator2_endpoint3_ready;
wire [7:0] operator2_endpoint3_field0;
wire operator2_endpoint5_available;
wire operator2_endpoint5_handshake;
wire operator2_endpoint5_consume;
wire operator2_endpoint5_drained;
wire operator2_endpoint5_valid;
wire operator2_endpoint5_ready;
wire [31:0] operator2_endpoint5_field0;
wire operator2_endpoint7_consume;
wire operator2_endpoint7_ready;
wire operator2_endpoint7_reserved;
wire operator2_endpoint7_quota;
wire operator2_endpoint7_enqueue;
wire operator2_endpoint7_release;
wire operator2_endpoint7_publication;
wire operator2_endpoint7_reserved_next;
wire operator2_endpoint7_quota_next;
wire [31:0] operator2_endpoint7_field0;
wire [31:0] operator2_endpoint7_field1;
wire [31:0] operator2_endpoint7_field2;
wire [31:0] operator2_endpoint7_field3;
wire [31:0] operator2_endpoint7_field4;
wire [31:0] operator2_endpoint7_field5;
wire [31:0] operator2_endpoint7_field6;
wire [31:0] operator2_endpoint7_field7;
wire [31:0] operator2_endpoint7_field8;
wire [31:0] operator2_endpoint7_field9;
wire [31:0] operator2_endpoint7_field10;
wire operator2_endpoint9_consume;
wire operator2_endpoint9_ready;
wire operator2_endpoint9_reserved;
wire operator2_endpoint9_quota;
wire operator2_endpoint9_enqueue;
wire operator2_endpoint9_release;
wire operator2_endpoint9_publication;
wire operator2_endpoint9_reserved_next;
wire operator2_endpoint9_quota_next;
wire [31:0] operator2_endpoint9_field0;
wire [31:0] operator2_endpoint9_field1;
wire [31:0] operator2_endpoint9_field2;
wire [31:0] operator2_endpoint9_field3;
wire [31:0] operator2_endpoint9_field4;
wire [31:0] operator2_endpoint9_field5;
wire [31:0] operator2_endpoint9_field6;
wire [31:0] operator2_endpoint9_field7;
wire [31:0] operator2_endpoint9_field8;
wire operator2_endpoint9_field9;
siderix_kernel__siderix_operator_f16_d1000000017_service2_start u_rr_f16_i2 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service2_launch_q),
    .stream_pin_endpoint0_available(operator2_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator2_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator2_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator2_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator2_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator2_endpoint0_ready),
    .stream_pin_endpoint0_peer(stream_pin_endpoint0_peer),
    .stream_pin_endpoint0_field0(operator2_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator2_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator2_endpoint0_field2),
    .stream_pin_endpoint0_field3(operator2_endpoint0_field3),
    .stream_pin_endpoint0_field4(operator2_endpoint0_field4),
    .stream_pin_endpoint0_field5(operator2_endpoint0_field5),
    .stream_pin_endpoint0_field6(operator2_endpoint0_field6),
    .stream_pin_endpoint0_field7(operator2_endpoint0_field7),
    .stream_pin_endpoint0_field8(operator2_endpoint0_field8),
    .stream_pin_endpoint0_field9(operator2_endpoint0_field9),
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
    .stream_pin_endpoint1_available(operator2_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator2_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator2_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator2_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator2_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator2_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i5_p3_c0_valid),
    .stream_pin_endpoint1_field0(operator2_endpoint1_field0),
    .stream_pin_endpoint1_ingress0(endpoint_i5_p3_c0_field0),
    .stream_pin_endpoint2_available(operator2_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator2_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator2_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator2_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator2_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator2_endpoint2_ready),
    .stream_pin_endpoint2_peer(endpoint_i6_p12_c0_valid),
    .stream_pin_endpoint2_field0(operator2_endpoint2_field0),
    .stream_pin_endpoint2_ingress0(endpoint_i6_p12_c0_field0),
    .stream_pin_endpoint4_available(operator2_endpoint4_available),
    .stream_pin_endpoint4_handshake(operator2_endpoint4_handshake),
    .stream_pin_endpoint4_consume(operator2_endpoint4_consume),
    .stream_pin_endpoint4_drained(operator2_endpoint4_drained),
    .stream_pin_endpoint4_valid(operator2_endpoint4_valid),
    .stream_pin_endpoint4_ready(operator2_endpoint4_ready),
    .stream_pin_endpoint4_peer(endpoint_i5_p4_c0_valid),
    .stream_pin_endpoint4_field0(operator2_endpoint4_field0),
    .stream_pin_endpoint4_ingress0(endpoint_i5_p4_c0_field0),
    .stream_pin_endpoint6_available(endpoint_i2_p6_c0_available),
    .stream_pin_endpoint6_handshake(endpoint_i2_p6_c0_handshake),
    .stream_pin_endpoint6_consume(operator2_endpoint6_consume),
    .stream_pin_endpoint6_drained(endpoint_i2_p6_c0_drained),
    .stream_pin_endpoint6_valid(endpoint_i2_p6_c0_valid),
    .stream_pin_endpoint6_ready(operator2_endpoint6_ready),
    .stream_pin_endpoint6_reserved(operator2_endpoint6_reserved),
    .stream_pin_endpoint6_quota(operator2_endpoint6_quota),
    .stream_pin_endpoint6_enqueue(operator2_endpoint6_enqueue),
    .stream_pin_endpoint6_release(operator2_endpoint6_release),
    .stream_pin_endpoint6_publication(operator2_endpoint6_publication),
    .stream_pin_endpoint6_offer_credit(endpoint_i2_p6_c0_offer_credit),
    .stream_pin_endpoint6_available_next(endpoint_i2_p6_c0_available_next),
    .stream_pin_endpoint6_reserved_next(operator2_endpoint6_reserved_next),
    .stream_pin_endpoint6_quota_next(operator2_endpoint6_quota_next),
    .stream_pin_endpoint6_field0(operator2_endpoint6_field0),
    .stream_pin_endpoint6_field1(operator2_endpoint6_field1),
    .stream_pin_endpoint6_field2(operator2_endpoint6_field2),
    .stream_pin_endpoint6_field3(operator2_endpoint6_field3),
    .stream_pin_endpoint6_field4(operator2_endpoint6_field4),
    .stream_pin_endpoint6_field5(operator2_endpoint6_field5),
    .stream_pin_endpoint6_field6(operator2_endpoint6_field6),
    .stream_pin_endpoint6_field7(operator2_endpoint6_field7),
    .stream_pin_endpoint6_field8(operator2_endpoint6_field8),
    .stream_pin_endpoint6_field9(operator2_endpoint6_field9),
    .stream_pin_endpoint6_field10(operator2_endpoint6_field10),
    .stream_pin_endpoint8_available(endpoint_i2_p8_c0_available),
    .stream_pin_endpoint8_handshake(endpoint_i2_p8_c0_handshake),
    .stream_pin_endpoint8_consume(operator2_endpoint8_consume),
    .stream_pin_endpoint8_drained(endpoint_i2_p8_c0_drained),
    .stream_pin_endpoint8_valid(endpoint_i2_p8_c0_valid),
    .stream_pin_endpoint8_ready(operator2_endpoint8_ready),
    .stream_pin_endpoint8_reserved(operator2_endpoint8_reserved),
    .stream_pin_endpoint8_quota(operator2_endpoint8_quota),
    .stream_pin_endpoint8_enqueue(operator2_endpoint8_enqueue),
    .stream_pin_endpoint8_release(operator2_endpoint8_release),
    .stream_pin_endpoint8_publication(operator2_endpoint8_publication),
    .stream_pin_endpoint8_offer_credit(endpoint_i2_p8_c0_offer_credit),
    .stream_pin_endpoint8_available_next(endpoint_i2_p8_c0_available_next),
    .stream_pin_endpoint8_reserved_next(operator2_endpoint8_reserved_next),
    .stream_pin_endpoint8_quota_next(operator2_endpoint8_quota_next),
    .stream_pin_endpoint8_field0(operator2_endpoint8_field0),
    .stream_pin_endpoint8_field1(operator2_endpoint8_field1),
    .stream_pin_endpoint8_field2(operator2_endpoint8_field2),
    .stream_pin_endpoint8_field3(operator2_endpoint8_field3),
    .stream_pin_endpoint8_field4(operator2_endpoint8_field4),
    .stream_pin_endpoint8_field5(operator2_endpoint8_field5),
    .stream_pin_endpoint8_field6(operator2_endpoint8_field6),
    .stream_pin_endpoint8_field7(operator2_endpoint8_field7),
    .stream_pin_endpoint8_field8(operator2_endpoint8_field8),
    .stream_pin_endpoint8_field9(operator2_endpoint8_field9),
    .stream_pin_endpoint3_available(operator2_endpoint3_available),
    .stream_pin_endpoint3_handshake(operator2_endpoint3_handshake),
    .stream_pin_endpoint3_consume(operator2_endpoint3_consume),
    .stream_pin_endpoint3_drained(operator2_endpoint3_drained),
    .stream_pin_endpoint3_valid(operator2_endpoint3_valid),
    .stream_pin_endpoint3_ready(operator2_endpoint3_ready),
    .stream_pin_endpoint3_peer(endpoint_i6_p13_c0_valid),
    .stream_pin_endpoint3_field0(operator2_endpoint3_field0),
    .stream_pin_endpoint3_ingress0(endpoint_i6_p13_c0_field0),
    .stream_pin_endpoint5_available(operator2_endpoint5_available),
    .stream_pin_endpoint5_handshake(operator2_endpoint5_handshake),
    .stream_pin_endpoint5_consume(operator2_endpoint5_consume),
    .stream_pin_endpoint5_drained(operator2_endpoint5_drained),
    .stream_pin_endpoint5_valid(operator2_endpoint5_valid),
    .stream_pin_endpoint5_ready(operator2_endpoint5_ready),
    .stream_pin_endpoint5_peer(endpoint_i5_p5_c0_valid),
    .stream_pin_endpoint5_field0(operator2_endpoint5_field0),
    .stream_pin_endpoint5_ingress0(endpoint_i5_p5_c0_field0),
    .stream_pin_endpoint7_available(endpoint_i2_p7_c0_available),
    .stream_pin_endpoint7_handshake(endpoint_i2_p7_c0_handshake),
    .stream_pin_endpoint7_consume(operator2_endpoint7_consume),
    .stream_pin_endpoint7_drained(endpoint_i2_p7_c0_drained),
    .stream_pin_endpoint7_valid(endpoint_i2_p7_c0_valid),
    .stream_pin_endpoint7_ready(operator2_endpoint7_ready),
    .stream_pin_endpoint7_reserved(operator2_endpoint7_reserved),
    .stream_pin_endpoint7_quota(operator2_endpoint7_quota),
    .stream_pin_endpoint7_enqueue(operator2_endpoint7_enqueue),
    .stream_pin_endpoint7_release(operator2_endpoint7_release),
    .stream_pin_endpoint7_publication(operator2_endpoint7_publication),
    .stream_pin_endpoint7_offer_credit(endpoint_i2_p7_c0_offer_credit),
    .stream_pin_endpoint7_available_next(endpoint_i2_p7_c0_available_next),
    .stream_pin_endpoint7_reserved_next(operator2_endpoint7_reserved_next),
    .stream_pin_endpoint7_quota_next(operator2_endpoint7_quota_next),
    .stream_pin_endpoint7_field0(operator2_endpoint7_field0),
    .stream_pin_endpoint7_field1(operator2_endpoint7_field1),
    .stream_pin_endpoint7_field2(operator2_endpoint7_field2),
    .stream_pin_endpoint7_field3(operator2_endpoint7_field3),
    .stream_pin_endpoint7_field4(operator2_endpoint7_field4),
    .stream_pin_endpoint7_field5(operator2_endpoint7_field5),
    .stream_pin_endpoint7_field6(operator2_endpoint7_field6),
    .stream_pin_endpoint7_field7(operator2_endpoint7_field7),
    .stream_pin_endpoint7_field8(operator2_endpoint7_field8),
    .stream_pin_endpoint7_field9(operator2_endpoint7_field9),
    .stream_pin_endpoint7_field10(operator2_endpoint7_field10),
    .stream_pin_endpoint9_available(endpoint_i2_p9_c0_available),
    .stream_pin_endpoint9_handshake(endpoint_i2_p9_c0_handshake),
    .stream_pin_endpoint9_consume(operator2_endpoint9_consume),
    .stream_pin_endpoint9_drained(endpoint_i2_p9_c0_drained),
    .stream_pin_endpoint9_valid(endpoint_i2_p9_c0_valid),
    .stream_pin_endpoint9_ready(operator2_endpoint9_ready),
    .stream_pin_endpoint9_reserved(operator2_endpoint9_reserved),
    .stream_pin_endpoint9_quota(operator2_endpoint9_quota),
    .stream_pin_endpoint9_enqueue(operator2_endpoint9_enqueue),
    .stream_pin_endpoint9_release(operator2_endpoint9_release),
    .stream_pin_endpoint9_publication(operator2_endpoint9_publication),
    .stream_pin_endpoint9_offer_credit(endpoint_i2_p9_c0_offer_credit),
    .stream_pin_endpoint9_available_next(endpoint_i2_p9_c0_available_next),
    .stream_pin_endpoint9_reserved_next(operator2_endpoint9_reserved_next),
    .stream_pin_endpoint9_quota_next(operator2_endpoint9_quota_next),
    .stream_pin_endpoint9_field0(operator2_endpoint9_field0),
    .stream_pin_endpoint9_field1(operator2_endpoint9_field1),
    .stream_pin_endpoint9_field2(operator2_endpoint9_field2),
    .stream_pin_endpoint9_field3(operator2_endpoint9_field3),
    .stream_pin_endpoint9_field4(operator2_endpoint9_field4),
    .stream_pin_endpoint9_field5(operator2_endpoint9_field5),
    .stream_pin_endpoint9_field6(operator2_endpoint9_field6),
    .stream_pin_endpoint9_field7(operator2_endpoint9_field7),
    .stream_pin_endpoint9_field8(operator2_endpoint9_field8),
    .stream_pin_endpoint9_field9(operator2_endpoint9_field9)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f16_i3.siderix_observe = siderix_observe;
assign u_rr_f16_i3.siderix_clock = siderix_clock;
assign u_rr_f16_i3.siderix_transcript = siderix_transcript;
always_comb u_rr_f16_i3.siderix_process = {siderix_process, "/3"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f16_i3.siderix_stream_headers = siderix_stream_headers0;
always_comb u_rr_f16_i3.siderix_stream_requests = siderix_channel_origin("channel:0", siderix_process);
always_comb u_rr_f16_i3.siderix_stream_status0 = siderix_channel_origin("channel:6", siderix_process);
always_comb u_rr_f16_i3.siderix_stream_status1 = siderix_channel_origin("channel:7", siderix_process);
always_comb u_rr_f16_i3.siderix_stream_assignment = siderix_channel_origin("channel:1", siderix_process);
always_comb u_rr_f16_i3.siderix_stream_commands0 = siderix_channel_origin("channel:4", siderix_process);
always_comb u_rr_f16_i3.siderix_stream_commands1 = siderix_channel_origin("channel:5", siderix_process);
always_comb u_rr_f16_i3.siderix_stream_fences = siderix_channel_origin("channel:33", siderix_process);
always_comb u_rr_f16_i3.siderix_stream_notices = siderix_channel_origin("channel:10", siderix_process);
`endif
wire operator3_reset_ready;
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
wire operator3_endpoint1_available;
wire operator3_endpoint1_handshake;
wire operator3_endpoint1_consume;
wire operator3_endpoint1_drained;
wire operator3_endpoint1_valid;
wire operator3_endpoint1_ready;
wire [31:0] operator3_endpoint1_field0;
wire operator3_endpoint2_available;
wire operator3_endpoint2_handshake;
wire operator3_endpoint2_consume;
wire operator3_endpoint2_drained;
wire operator3_endpoint2_valid;
wire operator3_endpoint2_ready;
wire [31:0] operator3_endpoint2_field0;
wire [31:0] operator3_endpoint2_field1;
wire [31:0] operator3_endpoint2_field2;
wire [31:0] operator3_endpoint2_field3;
wire [31:0] operator3_endpoint2_field4;
wire [31:0] operator3_endpoint2_field5;
wire [31:0] operator3_endpoint2_field6;
wire [31:0] operator3_endpoint2_field7;
wire [31:0] operator3_endpoint2_field8;
wire [31:0] operator3_endpoint2_field9;
wire [31:0] operator3_endpoint2_field10;
wire operator3_endpoint3_available;
wire operator3_endpoint3_handshake;
wire operator3_endpoint3_consume;
wire operator3_endpoint3_drained;
wire operator3_endpoint3_valid;
wire operator3_endpoint3_ready;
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
wire [31:0] operator3_endpoint3_field10;
wire operator3_endpoint4_consume;
wire operator3_endpoint4_ready;
wire operator3_endpoint4_reserved;
wire operator3_endpoint4_quota;
wire operator3_endpoint4_enqueue;
wire operator3_endpoint4_release;
wire operator3_endpoint4_publication;
wire [31:0] operator3_endpoint4_field0;
wire operator3_endpoint5_consume;
wire operator3_endpoint5_ready;
wire operator3_endpoint5_reserved;
wire operator3_endpoint5_quota;
wire operator3_endpoint5_enqueue;
wire operator3_endpoint5_release;
wire operator3_endpoint5_publication;
wire [31:0] operator3_endpoint5_field0;
wire operator3_endpoint6_consume;
wire operator3_endpoint6_ready;
wire operator3_endpoint6_reserved;
wire [1:0] operator3_endpoint6_quota;
wire operator3_endpoint6_enqueue;
wire operator3_endpoint6_release;
wire operator3_endpoint6_publication;
wire [31:0] operator3_endpoint6_field0;
wire operator3_endpoint7_consume;
wire operator3_endpoint7_ready;
wire operator3_endpoint7_reserved;
wire operator3_endpoint7_quota;
wire operator3_endpoint7_enqueue;
wire operator3_endpoint7_release;
wire operator3_endpoint7_publication;
wire [7:0] operator3_endpoint7_field0;
wire operator3_endpoint8_consume;
wire operator3_endpoint8_ready;
wire operator3_endpoint8_reserved;
wire operator3_endpoint8_quota;
wire operator3_endpoint8_enqueue;
wire operator3_endpoint8_release;
wire operator3_endpoint8_publication;
wire [31:0] operator3_endpoint8_field0;
wire [31:0] operator3_endpoint8_field1;
wire [31:0] operator3_endpoint8_field2;
wire [31:0] operator3_endpoint8_field3;
wire [31:0] operator3_endpoint8_field4;
wire [31:0] operator3_endpoint8_field5;
wire [31:0] operator3_endpoint8_field6;
wire [31:0] operator3_endpoint8_field7;
wire [31:0] operator3_endpoint8_field8;
wire [31:0] operator3_endpoint8_field9;
wire [31:0] operator3_endpoint8_field10;
wire [31:0] operator3_endpoint8_field11;
wire [31:0] operator3_endpoint8_field12;
wire [31:0] operator3_endpoint8_field13;
wire [31:0] operator3_endpoint8_field14;
siderix_kernel__siderix_operator_f16_d1000000018_service3_start u_rr_f16_i3 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service3_launch_q),
    .control_pin_reset_ready(operator3_reset_ready),
    .stream_pin_endpoint0_available(operator3_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator3_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator3_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator3_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator3_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator3_endpoint0_ready),
    .stream_pin_endpoint0_peer(stream_pin_endpoint3_peer),
    .stream_pin_endpoint0_field0(operator3_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator3_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator3_endpoint0_field2),
    .stream_pin_endpoint0_field3(operator3_endpoint0_field3),
    .stream_pin_endpoint0_field4(operator3_endpoint0_field4),
    .stream_pin_endpoint0_field5(operator3_endpoint0_field5),
    .stream_pin_endpoint0_field6(operator3_endpoint0_field6),
    .stream_pin_endpoint0_field7(operator3_endpoint0_field7),
    .stream_pin_endpoint0_ingress0(stream_pin_endpoint3_ingress0),
    .stream_pin_endpoint0_ingress1(stream_pin_endpoint3_ingress1),
    .stream_pin_endpoint0_ingress2(stream_pin_endpoint3_ingress2),
    .stream_pin_endpoint0_ingress3(stream_pin_endpoint3_ingress3),
    .stream_pin_endpoint0_ingress4(stream_pin_endpoint3_ingress4),
    .stream_pin_endpoint0_ingress5(stream_pin_endpoint3_ingress5),
    .stream_pin_endpoint0_ingress6(stream_pin_endpoint3_ingress6),
    .stream_pin_endpoint0_ingress7(stream_pin_endpoint3_ingress7),
    .stream_pin_endpoint1_available(operator3_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator3_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator3_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator3_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator3_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator3_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i6_p5_c0_valid),
    .stream_pin_endpoint1_field0(operator3_endpoint1_field0),
    .stream_pin_endpoint1_ingress0(endpoint_i6_p5_c0_field0),
    .stream_pin_endpoint2_available(operator3_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator3_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator3_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator3_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator3_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator3_endpoint2_ready),
    .stream_pin_endpoint2_peer(endpoint_i0_p6_c0_valid),
    .stream_pin_endpoint2_field0(operator3_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator3_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator3_endpoint2_field2),
    .stream_pin_endpoint2_field3(operator3_endpoint2_field3),
    .stream_pin_endpoint2_field4(operator3_endpoint2_field4),
    .stream_pin_endpoint2_field5(operator3_endpoint2_field5),
    .stream_pin_endpoint2_field6(operator3_endpoint2_field6),
    .stream_pin_endpoint2_field7(operator3_endpoint2_field7),
    .stream_pin_endpoint2_field8(operator3_endpoint2_field8),
    .stream_pin_endpoint2_field9(operator3_endpoint2_field9),
    .stream_pin_endpoint2_field10(operator3_endpoint2_field10),
    .stream_pin_endpoint2_ingress0(endpoint_i0_p6_c0_field0),
    .stream_pin_endpoint2_ingress1(endpoint_i0_p6_c0_field1),
    .stream_pin_endpoint2_ingress2(endpoint_i0_p6_c0_field2),
    .stream_pin_endpoint2_ingress3(endpoint_i0_p6_c0_field3),
    .stream_pin_endpoint2_ingress4(endpoint_i0_p6_c0_field4),
    .stream_pin_endpoint2_ingress5(endpoint_i0_p6_c0_field5),
    .stream_pin_endpoint2_ingress6(endpoint_i0_p6_c0_field6),
    .stream_pin_endpoint2_ingress7(endpoint_i0_p6_c0_field7),
    .stream_pin_endpoint2_ingress8(endpoint_i0_p6_c0_field8),
    .stream_pin_endpoint2_ingress9(endpoint_i0_p6_c0_field9),
    .stream_pin_endpoint2_ingress10(endpoint_i0_p6_c0_field10),
    .stream_pin_endpoint3_available(operator3_endpoint3_available),
    .stream_pin_endpoint3_handshake(operator3_endpoint3_handshake),
    .stream_pin_endpoint3_consume(operator3_endpoint3_consume),
    .stream_pin_endpoint3_drained(operator3_endpoint3_drained),
    .stream_pin_endpoint3_valid(operator3_endpoint3_valid),
    .stream_pin_endpoint3_ready(operator3_endpoint3_ready),
    .stream_pin_endpoint3_peer(endpoint_i0_p7_c0_valid),
    .stream_pin_endpoint3_field0(operator3_endpoint3_field0),
    .stream_pin_endpoint3_field1(operator3_endpoint3_field1),
    .stream_pin_endpoint3_field2(operator3_endpoint3_field2),
    .stream_pin_endpoint3_field3(operator3_endpoint3_field3),
    .stream_pin_endpoint3_field4(operator3_endpoint3_field4),
    .stream_pin_endpoint3_field5(operator3_endpoint3_field5),
    .stream_pin_endpoint3_field6(operator3_endpoint3_field6),
    .stream_pin_endpoint3_field7(operator3_endpoint3_field7),
    .stream_pin_endpoint3_field8(operator3_endpoint3_field8),
    .stream_pin_endpoint3_field9(operator3_endpoint3_field9),
    .stream_pin_endpoint3_field10(operator3_endpoint3_field10),
    .stream_pin_endpoint3_ingress0(endpoint_i0_p7_c0_field0),
    .stream_pin_endpoint3_ingress1(endpoint_i0_p7_c0_field1),
    .stream_pin_endpoint3_ingress2(endpoint_i0_p7_c0_field2),
    .stream_pin_endpoint3_ingress3(endpoint_i0_p7_c0_field3),
    .stream_pin_endpoint3_ingress4(endpoint_i0_p7_c0_field4),
    .stream_pin_endpoint3_ingress5(endpoint_i0_p7_c0_field5),
    .stream_pin_endpoint3_ingress6(endpoint_i0_p7_c0_field6),
    .stream_pin_endpoint3_ingress7(endpoint_i0_p7_c0_field7),
    .stream_pin_endpoint3_ingress8(endpoint_i0_p7_c0_field8),
    .stream_pin_endpoint3_ingress9(endpoint_i0_p7_c0_field9),
    .stream_pin_endpoint3_ingress10(endpoint_i0_p7_c0_field10),
    .stream_pin_endpoint4_available(1'd1),
    .stream_pin_endpoint4_handshake(endpoint_i3_p4_c0_handshake),
    .stream_pin_endpoint4_consume(operator3_endpoint4_consume),
    .stream_pin_endpoint4_drained(1'd1),
    .stream_pin_endpoint4_valid(endpoint_i3_p4_c0_valid),
    .stream_pin_endpoint4_ready(operator3_endpoint4_ready),
    .stream_pin_endpoint4_reserved(operator3_endpoint4_reserved),
    .stream_pin_endpoint4_quota(operator3_endpoint4_quota),
    .stream_pin_endpoint4_enqueue(operator3_endpoint4_enqueue),
    .stream_pin_endpoint4_release(operator3_endpoint4_release),
    .stream_pin_endpoint4_publication(operator3_endpoint4_publication),
    .stream_pin_endpoint4_offer_credit(endpoint_i3_p4_c0_offer_credit),
    .stream_pin_endpoint4_field0(operator3_endpoint4_field0),
    .stream_pin_endpoint5_available(endpoint_i3_p5_c0_available),
    .stream_pin_endpoint5_handshake(endpoint_i3_p5_c0_handshake),
    .stream_pin_endpoint5_consume(operator3_endpoint5_consume),
    .stream_pin_endpoint5_drained(1'd1),
    .stream_pin_endpoint5_valid(endpoint_i3_p5_c0_valid),
    .stream_pin_endpoint5_ready(operator3_endpoint5_ready),
    .stream_pin_endpoint5_reserved(operator3_endpoint5_reserved),
    .stream_pin_endpoint5_quota(operator3_endpoint5_quota),
    .stream_pin_endpoint5_enqueue(operator3_endpoint5_enqueue),
    .stream_pin_endpoint5_release(operator3_endpoint5_release),
    .stream_pin_endpoint5_publication(operator3_endpoint5_publication),
    .stream_pin_endpoint5_field0(operator3_endpoint5_field0),
    .stream_pin_endpoint6_available(endpoint_i3_p6_c0_available),
    .stream_pin_endpoint6_handshake(endpoint_i3_p6_c0_handshake),
    .stream_pin_endpoint6_consume(operator3_endpoint6_consume),
    .stream_pin_endpoint6_drained(endpoint_i3_p6_c0_drained),
    .stream_pin_endpoint6_valid(endpoint_i3_p6_c0_valid),
    .stream_pin_endpoint6_ready(operator3_endpoint6_ready),
    .stream_pin_endpoint6_reserved(operator3_endpoint6_reserved),
    .stream_pin_endpoint6_quota(operator3_endpoint6_quota),
    .stream_pin_endpoint6_enqueue(operator3_endpoint6_enqueue),
    .stream_pin_endpoint6_release(operator3_endpoint6_release),
    .stream_pin_endpoint6_publication(operator3_endpoint6_publication),
    .stream_pin_endpoint6_offer_credit(endpoint_i3_p6_c0_offer_credit),
    .stream_pin_endpoint6_field0(operator3_endpoint6_field0),
    .stream_pin_endpoint7_available(endpoint_i3_p7_c0_available),
    .stream_pin_endpoint7_handshake(endpoint_i3_p7_c0_handshake),
    .stream_pin_endpoint7_consume(operator3_endpoint7_consume),
    .stream_pin_endpoint7_drained(1'd1),
    .stream_pin_endpoint7_valid(endpoint_i3_p7_c0_valid),
    .stream_pin_endpoint7_ready(operator3_endpoint7_ready),
    .stream_pin_endpoint7_reserved(operator3_endpoint7_reserved),
    .stream_pin_endpoint7_quota(operator3_endpoint7_quota),
    .stream_pin_endpoint7_enqueue(operator3_endpoint7_enqueue),
    .stream_pin_endpoint7_release(operator3_endpoint7_release),
    .stream_pin_endpoint7_publication(operator3_endpoint7_publication),
    .stream_pin_endpoint7_offer_credit(endpoint_i3_p7_c0_offer_credit),
    .stream_pin_endpoint7_field0(operator3_endpoint7_field0),
    .stream_pin_endpoint8_available(1'd1),
    .stream_pin_endpoint8_handshake(endpoint_i3_p8_c0_handshake),
    .stream_pin_endpoint8_consume(operator3_endpoint8_consume),
    .stream_pin_endpoint8_drained(1'd1),
    .stream_pin_endpoint8_valid(endpoint_i3_p8_c0_valid),
    .stream_pin_endpoint8_ready(operator3_endpoint8_ready),
    .stream_pin_endpoint8_reserved(operator3_endpoint8_reserved),
    .stream_pin_endpoint8_quota(operator3_endpoint8_quota),
    .stream_pin_endpoint8_enqueue(operator3_endpoint8_enqueue),
    .stream_pin_endpoint8_release(operator3_endpoint8_release),
    .stream_pin_endpoint8_publication(operator3_endpoint8_publication),
    .stream_pin_endpoint8_offer_credit(endpoint_i3_p8_c0_offer_credit),
    .stream_pin_endpoint8_field0(operator3_endpoint8_field0),
    .stream_pin_endpoint8_field1(operator3_endpoint8_field1),
    .stream_pin_endpoint8_field2(operator3_endpoint8_field2),
    .stream_pin_endpoint8_field3(operator3_endpoint8_field3),
    .stream_pin_endpoint8_field4(operator3_endpoint8_field4),
    .stream_pin_endpoint8_field5(operator3_endpoint8_field5),
    .stream_pin_endpoint8_field6(operator3_endpoint8_field6),
    .stream_pin_endpoint8_field7(operator3_endpoint8_field7),
    .stream_pin_endpoint8_field8(operator3_endpoint8_field8),
    .stream_pin_endpoint8_field9(operator3_endpoint8_field9),
    .stream_pin_endpoint8_field10(operator3_endpoint8_field10),
    .stream_pin_endpoint8_field11(operator3_endpoint8_field11),
    .stream_pin_endpoint8_field12(operator3_endpoint8_field12),
    .stream_pin_endpoint8_field13(operator3_endpoint8_field13),
    .stream_pin_endpoint8_field14(operator3_endpoint8_field14)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f16_i4.siderix_observe = siderix_observe;
assign u_rr_f16_i4.siderix_clock = siderix_clock;
assign u_rr_f16_i4.siderix_transcript = siderix_transcript;
always_comb u_rr_f16_i4.siderix_process = {siderix_process, "/4"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f16_i4.siderix_stream_headers = siderix_stream_headers1;
always_comb u_rr_f16_i4.siderix_stream_requests = siderix_channel_origin("channel:11", siderix_process);
always_comb u_rr_f16_i4.siderix_stream_status0 = siderix_channel_origin("channel:17", siderix_process);
always_comb u_rr_f16_i4.siderix_stream_status1 = siderix_channel_origin("channel:18", siderix_process);
always_comb u_rr_f16_i4.siderix_stream_assignment = siderix_channel_origin("channel:12", siderix_process);
always_comb u_rr_f16_i4.siderix_stream_commands0 = siderix_channel_origin("channel:15", siderix_process);
always_comb u_rr_f16_i4.siderix_stream_commands1 = siderix_channel_origin("channel:16", siderix_process);
always_comb u_rr_f16_i4.siderix_stream_fences = siderix_channel_origin("channel:34", siderix_process);
always_comb u_rr_f16_i4.siderix_stream_notices = siderix_channel_origin("channel:21", siderix_process);
`endif
wire operator4_endpoint0_available;
wire operator4_endpoint0_handshake;
wire operator4_endpoint0_consume;
wire operator4_endpoint0_drained;
wire operator4_endpoint0_valid;
wire operator4_endpoint0_ready;
wire [31:0] operator4_endpoint0_field0;
wire [31:0] operator4_endpoint0_field1;
wire [31:0] operator4_endpoint0_field2;
wire [31:0] operator4_endpoint0_field3;
wire [31:0] operator4_endpoint0_field4;
wire [31:0] operator4_endpoint0_field5;
wire [31:0] operator4_endpoint0_field6;
wire [31:0] operator4_endpoint0_field7;
wire operator4_endpoint1_available;
wire operator4_endpoint1_handshake;
wire operator4_endpoint1_consume;
wire operator4_endpoint1_drained;
wire operator4_endpoint1_valid;
wire operator4_endpoint1_ready;
wire [31:0] operator4_endpoint1_field0;
wire operator4_endpoint2_available;
wire operator4_endpoint2_handshake;
wire operator4_endpoint2_consume;
wire operator4_endpoint2_drained;
wire operator4_endpoint2_valid;
wire operator4_endpoint2_ready;
wire [31:0] operator4_endpoint2_field0;
wire [31:0] operator4_endpoint2_field1;
wire [31:0] operator4_endpoint2_field2;
wire [31:0] operator4_endpoint2_field3;
wire [31:0] operator4_endpoint2_field4;
wire [31:0] operator4_endpoint2_field5;
wire [31:0] operator4_endpoint2_field6;
wire [31:0] operator4_endpoint2_field7;
wire [31:0] operator4_endpoint2_field8;
wire [31:0] operator4_endpoint2_field9;
wire [31:0] operator4_endpoint2_field10;
wire operator4_endpoint3_available;
wire operator4_endpoint3_handshake;
wire operator4_endpoint3_consume;
wire operator4_endpoint3_drained;
wire operator4_endpoint3_valid;
wire operator4_endpoint3_ready;
wire [31:0] operator4_endpoint3_field0;
wire [31:0] operator4_endpoint3_field1;
wire [31:0] operator4_endpoint3_field2;
wire [31:0] operator4_endpoint3_field3;
wire [31:0] operator4_endpoint3_field4;
wire [31:0] operator4_endpoint3_field5;
wire [31:0] operator4_endpoint3_field6;
wire [31:0] operator4_endpoint3_field7;
wire [31:0] operator4_endpoint3_field8;
wire [31:0] operator4_endpoint3_field9;
wire [31:0] operator4_endpoint3_field10;
wire operator4_endpoint4_consume;
wire operator4_endpoint4_ready;
wire operator4_endpoint4_reserved;
wire operator4_endpoint4_quota;
wire operator4_endpoint4_enqueue;
wire operator4_endpoint4_release;
wire operator4_endpoint4_publication;
wire [31:0] operator4_endpoint4_field0;
wire operator4_endpoint5_consume;
wire operator4_endpoint5_ready;
wire operator4_endpoint5_reserved;
wire operator4_endpoint5_quota;
wire operator4_endpoint5_enqueue;
wire operator4_endpoint5_release;
wire operator4_endpoint5_publication;
wire [31:0] operator4_endpoint5_field0;
wire operator4_endpoint6_consume;
wire operator4_endpoint6_ready;
wire operator4_endpoint6_reserved;
wire [1:0] operator4_endpoint6_quota;
wire operator4_endpoint6_enqueue;
wire operator4_endpoint6_release;
wire operator4_endpoint6_publication;
wire [31:0] operator4_endpoint6_field0;
wire operator4_endpoint7_consume;
wire operator4_endpoint7_ready;
wire operator4_endpoint7_reserved;
wire operator4_endpoint7_quota;
wire operator4_endpoint7_enqueue;
wire operator4_endpoint7_release;
wire operator4_endpoint7_publication;
wire [7:0] operator4_endpoint7_field0;
wire operator4_endpoint8_consume;
wire operator4_endpoint8_ready;
wire operator4_endpoint8_reserved;
wire operator4_endpoint8_quota;
wire operator4_endpoint8_enqueue;
wire operator4_endpoint8_release;
wire operator4_endpoint8_publication;
wire [31:0] operator4_endpoint8_field0;
wire [31:0] operator4_endpoint8_field1;
wire [31:0] operator4_endpoint8_field2;
wire [31:0] operator4_endpoint8_field3;
wire [31:0] operator4_endpoint8_field4;
wire [31:0] operator4_endpoint8_field5;
wire [31:0] operator4_endpoint8_field6;
wire [31:0] operator4_endpoint8_field7;
wire [31:0] operator4_endpoint8_field8;
wire [31:0] operator4_endpoint8_field9;
wire [31:0] operator4_endpoint8_field10;
wire [31:0] operator4_endpoint8_field11;
wire [31:0] operator4_endpoint8_field12;
wire [31:0] operator4_endpoint8_field13;
wire [31:0] operator4_endpoint8_field14;
siderix_kernel__siderix_operator_f16_d1000000018_service4_start u_rr_f16_i4 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service4_launch_q),
    .stream_pin_endpoint0_available(operator4_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator4_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator4_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator4_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator4_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator4_endpoint0_ready),
    .stream_pin_endpoint0_peer(stream_pin_endpoint4_peer),
    .stream_pin_endpoint0_field0(operator4_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator4_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator4_endpoint0_field2),
    .stream_pin_endpoint0_field3(operator4_endpoint0_field3),
    .stream_pin_endpoint0_field4(operator4_endpoint0_field4),
    .stream_pin_endpoint0_field5(operator4_endpoint0_field5),
    .stream_pin_endpoint0_field6(operator4_endpoint0_field6),
    .stream_pin_endpoint0_field7(operator4_endpoint0_field7),
    .stream_pin_endpoint0_ingress0(stream_pin_endpoint4_ingress0),
    .stream_pin_endpoint0_ingress1(stream_pin_endpoint4_ingress1),
    .stream_pin_endpoint0_ingress2(stream_pin_endpoint4_ingress2),
    .stream_pin_endpoint0_ingress3(stream_pin_endpoint4_ingress3),
    .stream_pin_endpoint0_ingress4(stream_pin_endpoint4_ingress4),
    .stream_pin_endpoint0_ingress5(stream_pin_endpoint4_ingress5),
    .stream_pin_endpoint0_ingress6(stream_pin_endpoint4_ingress6),
    .stream_pin_endpoint0_ingress7(stream_pin_endpoint4_ingress7),
    .stream_pin_endpoint1_available(operator4_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator4_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator4_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator4_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator4_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator4_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i6_p6_c0_valid),
    .stream_pin_endpoint1_field0(operator4_endpoint1_field0),
    .stream_pin_endpoint1_ingress0(endpoint_i6_p6_c0_field0),
    .stream_pin_endpoint2_available(operator4_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator4_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator4_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator4_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator4_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator4_endpoint2_ready),
    .stream_pin_endpoint2_peer(endpoint_i1_p6_c0_valid),
    .stream_pin_endpoint2_field0(operator4_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator4_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator4_endpoint2_field2),
    .stream_pin_endpoint2_field3(operator4_endpoint2_field3),
    .stream_pin_endpoint2_field4(operator4_endpoint2_field4),
    .stream_pin_endpoint2_field5(operator4_endpoint2_field5),
    .stream_pin_endpoint2_field6(operator4_endpoint2_field6),
    .stream_pin_endpoint2_field7(operator4_endpoint2_field7),
    .stream_pin_endpoint2_field8(operator4_endpoint2_field8),
    .stream_pin_endpoint2_field9(operator4_endpoint2_field9),
    .stream_pin_endpoint2_field10(operator4_endpoint2_field10),
    .stream_pin_endpoint2_ingress0(endpoint_i1_p6_c0_field0),
    .stream_pin_endpoint2_ingress1(endpoint_i1_p6_c0_field1),
    .stream_pin_endpoint2_ingress2(endpoint_i1_p6_c0_field2),
    .stream_pin_endpoint2_ingress3(endpoint_i1_p6_c0_field3),
    .stream_pin_endpoint2_ingress4(endpoint_i1_p6_c0_field4),
    .stream_pin_endpoint2_ingress5(endpoint_i1_p6_c0_field5),
    .stream_pin_endpoint2_ingress6(endpoint_i1_p6_c0_field6),
    .stream_pin_endpoint2_ingress7(endpoint_i1_p6_c0_field7),
    .stream_pin_endpoint2_ingress8(endpoint_i1_p6_c0_field8),
    .stream_pin_endpoint2_ingress9(endpoint_i1_p6_c0_field9),
    .stream_pin_endpoint2_ingress10(endpoint_i1_p6_c0_field10),
    .stream_pin_endpoint3_available(operator4_endpoint3_available),
    .stream_pin_endpoint3_handshake(operator4_endpoint3_handshake),
    .stream_pin_endpoint3_consume(operator4_endpoint3_consume),
    .stream_pin_endpoint3_drained(operator4_endpoint3_drained),
    .stream_pin_endpoint3_valid(operator4_endpoint3_valid),
    .stream_pin_endpoint3_ready(operator4_endpoint3_ready),
    .stream_pin_endpoint3_peer(endpoint_i1_p7_c0_valid),
    .stream_pin_endpoint3_field0(operator4_endpoint3_field0),
    .stream_pin_endpoint3_field1(operator4_endpoint3_field1),
    .stream_pin_endpoint3_field2(operator4_endpoint3_field2),
    .stream_pin_endpoint3_field3(operator4_endpoint3_field3),
    .stream_pin_endpoint3_field4(operator4_endpoint3_field4),
    .stream_pin_endpoint3_field5(operator4_endpoint3_field5),
    .stream_pin_endpoint3_field6(operator4_endpoint3_field6),
    .stream_pin_endpoint3_field7(operator4_endpoint3_field7),
    .stream_pin_endpoint3_field8(operator4_endpoint3_field8),
    .stream_pin_endpoint3_field9(operator4_endpoint3_field9),
    .stream_pin_endpoint3_field10(operator4_endpoint3_field10),
    .stream_pin_endpoint3_ingress0(endpoint_i1_p7_c0_field0),
    .stream_pin_endpoint3_ingress1(endpoint_i1_p7_c0_field1),
    .stream_pin_endpoint3_ingress2(endpoint_i1_p7_c0_field2),
    .stream_pin_endpoint3_ingress3(endpoint_i1_p7_c0_field3),
    .stream_pin_endpoint3_ingress4(endpoint_i1_p7_c0_field4),
    .stream_pin_endpoint3_ingress5(endpoint_i1_p7_c0_field5),
    .stream_pin_endpoint3_ingress6(endpoint_i1_p7_c0_field6),
    .stream_pin_endpoint3_ingress7(endpoint_i1_p7_c0_field7),
    .stream_pin_endpoint3_ingress8(endpoint_i1_p7_c0_field8),
    .stream_pin_endpoint3_ingress9(endpoint_i1_p7_c0_field9),
    .stream_pin_endpoint3_ingress10(endpoint_i1_p7_c0_field10),
    .stream_pin_endpoint4_available(1'd1),
    .stream_pin_endpoint4_handshake(endpoint_i4_p4_c0_handshake),
    .stream_pin_endpoint4_consume(operator4_endpoint4_consume),
    .stream_pin_endpoint4_drained(1'd1),
    .stream_pin_endpoint4_valid(endpoint_i4_p4_c0_valid),
    .stream_pin_endpoint4_ready(operator4_endpoint4_ready),
    .stream_pin_endpoint4_reserved(operator4_endpoint4_reserved),
    .stream_pin_endpoint4_quota(operator4_endpoint4_quota),
    .stream_pin_endpoint4_enqueue(operator4_endpoint4_enqueue),
    .stream_pin_endpoint4_release(operator4_endpoint4_release),
    .stream_pin_endpoint4_publication(operator4_endpoint4_publication),
    .stream_pin_endpoint4_offer_credit(endpoint_i4_p4_c0_offer_credit),
    .stream_pin_endpoint4_field0(operator4_endpoint4_field0),
    .stream_pin_endpoint5_available(endpoint_i4_p5_c0_available),
    .stream_pin_endpoint5_handshake(endpoint_i4_p5_c0_handshake),
    .stream_pin_endpoint5_consume(operator4_endpoint5_consume),
    .stream_pin_endpoint5_drained(1'd1),
    .stream_pin_endpoint5_valid(endpoint_i4_p5_c0_valid),
    .stream_pin_endpoint5_ready(operator4_endpoint5_ready),
    .stream_pin_endpoint5_reserved(operator4_endpoint5_reserved),
    .stream_pin_endpoint5_quota(operator4_endpoint5_quota),
    .stream_pin_endpoint5_enqueue(operator4_endpoint5_enqueue),
    .stream_pin_endpoint5_release(operator4_endpoint5_release),
    .stream_pin_endpoint5_publication(operator4_endpoint5_publication),
    .stream_pin_endpoint5_field0(operator4_endpoint5_field0),
    .stream_pin_endpoint6_available(endpoint_i4_p6_c0_available),
    .stream_pin_endpoint6_handshake(endpoint_i4_p6_c0_handshake),
    .stream_pin_endpoint6_consume(operator4_endpoint6_consume),
    .stream_pin_endpoint6_drained(endpoint_i4_p6_c0_drained),
    .stream_pin_endpoint6_valid(endpoint_i4_p6_c0_valid),
    .stream_pin_endpoint6_ready(operator4_endpoint6_ready),
    .stream_pin_endpoint6_reserved(operator4_endpoint6_reserved),
    .stream_pin_endpoint6_quota(operator4_endpoint6_quota),
    .stream_pin_endpoint6_enqueue(operator4_endpoint6_enqueue),
    .stream_pin_endpoint6_release(operator4_endpoint6_release),
    .stream_pin_endpoint6_publication(operator4_endpoint6_publication),
    .stream_pin_endpoint6_offer_credit(endpoint_i4_p6_c0_offer_credit),
    .stream_pin_endpoint6_field0(operator4_endpoint6_field0),
    .stream_pin_endpoint7_available(endpoint_i4_p7_c0_available),
    .stream_pin_endpoint7_handshake(endpoint_i4_p7_c0_handshake),
    .stream_pin_endpoint7_consume(operator4_endpoint7_consume),
    .stream_pin_endpoint7_drained(1'd1),
    .stream_pin_endpoint7_valid(endpoint_i4_p7_c0_valid),
    .stream_pin_endpoint7_ready(operator4_endpoint7_ready),
    .stream_pin_endpoint7_reserved(operator4_endpoint7_reserved),
    .stream_pin_endpoint7_quota(operator4_endpoint7_quota),
    .stream_pin_endpoint7_enqueue(operator4_endpoint7_enqueue),
    .stream_pin_endpoint7_release(operator4_endpoint7_release),
    .stream_pin_endpoint7_publication(operator4_endpoint7_publication),
    .stream_pin_endpoint7_offer_credit(endpoint_i4_p7_c0_offer_credit),
    .stream_pin_endpoint7_field0(operator4_endpoint7_field0),
    .stream_pin_endpoint8_available(1'd1),
    .stream_pin_endpoint8_handshake(endpoint_i4_p8_c0_handshake),
    .stream_pin_endpoint8_consume(operator4_endpoint8_consume),
    .stream_pin_endpoint8_drained(1'd1),
    .stream_pin_endpoint8_valid(endpoint_i4_p8_c0_valid),
    .stream_pin_endpoint8_ready(operator4_endpoint8_ready),
    .stream_pin_endpoint8_reserved(operator4_endpoint8_reserved),
    .stream_pin_endpoint8_quota(operator4_endpoint8_quota),
    .stream_pin_endpoint8_enqueue(operator4_endpoint8_enqueue),
    .stream_pin_endpoint8_release(operator4_endpoint8_release),
    .stream_pin_endpoint8_publication(operator4_endpoint8_publication),
    .stream_pin_endpoint8_offer_credit(endpoint_i4_p8_c0_offer_credit),
    .stream_pin_endpoint8_field0(operator4_endpoint8_field0),
    .stream_pin_endpoint8_field1(operator4_endpoint8_field1),
    .stream_pin_endpoint8_field2(operator4_endpoint8_field2),
    .stream_pin_endpoint8_field3(operator4_endpoint8_field3),
    .stream_pin_endpoint8_field4(operator4_endpoint8_field4),
    .stream_pin_endpoint8_field5(operator4_endpoint8_field5),
    .stream_pin_endpoint8_field6(operator4_endpoint8_field6),
    .stream_pin_endpoint8_field7(operator4_endpoint8_field7),
    .stream_pin_endpoint8_field8(operator4_endpoint8_field8),
    .stream_pin_endpoint8_field9(operator4_endpoint8_field9),
    .stream_pin_endpoint8_field10(operator4_endpoint8_field10),
    .stream_pin_endpoint8_field11(operator4_endpoint8_field11),
    .stream_pin_endpoint8_field12(operator4_endpoint8_field12),
    .stream_pin_endpoint8_field13(operator4_endpoint8_field13),
    .stream_pin_endpoint8_field14(operator4_endpoint8_field14)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f16_i5.siderix_observe = siderix_observe;
assign u_rr_f16_i5.siderix_clock = siderix_clock;
assign u_rr_f16_i5.siderix_transcript = siderix_transcript;
always_comb u_rr_f16_i5.siderix_process = {siderix_process, "/5"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f16_i5.siderix_stream_requests = siderix_channel_origin("channel:22", siderix_process);
always_comb u_rr_f16_i5.siderix_stream_status0 = siderix_channel_origin("channel:28", siderix_process);
always_comb u_rr_f16_i5.siderix_stream_status1 = siderix_channel_origin("channel:29", siderix_process);
always_comb u_rr_f16_i5.siderix_stream_assignment = siderix_channel_origin("channel:23", siderix_process);
always_comb u_rr_f16_i5.siderix_stream_commands0 = siderix_channel_origin("channel:26", siderix_process);
always_comb u_rr_f16_i5.siderix_stream_commands1 = siderix_channel_origin("channel:27", siderix_process);
always_comb u_rr_f16_i5.siderix_stream_notices = siderix_channel_origin("channel:32", siderix_process);
`endif
wire operator5_endpoint0_available;
wire operator5_endpoint0_handshake;
wire operator5_endpoint0_consume;
wire operator5_endpoint0_drained;
wire operator5_endpoint0_valid;
wire operator5_endpoint0_ready;
wire [31:0] operator5_endpoint0_field0;
wire operator5_endpoint1_available;
wire operator5_endpoint1_handshake;
wire operator5_endpoint1_consume;
wire operator5_endpoint1_drained;
wire operator5_endpoint1_valid;
wire operator5_endpoint1_ready;
wire [31:0] operator5_endpoint1_field0;
wire [31:0] operator5_endpoint1_field1;
wire [31:0] operator5_endpoint1_field2;
wire [31:0] operator5_endpoint1_field3;
wire [31:0] operator5_endpoint1_field4;
wire [31:0] operator5_endpoint1_field5;
wire [31:0] operator5_endpoint1_field6;
wire [31:0] operator5_endpoint1_field7;
wire [31:0] operator5_endpoint1_field8;
wire [31:0] operator5_endpoint1_field9;
wire [31:0] operator5_endpoint1_field10;
wire operator5_endpoint2_available;
wire operator5_endpoint2_handshake;
wire operator5_endpoint2_consume;
wire operator5_endpoint2_drained;
wire operator5_endpoint2_valid;
wire operator5_endpoint2_ready;
wire [31:0] operator5_endpoint2_field0;
wire [31:0] operator5_endpoint2_field1;
wire [31:0] operator5_endpoint2_field2;
wire [31:0] operator5_endpoint2_field3;
wire [31:0] operator5_endpoint2_field4;
wire [31:0] operator5_endpoint2_field5;
wire [31:0] operator5_endpoint2_field6;
wire [31:0] operator5_endpoint2_field7;
wire [31:0] operator5_endpoint2_field8;
wire [31:0] operator5_endpoint2_field9;
wire [31:0] operator5_endpoint2_field10;
wire operator5_endpoint3_consume;
wire operator5_endpoint3_ready;
wire operator5_endpoint3_reserved;
wire operator5_endpoint3_quota;
wire operator5_endpoint3_enqueue;
wire operator5_endpoint3_release;
wire operator5_endpoint3_publication;
wire [31:0] operator5_endpoint3_field0;
wire operator5_endpoint4_consume;
wire operator5_endpoint4_ready;
wire operator5_endpoint4_reserved;
wire operator5_endpoint4_quota;
wire operator5_endpoint4_enqueue;
wire operator5_endpoint4_release;
wire operator5_endpoint4_publication;
wire [31:0] operator5_endpoint4_field0;
wire operator5_endpoint5_consume;
wire operator5_endpoint5_ready;
wire operator5_endpoint5_reserved;
wire [1:0] operator5_endpoint5_quota;
wire operator5_endpoint5_enqueue;
wire operator5_endpoint5_release;
wire operator5_endpoint5_publication;
wire [31:0] operator5_endpoint5_field0;
wire operator5_endpoint6_consume;
wire operator5_endpoint6_ready;
wire operator5_endpoint6_reserved;
wire operator5_endpoint6_quota;
wire operator5_endpoint6_enqueue;
wire operator5_endpoint6_release;
wire operator5_endpoint6_publication;
wire [31:0] operator5_endpoint6_field0;
wire [31:0] operator5_endpoint6_field1;
wire [31:0] operator5_endpoint6_field2;
wire [31:0] operator5_endpoint6_field3;
wire [31:0] operator5_endpoint6_field4;
wire [31:0] operator5_endpoint6_field5;
wire [31:0] operator5_endpoint6_field6;
wire [31:0] operator5_endpoint6_field7;
wire [31:0] operator5_endpoint6_field8;
wire [31:0] operator5_endpoint6_field9;
wire [31:0] operator5_endpoint6_field10;
wire [31:0] operator5_endpoint6_field11;
wire [31:0] operator5_endpoint6_field12;
wire [31:0] operator5_endpoint6_field13;
wire [31:0] operator5_endpoint6_field14;
siderix_kernel__siderix_operator_f16_d1000000019_service5_start u_rr_f16_i5 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service5_launch_q),
    .stream_pin_endpoint0_available(operator5_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator5_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator5_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator5_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator5_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator5_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i6_p7_c0_valid),
    .stream_pin_endpoint0_field0(operator5_endpoint0_field0),
    .stream_pin_endpoint0_ingress0(endpoint_i6_p7_c0_field0),
    .stream_pin_endpoint1_available(operator5_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator5_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator5_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator5_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator5_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator5_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i2_p6_c0_valid),
    .stream_pin_endpoint1_field0(operator5_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator5_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator5_endpoint1_field2),
    .stream_pin_endpoint1_field3(operator5_endpoint1_field3),
    .stream_pin_endpoint1_field4(operator5_endpoint1_field4),
    .stream_pin_endpoint1_field5(operator5_endpoint1_field5),
    .stream_pin_endpoint1_field6(operator5_endpoint1_field6),
    .stream_pin_endpoint1_field7(operator5_endpoint1_field7),
    .stream_pin_endpoint1_field8(operator5_endpoint1_field8),
    .stream_pin_endpoint1_field9(operator5_endpoint1_field9),
    .stream_pin_endpoint1_field10(operator5_endpoint1_field10),
    .stream_pin_endpoint1_ingress0(endpoint_i2_p6_c0_field0),
    .stream_pin_endpoint1_ingress1(endpoint_i2_p6_c0_field1),
    .stream_pin_endpoint1_ingress2(endpoint_i2_p6_c0_field2),
    .stream_pin_endpoint1_ingress3(endpoint_i2_p6_c0_field3),
    .stream_pin_endpoint1_ingress4(endpoint_i2_p6_c0_field4),
    .stream_pin_endpoint1_ingress5(endpoint_i2_p6_c0_field5),
    .stream_pin_endpoint1_ingress6(endpoint_i2_p6_c0_field6),
    .stream_pin_endpoint1_ingress7(endpoint_i2_p6_c0_field7),
    .stream_pin_endpoint1_ingress8(endpoint_i2_p6_c0_field8),
    .stream_pin_endpoint1_ingress9(endpoint_i2_p6_c0_field9),
    .stream_pin_endpoint1_ingress10(endpoint_i2_p6_c0_field10),
    .stream_pin_endpoint2_available(operator5_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator5_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator5_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator5_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator5_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator5_endpoint2_ready),
    .stream_pin_endpoint2_peer(endpoint_i2_p7_c0_valid),
    .stream_pin_endpoint2_field0(operator5_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator5_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator5_endpoint2_field2),
    .stream_pin_endpoint2_field3(operator5_endpoint2_field3),
    .stream_pin_endpoint2_field4(operator5_endpoint2_field4),
    .stream_pin_endpoint2_field5(operator5_endpoint2_field5),
    .stream_pin_endpoint2_field6(operator5_endpoint2_field6),
    .stream_pin_endpoint2_field7(operator5_endpoint2_field7),
    .stream_pin_endpoint2_field8(operator5_endpoint2_field8),
    .stream_pin_endpoint2_field9(operator5_endpoint2_field9),
    .stream_pin_endpoint2_field10(operator5_endpoint2_field10),
    .stream_pin_endpoint2_ingress0(endpoint_i2_p7_c0_field0),
    .stream_pin_endpoint2_ingress1(endpoint_i2_p7_c0_field1),
    .stream_pin_endpoint2_ingress2(endpoint_i2_p7_c0_field2),
    .stream_pin_endpoint2_ingress3(endpoint_i2_p7_c0_field3),
    .stream_pin_endpoint2_ingress4(endpoint_i2_p7_c0_field4),
    .stream_pin_endpoint2_ingress5(endpoint_i2_p7_c0_field5),
    .stream_pin_endpoint2_ingress6(endpoint_i2_p7_c0_field6),
    .stream_pin_endpoint2_ingress7(endpoint_i2_p7_c0_field7),
    .stream_pin_endpoint2_ingress8(endpoint_i2_p7_c0_field8),
    .stream_pin_endpoint2_ingress9(endpoint_i2_p7_c0_field9),
    .stream_pin_endpoint2_ingress10(endpoint_i2_p7_c0_field10),
    .stream_pin_endpoint3_available(1'd1),
    .stream_pin_endpoint3_handshake(endpoint_i5_p3_c0_handshake),
    .stream_pin_endpoint3_consume(operator5_endpoint3_consume),
    .stream_pin_endpoint3_drained(1'd1),
    .stream_pin_endpoint3_valid(endpoint_i5_p3_c0_valid),
    .stream_pin_endpoint3_ready(operator5_endpoint3_ready),
    .stream_pin_endpoint3_reserved(operator5_endpoint3_reserved),
    .stream_pin_endpoint3_quota(operator5_endpoint3_quota),
    .stream_pin_endpoint3_enqueue(operator5_endpoint3_enqueue),
    .stream_pin_endpoint3_release(operator5_endpoint3_release),
    .stream_pin_endpoint3_publication(operator5_endpoint3_publication),
    .stream_pin_endpoint3_offer_credit(endpoint_i5_p3_c0_offer_credit),
    .stream_pin_endpoint3_field0(operator5_endpoint3_field0),
    .stream_pin_endpoint4_available(endpoint_i5_p4_c0_available),
    .stream_pin_endpoint4_handshake(endpoint_i5_p4_c0_handshake),
    .stream_pin_endpoint4_consume(operator5_endpoint4_consume),
    .stream_pin_endpoint4_drained(1'd1),
    .stream_pin_endpoint4_valid(endpoint_i5_p4_c0_valid),
    .stream_pin_endpoint4_ready(operator5_endpoint4_ready),
    .stream_pin_endpoint4_reserved(operator5_endpoint4_reserved),
    .stream_pin_endpoint4_quota(operator5_endpoint4_quota),
    .stream_pin_endpoint4_enqueue(operator5_endpoint4_enqueue),
    .stream_pin_endpoint4_release(operator5_endpoint4_release),
    .stream_pin_endpoint4_publication(operator5_endpoint4_publication),
    .stream_pin_endpoint4_field0(operator5_endpoint4_field0),
    .stream_pin_endpoint5_available(endpoint_i5_p5_c0_available),
    .stream_pin_endpoint5_handshake(endpoint_i5_p5_c0_handshake),
    .stream_pin_endpoint5_consume(operator5_endpoint5_consume),
    .stream_pin_endpoint5_drained(endpoint_i5_p5_c0_drained),
    .stream_pin_endpoint5_valid(endpoint_i5_p5_c0_valid),
    .stream_pin_endpoint5_ready(operator5_endpoint5_ready),
    .stream_pin_endpoint5_reserved(operator5_endpoint5_reserved),
    .stream_pin_endpoint5_quota(operator5_endpoint5_quota),
    .stream_pin_endpoint5_enqueue(operator5_endpoint5_enqueue),
    .stream_pin_endpoint5_release(operator5_endpoint5_release),
    .stream_pin_endpoint5_publication(operator5_endpoint5_publication),
    .stream_pin_endpoint5_offer_credit(endpoint_i5_p5_c0_offer_credit),
    .stream_pin_endpoint5_field0(operator5_endpoint5_field0),
    .stream_pin_endpoint6_available(1'd1),
    .stream_pin_endpoint6_handshake(endpoint_i5_p6_c0_handshake),
    .stream_pin_endpoint6_consume(operator5_endpoint6_consume),
    .stream_pin_endpoint6_drained(1'd1),
    .stream_pin_endpoint6_valid(endpoint_i5_p6_c0_valid),
    .stream_pin_endpoint6_ready(operator5_endpoint6_ready),
    .stream_pin_endpoint6_reserved(operator5_endpoint6_reserved),
    .stream_pin_endpoint6_quota(operator5_endpoint6_quota),
    .stream_pin_endpoint6_enqueue(operator5_endpoint6_enqueue),
    .stream_pin_endpoint6_release(operator5_endpoint6_release),
    .stream_pin_endpoint6_publication(operator5_endpoint6_publication),
    .stream_pin_endpoint6_offer_credit(endpoint_i5_p6_c0_offer_credit),
    .stream_pin_endpoint6_field0(operator5_endpoint6_field0),
    .stream_pin_endpoint6_field1(operator5_endpoint6_field1),
    .stream_pin_endpoint6_field2(operator5_endpoint6_field2),
    .stream_pin_endpoint6_field3(operator5_endpoint6_field3),
    .stream_pin_endpoint6_field4(operator5_endpoint6_field4),
    .stream_pin_endpoint6_field5(operator5_endpoint6_field5),
    .stream_pin_endpoint6_field6(operator5_endpoint6_field6),
    .stream_pin_endpoint6_field7(operator5_endpoint6_field7),
    .stream_pin_endpoint6_field8(operator5_endpoint6_field8),
    .stream_pin_endpoint6_field9(operator5_endpoint6_field9),
    .stream_pin_endpoint6_field10(operator5_endpoint6_field10),
    .stream_pin_endpoint6_field11(operator5_endpoint6_field11),
    .stream_pin_endpoint6_field12(operator5_endpoint6_field12),
    .stream_pin_endpoint6_field13(operator5_endpoint6_field13),
    .stream_pin_endpoint6_field14(operator5_endpoint6_field14)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f16_i6.siderix_observe = siderix_observe;
assign u_rr_f16_i6.siderix_clock = siderix_clock;
assign u_rr_f16_i6.siderix_transcript = siderix_transcript;
always_comb u_rr_f16_i6.siderix_process = {siderix_process, "/6"};
always_comb u_rr_f16_i6.siderix_input_0 = siderix_input_0;
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f16_i6.siderix_stream_notices0 = siderix_channel_origin("channel:10", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_notices1 = siderix_channel_origin("channel:21", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_notices_ps = siderix_channel_origin("channel:32", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_fences0 = siderix_channel_origin("channel:33", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_fences1 = siderix_channel_origin("channel:34", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_commands0 = siderix_channel_origin("channel:0", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_commands1 = siderix_channel_origin("channel:11", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_commands_ps = siderix_channel_origin("channel:22", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_start00 = siderix_channel_origin("channel:2", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_start01 = siderix_channel_origin("channel:3", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_start10 = siderix_channel_origin("channel:13", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_start11 = siderix_channel_origin("channel:14", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_start_ps0 = siderix_channel_origin("channel:24", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_start_ps1 = siderix_channel_origin("channel:25", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_applied0 = siderix_stream_applied0;
always_comb u_rr_f16_i6.siderix_stream_applied1 = siderix_stream_applied1;
always_comb u_rr_f16_i6.siderix_stream_selected = siderix_channel_origin("channel:35", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_tail_waiting = siderix_channel_origin("channel:36", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_tail_granted = siderix_channel_origin("channel:37", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_committed = siderix_channel_origin("channel:38", siderix_process);
always_comb u_rr_f16_i6.siderix_stream_events = siderix_stream_events;
`endif
wire operator6_endpoint0_available;
wire operator6_endpoint0_handshake;
wire operator6_endpoint0_consume;
wire operator6_endpoint0_drained;
wire operator6_endpoint0_valid;
wire operator6_endpoint0_ready;
wire [31:0] operator6_endpoint0_field0;
wire [31:0] operator6_endpoint0_field1;
wire [31:0] operator6_endpoint0_field2;
wire [31:0] operator6_endpoint0_field3;
wire [31:0] operator6_endpoint0_field4;
wire [31:0] operator6_endpoint0_field5;
wire [31:0] operator6_endpoint0_field6;
wire [31:0] operator6_endpoint0_field7;
wire [31:0] operator6_endpoint0_field8;
wire [31:0] operator6_endpoint0_field9;
wire [31:0] operator6_endpoint0_field10;
wire [31:0] operator6_endpoint0_field11;
wire [31:0] operator6_endpoint0_field12;
wire [31:0] operator6_endpoint0_field13;
wire [31:0] operator6_endpoint0_field14;
wire operator6_endpoint1_available;
wire operator6_endpoint1_handshake;
wire operator6_endpoint1_consume;
wire operator6_endpoint1_drained;
wire operator6_endpoint1_valid;
wire operator6_endpoint1_ready;
wire [31:0] operator6_endpoint1_field0;
wire [31:0] operator6_endpoint1_field1;
wire [31:0] operator6_endpoint1_field2;
wire [31:0] operator6_endpoint1_field3;
wire [31:0] operator6_endpoint1_field4;
wire [31:0] operator6_endpoint1_field5;
wire [31:0] operator6_endpoint1_field6;
wire [31:0] operator6_endpoint1_field7;
wire [31:0] operator6_endpoint1_field8;
wire [31:0] operator6_endpoint1_field9;
wire [31:0] operator6_endpoint1_field10;
wire [31:0] operator6_endpoint1_field11;
wire [31:0] operator6_endpoint1_field12;
wire [31:0] operator6_endpoint1_field13;
wire [31:0] operator6_endpoint1_field14;
wire operator6_endpoint2_available;
wire operator6_endpoint2_handshake;
wire operator6_endpoint2_consume;
wire operator6_endpoint2_drained;
wire operator6_endpoint2_valid;
wire operator6_endpoint2_ready;
wire [31:0] operator6_endpoint2_field0;
wire [31:0] operator6_endpoint2_field1;
wire [31:0] operator6_endpoint2_field2;
wire [31:0] operator6_endpoint2_field3;
wire [31:0] operator6_endpoint2_field4;
wire [31:0] operator6_endpoint2_field5;
wire [31:0] operator6_endpoint2_field6;
wire [31:0] operator6_endpoint2_field7;
wire [31:0] operator6_endpoint2_field8;
wire [31:0] operator6_endpoint2_field9;
wire [31:0] operator6_endpoint2_field10;
wire [31:0] operator6_endpoint2_field11;
wire [31:0] operator6_endpoint2_field12;
wire [31:0] operator6_endpoint2_field13;
wire [31:0] operator6_endpoint2_field14;
wire operator6_endpoint3_available;
wire operator6_endpoint3_handshake;
wire operator6_endpoint3_consume;
wire operator6_endpoint3_drained;
wire operator6_endpoint3_valid;
wire operator6_endpoint3_ready;
wire [7:0] operator6_endpoint3_field0;
wire operator6_endpoint4_available;
wire operator6_endpoint4_handshake;
wire operator6_endpoint4_consume;
wire operator6_endpoint4_drained;
wire operator6_endpoint4_valid;
wire operator6_endpoint4_ready;
wire [7:0] operator6_endpoint4_field0;
wire operator6_endpoint17_available;
wire operator6_endpoint17_handshake;
wire operator6_endpoint17_consume;
wire operator6_endpoint17_drained;
wire operator6_endpoint17_valid;
wire operator6_endpoint17_ready;
wire [7:0] operator6_endpoint17_field0;
wire operator6_endpoint19_available;
wire operator6_endpoint19_handshake;
wire operator6_endpoint19_consume;
wire operator6_endpoint19_drained;
wire operator6_endpoint19_valid;
wire operator6_endpoint19_ready;
wire [7:0] operator6_endpoint19_field0;
wire operator6_endpoint5_consume;
wire operator6_endpoint5_ready;
wire operator6_endpoint5_reserved;
wire operator6_endpoint5_quota;
wire operator6_endpoint5_enqueue;
wire operator6_endpoint5_release;
wire operator6_endpoint5_publication;
wire [31:0] operator6_endpoint5_field0;
wire operator6_endpoint6_consume;
wire operator6_endpoint6_ready;
wire operator6_endpoint6_reserved;
wire operator6_endpoint6_quota;
wire operator6_endpoint6_enqueue;
wire operator6_endpoint6_release;
wire operator6_endpoint6_publication;
wire [31:0] operator6_endpoint6_field0;
wire operator6_endpoint7_consume;
wire operator6_endpoint7_ready;
wire operator6_endpoint7_reserved;
wire operator6_endpoint7_quota;
wire operator6_endpoint7_enqueue;
wire operator6_endpoint7_release;
wire operator6_endpoint7_publication;
wire [31:0] operator6_endpoint7_field0;
wire operator6_endpoint8_consume;
wire operator6_endpoint8_ready;
wire operator6_endpoint8_reserved;
wire operator6_endpoint8_quota;
wire operator6_endpoint8_enqueue;
wire operator6_endpoint8_release;
wire operator6_endpoint8_publication;
wire [7:0] operator6_endpoint8_field0;
wire operator6_endpoint9_consume;
wire operator6_endpoint9_ready;
wire operator6_endpoint9_reserved;
wire operator6_endpoint9_quota;
wire operator6_endpoint9_enqueue;
wire operator6_endpoint9_release;
wire operator6_endpoint9_publication;
wire [7:0] operator6_endpoint9_field0;
wire operator6_endpoint10_consume;
wire operator6_endpoint10_ready;
wire operator6_endpoint10_reserved;
wire operator6_endpoint10_quota;
wire operator6_endpoint10_enqueue;
wire operator6_endpoint10_release;
wire operator6_endpoint10_publication;
wire [7:0] operator6_endpoint10_field0;
wire operator6_endpoint11_consume;
wire operator6_endpoint11_ready;
wire operator6_endpoint11_reserved;
wire operator6_endpoint11_quota;
wire operator6_endpoint11_enqueue;
wire operator6_endpoint11_release;
wire operator6_endpoint11_publication;
wire [7:0] operator6_endpoint11_field0;
wire operator6_endpoint12_consume;
wire operator6_endpoint12_ready;
wire operator6_endpoint12_reserved;
wire operator6_endpoint12_quota;
wire operator6_endpoint12_enqueue;
wire operator6_endpoint12_release;
wire operator6_endpoint12_publication;
wire [7:0] operator6_endpoint12_field0;
wire operator6_endpoint13_consume;
wire operator6_endpoint13_ready;
wire operator6_endpoint13_reserved;
wire operator6_endpoint13_quota;
wire operator6_endpoint13_enqueue;
wire operator6_endpoint13_release;
wire operator6_endpoint13_publication;
wire [7:0] operator6_endpoint13_field0;
wire operator6_endpoint14_consume;
wire operator6_endpoint14_ready;
wire operator6_endpoint14_reserved;
wire operator6_endpoint14_quota;
wire operator6_endpoint14_enqueue;
wire operator6_endpoint14_release;
wire operator6_endpoint14_publication;
wire [7:0] operator6_endpoint14_field0;
wire operator6_endpoint15_consume;
wire operator6_endpoint15_ready;
wire operator6_endpoint15_reserved;
wire operator6_endpoint15_quota;
wire operator6_endpoint15_enqueue;
wire operator6_endpoint15_release;
wire operator6_endpoint15_publication;
wire [7:0] operator6_endpoint15_field0;
wire operator6_endpoint16_consume;
wire operator6_endpoint16_ready;
wire operator6_endpoint16_reserved;
wire operator6_endpoint16_quota;
wire operator6_endpoint16_enqueue;
wire operator6_endpoint16_release;
wire operator6_endpoint16_publication;
wire [31:0] operator6_endpoint16_field0;
wire [31:0] operator6_endpoint16_field1;
wire [31:0] operator6_endpoint16_field2;
wire [31:0] operator6_endpoint16_field3;
wire [31:0] operator6_endpoint16_field4;
wire [31:0] operator6_endpoint16_field5;
wire [31:0] operator6_endpoint16_field6;
wire [31:0] operator6_endpoint16_field7;
wire [31:0] operator6_endpoint16_field8;
wire [31:0] operator6_endpoint16_field9;
wire [31:0] operator6_endpoint16_field10;
wire [31:0] operator6_endpoint16_field11;
wire operator6_endpoint18_consume;
wire operator6_endpoint18_ready;
wire operator6_endpoint18_reserved;
wire operator6_endpoint18_quota;
wire operator6_endpoint18_enqueue;
wire operator6_endpoint18_release;
wire operator6_endpoint18_publication;
wire [7:0] operator6_endpoint18_field0;
wire operator6_endpoint20_consume;
wire operator6_endpoint20_ready;
wire operator6_endpoint20_reserved;
wire operator6_endpoint20_quota;
wire operator6_endpoint20_enqueue;
wire operator6_endpoint20_release;
wire operator6_endpoint20_publication;
wire [7:0] operator6_endpoint20_field0;
siderix_kernel__siderix_operator_f16_d1000000020_service6_start u_rr_f16_i6 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service6_launch_q),
    .in_param_0(in_param_0),
    .stream_pin_endpoint0_available(operator6_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator6_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator6_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator6_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator6_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator6_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i3_p8_c0_valid),
    .stream_pin_endpoint0_field0(operator6_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator6_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator6_endpoint0_field2),
    .stream_pin_endpoint0_field3(operator6_endpoint0_field3),
    .stream_pin_endpoint0_field4(operator6_endpoint0_field4),
    .stream_pin_endpoint0_field5(operator6_endpoint0_field5),
    .stream_pin_endpoint0_field6(operator6_endpoint0_field6),
    .stream_pin_endpoint0_field7(operator6_endpoint0_field7),
    .stream_pin_endpoint0_field8(operator6_endpoint0_field8),
    .stream_pin_endpoint0_field9(operator6_endpoint0_field9),
    .stream_pin_endpoint0_field10(operator6_endpoint0_field10),
    .stream_pin_endpoint0_field11(operator6_endpoint0_field11),
    .stream_pin_endpoint0_field12(operator6_endpoint0_field12),
    .stream_pin_endpoint0_field13(operator6_endpoint0_field13),
    .stream_pin_endpoint0_field14(operator6_endpoint0_field14),
    .stream_pin_endpoint0_ingress0(endpoint_i3_p8_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i3_p8_c0_field1),
    .stream_pin_endpoint0_ingress2(endpoint_i3_p8_c0_field2),
    .stream_pin_endpoint0_ingress3(endpoint_i3_p8_c0_field3),
    .stream_pin_endpoint0_ingress4(endpoint_i3_p8_c0_field4),
    .stream_pin_endpoint0_ingress5(endpoint_i3_p8_c0_field5),
    .stream_pin_endpoint0_ingress6(endpoint_i3_p8_c0_field6),
    .stream_pin_endpoint0_ingress7(endpoint_i3_p8_c0_field7),
    .stream_pin_endpoint0_ingress8(endpoint_i3_p8_c0_field8),
    .stream_pin_endpoint0_ingress9(endpoint_i3_p8_c0_field9),
    .stream_pin_endpoint0_ingress10(endpoint_i3_p8_c0_field10),
    .stream_pin_endpoint0_ingress11(endpoint_i3_p8_c0_field11),
    .stream_pin_endpoint0_ingress12(endpoint_i3_p8_c0_field12),
    .stream_pin_endpoint0_ingress13(endpoint_i3_p8_c0_field13),
    .stream_pin_endpoint0_ingress14(endpoint_i3_p8_c0_field14),
    .stream_pin_endpoint1_available(operator6_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator6_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator6_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator6_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator6_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator6_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i4_p8_c0_valid),
    .stream_pin_endpoint1_field0(operator6_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator6_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator6_endpoint1_field2),
    .stream_pin_endpoint1_field3(operator6_endpoint1_field3),
    .stream_pin_endpoint1_field4(operator6_endpoint1_field4),
    .stream_pin_endpoint1_field5(operator6_endpoint1_field5),
    .stream_pin_endpoint1_field6(operator6_endpoint1_field6),
    .stream_pin_endpoint1_field7(operator6_endpoint1_field7),
    .stream_pin_endpoint1_field8(operator6_endpoint1_field8),
    .stream_pin_endpoint1_field9(operator6_endpoint1_field9),
    .stream_pin_endpoint1_field10(operator6_endpoint1_field10),
    .stream_pin_endpoint1_field11(operator6_endpoint1_field11),
    .stream_pin_endpoint1_field12(operator6_endpoint1_field12),
    .stream_pin_endpoint1_field13(operator6_endpoint1_field13),
    .stream_pin_endpoint1_field14(operator6_endpoint1_field14),
    .stream_pin_endpoint1_ingress0(endpoint_i4_p8_c0_field0),
    .stream_pin_endpoint1_ingress1(endpoint_i4_p8_c0_field1),
    .stream_pin_endpoint1_ingress2(endpoint_i4_p8_c0_field2),
    .stream_pin_endpoint1_ingress3(endpoint_i4_p8_c0_field3),
    .stream_pin_endpoint1_ingress4(endpoint_i4_p8_c0_field4),
    .stream_pin_endpoint1_ingress5(endpoint_i4_p8_c0_field5),
    .stream_pin_endpoint1_ingress6(endpoint_i4_p8_c0_field6),
    .stream_pin_endpoint1_ingress7(endpoint_i4_p8_c0_field7),
    .stream_pin_endpoint1_ingress8(endpoint_i4_p8_c0_field8),
    .stream_pin_endpoint1_ingress9(endpoint_i4_p8_c0_field9),
    .stream_pin_endpoint1_ingress10(endpoint_i4_p8_c0_field10),
    .stream_pin_endpoint1_ingress11(endpoint_i4_p8_c0_field11),
    .stream_pin_endpoint1_ingress12(endpoint_i4_p8_c0_field12),
    .stream_pin_endpoint1_ingress13(endpoint_i4_p8_c0_field13),
    .stream_pin_endpoint1_ingress14(endpoint_i4_p8_c0_field14),
    .stream_pin_endpoint2_available(operator6_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator6_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator6_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator6_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator6_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator6_endpoint2_ready),
    .stream_pin_endpoint2_peer(endpoint_i5_p6_c0_valid),
    .stream_pin_endpoint2_field0(operator6_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator6_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator6_endpoint2_field2),
    .stream_pin_endpoint2_field3(operator6_endpoint2_field3),
    .stream_pin_endpoint2_field4(operator6_endpoint2_field4),
    .stream_pin_endpoint2_field5(operator6_endpoint2_field5),
    .stream_pin_endpoint2_field6(operator6_endpoint2_field6),
    .stream_pin_endpoint2_field7(operator6_endpoint2_field7),
    .stream_pin_endpoint2_field8(operator6_endpoint2_field8),
    .stream_pin_endpoint2_field9(operator6_endpoint2_field9),
    .stream_pin_endpoint2_field10(operator6_endpoint2_field10),
    .stream_pin_endpoint2_field11(operator6_endpoint2_field11),
    .stream_pin_endpoint2_field12(operator6_endpoint2_field12),
    .stream_pin_endpoint2_field13(operator6_endpoint2_field13),
    .stream_pin_endpoint2_field14(operator6_endpoint2_field14),
    .stream_pin_endpoint2_ingress0(endpoint_i5_p6_c0_field0),
    .stream_pin_endpoint2_ingress1(endpoint_i5_p6_c0_field1),
    .stream_pin_endpoint2_ingress2(endpoint_i5_p6_c0_field2),
    .stream_pin_endpoint2_ingress3(endpoint_i5_p6_c0_field3),
    .stream_pin_endpoint2_ingress4(endpoint_i5_p6_c0_field4),
    .stream_pin_endpoint2_ingress5(endpoint_i5_p6_c0_field5),
    .stream_pin_endpoint2_ingress6(endpoint_i5_p6_c0_field6),
    .stream_pin_endpoint2_ingress7(endpoint_i5_p6_c0_field7),
    .stream_pin_endpoint2_ingress8(endpoint_i5_p6_c0_field8),
    .stream_pin_endpoint2_ingress9(endpoint_i5_p6_c0_field9),
    .stream_pin_endpoint2_ingress10(endpoint_i5_p6_c0_field10),
    .stream_pin_endpoint2_ingress11(endpoint_i5_p6_c0_field11),
    .stream_pin_endpoint2_ingress12(endpoint_i5_p6_c0_field12),
    .stream_pin_endpoint2_ingress13(endpoint_i5_p6_c0_field13),
    .stream_pin_endpoint2_ingress14(endpoint_i5_p6_c0_field14),
    .stream_pin_endpoint3_available(operator6_endpoint3_available),
    .stream_pin_endpoint3_handshake(operator6_endpoint3_handshake),
    .stream_pin_endpoint3_consume(operator6_endpoint3_consume),
    .stream_pin_endpoint3_drained(operator6_endpoint3_drained),
    .stream_pin_endpoint3_valid(operator6_endpoint3_valid),
    .stream_pin_endpoint3_ready(operator6_endpoint3_ready),
    .stream_pin_endpoint3_peer(endpoint_i3_p7_c0_valid),
    .stream_pin_endpoint3_field0(operator6_endpoint3_field0),
    .stream_pin_endpoint3_ingress0(endpoint_i3_p7_c0_field0),
    .stream_pin_endpoint4_available(operator6_endpoint4_available),
    .stream_pin_endpoint4_handshake(operator6_endpoint4_handshake),
    .stream_pin_endpoint4_consume(operator6_endpoint4_consume),
    .stream_pin_endpoint4_drained(operator6_endpoint4_drained),
    .stream_pin_endpoint4_valid(operator6_endpoint4_valid),
    .stream_pin_endpoint4_ready(operator6_endpoint4_ready),
    .stream_pin_endpoint4_peer(endpoint_i4_p7_c0_valid),
    .stream_pin_endpoint4_field0(operator6_endpoint4_field0),
    .stream_pin_endpoint4_ingress0(endpoint_i4_p7_c0_field0),
    .stream_pin_endpoint17_available(operator6_endpoint17_available),
    .stream_pin_endpoint17_handshake(operator6_endpoint17_handshake),
    .stream_pin_endpoint17_consume(operator6_endpoint17_consume),
    .stream_pin_endpoint17_drained(operator6_endpoint17_drained),
    .stream_pin_endpoint17_valid(operator6_endpoint17_valid),
    .stream_pin_endpoint17_ready(operator6_endpoint17_ready),
    .stream_pin_endpoint17_peer(endpoint_i7_p7_c0_occupancy),
    .stream_pin_endpoint17_field0(operator6_endpoint17_field0),
    .stream_pin_endpoint17_ingress0(endpoint_i7_p7_c0_field0),
    .stream_pin_endpoint19_available(operator6_endpoint19_available),
    .stream_pin_endpoint19_handshake(operator6_endpoint19_handshake),
    .stream_pin_endpoint19_consume(operator6_endpoint19_consume),
    .stream_pin_endpoint19_drained(operator6_endpoint19_drained),
    .stream_pin_endpoint19_valid(operator6_endpoint19_valid),
    .stream_pin_endpoint19_ready(operator6_endpoint19_ready),
    .stream_pin_endpoint19_peer(endpoint_i8_p2_c0_occupancy),
    .stream_pin_endpoint19_field0(operator6_endpoint19_field0),
    .stream_pin_endpoint19_ingress0(endpoint_i8_p2_c0_field0),
    .stream_pin_endpoint5_available(endpoint_i6_p5_c0_available),
    .stream_pin_endpoint5_handshake(endpoint_i6_p5_c0_handshake),
    .stream_pin_endpoint5_consume(operator6_endpoint5_consume),
    .stream_pin_endpoint5_drained(1'd1),
    .stream_pin_endpoint5_valid(endpoint_i6_p5_c0_valid),
    .stream_pin_endpoint5_ready(operator6_endpoint5_ready),
    .stream_pin_endpoint5_reserved(operator6_endpoint5_reserved),
    .stream_pin_endpoint5_quota(operator6_endpoint5_quota),
    .stream_pin_endpoint5_enqueue(operator6_endpoint5_enqueue),
    .stream_pin_endpoint5_release(operator6_endpoint5_release),
    .stream_pin_endpoint5_publication(operator6_endpoint5_publication),
    .stream_pin_endpoint5_offer_credit(endpoint_i6_p5_c0_offer_credit),
    .stream_pin_endpoint5_field0(operator6_endpoint5_field0),
    .stream_pin_endpoint6_available(endpoint_i6_p6_c0_available),
    .stream_pin_endpoint6_handshake(endpoint_i6_p6_c0_handshake),
    .stream_pin_endpoint6_consume(operator6_endpoint6_consume),
    .stream_pin_endpoint6_drained(1'd1),
    .stream_pin_endpoint6_valid(endpoint_i6_p6_c0_valid),
    .stream_pin_endpoint6_ready(operator6_endpoint6_ready),
    .stream_pin_endpoint6_reserved(operator6_endpoint6_reserved),
    .stream_pin_endpoint6_quota(operator6_endpoint6_quota),
    .stream_pin_endpoint6_enqueue(operator6_endpoint6_enqueue),
    .stream_pin_endpoint6_release(operator6_endpoint6_release),
    .stream_pin_endpoint6_publication(operator6_endpoint6_publication),
    .stream_pin_endpoint6_offer_credit(endpoint_i6_p6_c0_offer_credit),
    .stream_pin_endpoint6_field0(operator6_endpoint6_field0),
    .stream_pin_endpoint7_available(endpoint_i6_p7_c0_available),
    .stream_pin_endpoint7_handshake(endpoint_i6_p7_c0_handshake),
    .stream_pin_endpoint7_consume(operator6_endpoint7_consume),
    .stream_pin_endpoint7_drained(1'd1),
    .stream_pin_endpoint7_valid(endpoint_i6_p7_c0_valid),
    .stream_pin_endpoint7_ready(operator6_endpoint7_ready),
    .stream_pin_endpoint7_reserved(operator6_endpoint7_reserved),
    .stream_pin_endpoint7_quota(operator6_endpoint7_quota),
    .stream_pin_endpoint7_enqueue(operator6_endpoint7_enqueue),
    .stream_pin_endpoint7_release(operator6_endpoint7_release),
    .stream_pin_endpoint7_publication(operator6_endpoint7_publication),
    .stream_pin_endpoint7_offer_credit(endpoint_i6_p7_c0_offer_credit),
    .stream_pin_endpoint7_field0(operator6_endpoint7_field0),
    .stream_pin_endpoint8_available(endpoint_i6_p8_c0_available),
    .stream_pin_endpoint8_handshake(endpoint_i6_p8_c0_handshake),
    .stream_pin_endpoint8_consume(operator6_endpoint8_consume),
    .stream_pin_endpoint8_drained(1'd1),
    .stream_pin_endpoint8_valid(endpoint_i6_p8_c0_valid),
    .stream_pin_endpoint8_ready(operator6_endpoint8_ready),
    .stream_pin_endpoint8_reserved(operator6_endpoint8_reserved),
    .stream_pin_endpoint8_quota(operator6_endpoint8_quota),
    .stream_pin_endpoint8_enqueue(operator6_endpoint8_enqueue),
    .stream_pin_endpoint8_release(operator6_endpoint8_release),
    .stream_pin_endpoint8_publication(operator6_endpoint8_publication),
    .stream_pin_endpoint8_offer_credit(endpoint_i6_p8_c0_offer_credit),
    .stream_pin_endpoint8_field0(operator6_endpoint8_field0),
    .stream_pin_endpoint9_available(endpoint_i6_p9_c0_available),
    .stream_pin_endpoint9_handshake(endpoint_i6_p9_c0_handshake),
    .stream_pin_endpoint9_consume(operator6_endpoint9_consume),
    .stream_pin_endpoint9_drained(1'd1),
    .stream_pin_endpoint9_valid(endpoint_i6_p9_c0_valid),
    .stream_pin_endpoint9_ready(operator6_endpoint9_ready),
    .stream_pin_endpoint9_reserved(operator6_endpoint9_reserved),
    .stream_pin_endpoint9_quota(operator6_endpoint9_quota),
    .stream_pin_endpoint9_enqueue(operator6_endpoint9_enqueue),
    .stream_pin_endpoint9_release(operator6_endpoint9_release),
    .stream_pin_endpoint9_publication(operator6_endpoint9_publication),
    .stream_pin_endpoint9_offer_credit(endpoint_i6_p9_c0_offer_credit),
    .stream_pin_endpoint9_field0(operator6_endpoint9_field0),
    .stream_pin_endpoint10_available(endpoint_i6_p10_c0_available),
    .stream_pin_endpoint10_handshake(endpoint_i6_p10_c0_handshake),
    .stream_pin_endpoint10_consume(operator6_endpoint10_consume),
    .stream_pin_endpoint10_drained(1'd1),
    .stream_pin_endpoint10_valid(endpoint_i6_p10_c0_valid),
    .stream_pin_endpoint10_ready(operator6_endpoint10_ready),
    .stream_pin_endpoint10_reserved(operator6_endpoint10_reserved),
    .stream_pin_endpoint10_quota(operator6_endpoint10_quota),
    .stream_pin_endpoint10_enqueue(operator6_endpoint10_enqueue),
    .stream_pin_endpoint10_release(operator6_endpoint10_release),
    .stream_pin_endpoint10_publication(operator6_endpoint10_publication),
    .stream_pin_endpoint10_offer_credit(endpoint_i6_p10_c0_offer_credit),
    .stream_pin_endpoint10_field0(operator6_endpoint10_field0),
    .stream_pin_endpoint11_available(endpoint_i6_p11_c0_available),
    .stream_pin_endpoint11_handshake(endpoint_i6_p11_c0_handshake),
    .stream_pin_endpoint11_consume(operator6_endpoint11_consume),
    .stream_pin_endpoint11_drained(1'd1),
    .stream_pin_endpoint11_valid(endpoint_i6_p11_c0_valid),
    .stream_pin_endpoint11_ready(operator6_endpoint11_ready),
    .stream_pin_endpoint11_reserved(operator6_endpoint11_reserved),
    .stream_pin_endpoint11_quota(operator6_endpoint11_quota),
    .stream_pin_endpoint11_enqueue(operator6_endpoint11_enqueue),
    .stream_pin_endpoint11_release(operator6_endpoint11_release),
    .stream_pin_endpoint11_publication(operator6_endpoint11_publication),
    .stream_pin_endpoint11_offer_credit(endpoint_i6_p11_c0_offer_credit),
    .stream_pin_endpoint11_field0(operator6_endpoint11_field0),
    .stream_pin_endpoint12_available(endpoint_i6_p12_c0_available),
    .stream_pin_endpoint12_handshake(endpoint_i6_p12_c0_handshake),
    .stream_pin_endpoint12_consume(operator6_endpoint12_consume),
    .stream_pin_endpoint12_drained(1'd1),
    .stream_pin_endpoint12_valid(endpoint_i6_p12_c0_valid),
    .stream_pin_endpoint12_ready(operator6_endpoint12_ready),
    .stream_pin_endpoint12_reserved(operator6_endpoint12_reserved),
    .stream_pin_endpoint12_quota(operator6_endpoint12_quota),
    .stream_pin_endpoint12_enqueue(operator6_endpoint12_enqueue),
    .stream_pin_endpoint12_release(operator6_endpoint12_release),
    .stream_pin_endpoint12_publication(operator6_endpoint12_publication),
    .stream_pin_endpoint12_offer_credit(endpoint_i6_p12_c0_offer_credit),
    .stream_pin_endpoint12_field0(operator6_endpoint12_field0),
    .stream_pin_endpoint13_available(endpoint_i6_p13_c0_available),
    .stream_pin_endpoint13_handshake(endpoint_i6_p13_c0_handshake),
    .stream_pin_endpoint13_consume(operator6_endpoint13_consume),
    .stream_pin_endpoint13_drained(1'd1),
    .stream_pin_endpoint13_valid(endpoint_i6_p13_c0_valid),
    .stream_pin_endpoint13_ready(operator6_endpoint13_ready),
    .stream_pin_endpoint13_reserved(operator6_endpoint13_reserved),
    .stream_pin_endpoint13_quota(operator6_endpoint13_quota),
    .stream_pin_endpoint13_enqueue(operator6_endpoint13_enqueue),
    .stream_pin_endpoint13_release(operator6_endpoint13_release),
    .stream_pin_endpoint13_publication(operator6_endpoint13_publication),
    .stream_pin_endpoint13_offer_credit(endpoint_i6_p13_c0_offer_credit),
    .stream_pin_endpoint13_field0(operator6_endpoint13_field0),
    .stream_pin_endpoint14_available(stream_pin_endpoint5_available),
    .stream_pin_endpoint14_handshake(stream_pin_endpoint5_handshake),
    .stream_pin_endpoint14_consume(operator6_endpoint14_consume),
    .stream_pin_endpoint14_drained(stream_pin_endpoint5_drained),
    .stream_pin_endpoint14_valid(stream_pin_endpoint5_valid),
    .stream_pin_endpoint14_ready(operator6_endpoint14_ready),
    .stream_pin_endpoint14_reserved(operator6_endpoint14_reserved),
    .stream_pin_endpoint14_quota(operator6_endpoint14_quota),
    .stream_pin_endpoint14_enqueue(operator6_endpoint14_enqueue),
    .stream_pin_endpoint14_release(operator6_endpoint14_release),
    .stream_pin_endpoint14_publication(operator6_endpoint14_publication),
    .stream_pin_endpoint14_offer_credit(stream_pin_endpoint5_offer_credit),
    .stream_pin_endpoint14_field0(operator6_endpoint14_field0),
    .stream_pin_endpoint15_available(stream_pin_endpoint6_available),
    .stream_pin_endpoint15_handshake(stream_pin_endpoint6_handshake),
    .stream_pin_endpoint15_consume(operator6_endpoint15_consume),
    .stream_pin_endpoint15_drained(stream_pin_endpoint6_drained),
    .stream_pin_endpoint15_valid(stream_pin_endpoint6_valid),
    .stream_pin_endpoint15_ready(operator6_endpoint15_ready),
    .stream_pin_endpoint15_reserved(operator6_endpoint15_reserved),
    .stream_pin_endpoint15_quota(operator6_endpoint15_quota),
    .stream_pin_endpoint15_enqueue(operator6_endpoint15_enqueue),
    .stream_pin_endpoint15_release(operator6_endpoint15_release),
    .stream_pin_endpoint15_publication(operator6_endpoint15_publication),
    .stream_pin_endpoint15_offer_credit(stream_pin_endpoint6_offer_credit),
    .stream_pin_endpoint15_field0(operator6_endpoint15_field0),
    .stream_pin_endpoint16_available(endpoint_i6_p16_c0_available),
    .stream_pin_endpoint16_handshake(endpoint_i6_p16_c0_handshake),
    .stream_pin_endpoint16_consume(operator6_endpoint16_consume),
    .stream_pin_endpoint16_drained(1'd1),
    .stream_pin_endpoint16_valid(endpoint_i6_p16_c0_valid),
    .stream_pin_endpoint16_ready(operator6_endpoint16_ready),
    .stream_pin_endpoint16_reserved(operator6_endpoint16_reserved),
    .stream_pin_endpoint16_quota(operator6_endpoint16_quota),
    .stream_pin_endpoint16_enqueue(operator6_endpoint16_enqueue),
    .stream_pin_endpoint16_release(operator6_endpoint16_release),
    .stream_pin_endpoint16_publication(operator6_endpoint16_publication),
    .stream_pin_endpoint16_offer_credit(endpoint_i6_p16_c0_offer_credit),
    .stream_pin_endpoint16_field0(operator6_endpoint16_field0),
    .stream_pin_endpoint16_field1(operator6_endpoint16_field1),
    .stream_pin_endpoint16_field2(operator6_endpoint16_field2),
    .stream_pin_endpoint16_field3(operator6_endpoint16_field3),
    .stream_pin_endpoint16_field4(operator6_endpoint16_field4),
    .stream_pin_endpoint16_field5(operator6_endpoint16_field5),
    .stream_pin_endpoint16_field6(operator6_endpoint16_field6),
    .stream_pin_endpoint16_field7(operator6_endpoint16_field7),
    .stream_pin_endpoint16_field8(operator6_endpoint16_field8),
    .stream_pin_endpoint16_field9(operator6_endpoint16_field9),
    .stream_pin_endpoint16_field10(operator6_endpoint16_field10),
    .stream_pin_endpoint16_field11(operator6_endpoint16_field11),
    .stream_pin_endpoint18_available(endpoint_i6_p18_c0_available),
    .stream_pin_endpoint18_handshake(endpoint_i6_p18_c0_handshake),
    .stream_pin_endpoint18_consume(operator6_endpoint18_consume),
    .stream_pin_endpoint18_drained(1'd1),
    .stream_pin_endpoint18_valid(endpoint_i6_p18_c0_valid),
    .stream_pin_endpoint18_ready(operator6_endpoint18_ready),
    .stream_pin_endpoint18_reserved(operator6_endpoint18_reserved),
    .stream_pin_endpoint18_quota(operator6_endpoint18_quota),
    .stream_pin_endpoint18_enqueue(operator6_endpoint18_enqueue),
    .stream_pin_endpoint18_release(operator6_endpoint18_release),
    .stream_pin_endpoint18_publication(operator6_endpoint18_publication),
    .stream_pin_endpoint18_offer_credit(endpoint_i6_p18_c0_offer_credit),
    .stream_pin_endpoint18_field0(operator6_endpoint18_field0),
    .stream_pin_endpoint20_available(stream_pin_endpoint8_available),
    .stream_pin_endpoint20_handshake(stream_pin_endpoint8_handshake),
    .stream_pin_endpoint20_consume(operator6_endpoint20_consume),
    .stream_pin_endpoint20_drained(stream_pin_endpoint8_drained),
    .stream_pin_endpoint20_valid(stream_pin_endpoint8_valid),
    .stream_pin_endpoint20_ready(operator6_endpoint20_ready),
    .stream_pin_endpoint20_reserved(operator6_endpoint20_reserved),
    .stream_pin_endpoint20_quota(operator6_endpoint20_quota),
    .stream_pin_endpoint20_enqueue(operator6_endpoint20_enqueue),
    .stream_pin_endpoint20_release(operator6_endpoint20_release),
    .stream_pin_endpoint20_publication(operator6_endpoint20_publication),
    .stream_pin_endpoint20_offer_credit(stream_pin_endpoint8_offer_credit),
    .stream_pin_endpoint20_field0(operator6_endpoint20_field0)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f16_i7.siderix_observe = siderix_observe;
assign u_rr_f16_i7.siderix_clock = siderix_clock;
assign u_rr_f16_i7.siderix_transcript = siderix_transcript;
always_comb u_rr_f16_i7.siderix_process = {siderix_process, "/7"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f16_i7.siderix_stream_selected = siderix_channel_origin("channel:35", siderix_process);
always_comb u_rr_f16_i7.siderix_stream_lane0_slot0 = siderix_channel_origin("channel:8", siderix_process);
always_comb u_rr_f16_i7.siderix_stream_lane0_slot1 = siderix_channel_origin("channel:9", siderix_process);
always_comb u_rr_f16_i7.siderix_stream_lane1_slot0 = siderix_channel_origin("channel:19", siderix_process);
always_comb u_rr_f16_i7.siderix_stream_lane1_slot1 = siderix_channel_origin("channel:20", siderix_process);
always_comb u_rr_f16_i7.siderix_stream_ps_slot0 = siderix_channel_origin("channel:30", siderix_process);
always_comb u_rr_f16_i7.siderix_stream_ps_slot1 = siderix_channel_origin("channel:31", siderix_process);
always_comb u_rr_f16_i7.siderix_stream_tail_waiting = siderix_channel_origin("channel:36", siderix_process);
always_comb u_rr_f16_i7.siderix_stream_tail_granted = siderix_channel_origin("channel:37", siderix_process);
always_comb u_rr_f16_i7.siderix_stream_output = siderix_channel_origin("channel:39", siderix_process);
`endif
wire operator7_endpoint0_available;
wire operator7_endpoint0_handshake;
wire operator7_endpoint0_consume;
wire operator7_endpoint0_drained;
wire operator7_endpoint0_valid;
wire operator7_endpoint0_ready;
wire [31:0] operator7_endpoint0_field0;
wire [31:0] operator7_endpoint0_field1;
wire [31:0] operator7_endpoint0_field2;
wire [31:0] operator7_endpoint0_field3;
wire [31:0] operator7_endpoint0_field4;
wire [31:0] operator7_endpoint0_field5;
wire [31:0] operator7_endpoint0_field6;
wire [31:0] operator7_endpoint0_field7;
wire [31:0] operator7_endpoint0_field8;
wire [31:0] operator7_endpoint0_field9;
wire [31:0] operator7_endpoint0_field10;
wire [31:0] operator7_endpoint0_field11;
wire operator7_endpoint1_available;
wire operator7_endpoint1_handshake;
wire operator7_endpoint1_consume;
wire operator7_endpoint1_drained;
wire operator7_endpoint1_valid;
wire operator7_endpoint1_ready;
wire [31:0] operator7_endpoint1_field0;
wire [31:0] operator7_endpoint1_field1;
wire [31:0] operator7_endpoint1_field2;
wire [31:0] operator7_endpoint1_field3;
wire [31:0] operator7_endpoint1_field4;
wire [31:0] operator7_endpoint1_field5;
wire [31:0] operator7_endpoint1_field6;
wire [31:0] operator7_endpoint1_field7;
wire [31:0] operator7_endpoint1_field8;
wire operator7_endpoint1_field9;
wire operator7_endpoint2_available;
wire operator7_endpoint2_handshake;
wire operator7_endpoint2_consume;
wire operator7_endpoint2_drained;
wire operator7_endpoint2_valid;
wire operator7_endpoint2_ready;
wire [31:0] operator7_endpoint2_field0;
wire [31:0] operator7_endpoint2_field1;
wire [31:0] operator7_endpoint2_field2;
wire [31:0] operator7_endpoint2_field3;
wire [31:0] operator7_endpoint2_field4;
wire [31:0] operator7_endpoint2_field5;
wire [31:0] operator7_endpoint2_field6;
wire [31:0] operator7_endpoint2_field7;
wire [31:0] operator7_endpoint2_field8;
wire operator7_endpoint2_field9;
wire operator7_endpoint3_available;
wire operator7_endpoint3_handshake;
wire operator7_endpoint3_consume;
wire operator7_endpoint3_drained;
wire operator7_endpoint3_valid;
wire operator7_endpoint3_ready;
wire [31:0] operator7_endpoint3_field0;
wire [31:0] operator7_endpoint3_field1;
wire [31:0] operator7_endpoint3_field2;
wire [31:0] operator7_endpoint3_field3;
wire [31:0] operator7_endpoint3_field4;
wire [31:0] operator7_endpoint3_field5;
wire [31:0] operator7_endpoint3_field6;
wire [31:0] operator7_endpoint3_field7;
wire [31:0] operator7_endpoint3_field8;
wire operator7_endpoint3_field9;
wire operator7_endpoint4_available;
wire operator7_endpoint4_handshake;
wire operator7_endpoint4_consume;
wire operator7_endpoint4_drained;
wire operator7_endpoint4_valid;
wire operator7_endpoint4_ready;
wire [31:0] operator7_endpoint4_field0;
wire [31:0] operator7_endpoint4_field1;
wire [31:0] operator7_endpoint4_field2;
wire [31:0] operator7_endpoint4_field3;
wire [31:0] operator7_endpoint4_field4;
wire [31:0] operator7_endpoint4_field5;
wire [31:0] operator7_endpoint4_field6;
wire [31:0] operator7_endpoint4_field7;
wire [31:0] operator7_endpoint4_field8;
wire operator7_endpoint4_field9;
wire operator7_endpoint5_available;
wire operator7_endpoint5_handshake;
wire operator7_endpoint5_consume;
wire operator7_endpoint5_drained;
wire operator7_endpoint5_valid;
wire operator7_endpoint5_ready;
wire [31:0] operator7_endpoint5_field0;
wire [31:0] operator7_endpoint5_field1;
wire [31:0] operator7_endpoint5_field2;
wire [31:0] operator7_endpoint5_field3;
wire [31:0] operator7_endpoint5_field4;
wire [31:0] operator7_endpoint5_field5;
wire [31:0] operator7_endpoint5_field6;
wire [31:0] operator7_endpoint5_field7;
wire [31:0] operator7_endpoint5_field8;
wire operator7_endpoint5_field9;
wire operator7_endpoint6_available;
wire operator7_endpoint6_handshake;
wire operator7_endpoint6_consume;
wire operator7_endpoint6_drained;
wire operator7_endpoint6_valid;
wire operator7_endpoint6_ready;
wire [31:0] operator7_endpoint6_field0;
wire [31:0] operator7_endpoint6_field1;
wire [31:0] operator7_endpoint6_field2;
wire [31:0] operator7_endpoint6_field3;
wire [31:0] operator7_endpoint6_field4;
wire [31:0] operator7_endpoint6_field5;
wire [31:0] operator7_endpoint6_field6;
wire [31:0] operator7_endpoint6_field7;
wire [31:0] operator7_endpoint6_field8;
wire operator7_endpoint6_field9;
wire operator7_endpoint8_available;
wire operator7_endpoint8_handshake;
wire operator7_endpoint8_consume;
wire operator7_endpoint8_drained;
wire operator7_endpoint8_valid;
wire operator7_endpoint8_ready;
wire [7:0] operator7_endpoint8_field0;
wire operator7_endpoint7_consume;
wire operator7_endpoint7_ready;
wire operator7_endpoint7_reserved;
wire operator7_endpoint7_quota;
wire operator7_endpoint7_enqueue;
wire operator7_endpoint7_release;
wire operator7_endpoint7_publication;
wire [7:0] operator7_endpoint7_field0;
wire operator7_endpoint9_consume;
wire operator7_endpoint9_ready;
wire operator7_endpoint9_reserved;
wire operator7_endpoint9_quota;
wire operator7_endpoint9_enqueue;
wire operator7_endpoint9_release;
wire operator7_endpoint9_publication;
wire [31:0] operator7_endpoint9_field0;
wire [31:0] operator7_endpoint9_field1;
wire [31:0] operator7_endpoint9_field2;
wire [31:0] operator7_endpoint9_field3;
wire [31:0] operator7_endpoint9_field4;
wire [31:0] operator7_endpoint9_field5;
wire [31:0] operator7_endpoint9_field6;
wire [31:0] operator7_endpoint9_field7;
wire [31:0] operator7_endpoint9_field8;
wire operator7_endpoint9_field9;
siderix_kernel__siderix_operator_f16_d1000000021_service7_start u_rr_f16_i7 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service7_launch_q),
    .stream_pin_endpoint0_available(operator7_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator7_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator7_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator7_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator7_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator7_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i6_p16_c0_valid),
    .stream_pin_endpoint0_field0(operator7_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator7_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator7_endpoint0_field2),
    .stream_pin_endpoint0_field3(operator7_endpoint0_field3),
    .stream_pin_endpoint0_field4(operator7_endpoint0_field4),
    .stream_pin_endpoint0_field5(operator7_endpoint0_field5),
    .stream_pin_endpoint0_field6(operator7_endpoint0_field6),
    .stream_pin_endpoint0_field7(operator7_endpoint0_field7),
    .stream_pin_endpoint0_field8(operator7_endpoint0_field8),
    .stream_pin_endpoint0_field9(operator7_endpoint0_field9),
    .stream_pin_endpoint0_field10(operator7_endpoint0_field10),
    .stream_pin_endpoint0_field11(operator7_endpoint0_field11),
    .stream_pin_endpoint0_ingress0(endpoint_i6_p16_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i6_p16_c0_field1),
    .stream_pin_endpoint0_ingress2(endpoint_i6_p16_c0_field2),
    .stream_pin_endpoint0_ingress3(endpoint_i6_p16_c0_field3),
    .stream_pin_endpoint0_ingress4(endpoint_i6_p16_c0_field4),
    .stream_pin_endpoint0_ingress5(endpoint_i6_p16_c0_field5),
    .stream_pin_endpoint0_ingress6(endpoint_i6_p16_c0_field6),
    .stream_pin_endpoint0_ingress7(endpoint_i6_p16_c0_field7),
    .stream_pin_endpoint0_ingress8(endpoint_i6_p16_c0_field8),
    .stream_pin_endpoint0_ingress9(endpoint_i6_p16_c0_field9),
    .stream_pin_endpoint0_ingress10(endpoint_i6_p16_c0_field10),
    .stream_pin_endpoint0_ingress11(endpoint_i6_p16_c0_field11),
    .stream_pin_endpoint1_available(operator7_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator7_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator7_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator7_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator7_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator7_endpoint1_ready),
    .stream_pin_endpoint1_peer(endpoint_i0_p8_c0_valid),
    .stream_pin_endpoint1_field0(operator7_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator7_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator7_endpoint1_field2),
    .stream_pin_endpoint1_field3(operator7_endpoint1_field3),
    .stream_pin_endpoint1_field4(operator7_endpoint1_field4),
    .stream_pin_endpoint1_field5(operator7_endpoint1_field5),
    .stream_pin_endpoint1_field6(operator7_endpoint1_field6),
    .stream_pin_endpoint1_field7(operator7_endpoint1_field7),
    .stream_pin_endpoint1_field8(operator7_endpoint1_field8),
    .stream_pin_endpoint1_field9(operator7_endpoint1_field9),
    .stream_pin_endpoint1_ingress0(endpoint_i0_p8_c0_field0),
    .stream_pin_endpoint1_ingress1(endpoint_i0_p8_c0_field1),
    .stream_pin_endpoint1_ingress2(endpoint_i0_p8_c0_field2),
    .stream_pin_endpoint1_ingress3(endpoint_i0_p8_c0_field3),
    .stream_pin_endpoint1_ingress4(endpoint_i0_p8_c0_field4),
    .stream_pin_endpoint1_ingress5(endpoint_i0_p8_c0_field5),
    .stream_pin_endpoint1_ingress6(endpoint_i0_p8_c0_field6),
    .stream_pin_endpoint1_ingress7(endpoint_i0_p8_c0_field7),
    .stream_pin_endpoint1_ingress8(endpoint_i0_p8_c0_field8),
    .stream_pin_endpoint1_ingress9(endpoint_i0_p8_c0_field9),
    .stream_pin_endpoint2_available(operator7_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator7_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator7_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator7_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator7_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator7_endpoint2_ready),
    .stream_pin_endpoint2_peer(endpoint_i0_p9_c0_valid),
    .stream_pin_endpoint2_field0(operator7_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator7_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator7_endpoint2_field2),
    .stream_pin_endpoint2_field3(operator7_endpoint2_field3),
    .stream_pin_endpoint2_field4(operator7_endpoint2_field4),
    .stream_pin_endpoint2_field5(operator7_endpoint2_field5),
    .stream_pin_endpoint2_field6(operator7_endpoint2_field6),
    .stream_pin_endpoint2_field7(operator7_endpoint2_field7),
    .stream_pin_endpoint2_field8(operator7_endpoint2_field8),
    .stream_pin_endpoint2_field9(operator7_endpoint2_field9),
    .stream_pin_endpoint2_ingress0(endpoint_i0_p9_c0_field0),
    .stream_pin_endpoint2_ingress1(endpoint_i0_p9_c0_field1),
    .stream_pin_endpoint2_ingress2(endpoint_i0_p9_c0_field2),
    .stream_pin_endpoint2_ingress3(endpoint_i0_p9_c0_field3),
    .stream_pin_endpoint2_ingress4(endpoint_i0_p9_c0_field4),
    .stream_pin_endpoint2_ingress5(endpoint_i0_p9_c0_field5),
    .stream_pin_endpoint2_ingress6(endpoint_i0_p9_c0_field6),
    .stream_pin_endpoint2_ingress7(endpoint_i0_p9_c0_field7),
    .stream_pin_endpoint2_ingress8(endpoint_i0_p9_c0_field8),
    .stream_pin_endpoint2_ingress9(endpoint_i0_p9_c0_field9),
    .stream_pin_endpoint3_available(operator7_endpoint3_available),
    .stream_pin_endpoint3_handshake(operator7_endpoint3_handshake),
    .stream_pin_endpoint3_consume(operator7_endpoint3_consume),
    .stream_pin_endpoint3_drained(operator7_endpoint3_drained),
    .stream_pin_endpoint3_valid(operator7_endpoint3_valid),
    .stream_pin_endpoint3_ready(operator7_endpoint3_ready),
    .stream_pin_endpoint3_peer(endpoint_i1_p8_c0_valid),
    .stream_pin_endpoint3_field0(operator7_endpoint3_field0),
    .stream_pin_endpoint3_field1(operator7_endpoint3_field1),
    .stream_pin_endpoint3_field2(operator7_endpoint3_field2),
    .stream_pin_endpoint3_field3(operator7_endpoint3_field3),
    .stream_pin_endpoint3_field4(operator7_endpoint3_field4),
    .stream_pin_endpoint3_field5(operator7_endpoint3_field5),
    .stream_pin_endpoint3_field6(operator7_endpoint3_field6),
    .stream_pin_endpoint3_field7(operator7_endpoint3_field7),
    .stream_pin_endpoint3_field8(operator7_endpoint3_field8),
    .stream_pin_endpoint3_field9(operator7_endpoint3_field9),
    .stream_pin_endpoint3_ingress0(endpoint_i1_p8_c0_field0),
    .stream_pin_endpoint3_ingress1(endpoint_i1_p8_c0_field1),
    .stream_pin_endpoint3_ingress2(endpoint_i1_p8_c0_field2),
    .stream_pin_endpoint3_ingress3(endpoint_i1_p8_c0_field3),
    .stream_pin_endpoint3_ingress4(endpoint_i1_p8_c0_field4),
    .stream_pin_endpoint3_ingress5(endpoint_i1_p8_c0_field5),
    .stream_pin_endpoint3_ingress6(endpoint_i1_p8_c0_field6),
    .stream_pin_endpoint3_ingress7(endpoint_i1_p8_c0_field7),
    .stream_pin_endpoint3_ingress8(endpoint_i1_p8_c0_field8),
    .stream_pin_endpoint3_ingress9(endpoint_i1_p8_c0_field9),
    .stream_pin_endpoint4_available(operator7_endpoint4_available),
    .stream_pin_endpoint4_handshake(operator7_endpoint4_handshake),
    .stream_pin_endpoint4_consume(operator7_endpoint4_consume),
    .stream_pin_endpoint4_drained(operator7_endpoint4_drained),
    .stream_pin_endpoint4_valid(operator7_endpoint4_valid),
    .stream_pin_endpoint4_ready(operator7_endpoint4_ready),
    .stream_pin_endpoint4_peer(endpoint_i1_p9_c0_valid),
    .stream_pin_endpoint4_field0(operator7_endpoint4_field0),
    .stream_pin_endpoint4_field1(operator7_endpoint4_field1),
    .stream_pin_endpoint4_field2(operator7_endpoint4_field2),
    .stream_pin_endpoint4_field3(operator7_endpoint4_field3),
    .stream_pin_endpoint4_field4(operator7_endpoint4_field4),
    .stream_pin_endpoint4_field5(operator7_endpoint4_field5),
    .stream_pin_endpoint4_field6(operator7_endpoint4_field6),
    .stream_pin_endpoint4_field7(operator7_endpoint4_field7),
    .stream_pin_endpoint4_field8(operator7_endpoint4_field8),
    .stream_pin_endpoint4_field9(operator7_endpoint4_field9),
    .stream_pin_endpoint4_ingress0(endpoint_i1_p9_c0_field0),
    .stream_pin_endpoint4_ingress1(endpoint_i1_p9_c0_field1),
    .stream_pin_endpoint4_ingress2(endpoint_i1_p9_c0_field2),
    .stream_pin_endpoint4_ingress3(endpoint_i1_p9_c0_field3),
    .stream_pin_endpoint4_ingress4(endpoint_i1_p9_c0_field4),
    .stream_pin_endpoint4_ingress5(endpoint_i1_p9_c0_field5),
    .stream_pin_endpoint4_ingress6(endpoint_i1_p9_c0_field6),
    .stream_pin_endpoint4_ingress7(endpoint_i1_p9_c0_field7),
    .stream_pin_endpoint4_ingress8(endpoint_i1_p9_c0_field8),
    .stream_pin_endpoint4_ingress9(endpoint_i1_p9_c0_field9),
    .stream_pin_endpoint5_available(operator7_endpoint5_available),
    .stream_pin_endpoint5_handshake(operator7_endpoint5_handshake),
    .stream_pin_endpoint5_consume(operator7_endpoint5_consume),
    .stream_pin_endpoint5_drained(operator7_endpoint5_drained),
    .stream_pin_endpoint5_valid(operator7_endpoint5_valid),
    .stream_pin_endpoint5_ready(operator7_endpoint5_ready),
    .stream_pin_endpoint5_peer(endpoint_i2_p8_c0_valid),
    .stream_pin_endpoint5_field0(operator7_endpoint5_field0),
    .stream_pin_endpoint5_field1(operator7_endpoint5_field1),
    .stream_pin_endpoint5_field2(operator7_endpoint5_field2),
    .stream_pin_endpoint5_field3(operator7_endpoint5_field3),
    .stream_pin_endpoint5_field4(operator7_endpoint5_field4),
    .stream_pin_endpoint5_field5(operator7_endpoint5_field5),
    .stream_pin_endpoint5_field6(operator7_endpoint5_field6),
    .stream_pin_endpoint5_field7(operator7_endpoint5_field7),
    .stream_pin_endpoint5_field8(operator7_endpoint5_field8),
    .stream_pin_endpoint5_field9(operator7_endpoint5_field9),
    .stream_pin_endpoint5_ingress0(endpoint_i2_p8_c0_field0),
    .stream_pin_endpoint5_ingress1(endpoint_i2_p8_c0_field1),
    .stream_pin_endpoint5_ingress2(endpoint_i2_p8_c0_field2),
    .stream_pin_endpoint5_ingress3(endpoint_i2_p8_c0_field3),
    .stream_pin_endpoint5_ingress4(endpoint_i2_p8_c0_field4),
    .stream_pin_endpoint5_ingress5(endpoint_i2_p8_c0_field5),
    .stream_pin_endpoint5_ingress6(endpoint_i2_p8_c0_field6),
    .stream_pin_endpoint5_ingress7(endpoint_i2_p8_c0_field7),
    .stream_pin_endpoint5_ingress8(endpoint_i2_p8_c0_field8),
    .stream_pin_endpoint5_ingress9(endpoint_i2_p8_c0_field9),
    .stream_pin_endpoint6_available(operator7_endpoint6_available),
    .stream_pin_endpoint6_handshake(operator7_endpoint6_handshake),
    .stream_pin_endpoint6_consume(operator7_endpoint6_consume),
    .stream_pin_endpoint6_drained(operator7_endpoint6_drained),
    .stream_pin_endpoint6_valid(operator7_endpoint6_valid),
    .stream_pin_endpoint6_ready(operator7_endpoint6_ready),
    .stream_pin_endpoint6_peer(endpoint_i2_p9_c0_valid),
    .stream_pin_endpoint6_field0(operator7_endpoint6_field0),
    .stream_pin_endpoint6_field1(operator7_endpoint6_field1),
    .stream_pin_endpoint6_field2(operator7_endpoint6_field2),
    .stream_pin_endpoint6_field3(operator7_endpoint6_field3),
    .stream_pin_endpoint6_field4(operator7_endpoint6_field4),
    .stream_pin_endpoint6_field5(operator7_endpoint6_field5),
    .stream_pin_endpoint6_field6(operator7_endpoint6_field6),
    .stream_pin_endpoint6_field7(operator7_endpoint6_field7),
    .stream_pin_endpoint6_field8(operator7_endpoint6_field8),
    .stream_pin_endpoint6_field9(operator7_endpoint6_field9),
    .stream_pin_endpoint6_ingress0(endpoint_i2_p9_c0_field0),
    .stream_pin_endpoint6_ingress1(endpoint_i2_p9_c0_field1),
    .stream_pin_endpoint6_ingress2(endpoint_i2_p9_c0_field2),
    .stream_pin_endpoint6_ingress3(endpoint_i2_p9_c0_field3),
    .stream_pin_endpoint6_ingress4(endpoint_i2_p9_c0_field4),
    .stream_pin_endpoint6_ingress5(endpoint_i2_p9_c0_field5),
    .stream_pin_endpoint6_ingress6(endpoint_i2_p9_c0_field6),
    .stream_pin_endpoint6_ingress7(endpoint_i2_p9_c0_field7),
    .stream_pin_endpoint6_ingress8(endpoint_i2_p9_c0_field8),
    .stream_pin_endpoint6_ingress9(endpoint_i2_p9_c0_field9),
    .stream_pin_endpoint8_available(operator7_endpoint8_available),
    .stream_pin_endpoint8_handshake(operator7_endpoint8_handshake),
    .stream_pin_endpoint8_consume(operator7_endpoint8_consume),
    .stream_pin_endpoint8_drained(operator7_endpoint8_drained),
    .stream_pin_endpoint8_valid(operator7_endpoint8_valid),
    .stream_pin_endpoint8_ready(operator7_endpoint8_ready),
    .stream_pin_endpoint8_peer(endpoint_i6_p18_c0_valid),
    .stream_pin_endpoint8_field0(operator7_endpoint8_field0),
    .stream_pin_endpoint8_ingress0(endpoint_i6_p18_c0_field0),
    .stream_pin_endpoint7_available(1'd1),
    .stream_pin_endpoint7_handshake(endpoint_i7_p7_c0_handshake),
    .stream_pin_endpoint7_consume(operator7_endpoint7_consume),
    .stream_pin_endpoint7_drained(1'd1),
    .stream_pin_endpoint7_valid(endpoint_i7_p7_c0_occupancy),
    .stream_pin_endpoint7_ready(operator7_endpoint7_ready),
    .stream_pin_endpoint7_reserved(operator7_endpoint7_reserved),
    .stream_pin_endpoint7_quota(operator7_endpoint7_quota),
    .stream_pin_endpoint7_enqueue(operator7_endpoint7_enqueue),
    .stream_pin_endpoint7_release(operator7_endpoint7_release),
    .stream_pin_endpoint7_publication(operator7_endpoint7_publication),
    .stream_pin_endpoint7_offer_credit(endpoint_i7_p7_c0_offer_credit),
    .stream_pin_endpoint7_field0(operator7_endpoint7_field0),
    .stream_pin_endpoint9_available(endpoint_i7_p9_c0_available),
    .stream_pin_endpoint9_handshake(endpoint_i7_p9_c0_handshake),
    .stream_pin_endpoint9_consume(operator7_endpoint9_consume),
    .stream_pin_endpoint9_drained(1'd1),
    .stream_pin_endpoint9_valid(endpoint_i7_p9_c0_occupancy),
    .stream_pin_endpoint9_ready(operator7_endpoint9_ready),
    .stream_pin_endpoint9_reserved(operator7_endpoint9_reserved),
    .stream_pin_endpoint9_quota(operator7_endpoint9_quota),
    .stream_pin_endpoint9_enqueue(operator7_endpoint9_enqueue),
    .stream_pin_endpoint9_release(operator7_endpoint9_release),
    .stream_pin_endpoint9_publication(operator7_endpoint9_publication),
    .stream_pin_endpoint9_offer_credit(endpoint_i7_p9_c0_offer_credit),
    .stream_pin_endpoint9_field0(operator7_endpoint9_field0),
    .stream_pin_endpoint9_field1(operator7_endpoint9_field1),
    .stream_pin_endpoint9_field2(operator7_endpoint9_field2),
    .stream_pin_endpoint9_field3(operator7_endpoint9_field3),
    .stream_pin_endpoint9_field4(operator7_endpoint9_field4),
    .stream_pin_endpoint9_field5(operator7_endpoint9_field5),
    .stream_pin_endpoint9_field6(operator7_endpoint9_field6),
    .stream_pin_endpoint9_field7(operator7_endpoint9_field7),
    .stream_pin_endpoint9_field8(operator7_endpoint9_field8),
    .stream_pin_endpoint9_field9(operator7_endpoint9_field9)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f16_i8.siderix_observe = siderix_observe;
assign u_rr_f16_i8.siderix_clock = siderix_clock;
assign u_rr_f16_i8.siderix_transcript = siderix_transcript;
always_comb u_rr_f16_i8.siderix_process = {siderix_process, "/8"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f16_i8.siderix_stream_input = siderix_channel_origin("channel:39", siderix_process);
always_comb u_rr_f16_i8.siderix_stream_output = siderix_stream_eth_tx;
always_comb u_rr_f16_i8.siderix_stream_committed = siderix_channel_origin("channel:38", siderix_process);
`endif
wire operator8_endpoint0_available;
wire operator8_endpoint0_handshake;
wire operator8_endpoint0_consume;
wire operator8_endpoint0_drained;
wire operator8_endpoint0_valid;
wire operator8_endpoint0_ready;
wire [31:0] operator8_endpoint0_field0;
wire [31:0] operator8_endpoint0_field1;
wire [31:0] operator8_endpoint0_field2;
wire [31:0] operator8_endpoint0_field3;
wire [31:0] operator8_endpoint0_field4;
wire [31:0] operator8_endpoint0_field5;
wire [31:0] operator8_endpoint0_field6;
wire [31:0] operator8_endpoint0_field7;
wire [31:0] operator8_endpoint0_field8;
wire operator8_endpoint0_field9;
wire operator8_endpoint1_consume;
wire operator8_endpoint1_ready;
wire operator8_endpoint1_reserved;
wire operator8_endpoint1_quota;
wire operator8_endpoint1_enqueue;
wire operator8_endpoint1_release;
wire operator8_endpoint1_publication;
wire [31:0] operator8_endpoint1_field0;
wire [31:0] operator8_endpoint1_field1;
wire [31:0] operator8_endpoint1_field2;
wire [31:0] operator8_endpoint1_field3;
wire [31:0] operator8_endpoint1_field4;
wire [31:0] operator8_endpoint1_field5;
wire [31:0] operator8_endpoint1_field6;
wire [31:0] operator8_endpoint1_field7;
wire [31:0] operator8_endpoint1_field8;
wire operator8_endpoint1_field9;
wire operator8_endpoint2_consume;
wire operator8_endpoint2_ready;
wire operator8_endpoint2_reserved;
wire operator8_endpoint2_quota;
wire operator8_endpoint2_enqueue;
wire operator8_endpoint2_release;
wire operator8_endpoint2_publication;
wire [7:0] operator8_endpoint2_field0;
siderix_kernel__siderix_operator_f16_d1000000022_service8_start u_rr_f16_i8 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service8_launch_q),
    .stream_pin_endpoint0_available(operator8_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator8_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator8_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator8_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator8_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator8_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i7_p9_c0_occupancy),
    .stream_pin_endpoint0_field0(operator8_endpoint0_field0),
    .stream_pin_endpoint0_field1(operator8_endpoint0_field1),
    .stream_pin_endpoint0_field2(operator8_endpoint0_field2),
    .stream_pin_endpoint0_field3(operator8_endpoint0_field3),
    .stream_pin_endpoint0_field4(operator8_endpoint0_field4),
    .stream_pin_endpoint0_field5(operator8_endpoint0_field5),
    .stream_pin_endpoint0_field6(operator8_endpoint0_field6),
    .stream_pin_endpoint0_field7(operator8_endpoint0_field7),
    .stream_pin_endpoint0_field8(operator8_endpoint0_field8),
    .stream_pin_endpoint0_field9(operator8_endpoint0_field9),
    .stream_pin_endpoint0_ingress0(endpoint_i7_p9_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i7_p9_c0_field1),
    .stream_pin_endpoint0_ingress2(endpoint_i7_p9_c0_field2),
    .stream_pin_endpoint0_ingress3(endpoint_i7_p9_c0_field3),
    .stream_pin_endpoint0_ingress4(endpoint_i7_p9_c0_field4),
    .stream_pin_endpoint0_ingress5(endpoint_i7_p9_c0_field5),
    .stream_pin_endpoint0_ingress6(endpoint_i7_p9_c0_field6),
    .stream_pin_endpoint0_ingress7(endpoint_i7_p9_c0_field7),
    .stream_pin_endpoint0_ingress8(endpoint_i7_p9_c0_field8),
    .stream_pin_endpoint0_ingress9(endpoint_i7_p9_c0_field9),
    .stream_pin_endpoint1_available(stream_pin_endpoint7_available),
    .stream_pin_endpoint1_handshake(stream_pin_endpoint7_handshake),
    .stream_pin_endpoint1_consume(operator8_endpoint1_consume),
    .stream_pin_endpoint1_drained(stream_pin_endpoint7_drained),
    .stream_pin_endpoint1_valid(stream_pin_endpoint7_valid),
    .stream_pin_endpoint1_ready(operator8_endpoint1_ready),
    .stream_pin_endpoint1_reserved(operator8_endpoint1_reserved),
    .stream_pin_endpoint1_quota(operator8_endpoint1_quota),
    .stream_pin_endpoint1_enqueue(operator8_endpoint1_enqueue),
    .stream_pin_endpoint1_release(operator8_endpoint1_release),
    .stream_pin_endpoint1_publication(operator8_endpoint1_publication),
    .stream_pin_endpoint1_field0(operator8_endpoint1_field0),
    .stream_pin_endpoint1_field1(operator8_endpoint1_field1),
    .stream_pin_endpoint1_field2(operator8_endpoint1_field2),
    .stream_pin_endpoint1_field3(operator8_endpoint1_field3),
    .stream_pin_endpoint1_field4(operator8_endpoint1_field4),
    .stream_pin_endpoint1_field5(operator8_endpoint1_field5),
    .stream_pin_endpoint1_field6(operator8_endpoint1_field6),
    .stream_pin_endpoint1_field7(operator8_endpoint1_field7),
    .stream_pin_endpoint1_field8(operator8_endpoint1_field8),
    .stream_pin_endpoint1_field9(operator8_endpoint1_field9),
    .stream_pin_endpoint2_available(endpoint_i8_p2_c0_available),
    .stream_pin_endpoint2_handshake(endpoint_i8_p2_c0_handshake),
    .stream_pin_endpoint2_consume(operator8_endpoint2_consume),
    .stream_pin_endpoint2_drained(1'd1),
    .stream_pin_endpoint2_valid(endpoint_i8_p2_c0_occupancy),
    .stream_pin_endpoint2_ready(operator8_endpoint2_ready),
    .stream_pin_endpoint2_reserved(operator8_endpoint2_reserved),
    .stream_pin_endpoint2_quota(operator8_endpoint2_quota),
    .stream_pin_endpoint2_enqueue(operator8_endpoint2_enqueue),
    .stream_pin_endpoint2_release(operator8_endpoint2_release),
    .stream_pin_endpoint2_publication(operator8_endpoint2_publication),
    .stream_pin_endpoint2_field0(operator8_endpoint2_field0)
);
assign endpoint_i6_p5_c0_producer_quota = operator6_endpoint5_quota;
assign endpoint_i6_p5_c0_producer_enqueue = operator6_endpoint5_enqueue;
assign endpoint_i6_p5_c0_producer_field0 = operator6_endpoint5_field0;
assign endpoint_i3_p4_c0_producer_enqueue = operator3_endpoint4_enqueue;
assign endpoint_i3_p4_c0_producer_field0 = operator3_endpoint4_field0;
assign endpoint_i6_p8_c0_producer_quota = operator6_endpoint8_quota;
assign endpoint_i6_p8_c0_producer_enqueue = operator6_endpoint8_enqueue;
assign endpoint_i6_p8_c0_producer_field0 = operator6_endpoint8_field0;
assign endpoint_i6_p9_c0_producer_quota = operator6_endpoint9_quota;
assign endpoint_i6_p9_c0_producer_enqueue = operator6_endpoint9_enqueue;
assign endpoint_i6_p9_c0_producer_field0 = operator6_endpoint9_field0;
assign endpoint_i3_p5_c0_producer_quota = operator3_endpoint5_quota;
assign endpoint_i3_p5_c0_producer_enqueue = operator3_endpoint5_enqueue;
assign endpoint_i3_p5_c0_producer_field0 = operator3_endpoint5_field0;
assign endpoint_i3_p6_c0_producer_reserved = operator3_endpoint6_reserved;
assign endpoint_i3_p6_c0_producer_quota = operator3_endpoint6_quota;
assign endpoint_i3_p6_c0_producer_enqueue = operator3_endpoint6_enqueue;
assign endpoint_i3_p6_c0_producer_field0 = operator3_endpoint6_field0;
assign endpoint_i0_p6_c0_producer_reserved = operator0_endpoint6_reserved;
assign endpoint_i0_p6_c0_producer_quota = operator0_endpoint6_quota;
assign endpoint_i0_p6_c0_producer_enqueue = operator0_endpoint6_enqueue;
assign endpoint_i0_p6_c0_producer_publication = operator0_endpoint6_publication;
assign endpoint_i0_p6_c0_producer_field0 = operator0_endpoint6_field0;
assign endpoint_i0_p6_c0_producer_field1 = operator0_endpoint6_field1;
assign endpoint_i0_p6_c0_producer_field2 = operator0_endpoint6_field2;
assign endpoint_i0_p6_c0_producer_field3 = operator0_endpoint6_field3;
assign endpoint_i0_p6_c0_producer_field4 = operator0_endpoint6_field4;
assign endpoint_i0_p6_c0_producer_field5 = operator0_endpoint6_field5;
assign endpoint_i0_p6_c0_producer_field6 = operator0_endpoint6_field6;
assign endpoint_i0_p6_c0_producer_field7 = operator0_endpoint6_field7;
assign endpoint_i0_p6_c0_producer_field8 = operator0_endpoint6_field8;
assign endpoint_i0_p6_c0_producer_field9 = operator0_endpoint6_field9;
assign endpoint_i0_p6_c0_producer_field10 = operator0_endpoint6_field10;
assign endpoint_i0_p6_c0_producer_reserved_next = operator0_endpoint6_reserved_next;
assign endpoint_i0_p6_c0_producer_quota_next = operator0_endpoint6_quota_next;
assign endpoint_i0_p7_c0_producer_reserved = operator0_endpoint7_reserved;
assign endpoint_i0_p7_c0_producer_quota = operator0_endpoint7_quota;
assign endpoint_i0_p7_c0_producer_enqueue = operator0_endpoint7_enqueue;
assign endpoint_i0_p7_c0_producer_publication = operator0_endpoint7_publication;
assign endpoint_i0_p7_c0_producer_field0 = operator0_endpoint7_field0;
assign endpoint_i0_p7_c0_producer_field1 = operator0_endpoint7_field1;
assign endpoint_i0_p7_c0_producer_field2 = operator0_endpoint7_field2;
assign endpoint_i0_p7_c0_producer_field3 = operator0_endpoint7_field3;
assign endpoint_i0_p7_c0_producer_field4 = operator0_endpoint7_field4;
assign endpoint_i0_p7_c0_producer_field5 = operator0_endpoint7_field5;
assign endpoint_i0_p7_c0_producer_field6 = operator0_endpoint7_field6;
assign endpoint_i0_p7_c0_producer_field7 = operator0_endpoint7_field7;
assign endpoint_i0_p7_c0_producer_field8 = operator0_endpoint7_field8;
assign endpoint_i0_p7_c0_producer_field9 = operator0_endpoint7_field9;
assign endpoint_i0_p7_c0_producer_field10 = operator0_endpoint7_field10;
assign endpoint_i0_p7_c0_producer_reserved_next = operator0_endpoint7_reserved_next;
assign endpoint_i0_p7_c0_producer_quota_next = operator0_endpoint7_quota_next;
assign endpoint_i0_p8_c0_producer_reserved = operator0_endpoint8_reserved;
assign endpoint_i0_p8_c0_producer_quota = operator0_endpoint8_quota;
assign endpoint_i0_p8_c0_producer_enqueue = operator0_endpoint8_enqueue;
assign endpoint_i0_p8_c0_producer_publication = operator0_endpoint8_publication;
assign endpoint_i0_p8_c0_producer_field0 = operator0_endpoint8_field0;
assign endpoint_i0_p8_c0_producer_field1 = operator0_endpoint8_field1;
assign endpoint_i0_p8_c0_producer_field2 = operator0_endpoint8_field2;
assign endpoint_i0_p8_c0_producer_field3 = operator0_endpoint8_field3;
assign endpoint_i0_p8_c0_producer_field4 = operator0_endpoint8_field4;
assign endpoint_i0_p8_c0_producer_field5 = operator0_endpoint8_field5;
assign endpoint_i0_p8_c0_producer_field6 = operator0_endpoint8_field6;
assign endpoint_i0_p8_c0_producer_field7 = operator0_endpoint8_field7;
assign endpoint_i0_p8_c0_producer_field8 = operator0_endpoint8_field8;
assign endpoint_i0_p8_c0_producer_field9 = operator0_endpoint8_field9;
assign endpoint_i0_p8_c0_producer_reserved_next = operator0_endpoint8_reserved_next;
assign endpoint_i0_p8_c0_producer_quota_next = operator0_endpoint8_quota_next;
assign endpoint_i0_p9_c0_producer_reserved = operator0_endpoint9_reserved;
assign endpoint_i0_p9_c0_producer_quota = operator0_endpoint9_quota;
assign endpoint_i0_p9_c0_producer_enqueue = operator0_endpoint9_enqueue;
assign endpoint_i0_p9_c0_producer_publication = operator0_endpoint9_publication;
assign endpoint_i0_p9_c0_producer_field0 = operator0_endpoint9_field0;
assign endpoint_i0_p9_c0_producer_field1 = operator0_endpoint9_field1;
assign endpoint_i0_p9_c0_producer_field2 = operator0_endpoint9_field2;
assign endpoint_i0_p9_c0_producer_field3 = operator0_endpoint9_field3;
assign endpoint_i0_p9_c0_producer_field4 = operator0_endpoint9_field4;
assign endpoint_i0_p9_c0_producer_field5 = operator0_endpoint9_field5;
assign endpoint_i0_p9_c0_producer_field6 = operator0_endpoint9_field6;
assign endpoint_i0_p9_c0_producer_field7 = operator0_endpoint9_field7;
assign endpoint_i0_p9_c0_producer_field8 = operator0_endpoint9_field8;
assign endpoint_i0_p9_c0_producer_field9 = operator0_endpoint9_field9;
assign endpoint_i0_p9_c0_producer_reserved_next = operator0_endpoint9_reserved_next;
assign endpoint_i0_p9_c0_producer_quota_next = operator0_endpoint9_quota_next;
assign endpoint_i3_p8_c0_producer_enqueue = operator3_endpoint8_enqueue;
assign endpoint_i3_p8_c0_producer_field0 = operator3_endpoint8_field0;
assign endpoint_i3_p8_c0_producer_field1 = operator3_endpoint8_field1;
assign endpoint_i3_p8_c0_producer_field2 = operator3_endpoint8_field2;
assign endpoint_i3_p8_c0_producer_field3 = operator3_endpoint8_field3;
assign endpoint_i3_p8_c0_producer_field4 = operator3_endpoint8_field4;
assign endpoint_i3_p8_c0_producer_field5 = operator3_endpoint8_field5;
assign endpoint_i3_p8_c0_producer_field6 = operator3_endpoint8_field6;
assign endpoint_i3_p8_c0_producer_field7 = operator3_endpoint8_field7;
assign endpoint_i3_p8_c0_producer_field8 = operator3_endpoint8_field8;
assign endpoint_i3_p8_c0_producer_field9 = operator3_endpoint8_field9;
assign endpoint_i3_p8_c0_producer_field10 = operator3_endpoint8_field10;
assign endpoint_i3_p8_c0_producer_field11 = operator3_endpoint8_field11;
assign endpoint_i3_p8_c0_producer_field12 = operator3_endpoint8_field12;
assign endpoint_i3_p8_c0_producer_field13 = operator3_endpoint8_field13;
assign endpoint_i3_p8_c0_producer_field14 = operator3_endpoint8_field14;
assign endpoint_i6_p6_c0_producer_quota = operator6_endpoint6_quota;
assign endpoint_i6_p6_c0_producer_enqueue = operator6_endpoint6_enqueue;
assign endpoint_i6_p6_c0_producer_field0 = operator6_endpoint6_field0;
assign endpoint_i4_p4_c0_producer_enqueue = operator4_endpoint4_enqueue;
assign endpoint_i4_p4_c0_producer_field0 = operator4_endpoint4_field0;
assign endpoint_i6_p10_c0_producer_quota = operator6_endpoint10_quota;
assign endpoint_i6_p10_c0_producer_enqueue = operator6_endpoint10_enqueue;
assign endpoint_i6_p10_c0_producer_field0 = operator6_endpoint10_field0;
assign endpoint_i6_p11_c0_producer_quota = operator6_endpoint11_quota;
assign endpoint_i6_p11_c0_producer_enqueue = operator6_endpoint11_enqueue;
assign endpoint_i6_p11_c0_producer_field0 = operator6_endpoint11_field0;
assign endpoint_i4_p5_c0_producer_quota = operator4_endpoint5_quota;
assign endpoint_i4_p5_c0_producer_enqueue = operator4_endpoint5_enqueue;
assign endpoint_i4_p5_c0_producer_field0 = operator4_endpoint5_field0;
assign endpoint_i4_p6_c0_producer_reserved = operator4_endpoint6_reserved;
assign endpoint_i4_p6_c0_producer_quota = operator4_endpoint6_quota;
assign endpoint_i4_p6_c0_producer_enqueue = operator4_endpoint6_enqueue;
assign endpoint_i4_p6_c0_producer_field0 = operator4_endpoint6_field0;
assign endpoint_i1_p6_c0_producer_reserved = operator1_endpoint6_reserved;
assign endpoint_i1_p6_c0_producer_quota = operator1_endpoint6_quota;
assign endpoint_i1_p6_c0_producer_enqueue = operator1_endpoint6_enqueue;
assign endpoint_i1_p6_c0_producer_publication = operator1_endpoint6_publication;
assign endpoint_i1_p6_c0_producer_field0 = operator1_endpoint6_field0;
assign endpoint_i1_p6_c0_producer_field1 = operator1_endpoint6_field1;
assign endpoint_i1_p6_c0_producer_field2 = operator1_endpoint6_field2;
assign endpoint_i1_p6_c0_producer_field3 = operator1_endpoint6_field3;
assign endpoint_i1_p6_c0_producer_field4 = operator1_endpoint6_field4;
assign endpoint_i1_p6_c0_producer_field5 = operator1_endpoint6_field5;
assign endpoint_i1_p6_c0_producer_field6 = operator1_endpoint6_field6;
assign endpoint_i1_p6_c0_producer_field7 = operator1_endpoint6_field7;
assign endpoint_i1_p6_c0_producer_field8 = operator1_endpoint6_field8;
assign endpoint_i1_p6_c0_producer_field9 = operator1_endpoint6_field9;
assign endpoint_i1_p6_c0_producer_field10 = operator1_endpoint6_field10;
assign endpoint_i1_p6_c0_producer_reserved_next = operator1_endpoint6_reserved_next;
assign endpoint_i1_p6_c0_producer_quota_next = operator1_endpoint6_quota_next;
assign endpoint_i1_p7_c0_producer_reserved = operator1_endpoint7_reserved;
assign endpoint_i1_p7_c0_producer_quota = operator1_endpoint7_quota;
assign endpoint_i1_p7_c0_producer_enqueue = operator1_endpoint7_enqueue;
assign endpoint_i1_p7_c0_producer_publication = operator1_endpoint7_publication;
assign endpoint_i1_p7_c0_producer_field0 = operator1_endpoint7_field0;
assign endpoint_i1_p7_c0_producer_field1 = operator1_endpoint7_field1;
assign endpoint_i1_p7_c0_producer_field2 = operator1_endpoint7_field2;
assign endpoint_i1_p7_c0_producer_field3 = operator1_endpoint7_field3;
assign endpoint_i1_p7_c0_producer_field4 = operator1_endpoint7_field4;
assign endpoint_i1_p7_c0_producer_field5 = operator1_endpoint7_field5;
assign endpoint_i1_p7_c0_producer_field6 = operator1_endpoint7_field6;
assign endpoint_i1_p7_c0_producer_field7 = operator1_endpoint7_field7;
assign endpoint_i1_p7_c0_producer_field8 = operator1_endpoint7_field8;
assign endpoint_i1_p7_c0_producer_field9 = operator1_endpoint7_field9;
assign endpoint_i1_p7_c0_producer_field10 = operator1_endpoint7_field10;
assign endpoint_i1_p7_c0_producer_reserved_next = operator1_endpoint7_reserved_next;
assign endpoint_i1_p7_c0_producer_quota_next = operator1_endpoint7_quota_next;
assign endpoint_i1_p8_c0_producer_reserved = operator1_endpoint8_reserved;
assign endpoint_i1_p8_c0_producer_quota = operator1_endpoint8_quota;
assign endpoint_i1_p8_c0_producer_enqueue = operator1_endpoint8_enqueue;
assign endpoint_i1_p8_c0_producer_publication = operator1_endpoint8_publication;
assign endpoint_i1_p8_c0_producer_field0 = operator1_endpoint8_field0;
assign endpoint_i1_p8_c0_producer_field1 = operator1_endpoint8_field1;
assign endpoint_i1_p8_c0_producer_field2 = operator1_endpoint8_field2;
assign endpoint_i1_p8_c0_producer_field3 = operator1_endpoint8_field3;
assign endpoint_i1_p8_c0_producer_field4 = operator1_endpoint8_field4;
assign endpoint_i1_p8_c0_producer_field5 = operator1_endpoint8_field5;
assign endpoint_i1_p8_c0_producer_field6 = operator1_endpoint8_field6;
assign endpoint_i1_p8_c0_producer_field7 = operator1_endpoint8_field7;
assign endpoint_i1_p8_c0_producer_field8 = operator1_endpoint8_field8;
assign endpoint_i1_p8_c0_producer_field9 = operator1_endpoint8_field9;
assign endpoint_i1_p8_c0_producer_reserved_next = operator1_endpoint8_reserved_next;
assign endpoint_i1_p8_c0_producer_quota_next = operator1_endpoint8_quota_next;
assign endpoint_i1_p9_c0_producer_reserved = operator1_endpoint9_reserved;
assign endpoint_i1_p9_c0_producer_quota = operator1_endpoint9_quota;
assign endpoint_i1_p9_c0_producer_enqueue = operator1_endpoint9_enqueue;
assign endpoint_i1_p9_c0_producer_publication = operator1_endpoint9_publication;
assign endpoint_i1_p9_c0_producer_field0 = operator1_endpoint9_field0;
assign endpoint_i1_p9_c0_producer_field1 = operator1_endpoint9_field1;
assign endpoint_i1_p9_c0_producer_field2 = operator1_endpoint9_field2;
assign endpoint_i1_p9_c0_producer_field3 = operator1_endpoint9_field3;
assign endpoint_i1_p9_c0_producer_field4 = operator1_endpoint9_field4;
assign endpoint_i1_p9_c0_producer_field5 = operator1_endpoint9_field5;
assign endpoint_i1_p9_c0_producer_field6 = operator1_endpoint9_field6;
assign endpoint_i1_p9_c0_producer_field7 = operator1_endpoint9_field7;
assign endpoint_i1_p9_c0_producer_field8 = operator1_endpoint9_field8;
assign endpoint_i1_p9_c0_producer_field9 = operator1_endpoint9_field9;
assign endpoint_i1_p9_c0_producer_reserved_next = operator1_endpoint9_reserved_next;
assign endpoint_i1_p9_c0_producer_quota_next = operator1_endpoint9_quota_next;
assign endpoint_i4_p8_c0_producer_enqueue = operator4_endpoint8_enqueue;
assign endpoint_i4_p8_c0_producer_field0 = operator4_endpoint8_field0;
assign endpoint_i4_p8_c0_producer_field1 = operator4_endpoint8_field1;
assign endpoint_i4_p8_c0_producer_field2 = operator4_endpoint8_field2;
assign endpoint_i4_p8_c0_producer_field3 = operator4_endpoint8_field3;
assign endpoint_i4_p8_c0_producer_field4 = operator4_endpoint8_field4;
assign endpoint_i4_p8_c0_producer_field5 = operator4_endpoint8_field5;
assign endpoint_i4_p8_c0_producer_field6 = operator4_endpoint8_field6;
assign endpoint_i4_p8_c0_producer_field7 = operator4_endpoint8_field7;
assign endpoint_i4_p8_c0_producer_field8 = operator4_endpoint8_field8;
assign endpoint_i4_p8_c0_producer_field9 = operator4_endpoint8_field9;
assign endpoint_i4_p8_c0_producer_field10 = operator4_endpoint8_field10;
assign endpoint_i4_p8_c0_producer_field11 = operator4_endpoint8_field11;
assign endpoint_i4_p8_c0_producer_field12 = operator4_endpoint8_field12;
assign endpoint_i4_p8_c0_producer_field13 = operator4_endpoint8_field13;
assign endpoint_i4_p8_c0_producer_field14 = operator4_endpoint8_field14;
assign endpoint_i6_p7_c0_producer_quota = operator6_endpoint7_quota;
assign endpoint_i6_p7_c0_producer_enqueue = operator6_endpoint7_enqueue;
assign endpoint_i6_p7_c0_producer_field0 = operator6_endpoint7_field0;
assign endpoint_i5_p3_c0_producer_enqueue = operator5_endpoint3_enqueue;
assign endpoint_i5_p3_c0_producer_field0 = operator5_endpoint3_field0;
assign endpoint_i6_p12_c0_producer_quota = operator6_endpoint12_quota;
assign endpoint_i6_p12_c0_producer_enqueue = operator6_endpoint12_enqueue;
assign endpoint_i6_p12_c0_producer_field0 = operator6_endpoint12_field0;
assign endpoint_i6_p13_c0_producer_quota = operator6_endpoint13_quota;
assign endpoint_i6_p13_c0_producer_enqueue = operator6_endpoint13_enqueue;
assign endpoint_i6_p13_c0_producer_field0 = operator6_endpoint13_field0;
assign endpoint_i5_p4_c0_producer_quota = operator5_endpoint4_quota;
assign endpoint_i5_p4_c0_producer_enqueue = operator5_endpoint4_enqueue;
assign endpoint_i5_p4_c0_producer_field0 = operator5_endpoint4_field0;
assign endpoint_i5_p5_c0_producer_reserved = operator5_endpoint5_reserved;
assign endpoint_i5_p5_c0_producer_quota = operator5_endpoint5_quota;
assign endpoint_i5_p5_c0_producer_enqueue = operator5_endpoint5_enqueue;
assign endpoint_i5_p5_c0_producer_field0 = operator5_endpoint5_field0;
assign endpoint_i2_p6_c0_producer_reserved = operator2_endpoint6_reserved;
assign endpoint_i2_p6_c0_producer_quota = operator2_endpoint6_quota;
assign endpoint_i2_p6_c0_producer_enqueue = operator2_endpoint6_enqueue;
assign endpoint_i2_p6_c0_producer_publication = operator2_endpoint6_publication;
assign endpoint_i2_p6_c0_producer_field0 = operator2_endpoint6_field0;
assign endpoint_i2_p6_c0_producer_field1 = operator2_endpoint6_field1;
assign endpoint_i2_p6_c0_producer_field2 = operator2_endpoint6_field2;
assign endpoint_i2_p6_c0_producer_field3 = operator2_endpoint6_field3;
assign endpoint_i2_p6_c0_producer_field4 = operator2_endpoint6_field4;
assign endpoint_i2_p6_c0_producer_field5 = operator2_endpoint6_field5;
assign endpoint_i2_p6_c0_producer_field6 = operator2_endpoint6_field6;
assign endpoint_i2_p6_c0_producer_field7 = operator2_endpoint6_field7;
assign endpoint_i2_p6_c0_producer_field8 = operator2_endpoint6_field8;
assign endpoint_i2_p6_c0_producer_field9 = operator2_endpoint6_field9;
assign endpoint_i2_p6_c0_producer_field10 = operator2_endpoint6_field10;
assign endpoint_i2_p6_c0_producer_reserved_next = operator2_endpoint6_reserved_next;
assign endpoint_i2_p6_c0_producer_quota_next = operator2_endpoint6_quota_next;
assign endpoint_i2_p7_c0_producer_reserved = operator2_endpoint7_reserved;
assign endpoint_i2_p7_c0_producer_quota = operator2_endpoint7_quota;
assign endpoint_i2_p7_c0_producer_enqueue = operator2_endpoint7_enqueue;
assign endpoint_i2_p7_c0_producer_publication = operator2_endpoint7_publication;
assign endpoint_i2_p7_c0_producer_field0 = operator2_endpoint7_field0;
assign endpoint_i2_p7_c0_producer_field1 = operator2_endpoint7_field1;
assign endpoint_i2_p7_c0_producer_field2 = operator2_endpoint7_field2;
assign endpoint_i2_p7_c0_producer_field3 = operator2_endpoint7_field3;
assign endpoint_i2_p7_c0_producer_field4 = operator2_endpoint7_field4;
assign endpoint_i2_p7_c0_producer_field5 = operator2_endpoint7_field5;
assign endpoint_i2_p7_c0_producer_field6 = operator2_endpoint7_field6;
assign endpoint_i2_p7_c0_producer_field7 = operator2_endpoint7_field7;
assign endpoint_i2_p7_c0_producer_field8 = operator2_endpoint7_field8;
assign endpoint_i2_p7_c0_producer_field9 = operator2_endpoint7_field9;
assign endpoint_i2_p7_c0_producer_field10 = operator2_endpoint7_field10;
assign endpoint_i2_p7_c0_producer_reserved_next = operator2_endpoint7_reserved_next;
assign endpoint_i2_p7_c0_producer_quota_next = operator2_endpoint7_quota_next;
assign endpoint_i2_p8_c0_producer_reserved = operator2_endpoint8_reserved;
assign endpoint_i2_p8_c0_producer_quota = operator2_endpoint8_quota;
assign endpoint_i2_p8_c0_producer_enqueue = operator2_endpoint8_enqueue;
assign endpoint_i2_p8_c0_producer_publication = operator2_endpoint8_publication;
assign endpoint_i2_p8_c0_producer_field0 = operator2_endpoint8_field0;
assign endpoint_i2_p8_c0_producer_field1 = operator2_endpoint8_field1;
assign endpoint_i2_p8_c0_producer_field2 = operator2_endpoint8_field2;
assign endpoint_i2_p8_c0_producer_field3 = operator2_endpoint8_field3;
assign endpoint_i2_p8_c0_producer_field4 = operator2_endpoint8_field4;
assign endpoint_i2_p8_c0_producer_field5 = operator2_endpoint8_field5;
assign endpoint_i2_p8_c0_producer_field6 = operator2_endpoint8_field6;
assign endpoint_i2_p8_c0_producer_field7 = operator2_endpoint8_field7;
assign endpoint_i2_p8_c0_producer_field8 = operator2_endpoint8_field8;
assign endpoint_i2_p8_c0_producer_field9 = operator2_endpoint8_field9;
assign endpoint_i2_p8_c0_producer_reserved_next = operator2_endpoint8_reserved_next;
assign endpoint_i2_p8_c0_producer_quota_next = operator2_endpoint8_quota_next;
assign endpoint_i2_p9_c0_producer_reserved = operator2_endpoint9_reserved;
assign endpoint_i2_p9_c0_producer_quota = operator2_endpoint9_quota;
assign endpoint_i2_p9_c0_producer_enqueue = operator2_endpoint9_enqueue;
assign endpoint_i2_p9_c0_producer_publication = operator2_endpoint9_publication;
assign endpoint_i2_p9_c0_producer_field0 = operator2_endpoint9_field0;
assign endpoint_i2_p9_c0_producer_field1 = operator2_endpoint9_field1;
assign endpoint_i2_p9_c0_producer_field2 = operator2_endpoint9_field2;
assign endpoint_i2_p9_c0_producer_field3 = operator2_endpoint9_field3;
assign endpoint_i2_p9_c0_producer_field4 = operator2_endpoint9_field4;
assign endpoint_i2_p9_c0_producer_field5 = operator2_endpoint9_field5;
assign endpoint_i2_p9_c0_producer_field6 = operator2_endpoint9_field6;
assign endpoint_i2_p9_c0_producer_field7 = operator2_endpoint9_field7;
assign endpoint_i2_p9_c0_producer_field8 = operator2_endpoint9_field8;
assign endpoint_i2_p9_c0_producer_field9 = operator2_endpoint9_field9;
assign endpoint_i2_p9_c0_producer_reserved_next = operator2_endpoint9_reserved_next;
assign endpoint_i2_p9_c0_producer_quota_next = operator2_endpoint9_quota_next;
assign endpoint_i5_p6_c0_producer_enqueue = operator5_endpoint6_enqueue;
assign endpoint_i5_p6_c0_producer_field0 = operator5_endpoint6_field0;
assign endpoint_i5_p6_c0_producer_field1 = operator5_endpoint6_field1;
assign endpoint_i5_p6_c0_producer_field2 = operator5_endpoint6_field2;
assign endpoint_i5_p6_c0_producer_field3 = operator5_endpoint6_field3;
assign endpoint_i5_p6_c0_producer_field4 = operator5_endpoint6_field4;
assign endpoint_i5_p6_c0_producer_field5 = operator5_endpoint6_field5;
assign endpoint_i5_p6_c0_producer_field6 = operator5_endpoint6_field6;
assign endpoint_i5_p6_c0_producer_field7 = operator5_endpoint6_field7;
assign endpoint_i5_p6_c0_producer_field8 = operator5_endpoint6_field8;
assign endpoint_i5_p6_c0_producer_field9 = operator5_endpoint6_field9;
assign endpoint_i5_p6_c0_producer_field10 = operator5_endpoint6_field10;
assign endpoint_i5_p6_c0_producer_field11 = operator5_endpoint6_field11;
assign endpoint_i5_p6_c0_producer_field12 = operator5_endpoint6_field12;
assign endpoint_i5_p6_c0_producer_field13 = operator5_endpoint6_field13;
assign endpoint_i5_p6_c0_producer_field14 = operator5_endpoint6_field14;
assign endpoint_i3_p7_c0_producer_quota = operator3_endpoint7_quota;
assign endpoint_i3_p7_c0_producer_enqueue = operator3_endpoint7_enqueue;
assign endpoint_i3_p7_c0_producer_field0 = operator3_endpoint7_field0;
assign endpoint_i4_p7_c0_producer_quota = operator4_endpoint7_quota;
assign endpoint_i4_p7_c0_producer_enqueue = operator4_endpoint7_enqueue;
assign endpoint_i4_p7_c0_producer_field0 = operator4_endpoint7_field0;
assign endpoint_i6_p16_c0_producer_quota = operator6_endpoint16_quota;
assign endpoint_i6_p16_c0_producer_enqueue = operator6_endpoint16_enqueue;
assign endpoint_i6_p16_c0_producer_field0 = operator6_endpoint16_field0;
assign endpoint_i6_p16_c0_producer_field1 = operator6_endpoint16_field1;
assign endpoint_i6_p16_c0_producer_field2 = operator6_endpoint16_field2;
assign endpoint_i6_p16_c0_producer_field3 = operator6_endpoint16_field3;
assign endpoint_i6_p16_c0_producer_field4 = operator6_endpoint16_field4;
assign endpoint_i6_p16_c0_producer_field5 = operator6_endpoint16_field5;
assign endpoint_i6_p16_c0_producer_field6 = operator6_endpoint16_field6;
assign endpoint_i6_p16_c0_producer_field7 = operator6_endpoint16_field7;
assign endpoint_i6_p16_c0_producer_field8 = operator6_endpoint16_field8;
assign endpoint_i6_p16_c0_producer_field9 = operator6_endpoint16_field9;
assign endpoint_i6_p16_c0_producer_field10 = operator6_endpoint16_field10;
assign endpoint_i6_p16_c0_producer_field11 = operator6_endpoint16_field11;
assign endpoint_i7_p7_c0_producer_enqueue = operator7_endpoint7_enqueue;
assign endpoint_i7_p7_c0_producer_field0 = operator7_endpoint7_field0;
assign endpoint_i6_p18_c0_producer_quota = operator6_endpoint18_quota;
assign endpoint_i6_p18_c0_producer_enqueue = operator6_endpoint18_enqueue;
assign endpoint_i6_p18_c0_producer_field0 = operator6_endpoint18_field0;
assign endpoint_i8_p2_c0_producer_quota = operator8_endpoint2_quota;
assign endpoint_i8_p2_c0_producer_enqueue = operator8_endpoint2_enqueue;
assign endpoint_i8_p2_c0_producer_field0 = operator8_endpoint2_field0;
assign endpoint_i7_p9_c0_producer_quota = operator7_endpoint9_quota;
assign endpoint_i7_p9_c0_producer_enqueue = operator7_endpoint9_enqueue;
assign endpoint_i7_p9_c0_producer_field0 = operator7_endpoint9_field0;
assign endpoint_i7_p9_c0_producer_field1 = operator7_endpoint9_field1;
assign endpoint_i7_p9_c0_producer_field2 = operator7_endpoint9_field2;
assign endpoint_i7_p9_c0_producer_field3 = operator7_endpoint9_field3;
assign endpoint_i7_p9_c0_producer_field4 = operator7_endpoint9_field4;
assign endpoint_i7_p9_c0_producer_field5 = operator7_endpoint9_field5;
assign endpoint_i7_p9_c0_producer_field6 = operator7_endpoint9_field6;
assign endpoint_i7_p9_c0_producer_field7 = operator7_endpoint9_field7;
assign endpoint_i7_p9_c0_producer_field8 = operator7_endpoint9_field8;
assign endpoint_i7_p9_c0_producer_field9 = operator7_endpoint9_field9;
assign endpoint_i3_p4_c0_peer = operator0_endpoint1_ready;
assign endpoint_i6_p8_c0_peer = operator0_endpoint2_ready;
assign endpoint_i6_p9_c0_peer = operator0_endpoint3_ready;
assign endpoint_i3_p5_c0_peer = operator0_endpoint4_ready;
assign endpoint_i3_p6_c0_peer = operator0_endpoint5_ready;
assign endpoint_i4_p4_c0_peer = operator1_endpoint1_ready;
assign endpoint_i6_p10_c0_peer = operator1_endpoint2_ready;
assign endpoint_i6_p11_c0_peer = operator1_endpoint3_ready;
assign endpoint_i4_p5_c0_peer = operator1_endpoint4_ready;
assign endpoint_i4_p6_c0_peer = operator1_endpoint5_ready;
assign endpoint_i5_p3_c0_peer = operator2_endpoint1_ready;
assign endpoint_i6_p12_c0_peer = operator2_endpoint2_ready;
assign endpoint_i6_p13_c0_peer = operator2_endpoint3_ready;
assign endpoint_i5_p4_c0_peer = operator2_endpoint4_ready;
assign endpoint_i5_p5_c0_peer = operator2_endpoint5_ready;
assign endpoint_i6_p5_c0_peer = operator3_endpoint1_ready;
assign endpoint_i0_p6_c0_peer = operator3_endpoint2_ready;
assign endpoint_i0_p7_c0_peer = operator3_endpoint3_ready;
assign endpoint_i6_p6_c0_peer = operator4_endpoint1_ready;
assign endpoint_i1_p6_c0_peer = operator4_endpoint2_ready;
assign endpoint_i1_p7_c0_peer = operator4_endpoint3_ready;
assign endpoint_i6_p7_c0_peer = operator5_endpoint0_ready;
assign endpoint_i2_p6_c0_peer = operator5_endpoint1_ready;
assign endpoint_i2_p7_c0_peer = operator5_endpoint2_ready;
assign endpoint_i3_p8_c0_peer = operator6_endpoint0_ready;
assign endpoint_i4_p8_c0_peer = operator6_endpoint1_ready;
assign endpoint_i5_p6_c0_peer = operator6_endpoint2_ready;
assign endpoint_i3_p7_c0_peer = operator6_endpoint3_ready;
assign endpoint_i4_p7_c0_peer = operator6_endpoint4_ready;
assign endpoint_i7_p7_c0_peer = operator6_endpoint17_ready;
assign endpoint_i8_p2_c0_peer = operator6_endpoint19_ready;
assign endpoint_i6_p16_c0_peer = operator7_endpoint0_ready;
assign endpoint_i0_p8_c0_peer = operator7_endpoint1_ready;
assign endpoint_i0_p9_c0_peer = operator7_endpoint2_ready;
assign endpoint_i1_p8_c0_peer = operator7_endpoint3_ready;
assign endpoint_i1_p9_c0_peer = operator7_endpoint4_ready;
assign endpoint_i2_p8_c0_peer = operator7_endpoint5_ready;
assign endpoint_i2_p9_c0_peer = operator7_endpoint6_ready;
assign endpoint_i6_p18_c0_peer = operator7_endpoint8_ready;
assign endpoint_i7_p9_c0_peer = operator8_endpoint0_ready;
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
assign endpoint1_field2 = operator0_endpoint0_field2;
assign endpoint1_field3 = operator0_endpoint0_field3;
assign endpoint1_field4 = operator0_endpoint0_field4;
assign endpoint1_field5 = operator0_endpoint0_field5;
assign endpoint1_field6 = operator0_endpoint0_field6;
assign endpoint1_field7 = operator0_endpoint0_field7;
assign endpoint1_field8 = operator0_endpoint0_field8;
assign endpoint1_field9 = operator0_endpoint0_field9;
assign endpoint2_available = operator1_endpoint0_available;
assign endpoint2_handshake = operator1_endpoint0_handshake;
assign endpoint2_drained = operator1_endpoint0_drained;
assign endpoint2_valid = operator1_endpoint0_valid;
assign endpoint2_ready = operator1_endpoint0_ready;
assign endpoint2_consume = operator1_endpoint0_consume;
assign endpoint2_field0 = operator1_endpoint0_field0;
assign endpoint2_field1 = operator1_endpoint0_field1;
assign endpoint2_field2 = operator1_endpoint0_field2;
assign endpoint2_field3 = operator1_endpoint0_field3;
assign endpoint2_field4 = operator1_endpoint0_field4;
assign endpoint2_field5 = operator1_endpoint0_field5;
assign endpoint2_field6 = operator1_endpoint0_field6;
assign endpoint2_field7 = operator1_endpoint0_field7;
assign endpoint2_field8 = operator1_endpoint0_field8;
assign endpoint2_field9 = operator1_endpoint0_field9;
assign endpoint0_available = operator2_endpoint0_available;
assign endpoint0_handshake = operator2_endpoint0_handshake;
assign endpoint0_drained = operator2_endpoint0_drained;
assign endpoint0_valid = operator2_endpoint0_valid;
assign endpoint0_ready = operator2_endpoint0_ready;
assign endpoint0_consume = operator2_endpoint0_consume;
assign endpoint0_field0 = operator2_endpoint0_field0;
assign endpoint0_field1 = operator2_endpoint0_field1;
assign endpoint0_field2 = operator2_endpoint0_field2;
assign endpoint0_field3 = operator2_endpoint0_field3;
assign endpoint0_field4 = operator2_endpoint0_field4;
assign endpoint0_field5 = operator2_endpoint0_field5;
assign endpoint0_field6 = operator2_endpoint0_field6;
assign endpoint0_field7 = operator2_endpoint0_field7;
assign endpoint0_field8 = operator2_endpoint0_field8;
assign endpoint0_field9 = operator2_endpoint0_field9;
assign endpoint3_available = operator3_endpoint0_available;
assign endpoint3_handshake = operator3_endpoint0_handshake;
assign endpoint3_drained = operator3_endpoint0_drained;
assign endpoint3_valid = operator3_endpoint0_valid;
assign endpoint3_ready = operator3_endpoint0_ready;
assign endpoint3_consume = operator3_endpoint0_consume;
assign endpoint3_field0 = operator3_endpoint0_field0;
assign endpoint3_field1 = operator3_endpoint0_field1;
assign endpoint3_field2 = operator3_endpoint0_field2;
assign endpoint3_field3 = operator3_endpoint0_field3;
assign endpoint3_field4 = operator3_endpoint0_field4;
assign endpoint3_field5 = operator3_endpoint0_field5;
assign endpoint3_field6 = operator3_endpoint0_field6;
assign endpoint3_field7 = operator3_endpoint0_field7;
assign endpoint4_available = operator4_endpoint0_available;
assign endpoint4_handshake = operator4_endpoint0_handshake;
assign endpoint4_drained = operator4_endpoint0_drained;
assign endpoint4_valid = operator4_endpoint0_valid;
assign endpoint4_ready = operator4_endpoint0_ready;
assign endpoint4_consume = operator4_endpoint0_consume;
assign endpoint4_field0 = operator4_endpoint0_field0;
assign endpoint4_field1 = operator4_endpoint0_field1;
assign endpoint4_field2 = operator4_endpoint0_field2;
assign endpoint4_field3 = operator4_endpoint0_field3;
assign endpoint4_field4 = operator4_endpoint0_field4;
assign endpoint4_field5 = operator4_endpoint0_field5;
assign endpoint4_field6 = operator4_endpoint0_field6;
assign endpoint4_field7 = operator4_endpoint0_field7;
assign endpoint5_reserved = operator6_endpoint14_reserved;
assign endpoint5_quota = operator6_endpoint14_quota;
assign endpoint5_enqueue = operator6_endpoint14_enqueue;
assign endpoint5_release = operator6_endpoint14_release;
assign endpoint5_publication = operator6_endpoint14_publication;
assign endpoint5_consume = operator6_endpoint14_consume;
assign endpoint5_ready = operator6_endpoint14_ready;
assign endpoint5_field0 = operator6_endpoint14_field0;
assign endpoint6_reserved = operator6_endpoint15_reserved;
assign endpoint6_quota = operator6_endpoint15_quota;
assign endpoint6_enqueue = operator6_endpoint15_enqueue;
assign endpoint6_release = operator6_endpoint15_release;
assign endpoint6_publication = operator6_endpoint15_publication;
assign endpoint6_consume = operator6_endpoint15_consume;
assign endpoint6_ready = operator6_endpoint15_ready;
assign endpoint6_field0 = operator6_endpoint15_field0;
assign endpoint8_reserved = operator6_endpoint20_reserved;
assign endpoint8_quota = operator6_endpoint20_quota;
assign endpoint8_enqueue = operator6_endpoint20_enqueue;
assign endpoint8_release = operator6_endpoint20_release;
assign endpoint8_publication = operator6_endpoint20_publication;
assign endpoint8_consume = operator6_endpoint20_consume;
assign endpoint8_ready = operator6_endpoint20_ready;
assign endpoint8_field0 = operator6_endpoint20_field0;
assign endpoint7_reserved = operator8_endpoint1_reserved;
assign endpoint7_quota = operator8_endpoint1_quota;
assign endpoint7_enqueue = operator8_endpoint1_enqueue;
assign endpoint7_release = operator8_endpoint1_release;
assign endpoint7_publication = operator8_endpoint1_publication;
assign endpoint7_consume = operator8_endpoint1_consume;
assign endpoint7_ready = operator8_endpoint1_ready;
assign endpoint7_field0 = operator8_endpoint1_field0;
assign endpoint7_field1 = operator8_endpoint1_field1;
assign endpoint7_field2 = operator8_endpoint1_field2;
assign endpoint7_field3 = operator8_endpoint1_field3;
assign endpoint7_field4 = operator8_endpoint1_field4;
assign endpoint7_field5 = operator8_endpoint1_field5;
assign endpoint7_field6 = operator8_endpoint1_field6;
assign endpoint7_field7 = operator8_endpoint1_field7;
assign endpoint7_field8 = operator8_endpoint1_field8;
assign endpoint7_field9 = operator8_endpoint1_field9;
always @(posedge clk) begin
    if (!rst_n) service0_launch_q <= 1'd0;
    else service0_launch_q <= control_pin_launch_level;
    if (!rst_n) service1_launch_q <= 1'd0;
    else service1_launch_q <= control_pin_launch_level;
    if (!rst_n) service2_launch_q <= 1'd0;
    else service2_launch_q <= control_pin_launch_level;
    if (!rst_n) service3_launch_q <= 1'd0;
    else service3_launch_q <= control_pin_launch_level;
    if (!rst_n) service4_launch_q <= 1'd0;
    else service4_launch_q <= control_pin_launch_level;
    if (!rst_n) service5_launch_q <= 1'd0;
    else service5_launch_q <= control_pin_launch_level;
    if (!rst_n) service6_launch_q <= 1'd0;
    else service6_launch_q <= control_pin_launch_level;
    if (!rst_n) service7_launch_q <= 1'd0;
    else service7_launch_q <= control_pin_launch_level;
    if (!rst_n) service8_launch_q <= 1'd0;
    else service8_launch_q <= control_pin_launch_level;
end

endmodule
