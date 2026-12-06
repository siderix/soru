// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Operator 3 owned by source function `tx_release`; selected variant 0 has a static 1-clock-cycle boundary.
// Selected structure: 1 output lanes; counters counter_0 x 1; phases phase_0, phase_1 (1 CC), phase_2; 1 dataflow nodes; 0 memory streams.
module siderix_kernel__tx_release_f22_region_3_op3 (
    input clk,
    input rst_n,
    input start,
    output reg done,
    output ret,
    input in_param_0,
    input in_param_1,
    output reg out_scalar_0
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
    `endif
    localparam integer RR_TRIP_RR_COUNTER_0 = 1;
    reg [0:0]sched_running;
    wire [0:0] sched_active = (start | sched_running);

    wire [0:0] select_n0_y;

    siderix_kernel__siderix_alu_select #(
        .WIDTH(1),
        .OUTPUT_LATENCY(0)
    ) select_n0 (
        .clk(clk),
        .reset(!rst_n),
        .ce(sched_active),
        .a(in_param_1),
        .b(1'h0),
        .c(in_param_0),
        .y(select_n0_y)
    );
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
                out_scalar_0 <= select_n0_y;
        end
    end
endmodule
