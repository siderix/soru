// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f16_d1000000017_service0_start (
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
    output stream_pin_endpoint1_available,
    output stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    output stream_pin_endpoint1_drained,
    output stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    input stream_pin_endpoint1_peer,
    output [31:0] stream_pin_endpoint1_field0,
    input [31:0] stream_pin_endpoint1_ingress0,
    output stream_pin_endpoint2_available,
    output stream_pin_endpoint2_handshake,
    output stream_pin_endpoint2_consume,
    output stream_pin_endpoint2_drained,
    output stream_pin_endpoint2_valid,
    output stream_pin_endpoint2_ready,
    input stream_pin_endpoint2_peer,
    output [7:0] stream_pin_endpoint2_field0,
    input [7:0] stream_pin_endpoint2_ingress0,
    output stream_pin_endpoint4_available,
    output stream_pin_endpoint4_handshake,
    output stream_pin_endpoint4_consume,
    output stream_pin_endpoint4_drained,
    output stream_pin_endpoint4_valid,
    output stream_pin_endpoint4_ready,
    input stream_pin_endpoint4_peer,
    output [31:0] stream_pin_endpoint4_field0,
    input [31:0] stream_pin_endpoint4_ingress0,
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
    input stream_pin_endpoint6_available_next,
    output stream_pin_endpoint6_reserved_next,
    output stream_pin_endpoint6_quota_next,
    output [31:0] stream_pin_endpoint6_field0,
    output [31:0] stream_pin_endpoint6_field1,
    output [31:0] stream_pin_endpoint6_field2,
    output [31:0] stream_pin_endpoint6_field3,
    output [31:0] stream_pin_endpoint6_field4,
    output [31:0] stream_pin_endpoint6_field5,
    output [31:0] stream_pin_endpoint6_field6,
    output [31:0] stream_pin_endpoint6_field7,
    output [31:0] stream_pin_endpoint6_field8,
    output [31:0] stream_pin_endpoint6_field9,
    output [31:0] stream_pin_endpoint6_field10,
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
    input stream_pin_endpoint8_available_next,
    output stream_pin_endpoint8_reserved_next,
    output stream_pin_endpoint8_quota_next,
    output [31:0] stream_pin_endpoint8_field0,
    output [31:0] stream_pin_endpoint8_field1,
    output [31:0] stream_pin_endpoint8_field2,
    output [31:0] stream_pin_endpoint8_field3,
    output [31:0] stream_pin_endpoint8_field4,
    output [31:0] stream_pin_endpoint8_field5,
    output [31:0] stream_pin_endpoint8_field6,
    output [31:0] stream_pin_endpoint8_field7,
    output [31:0] stream_pin_endpoint8_field8,
    output stream_pin_endpoint8_field9,
    output stream_pin_endpoint3_available,
    output stream_pin_endpoint3_handshake,
    output stream_pin_endpoint3_consume,
    output stream_pin_endpoint3_drained,
    output stream_pin_endpoint3_valid,
    output stream_pin_endpoint3_ready,
    input stream_pin_endpoint3_peer,
    output [7:0] stream_pin_endpoint3_field0,
    input [7:0] stream_pin_endpoint3_ingress0,
    output stream_pin_endpoint5_available,
    output stream_pin_endpoint5_handshake,
    output stream_pin_endpoint5_consume,
    output stream_pin_endpoint5_drained,
    output stream_pin_endpoint5_valid,
    output stream_pin_endpoint5_ready,
    input stream_pin_endpoint5_peer,
    output [31:0] stream_pin_endpoint5_field0,
    input [31:0] stream_pin_endpoint5_ingress0,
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
    input stream_pin_endpoint7_offer_credit,
    input stream_pin_endpoint7_available_next,
    output stream_pin_endpoint7_reserved_next,
    output stream_pin_endpoint7_quota_next,
    output [31:0] stream_pin_endpoint7_field0,
    output [31:0] stream_pin_endpoint7_field1,
    output [31:0] stream_pin_endpoint7_field2,
    output [31:0] stream_pin_endpoint7_field3,
    output [31:0] stream_pin_endpoint7_field4,
    output [31:0] stream_pin_endpoint7_field5,
    output [31:0] stream_pin_endpoint7_field6,
    output [31:0] stream_pin_endpoint7_field7,
    output [31:0] stream_pin_endpoint7_field8,
    output [31:0] stream_pin_endpoint7_field9,
    output [31:0] stream_pin_endpoint7_field10,
    input stream_pin_endpoint9_available,
    input stream_pin_endpoint9_handshake,
    output stream_pin_endpoint9_consume,
    input stream_pin_endpoint9_drained,
    input stream_pin_endpoint9_valid,
    output stream_pin_endpoint9_ready,
    output stream_pin_endpoint9_reserved,
    output stream_pin_endpoint9_quota,
    output stream_pin_endpoint9_enqueue,
    output stream_pin_endpoint9_release,
    output stream_pin_endpoint9_publication,
    input stream_pin_endpoint9_offer_credit,
    input stream_pin_endpoint9_available_next,
    output stream_pin_endpoint9_reserved_next,
    output stream_pin_endpoint9_quota_next,
    output [31:0] stream_pin_endpoint9_field0,
    output [31:0] stream_pin_endpoint9_field1,
    output [31:0] stream_pin_endpoint9_field2,
    output [31:0] stream_pin_endpoint9_field3,
    output [31:0] stream_pin_endpoint9_field4,
    output [31:0] stream_pin_endpoint9_field5,
    output [31:0] stream_pin_endpoint9_field6,
    output [31:0] stream_pin_endpoint9_field7,
    output [31:0] stream_pin_endpoint9_field8,
    output stream_pin_endpoint9_field9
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
    string siderix_stream_input;
    string siderix_stream_assignment;
    string siderix_stream_start0;
    string siderix_stream_start1;
    string siderix_stream_commands0;
    string siderix_stream_commands1;
    string siderix_stream_status0;
    string siderix_stream_status1;
    string siderix_stream_output0;
    string siderix_stream_output1;
    `endif
    (* DONT_TOUCH = "TRUE" *)
reg service0_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service1_launch_q = 1'd0;
(* DONT_TOUCH = "TRUE" *)
reg service2_launch_q = 1'd0;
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
wire endpoint1_available;
wire endpoint1_handshake;
wire endpoint1_drained;
wire endpoint1_valid;
wire endpoint1_ready;
wire endpoint1_consume;
wire [31:0] endpoint1_field0;
wire endpoint2_available;
wire endpoint2_handshake;
wire endpoint2_drained;
wire endpoint2_valid;
wire endpoint2_ready;
wire endpoint2_consume;
wire [7:0] endpoint2_field0;
wire endpoint4_available;
wire endpoint4_handshake;
wire endpoint4_drained;
wire endpoint4_valid;
wire endpoint4_ready;
wire endpoint4_consume;
wire [31:0] endpoint4_field0;
wire endpoint6_reserved;
wire endpoint6_quota;
wire endpoint6_enqueue;
wire endpoint6_release;
wire endpoint6_publication;
wire endpoint6_reserved_next;
wire endpoint6_quota_next;
wire endpoint6_consume;
wire endpoint6_ready;
wire [31:0] endpoint6_field0;
wire [31:0] endpoint6_field1;
wire [31:0] endpoint6_field2;
wire [31:0] endpoint6_field3;
wire [31:0] endpoint6_field4;
wire [31:0] endpoint6_field5;
wire [31:0] endpoint6_field6;
wire [31:0] endpoint6_field7;
wire [31:0] endpoint6_field8;
wire [31:0] endpoint6_field9;
wire [31:0] endpoint6_field10;
wire endpoint8_reserved;
wire endpoint8_quota;
wire endpoint8_enqueue;
wire endpoint8_release;
wire endpoint8_publication;
wire endpoint8_reserved_next;
wire endpoint8_quota_next;
wire endpoint8_consume;
wire endpoint8_ready;
wire [31:0] endpoint8_field0;
wire [31:0] endpoint8_field1;
wire [31:0] endpoint8_field2;
wire [31:0] endpoint8_field3;
wire [31:0] endpoint8_field4;
wire [31:0] endpoint8_field5;
wire [31:0] endpoint8_field6;
wire [31:0] endpoint8_field7;
wire [31:0] endpoint8_field8;
wire endpoint8_field9;
wire endpoint3_available;
wire endpoint3_handshake;
wire endpoint3_drained;
wire endpoint3_valid;
wire endpoint3_ready;
wire endpoint3_consume;
wire [7:0] endpoint3_field0;
wire endpoint5_available;
wire endpoint5_handshake;
wire endpoint5_drained;
wire endpoint5_valid;
wire endpoint5_ready;
wire endpoint5_consume;
wire [31:0] endpoint5_field0;
wire endpoint7_reserved;
wire endpoint7_quota;
wire endpoint7_enqueue;
wire endpoint7_release;
wire endpoint7_publication;
wire endpoint7_reserved_next;
wire endpoint7_quota_next;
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
wire [31:0] endpoint7_field9;
wire [31:0] endpoint7_field10;
wire endpoint9_reserved;
wire endpoint9_quota;
wire endpoint9_enqueue;
wire endpoint9_release;
wire endpoint9_publication;
wire endpoint9_reserved_next;
wire endpoint9_quota_next;
wire endpoint9_consume;
wire endpoint9_ready;
wire [31:0] endpoint9_field0;
wire [31:0] endpoint9_field1;
wire [31:0] endpoint9_field2;
wire [31:0] endpoint9_field3;
wire [31:0] endpoint9_field4;
wire [31:0] endpoint9_field5;
wire [31:0] endpoint9_field6;
wire [31:0] endpoint9_field7;
wire [31:0] endpoint9_field8;
wire endpoint9_field9;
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
assign stream_pin_endpoint2_available = endpoint2_available;
assign stream_pin_endpoint2_handshake = endpoint2_handshake;
assign stream_pin_endpoint2_consume = endpoint2_consume;
assign stream_pin_endpoint2_drained = endpoint2_drained;
assign stream_pin_endpoint2_valid = endpoint2_valid;
assign stream_pin_endpoint2_ready = endpoint2_ready;
assign stream_pin_endpoint2_field0 = endpoint2_field0;
assign stream_pin_endpoint4_available = endpoint4_available;
assign stream_pin_endpoint4_handshake = endpoint4_handshake;
assign stream_pin_endpoint4_consume = endpoint4_consume;
assign stream_pin_endpoint4_drained = endpoint4_drained;
assign stream_pin_endpoint4_valid = endpoint4_valid;
assign stream_pin_endpoint4_ready = endpoint4_ready;
assign stream_pin_endpoint4_field0 = endpoint4_field0;
assign stream_pin_endpoint6_consume = endpoint6_consume;
assign stream_pin_endpoint6_ready = endpoint6_ready;
assign stream_pin_endpoint6_reserved = endpoint6_reserved;
assign stream_pin_endpoint6_quota = endpoint6_quota;
assign stream_pin_endpoint6_enqueue = endpoint6_enqueue;
assign stream_pin_endpoint6_release = endpoint6_release;
assign stream_pin_endpoint6_publication = endpoint6_publication;
assign stream_pin_endpoint6_reserved_next = endpoint6_reserved_next;
assign stream_pin_endpoint6_quota_next = endpoint6_quota_next;
assign stream_pin_endpoint6_field0 = endpoint6_field0;
assign stream_pin_endpoint6_field1 = endpoint6_field1;
assign stream_pin_endpoint6_field2 = endpoint6_field2;
assign stream_pin_endpoint6_field3 = endpoint6_field3;
assign stream_pin_endpoint6_field4 = endpoint6_field4;
assign stream_pin_endpoint6_field5 = endpoint6_field5;
assign stream_pin_endpoint6_field6 = endpoint6_field6;
assign stream_pin_endpoint6_field7 = endpoint6_field7;
assign stream_pin_endpoint6_field8 = endpoint6_field8;
assign stream_pin_endpoint6_field9 = endpoint6_field9;
assign stream_pin_endpoint6_field10 = endpoint6_field10;
assign stream_pin_endpoint8_consume = endpoint8_consume;
assign stream_pin_endpoint8_ready = endpoint8_ready;
assign stream_pin_endpoint8_reserved = endpoint8_reserved;
assign stream_pin_endpoint8_quota = endpoint8_quota;
assign stream_pin_endpoint8_enqueue = endpoint8_enqueue;
assign stream_pin_endpoint8_release = endpoint8_release;
assign stream_pin_endpoint8_publication = endpoint8_publication;
assign stream_pin_endpoint8_reserved_next = endpoint8_reserved_next;
assign stream_pin_endpoint8_quota_next = endpoint8_quota_next;
assign stream_pin_endpoint8_field0 = endpoint8_field0;
assign stream_pin_endpoint8_field1 = endpoint8_field1;
assign stream_pin_endpoint8_field2 = endpoint8_field2;
assign stream_pin_endpoint8_field3 = endpoint8_field3;
assign stream_pin_endpoint8_field4 = endpoint8_field4;
assign stream_pin_endpoint8_field5 = endpoint8_field5;
assign stream_pin_endpoint8_field6 = endpoint8_field6;
assign stream_pin_endpoint8_field7 = endpoint8_field7;
assign stream_pin_endpoint8_field8 = endpoint8_field8;
assign stream_pin_endpoint8_field9 = endpoint8_field9;
assign stream_pin_endpoint3_available = endpoint3_available;
assign stream_pin_endpoint3_handshake = endpoint3_handshake;
assign stream_pin_endpoint3_consume = endpoint3_consume;
assign stream_pin_endpoint3_drained = endpoint3_drained;
assign stream_pin_endpoint3_valid = endpoint3_valid;
assign stream_pin_endpoint3_ready = endpoint3_ready;
assign stream_pin_endpoint3_field0 = endpoint3_field0;
assign stream_pin_endpoint5_available = endpoint5_available;
assign stream_pin_endpoint5_handshake = endpoint5_handshake;
assign stream_pin_endpoint5_consume = endpoint5_consume;
assign stream_pin_endpoint5_drained = endpoint5_drained;
assign stream_pin_endpoint5_valid = endpoint5_valid;
assign stream_pin_endpoint5_ready = endpoint5_ready;
assign stream_pin_endpoint5_field0 = endpoint5_field0;
assign stream_pin_endpoint7_consume = endpoint7_consume;
assign stream_pin_endpoint7_ready = endpoint7_ready;
assign stream_pin_endpoint7_reserved = endpoint7_reserved;
assign stream_pin_endpoint7_quota = endpoint7_quota;
assign stream_pin_endpoint7_enqueue = endpoint7_enqueue;
assign stream_pin_endpoint7_release = endpoint7_release;
assign stream_pin_endpoint7_publication = endpoint7_publication;
assign stream_pin_endpoint7_reserved_next = endpoint7_reserved_next;
assign stream_pin_endpoint7_quota_next = endpoint7_quota_next;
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
assign stream_pin_endpoint7_field10 = endpoint7_field10;
assign stream_pin_endpoint9_consume = endpoint9_consume;
assign stream_pin_endpoint9_ready = endpoint9_ready;
assign stream_pin_endpoint9_reserved = endpoint9_reserved;
assign stream_pin_endpoint9_quota = endpoint9_quota;
assign stream_pin_endpoint9_enqueue = endpoint9_enqueue;
assign stream_pin_endpoint9_release = endpoint9_release;
assign stream_pin_endpoint9_publication = endpoint9_publication;
assign stream_pin_endpoint9_reserved_next = endpoint9_reserved_next;
assign stream_pin_endpoint9_quota_next = endpoint9_quota_next;
assign stream_pin_endpoint9_field0 = endpoint9_field0;
assign stream_pin_endpoint9_field1 = endpoint9_field1;
assign stream_pin_endpoint9_field2 = endpoint9_field2;
assign stream_pin_endpoint9_field3 = endpoint9_field3;
assign stream_pin_endpoint9_field4 = endpoint9_field4;
assign stream_pin_endpoint9_field5 = endpoint9_field5;
assign stream_pin_endpoint9_field6 = endpoint9_field6;
assign stream_pin_endpoint9_field7 = endpoint9_field7;
assign stream_pin_endpoint9_field8 = endpoint9_field8;
assign stream_pin_endpoint9_field9 = endpoint9_field9;
wire endpoint_i0_p2_c0_producer_reserved;
wire endpoint_i0_p2_c0_producer_enqueue;
wire [31:0] endpoint_i0_p2_c0_producer_field0;
wire [31:0] endpoint_i0_p2_c0_producer_field1;
wire [31:0] endpoint_i0_p2_c0_producer_field2;
wire [31:0] endpoint_i0_p2_c0_producer_field3;
wire [31:0] endpoint_i0_p2_c0_producer_field4;
wire [31:0] endpoint_i0_p2_c0_producer_field5;
wire [31:0] endpoint_i0_p2_c0_producer_field6;
wire [31:0] endpoint_i0_p2_c0_producer_field7;
wire [31:0] endpoint_i0_p2_c0_producer_field8;
wire endpoint_i0_p2_c0_producer_field9;
wire endpoint_i0_p3_c0_producer_reserved;
wire endpoint_i0_p3_c0_producer_enqueue;
wire [31:0] endpoint_i0_p3_c0_producer_field0;
wire [31:0] endpoint_i0_p3_c0_producer_field1;
wire [31:0] endpoint_i0_p3_c0_producer_field2;
wire [31:0] endpoint_i0_p3_c0_producer_field3;
wire [31:0] endpoint_i0_p3_c0_producer_field4;
wire [31:0] endpoint_i0_p3_c0_producer_field5;
wire [31:0] endpoint_i0_p3_c0_producer_field6;
wire [31:0] endpoint_i0_p3_c0_producer_field7;
wire [31:0] endpoint_i0_p3_c0_producer_field8;
wire endpoint_i0_p3_c0_producer_field9;
wire endpoint_i0_p2_c0_peer;
wire endpoint_i0_p3_c0_peer;
wire endpoint_i0_p2_c0_handshake;
wire endpoint_i0_p2_c0_enqueue = endpoint_i0_p2_c0_producer_enqueue;
wire endpoint_i0_p2_c0_drained = (!endpoint_i0_p2_c0_producer_reserved);
wire [31:0] endpoint_i0_p2_c0_enqueue_field0 = endpoint_i0_p2_c0_producer_field0;
wire [31:0] endpoint_i0_p2_c0_enqueue_field1 = endpoint_i0_p2_c0_producer_field1;
wire [31:0] endpoint_i0_p2_c0_enqueue_field2 = endpoint_i0_p2_c0_producer_field2;
wire [31:0] endpoint_i0_p2_c0_enqueue_field3 = endpoint_i0_p2_c0_producer_field3;
wire [31:0] endpoint_i0_p2_c0_enqueue_field4 = endpoint_i0_p2_c0_producer_field4;
wire [31:0] endpoint_i0_p2_c0_enqueue_field5 = endpoint_i0_p2_c0_producer_field5;
wire [31:0] endpoint_i0_p2_c0_enqueue_field6 = endpoint_i0_p2_c0_producer_field6;
wire [31:0] endpoint_i0_p2_c0_enqueue_field7 = endpoint_i0_p2_c0_producer_field7;
wire [31:0] endpoint_i0_p2_c0_enqueue_field8 = endpoint_i0_p2_c0_producer_field8;
wire endpoint_i0_p2_c0_enqueue_field9 = endpoint_i0_p2_c0_producer_field9;
wire endpoint_i0_p3_c0_handshake;
wire endpoint_i0_p3_c0_enqueue = endpoint_i0_p3_c0_producer_enqueue;
wire endpoint_i0_p3_c0_drained = (!endpoint_i0_p3_c0_producer_reserved);
wire [31:0] endpoint_i0_p3_c0_enqueue_field0 = endpoint_i0_p3_c0_producer_field0;
wire [31:0] endpoint_i0_p3_c0_enqueue_field1 = endpoint_i0_p3_c0_producer_field1;
wire [31:0] endpoint_i0_p3_c0_enqueue_field2 = endpoint_i0_p3_c0_producer_field2;
wire [31:0] endpoint_i0_p3_c0_enqueue_field3 = endpoint_i0_p3_c0_producer_field3;
wire [31:0] endpoint_i0_p3_c0_enqueue_field4 = endpoint_i0_p3_c0_producer_field4;
wire [31:0] endpoint_i0_p3_c0_enqueue_field5 = endpoint_i0_p3_c0_producer_field5;
wire [31:0] endpoint_i0_p3_c0_enqueue_field6 = endpoint_i0_p3_c0_producer_field6;
wire [31:0] endpoint_i0_p3_c0_enqueue_field7 = endpoint_i0_p3_c0_producer_field7;
wire [31:0] endpoint_i0_p3_c0_enqueue_field8 = endpoint_i0_p3_c0_producer_field8;
wire endpoint_i0_p3_c0_enqueue_field9 = endpoint_i0_p3_c0_producer_field9;
wire [31:0] endpoint_i0_p2_c0_field0;
wire [31:0] endpoint_i0_p2_c0_field1;
wire [31:0] endpoint_i0_p2_c0_field2;
wire [31:0] endpoint_i0_p2_c0_field3;
wire [31:0] endpoint_i0_p2_c0_field4;
wire [31:0] endpoint_i0_p2_c0_field5;
wire [31:0] endpoint_i0_p2_c0_field6;
wire [31:0] endpoint_i0_p2_c0_field7;
wire [31:0] endpoint_i0_p2_c0_field8;
wire endpoint_i0_p2_c0_field9;
wire endpoint_i0_p2_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(289),
    .DEPTH(1),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint0_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p2_c0_enqueue),
    .pop(endpoint_i0_p2_c0_handshake),
    .din({endpoint_i0_p2_c0_enqueue_field9, endpoint_i0_p2_c0_enqueue_field8, endpoint_i0_p2_c0_enqueue_field7, endpoint_i0_p2_c0_enqueue_field6, endpoint_i0_p2_c0_enqueue_field5, endpoint_i0_p2_c0_enqueue_field4, endpoint_i0_p2_c0_enqueue_field3, endpoint_i0_p2_c0_enqueue_field2, endpoint_i0_p2_c0_enqueue_field1, endpoint_i0_p2_c0_enqueue_field0}),
    .dout({endpoint_i0_p2_c0_field9, endpoint_i0_p2_c0_field8, endpoint_i0_p2_c0_field7, endpoint_i0_p2_c0_field6, endpoint_i0_p2_c0_field5, endpoint_i0_p2_c0_field4, endpoint_i0_p2_c0_field3, endpoint_i0_p2_c0_field2, endpoint_i0_p2_c0_field1, endpoint_i0_p2_c0_field0}),
    .occupancy(endpoint_i0_p2_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p2_c0_enqueue && !endpoint_i0_p2_c0_handshake && endpoint_i0_p2_c0_occupancy >= 1) $fatal(1, "endpoint endpoint_i0_p2_c0_occupancy overflow");
`endif
wire [31:0] endpoint_i0_p3_c0_field0;
wire [31:0] endpoint_i0_p3_c0_field1;
wire [31:0] endpoint_i0_p3_c0_field2;
wire [31:0] endpoint_i0_p3_c0_field3;
wire [31:0] endpoint_i0_p3_c0_field4;
wire [31:0] endpoint_i0_p3_c0_field5;
wire [31:0] endpoint_i0_p3_c0_field6;
wire [31:0] endpoint_i0_p3_c0_field7;
wire [31:0] endpoint_i0_p3_c0_field8;
wire endpoint_i0_p3_c0_field9;
wire endpoint_i0_p3_c0_occupancy;
siderix_kernel__siderix_fifo #(
    .DATA_W(289),
    .DEPTH(1),
    .SHOW_AHEAD(1),
    .STORAGE_STYLE("registers")
) endpoint1_storage (
    .clk(clk),
    .reset(!rst_n),
    .initialize(1'b0),
    .push(endpoint_i0_p3_c0_enqueue),
    .pop(endpoint_i0_p3_c0_handshake),
    .din({endpoint_i0_p3_c0_enqueue_field9, endpoint_i0_p3_c0_enqueue_field8, endpoint_i0_p3_c0_enqueue_field7, endpoint_i0_p3_c0_enqueue_field6, endpoint_i0_p3_c0_enqueue_field5, endpoint_i0_p3_c0_enqueue_field4, endpoint_i0_p3_c0_enqueue_field3, endpoint_i0_p3_c0_enqueue_field2, endpoint_i0_p3_c0_enqueue_field1, endpoint_i0_p3_c0_enqueue_field0}),
    .dout({endpoint_i0_p3_c0_field9, endpoint_i0_p3_c0_field8, endpoint_i0_p3_c0_field7, endpoint_i0_p3_c0_field6, endpoint_i0_p3_c0_field5, endpoint_i0_p3_c0_field4, endpoint_i0_p3_c0_field3, endpoint_i0_p3_c0_field2, endpoint_i0_p3_c0_field1, endpoint_i0_p3_c0_field0}),
    .occupancy(endpoint_i0_p3_c0_occupancy),
    .empty(),
    .full()
);
`ifndef SYNTHESIS
always @(posedge clk) if (rst_n && endpoint_i0_p3_c0_enqueue && !endpoint_i0_p3_c0_handshake && endpoint_i0_p3_c0_occupancy >= 1) $fatal(1, "endpoint endpoint_i0_p3_c0_occupancy overflow");
`endif
wire endpoint_i0_p2_c0_offer_credit = (|((2'd1 - {{1{1'b0}}, endpoint_i0_p2_c0_occupancy}) - {{1{1'b0}}, endpoint_i0_p2_c0_producer_reserved}));
assign endpoint_i0_p2_c0_handshake = (endpoint_i0_p2_c0_occupancy & endpoint_i0_p2_c0_peer);
wire endpoint_i0_p3_c0_offer_credit = (|((2'd1 - {{1{1'b0}}, endpoint_i0_p3_c0_occupancy}) - {{1{1'b0}}, endpoint_i0_p3_c0_producer_reserved}));
assign endpoint_i0_p3_c0_handshake = (endpoint_i0_p3_c0_occupancy & endpoint_i0_p3_c0_peer);
`ifdef SIDERIX_OBSERVE
assign u_rr_f17_i0.siderix_observe = siderix_observe;
assign u_rr_f17_i0.siderix_clock = siderix_clock;
assign u_rr_f17_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f17_i0.siderix_process = {siderix_process, "/0"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f17_i0.siderix_stream_input = siderix_stream_input;
always_comb u_rr_f17_i0.siderix_stream_assignment = siderix_stream_assignment;
always_comb u_rr_f17_i0.siderix_stream_slot0 = siderix_channel_origin("channel:0", siderix_process);
always_comb u_rr_f17_i0.siderix_stream_slot1 = siderix_channel_origin("channel:1", siderix_process);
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
wire [31:0] operator0_endpoint2_field3;
wire [31:0] operator0_endpoint2_field4;
wire [31:0] operator0_endpoint2_field5;
wire [31:0] operator0_endpoint2_field6;
wire [31:0] operator0_endpoint2_field7;
wire [31:0] operator0_endpoint2_field8;
wire operator0_endpoint2_field9;
wire operator0_endpoint3_consume;
wire operator0_endpoint3_ready;
wire operator0_endpoint3_reserved;
wire operator0_endpoint3_quota;
wire operator0_endpoint3_enqueue;
wire operator0_endpoint3_release;
wire operator0_endpoint3_publication;
wire [31:0] operator0_endpoint3_field0;
wire [31:0] operator0_endpoint3_field1;
wire [31:0] operator0_endpoint3_field2;
wire [31:0] operator0_endpoint3_field3;
wire [31:0] operator0_endpoint3_field4;
wire [31:0] operator0_endpoint3_field5;
wire [31:0] operator0_endpoint3_field6;
wire [31:0] operator0_endpoint3_field7;
wire [31:0] operator0_endpoint3_field8;
wire operator0_endpoint3_field9;
siderix_kernel__siderix_operator_f17_d1000000045_service0_start u_rr_f17_i0 (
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
    .stream_pin_endpoint1_available(operator0_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator0_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator0_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator0_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator0_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator0_endpoint1_ready),
    .stream_pin_endpoint1_peer(stream_pin_endpoint1_peer),
    .stream_pin_endpoint1_field0(operator0_endpoint1_field0),
    .stream_pin_endpoint1_ingress0(stream_pin_endpoint1_ingress0),
    .stream_pin_endpoint2_available(1'd1),
    .stream_pin_endpoint2_handshake(endpoint_i0_p2_c0_handshake),
    .stream_pin_endpoint2_consume(operator0_endpoint2_consume),
    .stream_pin_endpoint2_drained(endpoint_i0_p2_c0_drained),
    .stream_pin_endpoint2_valid(endpoint_i0_p2_c0_occupancy),
    .stream_pin_endpoint2_ready(operator0_endpoint2_ready),
    .stream_pin_endpoint2_reserved(operator0_endpoint2_reserved),
    .stream_pin_endpoint2_quota(operator0_endpoint2_quota),
    .stream_pin_endpoint2_enqueue(operator0_endpoint2_enqueue),
    .stream_pin_endpoint2_release(operator0_endpoint2_release),
    .stream_pin_endpoint2_publication(operator0_endpoint2_publication),
    .stream_pin_endpoint2_offer_credit(endpoint_i0_p2_c0_offer_credit),
    .stream_pin_endpoint2_field0(operator0_endpoint2_field0),
    .stream_pin_endpoint2_field1(operator0_endpoint2_field1),
    .stream_pin_endpoint2_field2(operator0_endpoint2_field2),
    .stream_pin_endpoint2_field3(operator0_endpoint2_field3),
    .stream_pin_endpoint2_field4(operator0_endpoint2_field4),
    .stream_pin_endpoint2_field5(operator0_endpoint2_field5),
    .stream_pin_endpoint2_field6(operator0_endpoint2_field6),
    .stream_pin_endpoint2_field7(operator0_endpoint2_field7),
    .stream_pin_endpoint2_field8(operator0_endpoint2_field8),
    .stream_pin_endpoint2_field9(operator0_endpoint2_field9),
    .stream_pin_endpoint3_available(1'd1),
    .stream_pin_endpoint3_handshake(endpoint_i0_p3_c0_handshake),
    .stream_pin_endpoint3_consume(operator0_endpoint3_consume),
    .stream_pin_endpoint3_drained(endpoint_i0_p3_c0_drained),
    .stream_pin_endpoint3_valid(endpoint_i0_p3_c0_occupancy),
    .stream_pin_endpoint3_ready(operator0_endpoint3_ready),
    .stream_pin_endpoint3_reserved(operator0_endpoint3_reserved),
    .stream_pin_endpoint3_quota(operator0_endpoint3_quota),
    .stream_pin_endpoint3_enqueue(operator0_endpoint3_enqueue),
    .stream_pin_endpoint3_release(operator0_endpoint3_release),
    .stream_pin_endpoint3_publication(operator0_endpoint3_publication),
    .stream_pin_endpoint3_offer_credit(endpoint_i0_p3_c0_offer_credit),
    .stream_pin_endpoint3_field0(operator0_endpoint3_field0),
    .stream_pin_endpoint3_field1(operator0_endpoint3_field1),
    .stream_pin_endpoint3_field2(operator0_endpoint3_field2),
    .stream_pin_endpoint3_field3(operator0_endpoint3_field3),
    .stream_pin_endpoint3_field4(operator0_endpoint3_field4),
    .stream_pin_endpoint3_field5(operator0_endpoint3_field5),
    .stream_pin_endpoint3_field6(operator0_endpoint3_field6),
    .stream_pin_endpoint3_field7(operator0_endpoint3_field7),
    .stream_pin_endpoint3_field8(operator0_endpoint3_field8),
    .stream_pin_endpoint3_field9(operator0_endpoint3_field9)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f17_i1.siderix_observe = siderix_observe;
assign u_rr_f17_i1.siderix_clock = siderix_clock;
assign u_rr_f17_i1.siderix_transcript = siderix_transcript;
always_comb u_rr_f17_i1.siderix_process = {siderix_process, "/1"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f17_i1.siderix_stream_input = siderix_channel_origin("channel:0", siderix_process);
always_comb u_rr_f17_i1.siderix_stream_start_body = siderix_stream_start0;
always_comb u_rr_f17_i1.siderix_stream_commands = siderix_stream_commands0;
always_comb u_rr_f17_i1.siderix_stream_status = siderix_stream_status0;
always_comb u_rr_f17_i1.siderix_stream_output = siderix_stream_output0;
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
wire [7:0] operator1_endpoint1_field0;
wire operator1_endpoint2_available;
wire operator1_endpoint2_handshake;
wire operator1_endpoint2_consume;
wire operator1_endpoint2_drained;
wire operator1_endpoint2_valid;
wire operator1_endpoint2_ready;
wire [31:0] operator1_endpoint2_field0;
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
wire [31:0] operator1_endpoint3_field8;
wire [31:0] operator1_endpoint3_field9;
wire [31:0] operator1_endpoint3_field10;
wire operator1_endpoint4_consume;
wire operator1_endpoint4_ready;
wire operator1_endpoint4_reserved;
wire operator1_endpoint4_quota;
wire operator1_endpoint4_enqueue;
wire operator1_endpoint4_release;
wire operator1_endpoint4_publication;
wire operator1_endpoint4_reserved_next;
wire operator1_endpoint4_quota_next;
wire [31:0] operator1_endpoint4_field0;
wire [31:0] operator1_endpoint4_field1;
wire [31:0] operator1_endpoint4_field2;
wire [31:0] operator1_endpoint4_field3;
wire [31:0] operator1_endpoint4_field4;
wire [31:0] operator1_endpoint4_field5;
wire [31:0] operator1_endpoint4_field6;
wire [31:0] operator1_endpoint4_field7;
wire [31:0] operator1_endpoint4_field8;
wire operator1_endpoint4_field9;
siderix_kernel__siderix_operator_f17_d1000000046_service1_start u_rr_f17_i1 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service1_launch_q),
    .stream_pin_endpoint0_available(operator1_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator1_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator1_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator1_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator1_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator1_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i0_p2_c0_occupancy),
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
    .stream_pin_endpoint0_ingress0(endpoint_i0_p2_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i0_p2_c0_field1),
    .stream_pin_endpoint0_ingress2(endpoint_i0_p2_c0_field2),
    .stream_pin_endpoint0_ingress3(endpoint_i0_p2_c0_field3),
    .stream_pin_endpoint0_ingress4(endpoint_i0_p2_c0_field4),
    .stream_pin_endpoint0_ingress5(endpoint_i0_p2_c0_field5),
    .stream_pin_endpoint0_ingress6(endpoint_i0_p2_c0_field6),
    .stream_pin_endpoint0_ingress7(endpoint_i0_p2_c0_field7),
    .stream_pin_endpoint0_ingress8(endpoint_i0_p2_c0_field8),
    .stream_pin_endpoint0_ingress9(endpoint_i0_p2_c0_field9),
    .stream_pin_endpoint1_available(operator1_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator1_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator1_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator1_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator1_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator1_endpoint1_ready),
    .stream_pin_endpoint1_peer(stream_pin_endpoint2_peer),
    .stream_pin_endpoint1_field0(operator1_endpoint1_field0),
    .stream_pin_endpoint1_ingress0(stream_pin_endpoint2_ingress0),
    .stream_pin_endpoint2_available(operator1_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator1_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator1_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator1_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator1_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator1_endpoint2_ready),
    .stream_pin_endpoint2_peer(stream_pin_endpoint4_peer),
    .stream_pin_endpoint2_field0(operator1_endpoint2_field0),
    .stream_pin_endpoint2_ingress0(stream_pin_endpoint4_ingress0),
    .stream_pin_endpoint3_available(stream_pin_endpoint6_available),
    .stream_pin_endpoint3_handshake(stream_pin_endpoint6_handshake),
    .stream_pin_endpoint3_consume(operator1_endpoint3_consume),
    .stream_pin_endpoint3_drained(stream_pin_endpoint6_drained),
    .stream_pin_endpoint3_valid(stream_pin_endpoint6_valid),
    .stream_pin_endpoint3_ready(operator1_endpoint3_ready),
    .stream_pin_endpoint3_reserved(operator1_endpoint3_reserved),
    .stream_pin_endpoint3_quota(operator1_endpoint3_quota),
    .stream_pin_endpoint3_enqueue(operator1_endpoint3_enqueue),
    .stream_pin_endpoint3_release(operator1_endpoint3_release),
    .stream_pin_endpoint3_publication(operator1_endpoint3_publication),
    .stream_pin_endpoint3_offer_credit(stream_pin_endpoint6_offer_credit),
    .stream_pin_endpoint3_available_next(stream_pin_endpoint6_available_next),
    .stream_pin_endpoint3_reserved_next(operator1_endpoint3_reserved_next),
    .stream_pin_endpoint3_quota_next(operator1_endpoint3_quota_next),
    .stream_pin_endpoint3_field0(operator1_endpoint3_field0),
    .stream_pin_endpoint3_field1(operator1_endpoint3_field1),
    .stream_pin_endpoint3_field2(operator1_endpoint3_field2),
    .stream_pin_endpoint3_field3(operator1_endpoint3_field3),
    .stream_pin_endpoint3_field4(operator1_endpoint3_field4),
    .stream_pin_endpoint3_field5(operator1_endpoint3_field5),
    .stream_pin_endpoint3_field6(operator1_endpoint3_field6),
    .stream_pin_endpoint3_field7(operator1_endpoint3_field7),
    .stream_pin_endpoint3_field8(operator1_endpoint3_field8),
    .stream_pin_endpoint3_field9(operator1_endpoint3_field9),
    .stream_pin_endpoint3_field10(operator1_endpoint3_field10),
    .stream_pin_endpoint4_available(stream_pin_endpoint8_available),
    .stream_pin_endpoint4_handshake(stream_pin_endpoint8_handshake),
    .stream_pin_endpoint4_consume(operator1_endpoint4_consume),
    .stream_pin_endpoint4_drained(stream_pin_endpoint8_drained),
    .stream_pin_endpoint4_valid(stream_pin_endpoint8_valid),
    .stream_pin_endpoint4_ready(operator1_endpoint4_ready),
    .stream_pin_endpoint4_reserved(operator1_endpoint4_reserved),
    .stream_pin_endpoint4_quota(operator1_endpoint4_quota),
    .stream_pin_endpoint4_enqueue(operator1_endpoint4_enqueue),
    .stream_pin_endpoint4_release(operator1_endpoint4_release),
    .stream_pin_endpoint4_publication(operator1_endpoint4_publication),
    .stream_pin_endpoint4_offer_credit(stream_pin_endpoint8_offer_credit),
    .stream_pin_endpoint4_available_next(stream_pin_endpoint8_available_next),
    .stream_pin_endpoint4_reserved_next(operator1_endpoint4_reserved_next),
    .stream_pin_endpoint4_quota_next(operator1_endpoint4_quota_next),
    .stream_pin_endpoint4_field0(operator1_endpoint4_field0),
    .stream_pin_endpoint4_field1(operator1_endpoint4_field1),
    .stream_pin_endpoint4_field2(operator1_endpoint4_field2),
    .stream_pin_endpoint4_field3(operator1_endpoint4_field3),
    .stream_pin_endpoint4_field4(operator1_endpoint4_field4),
    .stream_pin_endpoint4_field5(operator1_endpoint4_field5),
    .stream_pin_endpoint4_field6(operator1_endpoint4_field6),
    .stream_pin_endpoint4_field7(operator1_endpoint4_field7),
    .stream_pin_endpoint4_field8(operator1_endpoint4_field8),
    .stream_pin_endpoint4_field9(operator1_endpoint4_field9)
);
`ifdef SIDERIX_OBSERVE
assign u_rr_f17_i2.siderix_observe = siderix_observe;
assign u_rr_f17_i2.siderix_clock = siderix_clock;
assign u_rr_f17_i2.siderix_transcript = siderix_transcript;
always_comb u_rr_f17_i2.siderix_process = {siderix_process, "/2"};
`endif
`ifdef SIDERIX_OBSERVE
always_comb u_rr_f17_i2.siderix_stream_input = siderix_channel_origin("channel:1", siderix_process);
always_comb u_rr_f17_i2.siderix_stream_start_body = siderix_stream_start1;
always_comb u_rr_f17_i2.siderix_stream_commands = siderix_stream_commands1;
always_comb u_rr_f17_i2.siderix_stream_status = siderix_stream_status1;
always_comb u_rr_f17_i2.siderix_stream_output = siderix_stream_output1;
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
wire [7:0] operator2_endpoint1_field0;
wire operator2_endpoint2_available;
wire operator2_endpoint2_handshake;
wire operator2_endpoint2_consume;
wire operator2_endpoint2_drained;
wire operator2_endpoint2_valid;
wire operator2_endpoint2_ready;
wire [31:0] operator2_endpoint2_field0;
wire operator2_endpoint3_consume;
wire operator2_endpoint3_ready;
wire operator2_endpoint3_reserved;
wire operator2_endpoint3_quota;
wire operator2_endpoint3_enqueue;
wire operator2_endpoint3_release;
wire operator2_endpoint3_publication;
wire operator2_endpoint3_reserved_next;
wire operator2_endpoint3_quota_next;
wire [31:0] operator2_endpoint3_field0;
wire [31:0] operator2_endpoint3_field1;
wire [31:0] operator2_endpoint3_field2;
wire [31:0] operator2_endpoint3_field3;
wire [31:0] operator2_endpoint3_field4;
wire [31:0] operator2_endpoint3_field5;
wire [31:0] operator2_endpoint3_field6;
wire [31:0] operator2_endpoint3_field7;
wire [31:0] operator2_endpoint3_field8;
wire [31:0] operator2_endpoint3_field9;
wire [31:0] operator2_endpoint3_field10;
wire operator2_endpoint4_consume;
wire operator2_endpoint4_ready;
wire operator2_endpoint4_reserved;
wire operator2_endpoint4_quota;
wire operator2_endpoint4_enqueue;
wire operator2_endpoint4_release;
wire operator2_endpoint4_publication;
wire operator2_endpoint4_reserved_next;
wire operator2_endpoint4_quota_next;
wire [31:0] operator2_endpoint4_field0;
wire [31:0] operator2_endpoint4_field1;
wire [31:0] operator2_endpoint4_field2;
wire [31:0] operator2_endpoint4_field3;
wire [31:0] operator2_endpoint4_field4;
wire [31:0] operator2_endpoint4_field5;
wire [31:0] operator2_endpoint4_field6;
wire [31:0] operator2_endpoint4_field7;
wire [31:0] operator2_endpoint4_field8;
wire operator2_endpoint4_field9;
siderix_kernel__siderix_operator_f17_d1000000046_service2_start u_rr_f17_i2 (
    .clk(clk),
    .rst_n(rst_n),
    .control_pin_launch_level(service2_launch_q),
    .stream_pin_endpoint0_available(operator2_endpoint0_available),
    .stream_pin_endpoint0_handshake(operator2_endpoint0_handshake),
    .stream_pin_endpoint0_consume(operator2_endpoint0_consume),
    .stream_pin_endpoint0_drained(operator2_endpoint0_drained),
    .stream_pin_endpoint0_valid(operator2_endpoint0_valid),
    .stream_pin_endpoint0_ready(operator2_endpoint0_ready),
    .stream_pin_endpoint0_peer(endpoint_i0_p3_c0_occupancy),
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
    .stream_pin_endpoint0_ingress0(endpoint_i0_p3_c0_field0),
    .stream_pin_endpoint0_ingress1(endpoint_i0_p3_c0_field1),
    .stream_pin_endpoint0_ingress2(endpoint_i0_p3_c0_field2),
    .stream_pin_endpoint0_ingress3(endpoint_i0_p3_c0_field3),
    .stream_pin_endpoint0_ingress4(endpoint_i0_p3_c0_field4),
    .stream_pin_endpoint0_ingress5(endpoint_i0_p3_c0_field5),
    .stream_pin_endpoint0_ingress6(endpoint_i0_p3_c0_field6),
    .stream_pin_endpoint0_ingress7(endpoint_i0_p3_c0_field7),
    .stream_pin_endpoint0_ingress8(endpoint_i0_p3_c0_field8),
    .stream_pin_endpoint0_ingress9(endpoint_i0_p3_c0_field9),
    .stream_pin_endpoint1_available(operator2_endpoint1_available),
    .stream_pin_endpoint1_handshake(operator2_endpoint1_handshake),
    .stream_pin_endpoint1_consume(operator2_endpoint1_consume),
    .stream_pin_endpoint1_drained(operator2_endpoint1_drained),
    .stream_pin_endpoint1_valid(operator2_endpoint1_valid),
    .stream_pin_endpoint1_ready(operator2_endpoint1_ready),
    .stream_pin_endpoint1_peer(stream_pin_endpoint3_peer),
    .stream_pin_endpoint1_field0(operator2_endpoint1_field0),
    .stream_pin_endpoint1_ingress0(stream_pin_endpoint3_ingress0),
    .stream_pin_endpoint2_available(operator2_endpoint2_available),
    .stream_pin_endpoint2_handshake(operator2_endpoint2_handshake),
    .stream_pin_endpoint2_consume(operator2_endpoint2_consume),
    .stream_pin_endpoint2_drained(operator2_endpoint2_drained),
    .stream_pin_endpoint2_valid(operator2_endpoint2_valid),
    .stream_pin_endpoint2_ready(operator2_endpoint2_ready),
    .stream_pin_endpoint2_peer(stream_pin_endpoint5_peer),
    .stream_pin_endpoint2_field0(operator2_endpoint2_field0),
    .stream_pin_endpoint2_ingress0(stream_pin_endpoint5_ingress0),
    .stream_pin_endpoint3_available(stream_pin_endpoint7_available),
    .stream_pin_endpoint3_handshake(stream_pin_endpoint7_handshake),
    .stream_pin_endpoint3_consume(operator2_endpoint3_consume),
    .stream_pin_endpoint3_drained(stream_pin_endpoint7_drained),
    .stream_pin_endpoint3_valid(stream_pin_endpoint7_valid),
    .stream_pin_endpoint3_ready(operator2_endpoint3_ready),
    .stream_pin_endpoint3_reserved(operator2_endpoint3_reserved),
    .stream_pin_endpoint3_quota(operator2_endpoint3_quota),
    .stream_pin_endpoint3_enqueue(operator2_endpoint3_enqueue),
    .stream_pin_endpoint3_release(operator2_endpoint3_release),
    .stream_pin_endpoint3_publication(operator2_endpoint3_publication),
    .stream_pin_endpoint3_offer_credit(stream_pin_endpoint7_offer_credit),
    .stream_pin_endpoint3_available_next(stream_pin_endpoint7_available_next),
    .stream_pin_endpoint3_reserved_next(operator2_endpoint3_reserved_next),
    .stream_pin_endpoint3_quota_next(operator2_endpoint3_quota_next),
    .stream_pin_endpoint3_field0(operator2_endpoint3_field0),
    .stream_pin_endpoint3_field1(operator2_endpoint3_field1),
    .stream_pin_endpoint3_field2(operator2_endpoint3_field2),
    .stream_pin_endpoint3_field3(operator2_endpoint3_field3),
    .stream_pin_endpoint3_field4(operator2_endpoint3_field4),
    .stream_pin_endpoint3_field5(operator2_endpoint3_field5),
    .stream_pin_endpoint3_field6(operator2_endpoint3_field6),
    .stream_pin_endpoint3_field7(operator2_endpoint3_field7),
    .stream_pin_endpoint3_field8(operator2_endpoint3_field8),
    .stream_pin_endpoint3_field9(operator2_endpoint3_field9),
    .stream_pin_endpoint3_field10(operator2_endpoint3_field10),
    .stream_pin_endpoint4_available(stream_pin_endpoint9_available),
    .stream_pin_endpoint4_handshake(stream_pin_endpoint9_handshake),
    .stream_pin_endpoint4_consume(operator2_endpoint4_consume),
    .stream_pin_endpoint4_drained(stream_pin_endpoint9_drained),
    .stream_pin_endpoint4_valid(stream_pin_endpoint9_valid),
    .stream_pin_endpoint4_ready(operator2_endpoint4_ready),
    .stream_pin_endpoint4_reserved(operator2_endpoint4_reserved),
    .stream_pin_endpoint4_quota(operator2_endpoint4_quota),
    .stream_pin_endpoint4_enqueue(operator2_endpoint4_enqueue),
    .stream_pin_endpoint4_release(operator2_endpoint4_release),
    .stream_pin_endpoint4_publication(operator2_endpoint4_publication),
    .stream_pin_endpoint4_offer_credit(stream_pin_endpoint9_offer_credit),
    .stream_pin_endpoint4_available_next(stream_pin_endpoint9_available_next),
    .stream_pin_endpoint4_reserved_next(operator2_endpoint4_reserved_next),
    .stream_pin_endpoint4_quota_next(operator2_endpoint4_quota_next),
    .stream_pin_endpoint4_field0(operator2_endpoint4_field0),
    .stream_pin_endpoint4_field1(operator2_endpoint4_field1),
    .stream_pin_endpoint4_field2(operator2_endpoint4_field2),
    .stream_pin_endpoint4_field3(operator2_endpoint4_field3),
    .stream_pin_endpoint4_field4(operator2_endpoint4_field4),
    .stream_pin_endpoint4_field5(operator2_endpoint4_field5),
    .stream_pin_endpoint4_field6(operator2_endpoint4_field6),
    .stream_pin_endpoint4_field7(operator2_endpoint4_field7),
    .stream_pin_endpoint4_field8(operator2_endpoint4_field8),
    .stream_pin_endpoint4_field9(operator2_endpoint4_field9)
);
assign endpoint_i0_p2_c0_producer_reserved = operator0_endpoint2_reserved;
assign endpoint_i0_p2_c0_producer_enqueue = operator0_endpoint2_enqueue;
assign endpoint_i0_p2_c0_producer_field0 = operator0_endpoint2_field0;
assign endpoint_i0_p2_c0_producer_field1 = operator0_endpoint2_field1;
assign endpoint_i0_p2_c0_producer_field2 = operator0_endpoint2_field2;
assign endpoint_i0_p2_c0_producer_field3 = operator0_endpoint2_field3;
assign endpoint_i0_p2_c0_producer_field4 = operator0_endpoint2_field4;
assign endpoint_i0_p2_c0_producer_field5 = operator0_endpoint2_field5;
assign endpoint_i0_p2_c0_producer_field6 = operator0_endpoint2_field6;
assign endpoint_i0_p2_c0_producer_field7 = operator0_endpoint2_field7;
assign endpoint_i0_p2_c0_producer_field8 = operator0_endpoint2_field8;
assign endpoint_i0_p2_c0_producer_field9 = operator0_endpoint2_field9;
assign endpoint_i0_p3_c0_producer_reserved = operator0_endpoint3_reserved;
assign endpoint_i0_p3_c0_producer_enqueue = operator0_endpoint3_enqueue;
assign endpoint_i0_p3_c0_producer_field0 = operator0_endpoint3_field0;
assign endpoint_i0_p3_c0_producer_field1 = operator0_endpoint3_field1;
assign endpoint_i0_p3_c0_producer_field2 = operator0_endpoint3_field2;
assign endpoint_i0_p3_c0_producer_field3 = operator0_endpoint3_field3;
assign endpoint_i0_p3_c0_producer_field4 = operator0_endpoint3_field4;
assign endpoint_i0_p3_c0_producer_field5 = operator0_endpoint3_field5;
assign endpoint_i0_p3_c0_producer_field6 = operator0_endpoint3_field6;
assign endpoint_i0_p3_c0_producer_field7 = operator0_endpoint3_field7;
assign endpoint_i0_p3_c0_producer_field8 = operator0_endpoint3_field8;
assign endpoint_i0_p3_c0_producer_field9 = operator0_endpoint3_field9;
assign endpoint_i0_p2_c0_peer = operator1_endpoint0_ready;
assign endpoint_i0_p3_c0_peer = operator2_endpoint0_ready;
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
assign endpoint1_available = operator0_endpoint1_available;
assign endpoint1_handshake = operator0_endpoint1_handshake;
assign endpoint1_drained = operator0_endpoint1_drained;
assign endpoint1_valid = operator0_endpoint1_valid;
assign endpoint1_ready = operator0_endpoint1_ready;
assign endpoint1_consume = operator0_endpoint1_consume;
assign endpoint1_field0 = operator0_endpoint1_field0;
assign endpoint2_available = operator1_endpoint1_available;
assign endpoint2_handshake = operator1_endpoint1_handshake;
assign endpoint2_drained = operator1_endpoint1_drained;
assign endpoint2_valid = operator1_endpoint1_valid;
assign endpoint2_ready = operator1_endpoint1_ready;
assign endpoint2_consume = operator1_endpoint1_consume;
assign endpoint2_field0 = operator1_endpoint1_field0;
assign endpoint4_available = operator1_endpoint2_available;
assign endpoint4_handshake = operator1_endpoint2_handshake;
assign endpoint4_drained = operator1_endpoint2_drained;
assign endpoint4_valid = operator1_endpoint2_valid;
assign endpoint4_ready = operator1_endpoint2_ready;
assign endpoint4_consume = operator1_endpoint2_consume;
assign endpoint4_field0 = operator1_endpoint2_field0;
assign endpoint6_reserved = operator1_endpoint3_reserved;
assign endpoint6_quota = operator1_endpoint3_quota;
assign endpoint6_enqueue = operator1_endpoint3_enqueue;
assign endpoint6_release = operator1_endpoint3_release;
assign endpoint6_publication = operator1_endpoint3_publication;
assign endpoint6_reserved_next = operator1_endpoint3_reserved_next;
assign endpoint6_quota_next = operator1_endpoint3_quota_next;
assign endpoint6_consume = operator1_endpoint3_consume;
assign endpoint6_ready = operator1_endpoint3_ready;
assign endpoint6_field0 = operator1_endpoint3_field0;
assign endpoint6_field1 = operator1_endpoint3_field1;
assign endpoint6_field2 = operator1_endpoint3_field2;
assign endpoint6_field3 = operator1_endpoint3_field3;
assign endpoint6_field4 = operator1_endpoint3_field4;
assign endpoint6_field5 = operator1_endpoint3_field5;
assign endpoint6_field6 = operator1_endpoint3_field6;
assign endpoint6_field7 = operator1_endpoint3_field7;
assign endpoint6_field8 = operator1_endpoint3_field8;
assign endpoint6_field9 = operator1_endpoint3_field9;
assign endpoint6_field10 = operator1_endpoint3_field10;
assign endpoint8_reserved = operator1_endpoint4_reserved;
assign endpoint8_quota = operator1_endpoint4_quota;
assign endpoint8_enqueue = operator1_endpoint4_enqueue;
assign endpoint8_release = operator1_endpoint4_release;
assign endpoint8_publication = operator1_endpoint4_publication;
assign endpoint8_reserved_next = operator1_endpoint4_reserved_next;
assign endpoint8_quota_next = operator1_endpoint4_quota_next;
assign endpoint8_consume = operator1_endpoint4_consume;
assign endpoint8_ready = operator1_endpoint4_ready;
assign endpoint8_field0 = operator1_endpoint4_field0;
assign endpoint8_field1 = operator1_endpoint4_field1;
assign endpoint8_field2 = operator1_endpoint4_field2;
assign endpoint8_field3 = operator1_endpoint4_field3;
assign endpoint8_field4 = operator1_endpoint4_field4;
assign endpoint8_field5 = operator1_endpoint4_field5;
assign endpoint8_field6 = operator1_endpoint4_field6;
assign endpoint8_field7 = operator1_endpoint4_field7;
assign endpoint8_field8 = operator1_endpoint4_field8;
assign endpoint8_field9 = operator1_endpoint4_field9;
assign endpoint3_available = operator2_endpoint1_available;
assign endpoint3_handshake = operator2_endpoint1_handshake;
assign endpoint3_drained = operator2_endpoint1_drained;
assign endpoint3_valid = operator2_endpoint1_valid;
assign endpoint3_ready = operator2_endpoint1_ready;
assign endpoint3_consume = operator2_endpoint1_consume;
assign endpoint3_field0 = operator2_endpoint1_field0;
assign endpoint5_available = operator2_endpoint2_available;
assign endpoint5_handshake = operator2_endpoint2_handshake;
assign endpoint5_drained = operator2_endpoint2_drained;
assign endpoint5_valid = operator2_endpoint2_valid;
assign endpoint5_ready = operator2_endpoint2_ready;
assign endpoint5_consume = operator2_endpoint2_consume;
assign endpoint5_field0 = operator2_endpoint2_field0;
assign endpoint7_reserved = operator2_endpoint3_reserved;
assign endpoint7_quota = operator2_endpoint3_quota;
assign endpoint7_enqueue = operator2_endpoint3_enqueue;
assign endpoint7_release = operator2_endpoint3_release;
assign endpoint7_publication = operator2_endpoint3_publication;
assign endpoint7_reserved_next = operator2_endpoint3_reserved_next;
assign endpoint7_quota_next = operator2_endpoint3_quota_next;
assign endpoint7_consume = operator2_endpoint3_consume;
assign endpoint7_ready = operator2_endpoint3_ready;
assign endpoint7_field0 = operator2_endpoint3_field0;
assign endpoint7_field1 = operator2_endpoint3_field1;
assign endpoint7_field2 = operator2_endpoint3_field2;
assign endpoint7_field3 = operator2_endpoint3_field3;
assign endpoint7_field4 = operator2_endpoint3_field4;
assign endpoint7_field5 = operator2_endpoint3_field5;
assign endpoint7_field6 = operator2_endpoint3_field6;
assign endpoint7_field7 = operator2_endpoint3_field7;
assign endpoint7_field8 = operator2_endpoint3_field8;
assign endpoint7_field9 = operator2_endpoint3_field9;
assign endpoint7_field10 = operator2_endpoint3_field10;
assign endpoint9_reserved = operator2_endpoint4_reserved;
assign endpoint9_quota = operator2_endpoint4_quota;
assign endpoint9_enqueue = operator2_endpoint4_enqueue;
assign endpoint9_release = operator2_endpoint4_release;
assign endpoint9_publication = operator2_endpoint4_publication;
assign endpoint9_reserved_next = operator2_endpoint4_reserved_next;
assign endpoint9_quota_next = operator2_endpoint4_quota_next;
assign endpoint9_consume = operator2_endpoint4_consume;
assign endpoint9_ready = operator2_endpoint4_ready;
assign endpoint9_field0 = operator2_endpoint4_field0;
assign endpoint9_field1 = operator2_endpoint4_field1;
assign endpoint9_field2 = operator2_endpoint4_field2;
assign endpoint9_field3 = operator2_endpoint4_field3;
assign endpoint9_field4 = operator2_endpoint4_field4;
assign endpoint9_field5 = operator2_endpoint4_field5;
assign endpoint9_field6 = operator2_endpoint4_field6;
assign endpoint9_field7 = operator2_endpoint4_field7;
assign endpoint9_field8 = operator2_endpoint4_field8;
assign endpoint9_field9 = operator2_endpoint4_field9;
always @(posedge clk) begin
    if (!rst_n) service0_launch_q <= 1'd0;
    else service0_launch_q <= control_pin_launch_level;
    if (!rst_n) service1_launch_q <= 1'd0;
    else service1_launch_q <= control_pin_launch_level;
    if (!rst_n) service2_launch_q <= 1'd0;
    else service2_launch_q <= control_pin_launch_level;
end

endmodule
