// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_ram_sdp #(
    parameter integer WORD_W = 36,
    parameter integer ADDR_W = 9,
    parameter integer DEPTH = 512,
    parameter integer READ_LATENCY = 1,
    parameter RAM_STYLE = "block",
    parameter integer FORWARD_NODES = 0,
    parameter [((FORWARD_NODES > 0) ? FORWARD_NODES : 1)-1:0] FORWARD_BALANCED = 0,
    parameter [((FORWARD_NODES > 0) ? FORWARD_NODES*32 : 1)-1:0] FORWARD_OLDER = 0, FORWARD_NEWER = 0,
    parameter [2*32-1:0] FORWARD_ROOTS = 0,
    parameter integer FORWARD_PAIRS = 0,
    parameter [((FORWARD_PAIRS > 0) ? FORWARD_PAIRS*32 : 1)-1:0] FORWARD_WRITERS = 0, FORWARD_READERS = 0,
    parameter [((FORWARD_PAIRS > 0) ? FORWARD_PAIRS : 1)-1:0] FORWARD_SAME_WORD = 0,
    parameter integer WRITE_GRANULE_W = WORD_W,
    parameter integer WRITE_LANES = (WORD_W + WRITE_GRANULE_W - 1) / WRITE_GRANULE_W,
    parameter integer CLEAR_ON_RESET = 0,
    parameter integer READ_ONLY = 0,
    parameter integer INIT_ENABLE = 0,
    parameter [((INIT_ENABLE != 0) ? (DEPTH*WORD_W) : 1)-1:0] INIT_WORDS = 1'b0
) (
    input wire clk, input wire reset,
    input wire w_en, input wire [ADDR_W-1:0] w_addr,
    input wire [WORD_W-1:0] w_data,
    input wire [WRITE_LANES-1:0] w_be,
    input wire r_en, input wire [ADDR_W-1:0] r_addr,
    output wire [WORD_W-1:0] r_data, r_data_native
);
    (* ram_style = RAM_STYLE, rom_style = RAM_STYLE *) reg [WORD_W-1:0] mem [0:DEPTH-1];
    integer i;

    initial if (INIT_ENABLE != 0)
        for (i = 0; i < DEPTH; i = i + 1)
            mem[i] = INIT_WORDS[(i*WORD_W) +: WORD_W];

    // Resetting a scalar is a command through the same single write port.
    wire clear_word = reset && (CLEAR_ON_RESET != 0);
    wire [ADDR_W-1:0] write_address = clear_word ? {ADDR_W{1'b0}} : w_addr;
    wire [WORD_W-1:0] write_data = clear_word
        ? (INIT_ENABLE != 0 ? INIT_WORDS[0 +: WORD_W] : {WORD_W{1'b0}}) : w_data;
    generate for (genvar lane = 0; lane < WRITE_LANES; lane = lane + 1) begin : gen_write_lane
        localparam integer LO = lane * WRITE_GRANULE_W;
        localparam integer W = (LO + WRITE_GRANULE_W <= WORD_W) ? WRITE_GRANULE_W : WORD_W - LO;
        if (!READ_ONLY) always @(posedge clk)
            if (clear_word || (!reset && w_en && w_be[lane]))
                mem[write_address][LO +: W] <= write_data[LO +: W];
    end endgenerate

    wire [WORD_W-1:0] read_word;
    siderix_kernel__siderix_memory_forward #(.WORD_W(WORD_W), .ADDR_W(ADDR_W), .PORTS(2), .READER(1),
        .WRITE_GRANULE_W(WRITE_GRANULE_W), .PAIRS(FORWARD_PAIRS),
        .WRITERS(FORWARD_WRITERS), .READERS(FORWARD_READERS), .SAME_WORD(FORWARD_SAME_WORD),
        .NODES(FORWARD_NODES), .OLDER(FORWARD_OLDER), .NEWER(FORWARD_NEWER), .BALANCED(FORWARD_BALANCED),
        .ROOT(FORWARD_ROOTS[32 +: 32])) bypass (
        .stored_word(mem[r_addr]), .en({1'b0, w_en & !reset}), .addr({r_addr, w_addr}),
        .be({{WRITE_LANES{1'b0}}, w_be}), .wdata({{WORD_W{1'b0}}, w_data}), .word(read_word));
    generate
        if (READ_LATENCY == 0) begin : gen_read_async
            assign r_data = read_word;
            assign r_data_native = mem[r_addr];
        end else begin : gen_read_registered
            reg [WORD_W-1:0] r_pipe [0:READ_LATENCY-1];
            integer p;
            always @(posedge clk) begin
                if (reset)
                    for (p = 0; p < READ_LATENCY; p = p + 1)
                        r_pipe[p] <= {WORD_W{1'b0}};
                else begin
                    if (r_en) r_pipe[0] <= read_word;
                    for (p = 1; p < READ_LATENCY; p = p + 1)
                        r_pipe[p] <= r_pipe[p-1];
                end
            end
            assign r_data = r_pipe[READ_LATENCY-1];
            assign r_data_native = r_data;
        end
    endgenerate
endmodule
