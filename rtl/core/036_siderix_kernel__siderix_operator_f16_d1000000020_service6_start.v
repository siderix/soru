// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f16_d1000000020_service6_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    input [31:0] in_param_0,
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
    output [31:0] stream_pin_endpoint0_field10,
    output [31:0] stream_pin_endpoint0_field11,
    output [31:0] stream_pin_endpoint0_field12,
    output [31:0] stream_pin_endpoint0_field13,
    output [31:0] stream_pin_endpoint0_field14,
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
    input [31:0] stream_pin_endpoint0_ingress10,
    input [31:0] stream_pin_endpoint0_ingress11,
    input [31:0] stream_pin_endpoint0_ingress12,
    input [31:0] stream_pin_endpoint0_ingress13,
    input [31:0] stream_pin_endpoint0_ingress14,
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
    output stream_pin_endpoint3_available,
    output stream_pin_endpoint3_handshake,
    output stream_pin_endpoint3_consume,
    output stream_pin_endpoint3_drained,
    output stream_pin_endpoint3_valid,
    output stream_pin_endpoint3_ready,
    input stream_pin_endpoint3_peer,
    output [7:0] stream_pin_endpoint3_field0,
    input [7:0] stream_pin_endpoint3_ingress0,
    output stream_pin_endpoint4_available,
    output stream_pin_endpoint4_handshake,
    output stream_pin_endpoint4_consume,
    output stream_pin_endpoint4_drained,
    output stream_pin_endpoint4_valid,
    output stream_pin_endpoint4_ready,
    input stream_pin_endpoint4_peer,
    output [7:0] stream_pin_endpoint4_field0,
    input [7:0] stream_pin_endpoint4_ingress0,
    output stream_pin_endpoint17_available,
    output stream_pin_endpoint17_handshake,
    output stream_pin_endpoint17_consume,
    output stream_pin_endpoint17_drained,
    output stream_pin_endpoint17_valid,
    output stream_pin_endpoint17_ready,
    input stream_pin_endpoint17_peer,
    output [7:0] stream_pin_endpoint17_field0,
    input [7:0] stream_pin_endpoint17_ingress0,
    output stream_pin_endpoint19_available,
    output stream_pin_endpoint19_handshake,
    output stream_pin_endpoint19_consume,
    output stream_pin_endpoint19_drained,
    output stream_pin_endpoint19_valid,
    output stream_pin_endpoint19_ready,
    input stream_pin_endpoint19_peer,
    output [7:0] stream_pin_endpoint19_field0,
    input [7:0] stream_pin_endpoint19_ingress0,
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
    output [7:0] stream_pin_endpoint9_field0,
    input stream_pin_endpoint10_available,
    input stream_pin_endpoint10_handshake,
    output stream_pin_endpoint10_consume,
    input stream_pin_endpoint10_drained,
    input stream_pin_endpoint10_valid,
    output stream_pin_endpoint10_ready,
    output stream_pin_endpoint10_reserved,
    output stream_pin_endpoint10_quota,
    output stream_pin_endpoint10_enqueue,
    output stream_pin_endpoint10_release,
    output stream_pin_endpoint10_publication,
    input stream_pin_endpoint10_offer_credit,
    output [7:0] stream_pin_endpoint10_field0,
    input stream_pin_endpoint11_available,
    input stream_pin_endpoint11_handshake,
    output stream_pin_endpoint11_consume,
    input stream_pin_endpoint11_drained,
    input stream_pin_endpoint11_valid,
    output stream_pin_endpoint11_ready,
    output stream_pin_endpoint11_reserved,
    output stream_pin_endpoint11_quota,
    output stream_pin_endpoint11_enqueue,
    output stream_pin_endpoint11_release,
    output stream_pin_endpoint11_publication,
    input stream_pin_endpoint11_offer_credit,
    output [7:0] stream_pin_endpoint11_field0,
    input stream_pin_endpoint12_available,
    input stream_pin_endpoint12_handshake,
    output stream_pin_endpoint12_consume,
    input stream_pin_endpoint12_drained,
    input stream_pin_endpoint12_valid,
    output stream_pin_endpoint12_ready,
    output stream_pin_endpoint12_reserved,
    output stream_pin_endpoint12_quota,
    output stream_pin_endpoint12_enqueue,
    output stream_pin_endpoint12_release,
    output stream_pin_endpoint12_publication,
    input stream_pin_endpoint12_offer_credit,
    output [7:0] stream_pin_endpoint12_field0,
    input stream_pin_endpoint13_available,
    input stream_pin_endpoint13_handshake,
    output stream_pin_endpoint13_consume,
    input stream_pin_endpoint13_drained,
    input stream_pin_endpoint13_valid,
    output stream_pin_endpoint13_ready,
    output stream_pin_endpoint13_reserved,
    output stream_pin_endpoint13_quota,
    output stream_pin_endpoint13_enqueue,
    output stream_pin_endpoint13_release,
    output stream_pin_endpoint13_publication,
    input stream_pin_endpoint13_offer_credit,
    output [7:0] stream_pin_endpoint13_field0,
    input stream_pin_endpoint14_available,
    input stream_pin_endpoint14_handshake,
    output stream_pin_endpoint14_consume,
    input stream_pin_endpoint14_drained,
    input stream_pin_endpoint14_valid,
    output stream_pin_endpoint14_ready,
    output stream_pin_endpoint14_reserved,
    output stream_pin_endpoint14_quota,
    output stream_pin_endpoint14_enqueue,
    output stream_pin_endpoint14_release,
    output stream_pin_endpoint14_publication,
    input stream_pin_endpoint14_offer_credit,
    output [7:0] stream_pin_endpoint14_field0,
    input stream_pin_endpoint15_available,
    input stream_pin_endpoint15_handshake,
    output stream_pin_endpoint15_consume,
    input stream_pin_endpoint15_drained,
    input stream_pin_endpoint15_valid,
    output stream_pin_endpoint15_ready,
    output stream_pin_endpoint15_reserved,
    output stream_pin_endpoint15_quota,
    output stream_pin_endpoint15_enqueue,
    output stream_pin_endpoint15_release,
    output stream_pin_endpoint15_publication,
    input stream_pin_endpoint15_offer_credit,
    output [7:0] stream_pin_endpoint15_field0,
    input stream_pin_endpoint16_available,
    input stream_pin_endpoint16_handshake,
    output stream_pin_endpoint16_consume,
    input stream_pin_endpoint16_drained,
    input stream_pin_endpoint16_valid,
    output stream_pin_endpoint16_ready,
    output stream_pin_endpoint16_reserved,
    output stream_pin_endpoint16_quota,
    output stream_pin_endpoint16_enqueue,
    output stream_pin_endpoint16_release,
    output stream_pin_endpoint16_publication,
    input stream_pin_endpoint16_offer_credit,
    output [31:0] stream_pin_endpoint16_field0,
    output [31:0] stream_pin_endpoint16_field1,
    output [31:0] stream_pin_endpoint16_field2,
    output [31:0] stream_pin_endpoint16_field3,
    output [31:0] stream_pin_endpoint16_field4,
    output [31:0] stream_pin_endpoint16_field5,
    output [31:0] stream_pin_endpoint16_field6,
    output [31:0] stream_pin_endpoint16_field7,
    output [31:0] stream_pin_endpoint16_field8,
    output [31:0] stream_pin_endpoint16_field9,
    output [31:0] stream_pin_endpoint16_field10,
    output [31:0] stream_pin_endpoint16_field11,
    input stream_pin_endpoint18_available,
    input stream_pin_endpoint18_handshake,
    output stream_pin_endpoint18_consume,
    input stream_pin_endpoint18_drained,
    input stream_pin_endpoint18_valid,
    output stream_pin_endpoint18_ready,
    output stream_pin_endpoint18_reserved,
    output stream_pin_endpoint18_quota,
    output stream_pin_endpoint18_enqueue,
    output stream_pin_endpoint18_release,
    output stream_pin_endpoint18_publication,
    input stream_pin_endpoint18_offer_credit,
    output [7:0] stream_pin_endpoint18_field0,
    input stream_pin_endpoint20_available,
    input stream_pin_endpoint20_handshake,
    output stream_pin_endpoint20_consume,
    input stream_pin_endpoint20_drained,
    input stream_pin_endpoint20_valid,
    output stream_pin_endpoint20_ready,
    output stream_pin_endpoint20_reserved,
    output stream_pin_endpoint20_quota,
    output stream_pin_endpoint20_enqueue,
    output stream_pin_endpoint20_release,
    output stream_pin_endpoint20_publication,
    input stream_pin_endpoint20_offer_credit,
    output [7:0] stream_pin_endpoint20_field0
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
    string siderix_stream_notices0;
    string siderix_stream_notices1;
    string siderix_stream_notices_ps;
    string siderix_stream_fences0;
    string siderix_stream_fences1;
    string siderix_stream_commands0;
    string siderix_stream_commands1;
    string siderix_stream_commands_ps;
    string siderix_stream_start00;
    string siderix_stream_start01;
    string siderix_stream_start10;
    string siderix_stream_start11;
    string siderix_stream_start_ps0;
    string siderix_stream_start_ps1;
    string siderix_stream_applied0;
    string siderix_stream_applied1;
    string siderix_stream_selected;
    string siderix_stream_tail_waiting;
    string siderix_stream_tail_granted;
    string siderix_stream_committed;
    string siderix_stream_events;
    `endif
    // M14 kernel interface contract:
//   param `notices0` (in, stream [480b, 15 field(s), 60B storage], axis, data=480b) → stream `notices0`
//   param `notices1` (in, stream [480b, 15 field(s), 60B storage], axis, data=480b) → stream `notices1`
//   param `notices_ps` (in, stream [480b, 15 field(s), 60B storage], axis, data=480b) → stream `notices_ps`
//   param `fences0` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `fences0`
//   param `fences1` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `fences1`
//   param `commands0` (out, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `commands0`
//   param `commands1` (out, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `commands1`
//   param `commands_ps` (out, stream [32b, 1 field(s), 4B storage], axis, data=32b) → stream `commands_ps`
//   param `start00` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `start00`
//   param `start01` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `start01`
//   param `start10` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `start10`
//   param `start11` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `start11`
//   param `start_ps0` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `start_ps0`
//   param `start_ps1` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `start_ps1`
//   param `applied0` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `applied0`
//   param `applied1` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `applied1`
//   param `selected` (out, stream [384b, 12 field(s), 48B storage], axis, data=384b) → stream `selected`
//   param `tail_waiting` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `tail_waiting`
//   param `tail_granted` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `tail_granted`
//   param `committed` (in, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `committed`
//   param `events` (out, stream [8b, 1 field(s), 1B storage], axis, data=8b) → stream `events`
//   param `time_count` (in, scalar [32 bits], axilite subordinate id=`control`, offset=0x18 (stub))
//   control: ap_ctrl on axilite_subordinate (M14 stub: direct ports)

reg launch_seen_q = 1'd0;
reg blk26000000_r0_token_q = 1'd0;
reg blk26000001_r0_token_q = 1'd0;
reg blk26000002_r0_token_q = 1'd0;
reg blk26000003_r0_token_q = 1'd0;
reg blk26000004_r0_token_q = 1'd0;
reg blk26000005_r0_token_q = 1'd0;
reg blk26000006_r0_token_q = 1'd0;
reg blk26000007_r0_token_q = 1'd0;
reg blk26000008_r0_token_q = 1'd0;
reg blk26000010_r0_token_q = 1'd0;
reg blk26000012_r0_token_q = 1'd0;
reg blk26000014_r0_token_q = 1'd0;
reg blk26000015_r0_token_q = 1'd0;
reg blk26000017_r0_token_q = 1'd0;
reg blk26000020_r0_token_q = 1'd0;
reg blk26000021_r0_token_q = 1'd0;
reg blk26000023_r0_token_q = 1'd0;
reg blk26000024_r0_token_q = 1'd0;
reg blk26000025_r0_token_q = 1'd0;
reg blk26000026_r0_token_q = 1'd0;
reg blk26000028_r0_token_q = 1'd0;
reg blk26000029_r0_token_q = 1'd0;
reg blk26000030_r0_token_q = 1'd0;
reg blk26000033_r0_token_q = 1'd0;
reg blk26000034_r0_token_q = 1'd0;
reg blk26000035_r0_first_q = 1'd1;
reg blk26000035_r0_token_q = 1'd0;
reg blk26000038_r0_token_q = 1'd0;
reg blk26000039_r0_token_q = 1'd0;
reg blk26000040_r0_token_q = 1'd0;
reg blk26000042_r0_token_q = 1'd0;
reg blk26000043_r0_token_q = 1'd0;
reg blk26000045_r0_token_q = 1'd0;
reg blk26000046_r0_token_q = 1'd0;
reg blk26000047_r0_token_q = 1'd0;
reg blk26000048_r0_token_q = 1'd0;
reg blk26000049_r0_token_q = 1'd0;
reg blk26000050_r0_token_q = 1'd0;
reg blk26000051_r0_token_q = 1'd0;
reg blk26000052_r0_token_q = 1'd0;
reg blk26000053_r0_token_q = 1'd0;
reg blk26000054_r0_first_q = 1'd1;
reg blk26000054_r0_token_q = 1'd0;
reg blk26000055_r0_token_q = 1'd0;
reg blk26000056_r0_first_q = 1'd1;
reg blk26000056_r0_token_q = 1'd0;
reg blk26000057_r0_token_q = 1'd0;
reg blk26000060_r0_token_q = 1'd0;
reg blk26000062_r0_token_q = 1'd0;
reg blk26000063_r0_token_q = 1'd0;
reg blk26000064_r0_token_q = 1'd0;
reg blk26000065_r0_token_q = 1'd0;
reg blk26000066_r0_token_q = 1'd0;
reg blk26000068_r0_token_q = 1'd0;
reg blk26000069_r0_token_q = 1'd0;
reg blk26000070_r0_token_q = 1'd0;
reg blk26000071_r0_token_q = 1'd0;
reg blk26000072_r0_token_q = 1'd0;
reg blk26000076_r0_token_q = 1'd0;
reg blk26000078_r0_token_q = 1'd0;
reg blk26000079_r0_token_q = 1'd0;
reg blk26000080_r0_token_q = 1'd0;
reg blk26000081_r0_token_q = 1'd0;
reg blk26000082_r0_token_q = 1'd0;
reg blk26000083_r0_token_q = 1'd0;
reg blk26000084_r0_token_q = 1'd0;
reg blk26000085_r0_token_q = 1'd0;
reg blk26000086_r0_token_q = 1'd0;
reg blk26000087_r0_token_q = 1'd0;
reg blk26000088_r0_token_q = 1'd0;
reg blk26000089_r0_token_q = 1'd0;
reg blk26000090_r0_token_q = 1'd0;
reg blk26000091_r0_token_q = 1'd0;
reg blk26000092_r0_token_q = 1'd0;
reg blk26000094_r0_token_q = 1'd0;
reg blk26000095_r0_token_q = 1'd0;
reg blk26000096_r0_token_q = 1'd0;
reg blk26000097_r0_token_q = 1'd0;
reg blk26000098_r0_token_q = 1'd0;
reg blk26000099_r0_token_q = 1'd0;
reg blk26000100_r0_token_q = 1'd0;
reg blk26000101_r0_token_q = 1'd0;
reg blk26000102_r0_token_q = 1'd0;
reg blk26000103_r0_token_q = 1'd0;
reg blk26000104_r0_token_q = 1'd0;
reg blk26000106_r0_token_q = 1'd0;
reg blk26000107_r0_token_q = 1'd0;
reg blk26000108_r0_token_q = 1'd0;
reg blk26000109_r0_token_q = 1'd0;
reg blk26000110_r0_token_q = 1'd0;
reg blk26000111_r0_token_q = 1'd0;
reg blk26000112_r0_token_q = 1'd0;
reg blk26000113_r0_token_q = 1'd0;
reg blk26000114_r0_token_q = 1'd0;
reg blk26000115_r0_token_q = 1'd0;
reg blk26000117_r0_token_q = 1'd0;
reg blk26000119_r0_token_q = 1'd0;
reg blk26000120_r0_token_q = 1'd0;
reg blk26000122_r0_token_q = 1'd0;
reg blk26000123_r0_token_q = 1'd0;
reg blk26000124_r0_token_q = 1'd0;
reg blk26000125_r0_token_q = 1'd0;
reg blk26000127_r0_token_q = 1'd0;
reg blk26000128_r0_token_q = 1'd0;
reg blk26000129_r0_token_q = 1'd0;
reg blk26000130_r0_token_q = 1'd0;
reg blk26000131_r0_token_q = 1'd0;
reg blk26000132_r0_token_q = 1'd0;
reg blk26000134_r0_token_q = 1'd0;
reg blk26000135_r0_token_q = 1'd0;
reg blk26000136_r0_token_q = 1'd0;
reg blk26000137_r0_token_q = 1'd0;
reg stream_capture_b1_c1_p0_full_r0 = 1'd0;
reg input_capture_p0_owner_q = 1'd0;
reg endpoint0_ready_q = 1'd0;
reg stream_capture_b123_c1_p1_full_r0 = 1'd0;
reg input_capture_p1_owner_q = 1'd0;
reg endpoint1_ready_q = 1'd0;
reg stream_capture_b130_c1_p2_full_r0 = 1'd0;
reg input_capture_p2_owner_q = 1'd0;
reg endpoint2_ready_q = 1'd0;
reg stream_capture_b92_c1_p3_full_r0 = 1'd0;
reg input_capture_p3_owner_q = 1'd0;
reg endpoint3_ready_q = 1'd0;
reg stream_capture_b104_c1_p4_full_r0 = 1'd0;
reg input_capture_p4_owner_q = 1'd0;
reg endpoint4_ready_q = 1'd0;
reg stream_capture_b8_c1_p17_full_r0 = 1'd0;
reg input_capture_p17_owner_q = 1'd0;
reg endpoint17_ready_q = 1'd0;
reg stream_capture_b15_c1_p19_full_r0 = 1'd0;
reg input_capture_p19_owner_q = 1'd0;
reg endpoint19_ready_q = 1'd0;
reg [1:0] scalar_stage_r0 = 2'd0;
wire blk26000000_r0_live = blk26000000_r0_token_q;
wire [1:0] blk26000000_commit = {1'd0, blk26000000_r0_live};
wire blk26000001_r0_live = blk26000001_r0_token_q;
wire blk26000001_r0_c0_active = (blk26000001_r0_live & (!(|scalar_stage_r0)));
wire blk26000001_r0_c1_active = (blk26000001_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk26000001_r0_c2_active = (blk26000001_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk26000001_r0_c3_active = (blk26000001_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [3:0] blk26000001_commit = {blk26000001_r0_c3_active, blk26000001_r0_c2_active, blk26000001_r0_c1_active, blk26000001_r0_c0_active};
wire blk26000001_c2_branch_use_e2;
wire blk26000002_r0_live = blk26000002_r0_token_q;
wire [1:0] blk26000002_commit = {1'd0, blk26000002_r0_live};
wire [31:0] direct_out_b26000002_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b26000002_c0_s1_use_e0_exclude_c0_s1 = $unsigned($signed(direct_out_b26000002_c0_s0_use_e0_exclude_c0_s0) >>> 24);
wire direct_out_b26000002_c0_s2_use_e0_exclude_c0_s2 = ($signed(32'd1) < $signed({{24{(($signed(direct_out_b26000002_c0_s1_use_e0_exclude_c0_s1) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000002_c0_s1_use_e0_exclude_c0_s1}));
wire blk26000003_r0_live = blk26000003_r0_token_q;
wire direct_out_b26000003_c0_s0_use_e0_exclude_c0_s0;
wire blk26000004_r0_live = blk26000004_r0_token_q;
wire direct_out_b26000004_c0_s0_use_e0_exclude_c0_s0;
wire blk26000005_r0_live = blk26000005_r0_token_q;
wire direct_out_b26000005_c0_s0_use_e0_exclude_c0_s0;
wire blk26000006_r0_live = blk26000006_r0_token_q;
wire direct_out_b26000006_c0_s0_use_e0_exclude_c0_s0;
wire blk26000007_r0_live = blk26000007_r0_token_q;
wire direct_out_b26000007_c0_s0_use_e0_exclude_c0_s0;
wire blk26000008_r0_live = blk26000008_r0_token_q;
wire blk26000008_r0_c0_active = (blk26000008_r0_live & (!scalar_stage_r0[0]));
wire blk26000008_r0_c1_active = (blk26000008_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk26000008_r0_c2_active = (blk26000008_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk26000008_commit = {blk26000008_r0_c2_active, blk26000008_r0_c1_active, blk26000008_r0_c0_active};
wire blk26000010_r0_live = blk26000010_r0_token_q;
wire [1:0] blk26000010_commit = {1'd0, blk26000010_r0_live};
wire direct_out_b26000010_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint20_offer_credit);
wire blk26000010_c0_branch_use_e0 = (!direct_out_b26000010_c0_s2_use_e0_exclude_c0_s2);
wire blk26000012_r0_live = blk26000012_r0_token_q;
wire [1:0] blk26000012_commit = {1'd0, blk26000012_r0_live};
wire direct_out_b26000012_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint18_offer_credit);
wire blk26000012_c0_branch_use_e0 = (!direct_out_b26000012_c0_s2_use_e0_exclude_c0_s2);
wire blk26000014_r0_live = blk26000014_r0_token_q;
wire blk26000014_r0_c0_commit = (blk26000014_r0_live & stream_pin_endpoint18_available);
wire blk26000015_r0_live = blk26000015_r0_token_q;
wire blk26000015_r0_c0_active = (blk26000015_r0_live & (!scalar_stage_r0[0]));
wire blk26000015_r0_c1_active = (blk26000015_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk26000015_r0_c2_active = (blk26000015_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk26000015_commit = {blk26000015_r0_c2_active, blk26000015_r0_c1_active, blk26000015_r0_c0_active};
wire blk26000017_r0_live = blk26000017_r0_token_q;
wire [1:0] blk26000017_commit = {1'd0, blk26000017_r0_live};
wire blk26000017_c0_branch_0f_use_e0;
wire blk26000020_r0_live = blk26000020_r0_token_q;
wire blk26000020_r0_c0_active = (blk26000020_r0_live & (!scalar_stage_r0[0]));
wire blk26000020_r0_c1_active = (blk26000020_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk26000020_r0_c2_active = (blk26000020_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk26000020_commit = {blk26000020_r0_c2_active, blk26000020_r0_c1_active, blk26000020_r0_c0_active};
wire direct_out_b26000020_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b26000020_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b26000020_c0_s0_use_e0_exclude_c0_s0 ? 7'd72 : 7'd0);
wire direct_out_b26000020_c0_s2_use_e0_exclude_c0_s2;
wire [7:0] direct_out_b26000020_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b26000020_c0_s2_use_e0_exclude_c0_s2 ? 8'd144 : {{1{1'b0}}, direct_out_b26000020_c0_s1_use_e0_exclude_c0_s1});
wire [7:0] direct_out_b26000020_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b26000020_c0_s3_use_e0_exclude_c0_s3 + 8'd8);
wire [7:0] direct_out_b26000020_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b26000020_c0_s3_use_e0_exclude_c0_s3 + 8'd9);
wire [31:0] direct_out_b26000020_c0_s11_use_e0_exclude_c0_s11;
wire [7:0] direct_out_b26000020_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b26000020_c0_s3_use_e0_exclude_c0_s3 + 8'd10);
wire [23:0] direct_out_b26000020_c0_s15_use_e0_exclude_c0_s15;
wire [31:0] direct_out_b26000020_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b26000020_c0_s11_use_e0_exclude_c0_s11 | {{8{1'b0}}, direct_out_b26000020_c0_s15_use_e0_exclude_c0_s15});
wire [7:0] direct_out_b26000020_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b26000020_c0_s3_use_e0_exclude_c0_s3 + 8'd11);
wire [31:0] direct_out_b26000020_c0_s20_use_e0_exclude_c0_s20;
wire [31:0] direct_out_b26000020_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b26000020_c0_s16_use_e0_exclude_c0_s16 | direct_out_b26000020_c0_s20_use_e0_exclude_c0_s20);
wire direct_out_b26000020_c0_s22_use_e0_exclude_c0_s22 = ($unsigned(direct_out_b26000020_c0_s21_use_e0_exclude_c0_s21) == $unsigned(32'd15));
wire [2:0] direct_out_b26000020_c1_s0_use_e1_exclude_c1_s0;
wire direct_out_b26000020_c1_s1_use_e1_exclude_c1_s1 = ($unsigned({{29{1'b0}}, direct_out_b26000020_c1_s0_use_e1_exclude_c1_s0}) == $unsigned(32'd1));
wire direct_out_b26000020_c1_s2_use_e1_exclude_c1_s2 = ($unsigned({{29{1'b0}}, direct_out_b26000020_c1_s0_use_e1_exclude_c1_s0}) == $unsigned(32'd2));
wire [4:0] direct_out_b26000020_c1_s3_use_e1_exclude_c1_s3 = (direct_out_b26000020_c1_s1_use_e1_exclude_c1_s1 ? 5'd22 : 5'd0);
wire [5:0] direct_out_b26000020_c1_s4_use_e1_exclude_c1_s4 = (direct_out_b26000020_c1_s2_use_e1_exclude_c1_s2 ? 6'd44 : {{1{1'b0}}, direct_out_b26000020_c1_s3_use_e1_exclude_c1_s3});
wire direct_out_b26000020_c1_s5_use_e1_exclude_c1_s5 = ($unsigned({{29{1'b0}}, direct_out_b26000020_c1_s0_use_e1_exclude_c1_s0}) == $unsigned(32'd3));
wire [6:0] direct_out_b26000020_c1_s6_use_e1_exclude_c1_s6 = (direct_out_b26000020_c1_s5_use_e1_exclude_c1_s5 ? 7'd66 : {{1{1'b0}}, direct_out_b26000020_c1_s4_use_e1_exclude_c1_s4});
wire direct_out_b26000020_c1_s7_use_e1_exclude_c1_s7 = ($unsigned({{29{1'b0}}, direct_out_b26000020_c1_s0_use_e1_exclude_c1_s0}) == $unsigned(32'd4));
wire [6:0] direct_out_b26000020_c1_s8_use_e1_exclude_c1_s8 = (direct_out_b26000020_c1_s7_use_e1_exclude_c1_s7 ? 7'd88 : direct_out_b26000020_c1_s6_use_e1_exclude_c1_s6);
wire direct_out_b26000020_c1_s9_use_e1_exclude_c1_s9 = ($unsigned({{29{1'b0}}, direct_out_b26000020_c1_s0_use_e1_exclude_c1_s0}) == $unsigned(32'd5));
wire [6:0] direct_out_b26000020_c1_s10_use_e1_exclude_c1_s10 = (direct_out_b26000020_c1_s9_use_e1_exclude_c1_s9 ? 7'd110 : direct_out_b26000020_c1_s8_use_e1_exclude_c1_s8);
wire direct_out_b26000020_c1_s11_use_e1_exclude_c1_s11 = ($unsigned({{29{1'b0}}, direct_out_b26000020_c1_s0_use_e1_exclude_c1_s0}) == $unsigned(32'd6));
wire [7:0] direct_out_b26000020_c1_s12_use_e1_exclude_c1_s12 = (direct_out_b26000020_c1_s11_use_e1_exclude_c1_s11 ? 8'd132 : {{1{1'b0}}, direct_out_b26000020_c1_s10_use_e1_exclude_c1_s10});
wire [7:0] direct_out_b26000020_c1_s13_use_e1_exclude_c1_s13 = (direct_out_b26000020_c1_s12_use_e1_exclude_c1_s12 | 8'd1);
wire blk26000021_r0_live = blk26000021_r0_token_q;
wire [3:0] direct_out_b26000021_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000021_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{28{1'b0}}, direct_out_b26000021_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd4));
wire [2:0] direct_out_b26000021_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b26000021_c0_s1_use_e0_exclude_c0_s1 ? 3'd6 : 3'd5);
wire direct_out_b26000021_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{28{1'b0}}, direct_out_b26000021_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd8));
wire [2:0] direct_out_b26000021_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b26000021_c0_s3_use_e0_exclude_c0_s3 ? 3'd7 : direct_out_b26000021_c0_s2_use_e0_exclude_c0_s2);
wire blk26000021_c0_branch_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000021_c0_s4_use_e0_exclude_c0_s4}) == $unsigned(32'd6));
wire blk26000021_c0_branch_0f_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000021_c0_s4_use_e0_exclude_c0_s4}) != $unsigned(32'd6));
wire blk26000021_c0_branch_1t_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000021_c0_s4_use_e0_exclude_c0_s4}) != $unsigned(32'd5));
wire blk26000021_c0_branch_1f_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000021_c0_s4_use_e0_exclude_c0_s4}) == $unsigned(32'd5));
wire blk26000023_r0_live = blk26000023_r0_token_q;
wire [1:0] blk26000023_commit = {1'd0, blk26000023_r0_live};
wire blk26000024_r0_live = blk26000024_r0_token_q;
wire [1:0] blk26000024_commit = {1'd0, blk26000024_r0_live};
wire blk26000025_r0_live = blk26000025_r0_token_q;
wire [1:0] blk26000025_commit = {1'd0, blk26000025_r0_live};
wire blk26000026_r0_live = blk26000026_r0_token_q;
wire blk26000026_c0_branch_use_e0;
wire blk26000028_r0_live = blk26000028_r0_token_q;
wire [1:0] blk26000028_commit = {1'd0, blk26000028_r0_live};
wire direct_out_b26000028_c0_s0_use_e0_exclude_c0_s0;
wire [2:0] direct_out_b26000028_c0_s1_use_e0_exclude_c0_s1;
wire [6:0] direct_out_b26000028_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b26000028_c0_s0_use_e0_exclude_c0_s0 ? 7'd72 : 7'd0);
wire direct_out_b26000028_c0_s3_use_e0_exclude_c0_s3;
wire [7:0] direct_out_b26000028_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b26000028_c0_s3_use_e0_exclude_c0_s3 ? 8'd144 : {{1{1'b0}}, direct_out_b26000028_c0_s2_use_e0_exclude_c0_s2});
wire direct_out_b26000028_c0_s5_use_e0_exclude_c0_s5 = ($unsigned({{29{1'b0}}, direct_out_b26000028_c0_s1_use_e0_exclude_c0_s1}) < $unsigned(32'd4));
wire [2:0] direct_out_b26000028_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b26000028_c0_s5_use_e0_exclude_c0_s5 ? direct_out_b26000028_c0_s1_use_e0_exclude_c0_s1 : 3'd4);
wire [2:0] direct_out_b26000028_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b26000028_c0_s3_use_e0_exclude_c0_s3 ? 3'd0 : direct_out_b26000028_c0_s6_use_e0_exclude_c0_s6);
wire [7:0] direct_out_b26000028_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b26000028_c0_s4_use_e0_exclude_c0_s4 + 8'd64);
wire blk26000029_r0_live = blk26000029_r0_token_q;
wire [2:0] direct_out_b26000029_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000029_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{29{1'b0}}, direct_out_b26000029_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire blk26000030_r0_live = blk26000030_r0_token_q;
wire blk26000030_c0_branch_use_e0;
wire blk26000033_r0_live = blk26000033_r0_token_q;
wire direct_out_b26000033_c0_s1_use_e0_exclude_c0_s1;
wire blk26000034_r0_live = blk26000034_r0_token_q;
wire [1:0] blk26000034_commit = {1'd0, blk26000034_r0_live};
wire blk26000035_r0_live = blk26000035_r0_token_q;
wire [1:0] initial_r4170_read;
wire [31:0] direct_out_b26000035_c0_s0_use_e0_exclude_c0_s0 = ({{31{1'b0}}, initial_r4170_read[0]} | 32'd2);
wire blk26000035_c0_branch_use_e0 = ($unsigned(direct_out_b26000035_c0_s0_use_e0_exclude_c0_s0) == $unsigned(32'd2));
wire [1:0] initial_r4169_read;
wire blk26000035_c0_branch_1t_use_e0 = ($unsigned(32'd1) < $unsigned({{30{1'b0}}, initial_r4169_read}));
wire blk26000035_c0_branch_1f_use_e0 = (!($unsigned(32'd1) < $unsigned({{30{1'b0}}, initial_r4169_read})));
wire blk26000035_c0_branch_0f_use_e0 = ($unsigned(direct_out_b26000035_c0_s0_use_e0_exclude_c0_s0) != $unsigned(32'd2));
wire blk26000038_r0_live = blk26000038_r0_token_q;
wire [1:0] direct_out_b26000038_c0_s0_use_e0_exclude_c0_s0 = (initial_r4169_read + 2'd1);
wire blk26000039_r0_live = blk26000039_r0_token_q;
wire [1:0] blk26000039_commit = {1'd0, blk26000039_r0_live};
wire direct_out_b26000039_c0_s0_use_e0_exclude_c0_s0;
wire [6:0] direct_out_b26000039_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b26000039_c0_s0_use_e0_exclude_c0_s0 ? 7'd72 : 7'd0);
wire direct_out_b26000039_c0_s2_use_e0_exclude_c0_s2;
wire [7:0] direct_out_b26000039_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b26000039_c0_s2_use_e0_exclude_c0_s2 ? 8'd144 : {{1{1'b0}}, direct_out_b26000039_c0_s1_use_e0_exclude_c0_s1});
wire [7:0] direct_out_b26000039_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b26000039_c0_s3_use_e0_exclude_c0_s3 | 8'd1);
wire [7:0] direct_out_b26000039_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b26000039_c0_s3_use_e0_exclude_c0_s3 | 8'd2);
wire [7:0] direct_out_b26000039_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b26000039_c0_s3_use_e0_exclude_c0_s3 | 8'd3);
wire [31:0] direct_out_b26000039_c0_s16_use_e0_exclude_c0_s16;
wire [23:0] direct_out_b26000039_c0_s17_use_e0_exclude_c0_s17;
wire [31:0] direct_out_b26000039_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b26000039_c0_s16_use_e0_exclude_c0_s16 | {{8{1'b0}}, direct_out_b26000039_c0_s17_use_e0_exclude_c0_s17});
wire [31:0] direct_out_b26000039_c0_s19_use_e0_exclude_c0_s19;
wire [31:0] direct_out_b26000039_c0_s20_use_e0_exclude_c0_s20 = (direct_out_b26000039_c0_s18_use_e0_exclude_c0_s18 | direct_out_b26000039_c0_s19_use_e0_exclude_c0_s19);
wire blk26000039_c0_branch_use_e0 = (!(|direct_out_b26000039_c0_s20_use_e0_exclude_c0_s20));
wire blk26000040_r0_live = blk26000040_r0_token_q;
wire [1:0] blk26000040_commit = {1'd0, blk26000040_r0_live};
wire [2:0] direct_out_b26000040_c0_s1_use_e0_exclude_c0_s1;
wire blk26000040_c0_branch_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000040_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd6));
wire blk26000040_c0_branch_0f_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000040_c0_s1_use_e0_exclude_c0_s1}) != $unsigned(32'd6));
wire blk26000040_c0_branch_1t_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000040_c0_s1_use_e0_exclude_c0_s1}) != $unsigned(32'd5));
wire blk26000040_c0_branch_1f_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000040_c0_s1_use_e0_exclude_c0_s1}) == $unsigned(32'd5));
wire blk26000042_r0_live = blk26000042_r0_token_q;
wire [1:0] blk26000042_commit = {1'd0, blk26000042_r0_live};
wire blk26000043_r0_live = blk26000043_r0_token_q;
wire [1:0] blk26000043_commit = {1'd0, blk26000043_r0_live};
wire blk26000045_r0_live = blk26000045_r0_token_q;
wire [1:0] blk26000045_commit = {1'd0, blk26000045_r0_live};
wire direct_out_b26000045_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint6_offer_credit);
wire blk26000046_r0_live = blk26000046_r0_token_q;
wire [1:0] blk26000046_commit = {1'd0, blk26000046_r0_live};
wire [7:0] direct_out_b26000046_c0_s2_use_e0_exclude_c0_s2;
wire [7:0] direct_out_b26000046_c0_s3_use_e0_exclude_c0_s3;
wire [7:0] direct_out_b26000046_c0_s4_use_e0_exclude_c0_s4;
wire [7:0] direct_out_b26000046_c0_s5_use_e0_exclude_c0_s5;
wire [15:0] direct_out_b26000046_c0_s6_use_e0_exclude_c0_s6 = ({{8{1'b0}}, direct_out_b26000046_c0_s3_use_e0_exclude_c0_s3} << 8);
wire [23:0] direct_out_b26000046_c0_s7_use_e0_exclude_c0_s7 = ({{16{1'b0}}, direct_out_b26000046_c0_s4_use_e0_exclude_c0_s4} << 16);
wire [31:0] direct_out_b26000046_c0_s8_use_e0_exclude_c0_s8 = ({{24{1'b0}}, direct_out_b26000046_c0_s5_use_e0_exclude_c0_s5} << 24);
wire [31:0] direct_out_b26000046_c0_s9_use_e0_exclude_c0_s9 = ({{24{1'b0}}, direct_out_b26000046_c0_s2_use_e0_exclude_c0_s2} | {{16{1'b0}}, direct_out_b26000046_c0_s6_use_e0_exclude_c0_s6});
wire [31:0] direct_out_b26000046_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b26000046_c0_s9_use_e0_exclude_c0_s9 | {{8{1'b0}}, direct_out_b26000046_c0_s7_use_e0_exclude_c0_s7});
wire [31:0] direct_out_b26000046_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b26000046_c0_s10_use_e0_exclude_c0_s10 | direct_out_b26000046_c0_s8_use_e0_exclude_c0_s8);
wire [7:0] direct_out_b26000046_c0_s12_use_e0_exclude_c0_s12 = direct_out_b26000046_c0_s11_use_e0_exclude_c0_s11[7:0];
wire blk26000046_c0_branch_use_e0;
wire blk26000047_r0_live = blk26000047_r0_token_q;
wire [1:0] blk26000047_commit = {1'd0, blk26000047_r0_live};
wire blk26000047_c0_branch_use_e0;
wire blk26000048_r0_live = blk26000048_r0_token_q;
wire blk26000048_c0_branch_use_e0;
wire blk26000049_r0_live = blk26000049_r0_token_q;
wire blk26000049_r0_c0_commit = (blk26000049_r0_live & stream_pin_endpoint5_available);
wire blk26000050_r0_live = blk26000050_r0_token_q;
wire blk26000050_r0_c0_commit = (blk26000050_r0_live & stream_pin_endpoint6_available);
wire blk26000051_r0_live = blk26000051_r0_token_q;
wire blk26000051_r0_c0_commit = (blk26000051_r0_live & stream_pin_endpoint7_available);
wire blk26000052_r0_live = blk26000052_r0_token_q;
wire [1:0] blk26000052_commit = {1'd0, blk26000052_r0_live};
wire direct_out_b26000052_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint16_offer_credit);
wire blk26000053_r0_live = blk26000053_r0_token_q;
wire [1:0] blk26000053_commit = {1'd0, blk26000053_r0_live};
wire blk26000054_r0_live = blk26000054_r0_token_q;
wire blk26000055_r0_live = blk26000055_r0_token_q;
wire blk26000055_c0_branch_use_e0;
wire [31:0] initial_r4181_read;
wire [1:0] initial_r4180_read;
wire initial_r4179_read;
wire blk26000056_r0_live = blk26000056_r0_token_q;
wire [1:0] blk26000056_commit = {1'd0, blk26000056_r0_live};
wire initial_r4183_read;
wire direct_out_b26000056_c0_s1_use_e0_exclude_c0_s1 = (1'd0 - initial_r4183_read);
wire [6:0] direct_out_b26000056_c0_s2_use_e0_exclude_c0_s2 = ({{6{(($signed(direct_out_b26000056_c0_s1_use_e0_exclude_c0_s1) < 1'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000056_c0_s1_use_e0_exclude_c0_s1} & 7'd72);
wire [7:0] direct_out_b26000056_c0_s3_use_e0_exclude_c0_s3 = ({{1{1'b0}}, direct_out_b26000056_c0_s2_use_e0_exclude_c0_s2} + 8'd64);
wire [7:0] direct_out_b26000056_c0_s5_use_e0_exclude_c0_s5;
wire direct_out_b26000056_c0_s6_use_e0_exclude_c0_s6 = ($unsigned({{24{(($signed(direct_out_b26000056_c0_s5_use_e0_exclude_c0_s5) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000056_c0_s5_use_e0_exclude_c0_s5}) == $unsigned(32'd2));
wire [1:0] direct_out_b26000056_c0_s7_use_e0_exclude_c0_s7 = ({{1{1'b0}}, initial_r4183_read} + 2'd1);
wire blk26000057_r0_live = blk26000057_r0_token_q;
wire [1:0] blk26000057_commit = {1'd0, blk26000057_r0_live};
wire [31:0] direct_out_b26000057_c0_s7_use_e0_exclude_c0_s7;
wire [23:0] direct_out_b26000057_c0_s11_use_e0_exclude_c0_s11;
wire [31:0] direct_out_b26000057_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b26000057_c0_s7_use_e0_exclude_c0_s7 | {{8{1'b0}}, direct_out_b26000057_c0_s11_use_e0_exclude_c0_s11});
wire [31:0] direct_out_b26000057_c0_s16_use_e0_exclude_c0_s16;
wire [31:0] direct_out_b26000057_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b26000057_c0_s12_use_e0_exclude_c0_s12 | direct_out_b26000057_c0_s16_use_e0_exclude_c0_s16);
wire [31:0] direct_out_b26000057_c0_s18_use_e0_exclude_c0_s18;
wire blk26000057_c0_branch_use_e0 = ($signed(32'd4294967295) < $signed(direct_out_b26000057_c0_s18_use_e0_exclude_c0_s18));
wire blk26000060_r0_live = blk26000060_r0_token_q;
wire [7:0] direct_out_b26000060_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000060_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b26000060_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd2));
wire blk26000060_c0_branch_0f_use_e0 = (!direct_out_b26000060_c0_s1_use_e0_exclude_c0_s1);
wire blk26000060_c0_branch_1t_use_e0;
wire blk26000060_c0_branch_1f_use_e0;
wire blk26000062_r0_live = blk26000062_r0_token_q;
wire blk26000063_r0_live = blk26000063_r0_token_q;
wire direct_out_b26000063_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000063_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b26000063_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b26000063_c0_s1_use_e0_exclude_c0_s1 | direct_out_b26000063_c0_s0_use_e0_exclude_c0_s0);
wire blk26000064_r0_live = blk26000064_r0_token_q;
wire [1:0] blk26000064_commit = {1'd0, blk26000064_r0_live};
wire [31:0] direct_out_b26000064_c0_s8_use_e0_exclude_c0_s8;
wire [23:0] direct_out_b26000064_c0_s12_use_e0_exclude_c0_s12;
wire [31:0] direct_out_b26000064_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b26000064_c0_s8_use_e0_exclude_c0_s8 | {{8{1'b0}}, direct_out_b26000064_c0_s12_use_e0_exclude_c0_s12});
wire [31:0] direct_out_b26000064_c0_s17_use_e0_exclude_c0_s17;
wire [31:0] direct_out_b26000064_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b26000064_c0_s13_use_e0_exclude_c0_s13 | direct_out_b26000064_c0_s17_use_e0_exclude_c0_s17);
wire [31:0] direct_out_b26000064_c0_s19_use_e0_exclude_c0_s19 = (direct_out_b26000064_c0_s18_use_e0_exclude_c0_s18 - initial_r4181_read);
wire direct_out_b26000064_c0_s20_use_e0_exclude_c0_s20 = ($signed(32'd4294967295) < $signed(direct_out_b26000064_c0_s19_use_e0_exclude_c0_s19));
wire direct_out_b26000064_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b26000064_c0_s20_use_e0_exclude_c0_s20 & initial_r4179_read);
wire [31:0] direct_out_b26000064_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b26000064_c0_s21_use_e0_exclude_c0_s21 ? initial_r4181_read : direct_out_b26000064_c0_s18_use_e0_exclude_c0_s18);
wire [1:0] direct_out_b26000064_c0_s23_use_e0_exclude_c0_s23 = (direct_out_b26000064_c0_s21_use_e0_exclude_c0_s21 ? initial_r4180_read : {{1{1'b0}}, initial_r4183_read});
wire blk26000065_r0_live = blk26000065_r0_token_q;
wire blk26000065_c0_branch_use_e0;
wire blk26000066_r0_live = blk26000066_r0_token_q;
wire [1:0] blk26000066_commit = {1'd0, blk26000066_r0_live};
wire [3:0] direct_out_b26000066_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000066_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{28{1'b0}}, direct_out_b26000066_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd4));
wire [2:0] direct_out_b26000066_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b26000066_c0_s1_use_e0_exclude_c0_s1 ? 3'd6 : 3'd5);
wire direct_out_b26000066_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{28{1'b0}}, direct_out_b26000066_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd8));
wire [2:0] direct_out_b26000066_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b26000066_c0_s3_use_e0_exclude_c0_s3 ? 3'd7 : direct_out_b26000066_c0_s2_use_e0_exclude_c0_s2);
wire direct_out_b26000066_c0_s5_use_e0_exclude_c0_s5;
wire [6:0] direct_out_b26000066_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b26000066_c0_s5_use_e0_exclude_c0_s5 ? 7'd72 : 7'd0);
wire direct_out_b26000066_c0_s7_use_e0_exclude_c0_s7;
wire [7:0] direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 = (direct_out_b26000066_c0_s7_use_e0_exclude_c0_s7 ? 8'd144 : {{1{1'b0}}, direct_out_b26000066_c0_s6_use_e0_exclude_c0_s6});
wire [7:0] direct_out_b26000066_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd20);
wire [7:0] direct_out_b26000066_c0_s10_use_e0_exclude_c0_s10 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd21);
wire [7:0] direct_out_b26000066_c0_s11_use_e0_exclude_c0_s11 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd22);
wire [7:0] direct_out_b26000066_c0_s12_use_e0_exclude_c0_s12 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd23);
wire [7:0] direct_out_b26000066_c0_s13_use_e0_exclude_c0_s13 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd60);
wire [7:0] direct_out_b26000066_c0_s14_use_e0_exclude_c0_s14 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd61);
wire [7:0] direct_out_b26000066_c0_s15_use_e0_exclude_c0_s15 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd62);
wire [7:0] direct_out_b26000066_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd63);
wire [7:0] direct_out_b26000066_c0_s17_use_e0_exclude_c0_s17 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd64);
wire [7:0] direct_out_b26000066_c0_s18_use_e0_exclude_c0_s18 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd24);
wire [7:0] direct_out_b26000066_c0_s19_use_e0_exclude_c0_s19 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd25);
wire [7:0] direct_out_b26000066_c0_s20_use_e0_exclude_c0_s20 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd26);
wire [7:0] direct_out_b26000066_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8 + 8'd27);
wire blk26000066_c0_branch_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000066_c0_s4_use_e0_exclude_c0_s4}) == $unsigned(32'd6));
wire blk26000066_c0_branch_0f_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000066_c0_s4_use_e0_exclude_c0_s4}) != $unsigned(32'd6));
wire blk26000066_c0_branch_1t_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000066_c0_s4_use_e0_exclude_c0_s4}) != $unsigned(32'd5));
wire blk26000066_c0_branch_1f_use_e0 = ($unsigned({{29{1'b0}}, direct_out_b26000066_c0_s4_use_e0_exclude_c0_s4}) == $unsigned(32'd5));
wire blk26000068_r0_live = blk26000068_r0_token_q;
wire [1:0] blk26000068_commit = {1'd0, blk26000068_r0_live};
wire blk26000069_r0_live = blk26000069_r0_token_q;
wire [1:0] blk26000069_commit = {1'd0, blk26000069_r0_live};
wire blk26000070_r0_live = blk26000070_r0_token_q;
wire [1:0] blk26000070_commit = {1'd0, blk26000070_r0_live};
wire direct_out_b26000070_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint6_offer_credit);
wire blk26000071_r0_live = blk26000071_r0_token_q;
wire [1:0] blk26000071_commit = {1'd0, blk26000071_r0_live};
wire [7:0] direct_out_b26000071_c0_s0_use_e0_exclude_c0_s0;
wire [15:0] direct_out_b26000071_c0_s1_use_e0_exclude_c0_s1 = ({{8{1'b0}}, direct_out_b26000071_c0_s0_use_e0_exclude_c0_s0} << 8);
wire [7:0] direct_out_b26000071_c0_s2_use_e0_exclude_c0_s2;
wire [31:0] direct_out_b26000071_c0_s3_use_e0_exclude_c0_s3 = ({{24{1'b0}}, direct_out_b26000071_c0_s2_use_e0_exclude_c0_s2} | {{16{1'b0}}, direct_out_b26000071_c0_s1_use_e0_exclude_c0_s1});
wire [7:0] direct_out_b26000071_c0_s4_use_e0_exclude_c0_s4;
wire [23:0] direct_out_b26000071_c0_s5_use_e0_exclude_c0_s5 = ({{16{1'b0}}, direct_out_b26000071_c0_s4_use_e0_exclude_c0_s4} << 16);
wire [31:0] direct_out_b26000071_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b26000071_c0_s3_use_e0_exclude_c0_s3 | {{8{1'b0}}, direct_out_b26000071_c0_s5_use_e0_exclude_c0_s5});
wire [7:0] direct_out_b26000071_c0_s7_use_e0_exclude_c0_s7;
wire [31:0] direct_out_b26000071_c0_s8_use_e0_exclude_c0_s8 = ({{24{1'b0}}, direct_out_b26000071_c0_s7_use_e0_exclude_c0_s7} << 24);
wire [31:0] direct_out_b26000071_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b26000071_c0_s6_use_e0_exclude_c0_s6 | direct_out_b26000071_c0_s8_use_e0_exclude_c0_s8);
wire [7:0] direct_out_b26000071_c0_s10_use_e0_exclude_c0_s10;
wire [15:0] direct_out_b26000071_c0_s11_use_e0_exclude_c0_s11 = ({{8{1'b0}}, direct_out_b26000071_c0_s10_use_e0_exclude_c0_s10} << 8);
wire [7:0] direct_out_b26000071_c0_s12_use_e0_exclude_c0_s12;
wire [31:0] direct_out_b26000071_c0_s13_use_e0_exclude_c0_s13 = ({{24{1'b0}}, direct_out_b26000071_c0_s12_use_e0_exclude_c0_s12} | {{16{1'b0}}, direct_out_b26000071_c0_s11_use_e0_exclude_c0_s11});
wire [7:0] direct_out_b26000071_c0_s14_use_e0_exclude_c0_s14;
wire [23:0] direct_out_b26000071_c0_s15_use_e0_exclude_c0_s15 = ({{16{1'b0}}, direct_out_b26000071_c0_s14_use_e0_exclude_c0_s14} << 16);
wire [31:0] direct_out_b26000071_c0_s16_use_e0_exclude_c0_s16 = (direct_out_b26000071_c0_s13_use_e0_exclude_c0_s13 | {{8{1'b0}}, direct_out_b26000071_c0_s15_use_e0_exclude_c0_s15});
wire [7:0] direct_out_b26000071_c0_s17_use_e0_exclude_c0_s17;
wire [31:0] direct_out_b26000071_c0_s18_use_e0_exclude_c0_s18 = ({{24{1'b0}}, direct_out_b26000071_c0_s17_use_e0_exclude_c0_s17} << 24);
wire [31:0] direct_out_b26000071_c0_s19_use_e0_exclude_c0_s19 = (direct_out_b26000071_c0_s16_use_e0_exclude_c0_s16 | direct_out_b26000071_c0_s18_use_e0_exclude_c0_s18);
wire [2:0] direct_out_b26000071_c0_s20_use_e0_exclude_c0_s20;
wire [31:0] direct_out_b26000071_c0_s21_use_e0_exclude_c0_s21 = (direct_out_b26000071_c0_s19_use_e0_exclude_c0_s19 + {{29{1'b0}}, direct_out_b26000071_c0_s20_use_e0_exclude_c0_s20});
wire blk26000071_c0_branch_use_e0 = ($unsigned(direct_out_b26000071_c0_s9_use_e0_exclude_c0_s9) == $unsigned(32'd1));
wire blk26000072_r0_live = blk26000072_r0_token_q;
wire [1:0] blk26000072_commit = {1'd0, blk26000072_r0_live};
wire direct_out_b26000072_c0_s0_use_e0_exclude_c0_s0;
wire [3:0] direct_out_b26000072_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b26000072_c0_s0_use_e0_exclude_c0_s0 ? 4'd9 : 4'd8);
wire direct_out_b26000072_c0_s2_use_e0_exclude_c0_s2;
wire [3:0] direct_out_b26000072_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b26000072_c0_s2_use_e0_exclude_c0_s2 ? 4'd10 : direct_out_b26000072_c0_s1_use_e0_exclude_c0_s1);
wire direct_out_b26000072_c0_s4_use_e0_exclude_c0_s4;
wire [3:0] direct_out_b26000072_c0_s5_use_e0_exclude_c0_s5 = (direct_out_b26000072_c0_s4_use_e0_exclude_c0_s4 ? 4'd11 : direct_out_b26000072_c0_s3_use_e0_exclude_c0_s3);
wire direct_out_b26000072_c0_s6_use_e0_exclude_c0_s6;
wire [3:0] direct_out_b26000072_c0_s7_use_e0_exclude_c0_s7 = (direct_out_b26000072_c0_s6_use_e0_exclude_c0_s6 ? 4'd12 : direct_out_b26000072_c0_s5_use_e0_exclude_c0_s5);
wire direct_out_b26000072_c0_s8_use_e0_exclude_c0_s8;
wire [3:0] direct_out_b26000072_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b26000072_c0_s8_use_e0_exclude_c0_s8 ? 4'd13 : direct_out_b26000072_c0_s7_use_e0_exclude_c0_s7);
wire blk26000072_c0_branch_use_e0 = ($signed(32'd9) < $signed({{28{1'b0}}, direct_out_b26000072_c0_s9_use_e0_exclude_c0_s9}));
wire blk26000072_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, direct_out_b26000072_c0_s9_use_e0_exclude_c0_s9}) == $unsigned(32'd10));
wire blk26000072_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, direct_out_b26000072_c0_s9_use_e0_exclude_c0_s9}) != $unsigned(32'd10));
wire blk26000072_c0_branch_0f_use_e0 = (!($signed(32'd9) < $signed({{28{1'b0}}, direct_out_b26000072_c0_s9_use_e0_exclude_c0_s9})));
wire blk26000072_c0_branch_2t_use_e0 = ($unsigned({{28{1'b0}}, direct_out_b26000072_c0_s9_use_e0_exclude_c0_s9}) == $unsigned(32'd8));
wire blk26000072_c0_branch_2f_use_e0 = ($unsigned({{28{1'b0}}, direct_out_b26000072_c0_s9_use_e0_exclude_c0_s9}) != $unsigned(32'd8));
wire blk26000072_c0_branch_3t_use_e0 = ($unsigned({{28{1'b0}}, direct_out_b26000072_c0_s9_use_e0_exclude_c0_s9}) == $unsigned(32'd9));
wire blk26000072_c0_branch_3f_use_e0 = ($unsigned({{28{1'b0}}, direct_out_b26000072_c0_s9_use_e0_exclude_c0_s9}) != $unsigned(32'd9));
wire blk26000076_r0_live = blk26000076_r0_token_q;
wire blk26000076_c0_branch_use_e0;
wire blk26000076_c0_branch_0f_use_e0;
wire blk26000076_c0_branch_1t_use_e0;
wire blk26000076_c0_branch_1f_use_e0;
wire blk26000078_r0_live = blk26000078_r0_token_q;
wire [1:0] blk26000078_commit = {1'd0, blk26000078_r0_live};
wire blk26000079_r0_live = blk26000079_r0_token_q;
wire [1:0] blk26000079_commit = {1'd0, blk26000079_r0_live};
wire blk26000080_r0_live = blk26000080_r0_token_q;
wire blk26000081_r0_live = blk26000081_r0_token_q;
wire [1:0] blk26000081_commit = {1'd0, blk26000081_r0_live};
wire blk26000082_r0_live = blk26000082_r0_token_q;
wire [1:0] blk26000082_commit = {1'd0, blk26000082_r0_live};
wire blk26000083_r0_live = blk26000083_r0_token_q;
wire [1:0] blk26000083_commit = {1'd0, blk26000083_r0_live};
wire blk26000084_r0_live = blk26000084_r0_token_q;
wire [1:0] blk26000084_commit = {1'd0, blk26000084_r0_live};
wire blk26000085_r0_live = blk26000085_r0_token_q;
wire blk26000085_r0_c0_commit = (blk26000085_r0_live & stream_pin_endpoint8_available);
wire blk26000086_r0_live = blk26000086_r0_token_q;
wire blk26000086_r0_c0_commit = (blk26000086_r0_live & stream_pin_endpoint9_available);
wire blk26000087_r0_live = blk26000087_r0_token_q;
wire blk26000087_r0_c0_commit = (blk26000087_r0_live & stream_pin_endpoint10_available);
wire blk26000088_r0_live = blk26000088_r0_token_q;
wire blk26000088_r0_c0_commit = (blk26000088_r0_live & stream_pin_endpoint11_available);
wire blk26000089_r0_live = blk26000089_r0_token_q;
wire blk26000089_r0_c0_commit = (blk26000089_r0_live & stream_pin_endpoint12_available);
wire blk26000090_r0_live = blk26000090_r0_token_q;
wire blk26000090_r0_c0_commit = (blk26000090_r0_live & stream_pin_endpoint13_available);
wire blk26000091_r0_live = blk26000091_r0_token_q;
wire blk26000091_r0_c0_commit = (blk26000091_r0_live & stream_pin_endpoint16_available);
wire [1:0] blk26000091_commit = {1'd0, blk26000091_r0_c0_commit};
wire [7:0] direct_out_b26000091_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] direct_out_b26000091_c0_s1_use_e0_exclude_c0_s1;
wire [15:0] direct_out_b26000091_c0_s2_use_e0_exclude_c0_s2 = ({{8{1'b0}}, direct_out_b26000091_c0_s1_use_e0_exclude_c0_s1} << 8);
wire [31:0] direct_out_b26000091_c0_s3_use_e0_exclude_c0_s3 = ({{24{1'b0}}, direct_out_b26000091_c0_s0_use_e0_exclude_c0_s0} | {{16{1'b0}}, direct_out_b26000091_c0_s2_use_e0_exclude_c0_s2});
wire [7:0] direct_out_b26000091_c0_s4_use_e0_exclude_c0_s4;
wire [23:0] direct_out_b26000091_c0_s5_use_e0_exclude_c0_s5 = ({{16{1'b0}}, direct_out_b26000091_c0_s4_use_e0_exclude_c0_s4} << 16);
wire [31:0] direct_out_b26000091_c0_s6_use_e0_exclude_c0_s6 = (direct_out_b26000091_c0_s3_use_e0_exclude_c0_s3 | {{8{1'b0}}, direct_out_b26000091_c0_s5_use_e0_exclude_c0_s5});
wire [7:0] direct_out_b26000091_c0_s7_use_e0_exclude_c0_s7;
wire [31:0] direct_out_b26000091_c0_s8_use_e0_exclude_c0_s8 = ({{24{1'b0}}, direct_out_b26000091_c0_s7_use_e0_exclude_c0_s7} << 24);
wire [31:0] direct_out_b26000091_c0_s9_use_e0_exclude_c0_s9 = (direct_out_b26000091_c0_s6_use_e0_exclude_c0_s6 | direct_out_b26000091_c0_s8_use_e0_exclude_c0_s8);
wire [31:0] direct_out_b26000091_c0_s17_use_e0_exclude_c0_s17;
wire [23:0] direct_out_b26000091_c0_s21_use_e0_exclude_c0_s21;
wire [31:0] direct_out_b26000091_c0_s22_use_e0_exclude_c0_s22 = (direct_out_b26000091_c0_s17_use_e0_exclude_c0_s17 | {{8{1'b0}}, direct_out_b26000091_c0_s21_use_e0_exclude_c0_s21});
wire [31:0] direct_out_b26000091_c0_s26_use_e0_exclude_c0_s26;
wire [31:0] direct_out_b26000091_c0_s27_use_e0_exclude_c0_s27 = (direct_out_b26000091_c0_s22_use_e0_exclude_c0_s22 | direct_out_b26000091_c0_s26_use_e0_exclude_c0_s26);
wire [31:0] direct_out_b26000091_c0_s35_use_e0_exclude_c0_s35;
wire [23:0] direct_out_b26000091_c0_s39_use_e0_exclude_c0_s39;
wire [31:0] direct_out_b26000091_c0_s40_use_e0_exclude_c0_s40 = (direct_out_b26000091_c0_s35_use_e0_exclude_c0_s35 | {{8{1'b0}}, direct_out_b26000091_c0_s39_use_e0_exclude_c0_s39});
wire [31:0] direct_out_b26000091_c0_s44_use_e0_exclude_c0_s44;
wire [31:0] direct_out_b26000091_c0_s45_use_e0_exclude_c0_s45 = (direct_out_b26000091_c0_s40_use_e0_exclude_c0_s40 | direct_out_b26000091_c0_s44_use_e0_exclude_c0_s44);
wire [31:0] direct_out_b26000091_c0_s53_use_e0_exclude_c0_s53;
wire [23:0] direct_out_b26000091_c0_s57_use_e0_exclude_c0_s57;
wire [31:0] direct_out_b26000091_c0_s58_use_e0_exclude_c0_s58 = (direct_out_b26000091_c0_s53_use_e0_exclude_c0_s53 | {{8{1'b0}}, direct_out_b26000091_c0_s57_use_e0_exclude_c0_s57});
wire [31:0] direct_out_b26000091_c0_s62_use_e0_exclude_c0_s62;
wire [31:0] direct_out_b26000091_c0_s63_use_e0_exclude_c0_s63 = (direct_out_b26000091_c0_s58_use_e0_exclude_c0_s58 | direct_out_b26000091_c0_s62_use_e0_exclude_c0_s62);
wire [31:0] direct_out_b26000091_c0_s71_use_e0_exclude_c0_s71;
wire [23:0] direct_out_b26000091_c0_s75_use_e0_exclude_c0_s75;
wire [31:0] direct_out_b26000091_c0_s76_use_e0_exclude_c0_s76 = (direct_out_b26000091_c0_s71_use_e0_exclude_c0_s71 | {{8{1'b0}}, direct_out_b26000091_c0_s75_use_e0_exclude_c0_s75});
wire [31:0] direct_out_b26000091_c0_s80_use_e0_exclude_c0_s80;
wire [31:0] direct_out_b26000091_c0_s81_use_e0_exclude_c0_s81 = (direct_out_b26000091_c0_s76_use_e0_exclude_c0_s76 | direct_out_b26000091_c0_s80_use_e0_exclude_c0_s80);
wire [31:0] direct_out_b26000091_c0_s89_use_e0_exclude_c0_s89;
wire [23:0] direct_out_b26000091_c0_s93_use_e0_exclude_c0_s93;
wire [31:0] direct_out_b26000091_c0_s94_use_e0_exclude_c0_s94 = (direct_out_b26000091_c0_s89_use_e0_exclude_c0_s89 | {{8{1'b0}}, direct_out_b26000091_c0_s93_use_e0_exclude_c0_s93});
wire [31:0] direct_out_b26000091_c0_s98_use_e0_exclude_c0_s98;
wire [31:0] direct_out_b26000091_c0_s99_use_e0_exclude_c0_s99 = (direct_out_b26000091_c0_s94_use_e0_exclude_c0_s94 | direct_out_b26000091_c0_s98_use_e0_exclude_c0_s98);
wire [31:0] direct_out_b26000091_c0_s107_use_e0_exclude_c0_s107;
wire [23:0] direct_out_b26000091_c0_s111_use_e0_exclude_c0_s111;
wire [31:0] direct_out_b26000091_c0_s112_use_e0_exclude_c0_s112 = (direct_out_b26000091_c0_s107_use_e0_exclude_c0_s107 | {{8{1'b0}}, direct_out_b26000091_c0_s111_use_e0_exclude_c0_s111});
wire [31:0] direct_out_b26000091_c0_s116_use_e0_exclude_c0_s116;
wire [31:0] direct_out_b26000091_c0_s117_use_e0_exclude_c0_s117 = (direct_out_b26000091_c0_s112_use_e0_exclude_c0_s112 | direct_out_b26000091_c0_s116_use_e0_exclude_c0_s116);
wire [31:0] direct_out_b26000091_c0_s125_use_e0_exclude_c0_s125;
wire [23:0] direct_out_b26000091_c0_s129_use_e0_exclude_c0_s129;
wire [31:0] direct_out_b26000091_c0_s130_use_e0_exclude_c0_s130 = (direct_out_b26000091_c0_s125_use_e0_exclude_c0_s125 | {{8{1'b0}}, direct_out_b26000091_c0_s129_use_e0_exclude_c0_s129});
wire [31:0] direct_out_b26000091_c0_s134_use_e0_exclude_c0_s134;
wire [31:0] direct_out_b26000091_c0_s135_use_e0_exclude_c0_s135 = (direct_out_b26000091_c0_s130_use_e0_exclude_c0_s130 | direct_out_b26000091_c0_s134_use_e0_exclude_c0_s134);
wire [31:0] direct_out_b26000091_c0_s143_use_e0_exclude_c0_s143;
wire [23:0] direct_out_b26000091_c0_s147_use_e0_exclude_c0_s147;
wire [31:0] direct_out_b26000091_c0_s148_use_e0_exclude_c0_s148 = (direct_out_b26000091_c0_s143_use_e0_exclude_c0_s143 | {{8{1'b0}}, direct_out_b26000091_c0_s147_use_e0_exclude_c0_s147});
wire [31:0] direct_out_b26000091_c0_s152_use_e0_exclude_c0_s152;
wire [31:0] direct_out_b26000091_c0_s153_use_e0_exclude_c0_s153 = (direct_out_b26000091_c0_s148_use_e0_exclude_c0_s148 | direct_out_b26000091_c0_s152_use_e0_exclude_c0_s152);
wire direct_out_b26000091_c0_s154_use_e0_exclude_c0_s154;
wire [31:0] direct_out_b26000091_c0_s156_use_e0_exclude_c0_s156 = {{31{1'b0}}, direct_out_b26000091_c0_s154_use_e0_exclude_c0_s154};
wire blk26000092_r0_live = blk26000092_r0_token_q;
wire blk26000092_r0_c0_active = (blk26000092_r0_live & (!scalar_stage_r0[0]));
wire blk26000092_r0_c1_active = (blk26000092_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk26000092_r0_c2_active = (blk26000092_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk26000092_commit = {blk26000092_r0_c2_active, blk26000092_r0_c1_active, blk26000092_r0_c0_active};
wire blk26000094_r0_live = blk26000094_r0_token_q;
wire direct_out_b26000094_c0_s1_use_e0_exclude_c0_s1;
wire direct_out_b26000094_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b26000094_c0_s3_use_e0_exclude_c0_s3 = (direct_out_b26000094_c0_s2_use_e0_exclude_c0_s2 & direct_out_b26000094_c0_s1_use_e0_exclude_c0_s1);
wire blk26000095_r0_live = blk26000095_r0_token_q;
wire direct_out_b26000095_c0_s1_use_e0_exclude_c0_s1;
wire blk26000096_r0_live = blk26000096_r0_token_q;
wire [1:0] blk26000096_commit = {1'd0, blk26000096_r0_live};
wire direct_out_b26000096_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint14_offer_credit);
wire blk26000097_r0_live = blk26000097_r0_token_q;
wire [1:0] blk26000097_commit = {1'd0, blk26000097_r0_live};
wire blk26000097_c0_branch_use_e0;
wire blk26000098_r0_live = blk26000098_r0_token_q;
wire [1:0] blk26000098_commit = {1'd0, blk26000098_r0_live};
wire blk26000099_r0_live = blk26000099_r0_token_q;
wire [7:0] direct_out_b26000099_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000099_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b26000099_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd3));
wire blk26000100_r0_live = blk26000100_r0_token_q;
wire [1:0] blk26000100_commit = {1'd0, blk26000100_r0_live};
wire direct_out_b26000100_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint5_offer_credit);
wire blk26000101_r0_live = blk26000101_r0_token_q;
wire [1:0] blk26000101_commit = {1'd0, blk26000101_r0_live};
wire direct_out_b26000101_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint14_offer_credit);
wire blk26000102_r0_live = blk26000102_r0_token_q;
wire blk26000102_r0_c0_active = (blk26000102_r0_live & (!scalar_stage_r0[0]));
wire blk26000102_r0_c1_active = (blk26000102_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk26000102_r0_c2_active = (blk26000102_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire blk26000102_r0_c0_commit = (blk26000102_r0_c0_active & stream_pin_endpoint14_available);
wire blk26000102_r0_c1_commit = (blk26000102_r0_c1_active & stream_pin_endpoint5_available);
wire [2:0] blk26000102_commit = {blk26000102_r0_c2_active, blk26000102_r0_c1_commit, blk26000102_r0_c0_commit};
wire blk26000102_r0_step = ((blk26000102_r0_live & ((!blk26000102_r0_c0_active) | stream_pin_endpoint14_available)) & ((!blk26000102_r0_c1_active) | stream_pin_endpoint5_available));
wire blk26000103_r0_live = blk26000103_r0_token_q;
wire [7:0] direct_out_b26000103_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000103_c0_s1_use_e0_exclude_c0_s1 = (|{{24{1'b0}}, direct_out_b26000103_c0_s0_use_e0_exclude_c0_s0});
wire blk26000104_r0_live = blk26000104_r0_token_q;
wire blk26000104_r0_c0_active = (blk26000104_r0_live & (!scalar_stage_r0[0]));
wire blk26000104_r0_c1_active = (blk26000104_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk26000104_r0_c2_active = (blk26000104_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire [2:0] blk26000104_commit = {blk26000104_r0_c2_active, blk26000104_r0_c1_active, blk26000104_r0_c0_active};
wire blk26000106_r0_live = blk26000106_r0_token_q;
wire [7:0] direct_out_b26000106_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000106_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b26000106_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{24{(($signed(direct_out_b26000106_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000106_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd1));
wire direct_out_b26000106_c0_s4_use_e0_exclude_c0_s4 = (direct_out_b26000106_c0_s3_use_e0_exclude_c0_s3 & direct_out_b26000106_c0_s2_use_e0_exclude_c0_s2);
wire blk26000107_r0_live = blk26000107_r0_token_q;
wire direct_out_b26000107_c0_s1_use_e0_exclude_c0_s1;
wire blk26000108_r0_live = blk26000108_r0_token_q;
wire [1:0] blk26000108_commit = {1'd0, blk26000108_r0_live};
wire direct_out_b26000108_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint15_offer_credit);
wire blk26000109_r0_live = blk26000109_r0_token_q;
wire [1:0] blk26000109_commit = {1'd0, blk26000109_r0_live};
wire blk26000109_c0_branch_use_e0;
wire blk26000110_r0_live = blk26000110_r0_token_q;
wire [1:0] blk26000110_commit = {1'd0, blk26000110_r0_live};
wire blk26000111_r0_live = blk26000111_r0_token_q;
wire [7:0] direct_out_b26000111_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000111_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{1'b0}}, direct_out_b26000111_c0_s0_use_e0_exclude_c0_s0}) != $unsigned(32'd3));
wire blk26000112_r0_live = blk26000112_r0_token_q;
wire [1:0] blk26000112_commit = {1'd0, blk26000112_r0_live};
wire direct_out_b26000112_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint6_offer_credit);
wire blk26000113_r0_live = blk26000113_r0_token_q;
wire [1:0] blk26000113_commit = {1'd0, blk26000113_r0_live};
wire direct_out_b26000113_c0_s2_use_e0_exclude_c0_s2 = (!stream_pin_endpoint15_offer_credit);
wire blk26000114_r0_live = blk26000114_r0_token_q;
wire blk26000114_r0_c0_active = (blk26000114_r0_live & (!scalar_stage_r0[0]));
wire blk26000114_r0_c1_active = (blk26000114_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd1)));
wire blk26000114_r0_c2_active = (blk26000114_r0_live & ($unsigned({{63{1'b0}}, scalar_stage_r0[0]}) == $unsigned(64'd2)));
wire blk26000114_r0_c0_commit = (blk26000114_r0_c0_active & stream_pin_endpoint15_available);
wire blk26000114_r0_c1_commit = (blk26000114_r0_c1_active & stream_pin_endpoint6_available);
wire [2:0] blk26000114_commit = {blk26000114_r0_c2_active, blk26000114_r0_c1_commit, blk26000114_r0_c0_commit};
wire blk26000114_r0_step = ((blk26000114_r0_live & ((!blk26000114_r0_c0_active) | stream_pin_endpoint15_available)) & ((!blk26000114_r0_c1_active) | stream_pin_endpoint6_available));
wire blk26000115_r0_live = blk26000115_r0_token_q;
wire blk26000115_c0_branch_use_e0;
wire blk26000117_r0_live = blk26000117_r0_token_q;
wire blk26000117_c0_branch_use_e0;
wire blk26000117_c0_branch_0f_use_e0;
wire blk26000117_c0_branch_1t_use_e0;
wire blk26000117_c0_branch_1f_use_e0;
wire blk26000119_r0_live = blk26000119_r0_token_q;
wire [7:0] direct_out_b26000119_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000119_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b26000119_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000119_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire blk26000120_r0_live = blk26000120_r0_token_q;
wire [1:0] blk26000120_commit = {1'd0, blk26000120_r0_live};
wire [7:0] direct_out_b26000120_c0_s4_use_e0_exclude_c0_s4;
wire [7:0] store_b120_c0_s5_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000120_c0_s4_use_e0_exclude_c0_s4}};
wire [23:0] direct_out_b26000120_c0_s6_use_e0_exclude_c0_s6;
wire [7:0] direct_out_b26000120_c0_s7_use_e0_exclude_c0_s7 = direct_out_b26000120_c0_s6_use_e0_exclude_c0_s6[7:0];
wire [7:0] store_b120_c0_s8_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000120_c0_s7_use_e0_exclude_c0_s7}};
wire [15:0] direct_out_b26000120_c0_s9_use_e0_exclude_c0_s9;
wire [7:0] direct_out_b26000120_c0_s10_use_e0_exclude_c0_s10 = direct_out_b26000120_c0_s9_use_e0_exclude_c0_s9[7:0];
wire [7:0] store_b120_c0_s11_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000120_c0_s10_use_e0_exclude_c0_s10}};
wire [7:0] direct_out_b26000120_c0_s12_use_e0_exclude_c0_s12;
wire [7:0] store_b120_c0_s13_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000120_c0_s12_use_e0_exclude_c0_s12}};
wire blk26000122_r0_live = blk26000122_r0_token_q;
wire [1:0] blk26000122_commit = {1'd0, blk26000122_r0_live};
wire [7:0] direct_out_b26000122_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] store_b122_c0_s1_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s0_use_e0_exclude_c0_s0}};
wire [23:0] direct_out_b26000122_c0_s2_use_e0_exclude_c0_s2;
wire [7:0] direct_out_b26000122_c0_s3_use_e0_exclude_c0_s3 = direct_out_b26000122_c0_s2_use_e0_exclude_c0_s2[7:0];
wire [7:0] store_b122_c0_s4_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s3_use_e0_exclude_c0_s3}};
wire [15:0] direct_out_b26000122_c0_s5_use_e0_exclude_c0_s5;
wire [7:0] direct_out_b26000122_c0_s6_use_e0_exclude_c0_s6 = direct_out_b26000122_c0_s5_use_e0_exclude_c0_s5[7:0];
wire [7:0] store_b122_c0_s7_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s6_use_e0_exclude_c0_s6}};
wire [7:0] direct_out_b26000122_c0_s8_use_e0_exclude_c0_s8;
wire [7:0] store_b122_c0_s9_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s8_use_e0_exclude_c0_s8}};
wire [7:0] direct_out_b26000122_c0_s10_use_e0_exclude_c0_s10;
wire [7:0] store_b122_c0_s11_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s10_use_e0_exclude_c0_s10}};
wire [23:0] direct_out_b26000122_c0_s12_use_e0_exclude_c0_s12;
wire [7:0] direct_out_b26000122_c0_s13_use_e0_exclude_c0_s13 = direct_out_b26000122_c0_s12_use_e0_exclude_c0_s12[7:0];
wire [7:0] store_b122_c0_s14_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s13_use_e0_exclude_c0_s13}};
wire [15:0] direct_out_b26000122_c0_s15_use_e0_exclude_c0_s15;
wire [7:0] direct_out_b26000122_c0_s16_use_e0_exclude_c0_s16 = direct_out_b26000122_c0_s15_use_e0_exclude_c0_s15[7:0];
wire [7:0] store_b122_c0_s17_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s16_use_e0_exclude_c0_s16}};
wire [7:0] direct_out_b26000122_c0_s18_use_e0_exclude_c0_s18;
wire [7:0] store_b122_c0_s19_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s18_use_e0_exclude_c0_s18}};
wire [7:0] direct_out_b26000122_c0_s20_use_e0_exclude_c0_s20;
wire [7:0] store_b122_c0_s21_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s20_use_e0_exclude_c0_s20}};
wire [23:0] direct_out_b26000122_c0_s22_use_e0_exclude_c0_s22;
wire [7:0] direct_out_b26000122_c0_s23_use_e0_exclude_c0_s23 = direct_out_b26000122_c0_s22_use_e0_exclude_c0_s22[7:0];
wire [7:0] store_b122_c0_s24_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s23_use_e0_exclude_c0_s23}};
wire [15:0] direct_out_b26000122_c0_s25_use_e0_exclude_c0_s25;
wire [7:0] direct_out_b26000122_c0_s26_use_e0_exclude_c0_s26 = direct_out_b26000122_c0_s25_use_e0_exclude_c0_s25[7:0];
wire [7:0] store_b122_c0_s27_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s26_use_e0_exclude_c0_s26}};
wire [7:0] direct_out_b26000122_c0_s28_use_e0_exclude_c0_s28;
wire [7:0] store_b122_c0_s29_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s28_use_e0_exclude_c0_s28}};
wire [7:0] direct_out_b26000122_c0_s30_use_e0_exclude_c0_s30;
wire [7:0] store_b122_c0_s31_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s30_use_e0_exclude_c0_s30}};
wire [23:0] direct_out_b26000122_c0_s32_use_e0_exclude_c0_s32;
wire [7:0] direct_out_b26000122_c0_s33_use_e0_exclude_c0_s33 = direct_out_b26000122_c0_s32_use_e0_exclude_c0_s32[7:0];
wire [7:0] store_b122_c0_s34_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s33_use_e0_exclude_c0_s33}};
wire [15:0] direct_out_b26000122_c0_s35_use_e0_exclude_c0_s35;
wire [7:0] direct_out_b26000122_c0_s36_use_e0_exclude_c0_s36 = direct_out_b26000122_c0_s35_use_e0_exclude_c0_s35[7:0];
wire [7:0] store_b122_c0_s37_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s36_use_e0_exclude_c0_s36}};
wire [7:0] direct_out_b26000122_c0_s38_use_e0_exclude_c0_s38;
wire [7:0] store_b122_c0_s39_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s38_use_e0_exclude_c0_s38}};
wire [29:0] direct_out_b26000122_c0_s40_use_e0_exclude_c0_s40;
wire [7:0] direct_out_b26000122_c0_s41_use_e0_exclude_c0_s41 = direct_out_b26000122_c0_s40_use_e0_exclude_c0_s40[7:0];
wire [7:0] store_b122_c0_s42_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s41_use_e0_exclude_c0_s41}};
wire [23:0] direct_out_b26000122_c0_s43_use_e0_exclude_c0_s43 = ({{2{(($signed(direct_out_b26000122_c0_s40_use_e0_exclude_c0_s40) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000122_c0_s40_use_e0_exclude_c0_s40} >> 8);
wire [7:0] direct_out_b26000122_c0_s44_use_e0_exclude_c0_s44 = direct_out_b26000122_c0_s43_use_e0_exclude_c0_s43[7:0];
wire [7:0] store_b122_c0_s45_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s44_use_e0_exclude_c0_s44}};
wire [15:0] direct_out_b26000122_c0_s46_use_e0_exclude_c0_s46 = ({{2{(($signed(direct_out_b26000122_c0_s40_use_e0_exclude_c0_s40) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000122_c0_s40_use_e0_exclude_c0_s40} >> 16);
wire [7:0] direct_out_b26000122_c0_s47_use_e0_exclude_c0_s47 = direct_out_b26000122_c0_s46_use_e0_exclude_c0_s46[7:0];
wire [7:0] store_b122_c0_s48_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s47_use_e0_exclude_c0_s47}};
wire [7:0] direct_out_b26000122_c0_s49_use_e0_exclude_c0_s49 = ({{2{(($signed(direct_out_b26000122_c0_s40_use_e0_exclude_c0_s40) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000122_c0_s40_use_e0_exclude_c0_s40} >> 24);
wire [7:0] store_b122_c0_s50_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s49_use_e0_exclude_c0_s49}};
wire [7:0] direct_out_b26000122_c0_s51_use_e0_exclude_c0_s51;
wire [7:0] store_b122_c0_s52_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s51_use_e0_exclude_c0_s51}};
wire [23:0] direct_out_b26000122_c0_s53_use_e0_exclude_c0_s53;
wire [7:0] direct_out_b26000122_c0_s54_use_e0_exclude_c0_s54 = direct_out_b26000122_c0_s53_use_e0_exclude_c0_s53[7:0];
wire [7:0] store_b122_c0_s55_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s54_use_e0_exclude_c0_s54}};
wire [15:0] direct_out_b26000122_c0_s56_use_e0_exclude_c0_s56;
wire [7:0] direct_out_b26000122_c0_s57_use_e0_exclude_c0_s57 = direct_out_b26000122_c0_s56_use_e0_exclude_c0_s56[7:0];
wire [7:0] store_b122_c0_s58_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s57_use_e0_exclude_c0_s57}};
wire [7:0] direct_out_b26000122_c0_s59_use_e0_exclude_c0_s59;
wire [7:0] store_b122_c0_s60_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s59_use_e0_exclude_c0_s59}};
wire [7:0] direct_out_b26000122_c0_s61_use_e0_exclude_c0_s61;
wire [7:0] store_b122_c0_s62_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s61_use_e0_exclude_c0_s61}};
wire [23:0] direct_out_b26000122_c0_s63_use_e0_exclude_c0_s63;
wire [7:0] direct_out_b26000122_c0_s64_use_e0_exclude_c0_s64 = direct_out_b26000122_c0_s63_use_e0_exclude_c0_s63[7:0];
wire [7:0] store_b122_c0_s65_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s64_use_e0_exclude_c0_s64}};
wire [15:0] direct_out_b26000122_c0_s66_use_e0_exclude_c0_s66;
wire [7:0] direct_out_b26000122_c0_s67_use_e0_exclude_c0_s67 = direct_out_b26000122_c0_s66_use_e0_exclude_c0_s66[7:0];
wire [7:0] store_b122_c0_s68_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s67_use_e0_exclude_c0_s67}};
wire [7:0] direct_out_b26000122_c0_s69_use_e0_exclude_c0_s69;
wire [7:0] store_b122_c0_s70_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s69_use_e0_exclude_c0_s69}};
wire [7:0] direct_out_b26000122_c0_s71_use_e0_exclude_c0_s71;
wire [7:0] store_b122_c0_s72_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s71_use_e0_exclude_c0_s71}};
wire [23:0] direct_out_b26000122_c0_s73_use_e0_exclude_c0_s73;
wire [7:0] direct_out_b26000122_c0_s74_use_e0_exclude_c0_s74 = direct_out_b26000122_c0_s73_use_e0_exclude_c0_s73[7:0];
wire [7:0] store_b122_c0_s75_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s74_use_e0_exclude_c0_s74}};
wire [15:0] direct_out_b26000122_c0_s76_use_e0_exclude_c0_s76;
wire [7:0] direct_out_b26000122_c0_s77_use_e0_exclude_c0_s77 = direct_out_b26000122_c0_s76_use_e0_exclude_c0_s76[7:0];
wire [7:0] store_b122_c0_s78_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s77_use_e0_exclude_c0_s77}};
wire [7:0] direct_out_b26000122_c0_s79_use_e0_exclude_c0_s79;
wire [7:0] store_b122_c0_s80_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s79_use_e0_exclude_c0_s79}};
wire [7:0] direct_out_b26000122_c0_s81_use_e0_exclude_c0_s81;
wire [7:0] store_b122_c0_s82_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s81_use_e0_exclude_c0_s81}};
wire [23:0] direct_out_b26000122_c0_s83_use_e0_exclude_c0_s83;
wire [7:0] direct_out_b26000122_c0_s84_use_e0_exclude_c0_s84 = direct_out_b26000122_c0_s83_use_e0_exclude_c0_s83[7:0];
wire [7:0] store_b122_c0_s85_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s84_use_e0_exclude_c0_s84}};
wire [15:0] direct_out_b26000122_c0_s86_use_e0_exclude_c0_s86;
wire [7:0] direct_out_b26000122_c0_s87_use_e0_exclude_c0_s87 = direct_out_b26000122_c0_s86_use_e0_exclude_c0_s86[7:0];
wire [7:0] store_b122_c0_s88_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s87_use_e0_exclude_c0_s87}};
wire [7:0] direct_out_b26000122_c0_s89_use_e0_exclude_c0_s89;
wire [7:0] store_b122_c0_s90_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s89_use_e0_exclude_c0_s89}};
wire [7:0] direct_out_b26000122_c0_s91_use_e0_exclude_c0_s91;
wire [7:0] store_b122_c0_s92_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s91_use_e0_exclude_c0_s91}};
wire [23:0] direct_out_b26000122_c0_s93_use_e0_exclude_c0_s93;
wire [7:0] direct_out_b26000122_c0_s94_use_e0_exclude_c0_s94 = direct_out_b26000122_c0_s93_use_e0_exclude_c0_s93[7:0];
wire [7:0] store_b122_c0_s95_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s94_use_e0_exclude_c0_s94}};
wire [15:0] direct_out_b26000122_c0_s96_use_e0_exclude_c0_s96;
wire [7:0] direct_out_b26000122_c0_s97_use_e0_exclude_c0_s97 = direct_out_b26000122_c0_s96_use_e0_exclude_c0_s96[7:0];
wire [7:0] store_b122_c0_s98_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s97_use_e0_exclude_c0_s97}};
wire [7:0] direct_out_b26000122_c0_s99_use_e0_exclude_c0_s99;
wire [7:0] store_b122_c0_s100_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s99_use_e0_exclude_c0_s99}};
wire [7:0] direct_out_b26000122_c0_s101_use_e0_exclude_c0_s101;
wire [7:0] store_b122_c0_s102_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s101_use_e0_exclude_c0_s101}};
wire [23:0] direct_out_b26000122_c0_s103_use_e0_exclude_c0_s103;
wire [7:0] direct_out_b26000122_c0_s104_use_e0_exclude_c0_s104 = direct_out_b26000122_c0_s103_use_e0_exclude_c0_s103[7:0];
wire [7:0] store_b122_c0_s105_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s104_use_e0_exclude_c0_s104}};
wire [15:0] direct_out_b26000122_c0_s106_use_e0_exclude_c0_s106;
wire [7:0] direct_out_b26000122_c0_s107_use_e0_exclude_c0_s107 = direct_out_b26000122_c0_s106_use_e0_exclude_c0_s106[7:0];
wire [7:0] store_b122_c0_s108_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s107_use_e0_exclude_c0_s107}};
wire [7:0] direct_out_b26000122_c0_s109_use_e0_exclude_c0_s109;
wire [7:0] store_b122_c0_s110_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s109_use_e0_exclude_c0_s109}};
wire [7:0] direct_out_b26000122_c0_s111_use_e0_exclude_c0_s111;
wire [7:0] store_b122_c0_s112_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s111_use_e0_exclude_c0_s111}};
wire [23:0] direct_out_b26000122_c0_s113_use_e0_exclude_c0_s113;
wire [7:0] direct_out_b26000122_c0_s114_use_e0_exclude_c0_s114 = direct_out_b26000122_c0_s113_use_e0_exclude_c0_s113[7:0];
wire [7:0] store_b122_c0_s115_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s114_use_e0_exclude_c0_s114}};
wire [15:0] direct_out_b26000122_c0_s116_use_e0_exclude_c0_s116;
wire [7:0] direct_out_b26000122_c0_s117_use_e0_exclude_c0_s117 = direct_out_b26000122_c0_s116_use_e0_exclude_c0_s116[7:0];
wire [7:0] store_b122_c0_s118_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s117_use_e0_exclude_c0_s117}};
wire [7:0] direct_out_b26000122_c0_s119_use_e0_exclude_c0_s119;
wire [7:0] store_b122_c0_s120_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s119_use_e0_exclude_c0_s119}};
wire [7:0] direct_out_b26000122_c0_s121_use_e0_exclude_c0_s121;
wire [7:0] store_b122_c0_s122_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s121_use_e0_exclude_c0_s121}};
wire [23:0] direct_out_b26000122_c0_s123_use_e0_exclude_c0_s123;
wire [7:0] direct_out_b26000122_c0_s124_use_e0_exclude_c0_s124 = direct_out_b26000122_c0_s123_use_e0_exclude_c0_s123[7:0];
wire [7:0] store_b122_c0_s125_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s124_use_e0_exclude_c0_s124}};
wire [15:0] direct_out_b26000122_c0_s126_use_e0_exclude_c0_s126;
wire [7:0] direct_out_b26000122_c0_s127_use_e0_exclude_c0_s127 = direct_out_b26000122_c0_s126_use_e0_exclude_c0_s126[7:0];
wire [7:0] store_b122_c0_s128_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s127_use_e0_exclude_c0_s127}};
wire [7:0] direct_out_b26000122_c0_s129_use_e0_exclude_c0_s129;
wire [7:0] store_b122_c0_s130_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s129_use_e0_exclude_c0_s129}};
wire [7:0] direct_out_b26000122_c0_s131_use_e0_exclude_c0_s131;
wire [7:0] store_b122_c0_s132_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s131_use_e0_exclude_c0_s131}};
wire [23:0] direct_out_b26000122_c0_s133_use_e0_exclude_c0_s133;
wire [7:0] direct_out_b26000122_c0_s134_use_e0_exclude_c0_s134 = direct_out_b26000122_c0_s133_use_e0_exclude_c0_s133[7:0];
wire [7:0] store_b122_c0_s135_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s134_use_e0_exclude_c0_s134}};
wire [15:0] direct_out_b26000122_c0_s136_use_e0_exclude_c0_s136;
wire [7:0] direct_out_b26000122_c0_s137_use_e0_exclude_c0_s137 = direct_out_b26000122_c0_s136_use_e0_exclude_c0_s136[7:0];
wire [7:0] store_b122_c0_s138_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s137_use_e0_exclude_c0_s137}};
wire [7:0] direct_out_b26000122_c0_s139_use_e0_exclude_c0_s139;
wire [7:0] store_b122_c0_s140_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000122_c0_s139_use_e0_exclude_c0_s139}};
wire direct_out_b26000122_c0_s141_use_e0_exclude_c0_s141;
wire [7:0] store_b122_c0_s142_payload_use_e0 = {{{31{1'b0}}, direct_out_b26000122_c0_s141_use_e0_exclude_c0_s141}};
wire blk26000123_r0_live = blk26000123_r0_token_q;
wire blk26000123_r0_c0_active = (blk26000123_r0_live & (!(|scalar_stage_r0)));
wire blk26000123_r0_c1_active = (blk26000123_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk26000123_r0_c2_active = (blk26000123_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk26000123_r0_c3_active = (blk26000123_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [3:0] blk26000123_commit = {blk26000123_r0_c3_active, blk26000123_r0_c2_active, blk26000123_r0_c1_active, blk26000123_r0_c0_active};
wire blk26000123_c2_branch_use_e2;
wire blk26000124_r0_live = blk26000124_r0_token_q;
wire blk26000124_c0_branch_use_e0;
wire blk26000125_r0_live = blk26000125_r0_token_q;
wire blk26000125_c0_branch_use_e0;
wire blk26000127_r0_live = blk26000127_r0_token_q;
wire [1:0] blk26000127_commit = {1'd0, blk26000127_r0_live};
wire [7:0] direct_out_b26000127_c0_s4_use_e0_exclude_c0_s4;
wire [7:0] store_b127_c0_s5_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000127_c0_s4_use_e0_exclude_c0_s4}};
wire [23:0] direct_out_b26000127_c0_s6_use_e0_exclude_c0_s6;
wire [7:0] direct_out_b26000127_c0_s7_use_e0_exclude_c0_s7 = direct_out_b26000127_c0_s6_use_e0_exclude_c0_s6[7:0];
wire [7:0] store_b127_c0_s8_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000127_c0_s7_use_e0_exclude_c0_s7}};
wire [15:0] direct_out_b26000127_c0_s9_use_e0_exclude_c0_s9;
wire [7:0] direct_out_b26000127_c0_s10_use_e0_exclude_c0_s10 = direct_out_b26000127_c0_s9_use_e0_exclude_c0_s9[7:0];
wire [7:0] store_b127_c0_s11_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000127_c0_s10_use_e0_exclude_c0_s10}};
wire [7:0] direct_out_b26000127_c0_s12_use_e0_exclude_c0_s12;
wire [7:0] store_b127_c0_s13_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000127_c0_s12_use_e0_exclude_c0_s12}};
wire blk26000128_r0_live = blk26000128_r0_token_q;
wire [7:0] direct_out_b26000128_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000128_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b26000128_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000128_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire blk26000129_r0_live = blk26000129_r0_token_q;
wire [1:0] blk26000129_commit = {1'd0, blk26000129_r0_live};
wire [7:0] direct_out_b26000129_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] store_b129_c0_s1_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s0_use_e0_exclude_c0_s0}};
wire [23:0] direct_out_b26000129_c0_s2_use_e0_exclude_c0_s2;
wire [7:0] direct_out_b26000129_c0_s3_use_e0_exclude_c0_s3 = direct_out_b26000129_c0_s2_use_e0_exclude_c0_s2[7:0];
wire [7:0] store_b129_c0_s4_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s3_use_e0_exclude_c0_s3}};
wire [15:0] direct_out_b26000129_c0_s5_use_e0_exclude_c0_s5;
wire [7:0] direct_out_b26000129_c0_s6_use_e0_exclude_c0_s6 = direct_out_b26000129_c0_s5_use_e0_exclude_c0_s5[7:0];
wire [7:0] store_b129_c0_s7_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s6_use_e0_exclude_c0_s6}};
wire [7:0] direct_out_b26000129_c0_s8_use_e0_exclude_c0_s8;
wire [7:0] store_b129_c0_s9_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s8_use_e0_exclude_c0_s8}};
wire [7:0] direct_out_b26000129_c0_s10_use_e0_exclude_c0_s10;
wire [7:0] store_b129_c0_s11_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s10_use_e0_exclude_c0_s10}};
wire [23:0] direct_out_b26000129_c0_s12_use_e0_exclude_c0_s12;
wire [7:0] direct_out_b26000129_c0_s13_use_e0_exclude_c0_s13 = direct_out_b26000129_c0_s12_use_e0_exclude_c0_s12[7:0];
wire [7:0] store_b129_c0_s14_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s13_use_e0_exclude_c0_s13}};
wire [15:0] direct_out_b26000129_c0_s15_use_e0_exclude_c0_s15;
wire [7:0] direct_out_b26000129_c0_s16_use_e0_exclude_c0_s16 = direct_out_b26000129_c0_s15_use_e0_exclude_c0_s15[7:0];
wire [7:0] store_b129_c0_s17_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s16_use_e0_exclude_c0_s16}};
wire [7:0] direct_out_b26000129_c0_s18_use_e0_exclude_c0_s18;
wire [7:0] store_b129_c0_s19_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s18_use_e0_exclude_c0_s18}};
wire [7:0] direct_out_b26000129_c0_s20_use_e0_exclude_c0_s20;
wire [7:0] store_b129_c0_s21_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s20_use_e0_exclude_c0_s20}};
wire [23:0] direct_out_b26000129_c0_s22_use_e0_exclude_c0_s22;
wire [7:0] direct_out_b26000129_c0_s23_use_e0_exclude_c0_s23 = direct_out_b26000129_c0_s22_use_e0_exclude_c0_s22[7:0];
wire [7:0] store_b129_c0_s24_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s23_use_e0_exclude_c0_s23}};
wire [15:0] direct_out_b26000129_c0_s25_use_e0_exclude_c0_s25;
wire [7:0] direct_out_b26000129_c0_s26_use_e0_exclude_c0_s26 = direct_out_b26000129_c0_s25_use_e0_exclude_c0_s25[7:0];
wire [7:0] store_b129_c0_s27_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s26_use_e0_exclude_c0_s26}};
wire [7:0] direct_out_b26000129_c0_s28_use_e0_exclude_c0_s28;
wire [7:0] store_b129_c0_s29_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s28_use_e0_exclude_c0_s28}};
wire [7:0] direct_out_b26000129_c0_s30_use_e0_exclude_c0_s30;
wire [7:0] store_b129_c0_s31_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s30_use_e0_exclude_c0_s30}};
wire [23:0] direct_out_b26000129_c0_s32_use_e0_exclude_c0_s32;
wire [7:0] direct_out_b26000129_c0_s33_use_e0_exclude_c0_s33 = direct_out_b26000129_c0_s32_use_e0_exclude_c0_s32[7:0];
wire [7:0] store_b129_c0_s34_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s33_use_e0_exclude_c0_s33}};
wire [15:0] direct_out_b26000129_c0_s35_use_e0_exclude_c0_s35;
wire [7:0] direct_out_b26000129_c0_s36_use_e0_exclude_c0_s36 = direct_out_b26000129_c0_s35_use_e0_exclude_c0_s35[7:0];
wire [7:0] store_b129_c0_s37_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s36_use_e0_exclude_c0_s36}};
wire [7:0] direct_out_b26000129_c0_s38_use_e0_exclude_c0_s38;
wire [7:0] store_b129_c0_s39_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s38_use_e0_exclude_c0_s38}};
wire [29:0] direct_out_b26000129_c0_s40_use_e0_exclude_c0_s40;
wire [7:0] direct_out_b26000129_c0_s41_use_e0_exclude_c0_s41 = direct_out_b26000129_c0_s40_use_e0_exclude_c0_s40[7:0];
wire [7:0] store_b129_c0_s42_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s41_use_e0_exclude_c0_s41}};
wire [23:0] direct_out_b26000129_c0_s43_use_e0_exclude_c0_s43 = ({{2{(($signed(direct_out_b26000129_c0_s40_use_e0_exclude_c0_s40) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000129_c0_s40_use_e0_exclude_c0_s40} >> 8);
wire [7:0] direct_out_b26000129_c0_s44_use_e0_exclude_c0_s44 = direct_out_b26000129_c0_s43_use_e0_exclude_c0_s43[7:0];
wire [7:0] store_b129_c0_s45_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s44_use_e0_exclude_c0_s44}};
wire [15:0] direct_out_b26000129_c0_s46_use_e0_exclude_c0_s46 = ({{2{(($signed(direct_out_b26000129_c0_s40_use_e0_exclude_c0_s40) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000129_c0_s40_use_e0_exclude_c0_s40} >> 16);
wire [7:0] direct_out_b26000129_c0_s47_use_e0_exclude_c0_s47 = direct_out_b26000129_c0_s46_use_e0_exclude_c0_s46[7:0];
wire [7:0] store_b129_c0_s48_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s47_use_e0_exclude_c0_s47}};
wire [7:0] direct_out_b26000129_c0_s49_use_e0_exclude_c0_s49 = ({{2{(($signed(direct_out_b26000129_c0_s40_use_e0_exclude_c0_s40) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000129_c0_s40_use_e0_exclude_c0_s40} >> 24);
wire [7:0] store_b129_c0_s50_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s49_use_e0_exclude_c0_s49}};
wire [7:0] direct_out_b26000129_c0_s51_use_e0_exclude_c0_s51;
wire [7:0] store_b129_c0_s52_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s51_use_e0_exclude_c0_s51}};
wire [23:0] direct_out_b26000129_c0_s53_use_e0_exclude_c0_s53;
wire [7:0] direct_out_b26000129_c0_s54_use_e0_exclude_c0_s54 = direct_out_b26000129_c0_s53_use_e0_exclude_c0_s53[7:0];
wire [7:0] store_b129_c0_s55_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s54_use_e0_exclude_c0_s54}};
wire [15:0] direct_out_b26000129_c0_s56_use_e0_exclude_c0_s56;
wire [7:0] direct_out_b26000129_c0_s57_use_e0_exclude_c0_s57 = direct_out_b26000129_c0_s56_use_e0_exclude_c0_s56[7:0];
wire [7:0] store_b129_c0_s58_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s57_use_e0_exclude_c0_s57}};
wire [7:0] direct_out_b26000129_c0_s59_use_e0_exclude_c0_s59;
wire [7:0] store_b129_c0_s60_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s59_use_e0_exclude_c0_s59}};
wire [7:0] direct_out_b26000129_c0_s61_use_e0_exclude_c0_s61;
wire [7:0] store_b129_c0_s62_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s61_use_e0_exclude_c0_s61}};
wire [23:0] direct_out_b26000129_c0_s63_use_e0_exclude_c0_s63;
wire [7:0] direct_out_b26000129_c0_s64_use_e0_exclude_c0_s64 = direct_out_b26000129_c0_s63_use_e0_exclude_c0_s63[7:0];
wire [7:0] store_b129_c0_s65_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s64_use_e0_exclude_c0_s64}};
wire [15:0] direct_out_b26000129_c0_s66_use_e0_exclude_c0_s66;
wire [7:0] direct_out_b26000129_c0_s67_use_e0_exclude_c0_s67 = direct_out_b26000129_c0_s66_use_e0_exclude_c0_s66[7:0];
wire [7:0] store_b129_c0_s68_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s67_use_e0_exclude_c0_s67}};
wire [7:0] direct_out_b26000129_c0_s69_use_e0_exclude_c0_s69;
wire [7:0] store_b129_c0_s70_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s69_use_e0_exclude_c0_s69}};
wire [7:0] direct_out_b26000129_c0_s71_use_e0_exclude_c0_s71;
wire [7:0] store_b129_c0_s72_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s71_use_e0_exclude_c0_s71}};
wire [23:0] direct_out_b26000129_c0_s73_use_e0_exclude_c0_s73;
wire [7:0] direct_out_b26000129_c0_s74_use_e0_exclude_c0_s74 = direct_out_b26000129_c0_s73_use_e0_exclude_c0_s73[7:0];
wire [7:0] store_b129_c0_s75_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s74_use_e0_exclude_c0_s74}};
wire [15:0] direct_out_b26000129_c0_s76_use_e0_exclude_c0_s76;
wire [7:0] direct_out_b26000129_c0_s77_use_e0_exclude_c0_s77 = direct_out_b26000129_c0_s76_use_e0_exclude_c0_s76[7:0];
wire [7:0] store_b129_c0_s78_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s77_use_e0_exclude_c0_s77}};
wire [7:0] direct_out_b26000129_c0_s79_use_e0_exclude_c0_s79;
wire [7:0] store_b129_c0_s80_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s79_use_e0_exclude_c0_s79}};
wire [7:0] direct_out_b26000129_c0_s81_use_e0_exclude_c0_s81;
wire [7:0] store_b129_c0_s82_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s81_use_e0_exclude_c0_s81}};
wire [23:0] direct_out_b26000129_c0_s83_use_e0_exclude_c0_s83;
wire [7:0] direct_out_b26000129_c0_s84_use_e0_exclude_c0_s84 = direct_out_b26000129_c0_s83_use_e0_exclude_c0_s83[7:0];
wire [7:0] store_b129_c0_s85_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s84_use_e0_exclude_c0_s84}};
wire [15:0] direct_out_b26000129_c0_s86_use_e0_exclude_c0_s86;
wire [7:0] direct_out_b26000129_c0_s87_use_e0_exclude_c0_s87 = direct_out_b26000129_c0_s86_use_e0_exclude_c0_s86[7:0];
wire [7:0] store_b129_c0_s88_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s87_use_e0_exclude_c0_s87}};
wire [7:0] direct_out_b26000129_c0_s89_use_e0_exclude_c0_s89;
wire [7:0] store_b129_c0_s90_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s89_use_e0_exclude_c0_s89}};
wire [7:0] direct_out_b26000129_c0_s91_use_e0_exclude_c0_s91;
wire [7:0] store_b129_c0_s92_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s91_use_e0_exclude_c0_s91}};
wire [23:0] direct_out_b26000129_c0_s93_use_e0_exclude_c0_s93;
wire [7:0] direct_out_b26000129_c0_s94_use_e0_exclude_c0_s94 = direct_out_b26000129_c0_s93_use_e0_exclude_c0_s93[7:0];
wire [7:0] store_b129_c0_s95_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s94_use_e0_exclude_c0_s94}};
wire [15:0] direct_out_b26000129_c0_s96_use_e0_exclude_c0_s96;
wire [7:0] direct_out_b26000129_c0_s97_use_e0_exclude_c0_s97 = direct_out_b26000129_c0_s96_use_e0_exclude_c0_s96[7:0];
wire [7:0] store_b129_c0_s98_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s97_use_e0_exclude_c0_s97}};
wire [7:0] direct_out_b26000129_c0_s99_use_e0_exclude_c0_s99;
wire [7:0] store_b129_c0_s100_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s99_use_e0_exclude_c0_s99}};
wire [7:0] direct_out_b26000129_c0_s101_use_e0_exclude_c0_s101;
wire [7:0] store_b129_c0_s102_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s101_use_e0_exclude_c0_s101}};
wire [23:0] direct_out_b26000129_c0_s103_use_e0_exclude_c0_s103;
wire [7:0] direct_out_b26000129_c0_s104_use_e0_exclude_c0_s104 = direct_out_b26000129_c0_s103_use_e0_exclude_c0_s103[7:0];
wire [7:0] store_b129_c0_s105_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s104_use_e0_exclude_c0_s104}};
wire [15:0] direct_out_b26000129_c0_s106_use_e0_exclude_c0_s106;
wire [7:0] direct_out_b26000129_c0_s107_use_e0_exclude_c0_s107 = direct_out_b26000129_c0_s106_use_e0_exclude_c0_s106[7:0];
wire [7:0] store_b129_c0_s108_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s107_use_e0_exclude_c0_s107}};
wire [7:0] direct_out_b26000129_c0_s109_use_e0_exclude_c0_s109;
wire [7:0] store_b129_c0_s110_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s109_use_e0_exclude_c0_s109}};
wire [7:0] direct_out_b26000129_c0_s111_use_e0_exclude_c0_s111;
wire [7:0] store_b129_c0_s112_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s111_use_e0_exclude_c0_s111}};
wire [23:0] direct_out_b26000129_c0_s113_use_e0_exclude_c0_s113;
wire [7:0] direct_out_b26000129_c0_s114_use_e0_exclude_c0_s114 = direct_out_b26000129_c0_s113_use_e0_exclude_c0_s113[7:0];
wire [7:0] store_b129_c0_s115_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s114_use_e0_exclude_c0_s114}};
wire [15:0] direct_out_b26000129_c0_s116_use_e0_exclude_c0_s116;
wire [7:0] direct_out_b26000129_c0_s117_use_e0_exclude_c0_s117 = direct_out_b26000129_c0_s116_use_e0_exclude_c0_s116[7:0];
wire [7:0] store_b129_c0_s118_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s117_use_e0_exclude_c0_s117}};
wire [7:0] direct_out_b26000129_c0_s119_use_e0_exclude_c0_s119;
wire [7:0] store_b129_c0_s120_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s119_use_e0_exclude_c0_s119}};
wire [7:0] direct_out_b26000129_c0_s121_use_e0_exclude_c0_s121;
wire [7:0] store_b129_c0_s122_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s121_use_e0_exclude_c0_s121}};
wire [23:0] direct_out_b26000129_c0_s123_use_e0_exclude_c0_s123;
wire [7:0] direct_out_b26000129_c0_s124_use_e0_exclude_c0_s124 = direct_out_b26000129_c0_s123_use_e0_exclude_c0_s123[7:0];
wire [7:0] store_b129_c0_s125_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s124_use_e0_exclude_c0_s124}};
wire [15:0] direct_out_b26000129_c0_s126_use_e0_exclude_c0_s126;
wire [7:0] direct_out_b26000129_c0_s127_use_e0_exclude_c0_s127 = direct_out_b26000129_c0_s126_use_e0_exclude_c0_s126[7:0];
wire [7:0] store_b129_c0_s128_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s127_use_e0_exclude_c0_s127}};
wire [7:0] direct_out_b26000129_c0_s129_use_e0_exclude_c0_s129;
wire [7:0] store_b129_c0_s130_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s129_use_e0_exclude_c0_s129}};
wire [7:0] direct_out_b26000129_c0_s131_use_e0_exclude_c0_s131;
wire [7:0] store_b129_c0_s132_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s131_use_e0_exclude_c0_s131}};
wire [23:0] direct_out_b26000129_c0_s133_use_e0_exclude_c0_s133;
wire [7:0] direct_out_b26000129_c0_s134_use_e0_exclude_c0_s134 = direct_out_b26000129_c0_s133_use_e0_exclude_c0_s133[7:0];
wire [7:0] store_b129_c0_s135_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s134_use_e0_exclude_c0_s134}};
wire [15:0] direct_out_b26000129_c0_s136_use_e0_exclude_c0_s136;
wire [7:0] direct_out_b26000129_c0_s137_use_e0_exclude_c0_s137 = direct_out_b26000129_c0_s136_use_e0_exclude_c0_s136[7:0];
wire [7:0] store_b129_c0_s138_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s137_use_e0_exclude_c0_s137}};
wire [7:0] direct_out_b26000129_c0_s139_use_e0_exclude_c0_s139;
wire [7:0] store_b129_c0_s140_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000129_c0_s139_use_e0_exclude_c0_s139}};
wire direct_out_b26000129_c0_s141_use_e0_exclude_c0_s141;
wire [7:0] store_b129_c0_s142_payload_use_e0 = {{{31{1'b0}}, direct_out_b26000129_c0_s141_use_e0_exclude_c0_s141}};
wire blk26000130_r0_live = blk26000130_r0_token_q;
wire blk26000130_r0_c0_active = (blk26000130_r0_live & (!(|scalar_stage_r0)));
wire blk26000130_r0_c1_active = (blk26000130_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd1)));
wire blk26000130_r0_c2_active = (blk26000130_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd2)));
wire blk26000130_r0_c3_active = (blk26000130_r0_live & ($unsigned({{62{1'b0}}, scalar_stage_r0}) == $unsigned(64'd3)));
wire [3:0] blk26000130_commit = {blk26000130_r0_c3_active, blk26000130_r0_c2_active, blk26000130_r0_c1_active, blk26000130_r0_c0_active};
wire blk26000130_c2_branch_use_e2;
wire blk26000131_r0_live = blk26000131_r0_token_q;
wire blk26000131_c0_branch_use_e0;
wire blk26000132_r0_live = blk26000132_r0_token_q;
wire blk26000132_c0_branch_use_e0;
wire blk26000134_r0_live = blk26000134_r0_token_q;
wire [1:0] blk26000134_commit = {1'd0, blk26000134_r0_live};
wire [7:0] direct_out_b26000134_c0_s4_use_e0_exclude_c0_s4;
wire [7:0] store_b134_c0_s5_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000134_c0_s4_use_e0_exclude_c0_s4}};
wire [23:0] direct_out_b26000134_c0_s6_use_e0_exclude_c0_s6;
wire [7:0] direct_out_b26000134_c0_s7_use_e0_exclude_c0_s7 = direct_out_b26000134_c0_s6_use_e0_exclude_c0_s6[7:0];
wire [7:0] store_b134_c0_s8_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000134_c0_s7_use_e0_exclude_c0_s7}};
wire [15:0] direct_out_b26000134_c0_s9_use_e0_exclude_c0_s9;
wire [7:0] direct_out_b26000134_c0_s10_use_e0_exclude_c0_s10 = direct_out_b26000134_c0_s9_use_e0_exclude_c0_s9[7:0];
wire [7:0] store_b134_c0_s11_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000134_c0_s10_use_e0_exclude_c0_s10}};
wire [7:0] direct_out_b26000134_c0_s12_use_e0_exclude_c0_s12;
wire [7:0] store_b134_c0_s13_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000134_c0_s12_use_e0_exclude_c0_s12}};
wire blk26000135_r0_live = blk26000135_r0_token_q;
wire [7:0] direct_out_b26000135_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000135_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{24{(($signed(direct_out_b26000135_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000135_c0_s0_use_e0_exclude_c0_s0}) == $unsigned(32'd2));
wire [1:0] direct_out_b26000135_c0_s2_use_e0_exclude_c0_s2 = 2'd2;
wire blk26000136_r0_live = blk26000136_r0_token_q;
wire [1:0] blk26000136_commit = {1'd0, blk26000136_r0_live};
wire [7:0] direct_out_b26000136_c0_s0_use_e0_exclude_c0_s0;
wire [7:0] store_b136_c0_s1_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s0_use_e0_exclude_c0_s0}};
wire [23:0] direct_out_b26000136_c0_s2_use_e0_exclude_c0_s2;
wire [7:0] direct_out_b26000136_c0_s3_use_e0_exclude_c0_s3 = direct_out_b26000136_c0_s2_use_e0_exclude_c0_s2[7:0];
wire [7:0] store_b136_c0_s4_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s3_use_e0_exclude_c0_s3}};
wire [15:0] direct_out_b26000136_c0_s5_use_e0_exclude_c0_s5;
wire [7:0] direct_out_b26000136_c0_s6_use_e0_exclude_c0_s6 = direct_out_b26000136_c0_s5_use_e0_exclude_c0_s5[7:0];
wire [7:0] store_b136_c0_s7_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s6_use_e0_exclude_c0_s6}};
wire [7:0] direct_out_b26000136_c0_s8_use_e0_exclude_c0_s8;
wire [7:0] store_b136_c0_s9_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s8_use_e0_exclude_c0_s8}};
wire [7:0] direct_out_b26000136_c0_s10_use_e0_exclude_c0_s10;
wire [7:0] store_b136_c0_s11_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s10_use_e0_exclude_c0_s10}};
wire [23:0] direct_out_b26000136_c0_s12_use_e0_exclude_c0_s12;
wire [7:0] direct_out_b26000136_c0_s13_use_e0_exclude_c0_s13 = direct_out_b26000136_c0_s12_use_e0_exclude_c0_s12[7:0];
wire [7:0] store_b136_c0_s14_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s13_use_e0_exclude_c0_s13}};
wire [15:0] direct_out_b26000136_c0_s15_use_e0_exclude_c0_s15;
wire [7:0] direct_out_b26000136_c0_s16_use_e0_exclude_c0_s16 = direct_out_b26000136_c0_s15_use_e0_exclude_c0_s15[7:0];
wire [7:0] store_b136_c0_s17_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s16_use_e0_exclude_c0_s16}};
wire [7:0] direct_out_b26000136_c0_s18_use_e0_exclude_c0_s18;
wire [7:0] store_b136_c0_s19_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s18_use_e0_exclude_c0_s18}};
wire [7:0] direct_out_b26000136_c0_s20_use_e0_exclude_c0_s20;
wire [7:0] store_b136_c0_s21_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s20_use_e0_exclude_c0_s20}};
wire [23:0] direct_out_b26000136_c0_s22_use_e0_exclude_c0_s22;
wire [7:0] direct_out_b26000136_c0_s23_use_e0_exclude_c0_s23 = direct_out_b26000136_c0_s22_use_e0_exclude_c0_s22[7:0];
wire [7:0] store_b136_c0_s24_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s23_use_e0_exclude_c0_s23}};
wire [15:0] direct_out_b26000136_c0_s25_use_e0_exclude_c0_s25;
wire [7:0] direct_out_b26000136_c0_s26_use_e0_exclude_c0_s26 = direct_out_b26000136_c0_s25_use_e0_exclude_c0_s25[7:0];
wire [7:0] store_b136_c0_s27_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s26_use_e0_exclude_c0_s26}};
wire [7:0] direct_out_b26000136_c0_s28_use_e0_exclude_c0_s28;
wire [7:0] store_b136_c0_s29_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s28_use_e0_exclude_c0_s28}};
wire [7:0] direct_out_b26000136_c0_s30_use_e0_exclude_c0_s30;
wire [7:0] store_b136_c0_s31_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s30_use_e0_exclude_c0_s30}};
wire [23:0] direct_out_b26000136_c0_s32_use_e0_exclude_c0_s32;
wire [7:0] direct_out_b26000136_c0_s33_use_e0_exclude_c0_s33 = direct_out_b26000136_c0_s32_use_e0_exclude_c0_s32[7:0];
wire [7:0] store_b136_c0_s34_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s33_use_e0_exclude_c0_s33}};
wire [15:0] direct_out_b26000136_c0_s35_use_e0_exclude_c0_s35;
wire [7:0] direct_out_b26000136_c0_s36_use_e0_exclude_c0_s36 = direct_out_b26000136_c0_s35_use_e0_exclude_c0_s35[7:0];
wire [7:0] store_b136_c0_s37_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s36_use_e0_exclude_c0_s36}};
wire [7:0] direct_out_b26000136_c0_s38_use_e0_exclude_c0_s38;
wire [7:0] store_b136_c0_s39_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s38_use_e0_exclude_c0_s38}};
wire [29:0] direct_out_b26000136_c0_s40_use_e0_exclude_c0_s40;
wire [7:0] direct_out_b26000136_c0_s41_use_e0_exclude_c0_s41 = direct_out_b26000136_c0_s40_use_e0_exclude_c0_s40[7:0];
wire [7:0] store_b136_c0_s42_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s41_use_e0_exclude_c0_s41}};
wire [23:0] direct_out_b26000136_c0_s43_use_e0_exclude_c0_s43 = ({{2{(($signed(direct_out_b26000136_c0_s40_use_e0_exclude_c0_s40) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000136_c0_s40_use_e0_exclude_c0_s40} >> 8);
wire [7:0] direct_out_b26000136_c0_s44_use_e0_exclude_c0_s44 = direct_out_b26000136_c0_s43_use_e0_exclude_c0_s43[7:0];
wire [7:0] store_b136_c0_s45_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s44_use_e0_exclude_c0_s44}};
wire [15:0] direct_out_b26000136_c0_s46_use_e0_exclude_c0_s46 = ({{2{(($signed(direct_out_b26000136_c0_s40_use_e0_exclude_c0_s40) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000136_c0_s40_use_e0_exclude_c0_s40} >> 16);
wire [7:0] direct_out_b26000136_c0_s47_use_e0_exclude_c0_s47 = direct_out_b26000136_c0_s46_use_e0_exclude_c0_s46[7:0];
wire [7:0] store_b136_c0_s48_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s47_use_e0_exclude_c0_s47}};
wire [7:0] direct_out_b26000136_c0_s49_use_e0_exclude_c0_s49 = ({{2{(($signed(direct_out_b26000136_c0_s40_use_e0_exclude_c0_s40) < 30'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000136_c0_s40_use_e0_exclude_c0_s40} >> 24);
wire [7:0] store_b136_c0_s50_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s49_use_e0_exclude_c0_s49}};
wire [7:0] direct_out_b26000136_c0_s51_use_e0_exclude_c0_s51;
wire [7:0] store_b136_c0_s52_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s51_use_e0_exclude_c0_s51}};
wire [23:0] direct_out_b26000136_c0_s53_use_e0_exclude_c0_s53;
wire [7:0] direct_out_b26000136_c0_s54_use_e0_exclude_c0_s54 = direct_out_b26000136_c0_s53_use_e0_exclude_c0_s53[7:0];
wire [7:0] store_b136_c0_s55_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s54_use_e0_exclude_c0_s54}};
wire [15:0] direct_out_b26000136_c0_s56_use_e0_exclude_c0_s56;
wire [7:0] direct_out_b26000136_c0_s57_use_e0_exclude_c0_s57 = direct_out_b26000136_c0_s56_use_e0_exclude_c0_s56[7:0];
wire [7:0] store_b136_c0_s58_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s57_use_e0_exclude_c0_s57}};
wire [7:0] direct_out_b26000136_c0_s59_use_e0_exclude_c0_s59;
wire [7:0] store_b136_c0_s60_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s59_use_e0_exclude_c0_s59}};
wire [7:0] direct_out_b26000136_c0_s61_use_e0_exclude_c0_s61;
wire [7:0] store_b136_c0_s62_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s61_use_e0_exclude_c0_s61}};
wire [23:0] direct_out_b26000136_c0_s63_use_e0_exclude_c0_s63;
wire [7:0] direct_out_b26000136_c0_s64_use_e0_exclude_c0_s64 = direct_out_b26000136_c0_s63_use_e0_exclude_c0_s63[7:0];
wire [7:0] store_b136_c0_s65_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s64_use_e0_exclude_c0_s64}};
wire [15:0] direct_out_b26000136_c0_s66_use_e0_exclude_c0_s66;
wire [7:0] direct_out_b26000136_c0_s67_use_e0_exclude_c0_s67 = direct_out_b26000136_c0_s66_use_e0_exclude_c0_s66[7:0];
wire [7:0] store_b136_c0_s68_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s67_use_e0_exclude_c0_s67}};
wire [7:0] direct_out_b26000136_c0_s69_use_e0_exclude_c0_s69;
wire [7:0] store_b136_c0_s70_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s69_use_e0_exclude_c0_s69}};
wire [7:0] direct_out_b26000136_c0_s71_use_e0_exclude_c0_s71;
wire [7:0] store_b136_c0_s72_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s71_use_e0_exclude_c0_s71}};
wire [23:0] direct_out_b26000136_c0_s73_use_e0_exclude_c0_s73;
wire [7:0] direct_out_b26000136_c0_s74_use_e0_exclude_c0_s74 = direct_out_b26000136_c0_s73_use_e0_exclude_c0_s73[7:0];
wire [7:0] store_b136_c0_s75_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s74_use_e0_exclude_c0_s74}};
wire [15:0] direct_out_b26000136_c0_s76_use_e0_exclude_c0_s76;
wire [7:0] direct_out_b26000136_c0_s77_use_e0_exclude_c0_s77 = direct_out_b26000136_c0_s76_use_e0_exclude_c0_s76[7:0];
wire [7:0] store_b136_c0_s78_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s77_use_e0_exclude_c0_s77}};
wire [7:0] direct_out_b26000136_c0_s79_use_e0_exclude_c0_s79;
wire [7:0] store_b136_c0_s80_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s79_use_e0_exclude_c0_s79}};
wire [7:0] direct_out_b26000136_c0_s81_use_e0_exclude_c0_s81;
wire [7:0] store_b136_c0_s82_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s81_use_e0_exclude_c0_s81}};
wire [23:0] direct_out_b26000136_c0_s83_use_e0_exclude_c0_s83;
wire [7:0] direct_out_b26000136_c0_s84_use_e0_exclude_c0_s84 = direct_out_b26000136_c0_s83_use_e0_exclude_c0_s83[7:0];
wire [7:0] store_b136_c0_s85_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s84_use_e0_exclude_c0_s84}};
wire [15:0] direct_out_b26000136_c0_s86_use_e0_exclude_c0_s86;
wire [7:0] direct_out_b26000136_c0_s87_use_e0_exclude_c0_s87 = direct_out_b26000136_c0_s86_use_e0_exclude_c0_s86[7:0];
wire [7:0] store_b136_c0_s88_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s87_use_e0_exclude_c0_s87}};
wire [7:0] direct_out_b26000136_c0_s89_use_e0_exclude_c0_s89;
wire [7:0] store_b136_c0_s90_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s89_use_e0_exclude_c0_s89}};
wire [7:0] direct_out_b26000136_c0_s91_use_e0_exclude_c0_s91;
wire [7:0] store_b136_c0_s92_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s91_use_e0_exclude_c0_s91}};
wire [23:0] direct_out_b26000136_c0_s93_use_e0_exclude_c0_s93;
wire [7:0] direct_out_b26000136_c0_s94_use_e0_exclude_c0_s94 = direct_out_b26000136_c0_s93_use_e0_exclude_c0_s93[7:0];
wire [7:0] store_b136_c0_s95_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s94_use_e0_exclude_c0_s94}};
wire [15:0] direct_out_b26000136_c0_s96_use_e0_exclude_c0_s96;
wire [7:0] direct_out_b26000136_c0_s97_use_e0_exclude_c0_s97 = direct_out_b26000136_c0_s96_use_e0_exclude_c0_s96[7:0];
wire [7:0] store_b136_c0_s98_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s97_use_e0_exclude_c0_s97}};
wire [7:0] direct_out_b26000136_c0_s99_use_e0_exclude_c0_s99;
wire [7:0] store_b136_c0_s100_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s99_use_e0_exclude_c0_s99}};
wire [7:0] direct_out_b26000136_c0_s101_use_e0_exclude_c0_s101;
wire [7:0] store_b136_c0_s102_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s101_use_e0_exclude_c0_s101}};
wire [23:0] direct_out_b26000136_c0_s103_use_e0_exclude_c0_s103;
wire [7:0] direct_out_b26000136_c0_s104_use_e0_exclude_c0_s104 = direct_out_b26000136_c0_s103_use_e0_exclude_c0_s103[7:0];
wire [7:0] store_b136_c0_s105_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s104_use_e0_exclude_c0_s104}};
wire [15:0] direct_out_b26000136_c0_s106_use_e0_exclude_c0_s106;
wire [7:0] direct_out_b26000136_c0_s107_use_e0_exclude_c0_s107 = direct_out_b26000136_c0_s106_use_e0_exclude_c0_s106[7:0];
wire [7:0] store_b136_c0_s108_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s107_use_e0_exclude_c0_s107}};
wire [7:0] direct_out_b26000136_c0_s109_use_e0_exclude_c0_s109;
wire [7:0] store_b136_c0_s110_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s109_use_e0_exclude_c0_s109}};
wire [7:0] direct_out_b26000136_c0_s111_use_e0_exclude_c0_s111;
wire [7:0] store_b136_c0_s112_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s111_use_e0_exclude_c0_s111}};
wire [23:0] direct_out_b26000136_c0_s113_use_e0_exclude_c0_s113;
wire [7:0] direct_out_b26000136_c0_s114_use_e0_exclude_c0_s114 = direct_out_b26000136_c0_s113_use_e0_exclude_c0_s113[7:0];
wire [7:0] store_b136_c0_s115_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s114_use_e0_exclude_c0_s114}};
wire [15:0] direct_out_b26000136_c0_s116_use_e0_exclude_c0_s116;
wire [7:0] direct_out_b26000136_c0_s117_use_e0_exclude_c0_s117 = direct_out_b26000136_c0_s116_use_e0_exclude_c0_s116[7:0];
wire [7:0] store_b136_c0_s118_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s117_use_e0_exclude_c0_s117}};
wire [7:0] direct_out_b26000136_c0_s119_use_e0_exclude_c0_s119;
wire [7:0] store_b136_c0_s120_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s119_use_e0_exclude_c0_s119}};
wire [7:0] direct_out_b26000136_c0_s121_use_e0_exclude_c0_s121;
wire [7:0] store_b136_c0_s122_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s121_use_e0_exclude_c0_s121}};
wire [23:0] direct_out_b26000136_c0_s123_use_e0_exclude_c0_s123;
wire [7:0] direct_out_b26000136_c0_s124_use_e0_exclude_c0_s124 = direct_out_b26000136_c0_s123_use_e0_exclude_c0_s123[7:0];
wire [7:0] store_b136_c0_s125_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s124_use_e0_exclude_c0_s124}};
wire [15:0] direct_out_b26000136_c0_s126_use_e0_exclude_c0_s126;
wire [7:0] direct_out_b26000136_c0_s127_use_e0_exclude_c0_s127 = direct_out_b26000136_c0_s126_use_e0_exclude_c0_s126[7:0];
wire [7:0] store_b136_c0_s128_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s127_use_e0_exclude_c0_s127}};
wire [7:0] direct_out_b26000136_c0_s129_use_e0_exclude_c0_s129;
wire [7:0] store_b136_c0_s130_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s129_use_e0_exclude_c0_s129}};
wire [7:0] direct_out_b26000136_c0_s131_use_e0_exclude_c0_s131;
wire [7:0] store_b136_c0_s132_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s131_use_e0_exclude_c0_s131}};
wire [23:0] direct_out_b26000136_c0_s133_use_e0_exclude_c0_s133;
wire [7:0] direct_out_b26000136_c0_s134_use_e0_exclude_c0_s134 = direct_out_b26000136_c0_s133_use_e0_exclude_c0_s133[7:0];
wire [7:0] store_b136_c0_s135_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s134_use_e0_exclude_c0_s134}};
wire [15:0] direct_out_b26000136_c0_s136_use_e0_exclude_c0_s136;
wire [7:0] direct_out_b26000136_c0_s137_use_e0_exclude_c0_s137 = direct_out_b26000136_c0_s136_use_e0_exclude_c0_s136[7:0];
wire [7:0] store_b136_c0_s138_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s137_use_e0_exclude_c0_s137}};
wire [7:0] direct_out_b26000136_c0_s139_use_e0_exclude_c0_s139;
wire [7:0] store_b136_c0_s140_payload_use_e0 = {{{24{1'b0}}, direct_out_b26000136_c0_s139_use_e0_exclude_c0_s139}};
wire direct_out_b26000136_c0_s141_use_e0_exclude_c0_s141;
wire [7:0] store_b136_c0_s142_payload_use_e0 = {{{31{1'b0}}, direct_out_b26000136_c0_s141_use_e0_exclude_c0_s141}};
wire blk26000137_r0_live = blk26000137_r0_token_q;
wire [1:0] blk26000137_commit = {1'd0, blk26000137_r0_live};
wire [7:0] direct_out_b26000137_c0_s0_use_e0_exclude_c0_s0;
wire direct_out_b26000137_c0_s1_use_e0_exclude_c0_s1 = (!(|{{24{(($signed(direct_out_b26000137_c0_s0_use_e0_exclude_c0_s0) < 8'sd0) ? 1'b1 : 1'b0)}}, direct_out_b26000137_c0_s0_use_e0_exclude_c0_s0}));
wire direct_out_b26000137_c0_s2_use_e0_exclude_c0_s2;
wire direct_out_b26000137_c0_s3_use_e0_exclude_c0_s3 = (!direct_out_b26000137_c0_s2_use_e0_exclude_c0_s2);
wire blk26000001_r0_take_0 = (blk26000001_r0_c2_active & blk26000001_c2_branch_use_e2);
wire blk26000001_r0_take_1 = (blk26000001_r0_c2_active & (!blk26000001_c2_branch_use_e2));
wire blk26000002_r0_take_0 = (blk26000002_r0_live & direct_out_b26000002_c0_s2_use_e0_exclude_c0_s2);
wire blk26000002_r0_take_1 = (blk26000002_r0_live & (!direct_out_b26000002_c0_s2_use_e0_exclude_c0_s2));
wire blk26000003_r0_take_0 = (blk26000003_r0_live & direct_out_b26000003_c0_s0_use_e0_exclude_c0_s0);
wire blk26000003_r0_take_1 = (blk26000003_r0_live & (!direct_out_b26000003_c0_s0_use_e0_exclude_c0_s0));
wire blk26000004_r0_take_0 = (blk26000004_r0_live & direct_out_b26000004_c0_s0_use_e0_exclude_c0_s0);
wire blk26000004_r0_take_1 = (blk26000004_r0_live & (!direct_out_b26000004_c0_s0_use_e0_exclude_c0_s0));
wire blk26000005_r0_take_0 = (blk26000005_r0_live & direct_out_b26000005_c0_s0_use_e0_exclude_c0_s0);
wire blk26000005_r0_take_1 = (blk26000005_r0_live & (!direct_out_b26000005_c0_s0_use_e0_exclude_c0_s0));
wire blk26000006_r0_take_0 = (blk26000006_r0_live & direct_out_b26000006_c0_s0_use_e0_exclude_c0_s0);
wire blk26000006_r0_take_1 = (blk26000006_r0_live & (!direct_out_b26000006_c0_s0_use_e0_exclude_c0_s0));
wire blk26000007_r0_take_0 = (blk26000007_r0_live & direct_out_b26000007_c0_s0_use_e0_exclude_c0_s0);
wire blk26000007_r0_take_1 = (blk26000007_r0_live & (!direct_out_b26000007_c0_s0_use_e0_exclude_c0_s0));
wire blk26000008_r0_take_0;
wire blk26000008_r0_take_1;
wire blk26000010_r0_take_0 = (blk26000010_r0_live & blk26000010_c0_branch_use_e0);
wire blk26000010_r0_take_1 = (blk26000010_r0_live & (!blk26000010_c0_branch_use_e0));
wire blk26000012_r0_take_0 = (blk26000012_r0_live & blk26000012_c0_branch_use_e0);
wire blk26000012_r0_take_1 = (blk26000012_r0_live & (!blk26000012_c0_branch_use_e0));
wire blk26000015_r0_take_0;
wire blk26000015_r0_take_1;
wire blk26000017_r0_take_1;
wire blk26000017_r0_take_2 = (blk26000017_r0_live & blk26000017_c0_branch_0f_use_e0);
wire blk26000021_r0_take_0 = (blk26000021_r0_live & blk26000021_c0_branch_use_e0);
wire blk26000021_r0_take_1 = ((blk26000021_r0_live & blk26000021_c0_branch_0f_use_e0) & blk26000021_c0_branch_1t_use_e0);
wire blk26000021_r0_take_2 = ((blk26000021_r0_live & blk26000021_c0_branch_0f_use_e0) & blk26000021_c0_branch_1f_use_e0);
wire blk26000026_r0_take_0 = (blk26000026_r0_live & blk26000026_c0_branch_use_e0);
wire blk26000026_r0_take_1 = (blk26000026_r0_live & (!blk26000026_c0_branch_use_e0));
wire blk26000029_r0_take_0 = (blk26000029_r0_live & direct_out_b26000029_c0_s2_use_e0_exclude_c0_s2);
wire blk26000029_r0_take_1 = (blk26000029_r0_live & (!direct_out_b26000029_c0_s2_use_e0_exclude_c0_s2));
wire blk26000030_r0_take_0 = (blk26000030_r0_live & blk26000030_c0_branch_use_e0);
wire blk26000030_r0_take_1 = (blk26000030_r0_live & (!blk26000030_c0_branch_use_e0));
wire blk26000033_r0_take_0 = (blk26000033_r0_live & direct_out_b26000033_c0_s1_use_e0_exclude_c0_s1);
wire blk26000033_r0_take_1 = (blk26000033_r0_live & (!direct_out_b26000033_c0_s1_use_e0_exclude_c0_s1));
wire blk26000035_r0_take_0 = ((blk26000035_r0_live & blk26000035_c0_branch_use_e0) & blk26000035_c0_branch_1t_use_e0);
wire blk26000035_r0_take_1 = ((blk26000035_r0_live & blk26000035_c0_branch_use_e0) & blk26000035_c0_branch_1f_use_e0);
wire blk26000035_r0_take_2 = (blk26000035_r0_live & blk26000035_c0_branch_0f_use_e0);
wire blk26000039_r0_take_0 = (blk26000039_r0_live & blk26000039_c0_branch_use_e0);
wire blk26000039_r0_take_1 = (blk26000039_r0_live & (!blk26000039_c0_branch_use_e0));
wire blk26000040_r0_take_0 = (blk26000040_r0_live & blk26000040_c0_branch_use_e0);
wire blk26000040_r0_take_1 = ((blk26000040_r0_live & blk26000040_c0_branch_0f_use_e0) & blk26000040_c0_branch_1t_use_e0);
wire blk26000040_r0_take_2 = ((blk26000040_r0_live & blk26000040_c0_branch_0f_use_e0) & blk26000040_c0_branch_1f_use_e0);
wire blk26000042_r0_take_0 = (blk26000042_r0_live & stream_pin_endpoint5_offer_credit);
wire blk26000042_r0_take_1 = (blk26000042_r0_live & (!stream_pin_endpoint5_offer_credit));
wire blk26000043_r0_take_0 = (blk26000043_r0_live & stream_pin_endpoint7_offer_credit);
wire blk26000043_r0_take_1 = (blk26000043_r0_live & (!stream_pin_endpoint7_offer_credit));
wire blk26000045_r0_take_0 = (blk26000045_r0_live & direct_out_b26000045_c0_s2_use_e0_exclude_c0_s2);
wire blk26000045_r0_take_1 = (blk26000045_r0_live & (!direct_out_b26000045_c0_s2_use_e0_exclude_c0_s2));
wire blk26000046_r0_take_0 = (blk26000046_r0_live & blk26000046_c0_branch_use_e0);
wire blk26000046_r0_take_1 = (blk26000046_r0_live & (!blk26000046_c0_branch_use_e0));
wire blk26000047_r0_take_0 = (blk26000047_r0_live & blk26000047_c0_branch_use_e0);
wire blk26000047_r0_take_1 = (blk26000047_r0_live & (!blk26000047_c0_branch_use_e0));
wire blk26000048_r0_take_0 = (blk26000048_r0_live & blk26000048_c0_branch_use_e0);
wire blk26000048_r0_take_1 = (blk26000048_r0_live & (!blk26000048_c0_branch_use_e0));
wire blk26000052_r0_take_0 = (blk26000052_r0_live & direct_out_b26000052_c0_s2_use_e0_exclude_c0_s2);
wire blk26000052_r0_take_1 = (blk26000052_r0_live & (!direct_out_b26000052_c0_s2_use_e0_exclude_c0_s2));
wire blk26000055_r0_take_0 = (blk26000055_r0_live & blk26000055_c0_branch_use_e0);
wire blk26000055_r0_take_1 = (blk26000055_r0_live & (!blk26000055_c0_branch_use_e0));
wire blk26000056_r0_take_0 = (blk26000056_r0_live & direct_out_b26000056_c0_s6_use_e0_exclude_c0_s6);
wire blk26000056_r0_take_1 = (blk26000056_r0_live & (!direct_out_b26000056_c0_s6_use_e0_exclude_c0_s6));
wire blk26000057_r0_take_0 = (blk26000057_r0_live & blk26000057_c0_branch_use_e0);
wire blk26000057_r0_take_1 = (blk26000057_r0_live & (!blk26000057_c0_branch_use_e0));
wire blk26000060_r0_take_0 = (blk26000060_r0_live & direct_out_b26000060_c0_s1_use_e0_exclude_c0_s1);
wire blk26000060_r0_take_1 = ((blk26000060_r0_live & blk26000060_c0_branch_0f_use_e0) & blk26000060_c0_branch_1t_use_e0);
wire blk26000060_r0_take_2 = ((blk26000060_r0_live & blk26000060_c0_branch_0f_use_e0) & blk26000060_c0_branch_1f_use_e0);
wire blk26000063_r0_take_0 = (blk26000063_r0_live & direct_out_b26000063_c0_s2_use_e0_exclude_c0_s2);
wire blk26000063_r0_take_1 = (blk26000063_r0_live & (!direct_out_b26000063_c0_s2_use_e0_exclude_c0_s2));
wire blk26000065_r0_take_0 = (blk26000065_r0_live & blk26000065_c0_branch_use_e0);
wire blk26000065_r0_take_1 = (blk26000065_r0_live & (!blk26000065_c0_branch_use_e0));
wire blk26000066_r0_take_0 = (blk26000066_r0_live & blk26000066_c0_branch_use_e0);
wire blk26000066_r0_take_1 = ((blk26000066_r0_live & blk26000066_c0_branch_0f_use_e0) & blk26000066_c0_branch_1t_use_e0);
wire blk26000066_r0_take_2 = ((blk26000066_r0_live & blk26000066_c0_branch_0f_use_e0) & blk26000066_c0_branch_1f_use_e0);
wire blk26000068_r0_take_0 = (blk26000068_r0_live & stream_pin_endpoint5_offer_credit);
wire blk26000068_r0_take_1 = (blk26000068_r0_live & (!stream_pin_endpoint5_offer_credit));
wire blk26000069_r0_take_0 = (blk26000069_r0_live & stream_pin_endpoint7_offer_credit);
wire blk26000069_r0_take_1 = (blk26000069_r0_live & (!stream_pin_endpoint7_offer_credit));
wire blk26000070_r0_take_0 = (blk26000070_r0_live & direct_out_b26000070_c0_s2_use_e0_exclude_c0_s2);
wire blk26000070_r0_take_1 = (blk26000070_r0_live & (!direct_out_b26000070_c0_s2_use_e0_exclude_c0_s2));
wire blk26000071_r0_take_0 = (blk26000071_r0_live & blk26000071_c0_branch_use_e0);
wire blk26000071_r0_take_1 = (blk26000071_r0_live & (!blk26000071_c0_branch_use_e0));
wire blk26000072_r0_take_0 = ((blk26000072_r0_live & blk26000072_c0_branch_use_e0) & blk26000072_c0_branch_1t_use_e0);
wire blk26000072_r0_take_1 = ((blk26000072_r0_live & blk26000072_c0_branch_use_e0) & blk26000072_c0_branch_1f_use_e0);
wire blk26000072_r0_take_2 = ((blk26000072_r0_live & blk26000072_c0_branch_0f_use_e0) & blk26000072_c0_branch_2t_use_e0);
wire blk26000072_r0_take_3 = (((blk26000072_r0_live & blk26000072_c0_branch_0f_use_e0) & blk26000072_c0_branch_2f_use_e0) & blk26000072_c0_branch_3t_use_e0);
wire blk26000072_r0_take_4 = (((blk26000072_r0_live & blk26000072_c0_branch_0f_use_e0) & blk26000072_c0_branch_2f_use_e0) & blk26000072_c0_branch_3f_use_e0);
wire blk26000076_r0_take_0 = (blk26000076_r0_live & blk26000076_c0_branch_use_e0);
wire blk26000076_r0_take_1 = ((blk26000076_r0_live & blk26000076_c0_branch_0f_use_e0) & blk26000076_c0_branch_1t_use_e0);
wire blk26000076_r0_take_2 = ((blk26000076_r0_live & blk26000076_c0_branch_0f_use_e0) & blk26000076_c0_branch_1f_use_e0);
wire blk26000078_r0_take_0 = (blk26000078_r0_live & stream_pin_endpoint8_offer_credit);
wire blk26000078_r0_take_1 = (blk26000078_r0_live & (!stream_pin_endpoint8_offer_credit));
wire blk26000079_r0_take_0 = (blk26000079_r0_live & stream_pin_endpoint10_offer_credit);
wire blk26000079_r0_take_1 = (blk26000079_r0_live & (!stream_pin_endpoint10_offer_credit));
wire blk26000081_r0_take_0 = (blk26000081_r0_live & stream_pin_endpoint11_offer_credit);
wire blk26000081_r0_take_1 = (blk26000081_r0_live & (!stream_pin_endpoint11_offer_credit));
wire blk26000082_r0_take_0 = (blk26000082_r0_live & stream_pin_endpoint12_offer_credit);
wire blk26000082_r0_take_1 = (blk26000082_r0_live & (!stream_pin_endpoint12_offer_credit));
wire blk26000083_r0_take_0 = (blk26000083_r0_live & stream_pin_endpoint13_offer_credit);
wire blk26000083_r0_take_1 = (blk26000083_r0_live & (!stream_pin_endpoint13_offer_credit));
wire blk26000084_r0_take_0 = (blk26000084_r0_live & stream_pin_endpoint9_offer_credit);
wire blk26000084_r0_take_1 = (blk26000084_r0_live & (!stream_pin_endpoint9_offer_credit));
wire blk26000092_r0_take_0;
wire blk26000092_r0_take_1;
wire blk26000094_r0_take_0 = (blk26000094_r0_live & direct_out_b26000094_c0_s3_use_e0_exclude_c0_s3);
wire blk26000094_r0_take_1 = (blk26000094_r0_live & (!direct_out_b26000094_c0_s3_use_e0_exclude_c0_s3));
wire blk26000095_r0_take_0 = (blk26000095_r0_live & direct_out_b26000095_c0_s1_use_e0_exclude_c0_s1);
wire blk26000095_r0_take_1 = (blk26000095_r0_live & (!direct_out_b26000095_c0_s1_use_e0_exclude_c0_s1));
wire blk26000096_r0_take_0 = (blk26000096_r0_live & direct_out_b26000096_c0_s2_use_e0_exclude_c0_s2);
wire blk26000096_r0_take_1 = (blk26000096_r0_live & (!direct_out_b26000096_c0_s2_use_e0_exclude_c0_s2));
wire blk26000097_r0_take_0 = (blk26000097_r0_live & blk26000097_c0_branch_use_e0);
wire blk26000097_r0_take_1 = (blk26000097_r0_live & (!blk26000097_c0_branch_use_e0));
wire blk26000099_r0_take_0 = (blk26000099_r0_live & direct_out_b26000099_c0_s1_use_e0_exclude_c0_s1);
wire blk26000099_r0_take_1 = (blk26000099_r0_live & (!direct_out_b26000099_c0_s1_use_e0_exclude_c0_s1));
wire blk26000100_r0_take_0 = (blk26000100_r0_live & direct_out_b26000100_c0_s2_use_e0_exclude_c0_s2);
wire blk26000100_r0_take_1 = (blk26000100_r0_live & (!direct_out_b26000100_c0_s2_use_e0_exclude_c0_s2));
wire blk26000101_r0_take_0 = (blk26000101_r0_live & direct_out_b26000101_c0_s2_use_e0_exclude_c0_s2);
wire blk26000101_r0_take_1 = (blk26000101_r0_live & (!direct_out_b26000101_c0_s2_use_e0_exclude_c0_s2));
wire blk26000103_r0_take_0 = (blk26000103_r0_live & direct_out_b26000103_c0_s1_use_e0_exclude_c0_s1);
wire blk26000103_r0_take_1 = (blk26000103_r0_live & (!direct_out_b26000103_c0_s1_use_e0_exclude_c0_s1));
wire blk26000104_r0_take_0;
wire blk26000104_r0_take_1;
wire blk26000106_r0_take_0 = (blk26000106_r0_live & direct_out_b26000106_c0_s4_use_e0_exclude_c0_s4);
wire blk26000106_r0_take_1 = (blk26000106_r0_live & (!direct_out_b26000106_c0_s4_use_e0_exclude_c0_s4));
wire blk26000107_r0_take_0 = (blk26000107_r0_live & direct_out_b26000107_c0_s1_use_e0_exclude_c0_s1);
wire blk26000107_r0_take_1 = (blk26000107_r0_live & (!direct_out_b26000107_c0_s1_use_e0_exclude_c0_s1));
wire blk26000108_r0_take_0 = (blk26000108_r0_live & direct_out_b26000108_c0_s2_use_e0_exclude_c0_s2);
wire blk26000108_r0_take_1 = (blk26000108_r0_live & (!direct_out_b26000108_c0_s2_use_e0_exclude_c0_s2));
wire blk26000109_r0_take_0 = (blk26000109_r0_live & blk26000109_c0_branch_use_e0);
wire blk26000109_r0_take_1 = (blk26000109_r0_live & (!blk26000109_c0_branch_use_e0));
wire blk26000111_r0_take_0 = (blk26000111_r0_live & direct_out_b26000111_c0_s1_use_e0_exclude_c0_s1);
wire blk26000111_r0_take_1 = (blk26000111_r0_live & (!direct_out_b26000111_c0_s1_use_e0_exclude_c0_s1));
wire blk26000112_r0_take_0 = (blk26000112_r0_live & direct_out_b26000112_c0_s2_use_e0_exclude_c0_s2);
wire blk26000112_r0_take_1 = (blk26000112_r0_live & (!direct_out_b26000112_c0_s2_use_e0_exclude_c0_s2));
wire blk26000113_r0_take_0 = (blk26000113_r0_live & direct_out_b26000113_c0_s2_use_e0_exclude_c0_s2);
wire blk26000113_r0_take_1 = (blk26000113_r0_live & (!direct_out_b26000113_c0_s2_use_e0_exclude_c0_s2));
wire blk26000115_r0_take_0 = (blk26000115_r0_live & blk26000115_c0_branch_use_e0);
wire blk26000115_r0_take_1 = (blk26000115_r0_live & (!blk26000115_c0_branch_use_e0));
wire blk26000117_r0_take_0 = (blk26000117_r0_live & blk26000117_c0_branch_use_e0);
wire blk26000117_r0_take_1 = ((blk26000117_r0_live & blk26000117_c0_branch_0f_use_e0) & blk26000117_c0_branch_1t_use_e0);
wire blk26000117_r0_take_2 = ((blk26000117_r0_live & blk26000117_c0_branch_0f_use_e0) & blk26000117_c0_branch_1f_use_e0);
wire blk26000119_r0_take_0 = (blk26000119_r0_live & direct_out_b26000119_c0_s1_use_e0_exclude_c0_s1);
wire blk26000119_r0_take_1 = (blk26000119_r0_live & (!direct_out_b26000119_c0_s1_use_e0_exclude_c0_s1));
wire blk26000123_r0_take_0 = (blk26000123_r0_c2_active & blk26000123_c2_branch_use_e2);
wire blk26000123_r0_take_1 = (blk26000123_r0_c2_active & (!blk26000123_c2_branch_use_e2));
wire blk26000124_r0_take_0 = (blk26000124_r0_live & blk26000124_c0_branch_use_e0);
wire blk26000124_r0_take_1 = (blk26000124_r0_live & (!blk26000124_c0_branch_use_e0));
wire blk26000125_r0_take_0 = (blk26000125_r0_live & blk26000125_c0_branch_use_e0);
wire blk26000125_r0_take_1 = (blk26000125_r0_live & (!blk26000125_c0_branch_use_e0));
wire blk26000128_r0_take_0 = (blk26000128_r0_live & direct_out_b26000128_c0_s1_use_e0_exclude_c0_s1);
wire blk26000128_r0_take_1 = (blk26000128_r0_live & (!direct_out_b26000128_c0_s1_use_e0_exclude_c0_s1));
wire blk26000130_r0_take_0 = (blk26000130_r0_c2_active & blk26000130_c2_branch_use_e2);
wire blk26000130_r0_take_1 = (blk26000130_r0_c2_active & (!blk26000130_c2_branch_use_e2));
wire blk26000131_r0_take_0 = (blk26000131_r0_live & blk26000131_c0_branch_use_e0);
wire blk26000131_r0_take_1 = (blk26000131_r0_live & (!blk26000131_c0_branch_use_e0));
wire blk26000132_r0_take_0 = (blk26000132_r0_live & blk26000132_c0_branch_use_e0);
wire blk26000132_r0_take_1 = (blk26000132_r0_live & (!blk26000132_c0_branch_use_e0));
wire blk26000135_r0_take_0 = (blk26000135_r0_live & direct_out_b26000135_c0_s1_use_e0_exclude_c0_s1);
wire blk26000135_r0_take_1 = (blk26000135_r0_live & (!direct_out_b26000135_c0_s1_use_e0_exclude_c0_s1));
wire blk26000137_r0_take_0 = (blk26000137_r0_live & direct_out_b26000137_c0_s1_use_e0_exclude_c0_s1);
wire blk26000137_r0_take_1 = (blk26000137_r0_live & (!direct_out_b26000137_c0_s1_use_e0_exclude_c0_s1));
wire blk26000001_r0_reset = ((blk26000000_r0_live | blk26000080_r0_live) | (blk26000001_r0_take_0 | blk26000001_r0_take_1));
wire blk26000008_r0_reset = (blk26000003_r0_take_0 | (blk26000008_r0_take_0 | blk26000008_r0_take_1));
wire blk26000015_r0_reset = ((blk26000005_r0_take_0 | blk26000014_r0_c0_commit) | (blk26000015_r0_take_0 | blk26000015_r0_take_1));
wire blk26000020_r0_reset = (blk26000017_r0_take_1 | blk26000020_r0_c1_active);
wire blk26000035_r0_first = blk26000035_r0_first_q;
wire blk26000054_r0_first = blk26000054_r0_first_q;
wire blk26000056_r0_first = blk26000056_r0_first_q;
wire blk26000092_r0_reset = (blk26000137_r0_take_0 | (blk26000092_r0_take_0 | blk26000092_r0_take_1));
wire blk26000102_r0_reset = (blk26000101_r0_take_1 | blk26000102_r0_c1_commit);
wire blk26000104_r0_reset = (blk26000103_r0_take_1 | (blk26000104_r0_take_0 | blk26000104_r0_take_1));
wire blk26000114_r0_reset = (blk26000113_r0_take_1 | blk26000114_r0_c1_commit);
wire blk26000123_r0_reset = (((((blk26000001_r0_take_0 | blk26000117_r0_take_1) | blk26000119_r0_take_0) | blk26000120_r0_live) | blk26000122_r0_live) | (blk26000123_r0_take_0 | blk26000123_r0_take_1));
wire blk26000130_r0_reset = (((((blk26000123_r0_take_0 | blk26000125_r0_take_1) | blk26000127_r0_live) | blk26000128_r0_take_0) | blk26000129_r0_live) | (blk26000130_r0_take_0 | blk26000130_r0_take_1));
wire stream_capture_b1_c1_p0_take_r0;
wire stream_capture_b1_c1_p0_present = (blk26000001_r0_c1_active & (stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0));
wire stream_capture_b1_c1_p0_write = ((blk26000001_r0_c1_active & (!(stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0))) | stream_capture_b1_c1_p0_take_r0);
wire endpoint0_ready = endpoint0_ready_q;
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire stream_capture_b123_c1_p1_take_r0;
wire stream_capture_b123_c1_p1_present = (blk26000123_r0_c1_active & (stream_capture_b123_c1_p1_full_r0 | stream_capture_b123_c1_p1_take_r0));
wire stream_capture_b123_c1_p1_write = ((blk26000123_r0_c1_active & (!(stream_capture_b123_c1_p1_full_r0 | stream_capture_b123_c1_p1_take_r0))) | stream_capture_b123_c1_p1_take_r0);
wire endpoint1_ready = endpoint1_ready_q;
wire endpoint1_handshake = (stream_pin_endpoint1_peer & endpoint1_ready);
wire stream_capture_b130_c1_p2_take_r0;
wire stream_capture_b130_c1_p2_present = (blk26000130_r0_c1_active & (stream_capture_b130_c1_p2_full_r0 | stream_capture_b130_c1_p2_take_r0));
wire stream_capture_b130_c1_p2_write = ((blk26000130_r0_c1_active & (!(stream_capture_b130_c1_p2_full_r0 | stream_capture_b130_c1_p2_take_r0))) | stream_capture_b130_c1_p2_take_r0);
wire endpoint2_ready = endpoint2_ready_q;
wire endpoint2_handshake = (stream_pin_endpoint2_peer & endpoint2_ready);
wire stream_capture_b92_c1_p3_take_r0;
wire stream_capture_b92_c1_p3_present = (blk26000092_r0_c1_active & (stream_capture_b92_c1_p3_full_r0 | stream_capture_b92_c1_p3_take_r0));
wire endpoint3_ready = endpoint3_ready_q;
wire endpoint3_handshake = (stream_pin_endpoint3_peer & endpoint3_ready);
wire stream_capture_b104_c1_p4_take_r0;
wire stream_capture_b104_c1_p4_present = (blk26000104_r0_c1_active & (stream_capture_b104_c1_p4_full_r0 | stream_capture_b104_c1_p4_take_r0));
wire endpoint4_ready = endpoint4_ready_q;
wire endpoint4_handshake = (stream_pin_endpoint4_peer & endpoint4_ready);
wire stream_capture_b8_c1_p17_take_r0;
wire stream_capture_b8_c1_p17_present = (blk26000008_r0_c1_active & (stream_capture_b8_c1_p17_full_r0 | stream_capture_b8_c1_p17_take_r0));
wire endpoint17_ready = endpoint17_ready_q;
wire endpoint17_handshake = (stream_pin_endpoint17_peer & endpoint17_ready);
wire stream_capture_b15_c1_p19_take_r0;
wire stream_capture_b15_c1_p19_present = (blk26000015_r0_c1_active & (stream_capture_b15_c1_p19_full_r0 | stream_capture_b15_c1_p19_take_r0));
wire endpoint19_ready = endpoint19_ready_q;
wire endpoint19_handshake = (stream_pin_endpoint19_peer & endpoint19_ready);
wire stream_capture_b23_c0_p5_offer_credit = (blk26000023_r0_live & stream_pin_endpoint5_offer_credit);
wire stream_capture_b97_c0_p5_offer_credit = (blk26000097_r0_live & stream_pin_endpoint5_offer_credit);
wire [31:0] stream_enqueue_p5_field0 = ((((blk26000023_r0_live & stream_capture_b23_c0_p5_offer_credit) ? 32'd2 : 32'd0) | (blk26000049_r0_c0_commit ? 32'd5 : 32'd0)) | (((blk26000097_r0_live & stream_capture_b97_c0_p5_offer_credit) ? 32'd3 : 32'd0) | (blk26000102_r0_c1_commit ? 32'd4 : 32'd0)));
wire endpoint5_quota = (blk26000049_r0_live | blk26000102_r0_c1_active);
wire endpoint5_enqueue = ((((blk26000023_r0_live & stream_capture_b23_c0_p5_offer_credit) | blk26000049_r0_c0_commit) | (blk26000097_r0_live & stream_capture_b97_c0_p5_offer_credit)) | blk26000102_r0_c1_commit);
wire stream_capture_b24_c0_p6_offer_credit = (blk26000024_r0_live & stream_pin_endpoint6_offer_credit);
wire stream_capture_b109_c0_p6_offer_credit = (blk26000109_r0_live & stream_pin_endpoint6_offer_credit);
wire [31:0] stream_enqueue_p6_field0 = ((((blk26000024_r0_live & stream_capture_b24_c0_p6_offer_credit) ? 32'd2 : 32'd0) | (blk26000050_r0_c0_commit ? 32'd5 : 32'd0)) | (((blk26000109_r0_live & stream_capture_b109_c0_p6_offer_credit) ? 32'd3 : 32'd0) | (blk26000114_r0_c1_commit ? 32'd4 : 32'd0)));
wire endpoint6_quota = (blk26000050_r0_live | blk26000114_r0_c1_active);
wire endpoint6_enqueue = ((((blk26000024_r0_live & stream_capture_b24_c0_p6_offer_credit) | blk26000050_r0_c0_commit) | (blk26000109_r0_live & stream_capture_b109_c0_p6_offer_credit)) | blk26000114_r0_c1_commit);
wire stream_capture_b25_c0_p7_offer_credit = (blk26000025_r0_live & stream_pin_endpoint7_offer_credit);
wire [31:0] stream_enqueue_p7_field0 = (blk26000051_r0_c0_commit ? 32'd5 : 32'd2);
wire endpoint7_enqueue = ((blk26000025_r0_live & stream_capture_b25_c0_p7_offer_credit) | blk26000051_r0_c0_commit);
wire [7:0] stream_payload_b85_c0_p8_r0_f0;
wire [7:0] stream_payload_b86_c0_p9_r0_f0;
wire [7:0] stream_payload_b87_c0_p10_r0_f0;
wire [7:0] stream_payload_b88_c0_p11_r0_f0;
wire [7:0] stream_payload_b89_c0_p12_r0_f0;
wire [7:0] stream_payload_b90_c0_p13_r0_f0;
wire [7:0] stream_payload_b102_c0_p14_r0_f0;
wire [7:0] stream_payload_b114_c0_p15_r0_f0;
wire [31:0] stream_payload_b91_c0_p16_r0_f0;
wire [31:0] stream_payload_b91_c0_p16_r0_f1;
wire [7:0] stream_payload_b14_c0_p18_r0_f0;
wire stream_capture_b17_c0_p20_offer_credit = (blk26000017_r0_live & stream_pin_endpoint20_offer_credit);
wire stream_capture_b34_c0_p20_offer_credit = (blk26000034_r0_live & stream_pin_endpoint20_offer_credit);
wire stream_capture_b46_c0_p20_offer_credit = (blk26000046_r0_live & stream_pin_endpoint20_offer_credit);
wire [7:0] stream_enqueue_p20_field0;
wire endpoint20_enqueue = (((blk26000017_r0_live & stream_capture_b17_c0_p20_offer_credit) | (blk26000034_r0_live & stream_capture_b34_c0_p20_offer_credit)) | (blk26000046_r0_live & stream_capture_b46_c0_p20_offer_credit));
wire capture_b20_c0_s21_enable_source_issue = blk26000020_commit[0];
wire capture_b20_c0_s22_enable_source_issue = blk26000020_commit[0];
wire [31:0] blk26000001_write_1_1_4118_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress0[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4282_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress1[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4283_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress2[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4284_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress3[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4285_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress4[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4286_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress5[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4287_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress6[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4288_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress7[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4289_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress8[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4290_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress9[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4291_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress10[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4292_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress11[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4293_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress12[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4294_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress13[31:0] : 32'd0);
wire [31:0] blk26000001_write_1_1_4295_data = (stream_capture_b1_c1_p0_take_r0 ? stream_pin_endpoint0_ingress14[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4215_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress0[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4408_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress1[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4409_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress2[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4410_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress3[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4411_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress4[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4412_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress5[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4413_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress6[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4414_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress7[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4415_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress8[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4416_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress9[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4417_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress10[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4418_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress11[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4419_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress12[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4420_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress13[31:0] : 32'd0);
wire [31:0] blk26000123_write_1_1_4421_data = (stream_capture_b123_c1_p1_take_r0 ? stream_pin_endpoint1_ingress14[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4234_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress0[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4534_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress1[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4535_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress2[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4536_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress3[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4537_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress4[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4538_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress5[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4539_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress6[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4540_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress7[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4541_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress8[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4542_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress9[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4543_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress10[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4544_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress11[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4545_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress12[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4546_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress13[31:0] : 32'd0);
wire [31:0] blk26000130_write_1_1_4547_data = (stream_capture_b130_c1_p2_take_r0 ? stream_pin_endpoint2_ingress14[31:0] : 32'd0);
// Stationary architectural register homes (one per
// register x invocation context; never per block).
reg arch_r4096;
initial arch_r4096 = 0;
reg arch_r4097;
initial arch_r4097 = 0;
reg arch_r4098;
initial arch_r4098 = 0;
reg [7:0] arch_r4099;
initial arch_r4099 = 0;
reg arch_r4100;
initial arch_r4100 = 0;
reg arch_r4101;
initial arch_r4101 = 0;
reg arch_r4102;
initial arch_r4102 = 0;
reg arch_r4103;
initial arch_r4103 = 0;
reg arch_r4104;
initial arch_r4104 = 0;
reg arch_r4105;
initial arch_r4105 = 0;
reg arch_r4106;
initial arch_r4106 = 0;
reg [1:0] arch_r4107;
initial arch_r4107 = 0;
reg [1:0] arch_r4108;
initial arch_r4108 = 0;
reg [31:0] arch_r4109;
initial arch_r4109 = 0;
reg [1:0] arch_r4110;
initial arch_r4110 = 0;
reg [7:0] arch_r4111;
initial arch_r4111 = 0;
reg [7:0] arch_r4112;
initial arch_r4112 = 0;
reg arch_r4113;
initial arch_r4113 = 0;
reg [2:0] arch_r4114;
initial arch_r4114 = 0;
reg [2:0] arch_r4115;
initial arch_r4115 = 0;
reg [1:0] arch_r4116;
initial arch_r4116 = 0;
reg arch_r4117;
initial arch_r4117 = 0;
reg [31:0] arch_r4118;
initial arch_r4118 = 0;
reg arch_r4147;
initial arch_r4147 = 0;
reg arch_r4149;
initial arch_r4149 = 0;
reg arch_r4151;
initial arch_r4151 = 0;
reg arch_r4153;
initial arch_r4153 = 0;
reg arch_r4154;
initial arch_r4154 = 0;
reg arch_r4162;
initial arch_r4162 = 0;
reg arch_r4167;
initial arch_r4167 = 0;
reg [1:0] arch_r4169;
initial arch_r4169 = 0;
reg [1:0] arch_r4170;
initial arch_r4170 = 0;
reg [1:0] arch_r4174;
initial arch_r4174 = 0;
reg [2:0] arch_r4176;
initial arch_r4176 = 0;
reg [31:0] arch_r4177;
initial arch_r4177 = 0;
reg [7:0] arch_r4178;
initial arch_r4178 = 0;
reg arch_r4179;
initial arch_r4179 = 0;
reg [1:0] arch_r4180;
initial arch_r4180 = 0;
reg [31:0] arch_r4181;
initial arch_r4181 = 0;
reg arch_r4182;
initial arch_r4182 = 0;
reg arch_r4183;
initial arch_r4183 = 0;
reg [1:0] arch_r4184;
initial arch_r4184 = 0;
reg arch_r4187;
initial arch_r4187 = 0;
reg [1:0] arch_r4193;
initial arch_r4193 = 0;
reg [31:0] arch_r4194;
initial arch_r4194 = 0;
reg [7:0] arch_r4196;
initial arch_r4196 = 0;
reg [31:0] arch_r4198;
initial arch_r4198 = 0;
reg [1:0] arch_r4199;
initial arch_r4199 = 0;
reg [1:0] arch_r4209;
initial arch_r4209 = 0;
reg [1:0] arch_r4210;
initial arch_r4210 = 0;
reg [31:0] arch_r4215;
initial arch_r4215 = 0;
reg [31:0] arch_r4234;
initial arch_r4234 = 0;
reg arch_r4253;
initial arch_r4253 = 0;
reg arch_r4254;
initial arch_r4254 = 0;
reg [31:0] arch_r4282;
initial arch_r4282 = 0;
reg [31:0] arch_r4283;
initial arch_r4283 = 0;
reg [31:0] arch_r4284;
initial arch_r4284 = 0;
reg [31:0] arch_r4285;
initial arch_r4285 = 0;
reg [31:0] arch_r4286;
initial arch_r4286 = 0;
reg [31:0] arch_r4287;
initial arch_r4287 = 0;
reg [31:0] arch_r4288;
initial arch_r4288 = 0;
reg [31:0] arch_r4289;
initial arch_r4289 = 0;
reg [31:0] arch_r4290;
initial arch_r4290 = 0;
reg [31:0] arch_r4291;
initial arch_r4291 = 0;
reg [31:0] arch_r4292;
initial arch_r4292 = 0;
reg [31:0] arch_r4293;
initial arch_r4293 = 0;
reg [31:0] arch_r4294;
initial arch_r4294 = 0;
reg [31:0] arch_r4295;
initial arch_r4295 = 0;
reg arch_r4296;
initial arch_r4296 = 0;
reg [1:0] arch_r4297;
initial arch_r4297 = 0;
reg [31:0] arch_r4408;
initial arch_r4408 = 0;
reg [31:0] arch_r4409;
initial arch_r4409 = 0;
reg [31:0] arch_r4410;
initial arch_r4410 = 0;
reg [31:0] arch_r4411;
initial arch_r4411 = 0;
reg [31:0] arch_r4412;
initial arch_r4412 = 0;
reg [31:0] arch_r4413;
initial arch_r4413 = 0;
reg [31:0] arch_r4414;
initial arch_r4414 = 0;
reg [31:0] arch_r4415;
initial arch_r4415 = 0;
reg [31:0] arch_r4416;
initial arch_r4416 = 0;
reg [31:0] arch_r4417;
initial arch_r4417 = 0;
reg [31:0] arch_r4418;
initial arch_r4418 = 0;
reg [31:0] arch_r4419;
initial arch_r4419 = 0;
reg [31:0] arch_r4420;
initial arch_r4420 = 0;
reg [31:0] arch_r4421;
initial arch_r4421 = 0;
reg arch_r4422;
initial arch_r4422 = 0;
reg [1:0] arch_r4423;
initial arch_r4423 = 0;
reg [31:0] arch_r4534;
initial arch_r4534 = 0;
reg [31:0] arch_r4535;
initial arch_r4535 = 0;
reg [31:0] arch_r4536;
initial arch_r4536 = 0;
reg [31:0] arch_r4537;
initial arch_r4537 = 0;
reg [31:0] arch_r4538;
initial arch_r4538 = 0;
reg [31:0] arch_r4539;
initial arch_r4539 = 0;
reg [31:0] arch_r4540;
initial arch_r4540 = 0;
reg [31:0] arch_r4541;
initial arch_r4541 = 0;
reg [31:0] arch_r4542;
initial arch_r4542 = 0;
reg [31:0] arch_r4543;
initial arch_r4543 = 0;
reg [31:0] arch_r4544;
initial arch_r4544 = 0;
reg [31:0] arch_r4545;
initial arch_r4545 = 0;
reg [31:0] arch_r4546;
initial arch_r4546 = 0;
reg [31:0] arch_r4547;
initial arch_r4547 = 0;
reg arch_r4548;
initial arch_r4548 = 0;
reg [1:0] arch_r4549;
initial arch_r4549 = 0;
reg [7:0] arch_r4660;
initial arch_r4660 = 0;
reg arch_r4682;
initial arch_r4682 = 0;
reg arch_r4721;
initial arch_r4721 = 0;
reg arch_r4866;
initial arch_r4866 = 0;
reg arch_r4868;
initial arch_r4868 = 0;
reg [7:0] arch_r4869;
initial arch_r4869 = 0;
reg [7:0] arch_r4872;
initial arch_r4872 = 0;
reg [7:0] arch_r4877;
initial arch_r4877 = 0;
reg [7:0] arch_r4882;
initial arch_r4882 = 0;
reg [7:0] arch_r4892;
initial arch_r4892 = 0;
reg [7:0] arch_r4895;
initial arch_r4895 = 0;
reg [7:0] arch_r4900;
initial arch_r4900 = 0;
reg [7:0] arch_r4905;
initial arch_r4905 = 0;
reg [6:0] arch_r4947;
initial arch_r4947 = 0;
reg [7:0] arch_r5019;
initial arch_r5019 = 0;
reg [7:0] arch_r5021;
initial arch_r5021 = 0;
reg [7:0] arch_r5024;
initial arch_r5024 = 0;
reg [7:0] arch_r5029;
initial arch_r5029 = 0;
reg [7:0] arch_r5034;
initial arch_r5034 = 0;
reg [7:0] arch_r5038;
initial arch_r5038 = 0;
reg [7:0] arch_r5041;
initial arch_r5041 = 0;
reg [7:0] arch_r5046;
initial arch_r5046 = 0;
reg [7:0] arch_r5051;
initial arch_r5051 = 0;
reg [7:0] arch_r5056;
initial arch_r5056 = 0;
reg [7:0] arch_r5059;
initial arch_r5059 = 0;
reg [7:0] arch_r5064;
initial arch_r5064 = 0;
reg [7:0] arch_r5069;
initial arch_r5069 = 0;
reg [3:0] arch_r5088;
initial arch_r5088 = 0;
reg [7:0] arch_r5269;
initial arch_r5269 = 0;
wire [1:0] arch_r4233 = arch_r4107;
wire [1:0] arch_r4214 = arch_r4108;
wire [1:0] arch_r4186 = arch_r4110;
wire [7:0] arch_r4158 = arch_r4112;
wire arch_r4157 = arch_r4113;
wire [2:0] arch_r4164 = arch_r4114;
wire arch_r4192 = arch_r4179;
wire [1:0] arch_r4191 = arch_r4180;
wire [31:0] arch_r4190 = arch_r4181;

// bank_37 (27 words × 8 bits)
wire bank_37_p0_en;
wire bank_37_p0_we;
wire [4:0] bank_37_p0_addr;
wire signed [7:0] bank_37_p0_wdata;
wire signed [7:0] bank_37_p0_rdata;
wire bank_37_p1_en;
wire bank_37_p1_we;
wire [4:0] bank_37_p1_addr;
wire signed [7:0] bank_37_p1_wdata;
wire signed [7:0] bank_37_p1_rdata;
wire bank_37_p2_en;
wire bank_37_p2_we;
wire [4:0] bank_37_p2_addr;
wire signed [7:0] bank_37_p2_wdata;
wire signed [7:0] bank_37_p2_rdata;
wire bank_37_p3_en;
wire bank_37_p3_we;
wire [4:0] bank_37_p3_addr;
wire signed [7:0] bank_37_p3_wdata;
wire signed [7:0] bank_37_p3_rdata;
wire bank_37_p4_en;
wire bank_37_p4_we;
wire [4:0] bank_37_p4_addr;
wire signed [7:0] bank_37_p4_wdata;
wire signed [7:0] bank_37_p4_rdata;
wire bank_37_p5_en;
wire bank_37_p5_we;
wire [4:0] bank_37_p5_addr;
wire signed [7:0] bank_37_p5_wdata;
wire signed [7:0] bank_37_p5_rdata;
wire bank_37_p6_en;
wire bank_37_p6_we;
wire [4:0] bank_37_p6_addr;
wire signed [7:0] bank_37_p6_wdata;
wire signed [7:0] bank_37_p6_rdata;
wire bank_37_p7_en;
wire bank_37_p7_we;
wire [4:0] bank_37_p7_addr;
wire signed [7:0] bank_37_p7_wdata;
wire signed [7:0] bank_37_p7_rdata;
wire [4:0] bank_37_read_p0_addr = bank_37_p0_addr[4:0];
localparam [63:0] bank_37_read_p0_table0 = 64'h0000000000000006;
(* keep = "true" *) wire bank_37_read_p0_lut0;
LUT6 #(.INIT(bank_37_read_p0_table0)) bank_37_read_p0_lut0_cell (.O(bank_37_read_p0_lut0), .I0(bank_37_read_p0_addr[0]), .I1(bank_37_read_p0_addr[2]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_37_read_p0_table1 = 64'h0000000000000a26;
(* keep = "true" *) wire bank_37_read_p0_lut1;
LUT6 #(.INIT(bank_37_read_p0_table1)) bank_37_read_p0_lut1_cell (.O(bank_37_read_p0_lut1), .I0(bank_37_read_p0_addr[1]), .I1(bank_37_read_p0_addr[2]), .I2(bank_37_read_p0_addr[3]), .I3(bank_37_read_p0_addr[4]), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_37_read_p0_table2 = 64'h0000000000000004;
(* keep = "true" *) wire bank_37_read_p0_lut2;
LUT6 #(.INIT(bank_37_read_p0_table2)) bank_37_read_p0_lut2_cell (.O(bank_37_read_p0_lut2), .I0(bank_37_read_p0_addr[2]), .I1(bank_37_read_p0_addr[3]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_37_read_p0_table3 = 64'h0000000000000078;
(* keep = "true" *) wire bank_37_read_p0_lut3;
LUT6 #(.INIT(bank_37_read_p0_table3)) bank_37_read_p0_lut3_cell (.O(bank_37_read_p0_lut3), .I0(bank_37_read_p0_addr[0]), .I1(bank_37_read_p0_addr[2]), .I2(bank_37_read_p0_addr[4]), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_37_read_p1_addr = bank_37_p1_addr[4:0];
localparam [63:0] bank_37_read_p1_table0 = 64'h0000000000000086;
(* keep = "true" *) wire bank_37_read_p1_lut0;
LUT6 #(.INIT(bank_37_read_p1_table0)) bank_37_read_p1_lut0_cell (.O(bank_37_read_p1_lut0), .I0(bank_37_read_p1_addr[0]), .I1(bank_37_read_p1_addr[1]), .I2(bank_37_read_p1_addr[4]), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_37_read_p1_table1 = 64'h0000000000000001;
(* keep = "true" *) wire bank_37_read_p1_lut1;
LUT6 #(.INIT(bank_37_read_p1_table1)) bank_37_read_p1_lut1_cell (.O(bank_37_read_p1_lut1), .I0(bank_37_read_p1_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_37_read_p2_addr = bank_37_p2_addr[4:0];
localparam [63:0] bank_37_read_p2_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_37_read_p2_lut0;
LUT6 #(.INIT(bank_37_read_p2_table0)) bank_37_read_p2_lut0_cell (.O(bank_37_read_p2_lut0), .I0(bank_37_read_p2_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_37_read_p3_addr = bank_37_p3_addr[4:0];
localparam [63:0] bank_37_read_p3_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_37_read_p3_lut0;
LUT6 #(.INIT(bank_37_read_p3_table0)) bank_37_read_p3_lut0_cell (.O(bank_37_read_p3_lut0), .I0(bank_37_read_p3_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_37_read_p3_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_37_read_p3_lut1;
LUT6 #(.INIT(bank_37_read_p3_table1)) bank_37_read_p3_lut1_cell (.O(bank_37_read_p3_lut1), .I0(bank_37_read_p3_addr[0]), .I1(bank_37_read_p3_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
siderix_kernel__siderix_regfile #(.WORD_W(8), .ADDR_W(5), .DEPTH(27), .PORTS(8), .READ_LATENCY(0), .WRITE_GRANULE_W(8), .READ_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(25), .READ_OFFSETS({32'd25, 32'd25, 32'd25, 32'd25, 32'd25, 32'd22, 32'd19, 32'd13, 32'd0}), .READ_ROWS({5'd25, 5'd16, 5'd7, 5'd24, 5'd15, 5'd6, 5'd23, 5'd21, 5'd14, 5'd12, 5'd5, 5'd3, 5'd26, 5'd22, 5'd18, 5'd17, 5'd13, 5'd11, 5'd10, 5'd9, 5'd8, 5'd4, 5'd2, 5'd1, 5'd0}), .WRITE_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .WRITE_CONNECTIONS(35), .WRITE_OFFSETS({32'd35, 32'd32, 32'd29, 32'd25, 32'd21, 32'd17, 32'd13, 32'd9, 32'd0}), .WRITE_ROWS({5'd26, 5'd17, 5'd8, 5'd25, 5'd16, 5'd7, 5'd26, 5'd24, 5'd15, 5'd6, 5'd23, 5'd18, 5'd14, 5'd5, 5'd22, 5'd17, 5'd13, 5'd4, 5'd21, 5'd12, 5'd9, 5'd3, 5'd20, 5'd11, 5'd8, 5'd2, 5'd26, 5'd19, 5'd18, 5'd17, 5'd10, 5'd9, 5'd8, 5'd1, 5'd0}), .INIT_ENABLE(0)) bank_37 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_37_p7_en, bank_37_p6_en, bank_37_p5_en, bank_37_p4_en, bank_37_p3_en, bank_37_p2_en, bank_37_p1_en, bank_37_p0_en}),
    .we({bank_37_p7_we, bank_37_p6_we, bank_37_p5_we, bank_37_p4_we, bank_37_p3_we, bank_37_p2_we, bank_37_p1_we, bank_37_p0_we}),
    .addr({bank_37_p7_addr[4:0], bank_37_p6_addr[4:0], bank_37_p5_addr[4:0], bank_37_p4_addr[4:0], bank_37_p3_addr[4:0], bank_37_p2_addr[4:0], bank_37_p1_addr[4:0], bank_37_p0_addr[4:0]}),
    .read_index({5'd0, 5'd0, 5'd0, 5'd0, {3'd0, bank_37_read_p3_lut1, bank_37_read_p3_lut0}, {3'd0, bank_37_read_p2_lut0, bank_37_read_p2_addr[0]}, {2'd0, bank_37_read_p1_addr[4], bank_37_read_p1_lut1, bank_37_read_p1_lut0}, {1'd0, bank_37_read_p0_lut3, bank_37_read_p0_lut2, bank_37_read_p0_lut1, bank_37_read_p0_lut0}}),
    .be({1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_37_p7_wdata[7:0], bank_37_p6_wdata[7:0], bank_37_p5_wdata[7:0], bank_37_p4_wdata[7:0], bank_37_p3_wdata[7:0], bank_37_p2_wdata[7:0], bank_37_p1_wdata[7:0], bank_37_p0_wdata[7:0]}),
    .rdata({bank_37_p7_rdata, bank_37_p6_rdata, bank_37_p5_rdata, bank_37_p4_rdata, bank_37_p3_rdata, bank_37_p2_rdata, bank_37_p1_rdata, bank_37_p0_rdata})
);

// bank_38 (27 words × 8 bits)
wire bank_38_p0_en;
wire bank_38_p0_we;
wire [4:0] bank_38_p0_addr;
wire signed [7:0] bank_38_p0_wdata = 8'd0;
wire signed [7:0] bank_38_p0_rdata;
wire bank_38_p1_en;
wire bank_38_p1_we;
wire [4:0] bank_38_p1_addr;
wire signed [7:0] bank_38_p1_wdata = 8'd0;
wire signed [7:0] bank_38_p1_rdata;
wire bank_38_p2_en;
wire bank_38_p2_we;
wire [4:0] bank_38_p2_addr;
wire signed [7:0] bank_38_p2_wdata = 8'd0;
wire signed [7:0] bank_38_p2_rdata;
wire bank_38_p3_en;
wire [4:0] bank_38_p3_addr;
wire signed [7:0] bank_38_p3_wdata = 8'd0;
wire signed [7:0] bank_38_p3_rdata;
wire bank_38_p4_en;
wire [4:0] bank_38_p4_addr;
wire signed [7:0] bank_38_p4_wdata = 8'd0;
wire signed [7:0] bank_38_p4_rdata;
wire bank_38_p5_en;
wire bank_38_p5_we;
wire [4:0] bank_38_p5_addr;
wire signed [7:0] bank_38_p5_wdata = 8'd0;
wire signed [7:0] bank_38_p5_rdata;
wire bank_38_p6_en;
wire [4:0] bank_38_p6_addr;
wire signed [7:0] bank_38_p6_wdata = 8'd0;
wire signed [7:0] bank_38_p6_rdata;
wire bank_38_p7_en;
wire [4:0] bank_38_p7_addr;
wire signed [7:0] bank_38_p7_wdata = 8'd0;
wire signed [7:0] bank_38_p7_rdata;
wire bank_38_p8_en;
wire [4:0] bank_38_p8_addr;
wire signed [7:0] bank_38_p8_wdata = 8'd0;
wire signed [7:0] bank_38_p8_rdata;
wire bank_38_p9_en;
wire [4:0] bank_38_p9_addr;
wire signed [7:0] bank_38_p9_wdata = 8'd0;
wire signed [7:0] bank_38_p9_rdata;
wire bank_38_p10_en;
wire [4:0] bank_38_p10_addr;
wire signed [7:0] bank_38_p10_wdata = 8'd0;
wire signed [7:0] bank_38_p10_rdata;
wire bank_38_p11_en;
wire [4:0] bank_38_p11_addr;
wire signed [7:0] bank_38_p11_wdata = 8'd0;
wire signed [7:0] bank_38_p11_rdata;
wire bank_38_p12_en;
wire bank_38_p12_we;
wire [4:0] bank_38_p12_addr;
wire signed [7:0] bank_38_p12_wdata = 8'd0;
wire signed [7:0] bank_38_p12_rdata;
wire bank_38_p13_en;
wire bank_38_p13_we;
wire [4:0] bank_38_p13_addr;
wire signed [7:0] bank_38_p13_wdata = store_b122_c0_s4_payload_use_e0;
wire signed [7:0] bank_38_p13_rdata;
wire bank_38_p14_en;
wire bank_38_p14_we;
wire [4:0] bank_38_p14_addr;
wire signed [7:0] bank_38_p14_wdata = store_b122_c0_s24_payload_use_e0;
wire signed [7:0] bank_38_p14_rdata;
wire bank_38_p15_en;
wire bank_38_p15_we;
wire [4:0] bank_38_p15_addr;
wire signed [7:0] bank_38_p15_wdata = store_b122_c0_s45_payload_use_e0;
wire signed [7:0] bank_38_p15_rdata;
wire bank_38_p16_en;
wire bank_38_p16_we;
wire [4:0] bank_38_p16_addr;
wire signed [7:0] bank_38_p16_wdata = store_b122_c0_s65_payload_use_e0;
wire signed [7:0] bank_38_p16_rdata;
wire bank_38_p17_en;
wire bank_38_p17_we;
wire [4:0] bank_38_p17_addr;
wire signed [7:0] bank_38_p17_wdata = store_b122_c0_s85_payload_use_e0;
wire signed [7:0] bank_38_p17_rdata;
wire bank_38_p18_en;
wire bank_38_p18_we;
wire [4:0] bank_38_p18_addr;
wire signed [7:0] bank_38_p18_wdata = store_b122_c0_s105_payload_use_e0;
wire signed [7:0] bank_38_p18_rdata;
wire bank_38_p19_en;
wire bank_38_p19_we;
wire [4:0] bank_38_p19_addr;
wire signed [7:0] bank_38_p19_wdata = store_b122_c0_s125_payload_use_e0;
wire signed [7:0] bank_38_p19_rdata;
wire bank_38_p20_en;
wire bank_38_p20_we;
wire [4:0] bank_38_p20_addr;
wire signed [7:0] bank_38_p20_wdata = 8'd0;
wire signed [7:0] bank_38_p20_rdata;
wire bank_38_p21_en;
wire bank_38_p21_we;
wire [4:0] bank_38_p21_addr;
wire signed [7:0] bank_38_p21_wdata = store_b129_c0_s4_payload_use_e0;
wire signed [7:0] bank_38_p21_rdata;
wire bank_38_p22_en;
wire bank_38_p22_we;
wire [4:0] bank_38_p22_addr;
wire signed [7:0] bank_38_p22_wdata = store_b129_c0_s24_payload_use_e0;
wire signed [7:0] bank_38_p22_rdata;
wire bank_38_p23_en;
wire bank_38_p23_we;
wire [4:0] bank_38_p23_addr;
wire signed [7:0] bank_38_p23_wdata = store_b129_c0_s45_payload_use_e0;
wire signed [7:0] bank_38_p23_rdata;
wire bank_38_p24_en;
wire bank_38_p24_we;
wire [4:0] bank_38_p24_addr;
wire signed [7:0] bank_38_p24_wdata = store_b129_c0_s65_payload_use_e0;
wire signed [7:0] bank_38_p24_rdata;
wire bank_38_p25_en;
wire bank_38_p25_we;
wire [4:0] bank_38_p25_addr;
wire signed [7:0] bank_38_p25_wdata = store_b129_c0_s85_payload_use_e0;
wire signed [7:0] bank_38_p25_rdata;
wire bank_38_p26_en;
wire bank_38_p26_we;
wire [4:0] bank_38_p26_addr;
wire signed [7:0] bank_38_p26_wdata = store_b129_c0_s105_payload_use_e0;
wire signed [7:0] bank_38_p26_rdata;
wire bank_38_p27_en;
wire bank_38_p27_we;
wire [4:0] bank_38_p27_addr;
wire signed [7:0] bank_38_p27_wdata = store_b129_c0_s125_payload_use_e0;
wire signed [7:0] bank_38_p27_rdata;
wire bank_38_p28_en;
wire bank_38_p28_we;
wire [4:0] bank_38_p28_addr;
wire signed [7:0] bank_38_p28_wdata = 8'd0;
wire signed [7:0] bank_38_p28_rdata;
wire bank_38_p29_en;
wire bank_38_p29_we;
wire [4:0] bank_38_p29_addr;
wire signed [7:0] bank_38_p29_wdata = store_b136_c0_s4_payload_use_e0;
wire signed [7:0] bank_38_p29_rdata;
wire bank_38_p30_en;
wire bank_38_p30_we;
wire [4:0] bank_38_p30_addr;
wire signed [7:0] bank_38_p30_wdata = store_b136_c0_s24_payload_use_e0;
wire signed [7:0] bank_38_p30_rdata;
wire bank_38_p31_en;
wire bank_38_p31_we;
wire [4:0] bank_38_p31_addr;
wire signed [7:0] bank_38_p31_wdata = store_b136_c0_s45_payload_use_e0;
wire signed [7:0] bank_38_p31_rdata;
wire bank_38_p32_en;
wire bank_38_p32_we;
wire [4:0] bank_38_p32_addr;
wire signed [7:0] bank_38_p32_wdata = store_b136_c0_s65_payload_use_e0;
wire signed [7:0] bank_38_p32_rdata;
wire bank_38_p33_en;
wire bank_38_p33_we;
wire [4:0] bank_38_p33_addr;
wire signed [7:0] bank_38_p33_wdata = store_b136_c0_s85_payload_use_e0;
wire signed [7:0] bank_38_p33_rdata;
wire bank_38_p34_en;
wire bank_38_p34_we;
wire [4:0] bank_38_p34_addr;
wire signed [7:0] bank_38_p34_wdata = store_b136_c0_s105_payload_use_e0;
wire signed [7:0] bank_38_p34_rdata;
wire bank_38_p35_en;
wire bank_38_p35_we;
wire [4:0] bank_38_p35_addr;
wire signed [7:0] bank_38_p35_wdata = store_b136_c0_s125_payload_use_e0;
wire signed [7:0] bank_38_p35_rdata;
wire [4:0] bank_38_read_p3_addr = bank_38_p3_addr[4:0];
wire [4:0] bank_38_read_p4_addr = bank_38_p4_addr[4:0];
wire [4:0] bank_38_read_p6_addr = bank_38_p6_addr[4:0];
wire [4:0] bank_38_read_p7_addr = bank_38_p7_addr[4:0];
localparam [63:0] bank_38_read_p7_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_38_read_p7_lut0;
LUT6 #(.INIT(bank_38_read_p7_table0)) bank_38_read_p7_lut0_cell (.O(bank_38_read_p7_lut0), .I0(bank_38_read_p7_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_38_read_p7_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_38_read_p7_lut1;
LUT6 #(.INIT(bank_38_read_p7_table1)) bank_38_read_p7_lut1_cell (.O(bank_38_read_p7_lut1), .I0(bank_38_read_p7_addr[0]), .I1(bank_38_read_p7_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_38_read_p8_addr = bank_38_p8_addr[4:0];
wire [4:0] bank_38_read_p9_addr = bank_38_p9_addr[4:0];
localparam [63:0] bank_38_read_p9_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_38_read_p9_lut0;
LUT6 #(.INIT(bank_38_read_p9_table0)) bank_38_read_p9_lut0_cell (.O(bank_38_read_p9_lut0), .I0(bank_38_read_p9_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_38_read_p9_table1 = 64'h0000000000000008;
(* keep = "true" *) wire bank_38_read_p9_lut1;
LUT6 #(.INIT(bank_38_read_p9_table1)) bank_38_read_p9_lut1_cell (.O(bank_38_read_p9_lut1), .I0(bank_38_read_p9_addr[0]), .I1(bank_38_read_p9_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_38_read_p10_addr = bank_38_p10_addr[4:0];
localparam [63:0] bank_38_read_p10_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_38_read_p10_lut0;
LUT6 #(.INIT(bank_38_read_p10_table0)) bank_38_read_p10_lut0_cell (.O(bank_38_read_p10_lut0), .I0(bank_38_read_p10_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_38_read_p11_addr = bank_38_p11_addr[4:0];
localparam [63:0] bank_38_read_p11_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_38_read_p11_lut0;
LUT6 #(.INIT(bank_38_read_p11_table0)) bank_38_read_p11_lut0_cell (.O(bank_38_read_p11_lut0), .I0(bank_38_read_p11_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_38_read_p11_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_38_read_p11_lut1;
LUT6 #(.INIT(bank_38_read_p11_table1)) bank_38_read_p11_lut1_cell (.O(bank_38_read_p11_lut1), .I0(bank_38_read_p11_addr[0]), .I1(bank_38_read_p11_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
siderix_kernel__siderix_regfile #(.WORD_W(8), .ADDR_W(5), .DEPTH(27), .PORTS(36), .READ_LATENCY(0), .WRITE_GRANULE_W(8), .READ_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(22), .READ_OFFSETS({32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd19, 32'd16, 32'd13, 32'd10, 32'd7, 32'd5, 32'd5, 32'd2, 32'd0, 32'd0, 32'd0, 32'd0}), .READ_ROWS({5'd25, 5'd16, 5'd7, 5'd24, 5'd15, 5'd6, 5'd23, 5'd14, 5'd5, 5'd22, 5'd13, 5'd4, 5'd21, 5'd12, 5'd3, 5'd11, 5'd2, 5'd18, 5'd9, 5'd0, 5'd1, 5'd10}), .WRITE_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .WRITE_CONNECTIONS(30), .WRITE_OFFSETS({32'd30, 32'd29, 32'd28, 32'd27, 32'd26, 32'd25, 32'd24, 32'd23, 32'd22, 32'd21, 32'd20, 32'd19, 32'd18, 32'd17, 32'd16, 32'd15, 32'd14, 32'd13, 32'd12, 32'd11, 32'd10, 32'd9, 32'd8, 32'd7, 32'd6, 32'd6, 32'd6, 32'd6, 32'd6, 32'd6, 32'd6, 32'd3, 32'd3, 32'd3, 32'd2, 32'd1, 32'd0}), .WRITE_ROWS({5'd25, 5'd24, 5'd23, 5'd22, 5'd21, 5'd20, 5'd19, 5'd18, 5'd16, 5'd15, 5'd14, 5'd13, 5'd12, 5'd11, 5'd10, 5'd9, 5'd7, 5'd6, 5'd5, 5'd4, 5'd3, 5'd2, 5'd1, 5'd0, 5'd18, 5'd9, 5'd0, 5'd18, 5'd9, 5'd0}), .INIT_ENABLE(0)) bank_38 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_38_p35_en, bank_38_p34_en, bank_38_p33_en, bank_38_p32_en, bank_38_p31_en, bank_38_p30_en, bank_38_p29_en, bank_38_p28_en, bank_38_p27_en, bank_38_p26_en, bank_38_p25_en, bank_38_p24_en, bank_38_p23_en, bank_38_p22_en, bank_38_p21_en, bank_38_p20_en, bank_38_p19_en, bank_38_p18_en, bank_38_p17_en, bank_38_p16_en, bank_38_p15_en, bank_38_p14_en, bank_38_p13_en, bank_38_p12_en, bank_38_p11_en, bank_38_p10_en, bank_38_p9_en, bank_38_p8_en, bank_38_p7_en, bank_38_p6_en, bank_38_p5_en, bank_38_p4_en, bank_38_p3_en, bank_38_p2_en, bank_38_p1_en, bank_38_p0_en}),
    .we({bank_38_p35_we, bank_38_p34_we, bank_38_p33_we, bank_38_p32_we, bank_38_p31_we, bank_38_p30_we, bank_38_p29_we, bank_38_p28_we, bank_38_p27_we, bank_38_p26_we, bank_38_p25_we, bank_38_p24_we, bank_38_p23_we, bank_38_p22_we, bank_38_p21_we, bank_38_p20_we, bank_38_p19_we, bank_38_p18_we, bank_38_p17_we, bank_38_p16_we, bank_38_p15_we, bank_38_p14_we, bank_38_p13_we, bank_38_p12_we, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, bank_38_p5_we, 1'd0, 1'd0, bank_38_p2_we, bank_38_p1_we, bank_38_p0_we}),
    .addr({bank_38_p35_addr[4:0], bank_38_p34_addr[4:0], bank_38_p33_addr[4:0], bank_38_p32_addr[4:0], bank_38_p31_addr[4:0], bank_38_p30_addr[4:0], bank_38_p29_addr[4:0], bank_38_p28_addr[4:0], bank_38_p27_addr[4:0], bank_38_p26_addr[4:0], bank_38_p25_addr[4:0], bank_38_p24_addr[4:0], bank_38_p23_addr[4:0], bank_38_p22_addr[4:0], bank_38_p21_addr[4:0], bank_38_p20_addr[4:0], bank_38_p19_addr[4:0], bank_38_p18_addr[4:0], bank_38_p17_addr[4:0], bank_38_p16_addr[4:0], bank_38_p15_addr[4:0], bank_38_p14_addr[4:0], bank_38_p13_addr[4:0], bank_38_p12_addr[4:0], bank_38_p11_addr[4:0], bank_38_p10_addr[4:0], bank_38_p9_addr[4:0], bank_38_p8_addr[4:0], bank_38_p7_addr[4:0], bank_38_p6_addr[4:0], bank_38_p5_addr[4:0], bank_38_p4_addr[4:0], bank_38_p3_addr[4:0], bank_38_p2_addr[4:0], bank_38_p1_addr[4:0], bank_38_p0_addr[4:0]}),
    .read_index({5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, {3'd0, bank_38_read_p11_lut1, bank_38_read_p11_lut0}, {3'd0, bank_38_read_p10_lut0, bank_38_read_p10_addr[0]}, {3'd0, bank_38_read_p9_lut1, bank_38_read_p9_lut0}, {3'd0, bank_38_read_p8_addr[1], bank_38_read_p8_addr[0]}, {3'd0, bank_38_read_p7_lut1, bank_38_read_p7_lut0}, {4'd0, bank_38_read_p6_addr[0]}, 5'd0, {3'd0, bank_38_read_p4_addr[1], bank_38_read_p4_addr[0]}, {4'd0, bank_38_read_p3_addr[0]}, 5'd0, 5'd0, 5'd0}),
    .be({1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_38_p35_wdata[7:0], bank_38_p34_wdata[7:0], bank_38_p33_wdata[7:0], bank_38_p32_wdata[7:0], bank_38_p31_wdata[7:0], bank_38_p30_wdata[7:0], bank_38_p29_wdata[7:0], bank_38_p28_wdata[7:0], bank_38_p27_wdata[7:0], bank_38_p26_wdata[7:0], bank_38_p25_wdata[7:0], bank_38_p24_wdata[7:0], bank_38_p23_wdata[7:0], bank_38_p22_wdata[7:0], bank_38_p21_wdata[7:0], bank_38_p20_wdata[7:0], bank_38_p19_wdata[7:0], bank_38_p18_wdata[7:0], bank_38_p17_wdata[7:0], bank_38_p16_wdata[7:0], bank_38_p15_wdata[7:0], bank_38_p14_wdata[7:0], bank_38_p13_wdata[7:0], bank_38_p12_wdata[7:0], bank_38_p11_wdata[7:0], bank_38_p10_wdata[7:0], bank_38_p9_wdata[7:0], bank_38_p8_wdata[7:0], bank_38_p7_wdata[7:0], bank_38_p6_wdata[7:0], bank_38_p5_wdata[7:0], bank_38_p4_wdata[7:0], bank_38_p3_wdata[7:0], bank_38_p2_wdata[7:0], bank_38_p1_wdata[7:0], bank_38_p0_wdata[7:0]}),
    .rdata({bank_38_p35_rdata, bank_38_p34_rdata, bank_38_p33_rdata, bank_38_p32_rdata, bank_38_p31_rdata, bank_38_p30_rdata, bank_38_p29_rdata, bank_38_p28_rdata, bank_38_p27_rdata, bank_38_p26_rdata, bank_38_p25_rdata, bank_38_p24_rdata, bank_38_p23_rdata, bank_38_p22_rdata, bank_38_p21_rdata, bank_38_p20_rdata, bank_38_p19_rdata, bank_38_p18_rdata, bank_38_p17_rdata, bank_38_p16_rdata, bank_38_p15_rdata, bank_38_p14_rdata, bank_38_p13_rdata, bank_38_p12_rdata, bank_38_p11_rdata, bank_38_p10_rdata, bank_38_p9_rdata, bank_38_p8_rdata, bank_38_p7_rdata, bank_38_p6_rdata, bank_38_p5_rdata, bank_38_p4_rdata, bank_38_p3_rdata, bank_38_p2_rdata, bank_38_p1_rdata, bank_38_p0_rdata})
);

// bank_39 (27 words × 8 bits)
wire bank_39_p0_en;
wire bank_39_p0_we;
wire [4:0] bank_39_p0_addr;
wire signed [7:0] bank_39_p0_wdata = 8'd0;
wire signed [7:0] bank_39_p0_rdata;
wire bank_39_p1_en;
wire bank_39_p1_we;
wire [4:0] bank_39_p1_addr;
wire signed [7:0] bank_39_p1_wdata = 8'd0;
wire signed [7:0] bank_39_p1_rdata;
wire bank_39_p2_en;
wire bank_39_p2_we;
wire [4:0] bank_39_p2_addr;
wire signed [7:0] bank_39_p2_wdata = 8'd0;
wire signed [7:0] bank_39_p2_rdata;
wire bank_39_p3_en;
wire [4:0] bank_39_p3_addr;
wire signed [7:0] bank_39_p3_wdata = 8'd0;
wire signed [7:0] bank_39_p3_rdata;
wire bank_39_p4_en;
wire [4:0] bank_39_p4_addr;
wire signed [7:0] bank_39_p4_wdata = 8'd0;
wire signed [7:0] bank_39_p4_rdata;
wire bank_39_p5_en;
wire bank_39_p5_we;
wire [4:0] bank_39_p5_addr;
wire signed [7:0] bank_39_p5_wdata = 8'd0;
wire signed [7:0] bank_39_p5_rdata;
wire bank_39_p6_en;
wire [4:0] bank_39_p6_addr;
wire signed [7:0] bank_39_p6_wdata = 8'd0;
wire signed [7:0] bank_39_p6_rdata;
wire bank_39_p7_en;
wire [4:0] bank_39_p7_addr;
wire signed [7:0] bank_39_p7_wdata = 8'd0;
wire signed [7:0] bank_39_p7_rdata;
wire bank_39_p8_en;
wire [4:0] bank_39_p8_addr;
wire signed [7:0] bank_39_p8_wdata = 8'd0;
wire signed [7:0] bank_39_p8_rdata;
wire bank_39_p9_en;
wire [4:0] bank_39_p9_addr;
wire signed [7:0] bank_39_p9_wdata = 8'd0;
wire signed [7:0] bank_39_p9_rdata;
wire bank_39_p10_en;
wire [4:0] bank_39_p10_addr;
wire signed [7:0] bank_39_p10_wdata = 8'd0;
wire signed [7:0] bank_39_p10_rdata;
wire bank_39_p11_en;
wire [4:0] bank_39_p11_addr;
wire signed [7:0] bank_39_p11_wdata = 8'd0;
wire signed [7:0] bank_39_p11_rdata;
wire bank_39_p12_en;
wire bank_39_p12_we;
wire [4:0] bank_39_p12_addr;
wire signed [7:0] bank_39_p12_wdata = 8'd0;
wire signed [7:0] bank_39_p12_rdata;
wire bank_39_p13_en;
wire bank_39_p13_we;
wire [4:0] bank_39_p13_addr;
wire signed [7:0] bank_39_p13_wdata = store_b122_c0_s7_payload_use_e0;
wire signed [7:0] bank_39_p13_rdata;
wire bank_39_p14_en;
wire bank_39_p14_we;
wire [4:0] bank_39_p14_addr;
wire signed [7:0] bank_39_p14_wdata = store_b122_c0_s27_payload_use_e0;
wire signed [7:0] bank_39_p14_rdata;
wire bank_39_p15_en;
wire bank_39_p15_we;
wire [4:0] bank_39_p15_addr;
wire signed [7:0] bank_39_p15_wdata = store_b122_c0_s48_payload_use_e0;
wire signed [7:0] bank_39_p15_rdata;
wire bank_39_p16_en;
wire bank_39_p16_we;
wire [4:0] bank_39_p16_addr;
wire signed [7:0] bank_39_p16_wdata = store_b122_c0_s68_payload_use_e0;
wire signed [7:0] bank_39_p16_rdata;
wire bank_39_p17_en;
wire bank_39_p17_we;
wire [4:0] bank_39_p17_addr;
wire signed [7:0] bank_39_p17_wdata = store_b122_c0_s88_payload_use_e0;
wire signed [7:0] bank_39_p17_rdata;
wire bank_39_p18_en;
wire bank_39_p18_we;
wire [4:0] bank_39_p18_addr;
wire signed [7:0] bank_39_p18_wdata = store_b122_c0_s108_payload_use_e0;
wire signed [7:0] bank_39_p18_rdata;
wire bank_39_p19_en;
wire bank_39_p19_we;
wire [4:0] bank_39_p19_addr;
wire signed [7:0] bank_39_p19_wdata = store_b122_c0_s128_payload_use_e0;
wire signed [7:0] bank_39_p19_rdata;
wire bank_39_p20_en;
wire bank_39_p20_we;
wire [4:0] bank_39_p20_addr;
wire signed [7:0] bank_39_p20_wdata = 8'd0;
wire signed [7:0] bank_39_p20_rdata;
wire bank_39_p21_en;
wire bank_39_p21_we;
wire [4:0] bank_39_p21_addr;
wire signed [7:0] bank_39_p21_wdata = store_b129_c0_s7_payload_use_e0;
wire signed [7:0] bank_39_p21_rdata;
wire bank_39_p22_en;
wire bank_39_p22_we;
wire [4:0] bank_39_p22_addr;
wire signed [7:0] bank_39_p22_wdata = store_b129_c0_s27_payload_use_e0;
wire signed [7:0] bank_39_p22_rdata;
wire bank_39_p23_en;
wire bank_39_p23_we;
wire [4:0] bank_39_p23_addr;
wire signed [7:0] bank_39_p23_wdata = store_b129_c0_s48_payload_use_e0;
wire signed [7:0] bank_39_p23_rdata;
wire bank_39_p24_en;
wire bank_39_p24_we;
wire [4:0] bank_39_p24_addr;
wire signed [7:0] bank_39_p24_wdata = store_b129_c0_s68_payload_use_e0;
wire signed [7:0] bank_39_p24_rdata;
wire bank_39_p25_en;
wire bank_39_p25_we;
wire [4:0] bank_39_p25_addr;
wire signed [7:0] bank_39_p25_wdata = store_b129_c0_s88_payload_use_e0;
wire signed [7:0] bank_39_p25_rdata;
wire bank_39_p26_en;
wire bank_39_p26_we;
wire [4:0] bank_39_p26_addr;
wire signed [7:0] bank_39_p26_wdata = store_b129_c0_s108_payload_use_e0;
wire signed [7:0] bank_39_p26_rdata;
wire bank_39_p27_en;
wire bank_39_p27_we;
wire [4:0] bank_39_p27_addr;
wire signed [7:0] bank_39_p27_wdata = store_b129_c0_s128_payload_use_e0;
wire signed [7:0] bank_39_p27_rdata;
wire bank_39_p28_en;
wire bank_39_p28_we;
wire [4:0] bank_39_p28_addr;
wire signed [7:0] bank_39_p28_wdata = 8'd0;
wire signed [7:0] bank_39_p28_rdata;
wire bank_39_p29_en;
wire bank_39_p29_we;
wire [4:0] bank_39_p29_addr;
wire signed [7:0] bank_39_p29_wdata = store_b136_c0_s7_payload_use_e0;
wire signed [7:0] bank_39_p29_rdata;
wire bank_39_p30_en;
wire bank_39_p30_we;
wire [4:0] bank_39_p30_addr;
wire signed [7:0] bank_39_p30_wdata = store_b136_c0_s27_payload_use_e0;
wire signed [7:0] bank_39_p30_rdata;
wire bank_39_p31_en;
wire bank_39_p31_we;
wire [4:0] bank_39_p31_addr;
wire signed [7:0] bank_39_p31_wdata = store_b136_c0_s48_payload_use_e0;
wire signed [7:0] bank_39_p31_rdata;
wire bank_39_p32_en;
wire bank_39_p32_we;
wire [4:0] bank_39_p32_addr;
wire signed [7:0] bank_39_p32_wdata = store_b136_c0_s68_payload_use_e0;
wire signed [7:0] bank_39_p32_rdata;
wire bank_39_p33_en;
wire bank_39_p33_we;
wire [4:0] bank_39_p33_addr;
wire signed [7:0] bank_39_p33_wdata = store_b136_c0_s88_payload_use_e0;
wire signed [7:0] bank_39_p33_rdata;
wire bank_39_p34_en;
wire bank_39_p34_we;
wire [4:0] bank_39_p34_addr;
wire signed [7:0] bank_39_p34_wdata = store_b136_c0_s108_payload_use_e0;
wire signed [7:0] bank_39_p34_rdata;
wire bank_39_p35_en;
wire bank_39_p35_we;
wire [4:0] bank_39_p35_addr;
wire signed [7:0] bank_39_p35_wdata = store_b136_c0_s128_payload_use_e0;
wire signed [7:0] bank_39_p35_rdata;
wire [4:0] bank_39_read_p3_addr = bank_39_p3_addr[4:0];
wire [4:0] bank_39_read_p4_addr = bank_39_p4_addr[4:0];
wire [4:0] bank_39_read_p6_addr = bank_39_p6_addr[4:0];
wire [4:0] bank_39_read_p7_addr = bank_39_p7_addr[4:0];
localparam [63:0] bank_39_read_p7_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_39_read_p7_lut0;
LUT6 #(.INIT(bank_39_read_p7_table0)) bank_39_read_p7_lut0_cell (.O(bank_39_read_p7_lut0), .I0(bank_39_read_p7_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_39_read_p7_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_39_read_p7_lut1;
LUT6 #(.INIT(bank_39_read_p7_table1)) bank_39_read_p7_lut1_cell (.O(bank_39_read_p7_lut1), .I0(bank_39_read_p7_addr[0]), .I1(bank_39_read_p7_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_39_read_p8_addr = bank_39_p8_addr[4:0];
wire [4:0] bank_39_read_p9_addr = bank_39_p9_addr[4:0];
localparam [63:0] bank_39_read_p9_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_39_read_p9_lut0;
LUT6 #(.INIT(bank_39_read_p9_table0)) bank_39_read_p9_lut0_cell (.O(bank_39_read_p9_lut0), .I0(bank_39_read_p9_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_39_read_p9_table1 = 64'h0000000000000008;
(* keep = "true" *) wire bank_39_read_p9_lut1;
LUT6 #(.INIT(bank_39_read_p9_table1)) bank_39_read_p9_lut1_cell (.O(bank_39_read_p9_lut1), .I0(bank_39_read_p9_addr[0]), .I1(bank_39_read_p9_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_39_read_p10_addr = bank_39_p10_addr[4:0];
localparam [63:0] bank_39_read_p10_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_39_read_p10_lut0;
LUT6 #(.INIT(bank_39_read_p10_table0)) bank_39_read_p10_lut0_cell (.O(bank_39_read_p10_lut0), .I0(bank_39_read_p10_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_39_read_p11_addr = bank_39_p11_addr[4:0];
localparam [63:0] bank_39_read_p11_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_39_read_p11_lut0;
LUT6 #(.INIT(bank_39_read_p11_table0)) bank_39_read_p11_lut0_cell (.O(bank_39_read_p11_lut0), .I0(bank_39_read_p11_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_39_read_p11_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_39_read_p11_lut1;
LUT6 #(.INIT(bank_39_read_p11_table1)) bank_39_read_p11_lut1_cell (.O(bank_39_read_p11_lut1), .I0(bank_39_read_p11_addr[0]), .I1(bank_39_read_p11_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
siderix_kernel__siderix_regfile #(.WORD_W(8), .ADDR_W(5), .DEPTH(27), .PORTS(36), .READ_LATENCY(0), .WRITE_GRANULE_W(8), .READ_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(22), .READ_OFFSETS({32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd19, 32'd16, 32'd13, 32'd10, 32'd7, 32'd5, 32'd5, 32'd2, 32'd0, 32'd0, 32'd0, 32'd0}), .READ_ROWS({5'd25, 5'd16, 5'd7, 5'd24, 5'd15, 5'd6, 5'd23, 5'd14, 5'd5, 5'd22, 5'd13, 5'd4, 5'd21, 5'd12, 5'd3, 5'd11, 5'd2, 5'd18, 5'd9, 5'd0, 5'd1, 5'd10}), .WRITE_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .WRITE_CONNECTIONS(30), .WRITE_OFFSETS({32'd30, 32'd29, 32'd28, 32'd27, 32'd26, 32'd25, 32'd24, 32'd23, 32'd22, 32'd21, 32'd20, 32'd19, 32'd18, 32'd17, 32'd16, 32'd15, 32'd14, 32'd13, 32'd12, 32'd11, 32'd10, 32'd9, 32'd8, 32'd7, 32'd6, 32'd6, 32'd6, 32'd6, 32'd6, 32'd6, 32'd6, 32'd3, 32'd3, 32'd3, 32'd2, 32'd1, 32'd0}), .WRITE_ROWS({5'd25, 5'd24, 5'd23, 5'd22, 5'd21, 5'd20, 5'd19, 5'd18, 5'd16, 5'd15, 5'd14, 5'd13, 5'd12, 5'd11, 5'd10, 5'd9, 5'd7, 5'd6, 5'd5, 5'd4, 5'd3, 5'd2, 5'd1, 5'd0, 5'd18, 5'd9, 5'd0, 5'd18, 5'd9, 5'd0}), .INIT_ENABLE(0)) bank_39 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_39_p35_en, bank_39_p34_en, bank_39_p33_en, bank_39_p32_en, bank_39_p31_en, bank_39_p30_en, bank_39_p29_en, bank_39_p28_en, bank_39_p27_en, bank_39_p26_en, bank_39_p25_en, bank_39_p24_en, bank_39_p23_en, bank_39_p22_en, bank_39_p21_en, bank_39_p20_en, bank_39_p19_en, bank_39_p18_en, bank_39_p17_en, bank_39_p16_en, bank_39_p15_en, bank_39_p14_en, bank_39_p13_en, bank_39_p12_en, bank_39_p11_en, bank_39_p10_en, bank_39_p9_en, bank_39_p8_en, bank_39_p7_en, bank_39_p6_en, bank_39_p5_en, bank_39_p4_en, bank_39_p3_en, bank_39_p2_en, bank_39_p1_en, bank_39_p0_en}),
    .we({bank_39_p35_we, bank_39_p34_we, bank_39_p33_we, bank_39_p32_we, bank_39_p31_we, bank_39_p30_we, bank_39_p29_we, bank_39_p28_we, bank_39_p27_we, bank_39_p26_we, bank_39_p25_we, bank_39_p24_we, bank_39_p23_we, bank_39_p22_we, bank_39_p21_we, bank_39_p20_we, bank_39_p19_we, bank_39_p18_we, bank_39_p17_we, bank_39_p16_we, bank_39_p15_we, bank_39_p14_we, bank_39_p13_we, bank_39_p12_we, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, bank_39_p5_we, 1'd0, 1'd0, bank_39_p2_we, bank_39_p1_we, bank_39_p0_we}),
    .addr({bank_39_p35_addr[4:0], bank_39_p34_addr[4:0], bank_39_p33_addr[4:0], bank_39_p32_addr[4:0], bank_39_p31_addr[4:0], bank_39_p30_addr[4:0], bank_39_p29_addr[4:0], bank_39_p28_addr[4:0], bank_39_p27_addr[4:0], bank_39_p26_addr[4:0], bank_39_p25_addr[4:0], bank_39_p24_addr[4:0], bank_39_p23_addr[4:0], bank_39_p22_addr[4:0], bank_39_p21_addr[4:0], bank_39_p20_addr[4:0], bank_39_p19_addr[4:0], bank_39_p18_addr[4:0], bank_39_p17_addr[4:0], bank_39_p16_addr[4:0], bank_39_p15_addr[4:0], bank_39_p14_addr[4:0], bank_39_p13_addr[4:0], bank_39_p12_addr[4:0], bank_39_p11_addr[4:0], bank_39_p10_addr[4:0], bank_39_p9_addr[4:0], bank_39_p8_addr[4:0], bank_39_p7_addr[4:0], bank_39_p6_addr[4:0], bank_39_p5_addr[4:0], bank_39_p4_addr[4:0], bank_39_p3_addr[4:0], bank_39_p2_addr[4:0], bank_39_p1_addr[4:0], bank_39_p0_addr[4:0]}),
    .read_index({5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, {3'd0, bank_39_read_p11_lut1, bank_39_read_p11_lut0}, {3'd0, bank_39_read_p10_lut0, bank_39_read_p10_addr[0]}, {3'd0, bank_39_read_p9_lut1, bank_39_read_p9_lut0}, {3'd0, bank_39_read_p8_addr[1], bank_39_read_p8_addr[0]}, {3'd0, bank_39_read_p7_lut1, bank_39_read_p7_lut0}, {4'd0, bank_39_read_p6_addr[0]}, 5'd0, {3'd0, bank_39_read_p4_addr[1], bank_39_read_p4_addr[0]}, {4'd0, bank_39_read_p3_addr[0]}, 5'd0, 5'd0, 5'd0}),
    .be({1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_39_p35_wdata[7:0], bank_39_p34_wdata[7:0], bank_39_p33_wdata[7:0], bank_39_p32_wdata[7:0], bank_39_p31_wdata[7:0], bank_39_p30_wdata[7:0], bank_39_p29_wdata[7:0], bank_39_p28_wdata[7:0], bank_39_p27_wdata[7:0], bank_39_p26_wdata[7:0], bank_39_p25_wdata[7:0], bank_39_p24_wdata[7:0], bank_39_p23_wdata[7:0], bank_39_p22_wdata[7:0], bank_39_p21_wdata[7:0], bank_39_p20_wdata[7:0], bank_39_p19_wdata[7:0], bank_39_p18_wdata[7:0], bank_39_p17_wdata[7:0], bank_39_p16_wdata[7:0], bank_39_p15_wdata[7:0], bank_39_p14_wdata[7:0], bank_39_p13_wdata[7:0], bank_39_p12_wdata[7:0], bank_39_p11_wdata[7:0], bank_39_p10_wdata[7:0], bank_39_p9_wdata[7:0], bank_39_p8_wdata[7:0], bank_39_p7_wdata[7:0], bank_39_p6_wdata[7:0], bank_39_p5_wdata[7:0], bank_39_p4_wdata[7:0], bank_39_p3_wdata[7:0], bank_39_p2_wdata[7:0], bank_39_p1_wdata[7:0], bank_39_p0_wdata[7:0]}),
    .rdata({bank_39_p35_rdata, bank_39_p34_rdata, bank_39_p33_rdata, bank_39_p32_rdata, bank_39_p31_rdata, bank_39_p30_rdata, bank_39_p29_rdata, bank_39_p28_rdata, bank_39_p27_rdata, bank_39_p26_rdata, bank_39_p25_rdata, bank_39_p24_rdata, bank_39_p23_rdata, bank_39_p22_rdata, bank_39_p21_rdata, bank_39_p20_rdata, bank_39_p19_rdata, bank_39_p18_rdata, bank_39_p17_rdata, bank_39_p16_rdata, bank_39_p15_rdata, bank_39_p14_rdata, bank_39_p13_rdata, bank_39_p12_rdata, bank_39_p11_rdata, bank_39_p10_rdata, bank_39_p9_rdata, bank_39_p8_rdata, bank_39_p7_rdata, bank_39_p6_rdata, bank_39_p5_rdata, bank_39_p4_rdata, bank_39_p3_rdata, bank_39_p2_rdata, bank_39_p1_rdata, bank_39_p0_rdata})
);

// bank_40 (27 words × 8 bits)
wire bank_40_p0_en;
wire bank_40_p0_we;
wire [4:0] bank_40_p0_addr;
wire signed [7:0] bank_40_p0_wdata = 8'd0;
wire signed [7:0] bank_40_p0_rdata;
wire bank_40_p1_en;
wire bank_40_p1_we;
wire [4:0] bank_40_p1_addr;
wire signed [7:0] bank_40_p1_wdata = 8'd0;
wire signed [7:0] bank_40_p1_rdata;
wire bank_40_p2_en;
wire bank_40_p2_we;
wire [4:0] bank_40_p2_addr;
wire signed [7:0] bank_40_p2_wdata = 8'd0;
wire signed [7:0] bank_40_p2_rdata;
wire bank_40_p3_en;
wire [4:0] bank_40_p3_addr;
wire signed [7:0] bank_40_p3_wdata = 8'd0;
wire signed [7:0] bank_40_p3_rdata;
wire bank_40_p4_en;
wire [4:0] bank_40_p4_addr;
wire signed [7:0] bank_40_p4_wdata = 8'd0;
wire signed [7:0] bank_40_p4_rdata;
wire bank_40_p5_en;
wire bank_40_p5_we;
wire [4:0] bank_40_p5_addr;
wire signed [7:0] bank_40_p5_wdata = 8'd0;
wire signed [7:0] bank_40_p5_rdata;
wire bank_40_p6_en;
wire [4:0] bank_40_p6_addr;
wire signed [7:0] bank_40_p6_wdata = 8'd0;
wire signed [7:0] bank_40_p6_rdata;
wire bank_40_p7_en;
wire [4:0] bank_40_p7_addr;
wire signed [7:0] bank_40_p7_wdata = 8'd0;
wire signed [7:0] bank_40_p7_rdata;
wire bank_40_p8_en;
wire [4:0] bank_40_p8_addr;
wire signed [7:0] bank_40_p8_wdata = 8'd0;
wire signed [7:0] bank_40_p8_rdata;
wire bank_40_p9_en;
wire [4:0] bank_40_p9_addr;
wire signed [7:0] bank_40_p9_wdata = 8'd0;
wire signed [7:0] bank_40_p9_rdata;
wire bank_40_p10_en;
wire [4:0] bank_40_p10_addr;
wire signed [7:0] bank_40_p10_wdata = 8'd0;
wire signed [7:0] bank_40_p10_rdata;
wire bank_40_p11_en;
wire [4:0] bank_40_p11_addr;
wire signed [7:0] bank_40_p11_wdata = 8'd0;
wire signed [7:0] bank_40_p11_rdata;
wire bank_40_p12_en;
wire bank_40_p12_we;
wire [4:0] bank_40_p12_addr;
wire signed [7:0] bank_40_p12_wdata = 8'd0;
wire signed [7:0] bank_40_p12_rdata;
wire bank_40_p13_en;
wire bank_40_p13_we;
wire [4:0] bank_40_p13_addr;
wire signed [7:0] bank_40_p13_wdata = store_b122_c0_s9_payload_use_e0;
wire signed [7:0] bank_40_p13_rdata;
wire bank_40_p14_en;
wire bank_40_p14_we;
wire [4:0] bank_40_p14_addr;
wire signed [7:0] bank_40_p14_wdata = store_b122_c0_s29_payload_use_e0;
wire signed [7:0] bank_40_p14_rdata;
wire bank_40_p15_en;
wire bank_40_p15_we;
wire [4:0] bank_40_p15_addr;
wire signed [7:0] bank_40_p15_wdata = store_b122_c0_s50_payload_use_e0;
wire signed [7:0] bank_40_p15_rdata;
wire bank_40_p16_en;
wire bank_40_p16_we;
wire [4:0] bank_40_p16_addr;
wire signed [7:0] bank_40_p16_wdata = store_b122_c0_s70_payload_use_e0;
wire signed [7:0] bank_40_p16_rdata;
wire bank_40_p17_en;
wire bank_40_p17_we;
wire [4:0] bank_40_p17_addr;
wire signed [7:0] bank_40_p17_wdata = store_b122_c0_s90_payload_use_e0;
wire signed [7:0] bank_40_p17_rdata;
wire bank_40_p18_en;
wire bank_40_p18_we;
wire [4:0] bank_40_p18_addr;
wire signed [7:0] bank_40_p18_wdata = store_b122_c0_s110_payload_use_e0;
wire signed [7:0] bank_40_p18_rdata;
wire bank_40_p19_en;
wire bank_40_p19_we;
wire [4:0] bank_40_p19_addr;
wire signed [7:0] bank_40_p19_wdata = store_b122_c0_s130_payload_use_e0;
wire signed [7:0] bank_40_p19_rdata;
wire bank_40_p20_en;
wire bank_40_p20_we;
wire [4:0] bank_40_p20_addr;
wire signed [7:0] bank_40_p20_wdata = 8'd0;
wire signed [7:0] bank_40_p20_rdata;
wire bank_40_p21_en;
wire bank_40_p21_we;
wire [4:0] bank_40_p21_addr;
wire signed [7:0] bank_40_p21_wdata = store_b129_c0_s9_payload_use_e0;
wire signed [7:0] bank_40_p21_rdata;
wire bank_40_p22_en;
wire bank_40_p22_we;
wire [4:0] bank_40_p22_addr;
wire signed [7:0] bank_40_p22_wdata = store_b129_c0_s29_payload_use_e0;
wire signed [7:0] bank_40_p22_rdata;
wire bank_40_p23_en;
wire bank_40_p23_we;
wire [4:0] bank_40_p23_addr;
wire signed [7:0] bank_40_p23_wdata = store_b129_c0_s50_payload_use_e0;
wire signed [7:0] bank_40_p23_rdata;
wire bank_40_p24_en;
wire bank_40_p24_we;
wire [4:0] bank_40_p24_addr;
wire signed [7:0] bank_40_p24_wdata = store_b129_c0_s70_payload_use_e0;
wire signed [7:0] bank_40_p24_rdata;
wire bank_40_p25_en;
wire bank_40_p25_we;
wire [4:0] bank_40_p25_addr;
wire signed [7:0] bank_40_p25_wdata = store_b129_c0_s90_payload_use_e0;
wire signed [7:0] bank_40_p25_rdata;
wire bank_40_p26_en;
wire bank_40_p26_we;
wire [4:0] bank_40_p26_addr;
wire signed [7:0] bank_40_p26_wdata = store_b129_c0_s110_payload_use_e0;
wire signed [7:0] bank_40_p26_rdata;
wire bank_40_p27_en;
wire bank_40_p27_we;
wire [4:0] bank_40_p27_addr;
wire signed [7:0] bank_40_p27_wdata = store_b129_c0_s130_payload_use_e0;
wire signed [7:0] bank_40_p27_rdata;
wire bank_40_p28_en;
wire bank_40_p28_we;
wire [4:0] bank_40_p28_addr;
wire signed [7:0] bank_40_p28_wdata = 8'd0;
wire signed [7:0] bank_40_p28_rdata;
wire bank_40_p29_en;
wire bank_40_p29_we;
wire [4:0] bank_40_p29_addr;
wire signed [7:0] bank_40_p29_wdata = store_b136_c0_s9_payload_use_e0;
wire signed [7:0] bank_40_p29_rdata;
wire bank_40_p30_en;
wire bank_40_p30_we;
wire [4:0] bank_40_p30_addr;
wire signed [7:0] bank_40_p30_wdata = store_b136_c0_s29_payload_use_e0;
wire signed [7:0] bank_40_p30_rdata;
wire bank_40_p31_en;
wire bank_40_p31_we;
wire [4:0] bank_40_p31_addr;
wire signed [7:0] bank_40_p31_wdata = store_b136_c0_s50_payload_use_e0;
wire signed [7:0] bank_40_p31_rdata;
wire bank_40_p32_en;
wire bank_40_p32_we;
wire [4:0] bank_40_p32_addr;
wire signed [7:0] bank_40_p32_wdata = store_b136_c0_s70_payload_use_e0;
wire signed [7:0] bank_40_p32_rdata;
wire bank_40_p33_en;
wire bank_40_p33_we;
wire [4:0] bank_40_p33_addr;
wire signed [7:0] bank_40_p33_wdata = store_b136_c0_s90_payload_use_e0;
wire signed [7:0] bank_40_p33_rdata;
wire bank_40_p34_en;
wire bank_40_p34_we;
wire [4:0] bank_40_p34_addr;
wire signed [7:0] bank_40_p34_wdata = store_b136_c0_s110_payload_use_e0;
wire signed [7:0] bank_40_p34_rdata;
wire bank_40_p35_en;
wire bank_40_p35_we;
wire [4:0] bank_40_p35_addr;
wire signed [7:0] bank_40_p35_wdata = store_b136_c0_s130_payload_use_e0;
wire signed [7:0] bank_40_p35_rdata;
wire [4:0] bank_40_read_p3_addr = bank_40_p3_addr[4:0];
wire [4:0] bank_40_read_p4_addr = bank_40_p4_addr[4:0];
wire [4:0] bank_40_read_p6_addr = bank_40_p6_addr[4:0];
wire [4:0] bank_40_read_p7_addr = bank_40_p7_addr[4:0];
localparam [63:0] bank_40_read_p7_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_40_read_p7_lut0;
LUT6 #(.INIT(bank_40_read_p7_table0)) bank_40_read_p7_lut0_cell (.O(bank_40_read_p7_lut0), .I0(bank_40_read_p7_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_40_read_p7_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_40_read_p7_lut1;
LUT6 #(.INIT(bank_40_read_p7_table1)) bank_40_read_p7_lut1_cell (.O(bank_40_read_p7_lut1), .I0(bank_40_read_p7_addr[0]), .I1(bank_40_read_p7_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_40_read_p8_addr = bank_40_p8_addr[4:0];
wire [4:0] bank_40_read_p9_addr = bank_40_p9_addr[4:0];
localparam [63:0] bank_40_read_p9_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_40_read_p9_lut0;
LUT6 #(.INIT(bank_40_read_p9_table0)) bank_40_read_p9_lut0_cell (.O(bank_40_read_p9_lut0), .I0(bank_40_read_p9_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_40_read_p9_table1 = 64'h0000000000000008;
(* keep = "true" *) wire bank_40_read_p9_lut1;
LUT6 #(.INIT(bank_40_read_p9_table1)) bank_40_read_p9_lut1_cell (.O(bank_40_read_p9_lut1), .I0(bank_40_read_p9_addr[0]), .I1(bank_40_read_p9_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_40_read_p10_addr = bank_40_p10_addr[4:0];
localparam [63:0] bank_40_read_p10_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_40_read_p10_lut0;
LUT6 #(.INIT(bank_40_read_p10_table0)) bank_40_read_p10_lut0_cell (.O(bank_40_read_p10_lut0), .I0(bank_40_read_p10_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_40_read_p11_addr = bank_40_p11_addr[4:0];
localparam [63:0] bank_40_read_p11_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_40_read_p11_lut0;
LUT6 #(.INIT(bank_40_read_p11_table0)) bank_40_read_p11_lut0_cell (.O(bank_40_read_p11_lut0), .I0(bank_40_read_p11_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_40_read_p11_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_40_read_p11_lut1;
LUT6 #(.INIT(bank_40_read_p11_table1)) bank_40_read_p11_lut1_cell (.O(bank_40_read_p11_lut1), .I0(bank_40_read_p11_addr[0]), .I1(bank_40_read_p11_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
siderix_kernel__siderix_regfile #(.WORD_W(8), .ADDR_W(5), .DEPTH(27), .PORTS(36), .READ_LATENCY(0), .WRITE_GRANULE_W(8), .READ_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(22), .READ_OFFSETS({32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd22, 32'd19, 32'd16, 32'd13, 32'd10, 32'd7, 32'd5, 32'd5, 32'd2, 32'd0, 32'd0, 32'd0, 32'd0}), .READ_ROWS({5'd25, 5'd16, 5'd7, 5'd24, 5'd15, 5'd6, 5'd23, 5'd14, 5'd5, 5'd22, 5'd13, 5'd4, 5'd21, 5'd12, 5'd3, 5'd11, 5'd2, 5'd18, 5'd9, 5'd0, 5'd1, 5'd10}), .WRITE_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .WRITE_CONNECTIONS(30), .WRITE_OFFSETS({32'd30, 32'd29, 32'd28, 32'd27, 32'd26, 32'd25, 32'd24, 32'd23, 32'd22, 32'd21, 32'd20, 32'd19, 32'd18, 32'd17, 32'd16, 32'd15, 32'd14, 32'd13, 32'd12, 32'd11, 32'd10, 32'd9, 32'd8, 32'd7, 32'd6, 32'd6, 32'd6, 32'd6, 32'd6, 32'd6, 32'd6, 32'd3, 32'd3, 32'd3, 32'd2, 32'd1, 32'd0}), .WRITE_ROWS({5'd25, 5'd24, 5'd23, 5'd22, 5'd21, 5'd20, 5'd19, 5'd18, 5'd16, 5'd15, 5'd14, 5'd13, 5'd12, 5'd11, 5'd10, 5'd9, 5'd7, 5'd6, 5'd5, 5'd4, 5'd3, 5'd2, 5'd1, 5'd0, 5'd18, 5'd9, 5'd0, 5'd18, 5'd9, 5'd0}), .INIT_ENABLE(0)) bank_40 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_40_p35_en, bank_40_p34_en, bank_40_p33_en, bank_40_p32_en, bank_40_p31_en, bank_40_p30_en, bank_40_p29_en, bank_40_p28_en, bank_40_p27_en, bank_40_p26_en, bank_40_p25_en, bank_40_p24_en, bank_40_p23_en, bank_40_p22_en, bank_40_p21_en, bank_40_p20_en, bank_40_p19_en, bank_40_p18_en, bank_40_p17_en, bank_40_p16_en, bank_40_p15_en, bank_40_p14_en, bank_40_p13_en, bank_40_p12_en, bank_40_p11_en, bank_40_p10_en, bank_40_p9_en, bank_40_p8_en, bank_40_p7_en, bank_40_p6_en, bank_40_p5_en, bank_40_p4_en, bank_40_p3_en, bank_40_p2_en, bank_40_p1_en, bank_40_p0_en}),
    .we({bank_40_p35_we, bank_40_p34_we, bank_40_p33_we, bank_40_p32_we, bank_40_p31_we, bank_40_p30_we, bank_40_p29_we, bank_40_p28_we, bank_40_p27_we, bank_40_p26_we, bank_40_p25_we, bank_40_p24_we, bank_40_p23_we, bank_40_p22_we, bank_40_p21_we, bank_40_p20_we, bank_40_p19_we, bank_40_p18_we, bank_40_p17_we, bank_40_p16_we, bank_40_p15_we, bank_40_p14_we, bank_40_p13_we, bank_40_p12_we, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, bank_40_p5_we, 1'd0, 1'd0, bank_40_p2_we, bank_40_p1_we, bank_40_p0_we}),
    .addr({bank_40_p35_addr[4:0], bank_40_p34_addr[4:0], bank_40_p33_addr[4:0], bank_40_p32_addr[4:0], bank_40_p31_addr[4:0], bank_40_p30_addr[4:0], bank_40_p29_addr[4:0], bank_40_p28_addr[4:0], bank_40_p27_addr[4:0], bank_40_p26_addr[4:0], bank_40_p25_addr[4:0], bank_40_p24_addr[4:0], bank_40_p23_addr[4:0], bank_40_p22_addr[4:0], bank_40_p21_addr[4:0], bank_40_p20_addr[4:0], bank_40_p19_addr[4:0], bank_40_p18_addr[4:0], bank_40_p17_addr[4:0], bank_40_p16_addr[4:0], bank_40_p15_addr[4:0], bank_40_p14_addr[4:0], bank_40_p13_addr[4:0], bank_40_p12_addr[4:0], bank_40_p11_addr[4:0], bank_40_p10_addr[4:0], bank_40_p9_addr[4:0], bank_40_p8_addr[4:0], bank_40_p7_addr[4:0], bank_40_p6_addr[4:0], bank_40_p5_addr[4:0], bank_40_p4_addr[4:0], bank_40_p3_addr[4:0], bank_40_p2_addr[4:0], bank_40_p1_addr[4:0], bank_40_p0_addr[4:0]}),
    .read_index({5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, {3'd0, bank_40_read_p11_lut1, bank_40_read_p11_lut0}, {3'd0, bank_40_read_p10_lut0, bank_40_read_p10_addr[0]}, {3'd0, bank_40_read_p9_lut1, bank_40_read_p9_lut0}, {3'd0, bank_40_read_p8_addr[1], bank_40_read_p8_addr[0]}, {3'd0, bank_40_read_p7_lut1, bank_40_read_p7_lut0}, {4'd0, bank_40_read_p6_addr[0]}, 5'd0, {3'd0, bank_40_read_p4_addr[1], bank_40_read_p4_addr[0]}, {4'd0, bank_40_read_p3_addr[0]}, 5'd0, 5'd0, 5'd0}),
    .be({1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_40_p35_wdata[7:0], bank_40_p34_wdata[7:0], bank_40_p33_wdata[7:0], bank_40_p32_wdata[7:0], bank_40_p31_wdata[7:0], bank_40_p30_wdata[7:0], bank_40_p29_wdata[7:0], bank_40_p28_wdata[7:0], bank_40_p27_wdata[7:0], bank_40_p26_wdata[7:0], bank_40_p25_wdata[7:0], bank_40_p24_wdata[7:0], bank_40_p23_wdata[7:0], bank_40_p22_wdata[7:0], bank_40_p21_wdata[7:0], bank_40_p20_wdata[7:0], bank_40_p19_wdata[7:0], bank_40_p18_wdata[7:0], bank_40_p17_wdata[7:0], bank_40_p16_wdata[7:0], bank_40_p15_wdata[7:0], bank_40_p14_wdata[7:0], bank_40_p13_wdata[7:0], bank_40_p12_wdata[7:0], bank_40_p11_wdata[7:0], bank_40_p10_wdata[7:0], bank_40_p9_wdata[7:0], bank_40_p8_wdata[7:0], bank_40_p7_wdata[7:0], bank_40_p6_wdata[7:0], bank_40_p5_wdata[7:0], bank_40_p4_wdata[7:0], bank_40_p3_wdata[7:0], bank_40_p2_wdata[7:0], bank_40_p1_wdata[7:0], bank_40_p0_wdata[7:0]}),
    .rdata({bank_40_p35_rdata, bank_40_p34_rdata, bank_40_p33_rdata, bank_40_p32_rdata, bank_40_p31_rdata, bank_40_p30_rdata, bank_40_p29_rdata, bank_40_p28_rdata, bank_40_p27_rdata, bank_40_p26_rdata, bank_40_p25_rdata, bank_40_p24_rdata, bank_40_p23_rdata, bank_40_p22_rdata, bank_40_p21_rdata, bank_40_p20_rdata, bank_40_p19_rdata, bank_40_p18_rdata, bank_40_p17_rdata, bank_40_p16_rdata, bank_40_p15_rdata, bank_40_p14_rdata, bank_40_p13_rdata, bank_40_p12_rdata, bank_40_p11_rdata, bank_40_p10_rdata, bank_40_p9_rdata, bank_40_p8_rdata, bank_40_p7_rdata, bank_40_p6_rdata, bank_40_p5_rdata, bank_40_p4_rdata, bank_40_p3_rdata, bank_40_p2_rdata, bank_40_p1_rdata, bank_40_p0_rdata})
);

// bank_41 (27 words × 8 bits)
wire bank_41_p0_en;
wire [4:0] bank_41_p0_addr;
wire signed [7:0] bank_41_p0_wdata = 8'd0;
wire signed [7:0] bank_41_p0_rdata;
wire bank_41_p1_en;
wire [4:0] bank_41_p1_addr;
wire signed [7:0] bank_41_p1_wdata = 8'd0;
wire signed [7:0] bank_41_p1_rdata;
wire bank_41_p2_en;
wire [4:0] bank_41_p2_addr;
wire signed [7:0] bank_41_p2_wdata = 8'd0;
wire signed [7:0] bank_41_p2_rdata;
wire bank_41_p3_en;
wire [4:0] bank_41_p3_addr;
wire signed [7:0] bank_41_p3_wdata = 8'd0;
wire signed [7:0] bank_41_p3_rdata;
wire bank_41_p4_en;
wire [4:0] bank_41_p4_addr;
wire signed [7:0] bank_41_p4_wdata = 8'd0;
wire signed [7:0] bank_41_p4_rdata;
wire bank_41_p5_en;
wire [4:0] bank_41_p5_addr;
wire signed [7:0] bank_41_p5_wdata = 8'd0;
wire signed [7:0] bank_41_p5_rdata;
wire bank_41_p6_en;
wire [4:0] bank_41_p6_addr;
wire signed [7:0] bank_41_p6_wdata = 8'd0;
wire signed [7:0] bank_41_p6_rdata;
wire bank_41_p7_en;
wire [4:0] bank_41_p7_addr;
wire signed [7:0] bank_41_p7_wdata = 8'd0;
wire signed [7:0] bank_41_p7_rdata;
wire bank_41_p8_en;
wire bank_41_p8_we;
wire [4:0] bank_41_p8_addr;
wire signed [7:0] bank_41_p8_wdata = store_b120_c0_s5_payload_use_e0;
wire signed [7:0] bank_41_p8_rdata;
wire bank_41_p9_en;
wire bank_41_p9_we;
wire [4:0] bank_41_p9_addr;
wire signed [7:0] bank_41_p9_wdata = store_b122_c0_s11_payload_use_e0;
wire signed [7:0] bank_41_p9_rdata;
wire bank_41_p10_en;
wire bank_41_p10_we;
wire [4:0] bank_41_p10_addr;
wire signed [7:0] bank_41_p10_wdata = store_b122_c0_s31_payload_use_e0;
wire signed [7:0] bank_41_p10_rdata;
wire bank_41_p11_en;
wire bank_41_p11_we;
wire [4:0] bank_41_p11_addr;
wire signed [7:0] bank_41_p11_wdata = store_b122_c0_s52_payload_use_e0;
wire signed [7:0] bank_41_p11_rdata;
wire bank_41_p12_en;
wire bank_41_p12_we;
wire [4:0] bank_41_p12_addr;
wire signed [7:0] bank_41_p12_wdata = store_b122_c0_s72_payload_use_e0;
wire signed [7:0] bank_41_p12_rdata;
wire bank_41_p13_en;
wire bank_41_p13_we;
wire [4:0] bank_41_p13_addr;
wire signed [7:0] bank_41_p13_wdata = store_b122_c0_s92_payload_use_e0;
wire signed [7:0] bank_41_p13_rdata;
wire bank_41_p14_en;
wire bank_41_p14_we;
wire [4:0] bank_41_p14_addr;
wire signed [7:0] bank_41_p14_wdata = store_b122_c0_s112_payload_use_e0;
wire signed [7:0] bank_41_p14_rdata;
wire bank_41_p15_en;
wire bank_41_p15_we;
wire [4:0] bank_41_p15_addr;
wire signed [7:0] bank_41_p15_wdata = store_b122_c0_s132_payload_use_e0;
wire signed [7:0] bank_41_p15_rdata;
wire bank_41_p16_en;
wire bank_41_p16_we;
wire [4:0] bank_41_p16_addr;
wire signed [7:0] bank_41_p16_wdata = store_b127_c0_s5_payload_use_e0;
wire signed [7:0] bank_41_p16_rdata;
wire bank_41_p17_en;
wire bank_41_p17_we;
wire [4:0] bank_41_p17_addr;
wire signed [7:0] bank_41_p17_wdata = store_b129_c0_s11_payload_use_e0;
wire signed [7:0] bank_41_p17_rdata;
wire bank_41_p18_en;
wire bank_41_p18_we;
wire [4:0] bank_41_p18_addr;
wire signed [7:0] bank_41_p18_wdata = store_b129_c0_s31_payload_use_e0;
wire signed [7:0] bank_41_p18_rdata;
wire bank_41_p19_en;
wire bank_41_p19_we;
wire [4:0] bank_41_p19_addr;
wire signed [7:0] bank_41_p19_wdata = store_b129_c0_s52_payload_use_e0;
wire signed [7:0] bank_41_p19_rdata;
wire bank_41_p20_en;
wire bank_41_p20_we;
wire [4:0] bank_41_p20_addr;
wire signed [7:0] bank_41_p20_wdata = store_b129_c0_s72_payload_use_e0;
wire signed [7:0] bank_41_p20_rdata;
wire bank_41_p21_en;
wire bank_41_p21_we;
wire [4:0] bank_41_p21_addr;
wire signed [7:0] bank_41_p21_wdata = store_b129_c0_s92_payload_use_e0;
wire signed [7:0] bank_41_p21_rdata;
wire bank_41_p22_en;
wire bank_41_p22_we;
wire [4:0] bank_41_p22_addr;
wire signed [7:0] bank_41_p22_wdata = store_b129_c0_s112_payload_use_e0;
wire signed [7:0] bank_41_p22_rdata;
wire bank_41_p23_en;
wire bank_41_p23_we;
wire [4:0] bank_41_p23_addr;
wire signed [7:0] bank_41_p23_wdata = store_b129_c0_s132_payload_use_e0;
wire signed [7:0] bank_41_p23_rdata;
wire bank_41_p24_en;
wire bank_41_p24_we;
wire [4:0] bank_41_p24_addr;
wire signed [7:0] bank_41_p24_wdata = store_b134_c0_s5_payload_use_e0;
wire signed [7:0] bank_41_p24_rdata;
wire bank_41_p25_en;
wire bank_41_p25_we;
wire [4:0] bank_41_p25_addr;
wire signed [7:0] bank_41_p25_wdata = store_b136_c0_s11_payload_use_e0;
wire signed [7:0] bank_41_p25_rdata;
wire bank_41_p26_en;
wire bank_41_p26_we;
wire [4:0] bank_41_p26_addr;
wire signed [7:0] bank_41_p26_wdata = store_b136_c0_s31_payload_use_e0;
wire signed [7:0] bank_41_p26_rdata;
wire bank_41_p27_en;
wire bank_41_p27_we;
wire [4:0] bank_41_p27_addr;
wire signed [7:0] bank_41_p27_wdata = store_b136_c0_s52_payload_use_e0;
wire signed [7:0] bank_41_p27_rdata;
wire bank_41_p28_en;
wire bank_41_p28_we;
wire [4:0] bank_41_p28_addr;
wire signed [7:0] bank_41_p28_wdata = store_b136_c0_s72_payload_use_e0;
wire signed [7:0] bank_41_p28_rdata;
wire bank_41_p29_en;
wire bank_41_p29_we;
wire [4:0] bank_41_p29_addr;
wire signed [7:0] bank_41_p29_wdata = store_b136_c0_s92_payload_use_e0;
wire signed [7:0] bank_41_p29_rdata;
wire bank_41_p30_en;
wire bank_41_p30_we;
wire [4:0] bank_41_p30_addr;
wire signed [7:0] bank_41_p30_wdata = store_b136_c0_s112_payload_use_e0;
wire signed [7:0] bank_41_p30_rdata;
wire bank_41_p31_en;
wire bank_41_p31_we;
wire [4:0] bank_41_p31_addr;
wire signed [7:0] bank_41_p31_wdata = store_b136_c0_s132_payload_use_e0;
wire signed [7:0] bank_41_p31_rdata;
wire [4:0] bank_41_read_p0_addr = bank_41_p0_addr[4:0];
wire [4:0] bank_41_read_p1_addr = bank_41_p1_addr[4:0];
wire [4:0] bank_41_read_p2_addr = bank_41_p2_addr[4:0];
localparam [63:0] bank_41_read_p2_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_41_read_p2_lut0;
LUT6 #(.INIT(bank_41_read_p2_table0)) bank_41_read_p2_lut0_cell (.O(bank_41_read_p2_lut0), .I0(bank_41_read_p2_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_41_read_p3_addr = bank_41_p3_addr[4:0];
localparam [63:0] bank_41_read_p3_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_41_read_p3_lut0;
LUT6 #(.INIT(bank_41_read_p3_table0)) bank_41_read_p3_lut0_cell (.O(bank_41_read_p3_lut0), .I0(bank_41_read_p3_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_41_read_p3_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_41_read_p3_lut1;
LUT6 #(.INIT(bank_41_read_p3_table1)) bank_41_read_p3_lut1_cell (.O(bank_41_read_p3_lut1), .I0(bank_41_read_p3_addr[0]), .I1(bank_41_read_p3_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_41_read_p4_addr = bank_41_p4_addr[4:0];
localparam [63:0] bank_41_read_p4_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_41_read_p4_lut0;
LUT6 #(.INIT(bank_41_read_p4_table0)) bank_41_read_p4_lut0_cell (.O(bank_41_read_p4_lut0), .I0(bank_41_read_p4_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_41_read_p4_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_41_read_p4_lut1;
LUT6 #(.INIT(bank_41_read_p4_table1)) bank_41_read_p4_lut1_cell (.O(bank_41_read_p4_lut1), .I0(bank_41_read_p4_addr[0]), .I1(bank_41_read_p4_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_41_read_p5_addr = bank_41_p5_addr[4:0];
wire [4:0] bank_41_read_p6_addr = bank_41_p6_addr[4:0];
localparam [63:0] bank_41_read_p6_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_41_read_p6_lut0;
LUT6 #(.INIT(bank_41_read_p6_table0)) bank_41_read_p6_lut0_cell (.O(bank_41_read_p6_lut0), .I0(bank_41_read_p6_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_41_read_p6_table1 = 64'h0000000000000008;
(* keep = "true" *) wire bank_41_read_p6_lut1;
LUT6 #(.INIT(bank_41_read_p6_table1)) bank_41_read_p6_lut1_cell (.O(bank_41_read_p6_lut1), .I0(bank_41_read_p6_addr[0]), .I1(bank_41_read_p6_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_41_read_p7_addr = bank_41_p7_addr[4:0];
localparam [63:0] bank_41_read_p7_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_41_read_p7_lut0;
LUT6 #(.INIT(bank_41_read_p7_table0)) bank_41_read_p7_lut0_cell (.O(bank_41_read_p7_lut0), .I0(bank_41_read_p7_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
siderix_kernel__siderix_regfile #(.WORD_W(8), .ADDR_W(5), .DEPTH(27), .PORTS(32), .READ_LATENCY(0), .WRITE_GRANULE_W(8), .READ_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(23), .READ_OFFSETS({32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd20, 32'd17, 32'd14, 32'd11, 32'd8, 32'd5, 32'd3, 32'd0}), .READ_ROWS({5'd24, 5'd15, 5'd6, 5'd23, 5'd14, 5'd5, 5'd22, 5'd13, 5'd4, 5'd21, 5'd12, 5'd3, 5'd25, 5'd16, 5'd7, 5'd20, 5'd11, 5'd2, 5'd1, 5'd10, 5'd18, 5'd9, 5'd0}), .WRITE_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .WRITE_CONNECTIONS(24), .WRITE_OFFSETS({32'd24, 32'd23, 32'd22, 32'd21, 32'd20, 32'd19, 32'd18, 32'd17, 32'd16, 32'd15, 32'd14, 32'd13, 32'd12, 32'd11, 32'd10, 32'd9, 32'd8, 32'd7, 32'd6, 32'd5, 32'd4, 32'd3, 32'd2, 32'd1, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0}), .WRITE_ROWS({5'd25, 5'd24, 5'd23, 5'd22, 5'd21, 5'd20, 5'd19, 5'd18, 5'd16, 5'd15, 5'd14, 5'd13, 5'd12, 5'd11, 5'd10, 5'd9, 5'd7, 5'd6, 5'd5, 5'd4, 5'd3, 5'd2, 5'd1, 5'd0}), .INIT_ENABLE(0)) bank_41 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_41_p31_en, bank_41_p30_en, bank_41_p29_en, bank_41_p28_en, bank_41_p27_en, bank_41_p26_en, bank_41_p25_en, bank_41_p24_en, bank_41_p23_en, bank_41_p22_en, bank_41_p21_en, bank_41_p20_en, bank_41_p19_en, bank_41_p18_en, bank_41_p17_en, bank_41_p16_en, bank_41_p15_en, bank_41_p14_en, bank_41_p13_en, bank_41_p12_en, bank_41_p11_en, bank_41_p10_en, bank_41_p9_en, bank_41_p8_en, bank_41_p7_en, bank_41_p6_en, bank_41_p5_en, bank_41_p4_en, bank_41_p3_en, bank_41_p2_en, bank_41_p1_en, bank_41_p0_en}),
    .we({bank_41_p31_we, bank_41_p30_we, bank_41_p29_we, bank_41_p28_we, bank_41_p27_we, bank_41_p26_we, bank_41_p25_we, bank_41_p24_we, bank_41_p23_we, bank_41_p22_we, bank_41_p21_we, bank_41_p20_we, bank_41_p19_we, bank_41_p18_we, bank_41_p17_we, bank_41_p16_we, bank_41_p15_we, bank_41_p14_we, bank_41_p13_we, bank_41_p12_we, bank_41_p11_we, bank_41_p10_we, bank_41_p9_we, bank_41_p8_we, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}),
    .addr({bank_41_p31_addr[4:0], bank_41_p30_addr[4:0], bank_41_p29_addr[4:0], bank_41_p28_addr[4:0], bank_41_p27_addr[4:0], bank_41_p26_addr[4:0], bank_41_p25_addr[4:0], bank_41_p24_addr[4:0], bank_41_p23_addr[4:0], bank_41_p22_addr[4:0], bank_41_p21_addr[4:0], bank_41_p20_addr[4:0], bank_41_p19_addr[4:0], bank_41_p18_addr[4:0], bank_41_p17_addr[4:0], bank_41_p16_addr[4:0], bank_41_p15_addr[4:0], bank_41_p14_addr[4:0], bank_41_p13_addr[4:0], bank_41_p12_addr[4:0], bank_41_p11_addr[4:0], bank_41_p10_addr[4:0], bank_41_p9_addr[4:0], bank_41_p8_addr[4:0], bank_41_p7_addr[4:0], bank_41_p6_addr[4:0], bank_41_p5_addr[4:0], bank_41_p4_addr[4:0], bank_41_p3_addr[4:0], bank_41_p2_addr[4:0], bank_41_p1_addr[4:0], bank_41_p0_addr[4:0]}),
    .read_index({5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, {3'd0, bank_41_read_p7_lut0, bank_41_read_p7_addr[0]}, {3'd0, bank_41_read_p6_lut1, bank_41_read_p6_lut0}, {3'd0, bank_41_read_p5_addr[1], bank_41_read_p5_addr[0]}, {3'd0, bank_41_read_p4_lut1, bank_41_read_p4_lut0}, {3'd0, bank_41_read_p3_lut1, bank_41_read_p3_lut0}, {3'd0, bank_41_read_p2_lut0, bank_41_read_p2_addr[0]}, {4'd0, bank_41_read_p1_addr[0]}, {3'd0, bank_41_read_p0_addr[1], bank_41_read_p0_addr[0]}}),
    .be({1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_41_p31_wdata[7:0], bank_41_p30_wdata[7:0], bank_41_p29_wdata[7:0], bank_41_p28_wdata[7:0], bank_41_p27_wdata[7:0], bank_41_p26_wdata[7:0], bank_41_p25_wdata[7:0], bank_41_p24_wdata[7:0], bank_41_p23_wdata[7:0], bank_41_p22_wdata[7:0], bank_41_p21_wdata[7:0], bank_41_p20_wdata[7:0], bank_41_p19_wdata[7:0], bank_41_p18_wdata[7:0], bank_41_p17_wdata[7:0], bank_41_p16_wdata[7:0], bank_41_p15_wdata[7:0], bank_41_p14_wdata[7:0], bank_41_p13_wdata[7:0], bank_41_p12_wdata[7:0], bank_41_p11_wdata[7:0], bank_41_p10_wdata[7:0], bank_41_p9_wdata[7:0], bank_41_p8_wdata[7:0], bank_41_p7_wdata[7:0], bank_41_p6_wdata[7:0], bank_41_p5_wdata[7:0], bank_41_p4_wdata[7:0], bank_41_p3_wdata[7:0], bank_41_p2_wdata[7:0], bank_41_p1_wdata[7:0], bank_41_p0_wdata[7:0]}),
    .rdata({bank_41_p31_rdata, bank_41_p30_rdata, bank_41_p29_rdata, bank_41_p28_rdata, bank_41_p27_rdata, bank_41_p26_rdata, bank_41_p25_rdata, bank_41_p24_rdata, bank_41_p23_rdata, bank_41_p22_rdata, bank_41_p21_rdata, bank_41_p20_rdata, bank_41_p19_rdata, bank_41_p18_rdata, bank_41_p17_rdata, bank_41_p16_rdata, bank_41_p15_rdata, bank_41_p14_rdata, bank_41_p13_rdata, bank_41_p12_rdata, bank_41_p11_rdata, bank_41_p10_rdata, bank_41_p9_rdata, bank_41_p8_rdata, bank_41_p7_rdata, bank_41_p6_rdata, bank_41_p5_rdata, bank_41_p4_rdata, bank_41_p3_rdata, bank_41_p2_rdata, bank_41_p1_rdata, bank_41_p0_rdata})
);

// bank_42 (27 words × 8 bits)
wire bank_42_p0_en;
wire [4:0] bank_42_p0_addr;
wire signed [7:0] bank_42_p0_wdata = 8'd0;
wire signed [7:0] bank_42_p0_rdata;
wire bank_42_p1_en;
wire [4:0] bank_42_p1_addr;
wire signed [7:0] bank_42_p1_wdata = 8'd0;
wire signed [7:0] bank_42_p1_rdata;
wire bank_42_p2_en;
wire [4:0] bank_42_p2_addr;
wire signed [7:0] bank_42_p2_wdata = 8'd0;
wire signed [7:0] bank_42_p2_rdata;
wire bank_42_p3_en;
wire [4:0] bank_42_p3_addr;
wire signed [7:0] bank_42_p3_wdata = 8'd0;
wire signed [7:0] bank_42_p3_rdata;
wire bank_42_p4_en;
wire [4:0] bank_42_p4_addr;
wire signed [7:0] bank_42_p4_wdata = 8'd0;
wire signed [7:0] bank_42_p4_rdata;
wire bank_42_p5_en;
wire [4:0] bank_42_p5_addr;
wire signed [7:0] bank_42_p5_wdata = 8'd0;
wire signed [7:0] bank_42_p5_rdata;
wire bank_42_p6_en;
wire [4:0] bank_42_p6_addr;
wire signed [7:0] bank_42_p6_wdata = 8'd0;
wire signed [7:0] bank_42_p6_rdata;
wire bank_42_p7_en;
wire [4:0] bank_42_p7_addr;
wire signed [7:0] bank_42_p7_wdata = 8'd0;
wire signed [7:0] bank_42_p7_rdata;
wire bank_42_p8_en;
wire bank_42_p8_we;
wire [4:0] bank_42_p8_addr;
wire signed [7:0] bank_42_p8_wdata = store_b120_c0_s8_payload_use_e0;
wire signed [7:0] bank_42_p8_rdata;
wire bank_42_p9_en;
wire bank_42_p9_we;
wire [4:0] bank_42_p9_addr;
wire signed [7:0] bank_42_p9_wdata = store_b122_c0_s14_payload_use_e0;
wire signed [7:0] bank_42_p9_rdata;
wire bank_42_p10_en;
wire bank_42_p10_we;
wire [4:0] bank_42_p10_addr;
wire signed [7:0] bank_42_p10_wdata = store_b122_c0_s34_payload_use_e0;
wire signed [7:0] bank_42_p10_rdata;
wire bank_42_p11_en;
wire bank_42_p11_we;
wire [4:0] bank_42_p11_addr;
wire signed [7:0] bank_42_p11_wdata = store_b122_c0_s55_payload_use_e0;
wire signed [7:0] bank_42_p11_rdata;
wire bank_42_p12_en;
wire bank_42_p12_we;
wire [4:0] bank_42_p12_addr;
wire signed [7:0] bank_42_p12_wdata = store_b122_c0_s75_payload_use_e0;
wire signed [7:0] bank_42_p12_rdata;
wire bank_42_p13_en;
wire bank_42_p13_we;
wire [4:0] bank_42_p13_addr;
wire signed [7:0] bank_42_p13_wdata = store_b122_c0_s95_payload_use_e0;
wire signed [7:0] bank_42_p13_rdata;
wire bank_42_p14_en;
wire bank_42_p14_we;
wire [4:0] bank_42_p14_addr;
wire signed [7:0] bank_42_p14_wdata = store_b122_c0_s115_payload_use_e0;
wire signed [7:0] bank_42_p14_rdata;
wire bank_42_p15_en;
wire bank_42_p15_we;
wire [4:0] bank_42_p15_addr;
wire signed [7:0] bank_42_p15_wdata = store_b122_c0_s135_payload_use_e0;
wire signed [7:0] bank_42_p15_rdata;
wire bank_42_p16_en;
wire bank_42_p16_we;
wire [4:0] bank_42_p16_addr;
wire signed [7:0] bank_42_p16_wdata = store_b127_c0_s8_payload_use_e0;
wire signed [7:0] bank_42_p16_rdata;
wire bank_42_p17_en;
wire bank_42_p17_we;
wire [4:0] bank_42_p17_addr;
wire signed [7:0] bank_42_p17_wdata = store_b129_c0_s14_payload_use_e0;
wire signed [7:0] bank_42_p17_rdata;
wire bank_42_p18_en;
wire bank_42_p18_we;
wire [4:0] bank_42_p18_addr;
wire signed [7:0] bank_42_p18_wdata = store_b129_c0_s34_payload_use_e0;
wire signed [7:0] bank_42_p18_rdata;
wire bank_42_p19_en;
wire bank_42_p19_we;
wire [4:0] bank_42_p19_addr;
wire signed [7:0] bank_42_p19_wdata = store_b129_c0_s55_payload_use_e0;
wire signed [7:0] bank_42_p19_rdata;
wire bank_42_p20_en;
wire bank_42_p20_we;
wire [4:0] bank_42_p20_addr;
wire signed [7:0] bank_42_p20_wdata = store_b129_c0_s75_payload_use_e0;
wire signed [7:0] bank_42_p20_rdata;
wire bank_42_p21_en;
wire bank_42_p21_we;
wire [4:0] bank_42_p21_addr;
wire signed [7:0] bank_42_p21_wdata = store_b129_c0_s95_payload_use_e0;
wire signed [7:0] bank_42_p21_rdata;
wire bank_42_p22_en;
wire bank_42_p22_we;
wire [4:0] bank_42_p22_addr;
wire signed [7:0] bank_42_p22_wdata = store_b129_c0_s115_payload_use_e0;
wire signed [7:0] bank_42_p22_rdata;
wire bank_42_p23_en;
wire bank_42_p23_we;
wire [4:0] bank_42_p23_addr;
wire signed [7:0] bank_42_p23_wdata = store_b129_c0_s135_payload_use_e0;
wire signed [7:0] bank_42_p23_rdata;
wire bank_42_p24_en;
wire bank_42_p24_we;
wire [4:0] bank_42_p24_addr;
wire signed [7:0] bank_42_p24_wdata = store_b134_c0_s8_payload_use_e0;
wire signed [7:0] bank_42_p24_rdata;
wire bank_42_p25_en;
wire bank_42_p25_we;
wire [4:0] bank_42_p25_addr;
wire signed [7:0] bank_42_p25_wdata = store_b136_c0_s14_payload_use_e0;
wire signed [7:0] bank_42_p25_rdata;
wire bank_42_p26_en;
wire bank_42_p26_we;
wire [4:0] bank_42_p26_addr;
wire signed [7:0] bank_42_p26_wdata = store_b136_c0_s34_payload_use_e0;
wire signed [7:0] bank_42_p26_rdata;
wire bank_42_p27_en;
wire bank_42_p27_we;
wire [4:0] bank_42_p27_addr;
wire signed [7:0] bank_42_p27_wdata = store_b136_c0_s55_payload_use_e0;
wire signed [7:0] bank_42_p27_rdata;
wire bank_42_p28_en;
wire bank_42_p28_we;
wire [4:0] bank_42_p28_addr;
wire signed [7:0] bank_42_p28_wdata = store_b136_c0_s75_payload_use_e0;
wire signed [7:0] bank_42_p28_rdata;
wire bank_42_p29_en;
wire bank_42_p29_we;
wire [4:0] bank_42_p29_addr;
wire signed [7:0] bank_42_p29_wdata = store_b136_c0_s95_payload_use_e0;
wire signed [7:0] bank_42_p29_rdata;
wire bank_42_p30_en;
wire bank_42_p30_we;
wire [4:0] bank_42_p30_addr;
wire signed [7:0] bank_42_p30_wdata = store_b136_c0_s115_payload_use_e0;
wire signed [7:0] bank_42_p30_rdata;
wire bank_42_p31_en;
wire bank_42_p31_we;
wire [4:0] bank_42_p31_addr;
wire signed [7:0] bank_42_p31_wdata = store_b136_c0_s135_payload_use_e0;
wire signed [7:0] bank_42_p31_rdata;
wire [4:0] bank_42_read_p0_addr = bank_42_p0_addr[4:0];
wire [4:0] bank_42_read_p1_addr = bank_42_p1_addr[4:0];
wire [4:0] bank_42_read_p2_addr = bank_42_p2_addr[4:0];
localparam [63:0] bank_42_read_p2_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_42_read_p2_lut0;
LUT6 #(.INIT(bank_42_read_p2_table0)) bank_42_read_p2_lut0_cell (.O(bank_42_read_p2_lut0), .I0(bank_42_read_p2_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_42_read_p3_addr = bank_42_p3_addr[4:0];
localparam [63:0] bank_42_read_p3_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_42_read_p3_lut0;
LUT6 #(.INIT(bank_42_read_p3_table0)) bank_42_read_p3_lut0_cell (.O(bank_42_read_p3_lut0), .I0(bank_42_read_p3_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_42_read_p3_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_42_read_p3_lut1;
LUT6 #(.INIT(bank_42_read_p3_table1)) bank_42_read_p3_lut1_cell (.O(bank_42_read_p3_lut1), .I0(bank_42_read_p3_addr[0]), .I1(bank_42_read_p3_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_42_read_p4_addr = bank_42_p4_addr[4:0];
localparam [63:0] bank_42_read_p4_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_42_read_p4_lut0;
LUT6 #(.INIT(bank_42_read_p4_table0)) bank_42_read_p4_lut0_cell (.O(bank_42_read_p4_lut0), .I0(bank_42_read_p4_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_42_read_p4_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_42_read_p4_lut1;
LUT6 #(.INIT(bank_42_read_p4_table1)) bank_42_read_p4_lut1_cell (.O(bank_42_read_p4_lut1), .I0(bank_42_read_p4_addr[0]), .I1(bank_42_read_p4_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_42_read_p5_addr = bank_42_p5_addr[4:0];
wire [4:0] bank_42_read_p6_addr = bank_42_p6_addr[4:0];
localparam [63:0] bank_42_read_p6_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_42_read_p6_lut0;
LUT6 #(.INIT(bank_42_read_p6_table0)) bank_42_read_p6_lut0_cell (.O(bank_42_read_p6_lut0), .I0(bank_42_read_p6_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_42_read_p6_table1 = 64'h0000000000000008;
(* keep = "true" *) wire bank_42_read_p6_lut1;
LUT6 #(.INIT(bank_42_read_p6_table1)) bank_42_read_p6_lut1_cell (.O(bank_42_read_p6_lut1), .I0(bank_42_read_p6_addr[0]), .I1(bank_42_read_p6_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_42_read_p7_addr = bank_42_p7_addr[4:0];
localparam [63:0] bank_42_read_p7_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_42_read_p7_lut0;
LUT6 #(.INIT(bank_42_read_p7_table0)) bank_42_read_p7_lut0_cell (.O(bank_42_read_p7_lut0), .I0(bank_42_read_p7_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
siderix_kernel__siderix_regfile #(.WORD_W(8), .ADDR_W(5), .DEPTH(27), .PORTS(32), .READ_LATENCY(0), .WRITE_GRANULE_W(8), .READ_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(23), .READ_OFFSETS({32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd20, 32'd17, 32'd14, 32'd11, 32'd8, 32'd5, 32'd3, 32'd0}), .READ_ROWS({5'd24, 5'd15, 5'd6, 5'd23, 5'd14, 5'd5, 5'd22, 5'd13, 5'd4, 5'd21, 5'd12, 5'd3, 5'd25, 5'd16, 5'd7, 5'd20, 5'd11, 5'd2, 5'd1, 5'd10, 5'd18, 5'd9, 5'd0}), .WRITE_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .WRITE_CONNECTIONS(24), .WRITE_OFFSETS({32'd24, 32'd23, 32'd22, 32'd21, 32'd20, 32'd19, 32'd18, 32'd17, 32'd16, 32'd15, 32'd14, 32'd13, 32'd12, 32'd11, 32'd10, 32'd9, 32'd8, 32'd7, 32'd6, 32'd5, 32'd4, 32'd3, 32'd2, 32'd1, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0}), .WRITE_ROWS({5'd25, 5'd24, 5'd23, 5'd22, 5'd21, 5'd20, 5'd19, 5'd18, 5'd16, 5'd15, 5'd14, 5'd13, 5'd12, 5'd11, 5'd10, 5'd9, 5'd7, 5'd6, 5'd5, 5'd4, 5'd3, 5'd2, 5'd1, 5'd0}), .INIT_ENABLE(0)) bank_42 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_42_p31_en, bank_42_p30_en, bank_42_p29_en, bank_42_p28_en, bank_42_p27_en, bank_42_p26_en, bank_42_p25_en, bank_42_p24_en, bank_42_p23_en, bank_42_p22_en, bank_42_p21_en, bank_42_p20_en, bank_42_p19_en, bank_42_p18_en, bank_42_p17_en, bank_42_p16_en, bank_42_p15_en, bank_42_p14_en, bank_42_p13_en, bank_42_p12_en, bank_42_p11_en, bank_42_p10_en, bank_42_p9_en, bank_42_p8_en, bank_42_p7_en, bank_42_p6_en, bank_42_p5_en, bank_42_p4_en, bank_42_p3_en, bank_42_p2_en, bank_42_p1_en, bank_42_p0_en}),
    .we({bank_42_p31_we, bank_42_p30_we, bank_42_p29_we, bank_42_p28_we, bank_42_p27_we, bank_42_p26_we, bank_42_p25_we, bank_42_p24_we, bank_42_p23_we, bank_42_p22_we, bank_42_p21_we, bank_42_p20_we, bank_42_p19_we, bank_42_p18_we, bank_42_p17_we, bank_42_p16_we, bank_42_p15_we, bank_42_p14_we, bank_42_p13_we, bank_42_p12_we, bank_42_p11_we, bank_42_p10_we, bank_42_p9_we, bank_42_p8_we, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}),
    .addr({bank_42_p31_addr[4:0], bank_42_p30_addr[4:0], bank_42_p29_addr[4:0], bank_42_p28_addr[4:0], bank_42_p27_addr[4:0], bank_42_p26_addr[4:0], bank_42_p25_addr[4:0], bank_42_p24_addr[4:0], bank_42_p23_addr[4:0], bank_42_p22_addr[4:0], bank_42_p21_addr[4:0], bank_42_p20_addr[4:0], bank_42_p19_addr[4:0], bank_42_p18_addr[4:0], bank_42_p17_addr[4:0], bank_42_p16_addr[4:0], bank_42_p15_addr[4:0], bank_42_p14_addr[4:0], bank_42_p13_addr[4:0], bank_42_p12_addr[4:0], bank_42_p11_addr[4:0], bank_42_p10_addr[4:0], bank_42_p9_addr[4:0], bank_42_p8_addr[4:0], bank_42_p7_addr[4:0], bank_42_p6_addr[4:0], bank_42_p5_addr[4:0], bank_42_p4_addr[4:0], bank_42_p3_addr[4:0], bank_42_p2_addr[4:0], bank_42_p1_addr[4:0], bank_42_p0_addr[4:0]}),
    .read_index({5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, {3'd0, bank_42_read_p7_lut0, bank_42_read_p7_addr[0]}, {3'd0, bank_42_read_p6_lut1, bank_42_read_p6_lut0}, {3'd0, bank_42_read_p5_addr[1], bank_42_read_p5_addr[0]}, {3'd0, bank_42_read_p4_lut1, bank_42_read_p4_lut0}, {3'd0, bank_42_read_p3_lut1, bank_42_read_p3_lut0}, {3'd0, bank_42_read_p2_lut0, bank_42_read_p2_addr[0]}, {4'd0, bank_42_read_p1_addr[0]}, {3'd0, bank_42_read_p0_addr[1], bank_42_read_p0_addr[0]}}),
    .be({1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_42_p31_wdata[7:0], bank_42_p30_wdata[7:0], bank_42_p29_wdata[7:0], bank_42_p28_wdata[7:0], bank_42_p27_wdata[7:0], bank_42_p26_wdata[7:0], bank_42_p25_wdata[7:0], bank_42_p24_wdata[7:0], bank_42_p23_wdata[7:0], bank_42_p22_wdata[7:0], bank_42_p21_wdata[7:0], bank_42_p20_wdata[7:0], bank_42_p19_wdata[7:0], bank_42_p18_wdata[7:0], bank_42_p17_wdata[7:0], bank_42_p16_wdata[7:0], bank_42_p15_wdata[7:0], bank_42_p14_wdata[7:0], bank_42_p13_wdata[7:0], bank_42_p12_wdata[7:0], bank_42_p11_wdata[7:0], bank_42_p10_wdata[7:0], bank_42_p9_wdata[7:0], bank_42_p8_wdata[7:0], bank_42_p7_wdata[7:0], bank_42_p6_wdata[7:0], bank_42_p5_wdata[7:0], bank_42_p4_wdata[7:0], bank_42_p3_wdata[7:0], bank_42_p2_wdata[7:0], bank_42_p1_wdata[7:0], bank_42_p0_wdata[7:0]}),
    .rdata({bank_42_p31_rdata, bank_42_p30_rdata, bank_42_p29_rdata, bank_42_p28_rdata, bank_42_p27_rdata, bank_42_p26_rdata, bank_42_p25_rdata, bank_42_p24_rdata, bank_42_p23_rdata, bank_42_p22_rdata, bank_42_p21_rdata, bank_42_p20_rdata, bank_42_p19_rdata, bank_42_p18_rdata, bank_42_p17_rdata, bank_42_p16_rdata, bank_42_p15_rdata, bank_42_p14_rdata, bank_42_p13_rdata, bank_42_p12_rdata, bank_42_p11_rdata, bank_42_p10_rdata, bank_42_p9_rdata, bank_42_p8_rdata, bank_42_p7_rdata, bank_42_p6_rdata, bank_42_p5_rdata, bank_42_p4_rdata, bank_42_p3_rdata, bank_42_p2_rdata, bank_42_p1_rdata, bank_42_p0_rdata})
);

// bank_43 (27 words × 8 bits)
wire bank_43_p0_en;
wire [4:0] bank_43_p0_addr;
wire signed [7:0] bank_43_p0_wdata = 8'd0;
wire signed [7:0] bank_43_p0_rdata;
wire bank_43_p1_en;
wire [4:0] bank_43_p1_addr;
wire signed [7:0] bank_43_p1_wdata = 8'd0;
wire signed [7:0] bank_43_p1_rdata;
wire bank_43_p2_en;
wire [4:0] bank_43_p2_addr;
wire signed [7:0] bank_43_p2_wdata = 8'd0;
wire signed [7:0] bank_43_p2_rdata;
wire bank_43_p3_en;
wire [4:0] bank_43_p3_addr;
wire signed [7:0] bank_43_p3_wdata = 8'd0;
wire signed [7:0] bank_43_p3_rdata;
wire bank_43_p4_en;
wire [4:0] bank_43_p4_addr;
wire signed [7:0] bank_43_p4_wdata = 8'd0;
wire signed [7:0] bank_43_p4_rdata;
wire bank_43_p5_en;
wire [4:0] bank_43_p5_addr;
wire signed [7:0] bank_43_p5_wdata = 8'd0;
wire signed [7:0] bank_43_p5_rdata;
wire bank_43_p6_en;
wire [4:0] bank_43_p6_addr;
wire signed [7:0] bank_43_p6_wdata = 8'd0;
wire signed [7:0] bank_43_p6_rdata;
wire bank_43_p7_en;
wire [4:0] bank_43_p7_addr;
wire signed [7:0] bank_43_p7_wdata = 8'd0;
wire signed [7:0] bank_43_p7_rdata;
wire bank_43_p8_en;
wire bank_43_p8_we;
wire [4:0] bank_43_p8_addr;
wire signed [7:0] bank_43_p8_wdata = store_b120_c0_s11_payload_use_e0;
wire signed [7:0] bank_43_p8_rdata;
wire bank_43_p9_en;
wire bank_43_p9_we;
wire [4:0] bank_43_p9_addr;
wire signed [7:0] bank_43_p9_wdata = store_b122_c0_s17_payload_use_e0;
wire signed [7:0] bank_43_p9_rdata;
wire bank_43_p10_en;
wire bank_43_p10_we;
wire [4:0] bank_43_p10_addr;
wire signed [7:0] bank_43_p10_wdata = store_b122_c0_s37_payload_use_e0;
wire signed [7:0] bank_43_p10_rdata;
wire bank_43_p11_en;
wire bank_43_p11_we;
wire [4:0] bank_43_p11_addr;
wire signed [7:0] bank_43_p11_wdata = store_b122_c0_s58_payload_use_e0;
wire signed [7:0] bank_43_p11_rdata;
wire bank_43_p12_en;
wire bank_43_p12_we;
wire [4:0] bank_43_p12_addr;
wire signed [7:0] bank_43_p12_wdata = store_b122_c0_s78_payload_use_e0;
wire signed [7:0] bank_43_p12_rdata;
wire bank_43_p13_en;
wire bank_43_p13_we;
wire [4:0] bank_43_p13_addr;
wire signed [7:0] bank_43_p13_wdata = store_b122_c0_s98_payload_use_e0;
wire signed [7:0] bank_43_p13_rdata;
wire bank_43_p14_en;
wire bank_43_p14_we;
wire [4:0] bank_43_p14_addr;
wire signed [7:0] bank_43_p14_wdata = store_b122_c0_s118_payload_use_e0;
wire signed [7:0] bank_43_p14_rdata;
wire bank_43_p15_en;
wire bank_43_p15_we;
wire [4:0] bank_43_p15_addr;
wire signed [7:0] bank_43_p15_wdata = store_b122_c0_s138_payload_use_e0;
wire signed [7:0] bank_43_p15_rdata;
wire bank_43_p16_en;
wire bank_43_p16_we;
wire [4:0] bank_43_p16_addr;
wire signed [7:0] bank_43_p16_wdata = store_b127_c0_s11_payload_use_e0;
wire signed [7:0] bank_43_p16_rdata;
wire bank_43_p17_en;
wire bank_43_p17_we;
wire [4:0] bank_43_p17_addr;
wire signed [7:0] bank_43_p17_wdata = store_b129_c0_s17_payload_use_e0;
wire signed [7:0] bank_43_p17_rdata;
wire bank_43_p18_en;
wire bank_43_p18_we;
wire [4:0] bank_43_p18_addr;
wire signed [7:0] bank_43_p18_wdata = store_b129_c0_s37_payload_use_e0;
wire signed [7:0] bank_43_p18_rdata;
wire bank_43_p19_en;
wire bank_43_p19_we;
wire [4:0] bank_43_p19_addr;
wire signed [7:0] bank_43_p19_wdata = store_b129_c0_s58_payload_use_e0;
wire signed [7:0] bank_43_p19_rdata;
wire bank_43_p20_en;
wire bank_43_p20_we;
wire [4:0] bank_43_p20_addr;
wire signed [7:0] bank_43_p20_wdata = store_b129_c0_s78_payload_use_e0;
wire signed [7:0] bank_43_p20_rdata;
wire bank_43_p21_en;
wire bank_43_p21_we;
wire [4:0] bank_43_p21_addr;
wire signed [7:0] bank_43_p21_wdata = store_b129_c0_s98_payload_use_e0;
wire signed [7:0] bank_43_p21_rdata;
wire bank_43_p22_en;
wire bank_43_p22_we;
wire [4:0] bank_43_p22_addr;
wire signed [7:0] bank_43_p22_wdata = store_b129_c0_s118_payload_use_e0;
wire signed [7:0] bank_43_p22_rdata;
wire bank_43_p23_en;
wire bank_43_p23_we;
wire [4:0] bank_43_p23_addr;
wire signed [7:0] bank_43_p23_wdata = store_b129_c0_s138_payload_use_e0;
wire signed [7:0] bank_43_p23_rdata;
wire bank_43_p24_en;
wire bank_43_p24_we;
wire [4:0] bank_43_p24_addr;
wire signed [7:0] bank_43_p24_wdata = store_b134_c0_s11_payload_use_e0;
wire signed [7:0] bank_43_p24_rdata;
wire bank_43_p25_en;
wire bank_43_p25_we;
wire [4:0] bank_43_p25_addr;
wire signed [7:0] bank_43_p25_wdata = store_b136_c0_s17_payload_use_e0;
wire signed [7:0] bank_43_p25_rdata;
wire bank_43_p26_en;
wire bank_43_p26_we;
wire [4:0] bank_43_p26_addr;
wire signed [7:0] bank_43_p26_wdata = store_b136_c0_s37_payload_use_e0;
wire signed [7:0] bank_43_p26_rdata;
wire bank_43_p27_en;
wire bank_43_p27_we;
wire [4:0] bank_43_p27_addr;
wire signed [7:0] bank_43_p27_wdata = store_b136_c0_s58_payload_use_e0;
wire signed [7:0] bank_43_p27_rdata;
wire bank_43_p28_en;
wire bank_43_p28_we;
wire [4:0] bank_43_p28_addr;
wire signed [7:0] bank_43_p28_wdata = store_b136_c0_s78_payload_use_e0;
wire signed [7:0] bank_43_p28_rdata;
wire bank_43_p29_en;
wire bank_43_p29_we;
wire [4:0] bank_43_p29_addr;
wire signed [7:0] bank_43_p29_wdata = store_b136_c0_s98_payload_use_e0;
wire signed [7:0] bank_43_p29_rdata;
wire bank_43_p30_en;
wire bank_43_p30_we;
wire [4:0] bank_43_p30_addr;
wire signed [7:0] bank_43_p30_wdata = store_b136_c0_s118_payload_use_e0;
wire signed [7:0] bank_43_p30_rdata;
wire bank_43_p31_en;
wire bank_43_p31_we;
wire [4:0] bank_43_p31_addr;
wire signed [7:0] bank_43_p31_wdata = store_b136_c0_s138_payload_use_e0;
wire signed [7:0] bank_43_p31_rdata;
wire [4:0] bank_43_read_p0_addr = bank_43_p0_addr[4:0];
wire [4:0] bank_43_read_p1_addr = bank_43_p1_addr[4:0];
wire [4:0] bank_43_read_p2_addr = bank_43_p2_addr[4:0];
localparam [63:0] bank_43_read_p2_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_43_read_p2_lut0;
LUT6 #(.INIT(bank_43_read_p2_table0)) bank_43_read_p2_lut0_cell (.O(bank_43_read_p2_lut0), .I0(bank_43_read_p2_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_43_read_p3_addr = bank_43_p3_addr[4:0];
localparam [63:0] bank_43_read_p3_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_43_read_p3_lut0;
LUT6 #(.INIT(bank_43_read_p3_table0)) bank_43_read_p3_lut0_cell (.O(bank_43_read_p3_lut0), .I0(bank_43_read_p3_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_43_read_p3_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_43_read_p3_lut1;
LUT6 #(.INIT(bank_43_read_p3_table1)) bank_43_read_p3_lut1_cell (.O(bank_43_read_p3_lut1), .I0(bank_43_read_p3_addr[0]), .I1(bank_43_read_p3_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_43_read_p4_addr = bank_43_p4_addr[4:0];
localparam [63:0] bank_43_read_p4_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_43_read_p4_lut0;
LUT6 #(.INIT(bank_43_read_p4_table0)) bank_43_read_p4_lut0_cell (.O(bank_43_read_p4_lut0), .I0(bank_43_read_p4_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_43_read_p4_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_43_read_p4_lut1;
LUT6 #(.INIT(bank_43_read_p4_table1)) bank_43_read_p4_lut1_cell (.O(bank_43_read_p4_lut1), .I0(bank_43_read_p4_addr[0]), .I1(bank_43_read_p4_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_43_read_p5_addr = bank_43_p5_addr[4:0];
wire [4:0] bank_43_read_p6_addr = bank_43_p6_addr[4:0];
localparam [63:0] bank_43_read_p6_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_43_read_p6_lut0;
LUT6 #(.INIT(bank_43_read_p6_table0)) bank_43_read_p6_lut0_cell (.O(bank_43_read_p6_lut0), .I0(bank_43_read_p6_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_43_read_p6_table1 = 64'h0000000000000008;
(* keep = "true" *) wire bank_43_read_p6_lut1;
LUT6 #(.INIT(bank_43_read_p6_table1)) bank_43_read_p6_lut1_cell (.O(bank_43_read_p6_lut1), .I0(bank_43_read_p6_addr[0]), .I1(bank_43_read_p6_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_43_read_p7_addr = bank_43_p7_addr[4:0];
localparam [63:0] bank_43_read_p7_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_43_read_p7_lut0;
LUT6 #(.INIT(bank_43_read_p7_table0)) bank_43_read_p7_lut0_cell (.O(bank_43_read_p7_lut0), .I0(bank_43_read_p7_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
siderix_kernel__siderix_regfile #(.WORD_W(8), .ADDR_W(5), .DEPTH(27), .PORTS(32), .READ_LATENCY(0), .WRITE_GRANULE_W(8), .READ_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(23), .READ_OFFSETS({32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd20, 32'd17, 32'd14, 32'd11, 32'd8, 32'd5, 32'd3, 32'd0}), .READ_ROWS({5'd24, 5'd15, 5'd6, 5'd23, 5'd14, 5'd5, 5'd22, 5'd13, 5'd4, 5'd21, 5'd12, 5'd3, 5'd25, 5'd16, 5'd7, 5'd20, 5'd11, 5'd2, 5'd1, 5'd10, 5'd18, 5'd9, 5'd0}), .WRITE_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .WRITE_CONNECTIONS(24), .WRITE_OFFSETS({32'd24, 32'd23, 32'd22, 32'd21, 32'd20, 32'd19, 32'd18, 32'd17, 32'd16, 32'd15, 32'd14, 32'd13, 32'd12, 32'd11, 32'd10, 32'd9, 32'd8, 32'd7, 32'd6, 32'd5, 32'd4, 32'd3, 32'd2, 32'd1, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0}), .WRITE_ROWS({5'd25, 5'd24, 5'd23, 5'd22, 5'd21, 5'd20, 5'd19, 5'd18, 5'd16, 5'd15, 5'd14, 5'd13, 5'd12, 5'd11, 5'd10, 5'd9, 5'd7, 5'd6, 5'd5, 5'd4, 5'd3, 5'd2, 5'd1, 5'd0}), .INIT_ENABLE(0)) bank_43 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_43_p31_en, bank_43_p30_en, bank_43_p29_en, bank_43_p28_en, bank_43_p27_en, bank_43_p26_en, bank_43_p25_en, bank_43_p24_en, bank_43_p23_en, bank_43_p22_en, bank_43_p21_en, bank_43_p20_en, bank_43_p19_en, bank_43_p18_en, bank_43_p17_en, bank_43_p16_en, bank_43_p15_en, bank_43_p14_en, bank_43_p13_en, bank_43_p12_en, bank_43_p11_en, bank_43_p10_en, bank_43_p9_en, bank_43_p8_en, bank_43_p7_en, bank_43_p6_en, bank_43_p5_en, bank_43_p4_en, bank_43_p3_en, bank_43_p2_en, bank_43_p1_en, bank_43_p0_en}),
    .we({bank_43_p31_we, bank_43_p30_we, bank_43_p29_we, bank_43_p28_we, bank_43_p27_we, bank_43_p26_we, bank_43_p25_we, bank_43_p24_we, bank_43_p23_we, bank_43_p22_we, bank_43_p21_we, bank_43_p20_we, bank_43_p19_we, bank_43_p18_we, bank_43_p17_we, bank_43_p16_we, bank_43_p15_we, bank_43_p14_we, bank_43_p13_we, bank_43_p12_we, bank_43_p11_we, bank_43_p10_we, bank_43_p9_we, bank_43_p8_we, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}),
    .addr({bank_43_p31_addr[4:0], bank_43_p30_addr[4:0], bank_43_p29_addr[4:0], bank_43_p28_addr[4:0], bank_43_p27_addr[4:0], bank_43_p26_addr[4:0], bank_43_p25_addr[4:0], bank_43_p24_addr[4:0], bank_43_p23_addr[4:0], bank_43_p22_addr[4:0], bank_43_p21_addr[4:0], bank_43_p20_addr[4:0], bank_43_p19_addr[4:0], bank_43_p18_addr[4:0], bank_43_p17_addr[4:0], bank_43_p16_addr[4:0], bank_43_p15_addr[4:0], bank_43_p14_addr[4:0], bank_43_p13_addr[4:0], bank_43_p12_addr[4:0], bank_43_p11_addr[4:0], bank_43_p10_addr[4:0], bank_43_p9_addr[4:0], bank_43_p8_addr[4:0], bank_43_p7_addr[4:0], bank_43_p6_addr[4:0], bank_43_p5_addr[4:0], bank_43_p4_addr[4:0], bank_43_p3_addr[4:0], bank_43_p2_addr[4:0], bank_43_p1_addr[4:0], bank_43_p0_addr[4:0]}),
    .read_index({5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, {3'd0, bank_43_read_p7_lut0, bank_43_read_p7_addr[0]}, {3'd0, bank_43_read_p6_lut1, bank_43_read_p6_lut0}, {3'd0, bank_43_read_p5_addr[1], bank_43_read_p5_addr[0]}, {3'd0, bank_43_read_p4_lut1, bank_43_read_p4_lut0}, {3'd0, bank_43_read_p3_lut1, bank_43_read_p3_lut0}, {3'd0, bank_43_read_p2_lut0, bank_43_read_p2_addr[0]}, {4'd0, bank_43_read_p1_addr[0]}, {3'd0, bank_43_read_p0_addr[1], bank_43_read_p0_addr[0]}}),
    .be({1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_43_p31_wdata[7:0], bank_43_p30_wdata[7:0], bank_43_p29_wdata[7:0], bank_43_p28_wdata[7:0], bank_43_p27_wdata[7:0], bank_43_p26_wdata[7:0], bank_43_p25_wdata[7:0], bank_43_p24_wdata[7:0], bank_43_p23_wdata[7:0], bank_43_p22_wdata[7:0], bank_43_p21_wdata[7:0], bank_43_p20_wdata[7:0], bank_43_p19_wdata[7:0], bank_43_p18_wdata[7:0], bank_43_p17_wdata[7:0], bank_43_p16_wdata[7:0], bank_43_p15_wdata[7:0], bank_43_p14_wdata[7:0], bank_43_p13_wdata[7:0], bank_43_p12_wdata[7:0], bank_43_p11_wdata[7:0], bank_43_p10_wdata[7:0], bank_43_p9_wdata[7:0], bank_43_p8_wdata[7:0], bank_43_p7_wdata[7:0], bank_43_p6_wdata[7:0], bank_43_p5_wdata[7:0], bank_43_p4_wdata[7:0], bank_43_p3_wdata[7:0], bank_43_p2_wdata[7:0], bank_43_p1_wdata[7:0], bank_43_p0_wdata[7:0]}),
    .rdata({bank_43_p31_rdata, bank_43_p30_rdata, bank_43_p29_rdata, bank_43_p28_rdata, bank_43_p27_rdata, bank_43_p26_rdata, bank_43_p25_rdata, bank_43_p24_rdata, bank_43_p23_rdata, bank_43_p22_rdata, bank_43_p21_rdata, bank_43_p20_rdata, bank_43_p19_rdata, bank_43_p18_rdata, bank_43_p17_rdata, bank_43_p16_rdata, bank_43_p15_rdata, bank_43_p14_rdata, bank_43_p13_rdata, bank_43_p12_rdata, bank_43_p11_rdata, bank_43_p10_rdata, bank_43_p9_rdata, bank_43_p8_rdata, bank_43_p7_rdata, bank_43_p6_rdata, bank_43_p5_rdata, bank_43_p4_rdata, bank_43_p3_rdata, bank_43_p2_rdata, bank_43_p1_rdata, bank_43_p0_rdata})
);

// bank_44 (27 words × 8 bits)
wire bank_44_p0_en;
wire [4:0] bank_44_p0_addr;
wire signed [7:0] bank_44_p0_wdata = 8'd0;
wire signed [7:0] bank_44_p0_rdata;
wire bank_44_p1_en;
wire [4:0] bank_44_p1_addr;
wire signed [7:0] bank_44_p1_wdata = 8'd0;
wire signed [7:0] bank_44_p1_rdata;
wire bank_44_p2_en;
wire [4:0] bank_44_p2_addr;
wire signed [7:0] bank_44_p2_wdata = 8'd0;
wire signed [7:0] bank_44_p2_rdata;
wire bank_44_p3_en;
wire [4:0] bank_44_p3_addr;
wire signed [7:0] bank_44_p3_wdata = 8'd0;
wire signed [7:0] bank_44_p3_rdata;
wire bank_44_p4_en;
wire [4:0] bank_44_p4_addr;
wire signed [7:0] bank_44_p4_wdata = 8'd0;
wire signed [7:0] bank_44_p4_rdata;
wire bank_44_p5_en;
wire [4:0] bank_44_p5_addr;
wire signed [7:0] bank_44_p5_wdata = 8'd0;
wire signed [7:0] bank_44_p5_rdata;
wire bank_44_p6_en;
wire [4:0] bank_44_p6_addr;
wire signed [7:0] bank_44_p6_wdata = 8'd0;
wire signed [7:0] bank_44_p6_rdata;
wire bank_44_p7_en;
wire [4:0] bank_44_p7_addr;
wire signed [7:0] bank_44_p7_wdata = 8'd0;
wire signed [7:0] bank_44_p7_rdata;
wire bank_44_p8_en;
wire bank_44_p8_we;
wire [4:0] bank_44_p8_addr;
wire signed [7:0] bank_44_p8_wdata = store_b120_c0_s13_payload_use_e0;
wire signed [7:0] bank_44_p8_rdata;
wire bank_44_p9_en;
wire bank_44_p9_we;
wire [4:0] bank_44_p9_addr;
wire signed [7:0] bank_44_p9_wdata = store_b122_c0_s19_payload_use_e0;
wire signed [7:0] bank_44_p9_rdata;
wire bank_44_p10_en;
wire bank_44_p10_we;
wire [4:0] bank_44_p10_addr;
wire signed [7:0] bank_44_p10_wdata = store_b122_c0_s39_payload_use_e0;
wire signed [7:0] bank_44_p10_rdata;
wire bank_44_p11_en;
wire bank_44_p11_we;
wire [4:0] bank_44_p11_addr;
wire signed [7:0] bank_44_p11_wdata = store_b122_c0_s60_payload_use_e0;
wire signed [7:0] bank_44_p11_rdata;
wire bank_44_p12_en;
wire bank_44_p12_we;
wire [4:0] bank_44_p12_addr;
wire signed [7:0] bank_44_p12_wdata = store_b122_c0_s80_payload_use_e0;
wire signed [7:0] bank_44_p12_rdata;
wire bank_44_p13_en;
wire bank_44_p13_we;
wire [4:0] bank_44_p13_addr;
wire signed [7:0] bank_44_p13_wdata = store_b122_c0_s100_payload_use_e0;
wire signed [7:0] bank_44_p13_rdata;
wire bank_44_p14_en;
wire bank_44_p14_we;
wire [4:0] bank_44_p14_addr;
wire signed [7:0] bank_44_p14_wdata = store_b122_c0_s120_payload_use_e0;
wire signed [7:0] bank_44_p14_rdata;
wire bank_44_p15_en;
wire bank_44_p15_we;
wire [4:0] bank_44_p15_addr;
wire signed [7:0] bank_44_p15_wdata = store_b122_c0_s140_payload_use_e0;
wire signed [7:0] bank_44_p15_rdata;
wire bank_44_p16_en;
wire bank_44_p16_we;
wire [4:0] bank_44_p16_addr;
wire signed [7:0] bank_44_p16_wdata = store_b127_c0_s13_payload_use_e0;
wire signed [7:0] bank_44_p16_rdata;
wire bank_44_p17_en;
wire bank_44_p17_we;
wire [4:0] bank_44_p17_addr;
wire signed [7:0] bank_44_p17_wdata = store_b129_c0_s19_payload_use_e0;
wire signed [7:0] bank_44_p17_rdata;
wire bank_44_p18_en;
wire bank_44_p18_we;
wire [4:0] bank_44_p18_addr;
wire signed [7:0] bank_44_p18_wdata = store_b129_c0_s39_payload_use_e0;
wire signed [7:0] bank_44_p18_rdata;
wire bank_44_p19_en;
wire bank_44_p19_we;
wire [4:0] bank_44_p19_addr;
wire signed [7:0] bank_44_p19_wdata = store_b129_c0_s60_payload_use_e0;
wire signed [7:0] bank_44_p19_rdata;
wire bank_44_p20_en;
wire bank_44_p20_we;
wire [4:0] bank_44_p20_addr;
wire signed [7:0] bank_44_p20_wdata = store_b129_c0_s80_payload_use_e0;
wire signed [7:0] bank_44_p20_rdata;
wire bank_44_p21_en;
wire bank_44_p21_we;
wire [4:0] bank_44_p21_addr;
wire signed [7:0] bank_44_p21_wdata = store_b129_c0_s100_payload_use_e0;
wire signed [7:0] bank_44_p21_rdata;
wire bank_44_p22_en;
wire bank_44_p22_we;
wire [4:0] bank_44_p22_addr;
wire signed [7:0] bank_44_p22_wdata = store_b129_c0_s120_payload_use_e0;
wire signed [7:0] bank_44_p22_rdata;
wire bank_44_p23_en;
wire bank_44_p23_we;
wire [4:0] bank_44_p23_addr;
wire signed [7:0] bank_44_p23_wdata = store_b129_c0_s140_payload_use_e0;
wire signed [7:0] bank_44_p23_rdata;
wire bank_44_p24_en;
wire bank_44_p24_we;
wire [4:0] bank_44_p24_addr;
wire signed [7:0] bank_44_p24_wdata = store_b134_c0_s13_payload_use_e0;
wire signed [7:0] bank_44_p24_rdata;
wire bank_44_p25_en;
wire bank_44_p25_we;
wire [4:0] bank_44_p25_addr;
wire signed [7:0] bank_44_p25_wdata = store_b136_c0_s19_payload_use_e0;
wire signed [7:0] bank_44_p25_rdata;
wire bank_44_p26_en;
wire bank_44_p26_we;
wire [4:0] bank_44_p26_addr;
wire signed [7:0] bank_44_p26_wdata = store_b136_c0_s39_payload_use_e0;
wire signed [7:0] bank_44_p26_rdata;
wire bank_44_p27_en;
wire bank_44_p27_we;
wire [4:0] bank_44_p27_addr;
wire signed [7:0] bank_44_p27_wdata = store_b136_c0_s60_payload_use_e0;
wire signed [7:0] bank_44_p27_rdata;
wire bank_44_p28_en;
wire bank_44_p28_we;
wire [4:0] bank_44_p28_addr;
wire signed [7:0] bank_44_p28_wdata = store_b136_c0_s80_payload_use_e0;
wire signed [7:0] bank_44_p28_rdata;
wire bank_44_p29_en;
wire bank_44_p29_we;
wire [4:0] bank_44_p29_addr;
wire signed [7:0] bank_44_p29_wdata = store_b136_c0_s100_payload_use_e0;
wire signed [7:0] bank_44_p29_rdata;
wire bank_44_p30_en;
wire bank_44_p30_we;
wire [4:0] bank_44_p30_addr;
wire signed [7:0] bank_44_p30_wdata = store_b136_c0_s120_payload_use_e0;
wire signed [7:0] bank_44_p30_rdata;
wire bank_44_p31_en;
wire bank_44_p31_we;
wire [4:0] bank_44_p31_addr;
wire signed [7:0] bank_44_p31_wdata = store_b136_c0_s140_payload_use_e0;
wire signed [7:0] bank_44_p31_rdata;
wire [4:0] bank_44_read_p0_addr = bank_44_p0_addr[4:0];
wire [4:0] bank_44_read_p1_addr = bank_44_p1_addr[4:0];
wire [4:0] bank_44_read_p2_addr = bank_44_p2_addr[4:0];
localparam [63:0] bank_44_read_p2_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_44_read_p2_lut0;
LUT6 #(.INIT(bank_44_read_p2_table0)) bank_44_read_p2_lut0_cell (.O(bank_44_read_p2_lut0), .I0(bank_44_read_p2_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_44_read_p3_addr = bank_44_p3_addr[4:0];
localparam [63:0] bank_44_read_p3_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_44_read_p3_lut0;
LUT6 #(.INIT(bank_44_read_p3_table0)) bank_44_read_p3_lut0_cell (.O(bank_44_read_p3_lut0), .I0(bank_44_read_p3_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_44_read_p3_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_44_read_p3_lut1;
LUT6 #(.INIT(bank_44_read_p3_table1)) bank_44_read_p3_lut1_cell (.O(bank_44_read_p3_lut1), .I0(bank_44_read_p3_addr[0]), .I1(bank_44_read_p3_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_44_read_p4_addr = bank_44_p4_addr[4:0];
localparam [63:0] bank_44_read_p4_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_44_read_p4_lut0;
LUT6 #(.INIT(bank_44_read_p4_table0)) bank_44_read_p4_lut0_cell (.O(bank_44_read_p4_lut0), .I0(bank_44_read_p4_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_44_read_p4_table1 = 64'h0000000000000002;
(* keep = "true" *) wire bank_44_read_p4_lut1;
LUT6 #(.INIT(bank_44_read_p4_table1)) bank_44_read_p4_lut1_cell (.O(bank_44_read_p4_lut1), .I0(bank_44_read_p4_addr[0]), .I1(bank_44_read_p4_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_44_read_p5_addr = bank_44_p5_addr[4:0];
wire [4:0] bank_44_read_p6_addr = bank_44_p6_addr[4:0];
localparam [63:0] bank_44_read_p6_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_44_read_p6_lut0;
LUT6 #(.INIT(bank_44_read_p6_table0)) bank_44_read_p6_lut0_cell (.O(bank_44_read_p6_lut0), .I0(bank_44_read_p6_addr[0]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
localparam [63:0] bank_44_read_p6_table1 = 64'h0000000000000008;
(* keep = "true" *) wire bank_44_read_p6_lut1;
LUT6 #(.INIT(bank_44_read_p6_table1)) bank_44_read_p6_lut1_cell (.O(bank_44_read_p6_lut1), .I0(bank_44_read_p6_addr[0]), .I1(bank_44_read_p6_addr[1]), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
wire [4:0] bank_44_read_p7_addr = bank_44_p7_addr[4:0];
localparam [63:0] bank_44_read_p7_table0 = 64'h0000000000000001;
(* keep = "true" *) wire bank_44_read_p7_lut0;
LUT6 #(.INIT(bank_44_read_p7_table0)) bank_44_read_p7_lut0_cell (.O(bank_44_read_p7_lut0), .I0(bank_44_read_p7_addr[1]), .I1(1'b0), .I2(1'b0), .I3(1'b0), .I4(1'b0), .I5(1'b0));
siderix_kernel__siderix_regfile #(.WORD_W(8), .ADDR_W(5), .DEPTH(27), .PORTS(32), .READ_LATENCY(0), .WRITE_GRANULE_W(8), .READ_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .READ_CONNECTIONS(23), .READ_OFFSETS({32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd23, 32'd20, 32'd17, 32'd14, 32'd11, 32'd8, 32'd5, 32'd3, 32'd0}), .READ_ROWS({5'd24, 5'd15, 5'd6, 5'd23, 5'd14, 5'd5, 5'd22, 5'd13, 5'd4, 5'd21, 5'd12, 5'd3, 5'd25, 5'd16, 5'd7, 5'd20, 5'd11, 5'd2, 5'd1, 5'd10, 5'd18, 5'd9, 5'd0}), .WRITE_FULL({1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}), .WRITE_CONNECTIONS(24), .WRITE_OFFSETS({32'd24, 32'd23, 32'd22, 32'd21, 32'd20, 32'd19, 32'd18, 32'd17, 32'd16, 32'd15, 32'd14, 32'd13, 32'd12, 32'd11, 32'd10, 32'd9, 32'd8, 32'd7, 32'd6, 32'd5, 32'd4, 32'd3, 32'd2, 32'd1, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0, 32'd0}), .WRITE_ROWS({5'd25, 5'd24, 5'd23, 5'd22, 5'd21, 5'd20, 5'd19, 5'd18, 5'd16, 5'd15, 5'd14, 5'd13, 5'd12, 5'd11, 5'd10, 5'd9, 5'd7, 5'd6, 5'd5, 5'd4, 5'd3, 5'd2, 5'd1, 5'd0}), .INIT_ENABLE(0)) bank_44 (
    .clk(clk),
    .reset(1'b0),
    .en({bank_44_p31_en, bank_44_p30_en, bank_44_p29_en, bank_44_p28_en, bank_44_p27_en, bank_44_p26_en, bank_44_p25_en, bank_44_p24_en, bank_44_p23_en, bank_44_p22_en, bank_44_p21_en, bank_44_p20_en, bank_44_p19_en, bank_44_p18_en, bank_44_p17_en, bank_44_p16_en, bank_44_p15_en, bank_44_p14_en, bank_44_p13_en, bank_44_p12_en, bank_44_p11_en, bank_44_p10_en, bank_44_p9_en, bank_44_p8_en, bank_44_p7_en, bank_44_p6_en, bank_44_p5_en, bank_44_p4_en, bank_44_p3_en, bank_44_p2_en, bank_44_p1_en, bank_44_p0_en}),
    .we({bank_44_p31_we, bank_44_p30_we, bank_44_p29_we, bank_44_p28_we, bank_44_p27_we, bank_44_p26_we, bank_44_p25_we, bank_44_p24_we, bank_44_p23_we, bank_44_p22_we, bank_44_p21_we, bank_44_p20_we, bank_44_p19_we, bank_44_p18_we, bank_44_p17_we, bank_44_p16_we, bank_44_p15_we, bank_44_p14_we, bank_44_p13_we, bank_44_p12_we, bank_44_p11_we, bank_44_p10_we, bank_44_p9_we, bank_44_p8_we, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0, 1'd0}),
    .addr({bank_44_p31_addr[4:0], bank_44_p30_addr[4:0], bank_44_p29_addr[4:0], bank_44_p28_addr[4:0], bank_44_p27_addr[4:0], bank_44_p26_addr[4:0], bank_44_p25_addr[4:0], bank_44_p24_addr[4:0], bank_44_p23_addr[4:0], bank_44_p22_addr[4:0], bank_44_p21_addr[4:0], bank_44_p20_addr[4:0], bank_44_p19_addr[4:0], bank_44_p18_addr[4:0], bank_44_p17_addr[4:0], bank_44_p16_addr[4:0], bank_44_p15_addr[4:0], bank_44_p14_addr[4:0], bank_44_p13_addr[4:0], bank_44_p12_addr[4:0], bank_44_p11_addr[4:0], bank_44_p10_addr[4:0], bank_44_p9_addr[4:0], bank_44_p8_addr[4:0], bank_44_p7_addr[4:0], bank_44_p6_addr[4:0], bank_44_p5_addr[4:0], bank_44_p4_addr[4:0], bank_44_p3_addr[4:0], bank_44_p2_addr[4:0], bank_44_p1_addr[4:0], bank_44_p0_addr[4:0]}),
    .read_index({5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, 5'd0, {3'd0, bank_44_read_p7_lut0, bank_44_read_p7_addr[0]}, {3'd0, bank_44_read_p6_lut1, bank_44_read_p6_lut0}, {3'd0, bank_44_read_p5_addr[1], bank_44_read_p5_addr[0]}, {3'd0, bank_44_read_p4_lut1, bank_44_read_p4_lut0}, {3'd0, bank_44_read_p3_lut1, bank_44_read_p3_lut0}, {3'd0, bank_44_read_p2_lut0, bank_44_read_p2_addr[0]}, {4'd0, bank_44_read_p1_addr[0]}, {3'd0, bank_44_read_p0_addr[1], bank_44_read_p0_addr[0]}}),
    .be({1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1, 1'd1}),
    .wdata({bank_44_p31_wdata[7:0], bank_44_p30_wdata[7:0], bank_44_p29_wdata[7:0], bank_44_p28_wdata[7:0], bank_44_p27_wdata[7:0], bank_44_p26_wdata[7:0], bank_44_p25_wdata[7:0], bank_44_p24_wdata[7:0], bank_44_p23_wdata[7:0], bank_44_p22_wdata[7:0], bank_44_p21_wdata[7:0], bank_44_p20_wdata[7:0], bank_44_p19_wdata[7:0], bank_44_p18_wdata[7:0], bank_44_p17_wdata[7:0], bank_44_p16_wdata[7:0], bank_44_p15_wdata[7:0], bank_44_p14_wdata[7:0], bank_44_p13_wdata[7:0], bank_44_p12_wdata[7:0], bank_44_p11_wdata[7:0], bank_44_p10_wdata[7:0], bank_44_p9_wdata[7:0], bank_44_p8_wdata[7:0], bank_44_p7_wdata[7:0], bank_44_p6_wdata[7:0], bank_44_p5_wdata[7:0], bank_44_p4_wdata[7:0], bank_44_p3_wdata[7:0], bank_44_p2_wdata[7:0], bank_44_p1_wdata[7:0], bank_44_p0_wdata[7:0]}),
    .rdata({bank_44_p31_rdata, bank_44_p30_rdata, bank_44_p29_rdata, bank_44_p28_rdata, bank_44_p27_rdata, bank_44_p26_rdata, bank_44_p25_rdata, bank_44_p24_rdata, bank_44_p23_rdata, bank_44_p22_rdata, bank_44_p21_rdata, bank_44_p20_rdata, bank_44_p19_rdata, bank_44_p18_rdata, bank_44_p17_rdata, bank_44_p16_rdata, bank_44_p15_rdata, bank_44_p14_rdata, bank_44_p13_rdata, bank_44_p12_rdata, bank_44_p11_rdata, bank_44_p10_rdata, bank_44_p9_rdata, bank_44_p8_rdata, bank_44_p7_rdata, bank_44_p6_rdata, bank_44_p5_rdata, bank_44_p4_rdata, bank_44_p3_rdata, bank_44_p2_rdata, bank_44_p1_rdata, bank_44_p0_rdata})
);

wire [7:0] mem_ld_k37_p0_w8u = bank_37_p0_rdata;
wire [7:0] mem_ld_k38_p3_w8u = bank_38_p3_rdata;
wire [7:0] mem_ld_k39_p3_w8u = bank_39_p3_rdata;
wire [7:0] mem_ld_k40_p3_w8u = bank_40_p3_rdata;
wire [7:0] mem_ld_k38_p4_w8u = bank_38_p4_rdata;
wire [7:0] mem_ld_k39_p4_w8u = bank_39_p4_rdata;
wire [7:0] mem_ld_k40_p4_w8u = bank_40_p4_rdata;
wire [7:0] mem_ld_k41_p0_w8u = bank_41_p0_rdata;
wire [7:0] mem_ld_k42_p0_w8u = bank_42_p0_rdata;
wire [7:0] mem_ld_k43_p0_w8u = bank_43_p0_rdata;
wire [7:0] mem_ld_k44_p0_w8u = bank_44_p0_rdata;
wire [7:0] mem_ld_k41_p1_w8u = bank_41_p1_rdata;
wire [7:0] mem_ld_k42_p1_w8u = bank_42_p1_rdata;
wire [7:0] mem_ld_k43_p1_w8u = bank_43_p1_rdata;
wire [7:0] mem_ld_k44_p1_w8u = bank_44_p1_rdata;
wire [7:0] mem_ld_k38_p6_w8u = bank_38_p6_rdata;
wire [7:0] mem_ld_k39_p6_w8u = bank_39_p6_rdata;
wire [7:0] mem_ld_k40_p6_w8u = bank_40_p6_rdata;
wire [7:0] mem_ld_k41_p2_w8u = bank_41_p2_rdata;
wire [7:0] mem_ld_k42_p2_w8u = bank_42_p2_rdata;
wire [7:0] mem_ld_k43_p2_w8u = bank_43_p2_rdata;
wire [7:0] mem_ld_k44_p2_w8u = bank_44_p2_rdata;
wire [7:0] mem_ld_k41_p3_w8u = bank_41_p3_rdata;
wire [7:0] mem_ld_k42_p3_w8u = bank_42_p3_rdata;
wire [7:0] mem_ld_k43_p3_w8u = bank_43_p3_rdata;
wire [7:0] mem_ld_k44_p3_w8u = bank_44_p3_rdata;
wire [7:0] mem_ld_k37_p1_w8u = bank_37_p1_rdata;
wire [7:0] mem_ld_k38_p7_w8u = bank_38_p7_rdata;
wire [7:0] mem_ld_k39_p7_w8u = bank_39_p7_rdata;
wire [7:0] mem_ld_k40_p7_w8u = bank_40_p7_rdata;
wire [7:0] mem_ld_k41_p4_w8u = bank_41_p4_rdata;
wire [7:0] mem_ld_k42_p4_w8u = bank_42_p4_rdata;
wire [7:0] mem_ld_k43_p4_w8u = bank_43_p4_rdata;
wire [7:0] mem_ld_k44_p4_w8u = bank_44_p4_rdata;
wire [7:0] mem_ld_k38_p8_w8u = bank_38_p8_rdata;
wire [7:0] mem_ld_k39_p8_w8u = bank_39_p8_rdata;
wire [7:0] mem_ld_k40_p8_w8u = bank_40_p8_rdata;
wire [7:0] mem_ld_k41_p5_w8u = bank_41_p5_rdata;
wire [7:0] mem_ld_k42_p5_w8u = bank_42_p5_rdata;
wire [7:0] mem_ld_k43_p5_w8u = bank_43_p5_rdata;
wire [7:0] mem_ld_k44_p5_w8u = bank_44_p5_rdata;
wire [7:0] mem_ld_k38_p9_w8u = bank_38_p9_rdata;
wire [7:0] mem_ld_k39_p9_w8u = bank_39_p9_rdata;
wire [7:0] mem_ld_k40_p9_w8u = bank_40_p9_rdata;
wire [7:0] mem_ld_k41_p6_w8u = bank_41_p6_rdata;
wire [7:0] mem_ld_k42_p6_w8u = bank_42_p6_rdata;
wire [7:0] mem_ld_k43_p6_w8u = bank_43_p6_rdata;
wire [7:0] mem_ld_k44_p6_w8u = bank_44_p6_rdata;
wire [7:0] mem_ld_k37_p2_w8u = bank_37_p2_rdata;
wire [7:0] mem_ld_k38_p10_w8u = bank_38_p10_rdata;
wire [7:0] mem_ld_k39_p10_w8u = bank_39_p10_rdata;
wire [7:0] mem_ld_k40_p10_w8u = bank_40_p10_rdata;
wire [7:0] mem_ld_k41_p7_w8u = bank_41_p7_rdata;
wire [7:0] mem_ld_k42_p7_w8u = bank_42_p7_rdata;
wire [7:0] mem_ld_k43_p7_w8u = bank_43_p7_rdata;
wire [7:0] mem_ld_k44_p7_w8u = bank_44_p7_rdata;
wire [7:0] mem_ld_k37_p3_w8u = bank_37_p3_rdata;
wire [7:0] mem_ld_k38_p11_w8u = bank_38_p11_rdata;
wire [7:0] mem_ld_k39_p11_w8u = bank_39_p11_rdata;
wire [7:0] mem_ld_k40_p11_w8u = bank_40_p11_rdata;
// Producer-qualified local completion-value registers
// Packed logical bits, high-to-low:
//   [2:0]
reg [2:0] lreg_b26000020_c0_s21_21;
reg lreg_b26000020_c0_s22_22;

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
assign stream_pin_endpoint0_field8 = stream_pin_endpoint0_ingress8;
assign stream_pin_endpoint0_field9 = stream_pin_endpoint0_ingress9;
assign stream_pin_endpoint0_field10 = stream_pin_endpoint0_ingress10;
assign stream_pin_endpoint0_field11 = stream_pin_endpoint0_ingress11;
assign stream_pin_endpoint0_field12 = stream_pin_endpoint0_ingress12;
assign stream_pin_endpoint0_field13 = stream_pin_endpoint0_ingress13;
assign stream_pin_endpoint0_field14 = stream_pin_endpoint0_ingress14;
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
assign stream_pin_endpoint3_available = stream_pin_endpoint3_peer;
assign stream_pin_endpoint3_handshake = endpoint3_handshake;
assign stream_pin_endpoint3_consume = endpoint3_handshake;
assign stream_pin_endpoint3_drained = 1'd1;
assign stream_pin_endpoint3_valid = stream_pin_endpoint3_peer;
assign stream_pin_endpoint3_ready = endpoint3_ready;
assign stream_pin_endpoint3_field0 = stream_pin_endpoint3_ingress0;
assign stream_pin_endpoint4_available = stream_pin_endpoint4_peer;
assign stream_pin_endpoint4_handshake = endpoint4_handshake;
assign stream_pin_endpoint4_consume = endpoint4_handshake;
assign stream_pin_endpoint4_drained = 1'd1;
assign stream_pin_endpoint4_valid = stream_pin_endpoint4_peer;
assign stream_pin_endpoint4_ready = endpoint4_ready;
assign stream_pin_endpoint4_field0 = stream_pin_endpoint4_ingress0;
assign stream_pin_endpoint17_available = stream_pin_endpoint17_peer;
assign stream_pin_endpoint17_handshake = endpoint17_handshake;
assign stream_pin_endpoint17_consume = endpoint17_handshake;
assign stream_pin_endpoint17_drained = 1'd1;
assign stream_pin_endpoint17_valid = stream_pin_endpoint17_peer;
assign stream_pin_endpoint17_ready = endpoint17_ready;
assign stream_pin_endpoint17_field0 = stream_pin_endpoint17_ingress0;
assign stream_pin_endpoint19_available = stream_pin_endpoint19_peer;
assign stream_pin_endpoint19_handshake = endpoint19_handshake;
assign stream_pin_endpoint19_consume = endpoint19_handshake;
assign stream_pin_endpoint19_drained = 1'd1;
assign stream_pin_endpoint19_valid = stream_pin_endpoint19_peer;
assign stream_pin_endpoint19_ready = endpoint19_ready;
assign stream_pin_endpoint19_field0 = stream_pin_endpoint19_ingress0;
assign stream_pin_endpoint5_consume = 1'd0;
assign stream_pin_endpoint5_ready = 1'd0;
assign stream_pin_endpoint5_reserved = 1'd0;
assign stream_pin_endpoint5_quota = endpoint5_quota;
assign stream_pin_endpoint5_enqueue = endpoint5_enqueue;
assign stream_pin_endpoint5_release = 1'd0;
assign stream_pin_endpoint5_publication = 1'd1;
assign stream_pin_endpoint5_field0 = stream_enqueue_p5_field0;
assign stream_pin_endpoint6_consume = 1'd0;
assign stream_pin_endpoint6_ready = 1'd0;
assign stream_pin_endpoint6_reserved = 1'd0;
assign stream_pin_endpoint6_quota = endpoint6_quota;
assign stream_pin_endpoint6_enqueue = endpoint6_enqueue;
assign stream_pin_endpoint6_release = 1'd0;
assign stream_pin_endpoint6_publication = 1'd1;
assign stream_pin_endpoint6_field0 = stream_enqueue_p6_field0;
assign stream_pin_endpoint7_consume = 1'd0;
assign stream_pin_endpoint7_ready = 1'd0;
assign stream_pin_endpoint7_reserved = 1'd0;
assign stream_pin_endpoint7_quota = blk26000051_r0_live;
assign stream_pin_endpoint7_enqueue = endpoint7_enqueue;
assign stream_pin_endpoint7_release = 1'd0;
assign stream_pin_endpoint7_publication = 1'd1;
assign stream_pin_endpoint7_field0 = stream_enqueue_p7_field0;
assign stream_pin_endpoint8_consume = 1'd0;
assign stream_pin_endpoint8_ready = 1'd0;
assign stream_pin_endpoint8_reserved = 1'd0;
assign stream_pin_endpoint8_quota = blk26000085_r0_live;
assign stream_pin_endpoint8_enqueue = blk26000085_r0_c0_commit;
assign stream_pin_endpoint8_release = 1'd0;
assign stream_pin_endpoint8_publication = 1'd1;
assign stream_pin_endpoint8_field0 = stream_payload_b85_c0_p8_r0_f0;
assign stream_pin_endpoint9_consume = 1'd0;
assign stream_pin_endpoint9_ready = 1'd0;
assign stream_pin_endpoint9_reserved = 1'd0;
assign stream_pin_endpoint9_quota = blk26000086_r0_live;
assign stream_pin_endpoint9_enqueue = blk26000086_r0_c0_commit;
assign stream_pin_endpoint9_release = 1'd0;
assign stream_pin_endpoint9_publication = 1'd1;
assign stream_pin_endpoint9_field0 = stream_payload_b86_c0_p9_r0_f0;
assign stream_pin_endpoint10_consume = 1'd0;
assign stream_pin_endpoint10_ready = 1'd0;
assign stream_pin_endpoint10_reserved = 1'd0;
assign stream_pin_endpoint10_quota = blk26000087_r0_live;
assign stream_pin_endpoint10_enqueue = blk26000087_r0_c0_commit;
assign stream_pin_endpoint10_release = 1'd0;
assign stream_pin_endpoint10_publication = 1'd1;
assign stream_pin_endpoint10_field0 = stream_payload_b87_c0_p10_r0_f0;
assign stream_pin_endpoint11_consume = 1'd0;
assign stream_pin_endpoint11_ready = 1'd0;
assign stream_pin_endpoint11_reserved = 1'd0;
assign stream_pin_endpoint11_quota = blk26000088_r0_live;
assign stream_pin_endpoint11_enqueue = blk26000088_r0_c0_commit;
assign stream_pin_endpoint11_release = 1'd0;
assign stream_pin_endpoint11_publication = 1'd1;
assign stream_pin_endpoint11_field0 = stream_payload_b88_c0_p11_r0_f0;
assign stream_pin_endpoint12_consume = 1'd0;
assign stream_pin_endpoint12_ready = 1'd0;
assign stream_pin_endpoint12_reserved = 1'd0;
assign stream_pin_endpoint12_quota = blk26000089_r0_live;
assign stream_pin_endpoint12_enqueue = blk26000089_r0_c0_commit;
assign stream_pin_endpoint12_release = 1'd0;
assign stream_pin_endpoint12_publication = 1'd1;
assign stream_pin_endpoint12_field0 = stream_payload_b89_c0_p12_r0_f0;
assign stream_pin_endpoint13_consume = 1'd0;
assign stream_pin_endpoint13_ready = 1'd0;
assign stream_pin_endpoint13_reserved = 1'd0;
assign stream_pin_endpoint13_quota = blk26000090_r0_live;
assign stream_pin_endpoint13_enqueue = blk26000090_r0_c0_commit;
assign stream_pin_endpoint13_release = 1'd0;
assign stream_pin_endpoint13_publication = 1'd1;
assign stream_pin_endpoint13_field0 = stream_payload_b90_c0_p13_r0_f0;
assign stream_pin_endpoint14_consume = 1'd0;
assign stream_pin_endpoint14_ready = 1'd0;
assign stream_pin_endpoint14_reserved = 1'd0;
assign stream_pin_endpoint14_quota = blk26000102_r0_c0_active;
assign stream_pin_endpoint14_enqueue = blk26000102_r0_c0_commit;
assign stream_pin_endpoint14_release = 1'd0;
assign stream_pin_endpoint14_publication = 1'd1;
assign stream_pin_endpoint14_field0 = stream_payload_b102_c0_p14_r0_f0;
assign stream_pin_endpoint15_consume = 1'd0;
assign stream_pin_endpoint15_ready = 1'd0;
assign stream_pin_endpoint15_reserved = 1'd0;
assign stream_pin_endpoint15_quota = blk26000114_r0_c0_active;
assign stream_pin_endpoint15_enqueue = blk26000114_r0_c0_commit;
assign stream_pin_endpoint15_release = 1'd0;
assign stream_pin_endpoint15_publication = 1'd1;
assign stream_pin_endpoint15_field0 = stream_payload_b114_c0_p15_r0_f0;
assign stream_pin_endpoint16_consume = 1'd0;
assign stream_pin_endpoint16_ready = 1'd0;
assign stream_pin_endpoint16_reserved = 1'd0;
assign stream_pin_endpoint16_quota = blk26000091_r0_live;
assign stream_pin_endpoint16_enqueue = blk26000091_r0_c0_commit;
assign stream_pin_endpoint16_release = 1'd0;
assign stream_pin_endpoint16_publication = 1'd1;
assign stream_pin_endpoint16_field0 = stream_payload_b91_c0_p16_r0_f0;
assign stream_pin_endpoint16_field1 = stream_payload_b91_c0_p16_r0_f1;
assign stream_pin_endpoint16_field2 = direct_out_b26000091_c0_s27_use_e0_exclude_c0_s27;
assign stream_pin_endpoint16_field3 = direct_out_b26000091_c0_s45_use_e0_exclude_c0_s45;
assign stream_pin_endpoint16_field4 = direct_out_b26000091_c0_s63_use_e0_exclude_c0_s63;
assign stream_pin_endpoint16_field5 = direct_out_b26000091_c0_s81_use_e0_exclude_c0_s81;
assign stream_pin_endpoint16_field6 = direct_out_b26000091_c0_s99_use_e0_exclude_c0_s99;
assign stream_pin_endpoint16_field7 = direct_out_b26000091_c0_s117_use_e0_exclude_c0_s117;
assign stream_pin_endpoint16_field8 = direct_out_b26000091_c0_s135_use_e0_exclude_c0_s135;
assign stream_pin_endpoint16_field9 = direct_out_b26000091_c0_s153_use_e0_exclude_c0_s153;
assign stream_pin_endpoint16_field10 = direct_out_b26000091_c0_s9_use_e0_exclude_c0_s9;
assign stream_pin_endpoint16_field11 = direct_out_b26000091_c0_s156_use_e0_exclude_c0_s156;
assign stream_pin_endpoint18_consume = 1'd0;
assign stream_pin_endpoint18_ready = 1'd0;
assign stream_pin_endpoint18_reserved = 1'd0;
assign stream_pin_endpoint18_quota = blk26000014_r0_live;
assign stream_pin_endpoint18_enqueue = blk26000014_r0_c0_commit;
assign stream_pin_endpoint18_release = 1'd0;
assign stream_pin_endpoint18_publication = 1'd1;
assign stream_pin_endpoint18_field0 = stream_payload_b14_c0_p18_r0_f0;
assign stream_pin_endpoint20_consume = 1'd0;
assign stream_pin_endpoint20_ready = 1'd0;
assign stream_pin_endpoint20_reserved = 1'd0;
assign stream_pin_endpoint20_quota = 1'd0;
assign stream_pin_endpoint20_enqueue = endpoint20_enqueue;
assign stream_pin_endpoint20_release = 1'd0;
assign stream_pin_endpoint20_publication = 1'd1;
assign stream_pin_endpoint20_field0 = stream_enqueue_p20_field0;
wire [1:0] direct_out_b26000001_c2_s0_use_e2_exclude_c2_s0 = arch_r4118[1:0];
assign blk26000001_c2_branch_use_e2 = (!arch_r4296);
assign direct_out_b26000002_c0_s0_use_e0_exclude_c0_s0 = ({{29{1'b0}}, arch_r4115} << 24);
wire [7:0] direct_out_b26000002_c0_s5_use_e0_exclude_c0_s5 = {{5{1'b0}}, arch_r4115};
assign direct_out_b26000003_c0_s0_use_e0_exclude_c0_s0 = (!(|{{24{1'b0}}, arch_r5269}));
assign direct_out_b26000004_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r5269}) == $unsigned(32'd1));
assign direct_out_b26000005_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r5269}) == $unsigned(32'd2));
assign direct_out_b26000006_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r5269}) == $unsigned(32'd3));
assign direct_out_b26000007_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{24{1'b0}}, arch_r5269}) == $unsigned(32'd4));
wire blk26000017_c0_branch_1t_use_e0 = ($unsigned({{30{1'b0}}, arch_r4116}) == $unsigned(32'd2));
wire blk26000017_c0_branch_1f_use_e0 = ($unsigned({{30{1'b0}}, arch_r4116}) != $unsigned(32'd2));
assign blk26000017_c0_branch_0f_use_e0 = (!stream_capture_b17_c0_p20_offer_credit);
assign direct_out_b26000020_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{30{1'b0}}, arch_r4116}) == $unsigned(32'd1));
assign direct_out_b26000020_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{30{1'b0}}, arch_r4116}) == $unsigned(32'd2));
wire [15:0] direct_out_b26000020_c0_s10_use_e0_exclude_c0_s10 = ({{8{1'b0}}, mem_ld_k38_p3_w8u} << 8);
assign direct_out_b26000020_c0_s11_use_e0_exclude_c0_s11 = ({{24{1'b0}}, mem_ld_k37_p0_w8u} | {{16{1'b0}}, direct_out_b26000020_c0_s10_use_e0_exclude_c0_s10});
assign direct_out_b26000020_c0_s15_use_e0_exclude_c0_s15 = ({{16{1'b0}}, mem_ld_k39_p3_w8u} << 16);
assign direct_out_b26000020_c0_s20_use_e0_exclude_c0_s20 = ({{24{1'b0}}, mem_ld_k40_p3_w8u} << 24);
assign direct_out_b26000020_c1_s0_use_e1_exclude_c1_s0 = (lreg_b26000020_c0_s22_22 ? 3'd6 : lreg_b26000020_c0_s21_21);
assign direct_out_b26000021_c0_s0_use_e0_exclude_c0_s0 = ({{2{1'b0}}, arch_r4116} << 2);
assign blk26000026_c0_branch_use_e0 = arch_r4147;
assign direct_out_b26000028_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{30{1'b0}}, arch_r4116}) == $unsigned(32'd1));
assign direct_out_b26000028_c0_s1_use_e0_exclude_c0_s1 = (arch_r4114 + 3'd1);
assign direct_out_b26000028_c0_s3_use_e0_exclude_c0_s3 = ($unsigned({{30{1'b0}}, arch_r4116}) == $unsigned(32'd2));
assign direct_out_b26000029_c0_s0_use_e0_exclude_c0_s0 = (arch_r4115 & 3'd6);
assign blk26000030_c0_branch_use_e0 = ($unsigned({{31{1'b0}}, arch_r4157}) == $unsigned(32'd1));
wire direct_out_b26000033_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{31{1'b0}}, arch_r4167}) == $unsigned(32'd1));
assign direct_out_b26000033_c0_s1_use_e0_exclude_c0_s1 = (arch_r4162 | direct_out_b26000033_c0_s0_use_e0_exclude_c0_s0);
wire direct_out_b26000034_c0_s1_use_e0_exclude_c0_s1 = (!stream_capture_b34_c0_p20_offer_credit);
assign initial_r4170_read = (blk26000035_r0_first ? 2'd1 : arch_r4170);
assign initial_r4169_read = (blk26000035_r0_first ? 2'd0 : arch_r4169);
assign direct_out_b26000039_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{30{1'b0}}, arch_r4174}) == $unsigned(32'd1));
assign direct_out_b26000039_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{30{1'b0}}, arch_r4174}) == $unsigned(32'd2));
wire [15:0] direct_out_b26000039_c0_s15_use_e0_exclude_c0_s15 = ({{8{1'b0}}, mem_ld_k38_p4_w8u} << 8);
assign direct_out_b26000039_c0_s16_use_e0_exclude_c0_s16 = ({{24{1'b0}}, mem_ld_k37_p0_w8u} | {{16{1'b0}}, direct_out_b26000039_c0_s15_use_e0_exclude_c0_s15});
assign direct_out_b26000039_c0_s17_use_e0_exclude_c0_s17 = ({{16{1'b0}}, mem_ld_k39_p4_w8u} << 16);
assign direct_out_b26000039_c0_s19_use_e0_exclude_c0_s19 = ({{24{1'b0}}, mem_ld_k40_p4_w8u} << 24);
wire [2:0] direct_out_b26000040_c0_s0_use_e0_exclude_c0_s0 = (arch_r4866 ? 3'd6 : 3'd5);
assign direct_out_b26000040_c0_s1_use_e0_exclude_c0_s1 = (arch_r4868 ? 3'd7 : direct_out_b26000040_c0_s0_use_e0_exclude_c0_s0);
wire [7:0] direct_out_b26000040_c0_s2_use_e0_exclude_c0_s2 = (arch_r4869 | 8'd4);
wire [7:0] direct_out_b26000040_c0_s4_use_e0_exclude_c0_s4 = (arch_r4869 | 8'd5);
wire [7:0] direct_out_b26000040_c0_s6_use_e0_exclude_c0_s6 = (arch_r4869 | 8'd6);
wire [7:0] direct_out_b26000040_c0_s8_use_e0_exclude_c0_s8 = (arch_r4869 | 8'd7);
assign direct_out_b26000046_c0_s2_use_e0_exclude_c0_s2 = arch_r4892;
assign direct_out_b26000046_c0_s3_use_e0_exclude_c0_s3 = arch_r4895;
assign direct_out_b26000046_c0_s4_use_e0_exclude_c0_s4 = arch_r4900;
assign direct_out_b26000046_c0_s5_use_e0_exclude_c0_s5 = arch_r4905;
assign blk26000046_c0_branch_use_e0 = (!stream_capture_b46_c0_p20_offer_credit);
assign blk26000047_c0_branch_use_e0 = ($unsigned({{29{1'b0}}, arch_r4176}) == $unsigned(32'd6));
assign blk26000048_c0_branch_use_e0 = ($unsigned({{29{1'b0}}, arch_r4176}) != $unsigned(32'd5));
assign blk26000055_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4184}) == $unsigned(32'd2));
assign initial_r4181_read = (blk26000054_r0_first ? arch_r4109 : arch_r4181);
assign initial_r4180_read = (blk26000054_r0_first ? arch_r4110 : arch_r4180);
assign initial_r4179_read = (blk26000054_r0_first ? 1'd0 : arch_r4179);
wire initial_r4182_read = (blk26000054_r0_first ? 1'd0 : arch_r4182);
assign initial_r4183_read = (blk26000056_r0_first ? initial_r4182_read : arch_r4183);
assign direct_out_b26000056_c0_s5_use_e0_exclude_c0_s5 = (bank_37_p0_rdata & 8'd255);
wire [6:0] direct_out_b26000057_c0_s0_use_e0_exclude_c0_s0 = (arch_r4947 + 7'd12);
wire [6:0] direct_out_b26000057_c0_s3_use_e0_exclude_c0_s3 = (arch_r4947 + 7'd13);
wire [15:0] direct_out_b26000057_c0_s6_use_e0_exclude_c0_s6 = ({{8{1'b0}}, mem_ld_k42_p1_w8u} << 8);
assign direct_out_b26000057_c0_s7_use_e0_exclude_c0_s7 = ({{24{1'b0}}, mem_ld_k41_p1_w8u} | {{16{1'b0}}, direct_out_b26000057_c0_s6_use_e0_exclude_c0_s6});
wire [6:0] direct_out_b26000057_c0_s8_use_e0_exclude_c0_s8 = (arch_r4947 + 7'd14);
assign direct_out_b26000057_c0_s11_use_e0_exclude_c0_s11 = ({{16{1'b0}}, mem_ld_k43_p1_w8u} << 16);
wire [6:0] direct_out_b26000057_c0_s13_use_e0_exclude_c0_s13 = (arch_r4947 + 7'd15);
assign direct_out_b26000057_c0_s16_use_e0_exclude_c0_s16 = ({{24{1'b0}}, mem_ld_k44_p1_w8u} << 24);
assign direct_out_b26000057_c0_s18_use_e0_exclude_c0_s18 = (arch_r4177 - direct_out_b26000057_c0_s17_use_e0_exclude_c0_s17);
assign direct_out_b26000060_c0_s0_use_e0_exclude_c0_s0 = arch_r4178;
assign blk26000060_c0_branch_1t_use_e0 = ($unsigned({{31{1'b0}}, arch_r4187}) != $unsigned(32'd1));
assign blk26000060_c0_branch_1f_use_e0 = ($unsigned({{31{1'b0}}, arch_r4187}) == $unsigned(32'd1));
assign direct_out_b26000063_c0_s0_use_e0_exclude_c0_s0 = (!arch_r4187);
assign direct_out_b26000063_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{29{1'b0}}, arch_r4164}) == $unsigned(32'd4));
wire [6:0] direct_out_b26000064_c0_s1_use_e0_exclude_c0_s1 = (arch_r4947 | 7'd16);
wire [6:0] direct_out_b26000064_c0_s4_use_e0_exclude_c0_s4 = (arch_r4947 | 7'd17);
wire [15:0] direct_out_b26000064_c0_s7_use_e0_exclude_c0_s7 = ({{8{1'b0}}, mem_ld_k38_p6_w8u} << 8);
assign direct_out_b26000064_c0_s8_use_e0_exclude_c0_s8 = ({{24{1'b0}}, mem_ld_k37_p0_w8u} | {{16{1'b0}}, direct_out_b26000064_c0_s7_use_e0_exclude_c0_s7});
wire [6:0] direct_out_b26000064_c0_s9_use_e0_exclude_c0_s9 = (arch_r4947 | 7'd18);
assign direct_out_b26000064_c0_s12_use_e0_exclude_c0_s12 = ({{16{1'b0}}, mem_ld_k39_p6_w8u} << 16);
wire [6:0] direct_out_b26000064_c0_s14_use_e0_exclude_c0_s14 = (arch_r4947 | 7'd19);
assign direct_out_b26000064_c0_s17_use_e0_exclude_c0_s17 = ({{24{1'b0}}, mem_ld_k40_p6_w8u} << 24);
assign blk26000065_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4184}) == $unsigned(32'd2));
assign direct_out_b26000066_c0_s0_use_e0_exclude_c0_s0 = ({{2{1'b0}}, arch_r4193} << 2);
assign direct_out_b26000066_c0_s5_use_e0_exclude_c0_s5 = ($unsigned({{30{1'b0}}, arch_r4193}) == $unsigned(32'd1));
assign direct_out_b26000066_c0_s7_use_e0_exclude_c0_s7 = ($unsigned({{30{1'b0}}, arch_r4193}) == $unsigned(32'd2));
assign direct_out_b26000071_c0_s0_use_e0_exclude_c0_s0 = arch_r5024;
assign direct_out_b26000071_c0_s2_use_e0_exclude_c0_s2 = arch_r5021;
assign direct_out_b26000071_c0_s4_use_e0_exclude_c0_s4 = arch_r5029;
assign direct_out_b26000071_c0_s7_use_e0_exclude_c0_s7 = arch_r5034;
assign direct_out_b26000071_c0_s10_use_e0_exclude_c0_s10 = arch_r5059;
assign direct_out_b26000071_c0_s12_use_e0_exclude_c0_s12 = arch_r5056;
assign direct_out_b26000071_c0_s14_use_e0_exclude_c0_s14 = arch_r5064;
assign direct_out_b26000071_c0_s17_use_e0_exclude_c0_s17 = arch_r5069;
assign direct_out_b26000071_c0_s20_use_e0_exclude_c0_s20 = ({{1{1'b0}}, arch_r4193} << 1);
assign direct_out_b26000072_c0_s0_use_e0_exclude_c0_s0 = ($unsigned(arch_r4198) == $unsigned(32'd1));
assign direct_out_b26000072_c0_s2_use_e0_exclude_c0_s2 = ($unsigned(arch_r4198) == $unsigned(32'd2));
assign direct_out_b26000072_c0_s4_use_e0_exclude_c0_s4 = ($unsigned(arch_r4198) == $unsigned(32'd3));
assign direct_out_b26000072_c0_s6_use_e0_exclude_c0_s6 = ($unsigned(arch_r4198) == $unsigned(32'd4));
assign direct_out_b26000072_c0_s8_use_e0_exclude_c0_s8 = ($unsigned(arch_r4198) == $unsigned(32'd5));
assign blk26000076_c0_branch_use_e0 = ($unsigned({{28{1'b0}}, arch_r5088}) == $unsigned(32'd11));
assign blk26000076_c0_branch_0f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5088}) != $unsigned(32'd11));
assign blk26000076_c0_branch_1t_use_e0 = ($unsigned({{28{1'b0}}, arch_r5088}) == $unsigned(32'd12));
assign blk26000076_c0_branch_1f_use_e0 = ($unsigned({{28{1'b0}}, arch_r5088}) != $unsigned(32'd12));
assign direct_out_b26000091_c0_s0_use_e0_exclude_c0_s0 = arch_r5038;
assign direct_out_b26000091_c0_s1_use_e0_exclude_c0_s1 = arch_r5041;
assign direct_out_b26000091_c0_s4_use_e0_exclude_c0_s4 = arch_r5046;
assign direct_out_b26000091_c0_s7_use_e0_exclude_c0_s7 = arch_r5051;
wire [7:0] direct_out_b26000091_c0_s10_use_e0_exclude_c0_s10 = (arch_r5019 + 8'd28);
wire [7:0] direct_out_b26000091_c0_s13_use_e0_exclude_c0_s13 = (arch_r5019 + 8'd29);
wire [15:0] direct_out_b26000091_c0_s16_use_e0_exclude_c0_s16 = ({{8{1'b0}}, mem_ld_k42_p4_w8u} << 8);
assign direct_out_b26000091_c0_s17_use_e0_exclude_c0_s17 = ({{24{1'b0}}, mem_ld_k41_p4_w8u} | {{16{1'b0}}, direct_out_b26000091_c0_s16_use_e0_exclude_c0_s16});
wire [7:0] direct_out_b26000091_c0_s18_use_e0_exclude_c0_s18 = (arch_r5019 + 8'd30);
assign direct_out_b26000091_c0_s21_use_e0_exclude_c0_s21 = ({{16{1'b0}}, mem_ld_k43_p4_w8u} << 16);
wire [7:0] direct_out_b26000091_c0_s23_use_e0_exclude_c0_s23 = (arch_r5019 + 8'd31);
assign direct_out_b26000091_c0_s26_use_e0_exclude_c0_s26 = ({{24{1'b0}}, mem_ld_k44_p4_w8u} << 24);
wire [7:0] direct_out_b26000091_c0_s28_use_e0_exclude_c0_s28 = (arch_r5019 | 8'd32);
wire [7:0] direct_out_b26000091_c0_s31_use_e0_exclude_c0_s31 = (arch_r5019 | 8'd33);
wire [15:0] direct_out_b26000091_c0_s34_use_e0_exclude_c0_s34 = ({{8{1'b0}}, mem_ld_k38_p8_w8u} << 8);
assign direct_out_b26000091_c0_s35_use_e0_exclude_c0_s35 = ({{24{1'b0}}, mem_ld_k37_p0_w8u} | {{16{1'b0}}, direct_out_b26000091_c0_s34_use_e0_exclude_c0_s34});
wire [7:0] direct_out_b26000091_c0_s36_use_e0_exclude_c0_s36 = (arch_r5019 | 8'd34);
assign direct_out_b26000091_c0_s39_use_e0_exclude_c0_s39 = ({{16{1'b0}}, mem_ld_k39_p8_w8u} << 16);
wire [7:0] direct_out_b26000091_c0_s41_use_e0_exclude_c0_s41 = (arch_r5019 | 8'd35);
assign direct_out_b26000091_c0_s44_use_e0_exclude_c0_s44 = ({{24{1'b0}}, mem_ld_k40_p8_w8u} << 24);
wire [7:0] direct_out_b26000091_c0_s46_use_e0_exclude_c0_s46 = (arch_r5019 | 8'd36);
wire [7:0] direct_out_b26000091_c0_s49_use_e0_exclude_c0_s49 = (arch_r5019 | 8'd37);
wire [15:0] direct_out_b26000091_c0_s52_use_e0_exclude_c0_s52 = ({{8{1'b0}}, mem_ld_k42_p5_w8u} << 8);
assign direct_out_b26000091_c0_s53_use_e0_exclude_c0_s53 = ({{24{1'b0}}, mem_ld_k41_p5_w8u} | {{16{1'b0}}, direct_out_b26000091_c0_s52_use_e0_exclude_c0_s52});
wire [7:0] direct_out_b26000091_c0_s54_use_e0_exclude_c0_s54 = (arch_r5019 | 8'd38);
assign direct_out_b26000091_c0_s57_use_e0_exclude_c0_s57 = ({{16{1'b0}}, mem_ld_k43_p5_w8u} << 16);
wire [7:0] direct_out_b26000091_c0_s59_use_e0_exclude_c0_s59 = (arch_r5019 | 8'd39);
assign direct_out_b26000091_c0_s62_use_e0_exclude_c0_s62 = ({{24{1'b0}}, mem_ld_k44_p5_w8u} << 24);
wire [7:0] direct_out_b26000091_c0_s64_use_e0_exclude_c0_s64 = (arch_r5019 + 8'd40);
wire [7:0] direct_out_b26000091_c0_s67_use_e0_exclude_c0_s67 = (arch_r5019 + 8'd41);
wire [15:0] direct_out_b26000091_c0_s70_use_e0_exclude_c0_s70 = ({{8{1'b0}}, mem_ld_k38_p9_w8u} << 8);
assign direct_out_b26000091_c0_s71_use_e0_exclude_c0_s71 = ({{24{1'b0}}, mem_ld_k37_p1_w8u} | {{16{1'b0}}, direct_out_b26000091_c0_s70_use_e0_exclude_c0_s70});
wire [7:0] direct_out_b26000091_c0_s72_use_e0_exclude_c0_s72 = (arch_r5019 + 8'd42);
assign direct_out_b26000091_c0_s75_use_e0_exclude_c0_s75 = ({{16{1'b0}}, mem_ld_k39_p9_w8u} << 16);
wire [7:0] direct_out_b26000091_c0_s77_use_e0_exclude_c0_s77 = (arch_r5019 + 8'd43);
assign direct_out_b26000091_c0_s80_use_e0_exclude_c0_s80 = ({{24{1'b0}}, mem_ld_k40_p9_w8u} << 24);
wire [7:0] direct_out_b26000091_c0_s82_use_e0_exclude_c0_s82 = (arch_r5019 + 8'd44);
wire [7:0] direct_out_b26000091_c0_s85_use_e0_exclude_c0_s85 = (arch_r5019 + 8'd45);
wire [15:0] direct_out_b26000091_c0_s88_use_e0_exclude_c0_s88 = ({{8{1'b0}}, mem_ld_k42_p6_w8u} << 8);
assign direct_out_b26000091_c0_s89_use_e0_exclude_c0_s89 = ({{24{1'b0}}, mem_ld_k41_p6_w8u} | {{16{1'b0}}, direct_out_b26000091_c0_s88_use_e0_exclude_c0_s88});
wire [7:0] direct_out_b26000091_c0_s90_use_e0_exclude_c0_s90 = (arch_r5019 + 8'd46);
assign direct_out_b26000091_c0_s93_use_e0_exclude_c0_s93 = ({{16{1'b0}}, mem_ld_k43_p6_w8u} << 16);
wire [7:0] direct_out_b26000091_c0_s95_use_e0_exclude_c0_s95 = (arch_r5019 + 8'd47);
assign direct_out_b26000091_c0_s98_use_e0_exclude_c0_s98 = ({{24{1'b0}}, mem_ld_k44_p6_w8u} << 24);
wire [7:0] direct_out_b26000091_c0_s100_use_e0_exclude_c0_s100 = (arch_r5019 + 8'd48);
wire [7:0] direct_out_b26000091_c0_s103_use_e0_exclude_c0_s103 = (arch_r5019 + 8'd49);
wire [15:0] direct_out_b26000091_c0_s106_use_e0_exclude_c0_s106 = ({{8{1'b0}}, mem_ld_k38_p10_w8u} << 8);
assign direct_out_b26000091_c0_s107_use_e0_exclude_c0_s107 = ({{24{1'b0}}, mem_ld_k37_p2_w8u} | {{16{1'b0}}, direct_out_b26000091_c0_s106_use_e0_exclude_c0_s106});
wire [7:0] direct_out_b26000091_c0_s108_use_e0_exclude_c0_s108 = (arch_r5019 + 8'd50);
assign direct_out_b26000091_c0_s111_use_e0_exclude_c0_s111 = ({{16{1'b0}}, mem_ld_k39_p10_w8u} << 16);
wire [7:0] direct_out_b26000091_c0_s113_use_e0_exclude_c0_s113 = (arch_r5019 + 8'd51);
assign direct_out_b26000091_c0_s116_use_e0_exclude_c0_s116 = ({{24{1'b0}}, mem_ld_k40_p10_w8u} << 24);
wire [7:0] direct_out_b26000091_c0_s118_use_e0_exclude_c0_s118 = (arch_r5019 + 8'd52);
wire [7:0] direct_out_b26000091_c0_s121_use_e0_exclude_c0_s121 = (arch_r5019 + 8'd53);
wire [15:0] direct_out_b26000091_c0_s124_use_e0_exclude_c0_s124 = ({{8{1'b0}}, mem_ld_k42_p7_w8u} << 8);
assign direct_out_b26000091_c0_s125_use_e0_exclude_c0_s125 = ({{24{1'b0}}, mem_ld_k41_p7_w8u} | {{16{1'b0}}, direct_out_b26000091_c0_s124_use_e0_exclude_c0_s124});
wire [7:0] direct_out_b26000091_c0_s126_use_e0_exclude_c0_s126 = (arch_r5019 + 8'd54);
assign direct_out_b26000091_c0_s129_use_e0_exclude_c0_s129 = ({{16{1'b0}}, mem_ld_k43_p7_w8u} << 16);
wire [7:0] direct_out_b26000091_c0_s131_use_e0_exclude_c0_s131 = (arch_r5019 + 8'd55);
assign direct_out_b26000091_c0_s134_use_e0_exclude_c0_s134 = ({{24{1'b0}}, mem_ld_k44_p7_w8u} << 24);
wire [7:0] direct_out_b26000091_c0_s136_use_e0_exclude_c0_s136 = (arch_r5019 + 8'd56);
wire [7:0] direct_out_b26000091_c0_s139_use_e0_exclude_c0_s139 = (arch_r5019 + 8'd57);
wire [15:0] direct_out_b26000091_c0_s142_use_e0_exclude_c0_s142 = ({{8{1'b0}}, mem_ld_k38_p11_w8u} << 8);
assign direct_out_b26000091_c0_s143_use_e0_exclude_c0_s143 = ({{24{1'b0}}, mem_ld_k37_p3_w8u} | {{16{1'b0}}, direct_out_b26000091_c0_s142_use_e0_exclude_c0_s142});
wire [7:0] direct_out_b26000091_c0_s144_use_e0_exclude_c0_s144 = (arch_r5019 + 8'd58);
assign direct_out_b26000091_c0_s147_use_e0_exclude_c0_s147 = ({{16{1'b0}}, mem_ld_k39_p11_w8u} << 16);
wire [7:0] direct_out_b26000091_c0_s149_use_e0_exclude_c0_s149 = (arch_r5019 + 8'd59);
assign direct_out_b26000091_c0_s152_use_e0_exclude_c0_s152 = ({{24{1'b0}}, mem_ld_k40_p11_w8u} << 24);
assign direct_out_b26000091_c0_s154_use_e0_exclude_c0_s154 = arch_r4196[0];
wire direct_out_b26000094_c0_s0_use_e0_exclude_c0_s0 = (|{{30{1'b0}}, arch_r4116});
assign direct_out_b26000094_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b26000094_c0_s0_use_e0_exclude_c0_s0 | arch_r4254);
assign direct_out_b26000094_c0_s2_use_e0_exclude_c0_s2 = ($unsigned({{24{arch_r4660[7]}}, arch_r4660}) == $unsigned(32'd1));
wire direct_out_b26000095_c0_s0_use_e0_exclude_c0_s0 = (!(|{{30{1'b0}}, arch_r4116}));
assign direct_out_b26000095_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b26000095_c0_s0_use_e0_exclude_c0_s0 & arch_r4253);
assign blk26000097_c0_branch_use_e0 = (!stream_capture_b97_c0_p5_offer_credit);
assign direct_out_b26000099_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4214};
assign direct_out_b26000103_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4233};
assign direct_out_b26000106_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4233};
wire direct_out_b26000106_c0_s1_use_e0_exclude_c0_s1 = ($unsigned({{30{1'b0}}, arch_r4116}) != $unsigned(32'd1));
assign direct_out_b26000106_c0_s2_use_e0_exclude_c0_s2 = (direct_out_b26000106_c0_s1_use_e0_exclude_c0_s1 | arch_r4254);
wire direct_out_b26000107_c0_s0_use_e0_exclude_c0_s0 = ($unsigned({{30{1'b0}}, arch_r4116}) == $unsigned(32'd1));
assign direct_out_b26000107_c0_s1_use_e0_exclude_c0_s1 = (direct_out_b26000107_c0_s0_use_e0_exclude_c0_s0 & arch_r4253);
assign blk26000109_c0_branch_use_e0 = (!stream_capture_b109_c0_p6_offer_credit);
assign direct_out_b26000111_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4233};
assign blk26000115_c0_branch_use_e0 = ($unsigned({{31{1'b0}}, arch_r4117}) == $unsigned(32'd1));
assign blk26000117_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4297}) == $unsigned(32'd1));
assign blk26000117_c0_branch_0f_use_e0 = ($unsigned({{30{1'b0}}, arch_r4297}) != $unsigned(32'd1));
assign blk26000117_c0_branch_1t_use_e0 = ($unsigned({{30{1'b0}}, arch_r4297}) == $unsigned(32'd2));
assign blk26000117_c0_branch_1f_use_e0 = ($unsigned({{30{1'b0}}, arch_r4297}) != $unsigned(32'd2));
assign direct_out_b26000119_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4108};
assign direct_out_b26000120_c0_s4_use_e0_exclude_c0_s4 = arch_r4282[7:0];
assign direct_out_b26000120_c0_s6_use_e0_exclude_c0_s6 = (arch_r4282 >> 8);
assign direct_out_b26000120_c0_s9_use_e0_exclude_c0_s9 = (arch_r4282 >> 16);
assign direct_out_b26000120_c0_s12_use_e0_exclude_c0_s12 = (arch_r4282 >> 24);
assign direct_out_b26000122_c0_s0_use_e0_exclude_c0_s0 = arch_r4282[7:0];
assign direct_out_b26000122_c0_s2_use_e0_exclude_c0_s2 = (arch_r4282 >> 8);
assign direct_out_b26000122_c0_s5_use_e0_exclude_c0_s5 = (arch_r4282 >> 16);
assign direct_out_b26000122_c0_s8_use_e0_exclude_c0_s8 = (arch_r4282 >> 24);
assign direct_out_b26000122_c0_s10_use_e0_exclude_c0_s10 = arch_r4283[7:0];
assign direct_out_b26000122_c0_s12_use_e0_exclude_c0_s12 = (arch_r4283 >> 8);
assign direct_out_b26000122_c0_s15_use_e0_exclude_c0_s15 = (arch_r4283 >> 16);
assign direct_out_b26000122_c0_s18_use_e0_exclude_c0_s18 = (arch_r4283 >> 24);
assign direct_out_b26000122_c0_s20_use_e0_exclude_c0_s20 = arch_r4284[7:0];
assign direct_out_b26000122_c0_s22_use_e0_exclude_c0_s22 = (arch_r4284 >> 8);
assign direct_out_b26000122_c0_s25_use_e0_exclude_c0_s25 = (arch_r4284 >> 16);
assign direct_out_b26000122_c0_s28_use_e0_exclude_c0_s28 = (arch_r4284 >> 24);
assign direct_out_b26000122_c0_s30_use_e0_exclude_c0_s30 = arch_r4285[7:0];
assign direct_out_b26000122_c0_s32_use_e0_exclude_c0_s32 = (arch_r4285 >> 8);
assign direct_out_b26000122_c0_s35_use_e0_exclude_c0_s35 = (arch_r4285 >> 16);
assign direct_out_b26000122_c0_s38_use_e0_exclude_c0_s38 = (arch_r4285 >> 24);
assign direct_out_b26000122_c0_s40_use_e0_exclude_c0_s40 = $unsigned($signed(arch_r4118) >>> 2);
assign direct_out_b26000122_c0_s51_use_e0_exclude_c0_s51 = arch_r4286[7:0];
assign direct_out_b26000122_c0_s53_use_e0_exclude_c0_s53 = (arch_r4286 >> 8);
assign direct_out_b26000122_c0_s56_use_e0_exclude_c0_s56 = (arch_r4286 >> 16);
assign direct_out_b26000122_c0_s59_use_e0_exclude_c0_s59 = (arch_r4286 >> 24);
assign direct_out_b26000122_c0_s61_use_e0_exclude_c0_s61 = arch_r4287[7:0];
assign direct_out_b26000122_c0_s63_use_e0_exclude_c0_s63 = (arch_r4287 >> 8);
assign direct_out_b26000122_c0_s66_use_e0_exclude_c0_s66 = (arch_r4287 >> 16);
assign direct_out_b26000122_c0_s69_use_e0_exclude_c0_s69 = (arch_r4287 >> 24);
assign direct_out_b26000122_c0_s71_use_e0_exclude_c0_s71 = arch_r4288[7:0];
assign direct_out_b26000122_c0_s73_use_e0_exclude_c0_s73 = (arch_r4288 >> 8);
assign direct_out_b26000122_c0_s76_use_e0_exclude_c0_s76 = (arch_r4288 >> 16);
assign direct_out_b26000122_c0_s79_use_e0_exclude_c0_s79 = (arch_r4288 >> 24);
assign direct_out_b26000122_c0_s81_use_e0_exclude_c0_s81 = arch_r4289[7:0];
assign direct_out_b26000122_c0_s83_use_e0_exclude_c0_s83 = (arch_r4289 >> 8);
assign direct_out_b26000122_c0_s86_use_e0_exclude_c0_s86 = (arch_r4289 >> 16);
assign direct_out_b26000122_c0_s89_use_e0_exclude_c0_s89 = (arch_r4289 >> 24);
assign direct_out_b26000122_c0_s91_use_e0_exclude_c0_s91 = arch_r4290[7:0];
assign direct_out_b26000122_c0_s93_use_e0_exclude_c0_s93 = (arch_r4290 >> 8);
assign direct_out_b26000122_c0_s96_use_e0_exclude_c0_s96 = (arch_r4290 >> 16);
assign direct_out_b26000122_c0_s99_use_e0_exclude_c0_s99 = (arch_r4290 >> 24);
assign direct_out_b26000122_c0_s101_use_e0_exclude_c0_s101 = arch_r4291[7:0];
assign direct_out_b26000122_c0_s103_use_e0_exclude_c0_s103 = (arch_r4291 >> 8);
assign direct_out_b26000122_c0_s106_use_e0_exclude_c0_s106 = (arch_r4291 >> 16);
assign direct_out_b26000122_c0_s109_use_e0_exclude_c0_s109 = (arch_r4291 >> 24);
assign direct_out_b26000122_c0_s111_use_e0_exclude_c0_s111 = arch_r4292[7:0];
assign direct_out_b26000122_c0_s113_use_e0_exclude_c0_s113 = (arch_r4292 >> 8);
assign direct_out_b26000122_c0_s116_use_e0_exclude_c0_s116 = (arch_r4292 >> 16);
assign direct_out_b26000122_c0_s119_use_e0_exclude_c0_s119 = (arch_r4292 >> 24);
assign direct_out_b26000122_c0_s121_use_e0_exclude_c0_s121 = arch_r4293[7:0];
assign direct_out_b26000122_c0_s123_use_e0_exclude_c0_s123 = (arch_r4293 >> 8);
assign direct_out_b26000122_c0_s126_use_e0_exclude_c0_s126 = (arch_r4293 >> 16);
assign direct_out_b26000122_c0_s129_use_e0_exclude_c0_s129 = (arch_r4293 >> 24);
assign direct_out_b26000122_c0_s131_use_e0_exclude_c0_s131 = arch_r4294[7:0];
assign direct_out_b26000122_c0_s133_use_e0_exclude_c0_s133 = (arch_r4294 >> 8);
assign direct_out_b26000122_c0_s136_use_e0_exclude_c0_s136 = (arch_r4294 >> 16);
assign direct_out_b26000122_c0_s139_use_e0_exclude_c0_s139 = (arch_r4294 >> 24);
assign direct_out_b26000122_c0_s141_use_e0_exclude_c0_s141 = (|arch_r4295);
wire [1:0] direct_out_b26000123_c2_s0_use_e2_exclude_c2_s0 = arch_r4215[1:0];
assign blk26000123_c2_branch_use_e2 = (!arch_r4422);
assign blk26000124_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4423}) == $unsigned(32'd1));
assign blk26000125_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4423}) != $unsigned(32'd2));
assign direct_out_b26000127_c0_s4_use_e0_exclude_c0_s4 = arch_r4408[7:0];
assign direct_out_b26000127_c0_s6_use_e0_exclude_c0_s6 = (arch_r4408 >> 8);
assign direct_out_b26000127_c0_s9_use_e0_exclude_c0_s9 = (arch_r4408 >> 16);
assign direct_out_b26000127_c0_s12_use_e0_exclude_c0_s12 = (arch_r4408 >> 24);
assign direct_out_b26000128_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4107};
assign direct_out_b26000129_c0_s0_use_e0_exclude_c0_s0 = arch_r4408[7:0];
assign direct_out_b26000129_c0_s2_use_e0_exclude_c0_s2 = (arch_r4408 >> 8);
assign direct_out_b26000129_c0_s5_use_e0_exclude_c0_s5 = (arch_r4408 >> 16);
assign direct_out_b26000129_c0_s8_use_e0_exclude_c0_s8 = (arch_r4408 >> 24);
assign direct_out_b26000129_c0_s10_use_e0_exclude_c0_s10 = arch_r4409[7:0];
assign direct_out_b26000129_c0_s12_use_e0_exclude_c0_s12 = (arch_r4409 >> 8);
assign direct_out_b26000129_c0_s15_use_e0_exclude_c0_s15 = (arch_r4409 >> 16);
assign direct_out_b26000129_c0_s18_use_e0_exclude_c0_s18 = (arch_r4409 >> 24);
assign direct_out_b26000129_c0_s20_use_e0_exclude_c0_s20 = arch_r4410[7:0];
assign direct_out_b26000129_c0_s22_use_e0_exclude_c0_s22 = (arch_r4410 >> 8);
assign direct_out_b26000129_c0_s25_use_e0_exclude_c0_s25 = (arch_r4410 >> 16);
assign direct_out_b26000129_c0_s28_use_e0_exclude_c0_s28 = (arch_r4410 >> 24);
assign direct_out_b26000129_c0_s30_use_e0_exclude_c0_s30 = arch_r4411[7:0];
assign direct_out_b26000129_c0_s32_use_e0_exclude_c0_s32 = (arch_r4411 >> 8);
assign direct_out_b26000129_c0_s35_use_e0_exclude_c0_s35 = (arch_r4411 >> 16);
assign direct_out_b26000129_c0_s38_use_e0_exclude_c0_s38 = (arch_r4411 >> 24);
assign direct_out_b26000129_c0_s40_use_e0_exclude_c0_s40 = $unsigned($signed(arch_r4215) >>> 2);
assign direct_out_b26000129_c0_s51_use_e0_exclude_c0_s51 = arch_r4412[7:0];
assign direct_out_b26000129_c0_s53_use_e0_exclude_c0_s53 = (arch_r4412 >> 8);
assign direct_out_b26000129_c0_s56_use_e0_exclude_c0_s56 = (arch_r4412 >> 16);
assign direct_out_b26000129_c0_s59_use_e0_exclude_c0_s59 = (arch_r4412 >> 24);
assign direct_out_b26000129_c0_s61_use_e0_exclude_c0_s61 = arch_r4413[7:0];
assign direct_out_b26000129_c0_s63_use_e0_exclude_c0_s63 = (arch_r4413 >> 8);
assign direct_out_b26000129_c0_s66_use_e0_exclude_c0_s66 = (arch_r4413 >> 16);
assign direct_out_b26000129_c0_s69_use_e0_exclude_c0_s69 = (arch_r4413 >> 24);
assign direct_out_b26000129_c0_s71_use_e0_exclude_c0_s71 = arch_r4414[7:0];
assign direct_out_b26000129_c0_s73_use_e0_exclude_c0_s73 = (arch_r4414 >> 8);
assign direct_out_b26000129_c0_s76_use_e0_exclude_c0_s76 = (arch_r4414 >> 16);
assign direct_out_b26000129_c0_s79_use_e0_exclude_c0_s79 = (arch_r4414 >> 24);
assign direct_out_b26000129_c0_s81_use_e0_exclude_c0_s81 = arch_r4415[7:0];
assign direct_out_b26000129_c0_s83_use_e0_exclude_c0_s83 = (arch_r4415 >> 8);
assign direct_out_b26000129_c0_s86_use_e0_exclude_c0_s86 = (arch_r4415 >> 16);
assign direct_out_b26000129_c0_s89_use_e0_exclude_c0_s89 = (arch_r4415 >> 24);
assign direct_out_b26000129_c0_s91_use_e0_exclude_c0_s91 = arch_r4416[7:0];
assign direct_out_b26000129_c0_s93_use_e0_exclude_c0_s93 = (arch_r4416 >> 8);
assign direct_out_b26000129_c0_s96_use_e0_exclude_c0_s96 = (arch_r4416 >> 16);
assign direct_out_b26000129_c0_s99_use_e0_exclude_c0_s99 = (arch_r4416 >> 24);
assign direct_out_b26000129_c0_s101_use_e0_exclude_c0_s101 = arch_r4417[7:0];
assign direct_out_b26000129_c0_s103_use_e0_exclude_c0_s103 = (arch_r4417 >> 8);
assign direct_out_b26000129_c0_s106_use_e0_exclude_c0_s106 = (arch_r4417 >> 16);
assign direct_out_b26000129_c0_s109_use_e0_exclude_c0_s109 = (arch_r4417 >> 24);
assign direct_out_b26000129_c0_s111_use_e0_exclude_c0_s111 = arch_r4418[7:0];
assign direct_out_b26000129_c0_s113_use_e0_exclude_c0_s113 = (arch_r4418 >> 8);
assign direct_out_b26000129_c0_s116_use_e0_exclude_c0_s116 = (arch_r4418 >> 16);
assign direct_out_b26000129_c0_s119_use_e0_exclude_c0_s119 = (arch_r4418 >> 24);
assign direct_out_b26000129_c0_s121_use_e0_exclude_c0_s121 = arch_r4419[7:0];
assign direct_out_b26000129_c0_s123_use_e0_exclude_c0_s123 = (arch_r4419 >> 8);
assign direct_out_b26000129_c0_s126_use_e0_exclude_c0_s126 = (arch_r4419 >> 16);
assign direct_out_b26000129_c0_s129_use_e0_exclude_c0_s129 = (arch_r4419 >> 24);
assign direct_out_b26000129_c0_s131_use_e0_exclude_c0_s131 = arch_r4420[7:0];
assign direct_out_b26000129_c0_s133_use_e0_exclude_c0_s133 = (arch_r4420 >> 8);
assign direct_out_b26000129_c0_s136_use_e0_exclude_c0_s136 = (arch_r4420 >> 16);
assign direct_out_b26000129_c0_s139_use_e0_exclude_c0_s139 = (arch_r4420 >> 24);
assign direct_out_b26000129_c0_s141_use_e0_exclude_c0_s141 = (|arch_r4421);
wire [1:0] direct_out_b26000130_c2_s0_use_e2_exclude_c2_s0 = arch_r4234[1:0];
assign blk26000130_c2_branch_use_e2 = (!arch_r4548);
assign blk26000131_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4549}) == $unsigned(32'd1));
assign blk26000132_c0_branch_use_e0 = ($unsigned({{30{1'b0}}, arch_r4549}) != $unsigned(32'd2));
assign direct_out_b26000134_c0_s4_use_e0_exclude_c0_s4 = arch_r4534[7:0];
assign direct_out_b26000134_c0_s6_use_e0_exclude_c0_s6 = (arch_r4534 >> 8);
assign direct_out_b26000134_c0_s9_use_e0_exclude_c0_s9 = (arch_r4534 >> 16);
assign direct_out_b26000134_c0_s12_use_e0_exclude_c0_s12 = (arch_r4534 >> 24);
assign direct_out_b26000135_c0_s0_use_e0_exclude_c0_s0 = {{7{arch_r4106}}, arch_r4106};
assign direct_out_b26000136_c0_s0_use_e0_exclude_c0_s0 = arch_r4534[7:0];
assign direct_out_b26000136_c0_s2_use_e0_exclude_c0_s2 = (arch_r4534 >> 8);
assign direct_out_b26000136_c0_s5_use_e0_exclude_c0_s5 = (arch_r4534 >> 16);
assign direct_out_b26000136_c0_s8_use_e0_exclude_c0_s8 = (arch_r4534 >> 24);
assign direct_out_b26000136_c0_s10_use_e0_exclude_c0_s10 = arch_r4535[7:0];
assign direct_out_b26000136_c0_s12_use_e0_exclude_c0_s12 = (arch_r4535 >> 8);
assign direct_out_b26000136_c0_s15_use_e0_exclude_c0_s15 = (arch_r4535 >> 16);
assign direct_out_b26000136_c0_s18_use_e0_exclude_c0_s18 = (arch_r4535 >> 24);
assign direct_out_b26000136_c0_s20_use_e0_exclude_c0_s20 = arch_r4536[7:0];
assign direct_out_b26000136_c0_s22_use_e0_exclude_c0_s22 = (arch_r4536 >> 8);
assign direct_out_b26000136_c0_s25_use_e0_exclude_c0_s25 = (arch_r4536 >> 16);
assign direct_out_b26000136_c0_s28_use_e0_exclude_c0_s28 = (arch_r4536 >> 24);
assign direct_out_b26000136_c0_s30_use_e0_exclude_c0_s30 = arch_r4537[7:0];
assign direct_out_b26000136_c0_s32_use_e0_exclude_c0_s32 = (arch_r4537 >> 8);
assign direct_out_b26000136_c0_s35_use_e0_exclude_c0_s35 = (arch_r4537 >> 16);
assign direct_out_b26000136_c0_s38_use_e0_exclude_c0_s38 = (arch_r4537 >> 24);
assign direct_out_b26000136_c0_s40_use_e0_exclude_c0_s40 = $unsigned($signed(arch_r4234) >>> 2);
assign direct_out_b26000136_c0_s51_use_e0_exclude_c0_s51 = arch_r4538[7:0];
assign direct_out_b26000136_c0_s53_use_e0_exclude_c0_s53 = (arch_r4538 >> 8);
assign direct_out_b26000136_c0_s56_use_e0_exclude_c0_s56 = (arch_r4538 >> 16);
assign direct_out_b26000136_c0_s59_use_e0_exclude_c0_s59 = (arch_r4538 >> 24);
assign direct_out_b26000136_c0_s61_use_e0_exclude_c0_s61 = arch_r4539[7:0];
assign direct_out_b26000136_c0_s63_use_e0_exclude_c0_s63 = (arch_r4539 >> 8);
assign direct_out_b26000136_c0_s66_use_e0_exclude_c0_s66 = (arch_r4539 >> 16);
assign direct_out_b26000136_c0_s69_use_e0_exclude_c0_s69 = (arch_r4539 >> 24);
assign direct_out_b26000136_c0_s71_use_e0_exclude_c0_s71 = arch_r4540[7:0];
assign direct_out_b26000136_c0_s73_use_e0_exclude_c0_s73 = (arch_r4540 >> 8);
assign direct_out_b26000136_c0_s76_use_e0_exclude_c0_s76 = (arch_r4540 >> 16);
assign direct_out_b26000136_c0_s79_use_e0_exclude_c0_s79 = (arch_r4540 >> 24);
assign direct_out_b26000136_c0_s81_use_e0_exclude_c0_s81 = arch_r4541[7:0];
assign direct_out_b26000136_c0_s83_use_e0_exclude_c0_s83 = (arch_r4541 >> 8);
assign direct_out_b26000136_c0_s86_use_e0_exclude_c0_s86 = (arch_r4541 >> 16);
assign direct_out_b26000136_c0_s89_use_e0_exclude_c0_s89 = (arch_r4541 >> 24);
assign direct_out_b26000136_c0_s91_use_e0_exclude_c0_s91 = arch_r4542[7:0];
assign direct_out_b26000136_c0_s93_use_e0_exclude_c0_s93 = (arch_r4542 >> 8);
assign direct_out_b26000136_c0_s96_use_e0_exclude_c0_s96 = (arch_r4542 >> 16);
assign direct_out_b26000136_c0_s99_use_e0_exclude_c0_s99 = (arch_r4542 >> 24);
assign direct_out_b26000136_c0_s101_use_e0_exclude_c0_s101 = arch_r4543[7:0];
assign direct_out_b26000136_c0_s103_use_e0_exclude_c0_s103 = (arch_r4543 >> 8);
assign direct_out_b26000136_c0_s106_use_e0_exclude_c0_s106 = (arch_r4543 >> 16);
assign direct_out_b26000136_c0_s109_use_e0_exclude_c0_s109 = (arch_r4543 >> 24);
assign direct_out_b26000136_c0_s111_use_e0_exclude_c0_s111 = arch_r4544[7:0];
assign direct_out_b26000136_c0_s113_use_e0_exclude_c0_s113 = (arch_r4544 >> 8);
assign direct_out_b26000136_c0_s116_use_e0_exclude_c0_s116 = (arch_r4544 >> 16);
assign direct_out_b26000136_c0_s119_use_e0_exclude_c0_s119 = (arch_r4544 >> 24);
assign direct_out_b26000136_c0_s121_use_e0_exclude_c0_s121 = arch_r4545[7:0];
assign direct_out_b26000136_c0_s123_use_e0_exclude_c0_s123 = (arch_r4545 >> 8);
assign direct_out_b26000136_c0_s126_use_e0_exclude_c0_s126 = (arch_r4545 >> 16);
assign direct_out_b26000136_c0_s129_use_e0_exclude_c0_s129 = (arch_r4545 >> 24);
assign direct_out_b26000136_c0_s131_use_e0_exclude_c0_s131 = arch_r4546[7:0];
assign direct_out_b26000136_c0_s133_use_e0_exclude_c0_s133 = (arch_r4546 >> 8);
assign direct_out_b26000136_c0_s136_use_e0_exclude_c0_s136 = (arch_r4546 >> 16);
assign direct_out_b26000136_c0_s139_use_e0_exclude_c0_s139 = (arch_r4546 >> 24);
assign direct_out_b26000136_c0_s141_use_e0_exclude_c0_s141 = (|arch_r4547);
assign direct_out_b26000137_c0_s0_use_e0_exclude_c0_s0 = {{6{1'b0}}, arch_r4214};
assign direct_out_b26000137_c0_s2_use_e0_exclude_c0_s2 = arch_r4117;
assign blk26000008_r0_take_0 = (blk26000008_r0_c1_active & stream_capture_b8_c1_p17_present);
assign blk26000008_r0_take_1 = (blk26000008_r0_c1_active & (!stream_capture_b8_c1_p17_present));
assign blk26000015_r0_take_0 = (blk26000015_r0_c1_active & stream_capture_b15_c1_p19_present);
assign blk26000015_r0_take_1 = (blk26000015_r0_c1_active & (!stream_capture_b15_c1_p19_present));
wire blk26000017_r0_take_0 = ((blk26000017_r0_live & stream_capture_b17_c0_p20_offer_credit) & blk26000017_c0_branch_1t_use_e0);
assign blk26000017_r0_take_1 = ((blk26000017_r0_live & stream_capture_b17_c0_p20_offer_credit) & blk26000017_c0_branch_1f_use_e0);
assign blk26000092_r0_take_0 = (blk26000092_r0_c1_active & stream_capture_b92_c1_p3_present);
assign blk26000092_r0_take_1 = (blk26000092_r0_c1_active & (!stream_capture_b92_c1_p3_present));
assign blk26000104_r0_take_0 = (blk26000104_r0_c1_active & stream_capture_b104_c1_p4_present);
assign blk26000104_r0_take_1 = (blk26000104_r0_c1_active & (!stream_capture_b104_c1_p4_present));
assign stream_capture_b1_c1_p0_take_r0 = (endpoint0_handshake & (!input_capture_p0_owner_q));
wire input_capture_p0_next_owner = (((!(input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake)))) & blk26000001_r0_c0_active) ? 1'd0 : input_capture_p0_owner_q);
assign stream_capture_b123_c1_p1_take_r0 = (endpoint1_handshake & (!input_capture_p1_owner_q));
wire input_capture_p1_next_owner = (((!(input_capture_p1_owner_q & (endpoint1_ready & (!endpoint1_handshake)))) & blk26000123_r0_c0_active) ? 1'd0 : input_capture_p1_owner_q);
assign stream_capture_b130_c1_p2_take_r0 = (endpoint2_handshake & (!input_capture_p2_owner_q));
wire input_capture_p2_next_owner = (((!(input_capture_p2_owner_q & (endpoint2_ready & (!endpoint2_handshake)))) & blk26000130_r0_c0_active) ? 1'd0 : input_capture_p2_owner_q);
assign stream_capture_b92_c1_p3_take_r0 = (endpoint3_handshake & (!input_capture_p3_owner_q));
wire input_capture_p3_next_owner = (((!(input_capture_p3_owner_q & (endpoint3_ready & (!endpoint3_handshake)))) & blk26000092_r0_c0_active) ? 1'd0 : input_capture_p3_owner_q);
assign stream_capture_b104_c1_p4_take_r0 = (endpoint4_handshake & (!input_capture_p4_owner_q));
wire input_capture_p4_next_owner = (((!(input_capture_p4_owner_q & (endpoint4_ready & (!endpoint4_handshake)))) & blk26000104_r0_c0_active) ? 1'd0 : input_capture_p4_owner_q);
assign stream_capture_b8_c1_p17_take_r0 = (endpoint17_handshake & (!input_capture_p17_owner_q));
wire input_capture_p17_next_owner = (((!(input_capture_p17_owner_q & (endpoint17_ready & (!endpoint17_handshake)))) & blk26000008_r0_c0_active) ? 1'd0 : input_capture_p17_owner_q);
assign stream_capture_b15_c1_p19_take_r0 = (endpoint19_handshake & (!input_capture_p19_owner_q));
wire input_capture_p19_next_owner = (((!(input_capture_p19_owner_q & (endpoint19_ready & (!endpoint19_handshake)))) & blk26000015_r0_c0_active) ? 1'd0 : input_capture_p19_owner_q);
assign stream_payload_b85_c0_p8_r0_f0 = {{7{1'b0}}, arch_r4104};
assign stream_payload_b86_c0_p9_r0_f0 = {{7{1'b0}}, arch_r4103};
assign stream_payload_b87_c0_p10_r0_f0 = {{7{1'b0}}, arch_r4102};
assign stream_payload_b88_c0_p11_r0_f0 = {{7{1'b0}}, arch_r4101};
assign stream_payload_b89_c0_p12_r0_f0 = {{7{1'b0}}, arch_r4100};
assign stream_payload_b90_c0_p13_r0_f0 = {{7{1'b0}}, arch_r4105};
assign stream_payload_b102_c0_p14_r0_f0 = {{7{1'b0}}, arch_r4096};
assign stream_payload_b114_c0_p15_r0_f0 = {{7{1'b0}}, arch_r4097};
assign stream_payload_b91_c0_p16_r0_f0 = arch_r4198;
assign stream_payload_b91_c0_p16_r0_f1 = arch_r4194;
assign stream_payload_b14_c0_p18_r0_f0 = {{7{1'b0}}, arch_r4098};
wire [7:0] stream_payload_b17_c0_p20_r0_f0 = arch_r4099;
assign stream_enqueue_p20_field0 = ((((blk26000017_r0_live & stream_capture_b17_c0_p20_offer_credit) ? stream_payload_b17_c0_p20_r0_f0 : 8'd0) | ((blk26000034_r0_live & stream_capture_b34_c0_p20_offer_credit) ? arch_r4158 : 8'd0)) | ((blk26000046_r0_live & stream_capture_b46_c0_p20_offer_credit) ? direct_out_b26000046_c0_s12_use_e0_exclude_c0_s12 : 8'd0));
always @(posedge clk) begin
    if (!rst_n) launch_seen_q <= 1'd0;
    else launch_seen_q <= (launch_seen_q | control_pin_launch_level);
    if (!rst_n) blk26000000_r0_token_q <= 1'd0;
    else blk26000000_r0_token_q <= ((blk26000000_r0_token_q & (!blk26000000_r0_live)) | (control_pin_launch_level & (!launch_seen_q)));
    if (!rst_n) blk26000001_r0_token_q <= 1'd0;
    else blk26000001_r0_token_q <= ((blk26000000_r0_live | blk26000080_r0_live) | (blk26000001_r0_token_q & (!(blk26000001_r0_take_0 | blk26000001_r0_take_1))));
    if (!rst_n) blk26000002_r0_token_q <= 1'd0;
    else blk26000002_r0_token_q <= ((blk26000107_r0_take_0 | blk26000115_r0_take_0) | (blk26000002_r0_token_q & (!(blk26000002_r0_take_0 | blk26000002_r0_take_1))));
    if (!rst_n) blk26000003_r0_token_q <= 1'd0;
    else blk26000003_r0_token_q <= (blk26000002_r0_take_1 | (blk26000003_r0_token_q & (!(blk26000003_r0_take_0 | blk26000003_r0_take_1))));
    if (!rst_n) blk26000004_r0_token_q <= 1'd0;
    else blk26000004_r0_token_q <= (blk26000003_r0_take_1 | (blk26000004_r0_token_q & (!(blk26000004_r0_take_0 | blk26000004_r0_take_1))));
    if (!rst_n) blk26000005_r0_token_q <= 1'd0;
    else blk26000005_r0_token_q <= (blk26000002_r0_take_0 | (blk26000005_r0_token_q & (!(blk26000005_r0_take_0 | blk26000005_r0_take_1))));
    if (!rst_n) blk26000006_r0_token_q <= 1'd0;
    else blk26000006_r0_token_q <= (blk26000005_r0_take_1 | (blk26000006_r0_token_q & (!(blk26000006_r0_take_0 | blk26000006_r0_take_1))));
    if (!rst_n) blk26000007_r0_token_q <= 1'd0;
    else blk26000007_r0_token_q <= (blk26000006_r0_take_1 | (blk26000007_r0_token_q & (!(blk26000007_r0_take_0 | blk26000007_r0_take_1))));
    if (!rst_n) blk26000008_r0_token_q <= 1'd0;
    else blk26000008_r0_token_q <= (blk26000003_r0_take_0 | (blk26000008_r0_token_q & (!(blk26000008_r0_take_0 | blk26000008_r0_take_1))));
    if (!rst_n) blk26000010_r0_token_q <= 1'd0;
    else blk26000010_r0_token_q <= ((blk26000004_r0_take_0 | blk26000008_r0_take_0) | (blk26000010_r0_token_q & (!(blk26000010_r0_take_0 | blk26000010_r0_take_1))));
    if (!rst_n) blk26000012_r0_token_q <= 1'd0;
    else blk26000012_r0_token_q <= (blk26000010_r0_take_0 | (blk26000012_r0_token_q & (!(blk26000012_r0_take_0 | blk26000012_r0_take_1))));
    if (!rst_n) blk26000014_r0_token_q <= 1'd0;
    else blk26000014_r0_token_q <= (blk26000012_r0_take_0 | (blk26000014_r0_token_q & (!blk26000014_r0_c0_commit)));
    if (!rst_n) blk26000015_r0_token_q <= 1'd0;
    else blk26000015_r0_token_q <= ((blk26000005_r0_take_0 | blk26000014_r0_c0_commit) | (blk26000015_r0_token_q & (!(blk26000015_r0_take_0 | blk26000015_r0_take_1))));
    if (!rst_n) blk26000017_r0_token_q <= 1'd0;
    else blk26000017_r0_token_q <= ((blk26000006_r0_take_0 | blk26000015_r0_take_0) | (blk26000017_r0_token_q & (!((blk26000017_r0_take_0 | blk26000017_r0_take_1) | blk26000017_r0_take_2))));
    if (!rst_n) blk26000020_r0_token_q <= 1'd0;
    else blk26000020_r0_token_q <= (blk26000017_r0_take_1 | (blk26000020_r0_token_q & (!blk26000020_r0_c1_active)));
    if (!rst_n) blk26000021_r0_token_q <= 1'd0;
    else blk26000021_r0_token_q <= ((blk26000007_r0_take_0 | blk26000020_r0_c1_active) | (blk26000021_r0_token_q & (!((blk26000021_r0_take_0 | blk26000021_r0_take_1) | blk26000021_r0_take_2))));
    if (!rst_n) blk26000023_r0_token_q <= 1'd0;
    else blk26000023_r0_token_q <= (blk26000021_r0_take_2 | (blk26000023_r0_token_q & (!blk26000023_r0_live)));
    if (!rst_n) blk26000024_r0_token_q <= 1'd0;
    else blk26000024_r0_token_q <= (blk26000021_r0_take_0 | (blk26000024_r0_token_q & (!blk26000024_r0_live)));
    if (!rst_n) blk26000025_r0_token_q <= 1'd0;
    else blk26000025_r0_token_q <= ((blk26000017_r0_take_0 | blk26000021_r0_take_1) | (blk26000025_r0_token_q & (!blk26000025_r0_live)));
    if (!rst_n) blk26000026_r0_token_q <= 1'd0;
    else blk26000026_r0_token_q <= (((blk26000023_r0_live | blk26000024_r0_live) | blk26000025_r0_live) | (blk26000026_r0_token_q & (!(blk26000026_r0_take_0 | blk26000026_r0_take_1))));
    if (!rst_n) blk26000028_r0_token_q <= 1'd0;
    else blk26000028_r0_token_q <= (blk26000026_r0_take_0 | (blk26000028_r0_token_q & (!blk26000028_r0_live)));
    if (!rst_n) blk26000029_r0_token_q <= 1'd0;
    else blk26000029_r0_token_q <= (((blk26000004_r0_take_1 | blk26000007_r0_take_1) | blk26000115_r0_take_1) | (blk26000029_r0_token_q & (!(blk26000029_r0_take_0 | blk26000029_r0_take_1))));
    if (!rst_n) blk26000030_r0_token_q <= 1'd0;
    else blk26000030_r0_token_q <= ((((((blk26000008_r0_take_1 | blk26000010_r0_take_1) | blk26000012_r0_take_1) | blk26000026_r0_take_1) | blk26000028_r0_live) | blk26000029_r0_take_1) | (blk26000030_r0_token_q & (!(blk26000030_r0_take_0 | blk26000030_r0_take_1))));
    if (!rst_n) blk26000033_r0_token_q <= 1'd0;
    else blk26000033_r0_token_q <= ((((((blk26000029_r0_take_0 | blk26000034_r0_live) | blk26000035_r0_take_0) | blk26000049_r0_c0_commit) | blk26000050_r0_c0_commit) | blk26000051_r0_c0_commit) | (blk26000033_r0_token_q & (!(blk26000033_r0_take_0 | blk26000033_r0_take_1))));
    if (!rst_n) blk26000034_r0_token_q <= 1'd0;
    else blk26000034_r0_token_q <= (blk26000030_r0_take_0 | (blk26000034_r0_token_q & (!blk26000034_r0_live)));
    if (!rst_n) blk26000035_r0_first_q <= 1'd1;
    else blk26000035_r0_first_q <= ((blk26000035_r0_first_q | blk26000030_r0_take_1) & (!((((blk26000039_r0_take_0 | blk26000042_r0_take_1) | blk26000043_r0_take_1) | blk26000045_r0_take_0) | blk26000046_r0_take_0)));
    if (!rst_n) blk26000035_r0_token_q <= 1'd0;
    else blk26000035_r0_token_q <= ((((((blk26000030_r0_take_1 | blk26000039_r0_take_0) | blk26000042_r0_take_1) | blk26000043_r0_take_1) | blk26000045_r0_take_0) | blk26000046_r0_take_0) | (blk26000035_r0_token_q & (!((blk26000035_r0_take_0 | blk26000035_r0_take_1) | blk26000035_r0_take_2))));
    if (!rst_n) blk26000038_r0_token_q <= 1'd0;
    else blk26000038_r0_token_q <= (blk26000035_r0_take_1 | (blk26000038_r0_token_q & (!blk26000038_r0_live)));
    if (!rst_n) blk26000039_r0_token_q <= 1'd0;
    else blk26000039_r0_token_q <= ((blk26000035_r0_take_2 | blk26000038_r0_live) | (blk26000039_r0_token_q & (!(blk26000039_r0_take_0 | blk26000039_r0_take_1))));
    if (!rst_n) blk26000040_r0_token_q <= 1'd0;
    else blk26000040_r0_token_q <= (blk26000039_r0_take_1 | (blk26000040_r0_token_q & (!((blk26000040_r0_take_0 | blk26000040_r0_take_1) | blk26000040_r0_take_2))));
    if (!rst_n) blk26000042_r0_token_q <= 1'd0;
    else blk26000042_r0_token_q <= (blk26000040_r0_take_2 | (blk26000042_r0_token_q & (!(blk26000042_r0_take_0 | blk26000042_r0_take_1))));
    if (!rst_n) blk26000043_r0_token_q <= 1'd0;
    else blk26000043_r0_token_q <= (blk26000040_r0_take_1 | (blk26000043_r0_token_q & (!(blk26000043_r0_take_0 | blk26000043_r0_take_1))));
    if (!rst_n) blk26000045_r0_token_q <= 1'd0;
    else blk26000045_r0_token_q <= (blk26000040_r0_take_0 | (blk26000045_r0_token_q & (!(blk26000045_r0_take_0 | blk26000045_r0_take_1))));
    if (!rst_n) blk26000046_r0_token_q <= 1'd0;
    else blk26000046_r0_token_q <= (((blk26000042_r0_take_0 | blk26000043_r0_take_0) | blk26000045_r0_take_1) | (blk26000046_r0_token_q & (!(blk26000046_r0_take_0 | blk26000046_r0_take_1))));
    if (!rst_n) blk26000047_r0_token_q <= 1'd0;
    else blk26000047_r0_token_q <= (blk26000046_r0_take_1 | (blk26000047_r0_token_q & (!(blk26000047_r0_take_0 | blk26000047_r0_take_1))));
    if (!rst_n) blk26000048_r0_token_q <= 1'd0;
    else blk26000048_r0_token_q <= (blk26000047_r0_take_1 | (blk26000048_r0_token_q & (!(blk26000048_r0_take_0 | blk26000048_r0_take_1))));
    if (!rst_n) blk26000049_r0_token_q <= 1'd0;
    else blk26000049_r0_token_q <= (blk26000048_r0_take_1 | (blk26000049_r0_token_q & (!blk26000049_r0_c0_commit)));
    if (!rst_n) blk26000050_r0_token_q <= 1'd0;
    else blk26000050_r0_token_q <= (blk26000047_r0_take_0 | (blk26000050_r0_token_q & (!blk26000050_r0_c0_commit)));
    if (!rst_n) blk26000051_r0_token_q <= 1'd0;
    else blk26000051_r0_token_q <= (blk26000048_r0_take_0 | (blk26000051_r0_token_q & (!blk26000051_r0_c0_commit)));
    if (!rst_n) blk26000052_r0_token_q <= 1'd0;
    else blk26000052_r0_token_q <= (blk26000033_r0_take_1 | (blk26000052_r0_token_q & (!(blk26000052_r0_take_0 | blk26000052_r0_take_1))));
    if (!rst_n) blk26000053_r0_token_q <= 1'd0;
    else blk26000053_r0_token_q <= (blk26000052_r0_take_1 | (blk26000053_r0_token_q & (!blk26000053_r0_live)));
    if (!rst_n) blk26000054_r0_first_q <= 1'd1;
    else blk26000054_r0_first_q <= ((blk26000054_r0_first_q | blk26000053_r0_live) & (!blk26000065_r0_take_1));
    if (!rst_n) blk26000054_r0_token_q <= 1'd0;
    else blk26000054_r0_token_q <= ((blk26000053_r0_live | blk26000065_r0_take_1) | (blk26000054_r0_token_q & (!blk26000054_r0_live)));
    if (!rst_n) blk26000055_r0_token_q <= 1'd0;
    else blk26000055_r0_token_q <= (blk26000056_r0_take_0 | (blk26000055_r0_token_q & (!(blk26000055_r0_take_0 | blk26000055_r0_take_1))));
    if (!rst_n) blk26000056_r0_first_q <= 1'd1;
    else blk26000056_r0_first_q <= ((blk26000056_r0_first_q | blk26000054_r0_live) & (!blk26000055_r0_take_1));
    if (!rst_n) blk26000056_r0_token_q <= 1'd0;
    else blk26000056_r0_token_q <= ((blk26000054_r0_live | blk26000055_r0_take_1) | (blk26000056_r0_token_q & (!(blk26000056_r0_take_0 | blk26000056_r0_take_1))));
    if (!rst_n) blk26000057_r0_token_q <= 1'd0;
    else blk26000057_r0_token_q <= (blk26000056_r0_take_1 | (blk26000057_r0_token_q & (!(blk26000057_r0_take_0 | blk26000057_r0_take_1))));
    if (!rst_n) blk26000060_r0_token_q <= 1'd0;
    else blk26000060_r0_token_q <= ((blk26000055_r0_take_0 | blk26000065_r0_take_0) | (blk26000060_r0_token_q & (!((blk26000060_r0_take_0 | blk26000060_r0_take_1) | blk26000060_r0_take_2))));
    if (!rst_n) blk26000062_r0_token_q <= 1'd0;
    else blk26000062_r0_token_q <= ((blk26000060_r0_take_2 | blk26000063_r0_take_1) | (blk26000062_r0_token_q & (!blk26000062_r0_live)));
    if (!rst_n) blk26000063_r0_token_q <= 1'd0;
    else blk26000063_r0_token_q <= (blk26000060_r0_take_0 | (blk26000063_r0_token_q & (!(blk26000063_r0_take_0 | blk26000063_r0_take_1))));
    if (!rst_n) blk26000064_r0_token_q <= 1'd0;
    else blk26000064_r0_token_q <= (blk26000057_r0_take_0 | (blk26000064_r0_token_q & (!blk26000064_r0_live)));
    if (!rst_n) blk26000065_r0_token_q <= 1'd0;
    else blk26000065_r0_token_q <= ((blk26000057_r0_take_1 | blk26000064_r0_live) | (blk26000065_r0_token_q & (!(blk26000065_r0_take_0 | blk26000065_r0_take_1))));
    if (!rst_n) blk26000066_r0_token_q <= 1'd0;
    else blk26000066_r0_token_q <= ((blk26000062_r0_live | blk26000063_r0_take_0) | (blk26000066_r0_token_q & (!((blk26000066_r0_take_0 | blk26000066_r0_take_1) | blk26000066_r0_take_2))));
    if (!rst_n) blk26000068_r0_token_q <= 1'd0;
    else blk26000068_r0_token_q <= (blk26000066_r0_take_2 | (blk26000068_r0_token_q & (!(blk26000068_r0_take_0 | blk26000068_r0_take_1))));
    if (!rst_n) blk26000069_r0_token_q <= 1'd0;
    else blk26000069_r0_token_q <= (blk26000066_r0_take_1 | (blk26000069_r0_token_q & (!(blk26000069_r0_take_0 | blk26000069_r0_take_1))));
    if (!rst_n) blk26000070_r0_token_q <= 1'd0;
    else blk26000070_r0_token_q <= (blk26000066_r0_take_0 | (blk26000070_r0_token_q & (!(blk26000070_r0_take_0 | blk26000070_r0_take_1))));
    if (!rst_n) blk26000071_r0_token_q <= 1'd0;
    else blk26000071_r0_token_q <= (((blk26000068_r0_take_0 | blk26000069_r0_take_0) | blk26000070_r0_take_1) | (blk26000071_r0_token_q & (!(blk26000071_r0_take_0 | blk26000071_r0_take_1))));
    if (!rst_n) blk26000072_r0_token_q <= 1'd0;
    else blk26000072_r0_token_q <= (blk26000071_r0_take_1 | (blk26000072_r0_token_q & (!((((blk26000072_r0_take_0 | blk26000072_r0_take_1) | blk26000072_r0_take_2) | blk26000072_r0_take_3) | blk26000072_r0_take_4))));
    if (!rst_n) blk26000076_r0_token_q <= 1'd0;
    else blk26000076_r0_token_q <= (blk26000072_r0_take_1 | (blk26000076_r0_token_q & (!((blk26000076_r0_take_0 | blk26000076_r0_take_1) | blk26000076_r0_take_2))));
    if (!rst_n) blk26000078_r0_token_q <= 1'd0;
    else blk26000078_r0_token_q <= (blk26000072_r0_take_2 | (blk26000078_r0_token_q & (!(blk26000078_r0_take_0 | blk26000078_r0_take_1))));
    if (!rst_n) blk26000079_r0_token_q <= 1'd0;
    else blk26000079_r0_token_q <= (blk26000072_r0_take_0 | (blk26000079_r0_token_q & (!(blk26000079_r0_take_0 | blk26000079_r0_take_1))));
    if (!rst_n) blk26000080_r0_token_q <= 1'd0;
    else blk26000080_r0_token_q <= (((((((((((((((blk26000015_r0_take_1 | blk26000017_r0_take_2) | blk26000033_r0_take_0) | blk26000052_r0_take_0) | blk26000060_r0_take_1) | blk26000068_r0_take_1) | blk26000069_r0_take_1) | blk26000070_r0_take_0) | blk26000078_r0_take_1) | blk26000079_r0_take_1) | blk26000081_r0_take_1) | blk26000082_r0_take_1) | blk26000083_r0_take_1) | blk26000084_r0_take_1) | blk26000091_r0_c0_commit) | (blk26000080_r0_token_q & (!blk26000080_r0_live)));
    if (!rst_n) blk26000081_r0_token_q <= 1'd0;
    else blk26000081_r0_token_q <= (blk26000076_r0_take_0 | (blk26000081_r0_token_q & (!(blk26000081_r0_take_0 | blk26000081_r0_take_1))));
    if (!rst_n) blk26000082_r0_token_q <= 1'd0;
    else blk26000082_r0_token_q <= (blk26000076_r0_take_1 | (blk26000082_r0_token_q & (!(blk26000082_r0_take_0 | blk26000082_r0_take_1))));
    if (!rst_n) blk26000083_r0_token_q <= 1'd0;
    else blk26000083_r0_token_q <= ((blk26000072_r0_take_4 | blk26000076_r0_take_2) | (blk26000083_r0_token_q & (!(blk26000083_r0_take_0 | blk26000083_r0_take_1))));
    if (!rst_n) blk26000084_r0_token_q <= 1'd0;
    else blk26000084_r0_token_q <= (blk26000072_r0_take_3 | (blk26000084_r0_token_q & (!(blk26000084_r0_take_0 | blk26000084_r0_take_1))));
    if (!rst_n) blk26000085_r0_token_q <= 1'd0;
    else blk26000085_r0_token_q <= (blk26000078_r0_take_0 | (blk26000085_r0_token_q & (!blk26000085_r0_c0_commit)));
    if (!rst_n) blk26000086_r0_token_q <= 1'd0;
    else blk26000086_r0_token_q <= (blk26000084_r0_take_0 | (blk26000086_r0_token_q & (!blk26000086_r0_c0_commit)));
    if (!rst_n) blk26000087_r0_token_q <= 1'd0;
    else blk26000087_r0_token_q <= (blk26000079_r0_take_0 | (blk26000087_r0_token_q & (!blk26000087_r0_c0_commit)));
    if (!rst_n) blk26000088_r0_token_q <= 1'd0;
    else blk26000088_r0_token_q <= (blk26000081_r0_take_0 | (blk26000088_r0_token_q & (!blk26000088_r0_c0_commit)));
    if (!rst_n) blk26000089_r0_token_q <= 1'd0;
    else blk26000089_r0_token_q <= (blk26000082_r0_take_0 | (blk26000089_r0_token_q & (!blk26000089_r0_c0_commit)));
    if (!rst_n) blk26000090_r0_token_q <= 1'd0;
    else blk26000090_r0_token_q <= (blk26000083_r0_take_0 | (blk26000090_r0_token_q & (!blk26000090_r0_c0_commit)));
    if (!rst_n) blk26000091_r0_token_q <= 1'd0;
    else blk26000091_r0_token_q <= (((((((blk26000071_r0_take_0 | blk26000085_r0_c0_commit) | blk26000086_r0_c0_commit) | blk26000087_r0_c0_commit) | blk26000088_r0_c0_commit) | blk26000089_r0_c0_commit) | blk26000090_r0_c0_commit) | (blk26000091_r0_token_q & (!blk26000091_r0_c0_commit)));
    if (!rst_n) blk26000092_r0_token_q <= 1'd0;
    else blk26000092_r0_token_q <= (blk26000137_r0_take_0 | (blk26000092_r0_token_q & (!(blk26000092_r0_take_0 | blk26000092_r0_take_1))));
    if (!rst_n) blk26000094_r0_token_q <= 1'd0;
    else blk26000094_r0_token_q <= (blk26000137_r0_take_1 | (blk26000094_r0_token_q & (!(blk26000094_r0_take_0 | blk26000094_r0_take_1))));
    if (!rst_n) blk26000095_r0_token_q <= 1'd0;
    else blk26000095_r0_token_q <= (blk26000092_r0_take_0 | (blk26000095_r0_token_q & (!(blk26000095_r0_take_0 | blk26000095_r0_take_1))));
    if (!rst_n) blk26000096_r0_token_q <= 1'd0;
    else blk26000096_r0_token_q <= ((blk26000094_r0_take_0 | blk26000095_r0_take_1) | (blk26000096_r0_token_q & (!(blk26000096_r0_take_0 | blk26000096_r0_take_1))));
    if (!rst_n) blk26000097_r0_token_q <= 1'd0;
    else blk26000097_r0_token_q <= (blk26000096_r0_take_1 | (blk26000097_r0_token_q & (!(blk26000097_r0_take_0 | blk26000097_r0_take_1))));
    if (!rst_n) blk26000098_r0_token_q <= 1'd0;
    else blk26000098_r0_token_q <= (blk26000097_r0_take_1 | (blk26000098_r0_token_q & (!blk26000098_r0_live)));
    if (!rst_n) blk26000099_r0_token_q <= 1'd0;
    else blk26000099_r0_token_q <= (blk26000094_r0_take_1 | (blk26000099_r0_token_q & (!(blk26000099_r0_take_0 | blk26000099_r0_take_1))));
    if (!rst_n) blk26000100_r0_token_q <= 1'd0;
    else blk26000100_r0_token_q <= (blk26000099_r0_take_1 | (blk26000100_r0_token_q & (!(blk26000100_r0_take_0 | blk26000100_r0_take_1))));
    if (!rst_n) blk26000101_r0_token_q <= 1'd0;
    else blk26000101_r0_token_q <= (blk26000100_r0_take_1 | (blk26000101_r0_token_q & (!(blk26000101_r0_take_0 | blk26000101_r0_take_1))));
    if (!rst_n) blk26000102_r0_token_q <= 1'd0;
    else blk26000102_r0_token_q <= (blk26000101_r0_take_1 | (blk26000102_r0_token_q & (!blk26000102_r0_c1_commit)));
    if (!rst_n) blk26000103_r0_token_q <= 1'd0;
    else blk26000103_r0_token_q <= (((((((((blk26000092_r0_take_1 | blk26000095_r0_take_0) | blk26000096_r0_take_0) | blk26000097_r0_take_0) | blk26000098_r0_live) | blk26000099_r0_take_0) | blk26000100_r0_take_0) | blk26000101_r0_take_0) | blk26000102_r0_c1_commit) | (blk26000103_r0_token_q & (!(blk26000103_r0_take_0 | blk26000103_r0_take_1))));
    if (!rst_n) blk26000104_r0_token_q <= 1'd0;
    else blk26000104_r0_token_q <= (blk26000103_r0_take_1 | (blk26000104_r0_token_q & (!(blk26000104_r0_take_0 | blk26000104_r0_take_1))));
    if (!rst_n) blk26000106_r0_token_q <= 1'd0;
    else blk26000106_r0_token_q <= (blk26000103_r0_take_0 | (blk26000106_r0_token_q & (!(blk26000106_r0_take_0 | blk26000106_r0_take_1))));
    if (!rst_n) blk26000107_r0_token_q <= 1'd0;
    else blk26000107_r0_token_q <= (blk26000104_r0_take_0 | (blk26000107_r0_token_q & (!(blk26000107_r0_take_0 | blk26000107_r0_take_1))));
    if (!rst_n) blk26000108_r0_token_q <= 1'd0;
    else blk26000108_r0_token_q <= ((blk26000106_r0_take_0 | blk26000107_r0_take_1) | (blk26000108_r0_token_q & (!(blk26000108_r0_take_0 | blk26000108_r0_take_1))));
    if (!rst_n) blk26000109_r0_token_q <= 1'd0;
    else blk26000109_r0_token_q <= (blk26000108_r0_take_1 | (blk26000109_r0_token_q & (!(blk26000109_r0_take_0 | blk26000109_r0_take_1))));
    if (!rst_n) blk26000110_r0_token_q <= 1'd0;
    else blk26000110_r0_token_q <= (blk26000109_r0_take_1 | (blk26000110_r0_token_q & (!blk26000110_r0_live)));
    if (!rst_n) blk26000111_r0_token_q <= 1'd0;
    else blk26000111_r0_token_q <= (blk26000106_r0_take_1 | (blk26000111_r0_token_q & (!(blk26000111_r0_take_0 | blk26000111_r0_take_1))));
    if (!rst_n) blk26000112_r0_token_q <= 1'd0;
    else blk26000112_r0_token_q <= (blk26000111_r0_take_1 | (blk26000112_r0_token_q & (!(blk26000112_r0_take_0 | blk26000112_r0_take_1))));
    if (!rst_n) blk26000113_r0_token_q <= 1'd0;
    else blk26000113_r0_token_q <= (blk26000112_r0_take_1 | (blk26000113_r0_token_q & (!(blk26000113_r0_take_0 | blk26000113_r0_take_1))));
    if (!rst_n) blk26000114_r0_token_q <= 1'd0;
    else blk26000114_r0_token_q <= (blk26000113_r0_take_1 | (blk26000114_r0_token_q & (!blk26000114_r0_c1_commit)));
    if (!rst_n) blk26000115_r0_token_q <= 1'd0;
    else blk26000115_r0_token_q <= ((((((((blk26000104_r0_take_1 | blk26000108_r0_take_0) | blk26000109_r0_take_0) | blk26000110_r0_live) | blk26000111_r0_take_0) | blk26000112_r0_take_0) | blk26000113_r0_take_0) | blk26000114_r0_c1_commit) | (blk26000115_r0_token_q & (!(blk26000115_r0_take_0 | blk26000115_r0_take_1))));
    if (!rst_n) blk26000117_r0_token_q <= 1'd0;
    else blk26000117_r0_token_q <= (blk26000001_r0_take_1 | (blk26000117_r0_token_q & (!((blk26000117_r0_take_0 | blk26000117_r0_take_1) | blk26000117_r0_take_2))));
    if (!rst_n) blk26000119_r0_token_q <= 1'd0;
    else blk26000119_r0_token_q <= (blk26000117_r0_take_2 | (blk26000119_r0_token_q & (!(blk26000119_r0_take_0 | blk26000119_r0_take_1))));
    if (!rst_n) blk26000120_r0_token_q <= 1'd0;
    else blk26000120_r0_token_q <= (blk26000117_r0_take_0 | (blk26000120_r0_token_q & (!blk26000120_r0_live)));
    if (!rst_n) blk26000122_r0_token_q <= 1'd0;
    else blk26000122_r0_token_q <= (blk26000119_r0_take_1 | (blk26000122_r0_token_q & (!blk26000122_r0_live)));
    if (!rst_n) blk26000123_r0_token_q <= 1'd0;
    else blk26000123_r0_token_q <= (((((blk26000001_r0_take_0 | blk26000117_r0_take_1) | blk26000119_r0_take_0) | blk26000120_r0_live) | blk26000122_r0_live) | (blk26000123_r0_token_q & (!(blk26000123_r0_take_0 | blk26000123_r0_take_1))));
    if (!rst_n) blk26000124_r0_token_q <= 1'd0;
    else blk26000124_r0_token_q <= (blk26000123_r0_take_1 | (blk26000124_r0_token_q & (!(blk26000124_r0_take_0 | blk26000124_r0_take_1))));
    if (!rst_n) blk26000125_r0_token_q <= 1'd0;
    else blk26000125_r0_token_q <= (blk26000124_r0_take_1 | (blk26000125_r0_token_q & (!(blk26000125_r0_take_0 | blk26000125_r0_take_1))));
    if (!rst_n) blk26000127_r0_token_q <= 1'd0;
    else blk26000127_r0_token_q <= (blk26000124_r0_take_0 | (blk26000127_r0_token_q & (!blk26000127_r0_live)));
    if (!rst_n) blk26000128_r0_token_q <= 1'd0;
    else blk26000128_r0_token_q <= (blk26000125_r0_take_0 | (blk26000128_r0_token_q & (!(blk26000128_r0_take_0 | blk26000128_r0_take_1))));
    if (!rst_n) blk26000129_r0_token_q <= 1'd0;
    else blk26000129_r0_token_q <= (blk26000128_r0_take_1 | (blk26000129_r0_token_q & (!blk26000129_r0_live)));
    if (!rst_n) blk26000130_r0_token_q <= 1'd0;
    else blk26000130_r0_token_q <= (((((blk26000123_r0_take_0 | blk26000125_r0_take_1) | blk26000127_r0_live) | blk26000128_r0_take_0) | blk26000129_r0_live) | (blk26000130_r0_token_q & (!(blk26000130_r0_take_0 | blk26000130_r0_take_1))));
    if (!rst_n) blk26000131_r0_token_q <= 1'd0;
    else blk26000131_r0_token_q <= (blk26000130_r0_take_1 | (blk26000131_r0_token_q & (!(blk26000131_r0_take_0 | blk26000131_r0_take_1))));
    if (!rst_n) blk26000132_r0_token_q <= 1'd0;
    else blk26000132_r0_token_q <= (blk26000131_r0_take_1 | (blk26000132_r0_token_q & (!(blk26000132_r0_take_0 | blk26000132_r0_take_1))));
    if (!rst_n) blk26000134_r0_token_q <= 1'd0;
    else blk26000134_r0_token_q <= (blk26000131_r0_take_0 | (blk26000134_r0_token_q & (!blk26000134_r0_live)));
    if (!rst_n) blk26000135_r0_token_q <= 1'd0;
    else blk26000135_r0_token_q <= (blk26000132_r0_take_0 | (blk26000135_r0_token_q & (!(blk26000135_r0_take_0 | blk26000135_r0_take_1))));
    if (!rst_n) blk26000136_r0_token_q <= 1'd0;
    else blk26000136_r0_token_q <= (blk26000135_r0_take_1 | (blk26000136_r0_token_q & (!blk26000136_r0_live)));
    if (!rst_n) blk26000137_r0_token_q <= 1'd0;
    else blk26000137_r0_token_q <= (((((blk26000130_r0_take_0 | blk26000132_r0_take_1) | blk26000134_r0_live) | blk26000135_r0_take_0) | blk26000136_r0_live) | (blk26000137_r0_token_q & (!(blk26000137_r0_take_0 | blk26000137_r0_take_1))));
    if (!rst_n) stream_capture_b1_c1_p0_full_r0 <= 1'd0;
    else stream_capture_b1_c1_p0_full_r0 <= ((stream_capture_b1_c1_p0_full_r0 | stream_capture_b1_c1_p0_take_r0) & (!blk26000001_r0_c1_active));
    if (!rst_n) input_capture_p0_owner_q <= 1'd0;
    else input_capture_p0_owner_q <= input_capture_p0_next_owner;
    if (!rst_n) endpoint0_ready_q <= 1'd0;
    else endpoint0_ready_q <= ((input_capture_p0_owner_q & (endpoint0_ready & (!endpoint0_handshake))) | blk26000001_r0_c0_active);
    if (!rst_n) stream_capture_b123_c1_p1_full_r0 <= 1'd0;
    else stream_capture_b123_c1_p1_full_r0 <= ((stream_capture_b123_c1_p1_full_r0 | stream_capture_b123_c1_p1_take_r0) & (!blk26000123_r0_c1_active));
    if (!rst_n) input_capture_p1_owner_q <= 1'd0;
    else input_capture_p1_owner_q <= input_capture_p1_next_owner;
    if (!rst_n) endpoint1_ready_q <= 1'd0;
    else endpoint1_ready_q <= ((input_capture_p1_owner_q & (endpoint1_ready & (!endpoint1_handshake))) | blk26000123_r0_c0_active);
    if (!rst_n) stream_capture_b130_c1_p2_full_r0 <= 1'd0;
    else stream_capture_b130_c1_p2_full_r0 <= ((stream_capture_b130_c1_p2_full_r0 | stream_capture_b130_c1_p2_take_r0) & (!blk26000130_r0_c1_active));
    if (!rst_n) input_capture_p2_owner_q <= 1'd0;
    else input_capture_p2_owner_q <= input_capture_p2_next_owner;
    if (!rst_n) endpoint2_ready_q <= 1'd0;
    else endpoint2_ready_q <= ((input_capture_p2_owner_q & (endpoint2_ready & (!endpoint2_handshake))) | blk26000130_r0_c0_active);
    if (!rst_n) stream_capture_b92_c1_p3_full_r0 <= 1'd0;
    else stream_capture_b92_c1_p3_full_r0 <= ((stream_capture_b92_c1_p3_full_r0 | stream_capture_b92_c1_p3_take_r0) & (!blk26000092_r0_c1_active));
    if (!rst_n) input_capture_p3_owner_q <= 1'd0;
    else input_capture_p3_owner_q <= input_capture_p3_next_owner;
    if (!rst_n) endpoint3_ready_q <= 1'd0;
    else endpoint3_ready_q <= ((input_capture_p3_owner_q & (endpoint3_ready & (!endpoint3_handshake))) | blk26000092_r0_c0_active);
    if (!rst_n) stream_capture_b104_c1_p4_full_r0 <= 1'd0;
    else stream_capture_b104_c1_p4_full_r0 <= ((stream_capture_b104_c1_p4_full_r0 | stream_capture_b104_c1_p4_take_r0) & (!blk26000104_r0_c1_active));
    if (!rst_n) input_capture_p4_owner_q <= 1'd0;
    else input_capture_p4_owner_q <= input_capture_p4_next_owner;
    if (!rst_n) endpoint4_ready_q <= 1'd0;
    else endpoint4_ready_q <= ((input_capture_p4_owner_q & (endpoint4_ready & (!endpoint4_handshake))) | blk26000104_r0_c0_active);
    if (!rst_n) stream_capture_b8_c1_p17_full_r0 <= 1'd0;
    else stream_capture_b8_c1_p17_full_r0 <= ((stream_capture_b8_c1_p17_full_r0 | stream_capture_b8_c1_p17_take_r0) & (!blk26000008_r0_c1_active));
    if (!rst_n) input_capture_p17_owner_q <= 1'd0;
    else input_capture_p17_owner_q <= input_capture_p17_next_owner;
    if (!rst_n) endpoint17_ready_q <= 1'd0;
    else endpoint17_ready_q <= ((input_capture_p17_owner_q & (endpoint17_ready & (!endpoint17_handshake))) | blk26000008_r0_c0_active);
    if (!rst_n) stream_capture_b15_c1_p19_full_r0 <= 1'd0;
    else stream_capture_b15_c1_p19_full_r0 <= ((stream_capture_b15_c1_p19_full_r0 | stream_capture_b15_c1_p19_take_r0) & (!blk26000015_r0_c1_active));
    if (!rst_n) input_capture_p19_owner_q <= 1'd0;
    else input_capture_p19_owner_q <= input_capture_p19_next_owner;
    if (!rst_n) endpoint19_ready_q <= 1'd0;
    else endpoint19_ready_q <= ((input_capture_p19_owner_q & (endpoint19_ready & (!endpoint19_handshake))) | blk26000015_r0_c0_active);
    if (!rst_n) scalar_stage_r0 <= 2'd0;
    else scalar_stage_r0 <= ((((((((((blk26000001_r0_reset | blk26000008_r0_reset) | blk26000015_r0_reset) | blk26000020_r0_reset) | blk26000092_r0_reset) | blk26000102_r0_reset) | blk26000104_r0_reset) | blk26000114_r0_reset) | blk26000123_r0_reset) | blk26000130_r0_reset) ? 2'd0 : (((((((((((blk26000001_r0_live & (blk26000001_r0_live & (!blk26000001_r0_c2_active))) | (blk26000008_r0_live & (blk26000008_r0_live & (!blk26000008_r0_c1_active)))) | (blk26000015_r0_live & (blk26000015_r0_live & (!blk26000015_r0_c1_active)))) | (blk26000020_r0_live & (blk26000020_r0_live & (!blk26000020_r0_c1_active)))) | (blk26000092_r0_live & (blk26000092_r0_live & (!blk26000092_r0_c1_active)))) | (blk26000102_r0_live & (blk26000102_r0_step & (!blk26000102_r0_c1_active)))) | (blk26000104_r0_live & (blk26000104_r0_live & (!blk26000104_r0_c1_active)))) | (blk26000114_r0_live & (blk26000114_r0_step & (!blk26000114_r0_c1_active)))) | (blk26000123_r0_live & (blk26000123_r0_live & (!blk26000123_r0_c2_active)))) | (blk26000130_r0_live & (blk26000130_r0_live & (!blk26000130_r0_c2_active)))) ? (scalar_stage_r0 + 2'd1) : scalar_stage_r0));
end
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
always @(posedge clk) if (rst_n) begin
    if (!((!($unsigned(2'd1) < $unsigned((({{1{1'b0}}, (blk26000017_r0_live & stream_capture_b17_c0_p20_offer_credit)} + {{1{1'b0}}, (blk26000034_r0_live & stream_capture_b34_c0_p20_offer_credit)}) + {{1{1'b0}}, (blk26000046_r0_live & stream_capture_b46_c0_p20_offer_credit)})))))) $fatal(1, "schedule assertion: stream_enqueue_p20_one_writer");
    if (!((!($unsigned(3'd1) < $unsigned(((({{2{1'b0}}, (blk26000023_r0_live & stream_capture_b23_c0_p5_offer_credit)} + {{2{1'b0}}, blk26000049_r0_c0_commit}) + {{2{1'b0}}, (blk26000097_r0_live & stream_capture_b97_c0_p5_offer_credit)}) + {{2{1'b0}}, blk26000102_r0_c1_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p5_one_writer");
    if (!((!($unsigned(3'd1) < $unsigned(((({{2{1'b0}}, (blk26000024_r0_live & stream_capture_b24_c0_p6_offer_credit)} + {{2{1'b0}}, blk26000050_r0_c0_commit}) + {{2{1'b0}}, (blk26000109_r0_live & stream_capture_b109_c0_p6_offer_credit)}) + {{2{1'b0}}, blk26000114_r0_c1_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p6_one_writer");
    if (!((!($unsigned(2'd1) < $unsigned(({{1{1'b0}}, (blk26000025_r0_live & stream_capture_b25_c0_p7_offer_credit)} + {{1{1'b0}}, blk26000051_r0_c0_commit})))))) $fatal(1, "schedule assertion: stream_enqueue_p7_one_writer");
end
`endif
`endif
// Asynchronous local-memory load data

// Local-memory commands (compiler-authored balanced port networks)
wire [0:0] memory_commands_blk26000000_c0_s0_bank37_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s0_bank37_addr = ((1'sd0 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s1_bank38_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s1_bank38_addr = ((2'sd1 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s2_bank39_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s2_bank39_addr = ((3'sd2 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s3_bank40_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s3_bank40_addr = ((3'sd3 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s4_bank37_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s4_bank37_addr = ((8'sd64 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s5_bank37_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s5_bank37_addr = ((8'sd72 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s6_bank38_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s6_bank38_addr = ((8'sd73 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s7_bank39_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s7_bank39_addr = ((8'sd74 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s8_bank40_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s8_bank40_addr = ((8'sd75 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s9_bank37_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s9_bank37_addr = ((9'sd136 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s10_bank37_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s10_bank37_addr = ((9'sd144 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s11_bank38_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s11_bank38_addr = ((9'sd145 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s12_bank39_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s12_bank39_addr = ((9'sd146 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s13_bank40_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s13_bank40_addr = ((9'sd147 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000000_c0_s14_bank37_en = (blk26000000_r0_live && blk26000000_commit[0]);
wire [4:0] memory_commands_blk26000000_c0_s14_bank37_addr = ((9'sd208 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000020_c0_s5_bank37_en = (blk26000020_r0_live && blk26000020_commit[0]);
wire [4:0] memory_commands_blk26000020_c0_s5_bank37_addr = ((direct_out_b26000020_c0_s4_use_e0_exclude_c0_s4 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000020_c0_s8_bank38_en = (blk26000020_r0_live && blk26000020_commit[0]);
wire [4:0] memory_commands_blk26000020_c0_s8_bank38_addr = ((direct_out_b26000020_c0_s7_use_e0_exclude_c0_s7 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000020_c0_s13_bank39_en = (blk26000020_r0_live && blk26000020_commit[0]);
wire [4:0] memory_commands_blk26000020_c0_s13_bank39_addr = ((direct_out_b26000020_c0_s12_use_e0_exclude_c0_s12 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000020_c0_s18_bank40_en = (blk26000020_r0_live && blk26000020_commit[0]);
wire [4:0] memory_commands_blk26000020_c0_s18_bank40_addr = ((direct_out_b26000020_c0_s17_use_e0_exclude_c0_s17 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000028_c0_s9_bank37_en = (blk26000028_r0_live && blk26000028_commit[0]);
wire [4:0] memory_commands_blk26000028_c0_s9_bank37_addr = ((direct_out_b26000028_c0_s8_use_e0_exclude_c0_s8 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000039_c0_s4_bank37_en = (blk26000039_r0_live && blk26000039_commit[0]);
wire [4:0] memory_commands_blk26000039_c0_s4_bank37_addr = ((direct_out_b26000039_c0_s3_use_e0_exclude_c0_s3 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000039_c0_s6_bank38_en = (blk26000039_r0_live && blk26000039_commit[0]);
wire [4:0] memory_commands_blk26000039_c0_s6_bank38_addr = ((direct_out_b26000039_c0_s5_use_e0_exclude_c0_s5 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000039_c0_s9_bank39_en = (blk26000039_r0_live && blk26000039_commit[0]);
wire [4:0] memory_commands_blk26000039_c0_s9_bank39_addr = ((direct_out_b26000039_c0_s8_use_e0_exclude_c0_s8 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000039_c0_s12_bank40_en = (blk26000039_r0_live && blk26000039_commit[0]);
wire [4:0] memory_commands_blk26000039_c0_s12_bank40_addr = ((direct_out_b26000039_c0_s11_use_e0_exclude_c0_s11 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000040_c0_s3_bank41_en = (blk26000040_r0_live && blk26000040_commit[0]);
wire [4:0] memory_commands_blk26000040_c0_s3_bank41_addr = ((direct_out_b26000040_c0_s2_use_e0_exclude_c0_s2 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000040_c0_s5_bank42_en = (blk26000040_r0_live && blk26000040_commit[0]);
wire [4:0] memory_commands_blk26000040_c0_s5_bank42_addr = ((direct_out_b26000040_c0_s4_use_e0_exclude_c0_s4 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000040_c0_s7_bank43_en = (blk26000040_r0_live && blk26000040_commit[0]);
wire [4:0] memory_commands_blk26000040_c0_s7_bank43_addr = ((direct_out_b26000040_c0_s6_use_e0_exclude_c0_s6 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000040_c0_s9_bank44_en = (blk26000040_r0_live && blk26000040_commit[0]);
wire [4:0] memory_commands_blk26000040_c0_s9_bank44_addr = ((direct_out_b26000040_c0_s8_use_e0_exclude_c0_s8 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000047_c0_s0_bank37_en = (blk26000047_r0_live && blk26000047_commit[0]);
wire [4:0] memory_commands_blk26000047_c0_s0_bank37_addr = ((arch_r4869 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000047_c0_s1_bank38_en = (blk26000047_r0_live && blk26000047_commit[0]);
wire [4:0] memory_commands_blk26000047_c0_s1_bank38_addr = ((arch_r4872 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000047_c0_s2_bank39_en = (blk26000047_r0_live && blk26000047_commit[0]);
wire [4:0] memory_commands_blk26000047_c0_s2_bank39_addr = ((arch_r4877 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000047_c0_s3_bank40_en = (blk26000047_r0_live && blk26000047_commit[0]);
wire [4:0] memory_commands_blk26000047_c0_s3_bank40_addr = ((arch_r4882 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000053_c0_s1_bank37_en = (blk26000053_r0_live && blk26000053_commit[0]);
wire [4:0] memory_commands_blk26000053_c0_s1_bank37_addr = ((8'd208 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000056_c0_s4_bank37_en = (blk26000056_r0_live && blk26000056_commit[0]);
wire [4:0] memory_commands_blk26000056_c0_s4_bank37_addr = ((direct_out_b26000056_c0_s3_use_e0_exclude_c0_s3 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000057_c0_s1_bank41_en = (blk26000057_r0_live && blk26000057_commit[0]);
wire [4:0] memory_commands_blk26000057_c0_s1_bank41_addr = ((direct_out_b26000057_c0_s0_use_e0_exclude_c0_s0 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000057_c0_s4_bank42_en = (blk26000057_r0_live && blk26000057_commit[0]);
wire [4:0] memory_commands_blk26000057_c0_s4_bank42_addr = ((direct_out_b26000057_c0_s3_use_e0_exclude_c0_s3 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000057_c0_s9_bank43_en = (blk26000057_r0_live && blk26000057_commit[0]);
wire [4:0] memory_commands_blk26000057_c0_s9_bank43_addr = ((direct_out_b26000057_c0_s8_use_e0_exclude_c0_s8 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000057_c0_s14_bank44_en = (blk26000057_r0_live && blk26000057_commit[0]);
wire [4:0] memory_commands_blk26000057_c0_s14_bank44_addr = ((direct_out_b26000057_c0_s13_use_e0_exclude_c0_s13 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000064_c0_s2_bank37_en = (blk26000064_r0_live && blk26000064_commit[0]);
wire [4:0] memory_commands_blk26000064_c0_s2_bank37_addr = ((direct_out_b26000064_c0_s1_use_e0_exclude_c0_s1 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000064_c0_s5_bank38_en = (blk26000064_r0_live && blk26000064_commit[0]);
wire [4:0] memory_commands_blk26000064_c0_s5_bank38_addr = ((direct_out_b26000064_c0_s4_use_e0_exclude_c0_s4 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000064_c0_s10_bank39_en = (blk26000064_r0_live && blk26000064_commit[0]);
wire [4:0] memory_commands_blk26000064_c0_s10_bank39_addr = ((direct_out_b26000064_c0_s9_use_e0_exclude_c0_s9 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000064_c0_s15_bank40_en = (blk26000064_r0_live && blk26000064_commit[0]);
wire [4:0] memory_commands_blk26000064_c0_s15_bank40_addr = ((direct_out_b26000064_c0_s14_use_e0_exclude_c0_s14 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s22_bank41_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s22_bank41_addr = ((direct_out_b26000066_c0_s9_use_e0_exclude_c0_s9 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s23_bank42_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s23_bank42_addr = ((direct_out_b26000066_c0_s10_use_e0_exclude_c0_s10 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s24_bank43_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s24_bank43_addr = ((direct_out_b26000066_c0_s11_use_e0_exclude_c0_s11 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s25_bank44_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s25_bank44_addr = ((direct_out_b26000066_c0_s12_use_e0_exclude_c0_s12 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s26_bank41_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s26_bank41_addr = ((direct_out_b26000066_c0_s13_use_e0_exclude_c0_s13 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s27_bank42_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s27_bank42_addr = ((direct_out_b26000066_c0_s14_use_e0_exclude_c0_s14 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s28_bank43_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s28_bank43_addr = ((direct_out_b26000066_c0_s15_use_e0_exclude_c0_s15 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s29_bank44_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s29_bank44_addr = ((direct_out_b26000066_c0_s16_use_e0_exclude_c0_s16 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s30_bank37_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s30_bank37_addr = ((direct_out_b26000066_c0_s17_use_e0_exclude_c0_s17 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s31_bank37_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s31_bank37_addr = ((direct_out_b26000066_c0_s18_use_e0_exclude_c0_s18 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s32_bank38_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s32_bank38_addr = ((direct_out_b26000066_c0_s19_use_e0_exclude_c0_s19 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s33_bank39_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s33_bank39_addr = ((direct_out_b26000066_c0_s20_use_e0_exclude_c0_s20 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000066_c0_s34_bank40_en = (blk26000066_r0_live && blk26000066_commit[0]);
wire [4:0] memory_commands_blk26000066_c0_s34_bank40_addr = ((direct_out_b26000066_c0_s21_use_e0_exclude_c0_s21 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s11_bank41_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s11_bank41_addr = ((direct_out_b26000091_c0_s10_use_e0_exclude_c0_s10 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s14_bank42_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s14_bank42_addr = ((direct_out_b26000091_c0_s13_use_e0_exclude_c0_s13 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s19_bank43_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s19_bank43_addr = ((direct_out_b26000091_c0_s18_use_e0_exclude_c0_s18 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s24_bank44_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s24_bank44_addr = ((direct_out_b26000091_c0_s23_use_e0_exclude_c0_s23 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s29_bank37_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s29_bank37_addr = ((direct_out_b26000091_c0_s28_use_e0_exclude_c0_s28 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s32_bank38_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s32_bank38_addr = ((direct_out_b26000091_c0_s31_use_e0_exclude_c0_s31 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s37_bank39_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s37_bank39_addr = ((direct_out_b26000091_c0_s36_use_e0_exclude_c0_s36 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s42_bank40_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s42_bank40_addr = ((direct_out_b26000091_c0_s41_use_e0_exclude_c0_s41 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s47_bank41_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s47_bank41_addr = ((direct_out_b26000091_c0_s46_use_e0_exclude_c0_s46 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s50_bank42_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s50_bank42_addr = ((direct_out_b26000091_c0_s49_use_e0_exclude_c0_s49 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s55_bank43_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s55_bank43_addr = ((direct_out_b26000091_c0_s54_use_e0_exclude_c0_s54 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s60_bank44_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s60_bank44_addr = ((direct_out_b26000091_c0_s59_use_e0_exclude_c0_s59 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s65_bank37_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s65_bank37_addr = ((direct_out_b26000091_c0_s64_use_e0_exclude_c0_s64 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s68_bank38_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s68_bank38_addr = ((direct_out_b26000091_c0_s67_use_e0_exclude_c0_s67 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s73_bank39_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s73_bank39_addr = ((direct_out_b26000091_c0_s72_use_e0_exclude_c0_s72 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s78_bank40_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s78_bank40_addr = ((direct_out_b26000091_c0_s77_use_e0_exclude_c0_s77 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s83_bank41_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s83_bank41_addr = ((direct_out_b26000091_c0_s82_use_e0_exclude_c0_s82 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s86_bank42_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s86_bank42_addr = ((direct_out_b26000091_c0_s85_use_e0_exclude_c0_s85 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s91_bank43_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s91_bank43_addr = ((direct_out_b26000091_c0_s90_use_e0_exclude_c0_s90 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s96_bank44_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s96_bank44_addr = ((direct_out_b26000091_c0_s95_use_e0_exclude_c0_s95 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s101_bank37_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s101_bank37_addr = ((direct_out_b26000091_c0_s100_use_e0_exclude_c0_s100 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s104_bank38_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s104_bank38_addr = ((direct_out_b26000091_c0_s103_use_e0_exclude_c0_s103 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s109_bank39_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s109_bank39_addr = ((direct_out_b26000091_c0_s108_use_e0_exclude_c0_s108 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s114_bank40_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s114_bank40_addr = ((direct_out_b26000091_c0_s113_use_e0_exclude_c0_s113 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s119_bank41_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s119_bank41_addr = ((direct_out_b26000091_c0_s118_use_e0_exclude_c0_s118 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s122_bank42_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s122_bank42_addr = ((direct_out_b26000091_c0_s121_use_e0_exclude_c0_s121 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s127_bank43_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s127_bank43_addr = ((direct_out_b26000091_c0_s126_use_e0_exclude_c0_s126 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s132_bank44_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s132_bank44_addr = ((direct_out_b26000091_c0_s131_use_e0_exclude_c0_s131 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s137_bank37_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s137_bank37_addr = ((direct_out_b26000091_c0_s136_use_e0_exclude_c0_s136 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s140_bank38_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s140_bank38_addr = ((direct_out_b26000091_c0_s139_use_e0_exclude_c0_s139 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s145_bank39_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s145_bank39_addr = ((direct_out_b26000091_c0_s144_use_e0_exclude_c0_s144 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000091_c0_s150_bank40_en = (blk26000091_r0_live && blk26000091_commit[0]);
wire [4:0] memory_commands_blk26000091_c0_s150_bank40_addr = ((direct_out_b26000091_c0_s149_use_e0_exclude_c0_s149 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000098_c0_s0_bank37_en = (blk26000098_r0_live && blk26000098_commit[0]);
wire [4:0] memory_commands_blk26000098_c0_s0_bank37_addr = ((8'sd64 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000110_c0_s0_bank37_en = (blk26000110_r0_live && blk26000110_commit[0]);
wire [4:0] memory_commands_blk26000110_c0_s0_bank37_addr = ((9'sd136 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000120_c0_s0_bank37_en = (blk26000120_r0_live && blk26000120_commit[0]);
wire [4:0] memory_commands_blk26000120_c0_s0_bank37_addr = ((1'sd0 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000120_c0_s1_bank38_en = (blk26000120_r0_live && blk26000120_commit[0]);
wire [4:0] memory_commands_blk26000120_c0_s1_bank38_addr = ((2'sd1 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000120_c0_s2_bank39_en = (blk26000120_r0_live && blk26000120_commit[0]);
wire [4:0] memory_commands_blk26000120_c0_s2_bank39_addr = ((3'sd2 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000120_c0_s3_bank40_en = (blk26000120_r0_live && blk26000120_commit[0]);
wire [4:0] memory_commands_blk26000120_c0_s3_bank40_addr = ((3'sd3 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000120_c0_s5_bank41_en = (blk26000120_r0_live && blk26000120_commit[0]);
wire [4:0] memory_commands_blk26000120_c0_s5_bank41_addr = ((4'sd4 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000120_c0_s8_bank42_en = (blk26000120_r0_live && blk26000120_commit[0]);
wire [4:0] memory_commands_blk26000120_c0_s8_bank42_addr = ((4'sd5 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000120_c0_s11_bank43_en = (blk26000120_r0_live && blk26000120_commit[0]);
wire [4:0] memory_commands_blk26000120_c0_s11_bank43_addr = ((4'sd6 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000120_c0_s13_bank44_en = (blk26000120_r0_live && blk26000120_commit[0]);
wire [4:0] memory_commands_blk26000120_c0_s13_bank44_addr = ((4'sd7 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s1_bank37_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s1_bank37_addr = ((5'sd8 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s4_bank38_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s4_bank38_addr = ((5'sd9 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s7_bank39_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s7_bank39_addr = ((5'sd10 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s9_bank40_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s9_bank40_addr = ((5'sd11 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s11_bank41_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s11_bank41_addr = ((5'sd12 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s14_bank42_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s14_bank42_addr = ((5'sd13 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s17_bank43_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s17_bank43_addr = ((5'sd14 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s19_bank44_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s19_bank44_addr = ((5'sd15 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s21_bank37_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s21_bank37_addr = ((6'sd16 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s24_bank38_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s24_bank38_addr = ((6'sd17 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s27_bank39_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s27_bank39_addr = ((6'sd18 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s29_bank40_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s29_bank40_addr = ((6'sd19 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s31_bank41_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s31_bank41_addr = ((6'sd20 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s34_bank42_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s34_bank42_addr = ((6'sd21 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s37_bank43_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s37_bank43_addr = ((6'sd22 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s39_bank44_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s39_bank44_addr = ((6'sd23 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s42_bank37_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s42_bank37_addr = ((6'sd24 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s45_bank38_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s45_bank38_addr = ((6'sd25 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s48_bank39_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s48_bank39_addr = ((6'sd26 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s50_bank40_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s50_bank40_addr = ((6'sd27 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s52_bank41_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s52_bank41_addr = ((6'sd28 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s55_bank42_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s55_bank42_addr = ((6'sd29 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s58_bank43_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s58_bank43_addr = ((6'sd30 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s60_bank44_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s60_bank44_addr = ((6'sd31 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s62_bank37_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s62_bank37_addr = ((7'sd32 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s65_bank38_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s65_bank38_addr = ((7'sd33 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s68_bank39_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s68_bank39_addr = ((7'sd34 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s70_bank40_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s70_bank40_addr = ((7'sd35 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s72_bank41_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s72_bank41_addr = ((7'sd36 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s75_bank42_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s75_bank42_addr = ((7'sd37 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s78_bank43_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s78_bank43_addr = ((7'sd38 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s80_bank44_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s80_bank44_addr = ((7'sd39 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s82_bank37_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s82_bank37_addr = ((7'sd40 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s85_bank38_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s85_bank38_addr = ((7'sd41 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s88_bank39_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s88_bank39_addr = ((7'sd42 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s90_bank40_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s90_bank40_addr = ((7'sd43 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s92_bank41_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s92_bank41_addr = ((7'sd44 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s95_bank42_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s95_bank42_addr = ((7'sd45 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s98_bank43_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s98_bank43_addr = ((7'sd46 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s100_bank44_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s100_bank44_addr = ((7'sd47 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s102_bank37_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s102_bank37_addr = ((7'sd48 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s105_bank38_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s105_bank38_addr = ((7'sd49 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s108_bank39_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s108_bank39_addr = ((7'sd50 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s110_bank40_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s110_bank40_addr = ((7'sd51 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s112_bank41_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s112_bank41_addr = ((7'sd52 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s115_bank42_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s115_bank42_addr = ((7'sd53 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s118_bank43_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s118_bank43_addr = ((7'sd54 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s120_bank44_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s120_bank44_addr = ((7'sd55 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s122_bank37_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s122_bank37_addr = ((7'sd56 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s125_bank38_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s125_bank38_addr = ((7'sd57 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s128_bank39_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s128_bank39_addr = ((7'sd58 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s130_bank40_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s130_bank40_addr = ((7'sd59 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s132_bank41_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s132_bank41_addr = ((7'sd60 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s135_bank42_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s135_bank42_addr = ((7'sd61 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s138_bank43_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s138_bank43_addr = ((7'sd62 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s140_bank44_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s140_bank44_addr = ((7'sd63 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000122_c0_s142_bank37_en = (blk26000122_r0_live && blk26000122_commit[0]);
wire [4:0] memory_commands_blk26000122_c0_s142_bank37_addr = ((8'sd64 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000127_c0_s0_bank37_en = (blk26000127_r0_live && blk26000127_commit[0]);
wire [4:0] memory_commands_blk26000127_c0_s0_bank37_addr = ((8'sd72 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000127_c0_s1_bank38_en = (blk26000127_r0_live && blk26000127_commit[0]);
wire [4:0] memory_commands_blk26000127_c0_s1_bank38_addr = ((8'sd73 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000127_c0_s2_bank39_en = (blk26000127_r0_live && blk26000127_commit[0]);
wire [4:0] memory_commands_blk26000127_c0_s2_bank39_addr = ((8'sd74 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000127_c0_s3_bank40_en = (blk26000127_r0_live && blk26000127_commit[0]);
wire [4:0] memory_commands_blk26000127_c0_s3_bank40_addr = ((8'sd75 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000127_c0_s5_bank41_en = (blk26000127_r0_live && blk26000127_commit[0]);
wire [4:0] memory_commands_blk26000127_c0_s5_bank41_addr = ((8'sd76 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000127_c0_s8_bank42_en = (blk26000127_r0_live && blk26000127_commit[0]);
wire [4:0] memory_commands_blk26000127_c0_s8_bank42_addr = ((8'sd77 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000127_c0_s11_bank43_en = (blk26000127_r0_live && blk26000127_commit[0]);
wire [4:0] memory_commands_blk26000127_c0_s11_bank43_addr = ((8'sd78 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000127_c0_s13_bank44_en = (blk26000127_r0_live && blk26000127_commit[0]);
wire [4:0] memory_commands_blk26000127_c0_s13_bank44_addr = ((8'sd79 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s1_bank37_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s1_bank37_addr = ((8'sd80 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s4_bank38_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s4_bank38_addr = ((8'sd81 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s7_bank39_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s7_bank39_addr = ((8'sd82 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s9_bank40_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s9_bank40_addr = ((8'sd83 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s11_bank41_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s11_bank41_addr = ((8'sd84 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s14_bank42_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s14_bank42_addr = ((8'sd85 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s17_bank43_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s17_bank43_addr = ((8'sd86 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s19_bank44_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s19_bank44_addr = ((8'sd87 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s21_bank37_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s21_bank37_addr = ((8'sd88 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s24_bank38_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s24_bank38_addr = ((8'sd89 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s27_bank39_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s27_bank39_addr = ((8'sd90 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s29_bank40_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s29_bank40_addr = ((8'sd91 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s31_bank41_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s31_bank41_addr = ((8'sd92 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s34_bank42_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s34_bank42_addr = ((8'sd93 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s37_bank43_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s37_bank43_addr = ((8'sd94 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s39_bank44_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s39_bank44_addr = ((8'sd95 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s42_bank37_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s42_bank37_addr = ((8'sd96 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s45_bank38_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s45_bank38_addr = ((8'sd97 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s48_bank39_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s48_bank39_addr = ((8'sd98 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s50_bank40_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s50_bank40_addr = ((8'sd99 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s52_bank41_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s52_bank41_addr = ((8'sd100 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s55_bank42_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s55_bank42_addr = ((8'sd101 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s58_bank43_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s58_bank43_addr = ((8'sd102 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s60_bank44_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s60_bank44_addr = ((8'sd103 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s62_bank37_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s62_bank37_addr = ((8'sd104 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s65_bank38_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s65_bank38_addr = ((8'sd105 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s68_bank39_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s68_bank39_addr = ((8'sd106 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s70_bank40_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s70_bank40_addr = ((8'sd107 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s72_bank41_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s72_bank41_addr = ((8'sd108 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s75_bank42_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s75_bank42_addr = ((8'sd109 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s78_bank43_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s78_bank43_addr = ((8'sd110 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s80_bank44_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s80_bank44_addr = ((8'sd111 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s82_bank37_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s82_bank37_addr = ((8'sd112 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s85_bank38_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s85_bank38_addr = ((8'sd113 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s88_bank39_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s88_bank39_addr = ((8'sd114 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s90_bank40_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s90_bank40_addr = ((8'sd115 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s92_bank41_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s92_bank41_addr = ((8'sd116 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s95_bank42_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s95_bank42_addr = ((8'sd117 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s98_bank43_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s98_bank43_addr = ((8'sd118 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s100_bank44_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s100_bank44_addr = ((8'sd119 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s102_bank37_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s102_bank37_addr = ((8'sd120 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s105_bank38_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s105_bank38_addr = ((8'sd121 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s108_bank39_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s108_bank39_addr = ((8'sd122 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s110_bank40_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s110_bank40_addr = ((8'sd123 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s112_bank41_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s112_bank41_addr = ((8'sd124 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s115_bank42_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s115_bank42_addr = ((8'sd125 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s118_bank43_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s118_bank43_addr = ((8'sd126 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s120_bank44_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s120_bank44_addr = ((8'sd127 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s122_bank37_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s122_bank37_addr = ((9'sd128 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s125_bank38_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s125_bank38_addr = ((9'sd129 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s128_bank39_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s128_bank39_addr = ((9'sd130 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s130_bank40_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s130_bank40_addr = ((9'sd131 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s132_bank41_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s132_bank41_addr = ((9'sd132 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s135_bank42_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s135_bank42_addr = ((9'sd133 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s138_bank43_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s138_bank43_addr = ((9'sd134 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s140_bank44_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s140_bank44_addr = ((9'sd135 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000129_c0_s142_bank37_en = (blk26000129_r0_live && blk26000129_commit[0]);
wire [4:0] memory_commands_blk26000129_c0_s142_bank37_addr = ((9'sd136 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000134_c0_s0_bank37_en = (blk26000134_r0_live && blk26000134_commit[0]);
wire [4:0] memory_commands_blk26000134_c0_s0_bank37_addr = ((9'sd144 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000134_c0_s1_bank38_en = (blk26000134_r0_live && blk26000134_commit[0]);
wire [4:0] memory_commands_blk26000134_c0_s1_bank38_addr = ((9'sd145 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000134_c0_s2_bank39_en = (blk26000134_r0_live && blk26000134_commit[0]);
wire [4:0] memory_commands_blk26000134_c0_s2_bank39_addr = ((9'sd146 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000134_c0_s3_bank40_en = (blk26000134_r0_live && blk26000134_commit[0]);
wire [4:0] memory_commands_blk26000134_c0_s3_bank40_addr = ((9'sd147 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000134_c0_s5_bank41_en = (blk26000134_r0_live && blk26000134_commit[0]);
wire [4:0] memory_commands_blk26000134_c0_s5_bank41_addr = ((9'sd148 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000134_c0_s8_bank42_en = (blk26000134_r0_live && blk26000134_commit[0]);
wire [4:0] memory_commands_blk26000134_c0_s8_bank42_addr = ((9'sd149 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000134_c0_s11_bank43_en = (blk26000134_r0_live && blk26000134_commit[0]);
wire [4:0] memory_commands_blk26000134_c0_s11_bank43_addr = ((9'sd150 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000134_c0_s13_bank44_en = (blk26000134_r0_live && blk26000134_commit[0]);
wire [4:0] memory_commands_blk26000134_c0_s13_bank44_addr = ((9'sd151 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s1_bank37_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s1_bank37_addr = ((9'sd152 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s4_bank38_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s4_bank38_addr = ((9'sd153 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s7_bank39_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s7_bank39_addr = ((9'sd154 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s9_bank40_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s9_bank40_addr = ((9'sd155 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s11_bank41_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s11_bank41_addr = ((9'sd156 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s14_bank42_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s14_bank42_addr = ((9'sd157 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s17_bank43_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s17_bank43_addr = ((9'sd158 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s19_bank44_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s19_bank44_addr = ((9'sd159 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s21_bank37_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s21_bank37_addr = ((9'sd160 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s24_bank38_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s24_bank38_addr = ((9'sd161 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s27_bank39_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s27_bank39_addr = ((9'sd162 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s29_bank40_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s29_bank40_addr = ((9'sd163 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s31_bank41_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s31_bank41_addr = ((9'sd164 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s34_bank42_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s34_bank42_addr = ((9'sd165 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s37_bank43_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s37_bank43_addr = ((9'sd166 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s39_bank44_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s39_bank44_addr = ((9'sd167 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s42_bank37_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s42_bank37_addr = ((9'sd168 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s45_bank38_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s45_bank38_addr = ((9'sd169 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s48_bank39_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s48_bank39_addr = ((9'sd170 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s50_bank40_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s50_bank40_addr = ((9'sd171 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s52_bank41_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s52_bank41_addr = ((9'sd172 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s55_bank42_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s55_bank42_addr = ((9'sd173 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s58_bank43_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s58_bank43_addr = ((9'sd174 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s60_bank44_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s60_bank44_addr = ((9'sd175 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s62_bank37_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s62_bank37_addr = ((9'sd176 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s65_bank38_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s65_bank38_addr = ((9'sd177 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s68_bank39_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s68_bank39_addr = ((9'sd178 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s70_bank40_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s70_bank40_addr = ((9'sd179 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s72_bank41_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s72_bank41_addr = ((9'sd180 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s75_bank42_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s75_bank42_addr = ((9'sd181 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s78_bank43_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s78_bank43_addr = ((9'sd182 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s80_bank44_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s80_bank44_addr = ((9'sd183 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s82_bank37_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s82_bank37_addr = ((9'sd184 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s85_bank38_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s85_bank38_addr = ((9'sd185 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s88_bank39_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s88_bank39_addr = ((9'sd186 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s90_bank40_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s90_bank40_addr = ((9'sd187 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s92_bank41_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s92_bank41_addr = ((9'sd188 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s95_bank42_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s95_bank42_addr = ((9'sd189 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s98_bank43_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s98_bank43_addr = ((9'sd190 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s100_bank44_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s100_bank44_addr = ((9'sd191 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s102_bank37_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s102_bank37_addr = ((9'sd192 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s105_bank38_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s105_bank38_addr = ((9'sd193 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s108_bank39_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s108_bank39_addr = ((9'sd194 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s110_bank40_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s110_bank40_addr = ((9'sd195 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s112_bank41_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s112_bank41_addr = ((9'sd196 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s115_bank42_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s115_bank42_addr = ((9'sd197 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s118_bank43_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s118_bank43_addr = ((9'sd198 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s120_bank44_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s120_bank44_addr = ((9'sd199 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s122_bank37_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s122_bank37_addr = ((9'sd200 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s125_bank38_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s125_bank38_addr = ((9'sd201 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s128_bank39_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s128_bank39_addr = ((9'sd202 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s130_bank40_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s130_bank40_addr = ((9'sd203 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s132_bank41_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s132_bank41_addr = ((9'sd204 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s135_bank42_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s135_bank42_addr = ((9'sd205 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s138_bank43_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s138_bank43_addr = ((9'sd206 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s140_bank44_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s140_bank44_addr = ((9'sd207 >> 3)) & 5'h1f;
wire [0:0] memory_commands_blk26000136_c0_s142_bank37_en = (blk26000136_r0_live && blk26000136_commit[0]);
wire [4:0] memory_commands_blk26000136_c0_s142_bank37_addr = ((9'sd208 >> 3)) & 5'h1f;
wire [0:0] memory_commands_bank37_p0_address_enc0_0 = (|{blk26000020_r0_c0_active, blk26000039_r0_live, blk26000053_r0_live, blk26000064_r0_live, blk26000091_r0_live, blk26000110_r0_live});
wire [0:0] memory_commands_bank37_p0_address_enc0_1 = (|{blk26000122_r0_live, blk26000129_r0_live, blk26000136_r0_live});
wire [0:0] memory_commands_bank37_p0_address_enc0_2 = (|{memory_commands_bank37_p0_address_enc0_0, memory_commands_bank37_p0_address_enc0_1});
wire [0:0] memory_commands_bank37_p0_address_enc1_3 = (|{blk26000028_r0_live, blk26000039_r0_live, blk26000056_r0_live, blk26000064_r0_live, blk26000098_r0_live, blk26000110_r0_live});
wire [0:0] memory_commands_bank37_p0_address_enc1_4 = (|{blk26000127_r0_live, blk26000129_r0_live});
wire [0:0] memory_commands_bank37_p0_address_enc1_5 = (|{memory_commands_bank37_p0_address_enc1_3, memory_commands_bank37_p0_address_enc1_4});
wire [0:0] memory_commands_bank37_p0_address_enc2_6 = (|{blk26000047_r0_live, blk26000053_r0_live, blk26000056_r0_live, blk26000064_r0_live, blk26000120_r0_live, blk26000122_r0_live});
wire [0:0] memory_commands_bank37_p0_address_enc2_8 = (|{memory_commands_bank37_p0_address_enc2_6, memory_commands_bank37_p0_address_enc1_4});
wire [0:0] memory_commands_bank37_p0_address_enc3_9 = (|{blk26000066_r0_live, blk26000091_r0_live, blk26000098_r0_live, blk26000110_r0_live, blk26000120_r0_live, blk26000122_r0_live});
wire [0:0] memory_commands_bank37_p0_address_enc3_11 = (|{memory_commands_bank37_p0_address_enc3_9, memory_commands_bank37_p0_address_enc1_4});
wire [0:0] memory_commands_bank37_p0_address_enc4_12 = (|{blk26000134_r0_live, blk26000136_r0_live});
wire [4:0] memory_commands_bank37_p0_address_bm13 = (memory_commands_bank37_p0_address_enc0_2 ? memory_commands_blk26000020_c0_s5_bank37_addr : memory_commands_blk26000000_c0_s0_bank37_addr);
wire [4:0] memory_commands_bank37_p0_address_bm14 = (memory_commands_bank37_p0_address_enc0_2 ? memory_commands_blk26000039_c0_s4_bank37_addr : memory_commands_blk26000028_c0_s9_bank37_addr);
wire [4:0] memory_commands_bank37_p0_address_bm15 = (memory_commands_bank37_p0_address_enc0_2 ? memory_commands_blk26000053_c0_s1_bank37_addr : memory_commands_blk26000047_c0_s0_bank37_addr);
wire [4:0] memory_commands_bank37_p0_address_bm16 = (memory_commands_bank37_p0_address_enc0_2 ? memory_commands_blk26000064_c0_s2_bank37_addr : memory_commands_blk26000056_c0_s4_bank37_addr);
wire [4:0] memory_commands_bank37_p0_address_bm17 = (memory_commands_bank37_p0_address_enc0_2 ? memory_commands_blk26000091_c0_s29_bank37_addr : memory_commands_blk26000066_c0_s30_bank37_addr);
wire [4:0] memory_commands_bank37_p0_address_bm18 = (memory_commands_bank37_p0_address_enc0_2 ? memory_commands_blk26000110_c0_s0_bank37_addr : memory_commands_blk26000098_c0_s0_bank37_addr);
wire [4:0] memory_commands_bank37_p0_address_bm19 = (memory_commands_bank37_p0_address_enc0_2 ? memory_commands_blk26000122_c0_s1_bank37_addr : memory_commands_blk26000120_c0_s0_bank37_addr);
wire [4:0] memory_commands_bank37_p0_address_bm20 = (memory_commands_bank37_p0_address_enc0_2 ? memory_commands_blk26000129_c0_s1_bank37_addr : memory_commands_blk26000127_c0_s0_bank37_addr);
wire [4:0] memory_commands_bank37_p0_address_bm21 = (memory_commands_bank37_p0_address_enc0_2 ? memory_commands_blk26000136_c0_s1_bank37_addr : memory_commands_blk26000134_c0_s0_bank37_addr);
wire [4:0] memory_commands_bank37_p0_address_bm22 = (memory_commands_bank37_p0_address_enc1_5 ? memory_commands_bank37_p0_address_bm14 : memory_commands_bank37_p0_address_bm13);
wire [4:0] memory_commands_bank37_p0_address_bm23 = (memory_commands_bank37_p0_address_enc1_5 ? memory_commands_bank37_p0_address_bm16 : memory_commands_bank37_p0_address_bm15);
wire [4:0] memory_commands_bank37_p0_address_bm24 = (memory_commands_bank37_p0_address_enc1_5 ? memory_commands_bank37_p0_address_bm18 : memory_commands_bank37_p0_address_bm17);
wire [4:0] memory_commands_bank37_p0_address_bm25 = (memory_commands_bank37_p0_address_enc1_5 ? memory_commands_bank37_p0_address_bm20 : memory_commands_bank37_p0_address_bm19);
wire [4:0] memory_commands_bank37_p0_address_bm26 = (memory_commands_bank37_p0_address_enc2_8 ? memory_commands_bank37_p0_address_bm23 : memory_commands_bank37_p0_address_bm22);
wire [4:0] memory_commands_bank37_p0_address_bm27 = (memory_commands_bank37_p0_address_enc2_8 ? memory_commands_bank37_p0_address_bm25 : memory_commands_bank37_p0_address_bm24);
wire [4:0] memory_commands_bank37_p0_address_bm28 = (memory_commands_bank37_p0_address_enc3_11 ? memory_commands_bank37_p0_address_bm27 : memory_commands_bank37_p0_address_bm26);
wire [4:0] memory_commands_bank37_p0_address_bm29 = (memory_commands_bank37_p0_address_enc4_12 ? memory_commands_bank37_p0_address_bm21 : memory_commands_bank37_p0_address_bm28);
wire [0:0] memory_commands_bank37_p0_data_enc0_0 = (|{blk26000028_r0_live, blk26000098_r0_live, blk26000120_r0_live, blk26000127_r0_live, blk26000134_r0_live});
wire [0:0] memory_commands_bank37_p0_data_enc1_1 = (|{blk26000047_r0_live, blk26000098_r0_live, blk26000122_r0_live, blk26000127_r0_live, blk26000136_r0_live});
wire [0:0] memory_commands_bank37_p0_data_enc2_2 = (|{blk26000110_r0_live, blk26000120_r0_live, blk26000122_r0_live, blk26000127_r0_live});
wire [0:0] memory_commands_bank37_p0_data_enc3_3 = (|{blk26000129_r0_live, blk26000134_r0_live, blk26000136_r0_live});
wire [7:0] memory_commands_bank37_p0_data_bm4 = (memory_commands_bank37_p0_data_enc0_0 ? 8'd2 : 8'd0);
wire [7:0] memory_commands_bank37_p0_data_bm5 = (memory_commands_bank37_p0_data_enc0_0 ? 8'd2 : 8'd0);
wire [7:0] memory_commands_bank37_p0_data_bm6 = (memory_commands_bank37_p0_data_enc0_0 ? 8'd1 : 8'd2);
wire [7:0] memory_commands_bank37_p0_data_bm7 = (memory_commands_bank37_p0_data_enc0_0 ? 8'd1 : store_b122_c0_s1_payload_use_e0);
wire [7:0] memory_commands_bank37_p0_data_bm8 = (memory_commands_bank37_p0_data_enc0_0 ? 8'd1 : store_b129_c0_s1_payload_use_e0);
wire [7:0] memory_commands_bank37_p0_data_bm9 = (memory_commands_bank37_p0_data_enc1_1 ? memory_commands_bank37_p0_data_bm5 : memory_commands_bank37_p0_data_bm4);
wire [7:0] memory_commands_bank37_p0_data_bm10 = (memory_commands_bank37_p0_data_enc1_1 ? memory_commands_bank37_p0_data_bm7 : memory_commands_bank37_p0_data_bm6);
wire [7:0] memory_commands_bank37_p0_data_bm11 = (memory_commands_bank37_p0_data_enc1_1 ? store_b136_c0_s1_payload_use_e0 : memory_commands_bank37_p0_data_bm8);
wire [7:0] memory_commands_bank37_p0_data_bm12 = (memory_commands_bank37_p0_data_enc2_2 ? memory_commands_bank37_p0_data_bm10 : memory_commands_bank37_p0_data_bm9);
wire [7:0] memory_commands_bank37_p0_data_bm13 = (memory_commands_bank37_p0_data_enc3_3 ? memory_commands_bank37_p0_data_bm11 : memory_commands_bank37_p0_data_bm12);
wire [0:0] memory_commands_bank37_p0_en = (((((((((((((((((memory_commands_blk26000000_c0_s0_bank37_en | memory_commands_blk26000020_c0_s5_bank37_en) | memory_commands_blk26000028_c0_s9_bank37_en) | memory_commands_blk26000039_c0_s4_bank37_en) | memory_commands_blk26000047_c0_s0_bank37_en) | memory_commands_blk26000053_c0_s1_bank37_en) | memory_commands_blk26000056_c0_s4_bank37_en) | memory_commands_blk26000064_c0_s2_bank37_en) | memory_commands_blk26000066_c0_s30_bank37_en) | memory_commands_blk26000091_c0_s29_bank37_en) | memory_commands_blk26000098_c0_s0_bank37_en) | memory_commands_blk26000110_c0_s0_bank37_en) | memory_commands_blk26000120_c0_s0_bank37_en) | memory_commands_blk26000122_c0_s1_bank37_en) | memory_commands_blk26000127_c0_s0_bank37_en) | memory_commands_blk26000129_c0_s1_bank37_en) | memory_commands_blk26000134_c0_s0_bank37_en) | memory_commands_blk26000136_c0_s1_bank37_en);
wire [0:0] memory_commands_bank37_p0_we = ((((((((((memory_commands_blk26000000_c0_s0_bank37_en | memory_commands_blk26000028_c0_s9_bank37_en) | memory_commands_blk26000047_c0_s0_bank37_en) | memory_commands_blk26000098_c0_s0_bank37_en) | memory_commands_blk26000110_c0_s0_bank37_en) | memory_commands_blk26000120_c0_s0_bank37_en) | memory_commands_blk26000122_c0_s1_bank37_en) | memory_commands_blk26000127_c0_s0_bank37_en) | memory_commands_blk26000129_c0_s1_bank37_en) | memory_commands_blk26000134_c0_s0_bank37_en) | memory_commands_blk26000136_c0_s1_bank37_en);
wire [4:0] memory_commands_bank37_p1_address_0_value = (blk26000000_r0_live ? memory_commands_blk26000000_c0_s4_bank37_addr : memory_commands_blk26000066_c0_s31_bank37_addr);
wire [0:0] memory_commands_bank37_p1_address_0_valid = (blk26000000_r0_live | blk26000066_r0_live);
wire [4:0] memory_commands_bank37_p1_address_1_value = (blk26000091_r0_live ? memory_commands_blk26000091_c0_s65_bank37_addr : memory_commands_blk26000122_c0_s21_bank37_addr);
wire [0:0] memory_commands_bank37_p1_address_1_valid = (blk26000091_r0_live | blk26000122_r0_live);
wire [4:0] memory_commands_bank37_p1_address_2_value = (blk26000129_r0_live ? memory_commands_blk26000129_c0_s21_bank37_addr : memory_commands_blk26000136_c0_s21_bank37_addr);
wire [4:0] memory_commands_bank37_p1_address_3_value = (memory_commands_bank37_p1_address_0_valid ? memory_commands_bank37_p1_address_0_value : memory_commands_bank37_p1_address_1_value);
wire [0:0] memory_commands_bank37_p1_address_3_valid = (memory_commands_bank37_p1_address_0_valid | memory_commands_bank37_p1_address_1_valid);
wire [4:0] memory_commands_bank37_p1_address_4_value = (memory_commands_bank37_p1_address_3_valid ? memory_commands_bank37_p1_address_3_value : memory_commands_bank37_p1_address_2_value);
wire [7:0] memory_commands_bank37_p1_data_0_value = (blk26000000_r0_live ? 8'd2 : store_b122_c0_s21_payload_use_e0);
wire [0:0] memory_commands_bank37_p1_data_0_valid = (blk26000000_r0_live | blk26000122_r0_live);
wire [7:0] memory_commands_bank37_p1_data_1_value = (blk26000129_r0_live ? store_b129_c0_s21_payload_use_e0 : store_b136_c0_s21_payload_use_e0);
wire [7:0] memory_commands_bank37_p1_data_2_value = (memory_commands_bank37_p1_data_0_valid ? memory_commands_bank37_p1_data_0_value : memory_commands_bank37_p1_data_1_value);
wire [0:0] memory_commands_bank37_p1_en = (((((memory_commands_blk26000000_c0_s4_bank37_en | memory_commands_blk26000066_c0_s31_bank37_en) | memory_commands_blk26000091_c0_s65_bank37_en) | memory_commands_blk26000122_c0_s21_bank37_en) | memory_commands_blk26000129_c0_s21_bank37_en) | memory_commands_blk26000136_c0_s21_bank37_en);
wire [0:0] memory_commands_bank37_p1_we = (((memory_commands_blk26000000_c0_s4_bank37_en | memory_commands_blk26000122_c0_s21_bank37_en) | memory_commands_blk26000129_c0_s21_bank37_en) | memory_commands_blk26000136_c0_s21_bank37_en);
wire [4:0] memory_commands_bank37_p2_address_0_value = (blk26000000_r0_live ? memory_commands_blk26000000_c0_s5_bank37_addr : memory_commands_blk26000091_c0_s101_bank37_addr);
wire [0:0] memory_commands_bank37_p2_address_0_valid = (blk26000000_r0_live | blk26000091_r0_live);
wire [4:0] memory_commands_bank37_p2_address_1_value = (blk26000122_r0_live ? memory_commands_blk26000122_c0_s42_bank37_addr : memory_commands_blk26000129_c0_s42_bank37_addr);
wire [0:0] memory_commands_bank37_p2_address_1_valid = (blk26000122_r0_live | blk26000129_r0_live);
wire [4:0] memory_commands_bank37_p2_address_2_value = (memory_commands_bank37_p2_address_0_valid ? memory_commands_bank37_p2_address_0_value : memory_commands_bank37_p2_address_1_value);
wire [0:0] memory_commands_bank37_p2_address_2_valid = (memory_commands_bank37_p2_address_0_valid | memory_commands_bank37_p2_address_1_valid);
wire [4:0] memory_commands_bank37_p2_address_3_value = (memory_commands_bank37_p2_address_2_valid ? memory_commands_bank37_p2_address_2_value : memory_commands_blk26000136_c0_s42_bank37_addr);
wire [7:0] memory_commands_bank37_p2_data_0_value = (blk26000000_r0_live ? 8'd0 : store_b122_c0_s42_payload_use_e0);
wire [0:0] memory_commands_bank37_p2_data_0_valid = (blk26000000_r0_live | blk26000122_r0_live);
wire [7:0] memory_commands_bank37_p2_data_1_value = (blk26000129_r0_live ? store_b129_c0_s42_payload_use_e0 : store_b136_c0_s42_payload_use_e0);
wire [7:0] memory_commands_bank37_p2_data_2_value = (memory_commands_bank37_p2_data_0_valid ? memory_commands_bank37_p2_data_0_value : memory_commands_bank37_p2_data_1_value);
wire [0:0] memory_commands_bank37_p2_en = ((((memory_commands_blk26000000_c0_s5_bank37_en | memory_commands_blk26000091_c0_s101_bank37_en) | memory_commands_blk26000122_c0_s42_bank37_en) | memory_commands_blk26000129_c0_s42_bank37_en) | memory_commands_blk26000136_c0_s42_bank37_en);
wire [0:0] memory_commands_bank37_p2_we = (((memory_commands_blk26000000_c0_s5_bank37_en | memory_commands_blk26000122_c0_s42_bank37_en) | memory_commands_blk26000129_c0_s42_bank37_en) | memory_commands_blk26000136_c0_s42_bank37_en);
wire [4:0] memory_commands_bank37_p3_address_0_value = (blk26000000_r0_live ? memory_commands_blk26000000_c0_s9_bank37_addr : memory_commands_blk26000091_c0_s137_bank37_addr);
wire [0:0] memory_commands_bank37_p3_address_0_valid = (blk26000000_r0_live | blk26000091_r0_live);
wire [4:0] memory_commands_bank37_p3_address_1_value = (blk26000122_r0_live ? memory_commands_blk26000122_c0_s62_bank37_addr : memory_commands_blk26000129_c0_s62_bank37_addr);
wire [0:0] memory_commands_bank37_p3_address_1_valid = (blk26000122_r0_live | blk26000129_r0_live);
wire [4:0] memory_commands_bank37_p3_address_2_value = (memory_commands_bank37_p3_address_0_valid ? memory_commands_bank37_p3_address_0_value : memory_commands_bank37_p3_address_1_value);
wire [0:0] memory_commands_bank37_p3_address_2_valid = (memory_commands_bank37_p3_address_0_valid | memory_commands_bank37_p3_address_1_valid);
wire [4:0] memory_commands_bank37_p3_address_3_value = (memory_commands_bank37_p3_address_2_valid ? memory_commands_bank37_p3_address_2_value : memory_commands_blk26000136_c0_s62_bank37_addr);
wire [7:0] memory_commands_bank37_p3_data_0_value = (blk26000000_r0_live ? 8'd2 : store_b122_c0_s62_payload_use_e0);
wire [0:0] memory_commands_bank37_p3_data_0_valid = (blk26000000_r0_live | blk26000122_r0_live);
wire [7:0] memory_commands_bank37_p3_data_1_value = (blk26000129_r0_live ? store_b129_c0_s62_payload_use_e0 : store_b136_c0_s62_payload_use_e0);
wire [7:0] memory_commands_bank37_p3_data_2_value = (memory_commands_bank37_p3_data_0_valid ? memory_commands_bank37_p3_data_0_value : memory_commands_bank37_p3_data_1_value);
wire [0:0] memory_commands_bank37_p3_en = ((((memory_commands_blk26000000_c0_s9_bank37_en | memory_commands_blk26000091_c0_s137_bank37_en) | memory_commands_blk26000122_c0_s62_bank37_en) | memory_commands_blk26000129_c0_s62_bank37_en) | memory_commands_blk26000136_c0_s62_bank37_en);
wire [0:0] memory_commands_bank37_p3_we = (((memory_commands_blk26000000_c0_s9_bank37_en | memory_commands_blk26000122_c0_s62_bank37_en) | memory_commands_blk26000129_c0_s62_bank37_en) | memory_commands_blk26000136_c0_s62_bank37_en);
wire [4:0] memory_commands_bank37_p4_address_0_value = (blk26000000_r0_live ? memory_commands_blk26000000_c0_s10_bank37_addr : memory_commands_blk26000122_c0_s82_bank37_addr);
wire [0:0] memory_commands_bank37_p4_address_0_valid = (blk26000000_r0_live | blk26000122_r0_live);
wire [4:0] memory_commands_bank37_p4_address_1_value = (blk26000129_r0_live ? memory_commands_blk26000129_c0_s82_bank37_addr : memory_commands_blk26000136_c0_s82_bank37_addr);
wire [4:0] memory_commands_bank37_p4_address_2_value = (memory_commands_bank37_p4_address_0_valid ? memory_commands_bank37_p4_address_0_value : memory_commands_bank37_p4_address_1_value);
wire [7:0] memory_commands_bank37_p4_data_0_value = (blk26000000_r0_live ? 8'd0 : store_b122_c0_s82_payload_use_e0);
wire [0:0] memory_commands_bank37_p4_data_0_valid = (blk26000000_r0_live | blk26000122_r0_live);
wire [7:0] memory_commands_bank37_p4_data_1_value = (blk26000129_r0_live ? store_b129_c0_s82_payload_use_e0 : store_b136_c0_s82_payload_use_e0);
wire [7:0] memory_commands_bank37_p4_data_2_value = (memory_commands_bank37_p4_data_0_valid ? memory_commands_bank37_p4_data_0_value : memory_commands_bank37_p4_data_1_value);
wire [0:0] memory_commands_bank37_p4_en = (((memory_commands_blk26000000_c0_s10_bank37_en | memory_commands_blk26000122_c0_s82_bank37_en) | memory_commands_blk26000129_c0_s82_bank37_en) | memory_commands_blk26000136_c0_s82_bank37_en);
wire [4:0] memory_commands_bank37_p5_address_0_value = (blk26000000_r0_live ? memory_commands_blk26000000_c0_s14_bank37_addr : memory_commands_blk26000122_c0_s102_bank37_addr);
wire [0:0] memory_commands_bank37_p5_address_0_valid = (blk26000000_r0_live | blk26000122_r0_live);
wire [4:0] memory_commands_bank37_p5_address_1_value = (blk26000129_r0_live ? memory_commands_blk26000129_c0_s102_bank37_addr : memory_commands_blk26000136_c0_s102_bank37_addr);
wire [4:0] memory_commands_bank37_p5_address_2_value = (memory_commands_bank37_p5_address_0_valid ? memory_commands_bank37_p5_address_0_value : memory_commands_bank37_p5_address_1_value);
wire [7:0] memory_commands_bank37_p5_data_0_value = (blk26000000_r0_live ? 8'd2 : store_b122_c0_s102_payload_use_e0);
wire [0:0] memory_commands_bank37_p5_data_0_valid = (blk26000000_r0_live | blk26000122_r0_live);
wire [7:0] memory_commands_bank37_p5_data_1_value = (blk26000129_r0_live ? store_b129_c0_s102_payload_use_e0 : store_b136_c0_s102_payload_use_e0);
wire [7:0] memory_commands_bank37_p5_data_2_value = (memory_commands_bank37_p5_data_0_valid ? memory_commands_bank37_p5_data_0_value : memory_commands_bank37_p5_data_1_value);
wire [0:0] memory_commands_bank37_p5_en = (((memory_commands_blk26000000_c0_s14_bank37_en | memory_commands_blk26000122_c0_s102_bank37_en) | memory_commands_blk26000129_c0_s102_bank37_en) | memory_commands_blk26000136_c0_s102_bank37_en);
wire [4:0] memory_commands_bank37_p6_address_0_value = (blk26000122_r0_live ? memory_commands_blk26000122_c0_s122_bank37_addr : memory_commands_blk26000129_c0_s122_bank37_addr);
wire [0:0] memory_commands_bank37_p6_address_0_valid = (blk26000122_r0_live | blk26000129_r0_live);
wire [4:0] memory_commands_bank37_p6_address_1_value = (memory_commands_bank37_p6_address_0_valid ? memory_commands_bank37_p6_address_0_value : memory_commands_blk26000136_c0_s122_bank37_addr);
wire [7:0] memory_commands_bank37_p6_data_0_value = (blk26000122_r0_live ? store_b122_c0_s122_payload_use_e0 : store_b129_c0_s122_payload_use_e0);
wire [0:0] memory_commands_bank37_p6_data_0_valid = (blk26000122_r0_live | blk26000129_r0_live);
wire [7:0] memory_commands_bank37_p6_data_1_value = (memory_commands_bank37_p6_data_0_valid ? memory_commands_bank37_p6_data_0_value : store_b136_c0_s122_payload_use_e0);
wire [0:0] memory_commands_bank37_p6_en = ((memory_commands_blk26000122_c0_s122_bank37_en | memory_commands_blk26000129_c0_s122_bank37_en) | memory_commands_blk26000136_c0_s122_bank37_en);
wire [4:0] memory_commands_bank37_p7_address_0_value = (blk26000122_r0_live ? memory_commands_blk26000122_c0_s142_bank37_addr : memory_commands_blk26000129_c0_s142_bank37_addr);
wire [0:0] memory_commands_bank37_p7_address_0_valid = (blk26000122_r0_live | blk26000129_r0_live);
wire [4:0] memory_commands_bank37_p7_address_1_value = (memory_commands_bank37_p7_address_0_valid ? memory_commands_bank37_p7_address_0_value : memory_commands_blk26000136_c0_s142_bank37_addr);
wire [7:0] memory_commands_bank37_p7_data_0_value = (blk26000122_r0_live ? store_b122_c0_s142_payload_use_e0 : store_b129_c0_s142_payload_use_e0);
wire [0:0] memory_commands_bank37_p7_data_0_valid = (blk26000122_r0_live | blk26000129_r0_live);
wire [7:0] memory_commands_bank37_p7_data_1_value = (memory_commands_bank37_p7_data_0_valid ? memory_commands_bank37_p7_data_0_value : store_b136_c0_s142_payload_use_e0);
wire [0:0] memory_commands_bank37_p7_en = ((memory_commands_blk26000122_c0_s142_bank37_en | memory_commands_blk26000129_c0_s142_bank37_en) | memory_commands_blk26000136_c0_s142_bank37_en);
assign bank_37_p0_en = memory_commands_bank37_p0_en;
assign bank_37_p0_we = memory_commands_bank37_p0_we;
assign bank_37_p0_addr = memory_commands_bank37_p0_address_bm29;
assign bank_37_p0_wdata = memory_commands_bank37_p0_data_bm13;
assign bank_37_p1_en = memory_commands_bank37_p1_en;
assign bank_37_p1_we = memory_commands_bank37_p1_we;
assign bank_37_p1_addr = memory_commands_bank37_p1_address_4_value;
assign bank_37_p1_wdata = memory_commands_bank37_p1_data_2_value;
assign bank_37_p2_en = memory_commands_bank37_p2_en;
assign bank_37_p2_we = memory_commands_bank37_p2_we;
assign bank_37_p2_addr = memory_commands_bank37_p2_address_3_value;
assign bank_37_p2_wdata = memory_commands_bank37_p2_data_2_value;
assign bank_37_p3_en = memory_commands_bank37_p3_en;
assign bank_37_p3_we = memory_commands_bank37_p3_we;
assign bank_37_p3_addr = memory_commands_bank37_p3_address_3_value;
assign bank_37_p3_wdata = memory_commands_bank37_p3_data_2_value;
assign bank_37_p4_en = memory_commands_bank37_p4_en;
assign bank_37_p4_we = memory_commands_bank37_p4_en;
assign bank_37_p4_addr = memory_commands_bank37_p4_address_2_value;
assign bank_37_p4_wdata = memory_commands_bank37_p4_data_2_value;
assign bank_37_p5_en = memory_commands_bank37_p5_en;
assign bank_37_p5_we = memory_commands_bank37_p5_en;
assign bank_37_p5_addr = memory_commands_bank37_p5_address_2_value;
assign bank_37_p5_wdata = memory_commands_bank37_p5_data_2_value;
assign bank_37_p6_en = memory_commands_bank37_p6_en;
assign bank_37_p6_we = memory_commands_bank37_p6_en;
assign bank_37_p6_addr = memory_commands_bank37_p6_address_1_value;
assign bank_37_p6_wdata = memory_commands_bank37_p6_data_1_value;
assign bank_37_p7_en = memory_commands_bank37_p7_en;
assign bank_37_p7_we = memory_commands_bank37_p7_en;
assign bank_37_p7_addr = memory_commands_bank37_p7_address_1_value;
assign bank_37_p7_wdata = memory_commands_bank37_p7_data_1_value;
assign bank_38_p0_en = memory_commands_blk26000000_c0_s1_bank38_en;
assign bank_38_p0_we = memory_commands_blk26000000_c0_s1_bank38_en;
assign bank_38_p0_addr = memory_commands_blk26000000_c0_s1_bank38_addr;
assign bank_38_p1_en = memory_commands_blk26000000_c0_s6_bank38_en;
assign bank_38_p1_we = memory_commands_blk26000000_c0_s6_bank38_en;
assign bank_38_p1_addr = memory_commands_blk26000000_c0_s6_bank38_addr;
assign bank_38_p2_en = memory_commands_blk26000000_c0_s11_bank38_en;
assign bank_38_p2_we = memory_commands_blk26000000_c0_s11_bank38_en;
assign bank_38_p2_addr = memory_commands_blk26000000_c0_s11_bank38_addr;
assign bank_38_p3_en = memory_commands_blk26000020_c0_s8_bank38_en;
assign bank_38_p3_addr = memory_commands_blk26000020_c0_s8_bank38_addr;
assign bank_38_p4_en = memory_commands_blk26000039_c0_s6_bank38_en;
assign bank_38_p4_addr = memory_commands_blk26000039_c0_s6_bank38_addr;
assign bank_38_p5_en = memory_commands_blk26000047_c0_s1_bank38_en;
assign bank_38_p5_we = memory_commands_blk26000047_c0_s1_bank38_en;
assign bank_38_p5_addr = memory_commands_blk26000047_c0_s1_bank38_addr;
assign bank_38_p6_en = memory_commands_blk26000064_c0_s5_bank38_en;
assign bank_38_p6_addr = memory_commands_blk26000064_c0_s5_bank38_addr;
assign bank_38_p7_en = memory_commands_blk26000066_c0_s32_bank38_en;
assign bank_38_p7_addr = memory_commands_blk26000066_c0_s32_bank38_addr;
assign bank_38_p8_en = memory_commands_blk26000091_c0_s32_bank38_en;
assign bank_38_p8_addr = memory_commands_blk26000091_c0_s32_bank38_addr;
assign bank_38_p9_en = memory_commands_blk26000091_c0_s68_bank38_en;
assign bank_38_p9_addr = memory_commands_blk26000091_c0_s68_bank38_addr;
assign bank_38_p10_en = memory_commands_blk26000091_c0_s104_bank38_en;
assign bank_38_p10_addr = memory_commands_blk26000091_c0_s104_bank38_addr;
assign bank_38_p11_en = memory_commands_blk26000091_c0_s140_bank38_en;
assign bank_38_p11_addr = memory_commands_blk26000091_c0_s140_bank38_addr;
assign bank_38_p12_en = memory_commands_blk26000120_c0_s1_bank38_en;
assign bank_38_p12_we = memory_commands_blk26000120_c0_s1_bank38_en;
assign bank_38_p12_addr = memory_commands_blk26000120_c0_s1_bank38_addr;
assign bank_38_p13_en = memory_commands_blk26000122_c0_s4_bank38_en;
assign bank_38_p13_we = memory_commands_blk26000122_c0_s4_bank38_en;
assign bank_38_p13_addr = memory_commands_blk26000122_c0_s4_bank38_addr;
assign bank_38_p14_en = memory_commands_blk26000122_c0_s24_bank38_en;
assign bank_38_p14_we = memory_commands_blk26000122_c0_s24_bank38_en;
assign bank_38_p14_addr = memory_commands_blk26000122_c0_s24_bank38_addr;
assign bank_38_p15_en = memory_commands_blk26000122_c0_s45_bank38_en;
assign bank_38_p15_we = memory_commands_blk26000122_c0_s45_bank38_en;
assign bank_38_p15_addr = memory_commands_blk26000122_c0_s45_bank38_addr;
assign bank_38_p16_en = memory_commands_blk26000122_c0_s65_bank38_en;
assign bank_38_p16_we = memory_commands_blk26000122_c0_s65_bank38_en;
assign bank_38_p16_addr = memory_commands_blk26000122_c0_s65_bank38_addr;
assign bank_38_p17_en = memory_commands_blk26000122_c0_s85_bank38_en;
assign bank_38_p17_we = memory_commands_blk26000122_c0_s85_bank38_en;
assign bank_38_p17_addr = memory_commands_blk26000122_c0_s85_bank38_addr;
assign bank_38_p18_en = memory_commands_blk26000122_c0_s105_bank38_en;
assign bank_38_p18_we = memory_commands_blk26000122_c0_s105_bank38_en;
assign bank_38_p18_addr = memory_commands_blk26000122_c0_s105_bank38_addr;
assign bank_38_p19_en = memory_commands_blk26000122_c0_s125_bank38_en;
assign bank_38_p19_we = memory_commands_blk26000122_c0_s125_bank38_en;
assign bank_38_p19_addr = memory_commands_blk26000122_c0_s125_bank38_addr;
assign bank_38_p20_en = memory_commands_blk26000127_c0_s1_bank38_en;
assign bank_38_p20_we = memory_commands_blk26000127_c0_s1_bank38_en;
assign bank_38_p20_addr = memory_commands_blk26000127_c0_s1_bank38_addr;
assign bank_38_p21_en = memory_commands_blk26000129_c0_s4_bank38_en;
assign bank_38_p21_we = memory_commands_blk26000129_c0_s4_bank38_en;
assign bank_38_p21_addr = memory_commands_blk26000129_c0_s4_bank38_addr;
assign bank_38_p22_en = memory_commands_blk26000129_c0_s24_bank38_en;
assign bank_38_p22_we = memory_commands_blk26000129_c0_s24_bank38_en;
assign bank_38_p22_addr = memory_commands_blk26000129_c0_s24_bank38_addr;
assign bank_38_p23_en = memory_commands_blk26000129_c0_s45_bank38_en;
assign bank_38_p23_we = memory_commands_blk26000129_c0_s45_bank38_en;
assign bank_38_p23_addr = memory_commands_blk26000129_c0_s45_bank38_addr;
assign bank_38_p24_en = memory_commands_blk26000129_c0_s65_bank38_en;
assign bank_38_p24_we = memory_commands_blk26000129_c0_s65_bank38_en;
assign bank_38_p24_addr = memory_commands_blk26000129_c0_s65_bank38_addr;
assign bank_38_p25_en = memory_commands_blk26000129_c0_s85_bank38_en;
assign bank_38_p25_we = memory_commands_blk26000129_c0_s85_bank38_en;
assign bank_38_p25_addr = memory_commands_blk26000129_c0_s85_bank38_addr;
assign bank_38_p26_en = memory_commands_blk26000129_c0_s105_bank38_en;
assign bank_38_p26_we = memory_commands_blk26000129_c0_s105_bank38_en;
assign bank_38_p26_addr = memory_commands_blk26000129_c0_s105_bank38_addr;
assign bank_38_p27_en = memory_commands_blk26000129_c0_s125_bank38_en;
assign bank_38_p27_we = memory_commands_blk26000129_c0_s125_bank38_en;
assign bank_38_p27_addr = memory_commands_blk26000129_c0_s125_bank38_addr;
assign bank_38_p28_en = memory_commands_blk26000134_c0_s1_bank38_en;
assign bank_38_p28_we = memory_commands_blk26000134_c0_s1_bank38_en;
assign bank_38_p28_addr = memory_commands_blk26000134_c0_s1_bank38_addr;
assign bank_38_p29_en = memory_commands_blk26000136_c0_s4_bank38_en;
assign bank_38_p29_we = memory_commands_blk26000136_c0_s4_bank38_en;
assign bank_38_p29_addr = memory_commands_blk26000136_c0_s4_bank38_addr;
assign bank_38_p30_en = memory_commands_blk26000136_c0_s24_bank38_en;
assign bank_38_p30_we = memory_commands_blk26000136_c0_s24_bank38_en;
assign bank_38_p30_addr = memory_commands_blk26000136_c0_s24_bank38_addr;
assign bank_38_p31_en = memory_commands_blk26000136_c0_s45_bank38_en;
assign bank_38_p31_we = memory_commands_blk26000136_c0_s45_bank38_en;
assign bank_38_p31_addr = memory_commands_blk26000136_c0_s45_bank38_addr;
assign bank_38_p32_en = memory_commands_blk26000136_c0_s65_bank38_en;
assign bank_38_p32_we = memory_commands_blk26000136_c0_s65_bank38_en;
assign bank_38_p32_addr = memory_commands_blk26000136_c0_s65_bank38_addr;
assign bank_38_p33_en = memory_commands_blk26000136_c0_s85_bank38_en;
assign bank_38_p33_we = memory_commands_blk26000136_c0_s85_bank38_en;
assign bank_38_p33_addr = memory_commands_blk26000136_c0_s85_bank38_addr;
assign bank_38_p34_en = memory_commands_blk26000136_c0_s105_bank38_en;
assign bank_38_p34_we = memory_commands_blk26000136_c0_s105_bank38_en;
assign bank_38_p34_addr = memory_commands_blk26000136_c0_s105_bank38_addr;
assign bank_38_p35_en = memory_commands_blk26000136_c0_s125_bank38_en;
assign bank_38_p35_we = memory_commands_blk26000136_c0_s125_bank38_en;
assign bank_38_p35_addr = memory_commands_blk26000136_c0_s125_bank38_addr;
assign bank_39_p0_en = memory_commands_blk26000000_c0_s2_bank39_en;
assign bank_39_p0_we = memory_commands_blk26000000_c0_s2_bank39_en;
assign bank_39_p0_addr = memory_commands_blk26000000_c0_s2_bank39_addr;
assign bank_39_p1_en = memory_commands_blk26000000_c0_s7_bank39_en;
assign bank_39_p1_we = memory_commands_blk26000000_c0_s7_bank39_en;
assign bank_39_p1_addr = memory_commands_blk26000000_c0_s7_bank39_addr;
assign bank_39_p2_en = memory_commands_blk26000000_c0_s12_bank39_en;
assign bank_39_p2_we = memory_commands_blk26000000_c0_s12_bank39_en;
assign bank_39_p2_addr = memory_commands_blk26000000_c0_s12_bank39_addr;
assign bank_39_p3_en = memory_commands_blk26000020_c0_s13_bank39_en;
assign bank_39_p3_addr = memory_commands_blk26000020_c0_s13_bank39_addr;
assign bank_39_p4_en = memory_commands_blk26000039_c0_s9_bank39_en;
assign bank_39_p4_addr = memory_commands_blk26000039_c0_s9_bank39_addr;
assign bank_39_p5_en = memory_commands_blk26000047_c0_s2_bank39_en;
assign bank_39_p5_we = memory_commands_blk26000047_c0_s2_bank39_en;
assign bank_39_p5_addr = memory_commands_blk26000047_c0_s2_bank39_addr;
assign bank_39_p6_en = memory_commands_blk26000064_c0_s10_bank39_en;
assign bank_39_p6_addr = memory_commands_blk26000064_c0_s10_bank39_addr;
assign bank_39_p7_en = memory_commands_blk26000066_c0_s33_bank39_en;
assign bank_39_p7_addr = memory_commands_blk26000066_c0_s33_bank39_addr;
assign bank_39_p8_en = memory_commands_blk26000091_c0_s37_bank39_en;
assign bank_39_p8_addr = memory_commands_blk26000091_c0_s37_bank39_addr;
assign bank_39_p9_en = memory_commands_blk26000091_c0_s73_bank39_en;
assign bank_39_p9_addr = memory_commands_blk26000091_c0_s73_bank39_addr;
assign bank_39_p10_en = memory_commands_blk26000091_c0_s109_bank39_en;
assign bank_39_p10_addr = memory_commands_blk26000091_c0_s109_bank39_addr;
assign bank_39_p11_en = memory_commands_blk26000091_c0_s145_bank39_en;
assign bank_39_p11_addr = memory_commands_blk26000091_c0_s145_bank39_addr;
assign bank_39_p12_en = memory_commands_blk26000120_c0_s2_bank39_en;
assign bank_39_p12_we = memory_commands_blk26000120_c0_s2_bank39_en;
assign bank_39_p12_addr = memory_commands_blk26000120_c0_s2_bank39_addr;
assign bank_39_p13_en = memory_commands_blk26000122_c0_s7_bank39_en;
assign bank_39_p13_we = memory_commands_blk26000122_c0_s7_bank39_en;
assign bank_39_p13_addr = memory_commands_blk26000122_c0_s7_bank39_addr;
assign bank_39_p14_en = memory_commands_blk26000122_c0_s27_bank39_en;
assign bank_39_p14_we = memory_commands_blk26000122_c0_s27_bank39_en;
assign bank_39_p14_addr = memory_commands_blk26000122_c0_s27_bank39_addr;
assign bank_39_p15_en = memory_commands_blk26000122_c0_s48_bank39_en;
assign bank_39_p15_we = memory_commands_blk26000122_c0_s48_bank39_en;
assign bank_39_p15_addr = memory_commands_blk26000122_c0_s48_bank39_addr;
assign bank_39_p16_en = memory_commands_blk26000122_c0_s68_bank39_en;
assign bank_39_p16_we = memory_commands_blk26000122_c0_s68_bank39_en;
assign bank_39_p16_addr = memory_commands_blk26000122_c0_s68_bank39_addr;
assign bank_39_p17_en = memory_commands_blk26000122_c0_s88_bank39_en;
assign bank_39_p17_we = memory_commands_blk26000122_c0_s88_bank39_en;
assign bank_39_p17_addr = memory_commands_blk26000122_c0_s88_bank39_addr;
assign bank_39_p18_en = memory_commands_blk26000122_c0_s108_bank39_en;
assign bank_39_p18_we = memory_commands_blk26000122_c0_s108_bank39_en;
assign bank_39_p18_addr = memory_commands_blk26000122_c0_s108_bank39_addr;
assign bank_39_p19_en = memory_commands_blk26000122_c0_s128_bank39_en;
assign bank_39_p19_we = memory_commands_blk26000122_c0_s128_bank39_en;
assign bank_39_p19_addr = memory_commands_blk26000122_c0_s128_bank39_addr;
assign bank_39_p20_en = memory_commands_blk26000127_c0_s2_bank39_en;
assign bank_39_p20_we = memory_commands_blk26000127_c0_s2_bank39_en;
assign bank_39_p20_addr = memory_commands_blk26000127_c0_s2_bank39_addr;
assign bank_39_p21_en = memory_commands_blk26000129_c0_s7_bank39_en;
assign bank_39_p21_we = memory_commands_blk26000129_c0_s7_bank39_en;
assign bank_39_p21_addr = memory_commands_blk26000129_c0_s7_bank39_addr;
assign bank_39_p22_en = memory_commands_blk26000129_c0_s27_bank39_en;
assign bank_39_p22_we = memory_commands_blk26000129_c0_s27_bank39_en;
assign bank_39_p22_addr = memory_commands_blk26000129_c0_s27_bank39_addr;
assign bank_39_p23_en = memory_commands_blk26000129_c0_s48_bank39_en;
assign bank_39_p23_we = memory_commands_blk26000129_c0_s48_bank39_en;
assign bank_39_p23_addr = memory_commands_blk26000129_c0_s48_bank39_addr;
assign bank_39_p24_en = memory_commands_blk26000129_c0_s68_bank39_en;
assign bank_39_p24_we = memory_commands_blk26000129_c0_s68_bank39_en;
assign bank_39_p24_addr = memory_commands_blk26000129_c0_s68_bank39_addr;
assign bank_39_p25_en = memory_commands_blk26000129_c0_s88_bank39_en;
assign bank_39_p25_we = memory_commands_blk26000129_c0_s88_bank39_en;
assign bank_39_p25_addr = memory_commands_blk26000129_c0_s88_bank39_addr;
assign bank_39_p26_en = memory_commands_blk26000129_c0_s108_bank39_en;
assign bank_39_p26_we = memory_commands_blk26000129_c0_s108_bank39_en;
assign bank_39_p26_addr = memory_commands_blk26000129_c0_s108_bank39_addr;
assign bank_39_p27_en = memory_commands_blk26000129_c0_s128_bank39_en;
assign bank_39_p27_we = memory_commands_blk26000129_c0_s128_bank39_en;
assign bank_39_p27_addr = memory_commands_blk26000129_c0_s128_bank39_addr;
assign bank_39_p28_en = memory_commands_blk26000134_c0_s2_bank39_en;
assign bank_39_p28_we = memory_commands_blk26000134_c0_s2_bank39_en;
assign bank_39_p28_addr = memory_commands_blk26000134_c0_s2_bank39_addr;
assign bank_39_p29_en = memory_commands_blk26000136_c0_s7_bank39_en;
assign bank_39_p29_we = memory_commands_blk26000136_c0_s7_bank39_en;
assign bank_39_p29_addr = memory_commands_blk26000136_c0_s7_bank39_addr;
assign bank_39_p30_en = memory_commands_blk26000136_c0_s27_bank39_en;
assign bank_39_p30_we = memory_commands_blk26000136_c0_s27_bank39_en;
assign bank_39_p30_addr = memory_commands_blk26000136_c0_s27_bank39_addr;
assign bank_39_p31_en = memory_commands_blk26000136_c0_s48_bank39_en;
assign bank_39_p31_we = memory_commands_blk26000136_c0_s48_bank39_en;
assign bank_39_p31_addr = memory_commands_blk26000136_c0_s48_bank39_addr;
assign bank_39_p32_en = memory_commands_blk26000136_c0_s68_bank39_en;
assign bank_39_p32_we = memory_commands_blk26000136_c0_s68_bank39_en;
assign bank_39_p32_addr = memory_commands_blk26000136_c0_s68_bank39_addr;
assign bank_39_p33_en = memory_commands_blk26000136_c0_s88_bank39_en;
assign bank_39_p33_we = memory_commands_blk26000136_c0_s88_bank39_en;
assign bank_39_p33_addr = memory_commands_blk26000136_c0_s88_bank39_addr;
assign bank_39_p34_en = memory_commands_blk26000136_c0_s108_bank39_en;
assign bank_39_p34_we = memory_commands_blk26000136_c0_s108_bank39_en;
assign bank_39_p34_addr = memory_commands_blk26000136_c0_s108_bank39_addr;
assign bank_39_p35_en = memory_commands_blk26000136_c0_s128_bank39_en;
assign bank_39_p35_we = memory_commands_blk26000136_c0_s128_bank39_en;
assign bank_39_p35_addr = memory_commands_blk26000136_c0_s128_bank39_addr;
assign bank_40_p0_en = memory_commands_blk26000000_c0_s3_bank40_en;
assign bank_40_p0_we = memory_commands_blk26000000_c0_s3_bank40_en;
assign bank_40_p0_addr = memory_commands_blk26000000_c0_s3_bank40_addr;
assign bank_40_p1_en = memory_commands_blk26000000_c0_s8_bank40_en;
assign bank_40_p1_we = memory_commands_blk26000000_c0_s8_bank40_en;
assign bank_40_p1_addr = memory_commands_blk26000000_c0_s8_bank40_addr;
assign bank_40_p2_en = memory_commands_blk26000000_c0_s13_bank40_en;
assign bank_40_p2_we = memory_commands_blk26000000_c0_s13_bank40_en;
assign bank_40_p2_addr = memory_commands_blk26000000_c0_s13_bank40_addr;
assign bank_40_p3_en = memory_commands_blk26000020_c0_s18_bank40_en;
assign bank_40_p3_addr = memory_commands_blk26000020_c0_s18_bank40_addr;
assign bank_40_p4_en = memory_commands_blk26000039_c0_s12_bank40_en;
assign bank_40_p4_addr = memory_commands_blk26000039_c0_s12_bank40_addr;
assign bank_40_p5_en = memory_commands_blk26000047_c0_s3_bank40_en;
assign bank_40_p5_we = memory_commands_blk26000047_c0_s3_bank40_en;
assign bank_40_p5_addr = memory_commands_blk26000047_c0_s3_bank40_addr;
assign bank_40_p6_en = memory_commands_blk26000064_c0_s15_bank40_en;
assign bank_40_p6_addr = memory_commands_blk26000064_c0_s15_bank40_addr;
assign bank_40_p7_en = memory_commands_blk26000066_c0_s34_bank40_en;
assign bank_40_p7_addr = memory_commands_blk26000066_c0_s34_bank40_addr;
assign bank_40_p8_en = memory_commands_blk26000091_c0_s42_bank40_en;
assign bank_40_p8_addr = memory_commands_blk26000091_c0_s42_bank40_addr;
assign bank_40_p9_en = memory_commands_blk26000091_c0_s78_bank40_en;
assign bank_40_p9_addr = memory_commands_blk26000091_c0_s78_bank40_addr;
assign bank_40_p10_en = memory_commands_blk26000091_c0_s114_bank40_en;
assign bank_40_p10_addr = memory_commands_blk26000091_c0_s114_bank40_addr;
assign bank_40_p11_en = memory_commands_blk26000091_c0_s150_bank40_en;
assign bank_40_p11_addr = memory_commands_blk26000091_c0_s150_bank40_addr;
assign bank_40_p12_en = memory_commands_blk26000120_c0_s3_bank40_en;
assign bank_40_p12_we = memory_commands_blk26000120_c0_s3_bank40_en;
assign bank_40_p12_addr = memory_commands_blk26000120_c0_s3_bank40_addr;
assign bank_40_p13_en = memory_commands_blk26000122_c0_s9_bank40_en;
assign bank_40_p13_we = memory_commands_blk26000122_c0_s9_bank40_en;
assign bank_40_p13_addr = memory_commands_blk26000122_c0_s9_bank40_addr;
assign bank_40_p14_en = memory_commands_blk26000122_c0_s29_bank40_en;
assign bank_40_p14_we = memory_commands_blk26000122_c0_s29_bank40_en;
assign bank_40_p14_addr = memory_commands_blk26000122_c0_s29_bank40_addr;
assign bank_40_p15_en = memory_commands_blk26000122_c0_s50_bank40_en;
assign bank_40_p15_we = memory_commands_blk26000122_c0_s50_bank40_en;
assign bank_40_p15_addr = memory_commands_blk26000122_c0_s50_bank40_addr;
assign bank_40_p16_en = memory_commands_blk26000122_c0_s70_bank40_en;
assign bank_40_p16_we = memory_commands_blk26000122_c0_s70_bank40_en;
assign bank_40_p16_addr = memory_commands_blk26000122_c0_s70_bank40_addr;
assign bank_40_p17_en = memory_commands_blk26000122_c0_s90_bank40_en;
assign bank_40_p17_we = memory_commands_blk26000122_c0_s90_bank40_en;
assign bank_40_p17_addr = memory_commands_blk26000122_c0_s90_bank40_addr;
assign bank_40_p18_en = memory_commands_blk26000122_c0_s110_bank40_en;
assign bank_40_p18_we = memory_commands_blk26000122_c0_s110_bank40_en;
assign bank_40_p18_addr = memory_commands_blk26000122_c0_s110_bank40_addr;
assign bank_40_p19_en = memory_commands_blk26000122_c0_s130_bank40_en;
assign bank_40_p19_we = memory_commands_blk26000122_c0_s130_bank40_en;
assign bank_40_p19_addr = memory_commands_blk26000122_c0_s130_bank40_addr;
assign bank_40_p20_en = memory_commands_blk26000127_c0_s3_bank40_en;
assign bank_40_p20_we = memory_commands_blk26000127_c0_s3_bank40_en;
assign bank_40_p20_addr = memory_commands_blk26000127_c0_s3_bank40_addr;
assign bank_40_p21_en = memory_commands_blk26000129_c0_s9_bank40_en;
assign bank_40_p21_we = memory_commands_blk26000129_c0_s9_bank40_en;
assign bank_40_p21_addr = memory_commands_blk26000129_c0_s9_bank40_addr;
assign bank_40_p22_en = memory_commands_blk26000129_c0_s29_bank40_en;
assign bank_40_p22_we = memory_commands_blk26000129_c0_s29_bank40_en;
assign bank_40_p22_addr = memory_commands_blk26000129_c0_s29_bank40_addr;
assign bank_40_p23_en = memory_commands_blk26000129_c0_s50_bank40_en;
assign bank_40_p23_we = memory_commands_blk26000129_c0_s50_bank40_en;
assign bank_40_p23_addr = memory_commands_blk26000129_c0_s50_bank40_addr;
assign bank_40_p24_en = memory_commands_blk26000129_c0_s70_bank40_en;
assign bank_40_p24_we = memory_commands_blk26000129_c0_s70_bank40_en;
assign bank_40_p24_addr = memory_commands_blk26000129_c0_s70_bank40_addr;
assign bank_40_p25_en = memory_commands_blk26000129_c0_s90_bank40_en;
assign bank_40_p25_we = memory_commands_blk26000129_c0_s90_bank40_en;
assign bank_40_p25_addr = memory_commands_blk26000129_c0_s90_bank40_addr;
assign bank_40_p26_en = memory_commands_blk26000129_c0_s110_bank40_en;
assign bank_40_p26_we = memory_commands_blk26000129_c0_s110_bank40_en;
assign bank_40_p26_addr = memory_commands_blk26000129_c0_s110_bank40_addr;
assign bank_40_p27_en = memory_commands_blk26000129_c0_s130_bank40_en;
assign bank_40_p27_we = memory_commands_blk26000129_c0_s130_bank40_en;
assign bank_40_p27_addr = memory_commands_blk26000129_c0_s130_bank40_addr;
assign bank_40_p28_en = memory_commands_blk26000134_c0_s3_bank40_en;
assign bank_40_p28_we = memory_commands_blk26000134_c0_s3_bank40_en;
assign bank_40_p28_addr = memory_commands_blk26000134_c0_s3_bank40_addr;
assign bank_40_p29_en = memory_commands_blk26000136_c0_s9_bank40_en;
assign bank_40_p29_we = memory_commands_blk26000136_c0_s9_bank40_en;
assign bank_40_p29_addr = memory_commands_blk26000136_c0_s9_bank40_addr;
assign bank_40_p30_en = memory_commands_blk26000136_c0_s29_bank40_en;
assign bank_40_p30_we = memory_commands_blk26000136_c0_s29_bank40_en;
assign bank_40_p30_addr = memory_commands_blk26000136_c0_s29_bank40_addr;
assign bank_40_p31_en = memory_commands_blk26000136_c0_s50_bank40_en;
assign bank_40_p31_we = memory_commands_blk26000136_c0_s50_bank40_en;
assign bank_40_p31_addr = memory_commands_blk26000136_c0_s50_bank40_addr;
assign bank_40_p32_en = memory_commands_blk26000136_c0_s70_bank40_en;
assign bank_40_p32_we = memory_commands_blk26000136_c0_s70_bank40_en;
assign bank_40_p32_addr = memory_commands_blk26000136_c0_s70_bank40_addr;
assign bank_40_p33_en = memory_commands_blk26000136_c0_s90_bank40_en;
assign bank_40_p33_we = memory_commands_blk26000136_c0_s90_bank40_en;
assign bank_40_p33_addr = memory_commands_blk26000136_c0_s90_bank40_addr;
assign bank_40_p34_en = memory_commands_blk26000136_c0_s110_bank40_en;
assign bank_40_p34_we = memory_commands_blk26000136_c0_s110_bank40_en;
assign bank_40_p34_addr = memory_commands_blk26000136_c0_s110_bank40_addr;
assign bank_40_p35_en = memory_commands_blk26000136_c0_s130_bank40_en;
assign bank_40_p35_we = memory_commands_blk26000136_c0_s130_bank40_en;
assign bank_40_p35_addr = memory_commands_blk26000136_c0_s130_bank40_addr;
assign bank_41_p0_en = memory_commands_blk26000040_c0_s3_bank41_en;
assign bank_41_p0_addr = memory_commands_blk26000040_c0_s3_bank41_addr;
assign bank_41_p1_en = memory_commands_blk26000057_c0_s1_bank41_en;
assign bank_41_p1_addr = memory_commands_blk26000057_c0_s1_bank41_addr;
assign bank_41_p2_en = memory_commands_blk26000066_c0_s22_bank41_en;
assign bank_41_p2_addr = memory_commands_blk26000066_c0_s22_bank41_addr;
assign bank_41_p3_en = memory_commands_blk26000066_c0_s26_bank41_en;
assign bank_41_p3_addr = memory_commands_blk26000066_c0_s26_bank41_addr;
assign bank_41_p4_en = memory_commands_blk26000091_c0_s11_bank41_en;
assign bank_41_p4_addr = memory_commands_blk26000091_c0_s11_bank41_addr;
assign bank_41_p5_en = memory_commands_blk26000091_c0_s47_bank41_en;
assign bank_41_p5_addr = memory_commands_blk26000091_c0_s47_bank41_addr;
assign bank_41_p6_en = memory_commands_blk26000091_c0_s83_bank41_en;
assign bank_41_p6_addr = memory_commands_blk26000091_c0_s83_bank41_addr;
assign bank_41_p7_en = memory_commands_blk26000091_c0_s119_bank41_en;
assign bank_41_p7_addr = memory_commands_blk26000091_c0_s119_bank41_addr;
assign bank_41_p8_en = memory_commands_blk26000120_c0_s5_bank41_en;
assign bank_41_p8_we = memory_commands_blk26000120_c0_s5_bank41_en;
assign bank_41_p8_addr = memory_commands_blk26000120_c0_s5_bank41_addr;
assign bank_41_p9_en = memory_commands_blk26000122_c0_s11_bank41_en;
assign bank_41_p9_we = memory_commands_blk26000122_c0_s11_bank41_en;
assign bank_41_p9_addr = memory_commands_blk26000122_c0_s11_bank41_addr;
assign bank_41_p10_en = memory_commands_blk26000122_c0_s31_bank41_en;
assign bank_41_p10_we = memory_commands_blk26000122_c0_s31_bank41_en;
assign bank_41_p10_addr = memory_commands_blk26000122_c0_s31_bank41_addr;
assign bank_41_p11_en = memory_commands_blk26000122_c0_s52_bank41_en;
assign bank_41_p11_we = memory_commands_blk26000122_c0_s52_bank41_en;
assign bank_41_p11_addr = memory_commands_blk26000122_c0_s52_bank41_addr;
assign bank_41_p12_en = memory_commands_blk26000122_c0_s72_bank41_en;
assign bank_41_p12_we = memory_commands_blk26000122_c0_s72_bank41_en;
assign bank_41_p12_addr = memory_commands_blk26000122_c0_s72_bank41_addr;
assign bank_41_p13_en = memory_commands_blk26000122_c0_s92_bank41_en;
assign bank_41_p13_we = memory_commands_blk26000122_c0_s92_bank41_en;
assign bank_41_p13_addr = memory_commands_blk26000122_c0_s92_bank41_addr;
assign bank_41_p14_en = memory_commands_blk26000122_c0_s112_bank41_en;
assign bank_41_p14_we = memory_commands_blk26000122_c0_s112_bank41_en;
assign bank_41_p14_addr = memory_commands_blk26000122_c0_s112_bank41_addr;
assign bank_41_p15_en = memory_commands_blk26000122_c0_s132_bank41_en;
assign bank_41_p15_we = memory_commands_blk26000122_c0_s132_bank41_en;
assign bank_41_p15_addr = memory_commands_blk26000122_c0_s132_bank41_addr;
assign bank_41_p16_en = memory_commands_blk26000127_c0_s5_bank41_en;
assign bank_41_p16_we = memory_commands_blk26000127_c0_s5_bank41_en;
assign bank_41_p16_addr = memory_commands_blk26000127_c0_s5_bank41_addr;
assign bank_41_p17_en = memory_commands_blk26000129_c0_s11_bank41_en;
assign bank_41_p17_we = memory_commands_blk26000129_c0_s11_bank41_en;
assign bank_41_p17_addr = memory_commands_blk26000129_c0_s11_bank41_addr;
assign bank_41_p18_en = memory_commands_blk26000129_c0_s31_bank41_en;
assign bank_41_p18_we = memory_commands_blk26000129_c0_s31_bank41_en;
assign bank_41_p18_addr = memory_commands_blk26000129_c0_s31_bank41_addr;
assign bank_41_p19_en = memory_commands_blk26000129_c0_s52_bank41_en;
assign bank_41_p19_we = memory_commands_blk26000129_c0_s52_bank41_en;
assign bank_41_p19_addr = memory_commands_blk26000129_c0_s52_bank41_addr;
assign bank_41_p20_en = memory_commands_blk26000129_c0_s72_bank41_en;
assign bank_41_p20_we = memory_commands_blk26000129_c0_s72_bank41_en;
assign bank_41_p20_addr = memory_commands_blk26000129_c0_s72_bank41_addr;
assign bank_41_p21_en = memory_commands_blk26000129_c0_s92_bank41_en;
assign bank_41_p21_we = memory_commands_blk26000129_c0_s92_bank41_en;
assign bank_41_p21_addr = memory_commands_blk26000129_c0_s92_bank41_addr;
assign bank_41_p22_en = memory_commands_blk26000129_c0_s112_bank41_en;
assign bank_41_p22_we = memory_commands_blk26000129_c0_s112_bank41_en;
assign bank_41_p22_addr = memory_commands_blk26000129_c0_s112_bank41_addr;
assign bank_41_p23_en = memory_commands_blk26000129_c0_s132_bank41_en;
assign bank_41_p23_we = memory_commands_blk26000129_c0_s132_bank41_en;
assign bank_41_p23_addr = memory_commands_blk26000129_c0_s132_bank41_addr;
assign bank_41_p24_en = memory_commands_blk26000134_c0_s5_bank41_en;
assign bank_41_p24_we = memory_commands_blk26000134_c0_s5_bank41_en;
assign bank_41_p24_addr = memory_commands_blk26000134_c0_s5_bank41_addr;
assign bank_41_p25_en = memory_commands_blk26000136_c0_s11_bank41_en;
assign bank_41_p25_we = memory_commands_blk26000136_c0_s11_bank41_en;
assign bank_41_p25_addr = memory_commands_blk26000136_c0_s11_bank41_addr;
assign bank_41_p26_en = memory_commands_blk26000136_c0_s31_bank41_en;
assign bank_41_p26_we = memory_commands_blk26000136_c0_s31_bank41_en;
assign bank_41_p26_addr = memory_commands_blk26000136_c0_s31_bank41_addr;
assign bank_41_p27_en = memory_commands_blk26000136_c0_s52_bank41_en;
assign bank_41_p27_we = memory_commands_blk26000136_c0_s52_bank41_en;
assign bank_41_p27_addr = memory_commands_blk26000136_c0_s52_bank41_addr;
assign bank_41_p28_en = memory_commands_blk26000136_c0_s72_bank41_en;
assign bank_41_p28_we = memory_commands_blk26000136_c0_s72_bank41_en;
assign bank_41_p28_addr = memory_commands_blk26000136_c0_s72_bank41_addr;
assign bank_41_p29_en = memory_commands_blk26000136_c0_s92_bank41_en;
assign bank_41_p29_we = memory_commands_blk26000136_c0_s92_bank41_en;
assign bank_41_p29_addr = memory_commands_blk26000136_c0_s92_bank41_addr;
assign bank_41_p30_en = memory_commands_blk26000136_c0_s112_bank41_en;
assign bank_41_p30_we = memory_commands_blk26000136_c0_s112_bank41_en;
assign bank_41_p30_addr = memory_commands_blk26000136_c0_s112_bank41_addr;
assign bank_41_p31_en = memory_commands_blk26000136_c0_s132_bank41_en;
assign bank_41_p31_we = memory_commands_blk26000136_c0_s132_bank41_en;
assign bank_41_p31_addr = memory_commands_blk26000136_c0_s132_bank41_addr;
assign bank_42_p0_en = memory_commands_blk26000040_c0_s5_bank42_en;
assign bank_42_p0_addr = memory_commands_blk26000040_c0_s5_bank42_addr;
assign bank_42_p1_en = memory_commands_blk26000057_c0_s4_bank42_en;
assign bank_42_p1_addr = memory_commands_blk26000057_c0_s4_bank42_addr;
assign bank_42_p2_en = memory_commands_blk26000066_c0_s23_bank42_en;
assign bank_42_p2_addr = memory_commands_blk26000066_c0_s23_bank42_addr;
assign bank_42_p3_en = memory_commands_blk26000066_c0_s27_bank42_en;
assign bank_42_p3_addr = memory_commands_blk26000066_c0_s27_bank42_addr;
assign bank_42_p4_en = memory_commands_blk26000091_c0_s14_bank42_en;
assign bank_42_p4_addr = memory_commands_blk26000091_c0_s14_bank42_addr;
assign bank_42_p5_en = memory_commands_blk26000091_c0_s50_bank42_en;
assign bank_42_p5_addr = memory_commands_blk26000091_c0_s50_bank42_addr;
assign bank_42_p6_en = memory_commands_blk26000091_c0_s86_bank42_en;
assign bank_42_p6_addr = memory_commands_blk26000091_c0_s86_bank42_addr;
assign bank_42_p7_en = memory_commands_blk26000091_c0_s122_bank42_en;
assign bank_42_p7_addr = memory_commands_blk26000091_c0_s122_bank42_addr;
assign bank_42_p8_en = memory_commands_blk26000120_c0_s8_bank42_en;
assign bank_42_p8_we = memory_commands_blk26000120_c0_s8_bank42_en;
assign bank_42_p8_addr = memory_commands_blk26000120_c0_s8_bank42_addr;
assign bank_42_p9_en = memory_commands_blk26000122_c0_s14_bank42_en;
assign bank_42_p9_we = memory_commands_blk26000122_c0_s14_bank42_en;
assign bank_42_p9_addr = memory_commands_blk26000122_c0_s14_bank42_addr;
assign bank_42_p10_en = memory_commands_blk26000122_c0_s34_bank42_en;
assign bank_42_p10_we = memory_commands_blk26000122_c0_s34_bank42_en;
assign bank_42_p10_addr = memory_commands_blk26000122_c0_s34_bank42_addr;
assign bank_42_p11_en = memory_commands_blk26000122_c0_s55_bank42_en;
assign bank_42_p11_we = memory_commands_blk26000122_c0_s55_bank42_en;
assign bank_42_p11_addr = memory_commands_blk26000122_c0_s55_bank42_addr;
assign bank_42_p12_en = memory_commands_blk26000122_c0_s75_bank42_en;
assign bank_42_p12_we = memory_commands_blk26000122_c0_s75_bank42_en;
assign bank_42_p12_addr = memory_commands_blk26000122_c0_s75_bank42_addr;
assign bank_42_p13_en = memory_commands_blk26000122_c0_s95_bank42_en;
assign bank_42_p13_we = memory_commands_blk26000122_c0_s95_bank42_en;
assign bank_42_p13_addr = memory_commands_blk26000122_c0_s95_bank42_addr;
assign bank_42_p14_en = memory_commands_blk26000122_c0_s115_bank42_en;
assign bank_42_p14_we = memory_commands_blk26000122_c0_s115_bank42_en;
assign bank_42_p14_addr = memory_commands_blk26000122_c0_s115_bank42_addr;
assign bank_42_p15_en = memory_commands_blk26000122_c0_s135_bank42_en;
assign bank_42_p15_we = memory_commands_blk26000122_c0_s135_bank42_en;
assign bank_42_p15_addr = memory_commands_blk26000122_c0_s135_bank42_addr;
assign bank_42_p16_en = memory_commands_blk26000127_c0_s8_bank42_en;
assign bank_42_p16_we = memory_commands_blk26000127_c0_s8_bank42_en;
assign bank_42_p16_addr = memory_commands_blk26000127_c0_s8_bank42_addr;
assign bank_42_p17_en = memory_commands_blk26000129_c0_s14_bank42_en;
assign bank_42_p17_we = memory_commands_blk26000129_c0_s14_bank42_en;
assign bank_42_p17_addr = memory_commands_blk26000129_c0_s14_bank42_addr;
assign bank_42_p18_en = memory_commands_blk26000129_c0_s34_bank42_en;
assign bank_42_p18_we = memory_commands_blk26000129_c0_s34_bank42_en;
assign bank_42_p18_addr = memory_commands_blk26000129_c0_s34_bank42_addr;
assign bank_42_p19_en = memory_commands_blk26000129_c0_s55_bank42_en;
assign bank_42_p19_we = memory_commands_blk26000129_c0_s55_bank42_en;
assign bank_42_p19_addr = memory_commands_blk26000129_c0_s55_bank42_addr;
assign bank_42_p20_en = memory_commands_blk26000129_c0_s75_bank42_en;
assign bank_42_p20_we = memory_commands_blk26000129_c0_s75_bank42_en;
assign bank_42_p20_addr = memory_commands_blk26000129_c0_s75_bank42_addr;
assign bank_42_p21_en = memory_commands_blk26000129_c0_s95_bank42_en;
assign bank_42_p21_we = memory_commands_blk26000129_c0_s95_bank42_en;
assign bank_42_p21_addr = memory_commands_blk26000129_c0_s95_bank42_addr;
assign bank_42_p22_en = memory_commands_blk26000129_c0_s115_bank42_en;
assign bank_42_p22_we = memory_commands_blk26000129_c0_s115_bank42_en;
assign bank_42_p22_addr = memory_commands_blk26000129_c0_s115_bank42_addr;
assign bank_42_p23_en = memory_commands_blk26000129_c0_s135_bank42_en;
assign bank_42_p23_we = memory_commands_blk26000129_c0_s135_bank42_en;
assign bank_42_p23_addr = memory_commands_blk26000129_c0_s135_bank42_addr;
assign bank_42_p24_en = memory_commands_blk26000134_c0_s8_bank42_en;
assign bank_42_p24_we = memory_commands_blk26000134_c0_s8_bank42_en;
assign bank_42_p24_addr = memory_commands_blk26000134_c0_s8_bank42_addr;
assign bank_42_p25_en = memory_commands_blk26000136_c0_s14_bank42_en;
assign bank_42_p25_we = memory_commands_blk26000136_c0_s14_bank42_en;
assign bank_42_p25_addr = memory_commands_blk26000136_c0_s14_bank42_addr;
assign bank_42_p26_en = memory_commands_blk26000136_c0_s34_bank42_en;
assign bank_42_p26_we = memory_commands_blk26000136_c0_s34_bank42_en;
assign bank_42_p26_addr = memory_commands_blk26000136_c0_s34_bank42_addr;
assign bank_42_p27_en = memory_commands_blk26000136_c0_s55_bank42_en;
assign bank_42_p27_we = memory_commands_blk26000136_c0_s55_bank42_en;
assign bank_42_p27_addr = memory_commands_blk26000136_c0_s55_bank42_addr;
assign bank_42_p28_en = memory_commands_blk26000136_c0_s75_bank42_en;
assign bank_42_p28_we = memory_commands_blk26000136_c0_s75_bank42_en;
assign bank_42_p28_addr = memory_commands_blk26000136_c0_s75_bank42_addr;
assign bank_42_p29_en = memory_commands_blk26000136_c0_s95_bank42_en;
assign bank_42_p29_we = memory_commands_blk26000136_c0_s95_bank42_en;
assign bank_42_p29_addr = memory_commands_blk26000136_c0_s95_bank42_addr;
assign bank_42_p30_en = memory_commands_blk26000136_c0_s115_bank42_en;
assign bank_42_p30_we = memory_commands_blk26000136_c0_s115_bank42_en;
assign bank_42_p30_addr = memory_commands_blk26000136_c0_s115_bank42_addr;
assign bank_42_p31_en = memory_commands_blk26000136_c0_s135_bank42_en;
assign bank_42_p31_we = memory_commands_blk26000136_c0_s135_bank42_en;
assign bank_42_p31_addr = memory_commands_blk26000136_c0_s135_bank42_addr;
assign bank_43_p0_en = memory_commands_blk26000040_c0_s7_bank43_en;
assign bank_43_p0_addr = memory_commands_blk26000040_c0_s7_bank43_addr;
assign bank_43_p1_en = memory_commands_blk26000057_c0_s9_bank43_en;
assign bank_43_p1_addr = memory_commands_blk26000057_c0_s9_bank43_addr;
assign bank_43_p2_en = memory_commands_blk26000066_c0_s24_bank43_en;
assign bank_43_p2_addr = memory_commands_blk26000066_c0_s24_bank43_addr;
assign bank_43_p3_en = memory_commands_blk26000066_c0_s28_bank43_en;
assign bank_43_p3_addr = memory_commands_blk26000066_c0_s28_bank43_addr;
assign bank_43_p4_en = memory_commands_blk26000091_c0_s19_bank43_en;
assign bank_43_p4_addr = memory_commands_blk26000091_c0_s19_bank43_addr;
assign bank_43_p5_en = memory_commands_blk26000091_c0_s55_bank43_en;
assign bank_43_p5_addr = memory_commands_blk26000091_c0_s55_bank43_addr;
assign bank_43_p6_en = memory_commands_blk26000091_c0_s91_bank43_en;
assign bank_43_p6_addr = memory_commands_blk26000091_c0_s91_bank43_addr;
assign bank_43_p7_en = memory_commands_blk26000091_c0_s127_bank43_en;
assign bank_43_p7_addr = memory_commands_blk26000091_c0_s127_bank43_addr;
assign bank_43_p8_en = memory_commands_blk26000120_c0_s11_bank43_en;
assign bank_43_p8_we = memory_commands_blk26000120_c0_s11_bank43_en;
assign bank_43_p8_addr = memory_commands_blk26000120_c0_s11_bank43_addr;
assign bank_43_p9_en = memory_commands_blk26000122_c0_s17_bank43_en;
assign bank_43_p9_we = memory_commands_blk26000122_c0_s17_bank43_en;
assign bank_43_p9_addr = memory_commands_blk26000122_c0_s17_bank43_addr;
assign bank_43_p10_en = memory_commands_blk26000122_c0_s37_bank43_en;
assign bank_43_p10_we = memory_commands_blk26000122_c0_s37_bank43_en;
assign bank_43_p10_addr = memory_commands_blk26000122_c0_s37_bank43_addr;
assign bank_43_p11_en = memory_commands_blk26000122_c0_s58_bank43_en;
assign bank_43_p11_we = memory_commands_blk26000122_c0_s58_bank43_en;
assign bank_43_p11_addr = memory_commands_blk26000122_c0_s58_bank43_addr;
assign bank_43_p12_en = memory_commands_blk26000122_c0_s78_bank43_en;
assign bank_43_p12_we = memory_commands_blk26000122_c0_s78_bank43_en;
assign bank_43_p12_addr = memory_commands_blk26000122_c0_s78_bank43_addr;
assign bank_43_p13_en = memory_commands_blk26000122_c0_s98_bank43_en;
assign bank_43_p13_we = memory_commands_blk26000122_c0_s98_bank43_en;
assign bank_43_p13_addr = memory_commands_blk26000122_c0_s98_bank43_addr;
assign bank_43_p14_en = memory_commands_blk26000122_c0_s118_bank43_en;
assign bank_43_p14_we = memory_commands_blk26000122_c0_s118_bank43_en;
assign bank_43_p14_addr = memory_commands_blk26000122_c0_s118_bank43_addr;
assign bank_43_p15_en = memory_commands_blk26000122_c0_s138_bank43_en;
assign bank_43_p15_we = memory_commands_blk26000122_c0_s138_bank43_en;
assign bank_43_p15_addr = memory_commands_blk26000122_c0_s138_bank43_addr;
assign bank_43_p16_en = memory_commands_blk26000127_c0_s11_bank43_en;
assign bank_43_p16_we = memory_commands_blk26000127_c0_s11_bank43_en;
assign bank_43_p16_addr = memory_commands_blk26000127_c0_s11_bank43_addr;
assign bank_43_p17_en = memory_commands_blk26000129_c0_s17_bank43_en;
assign bank_43_p17_we = memory_commands_blk26000129_c0_s17_bank43_en;
assign bank_43_p17_addr = memory_commands_blk26000129_c0_s17_bank43_addr;
assign bank_43_p18_en = memory_commands_blk26000129_c0_s37_bank43_en;
assign bank_43_p18_we = memory_commands_blk26000129_c0_s37_bank43_en;
assign bank_43_p18_addr = memory_commands_blk26000129_c0_s37_bank43_addr;
assign bank_43_p19_en = memory_commands_blk26000129_c0_s58_bank43_en;
assign bank_43_p19_we = memory_commands_blk26000129_c0_s58_bank43_en;
assign bank_43_p19_addr = memory_commands_blk26000129_c0_s58_bank43_addr;
assign bank_43_p20_en = memory_commands_blk26000129_c0_s78_bank43_en;
assign bank_43_p20_we = memory_commands_blk26000129_c0_s78_bank43_en;
assign bank_43_p20_addr = memory_commands_blk26000129_c0_s78_bank43_addr;
assign bank_43_p21_en = memory_commands_blk26000129_c0_s98_bank43_en;
assign bank_43_p21_we = memory_commands_blk26000129_c0_s98_bank43_en;
assign bank_43_p21_addr = memory_commands_blk26000129_c0_s98_bank43_addr;
assign bank_43_p22_en = memory_commands_blk26000129_c0_s118_bank43_en;
assign bank_43_p22_we = memory_commands_blk26000129_c0_s118_bank43_en;
assign bank_43_p22_addr = memory_commands_blk26000129_c0_s118_bank43_addr;
assign bank_43_p23_en = memory_commands_blk26000129_c0_s138_bank43_en;
assign bank_43_p23_we = memory_commands_blk26000129_c0_s138_bank43_en;
assign bank_43_p23_addr = memory_commands_blk26000129_c0_s138_bank43_addr;
assign bank_43_p24_en = memory_commands_blk26000134_c0_s11_bank43_en;
assign bank_43_p24_we = memory_commands_blk26000134_c0_s11_bank43_en;
assign bank_43_p24_addr = memory_commands_blk26000134_c0_s11_bank43_addr;
assign bank_43_p25_en = memory_commands_blk26000136_c0_s17_bank43_en;
assign bank_43_p25_we = memory_commands_blk26000136_c0_s17_bank43_en;
assign bank_43_p25_addr = memory_commands_blk26000136_c0_s17_bank43_addr;
assign bank_43_p26_en = memory_commands_blk26000136_c0_s37_bank43_en;
assign bank_43_p26_we = memory_commands_blk26000136_c0_s37_bank43_en;
assign bank_43_p26_addr = memory_commands_blk26000136_c0_s37_bank43_addr;
assign bank_43_p27_en = memory_commands_blk26000136_c0_s58_bank43_en;
assign bank_43_p27_we = memory_commands_blk26000136_c0_s58_bank43_en;
assign bank_43_p27_addr = memory_commands_blk26000136_c0_s58_bank43_addr;
assign bank_43_p28_en = memory_commands_blk26000136_c0_s78_bank43_en;
assign bank_43_p28_we = memory_commands_blk26000136_c0_s78_bank43_en;
assign bank_43_p28_addr = memory_commands_blk26000136_c0_s78_bank43_addr;
assign bank_43_p29_en = memory_commands_blk26000136_c0_s98_bank43_en;
assign bank_43_p29_we = memory_commands_blk26000136_c0_s98_bank43_en;
assign bank_43_p29_addr = memory_commands_blk26000136_c0_s98_bank43_addr;
assign bank_43_p30_en = memory_commands_blk26000136_c0_s118_bank43_en;
assign bank_43_p30_we = memory_commands_blk26000136_c0_s118_bank43_en;
assign bank_43_p30_addr = memory_commands_blk26000136_c0_s118_bank43_addr;
assign bank_43_p31_en = memory_commands_blk26000136_c0_s138_bank43_en;
assign bank_43_p31_we = memory_commands_blk26000136_c0_s138_bank43_en;
assign bank_43_p31_addr = memory_commands_blk26000136_c0_s138_bank43_addr;
assign bank_44_p0_en = memory_commands_blk26000040_c0_s9_bank44_en;
assign bank_44_p0_addr = memory_commands_blk26000040_c0_s9_bank44_addr;
assign bank_44_p1_en = memory_commands_blk26000057_c0_s14_bank44_en;
assign bank_44_p1_addr = memory_commands_blk26000057_c0_s14_bank44_addr;
assign bank_44_p2_en = memory_commands_blk26000066_c0_s25_bank44_en;
assign bank_44_p2_addr = memory_commands_blk26000066_c0_s25_bank44_addr;
assign bank_44_p3_en = memory_commands_blk26000066_c0_s29_bank44_en;
assign bank_44_p3_addr = memory_commands_blk26000066_c0_s29_bank44_addr;
assign bank_44_p4_en = memory_commands_blk26000091_c0_s24_bank44_en;
assign bank_44_p4_addr = memory_commands_blk26000091_c0_s24_bank44_addr;
assign bank_44_p5_en = memory_commands_blk26000091_c0_s60_bank44_en;
assign bank_44_p5_addr = memory_commands_blk26000091_c0_s60_bank44_addr;
assign bank_44_p6_en = memory_commands_blk26000091_c0_s96_bank44_en;
assign bank_44_p6_addr = memory_commands_blk26000091_c0_s96_bank44_addr;
assign bank_44_p7_en = memory_commands_blk26000091_c0_s132_bank44_en;
assign bank_44_p7_addr = memory_commands_blk26000091_c0_s132_bank44_addr;
assign bank_44_p8_en = memory_commands_blk26000120_c0_s13_bank44_en;
assign bank_44_p8_we = memory_commands_blk26000120_c0_s13_bank44_en;
assign bank_44_p8_addr = memory_commands_blk26000120_c0_s13_bank44_addr;
assign bank_44_p9_en = memory_commands_blk26000122_c0_s19_bank44_en;
assign bank_44_p9_we = memory_commands_blk26000122_c0_s19_bank44_en;
assign bank_44_p9_addr = memory_commands_blk26000122_c0_s19_bank44_addr;
assign bank_44_p10_en = memory_commands_blk26000122_c0_s39_bank44_en;
assign bank_44_p10_we = memory_commands_blk26000122_c0_s39_bank44_en;
assign bank_44_p10_addr = memory_commands_blk26000122_c0_s39_bank44_addr;
assign bank_44_p11_en = memory_commands_blk26000122_c0_s60_bank44_en;
assign bank_44_p11_we = memory_commands_blk26000122_c0_s60_bank44_en;
assign bank_44_p11_addr = memory_commands_blk26000122_c0_s60_bank44_addr;
assign bank_44_p12_en = memory_commands_blk26000122_c0_s80_bank44_en;
assign bank_44_p12_we = memory_commands_blk26000122_c0_s80_bank44_en;
assign bank_44_p12_addr = memory_commands_blk26000122_c0_s80_bank44_addr;
assign bank_44_p13_en = memory_commands_blk26000122_c0_s100_bank44_en;
assign bank_44_p13_we = memory_commands_blk26000122_c0_s100_bank44_en;
assign bank_44_p13_addr = memory_commands_blk26000122_c0_s100_bank44_addr;
assign bank_44_p14_en = memory_commands_blk26000122_c0_s120_bank44_en;
assign bank_44_p14_we = memory_commands_blk26000122_c0_s120_bank44_en;
assign bank_44_p14_addr = memory_commands_blk26000122_c0_s120_bank44_addr;
assign bank_44_p15_en = memory_commands_blk26000122_c0_s140_bank44_en;
assign bank_44_p15_we = memory_commands_blk26000122_c0_s140_bank44_en;
assign bank_44_p15_addr = memory_commands_blk26000122_c0_s140_bank44_addr;
assign bank_44_p16_en = memory_commands_blk26000127_c0_s13_bank44_en;
assign bank_44_p16_we = memory_commands_blk26000127_c0_s13_bank44_en;
assign bank_44_p16_addr = memory_commands_blk26000127_c0_s13_bank44_addr;
assign bank_44_p17_en = memory_commands_blk26000129_c0_s19_bank44_en;
assign bank_44_p17_we = memory_commands_blk26000129_c0_s19_bank44_en;
assign bank_44_p17_addr = memory_commands_blk26000129_c0_s19_bank44_addr;
assign bank_44_p18_en = memory_commands_blk26000129_c0_s39_bank44_en;
assign bank_44_p18_we = memory_commands_blk26000129_c0_s39_bank44_en;
assign bank_44_p18_addr = memory_commands_blk26000129_c0_s39_bank44_addr;
assign bank_44_p19_en = memory_commands_blk26000129_c0_s60_bank44_en;
assign bank_44_p19_we = memory_commands_blk26000129_c0_s60_bank44_en;
assign bank_44_p19_addr = memory_commands_blk26000129_c0_s60_bank44_addr;
assign bank_44_p20_en = memory_commands_blk26000129_c0_s80_bank44_en;
assign bank_44_p20_we = memory_commands_blk26000129_c0_s80_bank44_en;
assign bank_44_p20_addr = memory_commands_blk26000129_c0_s80_bank44_addr;
assign bank_44_p21_en = memory_commands_blk26000129_c0_s100_bank44_en;
assign bank_44_p21_we = memory_commands_blk26000129_c0_s100_bank44_en;
assign bank_44_p21_addr = memory_commands_blk26000129_c0_s100_bank44_addr;
assign bank_44_p22_en = memory_commands_blk26000129_c0_s120_bank44_en;
assign bank_44_p22_we = memory_commands_blk26000129_c0_s120_bank44_en;
assign bank_44_p22_addr = memory_commands_blk26000129_c0_s120_bank44_addr;
assign bank_44_p23_en = memory_commands_blk26000129_c0_s140_bank44_en;
assign bank_44_p23_we = memory_commands_blk26000129_c0_s140_bank44_en;
assign bank_44_p23_addr = memory_commands_blk26000129_c0_s140_bank44_addr;
assign bank_44_p24_en = memory_commands_blk26000134_c0_s13_bank44_en;
assign bank_44_p24_we = memory_commands_blk26000134_c0_s13_bank44_en;
assign bank_44_p24_addr = memory_commands_blk26000134_c0_s13_bank44_addr;
assign bank_44_p25_en = memory_commands_blk26000136_c0_s19_bank44_en;
assign bank_44_p25_we = memory_commands_blk26000136_c0_s19_bank44_en;
assign bank_44_p25_addr = memory_commands_blk26000136_c0_s19_bank44_addr;
assign bank_44_p26_en = memory_commands_blk26000136_c0_s39_bank44_en;
assign bank_44_p26_we = memory_commands_blk26000136_c0_s39_bank44_en;
assign bank_44_p26_addr = memory_commands_blk26000136_c0_s39_bank44_addr;
assign bank_44_p27_en = memory_commands_blk26000136_c0_s60_bank44_en;
assign bank_44_p27_we = memory_commands_blk26000136_c0_s60_bank44_en;
assign bank_44_p27_addr = memory_commands_blk26000136_c0_s60_bank44_addr;
assign bank_44_p28_en = memory_commands_blk26000136_c0_s80_bank44_en;
assign bank_44_p28_we = memory_commands_blk26000136_c0_s80_bank44_en;
assign bank_44_p28_addr = memory_commands_blk26000136_c0_s80_bank44_addr;
assign bank_44_p29_en = memory_commands_blk26000136_c0_s100_bank44_en;
assign bank_44_p29_we = memory_commands_blk26000136_c0_s100_bank44_en;
assign bank_44_p29_addr = memory_commands_blk26000136_c0_s100_bank44_addr;
assign bank_44_p30_en = memory_commands_blk26000136_c0_s120_bank44_en;
assign bank_44_p30_we = memory_commands_blk26000136_c0_s120_bank44_en;
assign bank_44_p30_addr = memory_commands_blk26000136_c0_s120_bank44_addr;
assign bank_44_p31_en = memory_commands_blk26000136_c0_s140_bank44_en;
assign bank_44_p31_we = memory_commands_blk26000136_c0_s140_bank44_en;
assign bank_44_p31_addr = memory_commands_blk26000136_c0_s140_bank44_addr;
`ifndef SYNTHESIS
`ifndef SIDERIX_DISABLE_SCHEDULE_ASSERTIONS
wire bank_37_p0_command_conflict_n0 = ((((((((((blk26000020_r0_live) && (blk26000020_commit[0])) && (((((direct_out_b26000020_c0_s4_use_e0_exclude_c0_s4 >> 3)) & 5'h1f) !== bank_37_p0_addr) || ((1'b0) !== bank_37_p0_we) || ((1'b0) && (((8'sd0) !== bank_37_p0_wdata))))) | (((blk26000039_r0_live) && (blk26000039_commit[0])) && (((((direct_out_b26000039_c0_s3_use_e0_exclude_c0_s3 >> 3)) & 5'h1f) !== bank_37_p0_addr) || ((1'b0) !== bank_37_p0_we) || ((1'b0) && (((8'sd0) !== bank_37_p0_wdata))))))) | (((((blk26000053_r0_live) && (blk26000053_commit[0])) && (((((8'd208 >> 3)) & 5'h1f) !== bank_37_p0_addr) || ((1'b0) !== bank_37_p0_we) || ((1'b0) && (((8'sd0) !== bank_37_p0_wdata))))) | (((blk26000056_r0_live) && (blk26000056_commit[0])) && (((((direct_out_b26000056_c0_s3_use_e0_exclude_c0_s3 >> 3)) & 5'h1f) !== bank_37_p0_addr) || ((1'b0) !== bank_37_p0_we) || ((1'b0) && (((8'sd0) !== bank_37_p0_wdata))))))))) | (((((((blk26000064_r0_live) && (blk26000064_commit[0])) && (((((direct_out_b26000064_c0_s1_use_e0_exclude_c0_s1 >> 3)) & 5'h1f) !== bank_37_p0_addr) || ((1'b0) !== bank_37_p0_we) || ((1'b0) && (((8'sd0) !== bank_37_p0_wdata))))) | (((blk26000066_r0_live) && (blk26000066_commit[0])) && (((((direct_out_b26000066_c0_s17_use_e0_exclude_c0_s17 >> 3)) & 5'h1f) !== bank_37_p0_addr) || ((1'b0) !== bank_37_p0_we) || ((1'b0) && (((8'sd0) !== bank_37_p0_wdata))))))) | (((((blk26000091_r0_live) && (blk26000091_commit[0])) && (((((direct_out_b26000091_c0_s28_use_e0_exclude_c0_s28 >> 3)) & 5'h1f) !== bank_37_p0_addr) || ((1'b0) !== bank_37_p0_we) || ((1'b0) && (((8'sd0) !== bank_37_p0_wdata))))) | ((memory_commands_blk26000000_c0_s0_bank37_en) && (((memory_commands_blk26000000_c0_s0_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((8'd0) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))))))))) | ((((((((memory_commands_blk26000028_c0_s9_bank37_en) && (((memory_commands_blk26000028_c0_s9_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((8'd2) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000047_c0_s0_bank37_en) && (((memory_commands_blk26000047_c0_s0_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((8'd0) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk26000098_c0_s0_bank37_en) && (((memory_commands_blk26000098_c0_s0_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((8'd2) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000110_c0_s0_bank37_en) && (((memory_commands_blk26000110_c0_s0_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((8'd2) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))))))) | ((((((memory_commands_blk26000120_c0_s0_bank37_en) && (((memory_commands_blk26000120_c0_s0_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((8'd1) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000122_c0_s1_bank37_en) && (((memory_commands_blk26000122_c0_s1_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((store_b122_c0_s1_payload_use_e0) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk26000127_c0_s0_bank37_en) && (((memory_commands_blk26000127_c0_s0_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((8'd1) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000129_c0_s1_bank37_en) && (((memory_commands_blk26000129_c0_s1_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((store_b129_c0_s1_payload_use_e0) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))))))))));
wire bank_37_p0_command_conflict_n1 = (((memory_commands_blk26000134_c0_s0_bank37_en) && (((memory_commands_blk26000134_c0_s0_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((8'd1) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000136_c0_s1_bank37_en) && (((memory_commands_blk26000136_c0_s1_bank37_addr) !== bank_37_p0_addr) || ((1'b1) !== bank_37_p0_we) || ((1'b1) && (((store_b136_c0_s1_payload_use_e0) !== bank_37_p0_wdata) || ((1'd1) !== 1'd1))))));
always @(posedge clk) begin
    if (rst_n && ((bank_37_p0_command_conflict_n0) | (bank_37_p0_command_conflict_n1)))
        $fatal(1, "local-memory bank 37 port 0 received conflicting scheduled commands");
    if (rst_n && ((((((((blk26000066_r0_live) && (blk26000066_commit[0])) && (((((direct_out_b26000066_c0_s18_use_e0_exclude_c0_s18 >> 3)) & 5'h1f) !== bank_37_p1_addr) || ((1'b0) !== bank_37_p1_we) || ((1'b0) && (((8'sd0) !== bank_37_p1_wdata))))) | (((blk26000091_r0_live) && (blk26000091_commit[0])) && (((((direct_out_b26000091_c0_s64_use_e0_exclude_c0_s64 >> 3)) & 5'h1f) !== bank_37_p1_addr) || ((1'b0) !== bank_37_p1_we) || ((1'b0) && (((8'sd0) !== bank_37_p1_wdata))))))) | ((((memory_commands_blk26000000_c0_s4_bank37_en) && (((memory_commands_blk26000000_c0_s4_bank37_addr) !== bank_37_p1_addr) || ((1'b1) !== bank_37_p1_we) || ((1'b1) && (((8'd2) !== bank_37_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000122_c0_s21_bank37_en) && (((memory_commands_blk26000122_c0_s21_bank37_addr) !== bank_37_p1_addr) || ((1'b1) !== bank_37_p1_we) || ((1'b1) && (((store_b122_c0_s21_payload_use_e0) !== bank_37_p1_wdata) || ((1'd1) !== 1'd1))))))))) | ((((memory_commands_blk26000129_c0_s21_bank37_en) && (((memory_commands_blk26000129_c0_s21_bank37_addr) !== bank_37_p1_addr) || ((1'b1) !== bank_37_p1_we) || ((1'b1) && (((store_b129_c0_s21_payload_use_e0) !== bank_37_p1_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000136_c0_s21_bank37_en) && (((memory_commands_blk26000136_c0_s21_bank37_addr) !== bank_37_p1_addr) || ((1'b1) !== bank_37_p1_we) || ((1'b1) && (((store_b136_c0_s21_payload_use_e0) !== bank_37_p1_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 37 port 1 received conflicting scheduled commands");
    if (rst_n && ((((((((blk26000091_r0_live) && (blk26000091_commit[0])) && (((((direct_out_b26000091_c0_s100_use_e0_exclude_c0_s100 >> 3)) & 5'h1f) !== bank_37_p2_addr) || ((1'b0) !== bank_37_p2_we) || ((1'b0) && (((8'sd0) !== bank_37_p2_wdata))))) | ((memory_commands_blk26000000_c0_s5_bank37_en) && (((memory_commands_blk26000000_c0_s5_bank37_addr) !== bank_37_p2_addr) || ((1'b1) !== bank_37_p2_we) || ((1'b1) && (((8'd0) !== bank_37_p2_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk26000122_c0_s42_bank37_en) && (((memory_commands_blk26000122_c0_s42_bank37_addr) !== bank_37_p2_addr) || ((1'b1) !== bank_37_p2_we) || ((1'b1) && (((store_b122_c0_s42_payload_use_e0) !== bank_37_p2_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000129_c0_s42_bank37_en) && (((memory_commands_blk26000129_c0_s42_bank37_addr) !== bank_37_p2_addr) || ((1'b1) !== bank_37_p2_we) || ((1'b1) && (((store_b129_c0_s42_payload_use_e0) !== bank_37_p2_wdata) || ((1'd1) !== 1'd1))))))))) | ((memory_commands_blk26000136_c0_s42_bank37_en) && (((memory_commands_blk26000136_c0_s42_bank37_addr) !== bank_37_p2_addr) || ((1'b1) !== bank_37_p2_we) || ((1'b1) && (((store_b136_c0_s42_payload_use_e0) !== bank_37_p2_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 37 port 2 received conflicting scheduled commands");
    if (rst_n && ((((((((blk26000091_r0_live) && (blk26000091_commit[0])) && (((((direct_out_b26000091_c0_s136_use_e0_exclude_c0_s136 >> 3)) & 5'h1f) !== bank_37_p3_addr) || ((1'b0) !== bank_37_p3_we) || ((1'b0) && (((8'sd0) !== bank_37_p3_wdata))))) | ((memory_commands_blk26000000_c0_s9_bank37_en) && (((memory_commands_blk26000000_c0_s9_bank37_addr) !== bank_37_p3_addr) || ((1'b1) !== bank_37_p3_we) || ((1'b1) && (((8'd2) !== bank_37_p3_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk26000122_c0_s62_bank37_en) && (((memory_commands_blk26000122_c0_s62_bank37_addr) !== bank_37_p3_addr) || ((1'b1) !== bank_37_p3_we) || ((1'b1) && (((store_b122_c0_s62_payload_use_e0) !== bank_37_p3_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000129_c0_s62_bank37_en) && (((memory_commands_blk26000129_c0_s62_bank37_addr) !== bank_37_p3_addr) || ((1'b1) !== bank_37_p3_we) || ((1'b1) && (((store_b129_c0_s62_payload_use_e0) !== bank_37_p3_wdata) || ((1'd1) !== 1'd1))))))))) | ((memory_commands_blk26000136_c0_s62_bank37_en) && (((memory_commands_blk26000136_c0_s62_bank37_addr) !== bank_37_p3_addr) || ((1'b1) !== bank_37_p3_we) || ((1'b1) && (((store_b136_c0_s62_payload_use_e0) !== bank_37_p3_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 37 port 3 received conflicting scheduled commands");
    if (rst_n && (((((memory_commands_blk26000000_c0_s10_bank37_en) && (((memory_commands_blk26000000_c0_s10_bank37_addr) !== bank_37_p4_addr) || ((1'b1) !== bank_37_p4_we) || ((1'b1) && (((8'd0) !== bank_37_p4_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000122_c0_s82_bank37_en) && (((memory_commands_blk26000122_c0_s82_bank37_addr) !== bank_37_p4_addr) || ((1'b1) !== bank_37_p4_we) || ((1'b1) && (((store_b122_c0_s82_payload_use_e0) !== bank_37_p4_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk26000129_c0_s82_bank37_en) && (((memory_commands_blk26000129_c0_s82_bank37_addr) !== bank_37_p4_addr) || ((1'b1) !== bank_37_p4_we) || ((1'b1) && (((store_b129_c0_s82_payload_use_e0) !== bank_37_p4_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000136_c0_s82_bank37_en) && (((memory_commands_blk26000136_c0_s82_bank37_addr) !== bank_37_p4_addr) || ((1'b1) !== bank_37_p4_we) || ((1'b1) && (((store_b136_c0_s82_payload_use_e0) !== bank_37_p4_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 37 port 4 received conflicting scheduled commands");
    if (rst_n && (((((memory_commands_blk26000000_c0_s14_bank37_en) && (((memory_commands_blk26000000_c0_s14_bank37_addr) !== bank_37_p5_addr) || ((1'b1) !== bank_37_p5_we) || ((1'b1) && (((8'd2) !== bank_37_p5_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000122_c0_s102_bank37_en) && (((memory_commands_blk26000122_c0_s102_bank37_addr) !== bank_37_p5_addr) || ((1'b1) !== bank_37_p5_we) || ((1'b1) && (((store_b122_c0_s102_payload_use_e0) !== bank_37_p5_wdata) || ((1'd1) !== 1'd1))))))) | ((((memory_commands_blk26000129_c0_s102_bank37_en) && (((memory_commands_blk26000129_c0_s102_bank37_addr) !== bank_37_p5_addr) || ((1'b1) !== bank_37_p5_we) || ((1'b1) && (((store_b129_c0_s102_payload_use_e0) !== bank_37_p5_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000136_c0_s102_bank37_en) && (((memory_commands_blk26000136_c0_s102_bank37_addr) !== bank_37_p5_addr) || ((1'b1) !== bank_37_p5_we) || ((1'b1) && (((store_b136_c0_s102_payload_use_e0) !== bank_37_p5_wdata) || ((1'd1) !== 1'd1)))))))))
        $fatal(1, "local-memory bank 37 port 5 received conflicting scheduled commands");
    if (rst_n && (((((memory_commands_blk26000122_c0_s122_bank37_en) && (((memory_commands_blk26000122_c0_s122_bank37_addr) !== bank_37_p6_addr) || ((1'b1) !== bank_37_p6_we) || ((1'b1) && (((store_b122_c0_s122_payload_use_e0) !== bank_37_p6_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000129_c0_s122_bank37_en) && (((memory_commands_blk26000129_c0_s122_bank37_addr) !== bank_37_p6_addr) || ((1'b1) !== bank_37_p6_we) || ((1'b1) && (((store_b129_c0_s122_payload_use_e0) !== bank_37_p6_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk26000136_c0_s122_bank37_en) && (((memory_commands_blk26000136_c0_s122_bank37_addr) !== bank_37_p6_addr) || ((1'b1) !== bank_37_p6_we) || ((1'b1) && (((store_b136_c0_s122_payload_use_e0) !== bank_37_p6_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 37 port 6 received conflicting scheduled commands");
    if (rst_n && (((((memory_commands_blk26000122_c0_s142_bank37_en) && (((memory_commands_blk26000122_c0_s142_bank37_addr) !== bank_37_p7_addr) || ((1'b1) !== bank_37_p7_we) || ((1'b1) && (((store_b122_c0_s142_payload_use_e0) !== bank_37_p7_wdata) || ((1'd1) !== 1'd1))))) | ((memory_commands_blk26000129_c0_s142_bank37_en) && (((memory_commands_blk26000129_c0_s142_bank37_addr) !== bank_37_p7_addr) || ((1'b1) !== bank_37_p7_we) || ((1'b1) && (((store_b129_c0_s142_payload_use_e0) !== bank_37_p7_wdata) || ((1'd1) !== 1'd1))))))) | ((memory_commands_blk26000136_c0_s142_bank37_en) && (((memory_commands_blk26000136_c0_s142_bank37_addr) !== bank_37_p7_addr) || ((1'b1) !== bank_37_p7_we) || ((1'b1) && (((store_b136_c0_s142_payload_use_e0) !== bank_37_p7_wdata) || ((1'd1) !== 1'd1)))))))
        $fatal(1, "local-memory bank 37 port 7 received conflicting scheduled commands");
end
`endif
`endif

`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000001_commit[1])) begin
    if (siderix_stream_notices0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_notices0, $unsigned(stream_capture_b1_c1_p0_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_notices0, $unsigned(stream_capture_b1_c1_p0_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000008_commit[1])) begin
    if (siderix_stream_tail_waiting == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tail_waiting, $unsigned(stream_capture_b8_c1_p17_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tail_waiting, $unsigned(stream_capture_b8_c1_p17_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000010_commit[0])) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_pin_endpoint20_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_pin_endpoint20_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000012_commit[0])) begin
    if (siderix_stream_tail_granted == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tail_granted, $unsigned(stream_pin_endpoint18_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_tail_granted, $unsigned(stream_pin_endpoint18_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000015_commit[1])) begin
    if (siderix_stream_committed == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_committed, $unsigned(stream_capture_b15_c1_p19_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_committed, $unsigned(stream_capture_b15_c1_p19_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000017_commit[0])) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b17_c0_p20_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b17_c0_p20_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000023_commit[0])) begin
    if (siderix_stream_commands0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands0, $unsigned(stream_capture_b23_c0_p5_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands0, $unsigned(stream_capture_b23_c0_p5_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000024_commit[0])) begin
    if (siderix_stream_commands1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands1, $unsigned(stream_capture_b24_c0_p6_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands1, $unsigned(stream_capture_b24_c0_p6_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000025_commit[0])) begin
    if (siderix_stream_commands_ps == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands_ps, $unsigned(stream_capture_b25_c0_p7_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands_ps, $unsigned(stream_capture_b25_c0_p7_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000034_commit[0])) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b34_c0_p20_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b34_c0_p20_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000042_commit[0])) begin
    if (siderix_stream_commands0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands0, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands0, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000043_commit[0])) begin
    if (siderix_stream_commands_ps == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands_ps, $unsigned(stream_pin_endpoint7_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands_ps, $unsigned(stream_pin_endpoint7_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000045_commit[0])) begin
    if (siderix_stream_commands1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands1, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands1, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000046_commit[0])) begin
    if (siderix_stream_events == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b46_c0_p20_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_events, $unsigned(stream_capture_b46_c0_p20_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000052_commit[0])) begin
    if (siderix_stream_selected == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_selected, $unsigned(stream_pin_endpoint16_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_selected, $unsigned(stream_pin_endpoint16_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000053_commit[0])) begin
    if (siderix_input_0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_0, $signed(in_param_0), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_0, $signed(in_param_0), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000068_commit[0])) begin
    if (siderix_stream_commands0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands0, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands0, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000069_commit[0])) begin
    if (siderix_stream_commands_ps == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands_ps, $unsigned(stream_pin_endpoint7_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands_ps, $unsigned(stream_pin_endpoint7_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000070_commit[0])) begin
    if (siderix_stream_commands1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands1, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands1, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000078_commit[0])) begin
    if (siderix_stream_start00 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start00, $unsigned(stream_pin_endpoint8_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start00, $unsigned(stream_pin_endpoint8_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000079_commit[0])) begin
    if (siderix_stream_start10 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start10, $unsigned(stream_pin_endpoint10_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start10, $unsigned(stream_pin_endpoint10_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000081_commit[0])) begin
    if (siderix_stream_start11 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start11, $unsigned(stream_pin_endpoint11_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start11, $unsigned(stream_pin_endpoint11_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000082_commit[0])) begin
    if (siderix_stream_start_ps0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start_ps0, $unsigned(stream_pin_endpoint12_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start_ps0, $unsigned(stream_pin_endpoint12_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000083_commit[0])) begin
    if (siderix_stream_start_ps1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start_ps1, $unsigned(stream_pin_endpoint13_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start_ps1, $unsigned(stream_pin_endpoint13_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000084_commit[0])) begin
    if (siderix_stream_start01 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start01, $unsigned(stream_pin_endpoint9_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_start01, $unsigned(stream_pin_endpoint9_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000092_commit[1])) begin
    if (siderix_stream_fences0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_fences0, $unsigned(stream_capture_b92_c1_p3_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_fences0, $unsigned(stream_capture_b92_c1_p3_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000096_commit[0])) begin
    if (siderix_stream_applied0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_applied0, $unsigned(stream_pin_endpoint14_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_applied0, $unsigned(stream_pin_endpoint14_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000097_commit[0])) begin
    if (siderix_stream_commands0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands0, $unsigned(stream_capture_b97_c0_p5_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands0, $unsigned(stream_capture_b97_c0_p5_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000100_commit[0])) begin
    if (siderix_stream_commands0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands0, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands0, $unsigned(stream_pin_endpoint5_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000101_commit[0])) begin
    if (siderix_stream_applied0 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_applied0, $unsigned(stream_pin_endpoint14_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_applied0, $unsigned(stream_pin_endpoint14_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000104_commit[1])) begin
    if (siderix_stream_fences1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_fences1, $unsigned(stream_capture_b104_c1_p4_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_fences1, $unsigned(stream_capture_b104_c1_p4_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000108_commit[0])) begin
    if (siderix_stream_applied1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_applied1, $unsigned(stream_pin_endpoint15_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_applied1, $unsigned(stream_pin_endpoint15_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000109_commit[0])) begin
    if (siderix_stream_commands1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands1, $unsigned(stream_capture_b109_c0_p6_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands1, $unsigned(stream_capture_b109_c0_p6_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000112_commit[0])) begin
    if (siderix_stream_commands1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands1, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_commands1, $unsigned(stream_pin_endpoint6_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000113_commit[0])) begin
    if (siderix_stream_applied1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_applied1, $unsigned(stream_pin_endpoint15_offer_credit), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_applied1, $unsigned(stream_pin_endpoint15_offer_credit), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000123_commit[1])) begin
    if (siderix_stream_notices1 == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_notices1, $unsigned(stream_capture_b123_c1_p1_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_notices1, $unsigned(stream_capture_b123_c1_p1_present), siderix_clock);
end
`endif
`ifdef SIDERIX_OBSERVE
always @(posedge clk) if (siderix_observe && rst_n && (blk26000130_commit[1])) begin
    if (siderix_stream_notices_ps == "") $fatal(1, "live input lost its replay origin");
    $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_notices_ps, $unsigned(stream_capture_b130_c1_p2_present), siderix_clock);
    if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_stream_notices_ps, $unsigned(stream_capture_b130_c1_p2_present), siderix_clock);
end
`endif
// Architectural write networks (one-hot per context row)
wire arch_r4096_c0_we = (blk26000000_r0_live && blk26000000_commit[0]);
wire arch_r4097_c0_we = (blk26000000_r0_live && blk26000000_commit[0]);
wire arch_r4098_c0_we = (blk26000000_r0_live && blk26000000_commit[0]);
wire arch_r4099_c0_we = (blk26000000_r0_live && blk26000000_commit[0]);
wire arch_r4100_c0_we = (blk26000000_r0_live && blk26000000_commit[0]);
wire arch_r4101_c0_we = (blk26000000_r0_live && blk26000000_commit[0]);
wire arch_r4102_c0_we = (blk26000000_r0_live && blk26000000_commit[0]);
wire arch_r4103_c0_we = (blk26000000_r0_live && blk26000000_commit[0]);
wire arch_r4104_c0_we = (blk26000000_r0_live && blk26000000_commit[0]);
wire arch_r4105_c0_we = (blk26000000_r0_live && blk26000000_commit[0]);
wire arch_r4106_c0_we = ((blk26000132_r0_live && blk26000132_r0_take_1) || (blk26000135_r0_live && blk26000135_r0_take_0));
reg arch_wd_r4106_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000132_r0_live && (blk26000132_r0_take_1))): arch_wd_r4106_c0 = (1'sd3);
        ((blk26000135_r0_live && (blk26000135_r0_take_0))): arch_wd_r4106_c0 = (direct_out_b26000135_c0_s2_use_e0_exclude_c0_s2[0]);
        default: arch_wd_r4106_c0 = 'bx;
    endcase
end
wire arch_r4107_c0_we = ((blk26000080_r0_live || (blk26000125_r0_live && blk26000125_r0_take_1)) || (blk26000128_r0_live && blk26000128_r0_take_0));
reg [1:0] arch_wd_r4107_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000080_r0_live && (blk26000080_r0_live))): arch_wd_r4107_c0 = (arch_r4199);
        ((blk26000125_r0_live && (blk26000125_r0_take_1))): arch_wd_r4107_c0 = (2'd3);
        ((blk26000128_r0_live && (blk26000128_r0_take_0))): arch_wd_r4107_c0 = (2'd2);
        default: arch_wd_r4107_c0 = 'bx;
    endcase
end
wire arch_r4108_c0_we = ((blk26000080_r0_live || (blk26000117_r0_live && blk26000117_r0_take_1)) || (blk26000119_r0_live && blk26000119_r0_take_0));
reg [1:0] arch_wd_r4108_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000080_r0_live && (blk26000080_r0_live))): arch_wd_r4108_c0 = (arch_r4209);
        ((blk26000117_r0_live && (blk26000117_r0_take_1))): arch_wd_r4108_c0 = (2'd3);
        ((blk26000119_r0_live && (blk26000119_r0_take_0))): arch_wd_r4108_c0 = (2'd2);
        default: arch_wd_r4108_c0 = 'bx;
    endcase
end
wire arch_r4109_c0_we = ((blk26000055_r0_live && blk26000055_r0_take_0) || (blk26000065_r0_live && blk26000065_r0_take_0));
reg [31:0] arch_wd_r4109_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000055_r0_live && (blk26000055_r0_take_0))): arch_wd_r4109_c0 = (initial_r4181_read);
        ((blk26000065_r0_live && (blk26000065_r0_take_0))): arch_wd_r4109_c0 = (arch_r4190);
        default: arch_wd_r4109_c0 = 'bx;
    endcase
end
wire arch_r4110_c0_we = ((blk26000055_r0_live && blk26000055_r0_take_0) || (blk26000065_r0_live && blk26000065_r0_take_0));
reg [1:0] arch_wd_r4110_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000055_r0_live && (blk26000055_r0_take_0))): arch_wd_r4110_c0 = (initial_r4180_read);
        ((blk26000065_r0_live && (blk26000065_r0_take_0))): arch_wd_r4110_c0 = (arch_r4191);
        default: arch_wd_r4110_c0 = 'bx;
    endcase
end
wire arch_r4111_c0_we = (blk26000020_r0_live && blk26000020_r0_c1_active);
wire arch_r4112_c0_we = ((blk26000017_r0_live && blk26000017_r0_take_0) || (blk26000020_r0_live && blk26000020_r0_c1_active));
reg [7:0] arch_wd_r4112_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000017_r0_live && (blk26000017_r0_take_0))): arch_wd_r4112_c0 = (arch_r4111);
        ((blk26000020_r0_live && (blk26000020_r0_c1_active))): arch_wd_r4112_c0 = (direct_out_b26000020_c1_s13_use_e1_exclude_c1_s13);
        default: arch_wd_r4112_c0 = 'bx;
    endcase
end
wire arch_r4113_c0_we = (((((((((((((((blk26000017_r0_live && blk26000017_r0_take_0) || (blk26000060_r0_live && blk26000060_r0_take_1)) || (blk26000020_r0_live && blk26000020_commit[0])) || (blk26000033_r0_live && blk26000033_r0_take_0)) || (blk26000052_r0_live && blk26000052_r0_take_0)) || (blk26000068_r0_live && blk26000068_r0_take_1)) || (blk26000069_r0_live && blk26000069_r0_take_1)) || (blk26000070_r0_live && blk26000070_r0_take_0)) || (blk26000078_r0_live && blk26000078_r0_take_1)) || (blk26000079_r0_live && blk26000079_r0_take_1)) || (blk26000081_r0_live && blk26000081_r0_take_1)) || (blk26000082_r0_live && blk26000082_r0_take_1)) || (blk26000083_r0_live && blk26000083_r0_take_1)) || (blk26000084_r0_live && blk26000084_r0_take_1)) || (blk26000091_r0_live && blk26000091_r0_c0_commit));
reg arch_wd_r4113_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000017_r0_live && (blk26000017_r0_take_0)) || (blk26000060_r0_live && (blk26000060_r0_take_1))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000020_r0_live && (blk26000020_commit[0]))): arch_wd_r4113_c0 = (1'd1);
        ((blk26000033_r0_live && (blk26000033_r0_take_0))): arch_wd_r4113_c0 = (arch_r4167);
        ((blk26000052_r0_live && (blk26000052_r0_take_0))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000068_r0_live && (blk26000068_r0_take_1))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000069_r0_live && (blk26000069_r0_take_1))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000070_r0_live && (blk26000070_r0_take_0))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000078_r0_live && (blk26000078_r0_take_1))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000079_r0_live && (blk26000079_r0_take_1))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000081_r0_live && (blk26000081_r0_take_1))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000082_r0_live && (blk26000082_r0_take_1))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000083_r0_live && (blk26000083_r0_take_1))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000084_r0_live && (blk26000084_r0_take_1))): arch_wd_r4113_c0 = (1'd0);
        ((blk26000091_r0_live && (blk26000091_r0_c0_commit))): arch_wd_r4113_c0 = (1'd0);
        default: arch_wd_r4113_c0 = 'bx;
    endcase
end
wire arch_r4115_c0_we = ((((((blk26000008_r0_live && blk26000008_r0_take_1) || ((blk26000010_r0_live && blk26000010_r0_take_1) || (blk26000012_r0_live && blk26000012_r0_take_1))) || (blk26000015_r0_live && blk26000015_r0_take_1)) || (blk26000017_r0_live && blk26000017_r0_take_2)) || (blk26000026_r0_live && blk26000026_r0_take_1)) || blk26000028_r0_live);
reg [2:0] arch_wd_r4115_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000008_r0_live && (blk26000008_r0_take_1))): arch_wd_r4115_c0 = (3'd0);
        ((blk26000010_r0_live && (blk26000010_r0_take_1)) || (blk26000012_r0_live && (blk26000012_r0_take_1))): arch_wd_r4115_c0 = (3'd1);
        ((blk26000015_r0_live && (blk26000015_r0_take_1))): arch_wd_r4115_c0 = (3'd2);
        ((blk26000017_r0_live && (blk26000017_r0_take_2))): arch_wd_r4115_c0 = (3'd3);
        ((blk26000026_r0_live && (blk26000026_r0_take_1))): arch_wd_r4115_c0 = (3'd4);
        ((blk26000028_r0_live && (blk26000028_r0_live))): arch_wd_r4115_c0 = (3'd0);
        default: arch_wd_r4115_c0 = 'bx;
    endcase
end
wire arch_r4116_c0_we = (blk26000091_r0_live && blk26000091_r0_c0_commit);
wire [1:0] arch_wd_r4116_c0 = arch_r4193;
wire arch_r4117_c0_we = (((((blk26000015_r0_live && blk26000015_r0_take_1) || (blk26000017_r0_live && blk26000017_r0_take_2)) || (blk26000029_r0_live && blk26000029_r0_take_0)) || ((((blk26000034_r0_live || (blk26000035_r0_live && blk26000035_r0_take_0)) || (blk26000049_r0_live && blk26000049_r0_c0_commit)) || (blk26000050_r0_live && blk26000050_r0_c0_commit)) || (blk26000051_r0_live && blk26000051_r0_c0_commit))) || (blk26000091_r0_live && blk26000091_r0_c0_commit));
reg arch_wd_r4117_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000015_r0_live && (blk26000015_r0_take_1)) || (blk26000017_r0_live && (blk26000017_r0_take_2))): arch_wd_r4117_c0 = (1'd1);
        ((blk26000029_r0_live && (blk26000029_r0_take_0))): arch_wd_r4117_c0 = (arch_r4151);
        ((blk26000034_r0_live && (blk26000034_r0_live)) || (blk26000035_r0_live && (blk26000035_r0_take_0)) || (blk26000049_r0_live && (blk26000049_r0_c0_commit)) || (blk26000050_r0_live && (blk26000050_r0_c0_commit)) || (blk26000051_r0_live && (blk26000051_r0_c0_commit))): arch_wd_r4117_c0 = (arch_r4153);
        ((blk26000091_r0_live && (blk26000091_r0_c0_commit))): arch_wd_r4117_c0 = (1'd1);
        default: arch_wd_r4117_c0 = 'bx;
    endcase
end
wire arch_r4147_c0_we = ((blk26000023_r0_live || blk26000024_r0_live) || blk26000025_r0_live);
reg arch_wd_r4147_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000023_r0_live && (blk26000023_r0_live))): arch_wd_r4147_c0 = (stream_capture_b23_c0_p5_offer_credit);
        ((blk26000024_r0_live && (blk26000024_r0_live))): arch_wd_r4147_c0 = (stream_capture_b24_c0_p6_offer_credit);
        ((blk26000025_r0_live && (blk26000025_r0_live))): arch_wd_r4147_c0 = (stream_capture_b25_c0_p7_offer_credit);
        default: arch_wd_r4147_c0 = 'bx;
    endcase
end
wire arch_r4149_c0_we = (((blk26000004_r0_live && blk26000004_r0_take_1) || (blk26000007_r0_live && blk26000007_r0_take_1)) || (blk26000115_r0_live && blk26000115_r0_take_1));
reg arch_wd_r4149_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000004_r0_live && (blk26000004_r0_take_1)) || (blk26000007_r0_live && (blk26000007_r0_take_1))): arch_wd_r4149_c0 = (1'd1);
        ((blk26000115_r0_live && (blk26000115_r0_take_1))): arch_wd_r4149_c0 = (1'd0);
        default: arch_wd_r4149_c0 = 'bx;
    endcase
end
wire arch_r4151_c0_we = (((blk26000004_r0_live && blk26000004_r0_take_1) || (blk26000007_r0_live && blk26000007_r0_take_1)) || (blk26000115_r0_live && blk26000115_r0_take_1));
reg arch_wd_r4151_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000004_r0_live && (blk26000004_r0_take_1)) || (blk26000007_r0_live && (blk26000007_r0_take_1))): arch_wd_r4151_c0 = (1'd1);
        ((blk26000115_r0_live && (blk26000115_r0_take_1))): arch_wd_r4151_c0 = (1'd0);
        default: arch_wd_r4151_c0 = 'bx;
    endcase
end
wire arch_r4153_c0_we = ((((((blk26000008_r0_live && blk26000008_r0_take_1) || (blk26000010_r0_live && blk26000010_r0_take_1)) || (blk26000012_r0_live && blk26000012_r0_take_1)) || (blk26000026_r0_live && blk26000026_r0_take_1)) || blk26000028_r0_live) || (blk26000029_r0_live && blk26000029_r0_take_1));
reg arch_wd_r4153_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000008_r0_live && (blk26000008_r0_take_1)) || (blk26000010_r0_live && (blk26000010_r0_take_1)) || (blk26000012_r0_live && (blk26000012_r0_take_1)) || (blk26000026_r0_live && (blk26000026_r0_take_1))): arch_wd_r4153_c0 = (1'd1);
        ((blk26000028_r0_live && (blk26000028_r0_live))): arch_wd_r4153_c0 = (1'd0);
        ((blk26000029_r0_live && (blk26000029_r0_take_1))): arch_wd_r4153_c0 = (arch_r4151);
        default: arch_wd_r4153_c0 = 'bx;
    endcase
end
wire arch_r4154_c0_we = ((((((blk26000008_r0_live && blk26000008_r0_take_1) || (blk26000010_r0_live && blk26000010_r0_take_1)) || (blk26000012_r0_live && blk26000012_r0_take_1)) || (blk26000026_r0_live && blk26000026_r0_take_1)) || blk26000028_r0_live) || (blk26000029_r0_live && blk26000029_r0_take_1));
reg arch_wd_r4154_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000008_r0_live && (blk26000008_r0_take_1)) || (blk26000010_r0_live && (blk26000010_r0_take_1)) || (blk26000012_r0_live && (blk26000012_r0_take_1)) || (blk26000026_r0_live && (blk26000026_r0_take_1))): arch_wd_r4154_c0 = (1'd1);
        ((blk26000028_r0_live && (blk26000028_r0_live))): arch_wd_r4154_c0 = (1'd0);
        ((blk26000029_r0_live && (blk26000029_r0_take_1))): arch_wd_r4154_c0 = (arch_r4149);
        default: arch_wd_r4154_c0 = 'bx;
    endcase
end
wire arch_r4162_c0_we = ((blk26000029_r0_live && blk26000029_r0_take_0) || ((((blk26000034_r0_live || (blk26000035_r0_live && blk26000035_r0_take_0)) || (blk26000049_r0_live && blk26000049_r0_c0_commit)) || (blk26000050_r0_live && blk26000050_r0_c0_commit)) || (blk26000051_r0_live && blk26000051_r0_c0_commit)));
reg arch_wd_r4162_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000029_r0_live && (blk26000029_r0_take_0))): arch_wd_r4162_c0 = (arch_r4149);
        ((blk26000034_r0_live && (blk26000034_r0_live)) || (blk26000035_r0_live && (blk26000035_r0_take_0)) || (blk26000049_r0_live && (blk26000049_r0_c0_commit)) || (blk26000050_r0_live && (blk26000050_r0_c0_commit)) || (blk26000051_r0_live && (blk26000051_r0_c0_commit))): arch_wd_r4162_c0 = (arch_r4154);
        default: arch_wd_r4162_c0 = 'bx;
    endcase
end
wire arch_r4167_c0_we = ((((((blk26000029_r0_live && blk26000029_r0_take_0) || blk26000034_r0_live) || (blk26000035_r0_live && blk26000035_r0_take_0)) || (blk26000049_r0_live && blk26000049_r0_c0_commit)) || (blk26000050_r0_live && blk26000050_r0_c0_commit)) || (blk26000051_r0_live && blk26000051_r0_c0_commit));
reg arch_wd_r4167_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000029_r0_live && (blk26000029_r0_take_0))): arch_wd_r4167_c0 = (arch_r4113);
        ((blk26000034_r0_live && (blk26000034_r0_live))): arch_wd_r4167_c0 = (direct_out_b26000034_c0_s1_use_e0_exclude_c0_s1);
        ((blk26000035_r0_live && (blk26000035_r0_take_0))): arch_wd_r4167_c0 = (1'd0);
        ((blk26000049_r0_live && (blk26000049_r0_c0_commit))): arch_wd_r4167_c0 = (1'd0);
        ((blk26000050_r0_live && (blk26000050_r0_c0_commit))): arch_wd_r4167_c0 = (1'd0);
        ((blk26000051_r0_live && (blk26000051_r0_c0_commit))): arch_wd_r4167_c0 = (1'd0);
        default: arch_wd_r4167_c0 = 'bx;
    endcase
end
wire arch_r4169_c0_we = ((blk26000035_r0_live && blk26000035_r0_take_2) || blk26000038_r0_live);
reg [1:0] arch_wd_r4169_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000035_r0_live && (blk26000035_r0_take_2))): arch_wd_r4169_c0 = (initial_r4169_read);
        ((blk26000038_r0_live && (blk26000038_r0_live))): arch_wd_r4169_c0 = (direct_out_b26000038_c0_s0_use_e0_exclude_c0_s0);
        default: arch_wd_r4169_c0 = 'bx;
    endcase
end
wire arch_r4170_c0_we = ((blk26000035_r0_live && blk26000035_r0_take_2) || blk26000038_r0_live);
reg [1:0] arch_wd_r4170_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000035_r0_live && (blk26000035_r0_take_2))): arch_wd_r4170_c0 = (2'd0);
        ((blk26000038_r0_live && (blk26000038_r0_live))): arch_wd_r4170_c0 = (2'd2);
        default: arch_wd_r4170_c0 = 'bx;
    endcase
end
wire arch_r4174_c0_we = ((blk26000035_r0_live && blk26000035_r0_take_2) || blk26000038_r0_live);
reg [1:0] arch_wd_r4174_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000035_r0_live && (blk26000035_r0_take_2))): arch_wd_r4174_c0 = (2'd2);
        ((blk26000038_r0_live && (blk26000038_r0_live))): arch_wd_r4174_c0 = (initial_r4169_read);
        default: arch_wd_r4174_c0 = 'bx;
    endcase
end
wire arch_r4176_c0_we = (blk26000040_r0_live && blk26000040_commit[0]);
wire arch_r4177_c0_we = (blk26000053_r0_live && blk26000053_commit[0]);
wire arch_r4178_c0_we = (blk26000053_r0_live && blk26000053_commit[0]);
wire [7:0] arch_wd_r4178_c0 = bank_37_p0_rdata;
wire arch_r4179_c0_we = ((blk26000057_r0_live && blk26000057_r0_take_1) || blk26000064_r0_live);
reg arch_wd_r4179_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000057_r0_live && (blk26000057_r0_take_1))): arch_wd_r4179_c0 = (initial_r4179_read);
        ((blk26000064_r0_live && (blk26000064_r0_live))): arch_wd_r4179_c0 = (1'd1);
        default: arch_wd_r4179_c0 = 'bx;
    endcase
end
wire arch_r4180_c0_we = ((blk26000057_r0_live && blk26000057_r0_take_1) || blk26000064_r0_live);
reg [1:0] arch_wd_r4180_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000057_r0_live && (blk26000057_r0_take_1))): arch_wd_r4180_c0 = (initial_r4180_read);
        ((blk26000064_r0_live && (blk26000064_r0_live))): arch_wd_r4180_c0 = (direct_out_b26000064_c0_s23_use_e0_exclude_c0_s23);
        default: arch_wd_r4180_c0 = 'bx;
    endcase
end
wire arch_r4181_c0_we = ((blk26000057_r0_live && blk26000057_r0_take_1) || blk26000064_r0_live);
reg [31:0] arch_wd_r4181_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000057_r0_live && (blk26000057_r0_take_1))): arch_wd_r4181_c0 = (initial_r4181_read);
        ((blk26000064_r0_live && (blk26000064_r0_live))): arch_wd_r4181_c0 = (direct_out_b26000064_c0_s22_use_e0_exclude_c0_s22);
        default: arch_wd_r4181_c0 = 'bx;
    endcase
end
wire arch_r4182_c0_we = (blk26000065_r0_live && blk26000065_r0_take_1);
wire arch_r4183_c0_we = (blk26000055_r0_live && blk26000055_r0_take_1);
wire arch_r4184_c0_we = (blk26000056_r0_live && blk26000056_commit[0]);
wire arch_r4187_c0_we = ((blk26000055_r0_live && blk26000055_r0_take_0) || (blk26000065_r0_live && blk26000065_r0_take_0));
reg arch_wd_r4187_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000055_r0_live && (blk26000055_r0_take_0))): arch_wd_r4187_c0 = (initial_r4179_read);
        ((blk26000065_r0_live && (blk26000065_r0_take_0))): arch_wd_r4187_c0 = (arch_r4192);
        default: arch_wd_r4187_c0 = 'bx;
    endcase
end
wire arch_r4193_c0_we = (blk26000062_r0_live || (blk26000063_r0_live && blk26000063_r0_take_0));
reg [1:0] arch_wd_r4193_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000062_r0_live && (blk26000062_r0_live))): arch_wd_r4193_c0 = (arch_r4186);
        ((blk26000063_r0_live && (blk26000063_r0_take_0))): arch_wd_r4193_c0 = (2'd2);
        default: arch_wd_r4193_c0 = 'bx;
    endcase
end
wire arch_r4194_c0_we = (blk26000071_r0_live && blk26000071_commit[0]);
wire arch_r4196_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire [7:0] arch_wd_r4196_c0 = bank_37_p0_rdata;
wire arch_r4198_c0_we = (blk26000071_r0_live && blk26000071_commit[0]);
wire arch_r4199_c0_we = ((blk26000107_r0_live && blk26000107_r0_take_0) || ((blk26000115_r0_live && blk26000115_r0_take_0) || (blk26000115_r0_live && blk26000115_r0_take_1)));
reg [1:0] arch_wd_r4199_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000107_r0_live && (blk26000107_r0_take_0))): arch_wd_r4199_c0 = (2'd1);
        ((blk26000115_r0_live && (blk26000115_r0_take_0)) || (blk26000115_r0_live && (blk26000115_r0_take_1))): arch_wd_r4199_c0 = (arch_r4210);
        default: arch_wd_r4199_c0 = 'bx;
    endcase
end
wire arch_r4209_c0_we = (((((((((blk26000092_r0_live && blk26000092_r0_take_1) || (blk26000095_r0_live && blk26000095_r0_take_0)) || (blk26000096_r0_live && blk26000096_r0_take_0)) || (blk26000097_r0_live && blk26000097_r0_take_0)) || blk26000098_r0_live) || (blk26000099_r0_live && blk26000099_r0_take_0)) || (blk26000100_r0_live && blk26000100_r0_take_0)) || (blk26000101_r0_live && blk26000101_r0_take_0)) || (blk26000102_r0_live && blk26000102_r0_c1_commit));
reg [1:0] arch_wd_r4209_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000092_r0_live && (blk26000092_r0_take_1))): arch_wd_r4209_c0 = (2'd0);
        ((blk26000095_r0_live && (blk26000095_r0_take_0))): arch_wd_r4209_c0 = (2'd1);
        ((blk26000096_r0_live && (blk26000096_r0_take_0))): arch_wd_r4209_c0 = (2'd1);
        ((blk26000097_r0_live && (blk26000097_r0_take_0))): arch_wd_r4209_c0 = (2'd1);
        ((blk26000098_r0_live && (blk26000098_r0_live))): arch_wd_r4209_c0 = (2'd2);
        ((blk26000099_r0_live && (blk26000099_r0_take_0))): arch_wd_r4209_c0 = (arch_r4214);
        ((blk26000100_r0_live && (blk26000100_r0_take_0))): arch_wd_r4209_c0 = (2'd3);
        ((blk26000101_r0_live && (blk26000101_r0_take_0))): arch_wd_r4209_c0 = (2'd3);
        ((blk26000102_r0_live && (blk26000102_r0_c1_commit))): arch_wd_r4209_c0 = ({{1{1'b0}}, arch_r4682});
        default: arch_wd_r4209_c0 = 'bx;
    endcase
end
wire arch_r4210_c0_we = ((((((((blk26000104_r0_live && blk26000104_r0_take_1) || (blk26000108_r0_live && blk26000108_r0_take_0)) || (blk26000109_r0_live && blk26000109_r0_take_0)) || blk26000110_r0_live) || (blk26000111_r0_live && blk26000111_r0_take_0)) || (blk26000112_r0_live && blk26000112_r0_take_0)) || (blk26000113_r0_live && blk26000113_r0_take_0)) || (blk26000114_r0_live && blk26000114_r0_c1_commit));
reg [1:0] arch_wd_r4210_c0;
always @* begin
    (* parallel_case *) case (1'b1)
        ((blk26000104_r0_live && (blk26000104_r0_take_1))): arch_wd_r4210_c0 = (2'd0);
        ((blk26000108_r0_live && (blk26000108_r0_take_0))): arch_wd_r4210_c0 = (2'd1);
        ((blk26000109_r0_live && (blk26000109_r0_take_0))): arch_wd_r4210_c0 = (2'd1);
        ((blk26000110_r0_live && (blk26000110_r0_live))): arch_wd_r4210_c0 = (2'd2);
        ((blk26000111_r0_live && (blk26000111_r0_take_0))): arch_wd_r4210_c0 = (arch_r4233);
        ((blk26000112_r0_live && (blk26000112_r0_take_0))): arch_wd_r4210_c0 = (2'd3);
        ((blk26000113_r0_live && (blk26000113_r0_take_0))): arch_wd_r4210_c0 = (2'd3);
        ((blk26000114_r0_live && (blk26000114_r0_c1_commit))): arch_wd_r4210_c0 = ({{1{1'b0}}, arch_r4721});
        default: arch_wd_r4210_c0 = 'bx;
    endcase
end
wire arch_r4253_c0_we = (blk26000137_r0_live && blk26000137_commit[0]);
wire arch_r4254_c0_we = (blk26000137_r0_live && blk26000137_commit[0]);
wire arch_r4296_c0_we = (blk26000001_r0_live && blk26000001_commit[1]);
wire arch_r4297_c0_we = (blk26000001_r0_live && blk26000001_commit[2]);
wire arch_r4422_c0_we = (blk26000123_r0_live && blk26000123_commit[1]);
wire arch_r4423_c0_we = (blk26000123_r0_live && blk26000123_commit[2]);
wire arch_r4548_c0_we = (blk26000130_r0_live && blk26000130_commit[1]);
wire arch_r4549_c0_we = (blk26000130_r0_live && blk26000130_commit[2]);
wire arch_r4660_c0_we = (blk26000137_r0_live && blk26000137_commit[0]);
wire arch_r4682_c0_we = (blk26000102_r0_live && blk26000102_commit[0]);
wire arch_r4721_c0_we = (blk26000114_r0_live && blk26000114_commit[0]);
wire arch_r4866_c0_we = (blk26000039_r0_live && blk26000039_commit[0]);
wire arch_r4868_c0_we = (blk26000039_r0_live && blk26000039_commit[0]);
wire arch_r4869_c0_we = (blk26000039_r0_live && blk26000039_commit[0]);
wire arch_r4872_c0_we = (blk26000039_r0_live && blk26000039_commit[0]);
wire arch_r4877_c0_we = (blk26000039_r0_live && blk26000039_commit[0]);
wire arch_r4882_c0_we = (blk26000039_r0_live && blk26000039_commit[0]);
wire arch_r4892_c0_we = (blk26000040_r0_live && blk26000040_commit[0]);
wire arch_r4895_c0_we = (blk26000040_r0_live && blk26000040_commit[0]);
wire arch_r4900_c0_we = (blk26000040_r0_live && blk26000040_commit[0]);
wire arch_r4905_c0_we = (blk26000040_r0_live && blk26000040_commit[0]);
wire arch_r4947_c0_we = (blk26000056_r0_live && blk26000056_commit[0]);
wire arch_r5019_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5021_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5024_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5029_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5034_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5038_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5041_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5046_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5051_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5056_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5059_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5064_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5069_c0_we = (blk26000066_r0_live && blk26000066_commit[0]);
wire arch_r5088_c0_we = (blk26000072_r0_live && blk26000072_commit[0]);
wire arch_r5269_c0_we = (blk26000002_r0_live && blk26000002_commit[0]);

// Local completion-value write enables
wire [2:0] lreg_b26000020_c0_s21_21_wd = direct_out_b26000020_c0_s21_use_e0_exclude_c0_s21[2:0];

always @(posedge clk) begin
    if (!rst_n) begin
        arch_r4106 <= 0;
        arch_r4107 <= 0;
        arch_r4108 <= 0;
        arch_r4109 <= 0;
        arch_r4110 <= 0;
        arch_r4111 <= 0;
        arch_r4112 <= 0;
        arch_r4113 <= 0;
        arch_r4114 <= 0;
        arch_r4115 <= 0;
        arch_r4116 <= 0;
        arch_r4117 <= 0;
        arch_r4147 <= 0;
        arch_r4149 <= 0;
        arch_r4151 <= 0;
        arch_r4153 <= 0;
        arch_r4154 <= 0;
        arch_r4162 <= 0;
        arch_r4167 <= 0;
        arch_r4169 <= 0;
        arch_r4170 <= 0;
        arch_r4174 <= 0;
        arch_r4179 <= 0;
        arch_r4180 <= 0;
        arch_r4181 <= 0;
        arch_r4187 <= 0;
        arch_r4193 <= 0;
        arch_r4199 <= 0;
        arch_r4209 <= 0;
        arch_r4210 <= 0;
    end else begin
        if (blk26000000_r0_live) begin
        end
        if (blk26000001_r0_live) begin
        end
        if (blk26000002_r0_live) begin
        end
        if (blk26000003_r0_live) begin
        end
        if (blk26000004_r0_live) begin
        end
        if (blk26000005_r0_live) begin
        end
        if (blk26000006_r0_live) begin
        end
        if (blk26000007_r0_live) begin
        end
        if (blk26000008_r0_live) begin
        end
        if (blk26000010_r0_live) begin
        end
        if (blk26000012_r0_live) begin
        end
        if (blk26000014_r0_live) begin
        end
        if (blk26000015_r0_live) begin
        end
        if (blk26000017_r0_live) begin
        end
        if (blk26000020_r0_live) begin
        end
        if (blk26000021_r0_live) begin
        end
        if (blk26000023_r0_live) begin
        end
        if (blk26000024_r0_live) begin
        end
        if (blk26000025_r0_live) begin
        end
        if (blk26000026_r0_live) begin
        end
        if (blk26000028_r0_live) begin
        end
        if (blk26000029_r0_live) begin
        end
        if (blk26000030_r0_live) begin
        end
        if (blk26000033_r0_live) begin
        end
        if (blk26000034_r0_live) begin
        end
        if (blk26000035_r0_live) begin
        end
        if (blk26000038_r0_live) begin
        end
        if (blk26000039_r0_live) begin
        end
        if (blk26000040_r0_live) begin
        end
        if (blk26000042_r0_live) begin
        end
        if (blk26000043_r0_live) begin
        end
        if (blk26000045_r0_live) begin
        end
        if (blk26000046_r0_live) begin
        end
        if (blk26000047_r0_live) begin
        end
        if (blk26000048_r0_live) begin
        end
        if (blk26000049_r0_live) begin
        end
        if (blk26000050_r0_live) begin
        end
        if (blk26000051_r0_live) begin
        end
        if (blk26000052_r0_live) begin
        end
        if (blk26000053_r0_live) begin
        end
        if (blk26000054_r0_live) begin
        end
        if (blk26000055_r0_live) begin
        end
        if (blk26000056_r0_live) begin
        end
        if (blk26000057_r0_live) begin
        end
        if (blk26000060_r0_live) begin
        end
        if (blk26000062_r0_live) begin
        end
        if (blk26000063_r0_live) begin
        end
        if (blk26000064_r0_live) begin
        end
        if (blk26000065_r0_live) begin
        end
        if (blk26000066_r0_live) begin
        end
        if (blk26000068_r0_live) begin
        end
        if (blk26000069_r0_live) begin
        end
        if (blk26000070_r0_live) begin
        end
        if (blk26000071_r0_live) begin
        end
        if (blk26000072_r0_live) begin
        end
        if (blk26000076_r0_live) begin
        end
        if (blk26000078_r0_live) begin
        end
        if (blk26000079_r0_live) begin
        end
        if (blk26000080_r0_live) begin
        end
        if (blk26000081_r0_live) begin
        end
        if (blk26000082_r0_live) begin
        end
        if (blk26000083_r0_live) begin
        end
        if (blk26000084_r0_live) begin
        end
        if (blk26000085_r0_live) begin
        end
        if (blk26000086_r0_live) begin
        end
        if (blk26000087_r0_live) begin
        end
        if (blk26000088_r0_live) begin
        end
        if (blk26000089_r0_live) begin
        end
        if (blk26000090_r0_live) begin
        end
        if (blk26000091_r0_live) begin
        end
        if (blk26000092_r0_live) begin
        end
        if (blk26000094_r0_live) begin
        end
        if (blk26000095_r0_live) begin
        end
        if (blk26000096_r0_live) begin
        end
        if (blk26000097_r0_live) begin
        end
        if (blk26000098_r0_live) begin
        end
        if (blk26000099_r0_live) begin
        end
        if (blk26000100_r0_live) begin
        end
        if (blk26000101_r0_live) begin
        end
        if (blk26000102_r0_live) begin
        end
        if (blk26000103_r0_live) begin
        end
        if (blk26000104_r0_live) begin
        end
        if (blk26000106_r0_live) begin
        end
        if (blk26000107_r0_live) begin
        end
        if (blk26000108_r0_live) begin
        end
        if (blk26000109_r0_live) begin
        end
        if (blk26000110_r0_live) begin
        end
        if (blk26000111_r0_live) begin
        end
        if (blk26000112_r0_live) begin
        end
        if (blk26000113_r0_live) begin
        end
        if (blk26000114_r0_live) begin
        end
        if (blk26000115_r0_live) begin
        end
        if (blk26000117_r0_live) begin
        end
        if (blk26000119_r0_live) begin
        end
        if (blk26000120_r0_live) begin
        end
        if (blk26000122_r0_live) begin
        end
        if (blk26000123_r0_live) begin
        end
        if (blk26000124_r0_live) begin
        end
        if (blk26000125_r0_live) begin
        end
        if (blk26000127_r0_live) begin
        end
        if (blk26000128_r0_live) begin
        end
        if (blk26000129_r0_live) begin
        end
        if (blk26000130_r0_live) begin
        end
        if (blk26000131_r0_live) begin
        end
        if (blk26000132_r0_live) begin
        end
        if (blk26000134_r0_live) begin
        end
        if (blk26000135_r0_live) begin
        end
        if (blk26000136_r0_live) begin
        end
        if (blk26000137_r0_live) begin
        end
        if (arch_r4106_c0_we) arch_r4106 <= arch_wd_r4106_c0;
        if (arch_r4107_c0_we) arch_r4107 <= arch_wd_r4107_c0;
        if (arch_r4108_c0_we) arch_r4108 <= arch_wd_r4108_c0;
        if (arch_r4109_c0_we) arch_r4109 <= arch_wd_r4109_c0;
        if (arch_r4110_c0_we) arch_r4110 <= arch_wd_r4110_c0;
        if (arch_r4111_c0_we) arch_r4111 <= direct_out_b26000020_c1_s13_use_e1_exclude_c1_s13;
        if (arch_r4112_c0_we) arch_r4112 <= arch_wd_r4112_c0;
        if (arch_r4113_c0_we) arch_r4113 <= arch_wd_r4113_c0;
        if (blk26000028_r0_live) arch_r4114 <= direct_out_b26000028_c0_s7_use_e0_exclude_c0_s7;
        if (arch_r4115_c0_we) arch_r4115 <= arch_wd_r4115_c0;
        if (arch_r4116_c0_we) arch_r4116 <= arch_wd_r4116_c0;
        if (arch_r4117_c0_we) arch_r4117 <= arch_wd_r4117_c0;
        if (arch_r4147_c0_we) arch_r4147 <= arch_wd_r4147_c0;
        if (arch_r4149_c0_we) arch_r4149 <= arch_wd_r4149_c0;
        if (arch_r4151_c0_we) arch_r4151 <= arch_wd_r4151_c0;
        if (arch_r4153_c0_we) arch_r4153 <= arch_wd_r4153_c0;
        if (arch_r4154_c0_we) arch_r4154 <= arch_wd_r4154_c0;
        if (arch_r4162_c0_we) arch_r4162 <= arch_wd_r4162_c0;
        if (arch_r4167_c0_we) arch_r4167 <= arch_wd_r4167_c0;
        if (arch_r4169_c0_we) arch_r4169 <= arch_wd_r4169_c0;
        if (arch_r4170_c0_we) arch_r4170 <= arch_wd_r4170_c0;
        if (arch_r4174_c0_we) arch_r4174 <= arch_wd_r4174_c0;
        if (arch_r4179_c0_we) arch_r4179 <= arch_wd_r4179_c0;
        if (arch_r4180_c0_we) arch_r4180 <= arch_wd_r4180_c0;
        if (arch_r4181_c0_we) arch_r4181 <= arch_wd_r4181_c0;
        if (arch_r4187_c0_we) arch_r4187 <= arch_wd_r4187_c0;
        if (arch_r4193_c0_we) arch_r4193 <= arch_wd_r4193_c0;
        if (arch_r4199_c0_we) arch_r4199 <= arch_wd_r4199_c0;
        if (arch_r4209_c0_we) arch_r4209 <= arch_wd_r4209_c0;
        if (arch_r4210_c0_we) arch_r4210 <= arch_wd_r4210_c0;
        if (blk26000000_r0_live) begin
        end
        if (blk26000001_r0_take_0) begin
        end
        if (blk26000001_r0_take_1) begin
        end
        if (blk26000002_r0_take_0) begin
        end
        if (blk26000002_r0_take_1) begin
        end
        if (blk26000003_r0_take_0) begin
        end
        if (blk26000003_r0_take_1) begin
        end
        if (blk26000004_r0_take_0) begin
        end
        if (blk26000004_r0_take_1) begin
        end
        if (blk26000005_r0_take_0) begin
        end
        if (blk26000005_r0_take_1) begin
        end
        if (blk26000006_r0_take_0) begin
        end
        if (blk26000006_r0_take_1) begin
        end
        if (blk26000007_r0_take_0) begin
        end
        if (blk26000007_r0_take_1) begin
        end
        if (blk26000008_r0_take_0) begin
        end
        if (blk26000008_r0_take_1) begin
        end
        if (blk26000010_r0_take_0) begin
        end
        if (blk26000010_r0_take_1) begin
        end
        if (blk26000012_r0_take_0) begin
        end
        if (blk26000012_r0_take_1) begin
        end
        if (blk26000014_r0_c0_commit) begin
        end
        if (blk26000015_r0_take_0) begin
        end
        if (blk26000015_r0_take_1) begin
        end
        if (blk26000017_r0_take_0) begin
        end
        if (blk26000017_r0_take_1) begin
        end
        if (blk26000017_r0_take_2) begin
        end
        if (blk26000020_r0_c1_active) begin
        end
        if (blk26000021_r0_take_0) begin
        end
        if (blk26000021_r0_take_1) begin
        end
        if (blk26000021_r0_take_2) begin
        end
        if (blk26000023_r0_live) begin
        end
        if (blk26000024_r0_live) begin
        end
        if (blk26000025_r0_live) begin
        end
        if (blk26000026_r0_take_0) begin
        end
        if (blk26000026_r0_take_1) begin
        end
        if (blk26000028_r0_live) begin
        end
        if (blk26000029_r0_take_0) begin
        end
        if (blk26000029_r0_take_1) begin
        end
        if (blk26000030_r0_take_0) begin
        end
        if (blk26000030_r0_take_1) begin
        end
        if (blk26000033_r0_take_0) begin
        end
        if (blk26000033_r0_take_1) begin
        end
        if (blk26000034_r0_live) begin
        end
        if (blk26000035_r0_take_0) begin
        end
        if (blk26000035_r0_take_1) begin
        end
        if (blk26000035_r0_take_2) begin
        end
        if (blk26000038_r0_live) begin
        end
        if (blk26000039_r0_take_0) begin
        end
        if (blk26000039_r0_take_1) begin
        end
        if (blk26000040_r0_take_0) begin
        end
        if (blk26000040_r0_take_1) begin
        end
        if (blk26000040_r0_take_2) begin
        end
        if (blk26000042_r0_take_0) begin
        end
        if (blk26000042_r0_take_1) begin
        end
        if (blk26000043_r0_take_0) begin
        end
        if (blk26000043_r0_take_1) begin
        end
        if (blk26000045_r0_take_0) begin
        end
        if (blk26000045_r0_take_1) begin
        end
        if (blk26000046_r0_take_0) begin
        end
        if (blk26000046_r0_take_1) begin
        end
        if (blk26000047_r0_take_0) begin
        end
        if (blk26000047_r0_take_1) begin
        end
        if (blk26000048_r0_take_0) begin
        end
        if (blk26000048_r0_take_1) begin
        end
        if (blk26000049_r0_c0_commit) begin
        end
        if (blk26000050_r0_c0_commit) begin
        end
        if (blk26000051_r0_c0_commit) begin
        end
        if (blk26000052_r0_take_0) begin
        end
        if (blk26000052_r0_take_1) begin
        end
        if (blk26000053_r0_live) begin
        end
        if (blk26000054_r0_live) begin
        end
        if (blk26000055_r0_take_0) begin
        end
        if (blk26000055_r0_take_1) begin
        end
        if (blk26000056_r0_take_0) begin
        end
        if (blk26000056_r0_take_1) begin
        end
        if (blk26000057_r0_take_0) begin
        end
        if (blk26000057_r0_take_1) begin
        end
        if (blk26000060_r0_take_0) begin
        end
        if (blk26000060_r0_take_1) begin
        end
        if (blk26000060_r0_take_2) begin
        end
        if (blk26000062_r0_live) begin
        end
        if (blk26000063_r0_take_0) begin
        end
        if (blk26000063_r0_take_1) begin
        end
        if (blk26000064_r0_live) begin
        end
        if (blk26000065_r0_take_0) begin
        end
        if (blk26000065_r0_take_1) begin
        end
        if (blk26000066_r0_take_0) begin
        end
        if (blk26000066_r0_take_1) begin
        end
        if (blk26000066_r0_take_2) begin
        end
        if (blk26000068_r0_take_0) begin
        end
        if (blk26000068_r0_take_1) begin
        end
        if (blk26000069_r0_take_0) begin
        end
        if (blk26000069_r0_take_1) begin
        end
        if (blk26000070_r0_take_0) begin
        end
        if (blk26000070_r0_take_1) begin
        end
        if (blk26000071_r0_take_0) begin
        end
        if (blk26000071_r0_take_1) begin
        end
        if (blk26000072_r0_take_0) begin
        end
        if (blk26000072_r0_take_1) begin
        end
        if (blk26000072_r0_take_2) begin
        end
        if (blk26000072_r0_take_3) begin
        end
        if (blk26000072_r0_take_4) begin
        end
        if (blk26000076_r0_take_0) begin
        end
        if (blk26000076_r0_take_1) begin
        end
        if (blk26000076_r0_take_2) begin
        end
        if (blk26000078_r0_take_0) begin
        end
        if (blk26000078_r0_take_1) begin
        end
        if (blk26000079_r0_take_0) begin
        end
        if (blk26000079_r0_take_1) begin
        end
        if (blk26000080_r0_live) begin
        end
        if (blk26000081_r0_take_0) begin
        end
        if (blk26000081_r0_take_1) begin
        end
        if (blk26000082_r0_take_0) begin
        end
        if (blk26000082_r0_take_1) begin
        end
        if (blk26000083_r0_take_0) begin
        end
        if (blk26000083_r0_take_1) begin
        end
        if (blk26000084_r0_take_0) begin
        end
        if (blk26000084_r0_take_1) begin
        end
        if (blk26000085_r0_c0_commit) begin
        end
        if (blk26000086_r0_c0_commit) begin
        end
        if (blk26000087_r0_c0_commit) begin
        end
        if (blk26000088_r0_c0_commit) begin
        end
        if (blk26000089_r0_c0_commit) begin
        end
        if (blk26000090_r0_c0_commit) begin
        end
        if (blk26000091_r0_c0_commit) begin
        end
        if (blk26000092_r0_take_0) begin
        end
        if (blk26000092_r0_take_1) begin
        end
        if (blk26000094_r0_take_0) begin
        end
        if (blk26000094_r0_take_1) begin
        end
        if (blk26000095_r0_take_0) begin
        end
        if (blk26000095_r0_take_1) begin
        end
        if (blk26000096_r0_take_0) begin
        end
        if (blk26000096_r0_take_1) begin
        end
        if (blk26000097_r0_take_0) begin
        end
        if (blk26000097_r0_take_1) begin
        end
        if (blk26000098_r0_live) begin
        end
        if (blk26000099_r0_take_0) begin
        end
        if (blk26000099_r0_take_1) begin
        end
        if (blk26000100_r0_take_0) begin
        end
        if (blk26000100_r0_take_1) begin
        end
        if (blk26000101_r0_take_0) begin
        end
        if (blk26000101_r0_take_1) begin
        end
        if (blk26000102_r0_c1_commit) begin
        end
        if (blk26000103_r0_take_0) begin
        end
        if (blk26000103_r0_take_1) begin
        end
        if (blk26000104_r0_take_0) begin
        end
        if (blk26000104_r0_take_1) begin
        end
        if (blk26000106_r0_take_0) begin
        end
        if (blk26000106_r0_take_1) begin
        end
        if (blk26000107_r0_take_0) begin
        end
        if (blk26000107_r0_take_1) begin
        end
        if (blk26000108_r0_take_0) begin
        end
        if (blk26000108_r0_take_1) begin
        end
        if (blk26000109_r0_take_0) begin
        end
        if (blk26000109_r0_take_1) begin
        end
        if (blk26000110_r0_live) begin
        end
        if (blk26000111_r0_take_0) begin
        end
        if (blk26000111_r0_take_1) begin
        end
        if (blk26000112_r0_take_0) begin
        end
        if (blk26000112_r0_take_1) begin
        end
        if (blk26000113_r0_take_0) begin
        end
        if (blk26000113_r0_take_1) begin
        end
        if (blk26000114_r0_c1_commit) begin
        end
        if (blk26000115_r0_take_0) begin
        end
        if (blk26000115_r0_take_1) begin
        end
        if (blk26000117_r0_take_0) begin
        end
        if (blk26000117_r0_take_1) begin
        end
        if (blk26000117_r0_take_2) begin
        end
        if (blk26000119_r0_take_0) begin
        end
        if (blk26000119_r0_take_1) begin
        end
        if (blk26000120_r0_live) begin
        end
        if (blk26000122_r0_live) begin
        end
        if (blk26000123_r0_take_0) begin
        end
        if (blk26000123_r0_take_1) begin
        end
        if (blk26000124_r0_take_0) begin
        end
        if (blk26000124_r0_take_1) begin
        end
        if (blk26000125_r0_take_0) begin
        end
        if (blk26000125_r0_take_1) begin
        end
        if (blk26000127_r0_live) begin
        end
        if (blk26000128_r0_take_0) begin
        end
        if (blk26000128_r0_take_1) begin
        end
        if (blk26000129_r0_live) begin
        end
        if (blk26000130_r0_take_0) begin
        end
        if (blk26000130_r0_take_1) begin
        end
        if (blk26000131_r0_take_0) begin
        end
        if (blk26000131_r0_take_1) begin
        end
        if (blk26000132_r0_take_0) begin
        end
        if (blk26000132_r0_take_1) begin
        end
        if (blk26000134_r0_live) begin
        end
        if (blk26000135_r0_take_0) begin
        end
        if (blk26000135_r0_take_1) begin
        end
        if (blk26000136_r0_live) begin
        end
        if (blk26000137_r0_take_0) begin
        end
        if (blk26000137_r0_take_1) begin
        end
    end
    if (arch_r4096_c0_we) arch_r4096 <= 1'd1;
    if (arch_r4097_c0_we) arch_r4097 <= 1'd1;
    if (arch_r4098_c0_we) arch_r4098 <= 1'd1;
    if (arch_r4099_c0_we) arch_r4099 <= 8'd144;
    if (arch_r4100_c0_we) arch_r4100 <= 1'd1;
    if (arch_r4101_c0_we) arch_r4101 <= 1'd1;
    if (arch_r4102_c0_we) arch_r4102 <= 1'd1;
    if (arch_r4103_c0_we) arch_r4103 <= 1'd1;
    if (arch_r4104_c0_we) arch_r4104 <= 1'd1;
    if (arch_r4105_c0_we) arch_r4105 <= 1'd1;
    if (stream_capture_b1_c1_p0_write) arch_r4118 <= blk26000001_write_1_1_4118_data;
    if (arch_r4176_c0_we) arch_r4176 <= direct_out_b26000040_c0_s1_use_e0_exclude_c0_s1;
    if (arch_r4177_c0_we) arch_r4177 <= in_param_0;
    if (arch_r4178_c0_we) arch_r4178 <= arch_wd_r4178_c0;
    if (arch_r4182_c0_we) arch_r4182 <= 1'd1;
    if (arch_r4183_c0_we) arch_r4183 <= 1'd1;
    if (arch_r4184_c0_we) arch_r4184 <= direct_out_b26000056_c0_s7_use_e0_exclude_c0_s7;
    if (arch_r4194_c0_we) arch_r4194 <= direct_out_b26000071_c0_s9_use_e0_exclude_c0_s9;
    if (arch_r4196_c0_we) arch_r4196 <= arch_wd_r4196_c0;
    if (arch_r4198_c0_we) arch_r4198 <= direct_out_b26000071_c0_s21_use_e0_exclude_c0_s21;
    if (stream_capture_b123_c1_p1_write) arch_r4215 <= blk26000123_write_1_1_4215_data;
    if (stream_capture_b130_c1_p2_write) arch_r4234 <= blk26000130_write_1_1_4234_data;
    if (arch_r4253_c0_we) arch_r4253 <= direct_out_b26000137_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4254_c0_we) arch_r4254 <= direct_out_b26000137_c0_s3_use_e0_exclude_c0_s3;
    if (stream_capture_b1_c1_p0_write) arch_r4282 <= blk26000001_write_1_1_4282_data;
    if (stream_capture_b1_c1_p0_write) arch_r4283 <= blk26000001_write_1_1_4283_data;
    if (stream_capture_b1_c1_p0_write) arch_r4284 <= blk26000001_write_1_1_4284_data;
    if (stream_capture_b1_c1_p0_write) arch_r4285 <= blk26000001_write_1_1_4285_data;
    if (stream_capture_b1_c1_p0_write) arch_r4286 <= blk26000001_write_1_1_4286_data;
    if (stream_capture_b1_c1_p0_write) arch_r4287 <= blk26000001_write_1_1_4287_data;
    if (stream_capture_b1_c1_p0_write) arch_r4288 <= blk26000001_write_1_1_4288_data;
    if (stream_capture_b1_c1_p0_write) arch_r4289 <= blk26000001_write_1_1_4289_data;
    if (stream_capture_b1_c1_p0_write) arch_r4290 <= blk26000001_write_1_1_4290_data;
    if (stream_capture_b1_c1_p0_write) arch_r4291 <= blk26000001_write_1_1_4291_data;
    if (stream_capture_b1_c1_p0_write) arch_r4292 <= blk26000001_write_1_1_4292_data;
    if (stream_capture_b1_c1_p0_write) arch_r4293 <= blk26000001_write_1_1_4293_data;
    if (stream_capture_b1_c1_p0_write) arch_r4294 <= blk26000001_write_1_1_4294_data;
    if (stream_capture_b1_c1_p0_write) arch_r4295 <= blk26000001_write_1_1_4295_data;
    if (arch_r4296_c0_we) arch_r4296 <= stream_capture_b1_c1_p0_present;
    if (arch_r4297_c0_we) arch_r4297 <= direct_out_b26000001_c2_s0_use_e2_exclude_c2_s0;
    if (stream_capture_b123_c1_p1_write) arch_r4408 <= blk26000123_write_1_1_4408_data;
    if (stream_capture_b123_c1_p1_write) arch_r4409 <= blk26000123_write_1_1_4409_data;
    if (stream_capture_b123_c1_p1_write) arch_r4410 <= blk26000123_write_1_1_4410_data;
    if (stream_capture_b123_c1_p1_write) arch_r4411 <= blk26000123_write_1_1_4411_data;
    if (stream_capture_b123_c1_p1_write) arch_r4412 <= blk26000123_write_1_1_4412_data;
    if (stream_capture_b123_c1_p1_write) arch_r4413 <= blk26000123_write_1_1_4413_data;
    if (stream_capture_b123_c1_p1_write) arch_r4414 <= blk26000123_write_1_1_4414_data;
    if (stream_capture_b123_c1_p1_write) arch_r4415 <= blk26000123_write_1_1_4415_data;
    if (stream_capture_b123_c1_p1_write) arch_r4416 <= blk26000123_write_1_1_4416_data;
    if (stream_capture_b123_c1_p1_write) arch_r4417 <= blk26000123_write_1_1_4417_data;
    if (stream_capture_b123_c1_p1_write) arch_r4418 <= blk26000123_write_1_1_4418_data;
    if (stream_capture_b123_c1_p1_write) arch_r4419 <= blk26000123_write_1_1_4419_data;
    if (stream_capture_b123_c1_p1_write) arch_r4420 <= blk26000123_write_1_1_4420_data;
    if (stream_capture_b123_c1_p1_write) arch_r4421 <= blk26000123_write_1_1_4421_data;
    if (arch_r4422_c0_we) arch_r4422 <= stream_capture_b123_c1_p1_present;
    if (arch_r4423_c0_we) arch_r4423 <= direct_out_b26000123_c2_s0_use_e2_exclude_c2_s0;
    if (stream_capture_b130_c1_p2_write) arch_r4534 <= blk26000130_write_1_1_4534_data;
    if (stream_capture_b130_c1_p2_write) arch_r4535 <= blk26000130_write_1_1_4535_data;
    if (stream_capture_b130_c1_p2_write) arch_r4536 <= blk26000130_write_1_1_4536_data;
    if (stream_capture_b130_c1_p2_write) arch_r4537 <= blk26000130_write_1_1_4537_data;
    if (stream_capture_b130_c1_p2_write) arch_r4538 <= blk26000130_write_1_1_4538_data;
    if (stream_capture_b130_c1_p2_write) arch_r4539 <= blk26000130_write_1_1_4539_data;
    if (stream_capture_b130_c1_p2_write) arch_r4540 <= blk26000130_write_1_1_4540_data;
    if (stream_capture_b130_c1_p2_write) arch_r4541 <= blk26000130_write_1_1_4541_data;
    if (stream_capture_b130_c1_p2_write) arch_r4542 <= blk26000130_write_1_1_4542_data;
    if (stream_capture_b130_c1_p2_write) arch_r4543 <= blk26000130_write_1_1_4543_data;
    if (stream_capture_b130_c1_p2_write) arch_r4544 <= blk26000130_write_1_1_4544_data;
    if (stream_capture_b130_c1_p2_write) arch_r4545 <= blk26000130_write_1_1_4545_data;
    if (stream_capture_b130_c1_p2_write) arch_r4546 <= blk26000130_write_1_1_4546_data;
    if (stream_capture_b130_c1_p2_write) arch_r4547 <= blk26000130_write_1_1_4547_data;
    if (arch_r4548_c0_we) arch_r4548 <= stream_capture_b130_c1_p2_present;
    if (arch_r4549_c0_we) arch_r4549 <= direct_out_b26000130_c2_s0_use_e2_exclude_c2_s0;
    if (arch_r4660_c0_we) arch_r4660 <= direct_out_b26000137_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4682_c0_we) arch_r4682 <= 1'd0;
    if (arch_r4721_c0_we) arch_r4721 <= 1'd0;
    if (arch_r4866_c0_we) arch_r4866 <= direct_out_b26000039_c0_s0_use_e0_exclude_c0_s0;
    if (arch_r4868_c0_we) arch_r4868 <= direct_out_b26000039_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r4869_c0_we) arch_r4869 <= direct_out_b26000039_c0_s3_use_e0_exclude_c0_s3;
    if (arch_r4872_c0_we) arch_r4872 <= direct_out_b26000039_c0_s5_use_e0_exclude_c0_s5;
    if (arch_r4877_c0_we) arch_r4877 <= direct_out_b26000039_c0_s8_use_e0_exclude_c0_s8;
    if (arch_r4882_c0_we) arch_r4882 <= direct_out_b26000039_c0_s11_use_e0_exclude_c0_s11;
    if (arch_r4892_c0_we) arch_r4892 <= mem_ld_k41_p0_w8u;
    if (arch_r4895_c0_we) arch_r4895 <= mem_ld_k42_p0_w8u;
    if (arch_r4900_c0_we) arch_r4900 <= mem_ld_k43_p0_w8u;
    if (arch_r4905_c0_we) arch_r4905 <= mem_ld_k44_p0_w8u;
    if (arch_r4947_c0_we) arch_r4947 <= direct_out_b26000056_c0_s2_use_e0_exclude_c0_s2;
    if (arch_r5019_c0_we) arch_r5019 <= direct_out_b26000066_c0_s8_use_e0_exclude_c0_s8;
    if (arch_r5021_c0_we) arch_r5021 <= mem_ld_k41_p2_w8u;
    if (arch_r5024_c0_we) arch_r5024 <= mem_ld_k42_p2_w8u;
    if (arch_r5029_c0_we) arch_r5029 <= mem_ld_k43_p2_w8u;
    if (arch_r5034_c0_we) arch_r5034 <= mem_ld_k44_p2_w8u;
    if (arch_r5038_c0_we) arch_r5038 <= mem_ld_k41_p3_w8u;
    if (arch_r5041_c0_we) arch_r5041 <= mem_ld_k42_p3_w8u;
    if (arch_r5046_c0_we) arch_r5046 <= mem_ld_k43_p3_w8u;
    if (arch_r5051_c0_we) arch_r5051 <= mem_ld_k44_p3_w8u;
    if (arch_r5056_c0_we) arch_r5056 <= mem_ld_k37_p1_w8u;
    if (arch_r5059_c0_we) arch_r5059 <= mem_ld_k38_p7_w8u;
    if (arch_r5064_c0_we) arch_r5064 <= mem_ld_k39_p7_w8u;
    if (arch_r5069_c0_we) arch_r5069 <= mem_ld_k40_p7_w8u;
    if (arch_r5088_c0_we) arch_r5088 <= direct_out_b26000072_c0_s9_use_e0_exclude_c0_s9;
    if (arch_r5269_c0_we) arch_r5269 <= direct_out_b26000002_c0_s5_use_e0_exclude_c0_s5;
end

always @(posedge clk) begin
    if (capture_b20_c0_s21_enable_source_issue) lreg_b26000020_c0_s21_21 <= lreg_b26000020_c0_s21_21_wd;
    if (capture_b20_c0_s22_enable_source_issue) lreg_b26000020_c0_s22_22 <= direct_out_b26000020_c0_s22_use_e0_exclude_c0_s22;
end

endmodule
