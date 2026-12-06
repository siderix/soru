// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1ps

// No-credit MAC receive adapter: 64-bit input, registered 512-bit output.
// The frame admission stage always consumes this output. Errors accumulate
// until TLAST; the final group carries the MAC's frame verdict.
module radio_eth_rx_pack #(parameter integer TIMESTAMP_WIDTH = 0)(
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_rx:m_rx, ASSOCIATED_RESET rst" *)
    input wire clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rst RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_HIGH" *)
    input wire rst,
    input wire [63:0] s_rx_tdata,
    input wire [7:0] s_rx_tkeep,
    input wire s_rx_tvalid, s_rx_tlast, s_rx_tuser,
    input wire [(TIMESTAMP_WIDTH > 0 ? TIMESTAMP_WIDTH : 1)-1:0] s_rx_timestamp,
    input wire s_rx_timestamp_valid,
    output wire m_rx_timestamp_valid,
    output reg [511:0] m_rx_tdata,
    output reg [63:0] m_rx_tkeep,
    output reg m_rx_tvalid, m_rx_tlast, m_rx_tuser,
    output wire [(TIMESTAMP_WIDTH > 0 ? TIMESTAMP_WIDTH : 1)-1:0] m_rx_timestamp
);
    generate if (TIMESTAMP_WIDTH > 0) begin : timestamp
        reg [TIMESTAMP_WIDTH-1:0] value;
        reg valid;
        assign m_rx_timestamp_valid = valid;
        assign m_rx_timestamp = value;
        always @(posedge clk) begin
            if (rst) begin value <= 0; valid <= 0; end
            else if (s_rx_tvalid && s_rx_tlast) begin
                value <= s_rx_timestamp; valid <= s_rx_timestamp_valid;
            end
        end
    end else begin
        assign m_rx_timestamp = 0;
        assign m_rx_timestamp_valid = 0;
    end endgenerate
    reg [2:0] index;
    reg error;
    always @(posedge clk) begin
        if (rst) begin
            index <= 0; error <= 0;
            m_rx_tvalid <= 0; m_rx_tlast <= 0; m_rx_tuser <= 0;
            m_rx_tkeep <= 0; m_rx_tdata <= 0;
        end else begin
            m_rx_tvalid <= 0;
            if (s_rx_tvalid) begin
                m_rx_tdata[index*64 +: 64] <= s_rx_tdata;
                // Clearing unused lanes on the first beat also handles a
                // short frame immediately following a longer one.
                m_rx_tkeep <= (index == 0 ? 64'd0 : m_rx_tkeep) |
                              ({56'd0, s_rx_tkeep} << (index*8));
                m_rx_tlast <= s_rx_tlast;
                m_rx_tuser <= error | s_rx_tuser;
                error <= s_rx_tlast ? 1'b0 : error | s_rx_tuser;
                if (s_rx_tlast || index == 7) begin
                    m_rx_tvalid <= 1;
                    index <= 0;
                end else begin
                    index <= index + 1'b1;
                end
            end
        end
    end
endmodule
