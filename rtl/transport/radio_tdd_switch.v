// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1ps
// Board TDD switch control, independent of sample validity. No input register;
// tx_switch and complementary tx_switch_n are registered on radio_clk. Configuration is QUASI-STATIC: write
// an antenna's boundary registers only while its requested AND acknowledged
// enables are zero. Only the enable mask crosses into the radio domain (2FF);
// its acknowledgment crosses back (2FF). The runner waits for that acknowledgment
// before writing. Writing a window while enabled violates the protocol: the
// simulation test asserts it; hardware does not implement live-window updates.
// Runner uses aligned, full-word AXI writes (byte strobes are not decoded).
// AXI byte offsets: 0 ID, 4 enable request, 8 enable acknowledgment,
// 12 read-only period; 16+8*(antenna*WINDOWS+window) rise, then fall.
// After all boundary words: one 32-bit saturating muted-nonzero-word count
// per antenna, readable; writing clears only while request/acknowledgment are
// disabled. Then one read-only registered-window mask. muted_nonzero is
// synchronous to clk; ZCU208 structurally shares clk/radio_clk/DAC clocks.
// Counts include discarded FIR tails and are informational, never a fault.
// The following word is playout_permit (bit0), reset MUTED. It is an output
// register in clk; this board shares clk with radio_clk and the DAC selection.
// It gates DAC words only: scope direction pads still follow the one window.
// Windows are half-open modulo PERIOD_CLOCKS; rise==fall is empty, [0,period)
// is full. The period is contract-derived structure, not a compiled TDD pattern.
module radio_tdd_switch #(
    parameter integer ANTENNAS = 2,
    parameter integer WINDOWS = 1,
    parameter integer CLOCK_HZ = 245760000,
    parameter integer PERIOD_CLOCKS = 2
)(
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_axi, ASSOCIATED_RESET rst_n" *) input wire clk,
    input wire rst_n,
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_RESET radio_rst_n" *) input wire radio_clk,
    input wire radio_rst_n, armed, time_valid, healthy, rf_active,
    input wire [31:0] time_cycles,
    output reg [ANTENNAS-1:0] tx_switch,
    output reg [ANTENNAS-1:0] tx_switch_n,
    output reg playout_permit,
    input wire [ANTENNAS-1:0] muted_nonzero,
    input wire [15:0] s_axi_awaddr,
    input wire [2:0] s_axi_awprot,
    input wire s_axi_awvalid, s_axi_wvalid, s_axi_bready,
    input wire [31:0] s_axi_wdata,
    input wire [3:0] s_axi_wstrb,
    output wire s_axi_awready, s_axi_wready, s_axi_bvalid,
    output wire [1:0] s_axi_bresp,
    input wire [15:0] s_axi_araddr,
    input wire [2:0] s_axi_arprot,
    input wire s_axi_arvalid, s_axi_rready,
    output wire s_axi_arready, s_axi_rvalid,
    output wire [1:0] s_axi_rresp,
    output wire [31:0] s_axi_rdata
);
    localparam integer WORDS = 2*ANTENNAS*WINDOWS;
    localparam integer COUNT_BASE = 4+WORDS;
    reg [31:0] muted_count [0:ANTENNAS-1];
    localparam integer PHASE_BITS = $clog2(PERIOD_CLOCKS);
    reg [31:0] boundary [0:WORDS-1];
    reg [ANTENNAS-1:0] enable_request;
    (* ASYNC_REG = "TRUE" *) reg [ANTENNAS-1:0] enable_meta, enable_sync;
    (* ASYNC_REG = "TRUE" *) reg [ANTENNAS-1:0] ack_meta, ack_sync;
    reg [PHASE_BITS-1:0] phase;
    // The output register represents the NEXT radio-time tick after this edge,
    // just as radio_timebase increments time_cycles on this same edge.
    wire [PHASE_BITS-1:0] next_phase = time_cycles == 0 ? 1 :
        phase == PERIOD_CLOCKS-1 ? 0 : phase + 1'b1;
    reg [ANTENNAS-1:0] in_window;
    integer i, ant, win, count_ant;
    initial begin
        if (ANTENNAS < 1 || ANTENNAS > 32 || WINDOWS < 1 ||
            PERIOD_CLOCKS < 2 || CLOCK_HZ % PERIOD_CLOCKS != 0)
            $fatal(1, "TDD period must divide the radio second");
    end
    always @* begin
        in_window = 0;
        for (ant=0; ant<ANTENNAS; ant=ant+1)
            for (win=0; win<WINDOWS; win=win+1)
                if (boundary[2*(ant*WINDOWS+win)] < boundary[2*(ant*WINDOWS+win)+1])
                    in_window[ant] = in_window[ant] |
                        (next_phase >= boundary[2*(ant*WINDOWS+win)] && next_phase < boundary[2*(ant*WINDOWS+win)+1]);
                else if (boundary[2*(ant*WINDOWS+win)] > boundary[2*(ant*WINDOWS+win)+1])
                    in_window[ant] = in_window[ant] |
                        (next_phase >= boundary[2*(ant*WINDOWS+win)] || next_phase < boundary[2*(ant*WINDOWS+win)+1]);
    end
    always @(posedge radio_clk or negedge radio_rst_n) begin
        if (!radio_rst_n) begin
            enable_meta <= 0; enable_sync <= 0; phase <= 0;
            tx_switch <= 0; tx_switch_n <= {ANTENNAS{1'b1}};
        end else begin
            enable_meta <= enable_request; enable_sync <= enable_meta;
            if (!time_valid) phase <= 0;
            else phase <= next_phase;
            if (!armed || !time_valid || !healthy || !rf_active) begin
                tx_switch <= 0;
                tx_switch_n <= {ANTENNAS{1'b1}};
            end else begin
                tx_switch <= in_window & enable_sync;
                tx_switch_n <= ~(in_window & enable_sync);
            end
        end
    end
    reg written, read;
    reg [31:0] value;
    wire writing = s_axi_awvalid && s_axi_wvalid && (!written || s_axi_bready);
    wire reading = s_axi_arvalid && (!read || s_axi_rready);
    wire [13:0] write_word = s_axi_awaddr[15:2], read_word = s_axi_araddr[15:2];
    assign s_axi_awready = writing;
    assign s_axi_wready = writing;
    assign s_axi_bvalid = written;
    assign s_axi_bresp = 0;
    assign s_axi_arready = reading;
    assign s_axi_rvalid = read;
    assign s_axi_rresp = 0;
    assign s_axi_rdata = value;
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            enable_request <= 0; ack_meta <= 0; ack_sync <= 0;
            written <= 0; read <= 0; value <= 0; playout_permit <= 0;
            for (i=0; i<WORDS; i=i+1) boundary[i] <= 0;
        end else begin
            ack_meta <= enable_sync; ack_sync <= ack_meta;
            if (writing) begin
                written <= 1;
                if (write_word == 1) enable_request <= s_axi_wdata[ANTENNAS-1:0];
                if (write_word == COUNT_BASE+ANTENNAS+1) playout_permit <= s_axi_wdata[0];
                if (write_word >= 4 && write_word < 4+WORDS) boundary[write_word-4] <= s_axi_wdata;
            end else if (s_axi_bready) written <= 0;
            if (reading) begin
                read <= 1;
                case (read_word)
                    0: value <= 32'h54585333;
                    1: value <= enable_request;
                    2: value <= ack_sync;
                    3: value <= PERIOD_CLOCKS;
                    default: value <= read_word >= 4 && read_word < COUNT_BASE ? boundary[read_word-4] :
                        read_word >= COUNT_BASE && read_word < COUNT_BASE+ANTENNAS ? muted_count[read_word-COUNT_BASE] :
                        read_word == COUNT_BASE+ANTENNAS ? {{(32-ANTENNAS){1'b0}},tx_switch} :
                        read_word == COUNT_BASE+ANTENNAS+1 ? {31'b0,playout_permit} : 0;
                endcase
            end else if (s_axi_rready) read <= 0;
        end
    end
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            for (count_ant=0; count_ant<ANTENNAS; count_ant=count_ant+1) muted_count[count_ant] <= 0;
        end else begin
            for (count_ant=0; count_ant<ANTENNAS; count_ant=count_ant+1)
                if (writing && write_word == COUNT_BASE+count_ant &&
                    !enable_request[count_ant] && !ack_sync[count_ant]) muted_count[count_ant] <= 0;
                else if (muted_nonzero[count_ant] && muted_count[count_ant] != 32'hffffffff)
                    muted_count[count_ant] <= muted_count[count_ant]+1'b1;
        end
    end

endmodule
