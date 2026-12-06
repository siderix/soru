// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000008_service13_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    input [31:0] in_param_0,
    input [31:0] in_param_1,
    input in_param_2,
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
    input [31:0] stream_pin_endpoint0_ingress0,
    input [31:0] stream_pin_endpoint0_ingress1,
    input [31:0] stream_pin_endpoint0_ingress2,
    input [31:0] stream_pin_endpoint0_ingress3,
    input [31:0] stream_pin_endpoint0_ingress4,
    input [31:0] stream_pin_endpoint0_ingress5,
    input [31:0] stream_pin_endpoint0_ingress6,
    input [31:0] stream_pin_endpoint0_ingress7,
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
    output [31:0] stream_pin_endpoint2_field9,
    output [31:0] stream_pin_endpoint2_field10,
    output [31:0] stream_pin_endpoint2_field11,
    output [31:0] stream_pin_endpoint2_field12,
    output [31:0] stream_pin_endpoint2_field13,
    output [31:0] stream_pin_endpoint2_field14,
    output [31:0] stream_pin_endpoint2_field15,
    output [31:0] stream_pin_endpoint2_field16,
    output [31:0] stream_pin_endpoint2_field17,
    output [31:0] stream_pin_endpoint2_field18,
    output [31:0] stream_pin_endpoint2_field19,
    output [31:0] stream_pin_endpoint2_field20,
    output [31:0] stream_pin_endpoint2_field21,
    output [31:0] stream_pin_endpoint2_field22,
    output [31:0] stream_pin_endpoint2_field23,
    output [31:0] stream_pin_endpoint2_field24,
    output [31:0] stream_pin_endpoint2_field25,
    output [31:0] stream_pin_endpoint2_field26,
    input [31:0] stream_pin_endpoint2_ingress0,
    input [31:0] stream_pin_endpoint2_ingress1,
    input [31:0] stream_pin_endpoint2_ingress2,
    input [31:0] stream_pin_endpoint2_ingress3,
    input [31:0] stream_pin_endpoint2_ingress4,
    input [31:0] stream_pin_endpoint2_ingress5,
    input [31:0] stream_pin_endpoint2_ingress6,
    input [31:0] stream_pin_endpoint2_ingress7,
    input [31:0] stream_pin_endpoint2_ingress8,
    input [31:0] stream_pin_endpoint2_ingress9,
    input [31:0] stream_pin_endpoint2_ingress10,
    input [31:0] stream_pin_endpoint2_ingress11,
    input [31:0] stream_pin_endpoint2_ingress12,
    input [31:0] stream_pin_endpoint2_ingress13,
    input [31:0] stream_pin_endpoint2_ingress14,
    input [31:0] stream_pin_endpoint2_ingress15,
    input [31:0] stream_pin_endpoint2_ingress16,
    input [31:0] stream_pin_endpoint2_ingress17,
    input [31:0] stream_pin_endpoint2_ingress18,
    input [31:0] stream_pin_endpoint2_ingress19,
    input [31:0] stream_pin_endpoint2_ingress20,
    input [31:0] stream_pin_endpoint2_ingress21,
    input [31:0] stream_pin_endpoint2_ingress22,
    input [31:0] stream_pin_endpoint2_ingress23,
    input [31:0] stream_pin_endpoint2_ingress24,
    input [31:0] stream_pin_endpoint2_ingress25,
    input [31:0] stream_pin_endpoint2_ingress26,
    output stream_pin_endpoint8_available,
    output stream_pin_endpoint8_handshake,
    output stream_pin_endpoint8_consume,
    output stream_pin_endpoint8_drained,
    output stream_pin_endpoint8_valid,
    output stream_pin_endpoint8_ready,
    input stream_pin_endpoint8_peer,
    output [31:0] stream_pin_endpoint8_field0,
    output [31:0] stream_pin_endpoint8_field1,
    input [31:0] stream_pin_endpoint8_ingress0,
    input [31:0] stream_pin_endpoint8_ingress1,
    output stream_pin_endpoint9_available,
    output stream_pin_endpoint9_handshake,
    output stream_pin_endpoint9_consume,
    output stream_pin_endpoint9_drained,
    output stream_pin_endpoint9_valid,
    output stream_pin_endpoint9_ready,
    input stream_pin_endpoint9_peer,
    output [7:0] stream_pin_endpoint9_field0,
    input [7:0] stream_pin_endpoint9_ingress0,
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
    input stream_pin_endpoint1_offer_credit,
    output [7:0] stream_pin_endpoint1_field0,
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
    output [31:0] stream_pin_endpoint3_field0,
    output [31:0] stream_pin_endpoint3_field1,
    output [31:0] stream_pin_endpoint3_field2,
    output [31:0] stream_pin_endpoint3_field3,
    output [31:0] stream_pin_endpoint3_field4,
    output [31:0] stream_pin_endpoint3_field5,
    output [31:0] stream_pin_endpoint3_field6,
    output [31:0] stream_pin_endpoint3_field7,
    output [31:0] stream_pin_endpoint3_field8,
    output [31:0] stream_pin_endpoint3_field9,
    input stream_pin_endpoint4_available,
    input stream_pin_endpoint4_handshake,
    output stream_pin_endpoint4_consume,
    input stream_pin_endpoint4_drained,
    input stream_pin_endpoint4_valid,
    output stream_pin_endpoint4_ready,
    output stream_pin_endpoint4_reserved,
    output stream_pin_endpoint4_quota,
    output stream_pin_endpoint4_enqueue,
    output stream_pin_endpoint4_release,
    output stream_pin_endpoint4_publication,
    input stream_pin_endpoint4_offer_credit,
    output [31:0] stream_pin_endpoint4_field0,
    output [31:0] stream_pin_endpoint4_field1,
    output [31:0] stream_pin_endpoint4_field2,
    output [31:0] stream_pin_endpoint4_field3,
    output [31:0] stream_pin_endpoint4_field4,
    output [31:0] stream_pin_endpoint4_field5,
    output [31:0] stream_pin_endpoint4_field6,
    output [31:0] stream_pin_endpoint4_field7,
    output [31:0] stream_pin_endpoint4_field8,
    output [31:0] stream_pin_endpoint4_field9,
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
    output [31:0] stream_pin_endpoint5_field0,
    output [31:0] stream_pin_endpoint5_field1,
    output [31:0] stream_pin_endpoint5_field2,
    output [31:0] stream_pin_endpoint5_field3,
    output [31:0] stream_pin_endpoint5_field4,
    output [31:0] stream_pin_endpoint5_field5,
    output [31:0] stream_pin_endpoint5_field6,
    output [31:0] stream_pin_endpoint5_field7,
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
    output [31:0] stream_pin_endpoint6_field11,
    output [31:0] stream_pin_endpoint6_field12,
    output [31:0] stream_pin_endpoint6_field13,
    output [31:0] stream_pin_endpoint6_field14,
    output [31:0] stream_pin_endpoint6_field15,
    output [31:0] stream_pin_endpoint6_field16,
    output [31:0] stream_pin_endpoint6_field17,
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
    output [31:0] stream_pin_endpoint7_field0,
    output [31:0] stream_pin_endpoint7_field1,
    output [31:0] stream_pin_endpoint7_field2,
    output [31:0] stream_pin_endpoint7_field3,
    output [31:0] stream_pin_endpoint7_field4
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
    string siderix_stream_config;
    string siderix_stream_completed;
    string siderix_stream_parsed;
    string siderix_stream_publications;
    string siderix_stream_descriptors;
    string siderix_stream_events;
    string siderix_stream_requests;
    string siderix_stream_store;
    string siderix_stream_outcomes;
    string siderix_stream_consumed;
    `endif
    // M14 kernel interface contract:
//   param `endpoint` (in, scalar [32 bits], axilite subordinate id=`control`, offset=0x18 (stub))
//   param `config` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `config`
//   param `completed` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `completed`
//   param `parsed` (in, stream [864b, 27 field(s), 108B storage], axis, data=864b) → stream `parsed`
//   param `publications` (out, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `publications`
//   param `descriptors` (out, stream [320b, 10 field(s), 40B storage], axis, data=320b) → stream `descriptors`
//   param `events` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `events`
//   param `requests` (out, stream [576b, 18 field(s), 72B storage], axis, data=576b) → stream `requests`
//   param `store` (out, stream [160b, 5 field(s), 20B storage], axis, data=160b) → stream `store`
//   param `outcomes` (in, stream [64b, 2 field(s), 8B storage], axis, data=64b) → stream `outcomes`
//   param `consumed` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `consumed`
//   param `time_count` (in, scalar [32 bits], axilite subordinate id=`control`, offset=0x20 (stub))
//   param `time_valid` (in, scalar [1 bits], axilite subordinate id=`control`, offset=0x28 (stub))
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

(* DONT_TOUCH = "TRUE" *)
reg scope_reset_n_q = 1'd0;
reg bank17_reset_ready_q = 1'd0;
reg [5:0] bank17_reset_cycle_q = 6'd0;
reg bank21_reset_ready_q = 1'd0;
reg [5:0] bank21_reset_cycle_q = 6'd0;
reg bank26_reset_ready_q = 1'd0;
reg [5:0] bank26_reset_cycle_q = 6'd0;
reg bank31_reset_ready_q = 1'd0;
reg [5:0] bank31_reset_cycle_q = 6'd0;
reg bank35_reset_ready_q = 1'd0;
reg [5:0] bank35_reset_cycle_q = 6'd0;
reg launch_seen_q = 1'd0;
reg blk7000000_r0_token_q = 1'd0;
reg blk7000001_r0_first_q = 1'd1;
reg blk7000001_r0_token_q = 1'd0;
reg [6:0] blk7000001_tok_r0 = 7'd1;
reg stream_capture_b1_c1_p0_requested_r0 = 1'd0;
reg stream_capture_b1_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b1_c1_p2_full_r0 = 1'd0;
reg input_capture_p2_owner_q = 1'd0;
reg endpoint2_ready_q = 1'd0;
reg stream_capture_b1_c2_p8_full_r0 = 1'd0;
reg input_capture_p8_owner_q = 1'd0;
reg endpoint8_ready_q = 1'd0;
reg stream_capture_b1_c1_p9_full_r0 = 1'd0;
reg input_capture_p9_owner_q = 1'd0;
reg endpoint9_ready_q = 1'd0;
reg capture_b1_c0_s175_enable_source_physical0_valid_q = 1'd0;
reg capture_b1_c0_s175_enable_source_physical1_valid_q = 1'd0;
reg capture_b1_c1_s13_enable_source_physical0_valid_q = 1'd0;
reg capture_b1_c1_s13_enable_source_physical1_valid_q = 1'd0;
reg capture_b1_c2_s2_enable_source_physical0_valid_q = 1'd0;
reg capture_b1_c2_s2_enable_source_physical1_valid_q = 1'd0;
wire bank17_reset_p0_en = (scope_reset_n_q & ($unsigned(bank17_reset_cycle_q) < $unsigned(6'd32)));
wire [4:0] bank17_reset_p0_addr = bank17_reset_cycle_q;
wire bank21_reset_p0_en = (scope_reset_n_q & ($unsigned(bank21_reset_cycle_q) < $unsigned(6'd32)));
wire [4:0] bank21_reset_p0_addr = bank21_reset_cycle_q;
wire bank26_reset_p0_en = (scope_reset_n_q & ($unsigned(bank26_reset_cycle_q) < $unsigned(6'd32)));
wire [4:0] bank26_reset_p0_addr = bank26_reset_cycle_q;
wire bank31_reset_p0_en = (scope_reset_n_q & ($unsigned(bank31_reset_cycle_q) < $unsigned(6'd32)));
wire [4:0] bank31_reset_p0_addr = bank31_reset_cycle_q;
wire bank35_reset_p0_en = (scope_reset_n_q & ($unsigned(bank35_reset_cycle_q) < $unsigned(6'd32)));
wire [4:0] bank35_reset_p0_addr = bank35_reset_cycle_q;
wire [7:0] direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10;
wire direct_out_b7000001_c0_s183_use_e0_exclude_c0_s183 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd1));
wire direct_out_b7000001_c0_s184_use_e0_exclude_c0_s184 = (direct_out_b7000001_c0_s183_use_e0_exclude_c0_s183 & stream_pin_endpoint0_peer);
wire direct_out_b7000001_c0_s130_use_e0_exclude_c0_s130 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd8));
wire direct_out_b7000001_c0_s152_use_e0_exclude_c0_s152 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd10));
wire direct_out_b7000001_c0_s155_use_e0_exclude_c0_s155 = (direct_out_b7000001_c0_s130_use_e0_exclude_c0_s130 | direct_out_b7000001_c0_s152_use_e0_exclude_c0_s152);
wire direct_out_b7000001_c0_s157_use_e0_exclude_c0_s157 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd12));
wire direct_out_b7000001_c0_s160_use_e0_exclude_c0_s160 = (direct_out_b7000001_c0_s155_use_e0_exclude_c0_s155 | direct_out_b7000001_c0_s157_use_e0_exclude_c0_s157);
wire direct_out_b7000001_c0_s164_use_e0_exclude_c0_s164 = (!direct_out_b7000001_c0_s160_use_e0_exclude_c0_s160);
wire direct_out_b7000001_c0_s186_use_e0_exclude_c0_s186 = (direct_out_b7000001_c0_s184_use_e0_exclude_c0_s184 & direct_out_b7000001_c0_s164_use_e0_exclude_c0_s164);
wire direct_out_b7000001_c0_s25_use_e0_exclude_c0_s25;
wire [4:0] direct_out_b7000001_c0_s58_use_e0_exclude_c0_s58;
wire direct_out_b7000001_c0_s59_use_e0_exclude_c0_s59 = ($unsigned({{27{1'b0}}, direct_out_b7000001_c0_s58_use_e0_exclude_c0_s58}) != $unsigned(32'd22));
wire direct_out_b7000001_c0_s23_use_e0_exclude_c0_s23 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) != $unsigned(32'd11));
wire direct_out_b7000001_c0_s24_use_e0_exclude_c0_s24;
wire direct_out_b7000001_c0_s60_use_e0_exclude_c0_s60 = (direct_out_b7000001_c0_s59_use_e0_exclude_c0_s59 | direct_out_b7000001_c0_s24_use_e0_exclude_c0_s24);
wire direct_out_b7000001_c0_s61_use_e0_exclude_c0_s61 = (!direct_out_b7000001_c0_s60_use_e0_exclude_c0_s60);
wire direct_out_b7000001_c0_s62_use_e0_exclude_c0_s62 = (direct_out_b7000001_c0_s25_use_e0_exclude_c0_s25 & direct_out_b7000001_c0_s61_use_e0_exclude_c0_s61);
wire [12:0] direct_out_b7000001_c1_s0_use_e1_exclude_c1_s0;
wire [16:0] direct_out_b7000001_c1_s1_use_e1_exclude_c1_s1 = ({{4{1'b0}}, direct_out_b7000001_c1_s0_use_e1_exclude_c1_s0} << 4);
wire [13:0] direct_out_b7000001_c1_s2_use_e1_exclude_c1_s2 = ({{1{1'b0}}, direct_out_b7000001_c1_s0_use_e1_exclude_c1_s0} << 1);
wire [16:0] direct_out_b7000001_c1_s3_use_e1_exclude_c1_s3 = (direct_out_b7000001_c1_s1_use_e1_exclude_c1_s1 - {{3{1'b0}}, direct_out_b7000001_c1_s2_use_e1_exclude_c1_s2});
wire direct_out_b7000001_c1_s7_use_e1_exclude_c1_s7;
wire direct_out_b7000001_c1_s11_use_e1_exclude_c1_s11;
wire direct_out_b7000001_c1_s8_use_e1_exclude_c1_s8 = (!direct_out_b7000001_c1_s7_use_e1_exclude_c1_s7);
wire direct_out_b7000001_c1_s10_use_e1_exclude_c1_s10;
wire direct_out_b7000001_c1_s12_use_e1_exclude_c1_s12 = (direct_out_b7000001_c1_s11_use_e1_exclude_c1_s11 | direct_out_b7000001_c1_s10_use_e1_exclude_c1_s10);
wire [4:0] direct_out_b7000001_c0_s214_use_e0_exclude_c0_s214;
wire direct_out_b7000001_c0_s215_use_e0_exclude_c0_s215 = ($unsigned({{27{1'b0}}, direct_out_b7000001_c0_s214_use_e0_exclude_c0_s214}) == $unsigned(32'd22));
wire direct_out_b7000001_c0_s148_use_e0_exclude_c0_s148 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd2));
wire direct_out_b7000001_c0_s147_use_e0_exclude_c0_s147 = (!(|{{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}));
wire direct_out_b7000001_c0_s150_use_e0_exclude_c0_s150 = (direct_out_b7000001_c0_s148_use_e0_exclude_c0_s148 | direct_out_b7000001_c0_s147_use_e0_exclude_c0_s147);
wire direct_out_b7000001_c0_s166_use_e0_exclude_c0_s166;
wire direct_out_b7000001_c0_s126_use_e0_exclude_c0_s126 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd3));
wire direct_out_b7000001_c0_s167_use_e0_exclude_c0_s167 = (direct_out_b7000001_c0_s166_use_e0_exclude_c0_s166 & direct_out_b7000001_c0_s126_use_e0_exclude_c0_s126);
wire direct_out_b7000001_c0_s132_use_e0_exclude_c0_s132;
wire direct_out_b7000001_c0_s131_use_e0_exclude_c0_s131;
wire direct_out_b7000001_c0_s133_use_e0_exclude_c0_s133 = (direct_out_b7000001_c0_s132_use_e0_exclude_c0_s132 | direct_out_b7000001_c0_s131_use_e0_exclude_c0_s131);
wire direct_out_b7000001_c0_s141_use_e0_exclude_c0_s141;
wire direct_out_b7000001_c0_s142_use_e0_exclude_c0_s142 = (direct_out_b7000001_c0_s133_use_e0_exclude_c0_s133 | direct_out_b7000001_c0_s141_use_e0_exclude_c0_s141);
wire direct_out_b7000001_c0_s136_use_e0_exclude_c0_s136;
wire direct_out_b7000001_c0_s143_use_e0_exclude_c0_s143 = (direct_out_b7000001_c0_s142_use_e0_exclude_c0_s142 | direct_out_b7000001_c0_s136_use_e0_exclude_c0_s136);
wire direct_out_b7000001_c0_s144_use_e0_exclude_c0_s144;
wire direct_out_b7000001_c0_s146_use_e0_exclude_c0_s146 = (direct_out_b7000001_c0_s143_use_e0_exclude_c0_s143 | direct_out_b7000001_c0_s144_use_e0_exclude_c0_s144);
wire direct_out_b7000001_c0_s134_use_e0_exclude_c0_s134;
wire direct_out_b7000001_c0_s151_use_e0_exclude_c0_s151 = (direct_out_b7000001_c0_s146_use_e0_exclude_c0_s146 | direct_out_b7000001_c0_s134_use_e0_exclude_c0_s134);
wire direct_out_b7000001_c0_s138_use_e0_exclude_c0_s138;
wire direct_out_b7000001_c0_s156_use_e0_exclude_c0_s156 = (direct_out_b7000001_c0_s151_use_e0_exclude_c0_s151 | direct_out_b7000001_c0_s138_use_e0_exclude_c0_s138);
wire direct_out_b7000001_c0_s161_use_e0_exclude_c0_s161 = (!direct_out_b7000001_c0_s156_use_e0_exclude_c0_s156);
wire direct_out_b7000001_c0_s128_use_e0_exclude_c0_s128;
wire direct_out_b7000001_c0_s129_use_e0_exclude_c0_s129 = (direct_out_b7000001_c0_s126_use_e0_exclude_c0_s126 & direct_out_b7000001_c0_s128_use_e0_exclude_c0_s128);
wire direct_out_b7000001_c0_s163_use_e0_exclude_c0_s163 = (direct_out_b7000001_c0_s161_use_e0_exclude_c0_s161 & direct_out_b7000001_c0_s129_use_e0_exclude_c0_s129);
wire direct_out_b7000001_c0_s159_use_e0_exclude_c0_s159 = (direct_out_b7000001_c0_s132_use_e0_exclude_c0_s132 & direct_out_b7000001_c0_s129_use_e0_exclude_c0_s129);
wire direct_out_b7000001_c0_s153_use_e0_exclude_c0_s153 = (direct_out_b7000001_c0_s131_use_e0_exclude_c0_s131 & direct_out_b7000001_c0_s129_use_e0_exclude_c0_s129);
wire direct_out_b7000001_c0_s149_use_e0_exclude_c0_s149 = (direct_out_b7000001_c0_s141_use_e0_exclude_c0_s141 & direct_out_b7000001_c0_s129_use_e0_exclude_c0_s129);
wire direct_out_b7000001_c0_s145_use_e0_exclude_c0_s145 = (direct_out_b7000001_c0_s144_use_e0_exclude_c0_s144 & direct_out_b7000001_c0_s129_use_e0_exclude_c0_s129);
wire direct_out_b7000001_c0_s139_use_e0_exclude_c0_s139 = (direct_out_b7000001_c0_s138_use_e0_exclude_c0_s138 & direct_out_b7000001_c0_s129_use_e0_exclude_c0_s129);
wire direct_out_b7000001_c0_s135_use_e0_exclude_c0_s135 = (direct_out_b7000001_c0_s129_use_e0_exclude_c0_s129 & direct_out_b7000001_c0_s134_use_e0_exclude_c0_s134);
wire direct_out_b7000001_c0_s140_use_e0_exclude_c0_s140 = (direct_out_b7000001_c0_s139_use_e0_exclude_c0_s139 | direct_out_b7000001_c0_s135_use_e0_exclude_c0_s135);
wire [1:0] direct_out_b7000001_c0_s66_use_e0_exclude_c0_s66;
wire direct_out_b7000001_c0_s67_use_e0_exclude_c0_s67 = direct_out_b7000001_c0_s66_use_e0_exclude_c0_s66[0];
wire [31:0] initial_r4111_read;
wire [31:0] direct_out_b7000001_c0_s69_use_e0_exclude_c0_s69;
wire [7:0] direct_out_b7000001_c0_s72_use_e0_exclude_c0_s72 = (direct_out_b7000001_c0_s69_use_e0_exclude_c0_s69 >> 24);
wire [3:0] direct_out_b7000001_c0_s73_use_e0_exclude_c0_s73 = direct_out_b7000001_c0_s72_use_e0_exclude_c0_s72[3:0];
wire direct_out_b7000001_c0_s98_use_e0_exclude_c0_s98 = (!(|{{28{1'b0}}, direct_out_b7000001_c0_s73_use_e0_exclude_c0_s73}));
wire direct_out_b7000001_c0_s95_use_e0_exclude_c0_s95 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s73_use_e0_exclude_c0_s73}) == $unsigned(32'd1));
wire direct_out_b7000001_c0_s100_use_e0_exclude_c0_s100 = (direct_out_b7000001_c0_s98_use_e0_exclude_c0_s98 | direct_out_b7000001_c0_s95_use_e0_exclude_c0_s95);
wire direct_out_b7000001_c0_s109_use_e0_exclude_c0_s109 = (!direct_out_b7000001_c0_s100_use_e0_exclude_c0_s100);
wire [3:0] direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26;
wire direct_out_b7000001_c0_s28_use_e0_exclude_c0_s28 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd11));
wire direct_out_b7000001_c0_s27_use_e0_exclude_c0_s27 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd2));
wire direct_out_b7000001_c0_s29_use_e0_exclude_c0_s29 = (direct_out_b7000001_c0_s28_use_e0_exclude_c0_s28 | direct_out_b7000001_c0_s27_use_e0_exclude_c0_s27);
wire direct_out_b7000001_c0_s30_use_e0_exclude_c0_s30 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd3));
wire direct_out_b7000001_c0_s31_use_e0_exclude_c0_s31 = (direct_out_b7000001_c0_s29_use_e0_exclude_c0_s29 | direct_out_b7000001_c0_s30_use_e0_exclude_c0_s30);
wire direct_out_b7000001_c0_s33_use_e0_exclude_c0_s33 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd4));
wire direct_out_b7000001_c0_s34_use_e0_exclude_c0_s34 = (direct_out_b7000001_c0_s31_use_e0_exclude_c0_s31 | direct_out_b7000001_c0_s33_use_e0_exclude_c0_s33);
wire direct_out_b7000001_c0_s54_use_e0_exclude_c0_s54 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd5));
wire direct_out_b7000001_c0_s55_use_e0_exclude_c0_s55 = (direct_out_b7000001_c0_s34_use_e0_exclude_c0_s34 | direct_out_b7000001_c0_s54_use_e0_exclude_c0_s54);
wire direct_out_b7000001_c0_s56_use_e0_exclude_c0_s56 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd6));
wire direct_out_b7000001_c0_s63_use_e0_exclude_c0_s63 = (direct_out_b7000001_c0_s55_use_e0_exclude_c0_s55 | direct_out_b7000001_c0_s56_use_e0_exclude_c0_s56);
wire direct_out_b7000001_c0_s64_use_e0_exclude_c0_s64 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd7));
wire direct_out_b7000001_c0_s65_use_e0_exclude_c0_s65 = (direct_out_b7000001_c0_s63_use_e0_exclude_c0_s63 | direct_out_b7000001_c0_s64_use_e0_exclude_c0_s64);
wire direct_out_b7000001_c0_s68_use_e0_exclude_c0_s68 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd9));
wire direct_out_b7000001_c0_s74_use_e0_exclude_c0_s74 = (direct_out_b7000001_c0_s65_use_e0_exclude_c0_s65 | direct_out_b7000001_c0_s68_use_e0_exclude_c0_s68);
wire direct_out_b7000001_c0_s75_use_e0_exclude_c0_s75 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd10));
wire direct_out_b7000001_c0_s76_use_e0_exclude_c0_s76 = (direct_out_b7000001_c0_s74_use_e0_exclude_c0_s74 | direct_out_b7000001_c0_s75_use_e0_exclude_c0_s75);
wire direct_out_b7000001_c0_s77_use_e0_exclude_c0_s77 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd5));
wire direct_out_b7000001_c0_s78_use_e0_exclude_c0_s78;
wire direct_out_b7000001_c0_s79_use_e0_exclude_c0_s79 = (direct_out_b7000001_c0_s77_use_e0_exclude_c0_s77 & direct_out_b7000001_c0_s78_use_e0_exclude_c0_s78);
wire direct_out_b7000001_c0_s87_use_e0_exclude_c0_s87 = (direct_out_b7000001_c0_s76_use_e0_exclude_c0_s76 & direct_out_b7000001_c0_s79_use_e0_exclude_c0_s79);
wire direct_out_b7000001_c0_s80_use_e0_exclude_c0_s80 = (!direct_out_b7000001_c0_s76_use_e0_exclude_c0_s76);
wire direct_out_b7000001_c0_s82_use_e0_exclude_c0_s82 = (direct_out_b7000001_c0_s80_use_e0_exclude_c0_s80 & direct_out_b7000001_c0_s79_use_e0_exclude_c0_s79);
wire direct_out_b7000001_c0_s85_use_e0_exclude_c0_s85 = (direct_out_b7000001_c0_s67_use_e0_exclude_c0_s67 & direct_out_b7000001_c0_s82_use_e0_exclude_c0_s82);
wire direct_out_b7000001_c0_s92_use_e0_exclude_c0_s92 = (direct_out_b7000001_c0_s87_use_e0_exclude_c0_s87 | direct_out_b7000001_c0_s85_use_e0_exclude_c0_s85);
wire direct_out_b7000001_c0_s112_use_e0_exclude_c0_s112 = (direct_out_b7000001_c0_s109_use_e0_exclude_c0_s109 & direct_out_b7000001_c0_s92_use_e0_exclude_c0_s92);
wire direct_out_b7000001_c0_s101_use_e0_exclude_c0_s101 = (direct_out_b7000001_c0_s92_use_e0_exclude_c0_s92 & direct_out_b7000001_c0_s95_use_e0_exclude_c0_s95);
wire [11:0] direct_out_b7000001_c0_s70_use_e0_exclude_c0_s70 = (direct_out_b7000001_c0_s69_use_e0_exclude_c0_s69 >> 20);
wire [3:0] direct_out_b7000001_c0_s71_use_e0_exclude_c0_s71 = direct_out_b7000001_c0_s70_use_e0_exclude_c0_s70[3:0];
wire direct_out_b7000001_c0_s93_use_e0_exclude_c0_s93 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s71_use_e0_exclude_c0_s71}) == $unsigned(32'd9));
wire direct_out_b7000001_c0_s91_use_e0_exclude_c0_s91 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s71_use_e0_exclude_c0_s71}) == $unsigned(32'd14));
wire direct_out_b7000001_c0_s97_use_e0_exclude_c0_s97 = (direct_out_b7000001_c0_s93_use_e0_exclude_c0_s93 | direct_out_b7000001_c0_s91_use_e0_exclude_c0_s91);
wire direct_out_b7000001_c0_s105_use_e0_exclude_c0_s105 = (!direct_out_b7000001_c0_s97_use_e0_exclude_c0_s97);
wire direct_out_b7000001_c0_s111_use_e0_exclude_c0_s111 = (direct_out_b7000001_c0_s101_use_e0_exclude_c0_s101 & direct_out_b7000001_c0_s105_use_e0_exclude_c0_s105);
wire direct_out_b7000001_c0_s117_use_e0_exclude_c0_s117 = (direct_out_b7000001_c0_s112_use_e0_exclude_c0_s112 | direct_out_b7000001_c0_s111_use_e0_exclude_c0_s111);
wire direct_out_b7000001_c0_s94_use_e0_exclude_c0_s94 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) == $unsigned(32'd1));
wire direct_out_b7000001_c0_s81_use_e0_exclude_c0_s81 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd6));
wire direct_out_b7000001_c0_s83_use_e0_exclude_c0_s83 = (direct_out_b7000001_c0_s78_use_e0_exclude_c0_s78 & direct_out_b7000001_c0_s81_use_e0_exclude_c0_s81);
wire direct_out_b7000001_c0_s99_use_e0_exclude_c0_s99 = (direct_out_b7000001_c0_s94_use_e0_exclude_c0_s94 & direct_out_b7000001_c0_s83_use_e0_exclude_c0_s83);
wire direct_out_b7000001_c0_s89_use_e0_exclude_c0_s89;
wire direct_out_b7000001_c0_s90_use_e0_exclude_c0_s90 = (direct_out_b7000001_c0_s81_use_e0_exclude_c0_s81 & direct_out_b7000001_c0_s89_use_e0_exclude_c0_s89);
wire direct_out_b7000001_c0_s86_use_e0_exclude_c0_s86 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) != $unsigned(32'd1));
wire direct_out_b7000001_c0_s88_use_e0_exclude_c0_s88 = (direct_out_b7000001_c0_s86_use_e0_exclude_c0_s86 & direct_out_b7000001_c0_s83_use_e0_exclude_c0_s83);
wire direct_out_b7000001_c0_s96_use_e0_exclude_c0_s96 = (direct_out_b7000001_c0_s90_use_e0_exclude_c0_s90 | direct_out_b7000001_c0_s88_use_e0_exclude_c0_s88);
wire direct_out_b7000001_c0_s103_use_e0_exclude_c0_s103 = (direct_out_b7000001_c0_s99_use_e0_exclude_c0_s99 | direct_out_b7000001_c0_s96_use_e0_exclude_c0_s96);
wire direct_out_b7000001_c0_s102_use_e0_exclude_c0_s102 = (direct_out_b7000001_c0_s77_use_e0_exclude_c0_s77 & direct_out_b7000001_c0_s89_use_e0_exclude_c0_s89);
wire direct_out_b7000001_c0_s110_use_e0_exclude_c0_s110 = (direct_out_b7000001_c0_s103_use_e0_exclude_c0_s103 | direct_out_b7000001_c0_s102_use_e0_exclude_c0_s102);
wire [30:0] direct_out_b7000001_c0_s32_use_e0_exclude_c0_s32;
wire direct_out_b7000001_c0_s104_use_e0_exclude_c0_s104 = (!(|{{1{1'b0}}, direct_out_b7000001_c0_s32_use_e0_exclude_c0_s32}));
wire direct_out_b7000001_c0_s108_use_e0_exclude_c0_s108 = (direct_out_b7000001_c0_s104_use_e0_exclude_c0_s104 & direct_out_b7000001_c0_s82_use_e0_exclude_c0_s82);
wire direct_out_b7000001_c0_s116_use_e0_exclude_c0_s116 = (direct_out_b7000001_c0_s110_use_e0_exclude_c0_s110 | direct_out_b7000001_c0_s108_use_e0_exclude_c0_s108);
wire direct_out_b7000001_c0_s119_use_e0_exclude_c0_s119 = (direct_out_b7000001_c0_s117_use_e0_exclude_c0_s117 | direct_out_b7000001_c0_s116_use_e0_exclude_c0_s116);
wire direct_out_b7000001_c0_s115_use_e0_exclude_c0_s115 = (direct_out_b7000001_c0_s98_use_e0_exclude_c0_s98 & direct_out_b7000001_c0_s92_use_e0_exclude_c0_s92);
wire direct_out_b7000001_c0_s107_use_e0_exclude_c0_s107 = (direct_out_b7000001_c0_s93_use_e0_exclude_c0_s93 & direct_out_b7000001_c0_s101_use_e0_exclude_c0_s101);
wire direct_out_b7000001_c0_s106_use_e0_exclude_c0_s106 = (direct_out_b7000001_c0_s91_use_e0_exclude_c0_s91 & direct_out_b7000001_c0_s101_use_e0_exclude_c0_s101);
wire direct_out_b7000001_c0_s114_use_e0_exclude_c0_s114 = (direct_out_b7000001_c0_s107_use_e0_exclude_c0_s107 | direct_out_b7000001_c0_s106_use_e0_exclude_c0_s106);
wire direct_out_b7000001_c0_s118_use_e0_exclude_c0_s118 = (direct_out_b7000001_c0_s115_use_e0_exclude_c0_s115 | direct_out_b7000001_c0_s114_use_e0_exclude_c0_s114);
wire direct_out_b7000001_c0_s125_use_e0_exclude_c0_s125 = (direct_out_b7000001_c0_s119_use_e0_exclude_c0_s119 | direct_out_b7000001_c0_s118_use_e0_exclude_c0_s118);
wire [4:0] direct_out_b7000001_c0_s84_use_e0_exclude_c0_s84;
wire direct_out_b7000001_c0_s122_use_e0_exclude_c0_s122 = ($unsigned({{27{(($signed(direct_out_b7000001_c0_s84_use_e0_exclude_c0_s84) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s84_use_e0_exclude_c0_s84}) < $unsigned(32'd3));
wire direct_out_b7000001_c0_s121_use_e0_exclude_c0_s121 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd4));
wire direct_out_b7000001_c0_s124_use_e0_exclude_c0_s124 = (direct_out_b7000001_c0_s122_use_e0_exclude_c0_s122 & direct_out_b7000001_c0_s121_use_e0_exclude_c0_s121);
wire direct_out_b7000001_c0_s127_use_e0_exclude_c0_s127 = (direct_out_b7000001_c0_s125_use_e0_exclude_c0_s125 | direct_out_b7000001_c0_s124_use_e0_exclude_c0_s124);
wire direct_out_b7000001_c0_s113_use_e0_exclude_c0_s113 = ($unsigned({{27{1'b0}}, direct_out_b7000001_c0_s58_use_e0_exclude_c0_s58}) == $unsigned(32'd22));
wire [4:0] direct_out_b7000001_c0_s193_use_e0_exclude_c0_s193;
wire direct_out_b7000001_c0_s194_use_e0_exclude_c0_s194 = ($unsigned({{27{1'b0}}, direct_out_b7000001_c0_s193_use_e0_exclude_c0_s193}) == $unsigned(32'd22));
wire direct_out_b7000001_c0_s195_use_e0_exclude_c0_s195 = (direct_out_b7000001_c0_s113_use_e0_exclude_c0_s113 & direct_out_b7000001_c0_s194_use_e0_exclude_c0_s194);
wire direct_out_b7000001_c0_s196_use_e0_exclude_c0_s196;
wire direct_out_b7000001_c0_s197_use_e0_exclude_c0_s197 = (!direct_out_b7000001_c0_s196_use_e0_exclude_c0_s196);
wire direct_out_b7000001_c0_s120_use_e0_exclude_c0_s120 = ($unsigned(32'd2) < $unsigned({{27{(($signed(direct_out_b7000001_c0_s84_use_e0_exclude_c0_s84) < 5'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s84_use_e0_exclude_c0_s84}));
wire direct_out_b7000001_c0_s123_use_e0_exclude_c0_s123 = (direct_out_b7000001_c0_s121_use_e0_exclude_c0_s121 & direct_out_b7000001_c0_s120_use_e0_exclude_c0_s120);
wire direct_out_b7000001_c0_s198_use_e0_exclude_c0_s198 = (direct_out_b7000001_c0_s197_use_e0_exclude_c0_s197 & direct_out_b7000001_c0_s123_use_e0_exclude_c0_s123);
wire direct_out_b7000001_c0_s199_use_e0_exclude_c0_s199 = (direct_out_b7000001_c0_s127_use_e0_exclude_c0_s127 | direct_out_b7000001_c0_s198_use_e0_exclude_c0_s198);
wire direct_out_b7000001_c0_s137_use_e0_exclude_c0_s137 = (direct_out_b7000001_c0_s136_use_e0_exclude_c0_s136 & direct_out_b7000001_c0_s129_use_e0_exclude_c0_s129);
wire direct_out_b7000001_c0_s200_use_e0_exclude_c0_s200 = (direct_out_b7000001_c0_s199_use_e0_exclude_c0_s199 | direct_out_b7000001_c0_s137_use_e0_exclude_c0_s137);
wire direct_out_b7000001_c0_s201_use_e0_exclude_c0_s201 = (direct_out_b7000001_c0_s140_use_e0_exclude_c0_s140 | direct_out_b7000001_c0_s200_use_e0_exclude_c0_s200);
wire direct_out_b7000001_c0_s202_use_e0_exclude_c0_s202 = (direct_out_b7000001_c0_s145_use_e0_exclude_c0_s145 | direct_out_b7000001_c0_s201_use_e0_exclude_c0_s201);
wire direct_out_b7000001_c0_s203_use_e0_exclude_c0_s203 = (direct_out_b7000001_c0_s149_use_e0_exclude_c0_s149 | direct_out_b7000001_c0_s202_use_e0_exclude_c0_s202);
wire direct_out_b7000001_c0_s204_use_e0_exclude_c0_s204 = (direct_out_b7000001_c0_s153_use_e0_exclude_c0_s153 | direct_out_b7000001_c0_s203_use_e0_exclude_c0_s203);
wire direct_out_b7000001_c0_s205_use_e0_exclude_c0_s205 = (direct_out_b7000001_c0_s159_use_e0_exclude_c0_s159 | direct_out_b7000001_c0_s204_use_e0_exclude_c0_s204);
wire direct_out_b7000001_c0_s206_use_e0_exclude_c0_s206 = (direct_out_b7000001_c0_s163_use_e0_exclude_c0_s163 | direct_out_b7000001_c0_s205_use_e0_exclude_c0_s205);
wire direct_out_b7000001_c0_s207_use_e0_exclude_c0_s207 = (direct_out_b7000001_c0_s167_use_e0_exclude_c0_s167 | direct_out_b7000001_c0_s206_use_e0_exclude_c0_s206);
wire direct_out_b7000001_c0_s208_use_e0_exclude_c0_s208 = (direct_out_b7000001_c0_s150_use_e0_exclude_c0_s150 | direct_out_b7000001_c0_s207_use_e0_exclude_c0_s207);
wire direct_out_b7000001_c0_s168_use_e0_exclude_c0_s168 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) != $unsigned(32'd7));
wire direct_out_b7000001_c0_s170_use_e0_exclude_c0_s170;
wire direct_out_b7000001_c0_s154_use_e0_exclude_c0_s154 = (direct_out_b7000001_c0_s150_use_e0_exclude_c0_s150 | direct_out_b7000001_c0_s126_use_e0_exclude_c0_s126);
wire direct_out_b7000001_c0_s158_use_e0_exclude_c0_s158 = (direct_out_b7000001_c0_s154_use_e0_exclude_c0_s154 | direct_out_b7000001_c0_s121_use_e0_exclude_c0_s121);
wire direct_out_b7000001_c0_s162_use_e0_exclude_c0_s162 = (direct_out_b7000001_c0_s77_use_e0_exclude_c0_s77 | direct_out_b7000001_c0_s158_use_e0_exclude_c0_s158);
wire direct_out_b7000001_c0_s165_use_e0_exclude_c0_s165 = (direct_out_b7000001_c0_s81_use_e0_exclude_c0_s81 | direct_out_b7000001_c0_s162_use_e0_exclude_c0_s162);
wire direct_out_b7000001_c0_s169_use_e0_exclude_c0_s169 = (!direct_out_b7000001_c0_s165_use_e0_exclude_c0_s165);
wire direct_out_b7000001_c0_s171_use_e0_exclude_c0_s171 = (direct_out_b7000001_c0_s170_use_e0_exclude_c0_s170 & direct_out_b7000001_c0_s169_use_e0_exclude_c0_s169);
wire direct_out_b7000001_c0_s209_use_e0_exclude_c0_s209 = (direct_out_b7000001_c0_s208_use_e0_exclude_c0_s208 | direct_out_b7000001_c0_s171_use_e0_exclude_c0_s171);
wire direct_out_b7000001_c0_s172_use_e0_exclude_c0_s172 = (!direct_out_b7000001_c0_s170_use_e0_exclude_c0_s170);
wire direct_out_b7000001_c0_s173_use_e0_exclude_c0_s173 = (direct_out_b7000001_c0_s169_use_e0_exclude_c0_s169 & direct_out_b7000001_c0_s172_use_e0_exclude_c0_s172);
wire direct_out_b7000001_c0_s211_use_e0_exclude_c0_s211 = (direct_out_b7000001_c0_s209_use_e0_exclude_c0_s209 | direct_out_b7000001_c0_s173_use_e0_exclude_c0_s173);
wire direct_out_b7000001_c0_s210_use_e0_exclude_c0_s210 = (direct_out_b7000001_c0_s196_use_e0_exclude_c0_s196 & direct_out_b7000001_c0_s123_use_e0_exclude_c0_s123);
wire [31:0] direct_out_b7000001_c0_s212_use_e0_exclude_c0_s212 = ({{31{1'b0}}, direct_out_b7000001_c0_s211_use_e0_exclude_c0_s211} | {{31{1'b0}}, direct_out_b7000001_c0_s210_use_e0_exclude_c0_s210});
wire direct_out_b7000001_c0_s216_use_e0_exclude_c0_s216 = (direct_out_b7000001_c0_s215_use_e0_exclude_c0_s215 & direct_out_b7000001_c0_s212_use_e0_exclude_c0_s212[0]);
wire direct_out_b7000001_c0_s330_use_e0_exclude_c0_s330 = ($unsigned({{24{1'b0}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) != $unsigned(32'd9));
wire direct_out_b7000001_c0_s535_use_e0_exclude_c0_s535 = (direct_out_b7000001_c0_s157_use_e0_exclude_c0_s157 & direct_out_b7000001_c0_s330_use_e0_exclude_c0_s330);
wire direct_out_b7000001_c0_s555_use_e0_exclude_c0_s555;
wire direct_out_b7000001_c0_s561_use_e0_exclude_c0_s561 = (direct_out_b7000001_c0_s555_use_e0_exclude_c0_s555 & direct_out_b7000001_c0_s535_use_e0_exclude_c0_s535);
wire direct_out_b7000001_c0_s326_use_e0_exclude_c0_s326;
wire direct_out_b7000001_c0_s492_use_e0_exclude_c0_s492;
wire direct_out_b7000001_c0_s493_use_e0_exclude_c0_s493 = (direct_out_b7000001_c0_s326_use_e0_exclude_c0_s326 & direct_out_b7000001_c0_s492_use_e0_exclude_c0_s492);
wire direct_out_b7000001_c0_s472_use_e0_exclude_c0_s472 = (direct_out_b7000001_c0_s330_use_e0_exclude_c0_s330 & direct_out_b7000001_c0_s152_use_e0_exclude_c0_s152);
wire direct_out_b7000001_c0_s501_use_e0_exclude_c0_s501 = (direct_out_b7000001_c0_s493_use_e0_exclude_c0_s493 & direct_out_b7000001_c0_s472_use_e0_exclude_c0_s472);
wire direct_out_b7000001_c0_s523_use_e0_exclude_c0_s523;
wire direct_out_b7000001_c0_s543_use_e0_exclude_c0_s543 = (direct_out_b7000001_c0_s501_use_e0_exclude_c0_s501 & direct_out_b7000001_c0_s523_use_e0_exclude_c0_s523);
wire [7:0] direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b7000001_c0_s16_use_e0_exclude_c0_s16 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd6));
wire direct_out_b7000001_c0_s375_use_e0_exclude_c0_s375 = ($unsigned(32'd1) < $unsigned({{24{(($signed(direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0}));
wire [3:0] direct_out_b7000001_c0_s378_use_e0_exclude_c0_s378;
wire [3:0] direct_out_b7000001_c0_s379_use_e0_exclude_c0_s379 = (direct_out_b7000001_c0_s375_use_e0_exclude_c0_s375 ? direct_out_b7000001_c0_s378_use_e0_exclude_c0_s378 : 4'd1);
wire [7:0] direct_out_b7000001_c0_s386_use_e0_exclude_c0_s386 = ({{4{(($signed(direct_out_b7000001_c0_s379_use_e0_exclude_c0_s379) < 4'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s379_use_e0_exclude_c0_s379} & 8'd255);
wire direct_out_b7000001_c0_s575_use_e0_exclude_c0_s575 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s386_use_e0_exclude_c0_s386) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s386_use_e0_exclude_c0_s386}) == $unsigned(32'd2));
wire direct_out_b7000001_c0_s583_use_e0_exclude_c0_s583 = (direct_out_b7000001_c0_s16_use_e0_exclude_c0_s16 & direct_out_b7000001_c0_s575_use_e0_exclude_c0_s575);
wire direct_out_b7000001_c0_s606_use_e0_exclude_c0_s606;
wire direct_out_b7000001_c0_s611_use_e0_exclude_c0_s611 = (direct_out_b7000001_c0_s606_use_e0_exclude_c0_s606 & direct_out_b7000001_c0_s583_use_e0_exclude_c0_s583);
wire direct_out_b7000001_c0_s338_use_e0_exclude_c0_s338 = (direct_out_b7000001_c0_s195_use_e0_exclude_c0_s195 & direct_out_b7000001_c0_s215_use_e0_exclude_c0_s215);
wire direct_out_b7000001_c0_s567_use_e0_exclude_c0_s567;
wire direct_out_b7000001_c0_s568_use_e0_exclude_c0_s568 = (direct_out_b7000001_c0_s338_use_e0_exclude_c0_s338 & direct_out_b7000001_c0_s567_use_e0_exclude_c0_s567);
wire direct_out_b7000001_c0_s600_use_e0_exclude_c0_s600 = (!direct_out_b7000001_c0_s568_use_e0_exclude_c0_s568);
wire direct_out_b7000001_c0_s601_use_e0_exclude_c0_s601;
wire direct_out_b7000001_c0_s644_use_e0_exclude_c0_s644 = (direct_out_b7000001_c0_s601_use_e0_exclude_c0_s601 & direct_out_b7000001_c0_s600_use_e0_exclude_c0_s600);
wire direct_out_b7000001_c0_s511_use_e0_exclude_c0_s511;
wire direct_out_b7000001_c0_s512_use_e0_exclude_c0_s512;
wire direct_out_b7000001_c0_s684_use_e0_exclude_c0_s684 = (direct_out_b7000001_c0_s511_use_e0_exclude_c0_s511 & direct_out_b7000001_c0_s512_use_e0_exclude_c0_s512);
wire direct_out_b7000001_c5_s0_use_e5_exclude_c5_s0;
wire direct_out_b7000001_c5_s2_use_e5_exclude_c5_s2;
wire direct_out_b7000001_c6_s3_use_e6_exclude_c6_s3;
wire direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5;
wire blk7000000_r0_live = blk7000000_r0_token_q;
wire [1:0] blk7000000_commit = {1'd0, blk7000000_r0_live};
wire blk7000001_r0_live = blk7000001_r0_token_q;
wire blk7000001_r0_c0_active = (blk7000001_r0_live & (((blk7000001_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk7000001_r0_c1_active = (blk7000001_r0_live & (((blk7000001_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk7000001_r0_c2_active = (blk7000001_r0_live & (((blk7000001_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk7000001_r0_c3_active = (blk7000001_r0_live & (((blk7000001_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk7000001_r0_c4_active = (blk7000001_r0_live & (((blk7000001_tok_r0 >> 64'd4) & 1'b1) != 1'b0));
wire blk7000001_r0_c5_active = (blk7000001_r0_live & (((blk7000001_tok_r0 >> 64'd5) & 1'b1) != 1'b0));
wire blk7000001_r0_c6_active = (blk7000001_r0_live & (((blk7000001_tok_r0 >> 64'd6) & 1'b1) != 1'b0));
wire blk7000001_r0_c7_active = (blk7000001_r0_live & (((blk7000001_tok_r0 >> 64'd7) & 1'b1) != 1'b0));
wire blk7000001_r0_c1_commit;
wire [7:0] blk7000001_commit = {blk7000001_r0_c7_active, blk7000001_r0_c6_active, blk7000001_r0_c5_active, blk7000001_r0_c4_active, blk7000001_r0_c3_active, blk7000001_r0_c2_active, blk7000001_r0_c1_commit, blk7000001_r0_c0_active};
wire direct_out_b7000001_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b7000001_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b7000001_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b7000001_c0_s2_use_e0_exclude_c0_s2 & direct_out_b7000001_c0_s1_use_e0_exclude_c0_s1);
wire direct_out_b7000001_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd6));
wire direct_out_b7000001_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b7000001_c0_s4_use_e0_exclude_c0_s4 & direct_out_b7000001_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b7000001_c0_s6_use_e0_exclude_c0_s6;
wire direct_out_b7000001_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b7000001_c0_s5_use_e0_exclude_c0_s5 & direct_out_b7000001_c0_s6_use_e0_exclude_c0_s6);
wire direct_out_b7000001_c0_s8_use_e0_exclude_c0_s8 = (!(|{{24{(($signed(direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b7000001_c0_s9_use_e0_exclude_c0_s9 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd4));
wire direct_out_b7000001_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b7000001_c0_s9_use_e0_exclude_c0_s9 | direct_out_b7000001_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b7000001_c0_s12_use_e0_exclude_c0_s12 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd1));
wire direct_out_b7000001_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b7000001_c0_s11_use_e0_exclude_c0_s11 | direct_out_b7000001_c0_s12_use_e0_exclude_c0_s12);
wire direct_out_b7000001_c0_s14_use_e0_exclude_c0_s14 = (!direct_out_b7000001_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b7000001_c0_s15_use_e0_exclude_c0_s15 = (!direct_out_b7000001_c0_s13_use_e0_exclude_c0_s13);
wire direct_out_b7000001_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b7000001_c0_s4_use_e0_exclude_c0_s4 & direct_out_b7000001_c0_s14_use_e0_exclude_c0_s14);
wire direct_out_b7000001_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b7000001_c0_s16_use_e0_exclude_c0_s16 & direct_out_b7000001_c0_s15_use_e0_exclude_c0_s15);
wire direct_out_b7000001_c0_s19_use_e0_exclude_c0_s19 = (direct_out_b7000001_c0_s18_use_e0_exclude_c0_s18 | direct_out_b7000001_c0_s17_use_e0_exclude_c0_s17);
wire direct_out_b7000001_c0_s20_use_e0_exclude_c0_s20;
wire direct_out_b7000001_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b7000001_c0_s20_use_e0_exclude_c0_s20 & direct_out_b7000001_c0_s5_use_e0_exclude_c0_s5);
wire direct_out_b7000001_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b7000001_c0_s19_use_e0_exclude_c0_s19 | direct_out_b7000001_c0_s21_use_e0_exclude_c0_s21);
wire [255:0] direct_out_b7000001_c0_s36_use_e0_exclude_c0_s36;
wire [31:0] memory_piece_b1_s36_c0_r1_use_e0_exclude_c0_s37 = (direct_out_b7000001_c0_s36_use_e0_exclude_c0_s36 >> 32);
wire [7:0] direct_out_b7000001_c0_s37_use_e0_exclude_c0_s37 = memory_piece_b1_s36_c0_r1_use_e0_exclude_c0_s37[7:0];
wire [10:0] direct_out_b7000001_c0_s38_use_e0_exclude_c0_s38 = ({{3{1'b0}}, direct_out_b7000001_c0_s37_use_e0_exclude_c0_s37} << 3);
wire [31:0] memory_piece_b1_s36_c0_r0_use_e0_exclude_c0_s39 = direct_out_b7000001_c0_s36_use_e0_exclude_c0_s36;
wire [7:0] direct_out_b7000001_c0_s39_use_e0_exclude_c0_s39 = (memory_piece_b1_s36_c0_r0_use_e0_exclude_c0_s39 >> 24);
wire [3:0] direct_out_b7000001_c0_s40_use_e0_exclude_c0_s40 = direct_out_b7000001_c0_s39_use_e0_exclude_c0_s39[3:0];
wire [8:0] direct_out_b7000001_c0_s41_use_e0_exclude_c0_s41 = ({{1{1'b0}}, direct_out_b7000001_c0_s37_use_e0_exclude_c0_s37} << 1);
wire [11:0] direct_out_b7000001_c0_s42_use_e0_exclude_c0_s42 = ({{1{1'b0}}, direct_out_b7000001_c0_s38_use_e0_exclude_c0_s38} + {{8{1'b0}}, direct_out_b7000001_c0_s40_use_e0_exclude_c0_s40});
wire [11:0] direct_out_b7000001_c0_s43_use_e0_exclude_c0_s43 = ({{3{1'b0}}, direct_out_b7000001_c0_s41_use_e0_exclude_c0_s41} + direct_out_b7000001_c0_s42_use_e0_exclude_c0_s42);
wire [12:0] direct_out_b7000001_c0_s44_use_e0_exclude_c0_s44 = ({{1{1'b0}}, direct_out_b7000001_c0_s43_use_e0_exclude_c0_s43} << 1);
wire [31:0] memory_piece_b1_s36_c0_r0_use_e0_exclude_c0_s45 = direct_out_b7000001_c0_s36_use_e0_exclude_c0_s36;
wire [13:0] direct_out_b7000001_c0_s45_use_e0_exclude_c0_s45 = (memory_piece_b1_s36_c0_r0_use_e0_exclude_c0_s45 >> 18);
wire [5:0] direct_out_b7000001_c0_s46_use_e0_exclude_c0_s46 = direct_out_b7000001_c0_s45_use_e0_exclude_c0_s45[5:0];
wire [31:0] memory_piece_b1_s36_c0_r0_use_e0_exclude_c0_s47 = direct_out_b7000001_c0_s36_use_e0_exclude_c0_s36;
wire [19:0] direct_out_b7000001_c0_s47_use_e0_exclude_c0_s47 = (memory_piece_b1_s36_c0_r0_use_e0_exclude_c0_s47 >> 12);
wire [5:0] direct_out_b7000001_c0_s48_use_e0_exclude_c0_s48 = direct_out_b7000001_c0_s47_use_e0_exclude_c0_s47[5:0];
wire [31:0] direct_out_b7000001_c0_s49_use_e0_exclude_c0_s49;
wire [29:0] direct_out_b7000001_c0_s50_use_e0_exclude_c0_s50 = (direct_out_b7000001_c0_s49_use_e0_exclude_c0_s49 >> 2);
wire [1:0] direct_out_b7000001_c0_s51_use_e0_exclude_c0_s51 = direct_out_b7000001_c0_s49_use_e0_exclude_c0_s49[1:0];
wire direct_out_b7000001_c0_s53_use_e0_exclude_c0_s53 = (|{{30{1'b0}}, direct_out_b7000001_c0_s51_use_e0_exclude_c0_s51});
wire [14:0] direct_out_b7000001_c0_s174_use_e0_exclude_c0_s174;
wire [7:0] direct_out_b7000001_c0_s179_use_e0_exclude_c0_s179;
wire [10:0] direct_out_b7000001_c0_s180_use_e0_exclude_c0_s180 = ({{3{1'b0}}, direct_out_b7000001_c0_s179_use_e0_exclude_c0_s179} << 3);
wire [7:0] direct_out_b7000001_c0_s181_use_e0_exclude_c0_s181;
wire [3:0] direct_out_b7000001_c0_s182_use_e0_exclude_c0_s182 = direct_out_b7000001_c0_s181_use_e0_exclude_c0_s181[3:0];
wire [8:0] direct_out_b7000001_c0_s185_use_e0_exclude_c0_s185 = ({{1{1'b0}}, direct_out_b7000001_c0_s179_use_e0_exclude_c0_s179} << 1);
wire [11:0] direct_out_b7000001_c0_s187_use_e0_exclude_c0_s187 = ({{1{1'b0}}, direct_out_b7000001_c0_s180_use_e0_exclude_c0_s180} + {{8{1'b0}}, direct_out_b7000001_c0_s182_use_e0_exclude_c0_s182});
wire [7:0] direct_out_b7000001_c0_s188_use_e0_exclude_c0_s188;
wire [8:0] direct_out_b7000001_c0_s189_use_e0_exclude_c0_s189 = ({{1{1'b0}}, direct_out_b7000001_c0_s188_use_e0_exclude_c0_s188} << 1);
wire [10:0] direct_out_b7000001_c0_s190_use_e0_exclude_c0_s190 = ({{3{1'b0}}, direct_out_b7000001_c0_s188_use_e0_exclude_c0_s188} << 3);
wire [31:0] direct_out_b7000001_c0_s191_use_e0_exclude_c0_s191;
wire direct_out_b7000001_c0_s217_use_e0_exclude_c0_s217;
wire [16:0] direct_out_b7000001_c0_s218_use_e0_exclude_c0_s218 = (direct_out_b7000001_c0_s217_use_e0_exclude_c0_s217 ? 17'd71680 : 17'd0);
wire [11:0] direct_out_b7000001_c0_s219_use_e0_exclude_c0_s219 = ({{3{1'b0}}, direct_out_b7000001_c0_s185_use_e0_exclude_c0_s185} + direct_out_b7000001_c0_s187_use_e0_exclude_c0_s187);
wire [12:0] direct_out_b7000001_c0_s221_use_e0_exclude_c0_s221 = ({{1{1'b0}}, direct_out_b7000001_c0_s219_use_e0_exclude_c0_s219} << 1);
wire [13:0] direct_out_b7000001_c0_s222_use_e0_exclude_c0_s222;
wire [5:0] direct_out_b7000001_c0_s223_use_e0_exclude_c0_s223 = direct_out_b7000001_c0_s222_use_e0_exclude_c0_s222[5:0];
wire [7:0] direct_out_b7000001_c0_s224_use_e0_exclude_c0_s224;
wire [3:0] direct_out_b7000001_c0_s225_use_e0_exclude_c0_s225 = direct_out_b7000001_c0_s224_use_e0_exclude_c0_s224[3:0];
wire [11:0] direct_out_b7000001_c0_s226_use_e0_exclude_c0_s226 = ({{3{1'b0}}, direct_out_b7000001_c0_s189_use_e0_exclude_c0_s189} + {{1{1'b0}}, direct_out_b7000001_c0_s190_use_e0_exclude_c0_s190});
wire [31:0] direct_out_b7000001_c0_s227_use_e0_exclude_c0_s227 = (direct_out_b7000001_c0_s191_use_e0_exclude_c0_s191 + {{15{1'b0}}, direct_out_b7000001_c0_s218_use_e0_exclude_c0_s218});
wire [31:0] direct_out_b7000001_c0_s228_use_e0_exclude_c0_s228;
wire [12:0] direct_out_b7000001_c0_s229_use_e0_exclude_c0_s229 = (direct_out_b7000001_c0_s221_use_e0_exclude_c0_s221 + {{7{1'b0}}, direct_out_b7000001_c0_s223_use_e0_exclude_c0_s223});
wire [16:0] direct_out_b7000001_c0_s230_use_e0_exclude_c0_s230 = ({{4{1'b0}}, direct_out_b7000001_c0_s229_use_e0_exclude_c0_s229} << 4);
wire [31:0] direct_out_b7000001_c0_s231_use_e0_exclude_c0_s231;
wire [13:0] direct_out_b7000001_c0_s232_use_e0_exclude_c0_s232 = ({{1{1'b0}}, direct_out_b7000001_c0_s229_use_e0_exclude_c0_s229} << 1);
wire [11:0] direct_out_b7000001_c0_s233_use_e0_exclude_c0_s233 = ({{8{1'b0}}, direct_out_b7000001_c0_s225_use_e0_exclude_c0_s225} + direct_out_b7000001_c0_s226_use_e0_exclude_c0_s226);
wire [12:0] direct_out_b7000001_c0_s234_use_e0_exclude_c0_s234 = ({{1{1'b0}}, direct_out_b7000001_c0_s233_use_e0_exclude_c0_s233} << 1);
wire [13:0] direct_out_b7000001_c0_s235_use_e0_exclude_c0_s235;
wire [5:0] direct_out_b7000001_c0_s236_use_e0_exclude_c0_s236 = direct_out_b7000001_c0_s235_use_e0_exclude_c0_s235[5:0];
wire [31:0] direct_out_b7000001_c0_s237_use_e0_exclude_c0_s237 = (direct_out_b7000001_c0_s228_use_e0_exclude_c0_s228 + in_param_1);
wire [16:0] direct_out_b7000001_c0_s238_use_e0_exclude_c0_s238 = (direct_out_b7000001_c0_s230_use_e0_exclude_c0_s230 - {{3{1'b0}}, direct_out_b7000001_c0_s232_use_e0_exclude_c0_s232});
wire direct_out_b7000001_c0_s239_use_e0_exclude_c0_s239 = ($signed(32'd4294967295) < $signed(direct_out_b7000001_c0_s237_use_e0_exclude_c0_s237));
wire [31:0] direct_out_b7000001_c0_s240_use_e0_exclude_c0_s240 = {{31{1'b0}}, in_param_2};
wire direct_out_b7000001_c0_s241_use_e0_exclude_c0_s241 = direct_out_b7000001_c0_s240_use_e0_exclude_c0_s240[0];
wire direct_out_b7000001_c0_s242_use_e0_exclude_c0_s242 = (direct_out_b7000001_c0_s241_use_e0_exclude_c0_s241 & direct_out_b7000001_c0_s239_use_e0_exclude_c0_s239);
wire [12:0] direct_out_b7000001_c0_s243_use_e0_exclude_c0_s243 = (direct_out_b7000001_c0_s234_use_e0_exclude_c0_s234 + {{7{1'b0}}, direct_out_b7000001_c0_s236_use_e0_exclude_c0_s236});
wire [19:0] direct_out_b7000001_c0_s244_use_e0_exclude_c0_s244;
wire [5:0] direct_out_b7000001_c0_s245_use_e0_exclude_c0_s245 = direct_out_b7000001_c0_s244_use_e0_exclude_c0_s244[5:0];
wire [16:0] direct_out_b7000001_c0_s246_use_e0_exclude_c0_s246 = ({{4{1'b0}}, direct_out_b7000001_c0_s243_use_e0_exclude_c0_s243} << 4);
wire direct_out_b7000001_c0_s247_use_e0_exclude_c0_s247;
wire direct_out_b7000001_c0_s248_use_e0_exclude_c0_s248 = (direct_out_b7000001_c0_s242_use_e0_exclude_c0_s242 & direct_out_b7000001_c0_s247_use_e0_exclude_c0_s247);
wire [13:0] direct_out_b7000001_c0_s249_use_e0_exclude_c0_s249 = ({{1{1'b0}}, direct_out_b7000001_c0_s243_use_e0_exclude_c0_s243} << 1);
wire direct_out_b7000001_c0_s250_use_e0_exclude_c0_s250 = (direct_out_b7000001_c0_s4_use_e0_exclude_c0_s4 & direct_out_b7000001_c0_s248_use_e0_exclude_c0_s248);
wire [8:0] direct_out_b7000001_c0_s251_use_e0_exclude_c0_s251;
wire direct_out_b7000001_c0_s252_use_e0_exclude_c0_s252 = ($unsigned(direct_out_b7000001_c0_s227_use_e0_exclude_c0_s227) < $unsigned(32'd35841));
wire [31:0] direct_out_b7000001_c0_s253_use_e0_exclude_c0_s253;
wire direct_out_b7000001_c0_s254_use_e0_exclude_c0_s254 = direct_out_b7000001_c0_s253_use_e0_exclude_c0_s253[0];
wire direct_out_b7000001_c0_s255_use_e0_exclude_c0_s255 = (direct_out_b7000001_c0_s254_use_e0_exclude_c0_s254 & direct_out_b7000001_c0_s252_use_e0_exclude_c0_s252);
wire direct_out_b7000001_c0_s256_use_e0_exclude_c0_s256 = (!direct_out_b7000001_c0_s250_use_e0_exclude_c0_s250);
wire direct_out_b7000001_c0_s257_use_e0_exclude_c0_s257 = ($unsigned(direct_out_b7000001_c0_s231_use_e0_exclude_c0_s231) == $unsigned(32'd71680));
wire [31:0] direct_out_b7000001_c0_s258_use_e0_exclude_c0_s258 = (direct_out_b7000001_c0_s257_use_e0_exclude_c0_s257 ? 32'd0 : direct_out_b7000001_c0_s231_use_e0_exclude_c0_s231);
wire direct_out_b7000001_c0_s259_use_e0_exclude_c0_s259 = (direct_out_b7000001_c0_s255_use_e0_exclude_c0_s255 | direct_out_b7000001_c0_s256_use_e0_exclude_c0_s256);
wire [16:0] direct_out_b7000001_c0_s260_use_e0_exclude_c0_s260 = (direct_out_b7000001_c0_s238_use_e0_exclude_c0_s238 + {{11{1'b0}}, direct_out_b7000001_c0_s245_use_e0_exclude_c0_s245});
wire direct_out_b7000001_c0_s261_use_e0_exclude_c0_s261 = (!direct_out_b7000001_c0_s259_use_e0_exclude_c0_s259);
wire direct_out_b7000001_c0_s262_use_e0_exclude_c0_s262;
wire [16:0] direct_out_b7000001_c0_s263_use_e0_exclude_c0_s263 = (direct_out_b7000001_c0_s246_use_e0_exclude_c0_s246 - {{3{1'b0}}, direct_out_b7000001_c0_s249_use_e0_exclude_c0_s249});
wire direct_out_b7000001_c0_s264_use_e0_exclude_c0_s264 = (direct_out_b7000001_c0_s160_use_e0_exclude_c0_s160 & direct_out_b7000001_c0_s262_use_e0_exclude_c0_s262);
wire direct_out_b7000001_c0_s265_use_e0_exclude_c0_s265 = (direct_out_b7000001_c0_s164_use_e0_exclude_c0_s164 & direct_out_b7000001_c0_s262_use_e0_exclude_c0_s262);
wire direct_out_b7000001_c0_s266_use_e0_exclude_c0_s266;
wire direct_out_b7000001_c0_s267_use_e0_exclude_c0_s267 = (direct_out_b7000001_c0_s266_use_e0_exclude_c0_s266 & direct_out_b7000001_c0_s261_use_e0_exclude_c0_s261);
wire direct_out_b7000001_c0_s268_use_e0_exclude_c0_s268 = (direct_out_b7000001_c0_s78_use_e0_exclude_c0_s78 & direct_out_b7000001_c0_s264_use_e0_exclude_c0_s264);
wire direct_out_b7000001_c0_s269_use_e0_exclude_c0_s269 = (direct_out_b7000001_c0_s267_use_e0_exclude_c0_s267 | direct_out_b7000001_c0_s265_use_e0_exclude_c0_s265);
wire [7:0] direct_out_b7000001_c0_s270_use_e0_exclude_c0_s270;
wire [10:0] direct_out_b7000001_c0_s271_use_e0_exclude_c0_s271 = ({{3{1'b0}}, direct_out_b7000001_c0_s270_use_e0_exclude_c0_s270} << 3);
wire direct_out_b7000001_c0_s272_use_e0_exclude_c0_s272 = (direct_out_b7000001_c0_s269_use_e0_exclude_c0_s269 | direct_out_b7000001_c0_s268_use_e0_exclude_c0_s268);
wire [19:0] direct_out_b7000001_c0_s273_use_e0_exclude_c0_s273;
wire [5:0] direct_out_b7000001_c0_s274_use_e0_exclude_c0_s274 = direct_out_b7000001_c0_s273_use_e0_exclude_c0_s273[5:0];
wire [7:0] direct_out_b7000001_c0_s275_use_e0_exclude_c0_s275;
wire [3:0] direct_out_b7000001_c0_s276_use_e0_exclude_c0_s276 = direct_out_b7000001_c0_s275_use_e0_exclude_c0_s275[3:0];
wire direct_out_b7000001_c0_s277_use_e0_exclude_c0_s277 = (!(|{{23{1'b0}}, direct_out_b7000001_c0_s251_use_e0_exclude_c0_s251}));
wire [8:0] direct_out_b7000001_c0_s278_use_e0_exclude_c0_s278 = ({{1{1'b0}}, direct_out_b7000001_c0_s270_use_e0_exclude_c0_s270} << 1);
wire [8:0] direct_out_b7000001_c0_s279_use_e0_exclude_c0_s279 = (direct_out_b7000001_c0_s277_use_e0_exclude_c0_s277 ? 9'd273 : direct_out_b7000001_c0_s251_use_e0_exclude_c0_s251);
wire [11:0] direct_out_b7000001_c0_s280_use_e0_exclude_c0_s280 = ({{1{1'b0}}, direct_out_b7000001_c0_s271_use_e0_exclude_c0_s271} + {{8{1'b0}}, direct_out_b7000001_c0_s276_use_e0_exclude_c0_s276});
wire [31:0] direct_out_b7000001_c0_s281_use_e0_exclude_c0_s281 = ({{15{1'b0}}, direct_out_b7000001_c0_s263_use_e0_exclude_c0_s263} + {{26{1'b0}}, direct_out_b7000001_c0_s274_use_e0_exclude_c0_s274});
wire [21:0] direct_out_b7000001_c0_s282_use_e0_exclude_c0_s282;
wire [9:0] direct_out_b7000001_c0_s283_use_e0_exclude_c0_s283 = direct_out_b7000001_c0_s282_use_e0_exclude_c0_s282[9:0];
wire [11:0] direct_out_b7000001_c0_s284_use_e0_exclude_c0_s284 = ({{3{1'b0}}, direct_out_b7000001_c0_s278_use_e0_exclude_c0_s278} + direct_out_b7000001_c0_s280_use_e0_exclude_c0_s280);
wire [12:0] direct_out_b7000001_c0_s285_use_e0_exclude_c0_s285 = ({{1{1'b0}}, direct_out_b7000001_c0_s284_use_e0_exclude_c0_s284} << 1);
wire [13:0] direct_out_b7000001_c0_s286_use_e0_exclude_c0_s286;
wire [5:0] direct_out_b7000001_c0_s287_use_e0_exclude_c0_s287 = direct_out_b7000001_c0_s286_use_e0_exclude_c0_s286[5:0];
wire [31:0] direct_out_b7000001_c0_s288_use_e0_exclude_c0_s288;
wire [12:0] direct_out_b7000001_c0_s289_use_e0_exclude_c0_s289 = (direct_out_b7000001_c0_s285_use_e0_exclude_c0_s285 + {{7{1'b0}}, direct_out_b7000001_c0_s287_use_e0_exclude_c0_s287});
wire direct_out_b7000001_c0_s290_use_e0_exclude_c0_s290 = (!(|{{22{1'b0}}, direct_out_b7000001_c0_s283_use_e0_exclude_c0_s283}));
wire [9:0] direct_out_b7000001_c0_s291_use_e0_exclude_c0_s291 = (direct_out_b7000001_c0_s290_use_e0_exclude_c0_s290 ? {{1{1'b0}}, direct_out_b7000001_c0_s279_use_e0_exclude_c0_s279} : direct_out_b7000001_c0_s283_use_e0_exclude_c0_s283);
wire [16:0] direct_out_b7000001_c0_s292_use_e0_exclude_c0_s292 = ({{4{1'b0}}, direct_out_b7000001_c0_s289_use_e0_exclude_c0_s289} << 4);
wire [18:0] direct_out_b7000001_c0_s293_use_e0_exclude_c0_s293 = ({{9{1'b0}}, direct_out_b7000001_c0_s291_use_e0_exclude_c0_s291} << 9);
wire [13:0] direct_out_b7000001_c0_s294_use_e0_exclude_c0_s294 = ({{1{1'b0}}, direct_out_b7000001_c0_s289_use_e0_exclude_c0_s289} << 1);
wire [24:0] direct_out_b7000001_c0_s295_use_e0_exclude_c0_s295 = ({{16{1'b0}}, direct_out_b7000001_c0_s279_use_e0_exclude_c0_s279} << 16);
wire [21:0] direct_out_b7000001_c0_s296_use_e0_exclude_c0_s296;
wire [18:0] direct_out_b7000001_c0_s297_use_e0_exclude_c0_s297 = (direct_out_b7000001_c0_s296_use_e0_exclude_c0_s296[18:0] & 19'd262144);
wire [18:0] direct_out_b7000001_c0_s298_use_e0_exclude_c0_s298 = (direct_out_b7000001_c0_s297_use_e0_exclude_c0_s297 | direct_out_b7000001_c0_s293_use_e0_exclude_c0_s293);
wire [31:0] direct_out_b7000001_c0_s299_use_e0_exclude_c0_s299;
wire [9:0] direct_out_b7000001_c0_s300_use_e0_exclude_c0_s300;
wire [30:0] direct_out_b7000001_c0_s301_use_e0_exclude_c0_s301;
wire [30:0] direct_out_b7000001_c0_s302_use_e0_exclude_c0_s302 = (direct_out_b7000001_c0_s301_use_e0_exclude_c0_s301 & 31'd2146959360);
wire [30:0] direct_out_b7000001_c0_s303_use_e0_exclude_c0_s303 = (direct_out_b7000001_c0_s302_use_e0_exclude_c0_s302 | {{21{1'b0}}, direct_out_b7000001_c0_s300_use_e0_exclude_c0_s300});
wire [30:0] direct_out_b7000001_c0_s304_use_e0_exclude_c0_s304 = (direct_out_b7000001_c0_s303_use_e0_exclude_c0_s303 | {{12{1'b0}}, direct_out_b7000001_c0_s298_use_e0_exclude_c0_s298});
wire [31:0] direct_out_b7000001_c0_s305_use_e0_exclude_c0_s305 = (direct_out_b7000001_c0_s299_use_e0_exclude_c0_s299 | 32'd1);
wire [31:0] direct_out_b7000001_c0_s307_use_e0_exclude_c0_s307 = {{1{1'b0}}, direct_out_b7000001_c0_s304_use_e0_exclude_c0_s304};
wire [16:0] direct_out_b7000001_c0_s312_use_e0_exclude_c0_s312 = (direct_out_b7000001_c0_s292_use_e0_exclude_c0_s292 - {{3{1'b0}}, direct_out_b7000001_c0_s294_use_e0_exclude_c0_s294});
wire [31:0] direct_out_b7000001_c0_s313_use_e0_exclude_c0_s313 = ({{31{1'b0}}, direct_out_b7000001_c0_s21_use_e0_exclude_c0_s21} ^ 32'd1);
wire direct_out_b7000001_c0_s314_use_e0_exclude_c0_s314 = (!(|direct_out_b7000001_c0_s288_use_e0_exclude_c0_s288));
wire [19:0] direct_out_b7000001_c0_s315_use_e0_exclude_c0_s315;
wire [5:0] direct_out_b7000001_c0_s316_use_e0_exclude_c0_s316 = direct_out_b7000001_c0_s315_use_e0_exclude_c0_s315[5:0];
wire direct_out_b7000001_c0_s317_use_e0_exclude_c0_s317 = (|direct_out_b7000001_c0_s288_use_e0_exclude_c0_s288);
wire direct_out_b7000001_c0_s318_use_e0_exclude_c0_s318 = (direct_out_b7000001_c0_s16_use_e0_exclude_c0_s16 & direct_out_b7000001_c0_s13_use_e0_exclude_c0_s13);
wire [3:0] direct_out_b7000001_c0_s319_use_e0_exclude_c0_s319 = initial_r4111_read[3:0];
wire [16:0] direct_out_b7000001_c0_s321_use_e0_exclude_c0_s321 = (direct_out_b7000001_c0_s312_use_e0_exclude_c0_s312 + {{11{1'b0}}, direct_out_b7000001_c0_s316_use_e0_exclude_c0_s316});
wire direct_out_b7000001_c0_s323_use_e0_exclude_c0_s323 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s319_use_e0_exclude_c0_s319}) == $unsigned(32'd15));
wire direct_out_b7000001_c0_s324_use_e0_exclude_c0_s324;
wire [3:0] direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325 = (direct_out_b7000001_c0_s323_use_e0_exclude_c0_s323 ? 4'd6 : direct_out_b7000001_c0_s319_use_e0_exclude_c0_s319);
wire direct_out_b7000001_c0_s327_use_e0_exclude_c0_s327 = (direct_out_b7000001_c0_s324_use_e0_exclude_c0_s324 & direct_out_b7000001_c0_s326_use_e0_exclude_c0_s326);
wire direct_out_b7000001_c0_s328_use_e0_exclude_c0_s328 = (direct_out_b7000001_c0_s327_use_e0_exclude_c0_s327 & direct_out_b7000001_c0_s4_use_e0_exclude_c0_s4);
wire [14:0] direct_out_b7000001_c0_s329_use_e0_exclude_c0_s329 = ({{2{1'b0}}, direct_out_b7000001_c0_s285_use_e0_exclude_c0_s285} + {{1{1'b0}}, direct_out_b7000001_c0_s286_use_e0_exclude_c0_s286});
wire direct_out_b7000001_c0_s331_use_e0_exclude_c0_s331 = (direct_out_b7000001_c0_s330_use_e0_exclude_c0_s330 & direct_out_b7000001_c0_s130_use_e0_exclude_c0_s130);
wire [18:0] direct_out_b7000001_c0_s332_use_e0_exclude_c0_s332 = ({{4{1'b0}}, direct_out_b7000001_c0_s329_use_e0_exclude_c0_s329} << 4);
wire direct_out_b7000001_c0_s333_use_e0_exclude_c0_s333 = (direct_out_b7000001_c0_s328_use_e0_exclude_c0_s328 | direct_out_b7000001_c0_s78_use_e0_exclude_c0_s78);
wire [15:0] direct_out_b7000001_c0_s334_use_e0_exclude_c0_s334 = ({{1{1'b0}}, direct_out_b7000001_c0_s329_use_e0_exclude_c0_s329} << 1);
wire direct_out_b7000001_c0_s335_use_e0_exclude_c0_s335 = (direct_out_b7000001_c0_s333_use_e0_exclude_c0_s333 & direct_out_b7000001_c0_s331_use_e0_exclude_c0_s331);
wire direct_out_b7000001_c0_s337_use_e0_exclude_c0_s337 = (direct_out_b7000001_c0_s335_use_e0_exclude_c0_s335 & direct_out_b7000001_c0_s89_use_e0_exclude_c0_s89);
wire direct_out_b7000001_c0_s339_use_e0_exclude_c0_s339 = (direct_out_b7000001_c0_s338_use_e0_exclude_c0_s338 & direct_out_b7000001_c0_s337_use_e0_exclude_c0_s337);
wire direct_out_b7000001_c0_s340_use_e0_exclude_c0_s340 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd1));
wire direct_out_b7000001_c0_s341_use_e0_exclude_c0_s341;
wire direct_out_b7000001_c0_s342_use_e0_exclude_c0_s342 = (direct_out_b7000001_c0_s341_use_e0_exclude_c0_s341 & direct_out_b7000001_c0_s339_use_e0_exclude_c0_s339);
wire direct_out_b7000001_c0_s343_use_e0_exclude_c0_s343 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd2));
wire [4:0] direct_out_b7000001_c0_s344_use_e0_exclude_c0_s344 = (direct_out_b7000001_c0_s340_use_e0_exclude_c0_s340 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b7000001_c0_s345_use_e0_exclude_c0_s345 = (direct_out_b7000001_c0_s343_use_e0_exclude_c0_s343 ? 6'd44 : {{1{1'b0}}, direct_out_b7000001_c0_s344_use_e0_exclude_c0_s344});
wire [31:0] direct_out_b7000001_c0_s346_use_e0_exclude_c0_s346;
wire [15:0] direct_out_b7000001_c0_s347_use_e0_exclude_c0_s347 = direct_out_b7000001_c0_s346_use_e0_exclude_c0_s346[15:0];
wire [18:0] direct_out_b7000001_c0_s348_use_e0_exclude_c0_s348 = (direct_out_b7000001_c0_s332_use_e0_exclude_c0_s332 - {{3{1'b0}}, direct_out_b7000001_c0_s334_use_e0_exclude_c0_s334});
wire [31:0] direct_out_b7000001_c0_s349_use_e0_exclude_c0_s349;
wire [31:0] direct_out_b7000001_c0_s350_use_e0_exclude_c0_s350;
wire [31:0] direct_out_b7000001_c0_s351_use_e0_exclude_c0_s351;
wire [7:0] direct_out_b7000001_c0_s352_use_e0_exclude_c0_s352 = direct_out_b7000001_c0_s351_use_e0_exclude_c0_s351[7:0];
wire [31:0] direct_out_b7000001_c0_s353_use_e0_exclude_c0_s353;
wire [27:0] direct_out_b7000001_c0_s354_use_e0_exclude_c0_s354 = (direct_out_b7000001_c0_s353_use_e0_exclude_c0_s353[27:0] & 28'd268431360);
wire [27:0] direct_out_b7000001_c0_s355_use_e0_exclude_c0_s355 = ({{20{1'b0}}, direct_out_b7000001_c0_s352_use_e0_exclude_c0_s352} | direct_out_b7000001_c0_s354_use_e0_exclude_c0_s354);
wire [31:0] direct_out_b7000001_c0_s356_use_e0_exclude_c0_s356 = (direct_out_b7000001_c0_s350_use_e0_exclude_c0_s350 ^ direct_out_b7000001_c0_s349_use_e0_exclude_c0_s349);
wire direct_out_b7000001_c0_s357_use_e0_exclude_c0_s357 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd3));
wire direct_out_b7000001_c0_s358_use_e0_exclude_c0_s358;
wire direct_out_b7000001_c0_s359_use_e0_exclude_c0_s359 = (direct_out_b7000001_c0_s358_use_e0_exclude_c0_s358 | direct_out_b7000001_c0_s242_use_e0_exclude_c0_s242);
wire [6:0] direct_out_b7000001_c0_s360_use_e0_exclude_c0_s360 = (direct_out_b7000001_c0_s357_use_e0_exclude_c0_s357 ? 7'd66 : {{1{1'b0}}, direct_out_b7000001_c0_s345_use_e0_exclude_c0_s345});
wire direct_out_b7000001_c0_s361_use_e0_exclude_c0_s361 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd9));
wire [31:0] direct_out_b7000001_c0_s362_use_e0_exclude_c0_s362;
wire [3:0] direct_out_b7000001_c0_s363_use_e0_exclude_c0_s363 = direct_out_b7000001_c0_s356_use_e0_exclude_c0_s356[3:0];
wire direct_out_b7000001_c0_s364_use_e0_exclude_c0_s364 = (direct_out_b7000001_c0_s361_use_e0_exclude_c0_s361 & direct_out_b7000001_c0_s247_use_e0_exclude_c0_s247);
wire [31:0] direct_out_b7000001_c0_s365_use_e0_exclude_c0_s365;
wire [3:0] direct_out_b7000001_c0_s366_use_e0_exclude_c0_s366 = (direct_out_b7000001_c0_s349_use_e0_exclude_c0_s349[3:0] & 4'd14);
wire [31:0] direct_out_b7000001_c0_s367_use_e0_exclude_c0_s367 = ({{28{1'b0}}, direct_out_b7000001_c0_s366_use_e0_exclude_c0_s366} | {{28{1'b0}}, direct_out_b7000001_c0_s363_use_e0_exclude_c0_s363});
wire [3:0] direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368;
wire direct_out_b7000001_c0_s369_use_e0_exclude_c0_s369 = (!direct_out_b7000001_c0_s359_use_e0_exclude_c0_s359);
wire [31:0] direct_out_b7000001_c0_s370_use_e0_exclude_c0_s370;
wire [8:0] direct_out_b7000001_c0_s371_use_e0_exclude_c0_s371 = (direct_out_b7000001_c0_s370_use_e0_exclude_c0_s370[8:0] & 9'd510);
wire [8:0] direct_out_b7000001_c0_s372_use_e0_exclude_c0_s372 = direct_out_b7000001_c0_s370_use_e0_exclude_c0_s370[8:0];
wire direct_out_b7000001_c0_s373_use_e0_exclude_c0_s373 = (direct_out_b7000001_c0_s364_use_e0_exclude_c0_s364 & direct_out_b7000001_c0_s369_use_e0_exclude_c0_s369);
wire direct_out_b7000001_c0_s374_use_e0_exclude_c0_s374 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd4));
wire [6:0] direct_out_b7000001_c0_s376_use_e0_exclude_c0_s376 = (direct_out_b7000001_c0_s374_use_e0_exclude_c0_s374 ? 7'd88 : direct_out_b7000001_c0_s360_use_e0_exclude_c0_s360);
wire direct_out_b7000001_c0_s377_use_e0_exclude_c0_s377 = (!direct_out_b7000001_c0_s364_use_e0_exclude_c0_s364);
wire [31:0] direct_out_b7000001_c0_s380_use_e0_exclude_c0_s380;
wire direct_out_b7000001_c0_s382_use_e0_exclude_c0_s382 = (direct_out_b7000001_c0_s4_use_e0_exclude_c0_s4 & direct_out_b7000001_c0_s373_use_e0_exclude_c0_s373);
wire direct_out_b7000001_c0_s383_use_e0_exclude_c0_s383 = (direct_out_b7000001_c0_s361_use_e0_exclude_c0_s361 & direct_out_b7000001_c0_s377_use_e0_exclude_c0_s377);
wire [21:0] direct_out_b7000001_c0_s384_use_e0_exclude_c0_s384;
wire [9:0] direct_out_b7000001_c0_s385_use_e0_exclude_c0_s385 = direct_out_b7000001_c0_s384_use_e0_exclude_c0_s384[9:0];
wire direct_out_b7000001_c0_s387_use_e0_exclude_c0_s387 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd5));
wire [6:0] direct_out_b7000001_c0_s388_use_e0_exclude_c0_s388 = (direct_out_b7000001_c0_s387_use_e0_exclude_c0_s387 ? 7'd110 : direct_out_b7000001_c0_s376_use_e0_exclude_c0_s376);
wire direct_out_b7000001_c0_s389_use_e0_exclude_c0_s389 = (direct_out_b7000001_c0_s364_use_e0_exclude_c0_s364 & direct_out_b7000001_c0_s358_use_e0_exclude_c0_s358);
wire direct_out_b7000001_c0_s390_use_e0_exclude_c0_s390 = (direct_out_b7000001_c0_s383_use_e0_exclude_c0_s383 | direct_out_b7000001_c0_s382_use_e0_exclude_c0_s382);
wire [31:0] direct_out_b7000001_c0_s391_use_e0_exclude_c0_s391 = ({{31{1'b0}}, direct_out_b7000001_c0_s272_use_e0_exclude_c0_s272} ^ 32'd1);
wire direct_out_b7000001_c0_s392_use_e0_exclude_c0_s392 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd6));
wire [7:0] direct_out_b7000001_c0_s393_use_e0_exclude_c0_s393 = (direct_out_b7000001_c0_s392_use_e0_exclude_c0_s392 ? 8'd132 : {{1{1'b0}}, direct_out_b7000001_c0_s388_use_e0_exclude_c0_s388});
wire direct_out_b7000001_c0_s394_use_e0_exclude_c0_s394 = (direct_out_b7000001_c0_s390_use_e0_exclude_c0_s390 | direct_out_b7000001_c0_s389_use_e0_exclude_c0_s389);
wire direct_out_b7000001_c0_s395_use_e0_exclude_c0_s395 = (direct_out_b7000001_c0_s326_use_e0_exclude_c0_s326 & direct_out_b7000001_c0_s391_use_e0_exclude_c0_s391[0]);
wire direct_out_b7000001_c0_s396_use_e0_exclude_c0_s396 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd7));
wire direct_out_b7000001_c0_s397_use_e0_exclude_c0_s397 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368}) == $unsigned(32'd1));
wire direct_out_b7000001_c0_s398_use_e0_exclude_c0_s398 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368}) == $unsigned(32'd2));
wire [7:0] direct_out_b7000001_c0_s399_use_e0_exclude_c0_s399 = (direct_out_b7000001_c0_s396_use_e0_exclude_c0_s396 ? 8'd154 : direct_out_b7000001_c0_s393_use_e0_exclude_c0_s393);
wire [1:0] direct_out_b7000001_c0_s400_use_e0_exclude_c0_s400 = (direct_out_b7000001_c0_s398_use_e0_exclude_c0_s398 ? 2'd2 : {{1{1'b0}}, direct_out_b7000001_c0_s397_use_e0_exclude_c0_s397});
wire direct_out_b7000001_c0_s401_use_e0_exclude_c0_s401 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd8));
wire [7:0] direct_out_b7000001_c0_s402_use_e0_exclude_c0_s402 = (direct_out_b7000001_c0_s401_use_e0_exclude_c0_s401 ? 8'd176 : direct_out_b7000001_c0_s399_use_e0_exclude_c0_s399);
wire [20:0] direct_out_b7000001_c0_s403_use_e0_exclude_c0_s403 = ({{2{1'b0}}, direct_out_b7000001_c0_s348_use_e0_exclude_c0_s348} + {{1{1'b0}}, direct_out_b7000001_c0_s315_use_e0_exclude_c0_s315});
wire direct_out_b7000001_c0_s404_use_e0_exclude_c0_s404 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368}) == $unsigned(32'd3));
wire [1:0] direct_out_b7000001_c0_s405_use_e0_exclude_c0_s405 = (direct_out_b7000001_c0_s404_use_e0_exclude_c0_s404 ? 2'd3 : direct_out_b7000001_c0_s400_use_e0_exclude_c0_s400);
wire [4:0] direct_out_b7000001_c0_s406_use_e0_exclude_c0_s406 = direct_out_b7000001_c0_s403_use_e0_exclude_c0_s403[4:0];
wire direct_out_b7000001_c0_s407_use_e0_exclude_c0_s407 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd9));
wire direct_out_b7000001_c0_s408_use_e0_exclude_c0_s408 = (!direct_out_b7000001_c0_s241_use_e0_exclude_c0_s241);
wire [7:0] direct_out_b7000001_c0_s409_use_e0_exclude_c0_s409 = (direct_out_b7000001_c0_s407_use_e0_exclude_c0_s407 ? 8'd198 : direct_out_b7000001_c0_s402_use_e0_exclude_c0_s402);
wire direct_out_b7000001_c0_s411_use_e0_exclude_c0_s411 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368}) == $unsigned(32'd4));
wire [31:0] direct_out_b7000001_c0_s412_use_e0_exclude_c0_s412;
wire direct_out_b7000001_c0_s413_use_e0_exclude_c0_s413 = (!(|{{16{1'b0}}, direct_out_b7000001_c0_s347_use_e0_exclude_c0_s347}));
wire [2:0] direct_out_b7000001_c0_s414_use_e0_exclude_c0_s414 = (direct_out_b7000001_c0_s411_use_e0_exclude_c0_s411 ? 3'd4 : {{1{1'b0}}, direct_out_b7000001_c0_s405_use_e0_exclude_c0_s405});
wire direct_out_b7000001_c0_s415_use_e0_exclude_c0_s415 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd10));
wire [7:0] direct_out_b7000001_c0_s416_use_e0_exclude_c0_s416 = (direct_out_b7000001_c0_s415_use_e0_exclude_c0_s415 ? 8'd220 : direct_out_b7000001_c0_s409_use_e0_exclude_c0_s409);
wire direct_out_b7000001_c0_s418_use_e0_exclude_c0_s418 = ($unsigned(direct_out_b7000001_c0_s346_use_e0_exclude_c0_s346) < $unsigned(32'd65536));
wire direct_out_b7000001_c0_s419_use_e0_exclude_c0_s419 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26}) != $unsigned(32'd3));
wire direct_out_b7000001_c0_s420_use_e0_exclude_c0_s420 = (direct_out_b7000001_c0_s419_use_e0_exclude_c0_s419 | direct_out_b7000001_c0_s418_use_e0_exclude_c0_s418);
wire direct_out_b7000001_c0_s421_use_e0_exclude_c0_s421 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd11));
wire direct_out_b7000001_c0_s422_use_e0_exclude_c0_s422 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368}) == $unsigned(32'd5));
wire [7:0] direct_out_b7000001_c0_s423_use_e0_exclude_c0_s423 = (direct_out_b7000001_c0_s421_use_e0_exclude_c0_s421 ? 8'd242 : direct_out_b7000001_c0_s416_use_e0_exclude_c0_s416);
wire [2:0] direct_out_b7000001_c0_s424_use_e0_exclude_c0_s424 = (direct_out_b7000001_c0_s422_use_e0_exclude_c0_s422 ? 3'd5 : direct_out_b7000001_c0_s414_use_e0_exclude_c0_s414);
wire direct_out_b7000001_c0_s427_use_e0_exclude_c0_s427 = (!($unsigned(direct_out_b7000001_c0_s362_use_e0_exclude_c0_s362) < $unsigned(direct_out_b7000001_c0_s365_use_e0_exclude_c0_s365)));
wire direct_out_b7000001_c0_s428_use_e0_exclude_c0_s428 = (!(|{{4{1'b0}}, direct_out_b7000001_c0_s355_use_e0_exclude_c0_s355}));
wire direct_out_b7000001_c0_s429_use_e0_exclude_c0_s429 = (direct_out_b7000001_c0_s81_use_e0_exclude_c0_s81 | direct_out_b7000001_c0_s148_use_e0_exclude_c0_s148);
wire [2:0] direct_out_b7000001_c0_s430_use_e0_exclude_c0_s430 = (direct_out_b7000001_c0_s148_use_e0_exclude_c0_s148 ? 3'd3 : 3'd7);
wire direct_out_b7000001_c0_s431_use_e0_exclude_c0_s431 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd12));
wire [8:0] direct_out_b7000001_c0_s432_use_e0_exclude_c0_s432 = (direct_out_b7000001_c0_s431_use_e0_exclude_c0_s431 ? 9'd264 : {{1{1'b0}}, direct_out_b7000001_c0_s423_use_e0_exclude_c0_s423});
wire direct_out_b7000001_c0_s434_use_e0_exclude_c0_s434 = (direct_out_b7000001_c0_s149_use_e0_exclude_c0_s149 | direct_out_b7000001_c0_s139_use_e0_exclude_c0_s139);
wire direct_out_b7000001_c0_s435_use_e0_exclude_c0_s435 = ($unsigned(direct_out_b7000001_c0_s362_use_e0_exclude_c0_s362) < $unsigned(32'd2147483647));
wire direct_out_b7000001_c0_s436_use_e0_exclude_c0_s436 = (direct_out_b7000001_c0_s163_use_e0_exclude_c0_s163 | direct_out_b7000001_c0_s145_use_e0_exclude_c0_s145);
wire direct_out_b7000001_c0_s437_use_e0_exclude_c0_s437 = (direct_out_b7000001_c0_s159_use_e0_exclude_c0_s159 | direct_out_b7000001_c0_s153_use_e0_exclude_c0_s153);
wire [31:0] direct_out_b7000001_c0_s439_use_e0_exclude_c0_s439;
wire direct_out_b7000001_c0_s440_use_e0_exclude_c0_s440 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368}) == $unsigned(32'd6));
wire [27:0] direct_out_b7000001_c0_s441_use_e0_exclude_c0_s441;
wire direct_out_b7000001_c0_s442_use_e0_exclude_c0_s442;
wire direct_out_b7000001_c0_s443_use_e0_exclude_c0_s443 = (direct_out_b7000001_c0_s427_use_e0_exclude_c0_s427 & direct_out_b7000001_c0_s435_use_e0_exclude_c0_s435);
wire direct_out_b7000001_c0_s444_use_e0_exclude_c0_s444 = (direct_out_b7000001_c0_s248_use_e0_exclude_c0_s248 | direct_out_b7000001_c0_s16_use_e0_exclude_c0_s16);
wire [2:0] direct_out_b7000001_c0_s445_use_e0_exclude_c0_s445 = (direct_out_b7000001_c0_s440_use_e0_exclude_c0_s440 ? 3'd6 : direct_out_b7000001_c0_s424_use_e0_exclude_c0_s424);
wire [31:0] direct_out_b7000001_c0_s446_use_e0_exclude_c0_s446 = ({{4{1'b0}}, direct_out_b7000001_c0_s441_use_e0_exclude_c0_s441} ^ initial_r4111_read);
wire [3:0] direct_out_b7000001_c0_s447_use_e0_exclude_c0_s447 = direct_out_b7000001_c0_s446_use_e0_exclude_c0_s446[3:0];
wire direct_out_b7000001_c0_s448_use_e0_exclude_c0_s448 = (|{{28{1'b0}}, direct_out_b7000001_c0_s71_use_e0_exclude_c0_s71});
wire [2:0] direct_out_b7000001_c0_s449_use_e0_exclude_c0_s449 = (direct_out_b7000001_c0_s429_use_e0_exclude_c0_s429 ? direct_out_b7000001_c0_s430_use_e0_exclude_c0_s430 : 3'd6);
wire direct_out_b7000001_c0_s452_use_e0_exclude_c0_s452 = (direct_out_b7000001_c0_s326_use_e0_exclude_c0_s326 & stream_pin_endpoint0_peer);
wire direct_out_b7000001_c0_s453_use_e0_exclude_c0_s453;
wire direct_out_b7000001_c0_s454_use_e0_exclude_c0_s454 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10}) == $unsigned(32'd7));
wire direct_out_b7000001_c0_s455_use_e0_exclude_c0_s455 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd13));
wire direct_out_b7000001_c0_s456_use_e0_exclude_c0_s456 = (direct_out_b7000001_c0_s77_use_e0_exclude_c0_s77 | direct_out_b7000001_c0_s429_use_e0_exclude_c0_s429);
wire [8:0] direct_out_b7000001_c0_s457_use_e0_exclude_c0_s457 = (direct_out_b7000001_c0_s455_use_e0_exclude_c0_s455 ? 9'd286 : direct_out_b7000001_c0_s432_use_e0_exclude_c0_s432);
wire direct_out_b7000001_c0_s458_use_e0_exclude_c0_s458 = (direct_out_b7000001_c0_s118_use_e0_exclude_c0_s118 | direct_out_b7000001_c0_s112_use_e0_exclude_c0_s112);
wire direct_out_b7000001_c0_s459_use_e0_exclude_c0_s459 = (direct_out_b7000001_c0_s437_use_e0_exclude_c0_s437 | direct_out_b7000001_c0_s434_use_e0_exclude_c0_s434);
wire direct_out_b7000001_c0_s460_use_e0_exclude_c0_s460 = (|{{4{1'b0}}, direct_out_b7000001_c0_s355_use_e0_exclude_c0_s355});
wire direct_out_b7000001_c0_s461_use_e0_exclude_c0_s461 = (direct_out_b7000001_c0_s137_use_e0_exclude_c0_s137 | direct_out_b7000001_c0_s436_use_e0_exclude_c0_s436);
wire [27:0] direct_out_b7000001_c0_s463_use_e0_exclude_c0_s463 = (direct_out_b7000001_c0_s453_use_e0_exclude_c0_s453 ? 28'd245760000 : 28'd0);
wire direct_out_b7000001_c0_s464_use_e0_exclude_c0_s464 = (!(|direct_out_b7000001_c0_s367_use_e0_exclude_c0_s367));
wire [2:0] direct_out_b7000001_c0_s465_use_e0_exclude_c0_s465;
wire direct_out_b7000001_c0_s466_use_e0_exclude_c0_s466;
wire direct_out_b7000001_c0_s467_use_e0_exclude_c0_s467 = (direct_out_b7000001_c0_s464_use_e0_exclude_c0_s464 & direct_out_b7000001_c0_s443_use_e0_exclude_c0_s443);
wire direct_out_b7000001_c0_s468_use_e0_exclude_c0_s468 = (direct_out_b7000001_c0_s444_use_e0_exclude_c0_s444 & direct_out_b7000001_c0_s247_use_e0_exclude_c0_s247);
wire [3:0] direct_out_b7000001_c0_s470_use_e0_exclude_c0_s470;
wire [3:0] direct_out_b7000001_c0_s471_use_e0_exclude_c0_s471 = (direct_out_b7000001_c0_s456_use_e0_exclude_c0_s456 ? {{1{1'b0}}, direct_out_b7000001_c0_s449_use_e0_exclude_c0_s449} : direct_out_b7000001_c0_s470_use_e0_exclude_c0_s470);
wire direct_out_b7000001_c0_s473_use_e0_exclude_c0_s473 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368}) == $unsigned(32'd7));
wire direct_out_b7000001_c0_s474_use_e0_exclude_c0_s474 = (direct_out_b7000001_c0_s452_use_e0_exclude_c0_s452 & direct_out_b7000001_c0_s194_use_e0_exclude_c0_s194);
wire direct_out_b7000001_c0_s475_use_e0_exclude_c0_s475 = (direct_out_b7000001_c0_s99_use_e0_exclude_c0_s99 | direct_out_b7000001_c0_s145_use_e0_exclude_c0_s145);
wire [1:0] direct_out_b7000001_c0_s476_use_e0_exclude_c0_s476 = (direct_out_b7000001_c0_s448_use_e0_exclude_c0_s448 ? 2'd3 : 2'd0);
wire direct_out_b7000001_c0_s477_use_e0_exclude_c0_s477 = (direct_out_b7000001_c0_s111_use_e0_exclude_c0_s111 | direct_out_b7000001_c0_s88_use_e0_exclude_c0_s88);
wire direct_out_b7000001_c0_s478_use_e0_exclude_c0_s478 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd14));
wire direct_out_b7000001_c0_s479_use_e0_exclude_c0_s479 = ($unsigned({{23{1'b0}}, direct_out_b7000001_c0_s371_use_e0_exclude_c0_s371}) < $unsigned(32'd274));
wire [8:0] direct_out_b7000001_c0_s480_use_e0_exclude_c0_s480 = (direct_out_b7000001_c0_s478_use_e0_exclude_c0_s478 ? 9'd308 : direct_out_b7000001_c0_s457_use_e0_exclude_c0_s457);
wire [2:0] direct_out_b7000001_c0_s481_use_e0_exclude_c0_s481 = (direct_out_b7000001_c0_s473_use_e0_exclude_c0_s473 ? 3'd7 : direct_out_b7000001_c0_s445_use_e0_exclude_c0_s445);
wire direct_out_b7000001_c0_s482_use_e0_exclude_c0_s482 = (direct_out_b7000001_c0_s108_use_e0_exclude_c0_s108 | direct_out_b7000001_c0_s458_use_e0_exclude_c0_s458);
wire direct_out_b7000001_c0_s483_use_e0_exclude_c0_s483 = ($unsigned(direct_out_b7000001_c0_s380_use_e0_exclude_c0_s380) < $unsigned(32'd245760000));
wire direct_out_b7000001_c0_s484_use_e0_exclude_c0_s484 = (!(|{{23{1'b0}}, direct_out_b7000001_c0_s372_use_e0_exclude_c0_s372}));
wire direct_out_b7000001_c0_s485_use_e0_exclude_c0_s485 = (direct_out_b7000001_c0_s461_use_e0_exclude_c0_s461 | direct_out_b7000001_c0_s459_use_e0_exclude_c0_s459);
wire [2:0] direct_out_b7000001_c0_s486_use_e0_exclude_c0_s486 = (direct_out_b7000001_c0_s135_use_e0_exclude_c0_s135 ? 3'd3 : 3'd4);
wire direct_out_b7000001_c0_s487_use_e0_exclude_c0_s487 = (direct_out_b7000001_c0_s115_use_e0_exclude_c0_s115 | direct_out_b7000001_c0_s107_use_e0_exclude_c0_s107);
wire [1:0] direct_out_b7000001_c0_s488_use_e0_exclude_c0_s488 = (direct_out_b7000001_c0_s107_use_e0_exclude_c0_s107 ? 2'd1 : direct_out_b7000001_c0_s476_use_e0_exclude_c0_s476);
wire direct_out_b7000001_c0_s489_use_e0_exclude_c0_s489 = (direct_out_b7000001_c0_s484_use_e0_exclude_c0_s484 | direct_out_b7000001_c0_s479_use_e0_exclude_c0_s479);
wire direct_out_b7000001_c0_s490_use_e0_exclude_c0_s490 = (direct_out_b7000001_c0_s78_use_e0_exclude_c0_s78 & direct_out_b7000001_c0_s331_use_e0_exclude_c0_s331);
wire direct_out_b7000001_c0_s494_use_e0_exclude_c0_s494 = (direct_out_b7000001_c0_s467_use_e0_exclude_c0_s467 & direct_out_b7000001_c0_s483_use_e0_exclude_c0_s483);
wire direct_out_b7000001_c0_s496_use_e0_exclude_c0_s496 = (!(|{{22{1'b0}}, direct_out_b7000001_c0_s385_use_e0_exclude_c0_s385}));
wire [9:0] direct_out_b7000001_c0_s497_use_e0_exclude_c0_s497 = (direct_out_b7000001_c0_s496_use_e0_exclude_c0_s496 ? {{1{1'b0}}, direct_out_b7000001_c0_s279_use_e0_exclude_c0_s279} : direct_out_b7000001_c0_s385_use_e0_exclude_c0_s385);
wire direct_out_b7000001_c0_s498_use_e0_exclude_c0_s498 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368}) == $unsigned(32'd9));
wire direct_out_b7000001_c0_s499_use_e0_exclude_c0_s499 = ($unsigned({{24{(($signed(direct_out_b7000001_c0_s386_use_e0_exclude_c0_s386) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c0_s386_use_e0_exclude_c0_s386}) == $unsigned(32'd1));
wire direct_out_b7000001_c0_s500_use_e0_exclude_c0_s500 = (direct_out_b7000001_c0_s167_use_e0_exclude_c0_s167 | direct_out_b7000001_c0_s124_use_e0_exclude_c0_s124);
wire [3:0] direct_out_b7000001_c0_s502_use_e0_exclude_c0_s502 = (direct_out_b7000001_c0_s498_use_e0_exclude_c0_s498 ? 4'd9 : {{1{1'b0}}, direct_out_b7000001_c0_s481_use_e0_exclude_c0_s481});
wire [3:0] direct_out_b7000001_c0_s503_use_e0_exclude_c0_s503 = (direct_out_b7000001_c0_s474_use_e0_exclude_c0_s474 ? 4'd1 : direct_out_b7000001_c0_s471_use_e0_exclude_c0_s471);
wire direct_out_b7000001_c0_s504_use_e0_exclude_c0_s504 = (direct_out_b7000001_c0_s477_use_e0_exclude_c0_s477 | direct_out_b7000001_c0_s475_use_e0_exclude_c0_s475);
wire direct_out_b7000001_c0_s505_use_e0_exclude_c0_s505 = (direct_out_b7000001_c0_s16_use_e0_exclude_c0_s16 & direct_out_b7000001_c0_s499_use_e0_exclude_c0_s499);
wire direct_out_b7000001_c0_s506_use_e0_exclude_c0_s506 = (direct_out_b7000001_c0_s482_use_e0_exclude_c0_s482 | direct_out_b7000001_c0_s163_use_e0_exclude_c0_s163);
wire direct_out_b7000001_c0_s507_use_e0_exclude_c0_s507 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s325_use_e0_exclude_c0_s325}) == $unsigned(32'd15));
wire [8:0] direct_out_b7000001_c0_s508_use_e0_exclude_c0_s508 = (direct_out_b7000001_c0_s507_use_e0_exclude_c0_s507 ? 9'd330 : direct_out_b7000001_c0_s480_use_e0_exclude_c0_s480);
wire direct_out_b7000001_c0_s509_use_e0_exclude_c0_s509 = (direct_out_b7000001_c0_s485_use_e0_exclude_c0_s485 | direct_out_b7000001_c0_s135_use_e0_exclude_c0_s135);
wire [2:0] direct_out_b7000001_c0_s510_use_e0_exclude_c0_s510 = (direct_out_b7000001_c0_s140_use_e0_exclude_c0_s140 ? direct_out_b7000001_c0_s486_use_e0_exclude_c0_s486 : 3'd5);
wire [2:0] direct_out_b7000001_c0_s514_use_e0_exclude_c0_s514 = (direct_out_b7000001_c0_s124_use_e0_exclude_c0_s124 ? 3'd0 : 3'd4);
wire [3:0] direct_out_b7000001_c0_s515_use_e0_exclude_c0_s515 = (direct_out_b7000001_c0_s500_use_e0_exclude_c0_s500 ? {{1{1'b0}}, direct_out_b7000001_c0_s514_use_e0_exclude_c0_s514} : direct_out_b7000001_c0_s503_use_e0_exclude_c0_s503);
wire [31:0] direct_out_b7000001_c0_s516_use_e0_exclude_c0_s516 = ({{31{1'b0}}, direct_out_b7000001_c0_s468_use_e0_exclude_c0_s468} ^ 32'd1);
wire direct_out_b7000001_c0_s517_use_e0_exclude_c0_s517 = (direct_out_b7000001_c0_s149_use_e0_exclude_c0_s149 | direct_out_b7000001_c0_s140_use_e0_exclude_c0_s140);
wire direct_out_b7000001_c0_s518_use_e0_exclude_c0_s518 = (direct_out_b7000001_c0_s494_use_e0_exclude_c0_s494 & direct_out_b7000001_c0_s489_use_e0_exclude_c0_s489);
wire direct_out_b7000001_c0_s519_use_e0_exclude_c0_s519 = (direct_out_b7000001_c0_s326_use_e0_exclude_c0_s326 & direct_out_b7000001_c0_s490_use_e0_exclude_c0_s490);
wire [1:0] direct_out_b7000001_c0_s520_use_e0_exclude_c0_s520 = (direct_out_b7000001_c0_s487_use_e0_exclude_c0_s487 ? direct_out_b7000001_c0_s488_use_e0_exclude_c0_s488 : 2'd2);
wire direct_out_b7000001_c0_s521_use_e0_exclude_c0_s521 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368}) == $unsigned(32'd10));
wire direct_out_b7000001_c0_s522_use_e0_exclude_c0_s522 = (direct_out_b7000001_c0_s364_use_e0_exclude_c0_s364 & direct_out_b7000001_c0_s359_use_e0_exclude_c0_s359);
wire [3:0] direct_out_b7000001_c0_s524_use_e0_exclude_c0_s524 = (direct_out_b7000001_c0_s521_use_e0_exclude_c0_s521 ? 4'd10 : direct_out_b7000001_c0_s502_use_e0_exclude_c0_s502);
wire direct_out_b7000001_c0_s526_use_e0_exclude_c0_s526 = (direct_out_b7000001_c0_s147_use_e0_exclude_c0_s147 | direct_out_b7000001_c0_s500_use_e0_exclude_c0_s500);
wire direct_out_b7000001_c0_s527_use_e0_exclude_c0_s527 = (direct_out_b7000001_c0_s506_use_e0_exclude_c0_s506 | direct_out_b7000001_c0_s504_use_e0_exclude_c0_s504);
wire direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 = (direct_out_b7000001_c0_s215_use_e0_exclude_c0_s215 & direct_out_b7000001_c0_s210_use_e0_exclude_c0_s210);
wire [1:0] direct_out_b7000001_c0_s529_use_e0_exclude_c0_s529 = (direct_out_b7000001_c0_s145_use_e0_exclude_c0_s145 ? 2'd2 : 2'd0);
wire [2:0] direct_out_b7000001_c0_s530_use_e0_exclude_c0_s530 = (direct_out_b7000001_c0_s153_use_e0_exclude_c0_s153 ? 3'd6 : 3'd7);
wire [2:0] direct_out_b7000001_c0_s531_use_e0_exclude_c0_s531 = (direct_out_b7000001_c0_s517_use_e0_exclude_c0_s517 ? direct_out_b7000001_c0_s510_use_e0_exclude_c0_s510 : direct_out_b7000001_c0_s530_use_e0_exclude_c0_s530);
wire [3:0] direct_out_b7000001_c0_s532_use_e0_exclude_c0_s532 = (direct_out_b7000001_c0_s509_use_e0_exclude_c0_s509 ? 4'd5 : direct_out_b7000001_c0_s471_use_e0_exclude_c0_s471);
wire [3:0] direct_out_b7000001_c0_s533_use_e0_exclude_c0_s533 = (direct_out_b7000001_c0_s526_use_e0_exclude_c0_s526 ? direct_out_b7000001_c0_s515_use_e0_exclude_c0_s515 : direct_out_b7000001_c0_s532_use_e0_exclude_c0_s532);
wire direct_out_b7000001_c0_s536_use_e0_exclude_c0_s536 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368}) == $unsigned(32'd11));
wire [2:0] direct_out_b7000001_c0_s537_use_e0_exclude_c0_s537;
wire [2:0] direct_out_b7000001_c0_s538_use_e0_exclude_c0_s538 = (direct_out_b7000001_c0_s527_use_e0_exclude_c0_s527 ? {{1{1'b0}}, direct_out_b7000001_c0_s529_use_e0_exclude_c0_s529} : direct_out_b7000001_c0_s537_use_e0_exclude_c0_s537);
wire direct_out_b7000001_c0_s539_use_e0_exclude_c0_s539 = (direct_out_b7000001_c0_s115_use_e0_exclude_c0_s115 & direct_out_b7000001_c0_s448_use_e0_exclude_c0_s448);
wire direct_out_b7000001_c0_s540_use_e0_exclude_c0_s540 = (direct_out_b7000001_c0_s153_use_e0_exclude_c0_s153 | direct_out_b7000001_c0_s517_use_e0_exclude_c0_s517);
wire direct_out_b7000001_c0_s541_use_e0_exclude_c0_s541;
wire direct_out_b7000001_c0_s542_use_e0_exclude_c0_s542 = (direct_out_b7000001_c0_s505_use_e0_exclude_c0_s505 & direct_out_b7000001_c0_s541_use_e0_exclude_c0_s541);
wire direct_out_b7000001_c0_s544_use_e0_exclude_c0_s544 = (direct_out_b7000001_c0_s16_use_e0_exclude_c0_s16 & direct_out_b7000001_c0_s373_use_e0_exclude_c0_s373);
wire [2:0] direct_out_b7000001_c0_s545_use_e0_exclude_c0_s545 = (direct_out_b7000001_c0_s135_use_e0_exclude_c0_s135 ? 3'd6 : 3'd7);
wire [3:0] direct_out_b7000001_c0_s546_use_e0_exclude_c0_s546 = (direct_out_b7000001_c0_s536_use_e0_exclude_c0_s536 ? 4'd11 : direct_out_b7000001_c0_s524_use_e0_exclude_c0_s524);
wire direct_out_b7000001_c0_s547_use_e0_exclude_c0_s547 = ($unsigned({{27{1'b0}}, direct_out_b7000001_c0_s214_use_e0_exclude_c0_s214}) != $unsigned(32'd22));
wire direct_out_b7000001_c0_s549_use_e0_exclude_c0_s549 = (direct_out_b7000001_c0_s547_use_e0_exclude_c0_s547 & direct_out_b7000001_c0_s210_use_e0_exclude_c0_s210);
wire direct_out_b7000001_c0_s550_use_e0_exclude_c0_s550 = (direct_out_b7000001_c0_s466_use_e0_exclude_c0_s466 & direct_out_b7000001_c0_s542_use_e0_exclude_c0_s542);
wire [3:0] direct_out_b7000001_c0_s551_use_e0_exclude_c0_s551 = (direct_out_b7000001_c0_s140_use_e0_exclude_c0_s140 ? {{1{1'b0}}, direct_out_b7000001_c0_s545_use_e0_exclude_c0_s545} : 4'd9);
wire direct_out_b7000001_c0_s552_use_e0_exclude_c0_s552 = (direct_out_b7000001_c0_s339_use_e0_exclude_c0_s339 & direct_out_b7000001_c0_s518_use_e0_exclude_c0_s518);
wire [3:0] direct_out_b7000001_c0_s553_use_e0_exclude_c0_s553 = (direct_out_b7000001_c0_s549_use_e0_exclude_c0_s549 ? direct_out_b7000001_c0_s471_use_e0_exclude_c0_s471 : direct_out_b7000001_c0_s533_use_e0_exclude_c0_s533);
wire direct_out_b7000001_c0_s554_use_e0_exclude_c0_s554 = (!direct_out_b7000001_c0_s518_use_e0_exclude_c0_s518);
wire direct_out_b7000001_c0_s558_use_e0_exclude_c0_s558;
wire direct_out_b7000001_c0_s559_use_e0_exclude_c0_s559 = (direct_out_b7000001_c0_s558_use_e0_exclude_c0_s558 & direct_out_b7000001_c0_s522_use_e0_exclude_c0_s522);
wire direct_out_b7000001_c0_s562_use_e0_exclude_c0_s562 = (direct_out_b7000001_c0_s339_use_e0_exclude_c0_s339 & direct_out_b7000001_c0_s554_use_e0_exclude_c0_s554);
wire direct_out_b7000001_c0_s563_use_e0_exclude_c0_s563 = (direct_out_b7000001_c0_s159_use_e0_exclude_c0_s159 | direct_out_b7000001_c0_s540_use_e0_exclude_c0_s540);
wire direct_out_b7000001_c0_s564_use_e0_exclude_c0_s564 = (direct_out_b7000001_c0_s559_use_e0_exclude_c0_s559 | direct_out_b7000001_c0_s544_use_e0_exclude_c0_s544);
wire direct_out_b7000001_c0_s565_use_e0_exclude_c0_s565;
wire direct_out_b7000001_c0_s566_use_e0_exclude_c0_s566 = (direct_out_b7000001_c0_s148_use_e0_exclude_c0_s148 | direct_out_b7000001_c0_s77_use_e0_exclude_c0_s77);
wire direct_out_b7000001_c0_s569_use_e0_exclude_c0_s569 = (direct_out_b7000001_c0_s67_use_e0_exclude_c0_s67 | direct_out_b7000001_c0_s539_use_e0_exclude_c0_s539);
wire direct_out_b7000001_c0_s570_use_e0_exclude_c0_s570 = (direct_out_b7000001_c0_s167_use_e0_exclude_c0_s167 | direct_out_b7000001_c0_s145_use_e0_exclude_c0_s145);
wire direct_out_b7000001_c0_s571_use_e0_exclude_c0_s571 = (!(|{{29{1'b0}}, direct_out_b7000001_c0_s465_use_e0_exclude_c0_s465}));
wire [2:0] direct_out_b7000001_c0_s572_use_e0_exclude_c0_s572 = (direct_out_b7000001_c0_s563_use_e0_exclude_c0_s563 ? direct_out_b7000001_c0_s531_use_e0_exclude_c0_s531 : direct_out_b7000001_c0_s538_use_e0_exclude_c0_s538);
wire direct_out_b7000001_c0_s574_use_e0_exclude_c0_s574 = (!(|{{28{1'b0}}, direct_out_b7000001_c0_s447_use_e0_exclude_c0_s447}));
wire direct_out_b7000001_c0_s576_use_e0_exclude_c0_s576 = (!direct_out_b7000001_c0_s541_use_e0_exclude_c0_s541);
wire direct_out_b7000001_c0_s577_use_e0_exclude_c0_s577 = (direct_out_b7000001_c0_s571_use_e0_exclude_c0_s571 | direct_out_b7000001_c0_s565_use_e0_exclude_c0_s565);
wire [3:0] direct_out_b7000001_c0_s578_use_e0_exclude_c0_s578;
wire direct_out_b7000001_c0_s579_use_e0_exclude_c0_s579 = (direct_out_b7000001_c0_s173_use_e0_exclude_c0_s173 | direct_out_b7000001_c0_s88_use_e0_exclude_c0_s88);
wire direct_out_b7000001_c0_s580_use_e0_exclude_c0_s580 = (direct_out_b7000001_c0_s550_use_e0_exclude_c0_s550 | direct_out_b7000001_c0_s272_use_e0_exclude_c0_s272);
wire direct_out_b7000001_c0_s581_use_e0_exclude_c0_s581 = (direct_out_b7000001_c0_s576_use_e0_exclude_c0_s576 & direct_out_b7000001_c0_s505_use_e0_exclude_c0_s505);
wire direct_out_b7000001_c0_s582_use_e0_exclude_c0_s582 = (direct_out_b7000001_c0_s547_use_e0_exclude_c0_s547 & direct_out_b7000001_c0_s212_use_e0_exclude_c0_s212[0]);
wire direct_out_b7000001_c0_s584_use_e0_exclude_c0_s584 = (!direct_out_b7000001_c0_s539_use_e0_exclude_c0_s539);
wire direct_out_b7000001_c0_s585_use_e0_exclude_c0_s585 = (direct_out_b7000001_c0_s569_use_e0_exclude_c0_s569 ? direct_out_b7000001_c0_s584_use_e0_exclude_c0_s584 : direct_out_b7000001_c0_s577_use_e0_exclude_c0_s577);
wire [2:0] direct_out_b7000001_c0_s586_use_e0_exclude_c0_s586 = (direct_out_b7000001_c0_s145_use_e0_exclude_c0_s145 ? 3'd5 : 3'd0);
wire [3:0] direct_out_b7000001_c0_s587_use_e0_exclude_c0_s587 = (direct_out_b7000001_c0_s570_use_e0_exclude_c0_s570 ? {{1{1'b0}}, direct_out_b7000001_c0_s586_use_e0_exclude_c0_s586} : direct_out_b7000001_c0_s578_use_e0_exclude_c0_s578);
wire [3:0] direct_out_b7000001_c0_s588_use_e0_exclude_c0_s588 = (direct_out_b7000001_c0_s153_use_e0_exclude_c0_s153 ? 4'd10 : 4'd11);
wire [3:0] direct_out_b7000001_c0_s589_use_e0_exclude_c0_s589 = (direct_out_b7000001_c0_s517_use_e0_exclude_c0_s517 ? direct_out_b7000001_c0_s551_use_e0_exclude_c0_s551 : direct_out_b7000001_c0_s588_use_e0_exclude_c0_s588);
wire [3:0] direct_out_b7000001_c0_s590_use_e0_exclude_c0_s590 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 4'd10 : direct_out_b7000001_c0_s533_use_e0_exclude_c0_s533);
wire [31:0] direct_out_b7000001_c0_s591_use_e0_exclude_c0_s591 = (direct_out_b7000001_c0_s439_use_e0_exclude_c0_s439 + {{4{1'b0}}, direct_out_b7000001_c0_s463_use_e0_exclude_c0_s463});
wire [3:0] direct_out_b7000001_c0_s592_use_e0_exclude_c0_s592;
wire direct_out_b7000001_c0_s593_use_e0_exclude_c0_s593 = direct_out_b7000001_c0_s592_use_e0_exclude_c0_s592[0];
wire direct_out_b7000001_c0_s594_use_e0_exclude_c0_s594 = (direct_out_b7000001_c0_s566_use_e0_exclude_c0_s566 | direct_out_b7000001_c0_s81_use_e0_exclude_c0_s81);
wire direct_out_b7000001_c0_s595_use_e0_exclude_c0_s595;
wire direct_out_b7000001_c0_s596_use_e0_exclude_c0_s596;
wire [3:0] direct_out_b7000001_c0_s597_use_e0_exclude_c0_s597 = (direct_out_b7000001_c0_s563_use_e0_exclude_c0_s563 ? direct_out_b7000001_c0_s589_use_e0_exclude_c0_s589 : direct_out_b7000001_c0_s587_use_e0_exclude_c0_s587);
wire direct_out_b7000001_c0_s598_use_e0_exclude_c0_s598 = (!direct_out_b7000001_c0_s552_use_e0_exclude_c0_s552);
wire direct_out_b7000001_c0_s599_use_e0_exclude_c0_s599 = (direct_out_b7000001_c0_s328_use_e0_exclude_c0_s328 & direct_out_b7000001_c0_s341_use_e0_exclude_c0_s341);
wire direct_out_b7000001_c0_s603_use_e0_exclude_c0_s603 = (direct_out_b7000001_c0_s596_use_e0_exclude_c0_s596 & direct_out_b7000001_c0_s595_use_e0_exclude_c0_s595);
wire direct_out_b7000001_c0_s604_use_e0_exclude_c0_s604 = (direct_out_b7000001_c0_s25_use_e0_exclude_c0_s25 & direct_out_b7000001_c0_s60_use_e0_exclude_c0_s60);
wire direct_out_b7000001_c0_s605_use_e0_exclude_c0_s605 = (direct_out_b7000001_c0_s581_use_e0_exclude_c0_s581 | direct_out_b7000001_c0_s580_use_e0_exclude_c0_s580);
wire direct_out_b7000001_c0_s608_use_e0_exclude_c0_s608 = (direct_out_b7000001_c0_s562_use_e0_exclude_c0_s562 | direct_out_b7000001_c0_s552_use_e0_exclude_c0_s552);
wire [3:0] direct_out_b7000001_c0_s610_use_e0_exclude_c0_s610 = (direct_out_b7000001_c0_s78_use_e0_exclude_c0_s78 ? 4'd0 : 4'd11);
wire direct_out_b7000001_c0_s612_use_e0_exclude_c0_s612 = ($unsigned(direct_out_b7000001_c0_s412_use_e0_exclude_c0_s412) == $unsigned(32'd2));
wire direct_out_b7000001_c0_s613_use_e0_exclude_c0_s613 = (direct_out_b7000001_c0_s90_use_e0_exclude_c0_s90 ? direct_out_b7000001_c0_s612_use_e0_exclude_c0_s612 : direct_out_b7000001_c0_s603_use_e0_exclude_c0_s603);
wire [31:0] direct_out_b7000001_c0_s614_use_e0_exclude_c0_s614 = ({{31{1'b0}}, direct_out_b7000001_c0_s117_use_e0_exclude_c0_s117} ^ 32'd1);
wire direct_out_b7000001_c0_s624_use_e0_exclude_c0_s624 = (direct_out_b7000001_c0_s614_use_e0_exclude_c0_s614[0] & direct_out_b7000001_c0_s585_use_e0_exclude_c0_s585);
wire direct_out_b7000001_c0_s625_use_e0_exclude_c0_s625 = (direct_out_b7000001_c0_s594_use_e0_exclude_c0_s594 | direct_out_b7000001_c0_s454_use_e0_exclude_c0_s454);
wire direct_out_b7000001_c0_s626_use_e0_exclude_c0_s626 = (direct_out_b7000001_c0_s99_use_e0_exclude_c0_s99 | direct_out_b7000001_c0_s90_use_e0_exclude_c0_s90);
wire direct_out_b7000001_c0_s627_use_e0_exclude_c0_s627 = (direct_out_b7000001_c0_s118_use_e0_exclude_c0_s118 | direct_out_b7000001_c0_s117_use_e0_exclude_c0_s117);
wire direct_out_b7000001_c0_s628_use_e0_exclude_c0_s628 = (direct_out_b7000001_c0_s442_use_e0_exclude_c0_s442 & direct_out_b7000001_c0_s542_use_e0_exclude_c0_s542);
wire [31:0] direct_out_b7000001_c0_s629_use_e0_exclude_c0_s629 = ({{31{1'b0}}, direct_out_b7000001_c0_s579_use_e0_exclude_c0_s579} ^ 32'd1);
wire direct_out_b7000001_c0_s630_use_e0_exclude_c0_s630 = (!direct_out_b7000001_c0_s601_use_e0_exclude_c0_s601);
wire direct_out_b7000001_c0_s631_use_e0_exclude_c0_s631 = (direct_out_b7000001_c0_s604_use_e0_exclude_c0_s604 | direct_out_b7000001_c0_s511_use_e0_exclude_c0_s511);
wire direct_out_b7000001_c0_s634_use_e0_exclude_c0_s634 = (direct_out_b7000001_c0_s552_use_e0_exclude_c0_s552 | direct_out_b7000001_c0_s543_use_e0_exclude_c0_s543);
wire direct_out_b7000001_c0_s635_use_e0_exclude_c0_s635 = (direct_out_b7000001_c0_s600_use_e0_exclude_c0_s600 & direct_out_b7000001_c0_s630_use_e0_exclude_c0_s630);
wire [15:0] direct_out_b7000001_c0_s636_use_e0_exclude_c0_s636 = direct_out_b7000001_c0_s273_use_e0_exclude_c0_s273[15:0];
wire direct_out_b7000001_c0_s637_use_e0_exclude_c0_s637 = (!direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528);
wire [3:0] direct_out_b7000001_c0_s640_use_e0_exclude_c0_s640 = (direct_out_b7000001_c0_s564_use_e0_exclude_c0_s564 ? 4'd8 : 4'd10);
wire direct_out_b7000001_c0_s642_use_e0_exclude_c0_s642;
wire direct_out_b7000001_c0_s643_use_e0_exclude_c0_s643 = (!direct_out_b7000001_c0_s599_use_e0_exclude_c0_s599);
wire direct_out_b7000001_c0_s646_use_e0_exclude_c0_s646;
wire direct_out_b7000001_c0_s647_use_e0_exclude_c0_s647 = (direct_out_b7000001_c0_s626_use_e0_exclude_c0_s626 ? direct_out_b7000001_c0_s613_use_e0_exclude_c0_s613 : direct_out_b7000001_c0_s646_use_e0_exclude_c0_s646);
wire direct_out_b7000001_c0_s648_use_e0_exclude_c0_s648;
wire direct_out_b7000001_c0_s649_use_e0_exclude_c0_s649 = (direct_out_b7000001_c0_s627_use_e0_exclude_c0_s627 ? direct_out_b7000001_c0_s624_use_e0_exclude_c0_s624 : direct_out_b7000001_c0_s648_use_e0_exclude_c0_s648);
wire direct_out_b7000001_c0_s653_use_e0_exclude_c0_s653 = (direct_out_b7000001_c0_s552_use_e0_exclude_c0_s552 | direct_out_b7000001_c0_s642_use_e0_exclude_c0_s642);
wire direct_out_b7000001_c0_s654_use_e0_exclude_c0_s654 = (direct_out_b7000001_c0_s111_use_e0_exclude_c0_s111 | direct_out_b7000001_c0_s482_use_e0_exclude_c0_s482);
wire direct_out_b7000001_c0_s656_use_e0_exclude_c0_s656 = (direct_out_b7000001_c0_s552_use_e0_exclude_c0_s552 & direct_out_b7000001_c0_s599_use_e0_exclude_c0_s599);
wire direct_out_b7000001_c0_s657_use_e0_exclude_c0_s657 = (direct_out_b7000001_c0_s552_use_e0_exclude_c0_s552 & direct_out_b7000001_c0_s643_use_e0_exclude_c0_s643);
wire direct_out_b7000001_c0_s658_use_e0_exclude_c0_s658 = (!direct_out_b7000001_c0_s550_use_e0_exclude_c0_s550);
wire [27:0] direct_out_b7000001_c0_s659_use_e0_exclude_c0_s659;
wire [3:0] direct_out_b7000001_c0_s660_use_e0_exclude_c0_s660 = direct_out_b7000001_c0_s659_use_e0_exclude_c0_s659[3:0];
wire [19:0] direct_out_b7000001_c0_s661_use_e0_exclude_c0_s661 = (initial_r4111_read[19:0] & 20'd1048560);
wire [19:0] direct_out_b7000001_c0_s662_use_e0_exclude_c0_s662 = ({{16{1'b0}}, direct_out_b7000001_c0_s660_use_e0_exclude_c0_s660} | direct_out_b7000001_c0_s661_use_e0_exclude_c0_s661);
wire [31:0] direct_out_b7000001_c0_s663_use_e0_exclude_c0_s663;
wire [23:0] direct_out_b7000001_c0_s664_use_e0_exclude_c0_s664 = (direct_out_b7000001_c0_s663_use_e0_exclude_c0_s663[23:0] & 24'd16711680);
wire [23:0] direct_out_b7000001_c0_s665_use_e0_exclude_c0_s665 = ({{8{1'b0}}, direct_out_b7000001_c0_s636_use_e0_exclude_c0_s636} | direct_out_b7000001_c0_s664_use_e0_exclude_c0_s664);
wire direct_out_b7000001_c0_s667_use_e0_exclude_c0_s667;
wire direct_out_b7000001_c0_s668_use_e0_exclude_c0_s668 = (direct_out_b7000001_c0_s601_use_e0_exclude_c0_s601 & direct_out_b7000001_c0_s667_use_e0_exclude_c0_s667);
wire direct_out_b7000001_c0_s669_use_e0_exclude_c0_s669 = (direct_out_b7000001_c0_s543_use_e0_exclude_c0_s543 & direct_out_b7000001_c0_s89_use_e0_exclude_c0_s89);
wire direct_out_b7000001_c0_s670_use_e0_exclude_c0_s670 = (!direct_out_b7000001_c0_s512_use_e0_exclude_c0_s512);
wire [1:0] direct_out_b7000001_c0_s673_use_e0_exclude_c0_s673 = (direct_out_b7000001_c0_s194_use_e0_exclude_c0_s194 ? 2'd2 : 2'd1);
wire [10:0] direct_out_b7000001_c0_s674_use_e0_exclude_c0_s674 = ({{1{1'b0}}, direct_out_b7000001_c0_s497_use_e0_exclude_c0_s497} + 11'd2047);
wire [1:0] direct_out_b7000001_c0_s675_use_e0_exclude_c0_s675 = ({{1{1'b0}}, direct_out_b7000001_c0_s593_use_e0_exclude_c0_s593} + 2'd1);
wire [31:0] direct_out_b7000001_c0_s678_use_e0_exclude_c0_s678 = ({{31{1'b0}}, direct_out_b7000001_c0_s543_use_e0_exclude_c0_s543} ^ 32'd1);
wire direct_out_b7000001_c0_s679_use_e0_exclude_c0_s679 = (direct_out_b7000001_c0_s567_use_e0_exclude_c0_s567 & direct_out_b7000001_c0_s644_use_e0_exclude_c0_s644);
wire [1:0] direct_out_b7000001_c0_s680_use_e0_exclude_c0_s680 = (direct_out_b7000001_c0_s113_use_e0_exclude_c0_s113 ? direct_out_b7000001_c0_s673_use_e0_exclude_c0_s673 : 2'd0);
wire [31:0] direct_out_b7000001_c0_s688_use_e0_exclude_c0_s688;
wire [23:0] direct_out_b7000001_c0_s689_use_e0_exclude_c0_s689;
wire [31:0] direct_out_b7000001_c0_s690_use_e0_exclude_c0_s690;
wire [31:0] direct_out_b7000001_c0_s691_use_e0_exclude_c0_s691;
wire [2:0] direct_out_b7000001_c0_s692_use_e0_exclude_c0_s692 = (direct_out_b7000001_c0_s668_use_e0_exclude_c0_s668 ? 3'd4 : 3'd0);
wire [31:0] direct_out_b7000001_c0_s693_use_e0_exclude_c0_s693 = {{29{1'b0}}, direct_out_b7000001_c0_s692_use_e0_exclude_c0_s692};
wire [31:0] direct_out_b7000001_c0_s694_use_e0_exclude_c0_s694 = {{8{1'b0}}, direct_out_b7000001_c0_s689_use_e0_exclude_c0_s689};
wire [4:0] direct_out_b7000001_c0_s705_use_e0_exclude_c0_s705;
wire [4:0] store_b1_c0_s706_payload_use_e0 = {{{27{1'b0}}, direct_out_b7000001_c0_s705_use_e0_exclude_c0_s705}};
wire [4:0] direct_out_b7000001_c0_s708_use_e0_exclude_c0_s708;
wire [4:0] store_b1_c0_s709_payload_use_e0 = {{{27{1'b0}}, direct_out_b7000001_c0_s708_use_e0_exclude_c0_s708}};
wire [4:0] direct_out_b7000001_c0_s711_use_e0_exclude_c0_s711;
wire [4:0] store_b1_c0_s712_payload_use_e0 = {{{27{1'b0}}, direct_out_b7000001_c0_s711_use_e0_exclude_c0_s711}};
wire [4:0] direct_out_b7000001_c0_s713_use_e0_exclude_c0_s713;
wire [8:0] direct_out_b7000001_c0_s715_use_e0_exclude_c0_s715 = ({{4{1'b0}}, direct_out_b7000001_c0_s713_use_e0_exclude_c0_s713} + direct_out_b7000001_c0_s508_use_e0_exclude_c0_s508);
wire [19:0] direct_out_b7000001_c0_s717_use_e0_exclude_c0_s717;
wire [31:0] direct_out_b7000001_c0_s718_use_e0_exclude_c0_s718 = {{12{1'b0}}, direct_out_b7000001_c0_s717_use_e0_exclude_c0_s717};
wire [27:0] direct_out_b7000001_c0_s721_use_e0_exclude_c0_s721 = (initial_r4111_read >> 4);
wire [15:0] direct_out_b7000001_c0_s722_use_e0_exclude_c0_s722 = direct_out_b7000001_c0_s721_use_e0_exclude_c0_s721[15:0];
wire [31:0] direct_out_b7000001_c0_s723_use_e0_exclude_c0_s723;
wire [31:0] direct_out_b7000001_c0_s724_use_e0_exclude_c0_s724;
wire [24:0] direct_out_b7000001_c0_s725_use_e0_exclude_c0_s725 = (direct_out_b7000001_c0_s724_use_e0_exclude_c0_s724[24:0] & 25'd33488896);
wire [24:0] direct_out_b7000001_c0_s726_use_e0_exclude_c0_s726 = (direct_out_b7000001_c0_s725_use_e0_exclude_c0_s725 | {{9{1'b0}}, direct_out_b7000001_c0_s722_use_e0_exclude_c0_s722});
wire [31:0] direct_out_b7000001_c0_s727_use_e0_exclude_c0_s727 = {{7{1'b0}}, direct_out_b7000001_c0_s726_use_e0_exclude_c0_s726};
wire [31:0] direct_out_b7000001_c0_s729_use_e0_exclude_c0_s729 = (direct_out_b7000001_c0_s688_use_e0_exclude_c0_s688 | {{15{1'b0}}, direct_out_b7000001_c0_s321_use_e0_exclude_c0_s321});
wire [16:0] direct_out_b7000001_c1_s15_use_e1_exclude_c1_s15;
wire direct_out_b7000001_c1_s16_use_e1_exclude_c1_s16;
wire direct_out_b7000001_c1_s17_use_e1_exclude_c1_s17 = (direct_out_b7000001_c1_s11_use_e1_exclude_c1_s11 | direct_out_b7000001_c1_s16_use_e1_exclude_c1_s16);
wire direct_out_b7000001_c1_s18_use_e1_exclude_c1_s18;
wire direct_out_b7000001_c1_s19_use_e1_exclude_c1_s19 = ($unsigned({{15{1'b0}}, direct_out_b7000001_c1_s15_use_e1_exclude_c1_s15}) == $unsigned(32'd71680));
wire [16:0] direct_out_b7000001_c1_s21_use_e1_exclude_c1_s21 = (direct_out_b7000001_c1_s19_use_e1_exclude_c1_s19 ? 17'd0 : direct_out_b7000001_c1_s15_use_e1_exclude_c1_s15);
wire [31:0] direct_out_b7000001_c1_s22_use_e1_exclude_c1_s22 = ({{31{1'b0}}, direct_out_b7000001_c1_s18_use_e1_exclude_c1_s18} ^ 32'd1);
wire [31:0] direct_out_b7000001_c1_s34_use_e1_exclude_c1_s34 = ({{31{1'b0}}, direct_out_b7000001_c1_s16_use_e1_exclude_c1_s16} ^ 32'd1);
wire direct_out_b7000001_c1_s62_use_e1_exclude_c1_s62;
wire direct_out_b7000001_c1_s67_use_e1_exclude_c1_s67 = (!direct_out_b7000001_c1_s62_use_e1_exclude_c1_s62);
wire [255:0] direct_out_b7000001_c2_s0_use_e2_exclude_c2_s0;
wire [31:0] memory_piece_b1_s0_c2_r3_use_e2_exclude_c2_s1 = (direct_out_b7000001_c2_s0_use_e2_exclude_c2_s0 >> 96);
wire [14:0] direct_out_b7000001_c2_s1_use_e2_exclude_c2_s1 = memory_piece_b1_s0_c2_r3_use_e2_exclude_c2_s1[14:0];
wire [31:0] direct_out_b7000001_c2_s3_use_e2_exclude_c2_s3;
wire direct_out_b7000001_c2_s4_use_e2_exclude_c2_s4;
wire [16:0] direct_out_b7000001_c2_s5_use_e2_exclude_c2_s5 = (direct_out_b7000001_c2_s4_use_e2_exclude_c2_s4 ? 17'd71680 : 17'd0);
wire [31:0] direct_out_b7000001_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b7000001_c2_s3_use_e2_exclude_c2_s3 + {{15{1'b0}}, direct_out_b7000001_c2_s5_use_e2_exclude_c2_s5});
wire direct_out_b7000001_c2_s7_use_e2_exclude_c2_s7 = ($unsigned(32'd35840) < $unsigned(direct_out_b7000001_c2_s6_use_e2_exclude_c2_s6));
wire [31:0] memory_piece_b1_s0_c2_r4_use_e2_exclude_c2_s9 = (direct_out_b7000001_c2_s0_use_e2_exclude_c2_s0 >> 128);
wire [31:0] memory_piece_b1_s0_c2_r3_use_e2_exclude_c2_s10 = (direct_out_b7000001_c2_s0_use_e2_exclude_c2_s0 >> 96);
wire [31:0] memory_piece_b1_s0_c2_r2_use_e2_exclude_c2_s11 = (direct_out_b7000001_c2_s0_use_e2_exclude_c2_s0 >> 64);
wire direct_out_b7000001_c2_s15_use_e2_exclude_c2_s15;
wire direct_out_b7000001_c2_s16_use_e2_exclude_c2_s16;
wire direct_out_b7000001_c2_s17_use_e2_exclude_c2_s17;
wire direct_out_b7000001_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b7000001_c2_s16_use_e2_exclude_c2_s16 | direct_out_b7000001_c2_s15_use_e2_exclude_c2_s15);
wire direct_out_b7000001_c2_s19_use_e2_exclude_c2_s19;
wire direct_out_b7000001_c2_s20_use_e2_exclude_c2_s20 = (direct_out_b7000001_c2_s18_use_e2_exclude_c2_s18 | direct_out_b7000001_c2_s17_use_e2_exclude_c2_s17);
wire direct_out_b7000001_c2_s21_use_e2_exclude_c2_s21;
wire direct_out_b7000001_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b7000001_c2_s20_use_e2_exclude_c2_s20 | direct_out_b7000001_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b7000001_c2_s23_use_e2_exclude_c2_s23 = (direct_out_b7000001_c2_s22_use_e2_exclude_c2_s22 | direct_out_b7000001_c2_s21_use_e2_exclude_c2_s21);
wire direct_out_b7000001_c2_s24_use_e2_exclude_c2_s24 = (!direct_out_b7000001_c2_s23_use_e2_exclude_c2_s23);
wire direct_out_b7000001_c2_s25_use_e2_exclude_c2_s25;
wire direct_out_b7000001_c2_s26_use_e2_exclude_c2_s26;
wire direct_out_b7000001_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b7000001_c2_s26_use_e2_exclude_c2_s26 & direct_out_b7000001_c2_s25_use_e2_exclude_c2_s25);
wire direct_out_b7000001_c2_s30_use_e2_exclude_c2_s30;
wire direct_out_b7000001_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b7000001_c2_s30_use_e2_exclude_c2_s30 & direct_out_b7000001_c2_s27_use_e2_exclude_c2_s27);
wire direct_out_b7000001_c2_s33_use_e2_exclude_c2_s33;
wire [31:0] direct_out_b7000001_c2_s34_use_e2_exclude_c2_s34;
wire [31:0] direct_out_b7000001_c2_s35_use_e2_exclude_c2_s35 = ({{3{(($signed(direct_out_b7000001_c2_s34_use_e2_exclude_c2_s34[28:0]) < 29'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c2_s34_use_e2_exclude_c2_s34[28:0]} << 3);
wire [31:0] direct_out_b7000001_c2_s37_use_e2_exclude_c2_s37;
wire [31:0] direct_out_b7000001_c2_s41_use_e2_exclude_c2_s41;
wire direct_out_b7000001_c2_s42_use_e2_exclude_c2_s42 = ($signed(direct_out_b7000001_c2_s41_use_e2_exclude_c2_s41) < $signed(32'd0));
wire [31:0] direct_out_b7000001_c2_s47_use_e2_exclude_c2_s47;
wire [31:0] direct_out_b7000001_c2_s48_use_e2_exclude_c2_s48 = (direct_out_b7000001_c2_s34_use_e2_exclude_c2_s34 + direct_out_b7000001_c2_s35_use_e2_exclude_c2_s35);
wire [31:0] direct_out_b7000001_c2_s49_use_e2_exclude_c2_s49;
wire [31:0] direct_out_b7000001_c2_s50_use_e2_exclude_c2_s50 = (direct_out_b7000001_c2_s37_use_e2_exclude_c2_s37 + 32'd3980394496);
wire [31:0] direct_out_b7000001_c2_s52_use_e2_exclude_c2_s52 = (direct_out_b7000001_c2_s47_use_e2_exclude_c2_s47 + direct_out_b7000001_c2_s48_use_e2_exclude_c2_s48);
wire direct_out_b7000001_c2_s55_use_e2_exclude_c2_s55 = ($unsigned(direct_out_b7000001_c2_s49_use_e2_exclude_c2_s49) < $unsigned(32'd2));
wire direct_out_b7000001_c2_s58_use_e2_exclude_c2_s58;
wire direct_out_b7000001_c2_s59_use_e2_exclude_c2_s59;
wire direct_out_b7000001_c2_s60_use_e2_exclude_c2_s60 = (direct_out_b7000001_c2_s59_use_e2_exclude_c2_s59 & direct_out_b7000001_c2_s58_use_e2_exclude_c2_s58);
wire direct_out_b7000001_c2_s61_use_e2_exclude_c2_s61;
wire direct_out_b7000001_c2_s62_use_e2_exclude_c2_s62 = (direct_out_b7000001_c2_s55_use_e2_exclude_c2_s55 & direct_out_b7000001_c2_s25_use_e2_exclude_c2_s25);
wire direct_out_b7000001_c2_s63_use_e2_exclude_c2_s63;
wire direct_out_b7000001_c2_s64_use_e2_exclude_c2_s64 = (!direct_out_b7000001_c2_s61_use_e2_exclude_c2_s61);
wire direct_out_b7000001_c2_s65_use_e2_exclude_c2_s65 = (direct_out_b7000001_c2_s63_use_e2_exclude_c2_s63 | direct_out_b7000001_c2_s60_use_e2_exclude_c2_s60);
wire direct_out_b7000001_c2_s66_use_e2_exclude_c2_s66 = (direct_out_b7000001_c2_s64_use_e2_exclude_c2_s64 & direct_out_b7000001_c2_s33_use_e2_exclude_c2_s33);
wire [31:0] direct_out_b7000001_c2_s67_use_e2_exclude_c2_s67 = (direct_out_b7000001_c2_s52_use_e2_exclude_c2_s52 + 32'd68);
wire direct_out_b7000001_c2_s68_use_e2_exclude_c2_s68;
wire direct_out_b7000001_c2_s69_use_e2_exclude_c2_s69 = (direct_out_b7000001_c2_s61_use_e2_exclude_c2_s61 & direct_out_b7000001_c2_s33_use_e2_exclude_c2_s33);
wire direct_out_b7000001_c2_s70_use_e2_exclude_c2_s70 = (direct_out_b7000001_c2_s68_use_e2_exclude_c2_s68 & direct_out_b7000001_c2_s65_use_e2_exclude_c2_s65);
wire direct_out_b7000001_c2_s71_use_e2_exclude_c2_s71 = (direct_out_b7000001_c2_s69_use_e2_exclude_c2_s69 | direct_out_b7000001_c2_s66_use_e2_exclude_c2_s66);
wire direct_out_b7000001_c2_s72_use_e2_exclude_c2_s72 = ($unsigned(direct_out_b7000001_c2_s50_use_e2_exclude_c2_s50) < $unsigned(32'd3665821697));
wire direct_out_b7000001_c2_s73_use_e2_exclude_c2_s73;
wire direct_out_b7000001_c2_s74_use_e2_exclude_c2_s74 = ($signed(32'd4294967295) < $signed(direct_out_b7000001_c2_s67_use_e2_exclude_c2_s67));
wire direct_out_b7000001_c2_s75_use_e2_exclude_c2_s75 = (direct_out_b7000001_c2_s73_use_e2_exclude_c2_s73 | direct_out_b7000001_c2_s70_use_e2_exclude_c2_s70);
wire direct_out_b7000001_c2_s76_use_e2_exclude_c2_s76;
wire direct_out_b7000001_c2_s77_use_e2_exclude_c2_s77 = ($signed(32'd4294967295) < $signed(direct_out_b7000001_c2_s41_use_e2_exclude_c2_s41));
wire direct_out_b7000001_c2_s78_use_e2_exclude_c2_s78;
wire direct_out_b7000001_c2_s79_use_e2_exclude_c2_s79;
wire direct_out_b7000001_c2_s83_use_e2_exclude_c2_s83;
wire direct_out_b7000001_c2_s84_use_e2_exclude_c2_s84;
wire direct_out_b7000001_c2_s85_use_e2_exclude_c2_s85 = (!direct_out_b7000001_c2_s83_use_e2_exclude_c2_s83);
wire direct_out_b7000001_c2_s86_use_e2_exclude_c2_s86 = (direct_out_b7000001_c2_s78_use_e2_exclude_c2_s78 & direct_out_b7000001_c2_s75_use_e2_exclude_c2_s75);
wire direct_out_b7000001_c2_s87_use_e2_exclude_c2_s87 = (direct_out_b7000001_c2_s79_use_e2_exclude_c2_s79 & direct_out_b7000001_c2_s76_use_e2_exclude_c2_s76);
wire [7:0] direct_out_b7000001_c2_s88_use_e2_exclude_c2_s88;
wire [31:0] direct_out_b7000001_c2_s89_use_e2_exclude_c2_s89 = ({{24{(($signed(direct_out_b7000001_c2_s88_use_e2_exclude_c2_s88) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c2_s88_use_e2_exclude_c2_s88} << 24);
wire [7:0] direct_out_b7000001_c2_s90_use_e2_exclude_c2_s90 = $unsigned($signed(direct_out_b7000001_c2_s89_use_e2_exclude_c2_s89) >>> 24);
wire direct_out_b7000001_c2_s91_use_e2_exclude_c2_s91 = ($signed({{24{(($signed(direct_out_b7000001_c2_s90_use_e2_exclude_c2_s90) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c2_s90_use_e2_exclude_c2_s90}) < $signed(32'd0));
wire direct_out_b7000001_c2_s92_use_e2_exclude_c2_s92 = (direct_out_b7000001_c2_s59_use_e2_exclude_c2_s59 & direct_out_b7000001_c2_s68_use_e2_exclude_c2_s68);
wire direct_out_b7000001_c2_s93_use_e2_exclude_c2_s93;
wire direct_out_b7000001_c2_s94_use_e2_exclude_c2_s94 = (direct_out_b7000001_c2_s84_use_e2_exclude_c2_s84 | direct_out_b7000001_c2_s93_use_e2_exclude_c2_s93);
wire direct_out_b7000001_c2_s95_use_e2_exclude_c2_s95;
wire direct_out_b7000001_c2_s96_use_e2_exclude_c2_s96;
wire direct_out_b7000001_c2_s97_use_e2_exclude_c2_s97 = (direct_out_b7000001_c2_s92_use_e2_exclude_c2_s92 & direct_out_b7000001_c2_s87_use_e2_exclude_c2_s87);
wire direct_out_b7000001_c2_s98_use_e2_exclude_c2_s98 = (direct_out_b7000001_c2_s96_use_e2_exclude_c2_s96 & direct_out_b7000001_c2_s95_use_e2_exclude_c2_s95);
wire direct_out_b7000001_c2_s100_use_e2_exclude_c2_s100 = (direct_out_b7000001_c2_s91_use_e2_exclude_c2_s91 | direct_out_b7000001_c2_s86_use_e2_exclude_c2_s86);
wire direct_out_b7000001_c2_s101_use_e2_exclude_c2_s101;
wire direct_out_b7000001_c2_s102_use_e2_exclude_c2_s102 = ($unsigned(32'd1) < $unsigned(direct_out_b7000001_c2_s49_use_e2_exclude_c2_s49));
wire [3:0] direct_out_b7000001_c2_s103_use_e2_exclude_c2_s103 = (direct_out_b7000001_c2_s95_use_e2_exclude_c2_s95 ? 4'd10 : 4'd9);
wire direct_out_b7000001_c2_s105_use_e2_exclude_c2_s105;
wire direct_out_b7000001_c2_s106_use_e2_exclude_c2_s106 = (direct_out_b7000001_c2_s98_use_e2_exclude_c2_s98 | direct_out_b7000001_c2_s97_use_e2_exclude_c2_s97);
wire [3:0] direct_out_b7000001_c2_s107_use_e2_exclude_c2_s107 = (direct_out_b7000001_c2_s101_use_e2_exclude_c2_s101 ? 4'd10 : 4'd9);
wire direct_out_b7000001_c2_s108_use_e2_exclude_c2_s108 = (direct_out_b7000001_c2_s102_use_e2_exclude_c2_s102 & direct_out_b7000001_c2_s25_use_e2_exclude_c2_s25);
wire [3:0] direct_out_b7000001_c2_s109_use_e2_exclude_c2_s109 = (direct_out_b7000001_c2_s96_use_e2_exclude_c2_s96 ? direct_out_b7000001_c2_s103_use_e2_exclude_c2_s103 : 4'd8);
wire direct_out_b7000001_c2_s110_use_e2_exclude_c2_s110;
wire [3:0] direct_out_b7000001_c2_s111_use_e2_exclude_c2_s111 = (direct_out_b7000001_c2_s105_use_e2_exclude_c2_s105 ? 4'd8 : direct_out_b7000001_c2_s107_use_e2_exclude_c2_s107);
wire direct_out_b7000001_c2_s112_use_e2_exclude_c2_s112;
wire direct_out_b7000001_c2_s113_use_e2_exclude_c2_s113 = (direct_out_b7000001_c2_s112_use_e2_exclude_c2_s112 | direct_out_b7000001_c2_s110_use_e2_exclude_c2_s110);
wire direct_out_b7000001_c2_s115_use_e2_exclude_c2_s115 = (!direct_out_b7000001_c2_s100_use_e2_exclude_c2_s100);
wire direct_out_b7000001_c2_s116_use_e2_exclude_c2_s116;
wire direct_out_b7000001_c2_s119_use_e2_exclude_c2_s119;
wire direct_out_b7000001_c2_s120_use_e2_exclude_c2_s120 = (!direct_out_b7000001_c2_s106_use_e2_exclude_c2_s106);
wire direct_out_b7000001_c2_s121_use_e2_exclude_c2_s121 = (!direct_out_b7000001_c2_s116_use_e2_exclude_c2_s116);
wire direct_out_b7000001_c2_s127_use_e2_exclude_c2_s127 = (direct_out_b7000001_c2_s119_use_e2_exclude_c2_s119 | direct_out_b7000001_c2_s116_use_e2_exclude_c2_s116);
wire [255:0] direct_out_b7000001_c3_s0_use_e3_exclude_c3_s0;
wire [31:0] memory_piece_b1_s0_c3_r5_use_e3_exclude_c3_s1 = (direct_out_b7000001_c3_s0_use_e3_exclude_c3_s0 >> 160);
wire [31:0] memory_piece_b1_s0_c3_r6_use_e3_exclude_c3_s2 = (direct_out_b7000001_c3_s0_use_e3_exclude_c3_s0 >> 192);
wire [31:0] memory_piece_b1_s0_c3_r7_use_e3_exclude_c3_s3 = (direct_out_b7000001_c3_s0_use_e3_exclude_c3_s0 >> 224);
wire direct_out_b7000001_c3_s4_use_e3_exclude_c3_s4;
wire direct_out_b7000001_c3_s5_use_e3_exclude_c3_s5;
wire direct_out_b7000001_c3_s7_use_e3_exclude_c3_s7 = (direct_out_b7000001_c3_s5_use_e3_exclude_c3_s5 | direct_out_b7000001_c3_s4_use_e3_exclude_c3_s4);
wire direct_out_b7000001_c3_s8_use_e3_exclude_c3_s8 = (!direct_out_b7000001_c3_s7_use_e3_exclude_c3_s7);
wire direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9;
wire [31:0] direct_out_b7000001_c3_s10_use_e3_exclude_c3_s10;
wire direct_out_b7000001_c3_s13_use_e3_exclude_c3_s13;
wire direct_out_b7000001_c3_s15_use_e3_exclude_c3_s15;
wire direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 = (direct_out_b7000001_c3_s15_use_e3_exclude_c3_s15 | direct_out_b7000001_c3_s13_use_e3_exclude_c3_s13);
wire [31:0] direct_out_b7000001_c3_s17_use_e3_exclude_c3_s17;
wire [31:0] direct_out_b7000001_c3_s19_use_e3_exclude_c3_s19;
wire direct_out_b7000001_c3_s20_use_e3_exclude_c3_s20;
wire [31:0] direct_out_b7000001_c3_s22_use_e3_exclude_c3_s22 = (direct_out_b7000001_c3_s20_use_e3_exclude_c3_s20 ? direct_out_b7000001_c3_s17_use_e3_exclude_c3_s17 : direct_out_b7000001_c3_s19_use_e3_exclude_c3_s19);
wire [29:0] direct_out_b7000001_c3_s23_use_e3_exclude_c3_s23 = (direct_out_b7000001_c3_s10_use_e3_exclude_c3_s10 >> 2);
wire [1:0] direct_out_b7000001_c3_s24_use_e3_exclude_c3_s24 = direct_out_b7000001_c3_s10_use_e3_exclude_c3_s10[1:0];
wire direct_out_b7000001_c3_s25_use_e3_exclude_c3_s25 = (!(|{{30{1'b0}}, direct_out_b7000001_c3_s24_use_e3_exclude_c3_s24}));
wire direct_out_b7000001_c3_s26_use_e3_exclude_c3_s26;
wire direct_out_b7000001_c3_s27_use_e3_exclude_c3_s27 = (direct_out_b7000001_c3_s26_use_e3_exclude_c3_s26 | direct_out_b7000001_c3_s25_use_e3_exclude_c3_s25);
wire direct_out_b7000001_c3_s28_use_e3_exclude_c3_s28 = (!direct_out_b7000001_c3_s27_use_e3_exclude_c3_s27);
wire direct_out_b7000001_c3_s34_use_e3_exclude_c3_s34;
wire [31:0] direct_out_b7000001_c3_s37_use_e3_exclude_c3_s37;
wire direct_out_b7000001_c3_s38_use_e3_exclude_c3_s38;
wire [16:0] direct_out_b7000001_c3_s39_use_e3_exclude_c3_s39 = (direct_out_b7000001_c3_s38_use_e3_exclude_c3_s38 ? 17'd71680 : 17'd0);
wire [31:0] direct_out_b7000001_c3_s40_use_e3_exclude_c3_s40 = (direct_out_b7000001_c3_s37_use_e3_exclude_c3_s37 + {{15{1'b0}}, direct_out_b7000001_c3_s39_use_e3_exclude_c3_s39});
wire [31:0] direct_out_b7000001_c3_s41_use_e3_exclude_c3_s41;
wire [31:0] direct_out_b7000001_c3_s42_use_e3_exclude_c3_s42;
wire direct_out_b7000001_c3_s43_use_e3_exclude_c3_s43;
wire direct_out_b7000001_c3_s44_use_e3_exclude_c3_s44;
wire direct_out_b7000001_c3_s45_use_e3_exclude_c3_s45;
wire [31:0] direct_out_b7000001_c3_s46_use_e3_exclude_c3_s46 = (direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 ? direct_out_b7000001_c3_s41_use_e3_exclude_c3_s41 : direct_out_b7000001_c3_s42_use_e3_exclude_c3_s42);
wire direct_out_b7000001_c3_s47_use_e3_exclude_c3_s47 = (direct_out_b7000001_c3_s44_use_e3_exclude_c3_s44 & direct_out_b7000001_c3_s43_use_e3_exclude_c3_s43);
wire direct_out_b7000001_c3_s48_use_e3_exclude_c3_s48 = (direct_out_b7000001_c3_s45_use_e3_exclude_c3_s45 & direct_out_b7000001_c3_s44_use_e3_exclude_c3_s44);
wire direct_out_b7000001_c3_s49_use_e3_exclude_c3_s49;
wire direct_out_b7000001_c3_s50_use_e3_exclude_c3_s50 = (direct_out_b7000001_c3_s48_use_e3_exclude_c3_s48 | direct_out_b7000001_c3_s49_use_e3_exclude_c3_s49);
wire [2:0] direct_out_b7000001_c3_s51_use_e3_exclude_c3_s51 = (direct_out_b7000001_c3_s49_use_e3_exclude_c3_s49 ? 3'd1 : 3'd4);
wire direct_out_b7000001_c3_s52_use_e3_exclude_c3_s52 = (!direct_out_b7000001_c3_s34_use_e3_exclude_c3_s34);
wire [2:0] direct_out_b7000001_c3_s53_use_e3_exclude_c3_s53;
wire direct_out_b7000001_c3_s54_use_e3_exclude_c3_s54;
wire direct_out_b7000001_c3_s55_use_e3_exclude_c3_s55 = (direct_out_b7000001_c3_s54_use_e3_exclude_c3_s54 | direct_out_b7000001_c3_s50_use_e3_exclude_c3_s50);
wire direct_out_b7000001_c3_s58_use_e3_exclude_c3_s58;
wire [2:0] direct_out_b7000001_c3_s59_use_e3_exclude_c3_s59 = (direct_out_b7000001_c3_s55_use_e3_exclude_c3_s55 ? direct_out_b7000001_c3_s51_use_e3_exclude_c3_s51 : direct_out_b7000001_c3_s53_use_e3_exclude_c3_s53);
wire direct_out_b7000001_c3_s60_use_e3_exclude_c3_s60;
wire direct_out_b7000001_c3_s61_use_e3_exclude_c3_s61 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 | direct_out_b7000001_c3_s15_use_e3_exclude_c3_s15);
wire direct_out_b7000001_c3_s62_use_e3_exclude_c3_s62;
wire direct_out_b7000001_c3_s63_use_e3_exclude_c3_s63;
wire direct_out_b7000001_c3_s64_use_e3_exclude_c3_s64;
wire direct_out_b7000001_c3_s65_use_e3_exclude_c3_s65 = (direct_out_b7000001_c3_s63_use_e3_exclude_c3_s63 ? direct_out_b7000001_c3_s62_use_e3_exclude_c3_s62 : direct_out_b7000001_c3_s64_use_e3_exclude_c3_s64);
wire direct_out_b7000001_c3_s67_use_e3_exclude_c3_s67 = (direct_out_b7000001_c3_s58_use_e3_exclude_c3_s58 | direct_out_b7000001_c3_s60_use_e3_exclude_c3_s60);
wire [31:0] direct_out_b7000001_c3_s68_use_e3_exclude_c3_s68 = (direct_out_b7000001_c3_s46_use_e3_exclude_c3_s46 + 32'd1);
wire direct_out_b7000001_c3_s70_use_e3_exclude_c3_s70;
wire [1:0] direct_out_b7000001_c3_s72_use_e3_exclude_c3_s72 = (direct_out_b7000001_c3_s70_use_e3_exclude_c3_s70 ? 2'd0 : 2'd2);
wire direct_out_b7000001_c3_s73_use_e3_exclude_c3_s73 = (!direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9);
wire direct_out_b7000001_c3_s77_use_e3_exclude_c3_s77 = (!direct_out_b7000001_c3_s54_use_e3_exclude_c3_s54);
wire direct_out_b7000001_c3_s90_use_e3_exclude_c3_s90;
wire direct_out_b7000001_c3_s94_use_e3_exclude_c3_s94;
wire direct_out_b7000001_c3_s95_use_e3_exclude_c3_s95;
wire [2:0] direct_out_b7000001_c3_s109_use_e3_exclude_c3_s109 = (direct_out_b7000001_c3_s94_use_e3_exclude_c3_s94 ? 3'd6 : 3'd5);
wire [31:0] store_b1_c3_s110_payload_use_e3 = {{{29{1'b0}}, direct_out_b7000001_c3_s109_use_e3_exclude_c3_s109}};
wire direct_out_b7000001_c3_s125_use_e3_exclude_c3_s125 = (direct_out_b7000001_c3_s20_use_e3_exclude_c3_s20 ? direct_out_b7000001_c3_s90_use_e3_exclude_c3_s90 : direct_out_b7000001_c3_s95_use_e3_exclude_c3_s95);
wire [31:0] direct_out_b7000001_c4_s0_use_e4_exclude_c4_s0;
wire [29:0] direct_out_b7000001_c4_s1_use_e4_exclude_c4_s1 = (direct_out_b7000001_c4_s0_use_e4_exclude_c4_s0 >> 2);
wire [1:0] direct_out_b7000001_c4_s2_use_e4_exclude_c4_s2 = direct_out_b7000001_c4_s0_use_e4_exclude_c4_s0[1:0];
wire direct_out_b7000001_c4_s3_use_e4_exclude_c4_s3;
wire direct_out_b7000001_c4_s4_use_e4_exclude_c4_s4 = ($unsigned({{30{1'b0}}, direct_out_b7000001_c4_s2_use_e4_exclude_c4_s2}) == $unsigned(32'd3));
wire direct_out_b7000001_c4_s5_use_e4_exclude_c4_s5 = (direct_out_b7000001_c4_s3_use_e4_exclude_c4_s3 & direct_out_b7000001_c4_s4_use_e4_exclude_c4_s4);
wire [255:0] direct_out_b7000001_c4_s7_use_e4_exclude_c4_s7;
wire [31:0] memory_piece_b1_s7_c4_r2_use_e4_exclude_c4_s8 = (direct_out_b7000001_c4_s7_use_e4_exclude_c4_s7 >> 64);
wire [21:0] direct_out_b7000001_c4_s8_use_e4_exclude_c4_s8 = (memory_piece_b1_s7_c4_r2_use_e4_exclude_c4_s8 >> 10);
wire [30:0] direct_out_b7000001_c4_s9_use_e4_exclude_c4_s9 = (direct_out_b7000001_c4_s0_use_e4_exclude_c4_s0 >> 1);
wire direct_out_b7000001_c4_s10_use_e4_exclude_c4_s10 = direct_out_b7000001_c4_s9_use_e4_exclude_c4_s9[0];
wire direct_out_b7000001_c4_s11_use_e4_exclude_c4_s11 = (direct_out_b7000001_c4_s3_use_e4_exclude_c4_s3 & direct_out_b7000001_c4_s10_use_e4_exclude_c4_s10);
wire [255:0] direct_out_b7000001_c4_s13_use_e4_exclude_c4_s13;
wire [31:0] memory_piece_b1_s13_c4_r2_use_e4_exclude_c4_s14 = (direct_out_b7000001_c4_s13_use_e4_exclude_c4_s13 >> 64);
wire [21:0] direct_out_b7000001_c4_s14_use_e4_exclude_c4_s14 = (memory_piece_b1_s13_c4_r2_use_e4_exclude_c4_s14 >> 10);
wire [9:0] direct_out_b7000001_c4_s15_use_e4_exclude_c4_s15 = direct_out_b7000001_c4_s8_use_e4_exclude_c4_s8[9:0];
wire [9:0] direct_out_b7000001_c4_s16_use_e4_exclude_c4_s16 = direct_out_b7000001_c4_s14_use_e4_exclude_c4_s14[9:0];
wire [31:0] memory_piece_b1_s7_c4_r0_use_e4_exclude_c4_s17 = direct_out_b7000001_c4_s7_use_e4_exclude_c4_s7;
wire [21:0] direct_out_b7000001_c4_s17_use_e4_exclude_c4_s17 = (memory_piece_b1_s7_c4_r0_use_e4_exclude_c4_s17 >> 10);
wire [18:0] direct_out_b7000001_c4_s18_use_e4_exclude_c4_s18 = (direct_out_b7000001_c4_s17_use_e4_exclude_c4_s17[18:0] & 19'd262144);
wire [31:0] memory_piece_b1_s13_c4_r0_use_e4_exclude_c4_s19 = direct_out_b7000001_c4_s13_use_e4_exclude_c4_s13;
wire [21:0] direct_out_b7000001_c4_s19_use_e4_exclude_c4_s19 = (memory_piece_b1_s13_c4_r0_use_e4_exclude_c4_s19 >> 10);
wire [18:0] direct_out_b7000001_c4_s20_use_e4_exclude_c4_s20 = (direct_out_b7000001_c4_s19_use_e4_exclude_c4_s19[18:0] & 19'd262144);
wire [31:0] memory_piece_b1_s7_c4_r2_use_e4_exclude_c4_s21 = (direct_out_b7000001_c4_s7_use_e4_exclude_c4_s7 >> 64);
wire [9:0] direct_out_b7000001_c4_s21_use_e4_exclude_c4_s21 = memory_piece_b1_s7_c4_r2_use_e4_exclude_c4_s21[9:0];
wire [31:0] memory_piece_b1_s7_c4_r1_use_e4_exclude_c4_s22 = (direct_out_b7000001_c4_s7_use_e4_exclude_c4_s7 >> 32);
wire [30:0] direct_out_b7000001_c4_s22_use_e4_exclude_c4_s22 = (memory_piece_b1_s7_c4_r1_use_e4_exclude_c4_s22 >> 1);
wire [30:0] direct_out_b7000001_c4_s23_use_e4_exclude_c4_s23 = (direct_out_b7000001_c4_s22_use_e4_exclude_c4_s22 & 31'd2146959360);
wire [30:0] direct_out_b7000001_c4_s24_use_e4_exclude_c4_s24 = (direct_out_b7000001_c4_s23_use_e4_exclude_c4_s23 | {{21{1'b0}}, direct_out_b7000001_c4_s21_use_e4_exclude_c4_s21});
wire direct_out_b7000001_c4_s25_use_e4_exclude_c4_s25 = (!direct_out_b7000001_c4_s11_use_e4_exclude_c4_s11);
wire [31:0] memory_piece_b1_s13_c4_r2_use_e4_exclude_c4_s26 = (direct_out_b7000001_c4_s13_use_e4_exclude_c4_s13 >> 64);
wire [9:0] direct_out_b7000001_c4_s26_use_e4_exclude_c4_s26 = memory_piece_b1_s13_c4_r2_use_e4_exclude_c4_s26[9:0];
wire [31:0] memory_piece_b1_s13_c4_r1_use_e4_exclude_c4_s27 = (direct_out_b7000001_c4_s13_use_e4_exclude_c4_s13 >> 32);
wire [30:0] direct_out_b7000001_c4_s27_use_e4_exclude_c4_s27 = (memory_piece_b1_s13_c4_r1_use_e4_exclude_c4_s27 >> 1);
wire [30:0] direct_out_b7000001_c4_s28_use_e4_exclude_c4_s28 = (direct_out_b7000001_c4_s27_use_e4_exclude_c4_s27 & 31'd2146959360);
wire [30:0] direct_out_b7000001_c4_s29_use_e4_exclude_c4_s29 = (direct_out_b7000001_c4_s28_use_e4_exclude_c4_s28 | {{21{1'b0}}, direct_out_b7000001_c4_s26_use_e4_exclude_c4_s26});
wire [255:0] direct_out_b7000001_c4_s31_use_e4_exclude_c4_s31;
wire [31:0] memory_piece_b1_s31_c4_r0_use_e4_exclude_c4_s32 = direct_out_b7000001_c4_s31_use_e4_exclude_c4_s31;
wire [7:0] direct_out_b7000001_c4_s32_use_e4_exclude_c4_s32 = (memory_piece_b1_s31_c4_r0_use_e4_exclude_c4_s32 >> 24);
wire [3:0] direct_out_b7000001_c4_s33_use_e4_exclude_c4_s33 = direct_out_b7000001_c4_s32_use_e4_exclude_c4_s32[3:0];
wire [31:0] memory_piece_b1_s31_c4_r1_use_e4_exclude_c4_s34 = (direct_out_b7000001_c4_s31_use_e4_exclude_c4_s31 >> 32);
wire [7:0] direct_out_b7000001_c4_s34_use_e4_exclude_c4_s34 = memory_piece_b1_s31_c4_r1_use_e4_exclude_c4_s34[7:0];
wire [31:0] memory_piece_b1_s31_c4_r0_use_e4_exclude_c4_s35 = direct_out_b7000001_c4_s31_use_e4_exclude_c4_s31;
wire [13:0] direct_out_b7000001_c4_s35_use_e4_exclude_c4_s35 = (memory_piece_b1_s31_c4_r0_use_e4_exclude_c4_s35 >> 18);
wire [5:0] direct_out_b7000001_c4_s36_use_e4_exclude_c4_s36 = direct_out_b7000001_c4_s35_use_e4_exclude_c4_s35[5:0];
wire [31:0] memory_piece_b1_s31_c4_r0_use_e4_exclude_c4_s37 = direct_out_b7000001_c4_s31_use_e4_exclude_c4_s31;
wire [19:0] direct_out_b7000001_c4_s37_use_e4_exclude_c4_s37 = (memory_piece_b1_s31_c4_r0_use_e4_exclude_c4_s37 >> 12);
wire [5:0] direct_out_b7000001_c4_s38_use_e4_exclude_c4_s38 = direct_out_b7000001_c4_s37_use_e4_exclude_c4_s37[5:0];
wire [31:0] direct_out_b7000001_c4_s39_use_e4_exclude_c4_s39;
wire [29:0] direct_out_b7000001_c4_s40_use_e4_exclude_c4_s40 = (direct_out_b7000001_c4_s39_use_e4_exclude_c4_s39 >> 2);
wire direct_out_b7000001_c4_s41_use_e4_exclude_c4_s41;
wire direct_out_b7000001_c4_s42_use_e4_exclude_c4_s42;
wire direct_out_b7000001_c4_s43_use_e4_exclude_c4_s43;
wire direct_out_b7000001_c4_s44_use_e4_exclude_c4_s44;
wire direct_out_b7000001_c4_s45_use_e4_exclude_c4_s45 = (direct_out_b7000001_c4_s42_use_e4_exclude_c4_s42 & direct_out_b7000001_c4_s41_use_e4_exclude_c4_s41);
wire direct_out_b7000001_c4_s46_use_e4_exclude_c4_s46 = (direct_out_b7000001_c4_s44_use_e4_exclude_c4_s44 & direct_out_b7000001_c4_s43_use_e4_exclude_c4_s43);
wire direct_out_b7000001_c4_s47_use_e4_exclude_c4_s47;
wire [1:0] direct_out_b7000001_c4_s48_use_e4_exclude_c4_s48 = direct_out_b7000001_c4_s39_use_e4_exclude_c4_s39[1:0];
wire direct_out_b7000001_c4_s49_use_e4_exclude_c4_s49 = (direct_out_b7000001_c4_s46_use_e4_exclude_c4_s46 & direct_out_b7000001_c4_s45_use_e4_exclude_c4_s45);
wire direct_out_b7000001_c4_s50_use_e4_exclude_c4_s50;
wire [1:0] direct_out_b7000001_c4_s51_use_e4_exclude_c4_s51 = (direct_out_b7000001_c4_s47_use_e4_exclude_c4_s47 ? direct_out_b7000001_c4_s48_use_e4_exclude_c4_s48 : 2'd0);
wire direct_out_b7000001_c4_s52_use_e4_exclude_c4_s52;
wire direct_out_b7000001_c4_s53_use_e4_exclude_c4_s53;
wire direct_out_b7000001_c4_s54_use_e4_exclude_c4_s54;
wire [31:0] direct_out_b7000001_c4_s55_use_e4_exclude_c4_s55 = ({{31{1'b0}}, direct_out_b7000001_c4_s54_use_e4_exclude_c4_s54} ^ 32'd1);
wire [31:0] direct_out_b7000001_c4_s56_use_e4_exclude_c4_s56;
wire direct_out_b7000001_c4_s57_use_e4_exclude_c4_s57 = (!direct_out_b7000001_c4_s52_use_e4_exclude_c4_s52);
wire direct_out_b7000001_c4_s59_use_e4_exclude_c4_s59 = (!(|{{30{1'b0}}, direct_out_b7000001_c4_s51_use_e4_exclude_c4_s51}));
wire direct_out_b7000001_c4_s60_use_e4_exclude_c4_s60 = ($unsigned({{30{1'b0}}, direct_out_b7000001_c4_s51_use_e4_exclude_c4_s51}) == $unsigned(32'd1));
wire direct_out_b7000001_c4_s61_use_e4_exclude_c4_s61 = (direct_out_b7000001_c4_s60_use_e4_exclude_c4_s60 | direct_out_b7000001_c4_s59_use_e4_exclude_c4_s59);
wire direct_out_b7000001_c4_s62_use_e4_exclude_c4_s62 = (!direct_out_b7000001_c4_s61_use_e4_exclude_c4_s61);
wire direct_out_b7000001_c4_s64_use_e4_exclude_c4_s64;
wire direct_out_b7000001_c4_s65_use_e4_exclude_c4_s65 = (!direct_out_b7000001_c4_s64_use_e4_exclude_c4_s64);
wire direct_out_b7000001_c4_s66_use_e4_exclude_c4_s66 = (!direct_out_b7000001_c4_s50_use_e4_exclude_c4_s50);
wire direct_out_b7000001_c4_s67_use_e4_exclude_c4_s67;
wire [30:0] direct_out_b7000001_c4_s69_use_e4_exclude_c4_s69 = ({{29{1'b0}}, direct_out_b7000001_c4_s51_use_e4_exclude_c4_s51} << 29);
wire direct_out_b7000001_c4_s70_use_e4_exclude_c4_s70;
wire direct_out_b7000001_c4_s72_use_e4_exclude_c4_s72 = (direct_out_b7000001_c4_s65_use_e4_exclude_c4_s65 & direct_out_b7000001_c4_s53_use_e4_exclude_c4_s53);
wire direct_out_b7000001_c4_s73_use_e4_exclude_c4_s73;
wire direct_out_b7000001_c4_s74_use_e4_exclude_c4_s74;
wire direct_out_b7000001_c4_s75_use_e4_exclude_c4_s75 = (!direct_out_b7000001_c4_s70_use_e4_exclude_c4_s70);
wire direct_out_b7000001_c4_s77_use_e4_exclude_c4_s77 = (direct_out_b7000001_c4_s67_use_e4_exclude_c4_s67 | direct_out_b7000001_c4_s73_use_e4_exclude_c4_s73);
wire [1:0] direct_out_b7000001_c4_s78_use_e4_exclude_c4_s78 = (direct_out_b7000001_c4_s77_use_e4_exclude_c4_s77 ? direct_out_b7000001_c4_s51_use_e4_exclude_c4_s51 : 2'd0);
wire direct_out_b7000001_c4_s79_use_e4_exclude_c4_s79;
wire [31:0] direct_out_b7000001_c4_s80_use_e4_exclude_c4_s80 = (direct_out_b7000001_c4_s79_use_e4_exclude_c4_s79 ? 32'd2147483648 : {{1{1'b0}}, direct_out_b7000001_c4_s69_use_e4_exclude_c4_s69});
wire direct_out_b7000001_c4_s81_use_e4_exclude_c4_s81;
wire direct_out_b7000001_c4_s82_use_e4_exclude_c4_s82;
wire direct_out_b7000001_c4_s83_use_e4_exclude_c4_s83 = (direct_out_b7000001_c4_s82_use_e4_exclude_c4_s82 | direct_out_b7000001_c4_s74_use_e4_exclude_c4_s74);
wire [3:0] direct_out_b7000001_c4_s84_use_e4_exclude_c4_s84;
wire direct_out_b7000001_c4_s86_use_e4_exclude_c4_s86 = (direct_out_b7000001_c4_s82_use_e4_exclude_c4_s82 | direct_out_b7000001_c4_s81_use_e4_exclude_c4_s81);
wire direct_out_b7000001_c4_s89_use_e4_exclude_c4_s89;
wire direct_out_b7000001_c4_s90_use_e4_exclude_c4_s90;
wire direct_out_b7000001_c4_s91_use_e4_exclude_c4_s91;
wire direct_out_b7000001_c4_s92_use_e4_exclude_c4_s92;
wire [4:0] direct_out_b7000001_c4_s93_use_e4_exclude_c4_s93 = (direct_out_b7000001_c4_s86_use_e4_exclude_c4_s86 ? {{1{1'b0}}, direct_out_b7000001_c4_s84_use_e4_exclude_c4_s84} : 5'd22);
wire direct_out_b7000001_c4_s94_use_e4_exclude_c4_s94 = (direct_out_b7000001_c4_s64_use_e4_exclude_c4_s64 & direct_out_b7000001_c4_s53_use_e4_exclude_c4_s53);
wire direct_out_b7000001_c4_s97_use_e4_exclude_c4_s97 = (!direct_out_b7000001_c4_s91_use_e4_exclude_c4_s91);
wire [31:0] memory_piece_b1_s0_c2_r4_use_e4_exclude_c4_s116;
wire [31:0] direct_out_b7000001_c4_s116_use_e4_exclude_c4_s116 = (direct_out_b7000001_c4_s56_use_e4_exclude_c4_s56 + memory_piece_b1_s0_c2_r4_use_e4_exclude_c4_s116);
wire direct_out_b7000001_c4_s119_use_e4_exclude_c4_s119 = (!direct_out_b7000001_c4_s92_use_e4_exclude_c4_s92);
wire direct_out_b7000001_c4_s123_use_e4_exclude_c4_s123 = (direct_out_b7000001_c4_s90_use_e4_exclude_c4_s90 | direct_out_b7000001_c4_s89_use_e4_exclude_c4_s89);
wire direct_out_b7000001_c4_s124_use_e4_exclude_c4_s124;
wire [2:0] direct_out_b7000001_c4_s125_use_e4_exclude_c4_s125 = ({{1{1'b0}}, direct_out_b7000001_c4_s78_use_e4_exclude_c4_s78} + 3'd1);
wire direct_out_b7000001_c4_s126_use_e4_exclude_c4_s126;
wire direct_out_b7000001_c4_s127_use_e4_exclude_c4_s127;
wire direct_out_b7000001_c4_s128_use_e4_exclude_c4_s128 = (!direct_out_b7000001_c4_s73_use_e4_exclude_c4_s73);
wire direct_out_b7000001_c4_s131_use_e4_exclude_c4_s131 = (direct_out_b7000001_c4_s126_use_e4_exclude_c4_s126 | direct_out_b7000001_c4_s124_use_e4_exclude_c4_s124);
wire direct_out_b7000001_c4_s132_use_e4_exclude_c4_s132;
wire direct_out_b7000001_c4_s133_use_e4_exclude_c4_s133 = (direct_out_b7000001_c4_s132_use_e4_exclude_c4_s132 ? direct_out_b7000001_c4_s127_use_e4_exclude_c4_s127 : 1'd0);
wire [255:0] store_b1_c4_s171_enable_use_e4 = {32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295};
wire direct_out_b7000001_c4_s173_use_e4_exclude_c4_s173 = (direct_out_b7000001_c4_s128_use_e4_exclude_c4_s128 & direct_out_b7000001_c4_s77_use_e4_exclude_c4_s77);
wire direct_out_b7000001_c4_s175_use_e4_exclude_c4_s175 = (direct_out_b7000001_c4_s79_use_e4_exclude_c4_s79 | direct_out_b7000001_c4_s77_use_e4_exclude_c4_s77);
wire direct_out_b7000001_c5_s3_use_e5_exclude_c5_s3 = (!direct_out_b7000001_c5_s0_use_e5_exclude_c5_s0);
wire [9:0] direct_out_b7000001_c5_s6_use_e5_exclude_c5_s6;
wire [18:0] direct_out_b7000001_c5_s7_use_e5_exclude_c5_s7 = ({{9{1'b0}}, direct_out_b7000001_c5_s6_use_e5_exclude_c5_s6} << 9);
wire [9:0] direct_out_b7000001_c5_s8_use_e5_exclude_c5_s8;
wire [18:0] direct_out_b7000001_c5_s9_use_e5_exclude_c5_s9 = ({{9{1'b0}}, direct_out_b7000001_c5_s8_use_e5_exclude_c5_s8} << 9);
wire [30:0] direct_out_b7000001_c5_s12_use_e5_exclude_c5_s12;
wire [31:0] direct_out_b7000001_c5_s13_use_e5_exclude_c5_s13 = {{1{1'b0}}, direct_out_b7000001_c5_s12_use_e5_exclude_c5_s12};
wire [30:0] direct_out_b7000001_c5_s15_use_e5_exclude_c5_s15;
wire [31:0] direct_out_b7000001_c5_s16_use_e5_exclude_c5_s16;
wire [31:0] direct_out_b7000001_c5_s17_use_e5_exclude_c5_s17 = {{1{1'b0}}, direct_out_b7000001_c5_s15_use_e5_exclude_c5_s15};
wire [31:0] direct_out_b7000001_c5_s18_use_e5_exclude_c5_s18;
wire [29:0] direct_out_b7000001_c5_s19_use_e5_exclude_c5_s19 = (direct_out_b7000001_c5_s18_use_e5_exclude_c5_s18 >> 2);
wire [1:0] direct_out_b7000001_c5_s23_use_e5_exclude_c5_s23 = direct_out_b7000001_c5_s18_use_e5_exclude_c5_s18[1:0];
wire direct_out_b7000001_c5_s24_use_e5_exclude_c5_s24;
wire [1:0] direct_out_b7000001_c5_s26_use_e5_exclude_c5_s26 = (direct_out_b7000001_c5_s24_use_e5_exclude_c5_s24 ? direct_out_b7000001_c5_s23_use_e5_exclude_c5_s23 : 2'd0);
wire [255:0] store_b1_c5_s34_enable_use_e5 = {32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295};
wire [255:0] store_b1_c5_s35_enable_use_e5 = {32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295};
wire [255:0] store_b1_c5_s36_enable_use_e5 = {32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295, 32'd4294967295};
wire [255:0] direct_out_b7000001_c5_s39_use_e5_exclude_c5_s39;
wire [31:0] memory_piece_b1_s39_c5_r3_use_e5_exclude_c5_s40 = (direct_out_b7000001_c5_s39_use_e5_exclude_c5_s39 >> 96);
wire [31:0] memory_piece_b1_s39_c5_r4_use_e5_exclude_c5_s41 = (direct_out_b7000001_c5_s39_use_e5_exclude_c5_s39 >> 128);
wire [31:0] memory_piece_b1_s39_c5_r5_use_e5_exclude_c5_s42 = (direct_out_b7000001_c5_s39_use_e5_exclude_c5_s39 >> 160);
wire [31:0] memory_piece_b1_s39_c5_r6_use_e5_exclude_c5_s43 = (direct_out_b7000001_c5_s39_use_e5_exclude_c5_s39 >> 192);
wire [255:0] direct_out_b7000001_c6_s0_use_e6_exclude_c6_s0;
wire [31:0] memory_piece_b1_s0_c6_r1_use_e6_exclude_c6_s1 = (direct_out_b7000001_c6_s0_use_e6_exclude_c6_s0 >> 32);
wire [31:0] memory_piece_b1_s0_c6_r0_use_e6_exclude_c6_s2 = direct_out_b7000001_c6_s0_use_e6_exclude_c6_s0;
wire direct_out_b7000001_c6_s8_use_e6_exclude_c6_s8 = (!direct_out_b7000001_c6_s3_use_e6_exclude_c6_s3);
wire direct_out_b7000001_c6_s9_use_e6_exclude_c6_s9;
wire direct_out_b7000001_c6_s11_use_e6_exclude_c6_s11 = (!direct_out_b7000001_c6_s9_use_e6_exclude_c6_s9);
wire direct_out_b7000001_c6_s12_use_e6_exclude_c6_s12;
wire direct_out_b7000001_c6_s15_use_e6_exclude_c6_s15 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 | direct_out_b7000001_c6_s12_use_e6_exclude_c6_s12);
wire blk7000001_r0_first = blk7000001_r0_first_q;
wire blk7000001_r0_arrive = (blk7000000_r0_live | blk7000001_r0_c6_active);
wire stream_capture_b1_c1_p0_take_r0;
wire stream_capture_b1_c1_p0_ready_r0;
wire stream_capture_b1_c1_p0_write = ((blk7000001_r0_c1_commit & (!(stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0))) | stream_capture_b1_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b1_c1_p2_take_r0;
wire stream_capture_b1_c1_p2_present = (blk7000001_r0_c1_active & (stream_capture_b1_c1_p2_full_r0 | stream_capture_b1_c1_p2_take_r0));
wire stream_capture_b1_c1_p2_write = ((blk7000001_r0_c1_commit & (!(stream_capture_b1_c1_p2_full_r0 | stream_capture_b1_c1_p2_take_r0))) | stream_capture_b1_c1_p2_take_r0);
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire stream_capture_b1_c2_p8_take_r0;
wire stream_capture_b1_c2_p8_present = (blk7000001_r0_c2_active & (stream_capture_b1_c2_p8_full_r0 | stream_capture_b1_c2_p8_take_r0));
wire stream_capture_b1_c2_p8_write = ((blk7000001_r0_c2_active & (!(stream_capture_b1_c2_p8_full_r0 | stream_capture_b1_c2_p8_take_r0))) | stream_capture_b1_c2_p8_take_r0);
wire endpoint8_ready = endpoint8_ready_q;
wire endpoint8_handshake = (stream_pin_endpoint8_peer & endpoint8_ready);
wire stream_capture_b1_c1_p9_take_r0;
wire stream_capture_b1_c1_p9_present = (blk7000001_r0_c1_active & (stream_capture_b1_c1_p9_full_r0 | stream_capture_b1_c1_p9_take_r0));
wire stream_capture_b1_c1_p9_write = ((blk7000001_r0_c1_commit & (!(stream_capture_b1_c1_p9_full_r0 | stream_capture_b1_c1_p9_take_r0))) | stream_capture_b1_c1_p9_take_r0);
wire endpoint9_ready = endpoint9_ready_q;
wire endpoint9_handshake = (stream_pin_endpoint9_peer & endpoint9_ready);
wire stream_capture_b1_c0_p1_offer_credit = (blk7000001_r0_c0_active & stream_pin_endpoint1_offer_credit);
wire stream_capture_b1_c0_p1_credit_return_r0;
wire [7:0] stream_payload_b1_c0_p1_r0_f0;
wire stream_offer_b1_c0_p1 = (blk7000001_r0_c0_active & direct_out_b7000001_c0_s561_use_e0_exclude_c0_s561);
wire endpoint1_release = (stream_capture_b1_c0_p1_credit_return_r0 & (!direct_out_b7000001_c0_s561_use_e0_exclude_c0_s561));
wire stream_capture_b1_c0_p3_offer_credit = (blk7000001_r0_c0_active & stream_pin_endpoint3_offer_credit);
wire [31:0] stream_payload_b1_c0_p3_r0_f0;
wire [31:0] stream_payload_b1_c0_p3_r0_f1;
wire [31:0] stream_payload_b1_c0_p3_r0_f2;
wire [31:0] stream_payload_b1_c0_p3_r0_f3;
wire [31:0] stream_payload_b1_c0_p3_r0_f4;
wire [31:0] stream_payload_b1_c0_p3_r0_f5;
wire [31:0] stream_payload_b1_c0_p3_r0_f6;
wire [31:0] stream_payload_b1_c0_p3_r0_f7;
wire [31:0] stream_payload_b1_c0_p3_r0_f8;
wire [31:0] stream_payload_b1_c0_p3_r0_f9;
wire stream_offer_b1_c0_p3 = (blk7000001_r0_c0_active & direct_out_b7000001_c0_s543_use_e0_exclude_c0_s543);
wire stream_capture_b1_c0_p4_offer_credit = (blk7000001_r0_c0_active & stream_pin_endpoint4_offer_credit);
wire stream_capture_b1_c0_p4_credit_return_r0;
wire [31:0] stream_payload_b1_c0_p4_r0_f0;
wire [31:0] stream_payload_b1_c0_p4_r0_f1;
wire [31:0] stream_payload_b1_c0_p4_r0_f2;
wire [31:0] stream_payload_b1_c0_p4_r0_f3;
wire [31:0] stream_payload_b1_c0_p4_r0_f4;
wire [31:0] stream_payload_b1_c0_p4_r0_f5;
wire [31:0] stream_payload_b1_c0_p4_r0_f6;
wire [31:0] stream_payload_b1_c0_p4_r0_f7;
wire stream_offer_b1_c0_p4 = (blk7000001_r0_c0_active & direct_out_b7000001_c0_s611_use_e0_exclude_c0_s611);
wire endpoint4_release = (stream_capture_b1_c0_p4_credit_return_r0 & (!direct_out_b7000001_c0_s611_use_e0_exclude_c0_s611));
wire stream_capture_b1_c0_p5_offer_credit = (blk7000001_r0_c0_active & stream_pin_endpoint5_offer_credit);
wire stream_capture_b1_c0_p5_credit_return_r0;
wire stream_offer_b1_c0_p5 = (blk7000001_r0_c0_active & direct_out_b7000001_c0_s644_use_e0_exclude_c0_s644);
wire endpoint5_release = (stream_capture_b1_c0_p5_credit_return_r0 & (!direct_out_b7000001_c0_s644_use_e0_exclude_c0_s644));
wire stream_capture_b1_c0_p6_offer_credit = (blk7000001_r0_c0_active & stream_pin_endpoint6_offer_credit);
wire [31:0] stream_payload_b1_c0_p6_r0_f0;
wire [31:0] stream_payload_b1_c0_p6_r0_f1;
wire [31:0] stream_payload_b1_c0_p6_r0_f2;
wire [31:0] stream_payload_b1_c0_p6_r0_f3;
wire [31:0] stream_payload_b1_c0_p6_r0_f4;
wire [31:0] stream_payload_b1_c0_p6_r0_f5;
wire [31:0] stream_payload_b1_c0_p6_r0_f6;
wire [31:0] stream_payload_b1_c0_p6_r0_f7;
wire [31:0] stream_payload_b1_c0_p6_r0_f8;
wire [31:0] stream_payload_b1_c0_p6_r0_f9;
wire [31:0] stream_payload_b1_c0_p6_r0_f10;
wire [31:0] stream_payload_b1_c0_p6_r0_f11;
wire [31:0] stream_payload_b1_c0_p6_r0_f12;
wire [31:0] stream_payload_b1_c0_p6_r0_f13;
wire [31:0] stream_payload_b1_c0_p6_r0_f14;
wire [31:0] stream_payload_b1_c0_p6_r0_f15;
wire [31:0] stream_payload_b1_c0_p6_r0_f16;
wire [31:0] stream_payload_b1_c0_p6_r0_f17;
wire stream_offer_b1_c0_p6 = (blk7000001_r0_c0_active & direct_out_b7000001_c0_s684_use_e0_exclude_c0_s684);
wire stream_capture_b1_c5_p7_offer_credit = (blk7000001_r0_c5_active & stream_pin_endpoint7_offer_credit);
wire stream_capture_b1_c6_p7_offer_credit = (blk7000001_r0_c6_active & stream_pin_endpoint7_offer_credit);
wire [31:0] stream_payload_b1_c5_p7_r0_f1;
wire [31:0] stream_payload_b1_c5_p7_r0_f2;
wire [31:0] stream_payload_b1_c6_p7_r0_f1;
wire [31:0] stream_payload_b1_c6_p7_r0_f2;
wire [31:0] stream_enqueue_p7_field0 = ((blk7000001_r0_c6_active & direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5) ? 32'd1 : 32'd2);
wire [31:0] stream_enqueue_p7_field1 = ((blk7000001_r0_c6_active & direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5) ? stream_payload_b1_c6_p7_r0_f1 : stream_payload_b1_c5_p7_r0_f1);
wire [31:0] stream_enqueue_p7_field2 = ((blk7000001_r0_c6_active & direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5) ? stream_payload_b1_c6_p7_r0_f2 : stream_payload_b1_c5_p7_r0_f2);
wire [31:0] stream_enqueue_p7_field3 = ((blk7000001_r0_c5_active & direct_out_b7000001_c5_s2_use_e5_exclude_c5_s2) ? direct_out_b7000001_c5_s17_use_e5_exclude_c5_s17 : 32'd0);
wire [31:0] stream_enqueue_p7_field4 = ((blk7000001_r0_c5_active & direct_out_b7000001_c5_s2_use_e5_exclude_c5_s2) ? direct_out_b7000001_c5_s16_use_e5_exclude_c5_s16 : 32'd0);
wire endpoint7_enqueue = ((blk7000001_r0_c5_active & direct_out_b7000001_c5_s2_use_e5_exclude_c5_s2) | (blk7000001_r0_c6_active & direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5));
wire capture_b1_c0_s7_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s21_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s22_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s25_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s35_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s36_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s44_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s46_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s48_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s52_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s53_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s62_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s176_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s186_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s188_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s216_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s220_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s225_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s236_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s241_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s258_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s260_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s272_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s274_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s279_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s281_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s288_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s299_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s305_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s306_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s307_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s308_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s309_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s310_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s311_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s313_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s314_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s317_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s318_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s320_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s321_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s336_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s381_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s394_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s395_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s406_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s408_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s410_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s413_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s417_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s420_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s425_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s426_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s428_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s438_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s442_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s460_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s462_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s466_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s491_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s495_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s511_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s513_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s516_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s519_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s525_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s543_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s550_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s552_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s553_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s557_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s560_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s561_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s562_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s564_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s573_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s582_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s590_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s591_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s598_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s605_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s608_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s609_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s610_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s611_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s615_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s616_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s617_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s618_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s619_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s620_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s621_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s622_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s623_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s628_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s631_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s632_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s633_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s634_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s637_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s638_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s639_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s640_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s641_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s650_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s651_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s652_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s653_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s655_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s656_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s657_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s658_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s662_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s665_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s666_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s670_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s671_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s672_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s677_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s678_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s728_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s729_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s730_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s731_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c1_s11_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s12_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s14_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s18_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s21_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s22_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s24_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s25_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s28_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s30_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s33_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s35_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s36_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s37_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s38_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s39_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s40_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s41_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s42_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s43_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s44_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s64_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s65_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s68_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c0_s175_enable_source_issue = blk7000001_commit[0];
wire capture_b1_c0_s175_enable_source_physical0_valid = capture_b1_c0_s175_enable_source_physical0_valid_q;
wire capture_b1_c0_s175_enable_source_physical1_valid = capture_b1_c0_s175_enable_source_physical1_valid_q;
wire capture_b1_c2_s0_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s8_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s14_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s28_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s31_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s38_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s39_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s46_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s56_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s62_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s74_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s80_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s81_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s83_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s85_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s93_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s94_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s99_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s100_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s106_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s108_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s109_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s111_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s112_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s113_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s114_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s115_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s117_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s120_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c1_s13_enable_source_issue = blk7000001_commit[1];
wire capture_b1_c1_s13_enable_source_physical0_valid = capture_b1_c1_s13_enable_source_physical0_valid_q;
wire capture_b1_c1_s13_enable_source_physical1_valid = capture_b1_c1_s13_enable_source_physical1_valid_q;
wire capture_b1_c3_s9_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s22_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s29_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s36_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s40_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s46_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s59_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s66_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s67_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s68_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s71_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s76_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s80_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s89_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s96_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s111_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s121_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s125_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c3_s129_enable_source_issue = blk7000001_commit[3];
wire capture_b1_c2_s2_enable_source_issue = blk7000001_commit[2];
wire capture_b1_c2_s2_enable_source_physical0_valid = capture_b1_c2_s2_enable_source_physical0_valid_q;
wire capture_b1_c2_s2_enable_source_physical1_valid = capture_b1_c2_s2_enable_source_physical1_valid_q;
wire capture_b1_c4_s6_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s15_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s16_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s18_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s20_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s24_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s29_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s30_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s73_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s79_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s93_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s94_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s95_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s118_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s123_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s130_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s131_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s173_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s174_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c4_s175_enable_source_issue = blk7000001_commit[4];
wire capture_b1_c5_s26_enable_source_issue = blk7000001_commit[5];
wire [31:0] blk7000001_write_1_1_4891_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress0[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4454_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress1[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4455_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress2[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4456_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress3[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4457_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress4[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4458_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress5[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4459_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress6[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4460_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress7[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4461_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress8[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4462_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress9[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4463_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress10[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4464_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress11[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4465_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress12[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4466_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress13[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4467_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress14[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4468_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress15[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4469_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress16[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4470_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress17[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4471_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress18[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4473_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress20[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4474_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress21[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4475_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress22[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4476_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress23[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4478_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress25[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4479_data = (stream_capture_b1_c1_p2_take_r0 ? stream_pin_endpoint2_ingress26[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_2_5165_data = (stream_capture_b1_c2_p8_take_r0 ? stream_pin_endpoint8_ingress0[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_2_4453_data = (stream_capture_b1_c2_p8_take_r0 ? stream_pin_endpoint8_ingress1[31:0] : 32'd0);
wire blk7000001_write_1_1_4842_data = (stream_capture_b1_c1_p9_take_r0 ? stream_pin_endpoint9_ingress0[0] : 1'd0);
wire [31:0] blk7000001_write_1_1_5530_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4446_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4447_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4448_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4449_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4450_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4451_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk7000001_write_1_1_4452_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_arm1;
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_select = (blk7000001_r0_live & blk7000001_r0_c0_active);
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_value = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_select ? direct_out_b7000001_c0_s174_use_e0_exclude_c0_s174 : fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_arm1);
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_valid = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_select | (blk7000001_r0_live & blk7000001_r0_c1_active));
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_value = (fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_valid ? fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_0_value : direct_out_b7000001_c2_s1_use_e2_exclude_c2_s1);
wire [14:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_a_drive = ((((blk7000001_r0_live & blk7000001_r0_c0_active) | (blk7000001_r0_live & blk7000001_r0_c1_active)) | (blk7000001_r0_live & blk7000001_r0_c2_active)) ? fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_1_value : 15'd0);
wire fu_c0_int_mul__w26__u15__s12__VDSP1_0_ce_drive = (((blk7000001_r0_live & blk7000001_r0_c0_active) | (blk7000001_r0_live & blk7000001_r0_c1_commit)) | (blk7000001_r0_live & blk7000001_r0_c2_active));
wire [3:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p0_arm0 = {{1{1'b0}}, direct_out_b7000001_c0_s465_use_e0_exclude_c0_s465};
wire [1:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p1_arm0 = {((({{3{1'b0}}, direct_out_b7000001_c0_s520_use_e0_exclude_c0_s520} >> 32'd1) & 1'b1) != 1'b0), ((({{3{1'b0}}, direct_out_b7000001_c0_s520_use_e0_exclude_c0_s520} >> 32'd0) & 1'b1) != 1'b0)};
wire fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_ce_drive = (blk7000001_r0_live & blk7000001_r0_c0_active);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg arch_r4096;
initial arch_r4096 = 0;
reg [31:0] arch_r4097;
initial arch_r4097 = 0;
reg [3:0] arch_r4098;
initial arch_r4098 = 0;
reg [31:0] arch_r4099;
initial arch_r4099 = 0;
reg [31:0] arch_r4100;
initial arch_r4100 = 0;
reg [31:0] arch_r4101;
initial arch_r4101 = 0;
reg [31:0] arch_r4102;
initial arch_r4102 = 0;
reg [31:0] arch_r4103;
initial arch_r4103 = 0;
reg [31:0] arch_r4104;
initial arch_r4104 = 0;
reg [31:0] arch_r4105;
initial arch_r4105 = 0;
reg [31:0] arch_r4106;
initial arch_r4106 = 0;
reg [31:0] arch_r4107;
initial arch_r4107 = 0;
reg [31:0] arch_r4108;
initial arch_r4108 = 0;
reg [1:0] arch_r4109;
initial arch_r4109 = 0;
reg [4:0] arch_r4110;
initial arch_r4110 = 0;
reg [31:0] arch_r4111;
initial arch_r4111 = 0;
reg [31:0] arch_r4112;
initial arch_r4112 = 0;
reg [1:0] arch_r4113;
initial arch_r4113 = 0;
reg [10:0] arch_r4114;
initial arch_r4114 = 0;
reg [9:0] arch_r4115;
initial arch_r4115 = 0;
reg [31:0] arch_r4116;
initial arch_r4116 = 0;
reg [31:0] arch_r4117;
initial arch_r4117 = 0;
reg [31:0] arch_r4118;
initial arch_r4118 = 0;
reg [4:0] arch_r4119;
initial arch_r4119 = 5'h16;
reg arch_r4120;
initial arch_r4120 = 0;
reg [31:0] arch_r4121;
initial arch_r4121 = 0;
reg [31:0] arch_r4122;
initial arch_r4122 = 0;
reg [31:0] arch_r4123;
initial arch_r4123 = 0;
reg [31:0] arch_r4124;
initial arch_r4124 = 0;
reg [31:0] arch_r4125;
initial arch_r4125 = 0;
reg [19:0] arch_r4126;
initial arch_r4126 = 0;
reg [31:0] arch_r4127;
initial arch_r4127 = 0;
reg [31:0] arch_r4128;
initial arch_r4128 = 0;
reg [4:0] arch_r4129;
initial arch_r4129 = 0;
reg [31:0] arch_r4130;
initial arch_r4130 = 0;
reg [23:0] arch_r4131;
initial arch_r4131 = 0;
reg arch_r4132;
initial arch_r4132 = 0;
reg arch_r4133;
initial arch_r4133 = 0;
reg arch_r4134;
initial arch_r4134 = 0;
reg [3:0] arch_r4135;
initial arch_r4135 = 0;
reg [31:0] arch_r4136;
initial arch_r4136 = 0;
reg arch_r4137;
initial arch_r4137 = 0;
reg [2:0] arch_r4138;
initial arch_r4138 = 3'h6;
reg [31:0] arch_r4139;
initial arch_r4139 = 0;
reg arch_r4140;
initial arch_r4140 = 0;
reg [31:0] arch_r4141;
initial arch_r4141 = 0;
reg arch_r4142;
initial arch_r4142 = 0;
reg [31:0] arch_r4143;
initial arch_r4143 = 0;
reg [31:0] arch_r4144;
initial arch_r4144 = 0;
reg [31:0] arch_r4145;
initial arch_r4145 = 0;
reg [31:0] arch_r4146;
initial arch_r4146 = 0;
reg [31:0] arch_r4147;
initial arch_r4147 = 0;
reg [31:0] arch_r4148;
initial arch_r4148 = 0;
reg [4:0] arch_r4149;
initial arch_r4149 = 0;
reg [16:0] arch_r4150;
initial arch_r4150 = 0;
reg arch_r4151;
initial arch_r4151 = 0;
reg [7:0] arch_r4152;
initial arch_r4152 = 0;
reg [3:0] arch_r4153;
initial arch_r4153 = 0;
reg [5:0] arch_r4154;
initial arch_r4154 = 0;
reg [5:0] arch_r4155;
initial arch_r4155 = 0;
reg [31:0] arch_r4156;
initial arch_r4156 = 0;
reg arch_r4157;
initial arch_r4157 = 0;
reg [31:0] arch_r4158;
initial arch_r4158 = 0;
reg arch_r4159;
initial arch_r4159 = 0;
reg [4:0] arch_r4160;
initial arch_r4160 = 0;
reg arch_r4161;
initial arch_r4161 = 0;
reg [31:0] arch_r4162;
initial arch_r4162 = 0;
reg [31:0] arch_r4163;
initial arch_r4163 = 0;
reg [31:0] arch_r4164;
initial arch_r4164 = 0;
reg [31:0] arch_r4165;
initial arch_r4165 = 0;
reg [31:0] arch_r4166;
initial arch_r4166 = 0;
reg [31:0] arch_r4167;
initial arch_r4167 = 0;
reg [31:0] arch_r4168;
initial arch_r4168 = 0;
reg [31:0] arch_r4169;
initial arch_r4169 = 0;
reg [31:0] arch_r4170;
initial arch_r4170 = 0;
reg [31:0] arch_r4171;
initial arch_r4171 = 0;
reg [31:0] arch_r4172;
initial arch_r4172 = 0;
reg [31:0] arch_r4173;
initial arch_r4173 = 0;
reg [31:0] arch_r4174;
initial arch_r4174 = 0;
reg [31:0] arch_r4175;
initial arch_r4175 = 0;
reg [31:0] arch_r4176;
initial arch_r4176 = 0;
reg [31:0] arch_r4177;
initial arch_r4177 = 0;
reg [31:0] arch_r4178;
initial arch_r4178 = 0;
reg [31:0] arch_r4179;
initial arch_r4179 = 0;
reg [2:0] arch_r4180;
initial arch_r4180 = 0;
reg [31:0] arch_r4181;
initial arch_r4181 = 0;
reg [31:0] arch_r4182;
initial arch_r4182 = 0;
reg [31:0] arch_r4183;
initial arch_r4183 = 0;
reg [31:0] arch_r4184;
initial arch_r4184 = 0;
reg [31:0] arch_r4185;
initial arch_r4185 = 0;
reg [31:0] arch_r4186;
initial arch_r4186 = 0;
reg [31:0] arch_r4187;
initial arch_r4187 = 0;
reg [31:0] arch_r4188;
initial arch_r4188 = 0;
reg arch_r4189;
initial arch_r4189 = 0;
reg [31:0] arch_r4190;
initial arch_r4190 = 0;
reg [31:0] arch_r4191;
initial arch_r4191 = 0;
reg [31:0] arch_r4192;
initial arch_r4192 = 0;
reg [31:0] arch_r4193;
initial arch_r4193 = 0;
reg [31:0] arch_r4194;
initial arch_r4194 = 0;
reg [31:0] arch_r4195;
initial arch_r4195 = 0;
reg [31:0] arch_r4196;
initial arch_r4196 = 0;
reg [31:0] arch_r4197;
initial arch_r4197 = 0;
reg [31:0] arch_r4198;
initial arch_r4198 = 0;
reg [31:0] arch_r4199;
initial arch_r4199 = 0;
reg [31:0] arch_r4200;
initial arch_r4200 = 0;
reg [31:0] arch_r4201;
initial arch_r4201 = 0;
reg [31:0] arch_r4202;
initial arch_r4202 = 0;
reg [31:0] arch_r4203;
initial arch_r4203 = 0;
reg [31:0] arch_r4204;
initial arch_r4204 = 0;
reg [31:0] arch_r4205;
initial arch_r4205 = 0;
reg [31:0] arch_r4206;
initial arch_r4206 = 0;
reg [31:0] arch_r4207;
initial arch_r4207 = 0;
reg [31:0] arch_r4208;
initial arch_r4208 = 0;
reg [31:0] arch_r4209;
initial arch_r4209 = 0;
reg [31:0] arch_r4210;
initial arch_r4210 = 0;
reg [31:0] arch_r4211;
initial arch_r4211 = 0;
reg [31:0] arch_r4212;
initial arch_r4212 = 0;
reg [31:0] arch_r4213;
initial arch_r4213 = 0;
reg [31:0] arch_r4214;
initial arch_r4214 = 0;
reg [31:0] arch_r4215;
initial arch_r4215 = 0;
reg [31:0] arch_r4216;
initial arch_r4216 = 0;
reg [31:0] arch_r4217;
initial arch_r4217 = 0;
reg [31:0] arch_r4218;
initial arch_r4218 = 0;
reg [31:0] arch_r4219;
initial arch_r4219 = 0;
reg [31:0] arch_r4220;
initial arch_r4220 = 0;
reg [31:0] arch_r4221;
initial arch_r4221 = 0;
reg [31:0] arch_r4222;
initial arch_r4222 = 0;
reg [31:0] arch_r4223;
initial arch_r4223 = 0;
reg [31:0] arch_r4224;
initial arch_r4224 = 0;
reg [31:0] arch_r4225;
initial arch_r4225 = 0;
reg [31:0] arch_r4226;
initial arch_r4226 = 0;
reg [31:0] arch_r4227;
initial arch_r4227 = 0;
reg [31:0] arch_r4228;
initial arch_r4228 = 0;
reg [31:0] arch_r4229;
initial arch_r4229 = 32'h1;
reg [16:0] arch_r4230;
initial arch_r4230 = 0;
reg arch_r4231;
initial arch_r4231 = 0;
reg arch_r4232;
initial arch_r4232 = 0;
reg [31:0] arch_r4237;
initial arch_r4237 = 0;
reg [31:0] arch_r4238;
initial arch_r4238 = 0;
reg [31:0] arch_r4239;
initial arch_r4239 = 0;
reg [31:0] arch_r4240;
initial arch_r4240 = 0;
reg [31:0] arch_r4241;
initial arch_r4241 = 0;
reg [31:0] arch_r4242;
initial arch_r4242 = 0;
reg [31:0] arch_r4243;
initial arch_r4243 = 0;
reg [31:0] arch_r4244;
initial arch_r4244 = 0;
reg [31:0] arch_r4314;
initial arch_r4314 = 0;
reg [4:0] arch_r4347;
initial arch_r4347 = 0;
reg [31:0] arch_r4349;
initial arch_r4349 = 0;
reg [31:0] arch_r4350;
initial arch_r4350 = 0;
reg [31:0] arch_r4446;
initial arch_r4446 = 0;
reg [31:0] arch_r4447;
initial arch_r4447 = 0;
reg [31:0] arch_r4448;
initial arch_r4448 = 0;
reg [31:0] arch_r4449;
initial arch_r4449 = 0;
reg [31:0] arch_r4450;
initial arch_r4450 = 0;
reg [31:0] arch_r4451;
initial arch_r4451 = 0;
reg [31:0] arch_r4452;
initial arch_r4452 = 0;
reg [31:0] arch_r4453;
initial arch_r4453 = 0;
reg [31:0] arch_r4454;
initial arch_r4454 = 0;
reg [31:0] arch_r4455;
initial arch_r4455 = 0;
reg [31:0] arch_r4456;
initial arch_r4456 = 0;
reg [31:0] arch_r4457;
initial arch_r4457 = 0;
reg [31:0] arch_r4458;
initial arch_r4458 = 0;
reg [31:0] arch_r4459;
initial arch_r4459 = 0;
reg [31:0] arch_r4460;
initial arch_r4460 = 0;
reg [31:0] arch_r4461;
initial arch_r4461 = 0;
reg [31:0] arch_r4462;
initial arch_r4462 = 0;
reg [31:0] arch_r4463;
initial arch_r4463 = 0;
reg [31:0] arch_r4464;
initial arch_r4464 = 0;
reg [31:0] arch_r4465;
initial arch_r4465 = 0;
reg [31:0] arch_r4466;
initial arch_r4466 = 0;
reg [31:0] arch_r4467;
initial arch_r4467 = 0;
reg [31:0] arch_r4468;
initial arch_r4468 = 0;
reg [31:0] arch_r4469;
initial arch_r4469 = 0;
reg [31:0] arch_r4470;
initial arch_r4470 = 0;
reg [31:0] arch_r4471;
initial arch_r4471 = 0;
reg [31:0] arch_r4473;
initial arch_r4473 = 0;
reg [31:0] arch_r4474;
initial arch_r4474 = 0;
reg [31:0] arch_r4475;
initial arch_r4475 = 0;
reg [31:0] arch_r4476;
initial arch_r4476 = 0;
reg [31:0] arch_r4478;
initial arch_r4478 = 0;
reg [31:0] arch_r4479;
initial arch_r4479 = 0;
reg arch_r4527;
initial arch_r4527 = 0;
reg arch_r4842;
initial arch_r4842 = 0;
reg [31:0] arch_r4891;
initial arch_r4891 = 0;
reg [31:0] arch_r5165;
initial arch_r5165 = 0;
reg arch_r5410;
initial arch_r5410 = 0;
reg arch_r5442;
initial arch_r5442 = 0;
reg [31:0] arch_r5530;
initial arch_r5530 = 0;

// FU c0.int_mul__w26__u15__s12__VDSP1[0]
wire [25:0] fu_c0_int_mul__w26__u15__s12__VDSP1_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(26),
    .A_WIDTH(15),
    .B_WIDTH(12),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(26),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w26__u15__s12__VDSP1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w26__u15__s12__VDSP1_0_ce_drive),
    .din0(fu_c0_int_mul__w26__u15__s12__VDSP1_0_a_drive),
    .din1(12'd1875),
    .dout(fu_c0_int_mul__w26__u15__s12__VDSP1_0_y)
);

// FU c0.int_shift__w4__s4__u2__a5f0p0p1__VLUT4[0]
wire [3:0] fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(4),
    .SHIFT_W(5),
    .OUT_WIDTH(4),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(2),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_ce_drive),
    .sel(2'd1),
    .a(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p0_arm0),
    .shamt({1'b0, 1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_y)
);

// bank_12 (3 words × 5 bits)
wire bank_12_p0_en;
wire bank_12_p0_we;
wire [1:0] bank_12_p0_addr;
wire signed [4:0] bank_12_p0_wdata;
wire signed [4:0] bank_12_p0_rdata;
wire bank_12_p1_en;
wire bank_12_p1_we;
wire [1:0] bank_12_p1_addr;
wire signed [4:0] bank_12_p1_wdata;
wire signed [4:0] bank_12_p1_rdata;
wire bank_12_p2_en;
wire bank_12_p2_we;
wire [1:0] bank_12_p2_addr;
wire signed [4:0] bank_12_p2_wdata;
wire signed [4:0] bank_12_p2_rdata;
wire bank_12_p3_en;
wire [1:0] bank_12_p3_addr = 2'd0;
wire signed [4:0] bank_12_p3_wdata = 5'd0;
wire signed [4:0] bank_12_p3_rdata;
wire bank_12_p4_en;
wire [1:0] bank_12_p4_addr = 2'd1;
wire signed [4:0] bank_12_p4_wdata = 5'd0;
wire signed [4:0] bank_12_p4_rdata;
wire bank_12_p5_en;
wire [1:0] bank_12_p5_addr = 2'd2;
wire signed [4:0] bank_12_p5_wdata = 5'd0;
wire signed [4:0] bank_12_p5_rdata;
wire bank_12_p6_en;
wire bank_12_p6_we;
wire signed [4:0] bank_12_p6_wdata;
wire signed [4:0] bank_12_p6_rdata;
wire bank_12_p7_en;
wire bank_12_p7_we;
wire [1:0] bank_12_p7_addr;
wire signed [4:0] bank_12_p7_wdata;
wire signed [4:0] bank_12_p7_rdata;
wire bank_12_p8_en;
wire bank_12_p8_we;
wire [1:0] bank_12_p8_addr;
wire signed [4:0] bank_12_p8_wdata;
wire signed [4:0] bank_12_p8_rdata;
siderix_kernel__siderix_regfile #(.WORD_W(5), .ADDR_W(2), .DEPTH(3), .PORTS(9), .READ_LATENCY(0), .WRITE_GRANULE_W(5), .READ_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(6), .READ_OFFSETS({32'd6, 32'd6, 32'd6, 32'd6, 32'd5, 32'd4, 32'd3, 32'd2, 32'd1, 32'd0}), .READ_ROWS({2'd2, 2'd1, 2'd0, 2'd2, 2'd1, 2'd0}), .WRITE_FULL({1'd0, 1'd0, 1'd1, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd1}), .WRITE_CONNECTIONS(5), .WRITE_OFFSETS({32'd5, 32'd4, 32'd3, 32'd3, 32'd3, 32'd3, 32'd3, 32'd2, 32'd0, 32'd0}), .WRITE_ROWS({2'd1, 2'd1, 2'd2, 2'd1, 2'd0}), .WRITE_PRIORITIES(2), .PRIORITY_BEFORE({32'd6, 32'd6}), .PRIORITY_AFTER({32'd8, 32'd7}), .PRIORITY_SAME_WORD({1'd0, 1'd0}), .INIT_ENABLE(0)) bank_12 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_12_p8_en, bank_12_p7_en, bank_12_p6_en, bank_12_p5_en, bank_12_p4_en, bank_12_p3_en, bank_12_p2_en, bank_12_p1_en, bank_12_p0_en}),
    .we({bank_12_p8_we, bank_12_p7_we, bank_12_p6_we, 1'd0, 1'd0, 1'd0, bank_12_p2_we, bank_12_p1_we, bank_12_p0_we}),
    .addr({bank_12_p8_addr[1:0], bank_12_p7_addr[1:0], direct_out_b7000001_c0_s680_use_e0_exclude_c0_s680[1:0], bank_12_p5_addr[1:0], bank_12_p4_addr[1:0], bank_12_p3_addr[1:0], bank_12_p2_addr[1:0], bank_12_p1_addr[1:0], bank_12_p0_addr[1:0]}),
    .read_index({2'd0, 2'd0, 2'd0, 2'd0, 2'd0, 2'd0, 2'd0, 2'd0, 2'd0}),
    .be({1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_12_p8_wdata[4:0], bank_12_p7_wdata[4:0], bank_12_p6_wdata[4:0], bank_12_p5_wdata[4:0], bank_12_p4_wdata[4:0], bank_12_p3_wdata[4:0], bank_12_p2_wdata[4:0], bank_12_p1_wdata[4:0], bank_12_p0_wdata[4:0]}),
    .rdata({bank_12_p8_rdata, bank_12_p7_rdata, bank_12_p6_rdata, bank_12_p5_rdata, bank_12_p4_rdata, bank_12_p3_rdata, bank_12_p2_rdata, bank_12_p1_rdata, bank_12_p0_rdata})
);

// bank_17 (32 words × 256 bits)
wire bank_17_p0_en;
wire [4:0] bank_17_p0_addr;
wire signed [255:0] bank_17_p0_wdata;
wire bank_17_p1_en;
wire [4:0] bank_17_p1_addr;
wire signed [255:0] bank_17_p1_rdata;
wire signed [255:0] bank_17_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(256), .ADDR_W(5), .DEPTH(32), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(256), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_17 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_17_p0_en),
    .w_addr(bank_17_p0_addr[4:0]),
    .w_data(bank_17_p0_wdata[255:0]),
    .w_be(1'd1),
    .r_en(bank_17_p1_en),
    .r_addr(bank_17_p1_addr[4:0]),
    .r_data(bank_17_p1_rdata), .r_data_native(bank_17_p1_rdata_native)
);

// bank_21 (32 words × 32 bits)
wire bank_21_p0_en;
wire [4:0] bank_21_p0_addr;
wire signed [31:0] bank_21_p0_wdata;
wire bank_21_p1_en;
wire [4:0] bank_21_p1_addr;
wire signed [31:0] bank_21_p1_rdata;
wire signed [31:0] bank_21_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(5), .DEPTH(32), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_21 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_21_p0_en),
    .w_addr(bank_21_p0_addr[4:0]),
    .w_data(bank_21_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_21_p1_en),
    .r_addr(bank_21_p1_addr[4:0]),
    .r_data(bank_21_p1_rdata), .r_data_native(bank_21_p1_rdata_native)
);

// bank_26 (32 words × 32 bits)
wire bank_26_p0_en;
wire [4:0] bank_26_p0_addr;
wire signed [31:0] bank_26_p0_wdata;
wire bank_26_p1_en;
wire [4:0] bank_26_p1_addr;
wire signed [31:0] bank_26_p1_rdata;
wire signed [31:0] bank_26_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(5), .DEPTH(32), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_26 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_26_p0_en),
    .w_addr(bank_26_p0_addr[4:0]),
    .w_data(bank_26_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_26_p1_en),
    .r_addr(bank_26_p1_addr[4:0]),
    .r_data(bank_26_p1_rdata), .r_data_native(bank_26_p1_rdata_native)
);

// bank_31 (32 words × 256 bits)
wire bank_31_p0_en;
wire [4:0] bank_31_p0_addr;
wire signed [255:0] bank_31_p0_wdata;
wire bank_31_p1_en;
wire [4:0] bank_31_p1_addr;
wire signed [255:0] bank_31_p1_rdata;
wire signed [255:0] bank_31_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(256), .ADDR_W(5), .DEPTH(32), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(256), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_31 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_31_p0_en),
    .w_addr(bank_31_p0_addr[4:0]),
    .w_data(bank_31_p0_wdata[255:0]),
    .w_be(1'd1),
    .r_en(bank_31_p1_en),
    .r_addr(bank_31_p1_addr[4:0]),
    .r_data(bank_31_p1_rdata), .r_data_native(bank_31_p1_rdata_native)
);

// bank_35 (32 words × 256 bits)
wire bank_35_p0_en;
wire [4:0] bank_35_p0_addr;
wire signed [255:0] bank_35_p0_wdata;
wire bank_35_p1_en;
wire [4:0] bank_35_p1_addr;
wire signed [255:0] bank_35_p1_rdata;
wire signed [255:0] bank_35_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(256), .ADDR_W(5), .DEPTH(32), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(256), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_35 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_35_p0_en),
    .w_addr(bank_35_p0_addr[4:0]),
    .w_data(bank_35_p0_wdata[255:0]),
    .w_be(1'd1),
    .r_en(bank_35_p1_en),
    .r_addr(bank_35_p1_addr[4:0]),
    .r_data(bank_35_p1_rdata), .r_data_native(bank_35_p1_rdata_native)
);

// bank_49 (3 words × 5 bits)
wire bank_49_p0_en;
wire bank_49_p0_we;
wire [1:0] bank_49_p0_addr;
wire signed [4:0] bank_49_p0_wdata = store_b1_c0_s706_payload_use_e0;
wire signed [4:0] bank_49_p0_rdata;
wire bank_49_p1_en;
wire bank_49_p1_we;
wire [1:0] bank_49_p1_addr;
wire signed [4:0] bank_49_p1_wdata = store_b1_c0_s709_payload_use_e0;
wire signed [4:0] bank_49_p1_rdata;
wire bank_49_p2_en;
wire bank_49_p2_we;
wire [1:0] bank_49_p2_addr;
wire signed [4:0] bank_49_p2_wdata = store_b1_c0_s712_payload_use_e0;
wire signed [4:0] bank_49_p2_rdata;
wire bank_49_p3_en;
wire signed [4:0] bank_49_p3_wdata = 5'd0;
wire signed [4:0] bank_49_p3_rdata;
siderix_kernel__siderix_regfile #(.WORD_W(5), .ADDR_W(2), .DEPTH(3), .PORTS(4), .READ_LATENCY(0), .WRITE_GRANULE_W(5), .READ_FULL({1'd1, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(0), .READ_OFFSETS({32'd0, 32'd0, 32'd0, 32'd0, 32'd0}), .READ_ROWS(1'b0), .WRITE_FULL({1'd0, 1'd0, 1'd0, 1'd0}), .WRITE_CONNECTIONS(3), .WRITE_OFFSETS({32'd3, 32'd3, 32'd2, 32'd1, 32'd0}), .WRITE_ROWS({2'd2, 2'd1, 2'd0}), .FORWARD_PAIRS(3), .FORWARD_WRITERS({32'd2, 32'd1, 32'd0}), .FORWARD_READERS({32'd3, 32'd3, 32'd3}), .FORWARD_SAME_WORD({1'd0, 1'd0, 1'd0}), .FORWARD_NODES(3), .FORWARD_OLDER({32'd5, 32'd4, 32'd3}), .FORWARD_NEWER({32'd2, 32'd1, 32'd0}), .FORWARD_ROOTS({32'd6, 32'd3, 32'd3, 32'd3}), .FORWARD_BALANCED({1'd0, 1'd0, 1'd0}), .INIT_ENABLE(0)) bank_49 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_49_p3_en, bank_49_p2_en, bank_49_p1_en, bank_49_p0_en}),
    .we({1'd0, bank_49_p2_we, bank_49_p1_we, bank_49_p0_we}),
    .addr({direct_out_b7000001_c0_s680_use_e0_exclude_c0_s680[1:0], bank_49_p2_addr[1:0], bank_49_p1_addr[1:0], bank_49_p0_addr[1:0]}),
    .read_index({2'd0, 2'd0, 2'd0, 2'd0}),
    .be({1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_49_p3_wdata[4:0], bank_49_p2_wdata[4:0], bank_49_p1_wdata[4:0], bank_49_p0_wdata[4:0]}),
    .rdata({bank_49_p3_rdata, bank_49_p2_rdata, bank_49_p1_rdata, bank_49_p0_rdata})
);

wire [255:0] mem_ld_k17_p1_w256u = bank_17_p1_rdata;
wire signed [31:0] mem_ld_k12_p0_w32s = {{27{bank_12_p0_rdata[4]}}, bank_12_p0_rdata};
wire signed [31:0] mem_ld_k12_p1_w32s = {{27{bank_12_p1_rdata[4]}}, bank_12_p1_rdata};
wire signed [31:0] mem_ld_k12_p2_w32s = {{27{bank_12_p2_rdata[4]}}, bank_12_p2_rdata};
wire signed [31:0] mem_ld_k12_p3_w32s = {{27{bank_12_p3_rdata[4]}}, bank_12_p3_rdata};
wire signed [31:0] mem_ld_k12_p4_w32s = {{27{bank_12_p4_rdata[4]}}, bank_12_p4_rdata};
wire signed [31:0] mem_ld_k12_p5_w32s = {{27{bank_12_p5_rdata[4]}}, bank_12_p5_rdata};
wire signed [31:0] mem_ld_k49_p3_w32s = {{27{bank_49_p3_rdata[4]}}, bank_49_p3_rdata};
wire [255:0] mem_ld_k31_p1_w256u = bank_31_p1_rdata;
wire [255:0] mem_ld_k35_p1_w256u = bank_35_p1_rdata;
// Producer-qualified local completion-value registers
reg lreg_b7000001_c0_s7_7;
reg lreg_b7000001_c0_s21_21;
reg lreg_b7000001_c0_s22_22;
reg lreg_b7000001_c0_s25_25;
reg [4:0] lreg_b7000001_c0_s35_35;
reg [255:0] lreg_b7000001_c0_s36_36;
reg [12:0] lreg_b7000001_c0_s44_44;
reg [5:0] lreg_b7000001_c0_s46_46;
reg [5:0] lreg_b7000001_c0_s48_48;
reg lreg_b7000001_c0_s52_52;
reg lreg_b7000001_c0_s53_53;
reg lreg_b7000001_c0_s62_62;
// Packed logical bits, high-to-low:
//   [14:0]
reg [14:0] lreg_b7000001_c0_s175_175;
wire [14:0] lreg_b7000001_c0_s175_175_read_capture_b1_c0_s175_row_read_e2_age2_r0;
reg [14:0] lreg_b7000001_c0_s176_176;
reg lreg_b7000001_c0_s186_186;
reg [7:0] lreg_b7000001_c0_s188_188;
reg lreg_b7000001_c0_s216_216;
reg [31:0] lreg_b7000001_c0_s220_220;
reg [3:0] lreg_b7000001_c0_s225_225;
reg [5:0] lreg_b7000001_c0_s236_236;
reg lreg_b7000001_c0_s241_241;
reg [31:0] lreg_b7000001_c0_s258_258;
reg [16:0] lreg_b7000001_c0_s260_260;
reg lreg_b7000001_c0_s272_272;
reg [5:0] lreg_b7000001_c0_s274_274;
reg [8:0] lreg_b7000001_c0_s279_279;
// Packed logical bits, high-to-low:
//   [16:0]
reg [16:0] lreg_b7000001_c0_s281_281;
reg [31:0] lreg_b7000001_c0_s288_288;
reg [31:0] lreg_b7000001_c0_s299_299;
reg [31:0] lreg_b7000001_c0_s305_305;
reg [31:0] lreg_b7000001_c0_s306_306;
reg [31:0] lreg_b7000001_c0_s307_307;
reg [4:0] lreg_b7000001_c0_s308_308;
reg [29:0] lreg_b7000001_c0_s309_309;
reg [29:0] lreg_b7000001_c0_s310_310;
reg [26:0] lreg_b7000001_c0_s311_311;
// Packed logical bits, high-to-low:
//   [0]
reg lreg_b7000001_c0_s313_313;
reg lreg_b7000001_c0_s314_314;
reg lreg_b7000001_c0_s317_317;
reg lreg_b7000001_c0_s318_318;
reg [31:0] lreg_b7000001_c0_s320_320;
reg [16:0] lreg_b7000001_c0_s321_321;
reg [31:0] lreg_b7000001_c0_s336_336;
reg [7:0] lreg_b7000001_c0_s381_381;
reg lreg_b7000001_c0_s394_394;
reg lreg_b7000001_c0_s395_395;
reg [4:0] lreg_b7000001_c0_s406_406;
reg lreg_b7000001_c0_s408_408;
reg [31:0] lreg_b7000001_c0_s410_410;
reg lreg_b7000001_c0_s413_413;
reg [7:0] lreg_b7000001_c0_s417_417;
reg lreg_b7000001_c0_s420_420;
reg lreg_b7000001_c0_s425_425;
reg lreg_b7000001_c0_s426_426;
reg lreg_b7000001_c0_s428_428;
reg [31:0] lreg_b7000001_c0_s438_438;
reg lreg_b7000001_c0_s442_442;
reg lreg_b7000001_c0_s460_460;
reg lreg_b7000001_c0_s462_462;
reg lreg_b7000001_c0_s466_466;
reg lreg_b7000001_c0_s491_491;
reg lreg_b7000001_c0_s495_495;
reg lreg_b7000001_c0_s511_511;
reg lreg_b7000001_c0_s513_513;
// Packed logical bits, high-to-low:
//   [0]
reg lreg_b7000001_c0_s516_516;
reg lreg_b7000001_c0_s519_519;
reg lreg_b7000001_c0_s525_525;
reg lreg_b7000001_c0_s543_543;
reg lreg_b7000001_c0_s550_550;
reg lreg_b7000001_c0_s552_552;
reg [3:0] lreg_b7000001_c0_s553_553;
reg lreg_b7000001_c0_s557_557;
reg lreg_b7000001_c0_s560_560;
reg lreg_b7000001_c0_s561_561;
reg lreg_b7000001_c0_s562_562;
reg lreg_b7000001_c0_s564_564;
reg [31:0] lreg_b7000001_c0_s573_573;
reg lreg_b7000001_c0_s582_582;
reg [3:0] lreg_b7000001_c0_s590_590;
reg [31:0] lreg_b7000001_c0_s591_591;
reg lreg_b7000001_c0_s598_598;
reg lreg_b7000001_c0_s605_605;
reg lreg_b7000001_c0_s608_608;
reg [31:0] lreg_b7000001_c0_s609_609;
reg [3:0] lreg_b7000001_c0_s610_610;
reg lreg_b7000001_c0_s611_611;
reg [31:0] lreg_b7000001_c0_s615_615;
reg [31:0] lreg_b7000001_c0_s616_616;
reg [31:0] lreg_b7000001_c0_s617_617;
reg [31:0] lreg_b7000001_c0_s618_618;
reg [31:0] lreg_b7000001_c0_s619_619;
reg [31:0] lreg_b7000001_c0_s620_620;
reg [31:0] lreg_b7000001_c0_s621_621;
reg [31:0] lreg_b7000001_c0_s622_622;
reg [31:0] lreg_b7000001_c0_s623_623;
reg lreg_b7000001_c0_s628_628;
reg lreg_b7000001_c0_s631_631;
reg [31:0] lreg_b7000001_c0_s632_632;
reg [2:0] lreg_b7000001_c0_s633_633;
reg lreg_b7000001_c0_s634_634;
reg lreg_b7000001_c0_s637_637;
reg [2:0] lreg_b7000001_c0_s638_638;
reg [3:0] lreg_b7000001_c0_s639_639;
reg [3:0] lreg_b7000001_c0_s640_640;
reg [3:0] lreg_b7000001_c0_s641_641;
reg [31:0] lreg_b7000001_c0_s650_650;
reg lreg_b7000001_c0_s651_651;
reg lreg_b7000001_c0_s652_652;
reg lreg_b7000001_c0_s653_653;
reg [3:0] lreg_b7000001_c0_s655_655;
reg lreg_b7000001_c0_s656_656;
reg lreg_b7000001_c0_s657_657;
reg lreg_b7000001_c0_s658_658;
reg [19:0] lreg_b7000001_c0_s662_662;
reg [23:0] lreg_b7000001_c0_s665_665;
reg lreg_b7000001_c0_s666_666;
reg lreg_b7000001_c0_s670_670;
reg lreg_b7000001_c0_s671_671;
reg lreg_b7000001_c0_s672_672;
reg lreg_b7000001_c0_s677_677;
// Packed logical bits, high-to-low:
//   [0]
reg lreg_b7000001_c0_s678_678;
reg [26:0] lreg_b7000001_c0_s728_728;
reg [31:0] lreg_b7000001_c0_s729_729;
reg [26:0] lreg_b7000001_c0_s730_730;
reg [29:0] lreg_b7000001_c0_s731_731;
reg lreg_b7000001_c1_s11_11;
reg lreg_b7000001_c1_s12_12;
// Packed logical bits, high-to-low:
//   [14:0]
reg [14:0] lreg_b7000001_c1_s13_13;
wire [14:0] lreg_b7000001_c1_s13_13_read_capture_b1_c1_s13_row_read_e3_age2_r0;
reg [31:0] lreg_b7000001_c1_s14_14;
reg lreg_b7000001_c1_s18_18;
reg [16:0] lreg_b7000001_c1_s21_21;
// Packed logical bits, high-to-low:
//   [0]
reg lreg_b7000001_c1_s22_22;
reg lreg_b7000001_c1_s24_24;
reg lreg_b7000001_c1_s25_25;
reg lreg_b7000001_c1_s28_28;
reg [3:0] lreg_b7000001_c1_s30_30;
reg lreg_b7000001_c1_s33_33;
reg [3:0] lreg_b7000001_c1_s35_35;
reg lreg_b7000001_c1_s36_36;
reg lreg_b7000001_c1_s37_37;
reg [31:0] lreg_b7000001_c1_s38_38;
reg [31:0] lreg_b7000001_c1_s39_39;
reg [31:0] lreg_b7000001_c1_s40_40;
reg [31:0] lreg_b7000001_c1_s41_41;
reg [31:0] lreg_b7000001_c1_s42_42;
reg [31:0] lreg_b7000001_c1_s43_43;
reg [31:0] lreg_b7000001_c1_s44_44;
reg lreg_b7000001_c1_s64_64;
reg lreg_b7000001_c1_s65_65;
reg lreg_b7000001_c1_s68_68;
reg [255:0] lreg_b7000001_c2_s0_0;
// Packed logical bits, high-to-low:
//   [14:0]
reg [14:0] lreg_b7000001_c2_s2_2;
wire [14:0] lreg_b7000001_c2_s2_2_read_capture_b1_c2_s2_row_read_e4_age2_r0;
reg lreg_b7000001_c2_s8_8;
reg lreg_b7000001_c2_s14_14;
reg [29:0] lreg_b7000001_c2_s28_28;
reg lreg_b7000001_c2_s31_31;
reg [26:0] lreg_b7000001_c2_s38_38;
reg [31:0] lreg_b7000001_c2_s39_39;
reg lreg_b7000001_c2_s46_46;
reg lreg_b7000001_c2_s56_56;
reg lreg_b7000001_c2_s62_62;
reg lreg_b7000001_c2_s74_74;
reg lreg_b7000001_c2_s80_80;
reg lreg_b7000001_c2_s81_81;
reg lreg_b7000001_c2_s83_83;
reg lreg_b7000001_c2_s85_85;
reg lreg_b7000001_c2_s93_93;
reg lreg_b7000001_c2_s94_94;
reg lreg_b7000001_c2_s99_99;
reg lreg_b7000001_c2_s100_100;
reg lreg_b7000001_c2_s106_106;
reg lreg_b7000001_c2_s108_108;
reg [3:0] lreg_b7000001_c2_s109_109;
reg [3:0] lreg_b7000001_c2_s111_111;
reg lreg_b7000001_c2_s112_112;
reg lreg_b7000001_c2_s113_113;
reg lreg_b7000001_c2_s114_114;
reg lreg_b7000001_c2_s115_115;
reg [3:0] lreg_b7000001_c2_s117_117;
reg lreg_b7000001_c2_s120_120;
reg lreg_b7000001_c3_s9_9;
reg [31:0] lreg_b7000001_c3_s22_22;
reg lreg_b7000001_c3_s29_29;
reg lreg_b7000001_c3_s36_36;
reg [31:0] lreg_b7000001_c3_s40_40;
reg [31:0] lreg_b7000001_c3_s46_46;
reg [2:0] lreg_b7000001_c3_s59_59;
reg lreg_b7000001_c3_s66_66;
reg lreg_b7000001_c3_s67_67;
reg [31:0] lreg_b7000001_c3_s68_68;
reg lreg_b7000001_c3_s71_71;
reg [31:0] lreg_b7000001_c3_s76_76;
reg [31:0] lreg_b7000001_c3_s80_80;
reg [2:0] lreg_b7000001_c3_s89_89;
reg [3:0] lreg_b7000001_c3_s96_96;
reg lreg_b7000001_c3_s111_111;
reg lreg_b7000001_c3_s121_121;
reg lreg_b7000001_c3_s125_125;
reg lreg_b7000001_c3_s129_129;
reg lreg_b7000001_c4_s6_6;
reg [9:0] lreg_b7000001_c4_s15_15;
reg [9:0] lreg_b7000001_c4_s16_16;
reg [18:0] lreg_b7000001_c4_s18_18;
reg [18:0] lreg_b7000001_c4_s20_20;
reg [30:0] lreg_b7000001_c4_s24_24;
reg [30:0] lreg_b7000001_c4_s29_29;
reg lreg_b7000001_c4_s30_30;
reg lreg_b7000001_c4_s73_73;
reg lreg_b7000001_c4_s79_79;
reg [4:0] lreg_b7000001_c4_s93_93;
reg lreg_b7000001_c4_s94_94;
reg lreg_b7000001_c4_s95_95;
reg [4:0] lreg_b7000001_c4_s118_118;
reg lreg_b7000001_c4_s123_123;
reg lreg_b7000001_c4_s130_130;
reg lreg_b7000001_c4_s131_131;
reg lreg_b7000001_c4_s173_173;
reg [31:0] lreg_b7000001_c4_s174_174;
reg lreg_b7000001_c4_s175_175;
reg [1:0] lreg_b7000001_c5_s26_26;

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
assign stream_pin_endpoint0_field5 = stream_pin_endpoint0_ingress5;
assign stream_pin_endpoint0_field6 = stream_pin_endpoint0_ingress6;
assign stream_pin_endpoint0_field7 = stream_pin_endpoint0_ingress7;
assign stream_pin_endpoint2_available = stream_pin_endpoint2_peer;
assign stream_pin_endpoint2_handshake = endpoint2_handshake;
assign stream_pin_endpoint2_consume = endpoint2_handshake;
assign stream_pin_endpoint2_drained = 1'd1;
assign stream_pin_endpoint2_valid = stream_pin_endpoint2_peer;
assign stream_pin_endpoint2_ready = endpoint2_ready;
assign stream_pin_endpoint2_field0 = stream_pin_endpoint2_ingress0;
assign stream_pin_endpoint2_field1 = stream_pin_endpoint2_ingress1;
assign stream_pin_endpoint2_field2 = stream_pin_endpoint2_ingress2;
assign stream_pin_endpoint2_field3 = stream_pin_endpoint2_ingress3;
assign stream_pin_endpoint2_field4 = stream_pin_endpoint2_ingress4;
assign stream_pin_endpoint2_field5 = stream_pin_endpoint2_ingress5;
assign stream_pin_endpoint2_field6 = stream_pin_endpoint2_ingress6;
assign stream_pin_endpoint2_field7 = stream_pin_endpoint2_ingress7;
assign stream_pin_endpoint2_field8 = stream_pin_endpoint2_ingress8;
assign stream_pin_endpoint2_field9 = stream_pin_endpoint2_ingress9;
assign stream_pin_endpoint2_field10 = stream_pin_endpoint2_ingress10;
assign stream_pin_endpoint2_field11 = stream_pin_endpoint2_ingress11;
assign stream_pin_endpoint2_field12 = stream_pin_endpoint2_ingress12;
assign stream_pin_endpoint2_field13 = stream_pin_endpoint2_ingress13;
assign stream_pin_endpoint2_field14 = stream_pin_endpoint2_ingress14;
assign stream_pin_endpoint2_field15 = stream_pin_endpoint2_ingress15;
assign stream_pin_endpoint2_field16 = stream_pin_endpoint2_ingress16;
assign stream_pin_endpoint2_field17 = stream_pin_endpoint2_ingress17;
assign stream_pin_endpoint2_field18 = stream_pin_endpoint2_ingress18;
assign stream_pin_endpoint2_field19 = stream_pin_endpoint2_ingress19;
assign stream_pin_endpoint2_field20 = stream_pin_endpoint2_ingress20;
assign stream_pin_endpoint2_field21 = stream_pin_endpoint2_ingress21;
assign stream_pin_endpoint2_field22 = stream_pin_endpoint2_ingress22;
assign stream_pin_endpoint2_field23 = stream_pin_endpoint2_ingress23;
assign stream_pin_endpoint2_field24 = stream_pin_endpoint2_ingress24;
assign stream_pin_endpoint2_field25 = stream_pin_endpoint2_ingress25;
assign stream_pin_endpoint2_field26 = stream_pin_endpoint2_ingress26;
assign stream_pin_endpoint8_available = stream_pin_endpoint8_peer;
assign stream_pin_endpoint8_handshake = endpoint8_handshake;
assign stream_pin_endpoint8_consume = endpoint8_handshake;
assign stream_pin_endpoint8_drained = 1'd1;
assign stream_pin_endpoint8_valid = stream_pin_endpoint8_peer;
assign stream_pin_endpoint8_ready = endpoint8_ready;
assign stream_pin_endpoint8_field0 = stream_pin_endpoint8_ingress0;
assign stream_pin_endpoint8_field1 = stream_pin_endpoint8_ingress1;
assign stream_pin_endpoint9_available = stream_pin_endpoint9_peer;
assign stream_pin_endpoint9_handshake = endpoint9_handshake;
assign stream_pin_endpoint9_consume = endpoint9_handshake;
assign stream_pin_endpoint9_drained = 1'd1;
assign stream_pin_endpoint9_valid = stream_pin_endpoint9_peer;
assign stream_pin_endpoint9_ready = endpoint9_ready;
assign stream_pin_endpoint9_field0 = stream_pin_endpoint9_ingress0;
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = 1'd0;
assign stream_pin_endpoint1_quota = 1'd0;
assign stream_pin_endpoint1_enqueue = stream_offer_b1_c0_p1;
assign stream_pin_endpoint1_release = endpoint1_release;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_payload_b1_c0_p1_r0_f0;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = 1'd0;
assign stream_pin_endpoint3_quota = 1'd0;
assign stream_pin_endpoint3_enqueue = stream_offer_b1_c0_p3;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_field0 = stream_payload_b1_c0_p3_r0_f0;
assign stream_pin_endpoint3_field1 = stream_payload_b1_c0_p3_r0_f1;
assign stream_pin_endpoint3_field2 = stream_payload_b1_c0_p3_r0_f2;
assign stream_pin_endpoint3_field3 = stream_payload_b1_c0_p3_r0_f3;
assign stream_pin_endpoint3_field4 = stream_payload_b1_c0_p3_r0_f4;
assign stream_pin_endpoint3_field5 = stream_payload_b1_c0_p3_r0_f5;
assign stream_pin_endpoint3_field6 = stream_payload_b1_c0_p3_r0_f6;
assign stream_pin_endpoint3_field7 = stream_payload_b1_c0_p3_r0_f7;
assign stream_pin_endpoint3_field8 = stream_payload_b1_c0_p3_r0_f8;
assign stream_pin_endpoint3_field9 = stream_payload_b1_c0_p3_r0_f9;
assign stream_pin_endpoint4_consume = 1'd0;
assign stream_pin_endpoint4_ready = 1'd0;
assign stream_pin_endpoint4_reserved = 1'd0;
assign stream_pin_endpoint4_quota = 1'd0;
assign stream_pin_endpoint4_enqueue = stream_offer_b1_c0_p4;
assign stream_pin_endpoint4_release = endpoint4_release;
assign stream_pin_endpoint4_publication = 1'd1;
assign stream_pin_endpoint4_field0 = stream_payload_b1_c0_p4_r0_f0;
assign stream_pin_endpoint4_field1 = stream_payload_b1_c0_p4_r0_f1;
assign stream_pin_endpoint4_field2 = stream_payload_b1_c0_p4_r0_f2;
assign stream_pin_endpoint4_field3 = stream_payload_b1_c0_p4_r0_f3;
assign stream_pin_endpoint4_field4 = stream_payload_b1_c0_p4_r0_f4;
assign stream_pin_endpoint4_field5 = stream_payload_b1_c0_p4_r0_f5;
assign stream_pin_endpoint4_field6 = stream_payload_b1_c0_p4_r0_f6;
assign stream_pin_endpoint4_field7 = stream_payload_b1_c0_p4_r0_f7;
assign stream_pin_endpoint4_field8 = direct_out_b7000001_c0_s727_use_e0_exclude_c0_s727;
assign stream_pin_endpoint4_field9 = direct_out_b7000001_c0_s723_use_e0_exclude_c0_s723;
assign stream_pin_endpoint5_consume = 1'd0;
assign stream_pin_endpoint5_ready = 1'd0;
assign stream_pin_endpoint5_reserved = 1'd0;
assign stream_pin_endpoint5_quota = 1'd0;
assign stream_pin_endpoint5_enqueue = stream_offer_b1_c0_p5;
assign stream_pin_endpoint5_release = endpoint5_release;
assign stream_pin_endpoint5_publication = 1'd1;
assign stream_pin_endpoint5_field0 = direct_out_b7000001_c0_s693_use_e0_exclude_c0_s693;
assign stream_pin_endpoint5_field1 = direct_out_b7000001_c0_s718_use_e0_exclude_c0_s718;
assign stream_pin_endpoint5_field2 = direct_out_b7000001_c0_s691_use_e0_exclude_c0_s691;
assign stream_pin_endpoint5_field3 = direct_out_b7000001_c0_s690_use_e0_exclude_c0_s690;
assign stream_pin_endpoint5_field4 = direct_out_b7000001_c0_s694_use_e0_exclude_c0_s694;
assign stream_pin_endpoint5_field5 = 32'd0;
assign stream_pin_endpoint5_field6 = 32'd0;
assign stream_pin_endpoint5_field7 = 32'd0;
assign stream_pin_endpoint6_consume = 1'd0;
assign stream_pin_endpoint6_ready = 1'd0;
assign stream_pin_endpoint6_reserved = 1'd0;
assign stream_pin_endpoint6_quota = 1'd0;
assign stream_pin_endpoint6_enqueue = stream_offer_b1_c0_p6;
assign stream_pin_endpoint6_release = 1'd0;
assign stream_pin_endpoint6_publication = 1'd1;
assign stream_pin_endpoint6_field0 = stream_payload_b1_c0_p6_r0_f0;
assign stream_pin_endpoint6_field1 = stream_payload_b1_c0_p6_r0_f1;
assign stream_pin_endpoint6_field2 = stream_payload_b1_c0_p6_r0_f2;
assign stream_pin_endpoint6_field3 = stream_payload_b1_c0_p6_r0_f3;
assign stream_pin_endpoint6_field4 = stream_payload_b1_c0_p6_r0_f4;
assign stream_pin_endpoint6_field5 = stream_payload_b1_c0_p6_r0_f5;
assign stream_pin_endpoint6_field6 = stream_payload_b1_c0_p6_r0_f6;
assign stream_pin_endpoint6_field7 = stream_payload_b1_c0_p6_r0_f7;
assign stream_pin_endpoint6_field8 = stream_payload_b1_c0_p6_r0_f8;
assign stream_pin_endpoint6_field9 = stream_payload_b1_c0_p6_r0_f9;
assign stream_pin_endpoint6_field10 = stream_payload_b1_c0_p6_r0_f10;
assign stream_pin_endpoint6_field11 = stream_payload_b1_c0_p6_r0_f11;
assign stream_pin_endpoint6_field12 = stream_payload_b1_c0_p6_r0_f12;
assign stream_pin_endpoint6_field13 = stream_payload_b1_c0_p6_r0_f13;
assign stream_pin_endpoint6_field14 = stream_payload_b1_c0_p6_r0_f14;
assign stream_pin_endpoint6_field15 = stream_payload_b1_c0_p6_r0_f15;
assign stream_pin_endpoint6_field16 = stream_payload_b1_c0_p6_r0_f16;
assign stream_pin_endpoint6_field17 = stream_payload_b1_c0_p6_r0_f17;
assign stream_pin_endpoint7_consume = 1'd0;
assign stream_pin_endpoint7_ready = 1'd0;
assign stream_pin_endpoint7_reserved = 1'd0;
assign stream_pin_endpoint7_quota = 1'd0;
assign stream_pin_endpoint7_enqueue = endpoint7_enqueue;
assign stream_pin_endpoint7_release = 1'd0;
assign stream_pin_endpoint7_publication = 1'd1;
assign stream_pin_endpoint7_field0 = stream_enqueue_p7_field0;
assign stream_pin_endpoint7_field1 = stream_enqueue_p7_field1;
assign stream_pin_endpoint7_field2 = stream_enqueue_p7_field2;
assign stream_pin_endpoint7_field3 = stream_enqueue_p7_field3;
assign stream_pin_endpoint7_field4 = stream_enqueue_p7_field4;
assign direct_out_b7000001_c0_s10_use_e0_exclude_c0_s10 = {{4{1'b0}}, arch_r4135};
assign direct_out_b7000001_c0_s25_use_e0_exclude_c0_s25 = (!arch_r4189);
assign direct_out_b7000001_c0_s58_use_e0_exclude_c0_s58 = mem_ld_k12_p0_w32s[4:0];
assign direct_out_b7000001_c0_s24_use_e0_exclude_c0_s24 = (arch_r4133 & direct_out_b7000001_c0_s23_use_e0_exclude_c0_s23);
assign direct_out_b7000001_c1_s0_use_e1_exclude_c1_s0 = (lreg_b7000001_c0_s44_44 + {{7{1'b0}}, lreg_b7000001_c0_s46_46});
wire [16:0] direct_out_b7000001_c1_s4_use_e1_exclude_c1_s4 = (direct_out_b7000001_c1_s3_use_e1_exclude_c1_s3 + {{11{1'b0}}, lreg_b7000001_c0_s48_48});
wire direct_out_b7000001_c1_s5_use_e1_exclude_c1_s5 = ($unsigned({{15{1'b0}}, direct_out_b7000001_c1_s4_use_e1_exclude_c1_s4}) == $unsigned(arch_r4158));
wire [31:0] direct_out_b7000001_c1_s6_use_e1_exclude_c1_s6 = ({{31{1'b0}}, lreg_b7000001_c0_s52_52} & {{31{1'b0}}, direct_out_b7000001_c1_s5_use_e1_exclude_c1_s5});
assign direct_out_b7000001_c1_s7_use_e1_exclude_c1_s7 = (direct_out_b7000001_c1_s6_use_e1_exclude_c1_s6[0] & lreg_b7000001_c0_s53_53);
assign direct_out_b7000001_c1_s11_use_e1_exclude_c1_s11 = (direct_out_b7000001_c1_s7_use_e1_exclude_c1_s7 & lreg_b7000001_c0_s7_7);
wire direct_out_b7000001_c1_s9_use_e1_exclude_c1_s9 = (direct_out_b7000001_c1_s8_use_e1_exclude_c1_s8 & lreg_b7000001_c0_s7_7);
assign direct_out_b7000001_c1_s10_use_e1_exclude_c1_s10 = (lreg_b7000001_c0_s22_22 | direct_out_b7000001_c1_s9_use_e1_exclude_c1_s9);
assign direct_out_b7000001_c0_s214_use_e0_exclude_c0_s214 = mem_ld_k12_p2_w32s[4:0];
assign direct_out_b7000001_c0_s166_use_e0_exclude_c0_s166 = (!(|{{28{1'b0}}, arch_r4098}));
assign direct_out_b7000001_c0_s132_use_e0_exclude_c0_s132 = ($unsigned({{28{1'b0}}, arch_r4098}) == $unsigned(32'd11));
assign direct_out_b7000001_c0_s131_use_e0_exclude_c0_s131 = ($unsigned({{28{1'b0}}, arch_r4098}) == $unsigned(32'd10));
assign direct_out_b7000001_c0_s141_use_e0_exclude_c0_s141 = ($unsigned({{28{1'b0}}, arch_r4098}) == $unsigned(32'd9));
assign direct_out_b7000001_c0_s136_use_e0_exclude_c0_s136 = ($unsigned({{28{1'b0}}, arch_r4098}) == $unsigned(32'd4));
assign direct_out_b7000001_c0_s144_use_e0_exclude_c0_s144 = ($unsigned({{28{1'b0}}, arch_r4098}) == $unsigned(32'd5));
assign direct_out_b7000001_c0_s134_use_e0_exclude_c0_s134 = ($unsigned({{28{1'b0}}, arch_r4098}) == $unsigned(32'd6));
assign direct_out_b7000001_c0_s138_use_e0_exclude_c0_s138 = ($unsigned({{28{1'b0}}, arch_r4098}) == $unsigned(32'd7));
assign direct_out_b7000001_c0_s128_use_e0_exclude_c0_s128 = (|{{28{1'b0}}, arch_r4098});
assign direct_out_b7000001_c0_s66_use_e0_exclude_c0_s66 = (arch_r4181 >> 30);
assign initial_r4111_read = (blk7000001_r0_first ? in_param_0 : arch_r4111);
assign direct_out_b7000001_c0_s69_use_e0_exclude_c0_s69 = (direct_out_b7000001_c0_s67_use_e0_exclude_c0_s67 ? initial_r4111_read : arch_r4183);
assign direct_out_b7000001_c0_s26_use_e0_exclude_c0_s26 = arch_r4181[3:0];
assign direct_out_b7000001_c0_s78_use_e0_exclude_c0_s78 = (!(|{{29{1'b0}}, arch_r4180}));
assign direct_out_b7000001_c0_s89_use_e0_exclude_c0_s89 = (|{{29{1'b0}}, arch_r4180});
assign direct_out_b7000001_c0_s32_use_e0_exclude_c0_s32 = (arch_r4181[30:0] & 31'd1073741824);
assign direct_out_b7000001_c0_s84_use_e0_exclude_c0_s84 = ({{1{1'b0}}, arch_r4098} + 5'd31);
assign direct_out_b7000001_c0_s193_use_e0_exclude_c0_s193 = mem_ld_k12_p1_w32s[4:0];
assign direct_out_b7000001_c0_s196_use_e0_exclude_c0_s196 = (direct_out_b7000001_c0_s195_use_e0_exclude_c0_s195 & arch_r4133);
assign direct_out_b7000001_c0_s170_use_e0_exclude_c0_s170 = (direct_out_b7000001_c0_s168_use_e0_exclude_c0_s168 | arch_r4140);
assign direct_out_b7000001_c0_s555_use_e0_exclude_c0_s555 = (direct_out_b7000001_c0_s535_use_e0_exclude_c0_s535 ? stream_capture_b1_c0_p1_offer_credit : 1'd0);
assign direct_out_b7000001_c0_s326_use_e0_exclude_c0_s326 = (!arch_r4137);
assign direct_out_b7000001_c0_s492_use_e0_exclude_c0_s492 = arch_r4161;
assign direct_out_b7000001_c0_s523_use_e0_exclude_c0_s523 = (direct_out_b7000001_c0_s501_use_e0_exclude_c0_s501 ? stream_capture_b1_c0_p3_offer_credit : 1'd0);
assign direct_out_b7000001_c0_s0_use_e0_exclude_c0_s0 = {{5{1'b0}}, arch_r4138};
assign direct_out_b7000001_c0_s378_use_e0_exclude_c0_s378 = ({{1{1'b0}}, arch_r4138} + 4'd14);
assign direct_out_b7000001_c0_s606_use_e0_exclude_c0_s606 = (direct_out_b7000001_c0_s583_use_e0_exclude_c0_s583 ? stream_capture_b1_c0_p4_offer_credit : 1'd0);
assign direct_out_b7000001_c0_s567_use_e0_exclude_c0_s567 = (!arch_r4120);
assign direct_out_b7000001_c0_s601_use_e0_exclude_c0_s601 = (direct_out_b7000001_c0_s600_use_e0_exclude_c0_s600 ? stream_capture_b1_c0_p5_offer_credit : 1'd0);
assign direct_out_b7000001_c0_s511_use_e0_exclude_c0_s511 = arch_r4189;
assign direct_out_b7000001_c0_s512_use_e0_exclude_c0_s512 = (direct_out_b7000001_c0_s511_use_e0_exclude_c0_s511 ? stream_capture_b1_c0_p6_offer_credit : 1'd0);
assign direct_out_b7000001_c5_s0_use_e5_exclude_c5_s0 = (lreg_b7000001_c0_s272_272 ? stream_capture_b1_c5_p7_offer_credit : 1'd0);
assign direct_out_b7000001_c5_s2_use_e5_exclude_c5_s2 = (lreg_b7000001_c0_s272_272 & direct_out_b7000001_c5_s0_use_e5_exclude_c5_s0);
assign direct_out_b7000001_c6_s3_use_e6_exclude_c6_s3 = (lreg_b7000001_c2_s99_99 ? stream_capture_b1_c6_p7_offer_credit : 1'd0);
assign direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 = (direct_out_b7000001_c6_s3_use_e6_exclude_c6_s3 & lreg_b7000001_c2_s99_99);
assign blk7000001_r0_c1_commit = (blk7000001_r0_c1_active & stream_capture_b1_c1_p0_ready_r0);
wire blk7000001_r0_step = (blk7000001_r0_live & ((!blk7000001_r0_c1_active) | stream_capture_b1_c1_p0_ready_r0));
assign direct_out_b7000001_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{31{1'b0}}, arch_r4157}) == $unsigned(32'd1));
assign direct_out_b7000001_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{31{1'b0}}, arch_r4159}) != $unsigned(32'd1));
assign direct_out_b7000001_c0_s6_use_e0_exclude_c0_s6 = (|arch_r4097);
assign direct_out_b7000001_c0_s20_use_e0_exclude_c0_s20 = (!(|arch_r4097));
wire [4:0] direct_out_b7000001_c0_s35_use_e0_exclude_c0_s35 = arch_r4158[4:0];
assign direct_out_b7000001_c0_s36_use_e0_exclude_c0_s36 = (direct_out_b7000001_c0_s7_use_e0_exclude_c0_s7 ? mem_ld_k17_p1_w256u : 256'd0);
assign direct_out_b7000001_c0_s49_use_e0_exclude_c0_s49 = (direct_out_b7000001_c0_s7_use_e0_exclude_c0_s7 ? bank_21_p1_rdata : 32'd0);
wire direct_out_b7000001_c0_s52_use_e0_exclude_c0_s52 = ($unsigned({{2{1'b0}}, direct_out_b7000001_c0_s50_use_e0_exclude_c0_s50}) == $unsigned(arch_r4229));
assign direct_out_b7000001_c0_s174_use_e0_exclude_c0_s174 = arch_r4184[14:0];
wire [14:0] direct_out_b7000001_c0_s176_use_e0_exclude_c0_s176 = arch_r4105[14:0];
assign direct_out_b7000001_c0_s179_use_e0_exclude_c0_s179 = arch_r4141[7:0];
assign direct_out_b7000001_c0_s181_use_e0_exclude_c0_s181 = (arch_r4139 >> 24);
assign direct_out_b7000001_c0_s188_use_e0_exclude_c0_s188 = arch_r4124[7:0];
assign direct_out_b7000001_c0_s191_use_e0_exclude_c0_s191 = (arch_r4158 - {{15{1'b0}}, arch_r4150});
assign direct_out_b7000001_c0_s217_use_e0_exclude_c0_s217 = ($unsigned(arch_r4158) < $unsigned({{15{1'b0}}, arch_r4150}));
assign direct_out_b7000001_c0_s222_use_e0_exclude_c0_s222 = (arch_r4139 >> 18);
assign direct_out_b7000001_c0_s224_use_e0_exclude_c0_s224 = (arch_r4125 >> 24);
assign direct_out_b7000001_c0_s228_use_e0_exclude_c0_s228 = (arch_r4106 - arch_r4128);
assign direct_out_b7000001_c0_s231_use_e0_exclude_c0_s231 = (arch_r4158 + 32'd1);
assign direct_out_b7000001_c0_s235_use_e0_exclude_c0_s235 = (arch_r4125 >> 18);
assign direct_out_b7000001_c0_s244_use_e0_exclude_c0_s244 = (arch_r4139 >> 12);
assign direct_out_b7000001_c0_s247_use_e0_exclude_c0_s247 = arch_r4159;
assign direct_out_b7000001_c0_s251_use_e0_exclude_c0_s251 = arch_r4112[8:0];
assign direct_out_b7000001_c0_s253_use_e0_exclude_c0_s253 = ({{31{1'b0}}, arch_r4137} & {{31{1'b0}}, arch_r4157});
assign direct_out_b7000001_c0_s262_use_e0_exclude_c0_s262 = (arch_r4133 & direct_out_b7000001_c0_s261_use_e0_exclude_c0_s261);
assign direct_out_b7000001_c0_s266_use_e0_exclude_c0_s266 = (!arch_r4133);
assign direct_out_b7000001_c0_s270_use_e0_exclude_c0_s270 = arch_r4182[7:0];
assign direct_out_b7000001_c0_s273_use_e0_exclude_c0_s273 = (arch_r4125 >> 12);
assign direct_out_b7000001_c0_s275_use_e0_exclude_c0_s275 = (arch_r4181 >> 24);
assign direct_out_b7000001_c0_s282_use_e0_exclude_c0_s282 = (arch_r4123 >> 10);
assign direct_out_b7000001_c0_s286_use_e0_exclude_c0_s286 = (arch_r4181 >> 18);
assign direct_out_b7000001_c0_s288_use_e0_exclude_c0_s288 = (arch_r4097 + 32'd4294967295);
assign direct_out_b7000001_c0_s296_use_e0_exclude_c0_s296 = (arch_r4125 >> 10);
assign direct_out_b7000001_c0_s299_use_e0_exclude_c0_s299 = ({{2{arch_r4229[29]}}, arch_r4229[29:0]} << 2);
assign direct_out_b7000001_c0_s300_use_e0_exclude_c0_s300 = arch_r4123[9:0];
assign direct_out_b7000001_c0_s301_use_e0_exclude_c0_s301 = (arch_r4124 >> 1);
wire [31:0] direct_out_b7000001_c0_s306_use_e0_exclude_c0_s306 = ({{27{1'b0}}, arch_r4160} | {{7{1'b0}}, direct_out_b7000001_c0_s295_use_e0_exclude_c0_s295});
wire [4:0] direct_out_b7000001_c0_s308_use_e0_exclude_c0_s308 = arch_r4129;
wire [29:0] direct_out_b7000001_c0_s309_use_e0_exclude_c0_s309 = {{25{1'b0}}, arch_r4149};
wire [29:0] direct_out_b7000001_c0_s310_use_e0_exclude_c0_s310 = {{25{1'b0}}, arch_r4160};
wire [26:0] direct_out_b7000001_c0_s311_use_e0_exclude_c0_s311 = {{22{1'b0}}, arch_r4160};
assign direct_out_b7000001_c0_s315_use_e0_exclude_c0_s315 = (arch_r4181 >> 12);
wire [31:0] direct_out_b7000001_c0_s320_use_e0_exclude_c0_s320 = (in_param_1 + arch_r4106);
wire direct_out_b7000001_c0_s322_use_e0_exclude_c0_s322 = (!(|arch_r4136));
assign direct_out_b7000001_c0_s324_use_e0_exclude_c0_s324 = (arch_r4133 & direct_out_b7000001_c0_s322_use_e0_exclude_c0_s322);
wire [31:0] direct_out_b7000001_c0_s336_use_e0_exclude_c0_s336 = (arch_r4185 - arch_r4106);
assign direct_out_b7000001_c0_s341_use_e0_exclude_c0_s341 = ($unsigned({{29{1'b0}}, arch_r4180}) != $unsigned(32'd3));
assign direct_out_b7000001_c0_s346_use_e0_exclude_c0_s346 = (arch_r4186 ^ arch_r4103);
assign direct_out_b7000001_c0_s349_use_e0_exclude_c0_s349 = (direct_out_b7000001_c0_s342_use_e0_exclude_c0_s342 ? arch_r4182 : initial_r4111_read);
wire [31:0] initial_r4100_read = (blk7000001_r0_first ? in_param_0 : arch_r4100);
assign direct_out_b7000001_c0_s350_use_e0_exclude_c0_s350 = (direct_out_b7000001_c0_s342_use_e0_exclude_c0_s342 ? initial_r4100_read : arch_r4182);
assign direct_out_b7000001_c0_s351_use_e0_exclude_c0_s351 = (arch_r4182 ^ arch_r4101);
assign direct_out_b7000001_c0_s353_use_e0_exclude_c0_s353 = (arch_r4181 ^ arch_r4099);
assign direct_out_b7000001_c0_s358_use_e0_exclude_c0_s358 = ($unsigned({{27{1'b0}}, arch_r4160}) != $unsigned({{27{1'b0}}, arch_r4110}));
assign direct_out_b7000001_c0_s362_use_e0_exclude_c0_s362 = (direct_out_b7000001_c0_s342_use_e0_exclude_c0_s342 ? arch_r4107 : arch_r4184);
assign direct_out_b7000001_c0_s365_use_e0_exclude_c0_s365 = (direct_out_b7000001_c0_s342_use_e0_exclude_c0_s342 ? arch_r4108 : arch_r4183);
assign direct_out_b7000001_c0_s368_use_e0_exclude_c0_s368 = arch_r4172[3:0];
assign direct_out_b7000001_c0_s370_use_e0_exclude_c0_s370 = (direct_out_b7000001_c0_s342_use_e0_exclude_c0_s342 ? arch_r4187 : arch_r4112);
assign direct_out_b7000001_c0_s380_use_e0_exclude_c0_s380 = (direct_out_b7000001_c0_s342_use_e0_exclude_c0_s342 ? arch_r4106 : arch_r4187);
wire [7:0] direct_out_b7000001_c0_s381_use_e0_exclude_c0_s381 = arch_r4152;
assign direct_out_b7000001_c0_s384_use_e0_exclude_c0_s384 = (arch_r4174 >> 10);
wire [31:0] direct_out_b7000001_c0_s410_use_e0_exclude_c0_s410 = (arch_r4097 + 32'd1);
assign direct_out_b7000001_c0_s412_use_e0_exclude_c0_s412 = ({{29{1'b0}}, arch_r4180} & 32'd4294967294);
wire [7:0] direct_out_b7000001_c0_s417_use_e0_exclude_c0_s417 = arch_r4152;
wire direct_out_b7000001_c0_s425_use_e0_exclude_c0_s425 = (|{{30{1'b0}}, arch_r4109});
wire direct_out_b7000001_c0_s426_use_e0_exclude_c0_s426 = ($unsigned(arch_r4102) == $unsigned(arch_r4187));
wire [31:0] direct_out_b7000001_c0_s433_use_e0_exclude_c0_s433 = ({{21{arch_r4114[10]}}, arch_r4114} << 1);
wire [31:0] direct_out_b7000001_c0_s438_use_e0_exclude_c0_s438 = (arch_r4136 + 32'd4294967295);
assign direct_out_b7000001_c0_s439_use_e0_exclude_c0_s439 = (arch_r4121 - arch_r4106);
assign direct_out_b7000001_c0_s441_use_e0_exclude_c0_s441 = (arch_r4181 >> 4);
assign direct_out_b7000001_c0_s442_use_e0_exclude_c0_s442 = ($unsigned({{31{1'b0}}, arch_r4120}) == $unsigned(32'd1));
wire direct_out_b7000001_c0_s450_use_e0_exclude_c0_s450 = ($unsigned({{30{1'b0}}, arch_r4113}) == $unsigned(32'd2));
wire [31:0] direct_out_b7000001_c0_s451_use_e0_exclude_c0_s451 = (direct_out_b7000001_c0_s450_use_e0_exclude_c0_s450 ? direct_out_b7000001_c0_s433_use_e0_exclude_c0_s433 : {{21{arch_r4114[10]}}, arch_r4114});
assign direct_out_b7000001_c0_s453_use_e0_exclude_c0_s453 = ($unsigned(arch_r4121) < $unsigned(arch_r4106));
wire direct_out_b7000001_c0_s462_use_e0_exclude_c0_s462 = (!arch_r4151);
assign direct_out_b7000001_c0_s465_use_e0_exclude_c0_s465 = arch_r4117[2:0];
assign direct_out_b7000001_c0_s466_use_e0_exclude_c0_s466 = ($unsigned({{31{1'b0}}, arch_r4120}) != $unsigned(32'd1));
wire [3:0] direct_out_b7000001_c0_s469_use_e0_exclude_c0_s469 = (arch_r4140 ? 4'd8 : 4'd4);
assign direct_out_b7000001_c0_s470_use_e0_exclude_c0_s470 = (direct_out_b7000001_c0_s454_use_e0_exclude_c0_s454 ? direct_out_b7000001_c0_s469_use_e0_exclude_c0_s469 : arch_r4135);
wire direct_out_b7000001_c0_s491_use_e0_exclude_c0_s491 = (!(|{{30{1'b0}}, arch_r4109}));
wire direct_out_b7000001_c0_s495_use_e0_exclude_c0_s495 = ($unsigned({{30{1'b0}}, arch_r4109}) != $unsigned(32'd3));
wire direct_out_b7000001_c0_s525_use_e0_exclude_c0_s525 = ($unsigned({{30{1'b0}}, arch_r4109}) == $unsigned(32'd3));
assign direct_out_b7000001_c0_s537_use_e0_exclude_c0_s537 = (direct_out_b7000001_c0_s137_use_e0_exclude_c0_s137 ? 3'd1 : arch_r4180);
assign direct_out_b7000001_c0_s541_use_e0_exclude_c0_s541 = arch_r4138[0];
wire direct_out_b7000001_c0_s557_use_e0_exclude_c0_s557 = ($unsigned({{27{1'b0}}, arch_r4119}) != $unsigned(32'd22));
assign direct_out_b7000001_c0_s558_use_e0_exclude_c0_s558 = ($unsigned({{27{1'b0}}, arch_r4160}) == $unsigned({{27{1'b0}}, arch_r4110}));
wire direct_out_b7000001_c0_s560_use_e0_exclude_c0_s560 = ($unsigned({{27{1'b0}}, arch_r4119}) == $unsigned(32'd22));
assign direct_out_b7000001_c0_s565_use_e0_exclude_c0_s565 = fu_c0_int_shift__w4__s4__u2__a5f0p0p1__VLUT4_0_y[0];
wire [31:0] direct_out_b7000001_c0_s573_use_e0_exclude_c0_s573 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 32'd0 : arch_r4165);
assign direct_out_b7000001_c0_s578_use_e0_exclude_c0_s578 = (direct_out_b7000001_c0_s148_use_e0_exclude_c0_s148 ? direct_out_b7000001_c0_s546_use_e0_exclude_c0_s546 : arch_r4098);
assign direct_out_b7000001_c0_s592_use_e0_exclude_c0_s592 = (arch_r4172 >> 28);
assign direct_out_b7000001_c0_s595_use_e0_exclude_c0_s595 = ($unsigned(arch_r4118) < $unsigned({{23{1'b0}}, direct_out_b7000001_c0_s279_use_e0_exclude_c0_s279}));
assign direct_out_b7000001_c0_s596_use_e0_exclude_c0_s596 = (direct_out_b7000001_c0_s574_use_e0_exclude_c0_s574 & arch_r4142);
wire [31:0] direct_out_b7000001_c0_s609_use_e0_exclude_c0_s609 = (arch_r4122 - {{31{1'b0}}, direct_out_b7000001_c0_s453_use_e0_exclude_c0_s453});
wire [31:0] direct_out_b7000001_c0_s615_use_e0_exclude_c0_s615 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 32'd0 : arch_r4162);
wire [31:0] direct_out_b7000001_c0_s616_use_e0_exclude_c0_s616 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 32'd0 : arch_r4163);
wire [31:0] direct_out_b7000001_c0_s617_use_e0_exclude_c0_s617 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 32'd0 : arch_r4164);
wire [31:0] direct_out_b7000001_c0_s618_use_e0_exclude_c0_s618 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 32'd0 : arch_r4166);
wire [31:0] direct_out_b7000001_c0_s619_use_e0_exclude_c0_s619 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 32'd0 : arch_r4167);
wire [31:0] direct_out_b7000001_c0_s620_use_e0_exclude_c0_s620 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 32'd0 : arch_r4168);
wire [31:0] direct_out_b7000001_c0_s621_use_e0_exclude_c0_s621 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 32'd0 : arch_r4169);
wire [31:0] direct_out_b7000001_c0_s622_use_e0_exclude_c0_s622 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 32'd0 : arch_r4170);
wire [31:0] direct_out_b7000001_c0_s623_use_e0_exclude_c0_s623 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? 32'd0 : arch_r4171);
wire [31:0] direct_out_b7000001_c0_s632_use_e0_exclude_c0_s632 = ({{27{1'b0}}, arch_r4149} | 32'd2147483648);
wire [2:0] direct_out_b7000001_c0_s633_use_e0_exclude_c0_s633 = (direct_out_b7000001_c0_s549_use_e0_exclude_c0_s549 ? arch_r4180 : direct_out_b7000001_c0_s572_use_e0_exclude_c0_s572);
wire [2:0] direct_out_b7000001_c0_s638_use_e0_exclude_c0_s638 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? arch_r4180 : direct_out_b7000001_c0_s572_use_e0_exclude_c0_s572);
wire [3:0] direct_out_b7000001_c0_s639_use_e0_exclude_c0_s639 = (arch_r4134 ? 4'd12 : 4'd0);
wire [3:0] direct_out_b7000001_c0_s641_use_e0_exclude_c0_s641 = (direct_out_b7000001_c0_s549_use_e0_exclude_c0_s549 ? arch_r4098 : direct_out_b7000001_c0_s597_use_e0_exclude_c0_s597);
assign direct_out_b7000001_c0_s642_use_e0_exclude_c0_s642 = (direct_out_b7000001_c0_s78_use_e0_exclude_c0_s78 ? arch_r4231 : arch_r4134);
wire [31:0] direct_out_b7000001_c0_s645_use_e0_exclude_c0_s645 = (direct_out_b7000001_c0_s451_use_e0_exclude_c0_s451 + {{22{1'b0}}, arch_r4115});
assign direct_out_b7000001_c0_s646_use_e0_exclude_c0_s646 = (direct_out_b7000001_c0_s629_use_e0_exclude_c0_s629[0] & arch_r4140);
assign direct_out_b7000001_c0_s648_use_e0_exclude_c0_s648 = (direct_out_b7000001_c0_s108_use_e0_exclude_c0_s108 | arch_r4142);
wire [31:0] direct_out_b7000001_c0_s650_use_e0_exclude_c0_s650 = (direct_out_b7000001_c0_s552_use_e0_exclude_c0_s552 ? arch_r4187 : 32'd0);
wire direct_out_b7000001_c0_s651_use_e0_exclude_c0_s651 = (direct_out_b7000001_c0_s549_use_e0_exclude_c0_s549 ? arch_r4140 : direct_out_b7000001_c0_s647_use_e0_exclude_c0_s647);
wire direct_out_b7000001_c0_s652_use_e0_exclude_c0_s652 = (direct_out_b7000001_c0_s549_use_e0_exclude_c0_s549 ? arch_r4142 : direct_out_b7000001_c0_s649_use_e0_exclude_c0_s649);
wire [3:0] direct_out_b7000001_c0_s655_use_e0_exclude_c0_s655 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? arch_r4098 : direct_out_b7000001_c0_s597_use_e0_exclude_c0_s597);
assign direct_out_b7000001_c0_s659_use_e0_exclude_c0_s659 = (arch_r4125 >> 4);
assign direct_out_b7000001_c0_s663_use_e0_exclude_c0_s663 = ({{16{arch_r4124[15]}}, arch_r4124[15:0]} << 16);
wire direct_out_b7000001_c0_s666_use_e0_exclude_c0_s666 = (direct_out_b7000001_c0_s625_use_e0_exclude_c0_s625 ? arch_r4232 : arch_r4134);
assign direct_out_b7000001_c0_s667_use_e0_exclude_c0_s667 = arch_r4120;
wire direct_out_b7000001_c0_s671_use_e0_exclude_c0_s671 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? arch_r4142 : direct_out_b7000001_c0_s649_use_e0_exclude_c0_s649);
wire direct_out_b7000001_c0_s672_use_e0_exclude_c0_s672 = (direct_out_b7000001_c0_s528_use_e0_exclude_c0_s528 ? arch_r4140 : direct_out_b7000001_c0_s647_use_e0_exclude_c0_s647);
wire [31:0] direct_out_b7000001_c0_s676_use_e0_exclude_c0_s676 = (arch_r4229 + 32'd1);
wire direct_out_b7000001_c0_s677_use_e0_exclude_c0_s677 = (direct_out_b7000001_c0_s635_use_e0_exclude_c0_s635 ? arch_r4120 : 1'd0);
wire [1:0] direct_out_b7000001_c0_s681_use_e0_exclude_c0_s681 = (direct_out_b7000001_c0_s163_use_e0_exclude_c0_s163 ? direct_out_b7000001_c0_s675_use_e0_exclude_c0_s675 : arch_r4113);
wire [10:0] direct_out_b7000001_c0_s682_use_e0_exclude_c0_s682 = (direct_out_b7000001_c0_s163_use_e0_exclude_c0_s163 ? direct_out_b7000001_c0_s674_use_e0_exclude_c0_s674 : arch_r4114);
wire [31:0] direct_out_b7000001_c0_s683_use_e0_exclude_c0_s683 = (direct_out_b7000001_c0_s654_use_e0_exclude_c0_s654 ? direct_out_b7000001_c0_s645_use_e0_exclude_c0_s645 : arch_r4118);
wire [31:0] direct_out_b7000001_c0_s685_use_e0_exclude_c0_s685 = (direct_out_b7000001_c0_s552_use_e0_exclude_c0_s552 ? direct_out_b7000001_c0_s676_use_e0_exclude_c0_s676 : arch_r4229);
wire [9:0] direct_out_b7000001_c0_s686_use_e0_exclude_c0_s686 = arch_r4174[9:0];
wire [9:0] direct_out_b7000001_c0_s687_use_e0_exclude_c0_s687 = (direct_out_b7000001_c0_s163_use_e0_exclude_c0_s163 ? direct_out_b7000001_c0_s686_use_e0_exclude_c0_s686 : arch_r4115);
assign direct_out_b7000001_c0_s688_use_e0_exclude_c0_s688 = ({{22{arch_r4229[9]}}, arch_r4229[9:0]} << 22);
assign direct_out_b7000001_c0_s689_use_e0_exclude_c0_s689 = (direct_out_b7000001_c0_s668_use_e0_exclude_c0_s668 ? arch_r4131 : 24'd0);
assign direct_out_b7000001_c0_s690_use_e0_exclude_c0_s690 = (direct_out_b7000001_c0_s668_use_e0_exclude_c0_s668 ? arch_r4130 : 32'd0);
assign direct_out_b7000001_c0_s691_use_e0_exclude_c0_s691 = (direct_out_b7000001_c0_s668_use_e0_exclude_c0_s668 ? arch_r4127 : 32'd1);
wire [31:0] direct_out_b7000001_c0_s695_use_e0_exclude_c0_s695 = (direct_out_b7000001_c0_s509_use_e0_exclude_c0_s509 ? arch_r4179 : arch_r4188);
wire [31:0] direct_out_b7000001_c0_s696_use_e0_exclude_c0_s696 = (direct_out_b7000001_c0_s509_use_e0_exclude_c0_s509 ? arch_r4178 : arch_r4187);
wire [31:0] direct_out_b7000001_c0_s697_use_e0_exclude_c0_s697 = (direct_out_b7000001_c0_s509_use_e0_exclude_c0_s509 ? arch_r4176 : arch_r4185);
wire [31:0] direct_out_b7000001_c0_s698_use_e0_exclude_c0_s698 = (direct_out_b7000001_c0_s509_use_e0_exclude_c0_s509 ? arch_r4177 : arch_r4186);
wire [31:0] direct_out_b7000001_c0_s699_use_e0_exclude_c0_s699 = (direct_out_b7000001_c0_s509_use_e0_exclude_c0_s509 ? arch_r4175 : arch_r4184);
wire [31:0] direct_out_b7000001_c0_s700_use_e0_exclude_c0_s700 = (direct_out_b7000001_c0_s509_use_e0_exclude_c0_s509 ? arch_r4174 : arch_r4183);
wire [31:0] direct_out_b7000001_c0_s701_use_e0_exclude_c0_s701 = (direct_out_b7000001_c0_s509_use_e0_exclude_c0_s509 ? arch_r4173 : arch_r4182);
wire [31:0] direct_out_b7000001_c0_s702_use_e0_exclude_c0_s702 = (direct_out_b7000001_c0_s509_use_e0_exclude_c0_s509 ? arch_r4172 : arch_r4181);
wire direct_out_b7000001_c0_s703_use_e0_exclude_c0_s703 = (direct_out_b7000001_c0_s669_use_e0_exclude_c0_s669 ? arch_r4134 : arch_r4231);
assign direct_out_b7000001_c0_s705_use_e0_exclude_c0_s705 = mem_ld_k12_p3_w32s[4:0];
assign direct_out_b7000001_c0_s708_use_e0_exclude_c0_s708 = mem_ld_k12_p4_w32s[4:0];
assign direct_out_b7000001_c0_s711_use_e0_exclude_c0_s711 = mem_ld_k12_p5_w32s[4:0];
assign direct_out_b7000001_c0_s713_use_e0_exclude_c0_s713 = (direct_out_b7000001_c0_s679_use_e0_exclude_c0_s679 ? mem_ld_k49_p3_w32s[4:0] : 5'd0);
assign direct_out_b7000001_c0_s717_use_e0_exclude_c0_s717 = (direct_out_b7000001_c0_s668_use_e0_exclude_c0_s668 ? arch_r4126 : {{11{1'b0}}, direct_out_b7000001_c0_s715_use_e0_exclude_c0_s715});
assign direct_out_b7000001_c0_s723_use_e0_exclude_c0_s723 = (arch_r4128 - arch_r4116);
assign direct_out_b7000001_c0_s724_use_e0_exclude_c0_s724 = ({{16{arch_r4112[15]}}, arch_r4112[15:0]} << 16);
wire [26:0] direct_out_b7000001_c0_s728_use_e0_exclude_c0_s728 = {{22{1'b0}}, arch_r4149};
wire [26:0] direct_out_b7000001_c0_s730_use_e0_exclude_c0_s730 = {{22{1'b0}}, arch_r4110};
wire [29:0] direct_out_b7000001_c0_s731_use_e0_exclude_c0_s731 = {{25{1'b0}}, arch_r4110};
wire [31:0] direct_out_b7000001_c1_s14_use_e1_exclude_c1_s14 = (direct_out_b7000001_c1_s9_use_e1_exclude_c1_s9 ? lreg_b7000001_c0_s258_258 : arch_r4158);
assign direct_out_b7000001_c1_s15_use_e1_exclude_c1_s15 = (lreg_b7000001_c0_s281_281 + 17'd1);
assign direct_out_b7000001_c1_s16_use_e1_exclude_c1_s16 = (direct_out_b7000001_c1_s9_use_e1_exclude_c1_s9 | lreg_b7000001_c0_s21_21);
assign direct_out_b7000001_c1_s18_use_e1_exclude_c1_s18 = (direct_out_b7000001_c1_s17_use_e1_exclude_c1_s17 ? lreg_b7000001_c0_s313_313 : arch_r4157);
wire direct_out_b7000001_c1_s23_use_e1_exclude_c1_s23 = (lreg_b7000001_c0_s395_395 & lreg_b7000001_c0_s394_394);
wire direct_out_b7000001_c1_s24_use_e1_exclude_c1_s24 = (lreg_b7000001_c0_s241_241 & direct_out_b7000001_c1_s23_use_e1_exclude_c1_s23);
wire direct_out_b7000001_c1_s25_use_e1_exclude_c1_s25 = (lreg_b7000001_c0_s408_408 & direct_out_b7000001_c1_s23_use_e1_exclude_c1_s23);
wire direct_out_b7000001_c1_s26_use_e1_exclude_c1_s26 = ($unsigned({{27{1'b0}}, lreg_b7000001_c0_s406_406}) != $unsigned({{27{1'b0}}, arch_r4160}));
wire direct_out_b7000001_c1_s27_use_e1_exclude_c1_s27 = (lreg_b7000001_c0_s516_516 | direct_out_b7000001_c1_s26_use_e1_exclude_c1_s26);
wire direct_out_b7000001_c1_s28_use_e1_exclude_c1_s28 = (direct_out_b7000001_c1_s27_use_e1_exclude_c1_s27 & lreg_b7000001_c0_s519_519);
wire direct_out_b7000001_c1_s29_use_e1_exclude_c1_s29 = (lreg_b7000001_c0_s543_543 | direct_out_b7000001_c1_s28_use_e1_exclude_c1_s28);
wire [3:0] direct_out_b7000001_c1_s30_use_e1_exclude_c1_s30 = (lreg_b7000001_c0_s582_582 ? lreg_b7000001_c0_s553_553 : lreg_b7000001_c0_s590_590);
wire direct_out_b7000001_c1_s31_use_e1_exclude_c1_s31 = (lreg_b7000001_c0_s564_564 | direct_out_b7000001_c1_s29_use_e1_exclude_c1_s29);
wire [3:0] direct_out_b7000001_c1_s32_use_e1_exclude_c1_s32 = (direct_out_b7000001_c1_s28_use_e1_exclude_c1_s28 ? 4'd9 : lreg_b7000001_c0_s610_610);
wire direct_out_b7000001_c1_s33_use_e1_exclude_c1_s33 = (lreg_b7000001_c0_s552_552 | direct_out_b7000001_c1_s31_use_e1_exclude_c1_s31);
wire [3:0] direct_out_b7000001_c1_s35_use_e1_exclude_c1_s35 = (direct_out_b7000001_c1_s29_use_e1_exclude_c1_s29 ? direct_out_b7000001_c1_s32_use_e1_exclude_c1_s32 : lreg_b7000001_c0_s640_640);
wire direct_out_b7000001_c1_s36_use_e1_exclude_c1_s36 = (direct_out_b7000001_c1_s17_use_e1_exclude_c1_s17 ? direct_out_b7000001_c1_s34_use_e1_exclude_c1_s34[0] : arch_r4159);
wire direct_out_b7000001_c1_s37_use_e1_exclude_c1_s37 = (lreg_b7000001_c0_s628_628 | lreg_b7000001_c0_s605_605);
wire [31:0] direct_out_b7000001_c1_s38_use_e1_exclude_c1_s38 = (lreg_b7000001_c0_s562_562 ? 32'd0 : arch_r4181);
wire [31:0] direct_out_b7000001_c1_s39_use_e1_exclude_c1_s39 = (lreg_b7000001_c0_s562_562 ? 32'd0 : arch_r4182);
wire [31:0] direct_out_b7000001_c1_s40_use_e1_exclude_c1_s40 = (lreg_b7000001_c0_s562_562 ? 32'd0 : arch_r4183);
wire [31:0] direct_out_b7000001_c1_s41_use_e1_exclude_c1_s41 = (lreg_b7000001_c0_s562_562 ? 32'd0 : arch_r4184);
wire [31:0] direct_out_b7000001_c1_s42_use_e1_exclude_c1_s42 = (lreg_b7000001_c0_s562_562 ? 32'd0 : arch_r4185);
wire [31:0] direct_out_b7000001_c1_s43_use_e1_exclude_c1_s43 = (lreg_b7000001_c0_s562_562 ? 32'd0 : arch_r4186);
wire [31:0] direct_out_b7000001_c1_s44_use_e1_exclude_c1_s44 = (lreg_b7000001_c0_s562_562 ? 32'd0 : arch_r4188);
wire [3:0] direct_out_b7000001_c1_s45_use_e1_exclude_c1_s45 = (lreg_b7000001_c0_s582_582 ? lreg_b7000001_c0_s641_641 : lreg_b7000001_c0_s655_655);
wire [2:0] direct_out_b7000001_c1_s46_use_e1_exclude_c1_s46 = (lreg_b7000001_c0_s582_582 ? lreg_b7000001_c0_s633_633 : lreg_b7000001_c0_s638_638);
wire direct_out_b7000001_c1_s47_use_e1_exclude_c1_s47 = (lreg_b7000001_c0_s582_582 ? lreg_b7000001_c0_s652_652 : lreg_b7000001_c0_s671_671);
wire direct_out_b7000001_c1_s48_use_e1_exclude_c1_s48 = (lreg_b7000001_c0_s582_582 ? lreg_b7000001_c0_s651_651 : lreg_b7000001_c0_s672_672);
wire [31:0] memory_piece_b1_s36_c0_r1_use_e1_exclude_c1_s49 = (lreg_b7000001_c0_s36_36 >> 32);
wire [31:0] direct_out_b7000001_c1_s49_use_e1_exclude_c1_s49 = (direct_out_b7000001_c1_s11_use_e1_exclude_c1_s11 ? memory_piece_b1_s36_c0_r1_use_e1_exclude_c1_s49 : arch_r4124);
wire [31:0] memory_piece_b1_s36_c0_r0_use_e1_exclude_c1_s50 = lreg_b7000001_c0_s36_36;
wire [31:0] direct_out_b7000001_c1_s50_use_e1_exclude_c1_s50 = (direct_out_b7000001_c1_s11_use_e1_exclude_c1_s11 ? memory_piece_b1_s36_c0_r0_use_e1_exclude_c1_s50 : arch_r4125);
wire [4:0] direct_out_b7000001_c1_s51_use_e1_exclude_c1_s51 = (direct_out_b7000001_c1_s11_use_e1_exclude_c1_s11 ? lreg_b7000001_c0_s35_35 : arch_r4129);
wire [4:0] direct_out_b7000001_c1_s52_use_e1_exclude_c1_s52 = (direct_out_b7000001_c1_s11_use_e1_exclude_c1_s11 ? lreg_b7000001_c0_s35_35 : arch_r4160);
wire [4:0] direct_out_b7000001_c1_s53_use_e1_exclude_c1_s53 = (direct_out_b7000001_c1_s28_use_e1_exclude_c1_s28 ? lreg_b7000001_c0_s406_406 : arch_r4110);
wire [31:0] direct_out_b7000001_c1_s54_use_e1_exclude_c1_s54 = (lreg_b7000001_c0_s656_656 ? arch_r4185 : arch_r4116);
wire [31:0] direct_out_b7000001_c1_s55_use_e1_exclude_c1_s55 = (lreg_b7000001_c0_s656_656 ? arch_r4186 : arch_r4117);
wire [31:0] direct_out_b7000001_c1_s56_use_e1_exclude_c1_s56 = (lreg_b7000001_c0_s656_656 ? arch_r4187 : arch_r4112);
wire [31:0] direct_out_b7000001_c1_s57_use_e1_exclude_c1_s57 = (lreg_b7000001_c0_s656_656 ? arch_r4182 : initial_r4111_read);
wire [31:0] direct_out_b7000001_c1_s58_use_e1_exclude_c1_s58 = (lreg_b7000001_c0_s657_657 ? arch_r4183 : arch_r4108);
wire [31:0] direct_out_b7000001_c1_s59_use_e1_exclude_c1_s59 = (lreg_b7000001_c0_s657_657 ? arch_r4184 : arch_r4107);
wire [31:0] direct_out_b7000001_c1_s60_use_e1_exclude_c1_s60 = (lreg_b7000001_c0_s657_657 ? arch_r4187 : arch_r4106);
wire [31:0] direct_out_b7000001_c1_s61_use_e1_exclude_c1_s61 = (lreg_b7000001_c0_s657_657 ? arch_r4182 : initial_r4100_read);
assign direct_out_b7000001_c1_s62_use_e1_exclude_c1_s62 = (lreg_b7000001_c0_s62_62 ? stream_capture_b1_c1_p2_present : 1'd0);
wire direct_out_b7000001_c1_s64_use_e1_exclude_c1_s64 = (direct_out_b7000001_c1_s62_use_e1_exclude_c1_s62 & lreg_b7000001_c0_s62_62);
wire direct_out_b7000001_c1_s65_use_e1_exclude_c1_s65 = (lreg_b7000001_c0_s216_216 ? stream_capture_b1_c1_p9_present : 1'd0);
wire direct_out_b7000001_c1_s68_use_e1_exclude_c1_s68 = (direct_out_b7000001_c1_s67_use_e1_exclude_c1_s67 & lreg_b7000001_c0_s62_62);
assign direct_out_b7000001_c2_s0_use_e2_exclude_c2_s0 = (lreg_b7000001_c1_s11_11 ? mem_ld_k17_p1_w256u : 256'd0);
assign direct_out_b7000001_c2_s3_use_e2_exclude_c2_s3 = ({{15{1'b0}}, lreg_b7000001_c0_s260_260} - lreg_b7000001_c1_s14_14);
assign direct_out_b7000001_c2_s4_use_e2_exclude_c2_s4 = ($unsigned({{15{1'b0}}, lreg_b7000001_c0_s260_260}) < $unsigned(lreg_b7000001_c1_s14_14));
wire direct_out_b7000001_c2_s8_use_e2_exclude_c2_s8 = (lreg_b7000001_c1_s22_22 | direct_out_b7000001_c2_s7_use_e2_exclude_c2_s7);
wire [31:0] direct_out_b7000001_c2_s9_use_e2_exclude_c2_s9 = (lreg_b7000001_c1_s11_11 ? memory_piece_b1_s0_c2_r4_use_e2_exclude_c2_s9 : arch_r4121);
wire [31:0] direct_out_b7000001_c2_s10_use_e2_exclude_c2_s10 = (lreg_b7000001_c1_s11_11 ? memory_piece_b1_s0_c2_r3_use_e2_exclude_c2_s10 : arch_r4122);
wire [31:0] direct_out_b7000001_c2_s11_use_e2_exclude_c2_s11 = (lreg_b7000001_c1_s11_11 ? memory_piece_b1_s0_c2_r2_use_e2_exclude_c2_s11 : arch_r4123);
wire direct_out_b7000001_c2_s12_use_e2_exclude_c2_s12 = (lreg_b7000001_c1_s12_12 ? stream_capture_b1_c2_p8_present : 1'd0);
wire direct_out_b7000001_c2_s14_use_e2_exclude_c2_s14 = (lreg_b7000001_c1_s12_12 & direct_out_b7000001_c2_s12_use_e2_exclude_c2_s12);
assign direct_out_b7000001_c2_s15_use_e2_exclude_c2_s15 = ($unsigned(arch_r4471) == $unsigned(32'd2));
assign direct_out_b7000001_c2_s16_use_e2_exclude_c2_s16 = ($unsigned(arch_r4471) == $unsigned(32'd1));
assign direct_out_b7000001_c2_s17_use_e2_exclude_c2_s17 = ($unsigned(arch_r4471) == $unsigned(32'd5));
assign direct_out_b7000001_c2_s19_use_e2_exclude_c2_s19 = ($unsigned(arch_r4471) == $unsigned(32'd6));
assign direct_out_b7000001_c2_s21_use_e2_exclude_c2_s21 = ($unsigned(arch_r4471) == $unsigned(32'd7));
assign direct_out_b7000001_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b7000001_c2_s24_use_e2_exclude_c2_s24 & lreg_b7000001_c1_s64_64);
assign direct_out_b7000001_c2_s26_use_e2_exclude_c2_s26 = ($unsigned(arch_r4467) < $unsigned(32'd32));
wire [29:0] direct_out_b7000001_c2_s28_use_e2_exclude_c2_s28 = arch_r4467[29:0];
wire [31:0] direct_out_b7000001_c2_s29_use_e2_exclude_c2_s29 = (direct_out_b7000001_c2_s27_use_e2_exclude_c2_s27 ? bank_26_p1_rdata : 32'd0);
assign direct_out_b7000001_c2_s30_use_e2_exclude_c2_s30 = ($unsigned(direct_out_b7000001_c2_s29_use_e2_exclude_c2_s29) == $unsigned(arch_r4468));
wire direct_out_b7000001_c2_s32_use_e2_exclude_c2_s32 = lreg_b7000001_c1_s65_65;
assign direct_out_b7000001_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b7000001_c2_s32_use_e2_exclude_c2_s32 & lreg_b7000001_c0_s216_216);
assign direct_out_b7000001_c2_s34_use_e2_exclude_c2_s34 = (arch_r4891 + arch_r4136);
wire [31:0] direct_out_b7000001_c2_s36_use_e2_exclude_c2_s36 = ({{17{1'b0}}, lreg_b7000001_c0_s175_175_read_capture_b1_c0_s175_row_read_e2_age2_r0} << 17);
assign direct_out_b7000001_c2_s37_use_e2_exclude_c2_s37 = (arch_r4479 - arch_r4156);
wire [26:0] direct_out_b7000001_c2_s38_use_e2_exclude_c2_s38 = arch_r4467[26:0];
wire [31:0] direct_out_b7000001_c2_s39_use_e2_exclude_c2_s39 = (direct_out_b7000001_c2_s36_use_e2_exclude_c2_s36 + arch_r4185);
wire [31:0] direct_out_b7000001_c2_s40_use_e2_exclude_c2_s40 = (lreg_b7000001_c0_s336_336 + direct_out_b7000001_c2_s36_use_e2_exclude_c2_s36);
assign direct_out_b7000001_c2_s41_use_e2_exclude_c2_s41 = (lreg_b7000001_c0_s220_220 - direct_out_b7000001_c2_s40_use_e2_exclude_c2_s40);
wire direct_out_b7000001_c2_s43_use_e2_exclude_c2_s43 = (direct_out_b7000001_c2_s42_use_e2_exclude_c2_s42 & lreg_b7000001_c1_s24_24);
wire direct_out_b7000001_c2_s44_use_e2_exclude_c2_s44 = (lreg_b7000001_c1_s25_25 | direct_out_b7000001_c2_s43_use_e2_exclude_c2_s43);
wire direct_out_b7000001_c2_s45_use_e2_exclude_c2_s45 = (direct_out_b7000001_c2_s44_use_e2_exclude_c2_s44 & lreg_b7000001_c0_s425_425);
wire direct_out_b7000001_c2_s46_use_e2_exclude_c2_s46 = (lreg_b7000001_c0_s428_428 & direct_out_b7000001_c2_s45_use_e2_exclude_c2_s45);
assign direct_out_b7000001_c2_s47_use_e2_exclude_c2_s47 = (lreg_b7000001_c0_s320_320 - arch_r4478);
assign direct_out_b7000001_c2_s49_use_e2_exclude_c2_s49 = (arch_r4471 + 32'd4294967293);
wire [7:0] direct_out_b7000001_c2_s51_use_e2_exclude_c2_s51 = arch_r4473[7:0];
wire [31:0] direct_out_b7000001_c2_s53_use_e2_exclude_c2_s53 = (arch_r4156 - arch_r4479);
wire [31:0] direct_out_b7000001_c2_s54_use_e2_exclude_c2_s54 = (arch_r4478 - arch_r4479);
wire direct_out_b7000001_c2_s56_use_e2_exclude_c2_s56 = ($unsigned(arch_r4471) == $unsigned(32'd3));
wire [7:0] direct_out_b7000001_c2_s57_use_e2_exclude_c2_s57 = arch_r4473[7:0];
assign direct_out_b7000001_c2_s58_use_e2_exclude_c2_s58 = (!($unsigned({{26{1'b0}}, arch_r4155}) < $unsigned(arch_r4476)));
assign direct_out_b7000001_c2_s59_use_e2_exclude_c2_s59 = ($unsigned(arch_r4475) == $unsigned({{26{1'b0}}, arch_r4154}));
assign direct_out_b7000001_c2_s61_use_e2_exclude_c2_s61 = arch_r4842;
assign direct_out_b7000001_c2_s63_use_e2_exclude_c2_s63 = ($unsigned(arch_r4475) < $unsigned({{26{1'b0}}, arch_r4154}));
assign direct_out_b7000001_c2_s68_use_e2_exclude_c2_s68 = ($unsigned(arch_r4474) == $unsigned({{28{1'b0}}, arch_r4153}));
assign direct_out_b7000001_c2_s73_use_e2_exclude_c2_s73 = ($unsigned(arch_r4474) < $unsigned({{28{1'b0}}, arch_r4153}));
assign direct_out_b7000001_c2_s76_use_e2_exclude_c2_s76 = ($unsigned(arch_r4476) == $unsigned({{26{1'b0}}, arch_r4155}));
assign direct_out_b7000001_c2_s78_use_e2_exclude_c2_s78 = ($unsigned({{24{(($signed(direct_out_b7000001_c2_s51_use_e2_exclude_c2_s51) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7000001_c2_s51_use_e2_exclude_c2_s51}) == $unsigned({{24{lreg_b7000001_c0_s381_381[7]}}, lreg_b7000001_c0_s381_381}));
assign direct_out_b7000001_c2_s79_use_e2_exclude_c2_s79 = ($unsigned(arch_r4473) == $unsigned({{24{1'b0}}, arch_r4152}));
wire direct_out_b7000001_c2_s80_use_e2_exclude_c2_s80 = (|arch_r4454);
wire direct_out_b7000001_c2_s81_use_e2_exclude_c2_s81 = (lreg_b7000001_c0_s428_428 & direct_out_b7000001_c2_s44_use_e2_exclude_c2_s44);
wire [31:0] direct_out_b7000001_c2_s82_use_e2_exclude_c2_s82 = (direct_out_b7000001_c2_s71_use_e2_exclude_c2_s71 ? lreg_b7000001_c0_s438_438 : arch_r4136);
assign direct_out_b7000001_c2_s83_use_e2_exclude_c2_s83 = (lreg_b7000001_c0_s462_462 | direct_out_b7000001_c2_s72_use_e2_exclude_c2_s72);
assign direct_out_b7000001_c2_s84_use_e2_exclude_c2_s84 = (direct_out_b7000001_c2_s77_use_e2_exclude_c2_s77 & lreg_b7000001_c1_s24_24);
assign direct_out_b7000001_c2_s88_use_e2_exclude_c2_s88 = (direct_out_b7000001_c2_s57_use_e2_exclude_c2_s57 - lreg_b7000001_c0_s417_417);
assign direct_out_b7000001_c2_s93_use_e2_exclude_c2_s93 = (lreg_b7000001_c0_s460_460 & direct_out_b7000001_c2_s45_use_e2_exclude_c2_s45);
assign direct_out_b7000001_c2_s95_use_e2_exclude_c2_s95 = ($signed(direct_out_b7000001_c2_s53_use_e2_exclude_c2_s53) < $signed(arch_r4108));
assign direct_out_b7000001_c2_s96_use_e2_exclude_c2_s96 = (!($signed(arch_r4107) < $signed(direct_out_b7000001_c2_s53_use_e2_exclude_c2_s53)));
wire direct_out_b7000001_c2_s99_use_e2_exclude_c2_s99 = (lreg_b7000001_c0_s491_491 & direct_out_b7000001_c2_s44_use_e2_exclude_c2_s44);
assign direct_out_b7000001_c2_s101_use_e2_exclude_c2_s101 = ($signed(direct_out_b7000001_c2_s54_use_e2_exclude_c2_s54) < $signed(arch_r4108));
wire direct_out_b7000001_c2_s104_use_e2_exclude_c2_s104 = (direct_out_b7000001_c2_s19_use_e2_exclude_c2_s19 & lreg_b7000001_c1_s64_64);
assign direct_out_b7000001_c2_s105_use_e2_exclude_c2_s105 = ($signed(arch_r4107) < $signed(direct_out_b7000001_c2_s54_use_e2_exclude_c2_s54));
assign direct_out_b7000001_c2_s110_use_e2_exclude_c2_s110 = (lreg_b7000001_c0_s557_557 & direct_out_b7000001_c2_s104_use_e2_exclude_c2_s104);
assign direct_out_b7000001_c2_s112_use_e2_exclude_c2_s112 = (lreg_b7000001_c0_s560_560 & direct_out_b7000001_c2_s104_use_e2_exclude_c2_s104);
wire direct_out_b7000001_c2_s114_use_e2_exclude_c2_s114 = (direct_out_b7000001_c2_s17_use_e2_exclude_c2_s17 & lreg_b7000001_c1_s64_64);
assign direct_out_b7000001_c2_s116_use_e2_exclude_c2_s116 = (direct_out_b7000001_c2_s15_use_e2_exclude_c2_s15 & lreg_b7000001_c1_s64_64);
wire [3:0] direct_out_b7000001_c2_s117_use_e2_exclude_c2_s117 = (direct_out_b7000001_c2_s116_use_e2_exclude_c2_s116 ? lreg_b7000001_c0_s639_639 : lreg_b7000001_c1_s30_30);
wire [31:0] direct_out_b7000001_c2_s118_use_e2_exclude_c2_s118 = (direct_out_b7000001_c2_s82_use_e2_exclude_c2_s82 + {{31{1'b0}}, lreg_b7000001_c0_s513_513});
assign direct_out_b7000001_c2_s119_use_e2_exclude_c2_s119 = (direct_out_b7000001_c2_s16_use_e2_exclude_c2_s16 & lreg_b7000001_c1_s64_64);
wire direct_out_b7000001_c2_s123_use_e2_exclude_c2_s123 = (direct_out_b7000001_c2_s21_use_e2_exclude_c2_s21 & lreg_b7000001_c1_s64_64);
wire [31:0] store_b1_c2_s124_payload_use_e2 = {{{27{arch_r4891[4]}}, arch_r4891[4:0]}};
wire [31:0] store_b1_c2_s125_payload_use_e2 = {{{27{1'b0}}, arch_r4119}};
wire [31:0] direct_out_b7000001_c2_s126_use_e2_exclude_c2_s126 = (lreg_b7000001_c0_s25_25 ? direct_out_b7000001_c2_s82_use_e2_exclude_c2_s82 : direct_out_b7000001_c2_s118_use_e2_exclude_c2_s118);
wire direct_out_b7000001_c2_s128_use_e2_exclude_c2_s128 = (direct_out_b7000001_c2_s127_use_e2_exclude_c2_s127 ? direct_out_b7000001_c2_s121_use_e2_exclude_c2_s121 : arch_r4133);
wire [31:0] direct_out_b7000001_c2_s129_use_e2_exclude_c2_s129 = (lreg_b7000001_c0_s186_186 ? arch_r5530 : arch_r4172);
wire [31:0] direct_out_b7000001_c2_s130_use_e2_exclude_c2_s130 = (lreg_b7000001_c0_s186_186 ? arch_r4446 : arch_r4173);
wire [31:0] direct_out_b7000001_c2_s131_use_e2_exclude_c2_s131 = (lreg_b7000001_c0_s186_186 ? arch_r4447 : arch_r4174);
wire [31:0] direct_out_b7000001_c2_s132_use_e2_exclude_c2_s132 = (lreg_b7000001_c0_s186_186 ? arch_r4448 : arch_r4175);
wire [31:0] direct_out_b7000001_c2_s133_use_e2_exclude_c2_s133 = (lreg_b7000001_c0_s186_186 ? arch_r4449 : arch_r4176);
wire [31:0] direct_out_b7000001_c2_s134_use_e2_exclude_c2_s134 = (lreg_b7000001_c0_s186_186 ? arch_r4450 : arch_r4177);
wire [31:0] direct_out_b7000001_c2_s135_use_e2_exclude_c2_s135 = (lreg_b7000001_c0_s186_186 ? arch_r4451 : arch_r4178);
wire [31:0] direct_out_b7000001_c2_s136_use_e2_exclude_c2_s136 = (lreg_b7000001_c0_s186_186 ? arch_r4452 : arch_r4179);
assign direct_out_b7000001_c3_s0_use_e3_exclude_c3_s0 = (lreg_b7000001_c1_s11_11 ? mem_ld_k17_p1_w256u : 256'd0);
wire [31:0] direct_out_b7000001_c3_s1_use_e3_exclude_c3_s1 = (lreg_b7000001_c1_s11_11 ? memory_piece_b1_s0_c3_r5_use_e3_exclude_c3_s1 : arch_r4220);
wire [31:0] direct_out_b7000001_c3_s2_use_e3_exclude_c3_s2 = (lreg_b7000001_c1_s11_11 ? memory_piece_b1_s0_c3_r6_use_e3_exclude_c3_s2 : arch_r4221);
wire [31:0] direct_out_b7000001_c3_s3_use_e3_exclude_c3_s3 = (lreg_b7000001_c1_s11_11 ? memory_piece_b1_s0_c3_r7_use_e3_exclude_c3_s3 : arch_r4222);
assign direct_out_b7000001_c3_s4_use_e3_exclude_c3_s4 = ($unsigned(arch_r5165) == $unsigned(32'd2));
assign direct_out_b7000001_c3_s5_use_e3_exclude_c3_s5 = ($unsigned(arch_r5165) == $unsigned(32'd3));
wire direct_out_b7000001_c3_s6_use_e3_exclude_c3_s6 = (direct_out_b7000001_c3_s5_use_e3_exclude_c3_s5 & lreg_b7000001_c2_s14_14);
assign direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 = (lreg_b7000001_c2_s14_14 & direct_out_b7000001_c3_s8_use_e3_exclude_c3_s8);
assign direct_out_b7000001_c3_s10_use_e3_exclude_c3_s10 = (lreg_b7000001_c2_s31_31 ? bank_21_p1_rdata : 32'd0);
wire [31:0] store_b1_c3_s12_payload_use_e3 = lreg_b7000001_c0_s305_305;
assign direct_out_b7000001_c3_s13_use_e3_exclude_c3_s13 = (lreg_b7000001_c0_s314_314 & direct_out_b7000001_c3_s6_use_e3_exclude_c3_s6);
wire [16:0] direct_out_b7000001_c3_s14_use_e3_exclude_c3_s14 = (direct_out_b7000001_c3_s13_use_e3_exclude_c3_s13 ? arch_r4230 : lreg_b7000001_c1_s21_21);
assign direct_out_b7000001_c3_s15_use_e3_exclude_c3_s15 = (lreg_b7000001_c0_s317_317 & direct_out_b7000001_c3_s6_use_e3_exclude_c3_s6);
assign direct_out_b7000001_c3_s17_use_e3_exclude_c3_s17 = (direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 ? {{15{1'b0}}, direct_out_b7000001_c3_s14_use_e3_exclude_c3_s14} : arch_r4158);
wire direct_out_b7000001_c3_s18_use_e3_exclude_c3_s18 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 & lreg_b7000001_c2_s8_8);
assign direct_out_b7000001_c3_s19_use_e3_exclude_c3_s19 = (direct_out_b7000001_c3_s18_use_e3_exclude_c3_s18 ? {{15{1'b0}}, lreg_b7000001_c0_s260_260} : lreg_b7000001_c1_s14_14);
assign direct_out_b7000001_c3_s20_use_e3_exclude_c3_s20 = (lreg_b7000001_c0_s318_318 | direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16);
wire [31:0] direct_out_b7000001_c3_s21_use_e3_exclude_c3_s21 = ({{17{1'b0}}, lreg_b7000001_c1_s13_13_read_capture_b1_c1_s13_row_read_e3_age2_r0} << 17);
assign direct_out_b7000001_c3_s26_use_e3_exclude_c3_s26 = ($unsigned({{2{1'b0}}, direct_out_b7000001_c3_s23_use_e3_exclude_c3_s23}) != $unsigned(arch_r4229));
wire direct_out_b7000001_c3_s29_use_e3_exclude_c3_s29 = (direct_out_b7000001_c3_s28_use_e3_exclude_c3_s28 & lreg_b7000001_c2_s31_31);
wire [31:0] direct_out_b7000001_c3_s30_use_e3_exclude_c3_s30 = (direct_out_b7000001_c3_s21_use_e3_exclude_c3_s21 + arch_r4104);
wire direct_out_b7000001_c3_s31_use_e3_exclude_c3_s31 = ($unsigned(direct_out_b7000001_c3_s30_use_e3_exclude_c3_s30) == $unsigned(lreg_b7000001_c2_s39_39));
wire direct_out_b7000001_c3_s32_use_e3_exclude_c3_s32 = (direct_out_b7000001_c3_s31_use_e3_exclude_c3_s31 & lreg_b7000001_c0_s413_413);
wire direct_out_b7000001_c3_s33_use_e3_exclude_c3_s33 = (direct_out_b7000001_c3_s32_use_e3_exclude_c3_s32 & lreg_b7000001_c0_s426_426);
assign direct_out_b7000001_c3_s34_use_e3_exclude_c3_s34 = (direct_out_b7000001_c3_s33_use_e3_exclude_c3_s33 & lreg_b7000001_c0_s420_420);
wire direct_out_b7000001_c3_s35_use_e3_exclude_c3_s35 = (lreg_b7000001_c2_s46_46 & direct_out_b7000001_c3_s34_use_e3_exclude_c3_s34);
wire direct_out_b7000001_c3_s36_use_e3_exclude_c3_s36 = (lreg_b7000001_c0_s495_495 & direct_out_b7000001_c3_s35_use_e3_exclude_c3_s35);
assign direct_out_b7000001_c3_s37_use_e3_exclude_c3_s37 = ({{15{1'b0}}, lreg_b7000001_c0_s321_321} - direct_out_b7000001_c3_s22_use_e3_exclude_c3_s22);
assign direct_out_b7000001_c3_s38_use_e3_exclude_c3_s38 = ($unsigned({{15{1'b0}}, lreg_b7000001_c0_s321_321}) < $unsigned(direct_out_b7000001_c3_s22_use_e3_exclude_c3_s22));
assign direct_out_b7000001_c3_s41_use_e3_exclude_c3_s41 = (direct_out_b7000001_c3_s13_use_e3_exclude_c3_s13 ? 32'd0 : lreg_b7000001_c0_s288_288);
assign direct_out_b7000001_c3_s42_use_e3_exclude_c3_s42 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? lreg_b7000001_c0_s410_410 : arch_r4097);
assign direct_out_b7000001_c3_s43_use_e3_exclude_c3_s43 = (|arch_r4453);
assign direct_out_b7000001_c3_s44_use_e3_exclude_c3_s44 = (lreg_b7000001_c2_s14_14 & direct_out_b7000001_c3_s4_use_e3_exclude_c3_s4);
assign direct_out_b7000001_c3_s45_use_e3_exclude_c3_s45 = (!(|arch_r4453));
assign direct_out_b7000001_c3_s49_use_e3_exclude_c3_s49 = (lreg_b7000001_c0_s442_442 & direct_out_b7000001_c3_s47_use_e3_exclude_c3_s47);
assign direct_out_b7000001_c3_s53_use_e3_exclude_c3_s53 = (direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 ? 3'd6 : arch_r4138);
assign direct_out_b7000001_c3_s54_use_e3_exclude_c3_s54 = (direct_out_b7000001_c3_s47_use_e3_exclude_c3_s47 & lreg_b7000001_c0_s466_466);
wire direct_out_b7000001_c3_s56_use_e3_exclude_c3_s56 = (direct_out_b7000001_c3_s34_use_e3_exclude_c3_s34 & lreg_b7000001_c2_s81_81);
wire direct_out_b7000001_c3_s57_use_e3_exclude_c3_s57 = (direct_out_b7000001_c3_s52_use_e3_exclude_c3_s52 & lreg_b7000001_c2_s46_46);
assign direct_out_b7000001_c3_s58_use_e3_exclude_c3_s58 = (lreg_b7000001_c2_s94_94 | direct_out_b7000001_c3_s57_use_e3_exclude_c3_s57);
assign direct_out_b7000001_c3_s60_use_e3_exclude_c3_s60 = (lreg_b7000001_c0_s525_525 & direct_out_b7000001_c3_s56_use_e3_exclude_c3_s56);
assign direct_out_b7000001_c3_s62_use_e3_exclude_c3_s62 = (direct_out_b7000001_c3_s13_use_e3_exclude_c3_s13 ? 1'd0 : arch_r4157);
assign direct_out_b7000001_c3_s63_use_e3_exclude_c3_s63 = (lreg_b7000001_c0_s318_318 | direct_out_b7000001_c3_s13_use_e3_exclude_c3_s13);
assign direct_out_b7000001_c3_s64_use_e3_exclude_c3_s64 = (direct_out_b7000001_c3_s61_use_e3_exclude_c3_s61 ? 1'd1 : lreg_b7000001_c1_s18_18);
wire [31:0] direct_out_b7000001_c3_s69_use_e3_exclude_c3_s69 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? arch_r4147 : lreg_b7000001_c0_s573_573);
assign direct_out_b7000001_c3_s70_use_e3_exclude_c3_s70 = (direct_out_b7000001_c3_s67_use_e3_exclude_c3_s67 | lreg_b7000001_c0_s561_561);
wire direct_out_b7000001_c3_s71_use_e3_exclude_c3_s71 = (direct_out_b7000001_c3_s36_use_e3_exclude_c3_s36 | lreg_b7000001_c0_s562_562);
wire direct_out_b7000001_c3_s74_use_e3_exclude_c3_s74 = (lreg_b7000001_c0_s186_186 | direct_out_b7000001_c3_s70_use_e3_exclude_c3_s70);
wire [31:0] direct_out_b7000001_c3_s75_use_e3_exclude_c3_s75 = (direct_out_b7000001_c3_s36_use_e3_exclude_c3_s36 ? bank_26_p1_rdata : 32'd0);
wire [31:0] direct_out_b7000001_c3_s76_use_e3_exclude_c3_s76 = (lreg_b7000001_c0_s608_608 ? 32'd0 : direct_out_b7000001_c3_s75_use_e3_exclude_c3_s75);
wire [31:0] direct_out_b7000001_c3_s78_use_e3_exclude_c3_s78 = (direct_out_b7000001_c3_s54_use_e3_exclude_c3_s54 ? lreg_b7000001_c0_s609_609 : arch_r4127);
wire [31:0] direct_out_b7000001_c3_s79_use_e3_exclude_c3_s79 = (direct_out_b7000001_c3_s54_use_e3_exclude_c3_s54 ? lreg_b7000001_c0_s591_591 : arch_r4130);
wire [31:0] direct_out_b7000001_c3_s80_use_e3_exclude_c3_s80 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? lreg_b7000001_c0_s632_632 : lreg_b7000001_c0_s616_616);
wire [31:0] direct_out_b7000001_c3_s81_use_e3_exclude_c3_s81 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? arch_r4148 : lreg_b7000001_c0_s617_617);
wire [31:0] direct_out_b7000001_c3_s82_use_e3_exclude_c3_s82 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? arch_r4146 : lreg_b7000001_c0_s618_618);
wire [31:0] direct_out_b7000001_c3_s83_use_e3_exclude_c3_s83 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? arch_r4145 : lreg_b7000001_c0_s619_619);
wire [31:0] direct_out_b7000001_c3_s84_use_e3_exclude_c3_s84 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? arch_r4144 : lreg_b7000001_c0_s620_620);
wire [31:0] direct_out_b7000001_c3_s85_use_e3_exclude_c3_s85 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? arch_r4143 : lreg_b7000001_c0_s621_621);
wire [31:0] direct_out_b7000001_c3_s86_use_e3_exclude_c3_s86 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? arch_r4141 : lreg_b7000001_c0_s622_622);
wire [31:0] direct_out_b7000001_c3_s87_use_e3_exclude_c3_s87 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? arch_r4139 : lreg_b7000001_c0_s623_623);
wire [31:0] direct_out_b7000001_c3_s88_use_e3_exclude_c3_s88 = (direct_out_b7000001_c3_s36_use_e3_exclude_c3_s36 ? arch_r4102 : direct_out_b7000001_c3_s69_use_e3_exclude_c3_s69);
wire [2:0] direct_out_b7000001_c3_s89_use_e3_exclude_c3_s89 = (lreg_b7000001_c0_s611_611 ? 3'd5 : direct_out_b7000001_c3_s59_use_e3_exclude_c3_s59);
assign direct_out_b7000001_c3_s90_use_e3_exclude_c3_s90 = (direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 ? 1'd0 : arch_r4159);
wire [19:0] direct_out_b7000001_c3_s91_use_e3_exclude_c3_s91 = (direct_out_b7000001_c3_s54_use_e3_exclude_c3_s54 ? lreg_b7000001_c0_s662_662 : arch_r4126);
wire [23:0] direct_out_b7000001_c3_s92_use_e3_exclude_c3_s92 = (direct_out_b7000001_c3_s54_use_e3_exclude_c3_s54 ? lreg_b7000001_c0_s665_665 : arch_r4131);
wire direct_out_b7000001_c3_s93_use_e3_exclude_c3_s93 = (direct_out_b7000001_c3_s73_use_e3_exclude_c3_s73 & lreg_b7000001_c0_s637_637);
assign direct_out_b7000001_c3_s94_use_e3_exclude_c3_s94 = (lreg_b7000001_c2_s93_93 | direct_out_b7000001_c3_s60_use_e3_exclude_c3_s60);
assign direct_out_b7000001_c3_s95_use_e3_exclude_c3_s95 = (direct_out_b7000001_c3_s18_use_e3_exclude_c3_s18 ? 1'd0 : lreg_b7000001_c1_s36_36);
wire [3:0] direct_out_b7000001_c3_s96_use_e3_exclude_c3_s96 = (direct_out_b7000001_c3_s74_use_e3_exclude_c3_s74 ? {{2{1'b0}}, direct_out_b7000001_c3_s72_use_e3_exclude_c3_s72} : lreg_b7000001_c2_s117_117);
wire [7:0] direct_out_b7000001_c3_s97_use_e3_exclude_c3_s97 = (direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 ? lreg_b7000001_c0_s188_188 : arch_r4152);
wire [3:0] direct_out_b7000001_c3_s98_use_e3_exclude_c3_s98 = (direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 ? lreg_b7000001_c0_s225_225 : arch_r4153);
wire [5:0] direct_out_b7000001_c3_s99_use_e3_exclude_c3_s99 = (direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 ? lreg_b7000001_c0_s236_236 : arch_r4154);
wire [5:0] direct_out_b7000001_c3_s100_use_e3_exclude_c3_s100 = (direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 ? lreg_b7000001_c0_s274_274 : arch_r4155);
wire [31:0] direct_out_b7000001_c3_s101_use_e3_exclude_c3_s101 = (direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 ? arch_r4128 : arch_r4156);
wire [16:0] direct_out_b7000001_c3_s102_use_e3_exclude_c3_s102 = (direct_out_b7000001_c3_s15_use_e3_exclude_c3_s15 ? lreg_b7000001_c1_s21_21 : arch_r4230);
wire direct_out_b7000001_c3_s103_use_e3_exclude_c3_s103 = (lreg_b7000001_c0_s658_658 & direct_out_b7000001_c3_s77_use_e3_exclude_c3_s77);
wire direct_out_b7000001_c3_s104_use_e3_exclude_c3_s104 = (direct_out_b7000001_c3_s103_use_e3_exclude_c3_s103 ? lreg_b7000001_c0_s677_677 : 1'd1);
wire [19:0] direct_out_b7000001_c3_s105_use_e3_exclude_c3_s105 = (lreg_b7000001_c0_s550_550 ? lreg_b7000001_c0_s662_662 : direct_out_b7000001_c3_s91_use_e3_exclude_c3_s91);
wire [31:0] direct_out_b7000001_c3_s106_use_e3_exclude_c3_s106 = (lreg_b7000001_c0_s550_550 ? lreg_b7000001_c0_s609_609 : direct_out_b7000001_c3_s78_use_e3_exclude_c3_s78);
wire [31:0] direct_out_b7000001_c3_s107_use_e3_exclude_c3_s107 = (lreg_b7000001_c0_s550_550 ? lreg_b7000001_c0_s591_591 : direct_out_b7000001_c3_s79_use_e3_exclude_c3_s79);
wire [23:0] direct_out_b7000001_c3_s108_use_e3_exclude_c3_s108 = (lreg_b7000001_c0_s550_550 ? lreg_b7000001_c0_s665_665 : direct_out_b7000001_c3_s92_use_e3_exclude_c3_s92);
wire direct_out_b7000001_c3_s111_use_e3_exclude_c3_s111 = (direct_out_b7000001_c3_s36_use_e3_exclude_c3_s36 | lreg_b7000001_c0_s552_552);
wire direct_out_b7000001_c3_s112_use_e3_exclude_c3_s112 = (direct_out_b7000001_c3_s111_use_e3_exclude_c3_s111 | lreg_b7000001_c0_s562_562);
wire [31:0] direct_out_b7000001_c3_s113_use_e3_exclude_c3_s113 = (direct_out_b7000001_c3_s112_use_e3_exclude_c3_s112 ? lreg_b7000001_c1_s38_38 : direct_out_b7000001_c3_s87_use_e3_exclude_c3_s87);
wire [31:0] direct_out_b7000001_c3_s114_use_e3_exclude_c3_s114 = (direct_out_b7000001_c3_s112_use_e3_exclude_c3_s112 ? lreg_b7000001_c1_s39_39 : direct_out_b7000001_c3_s86_use_e3_exclude_c3_s86);
wire [31:0] direct_out_b7000001_c3_s115_use_e3_exclude_c3_s115 = (direct_out_b7000001_c3_s112_use_e3_exclude_c3_s112 ? lreg_b7000001_c1_s40_40 : direct_out_b7000001_c3_s85_use_e3_exclude_c3_s85);
wire [31:0] direct_out_b7000001_c3_s116_use_e3_exclude_c3_s116 = (direct_out_b7000001_c3_s112_use_e3_exclude_c3_s112 ? lreg_b7000001_c1_s41_41 : direct_out_b7000001_c3_s84_use_e3_exclude_c3_s84);
wire [31:0] direct_out_b7000001_c3_s117_use_e3_exclude_c3_s117 = (direct_out_b7000001_c3_s112_use_e3_exclude_c3_s112 ? lreg_b7000001_c1_s42_42 : direct_out_b7000001_c3_s83_use_e3_exclude_c3_s83);
wire [31:0] direct_out_b7000001_c3_s118_use_e3_exclude_c3_s118 = (direct_out_b7000001_c3_s112_use_e3_exclude_c3_s112 ? lreg_b7000001_c1_s43_43 : direct_out_b7000001_c3_s82_use_e3_exclude_c3_s82);
wire [31:0] direct_out_b7000001_c3_s119_use_e3_exclude_c3_s119 = (lreg_b7000001_c0_s608_608 ? lreg_b7000001_c0_s650_650 : direct_out_b7000001_c3_s88_use_e3_exclude_c3_s88);
wire [31:0] direct_out_b7000001_c3_s120_use_e3_exclude_c3_s120 = (direct_out_b7000001_c3_s112_use_e3_exclude_c3_s112 ? lreg_b7000001_c1_s44_44 : direct_out_b7000001_c3_s81_use_e3_exclude_c3_s81);
wire direct_out_b7000001_c3_s121_use_e3_exclude_c3_s121 = (direct_out_b7000001_c3_s36_use_e3_exclude_c3_s36 | lreg_b7000001_c0_s608_608);
wire direct_out_b7000001_c3_s122_use_e3_exclude_c3_s122 = (direct_out_b7000001_c3_s71_use_e3_exclude_c3_s71 | lreg_b7000001_c0_s634_634);
wire direct_out_b7000001_c3_s123_use_e3_exclude_c3_s123 = (direct_out_b7000001_c3_s93_use_e3_exclude_c3_s93 ? arch_r4161 : 1'd1);
wire direct_out_b7000001_c3_s124_use_e3_exclude_c3_s124 = (direct_out_b7000001_c3_s122_use_e3_exclude_c3_s122 ? lreg_b7000001_c0_s678_678 : direct_out_b7000001_c3_s123_use_e3_exclude_c3_s123);
wire direct_out_b7000001_c3_s126_use_e3_exclude_c3_s126 = (direct_out_b7000001_c3_s111_use_e3_exclude_c3_s111 ? lreg_b7000001_c0_s598_598 : direct_out_b7000001_c3_s65_use_e3_exclude_c3_s65);
wire direct_out_b7000001_c3_s127_use_e3_exclude_c3_s127 = (direct_out_b7000001_c3_s16_use_e3_exclude_c3_s16 ? 1'd1 : arch_r4151);
wire direct_out_b7000001_c3_s128_use_e3_exclude_c3_s128 = (lreg_b7000001_c0_s552_552 ? 1'd0 : direct_out_b7000001_c3_s127_use_e3_exclude_c3_s127);
wire direct_out_b7000001_c3_s129_use_e3_exclude_c3_s129 = (direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9 ? 1'd0 : arch_r4137);
assign direct_out_b7000001_c4_s0_use_e4_exclude_c4_s0 = (lreg_b7000001_c0_s272_272 ? bank_21_p1_rdata : 32'd0);
assign direct_out_b7000001_c4_s3_use_e4_exclude_c4_s3 = ($unsigned({{2{1'b0}}, direct_out_b7000001_c4_s1_use_e4_exclude_c4_s1}) == $unsigned(arch_r4229));
wire direct_out_b7000001_c4_s6_use_e4_exclude_c4_s6 = (direct_out_b7000001_c4_s5_use_e4_exclude_c4_s5 & lreg_b7000001_c0_s272_272);
assign direct_out_b7000001_c4_s7_use_e4_exclude_c4_s7 = (direct_out_b7000001_c4_s6_use_e4_exclude_c4_s6 ? mem_ld_k31_p1_w256u : 256'd0);
wire direct_out_b7000001_c4_s12_use_e4_exclude_c4_s12 = (direct_out_b7000001_c4_s11_use_e4_exclude_c4_s11 & lreg_b7000001_c0_s272_272);
assign direct_out_b7000001_c4_s13_use_e4_exclude_c4_s13 = (direct_out_b7000001_c4_s12_use_e4_exclude_c4_s12 ? mem_ld_k35_p1_w256u : 256'd0);
wire direct_out_b7000001_c4_s30_use_e4_exclude_c4_s30 = (direct_out_b7000001_c4_s25_use_e4_exclude_c4_s25 & lreg_b7000001_c0_s272_272);
assign direct_out_b7000001_c4_s31_use_e4_exclude_c4_s31 = (lreg_b7000001_c3_s29_29 ? mem_ld_k17_p1_w256u : 256'd0);
assign direct_out_b7000001_c4_s39_use_e4_exclude_c4_s39 = (lreg_b7000001_c3_s36_36 ? bank_21_p1_rdata : 32'd0);
assign direct_out_b7000001_c4_s41_use_e4_exclude_c4_s41 = ($unsigned({{28{1'b0}}, direct_out_b7000001_c4_s33_use_e4_exclude_c4_s33}) == $unsigned(arch_r4474));
assign direct_out_b7000001_c4_s42_use_e4_exclude_c4_s42 = ($unsigned({{24{1'b0}}, direct_out_b7000001_c4_s34_use_e4_exclude_c4_s34}) == $unsigned(arch_r4473));
assign direct_out_b7000001_c4_s43_use_e4_exclude_c4_s43 = ($unsigned({{26{1'b0}}, direct_out_b7000001_c4_s36_use_e4_exclude_c4_s36}) == $unsigned(arch_r4475));
assign direct_out_b7000001_c4_s44_use_e4_exclude_c4_s44 = ($unsigned({{26{1'b0}}, direct_out_b7000001_c4_s38_use_e4_exclude_c4_s38}) == $unsigned(arch_r4476));
assign direct_out_b7000001_c4_s47_use_e4_exclude_c4_s47 = ($unsigned({{2{1'b0}}, direct_out_b7000001_c4_s40_use_e4_exclude_c4_s40}) == $unsigned(arch_r4229));
assign direct_out_b7000001_c4_s50_use_e4_exclude_c4_s50 = (lreg_b7000001_c3_s29_29 & direct_out_b7000001_c4_s49_use_e4_exclude_c4_s49);
assign direct_out_b7000001_c4_s52_use_e4_exclude_c4_s52 = (lreg_b7000001_c2_s56_56 & direct_out_b7000001_c4_s50_use_e4_exclude_c4_s50);
assign direct_out_b7000001_c4_s53_use_e4_exclude_c4_s53 = (direct_out_b7000001_c4_s52_use_e4_exclude_c4_s52 & lreg_b7000001_c2_s62_62);
assign direct_out_b7000001_c4_s54_use_e4_exclude_c4_s54 = (lreg_b7000001_c0_s408_408 & direct_out_b7000001_c4_s53_use_e4_exclude_c4_s53);
assign direct_out_b7000001_c4_s56_use_e4_exclude_c4_s56 = ({{17{1'b0}}, lreg_b7000001_c2_s2_2_read_capture_b1_c2_s2_row_read_e4_age2_r0} << 17);
wire direct_out_b7000001_c4_s58_use_e4_exclude_c4_s58 = (direct_out_b7000001_c4_s55_use_e4_exclude_c4_s55[0] & lreg_b7000001_c2_s74_74);
wire direct_out_b7000001_c4_s63_use_e4_exclude_c4_s63 = (direct_out_b7000001_c4_s57_use_e4_exclude_c4_s57 & lreg_b7000001_c2_s62_62);
assign direct_out_b7000001_c4_s64_use_e4_exclude_c4_s64 = (lreg_b7000001_c2_s80_80 | direct_out_b7000001_c4_s58_use_e4_exclude_c4_s58);
assign direct_out_b7000001_c4_s67_use_e4_exclude_c4_s67 = (direct_out_b7000001_c4_s60_use_e4_exclude_c4_s60 & lreg_b7000001_c3_s36_36);
wire direct_out_b7000001_c4_s68_use_e4_exclude_c4_s68 = (lreg_b7000001_c2_s85_85 & direct_out_b7000001_c4_s63_use_e4_exclude_c4_s63);
assign direct_out_b7000001_c4_s70_use_e4_exclude_c4_s70 = (direct_out_b7000001_c4_s66_use_e4_exclude_c4_s66 | arch_r4132);
wire direct_out_b7000001_c4_s71_use_e4_exclude_c4_s71 = (lreg_b7000001_c2_s100_100 & direct_out_b7000001_c4_s68_use_e4_exclude_c4_s68);
assign direct_out_b7000001_c4_s73_use_e4_exclude_c4_s73 = (direct_out_b7000001_c4_s62_use_e4_exclude_c4_s62 & lreg_b7000001_c3_s36_36);
assign direct_out_b7000001_c4_s74_use_e4_exclude_c4_s74 = (lreg_b7000001_c0_s557_557 & direct_out_b7000001_c4_s72_use_e4_exclude_c4_s72);
wire direct_out_b7000001_c4_s76_use_e4_exclude_c4_s76 = ($unsigned(lreg_b7000001_c3_s40_40) < $unsigned(32'd35841));
assign direct_out_b7000001_c4_s79_use_e4_exclude_c4_s79 = (direct_out_b7000001_c4_s59_use_e4_exclude_c4_s59 & lreg_b7000001_c3_s36_36);
assign direct_out_b7000001_c4_s81_use_e4_exclude_c4_s81 = (lreg_b7000001_c2_s106_106 & direct_out_b7000001_c4_s71_use_e4_exclude_c4_s71);
assign direct_out_b7000001_c4_s82_use_e4_exclude_c4_s82 = (lreg_b7000001_c0_s560_560 & direct_out_b7000001_c4_s72_use_e4_exclude_c4_s72);
assign direct_out_b7000001_c4_s84_use_e4_exclude_c4_s84 = (direct_out_b7000001_c4_s81_use_e4_exclude_c4_s81 ? lreg_b7000001_c2_s109_109 : lreg_b7000001_c2_s111_111);
wire [31:0] direct_out_b7000001_c4_s85_use_e4_exclude_c4_s85 = (direct_out_b7000001_c4_s80_use_e4_exclude_c4_s80 | {{27{1'b0}}, arch_r4110});
wire direct_out_b7000001_c4_s87_use_e4_exclude_c4_s87 = (lreg_b7000001_c2_s112_112 | direct_out_b7000001_c4_s86_use_e4_exclude_c4_s86);
wire direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 = (direct_out_b7000001_c4_s75_use_e4_exclude_c4_s75 & lreg_b7000001_c2_s108_108);
assign direct_out_b7000001_c4_s89_use_e4_exclude_c4_s89 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 | lreg_b7000001_c2_s113_113);
assign direct_out_b7000001_c4_s90_use_e4_exclude_c4_s90 = (lreg_b7000001_c2_s114_114 | direct_out_b7000001_c4_s83_use_e4_exclude_c4_s83);
assign direct_out_b7000001_c4_s91_use_e4_exclude_c4_s91 = (lreg_b7000001_c3_s66_66 & direct_out_b7000001_c4_s76_use_e4_exclude_c4_s76);
assign direct_out_b7000001_c4_s92_use_e4_exclude_c4_s92 = (direct_out_b7000001_c4_s91_use_e4_exclude_c4_s91 & lreg_b7000001_c0_s598_598);
wire direct_out_b7000001_c4_s95_use_e4_exclude_c4_s95 = (lreg_b7000001_c2_s114_114 | direct_out_b7000001_c4_s87_use_e4_exclude_c4_s87);
wire direct_out_b7000001_c4_s96_use_e4_exclude_c4_s96 = (lreg_b7000001_c1_s68_68 | direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88);
wire [31:0] direct_out_b7000001_c4_s98_use_e4_exclude_c4_s98 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4891 : arch_r4190);
wire [31:0] direct_out_b7000001_c4_s99_use_e4_exclude_c4_s99 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4454 : arch_r4191);
wire [31:0] direct_out_b7000001_c4_s100_use_e4_exclude_c4_s100 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4467 : arch_r4192);
wire [31:0] direct_out_b7000001_c4_s101_use_e4_exclude_c4_s101 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4468 : arch_r4193);
wire [31:0] direct_out_b7000001_c4_s102_use_e4_exclude_c4_s102 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4469 : arch_r4194);
wire [31:0] direct_out_b7000001_c4_s103_use_e4_exclude_c4_s103 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4470 : arch_r4195);
wire [31:0] direct_out_b7000001_c4_s104_use_e4_exclude_c4_s104 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4455 : arch_r4196);
wire [31:0] direct_out_b7000001_c4_s105_use_e4_exclude_c4_s105 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4456 : arch_r4197);
wire [31:0] direct_out_b7000001_c4_s106_use_e4_exclude_c4_s106 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4457 : arch_r4198);
wire [31:0] direct_out_b7000001_c4_s107_use_e4_exclude_c4_s107 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4458 : arch_r4199);
wire [31:0] direct_out_b7000001_c4_s108_use_e4_exclude_c4_s108 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4459 : arch_r4200);
wire [31:0] direct_out_b7000001_c4_s109_use_e4_exclude_c4_s109 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4460 : arch_r4201);
wire [31:0] direct_out_b7000001_c4_s110_use_e4_exclude_c4_s110 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4461 : arch_r4202);
wire [31:0] direct_out_b7000001_c4_s111_use_e4_exclude_c4_s111 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4462 : arch_r4203);
wire [31:0] direct_out_b7000001_c4_s112_use_e4_exclude_c4_s112 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4463 : arch_r4204);
wire [31:0] direct_out_b7000001_c4_s113_use_e4_exclude_c4_s113 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4464 : arch_r4205);
wire [31:0] direct_out_b7000001_c4_s114_use_e4_exclude_c4_s114 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4465 : arch_r4206);
wire [31:0] direct_out_b7000001_c4_s115_use_e4_exclude_c4_s115 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4466 : arch_r4207);
assign memory_piece_b1_s0_c2_r4_use_e4_exclude_c4_s116 = (lreg_b7000001_c2_s0_0 >> 128);
wire [31:0] direct_out_b7000001_c4_s117_use_e4_exclude_c4_s117 = (lreg_b7000001_c0_s608_608 ? 32'd0 : direct_out_b7000001_c4_s85_use_e4_exclude_c4_s85);
wire [4:0] direct_out_b7000001_c4_s118_use_e4_exclude_c4_s118 = (direct_out_b7000001_c4_s94_use_e4_exclude_c4_s94 ? 5'd10 : arch_r4119);
wire [31:0] direct_out_b7000001_c4_s120_use_e4_exclude_c4_s120 = (lreg_b7000001_c3_s9_9 ? bank_26_p1_rdata : 32'd0);
wire [31:0] direct_out_b7000001_c4_s121_use_e4_exclude_c4_s121 = (lreg_b7000001_c3_s9_9 ? direct_out_b7000001_c4_s120_use_e4_exclude_c4_s120 : lreg_b7000001_c0_s615_615);
wire [31:0] direct_out_b7000001_c4_s122_use_e4_exclude_c4_s122 = (direct_out_b7000001_c4_s79_use_e4_exclude_c4_s79 ? lreg_b7000001_c3_s68_68 : lreg_b7000001_c3_s46_46);
assign direct_out_b7000001_c4_s124_use_e4_exclude_c4_s124 = (lreg_b7000001_c2_s115_115 & direct_out_b7000001_c4_s68_use_e4_exclude_c4_s68);
assign direct_out_b7000001_c4_s126_use_e4_exclude_c4_s126 = (lreg_b7000001_c2_s83_83 & direct_out_b7000001_c4_s63_use_e4_exclude_c4_s63);
assign direct_out_b7000001_c4_s127_use_e4_exclude_c4_s127 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? 1'd1 : lreg_b7000001_c0_s670_670);
wire direct_out_b7000001_c4_s129_use_e4_exclude_c4_s129 = (lreg_b7000001_c3_s36_36 & direct_out_b7000001_c4_s97_use_e4_exclude_c4_s97);
wire direct_out_b7000001_c4_s130_use_e4_exclude_c4_s130 = (lreg_b7000001_c2_s120_120 & direct_out_b7000001_c4_s71_use_e4_exclude_c4_s71);
assign direct_out_b7000001_c4_s132_use_e4_exclude_c4_s132 = (lreg_b7000001_c0_s511_511 | direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88);
wire direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 = (lreg_b7000001_c0_s631_631 | direct_out_b7000001_c4_s96_use_e4_exclude_c4_s96);
wire [31:0] direct_out_b7000001_c4_s135_use_e4_exclude_c4_s135 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s98_use_e4_exclude_c4_s98 : arch_r4225);
wire [31:0] direct_out_b7000001_c4_s136_use_e4_exclude_c4_s136 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s99_use_e4_exclude_c4_s99 : arch_r4226);
wire [31:0] direct_out_b7000001_c4_s137_use_e4_exclude_c4_s137 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s100_use_e4_exclude_c4_s100 : arch_r4227);
wire [31:0] direct_out_b7000001_c4_s138_use_e4_exclude_c4_s138 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s101_use_e4_exclude_c4_s101 : arch_r4228);
wire [31:0] direct_out_b7000001_c4_s139_use_e4_exclude_c4_s139 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s102_use_e4_exclude_c4_s102 : arch_r4223);
wire [31:0] direct_out_b7000001_c4_s140_use_e4_exclude_c4_s140 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s103_use_e4_exclude_c4_s103 : arch_r4224);
wire [31:0] direct_out_b7000001_c4_s141_use_e4_exclude_c4_s141 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s104_use_e4_exclude_c4_s104 : arch_r4208);
wire [31:0] direct_out_b7000001_c4_s142_use_e4_exclude_c4_s142 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s105_use_e4_exclude_c4_s105 : arch_r4209);
wire [31:0] direct_out_b7000001_c4_s143_use_e4_exclude_c4_s143 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s106_use_e4_exclude_c4_s106 : arch_r4210);
wire [31:0] direct_out_b7000001_c4_s144_use_e4_exclude_c4_s144 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s107_use_e4_exclude_c4_s107 : arch_r4211);
wire [31:0] direct_out_b7000001_c4_s145_use_e4_exclude_c4_s145 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s108_use_e4_exclude_c4_s108 : arch_r4212);
wire [31:0] direct_out_b7000001_c4_s146_use_e4_exclude_c4_s146 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s109_use_e4_exclude_c4_s109 : arch_r4213);
wire [31:0] direct_out_b7000001_c4_s147_use_e4_exclude_c4_s147 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s110_use_e4_exclude_c4_s110 : arch_r4214);
wire [31:0] direct_out_b7000001_c4_s148_use_e4_exclude_c4_s148 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s111_use_e4_exclude_c4_s111 : arch_r4215);
wire [31:0] direct_out_b7000001_c4_s149_use_e4_exclude_c4_s149 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s112_use_e4_exclude_c4_s112 : arch_r4216);
wire [31:0] direct_out_b7000001_c4_s150_use_e4_exclude_c4_s150 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s113_use_e4_exclude_c4_s113 : arch_r4217);
wire [31:0] direct_out_b7000001_c4_s151_use_e4_exclude_c4_s151 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s114_use_e4_exclude_c4_s114 : arch_r4218);
wire [31:0] direct_out_b7000001_c4_s152_use_e4_exclude_c4_s152 = (direct_out_b7000001_c4_s134_use_e4_exclude_c4_s134 ? direct_out_b7000001_c4_s115_use_e4_exclude_c4_s115 : arch_r4219);
wire [31:0] direct_out_b7000001_c4_s153_use_e4_exclude_c4_s153 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4455 : arch_r4208);
wire [31:0] direct_out_b7000001_c4_s154_use_e4_exclude_c4_s154 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4456 : arch_r4209);
wire [31:0] direct_out_b7000001_c4_s155_use_e4_exclude_c4_s155 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4457 : arch_r4210);
wire [31:0] direct_out_b7000001_c4_s156_use_e4_exclude_c4_s156 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4458 : arch_r4211);
wire [31:0] direct_out_b7000001_c4_s157_use_e4_exclude_c4_s157 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4459 : arch_r4212);
wire [31:0] direct_out_b7000001_c4_s158_use_e4_exclude_c4_s158 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4460 : arch_r4213);
wire [31:0] direct_out_b7000001_c4_s159_use_e4_exclude_c4_s159 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4461 : arch_r4214);
wire [31:0] direct_out_b7000001_c4_s160_use_e4_exclude_c4_s160 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4462 : arch_r4215);
wire [31:0] direct_out_b7000001_c4_s161_use_e4_exclude_c4_s161 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4463 : arch_r4216);
wire [31:0] direct_out_b7000001_c4_s162_use_e4_exclude_c4_s162 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4464 : arch_r4217);
wire [31:0] direct_out_b7000001_c4_s163_use_e4_exclude_c4_s163 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4465 : arch_r4218);
wire [31:0] direct_out_b7000001_c4_s164_use_e4_exclude_c4_s164 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4466 : arch_r4219);
wire [31:0] direct_out_b7000001_c4_s165_use_e4_exclude_c4_s165 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4469 : arch_r4223);
wire [31:0] direct_out_b7000001_c4_s166_use_e4_exclude_c4_s166 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4470 : arch_r4224);
wire [31:0] direct_out_b7000001_c4_s167_use_e4_exclude_c4_s167 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4891 : arch_r4225);
wire [31:0] direct_out_b7000001_c4_s168_use_e4_exclude_c4_s168 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4454 : arch_r4226);
wire [31:0] direct_out_b7000001_c4_s169_use_e4_exclude_c4_s169 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4467 : arch_r4227);
wire [31:0] direct_out_b7000001_c4_s170_use_e4_exclude_c4_s170 = (direct_out_b7000001_c4_s88_use_e4_exclude_c4_s88 ? arch_r4468 : arch_r4228);
wire [255:0] store_b1_c4_s171_payload_use_e4 = {arch_r4148, arch_r4147, arch_r4146, arch_r4145, arch_r4144, arch_r4143, arch_r4141, arch_r4139};
wire [31:0] direct_out_b7000001_c4_s172_use_e4_exclude_c4_s172 = (lreg_b7000001_c1_s11_11 ? direct_out_b7000001_c4_s116_use_e4_exclude_c4_s116 : arch_r4128);
wire [31:0] direct_out_b7000001_c4_s174_use_e4_exclude_c4_s174 = ({{29{1'b0}}, direct_out_b7000001_c4_s125_use_e4_exclude_c4_s125} | lreg_b7000001_c0_s299_299);
wire [31:0] direct_out_b7000001_c4_s176_use_e4_exclude_c4_s176 = (lreg_b7000001_c3_s121_121 ? direct_out_b7000001_c4_s117_use_e4_exclude_c4_s117 : lreg_b7000001_c3_s80_80);
wire [31:0] direct_out_b7000001_c4_s177_use_e4_exclude_c4_s177 = (lreg_b7000001_c3_s121_121 ? lreg_b7000001_c3_s76_76 : direct_out_b7000001_c4_s121_use_e4_exclude_c4_s121);
wire direct_out_b7000001_c4_s178_use_e4_exclude_c4_s178 = (lreg_b7000001_c3_s111_111 & direct_out_b7000001_c4_s119_use_e4_exclude_c4_s119);
wire direct_out_b7000001_c4_s179_use_e4_exclude_c4_s179 = (direct_out_b7000001_c4_s178_use_e4_exclude_c4_s178 ? 1'd0 : lreg_b7000001_c3_s125_125);
wire [31:0] direct_out_b7000001_c4_s180_use_e4_exclude_c4_s180 = (direct_out_b7000001_c4_s129_use_e4_exclude_c4_s129 ? {{15{1'b0}}, lreg_b7000001_c0_s321_321} : lreg_b7000001_c3_s22_22);
wire [31:0] direct_out_b7000001_c4_s181_use_e4_exclude_c4_s181 = (lreg_b7000001_c0_s552_552 ? 32'd0 : direct_out_b7000001_c4_s122_use_e4_exclude_c4_s122);
wire direct_out_b7000001_c5_s4_use_e5_exclude_c5_s4 = (!(|{{22{1'b0}}, lreg_b7000001_c4_s15_15}));
wire direct_out_b7000001_c5_s5_use_e5_exclude_c5_s5 = (!(|{{22{1'b0}}, lreg_b7000001_c4_s16_16}));
assign direct_out_b7000001_c5_s6_use_e5_exclude_c5_s6 = (direct_out_b7000001_c5_s4_use_e5_exclude_c5_s4 ? {{1{1'b0}}, lreg_b7000001_c0_s279_279} : lreg_b7000001_c4_s15_15);
assign direct_out_b7000001_c5_s8_use_e5_exclude_c5_s8 = (direct_out_b7000001_c5_s5_use_e5_exclude_c5_s5 ? {{1{1'b0}}, lreg_b7000001_c0_s279_279} : lreg_b7000001_c4_s16_16);
wire [18:0] direct_out_b7000001_c5_s10_use_e5_exclude_c5_s10 = (lreg_b7000001_c4_s18_18 | direct_out_b7000001_c5_s7_use_e5_exclude_c5_s7);
wire [18:0] direct_out_b7000001_c5_s11_use_e5_exclude_c5_s11 = (lreg_b7000001_c4_s20_20 | direct_out_b7000001_c5_s9_use_e5_exclude_c5_s9);
assign direct_out_b7000001_c5_s12_use_e5_exclude_c5_s12 = (lreg_b7000001_c4_s24_24 | {{12{1'b0}}, direct_out_b7000001_c5_s10_use_e5_exclude_c5_s10});
wire [30:0] direct_out_b7000001_c5_s14_use_e5_exclude_c5_s14 = (lreg_b7000001_c4_s29_29 | {{12{1'b0}}, direct_out_b7000001_c5_s11_use_e5_exclude_c5_s11});
assign direct_out_b7000001_c5_s15_use_e5_exclude_c5_s15 = (lreg_b7000001_c4_s30_30 ? 31'd0 : direct_out_b7000001_c5_s14_use_e5_exclude_c5_s14);
assign direct_out_b7000001_c5_s16_use_e5_exclude_c5_s16 = (lreg_b7000001_c4_s6_6 ? direct_out_b7000001_c5_s13_use_e5_exclude_c5_s13 : 32'd0);
assign direct_out_b7000001_c5_s18_use_e5_exclude_c5_s18 = (lreg_b7000001_c1_s28_28 ? bank_21_p1_rdata : 32'd0);
wire [2:0] direct_out_b7000001_c5_s20_use_e5_exclude_c5_s20 = (direct_out_b7000001_c5_s3_use_e5_exclude_c5_s3 ? lreg_b7000001_c3_s59_59 : 3'd2);
wire [2:0] direct_out_b7000001_c5_s21_use_e5_exclude_c5_s21 = (lreg_b7000001_c0_s272_272 ? direct_out_b7000001_c5_s20_use_e5_exclude_c5_s20 : 3'd4);
wire direct_out_b7000001_c5_s22_use_e5_exclude_c5_s22 = ($unsigned({{2{1'b0}}, direct_out_b7000001_c5_s19_use_e5_exclude_c5_s19}) == $unsigned(arch_r4229));
assign direct_out_b7000001_c5_s24_use_e5_exclude_c5_s24 = (lreg_b7000001_c1_s28_28 & direct_out_b7000001_c5_s22_use_e5_exclude_c5_s22);
wire [2:0] direct_out_b7000001_c5_s25_use_e5_exclude_c5_s25 = (lreg_b7000001_c0_s605_605 ? direct_out_b7000001_c5_s21_use_e5_exclude_c5_s21 : 3'd1);
wire direct_out_b7000001_c5_s27_use_e5_exclude_c5_s27 = (!lreg_b7000001_c4_s123_123);
wire [4:0] direct_out_b7000001_c5_s28_use_e5_exclude_c5_s28 = (lreg_b7000001_c4_s95_95 ? lreg_b7000001_c4_s93_93 : lreg_b7000001_c4_s118_118);
wire direct_out_b7000001_c5_s31_use_e5_exclude_c5_s31 = (lreg_b7000001_c4_s94_94 | lreg_b7000001_c4_s123_123);
wire direct_out_b7000001_c5_s32_use_e5_exclude_c5_s32 = (direct_out_b7000001_c5_s31_use_e5_exclude_c5_s31 ? direct_out_b7000001_c5_s27_use_e5_exclude_c5_s27 : arch_r4132);
wire [2:0] direct_out_b7000001_c5_s33_use_e5_exclude_c5_s33 = (lreg_b7000001_c1_s37_37 ? direct_out_b7000001_c5_s25_use_e5_exclude_c5_s25 : lreg_b7000001_c3_s89_89);
wire [255:0] store_b1_c5_s34_payload_use_e5 = {arch_r4188, arch_r4102, arch_r4186, arch_r4185, arch_r4184, arch_r4183, arch_r4182, arch_r4181};
wire [255:0] store_b1_c5_s35_payload_use_e5 = {arch_r4188, arch_r4102, arch_r4186, arch_r4185, arch_r4184, arch_r4183, arch_r4182, arch_r4181};
wire [255:0] store_b1_c5_s36_payload_use_e5 = {arch_r4188, arch_r4102, arch_r4186, arch_r4185, arch_r4184, arch_r4183, arch_r4182, arch_r4181};
wire [31:0] store_b1_c5_s37_payload_use_e5 = lreg_b7000001_c4_s174_174;
wire [4:0] direct_out_b7000001_c5_s38_use_e5_exclude_c5_s38 = (lreg_b7000001_c0_s552_552 ? 5'd22 : direct_out_b7000001_c5_s28_use_e5_exclude_c5_s28);
assign direct_out_b7000001_c5_s39_use_e5_exclude_c5_s39 = (lreg_b7000001_c1_s28_28 ? mem_ld_k17_p1_w256u : 256'd0);
wire [31:0] direct_out_b7000001_c5_s40_use_e5_exclude_c5_s40 = (lreg_b7000001_c1_s28_28 ? memory_piece_b1_s39_c5_r3_use_e5_exclude_c5_s40 : arch_r4105);
wire [31:0] direct_out_b7000001_c5_s41_use_e5_exclude_c5_s41 = (lreg_b7000001_c1_s28_28 ? memory_piece_b1_s39_c5_r4_use_e5_exclude_c5_s41 : arch_r4104);
wire [31:0] direct_out_b7000001_c5_s42_use_e5_exclude_c5_s42 = (lreg_b7000001_c1_s28_28 ? memory_piece_b1_s39_c5_r5_use_e5_exclude_c5_s42 : arch_r4103);
wire [31:0] direct_out_b7000001_c5_s43_use_e5_exclude_c5_s43 = (lreg_b7000001_c1_s28_28 ? memory_piece_b1_s39_c5_r6_use_e5_exclude_c5_s43 : arch_r4102);
assign direct_out_b7000001_c6_s0_use_e6_exclude_c6_s0 = (lreg_b7000001_c1_s28_28 ? mem_ld_k17_p1_w256u : 256'd0);
wire [31:0] direct_out_b7000001_c6_s1_use_e6_exclude_c6_s1 = (lreg_b7000001_c1_s28_28 ? memory_piece_b1_s0_c6_r1_use_e6_exclude_c6_s1 : arch_r4101);
wire [31:0] direct_out_b7000001_c6_s2_use_e6_exclude_c6_s2 = (lreg_b7000001_c1_s28_28 ? memory_piece_b1_s0_c6_r0_use_e6_exclude_c6_s2 : arch_r4099);
wire direct_out_b7000001_c6_s6_use_e6_exclude_c6_s6 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 | lreg_b7000001_c3_s36_36);
wire direct_out_b7000001_c6_s7_use_e6_exclude_c6_s7 = (lreg_b7000001_c3_s67_67 | direct_out_b7000001_c6_s6_use_e6_exclude_c6_s6);
assign direct_out_b7000001_c6_s9_use_e6_exclude_c6_s9 = (lreg_b7000001_c0_s562_562 | direct_out_b7000001_c6_s7_use_e6_exclude_c6_s7);
wire direct_out_b7000001_c6_s10_use_e6_exclude_c6_s10 = (direct_out_b7000001_c6_s8_use_e6_exclude_c6_s8 & lreg_b7000001_c2_s99_99);
assign direct_out_b7000001_c6_s12_use_e6_exclude_c6_s12 = (direct_out_b7000001_c6_s10_use_e6_exclude_c6_s10 | lreg_b7000001_c1_s28_28);
wire direct_out_b7000001_c6_s13_use_e6_exclude_c6_s13 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 | lreg_b7000001_c3_s71_71);
wire direct_out_b7000001_c6_s14_use_e6_exclude_c6_s14 = (lreg_b7000001_c0_s637_637 & direct_out_b7000001_c6_s11_use_e6_exclude_c6_s11);
wire direct_out_b7000001_c6_s16_use_e6_exclude_c6_s16 = (direct_out_b7000001_c6_s13_use_e6_exclude_c6_s13 | lreg_b7000001_c1_s33_33);
wire [31:0] store_b1_c6_s17_payload_use_e6 = lreg_b7000001_c0_s729_729;
wire [16:0] direct_out_b7000001_c6_s18_use_e6_exclude_c6_s18 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? lreg_b7000001_c0_s321_321 : arch_r4150);
wire [4:0] direct_out_b7000001_c6_s19_use_e6_exclude_c6_s19 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? arch_r4110 : arch_r4149);
wire [31:0] direct_out_b7000001_c6_s20_use_e6_exclude_c6_s20 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? arch_r4188 : arch_r4148);
wire [31:0] direct_out_b7000001_c6_s21_use_e6_exclude_c6_s21 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? arch_r4187 : arch_r4147);
wire [31:0] direct_out_b7000001_c6_s22_use_e6_exclude_c6_s22 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? arch_r4186 : arch_r4146);
wire [31:0] direct_out_b7000001_c6_s23_use_e6_exclude_c6_s23 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? arch_r4185 : arch_r4145);
wire [31:0] direct_out_b7000001_c6_s24_use_e6_exclude_c6_s24 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? arch_r4184 : arch_r4144);
wire [31:0] direct_out_b7000001_c6_s25_use_e6_exclude_c6_s25 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? arch_r4183 : arch_r4143);
wire [31:0] direct_out_b7000001_c6_s26_use_e6_exclude_c6_s26 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? arch_r4182 : arch_r4141);
wire [31:0] direct_out_b7000001_c6_s27_use_e6_exclude_c6_s27 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? arch_r4181 : arch_r4139);
wire direct_out_b7000001_c6_s28_use_e6_exclude_c6_s28 = (direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5 ? 1'd1 : lreg_b7000001_c3_s129_129);
wire direct_out_b7000001_c6_s29_use_e6_exclude_c6_s29 = (direct_out_b7000001_c6_s14_use_e6_exclude_c6_s14 & lreg_b7000001_c0_s666_666);
wire direct_out_b7000001_c6_s30_use_e6_exclude_c6_s30 = (lreg_b7000001_c0_s634_634 ? lreg_b7000001_c0_s653_653 : direct_out_b7000001_c6_s29_use_e6_exclude_c6_s29);
wire [1:0] direct_out_b7000001_c6_s31_use_e6_exclude_c6_s31 = (direct_out_b7000001_c6_s15_use_e6_exclude_c6_s15 ? lreg_b7000001_c5_s26_26 : arch_r4109);
wire [3:0] direct_out_b7000001_c6_s32_use_e6_exclude_c6_s32 = (direct_out_b7000001_c6_s16_use_e6_exclude_c6_s16 ? lreg_b7000001_c1_s35_35 : lreg_b7000001_c3_s96_96);
assign stream_capture_b1_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_capture_b1_c1_p0_ready_r0 = ((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) | ((!stream_capture_b1_c1_p0_requested_r0) & (!(endpoint0_ready & (!input_capture_p0_owner_q)))));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & ((((blk7000001_r0_c0_active & direct_out_b7000001_c0_s186_use_e0_exclude_c0_s186) | (blk7000001_r0_c1_active & stream_capture_b1_c1_p0_requested_r0)) & (!((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk7000001_r0_c1_commit)))) & (!blk7000001_r0_c1_commit))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b1_c1_p2_take_r0 = (endpoint2_handshake & (!input_capture_p2_owner_q));
wire input_capture_p2_next_owner = (((!(input_capture_p2_owner_q & (endpoint2_ready & (!endpoint2_handshake)))) & (blk7000001_r0_c0_active & direct_out_b7000001_c0_s62_use_e0_exclude_c0_s62)) ? 1'd0 : input_capture_p2_owner_q);
assign stream_capture_b1_c2_p8_take_r0 = (endpoint8_handshake & (!input_capture_p8_owner_q));
wire input_capture_p8_next_owner = (((!(input_capture_p8_owner_q & (endpoint8_ready & (!endpoint8_handshake)))) & (blk7000001_r0_c1_commit & direct_out_b7000001_c1_s12_use_e1_exclude_c1_s12)) ? 1'd0 : input_capture_p8_owner_q);
assign stream_capture_b1_c1_p9_take_r0 = (endpoint9_handshake & (!input_capture_p9_owner_q));
wire input_capture_p9_next_owner = (((!(input_capture_p9_owner_q & (endpoint9_ready & (!endpoint9_handshake)))) & (blk7000001_r0_c0_active & direct_out_b7000001_c0_s216_use_e0_exclude_c0_s216)) ? 1'd0 : input_capture_p9_owner_q);
assign stream_capture_b1_c0_p1_credit_return_r0 = (blk7000001_r0_c0_active & arch_r5442);
assign stream_payload_b1_c0_p1_r0_f0 = {{7{1'b0}}, arch_r4096};
assign stream_payload_b1_c0_p3_r0_f0 = arch_r4171;
assign stream_payload_b1_c0_p3_r0_f1 = arch_r4170;
assign stream_payload_b1_c0_p3_r0_f2 = arch_r4169;
assign stream_payload_b1_c0_p3_r0_f3 = arch_r4168;
assign stream_payload_b1_c0_p3_r0_f4 = arch_r4167;
assign stream_payload_b1_c0_p3_r0_f5 = arch_r4166;
assign stream_payload_b1_c0_p3_r0_f6 = arch_r4165;
assign stream_payload_b1_c0_p3_r0_f7 = arch_r4164;
assign stream_payload_b1_c0_p3_r0_f8 = arch_r4163;
assign stream_payload_b1_c0_p3_r0_f9 = arch_r4162;
assign stream_capture_b1_c0_p4_credit_return_r0 = (blk7000001_r0_c0_active & arch_r5410);
assign stream_payload_b1_c0_p4_r0_f0 = arch_r4125;
assign stream_payload_b1_c0_p4_r0_f1 = arch_r4124;
assign stream_payload_b1_c0_p4_r0_f2 = arch_r4123;
assign stream_payload_b1_c0_p4_r0_f3 = arch_r4122;
assign stream_payload_b1_c0_p4_r0_f4 = arch_r4121;
assign stream_payload_b1_c0_p4_r0_f5 = arch_r4220;
assign stream_payload_b1_c0_p4_r0_f6 = arch_r4221;
assign stream_payload_b1_c0_p4_r0_f7 = arch_r4222;
assign stream_capture_b1_c0_p5_credit_return_r0 = (blk7000001_r0_c0_active & arch_r4527);
assign stream_payload_b1_c0_p6_r0_f0 = arch_r4190;
assign stream_payload_b1_c0_p6_r0_f1 = arch_r4191;
assign stream_payload_b1_c0_p6_r0_f2 = arch_r4196;
assign stream_payload_b1_c0_p6_r0_f3 = arch_r4197;
assign stream_payload_b1_c0_p6_r0_f4 = arch_r4198;
assign stream_payload_b1_c0_p6_r0_f5 = arch_r4199;
assign stream_payload_b1_c0_p6_r0_f6 = arch_r4200;
assign stream_payload_b1_c0_p6_r0_f7 = arch_r4201;
assign stream_payload_b1_c0_p6_r0_f8 = arch_r4202;
assign stream_payload_b1_c0_p6_r0_f9 = arch_r4203;
assign stream_payload_b1_c0_p6_r0_f10 = arch_r4204;
assign stream_payload_b1_c0_p6_r0_f11 = arch_r4205;
assign stream_payload_b1_c0_p6_r0_f12 = arch_r4206;
assign stream_payload_b1_c0_p6_r0_f13 = arch_r4207;
assign stream_payload_b1_c0_p6_r0_f14 = arch_r4192;
assign stream_payload_b1_c0_p6_r0_f15 = arch_r4193;
assign stream_payload_b1_c0_p6_r0_f16 = arch_r4194;
assign stream_payload_b1_c0_p6_r0_f17 = arch_r4195;
assign stream_payload_b1_c5_p7_r0_f1 = lreg_b7000001_c0_s306_306;
assign stream_payload_b1_c5_p7_r0_f2 = lreg_b7000001_c0_s307_307;
assign stream_payload_b1_c6_p7_r0_f1 = {{27{1'b0}}, arch_r4110};
assign stream_payload_b1_c6_p7_r0_f2 = lreg_b7000001_c0_s729_729;
assign fu_c0_int_mul__w26__u15__s12__VDSP1_0_p0_arm1 = lreg_b7000001_c0_s176_176;
always @(posedge clk) begin
    if (!rst_n) scope_reset_n_q <= 1'd0;
    else scope_reset_n_q <= rst_n;
    if (!scope_reset_n_q) bank17_reset_ready_q <= 1'd0;
    else bank17_reset_ready_q <= (bank17_reset_ready_q | ($unsigned(bank17_reset_cycle_q) == $unsigned(6'd31)));
    if (!scope_reset_n_q) bank17_reset_cycle_q <= 6'd0;
    else bank17_reset_cycle_q <= (bank17_reset_ready_q ? bank17_reset_cycle_q : (bank17_reset_cycle_q + 6'd1));
    if (!scope_reset_n_q) bank21_reset_ready_q <= 1'd0;
    else bank21_reset_ready_q <= (bank21_reset_ready_q | ($unsigned(bank21_reset_cycle_q) == $unsigned(6'd31)));
    if (!scope_reset_n_q) bank21_reset_cycle_q <= 6'd0;
    else bank21_reset_cycle_q <= (bank21_reset_ready_q ? bank21_reset_cycle_q : (bank21_reset_cycle_q + 6'd1));
    if (!scope_reset_n_q) bank26_reset_ready_q <= 1'd0;
    else bank26_reset_ready_q <= (bank26_reset_ready_q | ($unsigned(bank26_reset_cycle_q) == $unsigned(6'd31)));
    if (!scope_reset_n_q) bank26_reset_cycle_q <= 6'd0;
    else bank26_reset_cycle_q <= (bank26_reset_ready_q ? bank26_reset_cycle_q : (bank26_reset_cycle_q + 6'd1));
    if (!scope_reset_n_q) bank31_reset_ready_q <= 1'd0;
    else bank31_reset_ready_q <= (bank31_reset_ready_q | ($unsigned(bank31_reset_cycle_q) == $unsigned(6'd31)));
    if (!scope_reset_n_q) bank31_reset_cycle_q <= 6'd0;
    else bank31_reset_cycle_q <= (bank31_reset_ready_q ? bank31_reset_cycle_q : (bank31_reset_cycle_q + 6'd1));
    if (!scope_reset_n_q) bank35_reset_ready_q <= 1'd0;
    else bank35_reset_ready_q <= (bank35_reset_ready_q | ($unsigned(bank35_reset_cycle_q) == $unsigned(6'd31)));
    if (!scope_reset_n_q) bank35_reset_cycle_q <= 6'd0;
    else bank35_reset_cycle_q <= (bank35_reset_ready_q ? bank35_reset_cycle_q : (bank35_reset_cycle_q + 6'd1));
    if (!scope_reset_n_q) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!scope_reset_n_q) blk7000000_r0_token_q <= 1'd0;
    else blk7000000_r0_token_q <= ((blk7000000_r0_token_q & (!blk7000000_r0_live)) | (control_pin_launch_level & (!launch_seen_q)));
    if (!scope_reset_n_q) blk7000001_r0_first_q <= 1'd1;
    else blk7000001_r0_first_q <= ((blk7000001_r0_first_q | blk7000000_r0_live) & (!blk7000001_r0_c6_active));
    if (!scope_reset_n_q) blk7000001_r0_token_q <= 1'd0;
    else blk7000001_r0_token_q <= ((blk7000000_r0_live | blk7000001_r0_c6_active) | blk7000001_r0_token_q);
    if (!scope_reset_n_q) blk7000001_tok_r0 <= 7'd1;
    else blk7000001_tok_r0 <= (blk7000001_r0_arrive ? 7'd1 : ((blk7000001_r0_live & blk7000001_r0_step) ? ((blk7000001_tok_r0 << 1) | blk7000001_r0_c6_active) : blk7000001_tok_r0));
    if (!scope_reset_n_q) stream_capture_b1_c1_p0_requested_r0 <= 1'd0;
    else stream_capture_b1_c1_p0_requested_r0 <= (blk7000001_r0_c0_active ? direct_out_b7000001_c0_s186_use_e0_exclude_c0_s186 : stream_capture_b1_c1_p0_requested_r0);
    if (!scope_reset_n_q) stream_capture_b1_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p0_full_r0 <= ((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk7000001_r0_c1_commit));
    if (!scope_reset_n_q) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!scope_reset_n_q) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | ((((blk7000001_r0_c0_active & direct_out_b7000001_c0_s186_use_e0_exclude_c0_s186) | (blk7000001_r0_c1_active & stream_capture_b1_c1_p0_requested_r0)) & (!((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk7000001_r0_c1_commit)))) & (!blk7000001_r0_c1_commit)));
    if (!scope_reset_n_q) stream_capture_b1_c1_p2_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p2_full_r0 <= ((stream_capture_b1_c1_p2_full_r0 | stream_capture_b1_c1_p2_take_r0) & (!blk7000001_r0_c1_commit));
    if (!scope_reset_n_q) input_capture_p2_owner_q <= 1'd0;
    else input_capture_p2_owner_q <= input_capture_p2_next_owner;
    if (!scope_reset_n_q) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ((input_capture_p2_owner_q & (endpoint2_ready & (!endpoint2_handshake))) | (blk7000001_r0_c0_active & direct_out_b7000001_c0_s62_use_e0_exclude_c0_s62));
    if (!scope_reset_n_q) stream_capture_b1_c2_p8_full_r0 <= 1'd0;
    else stream_capture_b1_c2_p8_full_r0 <= ((stream_capture_b1_c2_p8_full_r0 | stream_capture_b1_c2_p8_take_r0) & (!blk7000001_r0_c2_active));
    if (!scope_reset_n_q) input_capture_p8_owner_q <= 1'd0;
    else input_capture_p8_owner_q <= input_capture_p8_next_owner;
    if (!scope_reset_n_q) endpoint8_ready_q <= 1'd0;
    else endpoint8_ready_q <= ((input_capture_p8_owner_q & (endpoint8_ready & (!endpoint8_handshake))) | (blk7000001_r0_c1_commit & direct_out_b7000001_c1_s12_use_e1_exclude_c1_s12));
    if (!scope_reset_n_q) stream_capture_b1_c1_p9_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p9_full_r0 <= ((stream_capture_b1_c1_p9_full_r0 | stream_capture_b1_c1_p9_take_r0) & (!blk7000001_r0_c1_commit));
    if (!scope_reset_n_q) input_capture_p9_owner_q <= 1'd0;
    else input_capture_p9_owner_q <= input_capture_p9_next_owner;
    if (!scope_reset_n_q) endpoint9_ready_q <= 1'd0;
    else endpoint9_ready_q <= ((input_capture_p9_owner_q & (endpoint9_ready & (!endpoint9_handshake))) | (blk7000001_r0_c0_active & direct_out_b7000001_c0_s216_use_e0_exclude_c0_s216));
    if (!scope_reset_n_q) capture_b1_c0_s175_enable_source_physical0_valid_q <= 1'd0;
    else capture_b1_c0_s175_enable_source_physical0_valid_q <= capture_b1_c0_s175_enable_source_issue;
    if (!scope_reset_n_q) capture_b1_c0_s175_enable_source_physical1_valid_q <= 1'd0;
    else capture_b1_c0_s175_enable_source_physical1_valid_q <= capture_b1_c0_s175_enable_source_physical0_valid;
    if (!scope_reset_n_q) capture_b1_c1_s13_enable_source_physical0_valid_q <= 1'd0;
    else capture_b1_c1_s13_enable_source_physical0_valid_q <= capture_b1_c1_s13_enable_source_issue;
    if (!scope_reset_n_q) capture_b1_c1_s13_enable_source_physical1_valid_q <= 1'd0;
    else capture_b1_c1_s13_enable_source_physical1_valid_q <= capture_b1_c1_s13_enable_source_physical0_valid;
    if (!scope_reset_n_q) capture_b1_c2_s2_enable_source_physical0_valid_q <= 1'd0;
    else capture_b1_c2_s2_enable_source_physical0_valid_q <= capture_b1_c2_s2_enable_source_issue;
    if (!scope_reset_n_q) capture_b1_c2_s2_enable_source_physical1_valid_q <= 1'd0;
    else capture_b1_c2_s2_enable_source_physical1_valid_q <= capture_b1_c2_s2_enable_source_physical0_valid;
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, (blk7000001_r0_c5_active & direct_out_b7000001_c5_s2_use_e5_exclude_c5_s2)} + {{1{1'b0}}, (blk7000001_r0_c6_active & direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5)})))))) $fatal(1, "schedule assertion: stream_enqueue_p7_one_writer");
end
`endif
`endif
// Asynchronous local-memory load data

wire [31:0] mem_store_b7000000_c0_s1_source = 32'd22;
wire [4:0] mem_store_b7000000_c0_s1_wdata = mem_store_b7000000_c0_s1_source[0 +: 5];
wire [31:0] mem_store_b7000000_c0_s2_source = 32'd22;
wire [4:0] mem_store_b7000000_c0_s2_wdata = mem_store_b7000000_c0_s2_source[0 +: 5];
wire [31:0] mem_store_b7000000_c0_s3_source = 32'd22;
wire [4:0] mem_store_b7000000_c0_s3_wdata = mem_store_b7000000_c0_s3_source[0 +: 5];
wire [31:0] mem_store_b7000001_c0_s716_source = 32'd22;
wire [4:0] mem_store_b7000001_c0_s716_wdata = mem_store_b7000001_c0_s716_source[0 +: 5];
wire [31:0] mem_store_b7000001_c0_s719_source = 32'd2;
wire [4:0] mem_store_b7000001_c0_s719_wdata = mem_store_b7000001_c0_s719_source[0 +: 5];
wire [31:0] mem_store_b7000001_c0_s720_source = 32'd2;
wire [4:0] mem_store_b7000001_c0_s720_wdata = mem_store_b7000001_c0_s720_source[0 +: 5];
wire [31:0] mem_store_b7000001_c1_s66_source = 32'd2;
wire [4:0] mem_store_b7000001_c1_s66_wdata = mem_store_b7000001_c1_s66_source[0 +: 5];
wire [31:0] mem_store_b7000001_c2_s122_source = 32'd4;
wire [4:0] mem_store_b7000001_c2_s122_wdata = mem_store_b7000001_c2_s122_source[0 +: 5];
wire [4:0] mem_store_b7000001_c2_s124_wdata = store_b1_c2_s124_payload_use_e2[0 +: 5];
wire [4:0] mem_store_b7000001_c2_s125_wdata = store_b1_c2_s125_payload_use_e2[0 +: 5];
wire [4:0] mem_store_b7000001_c3_s110_wdata = store_b1_c3_s110_payload_use_e3[0 +: 5];
wire [31:0] mem_store_b7000001_c5_s29_source = 32'd4;
wire [4:0] mem_store_b7000001_c5_s29_wdata = mem_store_b7000001_c5_s29_source[0 +: 5];
wire [31:0] mem_store_b7000001_c5_s30_source = 32'd4;
wire [4:0] mem_store_b7000001_c5_s30_wdata = mem_store_b7000001_c5_s30_source[0 +: 5];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk7000000_c0_s1_bank12_en = (blk7000000_r0_live && blk7000000_commit[0]);
wire [1:0] memory_commands_blk7000000_c0_s1_bank12_addr = (1'sd0 & 2'h3);
wire [0:0] memory_commands_blk7000000_c0_s2_bank12_en = (blk7000000_r0_live && blk7000000_commit[0]);
wire [1:0] memory_commands_blk7000000_c0_s2_bank12_addr = (2'sd1 & 2'h3);
wire [0:0] memory_commands_blk7000000_c0_s3_bank12_en = (blk7000000_r0_live && blk7000000_commit[0]);
wire [1:0] memory_commands_blk7000000_c0_s3_bank12_addr = (3'sd2 & 2'h3);
wire [0:0] memory_commands_blk7000001_c0_s36_bank17_en = ((blk7000001_r0_live && blk7000001_commit[0]) && (blk7000001_commit[0] & direct_out_b7000001_c0_s7_use_e0_exclude_c0_s7));
wire [0:0] memory_commands_blk7000001_c0_s49_bank21_en = ((blk7000001_r0_live && blk7000001_commit[0]) && (blk7000001_commit[0] & direct_out_b7000001_c0_s7_use_e0_exclude_c0_s7));
wire [0:0] memory_commands_blk7000001_c0_s57_bank12_en = (blk7000001_r0_live && blk7000001_commit[0]);
wire [0:0] memory_commands_blk7000001_c0_s192_bank12_en = (blk7000001_r0_live && blk7000001_commit[0]);
wire [0:0] memory_commands_blk7000001_c0_s213_bank12_en = (blk7000001_r0_live && blk7000001_commit[0]);
wire [0:0] memory_commands_blk7000001_c0_s704_bank12_en = (blk7000001_r0_live && blk7000001_commit[0]);
wire [0:0] memory_commands_blk7000001_c0_s706_bank49_en = (blk7000001_r0_live && blk7000001_commit[0]);
wire [1:0] memory_commands_blk7000001_c0_s706_bank49_addr = (1'sd0 & 2'h3);
wire [0:0] memory_commands_blk7000001_c0_s707_bank12_en = (blk7000001_r0_live && blk7000001_commit[0]);
wire [0:0] memory_commands_blk7000001_c0_s709_bank49_en = (blk7000001_r0_live && blk7000001_commit[0]);
wire [1:0] memory_commands_blk7000001_c0_s709_bank49_addr = (2'sd1 & 2'h3);
wire [0:0] memory_commands_blk7000001_c0_s710_bank12_en = (blk7000001_r0_live && blk7000001_commit[0]);
wire [0:0] memory_commands_blk7000001_c0_s712_bank49_en = (blk7000001_r0_live && blk7000001_commit[0]);
wire [1:0] memory_commands_blk7000001_c0_s712_bank49_addr = (3'sd2 & 2'h3);
wire [0:0] memory_commands_blk7000001_c0_s713_bank49_en = ((blk7000001_r0_live && blk7000001_commit[0]) && (blk7000001_commit[0] & direct_out_b7000001_c0_s679_use_e0_exclude_c0_s679));
wire [0:0] memory_commands_blk7000001_c0_s716_bank12_en = ((blk7000001_r0_live && blk7000001_commit[0]) && (blk7000001_commit[0] & direct_out_b7000001_c0_s679_use_e0_exclude_c0_s679));
wire [0:0] memory_commands_blk7000001_c0_s719_bank12_en = ((blk7000001_r0_live && blk7000001_commit[0]) && (blk7000001_commit[0] & direct_out_b7000001_c0_s167_use_e0_exclude_c0_s167));
wire [1:0] memory_commands_blk7000001_c0_s719_bank12_addr = (2'sd1 & 2'h3);
wire [0:0] memory_commands_blk7000001_c0_s720_bank12_en = ((blk7000001_r0_live && blk7000001_commit[0]) && (blk7000001_commit[0] & direct_out_b7000001_c0_s173_use_e0_exclude_c0_s173));
wire [1:0] memory_commands_blk7000001_c0_s720_bank12_addr = (2'sd1 & 2'h3);
wire [0:0] memory_commands_blk7000001_c1_s66_bank12_en = ((blk7000001_r0_live && blk7000001_commit[1]) && (blk7000001_commit[1] & lreg_b7000001_c0_s562_562));
wire [1:0] memory_commands_blk7000001_c1_s66_bank12_addr = (2'sd1 & 2'h3);
wire [0:0] memory_commands_blk7000001_c2_s0_bank17_en = ((blk7000001_r0_live && blk7000001_commit[2]) && (blk7000001_commit[2] & lreg_b7000001_c1_s11_11));
wire [4:0] memory_commands_blk7000001_c2_s0_bank17_addr = lreg_b7000001_c0_s35_35;
wire [0:0] memory_commands_blk7000001_c2_s29_bank26_en = ((blk7000001_r0_live && blk7000001_commit[2]) && (blk7000001_commit[2] & direct_out_b7000001_c2_s27_use_e2_exclude_c2_s27));
wire [4:0] memory_commands_blk7000001_c2_s29_bank26_addr = (direct_out_b7000001_c2_s28_use_e2_exclude_c2_s28 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c2_s122_bank12_en = ((blk7000001_r0_live && blk7000001_commit[2]) && (blk7000001_commit[2] & direct_out_b7000001_c2_s69_use_e2_exclude_c2_s69));
wire [1:0] memory_commands_blk7000001_c2_s122_bank12_addr = (3'sd2 & 2'h3);
wire [0:0] memory_commands_blk7000001_c2_s124_bank12_en = ((blk7000001_r0_live && blk7000001_commit[2]) && (blk7000001_commit[2] & direct_out_b7000001_c2_s123_use_e2_exclude_c2_s123));
wire [1:0] memory_commands_blk7000001_c2_s124_bank12_addr = (1'sd0 & 2'h3);
wire [0:0] memory_commands_blk7000001_c2_s125_bank12_en = ((blk7000001_r0_live && blk7000001_commit[2]) && (blk7000001_commit[2] & direct_out_b7000001_c2_s110_use_e2_exclude_c2_s110));
wire [1:0] memory_commands_blk7000001_c2_s125_bank12_addr = (1'sd0 & 2'h3);
wire [0:0] memory_commands_blk7000001_c3_s0_bank17_en = ((blk7000001_r0_live && blk7000001_commit[3]) && (blk7000001_commit[3] & lreg_b7000001_c1_s11_11));
wire [4:0] memory_commands_blk7000001_c3_s0_bank17_addr = lreg_b7000001_c0_s35_35;
wire [0:0] memory_commands_blk7000001_c3_s10_bank21_en = ((blk7000001_r0_live && blk7000001_commit[3]) && (blk7000001_commit[3] & lreg_b7000001_c2_s31_31));
wire [4:0] memory_commands_blk7000001_c3_s10_bank21_addr = (lreg_b7000001_c2_s28_28 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c3_s11_bank21_en = ((blk7000001_r0_live && blk7000001_commit[3]) && (blk7000001_commit[3] & direct_out_b7000001_c3_s6_use_e3_exclude_c3_s6));
wire [4:0] memory_commands_blk7000001_c3_s11_bank21_addr = lreg_b7000001_c0_s308_308;
wire [0:0] memory_commands_blk7000001_c3_s12_bank21_en = ((blk7000001_r0_live && blk7000001_commit[3]) && (blk7000001_commit[3] & direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9));
wire [4:0] memory_commands_blk7000001_c3_s12_bank21_addr = (lreg_b7000001_c0_s309_309 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c3_s75_bank26_en = ((blk7000001_r0_live && blk7000001_commit[3]) && (blk7000001_commit[3] & direct_out_b7000001_c3_s36_use_e3_exclude_c3_s36));
wire [4:0] memory_commands_blk7000001_c3_s75_bank26_addr = (lreg_b7000001_c0_s731_731 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c3_s110_bank12_en = ((blk7000001_r0_live && blk7000001_commit[3]) && (blk7000001_commit[3] & direct_out_b7000001_c3_s67_use_e3_exclude_c3_s67));
wire [1:0] memory_commands_blk7000001_c3_s110_bank12_addr = (2'sd1 & 2'h3);
wire [0:0] memory_commands_blk7000001_c4_s0_bank21_en = ((blk7000001_r0_live && blk7000001_commit[4]) && (blk7000001_commit[4] & lreg_b7000001_c0_s272_272));
wire [4:0] memory_commands_blk7000001_c4_s0_bank21_addr = (lreg_b7000001_c0_s310_310 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c4_s7_bank31_en = ((blk7000001_r0_live && blk7000001_commit[4]) && (blk7000001_commit[4] & direct_out_b7000001_c4_s6_use_e4_exclude_c4_s6));
wire [4:0] memory_commands_blk7000001_c4_s7_bank31_addr = (lreg_b7000001_c0_s311_311 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c4_s13_bank35_en = ((blk7000001_r0_live && blk7000001_commit[4]) && (blk7000001_commit[4] & direct_out_b7000001_c4_s12_use_e4_exclude_c4_s12));
wire [4:0] memory_commands_blk7000001_c4_s13_bank35_addr = (lreg_b7000001_c0_s311_311 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c4_s31_bank17_en = ((blk7000001_r0_live && blk7000001_commit[4]) && (blk7000001_commit[4] & lreg_b7000001_c3_s29_29));
wire [4:0] memory_commands_blk7000001_c4_s31_bank17_addr = (lreg_b7000001_c2_s38_38 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c4_s39_bank21_en = ((blk7000001_r0_live && blk7000001_commit[4]) && (blk7000001_commit[4] & lreg_b7000001_c3_s36_36));
wire [4:0] memory_commands_blk7000001_c4_s39_bank21_addr = (lreg_b7000001_c0_s731_731 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c4_s120_bank26_en = ((blk7000001_r0_live && blk7000001_commit[4]) && (blk7000001_commit[4] & lreg_b7000001_c3_s9_9));
wire [4:0] memory_commands_blk7000001_c4_s120_bank26_addr = (lreg_b7000001_c0_s309_309 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c4_s171_bank17_en = ((blk7000001_r0_live && blk7000001_commit[4]) && (blk7000001_commit[4] & lreg_b7000001_c3_s9_9));
wire [4:0] memory_commands_blk7000001_c4_s171_bank17_addr = (lreg_b7000001_c0_s728_728 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c5_s18_bank21_en = ((blk7000001_r0_live && blk7000001_commit[5]) && (blk7000001_commit[5] & lreg_b7000001_c1_s28_28));
wire [4:0] memory_commands_blk7000001_c5_s18_bank21_addr = lreg_b7000001_c0_s406_406;
wire [0:0] memory_commands_blk7000001_c5_s29_bank12_en = ((blk7000001_r0_live && blk7000001_commit[5]) && (blk7000001_commit[5] & lreg_b7000001_c4_s130_130));
wire [1:0] memory_commands_blk7000001_c5_s29_bank12_addr = (1'sd0 & 2'h3);
wire [0:0] memory_commands_blk7000001_c5_s30_bank12_en = ((blk7000001_r0_live && blk7000001_commit[5]) && (blk7000001_commit[5] & lreg_b7000001_c4_s131_131));
wire [1:0] memory_commands_blk7000001_c5_s30_bank12_addr = (1'sd0 & 2'h3);
wire [0:0] memory_commands_blk7000001_c5_s34_bank17_en = ((blk7000001_r0_live && blk7000001_commit[5]) && (blk7000001_commit[5] & lreg_b7000001_c4_s79_79));
wire [4:0] memory_commands_blk7000001_c5_s34_bank17_addr = (lreg_b7000001_c0_s730_730 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c5_s35_bank35_en = ((blk7000001_r0_live && blk7000001_commit[5]) && (blk7000001_commit[5] & lreg_b7000001_c4_s173_173));
wire [4:0] memory_commands_blk7000001_c5_s35_bank35_addr = (lreg_b7000001_c0_s730_730 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c5_s36_bank31_en = ((blk7000001_r0_live && blk7000001_commit[5]) && (blk7000001_commit[5] & lreg_b7000001_c4_s73_73));
wire [4:0] memory_commands_blk7000001_c5_s36_bank31_addr = (lreg_b7000001_c0_s730_730 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c5_s37_bank21_en = ((blk7000001_r0_live && blk7000001_commit[5]) && (blk7000001_commit[5] & lreg_b7000001_c4_s175_175));
wire [4:0] memory_commands_blk7000001_c5_s37_bank21_addr = (lreg_b7000001_c0_s731_731 & 5'h1f);
wire [0:0] memory_commands_blk7000001_c5_s39_bank17_en = ((blk7000001_r0_live && blk7000001_commit[5]) && (blk7000001_commit[5] & lreg_b7000001_c1_s28_28));
wire [4:0] memory_commands_blk7000001_c5_s39_bank17_addr = lreg_b7000001_c0_s406_406;
wire [0:0] memory_commands_blk7000001_c6_s0_bank17_en = ((blk7000001_r0_live && blk7000001_commit[6]) && (blk7000001_commit[6] & lreg_b7000001_c1_s28_28));
wire [4:0] memory_commands_blk7000001_c6_s0_bank17_addr = lreg_b7000001_c0_s406_406;
wire [0:0] memory_commands_blk7000001_c6_s17_bank26_en = ((blk7000001_r0_live && blk7000001_commit[6]) && (blk7000001_commit[6] & direct_out_b7000001_c6_s5_use_e6_exclude_c6_s5));
wire [4:0] memory_commands_blk7000001_c6_s17_bank26_addr = (lreg_b7000001_c0_s731_731 & 5'h1f);
wire [255:0] memory_commands_bank17_reset_p0_wdata = 256'd0;
wire [255:0] memory_commands_bank31_reset_p0_wdata = 256'd0;
wire [255:0] memory_commands_bank35_reset_p0_wdata = 256'd0;
wire [0:0] memory_commands_blk7000001_c4_s171_bank17_program_write_mask = {(((store_b1_c4_s171_enable_use_e4 >> 32'd0) & 1'b1) != 1'b0)};
wire [0:0] memory_commands_blk7000001_c5_s34_bank17_program_write_mask = {(((store_b1_c5_s34_enable_use_e5 >> 32'd0) & 1'b1) != 1'b0)};
wire [0:0] memory_commands_blk7000001_c5_s35_bank35_program_write_mask = {(((store_b1_c5_s35_enable_use_e5 >> 32'd0) & 1'b1) != 1'b0)};
wire [0:0] memory_commands_blk7000001_c5_s36_bank31_program_write_mask = {(((store_b1_c5_s36_enable_use_e5 >> 32'd0) & 1'b1) != 1'b0)};
wire [1:0] memory_commands_bank12_p0_address_group5_0_value = (memory_commands_blk7000001_c5_s29_bank12_en ? memory_commands_blk7000001_c5_s29_bank12_addr : memory_commands_blk7000001_c5_s30_bank12_addr);
wire [0:0] memory_commands_bank12_p0_address_group5_0_valid = (memory_commands_blk7000001_c5_s29_bank12_en | memory_commands_blk7000001_c5_s30_bank12_en);
wire [1:0] memory_commands_bank12_p0_address_0_value = (blk7000000_r0_live ? memory_commands_blk7000000_c0_s1_bank12_addr : 2'd0);
wire [0:0] memory_commands_bank12_p0_address_0_valid = (blk7000000_r0_live | blk7000001_r0_c0_active);
wire [1:0] memory_commands_bank12_p0_address_1_value = (blk7000001_r0_c1_active ? memory_commands_blk7000001_c1_s66_bank12_addr : memory_commands_blk7000001_c2_s122_bank12_addr);
wire [0:0] memory_commands_bank12_p0_address_1_valid = (blk7000001_r0_c1_active | blk7000001_r0_c2_active);
wire [1:0] memory_commands_bank12_p0_address_2_value = (blk7000001_r0_c3_active ? memory_commands_blk7000001_c3_s110_bank12_addr : memory_commands_bank12_p0_address_group5_0_value);
wire [1:0] memory_commands_bank12_p0_address_3_value = (memory_commands_bank12_p0_address_0_valid ? memory_commands_bank12_p0_address_0_value : memory_commands_bank12_p0_address_1_value);
wire [0:0] memory_commands_bank12_p0_address_3_valid = (memory_commands_bank12_p0_address_0_valid | memory_commands_bank12_p0_address_1_valid);
wire [1:0] memory_commands_bank12_p0_address_4_value = (memory_commands_bank12_p0_address_3_valid ? memory_commands_bank12_p0_address_3_value : memory_commands_bank12_p0_address_2_value);
wire [4:0] memory_commands_bank12_p0_data_group4_0_value = (memory_commands_blk7000001_c5_s29_bank12_en ? mem_store_b7000001_c5_s29_wdata : mem_store_b7000001_c5_s30_wdata);
wire [4:0] memory_commands_bank12_p0_data_0_value = (blk7000000_r0_live ? mem_store_b7000000_c0_s1_wdata : mem_store_b7000001_c1_s66_wdata);
wire [0:0] memory_commands_bank12_p0_data_0_valid = (blk7000000_r0_live | blk7000001_r0_c1_active);
wire [4:0] memory_commands_bank12_p0_data_1_value = (blk7000001_r0_c2_active ? mem_store_b7000001_c2_s122_wdata : mem_store_b7000001_c3_s110_wdata);
wire [0:0] memory_commands_bank12_p0_data_1_valid = (blk7000001_r0_c2_active | blk7000001_r0_c3_active);
wire [4:0] memory_commands_bank12_p0_data_2_value = (memory_commands_bank12_p0_data_0_valid ? memory_commands_bank12_p0_data_0_value : memory_commands_bank12_p0_data_1_value);
wire [0:0] memory_commands_bank12_p0_data_2_valid = (memory_commands_bank12_p0_data_0_valid | memory_commands_bank12_p0_data_1_valid);
wire [4:0] memory_commands_bank12_p0_data_3_value = (memory_commands_bank12_p0_data_2_valid ? memory_commands_bank12_p0_data_2_value : memory_commands_bank12_p0_data_group4_0_value);
wire [0:0] memory_commands_bank12_p0_en = (((((memory_commands_blk7000000_c0_s1_bank12_en | memory_commands_blk7000001_c0_s57_bank12_en) | memory_commands_blk7000001_c1_s66_bank12_en) | memory_commands_blk7000001_c2_s122_bank12_en) | memory_commands_blk7000001_c3_s110_bank12_en) | memory_commands_bank12_p0_address_group5_0_valid);
wire [0:0] memory_commands_bank12_p0_we = ((((memory_commands_blk7000000_c0_s1_bank12_en | memory_commands_blk7000001_c1_s66_bank12_en) | memory_commands_blk7000001_c2_s122_bank12_en) | memory_commands_blk7000001_c3_s110_bank12_en) | memory_commands_bank12_p0_address_group5_0_valid);
wire [1:0] memory_commands_bank12_p1_address_group2_0_value = (memory_commands_blk7000001_c2_s124_bank12_en ? memory_commands_blk7000001_c2_s124_bank12_addr : memory_commands_blk7000001_c2_s125_bank12_addr);
wire [0:0] memory_commands_bank12_p1_address_group2_0_valid = (memory_commands_blk7000001_c2_s124_bank12_en | memory_commands_blk7000001_c2_s125_bank12_en);
wire [1:0] memory_commands_bank12_p1_address_0_value = (blk7000000_r0_live ? memory_commands_blk7000000_c0_s2_bank12_addr : 2'd1);
wire [0:0] memory_commands_bank12_p1_address_0_valid = (blk7000000_r0_live | blk7000001_r0_c0_active);
wire [1:0] memory_commands_bank12_p1_address_1_value = (memory_commands_bank12_p1_address_0_valid ? memory_commands_bank12_p1_address_0_value : memory_commands_bank12_p1_address_group2_0_value);
wire [4:0] memory_commands_bank12_p1_data_group1_0_value = (memory_commands_blk7000001_c2_s124_bank12_en ? mem_store_b7000001_c2_s124_wdata : mem_store_b7000001_c2_s125_wdata);
wire [4:0] memory_commands_bank12_p1_data_0_value = (blk7000000_r0_live ? mem_store_b7000000_c0_s2_wdata : memory_commands_bank12_p1_data_group1_0_value);
wire [0:0] memory_commands_bank12_p1_en = ((memory_commands_blk7000000_c0_s2_bank12_en | memory_commands_blk7000001_c0_s192_bank12_en) | memory_commands_bank12_p1_address_group2_0_valid);
wire [0:0] memory_commands_bank12_p1_we = (memory_commands_blk7000000_c0_s2_bank12_en | memory_commands_bank12_p1_address_group2_0_valid);
wire [1:0] memory_commands_bank12_p2_address_0_value = (blk7000000_r0_live ? memory_commands_blk7000000_c0_s3_bank12_addr : 2'd2);
wire [0:0] memory_commands_bank12_p2_en = (memory_commands_blk7000000_c0_s3_bank12_en | memory_commands_blk7000001_c0_s213_bank12_en);
wire [4:0] memory_commands_bank17_p0_address_0_value = (blk7000001_r0_c4_active ? memory_commands_blk7000001_c4_s171_bank17_addr : memory_commands_blk7000001_c5_s34_bank17_addr);
wire [0:0] memory_commands_bank17_p0_address_0_valid = (blk7000001_r0_c4_active | blk7000001_r0_c5_active);
wire [4:0] memory_commands_bank17_p0_address_1_value = (memory_commands_bank17_p0_address_0_valid ? memory_commands_bank17_p0_address_0_value : bank17_reset_p0_addr);
wire [255:0] memory_commands_bank17_p0_data_0_value = (blk7000001_r0_c4_active ? store_b1_c4_s171_payload_use_e4 : store_b1_c5_s34_payload_use_e5);
wire [0:0] memory_commands_bank17_p0_data_0_valid = (blk7000001_r0_c4_active | blk7000001_r0_c5_active);
wire [255:0] memory_commands_bank17_p0_data_1_value = (memory_commands_bank17_p0_data_0_valid ? memory_commands_bank17_p0_data_0_value : memory_commands_bank17_reset_p0_wdata);
wire [0:0] memory_commands_bank17_p0_en = ((memory_commands_blk7000001_c4_s171_bank17_en | memory_commands_blk7000001_c5_s34_bank17_en) | bank17_reset_p0_en);
wire [4:0] memory_commands_bank17_p1_address_0_value = (blk7000001_r0_c0_active ? direct_out_b7000001_c0_s35_use_e0_exclude_c0_s35 : memory_commands_blk7000001_c2_s0_bank17_addr);
wire [0:0] memory_commands_bank17_p1_address_0_valid = (blk7000001_r0_c0_active | blk7000001_r0_c2_active);
wire [4:0] memory_commands_bank17_p1_address_1_value = (blk7000001_r0_c3_active ? memory_commands_blk7000001_c3_s0_bank17_addr : memory_commands_blk7000001_c4_s31_bank17_addr);
wire [0:0] memory_commands_bank17_p1_address_1_valid = (blk7000001_r0_c3_active | blk7000001_r0_c4_active);
wire [4:0] memory_commands_bank17_p1_address_2_value = (blk7000001_r0_c5_active ? memory_commands_blk7000001_c5_s39_bank17_addr : memory_commands_blk7000001_c6_s0_bank17_addr);
wire [4:0] memory_commands_bank17_p1_address_3_value = (memory_commands_bank17_p1_address_0_valid ? memory_commands_bank17_p1_address_0_value : memory_commands_bank17_p1_address_1_value);
wire [0:0] memory_commands_bank17_p1_address_3_valid = (memory_commands_bank17_p1_address_0_valid | memory_commands_bank17_p1_address_1_valid);
wire [4:0] memory_commands_bank17_p1_address_4_value = (memory_commands_bank17_p1_address_3_valid ? memory_commands_bank17_p1_address_3_value : memory_commands_bank17_p1_address_2_value);
wire [0:0] memory_commands_bank17_p1_en = (((((memory_commands_blk7000001_c0_s36_bank17_en | memory_commands_blk7000001_c2_s0_bank17_en) | memory_commands_blk7000001_c3_s0_bank17_en) | memory_commands_blk7000001_c4_s31_bank17_en) | memory_commands_blk7000001_c5_s39_bank17_en) | memory_commands_blk7000001_c6_s0_bank17_en);
wire [255:0] memory_commands_bank17_p1_wdata = 256'd0;
wire [4:0] memory_commands_bank21_p0_address_group0_0_value = (memory_commands_blk7000001_c3_s11_bank21_en ? memory_commands_blk7000001_c3_s11_bank21_addr : memory_commands_blk7000001_c3_s12_bank21_addr);
wire [0:0] memory_commands_bank21_p0_address_group0_0_valid = (memory_commands_blk7000001_c3_s11_bank21_en | memory_commands_blk7000001_c3_s12_bank21_en);
wire [4:0] memory_commands_bank21_p0_address_0_value = (blk7000001_r0_c3_active ? memory_commands_bank21_p0_address_group0_0_value : memory_commands_blk7000001_c5_s37_bank21_addr);
wire [0:0] memory_commands_bank21_p0_address_0_valid = (blk7000001_r0_c3_active | blk7000001_r0_c5_active);
wire [4:0] memory_commands_bank21_p0_address_1_value = (memory_commands_bank21_p0_address_0_valid ? memory_commands_bank21_p0_address_0_value : bank21_reset_p0_addr);
wire [31:0] memory_commands_bank21_p0_data_group0_0_value = (memory_commands_blk7000001_c3_s11_bank21_en ? 32'd0 : store_b1_c3_s12_payload_use_e3);
wire [31:0] memory_commands_bank21_p0_data_0_value = (blk7000001_r0_c3_active ? memory_commands_bank21_p0_data_group0_0_value : store_b1_c5_s37_payload_use_e5);
wire [0:0] memory_commands_bank21_p0_data_0_valid = (blk7000001_r0_c3_active | blk7000001_r0_c5_active);
wire [31:0] memory_commands_bank21_p0_data_1_value = (memory_commands_bank21_p0_data_0_valid ? memory_commands_bank21_p0_data_0_value : 32'd0);
wire [0:0] memory_commands_bank21_p0_en = ((memory_commands_bank21_p0_address_group0_0_valid | memory_commands_blk7000001_c5_s37_bank21_en) | bank21_reset_p0_en);
wire [4:0] memory_commands_bank21_p1_address_group2_0_value = (memory_commands_blk7000001_c4_s0_bank21_en ? memory_commands_blk7000001_c4_s0_bank21_addr : memory_commands_blk7000001_c4_s39_bank21_addr);
wire [0:0] memory_commands_bank21_p1_address_group2_0_valid = (memory_commands_blk7000001_c4_s0_bank21_en | memory_commands_blk7000001_c4_s39_bank21_en);
wire [4:0] memory_commands_bank21_p1_address_0_value = (blk7000001_r0_c0_active ? direct_out_b7000001_c0_s35_use_e0_exclude_c0_s35 : memory_commands_blk7000001_c3_s10_bank21_addr);
wire [0:0] memory_commands_bank21_p1_address_0_valid = (blk7000001_r0_c0_active | blk7000001_r0_c3_active);
wire [4:0] memory_commands_bank21_p1_address_1_value = (blk7000001_r0_c4_active ? memory_commands_bank21_p1_address_group2_0_value : memory_commands_blk7000001_c5_s18_bank21_addr);
wire [4:0] memory_commands_bank21_p1_address_2_value = (memory_commands_bank21_p1_address_0_valid ? memory_commands_bank21_p1_address_0_value : memory_commands_bank21_p1_address_1_value);
wire [0:0] memory_commands_bank21_p1_en = (((memory_commands_blk7000001_c0_s49_bank21_en | memory_commands_blk7000001_c3_s10_bank21_en) | memory_commands_bank21_p1_address_group2_0_valid) | memory_commands_blk7000001_c5_s18_bank21_en);
wire [4:0] memory_commands_bank26_p0_address_0_value = (blk7000001_r0_c6_active ? memory_commands_blk7000001_c6_s17_bank26_addr : bank26_reset_p0_addr);
wire [31:0] memory_commands_bank26_p0_data_0_value = (blk7000001_r0_c6_active ? store_b1_c6_s17_payload_use_e6 : 32'd0);
wire [0:0] memory_commands_bank26_p0_en = (memory_commands_blk7000001_c6_s17_bank26_en | bank26_reset_p0_en);
wire [4:0] memory_commands_bank26_p1_address_0_value = (blk7000001_r0_c2_active ? memory_commands_blk7000001_c2_s29_bank26_addr : memory_commands_blk7000001_c3_s75_bank26_addr);
wire [0:0] memory_commands_bank26_p1_address_0_valid = (blk7000001_r0_c2_active | blk7000001_r0_c3_active);
wire [4:0] memory_commands_bank26_p1_address_1_value = (memory_commands_bank26_p1_address_0_valid ? memory_commands_bank26_p1_address_0_value : memory_commands_blk7000001_c4_s120_bank26_addr);
wire [0:0] memory_commands_bank26_p1_en = ((memory_commands_blk7000001_c2_s29_bank26_en | memory_commands_blk7000001_c3_s75_bank26_en) | memory_commands_blk7000001_c4_s120_bank26_en);
wire [4:0] memory_commands_bank31_p0_address_0_value = (blk7000001_r0_c5_active ? memory_commands_blk7000001_c5_s36_bank31_addr : bank31_reset_p0_addr);
wire [255:0] memory_commands_bank31_p0_data_0_value = (blk7000001_r0_c5_active ? store_b1_c5_s36_payload_use_e5 : memory_commands_bank31_reset_p0_wdata);
wire [0:0] memory_commands_bank31_p0_en = (memory_commands_blk7000001_c5_s36_bank31_en | bank31_reset_p0_en);
wire [4:0] memory_commands_bank35_p0_address_0_value = (blk7000001_r0_c5_active ? memory_commands_blk7000001_c5_s35_bank35_addr : bank35_reset_p0_addr);
wire [255:0] memory_commands_bank35_p0_data_0_value = (blk7000001_r0_c5_active ? store_b1_c5_s35_payload_use_e5 : memory_commands_bank35_reset_p0_wdata);
wire [0:0] memory_commands_bank35_p0_en = (memory_commands_blk7000001_c5_s35_bank35_en | bank35_reset_p0_en);
assign bank_12_p0_en = memory_commands_bank12_p0_en;
assign bank_12_p0_we = memory_commands_bank12_p0_we;
assign bank_12_p0_addr = memory_commands_bank12_p0_address_4_value;
assign bank_12_p0_wdata = memory_commands_bank12_p0_data_3_value;
assign bank_12_p1_en = memory_commands_bank12_p1_en;
assign bank_12_p1_we = memory_commands_bank12_p1_we;
assign bank_12_p1_addr = memory_commands_bank12_p1_address_1_value;
assign bank_12_p1_wdata = memory_commands_bank12_p1_data_0_value;
assign bank_12_p2_en = memory_commands_bank12_p2_en;
assign bank_12_p2_we = memory_commands_blk7000000_c0_s3_bank12_en;
assign bank_12_p2_addr = memory_commands_bank12_p2_address_0_value;
assign bank_12_p2_wdata = mem_store_b7000000_c0_s3_wdata;
assign bank_12_p3_en = memory_commands_blk7000001_c0_s704_bank12_en;
assign bank_12_p4_en = memory_commands_blk7000001_c0_s707_bank12_en;
assign bank_12_p5_en = memory_commands_blk7000001_c0_s710_bank12_en;
assign bank_12_p6_en = memory_commands_blk7000001_c0_s716_bank12_en;
assign bank_12_p6_we = memory_commands_blk7000001_c0_s716_bank12_en;
assign bank_12_p6_wdata = mem_store_b7000001_c0_s716_wdata;
assign bank_12_p7_en = memory_commands_blk7000001_c0_s719_bank12_en;
assign bank_12_p7_we = memory_commands_blk7000001_c0_s719_bank12_en;
assign bank_12_p7_addr = memory_commands_blk7000001_c0_s719_bank12_addr;
assign bank_12_p7_wdata = mem_store_b7000001_c0_s719_wdata;
assign bank_12_p8_en = memory_commands_blk7000001_c0_s720_bank12_en;
assign bank_12_p8_we = memory_commands_blk7000001_c0_s720_bank12_en;
assign bank_12_p8_addr = memory_commands_blk7000001_c0_s720_bank12_addr;
assign bank_12_p8_wdata = mem_store_b7000001_c0_s720_wdata;
assign bank_17_p0_en = memory_commands_bank17_p0_en;
assign bank_17_p0_addr = memory_commands_bank17_p0_address_1_value;
assign bank_17_p0_wdata = memory_commands_bank17_p0_data_1_value;
assign bank_17_p1_en = memory_commands_bank17_p1_en;
assign bank_17_p1_addr = memory_commands_bank17_p1_address_4_value;
wire signed [255:0] bank_17_p1_wdata = memory_commands_bank17_p1_wdata;
assign bank_21_p0_en = memory_commands_bank21_p0_en;
assign bank_21_p0_addr = memory_commands_bank21_p0_address_1_value;
assign bank_21_p0_wdata = memory_commands_bank21_p0_data_1_value;
assign bank_21_p1_en = memory_commands_bank21_p1_en;
assign bank_21_p1_addr = memory_commands_bank21_p1_address_2_value;
assign bank_26_p0_en = memory_commands_bank26_p0_en;
assign bank_26_p0_addr = memory_commands_bank26_p0_address_0_value;
assign bank_26_p0_wdata = memory_commands_bank26_p0_data_0_value;
assign bank_26_p1_en = memory_commands_bank26_p1_en;
assign bank_26_p1_addr = memory_commands_bank26_p1_address_1_value;
assign bank_31_p0_en = memory_commands_bank31_p0_en;
assign bank_31_p0_addr = memory_commands_bank31_p0_address_0_value;
assign bank_31_p0_wdata = memory_commands_bank31_p0_data_0_value;
assign bank_31_p1_en = memory_commands_blk7000001_c4_s7_bank31_en;
assign bank_31_p1_addr = memory_commands_blk7000001_c4_s7_bank31_addr;
assign bank_35_p0_en = memory_commands_bank35_p0_en;
assign bank_35_p0_addr = memory_commands_bank35_p0_address_0_value;
assign bank_35_p0_wdata = memory_commands_bank35_p0_data_0_value;
assign bank_35_p1_en = memory_commands_blk7000001_c4_s13_bank35_en;
assign bank_35_p1_addr = memory_commands_blk7000001_c4_s13_bank35_addr;
assign bank_49_p0_en = memory_commands_blk7000001_c0_s706_bank49_en;
assign bank_49_p0_we = memory_commands_blk7000001_c0_s706_bank49_en;
assign bank_49_p0_addr = memory_commands_blk7000001_c0_s706_bank49_addr;
assign bank_49_p1_en = memory_commands_blk7000001_c0_s709_bank49_en;
assign bank_49_p1_we = memory_commands_blk7000001_c0_s709_bank49_en;
assign bank_49_p1_addr = memory_commands_blk7000001_c0_s709_bank49_addr;
assign bank_49_p2_en = memory_commands_blk7000001_c0_s712_bank49_en;
assign bank_49_p2_we = memory_commands_blk7000001_c0_s712_bank49_en;
assign bank_49_p2_addr = memory_commands_blk7000001_c0_s712_bank49_addr;
assign bank_49_p3_en = memory_commands_blk7000001_c0_s713_bank49_en;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && ((((((((blk7000001_r0_live) && (blk7000001_commit[0])) && ((((1'd0) & 2'h3) !== bank_12_p0_addr) || ((1'b0) !== bank_12_p0_we) || ((1'b0) && (((5'sd0) !== bank_12_p0_wdata))))) | ((memory_commands_blk7000000_c0_s1_bank12_en) && (((memory_commands_blk7000000_c0_s1_bank12_addr) !== bank_12_p0_addr) || ((1'b1) !== bank_12_p0_we) || ((1'b1) && (((mem_store_b7000000_c0_s1_wdata) !== bank_12_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk7000001_c1_s66_bank12_en) && (((memory_commands_blk7000001_c1_s66_bank12_addr) !== bank_12_p0_addr) || ((1'b1) !== bank_12_p0_we) || ((1'b1) && (((mem_store_b7000001_c1_s66_wdata) !== bank_12_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk7000001_c2_s122_bank12_en) && (((memory_commands_blk7000001_c2_s122_bank12_addr) !== bank_12_p0_addr) || ((1'b1) !== bank_12_p0_we) || ((1'b1) && (((mem_store_b7000001_c2_s122_wdata) !== bank_12_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk7000001_c3_s110_bank12_en) && (((memory_commands_blk7000001_c3_s110_bank12_addr) !== bank_12_p0_addr) || ((1'b1) !== bank_12_p0_we) || ((1'b1) && (((mem_store_b7000001_c3_s110_wdata) !== bank_12_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk7000001_c5_s29_bank12_en) && (((memory_commands_blk7000001_c5_s29_bank12_addr) !== bank_12_p0_addr) || ((1'b1) !== bank_12_p0_we) || ((1'b1) && (((mem_store_b7000001_c5_s29_wdata) !== bank_12_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk7000001_c5_s30_bank12_en) && (((memory_commands_blk7000001_c5_s30_bank12_addr) !== bank_12_p0_addr) || ((1'b1) !== bank_12_p0_we) || ((1'b1) && (((mem_store_b7000001_c5_s30_wdata) !== bank_12_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 12 port 0 received conflicting scheduled commands");
    if (rst_n && ((((((blk7000001_r0_live) && (blk7000001_commit[0])) && ((((1'd1) & 2'h3) !== bank_12_p1_addr) || ((1'b0) !== bank_12_p1_we) || ((1'b0) && (((5'sd0) !== bank_12_p1_wdata))))) | ((memory_commands_blk7000000_c0_s2_bank12_en) && (((memory_commands_blk7000000_c0_s2_bank12_addr) !== bank_12_p1_addr) || ((1'b1) !== bank_12_p1_we) || ((1'b1) && (((mem_store_b7000000_c0_s2_wdata) !== bank_12_p1_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk7000001_c2_s124_bank12_en) && (((memory_commands_blk7000001_c2_s124_bank12_addr) !== bank_12_p1_addr) || ((1'b1) !== bank_12_p1_we) || ((1'b1) && (((mem_store_b7000001_c2_s124_wdata) !== bank_12_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk7000001_c2_s125_bank12_en) && (((memory_commands_blk7000001_c2_s125_bank12_addr) !== bank_12_p1_addr) || ((1'b1) !== bank_12_p1_we) || ((1'b1) && (((mem_store_b7000001_c2_s125_wdata) !== bank_12_p1_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 12 port 1 received conflicting scheduled commands");
    if (rst_n && ((((blk7000001_r0_live) && (blk7000001_commit[0])) && ((((2'd2) & 2'h3) !== bank_12_p2_addr) || ((1'b0) !== bank_12_p2_we) || ((1'b0) && (((5'sd0) !== bank_12_p2_wdata))))) | ((memory_commands_blk7000000_c0_s3_bank12_en) && (((memory_commands_blk7000000_c0_s3_bank12_addr) !== bank_12_p2_addr) || ((1'b1) !== bank_12_p2_we) || ((1'b1) && (((mem_store_b7000000_c0_s3_wdata) !== bank_12_p2_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 12 port 2 received conflicting scheduled commands");
    if (rst_n && (((((bank17_reset_p0_en) && (((bank17_reset_p0_addr) !== bank_17_p0_addr) || ((1'b1) !== memory_commands_bank17_p0_en) || ((1'b1) && (((256'd0) !== bank_17_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk7000001_c4_s171_bank17_en) && (((memory_commands_blk7000001_c4_s171_bank17_addr) !== bank_17_p0_addr) || ((1'b1) !== memory_commands_bank17_p0_en) || ((1'b1) && (((store_b1_c4_s171_payload_use_e4) !== bank_17_p0_wdata) || ((memory_commands_blk7000001_c4_s171_bank17_program_write_mask) !== 1'd1))))))) | ((memory_commands_blk7000001_c5_s34_bank17_en) && (((memory_commands_blk7000001_c5_s34_bank17_addr) !== bank_17_p0_addr) || ((1'b1) !== memory_commands_bank17_p0_en) || ((1'b1) && (((store_b1_c5_s34_payload_use_e5) !== bank_17_p0_wdata) || ((memory_commands_blk7000001_c5_s34_bank17_program_write_mask) !== 1'd1)))))))
        $fatal(1, "local-memory bank 17 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((((blk7000001_r0_live) && (blk7000001_commit[0])) && ((blk7000001_commit[0] & direct_out_b7000001_c0_s7_use_e0_exclude_c0_s7))) && ((((direct_out_b7000001_c0_s35_use_e0_exclude_c0_s35) & 5'h1f) !== bank_17_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((256'sd0) !== bank_17_p1_wdata))))) | ((((blk7000001_r0_live) && (blk7000001_commit[2])) && ((blk7000001_commit[2] & lreg_b7000001_c1_s11_11))) && ((((lreg_b7000001_c0_s35_35) & 5'h1f) !== bank_17_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((256'sd0) !== bank_17_p1_wdata))))))) | ((((((blk7000001_r0_live) && (blk7000001_commit[3])) && ((blk7000001_commit[3] & lreg_b7000001_c1_s11_11))) && ((((lreg_b7000001_c0_s35_35) & 5'h1f) !== bank_17_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((256'sd0) !== bank_17_p1_wdata))))) | ((((blk7000001_r0_live) && (blk7000001_commit[4])) && ((blk7000001_commit[4] & lreg_b7000001_c3_s29_29))) && ((((lreg_b7000001_c2_s38_38) & 5'h1f) !== bank_17_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((256'sd0) !== bank_17_p1_wdata))))))))) | ((((((blk7000001_r0_live) && (blk7000001_commit[5])) && ((blk7000001_commit[5] & lreg_b7000001_c1_s28_28))) && ((((lreg_b7000001_c0_s406_406) & 5'h1f) !== bank_17_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((256'sd0) !== bank_17_p1_wdata))))) | ((((blk7000001_r0_live) && (blk7000001_commit[6])) && ((blk7000001_commit[6] & lreg_b7000001_c1_s28_28))) && ((((lreg_b7000001_c0_s406_406) & 5'h1f) !== bank_17_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((256'sd0) !== bank_17_p1_wdata)))))))))
        $fatal(1, "local-memory bank 17 port 1 received conflicting scheduled commands");
    if (rst_n && (((((bank21_reset_p0_en) && (((bank21_reset_p0_addr) !== bank_21_p0_addr) || ((1'b1) !== memory_commands_bank21_p0_en) || ((1'b1) && (((32'd0) !== bank_21_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk7000001_c3_s11_bank21_en) && (((memory_commands_blk7000001_c3_s11_bank21_addr) !== bank_21_p0_addr) || ((1'b1) !== memory_commands_bank21_p0_en) || ((1'b1) && (((32'd0) !== bank_21_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk7000001_c3_s12_bank21_en) && (((memory_commands_blk7000001_c3_s12_bank21_addr) !== bank_21_p0_addr) || ((1'b1) !== memory_commands_bank21_p0_en) || ((1'b1) && (((store_b1_c3_s12_payload_use_e3) !== bank_21_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk7000001_c5_s37_bank21_en) && (((memory_commands_blk7000001_c5_s37_bank21_addr) !== bank_21_p0_addr) || ((1'b1) !== memory_commands_bank21_p0_en) || ((1'b1) && (((store_b1_c5_s37_payload_use_e5) !== bank_21_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 21 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((((blk7000001_r0_live) && (blk7000001_commit[0])) && ((blk7000001_commit[0] & direct_out_b7000001_c0_s7_use_e0_exclude_c0_s7))) && ((((direct_out_b7000001_c0_s35_use_e0_exclude_c0_s35) & 5'h1f) !== bank_21_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | ((((blk7000001_r0_live) && (blk7000001_commit[3])) && ((blk7000001_commit[3] & lreg_b7000001_c2_s31_31))) && ((((lreg_b7000001_c2_s28_28) & 5'h1f) !== bank_21_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | ((((((blk7000001_r0_live) && (blk7000001_commit[4])) && ((blk7000001_commit[4] & lreg_b7000001_c0_s272_272))) && ((((lreg_b7000001_c0_s310_310) & 5'h1f) !== bank_21_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | ((((blk7000001_r0_live) && (blk7000001_commit[4])) && ((blk7000001_commit[4] & lreg_b7000001_c3_s36_36))) && ((((lreg_b7000001_c0_s731_731) & 5'h1f) !== bank_21_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | ((((blk7000001_r0_live) && (blk7000001_commit[5])) && ((blk7000001_commit[5] & lreg_b7000001_c1_s28_28))) && ((((lreg_b7000001_c0_s406_406) & 5'h1f) !== bank_21_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0)))))))
        $fatal(1, "local-memory bank 21 port 1 received conflicting scheduled commands");
    if (rst_n && (((bank26_reset_p0_en) && (((bank26_reset_p0_addr) !== bank_26_p0_addr) || ((1'b1) !== memory_commands_bank26_p0_en) || ((1'b1) && (((32'd0) !== bank_26_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk7000001_c6_s17_bank26_en) && (((memory_commands_blk7000001_c6_s17_bank26_addr) !== bank_26_p0_addr) || ((1'b1) !== memory_commands_bank26_p0_en) || ((1'b1) && (((store_b1_c6_s17_payload_use_e6) !== bank_26_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 26 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk7000001_r0_live) && (blk7000001_commit[2])) && ((blk7000001_commit[2] & direct_out_b7000001_c2_s27_use_e2_exclude_c2_s27))) && ((((direct_out_b7000001_c2_s28_use_e2_exclude_c2_s28) & 5'h1f) !== bank_26_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | ((((blk7000001_r0_live) && (blk7000001_commit[3])) && ((blk7000001_commit[3] & direct_out_b7000001_c3_s36_use_e3_exclude_c3_s36))) && ((((lreg_b7000001_c0_s731_731) & 5'h1f) !== bank_26_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | ((((blk7000001_r0_live) && (blk7000001_commit[4])) && ((blk7000001_commit[4] & lreg_b7000001_c3_s9_9))) && ((((lreg_b7000001_c0_s309_309) & 5'h1f) !== bank_26_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0)))))))
        $fatal(1, "local-memory bank 26 port 1 received conflicting scheduled commands");
    if (rst_n && (((bank31_reset_p0_en) && (((bank31_reset_p0_addr) !== bank_31_p0_addr) || ((1'b1) !== memory_commands_bank31_p0_en) || ((1'b1) && (((256'd0) !== bank_31_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk7000001_c5_s36_bank31_en) && (((memory_commands_blk7000001_c5_s36_bank31_addr) !== bank_31_p0_addr) || ((1'b1) !== memory_commands_bank31_p0_en) || ((1'b1) && (((store_b1_c5_s36_payload_use_e5) !== bank_31_p0_wdata) || ((memory_commands_blk7000001_c5_s36_bank31_program_write_mask) !== 1'd1)))))))
        $fatal(1, "local-memory bank 31 port 0 received conflicting scheduled commands");
    if (rst_n && (((bank35_reset_p0_en) && (((bank35_reset_p0_addr) !== bank_35_p0_addr) || ((1'b1) !== memory_commands_bank35_p0_en) || ((1'b1) && (((256'd0) !== bank_35_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk7000001_c5_s35_bank35_en) && (((memory_commands_blk7000001_c5_s35_bank35_addr) !== bank_35_p0_addr) || ((1'b1) !== memory_commands_bank35_p0_en) || ((1'b1) && (((store_b1_c5_s35_payload_use_e5) !== bank_35_p0_wdata) || ((memory_commands_blk7000001_c5_s35_bank35_program_write_mask) !== 1'd1)))))))
        $fatal(1, "local-memory bank 35 port 0 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk7000001_commit[0])) begin
    if (siderix_stream_config == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned((|stream_pin_endpoint0_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk7000001_commit[0])) begin
    if (siderix_input_1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_1, $signed(in_param_1), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_1, $signed(in_param_1), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk7000001_commit[0])) begin
    if (siderix_input_2 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_2, $unsigned(in_param_2), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_2, $unsigned(in_param_2), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk7000001_commit[0] & direct_out_b7000001_c0_s511_use_e0_exclude_c0_s511))) begin
    if (siderix_stream_requests == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_requests, $unsigned(stream_capture_b1_c0_p6_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_requests, $unsigned(stream_capture_b1_c0_p6_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk7000001_commit[0] & direct_out_b7000001_c0_s501_use_e0_exclude_c0_s501))) begin
    if (siderix_stream_publications == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_publications, $unsigned(stream_capture_b1_c0_p3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_publications, $unsigned(stream_capture_b1_c0_p3_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk7000001_commit[0] & direct_out_b7000001_c0_s535_use_e0_exclude_c0_s535))) begin
    if (siderix_stream_completed == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_completed, $unsigned(stream_capture_b1_c0_p1_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_completed, $unsigned(stream_capture_b1_c0_p1_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk7000001_commit[0] & direct_out_b7000001_c0_s600_use_e0_exclude_c0_s600))) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c0_p5_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b1_c0_p5_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk7000001_commit[0] & direct_out_b7000001_c0_s583_use_e0_exclude_c0_s583))) begin
    if (siderix_stream_descriptors == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_descriptors, $unsigned(stream_capture_b1_c0_p4_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_descriptors, $unsigned(stream_capture_b1_c0_p4_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk7000001_commit[1] & lreg_b7000001_c0_s62_62))) begin
    if (siderix_stream_parsed == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_parsed, $unsigned(stream_capture_b1_c1_p2_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_parsed, $unsigned(stream_capture_b1_c1_p2_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk7000001_commit[1] & lreg_b7000001_c0_s216_216))) begin
    if (siderix_stream_consumed == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_consumed, $unsigned(stream_capture_b1_c1_p9_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_consumed, $unsigned(stream_capture_b1_c1_p9_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk7000001_commit[2] & lreg_b7000001_c1_s12_12))) begin
    if (siderix_stream_outcomes == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_outcomes, $unsigned(stream_capture_b1_c2_p8_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_outcomes, $unsigned(stream_capture_b1_c2_p8_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk7000001_commit[5] & lreg_b7000001_c0_s272_272))) begin
    if (siderix_stream_store == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_store, $unsigned(stream_capture_b1_c5_p7_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_store, $unsigned(stream_capture_b1_c5_p7_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk7000001_commit[6] & lreg_b7000001_c2_s99_99))) begin
    if (siderix_stream_store == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_store, $unsigned(stream_capture_b1_c6_p7_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_store, $unsigned(stream_capture_b1_c6_p7_offer_credit), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk7000000_r0_live && blk7000000_commit[0]);
wire arch_r4097_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4098_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4099_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4100_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4101_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4102_c0_we = (blk7000001_r0_live && blk7000001_commit[5]);
wire arch_r4103_c0_we = (blk7000001_r0_live && blk7000001_commit[5]);
wire arch_r4104_c0_we = (blk7000001_r0_live && blk7000001_commit[5]);
wire arch_r4105_c0_we = (blk7000001_r0_live && blk7000001_commit[5]);
wire arch_r4106_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4107_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4107_c0 = arch_r4350;
wire arch_r4108_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4108_c0 = arch_r4349;
wire arch_r4109_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4110_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [4:0] arch_wd_r4110_c0 = arch_r4347;
wire arch_r4111_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4112_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4113_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4114_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4115_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4116_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4117_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4118_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4119_c0_we = (blk7000001_r0_live && blk7000001_commit[5]);
wire arch_r4120_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4121_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4122_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4123_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4124_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4125_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4126_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4127_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4128_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4129_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4130_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4131_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4132_c0_we = (blk7000001_r0_live && blk7000001_commit[5]);
wire arch_r4133_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4134_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4135_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4136_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4137_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4138_c0_we = (blk7000001_r0_live && blk7000001_commit[5]);
wire arch_r4139_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4140_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4141_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4142_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4143_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4144_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4145_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4146_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4147_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4148_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4149_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4150_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire arch_r4151_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4152_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4153_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4154_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4155_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4156_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4157_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4158_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4159_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4160_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4161_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4162_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4163_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4164_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4165_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4166_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4167_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4168_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4169_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4170_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4171_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4172_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4173_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4174_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4175_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4176_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4177_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4178_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4179_c0_we = (blk7000001_r0_live && blk7000001_commit[2]);
wire arch_r4180_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4181_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4181_c0 = arch_r4244;
wire arch_r4182_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4182_c0 = arch_r4243;
wire arch_r4183_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4183_c0 = arch_r4242;
wire arch_r4184_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4184_c0 = arch_r4241;
wire arch_r4185_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4185_c0 = arch_r4239;
wire arch_r4186_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4186_c0 = arch_r4240;
wire arch_r4187_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4187_c0 = arch_r4238;
wire arch_r4188_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4188_c0 = arch_r4237;
wire arch_r4189_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4190_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4191_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4192_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4193_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4194_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4195_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4196_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4197_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4198_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4199_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4200_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4201_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4202_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4203_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4204_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4205_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4206_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4207_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4208_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4209_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4210_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4211_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4212_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4213_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4214_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4215_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4216_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4217_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4218_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4219_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4220_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4221_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4222_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4223_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4224_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4225_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4226_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4227_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4228_c0_we = (blk7000001_r0_live && blk7000001_commit[4]);
wire arch_r4229_c0_we = (blk7000001_r0_live && blk7000001_r0_c6_active);
wire [31:0] arch_wd_r4229_c0 = arch_r4314;
wire arch_r4230_c0_we = (blk7000001_r0_live && blk7000001_commit[3]);
wire arch_r4231_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4232_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4237_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4238_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4239_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4240_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4241_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4242_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4243_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4244_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4314_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r4347_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4349_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4350_c0_we = (blk7000001_r0_live && blk7000001_commit[1]);
wire arch_r4527_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r5410_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);
wire arch_r5442_c0_we = (blk7000001_r0_live && blk7000001_commit[0]);

// Local completion-value write enables
wire [14:0] lreg_b7000001_c0_s175_175_wd = fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0];
assign lreg_b7000001_c0_s175_175_read_capture_b1_c0_s175_row_read_e2_age2_r0 = (capture_b1_c0_s175_enable_source_physical1_valid ? lreg_b7000001_c0_s175_175_wd : lreg_b7000001_c0_s175_175);
wire [16:0] lreg_b7000001_c0_s281_281_wd = direct_out_b7000001_c0_s281_use_e0_exclude_c0_s281[16:0];
wire lreg_b7000001_c0_s313_313_wd = direct_out_b7000001_c0_s313_use_e0_exclude_c0_s313[0];
wire lreg_b7000001_c0_s516_516_wd = direct_out_b7000001_c0_s516_use_e0_exclude_c0_s516[0];
wire lreg_b7000001_c0_s678_678_wd = direct_out_b7000001_c0_s678_use_e0_exclude_c0_s678[0];
wire [14:0] lreg_b7000001_c1_s13_13_wd = fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0];
assign lreg_b7000001_c1_s13_13_read_capture_b1_c1_s13_row_read_e3_age2_r0 = (capture_b1_c1_s13_enable_source_physical1_valid ? lreg_b7000001_c1_s13_13_wd : lreg_b7000001_c1_s13_13);
wire lreg_b7000001_c1_s22_22_wd = direct_out_b7000001_c1_s22_use_e1_exclude_c1_s22[0];
wire [14:0] lreg_b7000001_c2_s2_2_wd = fu_c0_int_mul__w26__u15__s12__VDSP1_0_y[14:0];
assign lreg_b7000001_c2_s2_2_read_capture_b1_c2_s2_row_read_e4_age2_r0 = (capture_b1_c2_s2_enable_source_physical1_valid ? lreg_b7000001_c2_s2_2_wd : lreg_b7000001_c2_s2_2);

always @(posedge clk) begin
    if (!scope_reset_n_q) begin
        arch_r4097 <= 0;
        arch_r4098 <= 0;
        arch_r4099 <= 0;
        arch_r4101 <= 0;
        arch_r4102 <= 0;
        arch_r4103 <= 0;
        arch_r4104 <= 0;
        arch_r4105 <= 0;
        arch_r4106 <= 0;
        arch_r4107 <= 0;
        arch_r4108 <= 0;
        arch_r4109 <= 0;
        arch_r4110 <= 0;
        arch_r4112 <= 0;
        arch_r4113 <= 0;
        arch_r4114 <= 0;
        arch_r4115 <= 0;
        arch_r4116 <= 0;
        arch_r4117 <= 0;
        arch_r4118 <= 0;
        arch_r4119 <= 5'h16;
        arch_r4120 <= 0;
        arch_r4121 <= 0;
        arch_r4122 <= 0;
        arch_r4123 <= 0;
        arch_r4124 <= 0;
        arch_r4125 <= 0;
        arch_r4126 <= 0;
        arch_r4127 <= 0;
        arch_r4128 <= 0;
        arch_r4129 <= 0;
        arch_r4130 <= 0;
        arch_r4131 <= 0;
        arch_r4132 <= 0;
        arch_r4133 <= 0;
        arch_r4134 <= 0;
        arch_r4135 <= 0;
        arch_r4136 <= 0;
        arch_r4137 <= 0;
        arch_r4138 <= 3'h6;
        arch_r4139 <= 0;
        arch_r4140 <= 0;
        arch_r4141 <= 0;
        arch_r4142 <= 0;
        arch_r4143 <= 0;
        arch_r4144 <= 0;
        arch_r4145 <= 0;
        arch_r4146 <= 0;
        arch_r4147 <= 0;
        arch_r4148 <= 0;
        arch_r4149 <= 0;
        arch_r4150 <= 0;
        arch_r4151 <= 0;
        arch_r4152 <= 0;
        arch_r4153 <= 0;
        arch_r4154 <= 0;
        arch_r4155 <= 0;
        arch_r4156 <= 0;
        arch_r4157 <= 0;
        arch_r4158 <= 0;
        arch_r4159 <= 0;
        arch_r4160 <= 0;
        arch_r4161 <= 0;
        arch_r4162 <= 0;
        arch_r4163 <= 0;
        arch_r4164 <= 0;
        arch_r4165 <= 0;
        arch_r4166 <= 0;
        arch_r4167 <= 0;
        arch_r4168 <= 0;
        arch_r4169 <= 0;
        arch_r4170 <= 0;
        arch_r4171 <= 0;
        arch_r4172 <= 0;
        arch_r4173 <= 0;
        arch_r4174 <= 0;
        arch_r4175 <= 0;
        arch_r4176 <= 0;
        arch_r4177 <= 0;
        arch_r4178 <= 0;
        arch_r4179 <= 0;
        arch_r4180 <= 0;
        arch_r4181 <= 0;
        arch_r4182 <= 0;
        arch_r4183 <= 0;
        arch_r4184 <= 0;
        arch_r4185 <= 0;
        arch_r4186 <= 0;
        arch_r4187 <= 0;
        arch_r4188 <= 0;
        arch_r4189 <= 0;
        arch_r4190 <= 0;
        arch_r4191 <= 0;
        arch_r4192 <= 0;
        arch_r4193 <= 0;
        arch_r4194 <= 0;
        arch_r4195 <= 0;
        arch_r4196 <= 0;
        arch_r4197 <= 0;
        arch_r4198 <= 0;
        arch_r4199 <= 0;
        arch_r4200 <= 0;
        arch_r4201 <= 0;
        arch_r4202 <= 0;
        arch_r4203 <= 0;
        arch_r4204 <= 0;
        arch_r4205 <= 0;
        arch_r4206 <= 0;
        arch_r4207 <= 0;
        arch_r4208 <= 0;
        arch_r4209 <= 0;
        arch_r4210 <= 0;
        arch_r4211 <= 0;
        arch_r4212 <= 0;
        arch_r4213 <= 0;
        arch_r4214 <= 0;
        arch_r4215 <= 0;
        arch_r4216 <= 0;
        arch_r4217 <= 0;
        arch_r4218 <= 0;
        arch_r4219 <= 0;
        arch_r4220 <= 0;
        arch_r4221 <= 0;
        arch_r4222 <= 0;
        arch_r4223 <= 0;
        arch_r4224 <= 0;
        arch_r4225 <= 0;
        arch_r4226 <= 0;
        arch_r4227 <= 0;
        arch_r4228 <= 0;
        arch_r4229 <= 32'h1;
        arch_r4230 <= 0;
        arch_r4231 <= 0;
        arch_r4232 <= 0;
    end else begin
        if (blk7000000_r0_live) begin
        end
        if (blk7000001_r0_live) begin
        end
        if (arch_r4097_c0_we) arch_r4097 <= direct_out_b7000001_c4_s181_use_e4_exclude_c4_s181;
        if (arch_r4098_c0_we) arch_r4098 <= direct_out_b7000001_c1_s45_use_e1_exclude_c1_s45;
        if (arch_r4099_c0_we) arch_r4099 <= direct_out_b7000001_c6_s2_use_e6_exclude_c6_s2;
        if (arch_r4101_c0_we) arch_r4101 <= direct_out_b7000001_c6_s1_use_e6_exclude_c6_s1;
        if (arch_r4102_c0_we) arch_r4102 <= direct_out_b7000001_c5_s43_use_e5_exclude_c5_s43;
        if (arch_r4103_c0_we) arch_r4103 <= direct_out_b7000001_c5_s42_use_e5_exclude_c5_s42;
        if (arch_r4104_c0_we) arch_r4104 <= direct_out_b7000001_c5_s41_use_e5_exclude_c5_s41;
        if (arch_r4105_c0_we) arch_r4105 <= direct_out_b7000001_c5_s40_use_e5_exclude_c5_s40;
        if (arch_r4106_c0_we) arch_r4106 <= direct_out_b7000001_c1_s60_use_e1_exclude_c1_s60;
        if (arch_r4107_c0_we) arch_r4107 <= arch_wd_r4107_c0;
        if (arch_r4108_c0_we) arch_r4108 <= arch_wd_r4108_c0;
        if (arch_r4109_c0_we) arch_r4109 <= direct_out_b7000001_c6_s31_use_e6_exclude_c6_s31;
        if (arch_r4110_c0_we) arch_r4110 <= arch_wd_r4110_c0;
        if (arch_r4112_c0_we) arch_r4112 <= direct_out_b7000001_c1_s56_use_e1_exclude_c1_s56;
        if (arch_r4113_c0_we) arch_r4113 <= direct_out_b7000001_c0_s681_use_e0_exclude_c0_s681;
        if (arch_r4114_c0_we) arch_r4114 <= direct_out_b7000001_c0_s682_use_e0_exclude_c0_s682;
        if (arch_r4115_c0_we) arch_r4115 <= direct_out_b7000001_c0_s687_use_e0_exclude_c0_s687;
        if (arch_r4116_c0_we) arch_r4116 <= direct_out_b7000001_c1_s54_use_e1_exclude_c1_s54;
        if (arch_r4117_c0_we) arch_r4117 <= direct_out_b7000001_c1_s55_use_e1_exclude_c1_s55;
        if (arch_r4118_c0_we) arch_r4118 <= direct_out_b7000001_c0_s683_use_e0_exclude_c0_s683;
        if (arch_r4119_c0_we) arch_r4119 <= direct_out_b7000001_c5_s38_use_e5_exclude_c5_s38;
        if (arch_r4120_c0_we) arch_r4120 <= direct_out_b7000001_c3_s104_use_e3_exclude_c3_s104;
        if (arch_r4121_c0_we) arch_r4121 <= direct_out_b7000001_c2_s9_use_e2_exclude_c2_s9;
        if (arch_r4122_c0_we) arch_r4122 <= direct_out_b7000001_c2_s10_use_e2_exclude_c2_s10;
        if (arch_r4123_c0_we) arch_r4123 <= direct_out_b7000001_c2_s11_use_e2_exclude_c2_s11;
        if (arch_r4124_c0_we) arch_r4124 <= direct_out_b7000001_c1_s49_use_e1_exclude_c1_s49;
        if (arch_r4125_c0_we) arch_r4125 <= direct_out_b7000001_c1_s50_use_e1_exclude_c1_s50;
        if (arch_r4126_c0_we) arch_r4126 <= direct_out_b7000001_c3_s105_use_e3_exclude_c3_s105;
        if (arch_r4127_c0_we) arch_r4127 <= direct_out_b7000001_c3_s106_use_e3_exclude_c3_s106;
        if (arch_r4128_c0_we) arch_r4128 <= direct_out_b7000001_c4_s172_use_e4_exclude_c4_s172;
        if (arch_r4129_c0_we) arch_r4129 <= direct_out_b7000001_c1_s51_use_e1_exclude_c1_s51;
        if (arch_r4130_c0_we) arch_r4130 <= direct_out_b7000001_c3_s107_use_e3_exclude_c3_s107;
        if (arch_r4131_c0_we) arch_r4131 <= direct_out_b7000001_c3_s108_use_e3_exclude_c3_s108;
        if (arch_r4132_c0_we) arch_r4132 <= direct_out_b7000001_c5_s32_use_e5_exclude_c5_s32;
        if (arch_r4133_c0_we) arch_r4133 <= direct_out_b7000001_c2_s128_use_e2_exclude_c2_s128;
        if (arch_r4134_c0_we) arch_r4134 <= direct_out_b7000001_c6_s30_use_e6_exclude_c6_s30;
        if (arch_r4135_c0_we) arch_r4135 <= direct_out_b7000001_c6_s32_use_e6_exclude_c6_s32;
        if (arch_r4136_c0_we) arch_r4136 <= direct_out_b7000001_c2_s126_use_e2_exclude_c2_s126;
        if (arch_r4137_c0_we) arch_r4137 <= direct_out_b7000001_c6_s28_use_e6_exclude_c6_s28;
        if (arch_r4138_c0_we) arch_r4138 <= direct_out_b7000001_c5_s33_use_e5_exclude_c5_s33;
        if (arch_r4139_c0_we) arch_r4139 <= direct_out_b7000001_c6_s27_use_e6_exclude_c6_s27;
        if (arch_r4140_c0_we) arch_r4140 <= direct_out_b7000001_c1_s48_use_e1_exclude_c1_s48;
        if (arch_r4141_c0_we) arch_r4141 <= direct_out_b7000001_c6_s26_use_e6_exclude_c6_s26;
        if (arch_r4142_c0_we) arch_r4142 <= direct_out_b7000001_c1_s47_use_e1_exclude_c1_s47;
        if (arch_r4143_c0_we) arch_r4143 <= direct_out_b7000001_c6_s25_use_e6_exclude_c6_s25;
        if (arch_r4144_c0_we) arch_r4144 <= direct_out_b7000001_c6_s24_use_e6_exclude_c6_s24;
        if (arch_r4145_c0_we) arch_r4145 <= direct_out_b7000001_c6_s23_use_e6_exclude_c6_s23;
        if (arch_r4146_c0_we) arch_r4146 <= direct_out_b7000001_c6_s22_use_e6_exclude_c6_s22;
        if (arch_r4147_c0_we) arch_r4147 <= direct_out_b7000001_c6_s21_use_e6_exclude_c6_s21;
        if (arch_r4148_c0_we) arch_r4148 <= direct_out_b7000001_c6_s20_use_e6_exclude_c6_s20;
        if (arch_r4149_c0_we) arch_r4149 <= direct_out_b7000001_c6_s19_use_e6_exclude_c6_s19;
        if (arch_r4150_c0_we) arch_r4150 <= direct_out_b7000001_c6_s18_use_e6_exclude_c6_s18;
        if (arch_r4151_c0_we) arch_r4151 <= direct_out_b7000001_c3_s128_use_e3_exclude_c3_s128;
        if (arch_r4152_c0_we) arch_r4152 <= direct_out_b7000001_c3_s97_use_e3_exclude_c3_s97;
        if (arch_r4153_c0_we) arch_r4153 <= direct_out_b7000001_c3_s98_use_e3_exclude_c3_s98;
        if (arch_r4154_c0_we) arch_r4154 <= direct_out_b7000001_c3_s99_use_e3_exclude_c3_s99;
        if (arch_r4155_c0_we) arch_r4155 <= direct_out_b7000001_c3_s100_use_e3_exclude_c3_s100;
        if (arch_r4156_c0_we) arch_r4156 <= direct_out_b7000001_c3_s101_use_e3_exclude_c3_s101;
        if (arch_r4157_c0_we) arch_r4157 <= direct_out_b7000001_c3_s126_use_e3_exclude_c3_s126;
        if (arch_r4158_c0_we) arch_r4158 <= direct_out_b7000001_c4_s180_use_e4_exclude_c4_s180;
        if (arch_r4159_c0_we) arch_r4159 <= direct_out_b7000001_c4_s179_use_e4_exclude_c4_s179;
        if (arch_r4160_c0_we) arch_r4160 <= direct_out_b7000001_c1_s52_use_e1_exclude_c1_s52;
        if (arch_r4161_c0_we) arch_r4161 <= direct_out_b7000001_c3_s124_use_e3_exclude_c3_s124;
        if (arch_r4162_c0_we) arch_r4162 <= direct_out_b7000001_c4_s177_use_e4_exclude_c4_s177;
        if (arch_r4163_c0_we) arch_r4163 <= direct_out_b7000001_c4_s176_use_e4_exclude_c4_s176;
        if (arch_r4164_c0_we) arch_r4164 <= direct_out_b7000001_c3_s120_use_e3_exclude_c3_s120;
        if (arch_r4165_c0_we) arch_r4165 <= direct_out_b7000001_c3_s119_use_e3_exclude_c3_s119;
        if (arch_r4166_c0_we) arch_r4166 <= direct_out_b7000001_c3_s118_use_e3_exclude_c3_s118;
        if (arch_r4167_c0_we) arch_r4167 <= direct_out_b7000001_c3_s117_use_e3_exclude_c3_s117;
        if (arch_r4168_c0_we) arch_r4168 <= direct_out_b7000001_c3_s116_use_e3_exclude_c3_s116;
        if (arch_r4169_c0_we) arch_r4169 <= direct_out_b7000001_c3_s115_use_e3_exclude_c3_s115;
        if (arch_r4170_c0_we) arch_r4170 <= direct_out_b7000001_c3_s114_use_e3_exclude_c3_s114;
        if (arch_r4171_c0_we) arch_r4171 <= direct_out_b7000001_c3_s113_use_e3_exclude_c3_s113;
        if (arch_r4172_c0_we) arch_r4172 <= direct_out_b7000001_c2_s129_use_e2_exclude_c2_s129;
        if (arch_r4173_c0_we) arch_r4173 <= direct_out_b7000001_c2_s130_use_e2_exclude_c2_s130;
        if (arch_r4174_c0_we) arch_r4174 <= direct_out_b7000001_c2_s131_use_e2_exclude_c2_s131;
        if (arch_r4175_c0_we) arch_r4175 <= direct_out_b7000001_c2_s132_use_e2_exclude_c2_s132;
        if (arch_r4176_c0_we) arch_r4176 <= direct_out_b7000001_c2_s133_use_e2_exclude_c2_s133;
        if (arch_r4177_c0_we) arch_r4177 <= direct_out_b7000001_c2_s134_use_e2_exclude_c2_s134;
        if (arch_r4178_c0_we) arch_r4178 <= direct_out_b7000001_c2_s135_use_e2_exclude_c2_s135;
        if (arch_r4179_c0_we) arch_r4179 <= direct_out_b7000001_c2_s136_use_e2_exclude_c2_s136;
        if (arch_r4180_c0_we) arch_r4180 <= direct_out_b7000001_c1_s46_use_e1_exclude_c1_s46;
        if (arch_r4181_c0_we) arch_r4181 <= arch_wd_r4181_c0;
        if (arch_r4182_c0_we) arch_r4182 <= arch_wd_r4182_c0;
        if (arch_r4183_c0_we) arch_r4183 <= arch_wd_r4183_c0;
        if (arch_r4184_c0_we) arch_r4184 <= arch_wd_r4184_c0;
        if (arch_r4185_c0_we) arch_r4185 <= arch_wd_r4185_c0;
        if (arch_r4186_c0_we) arch_r4186 <= arch_wd_r4186_c0;
        if (arch_r4187_c0_we) arch_r4187 <= arch_wd_r4187_c0;
        if (arch_r4188_c0_we) arch_r4188 <= arch_wd_r4188_c0;
        if (arch_r4189_c0_we) arch_r4189 <= direct_out_b7000001_c4_s133_use_e4_exclude_c4_s133;
        if (arch_r4190_c0_we) arch_r4190 <= direct_out_b7000001_c4_s135_use_e4_exclude_c4_s135;
        if (arch_r4191_c0_we) arch_r4191 <= direct_out_b7000001_c4_s136_use_e4_exclude_c4_s136;
        if (arch_r4192_c0_we) arch_r4192 <= direct_out_b7000001_c4_s137_use_e4_exclude_c4_s137;
        if (arch_r4193_c0_we) arch_r4193 <= direct_out_b7000001_c4_s138_use_e4_exclude_c4_s138;
        if (arch_r4194_c0_we) arch_r4194 <= direct_out_b7000001_c4_s139_use_e4_exclude_c4_s139;
        if (arch_r4195_c0_we) arch_r4195 <= direct_out_b7000001_c4_s140_use_e4_exclude_c4_s140;
        if (arch_r4196_c0_we) arch_r4196 <= direct_out_b7000001_c4_s141_use_e4_exclude_c4_s141;
        if (arch_r4197_c0_we) arch_r4197 <= direct_out_b7000001_c4_s142_use_e4_exclude_c4_s142;
        if (arch_r4198_c0_we) arch_r4198 <= direct_out_b7000001_c4_s143_use_e4_exclude_c4_s143;
        if (arch_r4199_c0_we) arch_r4199 <= direct_out_b7000001_c4_s144_use_e4_exclude_c4_s144;
        if (arch_r4200_c0_we) arch_r4200 <= direct_out_b7000001_c4_s145_use_e4_exclude_c4_s145;
        if (arch_r4201_c0_we) arch_r4201 <= direct_out_b7000001_c4_s146_use_e4_exclude_c4_s146;
        if (arch_r4202_c0_we) arch_r4202 <= direct_out_b7000001_c4_s147_use_e4_exclude_c4_s147;
        if (arch_r4203_c0_we) arch_r4203 <= direct_out_b7000001_c4_s148_use_e4_exclude_c4_s148;
        if (arch_r4204_c0_we) arch_r4204 <= direct_out_b7000001_c4_s149_use_e4_exclude_c4_s149;
        if (arch_r4205_c0_we) arch_r4205 <= direct_out_b7000001_c4_s150_use_e4_exclude_c4_s150;
        if (arch_r4206_c0_we) arch_r4206 <= direct_out_b7000001_c4_s151_use_e4_exclude_c4_s151;
        if (arch_r4207_c0_we) arch_r4207 <= direct_out_b7000001_c4_s152_use_e4_exclude_c4_s152;
        if (arch_r4208_c0_we) arch_r4208 <= direct_out_b7000001_c4_s153_use_e4_exclude_c4_s153;
        if (arch_r4209_c0_we) arch_r4209 <= direct_out_b7000001_c4_s154_use_e4_exclude_c4_s154;
        if (arch_r4210_c0_we) arch_r4210 <= direct_out_b7000001_c4_s155_use_e4_exclude_c4_s155;
        if (arch_r4211_c0_we) arch_r4211 <= direct_out_b7000001_c4_s156_use_e4_exclude_c4_s156;
        if (arch_r4212_c0_we) arch_r4212 <= direct_out_b7000001_c4_s157_use_e4_exclude_c4_s157;
        if (arch_r4213_c0_we) arch_r4213 <= direct_out_b7000001_c4_s158_use_e4_exclude_c4_s158;
        if (arch_r4214_c0_we) arch_r4214 <= direct_out_b7000001_c4_s159_use_e4_exclude_c4_s159;
        if (arch_r4215_c0_we) arch_r4215 <= direct_out_b7000001_c4_s160_use_e4_exclude_c4_s160;
        if (arch_r4216_c0_we) arch_r4216 <= direct_out_b7000001_c4_s161_use_e4_exclude_c4_s161;
        if (arch_r4217_c0_we) arch_r4217 <= direct_out_b7000001_c4_s162_use_e4_exclude_c4_s162;
        if (arch_r4218_c0_we) arch_r4218 <= direct_out_b7000001_c4_s163_use_e4_exclude_c4_s163;
        if (arch_r4219_c0_we) arch_r4219 <= direct_out_b7000001_c4_s164_use_e4_exclude_c4_s164;
        if (arch_r4220_c0_we) arch_r4220 <= direct_out_b7000001_c3_s1_use_e3_exclude_c3_s1;
        if (arch_r4221_c0_we) arch_r4221 <= direct_out_b7000001_c3_s2_use_e3_exclude_c3_s2;
        if (arch_r4222_c0_we) arch_r4222 <= direct_out_b7000001_c3_s3_use_e3_exclude_c3_s3;
        if (arch_r4223_c0_we) arch_r4223 <= direct_out_b7000001_c4_s165_use_e4_exclude_c4_s165;
        if (arch_r4224_c0_we) arch_r4224 <= direct_out_b7000001_c4_s166_use_e4_exclude_c4_s166;
        if (arch_r4225_c0_we) arch_r4225 <= direct_out_b7000001_c4_s167_use_e4_exclude_c4_s167;
        if (arch_r4226_c0_we) arch_r4226 <= direct_out_b7000001_c4_s168_use_e4_exclude_c4_s168;
        if (arch_r4227_c0_we) arch_r4227 <= direct_out_b7000001_c4_s169_use_e4_exclude_c4_s169;
        if (arch_r4228_c0_we) arch_r4228 <= direct_out_b7000001_c4_s170_use_e4_exclude_c4_s170;
        if (arch_r4229_c0_we) arch_r4229 <= arch_wd_r4229_c0;
        if (arch_r4230_c0_we) arch_r4230 <= direct_out_b7000001_c3_s102_use_e3_exclude_c3_s102;
        if (arch_r4231_c0_we) arch_r4231 <= direct_out_b7000001_c0_s703_use_e0_exclude_c0_s703;
        if (arch_r4232_c0_we) arch_r4232 <= direct_out_b7000001_c0_s666_use_e0_exclude_c0_s666;
        if (blk7000000_r0_live) begin
        end
        if (blk7000001_r0_c6_active) begin
        end
    end
    if (arch_r4096_c0_we) arch_r4096 <= 1'd1;
    if (arch_r4100_c0_we) arch_r4100 <= direct_out_b7000001_c1_s61_use_e1_exclude_c1_s61;
    if (arch_r4111_c0_we) arch_r4111 <= direct_out_b7000001_c1_s57_use_e1_exclude_c1_s57;
    if (arch_r4237_c0_we) arch_r4237 <= direct_out_b7000001_c0_s695_use_e0_exclude_c0_s695;
    if (arch_r4238_c0_we) arch_r4238 <= direct_out_b7000001_c0_s696_use_e0_exclude_c0_s696;
    if (arch_r4239_c0_we) arch_r4239 <= direct_out_b7000001_c0_s697_use_e0_exclude_c0_s697;
    if (arch_r4240_c0_we) arch_r4240 <= direct_out_b7000001_c0_s698_use_e0_exclude_c0_s698;
    if (arch_r4241_c0_we) arch_r4241 <= direct_out_b7000001_c0_s699_use_e0_exclude_c0_s699;
    if (arch_r4242_c0_we) arch_r4242 <= direct_out_b7000001_c0_s700_use_e0_exclude_c0_s700;
    if (arch_r4243_c0_we) arch_r4243 <= direct_out_b7000001_c0_s701_use_e0_exclude_c0_s701;
    if (arch_r4244_c0_we) arch_r4244 <= direct_out_b7000001_c0_s702_use_e0_exclude_c0_s702;
    if (arch_r4314_c0_we) arch_r4314 <= direct_out_b7000001_c0_s685_use_e0_exclude_c0_s685;
    if (arch_r4347_c0_we) arch_r4347 <= direct_out_b7000001_c1_s53_use_e1_exclude_c1_s53;
    if (arch_r4349_c0_we) arch_r4349 <= direct_out_b7000001_c1_s58_use_e1_exclude_c1_s58;
    if (arch_r4350_c0_we) arch_r4350 <= direct_out_b7000001_c1_s59_use_e1_exclude_c1_s59;
    if (stream_capture_b1_c1_p0_write) arch_r4446 <= blk7000001_write_1_1_4446_data;
    if (stream_capture_b1_c1_p0_write) arch_r4447 <= blk7000001_write_1_1_4447_data;
    if (stream_capture_b1_c1_p0_write) arch_r4448 <= blk7000001_write_1_1_4448_data;
    if (stream_capture_b1_c1_p0_write) arch_r4449 <= blk7000001_write_1_1_4449_data;
    if (stream_capture_b1_c1_p0_write) arch_r4450 <= blk7000001_write_1_1_4450_data;
    if (stream_capture_b1_c1_p0_write) arch_r4451 <= blk7000001_write_1_1_4451_data;
    if (stream_capture_b1_c1_p0_write) arch_r4452 <= blk7000001_write_1_1_4452_data;
    if (stream_capture_b1_c2_p8_write) arch_r4453 <= blk7000001_write_1_2_4453_data;
    if (stream_capture_b1_c1_p2_write) arch_r4454 <= blk7000001_write_1_1_4454_data;
    if (stream_capture_b1_c1_p2_write) arch_r4455 <= blk7000001_write_1_1_4455_data;
    if (stream_capture_b1_c1_p2_write) arch_r4456 <= blk7000001_write_1_1_4456_data;
    if (stream_capture_b1_c1_p2_write) arch_r4457 <= blk7000001_write_1_1_4457_data;
    if (stream_capture_b1_c1_p2_write) arch_r4458 <= blk7000001_write_1_1_4458_data;
    if (stream_capture_b1_c1_p2_write) arch_r4459 <= blk7000001_write_1_1_4459_data;
    if (stream_capture_b1_c1_p2_write) arch_r4460 <= blk7000001_write_1_1_4460_data;
    if (stream_capture_b1_c1_p2_write) arch_r4461 <= blk7000001_write_1_1_4461_data;
    if (stream_capture_b1_c1_p2_write) arch_r4462 <= blk7000001_write_1_1_4462_data;
    if (stream_capture_b1_c1_p2_write) arch_r4463 <= blk7000001_write_1_1_4463_data;
    if (stream_capture_b1_c1_p2_write) arch_r4464 <= blk7000001_write_1_1_4464_data;
    if (stream_capture_b1_c1_p2_write) arch_r4465 <= blk7000001_write_1_1_4465_data;
    if (stream_capture_b1_c1_p2_write) arch_r4466 <= blk7000001_write_1_1_4466_data;
    if (stream_capture_b1_c1_p2_write) arch_r4467 <= blk7000001_write_1_1_4467_data;
    if (stream_capture_b1_c1_p2_write) arch_r4468 <= blk7000001_write_1_1_4468_data;
    if (stream_capture_b1_c1_p2_write) arch_r4469 <= blk7000001_write_1_1_4469_data;
    if (stream_capture_b1_c1_p2_write) arch_r4470 <= blk7000001_write_1_1_4470_data;
    if (stream_capture_b1_c1_p2_write) arch_r4471 <= blk7000001_write_1_1_4471_data;
    if (stream_capture_b1_c1_p2_write) arch_r4473 <= blk7000001_write_1_1_4473_data;
    if (stream_capture_b1_c1_p2_write) arch_r4474 <= blk7000001_write_1_1_4474_data;
    if (stream_capture_b1_c1_p2_write) arch_r4475 <= blk7000001_write_1_1_4475_data;
    if (stream_capture_b1_c1_p2_write) arch_r4476 <= blk7000001_write_1_1_4476_data;
    if (stream_capture_b1_c1_p2_write) arch_r4478 <= blk7000001_write_1_1_4478_data;
    if (stream_capture_b1_c1_p2_write) arch_r4479 <= blk7000001_write_1_1_4479_data;
    if (arch_r4527_c0_we) arch_r4527 <= direct_out_b7000001_c0_s601_use_e0_exclude_c0_s601;
    if (stream_capture_b1_c1_p9_write) arch_r4842 <= blk7000001_write_1_1_4842_data;
    if (stream_capture_b1_c1_p2_write) arch_r4891 <= blk7000001_write_1_1_4891_data;
    if (stream_capture_b1_c2_p8_write) arch_r5165 <= blk7000001_write_1_2_5165_data;
    if (arch_r5410_c0_we) arch_r5410 <= direct_out_b7000001_c0_s606_use_e0_exclude_c0_s606;
    if (arch_r5442_c0_we) arch_r5442 <= direct_out_b7000001_c0_s555_use_e0_exclude_c0_s555;
    if (stream_capture_b1_c1_p0_write) arch_r5530 <= blk7000001_write_1_1_5530_data;
end

always @(posedge clk) begin
    if (capture_b1_c0_s7_enable_source_issue) lreg_b7000001_c0_s7_7 <= direct_out_b7000001_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b1_c0_s21_enable_source_issue) lreg_b7000001_c0_s21_21 <= direct_out_b7000001_c0_s21_use_e0_exclude_c0_s21;
    if (capture_b1_c0_s22_enable_source_issue) lreg_b7000001_c0_s22_22 <= direct_out_b7000001_c0_s22_use_e0_exclude_c0_s22;
    if (capture_b1_c0_s25_enable_source_issue) lreg_b7000001_c0_s25_25 <= direct_out_b7000001_c0_s25_use_e0_exclude_c0_s25;
    if (capture_b1_c0_s35_enable_source_issue) lreg_b7000001_c0_s35_35 <= direct_out_b7000001_c0_s35_use_e0_exclude_c0_s35;
    if (capture_b1_c0_s36_enable_source_issue) lreg_b7000001_c0_s36_36 <= direct_out_b7000001_c0_s36_use_e0_exclude_c0_s36;
    if (capture_b1_c0_s44_enable_source_issue) lreg_b7000001_c0_s44_44 <= direct_out_b7000001_c0_s44_use_e0_exclude_c0_s44;
    if (capture_b1_c0_s46_enable_source_issue) lreg_b7000001_c0_s46_46 <= direct_out_b7000001_c0_s46_use_e0_exclude_c0_s46;
    if (capture_b1_c0_s48_enable_source_issue) lreg_b7000001_c0_s48_48 <= direct_out_b7000001_c0_s48_use_e0_exclude_c0_s48;
    if (capture_b1_c0_s52_enable_source_issue) lreg_b7000001_c0_s52_52 <= direct_out_b7000001_c0_s52_use_e0_exclude_c0_s52;
    if (capture_b1_c0_s53_enable_source_issue) lreg_b7000001_c0_s53_53 <= direct_out_b7000001_c0_s53_use_e0_exclude_c0_s53;
    if (capture_b1_c0_s62_enable_source_issue) lreg_b7000001_c0_s62_62 <= direct_out_b7000001_c0_s62_use_e0_exclude_c0_s62;
    if (capture_b1_c0_s175_enable_source_physical1_valid) lreg_b7000001_c0_s175_175 <= lreg_b7000001_c0_s175_175_wd;
    if (capture_b1_c0_s176_enable_source_issue) lreg_b7000001_c0_s176_176 <= direct_out_b7000001_c0_s176_use_e0_exclude_c0_s176;
    if (capture_b1_c0_s186_enable_source_issue) lreg_b7000001_c0_s186_186 <= direct_out_b7000001_c0_s186_use_e0_exclude_c0_s186;
    if (capture_b1_c0_s188_enable_source_issue) lreg_b7000001_c0_s188_188 <= direct_out_b7000001_c0_s188_use_e0_exclude_c0_s188;
    if (capture_b1_c0_s216_enable_source_issue) lreg_b7000001_c0_s216_216 <= direct_out_b7000001_c0_s216_use_e0_exclude_c0_s216;
    if (capture_b1_c0_s220_enable_source_issue) lreg_b7000001_c0_s220_220 <= in_param_1;
    if (capture_b1_c0_s225_enable_source_issue) lreg_b7000001_c0_s225_225 <= direct_out_b7000001_c0_s225_use_e0_exclude_c0_s225;
    if (capture_b1_c0_s236_enable_source_issue) lreg_b7000001_c0_s236_236 <= direct_out_b7000001_c0_s236_use_e0_exclude_c0_s236;
    if (capture_b1_c0_s241_enable_source_issue) lreg_b7000001_c0_s241_241 <= direct_out_b7000001_c0_s241_use_e0_exclude_c0_s241;
    if (capture_b1_c0_s258_enable_source_issue) lreg_b7000001_c0_s258_258 <= direct_out_b7000001_c0_s258_use_e0_exclude_c0_s258;
    if (capture_b1_c0_s260_enable_source_issue) lreg_b7000001_c0_s260_260 <= direct_out_b7000001_c0_s260_use_e0_exclude_c0_s260;
    if (capture_b1_c0_s272_enable_source_issue) lreg_b7000001_c0_s272_272 <= direct_out_b7000001_c0_s272_use_e0_exclude_c0_s272;
    if (capture_b1_c0_s274_enable_source_issue) lreg_b7000001_c0_s274_274 <= direct_out_b7000001_c0_s274_use_e0_exclude_c0_s274;
    if (capture_b1_c0_s279_enable_source_issue) lreg_b7000001_c0_s279_279 <= direct_out_b7000001_c0_s279_use_e0_exclude_c0_s279;
    if (capture_b1_c0_s281_enable_source_issue) lreg_b7000001_c0_s281_281 <= lreg_b7000001_c0_s281_281_wd;
    if (capture_b1_c0_s288_enable_source_issue) lreg_b7000001_c0_s288_288 <= direct_out_b7000001_c0_s288_use_e0_exclude_c0_s288;
    if (capture_b1_c0_s299_enable_source_issue) lreg_b7000001_c0_s299_299 <= direct_out_b7000001_c0_s299_use_e0_exclude_c0_s299;
    if (capture_b1_c0_s305_enable_source_issue) lreg_b7000001_c0_s305_305 <= direct_out_b7000001_c0_s305_use_e0_exclude_c0_s305;
    if (capture_b1_c0_s306_enable_source_issue) lreg_b7000001_c0_s306_306 <= direct_out_b7000001_c0_s306_use_e0_exclude_c0_s306;
    if (capture_b1_c0_s307_enable_source_issue) lreg_b7000001_c0_s307_307 <= direct_out_b7000001_c0_s307_use_e0_exclude_c0_s307;
    if (capture_b1_c0_s308_enable_source_issue) lreg_b7000001_c0_s308_308 <= direct_out_b7000001_c0_s308_use_e0_exclude_c0_s308;
    if (capture_b1_c0_s309_enable_source_issue) lreg_b7000001_c0_s309_309 <= direct_out_b7000001_c0_s309_use_e0_exclude_c0_s309;
    if (capture_b1_c0_s310_enable_source_issue) lreg_b7000001_c0_s310_310 <= direct_out_b7000001_c0_s310_use_e0_exclude_c0_s310;
    if (capture_b1_c0_s311_enable_source_issue) lreg_b7000001_c0_s311_311 <= direct_out_b7000001_c0_s311_use_e0_exclude_c0_s311;
    if (capture_b1_c0_s313_enable_source_issue) lreg_b7000001_c0_s313_313 <= lreg_b7000001_c0_s313_313_wd;
    if (capture_b1_c0_s314_enable_source_issue) lreg_b7000001_c0_s314_314 <= direct_out_b7000001_c0_s314_use_e0_exclude_c0_s314;
    if (capture_b1_c0_s317_enable_source_issue) lreg_b7000001_c0_s317_317 <= direct_out_b7000001_c0_s317_use_e0_exclude_c0_s317;
    if (capture_b1_c0_s318_enable_source_issue) lreg_b7000001_c0_s318_318 <= direct_out_b7000001_c0_s318_use_e0_exclude_c0_s318;
    if (capture_b1_c0_s320_enable_source_issue) lreg_b7000001_c0_s320_320 <= direct_out_b7000001_c0_s320_use_e0_exclude_c0_s320;
    if (capture_b1_c0_s321_enable_source_issue) lreg_b7000001_c0_s321_321 <= direct_out_b7000001_c0_s321_use_e0_exclude_c0_s321;
    if (capture_b1_c0_s336_enable_source_issue) lreg_b7000001_c0_s336_336 <= direct_out_b7000001_c0_s336_use_e0_exclude_c0_s336;
    if (capture_b1_c0_s381_enable_source_issue) lreg_b7000001_c0_s381_381 <= direct_out_b7000001_c0_s381_use_e0_exclude_c0_s381;
    if (capture_b1_c0_s394_enable_source_issue) lreg_b7000001_c0_s394_394 <= direct_out_b7000001_c0_s394_use_e0_exclude_c0_s394;
    if (capture_b1_c0_s395_enable_source_issue) lreg_b7000001_c0_s395_395 <= direct_out_b7000001_c0_s395_use_e0_exclude_c0_s395;
    if (capture_b1_c0_s406_enable_source_issue) lreg_b7000001_c0_s406_406 <= direct_out_b7000001_c0_s406_use_e0_exclude_c0_s406;
    if (capture_b1_c0_s408_enable_source_issue) lreg_b7000001_c0_s408_408 <= direct_out_b7000001_c0_s408_use_e0_exclude_c0_s408;
    if (capture_b1_c0_s410_enable_source_issue) lreg_b7000001_c0_s410_410 <= direct_out_b7000001_c0_s410_use_e0_exclude_c0_s410;
    if (capture_b1_c0_s413_enable_source_issue) lreg_b7000001_c0_s413_413 <= direct_out_b7000001_c0_s413_use_e0_exclude_c0_s413;
    if (capture_b1_c0_s417_enable_source_issue) lreg_b7000001_c0_s417_417 <= direct_out_b7000001_c0_s417_use_e0_exclude_c0_s417;
    if (capture_b1_c0_s420_enable_source_issue) lreg_b7000001_c0_s420_420 <= direct_out_b7000001_c0_s420_use_e0_exclude_c0_s420;
    if (capture_b1_c0_s425_enable_source_issue) lreg_b7000001_c0_s425_425 <= direct_out_b7000001_c0_s425_use_e0_exclude_c0_s425;
    if (capture_b1_c0_s426_enable_source_issue) lreg_b7000001_c0_s426_426 <= direct_out_b7000001_c0_s426_use_e0_exclude_c0_s426;
    if (capture_b1_c0_s428_enable_source_issue) lreg_b7000001_c0_s428_428 <= direct_out_b7000001_c0_s428_use_e0_exclude_c0_s428;
    if (capture_b1_c0_s438_enable_source_issue) lreg_b7000001_c0_s438_438 <= direct_out_b7000001_c0_s438_use_e0_exclude_c0_s438;
    if (capture_b1_c0_s442_enable_source_issue) lreg_b7000001_c0_s442_442 <= direct_out_b7000001_c0_s442_use_e0_exclude_c0_s442;
    if (capture_b1_c0_s460_enable_source_issue) lreg_b7000001_c0_s460_460 <= direct_out_b7000001_c0_s460_use_e0_exclude_c0_s460;
    if (capture_b1_c0_s462_enable_source_issue) lreg_b7000001_c0_s462_462 <= direct_out_b7000001_c0_s462_use_e0_exclude_c0_s462;
    if (capture_b1_c0_s466_enable_source_issue) lreg_b7000001_c0_s466_466 <= direct_out_b7000001_c0_s466_use_e0_exclude_c0_s466;
    if (capture_b1_c0_s491_enable_source_issue) lreg_b7000001_c0_s491_491 <= direct_out_b7000001_c0_s491_use_e0_exclude_c0_s491;
    if (capture_b1_c0_s495_enable_source_issue) lreg_b7000001_c0_s495_495 <= direct_out_b7000001_c0_s495_use_e0_exclude_c0_s495;
    if (capture_b1_c0_s511_enable_source_issue) lreg_b7000001_c0_s511_511 <= direct_out_b7000001_c0_s511_use_e0_exclude_c0_s511;
    if (capture_b1_c0_s513_enable_source_issue) lreg_b7000001_c0_s513_513 <= direct_out_b7000001_c0_s512_use_e0_exclude_c0_s512;
    if (capture_b1_c0_s516_enable_source_issue) lreg_b7000001_c0_s516_516 <= lreg_b7000001_c0_s516_516_wd;
    if (capture_b1_c0_s519_enable_source_issue) lreg_b7000001_c0_s519_519 <= direct_out_b7000001_c0_s519_use_e0_exclude_c0_s519;
    if (capture_b1_c0_s525_enable_source_issue) lreg_b7000001_c0_s525_525 <= direct_out_b7000001_c0_s525_use_e0_exclude_c0_s525;
    if (capture_b1_c0_s543_enable_source_issue) lreg_b7000001_c0_s543_543 <= direct_out_b7000001_c0_s543_use_e0_exclude_c0_s543;
    if (capture_b1_c0_s550_enable_source_issue) lreg_b7000001_c0_s550_550 <= direct_out_b7000001_c0_s550_use_e0_exclude_c0_s550;
    if (capture_b1_c0_s552_enable_source_issue) lreg_b7000001_c0_s552_552 <= direct_out_b7000001_c0_s552_use_e0_exclude_c0_s552;
    if (capture_b1_c0_s553_enable_source_issue) lreg_b7000001_c0_s553_553 <= direct_out_b7000001_c0_s553_use_e0_exclude_c0_s553;
    if (capture_b1_c0_s557_enable_source_issue) lreg_b7000001_c0_s557_557 <= direct_out_b7000001_c0_s557_use_e0_exclude_c0_s557;
    if (capture_b1_c0_s560_enable_source_issue) lreg_b7000001_c0_s560_560 <= direct_out_b7000001_c0_s560_use_e0_exclude_c0_s560;
    if (capture_b1_c0_s561_enable_source_issue) lreg_b7000001_c0_s561_561 <= direct_out_b7000001_c0_s561_use_e0_exclude_c0_s561;
    if (capture_b1_c0_s562_enable_source_issue) lreg_b7000001_c0_s562_562 <= direct_out_b7000001_c0_s562_use_e0_exclude_c0_s562;
    if (capture_b1_c0_s564_enable_source_issue) lreg_b7000001_c0_s564_564 <= direct_out_b7000001_c0_s564_use_e0_exclude_c0_s564;
    if (capture_b1_c0_s573_enable_source_issue) lreg_b7000001_c0_s573_573 <= direct_out_b7000001_c0_s573_use_e0_exclude_c0_s573;
    if (capture_b1_c0_s582_enable_source_issue) lreg_b7000001_c0_s582_582 <= direct_out_b7000001_c0_s582_use_e0_exclude_c0_s582;
    if (capture_b1_c0_s590_enable_source_issue) lreg_b7000001_c0_s590_590 <= direct_out_b7000001_c0_s590_use_e0_exclude_c0_s590;
    if (capture_b1_c0_s591_enable_source_issue) lreg_b7000001_c0_s591_591 <= direct_out_b7000001_c0_s591_use_e0_exclude_c0_s591;
    if (capture_b1_c0_s598_enable_source_issue) lreg_b7000001_c0_s598_598 <= direct_out_b7000001_c0_s598_use_e0_exclude_c0_s598;
    if (capture_b1_c0_s605_enable_source_issue) lreg_b7000001_c0_s605_605 <= direct_out_b7000001_c0_s605_use_e0_exclude_c0_s605;
    if (capture_b1_c0_s608_enable_source_issue) lreg_b7000001_c0_s608_608 <= direct_out_b7000001_c0_s608_use_e0_exclude_c0_s608;
    if (capture_b1_c0_s609_enable_source_issue) lreg_b7000001_c0_s609_609 <= direct_out_b7000001_c0_s609_use_e0_exclude_c0_s609;
    if (capture_b1_c0_s610_enable_source_issue) lreg_b7000001_c0_s610_610 <= direct_out_b7000001_c0_s610_use_e0_exclude_c0_s610;
    if (capture_b1_c0_s611_enable_source_issue) lreg_b7000001_c0_s611_611 <= direct_out_b7000001_c0_s611_use_e0_exclude_c0_s611;
    if (capture_b1_c0_s615_enable_source_issue) lreg_b7000001_c0_s615_615 <= direct_out_b7000001_c0_s615_use_e0_exclude_c0_s615;
    if (capture_b1_c0_s616_enable_source_issue) lreg_b7000001_c0_s616_616 <= direct_out_b7000001_c0_s616_use_e0_exclude_c0_s616;
    if (capture_b1_c0_s617_enable_source_issue) lreg_b7000001_c0_s617_617 <= direct_out_b7000001_c0_s617_use_e0_exclude_c0_s617;
    if (capture_b1_c0_s618_enable_source_issue) lreg_b7000001_c0_s618_618 <= direct_out_b7000001_c0_s618_use_e0_exclude_c0_s618;
    if (capture_b1_c0_s619_enable_source_issue) lreg_b7000001_c0_s619_619 <= direct_out_b7000001_c0_s619_use_e0_exclude_c0_s619;
    if (capture_b1_c0_s620_enable_source_issue) lreg_b7000001_c0_s620_620 <= direct_out_b7000001_c0_s620_use_e0_exclude_c0_s620;
    if (capture_b1_c0_s621_enable_source_issue) lreg_b7000001_c0_s621_621 <= direct_out_b7000001_c0_s621_use_e0_exclude_c0_s621;
    if (capture_b1_c0_s622_enable_source_issue) lreg_b7000001_c0_s622_622 <= direct_out_b7000001_c0_s622_use_e0_exclude_c0_s622;
    if (capture_b1_c0_s623_enable_source_issue) lreg_b7000001_c0_s623_623 <= direct_out_b7000001_c0_s623_use_e0_exclude_c0_s623;
    if (capture_b1_c0_s628_enable_source_issue) lreg_b7000001_c0_s628_628 <= direct_out_b7000001_c0_s628_use_e0_exclude_c0_s628;
    if (capture_b1_c0_s631_enable_source_issue) lreg_b7000001_c0_s631_631 <= direct_out_b7000001_c0_s631_use_e0_exclude_c0_s631;
    if (capture_b1_c0_s632_enable_source_issue) lreg_b7000001_c0_s632_632 <= direct_out_b7000001_c0_s632_use_e0_exclude_c0_s632;
    if (capture_b1_c0_s633_enable_source_issue) lreg_b7000001_c0_s633_633 <= direct_out_b7000001_c0_s633_use_e0_exclude_c0_s633;
    if (capture_b1_c0_s634_enable_source_issue) lreg_b7000001_c0_s634_634 <= direct_out_b7000001_c0_s634_use_e0_exclude_c0_s634;
    if (capture_b1_c0_s637_enable_source_issue) lreg_b7000001_c0_s637_637 <= direct_out_b7000001_c0_s637_use_e0_exclude_c0_s637;
    if (capture_b1_c0_s638_enable_source_issue) lreg_b7000001_c0_s638_638 <= direct_out_b7000001_c0_s638_use_e0_exclude_c0_s638;
    if (capture_b1_c0_s639_enable_source_issue) lreg_b7000001_c0_s639_639 <= direct_out_b7000001_c0_s639_use_e0_exclude_c0_s639;
    if (capture_b1_c0_s640_enable_source_issue) lreg_b7000001_c0_s640_640 <= direct_out_b7000001_c0_s640_use_e0_exclude_c0_s640;
    if (capture_b1_c0_s641_enable_source_issue) lreg_b7000001_c0_s641_641 <= direct_out_b7000001_c0_s641_use_e0_exclude_c0_s641;
    if (capture_b1_c0_s650_enable_source_issue) lreg_b7000001_c0_s650_650 <= direct_out_b7000001_c0_s650_use_e0_exclude_c0_s650;
    if (capture_b1_c0_s651_enable_source_issue) lreg_b7000001_c0_s651_651 <= direct_out_b7000001_c0_s651_use_e0_exclude_c0_s651;
    if (capture_b1_c0_s652_enable_source_issue) lreg_b7000001_c0_s652_652 <= direct_out_b7000001_c0_s652_use_e0_exclude_c0_s652;
    if (capture_b1_c0_s653_enable_source_issue) lreg_b7000001_c0_s653_653 <= direct_out_b7000001_c0_s653_use_e0_exclude_c0_s653;
    if (capture_b1_c0_s655_enable_source_issue) lreg_b7000001_c0_s655_655 <= direct_out_b7000001_c0_s655_use_e0_exclude_c0_s655;
    if (capture_b1_c0_s656_enable_source_issue) lreg_b7000001_c0_s656_656 <= direct_out_b7000001_c0_s656_use_e0_exclude_c0_s656;
    if (capture_b1_c0_s657_enable_source_issue) lreg_b7000001_c0_s657_657 <= direct_out_b7000001_c0_s657_use_e0_exclude_c0_s657;
    if (capture_b1_c0_s658_enable_source_issue) lreg_b7000001_c0_s658_658 <= direct_out_b7000001_c0_s658_use_e0_exclude_c0_s658;
    if (capture_b1_c0_s662_enable_source_issue) lreg_b7000001_c0_s662_662 <= direct_out_b7000001_c0_s662_use_e0_exclude_c0_s662;
    if (capture_b1_c0_s665_enable_source_issue) lreg_b7000001_c0_s665_665 <= direct_out_b7000001_c0_s665_use_e0_exclude_c0_s665;
    if (capture_b1_c0_s666_enable_source_issue) lreg_b7000001_c0_s666_666 <= direct_out_b7000001_c0_s666_use_e0_exclude_c0_s666;
    if (capture_b1_c0_s670_enable_source_issue) lreg_b7000001_c0_s670_670 <= direct_out_b7000001_c0_s670_use_e0_exclude_c0_s670;
    if (capture_b1_c0_s671_enable_source_issue) lreg_b7000001_c0_s671_671 <= direct_out_b7000001_c0_s671_use_e0_exclude_c0_s671;
    if (capture_b1_c0_s672_enable_source_issue) lreg_b7000001_c0_s672_672 <= direct_out_b7000001_c0_s672_use_e0_exclude_c0_s672;
    if (capture_b1_c0_s677_enable_source_issue) lreg_b7000001_c0_s677_677 <= direct_out_b7000001_c0_s677_use_e0_exclude_c0_s677;
    if (capture_b1_c0_s678_enable_source_issue) lreg_b7000001_c0_s678_678 <= lreg_b7000001_c0_s678_678_wd;
    if (capture_b1_c0_s728_enable_source_issue) lreg_b7000001_c0_s728_728 <= direct_out_b7000001_c0_s728_use_e0_exclude_c0_s728;
    if (capture_b1_c0_s729_enable_source_issue) lreg_b7000001_c0_s729_729 <= direct_out_b7000001_c0_s729_use_e0_exclude_c0_s729;
    if (capture_b1_c0_s730_enable_source_issue) lreg_b7000001_c0_s730_730 <= direct_out_b7000001_c0_s730_use_e0_exclude_c0_s730;
    if (capture_b1_c0_s731_enable_source_issue) lreg_b7000001_c0_s731_731 <= direct_out_b7000001_c0_s731_use_e0_exclude_c0_s731;
    if (capture_b1_c1_s11_enable_source_issue) lreg_b7000001_c1_s11_11 <= direct_out_b7000001_c1_s11_use_e1_exclude_c1_s11;
    if (capture_b1_c1_s12_enable_source_issue) lreg_b7000001_c1_s12_12 <= direct_out_b7000001_c1_s12_use_e1_exclude_c1_s12;
    if (capture_b1_c1_s13_enable_source_physical1_valid) lreg_b7000001_c1_s13_13 <= lreg_b7000001_c1_s13_13_wd;
    if (capture_b1_c1_s14_enable_source_issue) lreg_b7000001_c1_s14_14 <= direct_out_b7000001_c1_s14_use_e1_exclude_c1_s14;
    if (capture_b1_c1_s18_enable_source_issue) lreg_b7000001_c1_s18_18 <= direct_out_b7000001_c1_s18_use_e1_exclude_c1_s18;
    if (capture_b1_c1_s21_enable_source_issue) lreg_b7000001_c1_s21_21 <= direct_out_b7000001_c1_s21_use_e1_exclude_c1_s21;
    if (capture_b1_c1_s22_enable_source_issue) lreg_b7000001_c1_s22_22 <= lreg_b7000001_c1_s22_22_wd;
    if (capture_b1_c1_s24_enable_source_issue) lreg_b7000001_c1_s24_24 <= direct_out_b7000001_c1_s24_use_e1_exclude_c1_s24;
    if (capture_b1_c1_s25_enable_source_issue) lreg_b7000001_c1_s25_25 <= direct_out_b7000001_c1_s25_use_e1_exclude_c1_s25;
    if (capture_b1_c1_s28_enable_source_issue) lreg_b7000001_c1_s28_28 <= direct_out_b7000001_c1_s28_use_e1_exclude_c1_s28;
    if (capture_b1_c1_s30_enable_source_issue) lreg_b7000001_c1_s30_30 <= direct_out_b7000001_c1_s30_use_e1_exclude_c1_s30;
    if (capture_b1_c1_s33_enable_source_issue) lreg_b7000001_c1_s33_33 <= direct_out_b7000001_c1_s33_use_e1_exclude_c1_s33;
    if (capture_b1_c1_s35_enable_source_issue) lreg_b7000001_c1_s35_35 <= direct_out_b7000001_c1_s35_use_e1_exclude_c1_s35;
    if (capture_b1_c1_s36_enable_source_issue) lreg_b7000001_c1_s36_36 <= direct_out_b7000001_c1_s36_use_e1_exclude_c1_s36;
    if (capture_b1_c1_s37_enable_source_issue) lreg_b7000001_c1_s37_37 <= direct_out_b7000001_c1_s37_use_e1_exclude_c1_s37;
    if (capture_b1_c1_s38_enable_source_issue) lreg_b7000001_c1_s38_38 <= direct_out_b7000001_c1_s38_use_e1_exclude_c1_s38;
    if (capture_b1_c1_s39_enable_source_issue) lreg_b7000001_c1_s39_39 <= direct_out_b7000001_c1_s39_use_e1_exclude_c1_s39;
    if (capture_b1_c1_s40_enable_source_issue) lreg_b7000001_c1_s40_40 <= direct_out_b7000001_c1_s40_use_e1_exclude_c1_s40;
    if (capture_b1_c1_s41_enable_source_issue) lreg_b7000001_c1_s41_41 <= direct_out_b7000001_c1_s41_use_e1_exclude_c1_s41;
    if (capture_b1_c1_s42_enable_source_issue) lreg_b7000001_c1_s42_42 <= direct_out_b7000001_c1_s42_use_e1_exclude_c1_s42;
    if (capture_b1_c1_s43_enable_source_issue) lreg_b7000001_c1_s43_43 <= direct_out_b7000001_c1_s43_use_e1_exclude_c1_s43;
    if (capture_b1_c1_s44_enable_source_issue) lreg_b7000001_c1_s44_44 <= direct_out_b7000001_c1_s44_use_e1_exclude_c1_s44;
    if (capture_b1_c1_s64_enable_source_issue) lreg_b7000001_c1_s64_64 <= direct_out_b7000001_c1_s64_use_e1_exclude_c1_s64;
    if (capture_b1_c1_s65_enable_source_issue) lreg_b7000001_c1_s65_65 <= direct_out_b7000001_c1_s65_use_e1_exclude_c1_s65;
    if (capture_b1_c1_s68_enable_source_issue) lreg_b7000001_c1_s68_68 <= direct_out_b7000001_c1_s68_use_e1_exclude_c1_s68;
    if (capture_b1_c2_s0_enable_source_issue) lreg_b7000001_c2_s0_0 <= direct_out_b7000001_c2_s0_use_e2_exclude_c2_s0;
    if (capture_b1_c2_s2_enable_source_physical1_valid) lreg_b7000001_c2_s2_2 <= lreg_b7000001_c2_s2_2_wd;
    if (capture_b1_c2_s8_enable_source_issue) lreg_b7000001_c2_s8_8 <= direct_out_b7000001_c2_s8_use_e2_exclude_c2_s8;
    if (capture_b1_c2_s14_enable_source_issue) lreg_b7000001_c2_s14_14 <= direct_out_b7000001_c2_s14_use_e2_exclude_c2_s14;
    if (capture_b1_c2_s28_enable_source_issue) lreg_b7000001_c2_s28_28 <= direct_out_b7000001_c2_s28_use_e2_exclude_c2_s28;
    if (capture_b1_c2_s31_enable_source_issue) lreg_b7000001_c2_s31_31 <= direct_out_b7000001_c2_s31_use_e2_exclude_c2_s31;
    if (capture_b1_c2_s38_enable_source_issue) lreg_b7000001_c2_s38_38 <= direct_out_b7000001_c2_s38_use_e2_exclude_c2_s38;
    if (capture_b1_c2_s39_enable_source_issue) lreg_b7000001_c2_s39_39 <= direct_out_b7000001_c2_s39_use_e2_exclude_c2_s39;
    if (capture_b1_c2_s46_enable_source_issue) lreg_b7000001_c2_s46_46 <= direct_out_b7000001_c2_s46_use_e2_exclude_c2_s46;
    if (capture_b1_c2_s56_enable_source_issue) lreg_b7000001_c2_s56_56 <= direct_out_b7000001_c2_s56_use_e2_exclude_c2_s56;
    if (capture_b1_c2_s62_enable_source_issue) lreg_b7000001_c2_s62_62 <= direct_out_b7000001_c2_s62_use_e2_exclude_c2_s62;
    if (capture_b1_c2_s74_enable_source_issue) lreg_b7000001_c2_s74_74 <= direct_out_b7000001_c2_s74_use_e2_exclude_c2_s74;
    if (capture_b1_c2_s80_enable_source_issue) lreg_b7000001_c2_s80_80 <= direct_out_b7000001_c2_s80_use_e2_exclude_c2_s80;
    if (capture_b1_c2_s81_enable_source_issue) lreg_b7000001_c2_s81_81 <= direct_out_b7000001_c2_s81_use_e2_exclude_c2_s81;
    if (capture_b1_c2_s83_enable_source_issue) lreg_b7000001_c2_s83_83 <= direct_out_b7000001_c2_s83_use_e2_exclude_c2_s83;
    if (capture_b1_c2_s85_enable_source_issue) lreg_b7000001_c2_s85_85 <= direct_out_b7000001_c2_s85_use_e2_exclude_c2_s85;
    if (capture_b1_c2_s93_enable_source_issue) lreg_b7000001_c2_s93_93 <= direct_out_b7000001_c2_s93_use_e2_exclude_c2_s93;
    if (capture_b1_c2_s94_enable_source_issue) lreg_b7000001_c2_s94_94 <= direct_out_b7000001_c2_s94_use_e2_exclude_c2_s94;
    if (capture_b1_c2_s99_enable_source_issue) lreg_b7000001_c2_s99_99 <= direct_out_b7000001_c2_s99_use_e2_exclude_c2_s99;
    if (capture_b1_c2_s100_enable_source_issue) lreg_b7000001_c2_s100_100 <= direct_out_b7000001_c2_s100_use_e2_exclude_c2_s100;
    if (capture_b1_c2_s106_enable_source_issue) lreg_b7000001_c2_s106_106 <= direct_out_b7000001_c2_s106_use_e2_exclude_c2_s106;
    if (capture_b1_c2_s108_enable_source_issue) lreg_b7000001_c2_s108_108 <= direct_out_b7000001_c2_s108_use_e2_exclude_c2_s108;
    if (capture_b1_c2_s109_enable_source_issue) lreg_b7000001_c2_s109_109 <= direct_out_b7000001_c2_s109_use_e2_exclude_c2_s109;
    if (capture_b1_c2_s111_enable_source_issue) lreg_b7000001_c2_s111_111 <= direct_out_b7000001_c2_s111_use_e2_exclude_c2_s111;
    if (capture_b1_c2_s112_enable_source_issue) lreg_b7000001_c2_s112_112 <= direct_out_b7000001_c2_s112_use_e2_exclude_c2_s112;
    if (capture_b1_c2_s113_enable_source_issue) lreg_b7000001_c2_s113_113 <= direct_out_b7000001_c2_s113_use_e2_exclude_c2_s113;
    if (capture_b1_c2_s114_enable_source_issue) lreg_b7000001_c2_s114_114 <= direct_out_b7000001_c2_s114_use_e2_exclude_c2_s114;
    if (capture_b1_c2_s115_enable_source_issue) lreg_b7000001_c2_s115_115 <= direct_out_b7000001_c2_s115_use_e2_exclude_c2_s115;
    if (capture_b1_c2_s117_enable_source_issue) lreg_b7000001_c2_s117_117 <= direct_out_b7000001_c2_s117_use_e2_exclude_c2_s117;
    if (capture_b1_c2_s120_enable_source_issue) lreg_b7000001_c2_s120_120 <= direct_out_b7000001_c2_s120_use_e2_exclude_c2_s120;
    if (capture_b1_c3_s9_enable_source_issue) lreg_b7000001_c3_s9_9 <= direct_out_b7000001_c3_s9_use_e3_exclude_c3_s9;
    if (capture_b1_c3_s22_enable_source_issue) lreg_b7000001_c3_s22_22 <= direct_out_b7000001_c3_s22_use_e3_exclude_c3_s22;
    if (capture_b1_c3_s29_enable_source_issue) lreg_b7000001_c3_s29_29 <= direct_out_b7000001_c3_s29_use_e3_exclude_c3_s29;
    if (capture_b1_c3_s36_enable_source_issue) lreg_b7000001_c3_s36_36 <= direct_out_b7000001_c3_s36_use_e3_exclude_c3_s36;
    if (capture_b1_c3_s40_enable_source_issue) lreg_b7000001_c3_s40_40 <= direct_out_b7000001_c3_s40_use_e3_exclude_c3_s40;
    if (capture_b1_c3_s46_enable_source_issue) lreg_b7000001_c3_s46_46 <= direct_out_b7000001_c3_s46_use_e3_exclude_c3_s46;
    if (capture_b1_c3_s59_enable_source_issue) lreg_b7000001_c3_s59_59 <= direct_out_b7000001_c3_s59_use_e3_exclude_c3_s59;
    if (capture_b1_c3_s66_enable_source_issue) lreg_b7000001_c3_s66_66 <= direct_out_b7000001_c3_s65_use_e3_exclude_c3_s65;
    if (capture_b1_c3_s67_enable_source_issue) lreg_b7000001_c3_s67_67 <= direct_out_b7000001_c3_s67_use_e3_exclude_c3_s67;
    if (capture_b1_c3_s68_enable_source_issue) lreg_b7000001_c3_s68_68 <= direct_out_b7000001_c3_s68_use_e3_exclude_c3_s68;
    if (capture_b1_c3_s71_enable_source_issue) lreg_b7000001_c3_s71_71 <= direct_out_b7000001_c3_s71_use_e3_exclude_c3_s71;
    if (capture_b1_c3_s76_enable_source_issue) lreg_b7000001_c3_s76_76 <= direct_out_b7000001_c3_s76_use_e3_exclude_c3_s76;
    if (capture_b1_c3_s80_enable_source_issue) lreg_b7000001_c3_s80_80 <= direct_out_b7000001_c3_s80_use_e3_exclude_c3_s80;
    if (capture_b1_c3_s89_enable_source_issue) lreg_b7000001_c3_s89_89 <= direct_out_b7000001_c3_s89_use_e3_exclude_c3_s89;
    if (capture_b1_c3_s96_enable_source_issue) lreg_b7000001_c3_s96_96 <= direct_out_b7000001_c3_s96_use_e3_exclude_c3_s96;
    if (capture_b1_c3_s111_enable_source_issue) lreg_b7000001_c3_s111_111 <= direct_out_b7000001_c3_s111_use_e3_exclude_c3_s111;
    if (capture_b1_c3_s121_enable_source_issue) lreg_b7000001_c3_s121_121 <= direct_out_b7000001_c3_s121_use_e3_exclude_c3_s121;
    if (capture_b1_c3_s125_enable_source_issue) lreg_b7000001_c3_s125_125 <= direct_out_b7000001_c3_s125_use_e3_exclude_c3_s125;
    if (capture_b1_c3_s129_enable_source_issue) lreg_b7000001_c3_s129_129 <= direct_out_b7000001_c3_s129_use_e3_exclude_c3_s129;
    if (capture_b1_c4_s6_enable_source_issue) lreg_b7000001_c4_s6_6 <= direct_out_b7000001_c4_s6_use_e4_exclude_c4_s6;
    if (capture_b1_c4_s15_enable_source_issue) lreg_b7000001_c4_s15_15 <= direct_out_b7000001_c4_s15_use_e4_exclude_c4_s15;
    if (capture_b1_c4_s16_enable_source_issue) lreg_b7000001_c4_s16_16 <= direct_out_b7000001_c4_s16_use_e4_exclude_c4_s16;
    if (capture_b1_c4_s18_enable_source_issue) lreg_b7000001_c4_s18_18 <= direct_out_b7000001_c4_s18_use_e4_exclude_c4_s18;
    if (capture_b1_c4_s20_enable_source_issue) lreg_b7000001_c4_s20_20 <= direct_out_b7000001_c4_s20_use_e4_exclude_c4_s20;
    if (capture_b1_c4_s24_enable_source_issue) lreg_b7000001_c4_s24_24 <= direct_out_b7000001_c4_s24_use_e4_exclude_c4_s24;
    if (capture_b1_c4_s29_enable_source_issue) lreg_b7000001_c4_s29_29 <= direct_out_b7000001_c4_s29_use_e4_exclude_c4_s29;
    if (capture_b1_c4_s30_enable_source_issue) lreg_b7000001_c4_s30_30 <= direct_out_b7000001_c4_s30_use_e4_exclude_c4_s30;
    if (capture_b1_c4_s73_enable_source_issue) lreg_b7000001_c4_s73_73 <= direct_out_b7000001_c4_s73_use_e4_exclude_c4_s73;
    if (capture_b1_c4_s79_enable_source_issue) lreg_b7000001_c4_s79_79 <= direct_out_b7000001_c4_s79_use_e4_exclude_c4_s79;
    if (capture_b1_c4_s93_enable_source_issue) lreg_b7000001_c4_s93_93 <= direct_out_b7000001_c4_s93_use_e4_exclude_c4_s93;
    if (capture_b1_c4_s94_enable_source_issue) lreg_b7000001_c4_s94_94 <= direct_out_b7000001_c4_s94_use_e4_exclude_c4_s94;
    if (capture_b1_c4_s95_enable_source_issue) lreg_b7000001_c4_s95_95 <= direct_out_b7000001_c4_s95_use_e4_exclude_c4_s95;
    if (capture_b1_c4_s118_enable_source_issue) lreg_b7000001_c4_s118_118 <= direct_out_b7000001_c4_s118_use_e4_exclude_c4_s118;
    if (capture_b1_c4_s123_enable_source_issue) lreg_b7000001_c4_s123_123 <= direct_out_b7000001_c4_s123_use_e4_exclude_c4_s123;
    if (capture_b1_c4_s130_enable_source_issue) lreg_b7000001_c4_s130_130 <= direct_out_b7000001_c4_s130_use_e4_exclude_c4_s130;
    if (capture_b1_c4_s131_enable_source_issue) lreg_b7000001_c4_s131_131 <= direct_out_b7000001_c4_s131_use_e4_exclude_c4_s131;
    if (capture_b1_c4_s173_enable_source_issue) lreg_b7000001_c4_s173_173 <= direct_out_b7000001_c4_s173_use_e4_exclude_c4_s173;
    if (capture_b1_c4_s174_enable_source_issue) lreg_b7000001_c4_s174_174 <= direct_out_b7000001_c4_s174_use_e4_exclude_c4_s174;
    if (capture_b1_c4_s175_enable_source_issue) lreg_b7000001_c4_s175_175 <= direct_out_b7000001_c4_s175_use_e4_exclude_c4_s175;
    if (capture_b1_c5_s26_enable_source_issue) lreg_b7000001_c5_s26_26 <= direct_out_b7000001_c5_s26_use_e5_exclude_c5_s26;
end

endmodule
