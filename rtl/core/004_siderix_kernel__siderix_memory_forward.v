// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Compiler-authored ordered selectors or balanced priority, per read site.
module siderix_kernel__siderix_memory_forward #(
    parameter integer WORD_W = 32, ADDR_W = 1, PORTS = 1, READER = 0,
    parameter integer WRITE_GRANULE_W = WORD_W,
    parameter integer WRITE_LANES = (WORD_W + WRITE_GRANULE_W - 1) / WRITE_GRANULE_W,
    parameter integer PAIRS = 0, NODES = 0, ROOT = PAIRS,
    parameter [((NODES > 0) ? NODES : 1)-1:0] BALANCED = 0,
    parameter [((PAIRS > 0) ? PAIRS*32 : 1)-1:0] WRITERS = 0, READERS = 0,
    parameter [((PAIRS > 0) ? PAIRS : 1)-1:0] SAME_WORD = 0,
    parameter [((NODES > 0) ? NODES*32 : 1)-1:0] OLDER = 0, NEWER = 0
) (
    input wire [WORD_W-1:0] stored_word,
    input wire [PORTS-1:0] en,
    input wire [PORTS*ADDR_W-1:0] addr,
    input wire [PORTS*WRITE_LANES-1:0] be,
    input wire [PORTS*WORD_W-1:0] wdata,
    output wire [WORD_W-1:0] word
);
    localparam integer MASK_LEAVES = ROOT > PAIRS ? BALANCED[ROOT-PAIRS-1] : 0;
    wire [WRITE_LANES-1:0] matched [0:PAIRS+NODES];
    wire [WORD_W-1:0] data [0:PAIRS+NODES];
    assign matched[PAIRS] = 0;
    assign data[PAIRS] = stored_word;
    generate for (genvar p = 0; p < PAIRS; p = p + 1) begin : gen_match
        localparam integer WRITER = WRITERS[p*32 +: 32];
        wire hit = READERS[p*32 +: 32] == READER && en[WRITER] &&
            (SAME_WORD[p] || addr[WRITER*ADDR_W +: ADDR_W] == addr[READER*ADDR_W +: ADDR_W]);
        assign matched[p] = {WRITE_LANES{hit}} & be[WRITER*WRITE_LANES +: WRITE_LANES];
        for (genvar b = 0; b < WORD_W; b = b + 1) begin : gen_data
            assign data[p][b] = wdata[WRITER*WORD_W+b] & (!MASK_LEAVES || matched[p][b/WRITE_GRANULE_W]);
        end
    end
    for (genvar n = 0; n < NODES; n = n + 1) begin : gen_priority
        localparam integer O = OLDER[n*32 +: 32], N = NEWER[n*32 +: 32];
        assign matched[PAIRS+1+n] = matched[O] | matched[N];
        for (genvar b = 0; b < WORD_W; b = b + 1) begin : gen_data
            assign data[PAIRS+1+n][b] = BALANCED[n]
                ? data[N][b] | (data[O][b] & ~matched[N][b/WRITE_GRANULE_W])
                : (matched[N][b/WRITE_GRANULE_W] ? data[N][b] : data[O][b]);
        end
    end endgenerate
    assign word = data[ROOT];
endmodule
