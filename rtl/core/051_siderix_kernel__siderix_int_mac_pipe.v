// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Exact two-product sum. No input registers. PIPE_DEPTH >= 2 registers each
// signed product at the DSP multiplier stage (M) and their sum at the DSP
// accumulator stage (P); later stages delay the result. PIPE_DEPTH 1 registers
// only the sum. Widths, signs and term negation are elaboration constants.
// Negation precedes the product register, so the accumulator only adds and
// either product may drive the cascade.
module siderix_kernel__siderix_int_mac_pipe #(
    parameter integer W0 = 16,
    parameter integer W1 = 16,
    parameter integer W2 = 16,
    parameter integer W3 = 16,
    parameter integer S0 = 1,
    parameter integer S1 = 1,
    parameter integer S2 = 1,
    parameter integer S3 = 1,
    parameter integer OUT_WIDTH = 33,
    parameter integer NEG_MASK = 0,
    parameter integer PIPE_DEPTH = 3
) (
    input wire clk, reset, ce,
    input wire [W0-1:0] din0,
    input wire [W1-1:0] din1,
    input wire [W2-1:0] din2,
    input wire [W3-1:0] din3,
    output wire [OUT_WIDTH-1:0] dout
);
    localparam integer M = PIPE_DEPTH > 1;
    wire signed [W0+(S0 ? 0 : 1)-1:0] a = din0;
    wire signed [W1+(S1 ? 0 : 1)-1:0] b = din1;
    wire signed [W2+(S2 ? 0 : 1)-1:0] c = din2;
    wire signed [W3+(S3 ? 0 : 1)-1:0] d = din3;
    wire signed [OUT_WIDTH-1:0] ab = (NEG_MASK & 1) ? -(a * b) : a * b;
    wire signed [OUT_WIDTH-1:0] cd = (NEG_MASK & 2) ? -(c * d) : c * d;
    reg signed [OUT_WIDTH-1:0] m_ab, m_cd;
    wire signed [OUT_WIDTH-1:0] sum = (M ? m_ab : ab) + (M ? m_cd : cd);
    reg [OUT_WIDTH-1:0] pipe [0:PIPE_DEPTH-M-1];
    integer i;
    always @(posedge clk) begin
        if (reset) begin
            m_ab <= 0; m_cd <= 0;
            for (i = 0; i < PIPE_DEPTH - M; i = i + 1) pipe[i] <= 0;
        end else begin
            m_ab <= ce ? ab : 0; m_cd <= ce ? cd : 0;
            pipe[0] <= (M || ce) ? sum : 0;
            for (i = 1; i < PIPE_DEPTH - M; i = i + 1) pipe[i] <= pipe[i-1];
        end
    end
    assign dout = pipe[PIPE_DEPTH-M-1];
endmodule
