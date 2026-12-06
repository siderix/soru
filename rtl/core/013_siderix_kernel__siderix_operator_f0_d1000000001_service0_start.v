// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000001_service0_start (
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
    input [31:0] stream_pin_endpoint0_ingress0,
    output stream_pin_endpoint7_available,
    output stream_pin_endpoint7_handshake,
    output stream_pin_endpoint7_consume,
    output stream_pin_endpoint7_drained,
    output stream_pin_endpoint7_valid,
    output stream_pin_endpoint7_ready,
    input stream_pin_endpoint7_peer,
    output [7:0] stream_pin_endpoint7_field0,
    input [7:0] stream_pin_endpoint7_ingress0,
    output stream_pin_endpoint8_available,
    output stream_pin_endpoint8_handshake,
    output stream_pin_endpoint8_consume,
    output stream_pin_endpoint8_drained,
    output stream_pin_endpoint8_valid,
    output stream_pin_endpoint8_ready,
    input stream_pin_endpoint8_peer,
    output [7:0] stream_pin_endpoint8_field0,
    input [7:0] stream_pin_endpoint8_ingress0,
    output stream_pin_endpoint9_available,
    output stream_pin_endpoint9_handshake,
    output stream_pin_endpoint9_consume,
    output stream_pin_endpoint9_drained,
    output stream_pin_endpoint9_valid,
    output stream_pin_endpoint9_ready,
    input stream_pin_endpoint9_peer,
    output [31:0] stream_pin_endpoint9_field0,
    output [31:0] stream_pin_endpoint9_field1,
    output [31:0] stream_pin_endpoint9_field2,
    output [31:0] stream_pin_endpoint9_field3,
    output [31:0] stream_pin_endpoint9_field4,
    output [31:0] stream_pin_endpoint9_field5,
    output [31:0] stream_pin_endpoint9_field6,
    output [31:0] stream_pin_endpoint9_field7,
    input [31:0] stream_pin_endpoint9_ingress0,
    input [31:0] stream_pin_endpoint9_ingress1,
    input [31:0] stream_pin_endpoint9_ingress2,
    input [31:0] stream_pin_endpoint9_ingress3,
    input [31:0] stream_pin_endpoint9_ingress4,
    input [31:0] stream_pin_endpoint9_ingress5,
    input [31:0] stream_pin_endpoint9_ingress6,
    input [31:0] stream_pin_endpoint9_ingress7,
    output stream_pin_endpoint10_available,
    output stream_pin_endpoint10_handshake,
    output stream_pin_endpoint10_consume,
    output stream_pin_endpoint10_drained,
    output stream_pin_endpoint10_valid,
    output stream_pin_endpoint10_ready,
    input stream_pin_endpoint10_peer,
    output [31:0] stream_pin_endpoint10_field0,
    output [31:0] stream_pin_endpoint10_field1,
    output [31:0] stream_pin_endpoint10_field2,
    output [31:0] stream_pin_endpoint10_field3,
    output [31:0] stream_pin_endpoint10_field4,
    output [31:0] stream_pin_endpoint10_field5,
    output [31:0] stream_pin_endpoint10_field6,
    output [31:0] stream_pin_endpoint10_field7,
    input [31:0] stream_pin_endpoint10_ingress0,
    input [31:0] stream_pin_endpoint10_ingress1,
    input [31:0] stream_pin_endpoint10_ingress2,
    input [31:0] stream_pin_endpoint10_ingress3,
    input [31:0] stream_pin_endpoint10_ingress4,
    input [31:0] stream_pin_endpoint10_ingress5,
    input [31:0] stream_pin_endpoint10_ingress6,
    input [31:0] stream_pin_endpoint10_ingress7,
    output stream_pin_endpoint11_available,
    output stream_pin_endpoint11_handshake,
    output stream_pin_endpoint11_consume,
    output stream_pin_endpoint11_drained,
    output stream_pin_endpoint11_valid,
    output stream_pin_endpoint11_ready,
    input stream_pin_endpoint11_peer,
    output [31:0] stream_pin_endpoint11_field0,
    output [31:0] stream_pin_endpoint11_field1,
    output [31:0] stream_pin_endpoint11_field2,
    output [31:0] stream_pin_endpoint11_field3,
    output [31:0] stream_pin_endpoint11_field4,
    output [31:0] stream_pin_endpoint11_field5,
    output [31:0] stream_pin_endpoint11_field6,
    output [31:0] stream_pin_endpoint11_field7,
    input [31:0] stream_pin_endpoint11_ingress0,
    input [31:0] stream_pin_endpoint11_ingress1,
    input [31:0] stream_pin_endpoint11_ingress2,
    input [31:0] stream_pin_endpoint11_ingress3,
    input [31:0] stream_pin_endpoint11_ingress4,
    input [31:0] stream_pin_endpoint11_ingress5,
    input [31:0] stream_pin_endpoint11_ingress6,
    input [31:0] stream_pin_endpoint11_ingress7,
    output stream_pin_endpoint12_available,
    output stream_pin_endpoint12_handshake,
    output stream_pin_endpoint12_consume,
    output stream_pin_endpoint12_drained,
    output stream_pin_endpoint12_valid,
    output stream_pin_endpoint12_ready,
    input stream_pin_endpoint12_peer,
    output [31:0] stream_pin_endpoint12_field0,
    output [31:0] stream_pin_endpoint12_field1,
    output [31:0] stream_pin_endpoint12_field2,
    output [31:0] stream_pin_endpoint12_field3,
    output [31:0] stream_pin_endpoint12_field4,
    output [31:0] stream_pin_endpoint12_field5,
    output [31:0] stream_pin_endpoint12_field6,
    output [31:0] stream_pin_endpoint12_field7,
    input [31:0] stream_pin_endpoint12_ingress0,
    input [31:0] stream_pin_endpoint12_ingress1,
    input [31:0] stream_pin_endpoint12_ingress2,
    input [31:0] stream_pin_endpoint12_ingress3,
    input [31:0] stream_pin_endpoint12_ingress4,
    input [31:0] stream_pin_endpoint12_ingress5,
    input [31:0] stream_pin_endpoint12_ingress6,
    input [31:0] stream_pin_endpoint12_ingress7,
    output stream_pin_endpoint13_available,
    output stream_pin_endpoint13_handshake,
    output stream_pin_endpoint13_consume,
    output stream_pin_endpoint13_drained,
    output stream_pin_endpoint13_valid,
    output stream_pin_endpoint13_ready,
    input stream_pin_endpoint13_peer,
    output [7:0] stream_pin_endpoint13_field0,
    input [7:0] stream_pin_endpoint13_ingress0,
    output stream_pin_endpoint14_available,
    output stream_pin_endpoint14_handshake,
    output stream_pin_endpoint14_consume,
    output stream_pin_endpoint14_drained,
    output stream_pin_endpoint14_valid,
    output stream_pin_endpoint14_ready,
    input stream_pin_endpoint14_peer,
    output [7:0] stream_pin_endpoint14_field0,
    input [7:0] stream_pin_endpoint14_ingress0,
    output stream_pin_endpoint15_available,
    output stream_pin_endpoint15_handshake,
    output stream_pin_endpoint15_consume,
    output stream_pin_endpoint15_drained,
    output stream_pin_endpoint15_valid,
    output stream_pin_endpoint15_ready,
    input stream_pin_endpoint15_peer,
    output [7:0] stream_pin_endpoint15_field0,
    input [7:0] stream_pin_endpoint15_ingress0,
    output stream_pin_endpoint16_available,
    output stream_pin_endpoint16_handshake,
    output stream_pin_endpoint16_consume,
    output stream_pin_endpoint16_drained,
    output stream_pin_endpoint16_valid,
    output stream_pin_endpoint16_ready,
    input stream_pin_endpoint16_peer,
    output [7:0] stream_pin_endpoint16_field0,
    input [7:0] stream_pin_endpoint16_ingress0,
    output stream_pin_endpoint17_available,
    output stream_pin_endpoint17_handshake,
    output stream_pin_endpoint17_consume,
    output stream_pin_endpoint17_drained,
    output stream_pin_endpoint17_valid,
    output stream_pin_endpoint17_ready,
    input stream_pin_endpoint17_peer,
    output [7:0] stream_pin_endpoint17_field0,
    input [7:0] stream_pin_endpoint17_ingress0,
    output stream_pin_endpoint18_available,
    output stream_pin_endpoint18_handshake,
    output stream_pin_endpoint18_consume,
    output stream_pin_endpoint18_drained,
    output stream_pin_endpoint18_valid,
    output stream_pin_endpoint18_ready,
    input stream_pin_endpoint18_peer,
    output [31:0] stream_pin_endpoint18_field0,
    output [31:0] stream_pin_endpoint18_field1,
    output [31:0] stream_pin_endpoint18_field2,
    output [31:0] stream_pin_endpoint18_field3,
    output [31:0] stream_pin_endpoint18_field4,
    output [31:0] stream_pin_endpoint18_field5,
    output [31:0] stream_pin_endpoint18_field6,
    output [31:0] stream_pin_endpoint18_field7,
    input [31:0] stream_pin_endpoint18_ingress0,
    input [31:0] stream_pin_endpoint18_ingress1,
    input [31:0] stream_pin_endpoint18_ingress2,
    input [31:0] stream_pin_endpoint18_ingress3,
    input [31:0] stream_pin_endpoint18_ingress4,
    input [31:0] stream_pin_endpoint18_ingress5,
    input [31:0] stream_pin_endpoint18_ingress6,
    input [31:0] stream_pin_endpoint18_ingress7,
    output stream_pin_endpoint19_available,
    output stream_pin_endpoint19_handshake,
    output stream_pin_endpoint19_consume,
    output stream_pin_endpoint19_drained,
    output stream_pin_endpoint19_valid,
    output stream_pin_endpoint19_ready,
    input stream_pin_endpoint19_peer,
    output [31:0] stream_pin_endpoint19_field0,
    output [31:0] stream_pin_endpoint19_field1,
    output [31:0] stream_pin_endpoint19_field2,
    output [31:0] stream_pin_endpoint19_field3,
    output [31:0] stream_pin_endpoint19_field4,
    output [31:0] stream_pin_endpoint19_field5,
    output [31:0] stream_pin_endpoint19_field6,
    output [31:0] stream_pin_endpoint19_field7,
    input [31:0] stream_pin_endpoint19_ingress0,
    input [31:0] stream_pin_endpoint19_ingress1,
    input [31:0] stream_pin_endpoint19_ingress2,
    input [31:0] stream_pin_endpoint19_ingress3,
    input [31:0] stream_pin_endpoint19_ingress4,
    input [31:0] stream_pin_endpoint19_ingress5,
    input [31:0] stream_pin_endpoint19_ingress6,
    input [31:0] stream_pin_endpoint19_ingress7,
    output stream_pin_endpoint20_available,
    output stream_pin_endpoint20_handshake,
    output stream_pin_endpoint20_consume,
    output stream_pin_endpoint20_drained,
    output stream_pin_endpoint20_valid,
    output stream_pin_endpoint20_ready,
    input stream_pin_endpoint20_peer,
    output [31:0] stream_pin_endpoint20_field0,
    output [31:0] stream_pin_endpoint20_field1,
    output [31:0] stream_pin_endpoint20_field2,
    output [31:0] stream_pin_endpoint20_field3,
    output [31:0] stream_pin_endpoint20_field4,
    output [31:0] stream_pin_endpoint20_field5,
    output [31:0] stream_pin_endpoint20_field6,
    output [31:0] stream_pin_endpoint20_field7,
    input [31:0] stream_pin_endpoint20_ingress0,
    input [31:0] stream_pin_endpoint20_ingress1,
    input [31:0] stream_pin_endpoint20_ingress2,
    input [31:0] stream_pin_endpoint20_ingress3,
    input [31:0] stream_pin_endpoint20_ingress4,
    input [31:0] stream_pin_endpoint20_ingress5,
    input [31:0] stream_pin_endpoint20_ingress6,
    input [31:0] stream_pin_endpoint20_ingress7,
    output stream_pin_endpoint21_available,
    output stream_pin_endpoint21_handshake,
    output stream_pin_endpoint21_consume,
    output stream_pin_endpoint21_drained,
    output stream_pin_endpoint21_valid,
    output stream_pin_endpoint21_ready,
    input stream_pin_endpoint21_peer,
    output [31:0] stream_pin_endpoint21_field0,
    output [31:0] stream_pin_endpoint21_field1,
    output [31:0] stream_pin_endpoint21_field2,
    output [31:0] stream_pin_endpoint21_field3,
    output [31:0] stream_pin_endpoint21_field4,
    output [31:0] stream_pin_endpoint21_field5,
    output [31:0] stream_pin_endpoint21_field6,
    output [31:0] stream_pin_endpoint21_field7,
    input [31:0] stream_pin_endpoint21_ingress0,
    input [31:0] stream_pin_endpoint21_ingress1,
    input [31:0] stream_pin_endpoint21_ingress2,
    input [31:0] stream_pin_endpoint21_ingress3,
    input [31:0] stream_pin_endpoint21_ingress4,
    input [31:0] stream_pin_endpoint21_ingress5,
    input [31:0] stream_pin_endpoint21_ingress6,
    input [31:0] stream_pin_endpoint21_ingress7,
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
    output [31:0] stream_pin_endpoint1_field0,
    output stream_pin_endpoint1_field1,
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
    input stream_pin_endpoint2_offer_credit,
    output [31:0] stream_pin_endpoint2_field0,
    output [31:0] stream_pin_endpoint2_field1,
    output [31:0] stream_pin_endpoint2_field2,
    output [31:0] stream_pin_endpoint2_field3,
    output [31:0] stream_pin_endpoint2_field4,
    output [31:0] stream_pin_endpoint2_field5,
    output [31:0] stream_pin_endpoint2_field6,
    output [31:0] stream_pin_endpoint2_field7,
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
    output [31:0] stream_pin_endpoint6_field7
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
    string siderix_stream_grants;
    string siderix_stream_status;
    string siderix_stream_config;
    string siderix_stream_config0;
    string siderix_stream_config1;
    string siderix_stream_ul_config0;
    string siderix_stream_ul_config1;
    string siderix_stream_ul0_applied;
    string siderix_stream_ul1_applied;
    string siderix_stream_ul0_events;
    string siderix_stream_ul1_events;
    string siderix_stream_capture0_events;
    string siderix_stream_capture1_events;
    string siderix_stream_config_applied;
    string siderix_stream_grid0_applied;
    string siderix_stream_grid1_applied;
    string siderix_stream_rx_events;
    string siderix_stream_tx_events;
    string siderix_stream_grid0_events;
    string siderix_stream_grid1_events;
    string siderix_stream_radio0_events;
    string siderix_stream_radio1_events;
    `endif
    // M14 kernel interface contract:
//   param `grants` (in, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `grants`
//   param `status` (out, stream [32b, 1 field(s), 4B storage], axis, data=32b, TLAST) → stream `status`
//   param `config` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `config`
//   param `config0` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `config0`
//   param `config1` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `config1`
//   param `ul_config0` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `ul_config0`
//   param `ul_config1` (out, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `ul_config1`
//   param `ul0_applied` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `ul0_applied`
//   param `ul1_applied` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `ul1_applied`
//   param `ul0_events` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `ul0_events`
//   param `ul1_events` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `ul1_events`
//   param `capture0_events` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `capture0_events`
//   param `capture1_events` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `capture1_events`
//   param `config_applied` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `config_applied`
//   param `grid0_applied` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `grid0_applied`
//   param `grid1_applied` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `grid1_applied`
//   param `rx_events` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `rx_events`
//   param `tx_events` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `tx_events`
//   param `grid0_events` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `grid0_events`
//   param `grid1_events` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `grid1_events`
//   param `radio0_events` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `radio0_events`
//   param `radio1_events` (in, stream [256b, 8 field(s), 32B storage], axis, data=256b) → stream `radio1_events`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

(* DONT_TOUCH = "TRUE" *)
reg scope_reset_n_q = 1'd0;
reg bank28_reset_ready_q = 1'd0;
reg [9:0] bank28_reset_cycle_q = 10'd0;
reg blk7_admission_first_q = 1'd1;
reg blk7_token_first_s0 = 1'd0;
reg blk7_token_first_s1 = 1'd0;
reg blk7_token_first_s2 = 1'd0;
reg blk7_token_last_token_s0 = 1'd0;
reg blk7_token_last_token_s1 = 1'd0;
reg blk7_token_last_token_s2 = 1'd0;
reg blk7_r0_pending_q = 1'd1;
reg blk8_admission_first_q = 1'd1;
reg blk8_token_first_s0 = 1'd0;
reg blk8_token_first_s1 = 1'd0;
reg blk8_token_first_s2 = 1'd0;
reg blk8_token_last_token_s0 = 1'd0;
reg blk8_token_last_token_s1 = 1'd0;
reg blk8_token_last_token_s2 = 1'd0;
reg blk8_r0_pending_q = 1'd1;
reg blk155_admission_first_q = 1'd1;
reg blk155_token_first_s0 = 1'd0;
reg blk155_token_first_s1 = 1'd0;
reg blk155_token_first_s2 = 1'd0;
reg blk155_token_last_token_s0 = 1'd0;
reg blk155_token_last_token_s1 = 1'd0;
reg blk155_token_last_token_s2 = 1'd0;
reg blk155_r0_pending_q = 1'd1;
reg blk156_admission_first_q = 1'd1;
reg blk156_token_first_s0 = 1'd0;
reg blk156_token_first_s1 = 1'd0;
reg blk156_token_first_s2 = 1'd0;
reg blk156_token_last_token_s0 = 1'd0;
reg blk156_token_last_token_s1 = 1'd0;
reg blk156_token_last_token_s2 = 1'd0;
reg blk156_r0_pending_q = 1'd1;
reg launch_seen_q = 1'd0;
reg blk0_r0_token_q = 1'd0;
reg blk1_r0_token_q = 1'd0;
reg blk2_r0_first_q = 1'd1;
reg blk2_r0_token_q = 1'd0;
reg blk4_r0_token_q = 1'd0;
reg blk5_r0_token_q = 1'd0;
reg blk7_r0_token_q = 1'd0;
reg [2:0] blk7_valid_q = 3'd0;
reg blk7_phase_q = 1'd0;
reg [7:0] pipeline_b7_v4422_g1_q = 8'd0;
reg [7:0] pipeline_b7_v4422_g2_q = 8'd0;
reg blk8_r0_token_q = 1'd0;
reg [2:0] blk8_valid_q = 3'd0;
reg blk8_phase_q = 1'd0;
reg [7:0] pipeline_b8_v4483_g1_q = 8'd0;
reg [7:0] pipeline_b8_v4483_g2_q = 8'd0;
reg blk9_r0_token_q = 1'd0;
reg blk10_r0_token_q = 1'd0;
reg blk12_r0_token_q = 1'd0;
reg blk13_r0_token_q = 1'd0;
reg blk14_r0_token_q = 1'd0;
reg blk15_r0_token_q = 1'd0;
reg blk16_r0_token_q = 1'd0;
reg blk17_r0_token_q = 1'd0;
reg blk19_r0_token_q = 1'd0;
reg blk20_r0_token_q = 1'd0;
reg blk21_r0_token_q = 1'd0;
reg blk22_r0_token_q = 1'd0;
reg blk23_r0_token_q = 1'd0;
reg blk24_r0_token_q = 1'd0;
reg blk26_r0_token_q = 1'd0;
reg blk27_r0_token_q = 1'd0;
reg blk28_r0_token_q = 1'd0;
reg blk29_r0_token_q = 1'd0;
reg blk30_r0_token_q = 1'd0;
reg blk31_r0_token_q = 1'd0;
reg blk33_r0_token_q = 1'd0;
reg blk34_r0_token_q = 1'd0;
reg blk35_r0_token_q = 1'd0;
reg blk36_r0_token_q = 1'd0;
reg blk37_r0_token_q = 1'd0;
reg blk38_r0_token_q = 1'd0;
reg blk40_r0_token_q = 1'd0;
reg blk41_r0_token_q = 1'd0;
reg blk42_r0_token_q = 1'd0;
reg blk43_r0_token_q = 1'd0;
reg blk44_r0_token_q = 1'd0;
reg blk45_r0_token_q = 1'd0;
reg blk47_r0_token_q = 1'd0;
reg blk48_r0_token_q = 1'd0;
reg blk49_r0_token_q = 1'd0;
reg blk50_r0_token_q = 1'd0;
reg blk51_r0_token_q = 1'd0;
reg blk52_r0_token_q = 1'd0;
reg blk54_r0_token_q = 1'd0;
reg blk55_r0_token_q = 1'd0;
reg blk56_r0_token_q = 1'd0;
reg blk57_r0_token_q = 1'd0;
reg blk58_r0_token_q = 1'd0;
reg blk59_r0_token_q = 1'd0;
reg blk61_r0_token_q = 1'd0;
reg blk62_r0_token_q = 1'd0;
reg blk63_r0_token_q = 1'd0;
reg blk64_r0_token_q = 1'd0;
reg blk65_r0_token_q = 1'd0;
reg blk66_r0_token_q = 1'd0;
reg blk67_r0_token_q = 1'd0;
reg blk69_r0_token_q = 1'd0;
reg blk70_r0_token_q = 1'd0;
reg blk71_r0_token_q = 1'd0;
reg blk75_r0_token_q = 1'd0;
reg blk77_r0_token_q = 1'd0;
reg blk81_r0_token_q = 1'd0;
reg blk86_r0_token_q = 1'd0;
reg blk91_r0_token_q = 1'd0;
reg blk95_r0_token_q = 1'd0;
reg blk96_r0_token_q = 1'd0;
reg blk97_r0_token_q = 1'd0;
reg blk98_r0_token_q = 1'd0;
reg blk100_r0_token_q = 1'd0;
reg blk101_r0_token_q = 1'd0;
reg blk102_r0_token_q = 1'd0;
reg blk103_r0_token_q = 1'd0;
reg blk104_r0_token_q = 1'd0;
reg blk105_r0_token_q = 1'd0;
reg blk106_r0_token_q = 1'd0;
reg blk107_r0_token_q = 1'd0;
reg blk108_r0_token_q = 1'd0;
reg blk109_r0_token_q = 1'd0;
reg blk110_r0_token_q = 1'd0;
reg blk111_r0_token_q = 1'd0;
reg blk112_r0_token_q = 1'd0;
reg blk113_r0_token_q = 1'd0;
reg blk114_r0_token_q = 1'd0;
reg blk115_r0_token_q = 1'd0;
reg blk116_r0_token_q = 1'd0;
reg blk117_r0_token_q = 1'd0;
reg blk118_r0_token_q = 1'd0;
reg blk119_r0_token_q = 1'd0;
reg blk120_r0_token_q = 1'd0;
reg blk121_r0_token_q = 1'd0;
reg blk122_r0_token_q = 1'd0;
reg blk123_r0_token_q = 1'd0;
reg blk124_r0_token_q = 1'd0;
reg blk125_r0_token_q = 1'd0;
reg blk126_r0_token_q = 1'd0;
reg blk127_r0_token_q = 1'd0;
reg blk128_r0_token_q = 1'd0;
reg blk129_r0_token_q = 1'd0;
reg blk130_r0_token_q = 1'd0;
reg blk131_r0_token_q = 1'd0;
reg blk132_r0_token_q = 1'd0;
reg blk135_r0_token_q = 1'd0;
reg blk137_r0_token_q = 1'd0;
reg blk138_r0_token_q = 1'd0;
reg blk140_r0_token_q = 1'd0;
reg blk141_r0_token_q = 1'd0;
reg blk143_r0_token_q = 1'd0;
reg blk144_r0_token_q = 1'd0;
reg blk148_r0_token_q = 1'd0;
reg blk149_r0_token_q = 1'd0;
reg blk150_r0_token_q = 1'd0;
reg blk152_r0_token_q = 1'd0;
reg blk153_r0_token_q = 1'd0;
reg blk155_r0_token_q = 1'd0;
reg [2:0] blk155_valid_q = 3'd0;
reg blk155_phase_q = 1'd0;
reg [7:0] pipeline_b155_v5300_g1_q = 8'd0;
reg [7:0] pipeline_b155_v5300_g2_q = 8'd0;
reg blk156_r0_token_q = 1'd0;
reg [2:0] blk156_valid_q = 3'd0;
reg blk156_phase_q = 1'd0;
reg [7:0] pipeline_b156_v5361_g1_q = 8'd0;
reg [7:0] pipeline_b156_v5361_g2_q = 8'd0;
reg blk157_r0_token_q = 1'd0;
reg blk158_r0_token_q = 1'd0;
reg blk160_r0_token_q = 1'd0;
reg blk161_r0_token_q = 1'd0;
reg blk162_r0_token_q = 1'd0;
reg blk163_r0_token_q = 1'd0;
reg blk164_r0_token_q = 1'd0;
reg blk165_r0_token_q = 1'd0;
reg blk167_r0_token_q = 1'd0;
reg blk168_r0_token_q = 1'd0;
reg blk169_r0_token_q = 1'd0;
reg blk170_r0_token_q = 1'd0;
reg blk171_r0_token_q = 1'd0;
reg blk172_r0_token_q = 1'd0;
reg blk174_r0_token_q = 1'd0;
reg blk175_r0_token_q = 1'd0;
reg blk176_r0_token_q = 1'd0;
reg blk177_r0_token_q = 1'd0;
reg blk178_r0_token_q = 1'd0;
reg blk179_r0_token_q = 1'd0;
reg blk181_r0_token_q = 1'd0;
reg blk182_r0_token_q = 1'd0;
reg blk183_r0_token_q = 1'd0;
reg blk184_r0_token_q = 1'd0;
reg blk185_r0_token_q = 1'd0;
reg blk186_r0_token_q = 1'd0;
reg blk188_r0_token_q = 1'd0;
reg blk189_r0_token_q = 1'd0;
reg blk190_r0_token_q = 1'd0;
reg blk191_r0_token_q = 1'd0;
reg blk192_r0_token_q = 1'd0;
reg blk193_r0_token_q = 1'd0;
reg blk195_r0_token_q = 1'd0;
reg blk196_r0_token_q = 1'd0;
reg blk197_r0_token_q = 1'd0;
reg blk198_r0_token_q = 1'd0;
reg blk199_r0_token_q = 1'd0;
reg blk200_r0_token_q = 1'd0;
reg blk202_r0_token_q = 1'd0;
reg blk203_r0_token_q = 1'd0;
reg blk204_r0_token_q = 1'd0;
reg blk205_r0_token_q = 1'd0;
reg blk206_r0_token_q = 1'd0;
reg blk207_r0_token_q = 1'd0;
reg blk209_r0_token_q = 1'd0;
reg blk210_r0_token_q = 1'd0;
reg blk211_r0_token_q = 1'd0;
reg blk212_r0_token_q = 1'd0;
reg blk213_r0_token_q = 1'd0;
reg blk214_r0_token_q = 1'd0;
reg blk215_r0_first_q = 1'd1;
reg blk215_r0_token_q = 1'd0;
reg blk216_r0_token_q = 1'd0;
reg blk217_r0_token_q = 1'd0;
reg blk218_r0_first_q = 1'd1;
reg blk218_r0_token_q = 1'd0;
reg [7:0] blk218_tok_r0 = 8'd1;
reg blk219_r0_token_q = 1'd0;
reg blk220_r0_token_q = 1'd0;
reg blk221_r0_token_q = 1'd0;
reg [1:0] input_home_p0_count = 2'd0;
reg [31:0] input_home_p0_f0_r0 = 32'd0;
reg [31:0] input_home_p0_f0_r1 = 32'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b122_c0_p7_full_r0 = 1'd0;
reg stream_capture_b122_c0_p7_acquired_q = 1'd0;
reg input_capture_p7_owner_q = 1'd0;
reg endpoint7_ready_q = 1'd0;
reg stream_capture_b129_c0_p8_full_r0 = 1'd0;
reg stream_capture_b129_c0_p8_acquired_q = 1'd0;
reg input_capture_p8_owner_q = 1'd0;
reg endpoint8_ready_q = 1'd0;
reg [1:0] input_home_p9_count = 2'd0;
reg [31:0] input_home_p9_f0_r0 = 32'd0;
reg [31:0] input_home_p9_f0_r1 = 32'd0;
reg [31:0] input_home_p9_f1_r0 = 32'd0;
reg [31:0] input_home_p9_f1_r1 = 32'd0;
reg [31:0] input_home_p9_f2_r0 = 32'd0;
reg [31:0] input_home_p9_f2_r1 = 32'd0;
reg [31:0] input_home_p9_f3_r0 = 32'd0;
reg [31:0] input_home_p9_f3_r1 = 32'd0;
reg [31:0] input_home_p9_f4_r0 = 32'd0;
reg [31:0] input_home_p9_f4_r1 = 32'd0;
reg [31:0] input_home_p9_f5_r0 = 32'd0;
reg [31:0] input_home_p9_f5_r1 = 32'd0;
reg [31:0] input_home_p9_f6_r0 = 32'd0;
reg [31:0] input_home_p9_f6_r1 = 32'd0;
reg [31:0] input_home_p9_f7_r0 = 32'd0;
reg [31:0] input_home_p9_f7_r1 = 32'd0;
reg endpoint9_ready_q = 1'd0;
reg [1:0] input_home_p10_count = 2'd0;
reg [31:0] input_home_p10_f0_r0 = 32'd0;
reg [31:0] input_home_p10_f0_r1 = 32'd0;
reg [31:0] input_home_p10_f1_r0 = 32'd0;
reg [31:0] input_home_p10_f1_r1 = 32'd0;
reg [31:0] input_home_p10_f2_r0 = 32'd0;
reg [31:0] input_home_p10_f2_r1 = 32'd0;
reg [31:0] input_home_p10_f3_r0 = 32'd0;
reg [31:0] input_home_p10_f3_r1 = 32'd0;
reg [31:0] input_home_p10_f4_r0 = 32'd0;
reg [31:0] input_home_p10_f4_r1 = 32'd0;
reg [31:0] input_home_p10_f5_r0 = 32'd0;
reg [31:0] input_home_p10_f5_r1 = 32'd0;
reg [31:0] input_home_p10_f6_r0 = 32'd0;
reg [31:0] input_home_p10_f6_r1 = 32'd0;
reg [31:0] input_home_p10_f7_r0 = 32'd0;
reg [31:0] input_home_p10_f7_r1 = 32'd0;
reg endpoint10_ready_q = 1'd0;
reg [1:0] input_home_p11_count = 2'd0;
reg [31:0] input_home_p11_f0_r0 = 32'd0;
reg [31:0] input_home_p11_f0_r1 = 32'd0;
reg [31:0] input_home_p11_f1_r0 = 32'd0;
reg [31:0] input_home_p11_f1_r1 = 32'd0;
reg [31:0] input_home_p11_f2_r0 = 32'd0;
reg [31:0] input_home_p11_f2_r1 = 32'd0;
reg [31:0] input_home_p11_f3_r0 = 32'd0;
reg [31:0] input_home_p11_f3_r1 = 32'd0;
reg [31:0] input_home_p11_f4_r0 = 32'd0;
reg [31:0] input_home_p11_f4_r1 = 32'd0;
reg [31:0] input_home_p11_f5_r0 = 32'd0;
reg [31:0] input_home_p11_f5_r1 = 32'd0;
reg [31:0] input_home_p11_f6_r0 = 32'd0;
reg [31:0] input_home_p11_f6_r1 = 32'd0;
reg [31:0] input_home_p11_f7_r0 = 32'd0;
reg [31:0] input_home_p11_f7_r1 = 32'd0;
reg endpoint11_ready_q = 1'd0;
reg [1:0] input_home_p12_count = 2'd0;
reg [31:0] input_home_p12_f0_r0 = 32'd0;
reg [31:0] input_home_p12_f0_r1 = 32'd0;
reg [31:0] input_home_p12_f1_r0 = 32'd0;
reg [31:0] input_home_p12_f1_r1 = 32'd0;
reg [31:0] input_home_p12_f2_r0 = 32'd0;
reg [31:0] input_home_p12_f2_r1 = 32'd0;
reg [31:0] input_home_p12_f3_r0 = 32'd0;
reg [31:0] input_home_p12_f3_r1 = 32'd0;
reg [31:0] input_home_p12_f4_r0 = 32'd0;
reg [31:0] input_home_p12_f4_r1 = 32'd0;
reg [31:0] input_home_p12_f5_r0 = 32'd0;
reg [31:0] input_home_p12_f5_r1 = 32'd0;
reg [31:0] input_home_p12_f6_r0 = 32'd0;
reg [31:0] input_home_p12_f6_r1 = 32'd0;
reg [31:0] input_home_p12_f7_r0 = 32'd0;
reg [31:0] input_home_p12_f7_r1 = 32'd0;
reg endpoint12_ready_q = 1'd0;
reg stream_capture_b104_c0_p13_full_r0 = 1'd0;
reg stream_capture_b104_c0_p13_acquired_q = 1'd0;
reg input_capture_p13_owner_q = 1'd0;
reg endpoint13_ready_q = 1'd0;
reg stream_capture_b110_c0_p14_full_r0 = 1'd0;
reg stream_capture_b110_c0_p14_acquired_q = 1'd0;
reg input_capture_p14_owner_q = 1'd0;
reg endpoint14_ready_q = 1'd0;
reg stream_capture_b116_c0_p15_full_r0 = 1'd0;
reg stream_capture_b116_c0_p15_acquired_q = 1'd0;
reg input_capture_p15_owner_q = 1'd0;
reg endpoint15_ready_q = 1'd0;
reg [1:0] input_home_p16_count = 2'd0;
reg [7:0] input_home_p16_f0_r0 = 8'd0;
reg [7:0] input_home_p16_f0_r1 = 8'd0;
reg endpoint16_ready_q = 1'd0;
reg [1:0] input_home_p17_count = 2'd0;
reg [7:0] input_home_p17_f0_r0 = 8'd0;
reg [7:0] input_home_p17_f0_r1 = 8'd0;
reg endpoint17_ready_q = 1'd0;
reg [1:0] input_home_p18_count = 2'd0;
reg [31:0] input_home_p18_f0_r0 = 32'd0;
reg [31:0] input_home_p18_f0_r1 = 32'd0;
reg [31:0] input_home_p18_f1_r0 = 32'd0;
reg [31:0] input_home_p18_f1_r1 = 32'd0;
reg [31:0] input_home_p18_f2_r0 = 32'd0;
reg [31:0] input_home_p18_f2_r1 = 32'd0;
reg [31:0] input_home_p18_f3_r0 = 32'd0;
reg [31:0] input_home_p18_f3_r1 = 32'd0;
reg [31:0] input_home_p18_f4_r0 = 32'd0;
reg [31:0] input_home_p18_f4_r1 = 32'd0;
reg [31:0] input_home_p18_f5_r0 = 32'd0;
reg [31:0] input_home_p18_f5_r1 = 32'd0;
reg [31:0] input_home_p18_f6_r0 = 32'd0;
reg [31:0] input_home_p18_f6_r1 = 32'd0;
reg [31:0] input_home_p18_f7_r0 = 32'd0;
reg [31:0] input_home_p18_f7_r1 = 32'd0;
reg endpoint18_ready_q = 1'd0;
reg [1:0] input_home_p19_count = 2'd0;
reg [31:0] input_home_p19_f0_r0 = 32'd0;
reg [31:0] input_home_p19_f0_r1 = 32'd0;
reg [31:0] input_home_p19_f1_r0 = 32'd0;
reg [31:0] input_home_p19_f1_r1 = 32'd0;
reg [31:0] input_home_p19_f2_r0 = 32'd0;
reg [31:0] input_home_p19_f2_r1 = 32'd0;
reg [31:0] input_home_p19_f3_r0 = 32'd0;
reg [31:0] input_home_p19_f3_r1 = 32'd0;
reg [31:0] input_home_p19_f4_r0 = 32'd0;
reg [31:0] input_home_p19_f4_r1 = 32'd0;
reg [31:0] input_home_p19_f5_r0 = 32'd0;
reg [31:0] input_home_p19_f5_r1 = 32'd0;
reg [31:0] input_home_p19_f6_r0 = 32'd0;
reg [31:0] input_home_p19_f6_r1 = 32'd0;
reg [31:0] input_home_p19_f7_r0 = 32'd0;
reg [31:0] input_home_p19_f7_r1 = 32'd0;
reg endpoint19_ready_q = 1'd0;
reg [1:0] input_home_p20_count = 2'd0;
reg [31:0] input_home_p20_f0_r0 = 32'd0;
reg [31:0] input_home_p20_f0_r1 = 32'd0;
reg [31:0] input_home_p20_f1_r0 = 32'd0;
reg [31:0] input_home_p20_f1_r1 = 32'd0;
reg [31:0] input_home_p20_f2_r0 = 32'd0;
reg [31:0] input_home_p20_f2_r1 = 32'd0;
reg [31:0] input_home_p20_f3_r0 = 32'd0;
reg [31:0] input_home_p20_f3_r1 = 32'd0;
reg [31:0] input_home_p20_f4_r0 = 32'd0;
reg [31:0] input_home_p20_f4_r1 = 32'd0;
reg [31:0] input_home_p20_f5_r0 = 32'd0;
reg [31:0] input_home_p20_f5_r1 = 32'd0;
reg [31:0] input_home_p20_f6_r0 = 32'd0;
reg [31:0] input_home_p20_f6_r1 = 32'd0;
reg [31:0] input_home_p20_f7_r0 = 32'd0;
reg [31:0] input_home_p20_f7_r1 = 32'd0;
reg endpoint20_ready_q = 1'd0;
reg [1:0] input_home_p21_count = 2'd0;
reg [31:0] input_home_p21_f0_r0 = 32'd0;
reg [31:0] input_home_p21_f0_r1 = 32'd0;
reg [31:0] input_home_p21_f1_r0 = 32'd0;
reg [31:0] input_home_p21_f1_r1 = 32'd0;
reg [31:0] input_home_p21_f2_r0 = 32'd0;
reg [31:0] input_home_p21_f2_r1 = 32'd0;
reg [31:0] input_home_p21_f3_r0 = 32'd0;
reg [31:0] input_home_p21_f3_r1 = 32'd0;
reg [31:0] input_home_p21_f4_r0 = 32'd0;
reg [31:0] input_home_p21_f4_r1 = 32'd0;
reg [31:0] input_home_p21_f5_r0 = 32'd0;
reg [31:0] input_home_p21_f5_r1 = 32'd0;
reg [31:0] input_home_p21_f6_r0 = 32'd0;
reg [31:0] input_home_p21_f6_r1 = 32'd0;
reg [31:0] input_home_p21_f7_r0 = 32'd0;
reg [31:0] input_home_p21_f7_r1 = 32'd0;
reg endpoint21_ready_q = 1'd0;
reg [2:0] scalar_stage_r0 = 3'd0;
reg capture_b218_c1_s0_enable_source_physical0_valid_q = 1'd0;
reg capture_b218_c2_s0_enable_source_physical0_valid_q = 1'd0;
reg lreg_shared_w1_0_q = 1'd0;
reg [9:0] lreg_shared_w10_1_q = 10'd0;
reg [9:0] lreg_shared_w10_2_q = 10'd0;
reg [9:0] lreg_shared_w10_3_q = 10'd0;
reg [9:0] lreg_shared_w10_4_q = 10'd0;
reg operator0_body_slot0_live_q = 1'd0;
reg [1:0] operator0_body_slot0_age_q = 2'd0;
reg operator0_r0_complete_q = 1'd0;
reg operator0_p2_0_active_response0_active_q = 1'd0;
reg operator1_body_slot0_live_q = 1'd0;
reg [1:0] operator1_body_slot0_age_q = 2'd0;
reg operator1_r0_complete_q = 1'd0;
reg [7:0] pipeline_b7_v4422_g0_q = 8'd0;
reg [7:0] pipeline_b8_v4483_g0_q = 8'd0;
reg [7:0] pipeline_b155_v5300_g0_q = 8'd0;
reg [7:0] pipeline_b156_v5361_g0_q = 8'd0;
wire bank28_reset_p0_en = (scope_reset_n_q & ($unsigned(bank28_reset_cycle_q) < $unsigned(10'd512)));
wire [8:0] bank28_reset_p0_addr = bank28_reset_cycle_q;
wire blk0_r0_live = blk0_r0_token_q;
wire blk0_r0_c0_active = (blk0_r0_live & (!(|scalar_stage_r0)));
wire blk0_r0_c1_active = (blk0_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk0_r0_c2_active = (blk0_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk0_r0_c3_active = (blk0_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk0_r0_c4_active = (blk0_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk0_r0_c5_active = (blk0_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk0_r0_c6_active = (blk0_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk0_commit = {blk0_r0_c6_active, blk0_r0_c5_active, blk0_r0_c4_active, blk0_r0_c3_active, blk0_r0_c2_active, blk0_r0_c1_active, blk0_r0_c0_active};
wire blk1_r0_live = blk1_r0_token_q;
wire blk2_r0_live = blk2_r0_token_q;
wire [1:0] blk2_commit = {1'd0, blk2_r0_live};
wire direct_out_b2_c0_s2_use_e0_exclude_c0_s2;
wire blk4_r0_live = blk4_r0_token_q;
wire blk5_r0_live = blk5_r0_token_q;
wire [1:0] blk5_commit = {1'd0, blk5_r0_live};
wire direct_out_b5_c0_s2_use_e0_exclude_c0_s2;
wire blk7_decision_last_active;
wire blk7_admission_first = blk7_admission_first_q;
wire blk7_token_last_token_s0_value = (blk7_token_last_token_s0 | blk7_decision_last_active);
wire blk7_r0_admit;
wire blk7_r0_drain_last = blk7_token_last_token_s2;
wire blk7_r0_live = blk7_r0_token_q;
wire blk7_r0_c1_active = (blk7_r0_live & (($unsigned(blk7_phase_q) == $unsigned(1'd1)) & (((blk7_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk7_r0_c2_active = (blk7_r0_live & ((!blk7_phase_q) & (((blk7_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk7_r0_c3_active = (blk7_r0_live & (($unsigned(blk7_phase_q) == $unsigned(1'd1)) & (((blk7_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk7_r0_c4_active = (blk7_r0_live & ((!blk7_phase_q) & (((blk7_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk7_r0_c5_active = (blk7_r0_live & (($unsigned(blk7_phase_q) == $unsigned(1'd1)) & (((blk7_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk7_r0_c6_active = (blk7_r0_live & ((!blk7_phase_q) & (((blk7_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk7_c0_execute = (blk7_r0_live & (!blk7_phase_q));
wire blk7_r0_c0_selected = (blk7_r0_admit & blk7_r0_live);
wire blk7_r0_c1_selected = (blk7_r0_c1_active & blk7_r0_live);
wire blk7_r0_c2_selected = (blk7_r0_c2_active & blk7_r0_live);
wire blk7_r0_c3_selected = (blk7_r0_c3_active & blk7_r0_live);
wire blk7_r0_c4_selected = (blk7_r0_c4_active & blk7_r0_live);
wire blk7_c5_token_last = blk7_token_last_token_s2;
wire blk7_r0_c5_selected = (blk7_r0_c5_active & blk7_r0_live);
wire blk7_r0_c6_selected = (blk7_r0_c6_active & blk7_r0_live);
wire [6:0] blk7_commit = {blk7_r0_c6_selected, blk7_r0_c5_selected, blk7_r0_c4_selected, blk7_r0_c3_selected, blk7_r0_c2_selected, blk7_r0_c1_selected, blk7_r0_c0_selected};
wire [6:0] direct_out_b7_c0_s2_use_e0_exclude_c0_s2;
wire [20:0] direct_out_b7_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b7_c2_s2_use_e2_exclude_c2_s2 = direct_out_b7_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b7_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b7_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b7_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b7_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b7_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b7_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b7_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b7_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b7_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b7_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b7_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b7_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b7_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b7_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b7_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b7_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b7_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b7_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b7_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b7_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b7_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b7_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b7_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b7_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b7_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b7_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b7_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b7_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b7_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b7_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b7_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b7_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b7_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b7_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b7_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b7_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b7_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b7_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b7_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b7_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b7_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b7_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b7_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b7_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b7_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b7_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b7_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b7_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b7_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b7_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b7_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b7_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b7_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b7_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b7_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b7_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b7_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b7_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b7_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b7_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b7_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b7_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b7_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b7_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b7_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b7_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b7_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b7_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b7_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b7_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b7_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b7_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b7_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b7_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b7_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b7_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b7_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b7_c2_s37_use_e2_exclude_c2_s37 = direct_out_b7_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b7_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b7_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b7_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b7_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b7_c2_s38_use_e2_exclude_c2_s38});
wire [31:0] direct_out_b7_c4_s0_use_e4_exclude_c4_s0;
wire direct_out_b7_c4_s1_use_e4_exclude_c4_s1 = (!(|direct_out_b7_c4_s0_use_e4_exclude_c4_s0));
wire [9:0] direct_out_b7_c4_s3_use_e4_exclude_c4_s3;
wire [2:0] blk7_valid_next_use_e1 = ((!blk7_phase_q) ? (((blk7_valid_q & (3'd7 ^ ({{2{1'b0}}, blk7_r0_c5_selected} << 2))) << 1) | {{2{1'b0}}, blk7_r0_admit}) : (blk7_valid_q & (3'd7 ^ ({{2{1'b0}}, blk7_r0_c5_selected} << 2))));
wire blk7_phase_next_use_e1 = ((((blk7_r0_c5_selected & blk7_c5_token_last) | (!blk7_r0_live)) & (!(|blk7_valid_next_use_e1))) ? 1'd0 : (($unsigned(blk7_phase_q) == $unsigned(1'd1)) ? 1'd0 : (blk7_phase_q + 1'd1)));
wire [7:0] pipeline_b7_v4422_g0_last = pipeline_b7_v4422_g2_q;
wire blk8_decision_last_active;
wire blk8_admission_first = blk8_admission_first_q;
wire blk8_token_last_token_s0_value = (blk8_token_last_token_s0 | blk8_decision_last_active);
wire blk8_r0_admit;
wire blk8_r0_drain_last = blk8_token_last_token_s2;
wire blk8_r0_live = blk8_r0_token_q;
wire blk8_r0_c1_active = (blk8_r0_live & (($unsigned(blk8_phase_q) == $unsigned(1'd1)) & (((blk8_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk8_r0_c2_active = (blk8_r0_live & ((!blk8_phase_q) & (((blk8_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk8_r0_c3_active = (blk8_r0_live & (($unsigned(blk8_phase_q) == $unsigned(1'd1)) & (((blk8_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk8_r0_c4_active = (blk8_r0_live & ((!blk8_phase_q) & (((blk8_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk8_r0_c5_active = (blk8_r0_live & (($unsigned(blk8_phase_q) == $unsigned(1'd1)) & (((blk8_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk8_r0_c6_active = (blk8_r0_live & ((!blk8_phase_q) & (((blk8_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk8_c0_execute = (blk8_r0_live & (!blk8_phase_q));
wire blk8_r0_c0_selected = (blk8_r0_admit & blk8_r0_live);
wire blk8_r0_c1_selected = (blk8_r0_c1_active & blk8_r0_live);
wire blk8_r0_c2_selected = (blk8_r0_c2_active & blk8_r0_live);
wire blk8_r0_c3_selected = (blk8_r0_c3_active & blk8_r0_live);
wire blk8_r0_c4_selected = (blk8_r0_c4_active & blk8_r0_live);
wire blk8_c5_token_last = blk8_token_last_token_s2;
wire blk8_r0_c5_selected = (blk8_r0_c5_active & blk8_r0_live);
wire blk8_r0_c6_selected = (blk8_r0_c6_active & blk8_r0_live);
wire [6:0] blk8_commit = {blk8_r0_c6_selected, blk8_r0_c5_selected, blk8_r0_c4_selected, blk8_r0_c3_selected, blk8_r0_c2_selected, blk8_r0_c1_selected, blk8_r0_c0_selected};
wire [6:0] direct_out_b8_c0_s2_use_e0_exclude_c0_s2;
wire [20:0] direct_out_b8_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b8_c2_s2_use_e2_exclude_c2_s2 = direct_out_b8_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b8_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b8_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b8_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b8_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b8_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b8_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b8_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b8_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b8_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b8_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b8_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b8_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b8_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b8_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b8_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b8_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b8_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b8_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b8_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b8_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b8_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b8_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b8_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b8_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b8_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b8_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b8_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b8_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b8_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b8_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b8_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b8_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b8_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b8_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b8_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b8_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b8_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b8_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b8_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b8_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b8_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b8_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b8_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b8_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b8_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b8_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b8_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b8_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b8_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b8_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b8_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b8_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b8_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b8_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b8_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b8_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b8_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b8_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b8_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b8_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b8_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b8_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b8_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b8_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b8_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b8_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b8_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b8_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b8_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b8_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b8_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b8_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b8_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b8_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b8_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b8_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b8_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b8_c2_s37_use_e2_exclude_c2_s37 = direct_out_b8_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b8_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b8_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b8_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b8_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b8_c2_s38_use_e2_exclude_c2_s38});
wire [31:0] direct_out_b8_c4_s0_use_e4_exclude_c4_s0;
wire direct_out_b8_c4_s1_use_e4_exclude_c4_s1 = (!(|direct_out_b8_c4_s0_use_e4_exclude_c4_s0));
wire [9:0] direct_out_b8_c4_s3_use_e4_exclude_c4_s3;
wire [2:0] blk8_valid_next_use_e1 = ((!blk8_phase_q) ? (((blk8_valid_q & (3'd7 ^ ({{2{1'b0}}, blk8_r0_c5_selected} << 2))) << 1) | {{2{1'b0}}, blk8_r0_admit}) : (blk8_valid_q & (3'd7 ^ ({{2{1'b0}}, blk8_r0_c5_selected} << 2))));
wire blk8_phase_next_use_e1 = ((((blk8_r0_c5_selected & blk8_c5_token_last) | (!blk8_r0_live)) & (!(|blk8_valid_next_use_e1))) ? 1'd0 : (($unsigned(blk8_phase_q) == $unsigned(1'd1)) ? 1'd0 : (blk8_phase_q + 1'd1)));
wire [7:0] pipeline_b8_v4483_g0_last = pipeline_b8_v4483_g2_q;
wire blk9_r0_live = blk9_r0_token_q;
wire blk10_r0_live = blk10_r0_token_q;
wire [1:0] blk10_commit = {1'd0, blk10_r0_live};
wire direct_out_b10_c0_s2_use_e0_exclude_c0_s2;
wire blk12_r0_live = blk12_r0_token_q;
wire blk12_r0_c0_active = (blk12_r0_live & (!scalar_stage_r0[0]));
wire blk12_r0_c1_active = (blk12_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk12_r0_c0_commit;
wire blk12_c1_branch_use_e1;
wire blk13_r0_live = blk13_r0_token_q;
wire blk13_r0_c0_active = (blk13_r0_live & (!(|scalar_stage_r0)));
wire blk13_r0_c1_active = (blk13_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk13_r0_c2_active = (blk13_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk13_r0_c3_active = (blk13_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk13_r0_c4_active = (blk13_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk13_r0_c5_active = (blk13_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk13_r0_c6_active = (blk13_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk13_r0_c7_active = (blk13_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk13_r0_c0_commit = (blk13_r0_c0_active & stream_pin_endpoint1_available);
wire blk13_r0_c1_commit = (blk13_r0_c1_active & stream_pin_endpoint1_available);
wire blk13_r0_c2_commit = (blk13_r0_c2_active & stream_pin_endpoint1_available);
wire blk13_r0_c3_commit = (blk13_r0_c3_active & stream_pin_endpoint1_available);
wire blk13_r0_c4_commit = (blk13_r0_c4_active & stream_pin_endpoint1_available);
wire blk13_r0_c5_commit = (blk13_r0_c5_active & stream_pin_endpoint1_available);
wire blk13_r0_c6_commit = (blk13_r0_c6_active & stream_pin_endpoint1_available);
wire blk13_r0_c7_commit = (blk13_r0_c7_active & stream_pin_endpoint1_available);
wire blk13_r0_step = ((((((((blk13_r0_live & ((!blk13_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk13_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk13_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk13_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk13_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk13_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk13_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk13_r0_c7_active) | stream_pin_endpoint1_available));
wire blk14_r0_live = blk14_r0_token_q;
wire blk14_r0_c0_active = (blk14_r0_live & (!(|scalar_stage_r0)));
wire blk14_r0_c1_active = (blk14_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk14_r0_c2_active = (blk14_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk14_r0_c3_active = (blk14_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk14_r0_c4_active = (blk14_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk14_r0_c5_active = (blk14_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk14_r0_c6_active = (blk14_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk14_commit = {blk14_r0_c6_active, blk14_r0_c5_active, blk14_r0_c4_active, blk14_r0_c3_active, blk14_r0_c2_active, blk14_r0_c1_active, blk14_r0_c0_active};
wire [7:0] direct_out_b14_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b14_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b14_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b14_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b14_c2_s2_use_e2_exclude_c2_s2 = direct_out_b14_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b14_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b14_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b14_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b14_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b14_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b14_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b14_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b14_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b14_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b14_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b14_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b14_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b14_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b14_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b14_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b14_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b14_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b14_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b14_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b14_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b14_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b14_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b14_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b14_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b14_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b14_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b14_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b14_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b14_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b14_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b14_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b14_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b14_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b14_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b14_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b14_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b14_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b14_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b14_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b14_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b14_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b14_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b14_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b14_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b14_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b14_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b14_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b14_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b14_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b14_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b14_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b14_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b14_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b14_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b14_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b14_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b14_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b14_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b14_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b14_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b14_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b14_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b14_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b14_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b14_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b14_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b14_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b14_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b14_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b14_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b14_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b14_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b14_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b14_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b14_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b14_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b14_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b14_c2_s37_use_e2_exclude_c2_s37 = direct_out_b14_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b14_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b14_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b14_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b14_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b14_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b14_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b14_c4_s1_use_e4_exclude_c4_s1;
wire blk15_r0_live = blk15_r0_token_q;
wire [1:0] blk15_commit = {1'd0, blk15_r0_live};
wire blk16_r0_live = blk16_r0_token_q;
wire blk17_r0_live = blk17_r0_token_q;
wire [1:0] blk17_commit = {1'd0, blk17_r0_live};
wire direct_out_b17_c0_s2_use_e0_exclude_c0_s2;
wire blk19_r0_live = blk19_r0_token_q;
wire blk19_r0_c0_active = (blk19_r0_live & (!scalar_stage_r0[0]));
wire blk19_r0_c1_active = (blk19_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk19_r0_c0_commit;
wire blk19_c1_branch_use_e1;
wire blk20_r0_live = blk20_r0_token_q;
wire blk20_r0_c0_active = (blk20_r0_live & (!(|scalar_stage_r0)));
wire blk20_r0_c1_active = (blk20_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk20_r0_c2_active = (blk20_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk20_r0_c3_active = (blk20_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk20_r0_c4_active = (blk20_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk20_r0_c5_active = (blk20_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk20_r0_c6_active = (blk20_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk20_r0_c7_active = (blk20_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk20_r0_c0_commit = (blk20_r0_c0_active & stream_pin_endpoint1_available);
wire blk20_r0_c1_commit = (blk20_r0_c1_active & stream_pin_endpoint1_available);
wire blk20_r0_c2_commit = (blk20_r0_c2_active & stream_pin_endpoint1_available);
wire blk20_r0_c3_commit = (blk20_r0_c3_active & stream_pin_endpoint1_available);
wire blk20_r0_c4_commit = (blk20_r0_c4_active & stream_pin_endpoint1_available);
wire blk20_r0_c5_commit = (blk20_r0_c5_active & stream_pin_endpoint1_available);
wire blk20_r0_c6_commit = (blk20_r0_c6_active & stream_pin_endpoint1_available);
wire blk20_r0_c7_commit = (blk20_r0_c7_active & stream_pin_endpoint1_available);
wire blk20_r0_step = ((((((((blk20_r0_live & ((!blk20_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk20_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk20_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk20_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk20_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk20_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk20_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk20_r0_c7_active) | stream_pin_endpoint1_available));
wire blk21_r0_live = blk21_r0_token_q;
wire blk21_r0_c0_active = (blk21_r0_live & (!(|scalar_stage_r0)));
wire blk21_r0_c1_active = (blk21_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk21_r0_c2_active = (blk21_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk21_r0_c3_active = (blk21_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk21_r0_c4_active = (blk21_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk21_r0_c5_active = (blk21_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk21_r0_c6_active = (blk21_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk21_commit = {blk21_r0_c6_active, blk21_r0_c5_active, blk21_r0_c4_active, blk21_r0_c3_active, blk21_r0_c2_active, blk21_r0_c1_active, blk21_r0_c0_active};
wire [7:0] direct_out_b21_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b21_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b21_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b21_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b21_c2_s2_use_e2_exclude_c2_s2 = direct_out_b21_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b21_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b21_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b21_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b21_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b21_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b21_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b21_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b21_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b21_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b21_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b21_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b21_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b21_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b21_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b21_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b21_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b21_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b21_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b21_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b21_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b21_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b21_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b21_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b21_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b21_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b21_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b21_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b21_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b21_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b21_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b21_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b21_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b21_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b21_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b21_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b21_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b21_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b21_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b21_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b21_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b21_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b21_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b21_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b21_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b21_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b21_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b21_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b21_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b21_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b21_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b21_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b21_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b21_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b21_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b21_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b21_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b21_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b21_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b21_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b21_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b21_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b21_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b21_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b21_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b21_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b21_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b21_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b21_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b21_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b21_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b21_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b21_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b21_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b21_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b21_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b21_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b21_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b21_c2_s37_use_e2_exclude_c2_s37 = direct_out_b21_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b21_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b21_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b21_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b21_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b21_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b21_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b21_c4_s1_use_e4_exclude_c4_s1;
wire blk22_r0_live = blk22_r0_token_q;
wire [1:0] blk22_commit = {1'd0, blk22_r0_live};
wire blk23_r0_live = blk23_r0_token_q;
wire blk24_r0_live = blk24_r0_token_q;
wire [1:0] blk24_commit = {1'd0, blk24_r0_live};
wire direct_out_b24_c0_s2_use_e0_exclude_c0_s2;
wire blk26_r0_live = blk26_r0_token_q;
wire blk26_r0_c0_active = (blk26_r0_live & (!scalar_stage_r0[0]));
wire blk26_r0_c1_active = (blk26_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk26_r0_c0_commit;
wire blk26_c1_branch_use_e1;
wire blk27_r0_live = blk27_r0_token_q;
wire blk27_r0_c0_active = (blk27_r0_live & (!(|scalar_stage_r0)));
wire blk27_r0_c1_active = (blk27_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk27_r0_c2_active = (blk27_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk27_r0_c3_active = (blk27_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk27_r0_c4_active = (blk27_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk27_r0_c5_active = (blk27_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk27_r0_c6_active = (blk27_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk27_r0_c7_active = (blk27_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk27_r0_c0_commit = (blk27_r0_c0_active & stream_pin_endpoint1_available);
wire blk27_r0_c1_commit = (blk27_r0_c1_active & stream_pin_endpoint1_available);
wire blk27_r0_c2_commit = (blk27_r0_c2_active & stream_pin_endpoint1_available);
wire blk27_r0_c3_commit = (blk27_r0_c3_active & stream_pin_endpoint1_available);
wire blk27_r0_c4_commit = (blk27_r0_c4_active & stream_pin_endpoint1_available);
wire blk27_r0_c5_commit = (blk27_r0_c5_active & stream_pin_endpoint1_available);
wire blk27_r0_c6_commit = (blk27_r0_c6_active & stream_pin_endpoint1_available);
wire blk27_r0_c7_commit = (blk27_r0_c7_active & stream_pin_endpoint1_available);
wire blk27_r0_step = ((((((((blk27_r0_live & ((!blk27_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk27_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk27_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk27_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk27_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk27_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk27_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk27_r0_c7_active) | stream_pin_endpoint1_available));
wire blk28_r0_live = blk28_r0_token_q;
wire blk28_r0_c0_active = (blk28_r0_live & (!(|scalar_stage_r0)));
wire blk28_r0_c1_active = (blk28_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk28_r0_c2_active = (blk28_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk28_r0_c3_active = (blk28_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk28_r0_c4_active = (blk28_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk28_r0_c5_active = (blk28_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk28_r0_c6_active = (blk28_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk28_commit = {blk28_r0_c6_active, blk28_r0_c5_active, blk28_r0_c4_active, blk28_r0_c3_active, blk28_r0_c2_active, blk28_r0_c1_active, blk28_r0_c0_active};
wire [7:0] direct_out_b28_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b28_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b28_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b28_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b28_c2_s2_use_e2_exclude_c2_s2 = direct_out_b28_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b28_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b28_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b28_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b28_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b28_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b28_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b28_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b28_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b28_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b28_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b28_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b28_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b28_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b28_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b28_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b28_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b28_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b28_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b28_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b28_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b28_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b28_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b28_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b28_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b28_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b28_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b28_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b28_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b28_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b28_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b28_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b28_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b28_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b28_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b28_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b28_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b28_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b28_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b28_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b28_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b28_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b28_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b28_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b28_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b28_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b28_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b28_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b28_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b28_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b28_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b28_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b28_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b28_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b28_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b28_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b28_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b28_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b28_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b28_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b28_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b28_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b28_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b28_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b28_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b28_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b28_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b28_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b28_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b28_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b28_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b28_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b28_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b28_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b28_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b28_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b28_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b28_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b28_c2_s37_use_e2_exclude_c2_s37 = direct_out_b28_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b28_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b28_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b28_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b28_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b28_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b28_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b28_c4_s1_use_e4_exclude_c4_s1;
wire blk29_r0_live = blk29_r0_token_q;
wire [1:0] blk29_commit = {1'd0, blk29_r0_live};
wire blk30_r0_live = blk30_r0_token_q;
wire blk31_r0_live = blk31_r0_token_q;
wire [1:0] blk31_commit = {1'd0, blk31_r0_live};
wire direct_out_b31_c0_s2_use_e0_exclude_c0_s2;
wire blk33_r0_live = blk33_r0_token_q;
wire blk33_r0_c0_active = (blk33_r0_live & (!scalar_stage_r0[0]));
wire blk33_r0_c1_active = (blk33_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk33_r0_c0_commit;
wire blk33_c1_branch_use_e1;
wire blk34_r0_live = blk34_r0_token_q;
wire blk34_r0_c0_active = (blk34_r0_live & (!(|scalar_stage_r0)));
wire blk34_r0_c1_active = (blk34_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk34_r0_c2_active = (blk34_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk34_r0_c3_active = (blk34_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk34_r0_c4_active = (blk34_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk34_r0_c5_active = (blk34_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk34_r0_c6_active = (blk34_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk34_r0_c7_active = (blk34_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk34_r0_c0_commit = (blk34_r0_c0_active & stream_pin_endpoint1_available);
wire blk34_r0_c1_commit = (blk34_r0_c1_active & stream_pin_endpoint1_available);
wire blk34_r0_c2_commit = (blk34_r0_c2_active & stream_pin_endpoint1_available);
wire blk34_r0_c3_commit = (blk34_r0_c3_active & stream_pin_endpoint1_available);
wire blk34_r0_c4_commit = (blk34_r0_c4_active & stream_pin_endpoint1_available);
wire blk34_r0_c5_commit = (blk34_r0_c5_active & stream_pin_endpoint1_available);
wire blk34_r0_c6_commit = (blk34_r0_c6_active & stream_pin_endpoint1_available);
wire blk34_r0_c7_commit = (blk34_r0_c7_active & stream_pin_endpoint1_available);
wire blk34_r0_step = ((((((((blk34_r0_live & ((!blk34_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk34_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk34_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk34_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk34_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk34_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk34_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk34_r0_c7_active) | stream_pin_endpoint1_available));
wire blk35_r0_live = blk35_r0_token_q;
wire blk35_r0_c0_active = (blk35_r0_live & (!(|scalar_stage_r0)));
wire blk35_r0_c1_active = (blk35_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk35_r0_c2_active = (blk35_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk35_r0_c3_active = (blk35_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk35_r0_c4_active = (blk35_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk35_r0_c5_active = (blk35_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk35_r0_c6_active = (blk35_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk35_commit = {blk35_r0_c6_active, blk35_r0_c5_active, blk35_r0_c4_active, blk35_r0_c3_active, blk35_r0_c2_active, blk35_r0_c1_active, blk35_r0_c0_active};
wire [7:0] direct_out_b35_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b35_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b35_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b35_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b35_c2_s2_use_e2_exclude_c2_s2 = direct_out_b35_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b35_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b35_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b35_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b35_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b35_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b35_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b35_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b35_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b35_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b35_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b35_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b35_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b35_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b35_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b35_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b35_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b35_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b35_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b35_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b35_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b35_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b35_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b35_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b35_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b35_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b35_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b35_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b35_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b35_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b35_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b35_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b35_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b35_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b35_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b35_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b35_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b35_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b35_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b35_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b35_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b35_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b35_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b35_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b35_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b35_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b35_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b35_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b35_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b35_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b35_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b35_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b35_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b35_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b35_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b35_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b35_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b35_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b35_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b35_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b35_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b35_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b35_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b35_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b35_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b35_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b35_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b35_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b35_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b35_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b35_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b35_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b35_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b35_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b35_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b35_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b35_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b35_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b35_c2_s37_use_e2_exclude_c2_s37 = direct_out_b35_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b35_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b35_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b35_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b35_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b35_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b35_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b35_c4_s1_use_e4_exclude_c4_s1;
wire blk36_r0_live = blk36_r0_token_q;
wire [1:0] blk36_commit = {1'd0, blk36_r0_live};
wire blk37_r0_live = blk37_r0_token_q;
wire blk38_r0_live = blk38_r0_token_q;
wire [1:0] blk38_commit = {1'd0, blk38_r0_live};
wire direct_out_b38_c0_s2_use_e0_exclude_c0_s2;
wire blk40_r0_live = blk40_r0_token_q;
wire blk40_r0_c0_active = (blk40_r0_live & (!scalar_stage_r0[0]));
wire blk40_r0_c1_active = (blk40_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk40_r0_c0_commit;
wire blk40_c1_branch_use_e1;
wire blk41_r0_live = blk41_r0_token_q;
wire blk41_r0_c0_active = (blk41_r0_live & (!(|scalar_stage_r0)));
wire blk41_r0_c1_active = (blk41_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk41_r0_c2_active = (blk41_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk41_r0_c3_active = (blk41_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk41_r0_c4_active = (blk41_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk41_r0_c5_active = (blk41_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk41_r0_c6_active = (blk41_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk41_r0_c7_active = (blk41_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk41_r0_c0_commit = (blk41_r0_c0_active & stream_pin_endpoint1_available);
wire blk41_r0_c1_commit = (blk41_r0_c1_active & stream_pin_endpoint1_available);
wire blk41_r0_c2_commit = (blk41_r0_c2_active & stream_pin_endpoint1_available);
wire blk41_r0_c3_commit = (blk41_r0_c3_active & stream_pin_endpoint1_available);
wire blk41_r0_c4_commit = (blk41_r0_c4_active & stream_pin_endpoint1_available);
wire blk41_r0_c5_commit = (blk41_r0_c5_active & stream_pin_endpoint1_available);
wire blk41_r0_c6_commit = (blk41_r0_c6_active & stream_pin_endpoint1_available);
wire blk41_r0_c7_commit = (blk41_r0_c7_active & stream_pin_endpoint1_available);
wire blk41_r0_step = ((((((((blk41_r0_live & ((!blk41_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk41_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk41_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk41_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk41_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk41_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk41_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk41_r0_c7_active) | stream_pin_endpoint1_available));
wire blk42_r0_live = blk42_r0_token_q;
wire blk42_r0_c0_active = (blk42_r0_live & (!(|scalar_stage_r0)));
wire blk42_r0_c1_active = (blk42_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk42_r0_c2_active = (blk42_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk42_r0_c3_active = (blk42_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk42_r0_c4_active = (blk42_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk42_r0_c5_active = (blk42_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk42_r0_c6_active = (blk42_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk42_commit = {blk42_r0_c6_active, blk42_r0_c5_active, blk42_r0_c4_active, blk42_r0_c3_active, blk42_r0_c2_active, blk42_r0_c1_active, blk42_r0_c0_active};
wire [7:0] direct_out_b42_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b42_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b42_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b42_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b42_c2_s2_use_e2_exclude_c2_s2 = direct_out_b42_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b42_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b42_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b42_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b42_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b42_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b42_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b42_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b42_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b42_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b42_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b42_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b42_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b42_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b42_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b42_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b42_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b42_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b42_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b42_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b42_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b42_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b42_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b42_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b42_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b42_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b42_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b42_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b42_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b42_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b42_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b42_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b42_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b42_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b42_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b42_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b42_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b42_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b42_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b42_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b42_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b42_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b42_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b42_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b42_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b42_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b42_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b42_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b42_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b42_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b42_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b42_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b42_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b42_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b42_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b42_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b42_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b42_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b42_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b42_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b42_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b42_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b42_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b42_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b42_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b42_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b42_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b42_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b42_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b42_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b42_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b42_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b42_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b42_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b42_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b42_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b42_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b42_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b42_c2_s37_use_e2_exclude_c2_s37 = direct_out_b42_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b42_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b42_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b42_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b42_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b42_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b42_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b42_c4_s1_use_e4_exclude_c4_s1;
wire blk43_r0_live = blk43_r0_token_q;
wire [1:0] blk43_commit = {1'd0, blk43_r0_live};
wire blk44_r0_live = blk44_r0_token_q;
wire blk45_r0_live = blk45_r0_token_q;
wire [1:0] blk45_commit = {1'd0, blk45_r0_live};
wire direct_out_b45_c0_s2_use_e0_exclude_c0_s2;
wire blk47_r0_live = blk47_r0_token_q;
wire blk47_r0_c0_active = (blk47_r0_live & (!scalar_stage_r0[0]));
wire blk47_r0_c1_active = (blk47_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk47_r0_c0_commit;
wire blk47_c1_branch_use_e1;
wire blk48_r0_live = blk48_r0_token_q;
wire blk48_r0_c0_active = (blk48_r0_live & (!(|scalar_stage_r0)));
wire blk48_r0_c1_active = (blk48_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk48_r0_c2_active = (blk48_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk48_r0_c3_active = (blk48_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk48_r0_c4_active = (blk48_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk48_r0_c5_active = (blk48_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk48_r0_c6_active = (blk48_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk48_r0_c7_active = (blk48_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk48_r0_c0_commit = (blk48_r0_c0_active & stream_pin_endpoint1_available);
wire blk48_r0_c1_commit = (blk48_r0_c1_active & stream_pin_endpoint1_available);
wire blk48_r0_c2_commit = (blk48_r0_c2_active & stream_pin_endpoint1_available);
wire blk48_r0_c3_commit = (blk48_r0_c3_active & stream_pin_endpoint1_available);
wire blk48_r0_c4_commit = (blk48_r0_c4_active & stream_pin_endpoint1_available);
wire blk48_r0_c5_commit = (blk48_r0_c5_active & stream_pin_endpoint1_available);
wire blk48_r0_c6_commit = (blk48_r0_c6_active & stream_pin_endpoint1_available);
wire blk48_r0_c7_commit = (blk48_r0_c7_active & stream_pin_endpoint1_available);
wire blk48_r0_step = ((((((((blk48_r0_live & ((!blk48_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk48_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk48_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk48_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk48_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk48_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk48_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk48_r0_c7_active) | stream_pin_endpoint1_available));
wire blk49_r0_live = blk49_r0_token_q;
wire blk49_r0_c0_active = (blk49_r0_live & (!(|scalar_stage_r0)));
wire blk49_r0_c1_active = (blk49_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk49_r0_c2_active = (blk49_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk49_r0_c3_active = (blk49_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk49_r0_c4_active = (blk49_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk49_r0_c5_active = (blk49_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk49_r0_c6_active = (blk49_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk49_commit = {blk49_r0_c6_active, blk49_r0_c5_active, blk49_r0_c4_active, blk49_r0_c3_active, blk49_r0_c2_active, blk49_r0_c1_active, blk49_r0_c0_active};
wire [7:0] direct_out_b49_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b49_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b49_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b49_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b49_c2_s2_use_e2_exclude_c2_s2 = direct_out_b49_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b49_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b49_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b49_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b49_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b49_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b49_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b49_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b49_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b49_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b49_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b49_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b49_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b49_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b49_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b49_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b49_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b49_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b49_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b49_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b49_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b49_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b49_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b49_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b49_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b49_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b49_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b49_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b49_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b49_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b49_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b49_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b49_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b49_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b49_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b49_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b49_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b49_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b49_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b49_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b49_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b49_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b49_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b49_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b49_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b49_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b49_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b49_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b49_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b49_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b49_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b49_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b49_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b49_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b49_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b49_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b49_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b49_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b49_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b49_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b49_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b49_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b49_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b49_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b49_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b49_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b49_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b49_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b49_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b49_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b49_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b49_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b49_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b49_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b49_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b49_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b49_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b49_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b49_c2_s37_use_e2_exclude_c2_s37 = direct_out_b49_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b49_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b49_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b49_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b49_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b49_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b49_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b49_c4_s1_use_e4_exclude_c4_s1;
wire blk50_r0_live = blk50_r0_token_q;
wire [1:0] blk50_commit = {1'd0, blk50_r0_live};
wire blk51_r0_live = blk51_r0_token_q;
wire blk52_r0_live = blk52_r0_token_q;
wire [1:0] blk52_commit = {1'd0, blk52_r0_live};
wire direct_out_b52_c0_s2_use_e0_exclude_c0_s2;
wire blk54_r0_live = blk54_r0_token_q;
wire blk54_r0_c0_active = (blk54_r0_live & (!scalar_stage_r0[0]));
wire blk54_r0_c1_active = (blk54_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk54_r0_c0_commit;
wire blk54_c1_branch_use_e1;
wire blk55_r0_live = blk55_r0_token_q;
wire blk55_r0_c0_active = (blk55_r0_live & (!(|scalar_stage_r0)));
wire blk55_r0_c1_active = (blk55_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk55_r0_c2_active = (blk55_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk55_r0_c3_active = (blk55_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk55_r0_c4_active = (blk55_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk55_r0_c5_active = (blk55_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk55_r0_c6_active = (blk55_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk55_r0_c7_active = (blk55_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk55_r0_c0_commit = (blk55_r0_c0_active & stream_pin_endpoint1_available);
wire blk55_r0_c1_commit = (blk55_r0_c1_active & stream_pin_endpoint1_available);
wire blk55_r0_c2_commit = (blk55_r0_c2_active & stream_pin_endpoint1_available);
wire blk55_r0_c3_commit = (blk55_r0_c3_active & stream_pin_endpoint1_available);
wire blk55_r0_c4_commit = (blk55_r0_c4_active & stream_pin_endpoint1_available);
wire blk55_r0_c5_commit = (blk55_r0_c5_active & stream_pin_endpoint1_available);
wire blk55_r0_c6_commit = (blk55_r0_c6_active & stream_pin_endpoint1_available);
wire blk55_r0_c7_commit = (blk55_r0_c7_active & stream_pin_endpoint1_available);
wire blk55_r0_step = ((((((((blk55_r0_live & ((!blk55_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk55_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk55_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk55_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk55_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk55_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk55_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk55_r0_c7_active) | stream_pin_endpoint1_available));
wire blk56_r0_live = blk56_r0_token_q;
wire blk56_r0_c0_active = (blk56_r0_live & (!(|scalar_stage_r0)));
wire blk56_r0_c1_active = (blk56_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk56_r0_c2_active = (blk56_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk56_r0_c3_active = (blk56_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk56_r0_c4_active = (blk56_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk56_r0_c5_active = (blk56_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk56_r0_c6_active = (blk56_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk56_commit = {blk56_r0_c6_active, blk56_r0_c5_active, blk56_r0_c4_active, blk56_r0_c3_active, blk56_r0_c2_active, blk56_r0_c1_active, blk56_r0_c0_active};
wire [7:0] direct_out_b56_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b56_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b56_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b56_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b56_c2_s2_use_e2_exclude_c2_s2 = direct_out_b56_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b56_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b56_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b56_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b56_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b56_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b56_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b56_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b56_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b56_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b56_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b56_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b56_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b56_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b56_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b56_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b56_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b56_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b56_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b56_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b56_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b56_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b56_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b56_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b56_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b56_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b56_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b56_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b56_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b56_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b56_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b56_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b56_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b56_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b56_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b56_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b56_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b56_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b56_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b56_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b56_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b56_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b56_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b56_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b56_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b56_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b56_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b56_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b56_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b56_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b56_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b56_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b56_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b56_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b56_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b56_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b56_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b56_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b56_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b56_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b56_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b56_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b56_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b56_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b56_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b56_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b56_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b56_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b56_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b56_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b56_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b56_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b56_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b56_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b56_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b56_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b56_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b56_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b56_c2_s37_use_e2_exclude_c2_s37 = direct_out_b56_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b56_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b56_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b56_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b56_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b56_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b56_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b56_c4_s1_use_e4_exclude_c4_s1;
wire blk57_r0_live = blk57_r0_token_q;
wire [1:0] blk57_commit = {1'd0, blk57_r0_live};
wire blk58_r0_live = blk58_r0_token_q;
wire blk59_r0_live = blk59_r0_token_q;
wire [1:0] blk59_commit = {1'd0, blk59_r0_live};
wire direct_out_b59_c0_s2_use_e0_exclude_c0_s2;
wire blk61_r0_live = blk61_r0_token_q;
wire blk61_r0_c0_active = (blk61_r0_live & (!scalar_stage_r0[0]));
wire blk61_r0_c1_active = (blk61_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk61_r0_c0_commit;
wire blk61_c1_branch_use_e1;
wire blk62_r0_live = blk62_r0_token_q;
wire blk62_r0_c0_active = (blk62_r0_live & (!(|scalar_stage_r0)));
wire blk62_r0_c1_active = (blk62_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk62_r0_c2_active = (blk62_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk62_r0_c3_active = (blk62_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk62_r0_c4_active = (blk62_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk62_r0_c5_active = (blk62_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk62_r0_c6_active = (blk62_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk62_r0_c7_active = (blk62_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk62_r0_c0_commit = (blk62_r0_c0_active & stream_pin_endpoint1_available);
wire blk62_r0_c1_commit = (blk62_r0_c1_active & stream_pin_endpoint1_available);
wire blk62_r0_c2_commit = (blk62_r0_c2_active & stream_pin_endpoint1_available);
wire blk62_r0_c3_commit = (blk62_r0_c3_active & stream_pin_endpoint1_available);
wire blk62_r0_c4_commit = (blk62_r0_c4_active & stream_pin_endpoint1_available);
wire blk62_r0_c5_commit = (blk62_r0_c5_active & stream_pin_endpoint1_available);
wire blk62_r0_c6_commit = (blk62_r0_c6_active & stream_pin_endpoint1_available);
wire blk62_r0_c7_commit = (blk62_r0_c7_active & stream_pin_endpoint1_available);
wire blk62_r0_step = ((((((((blk62_r0_live & ((!blk62_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk62_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk62_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk62_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk62_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk62_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk62_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk62_r0_c7_active) | stream_pin_endpoint1_available));
wire blk63_r0_live = blk63_r0_token_q;
wire blk63_r0_c0_active = (blk63_r0_live & (!(|scalar_stage_r0)));
wire blk63_r0_c1_active = (blk63_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk63_r0_c2_active = (blk63_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk63_r0_c3_active = (blk63_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk63_r0_c4_active = (blk63_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk63_r0_c5_active = (blk63_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk63_r0_c6_active = (blk63_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk63_commit = {blk63_r0_c6_active, blk63_r0_c5_active, blk63_r0_c4_active, blk63_r0_c3_active, blk63_r0_c2_active, blk63_r0_c1_active, blk63_r0_c0_active};
wire [7:0] direct_out_b63_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b63_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b63_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b63_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b63_c2_s2_use_e2_exclude_c2_s2 = direct_out_b63_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b63_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b63_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b63_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b63_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b63_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b63_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b63_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b63_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b63_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b63_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b63_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b63_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b63_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b63_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b63_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b63_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b63_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b63_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b63_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b63_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b63_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b63_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b63_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b63_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b63_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b63_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b63_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b63_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b63_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b63_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b63_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b63_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b63_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b63_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b63_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b63_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b63_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b63_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b63_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b63_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b63_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b63_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b63_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b63_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b63_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b63_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b63_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b63_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b63_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b63_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b63_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b63_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b63_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b63_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b63_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b63_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b63_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b63_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b63_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b63_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b63_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b63_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b63_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b63_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b63_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b63_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b63_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b63_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b63_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b63_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b63_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b63_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b63_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b63_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b63_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b63_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b63_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b63_c2_s37_use_e2_exclude_c2_s37 = direct_out_b63_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b63_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b63_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b63_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b63_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b63_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b63_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b63_c4_s1_use_e4_exclude_c4_s1;
wire blk64_r0_live = blk64_r0_token_q;
wire [1:0] blk64_commit = {1'd0, blk64_r0_live};
wire blk65_r0_live = blk65_r0_token_q;
wire blk66_r0_live = blk66_r0_token_q;
wire [3:0] initial_r4109_read;
wire blk66_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, initial_r4109_read}) != $unsigned(32'd8));
wire blk67_r0_live = blk67_r0_token_q;
wire [1:0] blk67_commit = {1'd0, blk67_r0_live};
wire blk69_r0_live = blk69_r0_token_q;
wire direct_out_b69_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b69_c0_s2_use_e0_exclude_c0_s2 = (!direct_out_b69_c0_s1_use_e0_exclude_c0_s1);
wire blk70_r0_live = blk70_r0_token_q;
wire blk70_r0_c0_active = (blk70_r0_live & (!(|scalar_stage_r0)));
wire blk70_r0_c1_active = (blk70_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk70_r0_c2_active = (blk70_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk70_r0_c3_active = (blk70_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk70_r0_c4_active = (blk70_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk70_r0_c5_active = (blk70_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk70_r0_c6_active = (blk70_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk70_r0_c7_active = (blk70_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk70_r0_c8_active = (blk70_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire blk70_r0_c0_commit;
wire blk70_r0_c1_commit;
wire blk70_r0_c2_commit;
wire blk70_r0_c3_commit;
wire blk70_r0_c4_commit;
wire blk70_r0_c5_commit;
wire blk70_r0_c6_commit;
wire blk70_r0_c7_commit;
wire [8:0] blk70_commit = {blk70_r0_c8_active, blk70_r0_c7_commit, blk70_r0_c6_commit, blk70_r0_c5_commit, blk70_r0_c4_commit, blk70_r0_c3_commit, blk70_r0_c2_commit, blk70_r0_c1_commit, blk70_r0_c0_commit};
wire blk70_c7_branch_use_e7;
wire blk71_r0_live = blk71_r0_token_q;
wire blk71_c0_branch_use_e0;
wire blk71_c0_branch_1t_use_e0;
wire blk71_c0_branch_1f_use_e0;
wire blk71_c0_branch_0f_use_e0;
wire blk71_c0_branch_2t_use_e0;
wire blk71_c0_branch_2f_use_e0;
wire blk71_c0_branch_3t_use_e0;
wire blk71_c0_branch_3f_use_e0;
wire blk75_r0_live = blk75_r0_token_q;
wire blk75_c0_branch_use_e0;
wire blk75_c0_branch_0f_use_e0;
wire blk75_c0_branch_1t_use_e0;
wire blk75_c0_branch_1f_use_e0;
wire blk77_r0_live = blk77_r0_token_q;
wire blk77_c0_branch_use_e0;
wire blk77_c0_branch_1t_use_e0;
wire blk77_c0_branch_1f_use_e0;
wire blk77_c0_branch_0f_use_e0;
wire blk77_c0_branch_2t_use_e0;
wire blk77_c0_branch_2f_use_e0;
wire blk77_c0_branch_3t_use_e0;
wire blk77_c0_branch_3f_use_e0;
wire blk81_r0_live = blk81_r0_token_q;
wire blk81_c0_branch_use_e0;
wire blk81_c0_branch_0f_use_e0;
wire blk81_c0_branch_1t_use_e0;
wire blk81_c0_branch_1f_use_e0;
wire blk86_r0_live = blk86_r0_token_q;
wire blk86_r0_c0_active = (blk86_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk86_r0_c1_active = (blk86_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk86_r0_c2_active = (blk86_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk86_r0_c3_active = (blk86_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [3:0] blk86_commit = {blk86_r0_c3_active, blk86_r0_c2_active, blk86_r0_c1_active, blk86_r0_c0_active};
wire [31:0] direct_out_b86_c1_s0_use_e1_exclude_c1_s0;
wire direct_out_b86_c1_s1_use_e1_exclude_c1_s1 = (!(|direct_out_b86_c1_s0_use_e1_exclude_c1_s0));
wire blk91_r0_live = blk91_r0_token_q;
wire [3:0] direct_out_b91_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b91_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{28{1'b0}}, direct_out_b91_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd4));
wire [2:0] direct_out_b91_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b91_c0_s1_use_e0_exclude_c0_s1 ? 3'd6 : 3'd0);
wire [31:0] direct_out_b91_c0_s3_use_e0_exclude_c0_s3;
wire [7:0] direct_out_b91_c0_s4_use_e0_exclude_c0_s4 = direct_out_b91_c0_s3_use_e0_exclude_c0_s3[7:0];
wire [2:0] direct_out_b91_c0_s5_use_e0_exclude_c0_s5 = direct_out_b91_c0_s4_use_e0_exclude_c0_s4[2:0];
wire direct_out_b91_c0_s7_use_e0_exclude_c0_s7 = ($unsigned({{28{1'b0}}, direct_out_b91_c0_s0_use_e0_exclude_c0_s0}) < $unsigned(32'd6));
wire [7:0] direct_out_b91_c0_s8_use_e0_exclude_c0_s8;
wire [7:0] direct_out_b91_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b91_c0_s8_use_e0_exclude_c0_s8 | 8'd1);
wire blk95_r0_live = blk95_r0_token_q;
wire [1:0] blk95_commit = {1'd0, blk95_r0_live};
wire [7:0] direct_out_b95_c0_s0_use_e0_exclude_c0_s0;
wire [27:0] direct_out_b95_c0_s1_use_e0_exclude_c0_s1;
wire [3:0] direct_out_b95_c0_s2_use_e0_exclude_c0_s2 = direct_out_b95_c0_s1_use_e0_exclude_c0_s1[3:0];
wire direct_out_b95_c0_s3_use_e0_exclude_c0_s3 = ($unsigned(32'd95) < $unsigned({{24{1'b0}}, direct_out_b95_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b95_c0_s4_use_e0_exclude_c0_s4;
wire [31:0] direct_out_b95_c0_s5_use_e0_exclude_c0_s5 = ({{31{1'b0}}, direct_out_b95_c0_s4_use_e0_exclude_c0_s4} | {{31{1'b0}}, direct_out_b95_c0_s3_use_e0_exclude_c0_s3});
wire direct_out_b95_c0_s6_use_e0_exclude_c0_s6;
wire [31:0] direct_out_b95_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b95_c0_s5_use_e0_exclude_c0_s5 | {{31{1'b0}}, direct_out_b95_c0_s6_use_e0_exclude_c0_s6});
wire blk95_c0_branch_use_e0 = (|direct_out_b95_c0_s7_use_e0_exclude_c0_s7);
wire blk96_r0_live = blk96_r0_token_q;
wire [1:0] blk96_commit = {1'd0, blk96_r0_live};
wire direct_out_b96_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b96_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b96_c0_s0_use_e0_exclude_c0_s0 ? 7'd6 : 7'd64);
wire [28:0] direct_out_b96_c0_s2_use_e0_exclude_c0_s2;
wire [2:0] direct_out_b96_c0_s3_use_e0_exclude_c0_s3 = direct_out_b96_c0_s2_use_e0_exclude_c0_s2[2:0];
wire direct_out_b96_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{29{1'b0}}, direct_out_b96_c0_s3_use_e0_exclude_c0_s3}) == $unsigned(32'd7));
wire blk97_r0_live = blk97_r0_token_q;
wire [7:0] direct_out_b97_c0_s0_use_e0_exclude_c0_s0;
wire [2:0] direct_out_b97_c0_s1_use_e0_exclude_c0_s1 = direct_out_b97_c0_s0_use_e0_exclude_c0_s0[2:0];
wire blk98_r0_live = blk98_r0_token_q;
wire blk98_r0_c0_active = (blk98_r0_live & (!(|scalar_stage_r0)));
wire blk98_r0_c1_active = (blk98_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk98_r0_c2_active = (blk98_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk98_r0_c3_active = (blk98_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk98_r0_c4_active = (blk98_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk98_r0_c5_active = (blk98_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk98_r0_c6_active = (blk98_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk98_r0_c7_active = (blk98_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire [7:0] blk98_commit = {blk98_r0_c7_active, blk98_r0_c6_active, blk98_r0_c5_active, blk98_r0_c4_active, blk98_r0_c3_active, blk98_r0_c2_active, blk98_r0_c1_active, blk98_r0_c0_active};
wire [2:0] direct_out_b98_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b98_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire direct_out_b98_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [4:0] direct_out_b98_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b98_c0_s3_use_e0_exclude_c0_s3 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b98_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b98_c0_s4_use_e0_exclude_c0_s4 ? 6'd44 : {{1{1'b0}}, direct_out_b98_c0_s5_use_e0_exclude_c0_s5});
wire direct_out_b98_c0_s7_use_e0_exclude_c0_s7 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [6:0] direct_out_b98_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b98_c0_s7_use_e0_exclude_c0_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b98_c0_s6_use_e0_exclude_c0_s6});
wire direct_out_b98_c0_s9_use_e0_exclude_c0_s9 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [6:0] direct_out_b98_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b98_c0_s9_use_e0_exclude_c0_s9 ? 7'd88 : direct_out_b98_c0_s8_use_e0_exclude_c0_s8);
wire direct_out_b98_c0_s11_use_e0_exclude_c0_s11 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [6:0] direct_out_b98_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b98_c0_s11_use_e0_exclude_c0_s11 ? 7'd110 : direct_out_b98_c0_s10_use_e0_exclude_c0_s10);
wire direct_out_b98_c0_s13_use_e0_exclude_c0_s13 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [7:0] direct_out_b98_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b98_c0_s13_use_e0_exclude_c0_s13 ? 8'd132 : {{1{1'b0}}, direct_out_b98_c0_s12_use_e0_exclude_c0_s12});
wire [7:0] direct_out_b98_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b98_c0_s14_use_e0_exclude_c0_s14 + 8'd4);
wire [6:0] direct_out_b98_c0_s17_use_e0_exclude_c0_s17 = ({{1{1'b0}}, direct_out_b98_c0_s15_use_e0_exclude_c0_s15} >> 1);
wire direct_out_b98_c0_s19_use_e0_exclude_c0_s19 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd1));
wire [5:0] direct_out_b98_c0_s20_use_e0_exclude_c0_s20 = (direct_out_b98_c0_s19_use_e0_exclude_c0_s19 ? 6'd44 : 6'd0);
wire direct_out_b98_c0_s21_use_e0_exclude_c0_s21 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd2));
wire [6:0] direct_out_b98_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b98_c0_s21_use_e0_exclude_c0_s21 ? 7'd88 : {{1{1'b0}}, direct_out_b98_c0_s20_use_e0_exclude_c0_s20});
wire direct_out_b98_c0_s23_use_e0_exclude_c0_s23 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd3));
wire [7:0] direct_out_b98_c0_s24_use_e0_exclude_c0_s24 = (direct_out_b98_c0_s23_use_e0_exclude_c0_s23 ? 8'd132 : {{1{1'b0}}, direct_out_b98_c0_s22_use_e0_exclude_c0_s22});
wire direct_out_b98_c0_s25_use_e0_exclude_c0_s25 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd4));
wire [7:0] direct_out_b98_c0_s26_use_e0_exclude_c0_s26 = (direct_out_b98_c0_s25_use_e0_exclude_c0_s25 ? 8'd176 : direct_out_b98_c0_s24_use_e0_exclude_c0_s24);
wire direct_out_b98_c0_s27_use_e0_exclude_c0_s27 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire [7:0] direct_out_b98_c0_s28_use_e0_exclude_c0_s28 = (direct_out_b98_c0_s27_use_e0_exclude_c0_s27 ? 8'd220 : direct_out_b98_c0_s26_use_e0_exclude_c0_s26);
wire direct_out_b98_c0_s29_use_e0_exclude_c0_s29 = ($unsigned({{29{1'b0}}, direct_out_b98_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire [8:0] direct_out_b98_c0_s30_use_e0_exclude_c0_s30 = (direct_out_b98_c0_s29_use_e0_exclude_c0_s29 ? 9'd264 : {{1{1'b0}}, direct_out_b98_c0_s28_use_e0_exclude_c0_s28});
wire [20:0] direct_out_b98_c3_s1_use_e3_exclude_c3_s1;
wire [15:0] direct_out_b98_c3_s2_use_e3_exclude_c3_s2 = direct_out_b98_c3_s1_use_e3_exclude_c3_s1[15:0];
wire direct_out_b98_c3_s3_use_e3_exclude_c3_s3 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd1));
wire direct_out_b98_c3_s4_use_e3_exclude_c3_s4 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd2));
wire [4:0] direct_out_b98_c3_s5_use_e3_exclude_c3_s5 = (direct_out_b98_c3_s3_use_e3_exclude_c3_s3 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b98_c3_s6_use_e3_exclude_c3_s6 = (direct_out_b98_c3_s4_use_e3_exclude_c3_s4 ? 6'd44 : {{1{1'b0}}, direct_out_b98_c3_s5_use_e3_exclude_c3_s5});
wire direct_out_b98_c3_s7_use_e3_exclude_c3_s7 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b98_c3_s8_use_e3_exclude_c3_s8 = (direct_out_b98_c3_s7_use_e3_exclude_c3_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b98_c3_s6_use_e3_exclude_c3_s6});
wire direct_out_b98_c3_s9_use_e3_exclude_c3_s9 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b98_c3_s10_use_e3_exclude_c3_s10 = (direct_out_b98_c3_s9_use_e3_exclude_c3_s9 ? 7'd88 : direct_out_b98_c3_s8_use_e3_exclude_c3_s8);
wire direct_out_b98_c3_s11_use_e3_exclude_c3_s11 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b98_c3_s12_use_e3_exclude_c3_s12 = (direct_out_b98_c3_s11_use_e3_exclude_c3_s11 ? 7'd110 : direct_out_b98_c3_s10_use_e3_exclude_c3_s10);
wire direct_out_b98_c3_s13_use_e3_exclude_c3_s13 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b98_c3_s14_use_e3_exclude_c3_s14 = (direct_out_b98_c3_s13_use_e3_exclude_c3_s13 ? 8'd132 : {{1{1'b0}}, direct_out_b98_c3_s12_use_e3_exclude_c3_s12});
wire direct_out_b98_c3_s15_use_e3_exclude_c3_s15 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b98_c3_s16_use_e3_exclude_c3_s16 = (direct_out_b98_c3_s15_use_e3_exclude_c3_s15 ? 8'd154 : direct_out_b98_c3_s14_use_e3_exclude_c3_s14);
wire direct_out_b98_c3_s17_use_e3_exclude_c3_s17 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b98_c3_s18_use_e3_exclude_c3_s18 = (direct_out_b98_c3_s17_use_e3_exclude_c3_s17 ? 8'd176 : direct_out_b98_c3_s16_use_e3_exclude_c3_s16);
wire direct_out_b98_c3_s19_use_e3_exclude_c3_s19 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b98_c3_s20_use_e3_exclude_c3_s20 = (direct_out_b98_c3_s19_use_e3_exclude_c3_s19 ? 8'd198 : direct_out_b98_c3_s18_use_e3_exclude_c3_s18);
wire direct_out_b98_c3_s21_use_e3_exclude_c3_s21 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b98_c3_s22_use_e3_exclude_c3_s22 = (direct_out_b98_c3_s21_use_e3_exclude_c3_s21 ? 8'd220 : direct_out_b98_c3_s20_use_e3_exclude_c3_s20);
wire direct_out_b98_c3_s23_use_e3_exclude_c3_s23 = ($unsigned({{24{(($signed(direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b98_c3_s2_use_e3_exclude_c3_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b98_c3_s24_use_e3_exclude_c3_s24 = (direct_out_b98_c3_s23_use_e3_exclude_c3_s23 ? 8'd242 : direct_out_b98_c3_s22_use_e3_exclude_c3_s22);
wire [7:0] direct_out_b98_c3_s25_use_e3_exclude_c3_s25;
wire [6:0] direct_out_b98_c3_s26_use_e3_exclude_c3_s26 = direct_out_b98_c3_s25_use_e3_exclude_c3_s25[6:0];
wire [7:0] direct_out_b98_c3_s27_use_e3_exclude_c3_s27 = ({{1{1'b0}}, direct_out_b98_c3_s26_use_e3_exclude_c3_s26} << 1);
wire [9:0] direct_out_b98_c3_s28_use_e3_exclude_c3_s28;
wire [9:0] direct_out_b98_c4_s1_use_e4_exclude_c4_s1;
wire [31:0] direct_out_b98_c5_s0_use_e5_exclude_c5_s0;
wire direct_out_b98_c5_s1_use_e5_exclude_c5_s1 = (!(|direct_out_b98_c5_s0_use_e5_exclude_c5_s0));
wire blk100_r0_live = blk100_r0_token_q;
wire [1:0] blk100_commit = {1'd0, blk100_r0_live};
wire direct_out_b100_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint2_offer_credit);
wire blk101_r0_live = blk101_r0_token_q;
wire blk101_r0_c0_commit = (blk101_r0_live & stream_pin_endpoint2_available);
wire blk102_r0_live = blk102_r0_token_q;
wire direct_out_b102_c0_s0_use_e0_exclude_c0_s0;
wire [31:0] direct_out_b102_c0_s1_use_e0_exclude_c0_s1 = ({{31{1'b0}}, direct_out_b102_c0_s0_use_e0_exclude_c0_s0} ^ 32'd1);
wire direct_out_b102_c0_s2_use_e0_exclude_c0_s2;
wire [31:0] direct_out_b102_c0_s3_use_e0_exclude_c0_s3 = ({{31{1'b0}}, direct_out_b102_c0_s2_use_e0_exclude_c0_s2} | direct_out_b102_c0_s1_use_e0_exclude_c0_s1);
wire blk102_c0_branch_use_e0 = (|direct_out_b102_c0_s3_use_e0_exclude_c0_s3);
wire blk103_r0_live = blk103_r0_token_q;
wire [1:0] blk103_commit = {1'd0, blk103_r0_live};
wire direct_out_b103_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint13_peer);
wire blk104_r0_live = blk104_r0_token_q;
wire blk105_r0_live = blk105_r0_token_q;
wire [1:0] direct_out_b105_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b105_c0_s2_use_e0_exclude_c0_s2 = (!(|{{30{1'b0}}, direct_out_b105_c0_s0_use_e0_exclude_c0_s0}));
wire blk106_r0_live = blk106_r0_token_q;
wire [1:0] blk106_commit = {1'd0, blk106_r0_live};
wire direct_out_b106_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint3_offer_credit);
wire blk107_r0_live = blk107_r0_token_q;
wire blk107_r0_c0_commit = (blk107_r0_live & stream_pin_endpoint3_available);
wire blk108_r0_live = blk108_r0_token_q;
wire [1:0] direct_out_b108_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b108_c0_s2_use_e0_exclude_c0_s2 = (!(|{{30{1'b0}}, direct_out_b108_c0_s0_use_e0_exclude_c0_s0}));
wire [7:0] direct_out_b108_c0_s3_use_e0_exclude_c0_s3;
wire [30:0] direct_out_b108_c0_s4_use_e0_exclude_c0_s4 = ({{23{1'b0}}, direct_out_b108_c0_s3_use_e0_exclude_c0_s3} >> 1);
wire direct_out_b108_c0_s5_use_e0_exclude_c0_s5 = direct_out_b108_c0_s4_use_e0_exclude_c0_s4[0];
wire [31:0] direct_out_b108_c0_s6_use_e0_exclude_c0_s6 = ({{31{1'b0}}, direct_out_b108_c0_s2_use_e0_exclude_c0_s2} | {{31{1'b0}}, direct_out_b108_c0_s5_use_e0_exclude_c0_s5});
wire blk108_c0_branch_use_e0 = (|direct_out_b108_c0_s6_use_e0_exclude_c0_s6);
wire blk109_r0_live = blk109_r0_token_q;
wire [1:0] blk109_commit = {1'd0, blk109_r0_live};
wire direct_out_b109_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint14_peer);
wire blk110_r0_live = blk110_r0_token_q;
wire blk111_r0_live = blk111_r0_token_q;
wire [2:0] direct_out_b111_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b111_c0_s2_use_e0_exclude_c0_s2 = (!(|{{29{1'b0}}, direct_out_b111_c0_s0_use_e0_exclude_c0_s0}));
wire blk112_r0_live = blk112_r0_token_q;
wire [1:0] blk112_commit = {1'd0, blk112_r0_live};
wire direct_out_b112_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint4_offer_credit);
wire blk113_r0_live = blk113_r0_token_q;
wire blk113_r0_c0_commit = (blk113_r0_live & stream_pin_endpoint4_available);
wire blk114_r0_live = blk114_r0_token_q;
wire [2:0] direct_out_b114_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b114_c0_s2_use_e0_exclude_c0_s2 = (!(|{{29{1'b0}}, direct_out_b114_c0_s0_use_e0_exclude_c0_s0}));
wire [7:0] direct_out_b114_c0_s3_use_e0_exclude_c0_s3;
wire [29:0] direct_out_b114_c0_s4_use_e0_exclude_c0_s4 = ({{22{1'b0}}, direct_out_b114_c0_s3_use_e0_exclude_c0_s3} >> 2);
wire direct_out_b114_c0_s5_use_e0_exclude_c0_s5 = direct_out_b114_c0_s4_use_e0_exclude_c0_s4[0];
wire [31:0] direct_out_b114_c0_s6_use_e0_exclude_c0_s6 = ({{31{1'b0}}, direct_out_b114_c0_s2_use_e0_exclude_c0_s2} | {{31{1'b0}}, direct_out_b114_c0_s5_use_e0_exclude_c0_s5});
wire blk114_c0_branch_use_e0 = (|direct_out_b114_c0_s6_use_e0_exclude_c0_s6);
wire blk115_r0_live = blk115_r0_token_q;
wire [1:0] blk115_commit = {1'd0, blk115_r0_live};
wire direct_out_b115_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint15_peer);
wire blk116_r0_live = blk116_r0_token_q;
wire blk117_r0_live = blk117_r0_token_q;
wire [3:0] direct_out_b117_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b117_c0_s2_use_e0_exclude_c0_s2 = (!(|{{28{1'b0}}, direct_out_b117_c0_s0_use_e0_exclude_c0_s0}));
wire blk118_r0_live = blk118_r0_token_q;
wire [1:0] blk118_commit = {1'd0, blk118_r0_live};
wire direct_out_b118_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint5_offer_credit);
wire blk119_r0_live = blk119_r0_token_q;
wire blk119_r0_c0_commit = (blk119_r0_live & stream_pin_endpoint5_available);
wire blk120_r0_live = blk120_r0_token_q;
wire [3:0] direct_out_b120_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b120_c0_s2_use_e0_exclude_c0_s2 = (!(|{{28{1'b0}}, direct_out_b120_c0_s0_use_e0_exclude_c0_s0}));
wire [7:0] direct_out_b120_c0_s3_use_e0_exclude_c0_s3;
wire [28:0] direct_out_b120_c0_s4_use_e0_exclude_c0_s4 = ({{21{1'b0}}, direct_out_b120_c0_s3_use_e0_exclude_c0_s3} >> 3);
wire direct_out_b120_c0_s5_use_e0_exclude_c0_s5 = direct_out_b120_c0_s4_use_e0_exclude_c0_s4[0];
wire [31:0] direct_out_b120_c0_s6_use_e0_exclude_c0_s6 = ({{31{1'b0}}, direct_out_b120_c0_s2_use_e0_exclude_c0_s2} | {{31{1'b0}}, direct_out_b120_c0_s5_use_e0_exclude_c0_s5});
wire blk120_c0_branch_use_e0 = (|direct_out_b120_c0_s6_use_e0_exclude_c0_s6);
wire blk121_r0_live = blk121_r0_token_q;
wire [1:0] blk121_commit = {1'd0, blk121_r0_live};
wire direct_out_b121_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint7_peer);
wire blk122_r0_live = blk122_r0_token_q;
wire blk123_r0_live = blk123_r0_token_q;
wire [4:0] direct_out_b123_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b123_c0_s2_use_e0_exclude_c0_s2 = (!(|{{27{1'b0}}, direct_out_b123_c0_s0_use_e0_exclude_c0_s0}));
wire blk124_r0_live = blk124_r0_token_q;
wire [1:0] blk124_commit = {1'd0, blk124_r0_live};
wire direct_out_b124_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint6_offer_credit);
wire blk125_r0_live = blk125_r0_token_q;
wire blk125_r0_c0_commit = (blk125_r0_live & stream_pin_endpoint6_available);
wire blk126_r0_live = blk126_r0_token_q;
wire [4:0] direct_out_b126_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b126_c0_s2_use_e0_exclude_c0_s2 = (!(|{{27{1'b0}}, direct_out_b126_c0_s0_use_e0_exclude_c0_s0}));
wire [7:0] direct_out_b126_c0_s3_use_e0_exclude_c0_s3;
wire [27:0] direct_out_b126_c0_s4_use_e0_exclude_c0_s4 = ({{20{1'b0}}, direct_out_b126_c0_s3_use_e0_exclude_c0_s3} >> 4);
wire direct_out_b126_c0_s5_use_e0_exclude_c0_s5 = direct_out_b126_c0_s4_use_e0_exclude_c0_s4[0];
wire [31:0] direct_out_b126_c0_s6_use_e0_exclude_c0_s6 = ({{31{1'b0}}, direct_out_b126_c0_s2_use_e0_exclude_c0_s2} | {{31{1'b0}}, direct_out_b126_c0_s5_use_e0_exclude_c0_s5});
wire blk126_c0_branch_use_e0 = (|direct_out_b126_c0_s6_use_e0_exclude_c0_s6);
wire blk127_r0_live = blk127_r0_token_q;
wire [1:0] blk127_commit = {1'd0, blk127_r0_live};
wire blk128_r0_live = blk128_r0_token_q;
wire blk129_r0_live = blk129_r0_token_q;
wire blk130_r0_live = blk130_r0_token_q;
wire [1:0] blk130_commit = {1'd0, blk130_r0_live};
wire [31:0] direct_out_b130_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b130_c0_s1_use_e0_exclude_c0_s1 = direct_out_b130_c0_s0_use_e0_exclude_c0_s0[7:0];
wire direct_out_b130_c0_s2_use_e0_exclude_c0_s2 = (|{{24{1'b0}}, direct_out_b130_c0_s1_use_e0_exclude_c0_s1});
wire blk131_r0_live = blk131_r0_token_q;
wire blk131_c0_branch_use_e0;
wire blk132_r0_live = blk132_r0_token_q;
wire blk132_c0_branch_use_e0;
wire blk132_c0_branch_0f_use_e0;
wire blk132_c0_branch_1t_use_e0;
wire blk132_c0_branch_1f_use_e0;
wire blk135_r0_live = blk135_r0_token_q;
wire blk135_c0_branch_use_e0;
wire blk137_r0_live = blk137_r0_token_q;
wire blk137_c0_branch_use_e0;
wire blk138_r0_live = blk138_r0_token_q;
wire blk138_c0_branch_use_e0;
wire blk140_r0_live = blk140_r0_token_q;
wire blk140_c0_branch_use_e0;
wire blk141_r0_live = blk141_r0_token_q;
wire blk143_r0_live = blk143_r0_token_q;
wire [31:0] direct_out_b143_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b143_c0_s1_use_e0_exclude_c0_s1 = (!(|direct_out_b143_c0_s0_use_e0_exclude_c0_s0));
wire blk144_r0_live = blk144_r0_token_q;
wire blk144_r0_c0_active = (blk144_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk144_r0_c1_active = (blk144_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd1)));
wire blk144_r0_c2_active = (blk144_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire [2:0] blk144_commit = {blk144_r0_c2_active, blk144_r0_c1_active, blk144_r0_c0_active};
wire blk148_r0_live = blk148_r0_token_q;
wire [3:0] direct_out_b148_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b148_c0_s1_use_e0_exclude_c0_s1 = ({{4{1'b0}}, direct_out_b148_c0_s0_use_e0_exclude_c0_s0} << 4);
wire blk149_r0_live = blk149_r0_token_q;
wire blk149_c0_branch_use_e0;
wire blk150_r0_live = blk150_r0_token_q;
wire [1:0] blk150_commit = {1'd0, blk150_r0_live};
wire direct_out_b150_c0_s2_use_e0_exclude_c0_s2;
wire blk152_r0_live = blk152_r0_token_q;
wire blk153_r0_live = blk153_r0_token_q;
wire [1:0] blk153_commit = {1'd0, blk153_r0_live};
wire direct_out_b153_c0_s2_use_e0_exclude_c0_s2;
wire blk155_decision_last_active;
wire blk155_admission_first = blk155_admission_first_q;
wire blk155_token_last_token_s0_value = (blk155_token_last_token_s0 | blk155_decision_last_active);
wire blk155_r0_admit;
wire blk155_r0_drain_last = blk155_token_last_token_s2;
wire blk155_r0_live = blk155_r0_token_q;
wire blk155_r0_c1_active = (blk155_r0_live & (($unsigned(blk155_phase_q) == $unsigned(1'd1)) & (((blk155_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk155_r0_c2_active = (blk155_r0_live & ((!blk155_phase_q) & (((blk155_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk155_r0_c3_active = (blk155_r0_live & (($unsigned(blk155_phase_q) == $unsigned(1'd1)) & (((blk155_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk155_r0_c4_active = (blk155_r0_live & ((!blk155_phase_q) & (((blk155_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk155_r0_c5_active = (blk155_r0_live & (($unsigned(blk155_phase_q) == $unsigned(1'd1)) & (((blk155_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk155_r0_c6_active = (blk155_r0_live & ((!blk155_phase_q) & (((blk155_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk155_c0_execute = (blk155_r0_live & (!blk155_phase_q));
wire blk155_r0_c0_selected = (blk155_r0_admit & blk155_r0_live);
wire blk155_r0_c1_selected = (blk155_r0_c1_active & blk155_r0_live);
wire blk155_r0_c2_selected = (blk155_r0_c2_active & blk155_r0_live);
wire blk155_r0_c3_selected = (blk155_r0_c3_active & blk155_r0_live);
wire blk155_r0_c4_selected = (blk155_r0_c4_active & blk155_r0_live);
wire blk155_c5_token_last = blk155_token_last_token_s2;
wire blk155_r0_c5_selected = (blk155_r0_c5_active & blk155_r0_live);
wire blk155_r0_c6_selected = (blk155_r0_c6_active & blk155_r0_live);
wire [6:0] blk155_commit = {blk155_r0_c6_selected, blk155_r0_c5_selected, blk155_r0_c4_selected, blk155_r0_c3_selected, blk155_r0_c2_selected, blk155_r0_c1_selected, blk155_r0_c0_selected};
wire [6:0] direct_out_b155_c0_s2_use_e0_exclude_c0_s2;
wire [20:0] direct_out_b155_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b155_c2_s2_use_e2_exclude_c2_s2 = direct_out_b155_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b155_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b155_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b155_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b155_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b155_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b155_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b155_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b155_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b155_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b155_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b155_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b155_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b155_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b155_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b155_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b155_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b155_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b155_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b155_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b155_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b155_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b155_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b155_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b155_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b155_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b155_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b155_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b155_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b155_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b155_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b155_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b155_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b155_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b155_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b155_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b155_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b155_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b155_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b155_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b155_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b155_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b155_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b155_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b155_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b155_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b155_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b155_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b155_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b155_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b155_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b155_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b155_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b155_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b155_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b155_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b155_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b155_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b155_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b155_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b155_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b155_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b155_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b155_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b155_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b155_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b155_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b155_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b155_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b155_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b155_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b155_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b155_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b155_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b155_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b155_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b155_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b155_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b155_c2_s37_use_e2_exclude_c2_s37 = direct_out_b155_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b155_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b155_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b155_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b155_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b155_c2_s38_use_e2_exclude_c2_s38});
wire [31:0] direct_out_b155_c4_s0_use_e4_exclude_c4_s0;
wire direct_out_b155_c4_s1_use_e4_exclude_c4_s1 = (!(|direct_out_b155_c4_s0_use_e4_exclude_c4_s0));
wire [9:0] direct_out_b155_c4_s3_use_e4_exclude_c4_s3;
wire [2:0] blk155_valid_next_use_e1 = ((!blk155_phase_q) ? (((blk155_valid_q & (3'd7 ^ ({{2{1'b0}}, blk155_r0_c5_selected} << 2))) << 1) | {{2{1'b0}}, blk155_r0_admit}) : (blk155_valid_q & (3'd7 ^ ({{2{1'b0}}, blk155_r0_c5_selected} << 2))));
wire blk155_phase_next_use_e1 = ((((blk155_r0_c5_selected & blk155_c5_token_last) | (!blk155_r0_live)) & (!(|blk155_valid_next_use_e1))) ? 1'd0 : (($unsigned(blk155_phase_q) == $unsigned(1'd1)) ? 1'd0 : (blk155_phase_q + 1'd1)));
wire [7:0] pipeline_b155_v5300_g0_last = pipeline_b155_v5300_g2_q;
wire blk156_decision_last_active;
wire blk156_admission_first = blk156_admission_first_q;
wire blk156_token_last_token_s0_value = (blk156_token_last_token_s0 | blk156_decision_last_active);
wire blk156_r0_admit;
wire blk156_r0_drain_last = blk156_token_last_token_s2;
wire blk156_r0_live = blk156_r0_token_q;
wire blk156_r0_c1_active = (blk156_r0_live & (($unsigned(blk156_phase_q) == $unsigned(1'd1)) & (((blk156_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk156_r0_c2_active = (blk156_r0_live & ((!blk156_phase_q) & (((blk156_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk156_r0_c3_active = (blk156_r0_live & (($unsigned(blk156_phase_q) == $unsigned(1'd1)) & (((blk156_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk156_r0_c4_active = (blk156_r0_live & ((!blk156_phase_q) & (((blk156_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk156_r0_c5_active = (blk156_r0_live & (($unsigned(blk156_phase_q) == $unsigned(1'd1)) & (((blk156_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk156_r0_c6_active = (blk156_r0_live & ((!blk156_phase_q) & (((blk156_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk156_c0_execute = (blk156_r0_live & (!blk156_phase_q));
wire blk156_r0_c0_selected = (blk156_r0_admit & blk156_r0_live);
wire blk156_r0_c1_selected = (blk156_r0_c1_active & blk156_r0_live);
wire blk156_r0_c2_selected = (blk156_r0_c2_active & blk156_r0_live);
wire blk156_r0_c3_selected = (blk156_r0_c3_active & blk156_r0_live);
wire blk156_r0_c4_selected = (blk156_r0_c4_active & blk156_r0_live);
wire blk156_c5_token_last = blk156_token_last_token_s2;
wire blk156_r0_c5_selected = (blk156_r0_c5_active & blk156_r0_live);
wire blk156_r0_c6_selected = (blk156_r0_c6_active & blk156_r0_live);
wire [6:0] blk156_commit = {blk156_r0_c6_selected, blk156_r0_c5_selected, blk156_r0_c4_selected, blk156_r0_c3_selected, blk156_r0_c2_selected, blk156_r0_c1_selected, blk156_r0_c0_selected};
wire [6:0] direct_out_b156_c0_s2_use_e0_exclude_c0_s2;
wire [20:0] direct_out_b156_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b156_c2_s2_use_e2_exclude_c2_s2 = direct_out_b156_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b156_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b156_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b156_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b156_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b156_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b156_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b156_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b156_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b156_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b156_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b156_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b156_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b156_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b156_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b156_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b156_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b156_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b156_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b156_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b156_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b156_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b156_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b156_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b156_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b156_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b156_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b156_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b156_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b156_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b156_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b156_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b156_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b156_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b156_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b156_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b156_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b156_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b156_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b156_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b156_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b156_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b156_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b156_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b156_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b156_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b156_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b156_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b156_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b156_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b156_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b156_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b156_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b156_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b156_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b156_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b156_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b156_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b156_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b156_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b156_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b156_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b156_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b156_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b156_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b156_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b156_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b156_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b156_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b156_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b156_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b156_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b156_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b156_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b156_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b156_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b156_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b156_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b156_c2_s37_use_e2_exclude_c2_s37 = direct_out_b156_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b156_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b156_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b156_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b156_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b156_c2_s38_use_e2_exclude_c2_s38});
wire [31:0] direct_out_b156_c4_s0_use_e4_exclude_c4_s0;
wire direct_out_b156_c4_s1_use_e4_exclude_c4_s1 = (!(|direct_out_b156_c4_s0_use_e4_exclude_c4_s0));
wire [9:0] direct_out_b156_c4_s3_use_e4_exclude_c4_s3;
wire [2:0] blk156_valid_next_use_e1 = ((!blk156_phase_q) ? (((blk156_valid_q & (3'd7 ^ ({{2{1'b0}}, blk156_r0_c5_selected} << 2))) << 1) | {{2{1'b0}}, blk156_r0_admit}) : (blk156_valid_q & (3'd7 ^ ({{2{1'b0}}, blk156_r0_c5_selected} << 2))));
wire blk156_phase_next_use_e1 = ((((blk156_r0_c5_selected & blk156_c5_token_last) | (!blk156_r0_live)) & (!(|blk156_valid_next_use_e1))) ? 1'd0 : (($unsigned(blk156_phase_q) == $unsigned(1'd1)) ? 1'd0 : (blk156_phase_q + 1'd1)));
wire [7:0] pipeline_b156_v5361_g0_last = pipeline_b156_v5361_g2_q;
wire blk157_r0_live = blk157_r0_token_q;
wire blk158_r0_live = blk158_r0_token_q;
wire [1:0] blk158_commit = {1'd0, blk158_r0_live};
wire direct_out_b158_c0_s2_use_e0_exclude_c0_s2;
wire blk160_r0_live = blk160_r0_token_q;
wire blk160_r0_c0_active = (blk160_r0_live & (!scalar_stage_r0[0]));
wire blk160_r0_c1_active = (blk160_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk160_r0_c0_commit;
wire blk160_c1_branch_use_e1;
wire blk161_r0_live = blk161_r0_token_q;
wire blk161_r0_c0_active = (blk161_r0_live & (!(|scalar_stage_r0)));
wire blk161_r0_c1_active = (blk161_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk161_r0_c2_active = (blk161_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk161_r0_c3_active = (blk161_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk161_r0_c4_active = (blk161_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk161_r0_c5_active = (blk161_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk161_r0_c6_active = (blk161_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk161_r0_c7_active = (blk161_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk161_r0_c0_commit = (blk161_r0_c0_active & stream_pin_endpoint1_available);
wire blk161_r0_c1_commit = (blk161_r0_c1_active & stream_pin_endpoint1_available);
wire blk161_r0_c2_commit = (blk161_r0_c2_active & stream_pin_endpoint1_available);
wire blk161_r0_c3_commit = (blk161_r0_c3_active & stream_pin_endpoint1_available);
wire blk161_r0_c4_commit = (blk161_r0_c4_active & stream_pin_endpoint1_available);
wire blk161_r0_c5_commit = (blk161_r0_c5_active & stream_pin_endpoint1_available);
wire blk161_r0_c6_commit = (blk161_r0_c6_active & stream_pin_endpoint1_available);
wire blk161_r0_c7_commit = (blk161_r0_c7_active & stream_pin_endpoint1_available);
wire blk161_r0_step = ((((((((blk161_r0_live & ((!blk161_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk161_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk161_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk161_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk161_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk161_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk161_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk161_r0_c7_active) | stream_pin_endpoint1_available));
wire blk162_r0_live = blk162_r0_token_q;
wire blk162_r0_c0_active = (blk162_r0_live & (!(|scalar_stage_r0)));
wire blk162_r0_c1_active = (blk162_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk162_r0_c2_active = (blk162_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk162_r0_c3_active = (blk162_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk162_r0_c4_active = (blk162_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk162_r0_c5_active = (blk162_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk162_r0_c6_active = (blk162_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk162_commit = {blk162_r0_c6_active, blk162_r0_c5_active, blk162_r0_c4_active, blk162_r0_c3_active, blk162_r0_c2_active, blk162_r0_c1_active, blk162_r0_c0_active};
wire [7:0] direct_out_b162_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b162_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b162_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b162_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b162_c2_s2_use_e2_exclude_c2_s2 = direct_out_b162_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b162_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b162_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b162_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b162_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b162_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b162_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b162_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b162_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b162_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b162_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b162_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b162_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b162_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b162_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b162_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b162_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b162_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b162_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b162_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b162_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b162_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b162_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b162_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b162_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b162_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b162_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b162_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b162_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b162_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b162_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b162_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b162_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b162_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b162_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b162_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b162_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b162_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b162_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b162_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b162_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b162_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b162_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b162_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b162_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b162_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b162_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b162_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b162_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b162_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b162_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b162_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b162_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b162_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b162_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b162_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b162_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b162_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b162_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b162_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b162_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b162_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b162_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b162_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b162_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b162_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b162_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b162_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b162_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b162_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b162_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b162_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b162_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b162_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b162_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b162_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b162_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b162_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b162_c2_s37_use_e2_exclude_c2_s37 = direct_out_b162_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b162_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b162_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b162_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b162_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b162_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b162_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b162_c4_s1_use_e4_exclude_c4_s1;
wire blk163_r0_live = blk163_r0_token_q;
wire [1:0] blk163_commit = {1'd0, blk163_r0_live};
wire blk164_r0_live = blk164_r0_token_q;
wire blk165_r0_live = blk165_r0_token_q;
wire [1:0] blk165_commit = {1'd0, blk165_r0_live};
wire direct_out_b165_c0_s2_use_e0_exclude_c0_s2;
wire blk167_r0_live = blk167_r0_token_q;
wire blk167_r0_c0_active = (blk167_r0_live & (!scalar_stage_r0[0]));
wire blk167_r0_c1_active = (blk167_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk167_r0_c0_commit;
wire blk167_c1_branch_use_e1;
wire blk168_r0_live = blk168_r0_token_q;
wire blk168_r0_c0_active = (blk168_r0_live & (!(|scalar_stage_r0)));
wire blk168_r0_c1_active = (blk168_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk168_r0_c2_active = (blk168_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk168_r0_c3_active = (blk168_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk168_r0_c4_active = (blk168_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk168_r0_c5_active = (blk168_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk168_r0_c6_active = (blk168_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk168_r0_c7_active = (blk168_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk168_r0_c0_commit = (blk168_r0_c0_active & stream_pin_endpoint1_available);
wire blk168_r0_c1_commit = (blk168_r0_c1_active & stream_pin_endpoint1_available);
wire blk168_r0_c2_commit = (blk168_r0_c2_active & stream_pin_endpoint1_available);
wire blk168_r0_c3_commit = (blk168_r0_c3_active & stream_pin_endpoint1_available);
wire blk168_r0_c4_commit = (blk168_r0_c4_active & stream_pin_endpoint1_available);
wire blk168_r0_c5_commit = (blk168_r0_c5_active & stream_pin_endpoint1_available);
wire blk168_r0_c6_commit = (blk168_r0_c6_active & stream_pin_endpoint1_available);
wire blk168_r0_c7_commit = (blk168_r0_c7_active & stream_pin_endpoint1_available);
wire blk168_r0_step = ((((((((blk168_r0_live & ((!blk168_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk168_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk168_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk168_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk168_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk168_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk168_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk168_r0_c7_active) | stream_pin_endpoint1_available));
wire blk169_r0_live = blk169_r0_token_q;
wire blk169_r0_c0_active = (blk169_r0_live & (!(|scalar_stage_r0)));
wire blk169_r0_c1_active = (blk169_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk169_r0_c2_active = (blk169_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk169_r0_c3_active = (blk169_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk169_r0_c4_active = (blk169_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk169_r0_c5_active = (blk169_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk169_r0_c6_active = (blk169_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk169_commit = {blk169_r0_c6_active, blk169_r0_c5_active, blk169_r0_c4_active, blk169_r0_c3_active, blk169_r0_c2_active, blk169_r0_c1_active, blk169_r0_c0_active};
wire [7:0] direct_out_b169_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b169_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b169_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b169_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b169_c2_s2_use_e2_exclude_c2_s2 = direct_out_b169_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b169_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b169_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b169_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b169_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b169_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b169_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b169_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b169_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b169_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b169_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b169_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b169_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b169_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b169_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b169_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b169_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b169_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b169_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b169_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b169_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b169_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b169_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b169_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b169_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b169_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b169_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b169_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b169_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b169_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b169_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b169_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b169_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b169_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b169_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b169_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b169_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b169_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b169_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b169_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b169_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b169_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b169_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b169_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b169_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b169_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b169_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b169_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b169_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b169_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b169_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b169_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b169_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b169_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b169_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b169_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b169_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b169_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b169_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b169_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b169_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b169_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b169_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b169_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b169_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b169_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b169_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b169_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b169_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b169_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b169_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b169_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b169_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b169_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b169_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b169_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b169_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b169_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b169_c2_s37_use_e2_exclude_c2_s37 = direct_out_b169_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b169_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b169_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b169_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b169_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b169_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b169_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b169_c4_s1_use_e4_exclude_c4_s1;
wire blk170_r0_live = blk170_r0_token_q;
wire [1:0] blk170_commit = {1'd0, blk170_r0_live};
wire blk171_r0_live = blk171_r0_token_q;
wire blk172_r0_live = blk172_r0_token_q;
wire [1:0] blk172_commit = {1'd0, blk172_r0_live};
wire direct_out_b172_c0_s2_use_e0_exclude_c0_s2;
wire blk174_r0_live = blk174_r0_token_q;
wire blk174_r0_c0_active = (blk174_r0_live & (!scalar_stage_r0[0]));
wire blk174_r0_c1_active = (blk174_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk174_r0_c0_commit;
wire blk174_c1_branch_use_e1;
wire blk175_r0_live = blk175_r0_token_q;
wire blk175_r0_c0_active = (blk175_r0_live & (!(|scalar_stage_r0)));
wire blk175_r0_c1_active = (blk175_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk175_r0_c2_active = (blk175_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk175_r0_c3_active = (blk175_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk175_r0_c4_active = (blk175_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk175_r0_c5_active = (blk175_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk175_r0_c6_active = (blk175_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk175_r0_c7_active = (blk175_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk175_r0_c0_commit = (blk175_r0_c0_active & stream_pin_endpoint1_available);
wire blk175_r0_c1_commit = (blk175_r0_c1_active & stream_pin_endpoint1_available);
wire blk175_r0_c2_commit = (blk175_r0_c2_active & stream_pin_endpoint1_available);
wire blk175_r0_c3_commit = (blk175_r0_c3_active & stream_pin_endpoint1_available);
wire blk175_r0_c4_commit = (blk175_r0_c4_active & stream_pin_endpoint1_available);
wire blk175_r0_c5_commit = (blk175_r0_c5_active & stream_pin_endpoint1_available);
wire blk175_r0_c6_commit = (blk175_r0_c6_active & stream_pin_endpoint1_available);
wire blk175_r0_c7_commit = (blk175_r0_c7_active & stream_pin_endpoint1_available);
wire blk175_r0_step = ((((((((blk175_r0_live & ((!blk175_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk175_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk175_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk175_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk175_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk175_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk175_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk175_r0_c7_active) | stream_pin_endpoint1_available));
wire blk176_r0_live = blk176_r0_token_q;
wire blk176_r0_c0_active = (blk176_r0_live & (!(|scalar_stage_r0)));
wire blk176_r0_c1_active = (blk176_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk176_r0_c2_active = (blk176_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk176_r0_c3_active = (blk176_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk176_r0_c4_active = (blk176_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk176_r0_c5_active = (blk176_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk176_r0_c6_active = (blk176_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk176_commit = {blk176_r0_c6_active, blk176_r0_c5_active, blk176_r0_c4_active, blk176_r0_c3_active, blk176_r0_c2_active, blk176_r0_c1_active, blk176_r0_c0_active};
wire [7:0] direct_out_b176_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b176_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b176_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b176_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b176_c2_s2_use_e2_exclude_c2_s2 = direct_out_b176_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b176_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b176_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b176_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b176_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b176_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b176_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b176_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b176_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b176_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b176_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b176_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b176_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b176_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b176_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b176_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b176_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b176_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b176_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b176_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b176_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b176_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b176_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b176_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b176_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b176_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b176_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b176_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b176_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b176_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b176_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b176_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b176_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b176_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b176_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b176_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b176_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b176_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b176_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b176_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b176_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b176_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b176_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b176_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b176_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b176_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b176_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b176_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b176_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b176_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b176_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b176_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b176_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b176_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b176_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b176_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b176_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b176_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b176_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b176_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b176_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b176_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b176_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b176_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b176_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b176_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b176_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b176_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b176_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b176_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b176_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b176_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b176_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b176_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b176_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b176_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b176_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b176_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b176_c2_s37_use_e2_exclude_c2_s37 = direct_out_b176_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b176_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b176_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b176_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b176_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b176_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b176_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b176_c4_s1_use_e4_exclude_c4_s1;
wire blk177_r0_live = blk177_r0_token_q;
wire [1:0] blk177_commit = {1'd0, blk177_r0_live};
wire blk178_r0_live = blk178_r0_token_q;
wire blk179_r0_live = blk179_r0_token_q;
wire [1:0] blk179_commit = {1'd0, blk179_r0_live};
wire direct_out_b179_c0_s2_use_e0_exclude_c0_s2;
wire blk181_r0_live = blk181_r0_token_q;
wire blk181_r0_c0_active = (blk181_r0_live & (!scalar_stage_r0[0]));
wire blk181_r0_c1_active = (blk181_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk181_r0_c0_commit;
wire blk181_c1_branch_use_e1;
wire blk182_r0_live = blk182_r0_token_q;
wire blk182_r0_c0_active = (blk182_r0_live & (!(|scalar_stage_r0)));
wire blk182_r0_c1_active = (blk182_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk182_r0_c2_active = (blk182_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk182_r0_c3_active = (blk182_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk182_r0_c4_active = (blk182_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk182_r0_c5_active = (blk182_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk182_r0_c6_active = (blk182_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk182_r0_c7_active = (blk182_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk182_r0_c0_commit = (blk182_r0_c0_active & stream_pin_endpoint1_available);
wire blk182_r0_c1_commit = (blk182_r0_c1_active & stream_pin_endpoint1_available);
wire blk182_r0_c2_commit = (blk182_r0_c2_active & stream_pin_endpoint1_available);
wire blk182_r0_c3_commit = (blk182_r0_c3_active & stream_pin_endpoint1_available);
wire blk182_r0_c4_commit = (blk182_r0_c4_active & stream_pin_endpoint1_available);
wire blk182_r0_c5_commit = (blk182_r0_c5_active & stream_pin_endpoint1_available);
wire blk182_r0_c6_commit = (blk182_r0_c6_active & stream_pin_endpoint1_available);
wire blk182_r0_c7_commit = (blk182_r0_c7_active & stream_pin_endpoint1_available);
wire blk182_r0_step = ((((((((blk182_r0_live & ((!blk182_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk182_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk182_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk182_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk182_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk182_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk182_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk182_r0_c7_active) | stream_pin_endpoint1_available));
wire blk183_r0_live = blk183_r0_token_q;
wire blk183_r0_c0_active = (blk183_r0_live & (!(|scalar_stage_r0)));
wire blk183_r0_c1_active = (blk183_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk183_r0_c2_active = (blk183_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk183_r0_c3_active = (blk183_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk183_r0_c4_active = (blk183_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk183_r0_c5_active = (blk183_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk183_r0_c6_active = (blk183_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk183_commit = {blk183_r0_c6_active, blk183_r0_c5_active, blk183_r0_c4_active, blk183_r0_c3_active, blk183_r0_c2_active, blk183_r0_c1_active, blk183_r0_c0_active};
wire [7:0] direct_out_b183_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b183_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b183_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b183_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b183_c2_s2_use_e2_exclude_c2_s2 = direct_out_b183_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b183_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b183_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b183_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b183_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b183_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b183_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b183_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b183_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b183_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b183_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b183_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b183_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b183_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b183_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b183_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b183_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b183_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b183_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b183_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b183_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b183_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b183_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b183_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b183_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b183_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b183_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b183_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b183_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b183_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b183_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b183_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b183_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b183_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b183_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b183_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b183_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b183_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b183_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b183_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b183_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b183_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b183_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b183_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b183_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b183_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b183_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b183_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b183_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b183_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b183_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b183_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b183_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b183_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b183_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b183_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b183_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b183_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b183_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b183_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b183_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b183_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b183_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b183_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b183_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b183_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b183_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b183_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b183_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b183_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b183_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b183_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b183_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b183_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b183_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b183_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b183_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b183_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b183_c2_s37_use_e2_exclude_c2_s37 = direct_out_b183_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b183_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b183_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b183_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b183_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b183_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b183_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b183_c4_s1_use_e4_exclude_c4_s1;
wire blk184_r0_live = blk184_r0_token_q;
wire [1:0] blk184_commit = {1'd0, blk184_r0_live};
wire blk185_r0_live = blk185_r0_token_q;
wire blk186_r0_live = blk186_r0_token_q;
wire [1:0] blk186_commit = {1'd0, blk186_r0_live};
wire direct_out_b186_c0_s2_use_e0_exclude_c0_s2;
wire blk188_r0_live = blk188_r0_token_q;
wire blk188_r0_c0_active = (blk188_r0_live & (!scalar_stage_r0[0]));
wire blk188_r0_c1_active = (blk188_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk188_r0_c0_commit;
wire blk188_c1_branch_use_e1;
wire blk189_r0_live = blk189_r0_token_q;
wire blk189_r0_c0_active = (blk189_r0_live & (!(|scalar_stage_r0)));
wire blk189_r0_c1_active = (blk189_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk189_r0_c2_active = (blk189_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk189_r0_c3_active = (blk189_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk189_r0_c4_active = (blk189_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk189_r0_c5_active = (blk189_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk189_r0_c6_active = (blk189_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk189_r0_c7_active = (blk189_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk189_r0_c0_commit = (blk189_r0_c0_active & stream_pin_endpoint1_available);
wire blk189_r0_c1_commit = (blk189_r0_c1_active & stream_pin_endpoint1_available);
wire blk189_r0_c2_commit = (blk189_r0_c2_active & stream_pin_endpoint1_available);
wire blk189_r0_c3_commit = (blk189_r0_c3_active & stream_pin_endpoint1_available);
wire blk189_r0_c4_commit = (blk189_r0_c4_active & stream_pin_endpoint1_available);
wire blk189_r0_c5_commit = (blk189_r0_c5_active & stream_pin_endpoint1_available);
wire blk189_r0_c6_commit = (blk189_r0_c6_active & stream_pin_endpoint1_available);
wire blk189_r0_c7_commit = (blk189_r0_c7_active & stream_pin_endpoint1_available);
wire blk189_r0_step = ((((((((blk189_r0_live & ((!blk189_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk189_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk189_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk189_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk189_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk189_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk189_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk189_r0_c7_active) | stream_pin_endpoint1_available));
wire blk190_r0_live = blk190_r0_token_q;
wire blk190_r0_c0_active = (blk190_r0_live & (!(|scalar_stage_r0)));
wire blk190_r0_c1_active = (blk190_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk190_r0_c2_active = (blk190_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk190_r0_c3_active = (blk190_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk190_r0_c4_active = (blk190_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk190_r0_c5_active = (blk190_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk190_r0_c6_active = (blk190_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk190_commit = {blk190_r0_c6_active, blk190_r0_c5_active, blk190_r0_c4_active, blk190_r0_c3_active, blk190_r0_c2_active, blk190_r0_c1_active, blk190_r0_c0_active};
wire [7:0] direct_out_b190_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b190_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b190_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b190_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b190_c2_s2_use_e2_exclude_c2_s2 = direct_out_b190_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b190_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b190_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b190_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b190_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b190_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b190_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b190_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b190_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b190_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b190_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b190_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b190_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b190_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b190_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b190_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b190_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b190_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b190_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b190_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b190_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b190_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b190_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b190_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b190_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b190_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b190_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b190_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b190_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b190_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b190_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b190_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b190_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b190_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b190_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b190_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b190_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b190_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b190_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b190_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b190_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b190_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b190_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b190_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b190_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b190_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b190_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b190_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b190_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b190_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b190_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b190_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b190_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b190_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b190_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b190_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b190_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b190_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b190_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b190_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b190_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b190_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b190_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b190_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b190_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b190_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b190_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b190_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b190_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b190_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b190_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b190_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b190_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b190_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b190_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b190_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b190_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b190_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b190_c2_s37_use_e2_exclude_c2_s37 = direct_out_b190_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b190_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b190_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b190_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b190_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b190_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b190_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b190_c4_s1_use_e4_exclude_c4_s1;
wire blk191_r0_live = blk191_r0_token_q;
wire [1:0] blk191_commit = {1'd0, blk191_r0_live};
wire blk192_r0_live = blk192_r0_token_q;
wire blk193_r0_live = blk193_r0_token_q;
wire [1:0] blk193_commit = {1'd0, blk193_r0_live};
wire direct_out_b193_c0_s2_use_e0_exclude_c0_s2;
wire blk195_r0_live = blk195_r0_token_q;
wire blk195_r0_c0_active = (blk195_r0_live & (!scalar_stage_r0[0]));
wire blk195_r0_c1_active = (blk195_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk195_r0_c0_commit;
wire blk195_c1_branch_use_e1;
wire blk196_r0_live = blk196_r0_token_q;
wire blk196_r0_c0_active = (blk196_r0_live & (!(|scalar_stage_r0)));
wire blk196_r0_c1_active = (blk196_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk196_r0_c2_active = (blk196_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk196_r0_c3_active = (blk196_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk196_r0_c4_active = (blk196_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk196_r0_c5_active = (blk196_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk196_r0_c6_active = (blk196_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk196_r0_c7_active = (blk196_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk196_r0_c0_commit = (blk196_r0_c0_active & stream_pin_endpoint1_available);
wire blk196_r0_c1_commit = (blk196_r0_c1_active & stream_pin_endpoint1_available);
wire blk196_r0_c2_commit = (blk196_r0_c2_active & stream_pin_endpoint1_available);
wire blk196_r0_c3_commit = (blk196_r0_c3_active & stream_pin_endpoint1_available);
wire blk196_r0_c4_commit = (blk196_r0_c4_active & stream_pin_endpoint1_available);
wire blk196_r0_c5_commit = (blk196_r0_c5_active & stream_pin_endpoint1_available);
wire blk196_r0_c6_commit = (blk196_r0_c6_active & stream_pin_endpoint1_available);
wire blk196_r0_c7_commit = (blk196_r0_c7_active & stream_pin_endpoint1_available);
wire blk196_r0_step = ((((((((blk196_r0_live & ((!blk196_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk196_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk196_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk196_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk196_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk196_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk196_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk196_r0_c7_active) | stream_pin_endpoint1_available));
wire blk197_r0_live = blk197_r0_token_q;
wire blk197_r0_c0_active = (blk197_r0_live & (!(|scalar_stage_r0)));
wire blk197_r0_c1_active = (blk197_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk197_r0_c2_active = (blk197_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk197_r0_c3_active = (blk197_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk197_r0_c4_active = (blk197_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk197_r0_c5_active = (blk197_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk197_r0_c6_active = (blk197_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk197_commit = {blk197_r0_c6_active, blk197_r0_c5_active, blk197_r0_c4_active, blk197_r0_c3_active, blk197_r0_c2_active, blk197_r0_c1_active, blk197_r0_c0_active};
wire [7:0] direct_out_b197_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b197_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b197_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b197_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b197_c2_s2_use_e2_exclude_c2_s2 = direct_out_b197_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b197_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b197_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b197_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b197_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b197_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b197_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b197_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b197_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b197_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b197_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b197_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b197_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b197_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b197_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b197_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b197_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b197_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b197_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b197_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b197_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b197_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b197_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b197_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b197_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b197_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b197_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b197_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b197_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b197_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b197_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b197_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b197_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b197_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b197_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b197_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b197_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b197_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b197_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b197_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b197_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b197_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b197_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b197_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b197_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b197_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b197_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b197_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b197_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b197_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b197_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b197_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b197_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b197_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b197_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b197_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b197_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b197_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b197_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b197_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b197_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b197_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b197_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b197_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b197_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b197_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b197_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b197_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b197_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b197_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b197_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b197_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b197_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b197_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b197_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b197_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b197_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b197_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b197_c2_s37_use_e2_exclude_c2_s37 = direct_out_b197_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b197_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b197_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b197_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b197_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b197_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b197_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b197_c4_s1_use_e4_exclude_c4_s1;
wire blk198_r0_live = blk198_r0_token_q;
wire [1:0] blk198_commit = {1'd0, blk198_r0_live};
wire blk199_r0_live = blk199_r0_token_q;
wire blk200_r0_live = blk200_r0_token_q;
wire [1:0] blk200_commit = {1'd0, blk200_r0_live};
wire direct_out_b200_c0_s2_use_e0_exclude_c0_s2;
wire blk202_r0_live = blk202_r0_token_q;
wire blk202_r0_c0_active = (blk202_r0_live & (!scalar_stage_r0[0]));
wire blk202_r0_c1_active = (blk202_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk202_r0_c0_commit;
wire blk202_c1_branch_use_e1;
wire blk203_r0_live = blk203_r0_token_q;
wire blk203_r0_c0_active = (blk203_r0_live & (!(|scalar_stage_r0)));
wire blk203_r0_c1_active = (blk203_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk203_r0_c2_active = (blk203_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk203_r0_c3_active = (blk203_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk203_r0_c4_active = (blk203_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk203_r0_c5_active = (blk203_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk203_r0_c6_active = (blk203_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk203_r0_c7_active = (blk203_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk203_r0_c0_commit = (blk203_r0_c0_active & stream_pin_endpoint1_available);
wire blk203_r0_c1_commit = (blk203_r0_c1_active & stream_pin_endpoint1_available);
wire blk203_r0_c2_commit = (blk203_r0_c2_active & stream_pin_endpoint1_available);
wire blk203_r0_c3_commit = (blk203_r0_c3_active & stream_pin_endpoint1_available);
wire blk203_r0_c4_commit = (blk203_r0_c4_active & stream_pin_endpoint1_available);
wire blk203_r0_c5_commit = (blk203_r0_c5_active & stream_pin_endpoint1_available);
wire blk203_r0_c6_commit = (blk203_r0_c6_active & stream_pin_endpoint1_available);
wire blk203_r0_c7_commit = (blk203_r0_c7_active & stream_pin_endpoint1_available);
wire blk203_r0_step = ((((((((blk203_r0_live & ((!blk203_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk203_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk203_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk203_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk203_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk203_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk203_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk203_r0_c7_active) | stream_pin_endpoint1_available));
wire blk204_r0_live = blk204_r0_token_q;
wire blk204_r0_c0_active = (blk204_r0_live & (!(|scalar_stage_r0)));
wire blk204_r0_c1_active = (blk204_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk204_r0_c2_active = (blk204_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk204_r0_c3_active = (blk204_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk204_r0_c4_active = (blk204_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk204_r0_c5_active = (blk204_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk204_r0_c6_active = (blk204_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk204_commit = {blk204_r0_c6_active, blk204_r0_c5_active, blk204_r0_c4_active, blk204_r0_c3_active, blk204_r0_c2_active, blk204_r0_c1_active, blk204_r0_c0_active};
wire [7:0] direct_out_b204_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b204_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b204_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b204_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b204_c2_s2_use_e2_exclude_c2_s2 = direct_out_b204_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b204_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b204_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b204_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b204_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b204_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b204_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b204_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b204_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b204_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b204_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b204_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b204_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b204_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b204_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b204_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b204_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b204_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b204_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b204_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b204_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b204_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b204_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b204_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b204_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b204_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b204_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b204_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b204_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b204_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b204_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b204_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b204_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b204_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b204_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b204_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b204_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b204_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b204_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b204_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b204_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b204_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b204_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b204_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b204_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b204_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b204_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b204_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b204_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b204_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b204_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b204_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b204_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b204_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b204_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b204_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b204_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b204_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b204_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b204_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b204_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b204_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b204_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b204_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b204_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b204_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b204_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b204_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b204_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b204_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b204_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b204_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b204_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b204_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b204_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b204_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b204_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b204_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b204_c2_s37_use_e2_exclude_c2_s37 = direct_out_b204_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b204_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b204_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b204_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b204_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b204_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b204_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b204_c4_s1_use_e4_exclude_c4_s1;
wire blk205_r0_live = blk205_r0_token_q;
wire [1:0] blk205_commit = {1'd0, blk205_r0_live};
wire blk206_r0_live = blk206_r0_token_q;
wire blk207_r0_live = blk207_r0_token_q;
wire [1:0] blk207_commit = {1'd0, blk207_r0_live};
wire direct_out_b207_c0_s2_use_e0_exclude_c0_s2;
wire blk209_r0_live = blk209_r0_token_q;
wire blk209_r0_c0_active = (blk209_r0_live & (!scalar_stage_r0[0]));
wire blk209_r0_c1_active = (blk209_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk209_r0_c0_commit;
wire blk209_c1_branch_use_e1;
wire blk210_r0_live = blk210_r0_token_q;
wire blk210_r0_c0_active = (blk210_r0_live & (!(|scalar_stage_r0)));
wire blk210_r0_c1_active = (blk210_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk210_r0_c2_active = (blk210_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk210_r0_c3_active = (blk210_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk210_r0_c4_active = (blk210_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk210_r0_c5_active = (blk210_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk210_r0_c6_active = (blk210_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk210_r0_c7_active = (blk210_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk210_r0_c0_commit = (blk210_r0_c0_active & stream_pin_endpoint1_available);
wire blk210_r0_c1_commit = (blk210_r0_c1_active & stream_pin_endpoint1_available);
wire blk210_r0_c2_commit = (blk210_r0_c2_active & stream_pin_endpoint1_available);
wire blk210_r0_c3_commit = (blk210_r0_c3_active & stream_pin_endpoint1_available);
wire blk210_r0_c4_commit = (blk210_r0_c4_active & stream_pin_endpoint1_available);
wire blk210_r0_c5_commit = (blk210_r0_c5_active & stream_pin_endpoint1_available);
wire blk210_r0_c6_commit = (blk210_r0_c6_active & stream_pin_endpoint1_available);
wire blk210_r0_c7_commit = (blk210_r0_c7_active & stream_pin_endpoint1_available);
wire blk210_r0_step = ((((((((blk210_r0_live & ((!blk210_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk210_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk210_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk210_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk210_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk210_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk210_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk210_r0_c7_active) | stream_pin_endpoint1_available));
wire blk211_r0_live = blk211_r0_token_q;
wire blk211_r0_c0_active = (blk211_r0_live & (!(|scalar_stage_r0)));
wire blk211_r0_c1_active = (blk211_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk211_r0_c2_active = (blk211_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk211_r0_c3_active = (blk211_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk211_r0_c4_active = (blk211_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk211_r0_c5_active = (blk211_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk211_r0_c6_active = (blk211_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire [6:0] blk211_commit = {blk211_r0_c6_active, blk211_r0_c5_active, blk211_r0_c4_active, blk211_r0_c3_active, blk211_r0_c2_active, blk211_r0_c1_active, blk211_r0_c0_active};
wire [7:0] direct_out_b211_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b211_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, direct_out_b211_c0_s0_use_e0_exclude_c0_s0} >> 1);
wire [20:0] direct_out_b211_c2_s1_use_e2_exclude_c2_s1;
wire [15:0] direct_out_b211_c2_s2_use_e2_exclude_c2_s2 = direct_out_b211_c2_s1_use_e2_exclude_c2_s1[15:0];
wire direct_out_b211_c2_s3_use_e2_exclude_c2_s3 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd1));
wire [4:0] direct_out_b211_c2_s4_use_e2_exclude_c2_s4 = (direct_out_b211_c2_s3_use_e2_exclude_c2_s3 ? 5'd22 : 5'd0);
wire direct_out_b211_c2_s5_use_e2_exclude_c2_s5 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd2));
wire [5:0] direct_out_b211_c2_s6_use_e2_exclude_c2_s6 = (direct_out_b211_c2_s5_use_e2_exclude_c2_s5 ? 6'd44 : {{1{1'b0}}, direct_out_b211_c2_s4_use_e2_exclude_c2_s4});
wire direct_out_b211_c2_s7_use_e2_exclude_c2_s7 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd3));
wire [6:0] direct_out_b211_c2_s8_use_e2_exclude_c2_s8 = (direct_out_b211_c2_s7_use_e2_exclude_c2_s7 ? 7'd66 : {{1{1'b0}}, direct_out_b211_c2_s6_use_e2_exclude_c2_s6});
wire direct_out_b211_c2_s9_use_e2_exclude_c2_s9 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd4));
wire [6:0] direct_out_b211_c2_s10_use_e2_exclude_c2_s10 = (direct_out_b211_c2_s9_use_e2_exclude_c2_s9 ? 7'd88 : direct_out_b211_c2_s8_use_e2_exclude_c2_s8);
wire direct_out_b211_c2_s11_use_e2_exclude_c2_s11 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd5));
wire [6:0] direct_out_b211_c2_s12_use_e2_exclude_c2_s12 = (direct_out_b211_c2_s11_use_e2_exclude_c2_s11 ? 7'd110 : direct_out_b211_c2_s10_use_e2_exclude_c2_s10);
wire [5:0] direct_out_b211_c2_s13_use_e2_exclude_c2_s13 = (direct_out_b211_c2_s3_use_e2_exclude_c2_s3 ? 6'd44 : 6'd0);
wire direct_out_b211_c2_s14_use_e2_exclude_c2_s14 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd6));
wire [7:0] direct_out_b211_c2_s15_use_e2_exclude_c2_s15 = (direct_out_b211_c2_s14_use_e2_exclude_c2_s14 ? 8'd132 : {{1{1'b0}}, direct_out_b211_c2_s12_use_e2_exclude_c2_s12});
wire [6:0] direct_out_b211_c2_s16_use_e2_exclude_c2_s16 = (direct_out_b211_c2_s5_use_e2_exclude_c2_s5 ? 7'd88 : {{1{1'b0}}, direct_out_b211_c2_s13_use_e2_exclude_c2_s13});
wire direct_out_b211_c2_s17_use_e2_exclude_c2_s17 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd7));
wire [7:0] direct_out_b211_c2_s18_use_e2_exclude_c2_s18 = (direct_out_b211_c2_s17_use_e2_exclude_c2_s17 ? 8'd154 : direct_out_b211_c2_s15_use_e2_exclude_c2_s15);
wire [7:0] direct_out_b211_c2_s19_use_e2_exclude_c2_s19 = (direct_out_b211_c2_s7_use_e2_exclude_c2_s7 ? 8'd132 : {{1{1'b0}}, direct_out_b211_c2_s16_use_e2_exclude_c2_s16});
wire direct_out_b211_c2_s20_use_e2_exclude_c2_s20 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd8));
wire [7:0] direct_out_b211_c2_s21_use_e2_exclude_c2_s21 = (direct_out_b211_c2_s20_use_e2_exclude_c2_s20 ? 8'd176 : direct_out_b211_c2_s18_use_e2_exclude_c2_s18);
wire [7:0] direct_out_b211_c2_s22_use_e2_exclude_c2_s22 = (direct_out_b211_c2_s9_use_e2_exclude_c2_s9 ? 8'd176 : direct_out_b211_c2_s19_use_e2_exclude_c2_s19);
wire direct_out_b211_c2_s23_use_e2_exclude_c2_s23 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd9));
wire [7:0] direct_out_b211_c2_s24_use_e2_exclude_c2_s24 = (direct_out_b211_c2_s23_use_e2_exclude_c2_s23 ? 8'd198 : direct_out_b211_c2_s21_use_e2_exclude_c2_s21);
wire [7:0] direct_out_b211_c2_s25_use_e2_exclude_c2_s25 = (direct_out_b211_c2_s11_use_e2_exclude_c2_s11 ? 8'd220 : direct_out_b211_c2_s22_use_e2_exclude_c2_s22);
wire direct_out_b211_c2_s26_use_e2_exclude_c2_s26 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd10));
wire [7:0] direct_out_b211_c2_s27_use_e2_exclude_c2_s27 = (direct_out_b211_c2_s26_use_e2_exclude_c2_s26 ? 8'd220 : direct_out_b211_c2_s24_use_e2_exclude_c2_s24);
wire [8:0] direct_out_b211_c2_s28_use_e2_exclude_c2_s28 = (direct_out_b211_c2_s14_use_e2_exclude_c2_s14 ? 9'd264 : {{1{1'b0}}, direct_out_b211_c2_s25_use_e2_exclude_c2_s25});
wire direct_out_b211_c2_s29_use_e2_exclude_c2_s29 = ($unsigned({{24{(($signed(direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b211_c2_s2_use_e2_exclude_c2_s2[7:0]}) == $unsigned(32'd11));
wire [7:0] direct_out_b211_c2_s30_use_e2_exclude_c2_s30 = (direct_out_b211_c2_s29_use_e2_exclude_c2_s29 ? 8'd242 : direct_out_b211_c2_s27_use_e2_exclude_c2_s27);
wire [8:0] direct_out_b211_c2_s31_use_e2_exclude_c2_s31 = (direct_out_b211_c2_s17_use_e2_exclude_c2_s17 ? 9'd308 : direct_out_b211_c2_s28_use_e2_exclude_c2_s28);
wire [8:0] direct_out_b211_c2_s32_use_e2_exclude_c2_s32 = (direct_out_b211_c2_s20_use_e2_exclude_c2_s20 ? 9'd352 : direct_out_b211_c2_s31_use_e2_exclude_c2_s31);
wire [8:0] direct_out_b211_c2_s33_use_e2_exclude_c2_s33 = (direct_out_b211_c2_s23_use_e2_exclude_c2_s23 ? 9'd396 : direct_out_b211_c2_s32_use_e2_exclude_c2_s32);
wire [8:0] direct_out_b211_c2_s34_use_e2_exclude_c2_s34 = (direct_out_b211_c2_s26_use_e2_exclude_c2_s26 ? 9'd440 : direct_out_b211_c2_s33_use_e2_exclude_c2_s33);
wire [8:0] direct_out_b211_c2_s35_use_e2_exclude_c2_s35 = (direct_out_b211_c2_s29_use_e2_exclude_c2_s29 ? 9'd484 : direct_out_b211_c2_s34_use_e2_exclude_c2_s34);
wire [7:0] direct_out_b211_c2_s36_use_e2_exclude_c2_s36;
wire [6:0] direct_out_b211_c2_s37_use_e2_exclude_c2_s37 = direct_out_b211_c2_s36_use_e2_exclude_c2_s36[6:0];
wire [7:0] direct_out_b211_c2_s38_use_e2_exclude_c2_s38 = ({{1{1'b0}}, direct_out_b211_c2_s37_use_e2_exclude_c2_s37} << 1);
wire [9:0] direct_out_b211_c2_s39_use_e2_exclude_c2_s39 = ({{1{1'b0}}, direct_out_b211_c2_s35_use_e2_exclude_c2_s35} + {{2{1'b0}}, direct_out_b211_c2_s38_use_e2_exclude_c2_s38});
wire [9:0] direct_out_b211_c3_s1_use_e3_exclude_c3_s1;
wire direct_out_b211_c4_s1_use_e4_exclude_c4_s1;
wire blk212_r0_live = blk212_r0_token_q;
wire [1:0] blk212_commit = {1'd0, blk212_r0_live};
wire blk213_r0_live = blk213_r0_token_q;
wire blk214_r0_live = blk214_r0_token_q;
wire blk215_r0_live = blk215_r0_token_q;
wire [2:0] initial_r4382_read;
wire blk215_c0_branch_use_e0 = ($unsigned({{29{1'b0}}, initial_r4382_read}) == $unsigned(32'd6));
wire blk216_r0_live = blk216_r0_token_q;
wire blk216_r0_c0_active = (blk216_r0_live & (!(|scalar_stage_r0[1:0])));
wire blk216_r0_c2_active = (blk216_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd2)));
wire blk216_r0_c3_active = (blk216_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0[1:0]}) == $unsigned(64'd3)));
wire [2:0] blk216_commit = {blk216_r0_c3_active, blk216_r0_c2_active, blk216_r0_c0_active};
wire [15:0] captured_output_b216_child1_out0_e2_w16;
wire [19:0] direct_out_b216_c2_s0_use_e2_exclude_c2_s0 = ({{4{1'b0}}, captured_output_b216_child1_out0_e2_w16} << 4);
wire [19:0] direct_out_b216_c2_s1_use_e2_exclude_c2_s1 = (direct_out_b216_c2_s0_use_e2_exclude_c2_s0 + {{17{1'b0}}, initial_r4382_read});
wire blk217_r0_live = blk217_r0_token_q;
wire [1:0] blk217_commit = {1'd0, blk217_r0_live};
wire direct_out_b217_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{29{1'b0}}, initial_r4382_read}) == $unsigned(32'd1));
wire [5:0] direct_out_b217_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b217_c0_s0_use_e0_exclude_c0_s0 ? 6'd44 : 6'd0);
wire direct_out_b217_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, initial_r4382_read}) == $unsigned(32'd2));
wire [6:0] direct_out_b217_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b217_c0_s2_use_e0_exclude_c0_s2 ? 7'd88 : {{1{1'b0}}, direct_out_b217_c0_s1_use_e0_exclude_c0_s1});
wire direct_out_b217_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{29{1'b0}}, initial_r4382_read}) == $unsigned(32'd3));
wire [7:0] direct_out_b217_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b217_c0_s4_use_e0_exclude_c0_s4 ? 8'd132 : {{1{1'b0}}, direct_out_b217_c0_s3_use_e0_exclude_c0_s3});
wire direct_out_b217_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{29{1'b0}}, initial_r4382_read}) == $unsigned(32'd4));
wire [7:0] direct_out_b217_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b217_c0_s6_use_e0_exclude_c0_s6 ? 8'd176 : direct_out_b217_c0_s5_use_e0_exclude_c0_s5);
wire direct_out_b217_c0_s8_use_e0_exclude_c0_s8 = ($unsigned({{29{1'b0}}, initial_r4382_read}) == $unsigned(32'd5));
wire [7:0] direct_out_b217_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b217_c0_s8_use_e0_exclude_c0_s8 ? 8'd220 : direct_out_b217_c0_s7_use_e0_exclude_c0_s7);
wire [8:0] direct_out_b217_c0_s11_use_e0_exclude_c0_s11 = (blk215_c0_branch_use_e0 ? 9'd264 : {{1{1'b0}}, direct_out_b217_c0_s9_use_e0_exclude_c0_s9});
wire blk218_r0_live = blk218_r0_token_q;
wire blk218_r0_c0_active = (blk218_r0_live & (((blk218_tok_r0 >> 64'd0) & 1'b1) != 1'b0));
wire blk218_r0_c1_active = (blk218_r0_live & (((blk218_tok_r0 >> 64'd1) & 1'b1) != 1'b0));
wire blk218_r0_c2_active = (blk218_r0_live & (((blk218_tok_r0 >> 64'd2) & 1'b1) != 1'b0));
wire blk218_r0_c3_active = (blk218_r0_live & (((blk218_tok_r0 >> 64'd3) & 1'b1) != 1'b0));
wire blk218_r0_c4_active = (blk218_r0_live & (((blk218_tok_r0 >> 64'd4) & 1'b1) != 1'b0));
wire blk218_r0_c5_active = (blk218_r0_live & (((blk218_tok_r0 >> 64'd5) & 1'b1) != 1'b0));
wire blk218_r0_c6_active = (blk218_r0_live & (((blk218_tok_r0 >> 64'd6) & 1'b1) != 1'b0));
wire blk218_r0_c7_active = (blk218_r0_live & (((blk218_tok_r0 >> 64'd7) & 1'b1) != 1'b0));
wire blk218_r0_c8_active = (blk218_r0_live & (((blk218_tok_r0 >> 64'd8) & 1'b1) != 1'b0));
wire blk218_r0_c0_commit = (blk218_r0_c0_active & stream_pin_endpoint1_available);
wire blk218_r0_c1_commit = (blk218_r0_c1_active & stream_pin_endpoint1_available);
wire blk218_r0_c2_commit = (blk218_r0_c2_active & stream_pin_endpoint1_available);
wire blk218_r0_c3_commit = (blk218_r0_c3_active & stream_pin_endpoint1_available);
wire blk218_r0_c4_commit = (blk218_r0_c4_active & stream_pin_endpoint1_available);
wire blk218_r0_c5_commit = (blk218_r0_c5_active & stream_pin_endpoint1_available);
wire blk218_r0_c6_commit = (blk218_r0_c6_active & stream_pin_endpoint1_available);
wire blk218_r0_c7_commit = (blk218_r0_c7_active & stream_pin_endpoint1_available);
wire [8:0] blk218_commit = {blk218_r0_c8_active, blk218_r0_c7_commit, blk218_r0_c6_commit, blk218_r0_c5_commit, blk218_r0_c4_commit, blk218_r0_c3_commit, blk218_r0_c2_commit, blk218_r0_c1_commit, blk218_r0_c0_commit};
wire blk218_r0_step = ((((((((blk218_r0_live & ((!blk218_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk218_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk218_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk218_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk218_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk218_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk218_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk218_r0_c7_active) | stream_pin_endpoint1_available));
wire [6:0] initial_r4385_read;
wire [4:0] direct_out_b218_c0_s0_use_e0_exclude_c0_s0 = ({{1{1'b0}}, initial_r4385_read} >> 2);
wire [30:0] direct_out_b218_c0_s3_use_e0_exclude_c0_s3;
wire [31:0] direct_out_b218_c0_s4_use_e0_exclude_c0_s4 = {{1{1'b0}}, direct_out_b218_c0_s3_use_e0_exclude_c0_s3};
wire [31:0] direct_out_b218_c0_s6_use_e0_exclude_c0_s6;
wire [31:0] direct_out_b218_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b218_c0_s6_use_e0_exclude_c0_s6 + 32'd1);
wire [6:0] direct_out_b218_c0_s8_use_e0_exclude_c0_s8 = (initial_r4385_read + 7'd4);
wire blk218_c7_branch_use_e7;
wire blk219_r0_live = blk219_r0_token_q;
wire [2:0] direct_out_b219_c0_s0_use_e0_exclude_c0_s0 = (initial_r4382_read + 3'd1);
wire blk219_c0_branch_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b219_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd7));
wire blk220_r0_live = blk220_r0_token_q;
wire blk221_r0_live = blk221_r0_token_q;
wire blk221_r0_c0_active = (blk221_r0_live & (!(|scalar_stage_r0)));
wire blk221_r0_c1_active = (blk221_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk221_r0_c2_active = (blk221_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk221_r0_c3_active = (blk221_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire blk221_r0_c4_active = (blk221_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd4)));
wire blk221_r0_c5_active = (blk221_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd5)));
wire blk221_r0_c6_active = (blk221_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd6)));
wire blk221_r0_c7_active = (blk221_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd7)));
wire blk221_r0_c8_active = (blk221_r0_live & ($unsigned({{61{1'b0}}, scalar_stage_r0}) == $unsigned(64'd8)));
wire blk221_r0_c0_commit = (blk221_r0_c0_active & stream_pin_endpoint1_available);
wire blk221_r0_c1_commit = (blk221_r0_c1_active & stream_pin_endpoint1_available);
wire blk221_r0_c2_commit = (blk221_r0_c2_active & stream_pin_endpoint1_available);
wire blk221_r0_c3_commit = (blk221_r0_c3_active & stream_pin_endpoint1_available);
wire blk221_r0_c4_commit = (blk221_r0_c4_active & stream_pin_endpoint1_available);
wire blk221_r0_c5_commit = (blk221_r0_c5_active & stream_pin_endpoint1_available);
wire blk221_r0_c6_commit = (blk221_r0_c6_active & stream_pin_endpoint1_available);
wire blk221_r0_c7_commit = (blk221_r0_c7_active & stream_pin_endpoint1_available);
wire [8:0] blk221_commit = {blk221_r0_c8_active, blk221_r0_c7_commit, blk221_r0_c6_commit, blk221_r0_c5_commit, blk221_r0_c4_commit, blk221_r0_c3_commit, blk221_r0_c2_commit, blk221_r0_c1_commit, blk221_r0_c0_commit};
wire blk221_r0_step = ((((((((blk221_r0_live & ((!blk221_r0_c0_active) | stream_pin_endpoint1_available)) & ((!blk221_r0_c1_active) | stream_pin_endpoint1_available)) & ((!blk221_r0_c2_active) | stream_pin_endpoint1_available)) & ((!blk221_r0_c3_active) | stream_pin_endpoint1_available)) & ((!blk221_r0_c4_active) | stream_pin_endpoint1_available)) & ((!blk221_r0_c5_active) | stream_pin_endpoint1_available)) & ((!blk221_r0_c6_active) | stream_pin_endpoint1_available)) & ((!blk221_r0_c7_active) | stream_pin_endpoint1_available));
wire [31:0] direct_out_b221_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b221_c0_s2_use_e0_exclude_c0_s2 = (!(|direct_out_b221_c0_s1_use_e0_exclude_c0_s1));
wire blk2_r0_take_0 = (blk2_r0_live & direct_out_b2_c0_s2_use_e0_exclude_c0_s2);
wire blk2_r0_take_1 = (blk2_r0_live & (!direct_out_b2_c0_s2_use_e0_exclude_c0_s2));
wire blk5_r0_take_0 = (blk5_r0_live & direct_out_b5_c0_s2_use_e0_exclude_c0_s2);
wire blk5_r0_take_1 = (blk5_r0_live & (!direct_out_b5_c0_s2_use_e0_exclude_c0_s2));
wire blk7_r0_take_0 = (blk7_r0_c5_selected & blk7_r0_drain_last);
wire blk8_r0_take_0 = (blk8_r0_c5_selected & blk8_r0_drain_last);
wire blk10_r0_take_0 = (blk10_r0_live & direct_out_b10_c0_s2_use_e0_exclude_c0_s2);
wire blk10_r0_take_1 = (blk10_r0_live & (!direct_out_b10_c0_s2_use_e0_exclude_c0_s2));
wire blk12_r0_take_0 = (blk12_r0_c1_active & blk12_c1_branch_use_e1);
wire blk12_r0_take_1 = (blk12_r0_c1_active & (!blk12_c1_branch_use_e1));
wire blk15_r0_take_0;
wire blk17_r0_take_0 = (blk17_r0_live & direct_out_b17_c0_s2_use_e0_exclude_c0_s2);
wire blk17_r0_take_1 = (blk17_r0_live & (!direct_out_b17_c0_s2_use_e0_exclude_c0_s2));
wire blk19_r0_take_0 = (blk19_r0_c1_active & blk19_c1_branch_use_e1);
wire blk19_r0_take_1 = (blk19_r0_c1_active & (!blk19_c1_branch_use_e1));
wire blk22_r0_take_0;
wire blk24_r0_take_0 = (blk24_r0_live & direct_out_b24_c0_s2_use_e0_exclude_c0_s2);
wire blk24_r0_take_1 = (blk24_r0_live & (!direct_out_b24_c0_s2_use_e0_exclude_c0_s2));
wire blk26_r0_take_0 = (blk26_r0_c1_active & blk26_c1_branch_use_e1);
wire blk26_r0_take_1 = (blk26_r0_c1_active & (!blk26_c1_branch_use_e1));
wire blk29_r0_take_0;
wire blk31_r0_take_0 = (blk31_r0_live & direct_out_b31_c0_s2_use_e0_exclude_c0_s2);
wire blk31_r0_take_1 = (blk31_r0_live & (!direct_out_b31_c0_s2_use_e0_exclude_c0_s2));
wire blk33_r0_take_0 = (blk33_r0_c1_active & blk33_c1_branch_use_e1);
wire blk33_r0_take_1 = (blk33_r0_c1_active & (!blk33_c1_branch_use_e1));
wire blk36_r0_take_0;
wire blk38_r0_take_0 = (blk38_r0_live & direct_out_b38_c0_s2_use_e0_exclude_c0_s2);
wire blk38_r0_take_1 = (blk38_r0_live & (!direct_out_b38_c0_s2_use_e0_exclude_c0_s2));
wire blk40_r0_take_0 = (blk40_r0_c1_active & blk40_c1_branch_use_e1);
wire blk40_r0_take_1 = (blk40_r0_c1_active & (!blk40_c1_branch_use_e1));
wire blk43_r0_take_0;
wire blk45_r0_take_0 = (blk45_r0_live & direct_out_b45_c0_s2_use_e0_exclude_c0_s2);
wire blk45_r0_take_1 = (blk45_r0_live & (!direct_out_b45_c0_s2_use_e0_exclude_c0_s2));
wire blk47_r0_take_0 = (blk47_r0_c1_active & blk47_c1_branch_use_e1);
wire blk47_r0_take_1 = (blk47_r0_c1_active & (!blk47_c1_branch_use_e1));
wire blk50_r0_take_0;
wire blk52_r0_take_0 = (blk52_r0_live & direct_out_b52_c0_s2_use_e0_exclude_c0_s2);
wire blk52_r0_take_1 = (blk52_r0_live & (!direct_out_b52_c0_s2_use_e0_exclude_c0_s2));
wire blk54_r0_take_0 = (blk54_r0_c1_active & blk54_c1_branch_use_e1);
wire blk54_r0_take_1 = (blk54_r0_c1_active & (!blk54_c1_branch_use_e1));
wire blk57_r0_take_0;
wire blk59_r0_take_0 = (blk59_r0_live & direct_out_b59_c0_s2_use_e0_exclude_c0_s2);
wire blk59_r0_take_1 = (blk59_r0_live & (!direct_out_b59_c0_s2_use_e0_exclude_c0_s2));
wire blk61_r0_take_0 = (blk61_r0_c1_active & blk61_c1_branch_use_e1);
wire blk61_r0_take_1 = (blk61_r0_c1_active & (!blk61_c1_branch_use_e1));
wire blk64_r0_take_0;
wire blk66_r0_take_0 = (blk66_r0_live & blk66_c0_branch_use_e0);
wire blk66_r0_take_1 = (blk66_r0_live & (!blk66_c0_branch_use_e0));
wire blk67_r0_take_0;
wire blk69_r0_take_0 = (blk69_r0_live & direct_out_b69_c0_s2_use_e0_exclude_c0_s2);
wire blk69_r0_take_1 = (blk69_r0_live & (!direct_out_b69_c0_s2_use_e0_exclude_c0_s2));
wire blk70_r0_take_0 = (blk70_r0_c7_commit & blk70_c7_branch_use_e7);
wire blk70_r0_take_1 = (blk70_r0_c7_commit & (!blk70_c7_branch_use_e7));
wire blk71_r0_take_0 = ((blk71_r0_live & blk71_c0_branch_use_e0) & blk71_c0_branch_1t_use_e0);
wire blk71_r0_take_1 = ((blk71_r0_live & blk71_c0_branch_use_e0) & blk71_c0_branch_1f_use_e0);
wire blk71_r0_take_2 = ((blk71_r0_live & blk71_c0_branch_0f_use_e0) & blk71_c0_branch_2t_use_e0);
wire blk71_r0_take_3 = (((blk71_r0_live & blk71_c0_branch_0f_use_e0) & blk71_c0_branch_2f_use_e0) & blk71_c0_branch_3t_use_e0);
wire blk71_r0_take_4 = (((blk71_r0_live & blk71_c0_branch_0f_use_e0) & blk71_c0_branch_2f_use_e0) & blk71_c0_branch_3f_use_e0);
wire blk75_r0_take_0 = (blk75_r0_live & blk75_c0_branch_use_e0);
wire blk75_r0_take_1 = ((blk75_r0_live & blk75_c0_branch_0f_use_e0) & blk75_c0_branch_1t_use_e0);
wire blk75_r0_take_2 = ((blk75_r0_live & blk75_c0_branch_0f_use_e0) & blk75_c0_branch_1f_use_e0);
wire blk77_r0_take_0 = ((blk77_r0_live & blk77_c0_branch_use_e0) & blk77_c0_branch_1t_use_e0);
wire blk77_r0_take_1 = ((blk77_r0_live & blk77_c0_branch_use_e0) & blk77_c0_branch_1f_use_e0);
wire blk77_r0_take_2 = ((blk77_r0_live & blk77_c0_branch_0f_use_e0) & blk77_c0_branch_2t_use_e0);
wire blk77_r0_take_3 = (((blk77_r0_live & blk77_c0_branch_0f_use_e0) & blk77_c0_branch_2f_use_e0) & blk77_c0_branch_3t_use_e0);
wire blk77_r0_take_4 = (((blk77_r0_live & blk77_c0_branch_0f_use_e0) & blk77_c0_branch_2f_use_e0) & blk77_c0_branch_3f_use_e0);
wire blk81_r0_take_0 = (blk81_r0_live & blk81_c0_branch_use_e0);
wire blk81_r0_take_1 = ((blk81_r0_live & blk81_c0_branch_0f_use_e0) & blk81_c0_branch_1t_use_e0);
wire blk81_r0_take_2 = ((blk81_r0_live & blk81_c0_branch_0f_use_e0) & blk81_c0_branch_1f_use_e0);
wire blk95_r0_take_0 = (blk95_r0_live & blk95_c0_branch_use_e0);
wire blk95_r0_take_1 = (blk95_r0_live & (!blk95_c0_branch_use_e0));
wire blk96_r0_take_0 = (blk96_r0_live & direct_out_b96_c0_s4_use_e0_exclude_c0_s4);
wire blk96_r0_take_1 = (blk96_r0_live & (!direct_out_b96_c0_s4_use_e0_exclude_c0_s4));
wire blk100_r0_take_0 = (blk100_r0_live & direct_out_b100_c0_s2_use_e0_exclude_c0_s2);
wire blk100_r0_take_1 = (blk100_r0_live & (!direct_out_b100_c0_s2_use_e0_exclude_c0_s2));
wire blk102_r0_take_0 = (blk102_r0_live & blk102_c0_branch_use_e0);
wire blk102_r0_take_1 = (blk102_r0_live & (!blk102_c0_branch_use_e0));
wire blk103_r0_take_0 = (blk103_r0_live & direct_out_b103_c0_s2_use_e0_exclude_c0_s2);
wire blk103_r0_take_1 = (blk103_r0_live & (!direct_out_b103_c0_s2_use_e0_exclude_c0_s2));
wire blk105_r0_take_0 = (blk105_r0_live & direct_out_b105_c0_s2_use_e0_exclude_c0_s2);
wire blk105_r0_take_1 = (blk105_r0_live & (!direct_out_b105_c0_s2_use_e0_exclude_c0_s2));
wire blk106_r0_take_0 = (blk106_r0_live & direct_out_b106_c0_s2_use_e0_exclude_c0_s2);
wire blk106_r0_take_1 = (blk106_r0_live & (!direct_out_b106_c0_s2_use_e0_exclude_c0_s2));
wire blk108_r0_take_0 = (blk108_r0_live & blk108_c0_branch_use_e0);
wire blk108_r0_take_1 = (blk108_r0_live & (!blk108_c0_branch_use_e0));
wire blk109_r0_take_0 = (blk109_r0_live & direct_out_b109_c0_s2_use_e0_exclude_c0_s2);
wire blk109_r0_take_1 = (blk109_r0_live & (!direct_out_b109_c0_s2_use_e0_exclude_c0_s2));
wire blk111_r0_take_0 = (blk111_r0_live & direct_out_b111_c0_s2_use_e0_exclude_c0_s2);
wire blk111_r0_take_1 = (blk111_r0_live & (!direct_out_b111_c0_s2_use_e0_exclude_c0_s2));
wire blk112_r0_take_0 = (blk112_r0_live & direct_out_b112_c0_s2_use_e0_exclude_c0_s2);
wire blk112_r0_take_1 = (blk112_r0_live & (!direct_out_b112_c0_s2_use_e0_exclude_c0_s2));
wire blk114_r0_take_0 = (blk114_r0_live & blk114_c0_branch_use_e0);
wire blk114_r0_take_1 = (blk114_r0_live & (!blk114_c0_branch_use_e0));
wire blk115_r0_take_0 = (blk115_r0_live & direct_out_b115_c0_s2_use_e0_exclude_c0_s2);
wire blk115_r0_take_1 = (blk115_r0_live & (!direct_out_b115_c0_s2_use_e0_exclude_c0_s2));
wire blk117_r0_take_0 = (blk117_r0_live & direct_out_b117_c0_s2_use_e0_exclude_c0_s2);
wire blk117_r0_take_1 = (blk117_r0_live & (!direct_out_b117_c0_s2_use_e0_exclude_c0_s2));
wire blk118_r0_take_0 = (blk118_r0_live & direct_out_b118_c0_s2_use_e0_exclude_c0_s2);
wire blk118_r0_take_1 = (blk118_r0_live & (!direct_out_b118_c0_s2_use_e0_exclude_c0_s2));
wire blk120_r0_take_0 = (blk120_r0_live & blk120_c0_branch_use_e0);
wire blk120_r0_take_1 = (blk120_r0_live & (!blk120_c0_branch_use_e0));
wire blk121_r0_take_0 = (blk121_r0_live & direct_out_b121_c0_s2_use_e0_exclude_c0_s2);
wire blk121_r0_take_1 = (blk121_r0_live & (!direct_out_b121_c0_s2_use_e0_exclude_c0_s2));
wire blk123_r0_take_0 = (blk123_r0_live & direct_out_b123_c0_s2_use_e0_exclude_c0_s2);
wire blk123_r0_take_1 = (blk123_r0_live & (!direct_out_b123_c0_s2_use_e0_exclude_c0_s2));
wire blk124_r0_take_0 = (blk124_r0_live & direct_out_b124_c0_s2_use_e0_exclude_c0_s2);
wire blk124_r0_take_1 = (blk124_r0_live & (!direct_out_b124_c0_s2_use_e0_exclude_c0_s2));
wire blk126_r0_take_0 = (blk126_r0_live & blk126_c0_branch_use_e0);
wire blk126_r0_take_1 = (blk126_r0_live & (!blk126_c0_branch_use_e0));
wire blk127_r0_take_0 = (blk127_r0_live & stream_pin_endpoint8_peer);
wire blk127_r0_take_1 = (blk127_r0_live & (!stream_pin_endpoint8_peer));
wire blk130_r0_take_0 = (blk130_r0_live & direct_out_b130_c0_s2_use_e0_exclude_c0_s2);
wire blk130_r0_take_1 = (blk130_r0_live & (!direct_out_b130_c0_s2_use_e0_exclude_c0_s2));
wire blk131_r0_take_0 = (blk131_r0_live & blk131_c0_branch_use_e0);
wire blk131_r0_take_1 = (blk131_r0_live & (!blk131_c0_branch_use_e0));
wire blk132_r0_take_0 = (blk132_r0_live & blk132_c0_branch_use_e0);
wire blk132_r0_take_1 = ((blk132_r0_live & blk132_c0_branch_0f_use_e0) & blk132_c0_branch_1t_use_e0);
wire blk132_r0_take_2 = ((blk132_r0_live & blk132_c0_branch_0f_use_e0) & blk132_c0_branch_1f_use_e0);
wire blk135_r0_take_0 = (blk135_r0_live & blk135_c0_branch_use_e0);
wire blk135_r0_take_1 = (blk135_r0_live & (!blk135_c0_branch_use_e0));
wire blk137_r0_take_0 = (blk137_r0_live & blk137_c0_branch_use_e0);
wire blk137_r0_take_1 = (blk137_r0_live & (!blk137_c0_branch_use_e0));
wire blk138_r0_take_0 = (blk138_r0_live & blk138_c0_branch_use_e0);
wire blk138_r0_take_1 = (blk138_r0_live & (!blk138_c0_branch_use_e0));
wire blk140_r0_take_0 = (blk140_r0_live & blk140_c0_branch_use_e0);
wire blk140_r0_take_1 = (blk140_r0_live & (!blk140_c0_branch_use_e0));
wire blk149_r0_take_0 = (blk149_r0_live & blk149_c0_branch_use_e0);
wire blk149_r0_take_1 = (blk149_r0_live & (!blk149_c0_branch_use_e0));
wire blk150_r0_take_0 = (blk150_r0_live & direct_out_b150_c0_s2_use_e0_exclude_c0_s2);
wire blk150_r0_take_1 = (blk150_r0_live & (!direct_out_b150_c0_s2_use_e0_exclude_c0_s2));
wire blk153_r0_take_0 = (blk153_r0_live & direct_out_b153_c0_s2_use_e0_exclude_c0_s2);
wire blk153_r0_take_1 = (blk153_r0_live & (!direct_out_b153_c0_s2_use_e0_exclude_c0_s2));
wire blk155_r0_take_0 = (blk155_r0_c5_selected & blk155_r0_drain_last);
wire blk156_r0_take_0 = (blk156_r0_c5_selected & blk156_r0_drain_last);
wire blk158_r0_take_0 = (blk158_r0_live & direct_out_b158_c0_s2_use_e0_exclude_c0_s2);
wire blk158_r0_take_1 = (blk158_r0_live & (!direct_out_b158_c0_s2_use_e0_exclude_c0_s2));
wire blk160_r0_take_0 = (blk160_r0_c1_active & blk160_c1_branch_use_e1);
wire blk160_r0_take_1 = (blk160_r0_c1_active & (!blk160_c1_branch_use_e1));
wire blk163_r0_take_0;
wire blk165_r0_take_0 = (blk165_r0_live & direct_out_b165_c0_s2_use_e0_exclude_c0_s2);
wire blk165_r0_take_1 = (blk165_r0_live & (!direct_out_b165_c0_s2_use_e0_exclude_c0_s2));
wire blk167_r0_take_0 = (blk167_r0_c1_active & blk167_c1_branch_use_e1);
wire blk167_r0_take_1 = (blk167_r0_c1_active & (!blk167_c1_branch_use_e1));
wire blk170_r0_take_0;
wire blk172_r0_take_0 = (blk172_r0_live & direct_out_b172_c0_s2_use_e0_exclude_c0_s2);
wire blk172_r0_take_1 = (blk172_r0_live & (!direct_out_b172_c0_s2_use_e0_exclude_c0_s2));
wire blk174_r0_take_0 = (blk174_r0_c1_active & blk174_c1_branch_use_e1);
wire blk174_r0_take_1 = (blk174_r0_c1_active & (!blk174_c1_branch_use_e1));
wire blk177_r0_take_0;
wire blk179_r0_take_0 = (blk179_r0_live & direct_out_b179_c0_s2_use_e0_exclude_c0_s2);
wire blk179_r0_take_1 = (blk179_r0_live & (!direct_out_b179_c0_s2_use_e0_exclude_c0_s2));
wire blk181_r0_take_0 = (blk181_r0_c1_active & blk181_c1_branch_use_e1);
wire blk181_r0_take_1 = (blk181_r0_c1_active & (!blk181_c1_branch_use_e1));
wire blk184_r0_take_0;
wire blk186_r0_take_0 = (blk186_r0_live & direct_out_b186_c0_s2_use_e0_exclude_c0_s2);
wire blk186_r0_take_1 = (blk186_r0_live & (!direct_out_b186_c0_s2_use_e0_exclude_c0_s2));
wire blk188_r0_take_0 = (blk188_r0_c1_active & blk188_c1_branch_use_e1);
wire blk188_r0_take_1 = (blk188_r0_c1_active & (!blk188_c1_branch_use_e1));
wire blk191_r0_take_0;
wire blk193_r0_take_0 = (blk193_r0_live & direct_out_b193_c0_s2_use_e0_exclude_c0_s2);
wire blk193_r0_take_1 = (blk193_r0_live & (!direct_out_b193_c0_s2_use_e0_exclude_c0_s2));
wire blk195_r0_take_0 = (blk195_r0_c1_active & blk195_c1_branch_use_e1);
wire blk195_r0_take_1 = (blk195_r0_c1_active & (!blk195_c1_branch_use_e1));
wire blk198_r0_take_0;
wire blk200_r0_take_0 = (blk200_r0_live & direct_out_b200_c0_s2_use_e0_exclude_c0_s2);
wire blk200_r0_take_1 = (blk200_r0_live & (!direct_out_b200_c0_s2_use_e0_exclude_c0_s2));
wire blk202_r0_take_0 = (blk202_r0_c1_active & blk202_c1_branch_use_e1);
wire blk202_r0_take_1 = (blk202_r0_c1_active & (!blk202_c1_branch_use_e1));
wire blk205_r0_take_0;
wire blk207_r0_take_0 = (blk207_r0_live & direct_out_b207_c0_s2_use_e0_exclude_c0_s2);
wire blk207_r0_take_1 = (blk207_r0_live & (!direct_out_b207_c0_s2_use_e0_exclude_c0_s2));
wire blk209_r0_take_0 = (blk209_r0_c1_active & blk209_c1_branch_use_e1);
wire blk209_r0_take_1 = (blk209_r0_c1_active & (!blk209_c1_branch_use_e1));
wire blk212_r0_take_0;
wire blk215_r0_take_0 = (blk215_r0_live & blk215_c0_branch_use_e0);
wire blk215_r0_take_1 = (blk215_r0_live & (!blk215_c0_branch_use_e0));
wire blk218_r0_take_0 = (blk218_r0_c7_commit & blk218_c7_branch_use_e7);
wire blk218_r0_take_1 = (blk218_r0_c7_commit & (!blk218_c7_branch_use_e7));
wire blk219_r0_take_0 = (blk219_r0_live & blk219_c0_branch_use_e0);
wire blk219_r0_take_1 = (blk219_r0_live & (!blk219_c0_branch_use_e0));
wire blk2_r0_first = blk2_r0_first_q;
wire blk7_r0_reset = (blk2_r0_take_1 | blk7_r0_take_0);
wire blk8_r0_reset = (blk5_r0_take_1 | blk8_r0_take_0);
wire blk12_r0_reset = ((blk10_r0_take_1 | blk15_r0_take_0) | (blk12_r0_take_0 | blk12_r0_take_1));
wire blk13_r0_reset = (blk12_r0_take_1 | blk13_r0_c7_commit);
wire blk14_r0_reset = (blk12_r0_take_0 | blk14_r0_c5_active);
wire blk19_r0_reset = ((blk17_r0_take_1 | blk22_r0_take_0) | (blk19_r0_take_0 | blk19_r0_take_1));
wire blk20_r0_reset = (blk19_r0_take_1 | blk20_r0_c7_commit);
wire blk21_r0_reset = (blk19_r0_take_0 | blk21_r0_c5_active);
wire blk26_r0_reset = ((blk24_r0_take_1 | blk29_r0_take_0) | (blk26_r0_take_0 | blk26_r0_take_1));
wire blk27_r0_reset = (blk26_r0_take_1 | blk27_r0_c7_commit);
wire blk28_r0_reset = (blk26_r0_take_0 | blk28_r0_c5_active);
wire blk33_r0_reset = ((blk31_r0_take_1 | blk36_r0_take_0) | (blk33_r0_take_0 | blk33_r0_take_1));
wire blk34_r0_reset = (blk33_r0_take_1 | blk34_r0_c7_commit);
wire blk35_r0_reset = (blk33_r0_take_0 | blk35_r0_c5_active);
wire blk40_r0_reset = ((blk38_r0_take_1 | blk43_r0_take_0) | (blk40_r0_take_0 | blk40_r0_take_1));
wire blk41_r0_reset = (blk40_r0_take_1 | blk41_r0_c7_commit);
wire blk42_r0_reset = (blk40_r0_take_0 | blk42_r0_c5_active);
wire blk47_r0_reset = ((blk45_r0_take_1 | blk50_r0_take_0) | (blk47_r0_take_0 | blk47_r0_take_1));
wire blk48_r0_reset = (blk47_r0_take_1 | blk48_r0_c7_commit);
wire blk49_r0_reset = (blk47_r0_take_0 | blk49_r0_c5_active);
wire blk54_r0_reset = ((blk52_r0_take_1 | blk57_r0_take_0) | (blk54_r0_take_0 | blk54_r0_take_1));
wire blk55_r0_reset = (blk54_r0_take_1 | blk55_r0_c7_commit);
wire blk56_r0_reset = (blk54_r0_take_0 | blk56_r0_c5_active);
wire blk61_r0_reset = ((blk59_r0_take_1 | blk64_r0_take_0) | (blk61_r0_take_0 | blk61_r0_take_1));
wire blk62_r0_reset = (blk61_r0_take_1 | blk62_r0_c7_commit);
wire blk63_r0_reset = (blk61_r0_take_0 | blk63_r0_c5_active);
wire blk70_r0_reset = (blk67_r0_take_0 | (blk70_r0_take_0 | blk70_r0_take_1));
wire blk86_r0_reset = ((((blk71_r0_take_4 | blk75_r0_take_2) | blk77_r0_take_4) | blk81_r0_take_2) | blk86_r0_c2_active);
wire blk98_r0_reset = ((blk95_r0_take_0 | blk96_r0_take_0) | blk98_r0_c6_active);
wire blk144_r0_reset = (blk135_r0_take_0 | blk144_r0_c2_active);
wire blk155_r0_reset = (blk150_r0_take_1 | blk155_r0_take_0);
wire blk156_r0_reset = (blk153_r0_take_1 | blk156_r0_take_0);
wire blk160_r0_reset = ((blk158_r0_take_1 | blk163_r0_take_0) | (blk160_r0_take_0 | blk160_r0_take_1));
wire blk161_r0_reset = (blk160_r0_take_1 | blk161_r0_c7_commit);
wire blk162_r0_reset = (blk160_r0_take_0 | blk162_r0_c5_active);
wire blk167_r0_reset = ((blk165_r0_take_1 | blk170_r0_take_0) | (blk167_r0_take_0 | blk167_r0_take_1));
wire blk168_r0_reset = (blk167_r0_take_1 | blk168_r0_c7_commit);
wire blk169_r0_reset = (blk167_r0_take_0 | blk169_r0_c5_active);
wire blk174_r0_reset = ((blk172_r0_take_1 | blk177_r0_take_0) | (blk174_r0_take_0 | blk174_r0_take_1));
wire blk175_r0_reset = (blk174_r0_take_1 | blk175_r0_c7_commit);
wire blk176_r0_reset = (blk174_r0_take_0 | blk176_r0_c5_active);
wire blk181_r0_reset = ((blk179_r0_take_1 | blk184_r0_take_0) | (blk181_r0_take_0 | blk181_r0_take_1));
wire blk182_r0_reset = (blk181_r0_take_1 | blk182_r0_c7_commit);
wire blk183_r0_reset = (blk181_r0_take_0 | blk183_r0_c5_active);
wire blk188_r0_reset = ((blk186_r0_take_1 | blk191_r0_take_0) | (blk188_r0_take_0 | blk188_r0_take_1));
wire blk189_r0_reset = (blk188_r0_take_1 | blk189_r0_c7_commit);
wire blk190_r0_reset = (blk188_r0_take_0 | blk190_r0_c5_active);
wire blk195_r0_reset = ((blk193_r0_take_1 | blk198_r0_take_0) | (blk195_r0_take_0 | blk195_r0_take_1));
wire blk196_r0_reset = (blk195_r0_take_1 | blk196_r0_c7_commit);
wire blk197_r0_reset = (blk195_r0_take_0 | blk197_r0_c5_active);
wire blk202_r0_reset = ((blk200_r0_take_1 | blk205_r0_take_0) | (blk202_r0_take_0 | blk202_r0_take_1));
wire blk203_r0_reset = (blk202_r0_take_1 | blk203_r0_c7_commit);
wire blk204_r0_reset = (blk202_r0_take_0 | blk204_r0_c5_active);
wire blk209_r0_reset = ((blk207_r0_take_1 | blk212_r0_take_0) | (blk209_r0_take_0 | blk209_r0_take_1));
wire blk210_r0_reset = (blk209_r0_take_1 | blk210_r0_c7_commit);
wire blk211_r0_reset = (blk209_r0_take_0 | blk211_r0_c5_active);
wire blk215_r0_first = blk215_r0_first_q;
wire blk216_r0_reset = (blk215_r0_take_1 | blk216_r0_c2_active);
wire blk218_r0_first = blk218_r0_first_q;
wire blk218_r0_reset = ((blk217_r0_live | blk218_r0_take_0) | blk218_r0_take_1);
wire blk221_r0_reset = (((((((blk132_r0_take_2 | blk138_r0_take_1) | blk140_r0_take_0) | blk141_r0_live) | blk148_r0_live) | blk149_r0_take_0) | blk220_r0_live) | blk221_r0_c7_commit);
wire input_home_p0_pop = (((((((blk70_r0_c0_commit | blk70_r0_c1_commit) | blk70_r0_c2_commit) | blk70_r0_c3_commit) | blk70_r0_c4_commit) | blk70_r0_c5_commit) | blk70_r0_c6_commit) | blk70_r0_c7_commit);
wire input_home_p0_present = (|input_home_p0_count);
wire [1:0] input_home_p0_remaining = (input_home_p0_count - {{1{1'b0}}, input_home_p0_pop});
wire [31:0] input_home_p0_head0 = input_home_p0_f0_r0;
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_valid = (input_home_p0_present | stream_pin_endpoint0_peer);
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b122_c0_p7_take_r0;
wire stream_capture_b122_c0_p7_ready_r0 = (stream_capture_b122_c0_p7_full_r0 | stream_capture_b122_c0_p7_take_r0);
wire endpoint7_ready = endpoint7_ready_q;
wire endpoint7_handshake = (stream_pin_endpoint7_peer & endpoint7_ready);
wire stream_capture_b129_c0_p8_take_r0;
wire stream_capture_b129_c0_p8_ready_r0 = (stream_capture_b129_c0_p8_full_r0 | stream_capture_b129_c0_p8_take_r0);
wire endpoint8_ready = endpoint8_ready_q;
wire endpoint8_handshake = (stream_pin_endpoint8_peer & endpoint8_ready);
wire input_home_p9_pop = (blk40_r0_c0_commit | blk188_r0_c0_commit);
wire input_home_p9_present = (|input_home_p9_count);
wire [1:0] input_home_p9_remaining = (input_home_p9_count - {{1{1'b0}}, input_home_p9_pop});
wire [31:0] input_home_p9_head0 = input_home_p9_f0_r0;
wire [31:0] input_home_p9_head1 = input_home_p9_f1_r0;
wire [31:0] input_home_p9_head2 = input_home_p9_f2_r0;
wire [31:0] input_home_p9_head3 = input_home_p9_f3_r0;
wire [31:0] input_home_p9_head4 = input_home_p9_f4_r0;
wire [31:0] input_home_p9_head5 = input_home_p9_f5_r0;
wire [31:0] input_home_p9_head6 = input_home_p9_f6_r0;
wire [31:0] input_home_p9_head7 = input_home_p9_f7_r0;
wire endpoint9_ready = endpoint9_ready_q;
wire endpoint9_valid = (input_home_p9_present | stream_pin_endpoint9_peer);
wire endpoint9_handshake = (stream_pin_endpoint9_peer & endpoint9_ready);
wire input_home_p10_pop = (blk47_r0_c0_commit | blk195_r0_c0_commit);
wire input_home_p10_present = (|input_home_p10_count);
wire [1:0] input_home_p10_remaining = (input_home_p10_count - {{1{1'b0}}, input_home_p10_pop});
wire [31:0] input_home_p10_head0 = input_home_p10_f0_r0;
wire [31:0] input_home_p10_head1 = input_home_p10_f1_r0;
wire [31:0] input_home_p10_head2 = input_home_p10_f2_r0;
wire [31:0] input_home_p10_head3 = input_home_p10_f3_r0;
wire [31:0] input_home_p10_head4 = input_home_p10_f4_r0;
wire [31:0] input_home_p10_head5 = input_home_p10_f5_r0;
wire [31:0] input_home_p10_head6 = input_home_p10_f6_r0;
wire [31:0] input_home_p10_head7 = input_home_p10_f7_r0;
wire endpoint10_ready = endpoint10_ready_q;
wire endpoint10_valid = (input_home_p10_present | stream_pin_endpoint10_peer);
wire endpoint10_handshake = (stream_pin_endpoint10_peer & endpoint10_ready);
wire input_home_p11_pop = (blk54_r0_c0_commit | blk202_r0_c0_commit);
wire input_home_p11_present = (|input_home_p11_count);
wire [1:0] input_home_p11_remaining = (input_home_p11_count - {{1{1'b0}}, input_home_p11_pop});
wire [31:0] input_home_p11_head0 = input_home_p11_f0_r0;
wire [31:0] input_home_p11_head1 = input_home_p11_f1_r0;
wire [31:0] input_home_p11_head2 = input_home_p11_f2_r0;
wire [31:0] input_home_p11_head3 = input_home_p11_f3_r0;
wire [31:0] input_home_p11_head4 = input_home_p11_f4_r0;
wire [31:0] input_home_p11_head5 = input_home_p11_f5_r0;
wire [31:0] input_home_p11_head6 = input_home_p11_f6_r0;
wire [31:0] input_home_p11_head7 = input_home_p11_f7_r0;
wire endpoint11_ready = endpoint11_ready_q;
wire endpoint11_valid = (input_home_p11_present | stream_pin_endpoint11_peer);
wire endpoint11_handshake = (stream_pin_endpoint11_peer & endpoint11_ready);
wire input_home_p12_pop = (blk61_r0_c0_commit | blk209_r0_c0_commit);
wire input_home_p12_present = (|input_home_p12_count);
wire [1:0] input_home_p12_remaining = (input_home_p12_count - {{1{1'b0}}, input_home_p12_pop});
wire [31:0] input_home_p12_head0 = input_home_p12_f0_r0;
wire [31:0] input_home_p12_head1 = input_home_p12_f1_r0;
wire [31:0] input_home_p12_head2 = input_home_p12_f2_r0;
wire [31:0] input_home_p12_head3 = input_home_p12_f3_r0;
wire [31:0] input_home_p12_head4 = input_home_p12_f4_r0;
wire [31:0] input_home_p12_head5 = input_home_p12_f5_r0;
wire [31:0] input_home_p12_head6 = input_home_p12_f6_r0;
wire [31:0] input_home_p12_head7 = input_home_p12_f7_r0;
wire endpoint12_ready = endpoint12_ready_q;
wire endpoint12_valid = (input_home_p12_present | stream_pin_endpoint12_peer);
wire endpoint12_handshake = (stream_pin_endpoint12_peer & endpoint12_ready);
wire stream_capture_b104_c0_p13_take_r0;
wire stream_capture_b104_c0_p13_ready_r0 = (stream_capture_b104_c0_p13_full_r0 | stream_capture_b104_c0_p13_take_r0);
wire endpoint13_ready = endpoint13_ready_q;
wire endpoint13_handshake = (stream_pin_endpoint13_peer & endpoint13_ready);
wire stream_capture_b110_c0_p14_take_r0;
wire stream_capture_b110_c0_p14_ready_r0 = (stream_capture_b110_c0_p14_full_r0 | stream_capture_b110_c0_p14_take_r0);
wire endpoint14_ready = endpoint14_ready_q;
wire endpoint14_handshake = (stream_pin_endpoint14_peer & endpoint14_ready);
wire stream_capture_b116_c0_p15_take_r0;
wire stream_capture_b116_c0_p15_ready_r0 = (stream_capture_b116_c0_p15_full_r0 | stream_capture_b116_c0_p15_take_r0);
wire endpoint15_ready = endpoint15_ready_q;
wire endpoint15_handshake = (stream_pin_endpoint15_peer & endpoint15_ready);
wire input_home_p16_pop = (blk7_r0_c0_selected | blk155_r0_c0_selected);
wire input_home_p16_present = (|input_home_p16_count);
wire [1:0] input_home_p16_remaining = (input_home_p16_count - {{1{1'b0}}, input_home_p16_pop});
wire [7:0] input_home_p16_head0 = input_home_p16_f0_r0;
wire endpoint16_ready = endpoint16_ready_q;
wire endpoint16_valid = (input_home_p16_present | stream_pin_endpoint16_peer);
wire endpoint16_handshake = (stream_pin_endpoint16_peer & endpoint16_ready);
wire input_home_p17_pop = (blk8_r0_c0_selected | blk156_r0_c0_selected);
wire input_home_p17_present = (|input_home_p17_count);
wire [1:0] input_home_p17_remaining = (input_home_p17_count - {{1{1'b0}}, input_home_p17_pop});
wire [7:0] input_home_p17_head0 = input_home_p17_f0_r0;
wire endpoint17_ready = endpoint17_ready_q;
wire endpoint17_valid = (input_home_p17_present | stream_pin_endpoint17_peer);
wire endpoint17_handshake = (stream_pin_endpoint17_peer & endpoint17_ready);
wire input_home_p18_pop = (blk12_r0_c0_commit | blk160_r0_c0_commit);
wire input_home_p18_present = (|input_home_p18_count);
wire [1:0] input_home_p18_remaining = (input_home_p18_count - {{1{1'b0}}, input_home_p18_pop});
wire [31:0] input_home_p18_head0 = input_home_p18_f0_r0;
wire [31:0] input_home_p18_head1 = input_home_p18_f1_r0;
wire [31:0] input_home_p18_head2 = input_home_p18_f2_r0;
wire [31:0] input_home_p18_head3 = input_home_p18_f3_r0;
wire [31:0] input_home_p18_head4 = input_home_p18_f4_r0;
wire [31:0] input_home_p18_head5 = input_home_p18_f5_r0;
wire [31:0] input_home_p18_head6 = input_home_p18_f6_r0;
wire [31:0] input_home_p18_head7 = input_home_p18_f7_r0;
wire endpoint18_ready = endpoint18_ready_q;
wire endpoint18_valid = (input_home_p18_present | stream_pin_endpoint18_peer);
wire endpoint18_handshake = (stream_pin_endpoint18_peer & endpoint18_ready);
wire input_home_p19_pop = (blk19_r0_c0_commit | blk167_r0_c0_commit);
wire input_home_p19_present = (|input_home_p19_count);
wire [1:0] input_home_p19_remaining = (input_home_p19_count - {{1{1'b0}}, input_home_p19_pop});
wire [31:0] input_home_p19_head0 = input_home_p19_f0_r0;
wire [31:0] input_home_p19_head1 = input_home_p19_f1_r0;
wire [31:0] input_home_p19_head2 = input_home_p19_f2_r0;
wire [31:0] input_home_p19_head3 = input_home_p19_f3_r0;
wire [31:0] input_home_p19_head4 = input_home_p19_f4_r0;
wire [31:0] input_home_p19_head5 = input_home_p19_f5_r0;
wire [31:0] input_home_p19_head6 = input_home_p19_f6_r0;
wire [31:0] input_home_p19_head7 = input_home_p19_f7_r0;
wire endpoint19_ready = endpoint19_ready_q;
wire endpoint19_valid = (input_home_p19_present | stream_pin_endpoint19_peer);
wire endpoint19_handshake = (stream_pin_endpoint19_peer & endpoint19_ready);
wire input_home_p20_pop = (blk26_r0_c0_commit | blk174_r0_c0_commit);
wire input_home_p20_present = (|input_home_p20_count);
wire [1:0] input_home_p20_remaining = (input_home_p20_count - {{1{1'b0}}, input_home_p20_pop});
wire [31:0] input_home_p20_head0 = input_home_p20_f0_r0;
wire [31:0] input_home_p20_head1 = input_home_p20_f1_r0;
wire [31:0] input_home_p20_head2 = input_home_p20_f2_r0;
wire [31:0] input_home_p20_head3 = input_home_p20_f3_r0;
wire [31:0] input_home_p20_head4 = input_home_p20_f4_r0;
wire [31:0] input_home_p20_head5 = input_home_p20_f5_r0;
wire [31:0] input_home_p20_head6 = input_home_p20_f6_r0;
wire [31:0] input_home_p20_head7 = input_home_p20_f7_r0;
wire endpoint20_ready = endpoint20_ready_q;
wire endpoint20_valid = (input_home_p20_present | stream_pin_endpoint20_peer);
wire endpoint20_handshake = (stream_pin_endpoint20_peer & endpoint20_ready);
wire input_home_p21_pop = (blk33_r0_c0_commit | blk181_r0_c0_commit);
wire input_home_p21_present = (|input_home_p21_count);
wire [1:0] input_home_p21_remaining = (input_home_p21_count - {{1{1'b0}}, input_home_p21_pop});
wire [31:0] input_home_p21_head0 = input_home_p21_f0_r0;
wire [31:0] input_home_p21_head1 = input_home_p21_f1_r0;
wire [31:0] input_home_p21_head2 = input_home_p21_f2_r0;
wire [31:0] input_home_p21_head3 = input_home_p21_f3_r0;
wire [31:0] input_home_p21_head4 = input_home_p21_f4_r0;
wire [31:0] input_home_p21_head5 = input_home_p21_f5_r0;
wire [31:0] input_home_p21_head6 = input_home_p21_f6_r0;
wire [31:0] input_home_p21_head7 = input_home_p21_f7_r0;
wire endpoint21_ready = endpoint21_ready_q;
wire endpoint21_valid = (input_home_p21_present | stream_pin_endpoint21_peer);
wire endpoint21_handshake = (stream_pin_endpoint21_peer & endpoint21_ready);
wire [31:0] stream_enqueue_p1_field0;
wire stream_enqueue_p1_field1 = (((((((((((((((((blk13_r0_c7_commit | blk20_r0_c7_commit) | blk27_r0_c7_commit) | blk34_r0_c7_commit) | blk41_r0_c7_commit) | blk48_r0_c7_commit) | blk55_r0_c7_commit) | blk62_r0_c7_commit) | blk161_r0_c7_commit) | blk168_r0_c7_commit) | blk175_r0_c7_commit) | blk182_r0_c7_commit) | blk189_r0_c7_commit) | blk196_r0_c7_commit) | blk203_r0_c7_commit) | blk210_r0_c7_commit) | blk218_r0_c7_commit) | blk221_r0_c7_commit);
wire endpoint1_quota = (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((blk13_r0_c0_active | blk13_r0_c1_active) | blk13_r0_c2_active) | blk13_r0_c3_active) | blk13_r0_c4_active) | blk13_r0_c5_active) | blk13_r0_c6_active) | blk13_r0_c7_active) | blk20_r0_c0_active) | blk20_r0_c1_active) | blk20_r0_c2_active) | blk20_r0_c3_active) | blk20_r0_c4_active) | blk20_r0_c5_active) | blk20_r0_c6_active) | blk20_r0_c7_active) | blk27_r0_c0_active) | blk27_r0_c1_active) | blk27_r0_c2_active) | blk27_r0_c3_active) | blk27_r0_c4_active) | blk27_r0_c5_active) | blk27_r0_c6_active) | blk27_r0_c7_active) | blk34_r0_c0_active) | blk34_r0_c1_active) | blk34_r0_c2_active) | blk34_r0_c3_active) | blk34_r0_c4_active) | blk34_r0_c5_active) | blk34_r0_c6_active) | blk34_r0_c7_active) | blk41_r0_c0_active) | blk41_r0_c1_active) | blk41_r0_c2_active) | blk41_r0_c3_active) | blk41_r0_c4_active) | blk41_r0_c5_active) | blk41_r0_c6_active) | blk41_r0_c7_active) | blk48_r0_c0_active) | blk48_r0_c1_active) | blk48_r0_c2_active) | blk48_r0_c3_active) | blk48_r0_c4_active) | blk48_r0_c5_active) | blk48_r0_c6_active) | blk48_r0_c7_active) | blk55_r0_c0_active) | blk55_r0_c1_active) | blk55_r0_c2_active) | blk55_r0_c3_active) | blk55_r0_c4_active) | blk55_r0_c5_active) | blk55_r0_c6_active) | blk55_r0_c7_active) | blk62_r0_c0_active) | blk62_r0_c1_active) | blk62_r0_c2_active) | blk62_r0_c3_active) | blk62_r0_c4_active) | blk62_r0_c5_active) | blk62_r0_c6_active) | blk62_r0_c7_active) | blk161_r0_c0_active) | blk161_r0_c1_active) | blk161_r0_c2_active) | blk161_r0_c3_active) | blk161_r0_c4_active) | blk161_r0_c5_active) | blk161_r0_c6_active) | blk161_r0_c7_active) | blk168_r0_c0_active) | blk168_r0_c1_active) | blk168_r0_c2_active) | blk168_r0_c3_active) | blk168_r0_c4_active) | blk168_r0_c5_active) | blk168_r0_c6_active) | blk168_r0_c7_active) | blk175_r0_c0_active) | blk175_r0_c1_active) | blk175_r0_c2_active) | blk175_r0_c3_active) | blk175_r0_c4_active) | blk175_r0_c5_active) | blk175_r0_c6_active) | blk175_r0_c7_active) | blk182_r0_c0_active) | blk182_r0_c1_active) | blk182_r0_c2_active) | blk182_r0_c3_active) | blk182_r0_c4_active) | blk182_r0_c5_active) | blk182_r0_c6_active) | blk182_r0_c7_active) | blk189_r0_c0_active) | blk189_r0_c1_active) | blk189_r0_c2_active) | blk189_r0_c3_active) | blk189_r0_c4_active) | blk189_r0_c5_active) | blk189_r0_c6_active) | blk189_r0_c7_active) | blk196_r0_c0_active) | blk196_r0_c1_active) | blk196_r0_c2_active) | blk196_r0_c3_active) | blk196_r0_c4_active) | blk196_r0_c5_active) | blk196_r0_c6_active) | blk196_r0_c7_active) | blk203_r0_c0_active) | blk203_r0_c1_active) | blk203_r0_c2_active) | blk203_r0_c3_active) | blk203_r0_c4_active) | blk203_r0_c5_active) | blk203_r0_c6_active) | blk203_r0_c7_active) | blk210_r0_c0_active) | blk210_r0_c1_active) | blk210_r0_c2_active) | blk210_r0_c3_active) | blk210_r0_c4_active) | blk210_r0_c5_active) | blk210_r0_c6_active) | blk210_r0_c7_active) | blk218_r0_c0_active) | blk218_r0_c1_active) | blk218_r0_c2_active) | blk218_r0_c3_active) | blk218_r0_c4_active) | blk218_r0_c5_active) | blk218_r0_c6_active) | blk218_r0_c7_active) | blk221_r0_c0_active) | blk221_r0_c1_active) | blk221_r0_c2_active) | blk221_r0_c3_active) | blk221_r0_c4_active) | blk221_r0_c5_active) | blk221_r0_c6_active) | blk221_r0_c7_active);
wire endpoint1_enqueue = (((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((blk13_r0_c0_commit | blk13_r0_c1_commit) | blk13_r0_c2_commit) | blk13_r0_c3_commit) | blk13_r0_c4_commit) | blk13_r0_c5_commit) | blk13_r0_c6_commit) | blk13_r0_c7_commit) | blk20_r0_c0_commit) | blk20_r0_c1_commit) | blk20_r0_c2_commit) | blk20_r0_c3_commit) | blk20_r0_c4_commit) | blk20_r0_c5_commit) | blk20_r0_c6_commit) | blk20_r0_c7_commit) | blk27_r0_c0_commit) | blk27_r0_c1_commit) | blk27_r0_c2_commit) | blk27_r0_c3_commit) | blk27_r0_c4_commit) | blk27_r0_c5_commit) | blk27_r0_c6_commit) | blk27_r0_c7_commit) | blk34_r0_c0_commit) | blk34_r0_c1_commit) | blk34_r0_c2_commit) | blk34_r0_c3_commit) | blk34_r0_c4_commit) | blk34_r0_c5_commit) | blk34_r0_c6_commit) | blk34_r0_c7_commit) | blk41_r0_c0_commit) | blk41_r0_c1_commit) | blk41_r0_c2_commit) | blk41_r0_c3_commit) | blk41_r0_c4_commit) | blk41_r0_c5_commit) | blk41_r0_c6_commit) | blk41_r0_c7_commit) | blk48_r0_c0_commit) | blk48_r0_c1_commit) | blk48_r0_c2_commit) | blk48_r0_c3_commit) | blk48_r0_c4_commit) | blk48_r0_c5_commit) | blk48_r0_c6_commit) | blk48_r0_c7_commit) | blk55_r0_c0_commit) | blk55_r0_c1_commit) | blk55_r0_c2_commit) | blk55_r0_c3_commit) | blk55_r0_c4_commit) | blk55_r0_c5_commit) | blk55_r0_c6_commit) | blk55_r0_c7_commit) | blk62_r0_c0_commit) | blk62_r0_c1_commit) | blk62_r0_c2_commit) | blk62_r0_c3_commit) | blk62_r0_c4_commit) | blk62_r0_c5_commit) | blk62_r0_c6_commit) | blk62_r0_c7_commit) | blk161_r0_c0_commit) | blk161_r0_c1_commit) | blk161_r0_c2_commit) | blk161_r0_c3_commit) | blk161_r0_c4_commit) | blk161_r0_c5_commit) | blk161_r0_c6_commit) | blk161_r0_c7_commit) | blk168_r0_c0_commit) | blk168_r0_c1_commit) | blk168_r0_c2_commit) | blk168_r0_c3_commit) | blk168_r0_c4_commit) | blk168_r0_c5_commit) | blk168_r0_c6_commit) | blk168_r0_c7_commit) | blk175_r0_c0_commit) | blk175_r0_c1_commit) | blk175_r0_c2_commit) | blk175_r0_c3_commit) | blk175_r0_c4_commit) | blk175_r0_c5_commit) | blk175_r0_c6_commit) | blk175_r0_c7_commit) | blk182_r0_c0_commit) | blk182_r0_c1_commit) | blk182_r0_c2_commit) | blk182_r0_c3_commit) | blk182_r0_c4_commit) | blk182_r0_c5_commit) | blk182_r0_c6_commit) | blk182_r0_c7_commit) | blk189_r0_c0_commit) | blk189_r0_c1_commit) | blk189_r0_c2_commit) | blk189_r0_c3_commit) | blk189_r0_c4_commit) | blk189_r0_c5_commit) | blk189_r0_c6_commit) | blk189_r0_c7_commit) | blk196_r0_c0_commit) | blk196_r0_c1_commit) | blk196_r0_c2_commit) | blk196_r0_c3_commit) | blk196_r0_c4_commit) | blk196_r0_c5_commit) | blk196_r0_c6_commit) | blk196_r0_c7_commit) | blk203_r0_c0_commit) | blk203_r0_c1_commit) | blk203_r0_c2_commit) | blk203_r0_c3_commit) | blk203_r0_c4_commit) | blk203_r0_c5_commit) | blk203_r0_c6_commit) | blk203_r0_c7_commit) | blk210_r0_c0_commit) | blk210_r0_c1_commit) | blk210_r0_c2_commit) | blk210_r0_c3_commit) | blk210_r0_c4_commit) | blk210_r0_c5_commit) | blk210_r0_c6_commit) | blk210_r0_c7_commit) | blk218_r0_c0_commit) | blk218_r0_c1_commit) | blk218_r0_c2_commit) | blk218_r0_c3_commit) | blk218_r0_c4_commit) | blk218_r0_c5_commit) | blk218_r0_c6_commit) | blk218_r0_c7_commit) | blk221_r0_c0_commit) | blk221_r0_c1_commit) | blk221_r0_c2_commit) | blk221_r0_c3_commit) | blk221_r0_c4_commit) | blk221_r0_c5_commit) | blk221_r0_c6_commit) | blk221_r0_c7_commit);
wire [31:0] stream_payload_b101_c0_p2_r0_f0;
wire capture_b7_c0_s0_enable_source_issue = blk7_commit[0];
wire capture_b7_c2_s39_enable_source_issue = blk7_commit[2];
wire capture_b7_c4_s1_enable_source_issue = blk7_commit[4];
wire capture_b7_c4_s3_enable_source_issue = blk7_commit[4];
wire capture_b8_c0_s0_enable_source_issue = blk8_commit[0];
wire capture_b8_c2_s39_enable_source_issue = blk8_commit[2];
wire capture_b8_c4_s1_enable_source_issue = blk8_commit[4];
wire capture_b8_c4_s3_enable_source_issue = blk8_commit[4];
wire capture_b14_c0_s0_enable_source_issue = blk14_commit[0];
wire capture_b14_c2_s39_enable_source_issue = blk14_commit[2];
wire capture_b14_c3_s1_enable_source_issue = blk14_commit[3];
wire capture_b14_c4_s1_enable_source_issue = blk14_commit[4];
wire capture_b21_c0_s0_enable_source_issue = blk21_commit[0];
wire capture_b21_c2_s39_enable_source_issue = blk21_commit[2];
wire capture_b21_c3_s1_enable_source_issue = blk21_commit[3];
wire capture_b21_c4_s1_enable_source_issue = blk21_commit[4];
wire capture_b28_c0_s0_enable_source_issue = blk28_commit[0];
wire capture_b28_c2_s39_enable_source_issue = blk28_commit[2];
wire capture_b28_c3_s1_enable_source_issue = blk28_commit[3];
wire capture_b28_c4_s1_enable_source_issue = blk28_commit[4];
wire capture_b35_c0_s0_enable_source_issue = blk35_commit[0];
wire capture_b35_c2_s39_enable_source_issue = blk35_commit[2];
wire capture_b35_c3_s1_enable_source_issue = blk35_commit[3];
wire capture_b35_c4_s1_enable_source_issue = blk35_commit[4];
wire capture_b42_c0_s0_enable_source_issue = blk42_commit[0];
wire capture_b42_c2_s39_enable_source_issue = blk42_commit[2];
wire capture_b42_c3_s1_enable_source_issue = blk42_commit[3];
wire capture_b42_c4_s1_enable_source_issue = blk42_commit[4];
wire capture_b49_c0_s0_enable_source_issue = blk49_commit[0];
wire capture_b49_c2_s39_enable_source_issue = blk49_commit[2];
wire capture_b49_c3_s1_enable_source_issue = blk49_commit[3];
wire capture_b49_c4_s1_enable_source_issue = blk49_commit[4];
wire capture_b56_c0_s0_enable_source_issue = blk56_commit[0];
wire capture_b56_c2_s39_enable_source_issue = blk56_commit[2];
wire capture_b56_c3_s1_enable_source_issue = blk56_commit[3];
wire capture_b56_c4_s1_enable_source_issue = blk56_commit[4];
wire capture_b63_c0_s0_enable_source_issue = blk63_commit[0];
wire capture_b63_c2_s39_enable_source_issue = blk63_commit[2];
wire capture_b63_c3_s1_enable_source_issue = blk63_commit[3];
wire capture_b63_c4_s1_enable_source_issue = blk63_commit[4];
wire capture_b86_c1_s1_enable_source_issue = blk86_commit[1];
wire capture_b98_c0_s15_enable_source_issue = blk98_commit[0];
wire capture_b98_c0_s18_enable_source_issue = blk98_commit[0];
wire capture_b98_c0_s30_enable_source_issue = blk98_commit[0];
wire capture_b98_c3_s28_enable_source_issue = blk98_commit[3];
wire capture_b98_c4_s1_enable_source_issue = blk98_commit[4];
wire capture_b98_c5_s1_enable_source_issue = blk98_commit[5];
wire capture_b155_c0_s0_enable_source_issue = blk155_commit[0];
wire capture_b155_c2_s39_enable_source_issue = blk155_commit[2];
wire capture_b155_c4_s1_enable_source_issue = blk155_commit[4];
wire capture_b155_c4_s3_enable_source_issue = blk155_commit[4];
wire capture_b156_c0_s0_enable_source_issue = blk156_commit[0];
wire capture_b156_c2_s39_enable_source_issue = blk156_commit[2];
wire capture_b156_c4_s1_enable_source_issue = blk156_commit[4];
wire capture_b156_c4_s3_enable_source_issue = blk156_commit[4];
wire capture_b162_c0_s0_enable_source_issue = blk162_commit[0];
wire capture_b162_c2_s39_enable_source_issue = blk162_commit[2];
wire capture_b162_c3_s1_enable_source_issue = blk162_commit[3];
wire capture_b162_c4_s1_enable_source_issue = blk162_commit[4];
wire capture_b169_c0_s0_enable_source_issue = blk169_commit[0];
wire capture_b169_c2_s39_enable_source_issue = blk169_commit[2];
wire capture_b169_c3_s1_enable_source_issue = blk169_commit[3];
wire capture_b169_c4_s1_enable_source_issue = blk169_commit[4];
wire capture_b176_c0_s0_enable_source_issue = blk176_commit[0];
wire capture_b176_c2_s39_enable_source_issue = blk176_commit[2];
wire capture_b176_c3_s1_enable_source_issue = blk176_commit[3];
wire capture_b176_c4_s1_enable_source_issue = blk176_commit[4];
wire capture_b183_c0_s0_enable_source_issue = blk183_commit[0];
wire capture_b183_c2_s39_enable_source_issue = blk183_commit[2];
wire capture_b183_c3_s1_enable_source_issue = blk183_commit[3];
wire capture_b183_c4_s1_enable_source_issue = blk183_commit[4];
wire capture_b190_c0_s0_enable_source_issue = blk190_commit[0];
wire capture_b190_c2_s39_enable_source_issue = blk190_commit[2];
wire capture_b190_c3_s1_enable_source_issue = blk190_commit[3];
wire capture_b190_c4_s1_enable_source_issue = blk190_commit[4];
wire capture_b197_c0_s0_enable_source_issue = blk197_commit[0];
wire capture_b197_c2_s39_enable_source_issue = blk197_commit[2];
wire capture_b197_c3_s1_enable_source_issue = blk197_commit[3];
wire capture_b197_c4_s1_enable_source_issue = blk197_commit[4];
wire capture_b204_c0_s0_enable_source_issue = blk204_commit[0];
wire capture_b204_c2_s39_enable_source_issue = blk204_commit[2];
wire capture_b204_c3_s1_enable_source_issue = blk204_commit[3];
wire capture_b204_c4_s1_enable_source_issue = blk204_commit[4];
wire capture_b211_c0_s0_enable_source_issue = blk211_commit[0];
wire capture_b211_c2_s39_enable_source_issue = blk211_commit[2];
wire capture_b211_c3_s1_enable_source_issue = blk211_commit[3];
wire capture_b211_c4_s1_enable_source_issue = blk211_commit[4];
wire capture_b218_c0_s4_enable_source_issue = blk218_commit[0];
wire capture_b218_c0_s6_enable_source_issue = blk218_commit[0];
wire capture_b218_c0_s7_enable_source_issue = blk218_commit[0];
wire capture_b218_c1_s0_enable_source_issue = blk218_commit[1];
wire capture_b218_c1_s0_enable_source_physical0_valid = capture_b218_c1_s0_enable_source_physical0_valid_q;
wire capture_b218_c2_s0_enable_source_issue = blk218_commit[2];
wire capture_b218_c2_s0_enable_source_physical0_valid = capture_b218_c2_s0_enable_source_physical0_valid_q;
wire capture_b221_c0_s0_enable_source_issue = blk221_commit[0];
wire lreg_shared_w1_0_mux_0_value = (capture_b7_c4_s1_enable_source_issue ? direct_out_b7_c4_s1_use_e4_exclude_c4_s1 : direct_out_b8_c4_s1_use_e4_exclude_c4_s1);
wire lreg_shared_w1_0_mux_0_valid = (capture_b7_c4_s1_enable_source_issue | capture_b8_c4_s1_enable_source_issue);
wire lreg_shared_w1_0_mux_1_value = (capture_b14_c4_s1_enable_source_issue ? direct_out_b14_c4_s1_use_e4_exclude_c4_s1 : direct_out_b21_c4_s1_use_e4_exclude_c4_s1);
wire lreg_shared_w1_0_mux_1_valid = (capture_b14_c4_s1_enable_source_issue | capture_b21_c4_s1_enable_source_issue);
wire lreg_shared_w1_0_mux_2_value = (capture_b28_c4_s1_enable_source_issue ? direct_out_b28_c4_s1_use_e4_exclude_c4_s1 : direct_out_b35_c4_s1_use_e4_exclude_c4_s1);
wire lreg_shared_w1_0_mux_2_valid = (capture_b28_c4_s1_enable_source_issue | capture_b35_c4_s1_enable_source_issue);
wire lreg_shared_w1_0_mux_3_value = (capture_b42_c4_s1_enable_source_issue ? direct_out_b42_c4_s1_use_e4_exclude_c4_s1 : direct_out_b49_c4_s1_use_e4_exclude_c4_s1);
wire lreg_shared_w1_0_mux_3_valid = (capture_b42_c4_s1_enable_source_issue | capture_b49_c4_s1_enable_source_issue);
wire lreg_shared_w1_0_mux_4_value = (capture_b56_c4_s1_enable_source_issue ? direct_out_b56_c4_s1_use_e4_exclude_c4_s1 : direct_out_b63_c4_s1_use_e4_exclude_c4_s1);
wire lreg_shared_w1_0_mux_4_valid = (capture_b56_c4_s1_enable_source_issue | capture_b63_c4_s1_enable_source_issue);
wire lreg_shared_w1_0_mux_5_value = (capture_b86_c1_s1_enable_source_issue ? direct_out_b86_c1_s1_use_e1_exclude_c1_s1 : direct_out_b98_c5_s1_use_e5_exclude_c5_s1);
wire lreg_shared_w1_0_mux_5_valid = (capture_b86_c1_s1_enable_source_issue | capture_b98_c5_s1_enable_source_issue);
wire lreg_shared_w1_0_mux_6_value = (capture_b155_c4_s1_enable_source_issue ? direct_out_b155_c4_s1_use_e4_exclude_c4_s1 : direct_out_b156_c4_s1_use_e4_exclude_c4_s1);
wire lreg_shared_w1_0_mux_6_valid = (capture_b155_c4_s1_enable_source_issue | capture_b156_c4_s1_enable_source_issue);
wire lreg_shared_w1_0_mux_7_value = (capture_b162_c4_s1_enable_source_issue ? direct_out_b162_c4_s1_use_e4_exclude_c4_s1 : direct_out_b169_c4_s1_use_e4_exclude_c4_s1);
wire lreg_shared_w1_0_mux_7_valid = (capture_b162_c4_s1_enable_source_issue | capture_b169_c4_s1_enable_source_issue);
wire lreg_shared_w1_0_mux_8_value = (capture_b176_c4_s1_enable_source_issue ? direct_out_b176_c4_s1_use_e4_exclude_c4_s1 : direct_out_b183_c4_s1_use_e4_exclude_c4_s1);
wire lreg_shared_w1_0_mux_8_valid = (capture_b176_c4_s1_enable_source_issue | capture_b183_c4_s1_enable_source_issue);
wire lreg_shared_w1_0_mux_9_value = (capture_b190_c4_s1_enable_source_issue ? direct_out_b190_c4_s1_use_e4_exclude_c4_s1 : direct_out_b197_c4_s1_use_e4_exclude_c4_s1);
wire lreg_shared_w1_0_mux_9_valid = (capture_b190_c4_s1_enable_source_issue | capture_b197_c4_s1_enable_source_issue);
wire lreg_shared_w1_0_mux_10_value = (capture_b204_c4_s1_enable_source_issue ? direct_out_b204_c4_s1_use_e4_exclude_c4_s1 : direct_out_b211_c4_s1_use_e4_exclude_c4_s1);
wire lreg_shared_w1_0_mux_11_value = (lreg_shared_w1_0_mux_0_valid ? lreg_shared_w1_0_mux_0_value : lreg_shared_w1_0_mux_1_value);
wire lreg_shared_w1_0_mux_11_valid = (lreg_shared_w1_0_mux_0_valid | lreg_shared_w1_0_mux_1_valid);
wire lreg_shared_w1_0_mux_12_value = (lreg_shared_w1_0_mux_2_valid ? lreg_shared_w1_0_mux_2_value : lreg_shared_w1_0_mux_3_value);
wire lreg_shared_w1_0_mux_12_valid = (lreg_shared_w1_0_mux_2_valid | lreg_shared_w1_0_mux_3_valid);
wire lreg_shared_w1_0_mux_13_value = (lreg_shared_w1_0_mux_4_valid ? lreg_shared_w1_0_mux_4_value : lreg_shared_w1_0_mux_5_value);
wire lreg_shared_w1_0_mux_13_valid = (lreg_shared_w1_0_mux_4_valid | lreg_shared_w1_0_mux_5_valid);
wire lreg_shared_w1_0_mux_14_value = (lreg_shared_w1_0_mux_6_valid ? lreg_shared_w1_0_mux_6_value : lreg_shared_w1_0_mux_7_value);
wire lreg_shared_w1_0_mux_14_valid = (lreg_shared_w1_0_mux_6_valid | lreg_shared_w1_0_mux_7_valid);
wire lreg_shared_w1_0_mux_15_value = (lreg_shared_w1_0_mux_8_valid ? lreg_shared_w1_0_mux_8_value : lreg_shared_w1_0_mux_9_value);
wire lreg_shared_w1_0_mux_15_valid = (lreg_shared_w1_0_mux_8_valid | lreg_shared_w1_0_mux_9_valid);
wire lreg_shared_w1_0_mux_16_value = (lreg_shared_w1_0_mux_11_valid ? lreg_shared_w1_0_mux_11_value : lreg_shared_w1_0_mux_12_value);
wire lreg_shared_w1_0_mux_16_valid = (lreg_shared_w1_0_mux_11_valid | lreg_shared_w1_0_mux_12_valid);
wire lreg_shared_w1_0_mux_17_value = (lreg_shared_w1_0_mux_13_valid ? lreg_shared_w1_0_mux_13_value : lreg_shared_w1_0_mux_14_value);
wire lreg_shared_w1_0_mux_17_valid = (lreg_shared_w1_0_mux_13_valid | lreg_shared_w1_0_mux_14_valid);
wire lreg_shared_w1_0_mux_18_value = (lreg_shared_w1_0_mux_15_valid ? lreg_shared_w1_0_mux_15_value : lreg_shared_w1_0_mux_10_value);
wire lreg_shared_w1_0_mux_19_value = (lreg_shared_w1_0_mux_16_valid ? lreg_shared_w1_0_mux_16_value : lreg_shared_w1_0_mux_17_value);
wire lreg_shared_w1_0_mux_19_valid = (lreg_shared_w1_0_mux_16_valid | lreg_shared_w1_0_mux_17_valid);
wire lreg_shared_w1_0_mux_20_value = (lreg_shared_w1_0_mux_19_valid ? lreg_shared_w1_0_mux_19_value : lreg_shared_w1_0_mux_18_value);
wire lreg_shared_w1_0_val = lreg_shared_w1_0_q;
wire [9:0] lreg_shared_w10_1_mux_0_value = (capture_b7_c2_s39_enable_source_issue ? direct_out_b7_c2_s39_use_e2_exclude_c2_s39 : direct_out_b8_c2_s39_use_e2_exclude_c2_s39);
wire lreg_shared_w10_1_mux_0_valid = (capture_b7_c2_s39_enable_source_issue | capture_b8_c2_s39_enable_source_issue);
wire [9:0] lreg_shared_w10_1_mux_1_value = (capture_b155_c2_s39_enable_source_issue ? direct_out_b155_c2_s39_use_e2_exclude_c2_s39 : direct_out_b156_c2_s39_use_e2_exclude_c2_s39);
wire [9:0] lreg_shared_w10_1_mux_2_value = (lreg_shared_w10_1_mux_0_valid ? lreg_shared_w10_1_mux_0_value : lreg_shared_w10_1_mux_1_value);
wire [9:0] lreg_shared_w10_1_val = lreg_shared_w10_1_q;
wire lreg_shared_w10_2_mux_enc0_0 = (|{capture_b21_c2_s39_enable_source_issue, capture_b35_c2_s39_enable_source_issue, capture_b49_c2_s39_enable_source_issue, capture_b63_c2_s39_enable_source_issue, capture_b162_c2_s39_enable_source_issue, capture_b176_c2_s39_enable_source_issue});
wire lreg_shared_w10_2_mux_enc0_1 = (|{capture_b190_c2_s39_enable_source_issue, capture_b204_c2_s39_enable_source_issue});
wire lreg_shared_w10_2_mux_enc0_2 = (|{lreg_shared_w10_2_mux_enc0_0, lreg_shared_w10_2_mux_enc0_1});
wire lreg_shared_w10_2_mux_enc1_3 = (|{capture_b28_c2_s39_enable_source_issue, capture_b35_c2_s39_enable_source_issue, capture_b56_c2_s39_enable_source_issue, capture_b63_c2_s39_enable_source_issue, capture_b169_c2_s39_enable_source_issue, capture_b176_c2_s39_enable_source_issue});
wire lreg_shared_w10_2_mux_enc1_4 = (|{capture_b197_c2_s39_enable_source_issue, capture_b204_c2_s39_enable_source_issue});
wire lreg_shared_w10_2_mux_enc1_5 = (|{lreg_shared_w10_2_mux_enc1_3, lreg_shared_w10_2_mux_enc1_4});
wire lreg_shared_w10_2_mux_enc2_6 = (|{capture_b42_c2_s39_enable_source_issue, capture_b49_c2_s39_enable_source_issue, capture_b56_c2_s39_enable_source_issue, capture_b63_c2_s39_enable_source_issue, capture_b183_c2_s39_enable_source_issue, capture_b190_c2_s39_enable_source_issue});
wire lreg_shared_w10_2_mux_enc2_8 = (|{lreg_shared_w10_2_mux_enc2_6, lreg_shared_w10_2_mux_enc1_4});
wire lreg_shared_w10_2_mux_enc3_9 = (|{capture_b98_c3_s28_enable_source_issue, capture_b162_c2_s39_enable_source_issue, capture_b169_c2_s39_enable_source_issue, capture_b176_c2_s39_enable_source_issue, capture_b183_c2_s39_enable_source_issue, capture_b190_c2_s39_enable_source_issue});
wire lreg_shared_w10_2_mux_enc3_11 = (|{lreg_shared_w10_2_mux_enc3_9, lreg_shared_w10_2_mux_enc1_4});
wire [9:0] lreg_shared_w10_2_mux_bm12 = (lreg_shared_w10_2_mux_enc0_2 ? direct_out_b21_c2_s39_use_e2_exclude_c2_s39 : direct_out_b14_c2_s39_use_e2_exclude_c2_s39);
wire [9:0] lreg_shared_w10_2_mux_bm13 = (lreg_shared_w10_2_mux_enc0_2 ? direct_out_b35_c2_s39_use_e2_exclude_c2_s39 : direct_out_b28_c2_s39_use_e2_exclude_c2_s39);
wire [9:0] lreg_shared_w10_2_mux_bm14 = (lreg_shared_w10_2_mux_enc0_2 ? direct_out_b49_c2_s39_use_e2_exclude_c2_s39 : direct_out_b42_c2_s39_use_e2_exclude_c2_s39);
wire [9:0] lreg_shared_w10_2_mux_bm15 = (lreg_shared_w10_2_mux_enc0_2 ? direct_out_b63_c2_s39_use_e2_exclude_c2_s39 : direct_out_b56_c2_s39_use_e2_exclude_c2_s39);
wire [9:0] lreg_shared_w10_2_mux_bm16 = (lreg_shared_w10_2_mux_enc0_2 ? direct_out_b162_c2_s39_use_e2_exclude_c2_s39 : direct_out_b98_c3_s28_use_e3_exclude_c3_s28);
wire [9:0] lreg_shared_w10_2_mux_bm17 = (lreg_shared_w10_2_mux_enc0_2 ? direct_out_b176_c2_s39_use_e2_exclude_c2_s39 : direct_out_b169_c2_s39_use_e2_exclude_c2_s39);
wire [9:0] lreg_shared_w10_2_mux_bm18 = (lreg_shared_w10_2_mux_enc0_2 ? direct_out_b190_c2_s39_use_e2_exclude_c2_s39 : direct_out_b183_c2_s39_use_e2_exclude_c2_s39);
wire [9:0] lreg_shared_w10_2_mux_bm19 = (lreg_shared_w10_2_mux_enc0_2 ? direct_out_b204_c2_s39_use_e2_exclude_c2_s39 : direct_out_b197_c2_s39_use_e2_exclude_c2_s39);
wire [9:0] lreg_shared_w10_2_mux_bm20 = (lreg_shared_w10_2_mux_enc1_5 ? lreg_shared_w10_2_mux_bm13 : lreg_shared_w10_2_mux_bm12);
wire [9:0] lreg_shared_w10_2_mux_bm21 = (lreg_shared_w10_2_mux_enc1_5 ? lreg_shared_w10_2_mux_bm15 : lreg_shared_w10_2_mux_bm14);
wire [9:0] lreg_shared_w10_2_mux_bm22 = (lreg_shared_w10_2_mux_enc1_5 ? lreg_shared_w10_2_mux_bm17 : lreg_shared_w10_2_mux_bm16);
wire [9:0] lreg_shared_w10_2_mux_bm23 = (lreg_shared_w10_2_mux_enc1_5 ? lreg_shared_w10_2_mux_bm19 : lreg_shared_w10_2_mux_bm18);
wire [9:0] lreg_shared_w10_2_mux_bm24 = (lreg_shared_w10_2_mux_enc2_8 ? lreg_shared_w10_2_mux_bm21 : lreg_shared_w10_2_mux_bm20);
wire [9:0] lreg_shared_w10_2_mux_bm25 = (lreg_shared_w10_2_mux_enc2_8 ? lreg_shared_w10_2_mux_bm23 : lreg_shared_w10_2_mux_bm22);
wire [9:0] lreg_shared_w10_2_mux_bm26 = (lreg_shared_w10_2_mux_enc3_11 ? lreg_shared_w10_2_mux_bm25 : lreg_shared_w10_2_mux_bm24);
wire [9:0] lreg_shared_w10_2_mux_bm27 = (capture_b211_c2_s39_enable_source_issue ? direct_out_b211_c2_s39_use_e2_exclude_c2_s39 : lreg_shared_w10_2_mux_bm26);
wire [9:0] lreg_shared_w10_2_val = lreg_shared_w10_2_q;
wire lreg_shared_w10_3_mux_enc0_0 = (|{capture_b21_c3_s1_enable_source_issue, capture_b35_c3_s1_enable_source_issue, capture_b49_c3_s1_enable_source_issue, capture_b63_c3_s1_enable_source_issue, capture_b162_c3_s1_enable_source_issue, capture_b176_c3_s1_enable_source_issue});
wire lreg_shared_w10_3_mux_enc0_1 = (|{capture_b190_c3_s1_enable_source_issue, capture_b204_c3_s1_enable_source_issue});
wire lreg_shared_w10_3_mux_enc0_2 = (|{lreg_shared_w10_3_mux_enc0_0, lreg_shared_w10_3_mux_enc0_1});
wire lreg_shared_w10_3_mux_enc1_3 = (|{capture_b28_c3_s1_enable_source_issue, capture_b35_c3_s1_enable_source_issue, capture_b56_c3_s1_enable_source_issue, capture_b63_c3_s1_enable_source_issue, capture_b169_c3_s1_enable_source_issue, capture_b176_c3_s1_enable_source_issue});
wire lreg_shared_w10_3_mux_enc1_4 = (|{capture_b197_c3_s1_enable_source_issue, capture_b204_c3_s1_enable_source_issue});
wire lreg_shared_w10_3_mux_enc1_5 = (|{lreg_shared_w10_3_mux_enc1_3, lreg_shared_w10_3_mux_enc1_4});
wire lreg_shared_w10_3_mux_enc2_6 = (|{capture_b42_c3_s1_enable_source_issue, capture_b49_c3_s1_enable_source_issue, capture_b56_c3_s1_enable_source_issue, capture_b63_c3_s1_enable_source_issue, capture_b183_c3_s1_enable_source_issue, capture_b190_c3_s1_enable_source_issue});
wire lreg_shared_w10_3_mux_enc2_8 = (|{lreg_shared_w10_3_mux_enc2_6, lreg_shared_w10_3_mux_enc1_4});
wire lreg_shared_w10_3_mux_enc3_9 = (|{capture_b98_c4_s1_enable_source_issue, capture_b162_c3_s1_enable_source_issue, capture_b169_c3_s1_enable_source_issue, capture_b176_c3_s1_enable_source_issue, capture_b183_c3_s1_enable_source_issue, capture_b190_c3_s1_enable_source_issue});
wire lreg_shared_w10_3_mux_enc3_11 = (|{lreg_shared_w10_3_mux_enc3_9, lreg_shared_w10_3_mux_enc1_4});
wire [9:0] lreg_shared_w10_3_mux_bm12 = (lreg_shared_w10_3_mux_enc0_2 ? direct_out_b21_c3_s1_use_e3_exclude_c3_s1 : direct_out_b14_c3_s1_use_e3_exclude_c3_s1);
wire [9:0] lreg_shared_w10_3_mux_bm13 = (lreg_shared_w10_3_mux_enc0_2 ? direct_out_b35_c3_s1_use_e3_exclude_c3_s1 : direct_out_b28_c3_s1_use_e3_exclude_c3_s1);
wire [9:0] lreg_shared_w10_3_mux_bm14 = (lreg_shared_w10_3_mux_enc0_2 ? direct_out_b49_c3_s1_use_e3_exclude_c3_s1 : direct_out_b42_c3_s1_use_e3_exclude_c3_s1);
wire [9:0] lreg_shared_w10_3_mux_bm15 = (lreg_shared_w10_3_mux_enc0_2 ? direct_out_b63_c3_s1_use_e3_exclude_c3_s1 : direct_out_b56_c3_s1_use_e3_exclude_c3_s1);
wire [9:0] lreg_shared_w10_3_mux_bm16 = (lreg_shared_w10_3_mux_enc0_2 ? direct_out_b162_c3_s1_use_e3_exclude_c3_s1 : direct_out_b98_c4_s1_use_e4_exclude_c4_s1);
wire [9:0] lreg_shared_w10_3_mux_bm17 = (lreg_shared_w10_3_mux_enc0_2 ? direct_out_b176_c3_s1_use_e3_exclude_c3_s1 : direct_out_b169_c3_s1_use_e3_exclude_c3_s1);
wire [9:0] lreg_shared_w10_3_mux_bm18 = (lreg_shared_w10_3_mux_enc0_2 ? direct_out_b190_c3_s1_use_e3_exclude_c3_s1 : direct_out_b183_c3_s1_use_e3_exclude_c3_s1);
wire [9:0] lreg_shared_w10_3_mux_bm19 = (lreg_shared_w10_3_mux_enc0_2 ? direct_out_b204_c3_s1_use_e3_exclude_c3_s1 : direct_out_b197_c3_s1_use_e3_exclude_c3_s1);
wire [9:0] lreg_shared_w10_3_mux_bm20 = (lreg_shared_w10_3_mux_enc1_5 ? lreg_shared_w10_3_mux_bm13 : lreg_shared_w10_3_mux_bm12);
wire [9:0] lreg_shared_w10_3_mux_bm21 = (lreg_shared_w10_3_mux_enc1_5 ? lreg_shared_w10_3_mux_bm15 : lreg_shared_w10_3_mux_bm14);
wire [9:0] lreg_shared_w10_3_mux_bm22 = (lreg_shared_w10_3_mux_enc1_5 ? lreg_shared_w10_3_mux_bm17 : lreg_shared_w10_3_mux_bm16);
wire [9:0] lreg_shared_w10_3_mux_bm23 = (lreg_shared_w10_3_mux_enc1_5 ? lreg_shared_w10_3_mux_bm19 : lreg_shared_w10_3_mux_bm18);
wire [9:0] lreg_shared_w10_3_mux_bm24 = (lreg_shared_w10_3_mux_enc2_8 ? lreg_shared_w10_3_mux_bm21 : lreg_shared_w10_3_mux_bm20);
wire [9:0] lreg_shared_w10_3_mux_bm25 = (lreg_shared_w10_3_mux_enc2_8 ? lreg_shared_w10_3_mux_bm23 : lreg_shared_w10_3_mux_bm22);
wire [9:0] lreg_shared_w10_3_mux_bm26 = (lreg_shared_w10_3_mux_enc3_11 ? lreg_shared_w10_3_mux_bm25 : lreg_shared_w10_3_mux_bm24);
wire [9:0] lreg_shared_w10_3_mux_bm27 = (capture_b211_c3_s1_enable_source_issue ? direct_out_b211_c3_s1_use_e3_exclude_c3_s1 : lreg_shared_w10_3_mux_bm26);
wire [9:0] lreg_shared_w10_3_val = lreg_shared_w10_3_q;
wire [9:0] lreg_shared_w10_4_mux_0_value = (capture_b7_c4_s3_enable_source_issue ? direct_out_b7_c4_s3_use_e4_exclude_c4_s3 : direct_out_b8_c4_s3_use_e4_exclude_c4_s3);
wire lreg_shared_w10_4_mux_0_valid = (capture_b7_c4_s3_enable_source_issue | capture_b8_c4_s3_enable_source_issue);
wire [9:0] lreg_shared_w10_4_mux_1_value = (capture_b155_c4_s3_enable_source_issue ? direct_out_b155_c4_s3_use_e4_exclude_c4_s3 : direct_out_b156_c4_s3_use_e4_exclude_c4_s3);
wire [9:0] lreg_shared_w10_4_mux_2_value = (lreg_shared_w10_4_mux_0_valid ? lreg_shared_w10_4_mux_0_value : lreg_shared_w10_4_mux_1_value);
wire [9:0] lreg_shared_w10_4_val = lreg_shared_w10_4_q;
wire operator0_request = (blk144_r0_live & blk144_commit[1]);
wire operator1_request = (blk216_r0_live & blk216_commit[0]);
wire operator0_body_slot0_live = (operator0_request | operator0_body_slot0_live_q);
wire [1:0] operator0_body_slot0_age = (operator0_request ? 2'd0 : operator0_body_slot0_age_q);
wire [2:0] operator0_body_slot0_scalar0_owner0;
wire operator0_body_operator0_event0_s0 = (operator0_request & (!operator0_body_slot0_age));
wire operator1_body_slot0_live = (operator1_request | operator1_body_slot0_live_q);
wire [1:0] operator1_body_slot0_age = (operator1_request ? 2'd0 : operator1_body_slot0_age_q);
wire [1:0] operator1_body_slot0_age_saved = operator1_body_slot0_age_q;
wire operator1_body_operator1_event0_s0 = (operator1_request & (!operator1_body_slot0_age));
wire operator1_body_operator1_event1_s0 = (operator1_body_slot0_live_q & ($unsigned({{62{1'b0}}, operator1_body_slot0_age_saved}) == $unsigned(64'd2)));
wire [7:0] blk7_write_1_0_4422_data = input_home_p16_head0[7:0];
wire [7:0] blk8_write_1_0_4483_data = input_home_p17_head0[7:0];
wire [31:0] blk12_write_1_0_4110_data = input_home_p18_head0[31:0];
wire [31:0] blk12_write_1_0_4544_data = input_home_p18_head1[31:0];
wire [31:0] blk12_write_1_0_4545_data = input_home_p18_head2[31:0];
wire [31:0] blk12_write_1_0_4546_data = input_home_p18_head3[31:0];
wire [31:0] blk12_write_1_0_4547_data = input_home_p18_head4[31:0];
wire [31:0] blk12_write_1_0_4548_data = input_home_p18_head5[31:0];
wire [31:0] blk12_write_1_0_4549_data = input_home_p18_head6[31:0];
wire [31:0] blk12_write_1_0_4550_data = input_home_p18_head7[31:0];
wire [31:0] blk19_write_1_0_4121_data = input_home_p19_head0[31:0];
wire [31:0] blk19_write_1_0_4610_data = input_home_p19_head1[31:0];
wire [31:0] blk19_write_1_0_4611_data = input_home_p19_head2[31:0];
wire [31:0] blk19_write_1_0_4612_data = input_home_p19_head3[31:0];
wire [31:0] blk19_write_1_0_4613_data = input_home_p19_head4[31:0];
wire [31:0] blk19_write_1_0_4614_data = input_home_p19_head5[31:0];
wire [31:0] blk19_write_1_0_4615_data = input_home_p19_head6[31:0];
wire [31:0] blk19_write_1_0_4616_data = input_home_p19_head7[31:0];
wire [31:0] blk26_write_1_0_4132_data = input_home_p20_head0[31:0];
wire [31:0] blk26_write_1_0_4676_data = input_home_p20_head1[31:0];
wire [31:0] blk26_write_1_0_4677_data = input_home_p20_head2[31:0];
wire [31:0] blk26_write_1_0_4678_data = input_home_p20_head3[31:0];
wire [31:0] blk26_write_1_0_4679_data = input_home_p20_head4[31:0];
wire [31:0] blk26_write_1_0_4680_data = input_home_p20_head5[31:0];
wire [31:0] blk26_write_1_0_4681_data = input_home_p20_head6[31:0];
wire [31:0] blk26_write_1_0_4682_data = input_home_p20_head7[31:0];
wire [31:0] blk33_write_1_0_4143_data = input_home_p21_head0[31:0];
wire [31:0] blk33_write_1_0_4742_data = input_home_p21_head1[31:0];
wire [31:0] blk33_write_1_0_4743_data = input_home_p21_head2[31:0];
wire [31:0] blk33_write_1_0_4744_data = input_home_p21_head3[31:0];
wire [31:0] blk33_write_1_0_4745_data = input_home_p21_head4[31:0];
wire [31:0] blk33_write_1_0_4746_data = input_home_p21_head5[31:0];
wire [31:0] blk33_write_1_0_4747_data = input_home_p21_head6[31:0];
wire [31:0] blk33_write_1_0_4748_data = input_home_p21_head7[31:0];
wire [31:0] blk40_write_1_0_4154_data = input_home_p9_head0[31:0];
wire [31:0] blk40_write_1_0_4808_data = input_home_p9_head1[31:0];
wire [31:0] blk40_write_1_0_4809_data = input_home_p9_head2[31:0];
wire [31:0] blk40_write_1_0_4810_data = input_home_p9_head3[31:0];
wire [31:0] blk40_write_1_0_4811_data = input_home_p9_head4[31:0];
wire [31:0] blk40_write_1_0_4812_data = input_home_p9_head5[31:0];
wire [31:0] blk40_write_1_0_4813_data = input_home_p9_head6[31:0];
wire [31:0] blk40_write_1_0_4814_data = input_home_p9_head7[31:0];
wire [31:0] blk47_write_1_0_4165_data = input_home_p10_head0[31:0];
wire [31:0] blk47_write_1_0_4874_data = input_home_p10_head1[31:0];
wire [31:0] blk47_write_1_0_4875_data = input_home_p10_head2[31:0];
wire [31:0] blk47_write_1_0_4876_data = input_home_p10_head3[31:0];
wire [31:0] blk47_write_1_0_4877_data = input_home_p10_head4[31:0];
wire [31:0] blk47_write_1_0_4878_data = input_home_p10_head5[31:0];
wire [31:0] blk47_write_1_0_4879_data = input_home_p10_head6[31:0];
wire [31:0] blk47_write_1_0_4880_data = input_home_p10_head7[31:0];
wire [31:0] blk54_write_1_0_4176_data = input_home_p11_head0[31:0];
wire [31:0] blk54_write_1_0_4940_data = input_home_p11_head1[31:0];
wire [31:0] blk54_write_1_0_4941_data = input_home_p11_head2[31:0];
wire [31:0] blk54_write_1_0_4942_data = input_home_p11_head3[31:0];
wire [31:0] blk54_write_1_0_4943_data = input_home_p11_head4[31:0];
wire [31:0] blk54_write_1_0_4944_data = input_home_p11_head5[31:0];
wire [31:0] blk54_write_1_0_4945_data = input_home_p11_head6[31:0];
wire [31:0] blk54_write_1_0_4946_data = input_home_p11_head7[31:0];
wire [31:0] blk61_write_1_0_4187_data = input_home_p12_head0[31:0];
wire [31:0] blk61_write_1_0_5006_data = input_home_p12_head1[31:0];
wire [31:0] blk61_write_1_0_5007_data = input_home_p12_head2[31:0];
wire [31:0] blk61_write_1_0_5008_data = input_home_p12_head3[31:0];
wire [31:0] blk61_write_1_0_5009_data = input_home_p12_head4[31:0];
wire [31:0] blk61_write_1_0_5010_data = input_home_p12_head5[31:0];
wire [31:0] blk61_write_1_0_5011_data = input_home_p12_head6[31:0];
wire [31:0] blk61_write_1_0_5012_data = input_home_p12_head7[31:0];
wire [31:0] blk70_write_1_0_4209_data = input_home_p0_head0[31:0];
wire [31:0] blk70_write_1_1_4210_data = input_home_p0_head0[31:0];
wire [31:0] blk70_write_1_2_4211_data = input_home_p0_head0[31:0];
wire [31:0] blk70_write_1_3_4212_data = input_home_p0_head0[31:0];
wire [31:0] blk70_write_1_4_4213_data = input_home_p0_head0[31:0];
wire [31:0] blk70_write_1_5_4214_data = input_home_p0_head0[31:0];
wire [31:0] blk70_write_1_6_4215_data = input_home_p0_head0[31:0];
wire [31:0] blk70_write_1_7_4216_data = input_home_p0_head0[31:0];
wire [7:0] blk155_write_1_0_5300_data = input_home_p16_head0[7:0];
wire [7:0] blk156_write_1_0_5361_data = input_home_p17_head0[7:0];
wire [31:0] blk160_write_1_0_4294_data = input_home_p18_head0[31:0];
wire [31:0] blk160_write_1_0_5422_data = input_home_p18_head1[31:0];
wire [31:0] blk160_write_1_0_5423_data = input_home_p18_head2[31:0];
wire [31:0] blk160_write_1_0_5424_data = input_home_p18_head3[31:0];
wire [31:0] blk160_write_1_0_5425_data = input_home_p18_head4[31:0];
wire [31:0] blk160_write_1_0_5426_data = input_home_p18_head5[31:0];
wire [31:0] blk160_write_1_0_5427_data = input_home_p18_head6[31:0];
wire [31:0] blk160_write_1_0_5428_data = input_home_p18_head7[31:0];
wire [31:0] blk167_write_1_0_4305_data = input_home_p19_head0[31:0];
wire [31:0] blk167_write_1_0_5488_data = input_home_p19_head1[31:0];
wire [31:0] blk167_write_1_0_5489_data = input_home_p19_head2[31:0];
wire [31:0] blk167_write_1_0_5490_data = input_home_p19_head3[31:0];
wire [31:0] blk167_write_1_0_5491_data = input_home_p19_head4[31:0];
wire [31:0] blk167_write_1_0_5492_data = input_home_p19_head5[31:0];
wire [31:0] blk167_write_1_0_5493_data = input_home_p19_head6[31:0];
wire [31:0] blk167_write_1_0_5494_data = input_home_p19_head7[31:0];
wire [31:0] blk174_write_1_0_4316_data = input_home_p20_head0[31:0];
wire [31:0] blk174_write_1_0_5554_data = input_home_p20_head1[31:0];
wire [31:0] blk174_write_1_0_5555_data = input_home_p20_head2[31:0];
wire [31:0] blk174_write_1_0_5556_data = input_home_p20_head3[31:0];
wire [31:0] blk174_write_1_0_5557_data = input_home_p20_head4[31:0];
wire [31:0] blk174_write_1_0_5558_data = input_home_p20_head5[31:0];
wire [31:0] blk174_write_1_0_5559_data = input_home_p20_head6[31:0];
wire [31:0] blk174_write_1_0_5560_data = input_home_p20_head7[31:0];
wire [31:0] blk181_write_1_0_4327_data = input_home_p21_head0[31:0];
wire [31:0] blk181_write_1_0_5620_data = input_home_p21_head1[31:0];
wire [31:0] blk181_write_1_0_5621_data = input_home_p21_head2[31:0];
wire [31:0] blk181_write_1_0_5622_data = input_home_p21_head3[31:0];
wire [31:0] blk181_write_1_0_5623_data = input_home_p21_head4[31:0];
wire [31:0] blk181_write_1_0_5624_data = input_home_p21_head5[31:0];
wire [31:0] blk181_write_1_0_5625_data = input_home_p21_head6[31:0];
wire [31:0] blk181_write_1_0_5626_data = input_home_p21_head7[31:0];
wire [31:0] blk188_write_1_0_4338_data = input_home_p9_head0[31:0];
wire [31:0] blk188_write_1_0_5686_data = input_home_p9_head1[31:0];
wire [31:0] blk188_write_1_0_5687_data = input_home_p9_head2[31:0];
wire [31:0] blk188_write_1_0_5688_data = input_home_p9_head3[31:0];
wire [31:0] blk188_write_1_0_5689_data = input_home_p9_head4[31:0];
wire [31:0] blk188_write_1_0_5690_data = input_home_p9_head5[31:0];
wire [31:0] blk188_write_1_0_5691_data = input_home_p9_head6[31:0];
wire [31:0] blk188_write_1_0_5692_data = input_home_p9_head7[31:0];
wire [31:0] blk195_write_1_0_4349_data = input_home_p10_head0[31:0];
wire [31:0] blk195_write_1_0_5752_data = input_home_p10_head1[31:0];
wire [31:0] blk195_write_1_0_5753_data = input_home_p10_head2[31:0];
wire [31:0] blk195_write_1_0_5754_data = input_home_p10_head3[31:0];
wire [31:0] blk195_write_1_0_5755_data = input_home_p10_head4[31:0];
wire [31:0] blk195_write_1_0_5756_data = input_home_p10_head5[31:0];
wire [31:0] blk195_write_1_0_5757_data = input_home_p10_head6[31:0];
wire [31:0] blk195_write_1_0_5758_data = input_home_p10_head7[31:0];
wire [31:0] blk202_write_1_0_4360_data = input_home_p11_head0[31:0];
wire [31:0] blk202_write_1_0_5818_data = input_home_p11_head1[31:0];
wire [31:0] blk202_write_1_0_5819_data = input_home_p11_head2[31:0];
wire [31:0] blk202_write_1_0_5820_data = input_home_p11_head3[31:0];
wire [31:0] blk202_write_1_0_5821_data = input_home_p11_head4[31:0];
wire [31:0] blk202_write_1_0_5822_data = input_home_p11_head5[31:0];
wire [31:0] blk202_write_1_0_5823_data = input_home_p11_head6[31:0];
wire [31:0] blk202_write_1_0_5824_data = input_home_p11_head7[31:0];
wire [31:0] blk209_write_1_0_4371_data = input_home_p12_head0[31:0];
wire [31:0] blk209_write_1_0_5884_data = input_home_p12_head1[31:0];
wire [31:0] blk209_write_1_0_5885_data = input_home_p12_head2[31:0];
wire [31:0] blk209_write_1_0_5886_data = input_home_p12_head3[31:0];
wire [31:0] blk209_write_1_0_5887_data = input_home_p12_head4[31:0];
wire [31:0] blk209_write_1_0_5888_data = input_home_p12_head5[31:0];
wire [31:0] blk209_write_1_0_5889_data = input_home_p12_head6[31:0];
wire [31:0] blk209_write_1_0_5890_data = input_home_p12_head7[31:0];
wire [31:0] blk66_write_3_0_4200_data;
wire blk66_write_3_0_4200_enable = (blk66_r0_live & blk66_r0_take_0);
wire [31:0] blk66_write_3_0_4203_data;
wire [31:0] blk66_write_3_0_4204_data;
wire [31:0] blk66_write_3_0_4205_data;
wire [31:0] blk66_write_3_0_4206_data;
wire [31:0] blk66_write_3_0_4207_data;
wire [31:0] blk66_write_3_0_4208_data;
wire [31:0] arch_w_r4273_c0_0_value = (blk66_write_3_0_4200_enable ? blk66_write_3_0_4200_data : blk70_write_1_1_4210_data);
wire arch_w_r4273_c0_0_valid = (blk66_write_3_0_4200_enable | blk70_r0_c1_commit);
wire [31:0] arch_w_r4265_c0_0_value = (blk66_write_3_0_4200_enable ? blk66_write_3_0_4208_data : blk70_write_1_2_4211_data);
wire arch_w_r4265_c0_0_valid = (blk66_write_3_0_4200_enable | blk70_r0_c2_commit);
wire [31:0] arch_w_r4266_c0_0_value = (blk66_write_3_0_4200_enable ? blk66_write_3_0_4207_data : blk70_write_1_3_4212_data);
wire arch_w_r4266_c0_0_valid = (blk66_write_3_0_4200_enable | blk70_r0_c3_commit);
wire [31:0] arch_w_r4267_c0_0_value = (blk66_write_3_0_4200_enable ? blk66_write_3_0_4206_data : blk70_write_1_4_4213_data);
wire arch_w_r4267_c0_0_valid = (blk66_write_3_0_4200_enable | blk70_r0_c4_commit);
wire [31:0] arch_w_r4268_c0_0_value = (blk66_write_3_0_4200_enable ? blk66_write_3_0_4205_data : blk70_write_1_5_4214_data);
wire arch_w_r4268_c0_0_valid = (blk66_write_3_0_4200_enable | blk70_r0_c5_commit);
wire [31:0] arch_w_r4269_c0_0_value = (blk66_write_3_0_4200_enable ? blk66_write_3_0_4204_data : blk70_write_1_6_4215_data);
wire arch_w_r4269_c0_0_valid = (blk66_write_3_0_4200_enable | blk70_r0_c6_commit);
wire [31:0] arch_w_r4270_c0_0_value = (blk66_write_3_0_4200_enable ? blk66_write_3_0_4203_data : blk70_write_1_7_4216_data);
wire arch_w_r4270_c0_0_valid = (blk66_write_3_0_4200_enable | blk70_r0_c7_commit);
wire arch_r4422_c0_we = (blk7_c5_token_last & blk7_r0_c5_selected);
wire arch_r4483_c0_we = (blk8_c5_token_last & blk8_r0_c5_selected);
wire arch_r5300_c0_we = (blk155_c5_token_last & blk155_r0_c5_selected);
wire arch_r5361_c0_we = (blk156_c5_token_last & blk156_r0_c5_selected);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_arm10;
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en1 = (blk8_r0_live & blk8_r0_c0_selected);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en2 = (blk14_r0_live & blk14_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en3 = (blk21_r0_live & blk21_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en4 = (blk28_r0_live & blk28_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en5 = (blk35_r0_live & blk35_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en6 = (blk42_r0_live & blk42_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en7 = (blk49_r0_live & blk49_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en8 = (blk56_r0_live & blk56_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en9 = (blk63_r0_live & blk63_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en10 = (blk98_r0_live & blk98_r0_c1_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en11 = (blk155_r0_live & blk155_r0_c0_selected);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en12 = (blk156_r0_live & blk156_r0_c0_selected);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en13 = (blk162_r0_live & blk162_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en14 = (blk169_r0_live & blk169_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en15 = (blk176_r0_live & blk176_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en16 = (blk183_r0_live & blk183_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en17 = (blk190_r0_live & blk190_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en18 = (blk197_r0_live & blk197_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en19 = (blk204_r0_live & blk204_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en20 = (blk211_r0_live & blk211_r0_c0_active);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_0 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en1, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en3, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en5, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en7, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en9, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en11});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_1 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en13, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en15, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en17, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en19});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_0, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_1});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc1_3 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en2, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en3, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en6, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en7, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en10, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en11});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc1_4 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en14, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en15, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en18, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en19});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc1_5 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc1_3, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc1_4});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc2_6 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en4, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en5, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en6, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en7, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en12, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en13});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc2_7 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en14, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en15, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en20});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc2_8 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc2_6, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc2_7});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc3_9 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en8, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en9, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en10, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en11, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en12, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en13});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc3_10 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en14, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en15});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc3_11 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc3_9, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc3_10});
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc4_12 = (|{fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en16, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en17, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en18, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en19, fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_en20});
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm13 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 ? direct_out_b8_c0_s2_use_e0_exclude_c0_s2 : direct_out_b7_c0_s2_use_e0_exclude_c0_s2);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm14 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 ? direct_out_b21_c0_s2_use_e0_exclude_c0_s2 : direct_out_b14_c0_s2_use_e0_exclude_c0_s2);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm15 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 ? direct_out_b35_c0_s2_use_e0_exclude_c0_s2 : direct_out_b28_c0_s2_use_e0_exclude_c0_s2);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm16 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 ? direct_out_b49_c0_s2_use_e0_exclude_c0_s2 : direct_out_b42_c0_s2_use_e0_exclude_c0_s2);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm17 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 ? direct_out_b63_c0_s2_use_e0_exclude_c0_s2 : direct_out_b56_c0_s2_use_e0_exclude_c0_s2);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm18 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 ? direct_out_b155_c0_s2_use_e0_exclude_c0_s2 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_arm10);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm19 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 ? direct_out_b162_c0_s2_use_e0_exclude_c0_s2 : direct_out_b156_c0_s2_use_e0_exclude_c0_s2);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm20 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 ? direct_out_b176_c0_s2_use_e0_exclude_c0_s2 : direct_out_b169_c0_s2_use_e0_exclude_c0_s2);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm21 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 ? direct_out_b190_c0_s2_use_e0_exclude_c0_s2 : direct_out_b183_c0_s2_use_e0_exclude_c0_s2);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm22 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc0_2 ? direct_out_b204_c0_s2_use_e0_exclude_c0_s2 : direct_out_b197_c0_s2_use_e0_exclude_c0_s2);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm23 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc1_5 ? fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm14 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm13);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm24 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc1_5 ? fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm16 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm15);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm25 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc1_5 ? fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm18 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm17);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm26 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc1_5 ? fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm20 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm19);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm27 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc1_5 ? fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm22 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm21);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm28 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc2_8 ? fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm24 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm23);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm29 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc2_8 ? fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm26 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm25);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm30 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc2_8 ? direct_out_b211_c0_s2_use_e0_exclude_c0_s2 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm27);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm31 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc3_11 ? fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm29 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm28);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm32 = (fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_enc4_12 ? fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm30 : fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm31);
wire [6:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_a_drive = (((((((((((((((((((((blk7_c0_execute | blk8_c0_execute) | (blk14_r0_live & blk14_r0_c0_active)) | (blk21_r0_live & blk21_r0_c0_active)) | (blk28_r0_live & blk28_r0_c0_active)) | (blk35_r0_live & blk35_r0_c0_active)) | (blk42_r0_live & blk42_r0_c0_active)) | (blk49_r0_live & blk49_r0_c0_active)) | (blk56_r0_live & blk56_r0_c0_active)) | (blk63_r0_live & blk63_r0_c0_active)) | (blk98_r0_live & blk98_r0_c1_active)) | blk155_c0_execute) | blk156_c0_execute) | (blk162_r0_live & blk162_r0_c0_active)) | (blk169_r0_live & blk169_r0_c0_active)) | (blk176_r0_live & blk176_r0_c0_active)) | (blk183_r0_live & blk183_r0_c0_active)) | (blk190_r0_live & blk190_r0_c0_active)) | (blk197_r0_live & blk197_r0_c0_active)) | (blk204_r0_live & blk204_r0_c0_active)) | (blk211_r0_live & blk211_r0_c0_active)) ? fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_bm32 : 7'd0);
wire fu_c0_int_mul__w15__u7__s9__VDSP1_0_ce_drive = (((((blk7_c0_execute | blk8_c0_execute) | ((blk14_r0_live & blk14_r0_c0_active) | (blk21_r0_live & blk21_r0_c0_active))) | (((blk28_r0_live & blk28_r0_c0_active) | (blk35_r0_live & blk35_r0_c0_active)) | ((blk42_r0_live & blk42_r0_c0_active) | (blk49_r0_live & blk49_r0_c0_active)))) | ((((blk56_r0_live & blk56_r0_c0_active) | (blk63_r0_live & blk63_r0_c0_active)) | ((blk98_r0_live & blk98_r0_c1_active) | blk155_c0_execute)) | ((blk156_c0_execute | (blk162_r0_live & blk162_r0_c0_active)) | ((blk169_r0_live & blk169_r0_c0_active) | (blk176_r0_live & blk176_r0_c0_active))))) | ((((blk183_r0_live & blk183_r0_c0_active) | (blk190_r0_live & blk190_r0_c0_active)) | ((blk197_r0_live & blk197_r0_c0_active) | (blk204_r0_live & blk204_r0_c0_active))) | (blk211_r0_live & blk211_r0_c0_active)));
wire [2:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p1_arm0 = {((({{2{1'b0}}, direct_out_b91_c0_s5_use_e0_exclude_c0_s5} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, direct_out_b91_c0_s5_use_e0_exclude_c0_s5} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, direct_out_b91_c0_s5_use_e0_exclude_c0_s5} >> 32'd0) & 1'b1) != 1'b0)};
wire [2:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_p1_arm0 = {((({{2{1'b0}}, direct_out_b97_c0_s1_use_e0_exclude_c0_s1} >> 32'd2) & 1'b1) != 1'b0), ((({{2{1'b0}}, direct_out_b97_c0_s1_use_e0_exclude_c0_s1} >> 32'd1) & 1'b1) != 1'b0), ((({{2{1'b0}}, direct_out_b97_c0_s1_use_e0_exclude_c0_s1} >> 32'd0) & 1'b1) != 1'b0)};
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg [31:0] arch_r4096;
initial arch_r4096 = 0;
reg [31:0] arch_r4097;
initial arch_r4097 = 0;
reg [31:0] arch_r4098;
initial arch_r4098 = 0;
reg [31:0] arch_r4099;
initial arch_r4099 = 0;
reg [31:0] arch_r4100;
initial arch_r4100 = 0;
reg [31:0] arch_r4101;
initial arch_r4101 = 0;
reg [7:0] arch_r4102;
initial arch_r4102 = 0;
reg [7:0] arch_r4103;
initial arch_r4103 = 0;
reg [31:0] arch_r4104;
initial arch_r4104 = 0;
reg [31:0] arch_r4105;
initial arch_r4105 = 0;
reg [3:0] arch_r4106;
initial arch_r4106 = 4'h8;
reg [31:0] arch_r4107;
initial arch_r4107 = 0;
reg [31:0] arch_r4108;
initial arch_r4108 = 0;
reg [3:0] arch_r4109;
initial arch_r4109 = 0;
reg [31:0] arch_r4110;
initial arch_r4110 = 0;
reg [31:0] arch_r4121;
initial arch_r4121 = 0;
reg [31:0] arch_r4132;
initial arch_r4132 = 0;
reg [31:0] arch_r4143;
initial arch_r4143 = 0;
reg [31:0] arch_r4154;
initial arch_r4154 = 0;
reg [31:0] arch_r4165;
initial arch_r4165 = 0;
reg [31:0] arch_r4176;
initial arch_r4176 = 0;
reg [31:0] arch_r4187;
initial arch_r4187 = 0;
reg [3:0] arch_r4198;
initial arch_r4198 = 0;
reg [7:0] arch_r4202;
initial arch_r4202 = 0;
reg [31:0] arch_r4209;
initial arch_r4209 = 0;
reg [1:0] arch_r4217;
initial arch_r4217 = 0;
reg [2:0] arch_r4219;
initial arch_r4219 = 0;
reg [2:0] arch_r4220;
initial arch_r4220 = 0;
reg [27:0] arch_r4221;
initial arch_r4221 = 0;
reg [3:0] arch_r4222;
initial arch_r4222 = 0;
reg [7:0] arch_r4223;
initial arch_r4223 = 0;
reg [7:0] arch_r4232;
initial arch_r4232 = 0;
reg [7:0] arch_r4233;
initial arch_r4233 = 0;
reg [31:0] arch_r4235;
initial arch_r4235 = 0;
reg [3:0] arch_r4236;
initial arch_r4236 = 0;
reg [7:0] arch_r4244;
initial arch_r4244 = 0;
reg [3:0] arch_r4247;
initial arch_r4247 = 0;
reg [7:0] arch_r4248;
initial arch_r4248 = 0;
reg [7:0] arch_r4250;
initial arch_r4250 = 0;
reg [7:0] arch_r4252;
initial arch_r4252 = 0;
reg [7:0] arch_r4254;
initial arch_r4254 = 0;
reg [7:0] arch_r4256;
initial arch_r4256 = 0;
reg [7:0] arch_r4258;
initial arch_r4258 = 0;
reg [7:0] arch_r4260;
initial arch_r4260 = 0;
reg [7:0] arch_r4262;
initial arch_r4262 = 0;
reg [7:0] arch_r4264;
initial arch_r4264 = 0;
reg [31:0] arch_r4265;
initial arch_r4265 = 0;
reg [31:0] arch_r4266;
initial arch_r4266 = 0;
reg [31:0] arch_r4267;
initial arch_r4267 = 0;
reg [31:0] arch_r4268;
initial arch_r4268 = 0;
reg [31:0] arch_r4269;
initial arch_r4269 = 0;
reg [31:0] arch_r4270;
initial arch_r4270 = 0;
reg [7:0] arch_r4272;
initial arch_r4272 = 0;
reg [31:0] arch_r4273;
initial arch_r4273 = 0;
reg [31:0] arch_r4274;
initial arch_r4274 = 0;
reg [7:0] arch_r4279;
initial arch_r4279 = 0;
reg [3:0] arch_r4280;
initial arch_r4280 = 0;
reg [7:0] arch_r4289;
initial arch_r4289 = 0;
reg [2:0] arch_r4292;
initial arch_r4292 = 0;
reg [31:0] arch_r4294;
initial arch_r4294 = 0;
reg [31:0] arch_r4305;
initial arch_r4305 = 0;
reg [31:0] arch_r4316;
initial arch_r4316 = 0;
reg [31:0] arch_r4327;
initial arch_r4327 = 0;
reg [31:0] arch_r4338;
initial arch_r4338 = 0;
reg [31:0] arch_r4349;
initial arch_r4349 = 0;
reg [31:0] arch_r4360;
initial arch_r4360 = 0;
reg [31:0] arch_r4371;
initial arch_r4371 = 0;
reg [2:0] arch_r4382;
initial arch_r4382 = 0;
reg [19:0] arch_r4384;
initial arch_r4384 = 0;
reg [6:0] arch_r4385;
initial arch_r4385 = 0;
reg [7:0] arch_r4388;
initial arch_r4388 = 0;
reg [31:0] arch_r4389;
initial arch_r4389 = 0;
reg [31:0] arch_r4390;
initial arch_r4390 = 0;
reg [7:0] arch_r4422;
initial arch_r4422 = 0;
reg [7:0] arch_r4483;
initial arch_r4483 = 0;
reg [31:0] arch_r4544;
initial arch_r4544 = 0;
reg [31:0] arch_r4545;
initial arch_r4545 = 0;
reg [31:0] arch_r4546;
initial arch_r4546 = 0;
reg [31:0] arch_r4547;
initial arch_r4547 = 0;
reg [31:0] arch_r4548;
initial arch_r4548 = 0;
reg [31:0] arch_r4549;
initial arch_r4549 = 0;
reg [31:0] arch_r4550;
initial arch_r4550 = 0;
reg [31:0] arch_r4610;
initial arch_r4610 = 0;
reg [31:0] arch_r4611;
initial arch_r4611 = 0;
reg [31:0] arch_r4612;
initial arch_r4612 = 0;
reg [31:0] arch_r4613;
initial arch_r4613 = 0;
reg [31:0] arch_r4614;
initial arch_r4614 = 0;
reg [31:0] arch_r4615;
initial arch_r4615 = 0;
reg [31:0] arch_r4616;
initial arch_r4616 = 0;
reg [31:0] arch_r4676;
initial arch_r4676 = 0;
reg [31:0] arch_r4677;
initial arch_r4677 = 0;
reg [31:0] arch_r4678;
initial arch_r4678 = 0;
reg [31:0] arch_r4679;
initial arch_r4679 = 0;
reg [31:0] arch_r4680;
initial arch_r4680 = 0;
reg [31:0] arch_r4681;
initial arch_r4681 = 0;
reg [31:0] arch_r4682;
initial arch_r4682 = 0;
reg [31:0] arch_r4742;
initial arch_r4742 = 0;
reg [31:0] arch_r4743;
initial arch_r4743 = 0;
reg [31:0] arch_r4744;
initial arch_r4744 = 0;
reg [31:0] arch_r4745;
initial arch_r4745 = 0;
reg [31:0] arch_r4746;
initial arch_r4746 = 0;
reg [31:0] arch_r4747;
initial arch_r4747 = 0;
reg [31:0] arch_r4748;
initial arch_r4748 = 0;
reg [31:0] arch_r4808;
initial arch_r4808 = 0;
reg [31:0] arch_r4809;
initial arch_r4809 = 0;
reg [31:0] arch_r4810;
initial arch_r4810 = 0;
reg [31:0] arch_r4811;
initial arch_r4811 = 0;
reg [31:0] arch_r4812;
initial arch_r4812 = 0;
reg [31:0] arch_r4813;
initial arch_r4813 = 0;
reg [31:0] arch_r4814;
initial arch_r4814 = 0;
reg [31:0] arch_r4874;
initial arch_r4874 = 0;
reg [31:0] arch_r4875;
initial arch_r4875 = 0;
reg [31:0] arch_r4876;
initial arch_r4876 = 0;
reg [31:0] arch_r4877;
initial arch_r4877 = 0;
reg [31:0] arch_r4878;
initial arch_r4878 = 0;
reg [31:0] arch_r4879;
initial arch_r4879 = 0;
reg [31:0] arch_r4880;
initial arch_r4880 = 0;
reg [31:0] arch_r4940;
initial arch_r4940 = 0;
reg [31:0] arch_r4941;
initial arch_r4941 = 0;
reg [31:0] arch_r4942;
initial arch_r4942 = 0;
reg [31:0] arch_r4943;
initial arch_r4943 = 0;
reg [31:0] arch_r4944;
initial arch_r4944 = 0;
reg [31:0] arch_r4945;
initial arch_r4945 = 0;
reg [31:0] arch_r4946;
initial arch_r4946 = 0;
reg [31:0] arch_r5006;
initial arch_r5006 = 0;
reg [31:0] arch_r5007;
initial arch_r5007 = 0;
reg [31:0] arch_r5008;
initial arch_r5008 = 0;
reg [31:0] arch_r5009;
initial arch_r5009 = 0;
reg [31:0] arch_r5010;
initial arch_r5010 = 0;
reg [31:0] arch_r5011;
initial arch_r5011 = 0;
reg [31:0] arch_r5012;
initial arch_r5012 = 0;
reg [3:0] arch_r5070;
initial arch_r5070 = 0;
reg [28:0] arch_r5085;
initial arch_r5085 = 0;
reg arch_r5093;
initial arch_r5093 = 0;
reg arch_r5094;
initial arch_r5094 = 0;
reg [2:0] arch_r5295;
initial arch_r5295 = 0;
reg [7:0] arch_r5300;
initial arch_r5300 = 0;
reg [7:0] arch_r5361;
initial arch_r5361 = 0;
reg [31:0] arch_r5422;
initial arch_r5422 = 0;
reg [31:0] arch_r5423;
initial arch_r5423 = 0;
reg [31:0] arch_r5424;
initial arch_r5424 = 0;
reg [31:0] arch_r5425;
initial arch_r5425 = 0;
reg [31:0] arch_r5426;
initial arch_r5426 = 0;
reg [31:0] arch_r5427;
initial arch_r5427 = 0;
reg [31:0] arch_r5428;
initial arch_r5428 = 0;
reg [31:0] arch_r5488;
initial arch_r5488 = 0;
reg [31:0] arch_r5489;
initial arch_r5489 = 0;
reg [31:0] arch_r5490;
initial arch_r5490 = 0;
reg [31:0] arch_r5491;
initial arch_r5491 = 0;
reg [31:0] arch_r5492;
initial arch_r5492 = 0;
reg [31:0] arch_r5493;
initial arch_r5493 = 0;
reg [31:0] arch_r5494;
initial arch_r5494 = 0;
reg [31:0] arch_r5554;
initial arch_r5554 = 0;
reg [31:0] arch_r5555;
initial arch_r5555 = 0;
reg [31:0] arch_r5556;
initial arch_r5556 = 0;
reg [31:0] arch_r5557;
initial arch_r5557 = 0;
reg [31:0] arch_r5558;
initial arch_r5558 = 0;
reg [31:0] arch_r5559;
initial arch_r5559 = 0;
reg [31:0] arch_r5560;
initial arch_r5560 = 0;
reg [31:0] arch_r5620;
initial arch_r5620 = 0;
reg [31:0] arch_r5621;
initial arch_r5621 = 0;
reg [31:0] arch_r5622;
initial arch_r5622 = 0;
reg [31:0] arch_r5623;
initial arch_r5623 = 0;
reg [31:0] arch_r5624;
initial arch_r5624 = 0;
reg [31:0] arch_r5625;
initial arch_r5625 = 0;
reg [31:0] arch_r5626;
initial arch_r5626 = 0;
reg [31:0] arch_r5686;
initial arch_r5686 = 0;
reg [31:0] arch_r5687;
initial arch_r5687 = 0;
reg [31:0] arch_r5688;
initial arch_r5688 = 0;
reg [31:0] arch_r5689;
initial arch_r5689 = 0;
reg [31:0] arch_r5690;
initial arch_r5690 = 0;
reg [31:0] arch_r5691;
initial arch_r5691 = 0;
reg [31:0] arch_r5692;
initial arch_r5692 = 0;
reg [31:0] arch_r5752;
initial arch_r5752 = 0;
reg [31:0] arch_r5753;
initial arch_r5753 = 0;
reg [31:0] arch_r5754;
initial arch_r5754 = 0;
reg [31:0] arch_r5755;
initial arch_r5755 = 0;
reg [31:0] arch_r5756;
initial arch_r5756 = 0;
reg [31:0] arch_r5757;
initial arch_r5757 = 0;
reg [31:0] arch_r5758;
initial arch_r5758 = 0;
reg [31:0] arch_r5818;
initial arch_r5818 = 0;
reg [31:0] arch_r5819;
initial arch_r5819 = 0;
reg [31:0] arch_r5820;
initial arch_r5820 = 0;
reg [31:0] arch_r5821;
initial arch_r5821 = 0;
reg [31:0] arch_r5822;
initial arch_r5822 = 0;
reg [31:0] arch_r5823;
initial arch_r5823 = 0;
reg [31:0] arch_r5824;
initial arch_r5824 = 0;
reg [31:0] arch_r5884;
initial arch_r5884 = 0;
reg [31:0] arch_r5885;
initial arch_r5885 = 0;
reg [31:0] arch_r5886;
initial arch_r5886 = 0;
reg [31:0] arch_r5887;
initial arch_r5887 = 0;
reg [31:0] arch_r5888;
initial arch_r5888 = 0;
reg [31:0] arch_r5889;
initial arch_r5889 = 0;
reg [31:0] arch_r5890;
initial arch_r5890 = 0;
reg [15:0] arch_r5949;
initial arch_r5949 = 0;
reg [8:0] arch_r5965;
initial arch_r5965 = 0;
reg arch_r5985;
initial arch_r5985 = 0;
reg [2:0] arch_r6003;
initial arch_r6003 = 0;
wire [7:0] arch_r4201 = arch_r4103;
wire [31:0] arch_r4199 = arch_r4105;
wire [31:0] arch_r4226 = arch_r4265;
wire [31:0] arch_r4238 = arch_r4265;
wire [31:0] arch_r4227 = arch_r4266;
wire [31:0] arch_r4239 = arch_r4266;
wire [31:0] arch_r4228 = arch_r4267;
wire [31:0] arch_r4240 = arch_r4267;
wire [31:0] arch_r4229 = arch_r4268;
wire [31:0] arch_r4241 = arch_r4268;
wire [31:0] arch_r4230 = arch_r4269;
wire [31:0] arch_r4242 = arch_r4269;
wire [31:0] arch_r4231 = arch_r4270;
wire [31:0] arch_r4243 = arch_r4270;
wire [31:0] arch_r4210 = arch_r4273;
wire [31:0] arch_r4234 = arch_r4273;
wire [31:0] arch_r4245 = arch_r4273;
wire [31:0] arch_r4282 = arch_r4273;
wire [31:0] arch_r4246 = arch_r4274;
wire [6:0] arch_r4386 = arch_r4385;

// FU c0.int_mul__w15__u7__s9__VDSP1[0]
wire [14:0] fu_c0_int_mul__w15__u7__s9__VDSP1_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(15),
    .A_WIDTH(7),
    .B_WIDTH(9),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(15),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w15__u7__s9__VDSP1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(fu_c0_int_mul__w15__u7__s9__VDSP1_0_ce_drive),
    .din0(fu_c0_int_mul__w15__u7__s9__VDSP1_0_a_drive),
    .din1(9'd187),
    .dout(fu_c0_int_mul__w15__u7__s9__VDSP1_0_y)
);

// FU c0.int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11[0]
wire [7:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(8),
    .SHIFT_W(5),
    .OUT_WIDTH(8),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk91_r0_live),
    .sel(2'd0),
    .a(8'd2),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_y)
);

// FU c0.int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11[1]
wire [7:0] fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_y;
siderix_kernel__siderix_alu_shift #(
    .WIDTH(8),
    .SHIFT_W(5),
    .OUT_WIDTH(8),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(1),
    .POISON_IDLE(1)
) u_fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk97_r0_live),
    .sel(2'd0),
    .a(8'd2),
    .shamt({1'b0, 1'b0, 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_p1_arm0) >> 2), 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_p1_arm0) >> 1), 1'($unsigned(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_p1_arm0) >> 0)}),
    .y(fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_y)
);

// bank_28 (512 words × 32 bits)
wire bank_28_p0_en;
wire [8:0] bank_28_p0_addr;
wire signed [31:0] bank_28_p0_wdata;
wire bank_28_p1_en;
wire [8:0] bank_28_p1_addr;
wire signed [31:0] bank_28_p1_rdata;
wire signed [31:0] bank_28_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(9), .DEPTH(512), .RAM_STYLE("block"), .READ_LATENCY(1), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_28 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_28_p0_en),
    .w_addr(bank_28_p0_addr[8:0]),
    .w_data(bank_28_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_28_p1_en),
    .r_addr(bank_28_p1_addr[8:0]),
    .r_data(bank_28_p1_rdata), .r_data_native(bank_28_p1_rdata_native)
);

// bank_39 (32 words × 32 bits)
wire [4:0] bank_39_p0_addr = 5'd0;
wire signed [31:0] bank_39_p0_wdata = 32'd0;
wire bank_39_p1_en;
wire signed [31:0] bank_39_p1_rdata;
wire signed [31:0] bank_39_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(5), .DEPTH(32), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .READ_ONLY(1), .INIT_ENABLE(1), .INIT_WORDS({32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h0, 32'h15, 32'h14, 32'h13, 32'h12, 32'h11, 32'h10, 32'hf, 32'he, 32'hd, 32'hc, 32'hb, 32'ha, 32'h9, 32'h8, 32'h7, 32'h6, 32'h5, 32'h4, 32'h3, 32'h2, 32'h1, 32'h0})) bank_39 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(1'd0),
    .w_addr(bank_39_p0_addr[4:0]),
    .w_data(bank_39_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_39_p1_en),
    .r_addr(direct_out_b218_c0_s0_use_e0_exclude_c0_s0[4:0]),
    .r_data(bank_39_p1_rdata), .r_data_native(bank_39_p1_rdata_native)
);

// bank_41 (8 words × 16 bits)
wire bank_41_p0_en;
wire [2:0] bank_41_p0_addr;
wire signed [15:0] bank_41_p0_wdata;
wire signed [15:0] bank_41_p0_rdata;
wire bank_41_p1_en;
wire [2:0] bank_41_p1_addr;
wire signed [15:0] bank_41_p1_rdata;
wire signed [15:0] bank_41_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(16), .ADDR_W(3), .DEPTH(8), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(16), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_41 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_41_p0_en),
    .w_addr(bank_41_p0_addr[2:0]),
    .w_data(bank_41_p0_wdata[15:0]),
    .w_be(1'd1),
    .r_en(bank_41_p1_en),
    .r_addr(bank_41_p1_addr[2:0]),
    .r_data(bank_41_p1_rdata), .r_data_native(bank_41_p1_rdata_native)
);

// Registered-read memory load pipeline

// Producer-qualified local completion-value registers
reg [7:0] lreg_b7_c0_s0_0;
reg [7:0] lreg_b8_c0_s0_0;
reg [7:0] lreg_b14_c0_s0_0;
reg [7:0] lreg_b21_c0_s0_0;
reg [7:0] lreg_b28_c0_s0_0;
reg [7:0] lreg_b35_c0_s0_0;
reg [7:0] lreg_b42_c0_s0_0;
reg [7:0] lreg_b49_c0_s0_0;
reg [7:0] lreg_b56_c0_s0_0;
reg [7:0] lreg_b63_c0_s0_0;
reg [7:0] lreg_b98_c0_s15_15;
reg [6:0] lreg_b98_c0_s18_18;
reg [8:0] lreg_b98_c0_s30_30;
reg [7:0] lreg_b155_c0_s0_0;
reg [7:0] lreg_b156_c0_s0_0;
reg [7:0] lreg_b162_c0_s0_0;
reg [7:0] lreg_b169_c0_s0_0;
reg [7:0] lreg_b176_c0_s0_0;
reg [7:0] lreg_b183_c0_s0_0;
reg [7:0] lreg_b190_c0_s0_0;
reg [7:0] lreg_b197_c0_s0_0;
reg [7:0] lreg_b204_c0_s0_0;
reg [7:0] lreg_b211_c0_s0_0;
reg [31:0] lreg_b218_c0_s4_4;
reg [31:0] lreg_b218_c0_s6_6;
reg [31:0] lreg_b218_c0_s7_7;
reg [31:0] lreg_b218_c1_s0_0;
wire [31:0] lreg_b218_c1_s0_0_read_capture_b218_c1_s0_row_read_e2_age1_r0;
reg [31:0] lreg_b218_c2_s0_0;
wire [31:0] lreg_b218_c2_s0_0_read_capture_b218_c2_s0_row_read_e3_age1_r0;
reg [31:0] lreg_b221_c0_s0_0;

wire rr_f1_i0_done;
wire rr_f1_i0_ret;
wire rr_f1_i0_bank_41_p0_en;
wire rr_f1_i0_bank_41_p0_we;
wire rr_f1_i0_bank_41_p0_be;
wire [2:0] rr_f1_i0_bank_41_p0_addr;
wire [15:0] rr_f1_i0_bank_41_p0_wdata;
wire rr_f1_i0_event_memory_0;
`ifdef SIDERIX_OBSERVE
assign u_rr_f1_i0.siderix_observe = siderix_observe;
assign u_rr_f1_i0.siderix_clock = siderix_clock;
assign u_rr_f1_i0.siderix_transcript = siderix_transcript;
always_comb u_rr_f1_i0.siderix_process = siderix_process;
always_comb u_rr_f1_i0.siderix_input_0 = "";
always_comb u_rr_f1_i0.siderix_input_1 = "";
`endif
wire rr_f1_i1_done;
wire rr_f1_i1_ret;
wire [15:0] rr_f1_i1_out_scalar_0;
wire rr_f1_i1_bank_41_p1_en;
wire rr_f1_i1_bank_41_p1_we;
wire rr_f1_i1_bank_41_p1_be;
wire [2:0] rr_f1_i1_bank_41_p1_addr;
wire [15:0] rr_f1_i1_bank_41_p1_wdata;
wire rr_f1_i1_event_memory_0;
`ifdef SIDERIX_OBSERVE
assign u_rr_f1_i1.siderix_observe = siderix_observe;
assign u_rr_f1_i1.siderix_clock = siderix_clock;
assign u_rr_f1_i1.siderix_transcript = siderix_transcript;
always_comb u_rr_f1_i1.siderix_process = siderix_process;
always_comb u_rr_f1_i1.siderix_input_0 = "";
`endif
assign stream_pin_endpoint0_available = endpoint0_valid;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_handshake;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = endpoint0_valid;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = input_home_p0_head0;
assign stream_pin_endpoint7_available = stream_pin_endpoint7_peer;
assign stream_pin_endpoint7_handshake = endpoint7_handshake;
assign stream_pin_endpoint7_consume = endpoint7_handshake;
assign stream_pin_endpoint7_drained = 1'd1;
assign stream_pin_endpoint7_valid = stream_pin_endpoint7_peer;
assign stream_pin_endpoint7_ready = endpoint7_ready;
assign stream_pin_endpoint7_field0 = stream_pin_endpoint7_ingress0;
assign stream_pin_endpoint8_available = stream_pin_endpoint8_peer;
assign stream_pin_endpoint8_handshake = endpoint8_handshake;
assign stream_pin_endpoint8_consume = endpoint8_handshake;
assign stream_pin_endpoint8_drained = 1'd1;
assign stream_pin_endpoint8_valid = stream_pin_endpoint8_peer;
assign stream_pin_endpoint8_ready = endpoint8_ready;
assign stream_pin_endpoint8_field0 = stream_pin_endpoint8_ingress0;
assign stream_pin_endpoint9_available = endpoint9_valid;
assign stream_pin_endpoint9_handshake = endpoint9_handshake;
assign stream_pin_endpoint9_consume = endpoint9_handshake;
assign stream_pin_endpoint9_drained = 1'd1;
assign stream_pin_endpoint9_valid = endpoint9_valid;
assign stream_pin_endpoint9_ready = endpoint9_ready;
assign stream_pin_endpoint9_field0 = input_home_p9_head0;
assign stream_pin_endpoint9_field1 = input_home_p9_head1;
assign stream_pin_endpoint9_field2 = input_home_p9_head2;
assign stream_pin_endpoint9_field3 = input_home_p9_head3;
assign stream_pin_endpoint9_field4 = input_home_p9_head4;
assign stream_pin_endpoint9_field5 = input_home_p9_head5;
assign stream_pin_endpoint9_field6 = input_home_p9_head6;
assign stream_pin_endpoint9_field7 = input_home_p9_head7;
assign stream_pin_endpoint10_available = endpoint10_valid;
assign stream_pin_endpoint10_handshake = endpoint10_handshake;
assign stream_pin_endpoint10_consume = endpoint10_handshake;
assign stream_pin_endpoint10_drained = 1'd1;
assign stream_pin_endpoint10_valid = endpoint10_valid;
assign stream_pin_endpoint10_ready = endpoint10_ready;
assign stream_pin_endpoint10_field0 = input_home_p10_head0;
assign stream_pin_endpoint10_field1 = input_home_p10_head1;
assign stream_pin_endpoint10_field2 = input_home_p10_head2;
assign stream_pin_endpoint10_field3 = input_home_p10_head3;
assign stream_pin_endpoint10_field4 = input_home_p10_head4;
assign stream_pin_endpoint10_field5 = input_home_p10_head5;
assign stream_pin_endpoint10_field6 = input_home_p10_head6;
assign stream_pin_endpoint10_field7 = input_home_p10_head7;
assign stream_pin_endpoint11_available = endpoint11_valid;
assign stream_pin_endpoint11_handshake = endpoint11_handshake;
assign stream_pin_endpoint11_consume = endpoint11_handshake;
assign stream_pin_endpoint11_drained = 1'd1;
assign stream_pin_endpoint11_valid = endpoint11_valid;
assign stream_pin_endpoint11_ready = endpoint11_ready;
assign stream_pin_endpoint11_field0 = input_home_p11_head0;
assign stream_pin_endpoint11_field1 = input_home_p11_head1;
assign stream_pin_endpoint11_field2 = input_home_p11_head2;
assign stream_pin_endpoint11_field3 = input_home_p11_head3;
assign stream_pin_endpoint11_field4 = input_home_p11_head4;
assign stream_pin_endpoint11_field5 = input_home_p11_head5;
assign stream_pin_endpoint11_field6 = input_home_p11_head6;
assign stream_pin_endpoint11_field7 = input_home_p11_head7;
assign stream_pin_endpoint12_available = endpoint12_valid;
assign stream_pin_endpoint12_handshake = endpoint12_handshake;
assign stream_pin_endpoint12_consume = endpoint12_handshake;
assign stream_pin_endpoint12_drained = 1'd1;
assign stream_pin_endpoint12_valid = endpoint12_valid;
assign stream_pin_endpoint12_ready = endpoint12_ready;
assign stream_pin_endpoint12_field0 = input_home_p12_head0;
assign stream_pin_endpoint12_field1 = input_home_p12_head1;
assign stream_pin_endpoint12_field2 = input_home_p12_head2;
assign stream_pin_endpoint12_field3 = input_home_p12_head3;
assign stream_pin_endpoint12_field4 = input_home_p12_head4;
assign stream_pin_endpoint12_field5 = input_home_p12_head5;
assign stream_pin_endpoint12_field6 = input_home_p12_head6;
assign stream_pin_endpoint12_field7 = input_home_p12_head7;
assign stream_pin_endpoint13_available = stream_pin_endpoint13_peer;
assign stream_pin_endpoint13_handshake = endpoint13_handshake;
assign stream_pin_endpoint13_consume = endpoint13_handshake;
assign stream_pin_endpoint13_drained = 1'd1;
assign stream_pin_endpoint13_valid = stream_pin_endpoint13_peer;
assign stream_pin_endpoint13_ready = endpoint13_ready;
assign stream_pin_endpoint13_field0 = stream_pin_endpoint13_ingress0;
assign stream_pin_endpoint14_available = stream_pin_endpoint14_peer;
assign stream_pin_endpoint14_handshake = endpoint14_handshake;
assign stream_pin_endpoint14_consume = endpoint14_handshake;
assign stream_pin_endpoint14_drained = 1'd1;
assign stream_pin_endpoint14_valid = stream_pin_endpoint14_peer;
assign stream_pin_endpoint14_ready = endpoint14_ready;
assign stream_pin_endpoint14_field0 = stream_pin_endpoint14_ingress0;
assign stream_pin_endpoint15_available = stream_pin_endpoint15_peer;
assign stream_pin_endpoint15_handshake = endpoint15_handshake;
assign stream_pin_endpoint15_consume = endpoint15_handshake;
assign stream_pin_endpoint15_drained = 1'd1;
assign stream_pin_endpoint15_valid = stream_pin_endpoint15_peer;
assign stream_pin_endpoint15_ready = endpoint15_ready;
assign stream_pin_endpoint15_field0 = stream_pin_endpoint15_ingress0;
assign stream_pin_endpoint16_available = endpoint16_valid;
assign stream_pin_endpoint16_handshake = endpoint16_handshake;
assign stream_pin_endpoint16_consume = endpoint16_handshake;
assign stream_pin_endpoint16_drained = 1'd1;
assign stream_pin_endpoint16_valid = endpoint16_valid;
assign stream_pin_endpoint16_ready = endpoint16_ready;
assign stream_pin_endpoint16_field0 = input_home_p16_head0;
assign stream_pin_endpoint17_available = endpoint17_valid;
assign stream_pin_endpoint17_handshake = endpoint17_handshake;
assign stream_pin_endpoint17_consume = endpoint17_handshake;
assign stream_pin_endpoint17_drained = 1'd1;
assign stream_pin_endpoint17_valid = endpoint17_valid;
assign stream_pin_endpoint17_ready = endpoint17_ready;
assign stream_pin_endpoint17_field0 = input_home_p17_head0;
assign stream_pin_endpoint18_available = endpoint18_valid;
assign stream_pin_endpoint18_handshake = endpoint18_handshake;
assign stream_pin_endpoint18_consume = endpoint18_handshake;
assign stream_pin_endpoint18_drained = 1'd1;
assign stream_pin_endpoint18_valid = endpoint18_valid;
assign stream_pin_endpoint18_ready = endpoint18_ready;
assign stream_pin_endpoint18_field0 = input_home_p18_head0;
assign stream_pin_endpoint18_field1 = input_home_p18_head1;
assign stream_pin_endpoint18_field2 = input_home_p18_head2;
assign stream_pin_endpoint18_field3 = input_home_p18_head3;
assign stream_pin_endpoint18_field4 = input_home_p18_head4;
assign stream_pin_endpoint18_field5 = input_home_p18_head5;
assign stream_pin_endpoint18_field6 = input_home_p18_head6;
assign stream_pin_endpoint18_field7 = input_home_p18_head7;
assign stream_pin_endpoint19_available = endpoint19_valid;
assign stream_pin_endpoint19_handshake = endpoint19_handshake;
assign stream_pin_endpoint19_consume = endpoint19_handshake;
assign stream_pin_endpoint19_drained = 1'd1;
assign stream_pin_endpoint19_valid = endpoint19_valid;
assign stream_pin_endpoint19_ready = endpoint19_ready;
assign stream_pin_endpoint19_field0 = input_home_p19_head0;
assign stream_pin_endpoint19_field1 = input_home_p19_head1;
assign stream_pin_endpoint19_field2 = input_home_p19_head2;
assign stream_pin_endpoint19_field3 = input_home_p19_head3;
assign stream_pin_endpoint19_field4 = input_home_p19_head4;
assign stream_pin_endpoint19_field5 = input_home_p19_head5;
assign stream_pin_endpoint19_field6 = input_home_p19_head6;
assign stream_pin_endpoint19_field7 = input_home_p19_head7;
assign stream_pin_endpoint20_available = endpoint20_valid;
assign stream_pin_endpoint20_handshake = endpoint20_handshake;
assign stream_pin_endpoint20_consume = endpoint20_handshake;
assign stream_pin_endpoint20_drained = 1'd1;
assign stream_pin_endpoint20_valid = endpoint20_valid;
assign stream_pin_endpoint20_ready = endpoint20_ready;
assign stream_pin_endpoint20_field0 = input_home_p20_head0;
assign stream_pin_endpoint20_field1 = input_home_p20_head1;
assign stream_pin_endpoint20_field2 = input_home_p20_head2;
assign stream_pin_endpoint20_field3 = input_home_p20_head3;
assign stream_pin_endpoint20_field4 = input_home_p20_head4;
assign stream_pin_endpoint20_field5 = input_home_p20_head5;
assign stream_pin_endpoint20_field6 = input_home_p20_head6;
assign stream_pin_endpoint20_field7 = input_home_p20_head7;
assign stream_pin_endpoint21_available = endpoint21_valid;
assign stream_pin_endpoint21_handshake = endpoint21_handshake;
assign stream_pin_endpoint21_consume = endpoint21_handshake;
assign stream_pin_endpoint21_drained = 1'd1;
assign stream_pin_endpoint21_valid = endpoint21_valid;
assign stream_pin_endpoint21_ready = endpoint21_ready;
assign stream_pin_endpoint21_field0 = input_home_p21_head0;
assign stream_pin_endpoint21_field1 = input_home_p21_head1;
assign stream_pin_endpoint21_field2 = input_home_p21_head2;
assign stream_pin_endpoint21_field3 = input_home_p21_head3;
assign stream_pin_endpoint21_field4 = input_home_p21_head4;
assign stream_pin_endpoint21_field5 = input_home_p21_head5;
assign stream_pin_endpoint21_field6 = input_home_p21_head6;
assign stream_pin_endpoint21_field7 = input_home_p21_head7;
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = 1'd0;
assign stream_pin_endpoint1_quota = endpoint1_quota;
assign stream_pin_endpoint1_enqueue = endpoint1_enqueue;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = stream_enqueue_p1_field0;
assign stream_pin_endpoint1_field1 = stream_enqueue_p1_field1;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = 1'd0;
assign stream_pin_endpoint2_quota = blk101_r0_live;
assign stream_pin_endpoint2_enqueue = blk101_r0_c0_commit;
assign stream_pin_endpoint2_release = 1'd0;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_field0 = stream_payload_b101_c0_p2_r0_f0;
assign stream_pin_endpoint2_field1 = arch_r4234;
assign stream_pin_endpoint2_field2 = arch_r4226;
assign stream_pin_endpoint2_field3 = arch_r4227;
assign stream_pin_endpoint2_field4 = arch_r4228;
assign stream_pin_endpoint2_field5 = arch_r4229;
assign stream_pin_endpoint2_field6 = arch_r4230;
assign stream_pin_endpoint2_field7 = arch_r4231;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = 1'd0;
assign stream_pin_endpoint3_quota = blk107_r0_live;
assign stream_pin_endpoint3_enqueue = blk107_r0_c0_commit;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_field0 = arch_r4246;
assign stream_pin_endpoint3_field1 = arch_r4245;
assign stream_pin_endpoint3_field2 = arch_r4238;
assign stream_pin_endpoint3_field3 = arch_r4239;
assign stream_pin_endpoint3_field4 = arch_r4240;
assign stream_pin_endpoint3_field5 = arch_r4241;
assign stream_pin_endpoint3_field6 = arch_r4242;
assign stream_pin_endpoint3_field7 = arch_r4243;
assign stream_pin_endpoint4_consume = 1'd0;
assign stream_pin_endpoint4_ready = 1'd0;
assign stream_pin_endpoint4_reserved = 1'd0;
assign stream_pin_endpoint4_quota = blk113_r0_live;
assign stream_pin_endpoint4_enqueue = blk113_r0_c0_commit;
assign stream_pin_endpoint4_release = 1'd0;
assign stream_pin_endpoint4_publication = 1'd1;
assign stream_pin_endpoint4_field0 = arch_r4246;
assign stream_pin_endpoint4_field1 = arch_r4245;
assign stream_pin_endpoint4_field2 = arch_r4238;
assign stream_pin_endpoint4_field3 = arch_r4239;
assign stream_pin_endpoint4_field4 = arch_r4240;
assign stream_pin_endpoint4_field5 = arch_r4241;
assign stream_pin_endpoint4_field6 = arch_r4242;
assign stream_pin_endpoint4_field7 = arch_r4243;
assign stream_pin_endpoint5_consume = 1'd0;
assign stream_pin_endpoint5_ready = 1'd0;
assign stream_pin_endpoint5_reserved = 1'd0;
assign stream_pin_endpoint5_quota = blk119_r0_live;
assign stream_pin_endpoint5_enqueue = blk119_r0_c0_commit;
assign stream_pin_endpoint5_release = 1'd0;
assign stream_pin_endpoint5_publication = 1'd1;
assign stream_pin_endpoint5_field0 = arch_r4246;
assign stream_pin_endpoint5_field1 = arch_r4245;
assign stream_pin_endpoint5_field2 = arch_r4238;
assign stream_pin_endpoint5_field3 = arch_r4239;
assign stream_pin_endpoint5_field4 = arch_r4240;
assign stream_pin_endpoint5_field5 = arch_r4241;
assign stream_pin_endpoint5_field6 = arch_r4242;
assign stream_pin_endpoint5_field7 = arch_r4243;
assign stream_pin_endpoint6_consume = 1'd0;
assign stream_pin_endpoint6_ready = 1'd0;
assign stream_pin_endpoint6_reserved = 1'd0;
assign stream_pin_endpoint6_quota = blk125_r0_live;
assign stream_pin_endpoint6_enqueue = blk125_r0_c0_commit;
assign stream_pin_endpoint6_release = 1'd0;
assign stream_pin_endpoint6_publication = 1'd1;
assign stream_pin_endpoint6_field0 = arch_r4246;
assign stream_pin_endpoint6_field1 = arch_r4245;
assign stream_pin_endpoint6_field2 = arch_r4238;
assign stream_pin_endpoint6_field3 = arch_r4239;
assign stream_pin_endpoint6_field4 = arch_r4240;
assign stream_pin_endpoint6_field5 = arch_r4241;
assign stream_pin_endpoint6_field6 = arch_r4242;
assign stream_pin_endpoint6_field7 = arch_r4243;
siderix_kernel__control_f1_region_30_op30 u_rr_f1_i0 (
    .clk(clk),
    .rst_n(rst_n),
    .start(operator0_request),
    .done(rr_f1_i0_done),
    .ret(rr_f1_i0_ret),
    .event_memory_0(rr_f1_i0_event_memory_0),
    .in_param_0(operator0_body_slot0_scalar0_owner0),
    .in_param_1(arch_r4282),
    .bank_41_p0_en(rr_f1_i0_bank_41_p0_en),
    .bank_41_p0_we(rr_f1_i0_bank_41_p0_we),
    .bank_41_p0_addr(rr_f1_i0_bank_41_p0_addr),
    .bank_41_p0_wdata(rr_f1_i0_bank_41_p0_wdata),
    .bank_41_p0_be(rr_f1_i0_bank_41_p0_be),
    .bank_41_p0_rdata(bank_41_p0_rdata)
);
siderix_kernel__control_f1_region_51_op51 u_rr_f1_i1 (
    .clk(clk),
    .rst_n(rst_n),
    .start(operator1_request),
    .done(rr_f1_i1_done),
    .ret(rr_f1_i1_ret),
    .event_memory_0(rr_f1_i1_event_memory_0),
    .out_scalar_0(rr_f1_i1_out_scalar_0),
    .in_param_0(initial_r4382_read),
    .bank_41_p1_en(rr_f1_i1_bank_41_p1_en),
    .bank_41_p1_we(rr_f1_i1_bank_41_p1_we),
    .bank_41_p1_addr(rr_f1_i1_bank_41_p1_addr),
    .bank_41_p1_wdata(rr_f1_i1_bank_41_p1_wdata),
    .bank_41_p1_be(rr_f1_i1_bank_41_p1_be),
    .bank_41_p1_rdata(bank_41_p1_rdata)
);
assign direct_out_b2_c0_s2_use_e0_exclude_c0_s2 = (!endpoint16_valid);
assign direct_out_b5_c0_s2_use_e0_exclude_c0_s2 = (!endpoint17_valid);
wire blk7_decision_last = (blk7_r0_c1_selected & (!endpoint16_valid));
assign blk7_decision_last_active = (blk7_r0_c1_active & (!endpoint16_valid));
assign blk7_r0_admit = (((blk7_r0_live & blk7_r0_pending_q) & (!blk7_phase_q)) & input_home_p16_present);
assign direct_out_b7_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, blk7_write_1_0_4422_data} >> 1);
assign direct_out_b7_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b7_c2_s36_use_e2_exclude_c2_s36 = (lreg_b7_c0_s0_0 - direct_out_b7_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b7_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + 32'd1);
assign direct_out_b7_c4_s3_use_e4_exclude_c4_s3 = (lreg_shared_w10_1_val + 10'd1);
wire [31:0] direct_out_b7_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
wire blk8_decision_last = (blk8_r0_c1_selected & (!endpoint17_valid));
assign blk8_decision_last_active = (blk8_r0_c1_active & (!endpoint17_valid));
assign blk8_r0_admit = (((blk8_r0_live & blk8_r0_pending_q) & (!blk8_phase_q)) & input_home_p17_present);
assign direct_out_b8_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, blk8_write_1_0_4483_data} >> 1);
assign direct_out_b8_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b8_c2_s36_use_e2_exclude_c2_s36 = (lreg_b8_c0_s0_0 - direct_out_b8_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b8_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + 32'd1);
assign direct_out_b8_c4_s3_use_e4_exclude_c4_s3 = (lreg_shared_w10_1_val + 10'd1);
wire [31:0] direct_out_b8_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b10_c0_s2_use_e0_exclude_c0_s2 = (!endpoint18_valid);
assign blk12_r0_c0_commit = (blk12_r0_c0_active & input_home_p18_present);
wire blk12_r0_step = (blk12_r0_live & ((!blk12_r0_c0_active) | input_home_p18_present));
assign blk12_c1_branch_use_e1 = (!(|arch_r4110));
assign direct_out_b14_c0_s0_use_e0_exclude_c0_s0 = arch_r4544[7:0];
assign direct_out_b14_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b14_c2_s36_use_e2_exclude_c2_s36 = (lreg_b14_c0_s0_0 - direct_out_b14_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b14_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b14_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r4545);
assign direct_out_b14_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b14_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b14_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b17_c0_s2_use_e0_exclude_c0_s2 = (!endpoint19_valid);
assign blk19_r0_c0_commit = (blk19_r0_c0_active & input_home_p19_present);
wire blk19_r0_step = (blk19_r0_live & ((!blk19_r0_c0_active) | input_home_p19_present));
assign blk19_c1_branch_use_e1 = (!(|arch_r4121));
assign direct_out_b21_c0_s0_use_e0_exclude_c0_s0 = arch_r4610[7:0];
assign direct_out_b21_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b21_c2_s36_use_e2_exclude_c2_s36 = (lreg_b21_c0_s0_0 - direct_out_b21_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b21_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b21_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r4611);
assign direct_out_b21_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b21_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b21_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b24_c0_s2_use_e0_exclude_c0_s2 = (!endpoint20_valid);
assign blk26_r0_c0_commit = (blk26_r0_c0_active & input_home_p20_present);
wire blk26_r0_step = (blk26_r0_live & ((!blk26_r0_c0_active) | input_home_p20_present));
assign blk26_c1_branch_use_e1 = (!(|arch_r4132));
assign direct_out_b28_c0_s0_use_e0_exclude_c0_s0 = arch_r4676[7:0];
assign direct_out_b28_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b28_c2_s36_use_e2_exclude_c2_s36 = (lreg_b28_c0_s0_0 - direct_out_b28_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b28_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b28_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r4677);
assign direct_out_b28_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b28_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b28_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b31_c0_s2_use_e0_exclude_c0_s2 = (!endpoint21_valid);
assign blk33_r0_c0_commit = (blk33_r0_c0_active & input_home_p21_present);
wire blk33_r0_step = (blk33_r0_live & ((!blk33_r0_c0_active) | input_home_p21_present));
assign blk33_c1_branch_use_e1 = (!(|arch_r4143));
assign direct_out_b35_c0_s0_use_e0_exclude_c0_s0 = arch_r4742[7:0];
assign direct_out_b35_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b35_c2_s36_use_e2_exclude_c2_s36 = (lreg_b35_c0_s0_0 - direct_out_b35_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b35_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b35_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r4743);
assign direct_out_b35_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b35_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b35_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b38_c0_s2_use_e0_exclude_c0_s2 = (!endpoint9_valid);
assign blk40_r0_c0_commit = (blk40_r0_c0_active & input_home_p9_present);
wire blk40_r0_step = (blk40_r0_live & ((!blk40_r0_c0_active) | input_home_p9_present));
assign blk40_c1_branch_use_e1 = (!(|arch_r4154));
assign direct_out_b42_c0_s0_use_e0_exclude_c0_s0 = arch_r4808[7:0];
assign direct_out_b42_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b42_c2_s36_use_e2_exclude_c2_s36 = (lreg_b42_c0_s0_0 - direct_out_b42_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b42_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b42_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r4809);
assign direct_out_b42_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b42_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b42_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b45_c0_s2_use_e0_exclude_c0_s2 = (!endpoint10_valid);
assign blk47_r0_c0_commit = (blk47_r0_c0_active & input_home_p10_present);
wire blk47_r0_step = (blk47_r0_live & ((!blk47_r0_c0_active) | input_home_p10_present));
assign blk47_c1_branch_use_e1 = (!(|arch_r4165));
assign direct_out_b49_c0_s0_use_e0_exclude_c0_s0 = arch_r4874[7:0];
assign direct_out_b49_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b49_c2_s36_use_e2_exclude_c2_s36 = (lreg_b49_c0_s0_0 - direct_out_b49_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b49_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b49_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r4875);
assign direct_out_b49_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b49_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b49_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b52_c0_s2_use_e0_exclude_c0_s2 = (!endpoint11_valid);
assign blk54_r0_c0_commit = (blk54_r0_c0_active & input_home_p11_present);
wire blk54_r0_step = (blk54_r0_live & ((!blk54_r0_c0_active) | input_home_p11_present));
assign blk54_c1_branch_use_e1 = (!(|arch_r4176));
assign direct_out_b56_c0_s0_use_e0_exclude_c0_s0 = arch_r4940[7:0];
assign direct_out_b56_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b56_c2_s36_use_e2_exclude_c2_s36 = (lreg_b56_c0_s0_0 - direct_out_b56_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b56_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b56_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r4941);
assign direct_out_b56_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b56_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b56_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b59_c0_s2_use_e0_exclude_c0_s2 = (!endpoint12_valid);
assign blk61_r0_c0_commit = (blk61_r0_c0_active & input_home_p12_present);
wire blk61_r0_step = (blk61_r0_live & ((!blk61_r0_c0_active) | input_home_p12_present));
assign blk61_c1_branch_use_e1 = (!(|arch_r4187));
assign direct_out_b63_c0_s0_use_e0_exclude_c0_s0 = arch_r5006[7:0];
assign direct_out_b63_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b63_c2_s36_use_e2_exclude_c2_s36 = (lreg_b63_c0_s0_0 - direct_out_b63_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b63_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b63_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r5007);
assign direct_out_b63_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b63_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b63_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign initial_r4109_read = (blk2_r0_first ? arch_r4106 : arch_r4109);
assign direct_out_b69_c0_s1_use_e0_exclude_c0_s1 = arch_r4201[0];
assign blk70_r0_c0_commit = (blk70_r0_c0_active & input_home_p0_present);
assign blk70_r0_c1_commit = (blk70_r0_c1_active & input_home_p0_present);
assign blk70_r0_c2_commit = (blk70_r0_c2_active & input_home_p0_present);
assign blk70_r0_c3_commit = (blk70_r0_c3_active & input_home_p0_present);
assign blk70_r0_c4_commit = (blk70_r0_c4_active & input_home_p0_present);
assign blk70_r0_c5_commit = (blk70_r0_c5_active & input_home_p0_present);
assign blk70_r0_c6_commit = (blk70_r0_c6_active & input_home_p0_present);
assign blk70_r0_c7_commit = (blk70_r0_c7_active & input_home_p0_present);
wire blk70_r0_step = ((((((((blk70_r0_live & ((!blk70_r0_c0_active) | input_home_p0_present)) & ((!blk70_r0_c1_active) | input_home_p0_present)) & ((!blk70_r0_c2_active) | input_home_p0_present)) & ((!blk70_r0_c3_active) | input_home_p0_present)) & ((!blk70_r0_c4_active) | input_home_p0_present)) & ((!blk70_r0_c5_active) | input_home_p0_present)) & ((!blk70_r0_c6_active) | input_home_p0_present)) & ((!blk70_r0_c7_active) | input_home_p0_present));
wire [3:0] direct_out_b70_c0_s0_use_e0_exclude_c0_s0 = blk70_write_1_0_4209_data[3:0];
assign blk70_c7_branch_use_e7 = ($signed(32'd5) < $signed({{28{1'b0}}, arch_r5070}));
assign blk71_c0_branch_use_e0 = ($signed(32'd2) < $signed({{28{1'b0}}, arch_r5070}));
assign blk71_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) == $unsigned(32'd3));
assign blk71_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) != $unsigned(32'd3));
assign blk71_c0_branch_0f_use_e0 = (!($signed(32'd2) < $signed({{28{1'b0}}, arch_r5070})));
assign blk71_c0_branch_2t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) == $unsigned(32'd1));
assign blk71_c0_branch_2f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) != $unsigned(32'd1));
assign blk71_c0_branch_3t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) == $unsigned(32'd2));
assign blk71_c0_branch_3f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) != $unsigned(32'd2));
assign blk75_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) == $unsigned(32'd4));
assign blk75_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) != $unsigned(32'd4));
assign blk75_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) == $unsigned(32'd5));
assign blk75_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) != $unsigned(32'd5));
assign blk77_c0_branch_use_e0 = ($signed(32'd8) < $signed({{28{1'b0}}, arch_r5070}));
assign blk77_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) == $unsigned(32'd9));
assign blk77_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) != $unsigned(32'd9));
assign blk77_c0_branch_0f_use_e0 = (!($signed(32'd8) < $signed({{28{1'b0}}, arch_r5070})));
assign blk77_c0_branch_2t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) == $unsigned(32'd6));
assign blk77_c0_branch_2f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) != $unsigned(32'd6));
assign blk77_c0_branch_3t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) == $unsigned(32'd7));
assign blk77_c0_branch_3f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) != $unsigned(32'd7));
assign blk81_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) == $unsigned(32'd10));
assign blk81_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) != $unsigned(32'd10));
assign blk81_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) == $unsigned(32'd11));
assign blk81_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5070}) != $unsigned(32'd11));
assign direct_out_b86_c1_s0_use_e1_exclude_c1_s0 = (bank_28_p1_rdata + 32'd1);
wire [31:0] direct_out_b86_c2_s0_use_e2_exclude_c2_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b91_c0_s0_use_e0_exclude_c0_s0 = (arch_r4210[3:0] & 4'd14);
assign direct_out_b91_c0_s3_use_e0_exclude_c0_s3 = ({{29{1'b0}}, direct_out_b91_c0_s2_use_e0_exclude_c0_s2} + arch_r4210);
assign direct_out_b91_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b91_c0_s7_use_e0_exclude_c0_s7 ? fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_0_y : 8'd0);
assign direct_out_b95_c0_s0_use_e0_exclude_c0_s0 = (arch_r4209[7:0] & 8'd224);
assign direct_out_b95_c0_s1_use_e0_exclude_c0_s1 = (arch_r4209 >> 4);
assign direct_out_b95_c0_s4_use_e0_exclude_c0_s4 = ($unsigned({{28{1'b0}}, direct_out_b95_c0_s2_use_e0_exclude_c0_s2}) < $unsigned({{29{1'b0}}, arch_r4219}));
assign direct_out_b95_c0_s6_use_e0_exclude_c0_s6 = (!($unsigned({{28{1'b0}}, direct_out_b95_c0_s2_use_e0_exclude_c0_s2}) < $unsigned({{29{1'b0}}, arch_r4220})));
assign direct_out_b96_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r4223}) == $unsigned(32'd64));
assign direct_out_b96_c0_s2_use_e0_exclude_c0_s2 = ({{22{1'b0}}, direct_out_b96_c0_s1_use_e0_exclude_c0_s1} + {{1{1'b0}}, arch_r4221});
assign direct_out_b97_c0_s0_use_e0_exclude_c0_s0 = arch_r5085[7:0];
wire direct_out_b98_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{28{1'b0}}, arch_r4222}) == $unsigned(32'd15));
assign direct_out_b98_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b98_c0_s0_use_e0_exclude_c0_s0 ? 3'd6 : arch_r4222[2:0]);
assign direct_out_b98_c3_s1_use_e3_exclude_c3_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b98_c3_s25_use_e3_exclude_c3_s25 = (lreg_b98_c0_s15_15 - direct_out_b98_c3_s24_use_e3_exclude_c3_s24);
assign direct_out_b98_c3_s28_use_e3_exclude_c3_s28 = ({{1{1'b0}}, lreg_b98_c0_s30_30} + {{2{1'b0}}, direct_out_b98_c3_s27_use_e3_exclude_c3_s27});
assign direct_out_b98_c4_s1_use_e4_exclude_c4_s1 = (lreg_shared_w10_2_val + 10'd1);
assign direct_out_b98_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + 32'd1);
wire [31:0] direct_out_b98_c6_s0_use_e6_exclude_c6_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
wire [7:0] direct_out_b101_c0_s0_use_e0_exclude_c0_s0 = (arch_r4233 & 8'd254);
assign direct_out_b102_c0_s0_use_e0_exclude_c0_s0 = arch_r4244[0];
assign direct_out_b102_c0_s2_use_e0_exclude_c0_s2 = arch_r4248[0];
wire blk104_r0_c0_commit = (blk104_r0_live & stream_capture_b104_c0_p13_ready_r0);
wire [7:0] direct_out_b104_c0_s0_use_e0_exclude_c0_s0 = (arch_r4244 & 8'd254);
assign direct_out_b105_c0_s0_use_e0_exclude_c0_s0 = (arch_r4248[1:0] & 2'd2);
wire [7:0] direct_out_b107_c0_s0_use_e0_exclude_c0_s0 = (arch_r4248 & 8'd253);
assign direct_out_b108_c0_s0_use_e0_exclude_c0_s0 = (arch_r4250[1:0] & 2'd2);
assign direct_out_b108_c0_s3_use_e0_exclude_c0_s3 = arch_r4252;
wire blk110_r0_c0_commit = (blk110_r0_live & stream_capture_b110_c0_p14_ready_r0);
wire [7:0] direct_out_b110_c0_s0_use_e0_exclude_c0_s0 = (arch_r4250 & 8'd253);
assign direct_out_b111_c0_s0_use_e0_exclude_c0_s0 = (arch_r4252[2:0] & 3'd4);
wire [7:0] direct_out_b113_c0_s0_use_e0_exclude_c0_s0 = (arch_r4252 & 8'd251);
assign direct_out_b114_c0_s0_use_e0_exclude_c0_s0 = (arch_r4254[2:0] & 3'd4);
assign direct_out_b114_c0_s3_use_e0_exclude_c0_s3 = arch_r4256;
wire blk116_r0_c0_commit = (blk116_r0_live & stream_capture_b116_c0_p15_ready_r0);
wire [7:0] direct_out_b116_c0_s0_use_e0_exclude_c0_s0 = (arch_r4254 & 8'd251);
assign direct_out_b117_c0_s0_use_e0_exclude_c0_s0 = (arch_r4256[3:0] & 4'd8);
wire [7:0] direct_out_b119_c0_s0_use_e0_exclude_c0_s0 = (arch_r4256 & 8'd247);
assign direct_out_b120_c0_s0_use_e0_exclude_c0_s0 = (arch_r4258[3:0] & 4'd8);
assign direct_out_b120_c0_s3_use_e0_exclude_c0_s3 = arch_r4260;
wire blk122_r0_c0_commit = (blk122_r0_live & stream_capture_b122_c0_p7_ready_r0);
wire [7:0] direct_out_b122_c0_s0_use_e0_exclude_c0_s0 = (arch_r4258 & 8'd247);
assign direct_out_b123_c0_s0_use_e0_exclude_c0_s0 = (arch_r4260[4:0] & 5'd16);
wire [7:0] direct_out_b125_c0_s0_use_e0_exclude_c0_s0 = (arch_r4260 & 8'd239);
assign direct_out_b126_c0_s0_use_e0_exclude_c0_s0 = (arch_r4262[4:0] & 5'd16);
assign direct_out_b126_c0_s3_use_e0_exclude_c0_s3 = arch_r4264;
wire blk129_r0_c0_commit = (blk129_r0_live & stream_capture_b129_c0_p8_ready_r0);
wire [7:0] direct_out_b129_c0_s0_use_e0_exclude_c0_s0 = (arch_r4262 & 8'd239);
assign direct_out_b130_c0_s0_use_e0_exclude_c0_s0 = ({{24{arch_r4279[7]}}, arch_r4279} | {{24{arch_r4289[7]}}, arch_r4289});
wire [2:0] direct_out_b130_c0_s3_use_e0_exclude_c0_s3 = (arch_r4282[2:0] & 3'd4);
assign blk131_c0_branch_use_e0 = ($signed(32'd3) < $signed({{28{1'b0}}, arch_r4280}));
assign blk132_c0_branch_use_e0 = ($signed(32'd1) < $signed({{28{1'b0}}, arch_r4280}));
assign blk132_c0_branch_0f_use_e0 = (!($signed(32'd1) < $signed({{28{1'b0}}, arch_r4280})));
assign blk132_c0_branch_1t_use_e0 = (!(|{{28{1'b0}}, arch_r4280}));
assign blk132_c0_branch_1f_use_e0 = (|{{28{1'b0}}, arch_r4280});
assign blk135_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4280}) == $unsigned(32'd2));
assign blk137_c0_branch_use_e0 = ($signed(32'd5) < $signed({{28{1'b0}}, arch_r4280}));
assign blk138_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4280}) == $unsigned(32'd4));
assign blk140_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r4280}) == $unsigned(32'd6));
assign direct_out_b143_c0_s0_use_e0_exclude_c0_s0 = (arch_r4107 + 32'd1);
wire [31:0] direct_out_b143_c0_s2_use_e0_exclude_c0_s2 = (arch_r4108 + {{31{1'b0}}, direct_out_b143_c0_s1_use_e0_exclude_c0_s1});
wire [2:0] direct_out_b144_c0_s1_use_e0_exclude_c0_s1 = arch_r4282[2:0];
assign direct_out_b148_c0_s0_use_e0_exclude_c0_s0 = arch_r4282[3:0];
wire [7:0] direct_out_b148_c0_s2_use_e0_exclude_c0_s2 = ({{5{1'b0}}, arch_r4292} | direct_out_b148_c0_s1_use_e0_exclude_c0_s1);
assign blk149_c0_branch_use_e0 = (!(|{{29{1'b0}}, arch_r5295}));
assign direct_out_b150_c0_s2_use_e0_exclude_c0_s2 = (!endpoint16_valid);
assign direct_out_b153_c0_s2_use_e0_exclude_c0_s2 = (!endpoint17_valid);
wire blk155_decision_last = (blk155_r0_c1_selected & (!endpoint16_valid));
assign blk155_decision_last_active = (blk155_r0_c1_active & (!endpoint16_valid));
assign blk155_r0_admit = (((blk155_r0_live & blk155_r0_pending_q) & (!blk155_phase_q)) & input_home_p16_present);
assign direct_out_b155_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, blk155_write_1_0_5300_data} >> 1);
assign direct_out_b155_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b155_c2_s36_use_e2_exclude_c2_s36 = (lreg_b155_c0_s0_0 - direct_out_b155_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b155_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + 32'd1);
assign direct_out_b155_c4_s3_use_e4_exclude_c4_s3 = (lreg_shared_w10_1_val + 10'd1);
wire [31:0] direct_out_b155_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
wire blk156_decision_last = (blk156_r0_c1_selected & (!endpoint17_valid));
assign blk156_decision_last_active = (blk156_r0_c1_active & (!endpoint17_valid));
assign blk156_r0_admit = (((blk156_r0_live & blk156_r0_pending_q) & (!blk156_phase_q)) & input_home_p17_present);
assign direct_out_b156_c0_s2_use_e0_exclude_c0_s2 = ({{1{1'b0}}, blk156_write_1_0_5361_data} >> 1);
assign direct_out_b156_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b156_c2_s36_use_e2_exclude_c2_s36 = (lreg_b156_c0_s0_0 - direct_out_b156_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b156_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + 32'd1);
assign direct_out_b156_c4_s3_use_e4_exclude_c4_s3 = (lreg_shared_w10_1_val + 10'd1);
wire [31:0] direct_out_b156_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b158_c0_s2_use_e0_exclude_c0_s2 = (!endpoint18_valid);
assign blk160_r0_c0_commit = (blk160_r0_c0_active & input_home_p18_present);
wire blk160_r0_step = (blk160_r0_live & ((!blk160_r0_c0_active) | input_home_p18_present));
assign blk160_c1_branch_use_e1 = (!(|arch_r4294));
assign direct_out_b162_c0_s0_use_e0_exclude_c0_s0 = arch_r5422[7:0];
assign direct_out_b162_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b162_c2_s36_use_e2_exclude_c2_s36 = (lreg_b162_c0_s0_0 - direct_out_b162_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b162_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b162_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r5423);
assign direct_out_b162_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b162_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b162_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b165_c0_s2_use_e0_exclude_c0_s2 = (!endpoint19_valid);
assign blk167_r0_c0_commit = (blk167_r0_c0_active & input_home_p19_present);
wire blk167_r0_step = (blk167_r0_live & ((!blk167_r0_c0_active) | input_home_p19_present));
assign blk167_c1_branch_use_e1 = (!(|arch_r4305));
assign direct_out_b169_c0_s0_use_e0_exclude_c0_s0 = arch_r5488[7:0];
assign direct_out_b169_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b169_c2_s36_use_e2_exclude_c2_s36 = (lreg_b169_c0_s0_0 - direct_out_b169_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b169_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b169_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r5489);
assign direct_out_b169_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b169_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b169_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b172_c0_s2_use_e0_exclude_c0_s2 = (!endpoint20_valid);
assign blk174_r0_c0_commit = (blk174_r0_c0_active & input_home_p20_present);
wire blk174_r0_step = (blk174_r0_live & ((!blk174_r0_c0_active) | input_home_p20_present));
assign blk174_c1_branch_use_e1 = (!(|arch_r4316));
assign direct_out_b176_c0_s0_use_e0_exclude_c0_s0 = arch_r5554[7:0];
assign direct_out_b176_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b176_c2_s36_use_e2_exclude_c2_s36 = (lreg_b176_c0_s0_0 - direct_out_b176_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b176_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b176_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r5555);
assign direct_out_b176_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b176_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b176_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b179_c0_s2_use_e0_exclude_c0_s2 = (!endpoint21_valid);
assign blk181_r0_c0_commit = (blk181_r0_c0_active & input_home_p21_present);
wire blk181_r0_step = (blk181_r0_live & ((!blk181_r0_c0_active) | input_home_p21_present));
assign blk181_c1_branch_use_e1 = (!(|arch_r4327));
assign direct_out_b183_c0_s0_use_e0_exclude_c0_s0 = arch_r5620[7:0];
assign direct_out_b183_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b183_c2_s36_use_e2_exclude_c2_s36 = (lreg_b183_c0_s0_0 - direct_out_b183_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b183_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b183_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r5621);
assign direct_out_b183_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b183_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b183_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b186_c0_s2_use_e0_exclude_c0_s2 = (!endpoint9_valid);
assign blk188_r0_c0_commit = (blk188_r0_c0_active & input_home_p9_present);
wire blk188_r0_step = (blk188_r0_live & ((!blk188_r0_c0_active) | input_home_p9_present));
assign blk188_c1_branch_use_e1 = (!(|arch_r4338));
assign direct_out_b190_c0_s0_use_e0_exclude_c0_s0 = arch_r5686[7:0];
assign direct_out_b190_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b190_c2_s36_use_e2_exclude_c2_s36 = (lreg_b190_c0_s0_0 - direct_out_b190_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b190_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b190_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r5687);
assign direct_out_b190_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b190_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b190_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b193_c0_s2_use_e0_exclude_c0_s2 = (!endpoint10_valid);
assign blk195_r0_c0_commit = (blk195_r0_c0_active & input_home_p10_present);
wire blk195_r0_step = (blk195_r0_live & ((!blk195_r0_c0_active) | input_home_p10_present));
assign blk195_c1_branch_use_e1 = (!(|arch_r4349));
assign direct_out_b197_c0_s0_use_e0_exclude_c0_s0 = arch_r5752[7:0];
assign direct_out_b197_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b197_c2_s36_use_e2_exclude_c2_s36 = (lreg_b197_c0_s0_0 - direct_out_b197_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b197_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b197_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r5753);
assign direct_out_b197_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b197_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b197_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b200_c0_s2_use_e0_exclude_c0_s2 = (!endpoint11_valid);
assign blk202_r0_c0_commit = (blk202_r0_c0_active & input_home_p11_present);
wire blk202_r0_step = (blk202_r0_live & ((!blk202_r0_c0_active) | input_home_p11_present));
assign blk202_c1_branch_use_e1 = (!(|arch_r4360));
assign direct_out_b204_c0_s0_use_e0_exclude_c0_s0 = arch_r5818[7:0];
assign direct_out_b204_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b204_c2_s36_use_e2_exclude_c2_s36 = (lreg_b204_c0_s0_0 - direct_out_b204_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b204_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b204_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r5819);
assign direct_out_b204_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b204_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b204_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign direct_out_b207_c0_s2_use_e0_exclude_c0_s2 = (!endpoint12_valid);
assign blk209_r0_c0_commit = (blk209_r0_c0_active & input_home_p12_present);
wire blk209_r0_step = (blk209_r0_live & ((!blk209_r0_c0_active) | input_home_p12_present));
assign blk209_c1_branch_use_e1 = (!(|arch_r4371));
assign direct_out_b211_c0_s0_use_e0_exclude_c0_s0 = arch_r5884[7:0];
assign direct_out_b211_c2_s1_use_e2_exclude_c2_s1 = ({{6{1'b0}}, fu_c0_int_mul__w15__u7__s9__VDSP1_0_y} >> 11);
assign direct_out_b211_c2_s36_use_e2_exclude_c2_s36 = (lreg_b211_c0_s0_0 - direct_out_b211_c2_s30_use_e2_exclude_c2_s30);
assign direct_out_b211_c3_s1_use_e3_exclude_c3_s1 = (lreg_shared_w10_2_val + 10'd1);
wire [31:0] direct_out_b211_c4_s0_use_e4_exclude_c4_s0 = (bank_28_p1_rdata + arch_r5885);
assign direct_out_b211_c4_s1_use_e4_exclude_c4_s1 = ($unsigned(direct_out_b211_c4_s0_use_e4_exclude_c4_s0) < $unsigned(bank_28_p1_rdata));
wire [31:0] direct_out_b211_c5_s0_use_e5_exclude_c5_s0 = (bank_28_p1_rdata + {{31{1'b0}}, lreg_shared_w1_0_val});
assign initial_r4382_read = (blk215_r0_first ? 3'd0 : arch_r4382);
assign captured_output_b216_child1_out0_e2_w16 = (operator1_body_operator1_event1_s0 ? rr_f1_i1_out_scalar_0 : arch_r5949);
assign initial_r4385_read = (blk218_r0_first ? 7'd0 : arch_r4385);
wire [30:0] direct_out_b218_c0_s2_use_e0_exclude_c0_s2 = ({{20{bank_39_p1_rdata[10]}}, bank_39_p1_rdata[10:0]} << 20);
assign direct_out_b218_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b218_c0_s2_use_e0_exclude_c0_s2 + {{11{1'b0}}, arch_r4384});
wire [31:0] direct_out_b218_c0_s5_use_e0_exclude_c0_s5 = ({{1{bank_39_p1_rdata[30]}}, bank_39_p1_rdata[30:0]} << 1);
assign direct_out_b218_c0_s6_use_e0_exclude_c0_s6 = ({{23{1'b0}}, arch_r5965} + direct_out_b218_c0_s5_use_e0_exclude_c0_s5);
assign blk218_c7_branch_use_e7 = ($unsigned({{25{1'b0}}, arch_r4386}) != $unsigned(32'd88));
wire [31:0] direct_out_b221_c0_s0_use_e0_exclude_c0_s0 = {{24{1'b0}}, arch_r4388};
assign direct_out_b221_c0_s1_use_e0_exclude_c0_s1 = (arch_r4107 + 32'd1);
wire [31:0] direct_out_b221_c0_s3_use_e0_exclude_c0_s3 = (arch_r4108 + {{31{1'b0}}, direct_out_b221_c0_s2_use_e0_exclude_c0_s2});
assign blk15_r0_take_0 = (blk15_r0_live & endpoint18_valid);
wire blk15_r0_take_1 = (blk15_r0_live & (!endpoint18_valid));
assign blk22_r0_take_0 = (blk22_r0_live & endpoint19_valid);
wire blk22_r0_take_1 = (blk22_r0_live & (!endpoint19_valid));
assign blk29_r0_take_0 = (blk29_r0_live & endpoint20_valid);
wire blk29_r0_take_1 = (blk29_r0_live & (!endpoint20_valid));
assign blk36_r0_take_0 = (blk36_r0_live & endpoint21_valid);
wire blk36_r0_take_1 = (blk36_r0_live & (!endpoint21_valid));
assign blk43_r0_take_0 = (blk43_r0_live & endpoint9_valid);
wire blk43_r0_take_1 = (blk43_r0_live & (!endpoint9_valid));
assign blk50_r0_take_0 = (blk50_r0_live & endpoint10_valid);
wire blk50_r0_take_1 = (blk50_r0_live & (!endpoint10_valid));
assign blk57_r0_take_0 = (blk57_r0_live & endpoint11_valid);
wire blk57_r0_take_1 = (blk57_r0_live & (!endpoint11_valid));
assign blk64_r0_take_0 = (blk64_r0_live & endpoint12_valid);
wire blk64_r0_take_1 = (blk64_r0_live & (!endpoint12_valid));
assign blk67_r0_take_0 = (blk67_r0_live & endpoint0_valid);
wire blk67_r0_take_1 = (blk67_r0_live & (!endpoint0_valid));
assign blk163_r0_take_0 = (blk163_r0_live & endpoint18_valid);
wire blk163_r0_take_1 = (blk163_r0_live & (!endpoint18_valid));
assign blk170_r0_take_0 = (blk170_r0_live & endpoint19_valid);
wire blk170_r0_take_1 = (blk170_r0_live & (!endpoint19_valid));
assign blk177_r0_take_0 = (blk177_r0_live & endpoint20_valid);
wire blk177_r0_take_1 = (blk177_r0_live & (!endpoint20_valid));
assign blk184_r0_take_0 = (blk184_r0_live & endpoint21_valid);
wire blk184_r0_take_1 = (blk184_r0_live & (!endpoint21_valid));
assign blk191_r0_take_0 = (blk191_r0_live & endpoint9_valid);
wire blk191_r0_take_1 = (blk191_r0_live & (!endpoint9_valid));
assign blk198_r0_take_0 = (blk198_r0_live & endpoint10_valid);
wire blk198_r0_take_1 = (blk198_r0_live & (!endpoint10_valid));
assign blk205_r0_take_0 = (blk205_r0_live & endpoint11_valid);
wire blk205_r0_take_1 = (blk205_r0_live & (!endpoint11_valid));
assign blk212_r0_take_0 = (blk212_r0_live & endpoint12_valid);
wire blk212_r0_take_1 = (blk212_r0_live & (!endpoint12_valid));
wire [1:0] input_home_p0_next = ((input_home_p0_count - {{1{1'b0}}, input_home_p0_pop}) + {{1{1'b0}}, endpoint0_handshake});
assign stream_capture_b122_c0_p7_take_r0 = (endpoint7_handshake & (!input_capture_p7_owner_q));
wire input_capture_p7_next_owner = (((!(endpoint7_ready & (!endpoint7_handshake))) & (((!((stream_capture_b122_c0_p7_acquired_q | stream_capture_b122_c0_p7_take_r0) & (!blk121_r0_take_1))) & (blk122_r0_live | blk121_r0_take_1)) & (!(((stream_capture_b122_c0_p7_full_r0 | stream_capture_b122_c0_p7_take_r0) & (!blk122_r0_c0_commit)) | (stream_capture_b122_c0_p7_full_r0 & stream_capture_b122_c0_p7_take_r0))))) ? 1'd0 : input_capture_p7_owner_q);
assign stream_capture_b129_c0_p8_take_r0 = (endpoint8_handshake & (!input_capture_p8_owner_q));
wire input_capture_p8_next_owner = (((!(endpoint8_ready & (!endpoint8_handshake))) & (((!((stream_capture_b129_c0_p8_acquired_q | stream_capture_b129_c0_p8_take_r0) & (!blk127_r0_take_0))) & (blk129_r0_live | blk127_r0_take_0)) & (!(((stream_capture_b129_c0_p8_full_r0 | stream_capture_b129_c0_p8_take_r0) & (!blk129_r0_c0_commit)) | (stream_capture_b129_c0_p8_full_r0 & stream_capture_b129_c0_p8_take_r0))))) ? 1'd0 : input_capture_p8_owner_q);
wire [1:0] input_home_p9_next = ((input_home_p9_count - {{1{1'b0}}, input_home_p9_pop}) + {{1{1'b0}}, endpoint9_handshake});
wire [1:0] input_home_p10_next = ((input_home_p10_count - {{1{1'b0}}, input_home_p10_pop}) + {{1{1'b0}}, endpoint10_handshake});
wire [1:0] input_home_p11_next = ((input_home_p11_count - {{1{1'b0}}, input_home_p11_pop}) + {{1{1'b0}}, endpoint11_handshake});
wire [1:0] input_home_p12_next = ((input_home_p12_count - {{1{1'b0}}, input_home_p12_pop}) + {{1{1'b0}}, endpoint12_handshake});
assign stream_capture_b104_c0_p13_take_r0 = (endpoint13_handshake & (!input_capture_p13_owner_q));
wire input_capture_p13_next_owner = (((!(endpoint13_ready & (!endpoint13_handshake))) & (((!((stream_capture_b104_c0_p13_acquired_q | stream_capture_b104_c0_p13_take_r0) & (!blk103_r0_take_1))) & (blk104_r0_live | blk103_r0_take_1)) & (!(((stream_capture_b104_c0_p13_full_r0 | stream_capture_b104_c0_p13_take_r0) & (!blk104_r0_c0_commit)) | (stream_capture_b104_c0_p13_full_r0 & stream_capture_b104_c0_p13_take_r0))))) ? 1'd0 : input_capture_p13_owner_q);
assign stream_capture_b110_c0_p14_take_r0 = (endpoint14_handshake & (!input_capture_p14_owner_q));
wire input_capture_p14_next_owner = (((!(endpoint14_ready & (!endpoint14_handshake))) & (((!((stream_capture_b110_c0_p14_acquired_q | stream_capture_b110_c0_p14_take_r0) & (!blk109_r0_take_1))) & (blk110_r0_live | blk109_r0_take_1)) & (!(((stream_capture_b110_c0_p14_full_r0 | stream_capture_b110_c0_p14_take_r0) & (!blk110_r0_c0_commit)) | (stream_capture_b110_c0_p14_full_r0 & stream_capture_b110_c0_p14_take_r0))))) ? 1'd0 : input_capture_p14_owner_q);
assign stream_capture_b116_c0_p15_take_r0 = (endpoint15_handshake & (!input_capture_p15_owner_q));
wire input_capture_p15_next_owner = (((!(endpoint15_ready & (!endpoint15_handshake))) & (((!((stream_capture_b116_c0_p15_acquired_q | stream_capture_b116_c0_p15_take_r0) & (!blk115_r0_take_1))) & (blk116_r0_live | blk115_r0_take_1)) & (!(((stream_capture_b116_c0_p15_full_r0 | stream_capture_b116_c0_p15_take_r0) & (!blk116_r0_c0_commit)) | (stream_capture_b116_c0_p15_full_r0 & stream_capture_b116_c0_p15_take_r0))))) ? 1'd0 : input_capture_p15_owner_q);
wire [1:0] input_home_p16_next = ((input_home_p16_count - {{1{1'b0}}, input_home_p16_pop}) + {{1{1'b0}}, endpoint16_handshake});
wire [1:0] input_home_p17_next = ((input_home_p17_count - {{1{1'b0}}, input_home_p17_pop}) + {{1{1'b0}}, endpoint17_handshake});
wire [1:0] input_home_p18_next = ((input_home_p18_count - {{1{1'b0}}, input_home_p18_pop}) + {{1{1'b0}}, endpoint18_handshake});
wire [1:0] input_home_p19_next = ((input_home_p19_count - {{1{1'b0}}, input_home_p19_pop}) + {{1{1'b0}}, endpoint19_handshake});
wire [1:0] input_home_p20_next = ((input_home_p20_count - {{1{1'b0}}, input_home_p20_pop}) + {{1{1'b0}}, endpoint20_handshake});
wire [1:0] input_home_p21_next = ((input_home_p21_count - {{1{1'b0}}, input_home_p21_pop}) + {{1{1'b0}}, endpoint21_handshake});
wire [31:0] stream_payload_b13_c0_p1_r0_f0 = arch_r4110;
wire [31:0] stream_payload_b13_c1_p1_r0_f0 = arch_r4544;
wire [31:0] stream_payload_b13_c2_p1_r0_f0 = arch_r4545;
wire [31:0] stream_payload_b13_c3_p1_r0_f0 = arch_r4546;
wire [31:0] stream_payload_b13_c4_p1_r0_f0 = arch_r4547;
wire [31:0] stream_payload_b13_c5_p1_r0_f0 = arch_r4548;
wire [31:0] stream_payload_b13_c6_p1_r0_f0 = arch_r4549;
wire [31:0] stream_payload_b13_c7_p1_r0_f0 = arch_r4550;
wire [31:0] stream_payload_b20_c0_p1_r0_f0 = arch_r4121;
wire [31:0] stream_payload_b20_c1_p1_r0_f0 = arch_r4610;
wire [31:0] stream_payload_b20_c2_p1_r0_f0 = arch_r4611;
wire [31:0] stream_payload_b20_c3_p1_r0_f0 = arch_r4612;
wire [31:0] stream_payload_b20_c4_p1_r0_f0 = arch_r4613;
wire [31:0] stream_payload_b20_c5_p1_r0_f0 = arch_r4614;
wire [31:0] stream_payload_b20_c6_p1_r0_f0 = arch_r4615;
wire [31:0] stream_payload_b20_c7_p1_r0_f0 = arch_r4616;
wire [31:0] stream_payload_b27_c0_p1_r0_f0 = arch_r4132;
wire [31:0] stream_payload_b27_c1_p1_r0_f0 = arch_r4676;
wire [31:0] stream_payload_b27_c2_p1_r0_f0 = arch_r4677;
wire [31:0] stream_payload_b27_c3_p1_r0_f0 = arch_r4678;
wire [31:0] stream_payload_b27_c4_p1_r0_f0 = arch_r4679;
wire [31:0] stream_payload_b27_c5_p1_r0_f0 = arch_r4680;
wire [31:0] stream_payload_b27_c6_p1_r0_f0 = arch_r4681;
wire [31:0] stream_payload_b27_c7_p1_r0_f0 = arch_r4682;
wire [31:0] stream_payload_b34_c0_p1_r0_f0 = arch_r4143;
wire [31:0] stream_payload_b34_c1_p1_r0_f0 = arch_r4742;
wire [31:0] stream_payload_b34_c2_p1_r0_f0 = arch_r4743;
wire [31:0] stream_payload_b34_c3_p1_r0_f0 = arch_r4744;
wire [31:0] stream_payload_b34_c4_p1_r0_f0 = arch_r4745;
wire [31:0] stream_payload_b34_c5_p1_r0_f0 = arch_r4746;
wire [31:0] stream_payload_b34_c6_p1_r0_f0 = arch_r4747;
wire [31:0] stream_payload_b34_c7_p1_r0_f0 = arch_r4748;
wire [31:0] stream_payload_b41_c0_p1_r0_f0 = arch_r4154;
wire [31:0] stream_payload_b41_c1_p1_r0_f0 = arch_r4808;
wire [31:0] stream_payload_b41_c2_p1_r0_f0 = arch_r4809;
wire [31:0] stream_payload_b41_c3_p1_r0_f0 = arch_r4810;
wire [31:0] stream_payload_b41_c4_p1_r0_f0 = arch_r4811;
wire [31:0] stream_payload_b41_c5_p1_r0_f0 = arch_r4812;
wire [31:0] stream_payload_b41_c6_p1_r0_f0 = arch_r4813;
wire [31:0] stream_payload_b41_c7_p1_r0_f0 = arch_r4814;
wire [31:0] stream_payload_b48_c0_p1_r0_f0 = arch_r4165;
wire [31:0] stream_payload_b48_c1_p1_r0_f0 = arch_r4874;
wire [31:0] stream_payload_b48_c2_p1_r0_f0 = arch_r4875;
wire [31:0] stream_payload_b48_c3_p1_r0_f0 = arch_r4876;
wire [31:0] stream_payload_b48_c4_p1_r0_f0 = arch_r4877;
wire [31:0] stream_payload_b48_c5_p1_r0_f0 = arch_r4878;
wire [31:0] stream_payload_b48_c6_p1_r0_f0 = arch_r4879;
wire [31:0] stream_payload_b48_c7_p1_r0_f0 = arch_r4880;
wire [31:0] stream_payload_b55_c0_p1_r0_f0 = arch_r4176;
wire [31:0] stream_payload_b55_c1_p1_r0_f0 = arch_r4940;
wire [31:0] stream_payload_b55_c2_p1_r0_f0 = arch_r4941;
wire [31:0] stream_payload_b55_c3_p1_r0_f0 = arch_r4942;
wire [31:0] stream_payload_b55_c4_p1_r0_f0 = arch_r4943;
wire [31:0] stream_payload_b55_c5_p1_r0_f0 = arch_r4944;
wire [31:0] stream_payload_b55_c6_p1_r0_f0 = arch_r4945;
wire [31:0] stream_payload_b55_c7_p1_r0_f0 = arch_r4946;
wire [31:0] stream_payload_b62_c0_p1_r0_f0 = arch_r4187;
wire [31:0] stream_payload_b62_c1_p1_r0_f0 = arch_r5006;
wire [31:0] stream_payload_b62_c2_p1_r0_f0 = arch_r5007;
wire [31:0] stream_payload_b62_c3_p1_r0_f0 = arch_r5008;
wire [31:0] stream_payload_b62_c4_p1_r0_f0 = arch_r5009;
wire [31:0] stream_payload_b62_c5_p1_r0_f0 = arch_r5010;
wire [31:0] stream_payload_b62_c6_p1_r0_f0 = arch_r5011;
wire [31:0] stream_payload_b62_c7_p1_r0_f0 = arch_r5012;
wire [31:0] stream_payload_b161_c0_p1_r0_f0 = arch_r4294;
wire [31:0] stream_payload_b161_c1_p1_r0_f0 = arch_r5422;
wire [31:0] stream_payload_b161_c2_p1_r0_f0 = arch_r5423;
wire [31:0] stream_payload_b161_c3_p1_r0_f0 = arch_r5424;
wire [31:0] stream_payload_b161_c4_p1_r0_f0 = arch_r5425;
wire [31:0] stream_payload_b161_c5_p1_r0_f0 = arch_r5426;
wire [31:0] stream_payload_b161_c6_p1_r0_f0 = arch_r5427;
wire [31:0] stream_payload_b161_c7_p1_r0_f0 = arch_r5428;
wire [31:0] stream_payload_b168_c0_p1_r0_f0 = arch_r4305;
wire [31:0] stream_payload_b168_c1_p1_r0_f0 = arch_r5488;
wire [31:0] stream_payload_b168_c2_p1_r0_f0 = arch_r5489;
wire [31:0] stream_payload_b168_c3_p1_r0_f0 = arch_r5490;
wire [31:0] stream_payload_b168_c4_p1_r0_f0 = arch_r5491;
wire [31:0] stream_payload_b168_c5_p1_r0_f0 = arch_r5492;
wire [31:0] stream_payload_b168_c6_p1_r0_f0 = arch_r5493;
wire [31:0] stream_payload_b168_c7_p1_r0_f0 = arch_r5494;
wire [31:0] stream_payload_b175_c0_p1_r0_f0 = arch_r4316;
wire [31:0] stream_payload_b175_c1_p1_r0_f0 = arch_r5554;
wire [31:0] stream_payload_b175_c2_p1_r0_f0 = arch_r5555;
wire [31:0] stream_payload_b175_c3_p1_r0_f0 = arch_r5556;
wire [31:0] stream_payload_b175_c4_p1_r0_f0 = arch_r5557;
wire [31:0] stream_payload_b175_c5_p1_r0_f0 = arch_r5558;
wire [31:0] stream_payload_b175_c6_p1_r0_f0 = arch_r5559;
wire [31:0] stream_payload_b175_c7_p1_r0_f0 = arch_r5560;
wire [31:0] stream_payload_b182_c0_p1_r0_f0 = arch_r4327;
wire [31:0] stream_payload_b182_c1_p1_r0_f0 = arch_r5620;
wire [31:0] stream_payload_b182_c2_p1_r0_f0 = arch_r5621;
wire [31:0] stream_payload_b182_c3_p1_r0_f0 = arch_r5622;
wire [31:0] stream_payload_b182_c4_p1_r0_f0 = arch_r5623;
wire [31:0] stream_payload_b182_c5_p1_r0_f0 = arch_r5624;
wire [31:0] stream_payload_b182_c6_p1_r0_f0 = arch_r5625;
wire [31:0] stream_payload_b182_c7_p1_r0_f0 = arch_r5626;
wire [31:0] stream_payload_b189_c0_p1_r0_f0 = arch_r4338;
wire [31:0] stream_payload_b189_c1_p1_r0_f0 = arch_r5686;
wire [31:0] stream_payload_b189_c2_p1_r0_f0 = arch_r5687;
wire [31:0] stream_payload_b189_c3_p1_r0_f0 = arch_r5688;
wire [31:0] stream_payload_b189_c4_p1_r0_f0 = arch_r5689;
wire [31:0] stream_payload_b189_c5_p1_r0_f0 = arch_r5690;
wire [31:0] stream_payload_b189_c6_p1_r0_f0 = arch_r5691;
wire [31:0] stream_payload_b189_c7_p1_r0_f0 = arch_r5692;
wire [31:0] stream_payload_b196_c0_p1_r0_f0 = arch_r4349;
wire [31:0] stream_payload_b196_c1_p1_r0_f0 = arch_r5752;
wire [31:0] stream_payload_b196_c2_p1_r0_f0 = arch_r5753;
wire [31:0] stream_payload_b196_c3_p1_r0_f0 = arch_r5754;
wire [31:0] stream_payload_b196_c4_p1_r0_f0 = arch_r5755;
wire [31:0] stream_payload_b196_c5_p1_r0_f0 = arch_r5756;
wire [31:0] stream_payload_b196_c6_p1_r0_f0 = arch_r5757;
wire [31:0] stream_payload_b196_c7_p1_r0_f0 = arch_r5758;
wire [31:0] stream_payload_b203_c0_p1_r0_f0 = arch_r4360;
wire [31:0] stream_payload_b203_c1_p1_r0_f0 = arch_r5818;
wire [31:0] stream_payload_b203_c2_p1_r0_f0 = arch_r5819;
wire [31:0] stream_payload_b203_c3_p1_r0_f0 = arch_r5820;
wire [31:0] stream_payload_b203_c4_p1_r0_f0 = arch_r5821;
wire [31:0] stream_payload_b203_c5_p1_r0_f0 = arch_r5822;
wire [31:0] stream_payload_b203_c6_p1_r0_f0 = arch_r5823;
wire [31:0] stream_payload_b203_c7_p1_r0_f0 = arch_r5824;
wire [31:0] stream_payload_b210_c0_p1_r0_f0 = arch_r4371;
wire [31:0] stream_payload_b210_c1_p1_r0_f0 = arch_r5884;
wire [31:0] stream_payload_b210_c2_p1_r0_f0 = arch_r5885;
wire [31:0] stream_payload_b210_c3_p1_r0_f0 = arch_r5886;
wire [31:0] stream_payload_b210_c4_p1_r0_f0 = arch_r5887;
wire [31:0] stream_payload_b210_c5_p1_r0_f0 = arch_r5888;
wire [31:0] stream_payload_b210_c6_p1_r0_f0 = arch_r5889;
wire [31:0] stream_payload_b210_c7_p1_r0_f0 = arch_r5890;
wire [31:0] stream_payload_b218_c1_p1_r0_f0 = lreg_b218_c0_s4_4;
wire [31:0] stream_payload_b221_c1_p1_r0_f0 = lreg_b221_c0_s0_0;
wire [31:0] stream_payload_b221_c2_p1_r0_f0 = arch_r4107;
wire [31:0] stream_payload_b221_c3_p1_r0_f0 = arch_r4108;
assign stream_enqueue_p1_field0 = (((((((((blk13_r0_c0_commit ? stream_payload_b13_c0_p1_r0_f0 : 32'd0) | (blk13_r0_c1_commit ? stream_payload_b13_c1_p1_r0_f0 : 32'd0)) | ((blk13_r0_c2_commit ? stream_payload_b13_c2_p1_r0_f0 : 32'd0) | (blk13_r0_c3_commit ? stream_payload_b13_c3_p1_r0_f0 : 32'd0))) | (((blk13_r0_c4_commit ? stream_payload_b13_c4_p1_r0_f0 : 32'd0) | (blk13_r0_c5_commit ? stream_payload_b13_c5_p1_r0_f0 : 32'd0)) | ((blk13_r0_c6_commit ? stream_payload_b13_c6_p1_r0_f0 : 32'd0) | (blk13_r0_c7_commit ? stream_payload_b13_c7_p1_r0_f0 : 32'd0)))) | ((((blk20_r0_c0_commit ? stream_payload_b20_c0_p1_r0_f0 : 32'd0) | (blk20_r0_c1_commit ? stream_payload_b20_c1_p1_r0_f0 : 32'd0)) | ((blk20_r0_c2_commit ? stream_payload_b20_c2_p1_r0_f0 : 32'd0) | (blk20_r0_c3_commit ? stream_payload_b20_c3_p1_r0_f0 : 32'd0))) | (((blk20_r0_c4_commit ? stream_payload_b20_c4_p1_r0_f0 : 32'd0) | (blk20_r0_c5_commit ? stream_payload_b20_c5_p1_r0_f0 : 32'd0)) | ((blk20_r0_c6_commit ? stream_payload_b20_c6_p1_r0_f0 : 32'd0) | (blk20_r0_c7_commit ? stream_payload_b20_c7_p1_r0_f0 : 32'd0))))) | (((((blk27_r0_c0_commit ? stream_payload_b27_c0_p1_r0_f0 : 32'd0) | (blk27_r0_c1_commit ? stream_payload_b27_c1_p1_r0_f0 : 32'd0)) | ((blk27_r0_c2_commit ? stream_payload_b27_c2_p1_r0_f0 : 32'd0) | (blk27_r0_c3_commit ? stream_payload_b27_c3_p1_r0_f0 : 32'd0))) | (((blk27_r0_c4_commit ? stream_payload_b27_c4_p1_r0_f0 : 32'd0) | (blk27_r0_c5_commit ? stream_payload_b27_c5_p1_r0_f0 : 32'd0)) | ((blk27_r0_c6_commit ? stream_payload_b27_c6_p1_r0_f0 : 32'd0) | (blk27_r0_c7_commit ? stream_payload_b27_c7_p1_r0_f0 : 32'd0)))) | ((((blk34_r0_c0_commit ? stream_payload_b34_c0_p1_r0_f0 : 32'd0) | (blk34_r0_c1_commit ? stream_payload_b34_c1_p1_r0_f0 : 32'd0)) | ((blk34_r0_c2_commit ? stream_payload_b34_c2_p1_r0_f0 : 32'd0) | (blk34_r0_c3_commit ? stream_payload_b34_c3_p1_r0_f0 : 32'd0))) | (((blk34_r0_c4_commit ? stream_payload_b34_c4_p1_r0_f0 : 32'd0) | (blk34_r0_c5_commit ? stream_payload_b34_c5_p1_r0_f0 : 32'd0)) | ((blk34_r0_c6_commit ? stream_payload_b34_c6_p1_r0_f0 : 32'd0) | (blk34_r0_c7_commit ? stream_payload_b34_c7_p1_r0_f0 : 32'd0)))))) | ((((((blk41_r0_c0_commit ? stream_payload_b41_c0_p1_r0_f0 : 32'd0) | (blk41_r0_c1_commit ? stream_payload_b41_c1_p1_r0_f0 : 32'd0)) | ((blk41_r0_c2_commit ? stream_payload_b41_c2_p1_r0_f0 : 32'd0) | (blk41_r0_c3_commit ? stream_payload_b41_c3_p1_r0_f0 : 32'd0))) | (((blk41_r0_c4_commit ? stream_payload_b41_c4_p1_r0_f0 : 32'd0) | (blk41_r0_c5_commit ? stream_payload_b41_c5_p1_r0_f0 : 32'd0)) | ((blk41_r0_c6_commit ? stream_payload_b41_c6_p1_r0_f0 : 32'd0) | (blk41_r0_c7_commit ? stream_payload_b41_c7_p1_r0_f0 : 32'd0)))) | ((((blk48_r0_c0_commit ? stream_payload_b48_c0_p1_r0_f0 : 32'd0) | (blk48_r0_c1_commit ? stream_payload_b48_c1_p1_r0_f0 : 32'd0)) | ((blk48_r0_c2_commit ? stream_payload_b48_c2_p1_r0_f0 : 32'd0) | (blk48_r0_c3_commit ? stream_payload_b48_c3_p1_r0_f0 : 32'd0))) | (((blk48_r0_c4_commit ? stream_payload_b48_c4_p1_r0_f0 : 32'd0) | (blk48_r0_c5_commit ? stream_payload_b48_c5_p1_r0_f0 : 32'd0)) | ((blk48_r0_c6_commit ? stream_payload_b48_c6_p1_r0_f0 : 32'd0) | (blk48_r0_c7_commit ? stream_payload_b48_c7_p1_r0_f0 : 32'd0))))) | (((((blk55_r0_c0_commit ? stream_payload_b55_c0_p1_r0_f0 : 32'd0) | (blk55_r0_c1_commit ? stream_payload_b55_c1_p1_r0_f0 : 32'd0)) | ((blk55_r0_c2_commit ? stream_payload_b55_c2_p1_r0_f0 : 32'd0) | (blk55_r0_c3_commit ? stream_payload_b55_c3_p1_r0_f0 : 32'd0))) | (((blk55_r0_c4_commit ? stream_payload_b55_c4_p1_r0_f0 : 32'd0) | (blk55_r0_c5_commit ? stream_payload_b55_c5_p1_r0_f0 : 32'd0)) | ((blk55_r0_c6_commit ? stream_payload_b55_c6_p1_r0_f0 : 32'd0) | (blk55_r0_c7_commit ? stream_payload_b55_c7_p1_r0_f0 : 32'd0)))) | ((((blk62_r0_c0_commit ? stream_payload_b62_c0_p1_r0_f0 : 32'd0) | (blk62_r0_c1_commit ? stream_payload_b62_c1_p1_r0_f0 : 32'd0)) | ((blk62_r0_c2_commit ? stream_payload_b62_c2_p1_r0_f0 : 32'd0) | (blk62_r0_c3_commit ? stream_payload_b62_c3_p1_r0_f0 : 32'd0))) | (((blk62_r0_c4_commit ? stream_payload_b62_c4_p1_r0_f0 : 32'd0) | (blk62_r0_c5_commit ? stream_payload_b62_c5_p1_r0_f0 : 32'd0)) | ((blk62_r0_c6_commit ? stream_payload_b62_c6_p1_r0_f0 : 32'd0) | (blk62_r0_c7_commit ? stream_payload_b62_c7_p1_r0_f0 : 32'd0))))))) | (((((((blk161_r0_c0_commit ? stream_payload_b161_c0_p1_r0_f0 : 32'd0) | (blk161_r0_c1_commit ? stream_payload_b161_c1_p1_r0_f0 : 32'd0)) | ((blk161_r0_c2_commit ? stream_payload_b161_c2_p1_r0_f0 : 32'd0) | (blk161_r0_c3_commit ? stream_payload_b161_c3_p1_r0_f0 : 32'd0))) | (((blk161_r0_c4_commit ? stream_payload_b161_c4_p1_r0_f0 : 32'd0) | (blk161_r0_c5_commit ? stream_payload_b161_c5_p1_r0_f0 : 32'd0)) | ((blk161_r0_c6_commit ? stream_payload_b161_c6_p1_r0_f0 : 32'd0) | (blk161_r0_c7_commit ? stream_payload_b161_c7_p1_r0_f0 : 32'd0)))) | ((((blk168_r0_c0_commit ? stream_payload_b168_c0_p1_r0_f0 : 32'd0) | (blk168_r0_c1_commit ? stream_payload_b168_c1_p1_r0_f0 : 32'd0)) | ((blk168_r0_c2_commit ? stream_payload_b168_c2_p1_r0_f0 : 32'd0) | (blk168_r0_c3_commit ? stream_payload_b168_c3_p1_r0_f0 : 32'd0))) | (((blk168_r0_c4_commit ? stream_payload_b168_c4_p1_r0_f0 : 32'd0) | (blk168_r0_c5_commit ? stream_payload_b168_c5_p1_r0_f0 : 32'd0)) | ((blk168_r0_c6_commit ? stream_payload_b168_c6_p1_r0_f0 : 32'd0) | (blk168_r0_c7_commit ? stream_payload_b168_c7_p1_r0_f0 : 32'd0))))) | (((((blk175_r0_c0_commit ? stream_payload_b175_c0_p1_r0_f0 : 32'd0) | (blk175_r0_c1_commit ? stream_payload_b175_c1_p1_r0_f0 : 32'd0)) | ((blk175_r0_c2_commit ? stream_payload_b175_c2_p1_r0_f0 : 32'd0) | (blk175_r0_c3_commit ? stream_payload_b175_c3_p1_r0_f0 : 32'd0))) | (((blk175_r0_c4_commit ? stream_payload_b175_c4_p1_r0_f0 : 32'd0) | (blk175_r0_c5_commit ? stream_payload_b175_c5_p1_r0_f0 : 32'd0)) | ((blk175_r0_c6_commit ? stream_payload_b175_c6_p1_r0_f0 : 32'd0) | (blk175_r0_c7_commit ? stream_payload_b175_c7_p1_r0_f0 : 32'd0)))) | ((((blk182_r0_c0_commit ? stream_payload_b182_c0_p1_r0_f0 : 32'd0) | (blk182_r0_c1_commit ? stream_payload_b182_c1_p1_r0_f0 : 32'd0)) | ((blk182_r0_c2_commit ? stream_payload_b182_c2_p1_r0_f0 : 32'd0) | (blk182_r0_c3_commit ? stream_payload_b182_c3_p1_r0_f0 : 32'd0))) | (((blk182_r0_c4_commit ? stream_payload_b182_c4_p1_r0_f0 : 32'd0) | (blk182_r0_c5_commit ? stream_payload_b182_c5_p1_r0_f0 : 32'd0)) | ((blk182_r0_c6_commit ? stream_payload_b182_c6_p1_r0_f0 : 32'd0) | (blk182_r0_c7_commit ? stream_payload_b182_c7_p1_r0_f0 : 32'd0)))))) | ((((((blk189_r0_c0_commit ? stream_payload_b189_c0_p1_r0_f0 : 32'd0) | (blk189_r0_c1_commit ? stream_payload_b189_c1_p1_r0_f0 : 32'd0)) | ((blk189_r0_c2_commit ? stream_payload_b189_c2_p1_r0_f0 : 32'd0) | (blk189_r0_c3_commit ? stream_payload_b189_c3_p1_r0_f0 : 32'd0))) | (((blk189_r0_c4_commit ? stream_payload_b189_c4_p1_r0_f0 : 32'd0) | (blk189_r0_c5_commit ? stream_payload_b189_c5_p1_r0_f0 : 32'd0)) | ((blk189_r0_c6_commit ? stream_payload_b189_c6_p1_r0_f0 : 32'd0) | (blk189_r0_c7_commit ? stream_payload_b189_c7_p1_r0_f0 : 32'd0)))) | ((((blk196_r0_c0_commit ? stream_payload_b196_c0_p1_r0_f0 : 32'd0) | (blk196_r0_c1_commit ? stream_payload_b196_c1_p1_r0_f0 : 32'd0)) | ((blk196_r0_c2_commit ? stream_payload_b196_c2_p1_r0_f0 : 32'd0) | (blk196_r0_c3_commit ? stream_payload_b196_c3_p1_r0_f0 : 32'd0))) | (((blk196_r0_c4_commit ? stream_payload_b196_c4_p1_r0_f0 : 32'd0) | (blk196_r0_c5_commit ? stream_payload_b196_c5_p1_r0_f0 : 32'd0)) | ((blk196_r0_c6_commit ? stream_payload_b196_c6_p1_r0_f0 : 32'd0) | (blk196_r0_c7_commit ? stream_payload_b196_c7_p1_r0_f0 : 32'd0))))) | (((((blk203_r0_c0_commit ? stream_payload_b203_c0_p1_r0_f0 : 32'd0) | (blk203_r0_c1_commit ? stream_payload_b203_c1_p1_r0_f0 : 32'd0)) | ((blk203_r0_c2_commit ? stream_payload_b203_c2_p1_r0_f0 : 32'd0) | (blk203_r0_c3_commit ? stream_payload_b203_c3_p1_r0_f0 : 32'd0))) | (((blk203_r0_c4_commit ? stream_payload_b203_c4_p1_r0_f0 : 32'd0) | (blk203_r0_c5_commit ? stream_payload_b203_c5_p1_r0_f0 : 32'd0)) | ((blk203_r0_c6_commit ? stream_payload_b203_c6_p1_r0_f0 : 32'd0) | (blk203_r0_c7_commit ? stream_payload_b203_c7_p1_r0_f0 : 32'd0)))) | ((((blk210_r0_c0_commit ? stream_payload_b210_c0_p1_r0_f0 : 32'd0) | (blk210_r0_c1_commit ? stream_payload_b210_c1_p1_r0_f0 : 32'd0)) | ((blk210_r0_c2_commit ? stream_payload_b210_c2_p1_r0_f0 : 32'd0) | (blk210_r0_c3_commit ? stream_payload_b210_c3_p1_r0_f0 : 32'd0))) | (((blk210_r0_c4_commit ? stream_payload_b210_c4_p1_r0_f0 : 32'd0) | (blk210_r0_c5_commit ? stream_payload_b210_c5_p1_r0_f0 : 32'd0)) | ((blk210_r0_c6_commit ? stream_payload_b210_c6_p1_r0_f0 : 32'd0) | (blk210_r0_c7_commit ? stream_payload_b210_c7_p1_r0_f0 : 32'd0)))))))) | ((((blk218_r0_c0_commit ? 32'd1 : 32'd0) | (blk218_r0_c1_commit ? stream_payload_b218_c1_p1_r0_f0 : 32'd0)) | ((blk218_r0_c2_commit ? lreg_b218_c1_s0_0_read_capture_b218_c1_s0_row_read_e2_age1_r0 : 32'd0) | (blk218_r0_c3_commit ? lreg_b218_c2_s0_0_read_capture_b218_c2_s0_row_read_e3_age1_r0 : 32'd0))) | (((blk221_r0_c0_commit ? 32'd7 : 32'd0) | (blk221_r0_c1_commit ? stream_payload_b221_c1_p1_r0_f0 : 32'd0)) | ((blk221_r0_c2_commit ? stream_payload_b221_c2_p1_r0_f0 : 32'd0) | (blk221_r0_c3_commit ? stream_payload_b221_c3_p1_r0_f0 : 32'd0)))));
assign stream_payload_b101_c0_p2_r0_f0 = arch_r4235;
wire operator0_body_slot0_done = (operator0_body_slot0_live & ($unsigned({{1{1'b0}}, operator0_body_slot0_age}) == $unsigned(2'd1)));
assign operator0_body_slot0_scalar0_owner0 = arch_r6003;
wire operator1_body_slot0_done = (operator1_body_slot0_live & ($unsigned({{1{1'b0}}, operator1_body_slot0_age}) == $unsigned(2'd2)));
assign blk66_write_3_0_4200_data = arch_r4104;
assign blk66_write_3_0_4203_data = arch_r4101;
assign blk66_write_3_0_4204_data = arch_r4100;
assign blk66_write_3_0_4205_data = arch_r4099;
assign blk66_write_3_0_4206_data = arch_r4098;
assign blk66_write_3_0_4207_data = arch_r4097;
assign blk66_write_3_0_4208_data = arch_r4096;
assign fu_c0_int_mul__w15__u7__s9__VDSP1_0_p0_arm10 = lreg_b98_c0_s18_18;
always @(posedge clk) begin
    if (!rst_n) scope_reset_n_q <= 1'd0;
    else scope_reset_n_q <= rst_n;
    if (!scope_reset_n_q) bank28_reset_ready_q <= 1'd0;
    else bank28_reset_ready_q <= (bank28_reset_ready_q | ($unsigned(bank28_reset_cycle_q) == $unsigned(10'd511)));
    if (!scope_reset_n_q) bank28_reset_cycle_q <= 10'd0;
    else bank28_reset_cycle_q <= (bank28_reset_ready_q ? bank28_reset_cycle_q : (bank28_reset_cycle_q + 10'd1));
    if (!scope_reset_n_q) blk7_admission_first_q <= 1'd1;
    else blk7_admission_first_q <= (blk7_decision_last | (blk7_r0_admit ? 1'd0 : blk7_admission_first_q));
    if (!scope_reset_n_q) blk7_token_first_s0 <= 1'd0;
    else blk7_token_first_s0 <= ((!blk7_phase_q) ? blk7_admission_first : blk7_token_first_s0);
    if (!scope_reset_n_q) blk7_token_first_s1 <= 1'd0;
    else blk7_token_first_s1 <= ((!blk7_phase_q) ? blk7_token_first_s0 : blk7_token_first_s1);
    if (!scope_reset_n_q) blk7_token_first_s2 <= 1'd0;
    else blk7_token_first_s2 <= ((!blk7_phase_q) ? blk7_token_first_s1 : blk7_token_first_s2);
    if (!scope_reset_n_q) blk7_token_last_token_s0 <= 1'd0;
    else blk7_token_last_token_s0 <= (blk7_decision_last | ((!blk7_phase_q) ? 1'd0 : blk7_token_last_token_s0));
    if (!scope_reset_n_q) blk7_token_last_token_s1 <= 1'd0;
    else blk7_token_last_token_s1 <= ((!blk7_phase_q) ? blk7_token_last_token_s0_value : blk7_token_last_token_s1);
    if (!scope_reset_n_q) blk7_token_last_token_s2 <= 1'd0;
    else blk7_token_last_token_s2 <= ((!blk7_phase_q) ? blk7_token_last_token_s1 : blk7_token_last_token_s2);
    if (!scope_reset_n_q) blk7_r0_pending_q <= 1'd1;
    else blk7_r0_pending_q <= (blk7_r0_reset ? 1'd1 : ((blk7_r0_pending_q & (!blk7_r0_admit)) | (blk7_r0_c1_selected & endpoint16_valid)));
    if (!scope_reset_n_q) blk8_admission_first_q <= 1'd1;
    else blk8_admission_first_q <= (blk8_decision_last | (blk8_r0_admit ? 1'd0 : blk8_admission_first_q));
    if (!scope_reset_n_q) blk8_token_first_s0 <= 1'd0;
    else blk8_token_first_s0 <= ((!blk8_phase_q) ? blk8_admission_first : blk8_token_first_s0);
    if (!scope_reset_n_q) blk8_token_first_s1 <= 1'd0;
    else blk8_token_first_s1 <= ((!blk8_phase_q) ? blk8_token_first_s0 : blk8_token_first_s1);
    if (!scope_reset_n_q) blk8_token_first_s2 <= 1'd0;
    else blk8_token_first_s2 <= ((!blk8_phase_q) ? blk8_token_first_s1 : blk8_token_first_s2);
    if (!scope_reset_n_q) blk8_token_last_token_s0 <= 1'd0;
    else blk8_token_last_token_s0 <= (blk8_decision_last | ((!blk8_phase_q) ? 1'd0 : blk8_token_last_token_s0));
    if (!scope_reset_n_q) blk8_token_last_token_s1 <= 1'd0;
    else blk8_token_last_token_s1 <= ((!blk8_phase_q) ? blk8_token_last_token_s0_value : blk8_token_last_token_s1);
    if (!scope_reset_n_q) blk8_token_last_token_s2 <= 1'd0;
    else blk8_token_last_token_s2 <= ((!blk8_phase_q) ? blk8_token_last_token_s1 : blk8_token_last_token_s2);
    if (!scope_reset_n_q) blk8_r0_pending_q <= 1'd1;
    else blk8_r0_pending_q <= (blk8_r0_reset ? 1'd1 : ((blk8_r0_pending_q & (!blk8_r0_admit)) | (blk8_r0_c1_selected & endpoint17_valid)));
    if (!scope_reset_n_q) blk155_admission_first_q <= 1'd1;
    else blk155_admission_first_q <= (blk155_decision_last | (blk155_r0_admit ? 1'd0 : blk155_admission_first_q));
    if (!scope_reset_n_q) blk155_token_first_s0 <= 1'd0;
    else blk155_token_first_s0 <= ((!blk155_phase_q) ? blk155_admission_first : blk155_token_first_s0);
    if (!scope_reset_n_q) blk155_token_first_s1 <= 1'd0;
    else blk155_token_first_s1 <= ((!blk155_phase_q) ? blk155_token_first_s0 : blk155_token_first_s1);
    if (!scope_reset_n_q) blk155_token_first_s2 <= 1'd0;
    else blk155_token_first_s2 <= ((!blk155_phase_q) ? blk155_token_first_s1 : blk155_token_first_s2);
    if (!scope_reset_n_q) blk155_token_last_token_s0 <= 1'd0;
    else blk155_token_last_token_s0 <= (blk155_decision_last | ((!blk155_phase_q) ? 1'd0 : blk155_token_last_token_s0));
    if (!scope_reset_n_q) blk155_token_last_token_s1 <= 1'd0;
    else blk155_token_last_token_s1 <= ((!blk155_phase_q) ? blk155_token_last_token_s0_value : blk155_token_last_token_s1);
    if (!scope_reset_n_q) blk155_token_last_token_s2 <= 1'd0;
    else blk155_token_last_token_s2 <= ((!blk155_phase_q) ? blk155_token_last_token_s1 : blk155_token_last_token_s2);
    if (!scope_reset_n_q) blk155_r0_pending_q <= 1'd1;
    else blk155_r0_pending_q <= (blk155_r0_reset ? 1'd1 : ((blk155_r0_pending_q & (!blk155_r0_admit)) | (blk155_r0_c1_selected & endpoint16_valid)));
    if (!scope_reset_n_q) blk156_admission_first_q <= 1'd1;
    else blk156_admission_first_q <= (blk156_decision_last | (blk156_r0_admit ? 1'd0 : blk156_admission_first_q));
    if (!scope_reset_n_q) blk156_token_first_s0 <= 1'd0;
    else blk156_token_first_s0 <= ((!blk156_phase_q) ? blk156_admission_first : blk156_token_first_s0);
    if (!scope_reset_n_q) blk156_token_first_s1 <= 1'd0;
    else blk156_token_first_s1 <= ((!blk156_phase_q) ? blk156_token_first_s0 : blk156_token_first_s1);
    if (!scope_reset_n_q) blk156_token_first_s2 <= 1'd0;
    else blk156_token_first_s2 <= ((!blk156_phase_q) ? blk156_token_first_s1 : blk156_token_first_s2);
    if (!scope_reset_n_q) blk156_token_last_token_s0 <= 1'd0;
    else blk156_token_last_token_s0 <= (blk156_decision_last | ((!blk156_phase_q) ? 1'd0 : blk156_token_last_token_s0));
    if (!scope_reset_n_q) blk156_token_last_token_s1 <= 1'd0;
    else blk156_token_last_token_s1 <= ((!blk156_phase_q) ? blk156_token_last_token_s0_value : blk156_token_last_token_s1);
    if (!scope_reset_n_q) blk156_token_last_token_s2 <= 1'd0;
    else blk156_token_last_token_s2 <= ((!blk156_phase_q) ? blk156_token_last_token_s1 : blk156_token_last_token_s2);
    if (!scope_reset_n_q) blk156_r0_pending_q <= 1'd1;
    else blk156_r0_pending_q <= (blk156_r0_reset ? 1'd1 : ((blk156_r0_pending_q & (!blk156_r0_admit)) | (blk156_r0_c1_selected & endpoint17_valid)));
    if (!scope_reset_n_q) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!scope_reset_n_q) blk0_r0_token_q <= 1'd0;
    else blk0_r0_token_q <= ((blk0_r0_token_q & (!blk0_r0_c5_active)) | (control_pin_launch_level & (!launch_seen_q)));
    if (!scope_reset_n_q) blk1_r0_token_q <= 1'd0;
    else blk1_r0_token_q <= ((blk0_r0_c5_active | blk128_r0_live) | (blk1_r0_token_q & (!blk1_r0_live)));
    if (!scope_reset_n_q) blk2_r0_first_q <= 1'd1;
    else blk2_r0_first_q <= ((blk2_r0_first_q | blk1_r0_live) & (!(blk67_r0_take_1 | blk86_r0_c2_active)));
    if (!scope_reset_n_q) blk2_r0_token_q <= 1'd0;
    else blk2_r0_token_q <= (((blk1_r0_live | blk67_r0_take_1) | blk86_r0_c2_active) | (blk2_r0_token_q & (!(blk2_r0_take_0 | blk2_r0_take_1))));
    if (!scope_reset_n_q) blk4_r0_token_q <= 1'd0;
    else blk4_r0_token_q <= (blk7_r0_take_0 | (blk4_r0_token_q & (!blk4_r0_live)));
    if (!scope_reset_n_q) blk5_r0_token_q <= 1'd0;
    else blk5_r0_token_q <= ((blk2_r0_take_0 | blk4_r0_live) | (blk5_r0_token_q & (!(blk5_r0_take_0 | blk5_r0_take_1))));
    if (!scope_reset_n_q) blk7_r0_token_q <= 1'd0;
    else blk7_r0_token_q <= (blk2_r0_take_1 | (blk7_r0_token_q & (!blk7_r0_take_0)));
    if (!scope_reset_n_q) blk7_valid_q <= 3'd0;
    else blk7_valid_q <= blk7_valid_next_use_e1;
    if (!scope_reset_n_q) blk7_phase_q <= 1'd0;
    else blk7_phase_q <= blk7_phase_next_use_e1;
    pipeline_b7_v4422_g1_q <= (blk7_r0_c2_selected ? pipeline_b7_v4422_g0_q : pipeline_b7_v4422_g1_q);
    pipeline_b7_v4422_g2_q <= (blk7_r0_c4_selected ? pipeline_b7_v4422_g1_q : pipeline_b7_v4422_g2_q);
    if (!scope_reset_n_q) blk8_r0_token_q <= 1'd0;
    else blk8_r0_token_q <= (blk5_r0_take_1 | (blk8_r0_token_q & (!blk8_r0_take_0)));
    if (!scope_reset_n_q) blk8_valid_q <= 3'd0;
    else blk8_valid_q <= blk8_valid_next_use_e1;
    if (!scope_reset_n_q) blk8_phase_q <= 1'd0;
    else blk8_phase_q <= blk8_phase_next_use_e1;
    pipeline_b8_v4483_g1_q <= (blk8_r0_c2_selected ? pipeline_b8_v4483_g0_q : pipeline_b8_v4483_g1_q);
    pipeline_b8_v4483_g2_q <= (blk8_r0_c4_selected ? pipeline_b8_v4483_g1_q : pipeline_b8_v4483_g2_q);
    if (!scope_reset_n_q) blk9_r0_token_q <= 1'd0;
    else blk9_r0_token_q <= (blk8_r0_take_0 | (blk9_r0_token_q & (!blk9_r0_live)));
    if (!scope_reset_n_q) blk10_r0_token_q <= 1'd0;
    else blk10_r0_token_q <= ((blk5_r0_take_0 | blk9_r0_live) | (blk10_r0_token_q & (!(blk10_r0_take_0 | blk10_r0_take_1))));
    if (!scope_reset_n_q) blk12_r0_token_q <= 1'd0;
    else blk12_r0_token_q <= ((blk10_r0_take_1 | blk15_r0_take_0) | (blk12_r0_token_q & (!(blk12_r0_take_0 | blk12_r0_take_1))));
    if (!scope_reset_n_q) blk13_r0_token_q <= 1'd0;
    else blk13_r0_token_q <= (blk12_r0_take_1 | (blk13_r0_token_q & (!blk13_r0_c7_commit)));
    if (!scope_reset_n_q) blk14_r0_token_q <= 1'd0;
    else blk14_r0_token_q <= (blk12_r0_take_0 | (blk14_r0_token_q & (!blk14_r0_c5_active)));
    if (!scope_reset_n_q) blk15_r0_token_q <= 1'd0;
    else blk15_r0_token_q <= ((blk13_r0_c7_commit | blk14_r0_c5_active) | (blk15_r0_token_q & (!(blk15_r0_take_0 | blk15_r0_take_1))));
    if (!scope_reset_n_q) blk16_r0_token_q <= 1'd0;
    else blk16_r0_token_q <= (blk15_r0_take_1 | (blk16_r0_token_q & (!blk16_r0_live)));
    if (!scope_reset_n_q) blk17_r0_token_q <= 1'd0;
    else blk17_r0_token_q <= ((blk10_r0_take_0 | blk16_r0_live) | (blk17_r0_token_q & (!(blk17_r0_take_0 | blk17_r0_take_1))));
    if (!scope_reset_n_q) blk19_r0_token_q <= 1'd0;
    else blk19_r0_token_q <= ((blk17_r0_take_1 | blk22_r0_take_0) | (blk19_r0_token_q & (!(blk19_r0_take_0 | blk19_r0_take_1))));
    if (!scope_reset_n_q) blk20_r0_token_q <= 1'd0;
    else blk20_r0_token_q <= (blk19_r0_take_1 | (blk20_r0_token_q & (!blk20_r0_c7_commit)));
    if (!scope_reset_n_q) blk21_r0_token_q <= 1'd0;
    else blk21_r0_token_q <= (blk19_r0_take_0 | (blk21_r0_token_q & (!blk21_r0_c5_active)));
    if (!scope_reset_n_q) blk22_r0_token_q <= 1'd0;
    else blk22_r0_token_q <= ((blk20_r0_c7_commit | blk21_r0_c5_active) | (blk22_r0_token_q & (!(blk22_r0_take_0 | blk22_r0_take_1))));
    if (!scope_reset_n_q) blk23_r0_token_q <= 1'd0;
    else blk23_r0_token_q <= (blk22_r0_take_1 | (blk23_r0_token_q & (!blk23_r0_live)));
    if (!scope_reset_n_q) blk24_r0_token_q <= 1'd0;
    else blk24_r0_token_q <= ((blk17_r0_take_0 | blk23_r0_live) | (blk24_r0_token_q & (!(blk24_r0_take_0 | blk24_r0_take_1))));
    if (!scope_reset_n_q) blk26_r0_token_q <= 1'd0;
    else blk26_r0_token_q <= ((blk24_r0_take_1 | blk29_r0_take_0) | (blk26_r0_token_q & (!(blk26_r0_take_0 | blk26_r0_take_1))));
    if (!scope_reset_n_q) blk27_r0_token_q <= 1'd0;
    else blk27_r0_token_q <= (blk26_r0_take_1 | (blk27_r0_token_q & (!blk27_r0_c7_commit)));
    if (!scope_reset_n_q) blk28_r0_token_q <= 1'd0;
    else blk28_r0_token_q <= (blk26_r0_take_0 | (blk28_r0_token_q & (!blk28_r0_c5_active)));
    if (!scope_reset_n_q) blk29_r0_token_q <= 1'd0;
    else blk29_r0_token_q <= ((blk27_r0_c7_commit | blk28_r0_c5_active) | (blk29_r0_token_q & (!(blk29_r0_take_0 | blk29_r0_take_1))));
    if (!scope_reset_n_q) blk30_r0_token_q <= 1'd0;
    else blk30_r0_token_q <= (blk29_r0_take_1 | (blk30_r0_token_q & (!blk30_r0_live)));
    if (!scope_reset_n_q) blk31_r0_token_q <= 1'd0;
    else blk31_r0_token_q <= ((blk24_r0_take_0 | blk30_r0_live) | (blk31_r0_token_q & (!(blk31_r0_take_0 | blk31_r0_take_1))));
    if (!scope_reset_n_q) blk33_r0_token_q <= 1'd0;
    else blk33_r0_token_q <= ((blk31_r0_take_1 | blk36_r0_take_0) | (blk33_r0_token_q & (!(blk33_r0_take_0 | blk33_r0_take_1))));
    if (!scope_reset_n_q) blk34_r0_token_q <= 1'd0;
    else blk34_r0_token_q <= (blk33_r0_take_1 | (blk34_r0_token_q & (!blk34_r0_c7_commit)));
    if (!scope_reset_n_q) blk35_r0_token_q <= 1'd0;
    else blk35_r0_token_q <= (blk33_r0_take_0 | (blk35_r0_token_q & (!blk35_r0_c5_active)));
    if (!scope_reset_n_q) blk36_r0_token_q <= 1'd0;
    else blk36_r0_token_q <= ((blk34_r0_c7_commit | blk35_r0_c5_active) | (blk36_r0_token_q & (!(blk36_r0_take_0 | blk36_r0_take_1))));
    if (!scope_reset_n_q) blk37_r0_token_q <= 1'd0;
    else blk37_r0_token_q <= (blk36_r0_take_1 | (blk37_r0_token_q & (!blk37_r0_live)));
    if (!scope_reset_n_q) blk38_r0_token_q <= 1'd0;
    else blk38_r0_token_q <= ((blk31_r0_take_0 | blk37_r0_live) | (blk38_r0_token_q & (!(blk38_r0_take_0 | blk38_r0_take_1))));
    if (!scope_reset_n_q) blk40_r0_token_q <= 1'd0;
    else blk40_r0_token_q <= ((blk38_r0_take_1 | blk43_r0_take_0) | (blk40_r0_token_q & (!(blk40_r0_take_0 | blk40_r0_take_1))));
    if (!scope_reset_n_q) blk41_r0_token_q <= 1'd0;
    else blk41_r0_token_q <= (blk40_r0_take_1 | (blk41_r0_token_q & (!blk41_r0_c7_commit)));
    if (!scope_reset_n_q) blk42_r0_token_q <= 1'd0;
    else blk42_r0_token_q <= (blk40_r0_take_0 | (blk42_r0_token_q & (!blk42_r0_c5_active)));
    if (!scope_reset_n_q) blk43_r0_token_q <= 1'd0;
    else blk43_r0_token_q <= ((blk41_r0_c7_commit | blk42_r0_c5_active) | (blk43_r0_token_q & (!(blk43_r0_take_0 | blk43_r0_take_1))));
    if (!scope_reset_n_q) blk44_r0_token_q <= 1'd0;
    else blk44_r0_token_q <= (blk43_r0_take_1 | (blk44_r0_token_q & (!blk44_r0_live)));
    if (!scope_reset_n_q) blk45_r0_token_q <= 1'd0;
    else blk45_r0_token_q <= ((blk38_r0_take_0 | blk44_r0_live) | (blk45_r0_token_q & (!(blk45_r0_take_0 | blk45_r0_take_1))));
    if (!scope_reset_n_q) blk47_r0_token_q <= 1'd0;
    else blk47_r0_token_q <= ((blk45_r0_take_1 | blk50_r0_take_0) | (blk47_r0_token_q & (!(blk47_r0_take_0 | blk47_r0_take_1))));
    if (!scope_reset_n_q) blk48_r0_token_q <= 1'd0;
    else blk48_r0_token_q <= (blk47_r0_take_1 | (blk48_r0_token_q & (!blk48_r0_c7_commit)));
    if (!scope_reset_n_q) blk49_r0_token_q <= 1'd0;
    else blk49_r0_token_q <= (blk47_r0_take_0 | (blk49_r0_token_q & (!blk49_r0_c5_active)));
    if (!scope_reset_n_q) blk50_r0_token_q <= 1'd0;
    else blk50_r0_token_q <= ((blk48_r0_c7_commit | blk49_r0_c5_active) | (blk50_r0_token_q & (!(blk50_r0_take_0 | blk50_r0_take_1))));
    if (!scope_reset_n_q) blk51_r0_token_q <= 1'd0;
    else blk51_r0_token_q <= (blk50_r0_take_1 | (blk51_r0_token_q & (!blk51_r0_live)));
    if (!scope_reset_n_q) blk52_r0_token_q <= 1'd0;
    else blk52_r0_token_q <= ((blk45_r0_take_0 | blk51_r0_live) | (blk52_r0_token_q & (!(blk52_r0_take_0 | blk52_r0_take_1))));
    if (!scope_reset_n_q) blk54_r0_token_q <= 1'd0;
    else blk54_r0_token_q <= ((blk52_r0_take_1 | blk57_r0_take_0) | (blk54_r0_token_q & (!(blk54_r0_take_0 | blk54_r0_take_1))));
    if (!scope_reset_n_q) blk55_r0_token_q <= 1'd0;
    else blk55_r0_token_q <= (blk54_r0_take_1 | (blk55_r0_token_q & (!blk55_r0_c7_commit)));
    if (!scope_reset_n_q) blk56_r0_token_q <= 1'd0;
    else blk56_r0_token_q <= (blk54_r0_take_0 | (blk56_r0_token_q & (!blk56_r0_c5_active)));
    if (!scope_reset_n_q) blk57_r0_token_q <= 1'd0;
    else blk57_r0_token_q <= ((blk55_r0_c7_commit | blk56_r0_c5_active) | (blk57_r0_token_q & (!(blk57_r0_take_0 | blk57_r0_take_1))));
    if (!scope_reset_n_q) blk58_r0_token_q <= 1'd0;
    else blk58_r0_token_q <= (blk57_r0_take_1 | (blk58_r0_token_q & (!blk58_r0_live)));
    if (!scope_reset_n_q) blk59_r0_token_q <= 1'd0;
    else blk59_r0_token_q <= ((blk52_r0_take_0 | blk58_r0_live) | (blk59_r0_token_q & (!(blk59_r0_take_0 | blk59_r0_take_1))));
    if (!scope_reset_n_q) blk61_r0_token_q <= 1'd0;
    else blk61_r0_token_q <= ((blk59_r0_take_1 | blk64_r0_take_0) | (blk61_r0_token_q & (!(blk61_r0_take_0 | blk61_r0_take_1))));
    if (!scope_reset_n_q) blk62_r0_token_q <= 1'd0;
    else blk62_r0_token_q <= (blk61_r0_take_1 | (blk62_r0_token_q & (!blk62_r0_c7_commit)));
    if (!scope_reset_n_q) blk63_r0_token_q <= 1'd0;
    else blk63_r0_token_q <= (blk61_r0_take_0 | (blk63_r0_token_q & (!blk63_r0_c5_active)));
    if (!scope_reset_n_q) blk64_r0_token_q <= 1'd0;
    else blk64_r0_token_q <= ((blk62_r0_c7_commit | blk63_r0_c5_active) | (blk64_r0_token_q & (!(blk64_r0_take_0 | blk64_r0_take_1))));
    if (!scope_reset_n_q) blk65_r0_token_q <= 1'd0;
    else blk65_r0_token_q <= (blk64_r0_take_1 | (blk65_r0_token_q & (!blk65_r0_live)));
    if (!scope_reset_n_q) blk66_r0_token_q <= 1'd0;
    else blk66_r0_token_q <= ((blk59_r0_take_0 | blk65_r0_live) | (blk66_r0_token_q & (!(blk66_r0_take_0 | blk66_r0_take_1))));
    if (!scope_reset_n_q) blk67_r0_token_q <= 1'd0;
    else blk67_r0_token_q <= (blk66_r0_take_1 | (blk67_r0_token_q & (!(blk67_r0_take_0 | blk67_r0_take_1))));
    if (!scope_reset_n_q) blk69_r0_token_q <= 1'd0;
    else blk69_r0_token_q <= (((blk66_r0_take_0 | blk91_r0_live) | blk97_r0_live) | (blk69_r0_token_q & (!(blk69_r0_take_0 | blk69_r0_take_1))));
    if (!scope_reset_n_q) blk70_r0_token_q <= 1'd0;
    else blk70_r0_token_q <= (blk67_r0_take_0 | (blk70_r0_token_q & (!(blk70_r0_take_0 | blk70_r0_take_1))));
    if (!scope_reset_n_q) blk71_r0_token_q <= 1'd0;
    else blk71_r0_token_q <= (blk70_r0_take_1 | (blk71_r0_token_q & (!((((blk71_r0_take_0 | blk71_r0_take_1) | blk71_r0_take_2) | blk71_r0_take_3) | blk71_r0_take_4))));
    if (!scope_reset_n_q) blk75_r0_token_q <= 1'd0;
    else blk75_r0_token_q <= (blk71_r0_take_1 | (blk75_r0_token_q & (!((blk75_r0_take_0 | blk75_r0_take_1) | blk75_r0_take_2))));
    if (!scope_reset_n_q) blk77_r0_token_q <= 1'd0;
    else blk77_r0_token_q <= (blk70_r0_take_0 | (blk77_r0_token_q & (!((((blk77_r0_take_0 | blk77_r0_take_1) | blk77_r0_take_2) | blk77_r0_take_3) | blk77_r0_take_4))));
    if (!scope_reset_n_q) blk81_r0_token_q <= 1'd0;
    else blk81_r0_token_q <= (blk77_r0_take_1 | (blk81_r0_token_q & (!((blk81_r0_take_0 | blk81_r0_take_1) | blk81_r0_take_2))));
    if (!scope_reset_n_q) blk86_r0_token_q <= 1'd0;
    else blk86_r0_token_q <= ((((blk71_r0_take_4 | blk75_r0_take_2) | blk77_r0_take_4) | blk81_r0_take_2) | (blk86_r0_token_q & (!blk86_r0_c2_active)));
    if (!scope_reset_n_q) blk91_r0_token_q <= 1'd0;
    else blk91_r0_token_q <= ((blk75_r0_take_1 | blk77_r0_take_2) | (blk91_r0_token_q & (!blk91_r0_live)));
    if (!scope_reset_n_q) blk95_r0_token_q <= 1'd0;
    else blk95_r0_token_q <= (((blk71_r0_take_0 | blk71_r0_take_2) | blk71_r0_take_3) | (blk95_r0_token_q & (!(blk95_r0_take_0 | blk95_r0_take_1))));
    if (!scope_reset_n_q) blk96_r0_token_q <= 1'd0;
    else blk96_r0_token_q <= (blk95_r0_take_1 | (blk96_r0_token_q & (!(blk96_r0_take_0 | blk96_r0_take_1))));
    if (!scope_reset_n_q) blk97_r0_token_q <= 1'd0;
    else blk97_r0_token_q <= (blk96_r0_take_1 | (blk97_r0_token_q & (!blk97_r0_live)));
    if (!scope_reset_n_q) blk98_r0_token_q <= 1'd0;
    else blk98_r0_token_q <= ((blk95_r0_take_0 | blk96_r0_take_0) | (blk98_r0_token_q & (!blk98_r0_c6_active)));
    if (!scope_reset_n_q) blk100_r0_token_q <= 1'd0;
    else blk100_r0_token_q <= ((((((blk69_r0_take_1 | blk75_r0_take_0) | blk77_r0_take_0) | blk77_r0_take_3) | blk81_r0_take_0) | blk81_r0_take_1) | (blk100_r0_token_q & (!(blk100_r0_take_0 | blk100_r0_take_1))));
    if (!scope_reset_n_q) blk101_r0_token_q <= 1'd0;
    else blk101_r0_token_q <= (blk100_r0_take_1 | (blk101_r0_token_q & (!blk101_r0_c0_commit)));
    if (!scope_reset_n_q) blk102_r0_token_q <= 1'd0;
    else blk102_r0_token_q <= (((blk69_r0_take_0 | blk100_r0_take_0) | blk101_r0_c0_commit) | (blk102_r0_token_q & (!(blk102_r0_take_0 | blk102_r0_take_1))));
    if (!scope_reset_n_q) blk103_r0_token_q <= 1'd0;
    else blk103_r0_token_q <= (blk102_r0_take_1 | (blk103_r0_token_q & (!(blk103_r0_take_0 | blk103_r0_take_1))));
    if (!scope_reset_n_q) blk104_r0_token_q <= 1'd0;
    else blk104_r0_token_q <= (blk103_r0_take_1 | (blk104_r0_token_q & (!blk104_r0_c0_commit)));
    if (!scope_reset_n_q) blk105_r0_token_q <= 1'd0;
    else blk105_r0_token_q <= (((blk102_r0_take_0 | blk103_r0_take_0) | blk104_r0_c0_commit) | (blk105_r0_token_q & (!(blk105_r0_take_0 | blk105_r0_take_1))));
    if (!scope_reset_n_q) blk106_r0_token_q <= 1'd0;
    else blk106_r0_token_q <= (blk105_r0_take_1 | (blk106_r0_token_q & (!(blk106_r0_take_0 | blk106_r0_take_1))));
    if (!scope_reset_n_q) blk107_r0_token_q <= 1'd0;
    else blk107_r0_token_q <= (blk106_r0_take_1 | (blk107_r0_token_q & (!blk107_r0_c0_commit)));
    if (!scope_reset_n_q) blk108_r0_token_q <= 1'd0;
    else blk108_r0_token_q <= (((blk105_r0_take_0 | blk106_r0_take_0) | blk107_r0_c0_commit) | (blk108_r0_token_q & (!(blk108_r0_take_0 | blk108_r0_take_1))));
    if (!scope_reset_n_q) blk109_r0_token_q <= 1'd0;
    else blk109_r0_token_q <= (blk108_r0_take_1 | (blk109_r0_token_q & (!(blk109_r0_take_0 | blk109_r0_take_1))));
    if (!scope_reset_n_q) blk110_r0_token_q <= 1'd0;
    else blk110_r0_token_q <= (blk109_r0_take_1 | (blk110_r0_token_q & (!blk110_r0_c0_commit)));
    if (!scope_reset_n_q) blk111_r0_token_q <= 1'd0;
    else blk111_r0_token_q <= (((blk108_r0_take_0 | blk109_r0_take_0) | blk110_r0_c0_commit) | (blk111_r0_token_q & (!(blk111_r0_take_0 | blk111_r0_take_1))));
    if (!scope_reset_n_q) blk112_r0_token_q <= 1'd0;
    else blk112_r0_token_q <= (blk111_r0_take_1 | (blk112_r0_token_q & (!(blk112_r0_take_0 | blk112_r0_take_1))));
    if (!scope_reset_n_q) blk113_r0_token_q <= 1'd0;
    else blk113_r0_token_q <= (blk112_r0_take_1 | (blk113_r0_token_q & (!blk113_r0_c0_commit)));
    if (!scope_reset_n_q) blk114_r0_token_q <= 1'd0;
    else blk114_r0_token_q <= (((blk111_r0_take_0 | blk112_r0_take_0) | blk113_r0_c0_commit) | (blk114_r0_token_q & (!(blk114_r0_take_0 | blk114_r0_take_1))));
    if (!scope_reset_n_q) blk115_r0_token_q <= 1'd0;
    else blk115_r0_token_q <= (blk114_r0_take_1 | (blk115_r0_token_q & (!(blk115_r0_take_0 | blk115_r0_take_1))));
    if (!scope_reset_n_q) blk116_r0_token_q <= 1'd0;
    else blk116_r0_token_q <= (blk115_r0_take_1 | (blk116_r0_token_q & (!blk116_r0_c0_commit)));
    if (!scope_reset_n_q) blk117_r0_token_q <= 1'd0;
    else blk117_r0_token_q <= (((blk114_r0_take_0 | blk115_r0_take_0) | blk116_r0_c0_commit) | (blk117_r0_token_q & (!(blk117_r0_take_0 | blk117_r0_take_1))));
    if (!scope_reset_n_q) blk118_r0_token_q <= 1'd0;
    else blk118_r0_token_q <= (blk117_r0_take_1 | (blk118_r0_token_q & (!(blk118_r0_take_0 | blk118_r0_take_1))));
    if (!scope_reset_n_q) blk119_r0_token_q <= 1'd0;
    else blk119_r0_token_q <= (blk118_r0_take_1 | (blk119_r0_token_q & (!blk119_r0_c0_commit)));
    if (!scope_reset_n_q) blk120_r0_token_q <= 1'd0;
    else blk120_r0_token_q <= (((blk117_r0_take_0 | blk118_r0_take_0) | blk119_r0_c0_commit) | (blk120_r0_token_q & (!(blk120_r0_take_0 | blk120_r0_take_1))));
    if (!scope_reset_n_q) blk121_r0_token_q <= 1'd0;
    else blk121_r0_token_q <= (blk120_r0_take_1 | (blk121_r0_token_q & (!(blk121_r0_take_0 | blk121_r0_take_1))));
    if (!scope_reset_n_q) blk122_r0_token_q <= 1'd0;
    else blk122_r0_token_q <= (blk121_r0_take_1 | (blk122_r0_token_q & (!blk122_r0_c0_commit)));
    if (!scope_reset_n_q) blk123_r0_token_q <= 1'd0;
    else blk123_r0_token_q <= (((blk120_r0_take_0 | blk121_r0_take_0) | blk122_r0_c0_commit) | (blk123_r0_token_q & (!(blk123_r0_take_0 | blk123_r0_take_1))));
    if (!scope_reset_n_q) blk124_r0_token_q <= 1'd0;
    else blk124_r0_token_q <= (blk123_r0_take_1 | (blk124_r0_token_q & (!(blk124_r0_take_0 | blk124_r0_take_1))));
    if (!scope_reset_n_q) blk125_r0_token_q <= 1'd0;
    else blk125_r0_token_q <= (blk124_r0_take_1 | (blk125_r0_token_q & (!blk125_r0_c0_commit)));
    if (!scope_reset_n_q) blk126_r0_token_q <= 1'd0;
    else blk126_r0_token_q <= (((blk123_r0_take_0 | blk124_r0_take_0) | blk125_r0_c0_commit) | (blk126_r0_token_q & (!(blk126_r0_take_0 | blk126_r0_take_1))));
    if (!scope_reset_n_q) blk127_r0_token_q <= 1'd0;
    else blk127_r0_token_q <= (blk126_r0_take_1 | (blk127_r0_token_q & (!(blk127_r0_take_0 | blk127_r0_take_1))));
    if (!scope_reset_n_q) blk128_r0_token_q <= 1'd0;
    else blk128_r0_token_q <= ((((blk127_r0_take_1 | blk130_r0_take_0) | blk143_r0_live) | blk221_r0_c7_commit) | (blk128_r0_token_q & (!blk128_r0_live)));
    if (!scope_reset_n_q) blk129_r0_token_q <= 1'd0;
    else blk129_r0_token_q <= (blk127_r0_take_0 | (blk129_r0_token_q & (!blk129_r0_c0_commit)));
    if (!scope_reset_n_q) blk130_r0_token_q <= 1'd0;
    else blk130_r0_token_q <= (((blk98_r0_c6_active | blk126_r0_take_0) | blk129_r0_c0_commit) | (blk130_r0_token_q & (!(blk130_r0_take_0 | blk130_r0_take_1))));
    if (!scope_reset_n_q) blk131_r0_token_q <= 1'd0;
    else blk131_r0_token_q <= (blk130_r0_take_1 | (blk131_r0_token_q & (!(blk131_r0_take_0 | blk131_r0_take_1))));
    if (!scope_reset_n_q) blk132_r0_token_q <= 1'd0;
    else blk132_r0_token_q <= (blk131_r0_take_1 | (blk132_r0_token_q & (!((blk132_r0_take_0 | blk132_r0_take_1) | blk132_r0_take_2))));
    if (!scope_reset_n_q) blk135_r0_token_q <= 1'd0;
    else blk135_r0_token_q <= (blk132_r0_take_0 | (blk135_r0_token_q & (!(blk135_r0_take_0 | blk135_r0_take_1))));
    if (!scope_reset_n_q) blk137_r0_token_q <= 1'd0;
    else blk137_r0_token_q <= (blk131_r0_take_0 | (blk137_r0_token_q & (!(blk137_r0_take_0 | blk137_r0_take_1))));
    if (!scope_reset_n_q) blk138_r0_token_q <= 1'd0;
    else blk138_r0_token_q <= (blk137_r0_take_1 | (blk138_r0_token_q & (!(blk138_r0_take_0 | blk138_r0_take_1))));
    if (!scope_reset_n_q) blk140_r0_token_q <= 1'd0;
    else blk140_r0_token_q <= (blk137_r0_take_0 | (blk140_r0_token_q & (!(blk140_r0_take_0 | blk140_r0_take_1))));
    if (!scope_reset_n_q) blk141_r0_token_q <= 1'd0;
    else blk141_r0_token_q <= (blk140_r0_take_1 | (blk141_r0_token_q & (!blk141_r0_live)));
    if (!scope_reset_n_q) blk143_r0_token_q <= 1'd0;
    else blk143_r0_token_q <= (blk132_r0_take_1 | (blk143_r0_token_q & (!blk143_r0_live)));
    if (!scope_reset_n_q) blk144_r0_token_q <= 1'd0;
    else blk144_r0_token_q <= (blk135_r0_take_0 | (blk144_r0_token_q & (!blk144_r0_c2_active)));
    if (!scope_reset_n_q) blk148_r0_token_q <= 1'd0;
    else blk148_r0_token_q <= ((blk135_r0_take_1 | blk144_r0_c2_active) | (blk148_r0_token_q & (!blk148_r0_live)));
    if (!scope_reset_n_q) blk149_r0_token_q <= 1'd0;
    else blk149_r0_token_q <= (blk138_r0_take_0 | (blk149_r0_token_q & (!(blk149_r0_take_0 | blk149_r0_take_1))));
    if (!scope_reset_n_q) blk150_r0_token_q <= 1'd0;
    else blk150_r0_token_q <= (blk149_r0_take_1 | (blk150_r0_token_q & (!(blk150_r0_take_0 | blk150_r0_take_1))));
    if (!scope_reset_n_q) blk152_r0_token_q <= 1'd0;
    else blk152_r0_token_q <= (blk155_r0_take_0 | (blk152_r0_token_q & (!blk152_r0_live)));
    if (!scope_reset_n_q) blk153_r0_token_q <= 1'd0;
    else blk153_r0_token_q <= ((blk150_r0_take_0 | blk152_r0_live) | (blk153_r0_token_q & (!(blk153_r0_take_0 | blk153_r0_take_1))));
    if (!scope_reset_n_q) blk155_r0_token_q <= 1'd0;
    else blk155_r0_token_q <= (blk150_r0_take_1 | (blk155_r0_token_q & (!blk155_r0_take_0)));
    if (!scope_reset_n_q) blk155_valid_q <= 3'd0;
    else blk155_valid_q <= blk155_valid_next_use_e1;
    if (!scope_reset_n_q) blk155_phase_q <= 1'd0;
    else blk155_phase_q <= blk155_phase_next_use_e1;
    pipeline_b155_v5300_g1_q <= (blk155_r0_c2_selected ? pipeline_b155_v5300_g0_q : pipeline_b155_v5300_g1_q);
    pipeline_b155_v5300_g2_q <= (blk155_r0_c4_selected ? pipeline_b155_v5300_g1_q : pipeline_b155_v5300_g2_q);
    if (!scope_reset_n_q) blk156_r0_token_q <= 1'd0;
    else blk156_r0_token_q <= (blk153_r0_take_1 | (blk156_r0_token_q & (!blk156_r0_take_0)));
    if (!scope_reset_n_q) blk156_valid_q <= 3'd0;
    else blk156_valid_q <= blk156_valid_next_use_e1;
    if (!scope_reset_n_q) blk156_phase_q <= 1'd0;
    else blk156_phase_q <= blk156_phase_next_use_e1;
    pipeline_b156_v5361_g1_q <= (blk156_r0_c2_selected ? pipeline_b156_v5361_g0_q : pipeline_b156_v5361_g1_q);
    pipeline_b156_v5361_g2_q <= (blk156_r0_c4_selected ? pipeline_b156_v5361_g1_q : pipeline_b156_v5361_g2_q);
    if (!scope_reset_n_q) blk157_r0_token_q <= 1'd0;
    else blk157_r0_token_q <= (blk156_r0_take_0 | (blk157_r0_token_q & (!blk157_r0_live)));
    if (!scope_reset_n_q) blk158_r0_token_q <= 1'd0;
    else blk158_r0_token_q <= ((blk153_r0_take_0 | blk157_r0_live) | (blk158_r0_token_q & (!(blk158_r0_take_0 | blk158_r0_take_1))));
    if (!scope_reset_n_q) blk160_r0_token_q <= 1'd0;
    else blk160_r0_token_q <= ((blk158_r0_take_1 | blk163_r0_take_0) | (blk160_r0_token_q & (!(blk160_r0_take_0 | blk160_r0_take_1))));
    if (!scope_reset_n_q) blk161_r0_token_q <= 1'd0;
    else blk161_r0_token_q <= (blk160_r0_take_1 | (blk161_r0_token_q & (!blk161_r0_c7_commit)));
    if (!scope_reset_n_q) blk162_r0_token_q <= 1'd0;
    else blk162_r0_token_q <= (blk160_r0_take_0 | (blk162_r0_token_q & (!blk162_r0_c5_active)));
    if (!scope_reset_n_q) blk163_r0_token_q <= 1'd0;
    else blk163_r0_token_q <= ((blk161_r0_c7_commit | blk162_r0_c5_active) | (blk163_r0_token_q & (!(blk163_r0_take_0 | blk163_r0_take_1))));
    if (!scope_reset_n_q) blk164_r0_token_q <= 1'd0;
    else blk164_r0_token_q <= (blk163_r0_take_1 | (blk164_r0_token_q & (!blk164_r0_live)));
    if (!scope_reset_n_q) blk165_r0_token_q <= 1'd0;
    else blk165_r0_token_q <= ((blk158_r0_take_0 | blk164_r0_live) | (blk165_r0_token_q & (!(blk165_r0_take_0 | blk165_r0_take_1))));
    if (!scope_reset_n_q) blk167_r0_token_q <= 1'd0;
    else blk167_r0_token_q <= ((blk165_r0_take_1 | blk170_r0_take_0) | (blk167_r0_token_q & (!(blk167_r0_take_0 | blk167_r0_take_1))));
    if (!scope_reset_n_q) blk168_r0_token_q <= 1'd0;
    else blk168_r0_token_q <= (blk167_r0_take_1 | (blk168_r0_token_q & (!blk168_r0_c7_commit)));
    if (!scope_reset_n_q) blk169_r0_token_q <= 1'd0;
    else blk169_r0_token_q <= (blk167_r0_take_0 | (blk169_r0_token_q & (!blk169_r0_c5_active)));
    if (!scope_reset_n_q) blk170_r0_token_q <= 1'd0;
    else blk170_r0_token_q <= ((blk168_r0_c7_commit | blk169_r0_c5_active) | (blk170_r0_token_q & (!(blk170_r0_take_0 | blk170_r0_take_1))));
    if (!scope_reset_n_q) blk171_r0_token_q <= 1'd0;
    else blk171_r0_token_q <= (blk170_r0_take_1 | (blk171_r0_token_q & (!blk171_r0_live)));
    if (!scope_reset_n_q) blk172_r0_token_q <= 1'd0;
    else blk172_r0_token_q <= ((blk165_r0_take_0 | blk171_r0_live) | (blk172_r0_token_q & (!(blk172_r0_take_0 | blk172_r0_take_1))));
    if (!scope_reset_n_q) blk174_r0_token_q <= 1'd0;
    else blk174_r0_token_q <= ((blk172_r0_take_1 | blk177_r0_take_0) | (blk174_r0_token_q & (!(blk174_r0_take_0 | blk174_r0_take_1))));
    if (!scope_reset_n_q) blk175_r0_token_q <= 1'd0;
    else blk175_r0_token_q <= (blk174_r0_take_1 | (blk175_r0_token_q & (!blk175_r0_c7_commit)));
    if (!scope_reset_n_q) blk176_r0_token_q <= 1'd0;
    else blk176_r0_token_q <= (blk174_r0_take_0 | (blk176_r0_token_q & (!blk176_r0_c5_active)));
    if (!scope_reset_n_q) blk177_r0_token_q <= 1'd0;
    else blk177_r0_token_q <= ((blk175_r0_c7_commit | blk176_r0_c5_active) | (blk177_r0_token_q & (!(blk177_r0_take_0 | blk177_r0_take_1))));
    if (!scope_reset_n_q) blk178_r0_token_q <= 1'd0;
    else blk178_r0_token_q <= (blk177_r0_take_1 | (blk178_r0_token_q & (!blk178_r0_live)));
    if (!scope_reset_n_q) blk179_r0_token_q <= 1'd0;
    else blk179_r0_token_q <= ((blk172_r0_take_0 | blk178_r0_live) | (blk179_r0_token_q & (!(blk179_r0_take_0 | blk179_r0_take_1))));
    if (!scope_reset_n_q) blk181_r0_token_q <= 1'd0;
    else blk181_r0_token_q <= ((blk179_r0_take_1 | blk184_r0_take_0) | (blk181_r0_token_q & (!(blk181_r0_take_0 | blk181_r0_take_1))));
    if (!scope_reset_n_q) blk182_r0_token_q <= 1'd0;
    else blk182_r0_token_q <= (blk181_r0_take_1 | (blk182_r0_token_q & (!blk182_r0_c7_commit)));
    if (!scope_reset_n_q) blk183_r0_token_q <= 1'd0;
    else blk183_r0_token_q <= (blk181_r0_take_0 | (blk183_r0_token_q & (!blk183_r0_c5_active)));
    if (!scope_reset_n_q) blk184_r0_token_q <= 1'd0;
    else blk184_r0_token_q <= ((blk182_r0_c7_commit | blk183_r0_c5_active) | (blk184_r0_token_q & (!(blk184_r0_take_0 | blk184_r0_take_1))));
    if (!scope_reset_n_q) blk185_r0_token_q <= 1'd0;
    else blk185_r0_token_q <= (blk184_r0_take_1 | (blk185_r0_token_q & (!blk185_r0_live)));
    if (!scope_reset_n_q) blk186_r0_token_q <= 1'd0;
    else blk186_r0_token_q <= ((blk179_r0_take_0 | blk185_r0_live) | (blk186_r0_token_q & (!(blk186_r0_take_0 | blk186_r0_take_1))));
    if (!scope_reset_n_q) blk188_r0_token_q <= 1'd0;
    else blk188_r0_token_q <= ((blk186_r0_take_1 | blk191_r0_take_0) | (blk188_r0_token_q & (!(blk188_r0_take_0 | blk188_r0_take_1))));
    if (!scope_reset_n_q) blk189_r0_token_q <= 1'd0;
    else blk189_r0_token_q <= (blk188_r0_take_1 | (blk189_r0_token_q & (!blk189_r0_c7_commit)));
    if (!scope_reset_n_q) blk190_r0_token_q <= 1'd0;
    else blk190_r0_token_q <= (blk188_r0_take_0 | (blk190_r0_token_q & (!blk190_r0_c5_active)));
    if (!scope_reset_n_q) blk191_r0_token_q <= 1'd0;
    else blk191_r0_token_q <= ((blk189_r0_c7_commit | blk190_r0_c5_active) | (blk191_r0_token_q & (!(blk191_r0_take_0 | blk191_r0_take_1))));
    if (!scope_reset_n_q) blk192_r0_token_q <= 1'd0;
    else blk192_r0_token_q <= (blk191_r0_take_1 | (blk192_r0_token_q & (!blk192_r0_live)));
    if (!scope_reset_n_q) blk193_r0_token_q <= 1'd0;
    else blk193_r0_token_q <= ((blk186_r0_take_0 | blk192_r0_live) | (blk193_r0_token_q & (!(blk193_r0_take_0 | blk193_r0_take_1))));
    if (!scope_reset_n_q) blk195_r0_token_q <= 1'd0;
    else blk195_r0_token_q <= ((blk193_r0_take_1 | blk198_r0_take_0) | (blk195_r0_token_q & (!(blk195_r0_take_0 | blk195_r0_take_1))));
    if (!scope_reset_n_q) blk196_r0_token_q <= 1'd0;
    else blk196_r0_token_q <= (blk195_r0_take_1 | (blk196_r0_token_q & (!blk196_r0_c7_commit)));
    if (!scope_reset_n_q) blk197_r0_token_q <= 1'd0;
    else blk197_r0_token_q <= (blk195_r0_take_0 | (blk197_r0_token_q & (!blk197_r0_c5_active)));
    if (!scope_reset_n_q) blk198_r0_token_q <= 1'd0;
    else blk198_r0_token_q <= ((blk196_r0_c7_commit | blk197_r0_c5_active) | (blk198_r0_token_q & (!(blk198_r0_take_0 | blk198_r0_take_1))));
    if (!scope_reset_n_q) blk199_r0_token_q <= 1'd0;
    else blk199_r0_token_q <= (blk198_r0_take_1 | (blk199_r0_token_q & (!blk199_r0_live)));
    if (!scope_reset_n_q) blk200_r0_token_q <= 1'd0;
    else blk200_r0_token_q <= ((blk193_r0_take_0 | blk199_r0_live) | (blk200_r0_token_q & (!(blk200_r0_take_0 | blk200_r0_take_1))));
    if (!scope_reset_n_q) blk202_r0_token_q <= 1'd0;
    else blk202_r0_token_q <= ((blk200_r0_take_1 | blk205_r0_take_0) | (blk202_r0_token_q & (!(blk202_r0_take_0 | blk202_r0_take_1))));
    if (!scope_reset_n_q) blk203_r0_token_q <= 1'd0;
    else blk203_r0_token_q <= (blk202_r0_take_1 | (blk203_r0_token_q & (!blk203_r0_c7_commit)));
    if (!scope_reset_n_q) blk204_r0_token_q <= 1'd0;
    else blk204_r0_token_q <= (blk202_r0_take_0 | (blk204_r0_token_q & (!blk204_r0_c5_active)));
    if (!scope_reset_n_q) blk205_r0_token_q <= 1'd0;
    else blk205_r0_token_q <= ((blk203_r0_c7_commit | blk204_r0_c5_active) | (blk205_r0_token_q & (!(blk205_r0_take_0 | blk205_r0_take_1))));
    if (!scope_reset_n_q) blk206_r0_token_q <= 1'd0;
    else blk206_r0_token_q <= (blk205_r0_take_1 | (blk206_r0_token_q & (!blk206_r0_live)));
    if (!scope_reset_n_q) blk207_r0_token_q <= 1'd0;
    else blk207_r0_token_q <= ((blk200_r0_take_0 | blk206_r0_live) | (blk207_r0_token_q & (!(blk207_r0_take_0 | blk207_r0_take_1))));
    if (!scope_reset_n_q) blk209_r0_token_q <= 1'd0;
    else blk209_r0_token_q <= ((blk207_r0_take_1 | blk212_r0_take_0) | (blk209_r0_token_q & (!(blk209_r0_take_0 | blk209_r0_take_1))));
    if (!scope_reset_n_q) blk210_r0_token_q <= 1'd0;
    else blk210_r0_token_q <= (blk209_r0_take_1 | (blk210_r0_token_q & (!blk210_r0_c7_commit)));
    if (!scope_reset_n_q) blk211_r0_token_q <= 1'd0;
    else blk211_r0_token_q <= (blk209_r0_take_0 | (blk211_r0_token_q & (!blk211_r0_c5_active)));
    if (!scope_reset_n_q) blk212_r0_token_q <= 1'd0;
    else blk212_r0_token_q <= ((blk210_r0_c7_commit | blk211_r0_c5_active) | (blk212_r0_token_q & (!(blk212_r0_take_0 | blk212_r0_take_1))));
    if (!scope_reset_n_q) blk213_r0_token_q <= 1'd0;
    else blk213_r0_token_q <= (blk212_r0_take_1 | (blk213_r0_token_q & (!blk213_r0_live)));
    if (!scope_reset_n_q) blk214_r0_token_q <= 1'd0;
    else blk214_r0_token_q <= ((blk207_r0_take_0 | blk213_r0_live) | (blk214_r0_token_q & (!blk214_r0_live)));
    if (!scope_reset_n_q) blk215_r0_first_q <= 1'd1;
    else blk215_r0_first_q <= ((blk215_r0_first_q | blk214_r0_live) & (!blk219_r0_take_0));
    if (!scope_reset_n_q) blk215_r0_token_q <= 1'd0;
    else blk215_r0_token_q <= ((blk214_r0_live | blk219_r0_take_0) | (blk215_r0_token_q & (!(blk215_r0_take_0 | blk215_r0_take_1))));
    if (!scope_reset_n_q) blk216_r0_token_q <= 1'd0;
    else blk216_r0_token_q <= (blk215_r0_take_1 | (blk216_r0_token_q & (!blk216_r0_c2_active)));
    if (!scope_reset_n_q) blk217_r0_token_q <= 1'd0;
    else blk217_r0_token_q <= ((blk215_r0_take_0 | blk216_r0_c2_active) | (blk217_r0_token_q & (!blk217_r0_live)));
    if (!scope_reset_n_q) blk218_r0_first_q <= 1'd1;
    else blk218_r0_first_q <= ((blk218_r0_first_q | blk217_r0_live) & (!blk218_r0_take_0));
    if (!scope_reset_n_q) blk218_r0_token_q <= 1'd0;
    else blk218_r0_token_q <= ((blk217_r0_live | blk218_r0_take_0) | (blk218_r0_token_q & (!(blk218_r0_take_0 | blk218_r0_take_1))));
    if (!scope_reset_n_q) blk218_tok_r0 <= 8'd1;
    else blk218_tok_r0 <= (blk218_r0_reset ? 8'd1 : ((blk218_r0_live & blk218_r0_step) ? ((blk218_tok_r0 << 1) | (blk218_r0_c7_active & blk218_c7_branch_use_e7)) : blk218_tok_r0));
    if (!scope_reset_n_q) blk219_r0_token_q <= 1'd0;
    else blk219_r0_token_q <= (blk218_r0_take_1 | (blk219_r0_token_q & (!(blk219_r0_take_0 | blk219_r0_take_1))));
    if (!scope_reset_n_q) blk220_r0_token_q <= 1'd0;
    else blk220_r0_token_q <= (blk219_r0_take_1 | (blk220_r0_token_q & (!blk220_r0_live)));
    if (!scope_reset_n_q) blk221_r0_token_q <= 1'd0;
    else blk221_r0_token_q <= (((((((blk132_r0_take_2 | blk138_r0_take_1) | blk140_r0_take_0) | blk141_r0_live) | blk148_r0_live) | blk149_r0_take_0) | blk220_r0_live) | (blk221_r0_token_q & (!blk221_r0_c7_commit)));
    if (!scope_reset_n_q) input_home_p0_count <= 2'd0;
    else input_home_p0_count <= ((input_home_p0_count - {{1{1'b0}}, input_home_p0_pop}) + {{1{1'b0}}, endpoint0_handshake});
    input_home_p0_f0_r0 <= ((endpoint0_handshake & (!(|input_home_p0_remaining))) ? stream_pin_endpoint0_ingress0 : (input_home_p0_pop ? input_home_p0_f0_r1 : input_home_p0_f0_r0));
    input_home_p0_f0_r1 <= ((endpoint0_handshake & ($unsigned(input_home_p0_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint0_ingress0 : input_home_p0_f0_r1);
    if (!scope_reset_n_q) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ($unsigned(input_home_p0_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) stream_capture_b122_c0_p7_full_r0 <= 1'd0;
    else stream_capture_b122_c0_p7_full_r0 <= (((stream_capture_b122_c0_p7_full_r0 | stream_capture_b122_c0_p7_take_r0) & (!blk122_r0_c0_commit)) | (stream_capture_b122_c0_p7_full_r0 & stream_capture_b122_c0_p7_take_r0));
    if (!scope_reset_n_q) stream_capture_b122_c0_p7_acquired_q <= 1'd0;
    else stream_capture_b122_c0_p7_acquired_q <= ((stream_capture_b122_c0_p7_acquired_q | stream_capture_b122_c0_p7_take_r0) & (!blk121_r0_take_1));
    if (!scope_reset_n_q) input_capture_p7_owner_q <= 1'd0;
    else input_capture_p7_owner_q <= input_capture_p7_next_owner;
    if (!scope_reset_n_q) endpoint7_ready_q <= 1'd0;
    else endpoint7_ready_q <= ((endpoint7_ready & (!endpoint7_handshake)) | (((!((stream_capture_b122_c0_p7_acquired_q | stream_capture_b122_c0_p7_take_r0) & (!blk121_r0_take_1))) & (blk122_r0_live | blk121_r0_take_1)) & (!(((stream_capture_b122_c0_p7_full_r0 | stream_capture_b122_c0_p7_take_r0) & (!blk122_r0_c0_commit)) | (stream_capture_b122_c0_p7_full_r0 & stream_capture_b122_c0_p7_take_r0)))));
    if (!scope_reset_n_q) stream_capture_b129_c0_p8_full_r0 <= 1'd0;
    else stream_capture_b129_c0_p8_full_r0 <= (((stream_capture_b129_c0_p8_full_r0 | stream_capture_b129_c0_p8_take_r0) & (!blk129_r0_c0_commit)) | (stream_capture_b129_c0_p8_full_r0 & stream_capture_b129_c0_p8_take_r0));
    if (!scope_reset_n_q) stream_capture_b129_c0_p8_acquired_q <= 1'd0;
    else stream_capture_b129_c0_p8_acquired_q <= ((stream_capture_b129_c0_p8_acquired_q | stream_capture_b129_c0_p8_take_r0) & (!blk127_r0_take_0));
    if (!scope_reset_n_q) input_capture_p8_owner_q <= 1'd0;
    else input_capture_p8_owner_q <= input_capture_p8_next_owner;
    if (!scope_reset_n_q) endpoint8_ready_q <= 1'd0;
    else endpoint8_ready_q <= ((endpoint8_ready & (!endpoint8_handshake)) | (((!((stream_capture_b129_c0_p8_acquired_q | stream_capture_b129_c0_p8_take_r0) & (!blk127_r0_take_0))) & (blk129_r0_live | blk127_r0_take_0)) & (!(((stream_capture_b129_c0_p8_full_r0 | stream_capture_b129_c0_p8_take_r0) & (!blk129_r0_c0_commit)) | (stream_capture_b129_c0_p8_full_r0 & stream_capture_b129_c0_p8_take_r0)))));
    if (!scope_reset_n_q) input_home_p9_count <= 2'd0;
    else input_home_p9_count <= ((input_home_p9_count - {{1{1'b0}}, input_home_p9_pop}) + {{1{1'b0}}, endpoint9_handshake});
    input_home_p9_f0_r0 <= ((endpoint9_handshake & (!(|input_home_p9_remaining))) ? stream_pin_endpoint9_ingress0 : (input_home_p9_pop ? input_home_p9_f0_r1 : input_home_p9_f0_r0));
    input_home_p9_f0_r1 <= ((endpoint9_handshake & ($unsigned(input_home_p9_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint9_ingress0 : input_home_p9_f0_r1);
    input_home_p9_f1_r0 <= ((endpoint9_handshake & (!(|input_home_p9_remaining))) ? stream_pin_endpoint9_ingress1 : (input_home_p9_pop ? input_home_p9_f1_r1 : input_home_p9_f1_r0));
    input_home_p9_f1_r1 <= ((endpoint9_handshake & ($unsigned(input_home_p9_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint9_ingress1 : input_home_p9_f1_r1);
    input_home_p9_f2_r0 <= ((endpoint9_handshake & (!(|input_home_p9_remaining))) ? stream_pin_endpoint9_ingress2 : (input_home_p9_pop ? input_home_p9_f2_r1 : input_home_p9_f2_r0));
    input_home_p9_f2_r1 <= ((endpoint9_handshake & ($unsigned(input_home_p9_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint9_ingress2 : input_home_p9_f2_r1);
    input_home_p9_f3_r0 <= ((endpoint9_handshake & (!(|input_home_p9_remaining))) ? stream_pin_endpoint9_ingress3 : (input_home_p9_pop ? input_home_p9_f3_r1 : input_home_p9_f3_r0));
    input_home_p9_f3_r1 <= ((endpoint9_handshake & ($unsigned(input_home_p9_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint9_ingress3 : input_home_p9_f3_r1);
    input_home_p9_f4_r0 <= ((endpoint9_handshake & (!(|input_home_p9_remaining))) ? stream_pin_endpoint9_ingress4 : (input_home_p9_pop ? input_home_p9_f4_r1 : input_home_p9_f4_r0));
    input_home_p9_f4_r1 <= ((endpoint9_handshake & ($unsigned(input_home_p9_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint9_ingress4 : input_home_p9_f4_r1);
    input_home_p9_f5_r0 <= ((endpoint9_handshake & (!(|input_home_p9_remaining))) ? stream_pin_endpoint9_ingress5 : (input_home_p9_pop ? input_home_p9_f5_r1 : input_home_p9_f5_r0));
    input_home_p9_f5_r1 <= ((endpoint9_handshake & ($unsigned(input_home_p9_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint9_ingress5 : input_home_p9_f5_r1);
    input_home_p9_f6_r0 <= ((endpoint9_handshake & (!(|input_home_p9_remaining))) ? stream_pin_endpoint9_ingress6 : (input_home_p9_pop ? input_home_p9_f6_r1 : input_home_p9_f6_r0));
    input_home_p9_f6_r1 <= ((endpoint9_handshake & ($unsigned(input_home_p9_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint9_ingress6 : input_home_p9_f6_r1);
    input_home_p9_f7_r0 <= ((endpoint9_handshake & (!(|input_home_p9_remaining))) ? stream_pin_endpoint9_ingress7 : (input_home_p9_pop ? input_home_p9_f7_r1 : input_home_p9_f7_r0));
    input_home_p9_f7_r1 <= ((endpoint9_handshake & ($unsigned(input_home_p9_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint9_ingress7 : input_home_p9_f7_r1);
    if (!scope_reset_n_q) endpoint9_ready_q <= 1'd0;
    else endpoint9_ready_q <= ($unsigned(input_home_p9_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) input_home_p10_count <= 2'd0;
    else input_home_p10_count <= ((input_home_p10_count - {{1{1'b0}}, input_home_p10_pop}) + {{1{1'b0}}, endpoint10_handshake});
    input_home_p10_f0_r0 <= ((endpoint10_handshake & (!(|input_home_p10_remaining))) ? stream_pin_endpoint10_ingress0 : (input_home_p10_pop ? input_home_p10_f0_r1 : input_home_p10_f0_r0));
    input_home_p10_f0_r1 <= ((endpoint10_handshake & ($unsigned(input_home_p10_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint10_ingress0 : input_home_p10_f0_r1);
    input_home_p10_f1_r0 <= ((endpoint10_handshake & (!(|input_home_p10_remaining))) ? stream_pin_endpoint10_ingress1 : (input_home_p10_pop ? input_home_p10_f1_r1 : input_home_p10_f1_r0));
    input_home_p10_f1_r1 <= ((endpoint10_handshake & ($unsigned(input_home_p10_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint10_ingress1 : input_home_p10_f1_r1);
    input_home_p10_f2_r0 <= ((endpoint10_handshake & (!(|input_home_p10_remaining))) ? stream_pin_endpoint10_ingress2 : (input_home_p10_pop ? input_home_p10_f2_r1 : input_home_p10_f2_r0));
    input_home_p10_f2_r1 <= ((endpoint10_handshake & ($unsigned(input_home_p10_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint10_ingress2 : input_home_p10_f2_r1);
    input_home_p10_f3_r0 <= ((endpoint10_handshake & (!(|input_home_p10_remaining))) ? stream_pin_endpoint10_ingress3 : (input_home_p10_pop ? input_home_p10_f3_r1 : input_home_p10_f3_r0));
    input_home_p10_f3_r1 <= ((endpoint10_handshake & ($unsigned(input_home_p10_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint10_ingress3 : input_home_p10_f3_r1);
    input_home_p10_f4_r0 <= ((endpoint10_handshake & (!(|input_home_p10_remaining))) ? stream_pin_endpoint10_ingress4 : (input_home_p10_pop ? input_home_p10_f4_r1 : input_home_p10_f4_r0));
    input_home_p10_f4_r1 <= ((endpoint10_handshake & ($unsigned(input_home_p10_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint10_ingress4 : input_home_p10_f4_r1);
    input_home_p10_f5_r0 <= ((endpoint10_handshake & (!(|input_home_p10_remaining))) ? stream_pin_endpoint10_ingress5 : (input_home_p10_pop ? input_home_p10_f5_r1 : input_home_p10_f5_r0));
    input_home_p10_f5_r1 <= ((endpoint10_handshake & ($unsigned(input_home_p10_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint10_ingress5 : input_home_p10_f5_r1);
    input_home_p10_f6_r0 <= ((endpoint10_handshake & (!(|input_home_p10_remaining))) ? stream_pin_endpoint10_ingress6 : (input_home_p10_pop ? input_home_p10_f6_r1 : input_home_p10_f6_r0));
    input_home_p10_f6_r1 <= ((endpoint10_handshake & ($unsigned(input_home_p10_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint10_ingress6 : input_home_p10_f6_r1);
    input_home_p10_f7_r0 <= ((endpoint10_handshake & (!(|input_home_p10_remaining))) ? stream_pin_endpoint10_ingress7 : (input_home_p10_pop ? input_home_p10_f7_r1 : input_home_p10_f7_r0));
    input_home_p10_f7_r1 <= ((endpoint10_handshake & ($unsigned(input_home_p10_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint10_ingress7 : input_home_p10_f7_r1);
    if (!scope_reset_n_q) endpoint10_ready_q <= 1'd0;
    else endpoint10_ready_q <= ($unsigned(input_home_p10_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) input_home_p11_count <= 2'd0;
    else input_home_p11_count <= ((input_home_p11_count - {{1{1'b0}}, input_home_p11_pop}) + {{1{1'b0}}, endpoint11_handshake});
    input_home_p11_f0_r0 <= ((endpoint11_handshake & (!(|input_home_p11_remaining))) ? stream_pin_endpoint11_ingress0 : (input_home_p11_pop ? input_home_p11_f0_r1 : input_home_p11_f0_r0));
    input_home_p11_f0_r1 <= ((endpoint11_handshake & ($unsigned(input_home_p11_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint11_ingress0 : input_home_p11_f0_r1);
    input_home_p11_f1_r0 <= ((endpoint11_handshake & (!(|input_home_p11_remaining))) ? stream_pin_endpoint11_ingress1 : (input_home_p11_pop ? input_home_p11_f1_r1 : input_home_p11_f1_r0));
    input_home_p11_f1_r1 <= ((endpoint11_handshake & ($unsigned(input_home_p11_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint11_ingress1 : input_home_p11_f1_r1);
    input_home_p11_f2_r0 <= ((endpoint11_handshake & (!(|input_home_p11_remaining))) ? stream_pin_endpoint11_ingress2 : (input_home_p11_pop ? input_home_p11_f2_r1 : input_home_p11_f2_r0));
    input_home_p11_f2_r1 <= ((endpoint11_handshake & ($unsigned(input_home_p11_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint11_ingress2 : input_home_p11_f2_r1);
    input_home_p11_f3_r0 <= ((endpoint11_handshake & (!(|input_home_p11_remaining))) ? stream_pin_endpoint11_ingress3 : (input_home_p11_pop ? input_home_p11_f3_r1 : input_home_p11_f3_r0));
    input_home_p11_f3_r1 <= ((endpoint11_handshake & ($unsigned(input_home_p11_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint11_ingress3 : input_home_p11_f3_r1);
    input_home_p11_f4_r0 <= ((endpoint11_handshake & (!(|input_home_p11_remaining))) ? stream_pin_endpoint11_ingress4 : (input_home_p11_pop ? input_home_p11_f4_r1 : input_home_p11_f4_r0));
    input_home_p11_f4_r1 <= ((endpoint11_handshake & ($unsigned(input_home_p11_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint11_ingress4 : input_home_p11_f4_r1);
    input_home_p11_f5_r0 <= ((endpoint11_handshake & (!(|input_home_p11_remaining))) ? stream_pin_endpoint11_ingress5 : (input_home_p11_pop ? input_home_p11_f5_r1 : input_home_p11_f5_r0));
    input_home_p11_f5_r1 <= ((endpoint11_handshake & ($unsigned(input_home_p11_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint11_ingress5 : input_home_p11_f5_r1);
    input_home_p11_f6_r0 <= ((endpoint11_handshake & (!(|input_home_p11_remaining))) ? stream_pin_endpoint11_ingress6 : (input_home_p11_pop ? input_home_p11_f6_r1 : input_home_p11_f6_r0));
    input_home_p11_f6_r1 <= ((endpoint11_handshake & ($unsigned(input_home_p11_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint11_ingress6 : input_home_p11_f6_r1);
    input_home_p11_f7_r0 <= ((endpoint11_handshake & (!(|input_home_p11_remaining))) ? stream_pin_endpoint11_ingress7 : (input_home_p11_pop ? input_home_p11_f7_r1 : input_home_p11_f7_r0));
    input_home_p11_f7_r1 <= ((endpoint11_handshake & ($unsigned(input_home_p11_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint11_ingress7 : input_home_p11_f7_r1);
    if (!scope_reset_n_q) endpoint11_ready_q <= 1'd0;
    else endpoint11_ready_q <= ($unsigned(input_home_p11_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) input_home_p12_count <= 2'd0;
    else input_home_p12_count <= ((input_home_p12_count - {{1{1'b0}}, input_home_p12_pop}) + {{1{1'b0}}, endpoint12_handshake});
    input_home_p12_f0_r0 <= ((endpoint12_handshake & (!(|input_home_p12_remaining))) ? stream_pin_endpoint12_ingress0 : (input_home_p12_pop ? input_home_p12_f0_r1 : input_home_p12_f0_r0));
    input_home_p12_f0_r1 <= ((endpoint12_handshake & ($unsigned(input_home_p12_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint12_ingress0 : input_home_p12_f0_r1);
    input_home_p12_f1_r0 <= ((endpoint12_handshake & (!(|input_home_p12_remaining))) ? stream_pin_endpoint12_ingress1 : (input_home_p12_pop ? input_home_p12_f1_r1 : input_home_p12_f1_r0));
    input_home_p12_f1_r1 <= ((endpoint12_handshake & ($unsigned(input_home_p12_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint12_ingress1 : input_home_p12_f1_r1);
    input_home_p12_f2_r0 <= ((endpoint12_handshake & (!(|input_home_p12_remaining))) ? stream_pin_endpoint12_ingress2 : (input_home_p12_pop ? input_home_p12_f2_r1 : input_home_p12_f2_r0));
    input_home_p12_f2_r1 <= ((endpoint12_handshake & ($unsigned(input_home_p12_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint12_ingress2 : input_home_p12_f2_r1);
    input_home_p12_f3_r0 <= ((endpoint12_handshake & (!(|input_home_p12_remaining))) ? stream_pin_endpoint12_ingress3 : (input_home_p12_pop ? input_home_p12_f3_r1 : input_home_p12_f3_r0));
    input_home_p12_f3_r1 <= ((endpoint12_handshake & ($unsigned(input_home_p12_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint12_ingress3 : input_home_p12_f3_r1);
    input_home_p12_f4_r0 <= ((endpoint12_handshake & (!(|input_home_p12_remaining))) ? stream_pin_endpoint12_ingress4 : (input_home_p12_pop ? input_home_p12_f4_r1 : input_home_p12_f4_r0));
    input_home_p12_f4_r1 <= ((endpoint12_handshake & ($unsigned(input_home_p12_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint12_ingress4 : input_home_p12_f4_r1);
    input_home_p12_f5_r0 <= ((endpoint12_handshake & (!(|input_home_p12_remaining))) ? stream_pin_endpoint12_ingress5 : (input_home_p12_pop ? input_home_p12_f5_r1 : input_home_p12_f5_r0));
    input_home_p12_f5_r1 <= ((endpoint12_handshake & ($unsigned(input_home_p12_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint12_ingress5 : input_home_p12_f5_r1);
    input_home_p12_f6_r0 <= ((endpoint12_handshake & (!(|input_home_p12_remaining))) ? stream_pin_endpoint12_ingress6 : (input_home_p12_pop ? input_home_p12_f6_r1 : input_home_p12_f6_r0));
    input_home_p12_f6_r1 <= ((endpoint12_handshake & ($unsigned(input_home_p12_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint12_ingress6 : input_home_p12_f6_r1);
    input_home_p12_f7_r0 <= ((endpoint12_handshake & (!(|input_home_p12_remaining))) ? stream_pin_endpoint12_ingress7 : (input_home_p12_pop ? input_home_p12_f7_r1 : input_home_p12_f7_r0));
    input_home_p12_f7_r1 <= ((endpoint12_handshake & ($unsigned(input_home_p12_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint12_ingress7 : input_home_p12_f7_r1);
    if (!scope_reset_n_q) endpoint12_ready_q <= 1'd0;
    else endpoint12_ready_q <= ($unsigned(input_home_p12_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) stream_capture_b104_c0_p13_full_r0 <= 1'd0;
    else stream_capture_b104_c0_p13_full_r0 <= (((stream_capture_b104_c0_p13_full_r0 | stream_capture_b104_c0_p13_take_r0) & (!blk104_r0_c0_commit)) | (stream_capture_b104_c0_p13_full_r0 & stream_capture_b104_c0_p13_take_r0));
    if (!scope_reset_n_q) stream_capture_b104_c0_p13_acquired_q <= 1'd0;
    else stream_capture_b104_c0_p13_acquired_q <= ((stream_capture_b104_c0_p13_acquired_q | stream_capture_b104_c0_p13_take_r0) & (!blk103_r0_take_1));
    if (!scope_reset_n_q) input_capture_p13_owner_q <= 1'd0;
    else input_capture_p13_owner_q <= input_capture_p13_next_owner;
    if (!scope_reset_n_q) endpoint13_ready_q <= 1'd0;
    else endpoint13_ready_q <= ((endpoint13_ready & (!endpoint13_handshake)) | (((!((stream_capture_b104_c0_p13_acquired_q | stream_capture_b104_c0_p13_take_r0) & (!blk103_r0_take_1))) & (blk104_r0_live | blk103_r0_take_1)) & (!(((stream_capture_b104_c0_p13_full_r0 | stream_capture_b104_c0_p13_take_r0) & (!blk104_r0_c0_commit)) | (stream_capture_b104_c0_p13_full_r0 & stream_capture_b104_c0_p13_take_r0)))));
    if (!scope_reset_n_q) stream_capture_b110_c0_p14_full_r0 <= 1'd0;
    else stream_capture_b110_c0_p14_full_r0 <= (((stream_capture_b110_c0_p14_full_r0 | stream_capture_b110_c0_p14_take_r0) & (!blk110_r0_c0_commit)) | (stream_capture_b110_c0_p14_full_r0 & stream_capture_b110_c0_p14_take_r0));
    if (!scope_reset_n_q) stream_capture_b110_c0_p14_acquired_q <= 1'd0;
    else stream_capture_b110_c0_p14_acquired_q <= ((stream_capture_b110_c0_p14_acquired_q | stream_capture_b110_c0_p14_take_r0) & (!blk109_r0_take_1));
    if (!scope_reset_n_q) input_capture_p14_owner_q <= 1'd0;
    else input_capture_p14_owner_q <= input_capture_p14_next_owner;
    if (!scope_reset_n_q) endpoint14_ready_q <= 1'd0;
    else endpoint14_ready_q <= ((endpoint14_ready & (!endpoint14_handshake)) | (((!((stream_capture_b110_c0_p14_acquired_q | stream_capture_b110_c0_p14_take_r0) & (!blk109_r0_take_1))) & (blk110_r0_live | blk109_r0_take_1)) & (!(((stream_capture_b110_c0_p14_full_r0 | stream_capture_b110_c0_p14_take_r0) & (!blk110_r0_c0_commit)) | (stream_capture_b110_c0_p14_full_r0 & stream_capture_b110_c0_p14_take_r0)))));
    if (!scope_reset_n_q) stream_capture_b116_c0_p15_full_r0 <= 1'd0;
    else stream_capture_b116_c0_p15_full_r0 <= (((stream_capture_b116_c0_p15_full_r0 | stream_capture_b116_c0_p15_take_r0) & (!blk116_r0_c0_commit)) | (stream_capture_b116_c0_p15_full_r0 & stream_capture_b116_c0_p15_take_r0));
    if (!scope_reset_n_q) stream_capture_b116_c0_p15_acquired_q <= 1'd0;
    else stream_capture_b116_c0_p15_acquired_q <= ((stream_capture_b116_c0_p15_acquired_q | stream_capture_b116_c0_p15_take_r0) & (!blk115_r0_take_1));
    if (!scope_reset_n_q) input_capture_p15_owner_q <= 1'd0;
    else input_capture_p15_owner_q <= input_capture_p15_next_owner;
    if (!scope_reset_n_q) endpoint15_ready_q <= 1'd0;
    else endpoint15_ready_q <= ((endpoint15_ready & (!endpoint15_handshake)) | (((!((stream_capture_b116_c0_p15_acquired_q | stream_capture_b116_c0_p15_take_r0) & (!blk115_r0_take_1))) & (blk116_r0_live | blk115_r0_take_1)) & (!(((stream_capture_b116_c0_p15_full_r0 | stream_capture_b116_c0_p15_take_r0) & (!blk116_r0_c0_commit)) | (stream_capture_b116_c0_p15_full_r0 & stream_capture_b116_c0_p15_take_r0)))));
    if (!scope_reset_n_q) input_home_p16_count <= 2'd0;
    else input_home_p16_count <= ((input_home_p16_count - {{1{1'b0}}, input_home_p16_pop}) + {{1{1'b0}}, endpoint16_handshake});
    input_home_p16_f0_r0 <= ((endpoint16_handshake & (!(|input_home_p16_remaining))) ? stream_pin_endpoint16_ingress0 : (input_home_p16_pop ? input_home_p16_f0_r1 : input_home_p16_f0_r0));
    input_home_p16_f0_r1 <= ((endpoint16_handshake & ($unsigned(input_home_p16_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint16_ingress0 : input_home_p16_f0_r1);
    if (!scope_reset_n_q) endpoint16_ready_q <= 1'd0;
    else endpoint16_ready_q <= ($unsigned(input_home_p16_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) input_home_p17_count <= 2'd0;
    else input_home_p17_count <= ((input_home_p17_count - {{1{1'b0}}, input_home_p17_pop}) + {{1{1'b0}}, endpoint17_handshake});
    input_home_p17_f0_r0 <= ((endpoint17_handshake & (!(|input_home_p17_remaining))) ? stream_pin_endpoint17_ingress0 : (input_home_p17_pop ? input_home_p17_f0_r1 : input_home_p17_f0_r0));
    input_home_p17_f0_r1 <= ((endpoint17_handshake & ($unsigned(input_home_p17_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint17_ingress0 : input_home_p17_f0_r1);
    if (!scope_reset_n_q) endpoint17_ready_q <= 1'd0;
    else endpoint17_ready_q <= ($unsigned(input_home_p17_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) input_home_p18_count <= 2'd0;
    else input_home_p18_count <= ((input_home_p18_count - {{1{1'b0}}, input_home_p18_pop}) + {{1{1'b0}}, endpoint18_handshake});
    input_home_p18_f0_r0 <= ((endpoint18_handshake & (!(|input_home_p18_remaining))) ? stream_pin_endpoint18_ingress0 : (input_home_p18_pop ? input_home_p18_f0_r1 : input_home_p18_f0_r0));
    input_home_p18_f0_r1 <= ((endpoint18_handshake & ($unsigned(input_home_p18_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint18_ingress0 : input_home_p18_f0_r1);
    input_home_p18_f1_r0 <= ((endpoint18_handshake & (!(|input_home_p18_remaining))) ? stream_pin_endpoint18_ingress1 : (input_home_p18_pop ? input_home_p18_f1_r1 : input_home_p18_f1_r0));
    input_home_p18_f1_r1 <= ((endpoint18_handshake & ($unsigned(input_home_p18_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint18_ingress1 : input_home_p18_f1_r1);
    input_home_p18_f2_r0 <= ((endpoint18_handshake & (!(|input_home_p18_remaining))) ? stream_pin_endpoint18_ingress2 : (input_home_p18_pop ? input_home_p18_f2_r1 : input_home_p18_f2_r0));
    input_home_p18_f2_r1 <= ((endpoint18_handshake & ($unsigned(input_home_p18_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint18_ingress2 : input_home_p18_f2_r1);
    input_home_p18_f3_r0 <= ((endpoint18_handshake & (!(|input_home_p18_remaining))) ? stream_pin_endpoint18_ingress3 : (input_home_p18_pop ? input_home_p18_f3_r1 : input_home_p18_f3_r0));
    input_home_p18_f3_r1 <= ((endpoint18_handshake & ($unsigned(input_home_p18_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint18_ingress3 : input_home_p18_f3_r1);
    input_home_p18_f4_r0 <= ((endpoint18_handshake & (!(|input_home_p18_remaining))) ? stream_pin_endpoint18_ingress4 : (input_home_p18_pop ? input_home_p18_f4_r1 : input_home_p18_f4_r0));
    input_home_p18_f4_r1 <= ((endpoint18_handshake & ($unsigned(input_home_p18_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint18_ingress4 : input_home_p18_f4_r1);
    input_home_p18_f5_r0 <= ((endpoint18_handshake & (!(|input_home_p18_remaining))) ? stream_pin_endpoint18_ingress5 : (input_home_p18_pop ? input_home_p18_f5_r1 : input_home_p18_f5_r0));
    input_home_p18_f5_r1 <= ((endpoint18_handshake & ($unsigned(input_home_p18_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint18_ingress5 : input_home_p18_f5_r1);
    input_home_p18_f6_r0 <= ((endpoint18_handshake & (!(|input_home_p18_remaining))) ? stream_pin_endpoint18_ingress6 : (input_home_p18_pop ? input_home_p18_f6_r1 : input_home_p18_f6_r0));
    input_home_p18_f6_r1 <= ((endpoint18_handshake & ($unsigned(input_home_p18_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint18_ingress6 : input_home_p18_f6_r1);
    input_home_p18_f7_r0 <= ((endpoint18_handshake & (!(|input_home_p18_remaining))) ? stream_pin_endpoint18_ingress7 : (input_home_p18_pop ? input_home_p18_f7_r1 : input_home_p18_f7_r0));
    input_home_p18_f7_r1 <= ((endpoint18_handshake & ($unsigned(input_home_p18_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint18_ingress7 : input_home_p18_f7_r1);
    if (!scope_reset_n_q) endpoint18_ready_q <= 1'd0;
    else endpoint18_ready_q <= ($unsigned(input_home_p18_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) input_home_p19_count <= 2'd0;
    else input_home_p19_count <= ((input_home_p19_count - {{1{1'b0}}, input_home_p19_pop}) + {{1{1'b0}}, endpoint19_handshake});
    input_home_p19_f0_r0 <= ((endpoint19_handshake & (!(|input_home_p19_remaining))) ? stream_pin_endpoint19_ingress0 : (input_home_p19_pop ? input_home_p19_f0_r1 : input_home_p19_f0_r0));
    input_home_p19_f0_r1 <= ((endpoint19_handshake & ($unsigned(input_home_p19_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint19_ingress0 : input_home_p19_f0_r1);
    input_home_p19_f1_r0 <= ((endpoint19_handshake & (!(|input_home_p19_remaining))) ? stream_pin_endpoint19_ingress1 : (input_home_p19_pop ? input_home_p19_f1_r1 : input_home_p19_f1_r0));
    input_home_p19_f1_r1 <= ((endpoint19_handshake & ($unsigned(input_home_p19_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint19_ingress1 : input_home_p19_f1_r1);
    input_home_p19_f2_r0 <= ((endpoint19_handshake & (!(|input_home_p19_remaining))) ? stream_pin_endpoint19_ingress2 : (input_home_p19_pop ? input_home_p19_f2_r1 : input_home_p19_f2_r0));
    input_home_p19_f2_r1 <= ((endpoint19_handshake & ($unsigned(input_home_p19_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint19_ingress2 : input_home_p19_f2_r1);
    input_home_p19_f3_r0 <= ((endpoint19_handshake & (!(|input_home_p19_remaining))) ? stream_pin_endpoint19_ingress3 : (input_home_p19_pop ? input_home_p19_f3_r1 : input_home_p19_f3_r0));
    input_home_p19_f3_r1 <= ((endpoint19_handshake & ($unsigned(input_home_p19_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint19_ingress3 : input_home_p19_f3_r1);
    input_home_p19_f4_r0 <= ((endpoint19_handshake & (!(|input_home_p19_remaining))) ? stream_pin_endpoint19_ingress4 : (input_home_p19_pop ? input_home_p19_f4_r1 : input_home_p19_f4_r0));
    input_home_p19_f4_r1 <= ((endpoint19_handshake & ($unsigned(input_home_p19_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint19_ingress4 : input_home_p19_f4_r1);
    input_home_p19_f5_r0 <= ((endpoint19_handshake & (!(|input_home_p19_remaining))) ? stream_pin_endpoint19_ingress5 : (input_home_p19_pop ? input_home_p19_f5_r1 : input_home_p19_f5_r0));
    input_home_p19_f5_r1 <= ((endpoint19_handshake & ($unsigned(input_home_p19_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint19_ingress5 : input_home_p19_f5_r1);
    input_home_p19_f6_r0 <= ((endpoint19_handshake & (!(|input_home_p19_remaining))) ? stream_pin_endpoint19_ingress6 : (input_home_p19_pop ? input_home_p19_f6_r1 : input_home_p19_f6_r0));
    input_home_p19_f6_r1 <= ((endpoint19_handshake & ($unsigned(input_home_p19_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint19_ingress6 : input_home_p19_f6_r1);
    input_home_p19_f7_r0 <= ((endpoint19_handshake & (!(|input_home_p19_remaining))) ? stream_pin_endpoint19_ingress7 : (input_home_p19_pop ? input_home_p19_f7_r1 : input_home_p19_f7_r0));
    input_home_p19_f7_r1 <= ((endpoint19_handshake & ($unsigned(input_home_p19_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint19_ingress7 : input_home_p19_f7_r1);
    if (!scope_reset_n_q) endpoint19_ready_q <= 1'd0;
    else endpoint19_ready_q <= ($unsigned(input_home_p19_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) input_home_p20_count <= 2'd0;
    else input_home_p20_count <= ((input_home_p20_count - {{1{1'b0}}, input_home_p20_pop}) + {{1{1'b0}}, endpoint20_handshake});
    input_home_p20_f0_r0 <= ((endpoint20_handshake & (!(|input_home_p20_remaining))) ? stream_pin_endpoint20_ingress0 : (input_home_p20_pop ? input_home_p20_f0_r1 : input_home_p20_f0_r0));
    input_home_p20_f0_r1 <= ((endpoint20_handshake & ($unsigned(input_home_p20_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint20_ingress0 : input_home_p20_f0_r1);
    input_home_p20_f1_r0 <= ((endpoint20_handshake & (!(|input_home_p20_remaining))) ? stream_pin_endpoint20_ingress1 : (input_home_p20_pop ? input_home_p20_f1_r1 : input_home_p20_f1_r0));
    input_home_p20_f1_r1 <= ((endpoint20_handshake & ($unsigned(input_home_p20_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint20_ingress1 : input_home_p20_f1_r1);
    input_home_p20_f2_r0 <= ((endpoint20_handshake & (!(|input_home_p20_remaining))) ? stream_pin_endpoint20_ingress2 : (input_home_p20_pop ? input_home_p20_f2_r1 : input_home_p20_f2_r0));
    input_home_p20_f2_r1 <= ((endpoint20_handshake & ($unsigned(input_home_p20_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint20_ingress2 : input_home_p20_f2_r1);
    input_home_p20_f3_r0 <= ((endpoint20_handshake & (!(|input_home_p20_remaining))) ? stream_pin_endpoint20_ingress3 : (input_home_p20_pop ? input_home_p20_f3_r1 : input_home_p20_f3_r0));
    input_home_p20_f3_r1 <= ((endpoint20_handshake & ($unsigned(input_home_p20_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint20_ingress3 : input_home_p20_f3_r1);
    input_home_p20_f4_r0 <= ((endpoint20_handshake & (!(|input_home_p20_remaining))) ? stream_pin_endpoint20_ingress4 : (input_home_p20_pop ? input_home_p20_f4_r1 : input_home_p20_f4_r0));
    input_home_p20_f4_r1 <= ((endpoint20_handshake & ($unsigned(input_home_p20_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint20_ingress4 : input_home_p20_f4_r1);
    input_home_p20_f5_r0 <= ((endpoint20_handshake & (!(|input_home_p20_remaining))) ? stream_pin_endpoint20_ingress5 : (input_home_p20_pop ? input_home_p20_f5_r1 : input_home_p20_f5_r0));
    input_home_p20_f5_r1 <= ((endpoint20_handshake & ($unsigned(input_home_p20_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint20_ingress5 : input_home_p20_f5_r1);
    input_home_p20_f6_r0 <= ((endpoint20_handshake & (!(|input_home_p20_remaining))) ? stream_pin_endpoint20_ingress6 : (input_home_p20_pop ? input_home_p20_f6_r1 : input_home_p20_f6_r0));
    input_home_p20_f6_r1 <= ((endpoint20_handshake & ($unsigned(input_home_p20_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint20_ingress6 : input_home_p20_f6_r1);
    input_home_p20_f7_r0 <= ((endpoint20_handshake & (!(|input_home_p20_remaining))) ? stream_pin_endpoint20_ingress7 : (input_home_p20_pop ? input_home_p20_f7_r1 : input_home_p20_f7_r0));
    input_home_p20_f7_r1 <= ((endpoint20_handshake & ($unsigned(input_home_p20_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint20_ingress7 : input_home_p20_f7_r1);
    if (!scope_reset_n_q) endpoint20_ready_q <= 1'd0;
    else endpoint20_ready_q <= ($unsigned(input_home_p20_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) input_home_p21_count <= 2'd0;
    else input_home_p21_count <= ((input_home_p21_count - {{1{1'b0}}, input_home_p21_pop}) + {{1{1'b0}}, endpoint21_handshake});
    input_home_p21_f0_r0 <= ((endpoint21_handshake & (!(|input_home_p21_remaining))) ? stream_pin_endpoint21_ingress0 : (input_home_p21_pop ? input_home_p21_f0_r1 : input_home_p21_f0_r0));
    input_home_p21_f0_r1 <= ((endpoint21_handshake & ($unsigned(input_home_p21_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint21_ingress0 : input_home_p21_f0_r1);
    input_home_p21_f1_r0 <= ((endpoint21_handshake & (!(|input_home_p21_remaining))) ? stream_pin_endpoint21_ingress1 : (input_home_p21_pop ? input_home_p21_f1_r1 : input_home_p21_f1_r0));
    input_home_p21_f1_r1 <= ((endpoint21_handshake & ($unsigned(input_home_p21_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint21_ingress1 : input_home_p21_f1_r1);
    input_home_p21_f2_r0 <= ((endpoint21_handshake & (!(|input_home_p21_remaining))) ? stream_pin_endpoint21_ingress2 : (input_home_p21_pop ? input_home_p21_f2_r1 : input_home_p21_f2_r0));
    input_home_p21_f2_r1 <= ((endpoint21_handshake & ($unsigned(input_home_p21_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint21_ingress2 : input_home_p21_f2_r1);
    input_home_p21_f3_r0 <= ((endpoint21_handshake & (!(|input_home_p21_remaining))) ? stream_pin_endpoint21_ingress3 : (input_home_p21_pop ? input_home_p21_f3_r1 : input_home_p21_f3_r0));
    input_home_p21_f3_r1 <= ((endpoint21_handshake & ($unsigned(input_home_p21_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint21_ingress3 : input_home_p21_f3_r1);
    input_home_p21_f4_r0 <= ((endpoint21_handshake & (!(|input_home_p21_remaining))) ? stream_pin_endpoint21_ingress4 : (input_home_p21_pop ? input_home_p21_f4_r1 : input_home_p21_f4_r0));
    input_home_p21_f4_r1 <= ((endpoint21_handshake & ($unsigned(input_home_p21_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint21_ingress4 : input_home_p21_f4_r1);
    input_home_p21_f5_r0 <= ((endpoint21_handshake & (!(|input_home_p21_remaining))) ? stream_pin_endpoint21_ingress5 : (input_home_p21_pop ? input_home_p21_f5_r1 : input_home_p21_f5_r0));
    input_home_p21_f5_r1 <= ((endpoint21_handshake & ($unsigned(input_home_p21_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint21_ingress5 : input_home_p21_f5_r1);
    input_home_p21_f6_r0 <= ((endpoint21_handshake & (!(|input_home_p21_remaining))) ? stream_pin_endpoint21_ingress6 : (input_home_p21_pop ? input_home_p21_f6_r1 : input_home_p21_f6_r0));
    input_home_p21_f6_r1 <= ((endpoint21_handshake & ($unsigned(input_home_p21_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint21_ingress6 : input_home_p21_f6_r1);
    input_home_p21_f7_r0 <= ((endpoint21_handshake & (!(|input_home_p21_remaining))) ? stream_pin_endpoint21_ingress7 : (input_home_p21_pop ? input_home_p21_f7_r1 : input_home_p21_f7_r0));
    input_home_p21_f7_r1 <= ((endpoint21_handshake & ($unsigned(input_home_p21_remaining) == $unsigned(2'd1))) ? stream_pin_endpoint21_ingress7 : input_home_p21_f7_r1);
    if (!scope_reset_n_q) endpoint21_ready_q <= 1'd0;
    else endpoint21_ready_q <= ($unsigned(input_home_p21_next) < $unsigned(2'd2));
    if (!scope_reset_n_q) scalar_stage_r0 <= 3'd0;
    else scalar_stage_r0 <= (((((((((((((((((((((((((((((((((((((((((((((((((((((((blk0_r0_c5_active | blk12_r0_reset) | blk13_r0_reset) | blk14_r0_reset) | blk19_r0_reset) | blk20_r0_reset) | blk21_r0_reset) | blk26_r0_reset) | blk27_r0_reset) | blk28_r0_reset) | blk33_r0_reset) | blk34_r0_reset) | blk35_r0_reset) | blk40_r0_reset) | blk41_r0_reset) | blk42_r0_reset) | blk47_r0_reset) | blk48_r0_reset) | blk49_r0_reset) | blk54_r0_reset) | blk55_r0_reset) | blk56_r0_reset) | blk61_r0_reset) | blk62_r0_reset) | blk63_r0_reset) | blk70_r0_reset) | blk86_r0_reset) | blk98_r0_reset) | blk144_r0_reset) | blk160_r0_reset) | blk161_r0_reset) | blk162_r0_reset) | blk167_r0_reset) | blk168_r0_reset) | blk169_r0_reset) | blk174_r0_reset) | blk175_r0_reset) | blk176_r0_reset) | blk181_r0_reset) | blk182_r0_reset) | blk183_r0_reset) | blk188_r0_reset) | blk189_r0_reset) | blk190_r0_reset) | blk195_r0_reset) | blk196_r0_reset) | blk197_r0_reset) | blk202_r0_reset) | blk203_r0_reset) | blk204_r0_reset) | blk209_r0_reset) | blk210_r0_reset) | blk211_r0_reset) | blk216_r0_reset) | blk221_r0_reset) ? 3'd0 : ((((((((((((((((((((((((((((((((((((((((((((((((((((((((blk0_r0_live & (blk0_r0_live & (!blk0_r0_c5_active))) | (blk12_r0_live & (blk12_r0_step & (!blk12_r0_c1_active)))) | (blk13_r0_live & (blk13_r0_step & (!blk13_r0_c7_active)))) | (blk14_r0_live & (blk14_r0_live & (!blk14_r0_c5_active)))) | (blk19_r0_live & (blk19_r0_step & (!blk19_r0_c1_active)))) | (blk20_r0_live & (blk20_r0_step & (!blk20_r0_c7_active)))) | (blk21_r0_live & (blk21_r0_live & (!blk21_r0_c5_active)))) | (blk26_r0_live & (blk26_r0_step & (!blk26_r0_c1_active)))) | (blk27_r0_live & (blk27_r0_step & (!blk27_r0_c7_active)))) | (blk28_r0_live & (blk28_r0_live & (!blk28_r0_c5_active)))) | (blk33_r0_live & (blk33_r0_step & (!blk33_r0_c1_active)))) | (blk34_r0_live & (blk34_r0_step & (!blk34_r0_c7_active)))) | (blk35_r0_live & (blk35_r0_live & (!blk35_r0_c5_active)))) | (blk40_r0_live & (blk40_r0_step & (!blk40_r0_c1_active)))) | (blk41_r0_live & (blk41_r0_step & (!blk41_r0_c7_active)))) | (blk42_r0_live & (blk42_r0_live & (!blk42_r0_c5_active)))) | (blk47_r0_live & (blk47_r0_step & (!blk47_r0_c1_active)))) | (blk48_r0_live & (blk48_r0_step & (!blk48_r0_c7_active)))) | (blk49_r0_live & (blk49_r0_live & (!blk49_r0_c5_active)))) | (blk54_r0_live & (blk54_r0_step & (!blk54_r0_c1_active)))) | (blk55_r0_live & (blk55_r0_step & (!blk55_r0_c7_active)))) | (blk56_r0_live & (blk56_r0_live & (!blk56_r0_c5_active)))) | (blk61_r0_live & (blk61_r0_step & (!blk61_r0_c1_active)))) | (blk62_r0_live & (blk62_r0_step & (!blk62_r0_c7_active)))) | (blk63_r0_live & (blk63_r0_live & (!blk63_r0_c5_active)))) | (blk70_r0_live & (blk70_r0_step & (!blk70_r0_c7_active)))) | (blk86_r0_live & (blk86_r0_live & (!blk86_r0_c2_active)))) | (blk98_r0_live & (blk98_r0_live & (!blk98_r0_c6_active)))) | (blk144_r0_live & (blk144_r0_live & (!blk144_r0_c2_active)))) | (blk160_r0_live & (blk160_r0_step & (!blk160_r0_c1_active)))) | (blk161_r0_live & (blk161_r0_step & (!blk161_r0_c7_active)))) | (blk162_r0_live & (blk162_r0_live & (!blk162_r0_c5_active)))) | (blk167_r0_live & (blk167_r0_step & (!blk167_r0_c1_active)))) | (blk168_r0_live & (blk168_r0_step & (!blk168_r0_c7_active)))) | (blk169_r0_live & (blk169_r0_live & (!blk169_r0_c5_active)))) | (blk174_r0_live & (blk174_r0_step & (!blk174_r0_c1_active)))) | (blk175_r0_live & (blk175_r0_step & (!blk175_r0_c7_active)))) | (blk176_r0_live & (blk176_r0_live & (!blk176_r0_c5_active)))) | (blk181_r0_live & (blk181_r0_step & (!blk181_r0_c1_active)))) | (blk182_r0_live & (blk182_r0_step & (!blk182_r0_c7_active)))) | (blk183_r0_live & (blk183_r0_live & (!blk183_r0_c5_active)))) | (blk188_r0_live & (blk188_r0_step & (!blk188_r0_c1_active)))) | (blk189_r0_live & (blk189_r0_step & (!blk189_r0_c7_active)))) | (blk190_r0_live & (blk190_r0_live & (!blk190_r0_c5_active)))) | (blk195_r0_live & (blk195_r0_step & (!blk195_r0_c1_active)))) | (blk196_r0_live & (blk196_r0_step & (!blk196_r0_c7_active)))) | (blk197_r0_live & (blk197_r0_live & (!blk197_r0_c5_active)))) | (blk202_r0_live & (blk202_r0_step & (!blk202_r0_c1_active)))) | (blk203_r0_live & (blk203_r0_step & (!blk203_r0_c7_active)))) | (blk204_r0_live & (blk204_r0_live & (!blk204_r0_c5_active)))) | (blk209_r0_live & (blk209_r0_step & (!blk209_r0_c1_active)))) | (blk210_r0_live & (blk210_r0_step & (!blk210_r0_c7_active)))) | (blk211_r0_live & (blk211_r0_live & (!blk211_r0_c5_active)))) | (blk216_r0_live & (blk216_r0_live & (!blk216_r0_c2_active)))) | (blk221_r0_live & (blk221_r0_step & (!blk221_r0_c7_active)))) ? (scalar_stage_r0 + 3'd1) : scalar_stage_r0));
    if (!scope_reset_n_q) capture_b218_c1_s0_enable_source_physical0_valid_q <= 1'd0;
    else capture_b218_c1_s0_enable_source_physical0_valid_q <= capture_b218_c1_s0_enable_source_issue;
    if (!scope_reset_n_q) capture_b218_c2_s0_enable_source_physical0_valid_q <= 1'd0;
    else capture_b218_c2_s0_enable_source_physical0_valid_q <= capture_b218_c2_s0_enable_source_issue;
    lreg_shared_w1_0_q <= ((((((((((((((((((((((capture_b7_c4_s1_enable_source_issue | capture_b8_c4_s1_enable_source_issue) | capture_b14_c4_s1_enable_source_issue) | capture_b21_c4_s1_enable_source_issue) | capture_b28_c4_s1_enable_source_issue) | capture_b35_c4_s1_enable_source_issue) | capture_b42_c4_s1_enable_source_issue) | capture_b49_c4_s1_enable_source_issue) | capture_b56_c4_s1_enable_source_issue) | capture_b63_c4_s1_enable_source_issue) | capture_b86_c1_s1_enable_source_issue) | capture_b98_c5_s1_enable_source_issue) | capture_b155_c4_s1_enable_source_issue) | capture_b156_c4_s1_enable_source_issue) | capture_b162_c4_s1_enable_source_issue) | capture_b169_c4_s1_enable_source_issue) | capture_b176_c4_s1_enable_source_issue) | capture_b183_c4_s1_enable_source_issue) | capture_b190_c4_s1_enable_source_issue) | capture_b197_c4_s1_enable_source_issue) | capture_b204_c4_s1_enable_source_issue) | capture_b211_c4_s1_enable_source_issue) ? lreg_shared_w1_0_mux_20_value : lreg_shared_w1_0_q);
    lreg_shared_w10_1_q <= ((((capture_b7_c2_s39_enable_source_issue | capture_b8_c2_s39_enable_source_issue) | capture_b155_c2_s39_enable_source_issue) | capture_b156_c2_s39_enable_source_issue) ? lreg_shared_w10_1_mux_2_value : lreg_shared_w10_1_q);
    lreg_shared_w10_2_q <= (((((((((((((((((capture_b14_c2_s39_enable_source_issue | capture_b21_c2_s39_enable_source_issue) | capture_b28_c2_s39_enable_source_issue) | capture_b35_c2_s39_enable_source_issue) | capture_b42_c2_s39_enable_source_issue) | capture_b49_c2_s39_enable_source_issue) | capture_b56_c2_s39_enable_source_issue) | capture_b63_c2_s39_enable_source_issue) | capture_b98_c3_s28_enable_source_issue) | capture_b162_c2_s39_enable_source_issue) | capture_b169_c2_s39_enable_source_issue) | capture_b176_c2_s39_enable_source_issue) | capture_b183_c2_s39_enable_source_issue) | capture_b190_c2_s39_enable_source_issue) | capture_b197_c2_s39_enable_source_issue) | capture_b204_c2_s39_enable_source_issue) | capture_b211_c2_s39_enable_source_issue) ? lreg_shared_w10_2_mux_bm27 : lreg_shared_w10_2_q);
    lreg_shared_w10_3_q <= (((((((((((((((((capture_b14_c3_s1_enable_source_issue | capture_b21_c3_s1_enable_source_issue) | capture_b28_c3_s1_enable_source_issue) | capture_b35_c3_s1_enable_source_issue) | capture_b42_c3_s1_enable_source_issue) | capture_b49_c3_s1_enable_source_issue) | capture_b56_c3_s1_enable_source_issue) | capture_b63_c3_s1_enable_source_issue) | capture_b98_c4_s1_enable_source_issue) | capture_b162_c3_s1_enable_source_issue) | capture_b169_c3_s1_enable_source_issue) | capture_b176_c3_s1_enable_source_issue) | capture_b183_c3_s1_enable_source_issue) | capture_b190_c3_s1_enable_source_issue) | capture_b197_c3_s1_enable_source_issue) | capture_b204_c3_s1_enable_source_issue) | capture_b211_c3_s1_enable_source_issue) ? lreg_shared_w10_3_mux_bm27 : lreg_shared_w10_3_q);
    lreg_shared_w10_4_q <= ((((capture_b7_c4_s3_enable_source_issue | capture_b8_c4_s3_enable_source_issue) | capture_b155_c4_s3_enable_source_issue) | capture_b156_c4_s3_enable_source_issue) ? lreg_shared_w10_4_mux_2_value : lreg_shared_w10_4_q);
    if (!scope_reset_n_q) operator0_body_slot0_live_q <= 1'd0;
    else operator0_body_slot0_live_q <= ((operator0_request | operator0_body_slot0_live_q) & (!operator0_body_slot0_done));
    if (!scope_reset_n_q) operator0_body_slot0_age_q <= 2'd0;
    else operator0_body_slot0_age_q <= (operator0_request ? 2'd1 : ((operator0_body_slot0_live_q & ($unsigned(operator0_body_slot0_age_q) < $unsigned(2'd2))) ? (operator0_body_slot0_age_q + 2'd1) : operator0_body_slot0_age_q));
    if (!scope_reset_n_q) operator0_r0_complete_q <= 1'd0;
    else operator0_r0_complete_q <= (blk135_r0_take_0 ? (operator0_request & rr_f1_i0_done) : (rr_f1_i0_done | (operator0_r0_complete_q & (!operator0_request))));
    if (!scope_reset_n_q) operator0_p2_0_active_response0_active_q <= 1'd0;
    else operator0_p2_0_active_response0_active_q <= (operator0_body_operator0_event0_s0 & rr_f1_i0_event_memory_0);
    if (!scope_reset_n_q) operator1_body_slot0_live_q <= 1'd0;
    else operator1_body_slot0_live_q <= ((operator1_request | operator1_body_slot0_live_q) & (!operator1_body_slot0_done));
    if (!scope_reset_n_q) operator1_body_slot0_age_q <= 2'd0;
    else operator1_body_slot0_age_q <= (operator1_request ? 2'd1 : ((operator1_body_slot0_live_q & ($unsigned(operator1_body_slot0_age_q) < $unsigned(2'd3))) ? (operator1_body_slot0_age_q + 2'd1) : operator1_body_slot0_age_q));
    if (!scope_reset_n_q) operator1_r0_complete_q <= 1'd0;
    else operator1_r0_complete_q <= (blk215_r0_take_1 ? (operator1_request & rr_f1_i1_done) : (rr_f1_i1_done | (operator1_r0_complete_q & (!operator1_request))));
    pipeline_b7_v4422_g0_q <= (blk7_r0_c0_selected ? blk7_write_1_0_4422_data : pipeline_b7_v4422_g0_q);
    pipeline_b8_v4483_g0_q <= (blk8_r0_c0_selected ? blk8_write_1_0_4483_data : pipeline_b8_v4483_g0_q);
    pipeline_b155_v5300_g0_q <= (blk155_r0_c0_selected ? blk155_write_1_0_5300_data : pipeline_b155_v5300_g0_q);
    pipeline_b156_v5361_g0_q <= (blk156_r0_c0_selected ? blk156_write_1_0_5361_data : pipeline_b156_v5361_g0_q);
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(8'd1) < $unsigned(((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((((({{7{1'b0}}, blk13_r0_c0_commit} + {{7{1'b0}}, blk13_r0_c1_commit}) + {{7{1'b0}}, blk13_r0_c2_commit}) + {{7{1'b0}}, blk13_r0_c3_commit}) + {{7{1'b0}}, blk13_r0_c4_commit}) + {{7{1'b0}}, blk13_r0_c5_commit}) + {{7{1'b0}}, blk13_r0_c6_commit}) + {{7{1'b0}}, blk13_r0_c7_commit}) + {{7{1'b0}}, blk20_r0_c0_commit}) + {{7{1'b0}}, blk20_r0_c1_commit}) + {{7{1'b0}}, blk20_r0_c2_commit}) + {{7{1'b0}}, blk20_r0_c3_commit}) + {{7{1'b0}}, blk20_r0_c4_commit}) + {{7{1'b0}}, blk20_r0_c5_commit}) + {{7{1'b0}}, blk20_r0_c6_commit}) + {{7{1'b0}}, blk20_r0_c7_commit}) + {{7{1'b0}}, blk27_r0_c0_commit}) + {{7{1'b0}}, blk27_r0_c1_commit}) + {{7{1'b0}}, blk27_r0_c2_commit}) + {{7{1'b0}}, blk27_r0_c3_commit}) + {{7{1'b0}}, blk27_r0_c4_commit}) + {{7{1'b0}}, blk27_r0_c5_commit}) + {{7{1'b0}}, blk27_r0_c6_commit}) + {{7{1'b0}}, blk27_r0_c7_commit}) + {{7{1'b0}}, blk34_r0_c0_commit}) + {{7{1'b0}}, blk34_r0_c1_commit}) + {{7{1'b0}}, blk34_r0_c2_commit}) + {{7{1'b0}}, blk34_r0_c3_commit}) + {{7{1'b0}}, blk34_r0_c4_commit}) + {{7{1'b0}}, blk34_r0_c5_commit}) + {{7{1'b0}}, blk34_r0_c6_commit}) + {{7{1'b0}}, blk34_r0_c7_commit}) + {{7{1'b0}}, blk41_r0_c0_commit}) + {{7{1'b0}}, blk41_r0_c1_commit}) + {{7{1'b0}}, blk41_r0_c2_commit}) + {{7{1'b0}}, blk41_r0_c3_commit}) + {{7{1'b0}}, blk41_r0_c4_commit}) + {{7{1'b0}}, blk41_r0_c5_commit}) + {{7{1'b0}}, blk41_r0_c6_commit}) + {{7{1'b0}}, blk41_r0_c7_commit}) + {{7{1'b0}}, blk48_r0_c0_commit}) + {{7{1'b0}}, blk48_r0_c1_commit}) + {{7{1'b0}}, blk48_r0_c2_commit}) + {{7{1'b0}}, blk48_r0_c3_commit}) + {{7{1'b0}}, blk48_r0_c4_commit}) + {{7{1'b0}}, blk48_r0_c5_commit}) + {{7{1'b0}}, blk48_r0_c6_commit}) + {{7{1'b0}}, blk48_r0_c7_commit}) + {{7{1'b0}}, blk55_r0_c0_commit}) + {{7{1'b0}}, blk55_r0_c1_commit}) + {{7{1'b0}}, blk55_r0_c2_commit}) + {{7{1'b0}}, blk55_r0_c3_commit}) + {{7{1'b0}}, blk55_r0_c4_commit}) + {{7{1'b0}}, blk55_r0_c5_commit}) + {{7{1'b0}}, blk55_r0_c6_commit}) + {{7{1'b0}}, blk55_r0_c7_commit}) + {{7{1'b0}}, blk62_r0_c0_commit}) + {{7{1'b0}}, blk62_r0_c1_commit}) + {{7{1'b0}}, blk62_r0_c2_commit}) + {{7{1'b0}}, blk62_r0_c3_commit}) + {{7{1'b0}}, blk62_r0_c4_commit}) + {{7{1'b0}}, blk62_r0_c5_commit}) + {{7{1'b0}}, blk62_r0_c6_commit}) + {{7{1'b0}}, blk62_r0_c7_commit}) + {{7{1'b0}}, blk161_r0_c0_commit}) + {{7{1'b0}}, blk161_r0_c1_commit}) + {{7{1'b0}}, blk161_r0_c2_commit}) + {{7{1'b0}}, blk161_r0_c3_commit}) + {{7{1'b0}}, blk161_r0_c4_commit}) + {{7{1'b0}}, blk161_r0_c5_commit}) + {{7{1'b0}}, blk161_r0_c6_commit}) + {{7{1'b0}}, blk161_r0_c7_commit}) + {{7{1'b0}}, blk168_r0_c0_commit}) + {{7{1'b0}}, blk168_r0_c1_commit}) + {{7{1'b0}}, blk168_r0_c2_commit}) + {{7{1'b0}}, blk168_r0_c3_commit}) + {{7{1'b0}}, blk168_r0_c4_commit}) + {{7{1'b0}}, blk168_r0_c5_commit}) + {{7{1'b0}}, blk168_r0_c6_commit}) + {{7{1'b0}}, blk168_r0_c7_commit}) + {{7{1'b0}}, blk175_r0_c0_commit}) + {{7{1'b0}}, blk175_r0_c1_commit}) + {{7{1'b0}}, blk175_r0_c2_commit}) + {{7{1'b0}}, blk175_r0_c3_commit}) + {{7{1'b0}}, blk175_r0_c4_commit}) + {{7{1'b0}}, blk175_r0_c5_commit}) + {{7{1'b0}}, blk175_r0_c6_commit}) + {{7{1'b0}}, blk175_r0_c7_commit}) + {{7{1'b0}}, blk182_r0_c0_commit}) + {{7{1'b0}}, blk182_r0_c1_commit}) + {{7{1'b0}}, blk182_r0_c2_commit}) + {{7{1'b0}}, blk182_r0_c3_commit}) + {{7{1'b0}}, blk182_r0_c4_commit}) + {{7{1'b0}}, blk182_r0_c5_commit}) + {{7{1'b0}}, blk182_r0_c6_commit}) + {{7{1'b0}}, blk182_r0_c7_commit}) + {{7{1'b0}}, blk189_r0_c0_commit}) + {{7{1'b0}}, blk189_r0_c1_commit}) + {{7{1'b0}}, blk189_r0_c2_commit}) + {{7{1'b0}}, blk189_r0_c3_commit}) + {{7{1'b0}}, blk189_r0_c4_commit}) + {{7{1'b0}}, blk189_r0_c5_commit}) + {{7{1'b0}}, blk189_r0_c6_commit}) + {{7{1'b0}}, blk189_r0_c7_commit}) + {{7{1'b0}}, blk196_r0_c0_commit}) + {{7{1'b0}}, blk196_r0_c1_commit}) + {{7{1'b0}}, blk196_r0_c2_commit}) + {{7{1'b0}}, blk196_r0_c3_commit}) + {{7{1'b0}}, blk196_r0_c4_commit}) + {{7{1'b0}}, blk196_r0_c5_commit}) + {{7{1'b0}}, blk196_r0_c6_commit}) + {{7{1'b0}}, blk196_r0_c7_commit}) + {{7{1'b0}}, blk203_r0_c0_commit}) + {{7{1'b0}}, blk203_r0_c1_commit}) + {{7{1'b0}}, blk203_r0_c2_commit}) + {{7{1'b0}}, blk203_r0_c3_commit}) + {{7{1'b0}}, blk203_r0_c4_commit}) + {{7{1'b0}}, blk203_r0_c5_commit}) + {{7{1'b0}}, blk203_r0_c6_commit}) + {{7{1'b0}}, blk203_r0_c7_commit}) + {{7{1'b0}}, blk210_r0_c0_commit}) + {{7{1'b0}}, blk210_r0_c1_commit}) + {{7{1'b0}}, blk210_r0_c2_commit}) + {{7{1'b0}}, blk210_r0_c3_commit}) + {{7{1'b0}}, blk210_r0_c4_commit}) + {{7{1'b0}}, blk210_r0_c5_commit}) + {{7{1'b0}}, blk210_r0_c6_commit}) + {{7{1'b0}}, blk210_r0_c7_commit}) + {{7{1'b0}}, blk218_r0_c0_commit}) + {{7{1'b0}}, blk218_r0_c1_commit}) + {{7{1'b0}}, blk218_r0_c2_commit}) + {{7{1'b0}}, blk218_r0_c3_commit}) + {{7{1'b0}}, blk218_r0_c4_commit}) + {{7{1'b0}}, blk218_r0_c5_commit}) + {{7{1'b0}}, blk218_r0_c6_commit}) + {{7{1'b0}}, blk218_r0_c7_commit}) + {{7{1'b0}}, blk221_r0_c0_commit}) + {{7{1'b0}}, blk221_r0_c1_commit}) + {{7{1'b0}}, blk221_r0_c2_commit}) + {{7{1'b0}}, blk221_r0_c3_commit}) + {{7{1'b0}}, blk221_r0_c4_commit}) + {{7{1'b0}}, blk221_r0_c5_commit}) + {{7{1'b0}}, blk221_r0_c6_commit}) + {{7{1'b0}}, blk221_r0_c7_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p1_one_writer");
end
`endif
`endif
// Asynchronous local-memory load data

wire [31:0] mem_store_b0_c0_s1_source = 32'd65535;
wire [15:0] mem_store_b0_c0_s1_wdata = mem_store_b0_c0_s1_source[0 +: 16];
wire [31:0] mem_store_b0_c1_s0_source = 32'd65535;
wire [15:0] mem_store_b0_c1_s0_wdata = mem_store_b0_c1_s0_source[0 +: 16];
wire [31:0] mem_store_b0_c2_s0_source = 32'd65535;
wire [15:0] mem_store_b0_c2_s0_wdata = mem_store_b0_c2_s0_source[0 +: 16];
wire [31:0] mem_store_b0_c3_s0_source = 32'd65535;
wire [15:0] mem_store_b0_c3_s0_wdata = mem_store_b0_c3_s0_source[0 +: 16];
wire [31:0] mem_store_b0_c4_s0_source = 32'd65535;
wire [15:0] mem_store_b0_c4_s0_wdata = mem_store_b0_c4_s0_source[0 +: 16];
wire [31:0] mem_store_b0_c5_s0_source = 32'd65535;
wire [15:0] mem_store_b0_c5_s0_wdata = mem_store_b0_c5_s0_source[0 +: 16];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk0_c0_s1_bank41_en = (blk0_r0_live && blk0_commit[0]);
wire [2:0] memory_commands_blk0_c0_s1_bank41_addr = (1'sd0 & 3'h7);
wire [0:0] memory_commands_blk0_c1_s0_bank41_en = (blk0_r0_live && blk0_commit[1]);
wire [2:0] memory_commands_blk0_c1_s0_bank41_addr = (2'sd1 & 3'h7);
wire [0:0] memory_commands_blk0_c2_s0_bank41_en = (blk0_r0_live && blk0_commit[2]);
wire [2:0] memory_commands_blk0_c2_s0_bank41_addr = (3'sd2 & 3'h7);
wire [0:0] memory_commands_blk0_c3_s0_bank41_en = (blk0_r0_live && blk0_commit[3]);
wire [2:0] memory_commands_blk0_c3_s0_bank41_addr = (3'sd3 & 3'h7);
wire [0:0] memory_commands_blk0_c4_s0_bank41_en = (blk0_r0_live && blk0_commit[4]);
wire [2:0] memory_commands_blk0_c4_s0_bank41_addr = (4'sd4 & 3'h7);
wire [0:0] memory_commands_blk0_c5_s0_bank41_en = (blk0_r0_live && blk0_commit[5]);
wire [2:0] memory_commands_blk0_c5_s0_bank41_addr = (4'sd5 & 3'h7);
wire [0:0] memory_commands_blk7_c3_s0_bank28_en = (blk7_r0_live && blk7_commit[3]);
wire [8:0] memory_commands_blk7_c3_s0_bank28_addr = (lreg_shared_w10_1_val & 9'h1ff);
wire [0:0] memory_commands_blk7_c4_s2_bank28_en = (blk7_r0_live && blk7_commit[4]);
wire [8:0] memory_commands_blk7_c4_s2_bank28_addr = (lreg_shared_w10_1_val & 9'h1ff);
wire [0:0] memory_commands_blk7_c4_s4_bank28_en = (blk7_r0_live && blk7_commit[4]);
wire [8:0] memory_commands_blk7_c4_s4_bank28_addr = (direct_out_b7_c4_s3_use_e4_exclude_c4_s3 & 9'h1ff);
wire [0:0] memory_commands_blk7_c5_s1_bank28_en = (blk7_r0_live && blk7_commit[5]);
wire [8:0] memory_commands_blk7_c5_s1_bank28_addr = (lreg_shared_w10_4_val & 9'h1ff);
wire [0:0] memory_commands_blk8_c3_s0_bank28_en = (blk8_r0_live && blk8_commit[3]);
wire [8:0] memory_commands_blk8_c3_s0_bank28_addr = (lreg_shared_w10_1_val & 9'h1ff);
wire [0:0] memory_commands_blk8_c4_s2_bank28_en = (blk8_r0_live && blk8_commit[4]);
wire [8:0] memory_commands_blk8_c4_s2_bank28_addr = (lreg_shared_w10_1_val & 9'h1ff);
wire [0:0] memory_commands_blk8_c4_s4_bank28_en = (blk8_r0_live && blk8_commit[4]);
wire [8:0] memory_commands_blk8_c4_s4_bank28_addr = (direct_out_b8_c4_s3_use_e4_exclude_c4_s3 & 9'h1ff);
wire [0:0] memory_commands_blk8_c5_s1_bank28_en = (blk8_r0_live && blk8_commit[5]);
wire [8:0] memory_commands_blk8_c5_s1_bank28_addr = (lreg_shared_w10_4_val & 9'h1ff);
wire [0:0] memory_commands_blk14_c3_s0_bank28_en = (blk14_r0_live && blk14_commit[3]);
wire [8:0] memory_commands_blk14_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk14_c4_s2_bank28_en = (blk14_r0_live && blk14_commit[4]);
wire [8:0] memory_commands_blk14_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk14_c4_s3_bank28_en = (blk14_r0_live && blk14_commit[4]);
wire [8:0] memory_commands_blk14_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk14_c5_s1_bank28_en = (blk14_r0_live && blk14_commit[5]);
wire [8:0] memory_commands_blk14_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk21_c3_s0_bank28_en = (blk21_r0_live && blk21_commit[3]);
wire [8:0] memory_commands_blk21_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk21_c4_s2_bank28_en = (blk21_r0_live && blk21_commit[4]);
wire [8:0] memory_commands_blk21_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk21_c4_s3_bank28_en = (blk21_r0_live && blk21_commit[4]);
wire [8:0] memory_commands_blk21_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk21_c5_s1_bank28_en = (blk21_r0_live && blk21_commit[5]);
wire [8:0] memory_commands_blk21_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk28_c3_s0_bank28_en = (blk28_r0_live && blk28_commit[3]);
wire [8:0] memory_commands_blk28_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk28_c4_s2_bank28_en = (blk28_r0_live && blk28_commit[4]);
wire [8:0] memory_commands_blk28_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk28_c4_s3_bank28_en = (blk28_r0_live && blk28_commit[4]);
wire [8:0] memory_commands_blk28_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk28_c5_s1_bank28_en = (blk28_r0_live && blk28_commit[5]);
wire [8:0] memory_commands_blk28_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk35_c3_s0_bank28_en = (blk35_r0_live && blk35_commit[3]);
wire [8:0] memory_commands_blk35_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk35_c4_s2_bank28_en = (blk35_r0_live && blk35_commit[4]);
wire [8:0] memory_commands_blk35_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk35_c4_s3_bank28_en = (blk35_r0_live && blk35_commit[4]);
wire [8:0] memory_commands_blk35_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk35_c5_s1_bank28_en = (blk35_r0_live && blk35_commit[5]);
wire [8:0] memory_commands_blk35_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk42_c3_s0_bank28_en = (blk42_r0_live && blk42_commit[3]);
wire [8:0] memory_commands_blk42_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk42_c4_s2_bank28_en = (blk42_r0_live && blk42_commit[4]);
wire [8:0] memory_commands_blk42_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk42_c4_s3_bank28_en = (blk42_r0_live && blk42_commit[4]);
wire [8:0] memory_commands_blk42_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk42_c5_s1_bank28_en = (blk42_r0_live && blk42_commit[5]);
wire [8:0] memory_commands_blk42_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk49_c3_s0_bank28_en = (blk49_r0_live && blk49_commit[3]);
wire [8:0] memory_commands_blk49_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk49_c4_s2_bank28_en = (blk49_r0_live && blk49_commit[4]);
wire [8:0] memory_commands_blk49_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk49_c4_s3_bank28_en = (blk49_r0_live && blk49_commit[4]);
wire [8:0] memory_commands_blk49_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk49_c5_s1_bank28_en = (blk49_r0_live && blk49_commit[5]);
wire [8:0] memory_commands_blk49_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk56_c3_s0_bank28_en = (blk56_r0_live && blk56_commit[3]);
wire [8:0] memory_commands_blk56_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk56_c4_s2_bank28_en = (blk56_r0_live && blk56_commit[4]);
wire [8:0] memory_commands_blk56_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk56_c4_s3_bank28_en = (blk56_r0_live && blk56_commit[4]);
wire [8:0] memory_commands_blk56_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk56_c5_s1_bank28_en = (blk56_r0_live && blk56_commit[5]);
wire [8:0] memory_commands_blk56_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk63_c3_s0_bank28_en = (blk63_r0_live && blk63_commit[3]);
wire [8:0] memory_commands_blk63_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk63_c4_s2_bank28_en = (blk63_r0_live && blk63_commit[4]);
wire [8:0] memory_commands_blk63_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk63_c4_s3_bank28_en = (blk63_r0_live && blk63_commit[4]);
wire [8:0] memory_commands_blk63_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk63_c5_s1_bank28_en = (blk63_r0_live && blk63_commit[5]);
wire [8:0] memory_commands_blk63_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk86_c0_s0_bank28_en = (blk86_r0_live && blk86_commit[0]);
wire [0:0] memory_commands_blk86_c1_s2_bank28_en = (blk86_r0_live && blk86_commit[1]);
wire [8:0] memory_commands_blk86_c1_s2_bank28_addr = (10'sd268 & 9'h1ff);
wire [0:0] memory_commands_blk86_c1_s3_bank28_en = (blk86_r0_live && blk86_commit[1]);
wire [0:0] memory_commands_blk86_c2_s1_bank28_en = (blk86_r0_live && blk86_commit[2]);
wire [8:0] memory_commands_blk86_c2_s1_bank28_addr = (10'sd269 & 9'h1ff);
wire [0:0] memory_commands_blk98_c4_s0_bank28_en = (blk98_r0_live && blk98_commit[4]);
wire [8:0] memory_commands_blk98_c4_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk98_c5_s2_bank28_en = (blk98_r0_live && blk98_commit[5]);
wire [8:0] memory_commands_blk98_c5_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk98_c5_s3_bank28_en = (blk98_r0_live && blk98_commit[5]);
wire [8:0] memory_commands_blk98_c5_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk98_c6_s1_bank28_en = (blk98_r0_live && blk98_commit[6]);
wire [8:0] memory_commands_blk98_c6_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk155_c3_s0_bank28_en = (blk155_r0_live && blk155_commit[3]);
wire [8:0] memory_commands_blk155_c3_s0_bank28_addr = (lreg_shared_w10_1_val & 9'h1ff);
wire [0:0] memory_commands_blk155_c4_s2_bank28_en = (blk155_r0_live && blk155_commit[4]);
wire [8:0] memory_commands_blk155_c4_s2_bank28_addr = (lreg_shared_w10_1_val & 9'h1ff);
wire [0:0] memory_commands_blk155_c4_s4_bank28_en = (blk155_r0_live && blk155_commit[4]);
wire [8:0] memory_commands_blk155_c4_s4_bank28_addr = (direct_out_b155_c4_s3_use_e4_exclude_c4_s3 & 9'h1ff);
wire [0:0] memory_commands_blk155_c5_s1_bank28_en = (blk155_r0_live && blk155_commit[5]);
wire [8:0] memory_commands_blk155_c5_s1_bank28_addr = (lreg_shared_w10_4_val & 9'h1ff);
wire [0:0] memory_commands_blk156_c3_s0_bank28_en = (blk156_r0_live && blk156_commit[3]);
wire [8:0] memory_commands_blk156_c3_s0_bank28_addr = (lreg_shared_w10_1_val & 9'h1ff);
wire [0:0] memory_commands_blk156_c4_s2_bank28_en = (blk156_r0_live && blk156_commit[4]);
wire [8:0] memory_commands_blk156_c4_s2_bank28_addr = (lreg_shared_w10_1_val & 9'h1ff);
wire [0:0] memory_commands_blk156_c4_s4_bank28_en = (blk156_r0_live && blk156_commit[4]);
wire [8:0] memory_commands_blk156_c4_s4_bank28_addr = (direct_out_b156_c4_s3_use_e4_exclude_c4_s3 & 9'h1ff);
wire [0:0] memory_commands_blk156_c5_s1_bank28_en = (blk156_r0_live && blk156_commit[5]);
wire [8:0] memory_commands_blk156_c5_s1_bank28_addr = (lreg_shared_w10_4_val & 9'h1ff);
wire [0:0] memory_commands_blk162_c3_s0_bank28_en = (blk162_r0_live && blk162_commit[3]);
wire [8:0] memory_commands_blk162_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk162_c4_s2_bank28_en = (blk162_r0_live && blk162_commit[4]);
wire [8:0] memory_commands_blk162_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk162_c4_s3_bank28_en = (blk162_r0_live && blk162_commit[4]);
wire [8:0] memory_commands_blk162_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk162_c5_s1_bank28_en = (blk162_r0_live && blk162_commit[5]);
wire [8:0] memory_commands_blk162_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk169_c3_s0_bank28_en = (blk169_r0_live && blk169_commit[3]);
wire [8:0] memory_commands_blk169_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk169_c4_s2_bank28_en = (blk169_r0_live && blk169_commit[4]);
wire [8:0] memory_commands_blk169_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk169_c4_s3_bank28_en = (blk169_r0_live && blk169_commit[4]);
wire [8:0] memory_commands_blk169_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk169_c5_s1_bank28_en = (blk169_r0_live && blk169_commit[5]);
wire [8:0] memory_commands_blk169_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk176_c3_s0_bank28_en = (blk176_r0_live && blk176_commit[3]);
wire [8:0] memory_commands_blk176_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk176_c4_s2_bank28_en = (blk176_r0_live && blk176_commit[4]);
wire [8:0] memory_commands_blk176_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk176_c4_s3_bank28_en = (blk176_r0_live && blk176_commit[4]);
wire [8:0] memory_commands_blk176_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk176_c5_s1_bank28_en = (blk176_r0_live && blk176_commit[5]);
wire [8:0] memory_commands_blk176_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk183_c3_s0_bank28_en = (blk183_r0_live && blk183_commit[3]);
wire [8:0] memory_commands_blk183_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk183_c4_s2_bank28_en = (blk183_r0_live && blk183_commit[4]);
wire [8:0] memory_commands_blk183_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk183_c4_s3_bank28_en = (blk183_r0_live && blk183_commit[4]);
wire [8:0] memory_commands_blk183_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk183_c5_s1_bank28_en = (blk183_r0_live && blk183_commit[5]);
wire [8:0] memory_commands_blk183_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk190_c3_s0_bank28_en = (blk190_r0_live && blk190_commit[3]);
wire [8:0] memory_commands_blk190_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk190_c4_s2_bank28_en = (blk190_r0_live && blk190_commit[4]);
wire [8:0] memory_commands_blk190_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk190_c4_s3_bank28_en = (blk190_r0_live && blk190_commit[4]);
wire [8:0] memory_commands_blk190_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk190_c5_s1_bank28_en = (blk190_r0_live && blk190_commit[5]);
wire [8:0] memory_commands_blk190_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk197_c3_s0_bank28_en = (blk197_r0_live && blk197_commit[3]);
wire [8:0] memory_commands_blk197_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk197_c4_s2_bank28_en = (blk197_r0_live && blk197_commit[4]);
wire [8:0] memory_commands_blk197_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk197_c4_s3_bank28_en = (blk197_r0_live && blk197_commit[4]);
wire [8:0] memory_commands_blk197_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk197_c5_s1_bank28_en = (blk197_r0_live && blk197_commit[5]);
wire [8:0] memory_commands_blk197_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk204_c3_s0_bank28_en = (blk204_r0_live && blk204_commit[3]);
wire [8:0] memory_commands_blk204_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk204_c4_s2_bank28_en = (blk204_r0_live && blk204_commit[4]);
wire [8:0] memory_commands_blk204_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk204_c4_s3_bank28_en = (blk204_r0_live && blk204_commit[4]);
wire [8:0] memory_commands_blk204_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk204_c5_s1_bank28_en = (blk204_r0_live && blk204_commit[5]);
wire [8:0] memory_commands_blk204_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk211_c3_s0_bank28_en = (blk211_r0_live && blk211_commit[3]);
wire [8:0] memory_commands_blk211_c3_s0_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk211_c4_s2_bank28_en = (blk211_r0_live && blk211_commit[4]);
wire [8:0] memory_commands_blk211_c4_s2_bank28_addr = (lreg_shared_w10_2_val & 9'h1ff);
wire [0:0] memory_commands_blk211_c4_s3_bank28_en = (blk211_r0_live && blk211_commit[4]);
wire [8:0] memory_commands_blk211_c4_s3_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk211_c5_s1_bank28_en = (blk211_r0_live && blk211_commit[5]);
wire [8:0] memory_commands_blk211_c5_s1_bank28_addr = (lreg_shared_w10_3_val & 9'h1ff);
wire [0:0] memory_commands_blk218_c0_s1_bank39_en = (blk218_r0_live && blk218_commit[0]);
wire [0:0] memory_commands_blk218_c1_s0_bank28_en = (blk218_r0_live && blk218_commit[1]);
wire [8:0] memory_commands_blk218_c1_s0_bank28_addr = (lreg_b218_c0_s6_6 & 9'h1ff);
wire [0:0] memory_commands_blk218_c2_s0_bank28_en = (blk218_r0_live && blk218_commit[2]);
wire [8:0] memory_commands_blk218_c2_s0_bank28_addr = (lreg_b218_c0_s7_7 & 9'h1ff);
wire [0:0] memory_commands_operator0_m41_p0_b41_p0_en = (rr_f1_i0_bank_41_p0_en && operator0_body_operator0_event0_s0);
wire [0:0] memory_commands_operator1_m41_p1_b41_p1_en = (rr_f1_i1_bank_41_p1_en && operator1_body_operator1_event0_s0);
wire [0:0] memory_commands_bank28_p0_address_enc0_0 = (|{blk7_r0_c5_selected, blk8_r0_c5_selected, blk14_r0_c5_active, blk21_r0_c5_active, blk28_r0_c5_active, blk35_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc0_1 = (|{blk42_r0_c5_active, blk49_r0_c5_active, blk56_r0_c5_active, blk63_r0_c5_active, blk86_r0_c2_active, blk98_r0_c6_active});
wire [0:0] memory_commands_bank28_p0_address_enc0_2 = (|{blk155_r0_c5_selected, blk156_r0_c5_selected, blk162_r0_c5_active, blk169_r0_c5_active, blk176_r0_c5_active, blk183_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc0_3 = (|{blk190_r0_c5_active, blk197_r0_c5_active, blk204_r0_c5_active, blk211_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc0_4 = (|{memory_commands_bank28_p0_address_enc0_0, memory_commands_bank28_p0_address_enc0_1, memory_commands_bank28_p0_address_enc0_2, memory_commands_bank28_p0_address_enc0_3});
wire [0:0] memory_commands_bank28_p0_address_enc1_5 = (|{blk8_r0_c4_selected, blk8_r0_c5_selected, blk21_r0_c4_active, blk21_r0_c5_active, blk35_r0_c4_active, blk35_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc1_6 = (|{blk49_r0_c4_active, blk49_r0_c5_active, blk63_r0_c4_active, blk63_r0_c5_active, blk98_r0_c5_active, blk98_r0_c6_active});
wire [0:0] memory_commands_bank28_p0_address_enc1_7 = (|{blk156_r0_c4_selected, blk156_r0_c5_selected, blk169_r0_c4_active, blk169_r0_c5_active, blk183_r0_c4_active, blk183_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc1_8 = (|{blk197_r0_c4_active, blk197_r0_c5_active, blk211_r0_c4_active, blk211_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc1_9 = (|{memory_commands_bank28_p0_address_enc1_5, memory_commands_bank28_p0_address_enc1_6, memory_commands_bank28_p0_address_enc1_7, memory_commands_bank28_p0_address_enc1_8});
wire [0:0] memory_commands_bank28_p0_address_enc2_10 = (|{blk14_r0_c4_active, blk14_r0_c5_active, blk21_r0_c4_active, blk21_r0_c5_active, blk42_r0_c4_active, blk42_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc2_11 = (|{blk49_r0_c4_active, blk49_r0_c5_active, blk86_r0_c1_active, blk86_r0_c2_active, blk98_r0_c5_active, blk98_r0_c6_active});
wire [0:0] memory_commands_bank28_p0_address_enc2_12 = (|{blk162_r0_c4_active, blk162_r0_c5_active, blk169_r0_c4_active, blk169_r0_c5_active, blk190_r0_c4_active, blk190_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc2_13 = (|{blk197_r0_c4_active, blk197_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc2_14 = (|{memory_commands_bank28_p0_address_enc2_10, memory_commands_bank28_p0_address_enc2_11, memory_commands_bank28_p0_address_enc2_12, memory_commands_bank28_p0_address_enc2_13});
wire [0:0] memory_commands_bank28_p0_address_enc3_15 = (|{blk28_r0_c4_active, blk28_r0_c5_active, blk35_r0_c4_active, blk35_r0_c5_active, blk42_r0_c4_active, blk42_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc3_16 = (|{blk49_r0_c4_active, blk49_r0_c5_active, blk155_r0_c4_selected, blk155_r0_c5_selected, blk156_r0_c4_selected, blk156_r0_c5_selected});
wire [0:0] memory_commands_bank28_p0_address_enc3_17 = (|{blk162_r0_c4_active, blk162_r0_c5_active, blk169_r0_c4_active, blk169_r0_c5_active, blk204_r0_c4_active, blk204_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc3_18 = (|{blk211_r0_c4_active, blk211_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc3_19 = (|{memory_commands_bank28_p0_address_enc3_15, memory_commands_bank28_p0_address_enc3_16, memory_commands_bank28_p0_address_enc3_17, memory_commands_bank28_p0_address_enc3_18});
wire [0:0] memory_commands_bank28_p0_address_enc4_20 = (|{blk56_r0_c4_active, blk56_r0_c5_active, blk63_r0_c4_active, blk63_r0_c5_active, blk86_r0_c1_active, blk86_r0_c2_active});
wire [0:0] memory_commands_bank28_p0_address_enc4_21 = (|{blk98_r0_c5_active, blk98_r0_c6_active, blk155_r0_c4_selected, blk155_r0_c5_selected, blk156_r0_c4_selected, blk156_r0_c5_selected});
wire [0:0] memory_commands_bank28_p0_address_enc4_22 = (|{blk162_r0_c4_active, blk162_r0_c5_active, blk169_r0_c4_active, blk169_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc4_23 = (|{memory_commands_bank28_p0_address_enc4_20, memory_commands_bank28_p0_address_enc4_21, memory_commands_bank28_p0_address_enc4_22});
wire [0:0] memory_commands_bank28_p0_address_enc5_24 = (|{blk176_r0_c4_active, blk176_r0_c5_active, blk183_r0_c4_active, blk183_r0_c5_active, blk190_r0_c4_active, blk190_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc5_25 = (|{blk197_r0_c4_active, blk197_r0_c5_active, blk204_r0_c4_active, blk204_r0_c5_active, blk211_r0_c4_active, blk211_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_enc5_26 = (|{memory_commands_bank28_p0_address_enc5_24, memory_commands_bank28_p0_address_enc5_25});
wire [8:0] memory_commands_bank28_p0_address_bm27 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk7_c5_s1_bank28_addr : memory_commands_blk7_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm28 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk8_c5_s1_bank28_addr : memory_commands_blk8_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm29 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk14_c5_s1_bank28_addr : memory_commands_blk14_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm30 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk21_c5_s1_bank28_addr : memory_commands_blk21_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm31 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk28_c5_s1_bank28_addr : memory_commands_blk28_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm32 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk35_c5_s1_bank28_addr : memory_commands_blk35_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm33 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk42_c5_s1_bank28_addr : memory_commands_blk42_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm34 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk49_c5_s1_bank28_addr : memory_commands_blk49_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm35 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk56_c5_s1_bank28_addr : memory_commands_blk56_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm36 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk63_c5_s1_bank28_addr : memory_commands_blk63_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm37 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk86_c2_s1_bank28_addr : memory_commands_blk86_c1_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm38 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk98_c6_s1_bank28_addr : memory_commands_blk98_c5_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm39 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk155_c5_s1_bank28_addr : memory_commands_blk155_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm40 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk156_c5_s1_bank28_addr : memory_commands_blk156_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm41 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk162_c5_s1_bank28_addr : memory_commands_blk162_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm42 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk169_c5_s1_bank28_addr : memory_commands_blk169_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm43 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk176_c5_s1_bank28_addr : memory_commands_blk176_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm44 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk183_c5_s1_bank28_addr : memory_commands_blk183_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm45 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk190_c5_s1_bank28_addr : memory_commands_blk190_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm46 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk197_c5_s1_bank28_addr : memory_commands_blk197_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm47 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk204_c5_s1_bank28_addr : memory_commands_blk204_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm48 = (memory_commands_bank28_p0_address_enc0_4 ? memory_commands_blk211_c5_s1_bank28_addr : memory_commands_blk211_c4_s2_bank28_addr);
wire [8:0] memory_commands_bank28_p0_address_bm49 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm28 : memory_commands_bank28_p0_address_bm27);
wire [8:0] memory_commands_bank28_p0_address_bm50 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm30 : memory_commands_bank28_p0_address_bm29);
wire [8:0] memory_commands_bank28_p0_address_bm51 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm32 : memory_commands_bank28_p0_address_bm31);
wire [8:0] memory_commands_bank28_p0_address_bm52 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm34 : memory_commands_bank28_p0_address_bm33);
wire [8:0] memory_commands_bank28_p0_address_bm53 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm36 : memory_commands_bank28_p0_address_bm35);
wire [8:0] memory_commands_bank28_p0_address_bm54 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm38 : memory_commands_bank28_p0_address_bm37);
wire [8:0] memory_commands_bank28_p0_address_bm55 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm40 : memory_commands_bank28_p0_address_bm39);
wire [8:0] memory_commands_bank28_p0_address_bm56 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm42 : memory_commands_bank28_p0_address_bm41);
wire [8:0] memory_commands_bank28_p0_address_bm57 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm44 : memory_commands_bank28_p0_address_bm43);
wire [8:0] memory_commands_bank28_p0_address_bm58 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm46 : memory_commands_bank28_p0_address_bm45);
wire [8:0] memory_commands_bank28_p0_address_bm59 = (memory_commands_bank28_p0_address_enc1_9 ? memory_commands_bank28_p0_address_bm48 : memory_commands_bank28_p0_address_bm47);
wire [8:0] memory_commands_bank28_p0_address_bm60 = (memory_commands_bank28_p0_address_enc2_14 ? memory_commands_bank28_p0_address_bm50 : memory_commands_bank28_p0_address_bm49);
wire [8:0] memory_commands_bank28_p0_address_bm61 = (memory_commands_bank28_p0_address_enc2_14 ? memory_commands_bank28_p0_address_bm52 : memory_commands_bank28_p0_address_bm51);
wire [8:0] memory_commands_bank28_p0_address_bm62 = (memory_commands_bank28_p0_address_enc2_14 ? memory_commands_bank28_p0_address_bm54 : memory_commands_bank28_p0_address_bm53);
wire [8:0] memory_commands_bank28_p0_address_bm63 = (memory_commands_bank28_p0_address_enc2_14 ? memory_commands_bank28_p0_address_bm56 : memory_commands_bank28_p0_address_bm55);
wire [8:0] memory_commands_bank28_p0_address_bm64 = (memory_commands_bank28_p0_address_enc2_14 ? memory_commands_bank28_p0_address_bm58 : memory_commands_bank28_p0_address_bm57);
wire [8:0] memory_commands_bank28_p0_address_bm65 = (memory_commands_bank28_p0_address_enc3_19 ? memory_commands_bank28_p0_address_bm61 : memory_commands_bank28_p0_address_bm60);
wire [8:0] memory_commands_bank28_p0_address_bm66 = (memory_commands_bank28_p0_address_enc3_19 ? memory_commands_bank28_p0_address_bm63 : memory_commands_bank28_p0_address_bm62);
wire [8:0] memory_commands_bank28_p0_address_bm67 = (memory_commands_bank28_p0_address_enc3_19 ? memory_commands_bank28_p0_address_bm59 : memory_commands_bank28_p0_address_bm64);
wire [8:0] memory_commands_bank28_p0_address_bm68 = (memory_commands_bank28_p0_address_enc4_23 ? memory_commands_bank28_p0_address_bm66 : memory_commands_bank28_p0_address_bm65);
wire [8:0] memory_commands_bank28_p0_address_bm69 = (memory_commands_bank28_p0_address_enc5_26 ? memory_commands_bank28_p0_address_bm67 : memory_commands_bank28_p0_address_bm68);
wire [0:0] memory_commands_bank28_p0_address_rv70 = (|{blk7_r0_c4_selected, blk7_r0_c5_selected, blk8_r0_c4_selected, blk8_r0_c5_selected, blk14_r0_c4_active, blk14_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_rv71 = (|{blk21_r0_c4_active, blk21_r0_c5_active, blk28_r0_c4_active, blk28_r0_c5_active, blk35_r0_c4_active, blk35_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_rv72 = (|{blk42_r0_c4_active, blk42_r0_c5_active, blk49_r0_c4_active, blk49_r0_c5_active, blk56_r0_c4_active, blk56_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_rv73 = (|{blk63_r0_c4_active, blk63_r0_c5_active, blk86_r0_c1_active, blk86_r0_c2_active, blk98_r0_c5_active, blk98_r0_c6_active});
wire [0:0] memory_commands_bank28_p0_address_rv74 = (|{blk155_r0_c4_selected, blk155_r0_c5_selected, blk156_r0_c4_selected, blk156_r0_c5_selected, blk162_r0_c4_active, blk162_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_rv75 = (|{blk169_r0_c4_active, blk169_r0_c5_active, blk176_r0_c4_active, blk176_r0_c5_active, blk183_r0_c4_active, blk183_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_rv76 = (|{blk190_r0_c4_active, blk190_r0_c5_active, blk197_r0_c4_active, blk197_r0_c5_active, blk204_r0_c4_active, blk204_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_address_rv78 = (|{memory_commands_bank28_p0_address_rv70, memory_commands_bank28_p0_address_rv71, memory_commands_bank28_p0_address_rv72, memory_commands_bank28_p0_address_rv73, memory_commands_bank28_p0_address_rv74, memory_commands_bank28_p0_address_rv75});
wire [0:0] memory_commands_bank28_p0_address_rv79 = (|{memory_commands_bank28_p0_address_rv76, memory_commands_bank28_p0_address_enc3_18});
wire [0:0] memory_commands_bank28_p0_address_rv80 = (|{memory_commands_bank28_p0_address_rv78, memory_commands_bank28_p0_address_rv79});
wire [8:0] memory_commands_bank28_p0_address_81_value = (memory_commands_bank28_p0_address_rv80 ? memory_commands_bank28_p0_address_bm69 : bank28_reset_p0_addr);
wire [0:0] memory_commands_bank28_p0_data_enc0_0 = (|{blk7_r0_c5_selected, blk8_r0_c5_selected, blk14_r0_c5_active, blk21_r0_c5_active, blk28_r0_c5_active, blk35_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc0_1 = (|{blk42_r0_c5_active, blk49_r0_c5_active, blk56_r0_c5_active, blk63_r0_c5_active, blk86_r0_c2_active, blk98_r0_c6_active});
wire [0:0] memory_commands_bank28_p0_data_enc0_2 = (|{blk155_r0_c5_selected, blk156_r0_c5_selected, blk162_r0_c5_active, blk169_r0_c5_active, blk176_r0_c5_active, blk183_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc0_3 = (|{blk190_r0_c5_active, blk197_r0_c5_active, blk204_r0_c5_active, blk211_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc0_4 = (|{memory_commands_bank28_p0_data_enc0_0, memory_commands_bank28_p0_data_enc0_1, memory_commands_bank28_p0_data_enc0_2, memory_commands_bank28_p0_data_enc0_3});
wire [0:0] memory_commands_bank28_p0_data_enc1_5 = (|{blk8_r0_c4_selected, blk8_r0_c5_selected, blk21_r0_c4_active, blk21_r0_c5_active, blk35_r0_c4_active, blk35_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc1_6 = (|{blk49_r0_c4_active, blk49_r0_c5_active, blk63_r0_c4_active, blk63_r0_c5_active, blk98_r0_c5_active, blk98_r0_c6_active});
wire [0:0] memory_commands_bank28_p0_data_enc1_7 = (|{blk156_r0_c4_selected, blk156_r0_c5_selected, blk169_r0_c4_active, blk169_r0_c5_active, blk183_r0_c4_active, blk183_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc1_8 = (|{blk197_r0_c4_active, blk197_r0_c5_active, blk211_r0_c4_active, blk211_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc1_9 = (|{memory_commands_bank28_p0_data_enc1_5, memory_commands_bank28_p0_data_enc1_6, memory_commands_bank28_p0_data_enc1_7, memory_commands_bank28_p0_data_enc1_8});
wire [0:0] memory_commands_bank28_p0_data_enc2_10 = (|{blk14_r0_c4_active, blk14_r0_c5_active, blk21_r0_c4_active, blk21_r0_c5_active, blk42_r0_c4_active, blk42_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc2_11 = (|{blk49_r0_c4_active, blk49_r0_c5_active, blk86_r0_c1_active, blk86_r0_c2_active, blk98_r0_c5_active, blk98_r0_c6_active});
wire [0:0] memory_commands_bank28_p0_data_enc2_12 = (|{blk162_r0_c4_active, blk162_r0_c5_active, blk169_r0_c4_active, blk169_r0_c5_active, blk190_r0_c4_active, blk190_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc2_13 = (|{blk197_r0_c4_active, blk197_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc2_14 = (|{memory_commands_bank28_p0_data_enc2_10, memory_commands_bank28_p0_data_enc2_11, memory_commands_bank28_p0_data_enc2_12, memory_commands_bank28_p0_data_enc2_13});
wire [0:0] memory_commands_bank28_p0_data_enc3_15 = (|{blk28_r0_c4_active, blk28_r0_c5_active, blk35_r0_c4_active, blk35_r0_c5_active, blk42_r0_c4_active, blk42_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc3_16 = (|{blk49_r0_c4_active, blk49_r0_c5_active, blk155_r0_c4_selected, blk155_r0_c5_selected, blk156_r0_c4_selected, blk156_r0_c5_selected});
wire [0:0] memory_commands_bank28_p0_data_enc3_17 = (|{blk162_r0_c4_active, blk162_r0_c5_active, blk169_r0_c4_active, blk169_r0_c5_active, blk204_r0_c4_active, blk204_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc3_18 = (|{blk211_r0_c4_active, blk211_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc3_19 = (|{memory_commands_bank28_p0_data_enc3_15, memory_commands_bank28_p0_data_enc3_16, memory_commands_bank28_p0_data_enc3_17, memory_commands_bank28_p0_data_enc3_18});
wire [0:0] memory_commands_bank28_p0_data_enc4_20 = (|{blk56_r0_c4_active, blk56_r0_c5_active, blk63_r0_c4_active, blk63_r0_c5_active, blk86_r0_c1_active, blk86_r0_c2_active});
wire [0:0] memory_commands_bank28_p0_data_enc4_21 = (|{blk98_r0_c5_active, blk98_r0_c6_active, blk155_r0_c4_selected, blk155_r0_c5_selected, blk156_r0_c4_selected, blk156_r0_c5_selected});
wire [0:0] memory_commands_bank28_p0_data_enc4_22 = (|{blk162_r0_c4_active, blk162_r0_c5_active, blk169_r0_c4_active, blk169_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc4_23 = (|{memory_commands_bank28_p0_data_enc4_20, memory_commands_bank28_p0_data_enc4_21, memory_commands_bank28_p0_data_enc4_22});
wire [0:0] memory_commands_bank28_p0_data_enc5_24 = (|{blk176_r0_c4_active, blk176_r0_c5_active, blk183_r0_c4_active, blk183_r0_c5_active, blk190_r0_c4_active, blk190_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc5_25 = (|{blk197_r0_c4_active, blk197_r0_c5_active, blk204_r0_c4_active, blk204_r0_c5_active, blk211_r0_c4_active, blk211_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_enc5_26 = (|{memory_commands_bank28_p0_data_enc5_24, memory_commands_bank28_p0_data_enc5_25});
wire [31:0] memory_commands_bank28_p0_data_bm27 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b7_c5_s0_use_e5_exclude_c5_s0 : direct_out_b7_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm28 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b8_c5_s0_use_e5_exclude_c5_s0 : direct_out_b8_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm29 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b14_c5_s0_use_e5_exclude_c5_s0 : direct_out_b14_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm30 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b21_c5_s0_use_e5_exclude_c5_s0 : direct_out_b21_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm31 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b28_c5_s0_use_e5_exclude_c5_s0 : direct_out_b28_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm32 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b35_c5_s0_use_e5_exclude_c5_s0 : direct_out_b35_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm33 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b42_c5_s0_use_e5_exclude_c5_s0 : direct_out_b42_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm34 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b49_c5_s0_use_e5_exclude_c5_s0 : direct_out_b49_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm35 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b56_c5_s0_use_e5_exclude_c5_s0 : direct_out_b56_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm36 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b63_c5_s0_use_e5_exclude_c5_s0 : direct_out_b63_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm37 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b86_c2_s0_use_e2_exclude_c2_s0 : direct_out_b86_c1_s0_use_e1_exclude_c1_s0);
wire [31:0] memory_commands_bank28_p0_data_bm38 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b98_c6_s0_use_e6_exclude_c6_s0 : direct_out_b98_c5_s0_use_e5_exclude_c5_s0);
wire [31:0] memory_commands_bank28_p0_data_bm39 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b155_c5_s0_use_e5_exclude_c5_s0 : direct_out_b155_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm40 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b156_c5_s0_use_e5_exclude_c5_s0 : direct_out_b156_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm41 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b162_c5_s0_use_e5_exclude_c5_s0 : direct_out_b162_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm42 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b169_c5_s0_use_e5_exclude_c5_s0 : direct_out_b169_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm43 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b176_c5_s0_use_e5_exclude_c5_s0 : direct_out_b176_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm44 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b183_c5_s0_use_e5_exclude_c5_s0 : direct_out_b183_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm45 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b190_c5_s0_use_e5_exclude_c5_s0 : direct_out_b190_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm46 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b197_c5_s0_use_e5_exclude_c5_s0 : direct_out_b197_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm47 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b204_c5_s0_use_e5_exclude_c5_s0 : direct_out_b204_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm48 = (memory_commands_bank28_p0_data_enc0_4 ? direct_out_b211_c5_s0_use_e5_exclude_c5_s0 : direct_out_b211_c4_s0_use_e4_exclude_c4_s0);
wire [31:0] memory_commands_bank28_p0_data_bm49 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm28 : memory_commands_bank28_p0_data_bm27);
wire [31:0] memory_commands_bank28_p0_data_bm50 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm30 : memory_commands_bank28_p0_data_bm29);
wire [31:0] memory_commands_bank28_p0_data_bm51 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm32 : memory_commands_bank28_p0_data_bm31);
wire [31:0] memory_commands_bank28_p0_data_bm52 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm34 : memory_commands_bank28_p0_data_bm33);
wire [31:0] memory_commands_bank28_p0_data_bm53 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm36 : memory_commands_bank28_p0_data_bm35);
wire [31:0] memory_commands_bank28_p0_data_bm54 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm38 : memory_commands_bank28_p0_data_bm37);
wire [31:0] memory_commands_bank28_p0_data_bm55 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm40 : memory_commands_bank28_p0_data_bm39);
wire [31:0] memory_commands_bank28_p0_data_bm56 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm42 : memory_commands_bank28_p0_data_bm41);
wire [31:0] memory_commands_bank28_p0_data_bm57 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm44 : memory_commands_bank28_p0_data_bm43);
wire [31:0] memory_commands_bank28_p0_data_bm58 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm46 : memory_commands_bank28_p0_data_bm45);
wire [31:0] memory_commands_bank28_p0_data_bm59 = (memory_commands_bank28_p0_data_enc1_9 ? memory_commands_bank28_p0_data_bm48 : memory_commands_bank28_p0_data_bm47);
wire [31:0] memory_commands_bank28_p0_data_bm60 = (memory_commands_bank28_p0_data_enc2_14 ? memory_commands_bank28_p0_data_bm50 : memory_commands_bank28_p0_data_bm49);
wire [31:0] memory_commands_bank28_p0_data_bm61 = (memory_commands_bank28_p0_data_enc2_14 ? memory_commands_bank28_p0_data_bm52 : memory_commands_bank28_p0_data_bm51);
wire [31:0] memory_commands_bank28_p0_data_bm62 = (memory_commands_bank28_p0_data_enc2_14 ? memory_commands_bank28_p0_data_bm54 : memory_commands_bank28_p0_data_bm53);
wire [31:0] memory_commands_bank28_p0_data_bm63 = (memory_commands_bank28_p0_data_enc2_14 ? memory_commands_bank28_p0_data_bm56 : memory_commands_bank28_p0_data_bm55);
wire [31:0] memory_commands_bank28_p0_data_bm64 = (memory_commands_bank28_p0_data_enc2_14 ? memory_commands_bank28_p0_data_bm58 : memory_commands_bank28_p0_data_bm57);
wire [31:0] memory_commands_bank28_p0_data_bm65 = (memory_commands_bank28_p0_data_enc3_19 ? memory_commands_bank28_p0_data_bm61 : memory_commands_bank28_p0_data_bm60);
wire [31:0] memory_commands_bank28_p0_data_bm66 = (memory_commands_bank28_p0_data_enc3_19 ? memory_commands_bank28_p0_data_bm63 : memory_commands_bank28_p0_data_bm62);
wire [31:0] memory_commands_bank28_p0_data_bm67 = (memory_commands_bank28_p0_data_enc3_19 ? memory_commands_bank28_p0_data_bm59 : memory_commands_bank28_p0_data_bm64);
wire [31:0] memory_commands_bank28_p0_data_bm68 = (memory_commands_bank28_p0_data_enc4_23 ? memory_commands_bank28_p0_data_bm66 : memory_commands_bank28_p0_data_bm65);
wire [31:0] memory_commands_bank28_p0_data_bm69 = (memory_commands_bank28_p0_data_enc5_26 ? memory_commands_bank28_p0_data_bm67 : memory_commands_bank28_p0_data_bm68);
wire [0:0] memory_commands_bank28_p0_data_rv70 = (|{blk7_r0_c4_selected, blk7_r0_c5_selected, blk8_r0_c4_selected, blk8_r0_c5_selected, blk14_r0_c4_active, blk14_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_rv71 = (|{blk21_r0_c4_active, blk21_r0_c5_active, blk28_r0_c4_active, blk28_r0_c5_active, blk35_r0_c4_active, blk35_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_rv72 = (|{blk42_r0_c4_active, blk42_r0_c5_active, blk49_r0_c4_active, blk49_r0_c5_active, blk56_r0_c4_active, blk56_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_rv73 = (|{blk63_r0_c4_active, blk63_r0_c5_active, blk86_r0_c1_active, blk86_r0_c2_active, blk98_r0_c5_active, blk98_r0_c6_active});
wire [0:0] memory_commands_bank28_p0_data_rv74 = (|{blk155_r0_c4_selected, blk155_r0_c5_selected, blk156_r0_c4_selected, blk156_r0_c5_selected, blk162_r0_c4_active, blk162_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_rv75 = (|{blk169_r0_c4_active, blk169_r0_c5_active, blk176_r0_c4_active, blk176_r0_c5_active, blk183_r0_c4_active, blk183_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_rv76 = (|{blk190_r0_c4_active, blk190_r0_c5_active, blk197_r0_c4_active, blk197_r0_c5_active, blk204_r0_c4_active, blk204_r0_c5_active});
wire [0:0] memory_commands_bank28_p0_data_rv78 = (|{memory_commands_bank28_p0_data_rv70, memory_commands_bank28_p0_data_rv71, memory_commands_bank28_p0_data_rv72, memory_commands_bank28_p0_data_rv73, memory_commands_bank28_p0_data_rv74, memory_commands_bank28_p0_data_rv75});
wire [0:0] memory_commands_bank28_p0_data_rv79 = (|{memory_commands_bank28_p0_data_rv76, memory_commands_bank28_p0_data_enc3_18});
wire [0:0] memory_commands_bank28_p0_data_rv80 = (|{memory_commands_bank28_p0_data_rv78, memory_commands_bank28_p0_data_rv79});
wire [31:0] memory_commands_bank28_p0_data_81_value = (memory_commands_bank28_p0_data_rv80 ? memory_commands_bank28_p0_data_bm69 : 32'd0);
wire [0:0] memory_commands_bank28_p0_en = ((((((((((((((((((((((((((((((((((((((((((((memory_commands_blk7_c4_s2_bank28_en | memory_commands_blk7_c5_s1_bank28_en) | memory_commands_blk8_c4_s2_bank28_en) | memory_commands_blk8_c5_s1_bank28_en) | memory_commands_blk14_c4_s2_bank28_en) | memory_commands_blk14_c5_s1_bank28_en) | memory_commands_blk21_c4_s2_bank28_en) | memory_commands_blk21_c5_s1_bank28_en) | memory_commands_blk28_c4_s2_bank28_en) | memory_commands_blk28_c5_s1_bank28_en) | memory_commands_blk35_c4_s2_bank28_en) | memory_commands_blk35_c5_s1_bank28_en) | memory_commands_blk42_c4_s2_bank28_en) | memory_commands_blk42_c5_s1_bank28_en) | memory_commands_blk49_c4_s2_bank28_en) | memory_commands_blk49_c5_s1_bank28_en) | memory_commands_blk56_c4_s2_bank28_en) | memory_commands_blk56_c5_s1_bank28_en) | memory_commands_blk63_c4_s2_bank28_en) | memory_commands_blk63_c5_s1_bank28_en) | memory_commands_blk86_c1_s2_bank28_en) | memory_commands_blk86_c2_s1_bank28_en) | memory_commands_blk98_c5_s2_bank28_en) | memory_commands_blk98_c6_s1_bank28_en) | memory_commands_blk155_c4_s2_bank28_en) | memory_commands_blk155_c5_s1_bank28_en) | memory_commands_blk156_c4_s2_bank28_en) | memory_commands_blk156_c5_s1_bank28_en) | memory_commands_blk162_c4_s2_bank28_en) | memory_commands_blk162_c5_s1_bank28_en) | memory_commands_blk169_c4_s2_bank28_en) | memory_commands_blk169_c5_s1_bank28_en) | memory_commands_blk176_c4_s2_bank28_en) | memory_commands_blk176_c5_s1_bank28_en) | memory_commands_blk183_c4_s2_bank28_en) | memory_commands_blk183_c5_s1_bank28_en) | memory_commands_blk190_c4_s2_bank28_en) | memory_commands_blk190_c5_s1_bank28_en) | memory_commands_blk197_c4_s2_bank28_en) | memory_commands_blk197_c5_s1_bank28_en) | memory_commands_blk204_c4_s2_bank28_en) | memory_commands_blk204_c5_s1_bank28_en) | memory_commands_blk211_c4_s2_bank28_en) | memory_commands_blk211_c5_s1_bank28_en) | bank28_reset_p0_en);
wire [0:0] memory_commands_bank28_p1_address_enc0_0 = (|{blk7_r0_c3_selected, blk8_r0_c3_selected, blk14_r0_c4_active, blk21_r0_c4_active, blk28_r0_c4_active, blk35_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc0_1 = (|{blk42_r0_c4_active, blk49_r0_c4_active, blk56_r0_c4_active, blk63_r0_c4_active, blk86_r0_c1_active, blk98_r0_c5_active});
wire [0:0] memory_commands_bank28_p1_address_enc0_2 = (|{blk155_r0_c3_selected, blk156_r0_c3_selected, blk162_r0_c4_active, blk169_r0_c4_active, blk176_r0_c4_active, blk183_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc0_3 = (|{blk190_r0_c4_active, blk197_r0_c4_active, blk204_r0_c4_active, blk211_r0_c4_active, blk218_r0_c2_active});
wire [0:0] memory_commands_bank28_p1_address_enc0_4 = (|{memory_commands_bank28_p1_address_enc0_0, memory_commands_bank28_p1_address_enc0_1, memory_commands_bank28_p1_address_enc0_2, memory_commands_bank28_p1_address_enc0_3});
wire [0:0] memory_commands_bank28_p1_address_enc1_5 = (|{blk8_r0_c4_selected, blk8_r0_c3_selected, blk21_r0_c3_active, blk21_r0_c4_active, blk35_r0_c3_active, blk35_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc1_6 = (|{blk49_r0_c3_active, blk49_r0_c4_active, blk63_r0_c3_active, blk63_r0_c4_active, blk98_r0_c4_active, blk98_r0_c5_active});
wire [0:0] memory_commands_bank28_p1_address_enc1_7 = (|{blk156_r0_c4_selected, blk156_r0_c3_selected, blk169_r0_c3_active, blk169_r0_c4_active, blk183_r0_c3_active, blk183_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc1_8 = (|{blk197_r0_c3_active, blk197_r0_c4_active, blk211_r0_c3_active, blk211_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc1_9 = (|{memory_commands_bank28_p1_address_enc1_5, memory_commands_bank28_p1_address_enc1_6, memory_commands_bank28_p1_address_enc1_7, memory_commands_bank28_p1_address_enc1_8});
wire [0:0] memory_commands_bank28_p1_address_enc2_10 = (|{blk14_r0_c3_active, blk14_r0_c4_active, blk21_r0_c3_active, blk21_r0_c4_active, blk42_r0_c3_active, blk42_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc2_11 = (|{blk49_r0_c3_active, blk49_r0_c4_active, blk86_r0_c0_active, blk86_r0_c1_active, blk98_r0_c4_active, blk98_r0_c5_active});
wire [0:0] memory_commands_bank28_p1_address_enc2_12 = (|{blk162_r0_c3_active, blk162_r0_c4_active, blk169_r0_c3_active, blk169_r0_c4_active, blk190_r0_c3_active, blk190_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc2_13 = (|{blk197_r0_c3_active, blk197_r0_c4_active, blk218_r0_c1_active, blk218_r0_c2_active});
wire [0:0] memory_commands_bank28_p1_address_enc2_14 = (|{memory_commands_bank28_p1_address_enc2_10, memory_commands_bank28_p1_address_enc2_11, memory_commands_bank28_p1_address_enc2_12, memory_commands_bank28_p1_address_enc2_13});
wire [0:0] memory_commands_bank28_p1_address_enc3_15 = (|{blk28_r0_c3_active, blk28_r0_c4_active, blk35_r0_c3_active, blk35_r0_c4_active, blk42_r0_c3_active, blk42_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc3_16 = (|{blk49_r0_c3_active, blk49_r0_c4_active, blk155_r0_c4_selected, blk155_r0_c3_selected, blk156_r0_c4_selected, blk156_r0_c3_selected});
wire [0:0] memory_commands_bank28_p1_address_enc3_17 = (|{blk162_r0_c3_active, blk162_r0_c4_active, blk169_r0_c3_active, blk169_r0_c4_active, blk204_r0_c3_active, blk204_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc3_18 = (|{blk211_r0_c3_active, blk211_r0_c4_active, blk218_r0_c1_active, blk218_r0_c2_active});
wire [0:0] memory_commands_bank28_p1_address_enc3_19 = (|{memory_commands_bank28_p1_address_enc3_15, memory_commands_bank28_p1_address_enc3_16, memory_commands_bank28_p1_address_enc3_17, memory_commands_bank28_p1_address_enc3_18});
wire [0:0] memory_commands_bank28_p1_address_enc4_20 = (|{blk56_r0_c3_active, blk56_r0_c4_active, blk63_r0_c3_active, blk63_r0_c4_active, blk86_r0_c0_active, blk86_r0_c1_active});
wire [0:0] memory_commands_bank28_p1_address_enc4_21 = (|{blk98_r0_c4_active, blk98_r0_c5_active, blk155_r0_c4_selected, blk155_r0_c3_selected, blk156_r0_c4_selected, blk156_r0_c3_selected});
wire [0:0] memory_commands_bank28_p1_address_enc4_22 = (|{blk162_r0_c3_active, blk162_r0_c4_active, blk169_r0_c3_active, blk169_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc4_23 = (|{memory_commands_bank28_p1_address_enc4_20, memory_commands_bank28_p1_address_enc4_21, memory_commands_bank28_p1_address_enc4_22});
wire [0:0] memory_commands_bank28_p1_address_enc5_24 = (|{blk176_r0_c3_active, blk176_r0_c4_active, blk183_r0_c3_active, blk183_r0_c4_active, blk190_r0_c3_active, blk190_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc5_25 = (|{blk197_r0_c3_active, blk197_r0_c4_active, blk204_r0_c3_active, blk204_r0_c4_active, blk211_r0_c3_active, blk211_r0_c4_active});
wire [0:0] memory_commands_bank28_p1_address_enc5_26 = (|{blk218_r0_c1_active, blk218_r0_c2_active});
wire [0:0] memory_commands_bank28_p1_address_enc5_27 = (|{memory_commands_bank28_p1_address_enc5_24, memory_commands_bank28_p1_address_enc5_25, memory_commands_bank28_p1_address_enc5_26});
wire [8:0] memory_commands_bank28_p1_address_bm28 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk7_c3_s0_bank28_addr : memory_commands_blk7_c4_s4_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm29 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk8_c3_s0_bank28_addr : memory_commands_blk8_c4_s4_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm30 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk14_c4_s3_bank28_addr : memory_commands_blk14_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm31 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk21_c4_s3_bank28_addr : memory_commands_blk21_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm32 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk28_c4_s3_bank28_addr : memory_commands_blk28_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm33 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk35_c4_s3_bank28_addr : memory_commands_blk35_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm34 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk42_c4_s3_bank28_addr : memory_commands_blk42_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm35 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk49_c4_s3_bank28_addr : memory_commands_blk49_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm36 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk56_c4_s3_bank28_addr : memory_commands_blk56_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm37 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk63_c4_s3_bank28_addr : memory_commands_blk63_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm38 = (memory_commands_bank28_p1_address_enc0_4 ? 9'd269 : 9'd268);
wire [8:0] memory_commands_bank28_p1_address_bm39 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk98_c5_s3_bank28_addr : memory_commands_blk98_c4_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm40 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk155_c3_s0_bank28_addr : memory_commands_blk155_c4_s4_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm41 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk156_c3_s0_bank28_addr : memory_commands_blk156_c4_s4_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm42 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk162_c4_s3_bank28_addr : memory_commands_blk162_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm43 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk169_c4_s3_bank28_addr : memory_commands_blk169_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm44 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk176_c4_s3_bank28_addr : memory_commands_blk176_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm45 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk183_c4_s3_bank28_addr : memory_commands_blk183_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm46 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk190_c4_s3_bank28_addr : memory_commands_blk190_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm47 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk197_c4_s3_bank28_addr : memory_commands_blk197_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm48 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk204_c4_s3_bank28_addr : memory_commands_blk204_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm49 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk211_c4_s3_bank28_addr : memory_commands_blk211_c3_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm50 = (memory_commands_bank28_p1_address_enc0_4 ? memory_commands_blk218_c2_s0_bank28_addr : memory_commands_blk218_c1_s0_bank28_addr);
wire [8:0] memory_commands_bank28_p1_address_bm51 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm29 : memory_commands_bank28_p1_address_bm28);
wire [8:0] memory_commands_bank28_p1_address_bm52 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm31 : memory_commands_bank28_p1_address_bm30);
wire [8:0] memory_commands_bank28_p1_address_bm53 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm33 : memory_commands_bank28_p1_address_bm32);
wire [8:0] memory_commands_bank28_p1_address_bm54 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm35 : memory_commands_bank28_p1_address_bm34);
wire [8:0] memory_commands_bank28_p1_address_bm55 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm37 : memory_commands_bank28_p1_address_bm36);
wire [8:0] memory_commands_bank28_p1_address_bm56 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm39 : memory_commands_bank28_p1_address_bm38);
wire [8:0] memory_commands_bank28_p1_address_bm57 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm41 : memory_commands_bank28_p1_address_bm40);
wire [8:0] memory_commands_bank28_p1_address_bm58 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm43 : memory_commands_bank28_p1_address_bm42);
wire [8:0] memory_commands_bank28_p1_address_bm59 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm45 : memory_commands_bank28_p1_address_bm44);
wire [8:0] memory_commands_bank28_p1_address_bm60 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm47 : memory_commands_bank28_p1_address_bm46);
wire [8:0] memory_commands_bank28_p1_address_bm61 = (memory_commands_bank28_p1_address_enc1_9 ? memory_commands_bank28_p1_address_bm49 : memory_commands_bank28_p1_address_bm48);
wire [8:0] memory_commands_bank28_p1_address_bm62 = (memory_commands_bank28_p1_address_enc2_14 ? memory_commands_bank28_p1_address_bm52 : memory_commands_bank28_p1_address_bm51);
wire [8:0] memory_commands_bank28_p1_address_bm63 = (memory_commands_bank28_p1_address_enc2_14 ? memory_commands_bank28_p1_address_bm54 : memory_commands_bank28_p1_address_bm53);
wire [8:0] memory_commands_bank28_p1_address_bm64 = (memory_commands_bank28_p1_address_enc2_14 ? memory_commands_bank28_p1_address_bm56 : memory_commands_bank28_p1_address_bm55);
wire [8:0] memory_commands_bank28_p1_address_bm65 = (memory_commands_bank28_p1_address_enc2_14 ? memory_commands_bank28_p1_address_bm58 : memory_commands_bank28_p1_address_bm57);
wire [8:0] memory_commands_bank28_p1_address_bm66 = (memory_commands_bank28_p1_address_enc2_14 ? memory_commands_bank28_p1_address_bm60 : memory_commands_bank28_p1_address_bm59);
wire [8:0] memory_commands_bank28_p1_address_bm67 = (memory_commands_bank28_p1_address_enc2_14 ? memory_commands_bank28_p1_address_bm50 : memory_commands_bank28_p1_address_bm61);
wire [8:0] memory_commands_bank28_p1_address_bm68 = (memory_commands_bank28_p1_address_enc3_19 ? memory_commands_bank28_p1_address_bm63 : memory_commands_bank28_p1_address_bm62);
wire [8:0] memory_commands_bank28_p1_address_bm69 = (memory_commands_bank28_p1_address_enc3_19 ? memory_commands_bank28_p1_address_bm65 : memory_commands_bank28_p1_address_bm64);
wire [8:0] memory_commands_bank28_p1_address_bm70 = (memory_commands_bank28_p1_address_enc3_19 ? memory_commands_bank28_p1_address_bm67 : memory_commands_bank28_p1_address_bm66);
wire [8:0] memory_commands_bank28_p1_address_bm71 = (memory_commands_bank28_p1_address_enc4_23 ? memory_commands_bank28_p1_address_bm69 : memory_commands_bank28_p1_address_bm68);
wire [8:0] memory_commands_bank28_p1_address_bm72 = (memory_commands_bank28_p1_address_enc5_27 ? memory_commands_bank28_p1_address_bm70 : memory_commands_bank28_p1_address_bm71);
wire [0:0] memory_commands_bank28_p1_en = (((((((((((((((((((((((((((((((((((((((((((((memory_commands_blk7_c4_s4_bank28_en | memory_commands_blk7_c3_s0_bank28_en) | memory_commands_blk8_c4_s4_bank28_en) | memory_commands_blk8_c3_s0_bank28_en) | memory_commands_blk14_c3_s0_bank28_en) | memory_commands_blk14_c4_s3_bank28_en) | memory_commands_blk21_c3_s0_bank28_en) | memory_commands_blk21_c4_s3_bank28_en) | memory_commands_blk28_c3_s0_bank28_en) | memory_commands_blk28_c4_s3_bank28_en) | memory_commands_blk35_c3_s0_bank28_en) | memory_commands_blk35_c4_s3_bank28_en) | memory_commands_blk42_c3_s0_bank28_en) | memory_commands_blk42_c4_s3_bank28_en) | memory_commands_blk49_c3_s0_bank28_en) | memory_commands_blk49_c4_s3_bank28_en) | memory_commands_blk56_c3_s0_bank28_en) | memory_commands_blk56_c4_s3_bank28_en) | memory_commands_blk63_c3_s0_bank28_en) | memory_commands_blk63_c4_s3_bank28_en) | memory_commands_blk86_c0_s0_bank28_en) | memory_commands_blk86_c1_s3_bank28_en) | memory_commands_blk98_c4_s0_bank28_en) | memory_commands_blk98_c5_s3_bank28_en) | memory_commands_blk155_c4_s4_bank28_en) | memory_commands_blk155_c3_s0_bank28_en) | memory_commands_blk156_c4_s4_bank28_en) | memory_commands_blk156_c3_s0_bank28_en) | memory_commands_blk162_c3_s0_bank28_en) | memory_commands_blk162_c4_s3_bank28_en) | memory_commands_blk169_c3_s0_bank28_en) | memory_commands_blk169_c4_s3_bank28_en) | memory_commands_blk176_c3_s0_bank28_en) | memory_commands_blk176_c4_s3_bank28_en) | memory_commands_blk183_c3_s0_bank28_en) | memory_commands_blk183_c4_s3_bank28_en) | memory_commands_blk190_c3_s0_bank28_en) | memory_commands_blk190_c4_s3_bank28_en) | memory_commands_blk197_c3_s0_bank28_en) | memory_commands_blk197_c4_s3_bank28_en) | memory_commands_blk204_c3_s0_bank28_en) | memory_commands_blk204_c4_s3_bank28_en) | memory_commands_blk211_c3_s0_bank28_en) | memory_commands_blk211_c4_s3_bank28_en) | memory_commands_blk218_c1_s0_bank28_en) | memory_commands_blk218_c2_s0_bank28_en);
wire [2:0] memory_commands_bank41_p0_address_0_value = (blk0_r0_c0_active ? memory_commands_blk0_c0_s1_bank41_addr : memory_commands_blk0_c1_s0_bank41_addr);
wire [0:0] memory_commands_bank41_p0_address_0_valid = (blk0_r0_c0_active | blk0_r0_c1_active);
wire [2:0] memory_commands_bank41_p0_address_1_value = (blk0_r0_c2_active ? memory_commands_blk0_c2_s0_bank41_addr : memory_commands_blk0_c3_s0_bank41_addr);
wire [0:0] memory_commands_bank41_p0_address_1_valid = (blk0_r0_c2_active | blk0_r0_c3_active);
wire [2:0] memory_commands_bank41_p0_address_2_value = (blk0_r0_c4_active ? memory_commands_blk0_c4_s0_bank41_addr : memory_commands_blk0_c5_s0_bank41_addr);
wire [0:0] memory_commands_bank41_p0_address_2_valid = (blk0_r0_c4_active | blk0_r0_c5_active);
wire [2:0] memory_commands_bank41_p0_address_3_value = (memory_commands_bank41_p0_address_0_valid ? memory_commands_bank41_p0_address_0_value : memory_commands_bank41_p0_address_1_value);
wire [0:0] memory_commands_bank41_p0_address_3_valid = (memory_commands_bank41_p0_address_0_valid | memory_commands_bank41_p0_address_1_valid);
wire [2:0] memory_commands_bank41_p0_address_4_value = (memory_commands_bank41_p0_address_2_valid ? memory_commands_bank41_p0_address_2_value : rr_f1_i0_bank_41_p0_addr);
wire [2:0] memory_commands_bank41_p0_address_5_value = (memory_commands_bank41_p0_address_3_valid ? memory_commands_bank41_p0_address_3_value : memory_commands_bank41_p0_address_4_value);
wire [15:0] memory_commands_bank41_p0_data_0_value = (blk0_r0_c0_active ? mem_store_b0_c0_s1_wdata : mem_store_b0_c1_s0_wdata);
wire [0:0] memory_commands_bank41_p0_data_0_valid = (blk0_r0_c0_active | blk0_r0_c1_active);
wire [15:0] memory_commands_bank41_p0_data_1_value = (blk0_r0_c2_active ? mem_store_b0_c2_s0_wdata : mem_store_b0_c3_s0_wdata);
wire [0:0] memory_commands_bank41_p0_data_1_valid = (blk0_r0_c2_active | blk0_r0_c3_active);
wire [15:0] memory_commands_bank41_p0_data_2_value = (blk0_r0_c4_active ? mem_store_b0_c4_s0_wdata : mem_store_b0_c5_s0_wdata);
wire [0:0] memory_commands_bank41_p0_data_2_valid = (blk0_r0_c4_active | blk0_r0_c5_active);
wire [15:0] memory_commands_bank41_p0_data_3_value = (memory_commands_bank41_p0_data_0_valid ? memory_commands_bank41_p0_data_0_value : memory_commands_bank41_p0_data_1_value);
wire [0:0] memory_commands_bank41_p0_data_3_valid = (memory_commands_bank41_p0_data_0_valid | memory_commands_bank41_p0_data_1_valid);
wire [15:0] memory_commands_bank41_p0_data_4_value = (memory_commands_bank41_p0_data_2_valid ? memory_commands_bank41_p0_data_2_value : rr_f1_i0_bank_41_p0_wdata);
wire [15:0] memory_commands_bank41_p0_data_5_value = (memory_commands_bank41_p0_data_3_valid ? memory_commands_bank41_p0_data_3_value : memory_commands_bank41_p0_data_4_value);
wire [0:0] memory_commands_bank41_p0_en = ((((((memory_commands_blk0_c0_s1_bank41_en | memory_commands_blk0_c1_s0_bank41_en) | memory_commands_blk0_c2_s0_bank41_en) | memory_commands_blk0_c3_s0_bank41_en) | memory_commands_blk0_c4_s0_bank41_en) | memory_commands_blk0_c5_s0_bank41_en) | memory_commands_operator0_m41_p0_b41_p0_en);
assign bank_28_p0_en = memory_commands_bank28_p0_en;
assign bank_28_p0_addr = memory_commands_bank28_p0_address_81_value;
assign bank_28_p0_wdata = memory_commands_bank28_p0_data_81_value;
assign bank_28_p1_en = memory_commands_bank28_p1_en;
assign bank_28_p1_addr = memory_commands_bank28_p1_address_bm72;
assign bank_39_p1_en = memory_commands_blk218_c0_s1_bank39_en;
assign bank_41_p0_en = memory_commands_bank41_p0_en;
assign bank_41_p0_addr = memory_commands_bank41_p0_address_5_value;
assign bank_41_p0_wdata = memory_commands_bank41_p0_data_5_value;
assign bank_41_p1_en = memory_commands_operator1_m41_p1_b41_p1_en;
assign bank_41_p1_addr = rr_f1_i1_bank_41_p1_addr;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
wire bank_28_p0_command_conflict_n0 = (((((((((bank28_reset_p0_en) && (((bank28_reset_p0_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((32'd0) !== bank_28_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk7_c4_s2_bank28_en) && (((memory_commands_blk7_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b7_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk7_c5_s1_bank28_en) && (((memory_commands_blk7_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b7_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk8_c4_s2_bank28_en) && (((memory_commands_blk8_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b8_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk8_c5_s1_bank28_en) && (((memory_commands_blk8_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b8_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk14_c4_s2_bank28_en) && (((memory_commands_blk14_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b14_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk14_c5_s1_bank28_en) && (((memory_commands_blk14_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b14_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk21_c4_s2_bank28_en) && (((memory_commands_blk21_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b21_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))))) | ((((((((memory_commands_blk21_c5_s1_bank28_en) && (((memory_commands_blk21_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b21_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk28_c4_s2_bank28_en) && (((memory_commands_blk28_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b28_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk28_c5_s1_bank28_en) && (((memory_commands_blk28_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b28_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk35_c4_s2_bank28_en) && (((memory_commands_blk35_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b35_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk35_c5_s1_bank28_en) && (((memory_commands_blk35_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b35_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk42_c4_s2_bank28_en) && (((memory_commands_blk42_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b42_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk42_c5_s1_bank28_en) && (((memory_commands_blk42_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b42_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk49_c4_s2_bank28_en) && (((memory_commands_blk49_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b49_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))))));
wire bank_28_p0_command_conflict_n1 = (((((((((memory_commands_blk49_c5_s1_bank28_en) && (((memory_commands_blk49_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b49_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk56_c4_s2_bank28_en) && (((memory_commands_blk56_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b56_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk56_c5_s1_bank28_en) && (((memory_commands_blk56_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b56_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk63_c4_s2_bank28_en) && (((memory_commands_blk63_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b63_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk63_c5_s1_bank28_en) && (((memory_commands_blk63_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b63_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk86_c1_s2_bank28_en) && (((memory_commands_blk86_c1_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b86_c1_s0_use_e1_exclude_c1_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk86_c2_s1_bank28_en) && (((memory_commands_blk86_c2_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b86_c2_s0_use_e2_exclude_c2_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk98_c5_s2_bank28_en) && (((memory_commands_blk98_c5_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b98_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))))) | ((((((((memory_commands_blk98_c6_s1_bank28_en) && (((memory_commands_blk98_c6_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b98_c6_s0_use_e6_exclude_c6_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk155_c4_s2_bank28_en) && (((memory_commands_blk155_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b155_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk155_c5_s1_bank28_en) && (((memory_commands_blk155_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b155_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk156_c4_s2_bank28_en) && (((memory_commands_blk156_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b156_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk156_c5_s1_bank28_en) && (((memory_commands_blk156_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b156_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk162_c4_s2_bank28_en) && (((memory_commands_blk162_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b162_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk162_c5_s1_bank28_en) && (((memory_commands_blk162_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b162_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk169_c4_s2_bank28_en) && (((memory_commands_blk169_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b169_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))))));
wire bank_28_p0_command_conflict_n2 = (((((((((memory_commands_blk169_c5_s1_bank28_en) && (((memory_commands_blk169_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b169_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk176_c4_s2_bank28_en) && (((memory_commands_blk176_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b176_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk176_c5_s1_bank28_en) && (((memory_commands_blk176_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b176_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk183_c4_s2_bank28_en) && (((memory_commands_blk183_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b183_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk183_c5_s1_bank28_en) && (((memory_commands_blk183_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b183_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk190_c4_s2_bank28_en) && (((memory_commands_blk190_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b190_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk190_c5_s1_bank28_en) && (((memory_commands_blk190_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b190_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk197_c4_s2_bank28_en) && (((memory_commands_blk197_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b197_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))))) | ((((((((memory_commands_blk197_c5_s1_bank28_en) && (((memory_commands_blk197_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b197_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk204_c4_s2_bank28_en) && (((memory_commands_blk204_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b204_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk204_c5_s1_bank28_en) && (((memory_commands_blk204_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b204_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk211_c4_s2_bank28_en) && (((memory_commands_blk211_c4_s2_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b211_c4_s0_use_e4_exclude_c4_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((memory_commands_blk211_c5_s1_bank28_en) && (((memory_commands_blk211_c5_s1_bank28_addr) !== bank_28_p0_addr) || ((1'b1) !== memory_commands_bank28_p0_en) || ((1'b1) && (((direct_out_b211_c5_s0_use_e5_exclude_c5_s0) !== bank_28_p0_wdata) || ((1'd1) !== 1'd1))))))));
wire bank_28_p1_command_conflict_n0 = ((((((((((blk7_r0_live) && (blk7_commit[3])) && ((((lreg_shared_w10_1_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk7_r0_live) && (blk7_commit[4])) && ((((direct_out_b7_c4_s3_use_e4_exclude_c4_s3) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk8_r0_live) && (blk8_commit[3])) && ((((lreg_shared_w10_1_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk8_r0_live) && (blk8_commit[4])) && ((((direct_out_b8_c4_s3_use_e4_exclude_c4_s3) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk14_r0_live) && (blk14_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk14_r0_live) && (blk14_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk21_r0_live) && (blk21_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk21_r0_live) && (blk21_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((((((((blk28_r0_live) && (blk28_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk28_r0_live) && (blk28_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk35_r0_live) && (blk35_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk35_r0_live) && (blk35_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk42_r0_live) && (blk42_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk42_r0_live) && (blk42_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk49_r0_live) && (blk49_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk49_r0_live) && (blk49_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))));
wire bank_28_p1_command_conflict_n1 = ((((((((((blk56_r0_live) && (blk56_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk56_r0_live) && (blk56_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk63_r0_live) && (blk63_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk63_r0_live) && (blk63_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk86_r0_live) && (blk86_commit[0])) && ((((9'd268) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk86_r0_live) && (blk86_commit[1])) && ((((9'd269) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk98_r0_live) && (blk98_commit[4])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk98_r0_live) && (blk98_commit[5])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((((((((blk155_r0_live) && (blk155_commit[3])) && ((((lreg_shared_w10_1_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk155_r0_live) && (blk155_commit[4])) && ((((direct_out_b155_c4_s3_use_e4_exclude_c4_s3) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk156_r0_live) && (blk156_commit[3])) && ((((lreg_shared_w10_1_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk156_r0_live) && (blk156_commit[4])) && ((((direct_out_b156_c4_s3_use_e4_exclude_c4_s3) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk162_r0_live) && (blk162_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk162_r0_live) && (blk162_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk169_r0_live) && (blk169_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk169_r0_live) && (blk169_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))));
wire bank_28_p1_command_conflict_n2 = ((((((((((blk176_r0_live) && (blk176_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk176_r0_live) && (blk176_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk183_r0_live) && (blk183_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk183_r0_live) && (blk183_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((((blk190_r0_live) && (blk190_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk190_r0_live) && (blk190_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk197_r0_live) && (blk197_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk197_r0_live) && (blk197_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))))) | (((((((((blk204_r0_live) && (blk204_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk204_r0_live) && (blk204_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))) | (((((blk211_r0_live) && (blk211_commit[3])) && ((((lreg_shared_w10_2_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk211_r0_live) && (blk211_commit[4])) && ((((lreg_shared_w10_3_val) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))) | (((((blk218_r0_live) && (blk218_commit[1])) && ((((lreg_b218_c0_s6_6) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))) | (((blk218_r0_live) && (blk218_commit[2])) && ((((lreg_b218_c0_s7_7) & 9'h1ff) !== bank_28_p1_addr) || ((1'b0) !== 1'd0) || ((1'b0) && (((32'sd0) !== 32'sd0))))))))));
always @(posedge clk) begin
    if (rst_n && ((((bank_28_p0_command_conflict_n0) | (bank_28_p0_command_conflict_n1))) | (bank_28_p0_command_conflict_n2)))
        $fatal(1, "local-memory bank 28 port 0 received conflicting scheduled commands");
    if (rst_n && ((((bank_28_p1_command_conflict_n0) | (bank_28_p1_command_conflict_n1))) | (bank_28_p1_command_conflict_n2)))
        $fatal(1, "local-memory bank 28 port 1 received conflicting scheduled commands");
    if (rst_n && ((((((((rr_f1_i0_bank_41_p0_en) && ((operator0_body_operator0_event0_s0))) && (((rr_f1_i0_bank_41_p0_addr) !== bank_41_p0_addr) || ((rr_f1_i0_bank_41_p0_we) !== memory_commands_bank41_p0_en) || ((rr_f1_i0_bank_41_p0_we) && (((rr_f1_i0_bank_41_p0_wdata) !== bank_41_p0_wdata) || ((rr_f1_i0_bank_41_p0_be) !== 1'd1))))) | ((memory_commands_blk0_c0_s1_bank41_en) && (((memory_commands_blk0_c0_s1_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((mem_store_b0_c0_s1_wdata) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk0_c1_s0_bank41_en) && (((memory_commands_blk0_c1_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((mem_store_b0_c1_s0_wdata) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk0_c2_s0_bank41_en) && (((memory_commands_blk0_c2_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((mem_store_b0_c2_s0_wdata) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk0_c3_s0_bank41_en) && (((memory_commands_blk0_c3_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((mem_store_b0_c3_s0_wdata) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk0_c4_s0_bank41_en) && (((memory_commands_blk0_c4_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((mem_store_b0_c4_s0_wdata) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk0_c5_s0_bank41_en) && (((memory_commands_blk0_c5_s0_bank41_addr) !== bank_41_p0_addr) || ((1'b1) !== memory_commands_bank41_p0_en) || ((1'b1) && (((mem_store_b0_c5_s0_wdata) !== bank_41_p0_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 41 port 0 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk2_commit[0])) begin
    if (siderix_stream_rx_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_rx_events, $unsigned((|endpoint16_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_rx_events, $unsigned((|endpoint16_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk5_commit[0])) begin
    if (siderix_stream_tx_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tx_events, $unsigned((|endpoint17_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tx_events, $unsigned((|endpoint17_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk7_commit[1])) begin
    if (siderix_stream_rx_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_rx_events, $unsigned((|endpoint16_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_rx_events, $unsigned((|endpoint16_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk8_commit[1])) begin
    if (siderix_stream_tx_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tx_events, $unsigned((|endpoint17_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tx_events, $unsigned((|endpoint17_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk10_commit[0])) begin
    if (siderix_stream_grid0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid0_events, $unsigned((|endpoint18_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid0_events, $unsigned((|endpoint18_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk15_commit[0])) begin
    if (siderix_stream_grid0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid0_events, $unsigned((|endpoint18_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid0_events, $unsigned((|endpoint18_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk17_commit[0])) begin
    if (siderix_stream_grid1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid1_events, $unsigned((|endpoint19_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid1_events, $unsigned((|endpoint19_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk22_commit[0])) begin
    if (siderix_stream_grid1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid1_events, $unsigned((|endpoint19_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid1_events, $unsigned((|endpoint19_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk24_commit[0])) begin
    if (siderix_stream_radio0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio0_events, $unsigned((|endpoint20_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio0_events, $unsigned((|endpoint20_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk29_commit[0])) begin
    if (siderix_stream_radio0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio0_events, $unsigned((|endpoint20_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio0_events, $unsigned((|endpoint20_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk31_commit[0])) begin
    if (siderix_stream_radio1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio1_events, $unsigned((|endpoint21_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio1_events, $unsigned((|endpoint21_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk36_commit[0])) begin
    if (siderix_stream_radio1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio1_events, $unsigned((|endpoint21_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio1_events, $unsigned((|endpoint21_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk38_commit[0])) begin
    if (siderix_stream_ul0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0_events, $unsigned((|endpoint9_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0_events, $unsigned((|endpoint9_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk43_commit[0])) begin
    if (siderix_stream_ul0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0_events, $unsigned((|endpoint9_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0_events, $unsigned((|endpoint9_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk45_commit[0])) begin
    if (siderix_stream_ul1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1_events, $unsigned((|endpoint10_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1_events, $unsigned((|endpoint10_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk50_commit[0])) begin
    if (siderix_stream_ul1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1_events, $unsigned((|endpoint10_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1_events, $unsigned((|endpoint10_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk52_commit[0])) begin
    if (siderix_stream_capture0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture0_events, $unsigned((|endpoint11_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture0_events, $unsigned((|endpoint11_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk57_commit[0])) begin
    if (siderix_stream_capture0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture0_events, $unsigned((|endpoint11_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture0_events, $unsigned((|endpoint11_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk59_commit[0])) begin
    if (siderix_stream_capture1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture1_events, $unsigned((|endpoint12_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture1_events, $unsigned((|endpoint12_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk64_commit[0])) begin
    if (siderix_stream_capture1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture1_events, $unsigned((|endpoint12_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture1_events, $unsigned((|endpoint12_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk67_commit[0])) begin
    if (siderix_stream_grants == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grants, $unsigned((|endpoint0_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grants, $unsigned((|endpoint0_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk100_commit[0])) begin
    if (siderix_stream_config == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config, $unsigned(stream_pin_endpoint2_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk103_commit[0])) begin
    if (siderix_stream_config_applied == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config_applied, $unsigned((|stream_pin_endpoint13_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config_applied, $unsigned((|stream_pin_endpoint13_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk106_commit[0])) begin
    if (siderix_stream_config0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config0, $unsigned(stream_pin_endpoint3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config0, $unsigned(stream_pin_endpoint3_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk109_commit[0])) begin
    if (siderix_stream_grid0_applied == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid0_applied, $unsigned((|stream_pin_endpoint14_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid0_applied, $unsigned((|stream_pin_endpoint14_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk112_commit[0])) begin
    if (siderix_stream_config1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config1, $unsigned(stream_pin_endpoint4_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_config1, $unsigned(stream_pin_endpoint4_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk115_commit[0])) begin
    if (siderix_stream_grid1_applied == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid1_applied, $unsigned((|stream_pin_endpoint15_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid1_applied, $unsigned((|stream_pin_endpoint15_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk118_commit[0])) begin
    if (siderix_stream_ul_config0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul_config0, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul_config0, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk121_commit[0])) begin
    if (siderix_stream_ul0_applied == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0_applied, $unsigned((|stream_pin_endpoint7_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0_applied, $unsigned((|stream_pin_endpoint7_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk124_commit[0])) begin
    if (siderix_stream_ul_config1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul_config1, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul_config1, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk127_commit[0])) begin
    if (siderix_stream_ul1_applied == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1_applied, $unsigned((|stream_pin_endpoint8_peer)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1_applied, $unsigned((|stream_pin_endpoint8_peer)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk150_commit[0])) begin
    if (siderix_stream_rx_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_rx_events, $unsigned((|endpoint16_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_rx_events, $unsigned((|endpoint16_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk153_commit[0])) begin
    if (siderix_stream_tx_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tx_events, $unsigned((|endpoint17_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tx_events, $unsigned((|endpoint17_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk155_commit[1])) begin
    if (siderix_stream_rx_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_rx_events, $unsigned((|endpoint16_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_rx_events, $unsigned((|endpoint16_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk156_commit[1])) begin
    if (siderix_stream_tx_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tx_events, $unsigned((|endpoint17_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tx_events, $unsigned((|endpoint17_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk158_commit[0])) begin
    if (siderix_stream_grid0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid0_events, $unsigned((|endpoint18_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid0_events, $unsigned((|endpoint18_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk163_commit[0])) begin
    if (siderix_stream_grid0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid0_events, $unsigned((|endpoint18_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid0_events, $unsigned((|endpoint18_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk165_commit[0])) begin
    if (siderix_stream_grid1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid1_events, $unsigned((|endpoint19_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid1_events, $unsigned((|endpoint19_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk170_commit[0])) begin
    if (siderix_stream_grid1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid1_events, $unsigned((|endpoint19_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_grid1_events, $unsigned((|endpoint19_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk172_commit[0])) begin
    if (siderix_stream_radio0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio0_events, $unsigned((|endpoint20_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio0_events, $unsigned((|endpoint20_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk177_commit[0])) begin
    if (siderix_stream_radio0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio0_events, $unsigned((|endpoint20_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio0_events, $unsigned((|endpoint20_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk179_commit[0])) begin
    if (siderix_stream_radio1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio1_events, $unsigned((|endpoint21_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio1_events, $unsigned((|endpoint21_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk184_commit[0])) begin
    if (siderix_stream_radio1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio1_events, $unsigned((|endpoint21_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_radio1_events, $unsigned((|endpoint21_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk186_commit[0])) begin
    if (siderix_stream_ul0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0_events, $unsigned((|endpoint9_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0_events, $unsigned((|endpoint9_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk191_commit[0])) begin
    if (siderix_stream_ul0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0_events, $unsigned((|endpoint9_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul0_events, $unsigned((|endpoint9_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk193_commit[0])) begin
    if (siderix_stream_ul1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1_events, $unsigned((|endpoint10_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1_events, $unsigned((|endpoint10_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk198_commit[0])) begin
    if (siderix_stream_ul1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1_events, $unsigned((|endpoint10_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_ul1_events, $unsigned((|endpoint10_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk200_commit[0])) begin
    if (siderix_stream_capture0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture0_events, $unsigned((|endpoint11_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture0_events, $unsigned((|endpoint11_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk205_commit[0])) begin
    if (siderix_stream_capture0_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture0_events, $unsigned((|endpoint11_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture0_events, $unsigned((|endpoint11_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk207_commit[0])) begin
    if (siderix_stream_capture1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture1_events, $unsigned((|endpoint12_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture1_events, $unsigned((|endpoint12_valid)), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk212_commit[0])) begin
    if (siderix_stream_capture1_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture1_events, $unsigned((|endpoint12_valid)), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_capture1_events, $unsigned((|endpoint12_valid)), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire [31:0] arch_wd_r4096_c0 = arch_r4265;
wire [31:0] arch_wd_r4097_c0 = arch_r4266;
wire [31:0] arch_wd_r4098_c0 = arch_r4267;
wire [31:0] arch_wd_r4099_c0 = arch_r4268;
wire [31:0] arch_wd_r4100_c0 = arch_r4269;
wire [31:0] arch_wd_r4101_c0 = arch_r4270;
wire arch_r4102_c0_we = ((((blk127_r0_live && blk127_r0_take_1) || (blk130_r0_live && blk130_r0_take_0)) || blk143_r0_live) || (blk221_r0_live && blk221_r0_c7_commit));
reg [7:0] arch_wd_r4102_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk127_r0_live && (blk127_r0_take_1))): arch_wd_r4102_c0 = (arch_r4262);
        ((blk130_r0_live && (blk130_r0_take_0))): arch_wd_r4102_c0 = (arch_r4289);
        ((blk143_r0_live && (blk143_r0_live))): arch_wd_r4102_c0 = (8'd0);
        ((blk221_r0_live && (blk221_r0_c7_commit))): arch_wd_r4102_c0 = ({{7{1'b0}}, arch_r5985});
        default: arch_wd_r4102_c0 = 'bx;
    endcase
end
wire arch_r4103_c0_we = ((blk91_r0_live || blk97_r0_live) || blk128_r0_live);
reg [7:0] arch_wd_r4103_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk91_r0_live && (blk91_r0_live))): arch_wd_r4103_c0 = (direct_out_b91_c0_s9_use_e0_exclude_c0_s9);
        ((blk97_r0_live && (blk97_r0_live))): arch_wd_r4103_c0 = (fu_c0_int_shift__w8__s8__u3__a5f0p0p1p2__VLUT11_1_y);
        ((blk128_r0_live && (blk128_r0_live))): arch_wd_r4103_c0 = (arch_r4272);
        default: arch_wd_r4103_c0 = 'bx;
    endcase
end
wire [31:0] arch_wd_r4104_c0 = arch_r4273;
wire arch_r4105_c0_we = ((blk91_r0_live || blk97_r0_live) || blk128_r0_live);
reg [31:0] arch_wd_r4105_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk91_r0_live && (blk91_r0_live)) || (blk97_r0_live && (blk97_r0_live))): arch_wd_r4105_c0 = (arch_r4209);
        ((blk128_r0_live && (blk128_r0_live))): arch_wd_r4105_c0 = (arch_r4274);
        default: arch_wd_r4105_c0 = 'bx;
    endcase
end
wire arch_r4106_c0_we = ((((blk127_r0_live && blk127_r0_take_1) || (blk130_r0_live && blk130_r0_take_0)) || blk143_r0_live) || (blk221_r0_live && blk221_commit[0]));
reg [3:0] arch_wd_r4106_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk127_r0_live && (blk127_r0_take_1))): arch_wd_r4106_c0 = (arch_r4247);
        ((blk130_r0_live && (blk130_r0_take_0))): arch_wd_r4106_c0 = (arch_r4280);
        ((blk143_r0_live && (blk143_r0_live))): arch_wd_r4106_c0 = (4'd8);
        ((blk221_r0_live && (blk221_commit[0]))): arch_wd_r4106_c0 = (4'd8);
        default: arch_wd_r4106_c0 = 'bx;
    endcase
end
wire arch_r4107_c0_we = (blk143_r0_live || (blk221_r0_live && blk221_r0_c7_commit));
reg [31:0] arch_wd_r4107_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk143_r0_live && (blk143_r0_live))): arch_wd_r4107_c0 = (direct_out_b143_c0_s0_use_e0_exclude_c0_s0);
        ((blk221_r0_live && (blk221_r0_c7_commit))): arch_wd_r4107_c0 = (arch_r4389);
        default: arch_wd_r4107_c0 = 'bx;
    endcase
end
wire arch_r4108_c0_we = (blk143_r0_live || (blk221_r0_live && blk221_r0_c7_commit));
reg [31:0] arch_wd_r4108_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk143_r0_live && (blk143_r0_live))): arch_wd_r4108_c0 = (direct_out_b143_c0_s2_use_e0_exclude_c0_s2);
        ((blk221_r0_live && (blk221_r0_c7_commit))): arch_wd_r4108_c0 = (arch_r4390);
        default: arch_wd_r4108_c0 = 'bx;
    endcase
end
wire arch_r4109_c0_we = ((blk67_r0_live && blk67_r0_take_1) || (blk86_r0_live && blk86_r0_c2_active));
wire arch_r4198_c0_we = (((blk66_r0_live && blk66_r0_take_0) || blk91_r0_live) || blk97_r0_live);
reg [3:0] arch_wd_r4198_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk66_r0_live && (blk66_r0_take_0))): arch_wd_r4198_c0 = (initial_r4109_read);
        ((blk91_r0_live && (blk91_r0_live))): arch_wd_r4198_c0 = ({{2{1'b0}}, arch_r4217});
        ((blk97_r0_live && (blk97_r0_live))): arch_wd_r4198_c0 = (4'd0);
        default: arch_wd_r4198_c0 = 'bx;
    endcase
end
wire arch_r4202_c0_we = (((blk66_r0_live && blk66_r0_take_0) || blk91_r0_live) || blk97_r0_live);
reg [7:0] arch_wd_r4202_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk66_r0_live && (blk66_r0_take_0))): arch_wd_r4202_c0 = (arch_r4102);
        ((blk91_r0_live && (blk91_r0_live))): arch_wd_r4202_c0 = (direct_out_b91_c0_s9_use_e0_exclude_c0_s9);
        ((blk97_r0_live && (blk97_r0_live))): arch_wd_r4202_c0 = (8'd0);
        default: arch_wd_r4202_c0 = 'bx;
    endcase
end
wire arch_r4217_c0_we = ((blk75_r0_live && blk75_r0_take_1) || (blk77_r0_live && blk77_r0_take_2));
reg [1:0] arch_wd_r4217_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk75_r0_live && (blk75_r0_take_1))): arch_wd_r4217_c0 = (2'd2);
        ((blk77_r0_live && (blk77_r0_take_2))): arch_wd_r4217_c0 = (2'd3);
        default: arch_wd_r4217_c0 = 'bx;
    endcase
end
wire arch_r4219_c0_we = (((blk71_r0_live && blk71_r0_take_0) || (blk71_r0_live && blk71_r0_take_2)) || (blk71_r0_live && blk71_r0_take_3));
reg [2:0] arch_wd_r4219_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk71_r0_live && (blk71_r0_take_0))): arch_wd_r4219_c0 = (3'd4);
        ((blk71_r0_live && (blk71_r0_take_2))): arch_wd_r4219_c0 = (3'd0);
        ((blk71_r0_live && (blk71_r0_take_3))): arch_wd_r4219_c0 = (3'd2);
        default: arch_wd_r4219_c0 = 'bx;
    endcase
end
wire arch_r4220_c0_we = (((blk71_r0_live && blk71_r0_take_0) || (blk71_r0_live && blk71_r0_take_2)) || (blk71_r0_live && blk71_r0_take_3));
reg [2:0] arch_wd_r4220_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk71_r0_live && (blk71_r0_take_0))): arch_wd_r4220_c0 = (3'd6);
        ((blk71_r0_live && (blk71_r0_take_2))): arch_wd_r4220_c0 = (3'd2);
        ((blk71_r0_live && (blk71_r0_take_3))): arch_wd_r4220_c0 = (3'd4);
        default: arch_wd_r4220_c0 = 'bx;
    endcase
end
wire arch_r4221_c0_we = (blk95_r0_live && blk95_commit[0]);
wire arch_r4222_c0_we = (blk95_r0_live && blk95_commit[0]);
wire arch_r4223_c0_we = (blk95_r0_live && blk95_commit[0]);
wire arch_r4232_c0_we = (((blk69_r0_live && blk69_r0_take_1) || ((blk75_r0_live && blk75_r0_take_0) || (blk77_r0_live && blk77_r0_take_3))) || (((blk77_r0_live && blk77_r0_take_0) || (blk81_r0_live && blk81_r0_take_0)) || (blk81_r0_live && blk81_r0_take_1)));
reg [7:0] arch_wd_r4232_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk69_r0_live && (blk69_r0_take_1))): arch_wd_r4232_c0 = (arch_r4202);
        ((blk75_r0_live && (blk75_r0_take_0)) || (blk77_r0_live && (blk77_r0_take_3))): arch_wd_r4232_c0 = (8'sd25);
        ((blk77_r0_live && (blk77_r0_take_0)) || (blk81_r0_live && (blk81_r0_take_0)) || (blk81_r0_live && (blk81_r0_take_1))): arch_wd_r4232_c0 = (8'sd1);
        default: arch_wd_r4232_c0 = 'bx;
    endcase
end
wire arch_r4233_c0_we = (((blk69_r0_live && blk69_r0_take_1) || ((blk75_r0_live && blk75_r0_take_0) || (blk77_r0_live && blk77_r0_take_3))) || (((blk77_r0_live && blk77_r0_take_0) || (blk81_r0_live && blk81_r0_take_0)) || (blk81_r0_live && blk81_r0_take_1)));
reg [7:0] arch_wd_r4233_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk69_r0_live && (blk69_r0_take_1))): arch_wd_r4233_c0 = (arch_r4201);
        ((blk75_r0_live && (blk75_r0_take_0)) || (blk77_r0_live && (blk77_r0_take_3))): arch_wd_r4233_c0 = (8'sd25);
        ((blk77_r0_live && (blk77_r0_take_0)) || (blk81_r0_live && (blk81_r0_take_0)) || (blk81_r0_live && (blk81_r0_take_1))): arch_wd_r4233_c0 = (8'sd1);
        default: arch_wd_r4233_c0 = 'bx;
    endcase
end
wire arch_r4235_c0_we = ((blk69_r0_live && blk69_r0_take_1) || (((((blk75_r0_live && blk75_r0_take_0) || (blk77_r0_live && blk77_r0_take_0)) || (blk77_r0_live && blk77_r0_take_3)) || (blk81_r0_live && blk81_r0_take_0)) || (blk81_r0_live && blk81_r0_take_1)));
reg [31:0] arch_wd_r4235_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk69_r0_live && (blk69_r0_take_1))): arch_wd_r4235_c0 = (arch_r4199);
        ((blk75_r0_live && (blk75_r0_take_0)) || (blk77_r0_live && (blk77_r0_take_0)) || (blk77_r0_live && (blk77_r0_take_3)) || (blk81_r0_live && (blk81_r0_take_0)) || (blk81_r0_live && (blk81_r0_take_1))): arch_wd_r4235_c0 = (arch_r4209);
        default: arch_wd_r4235_c0 = 'bx;
    endcase
end
wire arch_r4236_c0_we = ((((((blk69_r0_live && blk69_r0_take_1) || (blk75_r0_live && blk75_r0_take_0)) || (blk77_r0_live && blk77_r0_take_0)) || (blk77_r0_live && blk77_r0_take_3)) || (blk81_r0_live && blk81_r0_take_0)) || (blk81_r0_live && blk81_r0_take_1));
reg [3:0] arch_wd_r4236_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk69_r0_live && (blk69_r0_take_1))): arch_wd_r4236_c0 = (arch_r4198);
        ((blk75_r0_live && (blk75_r0_take_0))): arch_wd_r4236_c0 = (4'd1);
        ((blk77_r0_live && (blk77_r0_take_0))): arch_wd_r4236_c0 = (4'd5);
        ((blk77_r0_live && (blk77_r0_take_3))): arch_wd_r4236_c0 = (4'd4);
        ((blk81_r0_live && (blk81_r0_take_0))): arch_wd_r4236_c0 = (4'd6);
        ((blk81_r0_live && (blk81_r0_take_1))): arch_wd_r4236_c0 = (4'd7);
        default: arch_wd_r4236_c0 = 'bx;
    endcase
end
wire arch_r4244_c0_we = ((blk69_r0_live && blk69_r0_take_0) || ((blk100_r0_live && blk100_r0_take_0) || (blk101_r0_live && blk101_r0_c0_commit)));
reg [7:0] arch_wd_r4244_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk69_r0_live && (blk69_r0_take_0))): arch_wd_r4244_c0 = (arch_r4202);
        ((blk100_r0_live && (blk100_r0_take_0)) || (blk101_r0_live && (blk101_r0_c0_commit))): arch_wd_r4244_c0 = (arch_r4232);
        default: arch_wd_r4244_c0 = 'bx;
    endcase
end
wire arch_r4247_c0_we = ((blk69_r0_live && blk69_r0_take_0) || ((blk100_r0_live && blk100_r0_take_0) || (blk101_r0_live && blk101_r0_c0_commit)));
reg [3:0] arch_wd_r4247_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk69_r0_live && (blk69_r0_take_0))): arch_wd_r4247_c0 = (arch_r4198);
        ((blk100_r0_live && (blk100_r0_take_0)) || (blk101_r0_live && (blk101_r0_c0_commit))): arch_wd_r4247_c0 = (arch_r4236);
        default: arch_wd_r4247_c0 = 'bx;
    endcase
end
wire arch_r4248_c0_we = (((blk69_r0_live && blk69_r0_take_0) || (blk100_r0_live && blk100_r0_take_0)) || (blk101_r0_live && blk101_r0_c0_commit));
reg [7:0] arch_wd_r4248_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk69_r0_live && (blk69_r0_take_0))): arch_wd_r4248_c0 = (arch_r4201);
        ((blk100_r0_live && (blk100_r0_take_0))): arch_wd_r4248_c0 = (arch_r4233);
        ((blk101_r0_live && (blk101_r0_c0_commit))): arch_wd_r4248_c0 = (direct_out_b101_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4248_c0 = 'bx;
    endcase
end
wire arch_r4250_c0_we = (((blk102_r0_live && blk102_r0_take_0) || (blk103_r0_live && blk103_r0_take_0)) || (blk104_r0_live && blk104_r0_c0_commit));
reg [7:0] arch_wd_r4250_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk102_r0_live && (blk102_r0_take_0)) || (blk103_r0_live && (blk103_r0_take_0))): arch_wd_r4250_c0 = (arch_r4244);
        ((blk104_r0_live && (blk104_r0_c0_commit))): arch_wd_r4250_c0 = (direct_out_b104_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4250_c0 = 'bx;
    endcase
end
wire arch_r4252_c0_we = (((blk105_r0_live && blk105_r0_take_0) || (blk106_r0_live && blk106_r0_take_0)) || (blk107_r0_live && blk107_r0_c0_commit));
reg [7:0] arch_wd_r4252_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk105_r0_live && (blk105_r0_take_0)) || (blk106_r0_live && (blk106_r0_take_0))): arch_wd_r4252_c0 = (arch_r4248);
        ((blk107_r0_live && (blk107_r0_c0_commit))): arch_wd_r4252_c0 = (direct_out_b107_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4252_c0 = 'bx;
    endcase
end
wire arch_r4254_c0_we = (((blk108_r0_live && blk108_r0_take_0) || (blk109_r0_live && blk109_r0_take_0)) || (blk110_r0_live && blk110_r0_c0_commit));
reg [7:0] arch_wd_r4254_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk108_r0_live && (blk108_r0_take_0)) || (blk109_r0_live && (blk109_r0_take_0))): arch_wd_r4254_c0 = (arch_r4250);
        ((blk110_r0_live && (blk110_r0_c0_commit))): arch_wd_r4254_c0 = (direct_out_b110_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4254_c0 = 'bx;
    endcase
end
wire arch_r4256_c0_we = (((blk111_r0_live && blk111_r0_take_0) || (blk112_r0_live && blk112_r0_take_0)) || (blk113_r0_live && blk113_r0_c0_commit));
reg [7:0] arch_wd_r4256_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk111_r0_live && (blk111_r0_take_0)) || (blk112_r0_live && (blk112_r0_take_0))): arch_wd_r4256_c0 = (arch_r4252);
        ((blk113_r0_live && (blk113_r0_c0_commit))): arch_wd_r4256_c0 = (direct_out_b113_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4256_c0 = 'bx;
    endcase
end
wire arch_r4258_c0_we = (((blk114_r0_live && blk114_r0_take_0) || (blk115_r0_live && blk115_r0_take_0)) || (blk116_r0_live && blk116_r0_c0_commit));
reg [7:0] arch_wd_r4258_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk114_r0_live && (blk114_r0_take_0)) || (blk115_r0_live && (blk115_r0_take_0))): arch_wd_r4258_c0 = (arch_r4254);
        ((blk116_r0_live && (blk116_r0_c0_commit))): arch_wd_r4258_c0 = (direct_out_b116_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4258_c0 = 'bx;
    endcase
end
wire arch_r4260_c0_we = (((blk117_r0_live && blk117_r0_take_0) || (blk118_r0_live && blk118_r0_take_0)) || (blk119_r0_live && blk119_r0_c0_commit));
reg [7:0] arch_wd_r4260_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk117_r0_live && (blk117_r0_take_0)) || (blk118_r0_live && (blk118_r0_take_0))): arch_wd_r4260_c0 = (arch_r4256);
        ((blk119_r0_live && (blk119_r0_c0_commit))): arch_wd_r4260_c0 = (direct_out_b119_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4260_c0 = 'bx;
    endcase
end
wire arch_r4262_c0_we = (((blk120_r0_live && blk120_r0_take_0) || (blk121_r0_live && blk121_r0_take_0)) || (blk122_r0_live && blk122_r0_c0_commit));
reg [7:0] arch_wd_r4262_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk120_r0_live && (blk120_r0_take_0)) || (blk121_r0_live && (blk121_r0_take_0))): arch_wd_r4262_c0 = (arch_r4258);
        ((blk122_r0_live && (blk122_r0_c0_commit))): arch_wd_r4262_c0 = (direct_out_b122_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4262_c0 = 'bx;
    endcase
end
wire arch_r4264_c0_we = (((blk123_r0_live && blk123_r0_take_0) || (blk124_r0_live && blk124_r0_take_0)) || (blk125_r0_live && blk125_r0_c0_commit));
reg [7:0] arch_wd_r4264_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk123_r0_live && (blk123_r0_take_0)) || (blk124_r0_live && (blk124_r0_take_0))): arch_wd_r4264_c0 = (arch_r4260);
        ((blk125_r0_live && (blk125_r0_c0_commit))): arch_wd_r4264_c0 = (direct_out_b125_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4264_c0 = 'bx;
    endcase
end
wire arch_r4272_c0_we = ((((blk127_r0_live && blk127_r0_take_1) || (blk130_r0_live && blk130_r0_take_0)) || blk143_r0_live) || (blk221_r0_live && blk221_r0_c7_commit));
reg [7:0] arch_wd_r4272_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk127_r0_live && (blk127_r0_take_1))): arch_wd_r4272_c0 = (arch_r4264);
        ((blk130_r0_live && (blk130_r0_take_0))): arch_wd_r4272_c0 = (arch_r4279);
        ((blk143_r0_live && (blk143_r0_live))): arch_wd_r4272_c0 = (8'd0);
        ((blk221_r0_live && (blk221_r0_c7_commit))): arch_wd_r4272_c0 = ({{7{1'b0}}, arch_r5985});
        default: arch_wd_r4272_c0 = 'bx;
    endcase
end
wire arch_r4274_c0_we = (((blk69_r0_live && blk69_r0_take_0) || (blk98_r0_live && blk98_r0_c6_active)) || ((blk100_r0_live && blk100_r0_take_0) || (blk101_r0_live && blk101_r0_c0_commit)));
reg [31:0] arch_wd_r4274_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk69_r0_live && (blk69_r0_take_0))): arch_wd_r4274_c0 = (arch_r4199);
        ((blk98_r0_live && (blk98_r0_c6_active))): arch_wd_r4274_c0 = (arch_r4209);
        ((blk100_r0_live && (blk100_r0_take_0)) || (blk101_r0_live && (blk101_r0_c0_commit))): arch_wd_r4274_c0 = (arch_r4235);
        default: arch_wd_r4274_c0 = 'bx;
    endcase
end
wire arch_r4279_c0_we = ((blk98_r0_live && blk98_r0_c6_active) || ((blk126_r0_live && blk126_r0_take_0) || (blk129_r0_live && blk129_r0_c0_commit)));
reg [7:0] arch_wd_r4279_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk98_r0_live && (blk98_r0_c6_active))): arch_wd_r4279_c0 = ({{7{1'b0}}, arch_r5093});
        ((blk126_r0_live && (blk126_r0_take_0)) || (blk129_r0_live && (blk129_r0_c0_commit))): arch_wd_r4279_c0 = (arch_r4264);
        default: arch_wd_r4279_c0 = 'bx;
    endcase
end
wire arch_r4280_c0_we = ((blk98_r0_live && blk98_r0_c6_active) || ((blk126_r0_live && blk126_r0_take_0) || (blk129_r0_live && blk129_r0_c0_commit)));
reg [3:0] arch_wd_r4280_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk98_r0_live && (blk98_r0_c6_active))): arch_wd_r4280_c0 = ({{3{1'b0}}, arch_r5094});
        ((blk126_r0_live && (blk126_r0_take_0)) || (blk129_r0_live && (blk129_r0_c0_commit))): arch_wd_r4280_c0 = (arch_r4247);
        default: arch_wd_r4280_c0 = 'bx;
    endcase
end
wire arch_r4289_c0_we = (((blk98_r0_live && blk98_r0_c6_active) || (blk126_r0_live && blk126_r0_take_0)) || (blk129_r0_live && blk129_r0_c0_commit));
reg [7:0] arch_wd_r4289_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk98_r0_live && (blk98_r0_c6_active))): arch_wd_r4289_c0 = ({{7{1'b0}}, arch_r5093});
        ((blk126_r0_live && (blk126_r0_take_0))): arch_wd_r4289_c0 = (arch_r4262);
        ((blk129_r0_live && (blk129_r0_c0_commit))): arch_wd_r4289_c0 = (direct_out_b129_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4289_c0 = 'bx;
    endcase
end
wire arch_r4292_c0_we = ((blk135_r0_live && blk135_r0_take_1) || (blk144_r0_live && blk144_commit[0]));
reg [2:0] arch_wd_r4292_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk135_r0_live && (blk135_r0_take_1))): arch_wd_r4292_c0 = (3'd6);
        ((blk144_r0_live && (blk144_commit[0]))): arch_wd_r4292_c0 = (3'd5);
        default: arch_wd_r4292_c0 = 'bx;
    endcase
end
wire arch_r4382_c0_we = (blk219_r0_live && blk219_r0_take_0);
wire arch_r4384_c0_we = ((blk215_r0_live && blk215_r0_take_0) || (blk216_r0_live && blk216_r0_c2_active));
reg [19:0] arch_wd_r4384_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk215_r0_live && (blk215_r0_take_0))): arch_wd_r4384_c0 = (20'd1048575);
        ((blk216_r0_live && (blk216_r0_c2_active))): arch_wd_r4384_c0 = (direct_out_b216_c2_s1_use_e2_exclude_c2_s1);
        default: arch_wd_r4384_c0 = 'bx;
    endcase
end
wire arch_r4385_c0_we = (blk218_r0_live && blk218_commit[0]);
wire arch_r4388_c0_we = (((((((blk132_r0_live && blk132_r0_take_2) || (blk138_r0_live && blk138_r0_take_1)) || (blk140_r0_live && blk140_r0_take_0)) || blk141_r0_live) || blk148_r0_live) || (blk149_r0_live && blk149_r0_take_0)) || blk220_r0_live);
wire [2:0] arch_wsel_0;
assign arch_wsel_0[0] = ((blk138_r0_live && (blk138_r0_take_1))) || ((blk141_r0_live && (blk141_r0_live))) || ((blk149_r0_live && (blk149_r0_take_0)));
assign arch_wsel_0[1] = ((blk140_r0_live && (blk140_r0_take_0))) || ((blk141_r0_live && (blk141_r0_live))) || ((blk220_r0_live && (blk220_r0_live)));
assign arch_wsel_0[2] = ((blk148_r0_live && (blk148_r0_live))) || ((blk149_r0_live && (blk149_r0_take_0))) || ((blk220_r0_live && (blk220_r0_live)));
reg [7:0] arch_wd_r4388_c0;
always @* begin
    case (arch_wsel_0)
        3'd0: arch_wd_r4388_c0 = (8'd244);
        3'd1: arch_wd_r4388_c0 = (8'd249);
        3'd2: arch_wd_r4388_c0 = (8'd250);
        3'd3: arch_wd_r4388_c0 = (8'd251);
        3'd4: arch_wd_r4388_c0 = (direct_out_b148_c0_s2_use_e0_exclude_c0_s2);
        3'd5: arch_wd_r4388_c0 = (8'd247);
        3'd6: arch_wd_r4388_c0 = (8'd247);
        default: arch_wd_r4388_c0 = 'bx;
    endcase
end
wire arch_r4389_c0_we = (blk221_r0_live && blk221_commit[0]);
wire arch_r4390_c0_we = (blk221_r0_live && blk221_commit[0]);
wire arch_r5070_c0_we = (blk70_r0_live && blk70_commit[0]);
wire arch_r5085_c0_we = (blk96_r0_live && blk96_commit[0]);
wire arch_r5093_c0_we = (blk98_r0_live && blk98_commit[0]);
wire arch_r5094_c0_we = (blk98_r0_live && blk98_commit[0]);
wire arch_r5295_c0_we = (blk130_r0_live && blk130_commit[0]);
wire arch_r5965_c0_we = (blk217_r0_live && blk217_commit[0]);
wire arch_r5985_c0_we = (blk221_r0_live && blk221_commit[0]);
wire arch_r6003_c0_we = (blk144_r0_live && blk144_commit[0]);

// Local completion-value write enables
wire [31:0] lreg_b218_c1_s0_0_wd = bank_28_p1_rdata;
assign lreg_b218_c1_s0_0_read_capture_b218_c1_s0_row_read_e2_age1_r0 = (capture_b218_c1_s0_enable_source_physical0_valid ? lreg_b218_c1_s0_0_wd : lreg_b218_c1_s0_0);
wire [31:0] lreg_b218_c2_s0_0_wd = bank_28_p1_rdata;
assign lreg_b218_c2_s0_0_read_capture_b218_c2_s0_row_read_e3_age1_r0 = (capture_b218_c2_s0_enable_source_physical0_valid ? lreg_b218_c2_s0_0_wd : lreg_b218_c2_s0_0);

always @(posedge clk) begin
    if (!scope_reset_n_q) begin
        arch_r4096 <= 0;
        arch_r4097 <= 0;
        arch_r4098 <= 0;
        arch_r4099 <= 0;
        arch_r4100 <= 0;
        arch_r4101 <= 0;
        arch_r4102 <= 0;
        arch_r4103 <= 0;
        arch_r4104 <= 0;
        arch_r4105 <= 0;
        arch_r4106 <= 4'h8;
        arch_r4107 <= 0;
        arch_r4108 <= 0;
        arch_r4198 <= 0;
        arch_r4202 <= 0;
        arch_r4217 <= 0;
        arch_r4219 <= 0;
        arch_r4220 <= 0;
        arch_r4232 <= 0;
        arch_r4233 <= 0;
        arch_r4235 <= 0;
        arch_r4236 <= 0;
        arch_r4244 <= 0;
        arch_r4247 <= 0;
        arch_r4248 <= 0;
        arch_r4250 <= 0;
        arch_r4252 <= 0;
        arch_r4254 <= 0;
        arch_r4256 <= 0;
        arch_r4258 <= 0;
        arch_r4260 <= 0;
        arch_r4262 <= 0;
        arch_r4264 <= 0;
        arch_r4265 <= 0;
        arch_r4266 <= 0;
        arch_r4267 <= 0;
        arch_r4268 <= 0;
        arch_r4269 <= 0;
        arch_r4270 <= 0;
        arch_r4272 <= 0;
        arch_r4273 <= 0;
        arch_r4274 <= 0;
        arch_r4279 <= 0;
        arch_r4280 <= 0;
        arch_r4289 <= 0;
        arch_r4292 <= 0;
        arch_r4384 <= 0;
        arch_r4388 <= 0;
    end else begin
        if (blk0_r0_live) begin
        end
        if (blk1_r0_live) begin
        end
        if (blk2_r0_live) begin
        end
        if (blk4_r0_live) begin
        end
        if (blk5_r0_live) begin
        end
        if (blk7_r0_live) begin
        end
        if (blk8_r0_live) begin
        end
        if (blk9_r0_live) begin
        end
        if (blk10_r0_live) begin
        end
        if (blk12_r0_live) begin
        end
        if (blk13_r0_live) begin
        end
        if (blk14_r0_live) begin
        end
        if (blk15_r0_live) begin
        end
        if (blk16_r0_live) begin
        end
        if (blk17_r0_live) begin
        end
        if (blk19_r0_live) begin
        end
        if (blk20_r0_live) begin
        end
        if (blk21_r0_live) begin
        end
        if (blk22_r0_live) begin
        end
        if (blk23_r0_live) begin
        end
        if (blk24_r0_live) begin
        end
        if (blk26_r0_live) begin
        end
        if (blk27_r0_live) begin
        end
        if (blk28_r0_live) begin
        end
        if (blk29_r0_live) begin
        end
        if (blk30_r0_live) begin
        end
        if (blk31_r0_live) begin
        end
        if (blk33_r0_live) begin
        end
        if (blk34_r0_live) begin
        end
        if (blk35_r0_live) begin
        end
        if (blk36_r0_live) begin
        end
        if (blk37_r0_live) begin
        end
        if (blk38_r0_live) begin
        end
        if (blk40_r0_live) begin
        end
        if (blk41_r0_live) begin
        end
        if (blk42_r0_live) begin
        end
        if (blk43_r0_live) begin
        end
        if (blk44_r0_live) begin
        end
        if (blk45_r0_live) begin
        end
        if (blk47_r0_live) begin
        end
        if (blk48_r0_live) begin
        end
        if (blk49_r0_live) begin
        end
        if (blk50_r0_live) begin
        end
        if (blk51_r0_live) begin
        end
        if (blk52_r0_live) begin
        end
        if (blk54_r0_live) begin
        end
        if (blk55_r0_live) begin
        end
        if (blk56_r0_live) begin
        end
        if (blk57_r0_live) begin
        end
        if (blk58_r0_live) begin
        end
        if (blk59_r0_live) begin
        end
        if (blk61_r0_live) begin
        end
        if (blk62_r0_live) begin
        end
        if (blk63_r0_live) begin
        end
        if (blk64_r0_live) begin
        end
        if (blk65_r0_live) begin
        end
        if (blk66_r0_live) begin
        end
        if (blk67_r0_live) begin
        end
        if (blk69_r0_live) begin
        end
        if (blk70_r0_live) begin
        end
        if (blk71_r0_live) begin
        end
        if (blk75_r0_live) begin
        end
        if (blk77_r0_live) begin
        end
        if (blk81_r0_live) begin
        end
        if (blk86_r0_live) begin
        end
        if (blk91_r0_live) begin
        end
        if (blk95_r0_live) begin
        end
        if (blk96_r0_live) begin
        end
        if (blk97_r0_live) begin
        end
        if (blk98_r0_live) begin
        end
        if (blk100_r0_live) begin
        end
        if (blk101_r0_live) begin
        end
        if (blk102_r0_live) begin
        end
        if (blk103_r0_live) begin
        end
        if (blk104_r0_live) begin
        end
        if (blk105_r0_live) begin
        end
        if (blk106_r0_live) begin
        end
        if (blk107_r0_live) begin
        end
        if (blk108_r0_live) begin
        end
        if (blk109_r0_live) begin
        end
        if (blk110_r0_live) begin
        end
        if (blk111_r0_live) begin
        end
        if (blk112_r0_live) begin
        end
        if (blk113_r0_live) begin
        end
        if (blk114_r0_live) begin
        end
        if (blk115_r0_live) begin
        end
        if (blk116_r0_live) begin
        end
        if (blk117_r0_live) begin
        end
        if (blk118_r0_live) begin
        end
        if (blk119_r0_live) begin
        end
        if (blk120_r0_live) begin
        end
        if (blk121_r0_live) begin
        end
        if (blk122_r0_live) begin
        end
        if (blk123_r0_live) begin
        end
        if (blk124_r0_live) begin
        end
        if (blk125_r0_live) begin
        end
        if (blk126_r0_live) begin
        end
        if (blk127_r0_live) begin
        end
        if (blk128_r0_live) begin
        end
        if (blk129_r0_live) begin
        end
        if (blk130_r0_live) begin
        end
        if (blk131_r0_live) begin
        end
        if (blk132_r0_live) begin
        end
        if (blk135_r0_live) begin
        end
        if (blk137_r0_live) begin
        end
        if (blk138_r0_live) begin
        end
        if (blk140_r0_live) begin
        end
        if (blk141_r0_live) begin
        end
        if (blk143_r0_live) begin
        end
        if (blk144_r0_live) begin
        end
        if (blk148_r0_live) begin
        end
        if (blk149_r0_live) begin
        end
        if (blk150_r0_live) begin
        end
        if (blk152_r0_live) begin
        end
        if (blk153_r0_live) begin
        end
        if (blk155_r0_live) begin
        end
        if (blk156_r0_live) begin
        end
        if (blk157_r0_live) begin
        end
        if (blk158_r0_live) begin
        end
        if (blk160_r0_live) begin
        end
        if (blk161_r0_live) begin
        end
        if (blk162_r0_live) begin
        end
        if (blk163_r0_live) begin
        end
        if (blk164_r0_live) begin
        end
        if (blk165_r0_live) begin
        end
        if (blk167_r0_live) begin
        end
        if (blk168_r0_live) begin
        end
        if (blk169_r0_live) begin
        end
        if (blk170_r0_live) begin
        end
        if (blk171_r0_live) begin
        end
        if (blk172_r0_live) begin
        end
        if (blk174_r0_live) begin
        end
        if (blk175_r0_live) begin
        end
        if (blk176_r0_live) begin
        end
        if (blk177_r0_live) begin
        end
        if (blk178_r0_live) begin
        end
        if (blk179_r0_live) begin
        end
        if (blk181_r0_live) begin
        end
        if (blk182_r0_live) begin
        end
        if (blk183_r0_live) begin
        end
        if (blk184_r0_live) begin
        end
        if (blk185_r0_live) begin
        end
        if (blk186_r0_live) begin
        end
        if (blk188_r0_live) begin
        end
        if (blk189_r0_live) begin
        end
        if (blk190_r0_live) begin
        end
        if (blk191_r0_live) begin
        end
        if (blk192_r0_live) begin
        end
        if (blk193_r0_live) begin
        end
        if (blk195_r0_live) begin
        end
        if (blk196_r0_live) begin
        end
        if (blk197_r0_live) begin
        end
        if (blk198_r0_live) begin
        end
        if (blk199_r0_live) begin
        end
        if (blk200_r0_live) begin
        end
        if (blk202_r0_live) begin
        end
        if (blk203_r0_live) begin
        end
        if (blk204_r0_live) begin
        end
        if (blk205_r0_live) begin
        end
        if (blk206_r0_live) begin
        end
        if (blk207_r0_live) begin
        end
        if (blk209_r0_live) begin
        end
        if (blk210_r0_live) begin
        end
        if (blk211_r0_live) begin
        end
        if (blk212_r0_live) begin
        end
        if (blk213_r0_live) begin
        end
        if (blk214_r0_live) begin
        end
        if (blk215_r0_live) begin
        end
        if (blk216_r0_live) begin
        end
        if (blk217_r0_live) begin
        end
        if (blk218_r0_live) begin
        end
        if (blk219_r0_live) begin
        end
        if (blk220_r0_live) begin
        end
        if (blk221_r0_live) begin
        end
        if (blk128_r0_live) arch_r4096 <= arch_wd_r4096_c0;
        if (blk128_r0_live) arch_r4097 <= arch_wd_r4097_c0;
        if (blk128_r0_live) arch_r4098 <= arch_wd_r4098_c0;
        if (blk128_r0_live) arch_r4099 <= arch_wd_r4099_c0;
        if (blk128_r0_live) arch_r4100 <= arch_wd_r4100_c0;
        if (blk128_r0_live) arch_r4101 <= arch_wd_r4101_c0;
        if (arch_r4102_c0_we) arch_r4102 <= arch_wd_r4102_c0;
        if (arch_r4103_c0_we) arch_r4103 <= arch_wd_r4103_c0;
        if (blk128_r0_live) arch_r4104 <= arch_wd_r4104_c0;
        if (arch_r4105_c0_we) arch_r4105 <= arch_wd_r4105_c0;
        if (arch_r4106_c0_we) arch_r4106 <= arch_wd_r4106_c0;
        if (arch_r4107_c0_we) arch_r4107 <= arch_wd_r4107_c0;
        if (arch_r4108_c0_we) arch_r4108 <= arch_wd_r4108_c0;
        if (arch_r4198_c0_we) arch_r4198 <= arch_wd_r4198_c0;
        if (arch_r4202_c0_we) arch_r4202 <= arch_wd_r4202_c0;
        if (arch_r4217_c0_we) arch_r4217 <= arch_wd_r4217_c0;
        if (arch_r4219_c0_we) arch_r4219 <= arch_wd_r4219_c0;
        if (arch_r4220_c0_we) arch_r4220 <= arch_wd_r4220_c0;
        if (arch_r4232_c0_we) arch_r4232 <= arch_wd_r4232_c0;
        if (arch_r4233_c0_we) arch_r4233 <= arch_wd_r4233_c0;
        if (arch_r4235_c0_we) arch_r4235 <= arch_wd_r4235_c0;
        if (arch_r4236_c0_we) arch_r4236 <= arch_wd_r4236_c0;
        if (arch_r4244_c0_we) arch_r4244 <= arch_wd_r4244_c0;
        if (arch_r4247_c0_we) arch_r4247 <= arch_wd_r4247_c0;
        if (arch_r4248_c0_we) arch_r4248 <= arch_wd_r4248_c0;
        if (arch_r4250_c0_we) arch_r4250 <= arch_wd_r4250_c0;
        if (arch_r4252_c0_we) arch_r4252 <= arch_wd_r4252_c0;
        if (arch_r4254_c0_we) arch_r4254 <= arch_wd_r4254_c0;
        if (arch_r4256_c0_we) arch_r4256 <= arch_wd_r4256_c0;
        if (arch_r4258_c0_we) arch_r4258 <= arch_wd_r4258_c0;
        if (arch_r4260_c0_we) arch_r4260 <= arch_wd_r4260_c0;
        if (arch_r4262_c0_we) arch_r4262 <= arch_wd_r4262_c0;
        if (arch_r4264_c0_we) arch_r4264 <= arch_wd_r4264_c0;
        if (arch_w_r4265_c0_0_valid) arch_r4265 <= arch_w_r4265_c0_0_value;
        if (arch_w_r4266_c0_0_valid) arch_r4266 <= arch_w_r4266_c0_0_value;
        if (arch_w_r4267_c0_0_valid) arch_r4267 <= arch_w_r4267_c0_0_value;
        if (arch_w_r4268_c0_0_valid) arch_r4268 <= arch_w_r4268_c0_0_value;
        if (arch_w_r4269_c0_0_valid) arch_r4269 <= arch_w_r4269_c0_0_value;
        if (arch_w_r4270_c0_0_valid) arch_r4270 <= arch_w_r4270_c0_0_value;
        if (arch_r4272_c0_we) arch_r4272 <= arch_wd_r4272_c0;
        if (arch_w_r4273_c0_0_valid) arch_r4273 <= arch_w_r4273_c0_0_value;
        if (arch_r4274_c0_we) arch_r4274 <= arch_wd_r4274_c0;
        if (arch_r4279_c0_we) arch_r4279 <= arch_wd_r4279_c0;
        if (arch_r4280_c0_we) arch_r4280 <= arch_wd_r4280_c0;
        if (arch_r4289_c0_we) arch_r4289 <= arch_wd_r4289_c0;
        if (arch_r4292_c0_we) arch_r4292 <= arch_wd_r4292_c0;
        if (arch_r4384_c0_we) arch_r4384 <= arch_wd_r4384_c0;
        if (arch_r4388_c0_we) arch_r4388 <= arch_wd_r4388_c0;
        if (blk0_r0_c5_active) begin
        end
        if (blk1_r0_live) begin
        end
        if (blk2_r0_take_0) begin
        end
        if (blk2_r0_take_1) begin
        end
        if (blk4_r0_live) begin
        end
        if (blk5_r0_take_0) begin
        end
        if (blk5_r0_take_1) begin
        end
        if (blk7_r0_take_0) begin
        end
        if (blk8_r0_take_0) begin
        end
        if (blk9_r0_live) begin
        end
        if (blk10_r0_take_0) begin
        end
        if (blk10_r0_take_1) begin
        end
        if (blk12_r0_take_0) begin
        end
        if (blk12_r0_take_1) begin
        end
        if (blk13_r0_c7_commit) begin
        end
        if (blk14_r0_c5_active) begin
        end
        if (blk15_r0_take_0) begin
        end
        if (blk15_r0_take_1) begin
        end
        if (blk16_r0_live) begin
        end
        if (blk17_r0_take_0) begin
        end
        if (blk17_r0_take_1) begin
        end
        if (blk19_r0_take_0) begin
        end
        if (blk19_r0_take_1) begin
        end
        if (blk20_r0_c7_commit) begin
        end
        if (blk21_r0_c5_active) begin
        end
        if (blk22_r0_take_0) begin
        end
        if (blk22_r0_take_1) begin
        end
        if (blk23_r0_live) begin
        end
        if (blk24_r0_take_0) begin
        end
        if (blk24_r0_take_1) begin
        end
        if (blk26_r0_take_0) begin
        end
        if (blk26_r0_take_1) begin
        end
        if (blk27_r0_c7_commit) begin
        end
        if (blk28_r0_c5_active) begin
        end
        if (blk29_r0_take_0) begin
        end
        if (blk29_r0_take_1) begin
        end
        if (blk30_r0_live) begin
        end
        if (blk31_r0_take_0) begin
        end
        if (blk31_r0_take_1) begin
        end
        if (blk33_r0_take_0) begin
        end
        if (blk33_r0_take_1) begin
        end
        if (blk34_r0_c7_commit) begin
        end
        if (blk35_r0_c5_active) begin
        end
        if (blk36_r0_take_0) begin
        end
        if (blk36_r0_take_1) begin
        end
        if (blk37_r0_live) begin
        end
        if (blk38_r0_take_0) begin
        end
        if (blk38_r0_take_1) begin
        end
        if (blk40_r0_take_0) begin
        end
        if (blk40_r0_take_1) begin
        end
        if (blk41_r0_c7_commit) begin
        end
        if (blk42_r0_c5_active) begin
        end
        if (blk43_r0_take_0) begin
        end
        if (blk43_r0_take_1) begin
        end
        if (blk44_r0_live) begin
        end
        if (blk45_r0_take_0) begin
        end
        if (blk45_r0_take_1) begin
        end
        if (blk47_r0_take_0) begin
        end
        if (blk47_r0_take_1) begin
        end
        if (blk48_r0_c7_commit) begin
        end
        if (blk49_r0_c5_active) begin
        end
        if (blk50_r0_take_0) begin
        end
        if (blk50_r0_take_1) begin
        end
        if (blk51_r0_live) begin
        end
        if (blk52_r0_take_0) begin
        end
        if (blk52_r0_take_1) begin
        end
        if (blk54_r0_take_0) begin
        end
        if (blk54_r0_take_1) begin
        end
        if (blk55_r0_c7_commit) begin
        end
        if (blk56_r0_c5_active) begin
        end
        if (blk57_r0_take_0) begin
        end
        if (blk57_r0_take_1) begin
        end
        if (blk58_r0_live) begin
        end
        if (blk59_r0_take_0) begin
        end
        if (blk59_r0_take_1) begin
        end
        if (blk61_r0_take_0) begin
        end
        if (blk61_r0_take_1) begin
        end
        if (blk62_r0_c7_commit) begin
        end
        if (blk63_r0_c5_active) begin
        end
        if (blk64_r0_take_0) begin
        end
        if (blk64_r0_take_1) begin
        end
        if (blk65_r0_live) begin
        end
        if (blk66_r0_take_0) begin
        end
        if (blk66_r0_take_1) begin
        end
        if (blk67_r0_take_0) begin
        end
        if (blk67_r0_take_1) begin
        end
        if (blk69_r0_take_0) begin
        end
        if (blk69_r0_take_1) begin
        end
        if (blk70_r0_take_0) begin
        end
        if (blk70_r0_take_1) begin
        end
        if (blk71_r0_take_0) begin
        end
        if (blk71_r0_take_1) begin
        end
        if (blk71_r0_take_2) begin
        end
        if (blk71_r0_take_3) begin
        end
        if (blk71_r0_take_4) begin
        end
        if (blk75_r0_take_0) begin
        end
        if (blk75_r0_take_1) begin
        end
        if (blk75_r0_take_2) begin
        end
        if (blk77_r0_take_0) begin
        end
        if (blk77_r0_take_1) begin
        end
        if (blk77_r0_take_2) begin
        end
        if (blk77_r0_take_3) begin
        end
        if (blk77_r0_take_4) begin
        end
        if (blk81_r0_take_0) begin
        end
        if (blk81_r0_take_1) begin
        end
        if (blk81_r0_take_2) begin
        end
        if (blk86_r0_c2_active) begin
        end
        if (blk91_r0_live) begin
        end
        if (blk95_r0_take_0) begin
        end
        if (blk95_r0_take_1) begin
        end
        if (blk96_r0_take_0) begin
        end
        if (blk96_r0_take_1) begin
        end
        if (blk97_r0_live) begin
        end
        if (blk98_r0_c6_active) begin
        end
        if (blk100_r0_take_0) begin
        end
        if (blk100_r0_take_1) begin
        end
        if (blk101_r0_c0_commit) begin
        end
        if (blk102_r0_take_0) begin
        end
        if (blk102_r0_take_1) begin
        end
        if (blk103_r0_take_0) begin
        end
        if (blk103_r0_take_1) begin
        end
        if (blk104_r0_c0_commit) begin
        end
        if (blk105_r0_take_0) begin
        end
        if (blk105_r0_take_1) begin
        end
        if (blk106_r0_take_0) begin
        end
        if (blk106_r0_take_1) begin
        end
        if (blk107_r0_c0_commit) begin
        end
        if (blk108_r0_take_0) begin
        end
        if (blk108_r0_take_1) begin
        end
        if (blk109_r0_take_0) begin
        end
        if (blk109_r0_take_1) begin
        end
        if (blk110_r0_c0_commit) begin
        end
        if (blk111_r0_take_0) begin
        end
        if (blk111_r0_take_1) begin
        end
        if (blk112_r0_take_0) begin
        end
        if (blk112_r0_take_1) begin
        end
        if (blk113_r0_c0_commit) begin
        end
        if (blk114_r0_take_0) begin
        end
        if (blk114_r0_take_1) begin
        end
        if (blk115_r0_take_0) begin
        end
        if (blk115_r0_take_1) begin
        end
        if (blk116_r0_c0_commit) begin
        end
        if (blk117_r0_take_0) begin
        end
        if (blk117_r0_take_1) begin
        end
        if (blk118_r0_take_0) begin
        end
        if (blk118_r0_take_1) begin
        end
        if (blk119_r0_c0_commit) begin
        end
        if (blk120_r0_take_0) begin
        end
        if (blk120_r0_take_1) begin
        end
        if (blk121_r0_take_0) begin
        end
        if (blk121_r0_take_1) begin
        end
        if (blk122_r0_c0_commit) begin
        end
        if (blk123_r0_take_0) begin
        end
        if (blk123_r0_take_1) begin
        end
        if (blk124_r0_take_0) begin
        end
        if (blk124_r0_take_1) begin
        end
        if (blk125_r0_c0_commit) begin
        end
        if (blk126_r0_take_0) begin
        end
        if (blk126_r0_take_1) begin
        end
        if (blk127_r0_take_0) begin
        end
        if (blk127_r0_take_1) begin
        end
        if (blk128_r0_live) begin
        end
        if (blk129_r0_c0_commit) begin
        end
        if (blk130_r0_take_0) begin
        end
        if (blk130_r0_take_1) begin
        end
        if (blk131_r0_take_0) begin
        end
        if (blk131_r0_take_1) begin
        end
        if (blk132_r0_take_0) begin
        end
        if (blk132_r0_take_1) begin
        end
        if (blk132_r0_take_2) begin
        end
        if (blk135_r0_take_0) begin
        end
        if (blk135_r0_take_1) begin
        end
        if (blk137_r0_take_0) begin
        end
        if (blk137_r0_take_1) begin
        end
        if (blk138_r0_take_0) begin
        end
        if (blk138_r0_take_1) begin
        end
        if (blk140_r0_take_0) begin
        end
        if (blk140_r0_take_1) begin
        end
        if (blk141_r0_live) begin
        end
        if (blk143_r0_live) begin
        end
        if (blk144_r0_c2_active) begin
        end
        if (blk148_r0_live) begin
        end
        if (blk149_r0_take_0) begin
        end
        if (blk149_r0_take_1) begin
        end
        if (blk150_r0_take_0) begin
        end
        if (blk150_r0_take_1) begin
        end
        if (blk152_r0_live) begin
        end
        if (blk153_r0_take_0) begin
        end
        if (blk153_r0_take_1) begin
        end
        if (blk155_r0_take_0) begin
        end
        if (blk156_r0_take_0) begin
        end
        if (blk157_r0_live) begin
        end
        if (blk158_r0_take_0) begin
        end
        if (blk158_r0_take_1) begin
        end
        if (blk160_r0_take_0) begin
        end
        if (blk160_r0_take_1) begin
        end
        if (blk161_r0_c7_commit) begin
        end
        if (blk162_r0_c5_active) begin
        end
        if (blk163_r0_take_0) begin
        end
        if (blk163_r0_take_1) begin
        end
        if (blk164_r0_live) begin
        end
        if (blk165_r0_take_0) begin
        end
        if (blk165_r0_take_1) begin
        end
        if (blk167_r0_take_0) begin
        end
        if (blk167_r0_take_1) begin
        end
        if (blk168_r0_c7_commit) begin
        end
        if (blk169_r0_c5_active) begin
        end
        if (blk170_r0_take_0) begin
        end
        if (blk170_r0_take_1) begin
        end
        if (blk171_r0_live) begin
        end
        if (blk172_r0_take_0) begin
        end
        if (blk172_r0_take_1) begin
        end
        if (blk174_r0_take_0) begin
        end
        if (blk174_r0_take_1) begin
        end
        if (blk175_r0_c7_commit) begin
        end
        if (blk176_r0_c5_active) begin
        end
        if (blk177_r0_take_0) begin
        end
        if (blk177_r0_take_1) begin
        end
        if (blk178_r0_live) begin
        end
        if (blk179_r0_take_0) begin
        end
        if (blk179_r0_take_1) begin
        end
        if (blk181_r0_take_0) begin
        end
        if (blk181_r0_take_1) begin
        end
        if (blk182_r0_c7_commit) begin
        end
        if (blk183_r0_c5_active) begin
        end
        if (blk184_r0_take_0) begin
        end
        if (blk184_r0_take_1) begin
        end
        if (blk185_r0_live) begin
        end
        if (blk186_r0_take_0) begin
        end
        if (blk186_r0_take_1) begin
        end
        if (blk188_r0_take_0) begin
        end
        if (blk188_r0_take_1) begin
        end
        if (blk189_r0_c7_commit) begin
        end
        if (blk190_r0_c5_active) begin
        end
        if (blk191_r0_take_0) begin
        end
        if (blk191_r0_take_1) begin
        end
        if (blk192_r0_live) begin
        end
        if (blk193_r0_take_0) begin
        end
        if (blk193_r0_take_1) begin
        end
        if (blk195_r0_take_0) begin
        end
        if (blk195_r0_take_1) begin
        end
        if (blk196_r0_c7_commit) begin
        end
        if (blk197_r0_c5_active) begin
        end
        if (blk198_r0_take_0) begin
        end
        if (blk198_r0_take_1) begin
        end
        if (blk199_r0_live) begin
        end
        if (blk200_r0_take_0) begin
        end
        if (blk200_r0_take_1) begin
        end
        if (blk202_r0_take_0) begin
        end
        if (blk202_r0_take_1) begin
        end
        if (blk203_r0_c7_commit) begin
        end
        if (blk204_r0_c5_active) begin
        end
        if (blk205_r0_take_0) begin
        end
        if (blk205_r0_take_1) begin
        end
        if (blk206_r0_live) begin
        end
        if (blk207_r0_take_0) begin
        end
        if (blk207_r0_take_1) begin
        end
        if (blk209_r0_take_0) begin
        end
        if (blk209_r0_take_1) begin
        end
        if (blk210_r0_c7_commit) begin
        end
        if (blk211_r0_c5_active) begin
        end
        if (blk212_r0_take_0) begin
        end
        if (blk212_r0_take_1) begin
        end
        if (blk213_r0_live) begin
        end
        if (blk214_r0_live) begin
        end
        if (blk215_r0_take_0) begin
        end
        if (blk215_r0_take_1) begin
        end
        if (blk216_r0_c2_active) begin
        end
        if (blk217_r0_live) begin
        end
        if (blk218_r0_take_0) begin
        end
        if (blk218_r0_take_1) begin
        end
        if (blk219_r0_take_0) begin
        end
        if (blk219_r0_take_1) begin
        end
        if (blk220_r0_live) begin
        end
        if (blk221_r0_c7_commit) begin
        end
    end
    if (arch_r4109_c0_we) arch_r4109 <= 4'd8;
    if (blk12_r0_c0_commit) arch_r4110 <= blk12_write_1_0_4110_data;
    if (blk19_r0_c0_commit) arch_r4121 <= blk19_write_1_0_4121_data;
    if (blk26_r0_c0_commit) arch_r4132 <= blk26_write_1_0_4132_data;
    if (blk33_r0_c0_commit) arch_r4143 <= blk33_write_1_0_4143_data;
    if (blk40_r0_c0_commit) arch_r4154 <= blk40_write_1_0_4154_data;
    if (blk47_r0_c0_commit) arch_r4165 <= blk47_write_1_0_4165_data;
    if (blk54_r0_c0_commit) arch_r4176 <= blk54_write_1_0_4176_data;
    if (blk61_r0_c0_commit) arch_r4187 <= blk61_write_1_0_4187_data;
    if (blk70_r0_c0_commit) arch_r4209 <= blk70_write_1_0_4209_data;
    if (arch_r4221_c0_we) arch_r4221 <= direct_out_b95_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r4222_c0_we) arch_r4222 <= direct_out_b95_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4223_c0_we) arch_r4223 <= direct_out_b95_c0_s0_use_e0_exclude_c0_s0;
    if (blk160_r0_c0_commit) arch_r4294 <= blk160_write_1_0_4294_data;
    if (blk167_r0_c0_commit) arch_r4305 <= blk167_write_1_0_4305_data;
    if (blk174_r0_c0_commit) arch_r4316 <= blk174_write_1_0_4316_data;
    if (blk181_r0_c0_commit) arch_r4327 <= blk181_write_1_0_4327_data;
    if (blk188_r0_c0_commit) arch_r4338 <= blk188_write_1_0_4338_data;
    if (blk195_r0_c0_commit) arch_r4349 <= blk195_write_1_0_4349_data;
    if (blk202_r0_c0_commit) arch_r4360 <= blk202_write_1_0_4360_data;
    if (blk209_r0_c0_commit) arch_r4371 <= blk209_write_1_0_4371_data;
    if (arch_r4382_c0_we) arch_r4382 <= direct_out_b219_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4385_c0_we) arch_r4385 <= direct_out_b218_c0_s8_use_e0_exclude_c0_s8;
    if (arch_r4389_c0_we) arch_r4389 <= direct_out_b221_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r4390_c0_we) arch_r4390 <= direct_out_b221_c0_s3_use_e0_exclude_c0_s3;
    if (arch_r4422_c0_we) arch_r4422 <= pipeline_b7_v4422_g0_last;
    if (arch_r4483_c0_we) arch_r4483 <= pipeline_b8_v4483_g0_last;
    if (blk12_r0_c0_commit) arch_r4544 <= blk12_write_1_0_4544_data;
    if (blk12_r0_c0_commit) arch_r4545 <= blk12_write_1_0_4545_data;
    if (blk12_r0_c0_commit) arch_r4546 <= blk12_write_1_0_4546_data;
    if (blk12_r0_c0_commit) arch_r4547 <= blk12_write_1_0_4547_data;
    if (blk12_r0_c0_commit) arch_r4548 <= blk12_write_1_0_4548_data;
    if (blk12_r0_c0_commit) arch_r4549 <= blk12_write_1_0_4549_data;
    if (blk12_r0_c0_commit) arch_r4550 <= blk12_write_1_0_4550_data;
    if (blk19_r0_c0_commit) arch_r4610 <= blk19_write_1_0_4610_data;
    if (blk19_r0_c0_commit) arch_r4611 <= blk19_write_1_0_4611_data;
    if (blk19_r0_c0_commit) arch_r4612 <= blk19_write_1_0_4612_data;
    if (blk19_r0_c0_commit) arch_r4613 <= blk19_write_1_0_4613_data;
    if (blk19_r0_c0_commit) arch_r4614 <= blk19_write_1_0_4614_data;
    if (blk19_r0_c0_commit) arch_r4615 <= blk19_write_1_0_4615_data;
    if (blk19_r0_c0_commit) arch_r4616 <= blk19_write_1_0_4616_data;
    if (blk26_r0_c0_commit) arch_r4676 <= blk26_write_1_0_4676_data;
    if (blk26_r0_c0_commit) arch_r4677 <= blk26_write_1_0_4677_data;
    if (blk26_r0_c0_commit) arch_r4678 <= blk26_write_1_0_4678_data;
    if (blk26_r0_c0_commit) arch_r4679 <= blk26_write_1_0_4679_data;
    if (blk26_r0_c0_commit) arch_r4680 <= blk26_write_1_0_4680_data;
    if (blk26_r0_c0_commit) arch_r4681 <= blk26_write_1_0_4681_data;
    if (blk26_r0_c0_commit) arch_r4682 <= blk26_write_1_0_4682_data;
    if (blk33_r0_c0_commit) arch_r4742 <= blk33_write_1_0_4742_data;
    if (blk33_r0_c0_commit) arch_r4743 <= blk33_write_1_0_4743_data;
    if (blk33_r0_c0_commit) arch_r4744 <= blk33_write_1_0_4744_data;
    if (blk33_r0_c0_commit) arch_r4745 <= blk33_write_1_0_4745_data;
    if (blk33_r0_c0_commit) arch_r4746 <= blk33_write_1_0_4746_data;
    if (blk33_r0_c0_commit) arch_r4747 <= blk33_write_1_0_4747_data;
    if (blk33_r0_c0_commit) arch_r4748 <= blk33_write_1_0_4748_data;
    if (blk40_r0_c0_commit) arch_r4808 <= blk40_write_1_0_4808_data;
    if (blk40_r0_c0_commit) arch_r4809 <= blk40_write_1_0_4809_data;
    if (blk40_r0_c0_commit) arch_r4810 <= blk40_write_1_0_4810_data;
    if (blk40_r0_c0_commit) arch_r4811 <= blk40_write_1_0_4811_data;
    if (blk40_r0_c0_commit) arch_r4812 <= blk40_write_1_0_4812_data;
    if (blk40_r0_c0_commit) arch_r4813 <= blk40_write_1_0_4813_data;
    if (blk40_r0_c0_commit) arch_r4814 <= blk40_write_1_0_4814_data;
    if (blk47_r0_c0_commit) arch_r4874 <= blk47_write_1_0_4874_data;
    if (blk47_r0_c0_commit) arch_r4875 <= blk47_write_1_0_4875_data;
    if (blk47_r0_c0_commit) arch_r4876 <= blk47_write_1_0_4876_data;
    if (blk47_r0_c0_commit) arch_r4877 <= blk47_write_1_0_4877_data;
    if (blk47_r0_c0_commit) arch_r4878 <= blk47_write_1_0_4878_data;
    if (blk47_r0_c0_commit) arch_r4879 <= blk47_write_1_0_4879_data;
    if (blk47_r0_c0_commit) arch_r4880 <= blk47_write_1_0_4880_data;
    if (blk54_r0_c0_commit) arch_r4940 <= blk54_write_1_0_4940_data;
    if (blk54_r0_c0_commit) arch_r4941 <= blk54_write_1_0_4941_data;
    if (blk54_r0_c0_commit) arch_r4942 <= blk54_write_1_0_4942_data;
    if (blk54_r0_c0_commit) arch_r4943 <= blk54_write_1_0_4943_data;
    if (blk54_r0_c0_commit) arch_r4944 <= blk54_write_1_0_4944_data;
    if (blk54_r0_c0_commit) arch_r4945 <= blk54_write_1_0_4945_data;
    if (blk54_r0_c0_commit) arch_r4946 <= blk54_write_1_0_4946_data;
    if (blk61_r0_c0_commit) arch_r5006 <= blk61_write_1_0_5006_data;
    if (blk61_r0_c0_commit) arch_r5007 <= blk61_write_1_0_5007_data;
    if (blk61_r0_c0_commit) arch_r5008 <= blk61_write_1_0_5008_data;
    if (blk61_r0_c0_commit) arch_r5009 <= blk61_write_1_0_5009_data;
    if (blk61_r0_c0_commit) arch_r5010 <= blk61_write_1_0_5010_data;
    if (blk61_r0_c0_commit) arch_r5011 <= blk61_write_1_0_5011_data;
    if (blk61_r0_c0_commit) arch_r5012 <= blk61_write_1_0_5012_data;
    if (arch_r5070_c0_we) arch_r5070 <= direct_out_b70_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r5085_c0_we) arch_r5085 <= direct_out_b96_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r5093_c0_we) arch_r5093 <= 1'd0;
    if (arch_r5094_c0_we) arch_r5094 <= 1'd0;
    if (arch_r5295_c0_we) arch_r5295 <= direct_out_b130_c0_s3_use_e0_exclude_c0_s3;
    if (arch_r5300_c0_we) arch_r5300 <= pipeline_b155_v5300_g0_last;
    if (arch_r5361_c0_we) arch_r5361 <= pipeline_b156_v5361_g0_last;
    if (blk160_r0_c0_commit) arch_r5422 <= blk160_write_1_0_5422_data;
    if (blk160_r0_c0_commit) arch_r5423 <= blk160_write_1_0_5423_data;
    if (blk160_r0_c0_commit) arch_r5424 <= blk160_write_1_0_5424_data;
    if (blk160_r0_c0_commit) arch_r5425 <= blk160_write_1_0_5425_data;
    if (blk160_r0_c0_commit) arch_r5426 <= blk160_write_1_0_5426_data;
    if (blk160_r0_c0_commit) arch_r5427 <= blk160_write_1_0_5427_data;
    if (blk160_r0_c0_commit) arch_r5428 <= blk160_write_1_0_5428_data;
    if (blk167_r0_c0_commit) arch_r5488 <= blk167_write_1_0_5488_data;
    if (blk167_r0_c0_commit) arch_r5489 <= blk167_write_1_0_5489_data;
    if (blk167_r0_c0_commit) arch_r5490 <= blk167_write_1_0_5490_data;
    if (blk167_r0_c0_commit) arch_r5491 <= blk167_write_1_0_5491_data;
    if (blk167_r0_c0_commit) arch_r5492 <= blk167_write_1_0_5492_data;
    if (blk167_r0_c0_commit) arch_r5493 <= blk167_write_1_0_5493_data;
    if (blk167_r0_c0_commit) arch_r5494 <= blk167_write_1_0_5494_data;
    if (blk174_r0_c0_commit) arch_r5554 <= blk174_write_1_0_5554_data;
    if (blk174_r0_c0_commit) arch_r5555 <= blk174_write_1_0_5555_data;
    if (blk174_r0_c0_commit) arch_r5556 <= blk174_write_1_0_5556_data;
    if (blk174_r0_c0_commit) arch_r5557 <= blk174_write_1_0_5557_data;
    if (blk174_r0_c0_commit) arch_r5558 <= blk174_write_1_0_5558_data;
    if (blk174_r0_c0_commit) arch_r5559 <= blk174_write_1_0_5559_data;
    if (blk174_r0_c0_commit) arch_r5560 <= blk174_write_1_0_5560_data;
    if (blk181_r0_c0_commit) arch_r5620 <= blk181_write_1_0_5620_data;
    if (blk181_r0_c0_commit) arch_r5621 <= blk181_write_1_0_5621_data;
    if (blk181_r0_c0_commit) arch_r5622 <= blk181_write_1_0_5622_data;
    if (blk181_r0_c0_commit) arch_r5623 <= blk181_write_1_0_5623_data;
    if (blk181_r0_c0_commit) arch_r5624 <= blk181_write_1_0_5624_data;
    if (blk181_r0_c0_commit) arch_r5625 <= blk181_write_1_0_5625_data;
    if (blk181_r0_c0_commit) arch_r5626 <= blk181_write_1_0_5626_data;
    if (blk188_r0_c0_commit) arch_r5686 <= blk188_write_1_0_5686_data;
    if (blk188_r0_c0_commit) arch_r5687 <= blk188_write_1_0_5687_data;
    if (blk188_r0_c0_commit) arch_r5688 <= blk188_write_1_0_5688_data;
    if (blk188_r0_c0_commit) arch_r5689 <= blk188_write_1_0_5689_data;
    if (blk188_r0_c0_commit) arch_r5690 <= blk188_write_1_0_5690_data;
    if (blk188_r0_c0_commit) arch_r5691 <= blk188_write_1_0_5691_data;
    if (blk188_r0_c0_commit) arch_r5692 <= blk188_write_1_0_5692_data;
    if (blk195_r0_c0_commit) arch_r5752 <= blk195_write_1_0_5752_data;
    if (blk195_r0_c0_commit) arch_r5753 <= blk195_write_1_0_5753_data;
    if (blk195_r0_c0_commit) arch_r5754 <= blk195_write_1_0_5754_data;
    if (blk195_r0_c0_commit) arch_r5755 <= blk195_write_1_0_5755_data;
    if (blk195_r0_c0_commit) arch_r5756 <= blk195_write_1_0_5756_data;
    if (blk195_r0_c0_commit) arch_r5757 <= blk195_write_1_0_5757_data;
    if (blk195_r0_c0_commit) arch_r5758 <= blk195_write_1_0_5758_data;
    if (blk202_r0_c0_commit) arch_r5818 <= blk202_write_1_0_5818_data;
    if (blk202_r0_c0_commit) arch_r5819 <= blk202_write_1_0_5819_data;
    if (blk202_r0_c0_commit) arch_r5820 <= blk202_write_1_0_5820_data;
    if (blk202_r0_c0_commit) arch_r5821 <= blk202_write_1_0_5821_data;
    if (blk202_r0_c0_commit) arch_r5822 <= blk202_write_1_0_5822_data;
    if (blk202_r0_c0_commit) arch_r5823 <= blk202_write_1_0_5823_data;
    if (blk202_r0_c0_commit) arch_r5824 <= blk202_write_1_0_5824_data;
    if (blk209_r0_c0_commit) arch_r5884 <= blk209_write_1_0_5884_data;
    if (blk209_r0_c0_commit) arch_r5885 <= blk209_write_1_0_5885_data;
    if (blk209_r0_c0_commit) arch_r5886 <= blk209_write_1_0_5886_data;
    if (blk209_r0_c0_commit) arch_r5887 <= blk209_write_1_0_5887_data;
    if (blk209_r0_c0_commit) arch_r5888 <= blk209_write_1_0_5888_data;
    if (blk209_r0_c0_commit) arch_r5889 <= blk209_write_1_0_5889_data;
    if (blk209_r0_c0_commit) arch_r5890 <= blk209_write_1_0_5890_data;
    if (operator1_body_operator1_event1_s0) arch_r5949 <= rr_f1_i1_out_scalar_0;
    if (arch_r5965_c0_we) arch_r5965 <= direct_out_b217_c0_s11_use_e0_exclude_c0_s11;
    if (arch_r5985_c0_we) arch_r5985 <= 1'd0;
    if (arch_r6003_c0_we) arch_r6003 <= direct_out_b144_c0_s1_use_e0_exclude_c0_s1;
end

always @(posedge clk) begin
    if (capture_b7_c0_s0_enable_source_issue) lreg_b7_c0_s0_0 <= blk7_write_1_0_4422_data;
    if (capture_b8_c0_s0_enable_source_issue) lreg_b8_c0_s0_0 <= blk8_write_1_0_4483_data;
    if (capture_b14_c0_s0_enable_source_issue) lreg_b14_c0_s0_0 <= direct_out_b14_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b21_c0_s0_enable_source_issue) lreg_b21_c0_s0_0 <= direct_out_b21_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b28_c0_s0_enable_source_issue) lreg_b28_c0_s0_0 <= direct_out_b28_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b35_c0_s0_enable_source_issue) lreg_b35_c0_s0_0 <= direct_out_b35_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b42_c0_s0_enable_source_issue) lreg_b42_c0_s0_0 <= direct_out_b42_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b49_c0_s0_enable_source_issue) lreg_b49_c0_s0_0 <= direct_out_b49_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b56_c0_s0_enable_source_issue) lreg_b56_c0_s0_0 <= direct_out_b56_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b63_c0_s0_enable_source_issue) lreg_b63_c0_s0_0 <= direct_out_b63_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b98_c0_s15_enable_source_issue) lreg_b98_c0_s15_15 <= direct_out_b98_c0_s15_use_e0_exclude_c0_s15;
    if (capture_b98_c0_s18_enable_source_issue) lreg_b98_c0_s18_18 <= direct_out_b98_c0_s17_use_e0_exclude_c0_s17;
    if (capture_b98_c0_s30_enable_source_issue) lreg_b98_c0_s30_30 <= direct_out_b98_c0_s30_use_e0_exclude_c0_s30;
    if (capture_b155_c0_s0_enable_source_issue) lreg_b155_c0_s0_0 <= blk155_write_1_0_5300_data;
    if (capture_b156_c0_s0_enable_source_issue) lreg_b156_c0_s0_0 <= blk156_write_1_0_5361_data;
    if (capture_b162_c0_s0_enable_source_issue) lreg_b162_c0_s0_0 <= direct_out_b162_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b169_c0_s0_enable_source_issue) lreg_b169_c0_s0_0 <= direct_out_b169_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b176_c0_s0_enable_source_issue) lreg_b176_c0_s0_0 <= direct_out_b176_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b183_c0_s0_enable_source_issue) lreg_b183_c0_s0_0 <= direct_out_b183_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b190_c0_s0_enable_source_issue) lreg_b190_c0_s0_0 <= direct_out_b190_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b197_c0_s0_enable_source_issue) lreg_b197_c0_s0_0 <= direct_out_b197_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b204_c0_s0_enable_source_issue) lreg_b204_c0_s0_0 <= direct_out_b204_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b211_c0_s0_enable_source_issue) lreg_b211_c0_s0_0 <= direct_out_b211_c0_s0_use_e0_exclude_c0_s0;
    if (capture_b218_c0_s4_enable_source_issue) lreg_b218_c0_s4_4 <= direct_out_b218_c0_s4_use_e0_exclude_c0_s4;
    if (capture_b218_c0_s6_enable_source_issue) lreg_b218_c0_s6_6 <= direct_out_b218_c0_s6_use_e0_exclude_c0_s6;
    if (capture_b218_c0_s7_enable_source_issue) lreg_b218_c0_s7_7 <= direct_out_b218_c0_s7_use_e0_exclude_c0_s7;
    if (capture_b218_c1_s0_enable_source_physical0_valid) lreg_b218_c1_s0_0 <= lreg_b218_c1_s0_0_wd;
    if (capture_b218_c2_s0_enable_source_physical0_valid) lreg_b218_c2_s0_0 <= lreg_b218_c2_s0_0_wd;
    if (capture_b221_c0_s0_enable_source_issue) lreg_b221_c0_s0_0 <= direct_out_b221_c0_s0_use_e0_exclude_c0_s0;
end

endmodule
