// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
// SORU: Unified Shared-PRACH 5G NR O-RAN 7.2x Split Cat-A O-RU Core RTL

`timescale 1ns / 1ps

module siderix_kernel__siderix_operator_f31_d1000000049_service2_start (
    input clk,
    input rst_n,
    input control_pin_launch_level,
    output stream_pin_endpoint0_available,
    output stream_pin_endpoint0_handshake,
    output stream_pin_endpoint0_consume,
    output stream_pin_endpoint0_drained,
    output stream_pin_endpoint0_valid,
    output stream_pin_endpoint0_ready,
    input stream_pin_endpoint0_peer,
    output [31:0] stream_pin_endpoint0_field0,
    output [31:0] stream_pin_endpoint0_field1,
    input [31:0] stream_pin_endpoint0_ingress0,
    input [31:0] stream_pin_endpoint0_ingress1,
    input stream_pin_endpoint1_available,
    input stream_pin_endpoint1_handshake,
    output stream_pin_endpoint1_consume,
    input stream_pin_endpoint1_drained,
    input stream_pin_endpoint1_valid,
    output stream_pin_endpoint1_ready,
    output stream_pin_endpoint1_reserved,
    output stream_pin_endpoint1_quota,
    output stream_pin_endpoint1_enqueue,
    output stream_pin_endpoint1_release,
    output stream_pin_endpoint1_publication,
    input stream_pin_endpoint1_offer_credit,
    output [31:0] stream_pin_endpoint1_field0,
    output [31:0] stream_pin_endpoint1_field1
);
    `ifdef SIDERIX_OBSERVE
    wire siderix_observe;
    wire [64:0] siderix_clock;
    wire [31:0] siderix_transcript;
    string siderix_process;
    function automatic string siderix_channel_origin(input string root, input string owner);
        if (owner == "-") return root;
        return {root, owner.substr(1, owner.len() - 1)};
    endfunction
    `endif
    `ifdef SIDERIX_OBSERVE
    string siderix_stream_external_0_input;
    string siderix_stream_external_0_output;
    `endif
    wire core_s_tready;
    wire core_m_tvalid;
    wire [31:0] core_m_lane0;
    wire [31:0] core_m_lane1;
    wire core_s_tvalid = (stream_pin_endpoint0_peer & control_pin_launch_level);
wire endpoint0_ready = (core_s_tready & control_pin_launch_level);
wire endpoint0_handshake = (stream_pin_endpoint0_peer & endpoint0_ready);
wire endpoint1_enqueue = (core_m_tvalid & stream_pin_endpoint1_offer_credit);
assign stream_pin_endpoint0_available = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_handshake = endpoint0_handshake;
assign stream_pin_endpoint0_consume = endpoint0_handshake;
assign stream_pin_endpoint0_drained = 1'd1;
assign stream_pin_endpoint0_valid = stream_pin_endpoint0_peer;
assign stream_pin_endpoint0_ready = endpoint0_ready;
assign stream_pin_endpoint0_field0 = stream_pin_endpoint0_ingress0;
assign stream_pin_endpoint0_field1 = stream_pin_endpoint0_ingress1;
assign stream_pin_endpoint1_consume = 1'd0;
assign stream_pin_endpoint1_ready = 1'd0;
assign stream_pin_endpoint1_reserved = 1'd0;
assign stream_pin_endpoint1_quota = 1'd0;
assign stream_pin_endpoint1_enqueue = endpoint1_enqueue;
assign stream_pin_endpoint1_release = 1'd0;
assign stream_pin_endpoint1_publication = 1'd1;
assign stream_pin_endpoint1_field0 = core_m_lane0;
assign stream_pin_endpoint1_field1 = core_m_lane1;

    siderix_kernel__siderix_xfft_fe6888ffd3e64855_core_16haab_4096x32 core (
    .clk(clk),
    .rst_n(rst_n),
    .s_tvalid(core_s_tvalid),
    .s_tready(core_s_tready),
    .m_tvalid(core_m_tvalid),
    .m_tready(stream_pin_endpoint1_offer_credit),
    .s_lane0(stream_pin_endpoint0_ingress0),
    .m_lane0(core_m_lane0),
    .s_lane1(stream_pin_endpoint0_ingress1),
    .m_lane1(core_m_lane1)
);
`ifdef SIDERIX_OBSERVE
reg core_recorded = 1'b0, core_ready_seen, core_valid_seen;
integer core_accepted = 0;
always @(posedge clk) if (siderix_observe && rst_n) begin
    if (!core_recorded || core_s_tready != core_ready_seen || core_m_tvalid != core_valid_seen) begin
        $display("EXTERNAL_PORTS process=%s cycle=%0d s_tready=%0d m_tvalid=%0d accepted=%0d", siderix_process, siderix_clock, core_s_tready, core_m_tvalid, core_accepted);
        if (siderix_transcript != 0) $fdisplay(siderix_transcript, "EXTERNAL_PORTS process=%s cycle=%0d s_tready=%0d m_tvalid=%0d accepted=%0d", siderix_process, siderix_clock, core_s_tready, core_m_tvalid, core_accepted);
    end
    {core_recorded, core_ready_seen, core_valid_seen} <= {1'b1, core_s_tready, core_m_tvalid};
    if (core_s_tvalid && core_s_tready) core_accepted <= core_accepted + 1;
end
`endif

endmodule
