// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Typed integer FU primitive for siderix-codegen.
//
// Each programmable family has only the smallest local selector it needs.
// Compiler operation kinds are not hardware opcodes.
// OUTPUT_LATENCY is a mechanical realization of the compiler-authored
// FU-output boundary: 0 is combinational and N adds an N-stage output pipe.
// There is never an input register. Stage 0 accepts a new operation whenever
// ce is high; later stages advance every clock, so wall-clock latency remains
// exactly OUTPUT_LATENCY and every registered realization has II=1.
// FUNCTIONS holds one bit per family code the plan binds to the unit. Only
// bound codes have an arm; one bound code is hardwired and sel is not read; an
// unbound code never issues and shares the lowest bound arm.
// POISON_IDLE marks a scalar unit whose idle combinational result is
// undefined: under SIDERIX_POISON_IDLE (simulation only) it reads as X.

module siderix_kernel__siderix_alu_add_sub #(
    parameter integer WIDTH = 32,
    parameter integer OUTPUT_LATENCY = 0,
    parameter [3:0] FUNCTIONS = 4'hf,
    parameter integer POISON_IDLE = 0
) (
    input  wire                   clk,
    input  wire                   reset,
    input  wire                   ce,
    input  wire [1:0]             sel,
    input  wire signed [WIDTH-1:0] a,
    input  wire signed [WIDTH-1:0] b,
    output wire signed [WIDTH-1:0] y
);
    localparam integer ZERO_ON_IDLE = 0;
    localparam [1:0]
        SEL_ADD = 2'd0,
        SEL_SUB = 2'd1,
        SEL_NEG = 2'd2,
        SEL_MOV = 2'd3;

    localparam integer LOWEST = $clog2(FUNCTIONS & (~FUNCTIONS + 1));
    wire [1:0] f = (FUNCTIONS & (FUNCTIONS - 1)) == 0 || !((FUNCTIONS >> sel) & 1) ? LOWEST : sel;

    reg signed [WIDTH-1:0] y_comb;
    always @(*) begin
        case (f)
            SEL_ADD: y_comb = a + b;
            SEL_SUB: y_comb = a - b;
            SEL_NEG: y_comb = -a;
            SEL_MOV: y_comb = a;
            default: y_comb = a + b;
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
