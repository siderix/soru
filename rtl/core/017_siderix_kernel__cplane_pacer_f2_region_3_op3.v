// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Operator 3 owned by source function `cplane_pacer`; selected variant 0 has a static 2-clock-cycle boundary.
// Selected structure: 1 output lanes; counters counter_0 x 1; phases phase_0, phase_1 (1 CC), phase_2; 1 dataflow nodes; 1 memory streams.
// Memory `tag_ram.i` (object 0): 128 elements, 4 bytes each; physical banks 19.
module siderix_kernel__cplane_pacer_f2_region_3_op3 (
    input clk,
    input rst_n,
    input start,
    output done,
    output ret,
    input [6:0] time_count_arg3,
    output [31:0] out_scalar_0,
    output bank_19_p1_en,
    output bank_19_p1_we,
    output bank_19_p1_be,
    output [6:0] bank_19_p1_addr,
    output [31:0] bank_19_p1_wdata,
    input [31:0] bank_19_p1_rdata,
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
    string siderix_input_0;
    `endif
    wire [0:0] mem_p0_event;
    wire [0:0] mem_p0_l0_valid;
    wire [6:0] mem_p0_l0_addr;
    wire [31:0] mem_p0_l0_rdata;
    wire [6:0] shape_wrapper_0_input_0 = time_count_arg3;
    `ifdef SIDERIX_OBSERVE
    assign shape_ctx_0_0.siderix_observe = siderix_observe;
    assign shape_ctx_0_0.siderix_clock = siderix_clock;
    assign shape_ctx_0_0.siderix_transcript = siderix_transcript;
    always_comb shape_ctx_0_0.siderix_process = siderix_process;
    always_comb shape_ctx_0_0.siderix_input_0 = siderix_input_0;
    `endif
    reg shape_wrapper_0_iv_c0_slot;
    reg shape_wrapper_0_iv_c0_s0_active;
    reg shape_wrapper_0_iv_c0_s0_age;
    reg shape_wrapper_0_iv_c0_s1_active;
    reg shape_wrapper_0_iv_c0_s1_age;
    reg shape_wrapper_0_iv_done;
    wire shape_wrapper_0_iv_c0_s0_launch = (start & (!shape_wrapper_0_iv_c0_slot));
    wire shape_wrapper_0_iv_c0_s1_launch = (start & ($unsigned(shape_wrapper_0_iv_c0_slot) == $unsigned(1'd1)));
    wire [31:0] shape_wrapper_0_iv_output_0 = shape_ctx_0_0.out_scalar_0;
    if (1) begin : shape_ctx_0_0
        wire issue;
        assign issue = start;
        wire [6:0] time_count_arg3;
        assign time_count_arg3 = shape_wrapper_0_input_0;
        reg [31:0] out_scalar_0;
        wire [0:0] mem_p0_event;
        wire [0:0] mem_p0_l0_valid;
        wire [6:0] mem_p0_l0_addr;
        wire [31:0] mem_p0_l0_rdata;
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
        wire [6:0] address_n0_in0;
        wire [7:0] tag_ram_i_load0_s0_in0;
        localparam integer RR_TRIP_RR_COUNTER_0 = 1;
        wire [0:0] sched_cycle_now;
        wire shape_invocation_running;
        wire shape_invocation_active;
        wire [0:0] shape_invocation_cycle;
        reg [0:0]sched_cycle;
        reg [0:0]rr_control_g0_d0;
        reg [0:0]sched_running;
        wire [0:0]rr_control_w2;
        wire [0:0]rr_control_w8;
        wire [0:0]rr_control_now;
        wire [0:0]sched_active;
        wire [0:0]sched_last_cycle;
        wire [0:0]rr_trace_step;
        wire [0:0]rr_trace_clear;
        wire [0:0]rr_control_clock_next;
        wire [0:0]rr_control_g0_d0_next;
        wire [0:0]rr_phase_request_p0;
        wire [0:0]phase_phase_0_enable;
        wire [0:0]rr_phase_request_p1;
        wire [0:0]phase_phase_1_enable;
        wire [0:0]rr_phase_request_p2;
        wire [0:0]phase_phase_2_enable;
        wire counter_0_idx;
        wire [31:0] tag_ram_i_load0_s0_captured_data_logical;
        reg [31:0] tag_ram_i_load0_s0_captured_data;

        wire [7:0] tag_ram_i_load0_s0_word_lane [0:0];
        wire tag_ram_i_load0_s0_enable;
        wire [31:0] tag_ram_i_load0_s0_rdata;

        wire [7:0] address_n0_y;
        wire address_n0_en;
        wire address_n0_rst;

        assign tag_ram_i_load0_s0_word_lane[0] = tag_ram_i_load0_s0_in0;
        wire tag_ram_i_load0_s0_enable_d;
        assign tag_ram_i_load0_s0_enable_d = tag_ram_i_load0_s0_enable;
        assign tag_ram_i_load0_s0_captured_data_logical[0 +: 32] = tag_ram_i_load0_s0_captured_data[0 +: 32];

        assign address_n0_y[0 +: 8] = $signed({1'b0, address_n0_in0});
        assign address_n0_in0 = time_count_arg3;
        assign tag_ram_i_load0_s0_in0 = address_n0_y;
        assign rr_trace_start = issue;
        assign sched_cycle_now = rr_control_now;
        assign shape_invocation_running = sched_running;
        assign shape_invocation_active = sched_active;
        assign shape_invocation_cycle = sched_cycle_now;
        assign rr_control_w2 = ($unsigned({{31{1'b0}}, rr_control_g0_d0}) < $unsigned(32'd1));
        assign rr_control_w8 = (rr_trace_start ? 1'd1 : (rr_control_w2 & (!rr_control_g0_d0)));
        assign rr_control_now = (rr_trace_start ? 1'd0 : sched_cycle);
        assign sched_active = (rr_trace_start | sched_running);
        assign sched_last_cycle = (sched_active & ($unsigned(({{1{1'b0}}, rr_control_now} + 2'd1)) == $unsigned(2'd2)));
        assign rr_trace_step = sched_active;
        assign rr_trace_clear = ((!rr_trace_start) & sched_last_cycle);
        assign rr_control_clock_next = (rr_control_now + 1'd1);
        assign rr_control_g0_d0_next = (rr_trace_start ? 1'd1 : (($unsigned(rr_control_g0_d0) == $unsigned(1'd1)) ? rr_control_g0_d0 : (rr_control_g0_d0 + 1'd1)));
        assign rr_phase_request_p0 = 1'd0;
        assign phase_phase_0_enable = 1'd0;
        assign rr_phase_request_p1 = (sched_active & rr_control_w8);
        assign phase_phase_1_enable = rr_phase_request_p1;
        assign rr_phase_request_p2 = 1'd0;
        assign phase_phase_2_enable = 1'd0;
        assign counter_0_idx = 32'd0;

        assign tag_ram_i_load0_s0_enable = phase_phase_1_enable;
        assign tag_ram_i_load0_s0_rdata = mem_p0_l0_rdata;
        assign address_n0_en = 0;
        assign address_n0_rst = 0;
        assign mem_p0_event = tag_ram_i_load0_s0_enable;
        assign mem_p0_l0_valid = tag_ram_i_load0_s0_enable;
        assign mem_p0_l0_addr = tag_ram_i_load0_s0_word_lane[0];
        always @(posedge clk) begin
            if (!rst_n) begin
                sched_cycle <= 1'd0;
                rr_control_g0_d0 <= 1'd0;
                sched_running <= 1'd0;
                out_scalar_0 <= 0;
                tag_ram_i_load0_s0_captured_data <= 0;
            end else begin
                sched_cycle <= (sched_active ? (rr_trace_clear ? 1'd0 : rr_control_clock_next) : sched_cycle);
                rr_control_g0_d0 <= (sched_active ? (rr_trace_clear ? 1'd0 : rr_control_g0_d0_next) : rr_control_g0_d0);
                sched_running <= (rr_trace_start ? (!sched_last_cycle) : ((sched_running & sched_last_cycle) ? 1'd0 : sched_running));
                if (tag_ram_i_load0_s0_enable_d) tag_ram_i_load0_s0_captured_data[0 +: 32] <= tag_ram_i_load0_s0_rdata;
                if ((((shape_wrapper_0_iv_c0_s0_active) && (((shape_wrapper_0_iv_c0_s0_age + 2'd1) == 2'd2))) || ((shape_wrapper_0_iv_c0_s1_active) && (((shape_wrapper_0_iv_c0_s1_age + 2'd1) == 2'd2))) || 1'b0))
                    out_scalar_0 <= tag_ram_i_load0_s0_captured_data_logical;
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
    assign shape_ctx_0_0.mem_p0_l0_rdata = mem_p0_l0_rdata;
    assign out_scalar_0 = shape_wrapper_0_iv_output_0;
    assign done = shape_wrapper_0_iv_done;
    assign ret = 0;
    assign mem_p0_l0_rdata = bank_19_p1_rdata;
    assign bank_19_p1_en = mem_p0_l0_valid;
    assign bank_19_p1_we = 1'd0;
    assign bank_19_p1_addr = mem_p0_l0_addr;
    assign bank_19_p1_wdata = 32'd0;
    assign bank_19_p1_be = 1'd1;
    always @(posedge clk) begin
        if (!rst_n) begin
            shape_wrapper_0_iv_c0_slot <= 1'd0;
            shape_wrapper_0_iv_c0_s0_active <= 1'd0;
            shape_wrapper_0_iv_c0_s0_age <= 1'd0;
            shape_wrapper_0_iv_c0_s1_active <= 1'd0;
            shape_wrapper_0_iv_c0_s1_age <= 1'd0;
            shape_wrapper_0_iv_done <= 1'd0;
        end else begin
            shape_wrapper_0_iv_c0_slot <= (start ? (($unsigned(shape_wrapper_0_iv_c0_slot) == $unsigned(1'd1)) ? 1'd0 : (shape_wrapper_0_iv_c0_slot + 1'd1)) : shape_wrapper_0_iv_c0_slot);
            shape_wrapper_0_iv_c0_s0_active <= (shape_wrapper_0_iv_c0_s0_launch ? 1'd1 : (shape_wrapper_0_iv_c0_s0_active & (!($unsigned({{63{1'b0}}, shape_wrapper_0_iv_c0_s0_age}) == $unsigned(64'd1)))));
            shape_wrapper_0_iv_c0_s0_age <= (shape_wrapper_0_iv_c0_s0_launch ? 1'd1 : ((shape_wrapper_0_iv_c0_s0_active & (!($unsigned({{63{1'b0}}, shape_wrapper_0_iv_c0_s0_age}) == $unsigned(64'd1)))) ? (shape_wrapper_0_iv_c0_s0_age + 1'd1) : shape_wrapper_0_iv_c0_s0_age));
            shape_wrapper_0_iv_c0_s1_active <= (shape_wrapper_0_iv_c0_s1_launch ? 1'd1 : (shape_wrapper_0_iv_c0_s1_active & (!($unsigned({{63{1'b0}}, shape_wrapper_0_iv_c0_s1_age}) == $unsigned(64'd1)))));
            shape_wrapper_0_iv_c0_s1_age <= (shape_wrapper_0_iv_c0_s1_launch ? 1'd1 : ((shape_wrapper_0_iv_c0_s1_active & (!($unsigned({{63{1'b0}}, shape_wrapper_0_iv_c0_s1_age}) == $unsigned(64'd1)))) ? (shape_wrapper_0_iv_c0_s1_age + 1'd1) : shape_wrapper_0_iv_c0_s1_age));
            shape_wrapper_0_iv_done <= ((shape_wrapper_0_iv_c0_s0_active & ($unsigned({{63{1'b0}}, shape_wrapper_0_iv_c0_s0_age}) == $unsigned(64'd1))) | (shape_wrapper_0_iv_c0_s1_active & ($unsigned({{63{1'b0}}, shape_wrapper_0_iv_c0_s1_age}) == $unsigned(64'd1))));
        end
    end
    assign event_memory_0 = mem_p0_event;
endmodule
