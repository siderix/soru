// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Operator 1 owned by source function `tx_packet_slot`; selected variant 0 has a static 1441-clock-cycle boundary.
// Selected structure: 1 output lanes; 0 dataflow nodes; 0 memory streams.
// Memory `packet.i` (object 0): 11520 elements, 1 bytes each; physical banks 1-8.
module siderix_kernel__tx_packet_slot_f46_region_1_op1 (
    input clk,
    input rst_n,
    input start,
    output done,
    output ret,
    output bank_1_p0_en,
    output bank_1_p0_we,
    output bank_1_p0_be,
    output [10:0] bank_1_p0_addr,
    output [7:0] bank_1_p0_wdata,
    input [7:0] bank_1_p0_rdata,
    output bank_2_p0_en,
    output bank_2_p0_we,
    output bank_2_p0_be,
    output [10:0] bank_2_p0_addr,
    output [7:0] bank_2_p0_wdata,
    input [7:0] bank_2_p0_rdata,
    output bank_3_p0_en,
    output bank_3_p0_we,
    output bank_3_p0_be,
    output [10:0] bank_3_p0_addr,
    output [7:0] bank_3_p0_wdata,
    input [7:0] bank_3_p0_rdata,
    output bank_4_p0_en,
    output bank_4_p0_we,
    output bank_4_p0_be,
    output [10:0] bank_4_p0_addr,
    output [7:0] bank_4_p0_wdata,
    input [7:0] bank_4_p0_rdata,
    output bank_5_p0_en,
    output bank_5_p0_we,
    output bank_5_p0_be,
    output [10:0] bank_5_p0_addr,
    output [7:0] bank_5_p0_wdata,
    input [7:0] bank_5_p0_rdata,
    output bank_6_p0_en,
    output bank_6_p0_we,
    output bank_6_p0_be,
    output [10:0] bank_6_p0_addr,
    output [7:0] bank_6_p0_wdata,
    input [7:0] bank_6_p0_rdata,
    output bank_7_p0_en,
    output bank_7_p0_we,
    output bank_7_p0_be,
    output [10:0] bank_7_p0_addr,
    output [7:0] bank_7_p0_wdata,
    input [7:0] bank_7_p0_rdata,
    output bank_8_p0_en,
    output bank_8_p0_we,
    output bank_8_p0_be,
    output [10:0] bank_8_p0_addr,
    output [7:0] bank_8_p0_wdata,
    input [7:0] bank_8_p0_rdata,
    output event_memory_0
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
    wire [0:0] mem_p0_event;
    wire [0:0] mem_p0_l0_valid;
    wire [13:0] mem_p0_l0_addr;
    wire [7:0] mem_p0_l0_wdata;
    wire [0:0] mem_p0_l1_valid;
    wire [13:0] mem_p0_l1_addr;
    wire [7:0] mem_p0_l1_wdata;
    wire [0:0] mem_p0_l2_valid;
    wire [13:0] mem_p0_l2_addr;
    wire [7:0] mem_p0_l2_wdata;
    wire [0:0] mem_p0_l3_valid;
    wire [13:0] mem_p0_l3_addr;
    wire [7:0] mem_p0_l3_wdata;
    wire [0:0] mem_p0_l4_valid;
    wire [13:0] mem_p0_l4_addr;
    wire [7:0] mem_p0_l4_wdata;
    wire [0:0] mem_p0_l5_valid;
    wire [13:0] mem_p0_l5_addr;
    wire [7:0] mem_p0_l5_wdata;
    wire [0:0] mem_p0_l6_valid;
    wire [13:0] mem_p0_l6_addr;
    wire [7:0] mem_p0_l6_wdata;
    wire [0:0] mem_p0_l7_valid;
    wire [13:0] mem_p0_l7_addr;
    wire [7:0] mem_p0_l7_wdata;
    `ifdef SIDERIX_OBSERVE
    assign shape_ctx_0_0.siderix_observe = siderix_observe;
    assign shape_ctx_0_0.siderix_clock = siderix_clock;
    assign shape_ctx_0_0.siderix_transcript = siderix_transcript;
    always_comb shape_ctx_0_0.siderix_process = siderix_process;
    `endif
    reg shape_wrapper_0_iv_c0_slot;
    reg shape_wrapper_0_iv_c0_s0_active;
    reg [10:0] shape_wrapper_0_iv_c0_s0_age;
    reg shape_wrapper_0_iv_c0_s1_active;
    reg [10:0] shape_wrapper_0_iv_c0_s1_age;
    reg [2:0] shape_wrapper_0_iv_c0_calendar_t0_phase0;
    reg [2:0] shape_wrapper_0_iv_c0_calendar_t1_phase0;
    reg shape_wrapper_0_iv_c0_calendar_0_q;
    reg shape_wrapper_0_iv_done;
    wire shape_wrapper_0_iv_c0_s0_launch = (start & (!shape_wrapper_0_iv_c0_slot));
    wire shape_wrapper_0_iv_c0_s1_launch = (start & ($unsigned(shape_wrapper_0_iv_c0_slot) == $unsigned(1'd1)));
    wire [11:0] shape_wrapper_0_iv_c0_calendar_v0 = ({{1{1'b0}}, shape_wrapper_0_iv_c0_s0_age} + 1'd1);
    wire [2:0] shape_wrapper_0_iv_c0_calendar_v1 = (($unsigned(shape_wrapper_0_iv_c0_calendar_t0_phase0) == $unsigned(3'd4)) ? 3'd0 : (shape_wrapper_0_iv_c0_calendar_t0_phase0 + 3'd1));
    wire shape_wrapper_0_iv_c0_calendar_v2 = (($unsigned(shape_wrapper_0_iv_c0_calendar_v0) < $unsigned(12'd1440)) & (!(|shape_wrapper_0_iv_c0_calendar_v1)));
    wire [11:0] shape_wrapper_0_iv_c0_calendar_v3 = ({{1{1'b0}}, shape_wrapper_0_iv_c0_s1_age} + 1'd1);
    wire [2:0] shape_wrapper_0_iv_c0_calendar_v4 = (($unsigned(shape_wrapper_0_iv_c0_calendar_t1_phase0) == $unsigned(3'd4)) ? 3'd0 : (shape_wrapper_0_iv_c0_calendar_t1_phase0 + 3'd1));
    wire shape_wrapper_0_iv_c0_calendar_v5 = (($unsigned(shape_wrapper_0_iv_c0_calendar_v3) < $unsigned(12'd1440)) & (!(|shape_wrapper_0_iv_c0_calendar_v4)));
    wire shape_wrapper_0_iv_c0_calendar_v7 = ((shape_wrapper_0_iv_c0_s0_active & shape_wrapper_0_iv_c0_calendar_v2) | (shape_wrapper_0_iv_c0_s1_active & shape_wrapper_0_iv_c0_calendar_v5));
    wire shape_wrapper_0_iv_c0_calendar_0 = (start | shape_wrapper_0_iv_c0_calendar_0_q);
    if (1) begin : shape_ctx_0_0
        wire issue;
        assign issue = start;
        wire [0:0] mem_p0_event;
        wire [0:0] mem_p0_l0_valid;
        wire [13:0] mem_p0_l0_addr;
        wire [7:0] mem_p0_l0_wdata;
        wire [0:0] mem_p0_l1_valid;
        wire [13:0] mem_p0_l1_addr;
        wire [7:0] mem_p0_l1_wdata;
        wire [0:0] mem_p0_l2_valid;
        wire [13:0] mem_p0_l2_addr;
        wire [7:0] mem_p0_l2_wdata;
        wire [0:0] mem_p0_l3_valid;
        wire [13:0] mem_p0_l3_addr;
        wire [7:0] mem_p0_l3_wdata;
        wire [0:0] mem_p0_l4_valid;
        wire [13:0] mem_p0_l4_addr;
        wire [7:0] mem_p0_l4_wdata;
        wire [0:0] mem_p0_l5_valid;
        wire [13:0] mem_p0_l5_addr;
        wire [7:0] mem_p0_l5_wdata;
        wire [0:0] mem_p0_l6_valid;
        wire [13:0] mem_p0_l6_addr;
        wire [7:0] mem_p0_l6_wdata;
        wire [0:0] mem_p0_l7_valid;
        wire [13:0] mem_p0_l7_addr;
        wire [7:0] mem_p0_l7_wdata;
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
        reg [8:0] rr_comp0_m0_ordinal;
        reg [8:0] rr_comp0_m0_coord0;
        wire signed [9:0] rr_comp0_m0_axis0_trip;
        wire [17:0] rr_comp0_m0_tag_live;
        wire [13:0] rr_comp0_m0_in0_live;
        wire rr_comp0_m0_issue;
        `ifdef SIDERIX_OBSERVE
        assign rr_comp0_member_0.siderix_observe = siderix_observe;
        assign rr_comp0_member_0.siderix_clock = siderix_clock;
        assign rr_comp0_member_0.siderix_transcript = siderix_transcript;
        always_comb rr_comp0_member_0.siderix_process = siderix_process;
        always_comb rr_comp0_member_0.siderix_input_0 = "";
        `endif
        wire [17:0] rr_comp0_m0_sample_tag0;
        wire [14:0] rr_comp0_member0_input0_affine_source;
        wire rr_comp0_m0_start;
        if (1) begin : rr_comp0_member_0
            wire issue;
            assign issue = rr_comp0_m0_issue;
            wire [13:0] in_param_0;
            assign in_param_0 = rr_comp0_m0_in0_live;
            wire [0:0] mem_p0_event;
            wire [0:0] mem_p0_l0_valid;
            wire [13:0] mem_p0_l0_addr;
            wire [7:0] mem_p0_l0_wdata;
            wire [0:0] mem_p0_l1_valid;
            wire [13:0] mem_p0_l1_addr;
            wire [7:0] mem_p0_l1_wdata;
            wire [0:0] mem_p0_l2_valid;
            wire [13:0] mem_p0_l2_addr;
            wire [7:0] mem_p0_l2_wdata;
            wire [0:0] mem_p0_l3_valid;
            wire [13:0] mem_p0_l3_addr;
            wire [7:0] mem_p0_l3_wdata;
            wire [0:0] mem_p0_l4_valid;
            wire [13:0] mem_p0_l4_addr;
            wire [7:0] mem_p0_l4_wdata;
            wire [0:0] mem_p0_l5_valid;
            wire [13:0] mem_p0_l5_addr;
            wire [7:0] mem_p0_l5_wdata;
            wire [0:0] mem_p0_l6_valid;
            wire [13:0] mem_p0_l6_addr;
            wire [7:0] mem_p0_l6_wdata;
            wire [0:0] mem_p0_l7_valid;
            wire [13:0] mem_p0_l7_addr;
            wire [7:0] mem_p0_l7_wdata;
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
            wire [13:0] shape_wrapper_1_input_0;
            `ifdef SIDERIX_OBSERVE
            assign shape_ctx_1_0.siderix_observe = siderix_observe;
            assign shape_ctx_1_0.siderix_clock = siderix_clock;
            assign shape_ctx_1_0.siderix_transcript = siderix_transcript;
            always_comb shape_ctx_1_0.siderix_process = siderix_process;
            always_comb shape_ctx_1_0.siderix_input_0 = siderix_input_0;
            `endif
            reg shape_wrapper_1_iv_c0_slot;
            reg shape_wrapper_1_iv_c0_s0_active;
            reg [2:0] shape_wrapper_1_iv_c0_s0_age;
            reg shape_wrapper_1_iv_c0_s1_active;
            reg [2:0] shape_wrapper_1_iv_c0_s1_age;
            reg shape_wrapper_1_iv_done;
            wire [63:0] shape_wrapper_1_iv_end;
            wire shape_wrapper_1_iv_c0_issue;
            wire shape_wrapper_1_iv_c0_s0_launch;
            wire shape_wrapper_1_iv_c0_s1_launch;
            reg [17:0] shape_wrapper_1_tag_c0_s0;
            reg [17:0] shape_wrapper_1_tag_c0_s1;
            reg [17:0] shape_wrapper_1_tag_sample_0_q;
            reg shape_wrapper_1_tag_sample_0_valid_q;
            wire shape_wrapper_1_tag_sample_0_c0_s0;
            wire shape_wrapper_1_tag_sample_0_c0_s1;
            wire [17:0] shape_wrapper_1_tag_sample_0;
            wire shape_wrapper_1_tag_event_0;
            wire shape_wrapper_1_tag_event_1;
            if (1) begin : shape_ctx_1_0
                wire issue;
                assign issue = shape_wrapper_1_iv_c0_issue;
                wire [13:0] in_param_0;
                assign in_param_0 = shape_wrapper_1_input_0;
                wire [0:0] mem_p0_event;
                wire [0:0] mem_p0_l0_valid;
                wire [13:0] mem_p0_l0_addr;
                wire [7:0] mem_p0_l0_wdata;
                wire [0:0] mem_p0_l1_valid;
                wire [13:0] mem_p0_l1_addr;
                wire [7:0] mem_p0_l1_wdata;
                wire [0:0] mem_p0_l2_valid;
                wire [13:0] mem_p0_l2_addr;
                wire [7:0] mem_p0_l2_wdata;
                wire [0:0] mem_p0_l3_valid;
                wire [13:0] mem_p0_l3_addr;
                wire [7:0] mem_p0_l3_wdata;
                wire [0:0] mem_p0_l4_valid;
                wire [13:0] mem_p0_l4_addr;
                wire [7:0] mem_p0_l4_wdata;
                wire [0:0] mem_p0_l5_valid;
                wire [13:0] mem_p0_l5_addr;
                wire [7:0] mem_p0_l5_wdata;
                wire [0:0] mem_p0_l6_valid;
                wire [13:0] mem_p0_l6_addr;
                wire [7:0] mem_p0_l6_wdata;
                wire [0:0] mem_p0_l7_valid;
                wire [13:0] mem_p0_l7_addr;
                wire [7:0] mem_p0_l7_wdata;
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
                wire [0:0] rr_trace_start;
                wire [13:0] rr_node_0_in0;
                wire [5:0] rr_node_0_in1;
                wire [119:0] rr_stream_0_in0;
                wire [7:0] rr_stream_0_in1;
                localparam integer RR_TRIP_RR_COUNTER_0 = 37;
                wire [2:0] sched_cycle_now;
                wire shape_invocation_running;
                wire shape_invocation_active;
                wire [2:0] shape_invocation_cycle;
                reg [2:0]sched_cycle;
                reg [2:0]rr_control_g0_d0;
                reg [0:0]rr_control_g0_d1;
                reg [0:0]rr_control_g1_d0;
                reg [0:0]sched_running;
                wire [0:0]rr_control_w3;
                wire [0:0]rr_control_w4;
                wire [0:0]rr_control_w8;
                wire [0:0]rr_control_w10;
                wire [31:0]rr_control_w14;
                wire [0:0]rr_control_w16;
                wire [0:0]rr_control_w17;
                wire [2:0]rr_control_now;
                wire [0:0]sched_active;
                wire [0:0]sched_last_cycle;
                wire [0:0]rr_trace_step;
                wire [0:0]rr_trace_clear;
                wire [2:0]rr_control_clock_next;
                wire [2:0]rr_control_g0_d0_next;
                wire [0:0]rr_control_g0_d1_next;
                wire [0:0]rr_control_g1_d0_next;
                wire [0:0]rr_phase_request_p0;
                wire [0:0]rr_phase_fire_p0;
                wire [0:0]rr_phase_request_p1;
                wire [0:0]rr_phase_fire_p1;
                wire [0:0]rr_phase_request_p2;
                wire [0:0]rr_phase_fire_p2;
                wire [0:0]rr_phase_request_p3;
                wire [0:0]rr_phase_fire_p3;
                wire [5:0] rr_counter_0;

                wire [14:0] rr_stream_0_word_lane [0:7];
                wire rr_stream_0_fire;
                wire [7:0] rr_stream_0_wdata_lane [0:7];
                wire [7:0] rr_stream_0_active_lane;

                wire [119:0] rr_node_0_y;
                wire rr_node_0_en;
                wire rr_node_0_rst;

                assign rr_stream_0_word_lane[0] = rr_stream_0_in0[0 +: 15];
                assign rr_stream_0_word_lane[1] = rr_stream_0_in0[15 +: 15];
                assign rr_stream_0_word_lane[2] = rr_stream_0_in0[30 +: 15];
                assign rr_stream_0_word_lane[3] = rr_stream_0_in0[45 +: 15];
                assign rr_stream_0_word_lane[4] = rr_stream_0_in0[60 +: 15];
                assign rr_stream_0_word_lane[5] = rr_stream_0_in0[75 +: 15];
                assign rr_stream_0_word_lane[6] = rr_stream_0_in0[90 +: 15];
                assign rr_stream_0_word_lane[7] = rr_stream_0_in0[105 +: 15];
                assign rr_stream_0_active_lane[0] = ((rr_counter_0 + 0) < 37);
                assign rr_stream_0_active_lane[1] = ((rr_counter_0 + 1) < 37);
                assign rr_stream_0_active_lane[2] = ((rr_counter_0 + 2) < 37);
                assign rr_stream_0_active_lane[3] = ((rr_counter_0 + 3) < 37);
                assign rr_stream_0_active_lane[4] = ((rr_counter_0 + 4) < 37);
                assign rr_stream_0_active_lane[5] = ((rr_counter_0 + 5) < 37);
                assign rr_stream_0_active_lane[6] = ((rr_counter_0 + 6) < 37);
                assign rr_stream_0_active_lane[7] = ((rr_counter_0 + 7) < 37);

                assign rr_node_0_y[0 +: 15] = ($signed({1'b0, rr_node_0_in0}) + $signed({1'b0, rr_node_0_in1}));
                assign rr_node_0_y[15 +: 15] = ((1 + $signed({1'b0, rr_node_0_in0})) + $signed({1'b0, rr_node_0_in1}));
                assign rr_node_0_y[30 +: 15] = ((2 + $signed({1'b0, rr_node_0_in0})) + $signed({1'b0, rr_node_0_in1}));
                assign rr_node_0_y[45 +: 15] = ((3 + $signed({1'b0, rr_node_0_in0})) + $signed({1'b0, rr_node_0_in1}));
                assign rr_node_0_y[60 +: 15] = ((4 + $signed({1'b0, rr_node_0_in0})) + $signed({1'b0, rr_node_0_in1}));
                assign rr_node_0_y[75 +: 15] = ((5 + $signed({1'b0, rr_node_0_in0})) + $signed({1'b0, rr_node_0_in1}));
                assign rr_node_0_y[90 +: 15] = ((6 + $signed({1'b0, rr_node_0_in0})) + $signed({1'b0, rr_node_0_in1}));
                assign rr_node_0_y[105 +: 15] = ((7 + $signed({1'b0, rr_node_0_in0})) + $signed({1'b0, rr_node_0_in1}));
                assign rr_node_0_in0 = in_param_0;
                assign rr_node_0_in1 = rr_counter_0;
                assign rr_stream_0_in0 = rr_node_0_y;
                assign rr_stream_0_in1 = 8'h00;
                assign rr_trace_start = issue;
                assign sched_cycle_now = rr_control_now;
                assign shape_invocation_running = sched_running;
                assign shape_invocation_active = sched_active;
                assign shape_invocation_cycle = sched_cycle_now;
                assign rr_control_w3 = (($unsigned(rr_control_g0_d0) < $unsigned(3'd5)) & ($unsigned({{31{1'b0}}, rr_control_g0_d1}) < $unsigned(32'd1)));
                assign rr_control_w4 = ((!($unsigned(sched_cycle) < $unsigned(3'd5))) & ($unsigned({{31{1'b0}}, rr_control_g1_d0}) < $unsigned(32'd1)));
                assign rr_control_w8 = (!rr_control_g0_d1);
                assign rr_control_w10 = (!($unsigned(sched_cycle) < $unsigned(3'd5)));
                assign rr_control_w14 = (rr_trace_start ? 32'd0 : (rr_control_w4 ? 32'd0 : (rr_control_w3 ? ({{29{1'b0}}, rr_control_g0_d0} << 3) : 32'd0)));
                assign rr_control_w16 = (rr_trace_start ? 1'd1 : (rr_control_w3 & (!rr_control_g0_d1)));
                assign rr_control_w17 = (rr_trace_start ? 1'd0 : (rr_control_w4 & (!rr_control_g1_d0)));
                assign rr_control_now = (rr_trace_start ? 3'd0 : sched_cycle);
                assign sched_active = (rr_trace_start | sched_running);
                assign sched_last_cycle = (sched_active & ($unsigned(({{1{1'b0}}, rr_control_now} + 4'd1)) == $unsigned(4'd6)));
                assign rr_trace_step = sched_active;
                assign rr_trace_clear = ((!rr_trace_start) & sched_last_cycle);
                assign rr_control_clock_next = (rr_control_now + 3'd1);
                assign rr_control_g0_d0_next = (rr_trace_start ? 3'd1 : (rr_control_w8 ? (rr_control_g0_d0 + 3'd1) : rr_control_g0_d0));
                assign rr_control_g0_d1_next = (rr_trace_start ? 1'd0 : (rr_control_w8 ? 1'd0 : (rr_control_g0_d1 + 1'd1)));
                assign rr_control_g1_d0_next = (rr_trace_start ? 1'd0 : (rr_control_w10 ? (($unsigned(rr_control_g1_d0) == $unsigned(1'd1)) ? rr_control_g1_d0 : (rr_control_g1_d0 + 1'd1)) : 1'd0));
                assign rr_phase_request_p0 = 1'd0;
                assign rr_phase_fire_p0 = 1'd0;
                assign rr_phase_request_p1 = (sched_active & rr_control_w16);
                assign rr_phase_fire_p1 = rr_phase_request_p1;
                assign rr_phase_request_p2 = (sched_active & rr_control_w17);
                assign rr_phase_fire_p2 = rr_phase_request_p2;
                assign rr_phase_request_p3 = 1'd0;
                assign rr_phase_fire_p3 = 1'd0;
                assign rr_counter_0 = rr_control_w14;

                assign rr_stream_0_fire = rr_phase_fire_p1;
                genvar rr_stream_0_wdata_binding_lane;
                    for (rr_stream_0_wdata_binding_lane = 0; rr_stream_0_wdata_binding_lane < 8; rr_stream_0_wdata_binding_lane = rr_stream_0_wdata_binding_lane + 1) begin : rr_stream_0_wdata_binding_lanes
                        wire [7:0]rr_stream_0_wdata_input;
                        assign rr_stream_0_wdata_input = 8'h00;
                        assign rr_stream_0_wdata_lane[rr_stream_0_wdata_binding_lane] = rr_stream_0_wdata_input;
                    end
                assign rr_node_0_en = 0;
                assign rr_node_0_rst = 0;
                assign mem_p0_event = rr_stream_0_fire;
                assign mem_p0_l0_valid = (rr_stream_0_fire && (rr_stream_0_active_lane[0]));
                assign mem_p0_l0_addr = rr_stream_0_word_lane[0];
                assign mem_p0_l0_wdata = rr_stream_0_wdata_lane[0];
                assign mem_p0_l1_valid = (rr_stream_0_fire && (rr_stream_0_active_lane[1]));
                assign mem_p0_l1_addr = rr_stream_0_word_lane[1];
                assign mem_p0_l1_wdata = rr_stream_0_wdata_lane[1];
                assign mem_p0_l2_valid = (rr_stream_0_fire && (rr_stream_0_active_lane[2]));
                assign mem_p0_l2_addr = rr_stream_0_word_lane[2];
                assign mem_p0_l2_wdata = rr_stream_0_wdata_lane[2];
                assign mem_p0_l3_valid = (rr_stream_0_fire && (rr_stream_0_active_lane[3]));
                assign mem_p0_l3_addr = rr_stream_0_word_lane[3];
                assign mem_p0_l3_wdata = rr_stream_0_wdata_lane[3];
                assign mem_p0_l4_valid = (rr_stream_0_fire && (rr_stream_0_active_lane[4]));
                assign mem_p0_l4_addr = rr_stream_0_word_lane[4];
                assign mem_p0_l4_wdata = rr_stream_0_wdata_lane[4];
                assign mem_p0_l5_valid = (rr_stream_0_fire && (rr_stream_0_active_lane[5]));
                assign mem_p0_l5_addr = rr_stream_0_word_lane[5];
                assign mem_p0_l5_wdata = rr_stream_0_wdata_lane[5];
                assign mem_p0_l6_valid = (rr_stream_0_fire && (rr_stream_0_active_lane[6]));
                assign mem_p0_l6_addr = rr_stream_0_word_lane[6];
                assign mem_p0_l6_wdata = rr_stream_0_wdata_lane[6];
                assign mem_p0_l7_valid = (rr_stream_0_fire && (rr_stream_0_active_lane[7]));
                assign mem_p0_l7_addr = rr_stream_0_word_lane[7];
                assign mem_p0_l7_wdata = rr_stream_0_wdata_lane[7];
                always @(posedge clk) begin
                    if (!rst_n) begin
                        sched_cycle <= 3'd0;
                        rr_control_g0_d0 <= 3'd0;
                        rr_control_g0_d1 <= 1'd0;
                        rr_control_g1_d0 <= 1'd0;
                        sched_running <= 1'd0;
                    end else begin
                        sched_cycle <= (sched_active ? (rr_trace_clear ? 3'd0 : rr_control_clock_next) : sched_cycle);
                        rr_control_g0_d0 <= (sched_active ? (rr_trace_clear ? 3'd0 : rr_control_g0_d0_next) : rr_control_g0_d0);
                        rr_control_g0_d1 <= (sched_active ? (rr_trace_clear ? 1'd0 : rr_control_g0_d1_next) : rr_control_g0_d1);
                        rr_control_g1_d0 <= (sched_active ? (rr_trace_clear ? 1'd0 : rr_control_g1_d0_next) : rr_control_g1_d0);
                        sched_running <= (rr_trace_start ? (!sched_last_cycle) : ((sched_running & sched_last_cycle) ? 1'd0 : sched_running));
                    end
                end
            end
            `ifndef SYNTHESIS
            always @(posedge clk) begin
                if (rst_n && !((!(shape_wrapper_1_iv_c0_s0_launch & shape_wrapper_1_iv_c0_s0_active)))) $fatal(1, "invocation contract shape_wrapper_1");
                if (rst_n && !((!(shape_wrapper_1_iv_c0_s1_launch & shape_wrapper_1_iv_c0_s1_active)))) $fatal(1, "invocation contract shape_wrapper_1");
            end
            `endif
            `ifndef SYNTHESIS
            always @(posedge clk) begin
                if (rst_n && !((!(shape_wrapper_1_tag_sample_0_c0_s0 & shape_wrapper_1_tag_sample_0_c0_s1)))) $fatal(1, "invocation contract shape_wrapper_1");
                if (rst_n && !((!(issue & shape_wrapper_1_tag_sample_0_valid_q)))) $fatal(1, "invocation contract shape_wrapper_1");
            end
            `endif
            assign shape_wrapper_1_input_0 = in_param_0;
            assign shape_wrapper_1_iv_end = 64'd6;
            assign shape_wrapper_1_iv_c0_issue = issue;
            assign shape_wrapper_1_iv_c0_s0_launch = (shape_wrapper_1_iv_c0_issue & (!shape_wrapper_1_iv_c0_slot));
            assign shape_wrapper_1_iv_c0_s1_launch = (shape_wrapper_1_iv_c0_issue & ($unsigned(shape_wrapper_1_iv_c0_slot) == $unsigned(1'd1)));
            assign shape_wrapper_1_tag_sample_0_c0_s0 = (shape_wrapper_1_iv_c0_s0_launch | shape_wrapper_1_tag_event_0);
            assign shape_wrapper_1_tag_sample_0_c0_s1 = (shape_wrapper_1_iv_c0_s1_launch | shape_wrapper_1_tag_event_1);
            assign shape_wrapper_1_tag_sample_0 = (issue ? rr_comp0_m0_tag_live : shape_wrapper_1_tag_sample_0_q);
            assign shape_wrapper_1_tag_event_0 = (((shape_wrapper_1_iv_c0_s0_active & ($unsigned({{61{1'b0}}, shape_wrapper_1_iv_c0_s0_age}) != $unsigned(64'd5)))) && ((((shape_wrapper_1_iv_c0_s0_age + 3'd1) >= 3'd0) && ((shape_wrapper_1_iv_c0_s0_age + 3'd1) <= 3'd4))));
            assign shape_wrapper_1_tag_event_1 = (((shape_wrapper_1_iv_c0_s1_active & ($unsigned({{61{1'b0}}, shape_wrapper_1_iv_c0_s1_age}) != $unsigned(64'd5)))) && ((((shape_wrapper_1_iv_c0_s1_age + 3'd1) >= 3'd0) && ((shape_wrapper_1_iv_c0_s1_age + 3'd1) <= 3'd4))));
            assign mem_p0_event = shape_ctx_1_0.mem_p0_event;
            assign mem_p0_l0_valid = shape_ctx_1_0.mem_p0_l0_valid;
            assign mem_p0_l0_addr = shape_ctx_1_0.mem_p0_l0_addr;
            assign mem_p0_l0_wdata = shape_ctx_1_0.mem_p0_l0_wdata;
            assign mem_p0_l1_valid = shape_ctx_1_0.mem_p0_l1_valid;
            assign mem_p0_l1_addr = shape_ctx_1_0.mem_p0_l1_addr;
            assign mem_p0_l1_wdata = shape_ctx_1_0.mem_p0_l1_wdata;
            assign mem_p0_l2_valid = shape_ctx_1_0.mem_p0_l2_valid;
            assign mem_p0_l2_addr = shape_ctx_1_0.mem_p0_l2_addr;
            assign mem_p0_l2_wdata = shape_ctx_1_0.mem_p0_l2_wdata;
            assign mem_p0_l3_valid = shape_ctx_1_0.mem_p0_l3_valid;
            assign mem_p0_l3_addr = shape_ctx_1_0.mem_p0_l3_addr;
            assign mem_p0_l3_wdata = shape_ctx_1_0.mem_p0_l3_wdata;
            assign mem_p0_l4_valid = shape_ctx_1_0.mem_p0_l4_valid;
            assign mem_p0_l4_addr = shape_ctx_1_0.mem_p0_l4_addr;
            assign mem_p0_l4_wdata = shape_ctx_1_0.mem_p0_l4_wdata;
            assign mem_p0_l5_valid = shape_ctx_1_0.mem_p0_l5_valid;
            assign mem_p0_l5_addr = shape_ctx_1_0.mem_p0_l5_addr;
            assign mem_p0_l5_wdata = shape_ctx_1_0.mem_p0_l5_wdata;
            assign mem_p0_l6_valid = shape_ctx_1_0.mem_p0_l6_valid;
            assign mem_p0_l6_addr = shape_ctx_1_0.mem_p0_l6_addr;
            assign mem_p0_l6_wdata = shape_ctx_1_0.mem_p0_l6_wdata;
            assign mem_p0_l7_valid = shape_ctx_1_0.mem_p0_l7_valid;
            assign mem_p0_l7_addr = shape_ctx_1_0.mem_p0_l7_addr;
            assign mem_p0_l7_wdata = shape_ctx_1_0.mem_p0_l7_wdata;
            always @(posedge clk) begin
                if (!rst_n) begin
                    shape_wrapper_1_iv_c0_slot <= 1'd0;
                    shape_wrapper_1_iv_c0_s0_active <= 1'd0;
                    shape_wrapper_1_iv_c0_s0_age <= 3'd0;
                    shape_wrapper_1_iv_c0_s1_active <= 1'd0;
                    shape_wrapper_1_iv_c0_s1_age <= 3'd0;
                    shape_wrapper_1_iv_done <= 1'd0;
                end else begin
                    shape_wrapper_1_iv_c0_slot <= (shape_wrapper_1_iv_c0_issue ? (($unsigned(shape_wrapper_1_iv_c0_slot) == $unsigned(1'd1)) ? 1'd0 : (shape_wrapper_1_iv_c0_slot + 1'd1)) : shape_wrapper_1_iv_c0_slot);
                    shape_wrapper_1_iv_c0_s0_active <= (shape_wrapper_1_iv_c0_s0_launch ? 1'd1 : (shape_wrapper_1_iv_c0_s0_active & (!($unsigned({{61{1'b0}}, shape_wrapper_1_iv_c0_s0_age}) == $unsigned(64'd5)))));
                    shape_wrapper_1_iv_c0_s0_age <= (shape_wrapper_1_iv_c0_s0_launch ? 3'd1 : ((shape_wrapper_1_iv_c0_s0_active & (!($unsigned({{61{1'b0}}, shape_wrapper_1_iv_c0_s0_age}) == $unsigned(64'd5)))) ? (shape_wrapper_1_iv_c0_s0_age + 3'd1) : shape_wrapper_1_iv_c0_s0_age));
                    shape_wrapper_1_iv_c0_s1_active <= (shape_wrapper_1_iv_c0_s1_launch ? 1'd1 : (shape_wrapper_1_iv_c0_s1_active & (!($unsigned({{61{1'b0}}, shape_wrapper_1_iv_c0_s1_age}) == $unsigned(64'd5)))));
                    shape_wrapper_1_iv_c0_s1_age <= (shape_wrapper_1_iv_c0_s1_launch ? 3'd1 : ((shape_wrapper_1_iv_c0_s1_active & (!($unsigned({{61{1'b0}}, shape_wrapper_1_iv_c0_s1_age}) == $unsigned(64'd5)))) ? (shape_wrapper_1_iv_c0_s1_age + 3'd1) : shape_wrapper_1_iv_c0_s1_age));
                    shape_wrapper_1_iv_done <= ((shape_wrapper_1_iv_c0_s0_active & ($unsigned({{61{1'b0}}, shape_wrapper_1_iv_c0_s0_age}) == $unsigned(64'd5))) | (shape_wrapper_1_iv_c0_s1_active & ($unsigned({{61{1'b0}}, shape_wrapper_1_iv_c0_s1_age}) == $unsigned(64'd5))));
                end
            end
            always @(posedge clk) begin
                if (!rst_n) begin
                    shape_wrapper_1_tag_c0_s0 <= 18'd0;
                    shape_wrapper_1_tag_c0_s1 <= 18'd0;
                    shape_wrapper_1_tag_sample_0_q <= 18'd0;
                    shape_wrapper_1_tag_sample_0_valid_q <= 1'd0;
                end else begin
                    shape_wrapper_1_tag_c0_s0 <= (shape_wrapper_1_iv_c0_s0_launch ? rr_comp0_m0_tag_live : shape_wrapper_1_tag_c0_s0);
                    shape_wrapper_1_tag_c0_s1 <= (shape_wrapper_1_iv_c0_s1_launch ? rr_comp0_m0_tag_live : shape_wrapper_1_tag_c0_s1);
                    shape_wrapper_1_tag_sample_0_q <= ((shape_wrapper_1_tag_sample_0_c0_s0 | shape_wrapper_1_tag_sample_0_c0_s1) ? ((shape_wrapper_1_tag_sample_0_c0_s0 ? (shape_wrapper_1_iv_c0_s0_launch ? rr_comp0_m0_tag_live : shape_wrapper_1_tag_c0_s0) : 18'd0) | (shape_wrapper_1_tag_sample_0_c0_s1 ? (shape_wrapper_1_iv_c0_s1_launch ? rr_comp0_m0_tag_live : shape_wrapper_1_tag_c0_s1) : 18'd0)) : shape_wrapper_1_tag_sample_0_q);
                    shape_wrapper_1_tag_sample_0_valid_q <= (shape_wrapper_1_tag_sample_0_c0_s0 | shape_wrapper_1_tag_sample_0_c0_s1);
                end
            end
        end
        assign rr_comp0_m0_axis0_trip = (10'sd288);
        assign rr_comp0_m0_tag_live = {rr_comp0_m0_coord0, rr_comp0_m0_ordinal};
        assign rr_comp0_m0_issue = rr_comp0_m0_start;
        assign rr_comp0_m0_sample_tag0 = rr_comp0_member_0.shape_wrapper_1_tag_sample_0;
        assign mem_p0_event = rr_comp0_member_0.mem_p0_event;
        assign mem_p0_l0_valid = rr_comp0_member_0.mem_p0_l0_valid;
        assign mem_p0_l0_addr = rr_comp0_member_0.mem_p0_l0_addr;
        assign mem_p0_l0_wdata = rr_comp0_member_0.mem_p0_l0_wdata;
        assign mem_p0_l1_valid = rr_comp0_member_0.mem_p0_l1_valid;
        assign mem_p0_l1_addr = rr_comp0_member_0.mem_p0_l1_addr;
        assign mem_p0_l1_wdata = rr_comp0_member_0.mem_p0_l1_wdata;
        assign mem_p0_l2_valid = rr_comp0_member_0.mem_p0_l2_valid;
        assign mem_p0_l2_addr = rr_comp0_member_0.mem_p0_l2_addr;
        assign mem_p0_l2_wdata = rr_comp0_member_0.mem_p0_l2_wdata;
        assign mem_p0_l3_valid = rr_comp0_member_0.mem_p0_l3_valid;
        assign mem_p0_l3_addr = rr_comp0_member_0.mem_p0_l3_addr;
        assign mem_p0_l3_wdata = rr_comp0_member_0.mem_p0_l3_wdata;
        assign mem_p0_l4_valid = rr_comp0_member_0.mem_p0_l4_valid;
        assign mem_p0_l4_addr = rr_comp0_member_0.mem_p0_l4_addr;
        assign mem_p0_l4_wdata = rr_comp0_member_0.mem_p0_l4_wdata;
        assign mem_p0_l5_valid = rr_comp0_member_0.mem_p0_l5_valid;
        assign mem_p0_l5_addr = rr_comp0_member_0.mem_p0_l5_addr;
        assign mem_p0_l5_wdata = rr_comp0_member_0.mem_p0_l5_wdata;
        assign mem_p0_l6_valid = rr_comp0_member_0.mem_p0_l6_valid;
        assign mem_p0_l6_addr = rr_comp0_member_0.mem_p0_l6_addr;
        assign mem_p0_l6_wdata = rr_comp0_member_0.mem_p0_l6_wdata;
        assign mem_p0_l7_valid = rr_comp0_member_0.mem_p0_l7_valid;
        assign mem_p0_l7_addr = rr_comp0_member_0.mem_p0_l7_addr;
        assign mem_p0_l7_wdata = rr_comp0_member_0.mem_p0_l7_wdata;
        assign rr_comp0_member0_input0_affine_source = (15'sd0 + ($signed({1'b0, rr_comp0_m0_sample_tag0[17:9]}) * 15'sd40));
        assign rr_comp0_m0_in0_live = rr_comp0_member0_input0_affine_source[13:0];
        assign rr_comp0_m0_start = shape_wrapper_0_iv_c0_calendar_0;
        always @(posedge clk) begin
            if (!rst_n) begin
                rr_comp0_m0_ordinal <= 0;
                rr_comp0_m0_coord0 <= 0;
            end else begin
                if (rr_comp0_m0_start) begin
                    rr_comp0_m0_ordinal <= (rr_comp0_m0_ordinal == 9'd287) ? 9'd0 : rr_comp0_m0_ordinal + 1'b1;
                    if ({1'b0, rr_comp0_m0_coord0} + 10'd1 < $unsigned(rr_comp0_m0_axis0_trip)) begin
                        rr_comp0_m0_coord0 <= rr_comp0_m0_coord0 + 1'b1;
                    end else begin
                        rr_comp0_m0_coord0 <= 0;
                    end
                end
            end
        end
    end
    `ifndef SYNTHESIS
    always @(posedge clk) begin
        if (rst_n && !((!(shape_wrapper_0_iv_c0_s0_launch & shape_wrapper_0_iv_c0_s0_active)))) $fatal(1, "invocation contract shape_wrapper_0");
        if (rst_n && !((!(shape_wrapper_0_iv_c0_s1_launch & shape_wrapper_0_iv_c0_s1_active)))) $fatal(1, "invocation contract shape_wrapper_0");
    end
    `endif
    assign mem_p0_event = shape_ctx_0_0.mem_p0_event;
    assign mem_p0_l0_valid = shape_ctx_0_0.mem_p0_l0_valid;
    assign mem_p0_l0_addr = shape_ctx_0_0.mem_p0_l0_addr;
    assign mem_p0_l0_wdata = shape_ctx_0_0.mem_p0_l0_wdata;
    assign mem_p0_l1_valid = shape_ctx_0_0.mem_p0_l1_valid;
    assign mem_p0_l1_addr = shape_ctx_0_0.mem_p0_l1_addr;
    assign mem_p0_l1_wdata = shape_ctx_0_0.mem_p0_l1_wdata;
    assign mem_p0_l2_valid = shape_ctx_0_0.mem_p0_l2_valid;
    assign mem_p0_l2_addr = shape_ctx_0_0.mem_p0_l2_addr;
    assign mem_p0_l2_wdata = shape_ctx_0_0.mem_p0_l2_wdata;
    assign mem_p0_l3_valid = shape_ctx_0_0.mem_p0_l3_valid;
    assign mem_p0_l3_addr = shape_ctx_0_0.mem_p0_l3_addr;
    assign mem_p0_l3_wdata = shape_ctx_0_0.mem_p0_l3_wdata;
    assign mem_p0_l4_valid = shape_ctx_0_0.mem_p0_l4_valid;
    assign mem_p0_l4_addr = shape_ctx_0_0.mem_p0_l4_addr;
    assign mem_p0_l4_wdata = shape_ctx_0_0.mem_p0_l4_wdata;
    assign mem_p0_l5_valid = shape_ctx_0_0.mem_p0_l5_valid;
    assign mem_p0_l5_addr = shape_ctx_0_0.mem_p0_l5_addr;
    assign mem_p0_l5_wdata = shape_ctx_0_0.mem_p0_l5_wdata;
    assign mem_p0_l6_valid = shape_ctx_0_0.mem_p0_l6_valid;
    assign mem_p0_l6_addr = shape_ctx_0_0.mem_p0_l6_addr;
    assign mem_p0_l6_wdata = shape_ctx_0_0.mem_p0_l6_wdata;
    assign mem_p0_l7_valid = shape_ctx_0_0.mem_p0_l7_valid;
    assign mem_p0_l7_addr = shape_ctx_0_0.mem_p0_l7_addr;
    assign mem_p0_l7_wdata = shape_ctx_0_0.mem_p0_l7_wdata;
    assign done = shape_wrapper_0_iv_done;
    assign ret = 0;
    wire [10:0] bank_1_p0_command_source0_addr = (mem_p0_l0_addr >> 3);
    assign bank_1_p0_en = mem_p0_l0_valid;
    assign bank_1_p0_we = mem_p0_l0_valid;
    assign bank_1_p0_addr = bank_1_p0_command_source0_addr;
    assign bank_1_p0_wdata = mem_p0_l0_wdata;
    assign bank_1_p0_be = 1'd1;
    wire [10:0] bank_2_p0_command_source0_addr = (mem_p0_l1_addr >> 3);
    assign bank_2_p0_en = mem_p0_l1_valid;
    assign bank_2_p0_we = mem_p0_l1_valid;
    assign bank_2_p0_addr = bank_2_p0_command_source0_addr;
    assign bank_2_p0_wdata = mem_p0_l1_wdata;
    assign bank_2_p0_be = 1'd1;
    wire [10:0] bank_3_p0_command_source0_addr = (mem_p0_l2_addr >> 3);
    assign bank_3_p0_en = mem_p0_l2_valid;
    assign bank_3_p0_we = mem_p0_l2_valid;
    assign bank_3_p0_addr = bank_3_p0_command_source0_addr;
    assign bank_3_p0_wdata = mem_p0_l2_wdata;
    assign bank_3_p0_be = 1'd1;
    wire [10:0] bank_4_p0_command_source0_addr = (mem_p0_l3_addr >> 3);
    assign bank_4_p0_en = mem_p0_l3_valid;
    assign bank_4_p0_we = mem_p0_l3_valid;
    assign bank_4_p0_addr = bank_4_p0_command_source0_addr;
    assign bank_4_p0_wdata = mem_p0_l3_wdata;
    assign bank_4_p0_be = 1'd1;
    wire [10:0] bank_5_p0_command_source0_addr = (mem_p0_l4_addr >> 3);
    assign bank_5_p0_en = mem_p0_l4_valid;
    assign bank_5_p0_we = mem_p0_l4_valid;
    assign bank_5_p0_addr = bank_5_p0_command_source0_addr;
    assign bank_5_p0_wdata = mem_p0_l4_wdata;
    assign bank_5_p0_be = 1'd1;
    wire [10:0] bank_6_p0_command_source0_addr = (mem_p0_l5_addr >> 3);
    assign bank_6_p0_en = mem_p0_l5_valid;
    assign bank_6_p0_we = mem_p0_l5_valid;
    assign bank_6_p0_addr = bank_6_p0_command_source0_addr;
    assign bank_6_p0_wdata = mem_p0_l5_wdata;
    assign bank_6_p0_be = 1'd1;
    wire [10:0] bank_7_p0_command_source0_addr = (mem_p0_l6_addr >> 3);
    assign bank_7_p0_en = mem_p0_l6_valid;
    assign bank_7_p0_we = mem_p0_l6_valid;
    assign bank_7_p0_addr = bank_7_p0_command_source0_addr;
    assign bank_7_p0_wdata = mem_p0_l6_wdata;
    assign bank_7_p0_be = 1'd1;
    wire [10:0] bank_8_p0_command_source0_addr = (mem_p0_l7_addr >> 3);
    assign bank_8_p0_en = mem_p0_l7_valid;
    assign bank_8_p0_we = mem_p0_l7_valid;
    assign bank_8_p0_addr = bank_8_p0_command_source0_addr;
    assign bank_8_p0_wdata = mem_p0_l7_wdata;
    assign bank_8_p0_be = 1'd1;
    always @(posedge clk) begin
        if (!rst_n) begin
            shape_wrapper_0_iv_c0_slot <= 1'd0;
            shape_wrapper_0_iv_c0_s0_active <= 1'd0;
            shape_wrapper_0_iv_c0_s0_age <= 11'd0;
            shape_wrapper_0_iv_c0_s1_active <= 1'd0;
            shape_wrapper_0_iv_c0_s1_age <= 11'd0;
            shape_wrapper_0_iv_c0_calendar_t0_phase0 <= 3'd0;
            shape_wrapper_0_iv_c0_calendar_t1_phase0 <= 3'd0;
            shape_wrapper_0_iv_c0_calendar_0_q <= 1'd0;
            shape_wrapper_0_iv_done <= 1'd0;
        end else begin
            shape_wrapper_0_iv_c0_slot <= (start ? (($unsigned(shape_wrapper_0_iv_c0_slot) == $unsigned(1'd1)) ? 1'd0 : (shape_wrapper_0_iv_c0_slot + 1'd1)) : shape_wrapper_0_iv_c0_slot);
            shape_wrapper_0_iv_c0_s0_active <= (shape_wrapper_0_iv_c0_s0_launch ? 1'd1 : (shape_wrapper_0_iv_c0_s0_active & (!($unsigned({{53{1'b0}}, shape_wrapper_0_iv_c0_s0_age}) == $unsigned(64'd1440)))));
            shape_wrapper_0_iv_c0_s0_age <= (shape_wrapper_0_iv_c0_s0_launch ? 11'd1 : ((shape_wrapper_0_iv_c0_s0_active & (!($unsigned({{53{1'b0}}, shape_wrapper_0_iv_c0_s0_age}) == $unsigned(64'd1440)))) ? (shape_wrapper_0_iv_c0_s0_age + 11'd1) : shape_wrapper_0_iv_c0_s0_age));
            shape_wrapper_0_iv_c0_s1_active <= (shape_wrapper_0_iv_c0_s1_launch ? 1'd1 : (shape_wrapper_0_iv_c0_s1_active & (!($unsigned({{53{1'b0}}, shape_wrapper_0_iv_c0_s1_age}) == $unsigned(64'd1440)))));
            shape_wrapper_0_iv_c0_s1_age <= (shape_wrapper_0_iv_c0_s1_launch ? 11'd1 : ((shape_wrapper_0_iv_c0_s1_active & (!($unsigned({{53{1'b0}}, shape_wrapper_0_iv_c0_s1_age}) == $unsigned(64'd1440)))) ? (shape_wrapper_0_iv_c0_s1_age + 11'd1) : shape_wrapper_0_iv_c0_s1_age));
            shape_wrapper_0_iv_c0_calendar_t0_phase0 <= (shape_wrapper_0_iv_c0_s0_launch ? 1'd1 : ((shape_wrapper_0_iv_c0_s0_active & ($unsigned({{53{1'b0}}, shape_wrapper_0_iv_c0_s0_age}) != $unsigned(64'd1440))) ? shape_wrapper_0_iv_c0_calendar_v1 : shape_wrapper_0_iv_c0_calendar_t0_phase0));
            shape_wrapper_0_iv_c0_calendar_t1_phase0 <= (shape_wrapper_0_iv_c0_s1_launch ? 1'd1 : ((shape_wrapper_0_iv_c0_s1_active & ($unsigned({{53{1'b0}}, shape_wrapper_0_iv_c0_s1_age}) != $unsigned(64'd1440))) ? shape_wrapper_0_iv_c0_calendar_v4 : shape_wrapper_0_iv_c0_calendar_t1_phase0));
            shape_wrapper_0_iv_c0_calendar_0_q <= shape_wrapper_0_iv_c0_calendar_v7;
            shape_wrapper_0_iv_done <= ((shape_wrapper_0_iv_c0_s0_active & ($unsigned({{53{1'b0}}, shape_wrapper_0_iv_c0_s0_age}) == $unsigned(64'd1440))) | (shape_wrapper_0_iv_c0_s1_active & ($unsigned({{53{1'b0}}, shape_wrapper_0_iv_c0_s1_age}) == $unsigned(64'd1440))));
        end
    end
    assign event_memory_0 = mem_p0_event;
endmodule
