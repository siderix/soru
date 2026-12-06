// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Siderix registered integer multiply pipe.
//
// The compiler-visible contract is:
//   issue at cycle C with ce=1
//   dout is the registered completion output at C + PIPE_DEPTH
//
// The low OUT_WIDTH bits match two's-complement wrapping integer multiply.
// Each input carries its authored width and signedness. Unsigned operands
// need a zero sign bit when forming the signed product; these parameters are
// elaboration constants and introduce no runtime selection.
//
// The module has no input register. The multiply is combinational at the
// boundary and PIPE_DEPTH names only output pipeline stages. A new operand pair
// may be accepted every clock; dout for an issue at C appears at C+PIPE_DEPTH.
// No register is reset (`reset` is unused): the schedule observes dout only at
// C+PIPE_DEPTH of an issue, and an idle stage loads zero.

module siderix_kernel__siderix_int_mul_pipe #(
    parameter integer WIDTH      = 32,
    parameter integer A_WIDTH    = WIDTH,
    parameter integer B_WIDTH    = WIDTH,
    parameter integer A_SIGNED   = 1,
    parameter integer B_SIGNED   = 1,
    parameter integer OUT_WIDTH  = WIDTH,
    parameter integer PIPE_DEPTH = 2
) (
    input  wire             clk,
    input  wire             reset,
    input  wire             ce,
    input  wire [A_WIDTH-1:0] din0,
    input  wire [B_WIDTH-1:0] din1,
    output wire [OUT_WIDTH-1:0] dout
);
    localparam integer ZERO_ON_IDLE = 1;
    localparam integer A_PRODUCT_WIDTH = A_WIDTH + (A_SIGNED ? 0 : 1);
    localparam integer B_PRODUCT_WIDTH = B_WIDTH + (B_SIGNED ? 0 : 1);
    localparam integer PRODUCT_WIDTH = A_PRODUCT_WIDTH + B_PRODUCT_WIDTH;
    localparam integer PIPE_LATENCY = (PIPE_DEPTH < 1) ? 1 : PIPE_DEPTH;

    wire signed [A_PRODUCT_WIDTH-1:0] a_s = din0;
    wire signed [B_PRODUCT_WIDTH-1:0] b_s = din1;
    wire signed [PRODUCT_WIDTH-1:0] product = a_s * b_s;
    wire signed [OUT_WIDTH-1:0]     product_out = product;
    reg         [OUT_WIDTH-1:0]     pipe [0:PIPE_LATENCY-1];
    integer i;

    always @(posedge clk) begin
        if (ce) pipe[0] <= product_out;
        else if (ZERO_ON_IDLE) pipe[0] <= '0;
        for (i = 1; i < PIPE_LATENCY; i = i + 1)
            pipe[i] <= pipe[i-1];
    end

    assign dout = pipe[PIPE_LATENCY-1];
endmodule
