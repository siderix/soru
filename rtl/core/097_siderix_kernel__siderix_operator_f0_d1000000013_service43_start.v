// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f0_d1000000013_service43_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    output control_pin_reset_ready,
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
    input [31:0] stream_pin_endpoint0_ingress0,
    input [31:0] stream_pin_endpoint0_ingress1,
    input [31:0] stream_pin_endpoint0_ingress2,
    input [31:0] stream_pin_endpoint0_ingress3,
    input [31:0] stream_pin_endpoint0_ingress4,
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
    output [31:0] stream_pin_endpoint1_field9,
    output [31:0] stream_pin_endpoint1_field10,
    output [31:0] stream_pin_endpoint1_field11,
    output [31:0] stream_pin_endpoint1_field12,
    output [31:0] stream_pin_endpoint1_field13,
    output [31:0] stream_pin_endpoint1_field14,
    output [31:0] stream_pin_endpoint1_field15,
    input [31:0] stream_pin_endpoint1_ingress0,
    input [31:0] stream_pin_endpoint1_ingress1,
    input [31:0] stream_pin_endpoint1_ingress2,
    input [31:0] stream_pin_endpoint1_ingress3,
    input [31:0] stream_pin_endpoint1_ingress4,
    input [31:0] stream_pin_endpoint1_ingress5,
    input [31:0] stream_pin_endpoint1_ingress6,
    input [31:0] stream_pin_endpoint1_ingress7,
    input [31:0] stream_pin_endpoint1_ingress8,
    input [31:0] stream_pin_endpoint1_ingress9,
    input [31:0] stream_pin_endpoint1_ingress10,
    input [31:0] stream_pin_endpoint1_ingress11,
    input [31:0] stream_pin_endpoint1_ingress12,
    input [31:0] stream_pin_endpoint1_ingress13,
    input [31:0] stream_pin_endpoint1_ingress14,
    input [31:0] stream_pin_endpoint1_ingress15,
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
    input stream_pin_endpoint2_available_next,
    output stream_pin_endpoint2_reserved_next,
    output stream_pin_endpoint2_quota_next,
    output [7:0] stream_pin_endpoint2_field0,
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
    input stream_pin_endpoint4_available_next,
    output stream_pin_endpoint4_reserved_next,
    output stream_pin_endpoint4_quota_next,
    output [15:0] stream_pin_endpoint4_field0,
    output [15:0] stream_pin_endpoint4_field1,
    output [15:0] stream_pin_endpoint4_field2,
    output [15:0] stream_pin_endpoint4_field3,
    output [15:0] stream_pin_endpoint4_field4,
    output [15:0] stream_pin_endpoint4_field5,
    output [15:0] stream_pin_endpoint4_field6,
    output [15:0] stream_pin_endpoint4_field7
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
    string siderix_stream_store;
    string siderix_stream_replies;
    string siderix_stream_consumed;
    string siderix_stream_outcomes;
    string siderix_stream_elements;
    `endif
    // M14 kernel interface contract:
//   param `store` (in, stream [160b, 5 field(s), 20B storage], axis, data=160b) → stream `store`
//   param `replies` (in, stream [512b, 16 field(s), 64B storage], axis, data=512b) → stream `replies`
//   param `consumed` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `consumed`
//   param `outcomes` (out, stream [64b, 2 field(s), 8B storage], axis, data=64b) → stream `outcomes`
//   param `elements` (out, stream [128b, 8 field(s), 16B storage], axis, data=128b) → stream `elements`
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

(* DONT_TOUCH = "TRUE" *)
reg scope_reset_n_q = 1'd0;
reg bank18_reset_ready_q = 1'd0;
reg [5:0] bank18_reset_cycle_q = 6'd0;
reg bank26_reset_ready_q = 1'd0;
reg [13:0] bank26_reset_cycle_q = 14'd0;
reg bank30_reset_ready_q = 1'd0;
reg [13:0] bank30_reset_cycle_q = 14'd0;
reg bank34_reset_ready_q = 1'd0;
reg [13:0] bank34_reset_cycle_q = 14'd0;
reg bank38_reset_ready_q = 1'd0;
reg [13:0] bank38_reset_cycle_q = 14'd0;
reg bank42_reset_ready_q = 1'd0;
reg [13:0] bank42_reset_cycle_q = 14'd0;
reg bank46_reset_ready_q = 1'd0;
reg [13:0] bank46_reset_cycle_q = 14'd0;
reg bank50_reset_ready_q = 1'd0;
reg [13:0] bank50_reset_cycle_q = 14'd0;
reg bank54_reset_ready_q = 1'd0;
reg [13:0] bank54_reset_cycle_q = 14'd0;
reg bank58_reset_ready_q = 1'd0;
reg [13:0] bank58_reset_cycle_q = 14'd0;
reg bank62_reset_ready_q = 1'd0;
reg [13:0] bank62_reset_cycle_q = 14'd0;
reg bank66_reset_ready_q = 1'd0;
reg [13:0] bank66_reset_cycle_q = 14'd0;
reg bank70_reset_ready_q = 1'd0;
reg [13:0] bank70_reset_cycle_q = 14'd0;
reg blk12000001_admission_first_q = 1'd1;
reg blk12000001_token_first_s0 = 1'd0;
reg blk12000001_token_first_s1 = 1'd0;
reg blk12000001_token_first_s2 = 1'd0;
reg blk12000001_token_first_s3 = 1'd0;
reg blk12000001_token_last_token_s0 = 1'd0;
reg blk12000001_token_last_token_s1 = 1'd0;
reg blk12000001_token_last_token_s2 = 1'd0;
reg blk12000001_token_last_token_s3 = 1'd0;
reg blk12000001_r0_pending_q = 1'd1;
reg launch_seen_q = 1'd0;
reg blk12000001_r0_token_q = 1'd0;
reg [3:0] blk12000001_valid_q = 4'd0;
reg [1:0] blk12000001_phase_q = 2'd0;
reg [31:0] pipeline_b1_v4294_g1_q = 32'd0;
reg [31:0] pipeline_b1_v4295_g1_q = 32'd0;
reg [31:0] pipeline_b1_v4296_g1_q = 32'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_reserved_b1_p2 = 1'd0;
reg stream_reserved_b1_p4 = 1'd0;
reg capture_b1_c5_s344_enable_source_physical0_valid_q = 1'd0;
reg capture_b1_c5_s345_enable_source_physical0_valid_q = 1'd0;
reg capture_b1_c5_s346_enable_source_physical0_valid_q = 1'd0;
reg capture_b1_c5_s347_enable_source_physical0_valid_q = 1'd0;
reg [15:0] pipeline_b1_v4096_g0_q = 16'd0;
reg [1:0] pipeline_b1_v4097_g0_q = 2'd2;
reg [15:0] pipeline_b1_v4098_g0_q = 16'd0;
reg [31:0] pipeline_b1_v4099_g0_q = 32'd0;
reg [30:0] pipeline_b1_v4100_g0_q = 31'd0;
reg [29:0] pipeline_b1_v4101_g0_q = 30'd0;
reg [12:0] pipeline_b1_v4102_g0_q = 13'd0;
reg [8:0] pipeline_b1_v4103_g0_q = 9'd0;
reg [8:0] pipeline_b1_v4104_g0_q = 9'd0;
reg pipeline_b1_v4105_g0_q = 1'd0;
reg [1:0] pipeline_b1_v4106_g0_q = 2'd2;
reg [15:0] pipeline_b1_v4107_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4108_g0_q = 16'd0;
reg pipeline_b1_v4109_g0_q = 1'd0;
reg [8:0] pipeline_b1_v4110_g0_q = 9'd0;
reg [8:0] pipeline_b1_v4111_g0_q = 9'd0;
reg [12:0] pipeline_b1_v4112_g0_q = 13'd0;
reg pipeline_b1_v4113_g0_q = 1'd0;
reg [8:0] pipeline_b1_v4114_g0_q = 9'd0;
reg [8:0] pipeline_b1_v4115_g0_q = 9'd0;
reg [12:0] pipeline_b1_v4116_g0_q = 13'd0;
reg [7:0] pipeline_b1_v4117_g0_q = 8'd0;
reg pipeline_b1_v4118_g0_q = 1'd0;
reg pipeline_b1_v4119_g0_q = 1'd0;
reg pipeline_b1_v4120_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4121_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4122_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4123_g0_q = 16'd0;
reg [24:0] pipeline_b1_v4124_g0_q = 25'd0;
reg pipeline_b1_v4125_g0_q = 1'd0;
reg [15:0] pipeline_b1_v4126_g0_q = 16'd0;
reg [31:0] pipeline_b1_v4127_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4128_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4129_g0_q = 32'd0;
reg pipeline_b1_v4130_g0_q = 1'd0;
reg [1:0] pipeline_b1_v4131_g0_q = 2'd0;
reg [15:0] pipeline_b1_v4132_g0_q = 16'd0;
reg pipeline_b1_v4133_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4134_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4135_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4136_g0_q = 32'd0;
reg [1:0] pipeline_b1_v4137_g0_q = 2'd0;
reg [31:0] pipeline_b1_v4138_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4139_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4140_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4141_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4142_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4143_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4144_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4145_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4146_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4147_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4148_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4149_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4150_g0_q = 32'd0;
reg [7:0] pipeline_b1_v4151_g0_q = 8'd0;
reg pipeline_b1_v4152_g0_q = 1'd0;
reg pipeline_b1_v4153_g0_q = 1'd0;
reg pipeline_b1_v4154_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4155_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4156_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4157_g0_q = 16'd0;
reg [24:0] pipeline_b1_v4158_g0_q = 25'd0;
reg pipeline_b1_v4159_g0_q = 1'd0;
reg [8:0] pipeline_b1_v4160_g0_q = 9'd0;
reg [8:0] pipeline_b1_v4161_g0_q = 9'd0;
reg [12:0] pipeline_b1_v4162_g0_q = 13'd0;
reg pipeline_b1_v4163_g0_q = 1'd0;
reg [8:0] pipeline_b1_v4164_g0_q = 9'd0;
reg [8:0] pipeline_b1_v4165_g0_q = 9'd0;
reg [12:0] pipeline_b1_v4166_g0_q = 13'd0;
reg pipeline_b1_v4167_g0_q = 1'd0;
reg [8:0] pipeline_b1_v4168_g0_q = 9'd0;
reg [8:0] pipeline_b1_v4169_g0_q = 9'd0;
reg [12:0] pipeline_b1_v4170_g0_q = 13'd0;
reg [29:0] pipeline_b1_v4171_g0_q = 30'd0;
reg [30:0] pipeline_b1_v4172_g0_q = 31'd0;
reg [31:0] pipeline_b1_v4173_g0_q = 32'd0;
reg [15:0] pipeline_b1_v4174_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4175_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4176_g0_q = 16'd0;
reg [15:0] pipeline_b1_v4177_g0_q = 16'd0;
reg pipeline_b1_v4178_g0_q = 1'd0;
reg pipeline_b1_v4179_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4180_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4181_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4278_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4279_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4280_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4281_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4282_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4283_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4284_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4285_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4286_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4287_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4288_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4289_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4290_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4291_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4292_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4293_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4294_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4295_g0_q = 32'd0;
reg [31:0] pipeline_b1_v4296_g0_q = 32'd0;
reg pipeline_b1_v4299_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4309_g0_q = 32'd0;
reg pipeline_b1_v4619_g0_q = 1'd0;
reg [31:0] pipeline_b1_v4982_g0_q = 32'd0;
reg pipeline_b1_v5010_g0_q = 1'd0;
wire bank18_reset_p0_en = (scope_reset_n_q & ($unsigned(bank18_reset_cycle_q) < $unsigned(6'd32)));
wire [4:0] bank18_reset_p0_addr = bank18_reset_cycle_q;
wire bank26_reset_p0_en = (scope_reset_n_q & ($unsigned(bank26_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank26_reset_p0_addr = (bank26_reset_cycle_q << 1);
wire [13:0] bank26_reset_p1_addr = ((bank26_reset_cycle_q << 1) + 14'd1);
wire bank30_reset_p0_en = (scope_reset_n_q & ($unsigned(bank30_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank30_reset_p0_addr = (bank30_reset_cycle_q << 1);
wire [13:0] bank30_reset_p1_addr = ((bank30_reset_cycle_q << 1) + 14'd1);
wire bank34_reset_p0_en = (scope_reset_n_q & ($unsigned(bank34_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank34_reset_p0_addr = (bank34_reset_cycle_q << 1);
wire [13:0] bank34_reset_p1_addr = ((bank34_reset_cycle_q << 1) + 14'd1);
wire bank38_reset_p0_en = (scope_reset_n_q & ($unsigned(bank38_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank38_reset_p0_addr = (bank38_reset_cycle_q << 1);
wire [13:0] bank38_reset_p1_addr = ((bank38_reset_cycle_q << 1) + 14'd1);
wire bank42_reset_p0_en = (scope_reset_n_q & ($unsigned(bank42_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank42_reset_p0_addr = (bank42_reset_cycle_q << 1);
wire [13:0] bank42_reset_p1_addr = ((bank42_reset_cycle_q << 1) + 14'd1);
wire bank46_reset_p0_en = (scope_reset_n_q & ($unsigned(bank46_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank46_reset_p0_addr = (bank46_reset_cycle_q << 1);
wire [13:0] bank46_reset_p1_addr = ((bank46_reset_cycle_q << 1) + 14'd1);
wire bank50_reset_p0_en = (scope_reset_n_q & ($unsigned(bank50_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank50_reset_p0_addr = (bank50_reset_cycle_q << 1);
wire [13:0] bank50_reset_p1_addr = ((bank50_reset_cycle_q << 1) + 14'd1);
wire bank54_reset_p0_en = (scope_reset_n_q & ($unsigned(bank54_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank54_reset_p0_addr = (bank54_reset_cycle_q << 1);
wire [13:0] bank54_reset_p1_addr = ((bank54_reset_cycle_q << 1) + 14'd1);
wire bank58_reset_p0_en = (scope_reset_n_q & ($unsigned(bank58_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank58_reset_p0_addr = (bank58_reset_cycle_q << 1);
wire [13:0] bank58_reset_p1_addr = ((bank58_reset_cycle_q << 1) + 14'd1);
wire bank62_reset_p0_en = (scope_reset_n_q & ($unsigned(bank62_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank62_reset_p0_addr = (bank62_reset_cycle_q << 1);
wire [13:0] bank62_reset_p1_addr = ((bank62_reset_cycle_q << 1) + 14'd1);
wire bank66_reset_p0_en = (scope_reset_n_q & ($unsigned(bank66_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank66_reset_p0_addr = (bank66_reset_cycle_q << 1);
wire [13:0] bank66_reset_p1_addr = ((bank66_reset_cycle_q << 1) + 14'd1);
wire bank70_reset_p0_en = (scope_reset_n_q & ($unsigned(bank70_reset_cycle_q) < $unsigned(14'd8192)));
wire [13:0] bank70_reset_p0_addr = (bank70_reset_cycle_q << 1);
wire [13:0] bank70_reset_p1_addr = ((bank70_reset_cycle_q << 1) + 14'd1);
wire reset_ready = bank70_reset_ready_q;
wire [1:0] pipeline_b1_v4106_g0_read_e3_w2u = pipeline_b1_v4106_g0_q;
wire direct_out_b12000001_c3_s5_use_e3_exclude_c3_s5 = ($unsigned({{30{1'b0}}, pipeline_b1_v4106_g0_read_e3_w2u}) != $unsigned(32'd2));
wire pipeline_b1_v4133_g0_read_e3_w1u = pipeline_b1_v4133_g0_q;
wire [1:0] pipeline_b1_v4137_g0_read_e3_w2u = pipeline_b1_v4137_g0_q;
wire [1:0] direct_out_b12000001_c3_s0_use_e3_exclude_c3_s0 = (pipeline_b1_v4137_g0_read_e3_w2u + 2'd1);
wire direct_out_b12000001_c3_s1_use_e3_exclude_c3_s1 = ($unsigned({{30{1'b0}}, direct_out_b12000001_c3_s0_use_e3_exclude_c3_s0}) != $unsigned(32'd3));
wire direct_out_b12000001_c3_s4_use_e3_exclude_c3_s4 = (pipeline_b1_v4133_g0_read_e3_w1u & direct_out_b12000001_c3_s1_use_e3_exclude_c3_s1);
wire direct_out_b12000001_c3_s6_use_e3_exclude_c3_s6 = (direct_out_b12000001_c3_s5_use_e3_exclude_c3_s5 | direct_out_b12000001_c3_s4_use_e3_exclude_c3_s4);
wire direct_out_b12000001_c3_s7_use_e3_exclude_c3_s7 = (!direct_out_b12000001_c3_s6_use_e3_exclude_c3_s6);
wire blk12000001_stream_request_i861_r0;
wire direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194;
wire direct_out_b12000001_c5_s224_use_e5_exclude_c5_s224;
wire direct_out_b12000001_c5_s285_use_e5_exclude_c5_s285 = (direct_out_b12000001_c5_s224_use_e5_exclude_c5_s224 & direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194);
wire direct_out_b12000001_c6_s43_use_e6_exclude_c6_s43;
wire direct_out_b12000001_c6_s26_use_e6_exclude_c6_s26;
wire direct_out_b12000001_c6_s28_use_e6_exclude_c6_s28 = (!direct_out_b12000001_c6_s26_use_e6_exclude_c6_s26);
wire direct_out_b12000001_c6_s20_use_e6_exclude_c6_s20;
wire direct_out_b12000001_c6_s19_use_e6_exclude_c6_s19;
wire direct_out_b12000001_c6_s21_use_e6_exclude_c6_s21 = (direct_out_b12000001_c6_s20_use_e6_exclude_c6_s20 | direct_out_b12000001_c6_s19_use_e6_exclude_c6_s19);
wire direct_out_b12000001_c6_s25_use_e6_exclude_c6_s25;
wire direct_out_b12000001_c6_s27_use_e6_exclude_c6_s27 = (!direct_out_b12000001_c6_s25_use_e6_exclude_c6_s25);
wire direct_out_b12000001_c6_s32_use_e6_exclude_c6_s32 = (direct_out_b12000001_c6_s28_use_e6_exclude_c6_s28 & direct_out_b12000001_c6_s27_use_e6_exclude_c6_s27);
wire direct_out_b12000001_c6_s34_use_e6_exclude_c6_s34 = (!direct_out_b12000001_c6_s32_use_e6_exclude_c6_s32);
wire direct_out_b12000001_c6_s44_use_e6_exclude_c6_s44 = (direct_out_b12000001_c6_s43_use_e6_exclude_c6_s43 & direct_out_b12000001_c6_s34_use_e6_exclude_c6_s34);
wire pipeline_b1_v4130_g0_read_e6_w1u = pipeline_b1_v4130_g0_q;
wire direct_out_b12000001_c6_s45_use_e6_exclude_c6_s45;
wire direct_out_b12000001_c6_s49_use_e6_exclude_c6_s49 = (direct_out_b12000001_c6_s44_use_e6_exclude_c6_s44 ? 1'd1 : direct_out_b12000001_c6_s45_use_e6_exclude_c6_s45);
wire direct_out_b12000001_c6_s53_use_e6_exclude_c6_s53;
wire direct_out_b12000001_c6_s63_use_e6_exclude_c6_s63 = (direct_out_b12000001_c6_s49_use_e6_exclude_c6_s49 & direct_out_b12000001_c6_s53_use_e6_exclude_c6_s53);
wire blk12000001_stream_request_i882_r0;
wire blk12000001_admission_first = blk12000001_admission_first_q;
wire blk12000001_r0_candidate;
wire blk12000001_r0_live = blk12000001_r0_token_q;
wire blk12000001_r0_c0_active = ((!(|blk12000001_phase_q)) & blk12000001_r0_candidate);
wire blk12000001_r0_c1_active = (blk12000001_r0_live & (($unsigned(blk12000001_phase_q) == $unsigned(2'd1)) & (((blk12000001_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk12000001_r0_c2_active = (blk12000001_r0_live & (($unsigned(blk12000001_phase_q) == $unsigned(2'd2)) & (((blk12000001_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk12000001_r0_c3_active = (blk12000001_r0_live & ((!(|blk12000001_phase_q)) & (((blk12000001_valid_q >> 2'd0) & 1'b1) != 1'b0)));
wire blk12000001_r0_c4_active = (blk12000001_r0_live & (($unsigned(blk12000001_phase_q) == $unsigned(2'd1)) & (((blk12000001_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk12000001_r0_c5_active = (blk12000001_r0_live & (($unsigned(blk12000001_phase_q) == $unsigned(2'd2)) & (((blk12000001_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk12000001_r0_c6_active = (blk12000001_r0_live & ((!(|blk12000001_phase_q)) & (((blk12000001_valid_q >> 2'd1) & 1'b1) != 1'b0)));
wire blk12000001_r0_c7_active = (blk12000001_r0_live & (($unsigned(blk12000001_phase_q) == $unsigned(2'd1)) & (((blk12000001_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk12000001_r0_c8_active = (blk12000001_r0_live & (($unsigned(blk12000001_phase_q) == $unsigned(2'd2)) & (((blk12000001_valid_q >> 2'd2) & 1'b1) != 1'b0)));
wire blk12000001_r0_c10_active = (blk12000001_r0_live & (($unsigned(blk12000001_phase_q) == $unsigned(2'd1)) & (((blk12000001_valid_q >> 2'd3) & 1'b1) != 1'b0)));
wire blk12000001_c0_execute = (blk12000001_r0_live & (!(|blk12000001_phase_q)));
wire blk12000001_r0_c0_selected = (blk12000001_r0_c0_active & blk12000001_r0_live);
wire blk12000001_c1_execute = (blk12000001_r0_live & ($unsigned(blk12000001_phase_q) == $unsigned(2'd1)));
wire blk12000001_r0_c1_selected = (blk12000001_r0_c1_active & blk12000001_r0_live);
wire blk12000001_c2_execute = (blk12000001_r0_live & ($unsigned(blk12000001_phase_q) == $unsigned(2'd2)));
wire blk12000001_r0_c2_selected = (blk12000001_r0_c2_active & blk12000001_r0_live);
wire blk12000001_r0_c3_selected = (blk12000001_r0_c3_active & blk12000001_r0_live);
wire blk12000001_r0_c4_selected = (blk12000001_r0_c4_active & blk12000001_r0_live);
wire blk12000001_r0_c5_selected = (blk12000001_r0_c5_active & blk12000001_r0_live);
wire blk12000001_r0_c6_selected = (blk12000001_r0_c6_active & blk12000001_r0_live);
wire blk12000001_r0_c7_selected = (blk12000001_r0_c7_active & blk12000001_r0_live);
wire blk12000001_r0_c8_selected = (blk12000001_r0_c8_active & blk12000001_r0_live);
wire blk12000001_c10_token_last = blk12000001_token_last_token_s3;
wire blk12000001_r0_c10_selected = (blk12000001_r0_c10_active & blk12000001_r0_live);
wire [9:0] blk12000001_commit = {blk12000001_r0_c10_selected, blk12000001_r0_c8_selected, blk12000001_r0_c7_selected, blk12000001_r0_c6_selected, blk12000001_r0_c5_selected, blk12000001_r0_c4_selected, blk12000001_r0_c3_selected, blk12000001_r0_c2_selected, blk12000001_r0_c1_selected, blk12000001_r0_c0_selected};
wire [15:0] pipeline_b1_v4293_g0_read_e2_w16s = pipeline_b1_v4293_g0_q;
wire [1:0] pipeline_b1_v4097_g0_read_e3_w2u = pipeline_b1_v4097_g0_q;
wire [7:0] direct_out_b12000001_c3_s8_use_e3_exclude_c3_s8 = {{6{1'b0}}, pipeline_b1_v4097_g0_read_e3_w2u};
wire direct_out_b12000001_c3_s9_use_e3_exclude_c3_s9;
wire direct_out_b12000001_c3_s11_use_e3_exclude_c3_s11 = (direct_out_b12000001_c3_s9_use_e3_exclude_c3_s9 & direct_out_b12000001_c3_s5_use_e3_exclude_c3_s5);
wire direct_out_b12000001_c3_s12_use_e3_exclude_c3_s12 = ($unsigned({{24{(($signed(direct_out_b12000001_c3_s8_use_e3_exclude_c3_s8) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c3_s8_use_e3_exclude_c3_s8}) == $unsigned(32'd2));
wire direct_out_b12000001_c3_s13_use_e3_exclude_c3_s13 = pipeline_b1_v4106_g0_read_e3_w2u[0];
wire [3:0] direct_out_b12000001_c3_s14_use_e3_exclude_c3_s14 = ({{2{1'b0}}, pipeline_b1_v4137_g0_read_e3_w2u} << 2);
wire [3:0] direct_out_b12000001_c3_s15_use_e3_exclude_c3_s15 = (4'd11 - direct_out_b12000001_c3_s14_use_e3_exclude_c3_s14);
wire [3:0] direct_out_b12000001_c3_s16_use_e3_exclude_c3_s16 = (4'd10 - direct_out_b12000001_c3_s14_use_e3_exclude_c3_s14);
wire [2:0] direct_out_b12000001_c3_s17_use_e3_exclude_c3_s17 = (direct_out_b12000001_c3_s16_use_e3_exclude_c3_s16[2:0] & 3'd4);
wire [3:0] direct_out_b12000001_c3_s18_use_e3_exclude_c3_s18 = (4'd8 - direct_out_b12000001_c3_s14_use_e3_exclude_c3_s14);
wire [2:0] direct_out_b12000001_c3_s19_use_e3_exclude_c3_s19 = (direct_out_b12000001_c3_s18_use_e3_exclude_c3_s18[2:0] & 3'd4);
wire [3:0] direct_out_b12000001_c3_s20_use_e3_exclude_c3_s20 = (4'd9 - direct_out_b12000001_c3_s14_use_e3_exclude_c3_s14);
wire [2:0] direct_out_b12000001_c3_s21_use_e3_exclude_c3_s21 = (direct_out_b12000001_c3_s20_use_e3_exclude_c3_s20[2:0] & 3'd4);
wire [3:0] direct_out_b12000001_c3_s22_use_e3_exclude_c3_s22 = (direct_out_b12000001_c3_s20_use_e3_exclude_c3_s20 & 4'd8);
wire [3:0] direct_out_b12000001_c3_s23_use_e3_exclude_c3_s23 = (direct_out_b12000001_c3_s16_use_e3_exclude_c3_s16 & 4'd8);
wire [3:0] direct_out_b12000001_c3_s24_use_e3_exclude_c3_s24 = (direct_out_b12000001_c3_s18_use_e3_exclude_c3_s18 & 4'd8);
wire direct_out_b12000001_c3_s25_use_e3_exclude_c3_s25 = (!(|{{29{1'b0}}, direct_out_b12000001_c3_s17_use_e3_exclude_c3_s17}));
wire direct_out_b12000001_c3_s26_use_e3_exclude_c3_s26 = (!(|{{29{1'b0}}, direct_out_b12000001_c3_s19_use_e3_exclude_c3_s19}));
wire direct_out_b12000001_c3_s27_use_e3_exclude_c3_s27 = (!(|{{29{1'b0}}, direct_out_b12000001_c3_s21_use_e3_exclude_c3_s21}));
wire [6:0] direct_out_b12000001_c3_s28_use_e3_exclude_c3_s28 = (direct_out_b12000001_c3_s25_use_e3_exclude_c3_s25 ? 7'd4 : 7'd64);
wire [4:0] direct_out_b12000001_c3_s29_use_e3_exclude_c3_s29 = (direct_out_b12000001_c3_s26_use_e3_exclude_c3_s26 ? 5'd1 : 5'd16);
wire [5:0] direct_out_b12000001_c3_s30_use_e3_exclude_c3_s30 = (direct_out_b12000001_c3_s27_use_e3_exclude_c3_s27 ? 6'd2 : 6'd32);
wire direct_out_b12000001_c3_s31_use_e3_exclude_c3_s31 = (!(|{{28{1'b0}}, direct_out_b12000001_c3_s22_use_e3_exclude_c3_s22}));
wire [13:0] direct_out_b12000001_c3_s32_use_e3_exclude_c3_s32 = ({{8{1'b0}}, direct_out_b12000001_c3_s30_use_e3_exclude_c3_s30} << 8);
wire [13:0] direct_out_b12000001_c3_s33_use_e3_exclude_c3_s33 = (direct_out_b12000001_c3_s31_use_e3_exclude_c3_s31 ? {{8{1'b0}}, direct_out_b12000001_c3_s30_use_e3_exclude_c3_s30} : direct_out_b12000001_c3_s32_use_e3_exclude_c3_s32);
wire [14:0] direct_out_b12000001_c3_s34_use_e3_exclude_c3_s34 = ({{8{1'b0}}, direct_out_b12000001_c3_s28_use_e3_exclude_c3_s28} << 8);
wire [12:0] direct_out_b12000001_c3_s35_use_e3_exclude_c3_s35 = ({{8{1'b0}}, direct_out_b12000001_c3_s29_use_e3_exclude_c3_s29} << 8);
wire direct_out_b12000001_c3_s36_use_e3_exclude_c3_s36 = (!(|{{28{1'b0}}, direct_out_b12000001_c3_s23_use_e3_exclude_c3_s23}));
wire [14:0] direct_out_b12000001_c3_s37_use_e3_exclude_c3_s37 = (direct_out_b12000001_c3_s36_use_e3_exclude_c3_s36 ? {{8{1'b0}}, direct_out_b12000001_c3_s28_use_e3_exclude_c3_s28} : direct_out_b12000001_c3_s34_use_e3_exclude_c3_s34);
wire direct_out_b12000001_c3_s38_use_e3_exclude_c3_s38 = (!(|{{28{1'b0}}, direct_out_b12000001_c3_s24_use_e3_exclude_c3_s24}));
wire [12:0] direct_out_b12000001_c3_s39_use_e3_exclude_c3_s39 = (direct_out_b12000001_c3_s38_use_e3_exclude_c3_s38 ? {{8{1'b0}}, direct_out_b12000001_c3_s29_use_e3_exclude_c3_s29} : direct_out_b12000001_c3_s35_use_e3_exclude_c3_s35);
wire [27:0] direct_out_b12000001_c3_s40_use_e3_exclude_c3_s40 = 0;
wire direct_out_b12000001_c3_s41_use_e3_exclude_c3_s41 = direct_out_b12000001_c3_s40_use_e3_exclude_c3_s40[0];
wire [30:0] direct_out_b12000001_c3_s42_use_e3_exclude_c3_s42 = ({{16{1'b0}}, direct_out_b12000001_c3_s37_use_e3_exclude_c3_s37} << 16);
wire [30:0] direct_out_b12000001_c3_s43_use_e3_exclude_c3_s43 = (direct_out_b12000001_c3_s41_use_e3_exclude_c3_s41 ? direct_out_b12000001_c3_s42_use_e3_exclude_c3_s42 : {{16{1'b0}}, direct_out_b12000001_c3_s37_use_e3_exclude_c3_s37});
wire [27:0] direct_out_b12000001_c3_s44_use_e3_exclude_c3_s44 = 0;
wire direct_out_b12000001_c3_s45_use_e3_exclude_c3_s45 = direct_out_b12000001_c3_s44_use_e3_exclude_c3_s44[0];
wire [29:0] direct_out_b12000001_c3_s46_use_e3_exclude_c3_s46 = ({{16{1'b0}}, direct_out_b12000001_c3_s33_use_e3_exclude_c3_s33} << 16);
wire [29:0] direct_out_b12000001_c3_s47_use_e3_exclude_c3_s47 = (direct_out_b12000001_c3_s45_use_e3_exclude_c3_s45 ? direct_out_b12000001_c3_s46_use_e3_exclude_c3_s46 : {{16{1'b0}}, direct_out_b12000001_c3_s33_use_e3_exclude_c3_s33});
wire [27:0] direct_out_b12000001_c3_s48_use_e3_exclude_c3_s48 = 0;
wire direct_out_b12000001_c3_s49_use_e3_exclude_c3_s49 = direct_out_b12000001_c3_s48_use_e3_exclude_c3_s48[0];
wire [28:0] direct_out_b12000001_c3_s50_use_e3_exclude_c3_s50 = ({{16{1'b0}}, direct_out_b12000001_c3_s39_use_e3_exclude_c3_s39} << 16);
wire [28:0] direct_out_b12000001_c3_s51_use_e3_exclude_c3_s51 = (direct_out_b12000001_c3_s49_use_e3_exclude_c3_s49 ? direct_out_b12000001_c3_s50_use_e3_exclude_c3_s50 : {{16{1'b0}}, direct_out_b12000001_c3_s39_use_e3_exclude_c3_s39});
wire [31:0] pipeline_b1_v4136_g0_read_e3_w32s = pipeline_b1_v4136_g0_q;
wire [31:0] direct_out_b12000001_c3_s52_use_e3_exclude_c3_s52 = ({{1{1'b0}}, direct_out_b12000001_c3_s43_use_e3_exclude_c3_s43} & pipeline_b1_v4136_g0_read_e3_w32s);
wire [31:0] direct_out_b12000001_c3_s53_use_e3_exclude_c3_s53 = ({{2{1'b0}}, direct_out_b12000001_c3_s47_use_e3_exclude_c3_s47} & pipeline_b1_v4136_g0_read_e3_w32s);
wire [31:0] direct_out_b12000001_c3_s54_use_e3_exclude_c3_s54 = ({{3{1'b0}}, direct_out_b12000001_c3_s51_use_e3_exclude_c3_s51} & pipeline_b1_v4136_g0_read_e3_w32s);
wire direct_out_b12000001_c3_s55_use_e3_exclude_c3_s55 = (!direct_out_b12000001_c3_s9_use_e3_exclude_c3_s9);
wire direct_out_b12000001_c3_s56_use_e3_exclude_c3_s56 = (!(|{{28{1'b0}}, direct_out_b12000001_c3_s14_use_e3_exclude_c3_s14}));
wire direct_out_b12000001_c3_s57_use_e3_exclude_c3_s57 = (direct_out_b12000001_c3_s5_use_e3_exclude_c3_s5 & direct_out_b12000001_c3_s55_use_e3_exclude_c3_s55);
wire [1:0] direct_out_b12000001_c3_s58_use_e3_exclude_c3_s58 = (direct_out_b12000001_c3_s4_use_e3_exclude_c3_s4 ? direct_out_b12000001_c3_s0_use_e3_exclude_c3_s0 : pipeline_b1_v4137_g0_read_e3_w2u);
wire direct_out_b12000001_c3_s59_use_e3_exclude_c3_s59 = ($unsigned({{28{1'b0}}, direct_out_b12000001_c3_s14_use_e3_exclude_c3_s14}) == $unsigned(32'd8));
wire [31:0] pipeline_b1_v4138_g0_read_e3_w32s = pipeline_b1_v4138_g0_q;
wire [31:0] direct_out_b12000001_c3_s60_use_e3_exclude_c3_s60 = (pipeline_b1_v4138_g0_read_e3_w32s + 32'd1);
wire [31:0] direct_out_b12000001_c3_s61_use_e3_exclude_c3_s61 = (direct_out_b12000001_c3_s4_use_e3_exclude_c3_s4 ? direct_out_b12000001_c3_s60_use_e3_exclude_c3_s60 : pipeline_b1_v4138_g0_read_e3_w32s);
wire [31:0] pipeline_b1_v4149_g0_read_e3_w32s = pipeline_b1_v4149_g0_q;
wire [31:0] direct_out_b12000001_c3_s62_use_e3_exclude_c3_s62 = (direct_out_b12000001_c3_s56_use_e3_exclude_c3_s56 ? pipeline_b1_v4149_g0_read_e3_w32s : 32'd0);
wire [31:0] pipeline_b1_v4148_g0_read_e3_w32s = pipeline_b1_v4148_g0_q;
wire [31:0] direct_out_b12000001_c3_s63_use_e3_exclude_c3_s63 = (direct_out_b12000001_c3_s56_use_e3_exclude_c3_s56 ? pipeline_b1_v4148_g0_read_e3_w32s : 32'd0);
wire [31:0] pipeline_b1_v4147_g0_read_e3_w32s = pipeline_b1_v4147_g0_q;
wire [31:0] direct_out_b12000001_c3_s64_use_e3_exclude_c3_s64 = (direct_out_b12000001_c3_s56_use_e3_exclude_c3_s56 ? pipeline_b1_v4147_g0_read_e3_w32s : 32'd0);
wire [31:0] pipeline_b1_v4141_g0_read_e3_w32s = pipeline_b1_v4141_g0_q;
wire [31:0] direct_out_b12000001_c3_s65_use_e3_exclude_c3_s65 = (direct_out_b12000001_c3_s59_use_e3_exclude_c3_s59 ? pipeline_b1_v4141_g0_read_e3_w32s : 32'd0);
wire [31:0] pipeline_b1_v4140_g0_read_e3_w32s = pipeline_b1_v4140_g0_q;
wire [31:0] direct_out_b12000001_c3_s66_use_e3_exclude_c3_s66 = (direct_out_b12000001_c3_s59_use_e3_exclude_c3_s59 ? pipeline_b1_v4140_g0_read_e3_w32s : 32'd0);
wire [31:0] pipeline_b1_v4139_g0_read_e3_w32s = pipeline_b1_v4139_g0_q;
wire [31:0] direct_out_b12000001_c3_s67_use_e3_exclude_c3_s67 = (direct_out_b12000001_c3_s59_use_e3_exclude_c3_s59 ? pipeline_b1_v4139_g0_read_e3_w32s : 32'd0);
wire [31:0] direct_out_b12000001_c3_s68_use_e3_exclude_c3_s68 = (direct_out_b12000001_c3_s65_use_e3_exclude_c3_s65 | direct_out_b12000001_c3_s62_use_e3_exclude_c3_s62);
wire [31:0] direct_out_b12000001_c3_s69_use_e3_exclude_c3_s69 = (direct_out_b12000001_c3_s66_use_e3_exclude_c3_s66 | direct_out_b12000001_c3_s63_use_e3_exclude_c3_s63);
wire [31:0] direct_out_b12000001_c3_s70_use_e3_exclude_c3_s70 = (direct_out_b12000001_c3_s67_use_e3_exclude_c3_s67 | direct_out_b12000001_c3_s64_use_e3_exclude_c3_s64);
wire direct_out_b12000001_c3_s71_use_e3_exclude_c3_s71 = ($unsigned({{28{1'b0}}, direct_out_b12000001_c3_s14_use_e3_exclude_c3_s14}) == $unsigned(32'd4));
wire [1:0] direct_out_b12000001_c3_s72_use_e3_exclude_c3_s72 = (direct_out_b12000001_c3_s57_use_e3_exclude_c3_s57 ? pipeline_b1_v4106_g0_read_e3_w2u : 2'd2);
wire direct_out_b12000001_c3_s73_use_e3_exclude_c3_s73 = (|direct_out_b12000001_c3_s52_use_e3_exclude_c3_s52);
wire [31:0] pipeline_b1_v4145_g0_read_e3_w32s = pipeline_b1_v4145_g0_q;
wire [31:0] direct_out_b12000001_c3_s74_use_e3_exclude_c3_s74 = (direct_out_b12000001_c3_s71_use_e3_exclude_c3_s71 ? pipeline_b1_v4145_g0_read_e3_w32s : 32'd0);
wire direct_out_b12000001_c3_s75_use_e3_exclude_c3_s75 = (|direct_out_b12000001_c3_s53_use_e3_exclude_c3_s53);
wire [31:0] pipeline_b1_v4144_g0_read_e3_w32s = pipeline_b1_v4144_g0_q;
wire [31:0] direct_out_b12000001_c3_s76_use_e3_exclude_c3_s76 = (direct_out_b12000001_c3_s71_use_e3_exclude_c3_s71 ? pipeline_b1_v4144_g0_read_e3_w32s : 32'd0);
wire direct_out_b12000001_c3_s77_use_e3_exclude_c3_s77 = (|direct_out_b12000001_c3_s54_use_e3_exclude_c3_s54);
wire [31:0] pipeline_b1_v4143_g0_read_e3_w32s = pipeline_b1_v4143_g0_q;
wire [31:0] direct_out_b12000001_c3_s78_use_e3_exclude_c3_s78 = (direct_out_b12000001_c3_s71_use_e3_exclude_c3_s71 ? pipeline_b1_v4143_g0_read_e3_w32s : 32'd0);
wire direct_out_b12000001_c3_s79_use_e3_exclude_c3_s79 = (pipeline_b1_v4133_g0_read_e3_w1u & direct_out_b12000001_c3_s73_use_e3_exclude_c3_s73);
wire [31:0] direct_out_b12000001_c3_s80_use_e3_exclude_c3_s80 = (direct_out_b12000001_c3_s74_use_e3_exclude_c3_s74 | direct_out_b12000001_c3_s68_use_e3_exclude_c3_s68);
wire direct_out_b12000001_c3_s81_use_e3_exclude_c3_s81 = (pipeline_b1_v4133_g0_read_e3_w1u & direct_out_b12000001_c3_s75_use_e3_exclude_c3_s75);
wire [31:0] direct_out_b12000001_c3_s82_use_e3_exclude_c3_s82 = (direct_out_b12000001_c3_s76_use_e3_exclude_c3_s76 | direct_out_b12000001_c3_s69_use_e3_exclude_c3_s69);
wire direct_out_b12000001_c3_s83_use_e3_exclude_c3_s83 = (pipeline_b1_v4133_g0_read_e3_w1u & direct_out_b12000001_c3_s77_use_e3_exclude_c3_s77);
wire [31:0] direct_out_b12000001_c3_s84_use_e3_exclude_c3_s84 = (direct_out_b12000001_c3_s78_use_e3_exclude_c3_s78 | direct_out_b12000001_c3_s70_use_e3_exclude_c3_s70);
wire [29:0] pipeline_b1_v4138_g0_read_e3_w30s = pipeline_b1_v4138_g0_q;
wire [31:0] pipeline_b1_v4293_g0_read_e3_w32s = pipeline_b1_v4293_g0_q;
wire [15:0] direct_out_b12000001_c3_s89_use_e3_exclude_c3_s89 = (pipeline_b1_v4293_g0_read_e3_w32s >> 16);
wire direct_out_b12000001_c3_s90_use_e3_exclude_c3_s90 = (!(|{{16{1'b0}}, direct_out_b12000001_c3_s89_use_e3_exclude_c3_s89}));
wire [31:0] pipeline_b1_v4309_g0_read_e3_w32s = pipeline_b1_v4309_g0_q;
wire direct_out_b12000001_c3_s91_use_e3_exclude_c3_s91 = ($unsigned(pipeline_b1_v4309_g0_read_e3_w32s) == $unsigned(32'd2));
wire direct_out_b12000001_c3_s92_use_e3_exclude_c3_s92 = ($unsigned(pipeline_b1_v4309_g0_read_e3_w32s) != $unsigned(32'd2));
wire direct_out_b12000001_c4_s0_use_e4_exclude_c4_s0;
wire direct_out_b12000001_c4_s1_use_e4_exclude_c4_s1;
wire [31:0] pipeline_b1_v4127_g0_read_e4_w32s = pipeline_b1_v4127_g0_q;
wire [31:0] direct_out_b12000001_c4_s2_use_e4_exclude_c4_s2 = (direct_out_b12000001_c4_s1_use_e4_exclude_c4_s1 ? pipeline_b1_v4127_g0_read_e4_w32s : 32'd0);
wire pipeline_b1_v4125_g0_read_e4_w1u = pipeline_b1_v4125_g0_q;
wire direct_out_b12000001_c4_s3_use_e4_exclude_c4_s3 = (direct_out_b12000001_c4_s1_use_e4_exclude_c4_s1 ? pipeline_b1_v4125_g0_read_e4_w1u : 1'd1);
wire pipeline_b1_v4133_g0_read_e4_w1u = pipeline_b1_v4133_g0_q;
wire direct_out_b12000001_c4_s4_use_e4_exclude_c4_s4 = (!pipeline_b1_v4133_g0_read_e4_w1u);
wire direct_out_b12000001_c4_s5_use_e4_exclude_c4_s5;
wire pipeline_b1_v4130_g0_read_e4_w1u = pipeline_b1_v4130_g0_q;
wire direct_out_b12000001_c4_s6_use_e4_exclude_c4_s6 = (!pipeline_b1_v4130_g0_read_e4_w1u);
wire direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8;
wire direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 = (!direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8);
wire [2:0] direct_out_b12000001_c4_s10_use_e4_exclude_c4_s10;
wire [3:0] direct_out_b12000001_c4_s11_use_e4_exclude_c4_s11;
wire direct_out_b12000001_c4_s12_use_e4_exclude_c4_s12 = (!(|{{29{1'b0}}, direct_out_b12000001_c4_s10_use_e4_exclude_c4_s10}));
wire [7:0] direct_out_b12000001_c4_s13_use_e4_exclude_c4_s13 = (direct_out_b12000001_c4_s12_use_e4_exclude_c4_s12 ? 8'd8 : 8'd128);
wire [15:0] direct_out_b12000001_c4_s14_use_e4_exclude_c4_s14 = ({{8{1'b0}}, direct_out_b12000001_c4_s13_use_e4_exclude_c4_s13} << 8);
wire direct_out_b12000001_c4_s15_use_e4_exclude_c4_s15 = (!(|{{28{1'b0}}, direct_out_b12000001_c4_s11_use_e4_exclude_c4_s11}));
wire [15:0] direct_out_b12000001_c4_s16_use_e4_exclude_c4_s16 = (direct_out_b12000001_c4_s15_use_e4_exclude_c4_s15 ? {{8{1'b0}}, direct_out_b12000001_c4_s13_use_e4_exclude_c4_s13} : direct_out_b12000001_c4_s14_use_e4_exclude_c4_s14);
wire [31:0] direct_out_b12000001_c4_s17_use_e4_exclude_c4_s17 = ({{16{1'b0}}, direct_out_b12000001_c4_s16_use_e4_exclude_c4_s16} << 16);
wire [27:0] direct_out_b12000001_c4_s18_use_e4_exclude_c4_s18 = 0;
wire direct_out_b12000001_c4_s19_use_e4_exclude_c4_s19 = direct_out_b12000001_c4_s18_use_e4_exclude_c4_s18[0];
wire [31:0] direct_out_b12000001_c4_s20_use_e4_exclude_c4_s20 = (direct_out_b12000001_c4_s19_use_e4_exclude_c4_s19 ? direct_out_b12000001_c4_s17_use_e4_exclude_c4_s17 : {{16{1'b0}}, direct_out_b12000001_c4_s16_use_e4_exclude_c4_s16});
wire [31:0] pipeline_b1_v4136_g0_read_e4_w32s = pipeline_b1_v4136_g0_q;
wire [31:0] direct_out_b12000001_c4_s21_use_e4_exclude_c4_s21 = (direct_out_b12000001_c4_s20_use_e4_exclude_c4_s20 & pipeline_b1_v4136_g0_read_e4_w32s);
wire [31:0] pipeline_b1_v4150_g0_read_e4_w32s = pipeline_b1_v4150_g0_q;
wire [31:0] direct_out_b12000001_c4_s22_use_e4_exclude_c4_s22;
wire [31:0] pipeline_b1_v4142_g0_read_e4_w32s = pipeline_b1_v4142_g0_q;
wire [31:0] direct_out_b12000001_c4_s23_use_e4_exclude_c4_s23;
wire [31:0] direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 = (direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8 ? pipeline_b1_v4136_g0_read_e4_w32s : 32'd0);
wire direct_out_b12000001_c4_s25_use_e4_exclude_c4_s25 = direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24[0];
wire [30:0] direct_out_b12000001_c4_s26_use_e4_exclude_c4_s26 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 1);
wire direct_out_b12000001_c4_s27_use_e4_exclude_c4_s27 = direct_out_b12000001_c4_s26_use_e4_exclude_c4_s26[0];
wire [29:0] direct_out_b12000001_c4_s28_use_e4_exclude_c4_s28 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 2);
wire direct_out_b12000001_c4_s29_use_e4_exclude_c4_s29 = direct_out_b12000001_c4_s28_use_e4_exclude_c4_s28[0];
wire [28:0] direct_out_b12000001_c4_s30_use_e4_exclude_c4_s30 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 3);
wire direct_out_b12000001_c4_s31_use_e4_exclude_c4_s31 = direct_out_b12000001_c4_s30_use_e4_exclude_c4_s30[0];
wire [27:0] direct_out_b12000001_c4_s32_use_e4_exclude_c4_s32 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 4);
wire direct_out_b12000001_c4_s33_use_e4_exclude_c4_s33 = direct_out_b12000001_c4_s32_use_e4_exclude_c4_s32[0];
wire [26:0] direct_out_b12000001_c4_s34_use_e4_exclude_c4_s34 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 5);
wire direct_out_b12000001_c4_s35_use_e4_exclude_c4_s35 = direct_out_b12000001_c4_s34_use_e4_exclude_c4_s34[0];
wire [25:0] direct_out_b12000001_c4_s36_use_e4_exclude_c4_s36 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 6);
wire direct_out_b12000001_c4_s37_use_e4_exclude_c4_s37 = direct_out_b12000001_c4_s36_use_e4_exclude_c4_s36[0];
wire [24:0] direct_out_b12000001_c4_s38_use_e4_exclude_c4_s38 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 7);
wire direct_out_b12000001_c4_s39_use_e4_exclude_c4_s39 = direct_out_b12000001_c4_s38_use_e4_exclude_c4_s38[0];
wire [23:0] direct_out_b12000001_c4_s40_use_e4_exclude_c4_s40 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 8);
wire direct_out_b12000001_c4_s41_use_e4_exclude_c4_s41 = direct_out_b12000001_c4_s40_use_e4_exclude_c4_s40[0];
wire [22:0] direct_out_b12000001_c4_s42_use_e4_exclude_c4_s42 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 9);
wire direct_out_b12000001_c4_s43_use_e4_exclude_c4_s43 = direct_out_b12000001_c4_s42_use_e4_exclude_c4_s42[0];
wire [21:0] direct_out_b12000001_c4_s44_use_e4_exclude_c4_s44 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 10);
wire direct_out_b12000001_c4_s45_use_e4_exclude_c4_s45 = direct_out_b12000001_c4_s44_use_e4_exclude_c4_s44[0];
wire [20:0] direct_out_b12000001_c4_s46_use_e4_exclude_c4_s46 = (direct_out_b12000001_c4_s24_use_e4_exclude_c4_s24 >> 11);
wire direct_out_b12000001_c4_s47_use_e4_exclude_c4_s47 = direct_out_b12000001_c4_s46_use_e4_exclude_c4_s46[0];
wire [31:0] direct_out_b12000001_c4_s48_use_e4_exclude_c4_s48 = (direct_out_b12000001_c4_s23_use_e4_exclude_c4_s23 | direct_out_b12000001_c4_s22_use_e4_exclude_c4_s22);
wire direct_out_b12000001_c4_s49_use_e4_exclude_c4_s49 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s25_use_e4_exclude_c4_s25);
wire direct_out_b12000001_c4_s50_use_e4_exclude_c4_s50 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s27_use_e4_exclude_c4_s27);
wire direct_out_b12000001_c4_s51_use_e4_exclude_c4_s51 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s29_use_e4_exclude_c4_s29);
wire direct_out_b12000001_c4_s52_use_e4_exclude_c4_s52 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s31_use_e4_exclude_c4_s31);
wire direct_out_b12000001_c4_s53_use_e4_exclude_c4_s53 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s33_use_e4_exclude_c4_s33);
wire direct_out_b12000001_c4_s54_use_e4_exclude_c4_s54 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s35_use_e4_exclude_c4_s35);
wire direct_out_b12000001_c4_s55_use_e4_exclude_c4_s55 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s37_use_e4_exclude_c4_s37);
wire direct_out_b12000001_c4_s56_use_e4_exclude_c4_s56 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s39_use_e4_exclude_c4_s39);
wire direct_out_b12000001_c4_s57_use_e4_exclude_c4_s57 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s41_use_e4_exclude_c4_s41);
wire direct_out_b12000001_c4_s58_use_e4_exclude_c4_s58 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s43_use_e4_exclude_c4_s43);
wire direct_out_b12000001_c4_s59_use_e4_exclude_c4_s59 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s45_use_e4_exclude_c4_s45);
wire direct_out_b12000001_c4_s60_use_e4_exclude_c4_s60 = (direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9 | direct_out_b12000001_c4_s47_use_e4_exclude_c4_s47);
wire direct_out_b12000001_c4_s61_use_e4_exclude_c4_s61 = (|direct_out_b12000001_c4_s21_use_e4_exclude_c4_s21);
wire [31:0] pipeline_b1_v4146_g0_read_e4_w32s = pipeline_b1_v4146_g0_q;
wire [31:0] direct_out_b12000001_c4_s62_use_e4_exclude_c4_s62;
wire [31:0] direct_out_b12000001_c4_s64_use_e4_exclude_c4_s64 = (direct_out_b12000001_c4_s62_use_e4_exclude_c4_s62 | direct_out_b12000001_c4_s48_use_e4_exclude_c4_s48);
wire [15:0] direct_out_b12000001_c4_s66_use_e4_exclude_c4_s66;
wire direct_out_b12000001_c4_s67_use_e4_exclude_c4_s67;
wire [16:0] direct_out_b12000001_c4_s68_use_e4_exclude_c4_s68 = (17'd273 - {{1{1'b0}}, direct_out_b12000001_c4_s66_use_e4_exclude_c4_s66});
wire [19:0] direct_out_b12000001_c4_s69_use_e4_exclude_c4_s69 = ({{3{(($signed(direct_out_b12000001_c4_s68_use_e4_exclude_c4_s68) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c4_s68_use_e4_exclude_c4_s68} << 3);
wire [17:0] direct_out_b12000001_c4_s70_use_e4_exclude_c4_s70 = ({{1{(($signed(direct_out_b12000001_c4_s68_use_e4_exclude_c4_s68) < 17'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c4_s68_use_e4_exclude_c4_s68} << 1);
wire [17:0] direct_out_b12000001_c4_s71_use_e4_exclude_c4_s71 = ({{2{1'b0}}, direct_out_b12000001_c4_s66_use_e4_exclude_c4_s66} << 2);
wire direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72;
wire [31:0] direct_out_b12000001_c4_s73_use_e4_exclude_c4_s73 = ({{12{(($signed(direct_out_b12000001_c4_s69_use_e4_exclude_c4_s69) < 20'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c4_s69_use_e4_exclude_c4_s69} - {{14{(($signed(direct_out_b12000001_c4_s70_use_e4_exclude_c4_s70) < 18'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c4_s70_use_e4_exclude_c4_s70});
wire [29:0] direct_out_b12000001_c4_s74_use_e4_exclude_c4_s74 = (direct_out_b12000001_c4_s73_use_e4_exclude_c4_s73 >> 2);
wire [17:0] direct_out_b12000001_c4_s75_use_e4_exclude_c4_s75 = (direct_out_b12000001_c4_s71_use_e4_exclude_c4_s71 - {{2{1'b0}}, direct_out_b12000001_c4_s66_use_e4_exclude_c4_s66});
wire [30:0] direct_out_b12000001_c4_s76_use_e4_exclude_c4_s76 = ({{1{1'b0}}, direct_out_b12000001_c4_s74_use_e4_exclude_c4_s74} + {{13{1'b0}}, direct_out_b12000001_c4_s75_use_e4_exclude_c4_s75});
wire [7:0] pipeline_b1_v4117_g0_read_e4_w8s = pipeline_b1_v4117_g0_q;
wire [7:0] direct_out_b12000001_c4_s77_use_e4_exclude_c4_s77 = (direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72 ? 8'd0 : pipeline_b1_v4117_g0_read_e4_w8s);
wire [31:0] direct_out_b12000001_c4_s79_use_e4_exclude_c4_s79 = ({{31{1'b0}}, direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72} ^ 32'd1);
wire [30:0] pipeline_b1_v4100_g0_read_e4_w31u = pipeline_b1_v4100_g0_q;
wire [30:0] direct_out_b12000001_c4_s80_use_e4_exclude_c4_s80 = (direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72 ? direct_out_b12000001_c4_s76_use_e4_exclude_c4_s76 : pipeline_b1_v4100_g0_read_e4_w31u);
wire direct_out_b12000001_c4_s81_use_e4_exclude_c4_s81 = (direct_out_b12000001_c4_s0_use_e4_exclude_c4_s0 & direct_out_b12000001_c4_s79_use_e4_exclude_c4_s79[0]);
wire [31:0] direct_out_b12000001_c4_s83_use_e4_exclude_c4_s83 = (direct_out_b12000001_c4_s81_use_e4_exclude_c4_s81 ? 32'd0 : pipeline_b1_v4127_g0_read_e4_w32s);
wire [29:0] pipeline_b1_v4101_g0_read_e4_w30u = pipeline_b1_v4101_g0_q;
wire [29:0] direct_out_b12000001_c4_s84_use_e4_exclude_c4_s84 = (direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72 ? direct_out_b12000001_c4_s74_use_e4_exclude_c4_s74 : pipeline_b1_v4101_g0_read_e4_w30u);
wire [31:0] pipeline_b1_v4099_g0_read_e4_w32s = pipeline_b1_v4099_g0_q;
wire [31:0] direct_out_b12000001_c4_s85_use_e4_exclude_c4_s85 = (direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72 ? 32'd0 : pipeline_b1_v4099_g0_read_e4_w32s);
wire [15:0] pipeline_b1_v4123_g0_read_e4_w16u = pipeline_b1_v4123_g0_q;
wire [15:0] direct_out_b12000001_c4_s86_use_e4_exclude_c4_s86;
wire direct_out_b12000001_c4_s87_use_e4_exclude_c4_s87;
wire [31:0] direct_out_b12000001_c4_s88_use_e4_exclude_c4_s88 = (direct_out_b12000001_c4_s87_use_e4_exclude_c4_s87 ? direct_out_b12000001_c4_s2_use_e4_exclude_c4_s2 : direct_out_b12000001_c4_s83_use_e4_exclude_c4_s83);
wire direct_out_b12000001_c4_s89_use_e4_exclude_c4_s89 = ($unsigned(direct_out_b12000001_c4_s85_use_e4_exclude_c4_s85) < $unsigned({{1{1'b0}}, direct_out_b12000001_c4_s80_use_e4_exclude_c4_s80}));
wire direct_out_b12000001_c4_s90_use_e4_exclude_c4_s90 = (!($unsigned(direct_out_b12000001_c4_s85_use_e4_exclude_c4_s85) < $unsigned({{2{1'b0}}, direct_out_b12000001_c4_s84_use_e4_exclude_c4_s84})));
wire direct_out_b12000001_c4_s91_use_e4_exclude_c4_s91 = ($unsigned({{24{(($signed(direct_out_b12000001_c4_s77_use_e4_exclude_c4_s77) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c4_s77_use_e4_exclude_c4_s77}) == $unsigned(32'd1));
wire [31:0] pipeline_b1_v4134_g0_read_e4_w32s = pipeline_b1_v4134_g0_q;
wire direct_out_b12000001_c4_s92_use_e4_exclude_c4_s92 = ($unsigned(pipeline_b1_v4134_g0_read_e4_w32s) == $unsigned({{16{1'b0}}, direct_out_b12000001_c4_s86_use_e4_exclude_c4_s86}));
wire [31:0] pipeline_b1_v4121_g0_read_e4_w32s = pipeline_b1_v4121_g0_q;
wire [31:0] direct_out_b12000001_c4_s93_use_e4_exclude_c4_s93 = (direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72 ? 32'd0 : pipeline_b1_v4121_g0_read_e4_w32s);
wire direct_out_b12000001_c4_s94_use_e4_exclude_c4_s94 = ($unsigned(direct_out_b12000001_c4_s88_use_e4_exclude_c4_s88) == $unsigned(32'd272));
wire direct_out_b12000001_c4_s95_use_e4_exclude_c4_s95 = (!(|{{24{(($signed(direct_out_b12000001_c4_s77_use_e4_exclude_c4_s77) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c4_s77_use_e4_exclude_c4_s77}));
wire [31:0] direct_out_b12000001_c4_s96_use_e4_exclude_c4_s96 = (direct_out_b12000001_c4_s93_use_e4_exclude_c4_s93 + 32'd1);
wire direct_out_b12000001_c4_s97_use_e4_exclude_c4_s97 = ($unsigned(direct_out_b12000001_c4_s88_use_e4_exclude_c4_s88) == $unsigned(32'd273));
wire direct_out_b12000001_c4_s98_use_e4_exclude_c4_s98 = (direct_out_b12000001_c4_s81_use_e4_exclude_c4_s81 ? 1'd1 : pipeline_b1_v4125_g0_read_e4_w1u);
wire direct_out_b12000001_c4_s99_use_e4_exclude_c4_s99 = ($unsigned(direct_out_b12000001_c4_s88_use_e4_exclude_c4_s88) < $unsigned(32'd273));
wire direct_out_b12000001_c4_s100_use_e4_exclude_c4_s100 = (direct_out_b12000001_c4_s99_use_e4_exclude_c4_s99 ? direct_out_b12000001_c4_s94_use_e4_exclude_c4_s94 : direct_out_b12000001_c4_s97_use_e4_exclude_c4_s97);
wire direct_out_b12000001_c4_s101_use_e4_exclude_c4_s101 = (direct_out_b12000001_c4_s87_use_e4_exclude_c4_s87 ? direct_out_b12000001_c4_s3_use_e4_exclude_c4_s3 : direct_out_b12000001_c4_s98_use_e4_exclude_c4_s98);
wire direct_out_b12000001_c4_s103_use_e4_exclude_c4_s103 = (direct_out_b12000001_c4_s6_use_e4_exclude_c4_s6 & direct_out_b12000001_c4_s100_use_e4_exclude_c4_s100);
wire direct_out_b12000001_c4_s104_use_e4_exclude_c4_s104 = (direct_out_b12000001_c4_s5_use_e4_exclude_c4_s5 & direct_out_b12000001_c4_s101_use_e4_exclude_c4_s101);
wire [15:0] pipeline_b1_v4126_g0_read_e4_w16u = pipeline_b1_v4126_g0_q;
wire [15:0] direct_out_b12000001_c4_s106_use_e4_exclude_c4_s106;
wire [15:0] direct_out_b12000001_c4_s107_use_e4_exclude_c4_s107;
wire [15:0] direct_out_b12000001_c4_s108_use_e4_exclude_c4_s108 = (direct_out_b12000001_c4_s87_use_e4_exclude_c4_s87 ? direct_out_b12000001_c4_s106_use_e4_exclude_c4_s106 : direct_out_b12000001_c4_s107_use_e4_exclude_c4_s107);
wire direct_out_b12000001_c4_s109_use_e4_exclude_c4_s109 = (direct_out_b12000001_c4_s99_use_e4_exclude_c4_s99 & direct_out_b12000001_c4_s104_use_e4_exclude_c4_s104);
wire direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110 = (direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8 | direct_out_b12000001_c4_s109_use_e4_exclude_c4_s109);
wire direct_out_b12000001_c4_s111_use_e4_exclude_c4_s111 = (direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire [31:0] pipeline_b1_v4129_g0_read_e4_w32s = pipeline_b1_v4129_g0_q;
wire [31:0] pipeline_b1_v4294_g0_read_e4_w32s = pipeline_b1_v4294_g0_q;
wire [31:0] direct_out_b12000001_c4_s112_use_e4_exclude_c4_s112 = (direct_out_b12000001_c4_s1_use_e4_exclude_c4_s1 ? pipeline_b1_v4129_g0_read_e4_w32s : pipeline_b1_v4294_g0_read_e4_w32s);
wire [31:0] direct_out_b12000001_c4_s113_use_e4_exclude_c4_s113 = (direct_out_b12000001_c4_s81_use_e4_exclude_c4_s81 ? pipeline_b1_v4294_g0_read_e4_w32s : pipeline_b1_v4129_g0_read_e4_w32s);
wire direct_out_b12000001_c4_s114_use_e4_exclude_c4_s114 = (!direct_out_b12000001_c4_s67_use_e4_exclude_c4_s67);
wire [31:0] direct_out_b12000001_c4_s115_use_e4_exclude_c4_s115 = (direct_out_b12000001_c4_s87_use_e4_exclude_c4_s87 ? direct_out_b12000001_c4_s112_use_e4_exclude_c4_s112 : direct_out_b12000001_c4_s113_use_e4_exclude_c4_s113);
wire direct_out_b12000001_c4_s117_use_e4_exclude_c4_s117 = (direct_out_b12000001_c4_s103_use_e4_exclude_c4_s103 & direct_out_b12000001_c4_s104_use_e4_exclude_c4_s104);
wire direct_out_b12000001_c4_s121_use_e4_exclude_c4_s121 = (direct_out_b12000001_c4_s49_use_e4_exclude_c4_s49 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s122_use_e4_exclude_c4_s122 = (direct_out_b12000001_c4_s50_use_e4_exclude_c4_s50 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s123_use_e4_exclude_c4_s123 = (direct_out_b12000001_c4_s51_use_e4_exclude_c4_s51 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s124_use_e4_exclude_c4_s124 = (direct_out_b12000001_c4_s52_use_e4_exclude_c4_s52 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s125_use_e4_exclude_c4_s125 = (direct_out_b12000001_c4_s53_use_e4_exclude_c4_s53 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s126_use_e4_exclude_c4_s126 = (direct_out_b12000001_c4_s54_use_e4_exclude_c4_s54 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s127_use_e4_exclude_c4_s127 = (direct_out_b12000001_c4_s55_use_e4_exclude_c4_s55 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s128_use_e4_exclude_c4_s128 = (direct_out_b12000001_c4_s56_use_e4_exclude_c4_s56 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s129_use_e4_exclude_c4_s129 = (direct_out_b12000001_c4_s57_use_e4_exclude_c4_s57 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s130_use_e4_exclude_c4_s130 = (direct_out_b12000001_c4_s58_use_e4_exclude_c4_s58 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s131_use_e4_exclude_c4_s131 = (direct_out_b12000001_c4_s59_use_e4_exclude_c4_s59 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire direct_out_b12000001_c4_s132_use_e4_exclude_c4_s132 = (direct_out_b12000001_c4_s60_use_e4_exclude_c4_s60 & direct_out_b12000001_c4_s110_use_e4_exclude_c4_s110);
wire [24:0] pipeline_b1_v4124_g0_read_e4_w25u = pipeline_b1_v4124_g0_q;
wire [24:0] direct_out_b12000001_c4_s133_use_e4_exclude_c4_s133;
wire [31:0] direct_out_b12000001_c4_s134_use_e4_exclude_c4_s134 = ({{7{1'b0}}, direct_out_b12000001_c4_s133_use_e4_exclude_c4_s133} + direct_out_b12000001_c4_s93_use_e4_exclude_c4_s93);
wire [31:0] pipeline_b1_v4128_g0_read_e4_w32s = pipeline_b1_v4128_g0_q;
wire [31:0] direct_out_b12000001_c4_s135_use_e4_exclude_c4_s135;
wire [31:0] direct_out_b12000001_c4_s136_use_e4_exclude_c4_s136;
wire [31:0] direct_out_b12000001_c4_s137_use_e4_exclude_c4_s137 = (direct_out_b12000001_c4_s87_use_e4_exclude_c4_s87 ? direct_out_b12000001_c4_s135_use_e4_exclude_c4_s135 : direct_out_b12000001_c4_s136_use_e4_exclude_c4_s136);
wire [31:0] pipeline_b1_v4135_g0_read_e4_w32s = pipeline_b1_v4135_g0_q;
wire [31:0] direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 = (direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8 ? pipeline_b1_v4135_g0_read_e4_w32s : direct_out_b12000001_c4_s137_use_e4_exclude_c4_s137);
wire [7:0] store_b1_c4_s139_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s140_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s141_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s142_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s143_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s144_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s145_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s146_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s147_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s148_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s149_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [7:0] store_b1_c4_s150_payload_use_e4 = {{{31{1'b0}}, direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8}};
wire [29:0] pipeline_b1_v4122_g0_read_e5_w30s = pipeline_b1_v4122_g0_q;
wire [31:0] direct_out_b12000001_c5_s0_use_e5_exclude_c5_s0 = ({{2{(($signed(pipeline_b1_v4122_g0_read_e5_w30s) < 30'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4122_g0_read_e5_w30s} << 2);
wire [31:0] direct_out_b12000001_c5_s1_use_e5_exclude_c5_s1 = (32'd11 - direct_out_b12000001_c5_s0_use_e5_exclude_c5_s0);
wire [2:0] direct_out_b12000001_c5_s2_use_e5_exclude_c5_s2 = (direct_out_b12000001_c5_s1_use_e5_exclude_c5_s1[2:0] & 3'd4);
wire pipeline_b1_v4133_g0_read_e5_w1u = pipeline_b1_v4133_g0_q;
wire [31:0] direct_out_b12000001_c5_s4_use_e5_exclude_c5_s4 = (32'd10 - direct_out_b12000001_c5_s0_use_e5_exclude_c5_s0);
wire [2:0] direct_out_b12000001_c5_s5_use_e5_exclude_c5_s5 = (direct_out_b12000001_c5_s4_use_e5_exclude_c5_s4[2:0] & 3'd4);
wire [31:0] direct_out_b12000001_c5_s6_use_e5_exclude_c5_s6 = (32'd8 - direct_out_b12000001_c5_s0_use_e5_exclude_c5_s0);
wire [2:0] direct_out_b12000001_c5_s7_use_e5_exclude_c5_s7 = (direct_out_b12000001_c5_s6_use_e5_exclude_c5_s6[2:0] & 3'd4);
wire [31:0] direct_out_b12000001_c5_s8_use_e5_exclude_c5_s8 = (32'd9 - direct_out_b12000001_c5_s0_use_e5_exclude_c5_s0);
wire [2:0] direct_out_b12000001_c5_s9_use_e5_exclude_c5_s9 = (direct_out_b12000001_c5_s8_use_e5_exclude_c5_s8[2:0] & 3'd4);
wire [4:0] direct_out_b12000001_c5_s10_use_e5_exclude_c5_s10 = (direct_out_b12000001_c5_s4_use_e5_exclude_c5_s4[4:0] & 5'd16);
wire [4:0] direct_out_b12000001_c5_s11_use_e5_exclude_c5_s11 = (direct_out_b12000001_c5_s8_use_e5_exclude_c5_s8[4:0] & 5'd16);
wire [4:0] direct_out_b12000001_c5_s12_use_e5_exclude_c5_s12 = (direct_out_b12000001_c5_s6_use_e5_exclude_c5_s6[4:0] & 5'd16);
wire [4:0] direct_out_b12000001_c5_s13_use_e5_exclude_c5_s13 = (direct_out_b12000001_c5_s1_use_e5_exclude_c5_s1[4:0] & 5'd16);
wire direct_out_b12000001_c5_s14_use_e5_exclude_c5_s14 = (!(|{{29{1'b0}}, direct_out_b12000001_c5_s2_use_e5_exclude_c5_s2}));
wire [7:0] direct_out_b12000001_c5_s15_use_e5_exclude_c5_s15 = (direct_out_b12000001_c5_s14_use_e5_exclude_c5_s14 ? 8'd8 : 8'd128);
wire [15:0] direct_out_b12000001_c5_s16_use_e5_exclude_c5_s16 = ({{8{1'b0}}, direct_out_b12000001_c5_s15_use_e5_exclude_c5_s15} << 8);
wire direct_out_b12000001_c5_s17_use_e5_exclude_c5_s17 = (!(|{{29{1'b0}}, direct_out_b12000001_c5_s5_use_e5_exclude_c5_s5}));
wire direct_out_b12000001_c5_s18_use_e5_exclude_c5_s18 = (!(|{{29{1'b0}}, direct_out_b12000001_c5_s7_use_e5_exclude_c5_s7}));
wire direct_out_b12000001_c5_s19_use_e5_exclude_c5_s19 = (!(|{{29{1'b0}}, direct_out_b12000001_c5_s9_use_e5_exclude_c5_s9}));
wire [28:0] direct_out_b12000001_c5_s20_use_e5_exclude_c5_s20 = (direct_out_b12000001_c5_s1_use_e5_exclude_c5_s1 >> 3);
wire direct_out_b12000001_c5_s21_use_e5_exclude_c5_s21 = direct_out_b12000001_c5_s20_use_e5_exclude_c5_s20[0];
wire [15:0] direct_out_b12000001_c5_s22_use_e5_exclude_c5_s22 = (direct_out_b12000001_c5_s21_use_e5_exclude_c5_s21 ? direct_out_b12000001_c5_s16_use_e5_exclude_c5_s16 : {{8{1'b0}}, direct_out_b12000001_c5_s15_use_e5_exclude_c5_s15});
wire [6:0] direct_out_b12000001_c5_s23_use_e5_exclude_c5_s23 = (direct_out_b12000001_c5_s17_use_e5_exclude_c5_s17 ? 7'd4 : 7'd64);
wire [14:0] direct_out_b12000001_c5_s24_use_e5_exclude_c5_s24 = ({{8{1'b0}}, direct_out_b12000001_c5_s23_use_e5_exclude_c5_s23} << 8);
wire [28:0] direct_out_b12000001_c5_s25_use_e5_exclude_c5_s25 = (direct_out_b12000001_c5_s8_use_e5_exclude_c5_s8 >> 3);
wire direct_out_b12000001_c5_s26_use_e5_exclude_c5_s26 = direct_out_b12000001_c5_s25_use_e5_exclude_c5_s25[0];
wire [28:0] direct_out_b12000001_c5_s27_use_e5_exclude_c5_s27 = (direct_out_b12000001_c5_s4_use_e5_exclude_c5_s4 >> 3);
wire direct_out_b12000001_c5_s28_use_e5_exclude_c5_s28 = direct_out_b12000001_c5_s27_use_e5_exclude_c5_s27[0];
wire [14:0] direct_out_b12000001_c5_s29_use_e5_exclude_c5_s29 = (direct_out_b12000001_c5_s28_use_e5_exclude_c5_s28 ? direct_out_b12000001_c5_s24_use_e5_exclude_c5_s24 : {{8{1'b0}}, direct_out_b12000001_c5_s23_use_e5_exclude_c5_s23});
wire [28:0] direct_out_b12000001_c5_s30_use_e5_exclude_c5_s30 = (direct_out_b12000001_c5_s6_use_e5_exclude_c5_s6 >> 3);
wire direct_out_b12000001_c5_s31_use_e5_exclude_c5_s31 = direct_out_b12000001_c5_s30_use_e5_exclude_c5_s30[0];
wire [31:0] direct_out_b12000001_c5_s32_use_e5_exclude_c5_s32 = ({{16{1'b0}}, direct_out_b12000001_c5_s22_use_e5_exclude_c5_s22} << 16);
wire direct_out_b12000001_c5_s33_use_e5_exclude_c5_s33 = (!(|{{27{1'b0}}, direct_out_b12000001_c5_s10_use_e5_exclude_c5_s10}));
wire [30:0] direct_out_b12000001_c5_s34_use_e5_exclude_c5_s34 = ({{16{1'b0}}, direct_out_b12000001_c5_s29_use_e5_exclude_c5_s29} << 16);
wire [30:0] direct_out_b12000001_c5_s35_use_e5_exclude_c5_s35 = (direct_out_b12000001_c5_s33_use_e5_exclude_c5_s33 ? {{16{1'b0}}, direct_out_b12000001_c5_s29_use_e5_exclude_c5_s29} : direct_out_b12000001_c5_s34_use_e5_exclude_c5_s34);
wire direct_out_b12000001_c5_s36_use_e5_exclude_c5_s36 = (!(|{{27{1'b0}}, direct_out_b12000001_c5_s11_use_e5_exclude_c5_s11}));
wire direct_out_b12000001_c5_s37_use_e5_exclude_c5_s37 = (!(|{{27{1'b0}}, direct_out_b12000001_c5_s12_use_e5_exclude_c5_s12}));
wire direct_out_b12000001_c5_s38_use_e5_exclude_c5_s38 = (!(|{{27{1'b0}}, direct_out_b12000001_c5_s13_use_e5_exclude_c5_s13}));
wire [31:0] direct_out_b12000001_c5_s39_use_e5_exclude_c5_s39 = (direct_out_b12000001_c5_s38_use_e5_exclude_c5_s38 ? {{16{1'b0}}, direct_out_b12000001_c5_s22_use_e5_exclude_c5_s22} : direct_out_b12000001_c5_s32_use_e5_exclude_c5_s32);
wire [31:0] pipeline_b1_v4122_g0_read_e5_w32s = pipeline_b1_v4122_g0_q;
wire [31:0] direct_out_b12000001_c5_s40_use_e5_exclude_c5_s40 = (pipeline_b1_v4122_g0_read_e5_w32s + 32'd1);
wire direct_out_b12000001_c5_s41_use_e5_exclude_c5_s41 = ($unsigned(direct_out_b12000001_c5_s40_use_e5_exclude_c5_s40) < $unsigned(32'd3));
wire direct_out_b12000001_c5_s42_use_e5_exclude_c5_s42 = ($unsigned(32'd2) < $unsigned(direct_out_b12000001_c5_s40_use_e5_exclude_c5_s40));
wire [31:0] pipeline_b1_v4294_g1_read_e5_w32s = pipeline_b1_v4294_g1_q;
wire [22:0] direct_out_b12000001_c5_s43_use_e5_exclude_c5_s43 = (pipeline_b1_v4294_g1_read_e5_w32s >> 9);
wire [8:0] direct_out_b12000001_c5_s44_use_e5_exclude_c5_s44 = direct_out_b12000001_c5_s43_use_e5_exclude_c5_s43[8:0];
wire [8:0] pipeline_b1_v4115_g0_read_e5_w9u = pipeline_b1_v4115_g0_q;
wire [8:0] direct_out_b12000001_c5_s45_use_e5_exclude_c5_s45;
wire [31:0] pipeline_b1_v4295_g1_read_e5_w32s = pipeline_b1_v4295_g1_q;
wire [22:0] direct_out_b12000001_c5_s46_use_e5_exclude_c5_s46 = (pipeline_b1_v4295_g1_read_e5_w32s >> 9);
wire [8:0] direct_out_b12000001_c5_s47_use_e5_exclude_c5_s47 = direct_out_b12000001_c5_s46_use_e5_exclude_c5_s46[8:0];
wire [8:0] pipeline_b1_v4111_g0_read_e5_w9u = pipeline_b1_v4111_g0_q;
wire [8:0] direct_out_b12000001_c5_s48_use_e5_exclude_c5_s48;
wire [31:0] pipeline_b1_v4296_g1_read_e5_w32s = pipeline_b1_v4296_g1_q;
wire [22:0] direct_out_b12000001_c5_s49_use_e5_exclude_c5_s49 = (pipeline_b1_v4296_g1_read_e5_w32s >> 9);
wire [8:0] direct_out_b12000001_c5_s50_use_e5_exclude_c5_s50 = direct_out_b12000001_c5_s49_use_e5_exclude_c5_s49[8:0];
wire [8:0] pipeline_b1_v4103_g0_read_e5_w9u = pipeline_b1_v4103_g0_q;
wire [8:0] direct_out_b12000001_c5_s51_use_e5_exclude_c5_s51;
wire [31:0] direct_out_b12000001_c5_s52_use_e5_exclude_c5_s52 = ({{23{1'b0}}, direct_out_b12000001_c5_s45_use_e5_exclude_c5_s45} + 32'd4294967295);
wire [13:0] direct_out_b12000001_c5_s53_use_e5_exclude_c5_s53 = (pipeline_b1_v4294_g1_read_e5_w32s >> 18);
wire direct_out_b12000001_c5_s54_use_e5_exclude_c5_s54 = direct_out_b12000001_c5_s53_use_e5_exclude_c5_s53[0];
wire pipeline_b1_v4113_g0_read_e5_w1u = pipeline_b1_v4113_g0_q;
wire direct_out_b12000001_c5_s55_use_e5_exclude_c5_s55;
wire [31:0] direct_out_b12000001_c5_s56_use_e5_exclude_c5_s56 = ({{1{(($signed(direct_out_b12000001_c5_s52_use_e5_exclude_c5_s52[30:0]) < 31'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c5_s52_use_e5_exclude_c5_s52[30:0]} << 1);
wire direct_out_b12000001_c5_s57_use_e5_exclude_c5_s57 = ($unsigned({{31{1'b0}}, direct_out_b12000001_c5_s55_use_e5_exclude_c5_s55}) != $unsigned(32'd1));
wire [31:0] direct_out_b12000001_c5_s58_use_e5_exclude_c5_s58 = (direct_out_b12000001_c5_s57_use_e5_exclude_c5_s57 ? direct_out_b12000001_c5_s52_use_e5_exclude_c5_s52 : direct_out_b12000001_c5_s56_use_e5_exclude_c5_s56);
wire [31:0] direct_out_b12000001_c5_s59_use_e5_exclude_c5_s59 = ({{23{1'b0}}, direct_out_b12000001_c5_s48_use_e5_exclude_c5_s48} + 32'd4294967295);
wire [13:0] direct_out_b12000001_c5_s60_use_e5_exclude_c5_s60 = (pipeline_b1_v4295_g1_read_e5_w32s >> 18);
wire direct_out_b12000001_c5_s61_use_e5_exclude_c5_s61 = direct_out_b12000001_c5_s60_use_e5_exclude_c5_s60[0];
wire pipeline_b1_v4109_g0_read_e5_w1u = pipeline_b1_v4109_g0_q;
wire direct_out_b12000001_c5_s62_use_e5_exclude_c5_s62;
wire [31:0] direct_out_b12000001_c5_s63_use_e5_exclude_c5_s63 = ({{1{(($signed(direct_out_b12000001_c5_s59_use_e5_exclude_c5_s59[30:0]) < 31'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c5_s59_use_e5_exclude_c5_s59[30:0]} << 1);
wire direct_out_b12000001_c5_s64_use_e5_exclude_c5_s64 = ($unsigned({{31{1'b0}}, direct_out_b12000001_c5_s62_use_e5_exclude_c5_s62}) != $unsigned(32'd1));
wire [31:0] direct_out_b12000001_c5_s65_use_e5_exclude_c5_s65 = (direct_out_b12000001_c5_s64_use_e5_exclude_c5_s64 ? direct_out_b12000001_c5_s59_use_e5_exclude_c5_s59 : direct_out_b12000001_c5_s63_use_e5_exclude_c5_s63);
wire [8:0] pipeline_b1_v4294_g1_read_e5_w9s = pipeline_b1_v4294_g1_q;
wire [31:0] direct_out_b12000001_c5_s67_use_e5_exclude_c5_s67 = ({{23{1'b0}}, direct_out_b12000001_c5_s51_use_e5_exclude_c5_s51} + 32'd4294967295);
wire [13:0] direct_out_b12000001_c5_s68_use_e5_exclude_c5_s68 = (pipeline_b1_v4296_g1_read_e5_w32s >> 18);
wire direct_out_b12000001_c5_s69_use_e5_exclude_c5_s69 = direct_out_b12000001_c5_s68_use_e5_exclude_c5_s68[0];
wire pipeline_b1_v4105_g0_read_e5_w1u = pipeline_b1_v4105_g0_q;
wire direct_out_b12000001_c5_s70_use_e5_exclude_c5_s70;
wire [31:0] direct_out_b12000001_c5_s71_use_e5_exclude_c5_s71 = ({{1{(($signed(direct_out_b12000001_c5_s67_use_e5_exclude_c5_s67[30:0]) < 31'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c5_s67_use_e5_exclude_c5_s67[30:0]} << 1);
wire [8:0] pipeline_b1_v4295_g1_read_e5_w9s = pipeline_b1_v4295_g1_q;
wire direct_out_b12000001_c5_s73_use_e5_exclude_c5_s73 = ($unsigned({{31{1'b0}}, direct_out_b12000001_c5_s70_use_e5_exclude_c5_s70}) != $unsigned(32'd1));
wire [7:0] direct_out_b12000001_c5_s74_use_e5_exclude_c5_s74;
wire [6:0] direct_out_b12000001_c5_s76_use_e5_exclude_c5_s76 = ({{1{1'b0}}, direct_out_b12000001_c5_s74_use_e5_exclude_c5_s74} >> 1);
wire direct_out_b12000001_c5_s77_use_e5_exclude_c5_s77 = direct_out_b12000001_c5_s76_use_e5_exclude_c5_s76[0];
wire [31:0] direct_out_b12000001_c5_s78_use_e5_exclude_c5_s78 = (direct_out_b12000001_c5_s73_use_e5_exclude_c5_s73 ? direct_out_b12000001_c5_s67_use_e5_exclude_c5_s67 : direct_out_b12000001_c5_s71_use_e5_exclude_c5_s71);
wire [8:0] pipeline_b1_v4296_g1_read_e5_w9s = pipeline_b1_v4296_g1_q;
wire [8:0] pipeline_b1_v4114_g0_read_e5_w9u = pipeline_b1_v4114_g0_q;
wire [8:0] direct_out_b12000001_c5_s80_use_e5_exclude_c5_s80;
wire [1:0] pipeline_b1_v4097_g0_read_e5_w2u = pipeline_b1_v4097_g0_q;
wire [1:0] direct_out_b12000001_c5_s81_use_e5_exclude_c5_s81;
wire [8:0] pipeline_b1_v4110_g0_read_e5_w9u = pipeline_b1_v4110_g0_q;
wire [8:0] direct_out_b12000001_c5_s82_use_e5_exclude_c5_s82;
wire [1:0] direct_out_b12000001_c5_s83_use_e5_exclude_c5_s83;
wire [31:0] direct_out_b12000001_c5_s85_use_e5_exclude_c5_s85 = (direct_out_b12000001_c5_s58_use_e5_exclude_c5_s58 + {{23{1'b0}}, direct_out_b12000001_c5_s80_use_e5_exclude_c5_s80});
wire [31:0] direct_out_b12000001_c5_s86_use_e5_exclude_c5_s86 = (direct_out_b12000001_c5_s65_use_e5_exclude_c5_s65 + {{23{1'b0}}, direct_out_b12000001_c5_s82_use_e5_exclude_c5_s82});
wire [8:0] pipeline_b1_v4104_g0_read_e5_w9u = pipeline_b1_v4104_g0_q;
wire [8:0] direct_out_b12000001_c5_s87_use_e5_exclude_c5_s87;
wire [31:0] direct_out_b12000001_c5_s88_use_e5_exclude_c5_s88 = (direct_out_b12000001_c5_s78_use_e5_exclude_c5_s78 + {{23{1'b0}}, direct_out_b12000001_c5_s87_use_e5_exclude_c5_s87});
wire direct_out_b12000001_c5_s89_use_e5_exclude_c5_s89;
wire pipeline_b1_v4118_g0_read_e5_w1u = pipeline_b1_v4118_g0_q;
wire direct_out_b12000001_c5_s90_use_e5_exclude_c5_s90;
wire direct_out_b12000001_c5_s92_use_e5_exclude_c5_s92 = ($unsigned({{30{1'b0}}, direct_out_b12000001_c5_s83_use_e5_exclude_c5_s83}) != $unsigned(32'd2));
wire direct_out_b12000001_c5_s93_use_e5_exclude_c5_s93;
wire direct_out_b12000001_c5_s94_use_e5_exclude_c5_s94;
wire direct_out_b12000001_c5_s95_use_e5_exclude_c5_s95 = (!direct_out_b12000001_c5_s90_use_e5_exclude_c5_s90);
wire direct_out_b12000001_c5_s96_use_e5_exclude_c5_s96 = (pipeline_b1_v4133_g0_read_e5_w1u & direct_out_b12000001_c5_s89_use_e5_exclude_c5_s89);
wire direct_out_b12000001_c5_s98_use_e5_exclude_c5_s98 = (direct_out_b12000001_c5_s95_use_e5_exclude_c5_s95 & direct_out_b12000001_c5_s94_use_e5_exclude_c5_s94);
wire direct_out_b12000001_c5_s99_use_e5_exclude_c5_s99;
wire direct_out_b12000001_c5_s100_use_e5_exclude_c5_s100;
wire direct_out_b12000001_c5_s101_use_e5_exclude_c5_s101 = (!direct_out_b12000001_c5_s99_use_e5_exclude_c5_s99);
wire direct_out_b12000001_c5_s102_use_e5_exclude_c5_s102 = (direct_out_b12000001_c5_s101_use_e5_exclude_c5_s101 & direct_out_b12000001_c5_s100_use_e5_exclude_c5_s100);
wire direct_out_b12000001_c5_s103_use_e5_exclude_c5_s103;
wire direct_out_b12000001_c5_s104_use_e5_exclude_c5_s104 = (direct_out_b12000001_c5_s98_use_e5_exclude_c5_s98 & direct_out_b12000001_c5_s103_use_e5_exclude_c5_s103);
wire [31:0] direct_out_b12000001_c5_s105_use_e5_exclude_c5_s105;
wire direct_out_b12000001_c5_s106_use_e5_exclude_c5_s106 = direct_out_b12000001_c5_s105_use_e5_exclude_c5_s105[0];
wire direct_out_b12000001_c5_s107_use_e5_exclude_c5_s107 = (direct_out_b12000001_c5_s104_use_e5_exclude_c5_s104 & direct_out_b12000001_c5_s93_use_e5_exclude_c5_s93);
wire [31:0] direct_out_b12000001_c5_s108_use_e5_exclude_c5_s108 = ({{31{1'b0}}, direct_out_b12000001_c5_s106_use_e5_exclude_c5_s106} ^ 32'd1);
wire direct_out_b12000001_c5_s109_use_e5_exclude_c5_s109 = (!direct_out_b12000001_c5_s55_use_e5_exclude_c5_s55);
wire direct_out_b12000001_c5_s110_use_e5_exclude_c5_s110;
wire direct_out_b12000001_c5_s111_use_e5_exclude_c5_s111;
wire direct_out_b12000001_c5_s112_use_e5_exclude_c5_s112 = (|{{23{1'b0}}, direct_out_b12000001_c5_s45_use_e5_exclude_c5_s45});
wire [31:0] direct_out_b12000001_c5_s115_use_e5_exclude_c5_s115;
wire direct_out_b12000001_c5_s116_use_e5_exclude_c5_s116 = direct_out_b12000001_c5_s115_use_e5_exclude_c5_s115[0];
wire direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117 = (direct_out_b12000001_c5_s102_use_e5_exclude_c5_s102 | direct_out_b12000001_c5_s107_use_e5_exclude_c5_s107);
wire direct_out_b12000001_c5_s118_use_e5_exclude_c5_s118 = (direct_out_b12000001_c5_s110_use_e5_exclude_c5_s110 & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117);
wire [31:0] direct_out_b12000001_c5_s119_use_e5_exclude_c5_s119 = ({{31{1'b0}}, direct_out_b12000001_c5_s109_use_e5_exclude_c5_s109} | direct_out_b12000001_c5_s108_use_e5_exclude_c5_s108);
wire direct_out_b12000001_c5_s121_use_e5_exclude_c5_s121 = (direct_out_b12000001_c5_s112_use_e5_exclude_c5_s112 & direct_out_b12000001_c5_s111_use_e5_exclude_c5_s111);
wire direct_out_b12000001_c5_s122_use_e5_exclude_c5_s122;
wire [12:0] direct_out_b12000001_c5_s123_use_e5_exclude_c5_s123 = (pipeline_b1_v4294_g1_read_e5_w32s >> 19);
wire [12:0] direct_out_b12000001_c5_s124_use_e5_exclude_c5_s124 = (pipeline_b1_v4295_g1_read_e5_w32s >> 19);
wire direct_out_b12000001_c5_s125_use_e5_exclude_c5_s125 = (direct_out_b12000001_c5_s62_use_e5_exclude_c5_s62 & direct_out_b12000001_c5_s116_use_e5_exclude_c5_s116);
wire direct_out_b12000001_c5_s126_use_e5_exclude_c5_s126 = (direct_out_b12000001_c5_s122_use_e5_exclude_c5_s122 & direct_out_b12000001_c5_s119_use_e5_exclude_c5_s119[0]);
wire direct_out_b12000001_c5_s127_use_e5_exclude_c5_s127;
wire direct_out_b12000001_c5_s128_use_e5_exclude_c5_s128;
wire direct_out_b12000001_c5_s129_use_e5_exclude_c5_s129 = (direct_out_b12000001_c5_s101_use_e5_exclude_c5_s101 & direct_out_b12000001_c5_s118_use_e5_exclude_c5_s118);
wire direct_out_b12000001_c5_s130_use_e5_exclude_c5_s130 = (!direct_out_b12000001_c5_s128_use_e5_exclude_c5_s128);
wire direct_out_b12000001_c5_s131_use_e5_exclude_c5_s131;
wire direct_out_b12000001_c5_s132_use_e5_exclude_c5_s132 = (direct_out_b12000001_c5_s127_use_e5_exclude_c5_s127 | direct_out_b12000001_c5_s125_use_e5_exclude_c5_s125);
wire direct_out_b12000001_c5_s133_use_e5_exclude_c5_s133;
wire direct_out_b12000001_c5_s134_use_e5_exclude_c5_s134 = (!direct_out_b12000001_c5_s133_use_e5_exclude_c5_s133);
wire [31:0] direct_out_b12000001_c5_s136_use_e5_exclude_c5_s136;
wire direct_out_b12000001_c5_s137_use_e5_exclude_c5_s137 = direct_out_b12000001_c5_s136_use_e5_exclude_c5_s136[0];
wire direct_out_b12000001_c5_s138_use_e5_exclude_c5_s138 = (direct_out_b12000001_c5_s107_use_e5_exclude_c5_s107 & direct_out_b12000001_c5_s131_use_e5_exclude_c5_s131);
wire [12:0] pipeline_b1_v4112_g0_read_e5_w13u = pipeline_b1_v4112_g0_q;
wire [12:0] direct_out_b12000001_c5_s139_use_e5_exclude_c5_s139;
wire [12:0] direct_out_b12000001_c5_s140_use_e5_exclude_c5_s140 = (direct_out_b12000001_c5_s132_use_e5_exclude_c5_s132 ? 13'd0 : direct_out_b12000001_c5_s139_use_e5_exclude_c5_s139);
wire direct_out_b12000001_c5_s142_use_e5_exclude_c5_s142;
wire direct_out_b12000001_c5_s143_use_e5_exclude_c5_s143 = (|{{23{1'b0}}, direct_out_b12000001_c5_s48_use_e5_exclude_c5_s48});
wire [12:0] pipeline_b1_v4116_g0_read_e5_w13u = pipeline_b1_v4116_g0_q;
wire [12:0] direct_out_b12000001_c5_s144_use_e5_exclude_c5_s144;
wire [12:0] direct_out_b12000001_c5_s145_use_e5_exclude_c5_s145 = (pipeline_b1_v4296_g1_read_e5_w32s >> 19);
wire direct_out_b12000001_c5_s146_use_e5_exclude_c5_s146 = (direct_out_b12000001_c5_s134_use_e5_exclude_c5_s134 & direct_out_b12000001_c5_s130_use_e5_exclude_c5_s130);
wire [31:0] direct_out_b12000001_c5_s147_use_e5_exclude_c5_s147 = ({{31{1'b0}}, direct_out_b12000001_c5_s146_use_e5_exclude_c5_s146} ^ 32'd1);
wire direct_out_b12000001_c5_s148_use_e5_exclude_c5_s148;
wire direct_out_b12000001_c5_s149_use_e5_exclude_c5_s149 = (direct_out_b12000001_c5_s70_use_e5_exclude_c5_s70 & direct_out_b12000001_c5_s137_use_e5_exclude_c5_s137);
wire direct_out_b12000001_c5_s150_use_e5_exclude_c5_s150;
wire [31:0] direct_out_b12000001_c5_s151_use_e5_exclude_c5_s151 = ({{31{1'b0}}, direct_out_b12000001_c5_s150_use_e5_exclude_c5_s150} ^ 32'd1);
wire direct_out_b12000001_c5_s152_use_e5_exclude_c5_s152;
wire direct_out_b12000001_c5_s153_use_e5_exclude_c5_s153 = (direct_out_b12000001_c5_s143_use_e5_exclude_c5_s143 & direct_out_b12000001_c5_s142_use_e5_exclude_c5_s142);
wire direct_out_b12000001_c5_s154_use_e5_exclude_c5_s154;
wire direct_out_b12000001_c5_s155_use_e5_exclude_c5_s155 = (!direct_out_b12000001_c5_s94_use_e5_exclude_c5_s94);
wire direct_out_b12000001_c5_s156_use_e5_exclude_c5_s156;
wire direct_out_b12000001_c5_s157_use_e5_exclude_c5_s157 = (direct_out_b12000001_c5_s152_use_e5_exclude_c5_s152 | direct_out_b12000001_c5_s149_use_e5_exclude_c5_s149);
wire direct_out_b12000001_c5_s158_use_e5_exclude_c5_s158 = (direct_out_b12000001_c5_s99_use_e5_exclude_c5_s99 & direct_out_b12000001_c5_s100_use_e5_exclude_c5_s100);
wire [12:0] pipeline_b1_v4102_g0_read_e5_w13u = pipeline_b1_v4102_g0_q;
wire [12:0] direct_out_b12000001_c5_s159_use_e5_exclude_c5_s159;
wire [12:0] direct_out_b12000001_c5_s160_use_e5_exclude_c5_s160 = (direct_out_b12000001_c5_s157_use_e5_exclude_c5_s157 ? 13'd0 : direct_out_b12000001_c5_s159_use_e5_exclude_c5_s159);
wire direct_out_b12000001_c5_s161_use_e5_exclude_c5_s161;
wire direct_out_b12000001_c5_s162_use_e5_exclude_c5_s162 = (|{{23{1'b0}}, direct_out_b12000001_c5_s51_use_e5_exclude_c5_s51});
wire direct_out_b12000001_c5_s163_use_e5_exclude_c5_s163 = (direct_out_b12000001_c5_s155_use_e5_exclude_c5_s155 & direct_out_b12000001_c5_s93_use_e5_exclude_c5_s93);
wire direct_out_b12000001_c5_s164_use_e5_exclude_c5_s164;
wire direct_out_b12000001_c5_s165_use_e5_exclude_c5_s165 = (direct_out_b12000001_c5_s99_use_e5_exclude_c5_s99 & direct_out_b12000001_c5_s118_use_e5_exclude_c5_s118);
wire direct_out_b12000001_c5_s166_use_e5_exclude_c5_s166 = (direct_out_b12000001_c5_s158_use_e5_exclude_c5_s158 | direct_out_b12000001_c5_s163_use_e5_exclude_c5_s163);
wire direct_out_b12000001_c5_s167_use_e5_exclude_c5_s167;
wire direct_out_b12000001_c5_s168_use_e5_exclude_c5_s168 = (direct_out_b12000001_c5_s162_use_e5_exclude_c5_s162 & direct_out_b12000001_c5_s161_use_e5_exclude_c5_s161);
wire direct_out_b12000001_c5_s169_use_e5_exclude_c5_s169 = (direct_out_b12000001_c5_s167_use_e5_exclude_c5_s167 & direct_out_b12000001_c5_s129_use_e5_exclude_c5_s129);
wire direct_out_b12000001_c5_s170_use_e5_exclude_c5_s170 = (direct_out_b12000001_c5_s148_use_e5_exclude_c5_s148 | direct_out_b12000001_c5_s128_use_e5_exclude_c5_s128);
wire direct_out_b12000001_c5_s171_use_e5_exclude_c5_s171 = (direct_out_b12000001_c5_s170_use_e5_exclude_c5_s170 ? direct_out_b12000001_c5_s154_use_e5_exclude_c5_s154 : direct_out_b12000001_c5_s156_use_e5_exclude_c5_s156);
wire direct_out_b12000001_c5_s172_use_e5_exclude_c5_s172 = (!direct_out_b12000001_c5_s171_use_e5_exclude_c5_s171);
wire direct_out_b12000001_c5_s173_use_e5_exclude_c5_s173 = (direct_out_b12000001_c5_s172_use_e5_exclude_c5_s172 & direct_out_b12000001_c5_s169_use_e5_exclude_c5_s169);
wire direct_out_b12000001_c5_s174_use_e5_exclude_c5_s174 = (direct_out_b12000001_c5_s166_use_e5_exclude_c5_s166 | direct_out_b12000001_c5_s165_use_e5_exclude_c5_s165);
wire direct_out_b12000001_c5_s175_use_e5_exclude_c5_s175 = (!direct_out_b12000001_c5_s164_use_e5_exclude_c5_s164);
wire direct_out_b12000001_c5_s176_use_e5_exclude_c5_s176 = (direct_out_b12000001_c5_s174_use_e5_exclude_c5_s174 | direct_out_b12000001_c5_s173_use_e5_exclude_c5_s173);
wire direct_out_b12000001_c5_s177_use_e5_exclude_c5_s177 = (!direct_out_b12000001_c5_s104_use_e5_exclude_c5_s104);
wire direct_out_b12000001_c5_s178_use_e5_exclude_c5_s178 = (direct_out_b12000001_c5_s92_use_e5_exclude_c5_s92 & direct_out_b12000001_c5_s175_use_e5_exclude_c5_s175);
wire direct_out_b12000001_c5_s179_use_e5_exclude_c5_s179 = (direct_out_b12000001_c5_s171_use_e5_exclude_c5_s171 & direct_out_b12000001_c5_s169_use_e5_exclude_c5_s169);
wire direct_out_b12000001_c5_s180_use_e5_exclude_c5_s180 = (direct_out_b12000001_c5_s179_use_e5_exclude_c5_s179 | direct_out_b12000001_c5_s176_use_e5_exclude_c5_s176);
wire direct_out_b12000001_c5_s181_use_e5_exclude_c5_s181 = (!direct_out_b12000001_c5_s107_use_e5_exclude_c5_s107);
wire direct_out_b12000001_c5_s182_use_e5_exclude_c5_s182 = (direct_out_b12000001_c5_s177_use_e5_exclude_c5_s177 & direct_out_b12000001_c5_s93_use_e5_exclude_c5_s93);
wire direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 = (direct_out_b12000001_c5_s171_use_e5_exclude_c5_s171 & direct_out_b12000001_c5_s178_use_e5_exclude_c5_s178);
wire [15:0] pipeline_b1_v4157_g0_read_e5_w16u = pipeline_b1_v4157_g0_q;
wire [15:0] direct_out_b12000001_c5_s184_use_e5_exclude_c5_s184;
wire direct_out_b12000001_c5_s185_use_e5_exclude_c5_s185;
wire direct_out_b12000001_c5_s186_use_e5_exclude_c5_s186 = (direct_out_b12000001_c5_s185_use_e5_exclude_c5_s185 & direct_out_b12000001_c5_s129_use_e5_exclude_c5_s129);
wire direct_out_b12000001_c5_s187_use_e5_exclude_c5_s187 = (direct_out_b12000001_c5_s186_use_e5_exclude_c5_s186 | direct_out_b12000001_c5_s180_use_e5_exclude_c5_s180);
wire direct_out_b12000001_c5_s188_use_e5_exclude_c5_s188 = (direct_out_b12000001_c5_s94_use_e5_exclude_c5_s94 & direct_out_b12000001_c5_s182_use_e5_exclude_c5_s182);
wire direct_out_b12000001_c5_s189_use_e5_exclude_c5_s189 = (direct_out_b12000001_c5_s181_use_e5_exclude_c5_s181 & direct_out_b12000001_c5_s131_use_e5_exclude_c5_s131);
wire direct_out_b12000001_c5_s190_use_e5_exclude_c5_s190 = (direct_out_b12000001_c5_s187_use_e5_exclude_c5_s187 | direct_out_b12000001_c5_s189_use_e5_exclude_c5_s189);
wire direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191 = (direct_out_b12000001_c5_s188_use_e5_exclude_c5_s188 | direct_out_b12000001_c5_s138_use_e5_exclude_c5_s138);
wire direct_out_b12000001_c5_s192_use_e5_exclude_c5_s192 = (direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191 | direct_out_b12000001_c5_s190_use_e5_exclude_c5_s190);
wire direct_out_b12000001_c5_s193_use_e5_exclude_c5_s193 = (direct_out_b12000001_c5_s172_use_e5_exclude_c5_s172 & direct_out_b12000001_c5_s178_use_e5_exclude_c5_s178);
wire direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 = (direct_out_b12000001_c5_s192_use_e5_exclude_c5_s192 | direct_out_b12000001_c5_s193_use_e5_exclude_c5_s193);
wire direct_out_b12000001_c5_s196_use_e5_exclude_c5_s196 = (direct_out_b12000001_c5_s89_use_e5_exclude_c5_s89 & direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195);
wire [1:0] direct_out_b12000001_c5_s197_use_e5_exclude_c5_s197 = (direct_out_b12000001_c5_s196_use_e5_exclude_c5_s196 ? direct_out_b12000001_c5_s81_use_e5_exclude_c5_s81 : 2'd2);
wire [31:0] pipeline_b1_v4181_g0_read_e5_w32s = pipeline_b1_v4181_g0_q;
wire [31:0] direct_out_b12000001_c5_s199_use_e5_exclude_c5_s199 = (direct_out_b12000001_c5_s185_use_e5_exclude_c5_s185 ? 32'd0 : pipeline_b1_v4181_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4180_g0_read_e5_w32s = pipeline_b1_v4180_g0_q;
wire [31:0] direct_out_b12000001_c5_s201_use_e5_exclude_c5_s201 = (direct_out_b12000001_c5_s41_use_e5_exclude_c5_s41 ? direct_out_b12000001_c5_s40_use_e5_exclude_c5_s40 : direct_out_b12000001_c5_s199_use_e5_exclude_c5_s199);
wire direct_out_b12000001_c5_s202_use_e5_exclude_c5_s202 = (direct_out_b12000001_c5_s41_use_e5_exclude_c5_s41 | direct_out_b12000001_c5_s185_use_e5_exclude_c5_s185);
wire direct_out_b12000001_c5_s203_use_e5_exclude_c5_s203 = (direct_out_b12000001_c5_s103_use_e5_exclude_c5_s103 & direct_out_b12000001_c5_s42_use_e5_exclude_c5_s42);
wire direct_out_b12000001_c5_s204_use_e5_exclude_c5_s204 = ($unsigned({{30{1'b0}}, direct_out_b12000001_c5_s197_use_e5_exclude_c5_s197}) != $unsigned(32'd2));
wire [31:0] direct_out_b12000001_c5_s205_use_e5_exclude_c5_s205 = (direct_out_b12000001_c5_s103_use_e5_exclude_c5_s103 ? direct_out_b12000001_c5_s201_use_e5_exclude_c5_s201 : pipeline_b1_v4122_g0_read_e5_w32s);
wire [31:0] direct_out_b12000001_c5_s206_use_e5_exclude_c5_s206;
wire [1:0] direct_out_b12000001_c5_s207_use_e5_exclude_c5_s207 = (direct_out_b12000001_c5_s202_use_e5_exclude_c5_s202 ? 2'd1 : 2'd2);
wire direct_out_b12000001_c5_s208_use_e5_exclude_c5_s208;
wire direct_out_b12000001_c5_s209_use_e5_exclude_c5_s209;
wire [31:0] direct_out_b12000001_c5_s210_use_e5_exclude_c5_s210 = (direct_out_b12000001_c5_s209_use_e5_exclude_c5_s209 ? pipeline_b1_v4181_g0_read_e5_w32s : direct_out_b12000001_c5_s205_use_e5_exclude_c5_s205);
wire [31:0] direct_out_b12000001_c5_s211_use_e5_exclude_c5_s211 = (direct_out_b12000001_c5_s209_use_e5_exclude_c5_s209 ? pipeline_b1_v4180_g0_read_e5_w32s : direct_out_b12000001_c5_s206_use_e5_exclude_c5_s206);
wire [7:0] direct_out_b12000001_c5_s212_use_e5_exclude_c5_s212;
wire direct_out_b12000001_c5_s213_use_e5_exclude_c5_s213 = (direct_out_b12000001_c5_s203_use_e5_exclude_c5_s203 & direct_out_b12000001_c5_s167_use_e5_exclude_c5_s167);
wire direct_out_b12000001_c5_s214_use_e5_exclude_c5_s214 = (direct_out_b12000001_c5_s189_use_e5_exclude_c5_s189 | direct_out_b12000001_c5_s163_use_e5_exclude_c5_s163);
wire [31:0] direct_out_b12000001_c5_s215_use_e5_exclude_c5_s215 = (direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191 ? direct_out_b12000001_c5_s210_use_e5_exclude_c5_s210 : 32'd0);
wire [31:0] direct_out_b12000001_c5_s216_use_e5_exclude_c5_s216 = (direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191 ? direct_out_b12000001_c5_s211_use_e5_exclude_c5_s211 : 32'd0);
wire direct_out_b12000001_c5_s217_use_e5_exclude_c5_s217 = (direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191 & direct_out_b12000001_c5_s208_use_e5_exclude_c5_s208);
wire [7:0] direct_out_b12000001_c5_s218_use_e5_exclude_c5_s218 = (direct_out_b12000001_c5_s217_use_e5_exclude_c5_s217 ? direct_out_b12000001_c5_s212_use_e5_exclude_c5_s212 : 8'd2);
wire direct_out_b12000001_c5_s219_use_e5_exclude_c5_s219 = direct_out_b12000001_c5_s83_use_e5_exclude_c5_s83[0];
wire [31:0] direct_out_b12000001_c5_s220_use_e5_exclude_c5_s220;
wire direct_out_b12000001_c5_s221_use_e5_exclude_c5_s221 = (direct_out_b12000001_c5_s179_use_e5_exclude_c5_s179 | direct_out_b12000001_c5_s214_use_e5_exclude_c5_s214);
wire direct_out_b12000001_c5_s222_use_e5_exclude_c5_s222 = (direct_out_b12000001_c5_s103_use_e5_exclude_c5_s103 | direct_out_b12000001_c5_s209_use_e5_exclude_c5_s209);
wire direct_out_b12000001_c5_s223_use_e5_exclude_c5_s223 = (direct_out_b12000001_c5_s193_use_e5_exclude_c5_s193 | direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191);
wire direct_out_b12000001_c5_s225_use_e5_exclude_c5_s225 = (direct_out_b12000001_c5_s209_use_e5_exclude_c5_s209 | direct_out_b12000001_c5_s213_use_e5_exclude_c5_s213);
wire pipeline_b1_v4179_g0_read_e5_w1u = pipeline_b1_v4179_g0_q;
wire direct_out_b12000001_c5_s226_use_e5_exclude_c5_s226 = (direct_out_b12000001_c5_s225_use_e5_exclude_c5_s225 ? pipeline_b1_v4179_g0_read_e5_w1u : direct_out_b12000001_c5_s90_use_e5_exclude_c5_s90);
wire direct_out_b12000001_c5_s228_use_e5_exclude_c5_s228 = (!direct_out_b12000001_c5_s224_use_e5_exclude_c5_s224);
wire direct_out_b12000001_c5_s230_use_e5_exclude_c5_s230 = (!direct_out_b12000001_c5_s170_use_e5_exclude_c5_s170);
wire direct_out_b12000001_c5_s231_use_e5_exclude_c5_s231 = (!direct_out_b12000001_c5_s225_use_e5_exclude_c5_s225);
wire [7:0] direct_out_b12000001_c5_s232_use_e5_exclude_c5_s232 = (direct_out_b12000001_c5_s223_use_e5_exclude_c5_s223 ? direct_out_b12000001_c5_s218_use_e5_exclude_c5_s218 : {{7{1'b0}}, direct_out_b12000001_c5_s221_use_e5_exclude_c5_s221});
wire [7:0] pipeline_b1_v4151_g0_read_e5_w8s = pipeline_b1_v4151_g0_q;
wire [7:0] direct_out_b12000001_c5_s233_use_e5_exclude_c5_s233 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4151_g0_read_e5_w8s : direct_out_b12000001_c5_s232_use_e5_exclude_c5_s232);
wire [1:0] direct_out_b12000001_c5_s234_use_e5_exclude_c5_s234;
wire direct_out_b12000001_c5_s235_use_e5_exclude_c5_s235 = (direct_out_b12000001_c5_s228_use_e5_exclude_c5_s228 & direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194);
wire direct_out_b12000001_c5_s236_use_e5_exclude_c5_s236 = (direct_out_b12000001_c5_s179_use_e5_exclude_c5_s179 | direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191);
wire [31:0] direct_out_b12000001_c5_s237_use_e5_exclude_c5_s237 = (direct_out_b12000001_c5_s236_use_e5_exclude_c5_s236 ? direct_out_b12000001_c5_s215_use_e5_exclude_c5_s215 : pipeline_b1_v4122_g0_read_e5_w32s);
wire [31:0] direct_out_b12000001_c5_s238_use_e5_exclude_c5_s238 = (direct_out_b12000001_c5_s236_use_e5_exclude_c5_s236 ? direct_out_b12000001_c5_s216_use_e5_exclude_c5_s216 : direct_out_b12000001_c5_s220_use_e5_exclude_c5_s220);
wire [31:0] direct_out_b12000001_c5_s239_use_e5_exclude_c5_s239;
wire direct_out_b12000001_c5_s243_use_e5_exclude_c5_s243 = (direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191 & direct_out_b12000001_c5_s231_use_e5_exclude_c5_s231);
wire direct_out_b12000001_c5_s244_use_e5_exclude_c5_s244 = (direct_out_b12000001_c5_s243_use_e5_exclude_c5_s243 ? direct_out_b12000001_c5_s90_use_e5_exclude_c5_s90 : pipeline_b1_v4179_g0_read_e5_w1u);
wire [31:0] direct_out_b12000001_c5_s245_use_e5_exclude_c5_s245 = (direct_out_b12000001_c5_s217_use_e5_exclude_c5_s217 ? direct_out_b12000001_c5_s206_use_e5_exclude_c5_s206 : pipeline_b1_v4180_g0_read_e5_w32s);
wire [31:0] direct_out_b12000001_c5_s246_use_e5_exclude_c5_s246 = (direct_out_b12000001_c5_s217_use_e5_exclude_c5_s217 ? direct_out_b12000001_c5_s205_use_e5_exclude_c5_s205 : pipeline_b1_v4181_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4173_g0_read_e5_w32s = pipeline_b1_v4173_g0_q;
wire [31:0] direct_out_b12000001_c5_s249_use_e5_exclude_c5_s249 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4173_g0_read_e5_w32s : direct_out_b12000001_c5_s239_use_e5_exclude_c5_s239);
wire [30:0] pipeline_b1_v4172_g0_read_e5_w31u = pipeline_b1_v4172_g0_q;
wire [29:0] pipeline_b1_v4171_g0_read_e5_w30u = pipeline_b1_v4171_g0_q;
wire [12:0] pipeline_b1_v4170_g0_read_e5_w13u = pipeline_b1_v4170_g0_q;
wire [12:0] direct_out_b12000001_c5_s252_use_e5_exclude_c5_s252 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4170_g0_read_e5_w13u : direct_out_b12000001_c5_s159_use_e5_exclude_c5_s159);
wire [8:0] pipeline_b1_v4169_g0_read_e5_w9u = pipeline_b1_v4169_g0_q;
wire [8:0] direct_out_b12000001_c5_s253_use_e5_exclude_c5_s253 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4169_g0_read_e5_w9u : direct_out_b12000001_c5_s51_use_e5_exclude_c5_s51);
wire [8:0] pipeline_b1_v4168_g0_read_e5_w9u = pipeline_b1_v4168_g0_q;
wire [8:0] direct_out_b12000001_c5_s254_use_e5_exclude_c5_s254 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4168_g0_read_e5_w9u : direct_out_b12000001_c5_s87_use_e5_exclude_c5_s87);
wire pipeline_b1_v4167_g0_read_e5_w1u = pipeline_b1_v4167_g0_q;
wire direct_out_b12000001_c5_s255_use_e5_exclude_c5_s255 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4167_g0_read_e5_w1u : direct_out_b12000001_c5_s70_use_e5_exclude_c5_s70);
wire pipeline_b1_v4163_g0_read_e5_w1u = pipeline_b1_v4163_g0_q;
wire direct_out_b12000001_c5_s256_use_e5_exclude_c5_s256 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4163_g0_read_e5_w1u : direct_out_b12000001_c5_s62_use_e5_exclude_c5_s62);
wire [8:0] pipeline_b1_v4164_g0_read_e5_w9u = pipeline_b1_v4164_g0_q;
wire [8:0] direct_out_b12000001_c5_s257_use_e5_exclude_c5_s257 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4164_g0_read_e5_w9u : direct_out_b12000001_c5_s82_use_e5_exclude_c5_s82);
wire [8:0] pipeline_b1_v4165_g0_read_e5_w9u = pipeline_b1_v4165_g0_q;
wire [8:0] direct_out_b12000001_c5_s258_use_e5_exclude_c5_s258 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4165_g0_read_e5_w9u : direct_out_b12000001_c5_s48_use_e5_exclude_c5_s48);
wire [12:0] pipeline_b1_v4166_g0_read_e5_w13u = pipeline_b1_v4166_g0_q;
wire [12:0] direct_out_b12000001_c5_s259_use_e5_exclude_c5_s259 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4166_g0_read_e5_w13u : direct_out_b12000001_c5_s139_use_e5_exclude_c5_s139);
wire pipeline_b1_v4159_g0_read_e5_w1u = pipeline_b1_v4159_g0_q;
wire direct_out_b12000001_c5_s260_use_e5_exclude_c5_s260 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4159_g0_read_e5_w1u : direct_out_b12000001_c5_s55_use_e5_exclude_c5_s55);
wire [8:0] pipeline_b1_v4160_g0_read_e5_w9u = pipeline_b1_v4160_g0_q;
wire [8:0] direct_out_b12000001_c5_s261_use_e5_exclude_c5_s261 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4160_g0_read_e5_w9u : direct_out_b12000001_c5_s80_use_e5_exclude_c5_s80);
wire [8:0] pipeline_b1_v4161_g0_read_e5_w9u = pipeline_b1_v4161_g0_q;
wire [8:0] direct_out_b12000001_c5_s262_use_e5_exclude_c5_s262 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4161_g0_read_e5_w9u : direct_out_b12000001_c5_s45_use_e5_exclude_c5_s45);
wire [12:0] pipeline_b1_v4162_g0_read_e5_w13u = pipeline_b1_v4162_g0_q;
wire [12:0] direct_out_b12000001_c5_s263_use_e5_exclude_c5_s263 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4162_g0_read_e5_w13u : direct_out_b12000001_c5_s144_use_e5_exclude_c5_s144);
wire [31:0] pipeline_b1_v4155_g0_read_e5_w32s = pipeline_b1_v4155_g0_q;
wire [31:0] direct_out_b12000001_c5_s264_use_e5_exclude_c5_s264 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4155_g0_read_e5_w32s : direct_out_b12000001_c5_s238_use_e5_exclude_c5_s238);
wire [31:0] pipeline_b1_v4156_g0_read_e5_w32s = pipeline_b1_v4156_g0_q;
wire [31:0] direct_out_b12000001_c5_s265_use_e5_exclude_c5_s265 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4156_g0_read_e5_w32s : direct_out_b12000001_c5_s237_use_e5_exclude_c5_s237);
wire [7:0] direct_out_b12000001_c5_s266_use_e5_exclude_c5_s266 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s232_use_e5_exclude_c5_s232 : pipeline_b1_v4151_g0_read_e5_w8s);
wire [31:0] direct_out_b12000001_c5_s267_use_e5_exclude_c5_s267 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s238_use_e5_exclude_c5_s238 : pipeline_b1_v4155_g0_read_e5_w32s);
wire [31:0] direct_out_b12000001_c5_s268_use_e5_exclude_c5_s268 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s237_use_e5_exclude_c5_s237 : pipeline_b1_v4156_g0_read_e5_w32s);
wire direct_out_b12000001_c5_s270_use_e5_exclude_c5_s270 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s55_use_e5_exclude_c5_s55 : pipeline_b1_v4159_g0_read_e5_w1u);
wire [8:0] direct_out_b12000001_c5_s271_use_e5_exclude_c5_s271 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s80_use_e5_exclude_c5_s80 : pipeline_b1_v4160_g0_read_e5_w9u);
wire [8:0] direct_out_b12000001_c5_s272_use_e5_exclude_c5_s272 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s45_use_e5_exclude_c5_s45 : pipeline_b1_v4161_g0_read_e5_w9u);
wire [12:0] direct_out_b12000001_c5_s273_use_e5_exclude_c5_s273 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s144_use_e5_exclude_c5_s144 : pipeline_b1_v4162_g0_read_e5_w13u);
wire direct_out_b12000001_c5_s274_use_e5_exclude_c5_s274 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s62_use_e5_exclude_c5_s62 : pipeline_b1_v4163_g0_read_e5_w1u);
wire [8:0] direct_out_b12000001_c5_s275_use_e5_exclude_c5_s275 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s82_use_e5_exclude_c5_s82 : pipeline_b1_v4164_g0_read_e5_w9u);
wire [8:0] direct_out_b12000001_c5_s276_use_e5_exclude_c5_s276 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s48_use_e5_exclude_c5_s48 : pipeline_b1_v4165_g0_read_e5_w9u);
wire [12:0] direct_out_b12000001_c5_s277_use_e5_exclude_c5_s277 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s139_use_e5_exclude_c5_s139 : pipeline_b1_v4166_g0_read_e5_w13u);
wire direct_out_b12000001_c5_s278_use_e5_exclude_c5_s278 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s70_use_e5_exclude_c5_s70 : pipeline_b1_v4167_g0_read_e5_w1u);
wire [8:0] direct_out_b12000001_c5_s279_use_e5_exclude_c5_s279 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s87_use_e5_exclude_c5_s87 : pipeline_b1_v4168_g0_read_e5_w9u);
wire [8:0] direct_out_b12000001_c5_s280_use_e5_exclude_c5_s280 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s51_use_e5_exclude_c5_s51 : pipeline_b1_v4169_g0_read_e5_w9u);
wire [12:0] direct_out_b12000001_c5_s281_use_e5_exclude_c5_s281 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s159_use_e5_exclude_c5_s159 : pipeline_b1_v4170_g0_read_e5_w13u);
wire [31:0] direct_out_b12000001_c5_s284_use_e5_exclude_c5_s284 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? direct_out_b12000001_c5_s239_use_e5_exclude_c5_s239 : pipeline_b1_v4173_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4289_g0_read_e5_w32s = pipeline_b1_v4289_g0_q;
wire direct_out_b12000001_c5_s287_use_e5_exclude_c5_s287;
wire direct_out_b12000001_c5_s288_use_e5_exclude_c5_s288 = (direct_out_b12000001_c5_s287_use_e5_exclude_c5_s287 & direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194);
wire direct_out_b12000001_c5_s289_use_e5_exclude_c5_s289 = ($unsigned(pipeline_b1_v4289_g0_read_e5_w32s) < $unsigned(32'd32));
wire direct_out_b12000001_c5_s290_use_e5_exclude_c5_s290 = (direct_out_b12000001_c5_s289_use_e5_exclude_c5_s289 & direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194);
wire [29:0] pipeline_b1_v4289_g0_read_e5_w30s = pipeline_b1_v4289_g0_q;
wire [31:0] direct_out_b12000001_c5_s292_use_e5_exclude_c5_s292;
wire [31:0] direct_out_b12000001_c5_s293_use_e5_exclude_c5_s293 = (direct_out_b12000001_c5_s288_use_e5_exclude_c5_s288 ? direct_out_b12000001_c5_s292_use_e5_exclude_c5_s292 : 32'd0);
wire [29:0] pipeline_b1_v4291_g0_read_e5_w30s = pipeline_b1_v4291_g0_q;
wire [31:0] direct_out_b12000001_c5_s294_use_e5_exclude_c5_s294 = ({{2{(($signed(pipeline_b1_v4291_g0_read_e5_w30s) < 30'sd0) ? 1'b1 : 1'b0)}}, pipeline_b1_v4291_g0_read_e5_w30s} << 2);
wire direct_out_b12000001_c5_s295_use_e5_exclude_c5_s295 = ($unsigned({{16{1'b0}}, direct_out_b12000001_c5_s184_use_e5_exclude_c5_s184}) == $unsigned(pipeline_b1_v4289_g0_read_e5_w32s));
wire direct_out_b12000001_c5_s296_use_e5_exclude_c5_s296 = (direct_out_b12000001_c5_s204_use_e5_exclude_c5_s204 & direct_out_b12000001_c5_s295_use_e5_exclude_c5_s295);
wire [31:0] pipeline_b1_v4290_g0_read_e5_w32s = pipeline_b1_v4290_g0_q;
wire direct_out_b12000001_c5_s297_use_e5_exclude_c5_s297 = ($unsigned(direct_out_b12000001_c5_s293_use_e5_exclude_c5_s293) != $unsigned(pipeline_b1_v4290_g0_read_e5_w32s));
wire direct_out_b12000001_c5_s298_use_e5_exclude_c5_s298 = (direct_out_b12000001_c5_s297_use_e5_exclude_c5_s297 | direct_out_b12000001_c5_s296_use_e5_exclude_c5_s296);
wire direct_out_b12000001_c5_s299_use_e5_exclude_c5_s299 = (!direct_out_b12000001_c5_s287_use_e5_exclude_c5_s287);
wire direct_out_b12000001_c5_s300_use_e5_exclude_c5_s300 = (!direct_out_b12000001_c5_s298_use_e5_exclude_c5_s298);
wire direct_out_b12000001_c5_s301_use_e5_exclude_c5_s301 = (direct_out_b12000001_c5_s299_use_e5_exclude_c5_s299 & direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194);
wire [31:0] pipeline_b1_v4291_g0_read_e5_w32s = pipeline_b1_v4291_g0_q;
wire [31:0] direct_out_b12000001_c5_s302_use_e5_exclude_c5_s302 = (direct_out_b12000001_c5_s294_use_e5_exclude_c5_s294 - pipeline_b1_v4291_g0_read_e5_w32s);
wire direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 = (direct_out_b12000001_c5_s300_use_e5_exclude_c5_s300 & direct_out_b12000001_c5_s288_use_e5_exclude_c5_s288);
wire direct_out_b12000001_c5_s304_use_e5_exclude_c5_s304 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 | direct_out_b12000001_c5_s301_use_e5_exclude_c5_s301);
wire direct_out_b12000001_c5_s305_use_e5_exclude_c5_s305 = (direct_out_b12000001_c5_s304_use_e5_exclude_c5_s304 ? direct_out_b12000001_c5_s301_use_e5_exclude_c5_s301 : direct_out_b12000001_c5_s297_use_e5_exclude_c5_s297);
wire [31:0] pipeline_b1_v4134_g0_read_e5_w32s = pipeline_b1_v4134_g0_q;
wire [31:0] direct_out_b12000001_c5_s306_use_e5_exclude_c5_s306 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4289_g0_read_e5_w32s : pipeline_b1_v4134_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4135_g0_read_e5_w32s = pipeline_b1_v4135_g0_q;
wire [31:0] direct_out_b12000001_c5_s307_use_e5_exclude_c5_s307 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4291_g0_read_e5_w32s : pipeline_b1_v4135_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4292_g0_read_e5_w32s = pipeline_b1_v4292_g0_q;
wire [31:0] pipeline_b1_v4136_g0_read_e5_w32s = pipeline_b1_v4136_g0_q;
wire [31:0] direct_out_b12000001_c5_s308_use_e5_exclude_c5_s308 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4292_g0_read_e5_w32s : pipeline_b1_v4136_g0_read_e5_w32s);
wire [1:0] direct_out_b12000001_c5_s309_use_e5_exclude_c5_s309 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? 2'd0 : direct_out_b12000001_c5_s234_use_e5_exclude_c5_s234);
wire [31:0] pipeline_b1_v4288_g0_read_e5_w32s = pipeline_b1_v4288_g0_q;
wire [31:0] pipeline_b1_v4139_g0_read_e5_w32s = pipeline_b1_v4139_g0_q;
wire [31:0] direct_out_b12000001_c5_s311_use_e5_exclude_c5_s311 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4288_g0_read_e5_w32s : pipeline_b1_v4139_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4287_g0_read_e5_w32s = pipeline_b1_v4287_g0_q;
wire [31:0] pipeline_b1_v4140_g0_read_e5_w32s = pipeline_b1_v4140_g0_q;
wire [31:0] direct_out_b12000001_c5_s312_use_e5_exclude_c5_s312 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4287_g0_read_e5_w32s : pipeline_b1_v4140_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4286_g0_read_e5_w32s = pipeline_b1_v4286_g0_q;
wire [31:0] pipeline_b1_v4141_g0_read_e5_w32s = pipeline_b1_v4141_g0_q;
wire [31:0] direct_out_b12000001_c5_s313_use_e5_exclude_c5_s313 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4286_g0_read_e5_w32s : pipeline_b1_v4141_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4285_g0_read_e5_w32s = pipeline_b1_v4285_g0_q;
wire [31:0] pipeline_b1_v4142_g0_read_e5_w32s = pipeline_b1_v4142_g0_q;
wire [31:0] direct_out_b12000001_c5_s314_use_e5_exclude_c5_s314 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4285_g0_read_e5_w32s : pipeline_b1_v4142_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4284_g0_read_e5_w32s = pipeline_b1_v4284_g0_q;
wire [31:0] pipeline_b1_v4143_g0_read_e5_w32s = pipeline_b1_v4143_g0_q;
wire [31:0] direct_out_b12000001_c5_s315_use_e5_exclude_c5_s315 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4284_g0_read_e5_w32s : pipeline_b1_v4143_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4283_g0_read_e5_w32s = pipeline_b1_v4283_g0_q;
wire [31:0] pipeline_b1_v4144_g0_read_e5_w32s = pipeline_b1_v4144_g0_q;
wire [31:0] direct_out_b12000001_c5_s316_use_e5_exclude_c5_s316 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4283_g0_read_e5_w32s : pipeline_b1_v4144_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4282_g0_read_e5_w32s = pipeline_b1_v4282_g0_q;
wire [31:0] pipeline_b1_v4145_g0_read_e5_w32s = pipeline_b1_v4145_g0_q;
wire [31:0] direct_out_b12000001_c5_s317_use_e5_exclude_c5_s317 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4282_g0_read_e5_w32s : pipeline_b1_v4145_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4281_g0_read_e5_w32s = pipeline_b1_v4281_g0_q;
wire [31:0] pipeline_b1_v4146_g0_read_e5_w32s = pipeline_b1_v4146_g0_q;
wire [31:0] direct_out_b12000001_c5_s318_use_e5_exclude_c5_s318 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4281_g0_read_e5_w32s : pipeline_b1_v4146_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4280_g0_read_e5_w32s = pipeline_b1_v4280_g0_q;
wire [31:0] pipeline_b1_v4147_g0_read_e5_w32s = pipeline_b1_v4147_g0_q;
wire [31:0] direct_out_b12000001_c5_s319_use_e5_exclude_c5_s319 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4280_g0_read_e5_w32s : pipeline_b1_v4147_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4279_g0_read_e5_w32s = pipeline_b1_v4279_g0_q;
wire [31:0] pipeline_b1_v4148_g0_read_e5_w32s = pipeline_b1_v4148_g0_q;
wire [31:0] direct_out_b12000001_c5_s320_use_e5_exclude_c5_s320 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4279_g0_read_e5_w32s : pipeline_b1_v4148_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4278_g0_read_e5_w32s = pipeline_b1_v4278_g0_q;
wire [31:0] pipeline_b1_v4149_g0_read_e5_w32s = pipeline_b1_v4149_g0_q;
wire [31:0] direct_out_b12000001_c5_s321_use_e5_exclude_c5_s321 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4278_g0_read_e5_w32s : pipeline_b1_v4149_g0_read_e5_w32s);
wire [31:0] pipeline_b1_v4982_g0_read_e5_w32s = pipeline_b1_v4982_g0_q;
wire [31:0] pipeline_b1_v4150_g0_read_e5_w32s = pipeline_b1_v4150_g0_q;
wire [31:0] direct_out_b12000001_c5_s322_use_e5_exclude_c5_s322 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? pipeline_b1_v4982_g0_read_e5_w32s : pipeline_b1_v4150_g0_read_e5_w32s);
wire direct_out_b12000001_c5_s327_use_e6_exclude_c5_s327;
wire direct_out_b12000001_c5_s328_use_e6_exclude_c5_s328;
wire direct_out_b12000001_c5_s329_use_e6_exclude_c5_s329;
wire direct_out_b12000001_c5_s330_use_e6_exclude_c5_s330;
wire direct_out_b12000001_c5_s331_use_e6_exclude_c5_s331;
wire direct_out_b12000001_c5_s332_use_e6_exclude_c5_s332;
wire direct_out_b12000001_c5_s333_use_e6_exclude_c5_s333;
wire direct_out_b12000001_c5_s334_use_e6_exclude_c5_s334;
wire direct_out_b12000001_c5_s335_use_e6_exclude_c5_s335;
wire direct_out_b12000001_c5_s336_use_e6_exclude_c5_s336;
wire direct_out_b12000001_c5_s337_use_e6_exclude_c5_s337;
wire direct_out_b12000001_c5_s338_use_e6_exclude_c5_s338;
wire [31:0] direct_out_b12000001_c5_s339_use_e5_exclude_c5_s339;
wire [31:0] direct_out_b12000001_c5_s340_use_e5_exclude_c5_s340 = (direct_out_b12000001_c5_s339_use_e5_exclude_c5_s339 + pipeline_b1_v4122_g0_read_e5_w32s);
wire direct_out_b12000001_c5_s341_use_e5_exclude_c5_s341 = ($unsigned(direct_out_b12000001_c5_s340_use_e5_exclude_c5_s340) < $unsigned(32'd26208));
wire direct_out_b12000001_c5_s342_use_e5_exclude_c5_s342 = (direct_out_b12000001_c5_s341_use_e5_exclude_c5_s341 & direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191);
wire [29:0] direct_out_b12000001_c5_s343_use_e5_exclude_c5_s343 = direct_out_b12000001_c5_s340_use_e5_exclude_c5_s340[29:0];
wire [24:0] pipeline_b1_v4158_g0_read_e5_w25u = pipeline_b1_v4158_g0_q;
wire [4:0] direct_out_b12000001_c6_s0_use_e6_exclude_c6_s0;
wire [12:0] direct_out_b12000001_c6_s1_use_e6_exclude_c6_s1 = ({{8{1'b0}}, direct_out_b12000001_c6_s0_use_e6_exclude_c6_s0} << 8);
wire [5:0] direct_out_b12000001_c6_s2_use_e6_exclude_c6_s2;
wire [13:0] direct_out_b12000001_c6_s3_use_e6_exclude_c6_s3 = ({{8{1'b0}}, direct_out_b12000001_c6_s2_use_e6_exclude_c6_s2} << 8);
wire [13:0] direct_out_b12000001_c6_s4_use_e6_exclude_c6_s4;
wire [12:0] direct_out_b12000001_c6_s5_use_e6_exclude_c6_s5;
wire [29:0] direct_out_b12000001_c6_s6_use_e6_exclude_c6_s6 = ({{16{1'b0}}, direct_out_b12000001_c6_s4_use_e6_exclude_c6_s4} << 16);
wire [29:0] direct_out_b12000001_c6_s7_use_e6_exclude_c6_s7;
wire [28:0] direct_out_b12000001_c6_s8_use_e6_exclude_c6_s8 = ({{16{1'b0}}, direct_out_b12000001_c6_s5_use_e6_exclude_c6_s5} << 16);
wire [28:0] direct_out_b12000001_c6_s9_use_e6_exclude_c6_s9;
wire [12:0] direct_out_b12000001_c6_s12_use_e6_exclude_c6_s12;
wire [31:0] direct_out_b12000001_c6_s13_use_e6_exclude_c6_s13;
wire direct_out_b12000001_c6_s14_use_e6_exclude_c6_s14;
wire [31:0] direct_out_b12000001_c6_s15_use_e6_exclude_c6_s15 = (direct_out_b12000001_c6_s14_use_e6_exclude_c6_s14 ? direct_out_b12000001_c6_s13_use_e6_exclude_c6_s13 : {{19{1'b0}}, direct_out_b12000001_c6_s12_use_e6_exclude_c6_s12});
wire [31:0] direct_out_b12000001_c6_s16_use_e6_exclude_c6_s16;
wire direct_out_b12000001_c6_s17_use_e6_exclude_c6_s17;
wire [31:0] direct_out_b12000001_c6_s18_use_e6_exclude_c6_s18 = (direct_out_b12000001_c6_s17_use_e6_exclude_c6_s17 ? direct_out_b12000001_c6_s16_use_e6_exclude_c6_s16 : direct_out_b12000001_c6_s15_use_e6_exclude_c6_s15);
wire pipeline_b1_v4119_g0_read_e6_w1u = pipeline_b1_v4119_g0_q;
wire direct_out_b12000001_c6_s29_use_e6_exclude_c6_s29;
wire direct_out_b12000001_c6_s30_use_e6_exclude_c6_s30 = (|direct_out_b12000001_c6_s18_use_e6_exclude_c6_s18);
wire [15:0] pipeline_b1_v4132_g0_read_e6_w16u = pipeline_b1_v4132_g0_q;
wire direct_out_b12000001_c6_s36_use_e6_exclude_c6_s36;
wire [1:0] pipeline_b1_v4131_g0_read_e6_w2u = pipeline_b1_v4131_g0_q;
wire pipeline_b1_v4120_g0_read_e6_w1u = pipeline_b1_v4120_g0_q;
wire direct_out_b12000001_c6_s39_use_e6_exclude_c6_s39;
wire pipeline_b1_v4178_g0_read_e6_w1u = pipeline_b1_v4178_g0_q;
wire direct_out_b12000001_c6_s47_use_e6_exclude_c6_s47;
wire direct_out_b12000001_c6_s55_use_e6_exclude_c6_s55;
wire direct_out_b12000001_c6_s56_use_e6_exclude_c6_s56 = (direct_out_b12000001_c6_s55_use_e6_exclude_c6_s55 ? direct_out_b12000001_c6_s39_use_e6_exclude_c6_s39 : pipeline_b1_v4178_g0_read_e6_w1u);
wire direct_out_b12000001_c6_s58_use_e6_exclude_c6_s58 = (!direct_out_b12000001_c6_s49_use_e6_exclude_c6_s49);
wire direct_out_b12000001_c6_s59_use_e6_exclude_c6_s59 = (!direct_out_b12000001_c6_s53_use_e6_exclude_c6_s53);
wire direct_out_b12000001_c6_s60_use_e6_exclude_c6_s60 = (direct_out_b12000001_c6_s58_use_e6_exclude_c6_s58 ? 1'd0 : direct_out_b12000001_c6_s59_use_e6_exclude_c6_s59);
wire [1:0] direct_out_b12000001_c6_s61_use_e6_exclude_c6_s61;
wire [31:0] direct_out_b12000001_c6_s62_use_e6_exclude_c6_s62 = {{30{1'b0}}, direct_out_b12000001_c6_s61_use_e6_exclude_c6_s61};
wire [1:0] direct_out_b12000001_c6_s64_use_e6_exclude_c6_s64 = ({{1{1'b0}}, direct_out_b12000001_c5_s327_use_e6_exclude_c5_s327} << 1);
wire [2:0] direct_out_b12000001_c6_s65_use_e6_exclude_c6_s65 = ({{2{1'b0}}, direct_out_b12000001_c5_s328_use_e6_exclude_c5_s328} << 2);
wire [3:0] direct_out_b12000001_c6_s66_use_e6_exclude_c6_s66 = ({{3{1'b0}}, direct_out_b12000001_c5_s329_use_e6_exclude_c5_s329} << 3);
wire [4:0] direct_out_b12000001_c6_s67_use_e6_exclude_c6_s67 = ({{4{1'b0}}, direct_out_b12000001_c5_s330_use_e6_exclude_c5_s330} << 4);
wire [5:0] direct_out_b12000001_c6_s68_use_e6_exclude_c6_s68 = ({{5{1'b0}}, direct_out_b12000001_c5_s331_use_e6_exclude_c5_s331} << 5);
wire [6:0] direct_out_b12000001_c6_s69_use_e6_exclude_c6_s69 = ({{6{1'b0}}, direct_out_b12000001_c5_s332_use_e6_exclude_c5_s332} << 6);
wire [7:0] direct_out_b12000001_c6_s71_use_e6_exclude_c6_s71 = ({{7{1'b0}}, direct_out_b12000001_c5_s333_use_e6_exclude_c5_s333} << 7);
wire [1:0] direct_out_b12000001_c6_s72_use_e6_exclude_c6_s72 = (direct_out_b12000001_c6_s64_use_e6_exclude_c6_s64 | {{1{1'b0}}, direct_out_b12000001_c5_s334_use_e6_exclude_c5_s334});
wire [3:0] direct_out_b12000001_c6_s73_use_e6_exclude_c6_s73 = ({{1{1'b0}}, direct_out_b12000001_c6_s65_use_e6_exclude_c6_s65} | direct_out_b12000001_c6_s66_use_e6_exclude_c6_s66);
wire [3:0] direct_out_b12000001_c6_s74_use_e6_exclude_c6_s74 = ({{2{1'b0}}, direct_out_b12000001_c6_s72_use_e6_exclude_c6_s72} | direct_out_b12000001_c6_s73_use_e6_exclude_c6_s73);
wire [5:0] direct_out_b12000001_c6_s75_use_e6_exclude_c6_s75 = ({{1{1'b0}}, direct_out_b12000001_c6_s67_use_e6_exclude_c6_s67} | direct_out_b12000001_c6_s68_use_e6_exclude_c6_s68);
wire [7:0] direct_out_b12000001_c6_s76_use_e6_exclude_c6_s76 = ({{1{1'b0}}, direct_out_b12000001_c6_s69_use_e6_exclude_c6_s69} | direct_out_b12000001_c6_s71_use_e6_exclude_c6_s71);
wire [7:0] direct_out_b12000001_c6_s77_use_e6_exclude_c6_s77 = ({{2{1'b0}}, direct_out_b12000001_c6_s75_use_e6_exclude_c6_s75} | direct_out_b12000001_c6_s76_use_e6_exclude_c6_s76);
wire [7:0] direct_out_b12000001_c6_s78_use_e6_exclude_c6_s78 = ({{4{1'b0}}, direct_out_b12000001_c6_s74_use_e6_exclude_c6_s74} | direct_out_b12000001_c6_s77_use_e6_exclude_c6_s77);
wire [8:0] direct_out_b12000001_c6_s80_use_e6_exclude_c6_s80 = ({{8{1'b0}}, direct_out_b12000001_c5_s335_use_e6_exclude_c5_s335} << 8);
wire [9:0] direct_out_b12000001_c6_s81_use_e6_exclude_c6_s81 = ({{9{1'b0}}, direct_out_b12000001_c5_s336_use_e6_exclude_c5_s336} << 9);
wire [10:0] direct_out_b12000001_c6_s82_use_e6_exclude_c6_s82 = ({{10{1'b0}}, direct_out_b12000001_c5_s337_use_e6_exclude_c5_s337} << 10);
wire [11:0] direct_out_b12000001_c6_s83_use_e6_exclude_c6_s83 = ({{11{1'b0}}, direct_out_b12000001_c5_s338_use_e6_exclude_c5_s338} << 11);
wire [8:0] direct_out_b12000001_c6_s84_use_e6_exclude_c6_s84 = (direct_out_b12000001_c6_s80_use_e6_exclude_c6_s80 | {{1{1'b0}}, direct_out_b12000001_c6_s78_use_e6_exclude_c6_s78});
wire [11:0] direct_out_b12000001_c6_s85_use_e6_exclude_c6_s85 = ({{1{1'b0}}, direct_out_b12000001_c6_s82_use_e6_exclude_c6_s82} | direct_out_b12000001_c6_s83_use_e6_exclude_c6_s83);
wire [11:0] direct_out_b12000001_c6_s86_use_e6_exclude_c6_s86 = ({{2{1'b0}}, direct_out_b12000001_c6_s81_use_e6_exclude_c6_s81} | direct_out_b12000001_c6_s85_use_e6_exclude_c6_s85);
wire [11:0] direct_out_b12000001_c6_s87_use_e6_exclude_c6_s87 = ({{3{1'b0}}, direct_out_b12000001_c6_s84_use_e6_exclude_c6_s84} | direct_out_b12000001_c6_s86_use_e6_exclude_c6_s86);
wire [11:0] direct_out_b12000001_c6_s88_use_e6_exclude_c6_s88;
wire [11:0] direct_out_b12000001_c6_s89_use_e6_exclude_c6_s89;
wire [11:0] direct_out_b12000001_c6_s90_use_e6_exclude_c6_s90;
wire [11:0] direct_out_b12000001_c6_s91_use_e6_exclude_c6_s91 = (direct_out_b12000001_c6_s88_use_e6_exclude_c6_s88 & direct_out_b12000001_c6_s7_use_e6_exclude_c6_s7[11:0]);
wire [11:0] direct_out_b12000001_c6_s92_use_e6_exclude_c6_s92 = (direct_out_b12000001_c6_s88_use_e6_exclude_c6_s88 & direct_out_b12000001_c6_s9_use_e6_exclude_c6_s9[11:0]);
wire [11:0] direct_out_b12000001_c6_s93_use_e6_exclude_c6_s93 = (direct_out_b12000001_c6_s18_use_e6_exclude_c6_s18[11:0] & direct_out_b12000001_c6_s87_use_e6_exclude_c6_s87);
wire direct_out_b12000001_c6_s94_use_e6_exclude_c6_s94 = (|{{20{1'b0}}, direct_out_b12000001_c6_s89_use_e6_exclude_c6_s89});
wire direct_out_b12000001_c6_s95_use_e6_exclude_c6_s95 = (|{{20{1'b0}}, direct_out_b12000001_c6_s90_use_e6_exclude_c6_s90});
wire direct_out_b12000001_c6_s96_use_e6_exclude_c6_s96 = (|{{20{1'b0}}, direct_out_b12000001_c6_s91_use_e6_exclude_c6_s91});
wire direct_out_b12000001_c6_s97_use_e6_exclude_c6_s97 = (|{{20{1'b0}}, direct_out_b12000001_c6_s92_use_e6_exclude_c6_s92});
wire direct_out_b12000001_c6_s102_use_e6_exclude_c6_s102 = (!(|{{20{1'b0}}, direct_out_b12000001_c6_s89_use_e6_exclude_c6_s89}));
wire direct_out_b12000001_c6_s103_use_e6_exclude_c6_s103 = (!(|{{20{1'b0}}, direct_out_b12000001_c6_s90_use_e6_exclude_c6_s90}));
wire direct_out_b12000001_c6_s104_use_e6_exclude_c6_s104 = (!(|{{20{1'b0}}, direct_out_b12000001_c6_s91_use_e6_exclude_c6_s91}));
wire direct_out_b12000001_c6_s105_use_e6_exclude_c6_s105 = (!(|{{20{1'b0}}, direct_out_b12000001_c6_s92_use_e6_exclude_c6_s92}));
wire direct_out_b12000001_c6_s110_use_e6_exclude_c6_s110 = (|{{20{1'b0}}, direct_out_b12000001_c6_s93_use_e6_exclude_c6_s93});
wire direct_out_b12000001_c6_s111_use_e6_exclude_c6_s111 = (direct_out_b12000001_c6_s29_use_e6_exclude_c6_s29 | direct_out_b12000001_c6_s110_use_e6_exclude_c6_s110);
wire direct_out_b12000001_c6_s112_use_e6_exclude_c6_s112 = (!direct_out_b12000001_c6_s111_use_e6_exclude_c6_s111);
wire direct_out_b12000001_c6_s113_use_e6_exclude_c6_s113 = (direct_out_b12000001_c6_s36_use_e6_exclude_c6_s36 & direct_out_b12000001_c6_s112_use_e6_exclude_c6_s112);
wire direct_out_b12000001_c6_s114_use_e6_exclude_c6_s114;
wire direct_out_b12000001_c6_s117_use_e6_exclude_c6_s117 = (direct_out_b12000001_c6_s47_use_e6_exclude_c6_s47 ? direct_out_b12000001_c6_s114_use_e6_exclude_c6_s114 : direct_out_b12000001_c6_s39_use_e6_exclude_c6_s39);
wire pipeline_b1_v4153_g0_read_e6_w1u = pipeline_b1_v4153_g0_q;
wire direct_out_b12000001_c6_s119_use_e6_exclude_c6_s119;
wire pipeline_b1_v4152_g0_read_e6_w1u = pipeline_b1_v4152_g0_q;
wire direct_out_b12000001_c6_s122_use_e6_exclude_c6_s122 = (direct_out_b12000001_c6_s43_use_e6_exclude_c6_s43 ? direct_out_b12000001_c6_s119_use_e6_exclude_c6_s119 : direct_out_b12000001_c6_s29_use_e6_exclude_c6_s29);
wire pipeline_b1_v4154_g0_read_e6_w1u = pipeline_b1_v4154_g0_q;
wire [15:0] direct_out_b12000001_c6_s127_use_e6_exclude_c6_s127;
wire [31:0] direct_out_b12000001_c6_s128_use_e6_exclude_c6_s128 = {{16{1'b0}}, direct_out_b12000001_c6_s127_use_e6_exclude_c6_s127};
wire [15:0] pipeline_b1_v4096_g0_read_e7_w16s = pipeline_b1_v4096_g0_q;
wire [15:0] pipeline_b1_v4098_g0_read_e7_w16s = pipeline_b1_v4098_g0_q;
wire [15:0] pipeline_b1_v4107_g0_read_e7_w16s = pipeline_b1_v4107_g0_q;
wire [15:0] pipeline_b1_v4108_g0_read_e7_w16s = pipeline_b1_v4108_g0_q;
wire [31:0] direct_out_b12000001_c7_s8_use_e7_exclude_c7_s8;
wire [31:0] direct_out_b12000001_c7_s9_use_e7_exclude_c7_s9 = ({{16{(($signed(direct_out_b12000001_c7_s8_use_e7_exclude_c7_s8[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c7_s8_use_e7_exclude_c7_s8[15:0]} << 16);
wire [15:0] direct_out_b12000001_c7_s10_use_e7_exclude_c7_s10 = $unsigned($signed(direct_out_b12000001_c7_s9_use_e7_exclude_c7_s9) >>> 16);
wire [15:0] direct_out_b12000001_c7_s11_use_e7_exclude_c7_s11 = $unsigned($signed(direct_out_b12000001_c7_s8_use_e7_exclude_c7_s8) >>> 16);
wire [31:0] direct_out_b12000001_c7_s12_use_e7_exclude_c7_s12;
wire [31:0] direct_out_b12000001_c7_s13_use_e7_exclude_c7_s13 = ({{16{(($signed(direct_out_b12000001_c7_s12_use_e7_exclude_c7_s12[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c7_s12_use_e7_exclude_c7_s12[15:0]} << 16);
wire [15:0] direct_out_b12000001_c7_s14_use_e7_exclude_c7_s14 = $unsigned($signed(direct_out_b12000001_c7_s13_use_e7_exclude_c7_s13) >>> 16);
wire [15:0] direct_out_b12000001_c7_s15_use_e7_exclude_c7_s15 = $unsigned($signed(direct_out_b12000001_c7_s12_use_e7_exclude_c7_s12) >>> 16);
wire [31:0] direct_out_b12000001_c7_s16_use_e7_exclude_c7_s16;
wire [31:0] direct_out_b12000001_c7_s17_use_e7_exclude_c7_s17;
wire [31:0] direct_out_b12000001_c7_s18_use_e7_exclude_c7_s18;
wire [15:0] direct_out_b12000001_c7_s19_use_e7_exclude_c7_s19 = $unsigned($signed(direct_out_b12000001_c7_s18_use_e7_exclude_c7_s18) >>> 16);
wire [31:0] direct_out_b12000001_c7_s20_use_e7_exclude_c7_s20 = ({{16{(($signed(direct_out_b12000001_c7_s18_use_e7_exclude_c7_s18[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c7_s18_use_e7_exclude_c7_s18[15:0]} << 16);
wire [15:0] direct_out_b12000001_c7_s21_use_e7_exclude_c7_s21 = $unsigned($signed(direct_out_b12000001_c7_s20_use_e7_exclude_c7_s20) >>> 16);
wire [31:0] direct_out_b12000001_c7_s22_use_e7_exclude_c7_s22;
wire [15:0] direct_out_b12000001_c7_s23_use_e7_exclude_c7_s23 = $unsigned($signed(direct_out_b12000001_c7_s22_use_e7_exclude_c7_s22) >>> 16);
wire [31:0] direct_out_b12000001_c7_s24_use_e7_exclude_c7_s24 = ({{16{(($signed(direct_out_b12000001_c7_s22_use_e7_exclude_c7_s22[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c7_s22_use_e7_exclude_c7_s22[15:0]} << 16);
wire [15:0] direct_out_b12000001_c7_s25_use_e7_exclude_c7_s25 = $unsigned($signed(direct_out_b12000001_c7_s24_use_e7_exclude_c7_s24) >>> 16);
wire [15:0] direct_out_b12000001_c7_s26_use_e7_exclude_c7_s26;
wire [15:0] direct_out_b12000001_c7_s27_use_e7_exclude_c7_s27;
wire [15:0] direct_out_b12000001_c7_s28_use_e7_exclude_c7_s28;
wire [15:0] direct_out_b12000001_c7_s29_use_e7_exclude_c7_s29;
wire [31:0] direct_out_b12000001_c7_s30_use_e7_exclude_c7_s30 = ({{16{(($signed(direct_out_b12000001_c7_s16_use_e7_exclude_c7_s16[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c7_s16_use_e7_exclude_c7_s16[15:0]} << 16);
wire [15:0] direct_out_b12000001_c7_s31_use_e7_exclude_c7_s31 = $unsigned($signed(direct_out_b12000001_c7_s30_use_e7_exclude_c7_s30) >>> 16);
wire [15:0] direct_out_b12000001_c7_s32_use_e7_exclude_c7_s32 = $unsigned($signed(direct_out_b12000001_c7_s16_use_e7_exclude_c7_s16) >>> 16);
wire [31:0] direct_out_b12000001_c7_s33_use_e7_exclude_c7_s33 = ({{16{(($signed(direct_out_b12000001_c7_s17_use_e7_exclude_c7_s17[15:0]) < 16'sd0) ? 1'b1 : 1'b0)}}, direct_out_b12000001_c7_s17_use_e7_exclude_c7_s17[15:0]} << 16);
wire [15:0] direct_out_b12000001_c7_s34_use_e7_exclude_c7_s34 = $unsigned($signed(direct_out_b12000001_c7_s33_use_e7_exclude_c7_s33) >>> 16);
wire [15:0] direct_out_b12000001_c7_s35_use_e7_exclude_c7_s35 = $unsigned($signed(direct_out_b12000001_c7_s17_use_e7_exclude_c7_s17) >>> 16);
wire [15:0] pipeline_b1_v4176_g0_read_e7_w16s = pipeline_b1_v4176_g0_q;
wire [15:0] pipeline_b1_v4177_g0_read_e7_w16s = pipeline_b1_v4177_g0_q;
wire [15:0] pipeline_b1_v4175_g0_read_e7_w16s = pipeline_b1_v4175_g0_q;
wire [15:0] pipeline_b1_v4174_g0_read_e7_w16s = pipeline_b1_v4174_g0_q;
wire [3:0] blk12000001_valid_next_use_e2 = ((!(|blk12000001_phase_q)) ? (((blk12000001_valid_q & (4'd15 ^ ({{3{1'b0}}, blk12000001_r0_c10_selected} << 3))) << 1) | {{3{1'b0}}, blk12000001_r0_candidate}) : (blk12000001_valid_q & (4'd15 ^ ({{3{1'b0}}, blk12000001_r0_c10_selected} << 3))));
wire [1:0] blk12000001_phase_next_use_e2 = ((((blk12000001_r0_c10_selected & blk12000001_c10_token_last) | (!blk12000001_r0_live)) & (!(|blk12000001_valid_next_use_e2))) ? 2'd0 : (($unsigned(blk12000001_phase_q) == $unsigned(2'd2)) ? 2'd0 : (blk12000001_phase_q + 2'd1)));
wire pipeline_b1_v4299_g0_read_e4_w1u = pipeline_b1_v4299_g0_q;
wire pipeline_b1_v4619_g0_read_e7_w1u = pipeline_b1_v4619_g0_q;
wire stream_capture_b1_c1_p0_take_r0;
wire stream_capture_b1_c1_p0_present = (blk12000001_r0_c1_selected & stream_capture_b1_c1_p0_take_r0);
wire stream_capture_b1_c1_p0_write = (blk12000001_r0_c1_selected | stream_capture_b1_c1_p0_take_r0);
wire input_capture_p0_next_owner = (blk12000001_r0_c0_selected ? 1'd0 : input_capture_p0_owner_q);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b1_c4_p1_take_r0;
wire stream_capture_b1_c4_p1_present = (blk12000001_r0_c4_selected & stream_capture_b1_c4_p1_take_r0);
wire stream_capture_b1_c4_p1_write = (blk12000001_r0_c4_selected | stream_capture_b1_c4_p1_take_r0);
wire input_capture_p1_next_owner = ((blk12000001_r0_c3_selected & direct_out_b12000001_c3_s7_use_e3_exclude_c3_s7) ? 1'd0 : input_capture_p1_owner_q);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b1_c4_p2_offer_credit = (blk12000001_r0_c3_selected & stream_pin_endpoint2_offer_credit);
wire stream_capture_b1_c5_p2_offer_credit = (blk12000001_r0_c5_selected & stream_pin_endpoint2_offer_credit);
wire stream_capture_b1_c4_p2_credit_return_r0 = (blk12000001_r0_c4_selected & pipeline_b1_v4299_g0_read_e4_w1u);
wire [7:0] stream_payload_b1_c4_p2_r0_f0;
wire stream_capture_b1_c5_p2_credit_return_r0 = (blk12000001_r0_c5_selected & direct_out_b12000001_c5_s224_use_e5_exclude_c5_s224);
wire [7:0] stream_payload_b1_c5_p2_r0_f0 = {{7{1'b0}}, direct_out_b12000001_c5_s305_use_e5_exclude_c5_s305};
wire [7:0] stream_enqueue_p2_field0 = ((blk12000001_r0_c5_selected & direct_out_b12000001_c5_s285_use_e5_exclude_c5_s285) ? stream_payload_b1_c5_p2_r0_f0 : stream_payload_b1_c4_p2_r0_f0);
wire endpoint2_reserved_next = ((stream_reserved_b1_p2 + ((blk12000001_r0_c3_selected & direct_out_b12000001_c3_s9_use_e3_exclude_c3_s9) + (blk12000001_r0_c5_selected & direct_out_b12000001_c5_s224_use_e5_exclude_c5_s224))) - (stream_capture_b1_c4_p2_credit_return_r0 + stream_capture_b1_c5_p2_credit_return_r0));
wire endpoint2_reserved = stream_reserved_b1_p2;
wire endpoint2_enqueue = ((blk12000001_r0_c4_selected & blk12000001_stream_request_i861_r0) | (blk12000001_r0_c5_selected & direct_out_b12000001_c5_s285_use_e5_exclude_c5_s285));
wire endpoint2_release = ((stream_capture_b1_c4_p2_credit_return_r0 & (!blk12000001_stream_request_i861_r0)) + (stream_capture_b1_c5_p2_credit_return_r0 & (!direct_out_b12000001_c5_s285_use_e5_exclude_c5_s285)));
wire stream_capture_b1_c6_p3_offer_credit = (blk12000001_r0_c6_selected & stream_pin_endpoint3_offer_credit);
wire stream_offer_b1_c6_p3 = (blk12000001_r0_c6_selected & direct_out_b12000001_c6_s63_use_e6_exclude_c6_s63);
wire stream_capture_b1_c7_p4_offer_credit = (blk12000001_r0_c5_selected & stream_pin_endpoint4_offer_credit);
wire stream_capture_b1_c7_p4_credit_return_r0 = (blk12000001_r0_c7_selected & pipeline_b1_v4619_g0_read_e7_w1u);
wire stream_offer_b1_c7_p4 = (blk12000001_r0_c7_selected & blk12000001_stream_request_i882_r0);
wire endpoint4_reserved_next = ((stream_reserved_b1_p4 + (blk12000001_r0_c5_selected & direct_out_b12000001_c5_s94_use_e5_exclude_c5_s94)) - stream_capture_b1_c7_p4_credit_return_r0);
wire endpoint4_reserved = stream_reserved_b1_p4;
wire endpoint4_release = (stream_capture_b1_c7_p4_credit_return_r0 & (!blk12000001_stream_request_i882_r0));
wire capture_b1_c1_s0_enable_source_issue = blk12000001_commit[1];
wire capture_b1_c2_s0_enable_source_issue = blk12000001_commit[2];
wire capture_b1_c3_s0_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s1_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s2_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s4_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s6_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s7_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s11_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s12_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s13_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s15_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s56_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s58_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s59_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s61_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s71_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s72_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s85_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s89_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s90_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s91_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c3_s92_enable_source_issue = blk12000001_commit[3];
wire capture_b1_c4_s5_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s6_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s8_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s9_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s72_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s73_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s77_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s78_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s79_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s80_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s84_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s85_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s86_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s87_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s88_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s89_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s90_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s91_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s92_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s93_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s95_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s96_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s99_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s101_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s103_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s104_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s105_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s108_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s111_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s120_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s133_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s134_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c4_s137_enable_source_issue = blk12000001_commit[4];
wire capture_b1_c5_s18_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s19_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s26_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s31_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s35_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s36_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s37_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s39_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s90_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s91_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s101_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s104_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s110_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s117_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s121_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s126_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s129_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s138_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s140_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s144_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s146_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s150_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s153_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s160_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s167_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s168_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s170_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s171_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s175_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s179_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s183_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s186_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s191_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s195_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s219_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s222_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s226_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s233_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s236_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s342_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s344_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s344_enable_source_physical0_valid = capture_b1_c5_s344_enable_source_physical0_valid_q;
wire capture_b1_c5_s345_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s345_enable_source_physical0_valid = capture_b1_c5_s345_enable_source_physical0_valid_q;
wire capture_b1_c5_s346_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s346_enable_source_physical0_valid = capture_b1_c5_s346_enable_source_physical0_valid_q;
wire capture_b1_c5_s347_enable_source_issue = blk12000001_commit[5];
wire capture_b1_c5_s347_enable_source_physical0_valid = capture_b1_c5_s347_enable_source_physical0_valid_q;
wire capture_b1_c6_s98_enable_source_issue = blk12000001_commit[6];
wire capture_b1_c6_s99_enable_source_issue = blk12000001_commit[6];
wire capture_b1_c6_s100_enable_source_issue = blk12000001_commit[6];
wire capture_b1_c6_s101_enable_source_issue = blk12000001_commit[6];
wire capture_b1_c6_s106_enable_source_issue = blk12000001_commit[6];
wire capture_b1_c6_s107_enable_source_issue = blk12000001_commit[6];
wire capture_b1_c6_s108_enable_source_issue = blk12000001_commit[6];
wire capture_b1_c6_s109_enable_source_issue = blk12000001_commit[6];
wire [31:0] blk12000001_write_1_1_4309_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_1_4293_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_1_4294_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_1_4295_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_1_4296_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4982_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress0[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4278_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress1[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4279_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress2[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4280_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress3[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4281_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress4[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4282_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress5[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4283_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress6[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4284_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress7[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4285_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress8[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4286_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress9[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4287_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress10[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4288_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress11[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4289_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress12[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4290_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress13[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4291_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress14[31:0] : 32'd0);
wire [31:0] blk12000001_write_1_4_4292_data = (stream_capture_b1_c4_p1_take_r0 ? stream_pin_endpoint1_ingress15[31:0] : 32'd0);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_0_a_drive = (blk12000001_c1_execute ? direct_out_b12000001_c7_s29_use_e7_exclude_c7_s29 : 16'd0);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_1_a_drive = (blk12000001_c1_execute ? direct_out_b12000001_c7_s28_use_e7_exclude_c7_s28 : 16'd0);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_2_a_drive = (blk12000001_c1_execute ? direct_out_b12000001_c7_s27_use_e7_exclude_c7_s27 : 16'd0);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_3_a_drive = (blk12000001_c1_execute ? direct_out_b12000001_c7_s26_use_e7_exclude_c7_s26 : 16'd0);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_4_a_drive = (blk12000001_c1_execute ? direct_out_b12000001_c7_s25_use_e7_exclude_c7_s25 : 16'd0);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_5_a_drive = (blk12000001_c1_execute ? direct_out_b12000001_c7_s23_use_e7_exclude_c7_s23 : 16'd0);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_6_a_drive = (blk12000001_c1_execute ? direct_out_b12000001_c7_s21_use_e7_exclude_c7_s21 : 16'd0);
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_7_a_drive = (blk12000001_c1_execute ? direct_out_b12000001_c7_s19_use_e7_exclude_c7_s19 : 16'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).

// FU c0.int_addsub__w16__s16__s16__VLUT16[0]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_0_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk12000001_c1_execute),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_0_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_0_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[1]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_1_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_1 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk12000001_c1_execute),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_1_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_1_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[2]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_2_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_2 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk12000001_c1_execute),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_2_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_2_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[3]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_3_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_3 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk12000001_c1_execute),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_3_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_3_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[4]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_4_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_4 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk12000001_c1_execute),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_4_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_4_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[5]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_5_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_5 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk12000001_c1_execute),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_5_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_5_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[6]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_6_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_6 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk12000001_c1_execute),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_6_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_6_y)
);

// FU c0.int_addsub__w16__s16__s16__VLUT16[7]
wire [15:0] fu_c0_int_addsub__w16__s16__s16__VLUT16_7_y;
siderix_kernel__siderix_alu_add_sub #(
    .WIDTH(16),
    .OUTPUT_LATENCY(0),
    .FUNCTIONS(8),
    .POISON_IDLE(1)
) u_fu_c0_int_addsub__w16__s16__s16__VLUT16_7 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk12000001_c1_execute),
    .sel(2'd3),
    .a(fu_c0_int_addsub__w16__s16__s16__VLUT16_7_a_drive),
    .b(16'd0),
    .y(fu_c0_int_addsub__w16__s16__s16__VLUT16_7_y)
);

// FU c0.int_mul__w25__u16__s10__VDSP1[0]
wire [24:0] fu_c0_int_mul__w25__u16__s10__VDSP1_0_y;
siderix_kernel__siderix_int_mul_pipe #(
    .WIDTH(25),
    .A_WIDTH(16),
    .B_WIDTH(10),
    .A_SIGNED(0),
    .B_SIGNED(1),
    .OUT_WIDTH(25),
    .PIPE_DEPTH(2)
) u_fu_c0_int_mul__w25__u16__s10__VDSP1_0 (
    .clk(clk),
    .reset(!rst_n),
    .ce(blk12000001_c2_execute),
    .din0(pipeline_b1_v4293_g0_read_e2_w16s),
    .din1(10'd273),
    .dout(fu_c0_int_mul__w25__u16__s10__VDSP1_0_y)
);

wire [15:0] rescaled_b12000001_c7_s40 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_0_y));
wire [15:0] rescaled_b12000001_c7_s41 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_1_y));
wire [15:0] rescaled_b12000001_c7_s42 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_2_y));
wire [15:0] rescaled_b12000001_c7_s43 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_3_y));
wire [15:0] rescaled_b12000001_c7_s44 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_4_y));
wire [15:0] rescaled_b12000001_c7_s45 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_5_y));
wire [15:0] rescaled_b12000001_c7_s46 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_6_y));
wire [15:0] rescaled_b12000001_c7_s47 = $unsigned($signed(fu_c0_int_addsub__w16__s16__s16__VLUT16_7_y));
// bank_0 (32768 words × 32 bits)
wire bank_0_p0_en;
wire bank_0_p0_we;
wire [14:0] bank_0_p0_addr;
wire signed [31:0] bank_0_p0_wdata = direct_out_b12000001_c4_s64_use_e4_exclude_c4_s64;
wire signed [31:0] bank_0_p0_rdata;
wire [14:0] bank_0_p1_addr = 15'd0;
wire signed [31:0] bank_0_p1_wdata = 32'd0;
wire signed [31:0] bank_0_p1_rdata;
siderix_kernel__siderix_uram_tdp #(.WORD_W(32), .ADDR_W(15), .DEPTH(32768), .READ_LATENCY(1), .PACK(2)) bank_0 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_0_p0_en),
    .p0_we(bank_0_p0_we),
    .p0_addr(bank_0_p0_addr[14:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_0_p0_wdata[31:0]),
    .p0_rdata(bank_0_p0_rdata),
    .p1_en(1'd0),
    .p1_we(1'd0),
    .p1_addr(bank_0_p1_addr[14:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_0_p1_wdata[31:0]),
    .p1_rdata(bank_0_p1_rdata)
);

// bank_4 (32768 words × 32 bits)
wire bank_4_p0_en;
wire bank_4_p0_we;
wire [14:0] bank_4_p0_addr;
wire signed [31:0] bank_4_p0_wdata = direct_out_b12000001_c3_s80_use_e3_exclude_c3_s80;
wire signed [31:0] bank_4_p0_rdata;
wire [14:0] bank_4_p1_addr = 15'd0;
wire signed [31:0] bank_4_p1_wdata = 32'd0;
wire signed [31:0] bank_4_p1_rdata;
siderix_kernel__siderix_uram_tdp #(.WORD_W(32), .ADDR_W(15), .DEPTH(32768), .READ_LATENCY(1), .PACK(2)) bank_4 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_4_p0_en),
    .p0_we(bank_4_p0_we),
    .p0_addr(bank_4_p0_addr[14:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_4_p0_wdata[31:0]),
    .p0_rdata(bank_4_p0_rdata),
    .p1_en(1'd0),
    .p1_we(1'd0),
    .p1_addr(bank_4_p1_addr[14:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_4_p1_wdata[31:0]),
    .p1_rdata(bank_4_p1_rdata)
);

// bank_8 (32768 words × 32 bits)
wire bank_8_p0_en;
wire bank_8_p0_we;
wire [14:0] bank_8_p0_addr;
wire signed [31:0] bank_8_p0_wdata = direct_out_b12000001_c3_s82_use_e3_exclude_c3_s82;
wire signed [31:0] bank_8_p0_rdata;
wire [14:0] bank_8_p1_addr = 15'd0;
wire signed [31:0] bank_8_p1_wdata = 32'd0;
wire signed [31:0] bank_8_p1_rdata;
siderix_kernel__siderix_uram_tdp #(.WORD_W(32), .ADDR_W(15), .DEPTH(32768), .READ_LATENCY(1), .PACK(2)) bank_8 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_8_p0_en),
    .p0_we(bank_8_p0_we),
    .p0_addr(bank_8_p0_addr[14:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_8_p0_wdata[31:0]),
    .p0_rdata(bank_8_p0_rdata),
    .p1_en(1'd0),
    .p1_we(1'd0),
    .p1_addr(bank_8_p1_addr[14:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_8_p1_wdata[31:0]),
    .p1_rdata(bank_8_p1_rdata)
);

// bank_12 (32768 words × 32 bits)
wire bank_12_p0_en;
wire bank_12_p0_we;
wire [14:0] bank_12_p0_addr;
wire signed [31:0] bank_12_p0_wdata = direct_out_b12000001_c3_s84_use_e3_exclude_c3_s84;
wire signed [31:0] bank_12_p0_rdata;
wire [14:0] bank_12_p1_addr = 15'd0;
wire signed [31:0] bank_12_p1_wdata = 32'd0;
wire signed [31:0] bank_12_p1_rdata;
siderix_kernel__siderix_uram_tdp #(.WORD_W(32), .ADDR_W(15), .DEPTH(32768), .READ_LATENCY(1), .PACK(2)) bank_12 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_12_p0_en),
    .p0_we(bank_12_p0_we),
    .p0_addr(bank_12_p0_addr[14:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_12_p0_wdata[31:0]),
    .p0_rdata(bank_12_p0_rdata),
    .p1_en(1'd0),
    .p1_we(1'd0),
    .p1_addr(bank_12_p1_addr[14:0]),
    .p1_be(1'd1),
    .p1_wdata(bank_12_p1_wdata[31:0]),
    .p1_rdata(bank_12_p1_rdata)
);

// bank_18 (32 words × 32 bits)
wire bank_18_p0_en;
wire [4:0] bank_18_p0_addr;
wire signed [31:0] bank_18_p0_wdata;
wire bank_18_p1_en;
wire [4:0] bank_18_p1_addr;
wire signed [31:0] bank_18_p1_rdata;
wire signed [31:0] bank_18_p1_rdata_native;
siderix_kernel__siderix_ram_sdp #(.WORD_W(32), .ADDR_W(5), .DEPTH(32), .RAM_STYLE("distributed"), .READ_LATENCY(0), .WRITE_GRANULE_W(32), .CLEAR_ON_RESET(0), .INIT_ENABLE(0)) bank_18 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .w_en(bank_18_p0_en),
    .w_addr(bank_18_p0_addr[4:0]),
    .w_data(bank_18_p0_wdata[31:0]),
    .w_be(1'd1),
    .r_en(bank_18_p1_en),
    .r_addr(bank_18_p1_addr[4:0]),
    .r_data(bank_18_p1_rdata), .r_data_native(bank_18_p1_rdata_native)
);

// bank_25 (32 words × 1 bits)
wire bank_25_p0_en;
wire bank_25_p0_we;
wire [4:0] bank_25_p0_addr;
wire signed bank_25_p0_wdata;
wire signed bank_25_p0_rdata;
wire bank_25_p1_en;
wire bank_25_p1_we;
wire [4:0] bank_25_p1_addr;
wire signed bank_25_p1_wdata;
wire signed bank_25_p1_rdata;
wire bank_25_p2_en;
wire [4:0] bank_25_p2_addr;
wire signed bank_25_p2_rdata;
siderix_kernel__siderix_regfile #(.WORD_W(1), .ADDR_W(5), .DEPTH(32), .PORTS(3), .READ_LATENCY(0), .WRITE_GRANULE_W(1), .READ_FULL({1'd1, 1'd0, 1'd0}), .READ_CONNECTIONS(0), .READ_OFFSETS({32'd0, 32'd0, 32'd0, 32'd0}), .READ_ROWS(1'b0), .WRITE_FULL({1'd0, 1'd1, 1'd1}), .WRITE_CONNECTIONS(0), .WRITE_OFFSETS({32'd0, 32'd0, 32'd0, 32'd0}), .WRITE_ROWS(1'b0), .FORWARD_PAIRS(1), .FORWARD_WRITERS({32'd1}), .FORWARD_READERS({32'd2}), .FORWARD_SAME_WORD({1'd0}), .FORWARD_NODES(1), .FORWARD_OLDER({32'd1}), .FORWARD_NEWER({32'd0}), .FORWARD_ROOTS({32'd2, 32'd1, 32'd1}), .FORWARD_BALANCED({1'd0}), .INIT_ENABLE(1), .INIT_WORDS(32'd0)) bank_25 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .en({bank_25_p2_en, bank_25_p1_en, bank_25_p0_en}),
    .we({1'd0, bank_25_p1_we, bank_25_p0_we}),
    .addr({bank_25_p2_addr[4:0], bank_25_p1_addr[4:0], bank_25_p0_addr[4:0]}),
    .read_index({5'd0, 5'd0, 5'd0}),
    .be({1'd1, 1'd1, 1'd1}),
    .wdata({1'sd0, bank_25_p1_wdata, bank_25_p0_wdata}),
    .rdata({bank_25_p2_rdata, bank_25_p1_rdata, bank_25_p0_rdata})
);

// bank_26 (16384 words × 1 bits)
wire bank_26_p0_en;
wire bank_26_p0_we;
wire [13:0] bank_26_p0_addr;
wire signed bank_26_p0_wdata;
wire signed bank_26_p0_rdata;
wire signed bank_26_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_26 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_26_p0_en),
    .p0_we(bank_26_p0_we),
    .p0_addr(bank_26_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_26_p0_wdata),
    .p0_rdata(bank_26_p0_rdata),
    .p1_en(bank26_reset_p0_en),
    .p1_we(bank26_reset_p0_en),
    .p1_addr(bank26_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_26_p1_rdata)
);

// bank_30 (16384 words × 1 bits)
wire bank_30_p0_en;
wire bank_30_p0_we;
wire [13:0] bank_30_p0_addr;
wire signed bank_30_p0_wdata;
wire signed bank_30_p0_rdata;
wire signed bank_30_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_30 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_30_p0_en),
    .p0_we(bank_30_p0_we),
    .p0_addr(bank_30_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_30_p0_wdata),
    .p0_rdata(bank_30_p0_rdata),
    .p1_en(bank30_reset_p0_en),
    .p1_we(bank30_reset_p0_en),
    .p1_addr(bank30_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_30_p1_rdata)
);

// bank_34 (16384 words × 1 bits)
wire bank_34_p0_en;
wire bank_34_p0_we;
wire [13:0] bank_34_p0_addr;
wire signed bank_34_p0_wdata;
wire signed bank_34_p0_rdata;
wire signed bank_34_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_34 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_34_p0_en),
    .p0_we(bank_34_p0_we),
    .p0_addr(bank_34_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_34_p0_wdata),
    .p0_rdata(bank_34_p0_rdata),
    .p1_en(bank34_reset_p0_en),
    .p1_we(bank34_reset_p0_en),
    .p1_addr(bank34_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_34_p1_rdata)
);

// bank_38 (16384 words × 1 bits)
wire bank_38_p0_en;
wire bank_38_p0_we;
wire [13:0] bank_38_p0_addr;
wire signed bank_38_p0_wdata;
wire signed bank_38_p0_rdata;
wire signed bank_38_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_38 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_38_p0_en),
    .p0_we(bank_38_p0_we),
    .p0_addr(bank_38_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_38_p0_wdata),
    .p0_rdata(bank_38_p0_rdata),
    .p1_en(bank38_reset_p0_en),
    .p1_we(bank38_reset_p0_en),
    .p1_addr(bank38_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_38_p1_rdata)
);

// bank_42 (16384 words × 1 bits)
wire bank_42_p0_en;
wire bank_42_p0_we;
wire [13:0] bank_42_p0_addr;
wire signed bank_42_p0_wdata;
wire signed bank_42_p0_rdata;
wire signed bank_42_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_42 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_42_p0_en),
    .p0_we(bank_42_p0_we),
    .p0_addr(bank_42_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_42_p0_wdata),
    .p0_rdata(bank_42_p0_rdata),
    .p1_en(bank42_reset_p0_en),
    .p1_we(bank42_reset_p0_en),
    .p1_addr(bank42_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_42_p1_rdata)
);

// bank_46 (16384 words × 1 bits)
wire bank_46_p0_en;
wire bank_46_p0_we;
wire [13:0] bank_46_p0_addr;
wire signed bank_46_p0_wdata;
wire signed bank_46_p0_rdata;
wire signed bank_46_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_46 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_46_p0_en),
    .p0_we(bank_46_p0_we),
    .p0_addr(bank_46_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_46_p0_wdata),
    .p0_rdata(bank_46_p0_rdata),
    .p1_en(bank46_reset_p0_en),
    .p1_we(bank46_reset_p0_en),
    .p1_addr(bank46_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_46_p1_rdata)
);

// bank_50 (16384 words × 1 bits)
wire bank_50_p0_en;
wire bank_50_p0_we;
wire [13:0] bank_50_p0_addr;
wire signed bank_50_p0_wdata;
wire signed bank_50_p0_rdata;
wire signed bank_50_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_50 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_50_p0_en),
    .p0_we(bank_50_p0_we),
    .p0_addr(bank_50_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_50_p0_wdata),
    .p0_rdata(bank_50_p0_rdata),
    .p1_en(bank50_reset_p0_en),
    .p1_we(bank50_reset_p0_en),
    .p1_addr(bank50_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_50_p1_rdata)
);

// bank_54 (16384 words × 1 bits)
wire bank_54_p0_en;
wire bank_54_p0_we;
wire [13:0] bank_54_p0_addr;
wire signed bank_54_p0_wdata;
wire signed bank_54_p0_rdata;
wire signed bank_54_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_54 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_54_p0_en),
    .p0_we(bank_54_p0_we),
    .p0_addr(bank_54_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_54_p0_wdata),
    .p0_rdata(bank_54_p0_rdata),
    .p1_en(bank54_reset_p0_en),
    .p1_we(bank54_reset_p0_en),
    .p1_addr(bank54_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_54_p1_rdata)
);

// bank_58 (16384 words × 1 bits)
wire bank_58_p0_en;
wire bank_58_p0_we;
wire [13:0] bank_58_p0_addr;
wire signed bank_58_p0_wdata;
wire signed bank_58_p0_rdata;
wire signed bank_58_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_58 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_58_p0_en),
    .p0_we(bank_58_p0_we),
    .p0_addr(bank_58_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_58_p0_wdata),
    .p0_rdata(bank_58_p0_rdata),
    .p1_en(bank58_reset_p0_en),
    .p1_we(bank58_reset_p0_en),
    .p1_addr(bank58_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_58_p1_rdata)
);

// bank_62 (16384 words × 1 bits)
wire bank_62_p0_en;
wire bank_62_p0_we;
wire [13:0] bank_62_p0_addr;
wire signed bank_62_p0_wdata;
wire signed bank_62_p0_rdata;
wire signed bank_62_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_62 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_62_p0_en),
    .p0_we(bank_62_p0_we),
    .p0_addr(bank_62_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_62_p0_wdata),
    .p0_rdata(bank_62_p0_rdata),
    .p1_en(bank62_reset_p0_en),
    .p1_we(bank62_reset_p0_en),
    .p1_addr(bank62_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_62_p1_rdata)
);

// bank_66 (16384 words × 1 bits)
wire bank_66_p0_en;
wire bank_66_p0_we;
wire [13:0] bank_66_p0_addr;
wire signed bank_66_p0_wdata;
wire signed bank_66_p0_rdata;
wire signed bank_66_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_66 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_66_p0_en),
    .p0_we(bank_66_p0_we),
    .p0_addr(bank_66_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_66_p0_wdata),
    .p0_rdata(bank_66_p0_rdata),
    .p1_en(bank66_reset_p0_en),
    .p1_we(bank66_reset_p0_en),
    .p1_addr(bank66_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_66_p1_rdata)
);

// bank_70 (16384 words × 1 bits)
wire bank_70_p0_en;
wire bank_70_p0_we;
wire [13:0] bank_70_p0_addr;
wire signed bank_70_p0_wdata;
wire signed bank_70_p0_rdata;
wire signed bank_70_p1_rdata;
siderix_kernel__siderix_bram_tdp #(.WORD_W(1), .ADDR_W(14), .DEPTH(16384), .READ_LATENCY(1), .USE_XPM(1), .WRITE_GRANULE_W(1), .CLEAR_ON_RESET(0), .INIT_ENABLE(0), .WRITE_MODE_A("read_first"), .WRITE_MODE_B("read_first")) bank_70 (
    .clk(clk),
    .reset(!scope_reset_n_q),
    .p0_en(bank_70_p0_en),
    .p0_we(bank_70_p0_we),
    .p0_addr(bank_70_p0_addr[13:0]),
    .p0_be(1'd1),
    .p0_wdata(bank_70_p0_wdata),
    .p0_rdata(bank_70_p0_rdata),
    .p1_en(bank70_reset_p0_en),
    .p1_we(bank70_reset_p0_en),
    .p1_addr(bank70_reset_p1_addr[13:0]),
    .p1_be(1'd1),
    .p1_wdata(1'sd0),
    .p1_rdata(bank_70_p1_rdata)
);

// Registered-read memory load pipeline
wire [7:0] mem_ld_k26_p0_w8u = {{7{1'b0}}, bank_26_p0_rdata};
wire [7:0] mem_ld_k30_p0_w8u = {{7{1'b0}}, bank_30_p0_rdata};
wire [7:0] mem_ld_k34_p0_w8u = {{7{1'b0}}, bank_34_p0_rdata};
wire [7:0] mem_ld_k38_p0_w8u = {{7{1'b0}}, bank_38_p0_rdata};
wire [7:0] mem_ld_k42_p0_w8u = {{7{1'b0}}, bank_42_p0_rdata};
wire [7:0] mem_ld_k46_p0_w8u = {{7{1'b0}}, bank_46_p0_rdata};
wire [7:0] mem_ld_k50_p0_w8u = {{7{1'b0}}, bank_50_p0_rdata};
wire [7:0] mem_ld_k54_p0_w8u = {{7{1'b0}}, bank_54_p0_rdata};
wire [7:0] mem_ld_k58_p0_w8u = {{7{1'b0}}, bank_58_p0_rdata};
wire [7:0] mem_ld_k62_p0_w8u = {{7{1'b0}}, bank_62_p0_rdata};
wire [7:0] mem_ld_k66_p0_w8u = {{7{1'b0}}, bank_66_p0_rdata};
wire [7:0] mem_ld_k70_p0_w8u = {{7{1'b0}}, bank_70_p0_rdata};

wire [7:0] mem_ld_k25_p2_w8u = {{7{1'b0}}, bank_25_p2_rdata};
// Producer-qualified local completion-value registers
reg lreg_b12000001_c1_s0_0;
reg [15:0] lreg_b12000001_c2_s0_0;
reg [1:0] lreg_b12000001_c3_s0_0;
reg lreg_b12000001_c3_s1_1;
reg lreg_b12000001_c3_s2_2;
reg lreg_b12000001_c3_s4_4;
reg lreg_b12000001_c3_s6_6;
reg lreg_b12000001_c3_s7_7;
reg lreg_b12000001_c3_s11_11;
reg lreg_b12000001_c3_s12_12;
reg lreg_b12000001_c3_s13_13;
// Packed logical bits, high-to-low:
//   [3:2]
reg [1:0] lreg_b12000001_c3_s15_15;
reg lreg_b12000001_c3_s56_56;
reg [1:0] lreg_b12000001_c3_s58_58;
reg lreg_b12000001_c3_s59_59;
reg [31:0] lreg_b12000001_c3_s61_61;
reg lreg_b12000001_c3_s71_71;
reg [1:0] lreg_b12000001_c3_s72_72;
reg [29:0] lreg_b12000001_c3_s85_85;
reg [15:0] lreg_b12000001_c3_s89_89;
reg lreg_b12000001_c3_s90_90;
reg lreg_b12000001_c3_s91_91;
reg lreg_b12000001_c3_s92_92;
reg lreg_b12000001_c4_s5_5;
reg lreg_b12000001_c4_s6_6;
reg lreg_b12000001_c4_s8_8;
reg lreg_b12000001_c4_s9_9;
reg lreg_b12000001_c4_s72_72;
// Packed logical bits, high-to-low:
//   [7:0]
reg [7:0] lreg_b12000001_c4_s73_73;
reg [7:0] lreg_b12000001_c4_s77_77;
reg [7:0] lreg_b12000001_c4_s78_78;
// Packed logical bits, high-to-low:
//   [0]
reg lreg_b12000001_c4_s79_79;
reg [30:0] lreg_b12000001_c4_s80_80;
reg [29:0] lreg_b12000001_c4_s84_84;
reg [31:0] lreg_b12000001_c4_s85_85;
reg [15:0] lreg_b12000001_c4_s86_86;
reg lreg_b12000001_c4_s87_87;
reg [31:0] lreg_b12000001_c4_s88_88;
reg lreg_b12000001_c4_s89_89;
reg lreg_b12000001_c4_s90_90;
reg lreg_b12000001_c4_s91_91;
reg lreg_b12000001_c4_s92_92;
reg [31:0] lreg_b12000001_c4_s93_93;
reg lreg_b12000001_c4_s95_95;
reg [31:0] lreg_b12000001_c4_s96_96;
reg lreg_b12000001_c4_s99_99;
reg lreg_b12000001_c4_s101_101;
reg lreg_b12000001_c4_s103_103;
reg lreg_b12000001_c4_s104_104;
reg lreg_b12000001_c4_s105_105;
reg [15:0] lreg_b12000001_c4_s108_108;
reg lreg_b12000001_c4_s111_111;
reg lreg_b12000001_c4_s120_120;
reg [24:0] lreg_b12000001_c4_s133_133;
reg [31:0] lreg_b12000001_c4_s134_134;
reg [31:0] lreg_b12000001_c4_s137_137;
reg lreg_b12000001_c5_s18_18;
reg lreg_b12000001_c5_s19_19;
reg lreg_b12000001_c5_s26_26;
reg lreg_b12000001_c5_s31_31;
// Packed logical bits, high-to-low:
//   [11:0]
reg [11:0] lreg_b12000001_c5_s35_35;
reg lreg_b12000001_c5_s36_36;
reg lreg_b12000001_c5_s37_37;
// Packed logical bits, high-to-low:
//   [11:0]
reg [11:0] lreg_b12000001_c5_s39_39;
reg lreg_b12000001_c5_s90_90;
reg lreg_b12000001_c5_s91_91;
reg lreg_b12000001_c5_s101_101;
reg lreg_b12000001_c5_s104_104;
reg lreg_b12000001_c5_s110_110;
reg lreg_b12000001_c5_s117_117;
reg lreg_b12000001_c5_s121_121;
reg lreg_b12000001_c5_s126_126;
reg lreg_b12000001_c5_s129_129;
reg lreg_b12000001_c5_s138_138;
reg [12:0] lreg_b12000001_c5_s140_140;
reg [12:0] lreg_b12000001_c5_s144_144;
reg lreg_b12000001_c5_s146_146;
reg lreg_b12000001_c5_s150_150;
reg lreg_b12000001_c5_s153_153;
reg [12:0] lreg_b12000001_c5_s160_160;
reg lreg_b12000001_c5_s167_167;
reg lreg_b12000001_c5_s168_168;
reg lreg_b12000001_c5_s170_170;
reg lreg_b12000001_c5_s171_171;
reg lreg_b12000001_c5_s175_175;
reg lreg_b12000001_c5_s179_179;
reg lreg_b12000001_c5_s183_183;
reg lreg_b12000001_c5_s186_186;
reg lreg_b12000001_c5_s191_191;
reg lreg_b12000001_c5_s195_195;
reg lreg_b12000001_c5_s219_219;
reg lreg_b12000001_c5_s222_222;
reg lreg_b12000001_c5_s226_226;
reg [7:0] lreg_b12000001_c5_s233_233;
reg lreg_b12000001_c5_s236_236;
reg lreg_b12000001_c5_s342_342;
reg [31:0] lreg_b12000001_c5_s344_344;
reg [31:0] lreg_b12000001_c5_s345_345;
reg [31:0] lreg_b12000001_c5_s346_346;
reg [31:0] lreg_b12000001_c5_s347_347;
reg lreg_b12000001_c6_s98_98;
reg lreg_b12000001_c6_s99_99;
reg lreg_b12000001_c6_s100_100;
reg lreg_b12000001_c6_s101_101;
reg lreg_b12000001_c6_s106_106;
reg lreg_b12000001_c6_s107_107;
reg lreg_b12000001_c6_s108_108;
reg lreg_b12000001_c6_s109_109;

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
assign stream_pin_endpoint1_field4 = stream_pin_endpoint1_ingress4;
assign stream_pin_endpoint1_field5 = stream_pin_endpoint1_ingress5;
assign stream_pin_endpoint1_field6 = stream_pin_endpoint1_ingress6;
assign stream_pin_endpoint1_field7 = stream_pin_endpoint1_ingress7;
assign stream_pin_endpoint1_field8 = stream_pin_endpoint1_ingress8;
assign stream_pin_endpoint1_field9 = stream_pin_endpoint1_ingress9;
assign stream_pin_endpoint1_field10 = stream_pin_endpoint1_ingress10;
assign stream_pin_endpoint1_field11 = stream_pin_endpoint1_ingress11;
assign stream_pin_endpoint1_field12 = stream_pin_endpoint1_ingress12;
assign stream_pin_endpoint1_field13 = stream_pin_endpoint1_ingress13;
assign stream_pin_endpoint1_field14 = stream_pin_endpoint1_ingress14;
assign stream_pin_endpoint1_field15 = stream_pin_endpoint1_ingress15;
assign stream_pin_endpoint2_consume = 1'd0;
assign stream_pin_endpoint2_ready = 1'd0;
assign stream_pin_endpoint2_reserved = endpoint2_reserved;
assign stream_pin_endpoint2_quota = 1'd0;
assign stream_pin_endpoint2_enqueue = endpoint2_enqueue;
assign stream_pin_endpoint2_release = endpoint2_release;
assign stream_pin_endpoint2_publication = 1'd1;
assign stream_pin_endpoint2_reserved_next = endpoint2_reserved_next;
assign stream_pin_endpoint2_quota_next = 1'd0;
assign stream_pin_endpoint2_field0 = stream_enqueue_p2_field0;
assign stream_pin_endpoint3_consume = 1'd0;
assign stream_pin_endpoint3_ready = 1'd0;
assign stream_pin_endpoint3_reserved = 1'd0;
assign stream_pin_endpoint3_quota = 1'd0;
assign stream_pin_endpoint3_enqueue = stream_offer_b1_c6_p3;
assign stream_pin_endpoint3_release = 1'd0;
assign stream_pin_endpoint3_publication = 1'd1;
assign stream_pin_endpoint3_reserved_next = 1'd0;
assign stream_pin_endpoint3_quota_next = 1'd0;
assign stream_pin_endpoint3_field0 = direct_out_b12000001_c6_s62_use_e6_exclude_c6_s62;
assign stream_pin_endpoint3_field1 = direct_out_b12000001_c6_s128_use_e6_exclude_c6_s128;
assign stream_pin_endpoint4_consume = 1'd0;
assign stream_pin_endpoint4_ready = 1'd0;
assign stream_pin_endpoint4_reserved = endpoint4_reserved;
assign stream_pin_endpoint4_quota = 1'd0;
assign stream_pin_endpoint4_enqueue = stream_offer_b1_c7_p4;
assign stream_pin_endpoint4_release = endpoint4_release;
assign stream_pin_endpoint4_publication = 1'd1;
assign stream_pin_endpoint4_reserved_next = endpoint4_reserved_next;
assign stream_pin_endpoint4_quota_next = 1'd0;
assign stream_pin_endpoint4_field0 = rescaled_b12000001_c7_s40;
assign stream_pin_endpoint4_field1 = rescaled_b12000001_c7_s41;
assign stream_pin_endpoint4_field2 = rescaled_b12000001_c7_s42;
assign stream_pin_endpoint4_field3 = rescaled_b12000001_c7_s43;
assign stream_pin_endpoint4_field4 = rescaled_b12000001_c7_s44;
assign stream_pin_endpoint4_field5 = rescaled_b12000001_c7_s45;
assign stream_pin_endpoint4_field6 = rescaled_b12000001_c7_s46;
assign stream_pin_endpoint4_field7 = rescaled_b12000001_c7_s47;
assign blk12000001_stream_request_i861_r0 = lreg_b12000001_c3_s11_11;
assign direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194 = (lreg_b12000001_c3_s7_7 & lreg_b12000001_c4_s105_105);
assign direct_out_b12000001_c5_s224_use_e5_exclude_c5_s224 = (direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194 ? stream_capture_b1_c5_p2_offer_credit : 1'd0);
assign direct_out_b12000001_c6_s43_use_e6_exclude_c6_s43 = (lreg_b12000001_c5_s195_195 | lreg_b12000001_c5_s183_183);
assign direct_out_b12000001_c6_s26_use_e6_exclude_c6_s26 = (lreg_b12000001_c5_s171_171 & lreg_b12000001_c5_s175_175);
assign direct_out_b12000001_c6_s20_use_e6_exclude_c6_s20 = (lreg_b12000001_c4_s95_95 & lreg_b12000001_c5_s101_101);
assign direct_out_b12000001_c6_s19_use_e6_exclude_c6_s19 = (lreg_b12000001_c4_s91_91 & lreg_b12000001_c5_s104_104);
wire direct_out_b12000001_c6_s22_use_e6_exclude_c6_s22 = (lreg_b12000001_c5_s110_110 & direct_out_b12000001_c6_s21_use_e6_exclude_c6_s21);
wire direct_out_b12000001_c6_s23_use_e6_exclude_c6_s23 = (lreg_b12000001_c5_s101_101 & direct_out_b12000001_c6_s22_use_e6_exclude_c6_s22);
wire direct_out_b12000001_c6_s24_use_e6_exclude_c6_s24 = (lreg_b12000001_c5_s167_167 & direct_out_b12000001_c6_s23_use_e6_exclude_c6_s23);
assign direct_out_b12000001_c6_s25_use_e6_exclude_c6_s25 = (lreg_b12000001_c5_s171_171 & direct_out_b12000001_c6_s24_use_e6_exclude_c6_s24);
wire direct_out_b12000001_c6_s35_use_e6_exclude_c6_s35 = (lreg_b12000001_c5_s146_146 ? 1'd1 : pipeline_b1_v4130_g0_read_e6_w1u);
wire direct_out_b12000001_c6_s41_use_e6_exclude_c6_s41 = (lreg_b12000001_c5_s150_150 ? 1'd1 : pipeline_b1_v4130_g0_read_e6_w1u);
assign direct_out_b12000001_c6_s45_use_e6_exclude_c6_s45 = (lreg_b12000001_c5_s170_170 ? direct_out_b12000001_c6_s35_use_e6_exclude_c6_s35 : direct_out_b12000001_c6_s41_use_e6_exclude_c6_s41);
assign direct_out_b12000001_c6_s53_use_e6_exclude_c6_s53 = (direct_out_b12000001_c6_s49_use_e6_exclude_c6_s49 ? stream_capture_b1_c6_p3_offer_credit : 1'd0);
assign blk12000001_stream_request_i882_r0 = lreg_b12000001_c5_s191_191;
assign blk12000001_r0_candidate = ((blk12000001_r0_live & blk12000001_r0_pending_q) & (!(|blk12000001_phase_q)));
assign direct_out_b12000001_c3_s9_use_e3_exclude_c3_s9 = (direct_out_b12000001_c3_s5_use_e3_exclude_c3_s5 ? stream_capture_b1_c4_p2_offer_credit : 1'd0);
assign direct_out_b12000001_c4_s0_use_e4_exclude_c4_s0 = lreg_b12000001_c1_s0_0;
assign direct_out_b12000001_c4_s1_use_e4_exclude_c4_s1 = (!lreg_b12000001_c1_s0_0);
assign direct_out_b12000001_c4_s5_use_e4_exclude_c4_s5 = (lreg_b12000001_c3_s1_1 | direct_out_b12000001_c4_s4_use_e4_exclude_c4_s4);
wire direct_out_b12000001_c4_s7_use_e4_exclude_c4_s7 = ($unsigned({{30{1'b0}}, lreg_b12000001_c3_s0_0}) == $unsigned(32'd3));
assign direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8 = (lreg_b12000001_c3_s2_2 & direct_out_b12000001_c4_s7_use_e4_exclude_c4_s7);
assign direct_out_b12000001_c4_s10_use_e4_exclude_c4_s10 = ({lreg_b12000001_c3_s15_15[0], {2{1'b0}}} & 3'd4);
assign direct_out_b12000001_c4_s11_use_e4_exclude_c4_s11 = ({lreg_b12000001_c3_s15_15[1], {3{1'b0}}} & 4'd8);
assign direct_out_b12000001_c4_s22_use_e4_exclude_c4_s22 = (lreg_b12000001_c3_s56_56 ? pipeline_b1_v4150_g0_read_e4_w32s : 32'd0);
assign direct_out_b12000001_c4_s23_use_e4_exclude_c4_s23 = (lreg_b12000001_c3_s59_59 ? pipeline_b1_v4142_g0_read_e4_w32s : 32'd0);
assign direct_out_b12000001_c4_s62_use_e4_exclude_c4_s62 = (lreg_b12000001_c3_s71_71 ? pipeline_b1_v4146_g0_read_e4_w32s : 32'd0);
wire direct_out_b12000001_c4_s63_use_e4_exclude_c4_s63 = (lreg_b12000001_c3_s2_2 & direct_out_b12000001_c4_s61_use_e4_exclude_c4_s61);
assign direct_out_b12000001_c4_s66_use_e4_exclude_c4_s66 = (lreg_b12000001_c3_s90_90 ? 16'd273 : lreg_b12000001_c3_s89_89);
assign direct_out_b12000001_c4_s67_use_e4_exclude_c4_s67 = (lreg_b12000001_c3_s7_7 ? stream_capture_b1_c4_p1_present : 1'd0);
assign direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72 = (lreg_b12000001_c3_s91_91 & direct_out_b12000001_c4_s0_use_e4_exclude_c4_s0);
wire direct_out_b12000001_c4_s82_use_e4_exclude_c4_s82 = (lreg_b12000001_c3_s92_92 | direct_out_b12000001_c4_s1_use_e4_exclude_c4_s1);
assign direct_out_b12000001_c4_s86_use_e4_exclude_c4_s86 = (direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72 ? lreg_b12000001_c2_s0_0 : pipeline_b1_v4123_g0_read_e4_w16u);
assign direct_out_b12000001_c4_s87_use_e4_exclude_c4_s87 = (direct_out_b12000001_c4_s82_use_e4_exclude_c4_s82 & lreg_b12000001_c3_s12_12);
assign direct_out_b12000001_c4_s106_use_e4_exclude_c4_s106 = (direct_out_b12000001_c4_s1_use_e4_exclude_c4_s1 ? pipeline_b1_v4126_g0_read_e4_w16u : lreg_b12000001_c2_s0_0);
assign direct_out_b12000001_c4_s107_use_e4_exclude_c4_s107 = (direct_out_b12000001_c4_s81_use_e4_exclude_c4_s81 ? lreg_b12000001_c2_s0_0 : pipeline_b1_v4126_g0_read_e4_w16u);
wire direct_out_b12000001_c4_s120_use_e4_exclude_c4_s120 = (direct_out_b12000001_c4_s114_use_e4_exclude_c4_s114 | lreg_b12000001_c3_s6_6);
assign direct_out_b12000001_c4_s133_use_e4_exclude_c4_s133 = (direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72 ? fu_c0_int_mul__w25__u16__s10__VDSP1_0_y : pipeline_b1_v4124_g0_read_e4_w25u);
assign direct_out_b12000001_c4_s135_use_e4_exclude_c4_s135 = (direct_out_b12000001_c4_s1_use_e4_exclude_c4_s1 ? pipeline_b1_v4128_g0_read_e4_w32s : {{7{1'b0}}, fu_c0_int_mul__w25__u16__s10__VDSP1_0_y});
assign direct_out_b12000001_c4_s136_use_e4_exclude_c4_s136 = (direct_out_b12000001_c4_s81_use_e4_exclude_c4_s81 ? {{7{1'b0}}, fu_c0_int_mul__w25__u16__s10__VDSP1_0_y} : pipeline_b1_v4128_g0_read_e4_w32s);
assign direct_out_b12000001_c5_s45_use_e5_exclude_c5_s45 = (lreg_b12000001_c4_s72_72 ? direct_out_b12000001_c5_s44_use_e5_exclude_c5_s44 : pipeline_b1_v4115_g0_read_e5_w9u);
assign direct_out_b12000001_c5_s48_use_e5_exclude_c5_s48 = (lreg_b12000001_c4_s72_72 ? direct_out_b12000001_c5_s47_use_e5_exclude_c5_s47 : pipeline_b1_v4111_g0_read_e5_w9u);
assign direct_out_b12000001_c5_s51_use_e5_exclude_c5_s51 = (lreg_b12000001_c4_s72_72 ? direct_out_b12000001_c5_s50_use_e5_exclude_c5_s50 : pipeline_b1_v4103_g0_read_e5_w9u);
assign direct_out_b12000001_c5_s55_use_e5_exclude_c5_s55 = (lreg_b12000001_c4_s72_72 ? direct_out_b12000001_c5_s54_use_e5_exclude_c5_s54 : pipeline_b1_v4113_g0_read_e5_w1u);
assign direct_out_b12000001_c5_s62_use_e5_exclude_c5_s62 = (lreg_b12000001_c4_s72_72 ? direct_out_b12000001_c5_s61_use_e5_exclude_c5_s61 : pipeline_b1_v4109_g0_read_e5_w1u);
assign direct_out_b12000001_c5_s70_use_e5_exclude_c5_s70 = (lreg_b12000001_c4_s72_72 ? direct_out_b12000001_c5_s69_use_e5_exclude_c5_s69 : pipeline_b1_v4105_g0_read_e5_w1u);
assign direct_out_b12000001_c5_s74_use_e5_exclude_c5_s74 = lreg_b12000001_c4_s73_73;
assign direct_out_b12000001_c5_s80_use_e5_exclude_c5_s80 = (lreg_b12000001_c4_s72_72 ? pipeline_b1_v4294_g1_read_e5_w9s : pipeline_b1_v4114_g0_read_e5_w9u);
assign direct_out_b12000001_c5_s81_use_e5_exclude_c5_s81 = (lreg_b12000001_c4_s72_72 ? {{1{1'b0}}, direct_out_b12000001_c5_s77_use_e5_exclude_c5_s77} : pipeline_b1_v4097_g0_read_e5_w2u);
assign direct_out_b12000001_c5_s82_use_e5_exclude_c5_s82 = (lreg_b12000001_c4_s72_72 ? pipeline_b1_v4295_g1_read_e5_w9s : pipeline_b1_v4110_g0_read_e5_w9u);
assign direct_out_b12000001_c5_s83_use_e5_exclude_c5_s83 = (lreg_b12000001_c4_s87_87 ? 2'd2 : direct_out_b12000001_c5_s81_use_e5_exclude_c5_s81);
assign direct_out_b12000001_c5_s87_use_e5_exclude_c5_s87 = (lreg_b12000001_c4_s72_72 ? pipeline_b1_v4296_g1_read_e5_w9s : pipeline_b1_v4104_g0_read_e5_w9u);
assign direct_out_b12000001_c5_s89_use_e5_exclude_c5_s89 = (!lreg_b12000001_c4_s87_87);
assign direct_out_b12000001_c5_s90_use_e5_exclude_c5_s90 = (lreg_b12000001_c4_s72_72 ? 1'd0 : pipeline_b1_v4118_g0_read_e5_w1u);
assign direct_out_b12000001_c5_s93_use_e5_exclude_c5_s93 = (direct_out_b12000001_c5_s92_use_e5_exclude_c5_s92 & lreg_b12000001_c4_s91_91);
assign direct_out_b12000001_c5_s94_use_e5_exclude_c5_s94 = (direct_out_b12000001_c5_s93_use_e5_exclude_c5_s93 ? stream_capture_b1_c7_p4_offer_credit : 1'd0);
assign direct_out_b12000001_c5_s99_use_e5_exclude_c5_s99 = (direct_out_b12000001_c5_s96_use_e5_exclude_c5_s96 & lreg_b12000001_c4_s92_92);
assign direct_out_b12000001_c5_s100_use_e5_exclude_c5_s100 = (direct_out_b12000001_c5_s92_use_e5_exclude_c5_s92 & lreg_b12000001_c4_s95_95);
assign direct_out_b12000001_c5_s103_use_e5_exclude_c5_s103 = (lreg_b12000001_c4_s90_90 & lreg_b12000001_c4_s89_89);
assign direct_out_b12000001_c5_s105_use_e5_exclude_c5_s105 = (lreg_b12000001_c4_s93_93 ^ {{23{1'b0}}, direct_out_b12000001_c5_s80_use_e5_exclude_c5_s80});
assign direct_out_b12000001_c5_s110_use_e5_exclude_c5_s110 = ($unsigned({{24{1'b0}}, lreg_b12000001_c4_s78_78}) != $unsigned(32'd1));
assign direct_out_b12000001_c5_s111_use_e5_exclude_c5_s111 = (!($unsigned(lreg_b12000001_c4_s93_93) < $unsigned({{23{1'b0}}, direct_out_b12000001_c5_s80_use_e5_exclude_c5_s80})));
wire direct_out_b12000001_c5_s113_use_e5_exclude_c5_s113 = (!lreg_b12000001_c4_s101_101);
wire direct_out_b12000001_c5_s114_use_e5_exclude_c5_s114 = (!lreg_b12000001_c4_s103_103);
assign direct_out_b12000001_c5_s115_use_e5_exclude_c5_s115 = (lreg_b12000001_c4_s93_93 ^ {{23{1'b0}}, direct_out_b12000001_c5_s82_use_e5_exclude_c5_s82});
assign direct_out_b12000001_c5_s122_use_e5_exclude_c5_s122 = (!($unsigned(direct_out_b12000001_c5_s85_use_e5_exclude_c5_s85) < $unsigned(lreg_b12000001_c4_s93_93)));
assign direct_out_b12000001_c5_s127_use_e5_exclude_c5_s127 = ($unsigned(direct_out_b12000001_c5_s86_use_e5_exclude_c5_s86) < $unsigned(lreg_b12000001_c4_s93_93));
assign direct_out_b12000001_c5_s128_use_e5_exclude_c5_s128 = (lreg_b12000001_c4_s5_5 & direct_out_b12000001_c5_s113_use_e5_exclude_c5_s113);
assign direct_out_b12000001_c5_s131_use_e5_exclude_c5_s131 = (lreg_b12000001_c4_s91_91 & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117);
assign direct_out_b12000001_c5_s133_use_e5_exclude_c5_s133 = (direct_out_b12000001_c5_s114_use_e5_exclude_c5_s114 & lreg_b12000001_c4_s104_104);
wire direct_out_b12000001_c5_s135_use_e5_exclude_c5_s135 = ($unsigned(32'd272) < $unsigned(lreg_b12000001_c4_s88_88));
assign direct_out_b12000001_c5_s136_use_e5_exclude_c5_s136 = (lreg_b12000001_c4_s93_93 ^ {{23{1'b0}}, direct_out_b12000001_c5_s87_use_e5_exclude_c5_s87});
assign direct_out_b12000001_c5_s139_use_e5_exclude_c5_s139 = (lreg_b12000001_c4_s72_72 ? direct_out_b12000001_c5_s124_use_e5_exclude_c5_s124 : pipeline_b1_v4112_g0_read_e5_w13u);
assign direct_out_b12000001_c5_s142_use_e5_exclude_c5_s142 = (!($unsigned(lreg_b12000001_c4_s93_93) < $unsigned({{23{1'b0}}, direct_out_b12000001_c5_s82_use_e5_exclude_c5_s82})));
assign direct_out_b12000001_c5_s144_use_e5_exclude_c5_s144 = (lreg_b12000001_c4_s72_72 ? direct_out_b12000001_c5_s123_use_e5_exclude_c5_s123 : pipeline_b1_v4116_g0_read_e5_w13u);
assign direct_out_b12000001_c5_s148_use_e5_exclude_c5_s148 = (direct_out_b12000001_c5_s135_use_e5_exclude_c5_s135 & lreg_b12000001_c4_s104_104);
assign direct_out_b12000001_c5_s150_use_e5_exclude_c5_s150 = (lreg_b12000001_c4_s9_9 & direct_out_b12000001_c5_s134_use_e5_exclude_c5_s134);
assign direct_out_b12000001_c5_s152_use_e5_exclude_c5_s152 = ($unsigned(direct_out_b12000001_c5_s88_use_e5_exclude_c5_s88) < $unsigned(lreg_b12000001_c4_s93_93));
assign direct_out_b12000001_c5_s154_use_e5_exclude_c5_s154 = (direct_out_b12000001_c5_s147_use_e5_exclude_c5_s147[0] & lreg_b12000001_c4_s6_6);
assign direct_out_b12000001_c5_s156_use_e5_exclude_c5_s156 = (direct_out_b12000001_c5_s151_use_e5_exclude_c5_s151[0] & lreg_b12000001_c4_s6_6);
assign direct_out_b12000001_c5_s159_use_e5_exclude_c5_s159 = (lreg_b12000001_c4_s72_72 ? direct_out_b12000001_c5_s145_use_e5_exclude_c5_s145 : pipeline_b1_v4102_g0_read_e5_w13u);
assign direct_out_b12000001_c5_s161_use_e5_exclude_c5_s161 = (!($unsigned(lreg_b12000001_c4_s93_93) < $unsigned({{23{1'b0}}, direct_out_b12000001_c5_s87_use_e5_exclude_c5_s87})));
assign direct_out_b12000001_c5_s164_use_e5_exclude_c5_s164 = (lreg_b12000001_c4_s91_91 | lreg_b12000001_c4_s95_95);
assign direct_out_b12000001_c5_s167_use_e5_exclude_c5_s167 = ($unsigned(32'd272) < $unsigned(lreg_b12000001_c4_s96_96));
assign direct_out_b12000001_c5_s184_use_e5_exclude_c5_s184 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4157_g0_read_e5_w16u : lreg_b12000001_c4_s86_86);
assign direct_out_b12000001_c5_s185_use_e5_exclude_c5_s185 = ($unsigned(lreg_b12000001_c4_s96_96) < $unsigned(32'd273));
wire [31:0] direct_out_b12000001_c5_s200_use_e5_exclude_c5_s200 = (direct_out_b12000001_c5_s185_use_e5_exclude_c5_s185 ? lreg_b12000001_c4_s96_96 : pipeline_b1_v4180_g0_read_e5_w32s);
assign direct_out_b12000001_c5_s206_use_e5_exclude_c5_s206 = (direct_out_b12000001_c5_s203_use_e5_exclude_c5_s203 ? direct_out_b12000001_c5_s200_use_e5_exclude_c5_s200 : lreg_b12000001_c4_s93_93);
assign direct_out_b12000001_c5_s208_use_e5_exclude_c5_s208 = ($unsigned(lreg_b12000001_c4_s85_85) != $unsigned(32'd818));
assign direct_out_b12000001_c5_s209_use_e5_exclude_c5_s209 = ($unsigned(lreg_b12000001_c4_s85_85) == $unsigned(32'd818));
assign direct_out_b12000001_c5_s212_use_e5_exclude_c5_s212 = (direct_out_b12000001_c5_s103_use_e5_exclude_c5_s103 ? {{6{1'b0}}, direct_out_b12000001_c5_s207_use_e5_exclude_c5_s207} : lreg_b12000001_c4_s77_77);
assign direct_out_b12000001_c5_s220_use_e5_exclude_c5_s220 = (direct_out_b12000001_c5_s186_use_e5_exclude_c5_s186 ? lreg_b12000001_c4_s96_96 : lreg_b12000001_c4_s93_93);
wire [31:0] direct_out_b12000001_c5_s229_use_e5_exclude_c5_s229 = (lreg_b12000001_c4_s88_88 + {{31{1'b0}}, lreg_b12000001_c4_s99_99});
assign direct_out_b12000001_c5_s234_use_e5_exclude_c5_s234 = (lreg_b12000001_c4_s111_111 ? 2'd2 : lreg_b12000001_c3_s58_58);
assign direct_out_b12000001_c5_s239_use_e5_exclude_c5_s239 = ({{31{1'b0}}, direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191} + lreg_b12000001_c4_s85_85);
wire [31:0] direct_out_b12000001_c5_s240_use_e5_exclude_c5_s240 = (direct_out_b12000001_c5_s133_use_e5_exclude_c5_s133 ? direct_out_b12000001_c5_s229_use_e5_exclude_c5_s229 : lreg_b12000001_c4_s88_88);
wire direct_out_b12000001_c5_s241_use_e5_exclude_c5_s241 = (lreg_b12000001_c4_s8_8 & direct_out_b12000001_c5_s230_use_e5_exclude_c5_s230);
wire direct_out_b12000001_c5_s242_use_e5_exclude_c5_s242 = (direct_out_b12000001_c5_s241_use_e5_exclude_c5_s241 ? lreg_b12000001_c4_s101_101 : direct_out_b12000001_c5_s133_use_e5_exclude_c5_s133);
wire [30:0] direct_out_b12000001_c5_s250_use_e5_exclude_c5_s250 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4172_g0_read_e5_w31u : lreg_b12000001_c4_s80_80);
wire [29:0] direct_out_b12000001_c5_s251_use_e5_exclude_c5_s251 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4171_g0_read_e5_w30u : lreg_b12000001_c4_s84_84);
wire [15:0] direct_out_b12000001_c5_s269_use_e5_exclude_c5_s269 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? lreg_b12000001_c4_s86_86 : pipeline_b1_v4157_g0_read_e5_w16u);
wire [29:0] direct_out_b12000001_c5_s282_use_e5_exclude_c5_s282 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? lreg_b12000001_c4_s84_84 : pipeline_b1_v4171_g0_read_e5_w30u);
wire [30:0] direct_out_b12000001_c5_s283_use_e5_exclude_c5_s283 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? lreg_b12000001_c4_s80_80 : pipeline_b1_v4172_g0_read_e5_w31u);
assign direct_out_b12000001_c5_s287_use_e5_exclude_c5_s287 = (direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194 ? mem_ld_k25_p2_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s292_use_e5_exclude_c5_s292 = (direct_out_b12000001_c5_s290_use_e5_exclude_c5_s290 ? bank_18_p1_rdata : 32'd0);
wire [31:0] direct_out_b12000001_c5_s310_use_e5_exclude_c5_s310 = (direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303 ? direct_out_b12000001_c5_s302_use_e5_exclude_c5_s302 : lreg_b12000001_c3_s61_61);
wire [1:0] direct_out_b12000001_c5_s324_use_e5_exclude_c5_s324 = (direct_out_b12000001_c5_s235_use_e5_exclude_c5_s235 ? {{1{1'b0}}, direct_out_b12000001_c5_s305_use_e5_exclude_c5_s305} : lreg_b12000001_c3_s72_72);
wire direct_out_b12000001_c5_s325_use_e5_exclude_c5_s325 = (lreg_b12000001_c4_s120_120 ? lreg_b12000001_c3_s4_4 : direct_out_b12000001_c5_s303_use_e5_exclude_c5_s303);
wire [31:0] direct_out_b12000001_c5_s326_use_e5_exclude_c5_s326 = ({{2{lreg_b12000001_c4_s134_134[29]}}, lreg_b12000001_c4_s134_134[29:0]} << 2);
assign direct_out_b12000001_c5_s327_use_e6_exclude_c5_s327 = (lreg_b12000001_c5_s117_117 ? mem_ld_k26_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s328_use_e6_exclude_c5_s328 = (lreg_b12000001_c5_s117_117 ? mem_ld_k30_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s329_use_e6_exclude_c5_s329 = (lreg_b12000001_c5_s117_117 ? mem_ld_k34_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s330_use_e6_exclude_c5_s330 = (lreg_b12000001_c5_s117_117 ? mem_ld_k38_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s331_use_e6_exclude_c5_s331 = (lreg_b12000001_c5_s117_117 ? mem_ld_k42_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s332_use_e6_exclude_c5_s332 = (lreg_b12000001_c5_s117_117 ? mem_ld_k46_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s333_use_e6_exclude_c5_s333 = (lreg_b12000001_c5_s117_117 ? mem_ld_k50_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s334_use_e6_exclude_c5_s334 = (lreg_b12000001_c5_s117_117 ? mem_ld_k54_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s335_use_e6_exclude_c5_s335 = (lreg_b12000001_c5_s117_117 ? mem_ld_k58_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s336_use_e6_exclude_c5_s336 = (lreg_b12000001_c5_s117_117 ? mem_ld_k62_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s337_use_e6_exclude_c5_s337 = (lreg_b12000001_c5_s117_117 ? mem_ld_k66_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s338_use_e6_exclude_c5_s338 = (lreg_b12000001_c5_s117_117 ? mem_ld_k70_p0_w8u[0] : 1'd0);
assign direct_out_b12000001_c5_s339_use_e5_exclude_c5_s339 = (direct_out_b12000001_c5_s326_use_e5_exclude_c5_s326 - lreg_b12000001_c4_s134_134);
wire [31:0] direct_out_b12000001_c5_s344_use_e6_exclude_c5_s344 = (lreg_b12000001_c5_s342_342 ? bank_0_p0_rdata : 32'd0);
wire [31:0] direct_out_b12000001_c5_s345_use_e6_exclude_c5_s345 = (lreg_b12000001_c5_s342_342 ? bank_4_p0_rdata : 32'd0);
wire [31:0] direct_out_b12000001_c5_s346_use_e6_exclude_c5_s346 = (lreg_b12000001_c5_s342_342 ? bank_8_p0_rdata : 32'd0);
wire [31:0] direct_out_b12000001_c5_s347_use_e6_exclude_c5_s347 = (lreg_b12000001_c5_s342_342 ? bank_12_p0_rdata : 32'd0);
wire [31:0] direct_out_b12000001_c5_s348_use_e5_exclude_c5_s348 = (lreg_b12000001_c4_s137_137 + {{31{1'b0}}, lreg_b12000001_c4_s99_99});
wire [31:0] direct_out_b12000001_c5_s349_use_e5_exclude_c5_s349 = (direct_out_b12000001_c5_s133_use_e5_exclude_c5_s133 ? direct_out_b12000001_c5_s348_use_e5_exclude_c5_s348 : lreg_b12000001_c4_s137_137);
wire [24:0] direct_out_b12000001_c5_s350_use_e5_exclude_c5_s350 = (direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183 ? pipeline_b1_v4158_g0_read_e5_w25u : lreg_b12000001_c4_s133_133);
wire [24:0] direct_out_b12000001_c5_s351_use_e5_exclude_c5_s351 = (direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195 ? lreg_b12000001_c4_s133_133 : pipeline_b1_v4158_g0_read_e5_w25u);
assign direct_out_b12000001_c6_s0_use_e6_exclude_c6_s0 = (lreg_b12000001_c5_s18_18 ? 5'd1 : 5'd16);
assign direct_out_b12000001_c6_s2_use_e6_exclude_c6_s2 = (lreg_b12000001_c5_s19_19 ? 6'd2 : 6'd32);
assign direct_out_b12000001_c6_s4_use_e6_exclude_c6_s4 = (lreg_b12000001_c5_s26_26 ? direct_out_b12000001_c6_s3_use_e6_exclude_c6_s3 : {{8{1'b0}}, direct_out_b12000001_c6_s2_use_e6_exclude_c6_s2});
assign direct_out_b12000001_c6_s5_use_e6_exclude_c6_s5 = (lreg_b12000001_c5_s31_31 ? direct_out_b12000001_c6_s1_use_e6_exclude_c6_s1 : {{8{1'b0}}, direct_out_b12000001_c6_s0_use_e6_exclude_c6_s0});
assign direct_out_b12000001_c6_s7_use_e6_exclude_c6_s7 = (lreg_b12000001_c5_s36_36 ? {{16{1'b0}}, direct_out_b12000001_c6_s4_use_e6_exclude_c6_s4} : direct_out_b12000001_c6_s6_use_e6_exclude_c6_s6);
assign direct_out_b12000001_c6_s9_use_e6_exclude_c6_s9 = (lreg_b12000001_c5_s37_37 ? {{16{1'b0}}, direct_out_b12000001_c6_s5_use_e6_exclude_c6_s5} : direct_out_b12000001_c6_s8_use_e6_exclude_c6_s8);
wire direct_out_b12000001_c6_s10_use_e6_exclude_c6_s10 = (lreg_b12000001_c5_s129_129 & lreg_b12000001_c5_s121_121);
wire direct_out_b12000001_c6_s11_use_e6_exclude_c6_s11 = (direct_out_b12000001_c6_s10_use_e6_exclude_c6_s10 & lreg_b12000001_c5_s126_126);
assign direct_out_b12000001_c6_s12_use_e6_exclude_c6_s12 = (direct_out_b12000001_c6_s11_use_e6_exclude_c6_s11 ? lreg_b12000001_c5_s144_144 : 13'd0);
assign direct_out_b12000001_c6_s13_use_e6_exclude_c6_s13 = ({{19{1'b0}}, direct_out_b12000001_c6_s12_use_e6_exclude_c6_s12} | {{19{1'b0}}, lreg_b12000001_c5_s140_140});
assign direct_out_b12000001_c6_s14_use_e6_exclude_c6_s14 = (lreg_b12000001_c5_s153_153 & lreg_b12000001_c5_s129_129);
assign direct_out_b12000001_c6_s16_use_e6_exclude_c6_s16 = (direct_out_b12000001_c6_s15_use_e6_exclude_c6_s15 | {{19{1'b0}}, lreg_b12000001_c5_s160_160});
assign direct_out_b12000001_c6_s17_use_e6_exclude_c6_s17 = (lreg_b12000001_c5_s168_168 & lreg_b12000001_c5_s129_129);
assign direct_out_b12000001_c6_s29_use_e6_exclude_c6_s29 = (lreg_b12000001_c4_s79_79 & pipeline_b1_v4119_g0_read_e6_w1u);
wire [15:0] direct_out_b12000001_c6_s31_use_e6_exclude_c6_s31 = (lreg_b12000001_c5_s146_146 ? lreg_b12000001_c4_s108_108 : pipeline_b1_v4132_g0_read_e6_w16u);
wire [15:0] direct_out_b12000001_c6_s33_use_e6_exclude_c6_s33 = (lreg_b12000001_c5_s150_150 ? lreg_b12000001_c4_s108_108 : pipeline_b1_v4132_g0_read_e6_w16u);
assign direct_out_b12000001_c6_s36_use_e6_exclude_c6_s36 = (lreg_b12000001_c5_s91_91 | direct_out_b12000001_c6_s30_use_e6_exclude_c6_s30);
wire [1:0] direct_out_b12000001_c6_s37_use_e6_exclude_c6_s37 = (lreg_b12000001_c5_s150_150 ? 2'd1 : pipeline_b1_v4131_g0_read_e6_w2u);
wire [1:0] direct_out_b12000001_c6_s38_use_e6_exclude_c6_s38 = (lreg_b12000001_c5_s146_146 ? 2'd1 : pipeline_b1_v4131_g0_read_e6_w2u);
assign direct_out_b12000001_c6_s39_use_e6_exclude_c6_s39 = (lreg_b12000001_c4_s72_72 ? 1'd0 : pipeline_b1_v4120_g0_read_e6_w1u);
wire direct_out_b12000001_c6_s40_use_e6_exclude_c6_s40 = (lreg_b12000001_c5_s222_222 ? pipeline_b1_v4178_g0_read_e6_w1u : direct_out_b12000001_c6_s39_use_e6_exclude_c6_s39);
wire [15:0] direct_out_b12000001_c6_s42_use_e6_exclude_c6_s42 = (lreg_b12000001_c5_s170_170 ? direct_out_b12000001_c6_s31_use_e6_exclude_c6_s31 : direct_out_b12000001_c6_s33_use_e6_exclude_c6_s33);
wire [1:0] direct_out_b12000001_c6_s46_use_e6_exclude_c6_s46 = (lreg_b12000001_c5_s170_170 ? direct_out_b12000001_c6_s38_use_e6_exclude_c6_s38 : direct_out_b12000001_c6_s37_use_e6_exclude_c6_s37);
assign direct_out_b12000001_c6_s47_use_e6_exclude_c6_s47 = (lreg_b12000001_c5_s186_186 | lreg_b12000001_c5_s191_191);
wire direct_out_b12000001_c6_s48_use_e6_exclude_c6_s48 = (!lreg_b12000001_c5_s222_222);
wire direct_out_b12000001_c6_s50_use_e6_exclude_c6_s50 = (lreg_b12000001_c5_s186_186 ? direct_out_b12000001_c6_s36_use_e6_exclude_c6_s36 : lreg_b12000001_c5_s90_90);
wire [1:0] direct_out_b12000001_c6_s51_use_e6_exclude_c6_s51 = (lreg_b12000001_c5_s179_179 ? 2'd2 : direct_out_b12000001_c6_s46_use_e6_exclude_c6_s46);
assign direct_out_b12000001_c6_s55_use_e6_exclude_c6_s55 = (lreg_b12000001_c5_s191_191 & direct_out_b12000001_c6_s48_use_e6_exclude_c6_s48);
wire [7:0] direct_out_b12000001_c6_s57_use_e6_exclude_c6_s57 = (direct_out_b12000001_c6_s43_use_e6_exclude_c6_s43 ? lreg_b12000001_c5_s233_233 : lreg_b12000001_c4_s77_77);
assign direct_out_b12000001_c6_s61_use_e6_exclude_c6_s61 = (lreg_b12000001_c5_s183_183 ? 2'd3 : direct_out_b12000001_c6_s51_use_e6_exclude_c6_s51);
assign direct_out_b12000001_c6_s88_use_e6_exclude_c6_s88 = (lreg_b12000001_c5_s138_138 ? direct_out_b12000001_c6_s87_use_e6_exclude_c6_s87 : 12'd0);
assign direct_out_b12000001_c6_s89_use_e6_exclude_c6_s89 = (direct_out_b12000001_c6_s88_use_e6_exclude_c6_s88 & lreg_b12000001_c5_s39_39);
assign direct_out_b12000001_c6_s90_use_e6_exclude_c6_s90 = (direct_out_b12000001_c6_s88_use_e6_exclude_c6_s88 & lreg_b12000001_c5_s35_35);
wire direct_out_b12000001_c6_s98_use_e6_exclude_c6_s98 = (lreg_b12000001_c5_s191_191 & direct_out_b12000001_c6_s94_use_e6_exclude_c6_s94);
wire direct_out_b12000001_c6_s99_use_e6_exclude_c6_s99 = (lreg_b12000001_c5_s191_191 & direct_out_b12000001_c6_s95_use_e6_exclude_c6_s95);
wire direct_out_b12000001_c6_s100_use_e6_exclude_c6_s100 = (lreg_b12000001_c5_s191_191 & direct_out_b12000001_c6_s96_use_e6_exclude_c6_s96);
wire direct_out_b12000001_c6_s101_use_e6_exclude_c6_s101 = (lreg_b12000001_c5_s191_191 & direct_out_b12000001_c6_s97_use_e6_exclude_c6_s97);
wire direct_out_b12000001_c6_s106_use_e6_exclude_c6_s106 = (lreg_b12000001_c5_s191_191 & direct_out_b12000001_c6_s102_use_e6_exclude_c6_s102);
wire direct_out_b12000001_c6_s107_use_e6_exclude_c6_s107 = (lreg_b12000001_c5_s191_191 & direct_out_b12000001_c6_s103_use_e6_exclude_c6_s103);
wire direct_out_b12000001_c6_s108_use_e6_exclude_c6_s108 = (lreg_b12000001_c5_s191_191 & direct_out_b12000001_c6_s104_use_e6_exclude_c6_s104);
wire direct_out_b12000001_c6_s109_use_e6_exclude_c6_s109 = (lreg_b12000001_c5_s191_191 & direct_out_b12000001_c6_s105_use_e6_exclude_c6_s105);
assign direct_out_b12000001_c6_s114_use_e6_exclude_c6_s114 = (lreg_b12000001_c5_s191_191 ? direct_out_b12000001_c6_s40_use_e6_exclude_c6_s40 : direct_out_b12000001_c6_s111_use_e6_exclude_c6_s111);
wire direct_out_b12000001_c6_s115_use_e6_exclude_c6_s115 = (lreg_b12000001_c5_s191_191 ? lreg_b12000001_c5_s226_226 : direct_out_b12000001_c6_s113_use_e6_exclude_c6_s113);
wire [15:0] direct_out_b12000001_c6_s116_use_e6_exclude_c6_s116 = (lreg_b12000001_c5_s179_179 ? {{15{1'b0}}, direct_out_b12000001_c6_s113_use_e6_exclude_c6_s113} : direct_out_b12000001_c6_s42_use_e6_exclude_c6_s42);
assign direct_out_b12000001_c6_s119_use_e6_exclude_c6_s119 = (lreg_b12000001_c5_s183_183 ? pipeline_b1_v4153_g0_read_e6_w1u : direct_out_b12000001_c6_s117_use_e6_exclude_c6_s117);
wire direct_out_b12000001_c6_s120_use_e6_exclude_c6_s120 = (lreg_b12000001_c5_s236_236 ? direct_out_b12000001_c6_s115_use_e6_exclude_c6_s115 : direct_out_b12000001_c6_s50_use_e6_exclude_c6_s50);
wire direct_out_b12000001_c6_s121_use_e6_exclude_c6_s121 = (lreg_b12000001_c5_s183_183 ? pipeline_b1_v4152_g0_read_e6_w1u : direct_out_b12000001_c6_s120_use_e6_exclude_c6_s120);
wire direct_out_b12000001_c6_s123_use_e6_exclude_c6_s123 = (lreg_b12000001_c5_s183_183 ? pipeline_b1_v4154_g0_read_e6_w1u : direct_out_b12000001_c6_s117_use_e6_exclude_c6_s117);
wire direct_out_b12000001_c6_s124_use_e6_exclude_c6_s124 = (lreg_b12000001_c5_s195_195 ? direct_out_b12000001_c6_s120_use_e6_exclude_c6_s120 : pipeline_b1_v4152_g0_read_e6_w1u);
wire direct_out_b12000001_c6_s125_use_e6_exclude_c6_s125 = (lreg_b12000001_c5_s195_195 ? direct_out_b12000001_c6_s117_use_e6_exclude_c6_s117 : pipeline_b1_v4153_g0_read_e6_w1u);
wire direct_out_b12000001_c6_s126_use_e6_exclude_c6_s126 = (lreg_b12000001_c5_s195_195 ? direct_out_b12000001_c6_s117_use_e6_exclude_c6_s117 : pipeline_b1_v4154_g0_read_e6_w1u);
assign direct_out_b12000001_c6_s127_use_e6_exclude_c6_s127 = (lreg_b12000001_c5_s183_183 ? lreg_b12000001_c4_s86_86 : direct_out_b12000001_c6_s116_use_e6_exclude_c6_s116);
wire [15:0] direct_out_b12000001_c7_s0_use_e7_exclude_c7_s0 = (lreg_b12000001_c4_s72_72 ? 16'd0 : pipeline_b1_v4096_g0_read_e7_w16s);
wire [15:0] direct_out_b12000001_c7_s1_use_e7_exclude_c7_s1 = (lreg_b12000001_c4_s72_72 ? 16'd0 : pipeline_b1_v4098_g0_read_e7_w16s);
wire [15:0] direct_out_b12000001_c7_s2_use_e7_exclude_c7_s2 = (lreg_b12000001_c4_s72_72 ? 16'd0 : pipeline_b1_v4107_g0_read_e7_w16s);
wire [15:0] direct_out_b12000001_c7_s3_use_e7_exclude_c7_s3 = (lreg_b12000001_c4_s72_72 ? 16'd0 : pipeline_b1_v4108_g0_read_e7_w16s);
wire [31:0] direct_out_b12000001_c7_s4_use_e7_exclude_c7_s4 = (lreg_b12000001_c6_s98_98 ? lreg_b12000001_c5_s344_344 : 32'd0);
wire [31:0] direct_out_b12000001_c7_s5_use_e7_exclude_c7_s5 = (lreg_b12000001_c6_s99_99 ? lreg_b12000001_c5_s345_345 : 32'd0);
wire [31:0] direct_out_b12000001_c7_s6_use_e7_exclude_c7_s6 = (lreg_b12000001_c6_s100_100 ? lreg_b12000001_c5_s346_346 : 32'd0);
wire [31:0] direct_out_b12000001_c7_s7_use_e7_exclude_c7_s7 = (lreg_b12000001_c6_s101_101 ? lreg_b12000001_c5_s347_347 : 32'd0);
assign direct_out_b12000001_c7_s8_use_e7_exclude_c7_s8 = (lreg_b12000001_c6_s107_107 ? 32'd0 : direct_out_b12000001_c7_s5_use_e7_exclude_c7_s5);
assign direct_out_b12000001_c7_s12_use_e7_exclude_c7_s12 = (lreg_b12000001_c6_s106_106 ? 32'd0 : direct_out_b12000001_c7_s4_use_e7_exclude_c7_s4);
assign direct_out_b12000001_c7_s16_use_e7_exclude_c7_s16 = (lreg_b12000001_c6_s108_108 ? 32'd0 : direct_out_b12000001_c7_s6_use_e7_exclude_c7_s6);
assign direct_out_b12000001_c7_s17_use_e7_exclude_c7_s17 = (lreg_b12000001_c6_s109_109 ? 32'd0 : direct_out_b12000001_c7_s7_use_e7_exclude_c7_s7);
assign direct_out_b12000001_c7_s18_use_e7_exclude_c7_s18 = (lreg_b12000001_c5_s219_219 ? direct_out_b12000001_c7_s8_use_e7_exclude_c7_s8 : direct_out_b12000001_c7_s17_use_e7_exclude_c7_s17);
assign direct_out_b12000001_c7_s22_use_e7_exclude_c7_s22 = (lreg_b12000001_c5_s219_219 ? direct_out_b12000001_c7_s12_use_e7_exclude_c7_s12 : direct_out_b12000001_c7_s16_use_e7_exclude_c7_s16);
assign direct_out_b12000001_c7_s26_use_e7_exclude_c7_s26 = (lreg_b12000001_c5_s219_219 ? direct_out_b12000001_c7_s1_use_e7_exclude_c7_s1 : direct_out_b12000001_c7_s11_use_e7_exclude_c7_s11);
assign direct_out_b12000001_c7_s27_use_e7_exclude_c7_s27 = (lreg_b12000001_c5_s219_219 ? direct_out_b12000001_c7_s0_use_e7_exclude_c7_s0 : direct_out_b12000001_c7_s10_use_e7_exclude_c7_s10);
assign direct_out_b12000001_c7_s28_use_e7_exclude_c7_s28 = (lreg_b12000001_c5_s219_219 ? direct_out_b12000001_c7_s2_use_e7_exclude_c7_s2 : direct_out_b12000001_c7_s15_use_e7_exclude_c7_s15);
assign direct_out_b12000001_c7_s29_use_e7_exclude_c7_s29 = (lreg_b12000001_c5_s219_219 ? direct_out_b12000001_c7_s3_use_e7_exclude_c7_s3 : direct_out_b12000001_c7_s14_use_e7_exclude_c7_s14);
wire [15:0] direct_out_b12000001_c7_s36_use_e7_exclude_c7_s36 = (lreg_b12000001_c5_s191_191 ? direct_out_b12000001_c7_s35_use_e7_exclude_c7_s35 : direct_out_b12000001_c7_s1_use_e7_exclude_c7_s1);
wire [15:0] direct_out_b12000001_c7_s37_use_e7_exclude_c7_s37 = (lreg_b12000001_c5_s191_191 ? direct_out_b12000001_c7_s34_use_e7_exclude_c7_s34 : direct_out_b12000001_c7_s0_use_e7_exclude_c7_s0);
wire [15:0] direct_out_b12000001_c7_s38_use_e7_exclude_c7_s38 = (lreg_b12000001_c5_s191_191 ? direct_out_b12000001_c7_s32_use_e7_exclude_c7_s32 : direct_out_b12000001_c7_s2_use_e7_exclude_c7_s2);
wire [15:0] direct_out_b12000001_c7_s39_use_e7_exclude_c7_s39 = (lreg_b12000001_c5_s191_191 ? direct_out_b12000001_c7_s31_use_e7_exclude_c7_s31 : direct_out_b12000001_c7_s3_use_e7_exclude_c7_s3);
wire [15:0] direct_out_b12000001_c7_s48_use_e7_exclude_c7_s48 = (lreg_b12000001_c5_s183_183 ? pipeline_b1_v4176_g0_read_e7_w16s : direct_out_b12000001_c7_s37_use_e7_exclude_c7_s37);
wire [15:0] direct_out_b12000001_c7_s49_use_e7_exclude_c7_s49 = (lreg_b12000001_c5_s183_183 ? pipeline_b1_v4177_g0_read_e7_w16s : direct_out_b12000001_c7_s36_use_e7_exclude_c7_s36);
wire [15:0] direct_out_b12000001_c7_s50_use_e7_exclude_c7_s50 = (lreg_b12000001_c5_s183_183 ? pipeline_b1_v4175_g0_read_e7_w16s : direct_out_b12000001_c7_s38_use_e7_exclude_c7_s38);
wire [15:0] direct_out_b12000001_c7_s51_use_e7_exclude_c7_s51 = (lreg_b12000001_c5_s183_183 ? pipeline_b1_v4174_g0_read_e7_w16s : direct_out_b12000001_c7_s39_use_e7_exclude_c7_s39);
wire [15:0] direct_out_b12000001_c7_s52_use_e7_exclude_c7_s52 = (lreg_b12000001_c5_s195_195 ? direct_out_b12000001_c7_s39_use_e7_exclude_c7_s39 : pipeline_b1_v4174_g0_read_e7_w16s);
wire [15:0] direct_out_b12000001_c7_s53_use_e7_exclude_c7_s53 = (lreg_b12000001_c5_s195_195 ? direct_out_b12000001_c7_s38_use_e7_exclude_c7_s38 : pipeline_b1_v4175_g0_read_e7_w16s);
wire [15:0] direct_out_b12000001_c7_s54_use_e7_exclude_c7_s54 = (lreg_b12000001_c5_s195_195 ? direct_out_b12000001_c7_s37_use_e7_exclude_c7_s37 : pipeline_b1_v4176_g0_read_e7_w16s);
wire [15:0] direct_out_b12000001_c7_s55_use_e7_exclude_c7_s55 = (lreg_b12000001_c5_s195_195 ? direct_out_b12000001_c7_s36_use_e7_exclude_c7_s36 : pipeline_b1_v4177_g0_read_e7_w16s);
assign stream_capture_b1_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
assign stream_capture_b1_c4_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
assign stream_payload_b1_c4_p2_r0_f0 = {{7{1'b0}}, lreg_b12000001_c3_s13_13};
always @(posedge clk) begin
    if (!rst_n) scope_reset_n_q <= 1'd0;
    else scope_reset_n_q <= rst_n;
    if (!scope_reset_n_q) bank18_reset_ready_q <= 1'd0;
    else bank18_reset_ready_q <= (bank18_reset_ready_q | ($unsigned(bank18_reset_cycle_q) == $unsigned(6'd31)));
    if (!scope_reset_n_q) bank18_reset_cycle_q <= 6'd0;
    else bank18_reset_cycle_q <= (bank18_reset_ready_q ? bank18_reset_cycle_q : (bank18_reset_cycle_q + 6'd1));
    if (!scope_reset_n_q) bank26_reset_ready_q <= 1'd0;
    else bank26_reset_ready_q <= (bank26_reset_ready_q | ($unsigned(bank26_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank26_reset_cycle_q <= 14'd0;
    else bank26_reset_cycle_q <= (bank26_reset_ready_q ? bank26_reset_cycle_q : (bank26_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank30_reset_ready_q <= 1'd0;
    else bank30_reset_ready_q <= (bank30_reset_ready_q | ($unsigned(bank30_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank30_reset_cycle_q <= 14'd0;
    else bank30_reset_cycle_q <= (bank30_reset_ready_q ? bank30_reset_cycle_q : (bank30_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank34_reset_ready_q <= 1'd0;
    else bank34_reset_ready_q <= (bank34_reset_ready_q | ($unsigned(bank34_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank34_reset_cycle_q <= 14'd0;
    else bank34_reset_cycle_q <= (bank34_reset_ready_q ? bank34_reset_cycle_q : (bank34_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank38_reset_ready_q <= 1'd0;
    else bank38_reset_ready_q <= (bank38_reset_ready_q | ($unsigned(bank38_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank38_reset_cycle_q <= 14'd0;
    else bank38_reset_cycle_q <= (bank38_reset_ready_q ? bank38_reset_cycle_q : (bank38_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank42_reset_ready_q <= 1'd0;
    else bank42_reset_ready_q <= (bank42_reset_ready_q | ($unsigned(bank42_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank42_reset_cycle_q <= 14'd0;
    else bank42_reset_cycle_q <= (bank42_reset_ready_q ? bank42_reset_cycle_q : (bank42_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank46_reset_ready_q <= 1'd0;
    else bank46_reset_ready_q <= (bank46_reset_ready_q | ($unsigned(bank46_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank46_reset_cycle_q <= 14'd0;
    else bank46_reset_cycle_q <= (bank46_reset_ready_q ? bank46_reset_cycle_q : (bank46_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank50_reset_ready_q <= 1'd0;
    else bank50_reset_ready_q <= (bank50_reset_ready_q | ($unsigned(bank50_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank50_reset_cycle_q <= 14'd0;
    else bank50_reset_cycle_q <= (bank50_reset_ready_q ? bank50_reset_cycle_q : (bank50_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank54_reset_ready_q <= 1'd0;
    else bank54_reset_ready_q <= (bank54_reset_ready_q | ($unsigned(bank54_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank54_reset_cycle_q <= 14'd0;
    else bank54_reset_cycle_q <= (bank54_reset_ready_q ? bank54_reset_cycle_q : (bank54_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank58_reset_ready_q <= 1'd0;
    else bank58_reset_ready_q <= (bank58_reset_ready_q | ($unsigned(bank58_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank58_reset_cycle_q <= 14'd0;
    else bank58_reset_cycle_q <= (bank58_reset_ready_q ? bank58_reset_cycle_q : (bank58_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank62_reset_ready_q <= 1'd0;
    else bank62_reset_ready_q <= (bank62_reset_ready_q | ($unsigned(bank62_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank62_reset_cycle_q <= 14'd0;
    else bank62_reset_cycle_q <= (bank62_reset_ready_q ? bank62_reset_cycle_q : (bank62_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank66_reset_ready_q <= 1'd0;
    else bank66_reset_ready_q <= (bank66_reset_ready_q | ($unsigned(bank66_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank66_reset_cycle_q <= 14'd0;
    else bank66_reset_cycle_q <= (bank66_reset_ready_q ? bank66_reset_cycle_q : (bank66_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) bank70_reset_ready_q <= 1'd0;
    else bank70_reset_ready_q <= (bank70_reset_ready_q | ($unsigned(bank70_reset_cycle_q) == $unsigned(14'd8191)));
    if (!scope_reset_n_q) bank70_reset_cycle_q <= 14'd0;
    else bank70_reset_cycle_q <= (bank70_reset_ready_q ? bank70_reset_cycle_q : (bank70_reset_cycle_q + 14'd1));
    if (!scope_reset_n_q) blk12000001_admission_first_q <= 1'd1;
    else blk12000001_admission_first_q <= (blk12000001_r0_candidate ? 1'd0 : blk12000001_admission_first_q);
    if (!scope_reset_n_q) blk12000001_token_first_s0 <= 1'd0;
    else blk12000001_token_first_s0 <= ((!(|blk12000001_phase_q)) ? blk12000001_admission_first : blk12000001_token_first_s0);
    if (!scope_reset_n_q) blk12000001_token_first_s1 <= 1'd0;
    else blk12000001_token_first_s1 <= ((!(|blk12000001_phase_q)) ? blk12000001_token_first_s0 : blk12000001_token_first_s1);
    if (!scope_reset_n_q) blk12000001_token_first_s2 <= 1'd0;
    else blk12000001_token_first_s2 <= ((!(|blk12000001_phase_q)) ? blk12000001_token_first_s1 : blk12000001_token_first_s2);
    if (!scope_reset_n_q) blk12000001_token_first_s3 <= 1'd0;
    else blk12000001_token_first_s3 <= ((!(|blk12000001_phase_q)) ? blk12000001_token_first_s2 : blk12000001_token_first_s3);
    if (!scope_reset_n_q) blk12000001_token_last_token_s0 <= 1'd0;
    else blk12000001_token_last_token_s0 <= ((!(|blk12000001_phase_q)) ? 1'd0 : blk12000001_token_last_token_s0);
    if (!scope_reset_n_q) blk12000001_token_last_token_s1 <= 1'd0;
    else blk12000001_token_last_token_s1 <= ((!(|blk12000001_phase_q)) ? blk12000001_token_last_token_s0 : blk12000001_token_last_token_s1);
    if (!scope_reset_n_q) blk12000001_token_last_token_s2 <= 1'd0;
    else blk12000001_token_last_token_s2 <= ((!(|blk12000001_phase_q)) ? blk12000001_token_last_token_s1 : blk12000001_token_last_token_s2);
    if (!scope_reset_n_q) blk12000001_token_last_token_s3 <= 1'd0;
    else blk12000001_token_last_token_s3 <= ((!(|blk12000001_phase_q)) ? blk12000001_token_last_token_s2 : blk12000001_token_last_token_s3);
    if (!scope_reset_n_q) blk12000001_r0_pending_q <= 1'd1;
    else blk12000001_r0_pending_q <= (1'd0 ? 1'd1 : blk12000001_r0_pending_q);
    if (!scope_reset_n_q) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!scope_reset_n_q) blk12000001_r0_token_q <= 1'd0;
    else blk12000001_r0_token_q <= (blk12000001_r0_token_q | (control_pin_launch_level & (!launch_seen_q)));
    if (!scope_reset_n_q) blk12000001_valid_q <= 4'd0;
    else blk12000001_valid_q <= blk12000001_valid_next_use_e2;
    if (!scope_reset_n_q) blk12000001_phase_q <= 2'd0;
    else blk12000001_phase_q <= blk12000001_phase_next_use_e2;
    pipeline_b1_v4294_g1_q <= (blk12000001_r0_c4_selected ? pipeline_b1_v4294_g0_q : pipeline_b1_v4294_g1_q);
    pipeline_b1_v4295_g1_q <= (blk12000001_r0_c4_selected ? pipeline_b1_v4295_g0_q : pipeline_b1_v4295_g1_q);
    pipeline_b1_v4296_g1_q <= (blk12000001_r0_c4_selected ? pipeline_b1_v4296_g0_q : pipeline_b1_v4296_g1_q);
    if (!scope_reset_n_q) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!scope_reset_n_q) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= blk12000001_r0_c0_selected;
    if (!scope_reset_n_q) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!scope_reset_n_q) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= (blk12000001_r0_c3_selected & direct_out_b12000001_c3_s7_use_e3_exclude_c3_s7);
    if (!scope_reset_n_q) stream_reserved_b1_p2 <= 1'd0;
    else stream_reserved_b1_p2 <= ((stream_reserved_b1_p2 + ((blk12000001_r0_c3_selected & direct_out_b12000001_c3_s9_use_e3_exclude_c3_s9) + (blk12000001_r0_c5_selected & direct_out_b12000001_c5_s224_use_e5_exclude_c5_s224))) - (stream_capture_b1_c4_p2_credit_return_r0 + stream_capture_b1_c5_p2_credit_return_r0));
    if (!scope_reset_n_q) stream_reserved_b1_p4 <= 1'd0;
    else stream_reserved_b1_p4 <= ((stream_reserved_b1_p4 + (blk12000001_r0_c5_selected & direct_out_b12000001_c5_s94_use_e5_exclude_c5_s94)) - stream_capture_b1_c7_p4_credit_return_r0);
    if (!scope_reset_n_q) capture_b1_c5_s344_enable_source_physical0_valid_q <= 1'd0;
    else capture_b1_c5_s344_enable_source_physical0_valid_q <= capture_b1_c5_s344_enable_source_issue;
    if (!scope_reset_n_q) capture_b1_c5_s345_enable_source_physical0_valid_q <= 1'd0;
    else capture_b1_c5_s345_enable_source_physical0_valid_q <= capture_b1_c5_s345_enable_source_issue;
    if (!scope_reset_n_q) capture_b1_c5_s346_enable_source_physical0_valid_q <= 1'd0;
    else capture_b1_c5_s346_enable_source_physical0_valid_q <= capture_b1_c5_s346_enable_source_issue;
    if (!scope_reset_n_q) capture_b1_c5_s347_enable_source_physical0_valid_q <= 1'd0;
    else capture_b1_c5_s347_enable_source_physical0_valid_q <= capture_b1_c5_s347_enable_source_issue;
    if (!scope_reset_n_q) pipeline_b1_v4096_g0_q <= 16'd0;
    else pipeline_b1_v4096_g0_q <= (blk12000001_r0_c7_selected ? direct_out_b12000001_c7_s48_use_e7_exclude_c7_s48 : pipeline_b1_v4096_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4097_g0_q <= 2'd2;
    else pipeline_b1_v4097_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s197_use_e5_exclude_c5_s197 : pipeline_b1_v4097_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4098_g0_q <= 16'd0;
    else pipeline_b1_v4098_g0_q <= (blk12000001_r0_c7_selected ? direct_out_b12000001_c7_s49_use_e7_exclude_c7_s49 : pipeline_b1_v4098_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4099_g0_q <= 32'd0;
    else pipeline_b1_v4099_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s249_use_e5_exclude_c5_s249 : pipeline_b1_v4099_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4100_g0_q <= 31'd0;
    else pipeline_b1_v4100_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s250_use_e5_exclude_c5_s250 : pipeline_b1_v4100_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4101_g0_q <= 30'd0;
    else pipeline_b1_v4101_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s251_use_e5_exclude_c5_s251 : pipeline_b1_v4101_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4102_g0_q <= 13'd0;
    else pipeline_b1_v4102_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s252_use_e5_exclude_c5_s252 : pipeline_b1_v4102_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4103_g0_q <= 9'd0;
    else pipeline_b1_v4103_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s253_use_e5_exclude_c5_s253 : pipeline_b1_v4103_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4104_g0_q <= 9'd0;
    else pipeline_b1_v4104_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s254_use_e5_exclude_c5_s254 : pipeline_b1_v4104_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4105_g0_q <= 1'd0;
    else pipeline_b1_v4105_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s255_use_e5_exclude_c5_s255 : pipeline_b1_v4105_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4106_g0_q <= 2'd2;
    else pipeline_b1_v4106_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s324_use_e5_exclude_c5_s324 : pipeline_b1_v4106_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4107_g0_q <= 16'd0;
    else pipeline_b1_v4107_g0_q <= (blk12000001_r0_c7_selected ? direct_out_b12000001_c7_s50_use_e7_exclude_c7_s50 : pipeline_b1_v4107_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4108_g0_q <= 16'd0;
    else pipeline_b1_v4108_g0_q <= (blk12000001_r0_c7_selected ? direct_out_b12000001_c7_s51_use_e7_exclude_c7_s51 : pipeline_b1_v4108_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4109_g0_q <= 1'd0;
    else pipeline_b1_v4109_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s256_use_e5_exclude_c5_s256 : pipeline_b1_v4109_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4110_g0_q <= 9'd0;
    else pipeline_b1_v4110_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s257_use_e5_exclude_c5_s257 : pipeline_b1_v4110_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4111_g0_q <= 9'd0;
    else pipeline_b1_v4111_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s258_use_e5_exclude_c5_s258 : pipeline_b1_v4111_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4112_g0_q <= 13'd0;
    else pipeline_b1_v4112_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s259_use_e5_exclude_c5_s259 : pipeline_b1_v4112_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4113_g0_q <= 1'd0;
    else pipeline_b1_v4113_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s260_use_e5_exclude_c5_s260 : pipeline_b1_v4113_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4114_g0_q <= 9'd0;
    else pipeline_b1_v4114_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s261_use_e5_exclude_c5_s261 : pipeline_b1_v4114_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4115_g0_q <= 9'd0;
    else pipeline_b1_v4115_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s262_use_e5_exclude_c5_s262 : pipeline_b1_v4115_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4116_g0_q <= 13'd0;
    else pipeline_b1_v4116_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s263_use_e5_exclude_c5_s263 : pipeline_b1_v4116_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4117_g0_q <= 8'd0;
    else pipeline_b1_v4117_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s57_use_e6_exclude_c6_s57 : pipeline_b1_v4117_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4118_g0_q <= 1'd0;
    else pipeline_b1_v4118_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s121_use_e6_exclude_c6_s121 : pipeline_b1_v4118_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4119_g0_q <= 1'd0;
    else pipeline_b1_v4119_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s122_use_e6_exclude_c6_s122 : pipeline_b1_v4119_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4120_g0_q <= 1'd0;
    else pipeline_b1_v4120_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s123_use_e6_exclude_c6_s123 : pipeline_b1_v4120_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4121_g0_q <= 32'd0;
    else pipeline_b1_v4121_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s264_use_e5_exclude_c5_s264 : pipeline_b1_v4121_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4122_g0_q <= 32'd0;
    else pipeline_b1_v4122_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s265_use_e5_exclude_c5_s265 : pipeline_b1_v4122_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4123_g0_q <= 16'd0;
    else pipeline_b1_v4123_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s184_use_e5_exclude_c5_s184 : pipeline_b1_v4123_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4124_g0_q <= 25'd0;
    else pipeline_b1_v4124_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s350_use_e5_exclude_c5_s350 : pipeline_b1_v4124_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4125_g0_q <= 1'd0;
    else pipeline_b1_v4125_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s242_use_e5_exclude_c5_s242 : pipeline_b1_v4125_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4126_g0_q <= 16'd0;
    else pipeline_b1_v4126_g0_q <= (blk12000001_r0_c4_selected ? direct_out_b12000001_c4_s108_use_e4_exclude_c4_s108 : pipeline_b1_v4126_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4127_g0_q <= 32'd0;
    else pipeline_b1_v4127_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s240_use_e5_exclude_c5_s240 : pipeline_b1_v4127_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4128_g0_q <= 32'd0;
    else pipeline_b1_v4128_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s349_use_e5_exclude_c5_s349 : pipeline_b1_v4128_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4129_g0_q <= 32'd0;
    else pipeline_b1_v4129_g0_q <= (blk12000001_r0_c4_selected ? direct_out_b12000001_c4_s115_use_e4_exclude_c4_s115 : pipeline_b1_v4129_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4130_g0_q <= 1'd0;
    else pipeline_b1_v4130_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s60_use_e6_exclude_c6_s60 : pipeline_b1_v4130_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4131_g0_q <= 2'd0;
    else pipeline_b1_v4131_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s61_use_e6_exclude_c6_s61 : pipeline_b1_v4131_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4132_g0_q <= 16'd0;
    else pipeline_b1_v4132_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s127_use_e6_exclude_c6_s127 : pipeline_b1_v4132_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4133_g0_q <= 1'd0;
    else pipeline_b1_v4133_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s325_use_e5_exclude_c5_s325 : pipeline_b1_v4133_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4134_g0_q <= 32'd0;
    else pipeline_b1_v4134_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s306_use_e5_exclude_c5_s306 : pipeline_b1_v4134_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4135_g0_q <= 32'd0;
    else pipeline_b1_v4135_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s307_use_e5_exclude_c5_s307 : pipeline_b1_v4135_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4136_g0_q <= 32'd0;
    else pipeline_b1_v4136_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s308_use_e5_exclude_c5_s308 : pipeline_b1_v4136_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4137_g0_q <= 2'd0;
    else pipeline_b1_v4137_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s309_use_e5_exclude_c5_s309 : pipeline_b1_v4137_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4138_g0_q <= 32'd0;
    else pipeline_b1_v4138_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s310_use_e5_exclude_c5_s310 : pipeline_b1_v4138_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4139_g0_q <= 32'd0;
    else pipeline_b1_v4139_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s311_use_e5_exclude_c5_s311 : pipeline_b1_v4139_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4140_g0_q <= 32'd0;
    else pipeline_b1_v4140_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s312_use_e5_exclude_c5_s312 : pipeline_b1_v4140_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4141_g0_q <= 32'd0;
    else pipeline_b1_v4141_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s313_use_e5_exclude_c5_s313 : pipeline_b1_v4141_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4142_g0_q <= 32'd0;
    else pipeline_b1_v4142_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s314_use_e5_exclude_c5_s314 : pipeline_b1_v4142_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4143_g0_q <= 32'd0;
    else pipeline_b1_v4143_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s315_use_e5_exclude_c5_s315 : pipeline_b1_v4143_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4144_g0_q <= 32'd0;
    else pipeline_b1_v4144_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s316_use_e5_exclude_c5_s316 : pipeline_b1_v4144_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4145_g0_q <= 32'd0;
    else pipeline_b1_v4145_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s317_use_e5_exclude_c5_s317 : pipeline_b1_v4145_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4146_g0_q <= 32'd0;
    else pipeline_b1_v4146_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s318_use_e5_exclude_c5_s318 : pipeline_b1_v4146_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4147_g0_q <= 32'd0;
    else pipeline_b1_v4147_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s319_use_e5_exclude_c5_s319 : pipeline_b1_v4147_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4148_g0_q <= 32'd0;
    else pipeline_b1_v4148_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s320_use_e5_exclude_c5_s320 : pipeline_b1_v4148_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4149_g0_q <= 32'd0;
    else pipeline_b1_v4149_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s321_use_e5_exclude_c5_s321 : pipeline_b1_v4149_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4150_g0_q <= 32'd0;
    else pipeline_b1_v4150_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s322_use_e5_exclude_c5_s322 : pipeline_b1_v4150_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4151_g0_q <= 8'd0;
    else pipeline_b1_v4151_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s266_use_e5_exclude_c5_s266 : pipeline_b1_v4151_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4152_g0_q <= 1'd0;
    else pipeline_b1_v4152_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s124_use_e6_exclude_c6_s124 : pipeline_b1_v4152_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4153_g0_q <= 1'd0;
    else pipeline_b1_v4153_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s125_use_e6_exclude_c6_s125 : pipeline_b1_v4153_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4154_g0_q <= 1'd0;
    else pipeline_b1_v4154_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s126_use_e6_exclude_c6_s126 : pipeline_b1_v4154_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4155_g0_q <= 32'd0;
    else pipeline_b1_v4155_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s267_use_e5_exclude_c5_s267 : pipeline_b1_v4155_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4156_g0_q <= 32'd0;
    else pipeline_b1_v4156_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s268_use_e5_exclude_c5_s268 : pipeline_b1_v4156_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4157_g0_q <= 16'd0;
    else pipeline_b1_v4157_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s269_use_e5_exclude_c5_s269 : pipeline_b1_v4157_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4158_g0_q <= 25'd0;
    else pipeline_b1_v4158_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s351_use_e5_exclude_c5_s351 : pipeline_b1_v4158_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4159_g0_q <= 1'd0;
    else pipeline_b1_v4159_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s270_use_e5_exclude_c5_s270 : pipeline_b1_v4159_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4160_g0_q <= 9'd0;
    else pipeline_b1_v4160_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s271_use_e5_exclude_c5_s271 : pipeline_b1_v4160_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4161_g0_q <= 9'd0;
    else pipeline_b1_v4161_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s272_use_e5_exclude_c5_s272 : pipeline_b1_v4161_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4162_g0_q <= 13'd0;
    else pipeline_b1_v4162_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s273_use_e5_exclude_c5_s273 : pipeline_b1_v4162_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4163_g0_q <= 1'd0;
    else pipeline_b1_v4163_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s274_use_e5_exclude_c5_s274 : pipeline_b1_v4163_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4164_g0_q <= 9'd0;
    else pipeline_b1_v4164_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s275_use_e5_exclude_c5_s275 : pipeline_b1_v4164_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4165_g0_q <= 9'd0;
    else pipeline_b1_v4165_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s276_use_e5_exclude_c5_s276 : pipeline_b1_v4165_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4166_g0_q <= 13'd0;
    else pipeline_b1_v4166_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s277_use_e5_exclude_c5_s277 : pipeline_b1_v4166_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4167_g0_q <= 1'd0;
    else pipeline_b1_v4167_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s278_use_e5_exclude_c5_s278 : pipeline_b1_v4167_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4168_g0_q <= 9'd0;
    else pipeline_b1_v4168_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s279_use_e5_exclude_c5_s279 : pipeline_b1_v4168_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4169_g0_q <= 9'd0;
    else pipeline_b1_v4169_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s280_use_e5_exclude_c5_s280 : pipeline_b1_v4169_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4170_g0_q <= 13'd0;
    else pipeline_b1_v4170_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s281_use_e5_exclude_c5_s281 : pipeline_b1_v4170_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4171_g0_q <= 30'd0;
    else pipeline_b1_v4171_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s282_use_e5_exclude_c5_s282 : pipeline_b1_v4171_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4172_g0_q <= 31'd0;
    else pipeline_b1_v4172_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s283_use_e5_exclude_c5_s283 : pipeline_b1_v4172_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4173_g0_q <= 32'd0;
    else pipeline_b1_v4173_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s284_use_e5_exclude_c5_s284 : pipeline_b1_v4173_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4174_g0_q <= 16'd0;
    else pipeline_b1_v4174_g0_q <= (blk12000001_r0_c7_selected ? direct_out_b12000001_c7_s52_use_e7_exclude_c7_s52 : pipeline_b1_v4174_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4175_g0_q <= 16'd0;
    else pipeline_b1_v4175_g0_q <= (blk12000001_r0_c7_selected ? direct_out_b12000001_c7_s53_use_e7_exclude_c7_s53 : pipeline_b1_v4175_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4176_g0_q <= 16'd0;
    else pipeline_b1_v4176_g0_q <= (blk12000001_r0_c7_selected ? direct_out_b12000001_c7_s54_use_e7_exclude_c7_s54 : pipeline_b1_v4176_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4177_g0_q <= 16'd0;
    else pipeline_b1_v4177_g0_q <= (blk12000001_r0_c7_selected ? direct_out_b12000001_c7_s55_use_e7_exclude_c7_s55 : pipeline_b1_v4177_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4178_g0_q <= 1'd0;
    else pipeline_b1_v4178_g0_q <= (blk12000001_r0_c6_selected ? direct_out_b12000001_c6_s56_use_e6_exclude_c6_s56 : pipeline_b1_v4178_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4179_g0_q <= 1'd0;
    else pipeline_b1_v4179_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s244_use_e5_exclude_c5_s244 : pipeline_b1_v4179_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4180_g0_q <= 32'd0;
    else pipeline_b1_v4180_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s245_use_e5_exclude_c5_s245 : pipeline_b1_v4180_g0_q);
    if (!scope_reset_n_q) pipeline_b1_v4181_g0_q <= 32'd0;
    else pipeline_b1_v4181_g0_q <= (blk12000001_r0_c5_selected ? direct_out_b12000001_c5_s246_use_e5_exclude_c5_s246 : pipeline_b1_v4181_g0_q);
    pipeline_b1_v4278_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4278_data : pipeline_b1_v4278_g0_q);
    pipeline_b1_v4279_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4279_data : pipeline_b1_v4279_g0_q);
    pipeline_b1_v4280_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4280_data : pipeline_b1_v4280_g0_q);
    pipeline_b1_v4281_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4281_data : pipeline_b1_v4281_g0_q);
    pipeline_b1_v4282_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4282_data : pipeline_b1_v4282_g0_q);
    pipeline_b1_v4283_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4283_data : pipeline_b1_v4283_g0_q);
    pipeline_b1_v4284_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4284_data : pipeline_b1_v4284_g0_q);
    pipeline_b1_v4285_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4285_data : pipeline_b1_v4285_g0_q);
    pipeline_b1_v4286_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4286_data : pipeline_b1_v4286_g0_q);
    pipeline_b1_v4287_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4287_data : pipeline_b1_v4287_g0_q);
    pipeline_b1_v4288_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4288_data : pipeline_b1_v4288_g0_q);
    pipeline_b1_v4289_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4289_data : pipeline_b1_v4289_g0_q);
    pipeline_b1_v4290_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4290_data : pipeline_b1_v4290_g0_q);
    pipeline_b1_v4291_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4291_data : pipeline_b1_v4291_g0_q);
    pipeline_b1_v4292_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4292_data : pipeline_b1_v4292_g0_q);
    pipeline_b1_v4293_g0_q <= (stream_capture_b1_c1_p0_write ? blk12000001_write_1_1_4293_data : pipeline_b1_v4293_g0_q);
    pipeline_b1_v4294_g0_q <= (stream_capture_b1_c1_p0_write ? blk12000001_write_1_1_4294_data : pipeline_b1_v4294_g0_q);
    pipeline_b1_v4295_g0_q <= (stream_capture_b1_c1_p0_write ? blk12000001_write_1_1_4295_data : pipeline_b1_v4295_g0_q);
    pipeline_b1_v4296_g0_q <= (stream_capture_b1_c1_p0_write ? blk12000001_write_1_1_4296_data : pipeline_b1_v4296_g0_q);
    pipeline_b1_v4299_g0_q <= (blk12000001_c0_execute ? direct_out_b12000001_c3_s9_use_e3_exclude_c3_s9 : pipeline_b1_v4299_g0_q);
    pipeline_b1_v4309_g0_q <= (stream_capture_b1_c1_p0_write ? blk12000001_write_1_1_4309_data : pipeline_b1_v4309_g0_q);
    pipeline_b1_v4619_g0_q <= (blk12000001_c2_execute ? direct_out_b12000001_c5_s94_use_e5_exclude_c5_s94 : pipeline_b1_v4619_g0_q);
    pipeline_b1_v4982_g0_q <= (stream_capture_b1_c4_p1_write ? blk12000001_write_1_4_4982_data : pipeline_b1_v4982_g0_q);
    pipeline_b1_v5010_g0_q <= (blk12000001_c2_execute ? direct_out_b12000001_c5_s224_use_e5_exclude_c5_s224 : pipeline_b1_v5010_g0_q);
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, (blk12000001_r0_c4_selected & blk12000001_stream_request_i861_r0)} + {{1{1'b0}}, (blk12000001_r0_c5_selected & direct_out_b12000001_c5_s285_use_e5_exclude_c5_s285)})))))) $fatal(1, "schedule assertion: stream_enqueue_p2_one_writer");
end
`endif
`endif
// Asynchronous local-memory load data

wire [7:0] mem_store_b12000001_c4_s119_source = 8'd1;
wire [0:0] mem_store_b12000001_c4_s119_wdata = mem_store_b12000001_c4_s119_source[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s139_wdata = store_b1_c4_s139_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s140_wdata = store_b1_c4_s140_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s141_wdata = store_b1_c4_s141_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s142_wdata = store_b1_c4_s142_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s143_wdata = store_b1_c4_s143_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s144_wdata = store_b1_c4_s144_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s145_wdata = store_b1_c4_s145_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s146_wdata = store_b1_c4_s146_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s147_wdata = store_b1_c4_s147_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s148_wdata = store_b1_c4_s148_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s149_wdata = store_b1_c4_s149_payload_use_e4[0 +: 1];
wire [0:0] mem_store_b12000001_c4_s150_wdata = store_b1_c4_s150_payload_use_e4[0 +: 1];
wire [7:0] mem_store_b12000001_c5_s247_source = 8'd0;
wire [0:0] mem_store_b12000001_c5_s247_wdata = mem_store_b12000001_c5_s247_source[0 +: 1];

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk12000001_c3_s86_bank4_en = ((blk12000001_r0_live && blk12000001_commit[3]) && (blk12000001_commit[3] & direct_out_b12000001_c3_s79_use_e3_exclude_c3_s79));
wire [14:0] memory_commands_blk12000001_c3_s86_bank4_addr = (pipeline_b1_v4138_g0_read_e3_w30s & 15'h7fff);
wire [0:0] memory_commands_blk12000001_c3_s87_bank8_en = ((blk12000001_r0_live && blk12000001_commit[3]) && (blk12000001_commit[3] & direct_out_b12000001_c3_s81_use_e3_exclude_c3_s81));
wire [14:0] memory_commands_blk12000001_c3_s87_bank8_addr = (pipeline_b1_v4138_g0_read_e3_w30s & 15'h7fff);
wire [0:0] memory_commands_blk12000001_c3_s88_bank12_en = ((blk12000001_r0_live && blk12000001_commit[3]) && (blk12000001_commit[3] & direct_out_b12000001_c3_s83_use_e3_exclude_c3_s83));
wire [14:0] memory_commands_blk12000001_c3_s88_bank12_addr = (pipeline_b1_v4138_g0_read_e3_w30s & 15'h7fff);
wire [0:0] memory_commands_blk12000001_c4_s65_bank0_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s63_use_e4_exclude_c4_s63));
wire [14:0] memory_commands_blk12000001_c4_s65_bank0_addr = (lreg_b12000001_c3_s85_85 & 15'h7fff);
wire [0:0] memory_commands_blk12000001_c4_s118_bank18_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s117_use_e4_exclude_c4_s117));
wire [4:0] memory_commands_blk12000001_c4_s118_bank18_addr = (direct_out_b12000001_c4_s108_use_e4_exclude_c4_s108 & 5'h1f);
wire [0:0] memory_commands_blk12000001_c4_s119_bank25_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s117_use_e4_exclude_c4_s117));
wire [4:0] memory_commands_blk12000001_c4_s119_bank25_addr = (direct_out_b12000001_c4_s108_use_e4_exclude_c4_s108 & 5'h1f);
wire [0:0] memory_commands_blk12000001_c4_s139_bank26_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s122_use_e4_exclude_c4_s122));
wire [13:0] memory_commands_blk12000001_c4_s139_bank26_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s140_bank30_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s123_use_e4_exclude_c4_s123));
wire [13:0] memory_commands_blk12000001_c4_s140_bank30_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s141_bank34_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s124_use_e4_exclude_c4_s124));
wire [13:0] memory_commands_blk12000001_c4_s141_bank34_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s142_bank38_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s125_use_e4_exclude_c4_s125));
wire [13:0] memory_commands_blk12000001_c4_s142_bank38_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s143_bank42_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s126_use_e4_exclude_c4_s126));
wire [13:0] memory_commands_blk12000001_c4_s143_bank42_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s144_bank46_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s127_use_e4_exclude_c4_s127));
wire [13:0] memory_commands_blk12000001_c4_s144_bank46_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s145_bank50_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s128_use_e4_exclude_c4_s128));
wire [13:0] memory_commands_blk12000001_c4_s145_bank50_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s146_bank54_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s121_use_e4_exclude_c4_s121));
wire [13:0] memory_commands_blk12000001_c4_s146_bank54_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s147_bank58_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s129_use_e4_exclude_c4_s129));
wire [13:0] memory_commands_blk12000001_c4_s147_bank58_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s148_bank62_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s130_use_e4_exclude_c4_s130));
wire [13:0] memory_commands_blk12000001_c4_s148_bank62_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s149_bank66_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s131_use_e4_exclude_c4_s131));
wire [13:0] memory_commands_blk12000001_c4_s149_bank66_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c4_s150_bank70_en = ((blk12000001_r0_live && blk12000001_commit[4]) && (blk12000001_commit[4] & direct_out_b12000001_c4_s132_use_e4_exclude_c4_s132));
wire [13:0] memory_commands_blk12000001_c4_s150_bank70_addr = (direct_out_b12000001_c4_s138_use_e4_exclude_c4_s138 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s247_bank25_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183));
wire [4:0] memory_commands_blk12000001_c5_s247_bank25_addr = (lreg_b12000001_c4_s86_86 & 5'h1f);
wire [0:0] memory_commands_blk12000001_c5_s287_bank25_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194));
wire [4:0] memory_commands_blk12000001_c5_s287_bank25_addr = (pipeline_b1_v4289_g0_read_e5_w32s & 5'h1f);
wire [0:0] memory_commands_blk12000001_c5_s292_bank18_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s290_use_e5_exclude_c5_s290));
wire [4:0] memory_commands_blk12000001_c5_s292_bank18_addr = (pipeline_b1_v4289_g0_read_e5_w30s & 5'h1f);
wire [0:0] memory_commands_blk12000001_c5_s327_bank26_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s327_bank26_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s328_bank30_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s328_bank30_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s329_bank34_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s329_bank34_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s330_bank38_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s330_bank38_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s331_bank42_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s331_bank42_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s332_bank46_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s332_bank46_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s333_bank50_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s333_bank50_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s334_bank54_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s334_bank54_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s335_bank58_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s335_bank58_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s336_bank62_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s336_bank62_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s337_bank66_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s337_bank66_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s338_bank70_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117));
wire [13:0] memory_commands_blk12000001_c5_s338_bank70_addr = (lreg_b12000001_c4_s134_134 & 14'h3fff);
wire [0:0] memory_commands_blk12000001_c5_s344_bank0_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s342_use_e5_exclude_c5_s342));
wire [14:0] memory_commands_blk12000001_c5_s344_bank0_addr = (direct_out_b12000001_c5_s343_use_e5_exclude_c5_s343 & 15'h7fff);
wire [0:0] memory_commands_blk12000001_c5_s345_bank4_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s342_use_e5_exclude_c5_s342));
wire [14:0] memory_commands_blk12000001_c5_s345_bank4_addr = (direct_out_b12000001_c5_s343_use_e5_exclude_c5_s343 & 15'h7fff);
wire [0:0] memory_commands_blk12000001_c5_s346_bank8_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s342_use_e5_exclude_c5_s342));
wire [14:0] memory_commands_blk12000001_c5_s346_bank8_addr = (direct_out_b12000001_c5_s343_use_e5_exclude_c5_s343 & 15'h7fff);
wire [0:0] memory_commands_blk12000001_c5_s347_bank12_en = ((blk12000001_r0_live && blk12000001_commit[5]) && (blk12000001_commit[5] & direct_out_b12000001_c5_s342_use_e5_exclude_c5_s342));
wire [14:0] memory_commands_blk12000001_c5_s347_bank12_addr = (direct_out_b12000001_c5_s343_use_e5_exclude_c5_s343 & 15'h7fff);
wire [14:0] memory_commands_bank0_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s65_bank0_addr : memory_commands_blk12000001_c5_s344_bank0_addr);
wire [0:0] memory_commands_bank0_p0_en = (memory_commands_blk12000001_c4_s65_bank0_en | memory_commands_blk12000001_c5_s344_bank0_en);
wire [14:0] memory_commands_bank4_p0_address_0_value = (blk12000001_r0_c3_selected ? memory_commands_blk12000001_c3_s86_bank4_addr : memory_commands_blk12000001_c5_s345_bank4_addr);
wire [0:0] memory_commands_bank4_p0_en = (memory_commands_blk12000001_c3_s86_bank4_en | memory_commands_blk12000001_c5_s345_bank4_en);
wire [14:0] memory_commands_bank8_p0_address_0_value = (blk12000001_r0_c3_selected ? memory_commands_blk12000001_c3_s87_bank8_addr : memory_commands_blk12000001_c5_s346_bank8_addr);
wire [0:0] memory_commands_bank8_p0_en = (memory_commands_blk12000001_c3_s87_bank8_en | memory_commands_blk12000001_c5_s346_bank8_en);
wire [14:0] memory_commands_bank12_p0_address_0_value = (blk12000001_r0_c3_selected ? memory_commands_blk12000001_c3_s88_bank12_addr : memory_commands_blk12000001_c5_s347_bank12_addr);
wire [0:0] memory_commands_bank12_p0_en = (memory_commands_blk12000001_c3_s88_bank12_en | memory_commands_blk12000001_c5_s347_bank12_en);
wire [4:0] memory_commands_bank18_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s118_bank18_addr : bank18_reset_p0_addr);
wire [31:0] memory_commands_bank18_p0_data_0_value = (blk12000001_r0_c4_selected ? direct_out_b12000001_c4_s115_use_e4_exclude_c4_s115 : 32'd0);
wire [0:0] memory_commands_bank18_p0_en = (memory_commands_blk12000001_c4_s118_bank18_en | bank18_reset_p0_en);
wire [13:0] memory_commands_bank26_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s139_bank26_addr : memory_commands_blk12000001_c5_s327_bank26_addr);
wire [0:0] memory_commands_bank26_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank26_p0_address_1_value = (memory_commands_bank26_p0_address_0_valid ? memory_commands_bank26_p0_address_0_value : bank26_reset_p0_addr);
wire [0:0] memory_commands_bank26_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s139_wdata : 1'd0);
wire [0:0] memory_commands_bank26_p0_en = ((memory_commands_blk12000001_c4_s139_bank26_en | memory_commands_blk12000001_c5_s327_bank26_en) | bank26_reset_p0_en);
wire [0:0] memory_commands_bank26_p0_we = (memory_commands_blk12000001_c4_s139_bank26_en | bank26_reset_p0_en);
wire [13:0] memory_commands_bank30_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s140_bank30_addr : memory_commands_blk12000001_c5_s328_bank30_addr);
wire [0:0] memory_commands_bank30_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank30_p0_address_1_value = (memory_commands_bank30_p0_address_0_valid ? memory_commands_bank30_p0_address_0_value : bank30_reset_p0_addr);
wire [0:0] memory_commands_bank30_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s140_wdata : 1'd0);
wire [0:0] memory_commands_bank30_p0_en = ((memory_commands_blk12000001_c4_s140_bank30_en | memory_commands_blk12000001_c5_s328_bank30_en) | bank30_reset_p0_en);
wire [0:0] memory_commands_bank30_p0_we = (memory_commands_blk12000001_c4_s140_bank30_en | bank30_reset_p0_en);
wire [13:0] memory_commands_bank34_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s141_bank34_addr : memory_commands_blk12000001_c5_s329_bank34_addr);
wire [0:0] memory_commands_bank34_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank34_p0_address_1_value = (memory_commands_bank34_p0_address_0_valid ? memory_commands_bank34_p0_address_0_value : bank34_reset_p0_addr);
wire [0:0] memory_commands_bank34_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s141_wdata : 1'd0);
wire [0:0] memory_commands_bank34_p0_en = ((memory_commands_blk12000001_c4_s141_bank34_en | memory_commands_blk12000001_c5_s329_bank34_en) | bank34_reset_p0_en);
wire [0:0] memory_commands_bank34_p0_we = (memory_commands_blk12000001_c4_s141_bank34_en | bank34_reset_p0_en);
wire [13:0] memory_commands_bank38_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s142_bank38_addr : memory_commands_blk12000001_c5_s330_bank38_addr);
wire [0:0] memory_commands_bank38_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank38_p0_address_1_value = (memory_commands_bank38_p0_address_0_valid ? memory_commands_bank38_p0_address_0_value : bank38_reset_p0_addr);
wire [0:0] memory_commands_bank38_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s142_wdata : 1'd0);
wire [0:0] memory_commands_bank38_p0_en = ((memory_commands_blk12000001_c4_s142_bank38_en | memory_commands_blk12000001_c5_s330_bank38_en) | bank38_reset_p0_en);
wire [0:0] memory_commands_bank38_p0_we = (memory_commands_blk12000001_c4_s142_bank38_en | bank38_reset_p0_en);
wire [13:0] memory_commands_bank42_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s143_bank42_addr : memory_commands_blk12000001_c5_s331_bank42_addr);
wire [0:0] memory_commands_bank42_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank42_p0_address_1_value = (memory_commands_bank42_p0_address_0_valid ? memory_commands_bank42_p0_address_0_value : bank42_reset_p0_addr);
wire [0:0] memory_commands_bank42_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s143_wdata : 1'd0);
wire [0:0] memory_commands_bank42_p0_en = ((memory_commands_blk12000001_c4_s143_bank42_en | memory_commands_blk12000001_c5_s331_bank42_en) | bank42_reset_p0_en);
wire [0:0] memory_commands_bank42_p0_we = (memory_commands_blk12000001_c4_s143_bank42_en | bank42_reset_p0_en);
wire [13:0] memory_commands_bank46_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s144_bank46_addr : memory_commands_blk12000001_c5_s332_bank46_addr);
wire [0:0] memory_commands_bank46_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank46_p0_address_1_value = (memory_commands_bank46_p0_address_0_valid ? memory_commands_bank46_p0_address_0_value : bank46_reset_p0_addr);
wire [0:0] memory_commands_bank46_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s144_wdata : 1'd0);
wire [0:0] memory_commands_bank46_p0_en = ((memory_commands_blk12000001_c4_s144_bank46_en | memory_commands_blk12000001_c5_s332_bank46_en) | bank46_reset_p0_en);
wire [0:0] memory_commands_bank46_p0_we = (memory_commands_blk12000001_c4_s144_bank46_en | bank46_reset_p0_en);
wire [13:0] memory_commands_bank50_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s145_bank50_addr : memory_commands_blk12000001_c5_s333_bank50_addr);
wire [0:0] memory_commands_bank50_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank50_p0_address_1_value = (memory_commands_bank50_p0_address_0_valid ? memory_commands_bank50_p0_address_0_value : bank50_reset_p0_addr);
wire [0:0] memory_commands_bank50_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s145_wdata : 1'd0);
wire [0:0] memory_commands_bank50_p0_en = ((memory_commands_blk12000001_c4_s145_bank50_en | memory_commands_blk12000001_c5_s333_bank50_en) | bank50_reset_p0_en);
wire [0:0] memory_commands_bank50_p0_we = (memory_commands_blk12000001_c4_s145_bank50_en | bank50_reset_p0_en);
wire [13:0] memory_commands_bank54_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s146_bank54_addr : memory_commands_blk12000001_c5_s334_bank54_addr);
wire [0:0] memory_commands_bank54_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank54_p0_address_1_value = (memory_commands_bank54_p0_address_0_valid ? memory_commands_bank54_p0_address_0_value : bank54_reset_p0_addr);
wire [0:0] memory_commands_bank54_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s146_wdata : 1'd0);
wire [0:0] memory_commands_bank54_p0_en = ((memory_commands_blk12000001_c4_s146_bank54_en | memory_commands_blk12000001_c5_s334_bank54_en) | bank54_reset_p0_en);
wire [0:0] memory_commands_bank54_p0_we = (memory_commands_blk12000001_c4_s146_bank54_en | bank54_reset_p0_en);
wire [13:0] memory_commands_bank58_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s147_bank58_addr : memory_commands_blk12000001_c5_s335_bank58_addr);
wire [0:0] memory_commands_bank58_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank58_p0_address_1_value = (memory_commands_bank58_p0_address_0_valid ? memory_commands_bank58_p0_address_0_value : bank58_reset_p0_addr);
wire [0:0] memory_commands_bank58_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s147_wdata : 1'd0);
wire [0:0] memory_commands_bank58_p0_en = ((memory_commands_blk12000001_c4_s147_bank58_en | memory_commands_blk12000001_c5_s335_bank58_en) | bank58_reset_p0_en);
wire [0:0] memory_commands_bank58_p0_we = (memory_commands_blk12000001_c4_s147_bank58_en | bank58_reset_p0_en);
wire [13:0] memory_commands_bank62_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s148_bank62_addr : memory_commands_blk12000001_c5_s336_bank62_addr);
wire [0:0] memory_commands_bank62_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank62_p0_address_1_value = (memory_commands_bank62_p0_address_0_valid ? memory_commands_bank62_p0_address_0_value : bank62_reset_p0_addr);
wire [0:0] memory_commands_bank62_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s148_wdata : 1'd0);
wire [0:0] memory_commands_bank62_p0_en = ((memory_commands_blk12000001_c4_s148_bank62_en | memory_commands_blk12000001_c5_s336_bank62_en) | bank62_reset_p0_en);
wire [0:0] memory_commands_bank62_p0_we = (memory_commands_blk12000001_c4_s148_bank62_en | bank62_reset_p0_en);
wire [13:0] memory_commands_bank66_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s149_bank66_addr : memory_commands_blk12000001_c5_s337_bank66_addr);
wire [0:0] memory_commands_bank66_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank66_p0_address_1_value = (memory_commands_bank66_p0_address_0_valid ? memory_commands_bank66_p0_address_0_value : bank66_reset_p0_addr);
wire [0:0] memory_commands_bank66_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s149_wdata : 1'd0);
wire [0:0] memory_commands_bank66_p0_en = ((memory_commands_blk12000001_c4_s149_bank66_en | memory_commands_blk12000001_c5_s337_bank66_en) | bank66_reset_p0_en);
wire [0:0] memory_commands_bank66_p0_we = (memory_commands_blk12000001_c4_s149_bank66_en | bank66_reset_p0_en);
wire [13:0] memory_commands_bank70_p0_address_0_value = (blk12000001_r0_c4_selected ? memory_commands_blk12000001_c4_s150_bank70_addr : memory_commands_blk12000001_c5_s338_bank70_addr);
wire [0:0] memory_commands_bank70_p0_address_0_valid = (blk12000001_r0_c4_selected | blk12000001_r0_c5_selected);
wire [13:0] memory_commands_bank70_p0_address_1_value = (memory_commands_bank70_p0_address_0_valid ? memory_commands_bank70_p0_address_0_value : bank70_reset_p0_addr);
wire [0:0] memory_commands_bank70_p0_data_0_value = (blk12000001_r0_c4_selected ? mem_store_b12000001_c4_s150_wdata : 1'd0);
wire [0:0] memory_commands_bank70_p0_en = ((memory_commands_blk12000001_c4_s150_bank70_en | memory_commands_blk12000001_c5_s338_bank70_en) | bank70_reset_p0_en);
wire [0:0] memory_commands_bank70_p0_we = (memory_commands_blk12000001_c4_s150_bank70_en | bank70_reset_p0_en);
assign bank_0_p0_en = memory_commands_bank0_p0_en;
assign bank_0_p0_we = memory_commands_blk12000001_c4_s65_bank0_en;
assign bank_0_p0_addr = memory_commands_bank0_p0_address_0_value;
assign bank_4_p0_en = memory_commands_bank4_p0_en;
assign bank_4_p0_we = memory_commands_blk12000001_c3_s86_bank4_en;
assign bank_4_p0_addr = memory_commands_bank4_p0_address_0_value;
assign bank_8_p0_en = memory_commands_bank8_p0_en;
assign bank_8_p0_we = memory_commands_blk12000001_c3_s87_bank8_en;
assign bank_8_p0_addr = memory_commands_bank8_p0_address_0_value;
assign bank_12_p0_en = memory_commands_bank12_p0_en;
assign bank_12_p0_we = memory_commands_blk12000001_c3_s88_bank12_en;
assign bank_12_p0_addr = memory_commands_bank12_p0_address_0_value;
assign bank_18_p0_en = memory_commands_bank18_p0_en;
assign bank_18_p0_addr = memory_commands_bank18_p0_address_0_value;
assign bank_18_p0_wdata = memory_commands_bank18_p0_data_0_value;
assign bank_18_p1_en = memory_commands_blk12000001_c5_s292_bank18_en;
assign bank_18_p1_addr = memory_commands_blk12000001_c5_s292_bank18_addr;
assign bank_25_p0_en = memory_commands_blk12000001_c4_s119_bank25_en;
assign bank_25_p0_we = memory_commands_blk12000001_c4_s119_bank25_en;
assign bank_25_p0_addr = memory_commands_blk12000001_c4_s119_bank25_addr;
assign bank_25_p0_wdata = mem_store_b12000001_c4_s119_wdata;
assign bank_25_p1_en = memory_commands_blk12000001_c5_s247_bank25_en;
assign bank_25_p1_we = memory_commands_blk12000001_c5_s247_bank25_en;
assign bank_25_p1_addr = memory_commands_blk12000001_c5_s247_bank25_addr;
assign bank_25_p1_wdata = mem_store_b12000001_c5_s247_wdata;
assign bank_25_p2_en = memory_commands_blk12000001_c5_s287_bank25_en;
assign bank_25_p2_addr = memory_commands_blk12000001_c5_s287_bank25_addr;
assign bank_26_p0_en = memory_commands_bank26_p0_en;
assign bank_26_p0_we = memory_commands_bank26_p0_we;
assign bank_26_p0_addr = memory_commands_bank26_p0_address_1_value;
assign bank_26_p0_wdata = memory_commands_bank26_p0_data_0_value;
assign bank_30_p0_en = memory_commands_bank30_p0_en;
assign bank_30_p0_we = memory_commands_bank30_p0_we;
assign bank_30_p0_addr = memory_commands_bank30_p0_address_1_value;
assign bank_30_p0_wdata = memory_commands_bank30_p0_data_0_value;
assign bank_34_p0_en = memory_commands_bank34_p0_en;
assign bank_34_p0_we = memory_commands_bank34_p0_we;
assign bank_34_p0_addr = memory_commands_bank34_p0_address_1_value;
assign bank_34_p0_wdata = memory_commands_bank34_p0_data_0_value;
assign bank_38_p0_en = memory_commands_bank38_p0_en;
assign bank_38_p0_we = memory_commands_bank38_p0_we;
assign bank_38_p0_addr = memory_commands_bank38_p0_address_1_value;
assign bank_38_p0_wdata = memory_commands_bank38_p0_data_0_value;
assign bank_42_p0_en = memory_commands_bank42_p0_en;
assign bank_42_p0_we = memory_commands_bank42_p0_we;
assign bank_42_p0_addr = memory_commands_bank42_p0_address_1_value;
assign bank_42_p0_wdata = memory_commands_bank42_p0_data_0_value;
assign bank_46_p0_en = memory_commands_bank46_p0_en;
assign bank_46_p0_we = memory_commands_bank46_p0_we;
assign bank_46_p0_addr = memory_commands_bank46_p0_address_1_value;
assign bank_46_p0_wdata = memory_commands_bank46_p0_data_0_value;
assign bank_50_p0_en = memory_commands_bank50_p0_en;
assign bank_50_p0_we = memory_commands_bank50_p0_we;
assign bank_50_p0_addr = memory_commands_bank50_p0_address_1_value;
assign bank_50_p0_wdata = memory_commands_bank50_p0_data_0_value;
assign bank_54_p0_en = memory_commands_bank54_p0_en;
assign bank_54_p0_we = memory_commands_bank54_p0_we;
assign bank_54_p0_addr = memory_commands_bank54_p0_address_1_value;
assign bank_54_p0_wdata = memory_commands_bank54_p0_data_0_value;
assign bank_58_p0_en = memory_commands_bank58_p0_en;
assign bank_58_p0_we = memory_commands_bank58_p0_we;
assign bank_58_p0_addr = memory_commands_bank58_p0_address_1_value;
assign bank_58_p0_wdata = memory_commands_bank58_p0_data_0_value;
assign bank_62_p0_en = memory_commands_bank62_p0_en;
assign bank_62_p0_we = memory_commands_bank62_p0_we;
assign bank_62_p0_addr = memory_commands_bank62_p0_address_1_value;
assign bank_62_p0_wdata = memory_commands_bank62_p0_data_0_value;
assign bank_66_p0_en = memory_commands_bank66_p0_en;
assign bank_66_p0_we = memory_commands_bank66_p0_we;
assign bank_66_p0_addr = memory_commands_bank66_p0_address_1_value;
assign bank_66_p0_wdata = memory_commands_bank66_p0_data_0_value;
assign bank_70_p0_en = memory_commands_bank70_p0_en;
assign bank_70_p0_we = memory_commands_bank70_p0_we;
assign bank_70_p0_addr = memory_commands_bank70_p0_address_1_value;
assign bank_70_p0_wdata = memory_commands_bank70_p0_data_0_value;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) begin
    if (rst_n && (((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s342_use_e5_exclude_c5_s342))) && ((((direct_out_b12000001_c5_s343_use_e5_exclude_c5_s343) & 15'h7fff) !== bank_0_p0_addr) || ((1'b0) !== bank_0_p0_we) || ((1'b0) && (((32'sd0) !== bank_0_p0_wdata))))) | ((memory_commands_blk12000001_c4_s65_bank0_en) && (((memory_commands_blk12000001_c4_s65_bank0_addr) !== bank_0_p0_addr) || ((1'b1) !== bank_0_p0_we) || ((1'b1) && (((direct_out_b12000001_c4_s64_use_e4_exclude_c4_s64) !== bank_0_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 0 port 0 received conflicting scheduled commands");
    if (rst_n && (((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s342_use_e5_exclude_c5_s342))) && ((((direct_out_b12000001_c5_s343_use_e5_exclude_c5_s343) & 15'h7fff) !== bank_4_p0_addr) || ((1'b0) !== bank_4_p0_we) || ((1'b0) && (((32'sd0) !== bank_4_p0_wdata))))) | ((memory_commands_blk12000001_c3_s86_bank4_en) && (((memory_commands_blk12000001_c3_s86_bank4_addr) !== bank_4_p0_addr) || ((1'b1) !== bank_4_p0_we) || ((1'b1) && (((direct_out_b12000001_c3_s80_use_e3_exclude_c3_s80) !== bank_4_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 4 port 0 received conflicting scheduled commands");
    if (rst_n && (((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s342_use_e5_exclude_c5_s342))) && ((((direct_out_b12000001_c5_s343_use_e5_exclude_c5_s343) & 15'h7fff) !== bank_8_p0_addr) || ((1'b0) !== bank_8_p0_we) || ((1'b0) && (((32'sd0) !== bank_8_p0_wdata))))) | ((memory_commands_blk12000001_c3_s87_bank8_en) && (((memory_commands_blk12000001_c3_s87_bank8_addr) !== bank_8_p0_addr) || ((1'b1) !== bank_8_p0_we) || ((1'b1) && (((direct_out_b12000001_c3_s82_use_e3_exclude_c3_s82) !== bank_8_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 8 port 0 received conflicting scheduled commands");
    if (rst_n && (((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s342_use_e5_exclude_c5_s342))) && ((((direct_out_b12000001_c5_s343_use_e5_exclude_c5_s343) & 15'h7fff) !== bank_12_p0_addr) || ((1'b0) !== bank_12_p0_we) || ((1'b0) && (((32'sd0) !== bank_12_p0_wdata))))) | ((memory_commands_blk12000001_c3_s88_bank12_en) && (((memory_commands_blk12000001_c3_s88_bank12_addr) !== bank_12_p0_addr) || ((1'b1) !== bank_12_p0_we) || ((1'b1) && (((direct_out_b12000001_c3_s84_use_e3_exclude_c3_s84) !== bank_12_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 12 port 0 received conflicting scheduled commands");
    if (rst_n && (((bank18_reset_p0_en) && (((bank18_reset_p0_addr) !== bank_18_p0_addr) || ((1'b1) !== memory_commands_bank18_p0_en) || ((1'b1) && (((32'd0) !== bank_18_p0_wdata) || (('1) !== 1'd1))))) | ((memory_commands_blk12000001_c4_s118_bank18_en) && (((memory_commands_blk12000001_c4_s118_bank18_addr) !== bank_18_p0_addr) || ((1'b1) !== memory_commands_bank18_p0_en) || ((1'b1) && (((direct_out_b12000001_c4_s115_use_e4_exclude_c4_s115) !== bank_18_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 18 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_26_p0_addr) || ((1'b0) !== bank_26_p0_we) || ((1'b0) && (((1'sd0) !== bank_26_p0_wdata))))) | ((bank26_reset_p0_en) && (((bank26_reset_p0_addr) !== bank_26_p0_addr) || ((1'b1) !== bank_26_p0_we) || ((1'b1) && (((1'd0) !== bank_26_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s139_bank26_en) && (((memory_commands_blk12000001_c4_s139_bank26_addr) !== bank_26_p0_addr) || ((1'b1) !== bank_26_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s139_wdata) !== bank_26_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 26 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_30_p0_addr) || ((1'b0) !== bank_30_p0_we) || ((1'b0) && (((1'sd0) !== bank_30_p0_wdata))))) | ((bank30_reset_p0_en) && (((bank30_reset_p0_addr) !== bank_30_p0_addr) || ((1'b1) !== bank_30_p0_we) || ((1'b1) && (((1'd0) !== bank_30_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s140_bank30_en) && (((memory_commands_blk12000001_c4_s140_bank30_addr) !== bank_30_p0_addr) || ((1'b1) !== bank_30_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s140_wdata) !== bank_30_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 30 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_34_p0_addr) || ((1'b0) !== bank_34_p0_we) || ((1'b0) && (((1'sd0) !== bank_34_p0_wdata))))) | ((bank34_reset_p0_en) && (((bank34_reset_p0_addr) !== bank_34_p0_addr) || ((1'b1) !== bank_34_p0_we) || ((1'b1) && (((1'd0) !== bank_34_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s141_bank34_en) && (((memory_commands_blk12000001_c4_s141_bank34_addr) !== bank_34_p0_addr) || ((1'b1) !== bank_34_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s141_wdata) !== bank_34_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 34 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_38_p0_addr) || ((1'b0) !== bank_38_p0_we) || ((1'b0) && (((1'sd0) !== bank_38_p0_wdata))))) | ((bank38_reset_p0_en) && (((bank38_reset_p0_addr) !== bank_38_p0_addr) || ((1'b1) !== bank_38_p0_we) || ((1'b1) && (((1'd0) !== bank_38_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s142_bank38_en) && (((memory_commands_blk12000001_c4_s142_bank38_addr) !== bank_38_p0_addr) || ((1'b1) !== bank_38_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s142_wdata) !== bank_38_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 38 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_42_p0_addr) || ((1'b0) !== bank_42_p0_we) || ((1'b0) && (((1'sd0) !== bank_42_p0_wdata))))) | ((bank42_reset_p0_en) && (((bank42_reset_p0_addr) !== bank_42_p0_addr) || ((1'b1) !== bank_42_p0_we) || ((1'b1) && (((1'd0) !== bank_42_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s143_bank42_en) && (((memory_commands_blk12000001_c4_s143_bank42_addr) !== bank_42_p0_addr) || ((1'b1) !== bank_42_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s143_wdata) !== bank_42_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 42 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_46_p0_addr) || ((1'b0) !== bank_46_p0_we) || ((1'b0) && (((1'sd0) !== bank_46_p0_wdata))))) | ((bank46_reset_p0_en) && (((bank46_reset_p0_addr) !== bank_46_p0_addr) || ((1'b1) !== bank_46_p0_we) || ((1'b1) && (((1'd0) !== bank_46_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s144_bank46_en) && (((memory_commands_blk12000001_c4_s144_bank46_addr) !== bank_46_p0_addr) || ((1'b1) !== bank_46_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s144_wdata) !== bank_46_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 46 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_50_p0_addr) || ((1'b0) !== bank_50_p0_we) || ((1'b0) && (((1'sd0) !== bank_50_p0_wdata))))) | ((bank50_reset_p0_en) && (((bank50_reset_p0_addr) !== bank_50_p0_addr) || ((1'b1) !== bank_50_p0_we) || ((1'b1) && (((1'd0) !== bank_50_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s145_bank50_en) && (((memory_commands_blk12000001_c4_s145_bank50_addr) !== bank_50_p0_addr) || ((1'b1) !== bank_50_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s145_wdata) !== bank_50_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 50 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_54_p0_addr) || ((1'b0) !== bank_54_p0_we) || ((1'b0) && (((1'sd0) !== bank_54_p0_wdata))))) | ((bank54_reset_p0_en) && (((bank54_reset_p0_addr) !== bank_54_p0_addr) || ((1'b1) !== bank_54_p0_we) || ((1'b1) && (((1'd0) !== bank_54_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s146_bank54_en) && (((memory_commands_blk12000001_c4_s146_bank54_addr) !== bank_54_p0_addr) || ((1'b1) !== bank_54_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s146_wdata) !== bank_54_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 54 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_58_p0_addr) || ((1'b0) !== bank_58_p0_we) || ((1'b0) && (((1'sd0) !== bank_58_p0_wdata))))) | ((bank58_reset_p0_en) && (((bank58_reset_p0_addr) !== bank_58_p0_addr) || ((1'b1) !== bank_58_p0_we) || ((1'b1) && (((1'd0) !== bank_58_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s147_bank58_en) && (((memory_commands_blk12000001_c4_s147_bank58_addr) !== bank_58_p0_addr) || ((1'b1) !== bank_58_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s147_wdata) !== bank_58_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 58 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_62_p0_addr) || ((1'b0) !== bank_62_p0_we) || ((1'b0) && (((1'sd0) !== bank_62_p0_wdata))))) | ((bank62_reset_p0_en) && (((bank62_reset_p0_addr) !== bank_62_p0_addr) || ((1'b1) !== bank_62_p0_we) || ((1'b1) && (((1'd0) !== bank_62_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s148_bank62_en) && (((memory_commands_blk12000001_c4_s148_bank62_addr) !== bank_62_p0_addr) || ((1'b1) !== bank_62_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s148_wdata) !== bank_62_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 62 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_66_p0_addr) || ((1'b0) !== bank_66_p0_we) || ((1'b0) && (((1'sd0) !== bank_66_p0_wdata))))) | ((bank66_reset_p0_en) && (((bank66_reset_p0_addr) !== bank_66_p0_addr) || ((1'b1) !== bank_66_p0_we) || ((1'b1) && (((1'd0) !== bank_66_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s149_bank66_en) && (((memory_commands_blk12000001_c4_s149_bank66_addr) !== bank_66_p0_addr) || ((1'b1) !== bank_66_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s149_wdata) !== bank_66_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 66 port 0 received conflicting scheduled commands");
    if (rst_n && (((((((blk12000001_r0_live) && (blk12000001_commit[5])) && ((blk12000001_commit[5] & direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117))) && ((((lreg_b12000001_c4_s134_134) & 14'h3fff) !== bank_70_p0_addr) || ((1'b0) !== bank_70_p0_we) || ((1'b0) && (((1'sd0) !== bank_70_p0_wdata))))) | ((bank70_reset_p0_en) && (((bank70_reset_p0_addr) !== bank_70_p0_addr) || ((1'b1) !== bank_70_p0_we) || ((1'b1) && (((1'd0) !== bank_70_p0_wdata) || (('1) !== 1'd1))))))) | ((memory_commands_blk12000001_c4_s150_bank70_en) && (((memory_commands_blk12000001_c4_s150_bank70_addr) !== bank_70_p0_addr) || ((1'b1) !== bank_70_p0_we) || ((1'b1) && (((mem_store_b12000001_c4_s150_wdata) !== bank_70_p0_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 70 port 0 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk12000001_commit[1])) begin
    if (siderix_stream_store == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_store, $unsigned(stream_capture_b1_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_store, $unsigned(stream_capture_b1_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk12000001_commit[3] & direct_out_b12000001_c3_s5_use_e3_exclude_c3_s5))) begin
    if (siderix_stream_consumed == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_consumed, $unsigned(stream_capture_b1_c4_p2_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_consumed, $unsigned(stream_capture_b1_c4_p2_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk12000001_commit[4] & lreg_b12000001_c3_s7_7))) begin
    if (siderix_stream_replies == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_replies, $unsigned(stream_capture_b1_c4_p1_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_replies, $unsigned(stream_capture_b1_c4_p1_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk12000001_commit[5] & direct_out_b12000001_c5_s93_use_e5_exclude_c5_s93))) begin
    if (siderix_stream_elements == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_elements, $unsigned(stream_capture_b1_c7_p4_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_elements, $unsigned(stream_capture_b1_c7_p4_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk12000001_commit[5] & direct_out_b12000001_c5_s194_use_e5_exclude_c5_s194))) begin
    if (siderix_stream_consumed == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_consumed, $unsigned(stream_capture_b1_c5_p2_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_consumed, $unsigned(stream_capture_b1_c5_p2_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && ((blk12000001_commit[6] & direct_out_b12000001_c6_s49_use_e6_exclude_c6_s49))) begin
    if (siderix_stream_outcomes == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_outcomes, $unsigned(stream_capture_b1_c6_p3_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_outcomes, $unsigned(stream_capture_b1_c6_p3_offer_credit), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)

// Local completion-value write enables
wire [1:0] lreg_b12000001_c3_s15_15_wd = direct_out_b12000001_c3_s15_use_e3_exclude_c3_s15[3:2];
wire [7:0] lreg_b12000001_c4_s73_73_wd = direct_out_b12000001_c4_s73_use_e4_exclude_c4_s73[7:0];
wire lreg_b12000001_c4_s79_79_wd = direct_out_b12000001_c4_s79_use_e4_exclude_c4_s79[0];
wire [11:0] lreg_b12000001_c5_s35_35_wd = direct_out_b12000001_c5_s35_use_e5_exclude_c5_s35[11:0];
wire [11:0] lreg_b12000001_c5_s39_39_wd = direct_out_b12000001_c5_s39_use_e5_exclude_c5_s39[11:0];

always @(posedge clk) begin
    if (!scope_reset_n_q) begin
    end else begin
        if (blk12000001_r0_live) begin
        end
    end
end

always @(posedge clk) begin
    if (capture_b1_c1_s0_enable_source_issue) lreg_b12000001_c1_s0_0 <= stream_capture_b1_c1_p0_present;
    if (capture_b1_c2_s0_enable_source_issue) lreg_b12000001_c2_s0_0 <= pipeline_b1_v4293_g0_read_e2_w16s;
    if (capture_b1_c3_s0_enable_source_issue) lreg_b12000001_c3_s0_0 <= direct_out_b12000001_c3_s0_use_e3_exclude_c3_s0;
    if (capture_b1_c3_s1_enable_source_issue) lreg_b12000001_c3_s1_1 <= direct_out_b12000001_c3_s1_use_e3_exclude_c3_s1;
    if (capture_b1_c3_s2_enable_source_issue) lreg_b12000001_c3_s2_2 <= pipeline_b1_v4133_g0_read_e3_w1u;
    if (capture_b1_c3_s4_enable_source_issue) lreg_b12000001_c3_s4_4 <= direct_out_b12000001_c3_s4_use_e3_exclude_c3_s4;
    if (capture_b1_c3_s6_enable_source_issue) lreg_b12000001_c3_s6_6 <= direct_out_b12000001_c3_s6_use_e3_exclude_c3_s6;
    if (capture_b1_c3_s7_enable_source_issue) lreg_b12000001_c3_s7_7 <= direct_out_b12000001_c3_s7_use_e3_exclude_c3_s7;
    if (capture_b1_c3_s11_enable_source_issue) lreg_b12000001_c3_s11_11 <= direct_out_b12000001_c3_s11_use_e3_exclude_c3_s11;
    if (capture_b1_c3_s12_enable_source_issue) lreg_b12000001_c3_s12_12 <= direct_out_b12000001_c3_s12_use_e3_exclude_c3_s12;
    if (capture_b1_c3_s13_enable_source_issue) lreg_b12000001_c3_s13_13 <= direct_out_b12000001_c3_s13_use_e3_exclude_c3_s13;
    if (capture_b1_c3_s15_enable_source_issue) lreg_b12000001_c3_s15_15 <= lreg_b12000001_c3_s15_15_wd;
    if (capture_b1_c3_s56_enable_source_issue) lreg_b12000001_c3_s56_56 <= direct_out_b12000001_c3_s56_use_e3_exclude_c3_s56;
    if (capture_b1_c3_s58_enable_source_issue) lreg_b12000001_c3_s58_58 <= direct_out_b12000001_c3_s58_use_e3_exclude_c3_s58;
    if (capture_b1_c3_s59_enable_source_issue) lreg_b12000001_c3_s59_59 <= direct_out_b12000001_c3_s59_use_e3_exclude_c3_s59;
    if (capture_b1_c3_s61_enable_source_issue) lreg_b12000001_c3_s61_61 <= direct_out_b12000001_c3_s61_use_e3_exclude_c3_s61;
    if (capture_b1_c3_s71_enable_source_issue) lreg_b12000001_c3_s71_71 <= direct_out_b12000001_c3_s71_use_e3_exclude_c3_s71;
    if (capture_b1_c3_s72_enable_source_issue) lreg_b12000001_c3_s72_72 <= direct_out_b12000001_c3_s72_use_e3_exclude_c3_s72;
    if (capture_b1_c3_s85_enable_source_issue) lreg_b12000001_c3_s85_85 <= pipeline_b1_v4138_g0_read_e3_w30s;
    if (capture_b1_c3_s89_enable_source_issue) lreg_b12000001_c3_s89_89 <= direct_out_b12000001_c3_s89_use_e3_exclude_c3_s89;
    if (capture_b1_c3_s90_enable_source_issue) lreg_b12000001_c3_s90_90 <= direct_out_b12000001_c3_s90_use_e3_exclude_c3_s90;
    if (capture_b1_c3_s91_enable_source_issue) lreg_b12000001_c3_s91_91 <= direct_out_b12000001_c3_s91_use_e3_exclude_c3_s91;
    if (capture_b1_c3_s92_enable_source_issue) lreg_b12000001_c3_s92_92 <= direct_out_b12000001_c3_s92_use_e3_exclude_c3_s92;
    if (capture_b1_c4_s5_enable_source_issue) lreg_b12000001_c4_s5_5 <= direct_out_b12000001_c4_s5_use_e4_exclude_c4_s5;
    if (capture_b1_c4_s6_enable_source_issue) lreg_b12000001_c4_s6_6 <= direct_out_b12000001_c4_s6_use_e4_exclude_c4_s6;
    if (capture_b1_c4_s8_enable_source_issue) lreg_b12000001_c4_s8_8 <= direct_out_b12000001_c4_s8_use_e4_exclude_c4_s8;
    if (capture_b1_c4_s9_enable_source_issue) lreg_b12000001_c4_s9_9 <= direct_out_b12000001_c4_s9_use_e4_exclude_c4_s9;
    if (capture_b1_c4_s72_enable_source_issue) lreg_b12000001_c4_s72_72 <= direct_out_b12000001_c4_s72_use_e4_exclude_c4_s72;
    if (capture_b1_c4_s73_enable_source_issue) lreg_b12000001_c4_s73_73 <= lreg_b12000001_c4_s73_73_wd;
    if (capture_b1_c4_s77_enable_source_issue) lreg_b12000001_c4_s77_77 <= direct_out_b12000001_c4_s77_use_e4_exclude_c4_s77;
    if (capture_b1_c4_s78_enable_source_issue) lreg_b12000001_c4_s78_78 <= direct_out_b12000001_c4_s77_use_e4_exclude_c4_s77;
    if (capture_b1_c4_s79_enable_source_issue) lreg_b12000001_c4_s79_79 <= lreg_b12000001_c4_s79_79_wd;
    if (capture_b1_c4_s80_enable_source_issue) lreg_b12000001_c4_s80_80 <= direct_out_b12000001_c4_s80_use_e4_exclude_c4_s80;
    if (capture_b1_c4_s84_enable_source_issue) lreg_b12000001_c4_s84_84 <= direct_out_b12000001_c4_s84_use_e4_exclude_c4_s84;
    if (capture_b1_c4_s85_enable_source_issue) lreg_b12000001_c4_s85_85 <= direct_out_b12000001_c4_s85_use_e4_exclude_c4_s85;
    if (capture_b1_c4_s86_enable_source_issue) lreg_b12000001_c4_s86_86 <= direct_out_b12000001_c4_s86_use_e4_exclude_c4_s86;
    if (capture_b1_c4_s87_enable_source_issue) lreg_b12000001_c4_s87_87 <= direct_out_b12000001_c4_s87_use_e4_exclude_c4_s87;
    if (capture_b1_c4_s88_enable_source_issue) lreg_b12000001_c4_s88_88 <= direct_out_b12000001_c4_s88_use_e4_exclude_c4_s88;
    if (capture_b1_c4_s89_enable_source_issue) lreg_b12000001_c4_s89_89 <= direct_out_b12000001_c4_s89_use_e4_exclude_c4_s89;
    if (capture_b1_c4_s90_enable_source_issue) lreg_b12000001_c4_s90_90 <= direct_out_b12000001_c4_s90_use_e4_exclude_c4_s90;
    if (capture_b1_c4_s91_enable_source_issue) lreg_b12000001_c4_s91_91 <= direct_out_b12000001_c4_s91_use_e4_exclude_c4_s91;
    if (capture_b1_c4_s92_enable_source_issue) lreg_b12000001_c4_s92_92 <= direct_out_b12000001_c4_s92_use_e4_exclude_c4_s92;
    if (capture_b1_c4_s93_enable_source_issue) lreg_b12000001_c4_s93_93 <= direct_out_b12000001_c4_s93_use_e4_exclude_c4_s93;
    if (capture_b1_c4_s95_enable_source_issue) lreg_b12000001_c4_s95_95 <= direct_out_b12000001_c4_s95_use_e4_exclude_c4_s95;
    if (capture_b1_c4_s96_enable_source_issue) lreg_b12000001_c4_s96_96 <= direct_out_b12000001_c4_s96_use_e4_exclude_c4_s96;
    if (capture_b1_c4_s99_enable_source_issue) lreg_b12000001_c4_s99_99 <= direct_out_b12000001_c4_s99_use_e4_exclude_c4_s99;
    if (capture_b1_c4_s101_enable_source_issue) lreg_b12000001_c4_s101_101 <= direct_out_b12000001_c4_s101_use_e4_exclude_c4_s101;
    if (capture_b1_c4_s103_enable_source_issue) lreg_b12000001_c4_s103_103 <= direct_out_b12000001_c4_s103_use_e4_exclude_c4_s103;
    if (capture_b1_c4_s104_enable_source_issue) lreg_b12000001_c4_s104_104 <= direct_out_b12000001_c4_s104_use_e4_exclude_c4_s104;
    if (capture_b1_c4_s105_enable_source_issue) lreg_b12000001_c4_s105_105 <= direct_out_b12000001_c4_s67_use_e4_exclude_c4_s67;
    if (capture_b1_c4_s108_enable_source_issue) lreg_b12000001_c4_s108_108 <= direct_out_b12000001_c4_s108_use_e4_exclude_c4_s108;
    if (capture_b1_c4_s111_enable_source_issue) lreg_b12000001_c4_s111_111 <= direct_out_b12000001_c4_s111_use_e4_exclude_c4_s111;
    if (capture_b1_c4_s120_enable_source_issue) lreg_b12000001_c4_s120_120 <= direct_out_b12000001_c4_s120_use_e4_exclude_c4_s120;
    if (capture_b1_c4_s133_enable_source_issue) lreg_b12000001_c4_s133_133 <= direct_out_b12000001_c4_s133_use_e4_exclude_c4_s133;
    if (capture_b1_c4_s134_enable_source_issue) lreg_b12000001_c4_s134_134 <= direct_out_b12000001_c4_s134_use_e4_exclude_c4_s134;
    if (capture_b1_c4_s137_enable_source_issue) lreg_b12000001_c4_s137_137 <= direct_out_b12000001_c4_s137_use_e4_exclude_c4_s137;
    if (capture_b1_c5_s18_enable_source_issue) lreg_b12000001_c5_s18_18 <= direct_out_b12000001_c5_s18_use_e5_exclude_c5_s18;
    if (capture_b1_c5_s19_enable_source_issue) lreg_b12000001_c5_s19_19 <= direct_out_b12000001_c5_s19_use_e5_exclude_c5_s19;
    if (capture_b1_c5_s26_enable_source_issue) lreg_b12000001_c5_s26_26 <= direct_out_b12000001_c5_s26_use_e5_exclude_c5_s26;
    if (capture_b1_c5_s31_enable_source_issue) lreg_b12000001_c5_s31_31 <= direct_out_b12000001_c5_s31_use_e5_exclude_c5_s31;
    if (capture_b1_c5_s35_enable_source_issue) lreg_b12000001_c5_s35_35 <= lreg_b12000001_c5_s35_35_wd;
    if (capture_b1_c5_s36_enable_source_issue) lreg_b12000001_c5_s36_36 <= direct_out_b12000001_c5_s36_use_e5_exclude_c5_s36;
    if (capture_b1_c5_s37_enable_source_issue) lreg_b12000001_c5_s37_37 <= direct_out_b12000001_c5_s37_use_e5_exclude_c5_s37;
    if (capture_b1_c5_s39_enable_source_issue) lreg_b12000001_c5_s39_39 <= lreg_b12000001_c5_s39_39_wd;
    if (capture_b1_c5_s90_enable_source_issue) lreg_b12000001_c5_s90_90 <= direct_out_b12000001_c5_s90_use_e5_exclude_c5_s90;
    if (capture_b1_c5_s91_enable_source_issue) lreg_b12000001_c5_s91_91 <= direct_out_b12000001_c5_s90_use_e5_exclude_c5_s90;
    if (capture_b1_c5_s101_enable_source_issue) lreg_b12000001_c5_s101_101 <= direct_out_b12000001_c5_s101_use_e5_exclude_c5_s101;
    if (capture_b1_c5_s104_enable_source_issue) lreg_b12000001_c5_s104_104 <= direct_out_b12000001_c5_s104_use_e5_exclude_c5_s104;
    if (capture_b1_c5_s110_enable_source_issue) lreg_b12000001_c5_s110_110 <= direct_out_b12000001_c5_s110_use_e5_exclude_c5_s110;
    if (capture_b1_c5_s117_enable_source_issue) lreg_b12000001_c5_s117_117 <= direct_out_b12000001_c5_s117_use_e5_exclude_c5_s117;
    if (capture_b1_c5_s121_enable_source_issue) lreg_b12000001_c5_s121_121 <= direct_out_b12000001_c5_s121_use_e5_exclude_c5_s121;
    if (capture_b1_c5_s126_enable_source_issue) lreg_b12000001_c5_s126_126 <= direct_out_b12000001_c5_s126_use_e5_exclude_c5_s126;
    if (capture_b1_c5_s129_enable_source_issue) lreg_b12000001_c5_s129_129 <= direct_out_b12000001_c5_s129_use_e5_exclude_c5_s129;
    if (capture_b1_c5_s138_enable_source_issue) lreg_b12000001_c5_s138_138 <= direct_out_b12000001_c5_s138_use_e5_exclude_c5_s138;
    if (capture_b1_c5_s140_enable_source_issue) lreg_b12000001_c5_s140_140 <= direct_out_b12000001_c5_s140_use_e5_exclude_c5_s140;
    if (capture_b1_c5_s144_enable_source_issue) lreg_b12000001_c5_s144_144 <= direct_out_b12000001_c5_s144_use_e5_exclude_c5_s144;
    if (capture_b1_c5_s146_enable_source_issue) lreg_b12000001_c5_s146_146 <= direct_out_b12000001_c5_s146_use_e5_exclude_c5_s146;
    if (capture_b1_c5_s150_enable_source_issue) lreg_b12000001_c5_s150_150 <= direct_out_b12000001_c5_s150_use_e5_exclude_c5_s150;
    if (capture_b1_c5_s153_enable_source_issue) lreg_b12000001_c5_s153_153 <= direct_out_b12000001_c5_s153_use_e5_exclude_c5_s153;
    if (capture_b1_c5_s160_enable_source_issue) lreg_b12000001_c5_s160_160 <= direct_out_b12000001_c5_s160_use_e5_exclude_c5_s160;
    if (capture_b1_c5_s167_enable_source_issue) lreg_b12000001_c5_s167_167 <= direct_out_b12000001_c5_s167_use_e5_exclude_c5_s167;
    if (capture_b1_c5_s168_enable_source_issue) lreg_b12000001_c5_s168_168 <= direct_out_b12000001_c5_s168_use_e5_exclude_c5_s168;
    if (capture_b1_c5_s170_enable_source_issue) lreg_b12000001_c5_s170_170 <= direct_out_b12000001_c5_s170_use_e5_exclude_c5_s170;
    if (capture_b1_c5_s171_enable_source_issue) lreg_b12000001_c5_s171_171 <= direct_out_b12000001_c5_s171_use_e5_exclude_c5_s171;
    if (capture_b1_c5_s175_enable_source_issue) lreg_b12000001_c5_s175_175 <= direct_out_b12000001_c5_s175_use_e5_exclude_c5_s175;
    if (capture_b1_c5_s179_enable_source_issue) lreg_b12000001_c5_s179_179 <= direct_out_b12000001_c5_s179_use_e5_exclude_c5_s179;
    if (capture_b1_c5_s183_enable_source_issue) lreg_b12000001_c5_s183_183 <= direct_out_b12000001_c5_s183_use_e5_exclude_c5_s183;
    if (capture_b1_c5_s186_enable_source_issue) lreg_b12000001_c5_s186_186 <= direct_out_b12000001_c5_s186_use_e5_exclude_c5_s186;
    if (capture_b1_c5_s191_enable_source_issue) lreg_b12000001_c5_s191_191 <= direct_out_b12000001_c5_s191_use_e5_exclude_c5_s191;
    if (capture_b1_c5_s195_enable_source_issue) lreg_b12000001_c5_s195_195 <= direct_out_b12000001_c5_s195_use_e5_exclude_c5_s195;
    if (capture_b1_c5_s219_enable_source_issue) lreg_b12000001_c5_s219_219 <= direct_out_b12000001_c5_s219_use_e5_exclude_c5_s219;
    if (capture_b1_c5_s222_enable_source_issue) lreg_b12000001_c5_s222_222 <= direct_out_b12000001_c5_s222_use_e5_exclude_c5_s222;
    if (capture_b1_c5_s226_enable_source_issue) lreg_b12000001_c5_s226_226 <= direct_out_b12000001_c5_s226_use_e5_exclude_c5_s226;
    if (capture_b1_c5_s233_enable_source_issue) lreg_b12000001_c5_s233_233 <= direct_out_b12000001_c5_s233_use_e5_exclude_c5_s233;
    if (capture_b1_c5_s236_enable_source_issue) lreg_b12000001_c5_s236_236 <= direct_out_b12000001_c5_s236_use_e5_exclude_c5_s236;
    if (capture_b1_c5_s342_enable_source_issue) lreg_b12000001_c5_s342_342 <= direct_out_b12000001_c5_s342_use_e5_exclude_c5_s342;
    if (capture_b1_c5_s344_enable_source_physical0_valid) lreg_b12000001_c5_s344_344 <= direct_out_b12000001_c5_s344_use_e6_exclude_c5_s344;
    if (capture_b1_c5_s345_enable_source_physical0_valid) lreg_b12000001_c5_s345_345 <= direct_out_b12000001_c5_s345_use_e6_exclude_c5_s345;
    if (capture_b1_c5_s346_enable_source_physical0_valid) lreg_b12000001_c5_s346_346 <= direct_out_b12000001_c5_s346_use_e6_exclude_c5_s346;
    if (capture_b1_c5_s347_enable_source_physical0_valid) lreg_b12000001_c5_s347_347 <= direct_out_b12000001_c5_s347_use_e6_exclude_c5_s347;
    if (capture_b1_c6_s98_enable_source_issue) lreg_b12000001_c6_s98_98 <= direct_out_b12000001_c6_s98_use_e6_exclude_c6_s98;
    if (capture_b1_c6_s99_enable_source_issue) lreg_b12000001_c6_s99_99 <= direct_out_b12000001_c6_s99_use_e6_exclude_c6_s99;
    if (capture_b1_c6_s100_enable_source_issue) lreg_b12000001_c6_s100_100 <= direct_out_b12000001_c6_s100_use_e6_exclude_c6_s100;
    if (capture_b1_c6_s101_enable_source_issue) lreg_b12000001_c6_s101_101 <= direct_out_b12000001_c6_s101_use_e6_exclude_c6_s101;
    if (capture_b1_c6_s106_enable_source_issue) lreg_b12000001_c6_s106_106 <= direct_out_b12000001_c6_s106_use_e6_exclude_c6_s106;
    if (capture_b1_c6_s107_enable_source_issue) lreg_b12000001_c6_s107_107 <= direct_out_b12000001_c6_s107_use_e6_exclude_c6_s107;
    if (capture_b1_c6_s108_enable_source_issue) lreg_b12000001_c6_s108_108 <= direct_out_b12000001_c6_s108_use_e6_exclude_c6_s108;
    if (capture_b1_c6_s109_enable_source_issue) lreg_b12000001_c6_s109_109 <= direct_out_b12000001_c6_s109_use_e6_exclude_c6_s109;
end

    assign control_pin_reset_ready = reset_ready;
endmodule
