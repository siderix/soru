// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_xfft_fe6888ffd3e64855_core_16haaa_4096x32 (
    input clk,
    input rst_n,
    input s_tvalid,
    output s_tready,
    output m_tvalid,
    input m_tready,
    input [31:0] s_lane0,
    output [31:0] m_lane0,
    input [31:0] s_lane1,
    output [31:0] m_lane1
);
    reg config_pending;
    wire config_tready, m_tlast;
    wire [47:0] s_tdata, m_tdata;
    assign s_tdata = {{{6{s_lane1[17]}}, s_lane1[17:0]}, {{6{s_lane0[17]}}, s_lane0[17:0]}};
    wire [17:0] m_sample0 = m_tdata[17:0];
    assign m_lane0 = {{14{m_sample0[17]}}, m_sample0[17:0]};
    wire [17:0] m_sample1 = m_tdata[41:24];
    assign m_lane1 = {{14{m_sample1[17]}}, m_sample1[17:0]};
    siderix_xfft_fe6888ffd3e64855 core (
        .aclk(clk),
        .aresetn(rst_n),
        .s_axis_config_tdata(16'haaa),
        .s_axis_config_tvalid(config_pending),
        .s_axis_config_tready(config_tready),
        .s_axis_data_tdata(s_tdata),
        .s_axis_data_tvalid(s_tvalid),
        .s_axis_data_tready(s_tready),
        .s_axis_data_tlast(1'b0),
        .m_axis_data_tdata(m_tdata),
        .m_axis_data_tvalid(m_tvalid),
        .m_axis_data_tready(m_tready),
        .m_axis_data_tlast(m_tlast)
    );
    always @(posedge clk) begin
        if (!rst_n) config_pending <= 1'b1;
        else if (config_tready) config_pending <= 1'b0;
    end
    `ifndef SYNTHESIS
    integer m_beat;
    always @(posedge clk) begin
        if (!rst_n) m_beat <= 0;
        else begin
            if (s_tvalid && config_pending) $fatal(1, "External core: input beat before its configuration is accepted");
            if (m_tvalid && m_tready) begin
                if (m_tlast != (m_beat == 4095)) $fatal(1, "External core: frame length disagrees with its rows");
                m_beat <= (m_beat == 4095) ? 0 : m_beat + 1;
            end
        end
    end
    `endif
endmodule
