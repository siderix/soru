// SPDX-License-Identifier: GPL-3.0-or-later
// Copyright (c) 2026 SORU Contributors @ UCSD
`timescale 1ns/1ps

// 64-bit 25 GbE MAC with explicit PHC time inputs. RX timestamps follow the
// shared frame-admission path; TX events are joined by frame order and tag.
// No input registers; the event strobe and metadata are output registers.
module radio_eth_mac25 (
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 rx_clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF m_rx, ASSOCIATED_RESET rx_rst" *)
    input wire rx_clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 rx_rst RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_HIGH" *) input wire rx_rst,
    (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 tx_clk CLK" *)
    (* X_INTERFACE_PARAMETER = "ASSOCIATED_BUSIF s_tx, ASSOCIATED_RESET tx_rst" *)
    input wire tx_clk,
    (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 tx_rst RST" *)
    (* X_INTERFACE_PARAMETER = "POLARITY ACTIVE_HIGH" *) input wire tx_rst,
    input wire [63:0] s_tx_tdata,
    input wire [7:0] s_tx_tkeep,
    input wire s_tx_tvalid, s_tx_tlast, s_tx_tuser,
    output wire s_tx_tready,
    output wire [63:0] m_rx_tdata,
    output wire [7:0] m_rx_tkeep,
    output wire m_rx_tvalid, m_rx_tlast, m_rx_tuser,
    input wire [63:0] xgmii_rxd,
    input wire [7:0] xgmii_rxc,
    output wire [63:0] xgmii_txd,
    output wire [7:0] xgmii_txc,
    input wire [95:0] tx_ptp_time, rx_ptp_time,
    input wire rx_ptp_locked,
    output wire [95:0] rx_ptp_timestamp,
    output wire rx_ptp_timestamp_valid,
    output reg [27:0] tx_event_id,
    output reg [95:0] tx_event_ts,
    output reg tx_event_valid, tx_join_error,
    output wire tx_error_underflow, rx_error_bad_frame, rx_error_bad_fcs
);
    wire [96:0] rx_user;
    assign m_rx_tuser = rx_user[0];
    assign rx_ptp_timestamp = rx_user[96:1];
    reg rx_active, rx_frame_locked;
    assign rx_ptp_timestamp_valid = m_rx_tvalid && m_rx_tlast && rx_ptp_locked &&
                                   (!rx_active || rx_frame_locked);
    always @(posedge rx_clk) begin
        if (rx_rst) begin rx_active <= 0; rx_frame_locked <= 0; end
        else if (m_rx_tvalid) begin
            rx_active <= !m_rx_tlast;
            rx_frame_locked <= rx_ptp_locked && (!rx_active || rx_frame_locked);
        end
    end
    wire [95:0] tx_ptp_timestamp;
    wire [15:0] tx_ptp_timestamp_tag;
    wire tx_ptp_timestamp_valid;
    reg active;
    reg [15:0] next_tag, frame_tag;
    wire [15:0] tx_ptp_tag = active ? frame_tag : next_tag;
    reg [2:0] beat;
    reg vlan, ptp, seq_seen;
    reg [3:0] msgtype;
    reg [7:0] domain;
    reg [15:0] seqid;
    wire take = s_tx_tvalid && s_tx_tready;
    // !HEURISTIC!: Four slots bound MAC timestamp/header skew with margin.
    // Both queues hold every frame, including frames software never timestamps.
    reg [44:0] metadata [0:3]; // {tag, event, msgtype, domain, seqid}
    reg [111:0] stamps [0:3]; // {tag, ts96}
    reg [1:0] meta_wr, meta_rd, stamp_wr, stamp_rd;
    reg [2:0] meta_count, stamp_count;
    wire join_ready = meta_count != 0 && stamp_count != 0;
    wire close_frame = take && s_tx_tlast;
    always @(posedge tx_clk) begin
        if (tx_rst) begin
            active <= 0; next_tag <= 0; frame_tag <= 0; beat <= 0;
            vlan <= 0; ptp <= 0; seq_seen <= 0; msgtype <= 0; domain <= 0; seqid <= 0;
            meta_wr <= 0; meta_rd <= 0; stamp_wr <= 0; stamp_rd <= 0;
            meta_count <= 0; stamp_count <= 0;
            tx_event_id <= 0; tx_event_ts <= 0; tx_event_valid <= 0; tx_join_error <= 0;
        end else begin
            tx_event_valid <= 0;
            if (take) begin
                active <= !s_tx_tlast;
                beat <= s_tx_tlast ? 0 : (beat == 7 ? 7 : beat + 1'b1);
                if (!active) begin
                    frame_tag <= next_tag; next_tag <= next_tag + 1'b1;
                    vlan <= 0; ptp <= 0; seq_seen <= 0;
                end
                if (beat == 1 && &s_tx_tkeep[5:4]) begin
                    vlan <= s_tx_tdata[47:32] == 16'h0081;
                    ptp <= s_tx_tdata[47:32] == 16'hf788;
                    msgtype <= s_tx_tdata[51:48]; // untagged PTP byte 0
                end
                if (beat == 2) begin
                    if (vlan) begin
                        ptp <= &s_tx_tkeep[6:0] && s_tx_tdata[15:0] == 16'hf788;
                        msgtype <= s_tx_tdata[19:16];
                        domain <= s_tx_tdata[55:48];
                    end else if (s_tx_tkeep[2]) domain <= s_tx_tdata[23:16];
                end
                if ((!vlan && beat == 5 && &s_tx_tkeep[5:4]) ||
                    (vlan && beat == 6 && &s_tx_tkeep[1:0])) begin
                    seqid <= vlan ? {s_tx_tdata[7:0], s_tx_tdata[15:8]} :
                                    {s_tx_tdata[39:32], s_tx_tdata[47:40]};
                    seq_seen <= 1;
                end
            end
            if (close_frame) begin
                metadata[meta_wr] <= {tx_ptp_tag, ptp && seq_seen && msgtype <= 3, msgtype, domain, seqid};
                meta_wr <= meta_wr + 1'b1;
            end
            if (tx_ptp_timestamp_valid) begin
                stamps[stamp_wr] <= {tx_ptp_timestamp_tag, tx_ptp_timestamp};
                stamp_wr <= stamp_wr + 1'b1;
            end
            meta_count <= meta_count + close_frame - join_ready;
            stamp_count <= stamp_count + tx_ptp_timestamp_valid - join_ready;
            if (join_ready) begin
                meta_rd <= meta_rd + 1'b1; stamp_rd <= stamp_rd + 1'b1;
                if (metadata[meta_rd][44:29] != stamps[stamp_rd][111:96]) tx_join_error <= 1;
                else if (metadata[meta_rd][28]) begin
                    tx_event_id <= metadata[meta_rd][27:0];
                    tx_event_ts <= stamps[stamp_rd][95:0];
                    tx_event_valid <= 1;
                end
            end
        end
    end
    // synthesis translate_off
    always @(posedge tx_clk) if (!tx_rst) begin
        if (close_frame && meta_count == 4 && !join_ready) $fatal(1, "TX metadata queue overflow");
        if (tx_ptp_timestamp_valid && stamp_count == 4 && !join_ready) $fatal(1, "TX timestamp queue overflow");
    end
    // synthesis translate_on
    eth_mac_10g #(.DATA_WIDTH(64), .PTP_TS_ENABLE(1)) mac (
        .rx_clk(rx_clk), .rx_rst(rx_rst), .tx_clk(tx_clk), .tx_rst(tx_rst),
        .tx_axis_tdata(s_tx_tdata), .tx_axis_tkeep(s_tx_tkeep),
        .tx_axis_tvalid(s_tx_tvalid), .tx_axis_tready(s_tx_tready),
        .tx_axis_tlast(s_tx_tlast), .tx_axis_tuser({tx_ptp_tag, s_tx_tuser}),
        .rx_axis_tdata(m_rx_tdata), .rx_axis_tkeep(m_rx_tkeep),
        .rx_axis_tvalid(m_rx_tvalid), .rx_axis_tlast(m_rx_tlast), .rx_axis_tuser(rx_user),
        .xgmii_rxd(xgmii_rxd), .xgmii_rxc(xgmii_rxc),
        .xgmii_txd(xgmii_txd), .xgmii_txc(xgmii_txc),
        .tx_ptp_ts(tx_ptp_time), .rx_ptp_ts(rx_ptp_time),
        .tx_axis_ptp_ts(tx_ptp_timestamp), .tx_axis_ptp_ts_tag(tx_ptp_timestamp_tag),
        .tx_axis_ptp_ts_valid(tx_ptp_timestamp_valid),
        .tx_error_underflow(tx_error_underflow), .rx_error_bad_frame(rx_error_bad_frame),
        .rx_error_bad_fcs(rx_error_bad_fcs),
        .tx_lfc_req(1'b0), .tx_lfc_resend(1'b0), .rx_lfc_en(1'b0), .rx_lfc_ack(1'b0),
        .tx_pfc_req(8'd0), .tx_pfc_resend(1'b0), .rx_pfc_en(8'd0), .rx_pfc_ack(8'd0),
        .tx_lfc_pause_en(1'b0), .tx_pause_req(1'b0),
        .cfg_ifg(8'd12), .cfg_tx_enable(1'b1), .cfg_rx_enable(1'b1)
    );
endmodule
