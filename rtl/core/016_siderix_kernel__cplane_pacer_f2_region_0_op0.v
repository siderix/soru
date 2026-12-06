// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Operator 0 owned by source function `cplane_pacer`; selected variant 0 has a static 1-clock-cycle boundary.
// Selected structure: 1 output lanes; counters counter_0 x 1; phases phase_0, phase_1 (1 CC), phase_2; 0 dataflow nodes; 0 memory streams.
module siderix_kernel__cplane_pacer_f2_region_0_op0 (
    input clk,
    input rst_n,
    input start,
    output reg done,
    output ret,
    input [31:0] time_count_arg3,
    output reg [31:0] out_scalar_0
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
    localparam integer RR_TRIP_RR_COUNTER_0 = 1;
    reg [0:0]sched_running;
    wire [0:0] sched_active = (start | sched_running);

    `ifdef SIDERIX_OBSERVE
    always @(posedge clk) if (siderix_observe && rst_n && (((sched_active) && ((1'd0 == 1'd0))))) begin
        if (siderix_input_0 == "") $fatal(1, "live input lost its replay origin");
        $display("INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_0, $signed(time_count_arg3), siderix_clock);
        if (siderix_transcript != 0) $fdisplay(siderix_transcript, "INPUT_READ process=%s input=%s value=%0d cycle=%0d", siderix_process, siderix_input_0, $signed(time_count_arg3), siderix_clock);
    end
    `endif
    assign ret = 0;

    always @(posedge clk) begin
        if (!rst_n) begin
            sched_running <= 1'd0;
            done <= 0;
            out_scalar_0 <= 0;
        end else begin
            done <= (sched_active && sched_active);
            sched_running <= (start ? (!sched_active) : ((sched_running & sched_active) ? 1'd0 : sched_running));
            if (((sched_active) && (((1'd0 + 1'd1) == 1'd1))))
                out_scalar_0 <= time_count_arg3;
        end
    end
endmodule
