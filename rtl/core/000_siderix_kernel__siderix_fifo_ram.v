// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Siderix RAM-backed channel FIFO.
//
// The same registered show-ahead channel as `siderix_fifo` with SHOW_AHEAD=1
// and no initial tokens: pre-edge occupancy decides empty and full, a push
// becomes the visible head on the next clock. Validity qualifies the head;
// storage powers up at zero. One inferred 1W1R RAM uses the selected RAM_STYLE.
// READ_LATENCY 0 drives the head; READ_LATENCY 1 prefetches it with write bypass,
// so the head keeps the registers channel's timing exactly.

module siderix_kernel__siderix_fifo_ram #(
    parameter integer DATA_W = 32,
    parameter integer DEPTH = 512,
    parameter integer READ_LATENCY = 1,
    parameter RAM_STYLE = "block",
    parameter integer TAIL_W = 0
) (
    input  wire              clk,
    input  wire              reset,
    // Initialization empties the channel before this edge's transfers.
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

    reg [ADDR_W-1:0] wr_ptr;
    reg [ADDR_W-1:0] rd_ptr;
    reg [COUNT_W-1:0] level;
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

    wire [DATA_W-1:0] mem_dout;

    generate
        if (TAIL_W > 0 && TAIL_W < DATA_W) begin : split_mem
            localparam integer MAIN_W = DATA_W - TAIL_W;
            (* ram_style = RAM_STYLE *) reg [MAIN_W-1:0] main_mem [0:DEPTH-1];
            (* ram_style = "distributed" *) reg [TAIL_W-1:0] tail_mem [0:DEPTH-1];
            integer power_up_index;
            initial for (power_up_index = 0; power_up_index < DEPTH; power_up_index = power_up_index + 1) begin
                main_mem[power_up_index] = 0;
                tail_mem[power_up_index] = 0;
            end
            always @(posedge clk)
                // Reset clears the pointers and level, so a word stored during reset
                // is never visible; the RAM write enable carries no reset term.
                if (push_accepted) begin
                    main_mem[write_index] <= din[MAIN_W-1:0];
                    tail_mem[write_index] <= din[DATA_W-1:MAIN_W];
                end
            if (READ_LATENCY == 0) begin : combinational_read
                assign mem_dout = {tail_mem[read_index], main_mem[read_index]};
            end else begin : registered_read
                reg [MAIN_W-1:0] main_q = 0;
                reg [TAIL_W-1:0] tail_q = 0;
                always @(posedge clk) begin
                    main_q <= main_mem[next_read];
                    tail_q <= tail_mem[next_read];
                end
                assign mem_dout = {tail_q, main_q};
            end
        end else begin : unified_mem
            (* ram_style = RAM_STYLE *) reg [DATA_W-1:0] mem [0:DEPTH-1];
            integer power_up_index;
            initial for (power_up_index = 0; power_up_index < DEPTH; power_up_index = power_up_index + 1) mem[power_up_index] = 0;
            always @(posedge clk)
                // Reset clears the pointers and level, so a word stored during reset
                // is never visible; the RAM write enable carries no reset term.
                if (push_accepted) mem[write_index] <= din;
            if (READ_LATENCY == 0) begin : combinational_read
                assign mem_dout = mem[read_index];
            end else begin : registered_read
                reg [DATA_W-1:0] ram_q = 0;
                always @(posedge clk) ram_q <= mem[next_read];
                assign mem_dout = ram_q;
            end
        end

        if (READ_LATENCY == 0) begin : combinational_head
            assign dout = mem_dout;
        end else begin : prefetched_head
            reg [DATA_W-1:0] bypass_q = 0;
            reg bypass_head = 0;
            // The head after this edge is the word this edge writes exactly
            // when the write lands at the next read index.
            always @(posedge clk) begin
                if (reset) bypass_head <= 1'b0;
                else bypass_head <= push_accepted && (write_index == next_read);
                // bypass_head is only high on the single cycle following a colliding push,
                // so unconditional capture avoids a wide push_accepted CE fanout cone.
                bypass_q <= din;
            end
            assign dout = bypass_head ? bypass_q : mem_dout;
        end
    endgenerate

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
