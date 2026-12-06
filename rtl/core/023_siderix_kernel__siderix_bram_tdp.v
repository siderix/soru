// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// True-dual-port BRAM template for Vivado inference.
//
// This mirrors the production stem BRAM contract: synchronous read,
// symmetric read/write ports, and block-RAM inference through
// `(* ram_style = "block" *)`. Kernel ports write complete words; external
// BRAM windows retain byte write enables. WRITE_GRANULE_W projects that
// explicit port contract without widening the stored payload.
module siderix_kernel__siderix_bram_tdp #(
    parameter integer WORD_W = 32,
    parameter integer ADDR_W = 8,
    parameter integer DEPTH = 256,
    parameter integer READ_LATENCY = 1,
    parameter integer USE_XPM = 0,
    parameter WRITE_MODE_A = "no_change",
    parameter WRITE_MODE_B = "no_change",
    parameter integer WRITE_GRANULE_W = 8,
    parameter integer WRITE_LANES = (WORD_W + WRITE_GRANULE_W - 1) / WRITE_GRANULE_W,
    parameter integer CLEAR_ON_RESET = 0,
    parameter integer READ_ONLY = 0,
    parameter integer INIT_ENABLE = 0,
    parameter [((INIT_ENABLE != 0) ? (DEPTH*WORD_W) : 1)-1:0] INIT_WORDS = 1'b0
) (
    input  wire                     clk,
    input  wire                     reset,
    input  wire                     p0_en,
    input  wire                     p0_we,
    input  wire [ADDR_W-1:0]        p0_addr,
    input  wire [WRITE_LANES-1:0]    p0_be,
    input  wire [WORD_W-1:0]        p0_wdata,
    output wire [WORD_W-1:0]        p0_rdata,
    input  wire                     p1_en,
    input  wire                     p1_we,
    input  wire [ADDR_W-1:0]        p1_addr,
    input  wire [WRITE_LANES-1:0]    p1_be,
    input  wire [WORD_W-1:0]        p1_wdata,
    output wire [WORD_W-1:0]        p1_rdata
);
    localparam integer LOGICAL_DEPTH = (DEPTH < 1) ? 1 : DEPTH;
    localparam integer PHYS_DEPTH = (LOGICAL_DEPTH < 2) ? 2 : LOGICAL_DEPTH;
    localparam integer RD_LAT = (READ_LATENCY < 1) ? 1 : READ_LATENCY;
    localparam integer RD_EXTRA = (RD_LAT > 1) ? (RD_LAT - 1) : 0;

    generate
        if (LOGICAL_DEPTH <= 1) begin : gen_scalar_bank
            // Vivado cannot infer a legal true-dual-port BRAM from a
            // one-word array. Keep the Xilinx synchronous-read contract,
            // but materialize the degenerate bank as one scalar word
            // inside this Xilinx template instead of falling back to the
            // generic async 1RW test RAM.
            (* DONT_TOUCH = "true" *) reg [WORD_W-1:0] mem0;

            reg [WORD_W-1:0] p0_do_s0;
            reg [WORD_W-1:0] p1_do_s0;

            wire [WRITE_LANES-1:0] p0_we_vec = p0_we ? p0_be : {WRITE_LANES{1'b0}};
            wire [WRITE_LANES-1:0] p1_we_vec = p1_we ? p1_be : {WRITE_LANES{1'b0}};

            integer bit_i;

            initial begin
                if (INIT_ENABLE != 0)
                    mem0 = INIT_WORDS[0 +: WORD_W];
                else
                    mem0 = {WORD_W{1'b0}};
            end

            always @(posedge clk) begin
                if (reset) begin
                    if (!READ_ONLY && CLEAR_ON_RESET != 0) begin
                        if (INIT_ENABLE != 0)
                            mem0 <= INIT_WORDS[0 +: WORD_W];
                        else
                            mem0 <= {WORD_W{1'b0}};
                    end
                    p0_do_s0 <= {WORD_W{1'b0}};
                    p1_do_s0 <= {WORD_W{1'b0}};
                end else begin
`ifndef SYNTHESIS
                    if (p0_en && p0_addr >= LOGICAL_DEPTH)
                        $fatal(1, "siderix_bram_tdp: p0_addr %0d out of range for DEPTH=%0d", p0_addr, DEPTH);
                    if (p1_en && p1_addr >= LOGICAL_DEPTH)
                        $fatal(1, "siderix_bram_tdp: p1_addr %0d out of range for DEPTH=%0d", p1_addr, DEPTH);
                    if (p0_en && p0_we && p1_en && p1_we)
                        $fatal(1, "siderix_bram_tdp: simultaneous writes to a one-word TDP bank are undefined");
`endif

                    if (p0_en && ((WRITE_MODE_A == "read_first") || ~|p0_we_vec)) begin
                        p0_do_s0 <= mem0;
                    end
                    if (p1_en && ((WRITE_MODE_B == "read_first") || ~|p1_we_vec)) begin
                        p1_do_s0 <= mem0;
                    end

                    for (bit_i = 0; bit_i < WORD_W; bit_i = bit_i + 1) begin
                        if (!READ_ONLY && p0_en && p0_we && p0_be[bit_i / WRITE_GRANULE_W])
                            mem0[bit_i] <= p0_wdata[bit_i];
                        if (!READ_ONLY && p1_en && p1_we && p1_be[bit_i / WRITE_GRANULE_W])
                            mem0[bit_i] <= p1_wdata[bit_i];
                    end
                end
            end

            if (RD_LAT <= 1) begin : gen_scalar_rd_lat1
                assign p0_rdata = p0_do_s0;
                assign p1_rdata = p1_do_s0;
            end else begin : gen_scalar_rd_latN
                reg [WORD_W-1:0] p0_do_pipe [0:RD_EXTRA-1];
                reg [WORD_W-1:0] p1_do_pipe [0:RD_EXTRA-1];
                integer pipe_i;

                always @(posedge clk) begin
                    if (reset) begin
                        for (pipe_i = 0; pipe_i < RD_EXTRA; pipe_i = pipe_i + 1) begin
                            p0_do_pipe[pipe_i] <= {WORD_W{1'b0}};
                            p1_do_pipe[pipe_i] <= {WORD_W{1'b0}};
                        end
                    end else begin
                        p0_do_pipe[0] <= p0_do_s0;
                        p1_do_pipe[0] <= p1_do_s0;
                        for (pipe_i = RD_EXTRA - 1; pipe_i > 0; pipe_i = pipe_i - 1) begin
                            p0_do_pipe[pipe_i] <= p0_do_pipe[pipe_i - 1];
                            p1_do_pipe[pipe_i] <= p1_do_pipe[pipe_i - 1];
                        end
                    end
                end

                assign p0_rdata = p0_do_pipe[RD_EXTRA - 1];
                assign p1_rdata = p1_do_pipe[RD_EXTRA - 1];
            end
        end else begin : gen_tdp_bank
`ifdef SYNTHESIS
        // Native memory construction selected the circuit and collision mode.
        // One reset contract with the model below: a port in reset neither
        // reads nor writes; the reset pins clear only the output stage.
        if (USE_XPM != 0) begin : gen_xpm_tdp
            (* DONT_TOUCH = "true" *) xpm_memory_tdpram #(
                .MEMORY_SIZE(LOGICAL_DEPTH * WORD_W),
                .MEMORY_PRIMITIVE("block"),
                .CLOCKING_MODE("common_clock"),
                .MEMORY_INIT_FILE("none"),
                .MEMORY_INIT_PARAM("0"),
                .USE_MEM_INIT(1),
                .RAM_DECOMP("area"),
                .WRITE_DATA_WIDTH_A(WORD_W),
                .READ_DATA_WIDTH_A(WORD_W),
                .BYTE_WRITE_WIDTH_A(WRITE_GRANULE_W),
                .ADDR_WIDTH_A(ADDR_W),
                .READ_RESET_VALUE_A("0"),
                .READ_LATENCY_A(RD_LAT),
                .WRITE_MODE_A(WRITE_MODE_A),
                .RST_MODE_A("SYNC"),
                .WRITE_DATA_WIDTH_B(WORD_W),
                .READ_DATA_WIDTH_B(WORD_W),
                .BYTE_WRITE_WIDTH_B(WRITE_GRANULE_W),
                .ADDR_WIDTH_B(ADDR_W),
                .READ_RESET_VALUE_B("0"),
                .READ_LATENCY_B(RD_LAT),
                .WRITE_MODE_B(WRITE_MODE_B),
                .RST_MODE_B("SYNC")
            ) xpm_tdp (
                .sleep(1'b0),
                .clka(clk), .rsta(reset), .ena(p0_en && !reset), .regcea(1'b1),
                .wea((p0_we && !reset) ? p0_be : {WRITE_LANES{1'b0}}),
                .addra(p0_addr), .dina(p0_wdata),
                .injectsbiterra(1'b0), .injectdbiterra(1'b0),
                .douta(p0_rdata), .sbiterra(), .dbiterra(),
                .clkb(clk), .rstb(reset), .enb(p1_en && !reset), .regceb(1'b1),
                .web((p1_we && !reset) ? p1_be : {WRITE_LANES{1'b0}}),
                .addrb(p1_addr), .dinb(p1_wdata),
                .injectsbiterrb(1'b0), .injectdbiterrb(1'b0),
                .doutb(p1_rdata), .sbiterrb(), .dbiterrb()
            );
        end else begin : gen_inferred_tdp
`endif
    // Vivado infers block RAM for non-degenerate true-dual-port banks.
    (* ram_style = "block", rom_style = "block", DONT_TOUCH = "true" *) reg [WORD_W-1:0] mem [0:PHYS_DEPTH-1];

    reg [WORD_W-1:0] p0_do_s0;
    reg [WORD_W-1:0] p1_do_s0;

    wire [WRITE_LANES-1:0] p0_we_vec = p0_we ? p0_be : {WRITE_LANES{1'b0}};
    wire [WRITE_LANES-1:0] p1_we_vec = p1_we ? p1_be : {WRITE_LANES{1'b0}};

    // Elaborating one constant slice per word avoids a quadratic dynamic
    // part-select through a large INIT_WORDS vector in event simulators.  The
    // generated assignments remain the single INIT_WORDS-backed contents used
    // by simulation and FPGA memory initialization.
    if ((INIT_ENABLE != 0) || (CLEAR_ON_RESET != 0)) begin : gen_initial_contents
        genvar init_i;
        for (init_i = 0; init_i < PHYS_DEPTH; init_i = init_i + 1) begin : gen_init_word
            initial begin
                if ((INIT_ENABLE != 0) && (init_i < LOGICAL_DEPTH))
                    mem[init_i] = INIT_WORDS[(init_i*WORD_W) +: WORD_W];
                else
                    mem[init_i] = {WORD_W{1'b0}};
            end
        end
    end

        if (!READ_ONLY && CLEAR_ON_RESET != 0) begin : gen_resettable_write
            integer clear_i;
            integer bit_i;
            always @(posedge clk) begin
                if (reset) begin
                    for (clear_i = 0; clear_i < PHYS_DEPTH; clear_i = clear_i + 1) begin
                        if ((INIT_ENABLE != 0) && (clear_i < LOGICAL_DEPTH))
                            mem[clear_i] <= INIT_WORDS[(clear_i*WORD_W) +: WORD_W];
                        else
                            mem[clear_i] <= {WORD_W{1'b0}};
                    end
                end else begin
`ifndef SYNTHESIS
                    if (p0_en && p0_addr >= LOGICAL_DEPTH)
                        $fatal(1, "siderix_bram_tdp: p0_addr %0d out of range for DEPTH=%0d", p0_addr, DEPTH);
                    if (p1_en && p1_addr >= LOGICAL_DEPTH)
                        $fatal(1, "siderix_bram_tdp: p1_addr %0d out of range for DEPTH=%0d", p1_addr, DEPTH);
`endif
                    for (bit_i = 0; bit_i < WORD_W; bit_i = bit_i + 1) begin
                        if (p0_en && p0_we && p0_be[bit_i / WRITE_GRANULE_W])
                            mem[p0_addr][bit_i] <= p0_wdata[bit_i];
                        if (p1_en && p1_we && p1_be[bit_i / WRITE_GRANULE_W])
                            mem[p1_addr][bit_i] <= p1_wdata[bit_i];
                    end
                end
            end
        end else if (!READ_ONLY) begin : gen_bram_write
            genvar p0_lane;
            for (p0_lane = 0; p0_lane < WRITE_LANES; p0_lane = p0_lane + 1) begin : gen_p0_lane
                localparam integer P0_LO = p0_lane * WRITE_GRANULE_W;
                localparam integer P0_W = ((P0_LO + WRITE_GRANULE_W) <= WORD_W) ? WRITE_GRANULE_W : (WORD_W - P0_LO);
                always @(posedge clk) begin
                    if (!reset) begin
`ifndef SYNTHESIS
                        if (p0_en && p0_addr >= LOGICAL_DEPTH)
                            $fatal(1, "siderix_bram_tdp: p0_addr %0d out of range for DEPTH=%0d", p0_addr, DEPTH);
`endif
                        if (p0_en && p0_we_vec[p0_lane])
                            mem[p0_addr][P0_LO +: P0_W] <= p0_wdata[P0_LO +: P0_W];
                    end
                end
            end

            genvar p1_lane;
            for (p1_lane = 0; p1_lane < WRITE_LANES; p1_lane = p1_lane + 1) begin : gen_p1_lane
                localparam integer P1_LO = p1_lane * WRITE_GRANULE_W;
                localparam integer P1_W = ((P1_LO + WRITE_GRANULE_W) <= WORD_W) ? WRITE_GRANULE_W : (WORD_W - P1_LO);
                always @(posedge clk) begin
                    if (!reset) begin
`ifndef SYNTHESIS
                        if (p1_en && p1_addr >= LOGICAL_DEPTH)
                            $fatal(1, "siderix_bram_tdp: p1_addr %0d out of range for DEPTH=%0d", p1_addr, DEPTH);
`endif
                        if (p1_en && p1_we_vec[p1_lane])
                            mem[p1_addr][P1_LO +: P1_W] <= p1_wdata[P1_LO +: P1_W];
                    end
                end
            end
        end

    always @(posedge clk) begin
        if (reset) begin
            p0_do_s0 <= {WORD_W{1'b0}};
        end else begin
`ifndef SYNTHESIS
            if (p0_en && p0_addr >= LOGICAL_DEPTH)
                $fatal(1, "siderix_bram_tdp: p0_addr %0d out of range for DEPTH=%0d", p0_addr, DEPTH);
`endif
            if (p0_en && ((WRITE_MODE_A == "read_first") || ~|p0_we_vec)) begin
                p0_do_s0 <= mem[p0_addr];
            end
        end
    end

    always @(posedge clk) begin
        if (reset) begin
            p1_do_s0 <= {WORD_W{1'b0}};
        end else begin
`ifndef SYNTHESIS
            if (p1_en && p1_addr >= LOGICAL_DEPTH)
                $fatal(1, "siderix_bram_tdp: p1_addr %0d out of range for DEPTH=%0d", p1_addr, DEPTH);
`endif
            if (p1_en && ((WRITE_MODE_B == "read_first") || ~|p1_we_vec)) begin
                p1_do_s0 <= mem[p1_addr];
            end
        end
    end

        if (RD_LAT <= 1) begin : gen_rd_lat1
            assign p0_rdata = p0_do_s0;
            assign p1_rdata = p1_do_s0;
        end else begin : gen_rd_latN
            reg [WORD_W-1:0] p0_do_pipe [0:RD_EXTRA-1];
            reg [WORD_W-1:0] p1_do_pipe [0:RD_EXTRA-1];
            integer pipe_i;

            always @(posedge clk) begin
                if (reset) begin
                    for (pipe_i = 0; pipe_i < RD_EXTRA; pipe_i = pipe_i + 1) begin
                        p0_do_pipe[pipe_i] <= {WORD_W{1'b0}};
                        p1_do_pipe[pipe_i] <= {WORD_W{1'b0}};
                    end
                end else begin
                    p0_do_pipe[0] <= p0_do_s0;
                    p1_do_pipe[0] <= p1_do_s0;
                    for (pipe_i = RD_EXTRA - 1; pipe_i > 0; pipe_i = pipe_i - 1) begin
                        p0_do_pipe[pipe_i] <= p0_do_pipe[pipe_i - 1];
                        p1_do_pipe[pipe_i] <= p1_do_pipe[pipe_i - 1];
                    end
                end
            end

            assign p0_rdata = p0_do_pipe[RD_EXTRA - 1];
            assign p1_rdata = p1_do_pipe[RD_EXTRA - 1];
        end
`ifdef SYNTHESIS
        end
`endif
        end
    endgenerate
endmodule
