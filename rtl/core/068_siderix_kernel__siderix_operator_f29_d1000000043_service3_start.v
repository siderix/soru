// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f29_d1000000043_service3_start (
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
    output [23:0] stream_pin_endpoint1_field0,
    output [23:0] stream_pin_endpoint1_field1,
    output [23:0] stream_pin_endpoint1_field2,
    output [23:0] stream_pin_endpoint1_field3,
    input [23:0] stream_pin_endpoint1_ingress0,
    input [23:0] stream_pin_endpoint1_ingress1,
    input [23:0] stream_pin_endpoint1_ingress2,
    input [23:0] stream_pin_endpoint1_ingress3,
    output stream_pin_endpoint2_available,
    output stream_pin_endpoint2_handshake,
    output stream_pin_endpoint2_consume,
    output stream_pin_endpoint2_drained,
    output stream_pin_endpoint2_valid,
    output stream_pin_endpoint2_ready,
    input stream_pin_endpoint2_peer,
    output [23:0] stream_pin_endpoint2_field0,
    output [23:0] stream_pin_endpoint2_field1,
    output [23:0] stream_pin_endpoint2_field2,
    output [23:0] stream_pin_endpoint2_field3,
    input [23:0] stream_pin_endpoint2_ingress0,
    input [23:0] stream_pin_endpoint2_ingress1,
    input [23:0] stream_pin_endpoint2_ingress2,
    input [23:0] stream_pin_endpoint2_ingress3,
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
    input stream_pin_endpoint3_available_next,
    output stream_pin_endpoint3_reserved_next,
    output stream_pin_endpoint3_quota_next,
    output [23:0] stream_pin_endpoint3_field0,
    output [23:0] stream_pin_endpoint3_field1,
    output [23:0] stream_pin_endpoint3_field2,
    output [23:0] stream_pin_endpoint3_field3,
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
    output [7:0] stream_pin_endpoint4_field0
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
    string siderix_stream_order;
    string siderix_stream_slot0;
    string siderix_stream_slot1;
    string siderix_stream_iq;
    string siderix_stream_released;
    `endif
    // M14 kernel interface contract:
//   param `order` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `order`
//   param `slot0` (in, stream [96b, 4 field(s), 12B storage], axis, data=96b) → stream `slot0`
//   param `slot1` (in, stream [96b, 4 field(s), 12B storage], axis, data=96b) → stream `slot1`
//   param `iq` (out, stream [96b, 4 field(s), 12B storage], axis, data=96b) → stream `iq`
//   param `released` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `released`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg blk22000006_admission_first_q = 1'd1;
reg blk22000006_token_first_s0 = 1'd0;
reg blk22000006_token_first_s1 = 1'd0;
reg blk22000006_token_last_token_s0 = 1'd0;
reg blk22000006_token_last_token_s1 = 1'd0;
reg blk22000006_r0_pending_q = 1'd1;
reg blk22000007_admission_first_q = 1'd1;
reg blk22000007_token_first_s0 = 1'd0;
reg blk22000007_token_first_s1 = 1'd0;
reg blk22000007_token_last_token_s0 = 1'd0;
reg blk22000007_token_last_token_s1 = 1'd0;
reg blk22000007_r0_pending_q = 1'd1;
reg scalar_egress_pending_q = 1'd0;
reg blk22000000_r0_token_q = 1'd0;
reg blk22000001_r0_token_q = 1'd0;
reg blk22000002_r0_token_q = 1'd0;
reg blk22000003_r0_token_q = 1'd0;
reg blk22000004_r0_token_q = 1'd0;
reg blk22000005_r0_token_q = 1'd0;
reg blk22000006_r0_token_q = 1'd0;
reg [1:0] blk22000006_valid_q = 2'd0;
reg [31:0] blk22000006_admission_index_q = 32'd0;
reg blk22000006_admission_started_q = 1'd0;
reg blk22000007_r0_token_q = 1'd0;
reg [1:0] blk22000007_valid_q = 2'd0;
reg [31:0] blk22000007_admission_index_q = 32'd0;
reg blk22000007_admission_started_q = 1'd0;
reg stream_capture_b0_c0_p0_full_r0 = 1'd0;
reg stream_capture_b0_c0_p0_acquired_q = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b6_c0_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_capture_b7_c0_p2_full_r0 = 1'd0;
reg input_capture_p2_owner_q = 1'd0;
reg endpoint2_ready_q = 1'd0;
reg stream_reserved_b6_p3 = 1'd0;
reg stream_reserved_b7_p3 = 1'd0;
reg scalar_stage_r0 = 1'd0;
reg [11:0] pipeline_b6_v4097_g0_q = 12'd0;
reg [11:0] pipeline_b7_v4099_g0_q = 12'd0;
reg [16:0] pipeline_b6_v4108_g0_q = 17'd0;
reg [16:0] pipeline_b6_v4109_g0_q = 17'd0;
reg [16:0] pipeline_b6_v4110_g0_q = 17'd0;
reg [16:0] pipeline_b6_v4111_g0_q = 17'd0;
reg [16:0] pipeline_b7_v4115_g0_q = 17'd0;
reg [16:0] pipeline_b7_v4116_g0_q = 17'd0;
reg [16:0] pipeline_b7_v4117_g0_q = 17'd0;
reg [16:0] pipeline_b7_v4118_g0_q = 17'd0;
wire scalar_entry_available = (!((((((((blk22000000_r0_token_q | blk22000001_r0_token_q) | blk22000002_r0_token_q) | blk22000003_r0_token_q) | blk22000004_r0_token_q) | blk22000005_r0_token_q) | blk22000006_r0_token_q) | blk22000007_r0_token_q) | scalar_egress_pending_q));
wire blk22000000_r0_live;
wire blk22000000_r0_c0_active = (blk22000000_r0_live & (!scalar_stage_r0));
wire blk22000000_r0_c1_active = (blk22000000_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk22000000_r0_c0_commit;
wire direct_out_b22000000_c1_s0_use_e1_exclude_c1_s0;
wire blk22000001_r0_live = blk22000001_r0_token_q;
wire blk22000002_r0_live = blk22000002_r0_token_q;
wire blk22000003_r0_live = blk22000003_r0_token_q;
wire blk22000004_r0_live = blk22000004_r0_token_q;
wire blk22000005_r0_live = blk22000005_r0_token_q;
wire blk22000005_r0_c0_commit = (blk22000005_r0_live & stream_pin_endpoint4_available);
wire [8:0] direct_out_b22000005_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b22000005_c0_s1_use_e0_exclude_c0_s1 = direct_out_b22000005_c0_s0_use_e0_exclude_c0_s0[0];
wire [31:0] blk22000006_admission_next_use_e0 = ((blk22000006_admission_started_q ? blk22000006_admission_index_q : 32'd2048) + 32'd4294967295);
wire blk22000006_admission_last_use_e0 = (!($signed(32'd0) < $signed(blk22000006_admission_next_use_e0)));
wire blk22000006_admission_first = blk22000006_admission_first_q;
wire blk22000006_r0_preparation;
wire blk22000006_r0_admit;
wire blk22000006_r0_preparation_next;
wire blk22000006_r0_drain_last = blk22000006_token_last_token_s0;
wire blk22000006_r0_live = blk22000006_r0_token_q;
wire blk22000006_r0_c1_active = (blk22000006_r0_live & (((blk22000006_valid_q >> 1'd0) & 1'b1) != 1'b0));
wire blk22000006_r0_c0_selected = (blk22000006_r0_admit & blk22000006_r0_live);
wire blk22000006_r0_c1_selected = (blk22000006_r0_c1_active & blk22000006_r0_live);
wire [10:0] pipeline_b6_v4097_g0_read_e0_w11u = (blk22000006_admission_first ? 11'd0 : pipeline_b6_v4097_g0_q);
wire [10:0] direct_out_b22000006_c0_s0_use_e0_exclude_c0_s0 = (pipeline_b6_v4097_g0_read_e0_w11u + 11'd2047);
wire [11:0] phi_resize_b6_r4097_to_b6_e0_use_e0 = {{1{1'b0}}, direct_out_b22000006_c0_s0_use_e0_exclude_c0_s0};
wire [1:0] blk22000006_valid_next_use_e0 = (((blk22000006_valid_q & (2'd3 ^ {{1{1'b0}}, blk22000006_r0_c1_selected})) << 1) | {{1{1'b0}}, blk22000006_r0_admit});
wire [16:0] pipeline_b6_v4111_g0_read_e1_w17s = pipeline_b6_v4111_g0_q;
wire [16:0] pipeline_b6_v4108_g0_read_e1_w17s = pipeline_b6_v4108_g0_q;
wire [16:0] pipeline_b6_v4109_g0_read_e1_w17s = pipeline_b6_v4109_g0_q;
wire [16:0] pipeline_b6_v4110_g0_read_e1_w17s = pipeline_b6_v4110_g0_q;
wire [31:0] blk22000007_admission_next_use_e0 = ((blk22000007_admission_started_q ? blk22000007_admission_index_q : 32'd2048) + 32'd4294967295);
wire blk22000007_admission_last_use_e0 = (!($signed(32'd0) < $signed(blk22000007_admission_next_use_e0)));
wire blk22000007_admission_first = blk22000007_admission_first_q;
wire blk22000007_r0_preparation;
wire blk22000007_r0_admit;
wire blk22000007_r0_preparation_next;
wire blk22000007_r0_drain_last = blk22000007_token_last_token_s0;
wire blk22000007_r0_live = blk22000007_r0_token_q;
wire blk22000007_r0_c1_active = (blk22000007_r0_live & (((blk22000007_valid_q >> 1'd0) & 1'b1) != 1'b0));
wire blk22000007_r0_c0_selected = (blk22000007_r0_admit & blk22000007_r0_live);
wire blk22000007_r0_c1_selected = (blk22000007_r0_c1_active & blk22000007_r0_live);
wire [10:0] pipeline_b7_v4099_g0_read_e0_w11u = (blk22000007_admission_first ? 11'd0 : pipeline_b7_v4099_g0_q);
wire [10:0] direct_out_b22000007_c0_s0_use_e0_exclude_c0_s0 = (pipeline_b7_v4099_g0_read_e0_w11u + 11'd2047);
wire [11:0] phi_resize_b7_r4099_to_b7_e0_use_e0 = {{1{1'b0}}, direct_out_b22000007_c0_s0_use_e0_exclude_c0_s0};
wire [1:0] blk22000007_valid_next_use_e0 = (((blk22000007_valid_q & (2'd3 ^ {{1{1'b0}}, blk22000007_r0_c1_selected})) << 1) | {{1{1'b0}}, blk22000007_r0_admit});
wire [16:0] pipeline_b7_v4118_g0_read_e1_w17s = pipeline_b7_v4118_g0_q;
wire [16:0] pipeline_b7_v4115_g0_read_e1_w17s = pipeline_b7_v4115_g0_q;
wire [16:0] pipeline_b7_v4116_g0_read_e1_w17s = pipeline_b7_v4116_g0_q;
wire [16:0] pipeline_b7_v4117_g0_read_e1_w17s = pipeline_b7_v4117_g0_q;
wire blk22000000_r0_take_0 = (blk22000000_r0_c1_active & direct_out_b22000000_c1_s0_use_e1_exclude_c1_s0);
wire blk22000000_r0_take_1 = (blk22000000_r0_c1_active & (!direct_out_b22000000_c1_s0_use_e1_exclude_c1_s0));
wire blk22000006_r0_take_0 = (blk22000006_r0_c1_selected & blk22000006_r0_drain_last);
wire blk22000007_r0_take_0 = (blk22000007_r0_c1_selected & blk22000007_r0_drain_last);
wire service_reissue = (control_pin_launch_level & scalar_entry_available);
wire blk22000000_r0_reset = (blk22000000_r0_take_0 | blk22000000_r0_take_1);
wire blk22000006_r0_reset = (blk22000001_r0_live | blk22000006_r0_take_0);
wire blk22000006_r0_live_next = (blk22000001_r0_live | (blk22000006_r0_token_q & (!blk22000006_r0_take_0)));
wire blk22000007_r0_reset = (blk22000002_r0_live | blk22000007_r0_take_0);
wire blk22000007_r0_live_next = (blk22000002_r0_live | (blk22000007_r0_token_q & (!blk22000007_r0_take_0)));
wire stream_capture_b0_c0_p0_take_r0;
wire stream_capture_b0_c0_p0_ready_r0 = (stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0);
wire stream_capture_b0_c0_p0_write = ((blk22000000_r0_c0_commit & (!(stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0))) | stream_capture_b0_c0_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b6_c0_p1_take_r0;
wire stream_capture_b6_c0_p1_admission_ready_r0 = (stream_capture_b6_c0_p1_full_r0 | stream_capture_b6_c0_p1_take_r0);
wire input_capture_p1_next_owner = (((blk22000006_r0_preparation_next & stream_pin_endpoint3_available_next) & (!((stream_capture_b6_c0_p1_full_r0 | stream_capture_b6_c0_p1_take_r0) & (!blk22000006_r0_admit)))) ? 1'd0 : input_capture_p1_owner_q);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b7_c0_p2_take_r0;
wire stream_capture_b7_c0_p2_admission_ready_r0 = (stream_capture_b7_c0_p2_full_r0 | stream_capture_b7_c0_p2_take_r0);
wire input_capture_p2_next_owner = (((blk22000007_r0_preparation_next & stream_pin_endpoint3_available_next) & (!((stream_capture_b7_c0_p2_full_r0 | stream_capture_b7_c0_p2_take_r0) & (!blk22000007_r0_admit)))) ? 1'd0 : input_capture_p2_owner_q);
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire [23:0] stream_payload_b6_c1_p3_r0_f0 = {{7{(($signed(pipeline_b6_v4111_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b6_v4111_g0_read_e1_w17s};
wire [23:0] stream_payload_b6_c1_p3_r0_f1 = {{7{(($signed(pipeline_b6_v4108_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b6_v4108_g0_read_e1_w17s};
wire [23:0] stream_payload_b6_c1_p3_r0_f2 = {{7{(($signed(pipeline_b6_v4109_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b6_v4109_g0_read_e1_w17s};
wire [23:0] stream_payload_b6_c1_p3_r0_f3 = {{7{(($signed(pipeline_b6_v4110_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b6_v4110_g0_read_e1_w17s};
wire [23:0] stream_payload_b7_c1_p3_r0_f0 = {{7{(($signed(pipeline_b7_v4118_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b7_v4118_g0_read_e1_w17s};
wire [23:0] stream_payload_b7_c1_p3_r0_f1 = {{7{(($signed(pipeline_b7_v4115_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b7_v4115_g0_read_e1_w17s};
wire [23:0] stream_payload_b7_c1_p3_r0_f2 = {{7{(($signed(pipeline_b7_v4116_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b7_v4116_g0_read_e1_w17s};
wire [23:0] stream_payload_b7_c1_p3_r0_f3 = {{7{(($signed(pipeline_b7_v4117_g0_read_e1_w17s) < 17'sd0) ? 1'b1 : 1'b0)}}, pipeline_b7_v4117_g0_read_e1_w17s};
wire [23:0] stream_enqueue_p3_field0 = (blk22000007_r0_c1_selected ? stream_payload_b7_c1_p3_r0_f0 : stream_payload_b6_c1_p3_r0_f0);
wire [23:0] stream_enqueue_p3_field1 = (blk22000007_r0_c1_selected ? stream_payload_b7_c1_p3_r0_f1 : stream_payload_b6_c1_p3_r0_f1);
wire [23:0] stream_enqueue_p3_field2 = (blk22000007_r0_c1_selected ? stream_payload_b7_c1_p3_r0_f2 : stream_payload_b6_c1_p3_r0_f2);
wire [23:0] stream_enqueue_p3_field3 = (blk22000007_r0_c1_selected ? stream_payload_b7_c1_p3_r0_f3 : stream_payload_b6_c1_p3_r0_f3);
wire endpoint3_reserved_next = (((stream_reserved_b6_p3 + blk22000006_r0_admit) - blk22000006_r0_c1_selected) + ((stream_reserved_b7_p3 + blk22000007_r0_admit) - blk22000007_r0_c1_selected));
wire endpoint3_quota_next = (blk22000006_r0_preparation_next | blk22000007_r0_preparation_next);
wire endpoint3_reserved = (stream_reserved_b6_p3 + stream_reserved_b7_p3);
wire endpoint3_quota = (blk22000006_r0_preparation | blk22000007_r0_preparation);
wire endpoint3_enqueue = (blk22000006_r0_c1_selected | blk22000007_r0_c1_selected);
wire [7:0] stream_payload_b5_c0_p4_r0_f0 = {{7{1'b0}}, direct_out_b22000005_c0_s1_use_e0_exclude_c0_s1};
wire blk22000000_write_1_0_4096_data = stream_pin_endpoint0_ingress0[0];
wire [16:0] blk22000006_write_1_0_4111_data = stream_pin_endpoint1_ingress0[16:0];
wire [16:0] blk22000006_write_1_0_4108_data = stream_pin_endpoint1_ingress1[16:0];
wire [16:0] blk22000006_write_1_0_4109_data = stream_pin_endpoint1_ingress2[16:0];
wire [16:0] blk22000006_write_1_0_4110_data = stream_pin_endpoint1_ingress3[16:0];
wire [16:0] blk22000007_write_1_0_4118_data = stream_pin_endpoint2_ingress0[16:0];
wire [16:0] blk22000007_write_1_0_4115_data = stream_pin_endpoint2_ingress1[16:0];
wire [16:0] blk22000007_write_1_0_4116_data = stream_pin_endpoint2_ingress2[16:0];
wire [16:0] blk22000007_write_1_0_4117_data = stream_pin_endpoint2_ingress3[16:0];
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg arch_r4096;
initial arch_r4096 = 0;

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
assign stream_pin_endpoint1_field1 = stream_pin_endpoint1_ingress1;
assign stream_pin_endpoint1_field2 = stream_pin_endpoint1_ingress2;
assign stream_pin_endpoint1_field3 = stream_pin_endpoint1_ingress3;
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
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = endpoint3_reserved;
assign stream_pin_endpoint3_quota = endpoint3_quota;
assign stream_pin_endpoint3_enqueue = endpoint3_enqueue;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_reserved_next = endpoint3_reserved_next;
assign stream_pin_endpoint3_quota_next = endpoint3_quota_next;
assign stream_pin_endpoint3_field0 = stream_enqueue_p3_field0;
assign stream_pin_endpoint3_field1 = stream_enqueue_p3_field1;
assign stream_pin_endpoint3_field2 = stream_enqueue_p3_field2;
assign stream_pin_endpoint3_field3 = stream_enqueue_p3_field3;
assign stream_pin_endpoint4_consume = 1'd0;
assign stream_pin_endpoint4_ready = 1'd0;
assign stream_pin_endpoint4_reserved = 1'd0;
assign stream_pin_endpoint4_quota = blk22000005_r0_live;
assign stream_pin_endpoint4_enqueue = blk22000005_r0_c0_commit;
assign stream_pin_endpoint4_release = 1'd0;
assign stream_pin_endpoint4_publication = 1'd1;
assign stream_pin_endpoint4_field0 = stream_payload_b5_c0_p4_r0_f0;
assign blk22000000_r0_live = (blk22000000_r0_token_q | service_reissue);
assign blk22000000_r0_c0_commit = (blk22000000_r0_c0_active & stream_capture_b0_c0_p0_ready_r0);
wire blk22000000_r0_step = (blk22000000_r0_live & ((!blk22000000_r0_c0_active) | stream_capture_b0_c0_p0_ready_r0));
assign direct_out_b22000000_c1_s0_use_e1_exclude_c1_s0 = arch_r4096;
assign direct_out_b22000005_c0_s0_use_e0_exclude_c0_s0 = ({{8{1'b0}}, arch_r4096} & 9'd255);
wire blk22000006_admission_last_token = (blk22000006_r0_admit & blk22000006_admission_last_use_e0);
assign blk22000006_r0_preparation = (blk22000006_r0_live & blk22000006_r0_pending_q);
assign blk22000006_r0_admit = (((blk22000006_r0_live & blk22000006_r0_pending_q) & stream_pin_endpoint3_available) & stream_capture_b6_c0_p1_admission_ready_r0);
assign blk22000006_r0_preparation_next = (blk22000006_r0_live_next & (blk22000006_r0_reset ? 1'd1 : (blk22000006_r0_pending_q & (!(blk22000006_r0_admit & blk22000006_admission_last_use_e0)))));
wire blk22000007_admission_last_token = (blk22000007_r0_admit & blk22000007_admission_last_use_e0);
assign blk22000007_r0_preparation = (blk22000007_r0_live & blk22000007_r0_pending_q);
assign blk22000007_r0_admit = (((blk22000007_r0_live & blk22000007_r0_pending_q) & stream_pin_endpoint3_available) & stream_capture_b7_c0_p2_admission_ready_r0);
assign blk22000007_r0_preparation_next = (blk22000007_r0_live_next & (blk22000007_r0_reset ? 1'd1 : (blk22000007_r0_pending_q & (!(blk22000007_r0_admit & blk22000007_admission_last_use_e0)))));
assign stream_capture_b0_c0_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(endpoint0_ready & (!endpoint0_handshake))) & (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk22000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk22000005_r0_c0_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0))))) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b6_c0_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
assign stream_capture_b7_c0_p2_take_r0 = (endpoint2_handshake & (!input_capture_p2_owner_q));
always @(posedge clk) begin
    if (!rst_n) blk22000006_admission_first_q <= 1'd1;
    else blk22000006_admission_first_q <= (blk22000006_r0_admit ? blk22000006_admission_last_token : blk22000006_admission_first_q);
    if (!rst_n) blk22000006_token_first_s0 <= 1'd0;
    else blk22000006_token_first_s0 <= blk22000006_admission_first;
    if (!rst_n) blk22000006_token_first_s1 <= 1'd0;
    else blk22000006_token_first_s1 <= blk22000006_token_first_s0;
    if (!rst_n) blk22000006_token_last_token_s0 <= 1'd0;
    else blk22000006_token_last_token_s0 <= blk22000006_admission_last_token;
    if (!rst_n) blk22000006_token_last_token_s1 <= 1'd0;
    else blk22000006_token_last_token_s1 <= blk22000006_token_last_token_s0;
    if (!rst_n) blk22000006_r0_pending_q <= 1'd1;
    else blk22000006_r0_pending_q <= (blk22000006_r0_reset ? 1'd1 : (blk22000006_r0_pending_q & (!(blk22000006_r0_admit & blk22000006_admission_last_use_e0))));
    if (!rst_n) blk22000007_admission_first_q <= 1'd1;
    else blk22000007_admission_first_q <= (blk22000007_r0_admit ? blk22000007_admission_last_token : blk22000007_admission_first_q);
    if (!rst_n) blk22000007_token_first_s0 <= 1'd0;
    else blk22000007_token_first_s0 <= blk22000007_admission_first;
    if (!rst_n) blk22000007_token_first_s1 <= 1'd0;
    else blk22000007_token_first_s1 <= blk22000007_token_first_s0;
    if (!rst_n) blk22000007_token_last_token_s0 <= 1'd0;
    else blk22000007_token_last_token_s0 <= blk22000007_admission_last_token;
    if (!rst_n) blk22000007_token_last_token_s1 <= 1'd0;
    else blk22000007_token_last_token_s1 <= blk22000007_token_last_token_s0;
    if (!rst_n) blk22000007_r0_pending_q <= 1'd1;
    else blk22000007_r0_pending_q <= (blk22000007_r0_reset ? 1'd1 : (blk22000007_r0_pending_q & (!(blk22000007_r0_admit & blk22000007_admission_last_use_e0))));
    if (!rst_n) scalar_egress_pending_q <= 1'd0;
    else scalar_egress_pending_q <= ((scalar_egress_pending_q | blk22000005_r0_c0_commit) & (!(scalar_egress_pending_q & (stream_pin_endpoint3_drained & stream_pin_endpoint4_drained))));
    if (!rst_n) blk22000000_r0_token_q <= 1'd0;
    else blk22000000_r0_token_q <= ((blk22000000_r0_token_q | service_reissue) & (!(blk22000000_r0_take_0 | blk22000000_r0_take_1)));
    if (!rst_n) blk22000001_r0_token_q <= 1'd0;
    else blk22000001_r0_token_q <= (blk22000000_r0_take_1 | (blk22000001_r0_token_q & (!blk22000001_r0_live)));
    if (!rst_n) blk22000002_r0_token_q <= 1'd0;
    else blk22000002_r0_token_q <= (blk22000000_r0_take_0 | (blk22000002_r0_token_q & (!blk22000002_r0_live)));
    if (!rst_n) blk22000003_r0_token_q <= 1'd0;
    else blk22000003_r0_token_q <= (blk22000007_r0_take_0 | (blk22000003_r0_token_q & (!blk22000003_r0_live)));
    if (!rst_n) blk22000004_r0_token_q <= 1'd0;
    else blk22000004_r0_token_q <= (blk22000006_r0_take_0 | (blk22000004_r0_token_q & (!blk22000004_r0_live)));
    if (!rst_n) blk22000005_r0_token_q <= 1'd0;
    else blk22000005_r0_token_q <= ((blk22000003_r0_live | blk22000004_r0_live) | (blk22000005_r0_token_q & (!blk22000005_r0_c0_commit)));
    if (!rst_n) blk22000006_r0_token_q <= 1'd0;
    else blk22000006_r0_token_q <= (blk22000001_r0_live | (blk22000006_r0_token_q & (!blk22000006_r0_take_0)));
    if (!rst_n) blk22000006_valid_q <= 2'd0;
    else blk22000006_valid_q <= blk22000006_valid_next_use_e0;
    if (!rst_n) blk22000006_admission_index_q <= 32'd0;
    else blk22000006_admission_index_q <= (blk22000006_r0_admit ? blk22000006_admission_next_use_e0 : blk22000006_admission_index_q);
    if (!rst_n) blk22000006_admission_started_q <= 1'd0;
    else blk22000006_admission_started_q <= (blk22000006_r0_admit ? (!blk22000006_admission_last_use_e0) : blk22000006_admission_started_q);
    if (!rst_n) blk22000007_r0_token_q <= 1'd0;
    else blk22000007_r0_token_q <= (blk22000002_r0_live | (blk22000007_r0_token_q & (!blk22000007_r0_take_0)));
    if (!rst_n) blk22000007_valid_q <= 2'd0;
    else blk22000007_valid_q <= blk22000007_valid_next_use_e0;
    if (!rst_n) blk22000007_admission_index_q <= 32'd0;
    else blk22000007_admission_index_q <= (blk22000007_r0_admit ? blk22000007_admission_next_use_e0 : blk22000007_admission_index_q);
    if (!rst_n) blk22000007_admission_started_q <= 1'd0;
    else blk22000007_admission_started_q <= (blk22000007_r0_admit ? (!blk22000007_admission_last_use_e0) : blk22000007_admission_started_q);
    if (!rst_n) stream_capture_b0_c0_p0_full_r0 <= 1'd0;
    else stream_capture_b0_c0_p0_full_r0 <= (((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk22000005_r0_c0_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0));
    if (!rst_n) stream_capture_b0_c0_p0_acquired_q <= 1'd0;
    else stream_capture_b0_c0_p0_acquired_q <= ((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((endpoint0_ready & (!endpoint0_handshake)) | (((!((stream_capture_b0_c0_p0_acquired_q | stream_capture_b0_c0_p0_take_r0) & (!service_reissue))) & (blk22000000_r0_live | service_reissue)) & (!(((stream_capture_b0_c0_p0_full_r0 | stream_capture_b0_c0_p0_take_r0) & (!blk22000005_r0_c0_commit)) | (stream_capture_b0_c0_p0_full_r0 & stream_capture_b0_c0_p0_take_r0)))));
    if (!rst_n) stream_capture_b6_c0_p1_full_r0 <= 1'd0;
    else stream_capture_b6_c0_p1_full_r0 <= ((stream_capture_b6_c0_p1_full_r0 | stream_capture_b6_c0_p1_take_r0) & (!blk22000006_r0_admit));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((blk22000006_r0_preparation_next & stream_pin_endpoint3_available_next) & (!((stream_capture_b6_c0_p1_full_r0 | stream_capture_b6_c0_p1_take_r0) & (!blk22000006_r0_admit))));
    if (!rst_n) stream_capture_b7_c0_p2_full_r0 <= 1'd0;
    else stream_capture_b7_c0_p2_full_r0 <= ((stream_capture_b7_c0_p2_full_r0 | stream_capture_b7_c0_p2_take_r0) & (!blk22000007_r0_admit));
    if (!rst_n) input_capture_p2_owner_q <= 1'd0;
    else input_capture_p2_owner_q <= input_capture_p2_next_owner;
    if (!rst_n) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ((blk22000007_r0_preparation_next & stream_pin_endpoint3_available_next) & (!((stream_capture_b7_c0_p2_full_r0 | stream_capture_b7_c0_p2_take_r0) & (!blk22000007_r0_admit))));
    if (!rst_n) stream_reserved_b6_p3 <= 1'd0;
    else stream_reserved_b6_p3 <= ((stream_reserved_b6_p3 + blk22000006_r0_admit) - blk22000006_r0_c1_selected);
    if (!rst_n) stream_reserved_b7_p3 <= 1'd0;
    else stream_reserved_b7_p3 <= ((stream_reserved_b7_p3 + blk22000007_r0_admit) - blk22000007_r0_c1_selected);
    if (!rst_n) scalar_stage_r0 <= 1'd0;
    else scalar_stage_r0 <= (blk22000000_r0_reset ? 1'd0 : ((blk22000000_r0_live & (blk22000000_r0_step & (!blk22000000_r0_c1_active))) ? (scalar_stage_r0 + 1'd1) : scalar_stage_r0));
    pipeline_b6_v4097_g0_q <= (blk22000006_r0_c0_selected ? phi_resize_b6_r4097_to_b6_e0_use_e0 : pipeline_b6_v4097_g0_q);
    pipeline_b7_v4099_g0_q <= (blk22000007_r0_c0_selected ? phi_resize_b7_r4099_to_b7_e0_use_e0 : pipeline_b7_v4099_g0_q);
    pipeline_b6_v4108_g0_q <= (stream_capture_b6_c0_p1_take_r0 ? blk22000006_write_1_0_4108_data : pipeline_b6_v4108_g0_q);
    pipeline_b6_v4109_g0_q <= (stream_capture_b6_c0_p1_take_r0 ? blk22000006_write_1_0_4109_data : pipeline_b6_v4109_g0_q);
    pipeline_b6_v4110_g0_q <= (stream_capture_b6_c0_p1_take_r0 ? blk22000006_write_1_0_4110_data : pipeline_b6_v4110_g0_q);
    pipeline_b6_v4111_g0_q <= (stream_capture_b6_c0_p1_take_r0 ? blk22000006_write_1_0_4111_data : pipeline_b6_v4111_g0_q);
    pipeline_b7_v4115_g0_q <= (stream_capture_b7_c0_p2_take_r0 ? blk22000007_write_1_0_4115_data : pipeline_b7_v4115_g0_q);
    pipeline_b7_v4116_g0_q <= (stream_capture_b7_c0_p2_take_r0 ? blk22000007_write_1_0_4116_data : pipeline_b7_v4116_g0_q);
    pipeline_b7_v4117_g0_q <= (stream_capture_b7_c0_p2_take_r0 ? blk22000007_write_1_0_4117_data : pipeline_b7_v4117_g0_q);
    pipeline_b7_v4118_g0_q <= (stream_capture_b7_c0_p2_take_r0 ? blk22000007_write_1_0_4118_data : pipeline_b7_v4118_g0_q);
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, blk22000006_r0_c1_selected} + {{1{1'b0}}, blk22000007_r0_c1_selected})))))) $fatal(1, "schedule assertion: stream_enqueue_p3_one_writer");
end
`endif
`endif

// Architectural write networks (one-hot per context row)

always @(posedge clk) begin
    if (!rst_n) begin
    end else begin
        if (blk22000000_r0_live) begin
        end
        if (blk22000001_r0_live) begin
        end
        if (blk22000002_r0_live) begin
        end
        if (blk22000003_r0_live) begin
        end
        if (blk22000004_r0_live) begin
        end
        if (blk22000005_r0_live) begin
        end
        if (blk22000006_r0_live) begin
        end
        if (blk22000007_r0_live) begin
        end
        if (blk22000000_r0_take_0) begin
        end
        if (blk22000000_r0_take_1) begin
        end
        if (blk22000001_r0_live) begin
        end
        if (blk22000002_r0_live) begin
        end
        if (blk22000003_r0_live) begin
        end
        if (blk22000004_r0_live) begin
        end
        if (blk22000005_r0_c0_commit) begin
        end
        if (blk22000006_r0_take_0) begin
        end
        if (blk22000007_r0_take_0) begin
        end
    end
    if (stream_capture_b0_c0_p0_write) arch_r4096 <= blk22000000_write_1_0_4096_data;
end

endmodule
