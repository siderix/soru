// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_alu_fcmp #(
    parameter integer WIDTH = 32,
    parameter integer OUTPUT_LATENCY = 0,
    parameter [9:0] FUNCTIONS = 10'h3ff,
    parameter integer POISON_IDLE = 0
) (
    input  wire                   clk,
    input  wire                   reset,
    input  wire                   ce,
    input  wire [3:0]             sel,
    input  wire signed [WIDTH-1:0] a,
    input  wire signed [WIDTH-1:0] b,
    output wire signed [WIDTH-1:0] y
);
    localparam integer ZERO_ON_IDLE = 0;
    localparam [3:0]
        SEL_CMP_EQ  = 4'd0,
        SEL_CMP_NE  = 4'd1,
        SEL_CMP_SLT = 4'd2,
        SEL_CMP_SLE = 4'd3,
        SEL_CMP_SGT = 4'd4,
        SEL_CMP_SGE = 4'd5,
        SEL_CMP_ULT = 4'd6,
        SEL_CMP_ULE = 4'd7,
        SEL_CMP_UGT = 4'd8,
        SEL_CMP_UGE = 4'd9;

    wire [WIDTH-1:0] ua = a;
    wire [WIDTH-1:0] ub = b;
    wire [31:0] fp_ua;
    wire [31:0] fp_ub;
    generate
        if (WIDTH >= 32) begin : gen_fp_view_wide
            assign fp_ua = ua[31:0];
            assign fp_ub = ub[31:0];
        end else begin : gen_fp_view_narrow
            assign fp_ua = {{(32-WIDTH){1'b0}}, ua};
            assign fp_ub = {{(32-WIDTH){1'b0}}, ub};
        end
    endgenerate
    wire fp_a_nan = (&fp_ua[30:23]) && (|fp_ua[22:0]);
    wire fp_b_nan = (&fp_ub[30:23]) && (|fp_ub[22:0]);
    wire fp_unordered = fp_a_nan || fp_b_nan;
    wire fp_a_zero = (fp_ua[30:0] == 31'd0);
    wire fp_b_zero = (fp_ub[30:0] == 31'd0);
    wire fp_eq = !fp_unordered && ((fp_a_zero && fp_b_zero) || (fp_ua == fp_ub));
    wire fp_lt = !fp_unordered && !fp_eq &&
                 ((fp_ua[31] != fp_ub[31]) ? fp_ua[31] :
                  (fp_ua[31] ? (fp_ua[30:0] > fp_ub[30:0]) : (fp_ua[30:0] < fp_ub[30:0])));
    wire fp_gt = !fp_unordered && !fp_eq && !fp_lt;

    localparam integer LOWEST = $clog2(FUNCTIONS & (~FUNCTIONS + 1));
    wire [3:0] f = (FUNCTIONS & (FUNCTIONS - 1)) == 0 || !((FUNCTIONS >> sel) & 1) ? LOWEST : sel;

    reg signed [WIDTH-1:0] y_comb;
    always @(*) begin
        case (f)
            SEL_CMP_EQ:  y_comb = fp_eq;
            SEL_CMP_NE:  y_comb = fp_unordered || !fp_eq;
            SEL_CMP_SLT: y_comb = fp_lt;
            SEL_CMP_SLE: y_comb = fp_lt || fp_eq;
            SEL_CMP_SGT: y_comb = fp_gt;
            SEL_CMP_SGE: y_comb = fp_gt || fp_eq;
            SEL_CMP_ULT: y_comb = fp_unordered || fp_lt;
            SEL_CMP_ULE: y_comb = fp_unordered || fp_lt || fp_eq;
            SEL_CMP_UGT: y_comb = fp_unordered || fp_gt;
            SEL_CMP_UGE: y_comb = fp_unordered || fp_gt || fp_eq;
            default:    y_comb = fp_eq;
        endcase
    end

    generate
        if (OUTPUT_LATENCY != 0) begin : gen_output_pipe
            reg signed [WIDTH-1:0] y_pipe [0:OUTPUT_LATENCY-1];
            integer i;
            always @(posedge clk) begin
                if (reset) begin
                    for (i = 0; i < OUTPUT_LATENCY; i = i + 1)
                        y_pipe[i] <= {WIDTH{1'b0}};
                end else begin
                    if (ce)
                        y_pipe[0] <= y_comb;
                    else if (ZERO_ON_IDLE)
                        y_pipe[0] <= '0;
                    for (i = 1; i < OUTPUT_LATENCY; i = i + 1)
                        y_pipe[i] <= y_pipe[i-1];
                end
            end
            assign y = y_pipe[OUTPUT_LATENCY-1];
        end else begin : gen_combinational_output
`ifdef SIDERIX_POISON_IDLE
            assign y = POISON_IDLE && !ce ? {WIDTH{1'bx}} : y_comb;
`else
            assign y = y_comb;
`endif
        end
    endgenerate
endmodule
