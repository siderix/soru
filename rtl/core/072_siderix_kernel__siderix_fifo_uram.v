// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Siderix native URAM288-backed channel FIFO.
//
// Cycle-exact show-ahead channel matching `siderix_fifo` and `siderix_fifo_ram`
// (READ_LATENCY=1): port 0 writes pushed words and port 1 prefetches next_read.
// Same-address cross-port access is suppressed on port 1 while the bypass
// register serves dout on the next clock, so URAM288 never collides.

module siderix_kernel__siderix_fifo_uram #(
    parameter integer DATA_W = 32,
    parameter integer DEPTH = 4096,
    parameter integer PACK = 1
) (
    input  wire              clk,
    input  wire              reset,
    input  wire              initialize,
    input  wire              push,
    input  wire              pop,
    input  wire [DATA_W-1:0] din,
    output wire [DATA_W-1:0] dout,
    output wire              empty,
    output wire              full,
    output wire [((DEPTH <= 1) ? 1 : $clog2(DEPTH + 1))-1:0] occupancy
);
    localparam integer ADDR_W = (DEPTH <= 1) ? 1 : $clog2(DEPTH);
    localparam integer COUNT_W = (DEPTH <= 1) ? 1 : $clog2(DEPTH + 1);

    reg [ADDR_W-1:0] wr_ptr = 0;
    reg [ADDR_W-1:0] rd_ptr = 0;
    reg [COUNT_W-1:0] level = 0;
    wire [COUNT_W-1:0] visible_level = initialize ? {COUNT_W{1'b0}} : level;
    wire [ADDR_W-1:0] read_index = initialize ? {ADDR_W{1'b0}} : rd_ptr;
    wire [ADDR_W-1:0] write_index = initialize ? {ADDR_W{1'b0}} : wr_ptr;
    assign empty = (visible_level == 0);
    assign full  = (visible_level == DEPTH);
    assign occupancy = visible_level;
    wire pop_accepted = pop && !empty;
    wire push_accepted = push && (!full || pop_accepted);
    wire [ADDR_W-1:0] next_read = !pop_accepted ? read_index :
        (read_index == DEPTH - 1) ? {ADDR_W{1'b0}} : read_index + 1'b1;
    wire same_addr_bypass = push_accepted && (write_index == next_read);

    wire [DATA_W-1:0] ram_q;
    reg [DATA_W-1:0] bypass_q = 0;
    reg bypass_head = 0;

    siderix_kernel__siderix_uram_tdp #(
        .WORD_W(DATA_W),
        .ADDR_W(ADDR_W),
        .DEPTH(DEPTH),
        .READ_LATENCY(1),
        .PACK(PACK)
    ) mem (
        .clk(clk),
        .reset(reset),
        .p0_en(push_accepted),
        .p0_we(1'b1),
        .p0_be(1'b1),
        .p0_addr(write_index),
        .p0_wdata(din),
        .p0_rdata(),
        .p1_en(!same_addr_bypass),
        .p1_we(1'b0),
        .p1_be(1'b1),
        .p1_addr(next_read),
        .p1_wdata({DATA_W{1'b0}}),
        .p1_rdata(ram_q)
    );

    always @(posedge clk) begin
        if (reset) bypass_head <= 1'b0;
        else bypass_head <= same_addr_bypass;
        // bypass_head is only high on the single cycle following a colliding push,
        // so unconditional capture avoids a wide push_accepted CE fanout cone.
        bypass_q <= din;
    end
    assign dout = bypass_head ? bypass_q : ram_q;

    always @(posedge clk) begin
        if (reset) begin
            wr_ptr <= 0;
            rd_ptr <= 0;
            level  <= 0;
        end else begin
            wr_ptr <= !push_accepted ? write_index :
                (write_index == DEPTH - 1) ? {ADDR_W{1'b0}} : write_index + 1'b1;
            rd_ptr <= next_read;
            case ({push_accepted, pop_accepted})
                2'b10: level <= visible_level + 1'b1;
                2'b01: level <= visible_level - 1'b1;
                default: level <= visible_level;
            endcase
        end
    end
endmodule
