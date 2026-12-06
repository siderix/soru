// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

// Native URAM288 bank. The selected latency owns OREG; no fabric pipeline.
// PACK in {1, 2, 4, 8} subword-packs PACK words of 72/PACK bits per 72-bit URAM
// row using BWE_MODE="PARITY_INTERLEAVED" (8 independent 9-bit lanes).
module siderix_kernel__siderix_uram_tdp #(
    parameter integer WORD_W = 72, ADDR_W = 12, DEPTH = 4096, READ_LATENCY = 1,
    parameter integer WRITE_GRANULE_W = WORD_W,
    parameter integer WRITE_LANES = (WORD_W + WRITE_GRANULE_W - 1) / WRITE_GRANULE_W,
    parameter integer PACK = 1
) (input wire clk, reset,
    input wire p0_en, p0_we, input wire [WRITE_LANES-1:0] p0_be,
    input wire [ADDR_W-1:0] p0_addr, input wire [WORD_W-1:0] p0_wdata,
    output wire [WORD_W-1:0] p0_rdata,
    input wire p1_en, p1_we, input wire [WRITE_LANES-1:0] p1_be,
    input wire [ADDR_W-1:0] p1_addr, input wire [WORD_W-1:0] p1_wdata,
    output wire [WORD_W-1:0] p1_rdata
);
    localparam integer SLICE_W = 72 / PACK;
    localparam integer SUB_BITS = (PACK <= 1) ? 0 : $clog2(PACK);
    localparam integer ROW_DEPTH = (DEPTH + PACK - 1) / PACK;
    localparam integer SEGMENTS = (ROW_DEPTH + 4095) / 4096;
    localparam [10:0] SELF_MASK = (SEGMENTS <= 1) ? 11'h7ff : (11'h7ff << $clog2(SEGMENTS));
    localparam MASKED = WRITE_GRANULE_W != WORD_W;

    generate
    if (PACK == 1) begin : direct
        for (genvar slice = 0; slice < (WORD_W+71)/72; slice = slice+1) begin : widths
            localparam integer BITS = WORD_W-slice*72 < 72 ? WORD_W-slice*72 : 72;
            wire [8:0] bwe0, bwe1;
            for (genvar lane = 0; lane < 9; lane = lane+1) begin : byte_enables
                if (!MASKED) begin
                    assign bwe0[lane] = 1'b1;
                    assign bwe1[lane] = 1'b1;
                end else if (slice*72 + lane*8 < WORD_W) begin
                    assign bwe0[lane] = p0_be[(slice*72 + lane*8)/WRITE_GRANULE_W];
                    assign bwe1[lane] = p1_be[(slice*72 + lane*8)/WRITE_GRANULE_W];
                end else begin
                    assign bwe0[lane] = 1'b0;
                    assign bwe1[lane] = 1'b0;
                end
            end
            wire [22:0] c0_ADDR [0:SEGMENTS];
            wire [8:0] c0_BWE [0:SEGMENTS];
            wire [71:0] c0_DIN [0:SEGMENTS];
            wire [71:0] c0_DOUT [0:SEGMENTS];
            wire [0:0] c0_EN [0:SEGMENTS];
            wire [0:0] c0_RDB_WR [0:SEGMENTS];
            wire [0:0] c0_RDACCESS [0:SEGMENTS];
            wire [0:0] c0_DBITERR [0:SEGMENTS];
            wire [0:0] c0_SBITERR [0:SEGMENTS];
            assign c0_ADDR[0] = 23'd0;
            assign c0_BWE[0] = 9'd0;
            assign c0_DIN[0] = 72'd0;
            assign c0_DOUT[0] = 72'd0;
            assign c0_EN[0] = 1'd0;
            assign c0_RDB_WR[0] = 1'd0;
            assign c0_RDACCESS[0] = 1'd0;
            assign c0_DBITERR[0] = 1'd0;
            assign c0_SBITERR[0] = 1'd0;
            wire [71:0] q0 [0:SEGMENTS-1];
            assign p0_rdata[slice*72 +: BITS] = q0[SEGMENTS-1][BITS-1:0];
            wire [22:0] c1_ADDR [0:SEGMENTS];
            wire [8:0] c1_BWE [0:SEGMENTS];
            wire [71:0] c1_DIN [0:SEGMENTS];
            wire [71:0] c1_DOUT [0:SEGMENTS];
            wire [0:0] c1_EN [0:SEGMENTS];
            wire [0:0] c1_RDB_WR [0:SEGMENTS];
            wire [0:0] c1_RDACCESS [0:SEGMENTS];
            wire [0:0] c1_DBITERR [0:SEGMENTS];
            wire [0:0] c1_SBITERR [0:SEGMENTS];
            assign c1_ADDR[0] = 23'd0;
            assign c1_BWE[0] = 9'd0;
            assign c1_DIN[0] = 72'd0;
            assign c1_DOUT[0] = 72'd0;
            assign c1_EN[0] = 1'd0;
            assign c1_RDB_WR[0] = 1'd0;
            assign c1_RDACCESS[0] = 1'd0;
            assign c1_DBITERR[0] = 1'd0;
            assign c1_SBITERR[0] = 1'd0;
            wire [71:0] q1 [0:SEGMENTS-1];
            assign p1_rdata[slice*72 +: BITS] = q1[SEGMENTS-1][BITS-1:0];
            for (genvar segment = 0; segment < SEGMENTS; segment = segment+1) begin : depths
                localparam ORDER = SEGMENTS == 1 ? "NONE" : segment == 0 ? "FIRST" : segment == SEGMENTS-1 ? "LAST" : "MIDDLE";
                URAM288 #(
                    .BWE_MODE_A(MASKED ? "PARITY_INDEPENDENT" : "PARITY_INTERLEAVED"),
                    .BWE_MODE_B(MASKED ? "PARITY_INDEPENDENT" : "PARITY_INTERLEAVED"),
                    .CASCADE_ORDER_A(ORDER), .SELF_ADDR_A(segment), .SELF_MASK_A(SELF_MASK),
                    .IREG_PRE_A("FALSE"), .OREG_A(READ_LATENCY == 2 ? "TRUE" : "FALSE"), .REG_CAS_A("FALSE"),
                    .EN_ECC_RD_A("FALSE"), .EN_ECC_WR_A("FALSE"), .OREG_ECC_A("FALSE"),
                    .USE_EXT_CE_A("FALSE"), .RST_MODE_A("SYNC"), .CASCADE_ORDER_B(ORDER),
                    .SELF_ADDR_B(segment), .SELF_MASK_B(SELF_MASK), .IREG_PRE_B("FALSE"),
                    .OREG_B(READ_LATENCY == 2 ? "TRUE" : "FALSE"), .REG_CAS_B("FALSE"), .EN_ECC_RD_B("FALSE"),
                    .EN_ECC_WR_B("FALSE"), .OREG_ECC_B("FALSE"), .USE_EXT_CE_B("FALSE"),
                    .RST_MODE_B("SYNC"), .EN_AUTO_SLEEP_MODE("FALSE"), .NUM_URAM_IN_MATRIX(SEGMENTS),
                    .NUM_UNIQUE_SELF_ADDR_A(SEGMENTS), .NUM_UNIQUE_SELF_ADDR_B(SEGMENTS)
                ) ram (
                    .CLK(clk), .SLEEP(1'b0),
                    .ADDR_A({{(23-ADDR_W){1'b0}},p0_addr}), .DIN_A({{(72-BITS){1'b0}},p0_wdata[slice*72 +: BITS]}),
                    .BWE_A(bwe0), .EN_A(p0_en && (!p0_we || |p0_be)),
                    .RDB_WR_A(p0_we), .RST_A(reset),
                    .OREG_CE_A(1'b1), .OREG_ECC_CE_A(1'b1),
                    .INJECT_DBITERR_A(1'b0), .INJECT_SBITERR_A(1'b0),
                    .DOUT_A(q0[segment]), .CAS_IN_ADDR_A(c0_ADDR[segment]),
                    .CAS_OUT_ADDR_A(c0_ADDR[segment+1]), .CAS_IN_BWE_A(c0_BWE[segment]),
                    .CAS_OUT_BWE_A(c0_BWE[segment+1]), .CAS_IN_DIN_A(c0_DIN[segment]),
                    .CAS_OUT_DIN_A(c0_DIN[segment+1]), .CAS_IN_DOUT_A(c0_DOUT[segment]),
                    .CAS_OUT_DOUT_A(c0_DOUT[segment+1]), .CAS_IN_EN_A(c0_EN[segment]),
                    .CAS_OUT_EN_A(c0_EN[segment+1]), .CAS_IN_RDB_WR_A(c0_RDB_WR[segment]),
                    .CAS_OUT_RDB_WR_A(c0_RDB_WR[segment+1]), .CAS_IN_RDACCESS_A(c0_RDACCESS[segment]),
                    .CAS_OUT_RDACCESS_A(c0_RDACCESS[segment+1]), .CAS_IN_DBITERR_A(c0_DBITERR[segment]),
                    .CAS_OUT_DBITERR_A(c0_DBITERR[segment+1]), .CAS_IN_SBITERR_A(c0_SBITERR[segment]),
                    .CAS_OUT_SBITERR_A(c0_SBITERR[segment+1]), .ADDR_B({{(23-ADDR_W){1'b0}},p1_addr}),
                    .DIN_B({{(72-BITS){1'b0}},p1_wdata[slice*72 +: BITS]}), .BWE_B(bwe1),
                    .EN_B(p1_en && (!p1_we || |p1_be)), .RDB_WR_B(p1_we),
                    .RST_B(reset), .OREG_CE_B(1'b1),
                    .OREG_ECC_CE_B(1'b1), .INJECT_DBITERR_B(1'b0),
                    .INJECT_SBITERR_B(1'b0), .DOUT_B(q1[segment]),
                    .CAS_IN_ADDR_B(c1_ADDR[segment]), .CAS_OUT_ADDR_B(c1_ADDR[segment+1]),
                    .CAS_IN_BWE_B(c1_BWE[segment]), .CAS_OUT_BWE_B(c1_BWE[segment+1]),
                    .CAS_IN_DIN_B(c1_DIN[segment]), .CAS_OUT_DIN_B(c1_DIN[segment+1]),
                    .CAS_IN_DOUT_B(c1_DOUT[segment]), .CAS_OUT_DOUT_B(c1_DOUT[segment+1]),
                    .CAS_IN_EN_B(c1_EN[segment]), .CAS_OUT_EN_B(c1_EN[segment+1]),
                    .CAS_IN_RDB_WR_B(c1_RDB_WR[segment]), .CAS_OUT_RDB_WR_B(c1_RDB_WR[segment+1]),
                    .CAS_IN_RDACCESS_B(c1_RDACCESS[segment]), .CAS_OUT_RDACCESS_B(c1_RDACCESS[segment+1]),
                    .CAS_IN_DBITERR_B(c1_DBITERR[segment]), .CAS_OUT_DBITERR_B(c1_DBITERR[segment+1]),
                    .CAS_IN_SBITERR_B(c1_SBITERR[segment]), .CAS_OUT_SBITERR_B(c1_SBITERR[segment+1])
                );
            end
        end
    end else begin : packed_rows
        localparam integer LANES_PER_SUB = 8 / PACK;
        localparam integer DATA_SLOT_W = 8 * LANES_PER_SUB;
        localparam integer ROW_ADDR_W = (ADDR_W > SUB_BITS) ? (ADDR_W - SUB_BITS) : 1;
        wire [SUB_BITS-1:0] sub0_in = p0_addr[SUB_BITS-1:0];
        wire [SUB_BITS-1:0] sub1_in = p1_addr[SUB_BITS-1:0];
        wire [ROW_ADDR_W-1:0] row_addr0 = (ADDR_W > SUB_BITS) ? p0_addr[ADDR_W-1:SUB_BITS] : {ROW_ADDR_W{1'b0}};
        wire [ROW_ADDR_W-1:0] row_addr1 = (ADDR_W > SUB_BITS) ? p1_addr[ADDR_W-1:SUB_BITS] : {ROW_ADDR_W{1'b0}};
        // Match URAM288 no_change ("held") semantics across READ_LATENCY 1 and 2.
        reg [SUB_BITS-1:0] sub0_q1 = 0, sub1_q1 = 0;
        reg [SUB_BITS-1:0] sub0_q2 = 0, sub1_q2 = 0;
        always @(posedge clk) begin
            if (reset) begin
                sub0_q1 <= 0;
                sub1_q1 <= 0;
                sub0_q2 <= 0;
                sub1_q2 <= 0;
            end else begin
                if (p0_en && !p0_we) sub0_q1 <= sub0_in;
                if (p1_en && !p1_we) sub1_q1 <= sub1_in;
                sub0_q2 <= sub0_q1;
                sub1_q2 <= sub1_q1;
            end
        end
        wire [SUB_BITS-1:0] sub0_sel = (READ_LATENCY == 2) ? sub0_q2 : sub0_q1;
        wire [SUB_BITS-1:0] sub1_sel = (READ_LATENCY == 2) ? sub1_q2 : sub1_q1;

        for (genvar slice = 0; slice < (WORD_W + SLICE_W - 1) / SLICE_W; slice = slice + 1) begin : widths
            localparam integer BITS = WORD_W - slice * SLICE_W < SLICE_W ? WORD_W - slice * SLICE_W : SLICE_W;
            localparam integer DATA_B = BITS < DATA_SLOT_W ? BITS : DATA_SLOT_W;
            localparam integer PAR_B = BITS > DATA_SLOT_W ? BITS - DATA_SLOT_W : 0;
            wire [DATA_SLOT_W-1:0] d0_slot = p0_wdata[slice*SLICE_W +: DATA_B];
            wire [DATA_SLOT_W-1:0] d1_slot = p1_wdata[slice*SLICE_W +: DATA_B];
            wire [LANES_PER_SUB-1:0] par0_slot, par1_slot;
            if (PAR_B > 0) begin : has_par_in
                assign par0_slot = p0_wdata[slice*SLICE_W + DATA_SLOT_W +: PAR_B];
                assign par1_slot = p1_wdata[slice*SLICE_W + DATA_SLOT_W +: PAR_B];
            end else begin : no_par_in
                assign par0_slot = {LANES_PER_SUB{1'b0}};
                assign par1_slot = {LANES_PER_SUB{1'b0}};
            end
            wire [71:0] din0 = {{PACK{par0_slot}}, {PACK{d0_slot}}};
            wire [71:0] din1 = {{PACK{par1_slot}}, {PACK{d1_slot}}};
            wire [LANES_PER_SUB-1:0] lane_en0, lane_en1;
            for (genvar lane = 0; lane < LANES_PER_SUB; lane = lane + 1) begin : byte_enables
                if (!MASKED) begin
                    assign lane_en0[lane] = 1'b1;
                    assign lane_en1[lane] = 1'b1;
                end else if (slice * SLICE_W + lane * 8 < WORD_W) begin
                    assign lane_en0[lane] = p0_be[(slice * SLICE_W + lane * 8) / WRITE_GRANULE_W];
                    assign lane_en1[lane] = p1_be[(slice * SLICE_W + lane * 8) / WRITE_GRANULE_W];
                end else begin
                    assign lane_en0[lane] = 1'b0;
                    assign lane_en1[lane] = 1'b0;
                end
            end
            wire [7:0] bwe0_lo = {{(8 - LANES_PER_SUB){1'b0}}, lane_en0} << (sub0_in * LANES_PER_SUB);
            wire [7:0] bwe1_lo = {{(8 - LANES_PER_SUB){1'b0}}, lane_en1} << (sub1_in * LANES_PER_SUB);
            wire [8:0] bwe0 = {1'b0, bwe0_lo};
            wire [8:0] bwe1 = {1'b0, bwe1_lo};

            wire [22:0] c0_ADDR [0:SEGMENTS];
            wire [8:0] c0_BWE [0:SEGMENTS];
            wire [71:0] c0_DIN [0:SEGMENTS];
            wire [71:0] c0_DOUT [0:SEGMENTS];
            wire [0:0] c0_EN [0:SEGMENTS];
            wire [0:0] c0_RDB_WR [0:SEGMENTS];
            wire [0:0] c0_RDACCESS [0:SEGMENTS];
            wire [0:0] c0_DBITERR [0:SEGMENTS];
            wire [0:0] c0_SBITERR [0:SEGMENTS];
            assign c0_ADDR[0] = 23'd0;
            assign c0_BWE[0] = 9'd0;
            assign c0_DIN[0] = 72'd0;
            assign c0_DOUT[0] = 72'd0;
            assign c0_EN[0] = 1'd0;
            assign c0_RDB_WR[0] = 1'd0;
            assign c0_RDACCESS[0] = 1'd0;
            assign c0_DBITERR[0] = 1'd0;
            assign c0_SBITERR[0] = 1'd0;
            wire [71:0] q0 [0:SEGMENTS-1];
            wire [DATA_B-1:0] r0_data = q0[SEGMENTS-1][sub0_sel * DATA_SLOT_W +: DATA_B];
            if (PAR_B > 0) begin : has_par_out0
                wire [PAR_B-1:0] r0_par = q0[SEGMENTS-1][64 + sub0_sel * LANES_PER_SUB +: PAR_B];
                assign p0_rdata[slice*SLICE_W +: BITS] = {r0_par, r0_data};
            end else begin : no_par_out0
                assign p0_rdata[slice*SLICE_W +: BITS] = r0_data;
            end

            wire [22:0] c1_ADDR [0:SEGMENTS];
            wire [8:0] c1_BWE [0:SEGMENTS];
            wire [71:0] c1_DIN [0:SEGMENTS];
            wire [71:0] c1_DOUT [0:SEGMENTS];
            wire [0:0] c1_EN [0:SEGMENTS];
            wire [0:0] c1_RDB_WR [0:SEGMENTS];
            wire [0:0] c1_RDACCESS [0:SEGMENTS];
            wire [0:0] c1_DBITERR [0:SEGMENTS];
            wire [0:0] c1_SBITERR [0:SEGMENTS];
            assign c1_ADDR[0] = 23'd0;
            assign c1_BWE[0] = 9'd0;
            assign c1_DIN[0] = 72'd0;
            assign c1_DOUT[0] = 72'd0;
            assign c1_EN[0] = 1'd0;
            assign c1_RDB_WR[0] = 1'd0;
            assign c1_RDACCESS[0] = 1'd0;
            assign c1_DBITERR[0] = 1'd0;
            assign c1_SBITERR[0] = 1'd0;
            wire [71:0] q1 [0:SEGMENTS-1];
            wire [DATA_B-1:0] r1_data = q1[SEGMENTS-1][sub1_sel * DATA_SLOT_W +: DATA_B];
            if (PAR_B > 0) begin : has_par_out1
                wire [PAR_B-1:0] r1_par = q1[SEGMENTS-1][64 + sub1_sel * LANES_PER_SUB +: PAR_B];
                assign p1_rdata[slice*SLICE_W +: BITS] = {r1_par, r1_data};
            end else begin : no_par_out1
                assign p1_rdata[slice*SLICE_W +: BITS] = r1_data;
            end

            for (genvar segment = 0; segment < SEGMENTS; segment = segment + 1) begin : depths
                localparam ORDER = SEGMENTS == 1 ? "NONE" : segment == 0 ? "FIRST" : segment == SEGMENTS-1 ? "LAST" : "MIDDLE";
                URAM288 #(
                    .BWE_MODE_A("PARITY_INTERLEAVED"),
                    .BWE_MODE_B("PARITY_INTERLEAVED"),
                    .CASCADE_ORDER_A(ORDER), .SELF_ADDR_A(segment), .SELF_MASK_A(SELF_MASK),
                    .IREG_PRE_A("FALSE"), .OREG_A(READ_LATENCY == 2 ? "TRUE" : "FALSE"), .REG_CAS_A("FALSE"),
                    .EN_ECC_RD_A("FALSE"), .EN_ECC_WR_A("FALSE"), .OREG_ECC_A("FALSE"),
                    .USE_EXT_CE_A("FALSE"), .RST_MODE_A("SYNC"), .CASCADE_ORDER_B(ORDER),
                    .SELF_ADDR_B(segment), .SELF_MASK_B(SELF_MASK), .IREG_PRE_B("FALSE"),
                    .OREG_B(READ_LATENCY == 2 ? "TRUE" : "FALSE"), .REG_CAS_B("FALSE"), .EN_ECC_RD_B("FALSE"),
                    .EN_ECC_WR_B("FALSE"), .OREG_ECC_B("FALSE"), .USE_EXT_CE_B("FALSE"),
                    .RST_MODE_B("SYNC"), .EN_AUTO_SLEEP_MODE("FALSE"), .NUM_URAM_IN_MATRIX(SEGMENTS),
                    .NUM_UNIQUE_SELF_ADDR_A(SEGMENTS), .NUM_UNIQUE_SELF_ADDR_B(SEGMENTS)
                ) ram (
                    .CLK(clk), .SLEEP(1'b0),
                    .ADDR_A({{(23-ROW_ADDR_W){1'b0}}, row_addr0}), .DIN_A(din0),
                    .BWE_A(bwe0), .EN_A(p0_en && (!p0_we || |p0_be)),
                    .RDB_WR_A(p0_we), .RST_A(reset),
                    .OREG_CE_A(1'b1), .OREG_ECC_CE_A(1'b1),
                    .INJECT_DBITERR_A(1'b0), .INJECT_SBITERR_A(1'b0),
                    .DOUT_A(q0[segment]), .CAS_IN_ADDR_A(c0_ADDR[segment]),
                    .CAS_OUT_ADDR_A(c0_ADDR[segment+1]), .CAS_IN_BWE_A(c0_BWE[segment]),
                    .CAS_OUT_BWE_A(c0_BWE[segment+1]), .CAS_IN_DIN_A(c0_DIN[segment]),
                    .CAS_OUT_DIN_A(c0_DIN[segment+1]), .CAS_IN_DOUT_A(c0_DOUT[segment]),
                    .CAS_OUT_DOUT_A(c0_DOUT[segment+1]), .CAS_IN_EN_A(c0_EN[segment]),
                    .CAS_OUT_EN_A(c0_EN[segment+1]), .CAS_IN_RDB_WR_A(c0_RDB_WR[segment]),
                    .CAS_OUT_RDB_WR_A(c0_RDB_WR[segment+1]), .CAS_IN_RDACCESS_A(c0_RDACCESS[segment]),
                    .CAS_OUT_RDACCESS_A(c0_RDACCESS[segment+1]), .CAS_IN_DBITERR_A(c0_DBITERR[segment]),
                    .CAS_OUT_DBITERR_A(c0_DBITERR[segment+1]), .CAS_IN_SBITERR_A(c0_SBITERR[segment]),
                    .CAS_OUT_SBITERR_A(c0_SBITERR[segment+1]),
                    .ADDR_B({{(23-ROW_ADDR_W){1'b0}}, row_addr1}), .DIN_B(din1),
                    .BWE_B(bwe1), .EN_B(p1_en && (!p1_we || |p1_be)),
                    .RDB_WR_B(p1_we), .RST_B(reset),
                    .OREG_CE_B(1'b1), .OREG_ECC_CE_B(1'b1),
                    .INJECT_DBITERR_B(1'b0), .INJECT_SBITERR_B(1'b0),
                    .DOUT_B(q1[segment]), .CAS_IN_ADDR_B(c1_ADDR[segment]),
                    .CAS_OUT_ADDR_B(c1_ADDR[segment+1]), .CAS_IN_BWE_B(c1_BWE[segment]),
                    .CAS_OUT_BWE_B(c1_BWE[segment+1]), .CAS_IN_DIN_B(c1_DIN[segment]),
                    .CAS_OUT_DIN_B(c1_DIN[segment+1]), .CAS_IN_DOUT_B(c1_DOUT[segment]),
                    .CAS_OUT_DOUT_B(c1_DOUT[segment+1]), .CAS_IN_EN_B(c1_EN[segment]),
                    .CAS_OUT_EN_B(c1_EN[segment+1]), .CAS_IN_RDB_WR_B(c1_RDB_WR[segment]),
                    .CAS_OUT_RDB_WR_B(c1_RDB_WR[segment+1]), .CAS_IN_RDACCESS_B(c1_RDACCESS[segment]),
                    .CAS_OUT_RDACCESS_B(c1_RDACCESS[segment+1]), .CAS_IN_DBITERR_B(c1_DBITERR[segment]),
                    .CAS_OUT_DBITERR_B(c1_DBITERR[segment+1]), .CAS_IN_SBITERR_B(c1_SBITERR[segment]),
                    .CAS_OUT_SBITERR_B(c1_SBITERR[segment+1])
                );
            end
        end
    end
    endgenerate
endmodule
