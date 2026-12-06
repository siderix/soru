// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Operator 53 owned by source function `tx_ul_control`; selected variant 0 has a stallable 1-active-cycle boundary.
// Selected structure: 1 output lanes; counters counter_0 x 1; phases phase_0, phase_1 (1 CC), phase_2; 0 dataflow nodes; 0 memory streams.
module siderix_kernel__tx_ul_control_f18_region_53_op53 (
    input clk,
    input rst_n,
    input start,
    output reg done,
    output ret,
    input stream_pin_endpoint0_available,
    input stream_pin_endpoint0_handshake,
    output stream_pin_endpoint0_consume,
    input stream_pin_endpoint0_drained,
    input stream_pin_endpoint0_valid,
    output stream_pin_endpoint0_ready,
    output stream_pin_endpoint0_reserved,
    output stream_pin_endpoint0_quota,
    output stream_pin_endpoint0_enqueue,
    output stream_pin_endpoint0_release,
    output stream_pin_endpoint0_publication,
    input stream_pin_endpoint0_offer_credit,
    output [31:0] stream_pin_endpoint0_field0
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
    string siderix_stream_stream_0;
    `endif
    localparam integer RR_TRIP_RR_COUNTER_0 = 1;
    reg [0:0]sched_running;
    wire [0:0]phase_phase_1_enable;
    wire [0:0] sched_active = (start | sched_running);

wire [31:0] rr_enqueue_p0_field0;
assign stream_pin_endpoint0_consume = 1'd0;
assign stream_pin_endpoint0_ready = 1'd0;
assign stream_pin_endpoint0_reserved = 1'd0;
assign stream_pin_endpoint0_quota = 1'd0;
assign stream_pin_endpoint0_enqueue = phase_phase_1_enable;
assign stream_pin_endpoint0_release = 1'd0;
assign stream_pin_endpoint0_publication = 1'd1;
assign stream_pin_endpoint0_field0 = rr_enqueue_p0_field0;

    assign ret = 0;
    wire [0:0] rr_island_advance = ((!sched_active) | stream_pin_endpoint0_offer_credit);
    assign phase_phase_1_enable = (rr_island_advance & sched_active);

    wire signed [31:0] rr_stream_payload_0_field0 = $unsigned($signed(32'h00000003));
assign rr_enqueue_p0_field0 = (phase_phase_1_enable ? rr_stream_payload_0_field0 : 32'd0);

    always @(posedge clk) begin
        if (!rst_n) begin
            sched_running <= 1'd0;
            done <= 0;
        end else begin
            done <= (sched_active && rr_island_advance && sched_active);
            sched_running <= (start ? ((!sched_active) | (!rr_island_advance)) : ((sched_running & (rr_island_advance & sched_active)) ? 1'd0 : sched_running));
        end
    end
endmodule
