// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Siderix FIFO primitive.
//
// Synchronous depth-N FIFO with separate push / pop strobes.
// The authored surrounding transfer program only pushes when space exists
// and only pops when data exists. Readiness uses pre-edge occupancy.
//
// dout is registered: when `pop` rises, the next cycle's dout
// reflects the popped entry. SHOW_AHEAD exposes the existing head instead,
// for a registered, non-bypassing channel. Neither mode has an input register.

module siderix_kernel__siderix_fifo #(
    parameter integer DATA_W = 32,
    parameter integer DEPTH  = 4,
    parameter integer SHOW_AHEAD = 0,
    parameter STORAGE_STYLE = "auto",
    parameter integer INITIAL_COUNT = 0,
    parameter [DATA_W*DEPTH-1:0] INIT_WORDS = {DATA_W*DEPTH{1'b0}}
) (
    input  wire              clk,
    input  wire              reset,
    // Used only by SHOW_AHEAD channels. Initialization precedes transfers on
    // the same edge, so a composition starts without a hidden setup clock.
    input  wire              initialize,
    input  wire              push,
    input  wire              pop,
    input  wire [DATA_W-1:0] din,
    output reg  [DATA_W-1:0] dout,
    output wire              empty,
    output wire              full,
    output wire [((DEPTH <= 1) ? 1 : $clog2(DEPTH + 1))-1:0] occupancy
);
    // Address width: ceil_log2(DEPTH), min 1.
    localparam integer ADDR_W = (DEPTH <= 1) ? 1 : $clog2(DEPTH);
    localparam integer COUNT_W = (DEPTH <= 1) ? 1 : $clog2(DEPTH + 1);

    generate
        if (SHOW_AHEAD != 0 && INITIAL_COUNT == 0 && DEPTH == 2) begin : skid2
            // Compact 2-slot shift/skid FIFO: head_q drives dout directly with
            // zero combinational read mux and zero pointer registers.
            reg [DATA_W-1:0] head_q = {DATA_W{1'b0}};
            reg [DATA_W-1:0] skid_q = {DATA_W{1'b0}};
            reg [1:0] skid_level = 2'd0;
            wire [1:0] vis_level = initialize ? 2'd0 : skid_level;
            assign empty = (vis_level == 2'd0);
            assign full  = (vis_level == 2'd2);
            assign occupancy = vis_level;
            wire pop_ok  = pop && !empty;
            wire push_ok = push && (!full || pop_ok);
            initial dout = {DATA_W{1'b0}};
            always @* dout = initialize ? {DATA_W{1'b0}} : head_q;
            always @(posedge clk) begin
                if (reset) begin
                    skid_level <= 2'd0;
                end else begin
                    case ({push_ok, pop_ok})
                        2'b10: begin
                            if (vis_level == 2'd0) head_q <= din;
                            else skid_q <= din;
                            skid_level <= vis_level + 2'd1;
                        end
                        2'b01: begin
                            if (vis_level == 2'd2) head_q <= skid_q;
                            skid_level <= vis_level - 2'd1;
                        end
                        2'b11: begin
                            if (vis_level == 2'd1) head_q <= din;
                            else begin
                                head_q <= skid_q;
                                skid_q <= din;
                            end
                            skid_level <= vis_level;
                        end
                        default: skid_level <= vis_level;
                    endcase
                end
            end
        end else begin : generic_fifo
            (* ram_style = STORAGE_STYLE *) reg [DATA_W-1:0] mem [0:DEPTH-1];
            reg [ADDR_W-1:0] wr_ptr;
            reg [ADDR_W-1:0] rd_ptr;
            reg [COUNT_W-1:0] level;
            integer init_index, power_up_index;
            initial for (power_up_index = 0; power_up_index < DEPTH; power_up_index = power_up_index + 1) mem[power_up_index] = 0;
            wire init_channel = (SHOW_AHEAD != 0) && initialize;
            wire [COUNT_W-1:0] visible_level = init_channel ? INITIAL_COUNT : level;
            wire [ADDR_W-1:0] read_index = init_channel ? 0 : rd_ptr;
            wire [ADDR_W-1:0] write_index = init_channel ?
                ((INITIAL_COUNT == DEPTH) ? 0 : INITIAL_COUNT) : wr_ptr;

            assign empty = (visible_level == 0);
            assign full  = (visible_level == DEPTH);
            assign occupancy = visible_level;
            wire pop_accepted = pop && !empty;
            wire push_accepted = push && (!full || pop_accepted);

            if (SHOW_AHEAD) begin : head_output
                always @* dout = init_channel ? INIT_WORDS[0 +: DATA_W] : mem[read_index];
            end else begin : pop_output
                always @(posedge clk) begin
                    if (reset) dout <= {DATA_W{1'b0}};
                    else if (pop && !empty) dout <= mem[rd_ptr];
                end
            end

            // Reset sets the pointers and level, so a word stored during reset outside
            // the initial tokens is never visible; only those tokens take reset priority.
            always @(posedge clk) begin
                if (reset || init_channel)
                    for (init_index = 0; init_index < INITIAL_COUNT; init_index = init_index + 1)
                        mem[init_index] <= INIT_WORDS[init_index*DATA_W +: DATA_W];
                if (push_accepted && !(reset && write_index < INITIAL_COUNT))
                    mem[write_index] <= din;
            end

            always @(posedge clk) begin
                if (reset) begin
                    wr_ptr <= (INITIAL_COUNT == DEPTH) ? 0 : INITIAL_COUNT;
                    rd_ptr <= 0;
                    level  <= INITIAL_COUNT;
                end else begin
                    if (init_channel) begin
                        wr_ptr <= (INITIAL_COUNT == DEPTH) ? 0 : INITIAL_COUNT;
                        rd_ptr <= 0;
                    end
                    if (push_accepted)
                        wr_ptr <= (write_index == DEPTH - 1) ? 0 : write_index + 1;
                    if (pop_accepted) begin
                        rd_ptr <= (read_index == DEPTH - 1) ? 0 : read_index + 1;
                    end
                    case ({push_accepted, pop_accepted})
                        2'b10: level <= visible_level + 1;
                        2'b01: level <= visible_level - 1;
                        default: level <= visible_level;
                    endcase
                end
            end
        end
    endgenerate
endmodule
