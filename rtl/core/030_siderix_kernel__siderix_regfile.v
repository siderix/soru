// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_regfile #(
    parameter integer WORD_W = 32,
    parameter integer ADDR_W = 1,
    parameter integer DEPTH = 1,
    parameter integer PORTS = 1,
    parameter integer READ_LATENCY = 0,
    parameter integer FORWARD_NODES = 0,
    parameter [((FORWARD_NODES > 0) ? FORWARD_NODES : 1)-1:0] FORWARD_BALANCED = 0,
    parameter [((FORWARD_NODES > 0) ? FORWARD_NODES*32 : 1)-1:0] FORWARD_OLDER = 0, FORWARD_NEWER = 0,
    parameter [PORTS*32-1:0] FORWARD_ROOTS = 0,
    parameter integer FORWARD_PAIRS = 0,
    parameter [((FORWARD_PAIRS > 0) ? FORWARD_PAIRS*32 : 1)-1:0] FORWARD_WRITERS = 0,
    parameter [((FORWARD_PAIRS > 0) ? FORWARD_PAIRS*32 : 1)-1:0] FORWARD_READERS = 0,
    parameter [((FORWARD_PAIRS > 0) ? FORWARD_PAIRS : 1)-1:0] FORWARD_SAME_WORD = 0,
    parameter integer WRITE_PRIORITIES = 0,
    parameter [((WRITE_PRIORITIES > 0) ? WRITE_PRIORITIES*32 : 1)-1:0] PRIORITY_BEFORE = 0,
    parameter [((WRITE_PRIORITIES > 0) ? WRITE_PRIORITIES*32 : 1)-1:0] PRIORITY_AFTER = 0,
    parameter [((WRITE_PRIORITIES > 0) ? WRITE_PRIORITIES : 1)-1:0] PRIORITY_SAME_WORD = 0,
    parameter integer WRITE_GRANULE_W = WORD_W,
    parameter integer WRITE_LANES = (WORD_W + WRITE_GRANULE_W - 1) / WRITE_GRANULE_W,
    parameter integer READ_ONLY = 0,
    // Packed compiler-authored edges. A FULL port explicitly reaches all rows;
    // otherwise OFFSETS[p..p+1] indexes that port's constant ROWS connections.
    parameter [PORTS-1:0] READ_FULL = {PORTS{1'b1}},
    parameter [PORTS-1:0] WRITE_FULL = {PORTS{1'b1}},
    parameter integer READ_CONNECTIONS = 0,
    parameter integer WRITE_CONNECTIONS = 0,
    parameter [(PORTS+1)*32-1:0] READ_OFFSETS = 0,
    parameter [(PORTS+1)*32-1:0] WRITE_OFFSETS = 0,
    parameter [((READ_CONNECTIONS > 0) ? READ_CONNECTIONS*ADDR_W : 1)-1:0] READ_ROWS = 0,
    parameter [((WRITE_CONNECTIONS > 0) ? WRITE_CONNECTIONS*ADDR_W : 1)-1:0] WRITE_ROWS = 0,
    parameter integer INIT_ENABLE = 0,
    parameter [((INIT_ENABLE != 0) ? (DEPTH*WORD_W) : 1)-1:0] INIT_WORDS = 1'b0
) (
    input  wire                         clk,
    input  wire                         reset,
    input  wire [PORTS-1:0]             en,
    input  wire [PORTS-1:0]             we,
    input  wire [PORTS*ADDR_W-1:0]      addr,
    input  wire [PORTS*ADDR_W-1:0]      read_index,
    input  wire [PORTS*WRITE_LANES-1:0] be,
    input  wire [PORTS*WORD_W-1:0]      wdata,
    output wire [PORTS*WORD_W-1:0]      rdata
);
    (* ram_style = "registers" *) reg [WORD_W-1:0] mem [0:DEPTH-1];
    localparam [DEPTH*WORD_W-1:0] INITIAL_WORDS =
        (INIT_ENABLE != 0) ? INIT_WORDS : {DEPTH*WORD_W{1'b0}};
    function automatic [WORD_W-1:0] initial_word(input integer row);
        initial_word = INITIAL_WORDS[row*WORD_W +: WORD_W];
    endfunction
    integer port_i, other_i;
    reg [PORTS*WRITE_LANES-1:0] commit_be;
    integer pair_p, before_p, after_p;
    always @* begin
        commit_be = be;
        for (pair_p = 0; pair_p < WRITE_PRIORITIES; pair_p = pair_p + 1) begin
            before_p = PRIORITY_BEFORE[pair_p*32 +: 32];
            after_p = PRIORITY_AFTER[pair_p*32 +: 32];
            if (en[after_p] && we[after_p] &&
                (PRIORITY_SAME_WORD[pair_p] || addr[before_p*ADDR_W +: ADDR_W] == addr[after_p*ADDR_W +: ADDR_W]))
                commit_be[before_p*WRITE_LANES +: WRITE_LANES] =
                    commit_be[before_p*WRITE_LANES +: WRITE_LANES] & ~be[after_p*WRITE_LANES +: WRITE_LANES];
        end
    end

    // Transpose the authored port-to-row edges at elaboration time.
    function automatic [PORTS-1:0] row_writers(input integer row);
        integer p, e;
        begin
            row_writers = WRITE_FULL;
            for (p = 0; p < PORTS; p = p + 1)
                for (e = WRITE_OFFSETS[p*32 +: 32];
                     e < WRITE_OFFSETS[(p+1)*32 +: 32]; e = e + 1)
                    if (WRITE_ROWS[e*ADDR_W +: ADDR_W] == row)
                        row_writers[p] = 1'b1;
        end
    endfunction
    function automatic integer first_writer(input [PORTS-1:0] writers);
        integer p;
        begin
            first_writer = -1;
            for (p = PORTS-1; p >= 0; p = p - 1)
                if (writers[p]) first_writer = p;
        end
    endfunction

    genvar row_g, lane_g, writer_g;
    generate if (!READ_ONLY) begin : gen_storage
        for (row_g = 0; row_g < DEPTH; row_g = row_g + 1) begin : gen_row
            localparam [PORTS-1:0] WRITERS = row_writers(row_g);
            localparam integer FIRST = first_writer(WRITERS);
            localparam [WORD_W-1:0] INITIAL = initial_word(row_g);
            for (lane_g = 0; lane_g < WRITE_LANES; lane_g = lane_g + 1) begin : gen_lane
                localparam integer LOW = lane_g*WRITE_GRANULE_W;
                localparam integer WIDTH = (WORD_W-LOW < WRITE_GRANULE_W) ? WORD_W-LOW : WRITE_GRANULE_W;
                initial mem[row_g][LOW +: WIDTH] = INITIAL[LOW +: WIDTH];
                if (FIRST >= 0) begin : gen_write
                    wire [PORTS-1:0] enabled;
                    for (writer_g = 0; writer_g < PORTS; writer_g = writer_g + 1) begin : gen_writer
                        if (WRITERS[writer_g]) begin : gen_connected
                            localparam integer FIXED = !WRITE_FULL[writer_g] &&
                                WRITE_OFFSETS[(writer_g+1)*32 +: 32] - WRITE_OFFSETS[writer_g*32 +: 32] == 1;
                            assign enabled[writer_g] = en[writer_g] && we[writer_g] &&
                                commit_be[writer_g*WRITE_LANES + lane_g] &&
                                (FIXED || addr[writer_g*ADDR_W +: ADDR_W] == row_g);
                        end else begin : gen_disconnected
                            assign enabled[writer_g] = 1'b0;
                        end
                    end
                    reg [WIDTH-1:0] data;
                    integer p;
                    always @* begin
                        // CE ignores D while idle; a singleton is a direct wire.
                        data = wdata[FIRST*WORD_W + LOW +: WIDTH];
                        for (p = FIRST+1; p < PORTS; p = p + 1)
                            if (WRITERS[p] && enabled[p]) data = wdata[p*WORD_W + LOW +: WIDTH];
                    end
                    always @(posedge clk)
                        if (reset) mem[row_g][LOW +: WIDTH] <= INITIAL[LOW +: WIDTH];
                        else if (|enabled) mem[row_g][LOW +: WIDTH] <= data;
                end
            end
        end
    end endgenerate

    always @(posedge clk) begin
        if (!reset) begin
            for (port_i = 0; port_i < PORTS; port_i = port_i + 1) begin
`ifndef SYNTHESIS
                if (en[port_i] && addr[port_i*ADDR_W +: ADDR_W] >= DEPTH)
                    $fatal(1, "siderix_regfile: port %0d addr %0d out of range for DEPTH=%0d",
                           port_i, addr[port_i*ADDR_W +: ADDR_W], DEPTH);
                for (other_i = 0; other_i < port_i; other_i = other_i + 1)
                    if (en[port_i] && we[port_i] && en[other_i] && we[other_i] &&
                        addr[port_i*ADDR_W +: ADDR_W] == addr[other_i*ADDR_W +: ADDR_W] &&
                        |(commit_be[port_i*WRITE_LANES +: WRITE_LANES] & commit_be[other_i*WRITE_LANES +: WRITE_LANES]))
                        $fatal(1, "siderix_regfile: ports %0d and %0d write one word", other_i, port_i);
`endif
            end
        end
    end

    genvar port_g;
    generate for (port_g = 0; port_g < PORTS; port_g = port_g + 1) begin : gen_port
        localparam integer FIRST = READ_OFFSETS[port_g*32 +: 32];
        localparam integer LIMIT = READ_OFFSETS[(port_g+1)*32 +: 32];
        wire [WORD_W-1:0] stored_word;
        wire [WORD_W-1:0] word;
        if (READ_FULL[port_g]) begin : gen_full
            assign stored_word = (READ_ONLY ? initial_word(addr[port_g*ADDR_W +: ADDR_W]) : mem[addr[port_g*ADDR_W +: ADDR_W]]);
        end else if (LIMIT == FIRST) begin : gen_none
            assign stored_word = {WORD_W{1'b0}};
        end else if (LIMIT == FIRST + 1) begin : gen_fixed
            assign stored_word = (READ_ONLY ? initial_word(READ_ROWS[FIRST*ADDR_W +: ADDR_W]) : mem[READ_ROWS[FIRST*ADDR_W +: ADDR_W]]);
        end else begin : gen_indexed
            localparam integer CONNECTIONS = LIMIT - FIRST;
            localparam integer INDEX_W = $clog2(CONNECTIONS);
            wire [WORD_W-1:0] slot [0:CONNECTIONS-1];
            genvar slot_g;
            for (slot_g = 0; slot_g < CONNECTIONS; slot_g = slot_g + 1) begin : gen_slot
                localparam integer ROW = READ_ROWS[(FIRST+slot_g)*ADDR_W +: ADDR_W];
                assign slot[slot_g] = READ_ONLY ? initial_word(ROW) : mem[ROW];
            end
            assign stored_word = slot[read_index[port_g*ADDR_W +: INDEX_W]];
        end
        siderix_kernel__siderix_memory_forward #(.WORD_W(WORD_W), .ADDR_W(ADDR_W), .PORTS(PORTS),
            .WRITE_GRANULE_W(WRITE_GRANULE_W), .READER(port_g),
            .PAIRS(FORWARD_PAIRS), .WRITERS(FORWARD_WRITERS),
            .READERS(FORWARD_READERS), .SAME_WORD(FORWARD_SAME_WORD),
            .NODES(FORWARD_NODES), .OLDER(FORWARD_OLDER), .NEWER(FORWARD_NEWER), .BALANCED(FORWARD_BALANCED),
            .ROOT(FORWARD_ROOTS[port_g*32 +: 32])) bypass (
            .stored_word(stored_word), .en(en & we), .addr(addr), .be(be),
            .wdata(wdata), .word(word));
        if (READ_LATENCY == 0 || (!READ_FULL[port_g] && LIMIT == FIRST)) begin : gen_read_comb
            assign rdata[port_g*WORD_W +: WORD_W] = word;
        end else begin : gen_read_registered
            reg [WORD_W-1:0] pipe [0:READ_LATENCY-1];
            integer stage;
            always @(posedge clk) begin
                if (reset)
                    for (stage = 0; stage < READ_LATENCY; stage = stage + 1)
                        pipe[stage] <= {WORD_W{1'b0}};
                else begin
                    if (en[port_g] && !we[port_g]) pipe[0] <= word;
                    for (stage = 1; stage < READ_LATENCY; stage = stage + 1)
                        pipe[stage] <= pipe[stage-1];
                end
            end
            assign rdata[port_g*WORD_W +: WORD_W] = pipe[READ_LATENCY-1];
        end
    end endgenerate
endmodule
