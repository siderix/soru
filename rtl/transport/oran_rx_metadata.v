// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// Shared length/timestamp prefix; its word layout is generated from Forge.
// PS_RECORD changes only final 32-bit padding. Kernel bytes stay unpadded.
module oran_rx_metadata #(parameter PS_RECORD=0)(
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_frame:m_frame, ASSOCIATED_RESET rst_n" *) input wire clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst_n RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_LOW" *) input wire rst_n,
    input wire [511:0] s_frame_tdata, input wire [63:0] s_frame_tkeep,
    input wire s_frame_tvalid, s_frame_tlast, output wire s_frame_tready,
    output wire [511:0] m_frame_tdata, output wire [63:0] m_frame_tkeep,
    output wire m_frame_tvalid, m_frame_tlast, input wire m_frame_tready,
    input wire [95:0] s_timestamp, input wire s_timestamp_valid,
    input wire [15:0] s_length
);
`include "oran_contract.vh"
    localparam IDLE=2'd0, PREFIX=2'd1, PAYLOAD=2'd2;
    reg occupied;
    reg [1:0] state;
    reg [511:0] data;
    reg [63:0] keep;
    reg last;
    reg [95:0] timestamp;
    reg timestamp_valid;
    reg [15:0] length;
    integer i, j;
    assign m_frame_tvalid = state == PREFIX || (state == PAYLOAD && occupied);
    wire [ORAN_RX_RECORD_WORDS*32-1:0] prefix;
    assign prefix[ORAN_RX_LENGTH_WORD*32 +: 32] =
        ({16'd0,length} & ORAN_RX_LENGTH_MASK) |
        (timestamp_valid ? ORAN_RX_TIMESTAMP_VALID : 32'd0);
    assign prefix[ORAN_RX_TIMESTAMP_WORD*32 +: 96] = timestamp;
    assign m_frame_tdata = state == PREFIX ?
        {{(512-ORAN_RX_RECORD_WORDS*32){1'b0}}, prefix} : data;
    assign m_frame_tkeep = state == PREFIX ?
        (64'h1 << (ORAN_RX_RECORD_WORDS*4))-1 : keep;
    assign m_frame_tlast = state == PAYLOAD && last;
    assign s_frame_tready = state == IDLE ||
        (state == PAYLOAD && (!occupied || (!last && m_frame_tready)));
    always @(posedge clk) begin
        if (!rst_n) begin state <= IDLE; occupied <= 1'b0; end
        else begin
            if (m_frame_tvalid && m_frame_tready) begin
                if (state == PREFIX) state <= PAYLOAD;
                else begin
                    occupied <= 1'b0;
                    if (last) state <= IDLE;
                end
            end
            if (s_frame_tvalid && s_frame_tready) begin
                data <= s_frame_tdata; keep <= s_frame_tkeep; last <= s_frame_tlast; occupied <= 1'b1;
                // The existing PS record ABI pads to a 32-bit word. Preserve
                // the exact Ethernet byte length in the descriptor prefix.
                if (PS_RECORD && s_frame_tlast) begin
                    for (i=0; i<64; i=i+4) begin
                        keep[i +: 4] <= {4{|s_frame_tkeep[i +: 4]}};
                        for (j=0; j<4; j=j+1)
                            if (!s_frame_tkeep[i+j]) data[(i+j)*8 +: 8] <= 0;
                    end
                end
                if (state == IDLE) begin
                    timestamp <= s_timestamp; timestamp_valid <= s_timestamp_valid;
                    length <= s_length;
                    state <= PREFIX;
                end else state <= PAYLOAD;
            end
        end
    end
endmodule
