// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_alu_shift #(
    parameter integer WIDTH = 32,
    parameter integer SHIFT_W = 6,
    parameter integer OUT_WIDTH = WIDTH,
    parameter integer OUTPUT_LATENCY = 0,
    parameter [2:0] FUNCTIONS = 3'h7,
    parameter integer POISON_IDLE = 0
) (
    input  wire                        clk,
    input  wire                        reset,
    input  wire                        ce,
    input  wire [1:0]                  sel,
    input  wire signed [WIDTH-1:0]     a,
    input  wire [SHIFT_W-1:0]          shamt,
    output wire signed [OUT_WIDTH-1:0] y
);
    localparam integer ZERO_ON_IDLE = 0;
    localparam [1:0]
        SEL_SHL  = 2'd0,
        SEL_SHRU = 2'd1,
        SEL_SHRS = 2'd2;

    wire [WIDTH-1:0] ua = a;

    localparam integer LOWEST = $clog2(FUNCTIONS & (~FUNCTIONS + 1));
    wire [1:0] f = (FUNCTIONS & (FUNCTIONS - 1)) == 0 || !((FUNCTIONS >> sel) & 1) ? LOWEST : sel;

    reg signed [WIDTH-1:0] y_comb;
    always @(*) begin
        case (f)
            SEL_SHL:  y_comb = ua << shamt;
            SEL_SHRU: y_comb = ua >> shamt;
            SEL_SHRS: y_comb = a >>> shamt;
            default: y_comb = ua << shamt;
        endcase
    end

    generate
        if (OUTPUT_LATENCY != 0) begin : gen_output_pipe
            reg signed [OUT_WIDTH-1:0] y_pipe [0:OUTPUT_LATENCY-1];
            integer i;
            always @(posedge clk) begin
                if (reset) begin
                    for (i = 0; i < OUTPUT_LATENCY; i = i + 1)
                        y_pipe[i] <= {OUT_WIDTH{1'b0}};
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
            assign y = POISON_IDLE && !ce ? {OUT_WIDTH{1'bx}} : y_comb;
`else
            assign y = y_comb;
`endif
        end
    endgenerate
endmodule
